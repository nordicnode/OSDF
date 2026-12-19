extends SceneTree
## Prompt 4.11 gate PASS PARTIAL: precedence + overlay
## census complete, no disclosure by hidden contents,
## flip exactly at event tick, stepping equals live.
const Owner := preload("res://scripts/visibility_precedence.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 10, "case census 10")
	for r in rows:
		for k in ["entity","knower","surface","timing","grade",
				"as_of","staleness","naming","verdict","form"]:
			check(r.has(k) and str(r[k]) != "", "predicate field " + k)
		check("VRF-4.11-visibility-precedence" in r["verify"], "verify row")
		check("interim" in r["label"] and "non-classic" in r["label"], "interim")
		check("AMBUSH" in r["genuine_pins"], "genuine pin")
	# Withholding rows never draw the hidden thing.
	for c in ["undiscovered_ambusher_revealed_tile",
			"undiscovered_thief_revealed_tile",
			"undiscovered_snatcher_revealed_tile"]:
		check(Owner.verdict(c)["verdict"] == "drawn_as_underlying_known_tile", c)
	for c in ["creature_unrevealed_adjacent_revealed",
			"hidden_tile_contents_noise",
			"corpse_item_contaminant_unrevealed"]:
		check(Owner.verdict(c)["verdict"] == "drawn_as_noise", c)
	check(Owner.verdict("discovered_hostile_revealed_tile")["verdict"] == "drawn", "discovered drawn")
	check(Owner.verdict("nonsense").is_empty(), "unknown case refused")
	# Overlays: hidden contents change nothing.
	check(Owner.overlay_census().size() == 8, "overlay census 8")
	for o in Owner.OVERLAYS:
		var a: Dictionary = Owner.overlay(o, 5, 0, true, false)
		var b: Dictionary = Owner.overlay(o, 5, 99, true, true)
		check(a["count"] == b["count"] and a["valid"] == b["valid"], o + " hidden-invariant")
		check(b["hidden_may_change"] == false, o + " no sampling")
	check(Owner.overlay("nonsense", 0, 0, true, false).is_empty(), "unknown overlay refused")
	# Flip exactly at event tick, no early flicker; stepping = live.
	for t in range(90, 111):
		var expect := "drawn" if t >= 100 else "drawn_as_underlying_known_tile"
		check(Owner.drawn_at(t, 100) == expect, "flip tick " + str(t))
		check(Owner.stepping_verdict(t, 100) == Owner.drawn_at(t, 100), "stepping=live")
	check(Owner.hazards().size() == 4, "hazards 4")
	if fails == 0:
		print("verify_prompt_4_11_gate PASS PARTIAL VRF-4.11-visibility-precedence")
	else:
		print("verify_prompt_4_11_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
