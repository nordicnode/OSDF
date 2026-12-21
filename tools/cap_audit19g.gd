extends SceneTree
var main: Node
var out_dir := "/home/hatch/workspace/df-recreation/shots/audit19g"
func _init() -> void: call_deferred("_run")
func _shot(n: String) -> void:
	await process_frame; await process_frame
	var img := root.get_texture().get_image()
	print("SHOT ", n, " ", img.save_png(out_dir + "/" + n))
func _reset() -> void:
	main.app_screen = "fortress"; main.menu.reset_to_main()
	main.ui_state["paused"] = true; main.ui_state["pause_reason"] = "player"
	main.ui_state["cursor_x"] = main.sim.world.camp_x
	main.ui_state["cursor_y"] = main.sim.world.camp_y
	main.sim.camera.z = main.sim.world.surface_z
	main.sim.camera.menu_arrangement = 0
	main._recompute_layout_from_scratch(); main._sync_camera_to_world()
	main._sync_ui_from_menu(); main._refresh_screen()
func _run() -> void:
	DirAccess.make_dir_recursive_absolute(out_dir)
	DisplayServer.window_set_size(Vector2i(1600, 900))
	main = load("res://scenes/main.tscn").instantiate()
	root.add_child(main)
	await process_frame; await process_frame
	main.ui_state["embark_cfg"]["blocks_x"] = 4
	main.ui_state["embark_cfg"]["blocks_y"] = 4
	main.ui_state["embark_cfg"]["primary_biome"] = "dense_forest"
	main._apply_new_embark()
	await process_frame
	_reset(); await _shot("osdf-forest-spring.png")
	main.sim.camera.z = main.sim.world.surface_z + 2
	main._sync_ui_from_camera(); main._refresh_screen()
	await _shot("osdf-forest-air-plus2-spring.png")
	main.sim.tick = 225000
	_reset(); await _shot("osdf-forest-autumn.png")
	main.sim.camera.z = main.sim.world.surface_z + 2
	main._sync_ui_from_camera(); main._refresh_screen()
	await _shot("osdf-forest-air-plus2-autumn.png")
	main._show_fortress_intro(); main._refresh_screen()
	await _shot("osdf-welcome.png")
	_reset()
	main._run_menu_action("push_look")
	await _shot("osdf-look.png")
	print("DONE"); quit()
