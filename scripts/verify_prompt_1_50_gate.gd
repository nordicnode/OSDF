extends SceneTree

## Prompt 1.50 gate: core appeal forms.
## Self-test only, PARTIAL naming
## VERIFY-86-01-F15-1-50-appeal and 70.81.

const Owner := preload(
    "res://scripts/core_appeal_record.gd")
const GROUNDS := "rowed appeal grounds interim basis in words"
const REVIEW := "rowed review method interim basis in words"
const WITHDRAWAL := "rowed withdrawal trigger interim basis in words"
const LAPSE := "rowed lapse trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const APPELLANT := "rowed appellant"
const REVIEWER := "rowed reviewer"
const SUBJECT_KINDS := {
    "core_game_state_entries": "game_state_entry",
    "mode_screen_transitions": "mode_transition",
    "pause_step_states": "pause_state",
    "fortress_adventure_entries": "status_entry",
    "core_option_status_lists": "core_option",
}
const APPELLANT_KINDS := {
    "core_game_state_entries": "player_entry",
    "mode_screen_transitions": "transition_request",
    "pause_step_states": "mode_category",
    "fortress_adventure_entries": "status_party",
    "core_option_status_lists": "option_entry",
}
const REVIEWER_KINDS := {
    "core_game_state_entries": "game_state_record",
    "mode_screen_transitions": "transition_surface",
    "pause_step_states": "reviewing_mode_entry",
    "fortress_adventure_entries": "core_status_list",
    "core_option_status_lists": "option_category",
}
const SURFACES := ["core_game_state_entries",
    "mode_screen_transitions", "pause_step_states",
    "fortress_adventure_entries",
    "core_option_status_lists"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "held",
        kind := "full",
        grounds_percent := 100,
        unappealed_rowed := true,
        entries: Array = []) -> Dictionary:
    var withdrawal := WITHDRAWAL
    if surface == "pause_step_states":
        withdrawal = "none"
    var lapse := "none"
    if kind == "temporary":
        lapse = LAPSE
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "game_state_entry")),
        APPELLANT,
        String(APPELLANT_KINDS.get(surface,
            "player_entry")),
        REVIEWER,
        String(REVIEWER_KINDS.get(surface,
            "game_state_record")),
        kind, GROUNDS, grounds_percent, REVIEW,
        handling, withdrawal,
        lapse, DISPLAY,
        "recorded in appeal log, survives save/load",
        unappealed_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func appeal_ok(owner, rid: String,
        grounds_percent := 100,
        handling := "held") -> Dictionary:
    var begun: Dictionary = owner.begin_appeal(
        rid, APPELLANT, GROUNDS,
        grounds_percent, handling)
    if not begun["ok"]:
        return begun
    return owner.begin_review(rid, REVIEWER, REVIEW)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 135, "census 135 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["appealed_subject",
                "appellant", "reviewer",
                "appeal_kind",
                "appeal_grounds",
                "review_method",
                "stay_or_suspension_rule",
                "appeal_outcome",
                "appeal_display_rule",
                "appeal_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
        check(row["verify_row"]
            == "VERIFY-86-01-F15-1-50-appeal",
            "verify row named")
        check(row["template_owner"] == "70.81",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Unappealed control and full appeal on
    # every surface; core-option/status-list
    # appealed refused.
    for surface in SURFACES:
        var o = Owner.new()
        var made: Dictionary = make(o, "c", surface)
        check(made["ok"]
            and o.present("c") == "unappealed",
            "unappealed control " + surface)
        if surface == "core_option_status_lists":
            check(not appeal_ok(o, "c")["ok"],
                "appealed core-option/status-list refused")
            check(o.present("c") == "unappealed",
                "core-option/status-list stays unappealed")
        else:
            check(appeal_ok(o, "c")["ok"]
                and o.present("c") == "under_review",
                "under-review exact " + surface)
            check(o.overturn_appeal("c", "held")["ok"]
                and o.present("c") == "overturned",
                "overturned exact " + surface)

    # Unrowed appellant, grounds beyond rowed
    # rule, invented stay outcome refused.
    var o1 = Owner.new()
    make(o1, "a", "core_game_state_entries")
    check(not o1.begin_appeal("a",
        "unrowed appellant", GROUNDS, 100,
        "held")["ok"],
        "unrowed appellant refused")
    check(not o1.begin_appeal("a",
        APPELLANT, GROUNDS, 101,
        "held")["ok"],
        "grounds beyond rowed rule refused")
    check(not o1.begin_appeal("a",
        APPELLANT,
        "invented grounds", 100,
        "held")["ok"],
        "unrowed grounds refused")
    check(not o1.begin_appeal("a",
        APPELLANT, GROUNDS, 100,
        "released")["ok"],
        "stay outcome invented contrary refused")
    check(o1.present("a") == "unappealed",
        "refusals leave case unappealed")

    # Overturned strictly apart from merely
    # appealing and under-review; unrowed
    # reviewer and review method refused;
    # upheld and remanded exact, remand
    # re-heard.
    var o2 = Owner.new()
    make(o2, "v", "core_game_state_entries")
    check(not o2.overturn_appeal("v", "held")["ok"],
        "unappealed never presented overturned")
    check(o2.begin_appeal("v",
        APPELLANT, GROUNDS, 100,
        "held")["ok"]
        and o2.present("v") == "appealing",
        "appealing exact")
    check(not o2.overturn_appeal("v", "held")["ok"],
        "appealing never presented overturned")
    check(not o2.begin_review("v",
        "unrowed reviewer", REVIEW)["ok"],
        "unrowed reviewer refused")
    check(not o2.begin_review("v",
        REVIEWER, "invented review method")["ok"],
        "unrowed review method refused")
    check(o2.begin_review("v", REVIEWER, REVIEW)["ok"]
        and o2.present("v") == "under_review",
        "under-review apart from overturned")
    check(not o2.overturn_appeal("v",
        "released")["ok"],
        "stay outcome invented at decision refused")
    check(o2.remand_appeal("v", "held")["ok"]
        and o2.present("v") == "remanded",
        "remanded exact, apart from under-review")
    check(o2.begin_review("v", REVIEWER, REVIEW)["ok"]
        and o2.present("v") == "under_review",
        "remanded re-heard exact")
    check(o2.uphold_appeal("v", "held")["ok"]
        and o2.present("v") == "upheld",
        "upheld exact, apart from overturned")
    check(not o2.withdraw_appeal("v",
        WITHDRAWAL)["ok"],
        "upheld never withdrawn")

    # All seven stay handlings at decision.
    for handling in ["held", "stayed",
            "re_heard", "prioritised", "merged",
            "released", "left_unappealed"]:
        var o = Owner.new()
        make(o, "d", "core_game_state_entries",
            handling)
        appeal_ok(o, "d", 100, handling)
        check(not o.overturn_appeal("d",
            "held" if handling != "held"
            else "released")["ok"],
            "stay outcome invented refused "
            + handling)
        var decided: Dictionary = \
            o.overturn_appeal("d", handling)
        check(decided["ok"]
            and o.present("d") == "overturned"
            and decided["outcome"] == handling,
            "overturned exact " + handling)

    # Limited/shared/conditional kinds and
    # grounds bounds.
    var o3 = Owner.new()
    check(make(o3, "p", "core_game_state_entries",
        "held", "limited", 50)["ok"],
        "limited kind exact")
    check(appeal_ok(o3, "p", 50)["ok"],
        "limited under review")
    check(not make(Owner.new(), "x",
        "core_game_state_entries", "held",
        "full", 99)["ok"],
        "full without full grounds refused")
    check(not make(Owner.new(), "x",
        "core_game_state_entries", "held",
        "limited", 100)["ok"],
        "limited at full grounds refused")
    check(not make(Owner.new(), "x",
        "core_game_state_entries", "none")["ok"],
        "no stay handling refused")

    # Temporary lapse apart from withdrawn.
    var o4 = Owner.new()
    make(o4, "t", "core_game_state_entries", "held",
        "temporary", 80)
    appeal_ok(o4, "t", 80)
    check(not o4.lapse_appeal("t",
        "invented lapse trigger")["ok"],
        "unrowed lapse trigger refused")
    check(o4.lapse_appeal("t", LAPSE)["ok"]
        and o4.present("t") == "lapsed",
        "lapsed exact")
    check(not o4.withdraw_appeal("t",
        WITHDRAWAL)["ok"],
        "lapsed never withdrawn")

    # Withdrawal, with and without a rowed
    # unappealed state; pause/step withdrawal
    # refused.
    for rowed in [true, false]:
        var o = Owner.new()
        make(o, "r", "core_game_state_entries",
            "held", "full", 100, rowed)
        appeal_ok(o, "r")
        check(not o.withdraw_appeal("r",
            "invented withdrawal trigger")["ok"],
            "unrowed withdrawal trigger refused")
        check(o.withdraw_appeal("r",
            WITHDRAWAL)["ok"]
            and o.present("r") == "withdrawn",
            "withdrawn exact, never no-appeal")
        check(not o.overturn_appeal("r",
            "held")["ok"],
            "withdrawn never overturned")
    var o5 = Owner.new()
    make(o5, "pause", "pause_step_states")
    appeal_ok(o5, "pause")
    check(not o5.withdraw_appeal("pause",
        WITHDRAWAL)["ok"],
        "pause/step withdrawal refused")

    # Hazard 1: overturned displayed over
    # withdrawn, silently shared review; merged
    # stay handling acceptance.
    var hazard_entries := [
        {"subject": "case one",
            "review_id": "rev-1",
            "appeal_state": "withdrawn",
            "display_state": "overturned",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "core_game_state_entries", "held", "full",
        100, true, hazard_entries)["ok"],
        "overturned over withdrawn hazard refused")
    var shared_entries := [
        {"subject": "case one",
            "review_id": "rev-1",
            "appeal_state": "overturned",
            "display_state": "overturned",
            "case": "first"},
        {"subject": "case two",
            "review_id": "rev-1",
            "appeal_state": "overturned",
            "display_state": "overturned",
            "case": "second"},
    ]
    check(not make(Owner.new(), "h",
        "core_game_state_entries", "held", "full",
        100, true, shared_entries)["ok"],
        "silently shared review refused")
    check(make(Owner.new(), "h",
        "core_game_state_entries", "merged",
        "full", 100, true,
        shared_entries)["ok"],
        "merged stay handling acceptance exact")
    var withdrawn_display := [
        {"subject": "case one",
            "review_id": "rev-1",
            "appeal_state": "withdrawn",
            "display_state": "no_appeal",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "core_game_state_entries", "held", "full",
        100, true, withdrawn_display)["ok"],
        "withdrawn displayed no-appeal refused")

    # No-appeal explicit, never unappealed.
    var o6 = Owner.new()
    var none_made: Dictionary = o6.create_record(
        "na", "core_game_state_entries", "none",
        "none", "none", "none", "none", "none",
        "none", "none", 0, "none", "none", "none",
        "none", "none", "no appeal record", false,
        ["player"], ["save", "load"], [])
    check(none_made["ok"]
        and o6.present("na") == "no_appeal",
        "no-appeal explicit")
    check(not o6.begin_appeal("na",
        APPELLANT, GROUNDS, 100,
        "held")["ok"],
        "no-appeal row cannot appeal")
    var o7 = Owner.new()
    make(o7, "dup", "core_game_state_entries")
    check(not make(o7, "dup",
        "core_game_state_entries")["ok"],
        "duplicate record refused")
    check(not make(Owner.new(), "x",
        "unrowed_surface")["ok"],
        "unrowed surface refused")

    # Save/load roundtrip and forged saves.
    var o8 = Owner.new()
    make(o8, "v", "core_game_state_entries")
    appeal_ok(o8, "v")
    o8.overturn_appeal("v", "held")
    var saved: Dictionary = o8.save_records()
    var o9 = Owner.new()
    check(o9.load_records(saved)["ok"]
        and o9.present("v") == "overturned",
        "roundtrip preserves overturned")
    var forged1: Dictionary = saved.duplicate(true)
    forged1["v"]["state"] = "under_review"
    forged1["v"]["variant"] = "overturned"
    check(not Owner.new().load_records(forged1)["ok"],
        "forged under-review-as-overturned refused")
    var forged2: Dictionary = saved.duplicate(true)
    forged2["v"]["grounds_rule"] = \
        "invented grounds"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged unrowed grounds refused")
    var forged3: Dictionary = saved.duplicate(true)
    forged3["v"]["stay_handling"] = "none"
    check(not Owner.new().load_records(forged3)["ok"],
        "forged invented stay outcome refused")
    var forged3b: Dictionary = saved.duplicate(true)
    forged3b["v"]["appellant"] = "none"
    check(not Owner.new().load_records(forged3b)["ok"],
        "forged unrowed appellant refused")

    var o10 = Owner.new()
    make(o10, "r", "core_game_state_entries",
        "held", "full", 100, false)
    appeal_ok(o10, "r")
    o10.withdraw_appeal("r", WITHDRAWAL)
    var saved_withdrawn: Dictionary = \
        o10.save_records()
    var o11 = Owner.new()
    check(o11.load_records(saved_withdrawn)["ok"]
        and o11.present("r") == "withdrawn",
        "roundtrip preserves withdrawn")
    var forged4: Dictionary = \
        saved_withdrawn.duplicate(true)
    forged4["r"]["variant"] = "no_appeal"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged withdrawn-as-no-appeal refused")
    var forged5: Dictionary = \
        saved_withdrawn.duplicate(true)
    forged5["r"]["variant"] = "unappealed"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged withdrawn-as-unappealed refused")

    var saved_pause: Dictionary = o5.save_records()
    var forged6: Dictionary = \
        saved_pause.duplicate(true)
    forged6["pause"]["state"] = "withdrawn"
    forged6["pause"]["variant"] = "withdrawn"
    check(not Owner.new().load_records(forged6)["ok"],
        "forged pause/step withdrawal refused")

    var saved_lapsed: Dictionary = o4.save_records()
    var o12 = Owner.new()
    check(o12.load_records(saved_lapsed)["ok"]
        and o12.present("t") == "lapsed",
        "roundtrip preserves lapsed")
    var forged7: Dictionary = \
        saved_lapsed.duplicate(true)
    forged7["t"]["variant"] = "withdrawn"
    check(not Owner.new().load_records(forged7)["ok"],
        "forged lapsed-as-withdrawn refused")

    var saved_na: Dictionary = o6.save_records()
    var o13 = Owner.new()
    check(o13.load_records(saved_na)["ok"]
        and o13.present("na") == "no_appeal",
        "roundtrip preserves no-appeal")
    var forged8: Dictionary = saved_na.duplicate(true)
    forged8["na"]["variant"] = "unappealed"
    check(not Owner.new().load_records(forged8)["ok"],
        "forged no-appeal-as-unappealed refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_50_gate fails=0")
    else:
        print("FAIL verify_prompt_1_50_gate fails=", fails)
    quit(1 if fails > 0 else 0)
