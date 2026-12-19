extends RefCounted

## Prompt 1.29 sole owner: core feedback forms.
## Host Prompt 1.28 cited, restated none. Template
## Prompt 70.60 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.60 and VERIFY-65-01-F15-1-29-feedback.
## Registers 140.45/444.42 cited by label only.
## Knowledge (40) and representation (59) for
## sensing, boundary (45) and selection (50) for
## setpoint and comparator, authority (52) and
## obligation (53) for controller and response,
## measurement (36) and concurrency (39) for gain,
## delay and stability, capacity (56) and cost (55)
## for saturation, provenance (48) for recording,
## interruption (64), dependency (60) and causality
## (42) for neighbouring layers cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names FPS_CAP:100 and G_FPS_CAP:50,
## FPS_UP/FPS_DOWN and D_PAUSE binds, the FPS
## counter toggle, AUTOSAVE NONE/SEASONAL/YEARLY,
## AUTOSAVE_PAUSE and PAUSE_ON_LOAD, but no sensed
## variable, setpoint, comparator, controller,
## gain, delay, stability, saturation or feedback
## recording rule; those names are not generalised
## into a classic feedback loop. No invented classic
## feedback behaviour and no v50/Steam behaviour is
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: tick pacing
## never double-corrects a deviation already inside
## its delay lag (in-flight responses are accounted
## in the sensed prediction), so the correction
## cannot inflate its own sensed duration into
## oscillation; a response overshooting a season
## boundary fires its boundary event exactly once
## per arming, never twice and never skipped by a
## jump over the boundary; a paused core is never
## presented as regulating, and a halted core is
## distinguishable from a merely slow one; a loop
## never responds to an unsensed variable or an
## unrowed setpoint; gain and delay are rowed with
## their basis in words, never invented or mutated
## contrary to rows. Regulated, unregulated,
## feedback, feedforward, positive-feedback,
## negative-feedback, stable, oscillating,
## overshooting, saturated and no-feedback never
## collapse. Unknown is never shown safe, stable
## or regulated.

const VERIFY_ROW := "VERIFY-65-01-F15-1-29-feedback"
const TEMPLATE_OWNER := "70.60"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["main_loop_tick_pause",
    "sim_speed_frame_pacing",
    "world_fortress_advance", "input_polling",
    "autosave_rollover", "core_error_halt"]
const TRANSITIONS := ["sense", "compare",
    "decide", "respond"]
const VARIANTS := ["regulated", "unregulated",
    "feedback", "feedforward",
    "positive_feedback", "negative_feedback",
    "stable", "oscillating", "overshooting",
    "saturated", "no_feedback"]
const SUBJECTS := ["simulation_clock", "tick",
    "pause_speed_state", "autosave_trigger",
    "rollover_boundary"]
const SENSED := ["elapsed_ticks",
    "frame_duration", "tick_duration",
    "pause_state", "season_position",
    "pending_input"]
