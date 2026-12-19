extends RefCounted
## Prompt 19.48 sole owner: diagnosis knowledge
## partition. Host 19.4 cited, restated none;
## neighbours 19.40/19.43 cited, not re-audited.
## Template owner 70.34 cited, never redefined;
## registers 140.20/444.17 by label only.
## Exact evidence: genuine interface.txt pins only
## A_STATUS_HEALTH, UNITVIEW_HEALTH and
## D_STATUS_OVERALL_HEALTH_RECENTER keys; 19.4 health
## surface shows Undiagnosed/Diagnosed states. No
## staged genuine scene pins knower ceilings, leakage,
## propagation or forgetting, so every ceiling below
## is interim/project-chosen/non-classic, PARTIAL
## naming VERIFY-40.02-19-48-knowledge. No invented
## odds, prognosis or knower marker on screen.
const TEMPLATE_OWNER := "70.34"
const VERIFY_ID := "VERIFY-40.02-19-48-knowledge"
const CONDITIONS: Array[String] = [
	"visible_wound", "internal_injury", "infection",
	"syndrome", "absent"]
const KNOWERS: Array[String] = [
	"patient", "diagnoser", "treater", "fortress",
	"player"]
const STAGES: Array[String] = [
	"undiagnosed", "symptom_known", "diagnosed",
	"stale_after_recovery", "stale_after_worsening"]
const HAZARDS: Array = [
	["undiagnosed_condition_in_lists_or_treatment",
		"repaired interim: generic undiagnosed entry " +
		"only, no condition name, no treatment order " +
		"before diagnosis"],
	["screen_knowledge_becomes_dwarf_knowledge",
		"repaired interim: player ceiling printed " +
		"separately; no dwarf knower learns from the " +
		"screen, only symptom/diagnosis/report " +
		"channels teach in-world knowers"],
	["recovery_leaves_permanently_false_diagnosis",
		"repaired interim: stale diagnosis permits " +
		"only printed listing/treatment until " +
		"re-diagnosis correction reaches every " +
		"original recipient"],
]
const REFUSAL := "No diagnosis recorded."
const CANCELLATION := "Treatment cancelled: " + \
	"no diagnosis recorded."

static func _impossible(cond: String,
		stage: String) -> String:
	if cond == "absent" and stage != "undiagnosed":
		return "impossible: absent condition has no " + \
			"symptom, diagnosis or stale diagnosis"
	if cond == "visible_wound" and \
			stage == "undiagnosed":
		return ""
	return ""

static func _knower_state(cond: String,
		knower: String, stage: String) -> String:
	if cond == "absent":
		return "unknown"
	match stage:
		"undiagnosed":
			if cond == "visible_wound" and \
					knower in ["patient", "player"]:
				return "believed-true"
			return "unknown"
		"symptom_known":
			if knower in ["patient", "player",
					"fortress"]:
				return "believed-true"
			return "unknown"
		"diagnosed":
			if knower == "patient":
				return "believed-true"
			return "known"
		_:
			return "stale-as-of"

static func census() -> Array:
	var rows: Array = []
	for cond in CONDITIONS:
		for knower in KNOWERS:
			for stage in STAGES:
				var imp := _impossible(cond, stage)
				var diagnosed := stage in ["diagnosed",
					"stale_after_recovery",
					"stale_after_worsening"]
				rows.append({
				"subject_host": "patient condition " +
					cond + " (host 19.4 cited)",
				"condition_class": cond,
				"knower": knower,
				"stage": stage,
				"impossible": imp,
				"knower_set": "patient diagnoser " +
					"treater fortress player",
				"per_knower_state": _knower_state(
					cond, knower, stage) if imp == "" \
					else "impossible",
				"learning_channel": "symptom" if \
					stage == "symptom_known" else \
					("diagnosis then report" if \
					diagnosed else "none"),
				"discovery_moment": "diagnosis " +
					"completion" if stage == \
					"diagnosed" else "none",
				"ceiling_per_surface": "player: " +
					"generic undiagnosed entry and " +
					"symptom only before diagnosis; " +
					"in-world: no condition-specific " +
					"action before diagnosis" if not \
					diagnosed else "diagnosed problem " +
					"and its treatment columns",
				"list_visibility_before_diagnosis":
					"generic undiagnosed patient " +
					"entry, no condition name",
				"order_visibility_before_diagnosis":
					"no treatment order; diagnosis " +
					"request only",
				"leakage_verdict": "closed; refusal " +
					"and empty-list wording neither " +
					"confirm nor deny",
				"inference_bound": "ordering by " +
					"patient id, totals count " +
					"patients not conditions, timing " +
					"and absence carry no condition " +
					"signal; faithful leak: none",
				"propagation_rule": "diagnosis " +
					"teaches diagnoser and fortress; " +
					"report teaches treater and " +
					"patient believed-true; player " +
					"learns via screen only" if \
					stage == "diagnosed" else \
					"no propagation",
				"persistence_decay_forgetting":
					"belief persists until correction; " +
					"no decay, no forgetting interim",
				"correction_channel": "re-diagnosis " +
					"reaches every original " +
					"recipient" if stage.begins_with(
					"stale") else "none required",
				"stale_false_action": "printed " +
					"listing and already-ordered " +
					"treatment only until " +
					"re-diagnosis" if stage.begins_with(
					"stale") else "none",
				"save_load_mode_transfer": "truth " +
					"and per-knower belief save/load " +
					"separately; mode transfer keeps " +
					"in-world belief, player ceiling " +
					"recomputed from surface",
				"feedback_surface": "health list " +
					"generic before diagnosis, " +
					"diagnosed problem after; " +
					"identical knowledge states " +
					"present identical surfaces",
				"verify_id": VERIFY_ID,
				"interim_label": "interim " +
					"project-chosen non-classic " +
					"PARTIAL naming 70.34",
				})
	return rows

