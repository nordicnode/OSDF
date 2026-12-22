class_name ViewScreenKnowledgeCeilings
extends RefCounted

## Prompt 16.20 sole owner: view-screen
## knowledge ceilings -- thoughts, health,
## inventory and relationships by subject
## discovery state, the knowledge layer only.
## Distinct file/class from Prompt 16
## InspectionModes (inspection_modes.gd),
## Prompt 16.1 ViewModeActions
## (view_mode_actions.gd), Prompt 16.2
## nearest-creature selection
## (inspection_modes.gd), Prompt 16.3
## BuildingContents (building_contents.gd),
## Prompt 16.4 ViewCreatureSubviews
## (view_creature_subviews.gd), Prompt 16.5
## ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt
## 16.7 PanelFactProvenance
## (panel_fact_provenance.gd), Prompt 16.8
## ProfileIdentityContinuity
## (profile_identity_continuity.gd), Prompt
## 16.9 ThoughtPanelProvenance
## (thought_panel_provenance.gd), Prompt
## 16.10 BuildingMaterialPartitions
## (building_material_partitions.gd), Prompt
## 16.11 ObservableIntent
## (observable_intent.gd), Prompt 16.12
## PanelSubReferenceCleanup
## (panel_sub_reference_cleanup.gd), Prompt
## 16.13 BuildingExitFates
## (building_exit_fates.gd), Prompt 16.14
## BuildingPropertyPartitions
## (building_property_partitions.gd), Prompt
## 16.15 UnitPropertyPanel
## (unit_property_panel.gd), Prompt 16.16
## UnitPanelScaleTier
## (unit_panel_scale_tier.gd), Prompt 16.17
## BuildingContentsScale
## (building_contents_scale.gd), Prompt
## 16.18 PanelInvalidationPrecedence
## (panel_invalidation_precedence.gd) and
## Prompt 16.19 RelationshipEdgeIdentity
## (relationship_edge_identity.gd), whose
## owners stay untouched and are re-validated
## preserved in the gate; no earlier
## view-screen knowledge-ceiling owner
## existed. Cited never restated: host view
## unit, view items and query building
## shells Prompt 16, neighbours 17.9 and
## 19.48 (health fields cite the diagnosis
## partition of 19.48 rather than restating
## it), the single knowledge record
## template 70.34 (a-N36: subject fact and
## host, knower set player / individual
## dwarf-histfig / fortress / civilisation /
## external reader with per-knower state
## unknown, believed-true, believed-false,
## known or stale-as-of, learning channel
## and discovery or revelation moment,
## display and action ceiling per surface
## map, list, menu, report, export, log,
## help and search, leakage verdict per side
## channel closed, neither-confirm-nor-deny
## or faithful leak with inference bound,
## propagation and rumour rule, persistence,
## decay and forgetting, correction channel
## and stale or false-belief action
## permitted until corrected, save, load and
## mode-transfer fate, VERIFY ID and interim
## label), subordinate registers 140.20 and
## 444.17 by label only, and fixture
## contract 6.14. This insert mints no rival
## knowledge vocabulary and prints only its
## own rows instantiating the 70.34
## template; built before 70.34 lands, its
## rows print labelled interim and the build
## reports PARTIAL naming 70.34. Fields use
## 70.34 terms, never unnotated
## known/hidden/revealed language, and no
## row inherits another row's fields.
## PARTIAL naming the 1 open row
## VERIFY-40.26-16-20-knowledge (owner
## Prompt 16.20, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 ceiling, leakage, belief,
## propagation, decay and forgetting for
## every row below is unpinned, no
## remembered classic epistemics is baked
## in, every interim row is interim,
## project-chosen and non-classic, and while
## the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## view screen.

const PROMPT_OWNER := "16.20"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-40.26-16-20-knowledge"
const VRF_IDS: Array[String] = [VRF_ID]
# Field classes: the 6 the spec names plus
# identity, the field a disguise falsifies.
# No row inherits another's fields.
const FIELD_CLASSES: Array[String] = [
	"identity", "thoughts", "health",
	"inventory", "relationships",
	"memberships", "building_contents"]
const SUBJECT_STATES: Array[String] = [
	"undiscovered", "disguised",
	"unexamined", "known"]
