extends SceneTree
## Prompt 19.59 gate PARTIAL naming
## VERIFY-44.01-19-59-symmetry (template 70.39).
## Reciprocal owner/pet, one-way links, trainer
## duty without trainee obligation, pen assignment
## read sides, one-way and asymmetric gate access,
## mirrored pen, forward-only husbandry acts;
## reciprocal, one-way, asymmetric, mirrored and
## sign-flipped forms as negative controls.
func _init() -> void:
    var fails := 0
    var O = load("res://scripts/" + \
        "livestock_symmetry_forms.gd")
    var rows: Array = O.census()
    # 8 surfaces x 4 direction forms.
    if rows.size() != 32:
        fails += 1
        print("FAIL census ", rows.size())
    var impossible := 0
    var forms := {}
    for r in rows:
        for k in ["subject_host", "surface",
                "direction_form",
                "subject_surface_class",
                "animal_identity", "owner_identity",
                "trainer_identity", "pen_identity",
                "act_target_identity",
                "forward_rule", "reverse_rule",
                "back_reference_forward",
                "back_reference_reverse",
                "rendering_forward_side",
                "rendering_reverse_side",
                "reciprocal_obligation",
                "entry_cost_permission",
                "exit_cost_permission",
                "assignment_from_animal_side",
                "assignment_from_pen_side",
                "persistence_save_load_retire_mode",
                "feedback_surface", "verify_id",
                "interim_label"]:
            if str(r.get(k, "")) == "":
                fails += 1
                print("FAIL tuple ", k, " ",
                    r["surface"], " ",
                    r["direction_form"])
        if str(r["impossible"]) != "":
            impossible += 1
        forms[str(r["direction_form"])] = true
    if impossible != 10:
        fails += 1
        print("FAIL impossible count ", impossible)
    for f in ["two_way_reciprocal", "one_way",
            "asymmetric_cost_visibility_access",
            "mirrored_layout_equivalent"]:
        if not forms.has(f):
            fails += 1
            print("FAIL form missing ", f)
    if O.HAZARDS.size() != 4:
        fails += 1
        print("FAIL hazards")

    # Reciprocal owner/pet: both refs, sever from
    # either side removes both together.
    var pet: Dictionary = O.make_link(
        "owner_pet", "two_way_reciprocal", 10, 3)
    if not pet["forward_ref"] or \
            not pet["reverse_ref"]:
        fails += 1
        print("FAIL reciprocal refs ", pet)
    var surf: Dictionary = O.surface(pet)
    if not surf["renders_reciprocal"]:
        fails += 1
        print("FAIL reciprocal surface ", surf)
    var severed: Dictionary = O.sever(pet, "reverse")
    if not severed["ok"] or \
            severed["state"]["forward_ref"] or \
            severed["state"]["reverse_ref"]:
        fails += 1
        print("FAIL reciprocal sever ", severed)
    # Repair restores a damaged reciprocal pair.
    var damaged := pet.duplicate(true)
    damaged["reverse_ref"] = false
    var repaired: Dictionary = O.repair(damaged)
    if not repaired["reverse_ref"]:
        fails += 1
        print("FAIL reciprocal repair ", repaired)

    # One-way link: reverse side blank, may not
    # sever, repair never completes it, save/load
    # preserves one-sided residue.
    var one: Dictionary = O.make_link(
        "owner_pet", "one_way", 10, 3)
    var osurf: Dictionary = O.surface(one)
    if osurf["reverse_side"] != "" or \
            osurf["renders_reciprocal"]:
        fails += 1
        print("FAIL one-way surface ", osurf)
    var rsev: Dictionary = O.sever(one, "reverse")
    if rsev["ok"]:
        fails += 1
        print("FAIL reverse severed one-way")
    var oreap: Dictionary = O.repair(one)
    if oreap["reverse_ref"]:
        fails += 1
        print("FAIL repair completed one-way")
    var loaded: Dictionary = O.save_load(one)
    if loaded.get("form", "") != "one_way" or \
            bool(loaded.get("reverse_ref", true)):
        fails += 1
        print("FAIL save/load one-way ", loaded)

    # Trainer duty does not derive trainee
    # obligation in the one-way row.
    var trow := {}
    for r in rows:
        if r["surface"] == "trainer_trainee" and \
                r["direction_form"] == "one_way":
            trow = r
    if not str(trow.get("reciprocal_obligation",
            "")).contains("no reciprocal"):
        fails += 1
        print("FAIL trainer obligation ", trow)

    # Pen assignment read sides: reciprocal both,
    # one-way animal only, asymmetric pen read-only.
    var pen: Dictionary = O.make_link(
        "pen_pasture_assignment",
        "two_way_reciprocal", 7, 2)
    if not pen["forward_ref"] or \
            not pen["reverse_ref"]:
        fails += 1
        print("FAIL pen reciprocal ", pen)
    var open1: Dictionary = O.make_link(
        "pen_pasture_assignment", "one_way", 7, 2)
    if open1["reverse_ref"]:
        fails += 1
        print("FAIL pen one-way reverse ", open1)

    # Gate access: one-way entry ok exit refused;
    # asymmetric exit costs more; reciprocal equal.
    var gate: Dictionary = O.make_link(
        "gate_ramp_access", "one_way", 7, 2)
    if not O.traverse(gate, "entry")["ok"] or \
            O.traverse(gate, "exit")["ok"]:
        fails += 1
        print("FAIL one-way gate")
    var asym: Dictionary = O.make_link(
        "gate_ramp_access",
        "asymmetric_cost_visibility_access", 7, 2)
    if int(O.traverse(asym, "entry")["cost"]) == \
            int(O.traverse(asym, "exit")["cost"]):
        fails += 1
        print("FAIL asymmetric costs equal")
    var rsev2: Dictionary = O.sever(asym, "reverse")
    if rsev2["ok"]:
        fails += 1
        print("FAIL read-only reverse severed")

    # Mirrored pen: assignments and direction costs
    # unchanged, only the mirrored flag flips.
    var mir: Dictionary = O.mirror(pen)
    if mir["forward_id"] != pen["forward_id"] or \
            mir["reverse_id"] != pen["reverse_id"] or \
            mir["entry_cost"] != pen["entry_cost"] or \
            mir["exit_cost"] != pen["exit_cost"] or \
            mir["mirrored"] == pen["mirrored"]:
        fails += 1
        print("FAIL mirror changed assignment ", mir)

    # Husbandry acts forward-only; slaughter has no
    # inverse; unknown act refused.
    for act in ["milking_act", "shearing_act",
            "slaughter_act", "training_act"]:
        var fwd: Dictionary = O.husbandry(act, 5, 7)
        var rev: Dictionary = O.husbandry(
            act, 5, 7, true)
        if not fwd["ok"] or fwd["undo_exists"] or \
                rev["ok"]:
            fails += 1
            print("FAIL act direction ", act)
    if O.husbandry("gelding_act", 5, 7)["ok"]:
        fails += 1
        print("FAIL unknown act accepted")

    # Break events break both directions; unknown
    # event and impossible combination refused.
    for ev in ["death", "sale", "reassignment",
            "pen_deletion", "trainer_loss"]:
        var br: Dictionary = O.break_link(pet, ev)
        if not br["ok"] or \
                br["state"]["forward_ref"] or \
                br["state"]["reverse_ref"]:
            fails += 1
            print("FAIL break ", ev)
    if O.break_link(pet, "escape")["ok"]:
        fails += 1
        print("FAIL unknown break accepted")
    if O.make_link("slaughter_act",
            "two_way_reciprocal", 5, 7)["ok"]:
        fails += 1
        print("FAIL reciprocal slaughter accepted")
    if O.make_link("owner_pet",
            "mirrored_layout_equivalent",
            10, 3)["ok"]:
        fails += 1
        print("FAIL mirrored owner accepted")

    print("verify_prompt_19_59_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails, " census=", rows.size())
    quit(1 if fails > 0 else 0)
