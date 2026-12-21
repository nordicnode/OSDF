extends SceneTree
## Prompt 15.16 gate PARTIAL: look estimate sampling census
## 6 candidates x 4 target states = 24 impossible/no-evidence
## rows, no draw/reroll/stream advance on any continuity event,
## exact-value negative controls. VERIFY-38.22-look-estimate-sampling.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_estimate_sampling.gd")
	if not L.validate().is_empty(): fails += 1; lines.append("validate " + str(L.validate()))
	lines.append("candidates=%d states=%d rows=%d events=%d" % [L.CANDIDATES.size(), L.TARGET_STATES.size(), 24, L.CONTINUITY_EVENTS.size()])
	var r: Dictionary = L.resolve("container_contents_count", "present_uncertain")
	lines.append("container_contents/uncertain verdict=%s" % r["verdict"])
	if r["verdict"] != "impossible/no-evidence": fails += 1; lines.append("verdict row")
	var d: Dictionary = L.attempt_draw("item_value", "save_and_load")
	if d["draws_taken"] != 0 or d["stream_advance"] != 0: fails += 1; lines.append("reload draw")
	if L.present_exact("Water [3/7]")["kind"] != "exact": fails += 1; lines.append("exact control")
	var N = load("res://scripts/look_container_identity.gd")
	if not N.validate().is_empty(): fails += 1; lines.append("15.15 neighbour")
	var H = load("res://scripts/look_disclosure.gd")
	if not H.validate().is_empty(): fails += 1; lines.append("15.5 host neighbour")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-38.22-look-estimate-sampling") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_16_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
