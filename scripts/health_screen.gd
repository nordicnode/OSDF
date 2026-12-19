extends RefCounted
## Prompt 19.4 sole owner: health screen patients/treatment/supplies.
## Exact evidence: ref45 status tabs Animals Kitchen Stone Stocks Justice
## (no Health tab, no chief in capture); interface.txt D_STATUS z,
## D_STATUS_OVERALL_HEALTH_RECENTER r; entity_default CHIEF_MEDICAL_DWARF
## NUMBER:1 RESPONSIBILITY:HEALTH_MANAGEMENT. Column headings, vacancy,
## units, zoom/view keys unpinned: VERIFY rows, interim labelled.
const PatientIdentity = preload(
	"res://scripts/health_patient_identity.gd")
const OutcomeDistribution = preload(
	"res://scripts/health_outcome_distribution.gd") # Prompt 19.43
const DiagnosisKnowledge = preload(
	"res://scripts/diagnosis_knowledge_partition.gd") # Prompt 19.48
const PatientLifecycle = preload(
	"res://scripts/patient_lifecycle_transitions.gd") # Prompt 19.51
const TreatmentAtomicity = preload(
	"res://scripts/treatment_atomicity.gd") # Prompt 19.46
const PatientAttribution = preload(
	"res://scripts/patient_outcome_attribution.gd") # Prompt 19.54
const PatientAbsence = preload(
	"res://scripts/patient_absence_forms.gd") # Prompt 19.57
const PatientSymmetry = preload(
	"res://scripts/patient_symmetry_forms.gd") # Prompt 19.60
const PatientBoundary = preload(
	"res://scripts/patient_boundary_forms.gd") # Prompt 19.63

# Prompt 19.40: patient/body-part identity through
# transformation, amputation and death delegates to the
# sole owner; this screen restates none of it.
static func patient_identity_census() -> Dictionary:
	return {"rows": PatientIdentity.census().size(),
		"verify_row": "VERIFY-37.13-identity",
		"template_owner": PatientIdentity.TEMPLATE_OWNER}

# Prompt 19.43: health outcome distributions delegate
# to the sole owner; this screen restates none of it.
static func health_outcome_census() -> Dictionary:
	return {"rows": OutcomeDistribution.census().size(),
		"verify_row": "VERIFY-38.11-health-distributions",
		"template_owner": OutcomeDistribution.TEMPLATE_OWNER}

# Prompt 19.46: concurrent treatment atomicity
# delegates to the sole owner; restates none.
static func treatment_atomicity_census() -> Dictionary:
	return {"rows": TreatmentAtomicity.census().size(),
		"verify_row": "VERIFY-39.11-19-46-concurrency",
		"template_owner": TreatmentAtomicity.TEMPLATE_OWNER}

# Prompt 19.48: diagnosis knowledge partition
# delegates to the sole owner; restates none.
static func diagnosis_knowledge_census() -> Dictionary:
	return {"rows": DiagnosisKnowledge.census().size(),
		"verify_row": DiagnosisKnowledge.VERIFY_ID,
		"template_owner": DiagnosisKnowledge.TEMPLATE_OWNER}

# Prompt 19.51: patient lifecycle transitions
# delegate to the sole owner; restates none.
static func patient_lifecycle_census() -> Dictionary:
	return {"rows": PatientLifecycle.census().size(),
		"verify_row": PatientLifecycle.VERIFY_ID,
		"template_owner": PatientLifecycle.TEMPLATE_OWNER}

# Prompt 19.54: patient outcome attribution
# delegates to the sole owner; restates none.
static func patient_attribution_census() -> Dictionary:
	return {"rows": PatientAttribution.census().size(),
		"verify_row": PatientAttribution.VERIFY_ID,
		"template_owner": PatientAttribution.TEMPLATE_OWNER}

# Prompt 19.57: patient absence forms delegate to
# the sole owner; this screen restates none of it.
static func patient_absence_census() -> Dictionary:
	return {"rows": PatientAbsence.census().size(),
		"verify_row": PatientAbsence.VERIFY_ID,
		"template_owner": PatientAbsence.TEMPLATE_OWNER}

static func patient_absence_evaluate(
		state: Dictionary) -> Dictionary:
	return PatientAbsence.evaluate(state)

# Prompt 19.60: patient symmetry forms delegate to
# the sole owner; this screen restates none of it.
static func patient_symmetry_census() -> Dictionary:
	return {"rows": PatientSymmetry.census().size(),
		"verify_row": PatientSymmetry.VERIFY_ID,
		"template_owner": PatientSymmetry.TEMPLATE_OWNER}

# Prompt 19.63: patient boundary forms delegate to
# the sole owner; this screen restates none of it.
static func patient_boundary_census() -> Dictionary:
	return {"rows": PatientBoundary.census().size(),
		"verify_row": PatientBoundary.VERIFY_ID,
		"template_owner": PatientBoundary.TEMPLATE_OWNER}

static func patient_identity_transition(state: Dictionary,
		transition: String,
		opts: Dictionary = {}) -> Dictionary:
	return PatientIdentity.apply_transition(state,
		transition, opts)

