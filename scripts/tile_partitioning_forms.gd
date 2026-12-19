extends RefCounted
## Prompt 2.44: tile partitioning forms. Sole owner of
## partitioned subject and partition set, boundary,
## segment assignment, remainder, merge and split for
## tiles. Host Prompt 2.43 cited, restated none.
## Template Prompt 70.67 cited, never redefined;
## registers 140.52/444.49 by label only; aggregation
## 71, allocation 70, boundary 45, topology 51,
## granularity 63, capacity 56, failure 47, absence
## 43, provenance 48 cited. All rows interim,
## project-chosen, non-classic, PARTIAL naming
## VERIFY-72-01-F16-2-44-partitioning. Genuine
## 0.47.05 init/interface checked 2026-12-19 names
## no partition, segment, remainder, merge, split,
## disjoint, overlapping or nested rule in
## announcements/d_init/init/interface/world_gen
## text, so no classic partitioning rule is claimed.

const VERIFY_ID := \
	"VERIFY-72-01-F16-2-44-partitioning"
const SURFACES := ["tile_grids", "z_level_slices",
	"map_block_divisions", "designation_areas",
	"terrain_segments"]
const TRANSITIONS := ["partition", "assign",
	"remainder", "merge", "split"]
const VARIANTS := ["unpartitioned", "partitioned",
	"disjoint", "overlapping", "nested", "remainder",
	"merged", "split", "no_partition"]
const KINDS := ["disjoint", "overlapping", "nested",
	"flat", "none"]
const SUBJECT_KINDS := ["tile", "z_level",
	"map_block", "designation_area",
	"terrain_segment"]
const SET_KINDS := ["tiles", "z_levels",
	"map_blocks", "designations",
	"terrain_features"]
const BOUNDARY_RULES := ["grid_block", "z_slice",
	"designation_edge", "terrain_edge",
	"coordinate_range"]
const ASSIGNMENT_RULES := ["coordinate_block",
	"segment_index", "designation_membership",
	"terrain_membership", "nested_parent"]
