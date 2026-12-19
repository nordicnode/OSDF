extends RefCounted
## Prompt 19.58 sole owner: food and seed absence
## forms. Host 19.52 cited, restated none;
## neighbours 19.15, 19.55 and 19.34 cited, not
## re-audited. Template owner 70.38 cited, never
## redefined; registers 140.23/444.20 by label only.
## Exact evidence: genuine stocks captures show
## category rows with grey None at zero and no
## empty-container, zero-stock, unassigned-seed or
## missing-ingredient marker; ref47 kitchen shows
## categories/permissions and c/b/Tab footer with
## no empty-queue or no-ingredient marker, so none
## is invented on screen. No staged genuine scene
## pins container fate, substitution, negation
## wording or empty-state text, so every rule
## below is interim / project-chosen / non-classic,
## PARTIAL naming VERIFY-43.03-19-58-absence.
const TEMPLATE_OWNER := "70.38"
const VERIFY_ID := "VERIFY-43.03-19-58-absence"
const SURFACES: Array[String] = [
    "container_barrel", "container_bin",
    "food_stockpile", "drink_stockpile",
    "seed_stockpile", "kitchen_queue",
    "kitchen_ingredient", "farm_plot_seed",
    "eater", "drinker"]
const FORMS: Array[String] = [
    "present_but_empty", "zero_quantity",
    "unassigned", "missing_ingredient",
    "missing", "unknown_stock"]
const CONTAINERS: Array[String] = [
    "container_barrel", "container_bin"]
const PILES: Array[String] = [
    "food_stockpile", "drink_stockpile",
    "seed_stockpile"]
const IMPOSSIBLE := {
    "container_barrel": ["zero_quantity",
        "unassigned", "missing_ingredient"],
    "container_bin": ["zero_quantity",
        "unassigned", "missing_ingredient"],
    "food_stockpile": ["unassigned",
        "missing_ingredient"],
    "drink_stockpile": ["unassigned",
        "missing_ingredient"],
    "seed_stockpile": ["unassigned",
        "missing_ingredient"],
    "kitchen_queue": ["zero_quantity",
        "unassigned", "missing_ingredient",
        "unknown_stock"],
    "kitchen_ingredient": ["present_but_empty",
        "unassigned", "missing"],
    "farm_plot_seed": ["present_but_empty",
        "missing_ingredient"],
    "eater": ["present_but_empty", "unassigned",
        "missing_ingredient"],
    "drinker": ["present_but_empty", "unassigned",
        "missing_ingredient"],
}
const HAZARDS: Array[String] = [
    "empty_container_vanishing_or_counting_as_full: " + \
        "repaired interim; an empty barrel or bin " + \
        "is retained as a present empty container, " + \
        "hauled, stored or reused as rowed, never " + \
        "counts as full, never vanishes and never " + \
        "silently acquires contents",
    "zero_seed_defaulting_to_a_different_seed: " + \
        "repaired interim; assigned seed at zero " + \
        "stock waits naming that seed, unassigned " + \
        "plot plants nothing, and neither defaults " + \
        "to another seed; a missing kitchen " + \
        "ingredient likewise never substitutes",
    "present_but_empty_and_absent_stockpiles_" + \
        "behaving_identically: repaired interim; " + \
        "present-but-empty storage, zero quantity " + \
        "in a stocked pile, no stockpile at all " + \
        "and unknown stock are distinct rowed " + \
        "states with distinct texts, count forms " + \
        "and re-check triggers",
]


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for form in FORMS:
            rows.append(_row(surface, form))
    return rows


static func _class(surface: String) -> String:
    if surface in CONTAINERS:
        return "food container"
    if surface in PILES:
        return "food drink seed stockpile"
    if surface == "kitchen_queue":
        return "kitchen queue"
    if surface == "kitchen_ingredient":
        return "kitchen ingredient"
    if surface == "farm_plot_seed":
        return "farm plot seed assignment"
    return "eater or drinker"


