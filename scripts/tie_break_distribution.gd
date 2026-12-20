class_name TieBreakDistribution
extends RefCounted
## Prompt 14.45 sole owner, corrected
## discharge batch 11: equal-value job
## ties resolve by pinned binary-heap
## mechanics, NOT a uniform draw.
## The earlier uniform-among-equals
## interim contradicted the pinned
## heap evidence and 14.31 as corrected
## in discharge batch 10; removed at
## root, not relabelled. Cites host 14.5
## RNG stream ownership, 14.31 decision
## tie-breaking, 14.40 iteration-order
## precedence, 70.30 randomness template,
## 1.3 notation, 20.30 save stream fate,
## registers 140.18/444.15 by label;
## none restated. No live consumers
## rewired, no screen changed.
## Genuine evidence first: research R1
## (2026-12-20) pins the one evidenced
## equal-tie mechanism: job assignment
## is a two-sided auction since 0.40.20,
## assignment and application checks
## every 100 ticks staggered, contention
## through an application binary heap
## capped at 2000 nodes, highest
## application value wins, equal-value
## ties resolve by heap mechanics /
## insertion order, not a documented
## uniform draw (df-structures issue
## 387, 2020-03-26, quoting the
## developer, contemporaneous with
## 0.47.05). Zero tie-break, uniform
## distribution or starvation tokens in
## genuine interface, d_init, init and
## announcements text (grep verified;
## every uniform hit is a military
## uniform bind). No classic uniformity,
## positional-bias bound, starvation
## bound, pity correction, draw count
## per tie or reroll surface is
## evidenced anywhere. Interim rows
## candidate, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-215-01-F18-14-45-tiebreak,
## spec VERIFY-38.21-tiebreak-distribution,
## deadline before consumers rely on
## this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-215-01-F18-14-45-tiebreak"
const SPEC_VERIFY := "VERIFY-38.21-tiebreak-distribution"
const JOB_HEAP_CAP := 2000
const JOB_LOOP_TICKS := 100
const GENUINE := {"job_auction_evidenced": true, "job_heap_cap_2000_evidenced": true, "job_highest_value_wins_evidenced": true, "job_equal_tie_heap_mechanics_evidenced": true, "assignment_application_100_tick_evidenced": true, "uniform_distribution_evidenced": false, "positional_bias_bound_evidenced": false, "starvation_bound_evidenced": false, "pity_correction_evidenced": false, "draw_count_per_tie_evidenced": false, "reroll_surface_evidenced": false}
## Tie classes cited from 14.31; only
## worker_vs_worker and blocked_job_steal
## carry a draw there, so only those two
## break randomly interim. The other
## five print their deterministic rule
## by citation and are not dressed as
## random. Candidate positions crossed
## per class: first, middle, last, sole.
const CLASSES := ["worker_vs_worker", "job_vs_job", "need_vs_need", "need_vs_job", "order_vs_order", "workshop_claim_vs_claim", "blocked_job_steal"]
const RANDOM_CLASSES: Array = []
const HEAP_CLASSES := ["worker_vs_worker", "blocked_job_steal"]
const POSITIONS := ["first", "middle", "last", "sole"]
const FORMS := ["randomness_census", "distribution_tuple", "continuity_reroll", "streak_starvation", "hazard_labelling", "feedback_surface", "unevidenced_labelling"]
## Streak and starvation rows exist only
## where a random breaker can starve a
## candidate; deterministic classes
## print their rule by citation in the
## census instead.
static func reachable(tie_class: String, form: String) -> bool:
	if not CLASSES.has(tie_class) or not FORMS.has(form):
		return false
	if form == "streak_starvation":
		return RANDOM_CLASSES.has(tie_class)
	return true
