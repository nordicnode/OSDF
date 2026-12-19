extends RefCounted

## Prompt 1.27 sole owner: core granularity forms.
## Host Prompt 1.26 cited, restated none. Template
## Prompt 70.58 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.58 and VERIFY-63-01-F15-1-27-granularity.
## Registers 140.43/444.40 cited by label only.
## Topology (51), lifecycle (41), capacity (56),
## equivalence (49), cost (55), aggregation (46),
## absence (43), selection (50), dependency (60),
## reversibility (57), provenance (48),
## representation (59), identity (37/58),
## correspondence (62) and custody (61) cited by
## label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no granularity level, unit of
## account, quantisation/rounding, aggregation
## threshold, promotion/demotion trigger, detail
## loss/invention, cross-scale consistency or
## granularity recording rule; init.txt names only
## FPS/G_FPS caps (100/50) as settings, not a
## granularity rule, and that is not generalised.
## No invented classic granularity behaviour and
## no v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a site count
## disagreeing with its containing world row is
## inconsistent, never presented consistent;
## single-step advancing more than one tick is
## refused as a single step, never labelled one;
## fractional time discarded by a coarse speed
## setting is recorded as discarded remainder and
## never silently reappears as a jump; refined
## detail contradicting the coarse record, or
## re-rolled where stability is rowed, is refused;
## promotion/demotion on an unrowed trigger is
## refused; detail promised recoverable but lost
## on coarsening is lossy, never lossless. Fine,
## coarse, mixed, promoted, demoted, quantised,
## rounded, truncated, lossy and no-granularity
## never collapse; coarse never fine, rounded or
## truncated never exact, lossy never lossless,
## demoted never promoted, no-granularity never
## coarse. Unknown is never shown exact or safe.

const VERIFY_ROW := "VERIFY-63-01-F15-1-27-granularity"
const TEMPLATE_OWNER := "70.58"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["main_menu_mode_selection",
    "world_site_selection_lists",
    "embark_preparation",
    "pause_single_step_controls",
    "speed_frame_rate_settings",
    "save_load_quit_flows"]
const TRANSITIONS := ["coarsen", "refine",
    "quantise", "promote", "demote"]
const VARIANTS := ["fine", "coarse", "mixed",
    "promoted", "demoted", "quantised", "rounded",
    "truncated", "lossy", "no_granularity"]
const LEVELS := ["world", "region", "site",
    "local", "tile", "sub_tile", "part", "whole"]
const UNITS := ["one_world", "one_site",
    "one_tick", "one_frame", "one_menu_row"]
const SUBJECTS := ["world", "site", "fortress",
    "embark_party", "tick", "frame", "menu_entry"]
const ROUNDING := ["floor", "ceil", "nearest",
    "truncate"]
const REMAINDERS := ["carried", "discarded",
    "display_only", "held"]
