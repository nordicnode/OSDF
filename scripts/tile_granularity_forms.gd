extends RefCounted
## Prompt 2.35: tile granularity forms. Sole
## owner of level and unit of account,
## quantisation, threshold, promotion/demotion,
## detail loss and cross-scale consistency for
## tiles. Host Prompt 2.34 cited, restated none.
## Template Prompt 70.58 cited, never redefined;
## registers 140.43/444.40 by label only;
## topology 51, lifecycle 41, capacity 56,
## equivalence 49, cost 55, aggregation 46,
## absence 43, selection 50, dependency 60,
## reversibility 57, provenance 48,
## representation 59, identity 37/58,
## correspondence 62, custody 61 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming
## VERIFY-63-01-F16-2-35-granularity.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only D_HAULING_PROMOTE,
## BUILDJOB_PROMOTE and MANAGER_PROMOTE binds,
## RECRUIT_PROMOTED announcement token and
## screen-resolution comments; no granular
## subject, level, unit, quantum, rounding,
## threshold, promotion/demotion trigger, loss,
## invention, cross-scale or recording rule is
## claimed, tokens not generalised.

const VERIFY_ID := \
	"VERIFY-63-01-F16-2-35-granularity"
const SURFACES := ["tile_display_look_cursor",
	"tile_designation_mining",
	"fluid_depth_display",
	"temperature_material_inspection",
	"building_footprint_placement",
	"z_level_scrolling"]
const TRANSITIONS := ["coarsen", "refine",
	"quantise", "promote", "demote"]
const VARIANTS := ["fine", "coarse", "mixed",
	"promoted", "demoted", "quantised",
	"rounded", "truncated", "lossy",
	"no_granularity"]
const LEVELS := ["world", "region", "site",
	"local", "tile", "sub_tile", "part", "whole"]
const UNITS := ["one_tile",
	"one_fluid_depth_unit", "one_z_level",
	"one_footprint_cell"]
const ROUNDINGS := ["floor", "ceil", "nearest",
	"truncate"]
const REMAINDERS := ["carried", "discarded",
	"display_only", "held"]
const PROMOTE_TRIGGERS := ["zoom", "arrival",
	"inspection", "combat", "embark"]
