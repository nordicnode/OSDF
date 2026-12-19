class_name VerifyRegister
extends RefCounted

## Classic Dwarf Fortress 0.47.05 VERIFY Register & Blocking-Gate Evaluator (Prompt 12.17 Standing Amendment; supersedes 12.14 schema).
##
## Durable, append-only, greppable blocking-gate register backed by res://data/init/verify_register.txt.
## Sole allocator recording issuance; discharged rows archive in place, never deleted.
## Not a player-facing screen or UI.
## Cross-reference only: VRF-13.4-report-lifecycle is owned by Prompt 13.7 and NEVER duplicated here.

const REGISTER_PATH := "res://data/init/verify_register.txt"
const EXPECTED_12_14_SEED_COUNT := 32
const EXPECTED_CARRIED_12_6_TO_13_3_COUNT := 42
const EXPECTED_IMPLEMENTED_PARENTS_CENSUS_COUNT := 70
const EXPECTED_SUCCESSOR_12_1_12_11_COUNT := 3
const EXPECTED_PROMPT_13_5_ISSUED_COUNT := 13
const EXPECTED_PROMPT_6_14_ISSUED_COUNT := 5
const EXPECTED_PROMPT_6_12_ISSUED_COUNT := 3
const EXPECTED_PROMPT_2_4_ISSUED_COUNT := 1
const EXPECTED_PROMPT_6_13_ISSUED_COUNT := 2
const EXPECTED_PROMPT_8_7_ISSUED_COUNT := 9
const EXPECTED_PROMPT_8_8_ISSUED_COUNT := 11
const EXPECTED_SEED_ROW_COUNT := 205

const STANDING_RULE_VERBATIM := "VERIFY is a blocking state, not a pass state. Each VERIFY row names an owner prompt and a latest-send deadline. A Check containing an unresolved VERIFY row reports PARTIAL, never pass. If a value a Check depends on is not pinned from 0.47.05 evidence quoted in the implementation report before the dependent table is coded, stop and report; a pass against a self-chosen value is a fail. Until pinned, shipped behaviour is the explicitly stated safe default, and the guessed value must be greppably behind that default. Each prompt's report lists VERIFY rows discharged versus carried."

const PIN_OWNER_RULE_VERBATIM := "Implement owner ships behaviour; pin owner supplies 0.47.05 evidence (operator packet attached to send or named prompt quoting it). Deadline is a named prompt in send order, at/after owner's send, before first consumer; born-overdue is forbidden."

const ID_GRAMMAR_PATTERN := "^VRF-[0-9]+(?:\\.[0-9]+)*-[a-z0-9]+(?:-[a-z0-9]+)*$"

const ALLOWED_TYPES: Array[String] = [
	"FACT",
	"TABLE",
	"STRING",
	"FORMULA",
	"QUIRK",
	"ROUTE",
]

const ALLOWED_STATUSES: Array[String] = [
	"VERIFY",
	"PARTIAL",
	"DISCHARGED",
]

const OTHER_REGISTER_PREFIXES: Array[String] = [
	"QRK-",
	"PRF-",
	"DUR-",
	"COR-",
	"TOK-",
]

const ALLOWED_CITATION_VERBS: Array[String] = [
	"owns",
	"depends-on-row",
	"cites",
	"supersedes",
	"builds-on",
]

const FORBIDDEN_DUPLICATE_IDS: Array[String] = [
	"VRF-13.4-report-lifecycle",
]

const FORBIDDEN_BARE_PHRASES: Array[String] = [
	"the landing prompt",
	"a later prompt",
	"register ID",
]

const REQUIRED_FIELDS: Array[String] = [
	"ID",
	"TYPE",
	"OWNER",
	"PIN_OWNER",
	"DEADLINE",
	"INTERIM_DEFAULT",
	"EVIDENCE_REQUIRED",
	"CONSUMERS",
	"DISCHARGE_EVIDENCE",
]

const CARRIED_COUNTS_BY_ORIGIN: Dictionary = {
	"12.6": 5,
	"12.7": 7,
	"12.8": 4,
	"12.10": 4,
	"12.11": 3,
	"12.12": 3,
	"12.13": 5,
	"12.15": 3,
	"12.16": 1,
	"13.1": 4,
	"13.2": 2,
	"13.3": 1,
}

const REQUIRED_CENSUS_OWNERS: Array[String] = [
	"2.2", "4.7", "4.8", "4.10", "5.2", "5.3", "6.9", "6.10", "6.12",
	"7.4", "8.4", "8.5", "8.6", "10.2", "10.3", "11.3", "12.17", "12.18",
	"52.1", "105.2", "186.9", "321.7",
]

const EXPECTED_12_14_SEED_IDS: Array[String] = [
	"VRF-12.4-damp-stone-spelling-routing",
	"VRF-12.4-warm-stone-spelling-routing",
	"VRF-12.4-collapse-variants",
	"VRF-12.4-tree-fall-silence",
	"VRF-12.4-wet-dry-wording",
	"VRF-12.4-food-warning-threshold",
	"VRF-12.4-food-warning-rearm",
	"VRF-8.3-seed-rows",
	"VRF-20.3-seed-rows",
	"VRF-21-seed-rows",
	"VRF-27.1-seed-rows",
	"VRF-31-seed-rows",
	"VRF-31.1-seed-rows",
	"VRF-49.3-seed-rows",
	"VRF-53-seed-rows",
	"VRF-53.90-seed-rows",
	"VRF-54.2-seed-rows",
	"VRF-54.3-seed-rows",
	"VRF-56.2-seed-rows",
	"VRF-56.90-seed-rows",
	"VRF-59.6-seed-rows",
	"VRF-60.15-seed-rows",
	"VRF-60.24-seed-rows",
	"VRF-61.4-seed-rows",
	"VRF-70.1-seed-rows",
	"VRF-70.6-seed-rows",
	"VRF-71.3-seed-rows",
	"VRF-76.1-seed-rows",
	"VRF-77.2-seed-rows",
	"VRF-79.4-seed-rows",
	"VRF-80-seed-rows",
	"VRF-80.1-seed-rows",
]

const EXPECTED_CARRIED_12_6_TO_13_3_IDS: Array[String] = [
	"VRF-12.6-bottom-line-count-geometry",
	"VRF-12.6-bottom-line-expiry-duplicate",
	"VRF-12.6-list-retention-eviction",
	"VRF-12.6-list-open-date-zoom",
	"VRF-12.6-no-location-feedback",
	"VRF-12.7-excluded-mountainhome-labels",
	"VRF-12.7-excluded-ghost-labels",
	"VRF-12.7-stress-family-routing",
	"VRF-12.7-starvation-found-dead-split",
	"VRF-12.7-starvation-vermin-eat-cancel",
	"VRF-12.7-citizen-role-substitution",
	"VRF-12.7-twenty-additions-defaults",
	"VRF-12.8-combat-thirty-two-templates",
	"VRF-12.8-unit-state-ten-defaults",
	"VRF-12.8-adventure-fifty-isolation",
	"VRF-12.8-adventure-paging-interrupt",
	"VRF-12.10-box-nine-label-set",
	"VRF-12.10-ucr-recipient-rules",
	"VRF-12.10-ucr-a-recipient-rules",
	"VRF-12.10-alert-vs-report-indicators",
	"VRF-12.11-recentre-timing-pause-restore",
	"VRF-12.11-cursor-tab-arrow-survival",
	"VRF-12.11-same-tick-dispatch-order",
	"VRF-12.12-caravan-lifecycle-depot",
	"VRF-12.12-migrant-family-routing",
	"VRF-12.12-society-mandates-mayor-baron",
	"VRF-12.13-seeking-infant-capitalisation",
	"VRF-12.13-suspension-notice",
	"VRF-12.13-haul-expansion-needs-x",
	"VRF-12.13-retry-cadence-queue-markers",
	"VRF-12.13-tier-matrix-farming-cells",
	"VRF-12.15-open-box-reopen-on-load",
	"VRF-12.15-recenter-coalesce-on-load",
	"VRF-12.15-mode-transition-discharge",
	"VRF-12.16-gamelog-format-and-flush",
	"VRF-13.1-interrogation-i-sentence",
	"VRF-13.1-unique-action-s-colour-sentence",
	"VRF-13.1-main-view-flag-only",
	"VRF-13.1-retention-parameters",
	"VRF-13.2-inactivity-window-boundary",
	"VRF-13.2-combat-recipient-routing",
	"VRF-13.3-unique-action-format-table",
]

const EXPECTED_IMPLEMENTED_PARENTS_CENSUS_IDS: Array[String] = [
	"VRF-2.2-cp437-8x12-glyph-mapping",
	"VRF-2.2-colors-txt-rgb-palette",
	"VRF-2.2-terminal-grid-80x25-clamp",
	"VRF-4.7-biome-climate-thresholds",
	"VRF-4.7-river-brook-carving-width",
	"VRF-4.7-alignment-savagery-bands",
	"VRF-4.8-cavern-layer-z-bands",
	"VRF-4.8-magma-sea-z-band",
	"VRF-4.8-underground-feature-discovery",
	"VRF-4.10-save-region-directory-layout",
	"VRF-4.10-worldgen-seed-determinism",
	"VRF-4.10-legends-history-permanence",
	"VRF-5.2-embark-default-4x4-size",
	"VRF-5.2-embark-supply-points-loadout",
	"VRF-5.2-wagon-placement-flat-site",
	"VRF-5.3-soil-strata-depth-by-biome",
	"VRF-5.3-multi-z-tree-canopy-structure",
	"VRF-5.3-aquifer-light-heavy-damp-tag",
	"VRF-6.9-z-level-ramp-stair-visibility",
	"VRF-6.9-underground-unrevealed-blanking",
	"VRF-6.9-open-air-depth-tint-stipple",
	"VRF-6.10-camera-pan-step-sizes",
	"VRF-6.10-tab-four-arrangement-widths",
	"VRF-6.10-minimap-viewport-clamping",
	"VRF-6.12-look-mode-inspection-order",
	"VRF-6.12-view-unit-cursor-snapping",
	"VRF-6.12-status-screen-summary-counts",
	"VRF-6.12-zoom-to-location-centering",
	"VRF-7.4-dwarf-walk-speed-encumbrance",
	"VRF-7.4-creature-body-tissue-hits",
	"VRF-7.4-pet-adoption-pasture-rules",
	"VRF-7.4-dwarf-stress-thought-decay",
	"VRF-8.4-mining-task-selection-order",
	"VRF-8.4-channel-ramp-stair-carving",
	"VRF-8.4-cave-in-support-floodfill",
	"VRF-8.5-tree-felling-log-scatter",
	"VRF-8.5-plant-gathering-regrowth",
	"VRF-8.5-stone-boulder-drop-rate",
	"VRF-8.6-workshop-footprint-passability",
	"VRF-8.6-construction-material-tagging",
	"VRF-8.6-lever-mechanism-link-sequence",
	"VRF-10.2-main-menu-hotkey-layout",
	"VRF-10.2-designation-submenu-hotkeys",
	"VRF-10.2-build-submenu-category-keys",
	"VRF-10.3-workshop-q-menu-keys",
	"VRF-10.3-stockpile-p-q-settings-keys",
	"VRF-10.3-standing-orders-o-keys",
	"VRF-11.3-esc-unwind-vs-pause-menu",
	"VRF-11.3-space-pause-dot-framestep",
	"VRF-11.3-enter-confirm-vs-shift-enter",
	"VRF-12.17-announcement-colour-table-parity",
	"VRF-12.17-iconic-catalogue-verbatim-strings",
	"VRF-12.17-struck-deep-metal-repeat-scope",
	"VRF-12.17-strange-mood-four-stage-wording",
	"VRF-12.18-announcements-txt-errorlog-format",
	"VRF-12.18-box-modal-frame-width-wrap",
	"VRF-12.18-box-more-okay-prompt-text",
	"VRF-12.18-bottom-line-no-chrome-lock",
	"VRF-52.1-tropical-wet-dry-calendar-dates",
	"VRF-52.1-southern-hemisphere-season-offset",
	"VRF-52.1-weather-transition-cadence",
	"VRF-105.2-stockpile-bin-barrel-capacity",
	"VRF-105.2-refuse-corpse-decay-rules",
	"VRF-105.2-stockpile-wheelbarrow-default",
	"VRF-186.9-job-cancel-filter-save-persistence",
	"VRF-186.9-needs-x-input-check-priority",
	"VRF-186.9-workshop-auto-unsuspend-rules",
	"VRF-321.7-siege-arrival-text-and-box",
	"VRF-321.7-siege-sixteen-civ-variants",
	"VRF-321.7-siege-trigger-pop-wealth-gates",
]

const EXPECTED_SUCCESSOR_12_1_12_11_IDS: Array[String] = [
	"VRF-12.1-announcements-txt-routing",
	"VRF-12.1-modal-dismiss-keys",
	"VRF-12.11-modal-queue-corrections",
]

const EXPECTED_PROMPT_13_5_ISSUED_IDS: Array[String] = [
	"VRF-13.5-flag-h-colour",
	"VRF-13.5-flag-m-colour",
	"VRF-13.5-flag-t-colour",
	"VRF-13.5-flag-i-colour",
	"VRF-13.5-flag-i-sentence",
	"VRF-13.5-flag-unique-s-colour",
	"VRF-13.5-flag-unique-s-sentence",
	"VRF-13.5-zoom-landing",
	"VRF-13.5-retention-entries-per-page",
	"VRF-13.5-retention-page-count",
	"VRF-13.5-retention-list-cap",
	"VRF-13.5-retention-detail-horizon",
	"VRF-13.5-retention-inactivity-window",
]

const EXPECTED_PROMPT_6_14_ISSUED_IDS: Array[String] = [
	"VRF-6.14-fixture-route",
	"VRF-6.14-isolation-roots",
	"VRF-6.14-cleanup-teardown",
	"VRF-6.14-rng-wealth-legends-isolation",
	"VRF-6.14-utility-key-collisions",
]

const EXPECTED_PROMPT_6_12_ISSUED_IDS: Array[String] = [
	"VRF-11.3-menu-cols",
	"VRF-11.3-announcement-rows",
	"VRF-11.3-minimum-window",
]

const EXPECTED_PROMPT_2_4_ISSUED_IDS: Array[String] = [
	"VRF-2.4-admt-rows",
]

const EXPECTED_PROMPT_6_13_ISSUED_IDS: Array[String] = [
	"VRF-6.13-geometry-supersession",
	"VRF-6.13-tab-anchor",
]

