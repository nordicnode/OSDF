class_name BuildingPropertyPartitions
extends RefCounted

## Prompt 16.14 sole owner: building property
## partitions -- title and rights per contents
## class. Distinct file/class from Prompt 16
## InspectionModes (inspection_modes.gd), Prompt
## 16.1 ViewModeActions (view_mode_actions.gd),
## Prompt 16.2 nearest-creature selection (also
## inspection_modes.gd), Prompt 16.3
## BuildingContents (building_contents.gd), Prompt
## 16.4 ViewCreatureSubviews
## (view_creature_subviews.gd), Prompt 16.5
## ViewUnitDisclosure (view_unit_disclosure.gd),
## Prompt 16.6 PanelSubjectInvalidation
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
## (panel_sub_reference_cleanup.gd) and Prompt
## 16.13 BuildingExitFates
## (building_exit_fates.gd), whose owners stay
## untouched and are re-validated preserved in
## the gate; no earlier building-property owner
## existed. Cited never restated: material
## partitions 16.10, building exit fates 16.13,
## ownership record template 20.22 (owner kind
## and identity, possessor, custodian, claimants,
## rights bundle, dispute state, transfer
## history), transfer commit order 14.36, fixture
## contract 6.14. This insert mints no per-system
## owner fields; it prints only its own asset and
## event rows instantiating the 20.22 template.
## PARTIAL naming the 1 open row
## VERIFY-33.7-building-contents-title (owner
## Prompt 16.14, type EVIDENCE, deadline before
## consumers rely on this insert): classic title,
## custody and rights behaviour for every row
## below is unpinned, remembered ownership,
## confiscation, inheritance, theft or trade
## rules are not baked in, every interim row is
## candidate, interim, project-chosen and non-classic,
## and while the row is open
## this prompt and its consumers report PARTIAL
## naming it, never pass. Absence in classic
## evidence prints as absence, not a guessed
## rule. Owner not yet wired into any live
## building, workshop, hauling or trade engine.

const PROMPT_OWNER := "16.14"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-33.7-building-contents-title"
const VRF_IDS: Array[String] = [VRF_ID]
# Contents classes: the 6 the spec names. The
# material partitions behind them are 16.10's,
# cited and never redefined here.
const CLASSES: Array[String] = [
	"fabric", "installed_furniture",
	"staged_inputs", "fuel",
	"products_not_yet_hauled",
	"visitor_goods_in_assigned_space"]
const EVENTS: Array[String] = [
	"installation", "staging", "consumption",
	"production", "deconstruction", "destruction"]
# Prior owner by kind; identity rides the 20.22
# record. None and contested print explicitly,
# never as a guessed owner.
const PRIOR_OWNERS: Array[String] = [
	"communal_fortress", "personal_citizen",
	"foreign_owner", "visitor_owner", "estate",
	"none_unowned", "contested"]
const ACTORS: Array[String] = [
	"owner", "fortress_player", "worker_or_hauler",
	"workshop_operator", "third_party_trader"]
const RIGHTS: Array[String] = [
	"remove", "consume", "haul", "forbid", "sell",
	"destroy"]
# Applicable events per class, interim. Every
# other class/event pair prints impossible, never
# silently omitted: 20 applicable cells and 16
# impossible cells of 36, each crossed with the
# 7 prior-owner classes for 252 printed rows.
const APPLICABLE := {
	"fabric": ["installation", "deconstruction",
		"destruction"],
	"installed_furniture": ["installation",
		"deconstruction", "destruction"],
	"staged_inputs": ["staging", "consumption",
		"deconstruction", "destruction"],
	"fuel": ["staging", "consumption",
		"deconstruction", "destruction"],
	"products_not_yet_hauled": ["production",
		"deconstruction", "destruction"],
	"visitor_goods_in_assigned_space": ["staging",
		"deconstruction", "destruction"]}
# Custody per event, interim: possessor and
# custodian are 20.22 fields distinct from owner;
# possession by a hauler, cage, container,
# workshop, building or list row is never read
# as ownership, and custody or claim alone never
# changes title.
const CUSTODY := {
	"installation": ["building", "fortress_building"],
	"staging": ["building_or_workshop",
		"fortress_building"],
	"consumption": ["workshop_operator",
		"fortress_workshop"],
	"production": ["workshop", "fortress_workshop"],
	"deconstruction": ["ground_after_16.13_exit",
		"none_returned_to_owner"],
	"destruction": ["ground_or_residue_after_16.13_exit",
		"none_returned_to_owner"]}
const HAZARDS := {
	"deconstruction_converts_personal_or_foreign_to_communal": "repaired",
	"workshop_consumption_converts_personal_or_foreign_to_communal": "repaired",
	"products_owned_by_whoever_hauls_first": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"marked_personal_furniture_use_and_deconstruct",
	"marked_foreign_staged_input_consumption_refused",
	"communal_fuel_consumption",
	"product_title_before_and_after_hauling",
	"visitor_goods_in_assigned_space_exit",
	"contested_contents_dispute_resolution"]


