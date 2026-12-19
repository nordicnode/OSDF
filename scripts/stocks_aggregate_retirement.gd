extends RefCounted
## Prompt 19.27 sole owner: stocks aggregate retirement --
## consumption, transformation and stack merge/split cleanup.
## Cites 19.19 aggregate identity, 19.16 live counts (count is
## live at bookkeeper precision, so the single count-adjustment
## owner is the live recount; an exiting item adjusts nothing
## itself and no periodic recount double-adjusts), 14.34 generic
## degradation terminals, 18.12 job/claim release order, 20.21
## tombstones and ID non-reuse. Restates none of them.
## Classic surface pinned by 19.7/19.11 genuine captures: grouped
## mode is 91 category white/red counts only, Tab single is item
## rows; no retirement-cause marker exists on either surface, so
## consumed-vs-transformed is NOT distinguishable on screen --
## labelled interim ruling, never an invented marker a veteran
## would spot. All transition cells are interim, candidate,
## project-chosen, non-classic behind
## VERIFY-32.13-stocks-retirement; consumers report PARTIAL.
const REGISTER_IDS := ["VERIFY-32.13-stocks-retirement"]
const OPEN_IDS := REGISTER_IDS
const STATES := ["single_named", "homogeneous_stack",
	"mixed_category_row", "designated_subset"]
const EXITS := ["consumed", "transformed", "destroyed",
	"rotted_terminal", "merged", "split", "scope_removed"]
const DESIGNATIONS := ["forbid", "dump", "melt", "trade"]
const CLEANUP_CLASSES := ["jobs", "claims", "lists_rows",
	"relationships", "inventories_containers", "schedules"]
# cleanup class -> [owner, release order relative to terminal]
const CLEANUP := {
	"jobs": ["job_system_18.12", "released_before_terminal"],
	"claims": ["claim_system_18.12", "released_before_terminal"],
	"lists_rows": ["stocks_live_recount_19.16",
		"row_recomputed_at_terminal"],
	"relationships": ["identity_tombstone_20.21",
		"link_tombstoned_at_terminal_never_transferred"],
	"inventories_containers": ["container_membership",
		"membership_removed_at_terminal_container_kept"],
	"schedules": ["schedule_owner",
		"recurring_reference_dropped_at_terminal_never_retargeted"],
}
const COUNT_OWNER := "stocks_live_recount_19.16_only"

static func fate(state: String, exit_: String,
		partial: bool) -> String:
	if not STATES.has(state) or not EXITS.has(exit_):
		return ""
	if partial and state == "single_named":
		return "not_applicable_single_item_has_no_partial_exit"
	if partial:
		match exit_:
			"merged":
				return "reduced_in_place_merged_portion_retired"
			"split":
				return "reduced_in_place_split_portion_fresh_aggregate"
			"scope_removed":
				return "reduced_in_place_portion_suspended_out_of_scope"
			_:
				return "reduced_in_place_exited_portion_retired"
	match exit_:
		"merged":
			return "converted_to_successor_aggregate_survivor_id"
		"split":
			return "retained_original_plus_fresh_aggregate"
		"scope_removed":
			return "retained_suspended_out_of_scope_same_identity"
		"transformed":
			return "retired_outright_output_is_fresh_aggregate"
		_:
			return "retired_outright_tombstone_20.21"

static func designation_fate(designation: String, exit_: String,
		partial: bool) -> String:
	if not DESIGNATIONS.has(designation) or not EXITS.has(exit_):
		return ""
	if partial:
		# Surviving portion keeps it; exited portion's share dies
		# or, on merge, joins the successor. Never slot-follows.
		return "stays_on_surviving_portion_only" \
			if exit_ != "merged" else \
			"surviving_portion_keeps_merged_portion_joins_successor"
	match exit_:
		"merged":
			return "transfers_to_named_successor_by_identity_union"
		"split":
			return "stays_on_original_portion_product_inherits_none"
		"scope_removed":
			return "suspended_on_item_restored_on_same_identity_reentry"
		"transformed":
			return "dies_at_transformation_never_reaches_output"
		_:
			return "dies_with_aggregate"