const COLUMNS: Array[String] = ["Diagnosis", "Dressing", "Surgery", "Suturing", "Bone Setting", "Traction", "Crutch", "Rest"]
const DIAGNOSIS_REQUEST := "Request Diagnosis" # VERIFY wording interim
const SUPPLIES: Array = [
	["thread", 15000, "length"], ["cloth", 50000, "area"],
	["splints", 5, "items"], ["crutches", 5, "items"],
	["plaster", 20, "bags"], ["buckets", 2, "items"], ["soap", 20, "items"],
]
const KNOWLEDGE: Array = [
	["listed_before_diagnosis", true, "VERIFY"],
	["problem_before", "undiagnosed-generic", "VERIFY"],
	["problem_after", "diagnosed-problems", "VERIFY"],
	["treatment_columns_before_diagnosis", "hidden", "VERIFY"],
	["update_trigger", "examination-only", "VERIFY"],
	["livestock_included", true, "spec"],
	["wildlife_included", false, "spec"],
	["sealed_patient", "listed-undiagnosed-no-live-state", "VERIFY"],
]
const TREATMENT_STATE: Array = [
	["stage", "creature.medical.treatments", "preserve-exactly"],
	["assigned_doctor", "creature.medical.doctor_id", "preserve-exactly"],
	["supplies_reservation", "creature.medical.reservations", "preserve-exactly"],
]

static func chief_count(creatures: Array) -> int:
	var n := 0
	for c in creatures:
		if str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress" \
				and str(c.get("noble_title", "")).to_lower() == "chief medical dwarf" \
				and not bool(c.get("dead", false)):
			n += 1
	return n

static func tab_visible(creatures: Array) -> bool:
	return chief_count(creatures) == 1

static func _problems(c: Dictionary) -> Array:
	var out: Array = []
	var w: Variant = c.get("wounds", {})
	if w is Dictionary:
		for k in w.keys():
			if int(w[k]) > 0:
				out.append(str(k))
	var hp: Variant = c.get("health_problems", [])
	if hp is Array:
		for p in hp:
			out.append(str(p))
	return out

static func rows(creatures: Array) -> Array:
	var out: Array = []
	for c in creatures:
		if bool(c.get("dead", false)):
			continue
		var is_citizen: bool = str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress"
		var is_livestock: bool = str(c.get("species", "")) != "dwarf" and str(c.get("faction", "")) == "fortress" and bool(c.get("tame", false))
		if not is_citizen and not is_livestock:
			continue
		var probs: Array = _problems(c)
		if probs.is_empty():
			continue
		var med: Dictionary = c.get("medical", {}) if c.get("medical") is Dictionary else {}
		var diagnosed: bool = bool(med.get("diagnosed", false)) and is_citizen
		var treatments: Dictionary = {}
		if diagnosed and med.get("treatments") is Dictionary:
			treatments = (med["treatments"] as Dictionary).duplicate(true)
		out.append({
			"id": int(c.get("id", 0)), "name": str(c.get("name", "")),
			"citizen": is_citizen, "livestock": is_livestock,
			"diagnosed": diagnosed,
			"problem_text": ", ".join(probs) if diagnosed else "Undiagnosed",
			"treatments": treatments,
			"doctor_id": int(med.get("doctor_id", 0)) if diagnosed else 0,
			"pos": Vector3i(int(c.get("x", 0)), int(c.get("y", 0)), int(c.get("z", 0))),
		})
	return out

static func supply_rows(items: Array, zones: Array) -> Array:
	# Hospital stock only: item flagged hospital_stock or inside a
	# hospital zone rect (x,y,w,h,z) when present. Elsewhere = 0.
	var rects: Array = []
	for z in zones:
		if str(z.get("kind", "")).to_lower().contains("hospital") and z.has("x"):
			rects.append(z)
	var stocked: Dictionary = {}
	for s in SUPPLIES:
		stocked[s[0]] = 0
	for it in items:
		var kind: String = str(it.get("kind", "")).to_lower()
		var key := ""
		for s in SUPPLIES:
			if kind.contains(str(s[0]).trim_suffix("s")):
				key = str(s[0])
				break
		if key.is_empty():
			continue
		var inside: bool = bool(it.get("hospital_stock", false))
		if not inside:
			for r in rects:
				var ix: int = int(it.get("x", -9999))
				var iy: int = int(it.get("y", -9999))
				if ix >= int(r["x"]) and ix < int(r["x"]) + int(r.get("w", 1)) \
						and iy >= int(r["y"]) and iy < int(r["y"]) + int(r.get("h", 1)) \
						and int(it.get("z", 0)) == int(r.get("z", int(it.get("z", 0)))):
					inside = true
					break
		if not inside:
			continue
		if key == "thread" or key == "cloth":
			stocked[key] = int(stocked[key]) + int(it.get("dimension", 15000))
		else:
			stocked[key] = int(stocked[key]) + 1
	var out: Array = []
	for s in SUPPLIES:
		var st: int = int(stocked[s[0]])
		out.append({"name": s[0], "desired": int(s[1]), "unit": s[2],
			"stocked": st, "shortfall": maxi(0, int(s[1]) - st)})
	return out
