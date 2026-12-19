extends SceneTree
## Prompt 19.62 gate PARTIAL naming
## VERIFY-45.01-19-62-boundary (template 70.40).
## Pasture/pen capacity-1, capacity, capacity+1;
## grazers crossing saturation both ways with
## hysteresis; readiness threshold-1/at/+1 and
## latch; trainer cap queue; edge ownership;
## loss events; persistence. Negative controls
## approach every threshold from both sides.
func _init() -> void:
    var fails := 0
    var O = load("res://scripts/" +
        "livestock_boundary_forms.gd")
    var rows: Array = O.census()
    if rows.size() != 64:
        fails += 1
        print("FAIL census ", rows.size())
    var impossible := 0
    var forms := {}
    for r in rows:
        for k in ["subject_host", "surface",
                "boundary_form",
                "subject_value_class",
                "animal_identity",
                "pasture_identity", "pen_identity",
                "trainer_identity",
                "edge_tile_identity",
                "threshold_value", "threshold_unit",
                "behaviour_below",
                "behaviour_exactly_at",
                "behaviour_above",
                "approach_from_below",
                "approach_from_above",
                "edge_ownership", "overflow_fate",
                "rounding",
                "persistence_save_load_retire_mode",
                "feedback_surface", "verify_id",
                "interim_label"]:
            if str(r.get(k, "")) == "":
                fails += 1
                print("FAIL tuple ", k, " ",
                    r["surface"], " ",
                    r["boundary_form"])
        if str(r["impossible"]) != "":
            impossible += 1
        forms[str(r["boundary_form"])] = true
    # 2+2+2+3+1+1+3+3 impossible combinations.
    if impossible != 17:
        fails += 1
        print("FAIL impossible count ", impossible)
    for f in ["inclusive_edge", "exclusive_edge",
            "cliff", "gradient", "cap", "floor",
            "saturation", "hysteresis_dead_band"]:
        if not forms.has(f):
            fails += 1
            print("FAIL form missing ", f)
    if O.HAZARDS.size() != 4:
        fails += 1
        print("FAIL hazards")

    # Capacity: 40-tile pasture C=10, pen C=20.
    if O.capacity("pasture_capacity", 40) != 10:
        fails += 1
        print("FAIL pasture capacity")
    if O.capacity("pen_capacity", 41) != 20:
        fails += 1
        print("FAIL pen capacity floor")
    var assigned: Array = []
    for id in range(1, 10):
        assigned = O.admit(10, assigned, id)["assigned"]
    # capacity-1 = 9, edge animal fills exactly.
    var edge: Dictionary = O.admit(10, assigned, 10)
    if not edge["ok"] or not edge["full"] or \
            int(edge["count"]) != 10:
        fails += 1
        print("FAIL exact capacity ", edge)
    assigned = edge["assigned"]
    # capacity+1 refused, unassigned, no wrap,
    # nobody displaced.
    var over: Dictionary = O.admit(10, assigned, 11)
    if over["ok"] or int(over["count"]) != 10 or \
            over["assigned"].has(11) or \
            not over["assigned"].has(1):
        fails += 1
        print("FAIL past capacity ", over)
    var dup: Dictionary = O.admit(10, assigned, 5)
    if dup["ok"]:
        fails += 1
        print("FAIL duplicate admit")

    # Grazing both ways: 40 tiles, support 10.
    var g10: Dictionary = O.grazing(40, 10, false)
    if g10["saturated"] or \
            int(g10["intake_percent"]) != 100 or \
            str(g10["state"]) != "fed":
        fails += 1
        print("FAIL at saturation edge ", g10)
    var g11: Dictionary = O.grazing(40, 11, false)
    if not g11["saturated"] or \
            int(g11["intake_percent"]) != 90 or \
            str(g11["state"]) != "hungry":
        fails += 1
        print("FAIL gradient step ", g11)
    var g21: Dictionary = O.grazing(40, 21, false)
    if int(g21["intake_percent"]) != 47 or \
            str(g21["state"]) != "starving":
        fails += 1
        print("FAIL starving cliff ", g21)
    # Approach from above: dead band 8..10 stays
    # saturated, recovery only at 7.
    for n in [10, 9, 8]:
        var g: Dictionary = O.grazing(40, n, true)
        if not g["saturated"]:
            fails += 1
            print("FAIL dead band ", n, " ", g)
    var g7: Dictionary = O.grazing(40, 7, true)
    if g7["saturated"] or \
            int(g7["loss_crossing_grazers"]) != 11 or \
            int(g7["recovery_crossing_grazers"]) != 7:
        fails += 1
        print("FAIL recovery ", g7)

    # Trainer cap 3: fourth waits, none dropped,
    # completion promotes queue head in order.
    var active: Array = []
    var queue: Array = []
    for id in [1, 2, 3, 4, 5]:
        var e: Dictionary = O.trainer_enqueue(
            3, active, queue, id)
        active = e["active"]
        queue = e["queue"]
    if active.size() != 3 or queue != [4, 5]:
        fails += 1
        print("FAIL trainer queue ", active, queue)
    var done: Dictionary = O.trainer_complete(
        active, queue, 2)
    if int(done["promoted"]) != 4 or \
            done["queue"] != [5]:
        fails += 1
        print("FAIL trainer promote ", done)

    # Readiness threshold-1/at/+1 and latch.
    for kind in ["milking_readiness",
            "shearing_readiness"]:
        var thr := 100 if kind == \
            "milking_readiness" else 300
        if O.readiness(kind, thr - 1, false)["ready"]:
            fails += 1
            print("FAIL ready below ", kind)
        if not O.readiness(kind, thr, false)["ready"]:
            fails += 1
            print("FAIL ready at ", kind)
        if not O.readiness(
                kind, thr + 1, false)["ready"]:
            fails += 1
            print("FAIL ready above ", kind)
        # Latched: condition drop does not unready;
        # only the consuming act resets.
        var latched: Dictionary = O.readiness(
            kind, thr - 50, true)
        if not latched["ready"]:
            fails += 1
            print("FAIL latch ", kind)
        var spent: Dictionary = O.readiness(
            kind, thr + 50, true, true)
        if spent["ready"] or int(spent["value"]) != 0:
            fails += 1
            print("FAIL consumed ", kind)

    # Eligibility cliffs both sides.
    for kind in ["slaughter_eligibility",
            "training_eligibility"]:
        if O.eligibility(kind, 364)["eligible"]:
            fails += 1
            print("FAIL eligible below ", kind)
        if not O.eligibility(kind, 365)["eligible"]:
            fails += 1
            print("FAIL eligible at ", kind)
        if not O.eligibility(kind, 366)["eligible"]:
            fails += 1
            print("FAIL eligible above ", kind)

    # Edge ownership: overlapping pens, forage
    # counted once, first claim owns shared tile.
    var own: Dictionary = O.edge_ownership([
        {"id": 1, "tiles": ["0,0", "1,0", "2,0"]},
        {"id": 2, "tiles": ["2,0", "3,0"]}])
    if int(own["forage_tiles_counted_once"]) != 4 or \
            int(own["owners"]["2,0"]) != 1 or \
            own["shared_tiles"] != ["2,0"]:
        fails += 1
        print("FAIL edge ownership ", own)

    # Loss events move counts across edges.
    var state := {"assigned": [1, 2, 3],
        "active": [4, 5], "queue": [6],
        "unassigned": [], "saturated": true,
        "milk_ready": true}
    var death: Dictionary = O.apply_loss(
        state, "death", 2)
    if death["state"]["assigned"] != [1, 3]:
        fails += 1
        print("FAIL death frees slot ", death)
    # Freed slot admits exactly one more.
    var refill: Dictionary = O.admit(
        3, death["state"]["assigned"], 7)
    if not refill["ok"] or not refill["full"]:
        fails += 1
        print("FAIL refill ", refill)
    var pen_gone: Dictionary = O.apply_loss(
        state, "pen_deletion", 0)
    if pen_gone["state"]["assigned"].size() != 0 or \
            pen_gone["state"]["unassigned"] != [1, 2, 3]:
        fails += 1
        print("FAIL pen deletion ", pen_gone)
    var trainer_gone: Dictionary = O.apply_loss(
        state, "trainer_loss", 0)
    if trainer_gone["state"]["active"].size() != 0 or \
            trainer_gone["state"]["queue"] != [4, 5, 6]:
        fails += 1
        print("FAIL trainer loss ", trainer_gone)
    if O.apply_loss(state, "bogus", 1)["ok"]:
        fails += 1
        print("FAIL unknown event accepted")

    # Persistence: counts, saturation and latch
    # survive; restore past capacity refused.
    var saved: Dictionary = O.persist(state)
    var restored: Dictionary = O.restore(saved, 3)
    if not restored["ok"] or \
            restored["state"]["assigned"].size() != 3 or \
            not restored["state"]["saturated"] or \
            not restored["state"]["milk_ready"]:
        fails += 1
        print("FAIL persistence ", restored)
    if O.restore(saved, 2)["ok"]:
        fails += 1
        print("FAIL restore past capacity")

    print("verify_prompt_19_62_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails, " census=", rows.size())
    quit(0 if fails == 0 else 1)
