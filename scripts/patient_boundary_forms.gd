extends RefCounted
## Prompt 19.63 sole owner: patient boundary forms.
## Host 19.60 cited, restated none; neighbours
## 19.57/19.54/19.51/19.48/19.46/19.43/19.40
## cited, not re-audited. Template owner 70.40
## cited, never redefined; registers
## 140.25/444.22 by label only.
## Exact evidence: genuine 0.47.05 interface.txt
## pins A_STATUS_HEALTH, UNITVIEW_HEALTH,
## D_STATUS_OVERALL_HEALTH_RECENTER,
## CIVZONE_HOSPITAL and CIVZONE_HOSPITAL_OPTIONS;
## genuine raws define BLOOD material assignment
## with no numeric blood, pain, wound-severity,
## diagnosis, surgery, traction, rest, recovery
## or hospital-capacity threshold. The 19.4
## health surface shows patients and supplies
## with no threshold, capacity or hysteresis
## marker, so none is invented on screen. Every
## threshold below is interim / project-chosen /
## non-classic, PARTIAL naming
## VERIFY-45.02-19-63-boundary.
const TEMPLATE_OWNER := "70.40"
const VERIFY_ID := "VERIFY-45.02-19-63-boundary"
const SURFACES: Array[String] = [
    "wound_severity", "blood_level",
    "pain_level", "diagnosis_eligibility",
    "surgery_eligibility", "traction_eligibility",
    "hospital_bed_capacity",
    "hospital_zone_capacity", "rest_entry",
    "recovery_exit"]
const FORMS: Array[String] = [
    "inclusive_edge", "exclusive_edge", "cliff",
    "gradient", "cap", "floor", "saturation",
    "overflow_refusal", "hysteresis_dead_band"]
const IMPOSSIBLE := {
    "wound_severity": ["overflow_refusal"],
    "blood_level": ["overflow_refusal",
        "hysteresis_dead_band"],
    "pain_level": ["overflow_refusal"],
    "diagnosis_eligibility": ["gradient",
        "saturation", "overflow_refusal",
        "hysteresis_dead_band"],
    "surgery_eligibility": ["gradient",
        "saturation", "overflow_refusal"],
    "traction_eligibility": ["gradient",
        "saturation", "overflow_refusal"],
    "hospital_bed_capacity": ["exclusive_edge",
        "gradient", "hysteresis_dead_band"],
    "hospital_zone_capacity": ["exclusive_edge",
        "gradient", "hysteresis_dead_band"],
    "rest_entry": ["cap", "floor", "saturation",
        "overflow_refusal"],
    "recovery_exit": ["cap", "saturation",
        "overflow_refusal"],
}
# Interim thresholds: surface -> [value, unit].
const THRESHOLDS := {
    "wound_severity": ["60 of 0..100",
        "severity units, critical edge"],
    "blood_level": ["25 of 0..100",
        "percent blood remaining, critical edge;" +
        " death cliff at 0"],
    "pain_level": ["50 of 0..100",
        "pain units, rest edge"],
    "diagnosis_eligibility": ["10",
        "severity units"],
    "surgery_eligibility": ["60",
        "severity units"],
    "traction_eligibility": ["50",
        "severity units, exit at or below 35"],
    "hospital_bed_capacity": ["C = bed count",
        "patients per hospital bed set"],
    "hospital_zone_capacity": [
        "C = floor(tiles / 4)",
        "patients per hospital zone"],
    "rest_entry": ["pain 50 or severity 40",
        "pain / severity units"],
    "recovery_exit": ["severity 20 and pain 30",
        "severity / pain units, both at or below"],
}
const NUMERIC := {
    "wound_severity": 60, "blood_level": 25,
    "pain_level": 50, "diagnosis_eligibility": 10,
    "surgery_eligibility": 60,
    "traction_eligibility": 50, "rest_entry": 50,
    "recovery_exit": 20,
}
const HAZARDS: Array[String] = [
    "exact_threshold_treated_or_dying_contrary: " +
        "repaired interim; diagnosis, surgery, " +
        "traction and rest flip inclusively " +
        "exactly at their rowed values, blood " +
        "death is a cliff at exactly 0 and not " +
        "at 1, and no patient one unit either " +
        "side is merged with the edge patient",
    "hospital_overflow_silently_dropping: " +
        "repaired interim; exactly at bed or " +
        "zone capacity the edge patient is " +
        "admitted and fills it, one past waits " +
        "queued in order with the reason named, " +
        "never displaced, dropped, wrapped or " +
        "truncated, and the discarded quantity " +
        "is zero in words",
    "entry_exit_thresholds_conflated: " +
        "repaired interim; rest enters at pain " +
        "50 or severity 40 and exits only at " +
        "pain at or below 30 with severity at " +
        "or below 20, traction enters at 50 " +
        "and exits at or below 35, named " +
        "hysteresis dead bands with both " +
        "crossing values rowed so neither " +
        "flaps at a single value",
    "severity_rounding_flipping_a_cliff: " +
        "repaired interim; severity, pain and " +
        "blood percent compare as whole units " +
        "floored before comparison, ratios " +
        "compare exactly by cross-multiplication " +
        "and are never rounded first, so a " +
        "displayed percentage cannot flip a " +
        "treatment or death cliff",
]
const LOSS_EVENTS: Array[String] = [
    "discharge", "death", "treater_loss",
    "zone_deletion"]


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for form in FORMS:
            rows.append(_row(surface, form))
    return rows