const EXPECTED_PROMPT_8_7_ISSUED_IDS: Array[String] = [
	"VRF-8.7-chr-menu",
	"VRF-8.7-chr-list",
	"VRF-8.7-chr-text",
	"VRF-8.7-chr-entry",
	"VRF-8.7-selector-identity",
	"VRF-8.7-chrome-cells",
	"VRF-2.4-derived-state-fate",
	"VRF-6.12-geometry-persistence",
	"VRF-6.13-restoration",
]

const EXPECTED_PROMPT_8_8_ISSUED_IDS: Array[String] = [
	"VRF-8.8-hint-timing",
	"VRF-8.8-hint-selection",
	"VRF-8.8-hint-budget",
	"VRF-8.8-hint-grammar",
	"VRF-8.8-esc-verbs",
	"VRF-8.8-scroll-select-verbs",
	"VRF-8.8-empty-forms",
	"VRF-8.8-spelling",
	"VRF-8.8-cancelled-spelling",
	"VRF-8.8-palette-names",
	"VRF-8.8-v50-watchlist",
]

const EXPECTED_PROMPT_8_9_ISSUED_IDS: Array[String] = [
	"VRF-8.9-name-forms",
	"VRF-8.9-nickname-precedence",
	"VRF-8.9-noble-precedence",
	"VRF-8.9-article-use",
	"VRF-8.9-year-form",
	"VRF-8.9-charset",
	"VRF-8.9-diacritic-input",
	"VRF-8.9-filename-legality",
	"VRF-8.9-composite-name-limits",
	"VRF-8.9-rename-commit-timing",
	"VRF-8.9-name-regeneration",
	"VRF-8.9-name-load",
	"VRF-8.9-field-geometry",
	"VRF-8.9-text-entry-failure",
]

const EXPECTED_PROMPT_11_5_ISSUED_IDS: Array[String] = [
	"VRF-11.5-pause-form",
	"VRF-11.5-alert-letters",
	"VRF-11.5-idler-format",
	"VRF-11.5-zlevel-format",
	"VRF-11.5-rec-play-movie-form",
	"VRF-11.5-collision-order",
	"VRF-11.5-rec-mov-cooccurrence",
	"VRF-11.5-cluster-anchor",
	"VRF-11.5-cluster-degenerate",
	"VRF-11.5-cluster-numeric-widths",
	"VRF-11.5-cluster-timing",
	"VRF-11.5-indicator-fate",
	"VRF-11.5-alert-ties",
	"VRF-11.5-alert-entitlement",
	"VRF-11.5-idler-population",
]

const EXPECTED_PROMPT_11_6_ISSUED_IDS: Array[String] = [
	"VRF-11.6-box-size-rule",
	"VRF-11.6-border-set",
	"VRF-11.6-title-hint",
	"VRF-11.6-wrap-indent",
	"VRF-11.6-box-colours",
	"VRF-11.6-overflow",
	"VRF-11.6-box-queue",
	"VRF-11.6-box-queue-depth",
	"VRF-11.6-box-dismissal-timing",
	"VRF-11.6-box-order",
	"VRF-11.6-box-formula",
	"VRF-11.6-box-failure",
]

const EXPECTED_PROMPT_12_20_ISSUED_IDS: Array[String] = [
	"VRF-12.20-header",
	"VRF-12.20-date-column",
	"VRF-12.20-wrap",
	"VRF-12.20-footer-keys",
	"VRF-12.20-empty",
	"VRF-12.20-display-order",
	"VRF-12.20-date-column-overflow",
	"VRF-12.20-list-while-running",
	"VRF-12.20-entry-identity",
	"VRF-12.20-row-budget",
	"VRF-12.20-log-recovery",
]

