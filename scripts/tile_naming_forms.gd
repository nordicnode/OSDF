extends RefCounted
## Prompt 2.46: tile naming forms. Sole owner of
## labelled subject and label source, assignment,
## renaming trigger, collision handling and display
## for tiles. Host Prompt 2.45 cited, restated none.
## Template Prompt 70.69 cited, never redefined;
## registers 140.54/444.51 by label only; ordering
## 73, identity 37/58, representation 59,
## provenance 48, granularity 63, measurement 36,
## failure 47, absence 43, correspondence 62 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-74-01-F16-2-46-naming.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only LOCATION_RENAME,
## CIVZONE_NAME and BUILDJOB_NAME binds,
## NICKNAME_DWARF/ADVENTURE/LEGENDS d_init tokens
## and NAMED_ARTIFACT/NAMED_RESIDENT_CREATURE
## announcement tokens, and no labelled subject,
## label source, label kind, assignment rule,
## renaming trigger, collision handling, display
## rule or recording rule in announcements/d_init/
## init/interface/world_gen text, so no classic
## tile naming rule is claimed and those binds are
## not generalised.

const VERIFY_ID := \
	"VERIFY-74-01-F16-2-46-naming"
const SURFACES := ["tile_descriptions",
	"terrain_labels", "designation_labels",
	"stockpile_tile_labels", "zone_tile_labels",
	"cursor_readouts"]
const TRANSITIONS := ["label", "assign",
	"rename", "collide"]
const VARIANTS := ["unlabelled", "labelled",
	"proper", "generic", "descriptive", "numeric",
	"renamed", "colliding", "no_label"]
const KINDS := ["proper", "generic",
	"descriptive", "numeric", "none"]
const SOURCES := ["fixed_interface_string",
	"player_entered_name", "generated_descriptor",
	"numeric_identifier", "no_source"]
const SUBJECT_KINDS := ["tile_entry",
	"terrain_entry", "designation_entry",
	"zone_entry", "cursor_readout"]
const ASSIGNMENT_RULES := ["source_assignment",
	"player_assignment", "generated_assignment",
	"numeric_assignment"]
const COLLISION_HANDLINGS := ["held", "returned",
	"distinguished", "merged", "released",
	"left_unlabelled"]
