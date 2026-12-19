extends SceneTree

## Prompt 1.28 gate: core interruption forms.
## Self-test only, PARTIAL naming
## VERIFY-64-01-F15-1-28-interruption and 70.59.

const Owner := preload("res://scripts/core_interruption_record.gd")

var _fails := 0


func _check(cond: bool, label: String) -> void:
    if cond:
        print("PASS ", label)
    else:
        _fails += 1
        print("FAIL ", label)


func _make(o, rid: String, surface: String,
        point: String = "safe_boundary",
        resume_point: String = "continue") -> Dictionary:
    return o.create_record(rid, surface,
        "subject-" + rid, "core_session",
        ["danger", "cancellation", "menu"],
        ["order"], ["need"], 5, point,
        "progress, inputs consumed, position, designation, partial output and claimant saved",
        "uncommitted scratch discarded, inputs returned only on restart",
        "player_resume", resume_point,
        "continue costs recheck, restart costs saved progress, compensate costs partial work, abandon costs all progress",
        "nested interruptions stack LIFO, inner resumes first, outer abandonment abandons inner",
        "recorded in record, surviving save/load",
        10, ["observer"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    _check(rows.size() == 360,
        "census 360 rows (6 surfaces x 6 transitions x 10 variants)")
    var impossible := 0
    var tuple_ok := true
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["interruptible_subject",
                "interruption_source",
                "preemption_priority",
                "suspension_point",
                "state_saved_on_suspension",
                "resumption_trigger",
                "resumption_point",
                "interruption_cost",
                "nested_interruption_handling",
                "interruption_recording",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            if String(row.get(field, "")) == "":
                tuple_ok = false
    _check(impossible == 20,
        "20 impossible rows printed (2 combos x 10 variants)")
    _check(tuple_ok, "full 70.59 tuple on every row")
    _check(variants.size() == 10,
        "all ten variants distinct rows")

    var o = Owner.new()
    for surface in Owner.SURFACES:
        var res: Dictionary = _make(o, "r-" + surface, surface)
        _check(res.get("ok", false)
            and o.state_of("r-" + surface) == "running",
            "undisturbed running control " + surface)

    # Definition refusals.
    _check(not _make(o, "r-pause_and_unpause",
        "pause_and_unpause").get("ok", true),
        "duplicate record refused")
    _check(not o.create_record("bad1", "nowhere",
        "s", "core_session", ["danger"], [], [], 1,
        "immediately", "saved stated", "discarded stated",
        "player_resume", "continue", "cost stated",
        "nesting stated", "recording stated", 10,
        ["observer"], ["save"]).get("ok", true),
        "unrowed surface refused")
    _check(not o.create_record("bad2", "shutdown",
        "s", "core_session", ["aliens"], [], [], 1,
        "immediately", "saved stated", "discarded stated",
        "player_resume", "continue", "cost stated",
        "nesting stated", "recording stated", 10,
        ["observer"], ["save"]).get("ok", true),
        "unrowed source refused at definition")
    _check(not o.create_record("bad3", "shutdown",
        "s", "core_session", ["danger"], [], [], 1,
        "never", "saved stated", "discarded stated",
        "player_resume", "continue", "cost stated",
        "nesting stated", "recording stated", 10,
        ["observer"], ["save"]).get("ok", true),
        "uninterruptible with interrupting sources refused")

    # Priority: preempt vs queue vs ignore, unrowed source.
    var a := "r-world_generation"
    o.advance(a, 4, 2)
    _check(o.interrupt(a, "need", 99).get("outcome", "")
        == "ignored" and o.state_of(a) == "running",
        "ignored source never interrupts")
    _check(o.interrupt(a, "order", 99).get("outcome", "")
        == "queued" and o.state_of(a) == "running",
        "queued source queues")
    _check(o.interrupt(a, "danger", 5).get("outcome", "")
        == "queued" and o.state_of(a) == "running",
        "equal priority queues, never preempts")
    _check(not o.interrupt(a, "incapacity", 99).get("ok", true),
        "unrowed source interruption refused")
    _check(not o.interrupt(a, "danger", 9, false).get("ok", true),
        "safe-boundary suspension refused off boundary")
    var pre: Dictionary = o.interrupt(a, "danger", 9, true)
    _check(pre.get("outcome", "") == "preempted"
        and int(pre.get("saved_progress", -1)) == 4,
        "higher priority preempts with saved progress")
    _check(not o.complete(a).get("ok", true),
        "half-generated world never presented finished")
    _check(not o.advance(a, 1).get("ok", true),
        "preempted subject does not advance")

    # Nested LIFO, then resume continue from saved state.
    _check(o.nested_interrupt(a, "menu", 8).get("depth", 0) == 1,
        "nested interruption stacks")
    _check(o.nested_interrupt(a, "cancellation", 10).get("depth", 0) == 2,
        "second nested interruption stacks")
    var inner: Dictionary = o.resume(a, "player_resume")
    _check(inner.get("outcome", "") == "inner_resumed"
        and int(inner.get("depth", -1)) == 1
        and o.state_of(a) == "preempted",
        "inner suspension resumes first, outer held")
    o.resume(a, "player_resume")
    _check(not o.resume(a, "wrong_trigger").get("ok", true),
        "resumption on unrowed trigger refused")
    _check(not o.resume(a, "player_resume", false).get("ok", true),
        "unmet prerequisites refuse resumption")
    var gen := -1
    var data: Dictionary = o.serialize()
    gen = int(data["records"][a]["snapshot"]["generation"])
    _check(not o.resume(a, "player_resume", true,
        gen + 99).get("ok", true),
        "stale saved state refused on resumption")
    var resumed: Dictionary = o.resume(a, "player_resume",
        true, gen)
    _check(resumed.get("state", "") == "resumed"
        and int(resumed.get("progress", -1)) == 4,
        "continue resumes from saved progress")

    # Suspend/resume paused session after menu interruption.
    var b := "r-pause_and_unpause"
    o.advance(b, 3)
    _check(o.suspend(b, true).get("state", "") == "suspended",
        "suspend at safe boundary")
    _check(o.state_of(b) == "suspended",
        "suspended distinct from running")
    _check(o.resume(b, "player_resume").get("state", "")
        == "resumed", "paused session resumes")

    # Restart, compensate, abandon resumption points.
    _make(o, "restart1", "save_and_load",
        "immediately", "restart")
    o.advance("restart1", 6, 3)
    o.suspend("restart1")
    var rst: Dictionary = o.resume("restart1", "player_resume")
    _check(rst.get("state", "") == "restarted"
        and int(rst.get("progress", -1)) == 0,
        "restart discards saved progress, never continues")
    _make(o, "comp1", "mode_entry_and_exit",
        "immediately", "compensate")
    o.advance("comp1", 6)
    o.suspend("comp1")
    _check(o.resume("comp1", "player_resume").get("state", "")
        == "compensated", "compensate distinct from abandoned")
    _make(o, "aban1", "game_start_and_embark",
        "immediately", "abandon")
    o.advance("aban1", 6)
    o.suspend("aban1")
    _check(o.resume("aban1", "player_resume").get("state", "")
        == "abandoned", "abandon resumption point abandons")
    _check(not o.advance("aban1", 10).get("ok", true)
        and not o.complete("aban1").get("ok", true),
        "abandoned work never silently completes")

    # Outer abandonment while inner live.
    _make(o, "nest1", "world_generation", "immediately")
    o.advance("nest1", 2)
    o.suspend("nest1")
    o.nested_interrupt("nest1", "danger", 9)
    var ab: Dictionary = o.abandon("nest1")
    _check(ab.get("state", "") == "abandoned"
        and int(ab.get("nested_abandoned", 0)) == 1,
        "outer abandonment abandons live inner")

    # Uninterruptible and no-interruption distinct.
    var un: Dictionary = o.create_record("un1", "shutdown",
        "s", "core_session", [], ["order"], ["danger"], 5,
        "never", "no suspension, stated in words",
        "nothing discarded, stated in words",
        "no resumption, stated in words", "continue",
        "cost stated", "nesting stated",
        "recording stated", 10, ["observer"], ["save"])
    _check(un.get("state", "") == "uninterruptible"
        and not o.suspend("un1").get("ok", true),
        "uninterruptible distinct, cannot suspend")
    var noint: Dictionary = o.create_record("no1",
        "shutdown", "s", "core_session", [], [], [], 5,
        "immediately", "saved stated", "discarded stated",
        "player_resume", "continue", "cost stated",
        "nesting stated", "recording stated", 10,
        ["observer"], ["save"])
    _check(noint.get("state", "") == "no_interruption",
        "no-interruption distinct from running")

    # Load preempted by cancellation.
    var c := "r-save_and_load"
    o.advance(c, 5)
    _check(o.interrupt(c, "cancellation", 9).get("outcome", "")
        == "preempted", "load preempted by cancellation")

    # Roundtrip and forged-save refusal.
    var o2 = Owner.new()
    _check(o2.deserialize(o.serialize()).get("ok", false),
        "save/load roundtrip preserves records")
    _check(o2.state_of(a) == "resumed",
        "roundtrip state preserved")
    var forged: Dictionary = o.serialize()
    forged["records"][b]["state"] = "suspended"
    forged["records"][b]["snapshot"] = {}
    _check(not Owner.new().deserialize(forged).get("ok", true),
        "forged suspended without saved state refused")
    var forged2: Dictionary = o.serialize()
    forged2["records"]["aban1"]["completed"] = true
    _check(not Owner.new().deserialize(forged2).get("ok", true),
        "forged abandoned presented completed refused")
    var forged3: Dictionary = o.serialize()
    forged3["records"]["nest1"]["nested"] = [{"source": "danger"}]
    _check(not Owner.new().deserialize(forged3).get("ok", true),
        "forged abandoned with live nested refused")

    if _fails == 0:
        print("PASS PARTIAL verify_prompt_1_28_gate fails=0")
    else:
        print("FAIL verify_prompt_1_28_gate fails=", _fails)
    quit(1 if _fails > 0 else 0)