const KINDS := ["negative", "positive",
    "feedforward", "unregulated", "no_feedback"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "core_error_halt/decide":
        "a halted core runs no controller interim: the halt is the terminal response, deciding further responses after halt is not rowed",
    "autosave_rollover/decide":
        "a rollover boundary is a fixed trigger interim: no controller chooses whether the season or year rolls over, only the response to crossing is rowed",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "regulated subject stated (simulation clock, tick, pause/speed state, autosave trigger or rollover boundary), interim"
                var sensed := "sensed variable stated (elapsed ticks, frame or tick duration, pause state, season position or pending input), interim"
                var sensor := "sensor/source stated, how often it senses and with what staleness, interim"
                var setpoint := "setpoint or target stated, interim"
                var comparator := "comparator/threshold stated, including deadband and one-sided thresholds where rowed, interim"
                var controller := "controller/decision rule stated and who or what may override it, interim"
                var response := "response/actuator stated, interim"
                var gain := "gain/response strength stated as a rowed quantity or rule with its basis in words, never a builder-chosen constant, interim"
                var delay := "delay/lag between sensing, deciding and responding stated with its basis in words, and what happens to deviations sensed inside that lag, interim"
                var stability := "stability stated: whether the loop settles, oscillates, overshoots or runs away under each rowed perturbation, interim"
                var saturation := "saturation stated: where response strength, rate or subject range caps out and what is discarded, queued or clamped beyond the cap, interim"
                var recording := "feedback recording stated: each sense/compare/decide/respond/saturate event recorded or nowhere, where, surviving save/load and subject destruction, interim"
                if variant == "regulated":
                    stability = "regulated loop rowed end to end; distinct from unregulated and from no-feedback"
                elif variant == "unregulated":
                    sensor = "sensor may exist but no controller or response acts on it, stated in words; never presented regulated"
                    controller = "no controller, stated in words"
                    response = "no response/actuator, stated in words"
                    gain = "no gain: an invented gain on an unregulated surface is refused, stated in words"
                elif variant == "feedback":
                    sensed = "feedback senses the regulated subject itself after response, interim"
                elif variant == "feedforward":
                    sensed = "feedforward senses a disturbance before any deviation exists and acts on it first; never relabelled feedback, interim"
                    comparator = "disturbance threshold stated; deviation may still be zero when the response acts, interim"
                elif variant == "positive_feedback":
                    response = "amplifying response: deviation grows; never presented as negative feedback or stable, interim"
                    stability = "runaway or saturation under perturbation, never settling, interim"
                elif variant == "negative_feedback":
                    response = "correcting response: deviation shrinks toward setpoint; never presented as positive feedback, interim"
                elif variant == "stable":
                    stability = "settles inside the deadband under rowed perturbations; distinct from oscillating, overshooting and saturated, interim"
                elif variant == "oscillating":
                    stability = "deviation alternates sign without settling; never collapsed into stable, interim"
                elif variant == "overshooting":
                    stability = "response crosses the setpoint beyond the deadband before settling or oscillating; distinct from stable and saturated, interim"
                elif variant == "saturated":
                    saturation = "response clamped at the rowed cap, excess discarded as printed; saturated is never presented responsive or stable, interim"
                    stability = "while saturated the loop is not settling, stated in words, interim"
                elif variant == "no_feedback":
                    sensor = "no sensor exists for this row, stated in words; distinct from unregulated"
                    setpoint = "no setpoint, stated in words"
                    comparator = "no comparator, stated in words"
                    controller = "no controller, stated in words"
                    response = "no response, stated in words"
                    gain = "no gain, stated in words"
                    delay = "no delay, stated in words"
                    recording = "no feedback record: only the no-feedback row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "regulated_subject": subject,
                    "sensed_variable": sensed,
                    "sensor_source": sensor,
                    "setpoint_target": setpoint,
                    "comparator_threshold": comparator,
                    "controller_decision_rule": controller,
                    "response_actuator": response,
                    "gain_response_strength": gain,
                    "delay_lag": delay,
                    "stability_oscillation_overshoot": stability,
                    "saturation": saturation,
                    "feedback_recording": recording,
                    "presentation": "pause, speed, tick and season position shown or hidden as rowed; halted core distinguishable from merely slow; setpoint, deviation, gain, delay and saturation shown or hidden as rowed, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve the tuple or print the recomputation point, re-judged on load, interim",
                    "distinction": "regulated/unregulated, feedback/feedforward, positive/negative-feedback, stable/oscillating, oscillating/overshooting, overshooting/saturated, saturated/stable, no-feedback/unregulated and feedforward/no-feedback distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none"


func create_record(rid: String, surface: String,
        subject: String, subject_kind: String,
        sensed_variable: String, sensor: String,
        has_setpoint: bool, setpoint: float,
        deadband: float, controller: String,
        response: String, kind: String,
        gain: float, gain_basis: String,
        delay: int, delay_basis: String,
        saturation_cap: float,
        disturbance_source: String,
        recording: String, initial_value: float,
        observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not _named(subject):
        return {"ok": false, "reason": "unnamed subject"}
    if not SUBJECTS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not SENSED.has(sensed_variable):
        return {"ok": false,
            "reason": "loop responding to an unsensed variable refused"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed feedback kind"}
    if not _named(sensor) or not _named(controller) \
            or not _named(response) \
            or not _named(recording):
        return {"ok": false,
            "reason": "sensor, controller, response and recording in words"}
    if deadband < 0.0:
        return {"ok": false, "reason": "negative deadband"}
    if delay < 0:
        return {"ok": false,
            "reason": "negative delay invented contrary to rows refused"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var regulated: bool = kind in ["negative",
        "positive", "feedforward"]
    if regulated:
        if not has_setpoint:
            return {"ok": false,
                "reason": "loop responding to an unrowed setpoint refused"}
        if gain <= 0.0:
            return {"ok": false,
                "reason": "non-positive gain on a regulated loop refused"}
        if not _named(gain_basis) \
                or gain_basis.strip_edges().to_lower() \
                    .contains("invented"):
            return {"ok": false,
                "reason": "gain invented contrary to rows refused: basis in words required"}
        if not _named(delay_basis) \
                or delay_basis.strip_edges().to_lower() \
                    .contains("invented"):
            return {"ok": false,
                "reason": "delay invented contrary to rows refused: basis in words required"}
        if saturation_cap <= 0.0:
            return {"ok": false,
                "reason": "saturation cap must be rowed positive"}
        if kind == "feedforward" \
                and not _named(disturbance_source):
            return {"ok": false,
                "reason": "feedforward without a named disturbance source refused"}
    else:
        if gain != 0.0:
            return {"ok": false,
                "reason": "invented gain on an unregulated/no-feedback surface refused"}
    var state := "stable"
    if kind == "unregulated":
        state = "unregulated"
    elif kind == "no_feedback":
        state = "no_feedback"
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "subject_kind": subject_kind,
        "sensed_variable": sensed_variable,
        "sensor": sensor, "has_setpoint": has_setpoint,
        "setpoint": setpoint, "deadband": deadband,
        "controller": controller, "response": response,
        "kind": kind, "gain": gain,
        "gain_basis": gain_basis, "delay": delay,
        "delay_basis": delay_basis,
        "saturation_cap": saturation_cap,
        "disturbance_source": disturbance_source,
        "recording": recording, "value": initial_value,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "state": state, "paused": false, "halted": false,
        "tick": 0, "pending": [], "history": [],
        "last_deviation": 0.0, "last_response": 0.0,
        "last_saturated": false, "overshot": false,
        "sign_changes": 0, "last_sign": 0,
        "boundary": 0.0, "has_boundary": false,
        "boundary_armed": false, "boundary_events": 0,
        "events": [],
    }
    return {"ok": true, "state": state}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func set_gain(rid: String, _gain: float) -> Dictionary:
    if _rec(rid).is_empty():
        return {"ok": false, "reason": "unknown record"}
    return {"ok": false,
        "reason": "gain is rowed at definition, never mutated contrary to rows"}


func set_delay(rid: String, _delay: int) -> Dictionary:
    if _rec(rid).is_empty():
        return {"ok": false, "reason": "unknown record"}
    return {"ok": false,
        "reason": "delay is rowed at definition, never mutated contrary to rows"}


func perturb(rid: String, delta: float) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if bool(r["halted"]):
        return {"ok": false, "reason": "halted core does not advance"}
    r["value"] = float(r["value"]) + delta
    r["events"].append("perturb")
    _boundary_check(r)
    return {"ok": true, "value": r["value"]}


func arm_boundary(rid: String,
        boundary: float) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    r["boundary"] = boundary
    r["has_boundary"] = true
    r["boundary_armed"] = true
    r["events"].append("boundary_armed")
    return {"ok": true, "boundary": boundary}


func _boundary_check(r: Dictionary) -> void:
    if not bool(r["has_boundary"]) \
            or not bool(r["boundary_armed"]):
        return
    if float(r["value"]) >= float(r["boundary"]):
        r["boundary_events"] = int(r["boundary_events"]) + 1
        r["boundary_armed"] = false
        r["events"].append("boundary_event")


func set_paused(rid: String, paused: bool) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    r["paused"] = paused
    r["events"].append("paused" if paused else "unpaused")
    return {"ok": true, "paused": paused}


func halt(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    r["halted"] = true
    r["state"] = "halted"
    r["events"].append("halt")
    return {"ok": true, "state": "halted"}


func presentation(rid: String) -> String:
    var r := _rec(rid)
    if r.is_empty():
        return "unknown"
    if bool(r["halted"]):
        return "halted: no sensing or response runs, distinct from merely slow"
    if bool(r["paused"]):
        return "paused: no sensing or response runs, not regulating"
    return String(r["state"])


func step(rid: String,
        disturbance: float = 0.0) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if bool(r["halted"]):
        return {"ok": false, "outcome": "halted",
            "reason": "halted core senses and responds no more"}
    if bool(r["paused"]):
        return {"ok": true, "outcome": "paused",
            "state": presentation(rid),
            "value": r["value"]}
    var kind := String(r["kind"])
    if kind == "unregulated":
        r["events"].append("sense_no_response")
        return {"ok": true, "outcome": "unregulated",
            "state": "unregulated", "value": r["value"],
            "deviation": float(r["value"])
                - float(r["setpoint"])}
    if kind == "no_feedback":
        return {"ok": true, "outcome": "no_feedback",
            "state": "no_feedback", "value": r["value"]}
    r["tick"] = int(r["tick"]) + 1
    # Sense, accounting in-flight responses so a
    # deviation already inside the delay lag is never
    # corrected twice (hazard 1 repaired, interim).
    var in_flight := 0.0
    for p in r["pending"]:
        in_flight += float(p["amount"])
    var sensed := float(r["value"]) + in_flight
    r["events"].append("sense")
    var deviation := sensed - float(r["setpoint"])
    if absf(deviation) <= float(r["deadband"]):
        deviation = 0.0
    r["events"].append("compare")
    var raw := 0.0
    if kind == "negative":
        raw = -float(r["gain"]) * deviation
    elif kind == "positive":
        raw = float(r["gain"]) * deviation
    elif kind == "feedforward":
        raw = -float(r["gain"]) * disturbance
    r["events"].append("decide")
    var cap := float(r["saturation_cap"])
    var applied := clampf(raw, -cap, cap)
    var saturated: bool = applied != raw
    if saturated:
        r["events"].append("saturate")
    r["pending"].append({
        "amount": applied,
        "due": int(r["tick"]) + int(r["delay"])})
    # Respond: apply every response whose lag elapsed.
    var responded := 0.0
    var still_pending: Array = []
    for p in r["pending"]:
        if int(p["due"]) <= int(r["tick"]):
            responded += float(p["amount"])
        else:
            still_pending.append(p)
    r["pending"] = still_pending
    var before := float(r["value"])
    r["value"] = before + responded
    r["events"].append("respond")
    _boundary_check(r)
    var dev_after := float(r["value"]) - float(r["setpoint"])
    var dev_before := before - float(r["setpoint"])
    if dev_before != 0.0 and dev_after != 0.0 \
            and signf(dev_before) != signf(dev_after) \
            and absf(dev_after) > float(r["deadband"]):
        r["overshot"] = true
    var sign := 0
    if dev_after > float(r["deadband"]):
        sign = 1
    elif dev_after < -float(r["deadband"]):
        sign = -1
    if sign != 0 and int(r["last_sign"]) != 0 \
            and sign != int(r["last_sign"]):
        r["sign_changes"] = int(r["sign_changes"]) + 1
        r["overshot"] = true
    if sign != 0:
        r["last_sign"] = sign
    r["last_deviation"] = dev_after
    r["last_response"] = applied
    r["last_saturated"] = saturated
    (r["history"] as Array).append(float(r["value"]))
    if saturated:
        r["state"] = "saturated"
    elif kind == "positive" \
            and absf(dev_after) > absf(deviation) \
            and deviation != 0.0:
        r["state"] = "positive_feedback"
    elif int(r["sign_changes"]) >= 2:
        r["state"] = "oscillating"
    elif bool(r["overshot"]):
        r["state"] = "overshooting"
    elif sign == 0:
        r["state"] = "stable"
    else:
        r["state"] = "negative_feedback" \
            if kind == "negative" else kind
    return {"ok": true, "outcome": "responded",
        "state": r["state"], "value": r["value"],
        "deviation": dev_after, "response": applied,
        "saturated": saturated}


func state_of(rid: String) -> String:
    var r := _rec(rid)
    return String(r.get("state", "unknown"))


func value_of(rid: String) -> float:
    var r := _rec(rid)
    return float(r.get("value", 0.0))


func boundary_events(rid: String) -> int:
    var r := _rec(rid)
    return int(r.get("boundary_events", 0))


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true)}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var r: Dictionary = incoming[rid]
        if not SURFACES.has(String(r.get("surface", ""))):
            return {"ok": false,
                "reason": "forged unrowed surface refused"}
        if not KINDS.has(String(r.get("kind", ""))):
            return {"ok": false,
                "reason": "forged unrowed feedback kind refused"}
        if not SENSED.has(String(r.get("sensed_variable", ""))):
            return {"ok": false,
                "reason": "forged unsensed variable refused"}
        var kind := String(r.get("kind", ""))
        if kind in ["unregulated", "no_feedback"] \
                and float(r.get("gain", 0.0)) != 0.0:
            return {"ok": false,
                "reason": "forged unregulated/no-feedback carrying gain refused"}
        if kind in ["negative", "positive",
                "feedforward"] \
                and not bool(r.get("has_setpoint", false)):
            return {"ok": false,
                "reason": "forged regulated loop without setpoint refused"}
        if kind == "positive" \
                and String(r.get("state", "")) \
                    in ["stable", "negative_feedback"]:
            return {"ok": false,
                "reason": "forged positive feedback presented negative/stable refused"}
        if String(r.get("state", "")) == "saturated" \
                and not bool(r.get("last_saturated", false)):
            return {"ok": false,
                "reason": "forged saturated without clamped response refused"}
        if String(r.get("state", "")) == "stable" \
                and bool(r.get("last_saturated", false)):
            return {"ok": false,
                "reason": "forged saturated presented stable refused"}
        if String(r.get("state", "")) == "stable" \
                and int(r.get("sign_changes", 0)) >= 2:
            return {"ok": false,
                "reason": "forged oscillating collapsed into stable refused"}
        if bool(r.get("halted", false)) \
                and String(r.get("state", "")) != "halted":
            return {"ok": false,
                "reason": "forged halted presented regulating refused"}
        for field in ["subject", "sensor",
                "controller", "response", "recording"]:
            if not _named(String(r.get(field, ""))):
                return {"ok": false,
                    "reason": "forged truncated tuple refused: " + field}
    _records = incoming.duplicate(true)
    return {"ok": true, "count": _records.size()}
