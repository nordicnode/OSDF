extends SceneTree

## Prompt 1.38 gate: core naming forms.
## Self-test only, PARTIAL naming
## VERIFY-74-01-F15-1-38-naming and 70.69.

const Owner := preload(
    "res://scripts/core_naming_record.gd")
const ASSIGN := "rowed assignment rule interim basis in words"
const TRIGGER := "rowed renaming trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        kind := "proper",
        source := "player_entered_name",
        handling := "distinguished",
        trigger := TRIGGER,
        entries: Array = []) -> Dictionary:
    return owner.create_record(rid, surface,
        "core entry", "embark_entry", source, kind,
        ASSIGN, trigger, handling, DISPLAY,
        "recorded in naming log, survives save/load",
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
        for field in ["labelled_subject",
                "label_source", "label_kind",
                "label_assignment_rule",
                "renaming_trigger",
                "label_collision_handling",
                "label_display_rule",
                "label_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.69",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed proper control on every surface;
    # seasonal surface rows no renaming trigger.
    for i in Owner.SURFACES.size():
        var surface: String = Owner.SURFACES[i]
        var rid := "ctl%d" % i
        var trigger := TRIGGER
        if surface == "seasonal_labels":
            trigger = "none"
        var made: Dictionary = make(owner, rid,
            surface, "proper", "player_entered_name",
            "distinguished", trigger)
        check(made["ok"], "control created " + surface)
        check(owner.present(rid) == "unlabelled",
            "control unlabelled first " + surface)
        var assigned: Dictionary = owner.assign_label(
            rid, "player_entered_name", "proper",
            "Firsthome")
        check(assigned["ok"]
            and owner.present(rid) == "proper",
            "control proper " + surface)
    check(not make(owner, "ctl0", "mode_labels")["ok"],
        "duplicate refused")
    check(not make(owner, "bad-surface",
        "unrowed_surface")["ok"],
        "unrowed surface refused")

    # Hazard 1: shared displayed label, subjects
    # differ, menu naming only the shared label.
    var hazard: Dictionary = make(owner, "hazard1",
        "embark_labels", "proper",
        "player_entered_name", "distinguished",
        TRIGGER, [
            {"subject": "entry-a", "label": "Home"},
            {"subject": "entry-b", "label": "Home"},
        ])
    check(not hazard["ok"],
        "shared displayed label hazard refused")
    var distinguished: Dictionary = make(owner,
        "dist-ok", "embark_labels", "proper",
        "player_entered_name", "distinguished",
        TRIGGER, [
            {"subject": "entry-a", "label": "Home",
                "display_label": "Home (entry-a)"},
            {"subject": "entry-b", "label": "Home",
                "display_label": "Home (entry-b)"},
        ])
    check(distinguished["ok"],
        "distinguished display forms accepted")
    var merged: Dictionary = make(owner, "merged-ok",
        "embark_labels", "proper",
        "player_entered_name", "merged", TRIGGER, [
            {"subject": "entry-a", "label": "Home"},
            {"subject": "entry-b", "label": "Home"},
        ])
    check(merged["ok"],
        "merged colliding entries rowed accepted")

    # Unrowed source, descriptive contrary, generic
    # as proper.
    check(make(owner, "src", "caravan_labels")["ok"],
        "source record created")
    check(not owner.assign_label("src",
        "generated_descriptor", "proper",
        "Wagons")["ok"],
        "unrowed source refused")
    check(not owner.assign_label("src",
        "player_entered_name", "descriptive",
        "Wagons")["ok"],
        "descriptive invented contrary refused")
    check(not owner.assign_label("src",
        "player_entered_name", "generic",
        "Wagons")["ok"],
        "generic contrary to proper row refused")
    check(owner.present("src") == "unlabelled",
        "refused assigns leave unlabelled")

    # Kinds exact where rowed.
    check(make(owner, "generic", "title_and_menu_headings",
        "generic", "fixed_interface_string")["ok"],
        "generic created")
    check(owner.assign_label("generic",
        "fixed_interface_string", "generic",
        "Create New World")["ok"]
        and owner.present("generic") == "generic",
        "generic exact, never proper")
    check(make(owner, "descriptive", "caravan_labels",
        "descriptive", "generated_descriptor")["ok"],
        "descriptive created")
    check(owner.assign_label("descriptive",
        "generated_descriptor", "descriptive",
        "the autumn caravan")["ok"]
        and owner.present("descriptive") == "descriptive",
        "descriptive exact")
    check(make(owner, "numeric", "core_status_headings",
        "numeric", "numeric_identifier")["ok"],
        "numeric created")
    check(not owner.assign_label("numeric",
        "numeric_identifier", "numeric",
        "many")["ok"],
        "numeric non-number refused")
    check(owner.assign_label("numeric",
        "numeric_identifier", "numeric", "1504")["ok"]
        and owner.present("numeric") == "numeric",
        "numeric exact")
    check(not make(owner, "bad-kind",
        "caravan_labels", "descriptive",
        "fixed_interface_string")["ok"],
        "descriptive from fixed string refused at definition")

    # Rename only on rowed trigger, kind kept.
    check(not owner.rename("ctl3",
        "unrowed trigger", "Newhome", "proper")["ok"],
        "rename without rowed trigger refused")
    check(not owner.rename("ctl3", TRIGGER,
        "the fortress", "generic")["ok"],
        "renamed proper reverting generic refused")
    check(owner.rename("ctl3", TRIGGER,
        "Newhome", "proper")["ok"]
        and owner.present("ctl3") == "renamed",
        "renamed exact, distinct from proper")
    check(not owner.rename("ctl2", TRIGGER,
        "Spring", "proper")["ok"],
        "seasonal rename refused")

    # Collision handlings, colliding never
    # unlabelled.
    for handling in ["held", "returned",
            "distinguished", "merged", "released",
            "left_unlabelled"]:
        var rid: String = "coll-" + handling
        check(make(owner, rid, "embark_labels",
            "proper", "player_entered_name",
            handling)["ok"],
            "collision record " + handling)
        owner.assign_label(rid, "player_entered_name",
            "proper", "Home")
        var hit: Dictionary = owner.collide(rid,
            "other entry", "Home")
        check(hit["ok"]
            and owner.present(rid) == "colliding"
            and hit["outcome"] == handling,
            "colliding " + handling)
        if handling == "distinguished":
            check(owner.display_label(rid)
                == "Home (core entry)",
                "distinguished display form")
    check(not owner.collide("generic", "other",
        "Different")["ok"],
        "non-shared label not colliding")
    check(make(owner, "mode-coll", "mode_labels")["ok"],
        "mode record created")
    owner.assign_label("mode-coll",
        "player_entered_name", "proper", "Fortress")
    check(not owner.collide("mode-coll", "other",
        "Fortress")["ok"],
        "colliding mode labels refused")

    # No-label explicit, never unlabelled.
    var nolabel: Dictionary = owner.create_record(
        "nolabel", "core_status_headings", "", "none",
        "none", "none", "none", "none", "none",
        "none", "no label record", ["player"],
        ["save", "load"], [])
    check(nolabel["ok"]
        and owner.present("nolabel") == "no_label",
        "no-label explicit")
    check(not owner.assign_label("nolabel", "none",
        "none", "Label")["ok"],
        "no-label cannot take label")

    # Save/load roundtrip preserves renamed proper
    # and colliding; forged saves refused (hazard 2).
    var saved: Dictionary = owner.save_records()
    var owner2 = Owner.new()
    check(owner2.load_records(saved)["ok"],
        "roundtrip load")
    check(owner2.present("ctl3") == "renamed",
        "renamed survives reload, kind proper kept")
    check(owner2.present("coll-held") == "colliding",
        "colliding survives reload")
    check(owner2.present("nolabel") == "no_label",
        "no-label survives reload")

    var forged: Dictionary = saved.duplicate(true)
    forged["ctl3"]["label_kind_after_rename"] = "generic"
    forged["ctl3"]["label"] = "the fortress"
    check(not Owner.new().load_records(forged)["ok"],
        "hazard 2 forged generic revert after reload refused")
    forged = saved.duplicate(true)
    forged["coll-held"]["variant"] = "unlabelled"
    check(not Owner.new().load_records(forged)["ok"],
        "forged colliding as unlabelled refused")
    forged = saved.duplicate(true)
    forged["ctl3"]["variant"] = "proper"
    check(not Owner.new().load_records(forged)["ok"],
        "forged renamed as proper refused")
    forged = saved.duplicate(true)
    forged["nolabel"]["variant"] = "unlabelled"
    check(not Owner.new().load_records(forged)["ok"],
        "forged no-label as unlabelled refused")
    forged = saved.duplicate(true)
    forged["descriptive"]["source"] = \
        "fixed_interface_string"
    check(not Owner.new().load_records(forged)["ok"],
        "forged descriptive contrary refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.38 naming gate fails=0")
    else:
        print("FAIL prompt 1.38 naming gate fails=", fails)
    quit(1 if fails > 0 else 0)
