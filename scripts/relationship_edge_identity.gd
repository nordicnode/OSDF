class_name RelationshipEdgeIdentity
extends RefCounted

## Prompt 16.19 sole owner: relationship edge
## identity and reciprocity through death,
## ghosthood, remarriage and culling -- the
## identity/continuity layer only. Distinct
## file/class from Prompt 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1
## ViewModeActions (view_mode_actions.gd), Prompt
## 16.2 nearest-creature selection
## (inspection_modes.gd), Prompt 16.3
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
## (panel_sub_reference_cleanup.gd), Prompt 16.13
## BuildingExitFates (building_exit_fates.gd),
## Prompt 16.14 BuildingPropertyPartitions
## (building_property_partitions.gd), Prompt 16.15
## UnitPropertyPanel (unit_property_panel.gd),
## Prompt 16.16 UnitPanelScaleTier
## (unit_panel_scale_tier.gd), Prompt 16.17
## BuildingContentsScale
## (building_contents_scale.gd) and Prompt 16.18
## PanelInvalidationPrecedence
## (panel_invalidation_precedence.gd), whose
## owners stay untouched and are re-validated
## preserved in the gate; no earlier relationship
## edge identity owner existed. Cited never
## restated: host view-creature sub-views 16.4,
## panel sub-reference cleanup 16.12, culling
## 62.7, memorial/slab presentation 12.58, the
## single identity record template 70.29 (entity
## class, identity key form, transition, heir or
## successor rule, reference class, fate follow /
## fork / re-point / tombstone / drop with notice,
## ID reuse and epoch rule, stale-reference
## presentation, VERIFY row), subordinate
## registers 140.17 and 444.14 by label only
## where a reference crosses ranges, and fixture
## contract 6.14. This insert mints no rival
## identity or fate vocabulary and prints only
## its own rows instantiating the 70.29 template;
## built before 70.29 lands, its rows print as a
## labelled interim citing the owner section they
## will conform to and the build reports PARTIAL
## naming 70.29. Name-, position- or index-only
## rebinding, and a stranded reference with no
## fate row, are Reject. Edges bind identity keys,
## never names: a namesake of a culled endpoint
## inherits nothing.
## Pet-adopts-owner (PET_ADOPTS_OWNER) is rowed
## only as the pet/owner edge it is evidenced to
## be. Any person-adoption row prints as
## unevidenced/interim pending staged genuine
## observation under VERIFY-37.23-identity and is
## never staged in the Check as a classic
## transition.
## PARTIAL naming the 1 open row
## VERIFY-37.23-identity (owner Prompt 16.19,
## type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 identity,
## heir, successor and stale-reference behaviour
## for every row below is unpinned, no remembered
## classic identity, inheritance or
## stale-reference rule is baked in, every interim
## row is candidate and interim, project-chosen and non-classic,
## and while the row is open this
## prompt and its consumers report PARTIAL naming
## it, never pass. Absence in classic evidence
## prints as absence, not a guessed rule. Owner
## not yet wired into any live panel.

const PROMPT_OWNER := "16.19"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-37.23-identity"
const VRF_IDS: Array[String] = [VRF_ID]
# Edge classes: the 6 the spec names. No edge
# class inherits another's reciprocity rule
# because both render in the same panel.
# Asymmetric classes (grudge, worship,
# membership) print their direction explicitly.
const EDGE_CLASSES: Array[String] = [
	"spouse", "kin", "friend", "grudge",
	"worship", "membership"]
const TRANSITIONS: Array[String] = [
	"death", "ghosthood", "remarriage",
	"culling", "alias_revelation"]
