extends RefCounted

## Prompt 1.41 sole owner: core signalling forms.
## Host Prompt 1.40 cited, restated none. Template
## Prompt 70.72 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.72 and VERIFY-77-01-F15-1-41-signalling.
## Registers 140.57/444.54 cited by label only.
## Scope (76) and representation (59) for
## applicability and encoding, information (40) and
## correspondence (62) for knowledge and mapping,
## feedback (65) and synchronisation (68) for the
## acknowledgement loop and timing, failure (47)
## and absence (43) for lost/no-signal handling,
## classification (75) for signal typing, cited by
## label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names CARAVAN_ARRIVAL and seasonal
## announcement tokens in announcements.txt,
## PAUSE_ON_LOAD and AUTOSAVE_PAUSE in d_init.txt,
## and D_PAUSE and DESIGNATE_CHANNEL binds in
## interface.txt, but no signalled subject, sender,
## channel/medium, signal encoding, intended
## receiver, reception rule, distortion/loss
## handling, acknowledgement rule, signal display
## rule or signal recording rule for core surfaces.
## Those tokens and binds are not generalised into
## a classic core signalling rule. No invented
## classic signalling behaviour and no v50/Steam
## behaviour is claimed. Every ruling below is
## interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a main menu
## displaying an acknowledgement for a mode signal
## whose rowed channel was lost while a second mode
## silently receives that same signal is refused
## (acknowledged display over a lost channel, and
## one signal silently shared across differing
## receivers unless merged acknowledgement handling
## is rowed); a delayed seasonal signal arriving
## after its rowed season has turned and being
## received as current after save/load is refused
## at reception and on forged reload. A signal sent
## over an unrowed channel, received by an unrowed
## receiver, or acknowledged invented contrary to
## rows is refused. Unsignalled, sent, received,
## misread, lost, delayed, acknowledged, ambiguous
## and no-signal never collapse.

const VERIFY_ROW := "VERIFY-77-01-F15-1-41-signalling"
const TEMPLATE_OWNER := "70.72"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu",
    "embark_worldgen_flow",
    "fortress_adventure_entry",
    "seasonal_caravan_announcements",
    "pause_speed_controls"]
const TRANSITIONS := ["send", "receive",
    "lose", "acknowledge"]
const VARIANTS := ["unsignalled", "sent",
    "received", "misread", "lost", "delayed",
    "acknowledged", "ambiguous", "no_signal"]
const SUBJECT_KINDS := ["mode_transition",
    "seasonal_announcement", "caravan_message",
    "pause_state", "worldgen_milestone", "none"]
const SENDERS := ["core_game_loop",
    "mode_controller", "seasonal_announcer",
    "caravan_system", "none"]
