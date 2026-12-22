class_name UnitPropertyPanel
extends RefCounted

## Prompt 16.15 sole owner: unit property panel --
## owned, worn, carried, assigned and
## held-for-another. Distinct file/class from
## Prompt 16 InspectionModes (inspection_modes.gd),
## Prompt 16.1 ViewModeActions
## (view_mode_actions.gd), Prompt 16.2
## nearest-creature selection (inspection_modes.gd),
## Prompt 16.3 BuildingContents
## (building_contents.gd), Prompt 16.4
## ViewCreatureSubviews (view_creature_subviews.gd),
## Prompt 16.5 ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt 16.7
## PanelFactProvenance (panel_fact_provenance.gd),
## Prompt 16.8 ProfileIdentityContinuity
## (profile_identity_continuity.gd), Prompt 16.9
## ThoughtPanelProvenance
## (thought_panel_provenance.gd), Prompt 16.10
## BuildingMaterialPartitions
## (building_material_partitions.gd), Prompt 16.11
## ObservableIntent (observable_intent.gd), Prompt
## 16.12 PanelSubReferenceCleanup
## (panel_sub_reference_cleanup.gd), Prompt 16.13
## BuildingExitFates (building_exit_fates.gd) and
## Prompt 16.14 BuildingPropertyPartitions
## (building_property_partitions.gd), whose owners
## stay untouched and are re-validated preserved in
## the gate; no earlier unit-property owner existed
## (Prompt 15.11 LookPropertySurface rules the
## look-mode surface, cited for stocks/look
## agreement and never restated). Cited never
## restated: host sub-views 16.4, profile identity
## 16.8, ownership record template 20.22 (owner
## kind and identity, possessor, custodian,
## claimants, rights bundle, dispute state,
## transfer history), transfer commit order 14.36,
## fixture contract 6.14. This insert mints no
## per-system owner fields; it prints only its own
## asset and event rows instantiating the 20.22
## template. No fortress unit-panel drop order is
## evidenced: the only drop bind is the
## adventure-mode A_INV_DROP action, and drop
## announcement tokens such as DROP_ITEM and
## COMBAT_LET_ITEM_DROP stay in the event census as
## involuntary events, never a fortress right.
## Forbidding is ordered via the evidenced
## stocks/items-in-building/designation/look/
## item-view surfaces, not the unit panel.
## PARTIAL naming the 1 open row
## VERIFY-33.8-unit-inventory-relations (owner
## Prompt 16.15, type EVIDENCE, deadline before
## consumers rely on this insert): classic title,
## custody and rights behaviour for every row
## below is unpinned, remembered ownership,
## confiscation, inheritance, theft or trade
## rules are not baked in, every interim row is
## candidate, interim, project-chosen and non-classic,
## and while the row is open this
## prompt and its consumers report PARTIAL naming
## it, never pass. Absence in classic evidence
## prints as absence, not a guessed rule. Owner
## not yet wired into any live unit panel,
## inventory, uniform, military or trade engine.

const PROMPT_OWNER := "16.15"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-33.8-unit-inventory-relations"
const VRF_IDS: Array[String] = [VRF_ID]
# Relations: the 6 the spec names. The panel
# frames behind them are 16.4's, cited and never
# redefined here.
const CLASSES: Array[String] = [
	"owned_items",
	"worn_fortress_issued_equipment",
	"job_carried_items",
	"assigned_animals_and_rooms",
	"custodied_items", "prisoner_held_items"]
const EVENTS: Array[String] = [
	"ordering_forbid", "equipping", "death",
	"capture", "dismissal", "uniform_change"]
# Prior owner by kind; identity rides the 20.22
# record. None and contested print explicitly,
# never as a guessed owner.
const PRIOR_OWNERS: Array[String] = [
	"personal_unit", "communal_fortress",
	"foreign_owner", "visitor_owner", "estate",
	"none_unowned", "contested"]
const ACTORS: Array[String] = [
	"owner", "fortress_player", "unit_possessor",
	"custodian", "third_party_trader"]
# Drop is not a fortress unit-panel right; the
# only drop bind evidenced is adventure-mode
# A_INV_DROP.
const RIGHTS: Array[String] = [
	"forbid", "equip", "sell", "retain", "strip"]
