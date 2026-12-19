extends RefCounted

## Prompt 1.28 sole owner: core interruption forms.
## Host Prompt 1.27 cited, restated none. Template
## Prompt 70.59 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.59 and VERIFY-64-01-F15-1-28-interruption.
## Registers 140.44/444.41 cited by label only.
## Failure (47) and authority (52) for source,
## precedence (35) and selection (50) for priority,
## lifecycle (41) and persistence for suspension
## point and saved state, dependency (60) and
## reversibility (57) for resumption, cost (55) and
## capacity (56) for cost, aggregation (46) for
## nesting, provenance (48) for recording and
## granularity (63) for host level cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names pause and suspend binds
## (D_PAUSE, SUSPENDBUILDING, BUILDJOB_SUSPEND),
## interrupted/suspended announcements
## (ADV_SLEEP_INTERRUPTED,
## COMBAT_EVENT_ATTACK_INTERRUPTED,
## CONSTRUCTION_SUSPENDED, LINKAGE_SUSPENDED),
## PAUSE_ON_LOAD and AUTOSAVE_PAUSE, but no general
## interruption source/priority, suspension point,
## saved-state, resumption, nesting or recording
## rule; those names are not generalised. No
## invented classic interruption behaviour and no
## v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a
## half-generated world is never presented finished;
## a suspended load never resumes from stale state;
## an abandoned session never silently completes
## pending work; work is never interrupted by an
## unrowed source or at an unrowed priority; nested
## interruption never corrupts the outer suspension.
## Running, interrupted, preempted, suspended,
## resumed, restarted, abandoned, compensated,
## uninterruptible and no-interruption never
## collapse; suspended never running, uninterruptible
## never interruptible, abandoned never completed,
## no-interruption never interrupted. Unknown is
## never shown safe or finished.

const VERIFY_ROW := "VERIFY-64-01-F15-1-28-interruption"
const TEMPLATE_OWNER := "70.59"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["game_start_and_embark",
    "pause_and_unpause", "save_and_load",
    "mode_entry_and_exit", "world_generation",
    "shutdown"]
const TRANSITIONS := ["interrupt", "preempt",
    "suspend", "resume", "restart", "abandon"]
const VARIANTS := ["running", "interrupted",
    "preempted", "suspended", "resumed",
    "restarted", "abandoned", "compensated",
    "uninterruptible", "no_interruption"]
const SUBJECTS := ["core_session",
    "world_generation_run", "save_operation",
    "load_operation", "mode_transition"]
const SOURCES := ["danger", "need", "order",
    "cancellation", "incapacity", "destruction",
    "save_load", "menu", "player_pause"]
const SUSPENSION_POINTS := ["immediately",
    "safe_boundary", "never"]
