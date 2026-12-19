extends RefCounted
## Prompt 2.45: tile ordering forms. Sole owner of
## ordered subject and ordering key, comparison,
## tie-break, insertion position and reordering for
## tiles. Host Prompt 2.44 cited, restated none.
## Template Prompt 70.68 cited, never redefined;
## registers 140.53/444.50 by label only;
## partitioning 72, selection 50, synchronisation
## 68, dependency 60, granularity 63, measurement
## 36, failure 47, absence 43, provenance 48 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-73-01-F16-2-45-ordering.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only A_LOG_SORT and
## ASSIGNTRADE_SORT binds, and no ordered subject,
## ordering key, comparison, tie-break, insertion
## position or reordering rule in
## announcements/d_init/init/interface/world_gen
## text, so no classic ordering rule is claimed and
## those binds are not generalised.

const VERIFY_ID := \
	"VERIFY-73-01-F16-2-45-ordering"
const SURFACES := ["tile_draw_update_rows",
	"z_level_viewport_sequences",
	"designation_stockpile_overlays",
	"fluid_growth_updates",
	"look_cursor_traversal"]
const TRANSITIONS := ["order", "insert", "tie",
	"reorder"]
const VARIANTS := ["unordered", "ordered",
	"ascending", "descending", "tied", "reordered",
	"stable", "unstable", "no_order"]
const KINDS := ["total", "partial", "stable",
	"unstable", "none"]
const DIRECTIONS := ["ascending", "descending"]
const SUBJECT_KINDS := ["individual_tile",
	"z_level_row", "overlay_entry", "update_step",
	"traversal_position"]
const KEY_KINDS := ["coordinate", "z_level",
	"tile_type", "update_sequence",
	"traversal_position"]
const COMPARISON_RULES := ["numeric_key",
	"coordinate_lexicographic", "type_rank",
	"sequence_index"]
const TIE_BREAKS := ["stable_arrival",
	"subject_id", "coordinate", "held_tied"]