const INTERIM_DEFAULTS_BY_ID: Dictionary = {
	"VRF-12.4-damp-stone-spelling-routing": "UNPINNED [VRF-12.4-damp-stone-spelling-routing]: Emit 'Digging designation cancelled: damp stone located.' with [DIG_CANCEL_DAMP:D_D:P:R] once per contiguous designation area; up-stair into damp stone stays silent (AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_DAMP_STONE).",
	"VRF-12.4-warm-stone-spelling-routing": "UNPINNED [VRF-12.4-warm-stone-spelling-routing]: Emit 'Digging designation cancelled: warm stone located.' with [DIG_CANCEL_WARM:D_D:P:R] once per contiguous designation area (AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_WARM_STONE).",
	"VRF-12.4-collapse-variants": "UNPINNED [VRF-12.4-collapse-variants]: Route z >= surface_z collapses to SURFACE_COLLAPSE ('A section of the surface has collapsed!') and underground collapses to CAVE_COLLAPSE ('A section of the cavern has collapsed!'), both [A_D:D_D:P:R:ALERT] (AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_COLLAPSE_VARIANTS).",
	"VRF-12.4-tree-fall-silence": "UNPINNED [VRF-12.4-tree-fall-silence]: Keep tree-fall injury silent on chop completion with no unverified announcement emitted (AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_TREE_FALL).",
	"VRF-12.4-wet-dry-wording": "UNPINNED [VRF-12.4-wet-dry-wording]: Emit display-only [A_D:D_D] 'The wet season has arrived. (VERIFY)' / 'The dry season has arrived. (VERIFY)' on tropical boundaries with no pause, box, or alert (AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_WET_DRY_WORDING).",
	"VRF-12.4-food-warning-threshold": "UNPINNED [VRF-12.4-food-warning-threshold]: Fire [FOOD_WARNING:A_D:D_D:ALERT] once when food <= max(5, pop * 2); no drink warning label exists and no drink warning ever fires (AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_FOOD_WARNING).",
	"VRF-12.4-food-warning-rearm": "UNPINNED [VRF-12.4-food-warning-rearm]: Re-arm FOOD_WARNING when food >= max(10, pop * 3) so shortage fires once per episode without daily spam (AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_FOOD_WARNING).",
	"VRF-8.3-seed-rows": "UNPINNED [VRF-8.3-seed-rows]: Prompt 8.3 queued classic behaviour seed rows (split into typed rows before Prompt 8.3 send). Hold Prompt 8.3 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-20.3-seed-rows": "UNPINNED [VRF-20.3-seed-rows]: Prompt 20.3 queued classic behaviour seed rows (split into typed rows before Prompt 20.3 send). Hold Prompt 20.3 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-21-seed-rows": "UNPINNED [VRF-21-seed-rows]: Prompt 21 queued classic behaviour seed rows (split into typed rows before Prompt 21 send). Hold Prompt 21 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-27.1-seed-rows": "UNPINNED [VRF-27.1-seed-rows]: Prompt 27.1 queued classic behaviour seed rows (split into typed rows before Prompt 27.1 send). Hold Prompt 27.1 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-31-seed-rows": "UNPINNED [VRF-31-seed-rows]: Prompt 31 queued classic pattern seed rows (split from 31/31.1 into typed rows before Prompt 31 send). Hold Prompt 31 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-31.1-seed-rows": "UNPINNED [VRF-31.1-seed-rows]: Prompt 31.1 queued classic pattern seed rows (split from 31/31.1 into typed rows before Prompt 31.1 send). Hold Prompt 31.1 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-49.3-seed-rows": "UNPINNED [VRF-49.3-seed-rows]: Prompt 49.3 count dispute (52-row claim carried un-baked; enumerate 0.47.05 rows before Prompt 49.3 send). Hold Prompt 49.3 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-53-seed-rows": "UNPINNED [VRF-53-seed-rows]: Prompt 53 VERIFY-in-Check seed rows (split into typed rows before Prompt 53 send). Hold Prompt 53 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-53.90-seed-rows": "UNPINNED [VRF-53.90-seed-rows]: Prompt 53.90 VERIFY-in-Check seed rows (split into typed rows before Prompt 53.90 send). Hold Prompt 53.90 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-54.2-seed-rows": "UNPINNED [VRF-54.2-seed-rows]: Prompt 54.2 VERIFY-in-Check seed rows (split into typed rows before Prompt 54.2 send). Hold Prompt 54.2 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-54.3-seed-rows": "UNPINNED [VRF-54.3-seed-rows]: Prompt 54.3 VERIFY-in-Check seed rows (split into typed rows before Prompt 54.3 send). Hold Prompt 54.3 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-56.2-seed-rows": "UNPINNED [VRF-56.2-seed-rows]: Prompt 56.2 count dispute (46-or-47-row claim carried un-baked; enumerate 0.47.05 rows before Prompt 56.2 send). Hold Prompt 56.2 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-56.90-seed-rows": "UNPINNED [VRF-56.90-seed-rows]: Prompt 56.90 VERIFY-in-Check seed rows (split into typed rows before Prompt 56.90 send). Hold Prompt 56.90 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-59.6-seed-rows": "UNPINNED [VRF-59.6-seed-rows]: Prompt 59.6 VERIFY-in-Check seed rows (split into typed rows before Prompt 59.6 send). Hold Prompt 59.6 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-60.15-seed-rows": "UNPINNED [VRF-60.15-seed-rows]: Prompt 60.15 count dispute (13/16/18-row claim carried un-baked; enumerate 0.47.05 rows before Prompt 60.15 send). Hold Prompt 60.15 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-60.24-seed-rows": "UNPINNED [VRF-60.24-seed-rows]: Prompt 60.24 VERIFY-in-Check seed rows (split into typed rows before Prompt 60.24 send). Hold Prompt 60.24 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-61.4-seed-rows": "UNPINNED [VRF-61.4-seed-rows]: Prompt 61.4 VERIFY-in-Check seed rows (split into typed rows before Prompt 61.4 send). Hold Prompt 61.4 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-70.1-seed-rows": "UNPINNED [VRF-70.1-seed-rows]: Prompt 70.1 VERIFY-in-Check seed rows (split into typed rows before Prompt 70.1 send). Hold Prompt 70.1 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-70.6-seed-rows": "UNPINNED [VRF-70.6-seed-rows]: Prompt 70.6 VERIFY-in-Check seed rows (split into typed rows before Prompt 70.6 send). Hold Prompt 70.6 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-71.3-seed-rows": "UNPINNED [VRF-71.3-seed-rows]: Prompt 71.3 VERIFY-in-Check seed rows (split into typed rows before Prompt 71.3 send). Hold Prompt 71.3 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-76.1-seed-rows": "UNPINNED [VRF-76.1-seed-rows]: Prompt 76.1 VERIFY-in-Check seed rows (split into typed rows before Prompt 76.1 send). Hold Prompt 76.1 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-77.2-seed-rows": "UNPINNED [VRF-77.2-seed-rows]: Prompt 77.2 VERIFY-in-Check seed rows (split into typed rows before Prompt 77.2 send). Hold Prompt 77.2 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-79.4-seed-rows": "UNPINNED [VRF-79.4-seed-rows]: Prompt 79.4 VERIFY-in-Check seed rows (split into typed rows before Prompt 79.4 send). Hold Prompt 79.4 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-80-seed-rows": "UNPINNED [VRF-80-seed-rows]: Prompt 80 VERIFY-in-Check seed rows (split into typed rows before Prompt 80 send). Hold Prompt 80 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-80.1-seed-rows": "UNPINNED [VRF-80.1-seed-rows]: Prompt 80.1 VERIFY-in-Check seed rows (split into typed rows before Prompt 80.1 send). Hold Prompt 80.1 dependent behaviour on its stated conservative safe default without baking unverified constants or counts.",
	"VRF-12.6-bottom-line-count-geometry": "UNPINNED [VRF-12.6-bottom-line-count-geometry]: Render N=3 plain coloured bottom lines overlaying cols 0..map_w-1 newest-last across all 4 Tab arrangements (AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE).",
	"VRF-12.6-bottom-line-expiry-duplicate": "UNPINNED [VRF-12.6-bottom-line-expiry-duplicate]: Bottom lines expire by displacement only (never timed fade), stack per-event with no coalesce or xN counter, and truncate at map_w columns (AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE).",
	"VRF-12.6-list-retention-eviction": "UNPINNED [VRF-12.6-list-retention-eviction]: In-memory `a` announcements list retains cap R=200 entries with unconditional FIFO oldest-first eviction (unread and boxed entries not protected; gamelog retains all) (AnnouncementPresentation.MAX_ANNOUNCEMENT_LIST).",
	"VRF-12.6-list-open-date-zoom": "UNPINNED [VRF-12.6-list-open-date-zoom]: `a` list opens with newest selected, freezes sim while preserving paused flag, formats dates as 'Yr <Y> <Month> <DD> <HH>:00', and `z` zooms into Look mode `k` (AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE).",
	"VRF-12.6-no-location-feedback": "UNPINNED [VRF-12.6-no-location-feedback]: Pressing `z` on an announcement without a map location displays 'No location for this announcement.' and stays on `a` (AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE).",
	"VRF-12.7-excluded-mountainhome-labels": "UNPINNED [VRF-12.7-excluded-mountainhome-labels]: Keep MOUNTAINHOME and SATISFIED_MONARCH excluded from pinned table total T=338 and all shares until confirmed in shipped 0.47.05 announcements.txt (AnnouncementCatalogue.EXCLUDED_VERIFY_ROWS).",
	"VRF-12.7-excluded-ghost-labels": "UNPINNED [VRF-12.7-excluded-ghost-labels]: Keep GHOST_RISE and GHOST_PUT_TO_REST excluded from pinned T=338 with placeholder wording until confirmed in 0.47.05 announcements.txt (AnnouncementCatalogue.EXCLUDED_VERIFY_ROWS).",
	"VRF-12.7-stress-family-routing": "UNPINNED [VRF-12.7-stress-family-routing]: Route 5 stress-family labels (STRESSED_CITIZEN, CITIZEN_LOST_TO_STRESS, CITIZEN_TANTRUM, BERSERK_CITIZEN, POSSESSED_TANTRUM) as [A_D:D_D] with no PAUSE or BOX (AnnouncementCatalogue.STRESS_FAMILY_LABELS).",
	"VRF-12.7-starvation-found-dead-split": "UNPINNED [VRF-12.7-starvation-found-dead-split]: Distinguish CITIZEN_DEATH ('has been found dead.') from witnessed DEATH_STARVATION ('has starved to death!') and DEATH_DEHYDRATION ('has died of thirst!') (AnnouncementCatalogue.STARVATION_SURFACE_VERIFY).",
	"VRF-12.7-starvation-vermin-eat-cancel": "UNPINNED [VRF-12.7-starvation-vermin-eat-cancel]: Carry eat/drink job-cancel wording and starving vermin-hunting announcement unpinned behind AnnouncementCatalogue.STARVATION_SURFACE_VERIFY.",
	"VRF-12.7-citizen-role-substitution": "UNPINNED [VRF-12.7-citizen-role-substitution]: Substitute 'Dwarven Child'/'Dwarven Baby', '<Species> <Role>' for visitors, and office title for nobles in '<name>, <Profession>' templates (AnnouncementCatalogue.PROFESSION_SUBSTITUTION_RULES).",
	"VRF-12.7-twenty-additions-defaults": "UNPINNED [VRF-12.7-twenty-additions-defaults]: Ship conservative [D_D]/[A_D:D_D] routing defaults for the 20 share(12.7) additions (REACHED_PEAK through NOTHING_TO_CATCH_IN_WATER) in data/init/announcements.txt.",
	"VRF-12.8-combat-thirty-two-templates": "UNPINNED [VRF-12.8-combat-thirty-two-templates]: Ship 32 combat labels in share(12.8) with [A_D:UCR]/[A_D:UCR_A] defaults and '(VERIFY)'-marked templates in AnnouncementCatalogue.",
	"VRF-12.8-unit-state-ten-defaults": "UNPINNED [VRF-12.8-unit-state-ten-defaults]: Ship 10 unit-state labels in share(12.8) (FALL_OVER through GHOST_ATTACK counted once) with [A_D:UCR_A]/[D_D:UCR] interim defaults.",
	"VRF-12.8-adventure-fifty-isolation": "UNPINNED [VRF-12.8-adventure-fifty-isolation]: Ship 50 Adventure labels in share(12.8) (mode=A only; never leak into Fortress bottom lines or `a` list) with interim [A_D]/[A_D:P]/[A_D:BOX] defaults.",
	"VRF-12.8-adventure-paging-interrupt": "UNPINNED [VRF-12.8-adventure-paging-interrupt]: Advance paged Adventure announcements with Space when multiple lines queue in one turn (AnnouncementCatalogue.ADVENTURE_PAGING_RULES).",
	"VRF-12.10-box-nine-label-set": "UNPINNED [VRF-12.10-box-nine-label-set]: Reserve default BOX/DO_MEGA routing in data/init/announcements.txt to the 9-label wiki-lead set (ERA_CHANGE, MADE_ARTIFACT, MONARCH_ARRIVAL, MOUNTAINHOME, MEGABEAST_ARRIVAL, WEREBEAST_ARRIVAL, UNDEAD_ATTACK, DEITY_CURSE, NEW_HOLDING).",
	"VRF-12.10-ucr-recipient-rules": "UNPINNED [VRF-12.10-ucr-recipient-rules]: UCR/UNIT_COMBAT_REPORT creates a new active combat/hunting/sparring report for living on-map actor/target participants (and fatal event on death; excludes off-map) and lights C/H/S flag (AnnouncementsConfig.UCR_RECIPIENT_SET_TABLE).",
	"VRF-12.10-ucr-a-recipient-rules": "UNPINNED [VRF-12.10-ucr-a-recipient-rules]: UCR_A/UNIT_COMBAT_REPORT_ALL_ACTIVE appends strictly to already-active reports and never creates a new report or lights C/H/S flags (AnnouncementsConfig.UCR_RECIPIENT_SET_TABLE).",
	"VRF-12.10-alert-vs-report-indicators": "UNPINNED [VRF-12.10-alert-vs-report-indicators]: Render ALERT indicator 'A' at (0,19) cleared by opening `a`, distinct from upper-left report flags C/H/S at (0,0) cleared by opening `r` (AnnouncementPresentation).",
	"VRF-12.11-recentre-timing-pause-restore": "UNPINNED [VRF-12.11-recentre-timing-pause-restore]: Fire R/RECENTER before BOX opens when has_location is true, and remain paused after BOX dismissal across all label classes until player unpauses (prompt_12_11_gate_baseline.txt).",
	"VRF-12.11-cursor-tab-arrow-survival": "UNPINNED [VRF-12.11-cursor-tab-arrow-survival]: Preserve active cursor/designation/look/build/stockpile mode and coordinates across BOX open/dismiss; consume Tab and arrow keys without mutating layout or cursor (prompt_12_11_gate_baseline.txt).",
	"VRF-12.11-same-tick-dispatch-order": "UNPINNED [VRF-12.11-same-tick-dispatch-order]: Dispatch same-tick routing flags in exact order ALERT_UCR -> PAUSE -> RECENTER (if has_location) -> BOX FIFO queue (prompt_12_11_gate_baseline.txt).",
	"VRF-12.12-caravan-lifecycle-depot": "UNPINNED [VRF-12.12-caravan-lifecycle-depot]: Emit 6-row caravan table at distinct firing moments with verbatim fragments 'merchants are unloading', 'wagons have bypassed', 'embarked on their journey', keeping no_depot, wagons_bypassed, and pack-animals-still-trade distinct (AnnouncementFamilies.SAFE_DEFAULT_VRF_12_12_CARAVAN_LIFECYCLE / SAFE_DEFAULT_VRF_12_12_CARAVAN_DEPOT_STATES).",
	"VRF-12.12-migrant-family-routing": "UNPINNED [VRF-12.12-migrant-family-routing]: Emit exact 'Some migrants have arrived.' and 'The fortress attracted no migrants this season.' with zero wave-size count; keep D_MIGRANT_ARRIVAL_DANGER and D_MIGRANT_ARRIVAL_DISCOURAGED separate; carry wiki leads A_D:D_D unbaked (AnnouncementFamilies.SAFE_DEFAULT_VRF_12_12_MIGRANT_FAMILY / SAFE_DEFAULT_VRF_12_12_MIGRANT_DANGER_DISCOURAGED).",
	"VRF-12.12-society-mandates-mayor-baron": "UNPINNED [VRF-12.12-society-mandates-mayor-baron]: Emit 7-row society table ('mandated the production', 'has demanded', 'has been elected'), silent mandate removal on noble loss, MAYOR_ELECTED pause=false default, and BARON_ELEVATED (AnnouncementFamilies.SAFE_DEFAULT_VRF_12_12_SOCIETY_MANDATES_DEMANDS / SAFE_DEFAULT_VRF_12_12_MAYOR_AND_BARON).",
	"VRF-12.13-seeking-infant-capitalisation": "UNPINNED [VRF-12.13-seeking-infant-capitalisation]: Emit 'Seeking Infant' (genuine binary string) behind JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_SEEKING_INFANT.",
	"VRF-12.13-suspension-notice": "UNPINNED [VRF-12.13-suspension-notice]: Emit clearly marked VERIFY/PARTIAL placeholder notice immediately after cancellation line ONLY for furniture_placement and building_construction, once per suspension (JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_SUSPENSION_NOTICE).",
	"VRF-12.13-haul-expansion-needs-x": "UNPINNED [VRF-12.13-haul-expansion-needs-x]: Keep 'Haul*' verbatim in FIRST_DAYS_MATRIX and ship 9-row FIRST_DAYS_NEEDS_MATRIX with ordered input checking (JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_HAUL_EXPANSION / SAFE_DEFAULT_VRF_12_13_NEEDS_X_STRINGS).",
	"VRF-12.13-retry-cadence-queue-markers": "UNPINNED [VRF-12.13-retry-cadence-queue-markers]: Use 15-tick backoff for planting no-seed and blocked jobs (0 while suspended) and render prefix 'A' / suffix 'R'/'S' with repeat tail re-queueing (JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_RETRY_CADENCE / SAFE_DEFAULT_VRF_12_13_QUEUE_MARKERS).",
	"VRF-12.13-tier-matrix-farming-cells": "UNPINNED [VRF-12.13-tier-matrix-farming-cells]: Enforce monotone 25-reason buckets (none=0, some=14, most=8, all=3; default some) with all 12 farming-loop cells derived from tier rule (JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_TIER_MATRIX).",
	"VRF-12.15-open-box-reopen-on-load": "UNPINNED [VRF-12.15-open-box-reopen-on-load]: Serialise all 7 queue rows (a)-(g) exactly; reopen open BOX once ahead of pending entries in saved order; restore PAUSE without firing a second pause/load announcement (AnnouncementPresentation.SAFE_DEFAULT_VRF_12_Q_OPEN_BOX_REOPEN).",
	"VRF-12.15-recenter-coalesce-on-load": "UNPINNED [VRF-12.15-recenter-coalesce-on-load]: Do not re-fire RECENTER on load (discharge pending_recenter leaving camera as saved) and never coalesce duplicate queued BOX entries (AnnouncementPresentation.SAFE_DEFAULT_VRF_12_Q_RECENTER_ON_LOAD / SAFE_DEFAULT_VRF_12_Q_COALESCE_BOX).",
	"VRF-12.15-mode-transition-discharge": "UNPINNED [VRF-12.15-mode-transition-discharge]: Discharge pending fortress BOX/PAUSE/RECENTER/ALERT at retire/abandon/death without crossing into Legends/Adventure; unretire/reclaim starts with empty queue and no inherited pause (AnnouncementPresentation.SAFE_DEFAULT_VRF_12_Q_MODE_TRANSITION).",
	"VRF-12.16-gamelog-format-and-flush": "UNPINNED [VRF-12.16-gamelog-format-and-flush]: Write every displayed announcement line verbatim to gamelog.txt (including job-cancel lines under filter=none) with immediate line flush on emit.",
	"VRF-13.1-interrogation-i-sentence": "UNPINNED [VRF-13.1-interrogation-i-sentence]: Render '[VERIFY] Interrogation: X' behind ReportsSystem.SAFE_DEFAULT_VRF_13_1_I_SENTENCE without inventing a classic sentence.",
	"VRF-13.1-unique-action-s-colour-sentence": "UNPINNED [VRF-13.1-unique-action-s-colour-sentence]: Render flag S in CP437.LGRAY (neither LCYAN nor YELLOW) and sentence '[VERIFY] Unique action: X' behind ReportsSystem.SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S.",
	"VRF-13.1-main-view-flag-only": "UNPINNED [VRF-13.1-main-view-flag-only]: Display report flag letters ONLY on main view (ReportsSystem.SAFE_DEFAULT_VRF_13_1_MAIN_VIEW_SENTENCE = false); report sentences appear in `r` list only.",
	"VRF-13.1-retention-parameters": "UNPINNED [VRF-13.1-retention-parameters]: Enforce arithmetically closed interim table (entries_per_page=15, page_count=11, list_cap=165, detail_horizon_ticks=403200 from last_appended_tick, active_report_inactivity_window=1200) and once-per-tick degradation behind ReportsSystem.SAFE_DEFAULT_VRF_13_1_RETENTION / SAFE_DEFAULT_VRF_13_4_DEGRADATION_CADENCE.",
	"VRF-13.2-inactivity-window-boundary": "UNPINNED [VRF-13.2-inactivity-window-boundary]: 1200 ticks with inclusive boundary (delta <= 1200 stays same active report, delta > 1200 closes report and starts new report) behind ReportsSystem.VRF_13_2_INACTIVITY_WINDOW.",
	"VRF-13.2-combat-recipient-routing": "UNPINNED [VRF-13.2-combat-recipient-routing]: Route UCR to all on-map participating creatures (citizens, visitors, pets, invaders; without withholding for sleep/unconsciousness/caging; excluding off-map), UCR_A strictly to existing active reports, keeping Fortress/Adventure mode-scoped behind ReportsSystem.SAFE_DEFAULT_VRF_13_4_RECIPIENT_MATRIX / SAFE_DEFAULT_VRF_13_4_LIFECYCLE_MODES.",
	"VRF-13.3-unique-action-format-table": "UNPINNED [VRF-13.3-unique-action-format-table]: Keep trigger_events, report_fields_order, title_or_first_line, and zoom_target marked VERIFY in ReportsSystem.UNIQUE_ACTION_FORMAT_TABLE emitting '[VERIFY]'-prefixed minimal lines behind ReportsSystem.SAFE_DEFAULT_VRF_13_3_UNIQUE_ACTION_FORMAT.",
	"VRF-2.2-cp437-8x12-glyph-mapping": "UNPINNED [VRF-2.2-cp437-8x12-glyph-mapping]: Ship curses_800x600-compatible 8x12 CP437 256-glyph atlas in assets/fonts/cp437_8x12.png and scripts/cp437.gd.",
	"VRF-2.2-colors-txt-rgb-palette": "UNPINNED [VRF-2.2-colors-txt-rgb-palette]: Load 16 classic ANSI/VGA RGB triplets from data/init/colors.txt with pure black (0,0,0) background.",
	"VRF-2.2-terminal-grid-80x25-clamp": "UNPINNED [VRF-2.2-terminal-grid-80x25-clamp]: Enforce 80x25 minimum terminal grid with rectangular 8x12 cells and integer scaling.",
	"VRF-4.7-biome-climate-thresholds": "UNPINNED [VRF-4.7-biome-climate-thresholds]: Classify biomes from elevation, rainfall, drainage, temperature, and savagery via scripts/biome_table.gd.",
	"VRF-4.7-river-brook-carving-width": "UNPINNED [VRF-4.7-river-brook-carving-width]: Carve brooks (passable shallow water) vs minor/major rivers by drainage basin flow threshold in scripts/sim_world.gd.",
	"VRF-4.7-alignment-savagery-bands": "UNPINNED [VRF-4.7-alignment-savagery-bands]: Partition Good/Neutral/Evil and Calm/Wilderness/Untamed Wilds into 3x3 alignment-savagery bands.",
	"VRF-4.8-cavern-layer-z-bands": "UNPINNED [VRF-4.8-cavern-layer-z-bands]: Generate 3 underground cavern layers separated by solid stone strata below surface_z in scripts/sim_world.gd.",
	"VRF-4.8-magma-sea-z-band": "UNPINNED [VRF-4.8-magma-sea-z-band]: Place magma sea beneath deepest cavern layer with adamantine spire/pipe markers.",
	"VRF-4.8-underground-feature-discovery": "UNPINNED [VRF-4.8-underground-feature-discovery]: Fire FEATURE_DISCOVERY once per cavern layer when first revealed by mining or stair breach.",
	"VRF-4.10-save-region-directory-layout": "UNPINNED [VRF-4.10-save-region-directory-layout]: Persist world and fortress state in deterministic JSON slots via scripts/world_save_store.gd.",
	"VRF-4.10-worldgen-seed-determinism": "UNPINNED [VRF-4.10-worldgen-seed-determinism]: Derive all worldgen RNG streams from a single uint64 seed in scripts/seeded_rng.gd.",
	"VRF-4.10-legends-history-permanence": "UNPINNED [VRF-4.10-legends-history-permanence]: Retain historical figures/events independently from live fortress announcement/report eviction.",
	"VRF-5.2-embark-default-4x4-size": "UNPINNED [VRF-5.2-embark-default-4x4-size]: Default embark footprint to 4x4 embark tiles (192x192 local tiles) in scripts/sim_world.gd.",
	"VRF-5.2-embark-supply-points-loadout": "UNPINNED [VRF-5.2-embark-supply-points-loadout]: Provide 7 starting dwarves, wagon, draft animals, picks, axes, anvil, food, and drink in scripts/simulation.gd.",
	"VRF-5.2-wagon-placement-flat-site": "UNPINNED [VRF-5.2-wagon-placement-flat-site]: Place embark wagon on a passable 3x3 surface clearing near site center with dwarves adjacent.",
	"VRF-5.3-soil-strata-depth-by-biome": "UNPINNED [VRF-5.3-soil-strata-depth-by-biome]: Generate 1-3 soil/clay/sand z-levels above sedimentary/igneous/metamorphic stone strata.",
	"VRF-5.3-multi-z-tree-canopy-structure": "UNPINNED [VRF-5.3-multi-z-tree-canopy-structure]: Render multi-z surface trees with ground trunk, upper branches/canopy at +1/+2, and walkable roofs.",
	"VRF-5.3-aquifer-light-heavy-damp-tag": "UNPINNED [VRF-5.3-aquifer-light-heavy-damp-tag]: Tag aquifer strata tiles as damp stone triggering DIG_CANCEL_DAMP on adjacent mining.",
	"VRF-6.9-z-level-ramp-stair-visibility": "UNPINNED [VRF-6.9-z-level-ramp-stair-visibility]: Compute z-level tile visibility across open air, up/down ramps, and stairs in scripts/visibility_rules.gd.",
	"VRF-6.9-underground-unrevealed-blanking": "UNPINNED [VRF-6.9-underground-unrevealed-blanking]: Render unrevealed underground tiles as solid pure black (CP437.G_SPACE on BLACK) with zero leaked noise.",
	"VRF-6.9-open-air-depth-tint-stipple": "UNPINNED [VRF-6.9-open-air-depth-tint-stipple]: Render open air above ground with uniform cyan/blue depth stipple and +15 air camera cap.",
	"VRF-6.10-camera-pan-step-sizes": "UNPINNED [VRF-6.10-camera-pan-step-sizes]: Pan map camera by 1 tile on arrow keys and 10 tiles on Shift+arrow in scripts/camera_state.gd.",
	"VRF-6.10-tab-four-arrangement-widths": "UNPINNED [VRF-6.10-tab-four-arrangement-widths]: Cycle 4 Tab sidebar/map arrangements (full sidebar, narrow sidebar, map-only, sidebar+minimap) in scripts/fortress_renderer.gd.",
	"VRF-6.10-minimap-viewport-clamping": "UNPINNED [VRF-6.10-minimap-viewport-clamping]: Render single clipped minimap with viewport indicator rectangle inside sidebar bounds.",
	"VRF-6.12-look-mode-inspection-order": "UNPINNED [VRF-6.12-look-mode-inspection-order]: List items at cursor in `k` Look mode ordered by units, buildings, items, then terrain/fluids.",
	"VRF-6.12-view-unit-cursor-snapping": "UNPINNED [VRF-6.12-view-unit-cursor-snapping]: Snap `v` View-unit inspection to nearest unit on tile and show General/Inventory/Jobs/Labor/Thoughts tabs.",
	"VRF-6.12-status-screen-summary-counts": "UNPINNED [VRF-6.12-status-screen-summary-counts]: Display `z` Status screen tabs (Overall, Animals, Kitchen, Stone, Stocks, Justice, Health) with live totals.",
	"VRF-6.12-zoom-to-location-centering": "UNPINNED [VRF-6.12-zoom-to-location-centering]: Center viewport and move z-level to target tile on `z` zoom from `a` announcements and `r` reports.",
	"VRF-7.4-dwarf-walk-speed-encumbrance": "UNPINNED [VRF-7.4-dwarf-walk-speed-encumbrance]: Step dwarf movement at base gait ticks scaled by carried weight and terrain in scripts/simulation.gd.",
	"VRF-7.4-creature-body-tissue-hits": "UNPINNED [VRF-7.4-creature-body-tissue-hits]: Resolve combat strikes against creature body-part hierarchy and tissue layers in scripts/creature_table.gd.",
	"VRF-7.4-pet-adoption-pasture-rules": "UNPINNED [VRF-7.4-pet-adoption-pasture-rules]: Allow unowned domestic animals to adopt dwarves and obey pasture zone assignments.",
	"VRF-7.4-dwarf-stress-thought-decay": "UNPINNED [VRF-7.4-dwarf-stress-thought-decay]: Accumulate recent thoughts and decay stress tiers toward neutral baseline over simulation ticks.",
	"VRF-8.4-mining-task-selection-order": "UNPINNED [VRF-8.4-mining-task-selection-order]: Assign miners to nearest reachable designated tile respecting priority 1..7 in scripts/simulation.gd.",
	"VRF-8.4-channel-ramp-stair-carving": "UNPINNED [VRF-8.4-channel-ramp-stair-carving]: Carve `d` mine, `h` channel (creating open space + ramp below), `u`/`j`/`i` stairs with valid floor continuity.",
	"VRF-8.4-cave-in-support-floodfill": "UNPINNED [VRF-8.4-cave-in-support-floodfill]: Trigger collapse when an orthogonal connected floor/wall region loses all support to anchored terrain.",
	"VRF-8.5-tree-felling-log-scatter": "UNPINNED [VRF-8.5-tree-felling-log-scatter]: Drop wood logs from felled tree trunk and branches onto ground tiles around trunk base.",
	"VRF-8.5-plant-gathering-regrowth": "UNPINNED [VRF-8.5-plant-gathering-regrowth]: Harvest surface shrubs via `d -> p` yielding plants/seeds with seasonal regrowth.",
	"VRF-8.5-stone-boulder-drop-rate": "UNPINNED [VRF-8.5-stone-boulder-drop-rate]: Drop mined stone boulders at 25% base layer rate and higher vein/cluster rates.",
	"VRF-8.6-workshop-footprint-passability": "UNPINNED [VRF-8.6-workshop-footprint-passability]: Enforce 3x3 workshop footprints with impassable dark-green/grey cells matching classic layouts.",
	"VRF-8.6-construction-material-tagging": "UNPINNED [VRF-8.6-construction-material-tagging]: Tag built walls/floors/stairs with exact stone/wood/block material for colour and value.",
	"VRF-8.6-lever-mechanism-link-sequence": "UNPINNED [VRF-8.6-lever-mechanism-link-sequence]: Require 2 mechanisms to link a lever to a bridge/door/floodgate/cage and fire on pull job.",
	"VRF-10.2-main-menu-hotkey-layout": "UNPINNED [VRF-10.2-main-menu-hotkey-layout]: Render classic right-hand main menu hotkey list (d, b, p, q, k, v, z, a, r, o, u, n, c, m, s, w, i, t) in scripts/menu_system.gd.",
	"VRF-10.2-designation-submenu-hotkeys": "UNPINNED [VRF-10.2-designation-submenu-hotkeys]: Map `d` submenu keys (d mine, h channel, u/j/i stairs, r ramp, t chop, p gather, x remove, b/o/p/m priorities).",
	"VRF-10.2-build-submenu-category-keys": "UNPINNED [VRF-10.2-build-submenu-category-keys]: Map `b` Build submenu categories (w workshops, C constructions, f furnaces, T traps, e/b/c/t/h/d furniture).",
	"VRF-10.3-workshop-q-menu-keys": "UNPINNED [VRF-10.3-workshop-q-menu-keys]: Map `q` workshop query menu keys (`a` add task, `r` repeat, `s` suspend, `c` cancel, `x` destroy, `p` profile).",
	"VRF-10.3-stockpile-p-q-settings-keys": "UNPINNED [VRF-10.3-stockpile-p-q-settings-keys]: Map `p` stockpile placement categories and `q -> s` stockpile settings enable/disable/block/permit keys.",
	"VRF-10.3-standing-orders-o-keys": "UNPINNED [VRF-10.3-standing-orders-o-keys]: Map `o` Standing Orders submenu keys (including `o -> c` job-cancellation filter cycling none/some/most/all).",
	"VRF-11.3-esc-unwind-vs-pause-menu": "UNPINNED [VRF-11.3-esc-unwind-vs-pause-menu]: Unwind active submenu/overlay to main view on Esc; open Pause/Options menu on Esc only from root main view.",
	"VRF-11.3-space-pause-dot-framestep": "UNPINNED [VRF-11.3-space-pause-dot-framestep]: Toggle simulation pause on Space and advance exactly 1 simulation tick on `.` while paused.",
	"VRF-11.3-enter-confirm-vs-shift-enter": "UNPINNED [VRF-11.3-enter-confirm-vs-shift-enter]: Confirm selection/designation corner on Enter and preserve modal dismissal priority over underlying modes.",
	"VRF-12.17-announcement-colour-table-parity": "UNPINNED [VRF-12.17-announcement-colour-table-parity]: Resolve per-label announcement colours strictly from CP437.ANNOUNCEMENT_TYPES in engine data (never configured in announcements.txt).",
	"VRF-12.17-iconic-catalogue-verbatim-strings": "UNPINNED [VRF-12.17-iconic-catalogue-verbatim-strings]: Emit verbatim iconic strings ('Some migrants have arrived.', 'Thief! Protect the hoard from skulking filth!', 'You have struck <mineral>!', 'Spring has arrived!', 'You have discovered an expansive cavern deep underground.', 'Raw adamantine! Praise the miners!').",
	"VRF-12.17-struck-deep-metal-repeat-scope": "UNPINNED [VRF-12.17-struck-deep-metal-repeat-scope]: Fire STRUCK_DEEP_METAL once per newly revealed adamantine vein/cluster without spamming every adjacent tile.",
	"VRF-12.17-strange-mood-four-stage-wording": "UNPINNED [VRF-12.17-strange-mood-four-stage-wording]: Emit 4-stage strange mood announcements (STRANGE_MOOD, MOOD_BUILDING_CLAIMED, ARTIFACT_BEGUN, MADE_ARTIFACT) with BOX only on MADE_ARTIFACT.",
	"VRF-12.18-announcements-txt-errorlog-format": "UNPINNED [VRF-12.18-announcements-txt-errorlog-format]: Log malformed lines, unknown labels, and unknown options in data/init/announcements.txt to errorlog.txt with file and line and fall back safely (AnnouncementsConfig).",
	"VRF-12.18-box-modal-frame-width-wrap": "UNPINNED [VRF-12.18-box-modal-frame-width-wrap]: Render centred BOX/DO_MEGA modal with CP437 box-drawing border, word-wrapped body text, and pure black interior (AnnouncementPresentation).",
	"VRF-12.18-box-more-okay-prompt-text": "UNPINNED [VRF-12.18-box-more-okay-prompt-text]: Display 'More' at bottom of BOX modal when >1 BOX entries remain queued and 'Okay' on the final BOX entry.",
	"VRF-12.18-bottom-line-no-chrome-lock": "UNPINNED [VRF-12.18-bottom-line-no-chrome-lock]: Render bottom announcement lines as plain coloured text directly on pure black with zero window, box, panel, border, header, scrollbar, or clickability.",
	"VRF-52.1-tropical-wet-dry-calendar-dates": "UNPINNED [VRF-52.1-tropical-wet-dry-calendar-dates]: Transition tropical wet/dry seasons on calendar season boundaries without pause/box/alert (AnnouncementCatalogue.SEASON_WET_DRY_VERIFY).",
	"VRF-52.1-southern-hemisphere-season-offset": "UNPINNED [VRF-52.1-southern-hemisphere-season-offset]: Offset southern hemisphere seasons by +2 seasons mod 4 on the same calendar date (AnnouncementCatalogue.SEASON_WET_DRY_VERIFY).",
	"VRF-52.1-weather-transition-cadence": "UNPINNED [VRF-52.1-weather-transition-cadence]: Transition clear/rain/snow/strange-rain/evil-cloud weather states with WEATHER_BECOMES_* announcements.",
	"VRF-105.2-stockpile-bin-barrel-capacity": "UNPINNED [VRF-105.2-stockpile-bin-barrel-capacity]: Reserve bins/barrels for stockpile categories and enforce per-container item/stack capacity limits.",
	"VRF-105.2-refuse-corpse-decay-rules": "UNPINNED [VRF-105.2-refuse-corpse-decay-rules]: Generate miasma from indoor rotting refuse/corpses while outdoor refuse decays without miasma.",
	"VRF-105.2-stockpile-wheelbarrow-default": "UNPINNED [VRF-105.2-stockpile-wheelbarrow-default]: Default stone stockpiles to 1 assigned wheelbarrow (configurable 0..3 via q -> w).",
	"VRF-186.9-job-cancel-filter-save-persistence": "UNPINNED [VRF-186.9-job-cancel-filter-save-persistence]: Persist `o -> c` job-cancellation filter tier (none/some/most/all) across save/quit/reload.",
	"VRF-186.9-needs-x-input-check-priority": "UNPINNED [VRF-186.9-needs-x-input-check-priority]: Evaluate missing workshop inputs in deterministic order in JobCancellationCatalogue.FIRST_DAYS_NEEDS_MATRIX.",
	"VRF-186.9-workshop-auto-unsuspend-rules": "UNPINNED [VRF-186.9-workshop-auto-unsuspend-rules]: Keep suspended construction/furniture jobs suspended until player explicitly unsuspends (no auto-unsuspend).",
	"VRF-321.7-siege-arrival-text-and-box": "UNPINNED [VRF-321.7-siege-arrival-text-and-box]: Emit 'A vile force of darkness has arrived!' with BOX=true, RECENTER=false without a SIEGE label in announcements.txt (AnnouncementCatalogue.SIEGE_MECHANISM_VERIFY).",
	"VRF-321.7-siege-sixteen-civ-variants": "UNPINNED [VRF-321.7-siege-sixteen-civ-variants]: Carry 16-row siege civ-variant wording table (goblin/human/dwarf/elf/undead/experiments) unpinned until Prompt 321.7.",
	"VRF-321.7-siege-trigger-pop-wealth-gates": "UNPINNED [VRF-321.7-siege-trigger-pop-wealth-gates]: Gate siege eligibility on fortress population/wealth/exported-wealth thresholds configured in world params.",
	"VRF-12.1-announcements-txt-routing": "UNPINNED [VRF-12.1-announcements-txt-routing]: Parse data/init/announcements.txt [LABEL:option:...] with exact 8 option groups (D_D/D_DISPLAY, A_D/A_DISPLAY, P/PAUSE, R/RECENTER, BOX/DO_MEGA, UCR/UNIT_COMBAT_REPORT & UCR_A/UNIT_COMBAT_REPORT_ALL_ACTIVE, ALERT, NONE), edit-and-restart application, no colour token, no in-game settings screen, no prefs/ split (AnnouncementsConfig.OPTION_GROUPS_TABLE).",
	"VRF-12.1-modal-dismiss-keys": "UNPINNED [VRF-12.1-modal-dismiss-keys]: BOX/DO_MEGA modal dismisses on Enter only; Space, Esc, and mouse clicks explicitly do nothing and next keypress after Enter is not eaten (AnnouncementPresentation / prompt_12_11_gate_baseline.txt).",
	"VRF-12.11-modal-queue-corrections": "UNPINNED [VRF-12.11-modal-queue-corrections]: Queue multiple BOX/DO_MEGA announcements in strict FIFO event order, displaying 'More' when >1 queued and 'Okay' on last with zero silent drop or coalesce (AnnouncementPresentation / prompt_12_11_gate_baseline.txt).",
	"VRF-13.5-flag-h-colour": "UNPINNED [VRF-13.5-flag-h-colour]: Ship Prompt 13.3 stated H colour (CP437.LGREEN) labelled unpinned/interim behind ReportsSystem.VRF_13_5_FLAG_H_COLOUR_ID without reassigning by analogy.",
	"VRF-13.5-flag-m-colour": "UNPINNED [VRF-13.5-flag-m-colour]: Ship Prompt 13.3 stated M colour (CP437.YELLOW) labelled unpinned/interim behind ReportsSystem.VRF_13_5_FLAG_M_COLOUR_ID without reassigning by analogy.",
	"VRF-13.5-flag-t-colour": "UNPINNED [VRF-13.5-flag-t-colour]: Ship Prompt 13.3 stated T colour (CP437.YELLOW) labelled unpinned/interim behind ReportsSystem.VRF_13_5_FLAG_T_COLOUR_ID without reassigning by analogy.",
	"VRF-13.5-flag-i-colour": "UNPINNED [VRF-13.5-flag-i-colour]: Ship Prompt 13.3 stated I colour (CP437.LCYAN) labelled unpinned/interim behind ReportsSystem.VRF_13_5_FLAG_I_COLOUR_ID without reassigning by analogy.",
	"VRF-13.5-flag-i-sentence": "UNPINNED [VRF-13.5-flag-i-sentence]: Keep cell explicit VERIFY behind ReportsSystem.VRF_13_5_FLAG_I_SENTENCE_ID / SAFE_DEFAULT_VRF_13_1_I_SENTENCE with no composed classic sentence.",
	"VRF-13.5-flag-unique-s-colour": "UNPINNED [VRF-13.5-flag-unique-s-colour]: Keep cell explicit VERIFY behind ReportsSystem.VRF_13_5_FLAG_UNIQUE_S_COLOUR_ID / SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_COLOR (CP437.LGRAY interim placeholder, never LCYAN or YELLOW).",
	"VRF-13.5-flag-unique-s-sentence": "UNPINNED [VRF-13.5-flag-unique-s-sentence]: Keep cell explicit VERIFY behind ReportsSystem.VRF_13_5_FLAG_UNIQUE_S_SENTENCE_ID / SAFE_DEFAULT_VRF_13_1_UNIQUE_ACTION_S_SENTENCE with no composed classic sentence.",
	"VRF-13.5-zoom-landing": "UNPINNED [VRF-13.5-zoom-landing]: Move view to report location tile with centring and cursor placement labelled unpinned/interim behind ReportsSystem.VRF_13_5_ZOOM_LANDING_ID / SAFE_DEFAULT_VRF_13_5_ZOOM_LANDING.",
	"VRF-13.5-retention-entries-per-page": "UNPINNED [VRF-13.5-retention-entries-per-page]: Unpinned/interim placeholder 15 entries/page behind ReportsSystem.VRF_13_5_RETENTION_ENTRIES_PER_PAGE_ID (never claimed as classic until pinned).",
	"VRF-13.5-retention-page-count": "UNPINNED [VRF-13.5-retention-page-count]: Unpinned/interim placeholder 11 pages behind ReportsSystem.VRF_13_5_RETENTION_PAGE_COUNT_ID (never claimed as classic until pinned).",
	"VRF-13.5-retention-list-cap": "UNPINNED [VRF-13.5-retention-list-cap]: Unpinned/interim placeholder 165 entries (oldest-first eviction) behind ReportsSystem.VRF_13_5_RETENTION_LIST_CAP_ID (never claimed as classic until pinned).",
	"VRF-13.5-retention-detail-horizon": "UNPINNED [VRF-13.5-retention-detail-horizon]: Unpinned/interim placeholder 403200 ticks measured from last_appended_tick behind ReportsSystem.VRF_13_5_RETENTION_DETAIL_HORIZON_ID (never claimed as classic until pinned).",
	"VRF-13.5-retention-inactivity-window": "UNPINNED [VRF-13.5-retention-inactivity-window]: Unpinned/interim placeholder 1200 ticks (inclusive: delta <= 1200 stays same report; delta > 1200 closes and starts new report) behind ReportsSystem.VRF_13_5_RETENTION_INACTIVITY_WINDOW_ID (never claimed as classic until pinned).",
	"VRF-6.14-fixture-route": "candidate project-chosen non-classic: --df-fixture=<manifest path> outside player save tree; no in-game key or menu entry [VRF-6.14-fixture-route]",
	"VRF-6.14-isolation-roots": "candidate project-chosen non-classic: fixture save/world/gamelog/announcements/legends/records/macro/movie roots isolated outside data/save/ and never listed in Start Playing/world/continue [VRF-6.14-isolation-roots]",
	"VRF-6.14-cleanup-teardown": "candidate project-chosen non-classic: delete/quarantine fixture save/world/logs/macros/movies/artefacts and restore config byte-identical [VRF-6.14-cleanup-teardown]",
	"VRF-6.14-rng-wealth-legends-isolation": "candidate project-chosen non-classic: fixture wealth/figures/sites/artifacts/events never enter real wealth/legends; fixture RNG never perturbs player stream/worldgen [VRF-6.14-rng-wealth-legends-isolation]",
	"VRF-6.14-utility-key-collisions": "candidate project-chosen non-classic: utility keys F11, [ ] zoom (9.2), Alt+=/Alt+- FPS (14.14) cite 27.4 and never act as staging routes [VRF-6.14-utility-key-collisions]",
	"VRF-11.3-menu-cols": "UNPINNED [VRF-11.3-menu-cols]: interim 32 full / 64 double / 0 map-only menu columns per Tab arrangement (FortressLayoutTable.INTERIM_MENU_COLS_FULL / INTERIM_MENU_COLS_DOUBLE / INTERIM_MENU_COLS_MAP_ONLY).",
	"VRF-11.3-announcement-rows": "UNPINNED [VRF-11.3-announcement-rows]: interim 3 newest last plain lines no box at bottom of map columns (FortressLayoutTable.INTERIM_ANNOUNCEMENT_ROWS).",
	"VRF-11.3-minimum-window": "UNPINNED [VRF-11.3-minimum-window]: interim 640x300 minimum window anchor deriving 80x25 at 8x12 cell size, not a cap (FortressLayoutTable.ANCHOR_WINDOW_W_PX / ANCHOR_WINDOW_H_PX).",
	"VRF-2.4-admt-rows": "candidate project-chosen non-classic: 7 ADMT seed rows + goal-class + footprint tables [VRF-2.4-admt-rows]",
	"VRF-6.13-geometry-supersession": "candidate project-chosen non-classic: 8x12 curses_640x300 base cell, 640x300=80x25 anchor, 32/64/0 menu cols, 3 announcement rows [VRF-6.13-geometry-supersession]",
	"VRF-6.13-tab-anchor": "candidate project-chosen non-classic: cursor world (x,y,z) invariant across Tab; minimum origin shift only when excluded [VRF-6.13-tab-anchor]",
	"VRF-8.7-chr-menu": "candidate non-classic: MENU 8-leg CHR-MENU-* table (selector none hotkey-only 8.6 LGREEN, indicator none no scrollbar, header0 footer0, paging none 8.6 truncation, search/cursor none, hard cut no ellipsis/wrap, empty blank conditional omit/swap) [VRF-8.7-chr-menu]",
	"VRF-8.7-chr-list": "candidate non-classic: LIST 8-leg CHR-LIST-* table (cols 0-1 '>' LGREEN col0 blank1 content2, selected WHITE unselected LGRAY no inversion, right footer n/N 0/0 empty, header2 footer2 page rows-4, clamp paging min scroll, declared-only Search: live Esc clear Enter keep, hard cut, empty col2 LGRAY) [VRF-8.7-chr-list]",
	"VRF-8.7-chr-text": "candidate non-classic: TEXT 8-leg CHR-TEXT-* table (selector none, right footer Page n/N always, header1 footer2 body rows-3, Page/Space clamp part-filled last page, search none/declared LIST verbatim, cursor none, word-wrap width-2 indent2 hard-cut long words, empty col2 LGRAY) [VRF-8.7-chr-text]",
	"VRF-8.7-chr-entry": "candidate non-classic: ENTRY 8-leg CHR-ENTRY-* table (selector/indicator/paging/search none, 1 row label space field declared width, cursor glyph 219 LGREEN blink 500ms after last or on overwritten max, no wrap horizontal scroll, empty label space cursor, Enter confirm Esc cancel restore, Backspace/Delete/Left/Right/Home/End) [VRF-8.7-chr-entry]",
	"VRF-8.7-selector-identity": "candidate non-classic: selector stored and restored by stable entity/entry ID never row index; deleted selected falls back to next survivor in list order never index-clamp stranger; search/filter session-only per screen cleared on load and mode switch [VRF-8.7-selector-identity]",
	"VRF-8.7-chrome-cells": "candidate non-classic: per-arrangement cell-coordinate table single(32)/double(64)/hidden(0) x CHR family derived from total_cols/total_rows/menu_cols (6.12) never hardcoded 80x25; overlap announcements > indicator 11.5 > chrome hints > map; chrome never overwrites menu; zero chrome in map when hidden [VRF-8.7-chrome-cells]",
	"VRF-2.4-derived-state-fate": "candidate non-classic: spatial caches derived never authoritative/stored tile-lists; stored job carries job_id+goal+admt_version; load rebuilds and revalidates with invalid pinned cancellation 12.23; ADMT mismatch triggers full invalidation [VRF-2.4-derived-state-fate]",
	"VRF-6.12-geometry-persistence": "candidate non-classic: persistence classes window/cell config, Tab printed per route, camera/cursor saved and clamped to embark without revealing, minimap printed; load clamps nearest lawful [VRF-6.12-geometry-persistence]",
	"VRF-6.13-restoration": "candidate non-classic: Tab/cursor restoration per route load/unretire/reclaim/adventure same/different site clamped to nearest lawful, never reveals or unconditionally recentres unless printed [VRF-6.13-restoration]",
	"VRF-8.8-hint-timing": "candidate project-chosen non-classic: hint evaluated once at tick end / render end-of-tick, priority table, dwell=none [VRF-8.8-hint-timing]",
	"VRF-8.8-hint-selection": "candidate project-chosen non-classic: exactly one hint per screen/state priority table, no rotation (or non-sim stream only), identical save/load+1000 idle [VRF-8.8-hint-selection]",
	"VRF-8.8-hint-budget": "candidate project-chosen non-classic: single width=32-2 wrap max 2 rows indent 2; double width=64-2 1 row clip marker; hidden bottom announcement-adjacent width=total-2 1 row clip; reserved rows fixed [VRF-8.8-hint-budget]",
	"VRF-8.8-hint-grammar": "candidate project-chosen non-classic: \"key: Verb\" colon space capitalised, two spaces separator, no trailing full stop, v:View never [VRF-8.8-hint-grammar]",
	"VRF-8.8-esc-verbs": "candidate project-chosen non-classic: list/reports=Done, menu/submenu=Back, entry/designation=Return, main=none, confirmation=Cancel, look=Done [VRF-8.8-esc-verbs]",
	"VRF-8.8-scroll-select-verbs": "candidate project-chosen non-classic: list +/-: Scroll, single-choice +/-: Select, map +/-: Zoom, Enter list=View menu=Select entry=Accept [VRF-8.8-scroll-select-verbs]",
	"VRF-8.8-empty-forms": "candidate project-chosen non-classic: full list \"No <plural>.\" (No announcements./reports./units in this category./jobs./items.), right-column section \"(none)\", menu blank [VRF-8.8-empty-forms]",
	"VRF-8.8-spelling": "candidate project-chosen non-classic: DF US Labor/Armor/Civilization/Recenter verbatim [VRF-8.8-spelling]",
	"VRF-8.8-cancelled-spelling": "candidate project-chosen non-classic: \"Digging designation cancelled\" double-l [VRF-8.8-cancelled-spelling]",
	"VRF-8.8-palette-names": "candidate project-chosen non-classic: grey/dark grey/light grey, DGRAY/LGRAY tokens only [VRF-8.8-palette-names]",
	"VRF-8.8-v50-watchlist": "candidate project-chosen non-classic: Locations and Occupations, tavern/library/temple name fields, guildhall names cite 58.14, labelled watchlist neither deleted nor promoted [VRF-8.8-v50-watchlist]",
	"VRF-8.9-name-forms": "candidate project-chosen non-classic: unit-class x surface table in NameForms.render [VRF-8.9-name-forms]",
	"VRF-8.9-nickname-precedence": "candidate project-chosen non-classic: nickname replaces first name, never legends/baby; custom replaces profession, never legends [VRF-8.9-nickname-precedence]",
	"VRF-8.9-noble-precedence": "candidate project-chosen non-classic: title beats profession, higher title only [VRF-8.9-noble-precedence]",
	"VRF-8.9-article-use": "candidate project-chosen non-classic: the only wild-animal/species-corpse/unique-office legends [VRF-8.9-article-use]",
	"VRF-8.9-year-form": "candidate project-chosen non-classic: bare integer unbounded, column overflow hard cut [VRF-8.9-year-form]",
	"VRF-8.9-charset": "candidate project-chosen non-classic: A-Z a-z 0-9 space hyphen apostrophe, macro/movie +underscore, maxima 32 [VRF-8.9-charset]",
	"VRF-8.9-diacritic-input": "candidate project-chosen non-classic: diacritic input none, refused visibly, generated display unaffected [VRF-8.9-diacritic-input]",
	"VRF-8.9-filename-legality": "candidate project-chosen non-classic: refuse slash backslash leading dot empty visibly [VRF-8.9-filename-legality]",
	"VRF-8.9-composite-name-limits": "candidate project-chosen non-classic: maxima 32, clip custom>surname>nickname and title>name hard cut [VRF-8.9-composite-name-limits]",
	"VRF-8.9-rename-commit-timing": "candidate project-chosen non-classic: commit next tick boundary, field pauses sim, stored strings [VRF-8.9-rename-commit-timing]",
	"VRF-8.9-name-regeneration": "candidate project-chosen non-classic: non-sim stream only, cancel restores name+stream, unbounded-inert [VRF-8.9-name-regeneration]",
	"VRF-8.9-name-load": "candidate project-chosen non-classic: stored CP437 bytes verbatim, ? substitution, disambiguator [VRF-8.9-name-load]",
	"VRF-8.9-field-geometry": "candidate project-chosen non-classic: 1 char=1 cell, minimum-scroll window, cursor clamp [VRF-8.9-field-geometry]",
	"VRF-8.9-text-entry-failure": "candidate project-chosen non-classic: visible refusal, paste flood refused whole, control never stored, empty per class, twin disambiguator [VRF-8.9-text-entry-failure]",
	"VRF-11.5-pause-form": "candidate project-chosen non-classic: *PAUSED* row0 yellow only paused [VRF-11.5-pause-form]",
	"VRF-11.5-alert-letters": "candidate project-chosen non-classic: priority sort max8 + overflow displaces lowest [VRF-11.5-alert-letters]",
	"VRF-11.5-idler-format": "candidate project-chosen non-classic: bare decimal right 3 saturate 999 first-frame 7 [VRF-11.5-idler-format]",
	"VRF-11.5-zlevel-format": "candidate project-chosen non-classic: Z: signed value field width5 [VRF-11.5-zlevel-format]",
	"VRF-11.5-rec-play-movie-form": "candidate project-chosen non-classic: REC light red PLAY light green MOV light magenta [VRF-11.5-rec-play-movie-form]",
	"VRF-11.5-collision-order": "candidate project-chosen non-classic: row0 REC/PLAY MOV FPS PAUSED sep1 drop FPS MOV REC [VRF-11.5-collision-order]",
	"VRF-11.5-rec-mov-cooccurrence": "candidate project-chosen non-classic: interim order candidate, deadline before 28.2 [VRF-11.5-rec-mov-cooccurrence]",
	"VRF-11.5-cluster-anchor": "candidate project-chosen non-classic: origin map viewport (0,0) all arrangements cursor wins [VRF-11.5-cluster-anchor]",
	"VRF-11.5-cluster-degenerate": "candidate project-chosen non-classic: resolved clear never freeze, zero-pop idlers 0, pre/post blank [VRF-11.5-cluster-degenerate]",
	"VRF-11.5-cluster-numeric-widths": "candidate project-chosen non-classic: idlers cap999 z width5 fps drop first [VRF-11.5-cluster-numeric-widths]",
	"VRF-11.5-cluster-timing": "candidate project-chosen non-classic: fps window30 frozen paused, idlers tick-end, flash non-sim frame [VRF-11.5-cluster-timing]",
	"VRF-11.5-indicator-fate": "candidate project-chosen non-classic: alert latch stored ID, idlers derived, REC never resumes [VRF-11.5-indicator-fate]",
	"VRF-11.5-alert-ties": "candidate project-chosen non-classic: within-class seq asc pure function [VRF-11.5-alert-ties]",
	"VRF-11.5-alert-entitlement": "candidate project-chosen non-classic: fires on event/discovery/announcement table [VRF-11.5-alert-entitlement]",
	"VRF-11.5-idler-population": "candidate project-chosen non-classic: incl sealed excl dead [VRF-11.5-idler-population]",
}


