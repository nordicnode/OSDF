class_name ScheduledEventLifecycle
extends RefCounted
## Prompt 14.47 sole owner: interim
## scheduled-event lifecycle, pending,
## fired, cancelled, expired, missed
## and re-arming. Cites host 14,
## neighbours 14.37 simulation tiers
## and 21.10, template 70.36,
## registers 140.21/444.18 by label;
## none restated. No live consumers
## rewired, no screen changed.
## Genuine evidence first: shipped
## 0.47.05 announcements.txt pins
## SEASON_SPRING/SUMMER/AUTUMN/WINTER
## and SEASON_WET/DRY, NEW_MANDATE,
## NEW_WORK_MANDATE and MANDATE_ENDS,
## all A_D:D_D, and CARAVAN_ARRIVAL,
## DIPLOMAT_ARRIVAL, LIAISON_ARRIVAL
## A_D:D_D:P:R. Research R2
## (2026-12-20) pins arrivals: at
## most one migrant wave scheduled per
## season and a second scheduling is
## skipped while one is pending, no
## wave originally scheduled in
## winter, a siege-blocked wave is
## postponed to the same day next
## season rather than deleted, and
## caravans come elves spring, humans
## summer, dwarves autumn, none in
## winter. Zero scheduled, expired or
## rearm tokens in genuine interface,
## d_init, init and announcements
## text (grep verified 2026-12-20;
## the only pending hit is the
## ASSIGNTRADE_PENDING key bind). No
## classic missed-event fate,
## cancellation residue, expiry guard,
## re-arm rule or timer and meeting
## lifecycle is evidenced anywhere.
## Interim rows candidate,
## project-chosen, non-classic, PARTIAL
## naming VERIFY-218-01-F18-14-47-lifecycle,
## spec VERIFY-41.20-14-47-lifecycle,
## deadline before consumers rely on
## this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-218-01-F18-14-47-lifecycle"
const SPEC_VERIFY := "VERIFY-41.20-14-47-lifecycle"
const GENUINE := {"season_announcements_evidenced": true, "mandate_announcements_evidenced": true, "arrival_announcements_pause_recenter_evidenced": true, "one_migrant_wave_per_season_evidenced": true, "second_scheduling_skipped_while_pending_evidenced": true, "siege_blocked_wave_postponed_a_season_evidenced": true, "caravan_seasons_evidenced": true, "missed_fate_general_evidenced": false, "cancellation_residue_evidenced": false, "expiry_guard_evidenced": false, "rearm_rule_evidenced": false, "timer_lifecycle_evidenced": false, "meeting_lifecycle_evidenced": false}
## Event families crossed with states
## created, pending, fired, cancelled,
## expired and missed and absence
## cases paused, away and loaded past
## deadline. A season cannot be
## cancelled, so its cancellation
## residue row prints impossible;
## every other family can be.
const FAMILIES := ["timer", "season", "mandate", "meeting", "arrival"]
const CANCELLABLE := ["timer", "mandate", "meeting", "arrival"]
const STATES := ["created", "pending", "fired", "cancelled", "expired", "missed"]
const ABSENCES := ["paused", "away", "loaded_past_deadline"]
const FORMS := ["lifecycle_census", "lifecycle_tuple", "transition_guards", "missed_fate", "cancellation_residue", "rearm_rule", "hazard_labelling", "feedback_surface"]
static func reachable(family: String, form: String) -> bool:
	if not FAMILIES.has(family) or not FORMS.has(form):
		return false
	if form == "cancellation_residue":
		return CANCELLABLE.has(family)
	return true
