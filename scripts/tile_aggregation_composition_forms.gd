extends RefCounted
## Prompt 2.43: tile aggregation forms. Sole owner of
## aggregated subject and member set, grouping key,
## inclusion, weighting, empty-group and
## disaggregation for tiles. Host Prompt 2.42 cited,
## restated none. Template Prompt 70.66 cited, never
## redefined; registers 140.51/444.48 by label only;
## allocation 70, dependency 60, measurement 36,
## granularity 63, capacity 56, selection 50,
## failure 47, absence 43, provenance 48 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-71-01-F16-2-43-aggregation.
## Genuine 0.47.05 init/interface checked 2026-12-19
## names no aggregation, grouping, weighting or
## disaggregation token and no aggregated subject,
## member set, aggregation kind, grouping key,
## inclusion rule, weighting, empty-group handling,
## overflow or rounding handling, disaggregation
## rule or recording rule for tiles is claimed;
## TOTAL_CIV_NUMBER/TOTAL_CIV_POPULATION world_gen
## settings and maximum/minimum prose are not
## generalised.

const VERIFY_ID := \
	"VERIFY-71-01-F16-2-43-aggregation"
const SURFACES := ["tile_designation_counts",
	"fluid_depth_totals",
	"temperature_material_summaries",
	"mined_smoothed_area_counts",
	"stockpile_tile_totals", "map_readouts"]
const TRANSITIONS := ["aggregate", "group",
	"weight", "round", "disaggregate"]
const VARIANTS := ["unaggregated", "aggregated",
	"grouped", "weighted", "empty_group",
	"overflowed", "rounded", "disaggregated",
	"no_aggregation"]
const KINDS := ["sum", "count", "average",
	"maximum", "minimum", "concatenation", "none"]
const SUBJECT_KINDS := ["tile_count", "fluid_sum",
	"average_depth_or_temperature",
	"max_min_readout", "concatenated_description"]
const MEMBER_KINDS := ["tiles", "z_levels",
	"designations", "fluid_units", "materials",
	"stockpile_squares"]
const GROUPING_KEYS := ["none", "z_level",
	"designation_kind", "material", "stockpile",
	"region"]
const INCLUSIONS := ["all_members", "present_only",
	"revealed_only", "designated_only"]
const WEIGHTINGS := ["unweighted", "by_area",
	"by_depth", "by_count"]
const EMPTY_HANDLINGS := ["zero", "blank",
	"omitted", "explicit_marker"]
const OVERFLOW_HANDLINGS := ["saturate", "wrap",
	"truncate", "refuse"]
const ROUND_DIRECTIONS := ["floor", "ceil",
	"nearest", "truncate"]
