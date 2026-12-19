extends RefCounted

## Prompt 1.24 sole owner: core dependency forms.
## Host Prompt 1.23 cited, restated none. Template
## Prompt 70.55 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.55 and VERIFY-60-01-F15-1-24-dependency.
## Registers 140.40/444.37 cited by label only.
## Precedence (round 35), selection (round 50),
## topology (round 51), authority (round 52),
## obligation (round 53), causality (round 42),
## capacity (round 56) and representation
## (round 59) cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no dependent subject,
## prerequisite, hard/soft/partial/alternative
## kind, satisfaction judge, blocking/unblocking,
## cascade, dependency cycle or waiver/
## substitution rule for core state; "cycle"
## occurs only as EROSION_CYCLE_COUNT in
## world_gen.txt, a worldgen parameter, not a
## dependency rule, and is not generalised here.
## No invented classic dependency behaviour and
## no v50/Steam behaviour is claimed. Every
## ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a
## subsystem starting before its core-default or
## invariant prerequisite was satisfied is
## refused and blocked (hard prerequisites gate
## start/continue/complete; initialisation
## prerequisites cannot be waived at all); a
## dependent blocked on a missing core default
## that is supplied but never unblocks is
## refused (satisfying the last missing
## prerequisite unblocks in the same call, and
## unblocking without its trigger is refused);
## changing or withdrawing a core default
## leaving live records and subsystems on the
## old ruling with no cascade is refused
## (withdrawal/destruction cascades transitively
## to rowed dependents, proceeding dependents
## break, satisfied dependents block, and no
## dependent beyond the rowed graph is touched);
## core defaults depending on a subsystem they
## initialise form a detected cycle, never a
## silent deadlock (cycle state and path are
## recorded, attempts refuse naming the cycle,
## breaking requires the rowed waiver
## authority); a core-ruling waiver or
## substitution by an actor the row does not
## grant is refused. Satisfied, unsatisfied,
## partially-satisfied, blocked, waived,
## substituted, cyclic, broken and
## no-dependency never collapse; waived and
## substituted are never presented as originally
## satisfied, partially-satisfied is never
## satisfied, cyclic and broken are never
## merely waiting; unknown/unmapped is never
## shown satisfied or safe.

const VERIFY_ROW := "VERIFY-60-01-F15-1-24-dependency"
const TEMPLATE_OWNER := "70.55"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_state_initialisation",
    "default_subject_medium_encoding",
    "canonical_fidelity_parse_defaults",
    "display_stored_version_defaults",
    "core_recording_defaults"]
const TRANSITIONS := ["start", "continue", "complete"]
const FORMS := ["dependent_subject",
    "prerequisite_requirement", "dependency_kind",
    "satisfaction_state", "blocking_waiting",
    "unblocking_trigger", "cascade_on_loss",
    "dependency_cycle", "waiver_substitution",
    "dependency_recording"]
const VARIANTS := ["satisfied", "unsatisfied",
    "partially_satisfied", "blocked", "waived",
    "substituted", "cyclic", "broken",
    "no_dependency"]
