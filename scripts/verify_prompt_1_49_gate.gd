extends SceneTree

## Prompt 1.49 gate: core inheritance forms.
## Self-test only, PARTIAL naming
## VERIFY-85-01-F15-1-49-inheritance and 70.80.

const Owner := preload(
    "res://scripts/core_inheritance_record.gd")
const TRIGGER := "rowed succession trigger interim basis in words"
const SHARE := "rowed share or division rule interim basis in words"
const REVOCATION := "rowed revocation trigger interim basis in words"
const LAPSE := "rowed lapse trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUCCESSOR := "rowed successor"
const SUBJECT_KINDS := {
    "title_main_menu": "menu_entry",
    "mode_selection": "mode_selection",
    "world_fortress_entry":
        "world_fortress_entry_point",
    "adventure_entry": "adventure_entry_point",
    "core_options_quit": "core_option",
}
const PREDECESSORS := {
    "title_main_menu": "previous_menu_state",
    "mode_selection": "superseded_mode_selection",
    "world_fortress_entry":
        "earlier_world_fortress_entry",
    "adventure_entry":
        "earlier_world_fortress_entry",
    "core_options_quit": "prior_core_option",
}
const SUCCESSOR_KINDS := {
    "title_main_menu": "succeeding_menu_state",
    "mode_selection": "later_mode_selection",
    "world_fortress_entry":
        "replacement_entry_point",
    "adventure_entry": "replacement_entry_point",
    "core_options_quit": "retained_core_option",
}
const SURFACES := ["title_main_menu",
    "mode_selection", "world_fortress_entry",
    "adventure_entry", "core_options_quit"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "held",
        kind := "full",
        share_percent := 100,
        unclaimed_rowed := true,
        entries: Array = []) -> Dictionary:
    var revocation := REVOCATION
    if surface == "adventure_entry":
        revocation = "none"
    var lapse := "none"
    if kind == "temporary":
        lapse = LAPSE
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "menu_entry")),
        String(PREDECESSORS.get(surface,
            "previous_menu_state")),
        SUCCESSOR,
        String(SUCCESSOR_KINDS.get(surface,
            "succeeding_menu_state")),
        kind, TRIGGER, SHARE, share_percent,
        handling, revocation,
        lapse, DISPLAY,
        "recorded in succession log, survives save/load",
        unclaimed_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func inherit_ok(owner, rid: String,
        share_percent := 100,
        handling := "held") -> Dictionary:
    var begun: Dictionary = owner.begin_claim(
        rid, SUCCESSOR, SHARE,
        share_percent, handling)
    if not begun["ok"]:
        return begun
    return owner.complete_inheritance(rid)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 135, "census 135 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["inherited_subject",
                "predecessor", "successor",
                "inheritance_kind",
                "succession_trigger",
                "share_or_division_rule",
                "contest_handling",
                "succession_display_rule",
                "succession_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
        check(row["verify_row"]
            == "VERIFY-85-01-F15-1-49-inheritance",
            "verify row named")
        check(row["template_owner"] == "70.80",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Unclaimed control and full inheritance on
    # every surface; core-options/quit inherited
    # refused.
    for surface in SURFACES:
        var o = Owner.new()
        var made: Dictionary = make(o, "c", surface)
        check(made["ok"]
            and o.present("c") == "unclaimed",
            "unclaimed control " + surface)
        if surface == "core_options_quit":
            check(not inherit_ok(o, "c")["ok"],
                "inherited core-options/quit refused")
            check(o.present("c") == "unclaimed",
                "core-options/quit stays unclaimed")
        else:
            check(inherit_ok(o, "c")["ok"]
                and o.present("c") == "inherited",
                "inherited exact " + surface)
            check(o.succeed("c", TRIGGER)["ok"]
                and o.present("c") == "succeeded",
                "succeeded exact " + surface)

    # Unrowed successor, share beyond rowed
    # rule, invented contest outcome refused.
    var o1 = Owner.new()
    make(o1, "a", "title_main_menu")
    check(not o1.begin_claim("a",
        "unrowed successor", SHARE, 100,
        "held")["ok"],
        "unrowed successor refused")
    check(not o1.begin_claim("a",
        SUCCESSOR, SHARE, 101,
        "held")["ok"],
        "share beyond rowed rule refused")
    check(not o1.begin_claim("a",
        SUCCESSOR,
        "invented share rule", 100,
        "held")["ok"],
        "unrowed share rule refused")
    check(not o1.begin_claim("a",
        SUCCESSOR, SHARE, 100,
        "released")["ok"],
        "contest outcome invented contrary refused")
    check(o1.present("a") == "unclaimed",
        "refusals leave case unclaimed")

    # Succeeded strictly apart from merely
    # inherited; unrowed trigger refused.
    var o2 = Owner.new()
    make(o2, "v", "title_main_menu")
    check(not o2.succeed("v", TRIGGER)["ok"],
        "unclaimed never presented succeeded")
    check(o2.begin_claim("v",
        SUCCESSOR, SHARE, 100,
        "held")["ok"]
        and o2.present("v") == "claiming",
        "claiming exact")
    check(not o2.succeed("v", TRIGGER)["ok"],
        "claiming never presented succeeded")
    check(o2.complete_inheritance("v")["ok"]
        and o2.present("v") == "inherited",
        "inherited apart from succeeded")
    check(not o2.succeed("v",
        "invented succession trigger")["ok"],
        "unrowed succession trigger refused")
    check(o2.succeed("v", TRIGGER)["ok"]
        and o2.present("v") == "succeeded",
        "succeeded exact")

    # All six contest handlings; settle outcomes.
    for handling in ["held", "divided",
            "prioritised", "merged", "released",
            "left_unclaimed"]:
        var o = Owner.new()
        make(o, "d", "title_main_menu", handling)
        inherit_ok(o, "d", 100, handling)
        o.succeed("d", TRIGGER)
        check(not o.contest_succession("d",
            "held" if handling != "held"
            else "released")["ok"],
            "contest outcome invented refused "
            + handling)
        var contested: Dictionary = \
            o.contest_succession("d", handling)
        check(contested["ok"]
            and o.present("d") == "contested"
            and contested["outcome"] == handling,
            "contested exact " + handling)
        var settled: Dictionary = o.settle_contest(
            "d", TRIGGER)
        var expected := "inherited"
        if handling == "left_unclaimed":
            expected = "unclaimed"
        elif handling == "prioritised":
            expected = "succeeded"
        check(settled["ok"]
            and o.present("d") == expected,
            "contest settled " + handling)

    # Divided/shared/conditional kinds and share
    # bounds.
    var o3 = Owner.new()
    check(make(o3, "p", "title_main_menu",
        "held", "divided", 50)["ok"],
        "divided kind exact")
    check(inherit_ok(o3, "p", 50)["ok"],
        "divided inherited")
    check(not make(Owner.new(), "x",
        "title_main_menu", "held",
        "full", 99)["ok"],
        "full without full share refused")
    check(not make(Owner.new(), "x",
        "title_main_menu", "held",
        "divided", 100)["ok"],
        "divided at full share refused")
    check(not make(Owner.new(), "x",
        "title_main_menu", "none")["ok"],
        "no contest handling refused")

    # Temporary lapse apart from revoked.
    var o4 = Owner.new()
    make(o4, "t", "title_main_menu", "held",
        "temporary", 80)
    inherit_ok(o4, "t", 80)
    check(not o4.lapse_succession("t",
        "invented lapse trigger")["ok"],
        "unrowed lapse trigger refused")
    check(o4.lapse_succession("t", LAPSE)["ok"]
        and o4.present("t") == "lapsed",
        "lapsed exact")
    check(not o4.begin_revocation("t",
        REVOCATION)["ok"],
        "lapsed never revoking")

    # Revocation through revoking to revoked,
    # with and without a rowed unclaimed state;
    # adventure revocation refused.
    for rowed in [true, false]:
        var o = Owner.new()
        make(o, "r", "title_main_menu", "held",
            "full", 100, rowed)
        inherit_ok(o, "r")
        o.succeed("r", TRIGGER)
        check(not o.begin_revocation("r",
            "invented revocation trigger")["ok"],
            "unrowed revocation trigger refused")
        check(o.begin_revocation("r",
            REVOCATION)["ok"]
            and o.present("r") == "revoking",
            "revoking exact")
        check(not o.succeed("r", TRIGGER)["ok"],
            "revoking never succeeded")
        check(o.complete_revocation("r")["ok"]
            and o.present("r") == "revoked",
            "revoked exact, never no-succession")
    var o5 = Owner.new()
    make(o5, "adv", "adventure_entry")
    inherit_ok(o5, "adv")
    check(not o5.begin_revocation("adv",
        REVOCATION)["ok"],
        "adventure revocation refused")

    # Hazard 1: succeeded displayed over revoked,
    # silently shared succession; merged contest
    # handling acceptance.
    var hazard_entries := [
        {"subject": "case one",
            "succession_id": "succ-1",
            "inheritance_state": "revoked",
            "display_state": "succeeded",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "title_main_menu", "held", "full",
        100, true, hazard_entries)["ok"],
        "succeeded over revoked hazard refused")
    var shared_entries := [
        {"subject": "case one",
            "succession_id": "succ-1",
            "inheritance_state": "succeeded",
            "display_state": "succeeded",
            "case": "first"},
        {"subject": "case two",
            "succession_id": "succ-1",
            "inheritance_state": "succeeded",
            "display_state": "succeeded",
            "case": "second"},
    ]
    check(not make(Owner.new(), "h",
        "title_main_menu", "held", "full",
        100, true, shared_entries)["ok"],
        "silently shared succession refused")
    check(make(Owner.new(), "h",
        "title_main_menu", "merged",
        "full", 100, true,
        shared_entries)["ok"],
        "merged contest handling acceptance exact")
    var revoked_display := [
        {"subject": "case one",
            "succession_id": "succ-1",
            "inheritance_state": "revoked",
            "display_state": "no_succession",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "title_main_menu", "held", "full",
        100, true, revoked_display)["ok"],
        "revoked displayed no-succession refused")

    # No-succession explicit, never unclaimed.
    var o6 = Owner.new()
    var none_made: Dictionary = o6.create_record(
        "na", "title_main_menu", "none", "none",
        "none", "none", "none", "none", "none",
        "none", 0, "none", "none", "none",
        "none", "no succession record", false,
        ["player"], ["save", "load"], [])
    check(none_made["ok"]
        and o6.present("na") == "no_succession",
        "no-succession explicit")
    check(not o6.begin_claim("na",
        SUCCESSOR, SHARE, 100,
        "held")["ok"],
        "no-succession row cannot claim")
    var o7 = Owner.new()
    make(o7, "dup", "title_main_menu")
    check(not make(o7, "dup",
        "title_main_menu")["ok"],
        "duplicate record refused")
    check(not make(Owner.new(), "x",
        "unrowed_surface")["ok"],
        "unrowed surface refused")

    # Save/load roundtrip and forged saves.
    var o8 = Owner.new()
    make(o8, "v", "title_main_menu")
    inherit_ok(o8, "v")
    o8.succeed("v", TRIGGER)
    var saved: Dictionary = o8.save_records()
    var o9 = Owner.new()
    check(o9.load_records(saved)["ok"]
        and o9.present("v") == "succeeded",
        "roundtrip preserves succeeded")
    var forged1: Dictionary = saved.duplicate(true)
    forged1["v"]["state"] = "inherited"
    forged1["v"]["variant"] = "succeeded"
    check(not Owner.new().load_records(forged1)["ok"],
        "forged inherited-as-succeeded refused")
    var forged2: Dictionary = saved.duplicate(true)
    forged2["v"]["share_rule"] = \
        "invented share rule"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged unrowed share rule refused")
    var forged3: Dictionary = saved.duplicate(true)
    forged3["v"]["contest_handling"] = "none"
    check(not Owner.new().load_records(forged3)["ok"],
        "forged invented contest outcome refused")
    var forged3b: Dictionary = saved.duplicate(true)
    forged3b["v"]["successor"] = "none"
    check(not Owner.new().load_records(forged3b)["ok"],
        "forged unrowed successor refused")

    var o10 = Owner.new()
    make(o10, "r", "title_main_menu", "held",
        "full", 100, false)
    inherit_ok(o10, "r")
    o10.begin_revocation("r", REVOCATION)
    o10.complete_revocation("r")
    var saved_revoked: Dictionary = \
        o10.save_records()
    var o11 = Owner.new()
    check(o11.load_records(saved_revoked)["ok"]
        and o11.present("r") == "revoked",
        "roundtrip preserves revoked")
    var forged4: Dictionary = \
        saved_revoked.duplicate(true)
    forged4["r"]["variant"] = "no_succession"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged revoked-as-no-succession refused")
    var forged5: Dictionary = \
        saved_revoked.duplicate(true)
    forged5["r"]["variant"] = "unclaimed"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged revoked-as-unclaimed refused")

    var saved_adv: Dictionary = o5.save_records()
    var forged6: Dictionary = \
        saved_adv.duplicate(true)
    forged6["adv"]["state"] = "revoked"
    forged6["adv"]["variant"] = "revoked"
    check(not Owner.new().load_records(forged6)["ok"],
        "forged adventure revocation refused")

    var saved_lapsed: Dictionary = o4.save_records()
    var o12 = Owner.new()
    check(o12.load_records(saved_lapsed)["ok"]
        and o12.present("t") == "lapsed",
        "roundtrip preserves lapsed")
    var forged7: Dictionary = \
        saved_lapsed.duplicate(true)
    forged7["t"]["variant"] = "revoked"
    check(not Owner.new().load_records(forged7)["ok"],
        "forged lapsed-as-revoked refused")

    var saved_na: Dictionary = o6.save_records()
    var o13 = Owner.new()
    check(o13.load_records(saved_na)["ok"]
        and o13.present("na") == "no_succession",
        "roundtrip preserves no-succession")
    var forged8: Dictionary = saved_na.duplicate(true)
    forged8["na"]["variant"] = "unclaimed"
    check(not Owner.new().load_records(forged8)["ok"],
        "forged no-succession-as-unclaimed refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_49_gate fails=0")
    else:
        print("FAIL verify_prompt_1_49_gate fails=", fails)
    quit(1 if fails > 0 else 0)