static func validate() -> Array:
	var bad: Array = []
	var rows := census()
	if rows.size() != 125:
		bad.append("census size")
	var seen := {}
	for r in rows:
		var key := str(r["condition_class"]) + "|" + \
			str(r["knower"]) + "|" + str(r["stage"])
		if seen.has(key):
			bad.append("duplicate " + key)
		seen[key] = true
		if str(r["verify_id"]) != VERIFY_ID:
			bad.append("verify id")
	return bad

# State: truth separate from per-knower belief.
static func new_state(patient_id: int,
		cond: String) -> Dictionary:
	var belief := {}
	for k in KNOWERS:
		belief[k] = "unknown"
	return {"patient_id": patient_id,
		"condition": cond, "present": cond != "absent",
		"severity": 1 if cond != "absent" else 0,
		"stage": "undiagnosed", "belief": belief,
		"diagnosed_condition": "",
		"recipients": [], "tick": 0}

static func _dup(s: Dictionary) -> Dictionary:
	return JSON.parse_string(JSON.stringify(s))

static func apply_event(s: Dictionary,
		event: String) -> Dictionary:
	var out := _dup(s)
	out["tick"] = int(out["tick"]) + 1
	match event:
		"symptom":
			if not bool(out["present"]):
				return {"ok": false, "state": s,
					"reason": "no_symptom"}
			out["stage"] = "symptom_known"
			for k in ["patient", "fortress",
					"player"]:
				out["belief"][k] = "believed-true"
		"diagnose", "rediagnose":
			if not bool(out["present"]):
				out["stage"] = "undiagnosed"
				out["diagnosed_condition"] = ""
				for k in KNOWERS:
					out["belief"][k] = "unknown"
				out["recipients"] = []
				return {"ok": true, "state": out,
					"result": "no_condition_found"}
			out["stage"] = "diagnosed"
			out["diagnosed_condition"] = \
				str(out["condition"])
			out["belief"]["diagnoser"] = "known"
			out["belief"]["fortress"] = "known"
			out["belief"]["treater"] = "known"
			out["belief"]["player"] = "known"
			out["belief"]["patient"] = "believed-true"
			out["recipients"] = KNOWERS.duplicate()
		"recover":
			if not bool(out["present"]):
				return {"ok": false, "state": s,
					"reason": "absent"}
			out["present"] = false
			out["severity"] = 0
			if str(out["stage"]) == "diagnosed":
				out["stage"] = "stale_after_recovery"
				for k in KNOWERS:
					out["belief"][k] = "stale-as-of"
		"worsen":
			if not bool(out["present"]):
				return {"ok": false, "state": s,
					"reason": "absent"}
			out["severity"] = int(out["severity"]) + 1
			if str(out["stage"]) == "diagnosed":
				out["stage"] = "stale_after_worsening"
				for k in KNOWERS:
					out["belief"][k] = "stale-as-of"
		_:
			return {"ok": false, "state": s,
				"reason": "unknown_event"}
	return {"ok": true, "state": out}

static func list_entry(s: Dictionary) -> Dictionary:
	# Player surface: generic before diagnosis, never
	# the condition name; identical for absent and
	# undiagnosed hidden conditions.
	if str(s["stage"]) in ["diagnosed",
			"stale_after_recovery",
			"stale_after_worsening"]:
		return {"listed": true,
			"label": "Diagnosed: " + \
				str(s["diagnosed_condition"]),
			"treatment_offered": true}
	return {"listed": true, "label": "Undiagnosed",
		"treatment_offered": false}

static func request_treatment(s: Dictionary,
		cond: String) -> Dictionary:
	# Neither-confirm-nor-deny before diagnosis: same
	# refusal for absent and undiagnosed conditions.
	if str(s["stage"]) in ["diagnosed",
			"stale_after_recovery",
			"stale_after_worsening"] and \
			cond == str(s["diagnosed_condition"]):
		return {"offered": true, "wording": ""}
	return {"offered": false, "wording": REFUSAL,
		"cancellation": CANCELLATION}
