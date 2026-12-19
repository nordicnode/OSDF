extends SceneTree

## Prompt 1.65 gate: core summons forms.
## Self-test only, PARTIAL naming
## VERIFY-101-01-F15-1-65-summons and 70.96.

const Owner := preload(
    "res://scripts/core_summons_forms_record.gd")
const ATT := "rowed summoner"
const BEN := "rowed beneficiary"
const TRIG := "rowed summons trigger interim basis in words"
const RULE := "rowed excuse rule interim basis in words"
const IDENT := "rowed summons summoned party interim"
const SURFACES := ["title_main_menu_entries",
    "embark_world_generation_lists",
    "fortress_adventure_mode_entries",
    "save_continue_lists",
    "legends_arena_entries"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        start: int = 10, deadline: int = 10,
        handling: String = "summoned") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", ATT, BEN, TRIG,
        kind, scope, IDENT, start, deadline, RULE,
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
        for field in ["summoned_subject",
                "summoner",
                "summons_beneficiary",
                "summons_trigger",
                "summons_scope",
                "summons_summoned_party",
                "summons_deadline",
                "excuse_rule",
                "summons_display_rule",
                "summons_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unsummoned",
            "unsummoned control " + surface)
        check(o.issue("a", ATT, BEN,
            TRIG)["ok"], "issue " + surface)
        check(o.state_of("a") == "issued",
            "issued distinct " + surface)
        var d: Dictionary = o.summon(
            "a", ATT, BEN, TRIG, 100, IDENT, 10)
        if surface == "legends_arena_entries":
            check(not d["ok"],
                "core-announcement summons refused")
        else:
            check(d["ok"], "summon full " + surface)
            check(o.state_of("a") == "summoned",
                "summoned apart from issued")
            check(o.summoned_scope_of("a") == 100,
                "summoned scope exact")
            check(not o.acknowledge("a", ATT,
                9)["ok"],
                "acknowledgement before start refused")
            var e: Dictionary = o.acknowledge(
                "a", ATT, 10)
            if surface == "fortress_adventure_mode_entries":
                check(not e["ok"],
                    "main-menu/mode-choice acknowledgement refused")
                check(o.refuse("a", ATT,
                    RULE)["ok"],
                    "refuse " + surface)
                check(o.state_of("a") == "refused",
                    "refused apart from summoned/void")
            else:
                check(e["ok"], "acknowledge " + surface)
                check(o.state_of("a") == "acknowledged",
                    "acknowledged apart from summoned")
                check(not o.excuse("a", "invented",
                    RULE)["ok"],
                    "unrowed summoner excuse refused")
                check(not o.excuse("a", ATT,
                    "invented")["ok"],
                    "unrowed excuse rule refused")
                check(o.void_case("a", ATT)["ok"],
                    "void " + surface)
                check(o.state_of("a") == "void",
                    "void apart from acknowledged/excused")

    var o2 = Owner.new()
    make(o2, "b", "embark_world_generation_lists")
    check(not o2.issue("b", "invented", BEN,
        TRIG)["ok"], "unrowed summoner issue refused")
    check(not o2.issue("b", ATT, "invented",
        TRIG)["ok"], "unrowed beneficiary issue refused")
    check(not o2.issue("b", ATT, BEN,
        "invented")["ok"],
        "unrowed trigger issue refused")
    o2.issue("b", ATT, BEN, TRIG)
    check(not o2.summon("b", "invented", BEN,
        TRIG, 100, IDENT, 10)["ok"],
        "unrowed summoner summon refused")
    check(not o2.summon("b", ATT, "invented",
        TRIG, 100, IDENT, 10)["ok"],
        "unrowed beneficiary summon refused")
    check(not o2.summon("b", ATT, BEN,
        "invented", 100, IDENT, 10)["ok"],
        "beyond unrowed trigger summon refused")
    check(not o2.summon("b", ATT, BEN,
        TRIG, 101, IDENT, 10)["ok"],
        "beyond unrowed scope refused")
    check(not o2.summon("b", ATT, BEN,
        TRIG, 100, "invented", 10)["ok"],
        "beyond unrowed summoned party refused")
    check(not o2.summon("b", ATT, BEN,
        TRIG, 0, IDENT, 10)["ok"],
        "zero scope refused")
    check(not o2.summon("b", ATT, BEN,
        TRIG, 100, IDENT, 9)["ok"],
        "before start refused")
    check(not o2.summon("b", ATT, BEN,
        TRIG, 100, IDENT, 11)["ok"],
        "beyond deadline start refused")
    check(o2.summon("b", ATT, BEN, TRIG,
        100, IDENT, 10)["ok"], "summon exact")
    check(not o2.acknowledge("b", "invented", 10)["ok"],
        "unrowed summoner acknowledgement refused")
    check(not o2.acknowledge("b", ATT, 20)["ok"],
        "acknowledgement after deadline refused")
    check(o2.acknowledge("b", ATT, 10)["ok"],
        "acknowledge exact")
    check(o2.void_case("b", ATT)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-summons")
    check(not o2.display("b", "acknowledged")["ok"],
        "acknowledged over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "refused")["ok"],
        "void as refused refused")
    check(not o2.display("b", "excused")["ok"],
        "void as excused refused")
    check(not o2.display("b", "no_summons")["ok"],
        "void as no-summons refused")
    check(not o2.display("b", "unsummoned")["ok"],
        "void as never-summoned refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "embark_world_generation_lists")
    o2.issue("c", ATT, BEN, TRIG)
    o2.summon("c", ATT, BEN, TRIG, 100, IDENT, 10)
    o2.acknowledge("c", ATT, 10)
    check(not o2.display("c", "acknowledged", "b")["ok"],
        "silently shared summons refused")
    check(o2.issue("b", ATT, BEN,
        TRIG)["ok"], "void re-examined")
    check(o2.summon("b", ATT, BEN, TRIG,
        60, IDENT, 10, true)["ok"],
        "conditional summons exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from summoned/void")
    check(o2.summoned_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b",
        "invented")["ok"],
        "unrowed summoner settle refused")
    check(o2.settle_condition("b", ATT)["ok"],
        "condition settles")
    check(o2.state_of("b") == "summoned",
        "settled summoned exact")
    check(not o2.refuse("b", ATT,
        "invented")["ok"],
        "unrowed excuse rule refused")
    check(o2.refuse("b", ATT, RULE)["ok"],
        "refuse exact")
    check(o2.state_of("b") == "refused",
        "refused apart from void/expired")
    check(o2.issue("b", ATT, BEN,
        TRIG)["ok"], "refused re-examined")
    o2.summon("b", ATT, BEN, TRIG, 60, IDENT, 10)
    check(o2.excuse("b", ATT, RULE)["ok"],
        "excuse exact")
    check(o2.state_of("b") == "excused",
        "excused apart from void/expired/refused")
    check(not o2.display("b", "unsummoned")["ok"],
        "excused as never-summoned refused")
    check(o2.issue("b", ATT, BEN,
        TRIG)["ok"], "excused re-issued")
    o2.summon("b", ATT, BEN, TRIG, 60, IDENT, 10)
    check(o2.expire("b", ATT, RULE, 20)["ok"],
        "expire exact")
    check(o2.state_of("b") == "expired",
        "expired apart from excused/void")
    var o3 = Owner.new()
    make(o3, "m1", "save_continue_lists",
        "shared", 50, 10, 10, "merged")
    make(o3, "m2", "save_continue_lists",
        "shared", 50, 10, 10, "merged")
    o3.issue("m1", ATT, BEN, TRIG)
    o3.summon("m1", ATT, BEN, TRIG, 50, IDENT, 10)
    check(o3.display("m1", "summoned", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "embark_world_generation_lists",
        "temporary", 80, 10, 10)
    oe.issue("e", ATT, BEN, TRIG)
    oe.summon("e", ATT, BEN, TRIG, 80, IDENT, 10)
    check(not oe.expire("e", ATT, RULE, 19)["ok"],
        "early expiry invented refused")
    check(not oe.expire("e", ATT, "invented", 20)["ok"],
        "unrowed excuse rule outcome refused")
    check(oe.expire("e", ATT, RULE, 20)["ok"],
        "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from excused/void")
    check(not oe.display("e", "no_summons")["ok"],
        "expired as no-summons refused")
    check(not oe.display("e", "unsummoned")["ok"],
        "expired as merely unsummoned refused")
    check(not oe.display("e", "excused")["ok"],
        "expired as excused refused")
    check(oe.issue("e", ATT, BEN, TRIG)["ok"],
        "expired re-issued")

    for handling in ["summoned", "re_examined",
            "prioritised", "divided", "merged",
            "excused", "left_unsummoned"]:
        var oh = Owner.new()
        make(oh, "h", "embark_world_generation_lists",
            "limited", 40, 10, 10, handling)
        oh.issue("h", ATT, BEN, TRIG)
        oh.summon("h", ATT, BEN, TRIG, 40, IDENT, 10)
        oh.acknowledge("h", ATT, 10)
        check(oh.void_case("h", ATT)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "embark_world_generation_lists",
            "limited", 40, 10, 10, handling)
        oh2.issue("h", ATT, BEN, TRIG)
        check(oh2.summon("h", ATT, BEN,
            TRIG, 40, IDENT, 10)["ok"],
            "summon handling " + handling)
        check(oh2.refuse("h", ATT, RULE)["ok"],
            "refuse handling " + handling)
        check(oh2.state_of("h") == "refused",
            "refused handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1", "embark_world_generation_lists",
        "full", 99)["ok"], "full scope 99 refused")
    check(not make(o5, "k2", "embark_world_generation_lists",
        "limited", 100)["ok"], "limited 100 refused")
    check(make(o5, "k3", "embark_world_generation_lists",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "embark_world_generation_lists",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "embark_world_generation_lists")["ok"],
        "duplicate refused")
    check(not make(o5, "k6", "embark_world_generation_lists",
        "limited", 40, 0, 10)["ok"],
        "zero start refused")
    check(not make(o5, "k7", "embark_world_generation_lists",
        "limited", 40, 10, 0)["ok"],
        "zero deadline refused")

    var o6 = Owner.new()
    check(o6.define_record("n", "embark_world_generation_lists",
        "", "", "", "", "none", 0, "", 0, 0,
        "", "", "", "none")["ok"],
        "no-summons define")
    check(o6.state_of("n") == "no_summons",
        "no-summons explicit, not unsummoned")
    check(not o6.display("n", "unsummoned")["ok"],
        "no-summons collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "embark_world_generation_lists",
        "temporary", 80, 10, 10)
    o7src.issue("b", ATT, BEN, TRIG)
    o7src.summon("b", ATT, BEN, TRIG, 80, IDENT, 10)
    o7src.expire("b", ATT, RULE, 20)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "expired",
        "roundtrip preserves expired")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "unsummoned"
    forged["records"]["b"]["summoned_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unsummoned", "issued", "summoned",
        "expired", "unsummoned"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-unsummoned refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "no_summons"
    forged["records"]["b"]["summoned_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unsummoned", "issued", "summoned",
        "expired", "no_summons"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-no-summons refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "acknowledged"
    forged["records"]["b"]["history"] = ["acknowledged"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged acknowledged-never-issued refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["summoned_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "embark_world_generation_lists")
    o8.issue("r", ATT, BEN, TRIG)
    o8.summon("r", ATT, BEN, TRIG, 100, IDENT, 10)
    o8.void_case("r", ATT)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "acknowledged"
    forged["records"]["r"]["summoned_scope"] = 100
    forged["records"]["r"]["history"] = [
        "unsummoned", "issued", "summoned",
        "void", "acknowledged"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-acknowledged refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "legends_arena_entries"
    forged["records"]["b"]["state"] = "summoned"
    forged["records"]["b"]["history"] = [
        "unsummoned", "issued", "summoned"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged core-announcement summons refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "fortress_adventure_mode_entries"
    forged["records"]["b"]["state"] = "acknowledged"
    forged["records"]["b"]["history"] = [
        "unsummoned", "issued", "summoned",
        "acknowledged"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged main-menu/mode-choice acknowledgement refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["summoned_party"] = ""
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented summoned party refused")
    var o9 = Owner.new()
    make(o9, "v", "embark_world_generation_lists")
    o9.issue("v", ATT, BEN, TRIG)
    o9.summon("v", ATT, BEN, TRIG, 100, IDENT, 10)
    o9.excuse("v", ATT, RULE)
    forged = o9.serialize()
    forged["records"]["v"]["state"] = "unsummoned"
    forged["records"]["v"]["history"] = [
        "unsummoned", "issued", "summoned",
        "excused", "unsummoned"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged excused-as-never-summoned refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-101-01-F15-1-65-summons"
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_65_gate fails=0")
    else:
        print("FAIL verify_prompt_1_65_gate fails=", fails)
    quit(1 if fails > 0 else 0)
