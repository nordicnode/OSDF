extends RefCounted

## Prompt 1.37 sole owner: core ordering forms.
## Host Prompt 1.36 cited, restated none. Template
## Prompt 70.68 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.68 and VERIFY-73-01-F15-1-37-ordering.
## Registers 140.53/444.50 cited by label only.
## Partitioning (72) and selection (50) for
## segments and ranking, synchronisation (68) and
## dependency (60) for coordination and
## prerequisites, granularity (63) and measurement
## (36) for key resolution and comparison basis,
## failure (47) and absence (43) for tie/reorder
## handling, provenance (48) for recording, cited
## by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only SERVICE_ORDER_DELIVERY
## and SERVICE_ORDER_RUMOR_RECEIVED announcements,
## D_ORDERS and other orders binds and A_LOG_SORT
## in interface.txt. No ordered subject, ordering
## key, order kind, comparison rule, tie-break
## rule, insertion position rule, reordering
## trigger or order recording rule is named. Those
## binds are not generalised into a classic core
## ordering rule. No invented classic ordering
## behaviour and no v50/Steam behaviour is
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: same-tick
## core steps tied on their ordering key are never
## presented as unordered, so which step runs
## first never depends on arrival accident rather
## than a rowed tie-break (a tie with no rowed
## tie-break rule is refused and labelled tied);
## a seasonal or embark step is never inserted at
## either end contrary to its rowed insertion
## position, silently shifting every established
## neighbour (insertion at a position other than
## the rowed one is refused). An order declared
## by an unrowed key, a tie broken without its
## rowed rule, and descending invented contrary
## to rows are all refused.
## Unordered, ordered, ascending, descending,
## tied, reordered, stable, unstable and no-order
## never collapse.

const VERIFY_ROW := "VERIFY-73-01-F15-1-37-ordering"
const TEMPLATE_OWNER := "70.68"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["mode_and_screen_transitions",
    "tick_and_frame_sequencing",
    "menu_and_prompt_rows",
    "embark_and_seasonal_sequences",
    "input_dispatch_and_display_refresh_order"]
const TRANSITIONS := ["order", "insert", "tie",
    "reorder"]
const VARIANTS := ["unordered", "ordered",
    "ascending", "descending", "tied", "reordered",
    "stable", "unstable", "no_order"]
const KINDS := ["total", "partial", "stable",
    "unstable", "none"]
const DIRECTIONS := ["ascending", "descending",
    "none"]
const SUBJECT_KINDS := ["mode_transition",
    "tick_step", "menu_row", "seasonal_step",
    "dispatch_entry", "none"]
const KEY_KINDS := ["tick_count", "mode_identifier",
    "menu_position", "season_marker",
    "insertion_sequence", "none"]
