extends SceneTree
## Prompt 19.58 gate PARTIAL naming
## VERIFY-43.03-19-58-absence (template 70.38).
## Empty containers, zero stocks, no ingredient,
## unassigned versus zero-stock seed; absent,
## present-but-empty, zero, null, unknown, negated
## and default-substituted negative controls.
func _init() -> void:
    var fails := 0
    var O = load("res://scripts/" + \
        "food_seed_absence_forms.gd")
    var rows: Array = O.census()
    if rows.size() != 60:
        fails += 1
        print("FAIL census ", rows.size())
    var impossible := 0
    var texts := {}
    for r in rows:
        for k in ["subject_host", "surface",
                "absence_form",
                "subject_surface_class",
                "empty_container_behaviour",
                "no_target_form", "no_owner_form",
                "no_witness_form", "no_worker_form",
                "missing_entity_reference",
                "behaviour", "recheck_trigger",
                "empty_state_text", "count_form",
                "negation_wording",
                "persistence_auto_clear",
                "save_load_retire_mode",
                "default_source", "feedback_surface",
                "verify_id", "interim_label"]:
            if str(r.get(k, "")) == "":
                fails += 1
                print("FAIL tuple ", k, " ",
                    r["surface"], " ",
                    r["absence_form"])
        if str(r["impossible"]) != "":
            impossible += 1
        else:
            texts[str(r["empty_state_text"])] = true
    if impossible == 0:
        fails += 1
        print("FAIL no impossible rows")
    if texts.size() < 20:
        fails += 1
        print("FAIL texts not distinct ",
            texts.size())
    if O.HAZARDS.size() != 3:
        fails += 1
        print("FAIL hazards")
    var empty := {
        "containers": {"container_barrel": 0,
            "container_bin": 0},
        "container_fate": "hauled_to_stockpile",
        "food_stockpile_exists": true,
        "drink_stockpile_exists": true,
        "seed_stockpile_exists": true,
        "food_stockpile_storage_empty": true,
        "piles": {"food_stockpile": 0,
            "drink_stockpile": 0,
            "seed_stockpile": 0},
        "kitchen_queue": [],
        "ingredient": "",
        "ingredient_count": 0,
        "farm_plot_exists": true,
        "assigned_seed": "",
        "assigned_seed_count": 0,
        "eater_available": 0,
        "drinker_available": -1}
    var e: Dictionary = O.evaluate(empty)
    var s: Dictionary = e["surfaces"]
    var checks := [
        ["container_barrel", "present_but_empty",
            "retain_empty_reusable"],
        ["food_stockpile", "present_but_empty",
            "wait"],
        ["drink_stockpile", "zero_quantity",
            "wait"],
        ["kitchen_queue", "present_but_empty",
            "wait_queue_open"],
        ["kitchen_ingredient", "missing_ingredient",
            "suspend_no_substitute"],
        ["farm_plot_seed", "unassigned",
            "wait_no_planting_no_default"],
        ["eater", "zero_quantity",
            "wait_search_no_skip"],
        ["drinker", "missing",
            "wait_search_no_skip"]]
    for c in checks:
        if str(s[c[0]]["form"]) != c[1] or \
                str(s[c[0]]["fate"]) != c[2]:
            fails += 1
            print("FAIL empty ", c[0], " ", s[c[0]])
    if bool(s["container_barrel"].get(
            "counts_as_full", true)) or \
            str(s["container_barrel"].get(
                "container_fate", "")) != \
                "hauled_to_stockpile":
        fails += 1
        print("FAIL container fate")
    # Negations separate: edible/plantable/permitted.
    if str(s["eater"]["negation"]) == \
            str(s["farm_plot_seed"]["negation"]) or \
            str(s["farm_plot_seed"]["negation"]) == \
            str(s["kitchen_ingredient"][
                "negation"]):
        fails += 1
        print("FAIL negations merged")
    # Assigned-but-zero differs from unassigned,
    # seed named, no default.
    var zero_seed := empty.duplicate(true)
    zero_seed["assigned_seed"] = "plump helmet"
    var zs: Dictionary = O.evaluate(
        zero_seed)["surfaces"]["farm_plot_seed"]
    if str(zs["form"]) != "zero_quantity" or \
            str(zs["text"]) == \
            str(s["farm_plot_seed"]["text"]) or \
            str(zs.get("assigned_seed", "")) != \
            "plump helmet" or \
            bool(zs["default_substituted"]):
        fails += 1
        print("FAIL zero seed ", zs)
    # Absent piles/plot/kitchen differ from empty.
    var absent := empty.duplicate(true)
    absent["food_stockpile_exists"] = false
    absent["farm_plot_exists"] = false
    absent["kitchen_queue"] = null
    var a: Dictionary = O.evaluate(absent)[
        "surfaces"]
    if str(a["food_stockpile"]["text"]) == \
            str(s["food_stockpile"]["text"]) or \
            str(a["farm_plot_seed"]["form"]) != \
            "missing" or \
            str(a["kitchen_queue"]["count_form"]) == \
            str(s["kitchen_queue"]["count_form"]):
        fails += 1
        print("FAIL absent merged with empty")
    # Unknown/null never known-empty.
    var unk := empty.duplicate(true)
    unk["containers"] = {"container_barrel": null,
        "container_bin": 0}
    unk["piles"] = {"food_stockpile": null,
        "drink_stockpile": 0, "seed_stockpile": 0}
    unk["ingredient"] = null
    unk["assigned_seed"] = null
    unk["eater_available"] = null
    var u: Dictionary = O.evaluate(unk)["surfaces"]
    for surface in ["container_barrel",
            "food_stockpile", "kitchen_ingredient",
            "farm_plot_seed", "eater"]:
        if str(u[surface]["form"]) != \
                "unknown_stock" or \
                str(u[surface]["fate"]) != \
                "no_change_recheck_on_observation" \
                or not str(u[surface][
                    "count_form"]).begins_with(
                    "blank"):
            fails += 1
            print("FAIL unknown ", surface, " ",
                u[surface])
    # Present control proceeds, no notices.
    var full := {
        "containers": {"container_barrel": 5,
            "container_bin": 3},
        "food_stockpile_exists": true,
        "drink_stockpile_exists": true,
        "seed_stockpile_exists": true,
        "piles": {"food_stockpile": 10,
            "drink_stockpile": 10,
            "seed_stockpile": 10},
        "kitchen_queue": ["cook"],
        "ingredient": "plump helmet",
        "ingredient_count": 4,
        "farm_plot_exists": true,
        "assigned_seed": "plump helmet",
        "assigned_seed_count": 4,
        "eater_available": 2,
        "drinker_available": 2}
    var f: Dictionary = O.evaluate(full)
    if not (f["notices"] as Array).is_empty():
        fails += 1
        print("FAIL full notices ", f["notices"])
    for surface in f["surfaces"]:
        if str(f["surfaces"][surface]["fate"]) != \
                "proceed":
            fails += 1
            print("FAIL full ", surface)
    # Default substitution marked, source named,
    # never presented as present.
    var dflt := empty.duplicate(true)
    dflt["default_substitute"] = {
        "farm_plot_seed": "dimble seed"}
    var d: Dictionary = O.evaluate(dflt)[
        "surfaces"]["farm_plot_seed"]
    if not bool(d["default_substituted"]) or \
            str(d["default_source"]) != \
            "dimble seed" or bool(d["present"]):
        fails += 1
        print("FAIL default marking ", d)
    if str(O.evaluate(empty)["notice_key"]) != \
            str(e["notice_key"]):
        fails += 1
        print("FAIL notice key unstable")
    var rt = JSON.parse_string(JSON.stringify(empty))
    var r: Dictionary = O.evaluate(rt)["surfaces"]
    for surface in s:
        if str(r[surface]["form"]) != \
                str(s[surface]["form"]) or \
                str(r[surface]["fate"]) != \
                str(s[surface]["fate"]):
            fails += 1
            print("FAIL save/load ", surface)
    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    if reg.count(
            "ID: VERIFY-43.03-19-58-absence") != 1:
        fails += 1
        print("FAIL register row count")
    print("verify_prompt_19_58_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails, " census=", rows.size(),
        " impossible=", impossible)
    quit(1 if fails > 0 else 0)
