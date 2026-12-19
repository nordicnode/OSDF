extends SceneTree

## Prompt 1.44 gate: core escalation forms.
## Self-test only, PARTIAL naming
## VERIFY-80-01-F15-1-44-escalation and 70.75.

const Owner := preload(
    "res://scripts/core_escalation_record.gd")
const THRESHOLD := "rowed trigger threshold interim basis in words"
const STEP := "rowed escalation step interim basis in words"
const CEILING := "rowed ceiling or cap interim basis in words"
const DEESC := "rowed de-escalation trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "title_main_menu_entries": "menu_entry",
    "world_creation_embark_entries": "world_entry",
    "fortress_adventure_mode_entries": "mode_entry",
    "pause_step_controls": "pause_state",
    "quit_continue_entries": "continue_entry",
}
const SOURCES := {
    "title_main_menu_entries": "menu_designation",
    "world_creation_embark_entries": "world_state",
    "fortress_adventure_mode_entries": "mode_state",
    "pause_step_controls": "control_category",
    "quit_continue_entries": "control_category",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "held", kind := "stepped",
        dormancy_rowed := true,
        entries: Array = [],
        ceiling_level := 3) -> Dictionary:
    var deesc := DEESC
    if surface == "quit_continue_entries":
        deesc = "none"
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "menu_entry")),
        String(SOURCES.get(surface,
            "menu_designation")),
        kind, THRESHOLD, STEP, CEILING,
        ceiling_level, deesc, handling, DISPLAY,
        "recorded in escalation log, survives save/load",
        dormancy_rowed, ["player"],
        ["save", "load", "transfer"], entries)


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
        for field in ["escalated_subject",
                "escalation_source", "escalation_kind",
                "trigger_threshold", "escalation_step",
                "ceiling_or_cap",
                "de_escalation_trigger",
                "escalation_display_rule",
                "escalation_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.75",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Dormant control and full climb on every surface
    # (title capped below peak by interim ruling).
    for surface in Owner.SURFACES:
        var o = Owner.new()
        var src := String(SOURCES[surface])
        check(make(o, "r", surface)["ok"],
            "create " + surface)
        check(o.present("r") == "dormant",
            "dormant-first " + surface)
        var wrong := "world_state" if src != "world_state" else "mode_state"
        check(not o.watch("r", wrong)["ok"],
            "unrowed source refused " + surface)
        check(o.watch("r", src)["ok"],
            "watch " + surface)
        check(o.present("r") == "watching",
            "watching " + surface)
        check(not o.trigger("r", "unrowed")["ok"],
            "unrowed trigger refused " + surface)
        check(o.trigger("r", THRESHOLD)["ok"],
            "trigger " + surface)
        check(o.present("r") == "triggered",
            "triggered " + surface)
        check(not o.step("r", THRESHOLD, STEP,
            "invented ceiling")["ok"],
            "ceiling invented refused " + surface)
        var s1: Dictionary = o.step("r", THRESHOLD,
            STEP, CEILING)
        check(s1["ok"] and o.present("r") == "escalating" \
            and o.level_of("r") == 1,
            "escalating level 1 " + surface)

    # Peak at ceiling, step beyond refused,
    # de-escalate to resolved (non-title surface).
    var o2 = Owner.new()
    make(o2, "p", "fortress_adventure_mode_entries")
    o2.watch("p", "mode_state")
    o2.trigger("p", THRESHOLD)
    o2.step("p", THRESHOLD, STEP, CEILING)
    o2.step("p", THRESHOLD, STEP, CEILING)
    var pk: Dictionary = o2.step("p", THRESHOLD,
        STEP, CEILING)
    check(pk["ok"] and o2.present("p") == "peak" \
        and o2.level_of("p") == 3 \
        and String(pk["outcome"]) == "held",
        "peak at rowed ceiling held")
    check(not o2.step("p", THRESHOLD, STEP,
        CEILING)["ok"],
        "step beyond ceiling refused")
    var d1: Dictionary = o2.de_escalate("p", DEESC)
    check(d1["ok"] \
        and o2.present("p") == "de_escalating" \
        and o2.level_of("p") == 2,
        "de-escalating apart from resolved")
    o2.de_escalate("p", DEESC)
    var d3: Dictionary = o2.de_escalate("p", DEESC)
    check(d3["ok"] and o2.present("p") == "resolved",
        "resolved after de-escalation completes")
    check(not o2.step("p", THRESHOLD, STEP,
        CEILING)["ok"],
        "resolved never steps back to peak")

    # Title peak refused; quit de-escalate refused.
    var o3 = Owner.new()
    make(o3, "t", "title_main_menu_entries",
        "held", "stepped", true, [], 2)
    o3.watch("t", "menu_designation")
    o3.trigger("t", THRESHOLD)
    o3.step("t", THRESHOLD, STEP, CEILING)
    check(not o3.step("t", THRESHOLD, STEP,
        CEILING)["ok"],
        "peak title escalation refused")
    var o4 = Owner.new()
    make(o4, "q", "quit_continue_entries")
    o4.watch("q", "control_category")
    o4.trigger("q", THRESHOLD)
    o4.step("q", THRESHOLD, STEP, CEILING)
    check(not o4.de_escalate("q", DEESC)["ok"],
        "de-escalating quit/continue refused")

    # Hazard 1: peak display over resolved, and
    # silently shared escalation; merged accepted.
    var bad_entries := [{
        "subject": "menu entry",
        "escalation_id": "esc-1",
        "escalation_state": "resolved",
        "display_state": "peak", "case": "case-a"}]
    var o5 = Owner.new()
    check(not make(o5, "h1",
        "fortress_adventure_mode_entries", "held",
        "stepped", true, bad_entries)["ok"],
        "peak display over resolved refused")
    var shared := [
        {"subject": "a", "escalation_id": "esc-2",
            "escalation_state": "peak",
            "display_state": "peak", "case": "case-a"},
        {"subject": "b", "escalation_id": "esc-2",
            "escalation_state": "peak",
            "display_state": "peak", "case": "case-b"}]
    var o6 = Owner.new()
    check(not make(o6, "h2",
        "fortress_adventure_mode_entries", "held",
        "stepped", true, shared)["ok"],
        "silently shared escalation refused")
    var o7 = Owner.new()
    check(make(o7, "h3",
        "fortress_adventure_mode_entries", "merged",
        "stepped", true, shared)["ok"],
        "merged peak handling acceptance exact")

    # Hazard 2: suppressed apart from dormant;
    # dormant display without rowed dormancy refused.
    var o8 = Owner.new()
    make(o8, "s", "pause_step_controls", "released",
        "suppressing", false)
    o8.watch("s", "control_category")
    o8.trigger("s", THRESHOLD)
    o8.step("s", THRESHOLD, STEP, CEILING)
    var sup: Dictionary = o8.suppress("s", THRESHOLD)
    check(sup["ok"] and o8.present("s") == "suppressed",
        "suppressed exact, never dormant")
    var o9 = Owner.new()
    check(not make(o9, "s2", "pause_step_controls",
        "left_dormant", "stepped", false)["ok"],
        "left-dormant without rowed dormancy refused")
    var o10 = Owner.new()
    make(o10, "s3", "pause_step_controls", "held",
        "stepped", true)
    o10.watch("s3", "control_category")
    o10.trigger("s3", THRESHOLD)
    check(not o10.suppress("s3", THRESHOLD)["ok"],
        "suppressed without suppressing kind refused")

    # All six peak handlings exact at ceiling.
    for handling in ["held", "stepped", "capped",
            "released", "resolved", "left_dormant"]:
        var oh = Owner.new()
        make(oh, "hh",
            "world_creation_embark_entries", handling,
            "capped", true, [], 1)
        oh.watch("hh", "world_state")
        oh.trigger("hh", THRESHOLD)
        var res: Dictionary = oh.step("hh",
            THRESHOLD, STEP, CEILING)
        check(res["ok"] \
            and oh.present("hh") == "peak" \
            and String(res["outcome"]) == handling,
            "peak handling " + handling)

    # No-escalation explicit, never dormant.
    var o11 = Owner.new()
    var ne: Dictionary = o11.create_record("ne",
        "title_main_menu_entries", "none", "none",
        "none", "none", "none", "none", "none", 0,
        "none", "none", "none",
        "only the no-escalation row", false,
        ["player"], ["save"], [])
    check(ne["ok"] \
        and o11.present("ne") == "no_escalation",
        "no-escalation explicit")
    check(not o11.watch("ne", "menu_designation")["ok"],
        "no-escalation cannot watch")

    # Definition refusals.
    var o12 = Owner.new()
    check(not make(o12, "x", "unrowed_surface")["ok"],
        "unrowed surface refused")
    make(o12, "dup", "pause_step_controls")
    check(not make(o12, "dup",
        "pause_step_controls")["ok"],
        "duplicate refused")
    var o13 = Owner.new()
    check(not o13.create_record("bad",
        "pause_step_controls", "case", "pause_state",
        "control_category", "stepped", THRESHOLD,
        STEP, "invented ceiling basis", 3, DEESC,
        "held", DISPLAY, "log", true, ["player"],
        ["save"], [])["ok"],
        "ceiling invented at definition refused")

    # Roundtrip preserves resolved/suppressed/
    # no-escalation; forged saves refused.
    var saved: Dictionary = o2.save_records()
    var o14 = Owner.new()
    check(o14.load_records(saved)["ok"] \
        and o14.present("p") == "resolved",
        "roundtrip preserves resolved")
    var forged: Dictionary = saved.duplicate(true)
    forged["p"]["variant"] = "peak"
    check(not Owner.new().load_records(forged)["ok"],
        "forged resolved-as-peak refused")
    var saved_s: Dictionary = o8.save_records()
    var o15 = Owner.new()
    check(o15.load_records(saved_s)["ok"] \
        and o15.present("s") == "suppressed",
        "roundtrip preserves suppressed")
    var forged2: Dictionary = saved_s.duplicate(true)
    forged2["s"]["variant"] = "dormant"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged suppressed-as-dormant refused")
    var forged3: Dictionary = saved.duplicate(true)
    forged3["p"]["level"] = 99
    check(not Owner.new().load_records(forged3)["ok"],
        "forged level beyond ceiling refused")
    var forged4: Dictionary = saved.duplicate(true)
    forged4["p"]["ceiling"] = "invented ceiling"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged invented ceiling refused")
    var saved_ne: Dictionary = o11.save_records()
    var forged5: Dictionary = saved_ne.duplicate(true)
    forged5["ne"]["variant"] = "dormant"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged no-escalation-as-dormant refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_44_gate fails=0")
    else:
        print("FAIL verify_prompt_1_44_gate fails=", fails)
    quit(1 if fails > 0 else 0)
