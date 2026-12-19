extends RefCounted

## Prompt 1.39 sole owner: core classification forms.
## Host Prompt 1.38 cited, restated none. Template
## Prompt 70.70 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.70 and VERIFY-75-01-F15-1-39-classification.
## Registers 140.55/444.52 cited by label only.
## Naming (74) and partitioning (72) for label and
## division, equivalence (49) and selection (50) for
## sameness and choice, granularity (63) and
## measurement (36) for class resolution and
## threshold basis, failure (47) and absence (43)
## for overlap/no-class handling, correspondence
## (62) for class mapping, cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no classification or category
## token at all in announcements, d_init, init,
## interface or world_gen text: only mode and
## legends/arena binds in interface.txt and embark
## points and civilisation totals in world_gen.txt.
## No classified subject, class source, class kind,
## class assignment rule, reclassification trigger,
## overlapping-class handling, class display rule
## or class recording rule for core surfaces is
## named. Those binds are not generalised into a
## classic core classification rule. No invented
## classic classification behaviour and no
## v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## surface displaying an invented single class for
## a subject whose rowed class was multiple while
## an overlapping subject silently shares that
## class is refused (multiple presented as single,
## a multiple entry displayed under one class
## alone, and a class silently shared across
## differing subjects unless merged overlapping is
## rowed); a reclassified subject reverting to its
## former class after save/load where the rowed
## trigger had already fired is refused on load.
## A class assigned from an unrowed source,
## reclassified without its rowed trigger, or
## excluded invented contrary to rows is refused.
## Unclassified, classified, single, multiple,
## overlapping, reclassified, excluded, ambiguous
## and no-class never collapse.

const VERIFY_ROW := "VERIFY-75-01-F15-1-39-classification"
const TEMPLATE_OWNER := "70.70"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_entry", "mode_selection",
    "world_entry", "fortress_entry",
    "core_option_list", "start_flow_entry"]
const TRANSITIONS := ["classify", "assign",
    "reclassify", "overlap"]
const VARIANTS := ["unclassified", "classified",
    "single", "multiple", "overlapping",
    "reclassified", "excluded", "ambiguous",
    "no_class"]
const KINDS := ["single", "multiple",
    "overlapping", "excluded", "none"]
const SOURCES := ["player_selection",
    "generated_world_state", "saved_state",
    "mode_definition", "default_setting", "none"]
const SUBJECT_KINDS := ["game_mode_entry",
    "world_entry", "fortress_entry", "option_entry",
    "core_record", "none"]
