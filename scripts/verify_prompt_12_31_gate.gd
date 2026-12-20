extends SceneTree
## Prompt 12.31 gate. PASS PARTIAL only: VRF-12.31 open.
const Owner := preload("res://scripts/announcement_entitlement.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 34, "census 29 families + 5 stale")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled " + r["family"])
	check(not Owner.GENUINE["citizen_death_pause"], "death no pause pin")
	check(Owner.GENUINE["made_artifact_box"] and Owner.GENUINE["crime_witness_box"], "BOX pins")
	check(not Owner.GENUINE["found_dead_label"] and not Owner.GENUINE["siege_label"], "no-label pins")
	check(not Owner.GENUINE["entitlement_evidenced"], "entitlement interim")
	# no global rule: mixed fires values present
	var fires := {}
	for f in Owner.ROWS:
		fires[Owner.ROWS[f][0]] = true
	check(fires.size() == 6, "per-family not global")
	# sealed death: nothing fires, no BOX/pause/recenter leak
	var sealed := Owner.entitled("CITIZEN_DEATH", false, false, false)
	check(not sealed["entitled"] and not sealed["line"] and not sealed["box"]
		and not sealed["pause"] and not sealed["recenter"], "sealed death silent")
	# witnessed / discovered death fires, still no pause per pin
	check(Owner.entitled("CITIZEN_DEATH", true, false, false)["line"], "witnessed death")
	var found := Owner.entitled("CITIZEN_DEATH", false, true, false)
	check(found["line"] and not found["pause"], "found death no pause")
	# missing only at threshold
	check(not Owner.entitled("CITIZEN_MISSING", false, false, false)["line"], "missing early silent")
	check(Owner.entitled("CITIZEN_MISSING", false, false, true)["line"], "missing threshold")
	# omniscient rows fire unwitnessed, ruled not accidental
	var birth := Owner.entitled("BIRTH_CITIZEN", false, false, false)
	check(birth["line"] and birth["pause"] and birth["recenter"], "birth omniscient P:R")
	check(Owner.entitled("STRANGE_MOOD", false, false, false)["line"], "mood omniscient")
	# discovery rows gated whole-response incl BOX
	var feat := Owner.entitled("FEATURE_DISCOVERY", false, false, false)
	check(not feat["line"] and not feat["box"] and not feat["pause"], "feature gated BOX")
	check(Owner.entitled("FEATURE_DISCOVERY", false, true, false)["box"], "feature BOX on discovery")
	# crime witness only, alias naming
	check(not Owner.entitled("CRIME_WITNESS_STOLEN", false, true, false)["line"], "crime needs witness")
	check(Owner.entitled("CRIME_WITNESS_STOLEN", true, false, false)["box"], "crime BOX witnessed")
	check(Owner.row("CRIME_WITNESS_STOLEN")["naming"].contains("alias"), "alias naming")
	# no-label rows never fire; siege banner not announcement
	for f in ["FOUND_DEAD", "MOOD_FAILURE", "POSSESSION", "INSANITY"]:
		check(not Owner.entitled(f, true, true, true)["line"], "no label " + f)
	var siege := Owner.entitled("SIEGE", true, true, true)
	check(siege["banner"] and not siege["line"], "siege banner")
	# missing-to-found sequence exact
	check(Owner.missing_sequence(false, false, false)["lines"].is_empty(), "seq silent")
	check(Owner.missing_sequence(false, true, false)["lines"].size() == 1, "seq missing")
	var full := Owner.missing_sequence(false, true, true)
	check(full["lines"].size() == 2 and not full["backdated"], "seq found not backdated")
	check(Owner.missing_sequence(true, false, false)["lines"].size() == 1, "seq witnessed")
	# stale forms
	check(Owner.stale_hearing("visitor_witness_leaves")["date_form"].contains("never"), "visitor leaves")
	check(Owner.stale_hearing("theft_under_alias")["naming"].contains("alias"), "theft alias")
	check(not Owner.row("bogus")["ok"], "unknown family refused")
	check(not Owner.entitled("bogus", true, true, true)["ok"], "unknown entitled refused")
	check(not Owner.stale_hearing("bogus")["ok"], "unknown stale refused")
	if fails == 0:
		print("verify_prompt_12_31_gate PASS PARTIAL census=34 VRF-12.31-announcement-entitlement open")
		quit(0)
	else:
		print("verify_prompt_12_31_gate FAIL count=", fails)
		quit(1)
