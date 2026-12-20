class_name SchedulerAgingPrecedence
extends RefCounted
## Prompt 14.41 sole owner: scheduler aging
## override precedence — how far aging may
## promote deferred work past higher base
## classes, which classes are exempt from
## being overtaken, and what happens when two
## aged items tie at the cap. Cites 14.17
## scheduler budgets (base priorities, aging
## formula, caps), 14.6 deferral, 14.32
## decision deferral, 14.39 rule precedence,
## 70.27 precedence template; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: zero aging, ageing,
## scheduler, starvation, overtake or exempt
## tokens in genuine 0.47.05 interface, d_init
## and announcements text (grep verified, 0
## hits all three; init's only hit is an
## unrelated texture-averaging line). Genuine
## pins only init FPS_CAP:100 and
## G_FPS_CAP:50, cap 0 uncapped, frame-rate
## caps never an aging rule. Research R1
## (2026-12-20) pins the nearest classic
## analogue: designation priority 1-7, default
## 4, strict precedence over convenience since
## 0.40.20, and low-priority designations can
## starve indefinitely under incoming higher
## priority work until manually reprioritised
## (DF2014 wiki designations page) — classic
## job priority has NO aging rescue, so this
## scheduler aging layer is a project
## deviation, never classic behaviour. Every
## ceiling, exemption, tie and bound below is
## interim. Interim rows candidate,
## project-chosen, non-classic, PARTIAL naming
## VERIFY-207-01-F18-14-41-aging, spec
## VERIFY-35.7-precedence, deadline before
## consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-207-01-F18-14-41-aging"
const SPEC_VERIFY := "VERIFY-35.7-precedence"
const GENUINE := {"fps_cap_100_evidenced": true, "g_fps_cap_50_evidenced": true, "designation_priority_1_7_strict_evidenced": true, "designation_default_4_evidenced": true, "low_priority_starves_evidenced": true, "scheduler_aging_evidenced": false, "aging_ceiling_evidenced": false, "exempt_class_evidenced": false, "tie_at_cap_evidenced": false, "starvation_bound_evidenced": false, "evaluation_moment_evidenced": false}
## Work classes, base ranks and aging periods
## cited from 14.17; ceilings are this insert's
## interim ruling: no aged class may reach the
## exempt flee/combat base rank 90, so every
## non-exempt ceiling is min(14.17 cap, 89).
## Routine work's 14.17 cap 140 is thereby
## bounded to 89 interim; stacking past the
## ceiling has no effect.
const CLASSES := {
	"flee_combat": {"base": 90, "period": 1, "cap_1417": 100, "ceiling": 100, "exempt": true, "latency": 10},
	"fluids_temperature": {"base": 80, "period": 1, "cap_1417": 90, "ceiling": 89, "exempt": false, "latency": 10},
	"pathing": {"base": 60, "period": 5, "cap_1417": 80, "ceiling": 80, "exempt": false, "latency": 100},
	"job_assignment": {"base": 50, "period": 10, "cap_1417": 70, "ceiling": 70, "exempt": false, "latency": 200},
	"routine_work": {"base": 20, "period": 10, "cap_1417": 140, "ceiling": 89, "exempt": false, "latency": 1200},
	"stockpile_location": {"base": 10, "period": 20, "cap_1417": 35, "ceiling": 35, "exempt": false, "latency": 500},
}
const SURFACES := ["flee_combat", "fluids_temperature", "pathing", "job_assignment", "routine_work", "stockpile_location"]
const FORMS := ["claimant_census", "precedence_tuple", "aging_ceiling", "exemption_scope", "equal_rank_tie", "evaluation_order", "loser_fate", "hazard_labelling", "unevidenced_labelling"]
## Exemption scope is reachable only where an
## exemption can apply: the exempt class
## itself and the two classes whose 14.17 cap
## would otherwise reach or pass its base.
const REACHABLE := {
	"flee_combat": ["claimant_census", "precedence_tuple", "aging_ceiling", "exemption_scope", "equal_rank_tie", "evaluation_order", "loser_fate", "hazard_labelling", "unevidenced_labelling"],
	"fluids_temperature": ["claimant_census", "precedence_tuple", "aging_ceiling", "exemption_scope", "equal_rank_tie", "evaluation_order", "loser_fate", "hazard_labelling", "unevidenced_labelling"],
	"pathing": ["claimant_census", "precedence_tuple", "aging_ceiling", "equal_rank_tie", "evaluation_order", "loser_fate", "hazard_labelling", "unevidenced_labelling"],
	"job_assignment": ["claimant_census", "precedence_tuple", "aging_ceiling", "equal_rank_tie", "evaluation_order", "loser_fate", "hazard_labelling", "unevidenced_labelling"],
	"routine_work": ["claimant_census", "precedence_tuple", "aging_ceiling", "exemption_scope", "equal_rank_tie", "evaluation_order", "loser_fate", "hazard_labelling", "unevidenced_labelling"],
	"stockpile_location": ["claimant_census", "precedence_tuple", "aging_ceiling", "equal_rank_tie", "evaluation_order", "loser_fate", "hazard_labelling", "unevidenced_labelling"],
}
## Claimants outside the scheduler classes that
## aged work may never overtake interim: player
## input, terminal cleanup and announcement
## commit are served outside aging entirely,
## permanent exemption for those classes alone.
const EXEMPT_OUTSIDE := ["player_input", "terminal_cleanup", "announcement_commit"]
const HAZARDS := {
	"aged_bulk_overtakes_exempt_class": "repaired interim",
	"promotion_past_printed_ceiling": "repaired interim",
	"equal_rank_order_left_to_queue_order": "repaired interim",
	"private_boost_or_aging_rate": "repaired interim",
	"starved_class_silently_absent": "repaired interim",
	"aging_presented_as_classic": "repaired interim",
}
## Effective rank interim: 14.17 formula
## base + floor(waited / period), bounded by
## this insert's ceiling. Unknown class or
## negative wait refuses with -1.
static func effective_rank(work_class: String, waited_ticks: int) -> int:
	if not CLASSES.has(work_class) or waited_ticks < 0:
		return -1
	var c: Dictionary = CLASSES[work_class]
	return mini(int(c["base"]) + waited_ticks / int(c["period"]), int(c["ceiling"]))
