class_name PanelTopologyForms
extends RefCounted

## Prompt 16.31 sole owner: panel topology
## forms -- room/zone component geometry,
## enclosure validity and split/merge of
## designated areas, the topology layer
## only. Distinct file/class from Prompt
## 15.29 LookPanelTopologyForms
## (look_panel_topology_forms.gd), Prompt
## 1.15 core topology record
## (core_topology_record.gd), Prompt 2.23
## TileTopologyForms
## (tile_topology_forms.gd), Prompt 12.72
## CombatTopology (combat_topology.gd),
## Prompt 13.34 ReportTopologyForms
## (report_topology_forms.gd), Prompt
## 14.57 SchedulerTopologyForms
## (scheduler_topology_forms.gd), Prompt
## 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1
## ViewModeActions (view_mode_actions.gd),
## Prompt 16.2 nearest-creature selection
## (inspection_modes.gd), Prompt 16.3
## BuildingContents
## (building_contents.gd), Prompt 16.4
## ViewCreatureSubviews
## (view_creature_subviews.gd), Prompt
## 16.5 ViewUnitDisclosure
## (view_unit_disclosure.gd), Prompt 16.6
## PanelSubjectInvalidation
## (panel_subject_invalidation.gd), Prompt
## 16.7 PanelFactProvenance
## (panel_fact_provenance.gd), Prompt 16.8
## ProfileIdentityContinuity
## (profile_identity_continuity.gd),
## Prompt 16.9 ThoughtPanelProvenance
## (thought_panel_provenance.gd), Prompt
## 16.10 BuildingMaterialPartitions
## (building_material_partitions.gd),
## Prompt 16.11 ObservableIntent
## (observable_intent.gd), Prompt 16.12
## PanelSubReferenceCleanup
## (panel_sub_reference_cleanup.gd),
## Prompt 16.13 BuildingExitFates
## (building_exit_fates.gd), Prompt 16.14
## BuildingPropertyPartitions
## (building_property_partitions.gd),
## Prompt 16.15 UnitPropertyPanel
## (unit_property_panel.gd), Prompt 16.16
## UnitPanelScaleTier
## (unit_panel_scale_tier.gd), Prompt
## 16.17 BuildingContentsScale
## (building_contents_scale.gd), Prompt
## 16.18 PanelInvalidationPrecedence
## (panel_invalidation_precedence.gd),
## Prompt 16.19 RelationshipEdgeIdentity
## (relationship_edge_identity.gd), Prompt
## 16.20 ViewScreenKnowledgeCeilings
## (view_screen_knowledge_ceilings.gd),
## Prompt 16.21
## BuildingLifecycleTransitions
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
## (panel_provenance_forms.gd), Prompt
## 16.29 PanelEquivalenceForms
## (panel_equivalence_forms.gd) and Prompt
## 16.30 PanelSelectionForms
## (panel_selection_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## designated-area topology-form owner
## existed.
## Cited never restated: host Prompt 16.29
## exactly as the spec states for 16.31,
## the single topology record template
## 70.46 (a-N36: component definition with
## membership test, adjacency edges
## directed/symmetric/transitive,
## reachability predicate per
## mover/medium/actor,
## enclosure/interior/exterior test,
## barrier/bridge/portal kinds and states,
## split/merge events with triggers,
## observers and invalidation,
## disconnected-state handling, persistence
## across save/load/retire/transform/
## transfer/mode-transfer,
## unknown/unmapped representation, VERIFY
## status per row), subordinate registers
## 140.31 and 444.28 by label only, and
## fixture contract 6.14. This insert mints
## no rival topology vocabulary and prints
## only its own rows instantiating the 70.46
## template; built before 70.46 lands, its
## rows print labelled interim and the build
## reports PARTIAL naming 70.46. Component,
## adjacency, reachability, enclosure,
## barrier/portal, split/merge and
## disconnected rules below are
## interim/project-chosen where unpinned,
## printed with identities so the Check can
## stage connected, disconnected,
## enclosed-no-portal, barrier-closed,
## portal-open, split-event, merge-event
## and isolated-singleton cases concretely.
## No faithful quirk -- room value silently
## counting unreachable tiles, a bisected
## designation kept whole or split contrary
## to its row, enclosure preserved through
## a portal that should break it, or a
## sealed zone part presented as usable --
## is silently preserved or fixed; each is
## ruled repaired interim below. PARTIAL
## naming the 1 open row
## VERIFY-51.22-16-31-topology (owner
## Prompt 16.31, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 connected components,
## adjacency, reachability, enclosure,
## barriers/portals, split/merge events and
## disconnected handling for every row
## below are unpinned, no remembered
## classic behaviour is baked in, every
## interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt and
## its consumers
## report PARTIAL naming it, never pass.
## Owner not yet wired into any live panel
## system.

