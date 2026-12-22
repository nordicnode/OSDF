class_name PanelAuthorityForms
extends RefCounted

## Prompt 16.32 sole owner: panel authority
## forms -- who may designate, assign, resize
## or revoke rooms, zones, stockpiles, burrows
## and locations, the authority layer only.
## Distinct file and class PanelAuthorityForms
## from Prompt 15.30 LookPanelAuthorityForms
## (look_panel_authority_forms.gd), Prompt 1.16
## core authority record
## (core_authority_record.gd), Prompt 2.24 tile
## authority forms (tile_authority_forms.gd),
## Prompt 9.6 designation authority
## (designation_authority.gd), Prompt 12.73
## CombatAuthority (combat_authority.gd),
## Prompt 13.35 report authority forms
## (report_authority_forms.gd), Prompt 14.58
## scheduler authority forms
## (scheduler_authority_forms.gd), Prompt 16
## InspectionModes (inspection_modes.gd),
## Prompt 16.1 ViewModeActions
## (view_mode_actions.gd), Prompt 16.2 nearest-
## creature selection (inspection_modes.gd),
## Prompt 16.3 BuildingContents
## (building_contents.gd), Prompt 16.4
## ViewCreatureSubviews
## (view_creature_subviews.gd), Prompt 16.5
## ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt 16.7
## PanelFactProvenance
## (panel_fact_provenance.gd), Prompt 16.8
## ProfileIdentityContinuity
## (profile_identity_continuity.gd), Prompt
## 16.9 ThoughtPanelProvenance
## (thought_panel_provenance.gd), Prompt 16.10
## BuildingMaterialPartitions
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
## (building_contents_scale.gd), Prompt 16.18
## PanelInvalidationPrecedence
## (panel_invalidation_precedence.gd), Prompt
## 16.19 RelationshipEdgeIdentity
## (relationship_edge_identity.gd), Prompt
## 16.20 ViewScreenKnowledgeCeilings
## (view_screen_knowledge_ceilings.gd), Prompt
## 16.21 BuildingLifecycleTransitions
## (building_lifecycle_transitions.gd), Prompt
## 16.22 UnitRecordAttribution
## (unit_record_attribution.gd), Prompt 16.23
## PanelAbsenceForms (panel_absence_forms.gd),
## Prompt 16.24 PanelSymmetryForms
## (panel_symmetry_forms.gd), Prompt 16.25
## PanelBoundaryForms
## (panel_boundary_forms.gd), Prompt 16.26
## PanelAggregationForms
## (panel_aggregation_forms.gd), Prompt 16.27
## PanelFailureForms (panel_failure_forms.gd),
## Prompt 16.28 PanelProvenanceForms
## (panel_provenance_forms.gd), Prompt 16.29
## PanelEquivalenceForms
## (panel_equivalence_forms.gd), Prompt 16.30
## PanelSelectionForms
## (panel_selection_forms.gd) and Prompt 16.31
## PanelTopologyForms
## (panel_topology_forms.gd), whose owners stay
## untouched and are re-validated preserved in
## the gate; no earlier panel designated-area
## authority-form owner existed.
##
## Cited never restated: host Prompt 16.31
## exactly as the spec states for 16.32, the
## single authority record template 70.47
## (a-N36: authority site and act owner, holder
## kinds and source -- player, office,
## ownership, delegation, simulation, with
## office, mandate, burrow, forbidding and
## ownership owners cited -- scope and
## duration, grant, delegation and revocation
## acts and actors, contested-control
## resolution citing round 35 for which rule
## wins, override and refusal handling and
## reporters, transfer on death, appointment
## and absence and observers citing round 47
## for mid-act revocation recovery, player-
## versus-simulation boundary, forbidden and
## allowed toggles as authority acts,
## persistence across save, load, retire,
## transform, transfer and mode transfer,
## unknown and unmapped holder representation,
## VERIFY status per row), subordinate
## registers 140.32 and 444.29 by label only,
## and fixture contract 6.14. This insert mints
## no rival authority vocabulary and prints
## only its own rows instantiating the 70.47
## template; built before 70.47 lands, its rows
## print labelled interim and the build reports
## PARTIAL naming 70.47. Holder, grant,
## contest, refusal, override, transfer,
## boundary and toggle rules below are interim
## and project-chosen where unpinned, printed
## with identities so the Check can stage
## granted, delegated, revoked, contested,
## overridden, refused, expired and no-
## authority cases concretely.
##
## No faithful quirk -- rooms, zones,
## stockpiles, burrows or locations seized or
## revoked by unrowed actors, overlapping
## designations resolved by drawing order, or
## burrow authority binding citizens with no
## grant row -- is silently preserved or fixed;
## each of the 3 hazards is ruled repaired
## interim below, and no 4th hazard is
## invented. PARTIAL naming the 1 open row
## VERIFY-52.22-16-32-authority (owner Prompt
## 16.32, type EVIDENCE, deadline before
## consumers rely on this insert): classic
## 0.47.05 authority holder, source, scope,
## grant, delegation, revocation, contested
## control, override, refusal and transfer on
## death, appointment and absence for every row
## below are unpinned, no remembered classic
## behaviour is baked in, every interim row is
## interim, project-chosen and non-classic, and
## while the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## panel system.