const ROUND_STAGES := ["per_member", "per_group",
	"presentation"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "aggregated_subject",
	"member_set", "aggregation_kind",
	"grouping_key", "inclusion_rule", "weighting",
	"empty_group_handling",
	"overflow_and_rounding_handling",
	"disaggregation_rule", "aggregation_recording",
	"verify_id", "interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_aggregation":
		return "no aggregation rowed, so no " \
			+ transition + " is invented; " \
			+ "no-aggregation distinct from " \
			+ "unaggregated, and the surface " \
			+ "prints its no-aggregation row " \
			+ "explicitly"
	if variant == "empty_group" and transition \
			in ["weight", "round"]:
		return "an empty group has no member " \
			+ "to " + transition + "; " \
			+ "empty-group distinct from " \
			+ "unaggregated, weighted and " \
			+ "rounded"
	if variant == "unaggregated" and transition \
			== "disaggregate":
		return "nothing aggregated yet, so " \
			+ "nothing can disaggregate; " \
			+ "unaggregated distinct from " \
			+ "disaggregated and empty-group"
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
						+ "; unaggregated distinct "
						+ "aggregated, aggregated "
						+ "distinct grouped, grouped "
						+ "distinct weighted, "
						+ "weighted distinct "
						+ "empty-group, empty-group "
						+ "distinct overflowed, "
						+ "overflowed distinct "
						+ "rounded, rounded distinct "
						+ "disaggregated, "
						+ "disaggregated distinct "
						+ "no-aggregation, empty-group "
						+ "distinct unaggregated",
					"outcome": variant,
					"aggregated_subject":
						"tile count, fluid sum, "
						+ "average depth or "
						+ "temperature, maximum/"
						+ "minimum readout or "
						+ "concatenated tile "
						+ "description as rowed for "
						+ surface + "; absence "
						+ "stated in words, never "
						+ "assumed",
					"member_set":
						"tiles, z-levels, "
						+ "designations, fluid "
						+ "units, materials or "
						+ "stockpile squares as "
						+ "rowed; a total counted "
						+ "without its rowed member "
						+ "set refused, absence "
						+ "stated in words",
					"aggregation_kind":
						"sum, count, average, "
						+ "maximum, minimum, "
						+ "concatenation or none "
						+ "as rowed, never a "
						+ "blended or unnamed kind; "
						+ "an aggregate declared "
						+ "by an unrowed rule "
						+ "refused",
					"grouping_key":
						"rowed grouping key; a "
						+ "fluid total summing "
						+ "depths across z-levels "
						+ "the key separates "
						+ "refused, one column "
						+ "never presented as a "
						+ "single tile aggregate, "
						+ "measurement 36 cited",
					"inclusion_rule":
						"rowed inclusion rule "
						+ "deciding which members "
						+ "count; excluded members "
						+ "recorded, never silently "
						+ "dropped, selection 50 "
						+ "cited",
					"weighting":
						"rowed weighting each "
						+ "member carries before "
						+ "it counts; weighting "
						+ "invented contrary to "
						+ "rows refused, "
						+ "allocation 70 and "
						+ "dependency 60 cited",
					"empty_group_handling":
						"empty group prints zero, "
						+ "blank, omitted or an "
						+ "explicit empty marker "
						+ "as rowed; zero never "
						+ "presented as tiles "
						+ "present but "
						+ "unaggregated, failure "
						+ "47 and absence 43 cited",
					"overflow_and_rounding_handling":
						"rowed overflow bound "
						+ "with saturate, wrap, "
						+ "truncate or refuse, "
						+ "overflow strictly apart "
						+ "from rounding; rounded "
						+ "rows state precision, "
						+ "direction and per-member, "
						+ "per-group or "
						+ "presentation stage, "
						+ "capacity 56 and "
						+ "granularity 63 cited",
					"disaggregation_rule":
						"rowed rule returning "
						+ "the aggregate to "
						+ "members; whether member "
						+ "values survive stated, "
						+ "and what is lost when "
						+ "they do not",
					"aggregation_recording":
						"aggregate, group, "
						+ "weight, round, overflow "
						+ "and disaggregate events "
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
	return {"aggregations": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, aid: String,
		surface: String, kind: String,
		subject: String, subject_kind: String,
		member_kind: String, grouping_key: String,
		inclusion: String, weighting: String,
		empty_handling: String,
		overflow_bound: float,
		overflow_handling: String,
		round_precision: float,
		round_direction: String,
		round_stage: String,
		disaggregation_rule: String) -> Dictionary:
	if state["aggregations"].has(aid):
		return _refuse("duplicate aggregation id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed aggregation kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_aggregation(state, aid,
			surface)
	if subject == "":
		return _refuse("aggregated subject must "
			+ "be rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed aggregated "
			+ "subject kind; subjects are "
			+ "rowed, never assumed")
	if member_kind not in MEMBER_KINDS:
		return _refuse("unrowed member set; "
			+ "member sets are rowed, never "
			+ "assumed")
	if grouping_key not in GROUPING_KEYS:
		return _refuse("unrowed grouping key")
	if inclusion not in INCLUSIONS:
		return _refuse("unrowed inclusion rule")
	if weighting not in WEIGHTINGS:
		return _refuse("weighting invented "
			+ "contrary to rows refused")
	if empty_handling not in EMPTY_HANDLINGS:
		return _refuse("unrowed empty-group "
			+ "handling")
	if overflow_bound <= 0.0:
		return _refuse("overflow bound invented "
			+ "contrary to rows refused; no "
			+ "invented classic bound")
	if overflow_handling not in OVERFLOW_HANDLINGS:
		return _refuse("unrowed overflow handling")
	if round_precision <= 0.0:
		return _refuse("rounding precision "
			+ "invented contrary to rows refused")
	if round_direction not in ROUND_DIRECTIONS:
		return _refuse("unrowed rounding direction")
	if round_stage not in ROUND_STAGES:
		return _refuse("unrowed rounding stage")
	if disaggregation_rule == "":
		return _refuse("disaggregation rule must "
			+ "be rowed; absence stated, "
			+ "never blank")
	state["aggregations"][aid] = {
		"id": aid, "surface": surface,
		"kind": kind, "subject": subject,
		"subject_kind": subject_kind,
		"member_kind": member_kind,
		"grouping_key": grouping_key,
		"inclusion": inclusion,
		"weighting": weighting,
		"empty_handling": empty_handling,
		"overflow_bound": overflow_bound,
		"overflow_handling": overflow_handling,
		"round_precision": round_precision,
		"round_direction": round_direction,
		"round_stage": round_stage,
		"disaggregation_rule": disaggregation_rule,
		"members": {}, "groups": {},
		"value": 0.0, "exact_value": 0.0,
		"presented": "", "included": 0,
		"excluded": 0, "overflow_excess": 0.0,
		"variant": "unaggregated",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unaggregated"}


static func define_no_aggregation(
		state: Dictionary, aid: String,
		surface: String) -> Dictionary:
	if state["aggregations"].has(aid):
		return _refuse("duplicate aggregation id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["aggregations"][aid] = {
		"id": aid, "surface": surface,
		"kind": "none",
		"subject":
			"absent: no aggregated subject rowed",
		"subject_kind": "tile_count",
		"member_kind": "tiles",
		"grouping_key": "none",
		"inclusion": "all_members",
		"weighting": "unweighted",
		"empty_handling": "explicit_marker",
		"overflow_bound": 0.0,
		"overflow_handling": "refuse",
		"round_precision": 1.0,
		"round_direction": "nearest",
		"round_stage": "presentation",
		"disaggregation_rule":
			"absent: no rule rowed",
		"members": {}, "groups": {},
		"value": 0.0, "exact_value": 0.0,
		"presented": "", "included": 0,
		"excluded": 0, "overflow_excess": 0.0,
		"variant": "no_aggregation",
		"events": ["no_aggregation"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_aggregation"}


static func _entry(state: Dictionary,
		aid: String) -> Dictionary:
	return state["aggregations"].get(aid, {})


static func add_member(state: Dictionary,
		aid: String, member: String,
		group_value: String, value: float,
		weight: float, present: bool,
		revealed: bool,
		designated: bool) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown aggregation")
	if e["variant"] == "no_aggregation":
		return _refuse("no aggregation rowed; no "
			+ "member invented, no-aggregation "
			+ "distinct from unaggregated")
	if e["grouping_key"] != "none" \
			and group_value == "":
		return _refuse("member without its rowed "
			+ "grouping key refused")
	if e["weighting"] == "unweighted" \
			and weight != 1.0:
		return _refuse("weighting invented "
			+ "contrary to rows refused")
	if e["weighting"] != "unweighted" \
			and weight <= 0.0:
		return _refuse("weighted member without "
			+ "its rowed weight refused")
	if e["members"].has(member):
		return _refuse("duplicate member")
	e["members"][member] = {
		"group": group_value, "value": value,
		"weight": weight, "present": present,
		"revealed": revealed,
		"designated": designated,
	}
	e["events"].append("member:" + member)
	return {"ok": true, "outcome": e["variant"]}


static func _included(e: Dictionary,
		m: Dictionary) -> bool:
	match e["inclusion"]:
		"present_only":
			return bool(m["present"])
		"revealed_only":
			return bool(m["revealed"])
		"designated_only":
			return bool(m["designated"])
	return true


static func _compute(e: Dictionary,
		members: Array) -> float:
	if members.is_empty():
		return 0.0
	var weighted: bool = e["weighting"] \
		!= "unweighted"
	match e["kind"]:
		"count":
			return float(members.size())
		"sum":
			var total := 0.0
			for m in members:
				total += float(m["value"]) * \
					(float(m["weight"])
					if weighted else 1.0)
			return total
		"average":
			var total := 0.0
			var weights := 0.0
			for m in members:
				var w := float(m["weight"]) \
					if weighted else 1.0
				total += float(m["value"]) * w
				weights += w
			return total / weights \
				if weights != 0.0 else 0.0
		"maximum":
			var best := float(members[0]["value"])
			for m in members:
				best = maxf(best,
					float(m["value"]))
			return best
		"minimum":
			var best := float(members[0]["value"])
			for m in members:
				best = minf(best,
					float(m["value"]))
			return best
	return 0.0


static func _apply_overflow(e: Dictionary,
		value: float) -> Dictionary:
	var bound := float(e["overflow_bound"])
	if absf(value) <= bound:
		return {"ok": true, "value": value,
			"overflowed": false, "excess": 0.0}
	var excess := absf(value) - bound
	match e["overflow_handling"]:
		"saturate":
			return {"ok": true,
				"value": signf(value) * bound,
				"overflowed": true,
				"excess": excess}
		"wrap":
			return {"ok": true,
				"value": fmod(value, bound),
				"overflowed": true,
				"excess": excess}
		"truncate":
			return {"ok": true,
				"value": signf(value)
					* floorf(bound),
				"overflowed": true,
				"excess": excess}
	return {"ok": false, "value": value,
		"overflowed": true, "excess": excess}


static func aggregate(state: Dictionary,
		aid: String, rule_kind: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown aggregation")
	if e["variant"] == "no_aggregation":
		return _refuse("no aggregation rowed; no "
			+ "aggregate invented")
	if rule_kind != e["kind"]:
		return _refuse("aggregate declared by an "
			+ "unrowed aggregation rule refused")
	if e["members"].is_empty():
		return _refuse("total counted without "
			+ "its rowed member set refused")
	var groups := {}
	var included := 0
	var excluded := 0
	for name in e["members"]:
		var m: Dictionary = e["members"][name]
		if not _included(e, m):
			excluded += 1
			continue
		included += 1
		var key := str(m["group"]) \
			if e["grouping_key"] != "none" \
			else "all"
		if not groups.has(key):
			groups[key] = []
		groups[key].append(m)
	e["included"] = included
	e["excluded"] = excluded
	if included == 0:
		e["groups"] = {}
		e["value"] = 0.0
		e["exact_value"] = 0.0
		e["variant"] = "empty_group"
		e["presented"] = _empty_present(e)
		e["events"].append("empty_group")
		return {"ok": true,
			"outcome": "empty_group",
			"presented": e["presented"],
			"excluded": excluded}
	var results := {}
	var any_overflow := false
	for key in groups:
		if e["kind"] == "concatenation":
			var parts: Array = []
			for m in groups[key]:
				var fv := float(m["value"])
				parts.append(str(int(fv))
					if fv == floorf(fv)
					else str(fv))
			results[key] = ",".join(parts)
			continue
		var raw := _compute(e, groups[key])
		var ov := _apply_overflow(e, raw)
		if not ov["ok"]:
			e["variant"] = "overflowed"
			e["overflow_excess"] = ov["excess"]
			e["events"].append("overflow_refused")
			return {"ok": false,
				"outcome": "overflowed",
				"reason": "overflow past the "
					+ "rowed bound refused as "
					+ "rowed; overflowed "
					+ "distinct from rounded",
				"excess": ov["excess"]}
		if ov["overflowed"]:
			any_overflow = true
			e["overflow_excess"] = ov["excess"]
		results[key] = ov["value"]
	e["groups"] = results
	if results.size() == 1:
		e["exact_value"] = float(
			results[results.keys()[0]]) \
			if e["kind"] != "concatenation" \
			else 0.0
		e["value"] = e["exact_value"]
	if any_overflow:
		e["variant"] = "overflowed"
	elif e["weighting"] != "unweighted":
		e["variant"] = "weighted"
	elif results.size() > 1:
		e["variant"] = "grouped"
	else:
		e["variant"] = "aggregated"
	e["events"].append("aggregated")
	return {"ok": true, "outcome": e["variant"],
		"groups": results, "included": included,
		"excluded": excluded}


static func _empty_present(e: Dictionary) -> String:
	match e["empty_handling"]:
		"zero":
			return "0 (empty group)"
		"blank":
			return ""
		"omitted":
			return "(omitted empty group)"
	return "(empty group)"


static func combined_total(state: Dictionary,
		aid: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown aggregation")
	if e["grouping_key"] != "none" \
			and e["groups"].size() > 1:
		return _refuse("summing across groups "
			+ "the grouping key separates "
			+ "refused; one column is not a "
			+ "single tile aggregate")
	if e["variant"] in ["unaggregated",
			"no_aggregation", "empty_group"]:
		return _refuse("no aggregate to total; "
			+ str(e["variant"]) + " distinct "
			+ "from aggregated")
	return {"ok": true, "value": e["value"]}


static func group(state: Dictionary,
		aid: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown aggregation")
	if e["variant"] not in ["aggregated",
			"weighted", "grouped"]:
		return _refuse("only an aggregate can "
			+ "group; " + str(e["variant"])
			+ " distinct from grouped")
	if e["grouping_key"] == "none":
		return _refuse("grouping invented "
			+ "contrary to rows refused")
	e["variant"] = "grouped"
	e["events"].append("grouped")
	return {"ok": true, "outcome": "grouped",
		"groups": e["groups"]}


static func weight(state: Dictionary,
		aid: String, weighting: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown aggregation")
	if weighting != e["weighting"] \
			or weighting == "unweighted":
		return _refuse("weighting invented "
			+ "contrary to rows refused")
	if e["variant"] == "empty_group":
		return _refuse("an empty group has no "
			+ "member to weight; empty-group "
			+ "distinct from weighted")
	if e["variant"] not in ["aggregated",
			"grouped", "weighted"]:
		return _refuse("only an aggregate can "
			+ "weight; " + str(e["variant"])
			+ " distinct from weighted")
	e["variant"] = "weighted"
	e["events"].append("weighted")
	return {"ok": true, "outcome": "weighted"}


static func _round_value(e: Dictionary,
		value: float) -> float:
	var p := float(e["round_precision"])
	match e["round_direction"]:
		"floor":
			return floorf(value / p) * p
		"ceil":
			return ceilf(value / p) * p
		"truncate":
			return signf(value) \
				* floorf(absf(value) / p) * p
	return roundf(value / p) * p


static func round_aggregate(state: Dictionary,
		aid: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown aggregation")
	if e["variant"] == "empty_group":
		return _refuse("an empty group has no "
			+ "value to round; empty-group "
			+ "distinct from rounded")
	if e["variant"] == "overflowed":
		return _refuse("overflowed distinct "
			+ "from rounded; overflow is "
			+ "never presented as rounding")
	if e["variant"] not in ["aggregated",
			"grouped", "weighted", "rounded"]:
		return _refuse("only an aggregate can "
			+ "round; " + str(e["variant"])
			+ " distinct from rounded")
	if e["kind"] == "concatenation":
		return _refuse("a concatenated "
			+ "description has no numeric "
			+ "rounding; refused")
	e["value"] = _round_value(e,
		float(e["exact_value"]))
	e["variant"] = "rounded"
	e["events"].append("rounded")
	return {"ok": true, "outcome": "rounded",
		"value": e["value"],
		"exact_value": e["exact_value"]}


static func disaggregate(state: Dictionary,
		aid: String, rule: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown aggregation")
	if rule != e["disaggregation_rule"]:
		return _refuse("disaggregation by an "
			+ "unrowed rule refused")
	if e["variant"] in ["unaggregated",
			"no_aggregation", "empty_group",
			"disaggregated"]:
		return _refuse("nothing aggregated to "
			+ "disaggregate; "
			+ str(e["variant"]) + " distinct "
			+ "from disaggregated")
	var members := {}
	for name in e["members"]:
		members[name] = e["members"][name]["value"]
	e["variant"] = "disaggregated"
	e["events"].append("disaggregated")
	return {"ok": true,
		"outcome": "disaggregated",
		"members": members,
		"member_values_survive": true,
		"lost": "nothing; member values were "
			+ "retained under the aggregate"}


static func present_as(state: Dictionary,
		aid: String, variant: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown aggregation")
	if variant != e["variant"]:
		return _refuse("presenting "
			+ str(e["variant"]) + " as "
			+ variant + " refused; variants "
			+ "are distinct, empty-group "
			+ "never unaggregated, overflowed "
			+ "never rounded, no-aggregation "
			+ "never unaggregated")
	return {"ok": true, "outcome": variant,
		"presented": e["presented"]}


static func save_state(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) -> Dictionary:
	if not saved.has("aggregations"):
		return _refuse("saved state without "
			+ "aggregations refused")
	for aid in saved["aggregations"]:
		var e: Dictionary = \
			saved["aggregations"][aid]
		if e["surface"] not in SURFACES:
			return _refuse("forged unrowed "
				+ "surface refused")
		if e["kind"] not in KINDS:
			return _refuse("forged unrowed kind "
				+ "refused")
		if e["variant"] not in VARIANTS:
			return _refuse("forged unrowed "
				+ "variant refused")
		if e["variant"] == "no_aggregation" \
				and (not e["members"].is_empty()
				or not e["groups"].is_empty()):
			return _refuse("forged no-aggregation "
				+ "carrying members refused")
		if e["variant"] == "empty_group" \
				and int(e["included"]) > 0:
			return _refuse("forged empty-group "
				+ "with included members "
				+ "refused")
		if e["variant"] in ["aggregated",
				"grouped", "weighted",
				"rounded", "overflowed"] \
				and e["members"].is_empty():
			return _refuse("forged aggregate "
				+ "without its member set "
				+ "refused")
		if e["variant"] == "weighted" \
				and e["weighting"] \
				== "unweighted":
			return _refuse("forged weighted "
				+ "under unweighted rowing "
				+ "refused")
		if e["variant"] == "overflowed" \
				and float(e["overflow_excess"]) \
				<= 0.0:
			return _refuse("forged overflowed "
				+ "within bound refused")
		if e["variant"] == "rounded" \
				and float(e["value"]) \
				!= _round_value(e,
					float(e["exact_value"])):
			return _refuse("forged rounded value "
				+ "contradicting exact value "
				+ "refused")
		if e["verify_id"] != VERIFY_ID:
			return _refuse("forged verify id "
				+ "refused")
	return {"ok": true, "state": saved}