# Ceiling per field x subject state, from the
# 70.34 ceiling vocabulary only.
const CEILINGS := {
	"identity": {"undiscovered": "none_ncnd",
		"disguised": "believed_identity_only",
		"unexamined": "coarse",
		"known": "exact"},
	"thoughts": {"undiscovered": "none_ncnd",
		"disguised": "none_ncnd",
		"unexamined": "coarse",
		"known": "exact"},
	"health": {"undiscovered": "none_ncnd",
		"disguised": "coarse",
		"unexamined": "coarse",
		"known": "exact"},
	"inventory": {"undiscovered": "none_ncnd",
		"disguised": "coarse",
		"unexamined": "coarse",
		"known": "exact"},
	"relationships": {"undiscovered": "none_ncnd",
		"disguised": "believed_identity_only",
		"unexamined": "coarse",
		"known": "exact"},
	"memberships": {"undiscovered": "none_ncnd",
		"disguised": "believed_identity_only",
		"unexamined": "coarse",
		"known": "exact"},
	"building_contents": {
		"undiscovered": "none_ncnd",
		"disguised": "impossible",
		"unexamined": "coarse",
		"known": "exact"}}
const FIELD_ROWS := {
	"identity": {
		"host": "view unit shell, Prompt 16 cited",
		"exactness": "believed name and kind under disguise, coarse kind and apparent name unexamined, exact name and kind known",
		"channel": "discovery, examination or revelation moment rowed per subject"},
	"thoughts": {
		"host": "view unit thoughts sub-view, Prompt 16 cited",
		"exactness": "no thought fields under disguise, coarse mood band only unexamined, exact thought list known",
		"channel": "examination or acquaintance moment rowed per subject; a believed identity entitles no interior fields"},
	"health": {
		"host": "view unit health sub-view, Prompt 16 cited, diagnosis partition 19.48 cited never restated",
		"exactness": "coarse visible condition under disguise and unexamined, exact diagnosed fields known",
		"channel": "examination, then diagnosis under Prompt 19.48, raises the ceiling in that order interim"},
	"inventory": {
		"host": "view items shell, Prompt 16 cited",
		"exactness": "coarse visibly carried items under disguise and unexamined, exact carried and worn list known",
		"channel": "examination moment rowed per subject"},
	"relationships": {
		"host": "view unit relationships sub-view, Prompt 16 cited",
		"exactness": "relationships of the believed identity under disguise, coarse apparent kin and companions unexamined, exact edge list known",
		"channel": "examination or revelation moment rowed per subject"},
	"memberships": {
		"host": "view unit memberships sub-view, Prompt 16 cited",
		"exactness": "memberships of the believed identity under disguise, coarse apparent affiliation unexamined, exact membership list known",
		"channel": "examination or revelation moment rowed per subject"},
	"building_contents": {
		"host": "query building shell, Prompt 16 cited",
		"exactness": "coarse aggregate contents unexamined, exact itemised contents known; disguised is impossible interim, buildings carry no believed identity",
		"channel": "examination of the building moment rowed per subject"}}
const STATE_ROWS := {
	"undiscovered": {
		"belief": "unknown for player, fortress and civilisation; an individual dwarf or histfig who knows prints believed-true or known for that knower only and raises no player ceiling interim; external reader unknown",
		"reachability": "screen unreachable, or the rowed neither-confirm-nor-deny refusal only; reaching, failing to reach, or being offered the screen confirms nothing, and refusal wording is identical for absent and undiscovered subjects",
		"leakage": "neither-confirm-nor-deny on reachability, list, menu, search, ordering and comparison side channels; closed on every other surface interim, no faithful leak",
		"correction": "discovery moment is the only correction channel; until it fires no stale or false-belief action on this subject is permitted through the view screen"},
	"disguised": {
		"belief": "believed-false identity for player, fortress and civilisation interim; a knower who has seen through the disguise prints known for that knower only; external reader believed-false",
		"reachability": "screen reachable only as the believed identity; reachability confirms the believed identity exists, never the true subject",
		"leakage": "closed interim, no faithful leak: difference, absence and ordering against other subjects' screens disclose nothing beyond the believed identity's ceiling",
		"correction": "revelation moment is the correction channel; the false belief persists, visibly unmarked interim, and belief-consistent action is permitted until revelation fires"},
	"unexamined": {
		"belief": "believed-true coarse identity for player and fortress, unknown exact fields; civilisation believed-true coarse; external reader unknown exact fields interim",
		"reachability": "screen reachable at coarse ceiling only; reachability confirms a subject of the coarse kind, nothing exact",
		"leakage": "closed interim, no faithful leak: zoom, re-entry, list shortcut and cross-screen comparison show no more than the direct screen",
		"correction": "examination, and for health diagnosis under Prompt 19.48, is the correction channel; coarse belief-consistent action is permitted until it fires"},
	"known": {
		"belief": "known for player and fortress as of the learning moment, stale-as-of thereafter when the subject changes; civilisation and external reader known only where a rowed channel has carried the fact, otherwise unknown interim",
		"reachability": "screen reachable at exact ceiling as of the learning moment; reachability confirms the known subject, nothing fresher than stale-as-of",
		"leakage": "closed interim, no faithful leak: no surface refreshes exact fields from live truth outside the rowed refresh moment",
		"correction": "re-examination or the rowed refresh moment is the correction channel; stale-as-of action is permitted, marked stale-as-of, until it fires"}}
