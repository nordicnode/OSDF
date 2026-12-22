class_name PanelObligationForms
extends RefCounted

## Prompt 16.33 sole owner: panel obligation
## forms -- duties created by room, zone,
## burrow and location assignment, and breach
## or excuse on non-compliance, the
## obligation layer only. Distinct file and
## class PanelObligationForms from Prompt
## 15.31 LookPanelObligationForms
## (look_panel_obligation_forms.gd), Prompt
## 1.17 core obligation record
## (core_obligation_record.gd), Prompt 2.25
## tile obligation forms
## (tile_obligation_forms.gd), Prompt 12.74
## CombatObligation (combat_obligation.gd),
## Prompt 13.36 ReportObligationForms
## (report_obligation_forms.gd), Prompt
## 14.59 SchedulerObligationForms
## (scheduler_obligation_forms.gd), Prompt 16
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
## (building_lifecycle_transitions.gd),
## Prompt 16.22 UnitRecordAttribution
## (unit_record_attribution.gd), Prompt
## 16.23 PanelAbsenceForms
## (panel_absence_forms.gd), Prompt 16.24
## PanelSymmetryForms
## (panel_symmetry_forms.gd), Prompt 16.25
## PanelBoundaryForms
## (panel_boundary_forms.gd), Prompt 16.26
## PanelAggregationForms
## (panel_aggregation_forms.gd), Prompt
## 16.27 PanelFailureForms
## (panel_failure_forms.gd), Prompt 16.28
## PanelProvenanceForms
## (panel_provenance_forms.gd), Prompt 16.29
## PanelEquivalenceForms
## (panel_equivalence_forms.gd), Prompt
## 16.30 PanelSelectionForms
## (panel_selection_forms.gd), Prompt 16.31
## PanelTopologyForms
## (panel_topology_forms.gd) and Prompt 16.32
## PanelAuthorityForms
## (panel_authority_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## designated-area obligation-form owner
## existed.
##
## Cited never restated: host Prompt 16.32
## exactly as the spec states for 16.33, the
## single obligation record template 70.48
## (duty source -- office, promise, debt,
## contract, mandate, custom or need, with
## office, mandate and contract owners cited
## -- obligor and obligee, performance
## standard and deadline, discharge and
## fulfilment act, breach and default
## definition, excuse and impossibility,
## sanction and remedy, delegation and
## substitution, transfer and inheritance on
## death, appointment and absence,
## conflicting-duty resolution citing round
## 35 for which duty wins, player-versus-
## simulation boundary, persistence across
## save, load, retire, transform, transfer
## and mode transfer, unknown and unmapped
## obligation representation, VERIFY status
## per row), subordinate registers 140.33
## and 444.30 by label only, and fixture
## contract 6.14. This insert mints no rival
## obligation vocabulary and prints only its
## own rows instantiating the 70.48 template;
## built before 70.48 lands, its rows print
## labelled interim and the build reports
## PARTIAL naming 70.48. Duty, standard,
## discharge, breach, excuse, sanction,
## delegation, transfer and conflict rules
## below are interim and project-chosen where
## unpinned, printed with identities so the
## Check can stage fulfilled, pending,
## overdue, breached, excused, discharged,
## transferred and no-obligation cases
## concretely.
##
## No faithful quirk -- a burrow assignee
## sanctioned for leaving to eat where excuse
## was rowed, a location unstaffed with no
## obligor, a stockpile duty duplicating
## across zones, or a dead assignee's room
## duty never transferred -- is silently
## preserved or fixed; each of the exactly 4
## hazards is ruled repaired interim below,
## labelled interim, project-chosen and non-classic,
## and no 5th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-53.22-16-33-obligation (owner
## Prompt 16.33, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 duty source, obligor and
## obligee, performance standard and
## deadline, discharge, breach, excuse,
## sanction, delegation and substitution and
## transfer and inheritance on death,
## appointment and absence for every row
## below are unpinned, no remembered classic
## behaviour is baked in, every interim row
## is interim, project-chosen and
## non-classic, and while the row is open
## this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not
## yet wired into any live panel system.

const PROMPT_OWNER := "16.33"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-53.22-16-33-obligation"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with obligation forms at
# 3 steps interim. Standing, on change and
# across a boundary are 3 distinct rows,
# never merged, and no row inherits another
# row's fields.
const SURFACES: Array[String] = [
	"rooms", "zones", "stockpiles", "burrows", "location_designation"]
