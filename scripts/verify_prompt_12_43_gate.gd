extends SceneTree
## Prompt 12.43 gate. PASS PARTIAL naming
## VERIFY-30.3-substitution-on-cancel while open.
const Owner = preload("res://scripts/material_cancellation_recovery.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	if not g["cancel_job_display_only"]: fails.append("cancel pin")
	if not g["item_forbid_bind"]: fails.append("forbid pin")
	if not g["flux_reaction_class"]: fails.append("flux pin")
	if g["substitution_breadth_evidenced"]:
		fails.append("breadth unevidenced")
	var rows: Array = Owner.census()
	if rows.size() != 5: fails.append("census 5 got %d" % rows.size())
	var breadths := {}
	for r in rows:
		if not r["ok"]: fails.append("row ok")
		for f in ["input", "transformation", "substitution",
				"protected", "retained", "byproduct",
				"provenance", "backoff", "refusal", "faithful"]:
			if String(r[f]).is_empty():
				fails.append("tuple " + f)
		if r["protected"].find("economic_reserved") < 0:
			fails.append("protected exclusion printed")
		breadths[r["reason"]] = r["substitution"]
	# Distinct reason classes, never one collapsed retry.
	if breadths["missing"] == breadths["forbidden"]:
		fails.append("missing vs forbidden distinct")
	if breadths["reserved"] == breadths["unreachable"]:
		fails.append("reserved vs unreachable distinct")
	# Check legs: missing + permitted substitute recovers,
	# no repeat line; only reserved stone refuses and the
	# protected item is not consumed; no stone waits.
	var a: Dictionary = Owner.evaluate("missing", "permitted")
	if a["verdict"].find("substitute") < 0: fails.append("leg substitute")
	if a["repeat_line"]: fails.append("no spam beside substitute")
	var b: Dictionary = Owner.evaluate("missing", "economic_reserved")
	if b["verdict"].find("refuse") < 0: fails.append("leg reserved refuse")
	if b["consumed"].find("not consumed") < 0:
		fails.append("protected not consumed")
	if b["refusal"].find("economic_reserved") < 0:
		fails.append("refusal names exclusion")
	if b["backoff"].find("unchanged") < 0:
		fails.append("refusal backoff unchanged")
	var c: Dictionary = Owner.evaluate("missing", "none")
	if c["verdict"].find("wait") < 0: fails.append("leg none waits")
	# Every protected class refused for every reason.
	for reason in Owner.REASONS:
		for p in Owner.PROTECTED:
			var e: Dictionary = Owner.evaluate(reason, p)
			if e["verdict"].find("refuse") < 0:
				fails.append("protected refuse " + reason + p)
	# Refusals.
	if Owner.row("bogus")["ok"]: fails.append("unknown reason")
	if Owner.evaluate("missing", "bogus")["ok"]:
		fails.append("unknown candidate")
	if fails.is_empty():
		print("verify_prompt_12_43_gate PASS PARTIAL census 5 VERIFY-30.3-substitution-on-cancel")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
