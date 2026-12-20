class_name DeferredQueueReentrancy
extends RefCounted
## Prompt 14.46 sole owner: interim
## deferred-queue re-entrancy,
## enqueue-during-phase timing, chain
## depth and aged-work order. Cites
## host 14.6 budget deferral, neighbours
## 14.17, 14.32 deferral budgets, 14.40
## iteration-order precedence, 70.31
## concurrency template, registers
## 140.19/444.16 by label; none
## restated. No live consumers rewired,
## no screen changed.
## Genuine evidence first: research R1
## (2026-12-20) pins the one evidenced
## deferred mechanism: job assignment is
## a two-sided auction since 0.40.20,
## assignment and application checks
## every 100 ticks staggered, contention
## through an application binary heap
## capped at 2000 nodes, highest
## application value wins. Zero queue,
## deferred or enqueue tokens in genuine
## interface, d_init, init and
## announcements text (grep verified
## 2026-12-20; every chain hit is a
## chain key bind or the MISCHIEF_CHAIN
## announcement). No classic enqueue
## timing, chain-depth bound, overflow
## fate, new-versus-aged order or
## exactly-once scope is evidenced
## anywhere. Interim rows candidate,
## project-chosen, non-classic, PARTIAL
## naming VERIFY-216-01-F18-14-46-reentrancy,
## spec VERIFY-39.21-14-46-concurrency,
## deadline before consumers rely on
## this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-216-01-F18-14-46-reentrancy"
const SPEC_VERIFY := "VERIFY-39.21-14-46-concurrency"
const JOB_HEAP_CAP := 2000
const JOB_LOOP_TICKS := 100
const GENUINE := {"job_auction_evidenced": true, "job_heap_cap_2000_evidenced": true, "job_highest_value_wins_evidenced": true, "assignment_application_100_tick_evidenced": true, "enqueue_timing_evidenced": false, "chain_depth_bound_evidenced": false, "overflow_fate_evidenced": false, "aged_order_evidenced": false, "exactly_once_scope_evidenced": false, "backlog_surface_evidenced": false}
## Queue classes crossed with enqueue
## moments before, during and after the
## owning phase and chain lengths none,
## single and chained. Announcement
## dispatch cannot enqueue work, so its
## chain rows print impossible; every
## other class can chain interim.
const CLASSES := ["job_application", "need_response", "blocked_job_retest", "mood_trigger", "cancellation_notice", "announcement_dispatch"]
const CHAIN_CLASSES := ["job_application", "need_response", "blocked_job_retest", "mood_trigger", "cancellation_notice"]
const MOMENTS := ["before_phase", "during_phase", "after_phase"]
const CHAIN_LENGTHS := ["none", "single", "chained"]
const FORMS := ["concurrency_census", "concurrency_tuple", "enqueue_timing", "chain_depth", "aged_order", "exactly_once", "hazard_labelling", "feedback_surface"]
static func reachable(queue_class: String, form: String) -> bool:
	if not CLASSES.has(queue_class) or not FORMS.has(form):
		return false
	if form == "chain_depth":
		return CHAIN_CLASSES.has(queue_class)
	return true
const HAZARDS := {
	"unbounded_same_tick_enqueue_chain": "repaired interim",
	"aged_work_starved_by_fresh_enqueues": "repaired interim",
	"deferred_work_executed_twice": "repaired interim",
	"work_lost_at_pause_save_boundary": "repaired interim",
	"phase_already_passed_wraparound": "repaired interim",
	"scan_order_decides_execution": "repaired interim",
}
## Interim enqueue timing: work enqueued
## before its phase runs the same tick;
## work enqueued during or after its
## phase runs the next tick, never
## re-entering a phase already running
## or passed, and never wrapping into a
## phase already passed this tick.
## Unknown moment refused.
static func execution_delay_ticks(moment: String) -> int:
	match moment:
		"before_phase":
			return 0
		"during_phase", "after_phase":
			return 1
	return -1
## Interim chain bound: a chain may
## nest at most 8 deep inside one tick;
## depth 9 and beyond defers whole to
## the next tick, never dropped and
## never coalesced away, so no chain
## loops within one tick starving other
## phases or the frame. Negative depth
## refused.
const CHAIN_DEPTH_BOUND := 8
static func chain_verdict(depth: int) -> String:
	if depth < 0:
		return "refused"
	if depth <= CHAIN_DEPTH_BOUND:
		return "run_same_tick"
	return "defer_next_tick"
## Interim aged-work order: strict
## enqueue order by enqueue tick then
## sequence, so aged work always runs
## before fresher work and fresh
## enqueues cannot starve aged work.
## Permuting scan order changes nothing
## because the key is printed on the
## item, not its container position.
## Malformed items refused.
static func order_items(items: Array) -> Dictionary:
	var keyed: Array = []
	for it in items:
		if typeof(it) != TYPE_DICTIONARY or not it.has("id") or not it.has("enqueued_tick") or not it.has("sequence"):
			return {"ok": false}
		if int(it["enqueued_tick"]) < 0 or int(it["sequence"]) < 0:
			return {"ok": false}
		keyed.append(it)
	keyed.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if int(a["enqueued_tick"]) != int(b["enqueued_tick"]):
			return int(a["enqueued_tick"]) < int(b["enqueued_tick"])
		if int(a["sequence"]) != int(b["sequence"]):
			return int(a["sequence"]) < int(b["sequence"])
		return int(a["id"]) < int(b["id"]))
	var ids: Array = []
	for it in keyed:
		ids.append(int(it["id"]))
	return {"ok": true, "order": ids}
