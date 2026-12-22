class_name PanelBoundaryForms
extends RefCounted

## Prompt 16.25 sole owner: panel boundary
## forms -- assignment/occupancy capacity
## edges, list caps and overflow rendering
## forms, the boundary layer only. Distinct
## file/class from Prompt 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1
## ViewModeActions (view_mode_actions.gd),
## Prompt 16.2 nearest-creature selection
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
## (panel_absence_forms.gd) and Prompt
## 16.24 PanelSymmetryForms
## (panel_symmetry_forms.gd), whose owners
## stay untouched and are re-validated
## preserved in the gate; no earlier panel
## boundary-form owner existed.
## Cited never restated: host Prompt 16.24,
## the single boundary record template
## 70.40 (a-N36: subject/value class,
## boundary form (inclusive/exclusive edge,
## cliff, gradient, cap, floor, saturation,
## overflow wraparound/truncation/refusal,
## hysteresis/dead band, latch), threshold
## value/unit, behaviour below, exactly at
## and above, approach-from-below versus
## above pair, boundary ownership, overflow
## fate/discarded quantity, rounding at
## percentage/ratio edges, persistence and
## save/load/retire/mode-transfer survival,
## VERIFY ID and interim label),
## subordinate registers 140.25 and 444.22
## by label only, and fixture contract 6.14.
## This insert mints no rival boundary
## vocabulary and prints only its own rows
## instantiating the 70.40 template; built
## before 70.40 lands, its rows print
## labelled interim and the build reports
## PARTIAL naming 70.40. Threshold values
## below are interim/project-chosen where
## unpinned, printed with units so the
## Check can stage threshold-1, threshold
## and threshold+1 concretely. No faithful
## quirk -- assignments past capacity
## evicting or wrapping unrowed, exact-
## capacity subjects refusing contrary to
## rows, or lists truncating silently -- is
## silently preserved or fixed; each is
## ruled repaired interim below. PARTIAL
## naming the 1 open row
## VERIFY-45.22-16-25-boundary (owner
## Prompt 16.25, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 edge inclusion,
## cliff/gradient, cap/floor, overflow
## form, hysteresis, ownership and
## exact-at-threshold behaviour for every
## row below are unpinned, no remembered
## classic behaviour is baked in, every
## interim row is interim, project-chosen and non-classic,
## and while the row is
## open this prompt and its consumers
## report PARTIAL naming it, never pass.
## Owner not yet wired into any live panel
## system.

const PROMPT_OWNER := "16.25"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-45.22-16-25-boundary"
const VRF_IDS: Array[String] = [VRF_ID]
# Surfaces crossed with boundary forms
# interim. Exactly-at-threshold is its own
# assertion, never merged with merely near
# or assumed inside, and no row inherits
# another row's fields.
const SURFACES: Array[String] = [
	"assignees", "occupants", "contents",
	"panel_list", "value_quality_display"]
const FORMS: Array[String] = [
	"capacity_cap", "floor", "refusal",
	"eviction_or_queue_overflow", "truncation",
	"display_cliff_or_gradient"]
# Standing per surface and form interim.
# Impossible combinations print as
# impossible: no subject evicts an existing
# member to admit a new one, a list never
# refuses entries, and value display has
# no assignment refusal, queue or digit
# truncation.
const MATRIX := {
	"assignees": {
		"capacity_cap": "capacity_cap",
		"floor": "floor_zero",
		"refusal": "refusal",
		"eviction_or_queue_overflow": "impossible",
		"truncation": "impossible",
		"display_cliff_or_gradient": "impossible"},
	"occupants": {
		"capacity_cap": "capacity_cap",
		"floor": "floor_zero",
		"refusal": "refusal",
		"eviction_or_queue_overflow": "queue_overflow",
		"truncation": "truncation",
		"display_cliff_or_gradient": "impossible"},
	"contents": {
		"capacity_cap": "capacity_cap",
		"floor": "floor_zero",
		"refusal": "refusal",
		"eviction_or_queue_overflow": "impossible",
		"truncation": "truncation",
		"display_cliff_or_gradient": "impossible"},
	"panel_list": {
		"capacity_cap": "list_cap",
		"floor": "floor_zero",
		"refusal": "impossible",
		"eviction_or_queue_overflow": "impossible",
		"truncation": "truncation",
		"display_cliff_or_gradient": "impossible"},
	"value_quality_display": {
		"capacity_cap": "saturation_cap",
		"floor": "display_floor",
		"refusal": "impossible",
		"eviction_or_queue_overflow": "impossible",
		"truncation": "impossible",
		"display_cliff_or_gradient": "display_cliff"}}
