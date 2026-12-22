class_name BuildingLifecycleTransitions
extends RefCounted

## Prompt 16.21 sole owner: building
## lifecycle transitions -- planning,
## part-build, damage, destruction,
## deconstruction and residue, the
## lifecycle layer only. Distinct
## file/class from Prompt 16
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
## (relationship_edge_identity.gd) and Prompt
## 16.20 ViewScreenKnowledgeCeilings
## (view_screen_knowledge_ceilings.gd), whose
## owners stay untouched and are re-validated
## preserved in the gate; no earlier building
## lifecycle-transition owner existed. Cited
## never restated: host Prompt 16, neighbours
## 2.13 and 19.27, the single lifecycle record
## template 70.36 (a-N36: entity/state census,
## entry guards, exit guards,
## reversible-or-absorbing partition,
## interrupted-transition fate, residue
## ledger, save/load/mode fate, VERIFY ID and
## interim label), subordinate registers
## 140.21 and 444.18 by label only, and
## fixture contract 6.14. This insert mints no
## rival state, guard, reversibility or
## residue vocabulary and prints only its own
## rows instantiating the 70.36 template;
## built before 70.36 lands, its rows print
## labelled interim and the build reports
## PARTIAL naming 70.36. Forbid is rowed at
## item level (items in a building,
## D_BITEM_FORBID) and, for doors only, as
## the building-level door-forbid/lock
## (BUILDJOB_DOOR_LOCK); no generic forbidden
## state is rowed for other building classes,
## and any building-level job or claim
## eligibility effect of item-forbid, and the
## passage/eligibility effect and save/load
## fate of door-forbid, are
## interim/unevidenced pending staged genuine
## observation. PARTIAL naming the 1 open row
## VERIFY-41.22-16-21-lifecycle (owner Prompt
## 16.21, type EVIDENCE, deadline before
## consumers rely on this insert): classic
## 0.47.05 transition, guard, reversibility
## and residue rules for every row below are
## unpinned, no remembered classic lifecycle
## behaviour is baked in, every interim row
## is interim, project-chosen and non-classic,
## and while the row is open
## this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not
## yet wired into any live building system.

const PROMPT_OWNER := "16.21"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-41.22-16-21-lifecycle"
const VRF_IDS: Array[String] = [VRF_ID]
# Building classes: the classes whose
# lifecycle differs in materials, residue,
# refund or claims interim. No row inherits
# another row's fields.
const BUILDING_CLASSES: Array[String] = [
	"workshop", "furniture", "door", "bridge",
	"trap", "construction", "farm_plot",
	"trade_depot"]
const STATES: Array[String] = [
	"planned", "materials_claimed", "part_built",
	"built", "damaged", "destroyed",
	"deconstructed"]
# Impossible combinations print as
# impossible interim: a construction and a
# farm plot carry no damaged state interim;
# each passes from built only to destroyed
# or deconstructed by its printed guards.
const IMPOSSIBLE := {
	"construction": ["damaged"],
	"farm_plot": ["damaged"]}
