extends RefCounted
## Prompt 2.47: tile classification forms. Sole
## owner of classified subject and class source,
## assignment, reclassification trigger,
## overlapping-class handling and display for
## tiles. Host Prompt 2.46 cited, restated none.
## Template Prompt 70.70 cited, never redefined;
## registers 140.55/444.52 by label only; naming
## 74, partitioning 72, equivalence 49, selection
## 50, granularity 63, measurement 36, failure
## 47, absence 43, correspondence 62 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming
## VERIFY-75-01-F16-2-47-classification.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names no class, classification,
## category or reclassification token at all in
## announcements/d_init/init/interface/world_gen
## text, and no classified subject, class source,
## class kind, assignment rule, reclassification
## trigger, overlapping-class handling, display
## rule or recording rule, so no classic tile
## classification rule is claimed.

const VERIFY_ID := \
	"VERIFY-75-01-F16-2-47-classification"
const SURFACES := ["map_tile", "tile_detail",
	"designation_tile", "construction_tile",
	"terrain_tile", "tile_list_entry"]
const TRANSITIONS := ["classify", "assign",
	"reclassify", "overlap"]
const VARIANTS := ["unclassified", "classified",
	"single", "multiple", "overlapping",
	"reclassified", "excluded", "ambiguous",
	"no_class"]
const KINDS := ["single", "multiple",
	"overlapping", "excluded", "none"]
const SOURCES := ["terrain_definition",
	"material", "designation_state",
	"construction_state", "generated_feature",
	"no_source"]
const SUBJECT_KINDS := ["map_tile",
	"terrain_feature", "construction",
	"designation", "tile_occupant_entry"]
const ASSIGNMENT_RULES := ["terrain_assignment",
	"material_assignment",
	"designation_assignment",
	"construction_assignment",
	"generated_assignment"]
const OVERLAP_HANDLINGS := ["held", "returned",
	"merged", "released", "excluded",
	"left_unclassified"]
