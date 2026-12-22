class_name CitizenAuthority
extends RefCounted

## Prompt 17.29 sole owner: citizen authority forms --
## who may command citizens, labour/assignment
## authority, refusal and transfer. Prompt 17.28 owns
## the host surface and is cited, restated none and
## not edited; neighbours 17.27 and 17.28 are cited
## and not re-audited; authority records cite the
## single Prompt 70.47 template and never redefine
## it; subordinate registers 140.32 and 444.29 are
## cited by label only. Built before 70.47, rows are
## interim, PARTIAL naming 70.47.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): Labor -- dwarves function as
## semi-autonomous entities, usually fulfilling their
## own basic needs, and sometimes performing jobs
## when able; each job corresponds to a labor which a
## dwarf must have enabled to perform, enabling
## labors tells them what jobs they can do, jobs are
## created by designations, zones, workshop tasks and
## manager work orders and an idle dwarf with that
## labor enabled will be assigned the job, and
## dwarves do not merely prefer assigned labors, they
## will completely refuse to do unassigned labors;
## basic needs such as eating, sleeping and drinking
## are not assigned but are created automatically as
## needed. Manager -- the manager is a noble
## appointed on the nobles screen who allows large
## production orders and workshop profiles, a manager
## only performs their duties in their office, if
## there are at least 20 dwarves total the manager
## must go to their office to validate each work
## order before production begins, and the manager
## will not perform their duties if socializing,
## drinking, eating, asleep or otherwise
## incapacitated. Squad -- a squad is a group of
## military dwarves who share the same schedule and
## active military orders and carry out the orders
## given them, the militia commander acts as
## commander-in-chief of all squads and each later
## squad has its own militia captain who reports to
## the militia commander, and when you add a dwarf
## to one squad they will be removed from another.
## Forbid -- an item that is forbidden will never be
## handled by your dwarves, forbidden stone will not
## be used at workshops, and forbidding an item
## hauled by a dwarf will cause him to drop it once
## he realizes it is forbidden.
##
## PARTIAL: who may command a citizen beyond the
## pinned player labour, manager-office and squad
## hierarchy surfaces, how delegation, revocation,
## contested control between 2 commanders, refusal
## and abandonment, and transfer on a commander's
## death, appointment or absence actually resolve in
## genuine 0.47.05 internals, and whether labour
## assignments survive a commander's death are not
## staged, so those rows are interim and
## project-chosen, non-classic, behind the 1 open row
## VERIFY-52.23-17-29-authority. The genuine-pinned
## complete refusal of unassigned labors,
## semi-autonomous basic needs created automatically,
## manager appointment with office validation at 20
## or more dwarves and no duties while incapacitated,
## squad orders under a militia commander with
## captains reporting to him and squad assignment
## removing a dwarf from another squad, and forbidden
## items never handled with a hauled forbidden item
## dropped are kept faithful and never silently
## repaired. Owner not yet wired live into the
## fortress loop; no FULL claim, FULL remains 0.

const PROMPT_OWNER := "17.29"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-52.23-17-29-authority"
const VRF_IDS: Array[String] = [VRF_ID]
const TEMPLATE_CITED := "70.47"
const HOST_CITED := "17.28"
const NEIGHBOURS_CITED: Array[String] = ["17.27", "17.28"]
const REGISTERS_CITED: Array[String] = ["140.32", "444.29"]

const SURFACES: Array[String] = [
	"citizen_needs_thoughts", "burrows_alerts",
	"citizen_assignment_movement",
]
const AUTHORITY_FORMS: Array[String] = [
	"authority_holder_source_scope",
	"grant_delegation_revocation",
	"contested_control",
	"override_refusal_handling",
	"transfer_on_death_appointment_absence",
	"player_versus_simulation_boundary",
	"forbidden_allowed_toggles_as_authority_acts",
]
const VARIANTS: Array[String] = [
	"granted", "delegated", "revoked", "contested",
	"overridden", "refused", "expired", "no_authority",
]
const SOURCES: Array[String] = [
	"player", "office", "ownership", "delegation",
	"simulation",
]
const HOLDER_KINDS: Array[String] = [
	"player", "office_holder", "squad_captain",
	"simulation_need",
]
const SCOPES: Array[String] = [
	"labour_assignment", "citizen_command",
	"burrow_alert_binding", "squad_orders",
	"forbidden_toggle", "need_satisfaction",
]
const TRANSFER_TRIGGERS: Array[String] = [
	"death", "appointment", "absence",
]
const BOUNDARIES: Array[String] = [
	"save_load", "retire", "transform", "transfer",
	"mode_transfer",
]
const NEEDS: Array[String] = ["eat", "drink", "sleep"]

