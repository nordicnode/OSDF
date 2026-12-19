extends SceneTree

## Prompt 1.45 gate: core saturation forms.
## Self-test only, PARTIAL naming
## VERIFY-81-01-F15-1-45-saturation and 70.76.

const Owner := preload(
    "res://scripts/core_saturation_record.gd")
const ONSET := "rowed onset threshold interim basis in words"
const MARGINAL := "rowed marginal-effect rule interim basis in words"
const CAP := "rowed hard cap interim basis in words"
const RELIEF := "rowed relief trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "title_main_menu_entries": "menu_entry",
    "world_fortress_lists": "world_fortress_entry",
    "mode_selection_entries": "mode_entry",
    "embark_continue_lists": "embark_entry",
    "core_option_totals": "core_option",
}
const SOURCES := {
    "title_main_menu_entries": "menu_category",
    "world_fortress_lists": "world_state",
    "mode_selection_entries": "mode_designation",
    "embark_continue_lists": "world_state",
    "core_option_totals": "core_setting",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "diminished",
        kind := "diminishing",
        diminishing_rowed := true,
        entries: Array = [],
        onset_level := 2, cap_level := 4,
        marginal_percent := 50) -> Dictionary:
    var relief := RELIEF
    if surface == "core_option_totals":
        relief = "none"
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "menu_entry")),
        String(SOURCES.get(surface,
            "menu_category")),
        kind, ONSET, onset_level, MARGINAL,
        marginal_percent, CAP, cap_level, handling,
        relief, DISPLAY,
        "recorded in saturation log, survives save/load",
        diminishing_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func load_ok(owner, rid: String,
        source: String) -> Dictionary:
    return owner.load_case(rid, source, ONSET,
        MARGINAL, 50, CAP)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 180, "census 180 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["saturated_subject",
                "saturation_source", "saturation_kind",
                "onset_threshold",
                "marginal_effect_rule", "hard_cap",
                "overflow_handling", "relief_trigger",
                "saturation_display_rule",
                "saturation_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.76",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Unsaturated control, approaching, onset and
    # diminishing on every surface (title capped
    # below saturation by interim ruling).
    for surface in Owner.SURFACES:
        var o = Owner.new()
        var src := String(SOURCES[surface])
        check(make(o, "r", surface)["ok"],
            "create " + surface)
        check(o.present("r") == "unsaturated",
            "unsaturated-first " + surface)
        var wrong := "world_state" \
            if src != "world_state" else "core_setting"
        check(not load_ok(o, "r", wrong)["ok"],
            "unrowed source refused " + surface)
        var l1: Dictionary = load_ok(o, "r", src)
        check(l1["ok"] \
            and o.present("r") == "approaching" \
            and o.load_of("r") == 1 \
            and o.effect_of("r") == 100,
            "approaching full effect " + surface)
        check(not o.load_case("r", src,
            "unrowed onset", MARGINAL, 50, CAP)["ok"],
            "unrowed onset refused " + surface)
        check(not o.load_case("r", src, ONSET,
            MARGINAL, 100, CAP)["ok"],
            "full marginal past onset refused " + surface)
        check(not o.load_case("r", src, ONSET,
            "invented marginal rule", 50, CAP)["ok"],
            "invented marginal refused " + surface)
        check(not o.load_case("r", src, ONSET,
            MARGINAL, 50, "invented cap")["ok"],
            "invented cap refused " + surface)
        var l2: Dictionary = load_ok(o, "r", src)
        check(l2["ok"] and o.present("r") == "onset" \
            and o.effect_of("r") == 150,
            "onset diminished marginal " + surface)
        var l3: Dictionary = load_ok(o, "r", src)
        check(l3["ok"] \
            and o.present("r") == "diminishing" \
            and o.effect_of("r") == 200,
            "diminishing apart from onset " + surface)

    # Saturated at hard cap, overflow past it,
    # relief through relieving to relieved.
    var o2 = Owner.new()
    make(o2, "s", "world_fortress_lists")
    load_ok(o2, "s", "world_state")
    load_ok(o2, "s", "world_state")
    load_ok(o2, "s", "world_state")
    check(not o2.cap_case("s")["ok"],
        "cap before hard cap refused")
    var l4: Dictionary = load_ok(o2, "s", "world_state")
    check(l4["ok"] and o2.present("s") == "saturated" \
        and o2.load_of("s") == 4 \
        and o2.effect_of("s") == 250,
        "saturated at rowed hard cap")
    check(o2.cap_case("s")["ok"],
        "cap at hard cap exact")
    var l5: Dictionary = load_ok(o2, "s", "world_state")
    check(l5["ok"] and o2.present("s") == "overflow" \
        and String(l5["outcome"]) == "diminished" \
        and o2.load_of("s") == 5 \
        and o2.effect_of("s") == 275,
        "overflow diminished, never diminishing")
    check(not o2.relieve("s", "unrowed")["ok"],
        "unrowed relief trigger refused")
    var r1: Dictionary = o2.relieve("s", RELIEF)
    check(r1["ok"] and o2.present("s") == "relieving" \
        and o2.load_of("s") == 4,
        "relieving apart from overflow")
    o2.relieve("s", RELIEF)
    o2.relieve("s", RELIEF)
    var r4: Dictionary = o2.relieve("s", RELIEF)
    check(r4["ok"] and o2.present("s") == "relieved" \
        and o2.load_of("s") == 1 \
        and o2.effect_of("s") == 100,
        "relieved below onset, never unsaturated")
    check(not o2.relieve("s", RELIEF)["ok"],
        "already relieved cannot relieve")

    # Title cap and core relief refused.
    var o3 = Owner.new()
    make(o3, "t", "title_main_menu_entries")
    load_ok(o3, "t", "menu_category")
    load_ok(o3, "t", "menu_category")
    load_ok(o3, "t", "menu_category")
    check(not load_ok(o3, "t", "menu_category")["ok"] \
        and o3.present("t") == "diminishing",
        "cap title saturation refused")
    check(not o3.cap_case("t")["ok"],
        "title cap transition refused")
    var o4 = Owner.new()
    make(o4, "c", "core_option_totals")
    load_ok(o4, "c", "core_setting")
    load_ok(o4, "c", "core_setting")
    check(not o4.relieve("c", RELIEF)["ok"],
        "relief core-option-total refused")

    # Hazard 1: saturated display over relieved,
    # and silently shared saturation; merged exact.
    var bad_entries := [{
        "subject": "fortress entry",
        "saturation_id": "sat-1",
        "saturation_state": "relieved",
        "display_state": "saturated",
        "case": "case-a"}]
    var o5 = Owner.new()
    check(not make(o5, "h1", "world_fortress_lists",
        "held", "diminishing", true,
        bad_entries)["ok"],
        "saturated display over relieved refused")
    var shared := [
        {"subject": "a", "saturation_id": "sat-2",
            "saturation_state": "saturated",
            "display_state": "saturated",
            "case": "case-a"},
        {"subject": "b", "saturation_id": "sat-2",
            "saturation_state": "saturated",
            "display_state": "saturated",
            "case": "case-b"}]
    var o6 = Owner.new()
    check(not make(o6, "h2", "world_fortress_lists",
        "held", "diminishing", true, shared)["ok"],
        "silently shared saturation refused")
    var o7 = Owner.new()
    check(make(o7, "h3", "world_fortress_lists",
        "merged", "diminishing", true, shared)["ok"],
        "merged overflow handling acceptance exact")

    # Hazard 2: no diminishing rowed means onset
    # steps straight to saturated; diminishing
    # display and interval refused.
    var o8 = Owner.new()
    check(make(o8, "nd", "mode_selection_entries",
        "held", "hard_capped", false, [], 3, 4, 0)["ok"],
        "hard-capped no-diminishing create")
    o8.load_case("nd", "mode_designation", ONSET,
        MARGINAL, 0, CAP)
    check(o8.present("nd") == "unsaturated",
        "below approaching unsaturated")
    o8.load_case("nd", "mode_designation", ONSET,
        MARGINAL, 0, CAP)
    check(o8.present("nd") == "approaching",
        "approaching onset minus one")
    o8.load_case("nd", "mode_designation", ONSET,
        MARGINAL, 0, CAP)
    check(o8.present("nd") == "onset" \
        and o8.effect_of("nd") == 200,
        "hard-capped onset zero marginal")
    o8.load_case("nd", "mode_designation", ONSET,
        MARGINAL, 0, CAP)
    check(o8.present("nd") == "saturated",
        "onset straight to saturated, no diminishing")
    var held: Dictionary = o8.load_case("nd",
        "mode_designation", ONSET, MARGINAL, 0, CAP)
    check(held["ok"] \
        and String(held["outcome"]) == "held" \
        and o8.present("nd") == "saturated" \
        and o8.load_of("nd") == 4,
        "held further load at hard cap")
    var dim_entries := [{
        "subject": "mode entry",
        "saturation_id": "sat-3",
        "saturation_state": "overflow",
        "display_state": "diminishing",
        "case": "case-a"}]
    var o9 = Owner.new()
    check(not make(o9, "nd2", "mode_selection_entries",
        "held", "hard_capped", false, dim_entries,
        3, 4, 0)["ok"],
        "diminishing display without rowed diminishing refused")
    var o10 = Owner.new()
    check(not make(o10, "nd3", "mode_selection_entries",
        "held", "hard_capped", false, [], 2, 4, 0)["ok"],
        "diminishing interval without rowed diminishing refused")

    # All six overflow handlings exact past cap.
    var expected := {
        "held": "saturated",
        "diminished": "overflow",
        "prioritised": "overflow",
        "merged": "overflow",
        "released": "saturated",
        "left_unsaturated": "saturated",
    }
    for handling in expected:
        var oh = Owner.new()
        make(oh, "hh", "embark_continue_lists",
            handling)
        for i in 4:
            load_ok(oh, "hh", "world_state")
        var res: Dictionary = load_ok(oh, "hh",
            "world_state")
        check(res["ok"] \
            and String(res["outcome"]) == handling \
            and oh.present("hh") \
                == String(expected[handling]),
            "overflow handling " + handling)

    # No-saturation explicit, never unsaturated.
    var o11 = Owner.new()
    var ns: Dictionary = o11.create_record("ns",
        "title_main_menu_entries", "none", "none",
        "none", "none", "none", 0, "none", 0,
        "none", 0, "none", "none", "none",
        "only the no-saturation row", false,
        ["player"], ["save"], [])
    check(ns["ok"] \
        and o11.present("ns") == "no_saturation",
        "no-saturation explicit")
    check(not load_ok(o11, "ns",
        "menu_category")["ok"],
        "no-saturation cannot load")

    # Definition refusals.
    var o12 = Owner.new()
    check(not make(o12, "x", "unrowed_surface")["ok"],
        "unrowed surface refused")
    make(o12, "dup", "world_fortress_lists")
    check(not make(o12, "dup",
        "world_fortress_lists")["ok"],
        "duplicate refused")
    var o13 = Owner.new()
    check(not o13.create_record("bad",
        "world_fortress_lists", "case",
        "world_fortress_entry", "world_state",
        "diminishing", "invented onset basis", 2,
        MARGINAL, 50, CAP, 4, "held", RELIEF,
        DISPLAY, "log", true, ["player"],
        ["save"], [])["ok"],
        "unrowed onset at definition refused")
    check(not o13.create_record("bad2",
        "world_fortress_lists", "case",
        "world_fortress_entry", "world_state",
        "diminishing", ONSET, 2,
        "invented marginal basis", 50, CAP, 4,
        "held", RELIEF, DISPLAY, "log", true,
        ["player"], ["save"], [])["ok"],
        "invented marginal at definition refused")
    check(not make(o13, "bad3",
        "world_fortress_lists", "held",
        "diminishing", true, [], 4, 4)["ok"],
        "onset at hard cap refused")

    # Roundtrip preserves relieved/overflow/
    # no-saturation; forged saves refused.
    var saved: Dictionary = o2.save_records()
    var o14 = Owner.new()
    check(o14.load_records(saved)["ok"] \
        and o14.present("s") == "relieved",
        "roundtrip preserves relieved")
    var forged: Dictionary = saved.duplicate(true)
    forged["s"]["variant"] = "saturated"
    check(not Owner.new().load_records(forged)["ok"],
        "forged relieved-as-saturated refused")
    var o15 = Owner.new()
    make(o15, "ov", "world_fortress_lists")
    for i in 5:
        load_ok(o15, "ov", "world_state")
    var saved_ov: Dictionary = o15.save_records()
    var o16 = Owner.new()
    check(o16.load_records(saved_ov)["ok"] \
        and o16.present("ov") == "overflow",
        "roundtrip preserves overflow")
    var forged2: Dictionary = saved_ov.duplicate(true)
    forged2["ov"]["variant"] = "diminishing"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged overflow-as-diminishing refused")
    var forged3: Dictionary = saved_ov.duplicate(true)
    forged3["ov"]["marginal_rule"] = \
        "invented marginal rule"
    check(not Owner.new().load_records(forged3)["ok"],
        "forged invented marginal refused")
    var saved_nd: Dictionary = o8.save_records()
    var forged4: Dictionary = saved_nd.duplicate(true)
    forged4["nd"]["load_level"] = 5
    forged4["nd"]["variant"] = "diminishing"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged overflow-as-diminishing no-diminishing refused")
    var saved_ns: Dictionary = o11.save_records()
    var forged5: Dictionary = saved_ns.duplicate(true)
    forged5["ns"]["variant"] = "unsaturated"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged no-saturation-as-unsaturated refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_45_gate fails=0")
    else:
        print("FAIL verify_prompt_1_45_gate fails=", fails)
    quit(1 if fails > 0 else 0)
