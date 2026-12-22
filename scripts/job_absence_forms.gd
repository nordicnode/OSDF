class_name JobAbsenceForms
extends RefCounted

## Prompt 18.23 sole owner: job absence forms,
## no worker, material or target, zero-quantity
## orders and zero-tile designations. Host
## Prompt 18.22 is cited, never restated.
## Neighbours 18.2, 18.20 and 18.21 are cited
## only and not re-audited. Absence fields cite
## the Prompt 70.38 template (subject or surface
## class, absence form, empty list, container or
## site behaviour, no-target, owner, witness,
## diagnoser and worker forms, missing-entity
## reference form per consumer, behaviour,
## empty-state text and count form, negation
## condition wording, persistence, auto-clear
## and save, load, retire and mode-transfer
## survival). No rival vocabulary is minted.
## Subordinate registers 140.23 and 444.20 are
## cited by label only.
##
## Genuine evidence first (DF2014 wiki,
## older-version pages): each job corresponds
## to a labor a dwarf must have enabled, jobs
## are created by designations, zones, workshop
## tasks and manager work orders, and an idle
## dwarf with that labor enabled is assigned;
## dwarves completely refuse unassigned labors.
## Unworked jobs show Inactive, distinct from
## Suspended, and the classic job list toggles
## suspend and repeat, cancels a job and removes
## the worker. A workshop job is cancelled with
## a needs announcement when no appropriate item
## is available at that moment, and items tasked
## elsewhere, forbidden, marked for dumping or
## without a path are disregarded for workshop
## tasks. A job cancellation is announced with a
## stated reason, followed by a suspension notice
## for furniture placement and construction.
## Dismantling the wagon cancels a returning
## hauler job as item lost or misplaced while
## the item remains on the ground, and a new
## hauling job may form later. In the manager
## screen the entered quantity 0 means a
## perpetual order, never a quantity of 1, and
## after validation tasks are added to applicable
## workshops until the quota is met. Designations
## mark tiles in a rectangle between 2 corners,
## mining only in pre-existing stone or soil,
## with remove-designation clearing markings.
##
## PARTIAL: no staged genuine 0.47.05 record pins
## the fate, text, count form, substitution rule
## or auto-clear timing for every absence site,
## so every row below is interim, project-chosen
## and non-classic behind the 1 open row
## VERIFY-43.24-18-23-absence, except the genuine
## labor refusal, inactive versus suspended,
## needs cancellation, stated cancellation reason,
## misplaced-item cancellation and manager
## quantity 0 perpetual order. Owner not yet
## wired into the live fortress loop. No FULL.

const PROMPT_OWNER := "18.23"
const HOST_OWNER := "18.22"
const TEMPLATE_OWNER := "70.38"
const NEIGHBOUR_OWNERS: Array[String] = [
	"18.2", "18.20", "18.21"]
const REGISTER_LABELS: Array[String] = [
	"140.23", "444.20"]
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-43.24-18-23-absence"
const VRF_IDS: Array[String] = [VRF_ID]

const SITES: Array[String] = [
	"worker", "material", "target",
	"order_quantity", "designation_set",
]
const FORMS: Array[String] = [
	"none_eligible", "zero_stock", "missing_target",
	"explicit_zero", "empty_set",
]
# Template absence forms, cited from Prompt 70.38.
const TEMPLATE_FORMS: Array[String] = [
	"absent", "present_but_empty", "zero_quantity",
	"null_reference", "unknown_not_yet_known",
	"negated_condition", "default_substituted",
]
const FATES: Array[String] = [
	"wait_inactive", "cancel_with_text",
	"cancel_target_missing", "perpetual_order",
	"no_job_created",
]