const HAZARDS := {
	"field_exceeding_its_ceiling": "repaired",
	"screen_reachability_confirming_an_undiscovered_subject": "repaired",
	"stale_fields_refreshing_silently_from_live_truth": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"undiscovered_vs_absent_vs_discovered_reachability_and_refusal_wording",
	"disguised_subject_believed_identity_fields_only",
	"unexamined_subject_coarse_until_examination_and_diagnosis",
	"known_subject_stale_and_false_belief_until_correction",
	"comparison_reentry_zoom_and_list_shortcut_no_extra_disclosure"]
const REFUSAL := "neither-confirm-nor-deny refusal interim, identical wording for absent and undiscovered subjects: Nothing to view."
const SURFACES := "display and action ceiling per surface interim: map, list, menu, report, export, log and search show no more than this row's ceiling, help shows generic text only, and no re-entry path, zoom or list shortcut exceeds the direct screen"
const PROPAGATION := "propagation and rumour rule interim: no propagation beyond the rowed learning channel, no hops, no distortion and no carrier are rowed for view-screen facts; a fact another knower holds raises no other knower's ceiling"
const PERSISTENCE := "persistence, decay and forgetting interim: the learned ceiling and its stale-as-of moment persist across save, load and mode transfer unchanged, no decay and no forgetting are rowed, and load never refreshes a field from live truth"
const STALE_REFRESH := "stale-field refresh moment interim: a field true when learned goes stale-as-of when the subject changes and refreshes only at the rowed examination, diagnosis, revelation or discovery moment, never silently on screen open"
const COMPARISON := "comparison channel interim: comparing 2 subjects' screens discloses nothing beyond each subject's own ceiling; difference, absence and ordering across screens are rowed side channels with the leakage verdict printed in this row, not free inference"


