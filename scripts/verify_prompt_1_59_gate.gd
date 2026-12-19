extends SceneTree

## Prompt 1.59 gate: core ratification forms.
## Self-test only, PARTIAL naming
## VERIFY-95-01-F15-1-59-ratification and 70.90.

const Owner := preload(
    "res://scripts/core_ratification_record.gd")
const RATIFIER := "rowed ratifier"
const ACTOR := "rowed original actor"
const TRIG := "rowed ratification trigger interim basis in words"
const REFUSE := "rowed refusal rule interim basis in words"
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
        "rowed subject", RATIFIER, ACTOR, TRIG,
        kind, scope, effective, duration, REFUSE,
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
        for field in ["ratified_subject",
                "ratifier", "original_actor",
                "ratification_trigger",
                "ratification_scope",
                "effective_date",
                "refusal_rule",
                "ratification_display_rule",
                "ratification_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unratified",
            "unratified control " + surface)
        check(o.offer("a", RATIFIER, ACTOR,
            TRIG)["ok"], "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        var d: Dictionary = o.ratify(
            "a", RATIFIER, ACTOR, TRIG, 100, 10)
        if surface == "core_option_entries":
            check(not d["ok"],
                "core-option ratification refused")
        else:
            check(d["ok"], "ratify full " + surface)
            check(o.state_of("a") == "ratified",
                "ratified apart from offered")
            check(o.granted_scope_of("a") == 100,
                "granted scope exact")
            check(not o.activate("a", RATIFIER,
                9)["ok"],
                "activation before effective date refused")
            var e: Dictionary = o.activate(
                "a", RATIFIER, 10)
            if surface == "main_menu_entries":
                check(not e["ok"],
                    "main-menu activation refused")
                check(o.refuse("a", RATIFIER,
                    REFUSE)["ok"],
                    "refuse " + surface)
                check(o.state_of("a") == "refused",
                    "refused apart from ratified/void")
            else:
                check(e["ok"], "activate " + surface)
                check(o.state_of("a") == "active",
                    "active apart from ratified")
                check(o.revoke("a", RATIFIER)["ok"],
                    "revoke " + surface)
                check(o.state_of("a") == "revoked",
                    "revoked apart from active/void")

    var o2 = Owner.new()
    make(o2, "b", "world_creation_entries")
    check(not o2.offer("b", "invented", ACTOR,
        TRIG)["ok"], "unrowed ratifier offer refused")
    check(not o2.offer("b", RATIFIER, "invented",
        TRIG)["ok"], "unrowed actor offer refused")
    check(not o2.offer("b", RATIFIER, ACTOR,
        "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", RATIFIER, ACTOR, TRIG)
    check(not o2.ratify("b", "invented",
        ACTOR, TRIG, 100, 10)["ok"],
        "unrowed ratifier ratification refused")
    check(not o2.ratify("b", RATIFIER,
        "invented", TRIG, 100, 10)["ok"],
        "unrowed actor ratification refused")
    check(not o2.ratify("b", RATIFIER, ACTOR,
        "invented", 100, 10)["ok"],
        "beyond unrowed trigger ratification refused")
    check(not o2.ratify("b", RATIFIER, ACTOR,
        TRIG, 101, 10)["ok"],
        "beyond unrowed scope refused")
    check(not o2.ratify("b", RATIFIER, ACTOR,
        TRIG, 0, 10)["ok"],
        "zero scope refused")
    check(not o2.ratify("b", RATIFIER, ACTOR,
        TRIG, 100, 9)["ok"],
        "before effective date refused")
    check(not o2.ratify("b", RATIFIER, ACTOR,
        TRIG, 100, 11)["ok"],
        "beyond effective date refused")
    check(o2.ratify("b", RATIFIER, ACTOR, TRIG,
        100, 10)["ok"], "ratify exact")
    check(not o2.activate("b", "invented", 10)["ok"],
        "unrowed ratifier activation refused")
    check(not o2.activate("b", RATIFIER, 20)["ok"],
        "activation after window refused")
    check(o2.activate("b", RATIFIER, 10)["ok"],
        "activate exact")
    check(o2.void_case("b", RATIFIER)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-ratification")
    check(not o2.display("b", "active")["ok"],
        "active over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "refused")["ok"],
        "void as refused refused")
    check(not o2.display("b", "revoked")["ok"],
        "void as revoked refused")
    check(not o2.display("b", "no_ratification")["ok"],
        "void as no-ratification refused")
    check(not o2.display("b", "unratified")["ok"],
        "void as never-ratified refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "world_creation_entries")
    o2.offer("c", RATIFIER, ACTOR, TRIG)
    o2.ratify("c", RATIFIER, ACTOR, TRIG, 100, 10)
    o2.activate("c", RATIFIER, 10)
    check(not o2.display("c", "active", "b")["ok"],
        "silently shared ratification refused")
    check(o2.offer("b", RATIFIER, ACTOR,
        TRIG)["ok"], "void re-examined")
    check(o2.ratify("b", RATIFIER, ACTOR, TRIG,
        60, 10, true)["ok"],
        "conditional ratification exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from ratified/void")
    check(o2.granted_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b",
        "invented")["ok"],
        "unrowed ratifier settle refused")
    check(o2.settle_condition("b", RATIFIER)["ok"],
        "condition settles")
    check(o2.state_of("b") == "ratified",
        "settled ratified exact")
    check(not o2.refuse("b", RATIFIER,
        "invented")["ok"],
        "unrowed refusal rule refused")
    check(o2.refuse("b", RATIFIER, REFUSE)["ok"],
        "refuse exact")
    check(o2.state_of("b") == "refused",
        "refused apart from void/expired")
    check(o2.offer("b", RATIFIER, ACTOR,
        TRIG)["ok"], "refused re-examined")
    o2.ratify("b", RATIFIER, ACTOR, TRIG, 60, 10)
    check(o2.revoke("b", RATIFIER)["ok"],
        "revoke exact")
    check(o2.state_of("b") == "revoked",
        "revoked apart from void/expired/refused")
    var o3 = Owner.new()
    make(o3, "m1", "start_playing_lists",
        "shared", 50, 10, 10, "merged")
    make(o3, "m2", "start_playing_lists",
        "shared", 50, 10, 10, "merged")
    o3.offer("m1", RATIFIER, ACTOR, TRIG)
    o3.ratify("m1", RATIFIER, ACTOR, TRIG, 50, 10)
    check(o3.display("m1", "ratified", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "world_creation_entries",
        "temporary", 80, 10, 10)
    oe.offer("e", RATIFIER, ACTOR, TRIG)
    oe.ratify("e", RATIFIER, ACTOR, TRIG, 80, 10)
    check(not oe.expire("e", 19)["ok"],
        "early expiry invented refused")
    check(oe.expire("e", 20)["ok"], "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from revoked/void")
    check(not oe.display("e", "no_ratification")["ok"],
        "expired as no-ratification refused")
    check(not oe.display("e", "unratified")["ok"],
        "expired as merely unratified refused")
    check(not oe.display("e", "revoked")["ok"],
        "expired as revoked refused")

    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "confirmed", "left_unratified"]:
        var oh = Owner.new()
        make(oh, "h", "world_creation_entries",
            "limited", 40, 10, 10, handling)
        oh.offer("h", RATIFIER, ACTOR, TRIG)
        oh.ratify("h", RATIFIER, ACTOR, TRIG, 40, 10)
        oh.activate("h", RATIFIER, 10)
        check(oh.void_case("h", RATIFIER)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "world_creation_entries",
            "limited", 40, 10, 10, handling)
        oh2.offer("h", RATIFIER, ACTOR, TRIG)
        check(oh2.ratify("h", RATIFIER, ACTOR,
            TRIG, 40, 10)["ok"],
            "ratify handling " + handling)
        check(oh2.refuse("h", RATIFIER, REFUSE)["ok"],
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
        "world_creation_entries", "", "", "", "",
        "none", 0, 0, 0, "", "", "", "none")["ok"],
        "no-ratification define")
    check(o6.state_of("n") == "no_ratification",
        "no-ratification explicit, not unratified")
    check(not o6.display("n", "unratified")["ok"],
        "no-ratification collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "world_creation_entries",
        "temporary", 80, 10, 10)
    o7src.offer("b", RATIFIER, ACTOR, TRIG)
    o7src.ratify("b", RATIFIER, ACTOR, TRIG, 80, 10)
    o7src.expire("b", 20)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "expired",
        "roundtrip preserves expired")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "unratified"
    forged["records"]["b"]["granted_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unratified", "offered", "ratified",
        "expired", "unratified"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-unratified refused")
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
    o8.offer("r", RATIFIER, ACTOR, TRIG)
    o8.ratify("r", RATIFIER, ACTOR, TRIG, 100, 10)
    o8.void_case("r", RATIFIER)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "active"
    forged["records"]["r"]["granted_scope"] = 100
    forged["records"]["r"]["history"] = [
        "unratified", "offered", "ratified",
        "void", "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-active refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "core_option_entries"
    forged["records"]["b"]["state"] = "ratified"
    forged["records"]["b"]["history"] = [
        "unratified", "offered", "ratified"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged core-option ratification refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "main_menu_entries"
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = [
        "unratified", "offered", "ratified",
        "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged main-menu activation refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-95-01-F15-1-59-ratification"
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_59_gate fails=0")
    else:
        print("FAIL verify_prompt_1_59_gate fails=", fails)
    quit(1 if fails > 0 else 0)
