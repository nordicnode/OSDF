class_name PanelAbsenceForms
extends RefCounted

## Prompt 16.23 sole owner: panel absence
## forms -- empty lists, ownerless units,
## unassigned buildings/rooms and vacant
## positions, the absence layer only.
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
## (panel_invalidation_precedence.gd), Prompt
## 16.19 RelationshipEdgeIdentity
## (relationship_edge_identity.gd), Prompt
## 16.20 ViewScreenKnowledgeCeilings
## (view_screen_knowledge_ceilings.gd),
## Prompt 16.21 BuildingLifecycleTransitions
## (building_lifecycle_transitions.gd) and
## Prompt 16.22 UnitRecordAttribution
## (unit_record_attribution.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## absence-form owner existed.
## Cited never restated: host Prompt 16.22,
## neighbours 16.20, 16.21 and 56.5/56.6,
## the single absence record template
## 70.38 (a-N36: subject/surface class,
## absence form (absent, present-but-empty,
## zero quantity, null reference,
## unknown/not-yet-known, negated condition,
## default-substituted), empty
## list/container/site behaviour,
## no-target/owner/witness/diagnoser/worker
## forms, missing-entity reference form per
## consumer, behaviour (refuse, no-op, wait,
## cancel, default, placeholder), empty-state
## text and count form (zero versus blank,
## omitted versus explicit none), negation
## condition wording, persistence/auto-clear
## and save/load/retire/mode-transfer
## survival, VERIFY ID and interim label),
## subordinate registers 140.23 and 444.20
## by label only, and fixture contract 6.14.
## This insert mints no rival absence-form,
## default or empty-state vocabulary and
## prints only its own rows instantiating
## the 70.38 template; built before 70.38
## lands, its rows print labelled interim
## and the build reports PARTIAL naming
## 70.38. No faithful quirk -- unassigned
## defaulting to a named owner, empty and
## withheld rendering identically, a vacant
## placeholder holder or ownerless collapsing
## into unknown -- is silently preserved or
## fixed; each is ruled repaired interim
## below. PARTIAL naming the 1 open row
## VERIFY-43.22-16-23-absence (owner Prompt
## 16.23, type EVIDENCE, deadline before
## consumers rely on this insert): classic
## 0.47.05 absence form, empty/zero/null/
## default value, negation wording and
## empty-state text/behaviour for every row
## below are unpinned, no remembered classic
## absence behaviour is baked in, every
## interim row is interim,
## project-chosen and non-classic, and while
## the row is open this prompt and its
## consumers report
## PARTIAL naming it, never pass. Owner not
## yet wired into any live panel system.

const PROMPT_OWNER := "16.23"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-43.22-16-23-absence"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with absence forms
# interim. No row inherits another row's
# fields.
const SURFACES: Array[String] = [
	"inventory", "thoughts", "relationships",
	"owner_employer", "room_building_assignment",
	"position_holder"]
const FORMS: Array[String] = [
	"present_but_empty", "unassigned_ownerless",
	"vacant", "unknown_withheld"]
# Standing per surface and form interim.
# Impossible combinations print as
# impossible: a list has no owner to lack
# and no holder to vacate, an owner or
# employer reference is not an empty list
# and is not vacant, and a position holder
# is neither an empty list nor merely
# unassigned -- vacant is its own form.
const MATRIX := {
	"inventory": {
		"present_but_empty": "known_empty",
		"unassigned_ownerless": "impossible",
		"vacant": "impossible",
		"unknown_withheld": "unknown_withheld"},
	"thoughts": {
		"present_but_empty": "known_empty",
		"unassigned_ownerless": "impossible",
		"vacant": "impossible",
		"unknown_withheld": "unknown_withheld"},
	"relationships": {
		"present_but_empty": "known_empty",
		"unassigned_ownerless": "impossible",
		"vacant": "impossible",
		"unknown_withheld": "unknown_withheld"},
	"owner_employer": {
		"present_but_empty": "impossible",
		"unassigned_ownerless": "unassigned",
		"vacant": "impossible",
		"unknown_withheld": "unknown_withheld"},
	"room_building_assignment": {
		"present_but_empty": "known_empty",
		"unassigned_ownerless": "unassigned",
		"vacant": "vacant",
		"unknown_withheld": "unknown_withheld"},
	"position_holder": {
		"present_but_empty": "impossible",
		"unassigned_ownerless": "impossible",
		"vacant": "vacant",
		"unknown_withheld": "unknown_withheld"}}
