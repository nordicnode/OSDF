extends RefCounted
## Prompt 19.61 sole owner: food and seed symmetry
## forms. Host 19.58 cited, restated none;
## neighbours 19.21, 19.24, 19.36 cited, not
## re-audited. Template owner 70.39 cited, never
## redefined; registers 140.24/444.21 by label only.
## Exact evidence: genuine reaction_other.txt pins
## BREW_DRINK_FROM_PLANT 1 plant -> 5 drink + 1 seed
## and mill/process seed return; cooking hardcoded,
## seed destroyed per 19.21/19.24. Genuine
## interface.txt pins BUILDJOB_STOCKPILE_GIVE_TO as
## its own binding; ref47 kitchen and stocks captures
## show no reverse, reciprocal, mirrored or sign
## marker, so none is invented on screen. No staged
## genuine scene pins planting/harvest rates,
## container access sides, link reciprocity or
## mirrored-layout equivalence, so rules below are
## interim / project-chosen / non-classic, PARTIAL
## naming VERIFY-44.03-19-61-symmetry.
const TEMPLATE_OWNER := "70.39"
const VERIFY_ID := "VERIFY-44.03-19-61-symmetry"
const SURFACES: Array[String] = [
    "seed_plant", "container_contents",
    "kitchen_input_output", "stockpile_give_take",
    "farm_plot_orientation"]
const FORMS: Array[String] = [
    "reciprocal_at_par", "asymmetric_rate",
    "one_way_irreversible",
    "mirrored_layout_equivalent"]
# The ruled form per surface; other forms print
# impossible for that surface, never assumed.
const RULED := {
    "seed_plant": "asymmetric_rate",
    "container_contents": "asymmetric_rate",
    "kitchen_input_output": "one_way_irreversible",
    "stockpile_give_take": "one_way_irreversible",
    "farm_plot_orientation":
        "mirrored_layout_equivalent",
}
const HAZARDS: Array[String] = [
    "cooking_or_planting_reversing_at_par: " + \
        "repaired interim; planting consumes seed " + \
        "with no refund, harvest returns no seed " + \
        "by itself, cooking destroys seed and no " + \
        "uncooking or at-par exchange exists",
    "give_and_take_links_conflated: repaired " + \
        "interim; give-to and take-from are " + \
        "distinct directed edges, a reciprocal " + \
        "pair is two edges, and deleting one " + \
        "never deletes or completes the other",
    "mirrored_layouts_changing_yields: repaired " + \
        "interim; mirrored or rotated farm plot, " + \
        "stockpile and workshop layouts yield, " + \
        "accept and route identically, orientation " + \
        "sign flips rendering only",
    "container_readable_from_forbidden_side: " + \
        "repaired interim; contents read from the " + \
        "container, a contained item names no " + \
        "container back-reference, and sealed or " + \
        "forbidden contents refuse take-out while " + \
        "put-in stays rowed separately",
]


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for form in FORMS:
            rows.append(_row(surface, form))
    return rows


static func _class(surface: String) -> String:
    match surface:
        "seed_plant":
            return "seed and plant"
        "container_contents":
            return "container and contents"
        "kitchen_input_output":
            return "kitchen input and output"
        "stockpile_give_take":
            return "stockpile give and take links"
        _:
            return "farm plot orientation"


static func _forward(surface: String) -> String:
    match surface:
        "seed_plant":
            return "plant: 1 seed consumed -> " + \
                "1 growing plant, seed identity " + \
                "retired, no refund on cancel " + \
                "after planting"
        "container_contents":
            return "put in and read contents " + \
                "from the container side, " + \
                "contents listed under container"
        "kitchen_input_output":
            return "cook/brew/mill forward only: " + \
                "brew 1 plant -> 5 drink + 1 seed, " + \
                "mill returns seed, cook destroys " + \
                "seed, meal units = ingredient units"
        "stockpile_give_take":
            return "give-to edge A->B permits " + \
                "hauling A to B only"
        _:
            return "plot yields, accepts seed " + \
                "and routes hauling per tile " + \
                "independent of orientation"


static func _reverse(surface: String) -> String:
    match surface:
        "seed_plant":
            return "harvest: plant -> crop stack, " + \
                "0 seed returned by harvest " + \
                "itself; seed returns only via " + \
                "brew/mill/process per plant unit, " + \
                "never the planted item recreated"
        "container_contents":
            return "take out permitted unless " + \
                "sealed or forbidden; contained " + \
                "item reads no container " + \
                "back-reference in words"
        "kitchen_input_output":
            return "no reverse effect in words: " + \
                "no uncooking, unbrewing or " + \
                "at-par exchange route exists"
        "stockpile_give_take":
            return "no reverse effect in words: " + \
                "B->A hauling needs its own " + \
                "take-from/give-to edge"
        _:
            return "mirrored/rotated layout is " + \
                "the reverse presentation: same " + \
                "yield, acceptance and routing, " + \
                "coordinates reflected only"


