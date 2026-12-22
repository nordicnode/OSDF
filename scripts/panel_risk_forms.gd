class_name PanelRiskForms
extends RefCounted

## Prompt 16.34 sole owner: panel risk forms
## -- unsafe-designation exposure for
## occupants and stores, occupancy windows,
## mitigation and residual risk, the risk
## layer only. Distinct file and class
## PanelRiskForms from Prompt 15.32
## LookPanelRiskForms
## (look_panel_risk_forms.gd), Prompt 1.18
## core risk record (core_risk_record.gd),
## Prompt 2.26 tile risk forms
## (tile_risk_forms.gd), Prompt 12.75
## CombatRisk (combat_risk.gd), Prompt
## 13.37 ReportRiskForms
## (report_risk_forms.gd), Prompt 14.60
## SchedulerRiskForms
## (scheduler_risk_forms.gd), Prompt 16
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
## (panel_topology_forms.gd), Prompt 16.32
## PanelAuthorityForms
## (panel_authority_forms.gd) and Prompt
## 16.33 PanelObligationForms
## (panel_obligation_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## designated-area risk-form owner existed.
##
## Cited never restated: host Prompt 16.33
## exactly as the spec states for 16.34, the
## single risk record template 70.49 (hazard
## source, exposed party and asset, exposure
## window and pathway with round 51 topology
## cited for the pathway, probability and
## likelihood basis with round 38 randomness
## for the draw and round 36 measurement for
## what any number means and no invented
## classic risk numbers, severity and
## consequence, detectability and warning
## with round 40 knowledge cited, mitigation
## and prevention with round 53 obligation
## for who must mitigate and round 52
## authority for who may accept or forbid
## cited, residual risk, acceptance and
## tolerance, transfer and sharing, realised-
## harm recording with round 42 causality and
## round 47 failure cited, exposure boundary
## round 45, candidate selection round 50,
## persistence across save, load, retire,
## transform, transfer and mode transfer,
## unknown and unmapped risk representation,
## VERIFY status per row), subordinate
## registers 140.34 and 444.31 by label only,
## and fixture contract 6.14. This insert
## mints no rival risk vocabulary and prints
## only its own rows instantiating the 70.49
## template; built before 70.49 lands, its
## rows print labelled interim and the build
## reports PARTIAL naming 70.49. Hazard,
## exposure, window, warning, mitigation,
## residual, acceptance, transfer and
## realised-harm rules below are interim and
## project-chosen where unpinned, printed
## with identities so the Check can stage
## exposed, unexposed, mitigated, residual,
## accepted, realised, averted and no-risk
## cases concretely.
##
## No faithful quirk -- an occupant gathered
## into danger by their own zone, a burrow
## designated over the hazard it was meant to
## exclude, hazardous stockpile adjacency
## with no warning row, or realised harm
## inside a refuge recorded as though the
## refuge had held -- is silently preserved
## or fixed; each of the exactly 4 hazards is
## ruled repaired interim below, labelled
## interim, project-chosen and non-classic,
## and no 5th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-54.22-16-34-risk (owner Prompt
## 16.34, type EVIDENCE, deadline before
## consumers rely on this insert): classic
## 0.47.05 hazard source, exposed party and
## asset, exposure window and pathway,
## probability basis, severity, warning,
## mitigation, residual risk, acceptance,
## transfer and realised-harm recording for
## every row below are unpinned, no
## remembered classic behaviour and no
## invented classic risk numbers are baked
## in, every interim row is interim,
## project-chosen and non-classic, and while
## the row is open this prompt and its
## consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live
## panel system.

const PROMPT_OWNER := "16.34"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-54.22-16-34-risk"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with risk forms at 3
# steps interim. Standing, on change and
# across a boundary are 3 distinct rows,
# never merged, and no row inherits another
# row's fields.
const SURFACES: Array[String] = [
	"rooms", "zones", "stockpiles", "burrows", "location_designation"]
