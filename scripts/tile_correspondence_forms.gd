extends RefCounted
## Prompt 2.34: tile correspondence forms. Sole
## owner of mapped pair, mapping kind, key,
## totality, collision, inverse lookup, drift
## and reconciliation for tiles. Host Prompt 2.33
## cited, restated none. Template Prompt 70.57
## cited, never redefined; registers
## 140.42/444.39 by label only; identity 37/58,
## precedence 35, aggregation 46, absence 43,
## provenance 48, selection 50, authority 52,
## capacity 56, reversibility 57,
## representation 59, dependency 60, custody 61
## cited. All rows interim, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-62-01-F16-2-34-correspondence.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only COMBAT_CHARGE_COLLISION
## announcement token and a zoom comment using
## "corresponds"; no mapped pair, kind, key,
## totality, collision, inverse, drift,
## reconciliation or recording rule is claimed,
## tokens not generalised.

const VERIFY_ID := \
	"VERIFY-62-01-F16-2-34-correspondence"
const SURFACES := ["tile_rendering",
	"look_cursor_inspection",
	"designation_placement_removal",
	"digging_construction",
	"fluid_vegetation_change",
	"z_level_movement"]
const TRANSITIONS := ["map", "remap", "unmap",
	"reconcile"]
const FORMS := ["mapped_pair", "mapping_kind",
	"mapping_key", "totality_coverage",
	"collision_ambiguity", "inverse_lookup",
	"drift_desync", "reconciliation_repair",
	"mapping_recording"]
const VARIANTS := ["mapped", "unmapped",
	"partially_mapped", "colliding", "ambiguous",
	"drifted", "desynced", "reconciled",
	"orphaned", "no_mapping"]
const KINDS := ["one_to_one", "one_to_many",
	"many_to_one", "many_to_many", "partial"]
const KEYS := ["id", "name", "position", "index",
	"designation"]
const TOTALITIES := ["total", "partial_coverage",
	"optional"]
const DISPLAY_PRECEDENCE := ["unit", "item",
	"building", "feature", "terrain"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "form", "variant",
	"impossible", "reason", "rule", "outcome",
	"mapped_pair", "mapping_kind",
	"mapping_key", "totality_coverage",
	"collision_ambiguity", "inverse_lookup",
	"drift_desync", "reconciliation_repair",
	"mapping_recording", "tile_state",
	"identities", "decided_by", "decided_when",
	"audit_record", "persistence",
	"unknown_representation",
	"feedback_surface", "verify_id",
	"interim_label"]