const FORMS: Array[String] = [
	"duty_source",
	"obligor_obligee",
	"performance_standard_deadline",
	"discharge_fulfilment",
	"breach_default",
	"excuse_impossibility",
	"sanction_remedy",
	"delegation_substitution",
	"transfer_inheritance_death_appointment_absence",
	"conflicting_duties",
	"player_simulation_boundary"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
# Standing per surface and form interim.
# No combination is impossible: every
# designated area has a duty source or none
# recorded in words, an obligor and obligee
# or none recorded in words, a performance
# standard and deadline or none recorded in
# words, discharge, breach, excuse, sanction,
# delegation, transfer and conflicting-duty
# rules and a player-versus-simulation
# boundary, so all 165 rows print a ruling
# and none borrows another surface's.
const MATRIX := {
	"rooms": {
		"duty_source": "source_rooms",
		"obligor_obligee": "obligor_rooms",
		"performance_standard_deadline": "standard_rooms",
		"discharge_fulfilment": "discharge_rooms",
		"breach_default": "breach_rooms",
		"excuse_impossibility": "excuse_rooms",
		"sanction_remedy": "sanction_rooms",
		"delegation_substitution": "delegation_rooms",
		"transfer_inheritance_death_appointment_absence": "transfer_rooms",
		"conflicting_duties": "conflict_rooms",
		"player_simulation_boundary": "boundary_rooms"},
	"zones": {
		"duty_source": "source_zones",
		"obligor_obligee": "obligor_zones",
		"performance_standard_deadline": "standard_zones",
		"discharge_fulfilment": "discharge_zones",
		"breach_default": "breach_zones",
		"excuse_impossibility": "excuse_zones",
		"sanction_remedy": "sanction_zones",
		"delegation_substitution": "delegation_zones",
		"transfer_inheritance_death_appointment_absence": "transfer_zones",
		"conflicting_duties": "conflict_zones",
		"player_simulation_boundary": "boundary_zones"},
	"stockpiles": {
		"duty_source": "source_stockpiles",
		"obligor_obligee": "obligor_stockpiles",
		"performance_standard_deadline": "standard_stockpiles",
		"discharge_fulfilment": "discharge_stockpiles",
		"breach_default": "breach_stockpiles",
		"excuse_impossibility": "excuse_stockpiles",
		"sanction_remedy": "sanction_stockpiles",
		"delegation_substitution": "delegation_stockpiles",
		"transfer_inheritance_death_appointment_absence": "transfer_stockpiles",
		"conflicting_duties": "conflict_stockpiles",
		"player_simulation_boundary": "boundary_stockpiles"},
	"burrows": {
		"duty_source": "source_burrows",
		"obligor_obligee": "obligor_burrows",
		"performance_standard_deadline": "standard_burrows",
		"discharge_fulfilment": "discharge_burrows",
		"breach_default": "breach_burrows",
		"excuse_impossibility": "excuse_burrows",
		"sanction_remedy": "sanction_burrows",
		"delegation_substitution": "delegation_burrows",
		"transfer_inheritance_death_appointment_absence": "transfer_burrows",
		"conflicting_duties": "conflict_burrows",
		"player_simulation_boundary": "boundary_burrows"},
	"location_designation": {
		"duty_source": "source_location",
		"obligor_obligee": "obligor_location",
		"performance_standard_deadline": "standard_location",
		"discharge_fulfilment": "discharge_location",
		"breach_default": "breach_location",
		"excuse_impossibility": "excuse_location",
		"sanction_remedy": "sanction_location",
		"delegation_substitution": "delegation_location",
		"transfer_inheritance_death_appointment_absence": "transfer_location",
		"conflicting_duties": "conflict_location",
		"player_simulation_boundary": "boundary_location"}}
const SURFACE_ROWS := {
	"rooms": {
		"identity": "obligation identity interim: 1 room by room, assigned-owner, occupant and staff identity, with the pending occupy duty named on the row",
		"source": "duty source interim: assigning a room creates a duty to occupy and use it as assigned, source custom for a residence and source office for an office room, office owners cited never restated; furnishing and maintaining the room are fortress duties rowed separately, never silently loaded onto the assignee, and an unassigned room prints no duty source recorded for occupancy in words",
		"obligor": "obligor and obligee interim: the assigned owner is obligor for occupancy, the fortress or the office is obligee as the source rows; an occupant who is not the assignee owes no occupancy duty, and where no assignee is rowed the occupancy duty prints no-obligation, never an invented obligor",
		"standard": "performance standard and deadline interim: the standard is occupying and using the room as assigned while the assignment stands, with no fixed deadline recorded in words unless the assignment rows 1; pending while the assignment is live and its deadline has not passed, overdue only where a rowed deadline passes unperformed, and mere absence from the room at a sampled moment is neither overdue nor breached",
		"discharge": "discharge and fulfilment interim: occupying the room as assigned for the rowed period is fulfilled, unassignment, room removal or a rowed release is discharged prospectively, and fulfilled is distinct from discharged; a duty discharged before performance prints discharged, never fulfilled",
		"breach": "breach and default interim: an assignee who is able to occupy, has no excuse and refuses or abandons the assignment past its rowed deadline or notice point prints breached; non-occupancy before any deadline is pending, past a deadline without excuse is overdue then breached only as rowed, and breached is distinct from excused",
		"excuse": "excuse and impossibility interim: death, incapacity, an inaccessible or destroyed room, and needs or duties that row higher are excuse, printing excused for the period they cover; excused is distinct from no-obligation, where no duty ever bound the citizen, and from breached, where performance was possible and refused",
		"sanction": "sanction and remedy interim: no sanction is recorded in words beyond reassignment or removal of the assignment as the remedy, and no punishment, fine or penalty is invented; an excused assignee is never sanctioned, and a breached occupancy duty is remedied by reassigning the room, printed on the row",
		"delegation": "delegation and substitution interim: occupancy is personal and no delegation is recorded in words, so the assignee cannot delegate occupying the room; substitution is a new assignment naming a new obligor, printed transferred to the substitute, never a silent delegation",
		"transfer": "transfer and inheritance on death, appointment and absence interim: on the assignee's death the room duty transfers at once to the fortress reassignment pool and then to any successor assignee, never left on the dead assignee and never inherited by family unless a new assignment rows it; an office room duty transfers to the successor on appointment as its source rows; absence alone prints pending or excused as rowed and retained until reassignment, and observers are the room panel, the assignee record and the fortress",
		"conflict": "conflicting duties interim: where burrow, job and need duties conflict with occupying the room, resolution cites round 35 for which duty wins; a rowed need or alert burrow duty wins over occupancy for its duration and the room duty prints excused, never breached, and the losing duty is deferred, never silently discharged",
		"boundary": "player-versus-simulation boundary interim: assigning and unassigning a room are player acts that create or discharge the occupancy duty as rowed; the simulation may report occupancy, refusal, death and absence, and it never invents a duty, deadline or sanction or sanctions an assignee on its own authority",
		"display": "obligation display interim: the panel states the room duty source, obligor, obligee, standard, deadline and fulfilled, pending, overdue, breached, excused, discharged, transferred or no-obligation state"},
	"zones": {
		"identity": "obligation identity interim: 1 zone by zone, citizen, occupant and staff identity, with the pending stock, empty or respect duty named on the row",
		"source": "duty source interim: designating a zone creates duties to respect its settings and to stock, empty or use it as its kind rows, source mandate for the player designation, mandate owners cited never restated, and source custom for ordinary use; a zone with no rowed activity prints no duty source recorded for that activity in words",
		"obligor": "obligor and obligee interim: a citizen whose job or use touches the zone is obligor for that job or use, the fortress is obligee; citizens with no job or use in the zone owe no zone duty and print no-obligation, and no obligor is invented for a zone nobody is rowed to serve",
		"standard": "performance standard and deadline interim: the standard is performing the zone activity only within its settings, stocking or emptying as its kind rows, by the deadline the job rows or no deadline recorded in words where the job rows none; pending while the job is live, overdue only past a rowed deadline, and respecting the zone is a standing standard with no deadline",
		"discharge": "discharge and fulfilment interim: completing the stocking, emptying or use job is fulfilled, cancelling the job or removing the zone is discharged, and fulfilled is distinct from discharged; a respect duty ends discharged when the zone is removed, never fulfilled by removal",
		"breach": "breach and default interim: a citizen who is able, has no excuse and performs the zone activity contrary to its settings, or abandons a zone job past its rowed deadline, prints breached; a job merely unstarted is pending, past its deadline without excuse is overdue then breached only as rowed, and breached is distinct from excused",
		"excuse": "excuse and impossibility interim: an unreachable, forbidden or destroyed zone, incapacity, death, and needs or duties that row higher are excuse, printing excused for the period they cover; excused is distinct from no-obligation and from breached",
		"sanction": "sanction and remedy interim: no sanction is recorded in words beyond cancelling or reassigning the zone job as the remedy, and no punishment is invented; an excused citizen is never sanctioned for a zone duty",
		"delegation": "delegation and substitution interim: a zone job duty is delegated only by reassigning the job to a named substitute obligor with its own standard and deadline rowed, printed transferred to the substitute; the original obligor is discharged only as that row states, and a delegation with no substitution row is rejected",
		"transfer": "transfer and inheritance on death, appointment and absence interim: on the obligor's death the zone job duty transfers to the fortress job pool for reassignment, never left on the dead citizen; appointment transfers a zone duty only where its source names the office; absence prints pending or excused as rowed until reassignment, and observers are the zone panel, the job record and the fortress",
		"conflict": "conflicting duties interim: where burrow, job and need duties conflict with a zone duty, resolution cites round 35 for which duty wins; an alert burrow or rowed need wins over zone work for its duration and the zone duty prints excused or deferred, never breached, and no conflicting duty is silently discharged",
		"boundary": "player-versus-simulation boundary interim: designating a zone and setting its kind are player acts that create zone duties only as rowed; the simulation may assign and report jobs within those settings, and it never invents a zone duty, obligor, deadline or sanction on its own authority",
		"display": "obligation display interim: the panel states the zone duty source, obligor, obligee, standard, deadline and fulfilled, pending, overdue, breached, excused, discharged, transferred or no-obligation state"},
	"stockpiles": {
		"identity": "obligation identity interim: 1 stockpile by stockpile, hauler, item and job identity, with the pending stock duty named once on the row",
		"source": "duty source interim: designating a stockpile creates 1 duty to stock it with what it accepts and to respect its settings, source mandate for the player designation, mandate owners cited never restated; overlapping zones create no second stockpile duty, so the duty never duplicates across zones, and a stockpile accepting nothing prints no duty source recorded for stocking in words",
		"obligor": "obligor and obligee interim: the hauler assigned the stocking job is obligor for that job, the fortress is obligee; citizens with no stocking job owe no stockpile duty and print no-obligation, and 1 stocking job has exactly 1 obligor however many zones overlap the stockpile",
		"standard": "performance standard and deadline interim: the standard is hauling an accepted item to the stockpile within its settings and capacity, by the deadline the job rows or no deadline recorded in words where the job rows none; pending while the job is live and the pile can accept the item, overdue only past a rowed deadline, and a full pile makes the standard impossible, never overdue",
		"discharge": "discharge and fulfilment interim: delivering the accepted item to the stockpile is fulfilled, cancelling the job, forbidding the item or removing the stockpile is discharged, and fulfilled is distinct from discharged; emptying a stockpile is its own rowed duty, never the discharge of the stocking duty by accident",
		"breach": "breach and default interim: a hauler who is able, has no excuse and abandons a stocking job past its rowed deadline, or stocks an item the settings reject, prints breached; an unstarted job is pending, past its deadline without excuse is overdue then breached only as rowed, and breached is distinct from excused",
		"excuse": "excuse and impossibility interim: a full, forbidden or unreachable stockpile, a forbidden or vanished item, incapacity, death, and needs or duties that row higher are excuse, printing excused; excused is distinct from no-obligation and from breached",
		"sanction": "sanction and remedy interim: no sanction is recorded in words beyond releasing or reassigning the stocking job as the remedy, and no punishment is invented; an excused hauler is never sanctioned, and a duplicated duty across overlapping zones is never charged twice",
		"delegation": "delegation and substitution interim: a stocking duty is delegated only by reassigning the job to a named substitute hauler with its standard and deadline rowed, printed transferred to the substitute; the original hauler is discharged only as that row states, and a delegation with no substitution row is rejected",
		"transfer": "transfer and inheritance on death, appointment and absence interim: on the hauler's death the stocking duty transfers to the fortress job pool for reassignment, never left on the dead hauler and never duplicated to every overlapping zone; appointment transfers a stockpile duty only where its source names the office; absence prints pending or excused as rowed until reassignment, and observers are the stockpile panel, the job record and the fortress",
		"conflict": "conflicting duties interim: where burrow, job and need duties conflict with stocking, resolution cites round 35 for which duty wins; an alert burrow or rowed need wins over hauling for its duration and the stocking duty prints excused or deferred, never breached, and overlapping zone duties never multiply the 1 stockpile duty",
		"boundary": "player-versus-simulation boundary interim: designating a stockpile and setting what it accepts are player acts that create stocking duties only as rowed; the simulation may assign and report hauling jobs within those settings, and it never invents a stockpile duty, obligor, deadline or sanction or duplicates a duty across zones on its own authority",
		"display": "obligation display interim: the panel states the stockpile duty source, obligor, obligee, standard, deadline and fulfilled, pending, overdue, breached, excused, discharged, transferred or no-obligation state"},
	"burrows": {
		"identity": "obligation identity interim: 1 burrow by burrow and assigned-citizen identity, with every citizen owing the stay duty named on the row",
		"source": "duty source interim: assigning a citizen to a burrow creates a duty to stay within it, source mandate for an alert burrow and source custom for an ordinary burrow, mandate owners cited never restated; a citizen assigned to no burrow prints no duty source recorded for staying in words",
		"obligor": "obligor and obligee interim: each assigned citizen is obligor for their own stay duty, the fortress is obligee; unassigned citizens owe no burrow duty and print no-obligation, and no citizen owes another citizen's stay duty",
		"standard": "performance standard and deadline interim: the standard is staying within the burrow while the assignment stands, from the deadline the assignment rows for reaching it, immediate where an alert rows immediate, until the alert or assignment ends; pending while travelling to the burrow inside its deadline, overdue only past a rowed reaching deadline without excuse, and fulfilled by staying for the rowed duration",
		"discharge": "discharge and fulfilment interim: staying within the burrow for the rowed duration is fulfilled, the alert ending or unassignment is discharged prospectively, and fulfilled is distinct from discharged; a citizen discharged before reaching the burrow prints discharged, never fulfilled",
		"breach": "breach and default interim: an assigned citizen who is able to stay, has no excuse and leaves or never reaches the burrow past its rowed deadline prints breached; leaving under a rowed excuse is excused, never breached, and breached is distinct from excused and from overdue",
		"excuse": "excuse and impossibility interim: leaving to eat, drink or sleep, medical need, incapacity, an unreachable or unsafe burrow, death, and duties that row higher are excuse, printing excused for the absence they cover; an assignee excused for leaving to eat is never sanctioned for that leaving, and excused is distinct from no-obligation and from breached",
		"sanction": "sanction and remedy interim: no sanction is recorded in words beyond reporting the breach and reassigning or releasing the burrow duty as the remedy, and no punishment is invented; an excused assignee, including 1 who left to eat where excuse was rowed, is never sanctioned",
		"delegation": "delegation and substitution interim: a stay duty is personal and no delegation is recorded in words, so an assignee cannot delegate staying in the burrow; substitution is a new assignment naming a new obligor, printed transferred to the substitute, never a silent delegation",
		"transfer": "transfer and inheritance on death, appointment and absence interim: on the assignee's death the stay duty is discharged and transfers to nobody, stated in words, never inherited; appointment transfers a burrow duty only where its source names the office rather than the citizen; absence from the fortress prints excused or pending as rowed until return or expiry, and observers are the burrow panel, the citizen record and the fortress",
		"conflict": "conflicting duties interim: where burrow, job and need duties conflict, resolution cites round 35 for which duty wins; a rowed need to eat, drink or sleep wins over staying for its duration and the stay duty prints excused, an alert burrow duty wins over ordinary job duties and those print deferred, and no losing duty is silently discharged",
		"boundary": "player-versus-simulation boundary interim: designating a burrow, assigning citizens and granting an alert are player acts that create stay duties only as rowed; the simulation may report position, needs and death, and it never invents a stay duty, excuse ruling or sanction or sanctions an excused assignee on its own authority",
		"display": "obligation display interim: the panel states the burrow duty source, each obligor, obligee, standard, deadline and fulfilled, pending, overdue, breached, excused, discharged, transferred or no-obligation state"},
	"location_designation": {
		"identity": "obligation identity interim: 1 location by location, role, staff and visitor identity, with the pending staff duty named on the row",
		"source": "duty source interim: founding a location and assigning its roles create duties to staff it, source office for an assigned role, source custom for ordinary staffing and source need where visitors row the need, office owners cited never restated; a location with no role rowed prints no duty source recorded for staffing in words",
		"obligor": "obligor and obligee interim: the assigned role holder is obligor for staffing, visitors and the fortress are obligees as the source rows; where a role is vacant the fortress appointment pool is obligor for appointing a holder, so an unstaffed location prints pending with that obligor named, never unstaffed with no obligor, and citizens with no role print no-obligation",
		"standard": "performance standard and deadline interim: the standard is staffing the tavern, temple or library role while it is open or visitors row the need, by the deadline the assignment rows for taking up the role or no deadline recorded in words where it rows none; pending while the role is vacant or the holder is travelling inside its deadline, overdue only past a rowed deadline without excuse",
		"discharge": "discharge and fulfilment interim: staffing the role for the rowed period or service is fulfilled, removing the role, dissolving the location or a rowed release is discharged, and fulfilled is distinct from discharged; a vacant role filled by appointment prints transferred, distinct from discharged",
		"breach": "breach and default interim: a role holder who is able to staff, has no excuse and does not staff past the rowed deadline prints breached; a vacant role is pending against the fortress appointment obligor, never breached against nobody, and breached is distinct from excused and from overdue",
		"excuse": "excuse and impossibility interim: no visitors or need, incapacity, death, an inaccessible location, and needs or duties that row higher are excuse, printing excused for the period they cover; excused is distinct from no-obligation and from breached",
		"sanction": "sanction and remedy interim: no sanction is recorded in words beyond removing or reassigning the role, or appointing a holder, as the remedy, and no punishment is invented; an excused holder is never sanctioned, and an unstaffed location is remedied against its named appointment obligor",
		"delegation": "delegation and substitution interim: a staffing duty is delegated only to a named substitute performer with standard and deadline rowed, printed transferred to the substitute for that period; the role holder is discharged only as that row states, and a delegation with no substitution row is rejected",
		"transfer": "transfer and inheritance on death, appointment and absence interim: on the holder's death the staffing duty transfers to the fortress appointment pool and then to the successor on appointment, never left on the dead holder and never inherited unless a new assignment rows it; absence prints pending or excused as rowed and retained until reassignment, and observers are the location panel, the role record, visitors and the fortress",
		"conflict": "conflicting duties interim: where burrow, job and need duties conflict with staffing, resolution cites round 35 for which duty wins; an alert burrow or rowed need wins over staffing for its duration and the staff duty prints excused or deferred, never breached, and no losing duty is silently discharged",
		"boundary": "player-versus-simulation boundary interim: founding a location, assigning roles and dissolving it are player acts that create or discharge staff duties only as rowed; the simulation may report staffing, visitors, refusal and death, and it never invents a staff duty, obligor, deadline or sanction or leaves a location unstaffed with no obligor on its own authority",
		"display": "obligation display interim: the panel states the location duty source, obligor, obligee, standard, deadline and fulfilled, pending, overdue, breached, excused, discharged, transferred or no-obligation state"}}
const FORM_ROWS := {
	"duty_source": {
		"template_form": "duty source interim in 70.48 terms: office, promise, debt, contract, mandate, custom or need, office, mandate and contract owners cited never restated, distinct from obligor and obligee",
		"behaviour": "behaviour interim: every duty claim prints its source, a claim with no source row is rejected, no duty source recorded prints in words, and an unknown or unmapped source is never presented as binding"},
	"obligor_obligee": {
		"template_form": "obligor and obligee interim in 70.48 terms: who owes the duty and to whom, distinct from duty source",
		"behaviour": "behaviour interim: every duty prints its obligor and obligee or no obligor or obligee in words, a duty claim with no obligor or obligee row is rejected, and no-obligation is distinct from excused"},
	"performance_standard_deadline": {
		"template_form": "performance standard and deadline interim in 70.48 terms: what performance counts and by when, distinct from discharge and fulfilment",
		"behaviour": "behaviour interim: every duty prints its standard and deadline or no standard or deadline in words, pending is distinct from overdue, and overdue arises only past a rowed deadline without excuse"},
	"discharge_fulfilment": {
		"template_form": "discharge and fulfilment interim in 70.48 terms: the discharge and fulfilment act, distinct from breach and default",
		"behaviour": "behaviour interim: fulfilled, where performance was done, is distinct from discharged, where the duty was released, and from transferred, where a new obligor owes it; a discharge outcome with no rule is rejected"},
	"breach_default": {
		"template_form": "breach and default interim in 70.48 terms: the breach and default definition, distinct from excuse and impossibility",
		"behaviour": "behaviour interim: breached requires performance possible, no excuse and the rowed deadline or notice point passed; breached is distinct from excused, overdue and no-obligation, and a breach outcome with no rule is rejected"},
	"excuse_impossibility": {
		"template_form": "excuse and impossibility interim in 70.48 terms: excuse and impossibility, distinct from breach and default",
		"behaviour": "behaviour interim: an excused duty prints the excuse and the period it covers, excused is distinct from breached and from no-obligation, an excused obligor is never sanctioned, and an excuse outcome with no rule is rejected"},
	"sanction_remedy": {
		"template_form": "sanction and remedy interim in 70.48 terms: sanction and remedy, or no sanction recorded in words, distinct from excuse",
		"behaviour": "behaviour interim: every breach prints its sanction or remedy or no sanction in words, no punishment is invented, an excused obligor is never sanctioned, and a sanction outcome with no rule is rejected"},
	"delegation_substitution": {
		"template_form": "delegation and substitution interim in 70.48 terms: delegation and substitution, distinct from transfer and inheritance",
		"behaviour": "behaviour interim: a delegated duty names its substitute obligor, standard and deadline or is rejected, a delegation with no substitution or transfer row is rejected, and the original obligor is discharged only as rowed"},
	"transfer_inheritance_death_appointment_absence": {
		"template_form": "transfer and inheritance interim in 70.48 terms: transfer and inheritance on death, appointment and absence, distinct from delegation and substitution",
		"behaviour": "behaviour interim: death, appointment and absence each print their own transfer outcome with observers named, transferred is distinct from discharged, no duty is left on a dead obligor, and a transfer outcome with no rule is rejected"},
	"conflicting_duties": {
		"template_form": "conflicting duties interim in 70.48 terms: conflicting-duty resolution citing round 35 for which duty wins, distinct from the player-versus-simulation boundary",
		"behaviour": "behaviour interim: where burrow, job and need duties conflict the rowed resolution citing round 35 names the winning duty, the losing duty prints excused or deferred and is never silently discharged, and a conflicting-duty outcome with no rule is rejected"},
	"player_simulation_boundary": {
		"template_form": "player-versus-simulation boundary interim in 70.48 terms: which acts create, discharge or sanction duties and which the simulation may only report, distinct from conflicting duties",
		"behaviour": "behaviour interim: a player act creating or discharging a duty prints as rowed, the simulation reports performance, excuse and death only within duties already rowed, and it never invents a duty, obligor, deadline or sanction"}}
const UNKNOWN := "unknown and unmapped interim: a duty source, obligor, obligee, standard or deadline that is unmapped prints unknown obligation with the missing fact named, the duty is not binding and no sanction follows until it is known, and unknown is distinct from no-obligation, where the row states no duty bound the citizen, from excused, where a named duty was excused, and from breached, where a named duty was possible and refused; unknown is never presented as binding"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve duty source, obligor, obligee, standard, deadline, discharge, breach, excuse, sanction, delegation, transfer and conflicting-duty state exactly as rowed, or print the recomputation point; no boundary silently creates, discharges, breaches, excuses, sanctions, delegates or transfers a duty, and a deadline passing at a boundary prints overdue only as rowed, never breached by the boundary alone"
const JOINT := "joint obligation interim: joint changes compose row-by-row per surface, form and step, and any interaction between designations, such as 1 death transferring a room duty and a location staff duty or 1 alert creating burrow stay duties that excuse zone and stockpile duties, fires each designation's own transfer, excuse or conflicting-duty ruling, never ordering accident, and 1 stockpile duty is never duplicated by overlapping zones"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a duty, breach, excuse, sanction or transfer claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides obligation state at assignment, creation, fulfilment, deadline expiry, breach, excuse, discharge, delegation, substitution, transfer and inheritance commit, before any sanction or remedy it gates; the surviving record names the designation, duty source, obligor, obligee, standard, deadline, discharge act, breach definition, excuse, sanction or remedy, delegation and substitution, transfer event and observers, conflicting-duty resolution and boundary outcome, so a disputed duty is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"burrow_assignee_sanctioned_leaving_to_eat_excuse_rowed": "repaired",
	"location_unstaffed_no_obligor": "repaired",
	"stockpile_duty_duplicating_across_zones": "repaired",
	"dead_assignee_room_duty_never_transferred": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"fulfilled",
	"pending",
	"overdue",
	"breached",
	"excused",
	"discharged",
	"transferred",
	"no_obligation"]