static func rights_bundle(klass: String,
		prior_owner: String, actor: String) -> Dictionary:
	# Rights per partition and actor class, interim:
	# each of remove, consume, haul, forbid, sell
	# and destroy granted or refused, never one
	# blanket usable flag. The owner holds the full
	# bundle except consuming a non-consumable and
	# destroying fabric in place; the fortress holds
	# it only over communal or unowned contents and
	# otherwise may only remove or haul to return or
	# secure, and forbid for safety; a worker or
	# hauler only removes and hauls job-scoped; a
	# workshop only consumes communal or unowned
	# staged inputs and fuel; a third-party trader
	# holds no right over the asset and buys only
	# through an owner or fortress offer. Contested
	# property freezes consume, sell and destroy for
	# everyone until the dispute resolves.
	var bundle := {}
	for right in RIGHTS:
		bundle[right] = false
	if klass not in CLASSES or prior_owner not in PRIOR_OWNERS \
			or actor not in ACTORS:
		return bundle
	var consumable := klass in ["staged_inputs", "fuel"]
	if prior_owner == "contested":
		bundle["haul"] = actor in ["fortress_player",
			"worker_or_hauler"]
		bundle["forbid"] = actor in ["fortress_player",
			"owner"]
		return bundle
	if actor == "owner":
		if prior_owner == "none_unowned":
			return bundle
		bundle["remove"] = true
		bundle["consume"] = consumable
		bundle["haul"] = true
		bundle["forbid"] = true
		bundle["sell"] = true
		bundle["destroy"] = klass != "fabric"
	elif actor == "fortress_player":
		bundle["remove"] = true
		bundle["haul"] = true
		bundle["forbid"] = true
		if prior_owner in ["communal_fortress",
				"none_unowned"]:
			bundle["consume"] = consumable
			bundle["sell"] = true
			bundle["destroy"] = klass != "fabric"
	elif actor == "worker_or_hauler":
		bundle["remove"] = true
		bundle["haul"] = true
	elif actor == "workshop_operator":
		bundle["consume"] = consumable \
			and prior_owner in ["communal_fortress",
				"none_unowned"]
	return bundle


