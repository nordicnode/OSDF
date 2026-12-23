#include "osdf_native_astar.h"

#include <godot_cpp/core/class_db.hpp>
#include <algorithm>
#include <cstdlib>
#include <queue>
#include <thread>
#include <atomic>

using namespace godot;

namespace {
// SimWorld constants (scripts/sim_world.gd).
constexpr uint8_t SHAPE_OPEN_SPACE = 0;
constexpr uint8_t SHAPE_FLOOR = 1;
constexpr uint8_t SHAPE_WALL = 2;
constexpr uint8_t SHAPE_RAMP = 3;
constexpr uint8_t SHAPE_STAIRS_UP = 4;
constexpr uint8_t SHAPE_STAIRS_DOWN = 5;
constexpr uint8_t SHAPE_STAIRS_UPDOWN = 6;
constexpr uint8_t SHAPE_FORTIFICATION = 7;
constexpr uint8_t F_WATER = 1;
constexpr uint8_t F_MAGMA = 2;
constexpr uint8_t FLAG_REVEALED = 1;

struct World {
    int w, h, depth, wh, n;
    const uint8_t *shape;
    const uint8_t *flora;
    const uint8_t *fluid_type;
    const uint8_t *fluid_depth;
    const uint8_t *tile_flags;
    const int32_t *traffic;
    const uint8_t *flora_passable;
    const uint8_t *building_blocked;
    const uint8_t *has_bridge;
    const int32_t *contaminant_cost;
};

// Destination-tile passability, identical to the GDScript inline block.
inline bool dest_passable(const World &wd, int ni) {
    if ((wd.tile_flags[ni] & FLAG_REVEALED) == 0) return false;
    if (wd.building_blocked[ni]) return false;
    const bool bridge = wd.has_bridge[ni] != 0;
    const uint8_t sh = wd.shape[ni];
    if (sh == SHAPE_WALL || sh == SHAPE_FORTIFICATION) return false;
    if (sh == SHAPE_OPEN_SPACE && !bridge) return false;
    if (!wd.flora_passable[wd.flora[ni]]) return false;
    const uint8_t ft = wd.fluid_type[ni];
    const uint8_t fd = wd.fluid_depth[ni];
    if (ft == F_MAGMA && fd >= 1 && !bridge) return false;
    if (ft == F_WATER && fd >= 5 && !bridge) return false;
    return true;
}

inline int32_t dest_cost(const World &wd, int ni) {
    int32_t c = wd.traffic[ni];
    if (c < 1) c = 1;
    if (wd.fluid_type[ni] == F_WATER && wd.fluid_depth[ni] > 0) c += wd.fluid_depth[ni];
    c += wd.contaminant_cost[ni];
    return c;
}

struct QueryScratch {
    std::vector<int32_t> *g, *f, *came, *stamp;
    int32_t gen;
};

void run_query(const World &wd, const int32_t *q, QueryScratch &sc, PackedInt32Array &out) {
    const int sx = q[0], sy = q[1], sz = q[2];
    const int tx = q[3], ty = q[4], tz = q[5];
    const bool adjacent_ok = q[6] != 0;
    const int max_nodes = q[7];
    if (sx == tx && sy == ty && sz == tz) return;
    if (adjacent_ok && sz == tz && std::max(std::abs(sx - tx), std::abs(sy - ty)) <= 1) return;
    const int start_idx = (sz * wd.h + sy) * wd.w + sx;
    const int goal_idx = (tz * wd.h + ty) * wd.w + tx;
    if (start_idx < 0 || start_idx >= wd.n) return;

    auto &g = *sc.g; auto &f = *sc.f; auto &came = *sc.came; auto &stamp = *sc.stamp;
    const int32_t gen = sc.gen;
    g[start_idx] = 0;
    // VRF-2.2-diagonal-multiplier mirror: diagonal x1.0, vertical +0
    // (owner path_cost_temperature.gd); heuristic Chebyshev/max-z x1.
    f[start_idx] = std::max(std::max(std::abs(tx - sx), std::abs(ty - sy)), std::abs(tz - sz));
    came[start_idx] = -1;
    stamp[start_idx] = gen;

    // Min-heap of (f << 32) | idx, exactly the GDScript heap order.
    std::priority_queue<int64_t, std::vector<int64_t>, std::greater<int64_t>> heap;
    heap.push((static_cast<int64_t>(f[start_idx]) << 32) | static_cast<uint32_t>(start_idx));

    int expanded = 0;
    int best_reached = -1;
    while (!heap.empty() && expanded < max_nodes) {
        const int64_t key = heap.top(); heap.pop();
        const int cur = static_cast<int>(key & 0xFFFFFFFFLL);
        if (stamp[cur] == -gen || static_cast<int32_t>(key >> 32) != f[cur]) continue;
        stamp[cur] = -gen;
        ++expanded;
        const int cz = cur / wd.wh;
        const int rem = cur % wd.wh;
        const int cy = rem / wd.w;
        const int cx = rem % wd.w;
        if (cur == goal_idx || (adjacent_ok && cz == tz && std::max(std::abs(cx - tx), std::abs(cy - ty)) <= 1)) {
            best_reached = cur;
            break;
        }
        if (cz >= wd.depth) continue;
        const int32_t cur_g = g[cur];

        static const int DX[8] = {1, -1, 0, 0, 1, 1, -1, -1};
        static const int DY[8] = {0, 0, 1, -1, 1, -1, 1, -1};
        for (int dir = 0; dir < 8; ++dir) {
            const int nx = cx + DX[dir];
            const int ny = cy + DY[dir];
            if (nx < 0 || nx >= wd.w || ny < 0 || ny >= wd.h) continue;
            const int ni = cur + DX[dir] + DY[dir] * wd.w;
            if (stamp[ni] == -gen) continue;
            if (!dest_passable(wd, ni)) continue;
            // No corner cut: both orthogonal neighbours passable
            // (interim both, VRF-12.21-diagonal-corner).
            if (DX[dir] != 0 && DY[dir] != 0 &&
                !(dest_passable(wd, cur + DX[dir]) && dest_passable(wd, cur + DY[dir] * wd.w))) continue;
            const int32_t tent_g = cur_g + dest_cost(wd, ni); // diagonal x1.0 owner
            if (stamp[ni] != gen || tent_g < g[ni]) {
                came[ni] = cur;
                g[ni] = tent_g;
                stamp[ni] = gen;
                const int32_t nf = tent_g + std::max(std::max(std::abs(tx - nx), std::abs(ty - ny)), std::abs(tz - cz));
                f[ni] = nf;
                heap.push((static_cast<int64_t>(nf) << 32) | static_cast<uint32_t>(ni));
            }
        }
        for (int dz : {-1, 1}) {
            const int nz = cz + dz;
            if (nz < 0 || nz >= wd.depth) continue;
            const int ni = cur + dz * wd.wh;
            if (stamp[ni] == -gen) continue;
            if ((wd.tile_flags[cur] & FLAG_REVEALED) == 0) continue;
            if (!dest_passable(wd, ni)) continue;
            const uint8_t sh_to = wd.shape[ni];
            const uint8_t sh_from = wd.shape[cur];
            if (dz > 0) {
                const bool from_ok = sh_from == SHAPE_STAIRS_UP || sh_from == SHAPE_STAIRS_UPDOWN || sh_from == SHAPE_RAMP;
                const bool to_ok = sh_to == SHAPE_STAIRS_DOWN || sh_to == SHAPE_STAIRS_UPDOWN || sh_from == SHAPE_RAMP;
                if (!(from_ok && to_ok)) continue;
            } else {
                if (!(sh_to == SHAPE_RAMP && sh_from == SHAPE_FLOOR)) {
                    const bool from_ok = sh_from == SHAPE_STAIRS_DOWN || sh_from == SHAPE_STAIRS_UPDOWN;
                    const bool to_ok = sh_to == SHAPE_STAIRS_UP || sh_to == SHAPE_STAIRS_UPDOWN || sh_to == SHAPE_RAMP;
                    if (!(from_ok && to_ok)) continue;
                }
            }
            const int32_t tent_g = cur_g + dest_cost(wd, ni) + 0 /* VERTICAL_SURCHARGE owner */;
            if (stamp[ni] != gen || tent_g < g[ni]) {
                came[ni] = cur;
                g[ni] = tent_g;
                stamp[ni] = gen;
                const int32_t nf = tent_g + std::max(std::max(std::abs(tx - cx), std::abs(ty - cy)), std::abs(tz - nz));
                f[ni] = nf;
                heap.push((static_cast<int64_t>(nf) << 32) | static_cast<uint32_t>(ni));
            }
        }
        // M1 Lane2 VRF-8.4 ramp edge mirror: cardinal adjacent upper
        // tile <-> ramp below it, headroom above ramp open/down/ud.
        if ((wd.tile_flags[cur] & FLAG_REVEALED) != 0) {
            for (int dir = 0; dir < 4; ++dir) {
                const int nx = cx + DX[dir];
                const int ny = cy + DY[dir];
                if (nx < 0 || nx >= wd.w || ny < 0 || ny >= wd.h) continue;
                for (int dz : {-1, 1}) {
                    const int nz = cz + dz;
                    if (nz < 0 || nz >= wd.depth) continue;
                    const int ni = (nz * wd.h + ny) * wd.w + nx;
                    if (stamp[ni] == -gen) continue;
                    if (dz > 0) {
                        if (wd.shape[cur] != SHAPE_RAMP) continue;
                        const uint8_t head = wd.shape[cur + wd.wh];
                        if (head != SHAPE_OPEN_SPACE && head != SHAPE_STAIRS_DOWN && head != SHAPE_STAIRS_UPDOWN) continue;
                    } else {
                        if (wd.shape[ni] != SHAPE_RAMP) continue;
                        const uint8_t head = wd.shape[ni + wd.wh];
                        if (head != SHAPE_OPEN_SPACE && head != SHAPE_STAIRS_DOWN && head != SHAPE_STAIRS_UPDOWN) continue;
                    }
                    if (!dest_passable(wd, ni)) continue;
                    const int32_t tent_g = cur_g + dest_cost(wd, ni) + 0 /* VERTICAL_SURCHARGE owner */;
                    if (stamp[ni] != gen || tent_g < g[ni]) {
                        came[ni] = cur;
                        g[ni] = tent_g;
                        stamp[ni] = gen;
                        const int32_t nf = tent_g + std::max(std::max(std::abs(tx - nx), std::abs(ty - ny)), std::abs(tz - nz));
                        f[ni] = nf;
                        heap.push((static_cast<int64_t>(nf) << 32) | static_cast<uint32_t>(ni));
                    }
                }
            }
        }
    }
    if (best_reached == -1) return;
    // Reconstruct reversed, then flip into out (x,y,z triples).
    std::vector<int32_t> rev;
    int node = best_reached;
    while (node != start_idx) {
        const int nz = node / wd.wh;
        const int rem = node % wd.wh;
        rev.push_back(rem % wd.w);
        rev.push_back(rem / wd.w);
        rev.push_back(nz);
        if (came[node] == -1) break;
        node = came[node];
    }
    out.resize(static_cast<int64_t>(rev.size()));
    const int steps = static_cast<int>(rev.size()) / 3;
    for (int i = 0; i < steps; ++i) {
        const int src = (steps - 1 - i) * 3;
        out[i * 3] = rev[src];
        out[i * 3 + 1] = rev[src + 1];
        out[i * 3 + 2] = rev[src + 2];
    }
}
} // namespace