## Interim exactly-once: one claim
## token per item, pending to claimed
## to done, a second claim on claimed
## or done work refused, and the token
## state is what save, load and pause
## carry, so a saved queue snapshot can
## neither duplicate nor lose work at
## the boundary. Unknown state refused.
static func claim_transition(state: String, action: String) -> Dictionary:
	match [state, action]:
		["pending", "claim"]:
			return {"ok": true, "state": "claimed", "executes": true}
		["claimed", "complete"]:
			return {"ok": true, "state": "done", "executes": false}
		["claimed", "claim"], ["done", "claim"], ["done", "complete"], ["pending", "complete"]:
			return {"ok": true, "state": state, "executes": false, "refused": true}
	return {"ok": false}
static func row(queue_class: String, form: String) -> Dictionary:
	if not CLASSES.has(queue_class) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var is_reachable := reachable(queue_class, form)
	var behaviour := "impossible combination interim, announcement dispatch cannot enqueue work and has no chain, stated in words"
	if is_reachable:
		match form:
			"concurrency_census":
				behaviour = "every queue class crossed with enqueue moments before during and after its phase and chain lengths none single and chained interim, job application need response blocked job retest mood trigger and cancellation notice can chain, announcement dispatch cannot enqueue work and its chain rows print impossible, no row inherits another fields by analogy and every half-applicable operation two-tick reader and simultaneous claim appears exactly once"
			"concurrency_tuple":
				behaviour = "the full 70.31 concurrency tuple prints per row interim citing the template and restating none, operation or reader and host actors and systems processing-order key naming phase subsystem and deterministic tie key citing 14.5 read basis per step as tick-start snapshot named phase or live atomic unit and observable intermediate states simultaneous-claim winner and loser fate deferred-queue enqueue and execution timing and chain bound exactly-once scope across pause save load and activation permutation-invariance statement over list ID and scan order or stated order-dependence VERIFY ID and interim label, no unnotated simultaneous atomic or eventually language"
			"enqueue_timing":
				behaviour = "work enqueued before its phase executes the same tick interim, work enqueued during or after its phase executes the next tick and never re-enters a phase already running or passed, no wrap into a phase already passed unless a row states that wrap explicitly and no row does, execution tick printed per enqueue moment as same or next, stale repeated or re-entered surfaces follow their row never frame rate or menu path"
			"chain_depth":
				behaviour = "enqueue chains nest at most 8 deep inside one tick interim, depth 9 and beyond defers whole to the next tick never dropped and never coalesced away, overflow fate printed per row so no chain loops within one tick starving other phases or the frame, the evidenced job application heap cap 2000 cited from research R1 and not restated as a chain bound"
			"aged_order":
				behaviour = "aged work and freshly enqueued work order only by the printed key interim, enqueue tick then sequence then id, so aged work always runs before fresher work and fresh enqueues cannot starve aged work contrary to the aging rows cited from host 14.6, permuting enqueue scan order changes execution order nowhere because the key rides on the item not its container position"
			"exactly_once":
				behaviour = "every item executes exactly once across pause save and load interim, one claim token per item pending to claimed to done, a second claim on claimed or done work refused, token state is what the saved queue snapshot carries so work is neither duplicated by the snapshot nor lost at the boundary, activation and mode transfer carry the same token by citation"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, unbounded same-tick enqueue chains, aged work starved by fresh enqueues contrary to the rows, deferred work executed twice, work lost at the pause save boundary, wraparound into a phase already passed and scan order deciding execution each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine job auction heap facts printed with these rows and not ruled away"
			"feedback_surface":
				behaviour = "no diagnostic or player surface shows deferred-work backlog chain truncation or starvation markers interim, overflow deferral is silent because no genuine backlog surface is evidenced, no surface presents an interim rule as classic or discloses internal order basis or queue state beyond its row, identical inputs present identical surfaces permuted order included"
	return {"ok": true, "classic": false, "reachable": is_reachable, "concurrency_census": "concurrency census interim as rowed, six classes three moments three chain lengths, none classic", "concurrency_tuple": "concurrency tuple interim as rowed, citing 70.31, none classic", "enqueue_timing": "enqueue timing interim as rowed, before same tick during and after next tick, none classic", "chain_depth": "chain depth interim as rowed where reachable, bound 8 overflow defers, none classic", "aged_order": "aged order interim as rowed, enqueue tick then sequence, none classic", "exactly_once": "exactly once interim as rowed, claim token across pause save load, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, no backlog surface, none classic", "persistence": "persistence interim, claim token state carried across save load pause activation and mode transfer, queue snapshot neither duplicates nor loses work", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed queue class gets no invented timing", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(unbounded_chain: bool, aged_starved: bool, executed_twice: bool, lost_at_boundary: bool, wraparound: bool, scan_order_decides: bool) -> Dictionary:
	var flags: Array = []
	if unbounded_chain:
		flags.append("unbounded same-tick enqueue chain contrary to rows")
	if aged_starved:
		flags.append("aged work starved by fresh enqueues contrary to rows")
	if executed_twice:
		flags.append("deferred work executed twice")
	if lost_at_boundary:
		flags.append("deferred work lost at pause save boundary")
	if wraparound:
		flags.append("execution wrapped into a phase already passed")
	if scan_order_decides:
		flags.append("scan order decided execution order")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for c in CLASSES:
		for f in FORMS:
			if reachable(c, f):
				reach += 1
	return {"classes": CLASSES.size(), "chain_classes": CHAIN_CLASSES.size(), "moments": MOMENTS.size(), "chain_lengths": CHAIN_LENGTHS.size(), "forms": FORMS.size(), "rows": CLASSES.size() * FORMS.size(), "reachable": reach, "impossible": CLASSES.size() * FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