# Applicable events per relation, interim. Every
# other class/event pair prints impossible, never
# silently omitted: 26 applicable cells and 10
# impossible cells of 36, each crossed with the
# 7 prior-owner classes for 252 printed rows.
const APPLICABLE := {
	"owned_items": ["ordering_forbid", "equipping",
		"death", "capture", "dismissal"],
	"worn_fortress_issued_equipment": [
		"ordering_forbid", "equipping", "death",
		"capture", "dismissal", "uniform_change"],
	"job_carried_items": ["ordering_forbid",
		"death", "capture", "dismissal"],
	"assigned_animals_and_rooms": ["death",
		"capture", "dismissal"],
	"custodied_items": ["ordering_forbid", "death",
		"capture", "dismissal"],
	"prisoner_held_items": ["ordering_forbid",
		"death", "capture", "dismissal"]}
# Custody per event, interim: possessor and
# custodian are 20.22 fields distinct from owner;
# possession by a hauler, cage, container,
# workshop or list row is never read as
# ownership, and custody or claim alone never
# changes title.
const CUSTODY := {
	"ordering_forbid": ["unit_possessor",
		"unchanged_forbidden_marker_only"],
	"equipping": ["unit_possessor_wearing",
		"unit_possessor"],
	"death": ["ground_or_custodian_after_death",
		"fortress_or_estate_custodian"],
	"capture": ["captor_or_cage", "captor"],
	"dismissal": ["departing_unit_or_fortress",
		"owner_or_fortress_by_row"],
	"uniform_change": ["unit_possessor_wearing_new_issue",
		"fortress_uniform_system"]}
const HAZARDS := {
	"job_carried_assigned_or_custodied_treated_as_units_own": "repaired",
	"personal_property_stripping_applied_to_held_for_another_goods": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"marked_owned_personal_clothing_forbid_and_death",
	"marked_worn_issued_equipment_uniform_change",
	"marked_job_carried_communal_item_death",
	"assigned_animal_and_room_dismissal",
	"marked_custodied_foreign_item_capture",
	"marked_prisoner_held_weapon_strip_refused"]


static func rights_bundle(klass: String,
		prior_owner: String, actor: String) -> Dictionary:
	# Rights per relation and actor class, interim:
	# each of forbid, equip, sell, retain and strip
	# granted or refused, never one blanket usable
	# flag, and no fortress drop right exists. The
	# owner holds forbid, retain and (for equippable
	# relations) equip, may sell except assigned
	# animals and rooms, and may strip only their
	# own held-for-another goods back from a holder.
	# The fortress may forbid anything for safety
	# via the evidenced surfaces, but equips only
	# communal uniform issue and sells, retains or
	# strips only communal or unowned property, so
	# personal, foreign, visitor and estate goods
	# are never stripped by a personal-property
	# rule. The unit possessor equips owned or
	# issued gear and retains only its own; a
	# custodian only retains held-for-another goods
	# for their owner; a trader holds no right over
	# the asset. Contested property freezes equip,
	# sell and strip for everyone until resolved.
	var bundle := {}
	for right in RIGHTS:
		bundle[right] = false
	if klass not in CLASSES or prior_owner not in PRIOR_OWNERS \
			or actor not in ACTORS:
		return bundle
	var equippable := klass in ["owned_items",
		"worn_fortress_issued_equipment"]
	var held := klass in ["custodied_items",
		"prisoner_held_items"]
	if prior_owner == "contested":
		bundle["forbid"] = actor in ["owner",
			"fortress_player"]
		bundle["retain"] = actor in ["fortress_player",
			"custodian"]
		return bundle
	if actor == "owner":
		if prior_owner == "none_unowned":
			return bundle
		bundle["forbid"] = true
		bundle["equip"] = equippable
		bundle["sell"] = klass != "assigned_animals_and_rooms"
		bundle["retain"] = true
		bundle["strip"] = held
	elif actor == "fortress_player":
		bundle["forbid"] = true
		bundle["equip"] = klass \
			== "worn_fortress_issued_equipment" \
			and prior_owner in ["communal_fortress",
				"none_unowned"]
		if prior_owner in ["communal_fortress",
				"none_unowned"]:
			bundle["sell"] = klass \
				!= "assigned_animals_and_rooms"
			bundle["retain"] = true
			bundle["strip"] = klass \
				!= "assigned_animals_and_rooms"
	elif actor == "unit_possessor":
		bundle["equip"] = equippable and prior_owner \
			in ["personal_unit", "communal_fortress"]
		bundle["retain"] = equippable \
			and prior_owner == "personal_unit"
	elif actor == "custodian":
		bundle["retain"] = held
	return bundle