const FORMS: Array[String] = [
	"hazard_source",
	"exposed_party_asset",
	"exposure_window_pathway",
	"probability_likelihood_basis",
	"severity_consequence",
	"detectability_warning",
	"mitigation_prevention",
	"residual_risk",
	"risk_acceptance_tolerance",
	"transfer_sharing",
	"realised_harm_recording"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
# Standing per surface and form interim.
# No combination is impossible: every
# designated area has a hazard source or
# none recorded in words, an exposed party
# and stored asset or none recorded in
# words, an exposure window and pathway or
# none recorded in words, and probability,
# severity, warning, mitigation, residual,
# acceptance, transfer and realised-harm
# rules, so all 165 rows print a ruling and
# none borrows another surface's.
const MATRIX := {
	"rooms": {
		"hazard_source": "hazard_rooms",
		"exposed_party_asset": "exposed_rooms",
		"exposure_window_pathway": "window_rooms",
		"probability_likelihood_basis": "probability_rooms",
		"severity_consequence": "severity_rooms",
		"detectability_warning": "warning_rooms",
		"mitigation_prevention": "mitigation_rooms",
		"residual_risk": "residual_rooms",
		"risk_acceptance_tolerance": "acceptance_rooms",
		"transfer_sharing": "transfer_rooms",
		"realised_harm_recording": "realised_rooms"},
	"zones": {
		"hazard_source": "hazard_zones",
		"exposed_party_asset": "exposed_zones",
		"exposure_window_pathway": "window_zones",
		"probability_likelihood_basis": "probability_zones",
		"severity_consequence": "severity_zones",
		"detectability_warning": "warning_zones",
		"mitigation_prevention": "mitigation_zones",
		"residual_risk": "residual_zones",
		"risk_acceptance_tolerance": "acceptance_zones",
		"transfer_sharing": "transfer_zones",
		"realised_harm_recording": "realised_zones"},
	"stockpiles": {
		"hazard_source": "hazard_stockpiles",
		"exposed_party_asset": "exposed_stockpiles",
		"exposure_window_pathway": "window_stockpiles",
		"probability_likelihood_basis": "probability_stockpiles",
		"severity_consequence": "severity_stockpiles",
		"detectability_warning": "warning_stockpiles",
		"mitigation_prevention": "mitigation_stockpiles",
		"residual_risk": "residual_stockpiles",
		"risk_acceptance_tolerance": "acceptance_stockpiles",
		"transfer_sharing": "transfer_stockpiles",
		"realised_harm_recording": "realised_stockpiles"},
	"burrows": {
		"hazard_source": "hazard_burrows",
		"exposed_party_asset": "exposed_burrows",
		"exposure_window_pathway": "window_burrows",
		"probability_likelihood_basis": "probability_burrows",
		"severity_consequence": "severity_burrows",
		"detectability_warning": "warning_burrows",
		"mitigation_prevention": "mitigation_burrows",
		"residual_risk": "residual_burrows",
		"risk_acceptance_tolerance": "acceptance_burrows",
		"transfer_sharing": "transfer_burrows",
		"realised_harm_recording": "realised_burrows"},
	"location_designation": {
		"hazard_source": "hazard_location",
		"exposed_party_asset": "exposed_location",
		"exposure_window_pathway": "window_location",
		"probability_likelihood_basis": "probability_location",
		"severity_consequence": "severity_location",
		"detectability_warning": "warning_location",
		"mitigation_prevention": "mitigation_location",
		"residual_risk": "residual_location",
		"risk_acceptance_tolerance": "acceptance_location",
		"transfer_sharing": "transfer_location",
		"realised_harm_recording": "realised_location"}}
const SURFACE_ROWS := {
	"rooms": {
		"identity": "risk identity interim: 1 room by room, assigned-owner, occupant and stored-asset identity, with the designation and its contents and adjacency named on the row",
		"hazard": "hazard source interim: a room hazard is rowed from its designation, contents and adjacency, such as a hazardous content, an unsafe neighbouring designation or a hazard pathway into the room, each named on the row; a room with no rowed hazard prints no hazard source in words and no-risk, never an invented hazard",
		"exposed": "exposed party and stored asset interim: the assigned occupant and any citizen rowed to enter are the exposed party, and furniture and stored assets rowed in the room are the exposed stored asset; citizens with no occupancy or entry row print unexposed, distinct from no-risk where no hazard is rowed at all",
		"window": "exposure window and pathway interim: exposure runs over the occupancy window while the assignment stands and the occupant is present, sleeping or rowed to enter, and while a stored asset remains in the room, by the pathway round 51 topology cites and never restated here; the window opens at designation or assignment and closes at unassignment, removal or the hazard ending, each printed",
		"probability": "probability and likelihood basis interim: no probability basis is recorded in words unless a row names its basis, citing round 38 randomness for any draw and round 36 measurement for what any number means; no invented classic risk numbers are printed, and an unbased likelihood prints unknown, never safe",
		"severity": "severity and consequence interim: severity prints the rowed consequence for the exposed occupant and stored asset in words, or no severity in words where no consequence is rowed; severity is distinct from probability, so a severe but unbased risk is never printed as unlikely and therefore safe",
		"warning": "detectability and warning interim: a rowed room hazard prints its warning on the room row before the designation or assignment taking effect where the hazard is detectable, citing round 40 knowledge for who can know it; a warning withheld prints warning withheld with the reason rowed, never silence presented as safety",
		"mitigation": "mitigation and prevention interim: rowed mitigation is removing the hazardous content, separating the adjacency, relocating the occupant or stored asset, or unassigning the room, with round 53 obligation cited for who must mitigate and round 52 authority cited for who may forbid the designation; mitigated is distinct from exposed, where no mitigation is rowed, and from residual, where risk remains after mitigation",
		"residual": "residual risk interim: after rowed mitigation any remaining exposure prints residual risk with its window and pathway, distinct from accepted where a named bearer accepts that residual, and from mitigated where the mitigation itself is recorded; no residual risk prints in words only where mitigation ends the exposure",
		"acceptance": "risk acceptance and tolerance interim: residual room risk is accepted only by a named bearer within a rowed tolerance, citing round 52 authority for who may accept; acceptance beyond tolerance is refused and printed, and accepted is distinct from residual, which may stand unaccepted",
		"transfer": "transfer and sharing interim: room risk transfers or is shared only to a named new bearer, such as a successor occupant or the fortress, as rowed, and a transfer to an unnamed party is rejected; transferred risk binds its new bearer only as rowed and the original exposure window is not silently extended",
		"realised": "realised-harm recording interim: harm to the occupant or stored asset inside the room is recorded as realised harm against this exposure row, citing round 42 causality and round 47 failure, with the hazard, window and mitigation state at the time; realised is distinct from averted, where rowed mitigation prevented the harm, and harm is never recorded against the wrong exposure",
		"display": "risk display interim: the panel states the room hazard source, exposed party and stored asset, exposure window, warning, mitigation, residual risk and exposed, unexposed, mitigated, residual, accepted, realised, averted or no-risk state"},
	"zones": {
		"identity": "risk identity interim: 1 zone by zone, gathered-citizen, occupant and stored-asset identity, with the gathering, dumping or meeting designation named on the row",
		"hazard": "hazard source interim: a zone hazard is rowed from what the zone gathers into danger, including a gathering, dumping or meeting zone designated over or beside a hazard, each named on the row; a zone with no rowed hazard prints no hazard source in words and no-risk, and an occupant gathered into danger by their own zone is a repaired hazard, never silently preserved",
		"exposed": "exposed party and stored asset interim: citizens the zone gathers, and any stored asset rowed to be dumped, stored or used there, are the exposed party and stored asset; citizens the zone does not gather print unexposed, and a gathered citizen is never printed unexposed merely because the gathering was their own zone",
		"window": "exposure window and pathway interim: exposure runs over the occupancy window while the zone designation stands and gathering, dumping or meeting draws the exposed party or stored asset in, including travelling to the zone, by the pathway round 51 topology cites; the window opens before designation takes effect for warning purposes and closes at zone removal or the hazard ending",
		"probability": "probability and likelihood basis interim: no probability basis is recorded in words unless a row names its basis, citing round 38 randomness for any draw and round 36 measurement for what any number means; no invented classic risk numbers are printed for how often a zone gathers anyone into danger",
		"severity": "severity and consequence interim: severity prints the rowed consequence for the gathered party and stored asset in words, or no severity in words where none is rowed; gathering more citizens changes the exposed party row, never silently the severity row",
		"warning": "detectability and warning interim: where a zone would gather an occupant into danger the warning prints before the designation taking effect, naming the hazard and who would be gathered, citing round 40 knowledge; a zone designation with a rowed hazard and no warning row is rejected interim, and warning withheld prints in words with its reason",
		"mitigation": "mitigation and prevention interim: rowed mitigation is moving or shrinking the zone, excluding the hazard tiles, suspending gathering, dumping or meeting, or removing the hazard, citing round 53 obligation for who must mitigate and round 52 authority for who may forbid the designation; mitigated is distinct from residual risk remaining after mitigation",
		"residual": "residual risk interim: after rowed mitigation any remaining gathering exposure prints residual risk with its window, distinct from accepted where a named bearer accepts it; a zone still gathering into danger prints exposed or residual, never no-risk",
		"acceptance": "risk acceptance and tolerance interim: residual zone risk is accepted only by a named bearer within a rowed tolerance, citing round 52 authority; a gathered occupant never accepts risk merely by being gathered, and acceptance beyond tolerance is refused and printed",
		"transfer": "transfer and sharing interim: zone risk transfers or is shared only to a named new bearer as rowed, such as a replacement gathering zone naming who it gathers; a transfer to an unnamed party is rejected and sharing never silently widens the exposed party",
		"realised": "realised-harm recording interim: harm to a citizen or stored asset gathered by the zone is recorded as realised harm against this exposure row, citing round 42 causality and round 47 failure, never as though the zone had been safe; realised is distinct from averted, where rowed mitigation prevented the gathering or the harm",
		"display": "risk display interim: the panel states the zone hazard source, exposed party and stored asset, exposure window, warning before designation takes effect, mitigation, residual risk and exposed, unexposed, mitigated, residual, accepted, realised, averted or no-risk state"},
	"stockpiles": {
		"hazard": "hazard source interim: a stockpile hazard is rowed from hazardous adjacency, incompatible contents or unsafe placement, each named on the row; hazardous stockpile adjacency with no warning row is a repaired hazard, and a stockpile with no rowed hazard prints no hazard source in words and no-risk",
		"identity": "risk identity interim: 1 stockpile by stockpile, hauler, stored-item and adjacent-designation identity, with its accepted contents and placement named on the row",
		"exposed": "exposed party and stored asset interim: stored assets in the stockpile and haulers rowed to stock or empty it are the exposed stored asset and exposed party; citizens with no hauling row and assets stored elsewhere print unexposed, distinct from no-risk",
		"window": "exposure window and pathway interim: exposure runs over the occupancy window while the stored asset remains in the stockpile and while a hauler is rowed to enter, including the hauling pathway round 51 topology cites; the window opens at designation or first stocking and closes at removal, emptying or the adjacency ending",
		"probability": "probability and likelihood basis interim: no probability basis is recorded in words unless a row names its basis, citing round 38 randomness for any draw and round 36 measurement for what any number means; no invented classic risk numbers are printed for adjacency or incompatibility",
		"severity": "severity and consequence interim: severity prints the rowed consequence for the stored asset and hauler in words, or no severity in words where none is rowed; incompatible contents severity is never merged with adjacency severity without a row",
		"warning": "detectability and warning interim: hazardous adjacency, incompatible contents or unsafe placement each print a warning row before stocking takes effect where detectable, citing round 40 knowledge; hazardous stockpile adjacency with no warning row is rejected interim and repaired, and warning withheld prints in words with its reason, never silence as safety",
		"mitigation": "mitigation and prevention interim: rowed mitigation is separation from the hazard, relocation of the stockpile or the stored asset, rejecting incompatible contents, or forbidding hauling until separated, citing round 53 obligation for who must mitigate and round 52 authority for who may forbid; mitigated is distinct from residual",
		"residual": "residual risk interim: after separation or relocation any remaining adjacency or contents exposure prints residual risk, distinct from accepted where a named bearer accepts it; a stockpile still beside the hazard prints exposed or residual, never no-risk",
		"acceptance": "risk acceptance and tolerance interim: residual stockpile risk is accepted only by a named bearer within a rowed tolerance, citing round 52 authority; a hauler never accepts adjacency risk merely by being assigned the job, and acceptance beyond tolerance is refused and printed",
		"transfer": "transfer and sharing interim: stockpile risk transfers or is shared only to a named new bearer or a named replacement stockpile as rowed; a transfer to an unnamed party is rejected and moving 1 stored asset never silently transfers the whole stockpile exposure",
		"realised": "realised-harm recording interim: harm to a stored asset or hauler from the adjacency, contents or placement is recorded as realised harm against this exposure row, citing round 42 causality and round 47 failure; realised is distinct from averted, where separation or relocation prevented it, and never recorded against the wrong exposure",
		"display": "risk display interim: the panel states the stockpile hazard source, exposed party and stored asset, exposure window, warning, mitigation, residual risk and exposed, unexposed, mitigated, residual, accepted, realised, averted or no-risk state"},
	"burrows": {
		"identity": "risk identity interim: 1 burrow by burrow, assigned-citizen and refuge identity, with the hazard it was meant to exclude named on the row",
		"hazard": "hazard source interim: a burrow hazard is rowed from the hazard the burrow was meant to exclude and from any hazard inside its designated tiles; a burrow designated over the hazard it was meant to exclude does not exclude it, prints exposed, and is a repaired hazard, while a burrow with no rowed hazard prints no hazard source in words",
		"exposed": "exposed party and stored asset interim: assigned citizens travelling to and staying in the burrow are the exposed party, and stored assets rowed inside it are the exposed stored asset; unassigned citizens print unexposed to this burrow row, and assignees inside a burrow over its hazard are exposed, never printed safe by the refuge name alone",
		"window": "exposure window and pathway interim: exposure runs over the occupancy window from assignment, through travelling to the burrow by the pathway round 51 topology cites, while staying inside it, and until the alert or assignment ends; a burrow merely names a refuge unless its tiles actually exclude the hazard as rowed, and that distinction prints on the row",
		"probability": "probability and likelihood basis interim: no probability basis is recorded in words unless a row names its basis, citing round 38 randomness for any draw and round 36 measurement for what any number means; no invented classic risk numbers are printed for refuge safety",
		"severity": "severity and consequence interim: severity prints the rowed consequence for assignees and stored assets in words, or no severity in words where none is rowed; severity inside the refuge is never reduced merely because the area is designated a burrow",
		"warning": "detectability and warning interim: a burrow over its hazard, or a travel pathway through the hazard, prints its warning before the assignment taking effect where detectable, citing round 40 knowledge; warning withheld prints in words with its reason, and no warning row never prints as the refuge holding",
		"mitigation": "mitigation and prevention interim: rowed mitigation is redrawing the burrow to exclude the hazard tiles, moving the refuge, clearing the hazard, or routing travel around it, citing round 53 obligation for who must mitigate and round 52 authority for who may forbid the designation; mitigated is distinct from residual risk remaining inside or on the way to the refuge",
		"residual": "residual risk interim: after redrawing or moving the refuge any remaining travel or inside exposure prints residual risk, distinct from accepted where a named bearer accepts it; a burrow still over its hazard prints exposed or residual, never averted or no-risk",
		"acceptance": "risk acceptance and tolerance interim: residual burrow risk is accepted only by a named bearer within a rowed tolerance, citing round 52 authority; an assignee never accepts refuge risk merely by assignment, and acceptance beyond tolerance is refused and printed",
		"transfer": "transfer and sharing interim: burrow risk transfers or is shared only to a named replacement refuge or named new bearer as rowed, with its own window and pathway; a transfer to an unnamed party is rejected and the old refuge exposure is not silently carried into the new one",
		"realised": "realised-harm recording interim: realised harm inside a designated refuge is recorded as realised harm against this exposure row and the refuge did not hold, citing round 42 causality and round 47 failure, never recorded as though the refuge had held; realised is distinct from averted, where exclusion or mitigation prevented the harm",
		"display": "risk display interim: the panel states the burrow hazard source, exposed party and stored asset, exposure window including travel, warning, mitigation, residual risk and exposed, unexposed, mitigated, residual, accepted, realised, averted or no-risk state"},
	"location_designation": {
		"identity": "risk identity interim: 1 location by location, role-holder, staff, visitor and stored-asset identity, with the tavern, temple or library designation named on the row",
		"hazard": "hazard source interim: a location hazard is rowed from its designation, contents and adjacency gathering staff and visitors, each named on the row; a location with no rowed hazard prints no hazard source in words and no-risk, never an invented hazard",
		"exposed": "exposed party and stored asset interim: role holders, staff and visitors rowed to attend are the exposed party, and stored assets rowed in the location are the exposed stored asset; citizens with no attendance row print unexposed, distinct from no-risk",
		"window": "exposure window and pathway interim: exposure runs over the occupancy window while the location is open, staffed or rowed to gather visitors, including travelling to it by the pathway round 51 topology cites; the window opens at founding or opening and closes at closing, dissolution or the hazard ending",
		"probability": "probability and likelihood basis interim: no probability basis is recorded in words unless a row names its basis, citing round 38 randomness for any draw and round 36 measurement for what any number means; no invented classic risk numbers are printed for attendance exposure",
		"severity": "severity and consequence interim: severity prints the rowed consequence for staff, visitors and stored assets in words, or no severity in words where none is rowed; severity is distinct from how many visitors are gathered, which changes the exposed party row",
		"warning": "detectability and warning interim: a rowed location hazard prints its warning before founding, opening or gathering takes effect where detectable, citing round 40 knowledge; warning withheld prints in words with its reason, never silence presented as safety",
		"mitigation": "mitigation and prevention interim: rowed mitigation is closing or relocating the location, separating the adjacency, removing hazardous contents, or suspending gathering, citing round 53 obligation for who must mitigate and round 52 authority for who may forbid; mitigated is distinct from residual",
		"residual": "residual risk interim: after rowed mitigation any remaining staff, visitor or stored-asset exposure prints residual risk, distinct from accepted where a named bearer accepts it; a location still gathering into danger prints exposed or residual, never no-risk",
		"acceptance": "risk acceptance and tolerance interim: residual location risk is accepted only by a named bearer within a rowed tolerance, citing round 52 authority; a visitor never accepts risk merely by attending, and acceptance beyond tolerance is refused and printed",
		"transfer": "transfer and sharing interim: location risk transfers or is shared only to a named new bearer or named replacement location as rowed; a transfer to an unnamed party is rejected and sharing never silently widens the exposed party",
		"realised": "realised-harm recording interim: harm to staff, a visitor or a stored asset at the location is recorded as realised harm against this exposure row, citing round 42 causality and round 47 failure; realised is distinct from averted, where closing, separation or relocation prevented it",
		"display": "risk display interim: the panel states the location hazard source, exposed party and stored asset, exposure window, warning, mitigation, residual risk and exposed, unexposed, mitigated, residual, accepted, realised, averted or no-risk state"}}
const FORM_ROWS := {
	"hazard_source": {
		"template_form": "hazard source interim in 70.49 terms: what the hazard is and where it comes from, distinct from exposed party and asset",
		"behaviour": "behaviour interim: every risk claim prints its hazard source, a claim with no hazard row is rejected, no hazard source prints in words with no-risk, and a no-risk variant carrying a hazard is rejected"},
	"exposed_party_asset": {
		"template_form": "exposed party and asset interim in 70.49 terms: who and what is exposed, distinct from hazard source",
		"behaviour": "behaviour interim: every risk row prints its exposed party and stored asset or no exposed party or asset in words, exposed is distinct from unexposed and from no-risk, and an exposed party harmed or spared contrary to the row is rejected"},
	"exposure_window_pathway": {
		"template_form": "exposure window and pathway interim in 70.49 terms: when exposure runs and by what pathway, round 51 topology cited for the pathway and never restated, distinct from probability",
		"behaviour": "behaviour interim: every exposure prints its occupancy window and pathway or no exposure window or pathway in words, a hazard realised with no prior exposure row is rejected, and travel to a refuge or gathering zone is inside the window where rowed"},
	"probability_likelihood_basis": {
		"template_form": "probability and likelihood basis interim in 70.49 terms: the basis for any likelihood, round 38 randomness for the draw and round 36 measurement for what any number means, distinct from severity",
		"behaviour": "behaviour interim: no probability basis prints in words where none is rowed, no invented classic risk numbers are printed, and an unbased likelihood is unknown, never presented as safe"},
	"severity_consequence": {
		"template_form": "severity and consequence interim in 70.49 terms: what harm would follow, distinct from probability and likelihood basis",
		"behaviour": "behaviour interim: every hazard prints its severity or no severity in words, and severity never collapses with probability into an invented risk number"},
	"detectability_warning": {
		"template_form": "detectability and warning interim in 70.49 terms: whether the hazard can be detected and what warning is rowed, round 40 knowledge cited, distinct from mitigation",
		"behaviour": "behaviour interim: warning granted or withheld prints as rowed with its reason, a warning outcome contrary to the row is rejected, hazardous adjacency with no warning row is repaired, and no warning never prints as safe"},
	"mitigation_prevention": {
		"template_form": "mitigation and prevention interim in 70.49 terms: what prevents or reduces exposure, round 53 obligation for who must mitigate and round 52 authority for who may accept or forbid cited, distinct from residual risk",
		"behaviour": "behaviour interim: mitigation applied or omitted prints as rowed, a hazard averted with no mitigation row is rejected, mitigated is distinct from exposed and from residual, and an omitted mitigation never prints as averted"},
	"residual_risk": {
		"template_form": "residual risk interim in 70.49 terms: risk remaining after mitigation, distinct from acceptance and tolerance",
		"behaviour": "behaviour interim: residual risk prints its window, pathway and bearer or no residual risk in words where mitigation ends exposure, and residual is distinct from mitigated and from accepted"},
	"risk_acceptance_tolerance": {
		"template_form": "risk acceptance and tolerance interim in 70.49 terms: who accepts residual risk and within what tolerance, round 52 authority cited, distinct from residual risk",
		"behaviour": "behaviour interim: acceptance prints its named bearer and tolerance or no acceptance in words, residual or accepted risk enforced beyond tolerance is rejected, and accepted is distinct from residual"},
	"transfer_sharing": {
		"template_form": "transfer and sharing interim in 70.49 terms: moving or sharing risk to a named bearer, distinct from acceptance",
		"behaviour": "behaviour interim: transferred or shared risk names its new bearer and binds them only as rowed, a transfer to an unnamed party is rejected, and no transfer or sharing prints in words where none is rowed"},
	"realised_harm_recording": {
		"template_form": "realised-harm recording interim in 70.49 terms: how realised harm is recorded against its exposure, round 42 causality and round 47 failure cited, distinct from transfer and sharing",
		"behaviour": "behaviour interim: realised harm prints against the exposure row that governed it or no realised-harm recording in words where no harm is rowed, realised is distinct from averted, and realised harm unrecorded or against the wrong exposure is rejected"}}
const UNKNOWN := "unknown and unmapped interim: a hazard source, exposed party, stored asset, exposure window, pathway, probability basis or severity that is unmapped prints unknown risk with the missing fact named, and unknown is distinct from no-risk, where the row states no hazard, from unexposed, where a named party is outside a named exposure, and from averted, where rowed mitigation prevented a named hazard; unknown or unmapped risk is never shown as safe and gets no invented hazard, warning, mitigation or tolerance"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve hazard source, exposed party and asset, exposure window and pathway, probability basis, severity, warning, mitigation, residual risk, acceptance and tolerance, transfer and sharing and realised-harm state exactly as rowed, or print the recomputation point; no boundary silently creates, ends, mitigates, accepts, transfers or realises a risk, and harm at a boundary records against its prior exposure row"
const JOINT := "joint risk interim: joint changes compose row-by-row per surface, form and step, and any interaction between designations, such as 1 zone gathering citizens into a stockpile adjacency hazard or 1 burrow refuge overlapping a location gathering, fires each designation's own exposure, warning, mitigation and residual ruling, never ordering accident, and no designation's mitigation silently mitigates another's exposure"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a hazard, exposure, warning, mitigation, residual, acceptance or realised-harm claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides risk state at designation, assignment, exposure opening, warning issued or withheld, mitigation applied or omitted, acceptance granted or refused, transfer or sharing, hazard realised or averted and realised harm recorded commit, before any gathering, stocking, refuge or attendance act it gates; the surviving record names the designation, hazard source, exposed party and stored asset, exposure window and pathway, probability basis, severity, warning, mitigation, residual risk, acceptance and tolerance, transfer bearer, realised-harm outcome, observers and boundary outcome, so a disputed exposure is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"occupant_gathered_into_danger_by_own_zone": "repaired",
	"burrow_designated_over_hazard_meant_to_exclude": "repaired",
	"hazardous_stockpile_adjacency_no_warning_row": "repaired",
	"realised_harm_in_refuge_recorded_refuge_held": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"exposed",
	"unexposed",
	"mitigated",
	"residual",
	"accepted",
	"realised",
	"averted",
	"no_risk"]

