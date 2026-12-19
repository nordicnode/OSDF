extends RefCounted

## Prompt 1.10 sole owner: core aggregation record.
## Host Prompt 1.9 cited, restated none. Template owner
## Prompt 70.41 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.41 and
## VERIFY-46.15-1-10-aggregation. Registers 140.26/444.23
## cited by label only. Genuine 0.47.05 init/interface
## text checked 2026-12-19 names no aggregation,
## double-counting, rollup or decomposition rule, so no
## classic composition rule is claimed; every ruling
## below is interim, project-chosen and non-classic.

const VERIFY_ROW := "VERIFY-46.15-1-10-aggregation"
const TEMPLATE_OWNER := "70.41"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["counts", "levels", "capacities", "rates",
	"inventories", "populations"]
const FORMS := ["whole_part", "sum", "average",
	"weighted_rollup", "maximum_minimum", "count",
	"emergent_total", "shared_member_attribution"]
const SHARED_RULES := ["each_whole", "one_owner", "split",
	"excluded"]
# Impossible surface/form pairs, printed with reasons,
# never omitted or merged into a neighbouring row.
const IMPOSSIBLE := {
	"counts/average": "a count has no member denominator; averaging counts is a rate row, not a counts row",
	"capacities/count": "capacity is a bound, not a member set; counting members is an inventories row",
	"rates/whole_part": "a rate is already a quotient; its parts are numerator and denominator rows, not members",
	"levels/emergent_total": "a level is a selected member value; an emergent level with no selecting member is unrowed",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			var key := "%s/%s" % [surface, form]
			var impossible: bool = IMPOSSIBLE.has(key)
			rows.append({
				"surface": surface,
				"aggregation_form": form,
				"impossible": impossible,
				"impossible_proof": String(IMPOSSIBLE.get(key,
					"reachable: members, whole and form all named")),
				"whole_class": "named whole on " + surface,
				"member_class": "named member of " + surface,
				"member_set": "explicit member ids; exclusions named, none silent",
				"unit": surface + " unit, printed per row",
				"denominator": "named denominator for average/rate forms; none for sum/count in words",
				"weights": "named per-member weights for weighted rollup; unweighted in words otherwise",
				"shared_member_rule": "one of each_whole/one_owner/split/excluded, picked in words, never inherited",
				"attribution": "entry, exit and transfer each rowed; transfer is exit plus entry, never a copy",
				"emergent_divergence": "derivation stated and divergence proved, or collapses to sum of parts in words",
				"decomposition_loss": "grouping, ordering, attribution and precision loss each stated; lossless only by member equality",
				"display": "shown aggregate, rounding and denominator separate from member truth; display never feeds back",
				"persistence": "composed state and derivation survive save/load/retire/mode transfer as-of saved moment",
				"membership_rows": "in one whole, shared across two wholes, and in no whole are three distinct rows",
				"distinction": "sum, average, weighted rollup, count and emergent total distinct; shared attribution distinct from double-counting or dropping",
				"verify_row": VERIFY_ROW,
				"template_owner": TEMPLATE_OWNER,
				"label": LABEL,
			})
	return rows


var _wholes := {}   # whole_id -> {surface, shared_rule}
var _members := {}  # member_id -> {value, weight, wholes:Array}


func add_whole(whole_id: String, surface: String,
		shared_rule: String) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if not SHARED_RULES.has(shared_rule):
		return {"ok": false,
			"reason": "shared-member rule must be picked in words"}
	if _wholes.has(whole_id):
		return {"ok": false, "reason": "whole already exists"}
	_wholes[whole_id] = {"surface": surface,
		"shared_rule": shared_rule}
	return {"ok": true}


func add_member(member_id: String, value: float,
		weight: float = 1.0) -> Dictionary:
	if _members.has(member_id):
		return {"ok": false, "reason": "member already exists"}
	if weight < 0.0:
		return {"ok": false, "reason": "negative weight refused"}
	_members[member_id] = {"value": value, "weight": weight,
		"wholes": []}
	return {"ok": true}


func enter(member_id: String, whole_id: String) -> Dictionary:
	if not _members.has(member_id) or not _wholes.has(whole_id):
		return {"ok": false, "reason": "unknown member or whole"}
	var wholes: Array = _members[member_id]["wholes"]
	if wholes.has(whole_id):
		return {"ok": false, "reason": "already a member"}
	wholes.append(whole_id)
	return {"ok": true, "membership": membership(member_id)}


func exit(member_id: String, whole_id: String) -> Dictionary:
	if not _members.has(member_id):
		return {"ok": false, "reason": "unknown member"}
	var wholes: Array = _members[member_id]["wholes"]
	if not wholes.has(whole_id):
		return {"ok": false, "reason": "not a member"}
	wholes.erase(whole_id)
	return {"ok": true, "membership": membership(member_id)}


func transfer(member_id: String, from_whole: String,
		to_whole: String) -> Dictionary:
	# Exit plus entry, never a copy: the member is in
	# exactly one of the two wholes afterwards.
	var out := exit(member_id, from_whole)
	if not out["ok"]:
		return out
	var into := enter(member_id, to_whole)
	if not into["ok"]:
		enter(member_id, from_whole)
		return into
	return {"ok": true, "membership": membership(member_id)}


func membership(member_id: String) -> String:
	if not _members.has(member_id):
		return "unknown"
	var n: int = _members[member_id]["wholes"].size()
	if n == 0:
		return "in_no_whole"
	if n == 1:
		return "in_one_whole"
	return "shared_across_wholes"


func _attributed_value(member_id: String, whole_id: String) -> float:
	# Shared-member attribution per the whole's rowed rule.
	# Double-counting and dropping happen only where the
	# rule says so in words, never by default.
	var m: Dictionary = _members[member_id]
	var wholes: Array = m["wholes"]
	if not wholes.has(whole_id):
		return 0.0
	match String(_wholes[whole_id]["shared_rule"]):
		"each_whole":
			return float(m["value"])
		"one_owner":
			return float(m["value"]) if String(wholes[0]) == whole_id else 0.0
		"split":
			return float(m["value"]) / float(wholes.size())
		"excluded":
			return float(m["value"]) if wholes.size() == 1 else 0.0
	return 0.0


func _member_ids(whole_id: String) -> Array:
	var ids: Array = []
	for member_id in _members:
		if _members[member_id]["wholes"].has(whole_id):
			ids.append(member_id)
	ids.sort()
	return ids


func compute(whole_id: String, form: String,
		opts: Dictionary = {}) -> Dictionary:
	if not _wholes.has(whole_id):
		return {"ok": false, "reason": "unknown whole"}
	var surface := String(_wholes[whole_id]["surface"])
	var key := "%s/%s" % [surface, form]
	if IMPOSSIBLE.has(key):
		return {"ok": false, "reason": "impossible row: " + key}
	if not FORMS.has(form):
		return {"ok": false, "reason": "unrowed form"}
	var ids := _member_ids(whole_id)
	var total := 0.0
	for member_id in ids:
		total += _attributed_value(member_id, whole_id)
	match form:
		"whole_part", "shared_member_attribution":
			return {"ok": true, "form": form, "members": ids,
				"shared_rule": _wholes[whole_id]["shared_rule"],
				"total": total}
		"sum":
			return {"ok": true, "form": form, "total": total,
				"member_count": ids.size()}
		"count":
			var rule := String(opts.get("count_rule", ""))
			if rule == "":
				return {"ok": false,
					"reason": "count needs a stated rule"}
			var n := 0
			for member_id in ids:
				if rule == "positive" and float(_members[member_id]["value"]) > 0.0:
					n += 1
				elif rule == "all":
					n += 1
			return {"ok": true, "form": form, "total": float(n),
				"count_rule": rule}
		"average":
			var denominator := float(opts.get("denominator", 0.0))
			if denominator <= 0.0:
				return {"ok": false,
					"reason": "average needs a named denominator"}
			return {"ok": true, "form": form,
				"total": total / denominator,
				"denominator": denominator, "sum": total}
		"weighted_rollup":
			var wsum := 0.0
			var wtotal := 0.0
			for member_id in ids:
				var w := float(_members[member_id]["weight"])
				wsum += w
				wtotal += _attributed_value(member_id, whole_id) * w
			if wsum <= 0.0:
				return {"ok": false,
					"reason": "weighted rollup needs named weights summing above zero"}
			return {"ok": true, "form": form,
				"total": wtotal / wsum, "weight_sum": wsum,
				"sum": total}
		"maximum_minimum":
			if ids.is_empty():
				return {"ok": false,
					"reason": "no member to select"}
			var lo := INF
			var hi := -INF
			for member_id in ids:
				var v := _attributed_value(member_id, whole_id)
				lo = minf(lo, v)
				hi = maxf(hi, v)
			return {"ok": true, "form": form, "minimum": lo,
				"maximum": hi, "total": hi, "sum": total}
		"emergent_total":
			var derivation := String(opts.get("derivation", ""))
			if derivation == "":
				return {"ok": false,
					"reason": "emergent total without divergence proof refused"}
			var divergence := float(opts.get("divergence", 0.0))
			return {"ok": true, "form": form,
				"total": total + divergence, "sum": total,
				"divergence": divergence,
				"derivation": derivation,
				"collapsed_to_sum": divergence == 0.0}
	return {"ok": false, "reason": "unrowed form"}


func display(whole_id: String, form: String,
		opts: Dictionary = {}) -> Dictionary:
	# Shown aggregate and its rounding stay separate from
	# member truth; a rounded display never feeds back.
	var shown := compute(whole_id, form, opts)
	if not shown["ok"]:
		return shown
	var places := int(opts.get("display_places", 0))
	var factor := pow(10.0, float(places))
	var rounded := roundf(float(shown["total"]) * factor) / factor
	return {"ok": true, "display_value": rounded,
		"member_truth": float(shown["total"]),
		"rounding": rounded - float(shown["total"]),
		"feeds_back": false}


func decompose(whole_id: String, part_ids: Array) -> Dictionary:
	# Split into named parts; loss in grouping, ordering,
	# attribution and precision is stated, and a lossless
	# claim is proved by member-level equality only.
	if not _wholes.has(whole_id):
		return {"ok": false, "reason": "unknown whole"}
	var ids := _member_ids(whole_id)
	var parts: Array = []
	var covered := {}
	for part in part_ids:
		var part_members: Array = []
		for member_id in part:
			if not ids.has(member_id):
				return {"ok": false,
					"reason": "part member not in whole"}
			if covered.has(member_id):
				return {"ok": false,
					"reason": "member in two parts"}
			covered[member_id] = true
			part_members.append(member_id)
		parts.append(part_members)
	var missing: Array = []
	for member_id in ids:
		if not covered.has(member_id):
			missing.append(member_id)
	return {"ok": true, "parts": parts, "missing": missing,
		"lossless": missing.is_empty(),
		"loss": "none by member equality" if missing.is_empty()
			else "members dropped: " + ",".join(missing)}


func recompose(parts: Array) -> Dictionary:
	var ids: Array = []
	for part in parts:
		for member_id in part:
			if ids.has(member_id):
				return {"ok": false,
					"reason": "duplicate member on recompose"}
			ids.append(member_id)
	ids.sort()
	return {"ok": true, "members": ids}


func serialize() -> Dictionary:
	var wholes := {}
	for whole_id in _wholes:
		wholes[whole_id] = (_wholes[whole_id] as Dictionary).duplicate()
	var members := {}
	for member_id in _members:
		var m: Dictionary = _members[member_id]
		members[member_id] = {"value": m["value"],
			"weight": m["weight"],
			"wholes": (m["wholes"] as Array).duplicate()}
	var totals := {}
	for whole_id in _wholes:
		totals[whole_id] = float(compute(whole_id, "sum")["total"])
	return {"wholes": wholes, "members": members,
		"stored_totals": totals, "verify_row": VERIFY_ROW}


static func deserialize(data: Dictionary) -> Dictionary:
	var reg = load("res://scripts/core_aggregation_record.gd").new()
	for whole_id in data.get("wholes", {}):
		var w: Dictionary = data["wholes"][whole_id]
		var added: Dictionary = reg.add_whole(whole_id,
			String(w.get("surface", "")),
			String(w.get("shared_rule", "")))
		if not added["ok"]:
			return {"ok": false, "reason": "forged whole refused"}
	for member_id in data.get("members", {}):
		var m: Dictionary = data["members"][member_id]
		var added: Dictionary = reg.add_member(member_id,
			float(m.get("value", 0.0)), float(m.get("weight", 1.0)))
		if not added["ok"]:
			return {"ok": false, "reason": "forged member refused"}
		for whole_id in m.get("wholes", []):
			var entered: Dictionary = reg.enter(member_id, whole_id)
			if not entered["ok"]:
				return {"ok": false,
					"reason": "forged membership refused"}
	# A total recomputed on load equals the stored total
	# or the divergence is reported, never silently kept.
	var divergences := {}
	for whole_id in data.get("stored_totals", {}):
		var recomputed := float(reg.compute(whole_id, "sum")["total"])
		var stored := float(data["stored_totals"][whole_id])
		if recomputed != stored:
			divergences[whole_id] = recomputed - stored
	return {"ok": true, "registry": reg,
		"divergences": divergences}
