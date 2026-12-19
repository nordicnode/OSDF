extends RefCounted
## Prompt 19.51 sole owner: patient lifecycle
## transitions. Host 19.4 cited, restated none;
## neighbours 19.40/19.43/19.46/19.48 cited, not
## re-audited. Template owner 70.36 cited, never
## redefined; registers 140.21/444.18 by label only.
## Exact evidence: genuine interface.txt pins only
## A_STATUS_HEALTH, UNITVIEW_HEALTH and
## D_STATUS_OVERALL_HEALTH_RECENTER keys (19.48);
## tissue HEALING_RATE and infection tokens pin
## inputs, not lifecycle guards (19.43); the 19.4
## health surface shows patients, treatment marks
## and supply counts with no lifecycle, residue or
## part-done marker, so none is invented. No staged
## genuine scene pins transition guards,
## reversibility, interruption fate or residue, so
## every rule below is interim / project-chosen /
## non-classic, PARTIAL naming
## VERIFY-41.02-19-51-lifecycle.
const TEMPLATE_OWNER := "70.36"
const VERIFY_ID := "VERIFY-41.02-19-51-lifecycle"
const CLASSES: Array[String] = [
	"wound", "fracture", "infection", "illness",
	"permanent_loss"]
const STATES: Array[String] = [
	"healthy", "injured_or_ill", "diagnosed",
	"under_treatment", "convalescing", "recovered",
	"impaired", "relapsed", "dead"]
# transition -> [from_states, successor, reversibility]
const TRANSITIONS := {
	"onset": [["healthy"], "injured_or_ill",
		"reversible only through diagnose, treat, " + \
		"convalesce and recover guards in order"],
	"diagnose": [["injured_or_ill", "relapsed"],
		"diagnosed",
		"absorbing for this episode: diagnosis is " + \
		"never un-known, stale only by recovery, " + \
		"impairment, relapse or death"],
	"begin_treatment": [["diagnosed"],
		"under_treatment",
		"reversible only by complete_treatment, " + \
		"impair or die guards"],
	"complete_treatment": [["under_treatment"],
		"convalescing",
		"reversible only by recover, impair, " + \
		"relapse or die guards"],
	"recover": [["convalescing"], "recovered",
		"reversible only by relapse guard; recovery " + \
		"ends the condition, never its residue"],
	"impair": [["under_treatment", "convalescing",
		"diagnosed"], "impaired",
		"absorbing for permanent_loss: amputation " + \
		"and blindness have no reversal route; " + \
		"other classes reverse only by relapse " + \
		"then re-diagnosis guards"],
	"relapse": [["recovered", "impaired",
		"convalescing"], "relapsed",
		"reversible only by diagnose guard; relapse " + \
		"never resets residue or history to onset"],
	"die": [["healthy", "injured_or_ill",
		"diagnosed", "under_treatment",
		"convalescing", "recovered", "impaired",
		"relapsed"], "dead",
		"absorbing: no reversal route, no " + \
		"resurrection route is printed"],
	"corpse_handover": [["dead"], "dead",
		"absorbing: claims and history transfer " + \
		"once, at handover, never back"],
	"new_episode": [["recovered", "impaired"],
		"injured_or_ill",
		"reversible only through the full diagnose, " + \
		"treat, convalesce and recover guard chain; " + \
		"prior residue and history persist"],
}
const TREATMENT_STEPS: Array[String] = [
	"diagnosis", "dressing", "surgery", "suturing",
	"bone_setting", "traction", "crutch", "rest"]
const INTERRUPT_POINTS: Array[String] = [
	"before_commit", "mid_step", "after_commit"]
const HAZARDS: Array = [
	["recovery_erasing_permanent_residue",
		"repaired interim: scars, missing parts, " + \
		"crutch dependence, medical history and " + \
		"supply consumption survive recovery " + \
		"exactly as the ledger prints"],
	["death_or_amputation_reversing",
		"repaired interim: death, amputation and " + \
		"blindness are absorbing with no reversal " + \
		"route printed, so none exists"],
	["interrupted_treatment_nothing_or_everything",
		"repaired interim: mid-step interruption " + \
		"consumes the rowed supply and leaves the " + \
		"printed part-done state and queue, " + \
		"neither nothing nor everything"],
]

static func _class_impossible(cls: String,
		state: String, transition: String) -> String:
	if cls == "permanent_loss" and \
			transition == "recover":
		return "impossible: amputation and blindness " + \
			"do not recover; impaired is the " + \
			"resting state"
	if cls == "permanent_loss" and \
			state == "recovered":
		return "impossible: permanent_loss has no " + \
			"recovered state, residue is the state"
	if cls == "infection" and \
			transition == "impair" and \
			state == "diagnosed":
		return "impossible: infection impairs only " + \
			"from under_treatment or convalescing"
	return ""

