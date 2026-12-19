extends SceneTree

## Prompt 1.29 gate: core feedback forms.
## Self-test only, PARTIAL naming
## VERIFY-65-01-F15-1-29-feedback and 70.60.

const Owner := preload("res://scripts/core_feedback_record.gd")

var _fails := 0


func _check(cond: bool, label: String) -> void:
    if cond:
        print("PASS ", label)
    else:
        _fails += 1
        print("FAIL ", label)


func _make(o, rid: String, surface: String,
        kind: String = "negative",
        gain: float = 0.5, delay: int = 0,
        cap: float = 1000.0,
        initial: float = 120.0,
        deadband: float = 1.0) -> Dictionary:
    return o.create_record(rid, surface,
        "subject-" + rid, "simulation_clock",
        "tick_duration",
        "clock sensor every tick, staleness one tick stated",
        true, 100.0, deadband,
        "rowed controller, player may override pause/speed",
        "pacing response actuator", kind, gain,
        "gain rowed as fraction of deviation per tick, basis stated",
        delay,
        "delay rowed in ticks between sense and respond, basis stated",
        cap,
        "announced disturbance source stated" \
            if kind == "feedforward" else "",
        "recorded in record, surviving save/load",
        initial, ["observer"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    _check(rows.size() == 264,
        "census 264 rows (6 surfaces x 4 transitions x 11 variants)")
    var impossible := 0
    var tuple_ok := true
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["regulated_subject",
                "sensed_variable", "sensor_source",
                "setpoint_target",
                "comparator_threshold",
                "controller_decision_rule",
                "response_actuator",
                "gain_response_strength", "delay_lag",
                "stability_oscillation_overshoot",
                "saturation", "feedback_recording",
                "presentation", "crossing_persistence",
                "distinction", "verify_row",
                "template_owner", "label"]:
            if String(row.get(field, "")) == "":
                tuple_ok = false
    _check(impossible == 22,
        "22 impossible rows printed (2 combos x 11 variants)")
    _check(tuple_ok, "full 70.60 tuple on every row")
    _check(variants.size() == 11,
        "all eleven variants distinct rows")

    var o = Owner.new()
    # Undisturbed stable control on every surface.
    for surface in Owner.SURFACES:
        var res: Dictionary = _make(o, "s-" + surface,
            surface, "negative", 0.5, 0, 1000.0, 100.0)
        var stepped: Dictionary = o.step("s-" + surface)
        _check(res.get("ok", false)
            and stepped.get("state", "") == "stable"
            and o.value_of("s-" + surface) == 100.0,
            "undisturbed stable control " + surface)

    # Definition refusals.
    _check(not _make(o, "s-input_polling",
        "input_polling").get("ok", true),
        "duplicate record refused")
    _check(not o.create_record("bad1", "nowhere",
        "s", "tick", "elapsed_ticks", "sensor stated",
        true, 100.0, 1.0, "controller stated",
        "response stated", "negative", 0.5,
        "basis stated", 0, "basis stated", 10.0, "",
        "recording stated", 100.0, ["observer"],
        ["save"]).get("ok", true),
        "unrowed surface refused")
    _check(not o.create_record("bad2", "input_polling",
        "s", "tick", "moon_phase", "sensor stated",
        true, 100.0, 1.0, "controller stated",
        "response stated", "negative", 0.5,
        "basis stated", 0, "basis stated", 10.0, "",
        "recording stated", 100.0, ["observer"],
        ["save"]).get("ok", true),
        "unsensed variable refused")
    _check(not o.create_record("bad3", "input_polling",
        "s", "tick", "pending_input", "sensor stated",
        false, 0.0, 1.0, "controller stated",
        "response stated", "negative", 0.5,
        "basis stated", 0, "basis stated", 10.0, "",
        "recording stated", 100.0, ["observer"],
        ["save"]).get("ok", true),
        "unrowed setpoint refused")
    _check(not o.create_record("bad4", "input_polling",
        "s", "tick", "pending_input", "sensor stated",
        true, 100.0, 1.0, "controller stated",
        "response stated", "negative", 0.5,
        "invented gain", 0, "basis stated", 10.0, "",
        "recording stated", 100.0, ["observer"],
        ["save"]).get("ok", true),
        "invented gain refused")
    _check(not o.create_record("bad5", "input_polling",
        "s", "tick", "pending_input", "sensor stated",
        true, 100.0, 1.0, "controller stated",
        "response stated", "negative", 0.5,
        "basis stated", -1, "basis stated", 10.0, "",
        "recording stated", 100.0, ["observer"],
        ["save"]).get("ok", true),
        "negative delay refused")
    _check(not o.create_record("bad6", "input_polling",
        "s", "tick", "pending_input", "sensor stated",
        true, 100.0, 1.0, "controller stated",
        "response stated", "feedforward", 0.5,
        "basis stated", 0, "basis stated", 10.0, "",
        "recording stated", 100.0, ["observer"],
        ["save"]).get("ok", true),
        "feedforward without disturbance source refused")

    # Negative feedback converges above and below setpoint.
    _make(o, "neg1", "sim_speed_frame_pacing")
    for i in 12:
        o.step("neg1")
    _check(o.state_of("neg1") == "stable"
        and absf(o.value_of("neg1") - 100.0) <= 1.0,
        "negative feedback settles from above setpoint")
    _make(o, "neg2", "sim_speed_frame_pacing",
        "negative", 0.5, 0, 1000.0, 80.0)
    for i in 12:
        o.step("neg2")
    _check(o.state_of("neg2") == "stable"
        and absf(o.value_of("neg2") - 100.0) <= 1.0,
        "negative feedback settles from below setpoint")

    # Hazard 1: delay lag never double-corrects into
    # oscillation (gain 1, delay 1 settles exactly).
    _make(o, "delay1", "sim_speed_frame_pacing",
        "negative", 1.0, 1, 1000.0, 120.0, 0.0)
    for i in 6:
        o.step("delay1")
    _check(o.value_of("delay1") == 100.0
        and o.state_of("delay1") == "stable",
        "hazard 1: in-flight response accounted, no pacing oscillation")

    # Overshoot then oscillation are distinct from stable.
    _make(o, "over1", "world_fortress_advance",
        "negative", 1.5, 0, 1000.0, 120.0, 0.0)
    var over: Dictionary = o.step("over1")
    _check(over.get("state", "") == "overshooting"
        and o.value_of("over1") == 90.0,
        "overshoot crosses setpoint, distinct from stable")
    o.step("over1")
    o.step("over1")
    _check(o.state_of("over1") == "oscillating",
        "repeated sign change is oscillating, never stable")

    # Saturation clamps, excess discarded, not responsive.
    _make(o, "sat1", "sim_speed_frame_pacing",
        "negative", 1.0, 0, 5.0, 120.0, 0.0)
    var sat: Dictionary = o.step("sat1")
    _check(sat.get("saturated", false)
        and sat.get("state", "") == "saturated"
        and o.value_of("sat1") == 115.0,
        "saturated response clamped at cap, excess discarded")

    # Positive feedback amplifies, never negative/stable.
    _make(o, "pos1", "world_fortress_advance",
        "positive", 0.5, 0, 1000.0, 110.0, 0.0)
    o.step("pos1")
    var pos2: Dictionary = o.step("pos1")
    _check(pos2.get("state", "") == "positive_feedback"
        and o.value_of("pos1") > 115.0,
        "positive feedback amplifies deviation")

    # Feedforward acts on disturbance before deviation.
    _make(o, "ff1", "input_polling", "feedforward",
        0.5, 0, 1000.0, 100.0, 0.0)
    var ff: Dictionary = o.step("ff1", 20.0)
    _check(ff.get("response", 0.0) == -10.0
        and o.value_of("ff1") == 90.0,
        "feedforward responds to disturbance at zero deviation")

    # Unregulated and no-feedback distinct, no response.
    var un: Dictionary = o.create_record("un1",
        "input_polling", "s", "tick", "pending_input",
        "sensor exists, stated in words", true, 100.0,
        1.0, "no controller, stated in words",
        "no response, stated in words", "unregulated",
        0.0, "", 0, "", 0.0, "",
        "recording stated", 130.0, ["observer"],
        ["save"])
    var un_step: Dictionary = o.step("un1")
    _check(un.get("state", "") == "unregulated"
        and un_step.get("outcome", "") == "unregulated"
        and o.value_of("un1") == 130.0,
        "unregulated deviation persists, never presented regulated")
    var nof: Dictionary = o.create_record("nof1",
        "core_error_halt", "s", "tick", "pause_state",
        "no sensor, stated in words", false, 0.0, 0.0,
        "no controller, stated in words",
        "no response, stated in words", "no_feedback",
        0.0, "", 0, "", 0.0, "",
        "no feedback record, stated in words", 130.0,
        ["observer"], ["save"])
    _check(nof.get("state", "") == "no_feedback"
        and o.step("nof1").get("outcome", "")
            == "no_feedback",
        "no-feedback distinct from unregulated")
    _check(not o.create_record("bad7", "input_polling",
        "s", "tick", "pending_input", "sensor stated",
        true, 100.0, 1.0, "controller stated",
        "response stated", "unregulated", 0.5,
        "basis stated", 0, "basis stated", 0.0, "",
        "recording stated", 100.0, ["observer"],
        ["save"]).get("ok", true),
        "invented gain on unregulated surface refused")
    _check(not o.set_gain("neg1", 9.0).get("ok", true)
        and not o.set_delay("neg1", 9).get("ok", true),
        "gain/delay mutation contrary to rows refused")

    # Deadband: small deviation draws no response.
    _make(o, "dead1", "main_loop_tick_pause",
        "negative", 1.0, 0, 1000.0, 100.5, 1.0)
    var dead: Dictionary = o.step("dead1")
    _check(dead.get("response", -1.0) == 0.0
        and dead.get("state", "") == "stable",
        "deadband deviation draws no response")

    # Hazard 2: boundary event exactly once per arming,
    # never twice on overshoot back, never skipped by jump.
    _make(o, "bound1", "autosave_rollover",
        "negative", 1.0, 0, 1000.0, 90.0, 0.0)
    o.arm_boundary("bound1", 100.0)
    o.perturb("bound1", 30.0)
    _check(o.boundary_events("bound1") == 1,
        "jump over season boundary still fires event once")
    o.perturb("bound1", -40.0)
    o.perturb("bound1", 40.0)
    _check(o.boundary_events("bound1") == 1,
        "overshoot back across boundary never fires twice")
    o.arm_boundary("bound1", 100.0)
    o.perturb("bound1", -40.0)
    o.perturb("bound1", 40.0)
    _check(o.boundary_events("bound1") == 2,
        "rearmed boundary fires on next season crossing")

    # Hazard 3: paused never regulating, halted distinct.
    _make(o, "pause1", "main_loop_tick_pause")
    o.set_paused("pause1", true)
    var paused_step: Dictionary = o.step("pause1")
    _check(paused_step.get("outcome", "") == "paused"
        and o.value_of("pause1") == 120.0
        and o.presentation("pause1").contains("not regulating"),
        "paused core presented not regulating, no response")
    o.set_paused("pause1", false)
    o.step("pause1")
    _check(o.value_of("pause1") == 110.0,
        "unpaused loop senses and responds again")
    _make(o, "halt1", "core_error_halt")
    o.halt("halt1")
    _check(o.presentation("halt1").contains("halted")
        and not o.step("halt1").get("ok", true)
        and not o.perturb("halt1", 1.0).get("ok", true),
        "halted core distinguishable from merely slow")

    # Roundtrip and forged-save refusal.
    var o2 = Owner.new()
    _check(o2.deserialize(o.serialize()).get("ok", false),
        "save/load roundtrip preserves records")
    _check(o2.state_of("neg1") == "stable"
        and o2.boundary_events("bound1") == 2,
        "roundtrip state and boundary count preserved")
    var forged: Dictionary = o.serialize()
    forged["records"]["pos1"]["state"] = "stable"
    _check(not Owner.new().deserialize(forged).get("ok", true),
        "forged positive presented stable refused")
    var forged2: Dictionary = o.serialize()
    forged2["records"]["sat1"]["state"] = "stable"
    _check(not Owner.new().deserialize(forged2).get("ok", true),
        "forged saturated presented stable refused")
    var forged3: Dictionary = o.serialize()
    forged3["records"]["un1"]["gain"] = 0.5
    _check(not Owner.new().deserialize(forged3).get("ok", true),
        "forged unregulated carrying gain refused")
    var forged4: Dictionary = o.serialize()
    forged4["records"]["over1"]["state"] = "stable"
    _check(not Owner.new().deserialize(forged4).get("ok", true),
        "forged oscillating collapsed into stable refused")
    var forged5: Dictionary = o.serialize()
    forged5["records"]["halt1"]["state"] = "stable"
    _check(not Owner.new().deserialize(forged5).get("ok", true),
        "forged halted presented regulating refused")

    if _fails == 0:
        print("PASS PARTIAL verify_prompt_1_29_gate fails=0")
    else:
        print("FAIL verify_prompt_1_29_gate fails=", _fails)
    quit(1 if _fails > 0 else 0)
