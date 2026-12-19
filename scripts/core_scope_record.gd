extends RefCounted

## Prompt 1.40 sole owner: core scope forms.
## Host Prompt 1.39 cited, restated none. Template
## Prompt 70.71 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.71 and VERIFY-76-01-F15-1-40-scope.
## Registers 140.56/444.53 cited by label only.
## Classification (75) and boundary (45) for kind
## and edge, partitioning (72) and selection (50)
## for division and choice, granularity (63) and
## measurement (36) for scope resolution and
## threshold basis, failure (47) and absence (43)
## for nested/no-scope handling, correspondence
## (62) for scope mapping, cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no scope, scoped, conditional,
## inclusion, exclusion, nested-scope or
## applicability token in announcements, d_init,
## init, interface or world_gen text. d_init prose
## names only the Local view during embark and a
## global seed cap; interface names setup, options,
## mode and legends/arena binds. No scoped subject,
## scope source, scope kind, inclusion rule,
## exclusion rule, scope-change trigger,
## nested-scope handling, scope display rule or
## scope recording rule for core surfaces is named.
## That prose and those binds are not generalised
## into a classic core scope rule. No invented
## classic scope behaviour and no v50/Steam
## behaviour is claimed. Every ruling below is
## interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core entry
## displayed as global while its rowed scope was
## conditional, while a second entry silently
## inherits that global scope, is refused
## (conditional displayed as global, any display
## kind contrary to its rowed kind, and one scope
## silently shared across differing subjects unless
## merged nested handling is rowed); a scope-changed
## entry reverting to its earlier scope after
## save/load where the rowed trigger had already
## fired is refused on load. A scope taken from an
## unrowed source, changed without its rowed
## trigger, or excluded invented contrary to rows
## is refused. Unscoped, global, local, conditional,
## included, excluded, nested, ambiguous and
## no-scope never collapse.

const VERIFY_ROW := "VERIFY-76-01-F15-1-40-scope"
const TEMPLATE_OWNER := "70.71"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["main_menu_entries",
    "mode_selection_entries", "setup_entries",
    "options_entries", "continue_and_quit_entries"]
const TRANSITIONS := ["scope", "include",
    "exclude", "nest"]
const VARIANTS := ["unscoped", "global", "local",
    "conditional", "included", "excluded", "nested",
    "ambiguous", "no_scope"]
const KINDS := ["global", "local", "conditional",
    "excluded", "none"]
const SOURCES := ["menu_definition",
    "mode_selection", "setup_state", "options_state",
    "none"]
const SUBJECT_KINDS := ["menu_entry", "mode_entry",
    "setup_entry", "option_entry",
    "standing_core_entry", "none"]
