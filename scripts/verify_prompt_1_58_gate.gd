extends SceneTree

## Prompt 1.58 gate: core delegation forms.
## Self-test only, PARTIAL naming
## VERIFY-94-01-F15-1-58-delegation and 70.89.

const Owner := preload(
    "res://scripts/core_delegation_proxy_record.gd")
const DELEGATOR := "rowed delegator"
const DELEGATE := "rowed delegate"
const TRIG := "rowed delegation trigger interim basis in words"
const REVOKE := "rowed revocation rule interim basis in words"
const SURFACES := ["title_main_menu_entries",
    "mode_selection_lists",
    "world_fortress_entries",
    "options_settings_entries",
    "quit_continue_prompts"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        duration: int = 10,
        handling: String = "held") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", DELEGATOR, DELEGATE, TRIG,
        kind, scope, duration, REVOKE,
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
        for field in ["delegated_subject",
                "delegator", "delegate",
                "delegation_trigger",
                "delegation_scope",
                "delegation_duration",
                "revocation_rule",
                "delegation_display_rule",
                "delegation_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "undelegated",
            "undelegated control " + surface)
        check(o.offer("a", DELEGATOR, DELEGATE,
            TRIG)["ok"], "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        var d: Dictionary = o.delegate_case(
            "a", DELEGATOR, DELEGATE, TRIG, 100)
        if surface == "options_settings_entries":
            check(not d["ok"],
                "options/settings delegation refused")
        else:
            check(d["ok"], "delegate full " + surface)
            check(o.state_of("a") == "delegated",
                "delegated apart from offered")
            check(o.granted_scope_of("a") == 100,
                "granted scope exact")
            check(not o.exercise("a", DELEGATE,
                100)["ok"],
                "exercised never merely delegated")
            check(o.activate("a", DELEGATE)["ok"],
                "activate " + surface)
            check(o.state_of("a") == "active",
                "active apart from delegated")
            var e: Dictionary = o.exercise(
                "a", DELEGATE, 100)
            if surface == "title_main_menu_entries":
                check(not e["ok"],
                    "title/main-menu exercise refused")
            else:
                check(e["ok"], "exercise " + surface)
                check(o.state_of("a") == "exercised",
                    "exercised apart from active")
                check(o.revoke("a", DELEGATOR,
                    REVOKE)["ok"],
                    "revoke " + surface)
                check(o.state_of("a") == "revoked",
                    "revoked apart from exercised/void")

    var o2 = Owner.new()
    make(o2, "b", "world_fortress_entries")
    check(not o2.offer("b", "invented", DELEGATE,
        TRIG)["ok"], "unrowed delegator offer refused")
    check(not o2.offer("b", DELEGATOR, "invented",
        TRIG)["ok"], "unrowed delegate offer refused")
    check(not o2.offer("b", DELEGATOR, DELEGATE,
        "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", DELEGATOR, DELEGATE, TRIG)
    check(not o2.delegate_case("b", "invented",
        DELEGATE, TRIG, 100)["ok"],
        "unrowed delegator delegation refused")
    check(not o2.delegate_case("b", DELEGATOR,
        "invented", TRIG, 100)["ok"],
        "unrowed delegate delegation refused")
    check(not o2.delegate_case("b", DELEGATOR,
        DELEGATE, "invented", 100)["ok"],
        "beyond unrowed trigger delegation refused")
    check(not o2.delegate_case("b", DELEGATOR,
        DELEGATE, TRIG, 101)["ok"],
        "beyond unrowed scope refused")
    check(not o2.delegate_case("b", DELEGATOR,
        DELEGATE, TRIG, 0)["ok"],
        "zero scope refused")
    check(o2.delegate_case("b", DELEGATOR, DELEGATE,
        TRIG, 100)["ok"], "delegate exact")
    o2.activate("b", DELEGATE)
    check(not o2.exercise("b", "invented", 100)["ok"],
        "unrowed delegate exercise refused")
    check(not o2.exercise("b", DELEGATE, 101)["ok"],
        "exercised beyond scope refused")
    check(o2.void_case("b", DELEGATOR)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-delegation")
    check(not o2.display("b", "exercised")["ok"],
        "exercised over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "revoked")["ok"],
        "void as revoked refused")
    check(not o2.display("b", "no_delegation")["ok"],
        "void as no-delegation refused")
    check(not o2.display("b", "undelegated")["ok"],
        "void as never-delegated refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "world_fortress_entries")
    o2.offer("c", DELEGATOR, DELEGATE, TRIG)
    o2.delegate_case("c", DELEGATOR, DELEGATE,
        TRIG, 100)
    o2.activate("c", DELEGATE)
    o2.exercise("c", DELEGATE, 100)
    check(not o2.display("c", "exercised", "b")["ok"],
        "silently shared delegation refused")
    check(o2.offer("b", DELEGATOR, DELEGATE,
        TRIG)["ok"], "void re-examined")
    check(o2.delegate_case("b", DELEGATOR, DELEGATE,
        TRIG, 60, true)["ok"],
        "conditional delegation exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from delegated/void")
    check(o2.granted_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b",
        "invented")["ok"],
        "unrowed delegator settle refused")
    check(o2.settle_condition("b", DELEGATOR)["ok"],
        "condition settles")
    check(o2.state_of("b") == "delegated",
        "settled delegated exact")
    check(not o2.revoke("b", DELEGATOR,
        "invented")["ok"],
        "unrowed revocation rule refused")
    check(o2.revoke("b", DELEGATOR, REVOKE)["ok"],
        "revoke exact")
    check(o2.state_of("b") == "revoked",
        "revoked apart from void/expired")
    var o3 = Owner.new()
    make(o3, "m1", "quit_continue_prompts",
        "shared", 50, 10, "merged")
    make(o3, "m2", "quit_continue_prompts",
        "shared", 50, 10, "merged")
    o3.offer("m1", DELEGATOR, DELEGATE, TRIG)
    o3.delegate_case("m1", DELEGATOR, DELEGATE,
        TRIG, 50)
    check(o3.display("m1", "delegated", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "world_fortress_entries",
        "temporary", 80, 10)
    oe.offer("e", DELEGATOR, DELEGATE, TRIG)
    oe.delegate_case("e", DELEGATOR, DELEGATE,
        TRIG, 80)
    check(not oe.expire("e", 9)["ok"],
        "early expiry invented refused")
    check(oe.expire("e", 10)["ok"], "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from revoked/void")
    check(not oe.display("e", "no_delegation")["ok"],
        "expired as no-delegation refused")
    check(not oe.display("e", "undelegated")["ok"],
        "expired as merely undelegated refused")
    check(not oe.display("e", "revoked")["ok"],
        "expired as revoked refused")

    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "exercised", "left_undelegated"]:
        var oh = Owner.new()
        make(oh, "h", "world_fortress_entries",
            "limited", 40, 10, handling)
        oh.offer("h", DELEGATOR, DELEGATE, TRIG)
        oh.delegate_case("h", DELEGATOR, DELEGATE,
            TRIG, 40)
        oh.activate("h", DELEGATE)
        oh.exercise("h", DELEGATE, 40)
        check(oh.void_case("h", DELEGATOR)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "world_fortress_entries",
            "limited", 40, 10, handling)
        oh2.offer("h", DELEGATOR, DELEGATE, TRIG)
        oh2.delegate_case("h", DELEGATOR, DELEGATE,
            TRIG, 40)
        oh2.activate("h", DELEGATE)
        check(oh2.exercise("h", DELEGATE, 40)["ok"],
            "exercise handling " + handling)
        check(oh2.state_of("h") == "exercised",
            "exercised handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1", "world_fortress_entries",
        "full", 99)["ok"], "full scope 99 refused")
    check(not make(o5, "k2", "world_fortress_entries",
        "limited", 100)["ok"], "limited 100 refused")
    check(make(o5, "k3", "world_fortress_entries",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "world_fortress_entries",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "world_fortress_entries")["ok"],
        "duplicate refused")
    check(not make(o5, "k6", "world_fortress_entries",
        "limited", 40, 0)["ok"],
        "zero duration refused")

    var o6 = Owner.new()
    check(o6.define_record("n",
        "world_fortress_entries", "", "", "", "",
        "none", 0, 0, "", "", "", "none")["ok"],
        "no-delegation define")
    check(o6.state_of("n") == "no_delegation",
        "no-delegation explicit, not undelegated")
    check(not o6.display("n", "undelegated")["ok"],
        "no-delegation collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "world_fortress_entries",
        "temporary", 80, 10)
    o7src.offer("b", DELEGATOR, DELEGATE, TRIG)
    o7src.delegate_case("b", DELEGATOR, DELEGATE,
        TRIG, 80)
    o7src.expire("b", 10)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "expired",
        "roundtrip preserves expired")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "undelegated"
    forged["records"]["b"]["granted_scope"] = 0
    forged["records"]["b"]["history"] = [
        "undelegated", "offered", "delegated",
        "expired", "undelegated"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-undelegated refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "exercised"
    forged["records"]["b"]["history"] = ["exercised"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged exercised-never-offered refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["granted_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "world_fortress_entries")
    o8.offer("r", DELEGATOR, DELEGATE, TRIG)
    o8.delegate_case("r", DELEGATOR, DELEGATE,
        TRIG, 100)
    o8.void_case("r", DELEGATOR)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "exercised"
    forged["records"]["r"]["granted_scope"] = 100
    forged["records"]["r"]["history"] = [
        "undelegated", "offered", "delegated",
        "active", "void", "exercised"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-exercised refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "options_settings_entries"
    forged["records"]["b"]["state"] = "delegated"
    forged["records"]["b"]["history"] = [
        "undelegated", "offered", "delegated"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged options/settings delegation refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "title_main_menu_entries"
    forged["records"]["b"]["state"] = "exercised"
    forged["records"]["b"]["history"] = [
        "undelegated", "offered", "delegated",
        "active", "exercised"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged title/main-menu exercise refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-94-01-F15-1-58-delegation"
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_58_gate fails=0")
    else:
        print("FAIL verify_prompt_1_58_gate fails=", fails)
    quit(1 if fails > 0 else 0)
