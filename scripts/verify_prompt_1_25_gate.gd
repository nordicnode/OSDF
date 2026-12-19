extends SceneTree

## Prompt 1.25 gate: core custody forms.
## PARTIAL naming VERIFY-61-01-F15-1-25-custody,
## template 70.56.

const Owner := preload("res://scripts/core_custody_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", msg)


func _create(reg, rid: String, surface: String,
        holder: String = "session-a",
        kind: String = "owned",
        acquisition: String = "assignment"):
    return reg.create_record(rid, surface,
        "subject-" + rid, holder, kind, acquisition,
        "earlier recorded claim wins",
        "custody record", ["observer"],
        ["save", "load", "transfer"])


func _init() -> void:
    var rows := Owner.census()
    check(rows.size() == 420,
        "census 6x7x10=420 got %d" % rows.size())
    var impossible := 0
    var seen := {}
    for r in rows:
        var key := "%s/%s/%s" % [r["surface"],
            r["transition"], r["variant"]]
        check(not seen.has(key), "duplicate row " + key)
        seen[key] = true
        if r["impossible"]:
            impossible += 1
        for f in ["impossible_proof", "held_subject",
                "holder_custodian", "custody_kind",
                "acquisition_mode", "transfer_handover",
                "loss_seizure_theft", "contested_claim",
                "reclaim_return", "custody_recording",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            check(String(r[f]) != "",
                "blank %s %s" % [key, f])
        if r["variant"] == "no_custody":
            check(String(r["holder_custodian"]).begins_with("no holder"),
                "no-custody holder absent " + key)
            check(String(r["custody_recording"]).begins_with("no custody record"),
                "no-custody record absent " + key)
    check(impossible == 20,
        "impossible 20 got %d" % impossible)

    var reg = Owner.new()

    # Undisturbed owned on every surface.
    for surface in Owner.SURFACES:
        var rid: String = "ok-" + String(surface)
        check(_create(reg, rid, String(surface))["ok"],
            "created " + String(surface))
        check(String(reg.state_of(rid)["state"]) == "owned",
            "owned " + String(surface))
        check(String(reg.state_of(rid)["holder"])
            == "session-a", "holder " + String(surface))

    # Definition refusals.
    check(not _create(reg, "bad1", "loaded_world",
        "unknown")["ok"], "unknown holder refused")
    check(not _create(reg, "bad2", "loaded_world",
        "session-a", "unheld")["ok"],
        "unheld carrying holder refused")
    check(not _create(reg, "bad3", "loaded_world",
        "", "no_custody", "assignment")["ok"],
        "no-custody carrying acquisition refused")
    check(not _create(reg, "bad4", "loaded_world",
        "session-a", "contested")["ok"],
        "contested without contest refused")
    check(not _create(reg, "bad5", "nowhere")["ok"],
        "unrowed surface refused")
    check(_create(reg, "free1", "saved_state", "",
        "no_custody", "none")["ok"], "no-custody created")
    check(String(reg.state_of("free1")["state"])
        == "no_custody", "no-custody distinct")

    # Transfer: only holder releases, named receiver,
    # subject identity unchanged, no duplication.
    check(not reg.transfer("ok-loaded_world",
        "session-b", "session-c", "handover",
        "possessed")["ok"],
        "non-holder transfer refused")
    var moved = reg.transfer("ok-loaded_world",
        "session-a", "session-b", "mode switch",
        "possessed")
    check(moved["ok"] and String(moved["holder"])
        == "session-b", "transfer to receiver")
    check(String(reg.state_of("ok-loaded_world")["state"])
        == "possessed", "possessed never owned")
    check(not reg.transfer("ok-loaded_world",
        "session-a", "session-c", "again",
        "owned")["ok"], "former holder cannot re-transfer")

    # Hazard 1: two sessions claiming one world is
    # contested with one interim holder, never two.
    var contested = reg.contest("ok-running_session",
        "session-b", "second session loaded same world")
    check(contested["ok"]
        and String(contested["holder"]) == "session-a",
        "contest keeps one interim holder (hazard 1)")
    check(not reg.transfer("ok-running_session",
        "session-a", "session-c", "escape",
        "owned")["ok"], "contested cannot transfer away")
    check(not reg.resolve_contest("ok-running_session",
        "session-c", "ordering rule")["ok"],
        "unfavoured claimant resolution refused")
    var resolved = reg.resolve_contest(
        "ok-running_session", "session-b",
        "earlier recorded claim")
    check(resolved["ok"]
        and String(resolved["state"]) == "claimed"
        and String(resolved["loser"]) == "session-a",
        "contest winner claimed, loser recorded")
    check(String(reg.state_of("ok-running_session")["state"])
        != "owned", "claimed never settled as owned")

    # Contest holder wins: prior kind restored.
    check(reg.contest("ok-mode_state", "session-b",
        "rival mode")["ok"], "second contest")
    var held = reg.resolve_contest("ok-mode_state",
        "session-a", "earlier recorded claim")
    check(held["ok"] and String(held["state"]) == "owned"
        and String(held["loser"]) == "session-b",
        "holder wins, owned restored")

    # Loss: explicit unheld, reclaim by former holder,
    # substitute refused, stranger refused.
    check(not reg.lose("ok-paused_simulation",
        "session-a", "loss", "")["ok"],
        "loss with no consequence refused")
    check(reg.lose("ok-paused_simulation", "session-a",
        "loss", "session ended, state unheld")["ok"],
        "involuntary loss")
    check(String(reg.state_of("ok-paused_simulation")["state"])
        == "unheld", "held by none explicit unheld")
    check(not reg.reclaim("ok-paused_simulation",
        "session-z", "mine")["ok"],
        "reclaim with no rowed claim refused")
    check(not reg.reclaim("ok-paused_simulation",
        "session-a", "mine", "substitute-world")["ok"],
        "substitute reclaim refused")
    var back = reg.reclaim("ok-paused_simulation",
        "session-a", "surviving claim")
    check(back["ok"] and String(back["subject"])
        == "subject-ok-paused_simulation",
        "former holder reclaims same subject")

    # Seizure and theft distinct; reclaim after seizure.
    check(reg.lose("ok-saved_state", "seizer",
        "seizure", "state seized, claim survives")["ok"],
        "seizure")
    check(String(reg.state_of("ok-saved_state")["state"])
        == "seized", "seized never voluntary")
    check(reg.reclaim("ok-saved_state", "session-a",
        "seizure reversed")["ok"],
        "reclaim after seizure")
    check(reg.lose("ok-exiting_session", "thief",
        "theft", "state taken")["ok"], "theft")
    check(String(reg.state_of("ok-exiting_session")["state"])
        == "possessed", "theft lands possessed, not seized")

    # Abandonment extinguishes reclaim; finder acquires.
    check(_create(reg, "ab1", "loaded_world")["ok"],
        "abandon candidate")
    check(reg.lose("ab1", "session-a", "abandonment",
        "session exited, state abandoned")["ok"],
        "abandonment")
    check(String(reg.state_of("ab1")["state"])
        == "abandoned", "abandoned distinct from unheld")
    check(not reg.reclaim("ab1", "session-a",
        "changed my mind")["ok"],
        "exited abandoner reclaim refused (hazard)")
    check(reg.acquire_unheld("ab1", "session-d",
        "finding")["ok"], "finder acquires abandoned")
    check(String(reg.state_of("ab1")["state"])
        == "possessed", "found is possessed, not owned")

    # Holder removal: unheld with surviving claim.
    check(_create(reg, "rm1", "running_session")["ok"],
        "removal candidate")
    check(reg.lose("rm1", "system", "holder_removal",
        "holder died, no successor")["ok"],
        "holder removal")
    check(String(reg.state_of("rm1")["state"]) == "unheld",
        "removal lands unheld")

    # Crossing persistence versus invalidation.
    check(_create(reg, "x1", "mode_state")["ok"],
        "crossing candidate")
    var kept = reg.crossing("x1", "save")
    check(kept["ok"] and bool(kept["preserved"])
        and String(kept["state"]) == "owned",
        "rowed crossing preserves custody")
    var dropped = reg.crossing("x1", "transform")
    check(dropped["ok"] and not bool(dropped["preserved"])
        and String(dropped["state"]) == "unknown_unmapped",
        "unrowed crossing invalidates, never safe")

    # Save/load roundtrip and forged-save refusal.
    var saved: Dictionary = reg.serialize()
    var reg2 = Owner.new()
    check(reg2.deserialize(saved)["ok"], "roundtrip loads")
    check(String(reg2.state_of("ok-loaded_world")["holder"])
        == "session-b", "roundtrip holder kept")
    check(String(reg2.state_of("ab1")["state"])
        == "possessed", "roundtrip kind kept")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["ok-loaded_world"]["holder"] = \
        ["session-b", "session-c"]
    check(not Owner.new().deserialize(forged)["ok"],
        "two holders forged refused")
    forged = saved.duplicate(true)
    forged["records"]["ab1"]["kind"] = "abandoned"
    forged["records"]["ab1"]["holder"] = "session-d"
    check(not Owner.new().deserialize(forged)["ok"],
        "abandoned with holder forged refused")
    forged = saved.duplicate(true)
    forged["records"]["ok-mode_state"]["kind"] = "contested"
    forged["records"]["ok-mode_state"]["claimant"] = ""
    check(not Owner.new().deserialize(forged)["ok"],
        "contested without claimant forged refused")
    forged = saved.duplicate(true)
    forged["records"]["rm1"].erase("history")
    check(not Owner.new().deserialize(forged)["ok"],
        "truncated record forged refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_25_gate census=420 impossible=20")
    else:
        print("FAIL verify_prompt_1_25_gate fails=%d" % fails)
    quit(1 if fails > 0 else 0)
