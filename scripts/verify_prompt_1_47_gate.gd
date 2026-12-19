extends SceneTree

## Prompt 1.47 gate: core delegation forms.
## Self-test only, PARTIAL naming
## VERIFY-83-01-F15-1-47-delegation and 70.78.

const Owner := preload(
    "res://scripts/core_delegation_record.gd")
const DELEGATE := "rowed delegate interim named in words"
const SCOPE := "rowed scope of delegated power interim basis in words"
const ACCOUNTABILITY := "rowed accountability rule interim basis in words"
const REVOCATION := "rowed revocation trigger interim basis in words"
const EXPIRY := "rowed expiry trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "core_state_lists": "core_state_entry",
    "mode_transitions": "mode_action",
    "entity_item_totals": "entity_entry",
    "calendar_season_totals": "calendar_entry",
    "pause_speed_states": "standing_core_list",
    "save_totals": "standing_core_list",
}
const DELEGATORS := {
    "core_state_lists": "core_definition",
    "mode_transitions": "mode_state",
    "entity_item_totals": "core_definition",
    "calendar_season_totals": "calendar_state",
    "pause_speed_states": "core_definition",
    "save_totals": "save_category",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "none",
        kind := "full",
        scope_percent := 100,
        direct_rowed := true,
        entries: Array = []) -> Dictionary:
    var revocation := REVOCATION
    if surface == "calendar_season_totals":
        revocation = "none"
    var expiry := "none"
    if kind == "temporary":
        expiry = EXPIRY
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "core_state_entry")),
        String(DELEGATORS.get(surface,
            "core_definition")),
        DELEGATE, kind, SCOPE, scope_percent,
        handling, revocation, expiry,
        ACCOUNTABILITY, DISPLAY,
        "recorded in delegation log, survives save/load",
        direct_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func grant_ok(owner, rid: String,
        delegator: String,
        scope_percent := 100) -> Dictionary:
    return owner.grant_delegation(rid, delegator,
        DELEGATE, SCOPE, scope_percent,
        ACCOUNTABILITY)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 162, "census 162 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["delegated_subject",
                "delegator", "delegate_or_proxy",
                "delegation_kind",
                "scope_of_delegated_power",
                "revocation_trigger",
                "accountability_rule",
                "delegation_display_rule",
                "delegation_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.78",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Direct control and full delegation on every
    # surface (pause/speed delegated refused by
    # interim ruling).
    for surface in Owner.SURFACES:
        var o = Owner.new()
        var dlg := String(DELEGATORS[surface])
        check(make(o, "r", surface)["ok"],
            "create " + surface)
        check(o.present("r") == "direct",
            "direct-first " + surface)
        check(not o.proxy_act("r", DELEGATE,
            ACCOUNTABILITY)["ok"],
            "proxy act while direct refused "
            + surface)
        var wrong := "save_category" \
            if dlg != "save_category" \
            else "core_definition"
        check(not grant_ok(o, "r", wrong)["ok"],
            "unrowed delegator refused " + surface)
        check(not o.grant_delegation("r", dlg,
            "unrowed delegate", SCOPE, 100,
            ACCOUNTABILITY)["ok"],
            "unrowed delegate refused " + surface)
        check(not o.grant_delegation("r", dlg,
            DELEGATE, "unrowed scope", 100,
            ACCOUNTABILITY)["ok"],
            "unrowed scope refused " + surface)
        check(not o.grant_delegation("r", dlg,
            DELEGATE, SCOPE, 101,
            ACCOUNTABILITY)["ok"],
            "beyond scope refused " + surface)
        check(not o.grant_delegation("r", dlg,
            DELEGATE, SCOPE, 100,
            "invented accountability")["ok"],
            "invented accountability refused "
            + surface)
        if surface == "pause_speed_states":
            check(not grant_ok(o, "r", dlg)["ok"] \
                and o.present("r") == "direct",
                "delegated pause/speed refused")
        else:
            var g1: Dictionary = grant_ok(o, "r", dlg)
            check(g1["ok"] \
                and o.present("r") == "delegated" \
                and o.scope_of("r") == 100,
                "delegated full scope " + surface)
            check(not grant_ok(o, "r", dlg)["ok"],
                "re-grant while delegated refused "
                + surface)
            var p1: Dictionary = o.proxy_act("r",
                DELEGATE, ACCOUNTABILITY)
            check(p1["ok"] \
                and o.present("r") == "delegated",
                "delegate act under delegation "
                + surface)
            check(not o.proxy_act("r", DELEGATE,
                "invented accountability")["ok"],
                "proxy act invented accountability "
                + surface)

    # Refused delegation, then granted.
    var o2 = Owner.new()
    make(o2, "f", "entity_item_totals")
    check(not o2.refuse_delegation("f",
        "save_category")["ok"],
        "refused by unrowed delegator refused")
    var f1: Dictionary = o2.refuse_delegation(
        "f", "core_definition")
    check(f1["ok"] and o2.present("f") == "refused",
        "refused apart from direct")
    check(not o2.proxy_act("f", DELEGATE,
        ACCOUNTABILITY)["ok"],
        "refused case cannot act by proxy")
    check(grant_ok(o2, "f", "core_definition")["ok"] \
        and o2.present("f") == "delegated",
        "refused then granted delegated")

    # Limited, proxy and temporary kinds exact;
    # proxied never direct; temporary expires.
    var o3 = Owner.new()
    make(o3, "l", "mode_transitions", "none",
        "limited", 40)
    check(not grant_ok(o3, "l", "mode_state",
        41)["ok"], "limited beyond scope refused")
    check(grant_ok(o3, "l", "mode_state", 40)["ok"] \
        and o3.present("l") == "delegated",
        "limited delegated at rowed scope")
    var o4 = Owner.new()
    make(o4, "p", "mode_transitions", "none",
        "proxy", 60)
    check(grant_ok(o4, "p", "mode_state", 60)["ok"] \
        and o4.present("p") == "proxied" \
        and o4.present("p") != "direct",
        "proxied apart from direct")
    check(o4.proxy_act("p", DELEGATE,
        ACCOUNTABILITY)["ok"] \
        and o4.present("p") == "proxied",
        "proxy act stays proxied")
    check(not o4.expire_delegation("p",
        EXPIRY)["ok"],
        "expiry on proxy kind refused")
    var o5 = Owner.new()
    make(o5, "t", "save_totals", "none",
        "temporary", 80)
    grant_ok(o5, "t", "save_category", 80)
    check(o5.present("t") == "delegated",
        "temporary delegated")
    check(not o5.expire_delegation("t",
        "unrowed trigger")["ok"],
        "unrowed expiry trigger refused")
    var e1: Dictionary = o5.expire_delegation(
        "t", EXPIRY)
    check(e1["ok"] and o5.present("t") == "expired" \
        and o5.present("t") != "revoked",
        "expired apart from revoked")
    check(not o5.proxy_act("t", DELEGATE,
        ACCOUNTABILITY)["ok"],
        "expired delegation never acts")

    # Shared delegation under every handling,
    # never presented proxied or direct.
    for handling in ["held", "shared",
            "prioritised", "merged", "released",
            "left_direct"]:
        var oh = Owner.new()
        check(make(oh, "s", "entity_item_totals",
            handling, "shared", 50)["ok"],
            "shared create " + handling)
        var gs: Dictionary = grant_ok(oh, "s",
            "core_definition", 50)
        check(gs["ok"] \
            and oh.present("s") == "shared" \
            and String(gs["outcome"]) == handling,
            "shared handling " + handling)

    # Revocation through revoking to revoked,
    # never direct, with and without a rowed
    # direct state; calendar revocation refused.
    var o6 = Owner.new()
    make(o6, "v", "entity_item_totals")
    check(not o6.begin_revocation("v",
        REVOCATION)["ok"],
        "revocation from direct refused")
    grant_ok(o6, "v", "core_definition")
    check(not o6.begin_revocation("v",
        "unrowed trigger")["ok"],
        "unrowed revocation trigger refused")
    check(not o6.complete_revocation("v")["ok"],
        "complete revocation before revoking refused")
    var v1: Dictionary = o6.begin_revocation(
        "v", REVOCATION)
    check(v1["ok"] and o6.present("v") == "revoking",
        "revoking apart from delegated")
    var v2: Dictionary = o6.complete_revocation("v")
    check(v2["ok"] and o6.present("v") == "revoked" \
        and o6.present("v") != "direct",
        "revoked never direct")
    check(not o6.proxy_act("v", DELEGATE,
        ACCOUNTABILITY)["ok"],
        "revoked delegation never acts")
    var o7 = Owner.new()
    make(o7, "v2", "mode_transitions", "merged",
        "shared", 50, false)
    grant_ok(o7, "v2", "mode_state", 50)
    check(o7.present("v2") == "shared",
        "no-direct-rowed shared")
    o7.begin_revocation("v2", REVOCATION)
    var v3: Dictionary = o7.complete_revocation("v2")
    check(v3["ok"] and o7.present("v2") == "revoked" \
        and not bool(v3["direct_rowed"]),
        "revoked without rowed direct, never direct")
    var o8 = Owner.new()
    make(o8, "cal", "calendar_season_totals")
    grant_ok(o8, "cal", "calendar_state")
    check(o8.present("cal") == "delegated",
        "calendar delegated")
    check(not o8.begin_revocation("cal",
        REVOCATION)["ok"] \
        and o8.present("cal") == "delegated",
        "revocation calendar/season refused")

    # Hazard 1: delegate displayed over revoked,
    # proxied displayed over revoked, and silently
    # shared delegate; merged exact.
    var bad_entries := [{
        "subject": "entity entry",
        "delegation_id": "del-1",
        "delegation_state": "revoked",
        "display_state": "delegated",
        "case": "case-a"}]
    var o9 = Owner.new()
    check(not make(o9, "h1", "entity_item_totals",
        "held", "shared", 50, true,
        bad_entries)["ok"],
        "delegate displayed over revoked refused")
    var bad2 := [{
        "subject": "entity entry",
        "delegation_id": "del-1b",
        "delegation_state": "revoked",
        "display_state": "proxied",
        "case": "case-a"}]
    var o9b = Owner.new()
    check(not make(o9b, "h1b",
        "entity_item_totals", "held",
        "shared", 50, true, bad2)["ok"],
        "proxied displayed over revoked refused")
    var shared := [
        {"subject": "a", "delegation_id": "del-2",
            "delegation_state": "delegated",
            "display_state": "delegated",
            "case": "case-a"},
        {"subject": "b", "delegation_id": "del-2",
            "delegation_state": "delegated",
            "display_state": "delegated",
            "case": "case-b"}]
    var o10 = Owner.new()
    check(not make(o10, "h2", "entity_item_totals",
        "held", "shared", 50, true, shared)["ok"],
        "silently shared delegate refused")
    var o11 = Owner.new()
    check(make(o11, "h3", "entity_item_totals",
        "merged", "shared", 50, true, shared)["ok"],
        "merged shared handling acceptance exact")

    # Hazard 2: revoked displayed as direct
    # refused at definition.
    var bad3 := [{
        "subject": "mode action",
        "delegation_id": "del-3",
        "delegation_state": "revoked",
        "display_state": "direct",
        "case": "case-a"}]
    var o12 = Owner.new()
    check(not make(o12, "h4", "mode_transitions",
        "held", "shared", 50, false, bad3)["ok"],
        "revoked displayed direct refused")

    # No-delegation explicit, never direct.
    var o13 = Owner.new()
    var nd: Dictionary = o13.create_record("nd",
        "core_state_lists", "none", "none",
        "none", "none", "none", "none", 0,
        "none", "none", "none", "none", "none",
        "only the no-delegation row", false,
        ["player"], ["save"], [])
    check(nd["ok"] \
        and o13.present("nd") == "no_delegation",
        "no-delegation explicit")
    check(not grant_ok(o13, "nd",
        "core_definition")["ok"],
        "no-delegation cannot delegate")
    check(not o13.refuse_delegation("nd",
        "core_definition")["ok"],
        "no-delegation cannot refuse")

    # Definition refusals.
    var o14 = Owner.new()
    check(not make(o14, "x", "unrowed_surface")["ok"],
        "unrowed surface refused")
    make(o14, "dup", "entity_item_totals")
    check(not make(o14, "dup",
        "entity_item_totals")["ok"],
        "duplicate refused")
    check(not o14.create_record("bad",
        "entity_item_totals", "case",
        "entity_entry", "core_definition",
        DELEGATE, "full",
        "invented scope basis", 100, "none",
        REVOCATION, "none", ACCOUNTABILITY,
        DISPLAY, "log", true, ["player"],
        ["save"], [])["ok"],
        "unrowed scope at definition refused")
    check(not o14.create_record("bad2",
        "entity_item_totals", "case",
        "entity_entry", "core_definition",
        DELEGATE, "full", SCOPE, 100, "none",
        REVOCATION, "none",
        "invented accountability basis",
        DISPLAY, "log", true, ["player"],
        ["save"], [])["ok"],
        "invented accountability at definition refused")
    check(not make(o14, "bad3",
        "entity_item_totals", "none",
        "full", 50)["ok"],
        "full without full scope refused")
    check(not make(o14, "bad4",
        "entity_item_totals", "none",
        "shared", 50)["ok"],
        "shared without handling refused")
    check(not make(o14, "bad5",
        "entity_item_totals", "held",
        "limited", 100)["ok"],
        "limited at full scope refused")
    check(not o14.create_record("bad6",
        "calendar_season_totals", "case",
        "calendar_entry", "calendar_state",
        DELEGATE, "full", SCOPE, 100, "none",
        REVOCATION, "none", ACCOUNTABILITY,
        DISPLAY, "log", true, ["player"],
        ["save"], [])["ok"],
        "calendar revocation trigger refused")
    check(not o14.create_record("bad7",
        "entity_item_totals", "case",
        "entity_entry", "core_definition",
        DELEGATE, "full", SCOPE, 100, "none",
        REVOCATION, EXPIRY, ACCOUNTABILITY,
        DISPLAY, "log", true, ["player"],
        ["save"], [])["ok"],
        "expiry on non-temporary refused")

    # Roundtrip preserves revoked/shared/expired/
    # no-delegation; forged saves refused.
    var saved: Dictionary = o6.save_records()
    var o15 = Owner.new()
    check(o15.load_records(saved)["ok"] \
        and o15.present("v") == "revoked",
        "roundtrip preserves revoked")
    var forged: Dictionary = saved.duplicate(true)
    forged["v"]["variant"] = "direct"
    check(not Owner.new().load_records(forged)["ok"],
        "forged revoked-as-direct refused")
    var saved_p: Dictionary = o4.save_records()
    var forged2: Dictionary = saved_p.duplicate(true)
    forged2["p"]["variant"] = "direct"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged proxied-as-direct refused")
    var forged3: Dictionary = saved.duplicate(true)
    forged3["v"]["accountability_rule"] = \
        "invented accountability rule"
    check(not Owner.new().load_records(forged3)["ok"],
        "forged invented accountability refused")
    var forged4: Dictionary = saved.duplicate(true)
    forged4["v"]["scope_rule"] = "invented scope rule"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged unrowed scope refused")
    var saved_cal: Dictionary = o8.save_records()
    var forged5: Dictionary = saved_cal.duplicate(true)
    forged5["cal"]["state"] = "revoked"
    forged5["cal"]["variant"] = "revoked"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged calendar revocation refused")
    var saved_exp: Dictionary = o5.save_records()
    var o16 = Owner.new()
    check(o16.load_records(saved_exp)["ok"] \
        and o16.present("t") == "expired",
        "roundtrip preserves expired")
    var saved_nd: Dictionary = o13.save_records()
    var o17 = Owner.new()
    check(o17.load_records(saved_nd)["ok"] \
        and o17.present("nd") == "no_delegation",
        "roundtrip preserves no-delegation")
    var forged6: Dictionary = saved_nd.duplicate(true)
    forged6["nd"]["variant"] = "direct"
    check(not Owner.new().load_records(forged6)["ok"],
        "forged no-delegation-as-direct refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_47_gate fails=0")
    else:
        print("FAIL verify_prompt_1_47_gate fails=", fails)
    quit(1 if fails > 0 else 0)