const OVERLAP_HANDLINGS := ["held", "returned",
    "merged", "released", "excluded",
    "left_unclassified", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "title_entry/reclassify":
        "no reclassification of title entries interim: a title entry keeps its rowed class, and reclassifying it would silently change every established title reference",
    "mode_selection/overlap":
        "no overlapping mode classes interim: mode entries are rowed single and distinct, and a shared mode class would make a selection name two subjects at once",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "classified subject stated (game-mode entry, world entry, fortress entry, option entry or core record as rowed); absence of a classified subject stated in words, interim"
                var source := "class source stated (player selection, generated world state, saved state, mode definition or default setting as rowed), exactly as rowed and never assumed; absence of a class source stated in words, interim"
                var kind := "class kind stated (single, multiple, overlapping, excluded or none as rowed), never a blended or unnamed kind, interim"
                var assignment := "class assignment rule stated exactly; classification only on the rowed assignment rule, never by display accident or an unrowed source, interim"
                var reclassification := "reclassification trigger stated exactly, or no reclassification rowed stated in words; reclassified without its rowed trigger is refused, interim"
                var overlap := "overlapping-class handling stated exactly (held, returned, merged, released, excluded or left unclassified as rowed), with the point past which a further class counts as overlapping rather than merely unclassified, interim"
                var display := "class display rule stated exactly, at its rowed class resolution; a multiple class displayed as an invented single class is refused, interim"
                var recording := "class recording stated: classify, assign, reclassify and overlap recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unclassified":
                    assignment = "subject stands unclassified before any assignment; unclassified is distinct from overlapping and from no-class, interim"
                elif variant == "classified":
                    assignment = "the subject is classified only on the rowed assignment rule from its rowed source; a class assigned from an unrowed source is refused, classified distinct from single, interim"
                elif variant == "single":
                    kind = "single class only where rowed, exactly one class at its rowed resolution; single distinct from multiple, interim"
                elif variant == "multiple":
                    kind = "multiple classes only where rowed, every rowed class displayed, never an invented single class; multiple distinct from overlapping, interim"
                elif variant == "overlapping":
                    overlap = "overlapping classes are held, returned, merged, released, excluded or left unclassified exactly as rowed; overlapping presented as unclassified is refused, interim"
                elif variant == "reclassified":
                    reclassification = "the subject is reclassified only past the rowed trigger, former class recorded; reclassified presented as single, or reverting to its former class after save/load, is refused, interim"
                elif variant == "excluded":
                    kind = "excluded only where rowed, the excluded-from classes stated; excluded invented contrary to rows is refused, excluded distinct from ambiguous, interim"
                elif variant == "ambiguous":
                    overlap = "a second unresolved overlap is labelled ambiguous, never silently settled into single or overlapping; ambiguous distinct from no-class, interim"
                elif variant == "no_class":
                    subject = "no classified subject at all, stated in words; the surface prints its no-class row explicitly"
                    source = "no class source, stated in words"
                    kind = "class kind none, stated in words"
                    assignment = "no class assignment rule, stated in words"
                    reclassification = "no reclassification trigger, stated in words"
                    overlap = "no overlapping-class handling rule, stated in words"
                    display = "no class display rule, stated in words"
                    recording = "no class record: only the no-class row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "classified_subject": subject,
                    "class_source": source,
                    "class_kind": kind,
                    "class_assignment_rule": assignment,
                    "reclassification_trigger": reclassification,
                    "overlapping_class_handling": overlap,
                    "class_display_rule": display,
                    "class_recording": recording,
                    "presentation": "unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class distinguishable where rowed, with class source, kind, assignment rule and reclassification trigger shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, source, kind, assignment rule, reclassification trigger, overlapping handling, display rule and recording verbatim or print the recomputation point; reclassified never reverts to its former class and overlapping never becomes unclassified across a crossing, interim",
                    "distinction": "unclassified/classified, classified/single, single/multiple, multiple/overlapping, overlapping/reclassified, reclassified/excluded, excluded/ambiguous, ambiguous/no-class and overlapping/unclassified distinct, interim",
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


static func _count_ok(kind: String, count: int) -> bool:
    if kind == "single":
        return count == 1
    if kind == "multiple" or kind == "overlapping":
        return count >= 2
    if kind == "excluded":
        return count >= 1
    return count == 0


func create_record(rid: String, surface: String,
        subject: String, subject_kind: String,
        source: String, kind: String,
        assignment_rule: String,
        reclassification_trigger: String,
        overlap_handling: String,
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
        return {"ok": false, "reason": "unrowed class source"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed class kind"}
    if not OVERLAP_HANDLINGS.has(overlap_handling):
        return {"ok": false,
            "reason": "unrowed overlapping-class handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if _named(subject) or subject_kind != "none" \
                or source != "none" \
                or overlap_handling != "none" \
                or not entries.is_empty() \
                or _named(assignment_rule) \
                or _named(reclassification_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-class row carrying subject, source, entries or rules refused: absence stated, never blank, never collapsed into unclassified"}
    else:
        if not _named(subject) or subject_kind == "none":
            return {"ok": false,
                "reason": "classified subject required"}
        if source == "none":
            return {"ok": false,
                "reason": "class source required"}
        if not _basis_ok(assignment_rule):
            return {"ok": false,
                "reason": "class assignment rule with basis in words required"}
        if overlap_handling == "none":
            return {"ok": false,
                "reason": "overlapping-class handling required"}
        if not _basis_ok(display_rule):
            return {"ok": false,
                "reason": "class display rule with basis in words required"}
        if surface == "title_entry" \
                and _named(reclassification_trigger):
            return {"ok": false,
                "reason": "reclassification of title entries refused interim"}
        if surface == "mode_selection" \
                and kind != "single":
            return {"ok": false,
                "reason": "overlapping or multiple mode classes refused interim: mode entries rowed single"}
    var seen_class := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var eclasses: Array = e.get("classes", [])
        var edisplay := String(e.get("display_class", ""))
        if not _named(esubject) or eclasses.is_empty():
            return {"ok": false,
                "reason": "entry subject and classes required"}
        if eclasses.size() > 1 and eclasses.has(edisplay):
            return {"ok": false,
                "reason": "multiple entry displayed under an invented single class refused: display every rowed class"}
        for c in eclasses:
            var cname := String(c)
            if seen_class.has(cname) \
                    and String(seen_class[cname]) != esubject \
                    and overlap_handling != "merged":
                return {"ok": false,
                    "reason": "class silently shared across differing subjects refused: overlapping subject sharing a multiple subject's class hazard, row merged overlapping or resolve explicitly"}
            seen_class[cname] = esubject
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "source": source,
        "kind": kind, "rowed_kind": kind,
        "assignment_rule": assignment_rule,
        "reclassification_trigger": reclassification_trigger,
        "overlap_handling": overlap_handling,
        "display_rule": display_rule,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "classes": [], "former_classes": [],
        "reclassified": false, "overlapping": false,
        "ambiguous": false, "excluded": false,
        "overlap_outcome": "",
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return "no_class"
    if bool(r["ambiguous"]):
        return "ambiguous"
    if bool(r["excluded"]):
        return "excluded"
    if bool(r["overlapping"]):
        return "overlapping"
    if bool(r["reclassified"]):
        return "reclassified"
    if (r["classes"] as Array).is_empty():
        return "unclassified"
    return String(r["kind"])


func is_classified(rid: String) -> bool:
    if not _records.has(rid):
        return false
    var r: Dictionary = _records[rid]
    return String(r["kind"]) != "none" \
        and not (r["classes"] as Array).is_empty()


func classes_of(rid: String) -> Array:
    if not _records.has(rid):
        return []
    return (_records[rid]["classes"] as Array).duplicate()


func assign_classes(rid: String, source: String,
        kind: String, classes: Array) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return {"ok": false,
            "reason": "no-class row cannot take a class"}
    if source != String(r["source"]):
        return {"ok": false,
            "reason": "class assigned from an unrowed source refused"}
    if kind != String(r["kind"]):
        return {"ok": false,
            "reason": "class kind contrary to rows refused: multiple presented as invented single, excluded invented contrary to rows and single as multiple all refused"}
    if not _count_ok(kind, classes.size()):
        return {"ok": false,
            "reason": "class count contrary to rowed kind refused"}
    for c in classes:
        if not _named(String(c)):
            return {"ok": false, "reason": "class required"}
    r["classes"] = classes.duplicate()
    if kind == "excluded":
        r["excluded"] = true
    if kind == "overlapping":
        r["overlapping"] = true
        r["overlap_outcome"] = String(r["overlap_handling"])
    r["events"].append("assign:" + ",".join(
        PackedStringArray(classes)))
    return {"ok": true, "variant": present(rid)}


func reclassify(rid: String, trigger: String,
        new_classes: Array) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return {"ok": false,
            "reason": "no-class row cannot be reclassified"}
    if String(r["surface"]) == "title_entry":
        return {"ok": false,
            "reason": "reclassification of title entries refused interim"}
    if not _named(String(r["reclassification_trigger"])) \
            or trigger != String(r["reclassification_trigger"]):
        return {"ok": false,
            "reason": "reclassified without its rowed trigger refused"}
    if (r["classes"] as Array).is_empty():
        return {"ok": false,
            "reason": "unclassified subject cannot be reclassified"}
    if not _count_ok(String(r["kind"]), new_classes.size()):
        return {"ok": false,
            "reason": "reclassified class count contrary to rowed kind refused"}
    if new_classes == r["classes"]:
        return {"ok": false,
            "reason": "reclassification to the same class refused"}
    r["former_classes"] = (r["classes"] as Array).duplicate()
    r["classes"] = new_classes.duplicate()
    r["reclassified"] = true
    r["events"].append("reclassify:" + ",".join(
        PackedStringArray(new_classes)))
    return {"ok": true, "variant": present(rid)}


func overlap(rid: String, other_subject: String,
        shared_class: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return {"ok": false,
            "reason": "no-class row cannot overlap"}
    if String(r["surface"]) == "mode_selection":
        return {"ok": false,
            "reason": "overlapping mode classes refused interim"}
    if not (r["classes"] as Array).has(shared_class):
        return {"ok": false,
            "reason": "not overlapping: shared class not among rowed classes, merely unclassified or distinct"}
    if not _named(other_subject) \
            or other_subject == String(r["subject"]):
        return {"ok": false,
            "reason": "overlapping subject must differ"}
    var handling := String(r["overlap_handling"])
    if bool(r["overlapping"]) and not bool(r["ambiguous"]):
        r["ambiguous"] = true
        r["events"].append("overlap:ambiguous")
        return {"ok": true, "variant": present(rid),
            "outcome": "ambiguous"}
    r["overlapping"] = true
    r["overlap_outcome"] = handling
    if handling == "excluded":
        r["excluded"] = true
    r["events"].append("overlap:" + handling)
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
        if kind != String(r.get("rowed_kind", kind)):
            return {"ok": false,
                "reason": "forged kind contrary to rows refused: excluded invented contrary to rows, multiple as single"}
        if kind == "none":
            if not (r.get("classes", []) as Array).is_empty() \
                    or String(r.get("variant", "")) == "unclassified":
                return {"ok": false,
                    "reason": "forged no-class carrying a class or presented unclassified refused"}
        else:
            if bool(r.get("reclassified", false)) \
                    and r.get("classes", []) == r.get("former_classes", []):
                return {"ok": false,
                    "reason": "forged reclassified subject reverting to its former class after save/load refused where the rowed trigger had already fired"}
            if bool(r.get("reclassified", false)) \
                    and String(r.get("variant", "")) == "single":
                return {"ok": false,
                    "reason": "forged reclassified presented as single refused"}
            if bool(r.get("overlapping", false)) \
                    and String(r.get("variant", "")) == "unclassified":
                return {"ok": false,
                    "reason": "forged overlapping presented unclassified refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var eclasses: Array = e.get("classes", [])
                var edisplay := String(e.get("display_class", ""))
                var esubject := String(e.get("subject", ""))
                if eclasses.size() > 1 \
                        and eclasses.has(edisplay):
                    return {"ok": false,
                        "reason": "forged multiple entry displayed under an invented single class refused"}
                for c in eclasses:
                    var cname := String(c)
                    if seen.has(cname) \
                            and String(seen[cname]) != esubject \
                            and String(r.get("overlap_handling", "")) != "merged":
                        return {"ok": false,
                            "reason": "forged silently shared class hazard refused"}
                    seen[cname] = esubject
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