const PROMPT_OWNER := "16.31"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-51.22-16-31-topology"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with topology forms at
# 3 steps interim. Standing, on topology
# change and across a boundary are 3
# distinct rows, never merged, and no row
# inherits another row's fields.
const SURFACES: Array[String] = [
	"rooms", "zones", "stockpiles",
	"burrows", "location_designation"]
const FORMS: Array[String] = [
	"component_membership",
	"adjacency_edges",
	"reachability_predicate",
	"enclosure_test",
	"barrier_portal_states",
	"split_merge_events",
	"disconnected_handling"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
# Standing per surface and form interim.
# No combination is impossible: every
# designated area has components, edges,
# a reachability predicate, an enclosure
# classification (required or expressly
# not required), barrier/portal states,
# split/merge events and a disconnected
# outcome, so all 105 rows print a ruling
# and none borrows another surface's.
const MATRIX := {
	"rooms": {
		"component_membership": "component_rooms",
		"adjacency_edges": "adjacency_rooms",
		"reachability_predicate": "reachability_rooms",
		"enclosure_test": "enclosure_rooms",
		"barrier_portal_states": "barrier_rooms",
		"split_merge_events": "split_merge_rooms",
		"disconnected_handling": "disconnected_rooms"},
	"zones": {
		"component_membership": "component_zones",
		"adjacency_edges": "adjacency_zones",
		"reachability_predicate": "reachability_zones",
		"enclosure_test": "enclosure_zones",
		"barrier_portal_states": "barrier_zones",
		"split_merge_events": "split_merge_zones",
		"disconnected_handling": "disconnected_zones"},
	"stockpiles": {
		"component_membership": "component_stockpiles",
		"adjacency_edges": "adjacency_stockpiles",
		"reachability_predicate": "reachability_stockpiles",
		"enclosure_test": "enclosure_stockpiles",
		"barrier_portal_states": "barrier_stockpiles",
		"split_merge_events": "split_merge_stockpiles",
		"disconnected_handling": "disconnected_stockpiles"},
	"burrows": {
		"component_membership": "component_burrows",
		"adjacency_edges": "adjacency_burrows",
		"reachability_predicate": "reachability_burrows",
		"enclosure_test": "enclosure_burrows",
		"barrier_portal_states": "barrier_burrows",
		"split_merge_events": "split_merge_burrows",
		"disconnected_handling": "disconnected_burrows"},
	"location_designation": {
		"component_membership": "component_location",
		"adjacency_edges": "adjacency_location",
		"reachability_predicate": "reachability_location",
		"enclosure_test": "enclosure_location",
		"barrier_portal_states": "barrier_location",
		"split_merge_events": "split_merge_location",
		"disconnected_handling": "disconnected_location"}}
const SURFACE_ROWS := {
	"rooms": {
		"identity": "designated-area identity interim: 1 room by room, designated tile and defining-furniture identity, with door, hatch, bridge and channel identities named where they bound or bisect it",
		"component": "component definition and membership test interim: a room must be 1 connected component of designated tiles; a tile is a member of the room component only if it is designated and joins the defining-furniture tile by orthogonal same-level steps through designated passable tiles or by a rowed portal edge, and a designated tile failing that test is a disconnected part, never silently counted as room area",
		"adjacency": "adjacency edges interim: orthogonal same-level adjacency between designated passable tiles is a symmetric edge and component membership is transitive over those edges; diagonal contact alone is no edge and leaves an isolated singleton or disconnected part; a vertical edge exists only through a stair, ramp or hatch portal designated at both ends, and a door edge joins the tiles it separates only as a portal edge, never as ordinary floor adjacency",
		"reachability": "reachability predicate interim, per mover, medium and actor: a room tile is reachable for a named citizen walker only if a passable path from that citizen to the tile crosses no wall, locked or forbidden door or hatch, raised bridge or unbridged channel; a flying or swimming mover and a hauler carrying an item each take their own predicate, and reachable for 1 mover or actor is never presented as reachable for another",
		"enclosure": "enclosure, interior and exterior test interim: enclosure is required for a valid room; the interior is the designated component and the exterior is every tile reachable from outside without crossing a wall, door, hatch or raised bridge, and the room is enclosed only if no interior tile is exterior by that test; a door or hatch, open or closed, and a raised bridge preserve enclosure as boundary portals, a missing wall, an open channel through the boundary or a removed door breaks it, and an enclosed-no-portal room is enclosed but disconnected, valid as enclosed and invalid for use until a portal exists, distinct from portal-open",
		"barrier": "barrier, bridge and portal kinds and states interim: wall and unbridged channel are barriers in every state; a door or hatch is a portal that preserves enclosure open or closed, is passable for reachability only when open and neither locked nor forbidden for the named actor, and is barrier-closed when closed, locked or forbidden; a lowered bridge is a passable portal edge, a raised bridge is a barrier that preserves enclosure, and no portal state is inferred from a neighbouring portal",
		"split_merge": "split and merge events interim: construction, digging, flooding or a portal state change that bisects the room fires 1 split event naming trigger, observers (room value, function and assignment) and invalidation; the component containing the defining furniture keeps the room identity, every other component becomes a disconnected part excluded from value and function until redefined or rejoined, and value and function recount only the identity component's reachable tiles at the event; joining construction or a portal opening that reconnects the parts of the same room fires 1 merge event restoring 1 component and recounting value and function, while connecting 2 distinct rooms merges neither identity and each enclosure is retested",
		"disconnected": "disconnected-state handling interim: a disconnected part or isolated singleton tile is printed disconnected with its tile count, contributes 0 to room value, capacity and function, satisfies no requirement, and is never presented as connected or usable; it rejoins only by a rowed merge event or a new definition, and removing it is its own act, never a silent cleanup",
		"display": "topology display interim: the panel states the room component count, designated and reachable tile counts, enclosure validity, each portal state, disconnected parts and isolated singleton tiles"},
	"zones": {
		"identity": "designated-area identity interim: 1 zone by zone and designated tile identity, with door, hatch, bridge and channel identities named where they bound or bisect it",
		"component": "component definition and membership test interim: a zone may hold more than 1 component under 1 identity, and each component is a maximal set of designated tiles joined by orthogonal same-level steps through designated passable tiles or a rowed portal edge; a designated tile in no multi-tile component is an isolated singleton component, printed as such and never merged into a neighbouring component by proximity",
		"adjacency": "adjacency edges interim: orthogonal same-level adjacency between designated passable tiles is a symmetric edge and membership is transitive over those edges; diagonal contact alone is no edge; a vertical edge exists only through a stair, ramp or hatch portal designated at both ends, so a zone painted across levels without such a portal is 2 components, never 1",
		"reachability": "reachability predicate interim, per mover, medium and actor: each zone component is reachable or not for a named citizen walker, hauler, animal or other mover by its own passable path crossing no wall, locked or forbidden door or hatch, raised bridge or unbridged channel; a component reachable for 1 mover is never presented as reachable for another, and a sealed component is reachable for no walker",
		"enclosure": "enclosure, interior and exterior test interim: enclosure is not required for a valid zone, stated in words; each component still classifies interior and exterior by the exterior flood test, an enclosed-no-portal component is enclosed but disconnected, a portal-open component is enclosed with a passable portal, and neither classification makes an unenclosed zone invalid or an enclosed zone a room",
		"barrier": "barrier, bridge and portal kinds and states interim: wall and unbridged channel are barriers; a door or hatch is a portal passable only when open and neither locked nor forbidden for the named actor and barrier-closed otherwise; a lowered bridge is a passable portal edge and a raised bridge is a barrier; flooding that makes a tile impassable for the named mover severs its edges for that mover only",
		"split_merge": "split and merge events interim: construction, digging, flooding or a portal state change that bisects a zone component fires 1 split event naming trigger, observers (zone function and every job or activity using the zone) and invalidation, and the resulting components keep the zone identity as separate components with function recounting reachable tiles per component; joining construction or a portal opening that connects 2 components of the same zone fires 1 merge event, while connecting 2 distinct zones merges neither identity",
		"disconnected": "disconnected-state handling interim: a sealed or disconnected zone part is printed disconnected, generates no activity or job, contributes 0 to usable zone area and is never presented as usable; an isolated singleton is printed isolated-singleton, distinct from connected, and usable only if itself reachable for the named mover",
		"display": "topology display interim: the panel states the zone component count, designated and reachable tile counts per component, enclosure classification, each portal state, disconnected parts and isolated singleton tiles"},
	"stockpiles": {
		"identity": "designated-area identity interim: 1 stockpile by stockpile and designated tile identity, with door, hatch, bridge and channel identities named where they bound or bisect it",
		"component": "component definition and membership test interim: a stockpile may hold more than 1 component under 1 identity, each component a maximal set of designated tiles joined by orthogonal same-level steps through designated passable tiles or a rowed portal edge; a designated tile joined only diagonally is an isolated singleton component with its own capacity, never part of the diagonal neighbour's component",
		"adjacency": "adjacency edges interim: orthogonal same-level adjacency between designated passable tiles is a symmetric edge and membership is transitive over those edges; diagonal contact alone is no edge; a vertical edge exists only through a stair, ramp or hatch portal designated at both ends",
		"reachability": "reachability predicate interim, per mover, medium and actor: each stockpile component is reachable for a named hauler only if a passable path for that hauler, with the item class rowed where it matters, crosses no wall, locked or forbidden door or hatch, raised bridge or unbridged channel; reachability is judged from users to each designated part, and a part sealed away from every user is unreachable even while other parts stay usable",
		"enclosure": "enclosure, interior and exterior test interim: enclosure is not required for a valid stockpile, stated in words; each component still classifies interior and exterior by the exterior flood test, an enclosed-no-portal component is enclosed but disconnected and stores nothing new, and enclosure alone never makes a stockpile usable or unusable",
		"barrier": "barrier, bridge and portal kinds and states interim: wall and unbridged channel are barriers; a door or hatch is a portal passable only when open and neither locked nor forbidden for the named hauler and barrier-closed otherwise; a lowered bridge is a passable portal edge, a raised bridge is a barrier, and a portal state change retests every component behind it",
		"split_merge": "split and merge events interim: construction, digging, flooding or a portal state change that bisects a stockpile fires 1 split event naming trigger, observers (hauling jobs and stored-item accounting) and invalidation, components keep the stockpile identity, capacity recounts reachable tiles per component and items already stored in a sealed part stay recorded there, never teleported; joining construction or a portal opening connecting components of the same stockpile fires 1 merge event, and connecting 2 distinct stockpiles merges neither identity nor their settings",
		"disconnected": "disconnected-state handling interim: a sealed stockpile part is printed disconnected, generates no hauling job, contributes 0 to usable capacity and is never presented as usable storage; an isolated singleton tile is printed isolated-singleton and counts only its own reachable capacity",
		"display": "topology display interim: the panel states the stockpile component count, designated and reachable tile counts and capacity per component, enclosure classification, each portal state, disconnected parts and isolated singleton tiles"},
	"burrows": {
		"identity": "designated-area identity interim: 1 burrow by burrow and designated tile identity, with door, hatch, bridge and channel identities named where they bound or bisect it",
		"component": "component definition and membership test interim: burrow membership is the designated tile list and does not require 1 connected component, stated in words; components are still computed as maximal sets of designated tiles joined by orthogonal same-level steps through designated passable tiles or a rowed portal edge, a diagonal-only or cross-level part is its own component, and component separation alone never removes a tile from the burrow",
		"adjacency": "adjacency edges interim: orthogonal same-level adjacency between designated passable tiles is a symmetric edge and component membership is transitive over those edges; diagonal contact alone is no edge; a vertical edge exists only through a stair, ramp or hatch portal designated at both ends, and no edge is inferred from burrow membership alone",
		"reachability": "reachability predicate interim, per mover, medium and actor: each burrow component is reachable for a named citizen only by a passable path for that citizen crossing no wall, locked or forbidden door or hatch, raised bridge or unbridged channel; a component sealed away from a citizen bound to the burrow is unreachable for that citizen and printed so, never presented as a refuge that citizen can reach",
		"enclosure": "enclosure, interior and exterior test interim: enclosure is not required for a valid burrow, stated in words; each component still classifies interior and exterior by the exterior flood test, an enclosed-no-portal component is enclosed but disconnected, and enclosure classification never adds or removes burrow membership",
		"barrier": "barrier, bridge and portal kinds and states interim: wall and unbridged channel are barriers; a door or hatch is a portal passable only when open and neither locked nor forbidden for the named citizen and barrier-closed otherwise; a lowered bridge is a passable portal edge and a raised bridge is a barrier, and sealing the last portal into a component fires the split and disconnected rulings at that moment",
		"split_merge": "split and merge events interim: construction, digging, flooding or a portal state change that bisects a burrow component fires 1 split event naming trigger, observers (citizens bound to the burrow and their refuge and work areas) and invalidation, every part keeps burrow membership as its own component, and usable refuge area recounts reachable tiles per bound citizen; joining construction or a portal opening connecting components fires 1 merge event, and overlapping or connecting 2 distinct burrows merges neither identity",
		"disconnected": "disconnected-state handling interim: a disconnected burrow part stays a burrow part, is printed disconnected with the citizens who cannot reach it, contributes 0 to those citizens' usable refuge area and is never presented as reachable safety; an isolated singleton tile is printed isolated-singleton, distinct from connected",
		"display": "topology display interim: the panel states the burrow component count, designated and reachable tile counts per component, enclosure classification, each portal state, disconnected parts and isolated singleton tiles"},
	"location_designation": {
		"identity": "designated-area identity interim: 1 location by location and designated tile identity, with door, hatch, bridge and channel identities named where they bound or bisect it",
		"component": "component definition and membership test interim: a location must be 1 connected component of designated tiles, or several enclosed components joined only by rowed portal edges under the 1 location identity; a designated tile joining neither way is a disconnected part excluded from the location's function and value until redefined or rejoined",
		"adjacency": "adjacency edges interim: orthogonal same-level adjacency between designated passable tiles is a symmetric edge and membership is transitive over those edges; diagonal contact alone is no edge and leaves an isolated singleton; a vertical edge exists only through a stair, ramp or hatch portal designated at both ends, and a door edge is a portal edge only",
		"reachability": "reachability predicate interim, per mover, medium and actor: each location component is reachable for a named citizen, visitor or other actor only by a passable path for that actor crossing no wall, locked or forbidden door or hatch, raised bridge or unbridged channel; a location reachable for citizens is never presented as reachable for visitors without its own predicate row",
		"enclosure": "enclosure, interior and exterior test interim: enclosure validity is required where the location kind rows it, and the test is the exterior flood test, interior being the designated component and exterior every tile reachable from outside without crossing a wall, door, hatch or raised bridge; a door or hatch open or closed and a raised bridge preserve enclosure, a missing wall, open channel through the boundary or removed door breaks it, an enclosed-no-portal location is enclosed but disconnected and invalid for use until a portal exists, and the observers of a validity change are the location function, its assigned roles and every panel showing it, named on the row",
		"barrier": "barrier, bridge and portal kinds and states interim: wall and unbridged channel are barriers; a door or hatch preserves enclosure open or closed and is passable only when open and neither locked nor forbidden for the named actor, barrier-closed otherwise; a lowered bridge is a passable portal edge, a raised bridge is a barrier preserving enclosure, and a portal that should break enclosure never preserves it",
		"split_merge": "split and merge events interim: construction, digging, flooding or a portal state change that bisects a location fires 1 split event naming trigger, observers (location function, value and assigned roles) and invalidation; the component holding the location's defining furnishing or earliest-committed designated tile keeps the identity, other components become disconnected parts excluded from function and value, and both recount at the event; joining construction or a portal opening reconnecting the same location fires 1 merge event, while connecting 2 distinct locations merges neither identity and each enclosure is retested",
		"disconnected": "disconnected-state handling interim: a disconnected location part is printed disconnected, contributes 0 to function, capacity and value, satisfies no location requirement and is never presented as connected or usable; an isolated singleton is printed isolated-singleton, distinct from connected",
		"display": "topology display interim: the panel states the location component count, designated and reachable tile counts, enclosure validity and its observers, each portal state, disconnected parts and isolated singleton tiles"}}
const FORM_ROWS := {
	"component_membership": {
		"template_form": "component interim in 70.46 terms: component definition with membership test, distinct from adjacency edges",
		"behaviour": "behaviour interim: every designated tile prints its component or disconnected or isolated-singleton standing, a tile failing the membership test is never counted in the component, and a reachability claim with no component row is rejected"},
	"adjacency_edges": {
		"template_form": "adjacency interim in 70.46 terms: adjacency edges directed, symmetric and transitive as rowed, distinct from component membership",
		"behaviour": "behaviour interim: orthogonal edges are symmetric, membership is transitive over rowed edges only, diagonal contact alone creates no edge, and no edge is inferred from designation, proximity or a neighbouring row"},
	"reachability_predicate": {
		"template_form": "reachability interim in 70.46 terms: reachability predicate per mover, medium and actor, distinct from enclosure",
		"behaviour": "behaviour interim: reachability is judged per named mover, medium and actor from users to each designated part, a sealed part is unreachable for every walker, and unknown reachability is never presented as reachable"},
	"enclosure_test": {
		"template_form": "enclosure interim in 70.46 terms: enclosure, interior and exterior test, distinct from reachability",
		"behaviour": "behaviour interim: enclosed-no-portal, portal-open and unenclosed are 3 distinct classifications, enclosure is required only where the surface rows it, and an enclosure claim with no test or portal row is rejected"},
	"barrier_portal_states": {
		"template_form": "barrier and portal interim in 70.46 terms: barrier, bridge and portal kinds and states, distinct from split and merge events",
		"behaviour": "behaviour interim: barrier-closed and portal-open are distinct states for every door, hatch and bridge, a portal state change retests the components behind it, and barrier or portal states are never unruled"},
	"split_merge_events": {
		"template_form": "split and merge interim in 70.46 terms: split and merge events with triggers, observers and invalidation, distinct from disconnected handling",
		"behaviour": "behaviour interim: a bisection fires exactly 1 split event and a joining fires exactly 1 merge event, split-event and merge-event never collapse, value and function recount at the event, and a bisected designation is kept whole or split only as its row states"},
	"disconnected_handling": {
		"template_form": "disconnected interim in 70.46 terms: disconnected-state handling, distinct from split and merge events",
		"behaviour": "behaviour interim: disconnected parts and isolated singletons print as themselves, contribute 0 to usable area, capacity, value and function, are never presented as connected or usable, and disconnected outcomes are never unruled"}}
const UNKNOWN := "unknown and unmapped interim: a designated tile whose passability, enclosure or portal state is unmapped prints unknown with the missing fact named, is counted in no component, reachable area, capacity or value until it is known, and is distinct from disconnected, enclosed-no-portal and barrier-closed, which are known classifications; unknown is never presented as connected, enclosed or reachable"
const BOUNDARY := "boundary persistence interim: save, load, retire, transform, transfer and mode transfer preserve designated geometry, component membership, adjacency edges, reachability predicate, enclosure classification, barrier and portal states, split and merge event record and disconnected handling exactly as rowed, or print the rebuild point; no boundary silently reconnects a disconnected part, seals or unseals a component, or recounts value over unreachable tiles"
const JOINT := "joint topology interim: joint changes compose row-by-row per surface, form and step, and any interaction between designated areas, such as 1 wall bisecting a room and a stockpile or 1 door sealing a zone and a burrow, fires each area's own split or disconnected ruling, never ordering accident"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a component, enclosure or split/merge claim only"
const COMPUTER := "computation and audit record interim: the designated-area owner computes components, edges, reachability, enclosure and barrier states at designation commit and again at every construction, digging, flooding or portal state change, before any value, function, capacity or job calculation that the topology gates; the surviving record names designated tiles, component membership, adjacency and portal edges, reachability predicate and outcome per mover, enclosure classification, barrier states, split and merge events with triggers and observers, and disconnected parts, so a disputed connectivity claim is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"room_value_counting_unreachable_tiles": "repaired",
	"bisected_designation_kept_whole_or_split_contrary_to_row": "repaired",
	"enclosure_preserved_through_portal_that_should_break_it": "repaired",
	"sealed_zone_part_presented_as_usable": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"connected",
	"disconnected",
	"enclosed_no_portal",
	"barrier_closed",
	"portal_open",
	"split_event",
	"merge_event",
	"isolated_singleton"]


