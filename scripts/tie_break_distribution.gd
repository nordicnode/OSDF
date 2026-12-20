class_name TieBreakDistribution
extends RefCounted
## Prompt 14.45 sole owner: interim
## random tie-breaking distribution,
## uniformity among equals and
## starvation bounds. Cites host 14.5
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
const RANDOM_CLASSES := ["worker_vs_worker", "blocked_job_steal"]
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
## Interim distribution: uniform among
## equals. Every equal candidate can
## win with probability exactly 1/n;
## priority, age, identity and arrival
## are not weighting inputs beyond the
## equality definition cited from 14.31.
## Positional advantage bound is zero:
## candidate ids are sorted stable
## before the draw, so first, middle,
## last and sole positions carry no
## advantage. Unknown or empty support
## refused.
static func win_probability(candidate_count: int) -> float:
	if candidate_count < 1:
		return -1.0
	return 1.0 / float(candidate_count)
static func positional_advantage_bound() -> float:
	return 0.0
## Exact uniformity needs rejection, not
## modulo: a raw draw at or above the
## largest multiple of n inside the draw
## range is rejected and redrawn, so no
## residue class is favoured. Returns
## the acceptance limit, or -1 refused.
static func acceptance_limit(candidate_count: int, draw_range: int) -> int:
	if candidate_count < 1 or draw_range < candidate_count:
		return -1
	return draw_range - (draw_range % candidate_count)
## One accepted draw picks the winner
## from ids sorted stable, so iteration
## position cannot advantage a
## candidate. A draw at or above the
## acceptance limit returns reroll, never
## a biased winner. Empty, duplicate or
## negative ids refused.
static func pick_winner(candidate_ids: Array, draw_value: int, draw_range: int) -> Dictionary:
	if candidate_ids.is_empty() or draw_value < 0:
		return {"ok": false}
	var ids := candidate_ids.duplicate()
	ids.sort()
	for i in ids.size():
		if int(ids[i]) < 0:
			return {"ok": false}
		if i > 0 and int(ids[i]) == int(ids[i - 1]):
			return {"ok": false}
	var limit := acceptance_limit(ids.size(), draw_range)
	if limit < 0 or draw_value >= draw_range:
		return {"ok": false}
	if draw_value >= limit:
		return {"ok": true, "reroll": true, "winner_id": -1}
	return {"ok": true, "reroll": false, "winner_id": int(ids[draw_value % ids.size()])}
## Starvation interim: unbounded in
## words. No pity or rotation correction
## exists as a printed term, the same
## candidate can win every repeated tie,
## and the longest losing streak for an
## equal candidate has no finite bound;
## its exact tail is ((n-1)/n)^k for k
## straight losses, printed so a staged
## streak is judged as a distribution,
## not an anecdote.
static func lose_streak_probability(candidate_count: int, streak: int) -> float:
	if candidate_count < 1 or streak < 0:
		return -1.0
	if candidate_count == 1:
		return 1.0 if streak == 0 else 0.0
	return pow(float(candidate_count - 1) / float(candidate_count), float(streak))
static func win_all_probability(candidate_count: int, ties: int) -> float:
	if candidate_count < 1 or ties < 0:
		return -1.0
	return pow(1.0 / float(candidate_count), float(ties))
static func starvation_bound() -> String:
	return "unbounded interim, no pity or rotation correction, same candidate may win every repeated tie"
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
				behaviour = "every tie class cited from 14.31 crossed with candidate positions first middle last sole interim, worker versus worker and blocked job steal break randomly, job versus job need versus need need versus job order versus order and workshop claim versus claim print their deterministic rule by citation and are not dressed as random, the evidenced job auction equal-value heap mechanics cited from 14.40 and not restated as a uniform draw"
			"distribution_tuple":
				if is_random:
					behaviour = "the full 70.30 randomness tuple prints per row interim citing the template and restating none, outcome host family support endpoints weights seed source stream identity roll and reroll moments continuity streak bounds visible-versus-internal boundary VERIFY ID and interim label, distribution uniform among equals in 1.3 notation probability exactly 1 over n endpoints explicit, priority age identity and arrival printed as not weighting inputs, every equal candidate can win, positional advantage bound zero by stable id sort before the draw, one accepted draw per tie from the project stream cited from 14.5 with rejection above the largest multiple of n so modulo bias cannot favour a residue"
				else:
					behaviour = "deterministic class interim, the full 70.30 tuple prints with absent randomness stated in words as a ruling, no draw consumed, no reroll surface, winner fixed by the 14.31 rule cited and never presented as a uniform draw"
			"continuity_reroll":
				if is_random:
					behaviour = "repeating the same tie redraws independently interim, reordering candidates preserves the distribution exactly because ids sort stable before the draw, adding or removing equal candidates changes support to the new 1 over n printed, saving and loading between ties preserves stream position cited from 20.30 and never redraws a decided tie, identity name and storage position advantage no candidate beyond the zero positional bound, ties inside one tick resolve in rowed class order rather than container order, reroll permitted only for a rejected draw above the acceptance limit with that bound printed and excluded everywhere else in words"
				else:
					behaviour = "deterministic class interim, repeating reordering adding removing and save load preserve the cited rule outcome exactly, no reroll surface exists and none is implied"
			"streak_starvation":
				behaviour = "starvation unbounded in words interim, longest losing streak for an equal candidate has no finite bound with exact tail ((n-1)/n)^k for k straight losses, no pity or rotation correction exists as a printed term, the same candidate can win every repeated tie with probability (1/n)^k permitted and printed, draw consumption one accepted draw per tie so breaking one tie cannot shift unrelated systems unless a shared-stream row prints that coupling, acceptance sampling states 10000 trials seed set and 0.02 tolerance before results are read"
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