const SURFACE_ROWS := {
	"inventory": {
		"subject": "the inventory list of the panel subject interim",
		"empty_text": "explicit none interim: the inventory line prints none recorded with count 0, never blank and never omitted",
		"negation": "none recorded interim for a checked empty inventory; not known is a different row and never this wording",
		"actions": "no assignment action interim on the inventory line; examining the subject remains available exactly as its own row states"},
	"thoughts": {
		"subject": "the thoughts list of the panel subject interim",
		"empty_text": "explicit none interim: the thoughts line prints none recorded with count 0, never blank and never omitted",
		"negation": "none recorded interim for checked empty thoughts; not known is a different row and never this wording",
		"actions": "no assignment action interim on the thoughts line; no thought is invented to fill the list"},
	"relationships": {
		"subject": "the relationships list of the panel subject interim",
		"empty_text": "explicit none interim: the relationships line prints none recorded with count 0, never blank and never omitted",
		"negation": "none recorded interim for checked empty relationships; not known is a different row and never this wording",
		"actions": "no assignment action interim on the relationships line; no placeholder relative, friend or grudge target is shown"},
	"owner_employer": {
		"subject": "the owner and employer references of the panel subject, separable absences interim",
		"empty_text": "explicit none interim per reference: not owned and no employer print in words, never blank, never omitted and never a named default",
		"negation": "not owned interim, and separately no employer interim; neither wording means not known",
		"actions": "assignment of an owner or employer remains available interim exactly where its own row allows it; absence alone refuses nothing and assigns nobody"},
	"room_building_assignment": {
		"subject": "the room or building contents and its assignee and occupant, separable absences interim",
		"empty_text": "explicit none interim: zero contents print count 0, not assigned prints in words and vacant prints in words, 3 distinct lines never collapsed",
		"negation": "none recorded interim for zero contents, not assigned interim for no assignee and vacant interim for no occupant; none of the 3 means not known",
		"actions": "assigning the room or building remains available interim for the unassigned and vacant rows exactly as rowed; zero contents alone neither assigns nor refuses assignment"},
	"position_holder": {
		"subject": "the holder reference of a noble position interim",
		"empty_text": "explicit none interim: the holder line prints vacant, not held, never blank, never omitted and never a placeholder holder",
		"negation": "not held interim, printed as vacant; not held never means not known",
		"actions": "appointing a holder remains available interim exactly where its own row allows it; vacancy alone appoints nobody and shows no acting holder by default"}}