static func knowledge_row(field_class: String,
		subject_state: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.34 knowledge tuple for 1 field class
	# crossed with 1 subject state, including
	# reaching the screen itself as a disclosure
	# event. Host Prompt 16 cited, restated none.
	if field_class not in FIELD_CLASSES:
		return {"ceiling": "rejected_unknown_field_class",
			"interim": true, "verify": [VRF_ID]}
	if subject_state not in SUBJECT_STATES:
		return {"ceiling": "rejected_unknown_subject_state",
			"interim": true, "verify": [VRF_ID]}
	var f: Dictionary = FIELD_ROWS[field_class]
	var s: Dictionary = STATE_ROWS[subject_state]
	var ceiling := str(CEILINGS[field_class][subject_state])
	var shown := "none: no field shown, " + REFUSAL
	if ceiling == "believed_identity_only":
		shown = "only the fields the believed identity entitles: " + str(f["exactness"])
	elif ceiling == "coarse":
		shown = "coarse forms only: " + str(f["exactness"])
	elif ceiling == "exact":
		shown = "exact as of the learning moment, stale-as-of after change: " + str(f["exactness"])
	elif ceiling == "impossible":
		shown = "impossible combination, printed as impossible: " + str(f["exactness"])
	return {"field_class": field_class,
		"subject_state": subject_state,
		"subject_fact_and_host": field_class + " fields on " + str(f["host"]),
		"ceiling": ceiling,
		"exactness_shown": shown,
		"knower_set_and_state": str(s["belief"]),
		"learning_channel_and_moment": str(f["channel"]),
		"surface_ceilings": SURFACES,
		"reachability_disclosure": str(s["reachability"]),
		"reachability_confirms_existence": "confirms nothing beyond the leakage verdict in this row interim",
		"leakage_verdict": str(s["leakage"]),
		"propagation_rumour": PROPAGATION,
		"persistence_decay_forgetting": PERSISTENCE,
		"correction_channel": str(s["correction"]),
		"stale_refresh_moment": STALE_REFRESH,
		"comparison_channel": COMPARISON,
		"refusal_wording": REFUSAL if ceiling == "none_ncnd" else "no refusal rowed at this ceiling; withheld exact fields print no placeholder that confirms their values interim",
		"save_load_mode_fate": "ceiling, belief state and stale-as-of moment preserved distinctly across save, load and mode transfer interim; no field is computed from live truth where this row assigns a ceiling or a stale or false belief, or vice versa",
		"template_cited": "70.34",
		"host_cited": "16",
		"neighbours_cited": "17.9 and 19.48 cited, not re-audited; health diagnosis partition 19.48 cited never restated",
		"parallel_registers_cited": "140.20 and 444.17 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# undiscovered, disguised, unexamined and
	# known subjects opened at each state and
	# after examination, absent versus
	# undiscovered versus discovered targets,
	# withheld text, stale and false belief and
	# correction as negative controls, never a
	# single undisturbed happy path alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked undiscovered, disguised, unexamined and known subjects plus an absent target, opened before and after examination, diagnosis and revelation, with stale and false-belief fields staged",
			"negative_assertions": [
				"a field exceeds the ceiling its row assigns for that subject state",
				"screen reachability, failure to open, or being offered the screen confirms an undiscovered subject",
				"refusal wording differs between absent and undiscovered subjects",
				"a disguised subject shows true-identity fields or interior thoughts",
				"stale fields refresh silently from live truth on screen open",
				"zoom, re-entry, list shortcut or cross-screen comparison discloses beyond the direct screen",
				"an interim ceiling is presented as classic"],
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
	for field_class in FIELD_CLASSES:
		for subject_state in SUBJECT_STATES:
			var ceiling := str(knowledge_row(
				field_class, subject_state)["ceiling"])
			counts[ceiling] = int(counts.get(ceiling, 0)) + 1
	return {"field_classes": FIELD_CLASSES.size(),
		"subject_states": SUBJECT_STATES.size(),
		"rows": FIELD_CLASSES.size() * SUBJECT_STATES.size(),
		"none_ncnd_rows": int(counts.get("none_ncnd", 0)),
		"believed_identity_only_rows": int(counts.get("believed_identity_only", 0)),
		"coarse_rows": int(counts.get("coarse", 0)),
		"exact_rows": int(counts.get("exact", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["field_classes"]) != 7 \
			or int(c["subject_states"]) != 4 \
			or int(c["rows"]) != 28 \
			or int(c["none_ncnd_rows"]) != 8 \
			or int(c["believed_identity_only_rows"]) != 3 \
			or int(c["coarse_rows"]) != 9 \
			or int(c["exact_rows"]) != 7 \
			or int(c["impossible_rows"]) != 1 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.34 tuple:
	# knower set and state, channel, surface
	# ceilings, leakage, propagation,
	# persistence, correction, stale refresh,
	# reachability and comparison, citations exact.
	for field_class in FIELD_CLASSES:
		for subject_state in SUBJECT_STATES:
			var r := knowledge_row(field_class, subject_state)
			if str(r["subject_fact_and_host"]).is_empty() \
					or str(r["exactness_shown"]).is_empty() \
					or str(r["knower_set_and_state"]).is_empty() \
					or str(r["learning_channel_and_moment"]).is_empty() \
					or str(r["surface_ceilings"]).is_empty() \
					or str(r["reachability_disclosure"]).is_empty() \
					or str(r["leakage_verdict"]).is_empty() \
					or str(r["propagation_rumour"]).is_empty() \
					or str(r["persistence_decay_forgetting"]).is_empty() \
					or str(r["correction_channel"]).is_empty() \
					or str(r["stale_refresh_moment"]).is_empty() \
					or str(r["comparison_channel"]).is_empty() \
					or str(r["save_load_mode_fate"]).is_empty() \
					or str(r["template_cited"]) != "70.34" \
					or str(r["host_cited"]) != "16" \
					or r["verify"] != [VRF_ID] \
					or not bool(r["interim"]):
				errs.append("tuple " + field_class + subject_state)
	# Samples: undiscovered thoughts refuse
	# NCND, disguised identity is believed only
	# with no thoughts, unexamined health is
	# coarse citing 19.48, known inventory is
	# exact stale-as-of, disguised building
	# contents impossible.
	var und := knowledge_row("thoughts", "undiscovered")
	if str(und["ceiling"]) != "none_ncnd" \
			or not str(und["refusal_wording"]).contains("Nothing to view.") \
			or not str(und["reachability_disclosure"]).contains("identical for absent and undiscovered"):
		errs.append("undiscovered thoughts")
	if str(knowledge_row("identity", "disguised")["ceiling"]) \
			!= "believed_identity_only" \
			or str(knowledge_row("thoughts", "disguised")["ceiling"]) \
			!= "none_ncnd":
		errs.append("disguised identity thoughts")
	var health := knowledge_row("health", "unexamined")
	if str(health["ceiling"]) != "coarse" \
			or not str(health["neighbours_cited"]).contains("19.48"):
		errs.append("unexamined health")
	var inv := knowledge_row("inventory", "known")
	if str(inv["ceiling"]) != "exact" \
			or not str(inv["exactness_shown"]).contains("stale-as-of"):
		errs.append("known inventory")
	if str(knowledge_row("building_contents", "disguised")["ceiling"]) \
			!= "impossible":
		errs.append("building disguised impossible")
	if str(knowledge_row("nope", "known")["ceiling"]) \
			!= "rejected_unknown_field_class" \
			or str(knowledge_row("health", "nope")["ceiling"]) \
			!= "rejected_unknown_subject_state":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
