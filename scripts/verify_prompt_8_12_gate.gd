extends SceneTree
## Prompt 8.12 gate PARTIAL.
const Owner = preload(
	"res://scripts/disambiguator_entitlement.gd")
var failures := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		failures += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 24, "census 6x4")
	for r in rows:
		check(r["ok"], "row ok")
		for k in ["knowledge_state", "fallback",
				"ordering", "stability",
				"discovery"]:
			check(String(r[k]).length() > 0,
				"tuple " + k)
		check("interim" in r["label"], "label")
		check(r["verify"].size() == 2, "verify")
		for f in r["components"]:
			check(f in ["profession", "title",
				"nickname"], "entitled only")
	check(Owner.GENUINE["unit_list_form"] ==
		"<Name>, <profession/title>", "pin")
	check(not Owner.GENUINE[
		"disambiguator_evidenced"], "honest")
	# Alias-hidden colliders: identical+PARTIAL.
	var a := Owner.resolve("unit_list", [
		{"id": "u1", "clipped": "Meng Urdim",
			"entitled": {}},
		{"id": "u2", "clipped": "Meng Urdim",
			"entitled": {}}])
	check(a["partial"], "collision partial")
	check(a["rendered"]["u1"] ==
		a["rendered"]["u2"], "identical rows")
	# Entitled profession separates.
	var b := Owner.resolve("unit_list", [
		{"id": "u1", "clipped": "Meng Urdim",
			"entitled": {"profession": "Bowyer"}},
		{"id": "u2", "clipped": "Meng Urdim",
			"entitled": {"profession": "Miner"}}])
	check(not b["partial"], "separated")
	check(b["rendered"]["u1"] ==
		"Meng Urdim, Bowyer", "form")
	# Same entitled value: still identical.
	var c := Owner.resolve("unit_list", [
		{"id": "u1", "clipped": "Meng",
			"entitled": {"profession": "Miner"}},
		{"id": "u2", "clipped": "Meng",
			"entitled": {"profession": "Miner"}}])
	check(c["partial"], "same value partial")
	# Discovery: field appears, rows separate
	# only from that moment (new resolve).
	var d := Owner.resolve("unit_list", [
		{"id": "u1", "clipped": "Meng Urdim",
			"entitled": {"title": "expedition leader"}},
		{"id": "u2", "clipped": "Meng Urdim",
			"entitled": {"title": "Miner"}}])
	check(not d["partial"], "discovery separates")
	# No synthetic index ever appended.
	for res in [a, b, c, d]:
		for id in res["rendered"]:
			check(not String(res["rendered"][id])
				.ends_with("1"), "no index")
			check(not String(res["rendered"][id])
				.ends_with("2"), "no index2")
	# Refusals.
	check(not Owner.table_row("x", "look")["ok"],
		"unknown class refused")
	check(not Owner.resolve("x", [])["ok"],
		"unknown surface refused")
	if failures == 0:
		print("PASS PARTIAL verify_prompt_8_12_gate")
	else:
		print("FAILURES: ", failures)
	quit(1 if failures else 0)