const INSERTION_RULES := ["sorted_position",
	"before_equals", "after_equals", "front",
	"back"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "ordered_subject",
	"ordering_key", "order_kind",
	"comparison_rule", "tie_break_rule",
	"insertion_position_rule",
	"reordering_trigger", "order_recording",
	"verify_id", "interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_order":
		return "no order rowed, so no " \
			+ transition + " is invented; " \
			+ "no-order distinct from " \
			+ "unordered, and the surface " \
			+ "prints its no-order row " \
			+ "explicitly"
	if variant == "unordered" \
			and transition in ["tie", "reorder"]:
		return "nothing ordered yet, so " \
			+ "nothing can " + transition \
			+ "; unordered distinct from " \
			+ "tied, reordered and no-order"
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
						+ "; unordered distinct "
						+ "ordered, ordered distinct "
						+ "ascending, ascending "
						+ "distinct descending, "
						+ "descending distinct tied, "
						+ "tied distinct reordered, "
						+ "reordered distinct stable, "
						+ "stable distinct unstable, "
						+ "unstable distinct no-order, "
						+ "tied distinct unordered",
					"outcome": variant,
					"ordered_subject":
						"individual tile, z-level "
						+ "row, overlay entry, update "
						+ "step or traversal "
						+ "position as rowed for "
						+ surface + "; absence stated "
						+ "in words, never assumed",
					"ordering_key":
						"coordinate, z-level, tile "
						+ "type, update sequence or "
						+ "traversal position as "
						+ "rowed; an order declared "
						+ "by an unrowed key refused, "
						+ "absence stated in words",
					"order_kind":
						"total, partial, stable, "
						+ "unstable or none as "
						+ "rowed, never a blended or "
						+ "unnamed kind",
					"comparison_rule":
						"rowed comparison rule "
						+ "deciding neighbours "
						+ "before the subject takes "
						+ "its place; ordering by "
						+ "arrival accident refused, "
						+ "measurement 36 cited",
					"tie_break_rule":
						"rowed tie-break rule; a "
						+ "tie broken without its "
						+ "rowed rule refused, tied "
						+ "tiles never presented "
						+ "unordered, failure 47 and "
						+ "absence 43 cited",
					"insertion_position_rule":
						"rowed insertion position "
						+ "rule; an overlay entry "
						+ "inserted at either end "
						+ "contrary to its rowed "
						+ "position refused, never "
						+ "silently covering or "
						+ "exposing neighbours",
					"reordering_trigger":
						"rowed reordering trigger "
						+ "stating what is kept, "
						+ "what is discarded and the "
						+ "point past which an "
						+ "element counts as tied "
						+ "rather than unordered; no "
						+ "invented classic trigger, "
						+ "synchronisation 68 and "
						+ "dependency 60 cited",
					"order_recording":
						"order, insert, tie and "
						+ "reorder events recorded "
						+ "where rowed, surviving "
						+ "save/load/transform/"
						+ "transfer and destruction "
						+ "as rowed, provenance 48 "
						+ "cited",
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
	return {"orderings": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, pid: String,
		surface: String, kind: String,
		direction: String, subject: String,
		subject_kind: String, key_kind: String,
		comparison_rule: String, tie_break: String,
		insertion_rule: String,
		reorder_trigger: String) -> Dictionary:
	if state["orderings"].has(pid):
		return _refuse("duplicate ordering id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed order kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_order(state, pid, surface)
	if direction not in DIRECTIONS:
		return _refuse("unrowed direction; "
			+ "ascending or descending only "
			+ "where rowed")
	if subject == "":
		return _refuse("ordered subject must be "
			+ "rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed ordered subject "
			+ "kind; subjects are rowed, "
			+ "never assumed")
	if key_kind not in KEY_KINDS:
		return _refuse("order declared by an "
			+ "unrowed key refused")
	if comparison_rule not in COMPARISON_RULES:
		return _refuse("unrowed comparison rule "
			+ "refused")
	if tie_break not in TIE_BREAKS:
		return _refuse("tie broken without its "
			+ "rowed rule refused")
	if insertion_rule not in INSERTION_RULES:
		return _refuse("unrowed insertion "
			+ "position rule refused")
	if reorder_trigger == "":
		return _refuse("reordering trigger must "
			+ "be rowed; absence stated, "
			+ "never blank")
	state["orderings"][pid] = {
		"id": pid, "surface": surface,
		"kind": kind, "direction": direction,
		"subject": subject,
		"subject_kind": subject_kind,
		"key_kind": key_kind,
		"comparison_rule": comparison_rule,
		"tie_break": tie_break,
		"insertion_rule": insertion_rule,
		"reorder_trigger": reorder_trigger,
		"elements": {}, "arrival": [],
		"sequence": [], "tied": [],
		"variant": "unordered",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unordered"}


static func define_no_order(state: Dictionary,
		pid: String, surface: String) -> Dictionary:
	if state["orderings"].has(pid):
		return _refuse("duplicate ordering id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["orderings"][pid] = {
		"id": pid, "surface": surface,
		"kind": "none", "direction": "ascending",
		"subject":
			"absent: no ordered subject rowed",
		"subject_kind": "individual_tile",
		"key_kind": "coordinate",
		"comparison_rule": "numeric_key",
		"tie_break": "held_tied",
		"insertion_rule": "sorted_position",
		"reorder_trigger":
			"absent: no trigger rowed",
		"elements": {}, "arrival": [],
		"sequence": [], "tied": [],
		"variant": "no_order",
		"events": ["no_order"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_order"}


static func _entry(state: Dictionary,
		pid: String) -> Dictionary:
	return state["orderings"].get(pid, {})


static func add_element(state: Dictionary,
		pid: String, element: String,
		key: int) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown ordering")
	if e["variant"] == "no_order":
		return _refuse("no order rowed; no "
			+ "element invented, no-order "
			+ "distinct from unordered")
	if element == "":
		return _refuse("element must be rowed; "
			+ "absence stated, never blank")
	if e["elements"].has(element):
		return _refuse("duplicate element")
	e["elements"][element] = key
	e["arrival"].append(element)
	e["events"].append("element:" + element)
	return {"ok": true, "outcome": e["variant"]}


static func _ties(e: Dictionary) -> Array:
	var by_key := {}
	for element in e["elements"]:
		var k := int(e["elements"][element])
		if not by_key.has(k):
			by_key[k] = []
		by_key[k].append(element)
	var tied: Array = []
	for k in by_key:
		if by_key[k].size() > 1:
			for element in by_key[k]:
				tied.append(element)
	return tied


static func _sorted(e: Dictionary) -> Array:
	var names: Array = e["arrival"].duplicate()
	var dir := 1
	if e["direction"] == "descending":
		dir = -1
	names.sort_custom(func(a, b):
		var ka := int(e["elements"][a]) * dir
		var kb := int(e["elements"][b]) * dir
		if ka != kb:
			return ka < kb
		match e["tie_break"]:
			"subject_id":
				return str(a) < str(b)
			"coordinate", "stable_arrival", \
					"held_tied":
				return e["arrival"].find(a) \
					< e["arrival"].find(b)
		return false)
	return names


static func order(state: Dictionary, pid: String,
		key_kind: String,
		direction: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown ordering")
	if e["variant"] == "no_order":
		return _refuse("no order rowed; no "
			+ "order invented")
	if key_kind != e["key_kind"]:
		return _refuse("order declared by an "
			+ "unrowed key refused")
	if direction != e["direction"]:
		return _refuse("direction invented "
			+ "contrary to rows refused; "
			+ "descending only where rowed")
	if e["elements"].is_empty():
		return _refuse("order without its rowed "
			+ "ordered subject refused")
	e["sequence"] = _sorted(e)
	e["tied"] = _ties(e)
	if not e["tied"].is_empty() \
			and e["tie_break"] == "held_tied":
		e["variant"] = "tied"
	elif e["kind"] == "partial":
		e["variant"] = "ordered"
	else:
		e["variant"] = e["direction"]
	e["events"].append("ordered")
	return {"ok": true, "outcome": e["variant"],
		"sequence": e["sequence"].duplicate(),
		"tied": e["tied"].duplicate()}


static func insert(state: Dictionary, pid: String,
		element: String, key: int,
		position: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown ordering")
	if e["variant"] == "no_order":
		return _refuse("no order rowed; no "
			+ "insertion invented")
	if position != e["insertion_rule"]:
		return _refuse("overlay entry inserted "
			+ "contrary to its rowed "
			+ "insertion position refused; "
			+ "never silently covering or "
			+ "exposing neighbours")
	var added := add_element(state, pid, element,
		key)
	if not added["ok"]:
		return added
	if e["sequence"].is_empty():
		e["sequence"] = [element]
	else:
		match e["insertion_rule"]:
			"front":
				e["sequence"].push_front(element)
			"back":
				e["sequence"].append(element)
			_:
				e["sequence"] = _sorted(e)
	e["tied"] = _ties(e)
	if not e["tied"].is_empty() \
			and e["tie_break"] == "held_tied":
		e["variant"] = "tied"
	e["events"].append("insert:" + element)
	return {"ok": true, "outcome": e["variant"],
		"sequence": e["sequence"].duplicate(),
		"position":
			e["sequence"].find(element)}


static func resolve_tie(state: Dictionary,
		pid: String,
		tie_break: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown ordering")
	if tie_break != e["tie_break"]:
		return _refuse("tie broken without its "
			+ "rowed rule refused; tied "
			+ "never presented unordered")
	if e["tied"].is_empty():
		return _refuse("no tied elements; tied "
			+ "distinct from unordered and "
			+ "no-order")
	if e["tie_break"] == "held_tied":
		e["events"].append("tie:held")
		return {"ok": true, "outcome": "tied",
			"tied": e["tied"].duplicate()}
	e["sequence"] = _sorted(e)
	e["variant"] = e["direction"]
	e["events"].append("tie:resolved")
	return {"ok": true, "outcome": e["variant"],
		"sequence": e["sequence"].duplicate()}


static func reorder(state: Dictionary,
		pid: String, trigger: String,
		changed: Dictionary) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown ordering")
	if e["variant"] in ["unordered", "no_order"]:
		return _refuse("nothing ordered to "
			+ "reorder; " + str(e["variant"])
			+ " distinct from reordered")
	if trigger != e["reorder_trigger"]:
		return _refuse("reorder on an unrowed "
			+ "trigger refused; no invented "
			+ "classic trigger")
	for element in changed:
		if not e["elements"].has(element):
			return _refuse("reorder of an "
				+ "unrowed element refused")
	var before: Array = e["sequence"].duplicate()
	for element in changed:
		e["elements"][element] = \
			int(changed[element])
	e["sequence"] = _sorted(e)
	e["tied"] = _ties(e)
	match e["kind"]:
		"stable":
			e["variant"] = "stable"
		"unstable":
			e["variant"] = "unstable"
		_:
			e["variant"] = "reordered"
	e["events"].append("reordered")
	return {"ok": true, "outcome": e["variant"],
		"before": before,
		"sequence": e["sequence"].duplicate()}


static func present_as(state: Dictionary,
		pid: String, variant: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown ordering")
	if variant != e["variant"]:
		return _refuse("presenting "
			+ str(e["variant"]) + " as "
			+ variant + " refused; variants "
			+ "are distinct, tied never "
			+ "unordered, reordered never "
			+ "stable, no-order never "
			+ "unordered")
	return {"ok": true, "outcome": variant}


static func save_state(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) -> Dictionary:
	if not saved.has("orderings"):
		return _refuse("saved state without "
			+ "orderings refused")
	for pid in saved["orderings"]:
		var e: Dictionary = saved["orderings"][pid]
		if e["surface"] not in SURFACES:
			return _refuse("forged unrowed "
				+ "surface refused")
		if e["kind"] not in KINDS:
			return _refuse("forged unrowed kind "
				+ "refused")
		if e["variant"] not in VARIANTS:
			return _refuse("forged unrowed "
				+ "variant refused")
		if e["variant"] == "no_order" \
				and (not e["elements"].is_empty()
				or not e["sequence"].is_empty()):
			return _refuse("forged no-order "
				+ "carrying an order refused; "
				+ "no-order never unordered")
		if e["variant"] == "unordered" \
				and not e["sequence"].is_empty():
			return _refuse("forged unordered "
				+ "carrying a sequence "
				+ "refused")
		if e["variant"] == "tied" \
				and e["tied"].is_empty():
			return _refuse("forged tied without "
				+ "tied elements refused; "
				+ "tied never unordered")
		if e["variant"] in ["stable"] \
				and e["kind"] != "stable":
			return _refuse("forged reordered "
				+ "presented stable refused")
		if e["variant"] in ["unstable"] \
				and e["kind"] != "unstable":
			return _refuse("forged unstable "
				+ "without unstable kind "
				+ "refused")
		var seen := {}
		for element in e["sequence"]:
			if seen.has(element):
				return _refuse("forged "
					+ "duplicate in sequence "
					+ "refused")
			seen[element] = true
			if not e["elements"].has(element):
				return _refuse("forged "
					+ "sequence element outside "
					+ "the ordered subject "
					+ "refused")
		if e["variant"] in ["ascending",
				"descending", "ordered",
				"reordered", "stable",
				"unstable"] \
				and seen.size() \
					!= e["elements"].size():
			return _refuse("forged sequence "
				+ "dropping elements refused")
		if e["variant"] == "descending":
			for i in range(e["sequence"].size()
					- 1):
				if int(e["elements"][
						e["sequence"][i]]) \
						< int(e["elements"][
						e["sequence"][i + 1]]):
					return _refuse("forged "
						+ "descending invented "
						+ "contrary to rows "
						+ "refused")
		if e["verify_id"] != VERIFY_ID:
			return _refuse("forged verify id "
				+ "refused")
	return {"ok": true, "state": saved}
