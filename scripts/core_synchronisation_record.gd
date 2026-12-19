extends RefCounted

## Prompt 1.32 sole owner: core synchronisation forms.
## Host Prompt 1.31 cited, restated none. Template
## Prompt 70.63 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.63 and VERIFY-68-01-F15-1-32-synchronisation.
## Registers 140.48/444.45 cited by label only.
## Redundancy (67) and dependency (60) for
## participants/readiness, interruption (64) and
## feedback (65) for wait/release, granularity (63)
## and measurement (36) for skew/tolerance, failure
## (47) and absence (43) for late/missing handling,
## provenance (48) for recording, cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names vertical synchronization only
## as a display behaviour beside FPS/G_FPS caps in
## init.txt, pause binds and PAUSE_ON_LOAD, and
## seasonal announcements; no barrier, rendezvous,
## readiness, wait/hold, release trigger, skew
## tolerance, or late/early/missing participant rule
## is named. That display token is not generalised
## into a classic core synchronisation rule. No
## invented classic synchronisation behaviour and
## no v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: seasonal
## rollover never fires before tick participants
## settle (release before every rowed participant is
## ready is refused); unpause never releases systems
## in an unrowed order (staggered release requires a
## named release order covering every participant,
## all-at-once is stated as such); a missing
## calendar participant is never treated as late
## (missing is its own state and handling, distinct
## from late in record, outcome and persistence).
## Release from an unrowed trigger, a participant
## counted ready without its rowed readiness
## condition, skewed presented as synchronised,
## missing-participant as late, wait/hold invented
## contrary to rows, and desynchronisation collapsed
## into no-synchronisation are all refused.
## Synchronised, waiting-at-barrier, released,
## skewed, late, early, missing-participant,
## desynchronised and no-synchronisation never
## collapse. Unknown is never shown synchronised.

const VERIFY_ROW := "VERIFY-68-01-F15-1-32-synchronisation"
const TEMPLATE_OWNER := "70.63"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["world_fortress_tick_advance",
    "pause_and_unpause", "speed_and_frame_stepping",
    "embark_and_abandon_transitions", "save_and_load",
    "seasonal_and_calendar_rollover"]
const TRANSITIONS := ["wait", "release", "skew",
    "desynchronise"]
const VARIANTS := ["synchronised",
    "waiting_at_barrier", "released", "skewed",
    "late", "early", "missing_participant",
    "desynchronised", "no_synchronisation"]
const KINDS := ["barrier", "rendezvous",
    "simultaneous_start", "simultaneous_finish",
    "phase_lock", "none"]
const SUBJECT_KINDS := ["simulation_tick",
    "calendar_phase", "pause_state", "embark_party",
    "save_snapshot", "none"]
const RELEASE_MODES := ["all_at_once", "staggered",
    "none"]
const HANDLINGS := ["proceed", "wait", "substitute",
    "desynchronise", "refuse"]
