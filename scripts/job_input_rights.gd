extends RefCounted
## Prompt 18.13 sole owner: job input rights - claim versus
## title, forbidden and foreign inputs. Host naming/substitution
## cited 18.10, claim release cited 18.12, ownership tuple cited
## 20.22, transfer commit order cited 14.36; restated none and
## no per-system owner fields are minted.
## Exact-DF evidence first: ref 26-job-list viewed decent-sized
## shows generic job names, Inactive/worker and target columns,
## no owner or claim marker in the job column. Genuine
## interface.txt pins look-mode f/d/m flag toggles (15.2 cited).
## No staged genuine 0.47.05 marked-property record pins title,
## custody or rights for any row below, so every row is
## candidate interim, project-chosen and non-classic while
## VERIFY-33.10-job-input-title-eligibility is open. PARTIAL.
const VRF := "VERIFY-33.10-job-input-title-eligibility"
const CLASSES: Array[String] = ["communal", "personal",
	"foreign", "estate", "forbidden", "dump_designated",
	"melt_designated", "already_claimed"]
const EVENTS: Array[String] = ["job_claim", "substitution",
	"cancellation", "consumption", "owner_recovery"]
const FAMILIES: Array[String] = ["workshop", "construction",
	"hauling", "designation", "melting"]
const ACTORS: Array[String] = ["fortress", "owner",
	"claimant_job", "other_job"]
const RIGHTS: Array[String] = ["claim", "substitute", "cancel",
	"consume", "forbid", "recover"]
## Class -> [owner kind, custodian kind, resting dispute].
## Designation/claim classes preserve the underlying marked
## owner: a flag or claim is never silently read as title.
const CLASS_ROWS := {
	"communal": ["fortress", "fortress", "none"],
	"personal": ["citizen", "citizen", "none"],
	"foreign": ["foreign", "foreign", "none"],
	"estate": ["estate", "fortress",
		"estate_claimants_unresolved"],
	"forbidden": ["underlying_owner_preserved", "fortress",
		"designation_forbidden"],
	"dump_designated": ["underlying_owner_preserved",
		"fortress", "designation_dump"],
	"melt_designated": ["underlying_owner_preserved",
		"fortress", "designation_melt"],
	"already_claimed": ["underlying_owner_preserved",
		"claimant_job", "competing_claim"],
}
const HAZARDS := {
	"job_consumes_personal_property": "repaired interim",
	"job_consumes_foreign_property": "repaired interim",
	"job_consumes_forbidden_property": "repaired interim",
	"job_consumes_estate_property": "repaired interim",
	"substitution_crosses_ownership_boundary":
		"repaired interim",
	"custody_or_claim_changes_title": "repaired interim",
	"possession_read_as_ownership": "repaired interim",
}

static func _claim_eligible(cls: String, family: String) -> bool:
	if cls == "communal":
		return family in ["workshop", "construction", "hauling"]
	if cls == "dump_designated":
		return family == "hauling"
	if cls == "melt_designated":
		return family in ["hauling", "melting"]
	return false

static func _consume_eligible(cls: String, family: String) -> bool:
	if cls == "communal":
		return family in ["workshop", "construction"]
	if cls == "dump_designated":
		return family == "hauling"
	if cls == "melt_designated":
		return family == "melting"
	return false

## Rights are ruled per actor and right, never one blanket
## usable flag. Interim repaired policy: only communal inputs
## and the designated dump/melt routes may be claimed or
## consumed; personal, foreign, estate and forbidden property
## is refused, with cancellation/recovery always available so
## contested property cannot freeze forever.
static func rights_bundle(cls: String, family: String) -> Dictionary:
	var out := {}
	for actor in ACTORS:
		var per := {}
		for right in RIGHTS:
			var granted := false
			match actor:
				"fortress":
					match right:
						"claim", "substitute":
							granted = _claim_eligible(cls, family)
						"cancel":
							granted = true
						"consume":
							granted = _consume_eligible(cls, family)
						"forbid":
							granted = cls != "already_claimed"
						"recover":
							granted = cls in ["communal",
								"forbidden", "dump_designated",
								"melt_designated", "already_claimed"]
				"owner":
					match right:
						"cancel":
							granted = cls != "communal"
						"forbid":
							granted = cls in ["personal",
								"foreign", "estate"]
						"recover":
							granted = cls != "communal"
				"claimant_job":
					match right:
						"claim", "substitute":
							granted = _claim_eligible(cls, family)
						"cancel":
							granted = true
						"consume":
							granted = _consume_eligible(cls, family)
				"other_job":
					granted = false
			per[right] = "granted" if granted else "refused"
		out[actor] = per
	return out

static func _event_right(event: String) -> String:
	return {"job_claim": "claim", "substitution": "substitute",
		"cancellation": "cancel", "consumption": "consume",
		"owner_recovery": "recover"}.get(event, "")