const INSERTION_RULES := ["by_key", "at_start",
    "at_end", "before_tied", "after_tied", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "mode_and_screen_transitions/tie":
        "no tied mode transition interim: a mode or screen transition is a single step with no second subject to tie against, so a tie there is refused rather than invented",
    "embark_and_seasonal_sequences/reorder":
        "no reordering of embark or seasonal sequences interim: the established sequence is kept, and reordering it would silently shift every established neighbour",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "ordered subject stated (mode transition, tick step, menu row, seasonal step or dispatch entry as rowed); absence of an ordered subject stated in words, interim"
                var okey := "ordering key stated (tick count, mode identifier, menu position, season marker or insertion sequence as rowed), exactly as rowed and never assumed; absence of an ordering key stated in words, interim"
                var kind := "order kind stated (total, partial, stable, unstable or none as rowed), never a blended or unnamed kind, interim"
                var comparison := "comparison rule stated exactly; ordering only on the rowed ordering rule, never by arrival accident or an unrowed tiebreak, interim"
                var tiebreak := "tie-break rule stated exactly, or no tie-break rowed stated in words; a tie broken without its rowed rule is refused, interim"
                var insertion := "insertion position rule stated exactly, with what is kept and what is discarded; insertion at either end contrary to the rowed position is refused, interim"
                var reorder := "reordering trigger stated exactly, or no reordering rowed stated in words, with the point past which a further element counts as tied rather than merely unordered, interim"
                var recording := "order recording stated: order, insert, tie and reorder recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unordered":
                    kind = "subject stands unordered before any ordering; unordered is distinct from tied and from no-order, interim"
                elif variant == "ordered":
                    comparison = "the subject is ordered only on the rowed ordering rule by its rowed key; an order declared by an unrowed key is refused, ordered distinct from ascending, interim"
                elif variant == "ascending":
                    comparison = "ascending order only where rowed, in its rowed direction and with its rowed tie outcome; ascending distinct from descending, interim"
                elif variant == "descending":
                    comparison = "descending order only where rowed; descending invented contrary to rows is refused, descending distinct from tied, interim"
                elif variant == "tied":
                    tiebreak = "elements tied on their ordering key are labelled tied and held, returned, moved before or after neighbours, restored, released or left unordered exactly as rowed; tied presented as unordered is refused, interim"
                elif variant == "reordered":
                    reorder = "the sequence is reordered only past the rowed reordering trigger; reordered presented as stable is refused, interim"
                elif variant == "stable":
                    kind = "stable order: tied elements keep their insertion sequence exactly as rowed; stable distinct from unstable, interim"
                elif variant == "unstable":
                    kind = "unstable order: tied elements may change relative place exactly as rowed and that is stated, never presented stable; unstable distinct from no-order, interim"
                elif variant == "no_order":
                    subject = "no ordered subject at all, stated in words; the surface prints its no-order row explicitly"
                    okey = "no ordering key, stated in words"
                    kind = "order kind none, stated in words"
                    comparison = "no comparison rule, stated in words"
                    tiebreak = "no tie-break rule, stated in words"
                    insertion = "no insertion position rule, stated in words"
                    reorder = "no reordering trigger, stated in words"
                    recording = "no order record: only the no-order row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "ordered_subject": subject,
                    "ordering_key": okey,
                    "order_kind": kind,
                    "comparison_rule": comparison,
                    "tie_break_rule": tiebreak,
                    "insertion_position_rule": insertion,
                    "reordering_trigger": reorder,
                    "order_recording": recording,
                    "presentation": "unordered, ordered, ascending, descending, tied, reordered, stable, unstable and no-order distinguishable where rowed, with ordering key, comparison rule, tie-break rule and insertion position rule shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, ordering key, kind, comparison rule, tie-break rule, insertion position rule, reordering trigger and recording verbatim or print the recomputation point; tied never becomes unordered and reordered never becomes stable across a crossing, interim",
                    "distinction": "unordered/ordered, ordered/ascending, ascending/descending, descending/tied, tied/reordered, reordered/stable, stable/unstable, unstable/no-order and tied/unordered distinct, interim",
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
        key_kind: String, direction: String,
        kind: String, comparison_rule: String,
        tie_break_rule: String,
        insertion_rule: String,
        reorder_trigger: String,
        recording: String, observers: Array,
        persistence_points: Array,
        elements: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not KEY_KINDS.has(key_kind):
        return {"ok": false, "reason": "unrowed ordering key"}
    if not DIRECTIONS.has(direction):
        return {"ok": false, "reason": "unrowed direction"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed order kind"}
    if not INSERTION_RULES.has(insertion_rule):
        return {"ok": false,
            "reason": "unrowed insertion position rule"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if _named(subject) or subject_kind != "none" \
                or key_kind != "none" \
                or direction != "none" \
                or insertion_rule != "none" \
                or not elements.is_empty() \
                or _named(tie_break_rule) \
                or _named(reorder_trigger):
            return {"ok": false,
                "reason": "no-order row carrying subject, key, direction, elements or rules refused: absence stated, never blank, never collapsed into unordered"}
    else:
        if not _named(subject) or subject_kind == "none":
            return {"ok": false,
                "reason": "ordered subject in words required, or kind none stated"}
        if key_kind == "none":
            return {"ok": false,
                "reason": "rowed ordering key required: an order declared by an unrowed key refused"}
        if direction == "none":
            return {"ok": false,
                "reason": "rowed direction required: ascending or descending only where rowed"}
        if not _basis_ok(comparison_rule):
            return {"ok": false,
                "reason": "comparison rule in words required"}
        if _named(tie_break_rule) \
                and not _basis_ok(tie_break_rule):
            return {"ok": false,
                "reason": "tie-break rule in words required, or its absence stated"}
        if kind in ["total", "stable"] \
                and not _basis_ok(tie_break_rule):
            return {"ok": false,
                "reason": "total or stable order requires its rowed tie-break rule: a tie broken without its rowed rule refused"}
        if insertion_rule == "none":
            return {"ok": false,
                "reason": "insertion position rule required"}
        if _named(reorder_trigger) \
                and not _basis_ok(reorder_trigger):
            return {"ok": false,
                "reason": "reordering trigger in words required, or its absence stated"}
        if surface == "embark_and_seasonal_sequences" \
                and _named(reorder_trigger):
            return {"ok": false,
                "reason": "hazard refused: reordering rowed on embark or seasonal sequences, which would silently shift every established neighbour interim"}
        var seen := {}
        for e in elements:
            var eid := String(e.get("id", ""))
            if not _named(eid) or seen.has(eid):
                return {"ok": false,
                    "reason": "unnamed or duplicate element refused"}
            seen[eid] = true
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "subject_kind": subject_kind,
        "key_kind": key_kind, "direction": direction,
        "kind": kind,
        "comparison_rule": comparison_rule,
        "tie_break_rule": tie_break_rule,
        "insertion_rule": insertion_rule,
        "reorder_trigger": reorder_trigger,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "elements": elements.duplicate(true),
        "variant": "no_order" if kind == "none" \
            else "unordered",
        "tie_flag": false, "events": [],
    }
    return {"ok": true, "variant": _records[rid]["variant"]}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func _has_tie(elements: Array) -> bool:
    var seen := {}
    for e in elements:
        var k := int(e.get("key", 0))
        if seen.has(k):
            return true
        seen[k] = true
    return false


func _sorted(rec: Dictionary) -> Array:
    var els: Array = (rec["elements"] as Array).duplicate(true)
    var dir := String(rec["direction"])
    var kind := String(rec["kind"])
    els.sort_custom(func(a, b):
        var ka := int(a.get("key", 0))
        var kb := int(b.get("key", 0))
        if ka != kb:
            return ka < kb if dir == "ascending" \
                else ka > kb
        var sa := int(a.get("seq", 0))
        var sb := int(b.get("seq", 0))
        if kind == "unstable":
            return sa > sb
        return sa < sb)
    return els


func _ids(elements: Array) -> Array:
    var out: Array = []
    for e in elements:
        out.append(String(e.get("id", "")))
    return out


func order(rid: String, key_kind: String,
        direction: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["kind"] == "none":
        return {"ok": false,
            "reason": "no-order cannot order: never collapsed into unordered"}
    if key_kind != String(rec["key_kind"]):
        return {"ok": false,
            "reason": "order declared by an unrowed key refused"}
    if direction != String(rec["direction"]):
        return {"ok": false,
            "reason": "direction invented contrary to rows refused: descending or ascending only where rowed"}
    var tied := _has_tie(rec["elements"])
    if tied and not _basis_ok(String(rec["tie_break_rule"])):
        # Hazard 1: tied steps labelled tied,
        # never presented as unordered, and the
        # tie is not broken by arrival accident.
        rec["variant"] = "tied"
        rec["tie_flag"] = true
        rec["events"].append("tie:unbroken")
        return {"ok": false, "variant": "tied",
            "reason": "hazard refused: elements tied on their ordering key with no rowed tie-break rule; labelled tied, never unordered, never broken by arrival accident"}
    rec["elements"] = _sorted(rec)
    rec["tie_flag"] = tied
    if String(rec["kind"]) == "partial" and tied:
        rec["variant"] = "tied"
    elif String(rec["kind"]) == "stable":
        rec["variant"] = "stable"
    elif String(rec["kind"]) == "unstable":
        rec["variant"] = "unstable"
    else:
        rec["variant"] = String(rec["direction"])
    rec["events"].append("order:" + String(rec["variant"]))
    return {"ok": true, "variant": rec["variant"],
        "direction": rec["direction"],
        "order": _ids(rec["elements"]),
        "tied": tied}


func tie(rid: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(rec["surface"]) == \
            "mode_and_screen_transitions":
        return {"ok": false,
            "reason": "tied mode transition refused interim: a single step has no second subject to tie against"}
    if rec["kind"] == "none":
        return {"ok": false,
            "reason": "no-order cannot tie: never collapsed into unordered"}
    if not _has_tie(rec["elements"]):
        return {"ok": false,
            "reason": "no tied elements: tie refused rather than invented"}
    rec["variant"] = "tied"
    rec["tie_flag"] = true
    rec["events"].append("tie")
    return {"ok": true, "variant": "tied",
        "order": _ids(rec["elements"])}


func _expected_position(rec: Dictionary,
        element: Dictionary) -> int:
    var els: Array = rec["elements"]
    match String(rec["insertion_rule"]):
        "at_start":
            return 0
        "at_end":
            return els.size()
        _:
            var k := int(element.get("key", 0))
            var dir := String(rec["direction"])
            var before_tied := String(rec["insertion_rule"]) \
                == "before_tied"
            var pos := els.size()
            for i in els.size():
                var ek := int(els[i].get("key", 0))
                var goes_before := false
                if dir == "ascending":
                    goes_before = k < ek or \
                        (k == ek and before_tied)
                else:
                    goes_before = k > ek or \
                        (k == ek and before_tied)
                if goes_before:
                    pos = i
                    break
            return pos


func insert(rid: String, element: Dictionary,
        insertion_rule: String,
        position: int) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["kind"] == "none":
        return {"ok": false,
            "reason": "no-order cannot insert: never collapsed into unordered"}
    if insertion_rule != String(rec["insertion_rule"]):
        return {"ok": false,
            "reason": "insertion by an unrowed insertion position rule refused"}
    var eid := String(element.get("id", ""))
    if not _named(eid):
        return {"ok": false, "reason": "unnamed element refused"}
    for e in rec["elements"]:
        if String(e.get("id", "")) == eid:
            return {"ok": false,
                "reason": "duplicate element refused"}
    var expected := _expected_position(rec, element)
    if position != expected:
        # Hazard 2: never inserted at either end
        # or anywhere contrary to the rowed
        # insertion position.
        return {"ok": false,
            "reason": "hazard refused: insertion position contrary to its rowed insertion position, silently shifting established neighbours",
            "expected_position": expected}
    (rec["elements"] as Array).insert(position,
        element.duplicate(true))
    rec["tie_flag"] = _has_tie(rec["elements"])
    rec["events"].append("insert:" + eid)
    return {"ok": true, "variant": rec["variant"],
        "position": position,
        "order": _ids(rec["elements"])}


func set_key(rid: String, element_id: String,
        new_key: int) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["kind"] == "none":
        return {"ok": false, "reason": "no-order has no key"}
    for e in rec["elements"]:
        if String(e.get("id", "")) == element_id:
            e["key"] = new_key
            rec["variant"] = "unordered"
            rec["tie_flag"] = _has_tie(rec["elements"])
            rec["events"].append("key:" + element_id)
            return {"ok": true, "variant": "unordered",
                "order": _ids(rec["elements"])}
    return {"ok": false, "reason": "unknown element"}


func reorder(rid: String, trigger: String,
        direction: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(rec["surface"]) == \
            "embark_and_seasonal_sequences":
        return {"ok": false,
            "reason": "hazard refused: reordering embark or seasonal sequences would silently shift every established neighbour interim"}
    if rec["kind"] == "none":
        return {"ok": false,
            "reason": "no-order cannot reorder: never collapsed into unordered"}
    if not _named(String(rec["reorder_trigger"])) \
            or trigger != String(rec["reorder_trigger"]):
        return {"ok": false,
            "reason": "reorder on an unrowed reordering trigger refused"}
    if direction != String(rec["direction"]):
        return {"ok": false,
            "reason": "reorder direction invented contrary to rows refused"}
    var tied := _has_tie(rec["elements"])
    if tied and not _basis_ok(String(rec["tie_break_rule"])):
        rec["variant"] = "tied"
        rec["tie_flag"] = true
        return {"ok": false, "variant": "tied",
            "reason": "hazard refused: tied elements with no rowed tie-break rule; labelled tied, never unordered"}
    rec["elements"] = _sorted(rec)
    rec["tie_flag"] = tied
    rec["variant"] = "reordered"
    rec["events"].append("reorder")
    return {"ok": true, "variant": "reordered",
        "order": _ids(rec["elements"]), "tied": tied}


func variant_of(rid: String) -> String:
    var rec := _rec(rid)
    return String(rec.get("variant", "unknown"))


func order_of(rid: String) -> Array:
    var rec := _rec(rid)
    if rec.is_empty():
        return []
    return _ids(rec["elements"])


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true)}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var rec: Dictionary = incoming[rid]
        var variant := String(rec.get("variant", ""))
        if not VARIANTS.has(variant):
            return {"ok": false,
                "reason": "forged variant refused"}
        if String(rec.get("kind", "")) == "none":
            if variant != "no_order" \
                    or not (rec.get("elements", []) as Array).is_empty():
                return {"ok": false,
                    "reason": "forged no-order carrying elements or presented unordered refused"}
            continue
        if variant == "unordered" \
                and bool(rec.get("tie_flag", false)):
            return {"ok": false,
                "reason": "hazard refused: tied presented as unordered, hiding that which step runs first was never rowed"}
        if variant == "tied" \
                and not _has_tie(rec.get("elements", [])):
            return {"ok": false,
                "reason": "forged tied without tied elements refused"}
        if variant == "descending" \
                and String(rec.get("direction", "")) != "descending":
            return {"ok": false,
                "reason": "forged descending invented contrary to rows refused"}
        if variant == "ascending" \
                and String(rec.get("direction", "")) != "ascending":
            return {"ok": false,
                "reason": "forged ascending invented contrary to rows refused"}
        if variant == "stable" \
                and String(rec.get("kind", "")) != "stable":
            return {"ok": false,
                "reason": "forged stable on a non-stable kind refused: reordered never stable"}
        if variant == "unstable" \
                and String(rec.get("kind", "")) != "unstable":
            return {"ok": false,
                "reason": "forged unstable on a non-unstable kind refused"}
        if variant == "reordered" \
                and not (rec.get("events", []) as Array).has("reorder"):
            return {"ok": false,
                "reason": "forged reordered without a reorder event refused"}
        if variant in ["ordered", "ascending",
                "descending", "stable", "unstable",
                "reordered"] \
                and (rec.get("elements", []) as Array).is_empty():
            return {"ok": false,
                "reason": "forged ordered without elements refused"}
    _records = incoming.duplicate(true)
    return {"ok": true, "records": _records.size()}
