extends RefCounted

## Prompt 1.38 sole owner: core naming forms.
## Host Prompt 1.37 cited, restated none. Template
## Prompt 70.69 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.69 and VERIFY-74-01-F15-1-38-naming.
## Registers 140.54/444.51 cited by label only.
## Ordering (73) and identity (37/58) for sequence
## and identity, representation (59) and provenance
## (48) for display and origin, granularity (63)
## and measurement (36) for label resolution and
## numeric basis, failure (47) and absence (43)
## for collision/no-label handling, correspondence
## (62) for label mapping, cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names naming binds only: fort and
## group naming, name random/clear/type/first,
## unit nickname and profession name, squad,
## uniform, burrow, note, pet, site, hotkey,
## alert, hauling, building, zone and item naming,
## and LOCATION_RENAME in interface.txt. No
## labelled subject, label source, label kind,
## label assignment rule, renaming trigger, label
## collision handling, label display rule or label
## recording rule for core surfaces is named.
## Those binds are not generalised into a classic
## core naming rule. No invented classic naming
## behaviour and no v50/Steam behaviour is
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: two core
## entries sharing one displayed label while their
## subjects differ, with a menu naming only the
## shared label, are refused unless the rowed
## collision handling distinguishes their display
## forms or merges them as colliding; a renamed
## core entry reverting to a generic label after
## reload where the rowed kind was proper is
## refused on load and at rename. A label assigned
## from an unrowed source, renamed without its
## rowed trigger, or descriptive invented contrary
## to rows is refused.
## Unlabelled, labelled, proper, generic,
## descriptive, numeric, renamed, colliding and
## no-label never collapse.

const VERIFY_ROW := "VERIFY-74-01-F15-1-38-naming"
const TEMPLATE_OWNER := "70.69"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_and_menu_headings",
    "mode_labels", "seasonal_labels",
    "embark_labels", "caravan_labels",
    "core_status_headings"]
const TRANSITIONS := ["label", "assign",
    "rename", "collide"]
const VARIANTS := ["unlabelled", "labelled",
    "proper", "generic", "descriptive", "numeric",
    "renamed", "colliding", "no_label"]
const KINDS := ["proper", "generic",
    "descriptive", "numeric", "none"]
const SOURCES := ["fixed_interface_string",
    "player_entered_name", "generated_descriptor",
    "numeric_identifier", "none"]
const SUBJECT_KINDS := ["title_heading",
    "mode_entry", "season_entry", "embark_entry",
    "caravan_entry", "status_heading", "none"]
