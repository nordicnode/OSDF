extends RefCounted
## Prompt 19.56 sole owner: livestock absence forms.
## Host 19.50 cited, restated none; neighbours
## 19.49/19.53 and implemented 8.8 cited, not
## re-audited. Template owner 70.38 cited, never
## redefined; registers 140.23/444.20 by label only.
## Exact evidence: genuine interface.txt pins animal
## order keys (19.39 PET_BUTCHER/PET_GELD/training)
## and ref46 animals surface shows per-animal rows
## with owner labels (Unavailable red, cats
## Uninterested grey, owner blue) and no empty-pen,
## zero-match, ownerless or trainerless marker, so
## none is invented on screen. No staged genuine
## scene pins empty assignment persistence, zero-match
## order fate, or ownerless/trainerless wording, so
## every rule below is interim / project-chosen /
## non-classic, PARTIAL naming
## VERIFY-43.01-19-56-absence.
const TEMPLATE_OWNER := "70.38"
const VERIFY_ID := "VERIFY-43.01-19-56-absence"
const SURFACES: Array[String] = [
    "pen_assignment", "pasture_assignment",
    "bulk_slaughter", "bulk_milking",
    "bulk_shearing", "pet_list", "trainer_list"]
const FORMS: Array[String] = [
    "present_but_empty", "zero_eligible",
    "ownerless", "trainerless",
    "missing_or_dead_member", "never_assigned"]
# surface -> absence forms that cannot occur for it.
const IMPOSSIBLE := {
    "pen_assignment": ["ownerless", "trainerless"],
    "pasture_assignment": ["ownerless", "trainerless"],
    "bulk_slaughter": ["present_but_empty",
        "ownerless", "trainerless", "never_assigned"],
    "bulk_milking": ["present_but_empty",
        "ownerless", "trainerless", "never_assigned"],
    "bulk_shearing": ["present_but_empty",
        "ownerless", "trainerless", "never_assigned"],
    "pet_list": ["trainerless", "never_assigned"],
    "trainer_list": ["ownerless"],
}
const HAZARDS: Array[String] = [
    "empty_pen_auto_filling: repaired interim; an " + \
        "empty pen or pasture never auto-fills, " + \
        "hauling into it is permitted only for its " + \
        "assigned species and only by explicit " + \
        "assignment, never by proximity or default",
    "zero_match_order_defaulting_to_arbitrary_" + \
        "animal: repaired interim; a zero-match bulk " + \
        "order waits and re-checks only on a named " + \
        "eligibility event (birth, maturation, " + \
        "adoption, arrival, recovery), never " + \
        "defaults to any animal, another species or " + \
        "the nearest eligible-looking creature",
    "ownerless_missing_never_assigned_rendering_" + \
        "identically: repaired interim; ownerless, " + \
        "trainerless, not eligible, missing/dead " + \
        "member and never assigned are distinct " + \
        "rowed states with distinct wording and " + \
        "count forms, known-empty never merged " + \
        "with unknown",
]
const RECHECK_EVENTS: Array[String] = [
    "birth", "maturation", "adoption", "arrival",
    "recovery"]


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for form in FORMS:
            rows.append(_row(surface, form))
    return rows


static func _is_order(surface: String) -> bool:
    return surface.begins_with("bulk_")


static func _is_pen(surface: String) -> bool:
    return surface in ["pen_assignment",
        "pasture_assignment"]


static func _row(surface: String,
        form: String) -> Dictionary:
    var impossible := ""
    if IMPOSSIBLE[surface].has(form):
        impossible = "impossible: " + form + \
            " cannot occur on " + surface
    return {
        "subject_host": "19.50 cited restated none",
        "surface": surface,
        "absence_form": form,
        "subject_surface_class": _class(surface),
        "assigned_species_or_scope": _scope(surface,
            form),
        "eligible_count_form": _count_form(surface,
            form),
        "owner_reference": _owner_ref(surface, form),
        "trainer_reference": _trainer_ref(surface,
            form),
        "empty_container_behaviour": _container(
            surface, form),
        "no_target_form": _no_target(surface, form),
        "no_owner_form": _no_owner(surface, form),
        "no_trainer_form": _no_trainer(surface, form),
        "missing_entity_reference": _missing_ref(
            surface, form),
        "behaviour": _behaviour(surface, form),
        "empty_state_text": _text(surface, form),
        "count_form": _count_form(surface, form),
        "negation_wording": _negation(surface, form),
        "persistence_auto_clear": _persistence(
            surface, form),
        "save_load_retire_mode": "save, load, retire " + \
            "and mode transfer preserve the absence " + \
            "residue as-of the saved moment without " + \
            "resurrecting the animal, inventing an " + \
            "owner or trainer, or refilling the pen",
        "default_source": "no default: no value is " + \
            "default-substituted; a default with no " + \
            "named source is refused, never presented " + \
            "as a present value",
        "feedback_surface": _feedback(surface, form),
        "impossible": impossible,
        "verify_id": VERIFY_ID,
        "interim_label": "candidate interim " + \
            "project-chosen non-classic; PARTIAL " + \
            "naming template owner 70.38",
    }