const KINDS := ["hard", "soft", "partial",
    "alternative"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "core_state_initialisation/waiver_substitution":
        "core state initialisation prerequisites (defaults, registries, invariants) cannot be waived or substituted interim: a subsystem starting before they hold is the named hazard, refused and blocked; waiver authority exists only on non-initialisation rows",
}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for form in FORMS:
                for variant in VARIANTS:
                    var key := "%s/%s" % [surface, form]
                    var impossible: bool = \
                        IMPOSSIBLE.has(key)
                    var dependent := "dependent subject stated in words (subsystem, record class, dependent written under a version, inheriting dependent) citing representation, interim"
                    var prerequisite := "prerequisite/requirement stated in words (core default, registry, invariant, canonical/fidelity/parse ruling, version agreement, provenance/persistence prerequisite), interim"
                    var kind := "dependency kind hard/soft/partial/alternative stated, interim"
                    var satisfaction := "satisfaction state judged by the named judge only, interim"
                    var blocking := "blocking/waiting stated: hard unsatisfied blocks start/continue/complete, soft proceeds with warning, partial proceeds only partially, interim"
                    var trigger := "unblocking trigger stated: satisfying the last missing prerequisite unblocks in the same call, never without it, interim"
                    var cascade := "cascade on prerequisite loss stated: withdrawal/destruction cascades transitively to rowed dependents only, proceeding dependents break, interim"
                    var cycle := "dependency cycle stated: formation detected with path recorded, breaking only by the rowed waiver authority, never silent deadlock, interim"
                    var waiver := "waiver/substitution of prerequisite stated with named waiver authority; ungranted actor refused; waived/substituted never originally satisfied, interim"
                    var recording := "dependency recording stated with named actors/judge/observers, interim"
                    if variant == "no_dependency":
                        dependent = "dependent subject stated; it depends on nothing for this transition"
                        prerequisite = "no prerequisite: no-dependency rows require nothing"
                        kind = "no kind: nothing is hard, soft, partial or alternative"
                        satisfaction = "no satisfaction ruling: nothing to satisfy, distinct from unsatisfied"
                        blocking = "no blocking: nothing waits"
                        trigger = "no unblocking trigger: nothing is blocked"
                        cascade = "no cascade: no prerequisite can be lost"
                        cycle = "no cycle: no edge exists"
                        waiver = "no waiver/substitution: nothing to waive"
                        recording = "no dependency record: only the no-dependency row itself is printed"
                    elif variant == "satisfied":
                        satisfaction = "satisfied: every hard prerequisite, or one alternative, judged satisfied by the named judge"
                        blocking = "not blocked: dependent may start/continue/complete"
                    elif variant == "unsatisfied":
                        satisfaction = "unsatisfied: no prerequisite judged satisfied yet, distinct from no-dependency"
                    elif variant == "partially_satisfied":
                        satisfaction = "partially-satisfied: some but not all prerequisites judged satisfied, distinct from blocked and never satisfied"
                    elif variant == "blocked":
                        satisfaction = "blocked: attempt on unsatisfied hard/alternative prerequisite refused, missing prerequisites named"
                        blocking = "blocked/waiting on the named missing prerequisites until the unblocking trigger fires"
                    elif variant == "waived":
                        waiver = "waived: prerequisite waived by the named waiver authority with reason recorded, never presented as originally satisfied"
                        satisfaction = "waived, not satisfied: satisfaction state remains waived"
                    elif variant == "substituted":
                        waiver = "substituted: named substitute stands in by the waiver authority, never presented as the original prerequisite"
                        satisfaction = "substituted, not satisfied: satisfaction state remains substituted"
                    elif variant == "cyclic":
                        cycle = "cyclic: dependency cycle detected with path recorded; attempts refuse naming the cycle, never merely waiting"
                        blocking = "cyclic deadlock detected, not waiting: breaking requires the waiver authority"
                    elif variant == "broken":
                        cascade = "broken: prerequisite withdrawn/destroyed after the dependent proceeded; cascade recorded, distinct from cyclic and from waiting"
                        satisfaction = "broken: formerly satisfied prerequisite lost mid-course"
                    rows.append({
                        "surface": surface,
                        "transition": transition,
                        "dependency_form": form,
                        "variant": variant,
                        "impossible": impossible,
                        "impossible_proof": String(
                            IMPOSSIBLE.get(key,
                            "possible: rowed in full below, no field inherited from another row")),
                        "dependent_subject": dependent,
                        "prerequisite_requirement":
                            prerequisite,
                        "dependency_kind": kind,
                        "satisfaction_state": satisfaction,
                        "blocking_waiting": blocking,
                        "unblocking_trigger": trigger,
                        "cascade_on_loss": cascade,
                        "dependency_cycle": cycle,
                        "waiver_substitution": waiver,
                        "dependency_recording": recording,
                        "crossing_persistence":
                            "save/load/transform/transfer preserve the tuple where rowed or print the recomputation/invalidation point landing unknown/unmapped, never silently satisfied; satisfaction re-judged on load",
                        "distinction":
                            "%s is distinct from every other variant; satisfied distinct from waived/substituted, partially-satisfied distinct from blocked, cyclic distinct from broken, no-dependency distinct from unsatisfied" % variant,
                        "verify_row": VERIFY_ROW,
                        "template_owner": TEMPLATE_OWNER,
                        "label": LABEL,
                    })
    return rows


var _records := {}
var _unknown := {}
var _events: Array = []
var _seq := 0


func register_unknown(subject_id: String) -> Dictionary:
    if subject_id == "":
        return {"ok": false, "reason": "empty subject"}
    _unknown[subject_id] = true
    return {"ok": true, "state": "unknown_unmapped"}


