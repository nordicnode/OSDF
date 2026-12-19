extends RefCounted

## Prompt 1.26 sole owner: core correspondence forms.
## Host Prompt 1.25 cited, restated none. Template
## Prompt 70.57 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.57 and VERIFY-62-01-F15-1-26-correspondence.
## Registers 140.42/444.39 cited by label only.
## Identity (37/58), precedence (35), aggregation
## (46), absence (43), provenance (48), selection
## (50), authority (52), capacity (56),
## reversibility (57), representation (59),
## dependency (60) and custody (61) cited by
## label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names correspondence only in the
## COMBAT_CHARGE_COLLISION announcement token and
## prose ("the default corresponds to") in the
## init.txt zoom comment; no mapped subject pair,
## mapping kind, mapping key, totality/coverage,
## collision/ambiguity, inverse lookup, drift or
## desync, reconciliation/repair or mapping
## recording rule for core state is named, and
## neither occurrence is generalised here. No
## invented classic correspondence behaviour and
## no v50/Steam behaviour is claimed. Every
## ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a reused
## identifier never resolves an old-era reference
## to its successor object (eras distinguish
## retired and successor identifiers; era-mismatched
## resolution is refused, never silently the new
## object); two modes claiming the same active
## site collide explicitly, never both mapped;
## a date is derived from the tick the simulation
## holds, and a tick/date pair recomputed from
## different origins is desynced, never presented
## reconciled; a source mapped to two targets
## contrary to its rowed kind is colliding, and
## to none where a mapping is rowed is unmapped,
## neither presented mapped; inverse lookup
## disagreeing with the forward mapping is
## ambiguous or refused, never silently agreed;
## drift is detected on its named trigger and
## repair runs only within the rowed sides by
## the named repairer, beyond-scope or ungranted
## repair refused. Mapped, unmapped,
## partially-mapped, colliding, ambiguous,
## drifted, desynced, reconciled, orphaned and
## no-mapping never collapse; partial is never
## total, colliding or ambiguous never resolved,
## drifted or desynced never reconciled, and
## orphaned, unmapped or no-mapping never still
## mapped. Unknown/unmapped is never shown mapped
## or safe.

const VERIFY_ROW := "VERIFY-62-01-F15-1-26-correspondence"
const TEMPLATE_OWNER := "70.57"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["worldgen_handoff",
    "mode_entry_exit", "object_creation_destruction",
    "identifier_allocation_reuse",
    "tick_calendar_advance", "save_load_core"]
const TRANSITIONS := ["map", "remap", "unmap",
    "reconcile"]
const VARIANTS := ["mapped", "unmapped",
    "partially_mapped", "colliding", "ambiguous",
    "drifted", "desynced", "reconciled", "orphaned",
    "no_mapping"]
const KINDS := ["one_to_one", "one_to_many",
    "many_to_one", "many_to_many", "partial"]
const KEYS := ["id", "name", "position", "index",
    "designation"]
