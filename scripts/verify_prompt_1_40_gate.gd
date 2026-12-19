extends SceneTree

## Prompt 1.40 gate: core scope forms.
## Self-test only, PARTIAL naming
## VERIFY-76-01-F15-1-40-scope and 70.71.

const Owner := preload(
    "res://scripts/core_scope_record.gd")
const INCLUDE := "rowed inclusion rule interim basis in words"
const EXCLUDE := "rowed exclusion rule interim basis in words"
const TRIGGER := "rowed scope-change trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "main_menu_entries": "menu_entry",
    "mode_selection_entries": "mode_entry",
    "setup_entries": "setup_entry",
    "options_entries": "option_entry",
    "continue_and_quit_entries": "standing_core_entry",
}
const SOURCES := {
    "main_menu_entries": "menu_definition",
    "mode_selection_entries": "mode_selection",
    "setup_entries": "setup_state",
    "options_entries": "options_state",
    "continue_and_quit_entries": "menu_definition",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        kind := "global", handling := "",
        trigger := TRIGGER,
        entries: Array = []) -> Dictionary:
    var use_handling := handling
    if use_handling == "":
        use_handling = "held"
        if surface == "mode_selection_entries" \
                or surface == "continue_and_quit_entries":
            use_handling = "left_unscoped"
    return owner.create_record(rid, surface,
        "core entry",
        String(SUBJECT_KINDS.get(surface,
            "standing_core_entry")),
        String(SOURCES.get(surface, "menu_definition")),
        kind, INCLUDE, EXCLUDE, trigger, use_handling,
        DISPLAY,
        "recorded in scope log, survives save/load",
        ["player"], ["save", "load", "transfer"],
        entries)