const HAZARDS := {
	"citizens_commanded_by_actors_with_no_authority":
		"repaired_no_authority_actor_refused_named_never_obeyed_by_default",
	"labour_revoked_or_retained_past_commander_death_unrowed":
		"repaired_transfer_or_lapse_named_labour_retained_explicitly_tasks_under_lapsed_authority_cancelled_named",
	"refusal_or_abandonment_silently_overridden":
		"repaired_refusal_and_need_override_surfaced_named_never_silently_overridden",
}

var citizens: Dictionary = {}
var authorities: Dictionary = {}
var items: Dictionary = {}
var events: Array = []
var surfaced: Array = []
var tick := 0


static func census() -> Dictionary:
	return {
		"surfaces": SURFACES.size(),
		"authority_forms": AUTHORITY_FORMS.size(),
		"variants": VARIANTS.size(),
		"sources": SOURCES.size(),
		"holder_kinds": HOLDER_KINDS.size(),
		"scopes": SCOPES.size(),
		"transfer_triggers": TRANSFER_TRIGGERS.size(),
		"boundaries": BOUNDARIES.size(),
		"rows": SURFACES.size() * AUTHORITY_FORMS.size(),
		"possible_rows": SURFACES.size()
			* AUTHORITY_FORMS.size(),
		"impossible_rows": 0,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": 8,
	}


static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not AUTHORITY_FORMS.has(form):
		return {}
	return {
		"surface": surface,
		"authority_form": form,
		"variants": VARIANTS.duplicate(),
		"sources": SOURCES.duplicate(),
		"holder_kinds": HOLDER_KINDS.duplicate(),
		"scopes": SCOPES.duplicate(),
		"transfer_triggers": TRANSFER_TRIGGERS.duplicate(),
		"boundaries": BOUNDARIES.duplicate(),
		"possible": true,
		"holder_source_scope":
			"every_act_names_holder_kind_source_scope_subject_and_duration_no_holder_recorded_no_source_no_scope_stated_in_words_unknown_holder_never_authorised",
		"grant_delegation_revocation":
			"grant_and_delegation_distinct_delegation_only_from_active_covering_authority_revocation_by_grantor_or_player_stops_acting_mid_act_task_cancelled_named",
		"contested_control":
			"citizen_under_2_commanders_is_contested_rowed_not_resolved_by_job_order_player_resolution_names_winner_loser_order_cancelled_named",
		"override_refusal_handling":
			"unassigned_labour_completely_refused_urgent_need_overrides_player_job_abandonment_surfaced_named_refusal_distinct_from_no_authority_and_from_overridden",
		"transfer_on_death_appointment_absence":
			"trigger_recipient_and_observers_named_scope_and_duration_preserved_no_recipient_lapses_to_no_authority_labour_retained_explicitly_never_silently",
		"player_versus_simulation_boundary":
			"player_commands_labour_burrow_alert_squad_and_forbidden_toggles_simulation_need_commands_eat_drink_sleep_only_and_begins_where_need_is_urgent",
		"forbidden_allowed_toggles":
			"forbid_and_reclaim_are_player_authority_acts_forbidden_item_never_handled_hauled_forbidden_item_dropped_named",
		"authority_audit":
			"authority_state_decided_by_owner_before_the_act_it_gates_event_record_of_grant_delegation_revocation_expiry_contest_override_refusal_transfer_survives_for_inspection",
		"authority_persistence":
			"save_load_retire_transform_transfer_mode_transfer_preserve_holder_source_scope_duration_state_or_print_recomputation_point",
		"unknown_unmapped":
			"unknown_or_unmapped_holder_represented_unknown_never_silently_authorised_unrowed_authority_gets_no_invented_holder_grant_or_transfer",
		"identities_markers":
			"citizen_commander_office_holder_squad_captain_labour_assignment_burrow_alert_simulation_need_holder_source_scope_duration_delegation_contest_refusal_override_transfer_markers",
		"feedback_surface":
			"holder_source_scope_duration_grant_state_contested_outcome_override_refusal_and_transfer_state_where_row_grants_surface_no_granted_as_delegated_no_revoked_as_expired_no_contested_as_overridden_no_refused_as_no_authority_no_unknown_as_authorised",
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
	if int(c["rows"]) != 21 \
			or int(c["possible_rows"]) != 21 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["variants"]) != 8 \
			or int(c["sources"]) != 5 \
			or int(c["scopes"]) != 6 \
			or int(c["transfer_triggers"]) != 3:
		problems.append("census_counts")
	for surface in SURFACES:
		for form in AUTHORITY_FORMS:
			var r := row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or str(r["contested_control"]) == "" \
					or str(r["override_refusal_handling"]) == "":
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
				"no_authority_actor_never_obeyed_by_default",
				"granted_never_presented_as_delegated",
				"revoked_never_presented_as_expired",
				"contested_never_presented_as_overridden",
				"refused_never_presented_as_no_authority",
				"interim_rule_never_presented_as_classic",
			],
		})
	return legs


