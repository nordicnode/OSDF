extends SceneTree

## Prompt 1.46 gate: core substitution forms.
## Self-test only, PARTIAL naming
## VERIFY-82-01-F15-1-46-substitution and 70.77.

const Owner := preload(
    "res://scripts/core_substitution_record.gd")
const ELIGIBILITY := "rowed eligibility condition interim basis in words"
const EQUIVALENCE := "rowed equivalence basis interim basis in words"
const LOSS := "rowed loss or penalty rule interim basis in words"
const REVERSION := "rowed reversion trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "core_mode_state_entries": "core_state_entry",
    "title_menu_entries": "menu_entry",
    "world_fortress_entries": "world_entry",
    "legends_adventure_entries": "mode_entry",
    "exit_continue_entries": "continue_entry",
}
const SOURCES := {
    "core_mode_state_entries": "core_designation",
    "title_menu_entries": "menu_category",
    "world_fortress_entries": "world_state",
    "legends_adventure_entries": "mode_definition",
    "exit_continue_entries": "core_designation",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "none",
        kind := "equivalent",
        loss_percent := 0,
        original_rowed := true,
        entries: Array = []) -> Dictionary:
    var reversion := REVERSION
    if surface == "legends_adventure_entries":
        reversion = "none"
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "menu_entry")),
        String(SOURCES.get(surface,
            "menu_category")),
        kind, ELIGIBILITY, EQUIVALENCE, LOSS,
        loss_percent, handling, reversion, DISPLAY,
        "recorded in substitution log, survives save/load",
        original_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func substitute_ok(owner, rid: String,
        source: String,
        loss_percent := 0) -> Dictionary:
    return owner.begin_substitute(rid, source,
        ELIGIBILITY, EQUIVALENCE, LOSS, loss_percent)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 135, "census 135 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["substituted_subject",
                "substitution_source",
                "substitution_kind",
                "eligibility_condition",
                "equivalence_basis",
                "loss_or_penalty_rule",
                "reversion_trigger",
                "substitution_display_rule",
                "substitution_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.77",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Original control, eligibility and equivalent
    # substitution on every surface (exit/continue
    # substitute refused by interim ruling).
    for surface in Owner.SURFACES:
        var o = Owner.new()
        var src := String(SOURCES[surface])
        check(make(o, "r", surface)["ok"],
            "create " + surface)
        check(o.present("r") == "original",
            "original-first " + surface)
        check(not substitute_ok(o, "r", src)["ok"],
            "substitute before eligibility refused "
            + surface)
        check(not o.assess_eligibility("r",
            "unrowed condition", true)["ok"] \
            and o.present("r") == "original",
            "unrowed eligibility refused " + surface)
        var a1: Dictionary = o.assess_eligibility(
            "r", ELIGIBILITY, true)
        check(a1["ok"] and o.present("r") == "eligible",
            "eligible apart from original " + surface)
        var wrong := "world_state" \
            if src != "world_state" else "menu_category"
        check(not substitute_ok(o, "r", wrong)["ok"],
            "unrowed source refused " + surface)
        check(not o.begin_substitute("r", src,
            "unrowed condition", EQUIVALENCE, LOSS,
            0)["ok"],
            "unrowed eligibility at substitute refused "
            + surface)
        check(not o.begin_substitute("r", src,
            ELIGIBILITY, "invented equivalence", LOSS,
            0)["ok"],
            "invented equivalence refused " + surface)
        check(not o.begin_substitute("r", src,
            ELIGIBILITY, EQUIVALENCE, LOSS, 10)["ok"],
            "loss invented contrary refused " + surface)
        check(not o.begin_substitute("r", src,
            ELIGIBILITY, EQUIVALENCE,
            "invented loss rule", 0)["ok"],
            "invented loss rule refused " + surface)
        if surface == "exit_continue_entries":
            check(not substitute_ok(o, "r", src)["ok"] \
                and o.present("r") == "eligible",
                "substitute exit/continue refused")
        else:
            var b1: Dictionary = substitute_ok(
                o, "r", src)
            check(b1["ok"] \
                and o.present("r") == "substituting",
                "substituting apart from eligible "
                + surface)
            var c1: Dictionary = o.complete_substitute("r")
            check(c1["ok"] \
                and o.present("r") == "substituted" \
                and o.loss_of("r") == 0,
                "substituted equivalent no loss "
                + surface)

    # Refused eligibility, then re-assessed eligible.
    var o2 = Owner.new()
    make(o2, "f", "world_fortress_entries")
    var f1: Dictionary = o2.assess_eligibility(
        "f", ELIGIBILITY, false)
    check(f1["ok"] and o2.present("f") == "refused",
        "refused apart from original")
    check(not substitute_ok(o2, "f",
        "world_state")["ok"],
        "refused case cannot substitute")
    check(o2.assess_eligibility("f", ELIGIBILITY,
        true)["ok"] and o2.present("f") == "eligible",
        "refused re-assessed eligible")

    # Degraded substitution under every handling,
    # never presented substituted or equivalent.
    for handling in ["held", "degraded",
            "prioritised", "merged", "released",
            "left_unsubstituted"]:
        var oh = Owner.new()
        check(make(oh, "d", "title_menu_entries",
            handling, "degraded", 25)["ok"],
            "degraded create " + handling)
        oh.assess_eligibility("d", ELIGIBILITY, true)
        check(substitute_ok(oh, "d", "menu_category",
            25)["ok"], "degraded begin " + handling)
        var dc: Dictionary = oh.complete_substitute("d")
        check(dc["ok"] \
            and oh.present("d") == "degraded" \
            and String(dc["outcome"]) == handling \
            and oh.loss_of("d") == 25,
            "degraded handling " + handling)

    # Temporary kind with rowed loss also degrades;
    # temporary with no loss substitutes.
    var o3 = Owner.new()
    make(o3, "t", "core_mode_state_entries", "held",
        "temporary", 10)
    o3.assess_eligibility("t", ELIGIBILITY, true)
    substitute_ok(o3, "t", "core_designation", 10)
    check(o3.complete_substitute("t")["ok"] \
        and o3.present("t") == "degraded",
        "temporary lossy degraded")
    var o4 = Owner.new()
    make(o4, "t2", "core_mode_state_entries", "none",
        "temporary", 0)
    o4.assess_eligibility("t2", ELIGIBILITY, true)
    substitute_ok(o4, "t2", "core_designation", 0)
    check(o4.complete_substitute("t2")["ok"] \
        and o4.present("t2") == "substituted",
        "temporary lossless substituted")

    # Reversion through reverting to reverted,
    # never original, with and without a rowed
    # original state; legends reversion refused.
    var o5 = Owner.new()
    make(o5, "v", "world_fortress_entries")
    check(not o5.begin_reversion("v",
        REVERSION)["ok"],
        "reversion from original refused")
    o5.assess_eligibility("v", ELIGIBILITY, true)
    substitute_ok(o5, "v", "world_state")
    o5.complete_substitute("v")
    check(not o5.begin_reversion("v",
        "unrowed trigger")["ok"],
        "unrowed reversion trigger refused")
    check(not o5.complete_reversion("v")["ok"],
        "complete reversion before reverting refused")
    var v1: Dictionary = o5.begin_reversion(
        "v", REVERSION)
    check(v1["ok"] and o5.present("v") == "reverting",
        "reverting apart from substituted")
    var v2: Dictionary = o5.complete_reversion("v")
    check(v2["ok"] and o5.present("v") == "reverted" \
        and o5.present("v") != "original",
        "reverted never original")
    var o6 = Owner.new()
    make(o6, "v2", "title_menu_entries", "held",
        "degraded", 40, false)
    o6.assess_eligibility("v2", ELIGIBILITY, true)
    substitute_ok(o6, "v2", "menu_category", 40)
    o6.complete_substitute("v2")
    check(o6.present("v2") == "degraded",
        "no-original-rowed degraded")
    o6.begin_reversion("v2", REVERSION)
    var v3: Dictionary = o6.complete_reversion("v2")
    check(v3["ok"] and o6.present("v2") == "reverted" \
        and not bool(v3["original_rowed"]),
        "reverted without rowed original, never original")
    var o7 = Owner.new()
    make(o7, "lg", "legends_adventure_entries")
    o7.assess_eligibility("lg", ELIGIBILITY, true)
    substitute_ok(o7, "lg", "mode_definition")
    o7.complete_substitute("lg")
    check(not o7.begin_reversion("lg",
        REVERSION)["ok"] \
        and o7.present("lg") == "substituted",
        "reversion legends/adventure refused")

    # Hazard 1: substitute displayed over reverted,
    # degraded displayed substituted, and silently
    # shared substitute; merged exact.
    var bad_entries := [{
        "subject": "fortress entry",
        "substitution_id": "sub-1",
        "substitution_state": "reverted",
        "display_state": "substituted",
        "case": "case-a"}]
    var o8 = Owner.new()
    check(not make(o8, "h1", "world_fortress_entries",
        "held", "degraded", 25, true,
        bad_entries)["ok"],
        "substitute displayed over reverted refused")
    var bad2 := [{
        "subject": "fortress entry",
        "substitution_id": "sub-1b",
        "substitution_state": "degraded",
        "display_state": "substituted",
        "case": "case-a"}]
    var o8b = Owner.new()
    check(not make(o8b, "h1b",
        "world_fortress_entries", "held",
        "degraded", 25, true, bad2)["ok"],
        "degraded displayed substituted refused")
    var shared := [
        {"subject": "a", "substitution_id": "sub-2",
            "substitution_state": "substituted",
            "display_state": "substituted",
            "case": "case-a"},
        {"subject": "b", "substitution_id": "sub-2",
            "substitution_state": "substituted",
            "display_state": "substituted",
            "case": "case-b"}]
    var o9 = Owner.new()
    check(not make(o9, "h2", "world_fortress_entries",
        "held", "degraded", 25, true, shared)["ok"],
        "silently shared substitute refused")
    var o10 = Owner.new()
    check(make(o10, "h3", "world_fortress_entries",
        "merged", "degraded", 25, true, shared)["ok"],
        "merged degraded handling acceptance exact")

    # Hazard 2: reverted displayed as original
    # refused at definition.
    var bad3 := [{
        "subject": "menu entry",
        "substitution_id": "sub-3",
        "substitution_state": "reverted",
        "display_state": "original",
        "case": "case-a"}]
    var o11 = Owner.new()
    check(not make(o11, "h4", "title_menu_entries",
        "held", "degraded", 25, false, bad3)["ok"],
        "reverted displayed original refused")

    # No-substitution explicit, never original.
    var o12 = Owner.new()
    var ns: Dictionary = o12.create_record("ns",
        "title_menu_entries", "none", "none",
        "none", "none", "none", "none", "none", 0,
        "none", "none", "none",
        "only the no-substitution row", false,
        ["player"], ["save"], [])
    check(ns["ok"] \
        and o12.present("ns") == "no_substitution",
        "no-substitution explicit")
    check(not o12.assess_eligibility("ns",
        ELIGIBILITY, true)["ok"],
        "no-substitution cannot assess")
    check(not substitute_ok(o12, "ns",
        "menu_category")["ok"],
        "no-substitution cannot substitute")

    # Definition refusals.
    var o13 = Owner.new()
    check(not make(o13, "x", "unrowed_surface")["ok"],
        "unrowed surface refused")
    make(o13, "dup", "world_fortress_entries")
    check(not make(o13, "dup",
        "world_fortress_entries")["ok"],
        "duplicate refused")
    check(not o13.create_record("bad",
        "world_fortress_entries", "case",
        "world_entry", "world_state", "equivalent",
        "invented eligibility basis", EQUIVALENCE,
        LOSS, 0, "none", REVERSION, DISPLAY, "log",
        true, ["player"], ["save"], [])["ok"],
        "unrowed eligibility at definition refused")
    check(not o13.create_record("bad2",
        "world_fortress_entries", "case",
        "world_entry", "world_state", "equivalent",
        ELIGIBILITY, EQUIVALENCE,
        "invented loss basis", 0, "none", REVERSION,
        DISPLAY, "log", true, ["player"],
        ["save"], [])["ok"],
        "invented loss at definition refused")
    check(not make(o13, "bad3",
        "world_fortress_entries", "held",
        "equivalent", 10)["ok"],
        "equivalent carrying loss refused")
    check(not make(o13, "bad4",
        "world_fortress_entries", "held",
        "degraded", 0)["ok"],
        "degraded without loss refused")
    check(not make(o13, "bad5",
        "world_fortress_entries", "none",
        "degraded", 25)["ok"],
        "lossy without degraded handling refused")
    check(not o13.create_record("bad6",
        "legends_adventure_entries", "case",
        "mode_entry", "mode_definition",
        "equivalent", ELIGIBILITY, EQUIVALENCE,
        LOSS, 0, "none", REVERSION, DISPLAY, "log",
        true, ["player"], ["save"], [])["ok"],
        "legends reversion trigger refused")

    # Roundtrip preserves reverted/degraded/
    # no-substitution; forged saves refused.
    var saved: Dictionary = o5.save_records()
    var o14 = Owner.new()
    check(o14.load_records(saved)["ok"] \
        and o14.present("v") == "reverted",
        "roundtrip preserves reverted")
    var forged: Dictionary = saved.duplicate(true)
    forged["v"]["variant"] = "original"
    check(not Owner.new().load_records(forged)["ok"],
        "forged reverted-as-original refused")
    var saved_deg: Dictionary = o6.save_records()
    var forged2: Dictionary = saved_deg.duplicate(true)
    forged2["v2"]["state"] = "degraded"
    forged2["v2"]["variant"] = "substituted"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged degraded-as-substituted refused")
    var forged3: Dictionary = saved.duplicate(true)
    forged3["v"]["loss_rule"] = "invented loss rule"
    check(not Owner.new().load_records(forged3)["ok"],
        "forged invented loss refused")
    var forged4: Dictionary = saved.duplicate(true)
    forged4["v"]["eligibility_condition"] = \
        "invented eligibility condition"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged unrowed eligibility refused")
    var saved_lg: Dictionary = o7.save_records()
    var forged5: Dictionary = saved_lg.duplicate(true)
    forged5["lg"]["state"] = "reverted"
    forged5["lg"]["variant"] = "reverted"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged legends reversion refused")
    var saved_ns: Dictionary = o12.save_records()
    var o15 = Owner.new()
    check(o15.load_records(saved_ns)["ok"] \
        and o15.present("ns") == "no_substitution",
        "roundtrip preserves no-substitution")
    var forged6: Dictionary = saved_ns.duplicate(true)
    forged6["ns"]["variant"] = "original"
    check(not Owner.new().load_records(forged6)["ok"],
        "forged no-substitution-as-original refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_46_gate fails=0")
    else:
        print("FAIL verify_prompt_1_46_gate fails=", fails)
    quit(1 if fails > 0 else 0)