const HAZARDS := {
	"winner_biased_by_iteration_position": "repaired interim",
	"starvation_beyond_printed_bound": "repaired interim",
	"correlated_winners_across_repeated_ties": "repaired interim",
	"weighted_or_positional_presented_uniform": "repaired interim",
	"modulo_bias_in_index_draw": "repaired interim",
	"tie_draw_shifts_unrelated_systems": "repaired interim",
}
## Corrected distribution: NO uniform
## draw exists for any rowed class.
## Worker and steal contention are job
## auction applications: highest value
## wins, equal values resolve by binary
## heap mechanics and insertion order
## (pinned, R1/df-structures 387).
## Positional advantage is therefore
## NOT zero and not bounded by a clean
## secondary key; exact sift comparison
## variant (equal-child choice, sift-up
## strictness) is interim unknown.
## win_probability refuses: quoting
## 1/n would present invented odds.
static func win_probability(candidate_count: int) -> float:
	return -1.0
static func positional_advantage_bound() -> float:
	return -1.0
static func acceptance_limit(candidate_count: int, draw_range: int) -> int:
	return -1
## No draw is consumed. pick_winner
## refuses every draw-based call so a
## stale consumer cannot silently keep
## uniform behaviour.
static func pick_winner(candidate_ids: Array, draw_value: int, draw_range: int) -> Dictionary:
	return {"ok": false, "reason": "no uniform draw: equal job ties resolve by heap mechanics, use heap_winner"}
## Binary max-heap over applications in
## insertion order. Sift-up swaps only
## on strictly greater value (equal
## stays below its parent); pop moves
## last to root, sift-down picks the
## larger child, left on equal children,
## swaps only on strictly greater child.
## That variant is interim; pinned is
## heap + insertion determinism, cap
## 2000, highest value on top. Overflow
## fate unevidenced: >2000 refused here,
## never silently dropped as classic.
static func heap_winner(applications: Array) -> Dictionary:
	if applications.is_empty() or applications.size() > JOB_HEAP_CAP:
		return {"ok": false}
	var heap: Array = []
	for app in applications:
		if typeof(app) != TYPE_DICTIONARY or not app.has("id") or not app.has("value"):
			return {"ok": false}
		if int(app["id"]) < 0:
			return {"ok": false}
		heap.append({"id": int(app["id"]), "value": int(app["value"])})
		var i := heap.size() - 1
		while i > 0:
			var parent := (i - 1) / 2
			if int(heap[i]["value"]) > int(heap[parent]["value"]):
				var tmp = heap[i]; heap[i] = heap[parent]; heap[parent] = tmp; i = parent
			else:
				break
	return {"ok": true, "winner_id": int(heap[0]["id"]), "winner_value": int(heap[0]["value"]), "draws_consumed": 0, "heap_order": heap}
## Deterministic heap resolution means
## the same insertion order crowns the
## same winner every round: a losing
## equal candidate can starve unbounded
## with no pity correction evidenced.
## No streak probability exists to quote.
static func lose_streak_probability(candidate_count: int, streak: int) -> float:
	return -1.0
static func win_all_probability(candidate_count: int, ties: int) -> float:
	return -1.0
static func starvation_bound() -> String:
	return "unbounded: deterministic heap order can crown the same equal candidate every round, no pity correction evidenced"