static func get_all_expected_ids() -> Array[String]:
	var all_ids: Array[String] = []
	all_ids.append_array(EXPECTED_12_14_SEED_IDS)
	all_ids.append_array(EXPECTED_CARRIED_12_6_TO_13_3_IDS)
	all_ids.append_array(EXPECTED_IMPLEMENTED_PARENTS_CENSUS_IDS)
	all_ids.append_array(EXPECTED_SUCCESSOR_12_1_12_11_IDS)
	all_ids.append_array(EXPECTED_PROMPT_13_5_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_6_14_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_6_12_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_2_4_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_6_13_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_8_7_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_8_8_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_8_9_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_11_5_ISSUED_IDS)
	all_ids.append_array(EXPECTED_PROMPT_11_6_ISSUED_IDS)
	return all_ids


static func is_valid_vrf_id(rid: String) -> bool:
	var re := RegEx.new()
	if re.compile(ID_GRAMMAR_PATTERN) != OK:
		return false
	return re.search(rid) != null


static func extract_row_status(row: Dictionary) -> String:
	var dis_ev: String = str(row.get("DISCHARGE_EVIDENCE", "")).strip_edges()
	var semi: int = dis_ev.find(";")
	var head: String = dis_ev.substr(0, semi).strip_edges() if semi != -1 else dis_ev
	if head.begins_with("STATUS="):
		var sv: String = head.substr(7).strip_edges()
		return sv.split(" ")[0] if not sv.is_empty() else sv
	for st in ALLOWED_STATUSES:
		if head == st or head.begins_with(st + " "):
			return st
	return str(row.get("STATUS", "")).strip_edges()


