extends SceneTree

## Prompt 1.52 gate: core sanction forms.
## Self-test only, PARTIAL naming
## VERIFY-88-01-F15-1-52-sanction and 70.83.

const Owner := preload(
    "res://scripts/core_sanction_record.gd")
const TRIGGER := "rowed sanction trigger interim basis in words"
const DURATION := "rowed sanction duration interim basis in words"
const REMISSION := "rowed remission trigger interim basis in words"
const EXPIRY := "rowed expiry trigger interim basis in words"
const ESCALATION := "rowed escalation trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const AUTHORITY := "rowed authority"
const SUBJECT_KINDS := {
    "core_game_states": "core_state_entry",
    "mode_entries": "mode_entry",
    "title_menu_surfaces": "menu_surface",
    "world_fortress_states": "world_state",
    "core_transition_prompts": "transition_prompt",
}
const AUTHORITY_KINDS := {
    "core_game_states": "core_designation",
    "mode_entries": "mode_category",
    "title_menu_surfaces": "menu_designation",
    "world_fortress_states": "world_state",
    "core_transition_prompts": "transition_state",
}
const SURFACES := ["core_game_states",
    "mode_entries", "title_menu_surfaces",
    "world_fortress_states",
    "core_transition_prompts"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "held",
        kind := "fixed",
        severity_percent := 100,
        unsanctioned_rowed := true,
        entries: Array = []) -> Dictionary:
    var remission := REMISSION
    if surface == "title_menu_surfaces":
        remission = "none"
    var expiry := "none"
    if kind in ["temporary", "conditional"]:
        expiry = EXPIRY
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "core_state_entry")),
        AUTHORITY,
        String(AUTHORITY_KINDS.get(surface,
            "core_designation")),
        kind, TRIGGER, severity_percent, DURATION,
        remission, expiry, ESCALATION, handling,
        DISPLAY,
        "recorded in sanction log, survives save/load",
        unsanctioned_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func sanction_ok(owner, rid: String,
        severity_percent := 100,
        handling := "held") -> Dictionary:
    var charged: Dictionary = owner.charge_case(
        rid, AUTHORITY, TRIGGER,
        severity_percent, handling)
    if not charged["ok"]:
        return charged
    return owner.impose_sanction(rid, AUTHORITY,
        severity_percent, handling)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 135, "census 135 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["sanctioned_subject",
                "sanctioning_authority",
                "sanction_trigger",
                "sanction_kind",
                "severity_or_amount",
                "sanction_duration",
                "remission_rule",
                "sanction_display_rule",
                "sanction_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
        check(row["verify_row"]
            == "VERIFY-88-01-F15-1-52-sanction",
            "verify row named")
        check(row["template_owner"] == "70.83",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Unsanctioned control and full sanction on
    # every surface; core-transition sanctioned
    # refused.
    for surface in SURFACES:
        var o = Owner.new()
        var made: Dictionary = make(o, "c", surface)
        check(made["ok"]
            and o.present("c") == "unsanctioned",
            "unsanctioned control " + surface)
        if surface == "core_transition_prompts":
            check(not sanction_ok(o, "c")["ok"],
                "sanctioned core-transition refused")
            check(o.present("c") == "unsanctioned",
                "core-transition stays unsanctioned")
        else:
            check(sanction_ok(o, "c")["ok"]
                and o.present("c") == "sanctioned",
                "sanctioned exact " + surface)
            check(o.imposed_of("c") == 100,
                "full imposed severity " + surface)

    # Unrowed authority, trigger beyond rowed
    # rule, invented severity outcome refused.
    var o1 = Owner.new()
    make(o1, "a", "world_fortress_states")
    check(not o1.charge_case("a",
        "unrowed authority", TRIGGER, 100,
        "held")["ok"],
        "unrowed authority refused")
    check(not o1.charge_case("a",
        AUTHORITY, TRIGGER, 101,
        "held")["ok"],
        "severity beyond rowed trigger refused")
    check(not o1.charge_case("a",
        AUTHORITY, "invented trigger", 100,
        "held")["ok"],
        "unrowed trigger refused")
    check(not o1.charge_case("a",
        AUTHORITY, TRIGGER, 100,
        "released")["ok"],
        "severity outcome invented contrary refused")
    check(o1.present("a") == "unsanctioned",
        "refusals leave case unsanctioned")

    # Sanctioned strictly apart from merely
    # charged; serving apart from sanctioned;
    # scaled severity states remainder.
    var o2 = Owner.new()
    make(o2, "v", "world_fortress_states")
    check(not o2.impose_sanction("v", AUTHORITY,
        100, "held")["ok"],
        "unsanctioned never presented sanctioned")
    check(not o2.begin_serving("v",
        AUTHORITY)["ok"],
        "unsanctioned never presented serving")
    check(o2.charge_case("v",
        AUTHORITY, TRIGGER, 100,
        "held")["ok"]
        and o2.present("v") == "charged",
        "charged exact")
    check(not o2.begin_serving("v",
        AUTHORITY)["ok"],
        "charged never presented serving")
    check(not o2.impose_sanction("v",
        "unrowed authority", 100, "held")["ok"],
        "sanction by unrowed authority refused")
    check(not o2.impose_sanction("v",
        AUTHORITY, 101, "held")["ok"],
        "imposed severity beyond rowed refused")
    var scaled: Dictionary = o2.impose_sanction(
        "v", AUTHORITY, 40, "held")
    check(scaled["ok"]
        and o2.present("v") == "sanctioned"
        and scaled["remainder_percent"] == 60,
        "sanctioned exact, remainder stated")
    check(not o2.dismiss_case("v",
        AUTHORITY, "held")["ok"],
        "sanctioned never dismissed")
    check(o2.begin_serving("v", AUTHORITY)["ok"]
        and o2.present("v") == "serving",
        "serving exact")

    # Dismissed exact, never no-sanction, and
    # re-charge under re-examined handling.
    var o2b = Owner.new()
    make(o2b, "d", "world_fortress_states",
        "re_examined")
    o2b.charge_case("d", AUTHORITY,
        TRIGGER, 100, "re_examined")
    check(not o2b.dismiss_case("d",
        AUTHORITY, "held")["ok"],
        "dismissal handling invented refused")
    var dismissed: Dictionary = o2b.dismiss_case(
        "d", AUTHORITY, "re_examined")
    check(dismissed["ok"]
        and o2b.present("d") == "dismissed",
        "dismissed exact, never no-sanction")
    check(sanction_ok(o2b, "d", 100,
        "re_examined")["ok"]
        and o2b.present("d") == "sanctioned",
        "dismissed re-examined then sanctioned exact")

    # All seven dismissed/escalated handlings at
    # escalation and remission.
    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "released", "left_unsanctioned"]:
        var o = Owner.new()
        make(o, "r", "world_fortress_states",
            handling)
        sanction_ok(o, "r", 100, handling)
        o.begin_serving("r", AUTHORITY)
        check(not o.escalate_sanction("r",
            ESCALATION,
            "held" if handling != "held"
            else "released")["ok"],
            "severity outcome invented refused "
            + handling)
        var escalated: Dictionary = \
            o.escalate_sanction("r", ESCALATION,
                handling)
        check(escalated["ok"]
            and o.present("r") == "escalated"
            and escalated["outcome"] == handling,
            "escalated exact " + handling)
        check(not o.remit_sanction("r",
            REMISSION, handling)["ok"],
            "escalated never remitted " + handling)

    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "released", "left_unsanctioned"]:
        var o = Owner.new()
        make(o, "r", "world_fortress_states",
            handling)
        sanction_ok(o, "r", 100, handling)
        var remitted: Dictionary = \
            o.remit_sanction("r", REMISSION,
                handling)
        check(remitted["ok"]
            and o.present("r") == "remitted"
            and remitted["outcome"] == handling,
            "remitted exact " + handling)

    # Scaled/shared/conditional kinds and
    # severity bounds.
    var o3 = Owner.new()
    check(make(o3, "p", "world_fortress_states",
        "held", "scaled", 50)["ok"],
        "scaled kind exact")
    check(sanction_ok(o3, "p", 50)["ok"]
        and o3.present("p") == "sanctioned"
        and o3.imposed_of("p") == 50,
        "scaled kind sanctioned at rowed severity")
    check(not make(Owner.new(), "x",
        "world_fortress_states", "held",
        "fixed", 99)["ok"],
        "fixed without fixed severity refused")
    check(not make(Owner.new(), "x",
        "world_fortress_states", "held",
        "scaled", 100)["ok"],
        "scaled at full severity refused")
    check(not make(Owner.new(), "x",
        "world_fortress_states", "none")["ok"],
        "no handling refused")

    # Conditional expiry apart from remitted.
    var o4 = Owner.new()
    make(o4, "e", "world_fortress_states", "held",
        "conditional", 80)
    sanction_ok(o4, "e", 80)
    o4.begin_serving("e", AUTHORITY)
    check(not o4.expire_sanction("e",
        "invented expiry trigger")["ok"],
        "unrowed expiry trigger refused")
    check(o4.expire_sanction("e", EXPIRY)["ok"]
        and o4.present("e") == "expired",
        "expired exact")
    check(not o4.remit_sanction("e",
        REMISSION, "held")["ok"],
        "expired never remitted")
    check(not o4.escalate_sanction("e",
        ESCALATION, "held")["ok"],
        "expired never escalated")

    # Remission with and without a rowed
    # unsanctioned state; title/menu remission
    # refused.
    for rowed in [true, false]:
        var o = Owner.new()
        make(o, "r", "world_fortress_states",
            "held", "fixed", 100, rowed)
        sanction_ok(o, "r")
        o.begin_serving("r", AUTHORITY)
        check(not o.remit_sanction("r",
            "invented remission trigger",
            "held")["ok"],
            "unrowed remission trigger refused")
        check(o.remit_sanction("r",
            REMISSION, "held")["ok"]
            and o.present("r") == "remitted",
            "remitted exact, never merely expired")
        check(not o.expire_sanction("r",
            EXPIRY)["ok"],
            "remitted never expired")
    var o5 = Owner.new()
    make(o5, "menu", "title_menu_surfaces")
    sanction_ok(o5, "menu")
    check(not o5.remit_sanction("menu",
        REMISSION, "held")["ok"],
        "title/menu remission refused")

    # Hazard 1: live sanction displayed over
    # remitted, silently shared sanction; merged
    # handling acceptance.
    var hazard_entries := [
        {"subject": "case one",
            "sanction_id": "sanction-1",
            "sanction_state": "remitted",
            "display_state": "sanctioned",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "world_fortress_states", "held", "fixed",
        100, true, hazard_entries)["ok"],
        "live sanction over remitted hazard refused")
    var shared_entries := [
        {"subject": "case one",
            "sanction_id": "sanction-1",
            "sanction_state": "sanctioned",
            "display_state": "sanctioned",
            "case": "first"},
        {"subject": "case two",
            "sanction_id": "sanction-1",
            "sanction_state": "sanctioned",
            "display_state": "sanctioned",
            "case": "second"},
    ]
    check(not make(Owner.new(), "h",
        "world_fortress_states", "held", "fixed",
        100, true, shared_entries)["ok"],
        "silently shared sanction refused")
    check(make(Owner.new(), "h",
        "world_fortress_states", "merged",
        "fixed", 100, true,
        shared_entries)["ok"],
        "merged handling acceptance exact")
    var dismissed_display := [
        {"subject": "case one",
            "sanction_id": "sanction-1",
            "sanction_state": "dismissed",
            "display_state": "no_sanction",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "world_fortress_states", "held", "fixed",
        100, true, dismissed_display)["ok"],
        "dismissed displayed no-sanction refused")
    var remitted_display := [
        {"subject": "case one",
            "sanction_id": "sanction-1",
            "sanction_state": "remitted",
            "display_state": "expired",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "world_fortress_states", "held", "fixed",
        100, true, remitted_display)["ok"],
        "remitted displayed merely expired refused")

    # No-sanction explicit, never unsanctioned.
    var o6 = Owner.new()
    var none_made: Dictionary = o6.create_record(
        "na", "world_fortress_states", "none",
        "none", "none", "none", "none", "none",
        0, "none", "none", "none", "none",
        "none", "none", "no sanction record",
        false, ["player"], ["save", "load"], [])
    check(none_made["ok"]
        and o6.present("na") == "no_sanction",
        "no-sanction explicit")
    check(not o6.charge_case("na",
        AUTHORITY, TRIGGER, 100,
        "held")["ok"],
        "no-sanction row cannot be charged")
    var o7 = Owner.new()
    make(o7, "dup", "world_fortress_states")
    check(not make(o7, "dup",
        "world_fortress_states")["ok"],
        "duplicate record refused")
    check(not make(Owner.new(), "x",
        "unrowed_surface")["ok"],
        "unrowed surface refused")

    # Save/load roundtrip and forged saves.
    var o8 = Owner.new()
    make(o8, "v", "world_fortress_states")
    sanction_ok(o8, "v")
    o8.begin_serving("v", AUTHORITY)
    var saved: Dictionary = o8.save_records()
    var o9 = Owner.new()
    check(o9.load_records(saved)["ok"]
        and o9.present("v") == "serving",
        "roundtrip preserves serving")
    var forged1: Dictionary = saved.duplicate(true)
    forged1["v"]["state"] = "sanctioned"
    forged1["v"]["variant"] = "serving"
    check(not Owner.new().load_records(forged1)["ok"],
        "forged sanctioned-as-serving refused")
    var forged1b: Dictionary = saved.duplicate(true)
    forged1b["v"]["state"] = "charged"
    forged1b["v"]["variant"] = "sanctioned"
    check(not Owner.new().load_records(forged1b)["ok"],
        "forged charged-as-sanctioned refused")
    var forged2: Dictionary = saved.duplicate(true)
    forged2["v"]["trigger_rule"] = \
        "invented trigger"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged unrowed trigger refused")
    var forged3: Dictionary = saved.duplicate(true)
    forged3["v"]["handling"] = "none"
    check(not Owner.new().load_records(forged3)["ok"],
        "forged invented severity outcome refused")
    var forged3b: Dictionary = saved.duplicate(true)
    forged3b["v"]["authority"] = "none"
    check(not Owner.new().load_records(forged3b)["ok"],
        "forged unrowed authority refused")
    var forged3c: Dictionary = saved.duplicate(true)
    forged3c["v"]["imposed_percent"] = 101
    check(not Owner.new().load_records(forged3c)["ok"],
        "forged imposed severity beyond rowed refused")

    var o10 = Owner.new()
    make(o10, "d", "world_fortress_states",
        "held", "fixed", 100, false)
    o10.charge_case("d", AUTHORITY,
        TRIGGER, 100, "held")
    o10.dismiss_case("d", AUTHORITY, "held")
    var saved_dismissed: Dictionary = \
        o10.save_records()
    var o11 = Owner.new()
    check(o11.load_records(saved_dismissed)["ok"]
        and o11.present("d") == "dismissed",
        "roundtrip preserves dismissed")
    var forged4: Dictionary = \
        saved_dismissed.duplicate(true)
    forged4["d"]["variant"] = "no_sanction"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged dismissed-as-no-sanction refused")
    var forged5: Dictionary = \
        saved_dismissed.duplicate(true)
    forged5["d"]["variant"] = "unsanctioned"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged dismissed-as-unsanctioned refused")

    var saved_menu: Dictionary = o5.save_records()
    var forged6: Dictionary = \
        saved_menu.duplicate(true)
    forged6["menu"]["state"] = "remitted"
    forged6["menu"]["variant"] = "remitted"
    check(not Owner.new().load_records(forged6)["ok"],
        "forged title/menu remission refused")

    var o12src = Owner.new()
    make(o12src, "r", "world_fortress_states")
    sanction_ok(o12src, "r")
    o12src.remit_sanction("r", REMISSION, "held")
    var saved_remitted: Dictionary = \
        o12src.save_records()
    var o12 = Owner.new()
    check(o12.load_records(saved_remitted)["ok"]
        and o12.present("r") == "remitted",
        "roundtrip preserves remitted")
    var forged7: Dictionary = \
        saved_remitted.duplicate(true)
    forged7["r"]["variant"] = "expired"
    check(not Owner.new().load_records(forged7)["ok"],
        "forged remitted-as-expired refused")

    var saved_expired: Dictionary = o4.save_records()
    var o12b = Owner.new()
    check(o12b.load_records(saved_expired)["ok"]
        and o12b.present("e") == "expired",
        "roundtrip preserves expired")

    var saved_na: Dictionary = o6.save_records()
    var o13 = Owner.new()
    check(o13.load_records(saved_na)["ok"]
        and o13.present("na") == "no_sanction",
        "roundtrip preserves no-sanction")
    var forged8: Dictionary = saved_na.duplicate(true)
    forged8["na"]["variant"] = "unsanctioned"
    check(not Owner.new().load_records(forged8)["ok"],
        "forged no-sanction-as-unsanctioned refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_52_gate fails=0")
    else:
        print("FAIL verify_prompt_1_52_gate fails=", fails)
    quit(1 if fails > 0 else 0)
