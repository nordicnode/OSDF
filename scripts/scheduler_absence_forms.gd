class_name SchedulerAbsenceForms
extends RefCounted
## Prompt 14.49 sole owner: interim
## scheduler absence forms, empty
## queues, zero delay/duration,
## cancelled, missed and
## never-scheduled events. Cites host
## 14.48, neighbours 14.46, 14.47 and
## 23.27, template 70.38, registers
## 140.23/444.20 by label; none
## restated. No live consumers
## rewired, no screen changed, so no
## visual debt is created or
## announced here.
## Genuine evidence first: shipped
## 0.47.05 announcements.txt pins
## CANCEL_JOB A_D:D_D, DIG_CANCEL_WARM
## and DIG_CANCEL_DAMP A_D:D_D:P:R,
## and EMPTY_CONTAINER A_D:D_D. Zero
## queue, scheduled, missed or
## absence tokens in genuine
## interface, d_init, init and
## announcements text (grep verified
## 2026-12-20; the only timer hits
## are hauling-stop timer binds).
## Research R1/R2 pins the job
## auction and arrival postponement
## behind neighbours 14.46/14.47. No
## classic empty-queue observability,
## zero-delay firing tick, absent
## timer default phase, or cancelled
## versus never-scheduled record
## distinction is evidenced anywhere.
## Interim rows candidate,
## project-chosen, non-classic, PARTIAL
## naming VERIFY-221-01-F18-14-49-absence,
## spec VERIFY-43.20-14-49-absence,
## deadline before consumers rely on
## this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-221-01-F18-14-49-absence"
const SPEC_VERIFY := "VERIFY-43.20-14-49-absence"
const GENUINE := {"cancel_job_announcement_evidenced": true, "dig_cancel_announcements_evidenced": true, "empty_container_announcement_evidenced": true, "empty_queue_observability_evidenced": false, "zero_delay_firing_tick_evidenced": false, "absent_timer_default_phase_evidenced": false, "cancelled_vs_never_record_evidenced": false, "missed_event_fate_evidenced": false, "absence_persistence_evidenced": false}
## Surfaces crossed with absence
## forms. A queue itself carries no
## delay or duration, and a timer or
## event is never an empty queue, so
## those four combinations print
## impossible; unknown surfaces and
## forms are refused, never rowed by
## analogy.
const SURFACES := ["deferred_queue", "timer", "scheduled_event"]
const ABSENCE_FORMS := ["empty_queue", "zero_delay", "zero_duration", "cancelled_to_none", "missed", "never_scheduled"]
const FORMS := ["absence_census", "absence_tuple", "empty_queue_behaviour", "zero_quantity_behaviour", "cancelled_missed_never", "negation_wording", "hazard_labelling", "feedback_surface"]
static func reachable(surface: String, absence_form: String) -> bool:
	if not SURFACES.has(surface) or not ABSENCE_FORMS.has(absence_form):
		return false
	if surface == "deferred_queue":
		return absence_form != "zero_delay" and absence_form != "zero_duration"
	return absence_form != "empty_queue"
const HAZARDS := {
	"zero_delay_fires_non_rowed_tick_or_never": "repaired interim",
	"cancelled_and_never_scheduled_identical": "repaired interim",
	"empty_queue_retains_phantom_event": "repaired interim",
	"missed_event_silently_reschedules": "repaired interim",
	"known_empty_collapses_with_unknown": "repaired interim",
	"zero_collapses_with_unset_default": "repaired interim",
}
## Interim zero-delay firing: due on
## the schedule tick, fires at the
## first scheduler phase at or after
## due, offset 0 when queued before
## that phase and 1 when queued
## during or after it, exactly once,
## never an arbitrary tick and never
## not at all. Negative delay is not
## zero delay and is refused here;
## sign conventions belong to 14.50.
static func zero_delay_offset(queued_before_phase: bool) -> int:
	return 0 if queued_before_phase else 1
static func delay_offset(delay_ticks: int, queued_before_phase: bool) -> int:
	if delay_ticks < 0:
		return -1
	if delay_ticks == 0:
		return zero_delay_offset(queued_before_phase)
	return delay_ticks
## Interim zero duration is a present
## quantity: start and end fall on
## the same tick, duration reads
## exactly 0, and it is never an
## unset timer taking a default.
static func duration_ticks(duration: int) -> int:
	if duration < 0:
		return -1
	return duration
## Interim record states stay
## distinct: cancelled keeps a
## tombstone record, missed keeps a
## missed record, never-scheduled
## has no record at all, and an
## empty queue is known-empty with
## an explicit count of 0, never
## unknown and never a phantom.
static func record_state(absence_form: String) -> String:
	match absence_form:
		"empty_queue":
			return "known_empty_count_0"
		"zero_delay", "zero_duration":
			return "present_zero_quantity"
		"cancelled_to_none":
			return "cancelled_tombstone"
		"missed":
			return "missed_record"
		"never_scheduled":
			return "no_record"
	return "refused"
## Interim negation wording separates
## the four states in words; no two
## share a wording.
static func negation_wording(state: String) -> String:
	match state:
		"never_scheduled":
			return "not scheduled"
		"cancelled_to_none":
			return "no longer scheduled"
		"not_yet_due":
			return "not yet due"
		"missed":
			return "due but missed"
	return "refused"
