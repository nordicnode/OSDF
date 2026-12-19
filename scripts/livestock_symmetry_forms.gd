extends RefCounted
## Prompt 19.59 sole owner: livestock symmetry forms.
## Host 19.56 cited, restated none; neighbours
## 19.49/19.53/19.39/19.29 cited, not re-audited.
## Template owner 70.39 cited, never redefined;
## registers 140.24/444.21 by label only.
## Exact evidence: genuine interface.txt pins animal
## order keys (19.39 PET_BUTCHER/PET_GELD/training)
## and ref46 animals surface shows per-animal rows
## with owner labels (Unavailable red, cats
## Uninterested grey, owner blue) and no reciprocal,
## one-way, entry/exit-cost or mirrored-layout
## marker, so none is invented on screen. No staged
## genuine scene pins link reciprocity, trainer
## obligation direction, pen assignment read sides,
## gate/ramp entry versus exit cost, or husbandry
## reverse acts, so every rule below is interim /
## project-chosen / non-classic, PARTIAL naming
## VERIFY-44.01-19-59-symmetry.
const TEMPLATE_OWNER := "70.39"
const VERIFY_ID := "VERIFY-44.01-19-59-symmetry"
const SURFACES: Array[String] = [
    "owner_pet", "trainer_trainee",
    "pen_pasture_assignment", "gate_ramp_access",
    "milking_act", "shearing_act",
    "slaughter_act", "training_act"]
const FORMS: Array[String] = [
    "two_way_reciprocal", "one_way",
    "asymmetric_cost_visibility_access",
    "mirrored_layout_equivalent"]
# surface -> direction forms that cannot occur.
const IMPOSSIBLE := {
    "owner_pet": ["mirrored_layout_equivalent"],
    "trainer_trainee": ["mirrored_layout_equivalent"],
    "pen_pasture_assignment": [],
    "gate_ramp_access": [],
    "milking_act": ["two_way_reciprocal",
        "mirrored_layout_equivalent"],
    "shearing_act": ["two_way_reciprocal",
        "mirrored_layout_equivalent"],
    "slaughter_act": ["two_way_reciprocal",
        "mirrored_layout_equivalent"],
    "training_act": ["two_way_reciprocal",
        "mirrored_layout_equivalent"],
}
const HAZARDS: Array[String] = [
    "one_way_link_rendering_as_reciprocal: " + \
        "repaired interim; a one-way link shows " + \
        "its back-reference on the forward side " + \
        "only, the reverse side shows no invented " + \
        "back-reference and carries no reciprocal " + \
        "obligation in words",
    "pen_entry_and_exit_costing_identically: " + \
        "repaired interim; gate, ramp and boundary " + \
        "rows price and permit entry and exit " + \
        "separately, a route usable inward but " + \
        "not outward stays one-way and is never " + \
        "silently symmetrised",
    "mirrored_pen_changing_assignments: repaired " + \
        "interim; mirroring or rotating a pen " + \
        "layout flips entry and exit sides only, " + \
        "assignments, costs per direction and " + \
        "animal-side and pen-side readings are " + \
        "unchanged",
    "husbandry_act_acquiring_a_reverse: repaired " + \
        "interim; milking, shearing, training and " + \
        "slaughter are forward-only, no undo, " + \
        "release or reversal exists unless a row " + \
        "grants one, and slaughter never acquires " + \
        "an inverse by analogy",
]
const BREAK_EVENTS: Array[String] = [
    "death", "sale", "reassignment",
    "pen_deletion", "trainer_loss"]
# act -> [product_or_state, target_view]
const ACTS := {
    "milking_act": ["milk in bucket",
        "target shows milked state"],
    "shearing_act": ["wool",
        "target shows shorn state"],
    "slaughter_act": ["meat, fat, bone, hide",
        "target is dead; no living target view"],
    "training_act": ["trained state",
        "target shows training progress"],
}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for form in FORMS:
            rows.append(_row(surface, form))
    return rows


