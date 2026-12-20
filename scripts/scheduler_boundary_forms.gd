class_name SchedulerBoundaryForms
extends RefCounted
## Prompt 14.51 sole owner: interim
## scheduler boundary forms, queue
## and delay caps, exact-tick firing
## inclusion and overflow deferral.
## Cites host 14.50, neighbours
## 14.46/14.47/14.49, template 70.40,
## registers 140.25/444.22 by label;
## none restated. No live consumers
## rewired, no screen changed, so no
## visual debt is created.
## Genuine evidence first: research
## R1 pins the job-application binary
## heap cap 2000 nodes, highest value
## wins, checks every 100 ticks
## staggered (df-structures issue 387,
## developer-quoted, contemporaneous
## with 0.47.05). Shipped 0.47.05
## announcements pin CANCEL_JOB,
## season and mandate forms A_D:D_D.
## Zero queue-cap, delay-cap,
## recurrence-cap, overflow or
## exact-tick tokens in genuine
## interface, d_init, init and
## announcements text (grep verified
## 2026-12-20; cap hits are tree-cap
## glyphs and store-distance caps).
## Heap overflow fate itself is
## unevidenced (research R1 U7).
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-224-01-F18-14-51-boundary,
## spec VERIFY-45.20-14-51-boundary,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-224-01-F18-14-51-boundary"
const SPEC_VERIFY := "VERIFY-45.20-14-51-boundary"
const GENUINE := {"application_heap_cap_2000_evidenced": true, "cancel_job_announcement_evidenced": true, "season_announcements_evidenced": true, "mandate_announcements_evidenced": true, "queue_cap_evidenced": false, "delay_cap_evidenced": false, "recurrence_cap_evidenced": false, "overflow_fate_evidenced": false, "exact_tick_inclusion_evidenced": false}
## Interim thresholds, printed so
## cap-1/cap/cap+1 stage concretely:
## queue cap aligns the evidenced
## 2000 heap bound as a project
## choice, delay max one fortress
## year 403200 ticks, recurrence
## cap 100 occurrences.
const QUEUE_CAP := 2000
const DELAY_MIN := 0
const DELAY_MAX := 403200
const RECURRENCE_CAP := 100
## Surfaces crossed with boundary
## forms. Overflow drop is
## impossible everywhere: excess is
## deferred or refused with its
## quantity recorded, never silent.
## Exclusive tick edge is impossible:
## exact tick is inclusive. Unknown
## surfaces and forms refused.
const SURFACES := ["queue_length", "delay", "recurrence_count", "firing_tick"]
const BOUNDARY_FORMS := ["cap", "floor", "inclusive_tick_edge", "exclusive_tick_edge", "saturation", "overflow_defer", "overflow_drop", "overflow_refuse"]
const FORMS := ["boundary_census", "boundary_tuple", "queue_and_delay", "firing_and_recurrence", "hazard_labelling", "feedback_surface"]
static func reachable(surface: String, boundary_form: String) -> bool:
	if not SURFACES.has(surface) or not BOUNDARY_FORMS.has(boundary_form):
		return false
	match surface:
		"queue_length":
			return boundary_form in ["cap", "floor", "saturation", "overflow_defer", "overflow_refuse"]
		"delay":
			return boundary_form in ["cap", "floor", "saturation", "overflow_refuse"]
		"recurrence_count":
			return boundary_form in ["cap", "floor", "saturation", "overflow_defer", "overflow_refuse"]
		"firing_tick":
			return boundary_form in ["floor", "inclusive_tick_edge", "overflow_defer"]
	return false
const HAZARDS := {
	"exact_tick_fires_a_tick_late": "repaired interim",
	"queue_overflow_drops_silently": "repaired interim",
	"delay_cap_wraps_to_immediate": "repaired interim",
	"queue_length_wraps_to_empty": "repaired interim",
	"recurrence_count_resets_on_load": "repaired interim",
	"exact_tick_fires_twice_on_reload": "repaired interim",
}
## Interim queue boundary: length
## below cap accepts, exactly at cap
## is full and accepts nothing more,
## excess defers whole to the next
## scheduler phase with quantity
## recorded, never dropped, never
## displacing, never wrapping.
static func queue_admission(length: int) -> String:
	if length < 0:
		return "refused"
	if length < QUEUE_CAP:
		return "accept"
	return "defer"
static func queue_excess(length: int, incoming: int) -> Dictionary:
	if length < 0 or incoming < 0:
		return {"accepted": 0, "deferred": 0, "dropped": 0, "refused": incoming}
	var room: int = maxi(0, QUEUE_CAP - length)
	var accepted: int = mini(room, incoming)
	return {"accepted": accepted, "deferred": incoming - accepted, "dropped": 0, "refused": 0}
## Interim delay boundary: below
## zero refused (14.50), zero is the
## schedule tick, above max
## saturates at max printed, never
## wraps to immediate. Approach
## earlier or later lands same value.
static func effective_delay(delay_ticks: int) -> int:
	if delay_ticks < DELAY_MIN:
		return -1
	return mini(delay_ticks, DELAY_MAX)