static func _entry_guard(t: String) -> String:
	match t:
		"onset":
			return "guard: wounding or illness event " + \
				"against healthy state only"
		"diagnose":
			return "guard: diagnoser completes " + \
				"diagnosis of an injured_or_ill or " + \
				"relapsed patient"
		"begin_treatment":
			return "guard: diagnosed, treatment " + \
				"ordered and supplies claimed"
		"complete_treatment":
			return "guard: every ordered step applied " + \
				"exactly once"
		"recover":
			return "guard: convalescence completes " + \
				"with no impairment verdict"
		"impair":
			return "guard: impairment verdict at " + \
				"treatment or convalescence end"
		"relapse":
			return "guard: rowed relapse trigger " + \
				"fires; no trigger, no relapse"
		"die":
			return "guard: lethal outcome from any " + \
				"living state"
		"corpse_handover":
			return "guard: corpse claimed for burial " + \
				"or disposal exactly once"
		"new_episode":
			return "guard: fresh wounding or illness " + \
				"event, distinct from relapse"
	return "guard: none stated"

static func _exit_guard(t: String) -> String:
	match t:
		"onset":
			return "exit only by diagnose or die"
		"diagnose":
			return "exit only by begin_treatment, " + \
				"impair or die"
		"begin_treatment":
			return "exit only by complete_treatment, " + \
				"impair or die"
		"complete_treatment":
			return "exit only by recover, impair, " + \
				"relapse or die"
		"recover":
			return "exit only by relapse, " + \
				"new_episode or die"
		"impair":
			return "exit only by relapse, " + \
				"new_episode or die; permanent_loss " + \
				"exits only by die"
		"relapse":
			return "exit only by diagnose or die"
		"die":
			return "exit only by corpse_handover"
		"corpse_handover":
			return "no exit: absorbing, no reversal " + \
				"route"
		"new_episode":
			return "exit only by diagnose or die"
	return "exit: none stated"

static func _interrupted(t: String) -> String:
	if t in ["begin_treatment", "complete_treatment"]:
		return "interruption leaves the printed " + \
			"part-done state per treatment step " + \
			"rows; resumption and abandonment each " + \
			"have a successor, pre-transition state " + \
			"is never restored whole"
	if t == "die":
		return "death mid-treatment cancels queued " + \
			"treatment, consumed supplies stay " + \
			"consumed, unapplied claimed supplies " + \
			"release exactly once"
	return "no interrupted state: transition is " + \
		"atomic at its guard"

static func _residue(cls: String, t: String) -> String:
	match t:
		"onset":
			return "residue: medical history entry " + \
				"persists; no scar yet"
		"diagnose":
			return "residue: diagnosis record " + \
				"persists in medical history"
		"begin_treatment":
			return "residue: supply claim persists " + \
				"until application or release"
		"complete_treatment":
			return "residue: supply consumption " + \
				"persists, never refunded"
		"recover":
			if cls == "wound":
				return "residue: scar persists, " + \
					"medical history persists, " + \
					"supply consumption persists; " + \
					"condition clears at recovery"
			if cls == "fracture":
				return "residue: healed bone and " + \
					"medical history persist; " + \
					"crutch dependence clears at " + \
					"recovery if rowed"
			return "residue: medical history and " + \
				"supply consumption persist; " + \
				"condition clears at recovery"
		"impair":
			if cls == "permanent_loss":
				return "residue: missing part or " + \
					"blindness persists absorbing, " + \
					"crutch dependence persists, " + \
					"medical history persists"
			return "residue: impairment and medical " + \
				"history persist until relapse " + \
				"re-diagnosis verdict"
		"relapse":
			return "residue: all prior residue and " + \
				"history persist; relapse adds an " + \
				"episode, never resets to onset"
		"die":
			return "residue: corpse persists, claims " + \
				"and history persist pending " + \
				"handover, patient list presence " + \
				"clears at death"
		"corpse_handover":
			return "residue: corpse, claims and " + \
				"history transfer at handover; " + \
				"live counts and ordering clear"
		"new_episode":
			return "residue: prior scars, missing " + \
				"parts and history persist into " + \
				"the new episode"
	return "no residue stated in words"

