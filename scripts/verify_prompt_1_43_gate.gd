extends SceneTree

## Prompt 1.43 gate: core exception forms.
## Self-test only, PARTIAL naming
## VERIFY-79-01-F15-1-43-exception and 70.74.

const Owner := preload(
    "res://scripts/core_exception_record.gd")
const CONDITION := "rowed applicability condition interim basis in words"
const PRECEDENCE := "rowed precedence over general rule interim basis in words"
const EXPIRY := "rowed expiry trigger interim basis in words"
const REVOKE := "rowed revocation trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "embark_world_records": "core_rule_case",
    "fortress_site_lists": "mode_entry",
    "calendar_season_displays": "session_case",
    "save_load_menus": "session_case",
    "core_option_init_settings": "global_setting_case",
}
const SOURCES := {
    "embark_world_records": "rowed_core_definition",
    "fortress_site_lists": "rowed_mode_category",
    "calendar_season_displays": "rowed_session_category",
    "save_load_menus": "rowed_session_category",
    "core_option_init_settings": "rowed_global_state",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "held", kind := "exempting",
        suspension_rowed := false,
        entries: Array = []) -> Dictionary:
    var revoke_trigger := REVOKE
    if surface in ["embark_world_records",
            "calendar_season_displays"]:
        revoke_trigger = "none"
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "core_rule_case")),
        String(SOURCES.get(surface,
            "rowed_core_definition")),
        kind, CONDITION, PRECEDENCE, EXPIRY,
        revoke_trigger, handling, DISPLAY,
        "recorded in exception log, survives save/load",
        suspension_rowed, ["player"],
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
        for field in ["excepted_subject",
                "exception_source", "exception_kind",
                "applicability_condition",
                "precedence_over_general_rule",
                "expiry_or_revocation_trigger",
                "conflict_handling",
                "exception_display_rule",
                "exception_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.74",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed excepted control on every surface.
    for i in Owner.SURFACES.size():
        var surface: String = Owner.SURFACES[i]
        var rid := "ctl%d" % i
        var made: Dictionary = make(owner, rid, surface)
        check(made["ok"], "control created " + surface)
        check(owner.present(rid) == "general"
            and not owner.is_excepted(rid),
            "control general first " + surface)
        check(owner.grant(rid,
            String(SOURCES[surface]))["ok"]
            and owner.present(rid) == "excepted",
            "control excepted " + surface)
    check(not make(owner, "ctl0",
        "embark_world_records")["ok"],
        "duplicate refused")
    check(not make(owner, "bad-surface",
        "unrowed_surface")["ok"],
        "unrowed surface refused")

    # Hazard 1: live exemption displayed for a case
    # whose rowed exception expired while a second
    # case silently shares that exception.
    var hazard: Dictionary = make(owner, "hazard1",
        "fortress_site_lists", "held", "exempting",
        false, [
            {"subject": "case-a",
                "exception_id": "shared-exception",
                "exception_state": "expired",
                "display_state": "exempt",
                "case": "fortress-a"},
            {"subject": "case-b",
                "exception_id": "shared-exception",
                "exception_state": "exempt",
                "display_state": "exempt",
                "case": "fortress-b"},
        ])
    check(not hazard["ok"],
        "live over expired plus silent second case hazard refused")
    var shared: Dictionary = make(owner, "hazard1b",
        "fortress_site_lists", "held", "exempting",
        false, [
            {"subject": "case-a",
                "exception_id": "shared-exception",
                "exception_state": "exempt",
                "display_state": "exempt",
                "case": "fortress-a"},
            {"subject": "case-b",
                "exception_id": "shared-exception",
                "exception_state": "exempt",
                "display_state": "exempt",
                "case": "fortress-b"},
        ])
    check(not shared["ok"],
        "silently shared exception refused")
    var merged: Dictionary = make(owner, "merged-ok",
        "fortress_site_lists", "merged", "exempting",
        false, [
            {"subject": "case-a",
                "exception_id": "shared-exception",
                "exception_state": "exempt",
                "display_state": "exempt",
                "case": "fortress-a"},
            {"subject": "case-b",
                "exception_id": "shared-exception",
                "exception_state": "exempt",
                "display_state": "exempt",
                "case": "fortress-b"},
        ])
    check(merged["ok"],
        "merged conflict handling entries rowed accepted")

    # Unrowed source/trigger/precedence refused;
    # exempt exact where condition holds.
    check(make(owner, "exempt1",
        "embark_world_records")["ok"],
        "exempt record created")
    check(not owner.grant("exempt1",
        "rowed_global_state")["ok"],
        "unrowed exception source refused")
    check(owner.grant("exempt1",
        "rowed_core_definition")["ok"]
        and owner.present("exempt1") == "excepted",
        "excepted exact, distinct from exempt")
    check(not owner.apply_exception("exempt1",
        "unrowed trigger", PRECEDENCE, true)["ok"],
        "overridden by unrowed trigger refused")
    check(not owner.apply_exception("exempt1",
        CONDITION, "invented precedence", true)["ok"],
        "precedence invented contrary refused")
    check(owner.apply_exception("exempt1",
        CONDITION, PRECEDENCE, true)["ok"]
        and owner.present("exempt1") == "exempt",
        "exempt exact, distinct from conditional")

    # Conditional exact on condition failure and
    # where conditional kind is rowed; expiry
    # replaces conditional.
    check(make(owner, "cond1",
        "fortress_site_lists", "held",
        "conditional")["ok"],
        "conditional record created")
    owner.grant("cond1", "rowed_mode_category")
    var failed: Dictionary = owner.apply_exception(
        "cond1", CONDITION, PRECEDENCE, false)
    check(failed["ok"]
        and owner.present("cond1") == "conditional"
        and failed["outcome"] == "held",
        "condition failure conditional exact")
    check(owner.apply_exception("cond1",
        CONDITION, PRECEDENCE, true)["ok"]
        and owner.present("cond1") == "conditional",
        "conditional kind exact, distinct from general")

    # Overridden exact; all conflict handlings
    # exact on condition failure.
    check(make(owner, "over1",
        "save_load_menus", "prioritised",
        "overriding")["ok"],
        "overriding record created")
    owner.grant("over1", "rowed_session_category")
    check(owner.apply_exception("over1",
        CONDITION, PRECEDENCE, true)["ok"]
        and owner.present("over1") == "overridden",
        "overridden exact, apart from conditional")
    for handling in ["held", "returned",
            "prioritised", "merged", "released",
            "left_general"]:
        var rid: String = "conflict-" + handling
        check(make(owner, rid,
            "fortress_site_lists", handling,
            "conditional")["ok"],
            "conflict record " + handling)
        owner.grant(rid, "rowed_mode_category")
        var hit: Dictionary = owner.apply_exception(
            rid, CONDITION, PRECEDENCE, false)
        check(hit["ok"]
            and owner.present(rid) == "conditional"
            and hit["outcome"] == handling,
            "conflict handling " + handling)

    # Suspended only where rowed; hazard 2 refused
    # where no suspension was rowed.
    check(make(owner, "susp1",
        "save_load_menus", "held", "suspending",
        true)["ok"], "suspending record created")
    owner.grant("susp1", "rowed_session_category")
    check(owner.apply_exception("susp1",
        CONDITION, PRECEDENCE, true)["ok"]
        and owner.present("susp1") == "suspended",
        "suspended where rowed exact")
    check(make(owner, "susp2",
        "save_load_menus")["ok"],
        "no-suspension record created")
    owner.grant("susp2", "rowed_session_category")
    check(not owner.suspend("susp2", CONDITION)["ok"]
        and owner.present("susp2") == "excepted",
        "hazard 2 suspension without rowed suspension refused")
    check(not make(owner, "susp3",
        "save_load_menus", "held", "suspending",
        false)["ok"],
        "suspending kind without rowed suspension refused")

    # Expired exact, apart from live/revoked;
    # unrowed expiry trigger refused.
    check(not owner.expire("cond1",
        "unrowed expiry trigger")["ok"],
        "unrowed expiry trigger refused")
    check(owner.expire("cond1", EXPIRY)["ok"]
        and owner.present("cond1") == "expired",
        "expired replaces conditional exact")
    check(not owner.apply_exception("cond1",
        CONDITION, PRECEDENCE, true)["ok"],
        "expired as live refused")
    check(not owner.revoke("cond1", REVOKE)["ok"],
        "expired as revoked refused")

    # Revoked exact, apart from suspended/expired;
    # embark/calendar revocation refused.
    check(make(owner, "revoke1",
        "core_option_init_settings")["ok"],
        "revoke record created")
    owner.grant("revoke1", "rowed_global_state")
    owner.apply_exception("revoke1",
        CONDITION, PRECEDENCE, true)
    check(not owner.revoke("revoke1",
        "unrowed revocation trigger")["ok"],
        "unrowed revocation trigger refused")
    check(owner.revoke("revoke1", REVOKE)["ok"]
        and owner.present("revoke1") == "revoked",
        "revoked exact, distinct from suspended")
    check(not owner.suspend("revoke1", CONDITION)["ok"],
        "revoked as suspended refused")
    check(not owner.revoke("ctl0", REVOKE)["ok"],
        "revoked embark/world exception refused")
    check(not owner.revoke("ctl2", REVOKE)["ok"],
        "revoked calendar/season exception refused")

    # No-exception explicit, never general.
    var noexc: Dictionary = owner.create_record(
        "noexc", "core_option_init_settings", "",
        "none", "none", "none", "none", "none",
        "none", "none", "none", "none",
        "no exception record", false, ["player"],
        ["save", "load"], [])
    check(noexc["ok"]
        and owner.present("noexc") == "no_exception",
        "no-exception explicit")
    check(not owner.grant("noexc", "none")["ok"],
        "no-exception cannot grant")

    # Save/load roundtrip preserves general,
    # excepted, exempt, conditional, overridden,
    # suspended, expired, revoked, no-exception;
    # forged saves refused.
    check(make(owner, "general1",
        "embark_world_records")["ok"],
        "general reload record created")
    check(make(owner, "cond2",
        "fortress_site_lists", "held",
        "conditional")["ok"],
        "conditional reload record created")
    owner.grant("cond2", "rowed_mode_category")
    owner.apply_exception("cond2",
        CONDITION, PRECEDENCE, false)
    var saved: Dictionary = owner.save_records()
    var owner2 = Owner.new()
    check(owner2.load_records(saved)["ok"],
        "roundtrip load")
    check(owner2.present("general1") == "general",
        "general survives reload")
    check(owner2.present("ctl0") == "excepted",
        "excepted survives reload")
    check(owner2.present("exempt1") == "exempt",
        "exempt survives reload")
    check(owner2.present("cond2") == "conditional",
        "conditional survives reload")
    check(owner2.present("over1") == "overridden",
        "overridden survives reload")
    check(owner2.present("susp1") == "suspended",
        "suspended survives reload")
    check(owner2.present("cond1") == "expired",
        "expired survives reload, not live")
    check(owner2.present("revoke1") == "revoked",
        "revoked survives reload, not suspended")
    check(owner2.present("noexc") == "no_exception",
        "no-exception survives reload")

    var forged: Dictionary = saved.duplicate(true)
    forged["revoke1"]["suspended"] = true
    forged["revoke1"]["variant"] = "suspended"
    check(not Owner.new().load_records(forged)["ok"],
        "hazard 2 forged revoked as suspended after reload refused")
    forged = saved.duplicate(true)
    forged["cond1"]["variant"] = "exempt"
    check(not Owner.new().load_records(forged)["ok"],
        "forged expired as live refused")
    forged = saved.duplicate(true)
    forged["noexc"]["variant"] = "general"
    check(not Owner.new().load_records(forged)["ok"],
        "forged no-exception as general refused")
    forged = saved.duplicate(true)
    forged["exempt1"]["precedence"] = "invented precedence"
    check(not Owner.new().load_records(forged)["ok"],
        "forged precedence invented contrary refused")
    forged = saved.duplicate(true)
    forged["ctl0"]["revoked"] = true
    forged["ctl0"]["variant"] = "revoked"
    check(not Owner.new().load_records(forged)["ok"],
        "forged revoked embark/world exception refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.43 exception gate fails=0")
    else:
        print("FAIL prompt 1.43 exception gate fails=",
            fails)
    quit(1 if fails > 0 else 0)
