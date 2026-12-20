extends SceneTree
## Prompt 7.12 gate PARTIAL.
const Owner = preload("res://scripts/camera_probe_boundary.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 25, "census 5x5")
	for r in rows:
		check(r["ok"], "row ok")
		check(r["verify"] == "VERIFY-40.18-7-12-knowledge", "verify row")
		check("interim" in r["label"], "interim label")
		for k in ["subject", "knower", "learning_channel",
				"ceiling", "leakage", "propagation",
				"persistence", "correction", "save_load",
				"response", "repeated_probing",
				"stale_form", "hazards"]:
			check(String(r[k]).length() > 0, "tuple field " + k)
	check(Owner.GENUINE["look_follow_key"] == "F", "look follow F")
	check(Owner.GENUINE["hotkey_zoom_key"] == "z", "hotkey zoom z")
	check(not Owner.GENUINE["refusal_wording_evidenced"], "refusal unevidenced")
	# NCND: four unentitled states identical per probe.
	for p in Owner.PROBES:
		var base: String = Owner.row(p, "hidden")["response"]
		for s in ["dead", "absent", "departed"]:
			check(Owner.row(p, s)["response"] == base,
				"NCND identical " + p + " " + s)
		check(Owner.row(p, "discovered")["response"] != base,
			"discovered distinct " + p)
	# Repeated probing: byte-identical refusals.
	var first := Owner.probe("follow", false, Vector3i(1, 2, 3))
	for i in 5:
		check(Owner.probe("follow", false, Vector3i(9, 9, 9)) == first,
			"repeated probe identical, no triangulation")
	check(not first["available"], "unentitled unavailable")
	check(first["camera_motion"] == "none", "no camera motion leak")
	var ent := Owner.probe("location_hotkey", true, Vector3i(4, 5, 6))
	check(ent["available"] and ent["centre"] == Vector3i(4, 5, 6),
		"entitled stored coordinate, no live snap")
	check(not Owner.probe("bogus", true, Vector3i.ZERO)["ok"],
		"unknown probe refused")
	check(not Owner.row("follow", "bogus")["ok"],
		"unknown state refused")
	if failures == 0:
		print("verify_prompt_7_12_gate PASS PARTIAL")
	quit(1 if failures > 0 else 0)
