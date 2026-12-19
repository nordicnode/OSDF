extends SceneTree

## Prompt 1.51 gate: core exemption forms.
## Self-test only, PARTIAL naming
## VERIFY-87-01-F15-1-51-exemption and 70.82.

const Owner := preload(
    "res://scripts/core_exemption_record.gd")
const ELIGIBILITY := "rowed eligibility condition interim basis in words"
const DURATION := "rowed duration or expiry rule interim basis in words"
const EXPIRY := "rowed expiry trigger interim basis in words"
const REVOCATION := "rowed revocation trigger interim basis in words"
const LAPSE := "rowed lapse trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const GRANTOR := "rowed grantor"
const SUBJECT_KINDS := {
    "main_menu_entry": "mode_entry",
    "embark_mode_transitions": "embark_step",
    "save_load_handling": "save_load_case",
    "world_fortress_mode_entry": "mode_transition",
    "core_settings_lists": "core_setting",
}
const GRANTOR_KINDS := {
    "main_menu_entry": "prior_mode_state",
    "embark_mode_transitions": "embark_designation",
    "save_load_handling": "save_category",
    "world_fortress_mode_entry": "mode_category",
    "core_settings_lists": "core_setting_state",
}
const SURFACES := ["main_menu_entry",
    "embark_mode_transitions", "save_load_handling",
    "world_fortress_mode_entry",
    "core_settings_lists"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "held",
        kind := "full",
        scope_percent := 100,
        unexempted_rowed := true,
        entries: Array = []) -> Dictionary:
    var revocation := REVOCATION
    if surface == "main_menu_entry":
        revocation = "none"
    var expiry := "none"
    if kind in ["temporary", "conditional"]:
        expiry = EXPIRY
    var lapse := "none"
    if kind == "temporary":
        lapse = LAPSE
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "mode_entry")),
        GRANTOR,
        String(GRANTOR_KINDS.get(surface,
            "prior_mode_state")),
        kind, ELIGIBILITY, scope_percent, DURATION,
        expiry, revocation, lapse, handling,
        DISPLAY,
        "recorded in exemption log, survives save/load",
        unexempted_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func exempt_ok(owner, rid: String,
        scope_percent := 100,
        handling := "held") -> Dictionary:
    var begun: Dictionary = owner.begin_application(
        rid, GRANTOR, ELIGIBILITY,
        scope_percent, handling)
    if not begun["ok"]:
        return begun
    return owner.grant_exemption(rid, GRANTOR,
        scope_percent, handling)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 135, "census 135 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["exempted_subject",
                "exemption_grantor",
                "exemption_kind",
                "eligibility_condition",
                "exemption_scope",
                "duration_or_expiry_rule",
                "revocation_trigger",
                "exemption_display_rule",
                "exemption_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
        check(row["verify_row"]
            == "VERIFY-87-01-F15-1-51-exemption",
            "verify row named")
        check(row["template_owner"] == "70.82",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Unexempted control and full exemption on
    # every surface; core-settings exempted
    # refused.
    for surface in SURFACES:
        var o = Owner.new()
        var made: Dictionary = make(o, "c", surface)
        check(made["ok"]
            and o.present("c") == "unexempted",
            "unexempted control " + surface)
        if surface == "core_settings_lists":
            check(not exempt_ok(o, "c")["ok"],
                "exempted core-settings refused")
            check(o.present("c") == "unexempted",
                "core-settings stays unexempted")
        else:
            check(exempt_ok(o, "c")["ok"]
                and o.present("c") == "exempt",
                "exempt exact " + surface)
            check(o.granted_of("c") == 100,
                "full granted scope " + surface)

    # Unrowed grantor, eligibility beyond rowed
    # rule, invented scope outcome refused.
    var o1 = Owner.new()
    make(o1, "a", "save_load_handling")
    check(not o1.begin_application("a",
        "unrowed grantor", ELIGIBILITY, 100,
        "held")["ok"],
        "unrowed grantor refused")
    check(not o1.begin_application("a",
        GRANTOR, ELIGIBILITY, 101,
        "held")["ok"],
        "scope beyond rowed eligibility refused")
    check(not o1.begin_application("a",
        GRANTOR, "invented eligibility", 100,
        "held")["ok"],
        "unrowed eligibility refused")
    check(not o1.begin_application("a",
        GRANTOR, ELIGIBILITY, 100,
        "released")["ok"],
        "scope outcome invented contrary refused")
    check(o1.present("a") == "unexempted",
        "refusals leave case unexempted")

    # Exempt strictly apart from merely applying;
    # partial grant states bound remainder and is
    # never a full waiver; denied exact and
    # re-application under reconsidered handling.
    var o2 = Owner.new()
    make(o2, "v", "save_load_handling")
    check(not o2.grant_exemption("v", GRANTOR,
        100, "held")["ok"],
        "unexempted never presented exempt")
    check(o2.begin_application("v",
        GRANTOR, ELIGIBILITY, 100,
        "held")["ok"]
        and o2.present("v") == "applying",
        "applying exact")
    check(not o2.grant_exemption("v",
        "unrowed grantor", 100, "held")["ok"],
        "grant by unrowed grantor refused")
    check(not o2.grant_exemption("v",
        GRANTOR, 101, "held")["ok"],
        "granted scope beyond rowed refused")
    var partial: Dictionary = o2.grant_exemption(
        "v", GRANTOR, 40, "held")
    check(partial["ok"]
        and o2.present("v") == "partially_exempt"
        and partial["bound_percent"] == 60,
        "partially-exempt exact, bound part stated")
    check(not o2.deny_exemption("v",
        GRANTOR, "held")["ok"],
        "partially-exempt never denied")

    var o2b = Owner.new()
    make(o2b, "d", "save_load_handling",
        "reconsidered")
    o2b.begin_application("d", GRANTOR,
        ELIGIBILITY, 100, "reconsidered")
    check(not o2b.deny_exemption("d",
        GRANTOR, "held")["ok"],
        "denial handling invented refused")
    var denied: Dictionary = o2b.deny_exemption(
        "d", GRANTOR, "reconsidered")
    check(denied["ok"]
        and o2b.present("d") == "denied",
        "denied exact, never no-exemption")
    check(exempt_ok(o2b, "d", 100,
        "reconsidered")["ok"]
        and o2b.present("d") == "exempt",
        "denied reconsidered then exempt exact")

    # All seven denied/revoked handlings at
    # revocation.
    for handling in ["held", "reconsidered",
            "prioritised", "divided", "merged",
            "released", "left_unexempted"]:
        var o = Owner.new()
        make(o, "r", "save_load_handling", handling)
        exempt_ok(o, "r", 100, handling)
        check(not o.revoke_exemption("r",
            REVOCATION,
            "held" if handling != "held"
            else "released")["ok"],
            "scope outcome invented refused "
            + handling)
        var revoked: Dictionary = \
            o.revoke_exemption("r", REVOCATION,
                handling)
        check(revoked["ok"]
            and o.present("r") == "revoked"
            and revoked["outcome"] == handling,
            "revoked exact " + handling)

    # Partial/shared/conditional kinds and scope
    # bounds; partial kind never full.
    var o3 = Owner.new()
    check(make(o3, "p", "save_load_handling",
        "held", "partial", 50)["ok"],
        "partial kind exact")
    check(exempt_ok(o3, "p", 50)["ok"]
        and o3.present("p") == "partially_exempt",
        "partial kind stays partially-exempt")
    check(not make(Owner.new(), "x",
        "save_load_handling", "held",
        "full", 99)["ok"],
        "full without full scope refused")
    check(not make(Owner.new(), "x",
        "save_load_handling", "held",
        "partial", 100)["ok"],
        "partial at full scope refused")
    check(not make(Owner.new(), "x",
        "save_load_handling", "none")["ok"],
        "no handling refused")

    # Conditional expiry apart from revoked;
    # temporary lapse apart from denied.
    var o4 = Owner.new()
    make(o4, "e", "save_load_handling", "held",
        "conditional", 80)
    exempt_ok(o4, "e", 80)
    check(not o4.expire_exemption("e",
        "invented expiry trigger")["ok"],
        "unrowed expiry trigger refused")
    check(o4.expire_exemption("e", EXPIRY)["ok"]
        and o4.present("e") == "expired",
        "expired exact")
    check(not o4.revoke_exemption("e",
        REVOCATION, "held")["ok"],
        "expired never revoked")

    var o4b = Owner.new()
    make(o4b, "t", "save_load_handling", "held",
        "temporary", 80)
    exempt_ok(o4b, "t", 80)
    check(not o4b.lapse_exemption("t",
        "invented lapse trigger")["ok"],
        "unrowed lapse trigger refused")
    check(o4b.lapse_exemption("t", LAPSE)["ok"]
        and o4b.present("t") == "lapsed",
        "lapsed exact")
    check(not o4b.deny_exemption("t",
        GRANTOR, "held")["ok"],
        "lapsed never denied")

    # Revocation with and without a rowed
    # unexempted state; main-menu revocation
    # refused.
    for rowed in [true, false]:
        var o = Owner.new()
        make(o, "r", "save_load_handling",
            "held", "full", 100, rowed)
        exempt_ok(o, "r")
        check(not o.revoke_exemption("r",
            "invented revocation trigger",
            "held")["ok"],
            "unrowed revocation trigger refused")
        check(o.revoke_exemption("r",
            REVOCATION, "held")["ok"]
            and o.present("r") == "revoked",
            "revoked exact, never merely expired")
        check(not o.expire_exemption("r",
            EXPIRY)["ok"],
            "revoked never expired")
    var o5 = Owner.new()
    make(o5, "menu", "main_menu_entry")
    exempt_ok(o5, "menu")
    check(not o5.revoke_exemption("menu",
        REVOCATION, "held")["ok"],
        "main-menu revocation refused")

    # Hazard 1: live exemption displayed over
    # revoked, silently shared grant; merged
    # handling acceptance.
    var hazard_entries := [
        {"subject": "case one",
            "grant_id": "grant-1",
            "exemption_state": "revoked",
            "display_state": "exempt",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "save_load_handling", "held", "full",
        100, true, hazard_entries)["ok"],
        "live exemption over revoked hazard refused")
    var shared_entries := [
        {"subject": "case one",
            "grant_id": "grant-1",
            "exemption_state": "exempt",
            "display_state": "exempt",
            "case": "first"},
        {"subject": "case two",
            "grant_id": "grant-1",
            "exemption_state": "exempt",
            "display_state": "exempt",
            "case": "second"},
    ]
    check(not make(Owner.new(), "h",
        "save_load_handling", "held", "full",
        100, true, shared_entries)["ok"],
        "silently shared grant refused")
    check(make(Owner.new(), "h",
        "save_load_handling", "merged",
        "full", 100, true,
        shared_entries)["ok"],
        "merged handling acceptance exact")
    var denied_display := [
        {"subject": "case one",
            "grant_id": "grant-1",
            "exemption_state": "denied",
            "display_state": "no_exemption",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "save_load_handling", "held", "full",
        100, true, denied_display)["ok"],
        "denied displayed no-exemption refused")
    var revoked_display := [
        {"subject": "case one",
            "grant_id": "grant-1",
            "exemption_state": "revoked",
            "display_state": "expired",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "save_load_handling", "held", "full",
        100, true, revoked_display)["ok"],
        "revoked displayed merely expired refused")

    # No-exemption explicit, never unexempted.
    var o6 = Owner.new()
    var none_made: Dictionary = o6.create_record(
        "na", "save_load_handling", "none",
        "none", "none", "none", "none", "none",
        0, "none", "none", "none", "none",
        "none", "none", "no exemption record",
        false, ["player"], ["save", "load"], [])
    check(none_made["ok"]
        and o6.present("na") == "no_exemption",
        "no-exemption explicit")
    check(not o6.begin_application("na",
        GRANTOR, ELIGIBILITY, 100,
        "held")["ok"],
        "no-exemption row cannot apply")
    var o7 = Owner.new()
    make(o7, "dup", "save_load_handling")
    check(not make(o7, "dup",
        "save_load_handling")["ok"],
        "duplicate record refused")
    check(not make(Owner.new(), "x",
        "unrowed_surface")["ok"],
        "unrowed surface refused")

    # Save/load roundtrip and forged saves.
    var o8 = Owner.new()
    make(o8, "v", "save_load_handling")
    exempt_ok(o8, "v")
    var saved: Dictionary = o8.save_records()
    var o9 = Owner.new()
    check(o9.load_records(saved)["ok"]
        and o9.present("v") == "exempt",
        "roundtrip preserves exempt")
    var forged1: Dictionary = saved.duplicate(true)
    forged1["v"]["state"] = "partially_exempt"
    forged1["v"]["variant"] = "exempt"
    check(not Owner.new().load_records(forged1)["ok"],
        "forged partial-as-full refused")
    var forged2: Dictionary = saved.duplicate(true)
    forged2["v"]["eligibility_rule"] = \
        "invented eligibility"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged unrowed eligibility refused")
    var forged3: Dictionary = saved.duplicate(true)
    forged3["v"]["handling"] = "none"
    check(not Owner.new().load_records(forged3)["ok"],
        "forged invented scope outcome refused")
    var forged3b: Dictionary = saved.duplicate(true)
    forged3b["v"]["grantor"] = "none"
    check(not Owner.new().load_records(forged3b)["ok"],
        "forged unrowed grantor refused")
    var forged3c: Dictionary = saved.duplicate(true)
    forged3c["v"]["granted_percent"] = 101
    check(not Owner.new().load_records(forged3c)["ok"],
        "forged granted scope beyond rowed refused")

    var o10 = Owner.new()
    make(o10, "d", "save_load_handling",
        "held", "full", 100, false)
    o10.begin_application("d", GRANTOR,
        ELIGIBILITY, 100, "held")
    o10.deny_exemption("d", GRANTOR, "held")
    var saved_denied: Dictionary = \
        o10.save_records()
    var o11 = Owner.new()
    check(o11.load_records(saved_denied)["ok"]
        and o11.present("d") == "denied",
        "roundtrip preserves denied")
    var forged4: Dictionary = \
        saved_denied.duplicate(true)
    forged4["d"]["variant"] = "no_exemption"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged denied-as-no-exemption refused")
    var forged5: Dictionary = \
        saved_denied.duplicate(true)
    forged5["d"]["variant"] = "unexempted"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged denied-as-unexempted refused")

    var saved_menu: Dictionary = o5.save_records()
    var forged6: Dictionary = \
        saved_menu.duplicate(true)
    forged6["menu"]["state"] = "revoked"
    forged6["menu"]["variant"] = "revoked"
    check(not Owner.new().load_records(forged6)["ok"],
        "forged main-menu revocation refused")

    var saved_expired: Dictionary = o4.save_records()
    var o12 = Owner.new()
    check(o12.load_records(saved_expired)["ok"]
        and o12.present("e") == "expired",
        "roundtrip preserves expired")
    var saved_lapsed: Dictionary = o4b.save_records()
    var o12b = Owner.new()
    check(o12b.load_records(saved_lapsed)["ok"]
        and o12b.present("t") == "lapsed",
        "roundtrip preserves lapsed")
    var forged7: Dictionary = \
        saved_expired.duplicate(true)
    forged7["e"]["state"] = "revoked"
    forged7["e"]["variant"] = "expired"
    check(not Owner.new().load_records(forged7)["ok"],
        "forged revoked-as-expired refused")

    var saved_na: Dictionary = o6.save_records()
    var o13 = Owner.new()
    check(o13.load_records(saved_na)["ok"]
        and o13.present("na") == "no_exemption",
        "roundtrip preserves no-exemption")
    var forged8: Dictionary = saved_na.duplicate(true)
    forged8["na"]["variant"] = "unexempted"
    check(not Owner.new().load_records(forged8)["ok"],
        "forged no-exemption-as-unexempted refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_51_gate fails=0")
    else:
        print("FAIL verify_prompt_1_51_gate fails=", fails)
    quit(1 if fails > 0 else 0)