const DISPLAY_RULES := ["label_only",
	"label_with_subject", "label_with_kind"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "labelled_subject",
	"label_source", "label_kind",
	"label_assignment_rule", "renaming_trigger",
	"label_collision_handling",
	"label_display_rule", "label_recording",
	"verify_id", "interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_label":
		return "no label rowed, so no " \
			+ transition + " is invented; " \
			+ "no-label distinct from " \
			+ "unlabelled, and the surface " \
			+ "prints its no-label row " \
			+ "explicitly"
	if variant == "unlabelled" \
			and transition in ["rename",
				"collide"]:
		return "nothing labelled yet, so " \
			+ "nothing can " + transition \
			+ "; unlabelled distinct from " \
			+ "renamed, colliding and " \
			+ "no-label"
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
						+ "; unlabelled distinct "
						+ "labelled, labelled "
						+ "distinct proper, proper "
						+ "distinct generic, generic "
						+ "distinct descriptive, "
						+ "descriptive distinct "
						+ "numeric, numeric distinct "
						+ "renamed, renamed distinct "
						+ "colliding, colliding "
						+ "distinct no-label and "
						+ "unlabelled",
					"outcome": variant,
					"labelled_subject":
						"tile entry, terrain entry, "
						+ "designation entry, zone "
						+ "entry or cursor readout "
						+ "as rowed for " + surface
						+ "; absence stated in "
						+ "words, never assumed",
					"label_source":
						"fixed interface string, "
						+ "player-entered name, "
						+ "generated descriptor, "
						+ "numeric identifier or no "
						+ "source as rowed; a label "
						+ "assigned from an unrowed "
						+ "source refused, absence "
						+ "stated in words",
					"label_kind":
						"proper, generic, "
						+ "descriptive, numeric or "
						+ "none as rowed, never a "
						+ "blended or unnamed kind; "
						+ "descriptive invented "
						+ "contrary to rows refused",
					"label_assignment_rule":
						"rowed assignment rule "
						+ "deciding the label before "
						+ "it counts as attached; "
						+ "naming by display "
						+ "accident refused, "
						+ "representation 59 cited",
					"renaming_trigger":
						"rowed renaming trigger "
						+ "stating what is kept, "
						+ "what is discarded and the "
						+ "point past which a label "
						+ "counts as colliding "
						+ "rather than unlabelled; "
						+ "renaming without its "
						+ "rowed trigger refused, no "
						+ "invented classic trigger",
					"label_collision_handling":
						"rowed collision handling: "
						+ "equal labels held, "
						+ "returned, distinguished, "
						+ "merged, released or left "
						+ "unlabelled; colliding "
						+ "never presented "
						+ "unlabelled, failure 47 "
						+ "and absence 43 cited",
					"label_display_rule":
						"rowed display rule; two "
						+ "tiles sharing one "
						+ "displayed label while "
						+ "contents differ are "
						+ "distinguished, never "
						+ "named by the shared label "
						+ "alone, correspondence 62 "
						+ "cited",
					"label_recording":
						"label, assign, rename and "
						+ "collide events recorded "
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
	return {"namings": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func _kind_source_ok(kind: String,
		source: String) -> bool:
	match kind:
		"proper":
			return source in [
				"player_entered_name",
				"fixed_interface_string"]
		"generic":
			return source in [
				"fixed_interface_string",
				"generated_descriptor"]
		"descriptive":
			return source == \
				"generated_descriptor"
		"numeric":
			return source == \
				"numeric_identifier"
		"none":
			return source == "no_source"
	return false


static func define(state: Dictionary, pid: String,
		surface: String, kind: String,
		source: String, subject: String,
		subject_kind: String, contents: String,
		assignment_rule: String,
		rename_trigger: String,
		collision_handling: String,
		display_rule: String) -> Dictionary:
	if state["namings"].has(pid):
		return _refuse("duplicate naming id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed label kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_label(state, pid, surface)
	if source not in SOURCES:
		return _refuse("label assigned from an "
			+ "unrowed source refused")
	if not _kind_source_ok(kind, source):
		return _refuse("label kind invented "
			+ "contrary to its rowed source "
			+ "refused; descriptive only from "
			+ "a generated descriptor")
	if subject == "":
		return _refuse("labelled subject must be "
			+ "rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed labelled subject "
			+ "kind; subjects are rowed, "
			+ "never assumed")
	if assignment_rule not in ASSIGNMENT_RULES:
		return _refuse("unrowed label assignment "
			+ "rule refused")
	if rename_trigger == "":
		return _refuse("renaming trigger must be "
			+ "rowed; absence stated, "
			+ "never blank")
	if collision_handling \
			not in COLLISION_HANDLINGS:
		return _refuse("unrowed label collision "
			+ "handling refused")
	if display_rule not in DISPLAY_RULES:
		return _refuse("unrowed label display "
			+ "rule refused")
	state["namings"][pid] = {
		"id": pid, "surface": surface,
		"kind": kind, "source": source,
		"subject": subject,
		"subject_kind": subject_kind,
		"contents": contents,
		"assignment_rule": assignment_rule,
		"rename_trigger": rename_trigger,
		"collision_handling": collision_handling,
		"display_rule": display_rule,
		"label": "", "previous_label": "",
		"display_kind": kind,
		"collision_with": "", "merged_into": "",
		"variant": "unlabelled",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unlabelled"}


static func define_no_label(state: Dictionary,
		pid: String, surface: String) -> Dictionary:
	if state["namings"].has(pid):
		return _refuse("duplicate naming id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["namings"][pid] = {
		"id": pid, "surface": surface,
		"kind": "none", "source": "no_source",
		"subject":
			"absent: no labelled subject rowed",
		"subject_kind": "tile_entry",
		"contents": "",
		"assignment_rule": "source_assignment",
		"rename_trigger":
			"absent: no trigger rowed",
		"collision_handling": "held",
		"display_rule": "label_only",
		"label": "", "previous_label": "",
		"display_kind": "none",
		"collision_with": "", "merged_into": "",
		"variant": "no_label",
		"events": ["no_label"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_label"}


static func _entry(state: Dictionary,
		pid: String) -> Dictionary:
	return state["namings"].get(pid, {})


static func _collision(state: Dictionary,
		pid: String, label: String) -> String:
	var e := _entry(state, pid)
	for other_id in state["namings"]:
		if other_id == pid:
			continue
		var o: Dictionary = \
			state["namings"][other_id]
		if o["label"] == label and label != "" \
				and o["contents"] \
					!= e["contents"]:
			return other_id
	return ""


static func _attach(state: Dictionary,
		pid: String, label: String,
		verb: String) -> Dictionary:
	var e := _entry(state, pid)
	var other := _collision(state, pid, label)
	if other != "":
		match e["collision_handling"]:
			"returned":
				e["events"].append(
					"collide:returned")
				return _refuse("equal label "
					+ "returned to its holder; "
					+ "colliding distinct from "
					+ "unlabelled, never "
					+ "silently shared")
			"released", "left_unlabelled":
				e["label"] = ""
				e["variant"] = "colliding"
				e["collision_with"] = other
				e["events"].append(
					"collide:" + verb)
				return {"ok": true,
					"outcome": "colliding",
					"collision_with": other}
			"merged":
				e["label"] = label
				e["variant"] = "colliding"
				e["collision_with"] = other
				e["merged_into"] = other
				e["events"].append(
					"collide:merged")
				return {"ok": true,
					"outcome": "colliding",
					"collision_with": other}
			_:  # held, distinguished
				e["label"] = label
				e["variant"] = "colliding"
				e["collision_with"] = other
				e["events"].append(
					"collide:" + verb)
				return {"ok": true,
					"outcome": "colliding",
					"collision_with": other}
	e["label"] = label
	e["collision_with"] = ""
	e["merged_into"] = ""
	e["events"].append(verb + ":" + label)
	return {"ok": true, "outcome": "attached"}


static func assign(state: Dictionary, pid: String,
		label: String, source: String,
		assignment_rule: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown naming")
	if e["variant"] == "no_label":
		return _refuse("no label rowed; no label "
			+ "invented, no-label distinct "
			+ "from unlabelled")
	if e["variant"] != "unlabelled":
		return _refuse("label already attached; "
			+ "renaming only on its rowed "
			+ "trigger")
	if source != e["source"]:
		return _refuse("label assigned from an "
			+ "unrowed source refused")
	if assignment_rule != e["assignment_rule"]:
		return _refuse("label assigned contrary "
			+ "to its rowed assignment rule "
			+ "refused; never by display "
			+ "accident")
	if label == "":
		return _refuse("label must be rowed; "
			+ "absence stated, never blank")
	if e["kind"] == "numeric" \
			and not label.is_valid_int():
		return _refuse("numeric label invented "
			+ "contrary to rows refused")
	var r := _attach(state, pid, label, "assign")
	if not r["ok"]:
		return r
	if r["outcome"] == "attached":
		e["variant"] = "labelled"
		r["outcome"] = "labelled"
	return r


static func classify(state: Dictionary,
		pid: String, kind: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown naming")
	if kind != e["kind"]:
		return _refuse("label kind invented "
			+ "contrary to rows refused; "
			+ "descriptive, proper, generic "
			+ "and numeric only where rowed")
	if e["variant"] != "labelled":
		return _refuse("only a labelled subject "
			+ "classifies; " + str(e["variant"])
			+ " distinct from labelled")
	e["variant"] = kind
	e["display_kind"] = kind
	e["events"].append("classify:" + kind)
	return {"ok": true, "outcome": kind}


static func rename(state: Dictionary, pid: String,
		label: String, trigger: String,
		source: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown naming")
	if e["variant"] in ["unlabelled", "no_label"]:
		return _refuse("nothing labelled to "
			+ "rename; " + str(e["variant"])
			+ " distinct from renamed")
	if trigger != e["rename_trigger"]:
		return _refuse("renamed without its "
			+ "rowed trigger refused; no "
			+ "invented classic trigger")
	if source != e["source"]:
		return _refuse("label assigned from an "
			+ "unrowed source refused")
	if label == "" or label == e["label"]:
		return _refuse("renaming to an absent or "
			+ "unchanged label refused")
	if e["kind"] == "numeric" \
			and not label.is_valid_int():
		return _refuse("numeric label invented "
			+ "contrary to rows refused")
	var before: String = e["label"]
	var r := _attach(state, pid, label, "rename")
	if not r["ok"]:
		return r
	e["previous_label"] = before
	if r["outcome"] == "attached":
		e["variant"] = "renamed"
		e["display_kind"] = e["kind"]
		r["outcome"] = "renamed"
		r["previous_label"] = before
	return r


static func display(state: Dictionary,
		pid: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown naming")
	if e["variant"] in ["unlabelled", "no_label"]:
		return {"ok": true,
			"outcome": e["variant"], "text": ""}
	if e["variant"] == "colliding" \
			and e["label"] != "":
		# Hazard 1 repaired: a shared label with
		# differing contents is distinguished by
		# subject, never named by label alone.
		return {"ok": true, "outcome": "colliding",
			"text": e["label"] + " ("
				+ e["subject"] + ")"}
	match e["display_rule"]:
		"label_with_subject":
			return {"ok": true,
				"outcome": e["variant"],
				"text": e["label"] + " ("
					+ e["subject"] + ")"}
		"label_with_kind":
			return {"ok": true,
				"outcome": e["variant"],
				"text": e["label"] + " ["
					+ e["kind"] + "]"}
		_:
			return {"ok": true,
				"outcome": e["variant"],
				"text": e["label"]}


static func present_as(state: Dictionary,
		pid: String, variant: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown naming")
	if variant != e["variant"]:
		return _refuse("presenting "
			+ str(e["variant"]) + " as "
			+ variant + " refused; variants "
			+ "are distinct, colliding never "
			+ "unlabelled, renamed never "
			+ "proper, no-label never "
			+ "unlabelled")
	return {"ok": true, "outcome": variant}


static func save_state(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) -> Dictionary:
	if not saved.has("namings"):
		return _refuse("saved state without "
			+ "namings refused")
	for pid in saved["namings"]:
		var e: Dictionary = saved["namings"][pid]
		if e["surface"] not in SURFACES:
			return _refuse("forged unrowed "
				+ "surface refused")
		if e["kind"] not in KINDS:
			return _refuse("forged unrowed kind "
				+ "refused")
		if e["variant"] not in VARIANTS:
			return _refuse("forged unrowed "
				+ "variant refused")
		if not _kind_source_ok(e["kind"],
				e["source"]):
			return _refuse("forged label kind "
				+ "contrary to its source "
				+ "refused; descriptive "
				+ "invented contrary to rows")
		if e["variant"] == "no_label" \
				and e["label"] != "":
			return _refuse("forged no-label "
				+ "carrying a label refused; "
				+ "no-label never unlabelled")
		if e["variant"] == "unlabelled" \
				and e["label"] != "":
			return _refuse("forged unlabelled "
				+ "carrying a label refused")
		if e["variant"] in ["labelled", "proper",
				"generic", "descriptive",
				"numeric", "renamed"] \
				and e["label"] == "":
			return _refuse("forged labelled "
				+ "without a label refused")
		if e["variant"] in ["proper", "generic",
				"descriptive", "numeric"] \
				and e["variant"] != e["kind"]:
			return _refuse("forged label kind "
				+ "presented contrary to rows "
				+ "refused")
		if e["variant"] == "renamed" \
				and e["previous_label"] == "":
			return _refuse("forged renamed "
				+ "without its previous label "
				+ "refused; renamed never "
				+ "proper")
		# Hazard 2 repaired: a renamed proper
		# label reverting to generic on reload.
		if e["variant"] == "renamed" \
				and e["display_kind"] \
					!= e["kind"]:
			return _refuse("forged renamed label "
				+ "reverting from its rowed "
				+ "kind refused")
		if e["variant"] == "colliding" \
				and e["collision_with"] == "":
			return _refuse("forged colliding "
				+ "without a collision "
				+ "refused; colliding never "
				+ "unlabelled")
		if e["kind"] == "numeric" \
				and e["label"] != "" \
				and not str(e["label"]) \
					.is_valid_int():
			return _refuse("forged numeric label "
				+ "refused")
		if e["verify_id"] != VERIFY_ID:
			return _refuse("forged verify id "
				+ "refused")
	return {"ok": true, "state": saved}