static func _row(surface: String,
        form: String) -> Dictionary:
    var impossible := ""
    if IMPOSSIBLE[surface].has(form):
        impossible = "impossible: " + form + \
            " cannot occur on " + surface
    var t: Array = THRESHOLDS[surface]
    return {
        "subject_host": "19.60 cited restated none",
        "surface": surface,
        "boundary_form": form,
        "subject_value_class": _class(surface),
        "patient_identity": "patient by stable id",
        "wound_identity": _wound_id(surface),
        "body_part_identity": _part_id(surface),
        "bed_identity": _bed_id(surface),
        "zone_identity": _zone_id(surface),
        "threshold_value": str(t[0]),
        "threshold_unit": str(t[1]),
        "behaviour_below": _below(surface, form),
        "behaviour_exactly_at": _at(surface, form),
        "behaviour_above": _above(surface, form),
        "approach_from_below": _approach(
            surface, form, true),
        "approach_from_above": _approach(
            surface, form, false),
        "edge_ownership": _ownership(surface),
        "overflow_fate": _overflow(surface, form),
        "rounding": _rounding(surface),
        "persistence_save_load_retire_mode":
            "save, load, retire and mode transfer " +
            "preserve severity, blood, pain, " +
            "latched treatment and rest state, " +
            "dead-band position and bed and zone " +
            "counts as-of the saved moment " +
            "without healing, worsening or " +
            "evicting a patient across a threshold",
        "feedback_surface": _feedback(surface),
        "impossible": impossible,
        "verify_id": VERIFY_ID,
        "interim_label": "interim candidate " +
            "project-chosen non-classic; PARTIAL " +
            "naming template owner 70.40",
    }


static func _class(surface: String) -> String:
    match surface:
        "wound_severity", "pain_level":
            return "bounded severity value"
        "blood_level":
            return "bounded percentage remaining"
        "hospital_bed_capacity", \
                "hospital_zone_capacity":
            return "discrete headcount capacity"
        "rest_entry", "recovery_exit":
            return "latched state gate"
        _:
            return "boolean eligibility gate"


static func _wound_id(surface: String) -> String:
    if surface in ["hospital_bed_capacity",
            "hospital_zone_capacity"]:
        return "no wound identity on this surface"
    return "wound by stable id"


static func _part_id(surface: String) -> String:
    if surface in ["wound_severity",
            "surgery_eligibility",
            "traction_eligibility"]:
        return "body part by stable id"
    return "no body part identity on this surface"


static func _bed_id(surface: String) -> String:
    if surface == "hospital_bed_capacity":
        return "bed by stable id; edge bed named"
    return "no bed identity on this surface"


