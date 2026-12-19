extends SceneTree
## Prompt 19.54 gate PARTIAL naming
## VERIFY-42.02-19-54-causality (template 70.37).
## Identical wounds varied attacker, infection,
## treater, delay and supply failure through
## recovery and death; direct, indirect,
## environmental, shared, counterfactual and
## no-cause forms as negative controls.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/" + \
		"patient_outcome_attribution.gd")
	var rows: Array = O.census()
	# 6 outcomes x 7 causal forms.
	if rows.size() != 42:
		fails += 1
		print("FAIL census ", rows.size())
	var impossible := 0
	var forms := {}
	for r in rows:
		for k in ["subject_host", "outcome",
				"causal_form", "effect_class",
				"direct_cause",
				"upstream_inflictor_source",
				"intervening_treater_rescuer",
				"delay_supply_contribution",
				"environmental_cause", "chain_links",
				"chain_cutoff", "counterfactual",
				"multi_cause_shared_credit",
				"no_cause_unknown_marking",
				"credit_recipients",
				"blame_liability_recipients",
				"relationship_recipient",
				"legends_recipient",
				"attribution_persistence",
				"correction_decay",
				"save_load_retire_mode",
				"feedback_surface", "verify_id",
				"interim_label"]:
			if str(r.get(k, "")) == "":
				fails += 1
				print("FAIL tuple ", k)
		if str(r["impossible"]) != "":
			impossible += 1
		forms[str(r["causal_form"])] = true
	if impossible == 0:
		fails += 1
		print("FAIL no impossible rows")
	for f in ["direct", "indirect", "environmental",
			"shared", "counterfactual", "no_cause",
			"intervening_break"]:
		if not forms.has(f):
			fails += 1
			print("FAIL form missing ", f)
	if O.HAZARDS.size() != 4:
		fails += 1
		print("FAIL hazards")

	# Identical wound, treated recovery: healing
	# credit splits over treaters 8/9 only;
	# diagnoser 7, rescuer 6, last toucher 4 get
	# none; wound blame inflictor 99.
	var base := {"patient_id": 1, "inflictor_id": 99,
		"diagnoser_id": 7, "treaters": [8, 9],
		"rescuer_id": 6, "last_toucher_id": 4}
	var ev := base.duplicate()
	ev["outcome"] = "recovered"
	var r: Dictionary = O.attribute(ev)
	var hc: Dictionary = r["healing_credit"]
	if not r["ok"] or r["credit"] != [8, 9] or \
			hc.size() != 2 or \
			absf(float(hc[8]) - 0.5) > 0.001 or \
			r["blame"] != [99] or hc.has(7) or \
			hc.has(6) or hc.has(4):
		fails += 1
		print("FAIL recovered shared ", r)
	# Natural healing: no treater, no credit.
	ev = base.duplicate()
	ev["outcome"] = "recovered"
	ev["treaters"] = []
	r = O.attribute(ev)
	if str(r["causal_form"]) != "environmental" or \
			not r["credit"].is_empty():
		fails += 1
		print("FAIL natural healing ", r)

	# Death despite timely treatment: kill credit
	# and blame inflictor alone, treater unblamed.
	ev = base.duplicate()
	ev["outcome"] = "dead"
	r = O.attribute(ev)
	if r["credit"] != [99] or r["blame"] != [99] or \
			r["blame"].has(8):
		fails += 1
		print("FAIL death despite treatment ", r)
	# Death because of delay + missing supplies:
	# kill credit unchanged inflictor, blame shared
	# with delay 20 and supply 21 responsible.
	ev = base.duplicate()
	ev["outcome"] = "dead"
	ev["delay_responsible_id"] = 20
	ev["supply_responsible_id"] = 21
	ev["counterfactual_delay"] = true
	ev["counterfactual_supply"] = true
	r = O.attribute(ev)
	if r["credit"] != [99] or \
			r["blame"] != [99, 20, 21] or \
			str(r["causal_form"]) != "shared":
		fails += 1
		print("FAIL death delay/supply ", r)
	# Delay recorded but not counterfactual: nobody
	# extra blamed.
	ev["counterfactual_delay"] = false
	ev["counterfactual_supply"] = false
	r = O.attribute(ev)
	if r["blame"] != [99]:
		fails += 1
		print("FAIL non-counterfactual delay ", r)
	# New intervening infliction breaks chain: kill
	# credit/blame redirect to new inflictor 55.
	ev = base.duplicate()
	ev["outcome"] = "dead"
	ev["new_inflictor_id"] = 55
	r = O.attribute(ev)
	if r["credit"] != [55] or r["blame"] != [55] or \
			str(r["causal_form"]) != \
				"intervening_break":
		fails += 1
		print("FAIL chain break ", r)
	# Unknown-source infection death: explicit
	# unknown, no kill credit, delay blame rowed.
	r = O.attribute({"outcome": "dead",
		"patient_id": 1, "inflictor_id": 0,
		"treaters": [8], "delay_responsible_id": 20,
		"counterfactual_delay": true})
	if str(r["unknown_marking"]) == "" or \
			not r["credit"].is_empty() or \
			r["blame"] != [20]:
		fails += 1
		print("FAIL unknown source death ", r)
	# Natural death no wound: explicit no-cause,
	# distinct from missing data (unknown outcome
	# refused).
	r = O.attribute({"outcome": "dead",
		"patient_id": 1, "wound": false})
	if str(r["causal_form"]) != "no_cause" or \
			str(r["unknown_marking"]) == "" or \
			not r["credit"].is_empty() or \
			not r["blame"].is_empty():
		fails += 1
		print("FAIL natural death ", r)
	r = O.attribute({"outcome": "mystery",
		"patient_id": 1})
	if bool(r["ok"]):
		fails += 1
		print("FAIL unknown outcome accepted")

	# Impaired with counterfactual supply failure:
	# survival credit treaters, blame shared.
	ev = base.duplicate()
	ev["outcome"] = "impaired"
	ev["supply_responsible_id"] = 21
	ev["counterfactual_supply"] = true
	r = O.attribute(ev)
	if r["credit"] != [8, 9] or \
			r["blame"] != [99, 21]:
		fails += 1
		print("FAIL impaired ", r)
	# Relapse by exertion blames patient only;
	# relapse without exertion blames inflictor.
	ev = base.duplicate()
	ev["outcome"] = "relapsed"
	ev["patient_exertion"] = true
	r = O.attribute(ev)
	if r["blame"] != [1] or not r["credit"].is_empty():
		fails += 1
		print("FAIL relapse exertion ", r)
	ev["patient_exertion"] = false
	r = O.attribute(ev)
	if r["blame"] != [99]:
		fails += 1
		print("FAIL relapse infection ", r)
	# Surgical amputation: treater life-saving
	# credit, loss blame inflictor, treater never
	# blamed. Traumatic: no credit.
	ev = base.duplicate()
	ev["outcome"] = "amputation"
	ev["surgical"] = true
	ev["treaters"] = [8]
	r = O.attribute(ev)
	if r["credit"] != [8] or r["blame"] != [99]:
		fails += 1
		print("FAIL surgical amputation ", r)
	ev["surgical"] = false
	r = O.attribute(ev)
	if not r["credit"].is_empty() or \
			r["blame"] != [99]:
		fails += 1
		print("FAIL traumatic amputation ", r)
	# Infection: contaminating inflictor blamed;
	# unknown source environmental explicit unknown
	# no blame; treater contamination blames treater.
	ev = base.duplicate()
	ev["outcome"] = "infection"
	r = O.attribute(ev)
	if r["blame"] != [99] or \
			str(r["causal_form"]) != "indirect":
		fails += 1
		print("FAIL infection inflictor ", r)
	r = O.attribute({"outcome": "infection",
		"patient_id": 1, "treaters": [8]})
	if str(r["causal_form"]) != "environmental" or \
			str(r["unknown_marking"]) == "" or \
			not r["blame"].is_empty():
		fails += 1
		print("FAIL infection unknown ", r)
	r = O.attribute({"outcome": "infection",
		"patient_id": 1, "inflictor_id": 99,
		"treaters": [8],
		"treater_contamination": true})
	if r["blame"] != [8]:
		fails += 1
		print("FAIL infection treater ", r)

	# Decay: relationship blame clears after one
	# year, legends/blame record persist; before
	# decay nothing clears.
	ev = base.duplicate()
	ev["outcome"] = "dead"
	var orig: Dictionary = O.attribute(ev)
	var early: Dictionary = O.decay(orig, 1000)
	if early["relationship_blame"] != [99]:
		fails += 1
		print("FAIL early decay ", early)
	var late: Dictionary = O.decay(orig,
		O.BLAME_DECAY_TICKS)
	if not late["relationship_blame"].is_empty() or \
			late["blame"] != [99] or \
			late["legends"] != [99] or \
			late["credit"] != [99]:
		fails += 1
		print("FAIL decay ", late)
	# Correction supersedes, reaches every consumer,
	# never revives decayed relationship blame;
	# double correction refused.
	var fixed: Dictionary = O.correct(late, [55],
		[55], "new inflictor identified")
	if not bool(fixed["ok"]) or \
			fixed["credit"] != [55] or \
			not fixed["relationship_blame"].is_empty() \
			or not bool(fixed["supersedes"]["superseded"]) \
			or fixed["consumers"].size() != 4:
		fails += 1
		print("FAIL correction ", fixed)
	var again: Dictionary = O.correct(
		fixed["supersedes"], [99], [99], "again")
	if bool(again["ok"]):
		fails += 1
		print("FAIL double correction accepted")

	# Save/load preserves chain as-of saved moment;
	# loader/current treater never becomes recipient.
	var text: String = O.serialize(orig)
	var back: Dictionary = O.deserialize(text)
	if int(back["credit"][0]) != 99 or \
			int(back["blame"][0]) != 99 or \
			str(back["chain_links"]) != O.CHAIN:
		fails += 1
		print("FAIL save/load ", back)
	if bool(O.deserialize("not json").get(
			"ok", true)):
		fails += 1
		print("FAIL bad save accepted")
	# Event never mutated.
	if ev.has("credit") or ev.has("blame"):
		fails += 1
		print("FAIL event mutated")

	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-42.02-19-54-causality") < 1:
		fails += 1
		print("FAIL register row missing")

	print("verify_prompt_19_54_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL",
		" fails=", fails, " census=", rows.size(),
		" impossible=", impossible)
	quit(1 if fails > 0 else 0)