const SURFACE_ROWS := {
	"assignees": {
		"subject": "assignees of 1 room or building panel subject interim, counted per subject",
		"threshold": "interim threshold 1 assignee per room or building subject; capacity-1 is 0, exactly at capacity is 1, capacity+1 is 2",
		"ownership": "boundary ownership interim: the room or building subject owns its assignee count exactly once; an assignee counted here is never double-counted toward a second subject's capacity by this row",
		"overflow": "overflow fate interim: a second assignee is refused whole, the existing assignee is kept, no member is evicted, no queue forms, and the discarded quantity is exactly the 1 refused assignment, stated to the player"},
	"occupants": {
		"subject": "occupants of 1 panel subject interim, counted per subject, with its vacancy queue counted separately",
		"threshold": "interim threshold 20 occupants per subject and 10 queued claimants per subject; capacity-1 is 19 occupants, exactly at capacity is 20, capacity+1 is 21",
		"ownership": "boundary ownership interim: the subject owns its occupant count and its queue exactly once; a queued claimant is not an occupant and is never counted toward occupant capacity until admitted",
		"overflow": "overflow fate interim: occupant 21 queues first-in-first-out for a vacancy and claims the first freed place before any new direct admission, cannot be overtaken, and is never admitted into a still-full subject; no occupant is evicted and no count wraps"},
	"contents": {
		"subject": "contained items of 1 panel subject interim, counted per subject",
		"threshold": "interim threshold 100 contained items per subject; capacity-1 is 99 items, exactly at capacity is 100, capacity+1 is 101",
		"ownership": "boundary ownership interim: the subject owns its contents count exactly once; an item counted here is never double-counted toward a second subject's capacity by this row",
		"overflow": "overflow fate interim: item 101 is refused whole and stays outside the subject, existing contents are kept, no item is evicted or queued, and the discarded quantity is exactly the 1 refused item, stated to the player"},
	"panel_list": {
		"subject": "rows of 1 panel list interim, counted per list rendering",
		"threshold": "interim threshold 25 rendered rows per panel list; cap-1 is 24 rows, exactly at cap is 25 rows complete, cap+1 is 26 rows",
		"ownership": "boundary ownership interim: the list owns its rendered-row count and its omitted quantity exactly once; omitted rows remain members of their own subjects and are never deleted by truncation",
		"overflow": "overflow fate interim: row 26 and beyond are omitted from rendering only, the omitted quantity is indicated in the list itself, and no entry is refused, evicted, queued or silently cut"},
	"value_quality_display": {
		"subject": "displayed value and quality wording of 1 panel subject interim, underlying value counted in whole value units",
		"threshold": "interim display thresholds 100, 1000 and 10000 value units, each inclusive of the exact threshold value in the upper display step; threshold-1, threshold and threshold+1 are staged at each step",
		"ownership": "boundary ownership interim: the subject owns its underlying value exactly once; display steps read that value and never recount, revalue or double-count it, and composition of value from contents is the next prompt's row, cited and not restated here",
		"overflow": "overflow fate interim: above 10000 value units the display saturates at the top step while the underlying value keeps counting uncapped; no value wraps, truncates or is discarded"}}