const COVERAGES := ["total", "partial"]
const DRIFT_TRIGGERS := ["rename", "move", "split",
    "merge", "destroy", "regenerate"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "worldgen_handoff/reconcile":
        "no prior mapping exists before the world generation handoff interim: reconciliation needs two sides that once agreed, so reconcile is rowed only after a mapping exists",
    "tick_calendar_advance/unmap":
        "a held tick always maps to a calendar date interim: unmapping tick from date would leave time with no date, so the pair may drift or desync but never unmap",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var pair := "mapped subject pair stated in words (source side and target side: object and identifier, mode and world/site/adventurer, tick and calendar date, registry entry and successor object), interim"
                var kind := "mapping kind one-to-one/one-to-many/many-to-one/many-to-many/partial stated with direction, interim"
                var mkey := "mapping key id/name/position/index/designation joining the sides stated, interim"
                var totality := "totality/coverage stated: which sources and targets must map and which may stay unmapped, interim"
                var collision := "collision/ambiguity detection, ordering and resolution stated; colliding never presented resolved, interim"
                var inverse := "inverse lookup stated: whether defined and whether it agrees with the forward mapping, interim"
                var drift := "drift/desync stated: rename/move/split/merge/destroy/regenerate and different-origin recomputation triggers named, interim"
                var repair := "reconciliation/repair stated: detection, named repairer and rowed scope; beyond-scope or ungranted repair refused, interim"
                var recording := "mapping recording stated with named observers; map/remap/collision/drift/repair events recorded and surviving save/load and side destruction, interim"
                if variant == "unmapped":
                    pair = "source side stated, no target mapped where a mapping is rowed: unmapped, distinct from no-mapping"
                    inverse = "inverse lookup undefined for the unmapped source and stated so"
                elif variant == "no_mapping":
                    pair = "both sides stated; no mapping ruling joins them"
                    kind = "no kind: nothing is one-to-one, one-to-many, many-to-one, many-to-many or partial"
                    mkey = "no key: no id, name, position, index or designation joins the sides"
                    totality = "no coverage ruling: neither side must map"
                    collision = "no collision: no mapping exists to collide"
                    inverse = "no inverse lookup: nothing maps forward"
                    drift = "no drift/desync: no sides are joined"
                    repair = "no reconciliation: nothing to repair"
                    recording = "no mapping record: only the no-mapping row itself is printed"
                elif variant == "partially_mapped":
                    totality = "partial coverage stated in words: some sources or targets legitimately unmapped; never presented total"
                elif variant == "colliding":
                    collision = "colliding: one source or target claimed contrary to the rowed kind, both claims recorded, never presented resolved"
                elif variant == "ambiguous":
                    inverse = "ambiguous: inverse lookup returns more than one candidate or disagrees with the forward mapping; never silently agreed"
                elif variant == "drifted":
                    drift = "drifted on a named trigger (rename/move/split/merge/destroy/regenerate), detected and recorded; never presented reconciled"
                elif variant == "desynced":
                    drift = "desynced: sides recomputed from different origins disagree, detected and recorded; distinct from drifted, never presented reconciled"
                elif variant == "reconciled":
                    repair = "reconciled by the named repairer within the rowed sides, inverse lookup agreeing again, repair recorded"
                elif variant == "orphaned":
                    pair = "source side stated, its target destroyed or retired: orphaned, distinct from unmapped and from no-mapping"
                    inverse = "inverse lookup finds no live target for the orphaned source and stated so"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "mapped_pair": pair,
                    "mapping_kind": kind,
                    "mapping_key": mkey,
                    "totality_coverage": totality,
                    "collision_ambiguity": collision,
                    "inverse_lookup": inverse,
                    "drift_desync": drift,
                    "reconciliation_repair": repair,
                    "mapping_recording": recording,
                    "crossing_persistence": "save/load/transform/transfer preserve the tuple or print the recomputation point, re-judged on load, interim",
                    "distinction": "mapped/partially-mapped, unmapped/no-mapping, colliding/ambiguous, drifted/desynced and reconciled/orphaned distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none" \
        and t != "unmapped"


func create_record(rid: String, surface: String,
        source: String, target: String, kind: String,
        mkey: String, coverage: String,
        collision_rule: String, inverse_rule: String,
        repairer: String, recording: String,
        observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not _named(source):
        return {"ok": false, "reason": "unnamed source side"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed mapping kind"}
    if not KEYS.has(mkey):
        return {"ok": false, "reason": "unrowed mapping key"}
    if not COVERAGES.has(coverage):
        return {"ok": false, "reason": "unrowed coverage"}
    if kind == "partial" and coverage == "total":
        return {"ok": false,
            "reason": "partial kind presented total refused"}
    if not _named(collision_rule) \
            or not _named(inverse_rule) \
            or not _named(repairer) \
            or not _named(recording):
        return {"ok": false,
            "reason": "collision, inverse, repairer and recording in words"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var state := "mapped"
    var targets: Array = []
    if target.strip_edges() == "":
        state = "unmapped" if coverage == "total" \
            else "partially_mapped"
    else:
        if not _named(target):
            return {"ok": false,
                "reason": "unknown target never mapped"}
        targets = [target]
        if kind == "partial" or coverage == "partial":
            state = "partially_mapped"
    _records[rid] = {
        "id": rid, "surface": surface,
        "source": source, "targets": targets,
        "kind": kind, "key": mkey,
        "coverage": coverage, "state": state,
        "collision_rule": collision_rule,
        "inverse_rule": inverse_rule,
        "repairer": repairer, "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "era": 1, "retired_eras": [],
        "colliding_target": "", "drift_trigger": "",
        "reconciled_by": "", "history": ["mapped"],
    }
    return {"ok": true, "state": state}


func state_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "state": "unknown_unmapped"}
    var r: Dictionary = _records[rid]
    return {"ok": true, "state": r["state"],
        "source": r["source"],
        "targets": (r["targets"] as Array).duplicate(),
        "kind": r["kind"], "coverage": r["coverage"],
        "era": r["era"]}


func add_target(rid: String, target: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["state"] in ["orphaned", "no_mapping"]:
        return {"ok": false,
            "reason": "orphaned or unruled mapping takes no target"}
    if not _named(target):
        return {"ok": false, "reason": "unknown target"}
    var targets: Array = r["targets"]
    if targets.has(target):
        return {"ok": false, "reason": "target already mapped"}
    if r["kind"] in ["one_to_one", "many_to_one",
            "partial"] and not targets.is_empty():
        r["colliding_target"] = target
        r["state"] = "colliding"
        r["history"].append("colliding:" + target)
        return {"ok": false, "state": "colliding",
            "reason": "source mapped to two targets contrary to rows"}
    targets.append(target)
    if r["state"] == "unmapped":
        r["state"] = "mapped"
    r["history"].append("mapped:" + target)
    return {"ok": true, "state": r["state"]}


func inverse_lookup(target: String) -> Dictionary:
    var hits: Array = []
    for rid in _records:
        var r: Dictionary = _records[rid]
        if (r["targets"] as Array).has(target) \
                and r["state"] not in ["orphaned",
                "unmapped", "no_mapping"]:
            hits.append(rid)
    if hits.is_empty():
        return {"ok": false, "state": "unmapped",
            "reason": "no source maps to that target"}
    if hits.size() > 1:
        return {"ok": false, "state": "ambiguous",
            "candidates": hits,
            "reason": "inverse lookup returns more than one source"}
    return {"ok": true, "state": "mapped",
        "source_record": hits[0]}


func unmap(rid: String, reason: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["surface"] == "tick_calendar_advance":
        return {"ok": false,
            "reason": "tick and date never unmap interim"}
    if not _named(reason):
        return {"ok": false, "reason": "unnamed unmap reason"}
    r["targets"] = []
    r["state"] = "unmapped"
    r["history"].append("unmapped:" + reason)
    return {"ok": true, "state": "unmapped"}


func orphan(rid: String, cause: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if (r["targets"] as Array).is_empty():
        return {"ok": false,
            "reason": "no live target to orphan"}
    if not _named(cause):
        return {"ok": false, "reason": "unnamed orphan cause"}
    r["targets"] = []
    r["state"] = "orphaned"
    r["history"].append("orphaned:" + cause)
    return {"ok": true, "state": "orphaned"}


func drift(rid: String, trigger: String,
        desync: bool = false) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["state"] in ["unmapped", "orphaned",
            "no_mapping"]:
        return {"ok": false,
            "reason": "no joined sides to drift"}
    if desync:
        if trigger != "different_origin_recompute":
            return {"ok": false,
                "reason": "desync only from different-origin recomputation"}
        r["state"] = "desynced"
    else:
        if not DRIFT_TRIGGERS.has(trigger):
            return {"ok": false,
                "reason": "unrowed drift trigger"}
        r["state"] = "drifted"
    r["drift_trigger"] = trigger
    r["history"].append(String(r["state"]) + ":" + trigger)
    return {"ok": true, "state": r["state"]}


func reconcile(rid: String, repairer: String,
        scope: String, new_target: String = "") -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["state"] not in ["colliding", "drifted",
            "desynced", "orphaned"]:
        return {"ok": false,
            "reason": "nothing to reconcile"}
    if repairer != String(r["repairer"]):
        return {"ok": false,
            "reason": "repair by an ungranted actor refused"}
    if scope != String(r["source"]):
        return {"ok": false,
            "reason": "repair beyond the rowed sides refused"}
    if new_target.strip_edges() != "":
        if not _named(new_target):
            return {"ok": false, "reason": "unknown target"}
        r["targets"] = [new_target]
    elif (r["targets"] as Array).is_empty():
        return {"ok": false,
            "reason": "reconcile with no target refused"}
    r["colliding_target"] = ""
    r["drift_trigger"] = ""
    r["reconciled_by"] = repairer
    r["state"] = "reconciled"
    r["history"].append("reconciled:" + repairer)
    return {"ok": true, "state": "reconciled"}


func retire_and_reuse(rid: String,
        successor: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["surface"] != "identifier_allocation_reuse":
        return {"ok": false,
            "reason": "identifier reuse only on its surface"}
    if not _named(successor):
        return {"ok": false, "reason": "unnamed successor"}
    (r["retired_eras"] as Array).append(int(r["era"]))
    r["era"] = int(r["era"]) + 1
    r["targets"] = [successor]
    r["state"] = "mapped"
    r["history"].append("reused:era%d" % int(r["era"]))
    return {"ok": true, "state": "mapped",
        "era": r["era"]}


func resolve_era(rid: String, era: int) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "state": "unknown_unmapped"}
    var r: Dictionary = _records[rid]
    if era != int(r["era"]):
        return {"ok": false, "state": "orphaned",
            "reason": "retired identifier era never resolves to its successor"}
    var targets: Array = r["targets"]
    if targets.is_empty():
        return {"ok": false, "state": r["state"]}
    return {"ok": true, "state": "mapped",
        "target": targets[0], "era": era}


func crossing(rid: String, point: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "state": "unknown_unmapped"}
    var r: Dictionary = _records[rid]
    if r["persistence_points"].has(point):
        return {"ok": true, "state": r["state"],
            "preserved": true}
    r["state"] = "unknown_unmapped"
    r["targets"] = []
    return {"ok": true, "state": "unknown_unmapped",
        "preserved": false,
        "invalidation_point": point}


func serialize() -> Dictionary:
    var out := {}
    for rid in _records:
        out[rid] = (_records[rid] as Dictionary).duplicate(true)
    return {"records": out, "verify_row": VERIFY_ROW,
        "template_owner": TEMPLATE_OWNER, "label": LABEL}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var r: Dictionary = incoming[rid]
        for f in ["surface", "source", "targets",
                "kind", "key", "coverage", "state",
                "collision_rule", "inverse_rule",
                "repairer", "recording", "observers",
                "persistence_points", "era",
                "retired_eras", "colliding_target",
                "drift_trigger", "reconciled_by",
                "history"]:
            if not r.has(f):
                return {"ok": false,
                    "reason": "truncated record " + String(rid)}
        if not SURFACES.has(String(r["surface"])) \
                or not KINDS.has(String(r["kind"])) \
                or not KEYS.has(String(r["key"])) \
                or not COVERAGES.has(String(r["coverage"])):
            return {"ok": false,
                "reason": "unrowed surface, kind, key or coverage"}
        var state := String(r["state"])
        var targets: Array = r["targets"]
        if state not in VARIANTS \
                and state != "unknown_unmapped":
            return {"ok": false, "reason": "unrowed state"}
        if String(r["kind"]) == "partial" \
                and String(r["coverage"]) == "total":
            return {"ok": false,
                "reason": "partial presented total"}
        if state in ["mapped", "reconciled"] \
                and targets.is_empty():
            return {"ok": false,
                "reason": "mapped with no target"}
        if state in ["unmapped", "orphaned",
                "no_mapping", "unknown_unmapped"] \
                and not targets.is_empty():
            return {"ok": false,
                "reason": "unmapped state carrying a target"}
        if state == "colliding" \
                and not _named(String(r["colliding_target"])):
            return {"ok": false,
                "reason": "colliding without a second claim"}
        if state in ["drifted", "desynced"] \
                and not _named(String(r["drift_trigger"])):
            return {"ok": false,
                "reason": "drifted without a trigger"}
        if state == "reconciled" \
                and String(r["reconciled_by"]) \
                != String(r["repairer"]):
            return {"ok": false,
                "reason": "reconciled by an ungranted actor"}
        if String(r["kind"]) in ["one_to_one",
                "many_to_one", "partial"] \
                and targets.size() > 1:
            return {"ok": false,
                "reason": "source mapped to two targets contrary to rows"}
        if (r["retired_eras"] as Array).has(int(r["era"])):
            return {"ok": false,
                "reason": "live era also retired"}
    _records = incoming.duplicate(true)
    return {"ok": true, "count": _records.size()}