static func _class(surface: String) -> String:
    if _is_pen(surface):
        return "assignment container"
    if _is_order(surface):
        return "bulk order"
    return "animal list"


static func _scope(surface: String,
        form: String) -> String:
    if form == "never_assigned":
        return "no species or scope assigned; blank, " + \
            "distinct from an assigned scope with " + \
            "zero members"
    if _is_pen(surface):
        return "assigned species named on the " + \
            "assignment, retained while empty"
    if _is_order(surface):
        return "order scope named at issuance, " + \
            "retained while zero-match"
    return "listed animal named by stable id"


static func _count_form(surface: String,
        form: String) -> String:
    if form == "never_assigned":
        return "count omitted: never assigned is not " + \
            "zero"
    if form in ["ownerless", "trainerless"]:
        return "animal present, count one; the " + \
            "absent reference is explicit none, " + \
            "never blank and never zero animals"
    return "eligible count zero, printed as zero, " + \
        "distinct from unset and from unknown"


static func _owner_ref(surface: String,
        form: String) -> String:
    if form == "ownerless":
        return "explicit none: not owned is a " + \
            "positive state, not missing data"
    if surface == "pet_list":
        return "owner named by stable id where owned"
    return "no owner reference on this surface, " + \
        "stated in words, never silent"


static func _trainer_ref(surface: String,
        form: String) -> String:
    if form == "trainerless":
        return "explicit none: not trained and no " + \
            "trainer assigned are separate negations"
    if surface == "trainer_list":
        return "trainer named by stable id where " + \
            "assigned"
    return "no trainer reference on this surface, " + \
        "stated in words, never silent"


static func _container(surface: String,
        form: String) -> String:
    if _is_pen(surface):
        if form == "never_assigned":
            return "unassigned pen/pasture holds " + \
                "nothing and accepts no hauling " + \
                "until a species is assigned"
        return "empty assignment persists; hauling " + \
            "permitted only for the assigned " + \
            "species by explicit assignment; never " + \
            "auto-fills"
    if _is_order(surface):
        return "no container; the order itself is " + \
            "the empty set and holds no animal"
    return "list row retained or removed exactly " + \
        "as rowed per form; no placeholder animal"


static func _no_target(surface: String,
        form: String) -> String:
    if _is_order(surface):
        return "no target: zero-match order names " + \
            "no animal and substitutes none"
    if _is_pen(surface):
        return "no target animal; the assignment " + \
            "itself is the subject"
    return "listed animal is the target; absence " + \
        "is in its references, not its identity"


static func _no_owner(surface: String,
        form: String) -> String:
    if form == "ownerless":
        return "not owned: available for adoption, " + \
            "never treated as owned by the fortress " + \
            "by default"
    return "owner absence does not arise here; " + \
        "stated, never inferred from an empty row"


static func _no_trainer(surface: String,
        form: String) -> String:
    if form == "trainerless":
        return "no trainer assigned: training does " + \
            "not start and no dwarf is substituted " + \
            "as trainer by default"
    return "trainer absence does not arise here; " + \
        "stated, never inferred from an empty row"


static func _missing_ref(surface: String,
        form: String) -> String:
    if form == "missing_or_dead_member":
        return "member row removed, assignment or " + \
            "order retained with zero members; the " + \
            "missing animal is never resurrected, " + \
            "replaced or counted"
    return "no missing entity; a present-but-empty " + \
        "or zero-eligible state is known-empty, " + \
        "never unknown"


