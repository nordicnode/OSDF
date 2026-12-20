extends SceneTree
## Prompt 7.6 gate PASS PARTIAL: census
## 7 channels x 11 states, genuine binds,
## flip tick never before entitlement.
const Owner := preload(
	"res://scripts/camera_annotation_knowledge.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 77, "census 77")
	var lawful := 0
	for r in rows:
		for k in ["channel", "state", "host",
				"verdict", "entity", "knower",
				"surface", "timing", "grade",
				"as_of", "staleness", "naming",
				"action", "message", "reveals",
				"verify", "label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
		check(r["reveals"] == false,
			"camera never reveals")
		if r["verdict"] == "lawful":
			lawful += 1
	print("lawful rows=", lawful)
	# follow 9 + notes 6+6 + routes 5+5
	# + hotkey 5 + zoom 6
	check(lawful == 9 + 12 + 10 + 5 + 6,
		"lawful count exact")
	check(Owner.GENUINE["look_follow_key"] == "F",
		"look follow pin")
	check(Owner.GENUINE["unitview_follow_key"] == "f",
		"unitview follow pin")
	check(Owner.GENUINE["note_key"] == "N",
		"note pin")
	check(Owner.GENUINE["hotkey_slots"] == 16,
		"hotkey slots pin")
	check(not Owner.GENUINE["follow_fate_evidenced"],
		"follow fate unevidenced")
	# Hidden death: flip deferred to entitled.
	var hidden = Owner.decide("follow",
		"dies_unwitnessed", 100, 160)
	check(hidden["ok"] and hidden["flip_tick"] == 160,
		"hidden death flip at entitled tick")
	check(not hidden["message_before_entitled"],
		"no early message")
	check("freeze" in hidden["action"],
		"hidden death freezes")
	# Witnessed death: flip at event.
	var seen = Owner.decide("follow",
		"dies_witnessed", 100, 100)
	check(seen["ok"] and seen["flip_tick"] == 100,
		"witnessed flip at event")
	# Never-discovered cannot be followed.
	var never = Owner.decide("follow",
		"never_discovered", 100, 160)
	check(never["ok"] and "freeze" in never["action"],
		"never discovered not tracked")
	# Annotation authored, reveals nothing.
	var note = Owner.decide("note_symbol",
		"unrevealed", 100, 100)
	check(note["ok"] and not note["reveals"]
		and "authored" in note["action"],
		"note over unrevealed authored only")
	var route = Owner.decide("patrol_route",
		"sealed", 100, 100)
	check(route["ok"] and "bent" in route["action"],
		"route never bends by hidden contents")
	# Hotkey jump reveals nothing.
	var jump = Owner.decide("hotkey_jump",
		"unrevealed", 100, 100)
	check(jump["ok"] and not jump["reveals"],
		"hotkey jump reveals nothing")
	# Negatives.
	check(not Owner.decide("follow", "unrevealed",
		100, 100)["ok"], "follow unrevealed refused")
	check(not Owner.decide("zoom_route", "caged",
		100, 100)["ok"], "zoom caged refused")
	check(not Owner.decide("follow", "ghost",
		100, 100)["ok"], "unknown state refused")
	check(not Owner.decide("ghost", "sealed",
		100, 100)["ok"], "unknown channel refused")
	check(not Owner.decide("follow", "sealed",
		160, 100)["ok"], "entitled before event refused")
	check(Owner.hazards().size() == 4, "hazards 4")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_7_6_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=77")
	else:
		print("verify_prompt_7_6_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