const JOIN_RULES := ["join_current_cycle",
    "wait_next_rendezvous", "refused"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "save_and_load/desynchronise":
        "no desynchronised save/load interim: a snapshot either restores the synchronisation tuple verbatim or the load is refused, never half-restored into desynchronisation",
    "pause_and_unpause/skew":
        "no skewed pause state interim: pause is a single held state, and skew is rowed on tick/calendar participants, never on the pause state itself",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subjects := "coordinating subjects stated (simulation tick, calendar phase, pause state, embark party or save snapshot as rowed); absence of any coordinating subject stated in words, interim"
                var kind := "synchronisation kind stated (barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none as rowed), interim"
                var point := "rendezvous/phase point stated in words; absence of a point stated in words, interim"
                var readiness := "readiness condition each participant must meet before it counts as ready, stated in words; counted ready without it is refused, interim"
                var wait_rule := "wait/hold rule stated: who waits, under what hold, whether it can time out, be interrupted or be abandoned; absence of a hold stated in words, interim"
                var release := "release trigger stated exactly, all-at-once or staggered with named order; release from an unrowed trigger is refused, interim"
                var skew := "skew/tolerance window stated with basis in words, what happens inside it and outside it; no invented classic tolerance, interim"
                var handling := "late, early and missing participant handling stated separately: proceed, wait, substitute or desynchronise; missing strictly apart from late, interim"
                var recording := "synchronisation recording stated: wait, release, skew and desynchronisation recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "synchronised":
                    readiness = "every rowed participant met its readiness condition at the phase point; synchronised is distinct from waiting-at-barrier and from skewed, interim"
                elif variant == "waiting_at_barrier":
                    wait_rule = "participants hold at the barrier under the rowed wait rule until the rowed release trigger; waiting-at-barrier is distinct from desynchronised, interim"
                elif variant == "released":
                    release = "release happened only on the rowed trigger, all-at-once or staggered in the named order; a participant arriving during release follows the rowed join rule, interim"
                elif variant == "skewed":
                    skew = "a participant is offset from the phase point; inside tolerance it is skewed-and-tolerated, outside tolerance it desynchronises; skewed is never presented as synchronised, interim"
                elif variant == "late":
                    handling = "a participant arrived after the phase point beyond tolerance; late handling rowed separately and never conflated with missing-participant, interim"
                elif variant == "early":
                    handling = "a participant arrived before the phase point beyond tolerance and waits or is refused as rowed; early is distinct from late and from waiting-at-barrier, interim"
                elif variant == "missing_participant":
                    handling = "a rowed participant never arrived; missing handling rowed separately (proceed, wait, substitute or desynchronise) and missing is never treated as late, interim"
                elif variant == "desynchronised":
                    kind = "coordination existed and broke: participants no longer share the phase point; desynchronised is distinct from no-synchronisation, interim"
                elif variant == "no_synchronisation":
                    subjects = "no coordinating subject at all, stated in words; the surface prints its no-synchronisation row explicitly"
                    kind = "synchronisation kind none, stated in words"
                    point = "no rendezvous or phase point, stated in words"
                    readiness = "no readiness condition because nothing coordinates, stated in words"
                    wait_rule = "no wait or hold, stated in words"
                    release = "no release trigger, stated in words"
                    skew = "no skew or tolerance window, stated in words"
                    handling = "no late, early or missing handling because there are no participants, stated in words"
                    recording = "no synchronisation record: only the no-synchronisation row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "coordinating_subjects": subjects,
                    "synchronisation_kind": kind,
                    "rendezvous_phase_point": point,
                    "readiness_condition": readiness,
                    "wait_hold_rule": wait_rule,
                    "release_trigger": release,
                    "skew_tolerance_window": skew,
                    "late_early_missing_handling": handling,
                    "synchronisation_recording": recording,
                    "presentation": "synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation distinguishable where rowed, with readiness, wait, release trigger and skew shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subjects, kind, phase point, readiness, wait rule, release trigger and order, tolerance, handling and participant states verbatim or print the recomputation point; missing never becomes late and desynchronised never becomes no-synchronisation across a crossing, interim",
                    "distinction": "synchronised/waiting-at-barrier, waiting-at-barrier/released, released/skewed, skewed/late, late/early, early/missing-participant, missing-participant/desynchronised, desynchronised/no-synchronisation and waiting-at-barrier/desynchronised distinct, interim",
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
        subjects: Array, subject_kind: String,
        kind: String, phase_point: String,
        readiness_condition: String,
        wait_rule: String, wait_timeout: String,
        release_trigger: String, release_mode: String,
        release_order: Array,
        tolerance: float, tolerance_basis: String,
        late_handling: String, early_handling: String,
        missing_handling: String,
        join_during_release: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed synchronisation kind"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if not subjects.is_empty() \
                or subject_kind != "none" \
                or tolerance != 0.0 \
                or release_mode != "none":
            return {"ok": false,
                "reason": "no-synchronisation row carrying subjects, tolerance or release refused: absence stated, never blank"}
    else:
        if subjects.size() < 2:
            return {"ok": false,
                "reason": "coordinating subjects required: at least two participants, or kind none stated"}
        var seen := {}
        for s in subjects:
            if not _named(String(s)) or seen.has(String(s)):
                return {"ok": false,
                    "reason": "unnamed or duplicate participant refused"}
            seen[String(s)] = true
        if subject_kind == "none":
            return {"ok": false,
                "reason": "coordinating subject kind required"}
        if not _named(phase_point):
            return {"ok": false,
                "reason": "rendezvous/phase point in words required"}
        if not _named(readiness_condition):
            return {"ok": false,
                "reason": "readiness condition in words required"}
        if not _named(wait_rule) \
                or not _named(wait_timeout):
            return {"ok": false,
                "reason": "wait/hold rule and timeout/interruption/abandonment ruling in words required: wait invented contrary to rows refused"}
        if not _named(release_trigger):
            return {"ok": false,
                "reason": "release trigger in words required"}
        if not RELEASE_MODES.has(release_mode) \
                or release_mode == "none":
            return {"ok": false,
                "reason": "release mode all-at-once or staggered required"}
        if release_mode == "staggered":
            if release_order.size() != subjects.size():
                return {"ok": false,
                    "reason": "staggered release requires a named order covering every participant: unpause releasing in an unrowed order refused"}
            for s in subjects:
                if not release_order.has(s):
                    return {"ok": false,
                        "reason": "release order missing a participant refused"}
        elif not release_order.is_empty():
            return {"ok": false,
                "reason": "all-at-once release carrying a staggered order refused"}
        if tolerance < 0.0 or not _basis_ok(tolerance_basis):
            return {"ok": false,
                "reason": "skew tolerance basis in words required: no invented classic tolerance"}
        for h in [late_handling, early_handling,
                missing_handling]:
            if not HANDLINGS.has(h):
                return {"ok": false,
                    "reason": "late/early/missing handling must be rowed separately"}
        if not JOIN_RULES.has(join_during_release):
            return {"ok": false,
                "reason": "join-during-release rule required"}
        if not _named(recording):
            return {"ok": false,
                "reason": "synchronisation recording in words required"}
    var participants := {}
    for s in subjects:
        participants[String(s)] = {
            "state": "waiting_at_barrier",
            "ready": false, "offset": 0.0,
            "arrived": false}
    _records[rid] = {
        "surface": surface, "subjects": subjects.duplicate(),
        "subject_kind": subject_kind, "kind": kind,
        "phase_point": phase_point,
        "readiness_condition": readiness_condition,
        "wait_rule": wait_rule, "wait_timeout": wait_timeout,
        "release_trigger": release_trigger,
        "release_mode": release_mode,
        "release_order": release_order.duplicate(),
        "tolerance": tolerance,
        "tolerance_basis": tolerance_basis,
        "late_handling": late_handling,
        "early_handling": early_handling,
        "missing_handling": missing_handling,
        "join_during_release": join_during_release,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "participants": participants,
        "variant": "no_synchronisation" if kind == "none" \
            else "waiting_at_barrier",
        "events": [],
    }
    return {"ok": true, "variant": _records[rid]["variant"]}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func variant_of(rid: String) -> String:
    return String(_rec(rid).get("variant", "unknown"))


func participant_state(rid: String,
        participant: String) -> String:
    var r := _rec(rid)
    if r.is_empty() \
            or not r["participants"].has(participant):
        return "unknown"
    return String(r["participants"][participant]["state"])


func arrive(rid: String, participant: String,
        offset: float, readiness_met: bool) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if r["kind"] == "none":
        return {"ok": false,
            "reason": "no-synchronisation row has no participants"}
    if not r["participants"].has(participant):
        if r["variant"] == "released":
            match String(r["join_during_release"]):
                "join_current_cycle":
                    r["subjects"].append(participant)
                    r["participants"][participant] = {
                        "state": "released", "ready": true,
                        "offset": offset, "arrived": true}
                    r["events"].append(
                        "joined_current_cycle:" + participant)
                    return {"ok": true, "variant": "released",
                        "joined": "current_cycle"}
                "wait_next_rendezvous":
                    r["events"].append(
                        "waits_next_rendezvous:" + participant)
                    return {"ok": true,
                        "variant": String(r["variant"]),
                        "joined": "next_rendezvous"}
                _:
                    return {"ok": false,
                        "reason": "arrival during release refused as rowed"}
        return {"ok": false, "reason": "unrowed participant"}
    var p: Dictionary = r["participants"][participant]
    if p["state"] == "missing_participant":
        return {"ok": false,
            "reason": "missing participant arriving is a new rowed cycle, never reclassified late"}
    if not readiness_met:
        return {"ok": false,
            "reason": "participant counted ready without its rowed readiness condition refused"}
    p["arrived"] = true
    p["ready"] = true
    p["offset"] = offset
    var tol := float(r["tolerance"])
    if offset < -tol:
        p["state"] = "early"
        if r["early_handling"] == "refuse":
            p["ready"] = false
            return {"ok": false, "variant": "early",
                "reason": "early participant refused as rowed"}
        r["variant"] = "early"
    elif offset > tol:
        p["state"] = "late"
        r["variant"] = "late"
    elif offset != 0.0:
        p["state"] = "skewed"
        r["variant"] = "skewed"
    else:
        p["state"] = "synchronised"
        if _all_ready(r):
            r["variant"] = "synchronised"
    r["events"].append("arrived:" + participant)
    return {"ok": true, "variant": String(r["variant"]),
        "participant_state": String(p["state"])}


func _all_ready(r: Dictionary) -> bool:
    for s in r["subjects"]:
        var p: Dictionary = r["participants"][String(s)]
        if not p["ready"] \
                or p["state"] == "missing_participant":
            return false
    return true


func mark_missing(rid: String,
        participant: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty() \
            or not r["participants"].has(participant):
        return {"ok": false, "reason": "unknown participant"}
    var p: Dictionary = r["participants"][participant]
    if p["arrived"]:
        return {"ok": false,
            "reason": "arrived participant cannot become missing: missing apart from late"}
    p["state"] = "missing_participant"
    p["ready"] = false
    r["variant"] = "missing_participant"
    r["events"].append("missing:" + participant)
    return {"ok": true, "variant": "missing_participant"}


func skew(rid: String, participant: String,
        offset: float) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty() \
            or not r["participants"].has(participant):
        return {"ok": false, "reason": "unknown participant"}
    var p: Dictionary = r["participants"][participant]
    if not p["arrived"]:
        return {"ok": false,
            "reason": "skew of a participant that never arrived refused: missing is not skewed"}
    p["offset"] = offset
    if absf(offset) <= float(r["tolerance"]):
        p["state"] = "synchronised" if offset == 0.0 \
            else "skewed"
        r["variant"] = String(p["state"])
    else:
        p["state"] = "desynchronised"
        r["variant"] = "desynchronised"
        r["events"].append("desynchronised:" + participant)
    return {"ok": true, "variant": String(r["variant"])}


func release(rid: String, trigger: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if r["kind"] == "none":
        return {"ok": false,
            "reason": "no-synchronisation row has no release"}
    if trigger != String(r["release_trigger"]):
        return {"ok": false,
            "reason": "release from an unrowed trigger refused"}
    var missing: Array = []
    var not_ready: Array = []
    for s in r["subjects"]:
        var p: Dictionary = r["participants"][String(s)]
        if p["state"] == "missing_participant":
            missing.append(String(s))
        elif not p["ready"]:
            not_ready.append(String(s))
    if not not_ready.is_empty():
        return {"ok": false, "variant": "waiting_at_barrier",
            "reason": "release before participants settle refused: seasonal rollover hazard repaired interim",
            "waiting": not_ready}
    if not missing.is_empty():
        match String(r["missing_handling"]):
            "wait":
                return {"ok": false,
                    "variant": "missing_participant",
                    "reason": "missing participant: group waits as rowed, never treated as late",
                    "missing": missing}
            "desynchronise":
                r["variant"] = "desynchronised"
                r["events"].append("desynchronised:missing")
                return {"ok": true,
                    "variant": "desynchronised",
                    "missing": missing}
            "refuse":
                return {"ok": false,
                    "variant": "missing_participant",
                    "reason": "release refused with missing participant as rowed",
                    "missing": missing}
            "substitute":
                r["events"].append(
                    "substituted_for_missing:" \
                    + ",".join(missing))
            "proceed":
                r["events"].append(
                    "proceeded_without_missing:" \
                    + ",".join(missing))
    var order: Array = r["release_order"].duplicate() \
        if r["release_mode"] == "staggered" \
        else r["subjects"].duplicate()
    for s in order:
        var p: Dictionary = r["participants"][String(s)]
        if p["state"] != "missing_participant":
            p["state"] = "released"
    r["variant"] = "released"
    r["events"].append("released:" + trigger)
    return {"ok": true, "variant": "released",
        "release_order": order,
        "release_mode": String(r["release_mode"])}


func serialize(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {}
    return r.duplicate(true)


func deserialize(data: Dictionary) -> Dictionary:
    var rid := String(data.get("record_id", ""))
    if rid == "" or _records.has(rid):
        return {"ok": false, "reason": "bad or duplicate id"}
    var kind := String(data.get("kind", ""))
    var variant := String(data.get("variant", ""))
    if not KINDS.has(kind) or not VARIANTS.has(variant):
        return {"ok": false, "reason": "unrowed kind/variant"}
    if kind == "none" and variant != "no_synchronisation":
        return {"ok": false,
            "reason": "desynchronised collapsed into no-synchronisation refused"}
    if kind != "none" and variant == "no_synchronisation":
        return {"ok": false,
            "reason": "coordinated row presented as no-synchronisation refused"}
    var participants: Dictionary = data.get(
        "participants", {})
    for name in participants:
        var p: Dictionary = participants[name]
        var state := String(p.get("state", ""))
        if state == "missing_participant" \
                and bool(p.get("arrived", false)):
            return {"ok": false,
                "reason": "missing-participant presented as late/arrived refused"}
        if state == "late" \
                and not bool(p.get("arrived", false)):
            return {"ok": false,
                "reason": "missing-participant relabelled late refused"}
        if bool(p.get("ready", false)) \
                and not bool(p.get("arrived", false)):
            return {"ok": false,
                "reason": "ready without arrival/readiness refused"}
        if state == "skewed" \
                and absf(float(p.get("offset", 0.0))) \
                    > float(data.get("tolerance", 0.0)):
            return {"ok": false,
                "reason": "skewed beyond tolerance presented as tolerated refused"}
        if state == "synchronised" \
                and float(p.get("offset", 0.0)) != 0.0:
            return {"ok": false,
                "reason": "skewed presented as synchronised refused"}
    if variant == "released" \
            and not _named(String(
                data.get("release_trigger", ""))):
        return {"ok": false,
            "reason": "released without rowed trigger refused"}
    if String(data.get("release_mode", "")) \
            == "staggered" \
            and (data.get("release_order", []) as Array) \
                .size() != (data.get("subjects", []) \
                    as Array).size():
        return {"ok": false,
            "reason": "staggered release without full named order refused"}
    var copy := data.duplicate(true)
    copy.erase("record_id")
    _records[rid] = copy
    return {"ok": true, "variant": variant}