const CLASS_ROWS := {
	"workshop": {
		"materials": "1 or more rowed building materials, claimed by identity before part-building interim",
		"destruction_residue": "rubble and spilled contents interim, no whole material refund, no deconstruction refund borrowed",
		"deconstruction_refund": "whole: every rowed building material returned as a loose item exactly once interim",
		"claims": "room and zone claims stand only while built or damaged as rowed; planned, materials-claimed and part-built carry no room claim, destroyed and deconstructed clear every claim interim",
		"damaged_function": "function lost until repaired interim"},
	"furniture": {
		"materials": "1 furniture item claimed by identity before part-building interim",
		"destruction_residue": "rubble interim, the furniture item is not refunded whole, contents spill as loose items",
		"deconstruction_refund": "whole: the 1 furniture item returned loose exactly once interim",
		"claims": "a room claim anchored on this furniture stands only while built or damaged as rowed; destroyed and deconstructed clear the anchored claim interim, part-built anchors nothing",
		"damaged_function": "function kept degraded until repaired interim"},
	"door": {
		"materials": "1 door item claimed by identity before part-building interim",
		"destruction_residue": "rubble interim, the door item is not refunded whole and no lock survives destruction",
		"deconstruction_refund": "whole: the 1 door item returned loose exactly once interim, door-forbid/lock cleared with the building",
		"claims": "no room claim of its own interim; passage and eligibility effect of door-forbid/lock BUILDJOB_DOOR_LOCK is interim/unevidenced pending staged genuine observation",
		"damaged_function": "function kept degraded until repaired interim, lock effect interim/unevidenced"},
	"bridge": {
		"materials": "rowed bridge materials by span, claimed by identity before part-building interim",
		"destruction_residue": "rubble interim, no whole material refund, nothing standing over the span is refunded as deconstruction",
		"deconstruction_refund": "whole: every rowed bridge material returned loose exactly once interim",
		"claims": "zone claims over the span stand only while built or damaged as rowed; destroyed and deconstructed clear span claims interim",
		"damaged_function": "function lost until repaired interim"},
	"trap": {
		"materials": "rowed trap components (mechanism plus weapon, cage or stone as rowed), claimed by identity interim",
		"destruction_residue": "rubble and named damaged components interim, no whole component refund borrowed from deconstruction",
		"deconstruction_refund": "whole: every rowed trap component returned loose exactly once interim",
		"claims": "no room claim interim; an armed claim stands only while built, and destroyed or deconstructed clears it",
		"damaged_function": "function lost until repaired interim, a damaged trap does not trigger as a built trap"},
	"construction": {
		"materials": "1 rowed construction material (wall, floor, stair or ramp) claimed by identity interim",
		"destruction_residue": "rubble interim from collapse or removal by destruction, the material is not refunded whole",
		"deconstruction_refund": "whole: the 1 construction material returned loose exactly once interim",
		"claims": "room and zone claims bounded by this construction stand only while built; destroyed and deconstructed clear claims that depended on it interim, part-built bounds nothing",
		"damaged_function": "impossible interim: no damaged state is rowed for a construction"},
	"farm_plot": {
		"materials": "no building material interim; seed is contents, never a building material refund",
		"destruction_residue": "none: no rubble and no material returned interim, standing crop fate is contents, not building residue",
		"deconstruction_refund": "none: no material was consumed, so deconstruction refunds nothing interim",
		"claims": "zone claims stand only while built; destroyed and deconstructed clear the plot claim interim, part-built carries no planting claim",
		"damaged_function": "impossible interim: no damaged state is rowed for a farm plot"},
	"trade_depot": {
		"materials": "3 rowed building materials claimed by identity before part-building interim",
		"destruction_residue": "rubble and spilled trade goods interim, no whole material refund",
		"deconstruction_refund": "whole: all 3 rowed building materials returned loose exactly once interim",
		"claims": "zone claims stand only while built or damaged as rowed; destroyed and deconstructed clear every claim interim",
		"damaged_function": "function lost until repaired interim"}}
