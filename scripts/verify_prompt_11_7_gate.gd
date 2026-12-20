extends SceneTree
## Prompt 11.7 gate PASS PARTIAL.
const Owner := preload("res://scripts/alert_legibility.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 30: fails.append("census")
	for r in rows:
		if not r["ok"] or r["label"] != Owner.LABEL \
				or not str(r["hazards"]).contains("repaired-interim") \
				or not str(r["legend"]).contains("27.7") \
				or not str(r["multiplicity"]).contains("stable cause ID"):
			fails.append("row " + str(r.get("class", "?")))
	if not Owner.GENUINE["fps_default_off"] or not Owner.GENUINE["idlers_top_default"] \
			or not Owner.GENUINE["siege_word_beside_paused"] \
			or Owner.GENUINE["single_letter_evidenced"] \
			or Owner.GENUINE["refcount_evidenced"]:
		fails.append("genuine pin")
	# two causes one letter: ending one keeps it, ending last clears
	var causes := {"siege_a": {"entitled": true, "subject_alive": true},
		"siege_b": {"entitled": true, "subject_alive": true}}
	if not Owner.shown(causes): fails.append("shown")
	causes = Owner.end_cause(causes, "siege_a")
	if not Owner.shown(causes): fails.append("cleared under live cause")
	causes = Owner.rename_subject(causes, "siege_b")
	if not Owner.shown(causes): fails.append("rename dropped cause")
	causes = Owner.destroy_subject(causes, "siege_b")
	if Owner.shown(causes): fails.append("latched past all causes")
	# unentitled cause never shows
	if Owner.shown({"hidden": {"entitled": false, "subject_alive": true}}):
		fails.append("unentitled leak")
	# precision: idlers exact, fps sub-cadence identical within bucket
	if Owner.idlers_figure(17) != "Idlers: 17": fails.append("idlers")
	if Owner.cadence_bucket(100) != Owner.cadence_bucket(499): fails.append("bucket")
	if Owner.fps_figure(59.9, 0, 60.4) != Owner.fps_figure(12.0, 0, 60.4):
		fails.append("sub-cadence leak")
	if Owner.fps_figure(60.9, 0, 60.9) != "60": fails.append("fps trunc")
	if fails.is_empty():
		print("verify_prompt_11_7_gate PASS PARTIAL census 30")
		quit(0)
	else:
		push_error("verify_prompt_11_7_gate FAIL " + str(fails))
		quit(1)