static func _impossible(form: String,
		variant: String) -> String:
	if variant == "no_mapping" and form in [
			"mapping_kind", "mapping_key",
			"collision_ambiguity",
			"inverse_lookup", "drift_desync",
			"reconciliation_repair"]:
		return "no mapping rowed, so no kind, " \
			+ "key, collision, inverse, drift " \
			+ "or repair is invented; " \
			+ "no-mapping distinct from " \
			+ "unmapped, orphaned and merely " \
			+ "unrecorded"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for transition in TRANSITIONS:
			for form in FORMS:
				for variant in VARIANTS:
					var reason := _impossible(
						form, variant)
					if reason != "":
						impossible += 1
					rows.append({
						"id": surface + "/"
							+ transition + "/"
							+ form + "/"
							+ variant,
						"surface": surface,
						"transition": transition,
						"form": form,
						"variant": variant,
						"impossible":
							reason != "",
						"reason": reason,
						"rule": "interim rule for "
							+ form + " on "
							+ surface + " via "
							+ transition
							+ "; mapped distinct "
							+ "partially-mapped, "
							+ "unmapped distinct "
							+ "no-mapping, "
							+ "colliding distinct "
							+ "ambiguous, drifted "
							+ "distinct desynced, "
							+ "reconciled distinct "
							+ "orphaned",
						"outcome": variant,
						"mapped_pair":
							"source side and "
							+ "target side named "
							+ "with direction, or "
							+ "absent in words",
						"mapping_kind":
							"one-to-one, "
							+ "one-to-many, "
							+ "many-to-one, "
							+ "many-to-many or "
							+ "partial, or absent "
							+ "in words",
						"mapping_key":
							"id, name, position "
							+ "(x, y and z), index "
							+ "or designation key, "
							+ "or absent in words",
						"totality_coverage":
							"total, partial "
							+ "coverage or "
							+ "optional; partial "
							+ "never presented "
							+ "total",
						"collision_ambiguity":
							"collision or "
							+ "ambiguity detected, "
							+ "ordered and resolved "
							+ "by rowed precedence, "
							+ "never silently",
						"inverse_lookup":
							"inverse defined and "
							+ "agreeing with "
							+ "forward mapping, or "
							+ "undefined in words",
						"drift_desync":
							"drift or desync "
							+ "trigger named "
							+ "(rename, move, "
							+ "split, merge, "
							+ "destroy, "
							+ "regenerate), "
							+ "detected, never "
							+ "presented reconciled",
						"reconciliation_repair":
							"detection, granted "
							+ "repairer and rowed "
							+ "scope only; repair "
							+ "beyond rowed sides "
							+ "refused",
						"mapping_recording":
							"map, remap, "
							+ "collision, drift and "
							+ "repair events "
							+ "recorded with "
							+ "survival across "
							+ "save/load and side "
							+ "destruction stated",
						"tile_state":
							"coordinate, z-level, "
							+ "terrain, feature, "
							+ "building, unit, "
							+ "item, glyph, "
							+ "designation and "
							+ "successor tile state "
							+ "named; contents "
							+ "separated from the "
							+ "single displayed "
							+ "glyph occupant",
						"identities":
							"source and target "
							+ "identities cited "
							+ "(identity 37/58, "
							+ "custody 61)",
						"decided_by":
							"rowed precedence and "
							+ "selection (35/50), "
							+ "granted repairer "
							+ "(authority 52)",
						"decided_when":
							"at map, remap, unmap "
							+ "or reconcile "
							+ "transition tick",
						"audit_record":
							"event appended, "
							+ "never erased",
						"persistence":
							"tuple preserved "
							+ "across save, load, "
							+ "transform and "
							+ "transfer or "
							+ "recomputation point "
							+ "printed",
						"unknown_representation":
							"unmapped, orphaned "
							+ "and no-mapping "
							+ "printed explicitly, "
							+ "never as mapped",
						"feedback_surface":
							"source, target, kind, "
							+ "key, coverage, "
							+ "collision/drift flag "
							+ "and successor "
							+ "mapping shown "
							+ "keyboard-first, "
							+ "ASCII/CP437, 8x12, "
							+ "black, 80x25",
						"verify_id": VERIFY_ID,
						"interim_label":
							"interim "
							+ "project-chosen "
							+ "non-classic",
					})
	return {"rows": rows,
		"impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		if seen.has(row["id"]):
			errors.append("dup " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) or (
					str(row[field]) == ""
					and field != "reason"):
				errors.append("missing "
					+ field + " " + row["id"])
		if row["verify_id"] != VERIFY_ID:
			errors.append("verify " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors,
		"rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"mappings": {}, "contents": {},
		"display": {}, "events": []}


static func _record(s: Dictionary, event: String,
		id: String) -> void:
	s["events"].append(event + ":" + id)


static func define(s: Dictionary, id: String,
		surface: String, source: String,
		target: String, kind: String,
		key: String, totality: String) -> Dictionary:
	if surface not in SURFACES:
		return {"ok": false,
			"reason": "unrowed surface"}
	if kind not in KINDS:
		return {"ok": false,
			"reason": "unrowed mapping kind"}
	if key not in KEYS:
		return {"ok": false,
			"reason": "unrowed mapping key"}
	if totality not in TOTALITIES:
		return {"ok": false,
			"reason": "unrowed totality"}
	if s["mappings"].has(id):
		return {"ok": false,
			"reason": "duplicate mapping id"}
	# Collision contrary to rows: a one-to-one
	# source mapped to a second target, or a
	# one-to-one target claimed by a second
	# source, is refused and recorded colliding
	# on the existing row, never resolved
	# silently.
	for other_id in s["mappings"]:
		var o: Dictionary = s["mappings"][other_id]
		if o["variant"] in ["orphaned",
				"no_mapping", "unmapped"]:
			continue
		if kind == "one_to_one" \
				and o["source"] == source \
				and o["target"] != target:
			o["variant"] = "colliding"
			_record(s, "collision", other_id)
			return {"ok": false,
				"reason": "source already "
					+ "mapped one-to-one to "
					+ "another target"}
		if kind == "one_to_one" \
				and o["target"] == target \
				and o["source"] != source:
			o["variant"] = "colliding"
			_record(s, "collision", other_id)
			return {"ok": false,
				"reason": "target already "
					+ "claimed one-to-one by "
					+ "another source"}
	var variant := "mapped"
	if kind == "partial" \
			or totality == "partial_coverage":
		variant = "partially_mapped"
	s["mappings"][id] = {
		"surface": surface, "source": source,
		"target": target, "kind": kind,
		"key": key, "totality": totality,
		"variant": variant,
		"repairers": ["granted_repairer"],
	}
	_record(s, "map", id)
	return {"ok": true, "outcome": variant}


static func define_no_mapping(s: Dictionary,
		id: String, surface: String,
		source: String) -> Dictionary:
	if surface not in SURFACES \
			or s["mappings"].has(id):
		return {"ok": false,
			"reason": "unrowed surface or dup"}
	s["mappings"][id] = {"surface": surface,
		"source": source, "target": "",
		"kind": "", "key": "", "totality": "",
		"variant": "no_mapping",
		"repairers": []}
	_record(s, "no_mapping", id)
	return {"ok": true, "outcome": "no_mapping"}


static func forward(s: Dictionary,
		source: String) -> Array:
	var out: Array = []
	for id in s["mappings"]:
		var m: Dictionary = s["mappings"][id]
		if m["source"] == source and m["variant"] \
				in ["mapped", "partially_mapped",
					"reconciled"]:
			out.append(m["target"])
	return out


static func inverse(s: Dictionary,
		target: String) -> Array:
	var out: Array = []
	for id in s["mappings"]:
		var m: Dictionary = s["mappings"][id]
		if m["target"] == target and m["variant"] \
				in ["mapped", "partially_mapped",
					"reconciled"]:
			out.append(m["source"])
	return out


static func inverse_agrees(s: Dictionary) -> bool:
	for id in s["mappings"]:
		var m: Dictionary = s["mappings"][id]
		if m["variant"] in ["mapped",
				"partially_mapped", "reconciled"]:
			if m["source"] not in inverse(
					s, m["target"]):
				return false
			if m["target"] not in forward(
					s, m["source"]):
				return false
	return true


static func coverage(s: Dictionary,
		sources: Array) -> Dictionary:
	var mapped := 0
	for source in sources:
		if not forward(s, source).is_empty():
			mapped += 1
	return {"mapped": mapped,
		"total": sources.size(),
		"is_total": mapped == sources.size()}


static func present_as_total(s: Dictionary,
		sources: Array) -> Dictionary:
	var c := coverage(s, sources)
	if not c["is_total"]:
		return {"ok": false,
			"reason": "partial coverage "
				+ "presented as total refused"}
	return {"ok": true, "outcome": "total"}


static func remap(s: Dictionary, id: String,
		new_target: String) -> Dictionary:
	if not s["mappings"].has(id):
		return {"ok": false, "reason": "unknown"}
	var m: Dictionary = s["mappings"][id]
	if m["variant"] in ["no_mapping", "orphaned"]:
		return {"ok": false,
			"reason": "remap of no-mapping or "
				+ "orphaned refused; reconcile "
				+ "or define anew"}
	m["target"] = new_target
	m["variant"] = "mapped" if m["kind"] \
		!= "partial" else "partially_mapped"
	_record(s, "remap", id)
	return {"ok": true, "outcome": m["variant"]}


static func unmap(s: Dictionary,
		id: String) -> Dictionary:
	if not s["mappings"].has(id):
		return {"ok": false, "reason": "unknown"}
	var m: Dictionary = s["mappings"][id]
	if m["totality"] == "total":
		return {"ok": false,
			"reason": "unmapping a total-rowed "
				+ "source refused"}
	m["variant"] = "unmapped"
	_record(s, "unmap", id)
	return {"ok": true, "outcome": "unmapped"}


static func drift(s: Dictionary, id: String,
		trigger: String) -> Dictionary:
	if trigger not in ["rename", "move", "split",
			"merge", "destroy", "regenerate",
			"contents_moved",
			"terrain_changed"]:
		return {"ok": false,
			"reason": "unrowed drift trigger"}
	if not s["mappings"].has(id):
		return {"ok": false, "reason": "unknown"}
	var m: Dictionary = s["mappings"][id]
	if m["variant"] == "no_mapping":
		return {"ok": false,
			"reason": "no-mapping cannot drift"}
	if trigger == "destroy":
		m["variant"] = "orphaned"
		_record(s, "orphan", id)
		return {"ok": true,
			"outcome": "orphaned"}
	m["variant"] = "drifted" if trigger in [
		"rename", "move", "contents_moved"] \
		else "desynced"
	_record(s, "drift", id)
	return {"ok": true, "outcome": m["variant"]}


static func detect_drift(s: Dictionary) -> Array:
	var out: Array = []
	for id in s["mappings"]:
		if s["mappings"][id]["variant"] in [
				"drifted", "desynced",
				"colliding", "ambiguous",
				"orphaned"]:
			out.append(id)
	return out


static func reconcile(s: Dictionary, id: String,
		actor: String, scope: Array,
		new_target: String = "") -> Dictionary:
	if not s["mappings"].has(id):
		return {"ok": false, "reason": "unknown"}
	var m: Dictionary = s["mappings"][id]
	if actor not in m["repairers"]:
		return {"ok": false,
			"reason": "repair by ungranted "
				+ "actor refused"}
	if id not in scope:
		return {"ok": false,
			"reason": "repair beyond rowed "
				+ "sides refused"}
	if m["variant"] not in ["drifted", "desynced",
			"colliding", "ambiguous",
			"orphaned"]:
		return {"ok": false,
			"reason": "reconcile of undrifted "
				+ "mapping refused"}
	if new_target != "":
		m["target"] = new_target
	m["variant"] = "reconciled"
	_record(s, "reconcile", id)
	return {"ok": true, "outcome": "reconciled"}


## Occupancy is many-to-many: contents are kept
## whole; the single glyph shows the rowed
## precedence occupant without deleting others.
static func set_contents(s: Dictionary,
		tile: String, occupants: Array) -> void:
	s["contents"][tile] = occupants.duplicate(true)
	_refresh_display(s, tile)


static func _refresh_display(s: Dictionary,
		tile: String) -> void:
	var best := ""
	var best_rank := 99
	for occ in s["contents"].get(tile, []):
		var rank := DISPLAY_PRECEDENCE.find(
			occ["kind"])
		if rank >= 0 and rank < best_rank:
			best_rank = rank
			best = occ["name"]
	s["display"][tile] = best


static func move_occupant_off(s: Dictionary,
		tile: String, name: String) -> Dictionary:
	var kept: Array = []
	for occ in s["contents"].get(tile, []):
		if occ["name"] != name:
			kept.append(occ)
	s["contents"][tile] = kept
	_refresh_display(s, tile)
	_record(s, "contents_moved", tile)
	return {"ok": true,
		"display": s["display"][tile],
		"remaining": kept.size()}


static func hazard_claim(claim: String) -> Dictionary:
	if claim in [
			"glyph_advertises_departed_occupant",
			"two_designations_one_tile_silent",
			"orphaned_designation_as_mapped",
			"source_two_targets_contrary_rows",
			"source_none_where_rowed",
			"inverse_disagrees_forward",
			"drift_undetected",
			"repair_beyond_rowed_sides",
			"repair_ungranted_actor",
			"partial_as_total",
			"colliding_as_resolved",
			"ambiguous_as_resolved",
			"drifted_as_reconciled",
			"desynced_as_reconciled",
			"unmapped_as_mapped",
			"no_mapping_as_mapped",
			"contents_deleted_by_display",
			"same_xy_adjacent_z_conflated"]:
		return {"ok": false,
			"reason": "hazard refused interim, "
				+ VERIFY_ID}
	return {"ok": true}


static func export_state(s: Dictionary) -> Dictionary:
	return s.duplicate(true)


static func import_state(data: Dictionary) -> Dictionary:
	if not data.has("mappings"):
		return {"ok": false, "reason": "truncated"}
	var s := data.duplicate(true)
	for id in s["mappings"]:
		var m: Dictionary = s["mappings"][id]
		if m["variant"] not in VARIANTS:
			return {"ok": false,
				"reason": "forged variant"}
		if m["variant"] == "no_mapping" and (
				m["target"] != "" \
				or m["kind"] != ""):
			return {"ok": false,
				"reason": "forged no-mapping "
					+ "carrying target or kind"}
		if m["variant"] in ["mapped",
				"partially_mapped",
				"reconciled"] \
				and m["target"] == "":
			return {"ok": false,
				"reason": "forged mapped with "
					+ "no target"}
		if m["variant"] == "partially_mapped" \
				and m["totality"] == "total":
			return {"ok": false,
				"reason": "forged partial "
					+ "presented total"}
	# One-to-one double mapping in a save is a
	# forged collision, never loaded resolved.
	var seen_source := {}
	for id in s["mappings"]:
		var m: Dictionary = s["mappings"][id]
		if m["kind"] == "one_to_one" \
				and m["variant"] in ["mapped",
					"reconciled"]:
			if seen_source.has(m["source"]) \
					and seen_source[m["source"]] \
						!= m["target"]:
				return {"ok": false,
					"reason": "forged source "
						+ "mapped to two "
						+ "targets"}
			seen_source[m["source"]] = m["target"]
	if not inverse_agrees(s):
		return {"ok": false,
			"reason": "forged inverse "
				+ "disagreeing with forward"}
	return {"ok": true, "state": s}