func source_of(surface: String) -> String:
    return String(SOURCES[surface])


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
        for field in ["scoped_subject", "scope_source",
                "scope_kind", "inclusion_rule",
                "exclusion_rule", "scope_change_trigger",
                "nested_scope_handling",
                "scope_display_rule", "scope_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.71",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed global control on every surface.
    for i in Owner.SURFACES.size():
        var surface: String = Owner.SURFACES[i]
        var rid := "ctl%d" % i
        var made: Dictionary = make(owner, rid, surface)
        check(made["ok"], "control created " + surface)
        check(owner.present(rid) == "unscoped"
            and not owner.is_scoped(rid),
            "control unscoped first " + surface)
        var applied: Dictionary = owner.apply_scope(
            rid, source_of(surface), "global",
            "core-global")
        check(applied["ok"]
            and owner.present(rid) == "global"
            and owner.is_scoped(rid),
            "control global scoped " + surface)
    check(not make(owner, "ctl0",
        "mode_selection_entries")["ok"],
        "duplicate refused")
    check(not make(owner, "bad-surface",
        "unrowed_surface")["ok"],
        "unrowed surface refused")
    check(not make(owner, "mode-nested",
        "mode_selection_entries", "global",
        "held")["ok"],
        "nested mode scope refused at definition")

    # Hazard 1: conditional displayed as global while
    # a second entry silently inherits that scope.
    var hazard: Dictionary = make(owner, "hazard1",
        "options_entries", "conditional", "held",
        TRIGGER, [
            {"subject": "entry-a",
                "scope_id": "core-global",
                "scope_kind": "conditional",
                "display_kind": "global"},
            {"subject": "entry-b",
                "scope_id": "core-global",
                "scope_kind": "global",
                "display_kind": "global"},
        ])
    check(not hazard["ok"],
        "conditional as global plus silent inheritance hazard refused")
    var shared: Dictionary = make(owner, "hazard1b",
        "options_entries", "conditional", "held",
        TRIGGER, [
            {"subject": "entry-a",
                "scope_id": "core-global",
                "scope_kind": "conditional",
                "display_kind": "conditional"},
            {"subject": "entry-b",
                "scope_id": "core-global",
                "scope_kind": "global",
                "display_kind": "global"},
        ])
    check(not shared["ok"],
        "silently inherited scope refused")
    var merged: Dictionary = make(owner, "merged-ok",
        "options_entries", "conditional", "merged",
        TRIGGER, [
            {"subject": "entry-a",
                "scope_id": "core-global",
                "scope_kind": "conditional",
                "display_kind": "conditional"},
            {"subject": "entry-b",
                "scope_id": "core-global",
                "scope_kind": "global",
                "display_kind": "global"},
        ])
    check(merged["ok"],
        "merged nested entries rowed accepted")

    # Conditional exact, never global; unrowed source
    # and excluded contrary refused. Local exact.
    check(make(owner, "cond", "setup_entries",
        "conditional")["ok"], "conditional created")
    check(not owner.apply_scope("cond",
        "options_state", "conditional",
        "setup-conditional")["ok"],
        "unrowed source refused")
    check(not owner.apply_scope("cond", "setup_state",
        "global", "core-global")["ok"],
        "conditional presented as global refused")
    check(not owner.apply_scope("cond", "setup_state",
        "excluded", "setup-excluded")["ok"],
        "excluded invented contrary refused")
    check(owner.apply_scope("cond", "setup_state",
        "conditional", "setup-conditional")["ok"]
        and owner.present("cond") == "conditional",
        "conditional exact")
    check(make(owner, "local", "setup_entries",
        "local")["ok"]
        and owner.apply_scope("local", "setup_state",
            "local", "setup-local")["ok"]
        and owner.present("local") == "local",
        "local exact, distinct from conditional")

    # Included and excluded only on rowed rules;
    # excluded kind exact where rowed.
    check(not owner.include("cond",
        "unrowed inclusion rule")["ok"],
        "include without rowed rule refused")
    check(owner.include("cond", INCLUDE)["ok"]
        and owner.present("cond") == "included",
        "included exact, distinct from conditional")
    check(not owner.exclude("cond",
        "unrowed exclusion rule")["ok"],
        "excluded invented contrary refused")
    check(owner.exclude("cond", EXCLUDE)["ok"]
        and owner.present("cond") == "excluded",
        "excluded exact on rowed rule")
    check(make(owner, "excluded-kind",
        "options_entries", "excluded")["ok"]
        and owner.apply_scope("excluded-kind",
            "options_state", "excluded",
            "options-excluded")["ok"]
        and owner.present("excluded-kind") == "excluded",
        "excluded kind exact where rowed")
    check(not owner.include("excluded-kind",
        INCLUDE)["ok"],
        "excluded kind cannot be included")

    # Scope change only on rowed trigger; former
    # recorded, new scope distinct from earlier.
    check(not owner.change_scope("ctl2",
        "unrowed trigger", "local",
        "setup-local")["ok"],
        "scope change without rowed trigger refused")
    check(not owner.change_scope("ctl2", TRIGGER,
        "global", "core-global")["ok"],
        "scope change to same scope refused")
    check(owner.change_scope("ctl2", TRIGGER,
        "conditional", "setup-conditional")["ok"]
        and owner.present("ctl2") == "conditional"
        and owner.scope_of("ctl2")["scope_id"]
            == "setup-conditional",
        "scope-changed exact")

    # Nested handlings, nested never unscoped; second
    # unresolved nest is ambiguous.
    for handling in ["held", "returned",
            "prioritised", "merged", "released",
            "left_unscoped"]:
        var rid: String = "nest-" + handling
        check(make(owner, rid, "options_entries",
            "local", handling)["ok"],
            "nest record " + handling)
        owner.apply_scope(rid, "options_state",
            "local", "options-local")
        var hit: Dictionary = owner.nest(rid,
            "outer entry", "core-global")
        check(hit["ok"]
            and owner.present(rid) == "nested"
            and hit["outcome"] == handling,
            "nested " + handling)
    check(owner.nest("nest-held", "third entry",
        "setup-local")["ok"]
        and owner.present("nest-held") == "ambiguous",
        "second unresolved nest ambiguous")
    check(not owner.nest("ctl1", "outer entry",
        "core-global")["ok"],
        "nested mode scope refused")
    check(not owner.nest("ctl4", "outer entry",
        "core-global")["ok"],
        "nested continue/quit scope refused")

    # No-scope explicit, never unscoped.
    var noscope: Dictionary = owner.create_record(
        "noscope", "options_entries", "", "none",
        "none", "none", "none", "none", "none",
        "none", "none", "no scope record", ["player"],
        ["save", "load"], [])
    check(noscope["ok"]
        and owner.present("noscope") == "no_scope",
        "no-scope explicit")
    check(not owner.apply_scope("noscope", "none",
        "none", "core-global")["ok"],
        "no-scope cannot take a scope")

    # Save/load roundtrip preserves scope-changed,
    # nested, ambiguous, excluded, no-scope; forged
    # saves refused (hazard 2).
    var saved: Dictionary = owner.save_records()
    var owner2 = Owner.new()
    check(owner2.load_records(saved)["ok"],
        "roundtrip load")
    check(owner2.present("ctl2") == "conditional"
        and owner2.scope_of("ctl2")["scope_id"]
            == "setup-conditional",
        "scope-changed survives reload, earlier not restored")
    check(owner2.present("nest-merged") == "nested",
        "nested survives reload")
    check(owner2.present("nest-held") == "ambiguous",
        "ambiguous survives reload")
    check(owner2.present("cond") == "excluded",
        "excluded survives reload")
    check(owner2.present("noscope") == "no_scope",
        "no-scope survives reload")

    var forged: Dictionary = saved.duplicate(true)
    forged["ctl2"]["kind"] = "global"
    forged["ctl2"]["scope_id"] = "core-global"
    check(not Owner.new().load_records(forged)["ok"],
        "hazard 2 forged earlier-scope revert after reload refused")
    forged = saved.duplicate(true)
    forged["ctl2"]["variant"] = "global"
    check(not Owner.new().load_records(forged)["ok"],
        "forged conditional as global refused")
    forged = saved.duplicate(true)
    forged["nest-merged"]["variant"] = "unscoped"
    check(not Owner.new().load_records(forged)["ok"],
        "forged nested as unscoped refused")
    forged = saved.duplicate(true)
    forged["noscope"]["variant"] = "unscoped"
    check(not Owner.new().load_records(forged)["ok"],
        "forged no-scope as unscoped refused")
    forged = saved.duplicate(true)
    forged["local"]["kind"] = "excluded"
    check(not Owner.new().load_records(forged)["ok"],
        "forged excluded invented contrary refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.40 scope gate fails=0")
    else:
        print("FAIL prompt 1.40 scope gate fails=", fails)
    quit(1 if fails > 0 else 0)
