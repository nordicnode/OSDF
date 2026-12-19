extends RefCounted

## Prompt 1.36 sole owner: core partitioning forms.
## Host Prompt 1.35 cited, restated none. Template
## Prompt 70.67 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.67 and VERIFY-72-01-F15-1-36-partitioning.
## Registers 140.52/444.49 cited by label only.
## Aggregation (71) and allocation (70) for
## combination and shares, boundary (45) and
## topology (51) for edges and adjacency,
## granularity (63) and capacity (56) for segment
## resolution and bounds, failure (47) and absence
## (43) for remainder/merge handling, provenance
## (48) for recording, cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no partition or segment token
## at all: only mode binds (DESIGNATE_MINE_MODE,
## D_LOOK_ARENA_ADV_MODE), PRINT_MODE display
## modes and legends export/toggle binds in
## interface.txt, and SHOW_ALL_HISTORY_IN_DWARF_MODE
## in d_init.txt. No partitioned subject, partition
## set, partition kind, boundary rule, segment
## assignment rule, remainder segment handling,
## merge rule, split trigger or partition recording
## rule is named. Those binds are not generalised
## into a classic core partitioning rule. No
## invented classic partitioning behaviour and no
## v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: fortress
## and legends state are never merged into one
## segment where the rowed kind kept them disjoint,
## so a legends record cannot mutate live fortress
## state (the legends/fortress surface rows disjoint
## only, and merging its segments is refused); a
## partial update phase left as a remainder is
## labelled remainder and never presented as
## unpartitioned, hiding that only part of the tick
## ran. A partition declared by an unrowed boundary
## rule, a segment assigned without its rowed
## partition set, and overlapping invented contrary
## to rows are all refused.
## Unpartitioned, partitioned, disjoint,
## overlapping, nested, remainder, merged, split
## and no-partition never collapse.

const VERIFY_ROW := "VERIFY-72-01-F15-1-36-partitioning"
const TEMPLATE_OWNER := "70.67"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["mode_segments",
    "world_and_fortress_state_divisions",
    "update_phase_segments", "session_segments",
    "legends_and_fortress_state_records"]
const TRANSITIONS := ["partition", "assign",
    "remainder", "merge", "split"]
const VARIANTS := ["unpartitioned", "partitioned",
    "disjoint", "overlapping", "nested",
    "remainder", "merged", "split", "no_partition"]
const KINDS := ["disjoint", "overlapping", "nested",
    "flat", "none"]
const SUBJECT_KINDS := ["core_mode", "world_state",
    "update_phase", "session_segment",
    "state_record", "none"]
const SET_KINDS := ["modes", "worlds", "fortresses",
    "phases", "sessions", "none"]