static func _is_act(surface: String) -> bool:
    return surface.ends_with("_act")


static func _row(surface: String,
        form: String) -> Dictionary:
    var impossible := ""
    if IMPOSSIBLE[surface].has(form):
        impossible = "impossible: " + form + \
            " cannot occur on " + surface
    return {
        "subject_host": "19.56 cited restated none",
        "surface": surface,
        "direction_form": form,
        "subject_surface_class": _class(surface),
        "animal_identity": "animal by stable id",
        "owner_identity": _owner_id(surface),
        "trainer_identity": _trainer_id(surface),
        "pen_identity": _pen_id(surface),
        "act_target_identity": _target_id(surface),
        "forward_rule": _forward(surface, form),
        "reverse_rule": _reverse(surface, form),
        "back_reference_forward": _back_ref(
            surface, form, true),
        "back_reference_reverse": _back_ref(
            surface, form, false),
        "rendering_forward_side": _render(
            surface, form, true),
        "rendering_reverse_side": _render(
            surface, form, false),
        "reciprocal_obligation": _obligation(
            surface, form),
        "entry_cost_permission": _entry(
            surface, form),
        "exit_cost_permission": _exit(
            surface, form),
        "assignment_from_animal_side":
            _assign_animal(surface, form),
        "assignment_from_pen_side":
            _assign_pen(surface, form),
        "persistence_save_load_retire_mode":
            "save, load, retire and mode transfer " + \
            "preserve link direction, one-sided " + \
            "residue and entry/exit costs as-of " + \
            "the saved moment without completing " + \
            "a missing back-reference or " + \
            "refilling a pen",
        "feedback_surface": _feedback(
            surface, form),
        "impossible": impossible,
        "verify_id": VERIFY_ID,
        "interim_label": "interim candidate " + \
            "project-chosen non-classic; PARTIAL " + \
            "naming template owner 70.39",
    }


static func _class(surface: String) -> String:
    if _is_act(surface):
        return "directional husbandry act"
    if surface == "gate_ramp_access":
        return "boundary access"
    if surface == "pen_pasture_assignment":
        return "assignment link"
    return "social link"


static func _owner_id(surface: String) -> String:
    if surface == "owner_pet":
        return "owner dwarf by stable id"
    return "no owner identity on this surface"


static func _trainer_id(surface: String) -> String:
    if surface in ["trainer_trainee",
            "training_act"]:
        return "trainer dwarf by stable id"
    return "no trainer identity on this surface"


static func _pen_id(surface: String) -> String:
    if surface in ["pen_pasture_assignment",
            "gate_ramp_access"]:
        return "pen or pasture by stable id"
    return "no pen identity on this surface"


static func _target_id(surface: String) -> String:
    if _is_act(surface):
        return "act target animal by stable id"
    return "no act target on this surface"


static func _forward(surface: String,
        form: String) -> String:
    if _is_act(surface):
        return "actor performs " + surface + \
            " on target; product or state: " + \
            str(ACTS[surface][0])
    match form:
        "two_way_reciprocal":
            return "forward link created together " + \
                "with its reverse back-reference"
        "one_way":
            return "forward link only; forward " + \
                "side may read, follow and sever"
        "asymmetric_cost_visibility_access":
            return "forward link with its own " + \
                "cost, visibility and access"
        _:
            return "forward link under mirrored " + \
                "layout, assignments unchanged"


static func _reverse(surface: String,
        form: String) -> String:
    if _is_act(surface):
        return "no reverse effect; no undo, " + \
            "release or reversal exists"
    match form:
        "two_way_reciprocal":
            return "reverse link is the same " + \
                "relation read from the other side"
        "one_way":
            return "no reverse rule; reverse side " + \
                "may not read, follow or sever"
        "asymmetric_cost_visibility_access":
            return "reverse direction priced and " + \
                "permitted separately; an " + \
                "asymmetric inverse is not an " + \
                "exact undo"
        _:
            return "mirrored equivalent reads " + \
                "identically with sides flipped; " + \
                "not a sign convention"


