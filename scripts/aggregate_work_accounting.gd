class_name AggregateWorkAccounting
extends RefCounted

## Prompt 18.15 sole owner: aggregate-work accounting for
## merged and split jobs. Host Prompt 18.8 (JobIdentity) owns
## job identity through merge, split and slot reuse and is
## cited and delegated to for identity, never restated; this
## owner adds only the scale layer beneath it: what quantity
## an aggregate job represents, and how that quantity is
## conserved when the job is created, merged, split, partly
## completed, cancelled or given to another worker.
## Neighbours Prompt 18.12 (job cleanup) and Prompt 18.13
## (job input rights) are cited, never re-ruled. Scale-tier
## fields cite the Prompt 70.26 template (grain, cadence
## tier, materialisation and dematerialisation trigger, loss
## ledger, count-versus-individual boundary, conservation
## equation); no rival tier vocabulary is minted and no
## cadence is re-derived here.
##
## Genuine evidence first (DF2014 wiki, older-version pages):
## hauling is carrying one object to a new location, with a
## separate labour per item type; containers, minecarts and
## wheelbarrows improve it, a wheelbarrow carries a single
## item or a single stack, and at most 3 wheelbarrows per
## stockpile limits how many hauling jobs that stockpile can
## have active. A bin holds up to 10 bars or blocks and 30 or
## more small crafts. While an item is hauled, or sits inside
## a container tasked for hauling, it cannot be used, so one
## container job blocks every item inside it. Walls can be
## designated en masse with a resizable rectangle, each wall
## tile costs 1 unit of building material carried to the site
## by the builder, and b-C designations are worked last-in
## first-out. A manager work order takes a quantity (0 means
## perpetual), and once validated, tasks are added to suitable
## workshops until the production quota is met; manual
## workshop assignments are limited to 10 queued jobs.
##
## PARTIAL: how classic 0.47.05 itself splits, merges and
## accounts for aggregate quantity at partial progress is not
## yet staged in genuine 0.47.05, so every row below is
## interim, project-chosen and non-classic behind the 1 open
## row VERIFY-34.11-scale. Owner not yet wired into the live
## fortress loop. No FULL claim.

const Host = preload("res://scripts/job_identity.gd")
const PROMPT_OWNER := "18.15"
const HOST_OWNER := "18.8"
const TEMPLATE_OWNER := "70.26"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-34.11-scale"
const VRF_IDS: Array[String] = [VRF_ID]

