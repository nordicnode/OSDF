extends SceneTree
func _init() -> void:
 var fails := 0
 var cat = load("res://scripts/main_menu_catalogue.gd")
 if cat.count() != 31: fails += 1; print("count")
 if cat.has_key("L"): fails += 1; print("L row")
 var expect = {6:["o","Set Order"],7:["u","Unit List"],12:["w","Make Burrows"],24:["k","Look"],25:["Tab","Move this menu/map"],30:["Space","Resume"],31:[".","One-Step"]}
 for r in cat.ROWS:
  if expect.has(r[0]) and (r[1] != expect[r[0]][0] or r[2] != expect[r[0]][1]): fails += 1; print("row ",r)
 var ms = FileAccess.get_file_as_string("res://scripts/menu_system.gd")
 for needle in ['"Unit List", "push_units"','"Look", "push_look"','"Make Burrows", "push_burrows"']:
  if not ms.contains(needle): fails += 1; print("missing ",needle)
 # order: units before jobs, look after status
 if ms.find("push_units") > ms.find("push_jobs"): fails += 1; print("u order")
 if ms.find("push_look") < ms.find("push_status"): fails += 1; print("k order")
 if cat.ROWS[30][3] != "paused only claim405": fails += 1; print("row31 gating")
 var sim = Simulation.new(1337)
 var paused_entries = MenuSystem.get_screen_entries("main", sim, {"paused": true})
 var running_entries = MenuSystem.get_screen_entries("main", sim, {"paused": false})
 if paused_entries.size() != 31 or running_entries.size() != 30: fails += 1; print("entry counts ", paused_entries.size(), "/", running_entries.size())
 if str(running_entries[29].get("label", "")) != "Pause": fails += 1; print("running label")
 var reg = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 var total = reg.count("\nID: VRF-") + (1 if reg.begins_with("ID:") else 0)
 print("PROMPT_8_6_GATE ", "PASS" if fails==0 else "FAIL", " PARTIAL fails=",fails," rows=31 discharged9 open1 register=",total)
 quit(1 if fails else 0)