static func _back_ref(surface: String,
        form: String, forward: bool) -> String:
    if _is_act(surface):
        return "no back-reference"
    if form == "two_way_reciprocal":
        return "back-reference present"
    if form == "one_way":
        return "back-reference present" if forward \
            else "no back-reference"
    if form == "asymmetric_cost_visibility_access":
        return "back-reference present" if forward \
            else "read-only back-reference"
    return "back-reference present, side flipped"


static func _render(surface: String,
        form: String, forward: bool) -> String:
    if _is_act(surface):
        return "actor side shows act and product" \
            if forward else str(ACTS[surface][1])
    if form == "one_way" and not forward:
        return "no invented back-reference shown"
    return "link shown with named counterpart"


static func _obligation(surface: String,
        form: String) -> String:
    if surface == "trainer_trainee":
        if form == "two_way_reciprocal":
            return "trainer duty to train and " + \
                "trainee availability both rowed"
        return "trainer duty to train only; no " + \
            "reciprocal trainee obligation, " + \
            "availability or refusal is derived"
    if form == "two_way_reciprocal" and \
            not _is_act(surface):
        return "reciprocal obligation both ways"
    return "no reciprocal obligation"


static func _entry(surface: String,
        form: String) -> String:
    if surface != "gate_ramp_access" and \
            surface != "pen_pasture_assignment":
        return "no entry cost on this surface"
    match form:
        "two_way_reciprocal":
            return "entry permitted, cost 1"
        "one_way":
            return "entry permitted, cost 1"
        "asymmetric_cost_visibility_access":
            return "entry permitted, cost 1"
        _:
            return "entry permitted from flipped " + \
                "side, cost 1"


static func _exit(surface: String,
        form: String) -> String:
    if surface != "gate_ramp_access" and \
            surface != "pen_pasture_assignment":
        return "no exit cost on this surface"
    match form:
        "two_way_reciprocal":
            return "exit permitted, cost 1"
        "one_way":
            return "exit refused; route usable " + \
                "inward but not outward"
        "asymmetric_cost_visibility_access":
            return "exit permitted, cost 5"
        _:
            return "exit permitted from flipped " + \
                "side, cost 1"


static func _assign_animal(surface: String,
        form: String) -> String:
    if surface != "pen_pasture_assignment":
        return "no pen assignment on this surface"
    if form == "one_way":
        return "animal lists the pen"
    return "animal lists the pen"


static func _assign_pen(surface: String,
        form: String) -> String:
    if surface != "pen_pasture_assignment":
        return "no pen assignment on this surface"
    if form == "one_way":
        return "pen does not list the animal"
    if form == "asymmetric_cost_visibility_access":
        return "pen lists the animal read-only"
    return "pen lists the animal"


static func _feedback(surface: String,
        form: String) -> String:
    if _is_act(surface):
        return "forward act and product shown; " + \
            "reverse shows no undo or reversal"
    if form == "one_way":
        return "forward side shows the link; " + \
            "reverse side shows nothing invented"
    return "both sides show the link in their " + \
        "rowed rendering"


# --- mechanical model ---

static func make_link(surface: String,
        form: String, forward_id: int,
        reverse_id: int) -> Dictionary:
    if not SURFACES.has(surface):
        return {"ok": false,
            "reason": "unknown_surface"}
    if not FORMS.has(form):
        return {"ok": false,
            "reason": "unknown_form"}
    if IMPOSSIBLE[surface].has(form):
        return {"ok": false,
            "reason": "impossible_combination"}
    return {"ok": true, "surface": surface,
        "form": form, "forward_id": forward_id,
        "reverse_id": reverse_id,
        "forward_ref": true,
        "reverse_ref": form != "one_way",
        "reverse_read_only":
            form == "asymmetric_cost_visibility_access",
        "mirrored":
            form == "mirrored_layout_equivalent",
        "entry_cost": 1,
        "exit_cost": _exit_cost(form),
        "exit_permitted": form != "one_way",
        "broken": ""}


