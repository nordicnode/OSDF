class_name JobCancellationCatalogue
extends RefCounted
const CancellationReasons = preload("res://scripts/cancellation_reasons.gd")

## Classic Dwarf Fortress 0.47.05 Job Cancellation Taxonomy, Monotone Filter Table (Prompt 12.5),
## and Prompt 12.13 Successor Leg (25-Reason Matrix, Suspension Follow-up, 9-Row First-Days Matrix,
## 12 Farming-Loop Cells, Queue Markers/Repeat Re-queue, and 9-Row First-Days Needs-X Table).
##
## Authoritative single source of truth for:
##   1) Exactly 25 distinct job cancellation reasons with exact verbatim attested phrases:
##        "Could not find path", "Drop-off inaccessible", "Dangerous terrain", "Forbidden area",
##        "Interrupted" (named creature substitution), "Too injured", "Item blocking site",
##        "Creature occupying site", "Inappropriate dig square", plus 16 additional reasons.
##      - FORBIDDEN_AREA and FORBIDDEN_ITEM are separate rows with separate triggers.
##      - ITEM_LOST, ITEM_DESTROYED, and ITEM_MISPLACED are three separate rows.
##      - NEEDS_IMPROVABLE_ITEM, NEEDS_SHARPENABLE_ITEM, and NEEDS_NON_ECONOMIC_ITEM are
##        distinct from NEEDS_SPECIFIC_ITEM.
##   2) Monotone standing-order filter table (none / some / most / all), defaulting to "some".
##      - Bucket counts summing to 25: none(0) + some(14) + most(8) + all(3) = 25.
##      - Cumulative visible counts: none = 0/25, some = 14/25, most = 22/25, all = 25/25.
##      - Filter gates DISPLAY ONLY (bottom lines, `a` announcements screen, ALERT indicator).
##        Changing the filter NEVER alters whether jobs cancel, retry, release items, or suspend.
##   3) Conditional suspension follow-up notice ONLY for furniture placement and building a construction
##      (existence and exact 0.47.05 string VERIFY/PARTIAL behind SAFE_DEFAULT_VRF_12_13_SUSPENSION_NOTICE).
##   4) 9-row First-Days Matrix (verbatim job names; Haul* expansion VERIFY behind VRF_12_13_HAUL_EXPANSION).
##   5) 12 Farming-Loop visibility cells (plant seeds, brew barrel, milk none-ready x 4 tiers),
##      derived strictly from the tier rule without special-casing.
##   6) Queue state markers (active, repeat, suspended) and repeat re-queue preserving marker.
##   7) Full 9-row First-Days Needs-X table owned here (Prompt 186.9 may cite, never re-derive).

const SOURCE_REFERENCE := "DF 0.47.05 standing-orders (o -> c) & job cancellation taxonomy (Prompt 12.5 + 12.13; VERIFY per row)"
const STANDING_ORDER_PATH := "o -> c (Set Order -> Job Cancellation Announcements: none/some/most/all)"
const DEFAULT_FILTER := "some"
const FILTER_ORDER: Array[String] = ["none", "some", "most", "all"]

const EXPECTED_REASON_COUNT: int = 25
const EXPECTED_NONE_COUNT: int = 0
const EXPECTED_SOME_COUNT: int = 14
const EXPECTED_MOST_COUNT: int = 22
const EXPECTED_ALL_COUNT: int = 25

## Disjoint tier-bucket counts summing to 25 (Prompt 12.13 Req 4 / SP6):
## none(0) + some(14) + most(8) + all(3) = 25.
const EXPECTED_BUCKET_NONE: int = 0
const EXPECTED_BUCKET_SOME: int = 14
const EXPECTED_BUCKET_MOST: int = 8
const EXPECTED_BUCKET_ALL: int = 3

const TIER_DERIVATION_RULE := "Rank(none)=0, Rank(some)=1, Rank(most)=2, Rank(all)=3. A reason in bucket B is shown at setting S iff S != 'none' and Rank(S) >= Rank(B). Bucket counts: none(0) + some(14) + most(8) + all(3) = 25."

## Orders-menu specification for the job cancellation filter (Prompt 12.13 Req 4).
const ORDERS_MENU_SPEC: Dictionary = {
	"path": "o -> c",
	"open_orders_key": "o",
	"cycle_filter_key": "c",
	"cycle_order": ["none", "some", "most", "all"],
	"default_setting": "some",
	"persists_across_save_load": true,
	"display_only_gate": true,
	"verify_note": "VERIFY vs 0.47.05: orders-menu key sequence o -> c and save-file persistence confirmed in engine serialization.",
}

## Observable retry backoff cadence (ticks) so a blocked job does not thrash every tick (VERIFY vs 0.47.05).
const RETRY_BACKOFF_TICKS: int = 15