func add_citizen(id: String, labours: Array = []) -> Dictionary:
	if id == "" or citizens.has(id):
		return {"standing": "refused_citizen"}
	citizens[id] = {
		"labours": labours.duplicate(),
		"task": "", "task_holder": "", "task_labour": "",
		"urgent_need": "", "squad": "",
		"burrow_binding": "", "binding_expires": -1,
		"contested": false, "hauled_item": "",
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


## Active authority covering scope and subject.
## Player and simulation need are inherent holders
## with rowed scopes; everyone else needs a grant.
func has_authority(holder: String, scope: String,
		subject: String = "") -> Dictionary:
	if holder == "player":
		if scope == "need_satisfaction":
			return {"authorised": false,
				"variant": "no_authority",
				"reason": "needs_are_simulation_authority"}
		return {"authorised": true, "variant": "granted",
			"source": "player", "authority": "player"}
	if holder == "simulation_need":
		if scope != "need_satisfaction":
			return {"authorised": false,
				"variant": "no_authority",
				"reason": "simulation_commands_needs_only"}
		return {"authorised": true, "variant": "granted",
			"source": "simulation",
			"authority": "simulation_need"}
	for aid in authorities:
		var a: Dictionary = authorities[aid]
		if str(a["holder"]) != holder:
			continue
		if str(a["state"]) not in ["granted", "delegated"]:
			continue
		if str(a["scope"]) != scope \
				and str(a["scope"]) != "citizen_command":
			continue
		if str(a["subject"]) != "" \
				and subject != "" \
				and str(a["subject"]) != subject:
			continue
		return {"authorised": true,
			"variant": str(a["state"]),
			"source": str(a["source"]),
			"authority": aid}
	return {"authorised": false, "variant": "no_authority",
		"reason": "no_active_covering_grant"}


## Grant (by player) or delegate (by an active holder
## covering the same scope). Granted and delegated
## stay distinct; duration -1 never expires.
func grant(authority_id: String, grantor: String,
		holder: String, holder_kind: String,
		source: String, scope: String,
		subject: String = "",
		duration: int = -1) -> Dictionary:
	if authority_id == "" or authorities.has(authority_id) \
			or holder == "" or holder == "unknown" \
			or not HOLDER_KINDS.has(holder_kind) \
			or not SOURCES.has(source) \
			or not SCOPES.has(scope):
		return {"standing": "refused_grant",
			"variant": "no_authority",
			"unknown_holder_authorised": false}
	var delegated := grantor != "player"
	if delegated:
		var cover := has_authority(grantor, scope, subject)
		if not bool(cover["authorised"]):
			_surface(subject, "delegation_refused_no_authority",
				{"grantor": grantor, "holder": holder})
			return {"standing": "refused_delegation",
				"variant": "no_authority",
				"grantor": grantor}
	authorities[authority_id] = {
		"holder": holder, "holder_kind": holder_kind,
		"source": "delegation" if delegated else source,
		"scope": scope, "subject": subject,
		"grantor": grantor,
		"state": "delegated" if delegated else "granted",
		"expires_tick": -1 if duration < 0
			else tick + duration,
	}
	_record("delegated" if delegated else "granted",
		{"authority": authority_id, "holder": holder,
			"grantor": grantor, "scope": scope})
	return {"standing": "delegated" if delegated else "granted",
		"variant": "delegated" if delegated else "granted",
		"authority": authority_id, "holder": holder}


func _stop_authority(authority_id: String,
		new_state: String, actor: String) -> Dictionary:
	var a: Dictionary = authorities[authority_id]
	a["state"] = new_state
	var cancelled: Array = []
	for cid in citizens:
		var c: Dictionary = citizens[cid]
		if str(c["task_holder"]) == str(a["holder"]) \
				and str(c["task"]) != "":
			cancelled.append(cid)
			_surface(cid, "task_cancelled_authority_" + new_state,
				{"task": str(c["task"]),
					"holder": str(a["holder"])})
			c["task"] = ""
			c["task_holder"] = ""
			c["task_labour"] = ""
	_record(new_state, {"authority": authority_id,
		"actor": actor, "holder": str(a["holder"]),
		"tasks_cancelled": cancelled.duplicate()})
	return {"standing": new_state, "variant": new_state,
		"authority": authority_id,
		"holder": str(a["holder"]),
		"tasks_cancelled": cancelled,
		"labour_retained": true}


## Revocation by the grantor or the player only;
## anyone else is a no-authority actor. Revoked is
## distinct from expired.
func revoke(authority_id: String, actor: String) -> Dictionary:
	if not authorities.has(authority_id):
		return {"standing": "refused_revoke"}
	var a: Dictionary = authorities[authority_id]
	if str(a["state"]) not in ["granted", "delegated"]:
		return {"standing": "refused_revoke_inactive",
			"variant": str(a["state"])}
	if actor != "player" and actor != str(a["grantor"]):
		_surface(str(a["subject"]),
			"revocation_refused_no_authority",
			{"actor": actor})
		return {"standing": "refused_no_authority",
			"variant": "no_authority", "actor": actor}
	return _stop_authority(authority_id, "revoked", actor)


## Advance time: authorities past duration expire
## (distinct from revoked) and burrow bindings lapse.
func advance_tick(steps: int = 1) -> Dictionary:
	tick += steps
	var expired: Array = []
	for aid in authorities:
		var a: Dictionary = authorities[aid]
		if str(a["state"]) in ["granted", "delegated"] \
				and int(a["expires_tick"]) >= 0 \
				and tick >= int(a["expires_tick"]):
			expired.append(aid)
	for aid in expired:
		_stop_authority(aid, "expired", "simulation")
	var released: Array = []
	for cid in citizens:
		var c: Dictionary = citizens[cid]
		if str(c["burrow_binding"]) != "" \
				and int(c["binding_expires"]) >= 0 \
				and tick >= int(c["binding_expires"]):
			released.append(cid)
			c["burrow_binding"] = ""
			c["binding_expires"] = -1
	return {"standing": "tick_advanced", "tick": tick,
		"expired": expired, "bindings_released": released}


## Labour assignment authority: player, or an office
## holder granted labour_assignment. Revoking a
## labour mid-task cancels the task named.
func set_labour(actor: String, citizen_id: String,
		labour: String, enabled: bool) -> Dictionary:
	if not citizens.has(citizen_id) or labour == "":
		return {"standing": "refused_labour"}
	var cover := has_authority(actor, "labour_assignment",
		citizen_id)
	if not bool(cover["authorised"]):
		_surface(citizen_id,
			"labour_change_refused_no_authority",
			{"actor": actor, "labour": labour})
		return {"standing": "refused_no_authority",
			"variant": "no_authority", "actor": actor}
	var c: Dictionary = citizens[citizen_id]
	var labours: Array = c["labours"]
	if enabled:
		# Tool labours are exclusive in classic:
		# mining disables wood cutting and hunting.
		if labour == "mining":
			labours.erase("wood_cutting")
			labours.erase("hunting")
		elif labour in ["wood_cutting", "hunting"]:
			labours.erase("mining")
		if not labours.has(labour):
			labours.append(labour)
		_record("labour_granted", {"citizen": citizen_id,
			"labour": labour, "actor": actor})
		return {"standing": "labour_enabled",
			"citizen": citizen_id, "labour": labour,
			"labours": labours.duplicate()}
	labours.erase(labour)
	var cancelled := false
	if str(c["task_labour"]) == labour \
			and str(c["task"]) != "":
		cancelled = true
		_surface(citizen_id, "task_cancelled_labour_revoked",
			{"task": str(c["task"]), "labour": labour})
		c["task"] = ""
		c["task_holder"] = ""
		c["task_labour"] = ""
	_record("labour_revoked", {"citizen": citizen_id,
		"labour": labour, "actor": actor})
	return {"standing": "labour_disabled",
		"citizen": citizen_id, "labour": labour,
		"task_cancelled": cancelled}


## Command a citizen. Order of rulings, each named:
## no-authority actor refused; unassigned labour
## completely refused (genuine); urgent simulation
## need overrides a player job with abandonment
## surfaced; a second commander contests control
## instead of silently replacing the first order.
func command(actor: String, citizen_id: String,
		order: String, labour: String = "") -> Dictionary:
	if not citizens.has(citizen_id) or order == "":
		return {"standing": "refused_command"}
	var c: Dictionary = citizens[citizen_id]
	var is_need := NEEDS.has(order)
	var scope := "need_satisfaction" if is_need \
		else "citizen_command"
	var cover := has_authority(actor, scope, citizen_id)
	if not bool(cover["authorised"]):
		_surface(citizen_id, "command_refused_no_authority",
			{"actor": actor, "order": order})
		return {"standing": "refused_no_authority",
			"variant": "no_authority", "actor": actor,
			"obeyed": false}
	if labour != "" \
			and not (c["labours"] as Array).has(labour):
		_surface(citizen_id, "refused_unassigned_labour",
			{"actor": actor, "labour": labour})
		return {"standing": "refused_unassigned_labour",
			"variant": "refused", "labour": labour,
			"obeyed": false}
	if not is_need and str(c["urgent_need"]) != "":
		var abandoned := str(c["task"])
		_surface(citizen_id, "overridden_by_urgent_need",
			{"need": str(c["urgent_need"]),
				"abandoned_task": abandoned,
				"actor": actor})
		c["task"] = str(c["urgent_need"])
		c["task_holder"] = "simulation_need"
		c["task_labour"] = ""
		return {"standing": "overridden_by_urgent_need",
			"variant": "overridden",
			"need": str(c["urgent_need"]),
			"abandoned_task": abandoned,
			"silently_overridden": false, "obeyed": false}
	if str(c["task"]) != "" \
			and str(c["task_holder"]) != actor \
			and str(c["task_holder"]) != "":
		c["contested"] = true
		_surface(citizen_id, "contested_control",
			{"holders": [str(c["task_holder"]), actor],
				"orders": [str(c["task"]), order]})
		_record("contested", {"citizen": citizen_id,
			"holders": [str(c["task_holder"]), actor]})
		return {"standing": "contested_control",
			"variant": "contested",
			"holders": [str(c["task_holder"]), actor],
			"current_order": str(c["task"]),
			"challenging_order": order, "obeyed": false}
	c["task"] = order
	c["task_holder"] = actor
	c["task_labour"] = labour
	return {"standing": "obeyed", "variant":
		str(cover["variant"]), "citizen": citizen_id,
		"order": order, "holder": actor, "obeyed": true}


## Player resolves contested control by naming the
## winning holder; the losing order cancels named.
func resolve_contest(actor: String, citizen_id: String,
		winner: String, winning_order: String) -> Dictionary:
	if not citizens.has(citizen_id):
		return {"standing": "refused_contest"}
	if actor != "player":
		return {"standing": "refused_no_authority",
			"variant": "no_authority"}
	var c: Dictionary = citizens[citizen_id]
	if not bool(c["contested"]):
		return {"standing": "refused_not_contested"}
	var loser := str(c["task_holder"])
	c["contested"] = false
	c["task"] = winning_order
	c["task_holder"] = winner
	_surface(citizen_id, "contest_resolved",
		{"winner": winner, "loser": loser})
	_record("contest_resolved", {"citizen": citizen_id,
		"winner": winner, "loser": loser,
		"observers": ["citizens", "commanders"]})
	return {"standing": "contest_resolved",
		"winner": winner, "loser": loser,
		"order": winning_order}


func set_urgent_need(citizen_id: String,
		need: String) -> Dictionary:
	if not citizens.has(citizen_id) \
			or (need != "" and not NEEDS.has(need)):
		return {"standing": "refused_need"}
	citizens[citizen_id]["urgent_need"] = need
	return {"standing": "need_set", "citizen": citizen_id,
		"need": need}


## Burrow/alert binding authority: player binds and
## clears; an alert binding cancels the current job
## named and expires only as rowed.
func bind_burrow(actor: String, citizen_id: String,
		burrow: String, duration: int = -1) -> Dictionary:
	if not citizens.has(citizen_id):
		return {"standing": "refused_binding"}
	var cover := has_authority(actor,
		"burrow_alert_binding", citizen_id)
	if not bool(cover["authorised"]):
		_surface(citizen_id,
			"binding_refused_no_authority",
			{"actor": actor, "burrow": burrow})
		return {"standing": "refused_no_authority",
			"variant": "no_authority"}
	var c: Dictionary = citizens[citizen_id]
	var cancelled := ""
	if burrow != "" and str(c["task"]) != "":
		cancelled = str(c["task"])
		_surface(citizen_id, "task_cancelled_alert_binding",
			{"task": cancelled, "burrow": burrow})
		c["task"] = ""
		c["task_holder"] = ""
		c["task_labour"] = ""
	c["burrow_binding"] = burrow
	c["binding_expires"] = -1 if duration < 0 \
		or burrow == "" else tick + duration
	_record("burrow_binding", {"citizen": citizen_id,
		"burrow": burrow, "actor": actor})
	return {"standing": "bound" if burrow != ""
			else "binding_cleared",
		"citizen": citizen_id, "burrow": burrow,
		"task_cancelled": cancelled}


## Squad assignment is a transfer: adding a dwarf to
## one squad removes them from another (genuine).
func assign_squad(actor: String, citizen_id: String,
		squad: String) -> Dictionary:
	if not citizens.has(citizen_id) or squad == "":
		return {"standing": "refused_squad"}
	var cover := has_authority(actor, "squad_orders",
		citizen_id)
	if not bool(cover["authorised"]):
		return {"standing": "refused_no_authority",
			"variant": "no_authority"}
	var c: Dictionary = citizens[citizen_id]
	var previous := str(c["squad"])
	c["squad"] = squad
	_record("squad_transfer", {"citizen": citizen_id,
		"from": previous, "to": squad, "actor": actor})
	return {"standing": "squad_assigned",
		"citizen": citizen_id, "squad": squad,
		"removed_from": previous}


## Manager office authority (genuine): at 20 or more
## dwarves validation needs the manager in their
## office; an incapacitated manager performs no
## duties at any population.
func validate_work_order(manager: String,
		population: int, in_office: bool,
		incapacitated: bool) -> Dictionary:
	if incapacitated:
		_surface(manager, "manager_incapacitated_no_duties")
		return {"standing": "not_validated_incapacitated",
			"validated": false}
	if population >= 20 and not in_office:
		return {"standing": "not_validated_no_office",
			"validated": false,
			"office_required_at": 20}
	return {"standing": "validated", "validated": true,
		"manager": manager}


## Forbidden/allowed toggle as a player authority
## act: a forbidden item is never handled, and a
## hauled item that becomes forbidden is dropped.
func set_forbidden(actor: String, item: String,
		forbidden: bool) -> Dictionary:
	if item == "":
		return {"standing": "refused_item"}
	var cover := has_authority(actor, "forbidden_toggle")
	if not bool(cover["authorised"]):
		return {"standing": "refused_no_authority",
			"variant": "no_authority"}
	items[item] = {"forbidden": forbidden}
	var dropped: Array = []
	if forbidden:
		for cid in citizens:
			if str(citizens[cid]["hauled_item"]) == item:
				citizens[cid]["hauled_item"] = ""
				dropped.append(cid)
				_surface(cid, "dropped_forbidden_item",
					{"item": item})
	_record("forbidden_toggle", {"item": item,
		"forbidden": forbidden, "actor": actor})
	return {"standing": "forbidden" if forbidden
			else "reclaimed",
		"item": item, "dropped_by": dropped}


func use_item(citizen_id: String, item: String) -> Dictionary:
	if not citizens.has(citizen_id) or not items.has(item):
		return {"standing": "refused_item"}
	if bool(items[item]["forbidden"]):
		_surface(citizen_id, "refused_forbidden_item",
			{"item": item})
		return {"standing": "refused_forbidden_item",
			"variant": "refused", "handled": false}
	citizens[citizen_id]["hauled_item"] = item
	return {"standing": "handled", "handled": true,
		"item": item}


## Transfer one authority on death, appointment or
## absence: scope and duration preserved, recipient
## and observers named. No recipient lapses the
## authority to no_authority; labour assignments are
## retained explicitly, tasks under the old holder
## cancel named.
func transfer(authority_id: String, trigger: String,
		recipient: String) -> Dictionary:
	if not authorities.has(authority_id) \
			or not TRANSFER_TRIGGERS.has(trigger):
		return {"standing": "refused_transfer"}
	var a: Dictionary = authorities[authority_id]
	if str(a["state"]) not in ["granted", "delegated"]:
		return {"standing": "refused_transfer_inactive",
			"variant": str(a["state"])}
	var previous := str(a["holder"])
	if recipient == "" or recipient == "unknown":
		var stopped := _stop_authority(authority_id,
			"revoked", "transfer_" + trigger)
		a["state"] = "no_authority"
		_record("transfer_lapsed", {
			"authority": authority_id, "trigger": trigger,
			"from": previous,
			"observers": ["citizens", "commanders"]})
		return {"standing": "lapsed_no_authority",
			"variant": "no_authority",
			"authority": authority_id, "from": previous,
			"trigger": trigger,
			"tasks_cancelled": stopped["tasks_cancelled"],
			"labour_retained": true}
	a["holder"] = recipient
	for cid in citizens:
		var c: Dictionary = citizens[cid]
		if str(c["task_holder"]) == previous:
			c["task_holder"] = recipient
	_record("transferred", {"authority": authority_id,
		"trigger": trigger, "from": previous,
		"to": recipient,
		"observers": ["citizens", "commanders"]})
	return {"standing": "transferred",
		"authority": authority_id, "from": previous,
		"to": recipient, "trigger": trigger,
		"scope": str(a["scope"]),
		"expires_tick": int(a["expires_tick"]),
		"labour_retained": true}


## Commander death: every authority they hold
## transfers to the successor or lapses named.
func commander_death(holder: String,
		successor: String = "") -> Dictionary:
	var moved: Array = []
	var lapsed: Array = []
	for aid in authorities.keys():
		var a: Dictionary = authorities[aid]
		if str(a["holder"]) == holder \
				and str(a["state"]) in ["granted",
					"delegated"]:
			var result := transfer(aid, "death", successor)
			if str(result["standing"]) == "transferred":
				moved.append(aid)
			else:
				lapsed.append(aid)
	return {"standing": "commander_death_handled",
		"holder": holder, "successor": successor,
		"transferred": moved, "lapsed": lapsed,
		"labour_retained": true}


func cross_boundary(citizen_id: String,
		boundary: String) -> Dictionary:
	if not citizens.has(citizen_id) \
			or not BOUNDARIES.has(boundary):
		return {"standing": "refused_boundary"}
	var c: Dictionary = citizens[citizen_id]
	return {"standing": "authority_preserved",
		"boundary": boundary, "citizen": citizen_id,
		"labours": (c["labours"] as Array).duplicate(),
		"squad": str(c["squad"]),
		"burrow_binding": str(c["burrow_binding"]),
		"ungranted_outcomes_invented": false}


func save_state() -> Dictionary:
	return {
		"citizens": citizens.duplicate(true),
		"authorities": authorities.duplicate(true),
		"items": items.duplicate(true),
		"events": events.duplicate(true),
		"surfaced": surfaced.duplicate(true),
		"tick": tick,
	}


func load_state(state: Dictionary) -> void:
	citizens = (state.get("citizens", {})
		as Dictionary).duplicate(true)
	authorities = (state.get("authorities", {})
		as Dictionary).duplicate(true)
	items = (state.get("items", {})
		as Dictionary).duplicate(true)
	events = (state.get("events", []) as Array).duplicate(true)
	surfaced = (state.get("surfaced", [])
		as Array).duplicate(true)
	tick = int(state.get("tick", 0))