static func rows() -> Array:
	var out: Array = []
	for state in STATES:
		for exit_ in EXITS:
			for partial in [false, true]:
				var des: Dictionary = {}
				for d in DESIGNATIONS:
					des[d] = designation_fate(d, exit_, partial)
				out.append({
					"state": state, "exit": exit_,
					"partial": partial,
					"fate": fate(state, exit_, partial),
					"cleanup": CLEANUP.duplicate(true),
					"count_owner": COUNT_OWNER,
					"designations": des,
					"id_reuse": "never_20.21",
					"resurrection":
						"same_identity_only_after_scope_removed" \
						if exit_ == "scope_removed" else
						"never_fresh_aggregate_no_inherited_designations",
					"identity_guard":
						"surfaces_check_stable_id_never_slot_failed_check_refused_no_retarget",
					"observable":
						"category_count_reduces_or_row_disappears_cause_not_distinguishable_interim_selection_cleared_zoom_refused",
				})
	return out

# Mechanical transition. agg: {id, qty, designations:[...]}.
# qty_exited >= qty is whole exit. Returns surviving aggregate
# ({} if retired), successor designations for merge, tombstone.
static func apply_exit(agg: Dictionary, exit_: String,
		qty_exited: int) -> Dictionary:
	if not EXITS.has(exit_) or qty_exited <= 0 \
			or int(agg.get("qty", 0)) <= 0:
		return {"ok": false, "reason": "unknown_exit_or_qty"}
	var qty := int(agg["qty"])
	var whole := qty_exited >= qty
	var des: Array = agg.get("designations", []).duplicate()
	var result := {"ok": true, "whole": whole,
		"count_owner": COUNT_OWNER,
		"count_delta": -mini(qty_exited, qty),
		"cause_visible": false,
		"selection": "cleared" if whole else "kept_on_survivor",
		"zoom": "refused_no_retarget" if whole else "survivor_id"}
	if whole:
		result["survivor"] = {}
		result["tombstoned_id"] = int(agg.get("id", 0))
		match exit_:
			"merged":
				result["successor_designations"] = des
				result["designations_died"] = []
			"scope_removed":
				result["suspended_designations"] = des
				result["designations_died"] = []
				result["tombstoned_id"] = 0
			"split":
				result["survivor"] = {"id": int(agg.get("id", 0)),
					"qty": qty, "designations": des}
				result["product_designations"] = []
				result["tombstoned_id"] = 0
			_:
				result["designations_died"] = des
	else:
		result["survivor"] = {"id": int(agg.get("id", 0)),
			"qty": qty - qty_exited, "designations": des}
		result["tombstoned_id"] = 0
		result["successor_designations"] = des \
			if exit_ == "merged" else []
		result["product_designations"] = [] \
			if exit_ == "split" else []
	return result

# Stale reference guard: identity, never slot. A later aggregate
# reusing the slot with a different id never resolves.
static func resolve(cited_id: int, aggregates: Array) -> Dictionary:
	for a in aggregates:
		if int(a.get("id", 0)) == cited_id and cited_id != 0:
			return {"ok": true, "aggregate": a}
	return {"ok": false, "reason": "dangling_refused_no_successor"}

static func validate() -> Array:
	var errs: Array = []
	var rs := rows()
	if rs.size() != 56:
		errs.append("rows_%d" % rs.size())
	for r in rs:
		if str(r["fate"]) == "":
			errs.append("blank_fate")
		for c in CLEANUP_CLASSES:
			if not r["cleanup"].has(c):
				errs.append("cleanup_" + c)
		for d in DESIGNATIONS:
			if str(r["designations"][d]) == "":
				errs.append("designation_" + d)
		if str(r["count_owner"]) != COUNT_OWNER:
			errs.append("count_owner")
	return errs