static func title_event(klass: String, event: String,
		prior_owner: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 20.22 ownership tuple for 1 relation, 1 event
	# and 1 prior-owner class. Title moves on only
	# 1 printed row family interim: a dead unit's
	# personal property passes to its estate at the
	# death commit. Forbidding, equipping, capture
	# and uniform change move custody or markers
	# only, so fortress-issued gear stays communal,
	# a job item stays communal, an assigned animal
	# or room is never the assignee's, and a
	# prisoner's held weapon stays its owner's.
	# Dismissal retains the departing unit's own
	# owned or worn goods with it and surrenders
	# every other relation's custody to the
	# fortress or owner, title unchanged either way.
	if klass not in CLASSES:
		return {"outcome": "rejected_unknown_class",
			"interim": true, "verify": [VRF_ID]}
	if event not in EVENTS:
		return {"outcome": "rejected_unknown_event",
			"interim": true, "verify": [VRF_ID]}
	if prior_owner not in PRIOR_OWNERS:
		return {"outcome": "rejected_unknown_prior_owner",
			"interim": true, "verify": [VRF_ID]}
	var outcome := "title_unchanged_custody_only"
	var owner_after := prior_owner
	var trigger := "no title transfer; custody or marker changes only"
	var moment := "at the host transition cited from 16.4"
	if event not in APPLICABLE[klass]:
		outcome = "impossible_printed"
		trigger = "event cannot reach this relation; row printed, never omitted"
		moment = "never"
	elif event == "death" and prior_owner == "personal_unit":
		outcome = "personal_title_to_estate"
		owner_after = "estate"
		trigger = "unit death; personal property passes to the estate, never to possessor, custodian or fortress stock"
		moment = "at the death commit, order citing 14.36"
	elif klass == "assigned_animals_and_rooms":
		outcome = "assignment_released_title_unchanged"
		trigger = "assignment ends or suspends; assignment was never possession or title"
		moment = "at the host transition cited from 16.4"
	elif event == "ordering_forbid":
		outcome = "forbidden_marker_title_unchanged"
		trigger = "forbid ordered via stocks, items-in-building, designation, look or item-view surfaces, not the unit panel"
		moment = "at the forbid order commit"
	elif event == "equipping":
		outcome = "equipped_custody_title_unchanged"
		trigger = "equipping changes who wears it, never who owns it"
		moment = "at the equip commit"
	elif event == "capture":
		outcome = "custody_to_captor_title_unchanged"
		trigger = "capture moves custody to captor or cage; held-for-another goods are not stripped into captor or fortress title"
		moment = "at the capture commit"
	elif event == "dismissal":
		if klass in ["owned_items",
				"worn_fortress_issued_equipment"] \
				and prior_owner in ["personal_unit",
					"foreign_owner", "visitor_owner"]:
			outcome = "retained_by_departing_unit_title_unchanged"
			trigger = "dismissal; the unit leaves with its own goods"
		else:
			outcome = "custody_surrendered_title_unchanged"
			trigger = "dismissal; issued, job-carried, custodied and prisoner-held custody is surrendered, title unchanged"
		moment = "at the dismissal commit"
	elif event == "uniform_change":
		outcome = "uniform_swap_title_unchanged"
		trigger = "uniform change returns old issue and wears new issue; both stay with their prior owner"
		moment = "at the uniform change commit"
	elif event == "death":
		outcome = "custody_released_title_unchanged"
		trigger = "death releases custody to ground or custodian; non-personal title is untouched"
		moment = "at the death commit"
	var custody: Array = CUSTODY[event]
	var rights_by_actor := {}
	for actor in ACTORS:
		rights_by_actor[actor] = rights_bundle(
			klass, prior_owner, actor)
	var claimants: Array = []
	if prior_owner == "contested":
		claimants = ["competing_claimants_named_on_20.22_record"]
	elif prior_owner != "none_unowned":
		claimants = [prior_owner]
	return {"outcome": outcome, "class": klass,
		"event": event, "owner_before": prior_owner,
		"owner_after": owner_after,
		"possessor": str(custody[0]),
		"custodian": str(custody[1]),
		"claimants": claimants,
		"rights_by_actor": rights_by_actor,
		"transfer_trigger": trigger,
		"transfer_moment": moment,
		"dispute_state": "contested" \
			if prior_owner == "contested" else "none",
		"dispute_resolution_trigger":
			"adjudication, claimant withdrawal or estate settlement on the 20.22 record; never container iteration order",
		"observable_surface":
			"unit panel line and marker per relation name owner apart from possessor, custodian and claimant, stocks and look-mode lines agree with the panel, contested, foreign, personal and estate property never present as unqualified fortress property, no fortress drop order is offered, and the marker updates the same tick title moves",
		"template_cited": "20.22",
		"commit_order_cited": "14.36",
		"host_cited": "16.4",
		"identity_cited": "16.8",
		"look_surface_cited": "15.11",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check: units
	# holding 1 marked item per relation whose prior
	# owner differs from possessor, panels opened,
	# forbid ordered, then kill, capture and dismiss
	# variants. Descriptors only; negative
	# assertions name what must never happen.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked owned worn-issued job-carried assigned custodied and prisoner-held items, prior owner differs from possessor",
			"negative_assertions": [
				"job-carried, assigned or custodied property treated as the unit's own",
				"personal-property stripping applied to held-for-another goods",
				"custody or claim alone changes title without a printed row",
				"fortress unit-panel drop order offered",
				"contested, foreign, personal or estate property presented as unqualified fortress property",
				"two owners observable after the commit phase"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var counts := {}
	for klass in CLASSES:
		for event in EVENTS:
			for prior in PRIOR_OWNERS:
				var outcome := str(title_event(
					klass, event, prior)["outcome"])
				counts[outcome] = int(
					counts.get(outcome, 0)) + 1
	var granted := 0
	var verdicts := 0
	for klass in CLASSES:
		for prior in PRIOR_OWNERS:
			for actor in ACTORS:
				var bundle := rights_bundle(
					klass, prior, actor)
				for right in RIGHTS:
					verdicts += 1
					if bool(bundle[right]):
						granted += 1
	var applicable := CLASSES.size() * EVENTS.size() \
		* PRIOR_OWNERS.size() \
		- int(counts.get("impossible_printed", 0))
	return {"classes": CLASSES.size(),
		"events": EVENTS.size(),
		"prior_owners": PRIOR_OWNERS.size(),
		"actors": ACTORS.size(),
		"rights": RIGHTS.size(),
		"cells": CLASSES.size() * EVENTS.size(),
		"rows": CLASSES.size() * EVENTS.size() \
			* PRIOR_OWNERS.size(),
		"applicable_rows": applicable,
		"impossible_rows": int(
			counts.get("impossible_printed", 0)),
		"estate_rows": int(
			counts.get("personal_title_to_estate", 0)),
		"assignment_rows": int(counts.get(
			"assignment_released_title_unchanged", 0)),
		"forbid_rows": int(counts.get(
			"forbidden_marker_title_unchanged", 0)),
		"equip_rows": int(counts.get(
			"equipped_custody_title_unchanged", 0)),
		"capture_rows": int(counts.get(
			"custody_to_captor_title_unchanged", 0)),
		"retained_rows": int(counts.get(
			"retained_by_departing_unit_title_unchanged", 0)),
		"surrendered_rows": int(counts.get(
			"custody_surrendered_title_unchanged", 0)),
		"uniform_rows": int(counts.get(
			"uniform_swap_title_unchanged", 0)),
		"death_released_rows": int(counts.get(
			"custody_released_title_unchanged", 0)),
		"rights_verdicts": verdicts,
		"rights_granted": granted,
		"rights_refused": verdicts - granted,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["classes"]) != 6 \
			or int(c["events"]) != 6 \
			or int(c["prior_owners"]) != 7 \
			or int(c["actors"]) != 5 \
			or int(c["rights"]) != 5 \
			or int(c["cells"]) != 36 \
			or int(c["rows"]) != 252 \
			or int(c["applicable_rows"]) != 182 \
			or int(c["impossible_rows"]) != 70 \
			or int(c["estate_rows"]) != 6 \
			or int(c["assignment_rows"]) != 20 \
			or int(c["forbid_rows"]) != 35 \
			or int(c["equip_rows"]) != 14 \
			or int(c["capture_rows"]) != 35 \
			or int(c["retained_rows"]) != 6 \
			or int(c["surrendered_rows"]) != 29 \
			or int(c["uniform_rows"]) != 7 \
			or int(c["death_released_rows"]) != 30 \
			or int(c["rights_verdicts"]) != 1050 \
			or int(c["rights_granted"]) != 217 \
			or int(c["rights_refused"]) != 833 \
			or int(c["hazards"]) != 2 \
			or int(c["fixture_legs"]) != 6:
		errs.append("census " + str(c))
	# Every row prints the full tuple; no successor
	# owner missing, no impossible row omitted.
	for klass in CLASSES:
		for event in EVENTS:
			for prior in PRIOR_OWNERS:
				var r := title_event(klass, event, prior)
				if str(r["owner_after"]).is_empty() \
						or str(r["possessor"]).is_empty() \
						or str(r["custodian"]).is_empty() \
						or str(r["transfer_trigger"]).is_empty() \
						or str(r["dispute_resolution_trigger"]).is_empty() \
						or str(r["observable_surface"]).is_empty() \
						or (r["rights_by_actor"] as Dictionary).size() != 5:
					errs.append("tuple " + klass + event + prior)
	# Samples: personal clothing passes to the
	# estate, issued gear stays communal through a
	# uniform change, a job item is never the
	# carrier's, assignment is not title, custodied
	# foreign goods survive capture, and a
	# prisoner's held weapon cannot be stripped.
	var clothing := title_event("owned_items",
		"death", "personal_unit")
	if str(clothing["owner_after"]) != "estate" \
			or str(clothing["outcome"]) \
				!= "personal_title_to_estate":
		errs.append("personal clothing death")
	var issued := title_event(
		"worn_fortress_issued_equipment",
		"uniform_change", "communal_fortress")
	if str(issued["owner_after"]) != "communal_fortress" \
			or bool(rights_bundle(
				"worn_fortress_issued_equipment",
				"communal_fortress",
				"unit_possessor")["retain"]):
		errs.append("issued uniform change")
	var job := title_event("job_carried_items",
		"death", "communal_fortress")
	if str(job["owner_after"]) != "communal_fortress" \
			or bool(rights_bundle("job_carried_items",
				"communal_fortress",
				"unit_possessor")["sell"]):
		errs.append("job carried")
	var assigned := title_event(
		"assigned_animals_and_rooms", "dismissal",
		"communal_fortress")
	if str(assigned["outcome"]) \
			!= "assignment_released_title_unchanged" \
			or bool(rights_bundle(
				"assigned_animals_and_rooms",
				"communal_fortress",
				"unit_possessor")["retain"]):
		errs.append("assigned dismissal")
	var custodied := title_event("custodied_items",
		"capture", "foreign_owner")
	if str(custodied["owner_after"]) != "foreign_owner" \
			or bool(rights_bundle("custodied_items",
				"foreign_owner",
				"fortress_player")["strip"]):
		errs.append("custodied capture")
	var prisoner := title_event("prisoner_held_items",
		"ordering_forbid", "foreign_owner")
	if str(prisoner["owner_after"]) != "foreign_owner" \
			or bool(rights_bundle("prisoner_held_items",
				"foreign_owner",
				"fortress_player")["strip"]) \
			or not bool(rights_bundle(
				"prisoner_held_items", "foreign_owner",
				"fortress_player")["forbid"]):
		errs.append("prisoner held")
	if str(title_event("nope", "death",
			"personal_unit")["outcome"]) \
			!= "rejected_unknown_class" \
			or str(title_event("owned_items", "nope",
				"personal_unit")["outcome"]) \
			!= "rejected_unknown_event" \
			or str(title_event("owned_items", "death",
				"nope")["outcome"]) \
			!= "rejected_unknown_prior_owner":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