const STATE_ROWS := {
	"planned": {
		"entry": "entry guard interim: a designated site and a building class with its rowed materials named; no material is claimed yet",
		"exit": "exit guards interim: to materials_claimed when every rowed material is claimed, or cancelled, which removes the plan and releases any claim exactly once; no other successor",
		"partition": "reversible interim: cancellation is the printed reversal route and leaves no residue",
		"usable": "not usable, not claimable as finished and listed only as planned interim",
		"residue": "no residue interim; cancelling a plan releases claims exactly once and returns nothing that was never claimed",
		"refund": "no refund interim: nothing has been consumed or held",
		"interrupted": "interrupted planning strands a planned row only; resume re-checks the site guard, abandon cancels exactly once, retry duplicates no claim"},
	"materials_claimed": {
		"entry": "entry guard interim: every rowed material claimed by identity for this plan and held, not yet consumed",
		"exit": "exit guards interim: to part_built when construction work starts, back to planned when claims are released, or cancelled with claims released exactly once",
		"partition": "reversible interim: releasing claims returns to planned by the printed guard, residue none",
		"usable": "not usable, not claimable as finished and listed only as materials-claimed interim; claimed materials are held and unavailable to other jobs as rowed",
		"residue": "claimed materials are the named residue interim, each stated by identity until consumed, held or released exactly as the exit row states",
		"refund": "no refund interim: held materials are released whole on cancellation, never duplicated",
		"interrupted": "interrupted claiming strands materials_claimed with the claimed set stated; resume claims only the missing remainder, rollback releases the set exactly once"},
	"part_built": {
		"entry": "entry guard interim: construction work has started and claimed materials are consumed into the part-built building as rowed",
		"exit": "exit guards interim: to built only when construction completes, or abandoned/deconstructed from part-built, which returns the printed part-built residue and never the finished refund by analogy",
		"partition": "reversible only by the printed abandon route interim; no route presents part-built as built",
		"usable": "usable, claimable and listed only as part-built interim, never as the finished building; no room or zone claim stands on part-built residue",
		"residue": "the named part-built residue interim: consumed materials stated, unconsumed claimed materials released exactly once on abandon",
		"refund": "part interim on abandon: only the printed part-built residue returns, never whole finished refund and never nothing where residue is rowed",
		"interrupted": "interrupted construction leaves this part-built state named interim; resume completes by the built guard, abandon takes the printed residue, retry duplicates no residue and restores no pre-transition state whole"},
	"built": {
		"entry": "entry guard interim: construction completed from part_built with every rowed material consumed",
		"exit": "exit guards interim: to damaged when damage is taken below the destruction threshold, to destroyed at or above it, or to deconstructed by the deconstruction guard; no return to planned or part_built",
		"partition": "reversible only through damaged and repair interim; destruction and deconstruction are separate absorbing successors",
		"usable": "usable, claimable and listed as built interim, with room and zone claims standing as rowed for its class",
		"residue": "no residue while built interim; contents are building contents, not lifecycle residue",
		"refund": "no refund while built interim; refund exists only on the deconstructed row",
		"interrupted": "no interrupted state while built interim; an interrupted exit transition strands the named part-done successor, never a second built copy"},
	"damaged": {
		"entry": "entry guard interim: damage accumulated on a built building below the printed destruction threshold; the threshold value is unpinned under the open VERIFY row",
		"exit": "exit guards interim: to built only by the repair guard with its rowed labour and materials, to destroyed when accumulated damage crosses the threshold, or to deconstructed by the deconstruction guard",
		"partition": "reversible interim by repair only; damage never decays silently back to built",
		"usable": "listed as damaged interim; function and room or zone claims kept or lost exactly as its class row states, never as undamaged built",
		"residue": "damage is the named residue interim; repair consumes its rowed materials and returns no building material",
		"refund": "no refund while damaged interim; deconstruction from damaged refunds as its class row prints, destruction from damaged refunds nothing whole",
		"interrupted": "interrupted repair strands damaged with repair progress stated interim; resume finishes repair, abandon leaves damaged, retry consumes no repair material twice"},
	"destroyed": {
		"entry": "entry guard interim: accumulated damage at or above the destruction threshold, collapse, or another printed destruction guard; never the deconstruction guard",
		"exit": "no exit interim: absorbing successor, no reversal route in words; a new building on the site is a new planned row, never a revival",
		"partition": "absorbing interim: no reversal route",
		"usable": "not usable and not claimable interim; listed only as destroyed residue until cleared as rowed, room and zone claims cleared as its class row states",
		"residue": "the printed destruction residue ledger for its class interim: rubble, spilled contents or none, exactly once",
		"refund": "no whole refund interim: destruction never refunds as deconstruction and borrows no deconstruction residue",
		"interrupted": "interrupted destruction strands destroyed residue named interim; clearing residue removes it exactly once and revives no claim"},
	"deconstructed": {
		"entry": "entry guard interim: the deconstruction guard completed on a built, damaged or part-built building as rowed; never a destruction guard",
		"exit": "no exit interim: absorbing successor, no reversal route in words; rebuilding is a new planned row",
		"partition": "absorbing interim: no reversal route",
		"usable": "not usable and not claimable interim; listed only as deconstructed until its refund is collected, room and zone claims cleared as its class row states",
		"residue": "the printed deconstruction residue ledger for its class interim, separate from destruction residue in every row",
		"refund": "whole, part or none exactly as its class row prints interim, returned exactly once and never borrowed by destruction",
		"interrupted": "interrupted deconstruction strands a part-done deconstruction named interim; resume completes the same refund exactly once, abandon leaves the building damaged or built as rowed, retry duplicates no refund"}}
const HAZARDS := {
	"destruction_refunding_as_deconstruction": "repaired",
	"part_built_residue_claimable_as_finished": "repaired",
	"room_or_zone_claims_surviving_rowed_destruction": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"plan_claim_part_build_interrupt_and_cancel",
	"damage_repair_and_destroy_by_threshold",
	"deconstruction_refund_vs_destruction_residue",
	"forbid_items_and_door_lock_no_generic_forbid",
	"save_load_and_reversal_attempts_by_state"]