static func _queued(t: String) -> String:
	match t:
		"diagnose":
			return "queued treatment may be ordered " + \
				"only after diagnosis"
		"begin_treatment":
			return "queued steps claim supplies " + \
				"before consumption"
		"complete_treatment":
			return "queue empties step by step, " + \
				"each consumption exactly once"
		"recover", "impair":
			return "queued treatment clears at the " + \
				"verdict, unapplied claims release"
		"die":
			return "queued treatment cancels at " + \
				"death, unapplied claims release " + \
				"exactly once"
		"relapse":
			return "no treatment queued until " + \
				"re-diagnosis"
	return "queued treatment unchanged"

static func census() -> Array:
	var rows: Array = []
	for cls in CLASSES:
		for state in STATES:
			for t in TRANSITIONS.keys():
				var spec: Array = TRANSITIONS[t]
				var impossible := ""
				if not (state in spec[0]):
					impossible = "impossible: " + t + \
						" does not fire from " + state
				var ci := _class_impossible(cls,
					state, t)
				if ci != "":
					impossible = ci
				rows.append({
					"subject_host": "19.4",
					"condition_class": cls,
					"patient_state": state,
					"transition": t,
					"predecessor": state,
					"successor": spec[1] if \
						impossible == "" else \
						"none: impossible",
					"entry_guard": _entry_guard(t),
					"exit_guard": _exit_guard(t),
					"reversibility": spec[2],
					"interrupted_fate": _interrupted(t),
					"residue_ledger": _residue(cls, t),
					"queued_treatment_supplies":
						_queued(t),
					"treatment_step": "none",
					"save_load_mode":
						"condition, treatment step " + \
						"and residue preserved " + \
						"as-of saved moment without " + \
						"healing, worsening or " + \
						"completing treatment",
					"feedback_surface":
						"health surface shows state " + \
						"and treatment marks only; " + \
						"no lifecycle or residue " + \
						"marker invented",
					"impossible": impossible,
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen " + \
						"non-classic PARTIAL naming " + \
						"template owner 70.36",
				})
	for step in TREATMENT_STEPS:
		for point in INTERRUPT_POINTS:
			rows.append(_interrupt_row(step, point))
	return rows

static func _interrupt_row(step: String,
		point: String) -> Dictionary:
	var fate := ""
	var residue := ""
	match point:
		"before_commit":
			fate = "nothing consumed, patient stays " + \
				"queued, resumption applies the " + \
				"step whole"
			residue = "residue: claim persists, no " + \
				"part-done state"
		"mid_step":
			fate = "supply consumed, part-done " + \
				"state left printed, patient still " + \
				"queued; resumption finishes the " + \
				"step, abandonment keeps part-done " + \
				"and clears the queue"
			residue = "residue: consumed-but-" + \
				"unapplied supply persists, " + \
				"part-done wound state persists"
		"after_commit":
			fate = "step applied exactly once, " + \
				"interruption cannot unapply it"
			residue = "residue: supply consumption " + \
				"and applied treatment persist"
	return {
		"subject_host": "19.4",
		"condition_class": "all",
		"patient_state": "under_treatment",
		"transition": "interrupt",
		"predecessor": "under_treatment",
		"successor": "under_treatment",
		"entry_guard": "guard: interruption at " + \
			point + " of step " + step,
		"exit_guard": "exit by resumption, " + \
			"abandonment, impair or die",
		"reversibility": "part-done state never " + \
			"reverses to untouched",
		"interrupted_fate": fate,
		"residue_ledger": residue,
		"queued_treatment_supplies":
			"queue fate per interrupted_fate",
		"treatment_step": step,
		"save_load_mode":
			"part-done state, queue and residue " + \
			"preserved as-of saved moment",
		"feedback_surface":
			"treatment mark stays as rowed; no " + \
			"part-done marker invented",
		"impossible": "",
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic " + \
			"PARTIAL naming template owner 70.36",
	}

static func new_patient(id: int, cls: String) -> Dictionary:
	return {
		"id": id, "condition_class": cls,
		"state": "healthy", "episodes": 0,
		"residue": [], "history": [],
		"supply_consumed": 0, "supply_claimed": 0,
		"queued_steps": [], "part_done": "",
		"corpse_handed_over": false,
		"list_presence": "citizen",
	}

static func _refuse(p: Dictionary,
		reason: String) -> Dictionary:
	return {"ok": false, "reason": reason,
		"patient": p}

static func _add_residue(p: Dictionary,
		r: String) -> void:
	if not (r in p["residue"]):
		p["residue"].append(r)