const TRIGGERS := ["zoom", "arrival", "inspection",
    "combat", "embark", "distance", "departure",
    "abandonment", "history_compression"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "main_menu_mode_selection/quantise":
        "a menu entry is already one whole row interim: there is no fractional menu entry to quantise, so quantise is rowed only where a continuous quantity exists",
    "save_load_quit_flows/promote":
        "saving, loading and quitting move whole records interim: no detail is promoted by the flow itself, promotion needs a rowed inspection/arrival trigger elsewhere",
    "save_load_quit_flows/demote":
        "saving, loading and quitting move whole records interim: no detail is demoted by the flow itself, demotion needs a rowed departure/abandonment trigger elsewhere",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "granular subject stated (world, site, fortress, embark party, tick, frame or menu entry), interim"
                var level := "granularity level world/region/site/local/tile/sub-tile/part/whole stated, with modelled/counted/shown agreement stated, interim"
                var unit := "unit of account one world/one site/one tick/one frame/one menu row stated, interim"
                var quant := "quantisation/rounding rule floor/ceil/nearest/truncate, smallest quantum and remainder carried/discarded/display-only/held stated, never both kept and spent, interim"
                var threshold := "aggregation threshold stated: where fine subjects collapse into one coarse record, what splits them back, hysteretic or not, interim"
                var trigger := "promotion/demotion trigger zoom/arrival/inspection/combat/embark or distance/departure/abandonment/history-compression stated, explicit/automatic/side-effect, interim"
                var loss := "detail loss on coarsening stated with recoverability, interim"
                var invention := "detail invention on refinement stated: seeded/stable or re-rolled, never contradicting the coarse record, interim"
                var consistency := "cross-scale consistency stated: contained counts agree with the containing row, interim"
                var recording := "granularity recording stated: recorded or nowhere, where, surviving save/load and subject destruction, interim"
                if variant == "fine":
                    level = "fine level stated; modelled, counted and shown at the same fine level"
                elif variant == "coarse":
                    level = "coarse level stated; never presented fine"
                    loss = "detail surrendered on coarsening stated; coarse record holds no fine detail"
                elif variant == "mixed":
                    level = "mixed levels stated per subject part; distinct from promoted"
                elif variant == "promoted":
                    trigger = "promoted on a rowed trigger; detail returned stated"
                elif variant == "demoted":
                    trigger = "demoted on a rowed trigger; detail surrendered stated; never presented promoted"
                elif variant == "quantised":
                    quant = "quantised to the smallest quantum stated; remainder fate stated; distinct from rounded"
                elif variant == "rounded":
                    quant = "rounded by the stated rule; never presented exact; distinct from quantised and truncated"
                elif variant == "truncated":
                    quant = "truncated toward the stated bound; discarded remainder recorded; never presented exact or rounded"
                elif variant == "lossy":
                    loss = "lossy: detail lost on coarsening and not recoverable; never presented lossless; distinct from demoted"
                elif variant == "no_granularity":
                    level = "no granularity ruling: no level is modelled, counted or shown; distinct from coarse"
                    unit = "no unit of account"
                    quant = "no quantisation or rounding rule"
                    threshold = "no aggregation threshold"
                    trigger = "no promotion/demotion trigger"
                    loss = "no detail loss ruling"
                    invention = "no detail invention ruling"
                    consistency = "no cross-scale consistency ruling"
                    recording = "no granularity record: only the no-granularity row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "granular_subject": subject,
                    "granularity_level": level,
                    "unit_of_account": unit,
                    "quantisation_rounding": quant,
                    "aggregation_threshold": threshold,
                    "promotion_demotion_trigger": trigger,
                    "detail_loss": loss,
                    "detail_invention": invention,
                    "cross_scale_consistency": consistency,
                    "granularity_recording": recording,
                    "crossing_persistence": "save/load/transform/transfer preserve the tuple or print the recomputation point, re-judged on load, interim",
                    "distinction": "fine/coarse, mixed/promoted, demoted/lossy, quantised/rounded, truncated/rounded and no-granularity/coarse distinct, interim",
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
        level: String, unit: String,
        quantum: float, rounding: String,
        remainder: String, threshold: int,
        hysteresis: bool, promote_triggers: Array,
        demote_triggers: Array, loss_rule: String,
        invention_rule: String, recording: String,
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
    if not LEVELS.has(level):
        return {"ok": false, "reason": "unrowed level"}
    if not UNITS.has(unit):
        return {"ok": false, "reason": "unrowed unit of account"}
    if quantum <= 0.0:
        return {"ok": false,
            "reason": "smallest quantum must be positive"}
    if not ROUNDING.has(rounding):
        return {"ok": false, "reason": "unrowed rounding rule"}
    if not REMAINDERS.has(remainder):
        return {"ok": false, "reason": "unrowed remainder fate"}
    if threshold < 1:
        return {"ok": false,
            "reason": "aggregation threshold below one refused"}
    for t in promote_triggers:
        if not TRIGGERS.has(String(t)):
            return {"ok": false,
                "reason": "unrowed promotion trigger"}
    for t in demote_triggers:
        if not TRIGGERS.has(String(t)):
            return {"ok": false,
                "reason": "unrowed demotion trigger"}
    if not _named(loss_rule) or not _named(invention_rule) \
            or not _named(recording):
        return {"ok": false,
            "reason": "loss, invention and recording in words"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "subject_kind": subject_kind,
        "level": level, "unit": unit,
        "quantum": quantum, "rounding": rounding,
        "remainder": remainder, "threshold": threshold,
        "hysteresis": hysteresis,
        "promote_triggers": promote_triggers.duplicate(),
        "demote_triggers": demote_triggers.duplicate(),
        "loss_rule": loss_rule,
        "invention_rule": invention_rule,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "state": "fine", "members": [],
        "coarse_count": -1, "remainder_held": 0.0,
        "discarded_remainder": 0.0,
        "stable_detail": "", "events": [],
    }
    return {"ok": true, "state": "fine"}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func quantise(rid: String, value: float) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    var q: float = r["quantum"]
    var units := value / q
    var whole := 0.0
    match String(r["rounding"]):
        "floor":
            whole = floor(units)
        "ceil":
            whole = ceil(units)
        "nearest":
            whole = round(units)
        "truncate":
            whole = signf(units) * floor(absf(units))
    var result := whole * q
    var rem := value - result
    match String(r["remainder"]):
        "carried", "held":
            r["remainder_held"] = float(r["remainder_held"]) + rem
        "discarded":
            r["discarded_remainder"] = \
                float(r["discarded_remainder"]) + rem
        "display_only":
            pass
    r["state"] = "quantised" if String(r["rounding"]) != "truncate" \
        else "truncated"
    r["events"].append("quantise")
    return {"ok": true, "value": result, "remainder": rem,
        "state": r["state"],
        "exact": is_equal_approx(rem, 0.0)}


func single_step(rid: String, ticks: int) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if ticks != 1:
        return {"ok": false,
            "reason": "single-step advancing %d ticks refused as one step" % ticks}
    r["events"].append("single_step")
    return {"ok": true, "ticks": 1}


func collapse(rid: String, members: Array) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if members.size() < int(r["threshold"]):
        return {"ok": false,
            "reason": "below aggregation threshold: stays fine"}
    r["members"] = members.duplicate()
    r["coarse_count"] = members.size()
    r["state"] = "coarse"
    r["events"].append("collapse")
    return {"ok": true, "state": "coarse",
        "count": members.size()}


func split_back(rid: String,
        claimed_count: int) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["state"]) != "coarse":
        return {"ok": false, "reason": "not coarse"}
    if claimed_count != int(r["coarse_count"]):
        return {"ok": false,
            "reason": "contained count disagrees with containing row: inconsistent, never presented consistent"}
    var members: Array = r["members"].duplicate()
    r["members"] = []
    r["coarse_count"] = -1
    r["state"] = "fine"
    r["events"].append("split_back")
    return {"ok": true, "state": "fine",
        "members": members}