const NESTED_HANDLINGS := ["held", "returned",
    "prioritised", "merged", "released",
    "left_unscoped", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "mode_selection_entries/nest":
        "no nested mode-entry scopes interim: mode entries keep one flat rowed scope, and a nested mode scope would make one selection applicable under two scopes at once",
    "continue_and_quit_entries/nest":
        "no nested continue/quit scopes interim: continue and quit are terminal entries, and nesting their scope would make leaving or resuming applicable under two scopes at once",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "scoped subject stated (individual menu entry, mode entry, setup entry, option entry or standing core entry as rowed); absence of a scoped subject stated in words, interim"
                var source := "scope source stated (menu definition, mode selection, setup state or options state as rowed), exactly as rowed and never assumed; absence of a scope source stated in words, interim"
                var kind := "scope kind stated (global, local, conditional, excluded or none as rowed), never a blended or unnamed kind, interim"
                var inclusion := "inclusion rule stated exactly; inclusion only on the rowed inclusion rule, never by display accident or an unrowed source, interim"
                var exclusion := "exclusion rule stated exactly; exclusion only on the rowed exclusion rule, excluded invented contrary to rows refused, interim"
                var change := "scope-change trigger stated exactly, or no scope change rowed stated in words; scope changed without its rowed trigger is refused, interim"
                var nested := "nested-scope handling stated exactly (held, returned, prioritised, merged, released or left unscoped as rowed), with the point past which a further scope counts as nested rather than merely unscoped, interim"
                var display := "scope display rule stated exactly, at its rowed scope resolution; a conditional scope displayed as global is refused, interim"
                var recording := "scope recording stated: scope, include, exclude, nest and scope-change recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unscoped":
                    inclusion = "subject stands unscoped before any scope is taken; unscoped is distinct from global, nested and no-scope, interim"
                elif variant == "global":
                    kind = "global scope only where rowed, at its rowed scope resolution; global distinct from local and conditional, interim"
                elif variant == "local":
                    kind = "local scope only where rowed, bounded exactly as rowed; local distinct from conditional, interim"
                elif variant == "conditional":
                    kind = "conditional scope only where rowed, its condition stated; conditional presented as global is refused, conditional distinct from included, interim"
                elif variant == "included":
                    inclusion = "the subject is included only on the rowed inclusion rule from its rowed source, what is kept stated; included distinct from excluded, interim"
                elif variant == "excluded":
                    exclusion = "the subject is excluded only on the rowed exclusion rule, what is discarded stated; excluded invented contrary to rows is refused, excluded distinct from nested, interim"
                elif variant == "nested":
                    nested = "nested scopes are held, returned, prioritised, merged, released or left unscoped exactly as rowed; nested presented as unscoped is refused, interim"
                elif variant == "ambiguous":
                    nested = "a second unresolved nested scope is labelled ambiguous, never silently settled into the outer or inner scope; ambiguous distinct from no-scope, interim"
                elif variant == "no_scope":
                    subject = "no scoped subject at all, stated in words; the surface prints its no-scope row explicitly"
                    source = "no scope source, stated in words"
                    kind = "scope kind none, stated in words"
                    inclusion = "no inclusion rule, stated in words"
                    exclusion = "no exclusion rule, stated in words"
                    change = "no scope-change trigger, stated in words"
                    nested = "no nested-scope handling rule, stated in words"
                    display = "no scope display rule, stated in words"
                    recording = "no scope record: only the no-scope row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "scoped_subject": subject,
                    "scope_source": source,
                    "scope_kind": kind,
                    "inclusion_rule": inclusion,
                    "exclusion_rule": exclusion,
                    "scope_change_trigger": change,
                    "nested_scope_handling": nested,
                    "scope_display_rule": display,
                    "scope_recording": recording,
                    "presentation": "unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope distinguishable where rowed, with scope source, kind, inclusion rule, exclusion rule and scope-change trigger shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, source, kind, inclusion rule, exclusion rule, scope-change trigger, nested handling, display rule and recording verbatim or print the recomputation point; a scope-changed entry never reverts to its earlier scope and nested never becomes unscoped across a crossing, interim",
                    "distinction": "unscoped/global, global/local, local/conditional, conditional/included, included/excluded, excluded/nested, nested/ambiguous, ambiguous/no-scope and nested/unscoped distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none"


static func _basis_ok(text: String) -> bool:
    return _named(text) and not text.strip_edges() \
        .to_lower().contains("invented")


func create_record(rid: String, surface: String,
        subject: String, subject_kind: String,
        source: String, kind: String,
        inclusion_rule: String, exclusion_rule: String,
        scope_change_trigger: String,
        nested_handling: String,
        display_rule: String, recording: String,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not SOURCES.has(source):
        return {"ok": false, "reason": "unrowed scope source"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed scope kind"}
    if not NESTED_HANDLINGS.has(nested_handling):
        return {"ok": false,
            "reason": "unrowed nested-scope handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if _named(subject) or subject_kind != "none" \
                or source != "none" \
                or nested_handling != "none" \
                or not entries.is_empty() \
                or _named(inclusion_rule) \
                or _named(exclusion_rule) \
                or _named(scope_change_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-scope row carrying subject, source, entries or rules refused: absence stated, never blank, never collapsed into unscoped"}
    else:
        if not _named(subject) or subject_kind == "none":
            return {"ok": false,
                "reason": "scoped subject required"}
        if source == "none":
            return {"ok": false,
                "reason": "scope source required"}
        if not _basis_ok(inclusion_rule):
            return {"ok": false,
                "reason": "inclusion rule with basis in words required"}
        if not _basis_ok(exclusion_rule):
            return {"ok": false,
                "reason": "exclusion rule with basis in words required"}
        if nested_handling == "none":
            return {"ok": false,
                "reason": "nested-scope handling required"}
        if not _basis_ok(display_rule):
            return {"ok": false,
                "reason": "scope display rule with basis in words required"}
        if (surface == "mode_selection_entries" \
                or surface == "continue_and_quit_entries") \
                and nested_handling != "left_unscoped":
            return {"ok": false,
                "reason": "nested scopes on this surface refused interim: flat rowed scope only, left unscoped"}
    var seen_scope := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var escope := String(e.get("scope_id", ""))
        var ekind := String(e.get("scope_kind", ""))
        var edisplay := String(e.get("display_kind", ""))
        if not _named(esubject) or not _named(escope) \
                or not KINDS.has(ekind) or ekind == "none":
            return {"ok": false,
                "reason": "entry subject, scope and kind required"}
        if edisplay != ekind:
            return {"ok": false,
                "reason": "entry displayed under a scope kind contrary to its rowed kind refused: conditional displayed as global hazard"}
        if seen_scope.has(escope) \
                and String(seen_scope[escope]) != esubject \
                and nested_handling != "merged":
            return {"ok": false,
                "reason": "scope silently inherited across differing subjects refused: second entry inheriting a global scope hazard, row merged nested handling or resolve explicitly"}
        seen_scope[escope] = esubject
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "source": source,
        "kind": kind, "rowed_kind": kind,
        "inclusion_rule": inclusion_rule,
        "exclusion_rule": exclusion_rule,
        "scope_change_trigger": scope_change_trigger,
        "nested_handling": nested_handling,
        "display_rule": display_rule,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "scope_id": "", "former_kind": "",
        "former_scope_id": "",
        "scoped": false, "included": false,
        "excluded": false, "nested": false,
        "ambiguous": false, "scope_changed": false,
        "nested_outcome": "",
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return "no_scope"
    if bool(r["ambiguous"]):
        return "ambiguous"
    if bool(r["excluded"]):
        return "excluded"
    if bool(r["nested"]):
        return "nested"
    if bool(r["included"]):
        return "included"
    if not bool(r["scoped"]):
        return "unscoped"
    return String(r["kind"])


func is_scoped(rid: String) -> bool:
    if not _records.has(rid):
        return false
    var r: Dictionary = _records[rid]
    return String(r["kind"]) != "none" \
        and bool(r["scoped"])


func scope_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"kind": String(r["kind"]),
        "scope_id": String(r["scope_id"])}


func apply_scope(rid: String, source: String,
        kind: String, scope_id: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return {"ok": false,
            "reason": "no-scope row cannot take a scope"}
    if source != String(r["source"]):
        return {"ok": false,
            "reason": "scope taken from an unrowed source refused"}
    if kind != String(r["kind"]):
        return {"ok": false,
            "reason": "scope kind contrary to rows refused: conditional presented as global, excluded invented contrary to rows and local as conditional all refused"}
    if not _named(scope_id):
        return {"ok": false, "reason": "scope required"}
    r["scope_id"] = scope_id
    r["scoped"] = true
    if kind == "excluded":
        r["excluded"] = true
    r["events"].append("scope:" + kind + ":" + scope_id)
    return {"ok": true, "variant": present(rid)}


func include(rid: String, rule: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none" or not bool(r["scoped"]):
        return {"ok": false,
            "reason": "unscoped or no-scope subject cannot be included"}
    if rule != String(r["inclusion_rule"]):
        return {"ok": false,
            "reason": "included without its rowed inclusion rule refused"}
    if String(r["kind"]) == "excluded":
        return {"ok": false,
            "reason": "excluded scope cannot be included contrary to rows"}
    r["included"] = true
    r["excluded"] = false
    r["events"].append("include")
    return {"ok": true, "variant": present(rid)}


func exclude(rid: String, rule: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none" or not bool(r["scoped"]):
        return {"ok": false,
            "reason": "unscoped or no-scope subject cannot be excluded"}
    if rule != String(r["exclusion_rule"]):
        return {"ok": false,
            "reason": "excluded invented contrary to rows refused: exclusion only on its rowed exclusion rule"}
    r["excluded"] = true
    r["included"] = false
    r["events"].append("exclude")
    return {"ok": true, "variant": present(rid)}


func change_scope(rid: String, trigger: String,
        new_kind: String, new_scope_id: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return {"ok": false,
            "reason": "no-scope row cannot change scope"}
    if not _named(String(r["scope_change_trigger"])) \
            or trigger != String(r["scope_change_trigger"]):
        return {"ok": false,
            "reason": "scope changed without its rowed trigger refused"}
    if not bool(r["scoped"]):
        return {"ok": false,
            "reason": "unscoped subject cannot change scope"}
    if not KINDS.has(new_kind) or new_kind == "none" \
            or not _named(new_scope_id):
        return {"ok": false,
            "reason": "new scope kind and scope required"}
    if new_kind == String(r["kind"]) \
            and new_scope_id == String(r["scope_id"]):
        return {"ok": false,
            "reason": "scope change to the same scope refused"}
    r["former_kind"] = String(r["kind"])
    r["former_scope_id"] = String(r["scope_id"])
    r["kind"] = new_kind
    r["scope_id"] = new_scope_id
    r["scope_changed"] = true
    r["included"] = false
    r["nested"] = false
    r["ambiguous"] = false
    r["excluded"] = new_kind == "excluded"
    r["events"].append("change_scope:" + new_kind
        + ":" + new_scope_id)
    return {"ok": true, "variant": present(rid)}


func nest(rid: String, parent_subject: String,
        parent_scope_id: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none" or not bool(r["scoped"]):
        return {"ok": false,
            "reason": "unscoped or no-scope subject cannot nest: nested is not merely unscoped"}
    if String(r["surface"]) == "mode_selection_entries" \
            or String(r["surface"]) == "continue_and_quit_entries":
        return {"ok": false,
            "reason": "nested scopes on this surface refused interim"}
    if not _named(parent_subject) \
            or parent_subject == String(r["subject"]) \
            or not _named(parent_scope_id) \
            or parent_scope_id == String(r["scope_id"]):
        return {"ok": false,
            "reason": "nested parent subject and outer scope must differ"}
    var handling := String(r["nested_handling"])
    if bool(r["nested"]) and not bool(r["ambiguous"]):
        r["ambiguous"] = true
        r["events"].append("nest:ambiguous")
        return {"ok": true, "variant": present(rid),
            "outcome": "ambiguous"}
    r["nested"] = true
    r["nested_outcome"] = handling
    r["events"].append("nest:" + handling)
    return {"ok": true, "variant": present(rid),
        "outcome": handling}


func save_records() -> Dictionary:
    var out := {}
    for rid in _records:
        var r: Dictionary = _records[rid].duplicate(true)
        r["variant"] = present(String(rid))
        out[rid] = r
    return out


func load_records(data: Dictionary) -> Dictionary:
    var loaded := {}
    for rid in data:
        var r: Dictionary = data[rid]
        var kind := String(r.get("kind", ""))
        var source := String(r.get("source", ""))
        if not KINDS.has(kind) or not SOURCES.has(source):
            return {"ok": false,
                "reason": "forged unrowed kind or source refused"}
        if not bool(r.get("scope_changed", false)) \
                and kind != String(r.get("rowed_kind", kind)):
            return {"ok": false,
                "reason": "forged kind contrary to rows refused: conditional as global, excluded invented contrary to rows"}
        if kind == "none":
            if bool(r.get("scoped", false)) \
                    or String(r.get("variant", "")) == "unscoped":
                return {"ok": false,
                    "reason": "forged no-scope carrying a scope or presented unscoped refused"}
        else:
            if bool(r.get("scope_changed", false)) \
                    and kind == String(r.get("former_kind", "")) \
                    and String(r.get("scope_id", "")) \
                        == String(r.get("former_scope_id", "")):
                return {"ok": false,
                    "reason": "forged scope-changed entry reverting to its earlier scope after save/load refused where the rowed trigger had already fired"}
            if kind == "conditional" \
                    and String(r.get("variant", "")) == "global":
                return {"ok": false,
                    "reason": "forged conditional presented as global refused"}
            if bool(r.get("nested", false)) \
                    and String(r.get("variant", "")) == "unscoped":
                return {"ok": false,
                    "reason": "forged nested presented unscoped refused"}
            if bool(r.get("excluded", false)) \
                    and String(r.get("variant", "")) == "included":
                return {"ok": false,
                    "reason": "forged excluded presented included refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var esubject := String(e.get("subject", ""))
                var escope := String(e.get("scope_id", ""))
                var ekind := String(e.get("scope_kind", ""))
                var edisplay := String(e.get("display_kind", ""))
                if edisplay != ekind:
                    return {"ok": false,
                        "reason": "forged entry displayed under a scope kind contrary to its rowed kind refused"}
                if seen.has(escope) \
                        and String(seen[escope]) != esubject \
                        and String(r.get("nested_handling", "")) != "merged":
                    return {"ok": false,
                        "reason": "forged silently inherited scope hazard refused"}
                seen[escope] = esubject
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
