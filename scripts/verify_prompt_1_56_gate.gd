extends SceneTree

## Prompt 1.56 gate: core commitment forms.
## Self-test only, PARTIAL naming
## VERIFY-92-01-F15-1-56-commitment and 70.87.

const Owner := preload(
    "res://scripts/core_commitment_record.gd")
const PARTY := "rowed committing party"
const TRIG := "rowed commitment trigger interim basis in words"
const REL := "rowed release rule interim basis in words"
const SURFACES := ["title_main_menu_entries",
    "mode_selection_lists",
    "world_fortress_entries",
    "start_continue_choices",
    "core_status_displays"]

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
        "rowed subject", PARTY, TRIG, kind, scope,
        duration, REL, "rowed breach consequence",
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
        for field in ["committed_subject",
                "committing_party", "commitment_trigger",
                "commitment_scope", "commitment_duration",
                "release_rule", "breach_consequence",
                "commitment_display_rule",
                "commitment_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "uncommitted",
            "uncommitted control " + surface)
        check(o.offer("a", PARTY, TRIG)["ok"],
            "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        var g: Dictionary = o.commit(
            "a", PARTY, TRIG, 100)
        if surface == "core_status_displays":
            check(not g["ok"],
                "core-status commitment refused")
        else:
            check(g["ok"], "commit full " + surface)
            check(o.state_of("a") == "committed",
                "committed apart from offered")
            check(o.granted_scope_of("a") == 100,
                "granted scope exact")
            check(not o.fulfil("a", PARTY)["ok"],
                "fulfilled never merely committed")
            check(o.activate("a", PARTY)["ok"],
                "activate " + surface)
            check(o.state_of("a") == "active",
                "active apart from committed")
            check(o.fulfil("a", PARTY)["ok"],
                "fulfil " + surface)
            check(o.state_of("a") == "fulfilled",
                "fulfilled apart from active")

    var o2 = Owner.new()
    make(o2, "b", "world_fortress_entries")
    check(not o2.offer("b", "invented", TRIG)["ok"],
        "unrowed party offer refused")
    check(not o2.offer("b", PARTY, "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", PARTY, TRIG)
    check(not o2.commit("b", "invented", TRIG, 100)["ok"],
        "unrowed party commit refused")
    check(not o2.commit("b", PARTY, "invented", 100)["ok"],
        "beyond unrowed trigger commit refused")
    check(not o2.commit("b", PARTY, TRIG, 101)["ok"],
        "beyond unrowed scope refused")
    check(not o2.commit("b", PARTY, TRIG, 0)["ok"],
        "zero scope refused")
    check(o2.commit("b", PARTY, TRIG, 100)["ok"],
        "commit exact")
    check(o2.breach("b", PARTY)["ok"], "breach")
    check(o2.state_of("b") == "breached",
        "breached apart from conditional/no-commitment")
    check(not o2.display("b", "fulfilled")["ok"],
        "fulfilled over breached refused")
    check(not o2.display("b", "conditional")["ok"],
        "breached as merely conditional refused")
    check(not o2.display("b", "no_commitment")["ok"],
        "breached as no-commitment refused")
    check(not o2.display("b", "uncommitted")["ok"],
        "breached as never-committed refused")
    check(o2.display("b", "breached")["ok"],
        "breached display exact")
    make(o2, "c", "world_fortress_entries")
    o2.offer("c", PARTY, TRIG)
    o2.commit("c", PARTY, TRIG, 100)
    o2.activate("c", PARTY)
    o2.fulfil("c", PARTY)
    check(not o2.display("c", "fulfilled", "b")["ok"],
        "silently shared commitment refused")
    check(o2.offer("b", PARTY, TRIG)["ok"],
        "breached re-examined")
    check(o2.commit("b", PARTY, TRIG, 60, true)["ok"],
        "conditional commit exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from committed/breached")
    check(o2.granted_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b", "invented")["ok"],
        "unrowed party settle refused")
    check(o2.settle_condition("b", PARTY)["ok"],
        "condition settles")
    check(o2.state_of("b") == "committed",
        "settled committed exact")
    var o3 = Owner.new()
    make(o3, "m1", "start_continue_choices",
        "shared", 50, 10, "merged")
    make(o3, "m2", "start_continue_choices",
        "shared", 50, 10, "merged")
    o3.offer("m1", PARTY, TRIG)
    o3.commit("m1", PARTY, TRIG, 50)
    check(o3.display("m1", "committed", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "world_fortress_entries",
        "temporary", 80, 10)
    oe.offer("e", PARTY, TRIG)
    oe.commit("e", PARTY, TRIG, 80)
    check(not oe.expire("e", 9)["ok"],
        "early expiry invented refused")
    check(oe.expire("e", 10)["ok"], "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from released")
    var orl = Owner.new()
    make(orl, "r", "world_fortress_entries")
    orl.offer("r", PARTY, TRIG)
    orl.commit("r", PARTY, TRIG, 100)
    check(not orl.release_case("r", "invented", REL)["ok"],
        "unrowed party release refused")
    check(not orl.release_case("r", PARTY, "invented")["ok"],
        "unrowed release rule refused")
    check(orl.release_case("r", PARTY, REL)["ok"],
        "release")
    check(orl.state_of("r") == "released",
        "released apart from no-commitment")
    check(not orl.display("r", "no_commitment")["ok"],
        "released as no-commitment refused")
    check(not orl.display("r", "uncommitted")["ok"],
        "released as merely uncommitted refused")

    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "released", "left_uncommitted"]:
        var oh = Owner.new()
        make(oh, "h", "world_fortress_entries",
            "limited", 40, 10, handling)
        oh.offer("h", PARTY, TRIG)
        oh.commit("h", PARTY, TRIG, 40)
        check(oh.breach("h", PARTY)["ok"],
            "breach handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "world_fortress_entries",
            "limited", 40, 10, handling)
        oh2.offer("h", PARTY, TRIG)
        oh2.commit("h", PARTY, TRIG, 40)
        check(oh2.release_case("h", PARTY, REL)["ok"],
            "release handling " + handling)
        check(oh2.state_of("h") == "released",
            "released handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1", "world_fortress_entries",
        "full", 99)["ok"], "full 99 refused")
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
    make(o6, "t", "title_main_menu_entries")
    o6.offer("t", PARTY, TRIG)
    o6.commit("t", PARTY, TRIG, 100)
    check(not o6.breach("t", PARTY)["ok"],
        "title/main-menu breach refused")
    check(o6.state_of("t") == "committed",
        "title breach rolled back")
    check(o6.define_record("n", "world_fortress_entries",
        "", "", "", "none", 0, 0, "", "", "", "",
        "none")["ok"], "no-commitment define")
    check(o6.state_of("n") == "no_commitment",
        "no-commitment explicit, not uncommitted")
    check(not o6.display("n", "uncommitted")["ok"],
        "no-commitment collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "world_fortress_entries")
    o7src.offer("b", PARTY, TRIG)
    o7src.commit("b", PARTY, TRIG, 100)
    o7src.release_case("b", PARTY, REL)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "released",
        "roundtrip preserves released")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "uncommitted"
    forged["records"]["b"]["granted_scope"] = 0
    forged["records"]["b"]["history"] = [
        "uncommitted", "offered", "committed",
        "released", "uncommitted"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged released-as-uncommitted refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "fulfilled"
    forged["records"]["b"]["history"] = ["fulfilled"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged fulfilled-never-offered refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["granted_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "world_fortress_entries")
    o8.offer("r", PARTY, TRIG)
    o8.commit("r", PARTY, TRIG, 100)
    o8.breach("r", PARTY)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "fulfilled"
    forged["records"]["r"]["granted_scope"] = 100
    forged["records"]["r"]["history"] = [
        "uncommitted", "offered", "committed",
        "breached", "fulfilled"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged breached-as-fulfilled refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "core_status_displays"
    forged["records"]["b"]["state"] = "committed"
    forged["records"]["b"]["history"] = [
        "uncommitted", "offered", "committed"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged core-status commitment refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_56_gate fails=0")
    else:
        print("FAIL verify_prompt_1_56_gate fails=", fails)
    quit(1 if fails > 0 else 0)