const DEMOTE_TRIGGERS := ["distance",
	"departure", "abandonment",
	"history_compression"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible",
	"reason", "rule", "outcome",
	"granular_subject", "granularity_level",
	"unit_of_account", "quantisation_rule",
	"aggregation_threshold",
	"promotion_demotion_trigger",
	"detail_loss_on_coarsening",
	"detail_invention_on_refinement",
	"cross_scale_consistency",
	"granularity_recording", "verify_id",
	"interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_granularity" and \
			transition in ["quantise",
			"promote", "demote"]:
		return "no granularity rowed, so no " \
			+ "quantum, level or trigger is " \
			+ "invented; no-granularity " \
			+ "distinct from coarse, fine " \
			+ "and merely unrecorded"
	if variant == "fine" and transition in \
			["coarsen", "demote"]:
		return "a fine record is the outcome " \
			+ "of refining or promoting, " \
			+ "never of coarsening or " \
			+ "demoting; fine distinct " \
			+ "from coarse and mixed"
	if variant == "coarse" and transition in \
			["refine", "promote"]:
		return "a coarse record is the " \
			+ "outcome of coarsening or " \
			+ "demoting, never of refining " \
			+ "or promoting; coarse " \
			+ "distinct from no-granularity"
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
					"id": surface + "/"
						+ transition + "/"
						+ variant,
					"surface": surface,
					"transition": transition,
					"variant": variant,
					"impossible":
						reason != "",
					"reason": reason,
					"rule": "interim rule for "
						+ variant + " on "
						+ surface + " via "
						+ transition
						+ "; fine distinct "
						+ "coarse, mixed "
						+ "distinct promoted, "
						+ "demoted distinct "
						+ "lossy, quantised "
						+ "distinct rounded, "
						+ "truncated distinct "
						+ "rounded, "
						+ "no-granularity "
						+ "distinct coarse",
					"outcome": variant,
					"granular_subject":
						"tile, tile part, "
						+ "fluid unit, "
						+ "material layer, "
						+ "footprint cell "
						+ "or z-level as "
						+ "rowed for "
						+ surface,
					"granularity_level":
						"world/region/site/"
						+ "local/tile/"
						+ "sub-tile/part/"
						+ "whole as rowed; "
						+ "absence of a "
						+ "finer or coarser "
						+ "level stated in "
						+ "words, never "
						+ "blank",
					"unit_of_account":
						"one tile, one "
						+ "fluid depth "
						+ "unit, one "
						+ "z-level or one "
						+ "footprint cell "
						+ "as rowed",
					"quantisation_rule":
						"floor/ceil/"
						+ "nearest/truncate "
						+ "with smallest "
						+ "quantum and "
						+ "remainder carried, "
						+ "discarded, "
						+ "display-only or "
						+ "held, never both "
						+ "kept and spent",
					"aggregation_threshold":
						"rowed collapse "
						+ "threshold, "
						+ "split-back point "
						+ "and hysteresis "
						+ "band stated",
					"promotion_demotion_trigger":
						"promote on zoom, "
						+ "arrival, "
						+ "inspection, "
						+ "combat or embark; "
						+ "demote on "
						+ "distance, "
						+ "departure, "
						+ "abandonment or "
						+ "history "
						+ "compression, as "
						+ "rowed only",
					"detail_loss_on_coarsening":
						"loss stated with "
						+ "recoverability; "
						+ "lossy never "
						+ "presented "
						+ "lossless",
					"detail_invention_on_refinement":
						"invented detail "
						+ "seeded and "
						+ "stable as rowed, "
						+ "never re-rolled "
						+ "or contradicting "
						+ "the coarse record",
					"cross_scale_consistency":
						"modelled, counted "
						+ "and shown levels "
						+ "agree as rowed; "
						+ "coarse, rounded "
						+ "or truncated "
						+ "figures "
						+ "distinguishable "
						+ "from exact fine "
						+ "ones",
					"granularity_recording":
						"recorded where "
						+ "rowed "
						+ "(announcement, "
						+ "log, legends, "
						+ "record or "
						+ "nowhere), "
						+ "surviving "
						+ "save/load and "
						+ "subject "
						+ "destruction as "
						+ "rowed, provenance "
						+ "48 cited",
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
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) or \
					str(row[field]) == "":
				if field == "reason" and \
						not row["impossible"]:
					continue
				errors.append("missing "
					+ field + " " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors,
		"rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"subjects": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, sid: String,
		surface: String, subject: String,
		level: String, unit: String,
		quantum: int, threshold: int,
		rounding: String, remainder: String,
		loss_recoverable: bool,
		invention_seeded: bool) -> Dictionary:
	if state["subjects"].has(sid):
		return _refuse("duplicate subject id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if level not in LEVELS:
		return _refuse("unrowed level")
	if unit not in UNITS:
		return _refuse("unrowed unit of account")
	if quantum <= 0:
		return _refuse("quantum must be positive")
	if threshold <= 0:
		return _refuse("threshold must be positive")
	if rounding not in ROUNDINGS:
		return _refuse("unrowed rounding rule")
	if remainder not in REMAINDERS:
		return _refuse("unrowed remainder rule")
	state["subjects"][sid] = {
		"id": sid, "surface": surface,
		"subject": subject, "level": level,
		"unit": unit, "quantum": quantum,
		"threshold": threshold,
		"rounding": rounding,
		"remainder": remainder,
		"loss_recoverable": loss_recoverable,
		"invention_seeded": invention_seeded,
		"variant": "fine",
		"modelled_level": level,
		"counted_level": level,
		"shown_level": level,
		"amount_milli": 0,
		"displayed_units": 0,
		"remainder_milli": 0,
		"remainder_spent": false,
		"discarded_milli": 0,
		"members": 0, "collapsed": false,
		"detail": subject + "@" + level,
		"surrendered_detail": "",
		"invented_detail": "",
		"seed": 0, "subcontents": [],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "fine"}


static func define_no_granularity(
		state: Dictionary, sid: String,
		surface: String,
		subject: String) -> Dictionary:
	if state["subjects"].has(sid):
		return _refuse("duplicate subject id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["subjects"][sid] = {
		"id": sid, "surface": surface,
		"subject": subject,
		"level": "absent: no granularity rowed",
		"unit": "absent: no unit rowed",
		"quantum": 0, "threshold": 0,
		"rounding": "absent: no rule rowed",
		"remainder": "absent: no rule rowed",
		"loss_recoverable": false,
		"invention_seeded": false,
		"variant": "no_granularity",
		"modelled_level": "absent",
		"counted_level": "absent",
		"shown_level": "absent",
		"amount_milli": 0, "displayed_units": 0,
		"remainder_milli": 0,
		"remainder_spent": false,
		"discarded_milli": 0,
		"members": 0, "collapsed": false,
		"detail": "", "surrendered_detail": "",
		"invented_detail": "", "seed": 0,
		"subcontents": [],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true,
		"outcome": "no_granularity"}


static func _subject(state: Dictionary,
		sid: String) -> Dictionary:
	return state["subjects"].get(sid, {})


static func quantise(state: Dictionary,
		sid: String, amount_milli: int,
		rounding: String) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] == "no_granularity":
		return _refuse("no granularity rowed, "
			+ "no quantum invented")
	if rounding != s["rounding"]:
		return _refuse("rounding contrary to rows")
	if amount_milli < 0:
		return _refuse("negative amount unrowed")
	var q: int = s["quantum"]
	var units := 0
	match rounding:
		"floor", "truncate":
			units = amount_milli / q
		"ceil":
			units = (amount_milli + q - 1) / q
		"nearest":
			units = (amount_milli + q / 2) / q
	var rem := amount_milli - units * q
	s["amount_milli"] = amount_milli
	s["displayed_units"] = units
	s["remainder_spent"] = false
	if s["remainder"] == "discarded":
		s["discarded_milli"] = rem
		s["remainder_milli"] = 0
	else:
		s["discarded_milli"] = 0
		s["remainder_milli"] = rem
	s["variant"] = "truncated" \
		if rounding == "truncate" else \
		("quantised" if rem == 0 else "rounded")
	return {"ok": true, "outcome": s["variant"],
		"displayed_units": units,
		"remainder_milli": s["remainder_milli"],
		"discarded_milli": s["discarded_milli"],
		"exact": rem == 0}