static func obligation_row(surface: String,
		form: String, step: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.48 obligation tuple for 1 surface
	# crossed with 1 obligation form at 1 step.
	# Host Prompt 16.32 cited, restated none.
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
		behaviour += "; step standing interim: duty source, obligor, obligee, standard, deadline, discharge, breach, excuse, sanction, delegation, transfer and conflicting-duty state stand as rowed while no obligation event occurs, and fulfilled, pending, overdue, breached, excused, discharged, transferred and no-obligation each print as themselves"
	elif step == "on_change":
		behaviour += "; step on change interim: creation, fulfilment, deadline expiry, breach, excuse, discharge, delegation, substitution, transfer and inheritance are rowed change events with named actors, reporters and observers, decided before any sanction or remedy they gate, and a delegated or transferred duty binds its new obligor only as rowed"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve source, obligor, obligee, standard and deadline exactly as rowed or print the recomputation point, and never silently create, discharge, breach, excuse, sanction, delegate or transfer a duty at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_identity": str(s["identity"]),
		"standing": standing,
		"obligation_form": str(f["template_form"]),
		"duty_source": str(s["source"]),
		"obligor_obligee": str(s["obligor"]),
		"performance_standard_deadline": str(s["standard"]),
		"discharge_fulfilment": str(s["discharge"]),
		"breach_default": str(s["breach"]),
		"excuse_impossibility": str(s["excuse"]),
		"sanction_remedy": str(s["sanction"]),
		"delegation_substitution": str(s["delegation"]),
		"transfer_inheritance_death_appointment_absence": str(s["transfer"]),
		"conflicting_duties": str(s["conflict"]),
		"player_simulation_boundary": str(s["boundary"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_obligation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed obligation shows no invented obligor, deadline or sanction, where a row grants no surface no surface prints in words, and no surface presents interim as classic, fulfilled as discharged, pending as overdue, breached as excused, transferred as discharged, no-obligation as excused, or unknown or unmapped obligation as binding",
		"template_cited": "70.48",
		"host_cited": "16.32",
		"parallel_registers_cited": "140.33 and 444.30 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# fulfilled, pending, overdue, breached,
	# excused, discharged, transferred and
	# no-obligation cases for rooms, zones,
	# stockpiles, burrows and locations,
	# saved, loaded, transformed and
	# transferred where rowed as negative
	# controls, never a single undisturbed
	# fulfilled case alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged fulfilled, pending, overdue, breached, excused, discharged, transferred and no-obligation rooms, zones, stockpiles, burrows and locations taken through assignment, performance, deadline expiry, breach, excuse, discharge, delegation, substitution, transfer, death, appointment, absence, save, load, transform and transfer where rowed, with each variant as a negative control for the others",
			"negative_assertions": [
				"a burrow assignee is sanctioned for leaving to eat where excuse was rowed",
				"a location is unstaffed with no obligor, or a vacant role is breached against nobody",
				"a stockpile duty duplicates across overlapping zones or is charged twice",
				"a dead assignee's room duty is never transferred, or any duty is left on a dead obligor",
				"fulfilled collapses with discharged, pending with overdue, breached with excused, transferred with discharged, or no-obligation with excused without a row",
				"a duty claim has no source, obligor or obligee row, or an unknown or unmapped obligation is presented as binding",
				"a delegation has no substitution or transfer row, or a delegated duty binds a substitute who was never rowed",
				"conflicting-duty, excuse or sanction outcomes are unruled, or an excused obligor is sanctioned",
				"rival vocabulary against 70.48, host 16.32 restated, a row lacks 70.48 fields, or an interim obligation rule is presented as classic",
				"the simulation invents a duty, obligor, deadline or sanction, or a boundary silently creates, discharges, breaches or transfers a duty"],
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
				var standing := str(obligation_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var source_rows := 0
	var obligor_rows := 0
	var standard_rows := 0
	var discharge_rows := 0
	var breach_rows := 0
	var excuse_rows := 0
	var sanction_rows := 0
	var delegation_rows := 0
	var transfer_rows := 0
	var conflict_rows := 0
	var boundary_rows := 0
	for standing in counts:
		var n := int(counts[standing])
		if standing.begins_with("source_"):
			source_rows += n
		elif standing.begins_with("obligor_"):
			obligor_rows += n
		elif standing.begins_with("standard_"):
			standard_rows += n
		elif standing.begins_with("discharge_"):
			discharge_rows += n
		elif standing.begins_with("breach_"):
			breach_rows += n
		elif standing.begins_with("excuse_"):
			excuse_rows += n
		elif standing.begins_with("sanction_"):
			sanction_rows += n
		elif standing.begins_with("delegation_"):
			delegation_rows += n
		elif standing.begins_with("transfer_"):
			transfer_rows += n
		elif standing.begins_with("conflict_"):
			conflict_rows += n
		elif standing.begins_with("boundary_"):
			boundary_rows += n
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() \
			* STEPS.size(),
		"source_rows": source_rows,
		"obligor_rows": obligor_rows,
		"standard_rows": standard_rows,
		"discharge_rows": discharge_rows,
		"breach_rows": breach_rows,
		"excuse_rows": excuse_rows,
		"sanction_rows": sanction_rows,
		"delegation_rows": delegation_rows,
		"transfer_rows": transfer_rows,
		"conflict_rows": conflict_rows,
		"boundary_rows": boundary_rows,
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 11 \
			or int(c["steps"]) != 3 \
			or int(c["rows"]) != 165 \
			or int(c["source_rows"]) != 15 \
			or int(c["obligor_rows"]) != 15 \
			or int(c["standard_rows"]) != 15 \
			or int(c["discharge_rows"]) != 15 \
			or int(c["breach_rows"]) != 15 \
			or int(c["excuse_rows"]) != 15 \
			or int(c["sanction_rows"]) != 15 \
			or int(c["delegation_rows"]) != 15 \
			or int(c["transfer_rows"]) != 15 \
			or int(c["conflict_rows"]) != 15 \
			or int(c["boundary_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		errs.append("census " + str(c))
	# Every row prints the full 70.48 tuple:
	# identity, duty source, obligor/obligee,
	# standard/deadline, discharge, breach,
	# excuse, sanction, delegation, transfer,
	# conflicting duties, boundary,
	# computer/timing/record, boundary
	# persistence, unknown obligation,
	# citations exact.
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := obligation_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["obligation_form"]).is_empty() \
						or not str(r["duty_source"]).contains("duty source interim") \
						or not str(r["obligor_obligee"]).contains("obligor") \
						or not str(r["obligor_obligee"]).contains("obligee") \
						or not str(r["performance_standard_deadline"]).contains("deadline") \
						or not str(r["discharge_fulfilment"]).contains("fulfilled is distinct from discharged") \
						or not str(r["breach_default"]).contains("breached is distinct from excused") \
						or not str(r["excuse_impossibility"]).contains("excused is distinct from no-obligation") \
						or not str(r["sanction_remedy"]).contains("no sanction is recorded in words") \
						or not str(r["sanction_remedy"]).contains("never sanctioned") \
						or not str(r["delegation_substitution"]).contains("substitut") \
						or not str(r["transfer_inheritance_death_appointment_absence"]).contains("death") \
						or not str(r["transfer_inheritance_death_appointment_absence"]).contains("appointment") \
						or not str(r["transfer_inheritance_death_appointment_absence"]).contains("absence") \
						or not str(r["conflicting_duties"]).contains("round 35") \
						or not str(r["player_simulation_boundary"]).contains("player acts") \
						or not str(r["player_simulation_boundary"]).contains("never invents") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never presented as binding") \
						or not str(r["joint_obligation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented obligor, deadline or sanction") \
						or str(r["template_cited"]) != "70.48" \
						or str(r["host_cited"]) != "16.32" \
						or str(r["parallel_registers_cited"]) != "140.33 and 444.30 by label only" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	# Samples: dead assignee room duty
	# transfers, stockpile duty never
	# duplicates across zones, burrow excuse
	# for leaving to eat never sanctioned,
	# unstaffed location always has an
	# obligor, boundary never breaches.
	var room := obligation_row("rooms",
		"transfer_inheritance_death_appointment_absence", "standing")
	if str(room["standing"]) != "transfer_rooms" \
			or not str(room["transfer_inheritance_death_appointment_absence"]).contains("never left on the dead assignee") \
			or not str(room["duty_source"]).contains("duty to occupy") \
			or not str(room["delegation_substitution"]).contains("occupancy is personal"):
		errs.append("room transfer")
	var zone := obligation_row("zones",
		"conflicting_duties", "on_change")
	if not str(zone["conflicting_duties"]).contains("round 35") \
			or not str(zone["transfer_inheritance_death_appointment_absence"]).contains("never left on the dead citizen"):
		errs.append("zone conflict")
	var stockpile := obligation_row("stockpiles",
		"duty_source", "standing")
	if not str(stockpile["duty_source"]).contains("never duplicates across zones") \
			or not str(stockpile["obligor_obligee"]).contains("exactly 1 obligor") \
			or not str(stockpile["performance_standard_deadline"]).contains("full pile makes the standard impossible"):
		errs.append("stockpile single duty")
	var burrow := obligation_row("burrows",
		"excuse_impossibility", "standing")
	if not str(burrow["excuse_impossibility"]).contains("leaving to eat") \
			or not str(burrow["sanction_remedy"]).contains("left to eat where excuse was rowed, is never sanctioned") \
			or not str(burrow["breach_default"]).contains("leaving under a rowed excuse is excused, never breached"):
		errs.append("burrow eat excuse")
	var location := obligation_row(
		"location_designation", "obligor_obligee",
		"standing")
	if not str(location["obligor_obligee"]).contains("never unstaffed with no obligor") \
			or not str(location["breach_default"]).contains("never breached against nobody") \
			or not str(location["standard"] if location.has("standard") else location["performance_standard_deadline"]).contains("staffing the tavern, temple or library"):
		errs.append("location obligor")
	var boundary := obligation_row("burrows",
		"excuse_impossibility", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently create, discharge, breach, excuse, sanction, delegate or transfer"):
		errs.append("boundary duty")
	if str(obligation_row("nope", "duty_source", "standing")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(obligation_row("rooms", "nope", "standing")["standing"]) \
			!= "rejected_unknown_form" \
			or str(obligation_row("rooms", "duty_source", "nope")["standing"]) \
			!= "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 4:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
