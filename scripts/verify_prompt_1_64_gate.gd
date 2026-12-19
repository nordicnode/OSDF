extends SceneTree

## Prompt 1.64 gate: core nomination forms.
## Self-test only, PARTIAL naming
## VERIFY-100-01-F15-1-64-nomination and 70.95.

const Owner := preload(
    "res://scripts/core_nomination_forms_record.gd")
const ATT := "rowed nominator"
const BEN := "rowed beneficiary"
const TRIG := "rowed nomination trigger interim basis in words"
const RULE := "rowed withdrawal rule interim basis in words"
const IDENT := "rowed nomination nominee interim"
const SURFACES := ["core_fortress_mode_screens",
    "embark_world_entries",
    "main_menu_mode_choices",
    "fortress_adventurer_entries",
    "core_announcement_surfaces"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        start: int = 10, term: int = 10,
        handling: String = "nominated") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", ATT, BEN, TRIG,
        kind, scope, IDENT, start, term, RULE,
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
        for field in ["nominated_subject",
                "nominator",
                "nomination_beneficiary",
                "nomination_trigger",
                "nomination_scope",
                "nomination_nominee",
                "nomination_term",
                "withdrawal_rule",
                "nomination_display_rule",
                "nomination_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unnominated",
            "unnominated control " + surface)
        check(o.propose("a", ATT, BEN,
            TRIG)["ok"], "propose " + surface)
        check(o.state_of("a") == "proposed",
            "proposed distinct " + surface)
        var d: Dictionary = o.nominate(
            "a", ATT, BEN, TRIG, 100, IDENT, 10)
        if surface == "core_announcement_surfaces":
            check(not d["ok"],
                "core-announcement nomination refused")
        else:
            check(d["ok"], "nominate full " + surface)
            check(o.state_of("a") == "nominated",
                "nominated apart from proposed")
            check(o.nominated_scope_of("a") == 100,
                "nominated scope exact")
            check(not o.confirm("a", ATT,
                9)["ok"],
                "confirmation before start refused")
            var e: Dictionary = o.confirm(
                "a", ATT, 10)
            if surface == "main_menu_mode_choices":
                check(not e["ok"],
                    "main-menu/mode-choice confirmation refused")
                check(o.refuse("a", ATT,
                    RULE)["ok"],
                    "refuse " + surface)
                check(o.state_of("a") == "refused",
                    "refused apart from nominated/void")
            else:
                check(e["ok"], "confirm " + surface)
                check(o.state_of("a") == "confirmed",
                    "confirmed apart from nominated")
                check(not o.withdraw("a", "invented",
                    RULE)["ok"],
                    "unrowed nominator withdraw refused")
                check(not o.withdraw("a", ATT,
                    "invented")["ok"],
                    "unrowed withdrawal rule refused")
                check(o.void_case("a", ATT)["ok"],
                    "void " + surface)
                check(o.state_of("a") == "void",
                    "void apart from confirmed/withdrawn")

    var o2 = Owner.new()
    make(o2, "b", "embark_world_entries")
    check(not o2.propose("b", "invented", BEN,
        TRIG)["ok"], "unrowed nominator propose refused")
    check(not o2.propose("b", ATT, "invented",
        TRIG)["ok"], "unrowed beneficiary propose refused")
    check(not o2.propose("b", ATT, BEN,
        "invented")["ok"],
        "unrowed trigger propose refused")
    o2.propose("b", ATT, BEN, TRIG)
    check(not o2.nominate("b", "invented", BEN,
        TRIG, 100, IDENT, 10)["ok"],
        "unrowed nominator nominate refused")
    check(not o2.nominate("b", ATT, "invented",
        TRIG, 100, IDENT, 10)["ok"],
        "unrowed beneficiary nominate refused")
    check(not o2.nominate("b", ATT, BEN,
        "invented", 100, IDENT, 10)["ok"],
        "beyond unrowed trigger nominate refused")
    check(not o2.nominate("b", ATT, BEN,
        TRIG, 101, IDENT, 10)["ok"],
        "beyond unrowed scope refused")
    check(not o2.nominate("b", ATT, BEN,
        TRIG, 100, "invented", 10)["ok"],
        "beyond unrowed nominee refused")
    check(not o2.nominate("b", ATT, BEN,
        TRIG, 0, IDENT, 10)["ok"],
        "zero scope refused")
    check(not o2.nominate("b", ATT, BEN,
        TRIG, 100, IDENT, 9)["ok"],
        "before start refused")
    check(not o2.nominate("b", ATT, BEN,
        TRIG, 100, IDENT, 11)["ok"],
        "beyond term start refused")
    check(o2.nominate("b", ATT, BEN, TRIG,
        100, IDENT, 10)["ok"], "nominate exact")
    check(not o2.confirm("b", "invented", 10)["ok"],
        "unrowed nominator confirmation refused")
    check(not o2.confirm("b", ATT, 20)["ok"],
        "confirmation after term refused")
    check(o2.confirm("b", ATT, 10)["ok"],
        "confirm exact")
    check(o2.void_case("b", ATT)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-nomination")
    check(not o2.display("b", "confirmed")["ok"],
        "confirmed over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "refused")["ok"],
        "void as refused refused")
    check(not o2.display("b", "withdrawn")["ok"],
        "void as withdrawn refused")
    check(not o2.display("b", "no_nomination")["ok"],
        "void as no-nomination refused")
    check(not o2.display("b", "unnominated")["ok"],
        "void as never-nominated refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "embark_world_entries")
    o2.propose("c", ATT, BEN, TRIG)
    o2.nominate("c", ATT, BEN, TRIG, 100, IDENT, 10)
    o2.confirm("c", ATT, 10)
    check(not o2.display("c", "confirmed", "b")["ok"],
        "silently shared nomination refused")
    check(o2.propose("b", ATT, BEN,
        TRIG)["ok"], "void re-examined")
    check(o2.nominate("b", ATT, BEN, TRIG,
        60, IDENT, 10, true)["ok"],
        "conditional nomination exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from nominated/void")
    check(o2.nominated_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b",
        "invented")["ok"],
        "unrowed nominator settle refused")
    check(o2.settle_condition("b", ATT)["ok"],
        "condition settles")
    check(o2.state_of("b") == "nominated",
        "settled nominated exact")
    check(not o2.refuse("b", ATT,
        "invented")["ok"],
        "unrowed withdrawal rule refused")
    check(o2.refuse("b", ATT, RULE)["ok"],
        "refuse exact")
    check(o2.state_of("b") == "refused",
        "refused apart from void/expired")
    check(o2.propose("b", ATT, BEN,
        TRIG)["ok"], "refused re-examined")
    o2.nominate("b", ATT, BEN, TRIG, 60, IDENT, 10)
    check(o2.withdraw("b", ATT, RULE)["ok"],
        "withdraw exact")
    check(o2.state_of("b") == "withdrawn",
        "withdrawn apart from void/expired/refused")
    check(not o2.display("b", "unnominated")["ok"],
        "withdrawn as never-nominated refused")
    check(o2.propose("b", ATT, BEN,
        TRIG)["ok"], "withdrawn re-proposed")
    o2.nominate("b", ATT, BEN, TRIG, 60, IDENT, 10)
    check(o2.expire("b", ATT, RULE, 20)["ok"],
        "expire exact")
    check(o2.state_of("b") == "expired",
        "expired apart from withdrawn/void")
    var o3 = Owner.new()
    make(o3, "m1", "fortress_adventurer_entries",
        "shared", 50, 10, 10, "merged")
    make(o3, "m2", "fortress_adventurer_entries",
        "shared", 50, 10, 10, "merged")
    o3.propose("m1", ATT, BEN, TRIG)
    o3.nominate("m1", ATT, BEN, TRIG, 50, IDENT, 10)
    check(o3.display("m1", "nominated", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "embark_world_entries",
        "temporary", 80, 10, 10)
    oe.propose("e", ATT, BEN, TRIG)
    oe.nominate("e", ATT, BEN, TRIG, 80, IDENT, 10)
    check(not oe.expire("e", ATT, RULE, 19)["ok"],
        "early expiry invented refused")
    check(not oe.expire("e", ATT, "invented", 20)["ok"],
        "unrowed withdrawal rule outcome refused")
    check(oe.expire("e", ATT, RULE, 20)["ok"],
        "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from withdrawn/void")
    check(not oe.display("e", "no_nomination")["ok"],
        "expired as no-nomination refused")
    check(not oe.display("e", "unnominated")["ok"],
        "expired as merely unnominated refused")
    check(not oe.display("e", "withdrawn")["ok"],
        "expired as withdrawn refused")
    check(oe.propose("e", ATT, BEN, TRIG)["ok"],
        "expired re-proposed")

    for handling in ["nominated", "re_examined",
            "prioritised", "divided", "merged",
            "withdrawn", "left_unnominated"]:
        var oh = Owner.new()
        make(oh, "h", "embark_world_entries",
            "limited", 40, 10, 10, handling)
        oh.propose("h", ATT, BEN, TRIG)
        oh.nominate("h", ATT, BEN, TRIG, 40, IDENT, 10)
        oh.confirm("h", ATT, 10)
        check(oh.void_case("h", ATT)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "embark_world_entries",
            "limited", 40, 10, 10, handling)
        oh2.propose("h", ATT, BEN, TRIG)
        check(oh2.nominate("h", ATT, BEN,
            TRIG, 40, IDENT, 10)["ok"],
            "nominate handling " + handling)
        check(oh2.refuse("h", ATT, RULE)["ok"],
            "refuse handling " + handling)
        check(oh2.state_of("h") == "refused",
            "refused handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1", "embark_world_entries",
        "full", 99)["ok"], "full scope 99 refused")
    check(not make(o5, "k2", "embark_world_entries",
        "limited", 100)["ok"], "limited 100 refused")
    check(make(o5, "k3", "embark_world_entries",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "embark_world_entries",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "embark_world_entries")["ok"],
        "duplicate refused")
    check(not make(o5, "k6", "embark_world_entries",
        "limited", 40, 0, 10)["ok"],
        "zero start refused")
    check(not make(o5, "k7", "embark_world_entries",
        "limited", 40, 10, 0)["ok"],
        "zero term refused")

    var o6 = Owner.new()
    check(o6.define_record("n", "embark_world_entries",
        "", "", "", "", "none", 0, "", 0, 0,
        "", "", "", "none")["ok"],
        "no-nomination define")
    check(o6.state_of("n") == "no_nomination",
        "no-nomination explicit, not unnominated")
    check(not o6.display("n", "unnominated")["ok"],
        "no-nomination collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "embark_world_entries",
        "temporary", 80, 10, 10)
    o7src.propose("b", ATT, BEN, TRIG)
    o7src.nominate("b", ATT, BEN, TRIG, 80, IDENT, 10)
    o7src.expire("b", ATT, RULE, 20)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "expired",
        "roundtrip preserves expired")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "unnominated"
    forged["records"]["b"]["nominated_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unnominated", "proposed", "nominated",
        "expired", "unnominated"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-unnominated refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "no_nomination"
    forged["records"]["b"]["nominated_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unnominated", "proposed", "nominated",
        "expired", "no_nomination"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-no-nomination refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "confirmed"
    forged["records"]["b"]["history"] = ["confirmed"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged confirmed-never-proposed refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["nominated_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "embark_world_entries")
    o8.propose("r", ATT, BEN, TRIG)
    o8.nominate("r", ATT, BEN, TRIG, 100, IDENT, 10)
    o8.void_case("r", ATT)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "confirmed"
    forged["records"]["r"]["nominated_scope"] = 100
    forged["records"]["r"]["history"] = [
        "unnominated", "proposed", "nominated",
        "void", "confirmed"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-confirmed refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "core_announcement_surfaces"
    forged["records"]["b"]["state"] = "nominated"
    forged["records"]["b"]["history"] = [
        "unnominated", "proposed", "nominated"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged core-announcement nomination refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "main_menu_mode_choices"
    forged["records"]["b"]["state"] = "confirmed"
    forged["records"]["b"]["history"] = [
        "unnominated", "proposed", "nominated",
        "confirmed"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged main-menu/mode-choice confirmation refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["nominee"] = ""
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented nominee refused")
    var o9 = Owner.new()
    make(o9, "v", "embark_world_entries")
    o9.propose("v", ATT, BEN, TRIG)
    o9.nominate("v", ATT, BEN, TRIG, 100, IDENT, 10)
    o9.withdraw("v", ATT, RULE)
    forged = o9.serialize()
    forged["records"]["v"]["state"] = "unnominated"
    forged["records"]["v"]["history"] = [
        "unnominated", "proposed", "nominated",
        "withdrawn", "unnominated"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged withdrawn-as-never-nominated refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-100-01-F15-1-64-nomination"
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_64_gate fails=0")
    else:
        print("FAIL verify_prompt_1_64_gate fails=", fails)
    quit(1 if fails > 0 else 0)