func _event(kind: String, record_id: String,
        actor: String, detail: String) -> void:
    _seq += 1
    _events.append({"seq": _seq, "kind": kind,
        "record": record_id, "actor": actor,
        "detail": detail})


func events() -> Array:
    return _events.duplicate(true)


static func _has_letter(text: String) -> bool:
    for i in text.length():
        var c := text.substr(i, 1)
        if (c >= "a" and c <= "z") \
                or (c >= "A" and c <= "Z"):
            return true
    return false


func _check_common(record_id: String, surface: String,
        transition: String, recording: String,
        observers: Array,
        persistence_points: Array) -> Dictionary:
    if record_id == "" or _records.has(record_id):
        return {"ok": false,
            "reason": "empty or duplicate dependency record refused"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason":
            "unrowed surface refused: no surface silently inherits a dependency rule no core row granted"}
    if not TRANSITIONS.has(transition):
        return {"ok": false, "reason":
            "transition must be start/continue/complete"}
    if recording == "" or not _has_letter(recording):
        return {"ok": false, "reason":
            "dependency recording in words required"}
    if observers.is_empty():
        return {"ok": false,
            "reason": "named observers required"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false, "reason":
                "unrowed persistence point refused: "
                + String(point)}
    return {"ok": true}


func _store(rec: Dictionary, actor: String,
        detail: String) -> Dictionary:
    _records[String(rec["record_id"])] = rec
    _event(String(rec["state"]),
        String(rec["record_id"]), actor, detail)
    return state_of(String(rec["record_id"]))


func _edges_from(subject: String) -> Array:
    var out: Array = []
    for rid in _records:
        var rec: Dictionary = _records[rid]
        if String(rec["dependent"]) == subject \
                and String(rec["state"]) \
                not in ["no_dependency", "waived",
                "substituted"]:
            for p in rec["prerequisites"]:
                if not out.has(String(p)):
                    out.append(String(p))
    return out


func _find_cycle(dependent: String,
        prerequisites: Array) -> Array:
    # DFS from each prerequisite; a path back to the
    # dependent is a cycle. Returns node path or [].
    for start in prerequisites:
        var stack: Array = [[String(start),
            [dependent, String(start)]]]
        var seen := {}
        while not stack.is_empty():
            var item: Array = stack.pop_back()
            var node := String(item[0])
            var path: Array = item[1]
            if node == dependent:
                return path
            if seen.has(node):
                continue
            seen[node] = true
            for nxt in _edges_from(node):
                var p2 := path.duplicate()
                p2.append(String(nxt))
                stack.append([String(nxt), p2])
    return []