const PROMPT_OWNER := "16.32"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-52.22-16-32-authority"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with authority forms at
# 3 steps interim. Standing, on authority
# change and across a boundary are 3
# distinct rows, never merged, and no row
# inherits another row's fields.
const SURFACES: Array[String] = [
	"rooms", "zones", "stockpiles", "burrows", "location_designation"]
const FORMS: Array[String] = [
	"holder_source_scope",
	"grant_delegation_revocation",
	"contested_control",
	"override_refusal",
	"transfer_death_appointment_absence",
	"player_simulation_boundary",
	"forbidden_allowed_toggles"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
# Standing per surface and form interim.
# No combination is impossible: every
# designated area has a holder or none
# recorded in words, grant and revocation
# acts, a contested-control rule, override
# and refusal handling, a transfer outcome
# on death, appointment and absence, a
# player-versus-simulation boundary and
# forbidden and allowed toggles, so all
# 105 rows print a ruling and none borrows
# another surface's.
const MATRIX := {
	"rooms": {
		"holder_source_scope": "holder_rooms",
		"grant_delegation_revocation": "grant_rooms",
		"contested_control": "contested_rooms",
		"override_refusal": "override_rooms",
		"transfer_death_appointment_absence": "transfer_rooms",
		"player_simulation_boundary": "boundary_rooms",
		"forbidden_allowed_toggles": "toggles_rooms"},
	"zones": {
		"holder_source_scope": "holder_zones",
		"grant_delegation_revocation": "grant_zones",
		"contested_control": "contested_zones",
		"override_refusal": "override_zones",
		"transfer_death_appointment_absence": "transfer_zones",
		"player_simulation_boundary": "boundary_zones",
		"forbidden_allowed_toggles": "toggles_zones"},
	"stockpiles": {
		"holder_source_scope": "holder_stockpiles",
		"grant_delegation_revocation": "grant_stockpiles",
		"contested_control": "contested_stockpiles",
		"override_refusal": "override_stockpiles",
		"transfer_death_appointment_absence": "transfer_stockpiles",
		"player_simulation_boundary": "boundary_stockpiles",
		"forbidden_allowed_toggles": "toggles_stockpiles"},
	"burrows": {
		"holder_source_scope": "holder_burrows",
		"grant_delegation_revocation": "grant_burrows",
		"contested_control": "contested_burrows",
		"override_refusal": "override_burrows",
		"transfer_death_appointment_absence": "transfer_burrows",
		"player_simulation_boundary": "boundary_burrows",
		"forbidden_allowed_toggles": "toggles_burrows"},
	"location_designation": {
		"holder_source_scope": "holder_location",
		"grant_delegation_revocation": "grant_location",
		"contested_control": "contested_location",
		"override_refusal": "override_location",
		"transfer_death_appointment_absence": "transfer_location",
		"player_simulation_boundary": "boundary_location",
		"forbidden_allowed_toggles": "toggles_location"}}
const SURFACE_ROWS := {
	"rooms": {
		"identity": "authority identity interim: 1 room by room, assigned-owner and overlapping-designation identity, with the citizen bound by any overlapping burrow named where the overlap is contested",
		"holder": "authority holder, source and scope interim: the player is the holder who may designate, assign, resize or revoke a room, source player, scope the 1 room and duration until revoked or the assignment ends as rowed; an office holder holds only the room an office grant names, source office cited never restated, and an assigned owner holds use of the room, source ownership cited never restated, never the power to designate, resize or revoke it; no other holder is recorded in words where no grant rows one",
		"grant": "grant, delegation and revocation interim: assignment is a grant by the player naming owner, scope and duration, delegation of room use is a separate rowed act by the holder with a scope no wider than the grant and its own duration, and revocation by the player ends assignment or delegation at the rowed point; granted and delegated print distinctly, a revoked delegation stops acting as rowed citing round 47 for mid-act revocation recovery, and expiry by duration is expired, never revoked",
		"contested": "contested control interim: a room overlapping a zone, stockpile, burrow or location is contested control resolved by the rowed rule citing round 35, never last-drawn-wins; the room assignment governs who may use the room, the overlapping designation governs only its own act, and where both claim the same act the earlier-committed designation holds it and the later prints contested and deferred until the player resolves it, drawing order deciding nothing",
		"override": "override and refusal interim: the player may override an office, ownership or delegated room act and the override prints overridden with actor and reporter named; an assigned owner may refuse a room, refusal prints refused, the assignment does not take effect and the room returns unassigned, distinct from no-authority, where no holder ever had the act, and from overridden, where a holder's act was displaced by a higher holder",
		"transfer": "transfer on death, appointment and absence interim: on the assigned owner's death the assignment ends and the room prints unassigned, with no inheritance by family, office or occupant unless a new grant rows it; an office room transfers to the successor on appointment as the office grant rows; absence alone does not revoke, the room prints owner absent and retained until the player revokes or a rowed duration expires, and observers are the room panel, the owner record and every overlapping designation",
		"boundary": "player-versus-simulation boundary interim: designating, assigning, resizing and revoking a room are player acts recorded as authority acts; the simulation may report refusal, death and absence and may end an assignment only where a row grants that act, and it never designates, seizes or revokes a room on its own authority",
		"toggles": "forbidden and allowed toggles interim: forbidding or allowing a room door or its contents is an authority act naming holder, source and scope; a player toggle stands until the player changes it, a simulation toggle prints source simulation with its reason and never silently overrides a player allowed, and a contested toggle prints contested until resolved as rowed",
		"display": "authority display interim: the panel states the room holder, source, scope and duration, grant, delegation or revocation state, contested-control outcome, override or refusal state and transfer state"},
	"zones": {
		"identity": "authority identity interim: 1 zone by zone and overlapping-designation identity, with citizens bound by an overlapping burrow named where the overlap is contested",
		"holder": "authority holder, source and scope interim: the player is the holder who may designate, resize, retype or revoke a zone and set its settings, source player, scope the 1 zone and duration until revoked; no citizen, office or simulation holder is recorded in words for zone settings where no grant rows one, and using a zone grants no authority over it",
		"grant": "grant, delegation and revocation interim: zone designation is a grant by the player naming kind, settings, scope and duration, delegation of a zone setting is a separate rowed act with scope no wider than the grant, and revocation by the player ends the zone or the delegation at the rowed point; granted and delegated print distinctly, a revoked delegation stops acting as rowed citing round 47 for mid-act revocation recovery, and expiry is expired, never revoked",
		"contested": "contested control interim: a zone overlapping a room, stockpile, burrow or location is contested control resolved by the rowed rule citing round 35, never last-drawn-wins and never by drawing order; zone settings govern the zone activity, the overlapping designation governs only its own act, and where both claim the same tile act the earlier-committed designation holds it and the later prints contested and deferred until the player resolves it",
		"override": "override and refusal interim: the player may override a delegated or simulation zone act and the override prints overridden with actor and reporter named; a citizen who will not use a zone prints refused for that use, distinct from no-authority over the zone and from overridden, and refusal of use never revokes, resizes or retypes the zone",
		"transfer": "transfer on death, appointment and absence interim: a zone has no owner to die, so death, appointment and absence of any citizen transfer no zone authority, stated in words; a delegated zone setting held by an office transfers to the successor on appointment only as its grant rows, a delegation held by a dead or absent citizen ends or prints absent and retained exactly as its duration rows, and observers are the zone panel and every overlapping designation",
		"boundary": "player-versus-simulation boundary interim: designating, resizing, retyping and revoking a zone and changing its settings are player acts recorded as authority acts; the simulation acts inside a zone only within the settings granted and never designates, seizes, retypes or revokes a zone on its own authority",
		"toggles": "forbidden and allowed toggles interim: forbidding or allowing zone tiles or their contents is an authority act naming holder, source and scope; a player toggle stands until the player changes it, a simulation toggle prints source simulation with its reason and never silently overrides a player allowed, and a contested toggle prints contested until resolved as rowed",
		"display": "authority display interim: the panel states the zone holder, source, scope and duration, grant, delegation or revocation state, contested-control outcome, override or refusal state and transfer state"},
	"stockpiles": {
		"identity": "authority identity interim: 1 stockpile by stockpile and overlapping-designation identity, with haulers and citizens bound by an overlapping burrow named where the overlap is contested",
		"holder": "authority holder, source and scope interim: the player is the holder who may designate, resize or revoke a stockpile and set what it accepts, source player, scope the 1 stockpile and duration until revoked; hauling to or from a stockpile grants no authority over its settings, and no other holder is recorded in words where no grant rows one",
		"grant": "grant, delegation and revocation interim: stockpile designation is a grant by the player naming accepted kinds, scope and duration, delegation of a stockpile setting is a separate rowed act with scope no wider than the grant, and revocation by the player ends the stockpile or the delegation at the rowed point; granted and delegated print distinctly, a revoked delegation stops acting as rowed citing round 47 for mid-act revocation recovery, and expiry is expired, never revoked",
		"contested": "contested control interim: a stockpile overlapping a room, zone, burrow or location is contested control resolved by the rowed rule citing round 35, never last-drawn-wins and never by drawing order; stockpile settings govern what may be stored, the overlapping designation governs only its own act, and where both claim the same tile act the earlier-committed designation holds it and the later prints contested and deferred until the player resolves it, whose settings override whose printed on the row",
		"override": "override and refusal interim: the player may override a delegated or simulation stockpile act and the override prints overridden with actor and reporter named; a hauler who will not haul prints refused for that job, distinct from no-authority over the stockpile and from overridden, and refusal never changes what the stockpile accepts",
		"transfer": "transfer on death, appointment and absence interim: a stockpile has no owner to die, so death, appointment and absence of any hauler transfer no stockpile authority, stated in words; a delegated stockpile setting held by an office transfers to the successor on appointment only as its grant rows, a delegation held by a dead or absent citizen ends or prints absent and retained exactly as its duration rows, and observers are the stockpile panel, hauling jobs and every overlapping designation",
		"boundary": "player-versus-simulation boundary interim: designating, resizing and revoking a stockpile and changing what it accepts are player acts recorded as authority acts; the simulation hauls only within the settings granted and never designates, seizes or revokes a stockpile or widens what it accepts on its own authority",
		"toggles": "forbidden and allowed toggles interim: forbidding or allowing stockpile tiles or stored items is an authority act naming holder, source and scope; a player toggle stands until the player changes it, a simulation toggle prints source simulation with its reason and never silently overrides a player allowed, and forbidden stored items generate no hauling as the toggle rows",
		"display": "authority display interim: the panel states the stockpile holder, source, scope and duration, grant, delegation or revocation state, contested-control outcome, override or refusal state and transfer state"},
	"burrows": {
		"identity": "authority identity interim: 1 burrow by burrow, assigned-citizen and overlapping-designation identity, with every citizen bound by the burrow named on the row",
		"holder": "authority holder, source and scope interim: the player is the holder who may designate, resize or revoke a burrow and assign or unassign citizens to it, source player, scope the 1 burrow and the named citizens, duration until revoked or the alert ends as rowed; burrow authority binds a citizen only under that grant row, citing burrow owners and never restating them, and no citizen binds themselves or another with no grant row",
		"grant": "grant, delegation and revocation interim: assigning a citizen to a burrow is a grant by the player naming citizen, burrow, scope and duration, delegation of burrow assignment is a separate rowed act with scope no wider than the grant, and revocation by the player unbinds the citizen at the rowed point; granted and delegated print distinctly, a revoked binding stops acting as rowed citing round 47 for mid-act revocation recovery, so a citizen mid-act reaches the rowed safe point and then re-evaluates, and an alert burrow ending is expired, never revoked",
		"contested": "contested control interim: a burrow overlapping a room, zone, stockpile or location, or 2 burrows binding 1 citizen, is contested control resolved by the rowed rule citing round 35, never last-drawn-wins and never by drawing order; an alert burrow the player has granted overrides an ordinary burrow binding for its duration and prints overridden on the ordinary binding, and where no alert grant rows the winner the earlier-committed binding holds and the later prints contested and deferred until the player resolves it",
		"override": "override and refusal interim: the player may override a burrow binding in an alert only under a rowed alert grant, and the override prints overridden with actor and reporter named; a citizen who cannot or will not stay prints refused for that binding with the reason named, distinct from no-authority, where no grant ever bound them, and from overridden, where a binding was displaced by an alert grant",
		"transfer": "transfer on death, appointment and absence interim: on a bound citizen's death the binding ends and transfers to nobody, stated in words; appointment to an office transfers a burrow binding only where the grant names the office rather than the citizen, absence from the fortress prints bound and absent and the binding resumes or expires exactly as its duration rows, and observers are the burrow panel, the citizen record and every overlapping designation",
		"boundary": "player-versus-simulation boundary interim: designating a burrow, assigning citizens, granting an alert override and revoking a binding are player acts recorded as authority acts; the simulation may report refusal and unreachable safety and may move a citizen only within a binding already granted, and it never binds, seizes or unbinds a citizen on its own authority",
		"toggles": "forbidden and allowed toggles interim: forbidding or allowing burrow tiles or their contents is an authority act naming holder, source and scope and never widens or narrows who is bound; a player toggle stands until the player changes it, a simulation toggle prints source simulation with its reason and never silently overrides a player allowed or an alert binding",
		"display": "authority display interim: the panel states the burrow holder, source, scope and duration, each bound citizen, grant, delegation or revocation state, contested-control outcome, override or refusal state and transfer state"},
	"location_designation": {
		"identity": "authority identity interim: 1 location by location, assigned-role and overlapping-designation identity, with citizens bound by an overlapping burrow named where the overlap is contested",
		"holder": "authority holder, source and scope interim: the player is the holder who may found, assign roles to, resize or dissolve a location, source player, scope the 1 location and duration until dissolved; an assigned role holder holds only the role the grant names, source office or ownership cited never restated, and visiting or using a location grants no authority over it",
		"grant": "grant, delegation and revocation interim: founding a location and assigning a role are grants by the player naming location, role, scope and duration, delegation of a location act is a separate rowed act with scope no wider than the grant, and revocation by the player ends the role or dissolves the location at the rowed point; granted and delegated print distinctly, a revoked delegation stops acting as rowed citing round 47 for mid-act revocation recovery, and expiry is expired, never revoked",
		"contested": "contested control interim: a location overlapping a room, zone, stockpile, burrow or another location is contested control resolved by the rowed rule citing round 35, never last-drawn-wins and never by drawing order; location authority governs founding, roles and dissolution, the overlapping designation governs only its own act, and where both claim the same act the earlier-committed designation holds it and the later prints contested and deferred until the player resolves it",
		"override": "override and refusal interim: the player may override an office, ownership or delegated location act and the override prints overridden with actor and reporter named; an assigned role holder may refuse the role, refusal prints refused, the assignment does not take effect and the role prints vacant, distinct from no-authority and from overridden",
		"transfer": "transfer on death, appointment and absence interim: on a role holder's death the role prints vacant and transfers to nobody until a new grant or an appointment the grant names fills it; an office role transfers to the successor on appointment as its grant rows, absence alone does not vacate a role, which prints holder absent and retained until the player revokes or a rowed duration expires, and observers are the location panel, the role record and every overlapping designation",
		"boundary": "player-versus-simulation boundary interim: founding, assigning roles to, resizing and dissolving a location are player acts recorded as authority acts; the simulation may report refusal, death and absence and may fill a role only where a row grants that act, and it never founds, seizes or dissolves a location on its own authority",
		"toggles": "forbidden and allowed toggles interim: forbidding or allowing location tiles or their contents is an authority act naming holder, source and scope; a player toggle stands until the player changes it, a simulation toggle prints source simulation with its reason and never silently overrides a player allowed, and a contested toggle prints contested until resolved as rowed",
		"display": "authority display interim: the panel states the location holder, source, scope and duration, grant, delegation or revocation state, contested-control outcome, override or refusal state and transfer state"}}
const FORM_ROWS := {
	"holder_source_scope": {
		"template_form": "holder, source and scope interim in 70.47 terms: authority site and act owner, holder kinds and source and scope and duration, distinct from grant and delegation",
		"behaviour": "behaviour interim: every act claim prints its holder, source, scope and duration, an act with no holder, source or scope row is rejected, and an unknown or unmapped holder is never presented as authorised"},
	"grant_delegation_revocation": {
		"template_form": "grant, delegation and revocation interim in 70.47 terms: grant, delegation and revocation acts and actors, distinct from contested control",
		"behaviour": "behaviour interim: granted and delegated are distinct states, a delegation prints its revocation and expiry rows or is rejected, revoked and expired are distinct, and a revoked or expired delegation stops acting only as rowed citing round 47 for mid-act revocation recovery"},
	"contested_control": {
		"template_form": "contested control interim in 70.47 terms: contested-control resolution citing round 35 for which rule wins, distinct from override and refusal",
		"behaviour": "behaviour interim: overlap is contested control with a rowed resolution and never last-drawn-wins or resolved by drawing order, contested and overridden are distinct, and a contested outcome with no rule is rejected"},
	"override_refusal": {
		"template_form": "override and refusal interim in 70.47 terms: override and refusal handling and reporters, distinct from contested control",
		"behaviour": "behaviour interim: overridden, refused and no-authority are 3 distinct states, an override names the higher holder, actor and reporter, a refusal names who refused and what did not take effect, and an override or refusal outcome with no rule is rejected"},
	"transfer_death_appointment_absence": {
		"template_form": "transfer interim in 70.47 terms: transfer on death, appointment and absence and observers citing round 47 for mid-act revocation recovery, distinct from grant and revocation",
		"behaviour": "behaviour interim: death, appointment and absence each print their own transfer outcome with observers named, no transfer is inferred from occupancy, use or proximity, and a transfer outcome with no rule is rejected"},
	"player_simulation_boundary": {
		"template_form": "player-versus-simulation boundary interim in 70.47 terms: which acts are the player's and which the simulation may take only under a grant, distinct from forbidden and allowed toggles",
		"behaviour": "behaviour interim: a player act prints source player, a simulation act prints the grant it acts under or is rejected as unrowed, and the simulation never seizes or revokes a designation on its own authority"},
	"forbidden_allowed_toggles": {
		"template_form": "forbidden and allowed toggles interim in 70.47 terms: forbidden and allowed toggles as authority acts naming holder, source and scope, distinct from the player-versus-simulation boundary",
		"behaviour": "behaviour interim: every toggle prints holder, source, scope and duration, a simulation toggle never silently overrides a player allowed, and a contested toggle prints contested until resolved as rowed"}}
const UNKNOWN := "unknown and unmapped interim: a holder, source, scope or duration that is unmapped prints unknown holder with the missing fact named, the act is not authorised and does not take effect until it is known, and unknown is distinct from no-authority, where the row states no holder had the act, from refused, where a named holder refused, and from contested, where 2 rowed holders claim the same act; unknown is never presented as authorised"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve holder, source, scope, duration, grant, delegation and revocation state, contested-control outcome, override and refusal state, transfer state and toggle state exactly as rowed, or print the recomputation point; no boundary silently grants, revokes, expires, transfers or unbinds authority, and a delegation whose duration runs out at a boundary prints expired, never revoked"
const JOINT := "joint authority interim: joint changes compose row-by-row per surface, form and step, and any interaction between designations, such as 1 death vacating a room and a location role or 1 alert grant overriding 2 burrow bindings, fires each designation's own transfer, override or contested ruling, never ordering accident"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a grant, contest, refusal or transfer claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides authority state at designation, assignment, grant, delegation, revocation, expiry, contest, override, refusal and transfer commit, before any act the authority gates; the surviving record names the designation, holder, source, scope, duration, grant and delegation acts and actors, contested-control resolution, override and refusal reporters, transfer event and observers, toggle acts and boundary outcome, so a disputed act is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"designation_seized_or_revoked_by_unrowed_actor": "repaired",
	"overlapping_designations_resolved_by_drawing_order": "repaired",
	"burrow_authority_binding_citizens_with_no_grant_row": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"granted",
	"delegated",
	"revoked",
	"contested",
	"overridden",
	"refused",
	"expired",
	"no_authority"]