static func _exit_cost(form: String) -> int:
    if form == "one_way":
        return -1
    if form == "asymmetric_cost_visibility_access":
        return 5
    return 1


static func sever(state: Dictionary,
        side: String) -> Dictionary:
    if str(state.get("broken", "")) != "":
        return {"ok": false, "reason": "already_broken",
            "state": state}
    var form := str(state.get("form", ""))
    if form == "one_way" and side == "reverse":
        return {"ok": false,
            "reason": "reverse_may_not_sever",
            "state": state}
    if bool(state.get("reverse_read_only", false)) \
            and side == "reverse":
        return {"ok": false,
            "reason": "reverse_read_only",
            "state": state}
    var out := state.duplicate(true)
    # Reciprocal and mirrored links remove both
    # back-references together; one-way removes its
    # only reference.
    out["forward_ref"] = false
    out["reverse_ref"] = false
    out["broken"] = "severed_by_" + side
    return {"ok": true, "state": out}


static func repair(state: Dictionary) -> Dictionary:
    var out := state.duplicate(true)
    if str(out.get("form", "")) == \
            "two_way_reciprocal" and \
            str(out.get("broken", "")) == "":
        out["forward_ref"] = true
        out["reverse_ref"] = true
    # One-way and asymmetric residue is never
    # completed into a reciprocal link.
    return out


static func break_link(state: Dictionary,
        event: String) -> Dictionary:
    if not BREAK_EVENTS.has(event):
        return {"ok": false,
            "reason": "unknown_event",
            "state": state}
    var out := state.duplicate(true)
    out["forward_ref"] = false
    out["reverse_ref"] = false
    out["broken"] = event
    return {"ok": true, "state": out}


static func traverse(state: Dictionary,
        direction: String) -> Dictionary:
    if direction == "entry":
        return {"ok": true,
            "cost": int(state.get("entry_cost", 1))}
    if direction == "exit":
        if not bool(state.get("exit_permitted",
                true)):
            return {"ok": false,
                "reason": "exit_refused_one_way"}
        return {"ok": true,
            "cost": int(state.get("exit_cost", 1))}
    return {"ok": false,
        "reason": "unknown_direction"}


static func mirror(state: Dictionary) -> Dictionary:
    var out := state.duplicate(true)
    out["mirrored"] = not bool(
        out.get("mirrored", false))
    # Assignments, direction costs and both readings
    # are unchanged; only sides flip.
    return out


static func husbandry(act: String, actor_id: int,
        target_id: int,
        reverse: bool = false) -> Dictionary:
    if not ACTS.has(act):
        return {"ok": false, "reason": "unknown_act"}
    if reverse:
        return {"ok": false,
            "reason": "no_reverse_act",
            "undo_exists": false}
    return {"ok": true, "act": act,
        "actor_id": actor_id,
        "target_id": target_id,
        "product_or_state": str(ACTS[act][0]),
        "target_view": str(ACTS[act][1]),
        "undo_exists": false}


static func surface(state: Dictionary) -> Dictionary:
    var form := str(state.get("form", ""))
    var fwd := ""
    var rev := ""
    if bool(state.get("forward_ref", false)):
        fwd = "link to " + str(
            state.get("reverse_id", 0))
    if bool(state.get("reverse_ref", false)):
        rev = "link to " + str(
            state.get("forward_id", 0))
    if form == "one_way":
        rev = ""
    return {"forward_side": fwd,
        "reverse_side": rev,
        "renders_reciprocal":
            fwd != "" and rev != ""}


static func save_load(state: Dictionary) -> Dictionary:
    var text := JSON.stringify(state)
    var back: Variant = JSON.parse_string(text)
    if back is Dictionary:
        # Direction and one-sided residue preserved
        # exactly; no back-reference completed.
        return back
    return {}