static func apply(p_in: Dictionary, transition: String,
		opts: Dictionary = {}) -> Dictionary:
	var p: Dictionary = p_in.duplicate(true)
	if not TRANSITIONS.has(transition):
		return _refuse(p_in, "unknown_transition")
	var spec: Array = TRANSITIONS[transition]
	var cls := str(p["condition_class"])
	if _class_impossible(cls, str(p["state"]),
			transition) != "":
		return _refuse(p_in, "impossible_for_class")
	if not (str(p["state"]) in spec[0]):
		return _refuse(p_in,
			"guard_not_met:" + str(p["state"]))
	if transition == "relapse" and \
			not bool(opts.get("relapse_trigger",
				false)):
		return _refuse(p_in, "no_relapse_trigger")
	if transition == "corpse_handover" and \
			bool(p["corpse_handed_over"]):
		return _refuse(p_in, "already_handed_over")
	if cls == "permanent_loss" and \
			transition == "relapse":
		return _refuse(p_in,
			"absorbing_no_reversal_route")
	p["state"] = spec[1]
	p["history"].append(transition)
	match transition:
		"onset", "new_episode":
			p["episodes"] = int(p["episodes"]) + 1
			_add_residue(p, "medical_history")
			if cls == "permanent_loss":
				_add_residue(p, "missing_part")
				_add_residue(p, "crutch_dependence")
		"diagnose":
			p["queued_steps"] = ["dressing", "rest"]
		"begin_treatment":
			p["supply_claimed"] = \
				int(p["supply_claimed"]) + 1
		"complete_treatment":
			if int(p["supply_claimed"]) > 0:
				p["supply_claimed"] = \
					int(p["supply_claimed"]) - 1
				p["supply_consumed"] = \
					int(p["supply_consumed"]) + 1
			p["queued_steps"] = []
			p["part_done"] = ""
		"recover":
			if cls == "wound":
				_add_residue(p, "scar")
			if cls == "fracture":
				p["residue"].erase(
					"crutch_dependence")
			_add_residue(p, "medical_history")
			p["queued_steps"] = []
		"impair":
			_add_residue(p, "impairment")
			if cls == "permanent_loss":
				_add_residue(p, "missing_part")
				_add_residue(p, "crutch_dependence")
			p["queued_steps"] = []
			p["supply_claimed"] = 0
		"relapse":
			p["episodes"] = int(p["episodes"]) + 1
		"die":
			p["queued_steps"] = []
			p["supply_claimed"] = 0
			p["list_presence"] = "corpse"
			_add_residue(p, "corpse")
		"corpse_handover":
			p["corpse_handed_over"] = true
			p["list_presence"] = "transferred"
	return {"ok": true, "patient": p,
		"successor": spec[1]}

static func interrupt(p_in: Dictionary, step: String,
		point: String, fate: String) -> Dictionary:
	var p: Dictionary = p_in.duplicate(true)
	if str(p["state"]) != "under_treatment":
		return _refuse(p_in, "not_under_treatment")
	if not (step in TREATMENT_STEPS):
		return _refuse(p_in, "unknown_step")
	if not (point in INTERRUPT_POINTS):
		return _refuse(p_in, "unknown_point")
	if not (fate in ["resume", "abandon"]):
		return _refuse(p_in, "unknown_fate")
	match point:
		"before_commit":
			pass # nothing consumed, stays queued
		"mid_step":
			if int(p["supply_claimed"]) > 0:
				p["supply_claimed"] = \
					int(p["supply_claimed"]) - 1
			p["supply_consumed"] = \
				int(p["supply_consumed"]) + 1
			p["part_done"] = "half_done_" + step
			_add_residue(p, "part_done_" + step)
		"after_commit":
			if int(p["supply_claimed"]) > 0:
				p["supply_claimed"] = \
					int(p["supply_claimed"]) - 1
				p["supply_consumed"] = \
					int(p["supply_consumed"]) + 1
			p["queued_steps"].erase(step)
			p["part_done"] = ""
	if fate == "abandon" and point == "mid_step":
		p["queued_steps"] = []
		# part_done and consumed supply persist
	elif fate == "resume" and point == "mid_step":
		p["part_done"] = ""
		p["queued_steps"].erase(step)
	p["history"].append(
		"interrupt:" + step + ":" + point + ":" + fate)
	return {"ok": true, "patient": p}

static func reverse_attempt(p: Dictionary,
		target: String) -> Dictionary:
	# Absorbing outcomes have no reversal route.
	if str(p["state"]) == "dead":
		return _refuse(p, "absorbing_no_reversal_route")
	if str(p["condition_class"]) == \
			"permanent_loss" and \
			"missing_part" in p["residue"]:
		return _refuse(p, "absorbing_no_reversal_route")
	return _refuse(p, "no_reversal_route_to_" + target)

static func save_state(p: Dictionary) -> Dictionary:
	return JSON.parse_string(JSON.stringify(p))

static func load_state(saved: Dictionary) -> Dictionary:
	return saved.duplicate(true)
