extends RefCounted

## Prompt 1.30 sole owner: core propagation forms.
## Host Prompt 1.29 cited, restated none. Template
## Prompt 70.61 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.61 and VERIFY-66-01-F15-1-30-propagation.
## Registers 140.46/444.43 cited by label only.
## Causality (42) and custody (61) for source and
## medium, topology (51) and granularity (63) for
## direction/reach, measurement (36) and feedback
## (65) for speed/attenuation, boundary (45) and
## capacity (56) for barrier/amplification,
## lifecycle (41) and absence (43) for extinction,
## provenance (48) for recording, cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only RUMOR_SPREAD in
## announcements.txt and WALKING_SPREADS_SPATTER_DWF
## / WALKING_SPREADS_SPATTER_ADV in d_init.txt; no
## propagating subject, source/origin, medium or
## carrier, spread rule, direction/reach, speed or
## rate, attenuation/decay, barrier/blocking,
## amplification, extinction/end condition or
## propagation recording rule is named, and those
## spread tokens are not generalised into a classic
## core propagation rule. No invented classic
## propagation behaviour and no v50/Steam behaviour
## is claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a subject
## rowed contained in a mode never spreads into
## that mode (crossing into it contains, reach does
## not extend); amplification is capped at a rowed
## bound so a tick effect can never amplify itself
## past every rowed bound; extinct spread never
## resumes after save/load or reseeding, and a
## forged extinct record carrying strength is
## refused; latent is never extinct, a dormant
## subject keeps its strength and is never
## discarded as extinct. Spread from an unrowed
## source or through an unrowed medium, and speed
## or attenuation invented or mutated contrary to
## rows, are refused. Propagating, contained,
## blocked, attenuating, amplifying, diffusing,
## directed, extinct, latent and no-propagation
## never collapse. Unknown is never shown safe,
## contained or extinct.

const VERIFY_ROW := "VERIFY-66-01-F15-1-30-propagation"
const TEMPLATE_OWNER := "70.61"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["world_fortress_initialisation",
    "tick_advancement", "pause_speed_control",
    "mode_transition", "save_load",
    "core_state_handover"]
const TRANSITIONS := ["origin", "spread",
    "block", "extinct"]
const VARIANTS := ["propagating", "contained",
    "blocked", "attenuating", "amplifying",
    "diffusing", "directed", "extinct",
    "latent", "no_propagation"]
const SUBJECT_KINDS := ["core_state_change",
    "tick_effect", "mode_flag",
    "initialisation_value"]
const SOURCE_KINDS := ["world_creation",
    "tick_update", "player_command", "loaded_save"]
const MEDIUM_KINDS := ["shared_core_state",
    "tick_loop", "mode_handover", "save_structure"]
const SPREAD_RULES := ["contact", "adjacency",
    "flow", "airborne", "social", "signal"]
