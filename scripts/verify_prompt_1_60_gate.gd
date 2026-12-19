extends SceneTree

## Prompt 1.60 gate: core waiver forms.
## Self-test only, PARTIAL naming
## VERIFY-96-01-F15-1-60-waiver and 70.91.

const Owner := preload(
    "res://scripts/core_waiver_record.gd")
const PARTY := "rowed waiving party"
const TRIG := "rowed waiver trigger interim basis in words"
const REINSTATE := "rowed reinstatement rule interim basis in words"
const SURFACES := ["main_menu_entries",
    "mode_selection_lists",
    "world_creation_entries",
    "start_playing_lists",
    "core_option_entries"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        effective: int = 10, duration: int = 10,
        handling: String = "held") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", PARTY, TRIG,
        kind, scope, effective, duration, REINSTATE, "rowed consequence",
        "rowed display rule", "rowed recording",
        handling)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 150, "census 150")
    var impossible := 0
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_reason"]) != "",
                "impossible reason printed")
        for field in ["waived_subject",
                "waiving_party", "waiver_trigger",
                "waiver_scope", "waiver_duration",
                "reinstatement_rule",
                "waiver_consequence",
                "waiver_display_rule",
                "waiver_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unwaived",
            "unwaived control " + surface)
        check(o.offer("a", PARTY,
            TRIG)["ok"], "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        var d: Dictionary = o.waive(
            "a", PARTY, TRIG, 100, 10)
        if surface == "core_option_entries":
            check(not d["ok"],
                "core-option waiver refused")
        else:
            check(d["ok"], "waive full " + surface)
            check(o.state_of("a") == "waived",
                "waived apart from offered")
            check(o.granted_scope_of("a") == 100,
                "granted scope exact")
            check(not o.activate("a", PARTY,
                9)["ok"],
                "activation before effective date refused")
            var e: Dictionary = o.activate(
                "a", PARTY, 10)
            if surface == "main_menu_entries":
                check(not e["ok"],
                    "main-menu activation refused")
                check(o.refuse("a", PARTY,
                    REINSTATE)["ok"],
                    "refuse " + surface)
                check(o.state_of("a") == "refused",
                    "refused apart from waived/void")
            else:
                check(e["ok"], "activate " + surface)
                check(o.state_of("a") == "active",
                    "active apart from waived")
                check(not o.reinstate("a", PARTY,
                    REINSTATE)["ok"],
                    "reinstate from active refused " + surface)
                check(o.void_case("a", PARTY)["ok"],
                    "void " + surface)
                check(not o.reinstate("a", "invented",
                    REINSTATE)["ok"],
                    "unrowed party reinstate refused")
                check(not o.reinstate("a", PARTY,
                    "invented")["ok"],
                    "unrowed reinstatement rule refused")
                check(o.reinstate("a", PARTY,
                    REINSTATE)["ok"],
                    "reinstate " + surface)
                check(o.state_of("a") == "reinstated",
                    "reinstated apart from active/void")

    var o2 = Owner.new()
    make(o2, "b", "world_creation_entries")
    check(not o2.offer("b", "invented",
        TRIG)["ok"], "unrowed waiving party offer refused")
    check(not o2.offer("b", PARTY,
        "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", PARTY, TRIG)
    check(not o2.waive("b", "invented",
        TRIG, 100, 10)["ok"],
        "unrowed waiving party waiver refused")
    check(not o2.waive("b", PARTY,
        "invented", 100, 10)["ok"],
        "beyond unrowed trigger waiver refused")
    check(not o2.waive("b", PARTY,
        TRIG, 101, 10)["ok"],
        "beyond unrowed scope refused")
    check(not o2.waive("b", PARTY,
        TRIG, 0, 10)["ok"],
        "zero scope refused")
    check(not o2.waive("b", PARTY,
        TRIG, 100, 9)["ok"],
        "before effective date refused")
    check(not o2.waive("b", PARTY,
        TRIG, 100, 11)["ok"],
        "beyond effective date refused")
    check(o2.waive("b", PARTY, TRIG,
        100, 10)["ok"], "waive exact")
    check(not o2.activate("b", "invented", 10)["ok"],
        "unrowed waiving party activation refused")
    check(not o2.activate("b", PARTY, 20)["ok"],
        "activation after window refused")
    check(o2.activate("b", PARTY, 10)["ok"],
        "activate exact")
    check(o2.void_case("b", PARTY)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-waiver")
    check(not o2.display("b", "active")["ok"],
        "active over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "refused")["ok"],
        "void as refused refused")
    check(not o2.display("b", "reinstated")["ok"],
        "void as reinstated refused")
    check(not o2.display("b", "no_waiver")["ok"],
        "void as no-waiver refused")
    check(not o2.display("b", "unwaived")["ok"],
        "void as never-waived refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "world_creation_entries")
    o2.offer("c", PARTY, TRIG)
    o2.waive("c", PARTY, TRIG, 100, 10)
    o2.activate("c", PARTY, 10)
    check(not o2.display("c", "active", "b")["ok"],
        "silently shared waiver refused")
    check(o2.offer("b", PARTY,
        TRIG)["ok"], "void re-examined")
    check(o2.waive("b", PARTY, TRIG,
        60, 10, true)["ok"],
        "conditional waiver exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from waived/void")
    check(o2.granted_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b",
        "invented")["ok"],
        "unrowed waiving party settle refused")
    check(o2.settle_condition("b", PARTY)["ok"],
        "condition settles")
    check(o2.state_of("b") == "waived",
        "settled waived exact")
    check(not o2.refuse("b", PARTY,
        "invented")["ok"],
        "unrowed reinstatement rule refused")
    check(o2.refuse("b", PARTY, REINSTATE)["ok"],
        "refuse exact")
    check(o2.state_of("b") == "refused",
        "refused apart from void/expired")
    check(o2.offer("b", PARTY,
        TRIG)["ok"], "refused re-examined")
    o2.waive("b", PARTY, TRIG, 60, 10)
    check(o2.expire("b", 20)["ok"], "expire exact")
    check(o2.reinstate("b", PARTY, REINSTATE)["ok"],
        "reinstate exact")
    check(o2.state_of("b") == "reinstated",
        "reinstated apart from void/expired/refused")
    var o3 = Owner.new()
    make(o3, "m1", "start_playing_lists",
        "shared", 50, 10, 10, "merged")
    make(o3, "m2", "start_playing_lists",
        "shared", 50, 10, 10, "merged")
    o3.offer("m1", PARTY, TRIG)
    o3.waive("m1", PARTY, TRIG, 50, 10)
    check(o3.display("m1", "waived", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "world_creation_entries",
        "temporary", 80, 10, 10)
    oe.offer("e", PARTY, TRIG)
    oe.waive("e", PARTY, TRIG, 80, 10)
    check(not oe.expire("e", 19)["ok"],
        "early expiry invented refused")
    check(oe.expire("e", 20)["ok"], "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from reinstated/void")
    check(not oe.display("e", "no_waiver")["ok"],
        "expired as no-waiver refused")
    check(not oe.display("e", "unwaived")["ok"],
        "expired as merely unwaived refused")
    check(not oe.display("e", "reinstated")["ok"],
        "expired as reinstated refused")
    check(oe.reinstate("e", PARTY, REINSTATE)["ok"],
        "expired reinstated exact")
    check(oe.state_of("e") == "reinstated",
        "reinstated apart from expired/unwaived")
    check(oe.offer("e", PARTY, TRIG)["ok"],
        "reinstated re-offered")

    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "reinstated", "left_unwaived"]:
        var oh = Owner.new()
        make(oh, "h", "world_creation_entries",
            "limited", 40, 10, 10, handling)
        oh.offer("h", PARTY, TRIG)
        oh.waive("h", PARTY, TRIG, 40, 10)
        oh.activate("h", PARTY, 10)
        check(oh.void_case("h", PARTY)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "world_creation_entries",
            "limited", 40, 10, 10, handling)
        oh2.offer("h", PARTY, TRIG)
        check(oh2.waive("h", PARTY,
            TRIG, 40, 10)["ok"],
            "waive handling " + handling)
        check(oh2.refuse("h", PARTY, REINSTATE)["ok"],
            "refuse handling " + handling)
        check(oh2.state_of("h") == "refused",
            "refused handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1", "world_creation_entries",
        "full", 99)["ok"], "full scope 99 refused")
    check(not make(o5, "k2", "world_creation_entries",
        "limited", 100)["ok"], "limited 100 refused")
    check(make(o5, "k3", "world_creation_entries",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "world_creation_entries",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "world_creation_entries")["ok"],
        "duplicate refused")
    check(not make(o5, "k6", "world_creation_entries",
        "limited", 40, 0, 10)["ok"],
        "zero effective date refused")
    check(not make(o5, "k7", "world_creation_entries",
        "limited", 40, 10, 0)["ok"],
        "zero window refused")

    var o6 = Owner.new()
    check(o6.define_record("n",
        "world_creation_entries", "", "", "",
        "none", 0, 0, 0, "", "", "", "", "none")["ok"],
        "no-waiver define")
    check(o6.state_of("n") == "no_waiver",
        "no-waiver explicit, not unwaived")
    check(not o6.display("n", "unwaived")["ok"],
        "no-waiver collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "world_creation_entries",
        "temporary", 80, 10, 10)
    o7src.offer("b", PARTY, TRIG)
    o7src.waive("b", PARTY, TRIG, 80, 10)
    o7src.expire("b", 20)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "expired",
        "roundtrip preserves expired")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "unwaived"
    forged["records"]["b"]["granted_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unwaived", "offered", "waived",
        "expired", "unwaived"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-unwaived refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = ["active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged active-never-offered refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["granted_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "world_creation_entries")
    o8.offer("r", PARTY, TRIG)
    o8.waive("r", PARTY, TRIG, 100, 10)
    o8.void_case("r", PARTY)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "active"
    forged["records"]["r"]["granted_scope"] = 100
    forged["records"]["r"]["history"] = [
        "unwaived", "offered", "waived",
        "void", "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-active refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "core_option_entries"
    forged["records"]["b"]["state"] = "waived"
    forged["records"]["b"]["history"] = [
        "unwaived", "offered", "waived"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged core-option waiver refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "main_menu_entries"
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = [
        "unwaived", "offered", "waived",
        "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged main-menu activation refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-96-01-F15-1-60-waiver"
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_60_gate fails=0")
    else:
        print("FAIL verify_prompt_1_60_gate fails=", fails)
    quit(1 if fails > 0 else 0)
