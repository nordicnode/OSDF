extends RefCounted
## Discharge batch 19: R12 pinned corrections (2026-12-20 research).
## PARTIAL: flip/heist/interrogation probabilities, companion limit
## formula, specify-image key path, drowning timer, walk 9 vs 10 ticks,
## werebeast start/end tick UNKNOWN/NARROWED, never invented.
# Villain intrigue: fort scope is artifact heists only in 0.47.05.
static func fort_villain_scope() -> String: return "artifact_heists_only"
static func fort_plot_allowed(kind: String) -> bool:
	return kind.to_lower() in ["artifact_heist", "heist"]
static func adventurer_can_be_villain() -> bool: return false # deferred 0.47.01
const INTRIGUE_PLOT_TYPES := 16
const AGREEMENT_SUBJECTS_SHIPPED := 16 # master 18-value set UNKNOWN for 0.47.05
const CORRUPTION_TECHNIQUES := 7 # plus immortality offers
static func blackmail_basis() -> String: return "embezzlement"
static func heist_planning_ticks_approx() -> int: return 403200 # ~1 year, only timing pinned
static func flip_probability_known() -> bool: return false
const CRIME_WITNESS_TOKENS := 4 # BOX+pause, sheriff-gated reports
static func justice_keys() -> String: return "z-status justice tab: i interrogate, c counterintelligence"
static func v50_j_menu() -> bool: return false
const NECROMANCER_ALLOW_TOGGLES := 5 # all shipped 1
static func ghost_lieutenants_known() -> bool: return false
# Adventure dialogue/quests: no quest board, commander agreements only.
static func quest_board_exists() -> bool: return false
static func adventure_agreement_allowed(kind: String) -> bool:
	return kind.to_lower() in ["kill_bandit", "kill_beast", "kill_night_creature", "trouble_faction", "reunite", "rescue"]
const AGREEMENTS_AT_ONCE := 1 # unchosen, uncancellable, report-back closes
static func conversation_esc_ends() -> bool: return false # goodbye ends
const CONVERSATION_SUBKEYS := {"1": "persuade", "2": "intimidate"}
static func rumours_false() -> bool: return false # true events; identity attribution sole falsehood
const ARTIFACT_KNOWLEDGE_LEVELS := 6
const COMPANION_JOIN_VARIANTS := 3
const COMPANION_LIMIT_START := 2
const COMPANION_LIMIT_MAX_REPORTED := 19
static func companion_limit_formula_known() -> bool: return false # reputation+Social Awareness
const REPUTATION_SORTS := 32
static func reputation_band(v: int) -> String:
	if v >= 100: return "100+"
	if v >= 75: return "75-99"
	if v >= 50: return "50-74"
	if v >= 25: return "25-49"
	return "1-24"
static func destinies_exist() -> bool: return false # v50 trap
# Art/language/names: shipped censuses.
const LANGUAGE_WORDS := 2196
const LANGUAGE_NOUN := 1738
const LANGUAGE_ADJ := 849
const LANGUAGE_VERB := 698
const LANGUAGE_PREFIX := 16
const TRANSLATIONS := 4 # no kobold file
const SYMBOL_SETS := 83
const SYMBOL_MEMBERSHIPS := 3195
const DESCRIPTOR_SHAPES := 43
const DESCRIPTOR_COLOURS := 115
const DWARF_FIRST_NAME_POOL := 165
static func engraving_eligible(smoothed: bool, natural: bool, soil: bool, constructed: bool) -> bool:
	return smoothed and natural and not soil and not constructed
static func quality_multiplier(q: int) -> int:
	return [1, 2, 3, 4, 5, 12][clampi(q, 0, 5)]
const ARTIFACT_MULTIPLIER := 120
static func engraving_value(material_value: int, quality: int) -> int:
	return 10 * material_value * quality_multiplier(quality)
static func base_quality_depicts_history() -> bool: return false # well-crafted+ usually historical
static func specify_image_key_path_known() -> bool: return false # classic feature, keys UNKNOWN
const STATUE_BASE_VALUE := 25
static func statue_bare_shape() -> bool: return false
# Movement modes: gait sets, no single SPEED stat.
static func single_speed_stat() -> bool: return false
const DWARF_GAIT_WALK := [900, 711, 521, 293, 1900, 2900]
const DWARF_GAIT_CLIMB_SWIM := [5951, 5419, 4898, 1463, 6944, 8233]
const DWARF_GAIT_CRAWL := [2990, 2257, 1525, 731, 4300, 6100]
static func walk_ticks_per_tile_known() -> bool: return false # 9.00 gait vs init 10, staged
static func citizen_path_climbs_between_jobs() -> bool: return false
static func climbable(surface: String) -> bool:
	match surface.to_lower():
		"smoothed_natural_stone", "floor_overhang": return false
		"smoothed_pillar", "tree", "rough_stone", "block_wall": return true
		_: return false
static func climber_xp(source: String) -> int:
	match source.to_lower():
		"block_wall", "falling_grab_easy": return 5
		"falling_grab_block": return 10
		_: return 0 # tree/rough-wall grants none
static func swim_band(depth: int) -> String:
	if depth <= 0: return "dry"
	if depth <= 3: return "wade"
	if depth <= 6: return "train_and_refuse"
	return "drowns_non_swimmer"
static func drowning_timer_known() -> bool: return false # 10x source conflict, v50 trap
const JUMP_SQUARES_AT_WALK := 2
const INVADER_JUMP_TILES := 1
const UNDEAD_JUMP_TILES := 2
static func jump_skill_exists() -> bool: return false
static func fall_ticks_per_z_fixed() -> bool: return false # accelerating parabolic, not 6/z
static func tame_fliers_fly() -> bool: return false # bug 4776, replicate
# Time/calendar/moon.
const MONTHS_PER_YEAR := 12
const DAYS_PER_MONTH := 28
const DAYS_PER_YEAR := 336
const FORT_TICK_SECONDS := 72
const FORT_TICKS_PER_DAY := 1200
const FORT_TICKS_PER_YEAR := 403200
const ADVENTURE_TICKS_PER_DAY := 172800 # 0.5s tick, ratio 144x not 72x
const ADVENTURE_RATIO := 144
const FPS_CAP := 100
const GRAPHICAL_CAP := 50
static func fortress_has_night() -> bool: return false # desynchronised sleep clocks
const DROWSINESS_DECISION := 54000
const SLEEP_TICKS_APPROX := 2800
const PREGNANCY_TICKS_PLAYER := 300000
const PREGNANCY_TICKS_OTHER := 200000
const FULL_MOONS_PER_YEAR := 13
# [month_idx, day] fixed every year; 10 Sandstone not older 11.
const FULL_MOON_DATES := [[0,25],[1,23],[2,21],[3,19],[4,17],[5,15],[6,13],[7,10],[8,8],[9,6],[10,4],[11,2],[11,28]]
static func is_full_moon(month_idx: int, day: int) -> bool:
	for d in FULL_MOON_DATES:
		if int(d[0]) == month_idx and int(d[1]) == day: return true
	return false
const MOON_SEGMENTS := 28
static func werebeast_start_tick_known() -> bool: return false
static func hud_almanac_exists() -> bool: return false # v50 trap
