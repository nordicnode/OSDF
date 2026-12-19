extends RefCounted
## Prompt 19.57 sole owner: patient absence forms.
## Host 19.51 cited, restated none; neighbours
## 19.48, 19.54 and implemented 18.2 cited, not
## re-audited. Template owner 70.38 cited, never
## redefined; registers 140.23/444.20 by label only.
## Exact evidence: genuine interface.txt pins only
## A_STATUS_HEALTH, UNITVIEW_HEALTH and
## D_STATUS_OVERALL_HEALTH_RECENTER keys; ref45
## shows no Health tab without a chief and the 19.4
## surface shows patients and supply counts with no
## empty-hospital, no-diagnoser, zero-supply or
## missing-target marker, so none is invented on
## screen. No staged genuine scene pins absence
## job fate, re-check trigger, negation wording or
## empty-state text, so every rule below is
## interim / project-chosen / non-classic, PARTIAL
## naming VERIFY-43.02-19-57-absence.
const TEMPLATE_OWNER := "70.38"
const VERIFY_ID := "VERIFY-43.02-19-57-absence"
const SITES: Array[String] = [
    "bed", "table", "traction_bench",
    "diagnoser", "treater",
    "thread", "cloth", "splints", "crutches",
    "soap", "body_part_target", "patient_list"]
const FORMS: Array[String] = [
    "present_but_empty", "zero_stock",
    "unassigned", "missing", "unknown"]
const FURNITURE: Array[String] = [
    "bed", "table", "traction_bench"]
const SUPPLIES: Array[String] = [
    "thread", "cloth", "splints", "crutches",
    "soap"]
# site -> absence forms that cannot occur for it.
const IMPOSSIBLE := {
    "bed": ["zero_stock", "unassigned"],
    "table": ["zero_stock", "unassigned"],
    "traction_bench": ["zero_stock", "unassigned"],
    "diagnoser": ["present_but_empty", "zero_stock"],
    "treater": ["present_but_empty", "zero_stock"],
    "thread": ["unassigned"],
    "cloth": ["unassigned"],
    "splints": ["unassigned"],
    "crutches": ["unassigned"],
    "soap": ["unassigned"],
    "body_part_target": ["present_but_empty",
        "zero_stock", "unassigned"],
    "patient_list": ["zero_stock", "unassigned",
        "unknown"],
}
const HAZARDS: Array[String] = [
    "zero_supplies_silently_treating_as_supplied: " + \
        "repaired interim; zero of a named supply " + \
        "suspends the treatment job with the supply " + \
        "named, never consumes an absent unit and " + \
        "never proceeds as if supplied",
    "missing_target_defaulting_to_another_part_or_" + \
        "patient: repaired interim; a missing body " + \
        "part cancels that treatment only, never " + \
        "defaults onto another part or another " + \
        "patient, and the cancellation names the " + \
        "missing target",
    "empty_hospital_and_no_hospital_behaving_" + \
        "identically: repaired interim; a hospital " + \
        "zone with zero furniture, no hospital zone " + \
        "at all, present-but-empty supply storage, " + \
        "zero stock in a stocked hospital and no " + \
        "supply stockpile are distinct rowed states " + \
        "with distinct texts and re-check triggers",
]


static func census() -> Array:
    var rows: Array = []
    for site in SITES:
        for form in FORMS:
            rows.append(_row(site, form))
    return rows


static func _class(site: String) -> String:
    if site in FURNITURE:
        return "hospital furniture"
    if site in SUPPLIES:
        return "hospital supply"
    if site in ["diagnoser", "treater"]:
        return "medical worker"
    if site == "body_part_target":
        return "treatment target"
    return "patient list"


static func _fate(site: String, form: String) -> String:
    if IMPOSSIBLE[site].has(form):
        return "impossible"
    if form == "unknown":
        return "no_change_recheck_on_observation"
    if site == "body_part_target":
        return "cancel_treatment_only"
    if site == "patient_list":
        return "retain_empty_text"
    if site in SUPPLIES:
        return "suspend"
    return "wait"