const EDGE_ROWS := {
	"spouse": {
		"storage": "single_shared_record",
		"direction": "reciprocal_symmetric spouse_a <-> spouse_b",
		"endpoint_undergoing": "endpoint_a, either spouse; the row composes identically from endpoint_b",
		"reciprocity": "1 shared record, so reciprocal panels cannot disagree interim; both panels read the same live or historical form"},
	"kin": {
		"storage": "single_shared_record",
		"direction": "reciprocal_symmetric kin_a <-> kin_b, kin role printed per side",
		"endpoint_undergoing": "endpoint_a, either kin endpoint; the row composes identically from endpoint_b",
		"reciprocity": "1 shared record, so reciprocal panels cannot disagree interim; parent/child/sibling role wording differs per side, edge identity does not"},
	"friend": {
		"storage": "directional_copies_with_repair",
		"direction": "reciprocal_symmetric friend_a <-> friend_b interim",
		"endpoint_undergoing": "endpoint_a, either friend; the row composes identically from endpoint_b",
		"reciprocity": "directional copies repaired at the transition commit, never silently on panel open; until that commit both panels print the disagreement marker"},
	"grudge": {
		"storage": "directional_copies_with_repair",
		"direction": "one_way grudger endpoint_a -> target endpoint_b; reciprocal presentation on the target panel is grudged_by, never a second grudge",
		"endpoint_undergoing": "endpoint_b, the grudge target, whose death, ghosthood, remarriage, culling or alias revelation tests the bearer",
		"reciprocity": "directional copies repaired at the transition commit, never silently on panel open; until that commit the grudger panel and the target grudged_by presentation print the disagreement marker"},
	"worship": {
		"storage": "derived",
		"direction": "one_way worshipper endpoint_a -> deity endpoint_b; no reciprocal worship edge is derived on the deity side",
		"endpoint_undergoing": "endpoint_a, the worshipper, whose death, ghosthood, remarriage, culling or alias revelation tests the edge",
		"reciprocity": "derived from the worshipper record at the transition commit; the deity-side listing, where shown, derives from the same record and can never assert a worship the worshipper panel denies"},
	"membership": {
		"storage": "directional_copies_with_repair",
		"direction": "one_way member endpoint_a -> group endpoint_b, with a roster back-reference on the group side",
		"endpoint_undergoing": "endpoint_a, the member, whose death, ghosthood, remarriage, culling or alias revelation tests the edge",
		"reciprocity": "member copy and roster back-reference repaired at the transition commit, never silently on panel open; until that commit both sides print the disagreement marker"}}
# Fate per edge x transition, from the 70.29 fate
# vocabulary only: follow, fork, re_point,
# tombstone, drop_with_notice.
const FATES := {
	"spouse": {"death": "tombstone",
		"ghosthood": "follow",
		"remarriage": "fork",
		"culling": "tombstone",
		"alias_revelation": "follow"},
	"kin": {"death": "tombstone",
		"ghosthood": "follow",
		"remarriage": "follow",
		"culling": "tombstone",
		"alias_revelation": "follow"},
	"friend": {"death": "drop_with_notice",
		"ghosthood": "tombstone",
		"remarriage": "follow",
		"culling": "tombstone",
		"alias_revelation": "follow"},
	"grudge": {"death": "re_point",
		"ghosthood": "follow",
		"remarriage": "follow",
		"culling": "tombstone",
		"alias_revelation": "follow"},
	"worship": {"death": "drop_with_notice",
		"ghosthood": "tombstone",
		"remarriage": "follow",
		"culling": "tombstone",
		"alias_revelation": "follow"},
	"membership": {"death": "drop_with_notice",
		"ghosthood": "drop_with_notice",
		"remarriage": "follow",
		"culling": "tombstone",
		"alias_revelation": "follow"}}