const DIRECTION_KINDS := ["directed", "diffusing"]
const FORMS := ["propagating", "contained",
    "no_propagation"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "save_load/origin":
        "loading never originates new spread interim: it restores rowed source, reach, attenuation, latency and barrier state, and extinct spread stays extinct",
    "core_state_handover/origin":
        "a handover carries rowed spread between modes interim: it originates nothing, and a mode rowed contained contains on crossing",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "propagating subject stated (core state change, tick effect, mode flag or initialisation value), interim"
                var source := "source/origin stated (world creation, tick update, player command or loaded save as rowed); absence of a source stated in words, interim"
                var medium := "medium/carrier stated (shared core state, tick loop, mode handover or save structure as rowed); absence of a medium stated in words, interim"
                var rule := "spread rule stated (contact, adjacency, flow, airborne, social or signal as rowed), interim"
                var direction := "direction/reach stated: directed along the rowed direction or diffusing in all rowed directions, maximum reach rowed, interim"
                var speed := "speed/rate stated as a rowed quantity with its basis in words, never a builder-chosen constant, interim"
                var attenuation := "attenuation/decay with distance or time stated as a rowed factor with its basis in words, interim"
                var barrier := "barrier/blocking stated; absence of a barrier stated in words, interim"
                var amplification := "amplification stated: what strengthens spread and by how much, capped at a rowed bound, never collapsed into attenuation, interim"
                var extinction := "extinction/end condition stated; absence of an extinction path stated in words, interim"
                var recording := "propagation recording stated: origin, path, reach, barrier encounters and extinction recorded or nowhere, where, retained how long, surviving save/load, interim"
                if variant == "propagating":
                    rule = "spread seeded at the rowed source advances by the rowed rule; distinct from contained and blocked, interim"
                elif variant == "contained":
                    barrier = "what holds spread in place without ending it stated; containment is never presented as extinction, interim"
                elif variant == "blocked":
                    barrier = "spread meeting the rowed barrier stops at it, reach does not extend; blocked is never presented propagating or contained, interim"
                elif variant == "attenuating":
                    attenuation = "strength decays by the rowed factor with distance or time; distinct from amplifying and extinct, interim"
                elif variant == "amplifying":
                    amplification = "strength grows by the rowed factor to the rowed bound and no further; never collapsed into attenuation, interim"
                elif variant == "diffusing":
                    direction = "diffusing spread reaches in all rowed directions; distinct from directed, interim"
                elif variant == "directed":
                    direction = "directed spread reaches only along the rowed direction; distinct from diffusing, interim"
                elif variant == "extinct":
                    extinction = "spread driven to the rowed end condition is extinct, strength zero, and never resumes on reload or reseeding; distinct from latent and contained, interim"
                elif variant == "latent":
                    extinction = "dormant spread below the rowed activation threshold keeps its strength and may spread later; latent is never presented extinct or discarded, interim"
                elif variant == "no_propagation":
                    source = "no source exists for this row, stated in words; the surface prints its no-propagation row explicitly"
                    medium = "no medium or carrier, stated in words"
                    rule = "no spread rule, stated in words"
                    direction = "no direction and no reach, stated in words"
                    speed = "no speed: an invented speed on a no-propagation surface is refused, stated in words"
                    attenuation = "no attenuation, stated in words"
                    barrier = "no barrier, stated in words"
                    amplification = "no amplification, stated in words"
                    extinction = "no extinction path because nothing propagates, stated in words"
                    recording = "no propagation record: only the no-propagation row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "propagating_subject": subject,
                    "source_origin": source,
                    "medium_carrier": medium,
                    "spread_rule": rule,
                    "direction_reach": direction,
                    "speed_rate": speed,
                    "attenuation_decay": attenuation,
                    "barrier_blocking": barrier,
                    "amplification": amplification,
                    "extinction_end_condition": extinction,
                    "propagation_recording": recording,
                    "presentation": "spread shown directly only where rowed with exact glyph, colour and wording; where nothing is shown that silence is stated, no invented marker, log line or legend entry, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve source identity, current reach, accumulated attenuation, latency and barrier state or print what is recomputed, discarded or reseeded; reload neither restarts extinct spread nor extends live spread beyond rowed reach, interim",
                    "distinction": "propagating/contained, contained/blocked, blocked/attenuating, attenuating/amplifying, amplifying/diffusing, diffusing/directed, directed/extinct, extinct/latent, latent/no-propagation, contained/extinct and blocked/propagating distinct, interim",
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
        source: String, source_kind: String,
        medium: String, medium_kind: String,
        spread_rule: String, direction_kind: String,
        direction: String, max_reach: float,
        speed: float, speed_basis: String,
        attenuation: float, attenuation_basis: String,
        barrier: String,
        amplification: float,
        amplification_basis: String,
        max_strength: float,
        latent_threshold: float,
        extinction_threshold: float,
        extinction_condition: String,
        recording: String, initial_strength: float,
        form: String, current_mode: String,
        contained_modes: Array,
        observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not _named(subject):
        return {"ok": false, "reason": "unnamed subject"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not FORMS.has(form):
        return {"ok": false, "reason": "unrowed propagation form"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if form == "no_propagation":
        if speed != 0.0 or max_reach != 0.0 \
                or initial_strength != 0.0:
            return {"ok": false,
                "reason": "invented speed, reach or strength on a no-propagation surface refused"}
    else:
        if not SOURCE_KINDS.has(source_kind) \
                or not _named(source):
            return {"ok": false,
                "reason": "spread from an unrowed source refused"}
        if not MEDIUM_KINDS.has(medium_kind) \
                or not _named(medium):
            return {"ok": false,
                "reason": "spread through an unrowed medium refused"}
        if not SPREAD_RULES.has(spread_rule):
            return {"ok": false,
                "reason": "unrowed spread rule refused"}
        if not DIRECTION_KINDS.has(direction_kind) \
                or not _named(direction):
            return {"ok": false,
                "reason": "unrowed direction refused"}
        if max_reach <= 0.0 or speed <= 0.0:
            return {"ok": false,
                "reason": "reach and speed must be rowed positive"}
        if not _basis_ok(speed_basis):
            return {"ok": false,
                "reason": "speed invented contrary to rows refused: basis in words required"}
        if attenuation <= 0.0 or attenuation > 1.0:
            return {"ok": false,
                "reason": "attenuation factor must be rowed in (0, 1]"}
        if not _basis_ok(attenuation_basis):
            return {"ok": false,
                "reason": "attenuation invented contrary to rows refused: basis in words required"}
        if amplification < 1.0:
            return {"ok": false,
                "reason": "amplification below one collapses into attenuation, refused"}
        if amplification > 1.0 \
                and not _basis_ok(amplification_basis):
            return {"ok": false,
                "reason": "amplification basis in words required"}
        if max_strength <= 0.0:
            return {"ok": false,
                "reason": "amplification bound must be rowed positive"}
        if initial_strength <= 0.0 \
                or initial_strength > max_strength:
            return {"ok": false,
                "reason": "initial strength must be rowed within the bound"}
        if extinction_threshold < 0.0 \
                or latent_threshold < extinction_threshold:
            return {"ok": false,
                "reason": "latent threshold must row at or above extinction threshold"}
        if not _named(barrier) \
                or not _named(extinction_condition) \
                or not _named(recording):
            return {"ok": false,
                "reason": "barrier, extinction condition and recording in words, absence stated never blank"}
    var state := form
    if form != "no_propagation" \
            and contained_modes.has(current_mode):
        state = "contained"
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "subject_kind": subject_kind,
        "source": source, "source_kind": source_kind,
        "medium": medium, "medium_kind": medium_kind,
        "spread_rule": spread_rule,
        "direction_kind": direction_kind,
        "direction": direction, "max_reach": max_reach,
        "speed": speed, "speed_basis": speed_basis,
        "attenuation": attenuation,
        "attenuation_basis": attenuation_basis,
        "barrier": barrier, "barrier_present": false,
        "amplification": amplification,
        "amplification_basis": amplification_basis,
        "max_strength": max_strength,
        "latent_threshold": latent_threshold,
        "extinction_threshold": extinction_threshold,
        "extinction_condition": extinction_condition,
        "recording": recording,
        "strength": initial_strength,
        "reach": 0.0, "form": form, "state": state,
        "current_mode": current_mode,
        "contained_modes": contained_modes.duplicate(),
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "tick": 0, "events": [],
    }
    return {"ok": true, "state": state}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func set_speed(rid: String, _speed: float) -> Dictionary:
    if _rec(rid).is_empty():
        return {"ok": false, "reason": "unknown record"}
    return {"ok": false,
        "reason": "speed is rowed at definition, never mutated contrary to rows"}


func set_attenuation(rid: String,
        _factor: float) -> Dictionary:
    if _rec(rid).is_empty():
        return {"ok": false, "reason": "unknown record"}
    return {"ok": false,
        "reason": "attenuation is rowed at definition, never mutated contrary to rows"}


func set_barrier(rid: String,
        present: bool) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    r["barrier_present"] = present
    r["events"].append("barrier_present" if present
        else "barrier_removed")
    return {"ok": true, "barrier_present": present}


func cross_mode(rid: String, mode: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["state"]) == "extinct":
        return {"ok": false, "outcome": "extinct",
            "reason": "extinct spread never resumes across a mode crossing"}
    r["current_mode"] = mode
    if (r["contained_modes"] as Array).has(mode) \
            and String(r["form"]) != "no_propagation":
        # Hazard 1 repaired: contained mode contains,
        # reach never extends into it.
        r["state"] = "contained"
        r["events"].append("contained_on_crossing")
        return {"ok": true, "outcome": "contained",
            "state": "contained", "reach": r["reach"]}
    if String(r["state"]) == "contained" \
            and String(r["form"]) == "propagating":
        r["state"] = "propagating"
    r["events"].append("crossed_mode")
    return {"ok": true, "outcome": "crossed",
        "state": r["state"], "reach": r["reach"]}


func seed(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["state"]) == "extinct":
        return {"ok": false, "outcome": "extinct",
            "reason": "reseeding extinct spread refused"}
    return {"ok": true, "state": r["state"]}


func reactivate(rid: String,
        trigger: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["state"]) != "latent":
        return {"ok": false,
            "reason": "only latent spread reactivates"}
    if not _named(trigger):
        return {"ok": false,
            "reason": "reactivation trigger in words required"}
    r["state"] = "propagating"
    r["events"].append("reactivated")
    return {"ok": true, "state": "propagating",
        "strength": r["strength"]}


func discard(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["state"]) == "latent":
        return {"ok": false, "outcome": "latent",
            "reason": "latency mistaken for extinction: dormant subject is never discarded"}
    return {"ok": true, "state": r["state"]}


func drive_extinct(rid: String,
        condition: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if condition != String(r["extinction_condition"]):
        return {"ok": false,
            "reason": "extinction only by the rowed end condition"}
    r["strength"] = 0.0
    r["state"] = "extinct"
    r["events"].append("extinct")
    return {"ok": true, "state": "extinct"}


func step(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    var state := String(r["state"])
    if state == "no_propagation":
        return {"ok": true, "outcome": "no_propagation",
            "state": state, "reach": 0.0, "strength": 0.0}
    if state == "extinct":
        return {"ok": false, "outcome": "extinct",
            "state": state,
            "reason": "extinct spread never resumes"}
    if state == "latent":
        return {"ok": true, "outcome": "latent",
            "state": state, "reach": r["reach"],
            "strength": r["strength"]}
    if state == "contained" \
            or String(r["form"]) == "contained" \
            or (r["contained_modes"] as Array) \
                .has(String(r["current_mode"])):
        r["state"] = "contained"
        r["events"].append("contained")
        return {"ok": true, "outcome": "contained",
            "state": "contained", "reach": r["reach"],
            "strength": r["strength"]}
    if bool(r["barrier_present"]):
        r["state"] = "blocked"
        r["events"].append("blocked")
        return {"ok": true, "outcome": "blocked",
            "state": "blocked", "reach": r["reach"],
            "strength": r["strength"]}
    r["tick"] = int(r["tick"]) + 1
    r["reach"] = minf(float(r["max_reach"]),
        float(r["reach"]) + float(r["speed"]))
    var strength := float(r["strength"])
    var amplifying: bool = float(r["amplification"]) > 1.0
    if amplifying:
        # Hazard 2 repaired: rowed bound caps growth.
        strength = minf(float(r["max_strength"]),
            strength * float(r["amplification"]))
    else:
        strength = strength * float(r["attenuation"])
    r["strength"] = strength
    r["events"].append("spread")
    if strength <= float(r["extinction_threshold"]):
        r["strength"] = 0.0
        r["state"] = "extinct"
        r["events"].append("extinct")
    elif strength <= float(r["latent_threshold"]) \
            and not amplifying:
        r["state"] = "latent"
        r["events"].append("latent")
    elif amplifying:
        r["state"] = "amplifying"
    elif float(r["attenuation"]) < 1.0:
        r["state"] = "attenuating"
    else:
        r["state"] = "propagating"
    return {"ok": true, "outcome": "spread",
        "state": r["state"], "reach": r["reach"],
        "strength": r["strength"],
        "direction_kind": r["direction_kind"]}


func state_of(rid: String) -> String:
    var r := _rec(rid)
    return String(r.get("state", "unknown"))


func reach_of(rid: String) -> float:
    var r := _rec(rid)
    return float(r.get("reach", 0.0))


func strength_of(rid: String) -> float:
    var r := _rec(rid)
    return float(r.get("strength", 0.0))


func presentation(rid: String) -> String:
    var r := _rec(rid)
    if r.is_empty():
        return "unknown"
    var state := String(r["state"])
    if state == "no_propagation":
        return "no propagation: silence stated, no marker invented"
    if state == "latent":
        return "latent: dormant, strength retained, not extinct"
    if state == "contained":
        return "contained: held in place, not extinct"
    if state == "blocked":
        return "blocked at the rowed barrier, not propagating"
    return "%s %s reach %s" % [state,
        String(r["direction_kind"]), str(r["reach"])]


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true)}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var r: Dictionary = incoming[rid]
        if not SURFACES.has(String(r.get("surface", ""))):
            return {"ok": false,
                "reason": "forged unrowed surface refused"}
        if not FORMS.has(String(r.get("form", ""))):
            return {"ok": false,
                "reason": "forged unrowed propagation form refused"}
        var form := String(r.get("form", ""))
        var state := String(r.get("state", ""))
        if form != "no_propagation":
            if not SOURCE_KINDS.has(
                    String(r.get("source_kind", ""))):
                return {"ok": false,
                    "reason": "forged unrowed source refused"}
            if not MEDIUM_KINDS.has(
                    String(r.get("medium_kind", ""))):
                return {"ok": false,
                    "reason": "forged unrowed medium refused"}
            if not SPREAD_RULES.has(
                    String(r.get("spread_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed spread rule refused"}
            for field in ["subject", "source", "medium",
                    "direction", "barrier",
                    "extinction_condition", "recording"]:
                if not _named(String(r.get(field, ""))):
                    return {"ok": false,
                        "reason": "forged truncated tuple refused: " + field}
        if state == "extinct" \
                and float(r.get("strength", 0.0)) != 0.0:
            return {"ok": false,
                "reason": "forged extinct carrying strength refused: extinct never resumes"}
        if state == "latent" \
                and float(r.get("strength", 0.0)) <= 0.0:
            return {"ok": false,
                "reason": "forged latent with no strength refused: latent is not extinct"}
        if form == "no_propagation" \
                and (float(r.get("speed", 0.0)) != 0.0 \
                    or float(r.get("reach", 0.0)) != 0.0):
            return {"ok": false,
                "reason": "forged no-propagation carrying speed or reach refused"}
        if state == "blocked" \
                and not bool(r.get("barrier_present", false)):
            return {"ok": false,
                "reason": "forged blocked without a barrier refused"}
        if state == "propagating" \
                and (r.get("contained_modes", []) as Array) \
                    .has(String(r.get("current_mode", ""))):
            return {"ok": false,
                "reason": "forged spread into a contained mode refused"}
        if float(r.get("reach", 0.0)) \
                > float(r.get("max_reach", 0.0)):
            return {"ok": false,
                "reason": "forged reach beyond rowed maximum refused: reload never extends live spread"}
        if float(r.get("strength", 0.0)) \
                > float(r.get("max_strength", 0.0)) \
                and form != "no_propagation":
            return {"ok": false,
                "reason": "forged strength beyond rowed amplification bound refused"}
        if state == "attenuating" \
                and float(r.get("amplification", 1.0)) > 1.0:
            return {"ok": false,
                "reason": "forged amplifying presented attenuating refused"}
    _records = incoming.duplicate(true)
    return {"ok": true, "count": _records.size()}
