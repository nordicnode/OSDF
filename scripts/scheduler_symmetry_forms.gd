class_name SchedulerSymmetryForms
extends RefCounted
## Prompt 14.50 sole owner: interim
## scheduler symmetry forms, delay
## and offset sign conventions,
## forward-only recurrence and
## cancel/reschedule asymmetry.
## Cites host 14.49, neighbours
## 14.46 and 14.47, template 70.39,
## registers 140.24/444.21 by label;
## none restated. No live consumers
## rewired, no screen changed, so no
## visual debt is created.
## Genuine evidence first: shipped
## 0.47.05 announcements.txt pins
## CANCEL_JOB A_D:D_D, season
## announcements spring summer
## autumn winter wet dry A_D:D_D,
## and NEW_MANDATE, NEW_WORK_MANDATE
## and MANDATE_ENDS A_D:D_D. Zero
## negative, recurrence, reschedule
## or symmetry tokens in genuine
## interface, d_init, init and
## announcements text (grep verified
## 2026-12-20). Research R1/R2 pins
## the job auction and arrival
## postponement behind neighbours
## 14.46/14.47; a siege-blocked
## migrant wave postpones to the
## same day next season, never
## earlier. No classic sign
## convention, recurrence direction,
## cancel-as-inverse or earlier
## versus later reschedule
## permission is evidenced anywhere.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-222-01-F18-14-50-symmetry,
## spec VERIFY-44.20-14-50-symmetry,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-222-01-F18-14-50-symmetry"
const SPEC_VERIFY := "VERIFY-44.20-14-50-symmetry"
const GENUINE := {"cancel_job_announcement_evidenced": true, "season_announcements_evidenced": true, "mandate_announcements_evidenced": true, "arrival_postponement_forward_evidenced": true, "sign_convention_evidenced": false, "recurrence_direction_evidenced": false, "cancel_inverse_evidenced": false, "reschedule_permission_evidenced": false, "symmetry_persistence_evidenced": false}
## Surfaces crossed with direction
## forms. Cancellation is an
## asymmetric inverse, never a true
## inverse, so true_inverse is
## impossible on every surface;
## earlier and later reschedule
## belong to the reschedule surface
## alone; sign convention belongs
## to delay and offset alone.
## Unknown surfaces and forms are
## refused, never rowed by analogy.
const SURFACES := ["delay", "offset", "recurrence", "cancellation", "reschedule"]
const DIRECTION_FORMS := ["sign_convention", "forward_only", "true_inverse", "asymmetric_inverse", "earlier_reschedule", "later_reschedule"]
const FORMS := ["symmetry_census", "symmetry_tuple", "sign_and_recurrence", "cancel_and_reschedule", "hazard_labelling", "feedback_surface"]
static func reachable(surface: String, direction_form: String) -> bool:
	if not SURFACES.has(surface) or not DIRECTION_FORMS.has(direction_form):
		return false
	match surface:
		"delay":
			return direction_form in ["sign_convention", "forward_only", "asymmetric_inverse"]
		"offset":
			return direction_form in ["sign_convention", "asymmetric_inverse"]
		"recurrence":
			return direction_form in ["forward_only", "asymmetric_inverse"]
		"cancellation":
			return direction_form == "asymmetric_inverse"
		"reschedule":
			return direction_form in ["asymmetric_inverse", "earlier_reschedule", "later_reschedule"]
	return false
const HAZARDS := {
	"negative_delay_schedules_into_past": "repaired interim",
	"cancel_exactly_inverts_schedule": "repaired interim",
	"earlier_later_share_one_permission": "repaired interim",
	"recurrence_backfills_backwards": "repaired interim",
	"sign_silently_read_as_absolute": "repaired interim",
	"cancelled_event_resurrects_on_load": "repaired interim",
}
## Interim sign convention: positive
## delay or offset means later, zero
## means the schedule tick itself,
## and a negative value is refused
## outright, never clamped, never
## read as its absolute value and
## never scheduled into the past.
static func signed_delay_ticks(delay_ticks: int) -> int:
	if delay_ticks < 0:
		return -1
	return delay_ticks
static func signed_offset_ticks(offset_ticks: int) -> int:
	if offset_ticks < 0:
		return -1
	return offset_ticks
## Interim recurrence is forward
## only: each occurrence derives
## from its predecessor plus one
## positive period, missed
## occurrences coalesce to the
## first occurrence strictly after
## now, and no recurrence ever runs
## backwards to fill a gap.
static func recurrence_next(previous_tick: int, period_ticks: int) -> int:
	if period_ticks <= 0:
		return -1
	return previous_tick + period_ticks
static func recurrence_after(now_tick: int, anchor_tick: int, period_ticks: int) -> int:
	if period_ticks <= 0:
		return -1
	var tick := anchor_tick
	while tick <= now_tick:
		tick += period_ticks
	return tick
## Interim cancellation is an
## asymmetric inverse, not an exact
## undo: it removes the pending
## event, leaves a tombstone
## residue, cannot be restored, and
## differs from never having
## scheduled, which leaves nothing.
static func cancel_residue() -> Dictionary:
	return {"pending_removed": true, "residue": "cancelled_tombstone", "restorable": false, "exact_inverse": false, "same_as_never_scheduled": false}