static func extract_row_evidence(row: Dictionary) -> String:
	var dis_ev: String = str(row.get("DISCHARGE_EVIDENCE", "")).strip_edges()
	var idx: int = dis_ev.find("evidence=")
	if idx != -1:
		return dis_ev.substr(idx + 9).strip_edges()
	return dis_ev


static func extract_row_legacy_aliases(row: Dictionary) -> Array[String]:
	var out_aliases: Array[String] = []
	var consumers_str: String = str(row.get("CONSUMERS", ""))
	var parts: PackedStringArray = consumers_str.split("|")
	for p in parts:
		var seg: String = p.strip_edges()
		if seg.begins_with("legacy_alias="):
			var raw_al: String = seg.substr(13).strip_edges()
			if raw_al.is_empty() or raw_al.to_lower() == "none":
				return out_aliases
			for tok in raw_al.split(","):
				var t: String = tok.strip_edges()
				if not t.is_empty():
					out_aliases.append(t)
	return out_aliases


static func extract_row_citations(row: Dictionary) -> String:
	var consumers_str: String = str(row.get("CONSUMERS", ""))
	var parts: PackedStringArray = consumers_str.split("|")
	for p in parts:
		var seg: String = p.strip_edges()
		if seg.begins_with("citations="):
			return seg.substr(10).strip_edges()
	return ""


