extends SceneTree

## Prompt 1.39 gate: core classification forms.
## Self-test only, PARTIAL naming
## VERIFY-75-01-F15-1-39-classification and 70.70.

const Owner := preload(
    "res://scripts/core_classification_record.gd")
const ASSIGN := "rowed assignment rule interim basis in words"
const TRIGGER := "rowed reclassification trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "title_entry": "core_record",
    "mode_selection": "game_mode_entry",
    "world_entry": "world_entry",
    "fortress_entry": "fortress_entry",
    "core_option_list": "option_entry",
    "start_flow_entry": "core_record",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        kind := "single",
        source := "player_selection",
        handling := "held",
        trigger := TRIGGER,
        entries: Array = []) -> Dictionary:
    return owner.create_record(rid, surface,
        "core entry",
        String(SUBJECT_KINDS.get(surface, "core_record")),
        source,
        kind, ASSIGN, trigger, handling, DISPLAY,
        "recorded in classification log, survives save/load",
        ["player"], ["save", "load", "transfer"],
        entries)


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
        for field in ["classified_subject",
                "class_source", "class_kind",
                "class_assignment_rule",
                "reclassification_trigger",
                "overlapping_class_handling",
                "class_display_rule",
                "class_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.70",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed single control on every surface;
    # title surface rows no reclassification trigger.
    for i in Owner.SURFACES.size():
        var surface: String = Owner.SURFACES[i]
        var rid := "ctl%d" % i
        var trigger := TRIGGER
        if surface == "title_entry":
            trigger = "none"
        var made: Dictionary = make(owner, rid,
            surface, "single", "player_selection",
            "held", trigger)
        check(made["ok"], "control created " + surface)
        check(owner.present(rid) == "unclassified"
            and not owner.is_classified(rid),
            "control unclassified first " + surface)
        var assigned: Dictionary = owner.assign_classes(
            rid, "player_selection", "single",
            ["fortress"])
        check(assigned["ok"]
            and owner.present(rid) == "single"
            and owner.is_classified(rid),
            "control single classified " + surface)
    check(not make(owner, "ctl0", "mode_selection")["ok"],
        "duplicate refused")
    check(not make(owner, "bad-surface",
        "unrowed_surface")["ok"],
        "unrowed surface refused")
    check(not make(owner, "mode-multi",
        "mode_selection", "multiple")["ok"],
        "multiple mode classes refused")

    # Hazard 1: invented single display for a
    # multiple subject, overlapping subject silently
    # sharing that class.
    var hazard: Dictionary = make(owner, "hazard1",
        "fortress_entry", "multiple",
        "generated_world_state", "held", TRIGGER, [
            {"subject": "entry-a",
                "classes": ["fortress", "legends"],
                "display_class": "fortress"},
            {"subject": "entry-b",
                "classes": ["fortress"],
                "display_class": "fortress"},
        ])
    check(not hazard["ok"],
        "invented single display plus silent share hazard refused")
    var shared: Dictionary = make(owner, "hazard1b",
        "fortress_entry", "multiple",
        "generated_world_state", "held", TRIGGER, [
            {"subject": "entry-a",
                "classes": ["fortress", "legends"],
                "display_class": "fortress+legends"},
            {"subject": "entry-b",
                "classes": ["fortress"],
                "display_class": "fortress"},
        ])
    check(not shared["ok"],
        "silently shared class refused")
    var merged: Dictionary = make(owner, "merged-ok",
        "fortress_entry", "multiple",
        "generated_world_state", "merged", TRIGGER, [
            {"subject": "entry-a",
                "classes": ["fortress", "legends"],
                "display_class": "fortress+legends"},
            {"subject": "entry-b",
                "classes": ["fortress"],
                "display_class": "fortress"},
        ])
    check(merged["ok"],
        "merged overlapping entries rowed accepted")

    # Multiple exact, never single; unrowed source
    # and excluded contrary refused.
    check(make(owner, "multi", "world_entry",
        "multiple", "generated_world_state")["ok"],
        "multiple created")
    check(not owner.assign_classes("multi",
        "saved_state", "multiple",
        ["world", "fortress"])["ok"],
        "unrowed source refused")
    check(not owner.assign_classes("multi",
        "generated_world_state", "single",
        ["world"])["ok"],
        "multiple presented as invented single refused")
    check(not owner.assign_classes("multi",
        "generated_world_state", "excluded",
        ["world"])["ok"],
        "excluded invented contrary refused")
    check(not owner.assign_classes("multi",
        "generated_world_state", "multiple",
        ["world"])["ok"],
        "multiple count contrary refused")
    check(owner.assign_classes("multi",
        "generated_world_state", "multiple",
        ["world", "fortress"])["ok"]
        and owner.present("multi") == "multiple",
        "multiple exact")

    # Overlapping kind and excluded kind exact.
    check(make(owner, "over-kind", "world_entry",
        "overlapping", "saved_state", "merged")["ok"],
        "overlapping kind created")
    check(owner.assign_classes("over-kind",
        "saved_state", "overlapping",
        ["world", "legends"])["ok"]
        and owner.present("over-kind") == "overlapping",
        "overlapping kind exact")
    check(make(owner, "excluded", "core_option_list",
        "excluded", "default_setting", "excluded")["ok"],
        "excluded created")
    check(owner.assign_classes("excluded",
        "default_setting", "excluded",
        ["arena"])["ok"]
        and owner.present("excluded") == "excluded",
        "excluded exact where rowed")

    # Reclassify only on rowed trigger; former
    # recorded, reclassified distinct from single.
    check(not owner.reclassify("ctl3",
        "unrowed trigger", ["legends"])["ok"],
        "reclassify without rowed trigger refused")
    check(not owner.reclassify("ctl3", TRIGGER,
        ["fortress"])["ok"],
        "reclassify to same class refused")
    check(owner.reclassify("ctl3", TRIGGER,
        ["legends"])["ok"]
        and owner.present("ctl3") == "reclassified"
        and owner.classes_of("ctl3") == ["legends"],
        "reclassified exact, distinct from single")
    check(not owner.reclassify("ctl0", TRIGGER,
        ["legends"])["ok"],
        "title reclassification refused")

    # Overlap handlings, overlapping never
    # unclassified; second unresolved overlap is
    # ambiguous.
    for handling in ["held", "returned", "merged",
            "released", "excluded",
            "left_unclassified"]:
        var rid: String = "over-" + handling
        check(make(owner, rid, "fortress_entry",
            "single", "player_selection",
            handling)["ok"],
            "overlap record " + handling)
        owner.assign_classes(rid, "player_selection",
            "single", ["fortress"])
        var hit: Dictionary = owner.overlap(rid,
            "other entry", "fortress")
        var expected := "overlapping"
        if handling == "excluded":
            expected = "excluded"
        check(hit["ok"]
            and owner.present(rid) == expected
            and hit["outcome"] == handling,
            "overlapping " + handling)
    check(owner.overlap("over-held", "third entry",
        "fortress")["ok"]
        and owner.present("over-held") == "ambiguous",
        "second unresolved overlap ambiguous")
    check(not owner.overlap("multi", "other",
        "arena")["ok"],
        "non-shared class not overlapping")
    check(not owner.overlap("ctl1", "other",
        "fortress")["ok"],
        "overlapping mode classes refused")

    # No-class explicit, never unclassified.
    var noclass: Dictionary = owner.create_record(
        "noclass", "core_option_list", "", "none",
        "none", "none", "none", "none", "none",
        "none", "no class record", ["player"],
        ["save", "load"], [])
    check(noclass["ok"]
        and owner.present("noclass") == "no_class",
        "no-class explicit")
    check(not owner.assign_classes("noclass", "none",
        "none", ["fortress"])["ok"],
        "no-class cannot take a class")

    # Save/load roundtrip preserves reclassified,
    # overlapping, ambiguous, excluded, no-class;
    # forged saves refused (hazard 2).
    var saved: Dictionary = owner.save_records()
    var owner2 = Owner.new()
    check(owner2.load_records(saved)["ok"],
        "roundtrip load")
    check(owner2.present("ctl3") == "reclassified"
        and owner2.classes_of("ctl3") == ["legends"],
        "reclassified survives reload, former not restored")
    check(owner2.present("over-merged") == "overlapping",
        "overlapping survives reload")
    check(owner2.present("over-held") == "ambiguous",
        "ambiguous survives reload")
    check(owner2.present("excluded") == "excluded",
        "excluded survives reload")
    check(owner2.present("noclass") == "no_class",
        "no-class survives reload")

    var forged: Dictionary = saved.duplicate(true)
    forged["ctl3"]["classes"] = ["fortress"]
    check(not Owner.new().load_records(forged)["ok"],
        "hazard 2 forged former-class revert after reload refused")
    forged = saved.duplicate(true)
    forged["ctl3"]["variant"] = "single"
    check(not Owner.new().load_records(forged)["ok"],
        "forged reclassified as single refused")
    forged = saved.duplicate(true)
    forged["over-merged"]["variant"] = "unclassified"
    check(not Owner.new().load_records(forged)["ok"],
        "forged overlapping as unclassified refused")
    forged = saved.duplicate(true)
    forged["noclass"]["variant"] = "unclassified"
    check(not Owner.new().load_records(forged)["ok"],
        "forged no-class as unclassified refused")
    forged = saved.duplicate(true)
    forged["multi"]["kind"] = "excluded"
    check(not Owner.new().load_records(forged)["ok"],
        "forged excluded invented contrary refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.39 classification gate fails=0")
    else:
        print("FAIL prompt 1.39 classification gate fails=", fails)
    quit(1 if fails > 0 else 0)