const FORM_ROWS := {
	"present_but_empty": {
		"template_form": "present-but-empty with zero quantity interim in 70.38 terms: the list, container or site was checked and holds nothing",
		"container": "the empty list, container or site itself is present interim and asserts checked-and-empty; it is not absent, not a null reference and not unknown",
		"no_party": "no target, owner, witness, diagnoser or worker is implied interim by an empty list in words; emptiness names nobody",
		"missing_ref": "no missing-entity reference interim: every consumer prints the same explicit none and count 0 for the checked empty surface",
		"behaviour": "no-op interim: the empty state waits for a real entry and fills itself with nothing, no placeholder and no default entry",
		"count": "count 0 printed interim, explicit none, never blank and never omitted; zero never collapses with unset or default",
		"default_rule": "no default interim in words: no fortress, public or nearest named owner, assignee or entry is substituted, and no default source exists to name",
		"persistence": "known-empty persists interim until a real entry arrives, then auto-clears by that entry alone; it never acquires contents on reload"},
	"unassigned_ownerless": {
		"template_form": "null reference with negated condition interim in 70.38 terms: the subject exists and the owner, employer or assignee reference is rowed as none",
		"container": "no empty list or container is asserted interim: an unassigned subject may hold contents, and contents say nothing about assignment",
		"no_party": "no owner interim in words, and separately no employer or no assignee where that reference is the absent one; ownerless, employerless and roomless are separable and never merged",
		"missing_ref": "every consumer prints the same not owned, no employer or not assigned reference interim; no consumer substitutes a fortress, public or nearest named party",
		"behaviour": "wait interim: the subject stays unassigned until an assignment action rows a party in; absence triggers no default assignment",
		"count": "no count interim in words on the reference line: explicit none wording, never a blank line, never omitted and never count 0 borrowed from a list row",
		"default_rule": "no default owner or assignee interim in words: unassigned never defaults to a fortress, public or nearest named owner unless a future row prints that default and its named source, which no row here does",
		"persistence": "unassigned persists interim across save, load, retire and mode transfer without acquiring an owner, employer or assignee on reload; only a rowed assignment auto-clears it"},
	"vacant": {
		"template_form": "absent holder with negated condition interim in 70.38 terms: the room, building or position exists and its occupant or holder is rowed as none",
		"container": "the vacant room, building or position itself is present interim; vacancy asserts no occupant or holder, not zero contents and not unknown contents",
		"no_party": "no holder and no occupant interim in words, and no placeholder, acting or default holder is named; a vacant position shows no holder at all",
		"missing_ref": "every consumer prints the same vacant, not held reference interim; no consumer prints a placeholder holder, a former holder as current, or a nearest named party",
		"behaviour": "wait interim: the vacancy stays until an appointment or assignment action rows a holder or occupant in; vacancy fills itself with nobody",
		"count": "no count interim in words on the holder line: explicit vacant wording, never blank, never omitted and never count 0 borrowed from a contents row",
		"default_rule": "no default holder or occupant interim in words: no fortress, public, acting or nearest named holder is substituted, and no default source exists to name",
		"persistence": "vacant persists interim across save, load, retire and mode transfer without acquiring a holder or occupant on reload; only a rowed appointment or assignment auto-clears it"},
	"unknown_withheld": {
		"template_form": "unknown/not-yet-known interim in 70.38 terms: the field was not checked, not learned or is withheld, and asserts nothing about emptiness",
		"container": "no empty list, container or site is asserted interim: unknown contents may be empty or full and this row claims neither",
		"no_party": "no conclusion interim in words about target, owner, witness, diagnoser or worker: unknown names nobody and denies nobody",
		"missing_ref": "every consumer prints the same not known reference interim; no consumer prints explicit none, count 0 or a named party for an unknown field",
		"behaviour": "refuse interim: actions depending on the unknown field refuse or wait exactly as rowed, and no default is substituted to make them proceed",
		"count": "no count interim in words and no zero: the line prints not known, never count 0, never blank and never omitted, so unknown never renders as known-empty",
		"default_rule": "no default interim in words: an unknown field is never default-substituted, and a default with no named source is never presented as a present value",
		"persistence": "unknown persists interim until a rowed learning, examination or disclosure moment resolves it; load, retire and mode transfer never resolve it into empty, unassigned or vacant"}}
const HAZARDS := {
	"unassigned_defaulting_to_a_named_owner": "repaired",
	"empty_and_withheld_fields_rendering_identically": "repaired",
	"vacant_positions_showing_a_placeholder_holder": "repaired",
	"ownerless_collapsing_into_unknown": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"empty_inventory_thoughts_relationships_lists",
	"ownerless_employerless_roomless_units",
	"unassigned_and_vacant_buildings_and_rooms",
	"vacant_noble_positions_no_placeholder",
	"withheld_fields_beside_known_empty"]
const SAVE_LOAD := "save, load, retire and mode transfer preserve every absence form as of the saved moment interim: known-empty stays known-empty with count 0, unassigned stays unassigned, vacant stays vacant and unknown stays unknown, without acquiring owners, employers, assignees, contents or holders on reload and without resolving unknown into any known form"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 consumer"
const SHARED_DISPLAY := "no shared display is rowed interim between any 2 absence forms on any surface: blank, omitted and explicit none never collapse, and were a future row to equate 2 displays it would print that equation for that surface only, licensing no shared behaviour, persistence or text anywhere else"