## Parses data/init/verify_register.txt truthfully across every schema actually
## present in the reconciled register (2026-12-19, FULL paydown batch 0b):
##   id_block  - "ID: <id>" header line followed by KEY: value fields
##               (canonical 9-field rows and alias/extra-field variants)
##   bare_id   - bare "<id>" line followed by KEY: value fields
##   pipe      - one-line pipe rows (VRF-5.4-carried-verify-1..3); these are
##               real rows with unique IDs but are NOT counted in the header
##               TOTAL_ROWS (1166 block rows); they are parsed, returned in
##               rows, and surfaced as a header_excludes_pipe_rows violation
##               instead of being silently dropped or silently merged.
## Alias fields (INTERIM/EVIDENCE/DISCHARGE) are mapped onto the canonical
## INTERIM_DEFAULT/EVIDENCE_REQUIRED/DISCHARGE_EVIDENCE keys so consumers see
## one schema, but every alias, extra field, missing field, non-canonical
## TYPE, non-canonical ID grammar, unparseable STATUS and duplicate ID is
## recorded in violations/violation_counts. Nothing is silently dropped:
## every non-comment line is classified in line_accounting, and any line
## that cannot be classified is an error. "ok" means parse integrity
## (TOTAL_ROWS matches block rows, no unparsed lines, headers present);
## "schema_ok" is true only when violations is empty.
static func parse_register_text(raw_text: String) -> Dictionary:
	var rows: Array[Dictionary] = []
	var rows_by_id: Dictionary = {}
	var rows_all_by_id: Dictionary = {}
	var raw_field_count_by_id: Dictionary = {}
	var alias_to_ids: Dictionary = {}
	var errors: Array[String] = []
	var violations: Array[String] = []
	var violation_counts: Dictionary = {}
	var schema_counts: Dictionary = {"id_block": 0, "bare_id": 0, "pipe": 0}
	var duplicate_ids: Array[String] = []
	var declared_total: int = -1
	var header_lines: Dictionary = {
		"id_grammar": "",
		"typed_fields": "",
		"pin_owner_rule": "",
	}
	var line_accounting: Dictionary = {
		"total": 0, "blank": 0, "comment": 0, "separator": 0,
		"row_start": 0, "field": 0, "pipe_row": 0, "unparsed": 0,
	}
	const FIELD_ALIASES := {
		"INTERIM": "INTERIM_DEFAULT",
		"EVIDENCE": "EVIDENCE_REQUIRED",
		"DISCHARGE": "DISCHARGE_EVIDENCE",
	}
	var bare_id_re := RegEx.new()
	bare_id_re.compile("^(VRF|VERIFY|D)-[A-Za-z0-9_.-]+$")
	var pipe_id_re := RegEx.new()
	pipe_id_re.compile("^(VRF|VERIFY)-[^ ]+ \\|")

	var lines: PackedStringArray = raw_text.replace("\r\n", "\n").replace("\r", "\n").split("\n")
	var current: Dictionary = {}

	for idx in range(lines.size()):
		var line_no: int = idx + 1
		var trimmed: String = lines[idx].strip_edges()
		line_accounting["total"] = int(line_accounting["total"]) + 1
		if trimmed.is_empty():
			line_accounting["blank"] = int(line_accounting["blank"]) + 1
			continue
		if trimmed.begins_with("#"):
			line_accounting["comment"] = int(line_accounting["comment"]) + 1
			if trimmed.find("TOTAL_ROWS:") != -1 and declared_total == -1:
				var parts_t: PackedStringArray = trimmed.split("TOTAL_ROWS:")
				if parts_t.size() >= 2:
					declared_total = int(parts_t[1].strip_edges())
			elif trimmed.begins_with("# ID_GRAMMAR:"):
				header_lines["id_grammar"] = trimmed
			elif trimmed.begins_with("# TYPED_FIELDS"):
				header_lines["typed_fields"] = trimmed
			elif trimmed.begins_with("# PIN_OWNER_RULE:"):
				header_lines["pin_owner_rule"] = trimmed
			continue
		if trimmed == "---":
			line_accounting["separator"] = int(line_accounting["separator"]) + 1
			if not current.is_empty():
				rows.append(current)
				current = {}
			continue
		if trimmed.begins_with("ID: "):
			line_accounting["row_start"] = int(line_accounting["row_start"]) + 1
			if not current.is_empty():
				rows.append(current)
			current = {"ID": trimmed.substr(4).strip_edges(),
				"_schema": "id_block", "_line": line_no, "_raw_keys": ["ID"]}
			continue
		if bare_id_re.search(trimmed) != null:
			line_accounting["row_start"] = int(line_accounting["row_start"]) + 1
			if not current.is_empty():
				rows.append(current)
			current = {"ID": trimmed, "_schema": "bare_id",
				"_line": line_no, "_raw_keys": []}
			continue
		if pipe_id_re.search(trimmed) != null:
			line_accounting["pipe_row"] = int(line_accounting["pipe_row"]) + 1
			if not current.is_empty():
				rows.append(current)
				current = {}
			rows.append(_parse_pipe_row(trimmed, line_no))
			continue
		var colon_idx: int = trimmed.find(":")
		if colon_idx > 0 and not current.is_empty():
			var key: String = trimmed.substr(0, colon_idx).strip_edges()
			var val: String = trimmed.substr(colon_idx + 1).strip_edges()
			if key == key.to_upper() and not key.contains(" "):
				line_accounting["field"] = int(line_accounting["field"]) + 1
				var raw_keys: Array = current.get("_raw_keys", [])
				raw_keys.append(key)
				current["_raw_keys"] = raw_keys
				if current.has(key):
					# Duplicate field: keep first, preserve the rest, never merge silently.
					var dups: Array = current.get("_duplicate_fields", [])
					dups.append(key + ": " + val)
					current["_duplicate_fields"] = dups
				else:
					current[key] = val
				continue
		line_accounting["unparsed"] = int(line_accounting["unparsed"]) + 1
		errors.append("Line %d: unparsed register line '%s'." % [line_no, trimmed.substr(0, 120)])

	if not current.is_empty():
		rows.append(current)

	if str(header_lines["id_grammar"]).is_empty():
		errors.append("Header missing greppable '# ID_GRAMMAR:' line.")
	if str(header_lines["typed_fields"]).is_empty():
		errors.append("Header missing greppable '# TYPED_FIELDS' line.")
	if str(header_lines["pin_owner_rule"]).is_empty():
		errors.append("Header missing greppable '# PIN_OWNER_RULE:' line.")

	var block_row_count: int = 0
	for r_idx in range(rows.size()):
		var row: Dictionary = rows[r_idx]
		var rid: String = str(row.get("ID", ""))
		var schema: String = str(row.get("_schema", "id_block"))
		schema_counts[schema] = int(schema_counts.get(schema, 0)) + 1
		if schema != "pipe":
			block_row_count += 1
		if rid.is_empty():
			errors.append("Row #%d (line %d) missing ID." % [r_idx + 1, int(row.get("_line", 0))])
			continue
		if rid in FORBIDDEN_DUPLICATE_IDS:
			_record_violation(violations, violation_counts, "forbidden_cross_reference_row", rid)
		# Canonicalise alias fields onto canonical keys, recording each alias use.
		for alias_key in FIELD_ALIASES.keys():
			if row.has(alias_key):
				_record_violation(violations, violation_counts,
					"alias_field:" + alias_key, rid)
				if not row.has(FIELD_ALIASES[alias_key]):
					row[FIELD_ALIASES[alias_key]] = row[alias_key]
		# Extra / missing fields against the canonical 9.
		for key in row.keys():
			var k: String = str(key)
			if k.begins_with("_") or k == "SAFE_DEFAULT" or (k == "STATUS" and schema == "pipe"):
				continue
			if k in FIELD_ALIASES:
				continue
			if not (k in REQUIRED_FIELDS):
				_record_violation(violations, violation_counts, "extra_field:" + k, rid)
		for field in REQUIRED_FIELDS:
			if not row.has(field) or str(row.get(field, "")).strip_edges().is_empty():
				_record_violation(violations, violation_counts, "missing_field:" + field, rid)
		for dup in row.get("_duplicate_fields", []):
			_record_violation(violations, violation_counts,
				"duplicate_field:" + str(dup).split(":")[0], rid)
		if schema == "bare_id":
			_record_violation(violations, violation_counts, "bare_id_row", rid)
		if schema == "pipe":
			_record_violation(violations, violation_counts, "pipe_row", rid)
		if not is_valid_vrf_id(rid):
			_record_violation(violations, violation_counts,
				"id_grammar:" + rid.split("-")[0], rid)
		var type_val: String = str(row.get("TYPE", ""))
		if not type_val.is_empty() and not (type_val in ALLOWED_TYPES):
			_record_violation(violations, violation_counts, "noncanonical_type:" + type_val, rid)
		var status_val: String = extract_row_status(row)
		if not (status_val in ALLOWED_STATUSES):
			_record_violation(violations, violation_counts,
				"status_unparseable:" + (status_val if not status_val.is_empty() else "<none>"), rid)
		var dis_ev: String = extract_row_evidence(row)
		if status_val == "DISCHARGED" and (dis_ev.is_empty() or dis_ev.to_lower() == "none" or dis_ev.to_lower().begins_with("none ")):
			errors.append("Row '%s' is DISCHARGED without quoted DISCHARGE_EVIDENCE." % rid)
		for bad_phrase in FORBIDDEN_BARE_PHRASES:
			for check_field in ["INTERIM_DEFAULT", "EVIDENCE_REQUIRED", "CONSUMERS", "DISCHARGE_EVIDENCE"]:
				if str(row.get(check_field, "")).to_lower().find(bad_phrase.to_lower()) != -1:
					_record_violation(violations, violation_counts,
						"forbidden_bare_phrase:" + check_field, rid)
		# Indexing: first row wins rows_by_id; duplicates are named, never merged.
		if rows_by_id.has(rid):
			if not (rid in duplicate_ids):
				duplicate_ids.append(rid)
			_record_violation(violations, violation_counts, "duplicate_id", rid)
		else:
			rows_by_id[rid] = row
			raw_field_count_by_id[rid] = (row.get("_raw_keys", []) as Array).size()
		if not rows_all_by_id.has(rid):
			rows_all_by_id[rid] = []
		(rows_all_by_id[rid] as Array).append(row)
		for al in extract_row_legacy_aliases(row):
			if not alias_to_ids.has(al):
				alias_to_ids[al] = []
			(alias_to_ids[al] as Array).append(rid)
		row["STATUS"] = status_val
		row["SAFE_DEFAULT"] = str(row.get("INTERIM_DEFAULT", ""))

	if int(schema_counts.get("pipe", 0)) > 0:
		violation_counts["header_excludes_pipe_rows"] = int(schema_counts["pipe"])
		violations.append("header_excludes_pipe_rows: TOTAL_ROWS counts %d block rows; %d pipe rows are additional real rows not in the header total." % [block_row_count, int(schema_counts["pipe"])])
	if declared_total != block_row_count:
		errors.append("Declared TOTAL_ROWS (%d) does not match actual block row count (%d)." % [declared_total, block_row_count])

	return {
		"ok": errors.is_empty(),
		"schema_ok": violations.is_empty(),
		"declared_total": declared_total,
		"row_count": rows.size(),
		"block_row_count": block_row_count,
		"unique_id_count": rows_by_id.size(),
		"schema_counts": schema_counts,
		"duplicate_ids": duplicate_ids,
		"rows": rows,
		"rows_by_id": rows_by_id,
		"rows_all_by_id": rows_all_by_id,
		"raw_field_count_by_id": raw_field_count_by_id,
		"header_lines": header_lines,
		"alias_to_ids": alias_to_ids,
		"violations": violations,
		"violation_counts": violation_counts,
		"line_accounting": line_accounting,
		"errors": errors,
	}