static func title_event(klass: String, event: String,
		prior_owner: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 20.22 ownership tuple for 1 class, 1 event
	# and 1 prior-owner class. Title moves only on
	# a printed row: communal or unowned staged
	# inputs and fuel are extinguished by lawful
	# consumption, a product carries its inputs'
	# title at production completion and never the
	# hauler's, and destruction extinguishes title
	# only over the portion 16.13 prints destroyed,
	# the survivor or residue keeping its owner.
	# Installation, staging and deconstruction move
	# custody only: personal, foreign, visitor and
	# estate contents are returned to their owner,
	# never converted to communal stock. Consuming
	# non-communal contents without a prior printed
	# consent transfer citing 20.22 and 14.36 is
	# refused with no title change.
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
	var trigger := "no title transfer; custody changes only"
	var moment := "at the host transition cited from 16.10 or 16.13"
	if event not in APPLICABLE[klass]:
		outcome = "impossible_printed"
		trigger = "event cannot reach this class; row printed, never omitted"
		moment = "never"
	elif event == "consumption":
		if prior_owner in ["communal_fortress",
				"none_unowned"]:
			outcome = "consumed_title_extinguished"
			owner_after = "none_consumed"
			trigger = "lawful consumption of communal or unowned input or fuel"
			moment = "at the consumption commit, order citing 14.36"
		elif prior_owner == "contested":
			outcome = "refused_contested_no_title_change"
			trigger = "consumption refused while title is contested"
			moment = "never until the dispute resolves"
		else:
			outcome = "refused_noncommunal_without_consent_transfer"
			trigger = "consumption refused; a printed consent transfer citing 20.22 must precede any use"
			moment = "never on this row"
	elif event == "production":
		outcome = "product_title_carried_from_inputs"
		owner_after = prior_owner
		if prior_owner == "none_unowned":
			owner_after = "communal_fortress"
		trigger = "production completes; product title is the inputs' owner, never the hauler's"
		moment = "at the production completion commit, order citing 14.36"
	elif event == "destruction":
		outcome = "title_retained_to_survivor_or_residue"
		trigger = "destruction extinguishes title only over the portion 16.13 prints destroyed"
		moment = "at the terminal transition citing 16.13"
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
			"query-building, stocks and look-mode lines name owner apart from possessor, custodian and claimant; personal, foreign, visitor, estate and contested contents never present as unqualified fortress property, and the marker updates the same tick title moves",
		"template_cited": "20.22",
		"commit_order_cited": "14.36",
		"partitions_cited": "16.10",
		"exit_fates_cited": "16.13",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check: a
	# building holding marked personal, foreign,
	# communal, fuel and product items whose prior
	# owner differs from possessor, used,
	# deconstructed and destroyed in variants.
	# Descriptors only; negative assertions name
	# what must never happen.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked personal foreign communal fuel product visitor and contested items, prior owner differs from possessor",
			"negative_assertions": [
				"deconstruction converts personal or foreign contents to communal stock",
				"workshop consumption converts personal or foreign contents to communal stock",
				"product owned by whoever hauls first",
				"custody or claim alone changes title without a printed row",
				"contested foreign personal or estate property presented as unqualified fortress property",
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
	var applicable := 0
	var impossible := 0
	var unchanged := 0
	var consumed := 0
	var refused := 0
	var produced := 0
	var retained := 0
	for klass in CLASSES:
		for event in EVENTS:
			for prior in PRIOR_OWNERS:
				var outcome := str(title_event(
					klass, event, prior)["outcome"])
				if outcome == "impossible_printed":
					impossible += 1
				else:
					applicable += 1
					if outcome == "title_unchanged_custody_only":
						unchanged += 1
					elif outcome == "consumed_title_extinguished":
						consumed += 1
					elif outcome.begins_with("refused_"):
						refused += 1
					elif outcome == "product_title_carried_from_inputs":
						produced += 1
					else:
						retained += 1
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
	return {"classes": CLASSES.size(),
		"events": EVENTS.size(),
		"prior_owners": PRIOR_OWNERS.size(),
		"actors": ACTORS.size(),
		"rights": RIGHTS.size(),
		"cells": CLASSES.size() * EVENTS.size(),
		"rows": CLASSES.size() * EVENTS.size() \
			* PRIOR_OWNERS.size(),
		"applicable_rows": applicable,
		"impossible_rows": impossible,
		"unchanged_rows": unchanged,
		"consumed_rows": consumed,
		"refused_rows": refused,
		"produced_rows": produced,
		"retained_rows": retained,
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
			or int(c["rights"]) != 6 \
			or int(c["cells"]) != 36 \
			or int(c["rows"]) != 252 \
			or int(c["applicable_rows"]) != 140 \
			or int(c["impossible_rows"]) != 112 \
			or int(c["unchanged_rows"]) != 77 \
			or int(c["consumed_rows"]) != 4 \
			or int(c["refused_rows"]) != 10 \
			or int(c["produced_rows"]) != 7 \
			or int(c["retained_rows"]) != 42 \
			or int(c["rights_verdicts"]) != 1260 \
			or int(c["hazards"]) != 3 \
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
	# Samples: personal furniture keeps its owner
	# through installation and deconstruction,
	# foreign staged input consumption is refused,
	# communal fuel consumption extinguishes, a
	# product carries its inputs' owner and never
	# the hauler's, visitor goods stay the
	# visitor's, contested consumption is refused.
	var furniture := title_event("installed_furniture",
		"deconstruction", "personal_citizen")
	if str(furniture["owner_after"]) != "personal_citizen" \
			or str(furniture["outcome"]) \
				!= "title_unchanged_custody_only":
		errs.append("personal furniture deconstruction")
	var foreign := title_event("staged_inputs",
		"consumption", "foreign_owner")
	if str(foreign["outcome"]) \
			!= "refused_noncommunal_without_consent_transfer" \
			or str(foreign["owner_after"]) != "foreign_owner":
		errs.append("foreign consumption")
	var fuel := title_event("fuel", "consumption",
		"communal_fortress")
	if str(fuel["outcome"]) \
			!= "consumed_title_extinguished" \
			or str(fuel["owner_after"]) != "none_consumed":
		errs.append("communal fuel consumption")
	var product := title_event("products_not_yet_hauled",
		"production", "personal_citizen")
	if str(product["owner_after"]) != "personal_citizen" \
			or bool(rights_bundle(
				"products_not_yet_hauled",
				"personal_citizen",
				"worker_or_hauler")["sell"]):
		errs.append("product title")
	var visitor := title_event(
		"visitor_goods_in_assigned_space",
		"deconstruction", "visitor_owner")
	if str(visitor["owner_after"]) != "visitor_owner":
		errs.append("visitor goods")
	var contested := title_event("staged_inputs",
		"consumption", "contested")
	if str(contested["outcome"]) \
			!= "refused_contested_no_title_change" \
			or str(contested["dispute_state"]) != "contested":
		errs.append("contested consumption")
	if str(title_event("nope", "staging",
			"communal_fortress")["outcome"]) \
			!= "rejected_unknown_class" \
			or str(title_event("fuel", "nope",
				"communal_fortress")["outcome"]) \
			!= "rejected_unknown_event" \
			or str(title_event("fuel", "staging",
				"nope")["outcome"]) \
			!= "rejected_unknown_prior_owner":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
