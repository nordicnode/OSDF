extends SceneTree

## Prompt 1.66 gate: core adjournment forms.
## Self-test only, PARTIAL naming
## VERIFY-102-01-F15-1-66-adjournment and 70.97.

const Owner := preload(
    "res://scripts/core_adjournment_forms_record.gd")
const ATT := "rowed adjourner"
const BEN := "rowed beneficiary"
const TRIG := "rowed adjournment trigger interim basis in words"
const COND := "rowed resumption condition interim basis in words"
const SURFACES := ["core_game_mode_title_surfaces",
    "embark_continue_flows",
    "pause_speed_states",
    "fortress_adventure_entry_points",
    "core_session_totals"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        duration: int = 10,
        handling: String = "resumed") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", ATT, BEN, TRIG,
        kind, scope, COND, duration,
        "rowed display rule", "rowed recording",
        handling)


func to_adjourned(owner, id: String,
        surface: String) -> void:
    make(owner, id, surface)
    owner.propose(id, ATT, BEN, TRIG)
    owner.adjourn(id, ATT, BEN, 100, 1)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 150, "census 150")
    var impossible := 0
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_reason"]) != "",
                "impossible reason printed")
        for field in ["adjourned_subject",
                "adjourner",
                "adjournment_beneficiary",
                "adjournment_trigger",
                "adjournment_scope",
                "resumption_condition",
                "adjournment_duration",
                "adjournment_display_rule",
                "adjournment_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unadjourned",
            "unadjourned control " + surface)
        check(o.propose("a", ATT, BEN,
            TRIG)["ok"], "propose " + surface)
        check(o.state_of("a") == "proposed",
            "proposed distinct " + surface)
        check(o.adjourn("a", ATT, BEN, 100, 1)["ok"],
            "adjourn full " + surface)
        check(o.state_of("a") == "adjourned",
            "adjourned apart from proposed")
        check(o.suspend("a", 2)["ok"],
            "suspend " + surface)
        check(o.state_of("a") == "suspended",
            "suspended apart from adjourned")
        check(o.recess("a", 3)["ok"],
            "recess " + surface)
        check(o.state_of("a") == "recessed",
            "recessed apart from suspended/void")
        check(not o.resume("a", "invented", 4)["ok"],
            "unrowed resumption condition refused")
        check(o.resume("a", COND, 4)["ok"],
            "resume " + surface)
        check(o.state_of("a") == "resumed",
            "resumed apart from adjourned")
        check(not o.display_as("a",
            "unadjourned")["ok"],
            "resumed as never-adjourned refused")

    var o2 = Owner.new()
    make(o2, "b", "embark_continue_flows")
    check(not o2.propose("b", "invented", BEN,
        TRIG)["ok"], "unrowed adjourner propose refused")
    check(not o2.propose("b", ATT, "invented",
        TRIG)["ok"], "unrowed beneficiary propose refused")
    check(not o2.propose("b", ATT, BEN,
        "invented")["ok"], "unrowed trigger propose refused")
    check(o2.propose("b", ATT, BEN, TRIG)["ok"],
        "propose exact")
    check(not o2.adjourn("b", "invented", BEN,
        100, 1)["ok"], "unrowed adjourner adjourn refused")
    check(not o2.adjourn("b", ATT, "invented",
        100, 1)["ok"], "unrowed beneficiary adjourn refused")
    check(not o2.adjourn("b", ATT, BEN,
        101, 1)["ok"], "beyond rowed scope refused")
    check(not o2.adjourn("b", ATT, BEN,
        0, 1)["ok"], "zero scope refused")
    check(not o2.adjourn("b", ATT, BEN,
        100, 11)["ok"], "beyond rowed duration refused")
    check(o2.adjourn("b", ATT, BEN, 100, 1)["ok"],
        "adjourn exact")
    check(not o2.expire("b", 9)["ok"],
        "early expiry refused")
    check(o2.expire("b", 10)["ok"], "expire exact")
    check(o2.state_of("b") == "expired",
        "expired apart from void/recessed")
    for shown in ["unadjourned", "no_adjournment",
            "void", "recessed", "resumed"]:
        check(not o2.display_as("b", shown)["ok"],
            "expired as " + shown + " refused")
    check(o2.display_as("b", "expired")["ok"],
        "expired display exact")

    var o3 = Owner.new()
    to_adjourned(o3, "c", "pause_speed_states")
    check(o3.void_adjournment("c")["ok"], "void exact")
    for shown in ["resumed", "conditional",
            "adjourned", "proposed", "suspended",
            "recessed", "no_adjournment",
            "unadjourned", "expired"]:
        check(not o3.display_as("c", shown)["ok"],
            "void as " + shown + " refused")
    check(o3.display_as("c", "void")["ok"],
        "void display exact")
    make(o3, "d", "pause_speed_states")
    check(not o3.share_with("c", "d")["ok"],
        "silently shared adjournment refused")
    var o4 = Owner.new()
    make(o4, "e", "pause_speed_states",
        "full", 100, 10, "merged")
    make(o4, "f", "pause_speed_states")
    check(o4.share_with("e", "f")["ok"],
        "merged shared acceptance exact")

    var o5 = Owner.new()
    make(o5, "g", "core_game_mode_title_surfaces",
        "conditional", 50, 10)
    o5.propose("g", ATT, BEN, TRIG)
    check(o5.adjourn("g", ATT, BEN, 50, 1)["ok"],
        "conditional adjourn exact")
    check(o5.state_of("g") == "conditional",
        "conditional apart from adjourned/void")
    check(o5.settle_conditional("g")["ok"],
        "conditional settle exact")
    check(o5.state_of("g") == "adjourned",
        "settled adjourned exact")

    for handling in ["resumed", "re_examined",
            "prioritised", "divided", "merged",
            "recessed", "left_unadjourned"]:
        var oh = Owner.new()
        make(oh, "h", "embark_continue_flows",
            "full", 100, 10, handling)
        oh.propose("h", ATT, BEN, TRIG)
        oh.adjourn("h", ATT, BEN, 100, 1)
        check(oh.void_adjournment("h")["ok"],
            "handling void leg " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "embark_continue_flows",
            "full", 100, 10, handling)
        oh2.propose("h", ATT, BEN, TRIG)
        oh2.adjourn("h", ATT, BEN, 100, 1)
        check(oh2.expire("h", 10)["ok"],
            "handling expire leg " + handling)

    var o6 = Owner.new()
    check(not make(o6, "i", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o6, "i",
        "core_session_totals", "invented")["ok"],
        "unrowed kind refused")
    check(not make(o6, "i",
        "core_session_totals", "full", 99)["ok"],
        "full scope invented refused")
    check(not make(o6, "i",
        "core_session_totals", "limited", 100)["ok"],
        "limited scope invented refused")
    check(not make(o6, "i",
        "core_session_totals", "full", 100, 0)["ok"],
        "zero duration refused")
    check(not o6.define_record("i",
        "core_session_totals", "s", ATT, BEN,
        TRIG, "full", 100, COND, 10, "d", "r",
        "invented")["ok"], "unrowed handling refused")
    check(o6.define_record("none1",
        "core_session_totals", "", "", "", "",
        "none", 0, "", 0, "rowed display rule",
        "rowed recording", "none")["ok"],
        "no-adjournment define exact")
    check(o6.state_of("none1") == "no_adjournment",
        "no-adjournment explicit not collapsed")
    check(not o6.propose("none1", ATT, BEN,
        TRIG)["ok"], "no-adjournment propose refused")
    check(not o6.display_as("none1",
        "unadjourned")["ok"],
        "no-adjournment as unadjourned refused")
    check(not o6.define_record("none2",
        "core_session_totals", "s", "", "", "",
        "none", 0, "", 0, "d", "r", "none")["ok"],
        "no-adjournment carrying subject refused")

    var o7 = Owner.new()
    to_adjourned(o7, "j", "embark_continue_flows")
    o7.expire("j", 10)
    var saved: Dictionary = o7.save_record("j")
    var o8 = Owner.new()
    check(o8.load_record(saved)["ok"],
        "roundtrip load exact")
    check(o8.state_of("j") == "expired",
        "roundtrip preserving expired")
    var forged := saved.duplicate(true)
    forged["id"] = "j2"
    forged["state"] = "unadjourned"
    check(not o8.load_record(forged)["ok"],
        "forged expired-as-unadjourned refused")
    forged = saved.duplicate(true)
    forged["id"] = "j3"
    forged["state"] = "no_adjournment"
    check(not o8.load_record(forged)["ok"],
        "forged expired-as-no-adjournment refused")
    forged = saved.duplicate(true)
    forged["id"] = "j4"
    forged["state"] = "resumed"
    forged["ever_adjourned"] = false
    check(not o8.load_record(forged)["ok"],
        "forged resumed-never-adjourned refused")
    forged = saved.duplicate(true)
    forged["id"] = "j5"
    forged["scope"] = 101
    check(not o8.load_record(forged)["ok"],
        "forged invented-scope refused")
    forged = saved.duplicate(true)
    forged["id"] = "j6"
    forged["duration"] = 0
    check(not o8.load_record(forged)["ok"],
        "forged invented-duration refused")
    var o10 = Owner.new()
    o10.define_record("n", "core_session_totals",
        "", "", "", "", "none", 0, "", 0,
        "rowed display rule", "rowed recording",
        "none")
    forged = o10.save_record("n")
    forged["id"] = "n2"
    forged["adjourner"] = ATT
    check(not o8.load_record(forged)["ok"],
        "forged no-adjournment-carrying-adjourner refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-102-01-F15-1-66-adjournment"
    check(reg.count(needle) >= 1,
        "register row present")
    print("register row occurrences=",
        reg.count(needle))
    if fails == 0:
        print("PASS PARTIAL prompt 1.66 gate: ",
            "self-test only, PARTIAL naming ",
            needle, " and 70.97")
    else:
        print("FAIL prompt 1.66 gate fails=", fails)
    quit(0 if fails == 0 else 1)