# Per site: matching form, fate, behaviour,
# empty text and count, negation wording,
# substitution rule, persistence, genuine anchor.
const PROFILES := {
	"worker": [
		"none_eligible", "wait_inactive",
		"wait: the job stays queued and inactive while no dwarf with the labor enabled is eligible; it is not suspended by the player, not cancelled and does not vanish",
		"empty-state text is the inactive job row itself; count form is 1 waiting job, never blank and never an empty jobs list",
		"negation wording is no worker eligible, distinct from no material in stock and from target not found",
		"no substitution: an ineligible dwarf is never defaulted into the job, and no default worker source exists",
		"the absence persists and auto-clears only when an eligible worker arrives; save, load, retire and mode transfer supply no worker that was absent when saved",
		"each job needs its labor enabled, dwarves refuse unassigned labors, and unworked jobs show Inactive distinct from Suspended"],
	"material": [
		"zero_stock", "cancel_with_text",
		"cancel with text for a workshop job when no appropriate material is available; a manager order instead waits and is re-tasked when stock arrives, and the 2 fates are never merged",
		"cancellation text names the needed material; count form is 0 in stock stated as a number, never blank",
		"negation wording is no material in stock, distinct from no worker eligible and from quantity zero",
		"substitute material is used only where a row names the substitution and its source; an unnamed substitute is refused",
		"a cancelled workshop job does not auto-clear when stock arrives and must be re-queued; a waiting manager order auto-clears as rowed; reload supplies no material",
		"a workshop job cancels with a needs announcement when no appropriate item is available, and tasked, forbidden, dump-marked or pathless items are disregarded"],
	"target": [
		"missing_target", "cancel_target_missing",
		"cancel with text: a missing target tile or item ends that job instance; it never substitutes another tile or item and never waits as if a worker were missing",
		"cancellation text states the target was not found or the item was lost or misplaced; count form is no target in words, never a blank reference",
		"negation wording is target not found, distinct from no worker eligible and from no tiles matching",
		"no substitution: another tile or item is never defaulted in, and any later job on a found target is a new job, not this one revived",
		"the cancellation persists across save and load; reload does not supply the missing target or revive the cancelled instance",
		"dismantling the wagon cancels the returning hauler job as item lost or misplaced while the item remains on the ground, and a new hauling job may form later"],
	"order_quantity": [
		"explicit_zero", "perpetual_order",
		"an authored manager quantity of 0 is a perpetual order and never defaults to 1; an authored plain zero outside the manager is a no-op zero and also never becomes 1",
		"count form is the explicit digit 0 for a perpetual manager order, distinct from blank, from omitted and from unset or default quantity",
		"negation wording is quantity zero, distinct from no material in stock and from quantity unknown",
		"no default quantity is substituted for an authored zero; a default quantity exists only where its source is named and is displayed as a default, never as a present authored value",
		"the authored zero persists across save, load, retire and mode transfer; reload never rewrites it to 1 or to a default",
		"the manager screen quantity entry uses 0 for a perpetual order, and validated orders task applicable workshops until the quota is met"],
	"designation_set": [
		"empty_set", "no_job_created",
		"no-op: a designation matching zero tiles creates no job, cancels nothing and suspends nothing; the empty set is not an empty jobs list and not a cancelled job",
		"empty-state text is no tiles matching with count 0 stated explicitly, never blank and never omitted",
		"negation wording is no tiles matching, distinct from target not found and from no worker eligible",
		"no substitution: neighbouring or default tiles are never designated in place of the empty set",
		"nothing persists to auto-clear; save and load neither create a job from the empty set nor designate tiles that matched none when saved",
		"designations mark tiles in a rectangle between 2 corners, mining only in pre-existing stone or soil, and remove-designation clears markings"],
}