const DISPLAY_RULES := ["class_only",
	"class_with_subject", "class_with_kind"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible",
	"reason", "rule", "outcome",
	"classified_subject", "class_source",
	"class_kind", "class_assignment_rule",
	"reclassification_trigger",
	"overlapping_class_handling",
	"class_display_rule", "class_recording",
	"verify_id", "interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_class":
		return "no class rowed, so no " \
			+ transition + " is invented; " \
			+ "no-class distinct from " \
			+ "unclassified, and the surface " \
			+ "prints its no-class row " \
			+ "explicitly"
	if variant == "unclassified" \
			and transition in ["reclassify",
				"overlap"]:
		return "nothing classified yet, so " \
			+ "nothing can " + transition \
			+ "; unclassified distinct from " \
			+ "reclassified, overlapping and " \
			+ "no-class"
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
						+ "; unclassified distinct "
						+ "classified, classified "
						+ "distinct single, single "
						+ "distinct multiple, "
						+ "multiple distinct "
						+ "overlapping, overlapping "
						+ "distinct reclassified, "
						+ "reclassified distinct "
						+ "excluded, excluded "
						+ "distinct ambiguous, "
						+ "ambiguous distinct "
						+ "no-class, overlapping "
						+ "distinct unclassified",
					"outcome": variant,
					"classified_subject":
						"map tile, terrain feature, "
						+ "construction, designation "
						+ "or tile occupant entry as "
						+ "rowed for " + surface
						+ "; absence stated in "
						+ "words, never assumed",
					"class_source":
						"terrain definition, "
						+ "material, designation "
						+ "state, construction state, "
						+ "generated feature or no "
						+ "source as rowed; a class "
						+ "assigned from an unrowed "
						+ "source refused, absence "
						+ "stated in words",
					"class_kind":
						"single, multiple, "
						+ "overlapping, excluded or "
						+ "none as rowed, never a "
						+ "blended or unnamed kind; "
						+ "excluded invented "
						+ "contrary to rows refused",
					"class_assignment_rule":
						"rowed assignment rule "
						+ "deciding each class "
						+ "before it counts as "
						+ "single, multiple, "
						+ "overlapping or excluded; "
						+ "classification by "
						+ "display accident refused, "
						+ "selection 50 cited",
					"reclassification_trigger":
						"rowed reclassification "
						+ "trigger stating what is "
						+ "kept, what is discarded "
						+ "and the point past which "
						+ "a further class counts as "
						+ "overlapping rather than "
						+ "unclassified; "
						+ "reclassifying without "
						+ "its rowed trigger refused, "
						+ "no invented classic "
						+ "trigger",
					"overlapping_class_handling":
						"rowed overlapping-class "
						+ "handling: overlapping "
						+ "classes held, returned, "
						+ "merged, released, "
						+ "excluded or left "
						+ "unclassified; overlapping "
						+ "never presented "
						+ "unclassified, failure 47 "
						+ "and absence 43 cited",
					"class_display_rule":
						"rowed display rule; a "
						+ "multiple subject never "
						+ "displayed as an invented "
						+ "single class, and an "
						+ "overlapping subject "
						+ "sharing a class is "
						+ "distinguished, never "
						+ "silently shared, "
						+ "correspondence 62 cited",
					"class_recording":
						"classify, assign, "
						+ "reclassify and overlap "
						+ "events recorded where "
						+ "rowed, surviving "
						+ "save/load/transform/"
						+ "transfer and destruction "
						+ "as rowed",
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
	return {"classifications": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func _kind_source_ok(kind: String,
		source: String) -> bool:
	if kind == "none":
		return source == "no_source"
	return source in SOURCES \
		and source != "no_source"


static func _count_ok(kind: String,
		count: int) -> bool:
	match kind:
		"single":
			return count == 1
		"multiple", "overlapping":
			return count >= 2
		"excluded":
			return count >= 1
	return false


static func define(state: Dictionary, pid: String,
		surface: String, kind: String,
		source: String, subject: String,
		subject_kind: String, contents: String,
		assignment_rule: String,
		reclassify_trigger: String,
		overlap_handling: String,
		display_rule: String) -> Dictionary:
	if state["classifications"].has(pid):
		return _refuse("duplicate classification id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed class kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_class(state, pid, surface)
	if source not in SOURCES:
		return _refuse("class assigned from an "
			+ "unrowed source refused")
	if not _kind_source_ok(kind, source):
		return _refuse("class kind invented "
			+ "contrary to its rowed source "
			+ "refused")
	if subject == "":
		return _refuse("classified subject must be "
			+ "rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed classified "
			+ "subject kind; subjects are "
			+ "rowed, never assumed")
	if assignment_rule not in ASSIGNMENT_RULES:
		return _refuse("unrowed class assignment "
			+ "rule refused")
	if reclassify_trigger == "":
		return _refuse("reclassification trigger "
			+ "must be rowed; absence stated, "
			+ "never blank")
	if overlap_handling not in OVERLAP_HANDLINGS:
		return _refuse("unrowed overlapping-class "
			+ "handling refused")
	if display_rule not in DISPLAY_RULES:
		return _refuse("unrowed class display "
			+ "rule refused")
	state["classifications"][pid] = {
		"id": pid, "surface": surface,
		"kind": kind, "source": source,
		"subject": subject,
		"subject_kind": subject_kind,
		"contents": contents,
		"assignment_rule": assignment_rule,
		"reclassify_trigger": reclassify_trigger,
		"overlap_handling": overlap_handling,
		"display_rule": display_rule,
		"classes": [], "previous_classes": [],
		"excluded_classes": [],
		"display_kind": kind,
		"overlap_with": "", "merged_into": "",
		"variant": "unclassified",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unclassified"}


static func define_no_class(state: Dictionary,
		pid: String, surface: String) -> Dictionary:
	if state["classifications"].has(pid):
		return _refuse("duplicate classification id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["classifications"][pid] = {
		"id": pid, "surface": surface,
		"kind": "none", "source": "no_source",
		"subject":
			"absent: no classified subject rowed",
		"subject_kind": "map_tile",
		"contents": "",
		"assignment_rule": "terrain_assignment",
		"reclassify_trigger":
			"absent: no trigger rowed",
		"overlap_handling": "held",
		"display_rule": "class_only",
		"classes": [], "previous_classes": [],
		"excluded_classes": [],
		"display_kind": "none",
		"overlap_with": "", "merged_into": "",
		"variant": "no_class",
		"events": ["no_class"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_class"}


static func _entry(state: Dictionary,
		pid: String) -> Dictionary:
	return state["classifications"].get(pid, {})


static func _overlap(state: Dictionary,
		pid: String, classes: Array) -> String:
	var e := _entry(state, pid)
	for other_id in state["classifications"]:
		if other_id == pid:
			continue
		var o: Dictionary = \
			state["classifications"][other_id]
		if o["contents"] == e["contents"]:
			continue
		for c in classes:
			if c in o["classes"]:
				return other_id
	return ""


static func _attach(state: Dictionary,
		pid: String, classes: Array,
		verb: String) -> Dictionary:
	var e := _entry(state, pid)
	var other := _overlap(state, pid, classes)
	if other != "":
		match e["overlap_handling"]:
			"returned":
				e["events"].append(
					"overlap:returned")
				return _refuse("overlapping "
					+ "class returned to its "
					+ "holder; overlapping "
					+ "distinct from "
					+ "unclassified, never "
					+ "silently shared")
			"released", "left_unclassified":
				e["classes"] = []
				e["variant"] = "overlapping"
				e["overlap_with"] = other
				e["events"].append(
					"overlap:" + verb)
				return {"ok": true,
					"outcome": "overlapping",
					"overlap_with": other}
			"excluded":
				e["excluded_classes"] = \
					classes.duplicate()
				e["classes"] = []
				e["variant"] = "excluded"
				e["overlap_with"] = other
				e["events"].append(
					"overlap:excluded")
				return {"ok": true,
					"outcome": "excluded",
					"overlap_with": other}
			"merged":
				e["classes"] = \
					classes.duplicate()
				e["variant"] = "overlapping"
				e["overlap_with"] = other
				e["merged_into"] = other
				e["events"].append(
					"overlap:merged")
				return {"ok": true,
					"outcome": "overlapping",
					"overlap_with": other}
			_:  # held: ambiguous pending rowing
				e["classes"] = \
					classes.duplicate()
				e["variant"] = "ambiguous"
				e["overlap_with"] = other
				e["events"].append(
					"overlap:held")
				return {"ok": true,
					"outcome": "ambiguous",
					"overlap_with": other}
	e["classes"] = classes.duplicate()
	e["overlap_with"] = ""
	e["merged_into"] = ""
	e["events"].append(verb + ":" \
		+ ",".join(PackedStringArray(classes)))
	return {"ok": true, "outcome": "attached"}


static func _classes_valid(classes: Array) -> bool:
	if classes.is_empty():
		return false
	var seen := {}
	for c in classes:
		if str(c) == "" or seen.has(c):
			return false
		seen[c] = true
	return true


static func assign(state: Dictionary, pid: String,
		classes: Array, source: String,
		assignment_rule: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown classification")
	if e["variant"] == "no_class":
		return _refuse("no class rowed; no class "
			+ "invented, no-class distinct "
			+ "from unclassified")
	if e["variant"] != "unclassified":
		return _refuse("class already assigned; "
			+ "reclassification only on its "
			+ "rowed trigger")
	if source != e["source"]:
		return _refuse("class assigned from an "
			+ "unrowed source refused")
	if assignment_rule != e["assignment_rule"]:
		return _refuse("class assigned contrary "
			+ "to its rowed assignment rule "
			+ "refused; never by display "
			+ "accident")
	if not _classes_valid(classes):
		return _refuse("classes must be rowed, "
			+ "distinct and non-empty; absence "
			+ "stated, never blank")
	if not _count_ok(e["kind"], classes.size()):
		return _refuse("class count invented "
			+ "contrary to its rowed kind "
			+ "refused; single never multiple, "
			+ "excluded only where rowed")
	if e["kind"] == "excluded":
		e["excluded_classes"] = classes.duplicate()
		e["variant"] = "excluded"
		e["events"].append("assign:excluded")
		return {"ok": true, "outcome": "excluded"}
	var r := _attach(state, pid, classes, "assign")
	if not r["ok"]:
		return r
	if r["outcome"] == "attached":
		e["variant"] = "classified"
		r["outcome"] = "classified"
	return r


static func classify(state: Dictionary,
		pid: String, kind: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown classification")
	if kind != e["kind"]:
		return _refuse("class kind invented "
			+ "contrary to rows refused; "
			+ "single, multiple, overlapping "
			+ "and excluded only where rowed")
	if e["variant"] != "classified":
		return _refuse("only a classified subject "
			+ "classifies by kind; " \
			+ str(e["variant"])
			+ " distinct from classified")
	if not _count_ok(kind, e["classes"].size()):
		return _refuse("class count contrary to "
			+ "its rowed kind refused")
	e["variant"] = kind
	e["display_kind"] = kind
	e["events"].append("classify:" + kind)
	return {"ok": true, "outcome": kind}


static func reclassify(state: Dictionary,
		pid: String, classes: Array,
		trigger: String,
		source: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown classification")
	if e["variant"] in ["unclassified",
			"no_class", "excluded"]:
		return _refuse("nothing classified to "
			+ "reclassify; " + str(e["variant"])
			+ " distinct from reclassified")
	if trigger != e["reclassify_trigger"]:
		return _refuse("reclassified without its "
			+ "rowed trigger refused; no "
			+ "invented classic trigger")
	if source != e["source"]:
		return _refuse("class assigned from an "
			+ "unrowed source refused")
	if not _classes_valid(classes) \
			or classes == e["classes"]:
		return _refuse("reclassification to an "
			+ "absent, duplicated or unchanged "
			+ "class set refused")
	if not _count_ok(e["kind"], classes.size()):
		return _refuse("class count invented "
			+ "contrary to its rowed kind "
			+ "refused")
	var before: Array = e["classes"].duplicate()
	var r := _attach(state, pid, classes,
		"reclassify")
	if not r["ok"]:
		return r
	e["previous_classes"] = before
	if r["outcome"] == "attached":
		e["variant"] = "reclassified"
		e["display_kind"] = e["kind"]
		r["outcome"] = "reclassified"
		r["previous_classes"] = before
	return r


static func display(state: Dictionary,
		pid: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown classification")
	if e["variant"] in ["unclassified",
			"no_class"]:
		return {"ok": true,
			"outcome": e["variant"], "text": ""}
	if e["variant"] == "excluded":
		return {"ok": true, "outcome": "excluded",
			"text": "excluded: " + ",".join(
				PackedStringArray(
					e["excluded_classes"]))
				+ " (" + e["subject"] + ")"}
	# Hazard 1 repaired: every rowed class shown,
	# never an invented single class for a
	# multiple subject, and a shared overlapping
	# class distinguished by subject.
	var text := ",".join(
		PackedStringArray(e["classes"]))
	if e["variant"] in ["overlapping",
			"ambiguous"] and text != "":
		text += " (" + e["subject"] + ")"
		return {"ok": true,
			"outcome": e["variant"],
			"text": text}
	match e["display_rule"]:
		"class_with_subject":
			text += " (" + e["subject"] + ")"
		"class_with_kind":
			text += " [" + e["kind"] + "]"
	return {"ok": true, "outcome": e["variant"],
		"text": text}


static func present_as(state: Dictionary,
		pid: String, variant: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown classification")
	if variant != e["variant"]:
		return _refuse("presenting "
			+ str(e["variant"]) + " as "
			+ variant + " refused; variants "
			+ "are distinct, overlapping never "
			+ "unclassified, reclassified "
			+ "never single, multiple never "
			+ "single, no-class never "
			+ "unclassified")
	return {"ok": true, "outcome": variant}


static func save_state(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) -> Dictionary:
	if not saved.has("classifications"):
		return _refuse("saved state without "
			+ "classifications refused")
	for pid in saved["classifications"]:
		var e: Dictionary = \
			saved["classifications"][pid]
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
			return _refuse("forged class kind "
				+ "contrary to its source "
				+ "refused")
		if e["variant"] == "no_class" \
				and not e["classes"].is_empty():
			return _refuse("forged no-class "
				+ "carrying a class refused; "
				+ "no-class never unclassified")
		if e["variant"] == "unclassified" \
				and not e["classes"].is_empty():
			return _refuse("forged unclassified "
				+ "carrying a class refused")
		if e["variant"] in ["classified",
				"single", "multiple",
				"reclassified", "ambiguous"] \
				and e["classes"].is_empty():
			return _refuse("forged classified "
				+ "without a class refused")
		if e["variant"] in ["single", "multiple",
				"overlapping"] \
				and e["variant"] != e["kind"] \
				and e["overlap_with"] == "":
			return _refuse("forged class kind "
				+ "presented contrary to rows "
				+ "refused; excluded invented "
				+ "contrary to rows")
		if e["variant"] == "single" \
				and e["classes"].size() != 1:
			return _refuse("forged single "
				+ "carrying a multiple class "
				+ "set refused")
		if e["variant"] == "multiple" \
				and e["classes"].size() < 2:
			return _refuse("forged multiple "
				+ "carrying a single class "
				+ "refused")
		if e["variant"] == "excluded" \
				and e["excluded_classes"] \
					.is_empty():
			return _refuse("forged excluded "
				+ "without an excluded class "
				+ "refused")
		if e["variant"] in ["overlapping",
				"ambiguous"] \
				and e["overlap_with"] == "" \
				and e["kind"] != "overlapping":
			return _refuse("forged overlapping "
				+ "without an overlap refused; "
				+ "overlapping never "
				+ "unclassified")
		# Hazard 1 repaired on reload: a
		# multiple subject displayed as an
		# invented single class.
		if e["display_kind"] != e["kind"]:
			return _refuse("forged display kind "
				+ "contrary to its rowed kind "
				+ "refused; multiple never "
				+ "displayed single")
		# Hazard 2 repaired: a reclassified
		# subject reverting to its former
		# class after save/load.
		if e["variant"] == "reclassified" \
				and (e["previous_classes"] \
					.is_empty()
				or e["previous_classes"] \
					== e["classes"]):
			return _refuse("forged reclassified "
				+ "reverting to its former "
				+ "class refused; reclassified "
				+ "never single")
		if e["verify_id"] != VERIFY_ID:
			return _refuse("forged verify id "
				+ "refused")
	return {"ok": true, "state": saved}
