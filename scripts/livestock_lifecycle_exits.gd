extends RefCounted
## Prompt 19.26 sole owner: livestock lifecycle exits --
## pending-order cancellation, maturation, offspring cleanup.
## 19.3 animals screen, 19.10 chrome, 18.12 job claim-release
## order, 20.21 tombstones: cited, never restated.
## No genuine 0.47.05 evidence pins these exits yet; every
## row candidate interim project-chosen non-classic behind
## VERIFY-32.12-livestock-exits; consumers PARTIAL naming it.
## No maturation age/threshold/probability baked in.
const REGISTER_IDS := ["VERIFY-32.12-livestock-exits"]
const OPEN_IDS := REGISTER_IDS
const ORDERS := ["slaughter", "geld", "train", "assign"]
const TRANSITIONS := ["death", "maturation", "birth",
	"adoption", "theft_departure", "handler_death"]
const CLEANUP_CLASSES := ["pasture", "ownership_pet",
	"pregnancy_offspring", "milk_wool_schedule",
	"handler_job_claims", "animals_list"]
# fate: proceed|cancel|retarget. evaluator/order vs job
# creation 18.12 cited. Interim rulings, sensible classic-
# shaped: death/theft cancel all; maturation keeps marks
# (juvenile marked stays marked as adult); birth keeps
# mother's orders, offspring inherit none; adoption cancels
# slaughter/geld, keeps train/assign as pet orders; handler
# death re-offers job, order proceeds (retarget handler).
const FATES := {
	"death": "cancel", "maturation": "proceed",
	"birth": "proceed", "adoption": "cancel",
	"theft_departure": "cancel", "handler_death": "retarget",
}
const FATE_EXCEPTIONS := {
	"train|adoption": "proceed", "assign|adoption": "proceed",
	"slaughter|birth": "proceed",
}
const EVALUATOR := "lifecycle_transition_before_job_creation_18.12_cited"
const OFFSPRING := {
	"unborn_of_slaughtered_or_departed": "dies_with_mother_no_reference",
	"newborn_parent_then_slaughtered": "orphan_listed_no_inherited_orders",
	"juvenile_maturing_under_marks": "marks_proceed_no_inheritance",
	"reference_owner": "19.26_row_never_orphaned_pointer",
}
const IDENTITY := {"dead_or_departed": "tombstoned_20.21_cited",
	"orders_transfer_to_newborn_or_reused_slot": false,
	"adopted_pet_former_orders": "per_row_slaughter_geld_cancel_train_assign_proceed"}
const HAZARDS := {
	"order_after_maturation_pregnancy_adoption": "repaired_cancel_per_row",
	"offspring_orphaned_by_slaughter": "repaired_reference_owner_named",
	"schedules_firing_for_departed": "repaired_schedule_cancelled",
	"label": "candidate_interim_project_chosen_non_classic"}
const SURFACE := {"cancelled": "mark_removed_list_updated_19.3_cited",
	"proceeded": "mark_retained",
	"retargeted": "mark_retained_handler_reoffered",
	"exited_animal_shows": "no_mark_schedule_or_assignment",
	"announcement": "none_invented_absence_prints_as_absence"}

static func fate(order: String, transition: String) -> String:
	if not ORDERS.has(order) or not TRANSITIONS.has(transition):
		return ""
	return str(FATE_EXCEPTIONS.get(order + "|" + transition,
		FATES[transition]))

static func rows() -> Array:
	var out: Array = []
	for o in ORDERS:
		for t in TRANSITIONS:
			out.append({"order": o, "transition": t,
				"before": "pending_" + o,
				"trigger": t, "fate": fate(o, t),
				"evaluator": EVALUATOR,
				"cleanup": cleanup(o, t),
				"offspring": OFFSPRING,
				"identity": IDENTITY, "surface": SURFACE,
				"label": "candidate_interim_non_classic"})
	return out

static func cleanup(order: String, transition: String) -> Dictionary:
	var f := fate(order, transition)
	var gone := transition in ["death", "theft_departure"]
	return {
		"pasture": "released" if gone else "retained",
		"ownership_pet": "cleared" if gone else
			("pet_relationship_created" if transition == "adoption" else "retained"),
		"pregnancy_offspring": "unborn_dies_no_reference" if gone else
			("offspring_listed_no_inherited_orders" if transition == "birth" else "retained"),
		"milk_wool_schedule": "cancelled" if gone or f == "cancel" and transition == "adoption" else "retained",
		"handler_job_claims": "released_18.12_order_cited" if f == "cancel" or gone else
			("reoffered_new_handler" if transition == "handler_death" else "retained"),
		"animals_list": "removed" if gone else "retained_mark_" + ("removed" if f == "cancel" else "kept"),
		"release_order": "order_fate_then_claims_18.12_then_references"}

# Apply to a fixture animal dict; returns cleaned copy.
static func apply_transition(animal: Dictionary, transition: String) -> Dictionary:
	var a := animal.duplicate(true)
	var kept: Array = []
	for o in a.get("orders", []):
		if fate(str(o), transition) != "cancel":
			kept.append(o)
	a["orders"] = kept
	if transition in ["death", "theft_departure"]:
		a["pasture"] = ""; a["owner"] = ""; a["schedules"] = []
		a["listed"] = false; a["tombstoned"] = true
		a["offspring_refs"] = []
	elif transition == "adoption":
		a["pet"] = true
		if not kept.has("slaughter"):
			a["schedules"] = a.get("schedules", [])
	elif transition == "birth":
		a["offspring"] = a.get("offspring", []) + [{"orders": [], "listed": true}]
	a["last_fates"] = {}
	for o in animal.get("orders", []):
		a["last_fates"][o] = fate(str(o), transition)
	return a

static func validate() -> Array:
	var errs: Array = []
	if rows().size() != 24: errs.append("row_count")
	for r in rows():
		if r["fate"] == "": errs.append("fate_" + r["order"])
		for c in CLEANUP_CLASSES:
			if not r["cleanup"].has(c): errs.append("cleanup_" + c)
	if IDENTITY["orders_transfer_to_newborn_or_reused_slot"]:
		errs.append("transfer")
	return errs
