class_name UnitListRowStrings
extends RefCounted
const RowsOwner = preload("res://scripts/unit_list_rows.gd")
## Prompt 17.4 sole owner: [u] row strings by category.
## Exact evidence overrides spec candidate colon forms: genuine
## 0.47.05 unitlist-capture 03-06 viewed decent-sized. Two columns,
## left x2 job/status x40 (17.3): Citizens "Name, Profession" |
## "No Job" yellow; Pets "Stray Kitten (Tame)" / "Name, Cat (Tame)"
## | "Tame" blue; Others "Human Axeman Corpse" | "Undead" grey;
## Dead/Missing species or "Name, Cat (Tame)" | "Deceased" magenta
## / "Missing" grey. Spec "{name}, {profession}: {job}", pet words
## Following Owner/Grazing/Idle/Caged, Others Visiting/Hostile/Wild
## and Dead (not Deceased) struck where captured. Uncaptured forms
## (working/needs job strings 18.4, caged/pastured, visitor/hostile/
## wild status) interim candidate project-chosen non-classic behind
## VRF rows. Name 8.9, categories 17.2, geometry 17.3 cited.
const VRF_CITIZEN := "VRF-17.4-citizen-row"
const VRF_PET := "VRF-17.4-pet-row"
const VRF_OTHER := "VRF-17.4-other-row"
const VRF_DEAD := "VRF-17.4-dead-missing-row"
const VRF_STATUS := "VRF-17.4-status-words"
const FORM_IDS := ["citizen-working","citizen-idle-needs","citizen-idle-available","citizen-nickname-custom","pet-named","pet-unnamed","pet-caged-pastured","other-named-visitor","other-unnamed-visitor","other-hostile","other-wild","dead","missing"]
const FORM_COUNTS := [4,3,4,2]
# Captured exact status words; uncaptured interim words labelled.
const PET_STATUS_EXACT := ["Tame"]
const PET_STATUS_INTERIM := ["Caged"]
const OTHER_STATUS_EXACT := ["Undead"]
const OTHER_STATUS_INTERIM := ["Guest","Hostile","Wild"]
const DEAD_STATUS_EXACT := ["Deceased","Missing"]

static func form_id(c: Dictionary, tab: int) -> String:
	if tab == 3:
		return "missing" if bool(c.get("missing",false)) and not bool(c.get("deceased",false)) else "dead"
	if tab == 1:
		if bool(c.get("caged",false)) or bool(c.get("pastured",false)): return "pet-caged-pastured"
		return "pet-named" if not str(c.get("name","")).is_empty() else "pet-unnamed"
	if tab == 2:
		if bool(c.get("hostile",false)) or bool(c.get("undead",false)) or str(c.get("faction","")) == "invader": return "other-hostile"
		if str(c.get("faction","")) in ["visitor","guest"]:
			return "other-named-visitor" if not str(c.get("name","")).is_empty() else "other-unnamed-visitor"
		return "other-wild"
	if not str(c.get("nickname","")).is_empty() or not str(c.get("custom_profession","")).is_empty():
		return "citizen-nickname-custom"
	var st := RowsOwner.status(c,0)
	if st == "No Job": return "citizen-idle-available"
	if st in ["Sleep","Sleeping","Resting","Eat","Drink","On Break"]: return "citizen-idle-needs"
	return "citizen-working"

static func status(c: Dictionary, tab: int) -> String:
	# Interim caged word; all else RowsOwner captured/interim status.
	if tab == 1 and bool(c.get("caged",false)): return "Caged"
	return RowsOwner.status(c,tab)

static func left_text(c: Dictionary, tab: int, base_name: String, label: String) -> String:
	var base := base_name
	# Captured unnamed tame form is Stray, never Tame prefix/placeholder.
	if tab in [1,3] and str(c.get("name","")).is_empty() and base.begins_with("Tame "):
		base = "Stray " + base.substr(5)
	var lbl := label
	if tab == 1 and str(c.get("name","")).is_empty(): lbl = ""
	return RowsOwner.left_text(c,tab,base,lbl)

static func row(c: Dictionary, tab: int, base_name: String, label: String) -> Dictionary:
	return {"form":form_id(c,tab),"left":left_text(c,tab,base_name,label),"status":status(c,tab)}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if FORM_IDS.size() != 13: errs.append("form count")
	if FORM_COUNTS != [4,3,4,2]: errs.append("form counts")
	return errs
