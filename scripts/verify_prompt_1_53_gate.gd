extends SceneTree

## Prompt 1.53 gate: core reward forms.
## Self-test only, PARTIAL naming
## VERIFY-89-01-F15-1-53-reward and 70.84.

const Owner := preload(
    "res://scripts/core_reward_record.gd")
const AUTH := "rowed authority"
const TRIG := "rowed reward trigger interim basis in words"
const TIMING := "rowed reward timing interim basis in words"
const FORFEIT := "rowed forfeiture rule interim basis in words"
const SURFACES := ["title_main_menu_entries",
    "embark_worldgen_choices", "fortress_mode_entry",
    "adventure_legends_mode_entries",
    "core_settings_confirmation_prompts"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "fixed", amount: int = 100,
        handling: String = "held") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", AUTH, TRIG, kind, amount,
        TIMING, FORFEIT, "rowed display rule",
        "rowed recording", handling)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 135, "census 135")
    var impossible := 0
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_reason"]) != "",
                "impossible reason printed")
        for field in ["rewarded_subject",
                "rewarding_authority", "reward_trigger",
                "reward_kind", "amount_or_value",
                "reward_timing", "forfeiture_rule",
                "reward_display_rule", "reward_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 18, "18 impossible")
    print("census rows=135 impossible=18")

    # Unrewarded control + full flow every surface.
    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unrewarded",
            "unrewarded control " + surface)
        check(o.nominate("a", AUTH, TRIG)["ok"],
            "nominate " + surface)
        check(o.state_of("a") == "nominated",
            "nominated distinct " + surface)
        var g: Dictionary = o.grant("a", AUTH, TRIG, 100)
        if surface == "core_settings_confirmation_prompts":
            check(not g["ok"],
                "core-settings reward refused")
        else:
            check(g["ok"], "grant " + surface)
            check(o.state_of("a") == "rewarded",
                "rewarded apart from nominated/paid")
            check(o.pay("a", 100)["ok"], "pay full")
            check(o.state_of("a") == "paid",
                "paid apart from rewarded")
            check(o.remainder_of("a") == 0,
                "remainder zero")

    # Unrowed authority/trigger/amount refusals.
    var o2 = Owner.new()
    make(o2, "b", "fortress_mode_entry")
    check(not o2.nominate("b", "invented", TRIG)["ok"],
        "unrowed authority nomination refused")
    check(not o2.nominate("b", AUTH, "invented")["ok"],
        "unrowed trigger nomination refused")
    o2.nominate("b", AUTH, TRIG)
    check(not o2.grant("b", "invented", TRIG, 100)["ok"],
        "unrowed authority grant refused")
    check(not o2.grant("b", AUTH, "invented", 100)["ok"],
        "beyond unrowed trigger refused")
    check(not o2.grant("b", AUTH, TRIG, 101)["ok"],
        "amount invented contrary refused")
    check(not o2.grant("b", AUTH, TRIG, 0)["ok"],
        "zero amount refused")
    check(o2.grant("b", AUTH, TRIG, 60)["ok"],
        "partial grant exact")
    check(o2.remainder_of("b") == 60,
        "granted remainder stated")

    # Deferred / partial pay / forfeiture.
    check(o2.defer("b", TIMING)["ok"], "defer")
    check(o2.state_of("b") == "deferred",
        "deferred apart from paid/forfeited")
    check(o2.pay("b", 25)["ok"], "partial pay")
    check(o2.state_of("b") == "deferred",
        "partial pay stays deferred")
    check(o2.remainder_of("b") == 35,
        "partial remainder stated")
    check(not o2.pay("b", 36)["ok"],
        "pay beyond granted refused")
    check(not o2.forfeit("b", "invented")["ok"],
        "unrowed forfeiture refused")
    check(o2.forfeit("b", FORFEIT)["ok"], "forfeit")
    check(o2.state_of("b") == "forfeited",
        "forfeited apart from deferred")

    # Hazard 1: live display over forfeited; shared.
    check(not o2.display("b", "rewarded")["ok"],
        "live reward over forfeited refused")
    check(not o2.display("b", "deferred")["ok"],
        "forfeited as merely deferred refused")
    check(not o2.display("b", "paid")["ok"],
        "paid over forfeited refused")
    check(o2.display("b", "forfeited")["ok"],
        "forfeited display exact")
    make(o2, "c", "fortress_mode_entry")
    o2.nominate("c", AUTH, TRIG)
    o2.grant("c", AUTH, TRIG, 100)
    check(not o2.display("c", "rewarded", "b")["ok"],
        "silently shared payment refused")
    var o3 = Owner.new()
    make(o3, "m1", "fortress_mode_entry", "shared", 50,
        "merged")
    make(o3, "m2", "fortress_mode_entry", "shared", 50,
        "merged")
    o3.nominate("m1", AUTH, TRIG)
    o3.grant("m1", AUTH, TRIG, 50)
    check(o3.display("m1", "rewarded", "m2")["ok"],
        "merged shared acceptance exact")

    # Declined, re-examination, hazard 2 display.
    var o4 = Owner.new()
    make(o4, "d", "embark_worldgen_choices")
    o4.nominate("d", AUTH, TRIG)
    check(o4.decline("d", AUTH)["ok"], "decline")
    check(o4.state_of("d") == "declined",
        "declined apart from no-reward")
    check(not o4.display("d", "no_reward")["ok"],
        "declined as no-reward refused")
    check(not o4.display("d", "unrewarded")["ok"],
        "declined as unrewarded refused")
    check(o4.nominate("d", AUTH, TRIG)["ok"],
        "declined re-examined")

    # Revoked + all seven handlings.
    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "released", "left_unrewarded"]:
        var oh = Owner.new()
        make(oh, "h", "adventure_legends_mode_entries",
            "scaled", 40, handling)
        oh.nominate("h", AUTH, TRIG)
        oh.grant("h", AUTH, TRIG, 40)
        check(oh.revoke("h", AUTH)["ok"],
            "revoke handling " + handling)
        check(oh.state_of("h") == "revoked",
            "revoked apart from forfeited/declined")

    # Kind amount bounds.
    var o5 = Owner.new()
    check(not make(o5, "k1", "fortress_mode_entry",
        "fixed", 99)["ok"], "fixed 99 refused")
    check(not make(o5, "k2", "fortress_mode_entry",
        "scaled", 100)["ok"], "scaled 100 refused")
    check(make(o5, "k3", "fortress_mode_entry",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "fortress_mode_entry",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "fortress_mode_entry")["ok"],
        "duplicate refused")

    # Title forfeiture refused; no-reward explicit.
    var o6 = Owner.new()
    make(o6, "t", "title_main_menu_entries")
    o6.nominate("t", AUTH, TRIG)
    o6.grant("t", AUTH, TRIG, 100)
    check(not o6.forfeit("t", FORFEIT)["ok"],
        "title forfeiture refused")
    check(o6.define_record("n", "fortress_mode_entry",
        "", "", "", "none", 0, "", "", "", "",
        "none")["ok"], "no-reward define")
    check(o6.state_of("n") == "no_reward",
        "no-reward explicit, not unrewarded")
    check(not o6.display("n", "unrewarded")["ok"],
        "no-reward collapsed refused")

    # Roundtrip + forged saves.
    var saved: Dictionary = o2.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "forfeited",
        "roundtrip preserves forfeited")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "deferred"
    forged["records"]["b"]["history"] = ["deferred"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged forfeited-as-deferred refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "paid"
    forged["records"]["b"]["history"] = ["paid"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged deferred-as-paid refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["granted"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented amount refused")
    var o8 = Owner.new()
    make(o8, "d", "fortress_mode_entry")
    o8.nominate("d", AUTH, TRIG)
    o8.decline("d", AUTH)
    forged = o8.serialize()
    forged["records"]["d"]["state"] = "no_reward"
    forged["records"]["d"]["kind"] = "none"
    forged["records"]["d"]["amount"] = 0
    forged["records"]["d"]["history"] = [
        "unrewarded", "nominated", "declined",
        "no_reward"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged declined-as-no-reward refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_53_gate fails=0")
    else:
        print("FAIL verify_prompt_1_53_gate fails=", fails)
    quit(1 if fails > 0 else 0)