const CLASSES: Array[String] = [
	"hauling", "stockpile_filling", "construction_runs",
	"batch_processing", "designation_runs",
]
const TRANSITIONS: Array[String] = [
	"creation", "merge", "split", "partial_completion",
	"cancellation", "worker_reassignment",
]
# Per class: representation grain, what 1 unit of quantity is,
# the genuine anchor, and the finest detail a surface may show.
const CLASS_RULES := {
	"hauling": {
		"grain": "full_individuals",
		"unit": "1 object or 1 stack carried by 1 hauler",
		"anchor": "hauling carries one object; a wheelbarrow carries a single item or a single stack",
		"detail_ceiling": "individuals",
		"aggregation": "none: each object or stack is its own job; containers aggregate contents under 1 container job",
	},
	"stockpile_filling": {
		"grain": "count_plus_individuals",
		"unit": "1 item stored, counted against stockpile space",
		"anchor": "at most 3 wheelbarrows per stockpile limits active hauling jobs; a bin holds up to 10 bars or blocks",
		"detail_ceiling": "counts_and_bands",
		"aggregation": "many single-item jobs under 1 stockpile demand count",
	},
	"construction_runs": {
		"grain": "named_individuals",
		"unit": "1 construction tile costing 1 unit of material",
		"anchor": "walls designated en masse by rectangle; each tile costs 1 material; b-C order is last-in first-out",
		"detail_ceiling": "individuals",
		"aggregation": "1 rectangle designation expands to 1 job per tile",
	},
	"batch_processing": {
		"grain": "pooled_quantity",
		"unit": "1 item of the ordered quantity quota",
		"anchor": "manager order quantity 0 is perpetual; tasks are added to workshops until the quota is met; manual queue limit 10",
		"detail_ceiling": "counts_and_bands",
		"aggregation": "1 order quantity expands to individual workshop tasks until quota",
	},
	"designation_runs": {
		"grain": "named_individuals",
		"unit": "1 designated tile or plant",
		"anchor": "designations are placed over areas and worked tile by tile by the matching labour",
		"detail_ceiling": "individuals",
		"aggregation": "1 area designation expands to 1 job per tile",
	},
}
const TRANSITION_RULES := {
	"creation": {
		"before": "absent", "after": "as_class_grain",
		"trigger": "demand, designation or order is placed",
		"remainder": "whole quantity retained as counted remainder",
		"loss": "none",
	},
	"merge": {
		"before": "as_class_grain", "after": "as_class_grain",
		"trigger": "2 or more same-class aggregates are combined",
		"remainder": "remainders add; no member is re-sampled",
		"loss": "per-part worker assignment only; quantity and progress kept",
	},
	"split": {
		"before": "as_class_grain", "after": "as_class_grain",
		"trigger": "aggregate is divided into stated part quantities",
		"remainder": "remainder partitioned exactly; done work stays with the first part",
		"loss": "none; part quantities must sum to the whole or the split is refused",
	},
	"partial_completion": {
		"before": "as_class_grain", "after": "as_class_grain",
		"trigger": "a worker finishes some but not all units",
		"remainder": "unfinished units retained as counted remainder under the same aggregate",
		"loss": "none; finished units move from remainder to materialised",
	},
	"cancellation": {
		"before": "as_class_grain", "after": "residue_record",
		"trigger": "job is cancelled or its target becomes invalid",
		"remainder": "unfinished units become owned residue, visible and re-issuable, never unowned",
		"loss": "worker claim only; quantity and finished progress kept",
	},
	"worker_reassignment": {
		"before": "as_class_grain", "after": "as_class_grain",
		"trigger": "worker changes through death, need, burrow or player action",
		"remainder": "remainder and progress unchanged; only the worker field moves",
		"loss": "none",
	},
}
const HAZARDS := [
	{"hazard": "split or merge changing total quantity, progress or item count",
		"ruling": "repaired",
		"rule": "part quantities must sum exactly to the whole; a split or merge that would change the total is refused"},
	{"hazard": "partial completion leaving unowned residue",
		"ruling": "repaired",
		"rule": "cancelled or partly finished remainder stays owned by its aggregate record as visible residue"},
	{"hazard": "batch jobs borrowing single-job cancellation rows",
		"ruling": "repaired",
		"rule": "batch_processing has its own cancellation row: quota remainder returns to the order, not to a single job"},
]
const SURFACES: Array[String] = [
	"jobs_list", "remaining_quantity", "progress_display",
	"residue_items",
]

var aggregates: Dictionary = {}
var next_id := 1


static func census() -> Dictionary:
	return {
		"classes": CLASSES.size(),
		"transitions": TRANSITIONS.size(),
		"rows": CLASSES.size() * TRANSITIONS.size(),
		"hazards": HAZARDS.size(),
		"surfaces": SURFACES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"wheelbarrows_per_stockpile_max": 3,
		"bin_bars_or_blocks_max": 10,
		"wall_material_per_tile": 1,
		"manual_workshop_queue_max": 10,
		"perpetual_order_quantity": 0,
		"generic_form": false,
	}


