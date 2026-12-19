extends RefCounted
## Prompt 19.62 sole owner: livestock boundary forms.
## Host 19.59 cited, restated none; neighbours
## 19.56/19.49/19.39/19.29 cited, not re-audited.
## Template owner 70.40 cited, never redefined;
## registers 140.25/444.22 by label only.
## Exact evidence: genuine 0.47.05 raws pin
## MILKABLE:...:20000 on 16 definitions,
## SHEARABLE_TISSUE_LAYER:LENGTH:300 on 4,
## TRAINABLE on 19 and STANDARD_GRAZER with no
## numeric grazer value; genuine interface.txt pins
## CIVZONE_PEN, CIVZONE_PEN_OPTIONS and
## CIVZONE_ANIMAL_TRAINING. No raw, interface or
## staged scene pins pasture or pen capacity,
## grazer saturation, trainer-load cap, readiness
## latch, hysteresis or overflow fate, and ref46
## animals surface shows no capacity, saturation
## or threshold marker, so none is invented on
## screen. Every threshold below is interim /
## project-chosen / non-classic, PARTIAL naming
## VERIFY-45.01-19-62-boundary.
const TEMPLATE_OWNER := "70.40"
const VERIFY_ID := "VERIFY-45.01-19-62-boundary"
const SURFACES: Array[String] = [
    "pasture_capacity", "pen_capacity",
    "grazer_density", "trainer_load",
    "milking_readiness", "shearing_readiness",
    "slaughter_eligibility",
    "training_eligibility"]
const FORMS: Array[String] = [
    "inclusive_edge", "exclusive_edge", "cliff",
    "gradient", "cap", "floor", "saturation",
    "hysteresis_dead_band"]
# surface -> boundary forms that cannot occur.
const IMPOSSIBLE := {
    "pasture_capacity": ["gradient",
        "hysteresis_dead_band"],
    "pen_capacity": ["gradient",
        "hysteresis_dead_band"],
    "grazer_density": ["inclusive_edge",
        "exclusive_edge"],
    "trainer_load": ["gradient", "saturation",
        "hysteresis_dead_band"],
    "milking_readiness": ["saturation"],
    "shearing_readiness": ["saturation"],
    "slaughter_eligibility": ["gradient",
        "saturation", "hysteresis_dead_band"],
    "training_eligibility": ["gradient",
        "saturation", "hysteresis_dead_band"],
}
# Interim thresholds: surface -> [value, unit].
# Shearing length 300 is the one raw-pinned number;
# its readiness reading is still interim.
const THRESHOLDS := {
    "pasture_capacity": ["C = floor(tiles / 4)",
        "animals per pasture"],
    "pen_capacity": ["C = floor(tiles / 2)",
        "animals per pen"],
    "grazer_density": ["1 grazer per 4 tiles; " +
        "recovery at 3 grazers per 16 tiles",
        "grazers per tile"],
    "trainer_load": ["3", "active trainees " +
        "per trainer"],
    "milking_readiness": ["100",
        "milk units accumulated"],
    "shearing_readiness": ["300",
        "tissue LENGTH (raw-pinned number)"],
    "slaughter_eligibility": ["365",
        "age days, tame livestock"],
    "training_eligibility": ["365",
        "age days, TRAINABLE species"],
}
const HAZARDS: Array[String] = [
    "capacity_admitting_one_past_the_edge: " +
        "repaired interim; exactly at capacity " +
        "the edge animal is admitted and fills " +
        "the pasture or pen, one past capacity " +
        "is refused and left unassigned with a " +
        "visible reason, never assigned by " +
        "displacing another animal and never " +
        "wrapping the headcount",
    "saturation_wrapping_or_discarding: " +
        "repaired interim; grazer saturation " +
        "never wraps a count, silently discards " +
        "an animal or unassigns one, intake " +
        "falls by gradient steps and the " +
        "starving cliff is rowed at intake " +
        "below 50 percent",
    "recovery_at_a_different_threshold: " +
        "repaired interim; grazing is lost " +
        "above 1 grazer per 4 tiles and " +
        "recovered only at or below 3 grazers " +
        "per 16 tiles, a named hysteresis dead " +
        "band with both crossing values rowed, " +
        "never an unrowed difference",
    "readiness_flipping_at_unrowed_value: " +
        "repaired interim; milking, shearing, " +
        "slaughter and training flip exactly " +
        "at their rowed thresholds, readiness " +
        "latches once reached until the act " +
        "consumes it, and no queue past a " +
        "trainer cap silently drops an animal",
]
const LOSS_EVENTS: Array[String] = [
    "death", "sale", "reassignment",
    "pen_deletion", "trainer_loss"]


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
        "subject_host": "19.59 cited restated none",
        "surface": surface,
        "boundary_form": form,
        "subject_value_class": _class(surface),
        "animal_identity": "animal by stable id",
        "pasture_identity": _pasture_id(surface),
        "pen_identity": _pen_id(surface),
        "trainer_identity": _trainer_id(surface),
        "edge_tile_identity": _edge_id(surface),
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
            "preserve assigned counts, saturated " +
            "and latched readiness and dead-band " +
            "state as-of the saved moment without " +
            "admitting an extra animal or " +
            "resetting grazing",
        "feedback_surface": _feedback(surface),
        "impossible": impossible,
        "verify_id": VERIFY_ID,
        "interim_label": "interim candidate " +
            "project-chosen non-classic; PARTIAL " +
            "naming template owner 70.40",
    }


