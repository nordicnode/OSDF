extends SceneTree

## Prompt 1.33 gate: core contention forms.
## Self-test only, PARTIAL naming
## VERIFY-69-01-F15-1-33-contention and 70.64.

const Owner := preload(
    "res://scripts/core_contention_record.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        kind := "exclusive",
        rule := "highest_priority",
        loser := "queues",
        fairness := "starved_first") -> Dictionary:
    return owner.create_record(rid, surface,
        ["sim", "input", "render"], "simulation_step",
        "core loop claim", kind,
        {"sim": 5, "input": 3, "render": 4},
        rule, loser, fairness, 2,
        "two waits interim basis in words", 1,
        "detect_cycle_yield_lowest",
        "cycle detected, lowest priority claim yields",
        kind == "preemptive",
        "preemptor pays a frame of work" \
            if kind == "preemptive" else "",
        "preempted holder restored on release" \
            if kind == "preemptive" else "",
        "recorded in contention log, survives save/load",
        ["simulation"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 315, "census 315 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["contending_subjects",
                "contested_resource_or_claim",
                "contention_kind",
                "claim_strength_or_priority",
                "arbitration_rule",
                "winner_loser_outcome",
                "queueing_and_fairness_rule",
                "starvation_or_deadlock_handling",
                "contention_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.64",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Uncontested control on every surface, then a
    # rival claim arbitrated by the rowed rule.
    for i in Owner.SURFACES.size():
        var rid := "ctl%d" % i
        check(make(owner, rid,
            Owner.SURFACES[i])["ok"], "create " + rid)
        var first: Dictionary = owner.claim(rid, "input", 3)
        check(first["ok"] \
            and first["variant"] == "uncontested",
            "uncontested control")
        var rival: Dictionary = owner.claim(rid, "sim", 5)
        check(rival["ok"] and rival["variant"] == "won",
            "higher priority wins by rowed rule")
        check(owner.contender_state(rid, "input") \
            == "queued", "loser queues, not lost")

    # Hazards: unrowed rule, unrowed strength,
    # invented preemption.
    check(make(owner, "haz", "main_loop_tick")["ok"],
        "hazard row")
    owner.claim("haz", "sim", 5)
    check(not owner.arbitrate("haz",
        "earliest_arrival")["ok"],
        "winner by unrowed rule refused")
    check(not owner.claim("haz", "input", 99)["ok"],
        "contender without rowed strength refused")
    check(not owner.preempt("haz", "input", true)["ok"],
        "preemption invented contrary to rows refused")
    check(not owner.claim("haz", "ghost", 1)["ok"],
        "unrowed contender refused")

    # Arrival order alone only when rowed.
    check(make(owner, "arr", "input_polling",
        "exclusive", "earliest_arrival")["ok"],
        "arrival row")
    owner.claim("arr", "input", 3)
    var late: Dictionary = owner.claim("arr", "sim", 5)
    check(late["variant"] == "queued",
        "earliest arrival rowed: stronger latecomer queues")

    # Lost apart from queued.
    check(make(owner, "lost", "rendering_frame",
        "exclusive", "highest_priority",
        "abandons")["ok"], "lost row")
    owner.claim("lost", "sim", 5)
    var lost: Dictionary = owner.claim("lost", "input", 3)
    check(lost["variant"] == "lost" \
        and owner.contender_state("lost", "input") \
            == "lost", "lost distinct from queued")

    # Shared kind: both hold, contested distinct.
    check(make(owner, "shr", "world_simulation_step",
        "shared")["ok"], "shared row")
    owner.claim("shr", "sim", 5)
    var shared: Dictionary = owner.claim("shr", "render", 4)
    check(shared["variant"] == "contested" \
        and shared["contender_state"] == "won",
        "shared holders both won, contested")

    # Preemption where rowed, cost and restoration.
    check(make(owner, "pre", "pause_and_unpause",
        "preemptive")["ok"], "preemptive row")
    owner.claim("pre", "sim", 5)
    check(not owner.preempt("pre", "input", false)["ok"],
        "preemption without rowed cost refused")
    var pre: Dictionary = owner.preempt("pre", "input", true)
    check(pre["ok"] and pre["variant"] == "preempted" \
        and owner.contender_state("pre", "sim") \
            == "preempted", "preempted distinct")
    var rel: Dictionary = owner.release("pre", "input")
    check(rel["ok"] and rel["winner"] == "sim",
        "preempted holder restored on release")

    # Hazard 1: sim seizing every tick must not
    # starve input/render forever. Input queues,
    # ages past the bound into starved, and is
    # promoted ahead of a later claimant.
    check(make(owner, "starve", "main_loop_tick")["ok"],
        "starvation row")
    owner.claim("starve", "sim", 5)
    owner.claim("starve", "input", 3)
    check(owner.contender_state("starve", "input") \
        == "queued", "input queued below bound")
    owner.wait_tick("starve")
    owner.wait_tick("starve")
    check(owner.contender_state("starve", "input") \
        == "queued", "at bound still queued, not starved")
    var tick: Dictionary = owner.wait_tick("starve")
    check(tick["variant"] == "starved" \
        and owner.contender_state("starve", "input") \
            == "starved", "past bound starved, not queued")
    owner.claim("starve", "render", 4)
    var promoted: Dictionary = owner.release(
        "starve", "sim")
    check(promoted["ok"] \
        and promoted["winner"] == "input",
        "starved input promoted ahead of later render")

    # Ageing arbitration: aged queued contender
    # outranks holder under ageing_priority.
    check(make(owner, "age", "world_simulation_step",
        "queued", "ageing_priority", "queues",
        "ageing")["ok"], "ageing row")
    owner.claim("age", "render", 4)
    owner.claim("age", "input", 3)
    owner.wait_tick("age")
    owner.wait_tick("age")
    var arb: Dictionary = owner.arbitrate("age",
        "ageing_priority")
    check(arb["ok"] and arb["winner"] == "input",
        "ageing lets queued contender win arbitration")

    # Hazard 2: pause and save deadlock cycle is
    # detected and the lowest claim yields.
    check(make(owner, "dead", "save_and_load_entry")["ok"],
        "deadlock row")
    owner.claim("dead", "sim", 5)
    owner.claim("dead", "input", 3)
    var dl: Dictionary = owner.declare_deadlock(
        "dead", ["sim", "input"])
    check(dl["ok"] and dl["variant"] == "deadlocked" \
        and owner.contender_state("dead", "input") \
            == "deadlocked",
        "deadlocked distinct from starved")
    var resolved: Dictionary = owner.resolve_deadlock(
        "dead")
    check(resolved["ok"] \
        and resolved["yielding"] == "input" \
        and resolved["winner"] == "sim",
        "lowest priority claim yields, no deadlock stands")

    # No-contention explicit, distinct.
    var none = owner.create_record("none", "shutdown",
        [], "none", "none", "none", {}, "none",
        "queues", "fifo", 0, "", 0,
        "detect_cycle_yield_lowest", "no cycle possible",
        false, "", "", "", ["simulation"], ["save"])
    check(none["ok"] and owner.variant_of("none") \
        == "no_contention", "no-contention explicit")
    check(not owner.claim("none", "sim", 5)["ok"],
        "no-contention has no claimants")
    check(not make(owner, "ctl0", "shutdown")["ok"],
        "duplicate id refused")

    # Persistence roundtrip + forged refusals.
    var data: Dictionary = owner.serialize("starve")
    data["record_id"] = "restored"
    var owner2 = Owner.new()
    check(owner2.deserialize(data)["ok"], "roundtrip")
    check(owner2.contender_state("restored", "render") \
        == "queued", "queued preserved, not lost")
    var forged: Dictionary = owner.serialize("starve")
    forged["record_id"] = "forged1"
    forged["contenders"]["render"]["state"] = "lost"
    check(not Owner.new().deserialize(forged)["ok"],
        "queued as lost refused")
    var forged2: Dictionary = owner.serialize("starve")
    forged2["record_id"] = "forged2"
    forged2["variant"] = "deadlocked"
    forged2["contenders"]["render"]["state"] = "deadlocked"
    check(not Owner.new().deserialize(forged2)["ok"],
        "starved/queued as deadlocked refused")
    var forged3: Dictionary = owner.serialize("none")
    forged3["record_id"] = "forged3"
    forged3["variant"] = "uncontested"
    check(not Owner.new().deserialize(forged3)["ok"],
        "no-contention as uncontested refused")
    var forged4: Dictionary = owner.serialize("haz")
    forged4["record_id"] = "forged4"
    forged4["contenders"]["input"]["state"] = "preempted"
    check(not Owner.new().deserialize(forged4)["ok"],
        "invented preemption in save refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.33 census=315 ",
            "impossible=18 verify=", Owner.VERIFY_ROW)
    else:
        print("FAIL prompt 1.33 fails=", fails)
    quit(1 if fails > 0 else 0)
