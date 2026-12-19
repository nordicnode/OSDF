extends SceneTree

## Prompt 1.63 gate: core registration forms.
## Self-test only, PARTIAL naming
## VERIFY-99-01-F15-1-63-registration and 70.94.

const Owner := preload(
    "res://scripts/core_registration_forms_record.gd")
const ATT := "rowed registrar"
const BEN := "rowed beneficiary"
const TRIG := "rowed registration trigger interim basis in words"
const RULE := "rowed deregistration rule interim basis in words"
const IDENT := "rowed registration identifier interim"
const SURFACES := ["title_main_menu_entries",
    "world_selection_lists", "embark_entries",
    "save_lists", "core_mode_states"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        start: int = 10, duration: int = 10,
        handling: String = "registered") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", ATT, BEN, TRIG,
        kind, scope, IDENT, start, duration, RULE,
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
        for field in ["registered_subject",
                "registrar",
                "registration_beneficiary",
                "registration_trigger",
                "registration_scope",
                "registration_identifier",
                "registration_duration",
                "deregistration_rule",
                "registration_display_rule",
                "registration_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unregistered",
            "unregistered control " + surface)
        check(o.offer("a", ATT, BEN,
            TRIG)["ok"], "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        var d: Dictionary = o.register(
            "a", ATT, BEN, TRIG, 100, IDENT, 10)
        if surface == "core_mode_states":
            check(not d["ok"],
                "core-mode registration refused")
        else:
            check(d["ok"], "register full " + surface)
            check(o.state_of("a") == "registered",
                "registered apart from offered")
            check(o.registered_scope_of("a") == 100,
                "registered scope exact")
            check(not o.activate("a", ATT,
                9)["ok"],
                "activation before start refused")
            var e: Dictionary = o.activate(
                "a", ATT, 10)
            if surface == "title_main_menu_entries":
                check(not e["ok"],
                    "title/main-menu activation refused")
                check(o.refuse("a", ATT,
                    RULE)["ok"],
                    "refuse " + surface)
                check(o.state_of("a") == "refused",
                    "refused apart from registered/void")
            else:
                check(e["ok"], "activate " + surface)
                check(o.state_of("a") == "active",
                    "active apart from registered")
                check(not o.deregister("a", "invented",
                    RULE)["ok"],
                    "unrowed registrar deregister refused")
                check(not o.deregister("a", ATT,
                    "invented")["ok"],
                    "unrowed deregistration rule refused")
                check(o.void_case("a", ATT)["ok"],
                    "void " + surface)
                check(o.state_of("a") == "void",
                    "void apart from active/deregistered")

    var o2 = Owner.new()
    make(o2, "b", "world_selection_lists")
    check(not o2.offer("b", "invented", BEN,
        TRIG)["ok"], "unrowed registrar offer refused")
    check(not o2.offer("b", ATT, "invented",
        TRIG)["ok"], "unrowed beneficiary offer refused")
    check(not o2.offer("b", ATT, BEN,
        "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", ATT, BEN, TRIG)
    check(not o2.register("b", "invented", BEN,
        TRIG, 100, IDENT, 10)["ok"],
        "unrowed registrar register refused")
    check(not o2.register("b", ATT, "invented",
        TRIG, 100, IDENT, 10)["ok"],
        "unrowed beneficiary register refused")
    check(not o2.register("b", ATT, BEN,
        "invented", 100, IDENT, 10)["ok"],
        "beyond unrowed trigger register refused")
    check(not o2.register("b", ATT, BEN,
        TRIG, 101, IDENT, 10)["ok"],
        "beyond unrowed scope refused")
    check(not o2.register("b", ATT, BEN,
        TRIG, 100, "invented", 10)["ok"],
        "beyond unrowed identifier refused")
    check(not o2.register("b", ATT, BEN,
        TRIG, 0, IDENT, 10)["ok"],
        "zero scope refused")
    check(not o2.register("b", ATT, BEN,
        TRIG, 100, IDENT, 9)["ok"],
        "before start refused")
    check(not o2.register("b", ATT, BEN,
        TRIG, 100, IDENT, 11)["ok"],
        "beyond duration start refused")
    check(o2.register("b", ATT, BEN, TRIG,
        100, IDENT, 10)["ok"], "register exact")
    check(not o2.activate("b", "invented", 10)["ok"],
        "unrowed registrar activation refused")
    check(not o2.activate("b", ATT, 20)["ok"],
        "activation after duration refused")
    check(o2.activate("b", ATT, 10)["ok"],
        "activate exact")
    check(o2.void_case("b", ATT)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-registration")
    check(not o2.display("b", "active")["ok"],
        "active over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "refused")["ok"],
        "void as refused refused")
    check(not o2.display("b", "deregistered")["ok"],
        "void as deregistered refused")
    check(not o2.display("b", "no_registration")["ok"],
        "void as no-registration refused")
    check(not o2.display("b", "unregistered")["ok"],
        "void as never-registered refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "world_selection_lists")
    o2.offer("c", ATT, BEN, TRIG)
    o2.register("c", ATT, BEN, TRIG, 100, IDENT, 10)
    o2.activate("c", ATT, 10)
    check(not o2.display("c", "active", "b")["ok"],
        "silently shared registration refused")
    check(o2.offer("b", ATT, BEN,
        TRIG)["ok"], "void re-examined")
    check(o2.register("b", ATT, BEN, TRIG,
        60, IDENT, 10, true)["ok"],
        "conditional registration exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from registered/void")
    check(o2.registered_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b",
        "invented")["ok"],
        "unrowed registrar settle refused")
    check(o2.settle_condition("b", ATT)["ok"],
        "condition settles")
    check(o2.state_of("b") == "registered",
        "settled registered exact")
    check(not o2.refuse("b", ATT,
        "invented")["ok"],
        "unrowed deregistration rule refused")
    check(o2.refuse("b", ATT, RULE)["ok"],
        "refuse exact")
    check(o2.state_of("b") == "refused",
        "refused apart from void/expired")
    check(o2.offer("b", ATT, BEN,
        TRIG)["ok"], "refused re-examined")
    o2.register("b", ATT, BEN, TRIG, 60, IDENT, 10)
    check(o2.deregister("b", ATT, RULE)["ok"],
        "deregister exact")
    check(o2.state_of("b") == "deregistered",
        "deregistered apart from void/expired/refused")
    check(not o2.display("b", "unregistered")["ok"],
        "deregistered as never-registered refused")
    check(o2.offer("b", ATT, BEN,
        TRIG)["ok"], "deregistered re-offered")
    o2.register("b", ATT, BEN, TRIG, 60, IDENT, 10)
    check(o2.expire("b", ATT, RULE, 20)["ok"],
        "expire exact")
    check(o2.state_of("b") == "expired",
        "expired apart from deregistered/void")
    var o3 = Owner.new()
    make(o3, "m1", "embark_entries",
        "shared", 50, 10, 10, "merged")
    make(o3, "m2", "embark_entries",
        "shared", 50, 10, 10, "merged")
    o3.offer("m1", ATT, BEN, TRIG)
    o3.register("m1", ATT, BEN, TRIG, 50, IDENT, 10)
    check(o3.display("m1", "registered", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "world_selection_lists",
        "temporary", 80, 10, 10)
    oe.offer("e", ATT, BEN, TRIG)
    oe.register("e", ATT, BEN, TRIG, 80, IDENT, 10)
    check(not oe.expire("e", ATT, RULE, 19)["ok"],
        "early expiry invented refused")
    check(not oe.expire("e", ATT, "invented", 20)["ok"],
        "unrowed deregistration rule outcome refused")
    check(oe.expire("e", ATT, RULE, 20)["ok"],
        "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from deregistered/void")
    check(not oe.display("e", "no_registration")["ok"],
        "expired as no-registration refused")
    check(not oe.display("e", "unregistered")["ok"],
        "expired as merely unregistered refused")
    check(not oe.display("e", "deregistered")["ok"],
        "expired as deregistered refused")
    check(oe.offer("e", ATT, BEN, TRIG)["ok"],
        "expired re-offered")

    for handling in ["registered", "re_examined",
            "prioritised", "divided", "merged",
            "deregistered", "left_unregistered"]:
        var oh = Owner.new()
        make(oh, "h", "world_selection_lists",
            "limited", 40, 10, 10, handling)
        oh.offer("h", ATT, BEN, TRIG)
        oh.register("h", ATT, BEN, TRIG, 40, IDENT, 10)
        oh.activate("h", ATT, 10)
        check(oh.void_case("h", ATT)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "world_selection_lists",
            "limited", 40, 10, 10, handling)
        oh2.offer("h", ATT, BEN, TRIG)
        check(oh2.register("h", ATT, BEN,
            TRIG, 40, IDENT, 10)["ok"],
            "register handling " + handling)
        check(oh2.refuse("h", ATT, RULE)["ok"],
            "refuse handling " + handling)
        check(oh2.state_of("h") == "refused",
            "refused handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1", "world_selection_lists",
        "full", 99)["ok"], "full scope 99 refused")
    check(not make(o5, "k2", "world_selection_lists",
        "limited", 100)["ok"], "limited 100 refused")
    check(make(o5, "k3", "world_selection_lists",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "world_selection_lists",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "world_selection_lists")["ok"],
        "duplicate refused")
    check(not make(o5, "k6", "world_selection_lists",
        "limited", 40, 0, 10)["ok"],
        "zero start refused")
    check(not make(o5, "k7", "world_selection_lists",
        "limited", 40, 10, 0)["ok"],
        "zero duration refused")

    var o6 = Owner.new()
    check(o6.define_record("n", "world_selection_lists",
        "", "", "", "", "none", 0, "", 0, 0,
        "", "", "", "none")["ok"],
        "no-registration define")
    check(o6.state_of("n") == "no_registration",
        "no-registration explicit, not unregistered")
    check(not o6.display("n", "unregistered")["ok"],
        "no-registration collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "world_selection_lists",
        "temporary", 80, 10, 10)
    o7src.offer("b", ATT, BEN, TRIG)
    o7src.register("b", ATT, BEN, TRIG, 80, IDENT, 10)
    o7src.expire("b", ATT, RULE, 20)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "expired",
        "roundtrip preserves expired")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "unregistered"
    forged["records"]["b"]["registered_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unregistered", "offered", "registered",
        "expired", "unregistered"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-unregistered refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "no_registration"
    forged["records"]["b"]["registered_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unregistered", "offered", "registered",
        "expired", "no_registration"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-no-registration refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = ["active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged active-never-offered refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["registered_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "world_selection_lists")
    o8.offer("r", ATT, BEN, TRIG)
    o8.register("r", ATT, BEN, TRIG, 100, IDENT, 10)
    o8.void_case("r", ATT)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "active"
    forged["records"]["r"]["registered_scope"] = 100
    forged["records"]["r"]["history"] = [
        "unregistered", "offered", "registered",
        "void", "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-active refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "core_mode_states"
    forged["records"]["b"]["state"] = "registered"
    forged["records"]["b"]["history"] = [
        "unregistered", "offered", "registered"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged core-mode registration refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "title_main_menu_entries"
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = [
        "unregistered", "offered", "registered",
        "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged title/main-menu activation refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["identifier"] = ""
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented identifier refused")
    var o9 = Owner.new()
    make(o9, "v", "world_selection_lists")
    o9.offer("v", ATT, BEN, TRIG)
    o9.register("v", ATT, BEN, TRIG, 100, IDENT, 10)
    o9.deregister("v", ATT, RULE)
    forged = o9.serialize()
    forged["records"]["v"]["state"] = "unregistered"
    forged["records"]["v"]["history"] = [
        "unregistered", "offered", "registered",
        "deregistered", "unregistered"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged deregistered-as-never-registered refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-99-01-F15-1-63-registration"
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_63_gate fails=0")
    else:
        print("FAIL verify_prompt_1_63_gate fails=", fails)
    quit(1 if fails > 0 else 0)
