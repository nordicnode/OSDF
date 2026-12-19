extends RefCounted
## Prompt 2.48: tile scope forms. Sole owner of
## scoped subject and scope source, inclusion,
## exclusion, scope-change trigger, nested-scope
## handling and display for tiles. Host Prompt
## 2.47 cited, restated none. Template Prompt
## 70.71 cited, never redefined; registers
## 140.56/444.53 by label only; classification
## 75, boundary 45, partitioning 72, selection
## 50, granularity 63, measurement 36, failure
## 47, absence 43, correspondence 62 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-76-01-F16-2-48-scope.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names no scope, inclusion,
## exclusion, nested, conditional or
## applicability token at all in
## announcements/d_init/init/interface/world_gen
## text (only SETUP_LOCAL binds, an
## ASSIGNTRADE_EXCLUDE_PROHIBITED bind, a
## BUILDING_TRIGGER_ENABLE_LOCALS bind and
## seed-cap global prose, none generalised),
## and no scoped subject, scope source, scope
## kind, inclusion rule, exclusion rule,
## scope-change trigger, nested-scope handling,
## display rule or recording rule, so no
## classic tile scope rule is claimed.

const VERIFY_ID := "VERIFY-76-01-F16-2-48-scope"
const SURFACES := ["map_tile_display",
	"cursor_tile", "designation_overlay",
	"footprint_tiles", "visibility_tiles"]
const TRANSITIONS := ["scope", "include",
	"exclude", "nest"]
const VARIANTS := ["unscoped", "global",
	"local", "conditional", "included",
	"excluded", "nested", "ambiguous",
	"no_scope"]
const KINDS := ["global", "local",
	"conditional", "excluded", "none"]
const SOURCES := ["tile_definition",
	"designation_state", "footprint_definition",
	"visibility_state", "no_source"]
const SUBJECT_KINDS := ["individual_tile",
	"designation_overlay_entry", "footprint_cell",
	"visibility_entry", "standing_tile_entry"]
const INCLUSION_RULES := ["tile_inclusion",
	"designation_inclusion", "footprint_inclusion",
	"visibility_inclusion"]
const EXCLUSION_RULES := ["tile_exclusion",
	"designation_exclusion", "footprint_exclusion",
	"visibility_exclusion"]
const NESTED_HANDLINGS := ["held", "returned",
	"prioritised", "merged", "released",
	"left_unscoped"]
