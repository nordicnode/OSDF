class_name CitizenObligation
extends RefCounted

## Prompt 17.30 sole owner: citizen obligation
## forms -- citizen/fortress reciprocal duties, need
## as duty source and conflicting-duty resolution.
## Prompt 17.29 owns the host surface and is cited,
## restated none and not edited; neighbours 17.28
## and 17.29 are cited and not re-audited; obligation
## records cite the single Prompt 70.48 template and
## never redefine it; subordinate registers 140.33
## and 444.30 are cited by label only. Built before
## 70.48, rows are interim, PARTIAL naming 70.48.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Thought -- thoughts are the reported
## observations and sentiments of dwarves, visible on
## the thoughts and preferences subscreen, and recent
## emotions contribute to stress; a dwarf who got
## hungry or thirsty and did not eat or drink soon
## enough gets a hungry or thirsty thought, and one
## who has not had food or drink for a long time
## gets a starving or dehydrated thought; sleeping
## without a proper room, or on mud, dirt, grass or
## rocks when no bed could be found, gives unhappy
## thoughts. Food -- dwarves need food as well as
## drink, unfed dwarves progress from hunger to
## starvation and ultimately to death, and at the
## hungry, thirsty and tired thresholds the dwarf
## gets an unhappy thought and cancels the current
## job to eat, drink or sleep. Sleep -- along with
## eating and drinking, sleep is a necessary
## maintenance activity dwarves perform at
## intervals, proper sleep with a bed is a key
## component of happiness, and military dwarves on
## active service forgo sleep for duty but are
## unhappy when they finally sleep and can fall
## unconscious if exhausted. Civilian alert -- a
## civilian alert confines all civilians to a
## specific burrow, dwarves outside immediately
## cancel their current task and retreat to the
## burrow, and dwarves will not leave the burrow
## for food or drink. Mandate -- a mandate is a
## noble's request that dwarves produce a certain
## item, fulfilling it gives the noble a happy
## thought, a production mandate gives roughly half
## a year to fulfil it, if it expires unfulfilled
## the noble gets an unhappy thought and 1 or more
## dwarves are sentenced to punishment for the
## violation of production order crime, and the
## mandates of a noble end automatically when the
## noble dies.
##
## PARTIAL: whether classic records reciprocal
## citizen/fortress duties as obligations at all,
## which needs create fortress duties versus citizen
## duties, exact deadlines, breach and excuse rules,
## sanctions beyond the pinned mandate punishment,
## delegation and substitution, transfer or
## inheritance on death, appointment or absence, and
## how alert, need and job duties resolve against
## each other in genuine 0.47.05 internals are not
## staged, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-53.23-17-30-obligation. The genuine-pinned
## hungry, thirsty, tired, starving and dehydrated
## thoughts with job cancellation at need thresholds,
## civilian alert confinement with tasks cancelled
## and no leaving for food or drink, and mandates
## expiring unfulfilled into unhappy thought and
## punishment and ending on the noble's death are
## kept faithful and never silently repaired. Owner
## not yet wired live into the fortress loop; no
## FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.30"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-53.23-17-30-obligation"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.48"
const HOST_CITED := "17.29"
const NEIGHBOURS_CITED: Array[String] = ["17.28", "17.29"]
const REGISTERS_CITED: Array[String] = ["140.33", "444.30"]

const SURFACES: Array[String] = [
	"citizen_needs_thoughts", "burrows_alerts",
	"citizen_assignment_movement",
]
const OBLIGATION_FORMS: Array[String] = [
	"duty_source", "obligor_obligee",
	"performance_standard_deadline",
	"discharge_fulfilment", "breach_default",
	"excuse_impossibility", "sanction_remedy",
	"delegation_substitution",
	"transfer_inheritance_death_appointment_absence",
	"conflicting_duties",
	"player_versus_simulation_boundary",
]
const VARIANTS: Array[String] = [
	"fulfilled", "pending", "overdue", "breached",
	"excused", "discharged", "transferred",
	"no_obligation",
]
const SOURCES: Array[String] = [
	"office", "promise", "debt", "contract",
	"mandate", "custom", "need",
]
const NEEDS: Array[String] = [
	"food", "drink", "sleep", "shelter", "safety",
]
const TRANSFER_TRIGGERS: Array[String] = [
	"death", "appointment", "absence",
]
const BOUNDARIES: Array[String] = [
	"save_load", "retire", "transform", "transfer",
	"mode_transfer",
]
const EXCUSES: Array[String] = [
	"alert_confinement", "no_provision_available",
	"incapacitated", "path_blocked",
	"obligor_dead_no_successor",
]

