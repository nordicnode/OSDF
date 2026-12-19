extends SceneTree
## Prompt 19.57 gate PARTIAL naming
## VERIFY-43.02-19-57-absence (template 70.38).
## Empty/absent hospital, no diagnoser/treater,
## zero supplies, missing targets; absent,
## present-but-empty, zero, null, unknown, negated
## and default-substituted negative controls.
func _init() -> void:
    var fails := 0
    var O = load("res://scripts/" + \
        "patient_absence_forms.gd")
    var rows: Array = O.census()
    if rows.size() != 60:
        fails += 1
        print("FAIL census ", rows.size())
    var impossible := 0
    var texts := {}
    for r in rows:
        for k in ["subject_host", "site",
                "absence_form", "subject_surface_class",
                "empty_container_behaviour",
                "no_target_form", "no_diagnoser_form",
                "no_treater_form",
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
                print("FAIL tuple ", k, " ", r["site"],
                    " ", r["absence_form"])
        if str(r["impossible"]) != "":
            impossible += 1
        else:
            texts[str(r["empty_state_text"])] = true
    if impossible == 0:
        fails += 1
        print("FAIL no impossible rows")
    if texts.size() < 20:
        fails += 1
        print("FAIL texts not distinct ", texts.size())
    if O.HAZARDS.size() != 3:
        fails += 1
        print("FAIL hazards")
    # Empty hospital, nobody assigned, zero supplies,
    # missing target, empty patient list.
    var empty := {"hospital_exists": true,
        "furniture": {"bed": 0, "table": 0,
            "traction_bench": 0},
        "diagnoser_id": 0, "treater_id": -1,
        "supply_stockpile_exists": true,
        "supply_storage_empty": true,
        "supplies": {"thread": 0, "cloth": 0,
            "splints": 0, "crutches": 0, "soap": 0},
        "target_part_exists": false,
        "patients": []}
    var e: Dictionary = O.evaluate(empty)
    var s: Dictionary = e["sites"]
    var checks := [
        ["bed", "present_but_empty", "wait"],
        ["diagnoser", "unassigned", "wait"],
        ["treater", "missing", "wait"],
        ["thread", "present_but_empty", "suspend"],
        ["body_part_target", "missing",
            "cancel_treatment_only"],
        ["patient_list", "present_but_empty",
            "retain_empty_text"]]
    for c in checks:
        if str(s[c[0]]["form"]) != c[1] or \
                str(s[c[0]]["fate"]) != c[2]:
            fails += 1
            print("FAIL empty ", c[0], " ", s[c[0]])
    # Negations are separate conditions.
    if str(s["diagnoser"]["negation"]) == \
            str(s["thread"]["negation"]) or \
            str(s["thread"]["negation"]) == \
            str(s["body_part_target"]["negation"]):
        fails += 1
        print("FAIL negations merged")
    # No hospital / no stockpile differ from empty.
    var absent := empty.duplicate(true)
    absent["hospital_exists"] = false
    absent["supply_stockpile_exists"] = false
    absent["patients"] = null
    var a: Dictionary = O.evaluate(absent)["sites"]
    if str(a["bed"]["text"]) == str(s["bed"]["text"]) \
            or str(a["thread"]["text"]) == \
            str(s["thread"]["text"]) or \
            str(a["patient_list"]["count_form"]) == \
            str(s["patient_list"]["count_form"]):
        fails += 1
        print("FAIL absent merged with empty")
    # Zero stock in stocked hospital differs again.
    var zero := empty.duplicate(true)
    zero["supply_storage_empty"] = false
    var z: Dictionary = O.evaluate(zero)["sites"]
    if str(z["thread"]["form"]) != "zero_stock" or \
            str(z["thread"]["text"]) == \
            str(s["thread"]["text"]):
        fails += 1
        print("FAIL zero stock form")
    # Unknown/null never known-empty, no job change.
    var unk := empty.duplicate(true)
    unk["diagnoser_id"] = null
    unk["supplies"] = {"thread": null}
    unk["target_part_exists"] = null
    var u: Dictionary = O.evaluate(unk)["sites"]
    for site in ["diagnoser", "thread",
            "body_part_target"]:
        if str(u[site]["form"]) != "unknown" or \
                str(u[site]["fate"]) != \
                "no_change_recheck_on_observation" or \
                not str(u[site]["count_form"]) \
                    .begins_with("blank"):
            fails += 1
            print("FAIL unknown ", site, " ", u[site])
    # Present control proceeds everywhere.
    var full := {"hospital_exists": true,
        "furniture": {"bed": 2, "table": 1,
            "traction_bench": 1},
        "diagnoser_id": 7, "treater_id": 8,
        "supply_stockpile_exists": true,
        "supplies": {"thread": 15000, "cloth": 9,
            "splints": 5, "crutches": 5, "soap": 3},
        "target_part_exists": true,
        "patients": [11]}
    var f: Dictionary = O.evaluate(full)
    if not (f["notices"] as Array).is_empty():
        fails += 1
        print("FAIL full notices ", f["notices"])
    for site in f["sites"]:
        if str(f["sites"][site]["fate"]) != "proceed":
            fails += 1
            print("FAIL full ", site)
    # Default substitution marked, source named.
    var dflt := empty.duplicate(true)
    dflt["default_substitute"] = {"bed": "own bed"}
    var d: Dictionary = O.evaluate(dflt)["sites"]
    if not bool(d["bed"]["default_substituted"]) or \
            str(d["bed"]["default_source"]) != \
            "own bed" or bool(d["bed"]["present"]):
        fails += 1
        print("FAIL default marking ", d["bed"])
    # Notice coalescing key stable on re-evaluate.
    if str(O.evaluate(empty)["notice_key"]) != \
            str(e["notice_key"]):
        fails += 1
        print("FAIL notice key unstable")
    # Save/load preserves absence exactly.
    var rt = JSON.parse_string(JSON.stringify(empty))
    var r: Dictionary = O.evaluate(rt)["sites"]
    for site in s:
        if str(r[site]["form"]) != \
                str(s[site]["form"]) or \
                str(r[site]["fate"]) != \
                str(s[site]["fate"]):
            fails += 1
            print("FAIL save/load ", site)
    # Register row exactly once.
    var reg := FileAccess.get_file_as_string(
        "res://data/init/verify_register.txt")
    if reg.count("ID: VERIFY-43.02-19-57-absence") != 1:
        fails += 1
        print("FAIL register row count")
    print("verify_prompt_19_57_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails, " census=", rows.size(),
        " impossible=", impossible)
    quit(1 if fails > 0 else 0)