const REMAINDER_HANDLINGS := ["held", "returned",
    "merged_back", "released",
    "left_unpartitioned", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "legends_and_fortress_state_records/merge":
        "no merging of legends and fortress state interim: the rowed kind keeps them disjoint, so merging them into one segment would let a legends record mutate live fortress state and is refused rather than invented",
    "mode_segments/merge":
        "no merging of mode segments interim: mode segments are rowed disjoint, and a merged mode segment would blur which mode's state a record belongs to",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "partitioned subject stated (core mode, world state, update phase, session segment or state record as rowed); absence of a partitioned subject stated in words, interim"
                var pset := "partition set stated (modes, worlds, fortresses, phases or sessions as rowed), exactly as rowed and never assumed; absence of a partition set stated in words, interim"
                var kind := "partition kind stated (disjoint, overlapping, nested, flat or none as rowed), never a blended or unnamed kind, interim"
                var boundary := "boundary rule stated exactly; partitioning only on the rowed boundary rule, never by arrival accident or an unrowed tiebreak, interim"
                var assignment := "segment assignment rule stated exactly; each element is placed by the rowed rule before it counts toward a segment, and a segment assigned without its rowed partition set is refused, interim"
                var remainder := "remainder segment handling stated (held, returned, merged back, released or left unpartitioned as rowed), with the point past which a further element counts as remainder; remainder strictly apart from unpartitioned, interim"
                var merge := "merge rule stated exactly, or no merge rowed stated in words; merged strictly apart from split, interim"
                var split := "split trigger stated exactly, or no split rowed stated in words, with what is kept and what is discarded; split strictly apart from merged, interim"
                var recording := "partition recording stated: partition, assign, remainder, merge and split recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unpartitioned":
                    kind = "subject stands unpartitioned before any partitioning; unpartitioned is distinct from remainder and from no-partition, interim"
                elif variant == "partitioned":
                    boundary = "the subject is partitioned only on the rowed boundary rule into its rowed partition set; a partition declared by an unrowed boundary rule is refused, partitioned distinct from disjoint, interim"
                elif variant == "disjoint":
                    kind = "segments are disjoint: no element counts toward two segments, and overlapping invented contrary to rows is refused; disjoint distinct from overlapping, interim"
                elif variant == "overlapping":
                    kind = "segments overlap only where rowed, at the rowed boundary and with the rowed remainder outcome; overlapping distinct from nested, interim"
                elif variant == "nested":
                    kind = "segments nest only where rowed: a child segment sits inside its rowed parent, and counting toward the child counts toward the parent as rowed; nested distinct from remainder, interim"
                elif variant == "remainder":
                    remainder = "elements past the rowed boundary or segment bound are held as a labelled remainder segment exactly as rowed; remainder presented as unpartitioned is refused, interim"
                elif variant == "merged":
                    merge = "segments merge only on the rowed merge rule, keeping every element and recording the constituents; merged presented as split is refused, interim"
                elif variant == "split":
                    split = "a segment splits only past the rowed split trigger, keeping and discarding exactly as rowed; split presented as merged is refused, interim"
                elif variant == "no_partition":
                    subject = "no partitioned subject at all, stated in words; the surface prints its no-partition row explicitly"
                    pset = "no partition set, stated in words"
                    kind = "partition kind none, stated in words"
                    boundary = "no boundary rule, stated in words"
                    assignment = "no segment assignment rule, stated in words"
                    remainder = "no remainder segment handling because there are no segments, stated in words"
                    merge = "no merge rule, stated in words"
                    split = "no split trigger, stated in words"
                    recording = "no partition record: only the no-partition row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "partitioned_subject": subject,
                    "partition_set": pset,
                    "partition_kind": kind,
                    "boundary_rule": boundary,
                    "segment_assignment_rule": assignment,
                    "remainder_segment_handling": remainder,
                    "merge_rule": merge,
                    "split_trigger": split,
                    "partition_recording": recording,
                    "presentation": "unpartitioned, partitioned, disjoint, overlapping, nested, remainder, merged, split and no-partition distinguishable where rowed, with partition set, boundary rule, segment assignment rule and remainder handling shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, partition set, kind, boundary rule, assignment rule, remainder handling, merge rule, split trigger and recording verbatim or print the recomputation point; remainder never becomes unpartitioned and merged never becomes split across a crossing, interim",
                    "distinction": "unpartitioned/partitioned, partitioned/disjoint, disjoint/overlapping, overlapping/nested, nested/remainder, remainder/merged, merged/split, split/no-partition and remainder/unpartitioned distinct, interim",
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
        set_kind: String, segments: Array,
        elements: Array, kind: String,
        boundary_rule: String,
        assignment_rule: String,
        remainder_handling: String,
        merge_allowed: bool, merge_rule: String,
        split_trigger: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not SET_KINDS.has(set_kind):
        return {"ok": false, "reason": "unrowed partition set"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed partition kind"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if _named(subject) or subject_kind != "none" \
                or set_kind != "none" \
                or not segments.is_empty() \
                or not elements.is_empty() \
                or remainder_handling != "none" \
                or merge_allowed:
            return {"ok": false,
                "reason": "no-partition row carrying subject, partition set, segments or handling refused: absence stated, never blank, never collapsed into unpartitioned"}
    else:
        if not _named(subject) or subject_kind == "none":
            return {"ok": false,
                "reason": "partitioned subject in words required, or kind none stated"}
        if set_kind == "none" or segments.is_empty():
            return {"ok": false,
                "reason": "rowed partition set required: a segment assigned without its rowed partition set refused"}
        # Hazard 1: legends/fortress state rows
        # disjoint only; modes disjoint or flat.
        if surface == "legends_and_fortress_state_records" \
                and kind != "disjoint":
            return {"ok": false,
                "reason": "hazard refused: legends and fortress state rowed disjoint, so a non-disjoint kind would let a legends record mutate live fortress state"}
        if surface == "mode_segments" \
                and kind not in ["disjoint", "flat"]:
            return {"ok": false,
                "reason": "mode segments rowed disjoint or flat only interim"}
        if not _basis_ok(boundary_rule):
            return {"ok": false,
                "reason": "boundary rule in words required: a partition declared by an unrowed boundary rule refused"}
        if not _basis_ok(assignment_rule):
            return {"ok": false,
                "reason": "segment assignment rule in words required"}
        if not REMAINDER_HANDLINGS.has(remainder_handling) \
                or remainder_handling == "none":
            return {"ok": false,
                "reason": "remainder segment handling required"}
        if merge_allowed and not _basis_ok(merge_rule):
            return {"ok": false,
                "reason": "merge rule in words required where merging is rowed"}
        if not merge_allowed and _named(merge_rule):
            return {"ok": false,
                "reason": "merge rule rowed where no merge is allowed refused: merging invented contrary to rows"}
        if surface in ["legends_and_fortress_state_records",
                "mode_segments"] and merge_allowed:
            return {"ok": false,
                "reason": "hazard refused: merging rowed on a surface whose segments are kept disjoint interim"}
        if _named(split_trigger) \
                and not _basis_ok(split_trigger):
            return {"ok": false,
                "reason": "split trigger in words required, or its absence stated"}
        var seg_seen := {}
        for s in segments:
            var sid := String(s.get("id", ""))
            if not _named(sid) or seg_seen.has(sid):
                return {"ok": false,
                    "reason": "unnamed or duplicate segment refused"}
            if int(s.get("capacity", 0)) < 0:
                return {"ok": false,
                    "reason": "negative segment capacity refused"}
            seg_seen[sid] = s
        for s in segments:
            var parent := String(s.get("parent", ""))
            if parent != "":
                if kind != "nested":
                    return {"ok": false,
                        "reason": "nested segment parent on a non-nested kind refused: nesting invented contrary to rows"}
                if not seg_seen.has(parent) \
                        or parent == String(s.get("id", "")):
                    return {"ok": false,
                        "reason": "segment parent outside the rowed partition set refused"}
        if kind == "nested":
            var has_child := false
            for s in segments:
                if String(s.get("parent", "")) != "":
                    has_child = true
            if not has_child:
                return {"ok": false,
                    "reason": "nested kind with no nested segment refused"}
        var el_seen := {}
        for e in elements:
            var eid := String(e.get("id", ""))
            if not _named(eid) or el_seen.has(eid):
                return {"ok": false,
                    "reason": "unnamed or duplicate element refused"}
            el_seen[eid] = true
            var assigned: Array = e.get("segments", [])
            for sid in assigned:
                if not seg_seen.has(String(sid)):
                    return {"ok": false,
                        "reason": "element assigned to a segment outside its rowed partition set refused"}
            if kind in ["disjoint", "flat", "nested"] \
                    and assigned.size() > 1:
                return {"ok": false,
                    "reason": "overlapping invented contrary to rows refused: element in two segments under a non-overlapping kind"}
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "subject_kind": subject_kind,
        "set_kind": set_kind,
        "segments": segments.duplicate(true),
        "elements": elements.duplicate(true),
        "kind": kind,
        "boundary_rule": boundary_rule,
        "assignment_rule": assignment_rule,
        "remainder_handling": remainder_handling,
        "merge_allowed": merge_allowed,
        "merge_rule": merge_rule,
        "split_trigger": split_trigger,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "variant": "no_partition" if kind == "none" \
            else "unpartitioned",
        "remainder_ids": [], "merged_from": [],
        "split_from": "", "events": [],
    }
    return {"ok": true, "variant": _records[rid]["variant"]}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func _segment(rec: Dictionary, sid: String) -> Dictionary:
    for s in rec["segments"]:
        if String(s.get("id", "")) == sid:
            return s
    return {}


func _element(rec: Dictionary, eid: String) -> Dictionary:
    for e in rec["elements"]:
        if String(e.get("id", "")) == eid:
            return e
    return {}


func _segment_count(rec: Dictionary, sid: String) -> int:
    var n := 0
    for e in rec["elements"]:
        if (e.get("segments", []) as Array).has(sid):
            n += 1
    return n


func partition(rid: String,
        boundary_rule: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["kind"] == "none":
        return {"ok": false,
            "reason": "no-partition cannot partition: never collapsed into unpartitioned"}
    if rec["variant"] != "unpartitioned":
        return {"ok": false,
            "reason": "already partitioned: assign, remainder, merge and split are their own transitions"}
    if boundary_rule != String(rec["boundary_rule"]):
        return {"ok": false,
            "reason": "partition declared by an unrowed boundary rule refused"}
    match String(rec["kind"]):
        "disjoint":
            rec["variant"] = "disjoint"
        "overlapping":
            rec["variant"] = "overlapping"
        "nested":
            rec["variant"] = "nested"
        _:
            rec["variant"] = "partitioned"
    rec["events"].append("partition:" + String(rec["variant"]))
    return {"ok": true, "variant": rec["variant"],
        "segment_count": (rec["segments"] as Array).size()}


func assign(rid: String, element_id: String,
        segment_id: String,
        assignment_rule: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["variant"] in ["unpartitioned", "no_partition"]:
        return {"ok": false,
            "reason": "assignment before partitioning refused"}
    if assignment_rule != String(rec["assignment_rule"]):
        return {"ok": false,
            "reason": "segment assigned by an unrowed assignment rule refused"}
    var seg := _segment(rec, segment_id)
    if seg.is_empty():
        return {"ok": false,
            "reason": "segment assigned without its rowed partition set refused"}
    var el := _element(rec, element_id)
    if el.is_empty():
        return {"ok": false, "reason": "unknown element"}
    var assigned: Array = el.get("segments", [])
    if assigned.has(segment_id):
        return {"ok": false,
            "reason": "element already counts toward that segment"}
    if String(rec["kind"]) in ["disjoint", "flat",
            "nested"] and not assigned.is_empty():
        return {"ok": false,
            "reason": "overlapping invented contrary to rows refused: element already in a segment under a non-overlapping kind"}
    var capacity := int(seg.get("capacity", 0))
    if capacity > 0 \
            and _segment_count(rec, segment_id) >= capacity:
        # Past the rowed bound the element counts
        # as remainder, labelled remainder and
        # never presented as unpartitioned.
        if not (rec["remainder_ids"] as Array).has(element_id):
            rec["remainder_ids"].append(element_id)
        rec["variant"] = "remainder"
        rec["events"].append("remainder:" + element_id)
        return {"ok": true, "variant": "remainder",
            "outcome": "remainder",
            "handling": rec["remainder_handling"],
            "remainder_ids": (rec["remainder_ids"] as Array).duplicate()}
    assigned.append(segment_id)
    el["segments"] = assigned
    (rec["remainder_ids"] as Array).erase(element_id)
    var containing: Array = []
    var parent := String(seg.get("parent", ""))
    if parent != "":
        containing.append(parent)
    rec["events"].append("assign:" + element_id
        + "->" + segment_id)
    return {"ok": true, "variant": rec["variant"],
        "outcome": "assigned",
        "segments": assigned.duplicate(),
        "containing": containing}


func collect_remainder(rid: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["variant"] in ["unpartitioned", "no_partition"]:
        return {"ok": false,
            "reason": "remainder before partitioning refused: remainder is never unpartitioned"}
    var left: Array = []
    for e in rec["elements"]:
        if (e.get("segments", []) as Array).is_empty() \
                and not (rec["remainder_ids"] as Array).has(
                    String(e.get("id", ""))):
            left.append(String(e.get("id", "")))
    for eid in left:
        rec["remainder_ids"].append(eid)
    if (rec["remainder_ids"] as Array).is_empty():
        return {"ok": true, "variant": rec["variant"],
            "outcome": "no_remainder",
            "remainder_ids": []}
    rec["variant"] = "remainder"
    rec["events"].append("remainder:collect")
    return {"ok": true, "variant": "remainder",
        "outcome": "remainder",
        "handling": rec["remainder_handling"],
        "remainder_ids": (rec["remainder_ids"] as Array).duplicate()}


func merge(rid: String, segment_a: String,
        segment_b: String,
        merge_rule: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not bool(rec["merge_allowed"]):
        return {"ok": false,
            "reason": "hazard refused: merging segments the rowed kind kept apart, with no rowed merge rule"}
    if merge_rule != String(rec["merge_rule"]):
        return {"ok": false,
            "reason": "merge on an unrowed merge rule refused"}
    if rec["variant"] in ["unpartitioned", "no_partition",
            "merged"]:
        return {"ok": false,
            "reason": "merge requires a partitioned, unmerged record; merged is never split"}
    if segment_a == segment_b \
            or _segment(rec, segment_a).is_empty() \
            or _segment(rec, segment_b).is_empty():
        return {"ok": false,
            "reason": "merge segments must both be in the rowed partition set and distinct"}
    var merged_id := segment_a + "+" + segment_b
    var kept: Array = []
    for s in rec["segments"]:
        if String(s.get("id", "")) not in [segment_a,
                segment_b]:
            kept.append(s)
    kept.append({"id": merged_id, "capacity": 0,
        "parent": ""})
    rec["segments"] = kept
    for e in rec["elements"]:
        var assigned: Array = e.get("segments", [])
        var had := assigned.has(segment_a) \
            or assigned.has(segment_b)
        assigned.erase(segment_a)
        assigned.erase(segment_b)
        if had:
            assigned.append(merged_id)
        e["segments"] = assigned
    rec["merged_from"] = [segment_a, segment_b]
    rec["variant"] = "merged"
    rec["events"].append("merge:" + merged_id)
    return {"ok": true, "variant": "merged",
        "merged_segment": merged_id,
        "merged_from": [segment_a, segment_b]}


func split(rid: String, segment_id: String,
        moving_element_ids: Array,
        split_trigger: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not _named(String(rec["split_trigger"])) \
            or split_trigger != String(rec["split_trigger"]):
        return {"ok": false,
            "reason": "split on an unrowed split trigger refused"}
    if rec["variant"] in ["unpartitioned", "no_partition",
            "split"]:
        return {"ok": false,
            "reason": "split requires a partitioned, unsplit record; split is never merged"}
    if _segment(rec, segment_id).is_empty():
        return {"ok": false,
            "reason": "split segment outside the rowed partition set refused"}
    if rec["variant"] == "merged" \
            and not moving_element_ids.is_empty():
        return {"ok": false,
            "reason": "splitting a merged segment restores its rowed constituents; moving elements are not rowed"}
    if rec["variant"] != "merged" \
            and moving_element_ids.is_empty():
        return {"ok": false,
            "reason": "split with nothing moving refused"}
    var in_segment: Array = []
    for e in rec["elements"]:
        if (e.get("segments", []) as Array).has(segment_id):
            in_segment.append(String(e.get("id", "")))
    for eid in moving_element_ids:
        if not in_segment.has(String(eid)):
            return {"ok": false,
                "reason": "split moving element outside the segment refused"}
    if rec["variant"] != "merged" \
            and moving_element_ids.size() >= in_segment.size():
        return {"ok": false,
            "reason": "split moving every element refused: nothing is kept in the original segment"}
    if rec["variant"] == "merged":
        var from: Array = rec["merged_from"]
        var kept: Array = []
        for s in rec["segments"]:
            if String(s.get("id", "")) != segment_id:
                kept.append(s)
        for sid in from:
            kept.append({"id": String(sid),
                "capacity": 0, "parent": ""})
        rec["segments"] = kept
        # Constituent membership was recorded at
        # merge time in events only, so restored
        # segments start empty and elements return
        # to the remainder, labelled, never lost.
        for e in rec["elements"]:
            var assigned: Array = e.get("segments", [])
            if assigned.has(segment_id):
                assigned.erase(segment_id)
                e["segments"] = assigned
                if not (rec["remainder_ids"] as Array).has(
                        String(e.get("id", ""))):
                    rec["remainder_ids"].append(
                        String(e.get("id", "")))
        rec["split_from"] = segment_id
        rec["merged_from"] = []
    else:
        var new_id := segment_id + "#split"
        if not _segment(rec, new_id).is_empty():
            return {"ok": false,
                "reason": "split segment already exists"}
        (rec["segments"] as Array).append(
            {"id": new_id, "capacity": 0, "parent": ""})
        for e in rec["elements"]:
            if moving_element_ids.has(String(e.get("id", ""))):
                var assigned: Array = e.get("segments", [])
                assigned.erase(segment_id)
                assigned.append(new_id)
                e["segments"] = assigned
        rec["split_from"] = segment_id
    rec["variant"] = "split"
    rec["events"].append("split:" + segment_id)
    return {"ok": true, "variant": "split",
        "split_from": segment_id,
        "remainder_ids": (rec["remainder_ids"] as Array).duplicate()}


func variant_of(rid: String) -> String:
    var rec := _rec(rid)
    return String(rec.get("variant", "unknown"))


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
            if variant != "no_partition" \
                    or not (rec.get("segments", []) as Array).is_empty() \
                    or not (rec.get("elements", []) as Array).is_empty():
                return {"ok": false,
                    "reason": "forged no-partition carrying segments or presented unpartitioned refused"}
            continue
        var remainder_ids: Array = rec.get("remainder_ids", [])
        if variant == "unpartitioned" \
                and not remainder_ids.is_empty():
            return {"ok": false,
                "reason": "hazard refused: remainder presented as unpartitioned, hiding that only part of the subject was partitioned"}
        if variant == "remainder" and remainder_ids.is_empty():
            return {"ok": false,
                "reason": "forged remainder without a remainder segment refused"}
        if variant == "merged" \
                and (rec.get("merged_from", []) as Array).size() != 2:
            return {"ok": false,
                "reason": "forged merged without its constituents refused: merged never split"}
        if variant == "split" \
                and String(rec.get("split_from", "")) == "":
            return {"ok": false,
                "reason": "forged split without a split segment refused: split never merged"}
        if variant == "overlapping" \
                and String(rec.get("kind", "")) != "overlapping":
            return {"ok": false,
                "reason": "forged overlapping on a non-overlapping kind refused"}
        if variant == "nested" \
                and String(rec.get("kind", "")) != "nested":
            return {"ok": false,
                "reason": "forged nested on a non-nested kind refused"}
        if variant == "disjoint" \
                and String(rec.get("kind", "")) != "disjoint":
            return {"ok": false,
                "reason": "forged disjoint on a non-disjoint kind refused"}
        if String(rec.get("kind", "")) in ["disjoint",
                "flat", "nested"]:
            for e in rec.get("elements", []):
                if (e.get("segments", []) as Array).size() > 1:
                    return {"ok": false,
                        "reason": "forged overlapping invented contrary to rows refused"}
        if variant in ["partitioned", "disjoint",
                "overlapping", "nested", "remainder",
                "merged", "split"] \
                and (rec.get("segments", []) as Array).is_empty():
            return {"ok": false,
                "reason": "forged partitioned without a partition set refused"}
    _records = incoming.duplicate(true)
    return {"ok": true, "records": _records.size()}