static func _class(surface: String) -> String:
    match surface:
        "pasture_capacity", "pen_capacity":
            return "discrete headcount capacity"
        "grazer_density":
            return "forage density ratio"
        "trainer_load":
            return "discrete queue load"
        "milking_readiness", "shearing_readiness":
            return "accumulated readiness value"
        _:
            return "boolean eligibility gate"


static func _pasture_id(surface: String) -> String:
    if surface in ["pasture_capacity",
            "grazer_density"]:
        return "pasture by stable id"
    return "no pasture identity on this surface"


static func _pen_id(surface: String) -> String:
    if surface in ["pen_capacity",
            "pasture_capacity", "grazer_density"]:
        return "pen or pasture by stable id"
    return "no pen identity on this surface"


static func _trainer_id(surface: String) -> String:
    if surface in ["trainer_load",
            "training_eligibility"]:
        return "trainer dwarf by stable id"
    return "no trainer identity on this surface"


static func _edge_id(surface: String) -> String:
    if surface in ["pasture_capacity",
            "pen_capacity", "grazer_density"]:
        return "edge tile by coordinates; its " + \
            "forage belongs to its owning pen"
    return "no edge tile on this surface"


static func _below(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no behaviour: impossible " + \
            "combination, printed not merged"
    match surface:
        "pasture_capacity", "pen_capacity":
            return "below capacity: animal " + \
                "admitted and assigned"
        "grazer_density":
            return "below saturation: intake " + \
                "100 percent, fed"
        "trainer_load":
            return "below cap: trainee active " + \
                "under the trainer"
        "milking_readiness", "shearing_readiness":
            return "one unit below threshold: " + \
                "not ready, no act offered"
        _:
            return "one unit below threshold: " + \
                "not eligible, order refused"


static func _at(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no behaviour: impossible " + \
            "combination, printed not merged"
    match surface:
        "pasture_capacity", "pen_capacity":
            return "exactly at capacity: edge " + \
                "animal admitted, pasture or pen " + \
                "full, inclusive edge"
        "grazer_density":
            return "exactly at saturation " + \
                "density: intake 100 percent, " + \
                "still fed, edge owned by the " + \
                "fed side"
        "trainer_load":
            return "exactly at cap: last trainee " + \
                "active, trainer full"
        "milking_readiness", "shearing_readiness":
            return "exactly at threshold: ready, " + \
                "inclusive edge, readiness latches"
        _:
            return "exactly at threshold: " + \
                "eligible, inclusive edge"


static func _above(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no behaviour: impossible " + \
            "combination, printed not merged"
    match surface:
        "pasture_capacity", "pen_capacity":
            return "one past capacity: refused, " + \
                "left unassigned with visible " + \
                "reason full, no animal displaced"
        "grazer_density":
            return "above saturation: intake " + \
                "falls by gradient steps, hungry " + \
                "at 50 to 99 percent, starving " + \
                "cliff below 50 percent"
        "trainer_load":
            return "one past cap: animal waits " + \
                "queued in order, never silently " + \
                "dropped and never refused away"
        "milking_readiness", "shearing_readiness":
            return "one unit above threshold: " + \
                "ready and latched until the act " + \
                "consumes it"
        _:
            return "one unit above threshold: " + \
                "eligible, no further change"


static func _approach(surface: String,
        form: String, from_below: bool) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no approach: impossible " + \
            "combination from either side"
    if surface == "grazer_density":
        if from_below:
            return "adding grazers: fed up to " + \
                "1 per 4 tiles, saturated above"
        return "removing grazers: saturated " + \
            "until at or below 3 per 16 tiles, " + \
            "hysteresis dead band between the " + \
            "two crossing values"
    if from_below:
        return "approached from below: flips " + \
            "exactly at the rowed threshold"
    return "approached from above: same " + \
        "crossing value, no hysteresis on " + \
        "this surface, stated in words"


static func _ownership(surface: String) -> String:
    if surface in ["pasture_capacity",
            "pen_capacity", "grazer_density"]:
        return "every edge tile and its forage " + \
            "owned by exactly one pen, first " + \
            "claim wins; overlapping pens never " + \
            "double-count forage or capacity; " + \
            "unclaimed tiles are unowned in words"
    return "no edge tile; the animal owns its " + \
        "readiness or eligibility value"


static func _overflow(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no overflow: impossible " + \
            "combination, nothing discarded " + \
            "or wrapped"
    match surface:
        "pasture_capacity", "pen_capacity":
            return "overflow refusal: excess " + \
                "animal unassigned with reason, " + \
                "no wraparound, no truncation, " + \
                "no discarded quantity"
        "grazer_density":
            return "overflow saturation: intake " + \
                "gradient absorbs the excess, no " + \
                "animal discarded or unassigned"
        "trainer_load":
            return "overflow waits queued in " + \
                "order; no wraparound, truncation " + \
                "or silent drop"
        _:
            return "no overflow on this surface " + \
                "in words; excess value carries " + \
                "without wrapping"


static func _rounding(surface: String) -> String:
    match surface:
        "pasture_capacity":
            return "capacity floors tiles / 4; " + \
                "remainder tiles add no slot"
        "pen_capacity":
            return "capacity floors tiles / 2; " + \
                "remainder tile adds no slot"
        "grazer_density":
            return "intake percent floors; " + \
                "density compared as exact ratio, " + \
                "never rounded before comparison"
        _:
            return "no rounding in words; values " + \
                "compared as whole units"


static func _feedback(surface: String) -> String:
    match surface:
        "pasture_capacity", "pen_capacity":
            return "full pasture or pen and the " + \
                "refused animal with reason full " + \
                "are the rowed surface; no " + \
                "invented warning"
        "grazer_density":
            return "fed, hungry and starving " + \
                "animals are the rowed surface; " + \
                "no saturation percentage shown"
        "trainer_load":
            return "active and queued trainees " + \
                "in order are the rowed surface"
        "milking_readiness":
            return "milkable animals are the " + \
                "rowed surface; no readiness " + \
                "number shown"
        "shearing_readiness":
            return "shearable animals are the " + \
                "rowed surface; no length shown"
        _:
            return "eligible animals are the " + \
                "rowed surface; interim " + \
                "threshold never shown as classic"


# --- mechanical boundary model (interim) ---

static func capacity(surface: String,
        tiles: int) -> int:
    if surface == "pen_capacity":
        return tiles / 2
    return tiles / 4


static func admit(cap: int, assigned: Array,
        animal_id: int) -> Dictionary:
    var out: Array = assigned.duplicate()
    if out.has(animal_id):
        return {"ok": false, "assigned": out,
            "reason": "already_assigned",
            "count": out.size(),
            "full": out.size() >= cap}
    if out.size() >= cap:
        return {"ok": false, "assigned": out,
            "reason": "full_left_unassigned",
            "count": out.size(), "full": true}
    out.append(animal_id)
    return {"ok": true, "assigned": out,
        "reason": "admitted", "count": out.size(),
        "full": out.size() >= cap}


static func grazing(tiles: int, grazers: int,
        was_saturated: bool) -> Dictionary:
    # Support: 1 grazer per 4 tiles. Loss above
    # support; recovery at or below 3/16 density.
    var support := float(tiles) / 4.0
    var recovery := float(tiles) * 3.0 / 16.0
    var saturated := was_saturated
    if float(grazers) > support:
        saturated = true
    elif float(grazers) <= recovery:
        saturated = false
    var intake := 100
    if grazers > 0:
        intake = mini(100,
            int(100.0 * support / float(grazers)))
    var state := "fed"
    if intake < 50:
        state = "starving"
    elif intake < 100 or saturated:
        state = "hungry"
    return {"intake_percent": intake,
        "state": state, "saturated": saturated,
        "loss_crossing_grazers":
            int(floor(support)) + 1,
        "recovery_crossing_grazers":
            int(floor(recovery)),
        "grazers": grazers, "tiles": tiles}


static func trainer_enqueue(cap: int,
        active: Array, queue: Array,
        animal_id: int) -> Dictionary:
    var a: Array = active.duplicate()
    var q: Array = queue.duplicate()
    if a.has(animal_id) or q.has(animal_id):
        return {"ok": false, "active": a,
            "queue": q, "reason": "duplicate"}
    if a.size() < cap:
        a.append(animal_id)
        return {"ok": true, "active": a,
            "queue": q, "reason": "active"}
    q.append(animal_id)
    return {"ok": true, "active": a, "queue": q,
        "reason": "queued_waiting"}


static func trainer_complete(active: Array,
        queue: Array, animal_id: int) -> Dictionary:
    var a: Array = active.duplicate()
    var q: Array = queue.duplicate()
    a.erase(animal_id)
    var promoted := -1
    if not q.is_empty():
        promoted = int(q[0])
        q.remove_at(0)
        a.append(promoted)
    return {"active": a, "queue": q,
        "promoted": promoted}


static func readiness(kind: String, value: int,
        was_ready: bool,
        consumed: bool = false) -> Dictionary:
    var threshold := 100
    if kind == "shearing_readiness":
        threshold = 300
    if consumed:
        return {"ready": false, "value": 0,
            "threshold": threshold,
            "reason": "consumed_by_act"}
    var ready := value >= threshold or was_ready
    return {"ready": ready, "value": value,
        "threshold": threshold,
        "reason": "latched" if was_ready and \
            value < threshold else \
            ("at_or_above" if ready else "below")}


static func eligibility(kind: String,
        age_days: int) -> Dictionary:
    var threshold := 365
    return {"eligible": age_days >= threshold,
        "threshold": threshold, "kind": kind,
        "reason": "at_or_above" if \
            age_days >= threshold else "below"}


static func edge_ownership(pens: Array) -> Dictionary:
    # pens: [{id, tiles: [tile_key, ...]}]
    # First claim owns the tile and its forage.
    var owners := {}
    var shared: Array = []
    for pen in pens:
        for tile in pen["tiles"]:
            if owners.has(tile):
                if not shared.has(tile):
                    shared.append(tile)
            else:
                owners[tile] = int(pen["id"])
    return {"owners": owners,
        "shared_tiles": shared,
        "forage_tiles_counted_once": owners.size()}


static func apply_loss(state: Dictionary,
        event: String, animal_id: int) -> Dictionary:
    var s: Dictionary = state.duplicate(true)
    var assigned: Array = s.get("assigned", [])
    var active: Array = s.get("active", [])
    var queue: Array = s.get("queue", [])
    var unassigned: Array = s.get("unassigned", [])
    match event:
        "death", "sale", "reassignment":
            assigned.erase(animal_id)
            active.erase(animal_id)
            queue.erase(animal_id)
            if event == "reassignment":
                unassigned.append(animal_id)
        "pen_deletion":
            for id in assigned:
                unassigned.append(id)
            assigned = []
        "trainer_loss":
            # Active trainees wait at the queue
            # front in order; none dropped.
            var waiting: Array = active.duplicate()
            waiting.append_array(queue)
            queue = waiting
            active = []
        _:
            return {"ok": false, "state": s,
                "reason": "unknown_event"}
    s["assigned"] = assigned
    s["active"] = active
    s["queue"] = queue
    s["unassigned"] = unassigned
    return {"ok": true, "state": s,
        "reason": event}


static func persist(state: Dictionary) -> Dictionary:
    return JSON.parse_string(
        JSON.stringify(state))


static func restore(saved: Dictionary,
        cap: int) -> Dictionary:
    var assigned: Array = saved.get("assigned", [])
    if assigned.size() > cap:
        return {"ok": false,
            "reason": "saved_count_past_capacity"}
    return {"ok": true, "state": saved.duplicate(true),
        "reason": "restored_as_saved"}