const HAZARDS := [
	{"hazard": "zero-quantity orders defaulting to one",
		"ruling": "repaired",
		"rule": "an authored zero never becomes 1: a manager zero is the genuine perpetual order, a plain zero is a no-op zero, and any rewrite to 1 is refused"},
	{"hazard": "missing targets substituting another tile or item",
		"ruling": "repaired",
		"rule": "a missing target cancels that job instance with text; substituting another tile or item is refused, and a later job is a new job"},
	{"hazard": "no-worker and cancelled jobs behaving identically",
		"ruling": "repaired",
		"rule": "no eligible worker waits inactive and auto-clears on arrival; a cancelled job is ended with its stated reason and never auto-clears"},
	{"hazard": "absent-input jobs silently vanishing without a row",
		"ruling": "repaired",
		"rule": "every absence keeps its rowed fate, text and count form; vanishing with no text, blank count or omitted row is refused"},
]

var jobs: Dictionary = {}


static func _impossible(site: String,
		form: String) -> bool:
	return str(PROFILES[site][0]) != form


static func census() -> Dictionary:
	var impossible := 0
	for s in SITES:
		for f in FORMS:
			if _impossible(s, f):
				impossible += 1
	return {
		"sites": SITES.size(),
		"forms": FORMS.size(),
		"template_forms": TEMPLATE_FORMS.size(),
		"rows": SITES.size() * FORMS.size(),
		"impossible_rows": impossible,
		"rowed_rows": SITES.size() * FORMS.size() \
			- impossible,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"generic_form": false,
	}


