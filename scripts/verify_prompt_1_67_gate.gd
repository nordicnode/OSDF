extends SceneTree

## Prompt 1.67 gate: core quorum forms.
## Self-test only, PARTIAL naming
## VERIFY-103-01-F15-1-67-quorum and 70.98.

const Owner := preload(
    "res://scripts/core_quorum_forms_record.gd")
const CTR := "rowed quorum counter"
const BEN := "rowed beneficiary"
const TRIG := "rowed quorum trigger interim basis in words"
const SURFACES := ["title_main_menu",
    "mode_selection", "embark_setup",
    "save_list", "core_option_startup_state"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        threshold: int = 3, duration: int = 10,
        handling: String = "counted") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", CTR, BEN, TRIG,
        kind, scope, threshold, duration,
        "rowed display rule", "rowed recording",
        handling)


func to_quorate(owner, id: String,
        surface: String) -> void:
    make(owner, id, surface)
    owner.propose(id, CTR, BEN, TRIG)
    owner.count_quorum(id, CTR, BEN, 3, 100, 1)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 150, "census 150")
    var impossible := 0
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_reason"]) != "",
                "impossible reason printed")
        for field in ["quorum_subject",
                "quorum_counter",
                "quorum_beneficiary",
                "quorum_trigger",
                "quorum_scope",
                "quorum_threshold",
                "quorum_duration",
                "quorum_display_rule",
                "quorum_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unquorate",
            "unquorate control " + surface)
        check(o.propose("a", CTR, BEN,
            TRIG)["ok"], "propose " + surface)
        check(o.state_of("a") == "proposed",
            "proposed distinct " + surface)
        check(not o.count_quorum("a", CTR, BEN,
            2, 100, 1)["ok"],
            "below threshold refused " + surface)
        check(o.count_quorum("a", CTR, BEN,
            3, 100, 1)["ok"],
            "count full " + surface)
        check(o.state_of("a") == "quorate",
            "quorate apart from proposed")
        check(o.suspend("a", 2)["ok"],
            "suspend " + surface)
        check(o.state_of("a") == "suspended",
            "suspended apart from quorate")
        check(o.recess("a", 3)["ok"],
            "recess " + surface)
        check(o.state_of("a") == "recessed",
            "recessed apart from suspended/void")
        check(not o.lapse("a", 3, 4)["ok"],
            "lapse at threshold refused")
        check(o.lapse("a", 2, 4)["ok"],
            "lapse " + surface)
        check(o.state_of("a") == "lapsed",
            "lapsed apart from quorate")
        check(not o.display_as("a",
            "unquorate")["ok"],
            "lapsed as never-quorate refused")

    var o2 = Owner.new()
    make(o2, "b", "embark_setup")
    check(not o2.propose("b", "invented", BEN,
        TRIG)["ok"], "unrowed counter propose refused")
    check(not o2.propose("b", CTR, "invented",
        TRIG)["ok"], "unrowed beneficiary propose refused")
    check(not o2.propose("b", CTR, BEN,
        "invented")["ok"], "unrowed trigger propose refused")
    check(o2.propose("b", CTR, BEN, TRIG)["ok"],
        "propose exact")
    check(not o2.count_quorum("b", "invented",
        BEN, 3, 100, 1)["ok"],
        "unrowed counter count refused")
    check(not o2.count_quorum("b", CTR,
        "invented", 3, 100, 1)["ok"],
        "unrowed beneficiary count refused")
    check(not o2.count_quorum("b", CTR, BEN,
        2, 100, 1)["ok"], "below threshold refused")
    check(not o2.count_quorum("b", CTR, BEN,
        3, 101, 1)["ok"], "beyond rowed scope refused")
    check(not o2.count_quorum("b", CTR, BEN,
        3, 0, 1)["ok"], "zero scope refused")
    check(not o2.count_quorum("b", CTR, BEN,
        3, 100, 11)["ok"],
        "beyond rowed duration refused")
    check(o2.count_quorum("b", CTR, BEN,
        4, 100, 1)["ok"], "count exact above threshold")
    check(not o2.expire("b", 9)["ok"],
        "early expiry refused")
    check(o2.expire("b", 10)["ok"], "expire exact")
    check(o2.state_of("b") == "expired",
        "expired apart from void/recessed")
    for shown in ["unquorate", "no_quorum",
            "void", "recessed", "quorate", "lapsed"]:
        check(not o2.display_as("b", shown)["ok"],
            "expired as " + shown + " refused")
    check(o2.display_as("b", "expired")["ok"],
        "expired display exact")

    var o3 = Owner.new()
    to_quorate(o3, "c", "mode_selection")
    check(o3.void_quorum("c")["ok"], "void exact")
    for shown in ["quorate", "conditional",
            "proposed", "suspended", "lapsed",
            "recessed", "no_quorum",
            "unquorate", "expired"]:
        check(not o3.display_as("c", shown)["ok"],
            "void as " + shown + " refused")
    check(o3.display_as("c", "void")["ok"],
        "void display exact")
    make(o3, "d", "mode_selection")
    check(not o3.share_with("c", "d")["ok"],
        "silently shared quorum refused")
    var o4 = Owner.new()
    make(o4, "e", "mode_selection",
        "full", 100, 3, 10, "merged")
    make(o4, "f", "mode_selection")
    check(o4.share_with("e", "f")["ok"],
        "merged shared acceptance exact")

    var o5 = Owner.new()
    make(o5, "g", "title_main_menu",
        "conditional", 50, 3, 10)
    o5.propose("g", CTR, BEN, TRIG)
    check(o5.count_quorum("g", CTR, BEN,
        3, 50, 1)["ok"], "conditional count exact")
    check(o5.state_of("g") == "conditional",
        "conditional apart from quorate/void")
    check(o5.settle_conditional("g")["ok"],
        "conditional settle exact")
    check(o5.state_of("g") == "quorate",
        "settled quorate exact")

    for handling in ["counted", "re_examined",
            "prioritised", "divided", "merged",
            "recessed", "left_unquorate"]:
        var oh = Owner.new()
        make(oh, "h", "embark_setup",
            "full", 100, 3, 10, handling)
        oh.propose("h", CTR, BEN, TRIG)
        oh.count_quorum("h", CTR, BEN, 3, 100, 1)
        check(oh.void_quorum("h")["ok"],
            "handling void leg " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "embark_setup",
            "full", 100, 3, 10, handling)
        oh2.propose("h", CTR, BEN, TRIG)
        oh2.count_quorum("h", CTR, BEN, 3, 100, 1)
        check(oh2.expire("h", 10)["ok"],
            "handling expire leg " + handling)

    var o6 = Owner.new()
    check(not make(o6, "i", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o6, "i",
        "save_list", "invented")["ok"],
        "unrowed kind refused")
    check(not make(o6, "i",
        "save_list", "full", 99)["ok"],
        "full scope invented refused")
    check(not make(o6, "i",
        "save_list", "limited", 100)["ok"],
        "limited scope invented refused")
    check(not make(o6, "i",
        "save_list", "full", 100, 0)["ok"],
        "zero threshold refused")
    check(not make(o6, "i",
        "save_list", "full", 100, 3, 0)["ok"],
        "zero duration refused")
    check(not o6.define_record("i",
        "save_list", "s", CTR, BEN,
        TRIG, "full", 100, 3, 10, "d", "r",
        "invented")["ok"], "unrowed handling refused")
    check(o6.define_record("none1",
        "core_option_startup_state", "", "", "",
        "", "none", 0, 0, 0,
        "rowed display rule", "rowed recording",
        "none")["ok"], "no-quorum define exact")
    check(o6.state_of("none1") == "no_quorum",
        "no-quorum explicit not collapsed")
    check(not o6.propose("none1", CTR, BEN,
        TRIG)["ok"], "no-quorum propose refused")
    check(not o6.display_as("none1",
        "unquorate")["ok"],
        "no-quorum as unquorate refused")
    check(not o6.define_record("none2",
        "core_option_startup_state", "s", "", "",
        "", "none", 0, 0, 0, "d", "r",
        "none")["ok"],
        "no-quorum carrying subject refused")

    var o7 = Owner.new()
    to_quorate(o7, "j", "embark_setup")
    o7.expire("j", 10)
    var saved: Dictionary = o7.save_record("j")
    var o8 = Owner.new()
    check(o8.load_record(saved)["ok"],
        "roundtrip load exact")
    check(o8.state_of("j") == "expired",
        "roundtrip preserving expired")
    var forged := saved.duplicate(true)
    forged["id"] = "j2"
    forged["state"] = "unquorate"
    check(not o8.load_record(forged)["ok"],
        "forged expired-as-unquorate refused")
    forged = saved.duplicate(true)
    forged["id"] = "j3"
    forged["state"] = "no_quorum"
    check(not o8.load_record(forged)["ok"],
        "forged expired-as-no-quorum refused")
    forged = saved.duplicate(true)
    forged["id"] = "j4"
    forged["state"] = "quorate"
    forged["ever_quorate"] = false
    check(not o8.load_record(forged)["ok"],
        "forged quorate-never-counted refused")
    forged = saved.duplicate(true)
    forged["id"] = "j5"
    forged["state"] = "lapsed"
    forged["ever_quorate"] = false
    check(not o8.load_record(forged)["ok"],
        "forged lapsed-never-quorate refused")
    forged = saved.duplicate(true)
    forged["id"] = "j6"
    forged["scope"] = 101
    check(not o8.load_record(forged)["ok"],
        "forged invented-scope refused")
    forged = saved.duplicate(true)
    forged["id"] = "j7"
    forged["threshold"] = 0
    check(not o8.load_record(forged)["ok"],
        "forged invented-threshold refused")
    forged = saved.duplicate(true)
    forged["id"] = "j8"
    forged["duration"] = 0
    check(not o8.load_record(forged)["ok"],
        "forged invented-duration refused")
    var o10 = Owner.new()
    o10.define_record("n",
        "core_option_startup_state", "", "", "",
        "", "none", 0, 0, 0,
        "rowed display rule", "rowed recording",
        "none")
    forged = o10.save_record("n")
    forged["id"] = "n2"
    forged["counter"] = CTR
    check(not o8.load_record(forged)["ok"],
        "forged no-quorum-carrying-counter refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-103-01-F15-1-67-quorum"
    check(reg.count(needle) >= 1,
        "register row present")
    print("register row occurrences=",
        reg.count(needle))
    if fails == 0:
        print("PASS PARTIAL prompt 1.67 gate: ",
            "self-test only, PARTIAL naming ",
            needle, " and 70.98")
    else:
        print("FAIL prompt 1.67 gate fails=", fails)
    quit(0 if fails == 0 else 1)
