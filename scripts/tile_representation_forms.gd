extends RefCounted
## Prompt 2.31: tile representation forms. Sole
## owner of tile glyph/colour encoding, material/
## designation notation, look display and stored
## tile record. Host Prompt 2.30 cited, restated
## none. Template Prompt 70.54 cited, never
## redefined; registers 140.39/444.36 by label
## only; subject identity round 58/knowledge
## round 40, medium/form glyph/palette/tileset
## neighbours 4.1-4.9/5.1-5.7/24.3-24.24,
## encoding measurement round 36/equivalence
## round 49, notation parser/syntax neighbours
## 1.3/22.1/27.2/28.12/31.6/52.2, canonical
## equivalence/identity, fidelity knowledge/
## equivalence, parsing provenance round 48/
## failure, display-vs-stored knowledge/
## persistence, versioning provenance/persistence,
## recording provenance/persistence cited. All
## rows interim, project-chosen, non-classic,
## PARTIAL naming
## VERIFY-59-01-F16-2-31-representation.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only FONT/FULLFONT/
## GRAPHICS_FONT curses sheets, SKY/TRACK_*
## glyph tokens, VARIED_GROUND_TILES,
## ENGRAVINGS_START_OBSCURED, SHOW_FLOW_AMOUNTS,
## colors.txt display colours and D_LOOK/
## DESIGNATE_* binds; no tile glyph/colour
## encoding, shared-glyph ambiguity, look-text
## fidelity, display-vs-stored or legacy tile
## record decoding/migration rule is claimed,
## tokens not generalised.

const VERIFY_ID := \
	"VERIFY-59-01-F16-2-31-representation"
const CURRENT_VERSION := 2
const SURFACES := ["digging",
	"building_collapse",
	"designation_placement_removal",
	"tile_inspection_look_display",
	"tile_persistence_save_load"]
const FORMS := ["represented_subject",
	"representation_medium_form",
	"encoding_scheme", "notation_syntax",
	"canonical_form", "fidelity_loss_ambiguity",
	"parsing_decoding",
	"display_vs_stored_divergence",
	"format_versioning_migration",
	"representation_recording"]
const VARIANTS := ["exact", "approximate",
	"lossy", "ambiguous", "unparseable",
	"display_only", "stored_only", "migrated",
	"legacy", "no_representation"]
const REQUIRED_FIELDS := ["id", "surface",
	"form", "variant", "impossible", "reason",
	"represented_subject",
	"representation_medium_form",
	"encoding_scheme", "notation_syntax",
	"canonical_form", "fidelity_loss_ambiguity",
	"parsing_decoding",
	"display_vs_stored_divergence",
	"format_versioning_migration",
	"representation_recording", "identities",
	"decided_by", "decided_when",
	"audit_record", "persistence",
	"unknown_representation",
	"feedback_surface", "verify_id",
	"interim_label"]