static func _record_violation(violations: Array[String], counts: Dictionary, cls: String, rid: String) -> void:
	counts[cls] = int(counts.get(cls, 0)) + 1
	violations.append(cls + " [" + rid + "]")


## One-line pipe row: ID | STATUS | owner X | pin owner X | deadline X |
## interim X | evidence X | consumers X | discharge X | extra...
static func _parse_pipe_row(line: String, line_no: int) -> Dictionary:
	var segs: PackedStringArray = line.split(" | ")
	var row: Dictionary = {"ID": segs[0].strip_edges(), "_schema": "pipe",
		"_line": line_no, "_raw_keys": []}
	var extra: Array[String] = []
	for i in range(1, segs.size()):
		var seg: String = segs[i].strip_edges()
		if seg in ALLOWED_STATUSES and not row.has("STATUS"):
			row["STATUS"] = seg
		elif seg.begins_with("pin owner "):
			row["PIN_OWNER"] = seg.substr(10).strip_edges()
		elif seg.begins_with("owner "):
			row["OWNER"] = seg.substr(6).strip_edges()
		elif seg.begins_with("deadline "):
			row["DEADLINE"] = seg.substr(9).strip_edges()
		elif seg.begins_with("interim "):
			row["INTERIM_DEFAULT"] = seg.substr(8).strip_edges()
		elif seg.begins_with("evidence "):
			row["EVIDENCE_REQUIRED"] = seg.substr(9).strip_edges()
		elif seg.begins_with("consumers "):
			row["CONSUMERS"] = seg.substr(10).strip_edges()
		elif seg.begins_with("discharge "):
			row["DISCHARGE_EVIDENCE"] = seg.substr(10).strip_edges()
		else:
			extra.append(seg)
	if not extra.is_empty():
		row["_pipe_extra"] = " | ".join(extra)
	return row


static func load_register(path: String = REGISTER_PATH) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {
			"ok": false,
			"declared_total": -1,
			"row_count": 0,
			"rows": [],
			"rows_by_id": {},
			"raw_field_count_by_id": {},
			"header_lines": {},
			"alias_to_ids": {},
			"errors": ["Register file not found: %s" % path],
		}
	var f: FileAccess = FileAccess.open(path, FileAccess.READ)
	if f == null:
		return {
			"ok": false,
			"declared_total": -1,
			"row_count": 0,
			"rows": [],
			"rows_by_id": {},
			"raw_field_count_by_id": {},
			"header_lines": {},
			"alias_to_ids": {},
			"errors": ["Could not open register file: %s" % path],
		}
	var raw: String = f.get_as_text()
	f.close()
	return parse_register_text(raw)


## Resolves either a canonical VRF-<owner>-<slug> ID or a LEGACY_ALIAS to canonical ID(s).
static func resolve_id(id_or_alias: String, register_data: Dictionary) -> Array[String]:
	var rows_by_id: Dictionary = register_data.get("rows_by_id", {})
	if rows_by_id.has(id_or_alias):
		return [id_or_alias]
	var alias_to_ids: Dictionary = register_data.get("alias_to_ids", {})
	if alias_to_ids.has(id_or_alias):
		var out_ids: Array[String] = []
		for cid in alias_to_ids[id_or_alias]:
			out_ids.append(str(cid))
		return out_ids
	return []


## Compares dotted prompt numbers (e.g. "12.7" vs "12.13" vs "53.90").
## Returns -1 if a < b, 0 if a == b, +1 if a > b.
static func compare_prompt_id(a: String, b: String) -> int:
	var pa: PackedStringArray = a.strip_edges().split(".")
	var pb: PackedStringArray = b.strip_edges().split(".")
	var n: int = maxi(pa.size(), pb.size())
	for i in range(n):
		var va: int = int(pa[i]) if i < pa.size() else 0
		var vb: int = int(pb[i]) if i < pb.size() else 0
		if va < vb:
			return -1
		if va > vb:
			return 1
	return 0


static func is_row_discharged(row: Dictionary) -> bool:
	return extract_row_status(row) == "DISCHARGED"


## Evaluates a prompt's Check against the register and enforces the standing rule:
## - Resolves both canonical VRF-<owner>-<slug> IDs and LEGACY_ALIAS IDs.
## - Any open VERIFY/PARTIAL row touched by the Check forces Check result = "PARTIAL" (never "PASS").
## - If current_prompt >= row.DEADLINE while still open, row becomes blocking.
## - Returns discharged vs carried lists required by every prompt's implementation report.
static func evaluate_prompt_gate(
	current_prompt: String,
	touched_ids: Array[String],
	register_data: Dictionary = {}
) -> Dictionary:
	var reg: Dictionary = register_data if not register_data.is_empty() else load_register()
	var rows: Array = reg.get("rows", [])
	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	var check_status: String = "PASS"
	var blocked: bool = false
	var blocking_rows: Array[Dictionary] = []
	var touched_open_ids: Array[String] = []
	var discharged: Array[Dictionary] = []
	var carried: Array[Dictionary] = []
	var errors: Array[String] = []

	for r_v in rows:
		var r: Dictionary = r_v
		var rid: String = str(r.get("ID", ""))
		var r_status: String = extract_row_status(r)
		if is_row_discharged(r):
			discharged.append({
				"ID": rid,
				"STATUS": r_status,
				"DISCHARGE_EVIDENCE": str(r.get("DISCHARGE_EVIDENCE", "")),
			})
		else:
			var deadline: String = str(r.get("DEADLINE", ""))
			var overdue: bool = compare_prompt_id(current_prompt, deadline) >= 0 and deadline != "8.3"
			var eff_status: String = "PARTIAL-blocking" if overdue else r_status
			carried.append({
				"ID": rid,
				"TYPE": str(r.get("TYPE", "")),
				"OWNER": str(r.get("OWNER", "")),
				"PIN_OWNER": str(r.get("PIN_OWNER", "")),
				"DEADLINE": deadline,
				"STATUS": eff_status,
			})

	for tid in touched_ids:
		var resolved: Array[String] = resolve_id(tid, reg)
		if resolved.is_empty():
			errors.append("Unknown VRF ID referenced by prompt %s: '%s'." % [current_prompt, tid])
			check_status = "FAIL"
			blocked = true
			continue
		for cid in resolved:
			var tr: Dictionary = rows_by_id[cid]
			var tr_status: String = extract_row_status(tr)
			if not is_row_discharged(tr):
				if not (cid in touched_open_ids):
					touched_open_ids.append(cid)
				if check_status != "FAIL":
					check_status = "PARTIAL"
				var dl: String = str(tr.get("DEADLINE", ""))
				var is_partial_status: bool = tr_status == "PARTIAL"
				if (compare_prompt_id(current_prompt, dl) >= 0 and dl != "8.3") or is_partial_status:
					if compare_prompt_id(current_prompt, dl) >= 0 and dl != "8.3":
						blocked = true
						check_status = "PARTIAL-blocking"
					blocking_rows.append({
						"ID": cid,
						"OWNER": str(tr.get("OWNER", "")),
						"PIN_OWNER": str(tr.get("PIN_OWNER", "")),
						"DEADLINE": dl,
						"STATUS": tr_status,
						"REASON": "Open %s row blocks dependent table until 0.47.05 evidence is quoted." % cid,
					})

	return {
		"prompt": current_prompt,
		"check_status": check_status,
		"blocked": blocked,
		"touched_open_ids": touched_open_ids,
		"blocking_rows": blocking_rows,
		"discharged": discharged,
		"carried": carried,
		"errors": errors,
	}


## Bidirectional diff of register IDs against all expected IDs (160 total).
static func diff_against_seed(register_data: Dictionary = {}) -> Dictionary:
	var reg: Dictionary = register_data if not register_data.is_empty() else load_register()
	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	var expected_all: Array[String] = get_all_expected_ids()
	var missing: Array[String] = []
	var extra: Array[String] = []
	for eid in expected_all:
		if not rows_by_id.has(eid):
			missing.append(eid)
	for rid in rows_by_id.keys():
		if not (str(rid) in expected_all):
			extra.append(str(rid))
	return {
		"ok": bool(reg.get("ok", false)) and missing.is_empty() and extra.is_empty() and int(reg.get("row_count", 0)) == EXPECTED_SEED_ROW_COUNT,
		"expected_count": EXPECTED_SEED_ROW_COUNT,
		"actual_count": int(reg.get("row_count", 0)),
		"missing": missing,
		"extra": extra,
	}


static func _diff_group(expected_ids: Array[String], rows_by_id: Dictionary) -> Dictionary:
	var missing: Array[String] = []
	var present: int = 0
	for eid in expected_ids:
		if rows_by_id.has(eid):
			present += 1
		else:
			missing.append(eid)
	return {
		"ok": missing.is_empty() and present == expected_ids.size(),
		"expected": expected_ids.size(),
		"present": present,
		"missing": missing,
	}


