extends SceneTree

## Prompt 1.55 gate: core consent forms.
## Self-test only, PARTIAL naming
## VERIFY-91-01-F15-1-55-consent and 70.86.

const Owner := preload(
    "res://scripts/core_consent_record.gd")
const PARTY := "rowed consenting party"
const TRIG := "rowed consent trigger interim basis in words"
const REV := "rowed revocation rule interim basis in words"
const SURFACES := ["main_menu_mode_entries",
    "embark_world_entries",
    "pause_step_controls",
    "quit_abandon_confirmations"]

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
        duration, REV, "rowed refusal consequence",
        "rowed display rule", "rowed recording",
        handling)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 108, "census 108")
    var impossible := 0
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_reason"]) != "",
                "impossible reason printed")
        for field in ["consented_subject",
                "consenting_party", "consent_trigger",
                "consent_scope", "consent_duration",
                "revocation_rule",
                "refusal_consequence",
                "consent_display_rule",
                "consent_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 18, "18 impossible")
    print("census rows=108 impossible=18")

    # Unasked control + full flow every surface.
    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unasked",
            "unasked control " + surface)
        check(o.ask("a", PARTY, TRIG)["ok"],
            "ask " + surface)
        check(o.state_of("a") == "asked",
            "asked distinct " + surface)
        var g: Dictionary = o.grant(
            "a", PARTY, TRIG, 100)
        if surface == "pause_step_controls":
            check(not g["ok"],
                "pause/step consent refused")
        else:
            check(g["ok"], "grant full " + surface)
            check(o.state_of("a") == "consented",
                "consented apart from asked")
            check(o.granted_scope_of("a") == 100,
                "granted scope exact")

    # Unrowed party/trigger/scope refusals.
    var o2 = Owner.new()
    make(o2, "b", "embark_world_entries")
    check(not o2.ask("b", "invented", TRIG)["ok"],
        "unrowed party ask refused")
    check(not o2.ask("b", PARTY, "invented")["ok"],
        "unrowed trigger ask refused")
    o2.ask("b", PARTY, TRIG)
    check(not o2.grant("b", "invented", TRIG, 100)["ok"],
        "unrowed party grant refused")
    check(not o2.grant("b", PARTY, "invented", 100)["ok"],
        "beyond unrowed trigger grant refused")
    check(not o2.grant("b", PARTY, TRIG, 101)["ok"],
        "beyond unrowed scope refused")
    check(not o2.grant("b", PARTY, TRIG, 0)["ok"],
        "zero scope refused")

    # Refused, hazard 1, re-examination.
    check(o2.refuse("b", PARTY)["ok"], "refuse")
    check(o2.state_of("b") == "refused",
        "refused apart from conditional/no-consent")
    check(not o2.display("b", "consented")["ok"],
        "granted consent over refused refused")
    check(not o2.display("b", "conditional")["ok"],
        "refused as merely conditional refused")
    check(not o2.display("b", "no_consent")["ok"],
        "refused as no-consent refused")
    check(not o2.display("b", "unasked")["ok"],
        "refused as never-asked refused")
    check(o2.display("b", "refused")["ok"],
        "refused display exact")
    make(o2, "c", "embark_world_entries")
    o2.ask("c", PARTY, TRIG)
    o2.grant("c", PARTY, TRIG, 100)
    check(not o2.display("c", "consented", "b")["ok"],
        "silently shared consent refused")
    check(o2.ask("b", PARTY, TRIG)["ok"],
        "refused re-examined")
    check(o2.grant("b", PARTY, TRIG, 60, true)["ok"],
        "conditional grant exact")
    check(o2.state_of("b") == "conditional",
        "conditional apart from consented/refused")
    check(o2.granted_scope_of("b") == 60,
        "conditional scope stated")
    check(not o2.settle_condition("b", "invented")["ok"],
        "unrowed party settle refused")
    check(o2.settle_condition("b", PARTY)["ok"],
        "condition settles")
    check(o2.state_of("b") == "consented",
        "settled consented exact")
    var o3 = Owner.new()
    make(o3, "m1", "quit_abandon_confirmations",
        "shared", 50, 10, "merged")
    make(o3, "m2", "quit_abandon_confirmations",
        "shared", 50, 10, "merged")
    o3.ask("m1", PARTY, TRIG)
    o3.grant("m1", PARTY, TRIG, 50)
    check(o3.display("m1", "consented", "m2")["ok"],
        "merged shared acceptance exact")

    # Expiry, revocation, withdrawal distinct.
    var oe = Owner.new()
    make(oe, "e", "embark_world_entries",
        "temporary", 80, 10)
    oe.ask("e", PARTY, TRIG)
    oe.grant("e", PARTY, TRIG, 80)
    check(not oe.expire("e", 9)["ok"],
        "early expiry invented refused")
    check(oe.expire("e", 10)["ok"], "expire")
    check(oe.state_of("e") == "expired",
        "expired apart from revoked")
    var orv = Owner.new()
    make(orv, "r", "embark_world_entries")
    orv.ask("r", PARTY, TRIG)
    orv.grant("r", PARTY, TRIG, 100)
    check(not orv.revoke("r", "invented", REV)["ok"],
        "unrowed party revoke refused")
    check(not orv.revoke("r", PARTY, "invented")["ok"],
        "unrowed revocation rule refused")
    check(orv.revoke("r", PARTY, REV)["ok"], "revoke")
    check(orv.state_of("r") == "revoked",
        "revoked apart from no-consent")
    check(not orv.display("r", "no_consent")["ok"],
        "revoked as no-consent refused")
    check(not orv.display("r", "unasked")["ok"],
        "revoked as never-asked refused")
    var ow = Owner.new()
    make(ow, "w", "quit_abandon_confirmations")
    ow.ask("w", PARTY, TRIG)
    ow.grant("w", PARTY, TRIG, 100)
    check(not ow.withdraw("w", "invented")["ok"],
        "unrowed subject withdraw refused")
    check(ow.withdraw("w", "rowed subject")["ok"],
        "withdraw")
    check(ow.state_of("w") == "withdrawn",
        "withdrawn apart from revoked/no-consent")

    # All seven handlings at refusal/revocation.
    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "released", "left_unasked"]:
        var oh = Owner.new()
        make(oh, "h", "embark_world_entries",
            "limited", 40, 10, handling)
        oh.ask("h", PARTY, TRIG)
        check(oh.refuse("h", PARTY)["ok"],
            "refuse handling " + handling)
        var oh2 = Owner.new()
        make(oh2, "h", "embark_world_entries",
            "limited", 40, 10, handling)
        oh2.ask("h", PARTY, TRIG)
        oh2.grant("h", PARTY, TRIG, 40)
        check(oh2.revoke("h", PARTY, REV)["ok"],
            "revoke handling " + handling)
        check(oh2.state_of("h") == "revoked",
            "revoked handling exact")

    # Kind scope / duration bounds.
    var o5 = Owner.new()
    check(not make(o5, "k1", "embark_world_entries",
        "full", 99)["ok"], "full 99 refused")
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
        "limited", 40, 0)["ok"],
        "zero duration refused")

    # Main-menu refusal refused; no-consent explicit.
    var o6 = Owner.new()
    make(o6, "t", "main_menu_mode_entries")
    o6.ask("t", PARTY, TRIG)
    check(not o6.refuse("t", PARTY)["ok"],
        "main-menu refusal refused")
    check(o6.state_of("t") == "asked",
        "main-menu refusal rolled back")
    check(o6.grant("t", PARTY, TRIG, 100)["ok"],
        "main-menu grant exact")
    check(o6.define_record("n", "embark_world_entries",
        "", "", "", "none", 0, 0, "", "", "", "",
        "none")["ok"], "no-consent define")
    check(o6.state_of("n") == "no_consent",
        "no-consent explicit, not unasked")
    check(not o6.display("n", "unasked")["ok"],
        "no-consent collapsed refused")

    # Roundtrip + forged saves.
    var o7src = Owner.new()
    make(o7src, "b", "embark_world_entries")
    o7src.ask("b", PARTY, TRIG)
    o7src.grant("b", PARTY, TRIG, 100)
    o7src.revoke("b", PARTY, REV)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "revoked",
        "roundtrip preserves revoked")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "no_consent"
    forged["records"]["b"]["kind"] = "none"
    forged["records"]["b"]["scope"] = 0
    forged["records"]["b"]["granted_scope"] = 0
    forged["records"]["b"]["history"] = [
        "unasked", "asked", "consented",
        "revoked", "no_consent"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged revoked-as-no-consent refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "consented"
    forged["records"]["b"]["history"] = ["consented"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged consented-never-asked refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["granted_scope"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented scope refused")
    var o8 = Owner.new()
    make(o8, "r", "embark_world_entries")
    o8.ask("r", PARTY, TRIG)
    o8.refuse("r", PARTY)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "conditional"
    forged["records"]["r"]["granted_scope"] = 50
    forged["records"]["r"]["history"] = [
        "unasked", "asked", "refused",
        "conditional"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged refused-as-conditional refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "pause_step_controls"
    forged["records"]["b"]["state"] = "consented"
    forged["records"]["b"]["history"] = [
        "unasked", "asked", "consented"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged pause/step consent refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_55_gate fails=0")
    else:
        print("FAIL verify_prompt_1_55_gate fails=", fails)
    quit(1 if fails > 0 else 0)
