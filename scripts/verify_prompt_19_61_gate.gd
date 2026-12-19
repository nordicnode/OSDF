extends SceneTree
## Prompt 19.61 gate PARTIAL naming
## VERIFY-44.03-19-61-symmetry (template 70.39).
## Planting/harvest asymmetry, container access
## direction, irreversible cooking, give/take
## directed edges, mirrored layout equivalence;
## reciprocal, one-way, asymmetric, mirrored and
## sign-flipped negative controls.
func _init() -> void:
    var fails := 0
    var O = load("res://scripts/" + \
        "food_seed_symmetry_forms.gd")
    var rows: Array = O.census()
    if rows.size() != 20:
        fails += 1
        print("FAIL census ", rows.size())
    var impossible := 0
    var ruled := 0
    for r in rows:
        for k in ["subject_host", "surface",
                "direction_form",
                "subject_surface_class",
                "forward_rule", "reverse_rule",
                "forward_rate", "reverse_rate",
                "forward_permission",
                "reverse_permission",
                "input_identity", "output_identity",
                "gain_loss_sign", "orientation",
                "back_reference",
                "rendering_per_side",
                "reciprocal_obligation",
                "persistence", "breakage",
                "feedback_surface", "verify_id",
                "interim_label"]:
            if str(r.get(k, "")) == "":
                fails += 1
                print("FAIL tuple ", k, " ",
                    r["surface"], " ",
                    r["direction_form"])
        if str(r["impossible"]) != "":
            impossible += 1
        else:
            ruled += 1
    if ruled != 5 or impossible != 15:
        fails += 1
        print("FAIL ruled/impossible ", ruled,
            " ", impossible)
    if O.HAZARDS.size() != 4:
        fails += 1
        print("FAIL hazards")
    # Planting never refunds at par; harvest
    # returns no seed itself; brew returns seed
    # per crop unit at asymmetric rate.
    var brew: Dictionary = O.plant_cycle(4, 3, "brew")
    if not bool(brew["ok"]) or \
            int(brew["seeds_consumed"]) != 4 or \
            int(brew["seed_refunded"]) != 0 or \
            int(brew["crop"]) != 12 or \
            int(brew["seed_from_harvest"]) != 0 or \
            int(brew["seed_returned_by_process"]) != 12 or \
            int(brew["drink"]) != 60 or \
            bool(brew["planted_item_recreated"]):
        fails += 1
        print("FAIL brew cycle ", brew)
    var cook: Dictionary = O.plant_cycle(4, 3, "cook")
    if int(cook["seed_returned_by_process"]) != 0:
        fails += 1
        print("FAIL cook seed ", cook)
    var mill: Dictionary = O.plant_cycle(2, 5, "mill")
    if int(mill["seed_returned_by_process"]) != 10:
        fails += 1
        print("FAIL mill seed ", mill)
    if bool(O.plant_cycle(-1, 3, "brew")["ok"]) or \
            bool(O.plant_cycle(1, 3, "uncook")["ok"]):
        fails += 1
        print("FAIL negative/unknown accepted")
    # Cooking irreversible, no reverse route.
    for recipe in ["cook", "brew", "mill"]:
        if bool(O.kitchen_reverse(recipe)["ok"]):
            fails += 1
            print("FAIL reverse ", recipe)
    # Container access direction.
    if not bool(O.container_access(
            "put_in", true, true)["ok"]) or \
            not bool(O.container_access(
            "read_from_container",
            false, false)["ok"]) or \
            bool(O.container_access(
            "take_out", true, false)["ok"]) or \
            bool(O.container_access(
            "take_out", false, true)["ok"]) or \
            not bool(O.container_access(
            "take_out", false, false)["ok"]) or \
            bool(O.container_access(
            "read_from_item", false, false)["ok"]) or \
            bool(O.container_access(
            "peek", false, false)["ok"]):
        fails += 1
        print("FAIL container access")
    # Give/take directed edges: give-only,
    # reciprocal pair as two edges, deletion of
    # one leaves the other.
    var give_only: Array = [
        {"from": "A", "to": "B"}]
    if not O.can_haul(give_only, "A", "B") or \
            O.can_haul(give_only, "B", "A"):
        fails += 1
        print("FAIL give-only conflated")
    var pair: Array = [{"from": "A", "to": "B"},
        {"from": "B", "to": "A"}]
    var after: Array = O.delete_edge(pair, "A", "B")
    if O.can_haul(after, "A", "B") or \
            not O.can_haul(after, "B", "A") or \
            after.size() != 1:
        fails += 1
        print("FAIL edge deletion ", after)
    # Mirrored layout: same yield/acceptance,
    # coordinates reflected, sign flipped.
    var tiles: Array = [
        {"x": 0, "y": 0, "yield": 3},
        {"x": 1, "y": 0, "yield": 5},
        {"x": 3, "y": 2, "yield": 7}]
    var mir: Dictionary = O.mirrored_layout(tiles, 4)
    if int(mir["total_yield"]) != 15 or \
            int(mir["accepts"]) != 3 or \
            int(mir["orientation_sign"]) != -1 or \
            int(mir["tiles"][0]["x"]) != 3 or \
            int(mir["tiles"][2]["x"]) != 0:
        fails += 1
        print("FAIL mirrored ", mir)
    var mir2: Dictionary = O.mirrored_layout(
        mir["tiles"], 4)
    if int(mir2["tiles"][0]["x"]) != 0 or \
            int(mir2["total_yield"]) != 15:
        fails += 1
        print("FAIL double mirror ", mir2)
    # Save/load preserves edges and orientation
    # without completing a reverse link.
    var state := {"edges": give_only,
        "orientation_sign": -1,
        "consumed_seed": 4}
    var rt = JSON.parse_string(JSON.stringify(state))
    if O.can_haul(rt["edges"], "B", "A") or \
            not O.can_haul(rt["edges"], "A", "B") or \
            int(rt["orientation_sign"]) != -1 or \
            int(rt["consumed_seed"]) != 4:
        fails += 1
        print("FAIL save/load ", rt)
    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    if reg.count(
            "ID: VERIFY-44.03-19-61-symmetry") != 1:
        fails += 1
        print("FAIL register row count")
    print("verify_prompt_19_61_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails, " census=", rows.size(),
        " impossible=", impossible)
    quit(1 if fails > 0 else 0)