static func _applicable(cls: String, event: String,
		family: String) -> bool:
	match event:
		"job_claim", "substitution":
			return _claim_eligible(cls, family)
		"consumption":
			return _consume_eligible(cls, family)
		"cancellation", "owner_recovery":
			return true
	return false

## Full ownership tuple for one class x family x event census
## row, instantiating the 20.22 template. Title moves only on
## applicable consumption (transformation/disposal); claim,
## substitution, cancellation and recovery move custody or
## claimants only, never title.
static func row(cls: String, event: String,
		family: String = "workshop") -> Dictionary:
	if cls not in CLASSES or event not in EVENTS \
			or family not in FAMILIES:
		return {}
	var base: Array = CLASS_ROWS[cls]
	var applicable := _applicable(cls, event, family)
	var owner_before := {"kind": str(base[0]),
		"identity": "marked_owner"}
	var owner_after := owner_before.duplicate()
	var custodian_before := str(base[1])
	var custodian_after := custodian_before
	var claimants_before: Array = ["claimant_job"] \
		if cls == "already_claimed" else []
	var claimants_after: Array = claimants_before.duplicate()
	var dispute := str(base[2])
	var trigger := "does_not_move"
	var resolution := "not_applicable"
	if dispute == "estate_claimants_unresolved":
		resolution = "estate_resolution_event"
	elif dispute != "none":
		resolution = "cancellation_or_owner_recovery"
	if applicable:
		match event:
			"job_claim", "substitution":
				custodian_after = "claimant_job"
				claimants_after = ["claimant_job"]
				dispute = "none"
				resolution = "not_applicable"
				trigger = "claim_commit; custody and claim move, title does not"
				if event == "substitution":
					trigger = "substitution_commit_same_class_only; claim moves, title does not"
			"cancellation":
				custodian_after = str(base[0]) \
					if cls in ["personal", "foreign"] else "fortress"
				claimants_after = []
				if cls != "estate":
					dispute = "none"
					resolution = "not_applicable"
				trigger = "cancellation_commit; claim released per 18.12, title does not move"
			"consumption":
				claimants_after = []
				dispute = "none"
				resolution = "not_applicable"
				if cls == "dump_designated":
					owner_after = {"kind": "none",
						"identity": "disposed"}
					custodian_after = "none"
					trigger = "dump_completion_commit; input disposed, no successor owner"
				else:
					owner_after = {"kind": "fortress",
						"identity": "product"}
					custodian_after = "fortress"
					trigger = "consumption_commit; input transformed, product title fortress"
			"owner_recovery":
				custodian_after = str(base[0])
				claimants_after = []
				if cls != "estate":
					dispute = "none"
					resolution = "not_applicable"
				trigger = "recovery_commit_after_claim_release; custody returns, title does not move"
	else:
		trigger = "inapplicable_or_refused_no_transfer"
		if event in ["job_claim", "substitution", "consumption"] \
				and cls in ["personal", "foreign", "estate",
					"forbidden", "already_claimed"]:
			dispute = "attempted_ineligible_use_refused"
			resolution = "cancellation_or_owner_recovery"
	var marker: String = {"forbidden": "{forbidden}",
		"dump_designated": "{dump}",
		"melt_designated": "{melt}",
		"already_claimed": "{claimed}"}.get(cls, "")
	return {"class": cls, "family": family, "event": event,
		"applicable": applicable,
		"owner_before": owner_before, "owner_after": owner_after,
		"possessor": "hauler_container_workshop_or_stockpile_never_owner_by_possession",
		"custodian_before": custodian_before,
		"custodian_after": custodian_after,
		"claimants_before": claimants_before,
		"claimants_after": claimants_after,
		"rights_bundle": rights_bundle(cls, family),
		"transfer_trigger": trigger,
		"transfer_moment": "commit_phase_cited_14.36" \
			if applicable else "none",
		"dispute_state": dispute,
		"resolution_trigger": resolution,
		"observable_surface": {
			"cancellation": "reason presentation cited 12.23/18.9; owner class named, never unqualified fortress property",
			"naming": "job material naming cited 18.10; owner class marker agrees with this row",
			"stocks_look": "claim/designation marker " \
				+ (marker if marker != "" else "none") \
				+ "; owner shown distinct from possessor, custodian and claimant",
			"offered_actions": "only rights_bundle granted actions offered"},
		"hazard_ruling": "repaired interim",
		"template": "20.22", "commit_order": "14.36",
		"host": "18.10 cited, restated none",
		"interim": true, "vrf": VRF}

## Classify a live item record. Claim by another job and
## designation flags outrank the underlying owner class for
## eligibility, while the row preserves that owner.
static func classify(item: Dictionary, job_id: int = 0) -> String:
	var claimed_by := int(item.get("claimed_by_job_id", 0))
	if claimed_by != 0 and claimed_by != job_id:
		return "already_claimed"
	if bool(item.get("forbidden", false)):
		return "forbidden"
	if bool(item.get("dump", false)):
		return "dump_designated"
	if bool(item.get("melt", false)):
		return "melt_designated"
	var declared := str(item.get("input_class", ""))
	if declared in CLASSES:
		return declared
	match str(item.get("owner_kind", "")):
		"citizen", "self", "personal":
			return "personal"
		"foreign":
			return "foreign"
		"estate":
			return "estate"
	return "communal"