static func read_display_as_exact(
		state: Dictionary, sid: String) \
		-> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["remainder_milli"] != 0 or \
			s["discarded_milli"] != 0:
		return _refuse("rounded or truncated "
			+ "display re-read as exact "
			+ "refused; total would change")
	return {"ok": true, "outcome": "exact",
		"amount_milli": s["amount_milli"]}


static func spend_remainder(state: Dictionary,
		sid: String) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["remainder"] in ["discarded",
			"display_only"]:
		return _refuse("remainder " + s["remainder"]
			+ " cannot be spent; never both "
			+ "kept and spent")
	if s["remainder_spent"]:
		return _refuse("remainder already spent")
	s["remainder_spent"] = true
	return {"ok": true, "outcome": "spent",
		"remainder_milli": s["remainder_milli"]}


static func set_members(state: Dictionary,
		sid: String, members: int) \
		-> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] == "no_granularity":
		return _refuse("no threshold rowed")
	if members < 0:
		return _refuse("negative membership")
	s["members"] = members
	if not s["collapsed"] and \
			members >= s["threshold"]:
		s["collapsed"] = true
		s["variant"] = "coarse"
		return {"ok": true, "outcome": "collapsed"}
	if s["collapsed"] and members < \
			s["threshold"] - 1:
		s["collapsed"] = false
		s["variant"] = "fine"
		return {"ok": true, "outcome": "split_back"}
	return {"ok": true,
		"outcome": "collapsed" if s["collapsed"]
			else "fine",
		"hysteresis_held": s["collapsed"] and
			members >= s["threshold"] - 1}


static func count_subject(state: Dictionary,
		sid: String, mode: String,
		cells: int) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["unit"] == "one_footprint_cell":
		if mode == "per_cell":
			return {"ok": true,
				"outcome": "per_cell",
				"count": cells,
				"label": "footprint cells"}
		if mode == "whole":
			return {"ok": true,
				"outcome": "whole",
				"count": 1,
				"label": "one whole building, "
					+ "distinct from "
					+ "per-cell count"}
	return _refuse("counting mode contrary to "
		+ "rowed unit of account")


static func summarise_tile(state: Dictionary,
		sid: String, topmost: String,
		subcontents: Array) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	s["subcontents"] = subcontents.duplicate()
	return {"ok": true, "outcome": "mixed",
		"shown": topmost,
		"subcontents_retained":
			subcontents.size(),
		"label": "topmost shown, sub-tile "
			+ "contents retained, never "
			+ "vanished by summary"}