const BEARERS := {
	"spouse": {"death": "corpse, then slab memorial once engraved; former-spouse historical edge, never a live marriage",
		"ghosthood": "the ghost itself, printed as ghost spouse; a ghost spouse and a slab memorial never present identically",
		"remarriage": "the new live spouse edge is a separate edge to the new spouse identity; the former-spouse edge stays historical and exactly 1 live spouse edge exists",
		"culling": "no successor; tombstoned endpoint, and a namesake of the culled spouse bears nothing",
		"alias_revelation": "the same identity key under the revealed name on both panels; no new edge is minted"},
	"kin": {"death": "corpse, then slab memorial once engraved; former-kin historical edge retained",
		"ghosthood": "the ghost itself, printed as ghost kin, distinct from any slab memorial",
		"remarriage": "the same kin endpoint unchanged; remarriage of a kin endpoint neither forks nor drops the kin edge interim",
		"culling": "no successor; tombstoned endpoint, and a namesake of the culled kin bears nothing",
		"alias_revelation": "the same identity key under the revealed name on both panels; no new edge is minted"},
	"friend": {"death": "no live bearer; the edge drops with notice and only a historical former-friend mention remains interim",
		"ghosthood": "the ghost as tombstoned endpoint only; no live friendship with a ghost is asserted interim",
		"remarriage": "the same friend endpoint unchanged",
		"culling": "no successor; tombstoned endpoint, and a namesake of the culled friend bears nothing",
		"alias_revelation": "the same identity key under the revealed name on both panels; no new edge is minted"},
	"grudge": {"death": "re-pointed to the slab memorial as bearer once engraved, corpse before that; the grudge is historical and names the slab, never a living target",
		"ghosthood": "the ghost itself bears the grudge, printed as a grudge against the ghost; ghost and slab bearers never present identically",
		"remarriage": "the same target endpoint unchanged; remarriage neither forks nor drops the grudge interim",
		"culling": "no successor; tombstoned target, and a namesake of the culled target bears no grudge",
		"alias_revelation": "the same target identity key under the revealed name; the grudge follows the revealed identity, never the alias name alone"},
	"worship": {"death": "no bearer; worship drops with notice at the worshipper's death and no heir inherits the worship edge interim",
		"ghosthood": "the ghost as tombstoned worshipper only; no live worship by a ghost is asserted interim",
		"remarriage": "the same worshipper endpoint unchanged",
		"culling": "no successor; tombstoned worshipper, and a namesake worshipper inherits no worship edge",
		"alias_revelation": "the same worshipper identity key under the revealed name; no new edge is minted"},
	"membership": {"death": "no bearer; membership drops with notice and only a historical former-member roster mention remains interim",
		"ghosthood": "no bearer; membership drops with notice and a ghost is never rostered as a live member interim",
		"remarriage": "the same member endpoint unchanged",
		"culling": "no successor; tombstoned member, and a namesake of the culled member is not rostered",
		"alias_revelation": "the same member identity key under the revealed name on the member panel and the roster; no new edge is minted"}}
const HAZARDS := {
	"reciprocal_panels_disagreeing_about_one_edge": "repaired",
	"remarriage_duplicating_a_live_spouse_edge": "repaired",
	"culled_endpoints_edges_resolving_to_a_namesake": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"married_pair_death_ghosthood_remarriage_both_panels",
	"kin_and_friend_pairs_death_culling_alias_revelation",
	"grudge_and_worship_pairs_ghost_slab_bearer_split",
	"namesake_of_culled_endpoint_and_second_marriage_same_figure_negative_controls",
	"pet_adopts_owner_pet_owner_edge_only_no_person_adoption"]
const IDENTITY_KEY := "identity key form interim: a stable per-figure identity key bound at edge creation; edges bind identity keys, never names, positions or list indices, and alias revelation changes the printed name on the same key, never the key"
const ID_REUSE_EPOCH := "ID reuse and epoch rule interim: an identity key is never reused, a culled or dead endpoint's key stays tombstoned with its historical edges, a namesake always carries a different key, and a second marriage to the same figure reuses that figure's key with a new edge epoch so exactly 1 live spouse edge exists"
const REPAIR_RULE := "repair rule interim: directional copies that disagree are repaired at the transition commit by this row, never silently on panel open; between the transition and that commit both endpoint panels print the disagreement marker, and a shared-record or derived edge has no second copy to disagree"
const HISTORICAL := "historical-edge retention interim: former-spouse and former-kin forms are retained after death, remarriage and culling, former-friend and former-member mentions after a drop with notice, and historical edges never render as live edges on either panel"
const PET_ADOPTS_OWNER := "pet-adopts-owner (PET_ADOPTS_OWNER) is rowed only as the pet/owner edge it is evidenced to be: the pet endpoint adopts the owner endpoint, direction pet -> owner with an owner-side pet back-reference, and no person-adoption meaning is read into it"
const PERSON_ADOPTION := "unevidenced/interim: any person-adoption row prints as unevidenced/interim pending staged genuine observation under VERIFY-37.23-identity, is never staged in the Check as a classic transition, and asserts no classic adoption edge, heir rule or panel form"