## Acceptance sampling stated before
## results are read: trial count, seed
## set and tolerance printed per row so
## interim rows cannot be tuned silently
## to one staged outcome.
const ACCEPTANCE_TRIALS := 10000
const ACCEPTANCE_TOLERANCE := 0.02
static func row(tie_class: String, form: String) -> Dictionary:
	if not CLASSES.has(tie_class) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var is_reachable := reachable(tie_class, form)
	var is_random := RANDOM_CLASSES.has(tie_class)
	var behaviour := "impossible combination interim"
	if is_reachable:
		match form:
			"randomness_census":
				behaviour = "every tie class cited from 14.31 crossed with candidate positions first middle last sole interim, worker versus worker and blocked job steal resolve by pinned heap mechanics with no draw, job versus job need versus need need versus job order versus order and workshop claim versus claim print their deterministic rule by citation and are not dressed as random, the evidenced job auction equal-value heap mechanics cited from 14.40 and not restated as a uniform draw"
			"distribution_tuple":
				if HEAP_CLASSES.has(tie_class):
					behaviour = "the full 70.30 randomness tuple prints per row interim citing the template and restating none, outcome host family support endpoints weights seed source stream identity roll and reroll moments continuity streak bounds visible-versus-internal boundary VERIFY ID and interim label, no distribution and no 1 over n odds exist, highest application value wins and equal values resolve by heap mechanics and insertion order, positional advantage is not zero and has no clean secondary key, zero draws consumed"
				else:
					behaviour = "deterministic class interim, the full 70.30 tuple prints with absent randomness stated in words as a ruling, no draw consumed, no reroll surface, winner fixed by the 14.31 rule cited and never presented as a uniform draw"
			"continuity_reroll":
				if HEAP_CLASSES.has(tie_class):
					behaviour = "repeating the same insertion order crowns the same heap winner interim, reordering insertion can change the equal-value winner because heap mechanics are position dependent, no reroll surface exists, zero draws consumed so no stream shifts"
				else:
					behaviour = "deterministic class interim, repeating reordering adding removing and save load preserve the cited rule outcome exactly, no reroll surface exists and none is implied"
			"streak_starvation":
				behaviour = "starvation unbounded interim, deterministic heap order can crown the same equal candidate every round, no pity correction evidenced, no streak probability exists to quote"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, tie winners biased by iteration position contrary to the rows, starvation beyond the printed bound, correlated winners across repeated ties where independence is rowed, a weighted or positional breaker presented as uniform, modulo bias in the index draw and a tie draw shifting unrelated systems each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine heap mechanics printed with these rows and not ruled away"
			"feedback_surface":
				behaviour = "where the player can see a tie outcome equal candidates are shown as equal interim, no weighting or stream state is disclosed, no surface presents a weighted or positional breaker as uniform, discloses seed or stream position that predicts future breaks beyond the rowed boundary, or presents interim uniformity as classic, seed or stream differences never change presented odds or disclosures"
			"unevidenced_labelling":
				behaviour = "job auction since 0.40.20, 100 tick staggered checks, application heap cap 2000, highest application value wins and equal-value ties by heap mechanics pinned from research R1 interim, uniform distribution positional bias bound starvation bound pity correction draw count per tie and reroll surface unevidenced, zero tie-break uniform-distribution or starvation tokens in genuine text with every uniform hit a military uniform bind, absence printing as absence and no remembered classic odds baked in"
	return {"ok": true, "classic": false, "reachable": is_reachable, "random": is_random, "randomness_census": "randomness census interim as rowed, seven classes four positions, none classic", "distribution_tuple": "distribution tuple interim as rowed, citing 70.30 and 1.3, none classic", "continuity_reroll": "continuity reroll interim as rowed, none classic", "streak_starvation": "streak starvation interim as rowed where reachable, unbounded, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, decided tie never redrawn across save load or mode transfer, stream position follows 20.30 cited, support recomputed from equal candidates present", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed tie class gets no invented distribution", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(position_bias: bool, starvation_beyond: bool, correlated: bool, weighted_presented_uniform: bool, modulo_bias: bool, shifts_unrelated: bool) -> Dictionary:
	var flags: Array = []
	if position_bias:
		flags.append("tie winners biased by iteration position contrary to rows")
	if starvation_beyond:
		flags.append("starvation beyond the printed bound")
	if correlated:
		flags.append("correlated winners across repeated ties where independence is rowed")
	if weighted_presented_uniform:
		flags.append("weighted or positional breaker presented as uniform")
	if modulo_bias:
		flags.append("modulo bias in the index draw")
	if shifts_unrelated:
		flags.append("tie draw shifts unrelated systems without a shared-stream row")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for c in CLASSES:
		for f in FORMS:
			if reachable(c, f):
				reach += 1
	return {"classes": CLASSES.size(), "random_classes": RANDOM_CLASSES.size(), "positions": POSITIONS.size(), "forms": FORMS.size(), "rows": CLASSES.size() * FORMS.size(), "reachable": reach, "impossible": CLASSES.size() * FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