static func _impossible(surface: String,
		form: String, variant: String) -> String:
	if variant == "no_representation" and form in [
			"representation_medium_form",
			"encoding_scheme", "notation_syntax",
			"canonical_form", "parsing_decoding",
			"format_versioning_migration"]:
		return "no representation rowed, so no " \
			+ "glyph, text, number, colour, " \
			+ "sound or record is invented; " \
			+ "no-representation distinct " \
			+ "from unparseable and legacy"
	if variant == "unparseable" \
			and form == "canonical_form":
		return "an unparseable form has no " \
			+ "canonical parse; rejection " \
			+ "recorded separately, never " \
			+ "silently canonicalised"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var reason := _impossible(surface,
					form, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + form
						+ "/" + variant,
					"surface": surface,
					"form": form,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"represented_subject":
						"tile terrain/material/"
						+ "construction/"
						+ "designation/fluid/"
						+ "occupancy subject "
						+ "named, or no subject "
						+ "in words",
					"representation_medium_form":
						"glyph/icon/text/number/"
						+ "colour/sound/record "
						+ "medium named, or no "
						+ "medium-form in words; "
						+ "designation notation "
						+ "never identical to "
						+ "the construction it "
						+ "targets",
					"encoding_scheme":
						"glyph/colour encoding "
						+ "for terrain/material/"
						+ "construction/"
						+ "designation/fluid/"
						+ "occupancy rowed, or "
						+ "no encoding in words; "
						+ "shared glyph covering "
						+ "several states rowed "
						+ "ambiguous, never "
						+ "silently resolved",
					"notation_syntax":
						"designation/material "
						+ "notation and syntax, "
						+ "overlapping "
						+ "designations encoded "
						+ "distinctly, or no "
						+ "notation in words",
					"canonical_form":
						"canonical stored tile "
						+ "record form rowed, or "
						+ "no canonical-form in "
						+ "words; rendering "
						+ "regenerated from "
						+ "stored state without "
						+ "inventing distinctions",
					"fidelity_loss_ambiguity":
						"exact/approximate/lossy/"
						+ "ambiguous fidelity "
						+ "stated, look text "
						+ "abbreviation/rounding "
						+ "named, or no fidelity "
						+ "ruling in words; "
						+ "approximate/lossy "
						+ "never presented exact",
					"parsing_decoding":
						"parse/decode ruling and "
						+ "reader named, "
						+ "unparseable rejected, "
						+ "display-only never "
						+ "parsed as stored "
						+ "state, or no parse "
						+ "ruling in words",
					"display_vs_stored_divergence":
						"displayed designation/"
						+ "look text against "
						+ "stored record, stale "
						+ "rendering under change "
						+ "marked stale never "
						+ "presented current, "
						+ "display-only distinct "
						+ "stored-only, or no "
						+ "display-stored ruling "
						+ "in words",
					"format_versioning_migration":
						"stored encoding version "
						+ "stamp, legacy decode "
						+ "under legacy rules, "
						+ "explicit migration "
						+ "preserving material, "
						+ "migrated distinct "
						+ "legacy, re-migration "
						+ "and silent upgrade/"
						+ "downgrade refused, or "
						+ "no version ruling in "
						+ "words",
					"representation_recording":
						"subject/medium/encoding/"
						+ "version/actor/reader/"
						+ "event/tick record "
						+ "kept, or no record "
						+ "in words",
					"identities": "tile/terrain/"
						+ "material/construction/"
						+ "designation/fluid/"
						+ "occupancy/glyph/"
						+ "colour/look-panel-row/"
						+ "stored-tile-record "
						+ "identities",
					"decided_by": "named actor/"
						+ "reader at encode/"
						+ "render/parse/migrate "
						+ "time",
					"decided_when": "at digging, "
						+ "building, collapse, "
						+ "designating, removing, "
						+ "inspecting, encoding, "
						+ "rendering, parsing, "
						+ "saving, loading or "
						+ "migrating",
					"audit_record": "subject/"
						+ "medium/encoding/"
						+ "version/event/actor/"
						+ "reader/tick/reporter/"
						+ "observers kept",
					"persistence": "tuple verbatim "
						+ "across encode/render/"
						+ "parse/save/migrate, or "
						+ "printed recomputation",
					"unknown_representation":
						"unmapped form never "
						+ "shown exact, resolved "
						+ "or current",
					"feedback_surface": "tile/"
						+ "glyph/colour/text form/"
						+ "material/designation/"
						+ "fluid state/stored "
						+ "record/state where "
						+ "rowed; interim never "
						+ "classic, approximate/"
						+ "lossy never exact, "
						+ "ambiguous never "
						+ "silently resolved, "
						+ "display-only never "
						+ "stored state",
					"verify_id": VERIFY_ID,
					"interim_label": "interim "
						+ "project-chosen "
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
			if not row.has(field) \
					or str(row[field]) == "":
				if field == "reason" \
						and not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"rows": c["rows"].size(),
		"impossible": c["impossible"],
		"errors": errors}


# Registry: {records:{id:rec}, audit:[], seq}
# rec: surface, subject{}, state, glyph, colour,
# look_text, stored, version, source_version,
# readings[], resolved, lossy, stale,
# look_current, designations[],
# construction_glyph, construction_colour,
# designation_glyph, designation_colour
static func new_state() -> Dictionary:
	return {"records": {}, "audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func _rec(state: Dictionary,
		id: String) -> Dictionary:
	if not state["records"].has(id):
		return {}
	return state["records"][id]