static func edge_row(edge_class: String,
		transition: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.29 identity tuple for 1 edge class crossed
	# with 1 endpoint transition, judged from both
	# endpoints. Panel presentation cites 16.4 and
	# 16.12 and restates none of it.
	if edge_class not in EDGE_CLASSES:
		return {"fate": "rejected_unknown_edge_class",
			"interim": true, "verify": [VRF_ID]}
	if transition not in TRANSITIONS:
		return {"fate": "rejected_unknown_transition",
			"interim": true, "verify": [VRF_ID]}
	var e: Dictionary = EDGE_ROWS[edge_class]
	var fate := str(FATES[edge_class][transition])
	var bearer := str(BEARERS[edge_class][transition])
	var live := fate == "follow" or fate == "fork"
	return {"edge_class": edge_class,
		"transition": transition,
		"entity_class": edge_class + " relationship edge",
		"identity_key_form": IDENTITY_KEY,
		"endpoint_undergoing_transition":
			str(e["endpoint_undergoing"]),
		"direction": str(e["direction"]),
		"storage_form": str(e["storage"]),
		"heir_or_successor_rule": bearer,
		"successor_bearer": bearer,
		"reference_class": edge_class + " edge reference from each endpoint panel",
		"fate": fate,
		"id_reuse_and_epoch_rule": ID_REUSE_EPOCH,
		"reciprocity_guarantee": str(e["reciprocity"]),
		"repair_rule": REPAIR_RULE,
		"disagreement_presentation": "where repair is pending, both endpoint panels print the disagreement marker naming this edge; no surface shows a marriage, kinship or grudge that the reciprocal surface denies without that printed presentation interim",
		"historical_edge_retention": HISTORICAL,
		"stale_reference_presentation": ("live edge on both endpoint panels, successor bearer printed as: " + bearer) if live else ("historical or tombstoned form on both endpoint panels, never a live edge, successor bearer printed as: " + bearer),
		"both_endpoint_panels": "endpoint_a panel and endpoint_b panel (or roster/deity listing where the direction row names one) agree with this row after the transition commit; a ghost spouse and a slab memorial do not present identically where their rows differ",
		"pet_adopts_owner": PET_ADOPTS_OWNER,
		"person_adoption": PERSON_ADOPTION,
		"template_cited": "70.29",
		"host_cited": "16.4",
		"sub_reference_cleanup_cited": "16.12",
		"culling_cited": "62.7",
		"memorial_cited": "12.58",
		"parallel_registers_cited": "140.17 and 444.14 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# married, kin, friend, grudge and worship
	# pairs killed, ghosted, remarried, culled and
	# alias-revealed, both panels, edge bearers and
	# historical forms asserted against the rows,
	# never a single undisturbed happy path alone.
	# Pet-adopts-owner is staged only as the
	# pet/owner edge; no person-adoption endpoint
	# is staged as a classic transition.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked married, kin, friend, grudge, worship and membership pairs whose endpoints are killed, ghosted, remarried, culled and alias-revealed in sequence, a namesake of a culled endpoint, a second marriage to the same figure, and a pet-adopts-owner pet/owner pair; no person-adoption pair is seeded",
			"negative_assertions": [
				"reciprocal panels disagree about 1 edge without the printed disagreement presentation",
				"remarriage duplicates a live spouse edge or leaves 2 live spouse edges",
				"a culled endpoint's edges resolve to a namesake",
				"directional copies disagree with no repair row or repair silently on panel open",
				"a ghost spouse and a slab memorial present identically where their rows differ",
				"an edge binds a name, position or index instead of an identity key",
				"a person-adoption transition is staged or presented as classic"],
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
	var storage := {}
	for edge_class in EDGE_CLASSES:
		storage[str(EDGE_ROWS[edge_class]["storage"])] = \
			int(storage.get(str(EDGE_ROWS[edge_class]["storage"]), 0)) + TRANSITIONS.size()
		for transition in TRANSITIONS:
			var fate := str(edge_row(
				edge_class, transition)["fate"])
			counts[fate] = int(counts.get(fate, 0)) + 1
	return {"edge_classes": EDGE_CLASSES.size(),
		"transitions": TRANSITIONS.size(),
		"rows": EDGE_CLASSES.size() * TRANSITIONS.size(),
		"follow_rows": int(counts.get("follow", 0)),
		"fork_rows": int(counts.get("fork", 0)),
		"re_point_rows": int(counts.get("re_point", 0)),
		"tombstone_rows": int(counts.get("tombstone", 0)),
		"drop_with_notice_rows": int(counts.get("drop_with_notice", 0)),
		"shared_record_rows": int(storage.get("single_shared_record", 0)),
		"directional_repair_rows": int(storage.get("directional_copies_with_repair", 0)),
		"derived_rows": int(storage.get("derived", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["edge_classes"]) != 6 \
			or int(c["transitions"]) != 5 \
			or int(c["rows"]) != 30 \
			or int(c["follow_rows"]) != 14 \
			or int(c["fork_rows"]) != 1 \
			or int(c["re_point_rows"]) != 1 \
			or int(c["tombstone_rows"]) != 10 \
			or int(c["drop_with_notice_rows"]) != 4 \
			or int(c["shared_record_rows"]) != 10 \
			or int(c["directional_repair_rows"]) != 15 \
			or int(c["derived_rows"]) != 5 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.29 tuple, the
	# storage form, reciprocity guarantee,
	# disagreement presentation, successor bearer
	# and historical retention, with citations exact.
	for edge_class in EDGE_CLASSES:
		for transition in TRANSITIONS:
			var r := edge_row(edge_class, transition)
			if str(r["entity_class"]).is_empty() \
					or str(r["identity_key_form"]).is_empty() \
					or str(r["endpoint_undergoing_transition"]).is_empty() \
					or str(r["direction"]).is_empty() \
					or str(r["storage_form"]).is_empty() \
					or str(r["heir_or_successor_rule"]).is_empty() \
					or str(r["reference_class"]).is_empty() \
					or str(r["fate"]).is_empty() \
					or str(r["id_reuse_and_epoch_rule"]).is_empty() \
					or str(r["reciprocity_guarantee"]).is_empty() \
					or str(r["repair_rule"]).is_empty() \
					or str(r["disagreement_presentation"]).is_empty() \
					or str(r["historical_edge_retention"]).is_empty() \
					or str(r["stale_reference_presentation"]).is_empty() \
					or str(r["both_endpoint_panels"]).is_empty() \
					or not str(r["person_adoption"]).contains("unevidenced/interim") \
					or str(r["template_cited"]) != "70.29" \
					or str(r["host_cited"]) != "16.4" \
					or str(r["sub_reference_cleanup_cited"]) != "16.12" \
					or str(r["culling_cited"]) != "62.7" \
					or r["verify"] != [VRF_ID] \
					or not bool(r["interim"]):
				errs.append("tuple " + edge_class + transition)
	# Samples: spouse remarriage forks with exactly
	# 1 live spouse edge, grudge death re-points to
	# the slab while grudge ghosthood follows the
	# ghost, spouse culling tombstones with no
	# namesake successor, alias revelation follows
	# the same identity key.
	var remarry := edge_row("spouse", "remarriage")
	if str(remarry["fate"]) != "fork" \
			or not str(remarry["successor_bearer"]).contains("exactly 1 live spouse edge"):
		errs.append("spouse remarriage")
	var grudge_death := edge_row("grudge", "death")
	if str(grudge_death["fate"]) != "re_point" \
			or not str(grudge_death["successor_bearer"]).contains("slab memorial"):
		errs.append("grudge death")
	var grudge_ghost := edge_row("grudge", "ghosthood")
	if str(grudge_ghost["fate"]) != "follow" \
			or not str(grudge_ghost["successor_bearer"]).contains("ghost itself"):
		errs.append("grudge ghosthood")
	var spouse_cull := edge_row("spouse", "culling")
	if str(spouse_cull["fate"]) != "tombstone" \
			or not str(spouse_cull["successor_bearer"]).contains("namesake"):
		errs.append("spouse culling")
	var kin_alias := edge_row("kin", "alias_revelation")
	if str(kin_alias["fate"]) != "follow" \
			or not str(kin_alias["successor_bearer"]).contains("same identity key"):
		errs.append("kin alias")
	if str(edge_row("nope", "death")["fate"]) \
			!= "rejected_unknown_edge_class" \
			or str(edge_row("spouse", "nope")["fate"]) \
			!= "rejected_unknown_transition":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
