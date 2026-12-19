extends SceneTree

## Prompt 1.57 gate: core guarantee forms.
## Self-test only, PARTIAL naming
## VERIFY-93-01-F15-1-57-guarantee and 70.88.

const Owner := preload(
    "res://scripts/core_guarantee_record.gd")
const GUAR := "rowed guarantor"
const TRIG := "rowed guarantee trigger interim basis in words"
const CLAIM := "rowed claim rule interim basis in words"
const SURFACES := ["title_main_menu_rows",
    "world_fortress_selection",
    "embark_reclaim_prompts",
    "pause_speed_controls",
    "save_quit_listings"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        coverage: int = 100, duration: int = 10,
        handling: String = "held") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", GUAR, TRIG, kind, scope,
        coverage, duration, CLAIM,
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
        for field in ["guaranteed_subject",
                "guarantor", "guarantee_trigger",
                "guarantee_scope", "guarantee_coverage",
                "guarantee_duration", "claim_rule",
                "guarantee_display_rule",
                "guarantee_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unguaranteed",
            "unguaranteed control " + surface)
        check(o.offer("a", GUAR, TRIG)["ok"],
            "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        var g: Dictionary = o.guarantee(
            "a", GUAR, TRIG, 100, 100)
        if surface == "pause_speed_controls":
            check(not g["ok"],
                "pause/speed guarantee refused")
        else:
            check(g["ok"], "guarantee full " + surface)
            check(o.state_of("a") == "guaranteed",
                "guaranteed apart from offered")
            check(o.granted_scope_of("a") == 100,
                "granted scope exact")
            check(o.granted_coverage_of("a") == 100,
                "granted coverage exact")
            check(not o.claim("a", CLAIM, 100, 100)["ok"],
                "claimed never merely guaranteed")
            check(o.activate("a", GUAR)["ok"],
                "activate " + surface)
            check(o.state_of("a") == "active",
                "active apart from guaranteed")
            var c: Dictionary = o.claim(
                "a", CLAIM, 100, 100)
            if surface == "title_main_menu_rows":
                check(not c["ok"],
                    "title/main-menu claim refused")
            else:
                check(c["ok"], "claim " + surface)
                check(o.state_of("a") == "claimed",
                    "claimed apart from active")
                check(o.honour("a", GUAR)["ok"],
                    "honour " + surface)
                check(o.state_of("a") == "honoured",
                    "honoured apart from claimed")

    var o2 = Owner.new()
    make(o2, "b", "world_fortress_selection")
    check(not o2.offer("b", "invented", TRIG)["ok"],
        "unrowed guarantor offer refused")
    check(not o2.offer("b", GUAR, "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", GUAR, TRIG)
    check(not o2.guarantee("b", "invented", TRIG, 100, 100)["ok"],
        "unrowed guarantor guarantee refused")
    check(not o2.guarantee("b", GUAR, "invented", 100, 100)["ok"],
        "beyond unrowed trigger guarantee refused")
    check(not o2.guarantee("b", GUAR, TRIG, 101, 100)["ok"],
        "beyond unrowed scope refused")
    check(not o2.guarantee("b", GUAR, TRIG, 100, 101)["ok"],
        "beyond unrowed coverage refused")
    check(not o2.guarantee("b", GUAR, TRIG, 0, 100)["ok"],
        "zero scope refused")
    check(o2.guarantee("b", GUAR, TRIG, 100, 100)["ok"],
        "guarantee exact")
    o2.activate("b", GUAR)
    check(not o2.claim("b", "invented", 100, 100)["ok"],
        "unrowed claim rule refused")
    check(not o2.claim("b", CLAIM, 101, 100)["ok"],
        "claimed beyond scope refused")
    check(not o2.claim("b", CLAIM, 100, 101)["ok"],
        "claimed beyond coverage refused")
    check(o2.void_case("b", GUAR)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-guarantee")
    check(not o2.display("b", "honoured")["ok"],
        "honoured over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "no_guarantee")["ok"],
        "void as no-guarantee refused")
    check(not o2.display("b", "unguaranteed")["ok"],
        "void as never-guaranteed refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "world_fortress_selection")
    o2.offer("c", GUAR, TRIG)
    o2.guarantee("c", GUAR, TRIG, 100, 100)
    o2.activate("c", GUAR)
    o2.claim("c", CLAIM, 100, 100)
    o2.honour("c", GUAR)
    check(not o2.display("c", "honoured", "b")["ok"],
        "silently shared guarantee refused")
    check(o2.offer("b", GUAR, TRIG)["ok"],
        "void re-examined")
    check(o2.guarantee("b", GUAR, TRIG, 60, 50, true)["ok"],
        "conditional guarantee exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from guaranteed/void")
    check(o2.granted_scope_of("b") == 60,
        "conditional scope stated")
    check(o2.granted_coverage_of("b") == 50,
        "conditional coverage stated")
    check(not o2.settle_condition("b", "invented")["ok"],
        "unrowed guarantor settle refused")
    check(o2.settle_condition("b", GUAR)["ok"],
        "condition settles")
    check(o2.state_of("b") == "guaranteed",
        "settled guaranteed exact")
    var o3 = Owner.new()
    make(o3, "m1", "save_quit_listings",
        "shared", 50, 50, 10, "merged")
    make(o3, "m2", "save_quit_listings",
        "shared", 50, 50, 10, "merged")
    o3.offer("m1", GUAR, TRIG)
    o3.guarantee("m1", GUAR, TRIG, 50, 50)
    check(o3.display("m1", "guaranteed", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "world_fortress_selection",
        "temporary", 80, 80, 10)
    oe.offer("e", GUAR, TRIG)
    oe.guarantee("e", GUAR, TRIG, 80, 80)
    check(not oe.expire("e", 9)["ok"],
        "early expiry invented refused")
    check(oe.expire("e", 10)["ok"], "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from void")
    check(not oe.display("e", "no_guarantee")["ok"],
        "expired as no-guarantee refused")
    check(not oe.display("e", "unguaranteed")["ok"],
        "expired as merely unguaranteed refused")

    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "released", "left_unguaranteed"]:
        var oh = Owner.new()
        make(oh, "h", "world_fortress_selection",
            "limited", 40, 40, 10, handling)
        oh.offer("h", GUAR, TRIG)
        oh.guarantee("h", GUAR, TRIG, 40, 40)
        oh.activate("h", GUAR)
        oh.claim("h", CLAIM, 40, 40)
        check(oh.void_case("h", GUAR)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "world_fortress_selection",
            "limited", 40, 40, 10, handling)
        oh2.offer("h", GUAR, TRIG)
        oh2.guarantee("h", GUAR, TRIG, 40, 40)
        oh2.activate("h", GUAR)
        oh2.claim("h", CLAIM, 40, 40)
        check(oh2.honour("h", GUAR)["ok"],
            "honour handling " + handling)
        check(oh2.state_of("h") == "honoured",
            "honoured handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1", "world_fortress_selection",
        "full", 99, 100)["ok"], "full scope 99 refused")
    check(not make(o5, "k1b", "world_fortress_selection",
        "full", 100, 99)["ok"], "full coverage 99 refused")
    check(not make(o5, "k2", "world_fortress_selection",
        "limited", 100, 50)["ok"], "limited 100 refused")
    check(make(o5, "k3", "world_fortress_selection",
        "conditional", 100, 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "world_fortress_selection",
        "invented", 10, 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "world_fortress_selection")["ok"],
        "duplicate refused")
    check(not make(o5, "k6", "world_fortress_selection",
        "limited", 40, 40, 0)["ok"],
        "zero duration refused")

    var o6 = Owner.new()
    check(o6.define_record("n", "world_fortress_selection",
        "", "", "", "none", 0, 0, 0, "", "", "",
        "none")["ok"], "no-guarantee define")
    check(o6.state_of("n") == "no_guarantee",
        "no-guarantee explicit, not unguaranteed")
    check(not o6.display("n", "unguaranteed")["ok"],
        "no-guarantee collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "world_fortress_selection",
        "temporary", 80, 80, 10)
    o7src.offer("b", GUAR, TRIG)
    o7src.guarantee("b", GUAR, TRIG, 80, 80)
    o7src.expire("b", 10)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "expired",
        "roundtrip preserves expired")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "unguaranteed"
    forged["records"]["b"]["granted_scope"] = 0
    forged["records"]["b"]["granted_coverage"] = 0
    forged["records"]["b"]["history"] = [
        "unguaranteed", "offered", "guaranteed",
        "expired", "unguaranteed"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-unguaranteed refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "honoured"
    forged["records"]["b"]["history"] = ["honoured"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged honoured-never-offered refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["granted_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["granted_coverage"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented coverage refused")
    var o8 = Owner.new()
    make(o8, "r", "world_fortress_selection")
    o8.offer("r", GUAR, TRIG)
    o8.guarantee("r", GUAR, TRIG, 100, 100)
    o8.void_case("r", GUAR)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "honoured"
    forged["records"]["r"]["granted_scope"] = 100
    forged["records"]["r"]["granted_coverage"] = 100
    forged["records"]["r"]["history"] = [
        "unguaranteed", "offered", "guaranteed",
        "active", "claimed", "void", "honoured"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-honoured refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "pause_speed_controls"
    forged["records"]["b"]["state"] = "guaranteed"
    forged["records"]["b"]["history"] = [
        "unguaranteed", "offered", "guaranteed"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged pause/speed guarantee refused")

    # register row exactly once
    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-93-01-F15-1-57-guarantee"
    var count := 0
    var pos := 0
    while true:
        var found := reg.find(needle, pos)
        if found == -1:
            break
        count += 1
        pos = found + needle.length()
    # census/header mentions may repeat; ID row lines counted
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_57_gate fails=0")
    else:
        print("FAIL verify_prompt_1_57_gate fails=", fails)
    quit(1 if fails > 0 else 0)