static func _trigger(site: String, form: String) -> String:
    if IMPOSSIBLE[site].has(form):
        return "impossible: no re-check trigger"
    if form == "unknown":
        return "observation of the site state"
    if site in FURNITURE:
        return "arrival or construction of " + site
    if site == "diagnoser":
        return "a diagnoser is assigned or arrives"
    if site == "treater":
        return "a treater is assigned or arrives"
    if site in SUPPLIES:
        return "arrival of " + site + " stock"
    if site == "body_part_target":
        return "none: cancelled treatment is not " + \
            "re-checked onto a substitute target"
    return "a patient is admitted"


static func _negation(site: String, form: String) -> String:
    if IMPOSSIBLE[site].has(form):
        return "impossible: no negation wording"
    if site == "diagnoser":
        return "not diagnosed: no diagnoser"
    if site in SUPPLIES:
        return "not supplied: no " + site
    if site == "body_part_target":
        return "not treatable: target missing"
    if site == "treater":
        return "not treatable: no treater"
    if site in FURNITURE:
        return "not treatable: no " + site
    return "no patients"


static func _text(site: String, form: String) -> String:
    if IMPOSSIBLE[site].has(form):
        return "impossible: " + form + \
            " cannot occur for " + site
    match form:
        "present_but_empty":
            if site in FURNITURE:
                return "Hospital has no " + site
            if site in SUPPLIES:
                return "Hospital storage empty: " + site
            return "No patients"
        "zero_stock":
            return "Hospital stock zero: " + site
        "unassigned":
            return "No " + site + " assigned"
        "missing":
            if site in FURNITURE:
                return "No hospital: no " + site
            if site in SUPPLIES:
                return "No supply stockpile: " + site
            if site == "body_part_target":
                return "Treatment target missing"
            if site == "patient_list":
                return "No hospital: patient list absent"
            return "No " + site + " available"
        _:
            return site + " state unknown"


static func _count_form(site: String,
        form: String) -> String:
    if IMPOSSIBLE[site].has(form):
        return "impossible: no count form"
    if form == "unknown":
        return "blank: unknown, never zero"
    if form == "missing" and site == "patient_list":
        return "omitted: list absent"
    if form == "unassigned":
        return "explicit none: unassigned"
    return "zero: known empty"


static func _row(site: String, form: String) -> Dictionary:
    var impossible := ""
    if IMPOSSIBLE[site].has(form):
        impossible = "impossible: " + form + \
            " cannot occur for " + site
    return {
        "subject_host": "19.51 cited restated none",
        "site": site,
        "absence_form": form,
        "subject_surface_class": _class(site),
        "empty_container_behaviour":
            "empty site retained, never auto-filled " + \
            "or silently supplied" if impossible == "" \
            else impossible,
        "no_target_form":
            "no target named in words" \
            if site == "body_part_target" \
            else "target unaffected by this absence",
        "no_diagnoser_form":
            "no diagnoser named in words" \
            if site == "diagnoser" \
            else "diagnoser unaffected by this absence",
        "no_treater_form":
            "no treater named in words" \
            if site == "treater" \
            else "treater unaffected by this absence",
        "missing_entity_reference":
            "explicit absence, never a substitute " + \
            "part, patient, worker or supply",
        "behaviour": _fate(site, form),
        "recheck_trigger": _trigger(site, form),
        "empty_state_text": _text(site, form),
        "count_form": _count_form(site, form),
        "negation_wording": _negation(site, form),
        "persistence_auto_clear":
            "absence persists until its named " + \
            "re-check trigger; never auto-clears",
        "save_load_retire_mode":
            "save, load, retire and mode transfer " + \
            "preserve the absence as-of the saved " + \
            "moment without inventing furniture, a " + \
            "diagnoser, a treater, a supply or a " + \
            "target; empty patient list keeps its " + \
            "rowed text",
        "default_source":
            "none: no default substituted; a rowed " + \
            "default would name its source and reach " + \
            "consumers marked default-substituted",
        "feedback_surface":
            "health surface and one coalesced " + \
            "cancellation or waiting notice naming " + \
            "the absent site; no polling spam",
        "impossible": impossible,
        "verify_id": VERIFY_ID,
        "interim_label":
            "interim project-chosen non-classic",
    }


