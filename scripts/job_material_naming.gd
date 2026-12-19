extends RefCounted
## Prompt 18.10 sole owner: job name form before/after material
## selection, substitution rename, protected-material visibility.
## Exact evidence: ref 26-job-list (genuine 0.47.05) viewed
## decent-sized shows generic job names ("Construct Building",
## "Plant Seeds", "Harvest Plants") with Inactive/worker and
## target columns and no material named in the job column.
## No staged genuine capture pins claim/substitution naming, so
## every row below is candidate interim, project-chosen,
## non-classic behind VERIFY-30.8-job-material-names. PARTIAL
## while open, never pass.
## Cited never restated: 18.3 job-name catalogue, 18.9
## cancellation specificity, 12.43 substitution verdicts.
## No rival material/substitution/provenance register.
const VRF := "VERIFY-30.8-job-material-names"
const Catalogue = preload("res://scripts/job_name_catalogue.gd")
const Specificity = preload("res://scripts/cancellation_specificity.gd")
## Job classes: before form, after-claim precision + timing,
## substitution rename, protected visibility. Candidate interim.
const CLASSES := {
	"generic_reaction": {
		"before": "generic reaction name verbatim (18.3 cited)",
		"after_precision": "exact material",
		"after_timing": "at claim",
		"substitution": "updates to substitute exact material",
		"protected": "distinguishable marker before consumption",
	},
	"category_reaction": {
		"before": "material category named",
		"after_precision": "exact material",
		"after_timing": "at claim",
		"substitution": "updates to substitute exact material",
		"protected": "distinguishable marker before consumption",
	},
	"exact_material_job": {
		"before": "exact material named by job itself",
		"after_precision": "exact material unchanged",
		"after_timing": "already named before claim",
		"substitution": "refused unless 12.43 verdict allows; then updates",
		"protected": "exact name already distinguishes it",
	},
	"fixed_no_material": {
		"before": "fixed job name, no material slot",
		"after_precision": "unchanged generic",
		"after_timing": "never gains material precision",
		"substitution": "inapplicable, refused",
		"protected": "inapplicable: consumes no material",
	},
}
const PROTECTED_KINDS: Array[String] = ["economic_reserved",
	"forbidden_adjacent", "owned", "named"]
## Faithful-versus-repaired ruling, VERIFY-flagged: protected
## material consumed under an indistinguishable generic name is
## repaired interim by a visible marker; never silently kept.
const PROTECTED_RULING := "repaired interim: protected consumption is distinguishable before consumption"

static func _cls(job: Dictionary) -> String:
	var c := str(job.get("material_class", "generic_reaction"))
	return c if CLASSES.has(c) else "generic_reaction"

static func _base_name(job: Dictionary) -> String:
	var n := str(job.get("display_name", ""))
	if not n.is_empty():
		return n
	return Catalogue.resolve(job)

static func _is_protected(material: Dictionary) -> bool:
	return str(material.get("protected", "")) in PROTECTED_KINDS

static func _tuple(job: Dictionary, material: Dictionary,
		verdict: String) -> Dictionary:
	return {
		"input_material_state": str(material.get("name", "none")) \
			+ " (" + str(material.get("state", "unclaimed")) + ")",
		"transformation_consumer": _base_name(job),
		"exactness_verdict": verdict,
		"retained_facts": "job class " + _cls(job) \
			+ ", protected=" + str(material.get("protected", "none")),
		"byproduct_waste": str(job.get("byproduct", "none stated")),
		"provenance": str(material.get("provenance", "unstated")),
	}

## Name before material selection, per class row.
static func name_before(job: Dictionary) -> Dictionary:
	var c := _cls(job)
	var name := _base_name(job)
	if c == "category_reaction":
		name += " (" + str(job.get("material_category", "material")) + ")"
	elif c == "exact_material_job":
		name += " (" + str(job.get("specified_material", "material")) + ")"
	return {"name": name, "class": c,
		"form": str(CLASSES[c]["before"]),
		"tuple": _tuple(job, {}, "no material selected yet")}