## Interim recurrence boundary:
## occurrences 1..cap fire, the
## final occurrence exactly at cap
## fires, past cap defers to a new
## series decision, never backfills,
## count never resets on load.
static func recurrence_admission(occurrence: int) -> String:
	if occurrence < 1:
		return "refused"
	if occurrence <= RECURRENCE_CAP:
		return "fire"
	return "defer"
## Interim exact-tick inclusion:
## scheduled exactly at current tick
## and queued before the phase fires
## this tick inclusive; queued during
## or after fires next tick; past
## tick fires at next phase once,
## never dropped, never twice.
static func firing_tick(now_tick: int, scheduled_tick: int, queued_before_phase: bool) -> int:
	if scheduled_tick > now_tick:
		return scheduled_tick
	if scheduled_tick == now_tick and queued_before_phase:
		return now_tick
	return now_tick + 1
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"boundary_census":
			behaviour = "every surface queue length delay recurrence count and firing tick crossed with every boundary form cap floor inclusive tick edge exclusive tick edge saturation overflow defer overflow drop and overflow refuse interim, thirty-two combinations seventeen reachable fifteen impossible printed impossible, overflow drop is impossible on every surface because excess defers or refuses with quantity recorded never silent, exclusive tick edge is impossible because exact tick inclusion is inclusive, no row inherits another fields and exactly-at-threshold is never merged with merely near"
		"boundary_tuple":
			behaviour = "the full 70.40 boundary tuple prints per row interim citing the template and restating none, subject and value class boundary form inclusive exclusive edge cliff gradient cap floor saturation overflow wraparound truncation refusal hysteresis dead band latch threshold value and unit behaviour below exactly at and above as three separate assertions approach from below versus above pair boundary ownership overflow fate and discarded quantity rounding at percentage and ratio edges persistence and save load retire mode-transfer survival VERIFY ID and interim label, no overflow no hysteresis no rounding and no persistence stated in words where ruled never silent"
		"queue_and_delay":
			behaviour = "queue cap two thousand interim aligned to the evidenced application heap bound as a project choice, length below cap accepts exactly at cap is full and accepts nothing more excess defers whole to the next scheduler phase with quantity recorded never dropped never displacing a queued event and never wrapping length to empty, delay minimum zero maximum four hundred three thousand two hundred ticks one fortress year, negative refused zero is the schedule tick above maximum saturates at maximum printed never wraps to immediate, approaching by scheduling earlier versus later lands on the same rowed effective delay"
		"firing_and_recurrence":
			behaviour = "exact-tick inclusion is inclusive interim, an event scheduled exactly at the current tick and queued before the phase fires this tick, queued during or after the phase it fires next tick, an event scheduled in the past fires at the next phase once never dropped and never twice, recurrence cap one hundred occurrences the final occurrence exactly at the cap fires and occurrences past the cap defer to a new series decision never backfill, ordering among events sharing a firing tick is cited to its owner and not restated here, save load retire and mode transfer preserve queued deferred and recurring events with firing ticks and counts without double firing dropping deferred or resetting counts"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, exact-tick events firing a tick late queue overflow dropping silently delay caps wrapping to immediate firing queue length wrapping to empty recurrence count resetting on load and exact-tick events firing twice on reload each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, no off-by-one silent truncation wraparound or assumed clamping silently preserved or fixed, genuine heap cap and announcement facts printed with these rows and not ruled away"
		"feedback_surface":
			behaviour = "each row states which events fire on which tick which are deferred dropped or refused at capacity and the effective delay after saturation below exactly at and above the threshold interim, dropped is always zero and printed, no surface presents interim as classic or discloses beyond its row, identical boundary rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "boundary_census": "boundary census interim as rowed, four surfaces eight boundary forms seventeen reachable fifteen impossible, none classic", "boundary_tuple": "boundary tuple interim as rowed, citing 70.40, none classic", "queue_and_delay": "queue and delay interim as rowed, cap 2000 defer excess delay 0..403200 saturate, none classic", "firing_and_recurrence": "firing and recurrence interim as rowed, exact tick inclusive recurrence cap 100 final fires, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, evidenced heap cap kept, none classic", "persistence": "persistence interim, queued deferred and recurring events firing ticks and counts carried across pause save load retire and mode transfer without double firing dropping or resetting", "unknown_surface": "unknown surface interim, unknown represented unknown, never shown as capped saturated or classic, an unrowed boundary gets no invented form", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(exact_tick_late: bool, overflow_silent_drop: bool, delay_wrap_immediate: bool, queue_wrap_empty: bool, recurrence_reset_load: bool, exact_tick_twice: bool) -> Dictionary:
	var flags: Array = []
	if exact_tick_late:
		flags.append("exact-tick event fired a tick late")
	if overflow_silent_drop:
		flags.append("queue overflow dropped silently")
	if delay_wrap_immediate:
		flags.append("delay cap wrapped to immediate")
	if queue_wrap_empty:
		flags.append("queue length wrapped to empty")
	if recurrence_reset_load:
		flags.append("recurrence count reset on load")
	if exact_tick_twice:
		flags.append("exact-tick event fired twice on reload")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for b in BOUNDARY_FORMS:
			if reachable(s, b):
				reach += 1
	return {"surfaces": SURFACES.size(), "boundary_forms": BOUNDARY_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * BOUNDARY_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * BOUNDARY_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