func create_dependency(record_id: String,
        surface: String, transition: String,
        dependent: String, prerequisites: Array,
        kind: String, judge: String,
        waiver_authority: String, actor: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    var common := _check_common(record_id, surface,
        transition, recording, observers,
        persistence_points)
    if not common["ok"]:
        return common
    if dependent == "" or _unknown.has(dependent):
        return {"ok": false, "reason":
            "named known dependent subject required; unknown/unmapped never shown satisfied"}
    if prerequisites.is_empty():
        return {"ok": false, "reason":
            "prerequisite/requirement required; no-dependency is created only as a no-dependency row"}
    for p in prerequisites:
        if String(p) == "" or _unknown.has(String(p)):
            return {"ok": false, "reason":
                "named known prerequisite required: "
                + String(p)}
        if String(p) == dependent:
            return {"ok": false, "reason":
                "dependent depending on itself refused at definition; cycles form only through rowed dependents"}
    if not KINDS.has(kind):
        return {"ok": false, "reason":
            "dependency kind must be hard/soft/partial/alternative"}
    if kind in ["partial", "alternative"] \
            and prerequisites.size() < 2:
        return {"ok": false, "reason":
            "partial/alternative kinds require at least two prerequisites"}
    if judge == "" or _unknown.has(judge):
        return {"ok": false, "reason":
            "named known satisfaction judge required"}
    if waiver_authority == "" \
            or _unknown.has(waiver_authority):
        return {"ok": false, "reason":
            "named known waiver authority required"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason":
            "named known actor required"}
    var cycle_path := _find_cycle(dependent,
        prerequisites)
    var rec := {
        "record_id": record_id, "surface": surface,
        "transition": transition,
        "dependent": dependent,
        "prerequisites": prerequisites.duplicate(),
        "satisfied_prerequisites": [],
        "kind": kind,
        "state": "cyclic" if not cycle_path.is_empty()
            else "unsatisfied",
        "judge": judge,
        "waiver_authority": waiver_authority,
        "waiver_actor": "", "waiver_reason": "",
        "substitute": "", "proceeding": false,
        "blocked_on": [], "cascade_from": "",
        "cycle_path": cycle_path,
        "actor": actor, "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points":
            persistence_points.duplicate(),
        "history": [{"event": "created",
            "actor": actor, "surface": surface,
            "transition": transition, "kind": kind}],
        "unknown_unmapped": false,
        "invalidation_point": "",
    }
    var out := _store(rec, actor,
        kind + " dependency on " + surface)
    if not cycle_path.is_empty():
        # Every record whose dependent lies on the
        # cycle is cyclic, never silently waiting.
        for rid in _records:
            var other: Dictionary = _records[rid]
            if cycle_path.has(String(other["dependent"])) \
                    and String(other["state"]) \
                    not in ["waived", "substituted",
                    "no_dependency"]:
                other["state"] = "cyclic"
                other["cycle_path"] = cycle_path.duplicate()
                other["history"].append(
                    {"event": "cycle_detected",
                    "actor": actor,
                    "cycle_path": cycle_path.duplicate()})
        out = state_of(record_id)
    return out


func create_no_dependency(record_id: String,
        surface: String, transition: String,
        dependent: String, actor: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    var common := _check_common(record_id, surface,
        transition, recording, observers,
        persistence_points)
    if not common["ok"]:
        return common
    if dependent == "" or _unknown.has(dependent):
        return {"ok": false, "reason":
            "named known dependent subject required"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason":
            "named known actor required"}
    var rec := {
        "record_id": record_id, "surface": surface,
        "transition": transition,
        "dependent": dependent,
        "prerequisites": [],
        "satisfied_prerequisites": [],
        "kind": "", "state": "no_dependency",
        "judge": "", "waiver_authority": "",
        "waiver_actor": "", "waiver_reason": "",
        "substitute": "", "proceeding": false,
        "blocked_on": [], "cascade_from": "",
        "cycle_path": [],
        "actor": actor, "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points":
            persistence_points.duplicate(),
        "history": [{"event": "no_dependency",
            "actor": actor, "surface": surface,
            "transition": transition}],
        "unknown_unmapped": false,
        "invalidation_point": "",
    }
    return _store(rec, actor,
        "no-dependency row on " + surface)


func state_of(record_id: String) -> Dictionary:
    if not _records.has(record_id):
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "no row: unmapped dependency is never satisfied and never safe"}
    var out: Dictionary = \
        _records[record_id].duplicate(true)
    out["ok"] = true
    if bool(out["unknown_unmapped"]):
        out["state"] = "unknown_unmapped"
    return out


func _live(record_id: String) -> Dictionary:
    if not _records.has(record_id):
        return {}
    var rec: Dictionary = _records[record_id]
    if bool(rec["unknown_unmapped"]):
        return {}
    return rec


func _missing(rec: Dictionary) -> Array:
    var out: Array = []
    for p in rec["prerequisites"]:
        if not rec["satisfied_prerequisites"].has(p):
            out.append(String(p))
    return out


func _is_satisfied(rec: Dictionary) -> bool:
    var sat: Array = rec["satisfied_prerequisites"]
    if String(rec["kind"]) == "alternative":
        return sat.size() >= 1
    return _missing(rec).is_empty() \
        and not rec["prerequisites"].is_empty()


func _recompute(rec: Dictionary) -> void:
    if String(rec["state"]) in ["waived",
            "substituted", "cyclic", "broken",
            "no_dependency"]:
        return
    if _is_satisfied(rec):
        rec["state"] = "satisfied"
        rec["blocked_on"] = []
    elif rec["satisfied_prerequisites"].size() > 0:
        if String(rec["state"]) != "blocked":
            rec["state"] = "partially_satisfied"
    else:
        if String(rec["state"]) != "blocked":
            rec["state"] = "unsatisfied"


func satisfy(record_id: String, prerequisite: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "unknown/unmapped dependency never satisfies"}
    if actor != String(rec["judge"]):
        return {"ok": false, "reason":
            "satisfaction judged by the named judge only; ungranted actor refused"}
    if String(rec["state"]) in ["waived",
            "substituted", "cyclic", "broken",
            "no_dependency"]:
        return {"ok": false,
            "state": String(rec["state"]),
            "reason": "waived/substituted/cyclic/broken/no-dependency rows are not satisfied by supplying a prerequisite"}
    if not rec["prerequisites"].has(prerequisite):
        return {"ok": false, "reason":
            "prerequisite not rowed on this dependency: "
            + prerequisite}
    var was_blocked := String(rec["state"]) == "blocked"
    if not rec["satisfied_prerequisites"].has(
            prerequisite):
        rec["satisfied_prerequisites"].append(
            prerequisite)
    _recompute(rec)
    rec["history"].append({"event": "satisfied",
        "actor": actor, "prerequisite": prerequisite,
        "state": String(rec["state"])})
    _event("satisfied", record_id, actor, prerequisite)
    var out := state_of(record_id)
    if was_blocked \
            and String(rec["state"]) == "satisfied":
        # Blocked dependent supplied its prerequisite
        # unblocks in the same call (hazard repaired).
        rec["history"].append({"event": "unblocked",
            "actor": actor,
            "trigger": prerequisite})
        _event("unblocked", record_id, actor,
            prerequisite)
        out = state_of(record_id)
        out["unblocked"] = true
    return out


func attempt(record_id: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "unknown/unmapped dependency never proceeds as satisfied"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false,
            "reason": "named known actor required"}
    var state := String(rec["state"])
    if state in ["satisfied", "waived",
            "substituted", "no_dependency"]:
        rec["proceeding"] = true
        rec["history"].append({"event": "proceeded",
            "actor": actor, "state": state})
        _event("proceeded", record_id, actor, state)
        var out := state_of(record_id)
        out["proceeded"] = true
        return out
    if state == "cyclic":
        return {"ok": false, "state": state,
            "cycle_path": rec["cycle_path"].duplicate(),
            "reason": "dependency cycle detected; deadlock is named, never silent waiting"}
    if state == "broken":
        return {"ok": false, "state": state,
            "reason": "broken dependency does not proceed; prerequisite loss cascaded"}
    if String(rec["kind"]) == "soft":
        rec["proceeding"] = true
        rec["history"].append(
            {"event": "proceeded_soft", "actor": actor,
            "missing": _missing(rec)})
        _event("proceeded_soft", record_id, actor,
            "soft prerequisite unsatisfied")
        var out2 := state_of(record_id)
        out2["proceeded"] = true
        out2["soft_warning"] = true
        return out2
    if String(rec["kind"]) == "partial" \
            and rec["satisfied_prerequisites"].size() > 0:
        rec["state"] = "partially_satisfied"
        rec["blocked_on"] = _missing(rec)
        rec["proceeding"] = true
        rec["history"].append(
            {"event": "proceeded_partial",
            "actor": actor, "missing": _missing(rec)})
        _event("proceeded_partial", record_id, actor,
            "partial prerequisites satisfied")
        var out3 := state_of(record_id)
        out3["proceeded"] = true
        out3["partial"] = true
        return out3
    # Hard/alternative/partial-with-none unsatisfied:
    # blocked, missing prerequisites named. A
    # subsystem never starts before its hard
    # prerequisite is satisfied (hazard repaired).
    rec["state"] = "blocked"
    rec["blocked_on"] = _missing(rec)
    rec["history"].append({"event": "blocked",
        "actor": actor, "blocked_on": _missing(rec)})
    _event("blocked", record_id, actor,
        ",".join(_missing(rec)))
    return {"ok": false, "state": "blocked",
        "blocked_on": _missing(rec),
        "reason": "hard prerequisite unsatisfied; dependent blocked, never proceeding"}


func _cascade_from(lost_subject: String,
        actor: String, exclude_id: String) -> Array:
    # Transitive cascade to rowed dependents only:
    # proceeding dependents break, satisfied
    # dependents lose that satisfaction and block.
    var cascaded: Array = []
    var queue: Array = [lost_subject]
    var seen := {lost_subject: true}
    while not queue.is_empty():
        var lost := String(queue.pop_front())
        for rid in _records:
            if rid == exclude_id:
                continue
            var rec: Dictionary = _records[rid]
            if bool(rec["unknown_unmapped"]):
                continue
            if not rec["prerequisites"].has(lost):
                continue
            if String(rec["state"]) in ["waived",
                    "substituted", "no_dependency",
                    "cyclic", "broken"]:
                continue
            var was_proceeding := \
                bool(rec["proceeding"])
            var was_satisfied := \
                String(rec["state"]) == "satisfied"
            rec["satisfied_prerequisites"].erase(lost)
            if was_proceeding:
                rec["state"] = "broken"
                rec["proceeding"] = false
            elif was_satisfied:
                rec["state"] = "blocked"
                rec["blocked_on"] = _missing(rec)
            else:
                _recompute(rec)
            rec["cascade_from"] = lost
            rec["history"].append(
                {"event": "cascade", "actor": actor,
                "lost": lost,
                "state": String(rec["state"])})
            _event("cascade", rid, actor, lost)
            if not cascaded.has(rid):
                cascaded.append(rid)
            var dep := String(rec["dependent"])
            if not seen.has(dep):
                seen[dep] = true
                queue.append(dep)
    return cascaded


func withdraw(record_id: String,
        prerequisite: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false,
            "reason": "named known actor required"}
    if not rec["prerequisites"].has(prerequisite):
        return {"ok": false, "reason":
            "prerequisite not rowed on this dependency: "
            + prerequisite}
    if String(rec["state"]) in ["waived",
            "substituted", "no_dependency"]:
        return {"ok": false,
            "state": String(rec["state"]),
            "reason": "waived/substituted/no-dependency rows have no live prerequisite to withdraw"}
    rec["satisfied_prerequisites"].erase(prerequisite)
    if bool(rec["proceeding"]):
        rec["state"] = "broken"
        rec["proceeding"] = false
        rec["cascade_from"] = prerequisite
    elif String(rec["state"]) == "cyclic":
        pass
    else:
        rec["state"] = "unsatisfied"
        _recompute(rec)
    rec["history"].append({"event": "withdrawn",
        "actor": actor, "prerequisite": prerequisite,
        "state": String(rec["state"])})
    _event("withdrawn", record_id, actor, prerequisite)
    var cascaded := _cascade_from(
        String(rec["dependent"]), actor, record_id)
    var out := state_of(record_id)
    out["cascaded"] = cascaded
    return out


func destroy_prerequisite(subject: String,
        actor: String) -> Dictionary:
    if subject == "" or _unknown.has(subject):
        return {"ok": false,
            "reason": "named known subject required"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false,
            "reason": "named known actor required"}
    var cascaded: Array = []
    for rid in _records.keys():
        var rec: Dictionary = _records[rid]
        if bool(rec["unknown_unmapped"]):
            continue
        if not rec["prerequisites"].has(subject):
            continue
        if String(rec["state"]) in ["waived",
                "substituted", "no_dependency",
                "cyclic", "broken"]:
            continue
        var was_proceeding := bool(rec["proceeding"])
        var was_satisfied := \
            String(rec["state"]) == "satisfied"
        rec["satisfied_prerequisites"].erase(subject)
        if was_proceeding:
            rec["state"] = "broken"
            rec["proceeding"] = false
        elif was_satisfied:
            rec["state"] = "blocked"
            rec["blocked_on"] = _missing(rec)
        else:
            _recompute(rec)
        rec["cascade_from"] = subject
        rec["history"].append(
            {"event": "prerequisite_destroyed",
            "actor": actor, "lost": subject,
            "state": String(rec["state"])})
        _event("cascade", rid, actor, subject)
        cascaded.append(rid)
    var deeper := _cascade_from(subject, actor, "")
    for rid in deeper:
        if not cascaded.has(rid):
            cascaded.append(rid)
    return {"ok": true, "destroyed": subject,
        "cascaded": cascaded}


func waive(record_id: String, actor: String,
        reason: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    if String(rec["surface"]) \
            == "core_state_initialisation":
        return {"ok": false,
            "state": String(rec["state"]),
            "reason": "core state initialisation prerequisite cannot be waived; subsystem must not start before it holds"}
    if actor != String(rec["waiver_authority"]):
        return {"ok": false, "reason":
            "waiver by an actor the row does not grant refused"}
    if reason == "" or not _has_letter(reason):
        return {"ok": false, "reason":
            "waiver reason in words required"}
    if String(rec["state"]) in ["satisfied",
            "waived", "substituted", "broken",
            "no_dependency"]:
        return {"ok": false,
            "state": String(rec["state"]),
            "reason": "satisfied/waived/substituted/broken/no-dependency rows are not waived"}
    rec["state"] = "waived"
    rec["waiver_actor"] = actor
    rec["waiver_reason"] = reason
    rec["blocked_on"] = []
    rec["history"].append({"event": "waived",
        "actor": actor, "reason": reason})
    _event("waived", record_id, actor, reason)
    return state_of(record_id)


func substitute(record_id: String, actor: String,
        substitute_name: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    if String(rec["surface"]) \
            == "core_state_initialisation":
        return {"ok": false,
            "state": String(rec["state"]),
            "reason": "core state initialisation prerequisite cannot be substituted"}
    if actor != String(rec["waiver_authority"]):
        return {"ok": false, "reason":
            "substitution by an actor the row does not grant refused"}
    if substitute_name == "" \
            or _unknown.has(substitute_name) \
            or substitute_name \
            == String(rec["dependent"]):
        return {"ok": false, "reason":
            "named known substitute, distinct from the dependent, required"}
    if String(rec["state"]) in ["satisfied",
            "waived", "substituted", "broken",
            "no_dependency"]:
        return {"ok": false,
            "state": String(rec["state"]),
            "reason": "satisfied/waived/substituted/broken/no-dependency rows are not substituted"}
    rec["state"] = "substituted"
    rec["waiver_actor"] = actor
    rec["substitute"] = substitute_name
    rec["blocked_on"] = []
    rec["history"].append({"event": "substituted",
        "actor": actor, "substitute": substitute_name})
    _event("substituted", record_id, actor,
        substitute_name)
    return state_of(record_id)


func break_cycle(record_id: String,
        prerequisite: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    if String(rec["state"]) != "cyclic":
        return {"ok": false,
            "state": String(rec["state"]),
            "reason": "only a cyclic dependency breaks a cycle"}
    if actor != String(rec["waiver_authority"]):
        return {"ok": false, "reason":
            "cycle breaking by an actor the row does not grant refused"}
    if not rec["prerequisites"].has(prerequisite):
        return {"ok": false, "reason":
            "prerequisite not rowed on this dependency: "
            + prerequisite}
    rec["prerequisites"].erase(prerequisite)
    rec["satisfied_prerequisites"].erase(prerequisite)
    rec["cycle_path"] = []
    rec["history"].append({"event": "cycle_broken",
        "actor": actor, "removed": prerequisite})
    _event("cycle_broken", record_id, actor,
        prerequisite)
    if rec["prerequisites"].is_empty():
        rec["state"] = "no_dependency"
        rec["kind"] = ""
    else:
        rec["state"] = "unsatisfied"
        _recompute(rec)
    # Other records on the former cycle re-judge:
    # still cyclic only if a cycle remains.
    for rid in _records:
        if rid == record_id:
            continue
        var other: Dictionary = _records[rid]
        if String(other["state"]) != "cyclic":
            continue
        var remaining := _find_cycle(
            String(other["dependent"]),
            other["prerequisites"])
        if remaining.is_empty():
            other["cycle_path"] = []
            other["state"] = "unsatisfied"
            _recompute(other)
            other["history"].append(
                {"event": "cycle_broken",
                "actor": actor, "via": record_id})
    return state_of(record_id)


func cross(record_id: String, point: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false,
            "reason": "named known actor required"}
    if not PERSISTENCE_POINTS.has(point):
        return {"ok": false,
            "reason": "unrowed crossing point refused"}
    if rec["persistence_points"].has(point):
        rec["history"].append({"event": "crossed",
            "actor": actor, "point": point,
            "state": String(rec["state"])})
        _event("crossed", record_id, actor, point)
        return state_of(record_id)
    rec["unknown_unmapped"] = true
    rec["invalidation_point"] = point
    rec["history"].append({"event": "invalidated",
        "actor": actor, "point": point})
    _event("invalidated", record_id, actor, point)
    var out := state_of(record_id)
    out["ok"] = true
    out["invalidated_at"] = point
    return out


func serialize() -> Dictionary:
    return {"format": "core_dependency_record",
        "version": 1,
        "records": _records.duplicate(true),
        "unknown": _unknown.duplicate(true),
        "events": _events.duplicate(true),
        "record_count": _records.size()}


func deserialize(data: Dictionary) -> Dictionary:
    if String(data.get("format", "")) \
            != "core_dependency_record":
        return {"ok": false,
            "reason": "wrong format refused"}
    if not data.has("records") \
            or not data.has("record_count"):
        return {"ok": false,
            "reason": "truncated dependency set refused"}
    var records: Dictionary = data["records"]
    if records.size() != int(data["record_count"]):
        return {"ok": false,
            "reason": "truncated dependency set refused"}
    var unknown: Dictionary = data.get("unknown", {})
    for rid in records:
        var rec: Dictionary = records[rid]
        var state := String(rec.get("state", ""))
        if not VARIANTS.has(state):
            return {"ok": false,
                "reason": "unrowed variant in save refused"}
        if not SURFACES.has(
                String(rec.get("surface", ""))):
            return {"ok": false,
                "reason": "unrowed surface in save refused"}
        if not TRANSITIONS.has(
                String(rec.get("transition", ""))):
            return {"ok": false,
                "reason": "unrowed transition in save refused"}
        var dependent := String(rec.get("dependent", ""))
        if dependent == "" or unknown.has(dependent):
            return {"ok": false, "reason":
                "unknown/unmapped dependent bound in save refused"}
        var prereqs: Array = rec.get("prerequisites", [])
        var sat: Array = \
            rec.get("satisfied_prerequisites", [])
        if state == "no_dependency":
            if not prereqs.is_empty() \
                    or String(rec.get("kind", "")) != "":
                return {"ok": false, "reason":
                    "no-dependency carrying prerequisite/kind in save refused"}
            continue
        if prereqs.is_empty():
            return {"ok": false, "reason":
                "dependency without prerequisite in save refused"}
        if not KINDS.has(String(rec.get("kind", ""))):
            return {"ok": false,
                "reason": "unrowed kind in save refused"}
        for p in prereqs:
            if String(p) == "" or unknown.has(String(p)):
                return {"ok": false, "reason":
                    "unknown/unmapped prerequisite bound in save refused"}
        for p in sat:
            if not prereqs.has(p):
                return {"ok": false, "reason":
                    "satisfied prerequisite not rowed in save refused"}
        # Satisfaction re-judged on load: stored state
        # must agree with the satisfied set.
        var kind := String(rec.get("kind", ""))
        var all_sat := sat.size() == prereqs.size()
        var any_sat := sat.size() > 0
        var judged := any_sat \
            if kind == "alternative" else all_sat
        if state == "satisfied" and not judged:
            return {"ok": false, "reason":
                "satisfied without judged prerequisites in save refused"}
        if state == "partially_satisfied" \
                and (not any_sat or all_sat):
            return {"ok": false, "reason":
                "partially-satisfied with none/all satisfied in save refused"}
        if state == "unsatisfied" and any_sat:
            return {"ok": false, "reason":
                "unsatisfied carrying satisfied prerequisites in save refused"}
        if state == "blocked" and judged:
            return {"ok": false, "reason":
                "blocked with prerequisites satisfied in save refused; unblocking trigger already fired"}
        if state == "waived":
            if String(rec.get("surface", "")) \
                    == "core_state_initialisation":
                return {"ok": false, "reason":
                    "waived initialisation prerequisite in save refused"}
            if String(rec.get("waiver_actor", "")) == "" \
                    or String(rec.get("waiver_actor", "")) \
                    != String(rec.get(
                    "waiver_authority", "")) \
                    or String(rec.get(
                    "waiver_reason", "")) == "":
                return {"ok": false, "reason":
                    "waived without granted waiver actor/reason in save refused"}
        if state == "substituted":
            if String(rec.get("surface", "")) \
                    == "core_state_initialisation":
                return {"ok": false, "reason":
                    "substituted initialisation prerequisite in save refused"}
            if String(rec.get("substitute", "")) == "" \
                    or String(rec.get("waiver_actor", "")) \
                    != String(rec.get(
                    "waiver_authority", "")):
                return {"ok": false, "reason":
                    "substituted without substitute/granted actor in save refused"}
        if state == "cyclic" \
                and rec.get("cycle_path", []).is_empty():
            return {"ok": false, "reason":
                "cyclic without recorded cycle path in save refused"}
        if state == "broken" \
                and String(rec.get("cascade_from", "")) \
                == "":
            return {"ok": false, "reason":
                "broken without cascade loss in save refused"}
        if state in ["satisfied", "blocked",
                "partially_satisfied", "unsatisfied"] \
                and String(rec.get("judge", "")) == "":
            return {"ok": false, "reason":
                "dependency without satisfaction judge in save refused"}
    _records = records.duplicate(true)
    _unknown = unknown.duplicate(true)
    _events = data.get("events", []).duplicate(true)
    _seq = _events.size()
    return {"ok": true, "record_count": _records.size()}