static func _fate(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "impossible"
    if form == "unknown_stock":
        return "no_change_recheck_on_observation"
    if surface in CONTAINERS:
        return "retain_empty_reusable"
    if surface == "kitchen_queue":
        return "wait_queue_open"
    if surface == "kitchen_ingredient":
        return "suspend_no_substitute"
    if surface == "farm_plot_seed":
        return "wait_no_planting_no_default"
    if surface in ["eater", "drinker"]:
        return "wait_search_no_skip"
    return "wait"


static func _trigger(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "impossible: no re-check trigger"
    if form == "unknown_stock":
        return "observation of the stock state"
    if surface in CONTAINERS:
        return "a haul, store or reuse order " + \
            "names the empty container"
    if surface == "kitchen_queue":
        return "an order is queued"
    if surface == "kitchen_ingredient":
        return "the named ingredient arrives"
    if surface == "farm_plot_seed":
        if form == "unassigned":
            return "seed is assigned to the plot"
        return "the assigned seed arrives in stock"
    if surface == "eater":
        return "edible food becomes available"
    if surface == "drinker":
        return "drink becomes available"
    return "stock arrives or a stockpile " + \
        "is designated"


static func _negation(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "impossible: no negation wording"
    if surface == "eater":
        return "not edible: no food available"
    if surface == "drinker":
        return "not drinkable: no drink available"
    if surface == "farm_plot_seed":
        return "not plantable: no seed available"
    if surface == "kitchen_ingredient":
        return "not permitted to substitute: " + \
            "ingredient missing"
    if surface in CONTAINERS:
        return "not full: container empty"
    if surface == "kitchen_queue":
        return "no orders queued"
    return "not stocked: " + surface


static func _label(surface: String) -> String:
    return surface.replace("_", " ")


static func _text(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "impossible: " + form + \
            " cannot occur for " + surface
    match form:
        "present_but_empty":
            if surface in CONTAINERS:
                return "Empty " + _label(surface)
            if surface in PILES:
                return _label(surface) + \
                    " storage empty"
            return "Kitchen queue empty"
        "zero_quantity":
            if surface == "farm_plot_seed":
                return "Assigned seed stock zero"
            if surface == "kitchen_ingredient":
                return "Ingredient stock zero"
            return _label(surface) + " stock zero"
        "unassigned":
            return "No seed assigned to plot"
        "missing_ingredient":
            return "Kitchen ingredient missing"
        "missing":
            if surface in PILES:
                return "No " + _label(surface)
            if surface in CONTAINERS:
                return "No " + _label(surface) + \
                    " available"
            if surface == "farm_plot_seed":
                return "No farm plot"
            if surface == "eater":
                return "Nothing to eat"
            if surface == "drinker":
                return "Nothing to drink"
            return "No kitchen"
        _:
            return _label(surface) + " stock unknown"


static func _count_form(surface: String,
        form: String) -> String:
    if IMPOSSIBLE[surface].has(form):
        return "impossible: no count form"
    if form == "unknown_stock":
        return "blank: unknown, never zero"
    if form == "missing":
        return "omitted: surface absent"
    if form == "unassigned":
        return "explicit none: unassigned"
    if form == "missing_ingredient":
        return "explicit none: ingredient absent"
    return "zero: known empty"


static func _row(surface: String,
        form: String) -> Dictionary:
    var impossible := ""
    if IMPOSSIBLE[surface].has(form):
        impossible = "impossible: " + form + \
            " cannot occur for " + surface
    return {
        "subject_host": "19.52 cited restated none",
        "surface": surface,
        "absence_form": form,
        "subject_surface_class": _class(surface),
        "empty_container_behaviour":
            "empty container or queue retained, " + \
            "never auto-filled, never counts " + \
            "as full" if impossible == "" \
            else impossible,
        "no_target_form":
            "no target named in words" \
            if surface in ["eater", "drinker"] \
            else "target unaffected by this absence",
        "no_owner_form":
            "no owner named in words" \
            if surface in CONTAINERS \
            else "owner unaffected by this absence",
        "no_witness_form":
            "no witness required in words",
        "no_worker_form":
            "no worker assigned to an absent " + \
            "ingredient or seed" \
            if surface in ["kitchen_ingredient",
                "farm_plot_seed"] \
            else "worker unaffected by this absence",
        "missing_entity_reference":
            "explicit absence, never a substitute " + \
            "container, ingredient, seed or food",
        "behaviour": _fate(surface, form),
        "recheck_trigger": _trigger(surface, form),
        "empty_state_text": _text(surface, form),
        "count_form": _count_form(surface, form),
        "negation_wording": _negation(surface, form),
        "persistence_auto_clear":
            "absence persists until its named " + \
            "re-check trigger; never auto-clears",
        "save_load_retire_mode":
            "save, load, retire and mode transfer " + \
            "preserve emptiness as-of the saved " + \
            "moment without refilling containers, " + \
            "inventing stock or reassigning seed; " + \
            "eater or drinker keeps rowed text",
        "default_source":
            "none: no default substituted; a rowed " + \
            "default would name its source and " + \
            "reach consumers marked " + \
            "default-substituted",
        "feedback_surface":
            "stocks, kitchen, farm and one " + \
            "coalesced waiting or cancellation " + \
            "notice naming the absent surface; " + \
            "no polling spam",
        "impossible": impossible,
        "verify_id": VERIFY_ID,
        "interim_label":
            "interim project-chosen non-classic",
    }


# Mechanical evaluation. Null means unknown stock,
# never known-empty. Counts: >0 present, 0 zero.
# assigned_seed: "" unassigned, name assigned,
# null unknown. ingredient: name present count in
# ingredient_count, "" missing ingredient.
static func evaluate(state: Dictionary) -> Dictionary:
    var out := {}
    var containers: Dictionary = state.get(
        "containers", {})
    for surface in CONTAINERS:
        var v = containers.get(surface, null)
        if v == null:
            out[surface] = _verdict(
                surface, "unknown_stock")
        elif int(v) < 0:
            out[surface] = _verdict(surface, "missing")
        elif int(v) == 0:
            out[surface] = _verdict(
                surface, "present_but_empty")
            out[surface]["container_fate"] = str(
                state.get("container_fate",
                    "stored_reusable"))
            out[surface]["counts_as_full"] = false
        else:
            out[surface] = _present(surface)
    var piles: Dictionary = state.get("piles", {})
    for surface in PILES:
        if not bool(state.get(
                surface + "_exists", false)):
            out[surface] = _verdict(surface, "missing")
            continue
        var v = piles.get(surface, null)
        if v == null:
            out[surface] = _verdict(
                surface, "unknown_stock")
        elif int(v) > 0:
            out[surface] = _present(surface)
        elif bool(state.get(
                surface + "_storage_empty", false)):
            out[surface] = _verdict(
                surface, "present_but_empty")
        else:
            out[surface] = _verdict(
                surface, "zero_quantity")
    var queue = state.get("kitchen_queue", null)
    if queue == null:
        out["kitchen_queue"] = _verdict(
            "kitchen_queue", "missing")
    elif (queue as Array).is_empty():
        out["kitchen_queue"] = _verdict(
            "kitchen_queue", "present_but_empty")
    else:
        out["kitchen_queue"] = _present(
            "kitchen_queue")
    var ing = state.get("ingredient", null)
    var ing_count = state.get(
        "ingredient_count", null)
    if ing == null or ing_count == null:
        out["kitchen_ingredient"] = _verdict(
            "kitchen_ingredient", "unknown_stock")
    elif str(ing) == "":
        out["kitchen_ingredient"] = _verdict(
            "kitchen_ingredient",
            "missing_ingredient")
    elif int(ing_count) <= 0:
        out["kitchen_ingredient"] = _verdict(
            "kitchen_ingredient", "zero_quantity")
        out["kitchen_ingredient"]["ingredient"] = \
            str(ing)
    else:
        out["kitchen_ingredient"] = _present(
            "kitchen_ingredient")
    if not bool(state.get("farm_plot_exists",
            false)):
        out["farm_plot_seed"] = _verdict(
            "farm_plot_seed", "missing")
    else:
        var seed = state.get("assigned_seed", null)
        var seed_count = state.get(
            "assigned_seed_count", null)
        if seed == null or seed_count == null:
            out["farm_plot_seed"] = _verdict(
                "farm_plot_seed", "unknown_stock")
        elif str(seed) == "":
            out["farm_plot_seed"] = _verdict(
                "farm_plot_seed", "unassigned")
        elif int(seed_count) <= 0:
            out["farm_plot_seed"] = _verdict(
                "farm_plot_seed", "zero_quantity")
            out["farm_plot_seed"]["assigned_seed"] = \
                str(seed)
        else:
            out["farm_plot_seed"] = _present(
                "farm_plot_seed")
            out["farm_plot_seed"]["assigned_seed"] = \
                str(seed)
    for surface in ["eater", "drinker"]:
        var v = state.get(surface + "_available",
            null)
        if v == null:
            out[surface] = _verdict(
                surface, "unknown_stock")
        elif int(v) > 0:
            out[surface] = _present(surface)
        elif int(v) == 0:
            out[surface] = _verdict(
                surface, "zero_quantity")
        else:
            out[surface] = _verdict(surface, "missing")
    var dflt: Dictionary = state.get(
        "default_substitute", {})
    for surface in dflt:
        if out.has(surface) and not bool(
                out[surface].get("present", false)):
            out[surface]["fate"] = \
                "proceed_default_substituted"
            out[surface]["default_substituted"] = true
            out[surface]["default_source"] = \
                str(dflt[surface])
    var notices: Array = []
    for surface in SURFACES:
        var v: Dictionary = out[surface]
        if not bool(v.get("present", false)) and \
                str(v.get("fate", "")) in [
                    "wait", "wait_queue_open",
                    "suspend_no_substitute",
                    "wait_no_planting_no_default",
                    "wait_search_no_skip"]:
            notices.append(str(v["text"]))
    return {"surfaces": out, "notices": notices,
        "notice_key": "|".join(notices),
        "verify_id": VERIFY_ID}


static func _present(surface: String) -> Dictionary:
    return {"surface": surface, "present": true,
        "form": "present", "fate": "proceed",
        "text": "", "negation": "",
        "count_form": "present count",
        "recheck_trigger": "none",
        "default_substituted": false,
        "default_source": "none"}


static func _verdict(surface: String,
        form: String) -> Dictionary:
    return {"surface": surface, "present": false,
        "form": form, "fate": _fate(surface, form),
        "text": _text(surface, form),
        "negation": _negation(surface, form),
        "count_form": _count_form(surface, form),
        "recheck_trigger": _trigger(surface, form),
        "default_substituted": false,
        "default_source": "none"}