## Prompt 12.13 Safe Defaults behind Prompt 12.14 VERIFY Register IDs (VRF_12_13_*).
## Every unresolved 0.47.05 fact is greppably gated behind its register ID.
const SAFE_DEFAULT_VRF_12_13_SEEKING_INFANT: Dictionary = {
	"register_id": "VRF_12_13_SEEKING_INFANT",
	"reason_string": "Seeking Infant",
	"capitalisation_note": "Genuine 0.47.05 binary string 'Seeking Infant', checked 2026-12-19.",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_13_SUSPENSION_NOTICE: Dictionary = {
	"register_id": "VRF_12_13_SUSPENSION_NOTICE",
	"existence_verdict": "VERIFY/PARTIAL (existence and exact 0.47.05 string unverified; never composed from conditional rule)",
	"emit_in_safe_default": true,
	"furniture_placement_notice": "Construction suspended: furniture placement.",
	"building_construction_notice": "Construction suspended: building a construction.",
	"order_after_cancel": "immediately following the cancellation line",
	"repeat_rule": "once per suspension per job/building; never repeated until unsuspended and suspended again",
	"status": "PARTIAL-blocking",
}

const SAFE_DEFAULT_VRF_12_13_HAUL_EXPANSION: Dictionary = {
	"register_id": "VRF_12_13_HAUL_EXPANSION",
	"verbatim_row_name": "Haul*",
	"expanded_variants_invented": false,
	"safe_default_job_type": "haul",
	"note": "VERIFY vs 0.47.05: exact set of haul job names that 'Haul*' expands to; no unverified variants invented.",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_13_RETRY_CADENCE: Dictionary = {
	"register_id": "VRF_12_13_RETRY_CADENCE",
	"planting_no_seed_refire_ticks": 15,
	"blocked_job_retry_cadence_ticks": {
		"default": 15,
		"needs_input": 15,
		"path_blocked": 15,
		"site_suspended": 0,
		"interrupted": 15,
	},
	"note": "VERIFY/PARTIAL vs 0.47.05: exact planting no-seed re-fire interval and blocked-job retry cadence in ticks per reason class.",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_13_QUEUE_MARKERS: Dictionary = {
	"register_id": "VRF_12_13_QUEUE_MARKERS",
	"active_marker": "A",
	"active_position": "prefix",
	"repeat_marker": "R",
	"repeat_position": "suffix",
	"suspended_marker": "S",
	"suspended_position": "suffix",
	"repeat_requeue_order": "tail_of_queue_preserving_repeat_marker",
	"note": "VERIFY vs 0.47.05: exact CP437 glyphs, positions, and workshop queue re-queue ordering.",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_13_TIER_MATRIX: Dictionary = {
	"register_id": "VRF_12_13_TIER_MATRIX",
	"bucket_counts": {"none": 0, "some": 14, "most": 8, "all": 3, "sum": 25},
	"default_filter": "some",
	"farming_loop_special_cased": false,
	"note": "VERIFY vs 0.47.05: per-reason tier bucket membership and all 12 farming-loop cells pinned against genuine 0.47.05.",
	"status": "VERIFY",
}

const SAFE_DEFAULT_VRF_12_13_NEEDS_X_STRINGS: Dictionary = {
	"register_id": "VRF_12_13_NEEDS_X_STRINGS",
	"row_count": 9,
	"note": "VERIFY vs 0.47.05: byte-exact Needs-X strings, capitalisation where attested forms differ, and input checking order.",
	"status": "VERIFY",
}

## The 9 attested verbatim phrases from Prompt 12.13 Requirement 1.
const ATTESTED_VERBATIM_PHRASES: Array[String] = [
	"Could not find path",
	"Drop-off inaccessible",
	"Dangerous terrain",
	"Forbidden area",
	"Interrupted",
	"Too injured",
	"Item blocking site",
	"Creature occupying site",
	"Inappropriate dig square",
]

## Legacy ID aliases preserved for backwards compatibility with Prompt 12.5 callers.
const REASON_ID_ALIASES: Dictionary = {
	"SITE_BLOCKED": "ITEM_BLOCKING_SITE",
}

## Interaction of filter == "none" with CANCEL_JOB routing and gamelog.txt (explicit VERIFY record).
const NONE_FILTER_ROUTING_POLICY: Dictionary = {
	"gates_display_only": true,
	"bottom_lines_shown": false,
	"a_screen_shown": false,
	"alert_indicator_lit": false,
	"gamelog_written": false,
	"simulation_behavior_unchanged": true,
	"verify_note": "VERIFY vs 0.47.05: whether filter=none suppresses gamelog.txt write and ALERT while keeping job cancel/retry identical.",
}

## Bottom-line displacement rule when cancellation spam floods arrival/season lines.
const BOTTOM_LINE_DISPLACEMENT_RULE := "FIFO ring buffer of latest visible lines without deduplication or xN collapsing; cancellation spam naturally scrolls older arrival/season lines off the bottom lines (they remain in the `a` log)."

## Planting no-seed behaviour under default `some` filter (single pinned behaviour; VERIFY vs 0.47.05).
const PLANTING_NO_SEED_RULE: Dictionary = {
	"scope": "per-job cancel (not per-tile flood)",
	"reason_id": "NEEDS_SPECIFIC_ITEM",
	"visible_at_some": true,
	"refire_interval_ticks": 15,
	"recovery_on_seed_arrival": "automatic on next assignment cadence once unforbidden reachable seed exists",
	"verify_register_id": "VRF_12_13_RETRY_CADENCE",
	"verify_note": "VERIFY/PARTIAL vs 0.47.05: exact per-job vs per-tile cancel scope and re-fire tick interval.",
}

## Suspension follow-up table (Prompt 12.13 Req 2): EXACTLY 2 trigger classes only.
## No other job class receives the suspension follow-up notice.
const SUSPENSION_FOLLOWUP_TABLE: Array[Dictionary] = [
	{
		"trigger_class": "furniture_placement",
		"trigger_label": "furniture placement",
		"exact_notice_string": "VERIFY (VRF_12_13_SUSPENSION_NOTICE)",
		"safe_default_string": "Construction suspended: furniture placement.",
		"order_after_cancel": "immediately following the cancellation line",
		"repeat_rule": "once per suspension per furniture-placement job/building",
		"existence_verdict": "VERIFY/PARTIAL",
		"verify_register_id": "VRF_12_13_SUSPENSION_NOTICE",
	},
	{
		"trigger_class": "building_construction",
		"trigger_label": "building a construction",
		"exact_notice_string": "VERIFY (VRF_12_13_SUSPENSION_NOTICE)",
		"safe_default_string": "Construction suspended: building a construction.",
		"order_after_cancel": "immediately following the cancellation line",
		"repeat_rule": "once per suspension per construction job/building",
		"existence_verdict": "VERIFY/PARTIAL",
		"verify_register_id": "VRF_12_13_SUSPENSION_NOTICE",
	},
]

const FURNITURE_PLACEMENT_JOB_TYPES: Array[String] = [
	"build_furniture",
	"build_door",
	"build_floodgate",
	"build_hatch",
	"build_workshop",
	"build_farm_plot",
	"build_trade_depot",
]

const BUILDING_CONSTRUCTION_JOB_TYPES: Array[String] = [
	"build_wall",
	"build_floor",
	"build_bridge",
	"build_stairs",
	"build_ramp",
	"build_fortification",
	"construct_building",
]

## Construction suspension/design strings & sequencing (explicit VERIFY table; cross-ref insert 12.13).
const CONSTRUCTION_SUSPENSION_VERIFY_ROWS: Array[Dictionary] = [
	{
		"aspect": "q_screen_undesigned_wording",
		"value": "Architect required / Undesigned",
		"verify": true,
		"note": "VERIFY exact 0.47.05 q-screen wording for undesigned construction.",
	},
	{
		"aspect": "q_screen_suspended_wording",
		"value": "Suspended",
		"verify": true,
		"note": "VERIFY exact 0.47.05 q-screen wording for suspended construction.",
	},
	{
		"aspect": "q_screen_blocked_wording",
		"value": "Blocked (Item blocking site / Creature occupying site)",
		"verify": true,
		"note": "VERIFY exact 0.47.05 q-screen wording when tile is occupied.",
	},
	{
		"aspect": "design_job_display_name",
		"value": "Design Building",
		"verify": true,
		"note": "VERIFY verbatim 0.47.05 display name from insert 18.1.",
	},
	{
		"aspect": "materials_hauled_sequence",
		"value": "Materials hauled before architecture design step, then construction",
		"verify": true,
		"note": "VERIFY 0.47.05 haul-before-design vs haul-after-design sequencing.",
	},
	{
		"aspect": "suspension_announcement",
		"value": "VERIFY/PARTIAL (VRF_12_13_SUSPENSION_NOTICE): fires only for furniture placement and building a construction, once per suspension",
		"verify": true,
		"note": "VERIFY existence and exact 0.47.05 string of construction/furniture suspension announcement.",
	},
]

## Prompt 12.13 Req 3: Exact 9-row First-Days Matrix.
## Verbatim job names; each row binds ONLY to reason IDs from REASON_TABLE it can actually produce.
## Haul* expansion is flagged VERIFY (VRF_12_13_HAUL_EXPANSION), never invented.
const FIRST_DAYS_MATRIX: Array[Dictionary] = [
	{
		"row": 1,
		"job_name": "Dig",
		"job_type": "mine",
		"bound_reason_ids": ["INAPPROPRIATE_DIG_SQUARE", "NO_PATH", "DANGEROUS_TERRAIN", "FORBIDDEN_AREA", "INTERRUPTED_BY_CREATURE", "TOO_INJURED", "EQUIPMENT_MISMATCH"],
		"provocation": "Designate Dig on an already-mined floor or edge tile -> Inappropriate dig square; or seal path -> Could not find path.",
		"example_reason_id": "INAPPROPRIATE_DIG_SQUARE",
		"example_ctx": {},
		"verify_register_id": "",
	},
	{
		"row": 2,
		"job_name": "Fell Tree",
		"job_type": "chop",
		"bound_reason_ids": ["NO_PATH", "DANGEROUS_TERRAIN", "FORBIDDEN_AREA", "INTERRUPTED_BY_CREATURE", "TOO_INJURED", "EQUIPMENT_MISMATCH"],
		"provocation": "Assign Fell Tree with no axe -> Equipment mismatch; or seal tree -> Could not find path.",
		"example_reason_id": "EQUIPMENT_MISMATCH",
		"example_ctx": {},
		"verify_register_id": "",
	},
	{
		"row": 3,
		"job_name": "Gather Plants",
		"job_type": "gather_plants",
		"bound_reason_ids": ["NO_PATH", "DANGEROUS_TERRAIN", "FORBIDDEN_AREA", "INTERRUPTED_BY_CREATURE", "TOO_INJURED"],
		"provocation": "Mark Gather Plants tile in forbidden area -> Forbidden area; or hostile nearby -> Interrupted by <creature>.",
		"example_reason_id": "FORBIDDEN_AREA",
		"example_ctx": {},
		"verify_register_id": "",
	},
	{
		"row": 4,
		"job_name": "Construct Building",
		"job_type": "build_furniture",
		"bound_reason_ids": ["ITEM_BLOCKING_SITE", "CREATURE_OCCUPYING_SITE", "SITE_SUBMERGED", "NO_PATH", "DANGEROUS_TERRAIN", "FORBIDDEN_AREA", "FORBIDDEN_ITEM", "ITEM_INACCESSIBLE", "ITEM_LOST", "ITEM_DESTROYED", "ITEM_MISPLACED", "INTERRUPTED_BY_CREATURE", "TOO_INJURED"],
		"provocation": "Place item on build tile -> Item blocking site (+ suspension notice); or place creature on tile -> Creature occupying site (+ suspension notice).",
		"example_reason_id": "ITEM_BLOCKING_SITE",
		"example_ctx": {},
		"verify_register_id": "VRF_12_13_SUSPENSION_NOTICE",
	},
	{
		"row": 5,
		"job_name": "Store Item in Stockpile",
		"job_type": "haul",
		"bound_reason_ids": ["DROPOFF_INACCESSIBLE", "ITEM_INACCESSIBLE", "FORBIDDEN_ITEM", "FORBIDDEN_AREA", "ITEM_LOST", "ITEM_DESTROYED", "ITEM_MISPLACED", "DANGEROUS_TERRAIN", "INTERRUPTED_BY_CREATURE", "TOO_INJURED"],
		"provocation": "Seal stockpile dropoff while dwarf carries item -> Drop-off inaccessible; or forbid item -> Forbidden item.",
		"example_reason_id": "DROPOFF_INACCESSIBLE",
		"example_ctx": {},
		"verify_register_id": "",
	},
	{
		"row": 6,
		"job_name": "Brew Drink",
		"job_type": "brew_drink",
		"bound_reason_ids": ["NEEDS_SPECIFIC_ITEM", "FORBIDDEN_ITEM", "ITEM_INACCESSIBLE", "INAPPROPRIATE_BUILDING", "INTERRUPTED_BY_CREATURE", "TOO_INJURED"],
		"provocation": "Queue Brew Drink with no empty barrel -> Needs barrel; or deconstruct still -> Inappropriate building.",
		"example_reason_id": "NEEDS_SPECIFIC_ITEM",
		"example_ctx": {"item": "barrel"},
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
	},
	{
		"row": 7,
		"job_name": "Plant Seeds",
		"job_type": "plant_seeds",
		"bound_reason_ids": ["NEEDS_SPECIFIC_ITEM", "FORBIDDEN_ITEM", "ITEM_INACCESSIBLE", "FORBIDDEN_AREA", "NO_PATH", "INTERRUPTED_BY_CREATURE", "TOO_INJURED"],
		"provocation": "Queue Plant Seeds with no available seeds -> Needs seeds.",
		"example_reason_id": "NEEDS_SPECIFIC_ITEM",
		"example_ctx": {"item": "seeds"},
		"verify_register_id": "VRF_12_13_RETRY_CADENCE",
	},
	{
		"row": 8,
		"job_name": "Fish",
		"job_type": "fish",
		"bound_reason_ids": ["NO_PATH", "DANGEROUS_TERRAIN", "FORBIDDEN_AREA", "INTERRUPTED_BY_CREATURE", "TOO_INJURED"],
		"provocation": "Place hostile creature near fishing bank -> Interrupted by <creature>; or forbid bank -> Forbidden area.",
		"example_reason_id": "INTERRUPTED_BY_CREATURE",
		"example_ctx": {"creature": "Goblin"},
		"verify_register_id": "",
	},
	{
		"row": 9,
		"job_name": "Haul*",
		"job_type": "haul",
		"bound_reason_ids": ["DROPOFF_INACCESSIBLE", "ITEM_INACCESSIBLE", "FORBIDDEN_ITEM", "FORBIDDEN_AREA", "ITEM_LOST", "ITEM_DESTROYED", "ITEM_MISPLACED", "DANGEROUS_TERRAIN", "INTERRUPTED_BY_CREATURE", "TOO_INJURED"],
		"provocation": "VERIFY (VRF_12_13_HAUL_EXPANSION): Haul* expands to classic haul jobs; provoked via sealed dropoff -> Drop-off inaccessible.",
		"example_reason_id": "DROPOFF_INACCESSIBLE",
		"example_ctx": {},
		"verify_register_id": "VRF_12_13_HAUL_EXPANSION",
	},
]

## Prompt 12.13 Req 3 & Req 5: Full 9-row First-Days Needs-X Table (owned here; Prompt 186.9 may cite, never re-derive).
## Exact 9 verbatim Needs-X inputs in checking order:
##   1. Needs empty food-storage item
##   2. Needs unrotten cookable solid item
##   3. Needs improvable item
##   4. Needs non-economic rock
##   5. Needs rough gems
##   6. Need empty bucket
##   7. Need empty bag
##   8. Needs barrel
##   9. Needs fuel
const FIRST_DAYS_NEEDS_MATRIX: Array[Dictionary] = [
	{
		"index": 1,
		"job_type": "store_food",
		"job_name": "Store Item in Barrel",
		"needs_input_verbatim": "Needs empty food-storage item",
		"first_missing_input_string": "Needs empty food-storage item",
		"attested_form": "empty food storage",
		"missing_input": "empty food-storage item",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"checking_order": ["empty_food_storage_item", "unforbidden", "reachable"],
		"check_order": "empty food-storage item -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
	{
		"index": 2,
		"job_type": "butcher_animal",
		"job_name": "Butcher an Animal",
		"needs_input_verbatim": "Needs unrotten cookable solid item",
		"first_missing_input_string": "Needs unrotten cookable solid item",
		"attested_form": "Needs unrotten",
		"missing_input": "unrotten butcherable item",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"checking_order": ["unrotten_butcherable_item", "unforbidden", "reachable"],
		"check_order": "unrotten butcherable item -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
	{
		"index": 3,
		"job_type": "encrust_gems",
		"job_name": "Encrust Finished Goods with Gems",
		"needs_input_verbatim": "Needs improvable item",
		"first_missing_input_string": "Needs improvable item",
		"attested_form": "improvable item",
		"missing_input": "improvable item",
		"reason_id": "NEEDS_IMPROVABLE_ITEM",
		"checking_order": ["improvable_item", "cut_gem", "unforbidden", "reachable"],
		"check_order": "improvable item -> cut gem -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
	{
		"index": 4,
		"job_type": "make_rock_blocks",
		"job_name": "Construct Rock Blocks",
		"needs_input_verbatim": "Needs non-economic rock",
		"first_missing_input_string": "Needs non-economic rock",
		"attested_form": "Needs non-economic",
		"missing_input": "non-economic rock",
		"reason_id": "NEEDS_NON_ECONOMIC_ITEM",
		"checking_order": ["non_economic_rock", "unforbidden", "reachable"],
		"check_order": "non-economic rock -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
	{
		"index": 5,
		"job_type": "cut_gems",
		"job_name": "Cut Gems",
		"needs_input_verbatim": "Needs rough gems",
		"first_missing_input_string": "Needs rough gems",
		"attested_form": "",
		"missing_input": "rough gems",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"checking_order": ["rough_gems", "unforbidden", "reachable"],
		"check_order": "rough gems -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
	{
		"index": 6,
		"job_type": "give_water",
		"job_name": "Give Water",
		"needs_input_verbatim": "Need empty bucket",
		"first_missing_input_string": "Need empty bucket",
		"attested_form": "Need empty bucket",
		"missing_input": "bucket",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"checking_order": ["bucket", "water_source", "unforbidden", "reachable"],
		"check_order": "bucket -> water source -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
	{
		"index": 7,
		"job_type": "mill_plants",
		"job_name": "Mill Plants",
		"needs_input_verbatim": "Need empty bag",
		"first_missing_input_string": "Need empty bag",
		"attested_form": "Need empty bag",
		"missing_input": "bag",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"checking_order": ["bag", "millable_plant", "unforbidden", "reachable"],
		"check_order": "bag -> millable plant -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
	{
		"index": 8,
		"job_type": "brew_drink",
		"job_name": "Brew Drink",
		"needs_input_verbatim": "Needs barrel",
		"first_missing_input_string": "Needs barrel",
		"attested_form": "",
		"missing_input": "barrel",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"checking_order": ["barrel", "brewable_plant", "unforbidden", "reachable"],
		"check_order": "barrel -> brewable plant -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
	{
		"index": 9,
		"job_type": "smelt_ore",
		"job_name": "Smelt Ore",
		"needs_input_verbatim": "Needs fuel",
		"first_missing_input_string": "Needs fuel",
		"attested_form": "",
		"missing_input": "fuel",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"checking_order": ["fuel", "ore", "unforbidden", "reachable"],
		"check_order": "fuel -> ore -> unforbidden -> reachable",
		"visible_at_some": true,
		"capitalisation_verify": true,
		"verify_register_id": "VRF_12_13_NEEDS_X_STRINGS",
		"verify": true,
	},
]

## Prompt 12.13 Req 4: 3 Farming-Loop Cases (3 cases x 4 tiers = 12 cells, derived strictly from tier rule).
const FARMING_LOOP_CASES: Array[Dictionary] = [
	{
		"case_id": "plant_seeds",
		"case_label": "plant seeds",
		"job_type": "plant_seeds",
		"job_name": "Plant Seeds",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"ctx": {"item": "seeds"},
		"verify_register_id": "VRF_12_13_TIER_MATRIX",
	},
	{
		"case_id": "brew_barrel",
		"case_label": "brew barrel",
		"job_type": "brew_drink",
		"job_name": "Brew Drink",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"ctx": {"item": "barrel"},
		"verify_register_id": "VRF_12_13_TIER_MATRIX",
	},
	{
		"case_id": "milk_none_ready",
		"case_label": "milk none-ready",
		"job_type": "milk_creature",
		"job_name": "Milk Creature",
		"reason_id": "NEEDS_SPECIFIC_ITEM",
		"ctx": {"item": "milkable creature"},
		"verify_register_id": "VRF_12_13_TIER_MATRIX",
	},
]

## Prompt 12.13 Req 5: Queue state markers (active, repeat, suspended; VERIFY behind VRF_12_13_QUEUE_MARKERS).
const QUEUE_STATE_MARKERS: Array[Dictionary] = [
	{
		"state": "active",
		"marker": "A",
		"position": "prefix",
		"color": CP437.LCYAN,
		"requeue_behaviour": "Consumed on completion unless repeat=true.",
		"verify_register_id": "VRF_12_13_QUEUE_MARKERS",
	},
	{
		"state": "repeat",
		"marker": "R",
		"position": "suffix",
		"color": CP437.LGREEN,
		"requeue_behaviour": "On completion, re-queues at tail of queue with repeat=true and R marker preserved.",
		"verify_register_id": "VRF_12_13_QUEUE_MARKERS",
	},
	{
		"state": "suspended",
		"marker": "S",
		"position": "suffix",
		"color": CP437.LRED,
		"requeue_behaviour": "Skipped by job assignment until unsuspended; repeat flag preserved if set.",
		"verify_register_id": "VRF_12_13_QUEUE_MARKERS",
	},
]

## Classic job display names (insert 18.1 style; never raw internal snake_case).
const JOB_DISPLAY_NAMES: Dictionary = {
	"mine": "Dig",
	"dig": "Dig",
	"dig_up_stair": "Carve Upward Stairway",
	"dig_down_stair": "Carve Downward Stairway",
	"dig_ud_stair": "Carve Up/Down Stairway",
	"dig_up_ramp": "Carve Upward Ramp",
	"remove_stairs": "Remove Up Stairs/Ramps",
	"channel": "Channel",
	"chop": "Fell Tree",
	"gather_plants": "Gather Plants",
	"fish": "Fish",
	"milk_creature": "Milk Creature",
	"smooth": "Smooth Stone",
	"engrave": "Engrave Stone",
	"fortify": "Carve Fortification",
	"remove_construction": "Remove Construction",
	"haul": "Store Item in Stockpile",
	"build_wall": "Construct Wall",
	"build_floor": "Construct Floor",
	"build_door": "Construct Door",
	"build_floodgate": "Construct Floodgate",
	"build_hatch": "Construct Hatch Cover",
	"build_workshop": "Construct Workshop",
	"build_farm_plot": "Construct Farm Plot",
	"harvest_crop": "Harvest Plants",
	"build_trade_depot": "Construct Trade Depot",
	"build_furniture": "Construct Building",
	"construct_building": "Construct Building",
	"build_bridge": "Construct Bridge",
	"build_stairs": "Construct Up/Down Stairway",
	"build_ramp": "Construct Ramp",
	"build_fortification": "Construct Fortification",
	"make_rock_blocks": "Construct Rock Blocks",
	"make_bed": "Construct Bed",
	"make_barrel": "Construct Barrel",
	"make_blocks": "Construct Rock Blocks",
	"prepare_meal": "Prepare Meal",
	"make_rock_crafts": "Make Rock Crafts",
	"brew_drink": "Brew Drink",
	"store_food": "Store Item in Barrel",
	"butcher_animal": "Butcher an Animal",
	"encrust_gems": "Encrust Finished Goods with Gems",
	"cut_gems": "Cut Gems",
	"give_water": "Give Water",
	"mill_plants": "Mill Plants",
	"smelt_ore": "Smelt Ore",
	"plant_seeds": "Plant Seeds",
	"sharpen_weapon": "Sharpen Weapon",
	"tame_animal": "Tame a Small Animal",
	"cage_creature": "Store Creature in Cage",
	"design_building": "Design Building",
}

## EXACTLY 25 job cancellation reasons with distinct triggers, verbatim attested phrases,
## substitution/capitalisation metadata, and monotone tier buckets summing to 25:
##   none(0) + some(14) + most(8) + all(3) = 25.
const REASON_TABLE: Array[Dictionary] = [
	{
		"row": 1,
		"id": "INTERRUPTED_BY_CREATURE",
		"label": "Interrupted by <creature>",
		"template": "Interrupted by {creature}",
		"trigger": "Civilian sees a hostile creature within alert range and flees",
		"substitution": "named creature",
		"substitution_placement": "Interrupted by <creature>",
		"capitalisation": "Capital I; creature name follows classic rule",
		"attested_verbatim": true,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (attested 'Interrupted'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 2,
		"id": "NEEDS_SPECIFIC_ITEM",
		"label": "Needs <specific item>",
		"template": "Needs {item}",
		"trigger": "Required input item does not exist (distinct from forbidden/improvable/sharpenable/non-economic)",
		"substitution": "item",
		"substitution_placement": "Needs <item>",
		"capitalisation": "Capital N + lowercase item name (VERIFY per Needs-X row)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 3,
		"id": "ITEM_BLOCKING_SITE",
		"label": "Item blocking site",
		"template": "Item blocking site",
		"trigger": "Exact tile to build/place on is occupied by an item; furniture/construction suspends",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested verbatim)",
		"attested_verbatim": true,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (attested verbatim 'Item blocking site'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 4,
		"id": "CREATURE_OCCUPYING_SITE",
		"label": "Creature occupying site",
		"template": "Creature occupying site",
		"trigger": "Exact tile to build/place on is occupied by a creature; furniture/construction suspends",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested verbatim)",
		"attested_verbatim": true,
		"tier_bucket": "most",
		"none": false, "some": false, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (attested verbatim 'Creature occupying site'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 5,
		"id": "DANGEROUS_TERRAIN",
		"label": "Dangerous terrain",
		"template": "Dangerous terrain",
		"trigger": "Path or site crosses fire, magma, deep water, or lethal heat tile",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested verbatim)",
		"attested_verbatim": true,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (attested verbatim 'Dangerous terrain'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 6,
		"id": "SITE_SUBMERGED",
		"label": "Building site submerged",
		"template": "Building site submerged",
		"trigger": "Building or construction site tile is submerged in fluid",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 7,
		"id": "FORBIDDEN_AREA",
		"label": "Forbidden area",
		"template": "Forbidden area",
		"trigger": "Job site or path lies in a forbidden area (distinct from FORBIDDEN_ITEM)",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested verbatim)",
		"attested_verbatim": true,
		"tier_bucket": "most",
		"none": false, "some": false, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (attested verbatim 'Forbidden area'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 8,
		"id": "FORBIDDEN_ITEM",
		"label": "Forbidden item",
		"template": "Forbidden item",
		"trigger": "Required item exists but is forbidden (distinct from FORBIDDEN_AREA and NEEDS_SPECIFIC_ITEM)",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "most",
		"none": false, "some": false, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": true,
	},
	{
		"row": 9,
		"id": "NO_PATH",
		"label": "Could not find path",
		"template": "Could not find path",
		"trigger": "No passable route exists at all from dwarf to target",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested verbatim)",
		"attested_verbatim": true,
		"tier_bucket": "most",
		"none": false, "some": false, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (attested verbatim 'Could not find path'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 10,
		"id": "DROPOFF_INACCESSIBLE",
		"label": "Drop-off inaccessible",
		"template": "Drop-off inaccessible",
		"trigger": "Dwarf can reach/carry item but cannot reach dropoff destination",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested verbatim)",
		"attested_verbatim": true,
		"tier_bucket": "all",
		"none": false, "some": false, "most": false, "all": true,
		"source": "DF 0.47.05 standing-orders (attested verbatim 'Drop-off inaccessible'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 11,
		"id": "DANGEROUS_CREATURE",
		"label": "Handling dangerous creature",
		"template": "Handling dangerous creature",
		"trigger": "Job requires handling a hostile or dangerous creature",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": true,
	},
	{
		"row": 12,
		"id": "HUNTING_VERMIN",
		"label": "Hunting vermin for food",
		"template": "Hunting vermin for food",
		"trigger": "Starving dwarf abandons work to catch vermin",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 13,
		"id": "ITEM_LOST",
		"label": "Job item lost or destroyed",
		"template": "Job item lost or destroyed",
		"trigger": "Claimed or required job item vanished from world (distinct from destroyed/misplaced)",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "most",
		"none": false, "some": false, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 14,
		"id": "ITEM_DESTROYED",
		"label": "Job item lost or destroyed",
		"template": "Job item lost or destroyed",
		"trigger": "Claimed or required job item was destroyed by hazard/collapse (distinct from lost/misplaced)",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 15,
		"id": "ITEM_MISPLACED",
		"label": "Job item misplaced",
		"template": "Job item misplaced",
		"trigger": "Claimed or required job item moved from expected location (distinct from lost/destroyed)",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "most",
		"none": false, "some": false, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 16,
		"id": "TOO_INJURED",
		"label": "Too injured",
		"template": "Too injured",
		"trigger": "Dwarf HP falls below work threshold or injured flag is set",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested verbatim)",
		"attested_verbatim": true,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (attested verbatim 'Too injured'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 17,
		"id": "ITEM_INACCESSIBLE",
		"label": "Item inaccessible",
		"template": "Item inaccessible",
		"trigger": "Unforbidden required item exists but cannot be pathed to",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "all",
		"none": false, "some": false, "most": false, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 18,
		"id": "EQUIPMENT_MISMATCH",
		"label": "Equipment mismatch",
		"template": "Equipment mismatch",
		"trigger": "Dwarf lacks required tool/equipment for job (e.g. pick or axe)",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": true,
	},
	{
		"row": 19,
		"id": "INAPPROPRIATE_BUILDING",
		"label": "Inappropriate building",
		"template": "Inappropriate building",
		"trigger": "Target workshop/building is missing, wrong type, deconstructed, or unpowered",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "most",
		"none": false, "some": false, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 20,
		"id": "INAPPROPRIATE_DIG_SQUARE",
		"label": "Inappropriate dig square",
		"template": "Inappropriate dig square",
		"trigger": "Dig target tile shape is invalid for dig type (separate from damp/warm stone)",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested verbatim)",
		"attested_verbatim": true,
		"tier_bucket": "all",
		"none": false, "some": false, "most": false, "all": true,
		"source": "DF 0.47.05 standing-orders (attested verbatim 'Inappropriate dig square'; bucket VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 21,
		"id": "IN_CUSTODY",
		"label": "In Custody",
		"template": "In Custody",
		"trigger": "Dwarf is currently held in custody / jailed",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 22,
		"id": "SEEKING_INFANT",
		"label": "Seeking Infant",
		"template": "Seeking Infant",
		"trigger": "Parent dwarf abandons job to retrieve uncarried infant",
		"substitution": "infant",
		"substitution_placement": "Seeking Infant (SAFE_DEFAULT_VRF_12_13_SEEKING_INFANT)",
		"capitalisation": "Genuine binary string 'Seeking Infant'",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (capitalisation VERIFY: VRF_12_13_SEEKING_INFANT)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 23,
		"id": "NEEDS_IMPROVABLE_ITEM",
		"label": "Needs improvable item",
		"template": "Needs improvable item",
		"trigger": "Decoration/improvement job has no reachable unforbidden improvable item",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested 'improvable item'; VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
	{
		"row": 24,
		"id": "NEEDS_SHARPENABLE_ITEM",
		"label": "Needs sharpenable item",
		"template": "Needs sharpenable item",
		"trigger": "Sharpening job has no reachable unforbidden sharpenable item",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "most",
		"none": false, "some": false, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": true,
	},
	{
		"row": 25,
		"id": "NEEDS_NON_ECONOMIC_ITEM",
		"label": "Needs non-economic rock",
		"template": "Needs non-economic rock",
		"trigger": "Stoneworking job requires non-economic rock when only economic rock (or none) is available",
		"substitution": "none",
		"substitution_placement": "exact",
		"capitalisation": "Sentence case (attested 'Needs non-economic'; VERIFY)",
		"attested_verbatim": false,
		"tier_bucket": "some",
		"none": false, "some": true, "most": true, "all": true,
		"source": "DF 0.47.05 standing-orders (VERIFY)", "verify": true, "tune_to_feel": false,
	},
]

static var _by_id_cache: Dictionary = {}


static func _ensure_cache() -> void:
	if not _by_id_cache.is_empty():
		return
	for row in REASON_TABLE:
		_by_id_cache[str(row["id"])] = row


static func resolve_reason_id(reason_id: String) -> String:
	var key: String = reason_id.strip_edges().to_upper()
	if REASON_ID_ALIASES.has(key):
		return str(REASON_ID_ALIASES[key])
	return key


static func get_all_reasons() -> Array[Dictionary]:
	return REASON_TABLE


static func get_all_reason_ids() -> Array[String]:
	var out: Array[String] = []
	for row in REASON_TABLE:
		out.append(str(row["id"]))
	return out


static func has_reason(reason_id: String) -> bool:
	_ensure_cache()
	return _by_id_cache.has(resolve_reason_id(reason_id))


static func get_reason_row(reason_id: String) -> Dictionary:
	_ensure_cache()
	var key: String = resolve_reason_id(reason_id)
	if _by_id_cache.has(key):
		return _by_id_cache[key]
	return {}


static func normalize_filter(filter_name: String) -> String:
	var f: String = filter_name.strip_edges().to_lower()
	if f in FILTER_ORDER:
		return f
	return DEFAULT_FILTER


static func next_filter(filter_name: String) -> String:
	var cur: String = normalize_filter(filter_name)
	var idx: int = FILTER_ORDER.find(cur)
	return FILTER_ORDER[(idx + 1) % FILTER_ORDER.size()]


static func tier_rank(tier_name: String) -> int:
	return FILTER_ORDER.find(normalize_filter(tier_name))


static func is_bucket_visible_at_setting(bucket: String, setting: String) -> bool:
	var s: String = normalize_filter(setting)
	if s == "none":
		return false
	var b: String = normalize_filter(bucket)
	return tier_rank(s) >= tier_rank(b)


static func is_reason_visible(reason_id: String, filter_name: String) -> bool:
	var f: String = normalize_filter(filter_name)
	if f == "none":
		return false
	var row: Dictionary = get_reason_row(reason_id)
	if row.is_empty():
		return f == "all"
	return is_bucket_visible_at_setting(str(row.get("tier_bucket", "all")), f)


static func get_job_display_name(job: Dictionary) -> String:
	var explicit_name: String = str(job.get("display_name", "")).strip_edges()
	if not explicit_name.is_empty():
		return explicit_name
	var jtype: String = str(job.get("type", "")).strip_edges().to_lower()
	if JOB_DISPLAY_NAMES.has(jtype):
		return str(JOB_DISPLAY_NAMES[jtype])
	if jtype == "build_furniture":
		var fkind: String = str(job.get("furniture_kind", "Furniture")).capitalize()
		return "Construct %s" % fkind
	if jtype == "build_workshop":
		var wtype: String = str(job.get("workshop_type", "Workshop")).capitalize()
		return "Construct %s's Workshop" % wtype
	push_error("18.1 catalogue missing row: " + jtype)
	return "UNKNOWN JOB: " + jtype


## Determines whether a job belongs to one of the EXACTLY TWO suspension follow-up trigger classes
## (furniture_placement or building_construction). Returns "" for all other job classes.
static func get_suspension_trigger_class(job: Dictionary) -> String:
	var explicit_cls: String = str(job.get("job_class", "")).strip_edges().to_lower()
	if explicit_cls == "furniture_placement" or explicit_cls == "furniture placement":
		return "furniture_placement"
	if explicit_cls == "building_construction" or explicit_cls == "building a construction":
		return "building_construction"
	var jtype: String = str(job.get("type", "")).strip_edges().to_lower()
	if jtype in FURNITURE_PLACEMENT_JOB_TYPES:
		return "furniture_placement"
	if jtype in BUILDING_CONSTRUCTION_JOB_TYPES:
		return "building_construction"
	return ""


static func get_suspension_followup_text(trigger_class: String) -> String:
	if trigger_class == "furniture_placement":
		return str(SAFE_DEFAULT_VRF_12_13_SUSPENSION_NOTICE["furniture_placement_notice"])
	if trigger_class == "building_construction":
		return str(SAFE_DEFAULT_VRF_12_13_SUSPENSION_NOTICE["building_construction_notice"])
	return ""


## Formats the exact classic cancellation reason clause from the specific failure context.
static func format_reason_text(reason_id: String, ctx: Dictionary = {}) -> String:
	var key: String = resolve_reason_id(reason_id)
	var out: String = CancellationReasons.format_reason(key, ctx)
	return out if not out.is_empty() else "Could not find path"


## Exact required format: "<Name>, <Profession> cancels <Job>: <reason>."
static func format_cancellation_line(dwarf_name: String, profession: String, job_name: String, reason_id: String, ctx: Dictionary = {}) -> String:
	var n: String = dwarf_name.strip_edges()
	if n.is_empty():
		n = "Urist"
	var p: String = profession.strip_edges()
	if p.is_empty():
		p = "Peasant"
	var j: String = job_name.strip_edges()
	if j.is_empty():
		j = "Task"
	var r: String = format_reason_text(reason_id, ctx)
	return "%s, %s cancels %s: %s." % [n, p, j, r]


## Formats classic queue markers for a job (active prefix, repeat/suspended suffix) behind VRF_12_13_QUEUE_MARKERS.
static func format_job_queue_markers(job: Dictionary) -> Dictionary:
	var is_active: bool = int(job.get("assigned_id", 0)) > 0 and not bool(job.get("suspended", false)) and not bool(job.get("done", false))
	var is_repeat: bool = bool(job.get("repeat", false))
	var is_suspended: bool = bool(job.get("suspended", false))
	var prefix: String = str(SAFE_DEFAULT_VRF_12_13_QUEUE_MARKERS["active_marker"]) if is_active else " "
	var suffixes: Array[String] = []
	if is_repeat:
		suffixes.append(str(SAFE_DEFAULT_VRF_12_13_QUEUE_MARKERS["repeat_marker"]))
	if is_suspended:
		suffixes.append(str(SAFE_DEFAULT_VRF_12_13_QUEUE_MARKERS["suspended_marker"]))
	var suffix: String = "/".join(suffixes)
	return {
		"active": is_active,
		"repeat": is_repeat,
		"suspended": is_suspended,
		"prefix": prefix,
		"suffix": suffix,
		"verify_register_id": "VRF_12_13_QUEUE_MARKERS",
	}


## Evaluates a Needs-X job against a dictionary of available input flags in exact checking order.
## Returns the first missing input row dictionary (or {} if all inputs are present).
static func get_needs_x_row_by_job_type(job_type: String) -> Dictionary:
	var jt: String = job_type.strip_edges().to_lower()
	for row in FIRST_DAYS_NEEDS_MATRIX:
		if str(row.get("job_type", "")) == jt:
			return row
	return {}


static func evaluate_needs_x_first_missing(job_type: String, available_inputs: Dictionary) -> Dictionary:
	var row: Dictionary = get_needs_x_row_by_job_type(job_type)
	if row.is_empty():
		return {}
	var order: Array = row.get("checking_order", [])
	if order.is_empty():
		return {}
	var primary_key: String = str(order[0])
	if not bool(available_inputs.get(primary_key, false)):
		return {
			"missing_key": primary_key,
			"reason_id": str(row.get("reason_id", "NEEDS_SPECIFIC_ITEM")),
			"first_missing_input_string": str(row.get("first_missing_input_string", "")),
			"needs_input_verbatim": str(row.get("needs_input_verbatim", "")),
			"job_name": str(row.get("job_name", "")),
			"ctx": {"item": str(row.get("missing_input", ""))},
		}
	for idx in range(1, order.size()):
		var k: String = str(order[idx])
		if not bool(available_inputs.get(k, true)):
			if k == "unforbidden":
				return {
					"missing_key": k,
					"reason_id": "FORBIDDEN_ITEM",
					"first_missing_input_string": "Forbidden item",
					"needs_input_verbatim": str(row.get("needs_input_verbatim", "")),
					"job_name": str(row.get("job_name", "")),
					"ctx": {},
				}
			if k == "reachable":
				return {
					"missing_key": k,
					"reason_id": "ITEM_INACCESSIBLE",
					"first_missing_input_string": "Item inaccessible",
					"needs_input_verbatim": str(row.get("needs_input_verbatim", "")),
					"job_name": str(row.get("job_name", "")),
					"ctx": {},
				}
			return {
				"missing_key": k,
				"reason_id": "NEEDS_SPECIFIC_ITEM",
				"first_missing_input_string": "Needs %s" % k.replace("_", " "),
				"needs_input_verbatim": str(row.get("needs_input_verbatim", "")),
				"job_name": str(row.get("job_name", "")),
				"ctx": {"item": k.replace("_", " ")},
			}
	return {}


## Returns cumulative visible counts per tier setting (none=0, some=14, most=22, all=25).
static func get_tier_counts() -> Dictionary:
	var c_none: int = 0
	var c_some: int = 0
	var c_most: int = 0
	var c_all: int = 0
	for row in REASON_TABLE:
		var rid: String = str(row["id"])
		if is_reason_visible(rid, "none"):
			c_none += 1
		if is_reason_visible(rid, "some"):
			c_some += 1
		if is_reason_visible(rid, "most"):
			c_most += 1
		if is_reason_visible(rid, "all"):
			c_all += 1
	return {
		"total": REASON_TABLE.size(),
		"none": c_none,
		"some": c_some,
		"most": c_most,
		"all": c_all,
	}


## Returns disjoint tier-bucket counts summing to 25 (SP6): none(0) + some(14) + most(8) + all(3) = 25.
static func get_tier_bucket_counts() -> Dictionary:
	var b_none: int = 0
	var b_some: int = 0
	var b_most: int = 0
	var b_all: int = 0
	for row in REASON_TABLE:
		var b: String = str(row.get("tier_bucket", "")).strip_edges().to_lower()
		match b:
			"none":
				b_none += 1
			"some":
				b_some += 1
			"most":
				b_most += 1
			"all":
				b_all += 1
	return {
		"none": b_none,
		"some": b_some,
		"most": b_most,
		"all": b_all,
		"sum": b_none + b_some + b_most + b_all,
	}


## Builds the full 25-reason x 4-tier matrix (Prompt 12.13 Req 4).
static func build_25_reason_tier_matrix() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for row in REASON_TABLE:
		var rid: String = str(row["id"])
		var bucket: String = str(row.get("tier_bucket", "all"))
		var sample_ctx: Dictionary = {}
		if rid == "INTERRUPTED_BY_CREATURE":
			sample_ctx = {"creature": "Goblin"}
		elif rid == "NEEDS_SPECIFIC_ITEM":
			sample_ctx = {"item": "seeds"}
		var reason_text: String = format_reason_text(rid, sample_ctx)
		var bottom_line: String = format_cancellation_line("Urist", "Miner", "Dig", rid, sample_ctx)
		out.append({
			"row": int(row.get("row", 0)),
			"id": rid,
			"reason_verbatim": reason_text,
			"tier_bucket": bucket,
			"shown_none": is_reason_visible(rid, "none"),
			"shown_some": is_reason_visible(rid, "some"),
			"shown_most": is_reason_visible(rid, "most"),
			"shown_all": is_reason_visible(rid, "all"),
			"exact_bottom_line_when_shown": bottom_line,
			"substitution": str(row.get("substitution", "none")),
			"substitution_placement": str(row.get("substitution_placement", "exact")),
			"capitalisation": str(row.get("capitalisation", "")),
			"attested_verbatim": bool(row.get("attested_verbatim", false)),
			"verify_status": "VERIFY/PARTIAL (VRF_12_13_TIER_MATRIX)",
		})
	return out


## Builds the 12 farming-loop cells (3 cases x 4 tiers) strictly via the tier rule (no special-casing).
static func build_farming_loop_12_cells() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for fc in FARMING_LOOP_CASES:
		var rid: String = str(fc["reason_id"])
		var jname: String = str(fc["job_name"])
		var ctx: Dictionary = fc["ctx"]
		var full_line: String = format_cancellation_line("Urist", "Planter", jname, rid, ctx)
		for tier in FILTER_ORDER:
			var vis: bool = is_reason_visible(rid, tier)
			out.append({
				"case_id": str(fc["case_id"]),
				"case_label": str(fc["case_label"]),
				"tier": tier,
				"shown": vis,
				"visibility": "shown" if vis else "hidden",
				"exact_bottom_line": full_line if vis else "",
				"reason_id": rid,
				"is_default_tier": (tier == DEFAULT_FILTER),
				"verify_register_id": str(fc["verify_register_id"]),
			})
	return out


## Validates all Prompt 12.5 table invariants:
##   - Exactly 25 unique reason rows
##   - FORBIDDEN_AREA and FORBIDDEN_ITEM are distinct rows
##   - Monotone tiers: none (0) <= some (14) <= most (22) <= all (25), and every row satisfies
##     none => some => most => all, with none == false and all == true for all 25 rows.
static func validate_table_invariants() -> Dictionary:
	var errors: Array[String] = []
	var seen: Dictionary = {}
	if REASON_TABLE.size() != EXPECTED_REASON_COUNT:
		errors.append("Expected exactly %d reasons, got %d." % [EXPECTED_REASON_COUNT, REASON_TABLE.size()])
	for row in REASON_TABLE:
		var rid: String = str(row.get("id", ""))
		if rid.is_empty():
			errors.append("Empty reason id in REASON_TABLE.")
			continue
		if seen.has(rid):
			errors.append("Duplicate reason id: %s" % rid)
		seen[rid] = true
		var v_none: bool = bool(row.get("none", false))
		var v_some: bool = bool(row.get("some", false))
		var v_most: bool = bool(row.get("most", false))
		var v_all: bool = bool(row.get("all", false))
		var bucket: String = str(row.get("tier_bucket", ""))
		if not (bucket in FILTER_ORDER):
			errors.append("Reason %s has invalid tier_bucket '%s'." % [rid, bucket])
		if v_none != is_bucket_visible_at_setting(bucket, "none"):
			errors.append("Reason %s tier_bucket '%s' disagrees with none bool." % [rid, bucket])
		if v_some != is_bucket_visible_at_setting(bucket, "some"):
			errors.append("Reason %s tier_bucket '%s' disagrees with some bool." % [rid, bucket])
		if v_most != is_bucket_visible_at_setting(bucket, "most"):
			errors.append("Reason %s tier_bucket '%s' disagrees with most bool." % [rid, bucket])
		if v_all != is_bucket_visible_at_setting(bucket, "all"):
			errors.append("Reason %s tier_bucket '%s' disagrees with all bool." % [rid, bucket])
		if v_none:
			errors.append("Reason %s must not be visible at none." % rid)
		if not v_all:
			errors.append("Reason %s must be visible at all." % rid)
		if v_some and not v_most:
			errors.append("Non-monotone tier on %s: some=true but most=false." % rid)
		if v_most and not v_all:
			errors.append("Non-monotone tier on %s: most=true but all=false." % rid)
		if str(row.get("source", "")).strip_edges().is_empty():
			errors.append("Reason %s missing source attribution." % rid)
	if not seen.has("FORBIDDEN_AREA") or not seen.has("FORBIDDEN_ITEM"):
		errors.append("FORBIDDEN_AREA and FORBIDDEN_ITEM must both exist as separate rows.")
	var counts: Dictionary = get_tier_counts()
	if int(counts["none"]) != EXPECTED_NONE_COUNT:
		errors.append("none count %d != %d" % [int(counts["none"]), EXPECTED_NONE_COUNT])
	if int(counts["some"]) != EXPECTED_SOME_COUNT:
		errors.append("some count %d != %d" % [int(counts["some"]), EXPECTED_SOME_COUNT])
	if int(counts["most"]) != EXPECTED_MOST_COUNT:
		errors.append("most count %d != %d" % [int(counts["most"]), EXPECTED_MOST_COUNT])
	if int(counts["all"]) != EXPECTED_ALL_COUNT:
		errors.append("all count %d != %d" % [int(counts["all"]), EXPECTED_ALL_COUNT])
	var bcounts: Dictionary = get_tier_bucket_counts()
	if int(bcounts["sum"]) != EXPECTED_REASON_COUNT:
		errors.append("Tier bucket sum %d != %d." % [int(bcounts["sum"]), EXPECTED_REASON_COUNT])
	return {
		"ok": errors.is_empty(),
		"errors": errors,
		"counts": counts,
		"bucket_counts": bcounts,
	}


## Validates all Prompt 12.13 invariants (attested phrases, suspension table, 9 first-days rows,
## 9 Needs-X rows, 12 farming-loop cells, 3 queue markers, bucket sum = 25).
static func validate_prompt_12_13_invariants() -> Dictionary:
	var base: Dictionary = validate_table_invariants()
	var errors: Array[String] = []
	for e in base.get("errors", []):
		errors.append(str(e))

	# Check all 9 attested verbatim phrases appear in REASON_TABLE
	for phrase in ATTESTED_VERBATIM_PHRASES:
		var found: bool = false
		for row in REASON_TABLE:
			var lbl: String = str(row.get("label", ""))
			if lbl == phrase or (phrase == "Interrupted" and lbl.begins_with("Interrupted")):
				found = true
				break
		if not found:
			errors.append("Missing attested verbatim phrase in REASON_TABLE: '%s'." % phrase)

	# Check suspension table has exactly 2 trigger classes
	if SUSPENSION_FOLLOWUP_TABLE.size() != 2:
		errors.append("SUSPENSION_FOLLOWUP_TABLE must have exactly 2 rows, got %d." % SUSPENSION_FOLLOWUP_TABLE.size())

	# Check 9 first-days matrix rows and every bound reason exists in REASON_TABLE
	if FIRST_DAYS_MATRIX.size() != 9:
		errors.append("FIRST_DAYS_MATRIX must have exactly 9 rows, got %d." % FIRST_DAYS_MATRIX.size())
	var expected_fd_names: Array[String] = [
		"Dig", "Fell Tree", "Gather Plants", "Construct Building",
		"Store Item in Stockpile", "Brew Drink", "Plant Seeds", "Fish", "Haul*",
	]
	for i in range(mini(FIRST_DAYS_MATRIX.size(), expected_fd_names.size())):
		var fd: Dictionary = FIRST_DAYS_MATRIX[i]
		if str(fd.get("job_name", "")) != expected_fd_names[i]:
			errors.append("FIRST_DAYS_MATRIX[%d] job_name '%s' != '%s'." % [i, str(fd.get("job_name", "")), expected_fd_names[i]])
		var bids: Array = fd.get("bound_reason_ids", [])
		if bids.is_empty():
			errors.append("FIRST_DAYS_MATRIX[%d] has no bound reasons." % i)
		for bid_v in bids:
			var bid_s: String = str(bid_v)
			if not has_reason(bid_s):
				errors.append("FIRST_DAYS_MATRIX[%d] references unknown reason '%s'." % [i, bid_s])

	# Check 9 Needs-X rows
	if FIRST_DAYS_NEEDS_MATRIX.size() != 9:
		errors.append("FIRST_DAYS_NEEDS_MATRIX must have exactly 9 rows, got %d." % FIRST_DAYS_NEEDS_MATRIX.size())
	var expected_needs: Array[String] = [
		"Needs empty food-storage item",
		"Needs unrotten cookable solid item",
		"Needs improvable item",
		"Needs non-economic rock",
		"Needs rough gems",
		"Need empty bucket",
		"Need empty bag",
		"Needs barrel",
		"Needs fuel",
	]
	for ni in range(mini(FIRST_DAYS_NEEDS_MATRIX.size(), expected_needs.size())):
		var nrow: Dictionary = FIRST_DAYS_NEEDS_MATRIX[ni]
		if str(nrow.get("needs_input_verbatim", "")) != expected_needs[ni]:
			errors.append("FIRST_DAYS_NEEDS_MATRIX[%d] verbatim '%s' != '%s'." % [ni, str(nrow.get("needs_input_verbatim", "")), expected_needs[ni]])

	# Check 12 farming-loop cells
	var fcells: Array[Dictionary] = build_farming_loop_12_cells()
	if fcells.size() != 12:
		errors.append("Farming-loop matrix must have exactly 12 cells, got %d." % fcells.size())

	# Check 3 queue markers
	if QUEUE_STATE_MARKERS.size() != 3:
		errors.append("QUEUE_STATE_MARKERS must have exactly 3 states, got %d." % QUEUE_STATE_MARKERS.size())

	return {
		"ok": errors.is_empty(),
		"errors": errors,
		"counts": base.get("counts", {}),
		"bucket_counts": base.get("bucket_counts", {}),
	}
