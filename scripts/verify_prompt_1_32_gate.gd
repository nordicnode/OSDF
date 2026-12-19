extends SceneTree

## Prompt 1.32 gate: core synchronisation forms.
## Self-test only, PARTIAL naming
## VERIFY-68-01-F15-1-32-synchronisation and 70.63.

const Owner := preload(
    "res://scripts/core_synchronisation_record.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        missing := "wait", mode := "all_at_once",
        join := "wait_next_rendezvous") -> Dictionary:
    var order: Array = ["alpha", "beta"] \
        if mode == "staggered" else []
    return owner.create_record(rid, surface,
        ["alpha", "beta"], "simulation_tick", "barrier",
        "tick boundary phase point",
        "participant settled its tick work",
        "hold at barrier until release",
        "no timeout; interrupted only by pause, never abandoned",
        "all participants ready", mode, order,
        1.0, "one tick tolerance, interim basis in words",
        "wait", "wait", missing, join,
        "recorded in synchronisation log, survives save/load",
        ["simulation"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 216, "census 216 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["coordinating_subjects",
                "synchronisation_kind",
                "rendezvous_phase_point",
                "readiness_condition", "wait_hold_rule",
                "release_trigger", "skew_tolerance_window",
                "late_early_missing_handling",
                "synchronisation_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.63",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed synchronised control on every surface.
    for i in Owner.SURFACES.size():
        var rid := "ctl%d" % i
        check(make(owner, rid,
            Owner.SURFACES[i])["ok"], "create " + rid)
        check(owner.variant_of(rid) \
            == "waiting_at_barrier", "waiting distinct")
        check(owner.arrive(rid, "alpha", 0.0, true)["ok"],
            "alpha arrives")
        check(owner.arrive(rid, "beta", 0.0, true)["ok"],
            "beta arrives")
        check(owner.variant_of(rid) == "synchronised",
            "synchronised control")
        var rel: Dictionary = owner.release(rid,
            "all participants ready")
        check(rel["ok"] and rel["variant"] == "released",
            "released on rowed trigger")

    # Hazards: rollover before settle, unrowed trigger,
    # ready without readiness condition.
    check(make(owner, "haz",
        "seasonal_and_calendar_rollover")["ok"], "hazard row")
    owner.arrive("haz", "alpha", 0.0, true)
    check(not owner.release("haz",
        "all participants ready")["ok"],
        "seasonal rollover before settle refused")
    check(not owner.arrive("haz", "beta", 0.0, false)["ok"],
        "ready without readiness condition refused")
    owner.arrive("haz", "beta", 0.0, true)
    check(not owner.release("haz", "whenever")["ok"],
        "release from unrowed trigger refused")

    # Staggered order required and honoured.
    var bad = owner.create_record("badorder",
        "pause_and_unpause", ["alpha", "beta"],
        "pause_state", "barrier", "unpause point",
        "system settled", "hold while paused",
        "no timeout", "player unpauses", "staggered",
        ["alpha"], 0.0, "zero tolerance interim",
        "wait", "wait", "wait", "refused",
        "recorded", ["player"], ["save"])
    check(not bad["ok"],
        "unpause in unrowed order refused")
    check(make(owner, "stag", "pause_and_unpause",
        "wait", "staggered")["ok"], "staggered row")
    owner.arrive("stag", "beta", 0.0, true)
    owner.arrive("stag", "alpha", 0.0, true)
    var srel: Dictionary = owner.release("stag",
        "all participants ready")
    check(srel["ok"] \
        and srel["release_order"] == ["alpha", "beta"],
        "staggered release in named order")

    # Skew inside/outside tolerance; early/late.
    check(make(owner, "skew",
        "world_fortress_tick_advance")["ok"], "skew row")
    owner.arrive("skew", "alpha", 0.5, true)
    check(owner.participant_state("skew", "alpha") \
        == "skewed", "skewed inside tolerance")
    check(owner.variant_of("skew") != "synchronised",
        "skewed never synchronised")
    owner.arrive("skew", "beta", 0.0, true)
    check(owner.skew("skew", "alpha", 3.0)["variant"] \
        == "desynchronised", "outside tolerance desyncs")
    check(make(owner, "earlylate",
        "speed_and_frame_stepping")["ok"], "early/late row")
    owner.arrive("earlylate", "alpha", -3.0, true)
    check(owner.participant_state("earlylate", "alpha") \
        == "early", "early distinct")
    owner.arrive("earlylate", "beta", 3.0, true)
    check(owner.participant_state("earlylate", "beta") \
        == "late", "late distinct")

    # Missing apart from late, each handling.
    for handling in ["wait", "proceed", "substitute",
            "desynchronise", "refuse"]:
        var rid = "miss_" + handling
        check(make(owner, rid,
            "seasonal_and_calendar_rollover",
            handling)["ok"], "missing row " + handling)
        owner.arrive(rid, "alpha", 0.0, true)
        check(owner.mark_missing(rid, "beta")["ok"],
            "mark missing")
        check(owner.participant_state(rid, "beta") \
            == "missing_participant", "missing not late")
        check(not owner.arrive(rid, "beta", 5.0, true)["ok"],
            "missing never reclassified late")
        var mrel: Dictionary = owner.release(rid,
            "all participants ready")
        match handling:
            "wait", "refuse":
                check(not mrel["ok"],
                    "missing " + handling + " holds")
            "desynchronise":
                check(mrel["ok"] and mrel["variant"] \
                    == "desynchronised",
                    "missing desynchronises as rowed")
            _:
                check(mrel["ok"] and mrel["variant"] \
                    == "released",
                    "missing " + handling + " releases")

    # Join during release, each rule.
    for join in ["join_current_cycle",
            "wait_next_rendezvous", "refused"]:
        var rid = "join_" + join
        check(make(owner, rid,
            "embark_and_abandon_transitions", "wait",
            "all_at_once", join)["ok"], "join row")
        owner.arrive(rid, "alpha", 0.0, true)
        owner.arrive(rid, "beta", 0.0, true)
        owner.release(rid, "all participants ready")
        var joined: Dictionary = owner.arrive(rid,
            "gamma", 0.0, true)
        check(joined["ok"] == (join != "refused"),
            "join rule " + join)

    # No-synchronisation explicit, distinct.
    var none = owner.create_record("none",
        "save_and_load", [], "none", "none", "", "",
        "", "", "", "none", [], 0.0, "", "", "", "",
        "", "", ["simulation"], ["save"])
    check(none["ok"] and owner.variant_of("none") \
        == "no_synchronisation", "no-sync explicit")
    check(not owner.release("none", "x")["ok"],
        "no-sync has no release")

    # Definition refusals.
    check(not owner.create_record("dup",
        "save_and_load", [], "none", "none", "", "",
        "", "", "", "none", [], 0.0, "", "", "", "",
        "", "", ["s"], ["save"])["ok"] == false,
        "none row creates")
    check(not make(owner, "ctl0",
        "save_and_load")["ok"], "duplicate id refused")

    # Persistence roundtrip + forged refusals.
    var data: Dictionary = owner.serialize("miss_wait")
    data["record_id"] = "restored"
    var owner2 = Owner.new()
    check(owner2.deserialize(data)["ok"], "roundtrip")
    check(owner2.participant_state("restored", "beta") \
        == "missing_participant",
        "missing preserved, not late")
    var forged: Dictionary = owner.serialize("skew")
    forged["record_id"] = "forged1"
    forged["participants"]["alpha"]["state"] = "synchronised"
    forged["participants"]["alpha"]["offset"] = 0.5
    check(not Owner.new().deserialize(forged)["ok"],
        "skewed as synchronised refused")
    var forged2: Dictionary = owner.serialize("miss_wait")
    forged2["record_id"] = "forged2"
    forged2["participants"]["beta"]["state"] = "late"
    check(not Owner.new().deserialize(forged2)["ok"],
        "missing relabelled late refused")
    var forged3: Dictionary = owner.serialize("none")
    forged3["record_id"] = "forged3"
    forged3["variant"] = "desynchronised"
    check(not Owner.new().deserialize(forged3)["ok"],
        "desync collapsed into no-sync refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.32 census=216 ",
            "impossible=18 verify=", Owner.VERIFY_ROW)
    else:
        print("FAIL prompt 1.32 fails=", fails)
    quit(1 if fails > 0 else 0)
