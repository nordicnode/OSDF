extends SceneTree

## Prompt 1.62 gate: core attestation forms.
## Self-test only, PARTIAL naming
## VERIFY-98-01-F15-1-62-attestation and 70.93.

const Owner := preload(
    "res://scripts/core_attestation_forms_record.gd")
const ATT := "rowed attester"
const BEN := "rowed beneficiary"
const TRIG := "rowed attestation trigger interim basis in words"
const RULE := "rowed revocation rule interim basis in words"
const SURFACES := ["core_menus", "mode_states",
    "embark_caravan_surfaces",
    "announcement_surfaces",
    "input_display_states"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", scope: int = 100,
        start: int = 10, validity: int = 10,
        handling: String = "attested") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", ATT, BEN, TRIG,
        kind, scope, start, validity, RULE,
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
        for field in ["attested_subject",
                "attester",
                "attestation_beneficiary",
                "attestation_trigger",
                "attestation_scope",
                "attestation_validity_period",
                "revocation_rule",
                "attestation_display_rule",
                "attestation_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 20, "20 impossible")
    print("census rows=150 impossible=20")

    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unattested",
            "unattested control " + surface)
        check(o.offer("a", ATT, BEN,
            TRIG)["ok"], "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        var d: Dictionary = o.attest(
            "a", ATT, BEN, TRIG, 100, 10)
        if surface == "input_display_states":
            check(not d["ok"],
                "input/display attestation refused")
        else:
            check(d["ok"], "attest full " + surface)
            check(o.state_of("a") == "attested",
                "attested apart from offered")
            check(o.attested_scope_of("a") == 100,
                "attested scope exact")
            check(not o.activate("a", ATT,
                9)["ok"],
                "activation before start refused")
            var e: Dictionary = o.activate(
                "a", ATT, 10)
            if surface == "core_menus":
                check(not e["ok"],
                    "core-menu activation refused")
                check(o.refuse("a", ATT,
                    RULE)["ok"],
                    "refuse " + surface)
                check(o.state_of("a") == "refused",
                    "refused apart from attested/void")
            else:
                check(e["ok"], "activate " + surface)
                check(o.state_of("a") == "active",
                    "active apart from attested")
                check(not o.revoke("a", "invented",
                    RULE)["ok"],
                    "unrowed attester revoke refused")
                check(not o.revoke("a", ATT,
                    "invented")["ok"],
                    "unrowed revocation rule refused")
                check(o.void_case("a", ATT)["ok"],
                    "void " + surface)
                check(o.state_of("a") == "void",
                    "void apart from active/revoked")

    var o2 = Owner.new()
    make(o2, "b", "mode_states")
    check(not o2.offer("b", "invented", BEN,
        TRIG)["ok"], "unrowed attester offer refused")
    check(not o2.offer("b", ATT, "invented",
        TRIG)["ok"], "unrowed beneficiary offer refused")
    check(not o2.offer("b", ATT, BEN,
        "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", ATT, BEN, TRIG)
    check(not o2.attest("b", "invented", BEN,
        TRIG, 100, 10)["ok"],
        "unrowed attester attest refused")
    check(not o2.attest("b", ATT, "invented",
        TRIG, 100, 10)["ok"],
        "unrowed beneficiary attest refused")
    check(not o2.attest("b", ATT, BEN,
        "invented", 100, 10)["ok"],
        "beyond unrowed trigger attest refused")
    check(not o2.attest("b", ATT, BEN,
        TRIG, 101, 10)["ok"],
        "beyond unrowed scope refused")
    check(not o2.attest("b", ATT, BEN,
        TRIG, 0, 10)["ok"],
        "zero scope refused")
    check(not o2.attest("b", ATT, BEN,
        TRIG, 100, 9)["ok"],
        "before start refused")
    check(not o2.attest("b", ATT, BEN,
        TRIG, 100, 11)["ok"],
        "beyond validity start refused")
    check(o2.attest("b", ATT, BEN, TRIG,
        100, 10)["ok"], "attest exact")
    check(not o2.activate("b", "invented", 10)["ok"],
        "unrowed attester activation refused")
    check(not o2.activate("b", ATT, 20)["ok"],
        "activation after validity refused")
    check(o2.activate("b", ATT, 10)["ok"],
        "activate exact")
    check(o2.void_case("b", ATT)["ok"], "void")
    check(o2.state_of("b") == "void",
        "void apart from conditional/no-attestation")
    check(not o2.display("b", "active")["ok"],
        "active over void refused")
    check(not o2.display("b", "conditional")["ok"],
        "void as merely conditional refused")
    check(not o2.display("b", "refused")["ok"],
        "void as refused refused")
    check(not o2.display("b", "revoked")["ok"],
        "void as revoked refused")
    check(not o2.display("b", "no_attestation")["ok"],
        "void as no-attestation refused")
    check(not o2.display("b", "unattested")["ok"],
        "void as never-attested refused")
    check(o2.display("b", "void")["ok"],
        "void display exact")
    make(o2, "c", "mode_states")
    o2.offer("c", ATT, BEN, TRIG)
    o2.attest("c", ATT, BEN, TRIG, 100, 10)
    o2.activate("c", ATT, 10)
    check(not o2.display("c", "active", "b")["ok"],
        "silently shared attestation refused")
    check(o2.offer("b", ATT, BEN,
        TRIG)["ok"], "void re-examined")
    check(o2.attest("b", ATT, BEN, TRIG,
        60, 10, true)["ok"],
        "conditional attestation exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from attested/void")
    check(o2.attested_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b",
        "invented")["ok"],
        "unrowed attester settle refused")
    check(o2.settle_condition("b", ATT)["ok"],
        "condition settles")
    check(o2.state_of("b") == "attested",
        "settled attested exact")
    check(not o2.refuse("b", ATT,
        "invented")["ok"],
        "unrowed revocation rule refused")
    check(o2.refuse("b", ATT, RULE)["ok"],
        "refuse exact")
    check(o2.state_of("b") == "refused",
        "refused apart from void/expired")
    check(o2.offer("b", ATT, BEN,
        TRIG)["ok"], "refused re-examined")
    o2.attest("b", ATT, BEN, TRIG, 60, 10)
    check(o2.revoke("b", ATT, RULE)["ok"],
        "revoke exact")
    check(o2.state_of("b") == "revoked",
        "revoked apart from void/expired/refused")
    check(not o2.display("b", "unattested")["ok"],
        "revoked as never-attested refused")
    check(o2.offer("b", ATT, BEN,
        TRIG)["ok"], "revoked re-offered")
    o2.attest("b", ATT, BEN, TRIG, 60, 10)
    check(o2.expire("b", ATT, RULE, 20)["ok"],
        "expire exact")
    check(o2.state_of("b") == "expired",
        "expired apart from revoked/void")
    var o3 = Owner.new()
    make(o3, "m1", "embark_caravan_surfaces",
        "shared", 50, 10, 10, "merged")
    make(o3, "m2", "embark_caravan_surfaces",
        "shared", 50, 10, 10, "merged")
    o3.offer("m1", ATT, BEN, TRIG)
    o3.attest("m1", ATT, BEN, TRIG, 50, 10)
    check(o3.display("m1", "attested", "m2")["ok"],
        "merged shared acceptance exact")

    var oe = Owner.new()
    make(oe, "e", "mode_states",
        "temporary", 80, 10, 10)
    oe.offer("e", ATT, BEN, TRIG)
    oe.attest("e", ATT, BEN, TRIG, 80, 10)
    check(not oe.expire("e", ATT, RULE, 19)["ok"],
        "early expiry invented refused")
    check(not oe.expire("e", ATT, "invented", 20)["ok"],
        "unrowed revocation rule outcome refused")
    check(oe.expire("e", ATT, RULE, 20)["ok"],
        "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from revoked/void")
    check(not oe.display("e", "no_attestation")["ok"],
        "expired as no-attestation refused")
    check(not oe.display("e", "unattested")["ok"],
        "expired as merely unattested refused")
    check(not oe.display("e", "revoked")["ok"],
        "expired as revoked refused")
    check(oe.offer("e", ATT, BEN, TRIG)["ok"],
        "expired re-offered")

    for handling in ["attested", "re_examined",
            "prioritised", "divided", "merged",
            "revoked", "left_unattested"]:
        var oh = Owner.new()
        make(oh, "h", "mode_states",
            "limited", 40, 10, 10, handling)
        oh.offer("h", ATT, BEN, TRIG)
        oh.attest("h", ATT, BEN, TRIG, 40, 10)
        oh.activate("h", ATT, 10)
        check(oh.void_case("h", ATT)["ok"],
            "void handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "mode_states",
            "limited", 40, 10, 10, handling)
        oh2.offer("h", ATT, BEN, TRIG)
        check(oh2.attest("h", ATT, BEN,
            TRIG, 40, 10)["ok"],
            "attest handling " + handling)
        check(oh2.refuse("h", ATT, RULE)["ok"],
            "refuse handling " + handling)
        check(oh2.state_of("h") == "refused",
            "refused handling exact")

    var o5 = Owner.new()
    check(not make(o5, "k1", "mode_states",
        "full", 99)["ok"], "full scope 99 refused")
    check(not make(o5, "k2", "mode_states",
        "limited", 100)["ok"], "limited 100 refused")
    check(make(o5, "k3", "mode_states",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "mode_states",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "mode_states")["ok"],
        "duplicate refused")
    check(not make(o5, "k6", "mode_states",
        "limited", 40, 0, 10)["ok"],
        "zero start refused")
    check(not make(o5, "k7", "mode_states",
        "limited", 40, 10, 0)["ok"],
        "zero validity refused")

    var o6 = Owner.new()
    check(o6.define_record("n", "mode_states",
        "", "", "", "", "none", 0, 0, 0,
        "", "", "", "none")["ok"],
        "no-attestation define")
    check(o6.state_of("n") == "no_attestation",
        "no-attestation explicit, not unattested")
    check(not o6.display("n", "unattested")["ok"],
        "no-attestation collapsed refused")

    var o7src = Owner.new()
    make(o7src, "b", "mode_states",
        "temporary", 80, 10, 10)
    o7src.offer("b", ATT, BEN, TRIG)
    o7src.attest("b", ATT, BEN, TRIG, 80, 10)
    o7src.expire("b", ATT, RULE, 20)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "expired",
        "roundtrip preserves expired")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "unattested"
    forged["records"]["b"]["attested_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unattested", "offered", "attested",
        "expired", "unattested"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-unattested refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "no_attestation"
    forged["records"]["b"]["attested_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unattested", "offered", "attested",
        "expired", "no_attestation"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged expired-as-no-attestation refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = ["active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged active-never-offered refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["attested_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "mode_states")
    o8.offer("r", ATT, BEN, TRIG)
    o8.attest("r", ATT, BEN, TRIG, 100, 10)
    o8.void_case("r", ATT)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "active"
    forged["records"]["r"]["attested_scope"] = 100
    forged["records"]["r"]["history"] = [
        "unattested", "offered", "attested",
        "void", "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged void-as-active refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "input_display_states"
    forged["records"]["b"]["state"] = "attested"
    forged["records"]["b"]["history"] = [
        "unattested", "offered", "attested"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged input/display attestation refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "core_menus"
    forged["records"]["b"]["state"] = "active"
    forged["records"]["b"]["history"] = [
        "unattested", "offered", "attested",
        "active"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged core-menu activation refused")
    var o9 = Owner.new()
    make(o9, "v", "mode_states")
    o9.offer("v", ATT, BEN, TRIG)
    o9.attest("v", ATT, BEN, TRIG, 100, 10)
    o9.revoke("v", ATT, RULE)
    forged = o9.serialize()
    forged["records"]["v"]["state"] = "unattested"
    forged["records"]["v"]["history"] = [
        "unattested", "offered", "attested",
        "revoked", "unattested"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged revoked-as-never-attested refused")

    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    var needle := "VERIFY-98-01-F15-1-62-attestation"
    var id_rows := 0
    for line in reg.split("\n"):
        if line.begins_with("ID: " + needle):
            id_rows += 1
    check(id_rows == 1, "register row exactly once")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_62_gate fails=0")
    else:
        print("FAIL verify_prompt_1_62_gate fails=", fails)
    quit(1 if fails > 0 else 0)
