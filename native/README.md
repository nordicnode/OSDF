# OSDF native extension

Native parallel A* batch (`OsdfNativeAStar`) used by
`Simulation.find_paths_batch`. GDScript bytecode does not execute in
parallel, so batch pathfinding runs here in C++ over the world's packed
tile arrays, with results identical to the GDScript search (same heap
order, neighbour order, costs and expansion cap) and assembled in input
order. The game runs without it: if the class is absent, the GDScript
batch is used instead.

Binaries are not committed. Build locally:

```sh
git clone --depth 1 -b 4.5 https://github.com/godotengine/godot-cpp.git native/godot-cpp
cmake -S native -B native/build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build native/build -j
```

That produces `addons/osdf_native/bin/libosdf_native.so`, which
`addons/osdf_native/osdf_native.gdextension` loads. Match the godot-cpp
branch to your Godot version (project targets 4.5; verified on 4.8).

Then open the project in the Godot editor once (or run
`godot --headless --editor --path . --quit`) so Godot registers the
extension in `.godot/extension_list.cfg`; after that, normal game
launches load it automatically.