const RESUMPTION_POINTS := ["continue", "restart",
    "compensate", "abandon"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "shutdown/resume":
        "a completed shutdown has ended the session interim: there is no suspended subject to resume, a later start is a new session, never a resumption",
    "shutdown/suspend":
        "shutdown runs to completion or is cancelled interim: a half-shutdown held suspended with saved state is not rowed, cancellation returns to running instead",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "interruptible subject stated (core session, world-generation run, save or load operation or mode transition), interim"
                var source := "interruption source stated per source (danger, need, order, cancellation, incapacity, destruction, save/load, menu or player pause): which may interrupt, which must queue, which are ignored, interim"
                var priority := "preemption priority stated: the comparison deciding preempt against queue against ignore, interim"
                var point := "suspension point stated: immediately, at a safe boundary, or never, interim"
                var saved := "state saved on suspension stated (progress, inputs consumed, position, designation, partial output, claimant) and what is discarded, dropped or returned, interim"
                var trigger := "resumption trigger stated: who or what may resume and prerequisites rechecked, interim"
                var resume_point := "resumption point stated: restart, continue, compensate or abandon, interim"
                var cost := "interruption cost stated per path (continue, restart, compensate, abandon), interim"
                var nesting := "nested interruption handling stated: how a second interruption stacks, which suspension resumes first, outer abandonment while inner live, interim"
                var recording := "interruption recording stated: each interrupt/preempt/suspend/resume/restart/abandon/compensate event recorded or nowhere, where, surviving save/load and subject destruction, interim"
                if variant == "running":
                    source = "running undisturbed; rowed sources and priorities still printed"
                elif variant == "interrupted":
                    point = "interrupted at the rowed suspension point; distinct from preempted and suspended"
                elif variant == "preempted":
                    priority = "preempted by a rowed higher-priority source; lower or equal priority queues, ignored sources never preempt"
                elif variant == "suspended":
                    saved = "suspended with saved state held verbatim; never presented running"
                elif variant == "resumed":
                    trigger = "resumed only on the rowed trigger with prerequisites rechecked; stale saved state refused"
                elif variant == "restarted":
                    resume_point = "restarted from the beginning on resumption; saved progress discarded or returned as rowed, never silently continued"
                elif variant == "abandoned":
                    resume_point = "abandoned outright; pending work never silently completes; never presented completed"
                elif variant == "compensated":
                    resume_point = "compensated for partial work on resumption; distinct from abandoned and completed"
                    cost = "compensation cost stated and recorded"
                elif variant == "uninterruptible":
                    point = "never: uninterruptible at any rowed priority; distinct from running and interruptible"
                    source = "no source may interrupt; rowed sources queue or are ignored as printed"
                elif variant == "no_interruption":
                    source = "no interrupting source exists for this row, stated in words; distinct from running undisturbed and from interrupted"
                    point = "no suspension point, stated in words"
                    trigger = "no resumption path, stated in words"
                    recording = "no interruption record: only the no-interruption row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "interruptible_subject": subject,
                    "interruption_source": source,
                    "preemption_priority": priority,
                    "suspension_point": point,
                    "state_saved_on_suspension": saved,
                    "resumption_trigger": trigger,
                    "resumption_point": resume_point,
                    "interruption_cost": cost,
                    "nested_interruption_handling": nesting,
                    "interruption_recording": recording,
                    "crossing_persistence": "save/load/transform/transfer preserve the tuple or print the recomputation point, re-judged on load, interim",
                    "distinction": "running/interrupted, interrupted/preempted, preempted/suspended, suspended/resumed, resumed/restarted, restarted/abandoned, abandoned/compensated, uninterruptible/running and no-interruption/running distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none"


func create_record(rid: String, surface: String,
        subject: String, subject_kind: String,
        interrupt_sources: Array, queue_sources: Array,
        ignore_sources: Array, priority: int,
        suspension_point: String, saved_state: String,
        discarded_state: String,
        resumption_trigger: String,
        resumption_point: String, cost: String,
        nesting_rule: String, recording: String,
        target: int, observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not _named(subject):
        return {"ok": false, "reason": "unnamed subject"}
    if not SUBJECTS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    for group in [interrupt_sources, queue_sources,
            ignore_sources]:
        for s in group:
            if not SOURCES.has(String(s)):
                return {"ok": false,
                    "reason": "unrowed interruption source"}
    for s in interrupt_sources:
        if queue_sources.has(s) or ignore_sources.has(s):
            return {"ok": false,
                "reason": "source rowed both interrupting and queued/ignored"}
    if priority < 0:
        return {"ok": false,
            "reason": "unrowed negative priority"}
    if not SUSPENSION_POINTS.has(suspension_point):
        return {"ok": false,
            "reason": "unrowed suspension point"}
    if suspension_point == "never" \
            and not interrupt_sources.is_empty():
        return {"ok": false,
            "reason": "uninterruptible subject with interrupting sources refused"}
    if not _named(saved_state) \
            or not _named(discarded_state) \
            or not _named(resumption_trigger) \
            or not _named(cost) \
            or not _named(nesting_rule) \
            or not _named(recording):
        return {"ok": false,
            "reason": "saved/discarded state, trigger, cost, nesting and recording in words"}
    if not RESUMPTION_POINTS.has(resumption_point):
        return {"ok": false,
            "reason": "unrowed resumption point"}
    if target < 1:
        return {"ok": false,
            "reason": "target below one refused"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var state := "running"
    if suspension_point == "never":
        state = "uninterruptible"
    elif interrupt_sources.is_empty() \
            and queue_sources.is_empty() \
            and ignore_sources.is_empty():
        state = "no_interruption"
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "subject_kind": subject_kind,
        "interrupt_sources": interrupt_sources.duplicate(),
        "queue_sources": queue_sources.duplicate(),
        "ignore_sources": ignore_sources.duplicate(),
        "priority": priority,
        "suspension_point": suspension_point,
        "saved_state": saved_state,
        "discarded_state": discarded_state,
        "resumption_trigger": resumption_trigger,
        "resumption_point": resumption_point,
        "cost": cost, "nesting_rule": nesting_rule,
        "recording": recording, "target": target,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "state": state, "progress": 0,
        "inputs_consumed": 0, "partial_output": "",
        "claimant": "", "queued": [], "nested": [],
        "snapshot": {}, "generation": 0,
        "completed": false, "compensated": false,
        "nested_abandoned": 0, "events": [],
    }
    return {"ok": true, "state": state}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func advance(rid: String, amount: int,
        inputs: int = 0) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["state"]) == "abandoned":
        return {"ok": false,
            "reason": "abandoned work never silently completes"}
    if not ["running", "uninterruptible",
            "no_interruption", "resumed",
            "restarted"].has(String(r["state"])):
        return {"ok": false,
            "reason": "not running: %s" % r["state"]}
    if amount < 0 or inputs < 0:
        return {"ok": false, "reason": "negative advance"}
    r["progress"] = int(r["progress"]) + amount
    r["inputs_consumed"] = int(r["inputs_consumed"]) + inputs
    r["generation"] = int(r["generation"]) + 1
    r["events"].append("advance")
    return {"ok": true, "progress": r["progress"]}


func complete(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["state"]) == "abandoned":
        return {"ok": false,
            "reason": "abandoned never presented completed"}
    if ["interrupted", "preempted",
            "suspended"].has(String(r["state"])):
        return {"ok": false,
            "reason": "half-finished subject never presented finished"}
    if int(r["progress"]) < int(r["target"]):
        return {"ok": false,
            "reason": "progress below target: not finished"}
    r["completed"] = true
    r["events"].append("complete")
    return {"ok": true, "completed": true}


func _snapshot(r: Dictionary) -> void:
    r["snapshot"] = {
        "progress": r["progress"],
        "inputs_consumed": r["inputs_consumed"],
        "partial_output": r["partial_output"],
        "claimant": r["claimant"],
        "generation": r["generation"],
    }


func interrupt(rid: String, source: String,
        source_priority: int,
        at_boundary: bool = true) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if r["ignore_sources"].has(source):
        r["events"].append("ignored:" + source)
        return {"ok": true, "outcome": "ignored",
            "state": r["state"]}
    if r["queue_sources"].has(source):
        r["queued"].append(source)
        r["events"].append("queued:" + source)
        return {"ok": true, "outcome": "queued",
            "state": r["state"]}
    if not r["interrupt_sources"].has(source):
        return {"ok": false,
            "reason": "interruption by unrowed source refused"}
    if String(r["suspension_point"]) == "never":
        return {"ok": false,
            "reason": "uninterruptible subject refused"}
    if source_priority <= int(r["priority"]):
        r["queued"].append(source)
        r["events"].append("queued_priority:" + source)
        return {"ok": true, "outcome": "queued",
            "state": r["state"]}
    if String(r["suspension_point"]) == "safe_boundary" \
            and not at_boundary:
        return {"ok": false,
            "reason": "suspension only at a safe boundary"}
    _snapshot(r)
    r["state"] = "preempted"
    r["events"].append("preempt:" + source)
    return {"ok": true, "outcome": "preempted",
        "state": "preempted",
        "saved_progress": r["snapshot"]["progress"]}


func suspend(rid: String,
        at_boundary: bool = true) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["suspension_point"]) == "never":
        return {"ok": false,
            "reason": "uninterruptible subject cannot suspend"}
    if String(r["suspension_point"]) == "safe_boundary" \
            and not at_boundary:
        return {"ok": false,
            "reason": "suspension only at a safe boundary"}
    if not ["running", "resumed", "restarted",
            "interrupted", "preempted",
            "no_interruption"].has(String(r["state"])):
        return {"ok": false,
            "reason": "cannot suspend from %s" % r["state"]}
    _snapshot(r)
    r["state"] = "suspended"
    r["events"].append("suspend")
    return {"ok": true, "state": "suspended",
        "saved_progress": r["snapshot"]["progress"],
        "generation": r["generation"]}