const HAZARDS := {
	"missed_event_fires_contrary_to_rows": "repaired interim",
	"cancellation_leaves_a_live_timer": "repaired interim",
	"fired_event_rearms_without_a_row": "repaired interim",
	"cancelled_event_resurrects_on_load": "repaired interim",
	"missed_events_coalesce_or_duplicate_silently": "repaired interim",
	"half_fired_event_presented_complete": "repaired interim",
}
## Interim transitions: created arms
## to pending, pending alone fires,
## cancels, expires or is missed;
## fired, cancelled, expired and
## missed are absorbing for that
## instance, no reversal route, and
## re-arming creates a named successor
## instance with its own deadline
## while the original stays terminal.
## Unknown state or action refused.
static func transition(state: String, action: String) -> Dictionary:
	match [state, action]:
		["created", "arm"]:
			return {"ok": true, "state": "pending", "successor": false}
		["pending", "fire"]:
			return {"ok": true, "state": "fired", "successor": false}
		["pending", "cancel"]:
			return {"ok": true, "state": "cancelled", "successor": false}
		["pending", "expire"]:
			return {"ok": true, "state": "expired", "successor": false}
		["pending", "miss"]:
			return {"ok": true, "state": "missed", "successor": false}
		["fired", "rearm"], ["expired", "rearm"], ["missed", "rearm"]:
			return {"ok": true, "state": state, "successor": true, "successor_state": "pending"}
		["cancelled", "rearm"], ["created", "fire"], ["created", "cancel"], ["fired", "fire"], ["fired", "cancel"], ["cancelled", "fire"], ["expired", "fire"], ["missed", "fire"], ["pending", "rearm"], ["pending", "arm"]:
			return {"ok": true, "state": state, "successor": false, "refused": true}
	return {"ok": false}
## Interim missed fate per family,
## same row paused, away or loaded
## past deadline, so reloading never
## double-fires or quietly drops an
## event: a timer fires late exactly
## once, seasons coalesce to the
## current season with one firing,
## a mandate expires instead of
## firing late against a changed
## fortress, a meeting dies, and an
## arrival is postponed a season,
## the evidenced siege-blocked fate
## generalised interim. Unknown
## family or absence refused.
static func missed_fate(family: String, absence: String) -> String:
	if not FAMILIES.has(family) or not ABSENCES.has(absence):
		return "refused"
	match family:
		"timer":
			return "fire_late_once"
		"season":
			return "coalesce_to_current"
		"mandate":
			return "expire"
		"meeting":
			return "die"
		"arrival":
			return "postpone_one_season"
	return "refused"
## Interim coalescing count: however
## many season boundaries were missed,
## exactly one season firing and one
## announcement result, skipped
## seasons leave no residue entries;
## a second arrival scheduling while
## one is pending is skipped, the
## evidenced migrant rule, so pending
## arrivals never stack. Negative
## counts refused.
static func coalesced_firings(family: String, missed_count: int) -> int:
	if missed_count < 0 or not FAMILIES.has(family):
		return -1
	if missed_count == 0:
		return 0
	if family == "season":
		return 1
	if family == "timer":
		return missed_count
	return 0
static func arrival_scheduling(pending_already: bool) -> String:
	if pending_already:
		return "skipped_while_pending"
	return "scheduled"
## Interim re-arm rule: season,
## mandate and arrival re-arm only as
## a successor instance with its own
## deadline, never by reviving the
## fired instance; timer and meeting
## have no automatic re-arm and need
## explicit new creation; a cancelled
## event of any family never re-arms.
## Unknown family refused.
static func rearm_rule(family: String) -> String:
	match family:
		"season", "mandate", "arrival":
			return "successor_instance"
		"timer", "meeting":
			return "explicit_creation_only"
	return "refused"
## Interim cancellation residue:
## cancelling leaves exactly the
## printed residue and no live timer;
## expiry follows its own guard and
## residue rather than borrowing
## cancellation's. A season cannot be
## cancelled. Unknown family refused.
static func cancellation_residue(family: String) -> String:
	match family:
		"timer":
			return "no_announcement_no_live_timer"
		"mandate":
			return "mandate_list_entry_removed_no_live_timer"
		"meeting":
			return "meeting_list_entry_removed_no_live_timer"
		"arrival":
			return "pending_arrival_cleared_no_live_timer"
		"season":
			return "impossible_season_cannot_be_cancelled"
	return "refused"