const FORBID := "forbid rowing interim: item level only for items in a building (D_BITEM_FORBID) for every class, and for doors only the building-level door-forbid/lock (BUILDJOB_DOOR_LOCK); no generic forbidden state is rowed for other building classes, item-forbid never completes, damages or demolishes the building, and any building-level job or claim eligibility effect of item-forbid, and the passage/eligibility effect and save/load fate of door-forbid, are interim/unevidenced pending staged genuine observation under VERIFY-41.22-16-21-lifecycle"
const SAVE_LOAD := "save, load and mode transfer preserve planned, materials-claimed, part-built, built, damaged, destroyed and deconstructed distinctly interim, with item-level forbid (D_BITEM_FORBID) preserved as item state and door-forbid/lock (BUILDJOB_DOOR_LOCK) rowed interim/unevidenced; load never completes construction, refunds destruction, duplicates residue or revives a cleared claim"


static func lifecycle_row(building_class: String,
		state: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.36 lifecycle tuple for 1 building class
	# crossed with 1 state. Host Prompt 16 cited,
	# restated none.
	if building_class not in BUILDING_CLASSES:
		return {"standing": "rejected_unknown_building_class",
			"interim": true, "verify": [VRF_ID]}
	if state not in STATES:
		return {"standing": "rejected_unknown_state",
			"interim": true, "verify": [VRF_ID]}
	var c: Dictionary = CLASS_ROWS[building_class]
	var s: Dictionary = STATE_ROWS[state]
	var impossible: bool = IMPOSSIBLE.has(building_class) \
		and state in IMPOSSIBLE[building_class]
	var standing := state
	if impossible:
		standing = "impossible"
	var residue := str(s["residue"])
	var refund := str(s["refund"])
	if state == "destroyed" and not impossible:
		residue = str(c["destruction_residue"])
		refund = "no whole refund interim: " \
			+ str(c["destruction_residue"])
	elif state == "deconstructed" and not impossible:
		residue = str(c["deconstruction_refund"])
		refund = str(c["deconstruction_refund"])
	elif state == "damaged" and not impossible:
		residue = str(s["residue"]) + "; class function: " \
			+ str(c["damaged_function"])
	if impossible:
		residue = "impossible combination, printed as impossible interim: " \
			+ str(c["damaged_function"]) \
			+ "; no residue, no refund and no claim arise from an impossible row"
		refund = "none: impossible row interim"
	return {"building_class": building_class,
		"state": state,
		"entity_state_census": building_class + " in state " + state \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"materials": str(c["materials"]),
		"entry_guards": "impossible interim: no entry guard admits this combination" if impossible else str(s["entry"]),
		"exit_guards": "impossible interim: no exit guard is rowed for an impossible combination" if impossible else str(s["exit"]),
		"reversible_or_absorbing": "impossible interim: neither reversible nor absorbing, the combination does not occur" if impossible else str(s["partition"]),
		"usable_claimable_listed": "impossible interim: not usable, not claimable, listed only as impossible" if impossible else str(s["usable"]),
		"residue_ledger": residue,
		"refund_scope": refund,
		"room_zone_claim_residue": str(c["claims"]),
		"interrupted_transition_fate": str(s["interrupted"]),
		"interrupted_construction_fate": "interrupted construction leaves the named part-built residue with its claimed materials stated interim; cancelling a plan releases claims exactly once, and no retry duplicates residue or presents part-done work as finished",
		"forbid_rowing": FORBID,
		"feedback_surface": "surface shows state " + state + " for this " \
			+ building_class + ", what materials and rubble it would return, which claims survive and what interrupted construction left claimable interim; identical lifecycle states present identical surfaces and no surface presents interim as classic",
		"save_load_mode_fate": SAVE_LOAD,
		"template_cited": "70.36",
		"host_cited": "16",
		"neighbours_cited": "2.13 and 19.27 cited, not re-audited",
		"parallel_registers_cited": "140.21 and 444.18 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# plan, part-build, damage, destroy and
	# deconstruct staged buildings, forbid items
	# in a staged building and door-forbid a
	# staged door, never a generic
	# building-forbid, interrupting construction,
	# with terminal branches, reversal attempts,
	# residue survival and part-done states as
	# negative controls, never a single
	# undisturbed happy path alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged buildings of every rowed class taken through planning, claiming, part-building, damage, destruction and deconstruction, with item-forbid and door-forbid staged and construction interrupted",
			"negative_assertions": [
				"destruction refunds as deconstruction or borrows its residue ledger",
				"part-built residue is usable, claimable or listed as the finished building",
				"room or zone claims survive rowed destruction or deconstruction",
				"an absorbing state reverses, or a reversible state is treated as absorbing, contrary to rows",
				"residue vanishes or duplicates on retry, cancellation or reload",
				"a generic building-forbid is staged, or item-forbid completes, damages or demolishes the building",
				"an interim lifecycle rule is presented as classic"],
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
	for building_class in BUILDING_CLASSES:
		for state in STATES:
			var standing := str(lifecycle_row(
				building_class, state)["standing"])
			counts[standing] = int(counts.get(standing, 0)) + 1
	return {"building_classes": BUILDING_CLASSES.size(),
		"states": STATES.size(),
		"rows": BUILDING_CLASSES.size() * STATES.size(),
		"planned_rows": int(counts.get("planned", 0)),
		"materials_claimed_rows": int(counts.get("materials_claimed", 0)),
		"part_built_rows": int(counts.get("part_built", 0)),
		"built_rows": int(counts.get("built", 0)),
		"damaged_rows": int(counts.get("damaged", 0)),
		"destroyed_rows": int(counts.get("destroyed", 0)),
		"deconstructed_rows": int(counts.get("deconstructed", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["building_classes"]) != 8 \
			or int(c["states"]) != 7 \
			or int(c["rows"]) != 56 \
			or int(c["planned_rows"]) != 8 \
			or int(c["materials_claimed_rows"]) != 8 \
			or int(c["part_built_rows"]) != 8 \
			or int(c["built_rows"]) != 8 \
			or int(c["damaged_rows"]) != 6 \
			or int(c["destroyed_rows"]) != 8 \
			or int(c["deconstructed_rows"]) != 8 \
			or int(c["impossible_rows"]) != 2 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.36 tuple:
	# census, entry and exit guards,
	# reversible-or-absorbing partition,
	# interrupted fate, residue ledger, refund,
	# claims, forbid rowing and save/load fate,
	# citations exact.
	for building_class in BUILDING_CLASSES:
		for state in STATES:
			var r := lifecycle_row(building_class, state)
			if str(r["entity_state_census"]).is_empty() \
					or str(r["materials"]).is_empty() \
					or str(r["entry_guards"]).is_empty() \
					or str(r["exit_guards"]).is_empty() \
					or str(r["reversible_or_absorbing"]).is_empty() \
					or str(r["usable_claimable_listed"]).is_empty() \
					or str(r["residue_ledger"]).is_empty() \
					or str(r["refund_scope"]).is_empty() \
					or str(r["room_zone_claim_residue"]).is_empty() \
					or str(r["interrupted_transition_fate"]).is_empty() \
					or not str(r["forbid_rowing"]).contains("D_BITEM_FORBID") \
					or not str(r["forbid_rowing"]).contains("BUILDJOB_DOOR_LOCK") \
					or not str(r["forbid_rowing"]).contains("no generic forbidden state") \
					or str(r["feedback_surface"]).is_empty() \
					or str(r["save_load_mode_fate"]).is_empty() \
					or str(r["template_cited"]) != "70.36" \
					or str(r["host_cited"]) != "16" \
					or r["verify"] != [VRF_ID] \
					or not bool(r["interim"]):
				errs.append("tuple " + building_class + state)
	# Samples: part-built workshop is never
	# finished, destroyed bridge refunds nothing
	# whole, deconstructed depot refunds whole,
	# farm plot deconstruction refunds none,
	# construction and farm plot damaged are
	# impossible, destroyed is absorbing.
	var part := lifecycle_row("workshop", "part_built")
	if not str(part["usable_claimable_listed"]).contains("never as the finished building") \
			or not str(part["room_zone_claim_residue"]).contains("no room claim"):
		errs.append("part-built workshop")
	var destroyed := lifecycle_row("bridge", "destroyed")
	if not str(destroyed["refund_scope"]).contains("no whole refund") \
			or not str(destroyed["reversible_or_absorbing"]).contains("no reversal route"):
		errs.append("destroyed bridge")
	if not str(lifecycle_row("trade_depot", "deconstructed")["refund_scope"]).contains("all 3") \
			or not str(lifecycle_row("farm_plot", "deconstructed")["refund_scope"]).begins_with("none"):
		errs.append("deconstruction refunds")
	if str(lifecycle_row("construction", "damaged")["standing"]) != "impossible" \
			or str(lifecycle_row("farm_plot", "damaged")["standing"]) != "impossible" \
			or str(lifecycle_row("door", "damaged")["standing"]) != "damaged":
		errs.append("impossible damaged")
	if not str(lifecycle_row("door", "built")["forbid_rowing"]).contains("interim/unevidenced"):
		errs.append("door forbid unevidenced")
	if str(lifecycle_row("nope", "built")["standing"]) \
			!= "rejected_unknown_building_class" \
			or str(lifecycle_row("door", "nope")["standing"]) \
			!= "rejected_unknown_state":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