const HAZARDS := {
	"citizen_starving_under_alert_no_fortress_duty_recorded":
		"repaired_alert_conflict_records_fortress_provision_duty_named_citizen_excused_never_silently_starving",
	"need_treated_as_citizen_breach":
		"repaired_need_is_fortress_duty_source_citizen_never_in_breach_for_being_hungry_thirsty_or_tired",
	"alert_duty_overriding_eating_no_resolution_rowed":
		"repaired_conflicting_duty_resolution_rowed_alert_wins_movement_need_wins_over_job_fortress_owes_provision_inside",
	"fulfilled_need_still_enforced_against_fortress":
		"repaired_fulfilled_and_discharged_duties_never_enforced_again_named",
}

var citizens: Dictionary = {}
var obligations: Dictionary = {}
var events: Array = []
var surfaced: Array = []
var tick := 0


static func census() -> Dictionary:
	return {
		"surfaces": SURFACES.size(),
		"obligation_forms": OBLIGATION_FORMS.size(),
		"variants": VARIANTS.size(),
		"sources": SOURCES.size(),
		"needs": NEEDS.size(),
		"transfer_triggers": TRANSFER_TRIGGERS.size(),
		"boundaries": BOUNDARIES.size(),
		"rows": SURFACES.size() * OBLIGATION_FORMS.size(),
		"possible_rows": SURFACES.size()
			* OBLIGATION_FORMS.size(),
		"impossible_rows": 0,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 8,
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not OBLIGATION_FORMS.has(form):
		return {}
	return {
		"surface": surface,
		"obligation_form": form,
		"variants": VARIANTS.duplicate(),
		"sources": SOURCES.duplicate(),
		"needs": NEEDS.duplicate(),
		"transfer_triggers": TRANSFER_TRIGGERS.duplicate(),
		"boundaries": BOUNDARIES.duplicate(),
		"possible": true,
		"duty_source":
			"every_duty_names_source_office_promise_debt_contract_mandate_custom_or_need_no_source_recorded_stated_in_words_need_creates_fortress_duty_never_citizen_breach",
		"obligor_obligee":
			"obligor_and_obligee_named_citizen_to_fortress_and_fortress_to_citizen_reciprocal_unknown_obligor_never_binding_no_obligor_or_obligee_stated_in_words",
		"performance_standard_deadline":
			"standard_and_deadline_named_no_standard_or_deadline_stated_in_words_pending_distinct_from_overdue_deadline_expiry_named",
		"discharge_fulfilment":
			"fulfilment_by_obligor_or_delegate_only_non_obligor_performance_refused_named_fulfilled_distinct_from_discharged_by_obligee_release",
		"breach_default":
			"overdue_unperformed_duty_breaches_named_breached_distinct_from_excused_unmet_need_recorded_as_thought_and_fortress_breach_never_citizen_breach",
		"excuse_impossibility":
			"alert_confinement_no_provision_incapacity_blocked_path_excuse_named_excused_distinct_from_breached_and_from_no_obligation",
		"sanction_remedy":
			"sanction_only_on_breached_duty_mandate_breach_violation_of_production_order_punishment_need_breach_unhappy_thought_and_stress_no_citizen_punishment_for_need",
		"delegation_substitution":
			"delegate_may_perform_substitution_replaces_obligor_named_duty_neither_vanishes_nor_duplicates",
		"transfer_inheritance":
			"death_appointment_absence_trigger_recipient_and_observers_named_no_recipient_excused_named_mandate_ends_on_noble_death_discharged",
		"conflicting_duties":
			"alert_wins_movement_over_need_and_job_urgent_need_wins_over_job_cancelling_it_named_fortress_owes_provision_inside_alert_burrow_citizen_excused",
		"player_versus_simulation_boundary":
			"simulation_need_creates_fortress_duty_player_assigns_work_and_alerts_noble_creates_mandate_player_cannot_discharge_need_by_fiat_only_by_provision",
		"obligation_audit":
			"obligation_state_decided_by_owner_before_the_performance_it_governs_event_record_of_creation_fulfilment_overdue_breach_excuse_discharge_delegation_transfer_survives_for_inspection",
		"obligation_persistence":
			"save_load_retire_transform_transfer_mode_transfer_preserve_source_obligor_obligee_standard_deadline_state_or_print_recomputation_point",
		"unknown_unmapped":
			"unknown_or_unmapped_obligation_represented_no_obligation_never_silently_binding_unrowed_duty_gets_no_invented_obligor_deadline_or_sanction",
		"identities_markers":
			"citizen_fortress_need_thought_burrow_alert_job_food_drink_bed_safety_source_obligor_obligee_standard_deadline_discharge_breach_excuse_sanction_delegation_transfer_markers",
		"feedback_surface":
			"source_obligor_obligee_standard_deadline_and_state_where_row_grants_surface_no_fulfilled_as_discharged_no_pending_as_overdue_no_breached_as_excused_no_transferred_as_discharged_no_no_obligation_as_excused",
		"template_cited": TEMPLATE_CITED,
		"host_cited": HOST_CITED,
		"neighbours_cited": NEIGHBOURS_CITED.duplicate(),
		"registers_cited": REGISTERS_CITED.duplicate(),
		"verify": VRF_IDS.duplicate(),
		"interim": true,
		"interim_label": INTERIM_LABEL,
	}


static func validate() -> Array[String]:
	var problems: Array[String] = []
	var c := census()
	if int(c["rows"]) != 33 \
			or int(c["possible_rows"]) != 33 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["variants"]) != 8 \
			or int(c["sources"]) != 7 \
			or int(c["needs"]) != 5 \
			or int(c["transfer_triggers"]) != 3:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in OBLIGATION_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["conflicting_duties"]) == "" \
					or str(r["duty_source"]) == "":
				problems.append("row_" + surface)
				return problems
	return problems