const COLLISION_HANDLINGS := ["held", "returned",
    "distinguished", "merged", "released",
    "left_unlabelled", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "seasonal_labels/rename":
        "no renaming of seasonal labels interim: a season entry keeps its rowed label, and renaming it would silently change every established seasonal reference",
    "mode_labels/collide":
        "no colliding mode labels interim: mode entries are rowed distinct, and a shared displayed mode label would make a menu name two subjects at once",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "labelled subject stated (title heading, mode entry, season entry, embark entry, caravan entry or status heading as rowed); absence of a labelled subject stated in words, interim"
                var source := "label source stated (fixed interface string, player-entered name, generated descriptor or numeric identifier as rowed), exactly as rowed and never assumed; absence of a label source stated in words, interim"
                var kind := "label kind stated (proper, generic, descriptive, numeric or none as rowed), never a blended or unnamed kind, interim"
                var assignment := "label assignment rule stated exactly; naming only on the rowed assignment rule, never by display accident or an unrowed source, interim"
                var renaming := "renaming trigger stated exactly, or no renaming rowed stated in words; renamed without its rowed trigger is refused, interim"
                var collision := "label collision handling stated exactly (held, returned, distinguished, merged, released or left unlabelled as rowed), with the point past which a further label counts as colliding rather than merely unlabelled, interim"
                var display := "label display rule stated exactly, at its rowed label resolution; a generic label displayed as proper is refused, interim"
                var recording := "label recording stated: label, assign, rename and collide recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unlabelled":
                    assignment = "subject stands unlabelled before any assignment; unlabelled is distinct from colliding and from no-label, interim"
                elif variant == "labelled":
                    assignment = "the subject is labelled only on the rowed assignment rule from its rowed source; a label assigned from an unrowed source is refused, labelled distinct from proper, interim"
                elif variant == "proper":
                    kind = "proper label only where rowed, from a player-entered name or generated descriptor as rowed; proper distinct from generic, interim"
                elif variant == "generic":
                    kind = "generic label only where rowed, from a fixed interface string as rowed, never displayed as proper; generic distinct from descriptive, interim"
                elif variant == "descriptive":
                    kind = "descriptive label only where rowed, from a generated descriptor as rowed; descriptive invented contrary to rows is refused, descriptive distinct from numeric, interim"
                elif variant == "numeric":
                    kind = "numeric label only where rowed, from a numeric identifier at its rowed numeric basis; numeric distinct from renamed, interim"
                elif variant == "renamed":
                    renaming = "the entry is renamed only past the rowed renaming trigger, keeping its rowed kind; renamed presented as proper, or reverting to generic where proper was rowed, is refused, interim"
                elif variant == "colliding":
                    collision = "equal labels are held, returned, distinguished, merged, released or left unlabelled exactly as rowed; colliding presented as unlabelled is refused, interim"
                elif variant == "no_label":
                    subject = "no labelled subject at all, stated in words; the surface prints its no-label row explicitly"
                    source = "no label source, stated in words"
                    kind = "label kind none, stated in words"
                    assignment = "no label assignment rule, stated in words"
                    renaming = "no renaming trigger, stated in words"
                    collision = "no label collision handling rule, stated in words"
                    display = "no label display rule, stated in words"
                    recording = "no label record: only the no-label row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "labelled_subject": subject,
                    "label_source": source,
                    "label_kind": kind,
                    "label_assignment_rule": assignment,
                    "renaming_trigger": renaming,
                    "label_collision_handling": collision,
                    "label_display_rule": display,
                    "label_recording": recording,
                    "presentation": "unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label distinguishable where rowed, with label source, assignment rule, renaming trigger and collision handling shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, source, kind, assignment rule, renaming trigger, collision handling, display rule and recording verbatim or print the recomputation point; renamed never reverts to generic where proper was rowed and colliding never becomes unlabelled across a crossing, interim",
                    "distinction": "unlabelled/labelled, labelled/proper, proper/generic, generic/descriptive, descriptive/numeric, numeric/renamed, renamed/colliding, colliding/no-label and colliding/unlabelled distinct, interim",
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


static func _kind_source_ok(kind: String,
        source: String) -> bool:
    if kind == "proper":
        return source == "player_entered_name" \
            or source == "generated_descriptor"
    if kind == "generic":
        return source == "fixed_interface_string"
    if kind == "descriptive":
        return source == "generated_descriptor"
    if kind == "numeric":
        return source == "numeric_identifier"
    return kind == "none" and source == "none"


func create_record(rid: String, surface: String,
        subject: String, subject_kind: String,
        source: String, kind: String,
        assignment_rule: String,
        renaming_trigger: String,
        collision_handling: String,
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
        return {"ok": false, "reason": "unrowed label source"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed label kind"}
    if not COLLISION_HANDLINGS.has(collision_handling):
        return {"ok": false,
            "reason": "unrowed label collision handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if _named(subject) or subject_kind != "none" \
                or source != "none" \
                or collision_handling != "none" \
                or not entries.is_empty() \
                or _named(assignment_rule) \
                or _named(renaming_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-label row carrying subject, source, entries or rules refused: absence stated, never blank, never collapsed into unlabelled"}
    else:
        if not _named(subject) or subject_kind == "none":
            return {"ok": false,
                "reason": "labelled subject required"}
        if not _kind_source_ok(kind, source):
            return {"ok": false,
                "reason": "label kind contrary to rowed source refused: descriptive, generic, numeric and proper only where rowed"}
        if not _basis_ok(assignment_rule):
            return {"ok": false,
                "reason": "label assignment rule with basis in words required"}
        if collision_handling == "none":
            return {"ok": false,
                "reason": "label collision handling required"}
        if not _basis_ok(display_rule):
            return {"ok": false,
                "reason": "label display rule with basis in words required"}
        if surface == "seasonal_labels" \
                and _named(renaming_trigger):
            return {"ok": false,
                "reason": "renaming seasonal labels refused interim"}
        if surface == "mode_labels" \
                and collision_handling == "merged":
            return {"ok": false,
                "reason": "colliding mode labels merged refused interim"}
    var seen_display := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var elabel := String(e.get("label", ""))
        var edisplay := String(e.get("display_label", elabel))
        if not _named(esubject) or not _named(elabel) \
                or not _named(edisplay):
            return {"ok": false,
                "reason": "entry subject and label required"}
        if seen_display.has(edisplay) \
                and String(seen_display[edisplay]) != esubject:
            if collision_handling != "merged":
                return {"ok": false,
                    "reason": "two entries sharing one displayed label while subjects differ refused: menu naming only the shared label hazard, distinguish display forms or row merged colliding"}
        seen_display[edisplay] = esubject
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "source": source,
        "kind": kind,
        "assignment_rule": assignment_rule,
        "renaming_trigger": renaming_trigger,
        "collision_handling": collision_handling,
        "display_rule": display_rule,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "label": "", "display_label": "",
        "renamed": false, "colliding": false,
        "collision_outcome": "",
        "previous_labels": [],
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return "no_label"
    if bool(r["colliding"]):
        return "colliding"
    if bool(r["renamed"]):
        return "renamed"
    if String(r["label"]) == "":
        return "unlabelled"
    return String(r["kind"])


func display_label(rid: String) -> String:
    if not _records.has(rid):
        return ""
    return String(_records[rid]["display_label"])


func assign_label(rid: String, source: String,
        kind: String, label: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return {"ok": false,
            "reason": "no-label row cannot take a label"}
    if source != String(r["source"]):
        return {"ok": false,
            "reason": "label assigned from an unrowed source refused"}
    if kind != String(r["kind"]):
        return {"ok": false,
            "reason": "label kind contrary to rows refused: descriptive invented contrary to rows, generic as proper and proper as generic all refused"}
    if not _named(label):
        return {"ok": false, "reason": "label required"}
    if kind == "numeric" and not label.is_valid_int():
        return {"ok": false,
            "reason": "numeric label must be a numeric identifier"}
    r["label"] = label
    r["display_label"] = label
    r["events"].append("assign:" + label)
    return {"ok": true, "variant": present(rid)}


func rename(rid: String, trigger: String,
        new_label: String, new_kind: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return {"ok": false,
            "reason": "no-label row cannot be renamed"}
    if not _named(String(r["renaming_trigger"])) \
            or trigger != String(r["renaming_trigger"]):
        return {"ok": false,
            "reason": "renamed without its rowed trigger refused"}
    if String(r["label"]) == "":
        return {"ok": false,
            "reason": "unlabelled entry cannot be renamed"}
    if new_kind != String(r["kind"]):
        return {"ok": false,
            "reason": "renamed entry reverting kind refused: proper never reverts to generic, renamed never presented as another kind"}
    if not _named(new_label):
        return {"ok": false, "reason": "new label required"}
    if new_kind == "numeric" \
            and not new_label.is_valid_int():
        return {"ok": false,
            "reason": "numeric label must be a numeric identifier"}
    r["previous_labels"].append(String(r["label"]))
    r["label"] = new_label
    r["display_label"] = new_label
    r["renamed"] = true
    r["events"].append("rename:" + new_label)
    return {"ok": true, "variant": present(rid)}


func collide(rid: String, other_subject: String,
        shared_label: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) == "none":
        return {"ok": false,
            "reason": "no-label row cannot collide"}
    if String(r["surface"]) == "mode_labels":
        return {"ok": false,
            "reason": "colliding mode labels refused interim"}
    if shared_label != String(r["label"]) \
            or String(r["label"]) == "":
        return {"ok": false,
            "reason": "not colliding: shared label differs from rowed label, merely unlabelled or distinct"}
    if not _named(other_subject) \
            or other_subject == String(r["subject"]):
        return {"ok": false,
            "reason": "colliding subject must differ"}
    var handling := String(r["collision_handling"])
    r["colliding"] = true
    r["collision_outcome"] = handling
    if handling == "distinguished":
        r["display_label"] = "%s (%s)" % [
            String(r["label"]), String(r["subject"])]
    elif handling == "released" \
            or handling == "left_unlabelled":
        r["display_label"] = ""
    r["events"].append("collide:" + handling)
    return {"ok": true, "variant": present(rid),
        "outcome": handling,
        "display_label": String(r["display_label"])}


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
        if not _kind_source_ok(kind, source):
            return {"ok": false,
                "reason": "forged kind contrary to source refused: descriptive invented contrary to rows"}
        if kind == "none":
            if String(r.get("label", "")) != "" \
                    or String(r.get("variant", "")) == "unlabelled":
                return {"ok": false,
                    "reason": "forged no-label carrying a label or presented unlabelled refused"}
        else:
            if bool(r.get("renamed", false)) \
                    and String(r.get("label_kind_after_rename", kind)) != kind:
                return {"ok": false,
                    "reason": "forged renamed entry reverting to generic where proper was rowed refused after reload"}
            if bool(r.get("colliding", false)) \
                    and String(r.get("variant", "")) == "unlabelled":
                return {"ok": false,
                    "reason": "forged colliding presented unlabelled refused"}
            if bool(r.get("renamed", false)) \
                    and String(r.get("variant", "")) == "proper":
                return {"ok": false,
                    "reason": "forged renamed presented as proper refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var edisplay := String(e.get(
                    "display_label", e.get("label", "")))
                var esubject := String(e.get("subject", ""))
                if seen.has(edisplay) \
                        and String(seen[edisplay]) != esubject \
                        and String(r.get("collision_handling", "")) != "merged":
                    return {"ok": false,
                        "reason": "forged shared displayed label hazard refused"}
                seen[edisplay] = esubject
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        clean.erase("label_kind_after_rename")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
