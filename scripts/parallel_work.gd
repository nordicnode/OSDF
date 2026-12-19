class_name ParallelWork
extends RefCounted

## Multithreading architecture (OSDF advantage over classic DF, which is
## single-threaded). Rules that keep parallel work deterministic and
## hash-identical to the serial simulation:
##  1. Workers only read simulation state; they never mutate it, never
##     draw RNG, and never emit announcements. All mutation happens on
##     the main thread after results are assembled.
##  2. Results are assembled in input order, never completion order, so
##     thread scheduling cannot change outcomes.
##  3. Each worker owns its scratch buffers. Shared caches are prewarmed
##     serially before dispatch so workers perform no shared writes.
##  4. Small batches stay serial: thread dispatch has overhead and a
##     single A* search is sub-millisecond.
## Measured reality (2026-12-18, Godot 4.8, 6 cores): GDScript bytecode
## does not execute in parallel. A 6x2M-iteration probe took 659ms
## serial, 698ms via WorkerThreadPool, 571ms via Thread - the script
## VM serialises execution. Batch pathfinding is therefore correct and
## deterministic today but not faster; it is the seam a native backend
## (GDExtension A* over the same packed arrays, g++ available, needs
## godot-cpp) plugs into without changing callers or results. Native
## engine calls (rendering, image blits) already run off the script VM.
## Native backend landed: OsdfNativeAStar GDExtension (native/)
## runs the same batch in C++ across real threads; Simulation falls
## back to this GDScript batch when the extension is not built.
## Safe today: batch pathfinding (Simulation.find_paths_batch).
## Not parallelised, deliberately: fluids/temperature (capped at
## 200/160 cells, sequential mutation order is observable), creature
## decisions (RNG order), worldgen (seeded sequential generation).
## Renderer/minimap chunking is future work for the renderer owner.

const MIN_PARALLEL_ITEMS := 16


static func worker_count() -> int:
	return maxi(1, OS.get_processor_count())


static func should_parallel(item_count: int, min_items: int = MIN_PARALLEL_ITEMS) -> bool:
	return item_count >= min_items and worker_count() > 1


static func chunk_count(item_count: int) -> int:
	return clampi(worker_count(), 1, maxi(1, item_count))