static func _zone_id(surface: String) -> String:
    if surface in ["hospital_bed_capacity",
            "hospital_zone_capacity"]:
        return "hospital zone by stable id; " + \
            "edge zone tile by coordinates"
    return "no zone identity on this surface"


static func _below(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no behaviour: impossible " + \
            "combination, printed not merged"
    match surface:
        "wound_severity":
            return "one unit below 60: serious, " + \
                "not critical, urgency gradient " + \
                "one step lower"
        "blood_level":
            return "one unit below 25 percent: " + \
                "critical; at 1 percent still " + \
                "alive, death cliff only at 0"
        "pain_level":
            return "one unit below 50: no rest " + \
                "entry from pain alone"
        "diagnosis_eligibility", \
                "surgery_eligibility", \
                "traction_eligibility":
            return "one unit below threshold: " + \
                "not eligible, order refused"
        "hospital_bed_capacity", \
                "hospital_zone_capacity":
            return "below capacity: patient " + \
                "admitted to bed or zone place"
        "rest_entry":
            return "below both entry values: " + \
                "patient does not enter rest"
        _:
            return "severity below 20 with pain " + \
                "at or below 30: recovered, " + \
                "rest exits"


static func _at(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no behaviour: impossible " + \
            "combination, printed not merged"
    match surface:
        "wound_severity":
            return "exactly 60: critical, " + \
                "inclusive edge owned by the " + \
                "critical side"
        "blood_level":
            return "exactly 25 percent: " + \
                "critical, inclusive edge; " + \
                "exactly 0: dead, cliff"
        "pain_level":
            return "exactly 50: rest entry, " + \
                "inclusive edge"
        "diagnosis_eligibility", \
                "surgery_eligibility", \
                "traction_eligibility":
            return "exactly at threshold: " + \
                "eligible, inclusive edge"
        "hospital_bed_capacity", \
                "hospital_zone_capacity":
            return "exactly at capacity: edge " + \
                "patient admitted, bed set or " + \
                "zone full, inclusive edge"
        "rest_entry":
            return "exactly at pain 50 or " + \
                "severity 40: enters rest, " + \
                "inclusive edge, state latches"
        _:
            return "exactly severity 20 and " + \
                "pain 30: recovered, inclusive " + \
                "exit edge"


static func _above(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no behaviour: impossible " + \
            "combination, printed not merged"
    match surface:
        "wound_severity":
            return "one unit above 60: critical, " + \
                "urgency gradient one step " + \
                "higher, saturates at 100"
        "blood_level":
            return "one unit above 25 percent: " + \
                "weakened gradient, not " + \
                "critical; saturates at 100"
        "pain_level":
            return "one unit above 50: rest " + \
                "entry, saturates at 100"
        "diagnosis_eligibility", \
                "surgery_eligibility", \
                "traction_eligibility":
            return "one unit above threshold: " + \
                "eligible, no further change"
        "hospital_bed_capacity", \
                "hospital_zone_capacity":
            return "one past capacity: waits " + \
                "queued in order with reason " + \
                "full, nobody displaced or dropped"
        "rest_entry":
            return "above either entry value: " + \
                "resting and latched until the " + \
                "recovery exit values are met"
        _:
            return "one unit above either exit " + \
                "value: still resting, recovery " + \
                "not exited"


static func _approach(surface: String,
        form: String, from_below: bool) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no approach: impossible " + \
            "combination from either side"
    if surface in ["rest_entry", "recovery_exit",
            "pain_level"]:
        if from_below:
            return "worsening: rest enters at " + \
                "pain 50 or severity 40"
        return "healing: rest exits only at " + \
            "pain at or below 30 with severity " + \
            "at or below 20, hysteresis dead " + \
            "band between the crossing values"
    if surface == "traction_eligibility":
        if from_below:
            return "worsening: traction eligible " + \
                "at severity 50"
        return "healing: traction latched until " + \
            "severity at or below 35, dead band " + \
            "36..49"
    if from_below:
        return "approached by worsening: flips " + \
            "exactly at the rowed threshold"
    return "approached by healing: same " + \
        "crossing value, no hysteresis on " + \
        "this surface, stated in words"


static func _ownership(surface: String) -> String:
    if surface in ["hospital_bed_capacity",
            "hospital_zone_capacity"]:
        return "edge bed and edge zone tile " + \
            "owned by exactly one patient, " + \
            "first claim wins; overlapping " + \
            "zones never double-count a place; " + \
            "unclaimed places unowned in words"
    return "no edge place; the patient owns " + \
        "its severity, blood and pain values"


static func _overflow(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no overflow: impossible " + \
            "combination, nothing discarded " + \
            "or wrapped"
    match surface:
        "hospital_bed_capacity", \
                "hospital_zone_capacity":
            return "overflow waits queued in " + \
                "order with reason full; no " + \
                "wraparound, truncation, " + \
                "displacement or silent drop; " + \
                "discarded quantity zero"
        "wound_severity", "blood_level", \
                "pain_level":
            return "overflow saturates at the " + \
                "0..100 bounds; excess discarded " + \
                "quantity is the amount past the " + \
                "bound, never wrapped"
        _:
            return "no overflow on this surface " + \
                "in words; excess value carries " + \
                "without wrapping"


static func _rounding(surface: String) -> String:
    match surface:
        "blood_level":
            return "blood percent floors to a " + \
                "whole percent before comparison; " + \
                "ratios compare exactly by " + \
                "cross-multiplication"
        "hospital_zone_capacity":
            return "capacity floors tiles / 4; " + \
                "remainder tiles add no place"
        "hospital_bed_capacity":
            return "no rounding in words; beds " + \
                "count whole"
        _:
            return "severity and pain compare " + \
                "as whole units floored before " + \
                "comparison; no percentage shown"


static func _feedback(surface: String) -> String:
    match surface:
        "hospital_bed_capacity", \
                "hospital_zone_capacity":
            return "full hospital and queued " + \
                "patient with reason full are " + \
                "the rowed surface; no invented " + \
                "capacity warning"
        "diagnosis_eligibility":
            return "patients listed for diagnosis " + \
                "are the rowed surface; no " + \
                "severity number shown"
        "surgery_eligibility", \
                "traction_eligibility":
            return "ordered treatment columns " + \
                "are the rowed surface; interim " + \
                "threshold never shown as classic"
        "rest_entry", "recovery_exit":
            return "resting and recovered " + \
                "patients are the rowed surface; " + \
                "no dead-band marker shown"
        _:
            return "patient condition in its " + \
                "rowed form only; no invented " + \
                "threshold warning"


# --- mechanical boundary model (interim) ---

static func classify(surface: String,
        value: int) -> Dictionary:
    if not NUMERIC.has(surface):
        return {"ok": false, "surface": surface,
            "reason": "unknown_surface"}
    var thr := int(NUMERIC[surface])
    var active := false
    if surface in ["blood_level",
            "recovery_exit"]:
        active = value <= thr
    else:
        active = value >= thr
    var side := "exactly_at"
    if value < thr:
        side = "below"
    elif value > thr:
        side = "above"
    return {"ok": true, "surface": surface,
        "value": value, "threshold": thr,
        "side": side, "active": active,
        "eligible": active}


static func severity_band(value: int) -> Dictionary:
    var v := clampi(value, 0, 100)
    var band := "none"
    if v >= 60:
        band = "critical"
    elif v >= 40:
        band = "serious"
    elif v >= 10:
        band = "moderate"
    elif v >= 1:
        band = "minor"
    return {"severity": v, "band": band,
        "urgency_percent": v,
        "saturated": value > 100,
        "discarded": maxi(0, value - 100) +
            maxi(0, -value)}


static func blood_state(percent: int) -> Dictionary:
    var v := clampi(percent, 0, 100)
    var state := "stable"
    if v == 0:
        state = "dead"
    elif v <= 25:
        state = "critical"
    elif v <= 50:
        state = "weakened"
    return {"percent": v, "state": state,
        "alive": v > 0,
        "discarded": maxi(0, percent - 100) +
            maxi(0, -percent)}


static func percent_floor(part: int,
        whole: int) -> int:
    if whole <= 0:
        return 0
    return int(floor(100.0 * float(part) /
        float(whole)))


static func rest_state(pain: int, severity: int,
        was_resting: bool) -> Dictionary:
    var resting := was_resting
    if pain >= 50 or severity >= 40:
        resting = true
    elif pain <= 30 and severity <= 20:
        resting = false
    return {"resting": resting, "pain": pain,
        "severity": severity,
        "entry": "pain>=50 or severity>=40",
        "exit": "pain<=30 and severity<=20",
        "in_dead_band": resting and pain < 50 and
            severity < 40}


static func traction_state(severity: int,
        was_in_traction: bool) -> Dictionary:
    var active := was_in_traction
    if severity >= 50:
        active = true
    elif severity <= 35:
        active = false
    return {"traction": active,
        "severity": severity, "entry": 50,
        "exit": 35,
        "in_dead_band": active and
            severity < 50}


static func zone_capacity(tiles: int) -> int:
    return tiles / 4


static func admit(cap: int, assigned: Array,
        queue: Array, patient_id: int) -> Dictionary:
    var a: Array = assigned.duplicate()
    var q: Array = queue.duplicate()
    if a.has(patient_id) or q.has(patient_id):
        return {"ok": false, "assigned": a,
            "queue": q, "reason": "duplicate",
            "count": a.size(),
            "full": a.size() >= cap}
    if a.size() < cap:
        a.append(patient_id)
        return {"ok": true, "assigned": a,
            "queue": q, "reason": "admitted",
            "count": a.size(),
            "full": a.size() >= cap}
    q.append(patient_id)
    return {"ok": true, "assigned": a,
        "queue": q, "reason": "queued_full",
        "count": a.size(), "full": true,
        "discarded": 0}


static func discharge(assigned: Array, queue: Array,
        patient_id: int) -> Dictionary:
    var a: Array = assigned.duplicate()
    var q: Array = queue.duplicate()
    a.erase(patient_id)
    q.erase(patient_id)
    var promoted := -1
    if not q.is_empty():
        promoted = int(q[0])
        q.remove_at(0)
        a.append(promoted)
    return {"assigned": a, "queue": q,
        "promoted": promoted}


static func edge_ownership(zones: Array) -> Dictionary:
    var owners := {}
    var shared: Array = []
    for zone in zones:
        for tile in zone["tiles"]:
            if owners.has(tile):
                if not shared.has(tile):
                    shared.append(tile)
            else:
                owners[tile] = int(zone["id"])
    return {"owners": owners,
        "shared_tiles": shared,
        "places_counted_once": owners.size()}


static func apply_loss(state: Dictionary,
        event: String, patient_id: int) -> Dictionary:
    var s: Dictionary = state.duplicate(true)
    var assigned: Array = s.get("assigned", [])
    var queue: Array = s.get("queue", [])
    var resting: Array = s.get("resting", [])
    var unassigned: Array = s.get("unassigned", [])
    match event:
        "discharge", "death":
            assigned.erase(patient_id)
            queue.erase(patient_id)
            resting.erase(patient_id)
            if not queue.is_empty() and \
                    assigned.size() < int(
                    s.get("capacity", 999999)):
                assigned.append(queue[0])
                queue.remove_at(0)
        "treater_loss":
            # Patients keep beds and rest state;
            # treatment waits, nobody evicted.
            s["treater"] = -1
        "zone_deletion":
            for id in assigned:
                unassigned.append(id)
            assigned = []
        _:
            return {"ok": false, "state": s,
                "reason": "unknown_event"}
    s["assigned"] = assigned
    s["queue"] = queue
    s["resting"] = resting
    s["unassigned"] = unassigned
    return {"ok": true, "state": s,
        "reason": event}


static func persist(state: Dictionary) -> Dictionary:
    return JSON.parse_string(JSON.stringify(state))


static func restore(saved: Dictionary,
        cap: int) -> Dictionary:
    var assigned: Array = saved.get("assigned", [])
    if assigned.size() > cap:
        return {"ok": false,
            "reason": "saved_count_past_capacity"}
    return {"ok": true,
        "state": saved.duplicate(true),
        "reason": "restored_as_saved"}