static func row(site: String, form: String) -> Dictionary:
	if site not in SITES or form not in FORMS:
		return {}
	var p: Array = PROFILES[site]
	var impossible := _impossible(site, form)
	return {
		"site": site,
		"form": form,
		"verdict": "impossible" if impossible else "rowed",
		"subject_surface_class": site + " absence on a job surface under host Prompt 18.22, cited never restated",
		"absence_form": ("impossible: form " + form + " does not occur at site " + site + "; the rowed form there is " + str(p[0])) if impossible else str(p[0]),
		"empty_list_container_site_behaviour": "an empty jobs list, an empty container and an empty designation set are 3 distinct states with separate text; none is read as another",
		"no_target_owner_witness_diagnoser_worker_forms": "no target, no owner, no witness, no diagnoser and no worker are each stated in words where ruled, never left silent or blank",
		"missing_entity_reference_per_consumer": "every consumer reads the same missing-entity reference form for this row; no consumer invents a present entity",
		"behaviour": str(p[2]),
		"empty_state_text_count_form": str(p[3]),
		"negation_condition_wording": str(p[4]),
		"persistence_auto_clear_fate": str(p[6]),
		"job_fate": str(p[1]),
		"substitution_default_rule": str(p[5]),
		"cancellation_empty_state_text": str(p[3]),
		"known_empty_unknown_unset": "known-empty, unknown not-yet-known and unset or default are distinct forms with distinct display; zero never collapses with unset and blank never collapses with omitted or explicit none",
		"genuine_anchor": str(p[7]),
		"host_cited": HOST_OWNER,
		"template_cited": TEMPLATE_OWNER,
		"neighbours_cited": NEIGHBOUR_OWNERS.duplicate(),
		"registers_cited": REGISTER_LABELS.duplicate(),
		"interim": true,
		"label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}


static func hazard_rows() -> Array:
	var out: Array = []
	for h in HAZARDS:
		var r: Dictionary = (h as Dictionary).duplicate()
		r["interim"] = true
		r["label"] = INTERIM_LABEL
		r["verify"] = VRF_IDS.duplicate()
		out.append(r)
	return out


static func fixture_legs() -> Array:
	var legs: Array = []
	for s in SITES:
		legs.append({
			"leg": s + "_absence_staged",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"zero quantity never defaults to 1",
				"a missing target never substitutes another tile or item",
				"no-worker waiting never behaves as a cancelled job",
				"absent-input jobs never silently vanish without text",
				"known-empty never collapses with unknown",
				"zero never collapses with unset or default",
				"blank never collapses with omitted or explicit none",
				"reload never supplies a worker, material, target or quantity absent when saved",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if SITES.size() != 5 or FORMS.size() != 5 \
			or TEMPLATE_FORMS.size() != 7:
		errs.append("census size")
	var impossible := 0
	for s in SITES:
		for f in FORMS:
			var r := row(s, f)
			if r.is_empty():
				errs.append("missing row " + s)
				continue
			if str(r["verdict"]) == "impossible":
				impossible += 1
			for field in ["subject_surface_class",
					"absence_form",
					"empty_list_container_site_behaviour",
					"no_target_owner_witness_diagnoser_worker_forms",
					"missing_entity_reference_per_consumer",
					"behaviour",
					"empty_state_text_count_form",
					"negation_condition_wording",
					"persistence_auto_clear_fate",
					"job_fate",
					"substitution_default_rule",
					"cancellation_empty_state_text",
					"known_empty_unknown_unset",
					"genuine_anchor"]:
				if str(r.get(field, "")).is_empty():
					errs.append("empty " + field)
			if not bool(r["interim"]):
				errs.append("unlabelled " + s)
	if impossible != 20:
		errs.append("impossible count %d" % impossible)
	if str(row("worker", "none_eligible")["verdict"]) \
			!= "rowed" \
			or str(row("worker", "zero_stock")["verdict"]) \
			!= "impossible" \
			or str(row("order_quantity",
			"explicit_zero")["job_fate"]) \
			!= "perpetual_order" \
			or str(row("designation_set",
			"empty_set")["job_fate"]) \
			!= "no_job_created":
		errs.append("pinned rows")
	if not row("unknown", "none_eligible").is_empty() \
			or not row("worker", "unknown").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 4:
		errs.append("hazards")
	return errs


# Engine: 1 absence record per job instance, fate
# fixed by its rowed site and form. Waiting,
# cancelling, perpetual and no-job fates are
# never interchangeable, and player suspension,
# player cancellation and an empty jobs list are
# separate states again.
func register_absence(job_id: String, site: String,
		form: String, context: String = "workshop",
		quantity: int = -1) -> Dictionary:
	if jobs.has(job_id) or site not in SITES \
			or form not in FORMS:
		return {"standing": "refused", "job": job_id}
	if _impossible(site, form):
		return {"standing": "refused_impossible_row",
			"job": job_id}
	var fate := str(PROFILES[site][1])
	var standing := fate
	var text := ""
	match site:
		"worker":
			text = "No worker eligible"
		"material":
			if context == "manager_order":
				fate = "wait_inactive"
				standing = "waiting_for_material"
				text = "No material in stock"
			else:
				standing = "cancelled"
				text = "Cancels job: needs material"
		"target":
			standing = "cancelled"
			text = "Cancels job: target not found"
		"order_quantity":
			if quantity != 0:
				return {"standing":
					"refused_not_zero", "job": job_id}
			if context == "manager_order":
				standing = "perpetual_order"
				text = "Quantity 0: perpetual order"
			else:
				fate = "no_job_created"
				standing = "no_op_zero"
				text = "Quantity zero: no job"
		"designation_set":
			standing = "no_job_created"
			text = "No tiles matching: 0"
	jobs[job_id] = {
		"id": job_id, "site": site, "form": form,
		"context": context, "fate": fate,
		"standing": standing, "text": text,
		"quantity": quantity, "substitute": "",
		"substitute_source": "", "version": 1,
		"supersedes": "",
	}
	return {"standing": standing, "job": job_id,
		"fate": fate, "text": text,
		"quantity": quantity}


func supply_input(job_id: String,
		input_kind: String) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	# Only waiting absences auto-clear, and only
	# when the missing input itself arrives.
	if str(j["standing"]) == "wait_inactive" \
			and input_kind == "worker":
		j["standing"] = "active"
		j["text"] = "Worker assigned"
		return {"standing": "active", "job": job_id}
	if str(j["standing"]) == "waiting_for_material" \
			and input_kind == "material":
		j["standing"] = "active"
		j["text"] = "Material in stock"
		return {"standing": "active", "job": job_id}
	if str(j["standing"]) == "cancelled":
		return {"standing": "refused_cancelled",
			"job": job_id}
	return {"standing": "refused_no_auto_clear",
		"job": job_id}


func attempt_substitution(job_id: String,
		substitute: String,
		source: String = "") -> Dictionary:
	if not jobs.has(job_id) or substitute.is_empty():
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	# Material substitution only, and only with a
	# named source. Targets, workers, quantities
	# and tiles are never substituted.
	if str(j["site"]) != "material":
		return {"standing": "refused_substitution",
			"job": job_id}
	if source.is_empty():
		return {"standing": "refused_unnamed_source",
			"job": job_id}
	j["substitute"] = substitute
	j["substitute_source"] = source
	return {"standing": "substituted_named_source",
		"job": job_id, "substitute": substitute,
		"source": source}


func rewrite_quantity(job_id: String,
		new_quantity: int) -> Dictionary:
	if not jobs.has(job_id):
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	# An authored zero is never rewritten to 1 or
	# to a default by the absence layer.
	if str(j["site"]) == "order_quantity" \
			and int(j["quantity"]) == 0 \
			and new_quantity != 0:
		return {"standing": "refused_zero_rewrite",
			"job": job_id, "quantity": 0}
	j["quantity"] = new_quantity
	return {"standing": "quantity_set", "job": job_id,
		"quantity": new_quantity}


static func quantity_display(form: String,
		value: int = 0, source: String = "") -> String:
	# Zero, unset/default, unknown and blank are
	# 4 distinct displays; a default names its
	# source and never poses as authored.
	match form:
		"explicit_zero":
			return "0"
		"authored":
			return str(value)
		"unset_default":
			if source.is_empty():
				return "default refused: no source named"
			return "default " + str(value) \
				+ " (source: " + source + ")"
		"unknown_not_yet_known":
			return "quantity unknown"
		"known_empty":
			return "none: 0"
		_:
			return "quantity form refused"


static func classify(state: String) -> String:
	# Absence fates never collapse with player
	# suspension, player cancellation or an empty
	# jobs list.
	match state:
		"wait_inactive":
			return "waiting: no eligible input yet"
		"cancelled":
			return "cancelled with stated reason"
		"player_suspended":
			return "suspended by player"
		"player_cancelled":
			return "cancelled by player"
		"empty_jobs_list":
			return "No jobs: 0"
		"no_job_created":
			return "no job created: empty set"
		"perpetual_order":
			return "perpetual order: quantity 0"
		_:
			return "state refused"


func jobs_list_display() -> Dictionary:
	var live := 0
	for id in jobs:
		if str(jobs[id]["standing"]) \
				not in ["cancelled", "no_job_created",
				"no_op_zero"]:
			live += 1
	if live == 0:
		return {"text": "No jobs", "count": 0,
			"count_form": "explicit none with 0"}
	return {"text": "Jobs listed", "count": live,
		"count_form": "explicit count"}


func correct_absence(job_id: String,
		new_text: String) -> Dictionary:
	if not jobs.has(job_id) or new_text.is_empty():
		return {"standing": "refused", "job": job_id}
	var j: Dictionary = jobs[job_id]
	var old_version := int(j["version"])
	j["text"] = new_text
	j["version"] = old_version + 1
	j["supersedes"] = job_id + "-v" + str(old_version)
	return {"standing": "corrected", "job": job_id,
		"version": int(j["version"]),
		"supersedes": str(j["supersedes"])}


func read_absence(job_id: String) -> Dictionary:
	if not jobs.has(job_id):
		return {}
	return (jobs[job_id] as Dictionary).duplicate(true)


func save_state() -> Dictionary:
	return {"jobs": jobs.duplicate(true)}


func load_state(state: Dictionary) -> void:
	# Reload supplies nothing that was absent.
	jobs = (state.get("jobs", {}) \
		as Dictionary).duplicate(true)