static func topology_row(surface: String,
		form: String, step: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.46 topology tuple for 1 surface
	# crossed with 1 topology form at 1 step.
	# Host Prompt 16.29 cited, restated none.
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
		behaviour += "; step standing interim: components, edges, reachability, enclosure, portal states and disconnected parts stand as rowed while construction, digging, flooding and portal states are unchanged, and connected, disconnected, enclosed-no-portal, barrier-closed, portal-open and isolated-singleton each print as themselves"
	elif step == "on_change":
		behaviour += "; step on change interim: construction, digging, flooding and portal state change alter designated components only as rowed, firing the split or merge event and recounting value, function and capacity before any gated work uses the area"
	else:
		behaviour += "; step across boundary interim: save, load, retire, transform, transfer and mode transfer preserve geometry, enclosure and component state exactly as rowed or print the rebuild point, and never silently reconnect, seal or recount at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_identity": str(s["identity"]),
		"standing": standing,
		"topology_form": str(f["template_form"]),
		"component_membership": str(s["component"]),
		"adjacency_edges": str(s["adjacency"]),
		"reachability_predicate": str(s["reachability"]),
		"enclosure_test": str(s["enclosure"]),
		"barrier_portal_states": str(s["barrier"]),
		"split_merge_events": str(s["split_merge"]),
		"disconnected_handling": str(s["disconnected"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_topology": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed topology shows no invented component, edge or portal, where a row grants no surface no surface prints in words, and no surface presents interim as classic, disconnected as connected, enclosed-no-portal as portal-open, barrier-closed as portal-open, isolated-singleton as connected, or unknown as reachable",
		"template_cited": "70.46",
		"host_cited": "16.29",
		"parallel_registers_cited": "140.31 and 444.28 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# connected, disconnected,
	# enclosed-no-portal, barrier-closed,
	# portal-open, split-event, merge-event
	# and isolated-singleton rooms, zones,
	# stockpiles, burrows and locations
	# through designation, bisection, joining
	# construction, sealing and portal change,
	# saved, loaded, transformed and
	# transferred where rowed as negative
	# controls, never a single undisturbed
	# connected case alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged connected, disconnected, enclosed-no-portal, barrier-closed, portal-open, split-event, merge-event and isolated-singleton rooms, zones, stockpiles, burrows and locations taken through designation, bisection, joining construction, sealing, portal change, save, load, transform and transfer where rowed, with each variant as a negative control for the others",
			"negative_assertions": [
				"room value or function silently counts unreachable or disconnected tiles",
				"a bisected designation is kept whole or split contrary to its row, or a split or merge event fires twice or not at all",
				"enclosure is preserved through a portal that should break it, or a missing wall leaves a room or location enclosed",
				"a sealed zone, stockpile, burrow or location part is presented as usable, reachable or connected",
				"connected collapses with disconnected, enclosed-no-portal with portal-open, barrier-closed with portal-open, split-event with merge-event, or isolated-singleton with connected without a row",
				"a reachability claim has no component or adjacency row, or an enclosure claim has no test or portal row",
				"barrier or portal states or disconnected-state outcomes are unruled, or an unmapped designated tile is silently counted",
				"rival vocabulary against 70.46, host 16.29 restated, a row lacks 70.46 fields, or an interim topology rule is presented as classic"],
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
				var standing := str(topology_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var component_rows := 0
	var adjacency_rows := 0
	var reachability_rows := 0
	var enclosure_rows := 0
	var barrier_rows := 0
	var split_merge_rows := 0
	var disconnected_rows := 0
	for standing in counts:
		var n := int(counts[standing])
		if standing.begins_with("component_"):
			component_rows += n
		elif standing.begins_with("adjacency_"):
			adjacency_rows += n
		elif standing.begins_with("reachability_"):
			reachability_rows += n
		elif standing.begins_with("enclosure_"):
			enclosure_rows += n
		elif standing.begins_with("barrier_"):
			barrier_rows += n
		elif standing.begins_with("split_merge_"):
			split_merge_rows += n
		elif standing.begins_with("disconnected_"):
			disconnected_rows += n
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() \
			* STEPS.size(),
		"component_rows": component_rows,
		"adjacency_rows": adjacency_rows,
		"reachability_rows": reachability_rows,
		"enclosure_rows": enclosure_rows,
		"barrier_rows": barrier_rows,
		"split_merge_rows": split_merge_rows,
		"disconnected_rows": disconnected_rows,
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
			or int(c["component_rows"]) != 15 \
			or int(c["adjacency_rows"]) != 15 \
			or int(c["reachability_rows"]) != 15 \
			or int(c["enclosure_rows"]) != 15 \
			or int(c["barrier_rows"]) != 15 \
			or int(c["split_merge_rows"]) != 15 \
			or int(c["disconnected_rows"]) != 15 \
			or int(c["impossible_rows"]) != 0 \
			or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 8:
		errs.append("census " + str(c))
	# Every row prints the full 70.46 tuple:
	# identity, component membership,
	# adjacency, reachability, enclosure,
	# barrier/portal states, split/merge
	# events, disconnected handling,
	# computer/timing/record, boundary
	# persistence, unknown representation,
	# citations exact.
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := topology_row(surface, form, step)
				if str(r["designated_area_identity"]).is_empty() \
						or str(r["topology_form"]).is_empty() \
						or str(r["component_membership"]).is_empty() \
						or not str(r["adjacency_edges"]).contains("diagonal") \
						or not str(r["reachability_predicate"]).contains("per mover, medium and actor") \
						or not str(r["enclosure_test"]).contains("enclosed-no-portal") \
						or not str(r["barrier_portal_states"]).contains("barrier-closed") \
						or not str(r["split_merge_events"]).contains("split event") \
						or not str(r["split_merge_events"]).contains("merge event") \
						or not str(r["disconnected_handling"]).contains("isolated") \
						or not str(r["computer_timing_record"]).contains("audited from the record") \
						or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never presented as connected") \
						or not str(r["joint_topology"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() \
						or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented component, edge or portal") \
						or str(r["template_cited"]) != "70.46" \
						or str(r["host_cited"]) != "16.29" \
						or str(r["parallel_registers_cited"]) != "140.31 and 444.28 by label only" \
						or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	# Samples: room 1 component and enclosure
	# required, diagonal no edge, sealed zone
	# unusable, stockpile sealed part no jobs,
	# burrow membership without connectivity,
	# location enclosed-no-portal invalid for
	# use, split identity and recount.
	var room := topology_row("rooms",
		"component_membership", "standing")
	if str(room["standing"]) != "component_rooms" \
			or not str(room["component_membership"]).contains("must be 1 connected component") \
			or not str(room["enclosure_test"]).contains("enclosure is required for a valid room") \
			or not str(room["adjacency_edges"]).contains("diagonal contact alone is no edge"):
		errs.append("room component enclosure")
	var zone := topology_row("zones",
		"disconnected_handling", "on_change")
	if not str(zone["disconnected_handling"]).contains("never presented as usable") \
			or not str(zone["enclosure_test"]).contains("enclosure is not required for a valid zone"):
		errs.append("zone sealed")
	var stockpile := topology_row("stockpiles",
		"reachability_predicate", "standing")
	if not str(stockpile["disconnected_handling"]).contains("generates no hauling job") \
			or not str(stockpile["reachability_predicate"]).contains("sealed away from every user"):
		errs.append("stockpile sealed")
	var burrow := topology_row("burrows",
		"component_membership", "standing")
	if not str(burrow["component_membership"]).contains("does not require 1 connected component") \
			or not str(burrow["disconnected_handling"]).contains("never presented as reachable safety"):
		errs.append("burrow membership")
	var location := topology_row(
		"location_designation", "enclosure_test",
		"standing")
	if not str(location["enclosure_test"]).contains("enclosed-no-portal location is enclosed but disconnected and invalid for use") \
			or not str(location["split_merge_events"]).contains("keeps the identity"):
		errs.append("location enclosure split")
	var split := topology_row("rooms",
		"split_merge_events", "on_change")
	if not str(split["split_merge_events"]).contains("component containing the defining furniture keeps the room identity") \
			or not str(split["split_merge_events"]).contains("recount only the identity component"):
		errs.append("room split recount")
	var boundary := topology_row("zones",
		"disconnected_handling", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently reconnect"):
		errs.append("boundary reconnect")
	if str(topology_row("nope", "adjacency_edges", "standing")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(topology_row("rooms", "nope", "standing")["standing"]) \
			!= "rejected_unknown_form" \
			or str(topology_row("rooms", "adjacency_edges", "nope")["standing"]) \
			!= "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