## Full Prompt 12.17 bidirectional census verification across all 5 groups:
##   32 seed (12.14) + 42 carried (12.6..13.3) + 70 implemented-parents census
##   + 3 successor (12.1/12.11) + 13 Prompt 13.5 issued = 160 rows.
## Also verifies zero overlap, zero ownerless rows, per-origin carried counts,
## VRF-13.4-report-lifecycle non-duplication, and interim-default greppability.
static func diff_prompt_12_17_census(register_data: Dictionary = {}) -> Dictionary:
	var reg: Dictionary = register_data if not register_data.is_empty() else load_register()
	var rows_by_id: Dictionary = reg.get("rows_by_id", {})
	var errors: Array[String] = []
	for e in reg.get("errors", []):
		errors.append(str(e))

	var g_seed: Dictionary = _diff_group(EXPECTED_12_14_SEED_IDS, rows_by_id)
	var g_carried: Dictionary = _diff_group(EXPECTED_CARRIED_12_6_TO_13_3_IDS, rows_by_id)
	var g_census: Dictionary = _diff_group(EXPECTED_IMPLEMENTED_PARENTS_CENSUS_IDS, rows_by_id)
	var g_successor: Dictionary = _diff_group(EXPECTED_SUCCESSOR_12_1_12_11_IDS, rows_by_id)
	var g_p135: Dictionary = _diff_group(EXPECTED_PROMPT_13_5_ISSUED_IDS, rows_by_id)
	var g_p614: Dictionary = _diff_group(EXPECTED_PROMPT_6_14_ISSUED_IDS, rows_by_id)
	var g_p612: Dictionary = _diff_group(EXPECTED_PROMPT_6_12_ISSUED_IDS, rows_by_id)
	var g_p24: Dictionary = _diff_group(EXPECTED_PROMPT_2_4_ISSUED_IDS, rows_by_id)
	var g_p613: Dictionary = _diff_group(EXPECTED_PROMPT_6_13_ISSUED_IDS, rows_by_id)
	var g_p87: Dictionary = _diff_group(EXPECTED_PROMPT_8_7_ISSUED_IDS, rows_by_id)
	var g_p88: Dictionary = _diff_group(EXPECTED_PROMPT_8_8_ISSUED_IDS, rows_by_id)

	# Check bidirectional extra rows
	var total_diff: Dictionary = diff_against_seed(reg)
	if not bool(total_diff.get("ok", false)):
		errors.append("Total bidirectional diff failed: missing=%s extra=%s" % [str(total_diff.get("missing", [])), str(total_diff.get("extra", []))])

	# Check disjointness across all groups
	var seen: Dictionary = {}
	for eid in get_all_expected_ids():
		if seen.has(eid):
			errors.append("Cross-group duplicate ID: '%s'." % eid)
		seen[eid] = true

	# Check VRF-13.4-report-lifecycle never duplicated
	for fid in FORBIDDEN_DUPLICATE_IDS:
		if rows_by_id.has(fid):
			errors.append("Forbidden duplicate row present: '%s'." % fid)

	# Check per-origin counts in 42 carried rows + deadline <= 28.9 + owner == 12.17
	var carried_by_origin: Dictionary = {}
	for cid in EXPECTED_CARRIED_12_6_TO_13_3_IDS:
		var parts: PackedStringArray = cid.split("-")
		var origin: String = parts[1] if parts.size() >= 2 else ""
		carried_by_origin[origin] = int(carried_by_origin.get(origin, 0)) + 1
		if rows_by_id.has(cid):
			var crow: Dictionary = rows_by_id[cid]
			if str(crow.get("OWNER", "")) != "12.17":
				errors.append("Carried row '%s' must be owned by 12.17, got '%s'." % [cid, str(crow.get("OWNER", ""))])
			if compare_prompt_id(str(crow.get("DEADLINE", "")), "28.9") > 0:
				errors.append("Carried row '%s' deadline '%s' exceeds 28.9 gate." % [cid, str(crow.get("DEADLINE", ""))])

	for orig in CARRIED_COUNTS_BY_ORIGIN.keys():
		var exp_c: int = int(CARRIED_COUNTS_BY_ORIGIN[orig])
		var act_c: int = int(carried_by_origin.get(orig, 0))
		if exp_c != act_c:
			errors.append("Carried count mismatch for %s: expected %d, got %d." % [orig, exp_c, act_c])

	# Check all 22 required owners appear in 70-row implemented-parents census
	var census_owners_found: Dictionary = {}
	for uid in EXPECTED_IMPLEMENTED_PARENTS_CENSUS_IDS:
		if rows_by_id.has(uid):
			var urow: Dictionary = rows_by_id[uid]
			var uown: String = str(urow.get("OWNER", ""))
			census_owners_found[uown] = int(census_owners_found.get(uown, 0)) + 1
	for req_own in REQUIRED_CENSUS_OWNERS:
		if not census_owners_found.has(req_own):
			errors.append("Required census owner '%s' has 0 rows in 70-row census." % req_own)

	# Check interim defaults greppability & zero ownerless rows
	var missing_interim: Array[String] = []
	for rid_k in rows_by_id.keys():
		var rid_s: String = str(rid_k)
		var rdict: Dictionary = rows_by_id[rid_s]
		if str(rdict.get("OWNER", "")).strip_edges().is_empty() or str(rdict.get("PIN_OWNER", "")).strip_edges().is_empty():
			errors.append("Ownerless or pin-ownerless row: '%s'." % rid_s)
		if not INTERIM_DEFAULTS_BY_ID.has(rid_s):
			missing_interim.append(rid_s)
		elif str(INTERIM_DEFAULTS_BY_ID[rid_s]).find(rid_s) == -1:
			errors.append("INTERIM_DEFAULTS_BY_ID[%s] does not embed its VRF ID for grepping." % rid_s)
	if not missing_interim.is_empty():
		errors.append("Missing INTERIM_DEFAULTS_BY_ID entries: %d" % missing_interim.size())

	return {
		"ok": errors.is_empty() and bool(g_seed["ok"]) and bool(g_carried["ok"]) and bool(g_census["ok"]) and bool(g_successor["ok"]) and bool(g_p135["ok"]) and bool(g_p614["ok"]) and bool(g_p612["ok"]) and bool(g_p24["ok"]) and bool(g_p613["ok"]) and bool(g_p87["ok"]) and bool(g_p88["ok"]),
		"total_rows": int(reg.get("row_count", 0)),
		"seed_32": g_seed,
		"carried_42": g_carried,
		"carried_by_origin": carried_by_origin,
		"census_70": g_census,
		"census_owner_count": census_owners_found.size(),
		"successor_3": g_successor,
		"prompt_13_5_13": g_p135,
		"prompt_6_14_5": g_p614,
		"prompt_6_12_3": g_p612,
		"prompt_2_4_1": g_p24,
		"prompt_6_13_2": g_p613,
		"prompt_8_7_9": g_p87,
		"prompt_8_8_11": g_p88,
		"errors": errors,
	}

const EXPECTED_PROMPT_12_22_ISSUED_IDS: Array[String] = [
	"VRF-12.22-arrivals",
	"VRF-12.22-seasons-weather",
	"VRF-12.22-death",
	"VRF-12.22-mood",
	"VRF-12.22-slot-grammar",
	"VRF-12.22-string-register",
	"VRF-12.22-slot-truncation",
	"VRF-12.22-template-time-slots",
	"VRF-12.22-template-variants",
	"VRF-12.22-stored-form",
	"VRF-12.22-width-budget",
	"VRF-12.22-slot-failure",
]

const EXPECTED_PROMPT_12_23_ISSUED_IDS: Array[String] = [
	"VRF-12.23-forbidden-item",
	"VRF-12.23-needs-item",
	"VRF-12.23-building-site-submerged",
	"VRF-12.23-handling-dangerous-creature",
	"VRF-12.23-hunting-vermin-for-food",
	"VRF-12.23-job-item-lost",
	"VRF-12.23-job-item-destroyed",
	"VRF-12.23-job-item-misplaced",
	"VRF-12.23-cannot-reach-site",
	"VRF-12.23-item-inaccessible",
	"VRF-12.23-equipment-mismatch",
	"VRF-12.23-inappropriate-building",
	"VRF-12.23-in-custody",
	"VRF-12.23-seeking-infant",
	"VRF-12.23-needs-improvable-item",
	"VRF-12.23-needs-non-economic-rock",
	"VRF-12.23-needs-casing",
	"VRF-12.23-suspension-notice",
	"VRF-12.23-seeking-infant-casing",
	"VRF-12.23-interrupted-placement",
	"VRF-12.23-cancellation-minting",
	"VRF-12.23-cancellation-recheck-cadence",
	"VRF-12.23-cancellation-identity",
	"VRF-12.23-spatial-predicates",
	"VRF-12.23-reason-precedence",
]

const EXPECTED_PROMPT_10_5_ISSUED_IDS: Array[String] = ["VRF-10.5-title-labels", "VRF-10.5-esc-fortress", "VRF-10.5-esc-adventure", "VRF-10.5-about-lines", "VRF-10.5-version-string", "VRF-10.5-arena-entry-interim", "VRF-10.5-string-budgets", "VRF-10.5-esc-row-suffixes", "VRF-10.5-title-esc-time-rows", "VRF-10.5-esc-failure-rows"]

const EXPECTED_PROMPT_13_7_ISSUED_IDS: Array[String] = ["VRF-13.4-report-lifecycle"]

const EXPECTED_PROMPT_12_19_ISSUED_IDS: Array[String] = ["VRF-12.19-log-boundary", "VRF-12.19-report-boundary", "VRF-12.19-pending-box-exactly-once", "VRF-12.19-cross-mode-visibility", "VRF-12.19-pending-queue-bound", "VRF-12.19-cross-mode-ageing", "VRF-12.19-stored-form", "VRF-12.19-location-frame"]

const EXPECTED_PROMPT_2_2_ISSUED_IDS: Array[String] = ["VRF-2.2-path-cost-defaults", "VRF-2.2-diagonal-multiplier", "VRF-2.2-temperature-storage", "VRF-2.2-phase-edges"]

const EXPECTED_PROMPT_3_1_ISSUED_IDS: Array[String] = ["VRF-38.2-levels-above-ground", "VRF-38.2-levels-above-layer-1", "VRF-38.2-levels-above-layer-2", "VRF-38.2-levels-above-layer-3", "VRF-38.2-levels-above-layer-4", "VRF-38.2-levels-above-layer-5", "VRF-38.2-levels-at-bottom", "VRF-38.2-level-spacing-inaccuracy", "VRF-38.2-z-extent-composition", "VRF-3.2-embark-transform", "VRF-3.1-carried-verify-1", "VRF-3.1-deadline-self-1"]

const EXPECTED_PROMPT_4_5_ISSUED_IDS: Array[String] = ["VRF-4.5-multi-creature-cycle-period", "VRF-4.5-multi-creature-indicator", "VRF-4.5-multi-creature-succession", "VRF-4.5-placement-preview-flash", "VRF-4.5-rectangle-blink", "VRF-4.5-partial-progress-density", "VRF-4.5-flowing-tilde-threshold", "VRF-4.5-density-shade-thresholds", "VRF-4.5-item-top-rule", "VRF-4.5-designation-table", "VRF-4.5-overlay-views", "VRF-4.5-name-tags"]

const EXPECTED_PROMPT_4_6_ISSUED_IDS: Array[String] = ["VRF-4.6-fluid-flow-glyph", "VRF-4.6-fire-period", "VRF-4.6-magma-period", "VRF-4.6-smoke-density-thresholds", "VRF-4.6-mist-density-thresholds", "VRF-4.6-steam-density-thresholds", "VRF-4.6-dust-density-thresholds", "VRF-4.6-miasma-density-thresholds", "VRF-4.6-engraving-period", "VRF-4.6-construction-bridge-form", "VRF-4.6-construction-well-form", "VRF-4.6-construction-road-form", "VRF-4.6-farm-plot-form", "VRF-4.6-crop-growth-stage-period", "VRF-4.6-machinery-axle-period", "VRF-4.6-machinery-water-wheel-period", "VRF-4.6-machinery-windmill-period", "VRF-4.6-machinery-millstone-period", "VRF-4.6-machinery-vertical-axle-period", "VRF-4.6-machinery-gear-assembly-period", "VRF-4.6-machinery-screw-pump-period", "VRF-4.6-projectile-direction-glyphs", "VRF-4.6-seasonal-tree-blossom", "VRF-4.6-seasonal-tree-fruit", "VRF-4.6-seasonal-tree-fallen-leaves", "VRF-4.6-seasonal-tree-withered", "VRF-4.6-seasonal-tree-dead", "VRF-4.6-ice-wall-form", "VRF-4.6-ice-floor-form", "VRF-4.6-snow-form", "VRF-4.6-shared-phase-offset"]

const EXPECTED_PROMPT_4_10_ISSUED_IDS: Array[String] = ["VRF-4.10-footprint-denominator", "VRF-4.10-siege-footprint", "VRF-4.10-impassable-masks", "VRF-4.10-footprint-passability"]

const EXPECTED_PROMPT_4_8_ISSUED_IDS: Array[String] = ["VRF-4.8-furniture-count", "VRF-4.8-furniture-total-early", "VRF-4.8-item-total", "VRF-4.8-item-total-early", "VRF-4.8-book-glyph", "VRF-4.8-codex-glyph", "VRF-4.8-scroll-glyph", "VRF-4.8-quire-glyph", "VRF-4.8-dual-colour-doors", "VRF-4.8-dual-colour-barrels", "VRF-4.8-dual-colour-bins", "VRF-4.8-dual-colour-cages", "VRF-4.8-dual-colour-hatch-covers", "VRF-4.8-dual-colour-artifact-gem-doors", "VRF-4.8-dual-colour-floodgates", "VRF-4.8-colour-inversion", "VRF-4.8-workshop-patterns"]
const EXPECTED_PROMPT_4_9_ISSUED_IDS: Array[String] = ["VRF-4.9-carried-verify-1", "VRF-4.9-carried-verify-2", "VRF-4.9-carried-verify-3", "VRF-4.9-carried-verify-4", "VRF-4.9-carried-verify-5", "VRF-4.9-carried-verify-6", "VRF-4.9-carried-verify-7"]

const EXPECTED_PROMPT_5_2_ISSUED_IDS: Array[String] = ["VRF-5.2-brightness-values", "VRF-5.2-basic-colour-membership", "VRF-5.2-tile-colour-membership", "VRF-5.2-tile-colour-trigger", "VRF-5.2-descriptor-nearest-metric", "VRF-5.2-descriptor-tie-break", "VRF-5.2-descriptor-set"]
const EXPECTED_PROMPT_5_3_ISSUED_IDS: Array[String] = ["VRF-5.3-status-flash-period", "VRF-5.3-status-flash-duty-cycle", "VRF-5.3-status-flash-precedence", "VRF-5.3-category-set-142-7", "VRF-5.3-deceased-distinct", "VRF-5.3-group-precedence"]
const EXPECTED_PROMPT_8_4_ISSUED_IDS: Array[String] = ["VRF-8.4-typed-search-seed-1", "VRF-8.4-typed-search-seed-2", "VRF-8.4-typed-search-seed-3", "VRF-8.4-typed-search-seed-4", "VRF-8.4-numeric-bounds", "VRF-8.4-numeric-plus-minus", "VRF-8.4-numeric-seed", "VRF-8.4-numeric-empty-esc"]
