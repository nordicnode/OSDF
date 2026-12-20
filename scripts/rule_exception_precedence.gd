class_name RuleExceptionPrecedence
extends RefCounted
## Prompt 14.39 sole owner: rule-versus-exception
## evaluation order inside a phase; which claim
## wins when exempt tiers, pause preemption,
## budget deferral and terminal cleanup co-fire
## on one entity in one tick. Cites 14.3 same-
## tick hazard matrix (host), 14.1 phase order,
## 14.5 tie-break, 14.6 deferral, 14.8 pause,
## 14.9 exempt tiers, 70.27 precedence template;
## none restated. No live consumers rewired, no
## screen changed.
## Genuine evidence first: zero precedence,
## exempt, preempt, deferral, loser or stacking
## tokens in genuine 0.47.05 interface, d_init,
## init and announcements text (grep verified,
## 0 hits all four). Genuine pins only
## interface :1600 ORDERS_EXCEPTIONS bind, a
## standing-orders surface, never a rule-versus-
## exception evaluation order; d_init :21
## PAUSE_ON_LOAD:YES, a load setting, never
## pause preemption of a commit; init :91
## FPS_CAP:100 and :95 G_FPS_CAP:50 frame caps;
## announcements :89 MISCHIEF_CAGE and :90
## MISCHIEF_CHAIN A_D:D_D:P:R, cage/chain as
## mischief surfaces, never an exempt tier.
## No classic precedence, exemption scope,
## stacking ceiling, tie-break or loser fate is
## evidenced; every verdict below is interim.
## Interim rows candidate, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-205-01-F18-14-39-precedence, spec
## VERIFY-35.5-precedence, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-205-01-F18-14-39-precedence"
const SPEC_VERIFY := "VERIFY-35.5-precedence"
const GENUINE := {"orders_exceptions_bind_evidenced": true, "pause_on_load_evidenced": true, "fps_caps_evidenced": true, "mischief_cage_chain_evidenced": true, "precedence_order_evidenced": false, "exempt_tier_evidenced": false, "pause_preemption_evidenced": false, "deferral_evidenced": false, "stacking_ceiling_evidenced": false, "loser_fate_evidenced": false, "multi_claim_composition_evidenced": false}
const SURFACES := ["base_rule_vs_exempt_tier", "budget_deferral_vs_terminal_cleanup", "pause_preemption_vs_commit", "cleanup_vs_announcement", "exempt_tier_vs_terminal_cleanup", "pause_preemption_vs_exempt_tier", "budget_deferral_vs_announcement"]
const FORMS := ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "exempt_skip_side_effects", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling"]
const REACHABLE := {
	"base_rule_vs_exempt_tier": ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "exempt_skip_side_effects", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"budget_deferral_vs_terminal_cleanup": ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"pause_preemption_vs_commit": ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"cleanup_vs_announcement": ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"exempt_tier_vs_terminal_cleanup": ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "exempt_skip_side_effects", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"pause_preemption_vs_exempt_tier": ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "exempt_skip_side_effects", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
	"budget_deferral_vs_announcement": ["claimant_census", "precedence_tuple", "evaluation_order", "loser_fate", "multi_claim_composition", "hazard_labelling", "feedback_surface", "unevidenced_labelling"],
}
## Interim winner per co-firing pair; no pair is
## resolved by iteration, registration or
## container order interim.
const WINNER := {"base_rule_vs_exempt_tier": "exempt_tier", "budget_deferral_vs_terminal_cleanup": "terminal_cleanup", "pause_preemption_vs_commit": "pause_preemption", "cleanup_vs_announcement": "terminal_cleanup", "exempt_tier_vs_terminal_cleanup": "terminal_cleanup", "pause_preemption_vs_exempt_tier": "pause_preemption", "budget_deferral_vs_announcement": "announcement"}
## Interim loser fate per pair: deferred intact,
## cancelled or recorded-only, never vanished.
const LOSER_FATE := {"base_rule_vs_exempt_tier": "deferred_intact", "budget_deferral_vs_terminal_cleanup": "cancelled", "pause_preemption_vs_commit": "deferred_intact", "cleanup_vs_announcement": "recorded_only", "exempt_tier_vs_terminal_cleanup": "cancelled", "pause_preemption_vs_exempt_tier": "deferred_intact", "budget_deferral_vs_announcement": "deferred_intact"}
## Interim printed rank per claimant class;
## higher wins, composition transitive by rank,
## equal rank breaks under 14.5 cited, none
## restated. Stacking ceiling one claim per
## class per entity per tick interim.
const RANK := {"pause_preemption": 50, "terminal_cleanup": 40, "exempt_tier": 30, "announcement": 20, "base_rule": 10, "budget_deferral": 0, "commit": 10}
const STACKING_CEILING := 1
const HAZARDS := {
	"exempt_timers_fire_before_exemption_consulted": "repaired interim",
	"terminal_cleanup_loses_to_deferral": "repaired interim",
	"co_firing_pair_resolved_by_code_order": "repaired interim",
	"rival_rank_vocabulary_against_70_27": "repaired interim",
	"host_14_3_restated_or_reruled": "repaired interim",
	"loser_vanishes_without_fate_or_feedback": "repaired interim",
}
static func winner(pair: String) -> String:
	return String(WINNER.get(pair, ""))
static func loser_fate(pair: String) -> String:
	return String(LOSER_FATE.get(pair, ""))
static func rank(claimant: String) -> int:
	return int(RANK.get(claimant, -1))