## Interim absent-timer default: the
## named scheduler phase, source
## printed as interim, never
## presented as a present value.
static func absent_timer_default_phase() -> Dictionary:
	return {"phase": "scheduler_phase", "source": "interim default, project-chosen, non-classic", "present_value": false}
## Interim persistence: every absence
## state survives pause, save, load,
## retire and mode transfer as
## rowed; reload never fires a
## zero-delay event twice, drops it,
## or revives a cancelled one.
static func state_after_reload(absence_form: String) -> String:
	if ABSENCE_FORMS.has(absence_form):
		return absence_form
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"absence_census":
			behaviour = "every surface deferred queue timer and scheduled event crossed with every absence form empty queue zero delay zero duration cancelled-to-none missed and never scheduled interim, eighteen combinations fourteen reachable four impossible printed impossible, a queue carries no delay or duration and a timer or event is never an empty queue, no row inherits another fields, every absent present-but-empty zero null unknown negated and default-substituted form appears once"
		"absence_tuple":
			behaviour = "the full 70.38 absence tuple prints per row interim citing the template and restating none, subject and surface class absence form empty container behaviour no-target owner witness diagnoser and worker forms missing-entity reference per consumer behaviour refuse no-op wait cancel default or placeholder empty-state text and count form zero versus blank omitted versus explicit none negation wording persistence auto-clear and save load retire mode-transfer survival VERIFY ID and interim label, no target no owner no witness no default no text and no persistence stated in words where ruled never silent, every default names its source"
		"empty_queue_behaviour":
			behaviour = "an empty deferred queue contains no phantom event interim, known-empty with explicit count 0 never unknown, no observable text and no pause behaviour rowed rather than inferred from silence, a queue emptied by cancellation keeps cancelled tombstones distinct from a queue that never held anything"
		"zero_quantity_behaviour":
			behaviour = "zero delay and zero duration are present quantities interim never unset timers, zero delay due on the schedule tick fires at the first scheduler phase at or after due offset 0 queued before the phase and 1 during or after it exactly once never an arbitrary tick and never not at all, zero duration starts and ends the same tick reading exactly 0, an absent timer takes only the named scheduler phase interim default with source printed never presented as a present value"
		"cancelled_missed_never":
			behaviour = "cancelled-to-none missed and never-scheduled keep distinct records and consequences interim, cancellation keeps a tombstone and is never rewritten as never having existed, a missed event keeps a missed record and is never silently rescheduled or fired late without a row, never-scheduled has no record at all, queue emptiness zero timers and cancelled or missed state survive pause save load retire and mode transfer without reload firing zero delay twice dropping it or reviving a cancelled one"
		"negation_wording":
			behaviour = "negation wording separates not scheduled no longer scheduled not yet due and due but missed interim, no two states share a wording, known-empty never collapses with unknown zero never collapses with unset or default and blank never collapses with omitted or explicit none without a row"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, zero delay firing on a non-rowed tick or never cancelled and never-scheduled behaving identically empty queues retaining phantom events missed events silently rescheduling known-empty collapsing with unknown and zero collapsing with unset default each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, no faithful quirk silently preserved or fixed, genuine cancel-job dig-cancel and empty-container announcement facts printed with these rows and not ruled away"
		"feedback_surface":
			behaviour = "each row states which queue timer or event is absent in which form on what tick anything fires and what text or pause behaviour makes the absence observable interim, empty queue no text and no pause zero delay fires at its rowed phase cancelled and missed keep their distinct records, no surface presents interim as classic or discloses beyond its row, identical absence rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "absence_census": "absence census interim as rowed, three surfaces six absence forms fourteen reachable four impossible, none classic", "absence_tuple": "absence tuple interim as rowed, citing 70.38, none classic", "empty_queue_behaviour": "empty queue interim as rowed, known-empty count 0 no phantom no text no pause, none classic", "zero_quantity_behaviour": "zero quantity interim as rowed, zero delay offset 0 or 1 by phase zero duration same tick, none classic", "cancelled_missed_never": "cancelled missed never interim as rowed, tombstone missed record and no record distinct, none classic", "negation_wording": "negation wording interim as rowed, four distinct wordings, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, evidenced announcement forms kept, none classic", "persistence": "persistence interim, absence state carried across pause save load retire and mode transfer, reload never double-fires drops or revives", "unknown_surface": "unknown surface interim, unknown represented unknown, never shown as known-empty zero or classic, an unrowed absence gets no invented form", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(zero_non_rowed: bool, cancelled_never_identical: bool, phantom_event: bool, missed_reschedules: bool, empty_unknown_collapse: bool, zero_unset_collapse: bool) -> Dictionary:
	var flags: Array = []
	if zero_non_rowed:
		flags.append("zero delay fired on a non-rowed tick or never")
	if cancelled_never_identical:
		flags.append("cancelled and never-scheduled behaved identically")
	if phantom_event:
		flags.append("empty queue retained a phantom event")
	if missed_reschedules:
		flags.append("missed event silently rescheduled")
	if empty_unknown_collapse:
		flags.append("known-empty collapsed with unknown")
	if zero_unset_collapse:
		flags.append("zero collapsed with unset or default")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for a in ABSENCE_FORMS:
			if reachable(s, a):
				reach += 1
	return {"surfaces": SURFACES.size(), "absence_forms": ABSENCE_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * ABSENCE_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * ABSENCE_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