## Name after claim: precision gains only at claim, never
## before commitment is made. Protected material is marked.
static func name_after_claim(job: Dictionary,
		material: Dictionary) -> Dictionary:
	var c := _cls(job)
	var name := _base_name(job)
	if c in ["generic_reaction", "category_reaction",
			"exact_material_job"]:
		name += " (" + str(material.get("name", "material")) + ")"
	if _is_protected(material) and c != "fixed_no_material":
		name += " [protected: " + str(material["protected"]) + "]"
	return {"name": name, "class": c,
		"precision": str(CLASSES[c]["after_precision"]),
		"timing": str(CLASSES[c]["after_timing"]),
		"protected_visible": _is_protected(material) \
			and c != "fixed_no_material",
		"tuple": _tuple(job, material, "exact material claimed")}

## Substitution rename under 12.43 verdicts (cited): name
## updates to the substitute, never silently keeps the old
## material. Refused verdict leaves name and material intact.
static func substitute(job: Dictionary, old_mat: Dictionary,
		new_mat: Dictionary, verdict: String) -> Dictionary:
	var c := _cls(job)
	if c == "fixed_no_material" or verdict == "refused":
		var kept := name_after_claim(job, old_mat)
		kept["applied"] = false
		kept["tuple"] = _tuple(job, old_mat,
			"substitution refused (12.43 cited)")
		return kept
	var renamed := name_after_claim(job, new_mat)
	renamed["applied"] = true
	renamed["tuple"] = _tuple(job, new_mat,
		"substitution verdict " + verdict + " (12.43 cited); " \
		+ "was " + str(old_mat.get("name", "none")))
	return renamed

## Reject guard: protected consumption with visibility
## suppressed is refused; visible protected consumption and
## ordinary consumption proceed.
static func can_consume(job: Dictionary,
		material: Dictionary) -> Dictionary:
	if _is_protected(material) \
			and bool(job.get("suppress_visibility", false)):
		return {"allowed": false,
			"reason": "protected material would be indistinguishable",
			"tuple": _tuple(job, material, "consumption refused")}
	return {"allowed": true, "reason": "",
		"tuple": _tuple(job, material, "consumption visible")}

## Cancellation text interacts via 18.9 specificity (cited):
## protected/exact material is named so the audit trail shows
## what was at stake; ordinary generic stays generic.
static func cancellation_text(job: Dictionary,
		material: Dictionary) -> Dictionary:
	var named := _is_protected(material) \
		or _cls(job) == "exact_material_job"
	var text := _base_name(job) + " cancelled"
	if named and not material.is_empty():
		text += ": " + str(material.get("name", "material")) \
			+ " released"
	return {"text": text, "material_named": named,
		"specificity_cited": Specificity.VRF,
		"tuple": _tuple(job, material, "cancelled, material released")}

static func validate() -> Array[String]:
	var e: Array[String] = []
	if CLASSES.size() != 4: e.append("classes")
	for c in CLASSES:
		for k in ["before", "after_precision", "after_timing",
				"substitution", "protected"]:
			if str(CLASSES[c].get(k, "")).is_empty():
				e.append(c + " " + k)
	var job := {"display_name": "make crafts",
		"material_class": "generic_reaction"}
	var flux := {"name": "flux stone", "state": "claimed",
		"protected": "economic_reserved", "provenance": "stockpile 3"}
	var claimed := name_after_claim(job, flux)
	if not str(claimed["name"]).contains("flux stone") \
			or not str(claimed["name"]).contains("protected"):
		e.append("protected claim name")
	var sub := substitute(job, flux,
		{"name": "granite", "state": "claimed"}, "allowed")
	if not bool(sub["applied"]) \
			or str(sub["name"]).contains("flux") \
			or not str(sub["name"]).contains("granite"):
		e.append("substitution rename")
	var refused := substitute(job, flux,
		{"name": "granite"}, "refused")
	if bool(refused["applied"]) \
			or not str(refused["name"]).contains("flux stone"):
		e.append("refused substitution")
	var hidden := job.duplicate()
	hidden["suppress_visibility"] = true
	if bool(can_consume(hidden, flux)["allowed"]):
		e.append("protected hidden consumption allowed")
	for k in ["input_material_state", "transformation_consumer",
			"exactness_verdict", "retained_facts",
			"byproduct_waste", "provenance"]:
		if str((claimed["tuple"] as Dictionary).get(k, "")).is_empty():
			e.append("tuple " + k)
	return e