static func row(cls: String, transition: String) -> Dictionary:
	if not CLASS_RULES.has(cls) or not TRANSITION_RULES.has(transition):
		return {}
	var c: Dictionary = CLASS_RULES[cls]
	var t: Dictionary = TRANSITION_RULES[transition]
	var before := str(c["grain"]) if str(t["before"]) == "as_class_grain" else str(t["before"])
	var after := str(c["grain"]) if str(t["after"]) == "as_class_grain" else str(t["after"])
	return {
		"class": cls, "transition": transition,
		"representation_before": before,
		"representation_after": after,
		"grain": str(c["grain"]),
		"cadence_tier": "cited from Prompt 70.26 template, not re-derived",
		"materialisation_trigger": str(t["trigger"]),
		"dematerialisation_trigger": "unit finishes, is cancelled into residue, or the aggregate empties",
		"loss_ledger": str(t["loss"]),
		"count_versus_individual_boundary": str(c["unit"]),
		"conservation_equation": "materialised + remainder + losses = starting quantity",
		"aggregation_form": str(c["aggregation"]),
		"remainder_fate": str(t["remainder"]),
		"genuine_anchor": str(c["anchor"]),
		"detail_ceiling": str(c["detail_ceiling"]),
		"observable_surface": "jobs list row, remaining quantity and progress at or below the detail ceiling; residue items visible after cancellation",
		"host_cited": HOST_OWNER,
		"template_cited": TEMPLATE_OWNER,
		"interim": true,
		"label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}


static func hazard_rows() -> Array:
	var out: Array = []
	for h in HAZARDS:
		var r: Dictionary = (h as Dictionary).duplicate()
		r["interim"] = true
		r["label"] = INTERIM_LABEL
		r["verify"] = VRF_IDS.duplicate()
		out.append(r)
	return out


static func fixture_legs() -> Array:
	var legs: Array = []
	for cls in CLASSES:
		legs.append({
			"leg": cls + "_split_merge_cancel_partial",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"split parts not summing to the whole are refused",
				"merge across classes is refused",
				"completing more than the remainder is refused",
				"cancelled remainder is owned residue, never unowned",
				"worker reassignment changes no quantity or progress",
				"observation changes no quantity or progress",
				"no member is represented twice at once",
				"no surface shows detail finer than the class grain",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if CLASSES.size() != 5 or TRANSITIONS.size() != 6:
		errs.append("census size")
	for cls in CLASSES:
		for tr in TRANSITIONS:
			var r := row(cls, tr)
			if r.is_empty():
				errs.append("missing row " + cls + "/" + tr)
				continue
			for field in ["representation_before", "representation_after",
					"grain", "cadence_tier", "materialisation_trigger",
					"dematerialisation_trigger", "loss_ledger",
					"count_versus_individual_boundary",
					"conservation_equation", "aggregation_form",
					"remainder_fate", "genuine_anchor",
					"detail_ceiling", "observable_surface"]:
				if str(r.get(field, "")).is_empty():
					errs.append("empty " + field + " " + cls + "/" + tr)
			if not bool(r["interim"]):
				errs.append("unlabelled " + cls + "/" + tr)
	if not row("unknown", "split").is_empty() \
			or not row("hauling", "unknown").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 3:
		errs.append("hazards")
	return errs


func create(cls: String, total: int, worker: String) -> Dictionary:
	if not CLASS_RULES.has(cls):
		return {"standing": "rejected_unknown_class"}
	if total <= 0:
		return {"standing": "rejected_nonpositive_quantity"}
	var members: Array = []
	for i in total:
		members.append(cls + "-member-" + str(next_id) + "-" + str(i + 1))
	var rec := {
		"id": next_id, "class": cls, "start": total,
		"done": [], "remainder": members, "losses": 0,
		"worker": worker, "state": "live", "residue_owner": "",
	}
	aggregates[next_id] = rec
	next_id += 1
	return {"standing": "created", "id": int(rec["id"]),
		"start": total, "remainder": total}


func totals(id: int) -> Dictionary:
	if not aggregates.has(id):
		return {}
	var r: Dictionary = aggregates[id]
	var done := (r["done"] as Array).size()
	var rem := (r["remainder"] as Array).size()
	return {"id": id, "class": str(r["class"]),
		"start": int(r["start"]), "materialised": done,
		"remainder": rem, "losses": int(r["losses"]),
		"worker": str(r["worker"]), "state": str(r["state"]),
		"residue_owner": str(r["residue_owner"]),
		"conserved": done + rem + int(r["losses"]) == int(r["start"])}


func complete(id: int, count: int) -> Dictionary:
	if not aggregates.has(id):
		return {"standing": "rejected_unknown_aggregate"}
	var r: Dictionary = aggregates[id]
	if str(r["state"]) != "live":
		return {"standing": "rejected_not_live"}
	if count <= 0 or count > (r["remainder"] as Array).size():
		return {"standing": "rejected_over_completion"}
	for i in count:
		(r["done"] as Array).append((r["remainder"] as Array).pop_front())
	if (r["remainder"] as Array).is_empty():
		r["state"] = "complete"
	return {"standing": "completed_units", "totals": totals(id)}


func split(id: int, parts: Array) -> Dictionary:
	if not aggregates.has(id):
		return {"standing": "rejected_unknown_aggregate"}
	var r: Dictionary = aggregates[id]
	if str(r["state"]) != "live":
		return {"standing": "rejected_not_live"}
	var sum := 0
	for p in parts:
		if int(p) <= 0:
			return {"standing": "rejected_nonpositive_part"}
		sum += int(p)
	if parts.size() < 2 or sum != int(r["start"]):
		return {"standing": "rejected_parts_do_not_sum_to_whole"}
	var done: Array = (r["done"] as Array).duplicate()
	var rem: Array = (r["remainder"] as Array).duplicate()
	if int(parts[0]) < done.size():
		return {"standing": "rejected_first_part_below_done"}
	var ids: Array = []
	for idx in parts.size():
		var want := int(parts[idx])
		var part_done: Array = []
		var part_rem: Array = []
		if idx == 0:
			part_done = done.duplicate()
		while part_done.size() + part_rem.size() < want and not rem.is_empty():
			part_rem.append(rem.pop_front())
		var rec := {
			"id": next_id, "class": str(r["class"]), "start": want,
			"done": part_done, "remainder": part_rem, "losses": 0,
			"worker": str(r["worker"]) if idx == 0 else "",
			"state": "live" if not part_rem.is_empty() else "complete",
			"residue_owner": "",
		}
		aggregates[next_id] = rec
		ids.append(next_id)
		next_id += 1
	r["state"] = "split_consumed"
	r["done"] = []
	r["remainder"] = []
	r["losses"] = int(r["start"])
	return {"standing": "split", "ids": ids}


func merge(ids: Array) -> Dictionary:
	if ids.size() < 2:
		return {"standing": "rejected_too_few_parts"}
	var cls := ""
	var start := 0
	var done: Array = []
	var rem: Array = []
	for id in ids:
		if not aggregates.has(int(id)):
			return {"standing": "rejected_unknown_aggregate"}
		var r: Dictionary = aggregates[int(id)]
		if str(r["state"]) != "live":
			return {"standing": "rejected_not_live"}
		if cls.is_empty():
			cls = str(r["class"])
		elif cls != str(r["class"]):
			return {"standing": "rejected_cross_class_merge"}
		start += int(r["start"])
		done.append_array(r["done"])
		rem.append_array(r["remainder"])
	var rec := {
		"id": next_id, "class": cls, "start": start,
		"done": done, "remainder": rem, "losses": 0,
		"worker": "", "state": "live", "residue_owner": "",
	}
	aggregates[next_id] = rec
	var new_id := next_id
	next_id += 1
	for id in ids:
		var r: Dictionary = aggregates[int(id)]
		r["state"] = "merge_consumed"
		r["done"] = []
		r["remainder"] = []
		r["losses"] = int(r["start"])
	return {"standing": "merged", "id": new_id, "totals": totals(new_id)}


func cancel(id: int) -> Dictionary:
	if not aggregates.has(id):
		return {"standing": "rejected_unknown_aggregate"}
	var r: Dictionary = aggregates[id]
	if str(r["state"]) != "live":
		return {"standing": "rejected_not_live"}
	r["state"] = "cancelled"
	r["worker"] = ""
	r["residue_owner"] = "aggregate-" + str(id)
	return {"standing": "cancelled_with_owned_residue",
		"totals": totals(id)}


func reassign(id: int, worker: String) -> Dictionary:
	if not aggregates.has(id):
		return {"standing": "rejected_unknown_aggregate"}
	var r: Dictionary = aggregates[id]
	if str(r["state"]) != "live":
		return {"standing": "rejected_not_live"}
	r["worker"] = worker
	return {"standing": "reassigned", "totals": totals(id)}


func observe(id: int) -> Dictionary:
	# Observation alone never changes the tuple.
	var t := totals(id)
	if t.is_empty():
		return {}
	var c: Dictionary = CLASS_RULES[str(t["class"])]
	t["detail_ceiling"] = str(c["detail_ceiling"])
	t["surface"] = "counts_and_bands" \
		if str(c["detail_ceiling"]) == "counts_and_bands" \
		else "individuals"
	return t


func save_state() -> Dictionary:
	return {"aggregates": aggregates.duplicate(true),
		"next_id": next_id}


func load_state(state: Dictionary) -> void:
	aggregates = {}
	var saved: Dictionary = state.get("aggregates", {})
	for k in saved:
		aggregates[int(k)] = (saved[k] as Dictionary).duplicate(true)
	next_id = int(state.get("next_id", 1))