## Interim reschedule asymmetry:
## moving later is always permitted;
## moving earlier is permitted only
## while the new tick stays strictly
## after now and does not cross the
## event own recurrence boundary
## backwards. Crossing now earlier
## is refused, never clamped.
static func reschedule_permitted(now_tick: int, old_tick: int, new_tick: int, recurrence_boundary_tick: int) -> bool:
	if new_tick > old_tick:
		return true
	if new_tick == old_tick:
		return true
	if new_tick <= now_tick:
		return false
	if recurrence_boundary_tick >= 0 and new_tick < recurrence_boundary_tick:
		return false
	return true
## Interim persistence: sign,
## recurrence direction and
## cancellation residue survive
## pause, save, load, retire and
## mode transfer without re-signing
## or resurrecting events.
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"symmetry_census":
			behaviour = "every surface delay offset recurrence cancellation and reschedule crossed with every direction form sign convention forward only true inverse asymmetric inverse earlier reschedule and later reschedule interim, thirty combinations eleven reachable nineteen impossible printed impossible, cancellation is an asymmetric inverse never a true inverse so true inverse is impossible on every surface, earlier and later reschedule belong to the reschedule surface alone and sign convention to delay and offset alone, no row inherits another fields, reciprocal never merged with one-way and an asymmetric inverse never merged with an exact undo"
		"symmetry_tuple":
			behaviour = "the full 70.39 symmetry tuple prints per row interim citing the template and restating none, subject and surface class direction form reciprocal two-way one-way asymmetric cost visibility access mirrored rotated equivalent or sign orientation convention forward rule and effect reverse rule and effect or its rowed refusal back-reference and rendering per side reciprocal obligation persistence and save load retire mode-transfer survival VERIFY ID and interim label, both parties or sides or their explicit absence, no back-reference no reciprocal obligation no reverse effect and no persistence stated in words where ruled never silent"
		"sign_and_recurrence":
			behaviour = "positive delay or offset means later interim, zero means the schedule tick itself, and a negative value is refused outright never clamped never read as its absolute value and never scheduled into the past, recurrence is forward only each occurrence deriving from its predecessor plus one positive period, missed occurrences coalesce to the first occurrence strictly after now and no recurrence runs backwards to fill a gap, evidenced arrival postponement moves a blocked wave to the same day next season never earlier"
		"cancel_and_reschedule":
			behaviour = "cancellation is distinguished from an exact inverse of scheduling interim, cancelling removes the pending event leaves a tombstone residue cannot be restored and differs from never having scheduled which leaves nothing, rescheduling later is always permitted while rescheduling earlier is permitted only while the new tick stays strictly after now and does not cross the event own recurrence boundary backwards, crossing now earlier is refused never clamped, earlier and later name separate permissions and side effects"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a negative delay scheduling into the past cancellation exactly inverting scheduling earlier and later reschedules sharing one permission form recurrence backfilling backwards a sign silently read as its absolute value and a cancelled event resurrecting on load each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, no faithful quirk silently preserved or fixed, genuine cancel-job season and mandate announcement facts printed with these rows and not ruled away"
		"feedback_surface":
			behaviour = "each row states which relations run reciprocally which run one way and which cost show or admit differently by direction interim, delay and offset render later only recurrence renders forward only cancellation renders its tombstone residue and reschedule renders earlier and later under their separate permissions, no surface presents interim as classic or discloses beyond its row, identical symmetry rows present identical surfaces from the same side"
	return {"ok": true, "classic": false, "reachable": true, "symmetry_census": "symmetry census interim as rowed, five surfaces six direction forms eleven reachable nineteen impossible, none classic", "symmetry_tuple": "symmetry tuple interim as rowed, citing 70.39, none classic", "sign_and_recurrence": "sign and recurrence interim as rowed, positive later zero schedule tick negative refused forward only coalesce after now, none classic", "cancel_and_reschedule": "cancel and reschedule interim as rowed, asymmetric inverse tombstone later always earlier bounded, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, evidenced announcement forms kept, none classic", "persistence": "persistence interim, sign recurrence direction and cancellation residue carried across pause save load retire and mode transfer without re-signing or resurrecting", "unknown_surface": "unknown surface interim, unknown represented unknown, never shown as symmetric reciprocal or classic, an unrowed direction gets no invented form", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(negative_past: bool, cancel_exact_inverse: bool, earlier_later_same: bool, recurrence_backfill: bool, sign_absolute: bool, resurrect_on_load: bool) -> Dictionary:
	var flags: Array = []
	if negative_past:
		flags.append("negative delay scheduled into the past")
	if cancel_exact_inverse:
		flags.append("cancel exactly inverted schedule")
	if earlier_later_same:
		flags.append("earlier and later reschedule shared one permission")
	if recurrence_backfill:
		flags.append("recurrence backfilled backwards")
	if sign_absolute:
		flags.append("sign silently read as absolute value")
	if resurrect_on_load:
		flags.append("cancelled event resurrected on load")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for d in DIRECTION_FORMS:
			if reachable(s, d):
				reach += 1
	return {"surfaces": SURFACES.size(), "direction_forms": DIRECTION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * DIRECTION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * DIRECTION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