static func absence_row(surface: String,
		form: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.38 absence tuple for 1 surface
	# crossed with 1 absence form. Host
	# Prompt 16.22 cited, restated none.
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var impossible: bool = standing == "impossible"
	var text := str(s["empty_text"])
	var negation := str(s["negation"])
	var actions := str(s["actions"])
	if form == "unknown_withheld" and not impossible:
		text = "explicit not known interim: the " + surface \
			+ " line prints not known, never explicit none, never count 0, never blank and never omitted"
		negation = "not known interim for the " + surface \
			+ " field; not known never means none recorded, not owned, not assigned or not held"
		actions = "actions depending on the unknown " + surface \
			+ " field refuse or wait interim exactly as rowed; no assignment proceeds on a substituted default"
	if impossible:
		text = "impossible combination, printed as impossible interim: " \
			+ _impossible_reason(surface, form) \
			+ "; no line is printed for an impossible row and no other row's text is borrowed"
		negation = "no negation wording interim in words: an impossible row negates nothing and its impossible marking persists"
		actions = "no action availability interim in words: an impossible row offers and refuses no action"
	return {"surface": surface, "form": form,
		"subject_surface_class": str(s["subject"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"absence_form": str(f["template_form"]),
		"empty_list_container_site": str(f["container"]),
		"no_target_owner_witness_diagnoser_worker": str(f["no_party"]),
		"missing_entity_reference_per_consumer": str(f["missing_ref"]),
		"behaviour": str(f["behaviour"]),
		"empty_state_text_and_count": text + "; " + str(f["count"]),
		"negation_wording": negation,
		"default_owner_assignee_rule": str(f["default_rule"]),
		"action_availability": actions,
		"persistence_auto_clear": str(f["persistence"]),
		"correction": CORRECTION,
		"shared_display_equation": SHARED_DISPLAY,
		"feedback_surface": "surface shows the " + surface \
			+ " field in the " + form + " form interim, with its rowed text and no default owner or assignee applied from any source; identical absence rows present identical surfaces and no surface presents interim as classic",
		"save_load_retire_mode_fate": SAVE_LOAD,
		"template_cited": "70.38",
		"host_cited": "16.22",
		"neighbours_cited": "16.20, 16.21 and 56.5/56.6 cited, not re-audited",
		"parallel_registers_cited": "140.23 and 444.20 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func _impossible_reason(surface: String,
		form: String) -> String:
	if surface in ["inventory", "thoughts", "relationships"]:
		return "a list has no owner to lack and no holder to vacate, so the " \
			+ form + " form cannot arise on the " + surface + " list"
	if surface == "owner_employer":
		return "an owner or employer reference is not an empty list and is not vacant, so the " \
			+ form + " form cannot arise on that reference"
	return "a position holder is neither an empty list nor merely unassigned, vacant is its own form, so the " \
		+ form + " form cannot arise on the holder reference"


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# empty-list, ownerless, unassigned and
	# vacant-position panels beside withheld
	# fields, with absent, present-but-empty,
	# zero, null, unknown, negated and
	# default-substituted forms as negative
	# controls, never a single undisturbed
	# happy path alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged panels with empty inventory, thoughts and relationships lists, ownerless, employerless and roomless units, unassigned and vacant buildings and rooms, vacant noble positions and withheld fields beside each",
			"negative_assertions": [
				"unassigned defaults to a fortress, public or nearest named owner or assignee",
				"an empty field and a withheld field render identically in text, count or actions",
				"a vacant position shows a placeholder, acting or former holder as current",
				"ownerless, employerless or roomless collapses into unknown, or into each other",
				"known-empty collapses with unknown, zero collapses with unset or default, or blank collapses with omitted or explicit none without a row",
				"a default with no named source is presented as a present value, or an empty state has no text or behaviour row",
				"an interim absence rule is presented as classic"],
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
	for surface in SURFACES:
		for form in FORMS:
			var standing := str(absence_row(
				surface, form)["standing"])
			counts[standing] = int(counts.get(standing, 0)) + 1
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"rows": SURFACES.size() * FORMS.size(),
		"known_empty_rows": int(counts.get("known_empty", 0)),
		"unassigned_rows": int(counts.get("unassigned", 0)),
		"vacant_rows": int(counts.get("vacant", 0)),
		"unknown_withheld_rows": int(counts.get("unknown_withheld", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 6 \
			or int(c["forms"]) != 4 \
			or int(c["rows"]) != 24 \
			or int(c["known_empty_rows"]) != 4 \
			or int(c["unassigned_rows"]) != 2 \
			or int(c["vacant_rows"]) != 2 \
			or int(c["unknown_withheld_rows"]) != 6 \
			or int(c["impossible_rows"]) != 10 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.38 tuple:
	# subject, absence form, empty container,
	# no-party forms, missing-entity reference,
	# behaviour, text and count, negation,
	# default rule, actions, persistence,
	# citations exact.
	for surface in SURFACES:
		for form in FORMS:
			var r := absence_row(surface, form)
			if str(r["subject_surface_class"]).is_empty() \
					or str(r["absence_form"]).is_empty() \
					or str(r["empty_list_container_site"]).is_empty() \
					or str(r["no_target_owner_witness_diagnoser_worker"]).is_empty() \
					or str(r["missing_entity_reference_per_consumer"]).is_empty() \
					or str(r["behaviour"]).is_empty() \
					or str(r["empty_state_text_and_count"]).is_empty() \
					or str(r["negation_wording"]).is_empty() \
					or not str(r["default_owner_assignee_rule"]).contains("no default") \
					or str(r["action_availability"]).is_empty() \
					or str(r["persistence_auto_clear"]).is_empty() \
					or not str(r["correction"]).contains("supersede") \
					or not str(r["shared_display_equation"]).contains("no shared display") \
					or str(r["feedback_surface"]).is_empty() \
					or str(r["save_load_retire_mode_fate"]).is_empty() \
					or str(r["template_cited"]) != "70.38" \
					or str(r["host_cited"]) != "16.22" \
					or r["verify"] != [VRF_ID] \
					or not bool(r["interim"]):
				errs.append("tuple " + surface + form)
	# Samples: known-empty asserts checked,
	# unknown asserts nothing and shares no
	# text with it, unassigned defaults to
	# nobody, vacant shows no placeholder, and
	# the impossible combinations print
	# impossible.
	var empty_inv := absence_row("inventory", "present_but_empty")
	var unknown_inv := absence_row("inventory", "unknown_withheld")
	if str(empty_inv["standing"]) != "known_empty" \
			or not str(empty_inv["empty_state_text_and_count"]).contains("count 0") \
			or not str(empty_inv["absence_form"]).contains("checked and holds nothing"):
		errs.append("known empty inventory")
	if str(unknown_inv["standing"]) != "unknown_withheld" \
			or not str(unknown_inv["empty_state_text_and_count"]).contains("not known") \
			or str(unknown_inv["empty_state_text_and_count"]) \
				== str(empty_inv["empty_state_text_and_count"]):
		errs.append("unknown inventory")
	var ownerless := absence_row("owner_employer", "unassigned_ownerless")
	if str(ownerless["standing"]) != "unassigned" \
			or not str(ownerless["default_owner_assignee_rule"]).contains("never defaults to a fortress") \
			or not str(ownerless["no_target_owner_witness_diagnoser_worker"]).contains("separable"):
		errs.append("ownerless")
	var vacant_pos := absence_row("position_holder", "vacant")
	if str(vacant_pos["standing"]) != "vacant" \
			or not str(vacant_pos["no_target_owner_witness_diagnoser_worker"]).contains("no placeholder") \
			or not str(vacant_pos["negation_wording"]).contains("not held"):
		errs.append("vacant position")
	var room := absence_row("room_building_assignment", "present_but_empty")
	if str(room["standing"]) != "known_empty" \
			or not str(room["empty_state_text_and_count"]).contains("3 distinct lines"):
		errs.append("zero contents room")
	if str(absence_row("inventory", "vacant")["standing"]) != "impossible" \
			or str(absence_row("owner_employer", "present_but_empty")["standing"]) != "impossible" \
			or str(absence_row("position_holder", "unassigned_ownerless")["standing"]) != "impossible":
		errs.append("impossible rows")
	if str(absence_row("nope", "vacant")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(absence_row("inventory", "nope")["standing"]) \
			!= "rejected_unknown_form":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
