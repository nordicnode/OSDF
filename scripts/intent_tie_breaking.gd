class_name IntentTieBreaking
extends RefCounted
## Prompt 14.31 sole owner: intent
## tie-breaking for equal-priority conflicts.
## Cites 14.29 decision phase, 14.30
## re-decision cadence, 14.32 budget deferral,
## 14.33 order acceptance, 14.5 project stream
## assignment and iteration order, 14.16
## topology only where distance is a
## project-chosen key; none restated. Agency
## register and preemption legs cite 140.12
## and 88.8, arbitration matrix 177.12,
## ladder and register 218.47 and 284.33,
## cadence register 286.14, intent record and
## ladder 379.5 and 373.8; never restated. No
## live consumers rewired, no screen changed.
## Genuine evidence first: zero tie-break,
## equal-priority or nepotism tokens in
## genuine 0.47.05 interface, d_init, init
## and announcements text (grep verified, 0
## hits all four). The only genuine distance
## rules are STORE_DIST apparent-distance for
## container storing (d_init :61-67) and
## PATH_COST traffic weights 1:2:5:25
## (d_init :59), never generalised into a
## classic tie-break key. Genuine g_src
## evidences only mt_trandom/trandom with seed
## push/pop, no classic decision stream, draw
## count per tie or reproducibility guarantee.
## Distance, skill, age and identity keys are
## unevidenced as classic tie keys and every
## interim key below is candidate,
## project-chosen and non-classic, PARTIAL
## naming VERIFY-197-01-F18-14-31-ties, spec
## VERIFY-31.6-intent-ties, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-197-01-F18-14-31-ties"
const SPEC_VERIFY := "VERIFY-31.6-intent-ties"
const GENUINE := {"store_dist_container_storing_evidenced": true, "path_cost_traffic_weights_evidenced": true, "fps_cap_100_evidenced": true, "g_fps_cap_50_evidenced": true, "classic_tie_break_keys_evidenced": false, "distance_tie_key_evidenced": false, "skill_age_identity_tie_keys_evidenced": false, "classic_decision_stream_evidenced": false, "draw_count_per_tie_evidenced": false, "reproducibility_guarantee_evidenced": false}
const SURFACES := ["worker_vs_worker", "job_vs_job", "need_vs_need", "need_vs_job", "order_vs_order", "workshop_claim_vs_claim", "blocked_job_steal"]
const FORMS := ["equality_definition", "primary_key", "secondary_key", "final_breaker", "draw_count", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling"]
const REACHABLE := {
	"worker_vs_worker": ["equality_definition", "primary_key", "secondary_key", "final_breaker", "draw_count", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling"],
	"job_vs_job": ["equality_definition", "primary_key", "secondary_key", "final_breaker", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling"],
	"need_vs_need": ["equality_definition", "primary_key", "secondary_key", "final_breaker", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling"],
	"need_vs_job": ["equality_definition", "primary_key", "secondary_key", "final_breaker", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling"],
	"order_vs_order": ["equality_definition", "primary_key", "secondary_key", "final_breaker", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling"],
	"workshop_claim_vs_claim": ["equality_definition", "primary_key", "secondary_key", "final_breaker", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling"],
	"blocked_job_steal": ["equality_definition", "primary_key", "secondary_key", "final_breaker", "draw_count", "forbidden_breakers", "observable_consequence", "loser_fate", "unevidenced_labelling"],
}
const HAZARDS := {
	"tie_resolved_insertion_or_hash_order": "repaired interim",
	"draw_outside_project_stream_or_presented_classic": "repaired interim",
	"distance_skill_age_identity_presented_classic": "repaired interim",
	"unprinted_weighted_score": "repaired interim",
	"tie_redecided_after_save_load": "repaired interim",
	"consumer_private_breaker": "repaired interim",
}
## Interim primary and secondary keys,
## project-chosen with directions stated, no
## classic key implied and no unprinted
## weighted score: keys compare in printed
## order only, so the winner is computable
## by hand from the fixture state. Distance
## keys measure through 14.16 topology cited,
## never STORE_DIST or PATH_COST generalised.
static func primary_key(tie_class: String) -> String:
	match tie_class:
		"worker_vs_worker":
			return "nearer_wins_project_distance"
		"job_vs_job":
			return "older_job_intent_wins"
		"need_vs_need":
			return "longer_waiting_need_wins"
		"need_vs_job":
			return "older_intent_wins"
		"order_vs_order":
			return "earlier_issued_order_wins"
		"workshop_claim_vs_claim":
			return "earlier_claim_tick_wins"
		"blocked_job_steal":
			return "longer_blocked_wins"
	return ""
static func secondary_key(tie_class: String) -> String:
	match tie_class:
		"worker_vs_worker":
			return "higher_skill_wins"
		"job_vs_job":
			return "nearer_wins_project_distance"
		"need_vs_need":
			return "printed_need_class_order_wins"
		"need_vs_job":
			return "need_before_job"
		"order_vs_order":
			return "lower_order_identity_wins"
		"workshop_claim_vs_claim":
			return "nearer_wins_project_distance"
		"blocked_job_steal":
			return "nearer_wins_project_distance"
	return ""
## Draw-or-deterministic verdict interim:
## worker and steal contention end in a draw
## on the project's own stream assignment
## citing 14.5, project-chosen and
## non-classic; every other class ends
## deterministically on lowest identity. A
## draw taken when the printed keys already
## separated the contenders is a defect
## against the project assignment.
static func final_breaker(tie_class: String) -> String:
	match tie_class:
		"worker_vs_worker", "blocked_job_steal":
			return "draw_project_stream"
		"job_vs_job", "need_vs_need", "need_vs_job", "order_vs_order", "workshop_claim_vs_claim":
			return "deterministic_lowest_identity"
	return ""
## Draw count interim as a project property:
## a drawn tie consumes one draw per
## contender beyond the first, so project
## stream position after the tie is checkable;
## deterministic classes consume none and a
## refused class reports -1. No classic draw
## count or reproducibility guarantee asserted.
static func draws_for(tie_class: String, contenders: int) -> int:
	match final_breaker(tie_class):
		"draw_project_stream":
			return maxi(contenders - 1, 0)
		"deterministic_lowest_identity":
			return 0
	return -1
## Deterministic resolution interim: contenders
## sort by printed primary then secondary
## then identity, lower value winning each
## key as encoded by the caller, never by
## container insertion, hash-map, memory,
## thread or render order, so shuffled
## insertion staging cannot change the winner.
static func resolve_deterministic(contenders: Array) -> int:
	var best: Dictionary = {}
	for c in contenders:
		if best.is_empty():
			best = c
			continue
		if int(c["primary"]) != int(best["primary"]):
			if int(c["primary"]) < int(best["primary"]):
				best = c
		elif int(c["secondary"]) != int(best["secondary"]):
			if int(c["secondary"]) < int(best["secondary"]):
				best = c
		elif int(c["id"]) < int(best["id"]):
			best = c
	return int(best.get("id", -1))
## Loser fate interim per class: the losing
## contender keeps its intent for the next
## decision point under 14.30 unless printed
## discarded, and tie outcomes survive save
## and load unchanged, a re-decision after
## load from changed serialisation order a
## defect citing its persistence owner.
static func loser_fate(tie_class: String) -> String:
	match tie_class:
		"worker_vs_worker":
			return "keeps_intent_next_decision_point"
		"job_vs_job":
			return "job_keeps_intent_next_decision_point"
		"need_vs_need":
			return "need_keeps_waiting_age_preserved"
		"need_vs_job":
			return "loser_deferred_next_decision_point"
		"order_vs_order":
			return "order_queued_behind_winner"
		"workshop_claim_vs_claim":
			return "claim_released_redecides_next_point"
		"blocked_job_steal":
			return "steal_intent_discarded_retests_under_14_30"
	return ""
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"equality_definition":
				behaviour = "only the residue the owning stack leaves exactly equal is governed interim, priority values exactly equal per class and near-equal cases resolving by the owning stack rows instead and never re-decided here, the row naming the stack cited for that residue, a conflict the stack already resolves never reopened as a tie"
			"primary_key":
				behaviour = "primary key printed with direction interim project-chosen, nearer older longer-waiting or earlier-issued winning only as project choices, distance measured through 14.16 topology cited and STORE_DIST apparent-distance or PATH_COST traffic weights never generalised into a classic tie key, skill age and identity unevidenced as classic keys"
			"secondary_key":
				behaviour = "secondary key printed in order after the primary interim project-chosen with direction stated, keys compared in printed order only and never combined into an unprinted weighted score, any candidate score printing its terms and weights labelled project-chosen so the winner is computable by hand from the fixture state"
			"final_breaker":
				behaviour = "draw-or-deterministic ruled per class interim, drawn classes using only the project stream assignment citing 14.5 project-chosen non-classic and deterministic classes ending on lowest identity, genuine g_src evidencing only mt_trandom and trandom with seed push and pop and no classic decision stream draw count or reproducibility guarantee asserted, a draw taken when printed keys already separated contenders a defect against the project assignment"
			"draw_count":
				behaviour = "drawn tie consumes one draw per contender beyond the first interim as a project property, project stream position after the tie checkable and a re-run of the same tick from the same state reproducing the same winner under the project assignment only, no classic draw count per tie or reproducibility guarantee asserted"
			"forbidden_breakers":
				behaviour = "resolution by container insertion order hash-map iteration order memory address thread completion order or render and screen order forbidden in every row interim, contenders sorted by the printed keys before selection where a data structure would supply such an order, staging contenders whose insertion order disagrees with the printed winner detecting any violation, an exact residue naming its final breaker rather than falling through to container order"
			"observable_consequence":
				behaviour = "what the player observes stated per class interim citing 16.11 and 17.10 restated none, which worker took the job or which need was served first, the outcome visible only through those owners and never through a private tie display invented here"
			"loser_fate":
				behaviour = "losing contender keeps its intent for the next decision point under 14.30, is deferred, or is discarded exactly as printed per class interim, tie outcomes surviving save and load unchanged and a tie re-decided after load because contender order changed in serialisation a defect, any stored tie state citing its persistence owner rather than a private field"
			"unevidenced_labelling":
				behaviour = "every key direction draw verdict and loser fate prints candidate interim project-chosen non-classic, zero tie-break tokens in genuine interface d_init init and announcements text, genuine pins only STORE_DIST container storing and PATH_COST traffic weights never generalised, no cell described as classic until staged genuine evidence discharges VERIFY-31.6-intent-ties"
	return {"ok": true, "classic": false, "reachable": reachable, "equality_definition": "equality definition interim as rowed, residue only, none classic", "primary_key": "primary key interim as rowed, direction stated, none classic", "secondary_key": "secondary key interim as rowed, no unprinted score, none classic", "final_breaker": "final breaker interim as rowed, 14.5 cited, none classic", "draw_count": "draw count interim as rowed, project property, none classic", "forbidden_breakers": "forbidden breakers interim as rowed, sorted by keys, none classic", "observable_consequence": "observable consequence interim as rowed, 16.11 and 17.10 cited, none classic", "loser_fate": "loser fate interim as rowed, 14.30 cited, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, none classic", "persistence": "persistence interim, tie outcomes and stored tie state survive save and load unchanged citing their persistence owner, serialisation order never re-deciding a tie", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed tie class gets no invented breaker", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(tie_resolved_insertion_or_hash_order: bool, draw_outside_project_stream_or_presented_classic: bool, distance_skill_age_identity_presented_classic: bool, unprinted_weighted_score: bool, tie_redecided_after_save_load: bool, consumer_private_breaker: bool) -> Dictionary:
	var flags: Array = []
	if tie_resolved_insertion_or_hash_order:
		flags.append("tie resolved by insertion or hash order")
	if draw_outside_project_stream_or_presented_classic:
		flags.append("draw outside project stream or presented classic")
	if distance_skill_age_identity_presented_classic:
		flags.append("distance skill age or identity presented classic")
	if unprinted_weighted_score:
		flags.append("unprinted weighted score")
	if tie_redecided_after_save_load:
		flags.append("tie re-decided differently after save and load")
	if consumer_private_breaker:
		flags.append("consumer inventing a private breaker")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