const ACK_HANDLINGS := ["sent", "returned",
    "prioritised", "merged", "released",
    "left_unacknowledged", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "title_main_menu/acknowledge":
        "no title/main-menu acknowledgement transition interim: title entries send a mode signal and return no acknowledgement, and displaying one there is the named hazard",
    "pause_speed_controls/lose":
        "no lost pause/speed signal interim: pause and speed are immediate local controls with no rowed channel to lose a signal on",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "signalled subject stated (mode transition, seasonal announcement, caravan message, pause state or world-generation milestone as rowed); absence of a signalled subject stated in words, interim"
                var sender := "sender stated (core game loop, mode controller, seasonal announcer or caravan system as rowed), exactly as rowed and never assumed; absence of a sender stated in words, interim"
                var channel := "channel/medium stated exactly as rowed, never a blended or unnamed channel; absence of a channel stated in words, interim"
                var encoding := "signal encoding stated exactly as rowed, never assumed from the subject, interim"
                var receiver := "intended receiver stated exactly; reception by an unrowed receiver is refused, interim"
                var reception := "reception rule stated exactly, at its rowed timing; reception only where rowed, never by display accident, interim"
                var distortion := "distortion/loss handling stated exactly, what is kept and what is discarded, with the point past which a further signal counts as delayed rather than merely unsignalled, interim"
                var ack := "acknowledgement rule stated exactly (sent, returned, prioritised, merged, released or left unacknowledged as rowed); acknowledgement invented contrary to rows is refused, interim"
                var display := "signal display rule stated exactly; an acknowledgement displayed over a lost channel is refused, interim"
                var recording := "signal recording stated: send, receive, lose and acknowledge recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unsignalled":
                    reception = "subject stands unsignalled before any send; unsignalled is distinct from sent, delayed and no-signal, interim"
                elif variant == "sent":
                    channel = "signal sent only over the rowed channel with the rowed encoding to the rowed receiver; sent distinct from received, interim"
                elif variant == "received":
                    reception = "signal received only by the rowed receiver under the rowed reception rule at its rowed timing; received distinct from misread and acknowledged, interim"
                elif variant == "misread":
                    distortion = "signal distorted and misread under the rowed distortion handling, what is kept and discarded stated; misread presented as acknowledged is refused, misread distinct from lost, interim"
                elif variant == "lost":
                    distortion = "signal lost under the rowed loss handling, what is discarded stated; lost presented as received is refused, lost distinct from delayed, interim"
                elif variant == "delayed":
                    distortion = "signal delayed past the rowed point, arriving after its rowed season turned it is never received as current; delayed distinct from acknowledged and unsignalled, interim"
                elif variant == "acknowledged":
                    ack = "acknowledgement sent, returned, prioritised, merged, released or left unacknowledged exactly as rowed, only after reception; acknowledged strictly apart from received, interim"
                elif variant == "ambiguous":
                    ack = "a second unresolved acknowledgement or reception is labelled ambiguous, never silently settled; ambiguous strictly apart from misread and no-signal, interim"
                elif variant == "no_signal":
                    subject = "no signalled subject at all, stated in words; the surface prints its no-signal row explicitly"
                    sender = "no sender, stated in words"
                    channel = "no channel/medium, stated in words"
                    encoding = "no signal encoding, stated in words"
                    receiver = "no intended receiver, stated in words"
                    reception = "no reception rule, stated in words"
                    distortion = "no distortion/loss handling rule, stated in words"
                    ack = "no acknowledgement rule, stated in words"
                    display = "no signal display rule, stated in words"
                    recording = "no signal record: only the no-signal row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "signalled_subject": subject,
                    "sender": sender,
                    "channel_medium": channel,
                    "signal_encoding": encoding,
                    "intended_receiver": receiver,
                    "reception_rule": reception,
                    "distortion_loss_handling": distortion,
                    "acknowledgement_rule": ack,
                    "signal_display_rule": display,
                    "signal_recording": recording,
                    "presentation": "unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal distinguishable where rowed, with sender, channel/medium, encoding, receiver and acknowledgement rule shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, sender, channel, encoding, receiver, reception rule, distortion/loss handling, acknowledgement rule, display rule and recording verbatim or print the recomputation point; a delayed signal never becomes current and lost never becomes received across a crossing, interim",
                    "distinction": "unsignalled/sent, sent/received, received/misread, misread/lost, lost/delayed, delayed/acknowledged, acknowledged/ambiguous, ambiguous/no-signal and delayed/unsignalled distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none"


static func _basis_ok(text: String) -> bool:
    return _named(text) and not text.strip_edges() \
        .to_lower().contains("invented")


func create_record(rid: String, surface: String,
        subject: String, subject_kind: String,
        sender: String, channel: String,
        encoding: String, receiver: String,
        reception_rule: String,
        distortion_handling: String,
        ack_rule: String, ack_handling: String,
        display_rule: String, recording: String,
        valid_season: String,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not SENDERS.has(sender):
        return {"ok": false, "reason": "unrowed sender"}
    if not ACK_HANDLINGS.has(ack_handling):
        return {"ok": false,
            "reason": "unrowed acknowledgement handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_signal := subject_kind == "none"
    if no_signal:
        if _named(subject) or sender != "none" \
                or _named(channel) or _named(encoding) \
                or _named(receiver) \
                or ack_handling != "none" \
                or not entries.is_empty() \
                or _named(reception_rule) \
                or _named(distortion_handling) \
                or _named(ack_rule) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-signal row carrying subject, sender, channel, entries or rules refused: absence stated, never blank, never collapsed into unsignalled"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "signalled subject required"}
        if sender == "none":
            return {"ok": false, "reason": "sender required"}
        if not _named(channel):
            return {"ok": false, "reason": "channel required"}
        if not _basis_ok(encoding):
            return {"ok": false,
                "reason": "signal encoding with basis in words required"}
        if not _named(receiver):
            return {"ok": false,
                "reason": "intended receiver required"}
        if not _basis_ok(reception_rule):
            return {"ok": false,
                "reason": "reception rule with basis in words required"}
        if not _basis_ok(distortion_handling):
            return {"ok": false,
                "reason": "distortion/loss handling with basis in words required"}
        if ack_handling == "none":
            return {"ok": false,
                "reason": "acknowledgement handling required"}
        if ack_handling != "left_unacknowledged" \
                and not _basis_ok(ack_rule):
            return {"ok": false,
                "reason": "acknowledgement rule with basis in words required"}
        if not _basis_ok(display_rule):
            return {"ok": false,
                "reason": "signal display rule with basis in words required"}
        if surface == "title_main_menu" \
                and ack_handling != "left_unacknowledged":
            return {"ok": false,
                "reason": "title/main-menu acknowledgement refused interim: left unacknowledged only, displaying one is the named hazard"}
    var seen_signal := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var esignal := String(e.get("signal_id", ""))
        var estate := String(e.get("channel_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ereceiver := String(e.get("receiver", ""))
        if not _named(esubject) or not _named(esignal) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ereceiver):
            return {"ok": false,
                "reason": "entry subject, signal, channel state, display state and receiver required"}
        if edisplay == "acknowledged" \
                and estate != "received" \
                and estate != "acknowledged":
            return {"ok": false,
                "reason": "acknowledgement displayed for a signal whose rowed channel was lost or never received refused: main-menu acknowledgement hazard"}
        if edisplay == "received" and estate == "lost":
            return {"ok": false,
                "reason": "lost presented as received refused"}
        if seen_signal.has(esignal) \
                and String(seen_signal[esignal]) != ereceiver \
                and ack_handling != "merged":
            return {"ok": false,
                "reason": "signal silently received by a second differing receiver refused: row merged acknowledgement handling or resolve explicitly"}
        seen_signal[esignal] = ereceiver
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "sender": sender,
        "channel": channel, "encoding": encoding,
        "receiver": receiver,
        "reception_rule": reception_rule,
        "distortion_handling": distortion_handling,
        "ack_rule": ack_rule,
        "ack_handling": ack_handling,
        "display_rule": display_rule,
        "recording": recording,
        "valid_season": valid_season,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "sent": false, "received": false,
        "misread": false, "lost": false,
        "delayed": false, "acknowledged": false,
        "ambiguous": false, "arrived_season": "",
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return "no_signal"
    if bool(r["ambiguous"]):
        return "ambiguous"
    if bool(r["acknowledged"]):
        return "acknowledged"
    if bool(r["lost"]):
        return "lost"
    if bool(r["misread"]):
        return "misread"
    if bool(r["delayed"]) and not bool(r["received"]):
        return "delayed"
    if bool(r["received"]):
        return "received"
    if bool(r["sent"]):
        return "sent"
    return "unsignalled"


func is_sent(rid: String) -> bool:
    if not _records.has(rid):
        return false
    return bool(_records[rid]["sent"])


func signal_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"channel": String(r["channel"]),
        "receiver": String(r["receiver"]),
        "variant": present(rid)}


func send(rid: String, channel: String,
        receiver: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-signal row cannot send"}
    if channel != String(r["channel"]):
        return {"ok": false,
            "reason": "signal sent over an unrowed channel refused"}
    if receiver != String(r["receiver"]):
        return {"ok": false,
            "reason": "signal addressed to an unrowed receiver refused"}
    if bool(r["sent"]):
        return {"ok": false,
            "reason": "signal already sent refused"}
    r["sent"] = true
    r["events"].append("send:" + channel)
    return {"ok": true, "variant": present(rid)}


func receive(rid: String, receiver: String,
        season := "", as_current := true) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if not bool(r["sent"]) or bool(r["lost"]) \
            or bool(r["misread"]):
        return {"ok": false,
            "reason": "unsignalled, lost or misread signal cannot be received: lost never presented received"}
    if receiver != String(r["receiver"]):
        return {"ok": false,
            "reason": "signal received by an unrowed receiver refused"}
    if bool(r["delayed"]) and as_current \
            and _named(String(r["valid_season"])) \
            and season != String(r["valid_season"]):
        return {"ok": false,
            "reason": "delayed seasonal signal arriving after its rowed season turned refused as current: delayed never received as current"}
    if bool(r["received"]) and not bool(r["ambiguous"]):
        r["ambiguous"] = true
        r["events"].append("receive:ambiguous")
        return {"ok": true, "variant": present(rid),
            "outcome": "ambiguous"}
    r["received"] = true
    r["arrived_season"] = season
    r["events"].append("receive")
    return {"ok": true, "variant": present(rid)}


func misread(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if not bool(r["sent"]) or bool(r["lost"]) \
            or bool(r["received"]):
        return {"ok": false,
            "reason": "only a sent, unreceived, unlost signal can be misread"}
    r["misread"] = true
    r["events"].append("misread")
    return {"ok": true, "variant": present(rid)}


func lose(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) == "pause_speed_controls":
        return {"ok": false,
            "reason": "lost pause/speed signal refused interim: no rowed channel to lose it on"}
    if not bool(r["sent"]) or bool(r["received"]) \
            or bool(r["acknowledged"]):
        return {"ok": false,
            "reason": "only a sent, unreceived signal can be lost"}
    r["lost"] = true
    r["events"].append("lose")
    return {"ok": true, "variant": present(rid)}


func delay(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if not bool(r["sent"]) or bool(r["received"]) \
            or bool(r["lost"]):
        return {"ok": false,
            "reason": "only a sent, unreceived, unlost signal can be delayed: delayed is not merely unsignalled"}
    r["delayed"] = true
    r["events"].append("delay")
    return {"ok": true, "variant": present(rid)}


func acknowledge(rid: String, rule: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) == "title_main_menu":
        return {"ok": false,
            "reason": "title/main-menu acknowledgement refused interim: displaying one over a lost channel is the named hazard"}
    if String(r["ack_handling"]) \
            == "left_unacknowledged" \
            or rule != String(r["ack_rule"]):
        return {"ok": false,
            "reason": "acknowledgement invented contrary to rows refused"}
    if bool(r["lost"]) or bool(r["misread"]) \
            or not bool(r["received"]):
        return {"ok": false,
            "reason": "lost or misread signal cannot be acknowledged: acknowledged strictly apart from received, misread never acknowledged"}
    if bool(r["acknowledged"]) \
            and not bool(r["ambiguous"]):
        r["ambiguous"] = true
        r["events"].append("acknowledge:ambiguous")
        return {"ok": true, "variant": present(rid),
            "outcome": "ambiguous"}
    r["acknowledged"] = true
    r["events"].append("acknowledge:"
        + String(r["ack_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["ack_handling"])}


func save_records() -> Dictionary:
    var out := {}
    for rid in _records:
        var r: Dictionary = _records[rid].duplicate(true)
        r["variant"] = present(String(rid))
        out[rid] = r
    return out


func load_records(data: Dictionary) -> Dictionary:
    var loaded := {}
    for rid in data:
        var r: Dictionary = data[rid]
        var subject_kind := String(r.get("subject_kind", ""))
        var sender := String(r.get("sender", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not SENDERS.has(sender):
            return {"ok": false,
                "reason": "forged unrowed subject kind or sender refused"}
        if subject_kind == "none":
            if bool(r.get("sent", false)) \
                    or String(r.get("variant", "")) \
                        == "unsignalled":
                return {"ok": false,
                    "reason": "forged no-signal carrying a signal or presented unsignalled refused"}
        else:
            if bool(r.get("lost", false)) \
                    and String(r.get("variant", "")) \
                        == "received":
                return {"ok": false,
                    "reason": "forged lost presented received refused"}
            if bool(r.get("misread", false)) \
                    and (bool(r.get("acknowledged", false)) \
                        or String(r.get("variant", "")) \
                            == "acknowledged"):
                return {"ok": false,
                    "reason": "forged misread presented acknowledged refused"}
            if bool(r.get("acknowledged", false)) \
                    and not bool(r.get("received", false)):
                return {"ok": false,
                    "reason": "forged acknowledgement never received refused: acknowledgement displayed over a lost channel hazard"}
            if bool(r.get("delayed", false)) \
                    and bool(r.get("received", false)) \
                    and _named(String(r.get("valid_season", ""))) \
                    and String(r.get("arrived_season", "")) \
                        != String(r.get("valid_season", "")):
                return {"ok": false,
                    "reason": "forged delayed seasonal signal received as current after save/load refused where its rowed season had turned"}
            if String(r.get("ack_handling", "")) \
                    == "left_unacknowledged" \
                    and bool(r.get("acknowledged", false)):
                return {"ok": false,
                    "reason": "forged acknowledgement invented contrary to rows refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var esignal := String(e.get("signal_id", ""))
                var estate := String(e.get("channel_state", ""))
                var edisplay := String(e.get("display_state", ""))
                var ereceiver := String(e.get("receiver", ""))
                if edisplay == "acknowledged" \
                        and estate != "received" \
                        and estate != "acknowledged":
                    return {"ok": false,
                        "reason": "forged acknowledgement displayed over a lost channel refused"}
                if seen.has(esignal) \
                        and String(seen[esignal]) != ereceiver \
                        and String(r.get("ack_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared signal hazard refused"}
                seen[esignal] = ereceiver
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