const FORM_ROWS := {
	"capacity_cap": {
		"template_form": "cap interim in 70.40 terms, inclusive edge: exactly at capacity is inside, valid and complete, and full for the next admission",
		"below": "below interim: at threshold-1 the subject admits 1 more and renders not full",
		"exactly_at": "exactly at interim: at threshold the subject is full, every existing member renders and acts normally, and no existing member is refused for being the threshold-th member",
		"above": "above interim: threshold+1 is never reached by admission; the extra admission takes the surface overflow fate and the count never exceeds capacity or wraps",
		"approach": "approach pair interim: adding crosses into full at threshold and removing 1 from a full subject frees exactly 1 place, re-adding crosses at the same threshold value; no hysteresis and no latch in words",
		"rounding": "rounding interim: counts are whole members, no rounding, no percentage or ratio edge applies to this row in words",
		"persistence": "capacity and count persist interim as of the saved moment; load never evicts to reach capacity, and a loaded count above the interim cap keeps its members while new admissions refuse until below capacity"},
	"floor": {
		"template_form": "floor interim in 70.40 terms, inclusive edge: exactly at the floor is inside and valid",
		"below": "below interim: below the floor is never reached; removing from the floor refuses and no count or displayed value goes negative or wraps",
		"exactly_at": "exactly at interim: at floor 0 the subject is empty or at its lowest display step, rendered explicitly and never as a negative or missing value",
		"above": "above interim: floor+1 admits, renders and counts normally with no dead band above the floor",
		"approach": "approach pair interim: removing crosses into the floor at 0 and adding crosses out at the same value; no hysteresis, no latch and no dead band in words",
		"rounding": "rounding interim: the floor compares whole counts or whole value units exactly, no rounding choice flips the floor",
		"persistence": "floor state persists interim across save, load, retire and mode transfer without acquiring members or value on reload"},
	"refusal": {
		"template_form": "overflow refusal interim in 70.40 terms: refusal is whole, stated, and never a partial admission",
		"below": "below interim: at threshold-1 admission succeeds and no refusal is shown",
		"exactly_at": "exactly at interim: at threshold existing members stand; the next admission is the refused one, never an existing member",
		"above": "above interim: every further admission while full, or while the occupant queue itself is full at 10 queued claimants, refuses whole with the reason surfaced; refused quantity is stated and nothing is silently dropped",
		"approach": "approach pair interim: removing 1 from a full subject ends refusal for exactly 1 admission at the same threshold; refusal never latches past a freed place and no hysteresis applies in words",
		"rounding": "rounding interim: refusal compares whole counts exactly, no percentage or ratio rounding admits past capacity",
		"persistence": "refusal state is derived from the saved count interim and persists without a saved refusal flag; load admits nobody into a still-full subject"},
	"eviction_or_queue_overflow": {
		"template_form": "overflow queue interim in 70.40 terms, saturation by queueing: eviction is refused as a form on every surface and queueing applies only where this row stands",
		"below": "below interim: at capacity-1 admission is direct and the queue stays empty",
		"exactly_at": "exactly at interim: at capacity the subject is full and the next claimant queues in arrival order",
		"above": "above interim: queued claimants wait in first-in-first-out order, claim vacancies in that order before new direct admissions, and cannot be overtaken; a claimant leaving the queue frees its queue place for the next claimant",
		"approach": "approach pair interim: removing 1 occupant admits exactly the head of the queue at the same threshold value; adding while a queue stands joins the queue tail, never jumps it, and no hysteresis applies in words",
		"rounding": "rounding interim: queue places are whole claimants, no rounding and no ratio edge applies in words",
		"persistence": "queue order persists interim across save, load, retire and mode transfer; load never admits a queued claimant into a still-full subject and never reorders the queue"},
	"truncation": {
		"template_form": "overflow truncation interim in 70.40 terms: rendering truncates, membership never does",
		"below": "below interim: at cap-1 every row renders and no omitted indicator shows",
		"exactly_at": "exactly at interim: at cap 25 rows the list is complete, every row renders, and no omitted indicator shows; exactly-at-cap is never treated as truncated",
		"above": "above interim: at cap+1 the first 25 rows render in list order and the list indicates the omitted quantity, 1 omitted at 26 rows and the exact omitted count thereafter; truncation is never silent",
		"approach": "approach pair interim: removing rows back to 25 restores the complete list with no omitted indicator at the same cap value; no hysteresis and no latch in words",
		"rounding": "rounding interim: omitted quantity is an exact whole-row count, never rounded, estimated or shown as a percentage alone",
		"persistence": "truncation is rendering-only interim: save, load, retire and mode transfer preserve every member, omitted or rendered, and recount nothing past capacity"},
	"display_cliff_or_gradient": {
		"template_form": "cliff interim in 70.40 terms, never a gradient: displayed value wording, quality wording and grouping step at the printed thresholds and nowhere between",
		"below": "below interim: at threshold-1 value units the lower display step shows, at every threshold",
		"exactly_at": "exactly at interim: at exactly 100, 1000 or 10000 value units the upper display step shows; the exact threshold value is included in the upper step, never left in the lower",
		"above": "above interim: at threshold+1 the same upper step shows until the next printed threshold; no unrowed intermediate wording appears",
		"approach": "approach pair interim: value falling back below a threshold returns to the lower step at the same threshold value; no hysteresis, no dead band and no latch in words",
		"rounding": "rounding interim: the underlying value is rounded to the nearest whole value unit, half up, before comparison, so display never flips on an unrowed rounding choice; percentages shown beside a step truncate toward zero to whole percent and never round up into the next step",
		"persistence": "underlying value persists interim as of the saved moment and the display step is re-derived from it on load; save, load, retire and mode transfer never store a stale step as current"}}
