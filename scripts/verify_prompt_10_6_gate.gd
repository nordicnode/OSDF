extends SceneTree
## Prompt 10.6 gate PASS PARTIAL.
const Owner := preload("res://scripts/pre_reveal_disclosure.gd")
func _init() -> void:
	var fails := []
	var rows := Owner.census()
	if rows.size() != 72: fails.append("census")
	for r in rows:
		if not r["ok"] or not str(r["hazards"]).contains("repaired-interim") \
				or r["label"] != Owner.LABEL \
				or not str(r["tuple"]).contains("70.34") \
				or not str(r["transfer"]).contains("player-side"):
			fails.append("row " + str(r.get("surface", "?")))
	if not Owner.GENUINE["reveal_all_history_worldgen"] \
			or not Owner.GENUINE["legends_binds"] \
			or Owner.GENUINE["counts_pre_choice"] \
			or Owner.GENUINE["ceiling_evidenced"]:
		fails.append("genuine pin")
	# withheld facts identical regardless of truth, pre-choice and reveal-NO
	for s in Owner.SURFACES:
		for f in ["site_count", "civ_count"]:
			for c in ["pre_choice", "reveal_no"]:
				var a = Owner.surface(s, f, c, "Sites 13/30")
				var b = Owner.surface(s, f, c, "Sites 29/30")
				if a["shown"] != b["shown"] or str(a["shown"]).contains("13"):
					fails.append("leak " + s + f + c)
	# entitled selection facts shown; revealed truth only inside legends
	if not str(Owner.surface("world_list", "world_name", "pre_choice", "")["shown"]).contains("entitled"):
		fails.append("entitled")
	if not str(Owner.surface("legends_entry", "site_count", "reveal_all", "Sites 13/30")["shown"]).contains("13/30"):
		fails.append("revealed")
	if str(Owner.surface("world_list", "site_count", "reveal_all", "Sites 13/30")["shown"]).contains("13"):
		fails.append("revealed outside legends")
	# transfer marked player-side, no entitlement conversion, switch union only
	var t = Owner.transfer("dragon lair", "legends", "fortress")
	if not t["ok"] or not t["marked"] or t["dwarf_entitlement"] \
			or t["fortress_entitlement"] or t["civilisation_entitlement"]:
		fails.append("transfer")
	if Owner.surface("nope", "world_name", "pre_choice", "")["ok"] \
			or Owner.surface("world_list", "nope", "pre_choice", "")["ok"] \
			or Owner.surface("world_list", "world_name", "nope", "")["ok"] \
			or Owner.transfer("x", "nope", "fortress")["ok"]:
		fails.append("unknown accepted")
	if fails.is_empty():
		print("verify_prompt_10_6_gate PASS PARTIAL census=72")
		quit(0)
	else:
		print("verify_prompt_10_6_gate FAIL ", fails)
		quit(1)