static func family_for_job(job: Dictionary) -> String:
	var t := str(job.get("type", "")).to_lower()
	if t.contains("melt"):
		return "melting"
	if t.begins_with("haul") or t.begins_with("store") \
			or t.contains("dump"):
		return "hauling"
	if t.begins_with("build") or t.begins_with("construct"):
		return "construction"
	if t in ["mine", "channel", "chop", "smooth", "engrave",
			"fortify", "remove_construction", "gather"]:
		return "designation"
	return "workshop"

## Live eligibility for material search: a job may claim only
## what its family row grants. Personal, foreign, estate,
## forbidden and other-claimed inputs are invisible to it.
static func is_eligible_input(item: Dictionary,
		job: Dictionary) -> bool:
	var cls := classify(item, int(job.get("id", 0)))
	return _claim_eligible(cls, family_for_job(job))

## Apply an event to a marked-property record using only the
## 20.22 tuple fields. Refused events change nothing.
## Substitution additionally requires the substitute to be in
## the same ownership class; crossing the boundary refuses.
static func apply_event(record: Dictionary, event: String,
		actor: String = "fortress", family: String = "workshop",
		job_id: int = 0,
		substitute_record: Dictionary = {}) -> Dictionary:
	var cls := classify(record, job_id)
	# A record already claimed by this job keeps its underlying
	# class for consumption/cancellation; classify() handles it.
	var r := row(cls, event, family)
	if r.is_empty() or actor not in ACTORS:
		return {"ok": false, "reason": "unknown_class_event_family_or_actor",
			"row": r}
	var right := _event_right(event)
	if str(r["rights_bundle"][actor][right]) != "granted" \
			or not bool(r["applicable"]):
		return {"ok": false, "reason": "rights_bundle_refuses",
			"row": r}
	if event == "substitution":
		if substitute_record.is_empty():
			return {"ok": false, "reason": "substitute_missing",
				"row": r}
		if classify(substitute_record, job_id) != cls:
			return {"ok": false,
				"reason": "ownership_boundary_crossing_refused",
				"row": r}
	match event:
		"job_claim", "substitution":
			record["claimed_by_job_id"] = job_id
			record["claimants"] = ["job:" + str(job_id)] \
				if job_id > 0 else ["claimant_job"]
			record["custodian_kind"] = "claimant_job"
			record["dispute_state"] = "none"
		"cancellation":
			record["claimed_by_job_id"] = 0
			record["claimants"] = []
			record["custodian_kind"] = r["custodian_after"]
			record["dispute_state"] = r["dispute_state"]
		"consumption":
			record["claimed_by_job_id"] = 0
			record["claimants"] = []
			record["consumed"] = true
			record["owner_kind"] = r["owner_after"]["kind"]
			if str(r["owner_after"]["kind"]) == "none":
				record["owner_id"] = 0
			record["custodian_kind"] = r["custodian_after"]
			record["dispute_state"] = "none"
		"owner_recovery":
			record["claimed_by_job_id"] = 0
			record["claimants"] = []
			record["forbidden"] = false
			record["dump"] = false
			record["melt"] = false
			record["custodian_kind"] = r["custodian_after"]
			if int(record.get("owner_id", 0)) > 0:
				record["possessor_id"] = int(record["owner_id"])
			record["dispute_state"] = r["dispute_state"]
	var hist: Array = record.get("transfer_history", [])
	hist.append(event + ":" + cls + ":" + family + ":" + actor)
	record["transfer_history"] = hist
	return {"ok": true, "row": r, "record": record}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	var rows := 0
	for cls in CLASSES:
		for family in FAMILIES:
			var bundle := rights_bundle(cls, family)
			for actor in ACTORS:
				for right in RIGHTS:
					if str(bundle[actor].get(right, "")) \
							not in ["granted", "refused"]:
						errs.append("rights gap " + cls + family
							+ actor + right)
			for event in EVENTS:
				rows += 1
				var r := row(cls, event, family)
				for field in ["owner_before", "owner_after",
						"possessor", "custodian_before",
						"custodian_after", "claimants_before",
						"claimants_after", "rights_bundle",
						"transfer_trigger", "transfer_moment",
						"dispute_state", "resolution_trigger",
						"observable_surface"]:
					if not r.has(field):
						errs.append("tuple gap " + cls + family
							+ event + field)
				if str(r["transfer_trigger"]).is_empty() \
						or str(r["resolution_trigger"]).is_empty():
					errs.append("trigger gap " + cls + family + event)
	if rows != 200:
		errs.append("census rows != 200")
	for h in HAZARDS:
		if str(HAZARDS[h]) not in ["repaired interim",
				"faithful-preserved interim"]:
			errs.append("hazard unruled " + h)
	return errs