static func _row(surface: String,
        form: String) -> Dictionary:
    var ruled: bool = RULED[surface] == form
    var impossible := ""
    if not ruled:
        impossible = "impossible: " + form + \
            " is not the ruled direction form " + \
            "for " + surface + "; ruled form is " + \
            str(RULED[surface])
    return {
        "subject_host": "19.58 cited restated none",
        "surface": surface,
        "direction_form": form,
        "subject_surface_class": _class(surface),
        "forward_rule": _forward(surface) \
            if ruled else impossible,
        "reverse_rule": _reverse(surface) \
            if ruled else impossible,
        "forward_rate": _forward(surface) \
            if ruled else impossible,
        "reverse_rate": _reverse(surface) \
            if ruled else impossible,
        "forward_permission":
            "permitted as rowed forward" \
            if ruled else impossible,
        "reverse_permission":
            "permitted only as rowed reverse, " + \
            "never at par by symmetry" \
            if ruled else impossible,
        "input_identity":
            "input identity retired or retained " + \
            "exactly as forward rule states",
        "output_identity":
            "output is a fresh identity; the " + \
            "planted or cooked item is never " + \
            "recreated",
        "gain_loss_sign":
            "consumption negative, production " + \
            "positive, orientation sign +1 " + \
            "original -1 mirrored rendering only",
        "orientation":
            "orientation recorded per layout; " + \
            "mirror flips sign, never rates",
        "back_reference":
            "back-reference only where the " + \
            "reverse rule names one; otherwise " + \
            "no back-reference in words",
        "rendering_per_side":
            "each side renders only its rowed " + \
            "view; no invented reverse, " + \
            "reciprocal or sign marker",
        "reciprocal_obligation":
            "no reciprocal obligation in words " + \
            "unless a second directed edge or " + \
            "row creates one",
        "persistence":
            "save, load, retire and mode " + \
            "transfer preserve rates, " + \
            "irreversibility, link direction " + \
            "and orientation without restoring " + \
            "consumed inputs or completing a " + \
            "reverse link",
        "breakage":
            "consumption, rot, container " + \
            "destruction and link deletion " + \
            "break each direction as rowed; " + \
            "the other direction is unaffected " + \
            "unless its own edge is deleted",
        "feedback_surface":
            "kitchen, stocks, farm and " + \
            "stockpile surfaces show forward " + \
            "flow and rate only; what can " + \
            "never flow back shows no marker",
        "impossible": impossible,
        "verify_id": VERIFY_ID,
        "interim_label":
            "interim project-chosen non-classic",
    }


# Mechanical evaluation.

static func plant_cycle(seeds: int,
        harvest_yield: int,
        process: String) -> Dictionary:
    if seeds < 0 or harvest_yield < 0:
        return {"ok": false,
            "reason": "negative quantity refused"}
    var crop := seeds * harvest_yield
    var seed_returned := 0
    var drink := 0
    match process:
        "brew":
            drink = crop * 5
            seed_returned = crop
        "mill":
            seed_returned = crop
        "cook":
            seed_returned = 0
        "none":
            pass
        _:
            return {"ok": false,
                "reason": "unknown process refused"}
    return {"ok": true, "seeds_consumed": seeds,
        "seed_refunded": 0, "crop": crop,
        "seed_from_harvest": 0,
        "seed_returned_by_process": seed_returned,
        "drink": drink,
        "planted_item_recreated": false}


static func kitchen_reverse(recipe: String) -> Dictionary:
    return {"ok": false, "recipe": recipe,
        "reason": "irreversible: no reverse " + \
            "recipe or at-par exchange"}


static func container_access(action: String,
        sealed: bool, forbidden: bool) -> Dictionary:
    match action:
        "put_in":
            return {"ok": true,
                "side": "container"}
        "read_from_container":
            return {"ok": true,
                "side": "container",
                "contents_listed": true}
        "take_out":
            if sealed or forbidden:
                return {"ok": false,
                    "reason": "sealed or " + \
                        "forbidden: take-out refused"}
            return {"ok": true, "side": "contents"}
        "read_from_item":
            return {"ok": false,
                "reason": "no container " + \
                    "back-reference from a " + \
                    "contained item"}
        _:
            return {"ok": false,
                "reason": "unknown access refused"}


static func can_haul(edges: Array,
        from_id: String, to_id: String) -> bool:
    for e in edges:
        if str(e.get("from", "")) == from_id \
                and str(e.get("to", "")) == to_id:
            return true
    return false


static func delete_edge(edges: Array,
        from_id: String, to_id: String) -> Array:
    var out: Array = []
    for e in edges:
        if not (str(e.get("from", "")) == from_id \
                and str(e.get("to", "")) == to_id):
            out.append(e)
    return out


static func mirrored_layout(tiles: Array,
        width: int) -> Dictionary:
    var out: Array = []
    var total_yield := 0
    for t in tiles:
        var m := (t as Dictionary).duplicate(true)
        m["x"] = width - 1 - int(t["x"])
        m["orientation_sign"] = -1
        out.append(m)
        total_yield += int(t.get("yield", 0))
    return {"tiles": out,
        "total_yield": total_yield,
        "accepts": tiles.size(),
        "orientation_sign": -1}
