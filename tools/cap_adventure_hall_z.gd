extends SceneTree
var main: Node
var out_dir := "/home/hatch/workspace/df-recreation/shots/adventure-hall-z"
func _init() -> void: call_deferred("_run")
func _shot(n: String) -> void:
	await process_frame; await process_frame
	var img := root.get_texture().get_image()
	print("SHOT ", n, " ", img.save_png(out_dir + "/" + n))
func _run() -> void:
	DirAccess.make_dir_recursive_absolute(out_dir)
	DisplayServer.window_set_size(Vector2i(1600, 900))
	main = load("res://scenes/main.tscn").instantiate()
	root.add_child(main)
	await process_frame; await process_frame
	main.adv_sim = Simulation.new(1337)
	main.adv_sim.game_mode = "adventurer"
	var sz: int = main.adv_sim.world.surface_z
	main.adv_ui = {
		"adv_x": main.adv_sim.world.camp_x, "adv_y": main.adv_sim.world.camp_y,
		"adv_z": sz, "adv_name": "Test Adventurer", "adv_group": "The Axe of Scribes",
		"adv_turns": 0, "intro_open": false, "inventory_open": false,
	}
	main.app_screen = "adventurer"
	main._refresh_screen()
	await _shot("adventure-hall-z0.png")
	main.adv_ui["adv_z"] = sz + 1
	main._refresh_screen()
	await _shot("adventure-hall-z-plus1.png")
	main.adv_ui["adv_z"] = sz - 1
	main._refresh_screen()
	await _shot("adventure-hall-z-minus1.png")
	print("DONE"); quit()
