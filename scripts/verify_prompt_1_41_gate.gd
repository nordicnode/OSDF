extends SceneTree

## Prompt 1.41 gate: core signalling forms.
## Self-test only, PARTIAL naming
## VERIFY-77-01-F15-1-41-signalling and 70.72.

const Owner := preload(
    "res://scripts/core_signalling_record.gd")
const ENCODING := "rowed encoding interim basis in words"
const RECEPTION := "rowed reception rule interim basis in words"
const DISTORTION := "rowed distortion loss handling interim basis in words"
const ACK := "rowed acknowledgement rule interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "title_main_menu": "mode_transition",
    "embark_worldgen_flow": "worldgen_milestone",
    "fortress_adventure_entry": "mode_transition",
    "seasonal_caravan_announcements":
        "seasonal_announcement",
    "pause_speed_controls": "pause_state",
}
const SENDERS := {
    "title_main_menu": "mode_controller",
    "embark_worldgen_flow": "core_game_loop",
    "fortress_adventure_entry": "mode_controller",
    "seasonal_caravan_announcements":
        "seasonal_announcer",
    "pause_speed_controls": "core_game_loop",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "", season := "",
        entries: Array = []) -> Dictionary:
    var use_handling := handling
    if use_handling == "":
        use_handling = "returned"
        if surface == "title_main_menu":
            use_handling = "left_unacknowledged"
    var ack_rule := ACK
    if use_handling == "left_unacknowledged":
        ack_rule = "none"
    return owner.create_record(rid, surface,
        "core signal",
        String(SUBJECT_KINDS.get(surface,
            "mode_transition")),
        String(SENDERS.get(surface, "core_game_loop")),
        "rowed-channel", ENCODING, "rowed-receiver",
        RECEPTION, DISTORTION, ack_rule, use_handling,
        DISPLAY,
        "recorded in signal log, survives save/load",
        season, ["player"],
        ["save", "load", "transfer"], entries)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 180, "census 180 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["signalled_subject", "sender",
                "channel_medium", "signal_encoding",
                "intended_receiver", "reception_rule",
                "distortion_loss_handling",
                "acknowledgement_rule",
                "signal_display_rule",
                "signal_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.72",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed received control on every surface.
    for i in Owner.SURFACES.size():
        var surface: String = Owner.SURFACES[i]
        var rid := "ctl%d" % i
        var made: Dictionary = make(owner, rid, surface)
        check(made["ok"], "control created " + surface)
        check(owner.present(rid) == "unsignalled"
            and not owner.is_sent(rid),
            "control unsignalled first " + surface)
        check(owner.send(rid, "rowed-channel",
            "rowed-receiver")["ok"]
            and owner.present(rid) == "sent",
            "control sent " + surface)
        check(owner.receive(rid,
            "rowed-receiver")["ok"]
            and owner.present(rid) == "received",
            "control received " + surface)
    check(not make(owner, "ctl0",
        "embark_worldgen_flow")["ok"],
        "duplicate refused")
    check(not make(owner, "bad-surface",
        "unrowed_surface")["ok"],
        "unrowed surface refused")
    check(not make(owner, "title-ack",
        "title_main_menu", "returned")["ok"],
        "title acknowledgement refused at definition")

    # Hazard 1: acknowledgement displayed for a mode
    # signal whose channel was lost while a second
    # mode silently receives that same signal.
    var hazard: Dictionary = make(owner, "hazard1",
        "fortress_adventure_entry", "returned", "", [
            {"subject": "mode-a",
                "signal_id": "mode-signal",
                "channel_state": "lost",
                "display_state": "acknowledged",
                "receiver": "fortress-mode"},
            {"subject": "mode-b",
                "signal_id": "mode-signal",
                "channel_state": "received",
                "display_state": "received",
                "receiver": "adventure-mode"},
        ])
    check(not hazard["ok"],
        "ack over lost channel plus silent second receiver hazard refused")
    var shared: Dictionary = make(owner, "hazard1b",
        "fortress_adventure_entry", "returned", "", [
            {"subject": "mode-a",
                "signal_id": "mode-signal",
                "channel_state": "received",
                "display_state": "received",
                "receiver": "fortress-mode"},
            {"subject": "mode-b",
                "signal_id": "mode-signal",
                "channel_state": "received",
                "display_state": "received",
                "receiver": "adventure-mode"},
        ])
    check(not shared["ok"],
        "silently shared signal refused")
    var merged: Dictionary = make(owner, "merged-ok",
        "fortress_adventure_entry", "merged", "", [
            {"subject": "mode-a",
                "signal_id": "mode-signal",
                "channel_state": "received",
                "display_state": "received",
                "receiver": "fortress-mode"},
            {"subject": "mode-b",
                "signal_id": "mode-signal",
                "channel_state": "received",
                "display_state": "received",
                "receiver": "adventure-mode"},
        ])
    check(merged["ok"],
        "merged acknowledgement entries rowed accepted")

    # Unrowed channel/receiver refused; sent exact.
    check(make(owner, "send1",
        "embark_worldgen_flow")["ok"],
        "send record created")
    check(not owner.send("send1", "unrowed-channel",
        "rowed-receiver")["ok"],
        "unrowed channel refused")
    check(not owner.send("send1", "rowed-channel",
        "unrowed-receiver")["ok"],
        "unrowed receiver refused at send")
    check(owner.send("send1", "rowed-channel",
        "rowed-receiver")["ok"]
        and owner.present("send1") == "sent",
        "sent exact, distinct from received")
    check(not owner.receive("send1",
        "unrowed-receiver")["ok"],
        "unrowed receiver refused at receive")
    check(not owner.acknowledge("send1", ACK)["ok"],
        "acknowledged before received refused")

    # Misread exact, never acknowledged.
    check(owner.misread("send1")["ok"]
        and owner.present("send1") == "misread",
        "misread exact, distinct from received")
    check(not owner.acknowledge("send1", ACK)["ok"],
        "misread as acknowledged refused")
    check(not owner.receive("send1",
        "rowed-receiver")["ok"],
        "misread cannot then be received")

    # Lost exact, never received or acknowledged;
    # pause/speed loss refused.
    check(make(owner, "lost1",
        "seasonal_caravan_announcements")["ok"],
        "lost record created")
    owner.send("lost1", "rowed-channel",
        "rowed-receiver")
    check(owner.lose("lost1")["ok"]
        and owner.present("lost1") == "lost",
        "lost exact, distinct from delayed")
    check(not owner.receive("lost1",
        "rowed-receiver")["ok"],
        "lost presented received refused")
    check(not owner.acknowledge("lost1", ACK)["ok"],
        "lost acknowledged refused")
    check(make(owner, "pause1",
        "pause_speed_controls")["ok"],
        "pause record created")
    owner.send("pause1", "rowed-channel",
        "rowed-receiver")
    check(not owner.lose("pause1")["ok"],
        "lost pause signal refused")

    # Delayed seasonal: after season turned, never
    # received as current; in-season delayed exact.
    check(make(owner, "delay1",
        "seasonal_caravan_announcements", "returned",
        "spring")["ok"], "delayed record created")
    owner.send("delay1", "rowed-channel",
        "rowed-receiver")
    check(owner.delay("delay1")["ok"]
        and owner.present("delay1") == "delayed",
        "delayed exact, distinct from unsignalled")
    check(not owner.receive("delay1",
        "rowed-receiver", "summer")["ok"],
        "hazard 2 delayed after season turned refused as current")
    check(owner.present("delay1") == "delayed",
        "still delayed, not current")
    check(make(owner, "delay2",
        "seasonal_caravan_announcements", "returned",
        "spring")["ok"], "in-season delayed created")
    owner.send("delay2", "rowed-channel",
        "rowed-receiver")
    owner.delay("delay2")
    check(owner.receive("delay2", "rowed-receiver",
        "spring")["ok"]
        and owner.present("delay2") == "received",
        "delayed in-season received exact")

    # Acknowledgement handlings exact; invented
    # contrary and left-unacknowledged refused;
    # second acknowledgement ambiguous.
    for handling in ["sent", "returned",
            "prioritised", "merged", "released"]:
        var rid: String = "ack-" + handling
        check(make(owner, rid,
            "fortress_adventure_entry",
            handling)["ok"], "ack record " + handling)
        owner.send(rid, "rowed-channel",
            "rowed-receiver")
        owner.receive(rid, "rowed-receiver")
        var hit: Dictionary = owner.acknowledge(
            rid, ACK)
        check(hit["ok"]
            and owner.present(rid) == "acknowledged"
            and hit["outcome"] == handling,
            "acknowledged " + handling)
    check(owner.acknowledge("ack-sent", ACK)["ok"]
        and owner.present("ack-sent") == "ambiguous",
        "second unresolved acknowledgement ambiguous")
    check(not owner.acknowledge("ctl2",
        "unrowed acknowledgement rule")["ok"],
        "acknowledgement invented contrary refused")
    check(make(owner, "noack",
        "fortress_adventure_entry",
        "left_unacknowledged")["ok"],
        "left-unacknowledged created")
    owner.send("noack", "rowed-channel",
        "rowed-receiver")
    owner.receive("noack", "rowed-receiver")
    check(not owner.acknowledge("noack", ACK)["ok"]
        and owner.present("noack") == "received",
        "left unacknowledged stays received, never acknowledged")
    check(not owner.acknowledge("ctl0", ACK)["ok"],
        "title acknowledgement refused")

    # No-signal explicit, never unsignalled.
    var nosignal: Dictionary = owner.create_record(
        "nosignal", "pause_speed_controls", "",
        "none", "none", "none", "none", "none",
        "none", "none", "none", "none", "none",
        "no signal record", "", ["player"],
        ["save", "load"], [])
    check(nosignal["ok"]
        and owner.present("nosignal") == "no_signal",
        "no-signal explicit")
    check(not owner.send("nosignal", "none",
        "none")["ok"], "no-signal cannot send")

    # Save/load roundtrip preserves received, misread,
    # lost, delayed, acknowledged, ambiguous,
    # no-signal; forged saves refused.
    var saved: Dictionary = owner.save_records()
    var owner2 = Owner.new()
    check(owner2.load_records(saved)["ok"],
        "roundtrip load")
    check(owner2.present("ctl2") == "received",
        "received survives reload")
    check(owner2.present("send1") == "misread",
        "misread survives reload")
    check(owner2.present("lost1") == "lost",
        "lost survives reload")
    check(owner2.present("delay1") == "delayed",
        "delayed survives reload, not current")
    check(owner2.present("ack-returned")
        == "acknowledged",
        "acknowledged survives reload")
    check(owner2.present("ack-sent") == "ambiguous",
        "ambiguous survives reload")
    check(owner2.present("nosignal") == "no_signal",
        "no-signal survives reload")

    var forged: Dictionary = saved.duplicate(true)
    forged["delay1"]["received"] = true
    forged["delay1"]["arrived_season"] = "summer"
    forged["delay1"]["variant"] = "received"
    check(not Owner.new().load_records(forged)["ok"],
        "hazard 2 forged delayed received as current after reload refused")
    forged = saved.duplicate(true)
    forged["lost1"]["variant"] = "received"
    check(not Owner.new().load_records(forged)["ok"],
        "forged lost as received refused")
    forged = saved.duplicate(true)
    forged["send1"]["acknowledged"] = true
    check(not Owner.new().load_records(forged)["ok"],
        "forged misread as acknowledged refused")
    forged = saved.duplicate(true)
    forged["nosignal"]["variant"] = "unsignalled"
    check(not Owner.new().load_records(forged)["ok"],
        "forged no-signal as unsignalled refused")
    forged = saved.duplicate(true)
    forged["noack"]["acknowledged"] = true
    check(not Owner.new().load_records(forged)["ok"],
        "forged acknowledgement invented contrary refused")
    forged = saved.duplicate(true)
    forged["lost1"]["acknowledged"] = true
    forged["lost1"]["variant"] = "acknowledged"
    check(not Owner.new().load_records(forged)["ok"],
        "forged ack over lost channel refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.41 signalling gate fails=0")
    else:
        print("FAIL prompt 1.41 signalling gate fails=",
            fails)
    quit(1 if fails > 0 else 0)