static func fixture_legs() -> Array:
	var legs: Array = []
	for leg in VARIANTS:
		legs.append({
			"leg": leg,
			"fixture_cited": "6.14",
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"need_never_presented_as_citizen_breach",
				"fulfilled_never_presented_as_discharged",
				"pending_never_presented_as_overdue",
				"breached_never_presented_as_excused",
				"transferred_never_presented_as_discharged",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func add_citizen(id: String, labours: Array = []) -> Dictionary:
	if id == "" or citizens.has(id):
		return {"standing": "refused_citizen"}
	citizens[id] = {
		"labours": labours.duplicate(),
		"job": "", "alert_burrow": "",
		"thoughts": [],
	}
	return {"standing": "citizen_added", "citizen": id}


func _record(kind: String, detail: Dictionary) -> void:
	var event := {"kind": kind, "tick": tick}
	for key in detail:
		event[key] = detail[key]
	events.append(event)


func _surface(citizen_id: String, standing: String,
		extra: Dictionary = {}) -> void:
	var entry := {"citizen": citizen_id,
		"standing": standing, "tick": tick}
	for key in extra:
		entry[key] = extra[key]
	surfaced.append(entry)


## Create one obligation. Unknown obligor or obligee
## is never binding; no source is stated in words
## by refusal, never invented.
func create_obligation(id: String, source: String,
		obligor: String, obligee: String,
		performance: String,
		deadline_tick: int = -1) -> Dictionary:
	if id == "" or obligations.has(id) \
			or not SOURCES.has(source) \
			or obligor == "" or obligor == "unknown" \
			or obligee == "" or obligee == "unknown" \
			or performance == "":
		return {"standing": "refused_obligation",
			"variant": "no_obligation",
			"binding": false}
	obligations[id] = {
		"source": source, "obligor": obligor,
		"obligee": obligee,
		"performance": performance,
		"deadline_tick": deadline_tick,
		"state": "pending", "delegate": "",
		"excuse": "", "sanction": "",
		"created_tick": tick,
	}
	_record("created", {"obligation": id,
		"source": source, "obligor": obligor,
		"obligee": obligee})
	return {"standing": "pending", "variant": "pending",
		"obligation": id, "obligor": obligor,
		"obligee": obligee, "binding": true}


func get_obligation(id: String) -> Dictionary:
	if not obligations.has(id):
		return {"standing": "no_obligation",
			"variant": "no_obligation",
			"binding": false}
	var o: Dictionary = obligations[id]
	return {"standing": str(o["state"]),
		"variant": str(o["state"]),
		"obligation": id, "binding": true,
		"obligor": str(o["obligor"]),
		"obligee": str(o["obligee"]),
		"source": str(o["source"])}


## Need as duty source: the fortress owes provision
## to the citizen. The citizen is never in breach
## for being hungry, thirsty or tired.
func need_duty(id: String, citizen_id: String,
		need: String,
		deadline_tick: int = -1) -> Dictionary:
	if not citizens.has(citizen_id) \
			or not NEEDS.has(need):
		return {"standing": "refused_need_duty",
			"variant": "no_obligation"}
	var made := create_obligation(id, "need",
		"fortress", citizen_id,
		"provide_" + need, deadline_tick)
	if str(made["standing"]) == "pending":
		made["need"] = need
		made["citizen_breach"] = false
	return made


## Fulfilment by the obligor or its delegate only.
## A non-obligor performing is refused named, and
## fulfilment is distinct from discharge.
func fulfil(id: String, actor: String) -> Dictionary:
	if not obligations.has(id):
		return {"standing": "no_obligation",
			"variant": "no_obligation"}
	var o: Dictionary = obligations[id]
	if str(o["state"]) not in ["pending", "overdue",
			"transferred"]:
		return {"standing": "refused_fulfil_inactive",
			"variant": str(o["state"])}
	if actor != str(o["obligor"]) \
			and actor != str(o["delegate"]):
		_surface(str(o["obligee"]),
			"performance_refused_non_obligor",
			{"obligation": id, "actor": actor})
		return {"standing": "refused_non_obligor",
			"variant": str(o["state"]),
			"actor": actor}
	o["state"] = "fulfilled"
	_record("fulfilled", {"obligation": id,
		"actor": actor})
	return {"standing": "fulfilled",
		"variant": "fulfilled", "obligation": id,
		"enforced_again": false}


## Discharge is release by the obligee (or the
## player for fortress duties), distinct from
## fulfilment. A need duty cannot be discharged by
## fiat: only provision fulfils it.
func discharge(id: String, actor: String) -> Dictionary:
	if not obligations.has(id):
		return {"standing": "no_obligation",
			"variant": "no_obligation"}
	var o: Dictionary = obligations[id]
	if str(o["state"]) not in ["pending", "overdue",
			"transferred", "breached"]:
		return {"standing": "refused_discharge_inactive",
			"variant": str(o["state"])}
	if str(o["source"]) == "need":
		_surface(str(o["obligee"]),
			"need_discharge_refused_provision_only",
			{"obligation": id, "actor": actor})
		return {"standing": "refused_need_discharge_by_fiat",
			"variant": str(o["state"])}
	if actor != str(o["obligee"]) and actor != "player":
		return {"standing": "refused_discharge_actor",
			"variant": str(o["state"])}
	o["state"] = "discharged"
	_record("discharged", {"obligation": id,
		"actor": actor})
	return {"standing": "discharged",
		"variant": "discharged", "obligation": id,
		"enforced_again": false}


## Excuse for impossibility, distinct from breach
## and from no-obligation. An excused duty carries
## no sanction.
func excuse(id: String, reason: String) -> Dictionary:
	if not obligations.has(id) \
			or not EXCUSES.has(reason):
		return {"standing": "refused_excuse"}
	var o: Dictionary = obligations[id]
	if str(o["state"]) not in ["pending", "overdue",
			"transferred"]:
		return {"standing": "refused_excuse_inactive",
			"variant": str(o["state"])}
	o["state"] = "excused"
	o["excuse"] = reason
	_surface(str(o["obligee"]), "duty_excused",
		{"obligation": id, "reason": reason})
	_record("excused", {"obligation": id,
		"reason": reason})
	return {"standing": "excused", "variant": "excused",
		"obligation": id, "reason": reason,
		"sanction": ""}


## Advance time tick by tick: a pending duty past
## its deadline is overdue, and an overdue duty
## still unperformed on the next tick breaches
## named. Breach of a need duty records the
## citizen's unhappy thought against the fortress,
## never a citizen breach.
func advance_tick(steps: int = 1) -> Dictionary:
	var overdue: Array = []
	var breached: Array = []
	for step in steps:
		tick += 1
		for id in obligations:
			var o: Dictionary = obligations[id]
			var deadline := int(o["deadline_tick"])
			if deadline < 0:
				continue
			if str(o["state"]) in ["pending",
					"transferred"] \
					and tick > deadline:
				o["state"] = "overdue"
				overdue.append(id)
				_surface(str(o["obligee"]),
					"duty_overdue",
					{"obligation": id})
				_record("overdue",
					{"obligation": id})
			elif str(o["state"]) == "overdue" \
					and tick > deadline + 1:
				o["state"] = "breached"
				breached.append(id)
				_surface(str(o["obligee"]),
					"duty_breached",
					{"obligation": id,
						"obligor": str(o["obligor"])})
				_record("breached",
					{"obligation": id,
						"obligor": str(o["obligor"])})
				if str(o["source"]) == "need" \
						and citizens.has(
							str(o["obligee"])):
					var thoughts: Array = citizens[
						str(o["obligee"])]["thoughts"]
					thoughts.append(
						"unmet_need_" + str(
							o["performance"]))
	return {"standing": "tick_advanced", "tick": tick,
		"overdue": overdue, "breached": breached}


## Sanction or remedy, only on a breached duty.
## Mandate breach is the genuine violation of
## production order punishment; need breach is an
## unhappy thought and stress, never citizen
## punishment.
func apply_sanction(id: String) -> Dictionary:
	if not obligations.has(id):
		return {"standing": "no_obligation",
			"variant": "no_obligation"}
	var o: Dictionary = obligations[id]
	if str(o["state"]) != "breached":
		return {"standing": "refused_sanction_not_breached",
			"variant": str(o["state"]),
			"sanction": ""}
	var sanction := "remedy_surfaced_named"
	if str(o["source"]) == "mandate":
		sanction = "violation_of_production_order_punishment"
	elif str(o["source"]) == "need":
		sanction = "unhappy_thought_and_stress_no_citizen_punishment"
	o["sanction"] = sanction
	_record("sanction", {"obligation": id,
		"sanction": sanction})
	return {"standing": "sanction_applied",
		"variant": "breached", "obligation": id,
		"sanction": sanction}


## Delegation: the delegate may perform, the duty
## itself neither vanishes nor duplicates.
func delegate(id: String, delegate_id: String) -> Dictionary:
	if not obligations.has(id) or delegate_id == "" \
			or delegate_id == "unknown":
		return {"standing": "refused_delegation"}
	var o: Dictionary = obligations[id]
	if str(o["state"]) not in ["pending", "overdue",
			"transferred"]:
		return {"standing": "refused_delegation_inactive",
			"variant": str(o["state"])}
	o["delegate"] = delegate_id
	_record("delegated", {"obligation": id,
		"delegate": delegate_id})
	return {"standing": "delegated",
		"variant": str(o["state"]),
		"obligation": id, "delegate": delegate_id,
		"obligor": str(o["obligor"])}


## Transfer or inheritance on death, appointment or
## absence: recipient and observers named, state
## transferred distinct from discharged. No
## recipient excuses the duty named instead of
## letting it vanish.
func transfer(id: String, trigger: String,
		recipient: String) -> Dictionary:
	if not obligations.has(id) \
			or not TRANSFER_TRIGGERS.has(trigger):
		return {"standing": "refused_transfer"}
	var o: Dictionary = obligations[id]
	if str(o["state"]) not in ["pending", "overdue",
			"transferred"]:
		return {"standing": "refused_transfer_inactive",
			"variant": str(o["state"])}
	var previous := str(o["obligor"])
	if recipient == "" or recipient == "unknown":
		var excused := excuse(id,
			"obligor_dead_no_successor")
		excused["trigger"] = trigger
		excused["from"] = previous
		return excused
	o["obligor"] = recipient
	o["delegate"] = ""
	o["state"] = "transferred"
	_record("transferred", {"obligation": id,
		"trigger": trigger, "from": previous,
		"to": recipient,
		"observers": ["citizens", "fortress"]})
	return {"standing": "transferred",
		"variant": "transferred", "obligation": id,
		"from": previous, "to": recipient,
		"trigger": trigger,
		"deadline_tick": int(o["deadline_tick"])}


## Obligor death: every duty they owe transfers to
## the successor or is excused named.
func obligor_death(obligor: String,
		successor: String = "") -> Dictionary:
	var moved: Array = []
	var excused: Array = []
	for id in obligations.keys():
		var o: Dictionary = obligations[id]
		if str(o["obligor"]) == obligor \
				and str(o["state"]) in ["pending",
					"overdue", "transferred"]:
			var result := transfer(id, "death",
				successor)
			if str(result["standing"]) == "transferred":
				moved.append(id)
			else:
				excused.append(id)
	return {"standing": "obligor_death_handled",
		"obligor": obligor, "successor": successor,
		"transferred": moved, "excused": excused}


## A noble's mandates end automatically when the
## noble dies (genuine): discharged, named, never
## enforced against anyone afterwards.
func noble_death(noble: String) -> Dictionary:
	var ended: Array = []
	for id in obligations:
		var o: Dictionary = obligations[id]
		if str(o["source"]) == "mandate" \
				and str(o["obligee"]) == noble \
				and str(o["state"]) in ["pending",
					"overdue", "transferred"]:
			o["state"] = "discharged"
			ended.append(id)
			_record("mandate_ended_noble_death",
				{"obligation": id, "noble": noble})
	return {"standing": "mandates_ended",
		"noble": noble, "discharged": ended}


## Reciprocal assignment duties: work with an
## enabled labour creates a citizen duty to the
## fortress and a fortress provision duty back.
## Work without the labour creates no citizen
## obligation at all.
func assign_work(citizen_id: String, job: String,
		labour: String) -> Dictionary:
	if not citizens.has(citizen_id) or job == "":
		return {"standing": "refused_assignment"}
	var c: Dictionary = citizens[citizen_id]
	if not (c["labours"] as Array).has(labour):
		_surface(citizen_id,
			"no_obligation_unassigned_labour",
			{"job": job, "labour": labour})
		return {"standing": "no_obligation",
			"variant": "no_obligation",
			"citizen_duty": "",
			"fortress_duty": ""}
	c["job"] = job
	var citizen_duty := "job_" + citizen_id + "_" + job
	var fortress_duty := "provision_" + citizen_id \
		+ "_" + job
	create_obligation(citizen_duty, "custom",
		citizen_id, "fortress", "perform_" + job)
	need_duty(fortress_duty, citizen_id, "safety")
	return {"standing": "reciprocal_duties_created",
		"variant": "pending",
		"citizen_duty": citizen_duty,
		"fortress_duty": fortress_duty}


## Conflicting-duty resolution, rowed: an alert
## wins movement over need and job (genuine: no
## leaving the burrow for food or drink), the job
## cancels named, the fortress owes provision
## inside the burrow and the citizen is excused.
## Without an alert, an urgent need wins over the
## job and cancels it named (genuine thresholds).
func resolve_conflict(citizen_id: String,
		alert_burrow: String, need: String,
		need_urgent: bool, job: String) -> Dictionary:
	if not citizens.has(citizen_id):
		return {"standing": "refused_conflict"}
	var c: Dictionary = citizens[citizen_id]
	if alert_burrow != "":
		c["alert_burrow"] = alert_burrow
		var cancelled := job
		c["job"] = ""
		var fortress_duty := ""
		if need != "" and NEEDS.has(need):
			fortress_duty = "alert_provision_" \
				+ citizen_id + "_" + need
			if not obligations.has(fortress_duty):
				need_duty(fortress_duty,
					citizen_id, need,
					tick + 10)
		_surface(citizen_id,
			"conflict_alert_wins_movement",
			{"burrow": alert_burrow, "need": need,
				"job_cancelled": cancelled,
				"fortress_duty": fortress_duty})
		_record("conflict_resolved",
			{"citizen": citizen_id,
				"winner": "alert",
				"need": need, "job": cancelled})
		return {"standing": "alert_wins_movement",
			"winner": "alert",
			"citizen": citizen_id,
			"burrow": alert_burrow,
			"job_cancelled": cancelled,
			"fortress_duty": fortress_duty,
			"citizen_breach": false,
			"citizen_excused": true,
			"leaves_for_food_or_drink": false}
	if need != "" and need_urgent:
		var cancelled_job := job
		c["job"] = ""
		_surface(citizen_id,
			"conflict_need_wins_over_job",
			{"need": need,
				"job_cancelled": cancelled_job})
		_record("conflict_resolved",
			{"citizen": citizen_id,
				"winner": "need",
				"need": need, "job": cancelled_job})
		return {"standing": "need_wins_over_job",
			"winner": "need",
			"citizen": citizen_id, "need": need,
			"job_cancelled": cancelled_job,
			"citizen_breach": false}
	c["job"] = job
	return {"standing": "job_proceeds",
		"winner": "job", "citizen": citizen_id,
		"job": job, "citizen_breach": false}


## Enforcement: fulfilled, discharged, excused and
## no-obligation duties are never enforced again.
func enforce(id: String) -> Dictionary:
	if not obligations.has(id):
		return {"standing": "not_enforced_no_obligation",
			"variant": "no_obligation",
			"enforced": false}
	var o: Dictionary = obligations[id]
	if str(o["state"]) in ["fulfilled", "discharged",
			"excused"]:
		return {"standing": "not_enforced_" \
				+ str(o["state"]),
			"variant": str(o["state"]),
			"enforced": false}
	return {"standing": "enforced",
		"variant": str(o["state"]),
		"obligation": id, "enforced": true,
		"obligor": str(o["obligor"])}


func cross_boundary(citizen_id: String,
		boundary: String) -> Dictionary:
	if not citizens.has(citizen_id) \
			or not BOUNDARIES.has(boundary):
		return {"standing": "refused_boundary"}
	var owed: Array = []
	for id in obligations:
		var o: Dictionary = obligations[id]
		if str(o["obligee"]) == citizen_id \
				or str(o["obligor"]) == citizen_id:
			owed.append(id)
	return {"standing": "obligations_preserved",
		"boundary": boundary, "citizen": citizen_id,
		"obligations": owed,
		"ungranted_outcomes_invented": false}


func save_state() -> Dictionary:
	return {
		"citizens": citizens.duplicate(true),
		"obligations": obligations.duplicate(true),
		"events": events.duplicate(true),
		"surfaced": surfaced.duplicate(true),
		"tick": tick,
	}


func load_state(state: Dictionary) -> void:
	citizens = (state.get("citizens", {})
		as Dictionary).duplicate(true)
	obligations = (state.get("obligations", {})
		as Dictionary).duplicate(true)
	events = (state.get("events", []) as Array).duplicate(true)
	surfaced = (state.get("surfaced", [])
		as Array).duplicate(true)
	tick = int(state.get("tick", 0))