static func risk_row(surface: String,
		form: String, step: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.49 risk tuple for 1 surface crossed
	# with 1 risk form at 1 step. Host Prompt
	# 16.33 cited, restated none.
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
		behaviour += "; step standing interim: hazard source, exposed party and stored asset, exposure window and pathway, probability basis, severity, warning, mitigation, residual risk, acceptance, transfer and realised-harm state stand as rowed while no risk event occurs, and exposed, unexposed, mitigated, residual, accepted, realised, averted and no-risk each print as themselves"
	elif step == "on_change":
		behaviour += "; step on change interim: exposure opening, warning issued or withheld, mitigation applied or omitted, acceptance granted or refused, transfer and sharing, hazard realised or averted and realised harm recorded are rowed change events with named actors, reporters and observers, decided before any act they gate, and transferred or shared risk binds its new bearer only as rowed"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve hazard, exposed party and asset, window, mitigation and residual state exactly as rowed or print the recomputation point, and never silently create, end, mitigate, accept, transfer or realise a risk at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_identity": str(s["identity"]),
		"standing": standing,
		"risk_form": str(f["template_form"]),
		"hazard_source": str(s["hazard"]),
		"exposed_party_asset": str(s["exposed"]),
		"exposure_window_pathway": str(s["window"]),
		"probability_likelihood_basis": str(s["probability"]),
		"severity_consequence": str(s["severity"]),
		"detectability_warning": str(s["warning"]),
		"mitigation_prevention": str(s["mitigation"]),
		"residual_risk": str(s["residual"]),
		"risk_acceptance_tolerance": str(s["acceptance"]),
		"transfer_sharing": str(s["transfer"]),
		"realised_harm_recording": str(s["realised"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_risk": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed risk shows no invented hazard, warning, mitigation or tolerance, where a row grants no surface no surface prints in words, and no surface presents interim as classic, exposed as mitigated, mitigated as residual, residual as accepted, realised as averted, no-risk as unexposed, or unknown or unmapped risk as safe",
		"template_cited": "70.49",
		"host_cited": "16.33",
		"parallel_registers_cited": "140.34 and 444.31 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# exposed, unexposed, mitigated, residual,
	# accepted, realised, averted and no-risk
	# cases for rooms, zones, stockpiles,
	# burrows and locations, saved, loaded,
	# transformed and transferred where rowed
	# as negative controls, never a single
	# undisturbed exposed case alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged exposed, unexposed, mitigated, residual, accepted, realised, averted and no-risk rooms, zones, stockpiles, burrows and locations taken through designation, exposure opening, warning issued and withheld, mitigation applied and omitted, acceptance granted and refused, transfer and sharing, hazard realised and averted, realised harm recorded, save, load, transform and transfer where rowed, with each variant as a negative control for the others",
			"negative_assertions": [
				"an occupant is gathered into danger by their own zone with no warning or mitigation row",
				"a burrow designated over the hazard it was meant to exclude is presented as excluding it or as safe",
				"hazardous stockpile adjacency has no warning row, or warning is withheld with no reason rowed",
				"realised harm inside a refuge is recorded as though the refuge had held, or against the wrong exposure",
				"exposed collapses with mitigated, mitigated with residual, residual with accepted, realised with averted, or no-risk with unexposed without a row",
				"an exposed party or asset is harmed or spared contrary to the row, or a no-risk variant carries a hazard",
				"a hazard is realised with no prior exposure row, or averted with no mitigation row",
				"warning granted or withheld or mitigation applied or omitted is contrary to the row, or residual or accepted risk is enforced beyond tolerance",
				"risk is transferred or shared to an unnamed party, or realised harm is unrecorded",
				"rival vocabulary against 70.49, host 16.33 restated, a row lacks 70.49 fields, an invented classic risk number is printed, or an interim risk rule is presented as classic"],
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
				var standing := str(risk_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var hazard_rows := 0
	var exposed_rows := 0
	var window_rows := 0
	var probability_rows := 0
	var severity_rows := 0
	var warning_rows := 0
	var mitigation_rows := 0
	var residual_rows := 0
	var acceptance_rows := 0
	var transfer_rows := 0
	var realised_rows := 0
	for standing in counts:
		var n := int(counts[standing])
		if standing.begins_with("hazard_"):
			hazard_rows += n
		elif standing.begins_with("exposed_"):
			exposed_rows += n
		elif standing.begins_with("window_"):
			window_rows += n
		elif standing.begins_with("probability_"):
			probability_rows += n
		elif standing.begins_with("severity_"):
			severity_rows += n
		elif standing.begins_with("warning_"):
			warning_rows += n
		elif standing.begins_with("mitigation_"):
			mitigation_rows += n
		elif standing.begins_with("residual_"):
			residual_rows += n
		elif standing.begins_with("acceptance_"):
			acceptance_rows += n
		elif standing.begins_with("transfer_"):
			transfer_rows += n
		elif standing.begins_with("realised_"):
			realised_rows += n
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() \
			* STEPS.size(),
		"hazard_rows": hazard_rows,
		"exposed_rows": exposed_rows,
		"window_rows": window_rows,
		"probability_rows": probability_rows,
		"severity_rows": severity_rows,
		"warning_rows": warning_rows,
		"mitigation_rows": mitigation_rows,
		"residual_rows": residual_rows,
		"acceptance_rows": acceptance_rows,
		"transfer_rows": transfer_rows,
		"realised_rows": realised_rows,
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
			or int(c["hazard_rows"]) != 15 \
			or int(c["exposed_rows"]) != 15 \
			or int(c["window_rows"]) != 15 \
			or int(c["probability_rows"]) != 15 \
			or int(c["severity_rows"]) != 15 \
			or int(c["warning_rows"]) != 15 \
			or int(c["mitigation_rows"]) != 15 \
			or int(c["residual_rows"]) != 15 \
			or int(c["acceptance_rows"]) != 15 \
			or int(c["transfer_rows"]) != 15 \
			or int(c["realised_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		errs.append("census " + str(c))
	# Every row prints the full 70.49 tuple:
	# identity, hazard source, exposed party
	# and asset, exposure window and pathway,
	# probability basis, severity, warning,
	# mitigation, residual risk, acceptance,
	# transfer, realised-harm recording,
	# computer/timing/record, boundary
	# persistence, unknown risk, citations
	# exact.
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := risk_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["risk_form"]).is_empty() \
						or not str(r["hazard_source"]).contains("hazard source interim") \
						or not str(r["exposed_party_asset"]).contains("exposed party") \
						or not str(r["exposed_party_asset"]).contains("stored asset") \
						or not str(r["exposure_window_pathway"]).contains("exposure window") \
						or not str(r["exposure_window_pathway"]).contains("pathway") \
						or not str(r["exposure_window_pathway"]).contains("occupancy window") \
						or not str(r["probability_likelihood_basis"]).contains("no invented classic risk numbers") \
						or not str(r["severity_consequence"]).contains("severity") \
						or not str(r["detectability_warning"]).contains("warning") \
						or not str(r["mitigation_prevention"]).contains("mitigation") \
						or not str(r["mitigation_prevention"]).contains("round 53") \
						or not str(r["residual_risk"]).contains("residual risk") \
						or not str(r["residual_risk"]).contains("distinct from accepted") \
						or not str(r["risk_acceptance_tolerance"]).contains("acceptance") \
						or not str(r["risk_acceptance_tolerance"]).contains("tolerance") \
						or not str(r["transfer_sharing"]).contains("named") \
						or not str(r["transfer_sharing"]).contains("unnamed party is rejected") \
						or not str(r["realised_harm_recording"]).contains("realised harm") \
						or not str(r["realised_harm_recording"]).contains("distinct from averted") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as safe") \
						or not str(r["joint_risk"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented hazard, warning, mitigation or tolerance") \
						or str(r["template_cited"]) != "70.49" \
						or str(r["host_cited"]) != "16.33" \
						or str(r["parallel_registers_cited"]) != "140.34 and 444.31 by label only" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	# Samples: zone gathering warning before
	# designation takes effect, burrow over its
	# hazard does not exclude it, stockpile
	# adjacency warning row, realised harm in
	# a refuge recorded as refuge not held,
	# boundary never realises risk.
	var zone := risk_row("zones",
		"detectability_warning", "standing")
	if str(zone["standing"]) != "warning_zones" \
			or not str(zone["detectability_warning"]).contains("before the designation taking effect") \
			or not str(zone["hazard_source"]).contains("occupant gathered into danger by their own zone") \
			or not str(zone["exposed_party_asset"]).contains("never printed unexposed merely because the gathering was their own zone"):
		errs.append("zone gathering")
	var burrow := risk_row("burrows",
		"hazard_source", "standing")
	if not str(burrow["hazard_source"]).contains("does not exclude it") \
			or not str(burrow["exposure_window_pathway"]).contains("merely names a refuge") \
			or not str(burrow["realised_harm_recording"]).contains("never recorded as though the refuge had held"):
		errs.append("burrow refuge")
	var stockpile := risk_row("stockpiles",
		"detectability_warning", "standing")
	if not str(stockpile["detectability_warning"]).contains("hazardous stockpile adjacency with no warning row is rejected") \
			or not str(stockpile["mitigation_prevention"]).contains("separation") \
			or not str(stockpile["exposed_party_asset"]).contains("haulers"):
		errs.append("stockpile adjacency")
	var room := risk_row("rooms",
		"exposure_window_pathway", "standing")
	if not str(room["exposure_window_pathway"]).contains("occupancy window") \
			or not str(room["residual_risk"]).contains("distinct from accepted"):
		errs.append("room window")
	var location := risk_row(
		"location_designation", "exposed_party_asset",
		"standing")
	if not str(location["exposed_party_asset"]).contains("visitors") \
			or not str(location["risk_acceptance_tolerance"]).contains("never accepts risk merely by attending"):
		errs.append("location exposed")
	var boundary := risk_row("burrows",
		"realised_harm_recording", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently create, end, mitigate, accept, transfer or realise"):
		errs.append("boundary risk")
	if str(risk_row("nope", "hazard_source", "standing")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(risk_row("rooms", "nope", "standing")["standing"]) \
			!= "rejected_unknown_form" \
			or str(risk_row("rooms", "hazard_source", "nope")["standing"]) \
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
