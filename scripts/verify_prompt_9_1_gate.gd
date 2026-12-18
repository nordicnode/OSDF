extends SceneTree
func _init() -> void:
 var fails := 0
 var ms = load("res://scripts/mouse_scope.gd")
 if ms.count() != 13: fails += 1; print("count ", ms.count())
 if ms.RIGHT_CLICK_BEHAVIOURS.size() != 4: fails += 1; print("right catalogue")
 var ids := {}
 for r in ms.AREAS:
  if ids.has(r[0]): fails += 1; print("dup ", r[0])
  ids[r[0]] = true
  if str(r[6]) == "": fails += 1; print("no keyboard path ", r[0])
  # right/wheel/hover never act until pinned; MOUSE off kills left too
  for b in ["right", "wheel", "hover"]:
   if ms.effect(r[0], b, true) != "none": fails += 1; print("effect ", r[0], " ", b)
  if ms.effect(r[0], "left", false) != "none": fails += 1; print("mouse off ", r[0])
 # unlisted screens/submenus ignore clicks entirely
 for s in ["main_menu", "units", "stocks", "designate_properties", "build_place", "stockpile", "look", "title", "legends", ""]:
  if ms.area_for_menu(s) != "": fails += 1; print("unlisted mapped ", s)
  if ms.effect(s, "left", true) != "none": fails += 1; print("unlisted effect ", s)
 if ms.area_for_menu("designate") != "designations_menu_top": fails += 1; print("designate map")
 if ms.effect("designations_menu_top", "drag", true) == "none": fails += 1; print("designate drag")
 if ms.effect("burrows", "drag", true) != "none": fails += 1; print("burrow drag invented")
 if ms.row("esc_music_entry")[1] != "Music and Sound": fails += 1; print("esc label")
 if ms.MOUSE_REQUIRED_SCREEN != "world_painter": fails += 1; print("required screen")
 if not ms.WORLD_PAINTER_HELP.contains("requires the mouse"): fails += 1; print("painter help")
 # live wiring: main gates mouse through MouseScope, no in-game toggle text
 var main_src = FileAccess.get_file_as_string("res://scripts/main.gd")
 if not main_src.contains("MouseScope.area_for_menu"): fails += 1; print("main not gated")
 if main_src.contains("toggle_mouse") or main_src.contains("mouse_toggle"): fails += 1; print("in-game toggle")
 var init_src = FileAccess.get_file_as_string("res://data/init/init.txt")
 if not init_src.contains("[MOUSE:"): fails += 1; print("MOUSE setting missing")
 var reg = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["VRF-9.1-right-click-per-area", "VRF-9.1-wheel-per-area", "VRF-9.1-left-behaviour-rows", "VRF-9.1-designation-submenus", "VRF-9.1-world-painter", "VRF-9.1-mouse-toggle-rule"]:
  if reg.count("ID: " + id) != 1: fails += 1; print("register ", id)
 var total = reg.count("\nID: VRF-") + (1 if reg.begins_with("ID:") else 0)
 print("PROMPT_9_1_GATE ", "PASS" if fails == 0 else "FAIL", " PARTIAL fails=", fails, " areas=13 register=", total)
 quit(1 if fails else 0)
