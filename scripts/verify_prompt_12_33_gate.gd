extends SceneTree
## Prompt 12.33 gate. PASS PARTIAL only:
## VERIFY-29.1-audibility open.
const Owner := preload("res://scripts/announcement_channels.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	# 9 class-channel rows + 6 sight states + 6 sound states
	check(rows.size() == 21, "census 9 class + 12 state")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled " + r["class"])
	# genuine pins: A_D-only sound/conversation, no fortress channel
	check(Owner.GENUINE["creature_sound_adventure_only"], "creature sound A_D only")
	check(Owner.GENUINE["mechanism_sound_adventure_only"], "mechanism sound A_D only")
	check(Owner.GENUINE["regular_conversation_adventure_only"], "conversation A_D only")
	check(not Owner.GENUINE["fortress_sound_channel_evidenced"], "no fortress sound channel invented as classic")
	check(not Owner.GENUINE["range_or_occlusion_evidenced"], "ranges interim")
	# full tuple on every channel row
	for c in Owner.CLASSES:
		var r := Owner.channel_row(c)
		check(r["ok"], "row " + c)
		for row in r["rows"]:
			for k in ["source", "channel", "range", "occlusion", "eligible", "delay", "failure"]:
				check(row.has(k), "tuple " + c + " " + k)
	# sealed cavern silent death: no perceiver, must not fire
	var sealed := Owner.announce("citizen_death", [])
	check(not sealed["fires"] and sealed["delay"] == "never", "sealed death silent")
	# witnessed death beside awake citizen fires immediate
	var seen := Owner.announce("citizen_death", [
		{"channel": "sight", "perceiver": "citizen", "state": "awake",
			"distance": 3, "barrier": "none", "z_gap": 0}])
	check(seen["fires"] and seen["delay"] == "immediate", "witnessed death fires")
	# sole perceiver asleep: sight never, sound delayed on waking
	var asleep_sight := Owner.announce("citizen_death", [
		{"channel": "sight", "perceiver": "citizen", "state": "asleep",
			"distance": 3, "barrier": "none", "z_gap": 0}])
	check(not asleep_sight["fires"], "asleep sight silent")
	var asleep_sound := Owner.announce("ambush", [
		{"channel": "sound", "perceiver": "citizen", "state": "asleep",
			"distance": 3, "barrier": "none", "z_gap": 0}])
	check(asleep_sound["fires"] and asleep_sound["delay"] == "on_waking", "asleep sound delayed")
	# occlusion: wall blocks sight, caps sound; door caps harder
	check(Owner.perceive("sight", "citizen", "awake", 3, "wall", 0)["verdict"] == "never", "wall blocks sight")
	check(Owner.perceive("sound", "citizen", "awake", 5, "wall", 0)["verdict"] == "perceives", "sound through wall near")
	check(Owner.perceive("sound", "citizen", "awake", 8, "wall", 0)["verdict"] == "never", "sound through wall far")
	check(Owner.perceive("sound", "citizen", "awake", 5, "closed_door", 0)["verdict"] == "never", "door caps sound")
	check(Owner.perceive("sound", "citizen", "awake", 5, "fluid", 0)["verdict"] == "never", "fluid blocks sound")
	check(Owner.perceive("sight", "citizen", "awake", 3, "none", 1)["verdict"] == "never", "z blocks sight")
	# perceiver classes: trap source not witness, pet alone no relay
	check(Owner.perceive("sight", "trap", "awake", 1, "none", 0)["verdict"] == "never", "trap not witness")
	var pet := Owner.announce("theft", [
		{"channel": "sight", "perceiver": "pet", "state": "awake",
			"distance": 2, "barrier": "none", "z_gap": 0}])
	check(pet["fires"] and pet["delay"] == "relay_observed_by_citizen", "pet relay only")
	# survivor report delayed on return, pet cannot carry it
	check(Owner.perceive("survivor_report", "citizen", "awake", 99, "wall", 3)["delay"] == "on_return_to_eligible_perceiver", "survivor on return")
	check(Owner.perceive("survivor_report", "pet", "awake", 1, "none", 0)["verdict"] == "never", "pet no survivor report")
	# states: deaf/blind/unconscious/off-map never on their channel
	check(Owner.perceive("sound", "citizen", "deaf", 1, "none", 0)["verdict"] == "never", "deaf no sound")
	check(Owner.perceive("sight", "citizen", "blind", 1, "none", 0)["verdict"] == "never", "blind no sight")
	check(Owner.perceive("sight", "citizen", "unconscious", 1, "none", 0)["verdict"] == "never", "unconscious nothing")
	check(Owner.perceive("sound", "citizen", "off_map", 1, "none", 0)["verdict"] == "never", "off-map nothing")
	# omniscient classes labelled ruling, never classic fact
	for c in ["birth_citizen", "strange_mood", "made_artifact"]:
		var a := Owner.announce(c, [])
		check(a["fires"] and a["note"].contains("never classic fact"), "omniscient ruling " + c)
		check(Owner.channel_row(c)["omniscient_ruling"].contains("faithful-versus-repaired"), "ruling row " + c)
	# refusals
	check(not Owner.channel_row("bogus")["ok"], "unknown class refused")
	check(not Owner.perceive("bogus", "citizen", "awake", 1, "none", 0)["ok"], "unknown channel refused")
	check(not Owner.perceive("sight", "bogus", "awake", 1, "none", 0)["ok"], "unknown perceiver refused")
	check(not Owner.perceive("sight", "citizen", "bogus", 1, "none", 0)["ok"], "unknown state refused")
	check(not Owner.perceive("sight", "citizen", "awake", -1, "none", 0)["ok"], "negative distance refused")
	check(not Owner.announce("bogus", [])["ok"], "unknown announce refused")
	if fails == 0:
		print("verify_prompt_12_33_gate PASS PARTIAL census=21 VERIFY-29.1-audibility open")
		quit(0)
	else:
		print("verify_prompt_12_33_gate FAIL count=", fails)
		quit(1)