static func _refused(reason: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": reason}


static func define(state: Dictionary, id: String,
		surface: String, subject: Dictionary,
		variant: String, glyph: String,
		colour: String, look_text: String,
		stored: String, version: int,
		opts: Dictionary, tick: int) -> Dictionary:
	if not surface in SURFACES:
		return _refused("unrowed surface")
	if not variant in VARIANTS:
		return _refused("unrowed variant")
	if state["records"].has(id):
		return _refused("duplicate record id")
	var readings: Array = opts.get("readings", [])
	if variant == "no_representation":
		if glyph != "" or colour != "" \
				or look_text != "" or stored != "":
			return _refused("no-representation "
				+ "carrying glyph/colour/text/"
				+ "record refused")
	elif variant == "display_only":
		if stored != "":
			return _refused("display-only "
				+ "carrying stored record refused")
		if glyph == "" and look_text == "":
			return _refused("display-only with "
				+ "nothing displayed refused")
	elif variant == "stored_only":
		if glyph != "" or look_text != "":
			return _refused("stored-only "
				+ "carrying display form refused")
		if stored == "":
			return _refused("stored-only with "
				+ "no stored record refused")
	elif variant == "ambiguous":
		if readings.size() < 2:
			return _refused("ambiguous form "
				+ "needs at least two readings; "
				+ "one reading is not ambiguous")
	elif variant == "legacy":
		if version >= CURRENT_VERSION:
			return _refused("legacy record at "
				+ "current version refused; "
				+ "legacy distinct migrated")
	elif variant == "migrated":
		if version != CURRENT_VERSION \
				or int(opts.get("source_version",
					CURRENT_VERSION)) \
					>= CURRENT_VERSION:
			return _refused("migrated record "
				+ "needs current version from "
				+ "a legacy source version")
	elif variant == "exact":
		if glyph == "" or stored == "":
			return _refused("exact form needs "
				+ "glyph and stored record")
		if bool(opts.get("lossy", false)):
			return _refused("exact form "
				+ "carrying loss refused")
	var rec := {"id": id, "surface": surface,
		"subject": subject.duplicate(true),
		"state": variant, "glyph": glyph,
		"colour": colour, "look_text": look_text,
		"stored": stored, "version": version,
		"source_version": int(opts.get(
			"source_version", version)),
		"readings": readings.duplicate(),
		"resolved": false,
		"resolution_evidence": "",
		"lossy": variant in ["lossy",
			"approximate"]
			or bool(opts.get("lossy", false)),
		"stale": false,
		"look_current": look_text != "",
		"designations": [],
		"construction_glyph": str(opts.get(
			"construction_glyph", "")),
		"construction_colour": str(opts.get(
			"construction_colour", "")),
		"designation_glyph": "",
		"designation_colour": "",
		"created_tick": tick}
	state["records"][id] = rec
	_audit(state, {"act": "define", "id": id,
		"surface": surface, "tick": tick,
		"outcome": variant})
	return {"ok": true, "outcome": variant}


static func encode(state: Dictionary, id: String,
		actor: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or actor == "" \
			or actor == "unknown":
		return _refused("no record or unnamed actor")
	if r["state"] == "no_representation":
		return _refused("no-representation "
			+ "cannot be encoded")
	if r["state"] == "display_only":
		return _refused("display-only form "
			+ "written to stored state refused")
	if r["state"] == "unparseable":
		return _refused("unparseable form "
			+ "cannot be re-encoded exact")
	var s: Dictionary = r["subject"]
	r["stored"] = "v%d|%s|%s|%s|%s|%s|%s" % [
		CURRENT_VERSION, s.get("terrain", ""),
		s.get("material", ""),
		s.get("construction", ""),
		s.get("designation", ""),
		str(s.get("fluid_depth", 0)),
		s.get("occupancy", "")]
	r["version"] = CURRENT_VERSION
	_audit(state, {"act": "encode", "id": id,
		"actor": actor, "tick": tick,
		"outcome": r["state"]})
	return {"ok": true, "outcome": r["state"],
		"stored": r["stored"],
		"readings": r["readings"].duplicate()}


static func render(state: Dictionary, id: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return _refused("no such record")
	if r["state"] == "stored_only":
		return _refused("stored-only form "
			+ "displayed refused")
	if r["state"] == "no_representation":
		return _refused("no-representation "
			+ "carrying a glyph refused")
	# Hazard repaired: stale look text is marked
	# stale, never presented as current.
	_audit(state, {"act": "render", "id": id,
		"tick": tick, "outcome": r["state"],
		"stale": r["stale"]})
	return {"ok": true, "outcome": r["state"],
		"glyph": r["glyph"], "colour": r["colour"],
		"look_text": r["look_text"],
		"stale": r["stale"],
		"look_current": r["look_current"]
			and not r["stale"],
		"readings": r["readings"].duplicate()}


static func update_subject(state: Dictionary,
		id: String, changes: Dictionary,
		actor: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or actor == "":
		return _refused("no record or unnamed actor")
	for k in changes:
		r["subject"][k] = changes[k]
	if r["look_text"] != "":
		r["stale"] = true
		r["look_current"] = false
	_audit(state, {"act": "update_subject",
		"id": id, "actor": actor, "tick": tick,
		"outcome": "stale" if r["stale"]
			else r["state"]})
	return {"ok": true,
		"outcome": "stale" if r["stale"]
			else r["state"], "stale": r["stale"]}


static func refresh_look(state: Dictionary,
		id: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() \
			or r["state"] in ["stored_only",
				"no_representation"]:
		return _refused("no displayable record")
	var s: Dictionary = r["subject"]
	r["look_text"] = "%s %s %s fluid %s %s" % [
		s.get("material", ""), s.get("terrain", ""),
		s.get("construction", ""),
		str(s.get("fluid_depth", 0)),
		s.get("occupancy", "")]
	r["stale"] = false
	r["look_current"] = true
	_audit(state, {"act": "refresh_look",
		"id": id, "tick": tick,
		"outcome": r["state"]})
	return {"ok": true, "outcome": r["state"],
		"look_text": r["look_text"],
		"stale": false}


static func parse(state: Dictionary, id: String,
		reader: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or reader == "" \
			or reader == "unknown":
		return _refused("no record or unnamed reader")
	if r["state"] == "unparseable":
		return _refused("unparseable form "
			+ "accepted refused")
	if r["state"] == "display_only":
		return _refused("display-only form "
			+ "parsed as stored state refused")
	if r["state"] == "no_representation":
		return _refused("no-representation "
			+ "parsed refused")
	# Ambiguous: readings returned unresolved,
	# never silently resolved to one reading.
	# Legacy: read under legacy rules only,
	# never silently upgraded.
	_audit(state, {"act": "parse", "id": id,
		"reader": reader, "tick": tick,
		"outcome": r["state"]})
	return {"ok": true, "outcome": r["state"],
		"readings": r["readings"].duplicate(),
		"resolved": r["resolved"],
		"version": r["version"],
		"material": r["subject"].get(
			"material", "")}


static func resolve_ambiguous(state: Dictionary,
		id: String, reading: String,
		evidence: String, tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or r["state"] != "ambiguous":
		return _refused("no ambiguous record")
	if evidence == "" or evidence == "unknown":
		return _refused("ambiguous form silently "
			+ "resolved without named "
			+ "disambiguating evidence refused")
	if not reading in r["readings"]:
		return _refused("reading not among the "
			+ "rowed ambiguous readings")
	r["resolved"] = true
	r["resolution_evidence"] = evidence
	r["subject"]["material"] = reading
	_audit(state, {"act": "resolve", "id": id,
		"evidence": evidence, "tick": tick,
		"outcome": "ambiguous"})
	return {"ok": true, "outcome": "ambiguous",
		"reading": reading, "resolved": true}


static func claim_exact(state: Dictionary,
		id: String) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return _refused("no such record")
	if r["state"] != "exact" or bool(r["lossy"]):
		return _refused("approximate/lossy/"
			+ "ambiguous form presented as "
			+ "exact refused")
	return {"ok": true, "outcome": "exact"}


static func set_designation(state: Dictionary,
		id: String, designation: String,
		glyph: String, colour: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or designation == "":
		return _refused("no record or unnamed "
			+ "designation")
	# Hazard repaired: designation notation never
	# rendered identically to the construction it
	# targets.
	if glyph != "" \
			and glyph == r["construction_glyph"] \
			and colour \
				== r["construction_colour"]:
		return _refused("designation notation "
			+ "identical to targeted "
			+ "construction refused")
	if not designation in r["designations"]:
		r["designations"].append(designation)
	r["designation_glyph"] = glyph
	r["designation_colour"] = colour
	r["subject"]["designation"] = \
		"+".join(r["designations"])
	_audit(state, {"act": "designate", "id": id,
		"designation": designation,
		"tick": tick, "outcome": r["state"]})
	return {"ok": true, "outcome": r["state"],
		"designations":
			r["designations"].duplicate()}


static func migrate(state: Dictionary, id: String,
		actor: String, claimed_material: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or actor == "" \
			or actor == "unknown":
		return _refused("no record or unnamed actor")
	if r["state"] == "migrated":
		return _refused("re-encoding an already "
			+ "migrated form refused")
	if r["state"] != "legacy":
		return _refused("only a legacy record "
			+ "migrates; silent upgrade refused")
	# Hazard repaired: legacy record never decoded
	# into the wrong material.
	if claimed_material != "" and claimed_material \
			!= str(r["subject"].get(
				"material", "")):
		return _refused("legacy tile record "
			+ "decoded into wrong material "
			+ "refused")
	r["source_version"] = r["version"]
	r["version"] = CURRENT_VERSION
	r["state"] = "migrated"
	_audit(state, {"act": "migrate", "id": id,
		"actor": actor, "tick": tick,
		"outcome": "migrated",
		"material": r["subject"].get(
			"material", "")})
	return {"ok": true, "outcome": "migrated",
		"version": r["version"],
		"source_version": r["source_version"],
		"material": r["subject"].get(
			"material", "")}


static func downgrade(state: Dictionary,
		id: String, actor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or actor == "":
		return _refused("no record or unnamed actor")
	return _refused("downgrading a tile record "
		+ "to legacy rules refused; legacy "
		+ "never silently dropped or rewritten")


static func export_state(state: Dictionary) \
		-> Dictionary:
	return {"records": state["records"]
			.duplicate(true),
		"audit": state["audit"].duplicate(true),
		"seq": state["seq"]}


static func import_state(data: Dictionary) \
		-> Dictionary:
	if not data.has("records"):
		return {"ok": false, "reason": "no records"}
	for id in data["records"]:
		var r: Dictionary = data["records"][id]
		if not r["surface"] in SURFACES \
				or not r["state"] in VARIANTS:
			return {"ok": false,
				"reason": "forged surface/state"}
		if r["state"] == "no_representation" \
				and (str(r["glyph"]) != "" \
					or str(r["colour"]) != "" \
					or str(r["look_text"]) != "" \
					or str(r["stored"]) != ""):
			return {"ok": false,
				"reason": "no-representation "
					+ "carrying glyph/text/"
					+ "colour/record"}
		if r["state"] == "display_only" \
				and str(r["stored"]) != "":
			return {"ok": false,
				"reason": "display-only "
					+ "written to stored state"}
		if r["state"] == "stored_only" \
				and (str(r["glyph"]) != "" \
					or str(r["look_text"]) != ""):
			return {"ok": false,
				"reason": "stored-only "
					+ "displayed"}
		if r["state"] == "ambiguous" \
				and (r["readings"].size() < 2 \
					or (bool(r["resolved"]) \
						and str(r.get(
							"resolution_evidence",
							"")) == "")):
			return {"ok": false,
				"reason": "ambiguous silently "
					+ "resolved to one reading"}
		if r["state"] == "exact" \
				and bool(r["lossy"]):
			return {"ok": false,
				"reason": "lossy presented exact"}
		if r["state"] == "legacy" \
				and int(r["version"]) \
					>= CURRENT_VERSION:
			return {"ok": false,
				"reason": "legacy read under "
					+ "current rules"}
		if r["state"] == "migrated" \
				and (int(r["version"]) \
						!= CURRENT_VERSION \
					or int(r["source_version"]) \
						>= CURRENT_VERSION):
			return {"ok": false,
				"reason": "migrated without "
					+ "legacy source"}
		if bool(r["stale"]) \
				and bool(r["look_current"]):
			return {"ok": false,
				"reason": "stale look text "
					+ "presented current"}
		if str(r["designation_glyph"]) != "" \
				and r["designation_glyph"] \
					== r["construction_glyph"] \
				and r["designation_colour"] \
					== r["construction_colour"]:
			return {"ok": false,
				"reason": "designation notation "
					+ "identical to construction"}
	return {"ok": true, "state": {
		"records": data["records"].duplicate(true),
		"audit": data.get("audit", [])
			.duplicate(true),
		"seq": data.get("seq", 0)}}