static func _behaviour(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "impossible combination; refused, " + \
            "no state minted"
    if _is_order(surface):
        if form == "zero_eligible":
            return "order waits; re-checks only on " + \
                "birth, maturation, adoption, " + \
                "arrival or recovery; never polls " + \
                "silently and never defaults"
        return "matched member gone: order waits " + \
            "for the next eligibility event with " + \
            "the dead or missing member struck, " + \
            "never replaced by another animal"
    if _is_pen(surface):
        if form == "never_assigned":
            return "inert until assigned; distinct " + \
                "from an assigned empty pen"
        return "assignment persists empty; last " + \
            "animal leaving, dying, sold or " + \
            "reassigned does not auto-clear it"
    if form == "ownerless":
        return "pet listed as not owned; adoption " + \
            "sets an owner explicitly; ownerless " + \
            "never implies trainerless or ineligible"
    if form == "trainerless":
        return "animal listed with no trainer; " + \
            "assigning a trainer is explicit; " + \
            "trainerless never implies ownerless " + \
            "or ineligible"
    if form == "missing_or_dead_member":
        return "row removed at death or confirmed " + \
            "missing; no residue row, no invented " + \
            "owner or trainer"
    if form == "zero_eligible":
        return "no eligible animal or trainer; the " + \
            "list shows the rowed empty state and " + \
            "substitutes nobody"
    if form == "never_assigned":
        return "never assigned is its own state, " + \
            "distinct from assigned-then-emptied"
    return "present but empty: the surface exists " + \
        "with zero members and persists as such"


static func _text(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "no text: impossible combination"
    match form:
        "present_but_empty":
            return "empty: assignment present, zero " + \
                "animals"
        "zero_eligible":
            return "none eligible: zero match, no " + \
                "substitute"
        "ownerless":
            return "not owned"
        "trainerless":
            return "no trainer"
        "missing_or_dead_member":
            return "member removed: assignment " + \
                "retained, zero members"
        "never_assigned":
            return "never assigned: no species, " + \
                "count omitted"
    return "unknown form refused"


static func _negation(surface: String,
        form: String) -> String:
    match form:
        "ownerless":
            return "not owned, separate from not " + \
                "trained and from not eligible"
        "trainerless":
            return "not trained / no trainer, " + \
                "separate from not owned and from " + \
                "not eligible"
        "zero_eligible":
            return "not eligible: zero match, " + \
                "separate from not owned and not " + \
                "trained"
        "never_assigned":
            return "never assigned, separate from " + \
                "assigned and empty"
        "missing_or_dead_member":
            return "missing or dead, separate from " + \
                "ownerless and from never assigned"
        _:
            return "present but empty, separate " + \
                "from unknown"


static func _persistence(surface: String,
        form: String) -> String:
    if _is_pen(surface):
        return "persists empty across last animal " + \
            "leaving, death, sale and reassignment; " + \
            "clears only by explicit unassignment"
    if _is_order(surface):
        return "waits across ticks until an " + \
            "eligibility event matches or the " + \
            "player cancels; never auto-cancels " + \
            "into a substitute and never expires " + \
            "silently"
    return "rowed state persists until the named " + \
        "reference is explicitly set or the animal " + \
        "dies or goes missing"


static func _feedback(surface: String,
        form: String) -> String:
    if _is_pen(surface):
        return "which pens and pastures are empty " + \
            "is shown by the retained assignment " + \
            "with zero count; no new marker invented"
    if _is_order(surface):
        return "which orders matched nothing is " + \
            "shown by the waiting order with zero " + \
            "match; no substitute named"
    return "which animals have no owner or no " + \
        "trainer is shown in the rowed wording; " + \
        "identical absence rows present identical " + \
        "surfaces"


# --- Mechanical model ---------------------------------
# State: {surface, scope, assigned, members:[ids],
# owner_id, trainer_id, waiting, known}
# known=false is unknown, never known-empty.

static func make_state(surface: String,
        scope: String = "") -> Dictionary:
    return {"surface": surface, "scope": scope,
        "assigned": scope != "", "members": [],
        "owner_id": 0, "trainer_id": 0,
        "waiting": false, "known": true}


static func evaluate(state: Dictionary) -> Dictionary:
    var surface := str(state.get("surface", ""))
    if surface not in SURFACES:
        return {"ok": false, "reason": "unknown_surface"}
    if not bool(state.get("known", true)):
        return {"ok": true, "form": "unknown",
            "text": "unknown: not known-empty",
            "count_form": "count unknown, never zero"}
    var members: Array = state.get("members", [])
    if _is_order(surface):
        if members.is_empty():
            return {"ok": true, "form": "zero_eligible",
                "waiting": true, "substitute": 0,
                "recheck_events": RECHECK_EVENTS.duplicate(),
                "text": _text(surface, "zero_eligible"),
                "count_form": _count_form(surface,
                    "zero_eligible")}
        return {"ok": true, "form": "matched",
            "waiting": false, "members": members.duplicate()}
    if _is_pen(surface):
        if not bool(state.get("assigned", false)):
            return {"ok": true, "form": "never_assigned",
                "hauling_permitted": false,
                "text": _text(surface, "never_assigned"),
                "count_form": _count_form(surface,
                    "never_assigned")}
        if members.is_empty():
            return {"ok": true,
                "form": "present_but_empty",
                "persists": true, "auto_fill": false,
                "hauling_species": str(state.get(
                    "scope", "")),
                "text": _text(surface,
                    "present_but_empty"),
                "count_form": _count_form(surface,
                    "present_but_empty")}
        return {"ok": true, "form": "occupied",
            "members": members.duplicate()}
    if surface == "pet_list":
        if int(state.get("owner_id", 0)) == 0:
            return {"ok": true, "form": "ownerless",
                "text": "not owned",
                "implies_trainerless": false,
                "implies_ineligible": false}
        return {"ok": true, "form": "owned",
            "owner_id": int(state["owner_id"])}
    # trainer_list
    if int(state.get("trainer_id", 0)) == 0:
        return {"ok": true, "form": "trainerless",
            "text": "no trainer",
            "implies_ownerless": false,
            "implies_ineligible": false,
            "substitute_trainer": 0}
    return {"ok": true, "form": "trainer_assigned",
        "trainer_id": int(state["trainer_id"])}


static func haul_into(state: Dictionary,
        animal: Dictionary) -> Dictionary:
    var surface := str(state.get("surface", ""))
    if not _is_pen(surface):
        return {"ok": false, "reason": "not_a_pen",
            "state": state}
    if not bool(state.get("assigned", false)):
        return {"ok": false,
            "reason": "never_assigned", "state": state}
    if str(animal.get("species", "")) != \
            str(state.get("scope", "")):
        return {"ok": false,
            "reason": "species_mismatch_no_substitute",
            "state": state}
    var next := state.duplicate(true)
    var members: Array = next["members"]
    if int(animal.get("id", 0)) not in members:
        members.append(int(animal["id"]))
    next["members"] = members
    return {"ok": true, "state": next}


static func remove_member(state: Dictionary,
        animal_id: int, reason: String) -> Dictionary:
    # leaving / death / sale / reassignment / missing:
    # assignment retained, member struck, no refill.
    if reason not in ["leaving", "death", "sale",
            "reassignment", "missing", "slaughtered"]:
        return {"ok": false, "reason": "unknown_reason",
            "state": state}
    var next := state.duplicate(true)
    var members: Array = next["members"]
    members.erase(animal_id)
    next["members"] = members
    return {"ok": true, "state": next,
        "assignment_retained": bool(next.get(
            "assigned", false)),
        "refilled": false, "resurrected": false}


static func order_recheck(state: Dictionary,
        event: String, eligible: Array) -> Dictionary:
    # Zero-match order re-checks only on a named
    # eligibility event; eligible holds animal dicts
    # already filtered to the order scope by caller.
    # Animals outside scope are never substituted.
    if event not in RECHECK_EVENTS:
        return {"ok": false,
            "reason": "not_a_recheck_event_no_polling",
            "state": state}
    var next := state.duplicate(true)
    var matched: Array = []
    for a in eligible:
        if str(a.get("species", "")) == \
                str(state.get("scope", "")) and \
                bool(a.get("eligible", true)):
            matched.append(int(a["id"]))
    next["members"] = matched
    next["waiting"] = matched.is_empty()
    return {"ok": true, "state": next,
        "matched": matched,
        "substituted": false}


static func set_reference(state: Dictionary,
        kind: String, ref_id: int) -> Dictionary:
    if kind not in ["owner", "trainer"]:
        return {"ok": false, "reason": "unknown_kind",
            "state": state}
    if ref_id <= 0:
        return {"ok": false,
            "reason": "no_default_reference",
            "state": state}
    var next := state.duplicate(true)
    next[kind + "_id"] = ref_id
    return {"ok": true, "state": next}


static func serialize(state: Dictionary) -> String:
    return JSON.stringify(state)


static func deserialize(text: String) -> Dictionary:
    var parsed = JSON.parse_string(text)
    if typeof(parsed) != TYPE_DICTIONARY:
        return {"ok": false, "reason": "bad_save"}
    if str(parsed.get("surface", "")) not in SURFACES:
        return {"ok": false, "reason": "bad_save"}
    return {"ok": true, "state": parsed}