# Mechanical evaluation of one patient's treatment
# context. Null means unknown, never known-empty.
# diagnoser_id/treater_id: >0 assigned, 0
# unassigned, -1 missing (none available), null
# unknown. supplies: class -> count or null.
static func evaluate(state: Dictionary) -> Dictionary:
    var out := {}
    var hospital: bool = bool(state.get(
        "hospital_exists", false))
    var furniture: Dictionary = state.get(
        "furniture", {})
    for site in FURNITURE:
        if not hospital:
            out[site] = _verdict(site, "missing")
        elif not furniture.has(site) \
                or furniture[site] == null:
            out[site] = _verdict(site, "unknown")
        elif int(furniture[site]) <= 0:
            out[site] = _verdict(site,
                "present_but_empty")
        else:
            out[site] = _present(site)
    for site in ["diagnoser", "treater"]:
        var v = state.get(site + "_id", null)
        if v == null:
            out[site] = _verdict(site, "unknown")
        elif int(v) > 0:
            out[site] = _present(site)
        elif int(v) == 0:
            out[site] = _verdict(site, "unassigned")
        else:
            out[site] = _verdict(site, "missing")
    var supplies: Dictionary = state.get("supplies", {})
    for site in SUPPLIES:
        if not bool(state.get(
                "supply_stockpile_exists", false)):
            out[site] = _verdict(site, "missing")
        elif not supplies.has(site) \
                or supplies[site] == null:
            out[site] = _verdict(site, "unknown")
        elif int(supplies[site]) > 0:
            out[site] = _present(site)
        elif bool(state.get(
                "supply_storage_empty", false)):
            out[site] = _verdict(site,
                "present_but_empty")
        else:
            out[site] = _verdict(site, "zero_stock")
    var target = state.get("target_part_exists", null)
    if target == null:
        out["body_part_target"] = _verdict(
            "body_part_target", "unknown")
    elif bool(target):
        out["body_part_target"] = _present(
            "body_part_target")
    else:
        out["body_part_target"] = _verdict(
            "body_part_target", "missing")
    var patients = state.get("patients", null)
    if patients == null:
        # No hospital: list absent, text omitted.
        out["patient_list"] = _verdict(
            "patient_list", "missing")
    elif (patients as Array).is_empty():
        out["patient_list"] = _verdict(
            "patient_list", "present_but_empty")
    else:
        out["patient_list"] = _present("patient_list")
    # Rowed default substitution, marked as such.
    var dflt: Dictionary = state.get(
        "default_substitute", {})
    for site in dflt:
        if out.has(site) and not bool(
                out[site].get("present", false)):
            out[site]["fate"] = \
                "proceed_default_substituted"
            out[site]["default_substituted"] = true
            out[site]["default_source"] = \
                str(dflt[site])
    var notices: Array = []
    for site in SITES:
        var v: Dictionary = out[site]
        if not bool(v.get("present", false)) and \
                str(v.get("fate", "")) in [
                    "wait", "suspend",
                    "cancel_treatment_only"]:
            notices.append(str(v["text"]))
    return {"sites": out, "notices": notices,
        "notice_key": "|".join(notices),
        "verify_id": VERIFY_ID}


static func _present(site: String) -> Dictionary:
    return {"site": site, "present": true,
        "form": "present", "fate": "proceed",
        "text": "", "negation": "",
        "count_form": "present count",
        "recheck_trigger": "none",
        "default_substituted": false,
        "default_source": "none"}


static func _verdict(site: String,
        form: String) -> Dictionary:
    return {"site": site, "present": false,
        "form": form, "fate": _fate(site, form),
        "text": _text(site, form),
        "negation": _negation(site, form),
        "count_form": _count_form(site, form),
        "recheck_trigger": _trigger(site, form),
        "default_substituted": false,
        "default_source": "none"}
