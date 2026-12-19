extends RefCounted
## Prompt 19.25 sole owner: livestock order arbitration --
## bulk intent, competing claims, partial failure.
## 19.3 bulk chrome, 19.10 sub-screens, 14.29-14.33 timing/
## binding, 140.12/88.8 agency, 177.12 matrix, 218.47/
## 284.33 ladder/register, 286.14 cadence, 379.5/373.8
## intent: cited, never restated.
## Genuine 0.47.05 pins: interface.txt PET_GELD,
## ANIMAL_SELECT_TRAINER, ANIMAL_WAR_TRAINING,
## ANIMAL_HUNTING_TRAINING, UNITVIEW_SLAUGHTER/GELD,
## ORDERS_SLAUGHTER; 19.3 footer Enter/b/x/t/w/h per-animal
## toggles, no bulk confirm surface captured. Precedence,
## atomicity, handler and retraction cells below candidate
## interim project-chosen non-classic behind
## VERIFY-31.12-livestock-arbitration; consumers PARTIAL.
const REGISTER_IDS := ["VERIFY-31.12-livestock-arbitration"]
const OPEN_IDS := REGISTER_IDS
const CLASSES := ["slaughter", "geld", "train_war",
	"train_hunting", "assign_trainer", "adoption"]
const CLAIMS := ["mood_demand", "military_assignment",
	"need_hunt", "prior_order", "animal_intent"]
# winner: order|claim; loser: deferred|refused|cancelled;
# revive: loser revives when winner completes.
# Screen/list/marking order never decides; equal residues
# break only under 14.31 cited.
const PRECEDENCE := {
	"mood_demand": {"winner": "claim", "loser": "deferred",
		"revive": true},
	"military_assignment": {"winner": "claim",
		"loser": "deferred", "revive": true},
	"need_hunt": {"winner": "order", "loser": "refused",
		"revive": false},
	"prior_order": {"winner": "claim", "loser": "deferred",
		"revive": true},
	"animal_intent": {"winner": "order", "loser": "deferred",
		"revive": true},
}
# Class exceptions to the claim row above, interim.
const EXCEPTIONS := {
	"adoption|military_assignment": {"winner": "claim",
		"loser": "refused", "revive": false},
	"adoption|animal_intent": {"winner": "claim",
		"loser": "refused", "revive": false},
	"train_war|military_assignment": {"winner": "order",
		"loser": "deferred", "revive": true},
	"train_hunting|military_assignment": {"winner": "order",
		"loser": "deferred", "revive": true},
}
# Bulk atomicity per class: per-animal independent intents
# (classic toggles are per row, 19.3); survivors keep
# original binding moment 14.33 cited, never re-bind;
# no partial-confirm prompt interim.
const ATOMICITY := {
	"slaughter": "per_animal", "geld": "per_animal",
	"train_war": "per_animal", "train_hunting": "per_animal",
	"assign_trainer": "per_animal", "adoption": "per_animal",
}
const BULK := {"confirm_partial": false,
	"survivor_binding": "original_14.33_cited",
	"failure_feedback": "per_animal_surface_on_inspection",
	"announce_immediately": false,
	"deferred_remains_marked": true,
	"refused_remains_marked": false,
	"lapsed_remains_marked": false}
# Handler unavailable verdicts per class. Labour named is
# eligibility gate, re-checked for any substitute exactly
# as an original take; bypass forbidden.
const HANDLER := {
	"slaughter": {"labour": "butchery",
		"verdict": "re_offer_job_pool_12.46_cited",
		"animal_state": "unchanged_penned_pastured_free"},
	"geld": {"labour": "farming",
		"verdict": "re_offer_job_pool_12.46_cited",
		"animal_state": "unchanged_penned_pastured_free"},
	"train_war": {"labour": "animal_training",
		"verdict": "wait_for_assigned_trainer_else_pool",
		"animal_state": "unchanged_penned_pastured_free"},
	"train_hunting": {"labour": "animal_training",
		"verdict": "wait_for_assigned_trainer_else_pool",
		"animal_state": "unchanged_penned_pastured_free"},
	"assign_trainer": {"labour": "",
		"verdict": "player_decision_no_handler",
		"animal_state": "unchanged_penned_pastured_free"},
	"adoption": {"labour": "",
		"verdict": "waits_for_adopter_choice",
		"animal_state": "unchanged_penned_pastured_free"},
}
const UNAVAILABLE := ["asleep", "in_mood", "military_orders",
	"burrow_restricted", "no_labour", "nonexistent"]
# Retraction per stage; binding scope 14.33 and
# cancellation agency 12.46 cited. Irreversible stages
# named with pre-reliance feedback interim.
const RETRACTION := {
	"marked_unclaimed": {"verdict": "unmark_clean",
		"handler_released": true, "animal_released": true},
	"claimed_travelling": {"verdict": "cancel_job_release",
		"handler_released": true, "animal_released": true},
	"work_begun": {"verdict": "class_dependent",
		"handler_released": false, "animal_released": false},
	"complete": {"verdict": "class_dependent",
		"handler_released": true, "animal_released": true},
}
const IRREVERSIBLE := {
	"slaughter": ["work_begun", "complete"],
	"geld": ["work_begun", "complete"],
	"train_war": [], "train_hunting": [],
	"assign_trainer": [], "adoption": ["complete"],
}
static func precedence(cls: String, claim: String,
		prior_cls: String = "") -> Dictionary:
	if cls not in CLASSES or claim not in CLAIMS:
		return {}
	if claim == "prior_order" and prior_cls == "slaughter":
		return {"winner": "claim", "loser": "cancelled",
			"revive": false, "basis": "prior_slaughter"}
	var key := cls + "|" + claim
	var r: Dictionary = (EXCEPTIONS.get(key,
		PRECEDENCE[claim]) as Dictionary).duplicate(true)
	r["basis"] = "interim_candidate"
	r["tie_break"] = "14.31_cited_never_screen_order"
	return r