const DISPLAY_RULES := ["scope_only",
	"scope_with_subject", "scope_with_kind"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible",
	"reason", "rule", "outcome",
	"scoped_subject", "scope_source",
	"scope_kind", "inclusion_rule",
	"exclusion_rule", "scope_change_trigger",
	"nested_scope_handling", "scope_display_rule",
	"scope_recording", "verify_id",
	"interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_scope":
		return "no scope rowed, so no " \
			+ transition + " is invented; " \
			+ "no-scope distinct from unscoped, " \
			+ "and the surface prints its " \
			+ "no-scope row explicitly"
	if variant == "unscoped" \
			and transition in ["exclude", "nest"]:
		return "nothing scoped yet, so nothing " \
			+ "can " + transition \
			+ "; unscoped distinct from " \
			+ "excluded, nested and no-scope"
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
						+ "; unscoped distinct "
						+ "global, global distinct "
						+ "local, local distinct "
						+ "conditional, conditional "
						+ "distinct included, "
						+ "included distinct "
						+ "excluded, excluded "
						+ "distinct nested, nested "
						+ "distinct ambiguous, "
						+ "ambiguous distinct "
						+ "no-scope, nested distinct "
						+ "unscoped",
					"outcome": variant,
					"scoped_subject":
						"individual tile, "
						+ "designation overlay "
						+ "entry, footprint cell, "
						+ "visibility entry or "
						+ "standing tile entry as "
						+ "rowed for " + surface
						+ "; absence stated in "
						+ "words, never assumed",
					"scope_source":
						"tile definition, "
						+ "designation state, "
						+ "footprint definition, "
						+ "visibility state or no "
						+ "source as rowed; a scope "
						+ "taken from an unrowed "
						+ "source refused, absence "
						+ "stated in words",
					"scope_kind":
						"global, local, "
						+ "conditional, excluded or "
						+ "none as rowed, never a "
						+ "blended or unnamed kind; "
						+ "excluded invented "
						+ "contrary to rows refused",
					"inclusion_rule":
						"rowed inclusion rule "
						+ "deciding each scope "
						+ "before it counts as "
						+ "global, local, "
						+ "conditional or included; "
						+ "inclusion by display "
						+ "accident refused, "
						+ "selection 50 cited",
					"exclusion_rule":
						"rowed exclusion rule "
						+ "deciding each exclusion "
						+ "before it counts as "
						+ "excluded; an excluded "
						+ "subject never displayed "
						+ "as included, boundary 45 "
						+ "cited",
					"scope_change_trigger":
						"rowed scope-change "
						+ "trigger stating what is "
						+ "kept, what is discarded "
						+ "and the point past which "
						+ "a further scope counts as "
						+ "nested rather than "
						+ "unscoped; changing scope "
						+ "without its rowed "
						+ "trigger refused, no "
						+ "invented classic trigger",
					"nested_scope_handling":
						"rowed nested-scope "
						+ "handling: nested scopes "
						+ "held, returned, "
						+ "prioritised, merged, "
						+ "released or left "
						+ "unscoped; nested never "
						+ "presented unscoped, "
						+ "conditional never global, "
						+ "failure 47 and absence "
						+ "43 cited",
					"scope_display_rule":
						"rowed display rule; an "
						+ "excluded tile never "
						+ "displayed as included in "
						+ "a designation, and a "
						+ "neighbouring tile sharing "
						+ "an inclusion is "
						+ "distinguished, never "
						+ "silently shared, "
						+ "correspondence 62 cited",
					"scope_recording":
						"scope, include, exclude, "
						+ "nest and scope-change "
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
	return {"scopes": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func _kind_source_ok(kind: String,
		source: String) -> bool:
	if kind == "none":
		return source == "no_source"
	return source in SOURCES \
		and source != "no_source"


static func define(state: Dictionary, pid: String,
		surface: String, kind: String,
		source: String, subject: String,
		subject_kind: String, contents: String,
		inclusion_rule: String,
		exclusion_rule: String,
		change_trigger: String,
		nested_handling: String,
		display_rule: String) -> Dictionary:
	if state["scopes"].has(pid):
		return _refuse("duplicate scope id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed scope kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_scope(state, pid, surface)
	if source not in SOURCES:
		return _refuse("scope taken from an "
			+ "unrowed source refused")
	if not _kind_source_ok(kind, source):
		return _refuse("scope kind invented "
			+ "contrary to its rowed source "
			+ "refused")
	if subject == "":
		return _refuse("scoped subject must be "
			+ "rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed scoped subject "
			+ "kind; subjects are rowed, "
			+ "never assumed")
	if inclusion_rule not in INCLUSION_RULES:
		return _refuse("unrowed inclusion rule "
			+ "refused")
	if exclusion_rule not in EXCLUSION_RULES:
		return _refuse("unrowed exclusion rule "
			+ "refused")
	if change_trigger == "":
		return _refuse("scope-change trigger "
			+ "must be rowed; absence stated, "
			+ "never blank")
	if nested_handling not in NESTED_HANDLINGS:
		return _refuse("unrowed nested-scope "
			+ "handling refused")
	if display_rule not in DISPLAY_RULES:
		return _refuse("unrowed scope display "
			+ "rule refused")
	state["scopes"][pid] = {
		"id": pid, "surface": surface,
		"kind": kind, "source": source,
		"subject": subject,
		"subject_kind": subject_kind,
		"contents": contents,
		"inclusion_rule": inclusion_rule,
		"exclusion_rule": exclusion_rule,
		"change_trigger": change_trigger,
		"nested_handling": nested_handling,
		"display_rule": display_rule,
		"scope_name": "", "previous_scope": "",
		"excluded_scope": "",
		"display_kind": kind,
		"nested_with": "", "merged_into": "",
		"variant": "unscoped",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unscoped"}


static func define_no_scope(state: Dictionary,
		pid: String, surface: String) -> Dictionary:
	if state["scopes"].has(pid):
		return _refuse("duplicate scope id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["scopes"][pid] = {
		"id": pid, "surface": surface,
		"kind": "none", "source": "no_source",
		"subject":
			"absent: no scoped subject rowed",
		"subject_kind": "individual_tile",
		"contents": "",
		"inclusion_rule": "tile_inclusion",
		"exclusion_rule": "tile_exclusion",
		"change_trigger":
			"absent: no trigger rowed",
		"nested_handling": "held",
		"display_rule": "scope_only",
		"scope_name": "", "previous_scope": "",
		"excluded_scope": "",
		"display_kind": "none",
		"nested_with": "", "merged_into": "",
		"variant": "no_scope",
		"events": ["no_scope"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_scope"}


static func _entry(state: Dictionary,
		pid: String) -> Dictionary:
	return state["scopes"].get(pid, {})


static func _sharer(state: Dictionary,
		pid: String, scope_name: String) -> String:
	var e := _entry(state, pid)
	for other_id in state["scopes"]:
		if other_id == pid:
			continue
		var o: Dictionary = state["scopes"][other_id]
		if o["contents"] == e["contents"]:
			continue
		if o["scope_name"] == scope_name \
				and scope_name != "":
			return other_id
	return ""


static func _attach(state: Dictionary,
		pid: String, scope_name: String,
		verb: String) -> Dictionary:
	var e := _entry(state, pid)
	var other := _sharer(state, pid, scope_name)
	if other != "":
		match e["nested_handling"]:
			"returned":
				e["events"].append(
					"nested:returned")
				return _refuse("nested scope "
					+ "returned to its holder; "
					+ "nested distinct from "
					+ "unscoped, never silently "
					+ "shared")
			"released", "left_unscoped":
				e["scope_name"] = ""
				e["variant"] = "nested"
				e["nested_with"] = other
				e["events"].append(
					"nested:" + verb)
				return {"ok": true,
					"outcome": "nested",
					"nested_with": other}
			"merged":
				e["scope_name"] = scope_name
				e["variant"] = "nested"
				e["nested_with"] = other
				e["merged_into"] = other
				e["events"].append(
					"nested:merged")
				return {"ok": true,
					"outcome": "nested",
					"nested_with": other}
			"prioritised":
				e["scope_name"] = scope_name
				e["variant"] = "nested"
				e["nested_with"] = other
				e["events"].append(
					"nested:prioritised")
				return {"ok": true,
					"outcome": "nested",
					"nested_with": other}
			_:  # held: ambiguous pending rowing
				e["scope_name"] = scope_name
				e["variant"] = "ambiguous"
				e["nested_with"] = other
				e["events"].append(
					"nested:held")
				return {"ok": true,
					"outcome": "ambiguous",
					"nested_with": other}
	e["scope_name"] = scope_name
	e["nested_with"] = ""
	e["merged_into"] = ""
	e["events"].append(verb + ":" + scope_name)
	return {"ok": true, "outcome": "attached"}


static func scope(state: Dictionary, pid: String,
		scope_name: String, source: String,
		inclusion_rule: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown scope")
	if e["variant"] == "no_scope":
		return _refuse("no scope rowed; no scope "
			+ "invented, no-scope distinct "
			+ "from unscoped")
	if e["variant"] != "unscoped":
		return _refuse("scope already taken; "
			+ "scope change only on its rowed "
			+ "trigger")
	if source != e["source"]:
		return _refuse("scope taken from an "
			+ "unrowed source refused")
	if inclusion_rule != e["inclusion_rule"]:
		return _refuse("inclusion contrary to "
			+ "its rowed inclusion rule "
			+ "refused; never by display "
			+ "accident")
	if scope_name == "":
		return _refuse("scope must be rowed; "
			+ "absence stated, never blank")
	if e["kind"] == "excluded":
		e["excluded_scope"] = scope_name
		e["variant"] = "excluded"
		e["events"].append("scope:excluded")
		return {"ok": true, "outcome": "excluded"}
	var r := _attach(state, pid, scope_name,
		"scope")
	if not r["ok"]:
		return r
	if r["outcome"] == "attached":
		e["variant"] = "included"
		r["outcome"] = "included"
	return r


static func present_kind(state: Dictionary,
		pid: String, kind: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown scope")
	if kind != e["kind"]:
		return _refuse("scope kind invented "
			+ "contrary to rows refused; "
			+ "global, local, conditional "
			+ "and excluded only where rowed, "
			+ "conditional never global")
	if e["variant"] != "included":
		return _refuse("only an included subject "
			+ "presents by kind; "
			+ str(e["variant"])
			+ " distinct from included")
	e["variant"] = kind
	e["display_kind"] = kind
	e["events"].append("present:" + kind)
	return {"ok": true, "outcome": kind}


static func exclude(state: Dictionary,
		pid: String, exclusion_rule: String,
		trigger: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown scope")
	if e["variant"] not in ["included", "global",
			"local", "conditional"]:
		return _refuse("nothing included to "
			+ "exclude; " + str(e["variant"])
			+ " distinct from excluded")
	if exclusion_rule != e["exclusion_rule"]:
		return _refuse("excluded invented "
			+ "contrary to rows refused; "
			+ "exclusion only on its rowed "
			+ "exclusion rule")
	if trigger != e["change_trigger"]:
		return _refuse("scope changed without "
			+ "its rowed trigger refused; no "
			+ "invented classic trigger")
	e["excluded_scope"] = e["scope_name"]
	e["previous_scope"] = e["scope_name"]
	e["scope_name"] = ""
	e["variant"] = "excluded"
	e["events"].append("exclude:"
		+ e["excluded_scope"])
	return {"ok": true, "outcome": "excluded"}


static func include(state: Dictionary,
		pid: String, inclusion_rule: String,
		trigger: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown scope")
	if e["variant"] != "excluded":
		return _refuse("only an excluded subject "
			+ "is included again; "
			+ str(e["variant"])
			+ " distinct from excluded, "
			+ "unscoped scopes first")
	if inclusion_rule != e["inclusion_rule"]:
		return _refuse("inclusion contrary to "
			+ "its rowed inclusion rule "
			+ "refused")
	if trigger != e["change_trigger"]:
		return _refuse("scope changed without "
			+ "its rowed trigger refused; no "
			+ "invented classic trigger")
	var restored: String = e["excluded_scope"]
	var r := _attach(state, pid, restored,
		"include")
	if not r["ok"]:
		return r
	e["excluded_scope"] = ""
	e["previous_scope"] = ""
	if r["outcome"] == "attached":
		e["variant"] = "included"
		r["outcome"] = "included"
	return r


static func nest(state: Dictionary, pid: String,
		parent_scope: String,
		source: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown scope")
	if e["variant"] not in ["included", "global",
			"local", "conditional"]:
		return _refuse("only an included subject "
			+ "nests; " + str(e["variant"])
			+ " distinct from nested, nested "
			+ "never unscoped")
	if source != e["source"]:
		return _refuse("scope taken from an "
			+ "unrowed source refused")
	if parent_scope == "" \
			or parent_scope == e["scope_name"]:
		return _refuse("nested scope needs a "
			+ "rowed parent scope distinct "
			+ "from its own; absence stated, "
			+ "never blank")
	var parent := _sharer(state, pid,
		parent_scope)
	if parent == "":
		return _refuse("nested scope without a "
			+ "rowed parent holder refused; "
			+ "nesting never silent")
	var before: String = e["scope_name"]
	var r := _attach(state, pid, parent_scope,
		"nest")
	if not r["ok"]:
		return r
	e["previous_scope"] = before
	return r


static func change_scope(state: Dictionary,
		pid: String, scope_name: String,
		trigger: String,
		source: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown scope")
	if e["variant"] in ["unscoped", "no_scope",
			"excluded"]:
		return _refuse("nothing scoped to "
			+ "change; " + str(e["variant"])
			+ " distinct from included")
	if trigger != e["change_trigger"]:
		return _refuse("scope changed without "
			+ "its rowed trigger refused; no "
			+ "invented classic trigger")
	if source != e["source"]:
		return _refuse("scope taken from an "
			+ "unrowed source refused")
	if scope_name == "" \
			or scope_name == e["scope_name"]:
		return _refuse("scope change to an "
			+ "absent or unchanged scope "
			+ "refused")
	var before: String = e["scope_name"]
	var r := _attach(state, pid, scope_name,
		"change")
	if not r["ok"]:
		return r
	e["previous_scope"] = before
	if r["outcome"] == "attached":
		e["variant"] = "included"
		e["display_kind"] = e["kind"]
		r["outcome"] = "included"
		r["previous_scope"] = before
	return r


static func display(state: Dictionary,
		pid: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown scope")
	if e["variant"] in ["unscoped", "no_scope"]:
		return {"ok": true,
			"outcome": e["variant"], "text": ""}
	if e["variant"] == "excluded":
		# Hazard 1 repaired: an excluded tile
		# is shown excluded, never displayed
		# as included in a designation.
		return {"ok": true, "outcome": "excluded",
			"text": "excluded: "
				+ e["excluded_scope"]
				+ " (" + e["subject"] + ")"}
	var text: String = e["scope_name"]
	if e["variant"] in ["nested", "ambiguous"] \
			and text != "":
		# A neighbouring tile sharing an
		# inclusion is distinguished by
		# subject, never silently shared.
		text += " (" + e["subject"] + ")"
		return {"ok": true,
			"outcome": e["variant"],
			"text": text}
	if e["variant"] == "nested":
		return {"ok": true, "outcome": "nested",
			"text": "nested (" + e["subject"]
				+ ")"}
	match e["display_rule"]:
		"scope_with_subject":
			text += " (" + e["subject"] + ")"
		"scope_with_kind":
			text += " [" + e["kind"] + "]"
	return {"ok": true, "outcome": e["variant"],
		"text": text}


static func present_as(state: Dictionary,
		pid: String, variant: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown scope")
	if variant != e["variant"]:
		return _refuse("presenting "
			+ str(e["variant"]) + " as "
			+ variant + " refused; variants "
			+ "are distinct, nested never "
			+ "unscoped, conditional never "
			+ "global, excluded never "
			+ "included, no-scope never "
			+ "unscoped")
	return {"ok": true, "outcome": variant}


static func save_state(state: Dictionary) -> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) -> Dictionary:
	if not saved.has("scopes"):
		return _refuse("saved state without "
			+ "scopes refused")
	for pid in saved["scopes"]:
		var e: Dictionary = saved["scopes"][pid]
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
			return _refuse("forged scope kind "
				+ "contrary to its source "
				+ "refused")
		if e["variant"] == "no_scope" \
				and e["scope_name"] != "":
			return _refuse("forged no-scope "
				+ "carrying a scope refused; "
				+ "no-scope never unscoped")
		if e["variant"] == "unscoped" \
				and e["scope_name"] != "":
			return _refuse("forged unscoped "
				+ "carrying a scope refused")
		if e["variant"] in ["included", "global",
				"local", "conditional",
				"ambiguous"] \
				and e["scope_name"] == "":
			return _refuse("forged included "
				+ "without a scope refused")
		if e["variant"] in ["global", "local",
				"conditional"] \
				and e["variant"] != e["kind"]:
			return _refuse("forged scope kind "
				+ "presented contrary to rows "
				+ "refused; conditional never "
				+ "global, excluded invented "
				+ "contrary to rows")
		if e["variant"] == "excluded" \
				and e["excluded_scope"] == "":
			return _refuse("forged excluded "
				+ "without an excluded scope "
				+ "refused")
		if e["variant"] in ["nested",
				"ambiguous"] \
				and e["nested_with"] == "":
			return _refuse("forged nested "
				+ "without a parent refused; "
				+ "nested never unscoped")
		# Hazard 1 repaired on reload: a
		# conditional scope displayed as
		# global, or an excluded tile
		# displayed as included.
		if e["display_kind"] != e["kind"]:
			return _refuse("forged display kind "
				+ "contrary to its rowed kind "
				+ "refused; conditional never "
				+ "displayed global")
		# Hazard 2 repaired: a scope-changed
		# tile reverting to its earlier scope
		# after save/load where the rowed
		# trigger had already fired.
		if e["previous_scope"] != "" \
				and e["previous_scope"] \
					== e["scope_name"]:
			return _refuse("forged scope-changed "
				+ "reverting to its earlier "
				+ "scope refused")
		if e["verify_id"] != VERIFY_ID:
			return _refuse("forged verify id "
				+ "refused")
	return {"ok": true, "state": saved}