static func row(family: String, form: String) -> Dictionary:
	if not FAMILIES.has(family) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var is_reachable := reachable(family, form)
	var behaviour := "impossible combination interim, a season cannot be cancelled and leaves no cancellation residue, stated in words"
	if is_reachable:
		match form:
			"lifecycle_census":
				behaviour = "every event family timer season mandate meeting and arrival crossed with every state created pending fired cancelled expired and missed and every absence case paused away and loaded past deadline interim, impossible combinations print impossible, no row inherits another fields, every state terminal branch reversal route residue class and part-done state appears once"
			"lifecycle_tuple":
				behaviour = "the full 70.36 lifecycle tuple prints per row interim citing the template and restating none, entity and state census entry guards exit guards reversible-or-absorbing partition interrupted-transition fate residue ledger save load and mode fate VERIFY ID and interim label, together with family state late coalesce or die fate cancellation residue and re-arm rule, none no reversal route no residue and no interrupted state stated in words where ruled never silent"
			"transition_guards":
				behaviour = "an event becomes pending only through its creation guard and fires only from pending at its deadline interim, firing cancellation expiry and missing are absorbing for that instance with no reversal route stated in words, interrupting creation or firing leaves no event a pending event or a named part-fired residue never a half-fired event presented complete, deadlines missed state and successors survive save load and mode transfer as they stand"
			"missed_fate":
				behaviour = "an event missed while paused away or loaded past its deadline follows its family row interim, timer fires late exactly once, seasons coalesce to the current season with one firing and one announcement and no residue for skipped seasons, mandate expires rather than firing late against a changed fortress, meeting dies, arrival postpones one season as the evidenced siege-blocked wave does, reloading past a deadline applies the same row as being away without double-firing or quietly dropping the event"
			"cancellation_residue":
				behaviour = "cancellation and expiry are distinct successors interim, cancelling leaves exactly the printed residue in announcements claims mandates or list entries and no live timer, expiry follows its own guard and residue rather than borrowing cancellation's, a cancelled event never resurrects on load"
			"rearm_rule":
				behaviour = "a fired expired or missed season mandate or arrival re-arms only as a named successor instance with its own deadline and residue interim while the original stays terminal, timer and meeting have no automatic re-arm and need explicit new creation, a cancelled event never re-arms duplicates or resurrects, a one-shot arrival never becomes recurring except through the printed successor transition, and a second arrival scheduling while one is pending is skipped as evidenced for migrant waves"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, a missed event firing contrary to rows, cancellation leaving a live timer, a fired event re-arming without a row, a cancelled event resurrecting on load, missed events coalescing or duplicating silently and a half-fired event presented complete each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine season mandate and arrival announcement facts printed with these rows and not ruled away"
			"feedback_surface":
				behaviour = "each row states whether the event is pending fired cancelled expired or missed interim, what a missed deadline will do and what residue cancellation or firing left, season and mandate announcements keep their evidenced A_D:D_D form and caravan diplomat and liaison arrivals their evidenced pause and recenter, no surface presents interim as classic or shows a state successor or residue beyond its row, identical lifecycle states present identical surfaces"
	return {"ok": true, "classic": false, "reachable": is_reachable, "lifecycle_census": "lifecycle census interim as rowed, five families six states three absences, none classic", "lifecycle_tuple": "lifecycle tuple interim as rowed, citing 70.36, none classic", "transition_guards": "transition guards interim as rowed, pending alone fires, terminal absorbing, none classic", "missed_fate": "missed fate interim as rowed per family, none classic", "cancellation_residue": "cancellation residue interim as rowed where reachable, no live timer, none classic", "rearm_rule": "re-arm rule interim as rowed, successor instance only, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, evidenced announcement forms kept, none classic", "persistence": "persistence interim, deadlines missed state and re-arm successors carried across save load retire and mode transfer, reload past deadline applies the missed row once", "unknown_family": "unknown family interim, unknown represented unknown, never shown as rowed or classic, an unrowed event family gets no invented lifecycle", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(missed_contrary: bool, live_timer: bool, rearm_without_row: bool, resurrects_on_load: bool, coalesce_duplicate: bool, half_fired: bool) -> Dictionary:
	var flags: Array = []
	if missed_contrary:
		flags.append("missed event fired contrary to rows")
	if live_timer:
		flags.append("cancellation left a live timer")
	if rearm_without_row:
		flags.append("fired event re-armed without a row")
	if resurrects_on_load:
		flags.append("cancelled event resurrected on load")
	if coalesce_duplicate:
		flags.append("missed events coalesced or duplicated silently")
	if half_fired:
		flags.append("half-fired event presented complete")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for f in FAMILIES:
		for form in FORMS:
			if reachable(f, form):
				reach += 1
	return {"families": FAMILIES.size(), "cancellable": CANCELLABLE.size(), "states": STATES.size(), "absences": ABSENCES.size(), "forms": FORMS.size(), "rows": FAMILIES.size() * FORMS.size(), "reachable": reach, "impossible": FAMILIES.size() * FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 7, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