static func may_overtake(aged_class: String, other_class: String, waited_ticks: int) -> bool:
	if not CLASSES.has(aged_class) or not CLASSES.has(other_class):
		return false
	if bool(CLASSES[other_class]["exempt"]):
		return false
	return effective_rank(aged_class, waited_ticks) > int(CLASSES[other_class]["base"])
## Equal effective rank interim tie-break:
## older enqueue tick wins, then lower stable
## identifier; queue position alone never
## decides. Returns winning id or -1 refused.
static func tie_winner(a: Dictionary, b: Dictionary) -> int:
	if not a.has("id") or not a.has("enqueue") or not b.has("id") or not b.has("enqueue"):
		return -1
	if int(a["enqueue"]) != int(b["enqueue"]):
		return int(a["id"]) if int(a["enqueue"]) < int(b["enqueue"]) else int(b["id"])
	return mini(int(a["id"]), int(b["id"]))
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"claimant_census":
				behaviour = "every scheduler work class prints its row interim across fresh arrival, deferral, ageing past each higher base class, reaching the aging cap and service after long deferral, base rank cited from 14.17, flee and combat exempt from being overtaken, every other class may overtake non-exempt classes by ageing and may be overtaken in turn, player input, terminal cleanup and announcement commit exempt outside the scheduler classes, no claimant inheriting another's rank, exemption or fate by default"
			"precedence_tuple":
				behaviour = "the full precedence tuple prints per row interim citing the 70.27 template and restating none, claimant classes, rank and composition, exemption scope and duration, stacking ceiling as the highest effective rank each class can reach, lawful tie-break older enqueue tick then stable identifier, loser fate, evaluation order and feedback surface, effective rank computed in this insert alone, consumers minting no private boost, aging rate or exemption, a class with no ceiling row never ageing past its base rank"
			"aging_ceiling":
				behaviour = "the aging ceiling prints per class interim, flee and combat 100, fluids and temperature bounded 89 below the exempt base 90, pathing 80, job assignment 70, routine work bounded 89 against its unbounded 14.17 cap 140, stockpile and location 35, stacking past the ceiling having no effect and promotion past it a defect, the starvation bound promised per class its 14.17 latency under sustained load interim"
			"exemption_scope":
				behaviour = "exemption prints bounded by its row interim, flee and combat work never overtaken by aged work of any class however long deferred, player input, terminal cleanup and announcement commit served outside aging with permanent exemption for those classes alone, every other exemption bounded and expiring with its row, aged bulk work overtaking an exempt class a defect however starved the bulk work is"
			"equal_rank_tie":
				behaviour = "two aged items tying at the cap or at any equal effective rank resolve interim by older enqueue tick, then lower stable identifier, never by queue position, container order or registration order alone, the loser keeping its accumulated age for the next evaluation, the same tie from the same save resolving the same way after load"
			"evaluation_order":
				behaviour = "effective rank is computed interim at the start of the tick before service, aging increments applied at the tick boundary from whole waited ticks, work arriving mid-tick joining the next evaluation and never overtaken or overtaking in its arrival tick, partial service preserving accumulated age, completion resetting it, deferral preserving it intact"
			"loser_fate":
				behaviour = "the loser fate prints per row interim, overtaken and tied-out work deferred intact with age preserved, never cancelled or silently dropped by promotion, a class approaching its starvation bound visible in diagnostic feedback as starved rather than silently absent, no surface implying input or cleanup work was served promptly when aged bulk work overtook non-exempt work"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, aged bulk work overtaking an exempt class, promotion past the printed ceiling, equal-effective-rank order left to queue order, a consumer applying a private boost, a starved class silently absent and aging presented as classic each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, none silently preserved or fixed"
			"unevidenced_labelling":
				behaviour = "classic aging unpinned for every row interim, zero aging, scheduler, starvation, overtake or exempt tokens in genuine interface, d_init and announcements text, frame-rate caps evidenced never an aging rule, researched designation priority 1 to 7 strict with low-priority work starving indefinitely evidencing that classic job priority has no aging rescue, this whole layer a labelled project deviation, absence printing as absence"
	return {"ok": true, "classic": false, "reachable": reachable, "claimant_census": "claimant census interim as rowed, six work classes plus exempt outside claimants, none classic", "precedence_tuple": "precedence tuple interim as rowed, citing 70.27, none classic", "aging_ceiling": "aging ceiling interim as rowed, bounded below exempt base, none classic", "exemption_scope": "exemption scope interim as rowed where reachable, bounded per row, none classic", "equal_rank_tie": "equal rank tie interim as rowed, enqueue then identifier, none classic", "evaluation_order": "evaluation order interim as rowed, tick-start computation, none classic", "loser_fate": "loser fate interim as rowed, deferred intact and visible, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, enqueue ticks, accumulated age, ceilings and exemptions survive save and load, a reload neither resetting age nor promoting past the ceiling nor changing a tie winner", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed work class gets no invented ceiling or exemption and may not age past base rank", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(overtakes_exempt: bool, past_ceiling: bool, queue_order_tie: bool, private_boost: bool, starved_absent: bool, presented_classic: bool) -> Dictionary:
	var flags: Array = []
	if overtakes_exempt:
		flags.append("aged bulk work overtaking an exempt class")
	if past_ceiling:
		flags.append("promotion past the printed ceiling")
	if queue_order_tie:
		flags.append("equal effective rank left to queue order")
	if private_boost:
		flags.append("consumer applying a private boost")
	if starved_absent:
		flags.append("starved class silently absent")
	if presented_classic:
		flags.append("aging presented as classic")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