const REMAINDER_HANDLINGS := ["held", "returned",
	"merged_back", "released", "left_unpartitioned"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "partitioned_subject",
	"partition_set", "partition_kind",
	"boundary_rule", "segment_assignment_rule",
	"remainder_segment_handling", "merge_rule",
	"split_trigger", "partition_recording",
	"verify_id", "interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_partition":
		return "no partition rowed, so no " \
			+ transition + " is invented; " \
			+ "no-partition distinct from " \
			+ "unpartitioned, and the surface " \
			+ "prints its no-partition row " \
			+ "explicitly"
	if variant == "unpartitioned" \
			and transition != "partition":
		return "nothing partitioned yet, so " \
			+ "nothing can " + transition \
			+ "; unpartitioned distinct " \
			+ "from remainder, merged, split " \
			+ "and no-partition"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for transition in TRANSITIONS:
			for variant in VARIANTS:
				var reason := _impossible(
					transition, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + transition
						+ "/" + variant,
					"surface": surface,
					"transition": transition,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"rule": "interim rule for "
						+ variant + " on " + surface
						+ " via " + transition
						+ "; unpartitioned distinct "
						+ "partitioned, partitioned "
						+ "distinct disjoint, disjoint "
						+ "distinct overlapping, "
						+ "overlapping distinct nested, "
						+ "nested distinct remainder, "
						+ "remainder distinct merged, "
						+ "merged distinct split, split "
						+ "distinct no-partition, "
						+ "remainder distinct "
						+ "unpartitioned",
					"outcome": variant,
					"partitioned_subject":
						"tile, z-level, map block, "
						+ "designation area or terrain "
						+ "segment as rowed for "
						+ surface + "; absence stated "
						+ "in words, never assumed",
					"partition_set":
						"tiles, z-levels, map blocks, "
						+ "designations or terrain "
						+ "features as rowed; a segment "
						+ "assigned without its rowed "
						+ "partition set refused, "
						+ "absence stated in words",
					"partition_kind":
						"disjoint, overlapping, "
						+ "nested, flat or none as "
						+ "rowed, never a blended or "
						+ "unnamed kind; overlapping "
						+ "invented contrary to rows "
						+ "refused",
					"boundary_rule":
						"rowed boundary rule; a "
						+ "partition declared by an "
						+ "unrowed boundary rule "
						+ "refused, boundary 45 and "
						+ "topology 51 cited",
					"segment_assignment_rule":
						"rowed segment assignment "
						+ "rule placing each element "
						+ "before it counts toward a "
						+ "segment; assignment by "
						+ "arrival accident or unrowed "
						+ "tiebreak refused",
					"remainder_segment_handling":
						"remainder held, returned, "
						+ "merged back, released or "
						+ "left unpartitioned as rowed; "
						+ "edge tiles outside the last "
						+ "full map block retained as a "
						+ "remainder segment, never "
						+ "dropped or presented "
						+ "no-partition, failure 47 and "
						+ "absence 43 cited",
					"merge_rule":
						"rowed merge rule stating "
						+ "trigger, what is kept and "
						+ "what is discarded; merged "
						+ "strictly apart from split, "
						+ "aggregation 71 and "
						+ "allocation 70 cited",
					"split_trigger":
						"rowed split trigger stating "
						+ "the point past which a "
						+ "further element counts as "
						+ "remainder rather than merely "
						+ "merged; no invented classic "
						+ "trigger, granularity 63 and "
						+ "capacity 56 cited",
					"partition_recording":
						"partition, assign, remainder, "
						+ "merge and split events "
						+ "recorded where rowed, "
						+ "surviving save/load/"
						+ "transform/transfer and "
						+ "destruction as rowed, "
						+ "provenance 48 cited",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen "
						+ "non-classic",
				})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) or \
					str(row[field]) == "":
				if field == "reason" and \
						not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors, "rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"partitions": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, pid: String,
		surface: String, kind: String,
		subject: String, subject_kind: String,
		set_kind: String, boundary_rule: String,
		assignment_rule: String,
		remainder_handling: String,
		merge_rule: String, split_trigger: String,
		segment_capacity: int) -> Dictionary:
	if state["partitions"].has(pid):
		return _refuse("duplicate partition id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed partition kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_partition(state, pid,
			surface)
	if subject == "":
		return _refuse("partitioned subject must "
			+ "be rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed partitioned "
			+ "subject kind; subjects are "
			+ "rowed, never assumed")
	if set_kind not in SET_KINDS:
		return _refuse("unrowed partition set; "
			+ "partition sets are rowed, "
			+ "never assumed")
	if boundary_rule not in BOUNDARY_RULES:
		return _refuse("partition declared by an "
			+ "unrowed boundary rule refused")
	if assignment_rule not in ASSIGNMENT_RULES:
		return _refuse("unrowed segment "
			+ "assignment rule refused")
	if remainder_handling \
			not in REMAINDER_HANDLINGS:
		return _refuse("unrowed remainder "
			+ "segment handling refused")
	if merge_rule == "":
		return _refuse("merge rule must be rowed; "
			+ "absence stated, never blank")
	if split_trigger == "":
		return _refuse("split trigger must be "
			+ "rowed; absence stated, "
			+ "never blank")
	if segment_capacity <= 0:
		return _refuse("segment capacity invented "
			+ "contrary to rows refused; no "
			+ "invented classic capacity")
	state["partitions"][pid] = {
		"id": pid, "surface": surface,
		"kind": kind, "subject": subject,
		"subject_kind": subject_kind,
		"set_kind": set_kind,
		"boundary_rule": boundary_rule,
		"assignment_rule": assignment_rule,
		"remainder_handling": remainder_handling,
		"merge_rule": merge_rule,
		"split_trigger": split_trigger,
		"segment_capacity": segment_capacity,
		"elements": {}, "segments": {},
		"assignments": {}, "remainder_elements": [],
		"pending_remainder": [],
		"variant": "unpartitioned",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unpartitioned"}


static func define_no_partition(
		state: Dictionary, pid: String,
		surface: String) -> Dictionary:
	if state["partitions"].has(pid):
		return _refuse("duplicate partition id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["partitions"][pid] = {
		"id": pid, "surface": surface,
		"kind": "none",
		"subject":
			"absent: no partitioned subject rowed",
		"subject_kind": "tile",
		"set_kind": "tiles",
		"boundary_rule": "grid_block",
		"assignment_rule": "coordinate_block",
		"remainder_handling": "held",
		"merge_rule": "absent: no rule rowed",
		"split_trigger": "absent: no trigger rowed",
		"segment_capacity": 0,
		"elements": {}, "segments": {},
		"assignments": {}, "remainder_elements": [],
		"pending_remainder": [],
		"variant": "no_partition",
		"events": ["no_partition"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_partition"}


static func _entry(state: Dictionary,
		pid: String) -> Dictionary:
	return state["partitions"].get(pid, {})


static func add_element(state: Dictionary,
		pid: String, element: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown partition")
	if e["variant"] == "no_partition":
		return _refuse("no partition rowed; no "
			+ "element invented, no-partition "
			+ "distinct from unpartitioned")
	if element == "":
		return _refuse("element must be rowed; "
			+ "absence stated, never blank")
	if e["elements"].has(element):
		return _refuse("duplicate element")
	e["elements"][element] = true
	e["events"].append("element:" + element)
	return {"ok": true, "outcome": e["variant"]}


static func _make_segment(e: Dictionary,
		segment: String, parent: String) -> void:
	e["segments"][segment] = {
		"elements": [], "parent": parent,
		"active": true, "merged_into": "",
	}


static func partition(state: Dictionary,
		pid: String,
		boundary_rule: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown partition")
	if e["variant"] == "no_partition":
		return _refuse("no partition rowed; no "
			+ "partition invented")
	if boundary_rule != e["boundary_rule"]:
		return _refuse("partition declared by an "
			+ "unrowed boundary rule refused")
	if e["variant"] != "unpartitioned":
		return _refuse("already partitioned; "
			+ str(e["variant"]) + " distinct "
			+ "from unpartitioned")
	if e["elements"].is_empty():
		return _refuse("segment assigned without "
			+ "its rowed partition set refused")
	var names: Array = e["elements"].keys()
	var capacity := int(e["segment_capacity"])
	var full := names.size() / capacity
	var rest := names.size() % capacity
	for i in range(full):
		var segment := "seg_" + str(i)
		_make_segment(e, segment, "")
		for j in range(capacity):
			var element: String = \
				names[i * capacity + j]
			e["segments"][segment]["elements"] \
				.append(element)
			e["assignments"][element] = [segment]
	e["pending_remainder"] = []
	for i in range(rest):
		e["pending_remainder"].append(
			names[full * capacity + i])
	match e["kind"]:
		"disjoint", "overlapping", "nested":
			e["variant"] = e["kind"]
		_:
			e["variant"] = "partitioned"
	e["events"].append("partitioned")
	return {"ok": true, "outcome": e["variant"],
		"segments": e["segments"].size(),
		"pending_remainder":
			e["pending_remainder"].duplicate()}


static func add_segment(state: Dictionary,
		pid: String, segment: String,
		parent: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown partition")
	if e["variant"] in ["unpartitioned",
			"no_partition"]:
		return _refuse("no partition to add a "
			+ "segment to; " + str(e["variant"])
			+ " distinct from partitioned")
	if segment == "" or e["segments"].has(segment):
		return _refuse("segment must be rowed "
			+ "and distinct")
	if e["kind"] == "nested" and parent != "" \
			and not e["segments"].has(parent):
		return _refuse("nested segment without "
			+ "its rowed parent segment refused")
	if e["kind"] != "nested" and parent != "":
		return _refuse("nesting invented contrary "
			+ "to rows refused")
	_make_segment(e, segment, parent)
	e["events"].append("segment:" + segment)
	return {"ok": true, "outcome": e["variant"]}


static func assign(state: Dictionary, pid: String,
		element: String, segment: String,
		assignment_rule: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown partition")
	if assignment_rule != e["assignment_rule"]:
		return _refuse("segment assigned by an "
			+ "unrowed assignment rule refused")
	if not e["elements"].has(element):
		return _refuse("element outside the rowed "
			+ "partition set refused")
	if not e["segments"].has(segment) \
			or not e["segments"][segment]["active"]:
		return _refuse("segment assigned without "
			+ "its rowed partition set refused")
	var current: Array = \
		e["assignments"].get(element, [])
	if segment in current:
		return _refuse("element already assigned "
			+ "to this segment")
	if not current.is_empty():
		if e["kind"] in ["disjoint", "flat"]:
			return _refuse("overlapping "
				+ "designation areas assigning "
				+ "one tile to two segments "
				+ "where the rowed kind was "
				+ "disjoint refused; the tile "
				+ "is never worked twice")
		if e["kind"] == "nested":
			var parent := str(
				e["segments"][segment]["parent"])
			if parent == "" \
					or parent not in current:
				return _refuse("nested "
					+ "assignment without its "
					+ "rowed parent segment "
					+ "refused")
	e["segments"][segment]["elements"] \
		.append(element)
	current.append(segment)
	e["assignments"][element] = current
	e["pending_remainder"].erase(element)
	e["events"].append(
		"assign:" + element + "->" + segment)
	return {"ok": true, "outcome": e["variant"],
		"assignments": current.duplicate()}


static func remainder(state: Dictionary,
		pid: String,
		handling: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown partition")
	if handling != e["remainder_handling"]:
		return _refuse("remainder handling "
			+ "invented contrary to rows refused")
	if e["pending_remainder"].is_empty():
		return _refuse("no remainder segment; "
			+ "remainder distinct from "
			+ "unpartitioned and no-partition")
	var kept: Array = \
		e["pending_remainder"].duplicate()
	e["remainder_elements"] = kept.duplicate()
	if handling == "merged_back" \
			and not e["segments"].is_empty():
		var target: String = \
			e["segments"].keys()[-1]
		for element in kept:
			if element not in \
					e["segments"][target]["elements"]:
				e["segments"][target]["elements"] \
					.append(element)
			var current: Array = \
				e["assignments"].get(element, [])
			if target not in current:
				current.append(target)
			e["assignments"][element] = current
	e["pending_remainder"] = []
	e["variant"] = "remainder"
	e["events"].append("remainder:" + handling)
	return {"ok": true, "outcome": "remainder",
		"remainder_elements": kept,
		"handling": handling}


static func merge(state: Dictionary, pid: String,
		segment_a: String, segment_b: String,
		merge_rule: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown partition")
	if merge_rule != e["merge_rule"]:
		return _refuse("merge by an unrowed "
			+ "merge rule refused")
	if segment_a == segment_b \
			or not e["segments"].has(segment_a) \
			or not e["segments"].has(segment_b) \
			or not e["segments"][segment_a]["active"] \
			or not e["segments"][segment_b]["active"]:
		return _refuse("merge needs two distinct "
			+ "active rowed segments")
	var merged := "merged_" + segment_a \
		+ "_" + segment_b
	if e["segments"].has(merged):
		return _refuse("merged segment already "
			+ "exists")
	_make_segment(e, merged, "")
	for source in [segment_a, segment_b]:
		for element in \
				e["segments"][source]["elements"]:
			if element not in \
					e["segments"][merged]["elements"]:
				e["segments"][merged]["elements"] \
					.append(element)
			var current: Array = \
				e["assignments"].get(element, [])
			current.erase(source)
			if merged not in current:
				current.append(merged)
			e["assignments"][element] = current
		e["segments"][source]["active"] = false
		e["segments"][source]["merged_into"] = merged
	e["variant"] = "merged"
	e["events"].append("merged:" + merged)
	return {"ok": true, "outcome": "merged",
		"segment": merged,
		"elements":
			e["segments"][merged]["elements"].duplicate()}


static func split(state: Dictionary, pid: String,
		segment: String, split_trigger: String,
		new_segment: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown partition")
	if split_trigger != e["split_trigger"]:
		return _refuse("split on an unrowed "
			+ "split trigger refused; no "
			+ "invented classic trigger")
	if not e["segments"].has(segment) \
			or not e["segments"][segment]["active"]:
		return _refuse("split needs an active "
			+ "rowed segment")
	if new_segment == "" \
			or e["segments"].has(new_segment):
		return _refuse("split segment must be "
			+ "rowed and distinct")
	var elements: Array = \
		e["segments"][segment]["elements"]
	if elements.size() < 2:
		return _refuse("segment too small to "
			+ "split; split distinct from "
			+ "merged and remainder")
	var keep := (elements.size() + 1) / 2
	var moved: Array = elements.slice(keep)
	e["segments"][segment]["elements"] = \
		elements.slice(0, keep)
	_make_segment(e, new_segment,
		str(e["segments"][segment]["parent"]))
	e["segments"][new_segment]["elements"] = \
		moved.duplicate()
	for element in moved:
		var current: Array = \
			e["assignments"].get(element, [])
		current.erase(segment)
		if new_segment not in current:
			current.append(new_segment)
		e["assignments"][element] = current
	e["variant"] = "split"
	e["events"].append("split:" + new_segment)
	return {"ok": true, "outcome": "split",
		"segment": segment,
		"new_segment": new_segment,
		"moved": moved}


static func present_as(state: Dictionary,
		pid: String, variant: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown partition")
	if variant != e["variant"]:
		return _refuse("presenting "
			+ str(e["variant"]) + " as "
			+ variant + " refused; variants "
			+ "are distinct, remainder never "
			+ "unpartitioned, merged never "
			+ "split, no-partition never "
			+ "unpartitioned")
	return {"ok": true, "outcome": variant}


static func save_state(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) -> Dictionary:
	if not saved.has("partitions"):
		return _refuse("saved state without "
			+ "partitions refused")
	for pid in saved["partitions"]:
		var e: Dictionary = saved["partitions"][pid]
		if e["surface"] not in SURFACES:
			return _refuse("forged unrowed "
				+ "surface refused")
		if e["kind"] not in KINDS:
			return _refuse("forged unrowed kind "
				+ "refused")
		if e["variant"] not in VARIANTS:
			return _refuse("forged unrowed "
				+ "variant refused")
		if e["variant"] == "no_partition" \
				and (not e["elements"].is_empty()
				or not e["segments"].is_empty()
				or not e["assignments"].is_empty()):
			return _refuse("forged no-partition "
				+ "carrying a partition refused")
		if e["variant"] == "unpartitioned" \
				and not e["segments"].is_empty():
			return _refuse("forged unpartitioned "
				+ "carrying segments refused")
		if e["variant"] == "remainder" \
				and e["remainder_elements"].is_empty():
			return _refuse("forged remainder "
				+ "without its remainder segment "
				+ "refused; remainder never "
				+ "presented unpartitioned")
		for element in e["remainder_elements"]:
			if not e["elements"].has(element):
				return _refuse("forged remainder "
					+ "element dropped from the "
					+ "partition set refused")
		if e["kind"] in ["disjoint", "flat"]:
			for element in e["assignments"]:
				if e["assignments"][element].size() > 1:
					return _refuse("forged "
						+ "disjoint element in two "
						+ "segments refused; the "
						+ "tile is never worked "
						+ "twice")
		for segment in e["segments"]:
			for element in \
					e["segments"][segment]["elements"]:
				if not e["elements"].has(element):
					return _refuse("forged "
						+ "segment element outside "
						+ "the partition set refused")
		if e["verify_id"] != VERIFY_ID:
			return _refuse("forged verify id "
				+ "refused")
	return {"ok": true, "state": saved}
