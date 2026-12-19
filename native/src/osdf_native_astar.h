#pragma once
#include <godot_cpp/classes/ref_counted.hpp>
#include <godot_cpp/variant/array.hpp>
#include <godot_cpp/variant/packed_byte_array.hpp>
#include <godot_cpp/variant/packed_int32_array.hpp>
#include <cstdint>
#include <mutex>
#include <vector>

namespace godot {

// Native parallel A* batch. Semantics are a line-for-line port of
// Simulation._find_path_impl (GDScript): same neighbour order
// (DIRS_4 then dz -1/+1), same heap order (lowest f, tie lowest tile
// index, lazy deletion), same expansion cap and goal test, same
// passability and step-cost rules. Results are assembled in input
// order, so thread scheduling cannot change outcomes.
class OsdfNativeAStar : public RefCounted {
    GDCLASS(OsdfNativeAStar, RefCounted)

    struct Scratch {
        std::vector<int32_t> g, f, came, stamp;
        int32_t gen = 0;
    };
    std::vector<Scratch> scratch_pool;
    std::mutex batch_mutex;

protected:
    static void _bind_methods();

public:
    // queries: PackedInt32Array, stride 8 per query:
    //   sx, sy, sz, tx, ty, tz, adjacent_ok (0/1), max_nodes
    // Tile arrays are the world's own packed arrays (read-only here).
    // building_blocked / has_bridge / contaminant_cost are sparse
    // overlays of size width*height*depth built by the caller from the
    // building/contaminant dictionaries; flora_passable has 256 rows.
    // Returns Array of PackedInt32Array, each path flattened x,y,z,...
    // in the same order as Simulation.find_path's [[x,y,z],...].
    Array find_paths_batch(int64_t width, int64_t height, int64_t depth,
            const PackedByteArray &shape, const PackedByteArray &flora,
            const PackedByteArray &fluid_type, const PackedByteArray &fluid_depth,
            const PackedByteArray &tile_flags, const PackedInt32Array &traffic_cost,
            const PackedByteArray &flora_passable,
            const PackedByteArray &building_blocked,
            const PackedByteArray &has_bridge,
            const PackedInt32Array &contaminant_cost,
            const PackedInt32Array &queries, int64_t thread_count);
};

} // namespace godot
