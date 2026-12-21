extends SceneTree
## Prompt 15.20 gate PARTIAL: look-panel causal display
## census 5 effects x 3 bases x 4 chain lengths x 3
## staleness states = 180 impossible/no-evidence rows, no
## classic look-panel cause line; interim project line
## basis discipline (record/belief/truth), unknown distinct
## from explicit no-cause, no nearest/owner/last-toucher
## fill, superseded blame marked.
## VERIFY-42.21-15-20-causality.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var L = load("res://scripts/look_panel_causal_display.gd")
	if not L.validate().is_empty():
		fails += 1; lines.append("validate " + str(L.validate()))
	var impossible := 0
	for ef in L.EFFECTS:
		for b in L.BASES:
			for c in L.CHAIN_LENGTHS:
				for s in L.STALENESS:
					if L.resolve(ef, b, c, s)["verdict"] \
							== "impossible_no_evidence":
						impossible += 1
	lines.append("effects=%d bases=%d chains=%d staleness=%d impossible_no_evidence=%d" % [L.EFFECTS.size(), L.BASES.size(), L.CHAIN_LENGTHS.size(), L.STALENESS.size(), impossible])
	if impossible != 180:
		fails += 1; lines.append("census")
	var bel = L.interim_line({"basis": "belief",
		"record_cause": "unknown killer", "witnessed": false,
		"nearest_agent": "Urist", "last_toucher": "Urist"})
	if bel["verdict"] != "unknown_cause" \
			or bel["line"].contains("Urist"):
		fails += 1; lines.append("belief leak")
	var unk = L.interim_line({"basis": "record",
		"record_cause": ""})
	var noc = L.interim_line({"basis": "record",
		"explicit_no_cause": true})
	if unk["marking"] == noc["marking"]:
		fails += 1; lines.append("unknown/no-cause")
	var N = load("res://scripts/look_target_transitions.gd")
	if not N.validate().is_empty():
		fails += 1; lines.append("15.19 neighbour")
	var K = load("res://scripts/look_knowledge_ceiling.gd")
	if not K.validate().is_empty():
		fails += 1; lines.append("15.18 neighbour")
	var F = load("res://scripts/look_panel_freshness.gd")
	if not F.validate().is_empty():
		fails += 1; lines.append("15.17 neighbour")
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-42.21-15-20-causality") != 1:
		fails += 1; lines.append("register")
	print("verify_prompt_15_20_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