static func authority_row(surface: String,
		form: String, step: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.47 authority tuple for 1 surface
	# crossed with 1 authority form at 1 step.
	# Host Prompt 16.31 cited, restated none.
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])
	if step == "standing":
		behaviour += "; step standing interim: holder, source, scope, duration, grant, contest, refusal, override, transfer and toggle state stand as rowed while no authority act occurs, and granted, delegated, revoked, contested, overridden, refused, expired and no-authority each print as themselves"
	elif step == "on_change":
		behaviour += "; step on change interim: grant, delegation, revocation, expiry, contest, override, refusal and transfer are rowed change events with named actors, reporters and observers, decided before the act they gate, and a revoked or expired delegation stops acting only as rowed citing round 47 for mid-act revocation recovery"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve holder, scope and duration exactly as rowed or print the recomputation point, and never silently grant, revoke, expire, transfer or unbind at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_identity": str(s["identity"]),
		"standing": standing,
		"authority_form": str(f["template_form"]),
		"holder_source_scope": str(s["holder"]),
		"grant_delegation_revocation": str(s["grant"]),
		"contested_control": str(s["contested"]),
		"override_refusal": str(s["override"]),
		"transfer_death_appointment_absence": str(s["transfer"]),
		"player_simulation_boundary": str(s["boundary"]),
		"forbidden_allowed_toggles": str(s["toggles"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_authority": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed authority shows no invented holder, grant or transfer, where a row grants no surface no surface prints in words, and no surface presents interim as classic, granted as delegated, revoked as expired, contested as overridden, refused as no-authority, overridden as refused, or unknown or unmapped holder as authorised",
		"template_cited": "70.47",
		"host_cited": "16.31",
		"parallel_registers_cited": "140.32 and 444.29 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# granted, delegated, revoked, contested,
	# overridden, refused, expired and
	# no-authority cases for rooms, zones,
	# stockpiles, burrows and locations,
	# saved, loaded, transformed and
	# transferred where rowed as negative
	# controls, never a single undisturbed
	# granted case alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged granted, delegated, revoked, contested, overridden, refused, expired and no-authority rooms, zones, stockpiles, burrows and locations taken through designation, assignment, overlap, alert override, refusal, death, appointment, absence, save, load, transform and transfer where rowed, with each variant as a negative control for the others",
			"negative_assertions": [
				"a room, zone, stockpile, burrow or location is seized or revoked by an unrowed actor, or the simulation designates, binds or dissolves on its own authority",
				"overlapping designations are resolved by drawing order or last-drawn-wins instead of the rowed contested-control rule",
				"burrow authority binds a citizen with no grant row, or an alert override binds with no alert grant",
				"granted collapses with delegated, revoked with expired, contested with overridden, refused with no-authority, or overridden with refused without a row",
				"an act claim has no holder, source or scope row, or an unknown or unmapped holder is presented as authorised",
				"a delegation has no revocation or expiry row, or a revoked delegation keeps acting past its rowed mid-act recovery point",
				"contested-control, refusal, override or transfer on death, appointment or absence outcomes are unruled, or a dead owner's room or role transfers with no grant row",
				"rival vocabulary against 70.47, host 16.31 restated, a row lacks 70.47 fields, or an interim authority rule is presented as classic"],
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
			for step in STEPS:
				var standing := str(authority_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var holder_rows := 0
	var grant_rows := 0
	var contested_rows := 0
	var override_rows := 0
	var transfer_rows := 0
	var boundary_rows := 0
	var toggle_rows := 0
	for standing in counts:
		var n := int(counts[standing])
		if standing.begins_with("holder_"):
			holder_rows += n
		elif standing.begins_with("grant_"):
			grant_rows += n
		elif standing.begins_with("contested_"):
			contested_rows += n
		elif standing.begins_with("override_"):
			override_rows += n
		elif standing.begins_with("transfer_"):
			transfer_rows += n
		elif standing.begins_with("boundary_"):
			boundary_rows += n
		elif standing.begins_with("toggles_"):
			toggle_rows += n
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() \
			* STEPS.size(),
		"holder_rows": holder_rows,
		"grant_rows": grant_rows,
		"contested_rows": contested_rows,
		"override_rows": override_rows,
		"transfer_rows": transfer_rows,
		"boundary_rows": boundary_rows,
		"toggle_rows": toggle_rows,
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 7 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 105 \
			or int(c["holder_rows"]) != 15 \
			or int(c["grant_rows"]) != 15 \
			or int(c["contested_rows"]) != 15 \
			or int(c["override_rows"]) != 15 \
			or int(c["transfer_rows"]) != 15 \
			or int(c["boundary_rows"]) != 15 \
			or int(c["toggle_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		errs.append("census " + str(c))
	# Every row prints the full 70.47 tuple:
	# identity, holder/source/scope, grant,
	# contested control, override/refusal,
	# transfer, player-simulation boundary,
	# toggles, computer/timing/record,
	# boundary persistence, unknown holder,
	# citations exact.
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := authority_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["authority_form"]).is_empty() \
						or not str(r["holder_source_scope"]).contains("source player") \
						or not str(r["grant_delegation_revocation"]).contains("round 47") \
						or not str(r["contested_control"]).contains("round 35") \
						or not str(r["contested_control"]).contains("drawing order") \
						or not str(r["override_refusal"]).contains("no-authority") \
						or not str(r["transfer_death_appointment_absence"]).contains("appointment") \
						or not str(r["player_simulation_boundary"]).contains("player acts recorded as authority acts") \
						or not str(r["forbidden_allowed_toggles"]).contains("authority act naming holder, source and scope") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never presented as authorised") \
						or not str(r["joint_authority"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented holder, grant or transfer") \
						or str(r["template_cited"]) != "70.47" \
						or str(r["host_cited"]) != "16.31" \
						or str(r["parallel_registers_cited"]) != "140.32 and 444.29 by label only" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	# Samples: room owner refusal and death,
	# zone and stockpile overlap never by
	# drawing order, burrow binding only under
	# a grant with alert override, location
	# role vacancy, boundary never unbinds.
	var room := authority_row("rooms",
		"override_refusal", "standing")
	if str(room["standing"]) != "override_rooms" \
			or not str(room["override_refusal"]).contains("assigned owner may refuse a room") \
			or not str(room["transfer_death_appointment_absence"]).contains("no inheritance") \
			or not str(room["holder_source_scope"]).contains("never the power to designate, resize or revoke"):
		errs.append("room refusal death")
	var zone := authority_row("zones",
		"contested_control", "on_change")
	if not str(zone["contested_control"]).contains("never by drawing order") \
			or not str(zone["transfer_death_appointment_absence"]).contains("transfer no zone authority"):
		errs.append("zone contested")
	var stockpile := authority_row("stockpiles",
		"contested_control", "standing")
	if not str(stockpile["contested_control"]).contains("whose settings override whose") \
			or not str(stockpile["player_simulation_boundary"]).contains("never designates, seizes or revokes"):
		errs.append("stockpile contested")
	var burrow := authority_row("burrows",
		"holder_source_scope", "standing")
	if not str(burrow["holder_source_scope"]).contains("only under that grant row") \
			or not str(burrow["contested_control"]).contains("alert burrow the player has granted overrides") \
			or not str(burrow["grant_delegation_revocation"]).contains("expired, never revoked"):
		errs.append("burrow grant alert")
	var location := authority_row(
		"location_designation", "transfer_death_appointment_absence",
		"standing")
	if not str(location["transfer_death_appointment_absence"]).contains("role prints vacant") \
			or not str(location["override_refusal"]).contains("role prints vacant"):
		errs.append("location vacancy")
	var boundary := authority_row("burrows",
		"grant_delegation_revocation", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently grant, revoke, expire, transfer or unbind"):
		errs.append("boundary unbind")
	if str(authority_row("nope", "contested_control", "standing")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(authority_row("rooms", "nope", "standing")["standing"]) \
			!= "rejected_unknown_form" \
			or str(authority_row("rooms", "contested_control", "nope")["standing"]) \
			!= "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