const HAZARDS := {
	"assignments_past_capacity_evicting_or_wrapping_unrowed": "repaired",
	"exact_capacity_refusing_contrary_to_rows": "repaired",
	"lists_truncating_silently": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"assignees_capacity_minus_at_plus",
	"occupants_capacity_and_queue",
	"contents_capacity_minus_at_plus",
	"panel_list_cap_and_truncation",
	"value_display_thresholds"]
const SAVE_LOAD := "save, load, retire and mode transfer preserve assignments, occupancy, queues, contents counts and underlying display values as saved interim: no evicting on load, no queued claimant admitted into a still-full subject, no recounting contents past capacity, no queue reordering and no stale display step presented as current"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of the edge only"
const NO_WRAP := "no wraparound, no hysteresis, no dead band and no latch is assumed interim on any row: counts saturate, refuse, queue or truncate exactly as rowed, crossings are the same value from below and from above, and exactly-at-threshold is never merged with merely near"


static func boundary_row(surface: String,
		form: String) -> Dictionary:
	# Prompt 6.14 assertable surface: the full
	# 70.40 boundary tuple for 1 surface
	# crossed with 1 boundary form. Host
	# Prompt 16.24 cited, restated none.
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
	var below := str(f["below"])
	var exactly_at := str(f["exactly_at"])
	var above := str(f["above"])
	var overflow := str(s["overflow"])
	if impossible:
		below = "impossible combination, printed as impossible interim: " \
			+ _impossible_reason(surface, form) \
			+ "; no below-threshold behaviour is printed for an impossible row and no other row's behaviour is borrowed"
		exactly_at = "no exactly-at behaviour interim in words: an impossible row has no threshold crossing and its impossible marking persists"
		above = "no above-threshold behaviour interim in words: an impossible row admits, evicts, queues, truncates and displays nothing"
		overflow = "no overflow fate interim in words: an impossible row discards no quantity and states no fate"
	return {"surface": surface, "form": form,
		"subject_value_class": str(s["subject"]) \
			+ (" (impossible combination, printed as impossible)" if impossible else ""),
		"standing": standing,
		"boundary_form": str(f["template_form"]),
		"threshold_value_unit": str(s["threshold"]),
		"below": below,
		"exactly_at": exactly_at,
		"above": above,
		"approach_pair": str(f["approach"]),
		"boundary_ownership": str(s["ownership"]),
		"overflow_fate": overflow,
		"rounding": str(f["rounding"]),
		"no_wrap_hysteresis_latch": NO_WRAP,
		"persistence": str(f["persistence"]),
		"correction": CORRECTION,
		"feedback_surface": "surface shows whether the " + surface \
			+ " subject is full, who is refused or queued, how much of a list is omitted and which display step each exact value takes, below, exactly at and above the threshold interim; identical boundary rows present identical surfaces and no surface presents interim as classic",
		"save_load_retire_mode_fate": SAVE_LOAD,
		"template_cited": "70.40",
		"host_cited": "16.24",
		"parallel_registers_cited": "140.25 and 444.22 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func _impossible_reason(surface: String,
		form: String) -> String:
	if form == "eviction_or_queue_overflow":
		return "no subject evicts an existing member to admit a new one and the " \
			+ surface + " surface refuses or truncates instead of queueing, so eviction or queue overflow cannot arise here"
	if surface == "assignees":
		return "assignees are capped at 1 and rendered whole, so the " \
			+ form + " form cannot arise on the assignees surface"
	if surface == "panel_list":
		return "a panel list truncates rendering and never refuses, queues or steps its entries, so the " \
			+ form + " form cannot arise on the panel list surface"
	if surface == "value_quality_display":
		return "value and quality display steps and saturates without refusing, queueing or truncating digits, so the " \
			+ form + " form cannot arise on the value display surface"
	return "count composition and value rollup belong to the next prompt's aggregation rows, so the " \
		+ form + " form cannot arise on the " + surface + " surface here"


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check:
	# panels at assignment, occupancy and list
	# capacity-1, capacity and capacity+1,
	# approached by adding and by removing,
	# with threshold-1, threshold and
	# threshold+1 from below and from above
	# as negative controls, never a single
	# undisturbed happy path alone.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged panels at capacity-1, capacity and capacity+1 for assignees, occupants with queue, contents, panel list rows and value display thresholds, each approached by adding and by removing",
			"negative_assertions": [
				"an assignment past capacity evicts an existing member or wraps the count unrowed",
				"an exact-capacity subject refuses an existing member contrary to its rows",
				"a list truncates silently with no omitted quantity indicated",
				"exactly-at-threshold collapses with merely near, or an approach direction is unruled",
				"inclusive and exclusive edges, cliff and gradient, or saturation, wraparound, truncation and refusal collapse without a row",
				"a cap has no overflow fate, hysteresis has 1 crossing value, or ownership is double-counted or unowned",
				"a queued claimant overtakes the queue or is admitted into a still-full subject on load",
				"an interim boundary rule is presented as classic"],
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
			var standing := str(boundary_row(
				surface, form)["standing"])
			counts[standing] = int(counts.get(standing, 0)) + 1
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"rows": SURFACES.size() * FORMS.size(),
		"capacity_cap_rows": int(counts.get("capacity_cap", 0)),
		"list_cap_rows": int(counts.get("list_cap", 0)),
		"saturation_cap_rows": int(counts.get("saturation_cap", 0)),
		"floor_zero_rows": int(counts.get("floor_zero", 0)),
		"display_floor_rows": int(counts.get("display_floor", 0)),
		"refusal_rows": int(counts.get("refusal", 0)),
		"queue_overflow_rows": int(counts.get("queue_overflow", 0)),
		"truncation_rows": int(counts.get("truncation", 0)),
		"display_cliff_rows": int(counts.get("display_cliff", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 \
			or int(c["forms"]) != 6 \
			or int(c["rows"]) != 30 \
			or int(c["capacity_cap_rows"]) != 3 \
			or int(c["list_cap_rows"]) != 1 \
			or int(c["saturation_cap_rows"]) != 1 \
			or int(c["floor_zero_rows"]) != 4 \
			or int(c["display_floor_rows"]) != 1 \
			or int(c["refusal_rows"]) != 3 \
			or int(c["queue_overflow_rows"]) != 1 \
			or int(c["truncation_rows"]) != 3 \
			or int(c["display_cliff_rows"]) != 1 \
			or int(c["impossible_rows"]) != 12 \
			or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 5:
		errs.append("census " + str(c))
	# Every row prints the full 70.40 tuple:
	# subject, boundary form, threshold and
	# unit, below, exactly at and above,
	# approach pair, ownership, overflow
	# fate, rounding, persistence, citations
	# exact.
	for surface in SURFACES:
		for form in FORMS:
			var r := boundary_row(surface, form)
			if str(r["subject_value_class"]).is_empty() \
					or str(r["boundary_form"]).is_empty() \
					or str(r["threshold_value_unit"]).is_empty() \
					or str(r["below"]).is_empty() \
					or str(r["exactly_at"]).is_empty() \
					or str(r["above"]).is_empty() \
					or str(r["approach_pair"]).is_empty() \
					or str(r["boundary_ownership"]).is_empty() \
					or str(r["overflow_fate"]).is_empty() \
					or str(r["rounding"]).is_empty() \
					or not str(r["no_wrap_hysteresis_latch"]).contains("no wraparound") \
					or str(r["persistence"]).is_empty() \
					or not str(r["correction"]).contains("supersede") \
					or str(r["feedback_surface"]).is_empty() \
					or not str(r["save_load_retire_mode_fate"]).contains("no evicting on load") \
					or str(r["template_cited"]) != "70.40" \
					or str(r["host_cited"]) != "16.24" \
					or r["verify"] != [VRF_ID] \
					or not bool(r["interim"]):
				errs.append("tuple " + surface + form)
	# Samples: exact capacity is full but
	# valid, overflow refuses or queues whole
	# and never evicts or wraps, truncation
	# states the omitted quantity, display
	# cliffs include the exact threshold in
	# the upper step, and impossible rows
	# print impossible.
	var assign_cap := boundary_row("assignees", "capacity_cap")
	if str(assign_cap["standing"]) != "capacity_cap" \
			or not str(assign_cap["exactly_at"]).contains("full") \
			or not str(assign_cap["overflow_fate"]).contains("refused whole") \
			or not str(assign_cap["overflow_fate"]).contains("no member is evicted"):
		errs.append("assignee cap")
	var occ_queue := boundary_row("occupants", "eviction_or_queue_overflow")
	if str(occ_queue["standing"]) != "queue_overflow" \
			or not str(occ_queue["above"]).contains("cannot be overtaken") \
			or not str(occ_queue["overflow_fate"]).contains("never admitted into a still-full subject"):
		errs.append("occupant queue")
	var list_trunc := boundary_row("panel_list", "truncation")
	if str(list_trunc["standing"]) != "truncation" \
			or not str(list_trunc["exactly_at"]).contains("complete") \
			or not str(list_trunc["above"]).contains("omitted quantity") \
			or not str(list_trunc["above"]).contains("never silent"):
		errs.append("list truncation")
	var cliff := boundary_row("value_quality_display", "display_cliff_or_gradient")
	if str(cliff["standing"]) != "display_cliff" \
			or not str(cliff["exactly_at"]).contains("upper display step") \
			or not str(cliff["rounding"]).contains("half up"):
		errs.append("display cliff")
	if str(boundary_row("assignees", "truncation")["standing"]) != "impossible" \
			or str(boundary_row("panel_list", "refusal")["standing"]) != "impossible" \
			or str(boundary_row("value_quality_display", "refusal")["standing"]) != "impossible" \
			or str(boundary_row("contents", "eviction_or_queue_overflow")["standing"]) != "impossible":
		errs.append("impossible rows")
	if str(boundary_row("nope", "capacity_cap")["standing"]) \
			!= "rejected_unknown_surface" \
			or str(boundary_row("assignees", "nope")["standing"]) \
			!= "rejected_unknown_form":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
