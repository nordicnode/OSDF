extends SceneTree

## Prompt 1.61 gate: core custody/escrow forms.
## Self-test only, PARTIAL naming
## VERIFY-97-02-F15-1-61-custody and 70.92.

const Owner := preload(
    "res://scripts/core_custody_escrow_record.gd")
const CUST := "rowed custodian"
const DEP := "rowed depositor"
const TRIG := "rowed custody trigger interim basis in words"
const RELEASE := "rowed release condition interim basis in words"
const SURFACES := ["title_main_menu_entries",
    "world_generation_embark_screens",
    "fortress_adventure_entry_points",
    "options_init_settings",
    "core_status_version_displays"]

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
        "rowed subject", CUST, DEP, TRIG,
        kind, scope, effective, duration, RELEASE,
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
        for field in ["held_subject",
                "custodian", "depositor",
                "custody_trigger", "custody_scope",
                "release_condition",
                "custody_duration",
                "custody_display_rule",
                "custody_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unheld",
            "unheld control " + surface)
        check(o.offer("a", CUST, DEP,
            TRIG)["ok"], "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        var d: Dictionary = o.deposit(
            "a", CUST, DEP, TRIG, 100, 10)
        if surface == "options_init_settings":
            check(not d["ok"],
                "options deposit refused")
        else:
            check(d["ok"], "deposit full " + surface)
            check(o.state_of("a") == "held",
                "held apart from offered")
            check(o.held_scope_of("a") == 100,
                "held scope exact")
            check(not o.activate("a", CUST,
                9)["ok"],
                "activation before effective date refused")
            var e: Dictionary = o.activate(
                "a", CUST, 10)
            if surface == "title_main_menu_entries":
                check(not e["ok"],
                    "title activation refused")
                check(o.refuse("a", CUST,
                    RELEASE)["ok"],
                    "refuse " + surface)
                check(o.state_of("a") == "refused",
                    "refused apart from held/void")
            else:
                check(e["ok"], "activate " + surface)
                check(o.state_of("a") == "active",
                    "active apart from held")
                check(not o.reclaim("a", DEP,
                    RELEASE)["ok"],
                    "reclaim from active refused " + surface)
                check(o.void_case("a", CUST)["ok"],
                    "void " + surface)
                check(not o.reclaim("a", "invented",
                    RELEASE)["ok"],
                    "unrowed depositor reclaim refused")
                check(not o.reclaim("a", DEP,
                    "invented")["ok"],
                    "unrowed release condition refused")
                check(o.reclaim("a", DEP,
                    RELEASE)["ok"],
                    "reclaim " + surface)
                check(o.state_of("a") == "reclaimed",
                    "reclaimed apart from active/void")

    var o2 = Owner.new()
    make(o2, "b", "world_generation_embark_screens")
    check(not o2.offer("b", "invented", DEP,
        TRIG)["ok"], "unrowed custodian offer refused")
    check(not o2.offer("b", CUST, "invented",
        TRIG)["ok"], "unrowed depositor offer refused")
    check(not o2.offer("b", CUST, DEP,
        "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", CUST, DEP, TRIG)
    check(not o2.deposit("b", "invented", DEP,
        TRIG, 100, 10)["ok"],
        "unrowed custodian deposit refused")
    check(not o2.deposit("b", CUST, "invented",
        TRIG, 100, 10)["ok"],
        "unrowed depositor deposit refused")
    check(not o2.deposit("b", CUST, DEP,
        "invented", 100, 10)["ok"],
        "beyond unrowed trigger deposit refused")
    check(not o2.deposit("b", CUST, DEP,
        TRIG, 101, 10)["ok"],
        "beyond unrowed scope refused")
    check(not o2.deposit("b", CUST, DEP,
        TRIG, 0, 10)["ok"],
        "zero scope refused")
    check(not o2.deposit("b", CUST, DEP,
        TRIG, 100, 9)["ok"],
        "before effective date refused")
    check(not o2.deposit("b", CUST, DEP,
        TRIG, 100, 11)["ok"],
        "beyond effective date refused")
    check(o2.deposit("b", CUST, DEP, TRIG,
        100, 10)["ok"], "deposit exact")
    check(not o2.activate("b", "invented", 10)["ok"],
        "unrowed custodian activation refused")
    check(not o2.activate("b", CUST, 20)["ok"],
        "activation after window refused")
    check(o2.activate("b", CUST, 10)["ok"],
        "activate exact")
    check(o2.void_case("b", CUST)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-custody")
    check(not o2.display("b", "active")["ok"],
        "active over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "refused")["ok"],
        "void as refused refused")
    check(not o2.display("b", "reclaimed")["ok"],
        "void as reclaimed refused")
    check(not o2.display("b", "no_custody")["ok"],
        "void as no-custody refused")
    check(not o2.display("b", "unheld")["ok"],
        "void as never-held refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "world_generation_embark_screens")
    o2.offer("c", CUST, DEP, TRIG)
    o2.deposit("c", CUST, DEP, TRIG, 100, 10)
    o2.activate("c", CUST, 10)
    check(not o2.display("c", "active", "b")["ok"],
        "silently shared custody refused")
    check(o2.offer("b", CUST, DEP,
        TRIG)["ok"], "void re-examined")
    check(o2.deposit("b", CUST, DEP, TRIG,
        60, 10, true)["ok"],
        "conditional deposit exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from held/void")
    check(o2.held_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b",
        "invented")["ok"],
        "unrowed custodian settle refused")
    check(o2.settle_condition("b", CUST)["ok"],
        "condition settles")
    check(o2.state_of("b") == "held",
        "settled held exact")
    check(not o2.refuse("b", CUST,
        "invented")["ok"],
        "unrowed release condition refused")
    check(o2.refuse("b", CUST, RELEASE)["ok"],
        "refuse exact")
    check(o2.state_of("b") == "refused",
        "refused apart from void/released")
    check(o2.offer("b", CUST, DEP,
        TRIG)["ok"], "refused re-examined")
    o2.deposit("b", CUST, DEP, TRIG, 60, 10)
    check(o2.release("b", CUST, RELEASE, 20)["ok"],
        "release exact")
    check(o2.reclaim("b", DEP, RELEASE)["ok"],
        "reclaim exact")
    check(o2.state_of("b") == "reclaimed",
        "reclaimed apart from void/released/refused")
    var o3 = Owner.new()
    make(o3, "m1", "fortress_adventure_entry_points",
        "shared", 50, 10, 10, "merged")
    make(o3, "m2", "fortress_adventure_entry_points",
        "shared", 50, 10, 10, "merged")
    o3.offer("m1", CUST, DEP, TRIG)
    o3.deposit("m1", CUST, DEP, TRIG, 50, 10)
    check(o3.display("m1", "held", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "world_generation_embark_screens",
        "temporary", 80, 10, 10)
    oe.offer("e", CUST, DEP, TRIG)
    oe.deposit("e", CUST, DEP, TRIG, 80, 10)
    check(not oe.release("e", CUST, RELEASE, 19)["ok"],
        "early release invented refused")
    check(not oe.release("e", CUST, "invented", 20)["ok"],
        "unrowed release condition outcome refused")
    check(oe.release("e", CUST, RELEASE, 20)["ok"],
        "release")
    check(oe.state_of("e") == "released",
        "released apart from reclaimed/void")
    check(not oe.display("e", "no_custody")["ok"],
        "released as no-custody refused")
    check(not oe.display("e", "unheld")["ok"],
        "released as merely unheld refused")
    check(not oe.display("e", "reclaimed")["ok"],
        "released as reclaimed refused")
    check(oe.reclaim("e", DEP, RELEASE)["ok"],
        "released reclaimed exact")
    check(oe.state_of("e") == "reclaimed",
        "reclaimed apart from released/unheld")
    check(oe.offer("e", CUST, DEP, TRIG)["ok"],
        "reclaimed re-offered")

    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "reclaimed", "left_unheld"]:
        var oh = Owner.new()
        make(oh, "h", "world_generation_embark_screens",
            "limited", 40, 10, 10, handling)
        oh.offer("h", CUST, DEP, TRIG)
        oh.deposit("h", CUST, DEP, TRIG, 40, 10)
        oh.activate("h", CUST, 10)
        check(oh.void_case("h", CUST)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "world_generation_embark_screens",
            "limited", 40, 10, 10, handling)
        oh2.offer("h", CUST, DEP, TRIG)
        check(oh2.deposit("h", CUST, DEP,
            TRIG, 40, 10)["ok"],
            "deposit handling " + handling)
        check(oh2.refuse("h", CUST, RELEASE)["ok"],
            "refuse handling " + handling)
        check(oh2.state_of("h") == "refused",
            "refused handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1",
        "world_generation_embark_screens",
        "full", 99)["ok"], "full scope 99 refused")
    check(not make(o5, "k2",
        "world_generation_embark_screens",
        "limited", 100)["ok"], "limited 100 refused")
    check(make(o5, "k3",
        "world_generation_embark_screens",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4",
        "world_generation_embark_screens",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3",
        "world_generation_embark_screens")["ok"],
        "duplicate refused")
    check(not make(o5, "k6",
        "world_generation_embark_screens",
        "limited", 40, 0, 10)["ok"],
        "zero effective date refused")
    check(not make(o5, "k7",
        "world_generation_embark_screens",
        "limited", 40, 10, 0)["ok"],
        "zero window refused")

    var o6 = Owner.new()
    check(o6.define_record("n",
        "world_generation_embark_screens",
        "", "", "", "", "none", 0, 0, 0,
        "", "", "", "none")["ok"],
        "no-custody define")
    check(o6.state_of("n") == "no_custody",
        "no-custody explicit, not unheld")
    check(not o6.display("n", "unheld")["ok"],
        "no-custody collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "world_generation_embark_screens",
        "temporary", 80, 10, 10)
    o7src.offer("b", CUST, DEP, TRIG)
    o7src.deposit("b", CUST, DEP, TRIG, 80, 10)
    o7src.release("b", CUST, RELEASE, 20)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "released",
        "roundtrip preserves released")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "unheld"
    forged["records"]["b"]["held_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unheld", "offered", "held",
        "released", "unheld"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged released-as-unheld refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "no_custody"
    forged["records"]["b"]["held_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unheld", "offered", "held",
        "released", "no_custody"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged released-as-no-custody refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = ["active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged active-never-offered refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["held_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "world_generation_embark_screens")
    o8.offer("r", CUST, DEP, TRIG)
    o8.deposit("r", CUST, DEP, TRIG, 100, 10)
    o8.void_case("r", CUST)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "active"
    forged["records"]["r"]["held_scope"] = 100
    forged["records"]["r"]["history"] = [
        "unheld", "offered", "held",
        "void", "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-active refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "options_init_settings"
    forged["records"]["b"]["state"] = "held"
    forged["records"]["b"]["history"] = [
        "unheld", "offered", "held"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged options deposit refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "title_main_menu_entries"
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = [
        "unheld", "offered", "held", "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged title activation refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-97-02-F15-1-61-custody"
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_61_gate fails=0")
    else:
        print("FAIL verify_prompt_1_61_gate fails=", fails)
    quit(1 if fails > 0 else 0)