void OsdfNativeAStar::_bind_methods() {
    ClassDB::bind_method(D_METHOD("find_paths_batch", "width", "height", "depth",
            "shape", "flora", "fluid_type", "fluid_depth", "tile_flags",
            "traffic_cost", "flora_passable", "building_blocked", "has_bridge",
            "contaminant_cost", "queries", "thread_count"),
            &OsdfNativeAStar::find_paths_batch);
}

Array OsdfNativeAStar::find_paths_batch(int64_t width, int64_t height, int64_t depth,
        const PackedByteArray &shape, const PackedByteArray &flora,
        const PackedByteArray &fluid_type, const PackedByteArray &fluid_depth,
        const PackedByteArray &tile_flags, const PackedInt32Array &traffic_cost,
        const PackedByteArray &flora_passable,
        const PackedByteArray &building_blocked,
        const PackedByteArray &has_bridge,
        const PackedInt32Array &contaminant_cost,
        const PackedInt32Array &queries, int64_t thread_count) {
    Array results;
    const int64_t query_count = queries.size() / 8;
    results.resize(query_count);
    if (query_count == 0) return results;
    World wd;
    wd.w = static_cast<int>(width);
    wd.h = static_cast<int>(height);
    wd.depth = static_cast<int>(depth);
    wd.wh = wd.w * wd.h;
    wd.n = wd.wh * wd.depth;
    wd.shape = shape.ptr();
    wd.flora = flora.ptr();
    wd.fluid_type = fluid_type.ptr();
    wd.fluid_depth = fluid_depth.ptr();
    wd.tile_flags = tile_flags.ptr();
    wd.traffic = traffic_cost.ptr();
    wd.flora_passable = flora_passable.ptr();
    wd.building_blocked = building_blocked.ptr();
    wd.has_bridge = has_bridge.ptr();
    wd.contaminant_cost = contaminant_cost.ptr();
    const int32_t *qptr = queries.ptr();

    int threads = static_cast<int>(thread_count);
    if (threads < 1) threads = 1;
    if (threads > query_count) threads = static_cast<int>(query_count);
    unsigned hw = std::thread::hardware_concurrency();
    if (hw > 0 && threads > static_cast<int>(hw)) threads = static_cast<int>(hw);

    // Scratch pool is cached on the instance; serialise batches so two
    // callers never share a worker's buffers.
    std::lock_guard<std::mutex> lock(batch_mutex);
    if (static_cast<int>(scratch_pool.size()) < threads) scratch_pool.resize(threads);
    for (int t = 0; t < threads; ++t) {
        auto &sp = scratch_pool[t];
        if (static_cast<int>(sp.stamp.size()) != wd.n) {
            sp.g.assign(wd.n, 0); sp.f.assign(wd.n, 0);
            sp.came.assign(wd.n, 0); sp.stamp.assign(wd.n, 0);
            sp.gen = 0;
        }
    }
    std::vector<PackedInt32Array> outs(query_count);
    // Work-stealing dispatch: query costs vary widely, so workers pull
    // the next index atomically. Assembly stays input-ordered.
    std::atomic<int> next_index{0};
    auto worker = [&](int t) {
        auto &sp = scratch_pool[t];
        for (int i = next_index.fetch_add(1); i < query_count; i = next_index.fetch_add(1)) {
            ++sp.gen;
            if (sp.gen >= 2000000000) {
                std::fill(sp.stamp.begin(), sp.stamp.end(), 0);
                sp.gen = 1;
            }
            QueryScratch sc{&sp.g, &sp.f, &sp.came, &sp.stamp, sp.gen};
            run_query(wd, qptr + i * 8, sc, outs[i]);
        }
    };
    if (threads == 1) {
        worker(0);
    } else {
        std::vector<std::thread> pool;
        pool.reserve(threads - 1);
        for (int t = 1; t < threads; ++t) pool.emplace_back(worker, t);
        worker(0);
        for (auto &th : pool) th.join();
    }
    for (int64_t i = 0; i < query_count; ++i) results[i] = outs[i];
    return results;
}
