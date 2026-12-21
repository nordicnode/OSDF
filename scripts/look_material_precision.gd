class_name LookMaterialPrecision
extends RefCounted
## Prompt 15.9 sole owner: look-mode material-identity precision.
## Rows interim candidate project-chosen non-classic behind
## VERIFY-30.6-material-disclosure. PARTIAL naming it. No genuine
## staged look capture per material class yet; nothing classic is
## claimed. 15.5 container rows and 15.6 precision table cited,
## none restated. Alloy identity exact never implies component
## proportions exact. Closed container hides contained material
## facts; opening changes disclosure exactly per row.
const CLASSES := ["base_material", "alloy_identity", "component_metals", "alloy_proportions", "decoration_material", "dye_colour", "dye_origin", "stone_species", "contaminant_identity", "meal_ingredients"]
# precision: exact/category/qualitative/hidden; precondition:
# none/identified/skilled_observer/discovered; container: closed
# interaction for contained items.
const ROWS := [
	{"class": "base_material", "precision": "exact", "precondition": "none", "container": "hidden_closed", "composite": "base shown separately from decoration"},
	{"class": "alloy_identity", "precision": "exact", "precondition": "none", "container": "hidden_closed", "composite": "alloy name only, never recipe"},
	{"class": "component_metals", "precision": "category", "precondition": "discovered", "container": "hidden_closed", "composite": "metal category, no proportions"},
	{"class": "alloy_proportions", "precision": "hidden", "precondition": "none", "container": "hidden_closed", "composite": "never disclosed by look"},
	{"class": "decoration_material", "precision": "exact", "precondition": "none", "container": "hidden_closed", "composite": "decoration shown separately from base"},
	{"class": "dye_colour", "precision": "exact", "precondition": "none", "container": "hidden_closed", "composite": "colour shown"},
	{"class": "dye_origin", "precision": "category", "precondition": "skilled_observer", "container": "hidden_closed", "composite": "dye category only until precondition met"},
	{"class": "stone_species", "precision": "exact", "precondition": "none", "container": "hidden_closed", "composite": "construction and engraving stone species"},
	{"class": "contaminant_identity", "precision": "exact", "precondition": "identified", "container": "hidden_closed", "composite": "category until identified, then exact"},
	{"class": "meal_ingredients", "precision": "category", "precondition": "none", "container": "hidden_closed", "composite": "ingredient categories, never exact list"},
]
static func row(cls: String) -> Dictionary:
	for r in ROWS:
		if r["class"] == cls: return r
	return {}
static func render(cls: String, exact_value: String, category_value: String, precondition_met: bool, contained_closed: bool) -> Dictionary:
	# Full tuple; never leaks beyond precision row.
	var r := row(cls)
	if r.is_empty():
		return {"class": cls, "precision": "unrowed", "shown": "", "precondition": "", "container": "", "provenance": "withheld"}
	var precision: String = r["precision"]
	if contained_closed:
		precision = "hidden"
	elif r["precondition"] != "none" and not precondition_met:
		# Downgrade one step: exact->category, category->hidden.
		precision = "category" if precision == "exact" else "hidden"
	var shown := ""
	if precision == "exact": shown = exact_value
	elif precision == "category": shown = category_value
	elif precision == "qualitative": shown = category_value
	return {"class": cls, "precision": precision, "shown": shown, "precondition": r["precondition"], "container": r["container"], "composite": r["composite"], "provenance": "carried" if shown != "" else "withheld"}
static func validate() -> Array:
	var e: Array = []
	if ROWS.size() != 10: e.append("rows")
	if CLASSES.size() != 10: e.append("classes")
	# Alloy exact, proportions never.
	if render("alloy_identity", "bronze", "metal", true, false)["shown"] != "bronze": e.append("alloy exact")
	if render("alloy_proportions", "75/25", "metal", true, false)["shown"] != "": e.append("proportion leak")
	# Component metals category only even discovered.
	var comp := render("component_metals", "copper+tin", "metal", true, false)
	if comp["shown"] != "metal" or comp["shown"].contains("copper"): e.append("component leak")
	if render("component_metals", "copper+tin", "metal", false, false)["shown"] != "": e.append("component precondition")
	# Decoration separate exact; dye colour exact origin gated.
	if render("decoration_material", "gold", "metal", false, false)["shown"] != "gold": e.append("decoration")
	if render("dye_colour", "blue", "dyed", false, false)["shown"] != "blue": e.append("dye colour")
	if render("dye_origin", "dimble dye", "plant dye", false, false)["shown"] != "": e.append("dye origin leak")
	if render("dye_origin", "dimble dye", "plant dye", true, false)["shown"] != "plant dye": e.append("dye origin category")
	# Contaminant category until identified.
	if render("contaminant_identity", "goblin blood", "blood", false, false)["shown"] != "blood": e.append("contaminant unidentified")
	if render("contaminant_identity", "goblin blood", "blood", true, false)["shown"] != "goblin blood": e.append("contaminant identified")
	# Meal ingredients categories never exact list.
	var meal := render("meal_ingredients", "plump helmet+cat meat", "plant+meat", true, false)
	if meal["shown"] != "plant+meat" or meal["shown"].contains("plump"): e.append("meal leak")
	# Closed container hides everything, opening restores row.
	for cls in CLASSES:
		if render(cls, "EXACTSECRET", "cat", true, true)["shown"] != "": e.append("closed leak " + cls)
	if render("base_material", "granite", "stone", true, false)["shown"] != "granite": e.append("open base")
	if render("nope", "x", "y", true, false)["precision"] != "unrowed": e.append("unrowed")
	return e