static func handler_eligible(cls: String,
		h: Dictionary) -> Dictionary:
	# Same gates original take and substitute alike.
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown_class"}
	var labour := str(HANDLER[cls]["labour"])
	if labour != "" and not bool(h.get("labour_" + labour,
			false)):
		return {"ok": false, "reason": "no_labour"}
	for s in ["asleep", "in_mood", "military_orders",
			"burrow_restricted"]:
		if bool(h.get(s, false)):
			return {"ok": false, "reason": s}
	return {"ok": true, "reason": ""}
static func substitute(cls: String, designated: Dictionary,
		pool: Array) -> Dictionary:
	# Designated unavailable: verdict per HANDLER; pool
	# candidates re-checked, first eligible by stable id
	# (never list order as arbitration: id order cited
	# 14.31 residue rule).
	var d := handler_eligible(cls, designated)
	if d["ok"]:
		return {"handler_id": int(designated.get("id", 0)),
			"verdict": "designated"}
	var verdict := str(HANDLER[cls]["verdict"])
	if verdict.begins_with("wait_for_assigned") \
			and int(designated.get("id", 0)) > 0:
		return {"handler_id": 0, "verdict": "waits",
			"reason": str(d["reason"])}
	if verdict in ["player_decision_no_handler",
			"waits_for_adopter_choice"]:
		return {"handler_id": 0, "verdict": verdict,
			"reason": str(d["reason"])}
	var best := 0
	for h in pool:
		if handler_eligible(cls, h)["ok"]:
			var hid := int(h.get("id", 0))
			if best == 0 or hid < best:
				best = hid
	if best > 0:
		return {"handler_id": best,
			"verdict": "substituted_rechecked"}
	return {"handler_id": 0, "verdict": "waits_no_eligible",
		"reason": str(d["reason"])}
static func bulk_mark(cls: String, animals: Array,
		binding_tick: int) -> Dictionary:
	# Per-animal intents; one refusal never blocks others.
	# Each animal dict may carry claim/prior_cls/eligible.
	var outcomes: Array = []
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown_class",
			"outcomes": outcomes}
	for a in animals:
		var aid := int(a.get("id", 0))
		if not bool(a.get("eligible", true)):
			outcomes.append({"id": aid, "outcome": "refused",
				"reason": str(a.get("refusal_reason",
					"ineligible")), "marked": false,
				"binding_tick": binding_tick})
			continue
		var claim := str(a.get("claim", ""))
		if claim == "":
			outcomes.append({"id": aid, "outcome": "applied",
				"marked": true, "binding_tick": binding_tick})
			continue
		var p := precedence(cls, claim,
			str(a.get("prior_cls", "")))
		if p.is_empty():
			outcomes.append({"id": aid, "outcome": "refused",
				"reason": "unknown_claim", "marked": false,
				"binding_tick": binding_tick})
		elif str(p["winner"]) == "order":
			outcomes.append({"id": aid, "outcome": "applied",
				"marked": true, "claim": claim,
				"claim_loser": str(p["loser"]),
				"binding_tick": binding_tick})
		elif str(p["loser"]) == "deferred":
			outcomes.append({"id": aid, "outcome": "deferred",
				"claim": claim, "marked": true,
				"revive": bool(p["revive"]),
				"binding_tick": binding_tick})
		else:
			outcomes.append({"id": aid,
				"outcome": str(p["loser"]), "claim": claim,
				"marked": false, "revive": bool(p["revive"]),
				"binding_tick": binding_tick})
	return {"ok": true, "atomicity": ATOMICITY[cls],
		"confirm_partial": BULK["confirm_partial"],
		"outcomes": outcomes}
static func retract(cls: String, stage: String) -> Dictionary:
	if cls not in CLASSES or not RETRACTION.has(stage):
		return {"ok": false, "reason": "unknown"}
	if stage in (IRREVERSIBLE[cls] as Array):
		return {"ok": false, "verdict": "irreversible",
			"stage": stage,
			"feedback": "mark_no_longer_reversible_interim",
			"handler_released": stage == "complete",
			"animal_released": stage == "complete"}
	var r: Dictionary = (RETRACTION[stage] as Dictionary) \
		.duplicate(true)
	r["ok"] = true
	r["stage"] = stage
	if str(r["verdict"]) == "class_dependent":
		r["verdict"] = "reverse_allowed"
		r["handler_released"] = true
		r["animal_released"] = true
	return r
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS.duplicate()}
static func validate() -> Array:
	var e := []
	if CLASSES.size() != 6 or CLAIMS.size() != 5:
		e.append("dims")
	for cls in CLASSES:
		if not ATOMICITY.has(cls) or not HANDLER.has(cls) \
				or not IRREVERSIBLE.has(cls):
			e.append("class rows " + cls)
		for claim in CLAIMS:
			var p := precedence(cls, claim)
			if p.is_empty() or not p.has("revive"):
				e.append("cell " + cls + " " + claim)
	return e
