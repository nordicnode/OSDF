extends SceneTree
## Prompt 19.63 gate PARTIAL naming
## VERIFY-45.02-19-63-boundary (template 70.40).
## Severity/blood/pain threshold-1, at, +1 from
## worsening and healing; rest/traction hysteresis;
## bed/zone capacity edges and queue; ownership;
## loss events; persistence. Negative controls
## approach every threshold from both sides.
func _init() -> void:
    var fails := 0
    var O = load("res://scripts/" +
        "patient_boundary_forms.gd")
    var rows: Array = O.census()
    if rows.size() != 90:
        fails += 1
        print("FAIL census ", rows.size())
    var impossible := 0
    var forms := {}
    for r in rows:
        for k in ["subject_host", "surface",
                "boundary_form",
                "subject_value_class",
                "patient_identity",
                "wound_identity",
                "body_part_identity",
                "bed_identity", "zone_identity",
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
    if impossible != 27:
        fails += 1
        print("FAIL impossible count ", impossible)
    for f in ["inclusive_edge", "exclusive_edge",
            "cliff", "gradient", "cap", "floor",
            "saturation", "overflow_refusal",
            "hysteresis_dead_band"]:
        if not forms.has(f):
            fails += 1
            print("FAIL form missing ", f)
    if O.HAZARDS.size() != 4:
        fails += 1
        print("FAIL hazards")

    # Eligibility cliffs threshold-1/at/+1.
    for pair in [["diagnosis_eligibility", 10],
            ["surgery_eligibility", 60],
            ["traction_eligibility", 50],
            ["wound_severity", 60],
            ["pain_level", 50]]:
        var kind := str(pair[0])
        var thr := int(pair[1])
        if O.classify(kind, thr - 1)["active"]:
            fails += 1
            print("FAIL below ", kind)
        var at: Dictionary = O.classify(kind, thr)
        if not at["active"] or \
                str(at["side"]) != "exactly_at":
            fails += 1
            print("FAIL at ", kind, " ", at)
        if not O.classify(kind, thr + 1)["active"]:
            fails += 1
            print("FAIL above ", kind)
    # Low-side surfaces: blood critical, recovery.
    if O.classify("blood_level", 26)["active"]:
        fails += 1
        print("FAIL blood above critical")
    if not O.classify("blood_level", 25)["active"]:
        fails += 1
        print("FAIL blood at critical")
    if not O.classify("blood_level", 24)["active"]:
        fails += 1
        print("FAIL blood below critical")
    if O.classify("recovery_exit", 21)["active"]:
        fails += 1
        print("FAIL recovery above exit")
    if not O.classify("recovery_exit", 20)["active"]:
        fails += 1
        print("FAIL recovery at exit")
    if O.classify("bogus", 1)["ok"]:
        fails += 1
        print("FAIL unknown surface accepted")

    # Gradient bands and saturation, no wrap.
    for pair in [[0, "none"], [9, "minor"],
            [10, "moderate"], [39, "moderate"],
            [40, "serious"], [59, "serious"],
            [60, "critical"], [100, "critical"]]:
        var b: Dictionary = O.severity_band(
            int(pair[0]))
        if str(b["band"]) != str(pair[1]):
            fails += 1
            print("FAIL band ", pair, " ", b)
    var sat: Dictionary = O.severity_band(140)
    if int(sat["severity"]) != 100 or \
            int(sat["discarded"]) != 40:
        fails += 1
        print("FAIL saturation ", sat)
    var neg: Dictionary = O.severity_band(-5)
    if int(neg["severity"]) != 0 or \
            int(neg["discarded"]) != 5:
        fails += 1
        print("FAIL floor ", neg)

    # Blood gradient and death cliff at exactly 0.
    for pair in [[100, "stable"], [51, "stable"],
            [50, "weakened"], [26, "weakened"],
            [25, "critical"], [1, "critical"],
            [0, "dead"]]:
        var bs: Dictionary = O.blood_state(
            int(pair[0]))
        if str(bs["state"]) != str(pair[1]):
            fails += 1
            print("FAIL blood ", pair, " ", bs)
    if not O.blood_state(1)["alive"] or \
            O.blood_state(0)["alive"]:
        fails += 1
        print("FAIL death cliff")
    # Percent floors before comparison.
    if O.percent_floor(1, 3) != 33 or \
            O.percent_floor(2, 3) != 66 or \
            O.percent_floor(5, 0) != 0:
        fails += 1
        print("FAIL percent floor")

    # Rest hysteresis both directions: entry
    # pain 50, dead band stays resting, exit only
    # pain<=30 and severity<=20.
    if O.rest_state(49, 39, false)["resting"]:
        fails += 1
        print("FAIL rest below entry")
    if not O.rest_state(50, 0, false)["resting"]:
        fails += 1
        print("FAIL rest at pain entry")
    if not O.rest_state(0, 40, false)["resting"]:
        fails += 1
        print("FAIL rest at severity entry")
    for pair in [[49, 39], [31, 20], [30, 21],
            [40, 30]]:
        if not O.rest_state(int(pair[0]),
                int(pair[1]), true)["resting"]:
            fails += 1
            print("FAIL rest dead band ", pair)
    if O.rest_state(30, 20, true)["resting"]:
        fails += 1
        print("FAIL rest exit at values")
    if O.rest_state(29, 19, true)["resting"]:
        fails += 1
        print("FAIL rest exit below values")
    # Same values, opposite approach, opposite
    # outcome inside the dead band.
    if O.rest_state(40, 30, false)["resting"] == \
            O.rest_state(40, 30, true)["resting"]:
        fails += 1
        print("FAIL rest approach pair")

    # Traction hysteresis entry 50 exit 35.
    if O.traction_state(49, false)["traction"]:
        fails += 1
        print("FAIL traction below entry")
    if not O.traction_state(50, false)["traction"]:
        fails += 1
        print("FAIL traction at entry")
    for v in [49, 40, 36]:
        if not O.traction_state(v, true)["traction"]:
            fails += 1
            print("FAIL traction dead band ", v)
    if O.traction_state(35, true)["traction"]:
        fails += 1
        print("FAIL traction exit at 35")
    if O.traction_state(34, true)["traction"]:
        fails += 1
        print("FAIL traction exit below 35")

    # Bed capacity: edge fills, one past queues,
    # nobody displaced or dropped.
    var assigned: Array = []
    var queue: Array = []
    for id in range(1, 3):
        var a: Dictionary = O.admit(
            3, assigned, queue, id)
        assigned = a["assigned"]
        queue = a["queue"]
    if assigned != [1, 2] or queue != []:
        fails += 1
        print("FAIL below capacity ", assigned)
    var edge: Dictionary = O.admit(
        3, assigned, queue, 3)
    if not edge["ok"] or not edge["full"] or \
            edge["assigned"] != [1, 2, 3]:
        fails += 1
        print("FAIL exact capacity ", edge)
    assigned = edge["assigned"]
    queue = edge["queue"]
    var over: Dictionary = O.admit(
        3, assigned, queue, 4)
    if str(over["reason"]) != "queued_full" or \
            over["assigned"] != [1, 2, 3] or \
            over["queue"] != [4] or \
            int(over["discarded"]) != 0:
        fails += 1
        print("FAIL past capacity ", over)
    queue = over["queue"]
    if O.admit(3, assigned, queue, 4)["ok"]:
        fails += 1
        print("FAIL duplicate admit")
    var freed: Dictionary = O.discharge(
        assigned, queue, 2)
    if freed["assigned"] != [1, 3, 4] or \
            int(freed["promoted"]) != 4 or \
            freed["queue"] != []:
        fails += 1
        print("FAIL discharge promote ", freed)
    # Zone capacity floors tiles/4.
    if O.zone_capacity(41) != 10 or \
            O.zone_capacity(40) != 10 or \
            O.zone_capacity(3) != 0:
        fails += 1
        print("FAIL zone capacity floor")

    # Edge ownership counted once, first claim.
    var own: Dictionary = O.edge_ownership([
        {"id": 1, "tiles": ["0,0", "1,0", "2,0"]},
        {"id": 2, "tiles": ["2,0", "3,0"]}])
    if int(own["places_counted_once"]) != 4 or \
            int(own["owners"]["2,0"]) != 1 or \
            own["shared_tiles"] != ["2,0"]:
        fails += 1
        print("FAIL edge ownership ", own)

    # Loss events move counts across edges.
    var state := {"assigned": [1, 2, 3],
        "queue": [4], "resting": [2],
        "unassigned": [], "capacity": 3,
        "treater": 9, "severity": 60,
        "blood": 25, "pain": 50}
    var death: Dictionary = O.apply_loss(
        state, "death", 2)
    if death["state"]["assigned"] != [1, 3, 4] or \
            death["state"]["resting"] != []:
        fails += 1
        print("FAIL death frees bed ", death)
    var treater: Dictionary = O.apply_loss(
        state, "treater_loss", 0)
    if treater["state"]["assigned"] != [1, 2, 3] or \
            int(treater["state"]["treater"]) != -1:
        fails += 1
        print("FAIL treater loss ", treater)
    var zone_gone: Dictionary = O.apply_loss(
        state, "zone_deletion", 0)
    if zone_gone["state"]["assigned"].size() != 0 or \
            zone_gone["state"]["unassigned"] != \
            [1, 2, 3]:
        fails += 1
        print("FAIL zone deletion ", zone_gone)
    if O.apply_loss(state, "bogus", 1)["ok"]:
        fails += 1
        print("FAIL unknown event accepted")
    # Input state never mutated.
    if state["assigned"] != [1, 2, 3]:
        fails += 1
        print("FAIL input mutated")

    # Persistence: severity, latch, dead band and
    # counts survive; restore past capacity refused.
    var saved: Dictionary = O.persist(state)
    var restored: Dictionary = O.restore(saved, 3)
    if not restored["ok"] or \
            restored["state"]["assigned"].size() != 3 or \
            int(restored["state"]["severity"]) != 60 or \
            restored["state"]["resting"].size() != 1 or int(restored["state"]["resting"][0]) != 2:
        fails += 1
        print("FAIL persistence ", restored)
    if O.restore(saved, 2)["ok"]:
        fails += 1
        print("FAIL restore past capacity")

    # Wiring delegate.
    var H = load("res://scripts/health_screen.gd")
    var wiring: Dictionary = \
        H.patient_boundary_census()
    if int(wiring["rows"]) != 90 or \
            str(wiring["verify_row"]) != \
            "VERIFY-45.02-19-63-boundary" or \
            str(wiring["template_owner"]) != "70.40":
        fails += 1
        print("FAIL wiring ", wiring)

    print("verify_prompt_19_63_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails, " census=", rows.size())
    quit(0 if fails == 0 else 1)
