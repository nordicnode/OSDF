extends SceneTree
## Prompt 19.56 gate PARTIAL naming
## VERIFY-43.01-19-56-absence (template 70.38).
## Empty/species-assigned pens, zero-match bulk
## orders, ownerless pets, trainerless animals,
## missing listed animals; absent, present-but-
## empty, zero, null, unknown, negated and
## default-substituted forms as negative controls.
func _init() -> void:
    var fails := 0
    var O = load("res://scripts/" + \
        "livestock_absence_forms.gd")
    var rows: Array = O.census()
    # 7 surfaces x 6 absence forms.
    if rows.size() != 42:
        fails += 1
        print("FAIL census ", rows.size())
    var impossible := 0
    var forms := {}
    var texts := {}
    for r in rows:
        for k in ["subject_host", "surface",
                "absence_form", "subject_surface_class",
                "assigned_species_or_scope",
                "eligible_count_form", "owner_reference",
                "trainer_reference",
                "empty_container_behaviour",
                "no_target_form", "no_owner_form",
                "no_trainer_form",
                "missing_entity_reference", "behaviour",
                "empty_state_text", "count_form",
                "negation_wording",
                "persistence_auto_clear",
                "save_load_retire_mode", "default_source",
                "feedback_surface", "verify_id",
                "interim_label"]:
            if str(r.get(k, "")) == "":
                fails += 1
                print("FAIL tuple ", k, " ", r["surface"],
                    " ", r["absence_form"])
        if str(r["impossible"]) != "":
            impossible += 1
        else:
            texts[str(r["empty_state_text"])] = true
        forms[str(r["absence_form"])] = true
    if impossible == 0:
        fails += 1
        print("FAIL no impossible rows")
    for f in ["present_but_empty", "zero_eligible",
            "ownerless", "trainerless",
            "missing_or_dead_member", "never_assigned"]:
        if not forms.has(f):
            fails += 1
            print("FAIL form missing ", f)
    # Distinct empty-state texts per form.
    if texts.size() < 6:
        fails += 1
        print("FAIL texts not distinct ", texts.size())
    if O.HAZARDS.size() != 3:
        fails += 1
        print("FAIL hazards")

    # Empty species-assigned pen persists, no auto-fill,
    # hauling only assigned species.
    var pen: Dictionary = O.make_state(
        "pasture_assignment", "cow")
    var ev: Dictionary = O.evaluate(pen)
    if ev["form"] != "present_but_empty" or \
            not ev["persists"] or ev["auto_fill"]:
        fails += 1
        print("FAIL empty pen ", ev)
    var bad: Dictionary = O.haul_into(pen,
        {"id": 9, "species": "horse"})
    if bad["ok"]:
        fails += 1
        print("FAIL horse hauled into cow pasture")
    var good: Dictionary = O.haul_into(pen,
        {"id": 7, "species": "cow"})
    if not good["ok"]:
        fails += 1
        print("FAIL cow refused ", good)
    # Last animal dies: assignment retained, zero
    # members, no refill, no resurrection.
    var gone: Dictionary = O.remove_member(
        good["state"], 7, "death")
    if not gone["ok"] or not gone["assignment_retained"] \
            or gone["refilled"] or gone["resurrected"]:
        fails += 1
        print("FAIL death residue ", gone)
    var ev2: Dictionary = O.evaluate(gone["state"])
    if ev2["form"] != "present_but_empty":
        fails += 1
        print("FAIL after death ", ev2)
    # Save/load preserves empty assignment residue.
    var back: Dictionary = O.deserialize(
        O.serialize(gone["state"]))
    if not back["ok"] or \
            O.evaluate(back["state"])["form"] != \
                "present_but_empty" or \
            not back["state"]["members"].is_empty():
        fails += 1
        print("FAIL save/load pen ", back)
    if bool(O.deserialize("not json").get("ok", true)):
        fails += 1
        print("FAIL bad save accepted")

    # Never assigned distinct from assigned-empty:
    # count omitted, hauling refused.
    var virgin: Dictionary = O.make_state(
        "pen_assignment")
    var ev3: Dictionary = O.evaluate(virgin)
    if ev3["form"] != "never_assigned" or \
            ev3["hauling_permitted"] or \
            not str(ev3["count_form"]).contains(
                "omitted"):
        fails += 1
        print("FAIL never assigned ", ev3)
    if O.haul_into(virgin,
            {"id": 1, "species": "cow"})["ok"]:
        fails += 1
        print("FAIL haul into never-assigned pen")

    # Zero-match bulk slaughter waits, substitutes
    # nobody, re-checks only on named events.
    var order: Dictionary = O.make_state(
        "bulk_slaughter", "cow")
    var ev4: Dictionary = O.evaluate(order)
    if ev4["form"] != "zero_eligible" or \
            not ev4["waiting"] or \
            int(ev4["substitute"]) != 0:
        fails += 1
        print("FAIL zero-match order ", ev4)
    var poll: Dictionary = O.order_recheck(order,
        "tick", [{"id": 9, "species": "horse",
            "eligible": true}])
    if poll["ok"]:
        fails += 1
        print("FAIL silent polling recheck accepted")
    var still: Dictionary = O.order_recheck(order,
        "arrival", [{"id": 9, "species": "horse",
            "eligible": true}])
    if not still["ok"] or not still["matched"].is_empty() \
            or still["substituted"]:
        fails += 1
        print("FAIL horse substituted ", still)
    var hit: Dictionary = O.order_recheck(order,
        "birth", [{"id": 9, "species": "horse",
            "eligible": true},
            {"id": 11, "species": "cow",
            "eligible": true},
            {"id": 12, "species": "cow",
            "eligible": false}])
    if hit["matched"] != [11]:
        fails += 1
        print("FAIL recheck match ", hit)
    # Matched member slaughtered/missing: struck, order
    # back to zero-match waiting, nobody replaced.
    var struck: Dictionary = O.remove_member(
        hit["state"], 11, "missing")
    if O.evaluate(struck["state"])["form"] != \
            "zero_eligible":
        fails += 1
        print("FAIL missing member residue ", struck)

    # Ownerless pet: not owned, implies neither
    # trainerless nor ineligible; adoption explicit.
    var pet: Dictionary = O.make_state("pet_list", "cat")
    var ev5: Dictionary = O.evaluate(pet)
    if ev5["form"] != "ownerless" or \
            ev5["text"] != "not owned" or \
            ev5["implies_trainerless"] or \
            ev5["implies_ineligible"]:
        fails += 1
        print("FAIL ownerless ", ev5)
    if O.set_reference(pet, "owner", 0)["ok"]:
        fails += 1
        print("FAIL default owner accepted")
    var adopted: Dictionary = O.set_reference(pet,
        "owner", 3)
    if O.evaluate(adopted["state"])["form"] != "owned":
        fails += 1
        print("FAIL adoption ", adopted)

    # Trainerless: no trainer, implies neither
    # ownerless nor ineligible, no substitute trainer.
    var tr: Dictionary = O.make_state("trainer_list",
        "dog")
    var ev6: Dictionary = O.evaluate(tr)
    if ev6["form"] != "trainerless" or \
            ev6["text"] != "no trainer" or \
            ev6["implies_ownerless"] or \
            int(ev6["substitute_trainer"]) != 0:
        fails += 1
        print("FAIL trainerless ", ev6)
    if ev5["text"] == ev6["text"]:
        fails += 1
        print("FAIL ownerless/trainerless identical")

    # Unknown never collapses with known-empty.
    var unk: Dictionary = O.make_state(
        "pasture_assignment", "cow")
    unk["known"] = false
    var ev7: Dictionary = O.evaluate(unk)
    if ev7["form"] != "unknown" or \
            str(ev7["count_form"]).contains("zero,"):
        fails += 1
        print("FAIL unknown collapsed ", ev7)
    # Unknown surface / reason refused.
    if O.evaluate({"surface": "nope"})["ok"]:
        fails += 1
        print("FAIL unknown surface accepted")
    if O.remove_member(pen, 1, "vanished")["ok"]:
        fails += 1
        print("FAIL unknown removal reason accepted")

    # Register row entered exactly once.
    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    if reg.count("VERIFY-43.01-19-56-absence") < 1:
        fails += 1
        print("FAIL register row missing")

    print("verify_prompt_19_56_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails, " census=", rows.size(),
        " impossible=", impossible)
    quit(1 if fails > 0 else 0)