## An exempt entity is skipped before its timers,
## announcements and claim releases fire interim;
## none of the three fires on the skip tick.
static func exempt_side_effects_on_skip() -> Dictionary:
	return {"timers_fire": false, "announcements_fire": false, "claim_releases_fire": false}
## Three or more claims compose transitively by
## printed rank interim; a winner's effect
## creating a new claim queues it to the next
## phase, never re-entering the same phase.
static func compose(claimants: Array) -> String:
	var best := ""
	var best_rank := -1
	for c in claimants:
		var r := rank(String(c))
		if r < 0:
			return ""
		if r > best_rank:
			best_rank = r
			best = String(c)
	return best
static func new_claim_same_phase_reenters() -> bool:
	return false
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"claimant_census":
				behaviour = "every co-firing pair prints its row interim, base rule against exempt tier, budget deferral against terminal cleanup, pause preemption against commit, cleanup against announcement, exempt tier against terminal cleanup, pause preemption against exempt tier and budget deferral against announcement, both claimants and the entity classes they can jointly claim named, the resolving phase citing 14.1 phase order and restating none of it, no claimant inheriting another's rank, exemption or fate by default"
			"precedence_tuple":
				behaviour = "the full precedence tuple prints per row interim citing the 70.27 template and restating none, claimant classes, rank and composition, exemption scope and duration bounded by its row and unbounded only where printed permanent for that class alone, stacking ceiling one claim per class per entity per tick with stacking past the ceiling having no effect and counting a defect, lawful tie-break citing 14.5, loser fate, evaluation order and feedback surface"
			"evaluation_order":
				behaviour = "evaluation order inside the pair prints interim, exemption consulted before timers, terminal cleanup before deferral, pause before an uncommitted commit, cleanup before announcement emission, the winner's effect visible to later phases in the same tick and to the loser only as its printed fate, no pair resolved by subsystem iteration order, registration order or container order"
			"loser_fate":
				behaviour = "the loser fate prints per pair interim as deferred intact, cancelled or recorded-only, base rule, commit, exempt tier under pause and deferred work deferred intact, deferral against cleanup and exemption against cleanup cancelled, announcement against cleanup recorded-only with the record's home named, no cancelled loser reported completed and no deferred loser reported dropped"
			"exempt_skip_side_effects":
				behaviour = "where an exempt entity is skipped the row states separately interim that its timers do not fire before the skip, its announcements do not fire on the skip tick and its claim releases do not fire until return, the three choices printed because each produces a different fortress from the same tick, exemption never consulted after the side effects it exists to suppress"
			"multi_claim_composition":
				behaviour = "three or more simultaneous claims compose transitively by printed rank interim, pause preemption over terminal cleanup over exempt tier over announcement over base rule and commit over budget deferral, equal rank breaking under 14.5 cited and restated none, composition yielding one winner or a printed tie outcome and never an accident of evaluation sequence, a winner's effect creating a new claim queueing that claim to the next phase and never re-entering the same phase"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, an exempt entity's timers firing before its exemption is consulted, terminal cleanup losing to deferral and co-firing pairs resolved by code order each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, none silently preserved by omission nor silently fixed by a helpful default, the printed row the only lawful source, dependents reporting PARTIAL naming this insert"
			"feedback_surface":
				behaviour = "the feedback surface prints per row interim, announcements emitted or suppressed, claims released or held and deferred work visible as deferred rather than vanished, what the player and later systems can observe of winner and loser in the same tick stated, recorded-only outcomes naming where the record lives, a loser vanishing without fate or feedback a defect"
			"unevidenced_labelling":
				behaviour = "classic precedence and exception behaviour unpinned for every row interim, zero precedence, exempt, preempt, deferral, loser or stacking tokens in genuine interface, d_init, init and announcements text, the genuine ORDERS_EXCEPTIONS bind a standing-orders surface and PAUSE_ON_LOAD a load setting, neither an evaluation order, remembered rank, exemption, stacking, tie-break or loser-fate rules never baked in, absence printing as absence, no row described as reproducing classic precedence"
	return {"ok": true, "classic": false, "reachable": reachable, "claimant_census": "claimant census interim as rowed, seven co-firing pairs, none classic", "precedence_tuple": "precedence tuple interim as rowed, citing 70.27, none classic", "evaluation_order": "evaluation order interim as rowed, exemption first, none classic", "loser_fate": "loser fate interim as rowed, never vanished, none classic", "exempt_skip_side_effects": "exempt skip side effects interim as rowed where reachable, none classic", "multi_claim_composition": "multi-claim composition interim as rowed, transitive rank, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, loser visible, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, ranks, exemption scope, deferred losers and recorded-only records survive save and load, a reload neither re-firing a skipped entity's timers nor resurrecting a cancelled loser nor reordering a pair by container order", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, exempt or classic, an unrowed claimant gets no invented rank or fate", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(timers_first: bool, cleanup_loses: bool, code_order: bool, rival_vocabulary: bool, host_restated: bool, loser_vanishes: bool) -> Dictionary:
	var flags: Array = []
	if timers_first:
		flags.append("exempt entity timers firing before exemption consulted")
	if cleanup_loses:
		flags.append("terminal cleanup losing to budget deferral")
	if code_order:
		flags.append("co-firing pair resolved by code or iteration order")
	if rival_vocabulary:
		flags.append("rival rank vocabulary against the 70.27 template")
	if host_restated:
		flags.append("host content from 14.3 restated or re-ruled")
	if loser_vanishes:
		flags.append("loser vanishing without printed fate or feedback")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
