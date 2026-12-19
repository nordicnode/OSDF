extends SceneTree

## Prompt 1.30 gate: core propagation forms.
## Self-test only, PARTIAL naming
## VERIFY-66-01-F15-1-30-propagation and 70.61.

const Owner := preload("res://scripts/core_propagation_record.gd")

var _fails := 0


func _check(cond: bool, label: String) -> void:
    if cond:
        print("PASS ", label)
    else:
        _fails += 1
        print("FAIL ", label)


func _make(o, rid: String, surface: String,
        form: String = "propagating",
        attenuation: float = 1.0,
        amplification: float = 1.0,
        initial: float = 100.0,
        direction_kind: String = "directed",
        current_mode: String = "fortress",
        contained_modes: Array = []) -> Dictionary:
    return o.create_record(rid, surface,
        "subject-" + rid, "tick_effect",
        "rowed tick update source", "tick_update",
        "shared core state carrier", "shared_core_state",
        "adjacency", direction_kind,
        "east along the rowed direction" \
            if direction_kind == "directed" \
            else "all rowed directions",
        10.0, 2.0,
        "speed rowed in reach per tick, basis stated",
        attenuation,
        "attenuation rowed per tick, basis stated",
        "rowed barrier stated, absence stated where none",
        amplification,
        "amplification rowed per tick, basis stated" \
            if amplification > 1.0 else "",
        1000.0, 10.0, 1.0,
        "rowed end condition reached",
        "origin path reach barrier extinction recorded in record, surviving save/load",
        initial, form, current_mode, contained_modes,
        ["observer"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    _check(rows.size() == 240,
        "census 240 rows (6 surfaces x 4 transitions x 10 variants)")
    var impossible := 0
    var tuple_ok := true
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["propagating_subject",
                "source_origin", "medium_carrier",
                "spread_rule", "direction_reach",
                "speed_rate", "attenuation_decay",
                "barrier_blocking", "amplification",
                "extinction_end_condition",
                "propagation_recording", "presentation",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            if String(row.get(field, "")) == "":
                tuple_ok = false
    _check(impossible == 20,
        "20 impossible rows printed (2 combos x 10 variants)")
    _check(tuple_ok, "full 70.61 tuple on every row")
    _check(variants.size() == 10,
        "all ten variants distinct rows")

    var o = Owner.new()
    # Undisturbed propagating control on every surface.
    for surface in Owner.SURFACES:
        var res: Dictionary = _make(o, "s-" + surface, surface)
        var stepped: Dictionary = o.step("s-" + surface)
        _check(res.get("ok", false)
            and stepped.get("state", "") == "propagating"
            and o.reach_of("s-" + surface) == 2.0,
            "undisturbed propagating control " + surface)

    # Definition refusals.
    _check(not _make(o, "s-tick_advancement",
        "tick_advancement").get("ok", true),
        "duplicate record refused")
    _check(not o.create_record("bad1", "nowhere",
        "s", "tick_effect", "src", "tick_update",
        "med", "tick_loop", "adjacency", "directed",
        "east", 10.0, 2.0, "basis stated", 1.0,
        "basis stated", "barrier stated", 1.0, "",
        1000.0, 10.0, 1.0, "end stated",
        "recording stated", 100.0, "propagating",
        "fortress", [], ["observer"],
        ["save"]).get("ok", true),
        "unrowed surface refused")
    _check(not o.create_record("bad2", "tick_advancement",
        "s", "tick_effect", "src", "moon",
        "med", "tick_loop", "adjacency", "directed",
        "east", 10.0, 2.0, "basis stated", 1.0,
        "basis stated", "barrier stated", 1.0, "",
        1000.0, 10.0, 1.0, "end stated",
        "recording stated", 100.0, "propagating",
        "fortress", [], ["observer"],
        ["save"]).get("ok", true),
        "unrowed source refused")
    _check(not o.create_record("bad3", "tick_advancement",
        "s", "tick_effect", "src", "tick_update",
        "med", "aether", "adjacency", "directed",
        "east", 10.0, 2.0, "basis stated", 1.0,
        "basis stated", "barrier stated", 1.0, "",
        1000.0, 10.0, 1.0, "end stated",
        "recording stated", 100.0, "propagating",
        "fortress", [], ["observer"],
        ["save"]).get("ok", true),
        "unrowed medium refused")
    _check(not o.create_record("bad4", "tick_advancement",
        "s", "tick_effect", "src", "tick_update",
        "med", "tick_loop", "adjacency", "directed",
        "east", 10.0, 2.0, "invented speed", 1.0,
        "basis stated", "barrier stated", 1.0, "",
        1000.0, 10.0, 1.0, "end stated",
        "recording stated", 100.0, "propagating",
        "fortress", [], ["observer"],
        ["save"]).get("ok", true),
        "invented speed refused")
    _check(not o.create_record("bad5", "tick_advancement",
        "s", "tick_effect", "src", "tick_update",
        "med", "tick_loop", "adjacency", "directed",
        "east", 10.0, 2.0, "basis stated", 0.5,
        "invented attenuation", "barrier stated", 1.0,
        "", 1000.0, 10.0, 1.0, "end stated",
        "recording stated", 100.0, "propagating",
        "fortress", [], ["observer"],
        ["save"]).get("ok", true),
        "invented attenuation refused")
    _check(not o.create_record("bad6", "tick_advancement",
        "s", "tick_effect", "src", "tick_update",
        "med", "tick_loop", "adjacency", "directed",
        "east", 10.0, 2.0, "basis stated", 1.0,
        "basis stated", "barrier stated", 0.5, "",
        1000.0, 10.0, 1.0, "end stated",
        "recording stated", 100.0, "propagating",
        "fortress", [], ["observer"],
        ["save"]).get("ok", true),
        "amplification below one refused, never attenuation")

    # Reach caps at rowed maximum, speed rowed.
    _make(o, "reach1", "tick_advancement")
    for i in 8:
        o.step("reach1")
    _check(o.reach_of("reach1") == 10.0,
        "reach advances by rowed speed and caps at rowed maximum")
    _check(not o.set_speed("reach1", 9.0).get("ok", true)
        and not o.set_attenuation("reach1", 0.1) \
            .get("ok", true),
        "speed/attenuation mutation contrary to rows refused")

    # Attenuating, then latent, never extinct; reactivate.
    _make(o, "att1", "tick_advancement",
        "propagating", 0.5)
    var att: Dictionary = o.step("att1")
    _check(att.get("state", "") == "attenuating"
        and o.strength_of("att1") == 50.0,
        "attenuating decays by rowed factor")
    o.step("att1")
    o.step("att1")
    var lat: Dictionary = o.step("att1")
    _check(lat.get("state", "") == "latent"
        and o.strength_of("att1") == 6.25,
        "latent below activation threshold, strength retained")
    var lat_step: Dictionary = o.step("att1")
    _check(lat_step.get("outcome", "") == "latent"
        and o.strength_of("att1") == 6.25,
        "latent does not spread and is not extinct")
    _check(not o.discard("att1").get("ok", true),
        "hazard: latent never discarded as extinct")
    _check(o.reactivate("att1",
        "rowed trigger stated").get("ok", false)
        and o.state_of("att1") == "propagating",
        "latent reactivates on rowed trigger")

    # Amplifying capped at rowed bound (hazard 2).
    _make(o, "amp1", "tick_advancement",
        "propagating", 1.0, 4.0)
    var amp: Dictionary = o.step("amp1")
    _check(amp.get("state", "") == "amplifying"
        and o.strength_of("amp1") == 400.0,
        "amplifying grows by rowed factor")
    o.step("amp1")
    o.step("amp1")
    _check(o.strength_of("amp1") == 1000.0,
        "hazard: amplification capped at rowed bound, never diverges")

    # Blocked at barrier, distinct from contained.
    _make(o, "blk1", "tick_advancement")
    o.set_barrier("blk1", true)
    var blk: Dictionary = o.step("blk1")
    _check(blk.get("state", "") == "blocked"
        and o.reach_of("blk1") == 0.0,
        "blocked at barrier, reach does not extend")
    o.set_barrier("blk1", false)
    o.step("blk1")
    _check(o.reach_of("blk1") == 2.0,
        "barrier removed, spread resumes")

    # Contained form and contained mode (hazard 1).
    _make(o, "con1", "mode_transition", "contained")
    var con: Dictionary = o.step("con1")
    _check(con.get("state", "") == "contained"
        and o.reach_of("con1") == 0.0
        and o.strength_of("con1") == 100.0,
        "contained held in place, never extinct")
    _make(o, "con2", "mode_transition",
        "propagating", 1.0, 1.0, 100.0, "directed",
        "fortress", ["adventure"])
    o.step("con2")
    var crossed: Dictionary = o.cross_mode("con2",
        "adventure")
    var con_step: Dictionary = o.step("con2")
    _check(crossed.get("outcome", "") == "contained"
        and con_step.get("state", "") == "contained"
        and o.reach_of("con2") == 2.0,
        "hazard: contained mode contains on crossing, no spread into it")
    o.cross_mode("con2", "fortress")
    o.step("con2")
    _check(o.reach_of("con2") == 4.0,
        "leaving contained mode resumes rowed spread")

    # Directed versus diffusing distinct.
    _make(o, "dir1", "tick_advancement",
        "propagating", 1.0, 1.0, 100.0, "directed")
    _make(o, "dif1", "tick_advancement",
        "propagating", 1.0, 1.0, 100.0, "diffusing")
    _check(o.step("dir1").get("direction_kind", "") \
            == "directed"
        and o.step("dif1").get("direction_kind", "") \
            == "diffusing"
        and o.presentation("dir1").contains("directed")
        and o.presentation("dif1").contains("diffusing"),
        "directed and diffusing distinct")

    # Extinct only by rowed condition, never resumes.
    _make(o, "ext1", "tick_advancement")
    _check(not o.drive_extinct("ext1",
        "some other end").get("ok", true),
        "extinction by unrowed condition refused")
    o.drive_extinct("ext1", "rowed end condition reached")
    _check(o.state_of("ext1") == "extinct"
        and o.strength_of("ext1") == 0.0
        and not o.step("ext1").get("ok", true)
        and not o.seed("ext1").get("ok", true)
        and not o.cross_mode("ext1", "adventure") \
            .get("ok", true),
        "extinct never resumes, reseeds or crosses")

    # Attenuation to extinction threshold.
    _make(o, "ext2", "tick_advancement",
        "propagating", 0.1, 1.0, 5.0)
    o.step("ext2")
    _check(o.state_of("ext2") == "extinct"
        and o.strength_of("ext2") == 0.0,
        "attenuation past extinction threshold is extinct")

    # No-propagation distinct, invented speed refused.
    var nof: Dictionary = o.create_record("nof1",
        "pause_speed_control", "s", "mode_flag",
        "", "", "", "", "", "", "", 0.0, 0.0, "",
        1.0, "", "", 1.0, "", 0.0, 0.0, 0.0, "",
        "", 0.0, "no_propagation", "fortress", [],
        ["observer"], ["save"])
    _check(nof.get("state", "") == "no_propagation"
        and o.step("nof1").get("outcome", "") \
            == "no_propagation"
        and o.presentation("nof1").contains("silence"),
        "no-propagation distinct, silence stated")
    _check(not o.create_record("bad7",
        "pause_speed_control", "s", "mode_flag",
        "", "", "", "", "", "", "", 0.0, 2.0, "",
        1.0, "", "", 1.0, "", 0.0, 0.0, 0.0, "",
        "", 0.0, "no_propagation", "fortress", [],
        ["observer"], ["save"]).get("ok", true),
        "invented speed on no-propagation surface refused")

    # Roundtrip and forged-save refusal.
    var o2 = Owner.new()
    _check(o2.deserialize(o.serialize()).get("ok", false),
        "save/load roundtrip preserves records")
    _check(o2.state_of("ext1") == "extinct"
        and not o2.step("ext1").get("ok", true)
        and o2.reach_of("reach1") == 10.0,
        "roundtrip extinct stays extinct, reach preserved")
    var forged: Dictionary = o.serialize()
    forged["records"]["ext1"]["strength"] = 50.0
    _check(not Owner.new().deserialize(forged).get("ok", true),
        "forged extinct carrying strength refused")
    var forged2: Dictionary = o.serialize()
    forged2["records"]["reach1"]["reach"] = 99.0
    _check(not Owner.new().deserialize(forged2).get("ok", true),
        "forged reach beyond rowed maximum refused")
    var forged3: Dictionary = o.serialize()
    forged3["records"]["amp1"]["strength"] = 5000.0
    _check(not Owner.new().deserialize(forged3).get("ok", true),
        "forged strength beyond amplification bound refused")
    var forged4: Dictionary = o.serialize()
    forged4["records"]["con2"]["current_mode"] = "adventure"
    forged4["records"]["con2"]["state"] = "propagating"
    _check(not Owner.new().deserialize(forged4).get("ok", true),
        "forged spread into contained mode refused")
    var forged5: Dictionary = o.serialize()
    forged5["records"]["blk1"]["state"] = "blocked"
    forged5["records"]["blk1"]["barrier_present"] = false
    _check(not Owner.new().deserialize(forged5).get("ok", true),
        "forged blocked without barrier refused")
    var forged6: Dictionary = o.serialize()
    forged6["records"]["amp1"]["state"] = "attenuating"
    _check(not Owner.new().deserialize(forged6).get("ok", true),
        "forged amplifying presented attenuating refused")

    if _fails == 0:
        print("PASS PARTIAL verify_prompt_1_30_gate fails=0")
    else:
        print("FAIL verify_prompt_1_30_gate fails=", _fails)
    quit(1 if _fails > 0 else 0)