func nested_interrupt(rid: String, source: String,
        source_priority: int) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not ["suspended", "preempted",
            "interrupted"].has(String(r["state"])):
        return {"ok": false,
            "reason": "nested interruption needs a suspended subject"}
    if not r["interrupt_sources"].has(source):
        return {"ok": false,
            "reason": "nested interruption by unrowed source refused"}
    if source_priority <= int(r["priority"]):
        r["queued"].append(source)
        return {"ok": true, "outcome": "queued",
            "depth": (r["nested"] as Array).size()}
    r["nested"].append({
        "source": source,
        "priority": source_priority,
        "saved_progress": r["snapshot"].get("progress", r["progress"]),
        "generation": r["generation"],
    })
    r["events"].append("nested:" + source)
    return {"ok": true, "outcome": "nested",
        "depth": (r["nested"] as Array).size()}


func resume(rid: String, trigger: String,
        prerequisites_ok: bool = true,
        snapshot_generation: int = -1) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not (r["nested"] as Array).is_empty():
        var inner: Dictionary = r["nested"].pop_back()
        r["events"].append("resume_inner:" + String(inner["source"]))
        return {"ok": true, "outcome": "inner_resumed",
            "state": r["state"],
            "depth": (r["nested"] as Array).size()}
    if not ["suspended", "preempted",
            "interrupted"].has(String(r["state"])):
        return {"ok": false,
            "reason": "nothing suspended to resume: %s" % r["state"]}
    if trigger != String(r["resumption_trigger"]):
        return {"ok": false,
            "reason": "resumption on unrowed trigger refused"}
    if not prerequisites_ok:
        return {"ok": false,
            "reason": "prerequisites rechecked and unmet"}
    if snapshot_generation >= 0 and snapshot_generation \
            != int(r["snapshot"].get("generation", -1)):
        return {"ok": false,
            "reason": "stale saved state refused on resumption"}
    match String(r["resumption_point"]):
        "continue":
            r["progress"] = int(r["snapshot"].get(
                "progress", r["progress"]))
            r["inputs_consumed"] = int(r["snapshot"].get(
                "inputs_consumed", r["inputs_consumed"]))
            r["state"] = "resumed"
        "restart":
            r["progress"] = 0
            r["inputs_consumed"] = 0
            r["partial_output"] = ""
            r["state"] = "restarted"
        "compensate":
            r["compensated"] = true
            r["state"] = "compensated"
        "abandon":
            r["state"] = "abandoned"
    r["snapshot"] = {}
    r["events"].append("resume:" + String(r["state"]))
    return {"ok": true, "state": r["state"],
        "progress": r["progress"]}