func promote(rid: String, trigger: String,
        detail: String, stable: bool) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not r["promote_triggers"].has(trigger):
        return {"ok": false,
            "reason": "promotion on unrowed trigger refused"}
    if not _named(detail):
        return {"ok": false, "reason": "unnamed refined detail"}
    var prior := String(r["stable_detail"])
    if prior != "" and prior != detail:
        return {"ok": false,
            "reason": "refined detail contradicting coarse record or re-rolled where stability rowed refused"}
    if stable:
        r["stable_detail"] = detail
    r["state"] = "promoted"
    r["events"].append("promote")
    return {"ok": true, "state": "promoted",
        "detail": detail}


func demote(rid: String, trigger: String,
        recoverable: bool,
        detail_retained: bool) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not r["demote_triggers"].has(trigger):
        return {"ok": false,
            "reason": "demotion on unrowed trigger refused"}
    if recoverable and not detail_retained:
        r["state"] = "lossy"
        r["events"].append("demote_lossy")
        return {"ok": true, "state": "lossy",
            "lossless": false}
    r["state"] = "demoted"
    r["events"].append("demote")
    return {"ok": true, "state": "demoted",
        "lossless": detail_retained}


func state_of(rid: String) -> String:
    var r := _rec(rid)
    return String(r.get("state", "unknown"))


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true)}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var r: Dictionary = incoming[rid]
        if not SURFACES.has(String(r.get("surface", ""))):
            return {"ok": false,
                "reason": "forged unrowed surface refused"}
        if not LEVELS.has(String(r.get("level", ""))):
            return {"ok": false,
                "reason": "forged unrowed level refused"}
        if float(r.get("quantum", 0.0)) <= 0.0:
            return {"ok": false,
                "reason": "forged non-positive quantum refused"}
        if String(r.get("state", "")) == "coarse" \
                and int(r.get("coarse_count", -1)) \
                != (r.get("members", []) as Array).size():
            return {"ok": false,
                "reason": "forged coarse count disagreeing with members refused"}
        if String(r.get("state", "")) == "lossy" \
                and bool(r.get("lossless", false)):
            return {"ok": false,
                "reason": "forged lossy presented lossless refused"}
    _records = incoming.duplicate(true)
    return {"ok": true, "count": _records.size()}