static func promote(state: Dictionary,
		sid: String, trigger: String,
		seed: int) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] == "no_granularity":
		return _refuse("no level to promote")
	if trigger not in PROMOTE_TRIGGERS:
		return _refuse("promotion on unrowed "
			+ "trigger refused")
	if s["variant"] not in ["coarse", "demoted",
			"lossy", "mixed"]:
		return _refuse("only coarse, demoted, "
			+ "lossy or mixed promotes")
	if s["loss_recoverable"] and \
			s["surrendered_detail"] != "":
		s["detail"] = s["surrendered_detail"]
		s["surrendered_detail"] = ""
		s["invented_detail"] = ""
	else:
		if not s["invention_seeded"]:
			return _refuse("unseeded invention "
				+ "would re-roll detail")
		if s["seed"] != 0 and s["seed"] != seed:
			return _refuse("re-rolled invented "
				+ "detail refused; seeded "
				+ "detail is stable")
		s["seed"] = seed
		s["invented_detail"] = s["subject"] \
			+ "@seed" + str(seed)
		s["detail"] = s["invented_detail"]
	s["variant"] = "promoted"
	s["modelled_level"] = s["level"]
	s["counted_level"] = s["level"]
	s["shown_level"] = s["level"]
	return {"ok": true, "outcome": "promoted",
		"detail": s["detail"]}


static func demote(state: Dictionary,
		sid: String, trigger: String) \
		-> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] == "no_granularity":
		return _refuse("no level to demote")
	if trigger not in DEMOTE_TRIGGERS:
		return _refuse("demotion on unrowed "
			+ "trigger refused")
	if s["variant"] in ["demoted", "lossy"]:
		return _refuse("already demoted or lossy")
	s["surrendered_detail"] = s["detail"] \
		if s["loss_recoverable"] else ""
	s["detail"] = s["subject"] + "@coarse"
	s["variant"] = "demoted" \
		if s["loss_recoverable"] else "lossy"
	s["shown_level"] = "coarse:" + s["level"]
	return {"ok": true, "outcome": s["variant"],
		"recoverable": s["loss_recoverable"]}


static func present(state: Dictionary,
		sid: String, as_variant: String) \
		-> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if as_variant != s["variant"]:
		return _refuse("presented as " + as_variant
			+ " but rowed " + s["variant"]
			+ "; coarse never fine, lossy "
			+ "never lossless, demoted never "
			+ "promoted, no-granularity "
			+ "never coarse")
	return {"ok": true, "outcome": as_variant}


static func levels_agree(state: Dictionary,
		sid: String) -> bool:
	var s := _subject(state, sid)
	if s.is_empty():
		return false
	return s["modelled_level"] == \
		s["counted_level"]


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("subjects"):
		return _refuse("forged save: no subjects")
	for sid in saved["subjects"]:
		var s: Dictionary = saved["subjects"][sid]
		if s.get("variant", "") not in VARIANTS:
			return _refuse("forged save: "
				+ "unrowed variant")
		if s["variant"] == "no_granularity" and \
				int(s.get("quantum", 0)) != 0:
			return _refuse("forged save: "
				+ "no-granularity carrying "
				+ "a quantum, presented "
				+ "coarse")
		if s["variant"] in ["rounded",
				"truncated"] and \
				int(s.get("remainder_milli",
					0)) == 0 and \
				int(s.get("discarded_milli",
					0)) == 0:
			return _refuse("forged save: "
				+ "rounded or truncated "
				+ "presented exact")
		if s["variant"] == "lossy" and \
				bool(s.get("loss_recoverable",
					false)):
			return _refuse("forged save: lossy "
				+ "presented lossless")
		if s["variant"] == "promoted" and \
				str(s.get("shown_level", "")) \
					.begins_with("coarse:"):
			return _refuse("forged save: "
				+ "demoted presented "
				+ "promoted")
		if bool(s.get("remainder_spent",
				false)) and \
				str(s.get("remainder", "")) in \
					["discarded",
					"display_only"]:
			return _refuse("forged save: "
				+ "remainder both kept "
				+ "and spent")
	return {"ok": true, "outcome": "loaded",
		"state": saved.duplicate(true)}