func abandon(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if bool(r["completed"]):
        return {"ok": false,
            "reason": "completed subject cannot be abandoned"}
    r["nested_abandoned"] = int(r["nested_abandoned"]) \
        + (r["nested"] as Array).size()
    r["nested"] = []
    r["queued"] = []
    r["snapshot"] = {}
    r["state"] = "abandoned"
    r["events"].append("abandon")
    return {"ok": true, "state": "abandoned",
        "nested_abandoned": r["nested_abandoned"]}


func state_of(rid: String) -> String:
    var r := _rec(rid)
    return String(r.get("state", "unknown"))


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true)}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var r: Dictionary = incoming[rid]
        if not SURFACES.has(String(r.get("surface", ""))):
            return {"ok": false,
                "reason": "forged unrowed surface refused"}
        if not VARIANTS.has(String(r.get("state", ""))) \
                and String(r.get("state", "")) != "resumed":
            return {"ok": false,
                "reason": "forged unrowed state refused"}
        if ["suspended", "preempted",
                "interrupted"].has(String(r.get("state", ""))) \
                and (r.get("snapshot", {}) as Dictionary).is_empty():
            return {"ok": false,
                "reason": "forged suspended subject without saved state refused"}
        if String(r.get("state", "")) == "abandoned" \
                and bool(r.get("completed", false)):
            return {"ok": false,
                "reason": "forged abandoned presented completed refused"}
        if String(r.get("suspension_point", "")) == "never" \
                and not (r.get("interrupt_sources", []) as Array).is_empty():
            return {"ok": false,
                "reason": "forged uninterruptible with interrupting sources refused"}
        if String(r.get("state", "")) == "abandoned" \
                and not (r.get("nested", []) as Array).is_empty():
            return {"ok": false,
                "reason": "forged abandoned with live nested suspension refused"}
        for s in r.get("interrupt_sources", []):
            if not SOURCES.has(String(s)):
                return {"ok": false,
                    "reason": "forged unrowed source refused"}
    _records = incoming.duplicate(true)
    return {"ok": true, "count": _records.size()}
