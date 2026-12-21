extends RefCounted
## Discharge batch 27: R20 pinned corrections (Prompts 385-452).
## PARTIAL: 203 PINNED / 146 NARROWED / 26 UNKNOWN. Elven quota-diplomat
## conflict, Age of Heroes threshold, raid detection/cooldown, agreement
## price table, companion-cap formula, wrestling probabilities UNKNOWN.
# Caravans/trade/diplomacy.
const CARAVAN_SEASON := {"forest": "spring", "plains": "summer", "mountain": "autumn"} # no winter trade
const CONTACT_TRIGGERS := {"forest": [1, 1, 1], "plains": [0, 0, 1], "mountain": [0, 0, 0]} # pop/prod/trade; human pop/prod struck
const TRIGGER_POP := [20, 50, 80, 110, 140]
const TRIGGER_CREATED := [5000, 25000, 100000, 200000, 300000]
const TRIGGER_EXPORTED := [500, 2500, 10000, 20000, 30000]
static func human_contact(exported_wealth: int) -> bool: return exported_wealth >= 500 # trade lvl1 only, NARROWED inference
static func elf_bodyguards() -> bool: return false # FOREST neither token; unguarded pinned
const WILL_ACCEPT_TRIBUTE := ["mountain", "plains"] # depot offerings, not mission tribute
const MERCHANT_NOBILITY := ["plains"]
const TREE_CAP_DIPLOMACY := ["forest"]
const PLAINS_POSITION_COUNT := 0 # zero [POSITION]; no guild rep/diplomat/treasurer raw
static func human_agreement_pre_baron() -> bool: return false # vanilla; DFHack fix adds it
static func elven_quota_diplomat_known() -> bool: return false # CONFLICT f.52, staged scene required
const DEPOT := {"size": 5, "materials": 3, "edge_distance": 10, "build_bind": "bD", "access_bind": "D"}
const WAGON := {"tile": "W", "colour": [6, 0, 0], "size": 12000, "trade_capacity": 15000}
const PACK_CAPACITY := {"horse": 2000, "mule": 2000, "donkey": 1500, "water_buffalo": 1500, "reindeer": 1500, "yak": 1500, "llama": 1500}
static func wagons_visit(has_baron_or_higher: bool) -> bool: return has_baron_or_higher # pack-only before; v50 caps unproven
static func depot_hauls_adult(has_hauling_labour: bool) -> bool: return true # all adults regardless; child/noble/military open
const CARAVAN_STAY_TICKS := [30000, 40000] # not fixed 28 days
const TRADE_XP_TOTAL := 50
const TRADE_XP_SKILLS := ["comedian", "judge_of_intent", "negotiator", "persuader"] # seven-skill v50 struck
static func arrival_pauses(token: String) -> bool: return token in ["CARAVAN_ARRIVAL", "DIPLOMAT_ARRIVAL", "LIAISON_ARRIVAL", "TRADE_DIPLOMAT_ARRIVAL"]
static func merchant_state_pauses() -> bool: return false # unloading/need-depot/leaving/embarked no pause
static func agreement_price_table_known() -> bool: return false # v50 research demoted VERIFY
# Missions/intrigue/moods/artifacts.
const MISSION_DETAIL_KEYS := {"free_captives": "f", "release_others": "o", "take_artifacts": "A", "take_items": "i", "take_livestock": "l", "raid": "r", "pillage": "g", "raze": "x", "tribute_one_time": "t", "tribute_ongoing": "T", "conquer": "q", "demand_surrender": "Q"}
static func fort_villain_plot(plot: String) -> bool: return plot == "artifact_heist" # rest worldgen/off-site
static func raid_detection_known() -> bool: return false
static func raid_cooldown_known() -> bool: return false # ~1 season anecdote only
static func mood_announcement_pauses(token: String) -> bool: return token in ["STRANGE_MOOD", "MOOD_BUILDING_CLAIMED", "ARTIFACT_BEGUN", "MADE_ARTIFACT", "NAMED_ARTIFACT"]
static func masterpiece_announcement_pauses() -> bool: return false
const MOODABLE_SKILLS := ["miner", "carpenter", "engraver", "mason", "tanner", "weaver", "clothier", "weaponsmith", "armorsmith", "metalsmith", "gemcutter", "gemsetter", "woodcrafter", "stonecrafter", "metalcrafter", "glassmaker", "leatherworker", "bonecarver", "bowyer", "mechanic"] # 20, no stonecutter
const MOOD_MIN_ELIGIBLE := 20
static func mood_eligible_creature(has_strange_moods_token: bool) -> bool: return has_strange_moods_token # dwarves only shipped
const QUALITY_VALUE := [1, 2, 3, 4, 5, 12] # classic; v50 fractional struck
const ARTIFACT_VALUE := 120 # not v50 20
const QUALITY_SHARPNESS := [50, 60, 70, 80, 90, 100]
const QUALITY_HIT_DEFLECT := [1.0, 1.2, 1.4, 1.6, 1.8, 2.0]
const ARTIFACT_HIT_DEFLECT := 3.0
static func artifact_tradable() -> bool: return true # DF2014; pre-0.44 cannot-trade stale
const ARTIFACT_LIST_KEY := "L" # not v50 O
static func engraving_floor_value(origin: String, material_value: int, quality: int) -> int:
	var origin_mult: int = {"rough": 1, "smooth": 4, "constructed": 7}.get(origin, 1)
	return origin_mult * material_value + 10 * material_value * QUALITY_VALUE[clampi(quality, 0, 5)]
static func engraving_wall_bonus_directional() -> bool: return true # engraver-standing room only
# Writing/secrets/curses/generated.
const KNOWLEDGE_BRANCHES := 9
static func breakthrough_chance_percent(cycles: int) -> int: # Bay 12 algorithm exact
	if cycles <= 50: return 0
	return mini(100, (cycles - 50) * 2) # roll 0-50 vs cycles-50; 51->2%, 100->100%
static func discovery_dice(credit: int, difficulty: int) -> int:
	var divisor: int = [2500, 5000, 10000, 20000][clampi(difficulty, 1, 4) - 1]
	return mini(10, credit / divisor) # any die 50 discovers
const TOPIC_SWITCH_PERCENT := 2
const FORCED_SWITCH_CREDIT := 100000
const SCHOLAR_TYPES := {"dwarf": 9, "elf": 4} # human randomised values/jobs
static func practical_labour_branch() -> bool: return false
const WORLDGEN_COUNTS := {"secret": [52, 28, 22, 20], "vampire": [26, 14, 11, 10], "werebeast": [26, 14, 11, 10], "bogeyman": [26, 14, 11, 10], "nightmare": [26, 14, 11, 10], "night_troll": [26, 14, 11, 10], "demon": [52, 28, 22, 20], "titan": [33, 9, 3, 1], "regional": [52, 28, 22, 20], "disturbance": [52, 28, 22, 20], "evil_cloud": [26, 14, 11, 10], "evil_rain": [26, 14, 11, 10]} # large/medium/small/pocket types
const RAISE_RANGE := 10 # prose 15 struck; constancy VERIFY
const DIVINE_METAL := {"value": 300, "density": 1000, "molar_mass": 20000, "specific_heat": 7500, "yield": 1000000, "fracture": 2000000, "max_edge": 12000} # thousands table 1000x trap
static func divine_below_adamantine() -> bool: return true
const VAULT_ANGELS := {"assistants": 50, "soldiers": 25, "archangel": 1}
static func archangel_retains_wounds() -> bool: return true
const DICE_FACES := {4: [2, 1, 1, 0, 0], 6: [4, 1, 1, 0, 0], 8: [4, 2, 2, 0, 0], 12: [4, 3, 3, 1, 1], 20: [6, 5, 5, 2, 2]} # cosmetic/minor+/minor-/medium+/medium-
static func fortress_dice_divine() -> bool: return false # inert trade goods; adventure only
static func major_blessing_exists() -> bool: return false
static func curse_removal_exists() -> bool: return false
static func peaceful_visitor_raises_corpses() -> bool: return false # 0.47.05 fix
# Legends/adventure start.
const LEGENDS_CATEGORIES := ["historical_figures", "sites", "regions", "civilizations_and_other_entities", "structures", "historical_map_ages"]
static func legends_artifacts_tab() -> bool: return false # v50 trap
static func legends_codices_tab() -> bool: return false # v50 trap
const LEGENDS_BINDS := {"export_map": "p", "export_xml": "x", "detailed_map": "d", "toggle_civ_site": "c", "string_filter": "f"}
static func age_of_heroes_threshold_known() -> bool: return false # >3 vs >0 CONFLICT
static func reveal_all_hides_some() -> bool: return true
const ADVENTURE_BUDGETS := {"peasant": [15, 35, 55], "hero": [35, 95, 255], "demigod": [105, 161, 1255]} # attr/skill/equipment
static func party_multi_civ() -> bool: return true
static func party_cap_known() -> bool: return false
const WAIT_INSTANTS := {"wait": 10, "short_wait": 1}
static func bogeymen_universal_night() -> bool: return false # two evil-region kinds 0.47
static func wrestling_probabilities_known() -> bool: return false
# Adventure/arena/raws/performance.
const COMPANION_CAP_POINT := 19 # avg Social Awareness max fame; formula UNKNOWN
static func companion_cap_formula_known() -> bool: return false
static func outsider_can_claim_site() -> bool: return false
const BARTER_KEYS := {"view": "v", "currency_1": "a", "currency_2": "o", "trade": "t", "show": "s"}
static func steal_bind_exists() -> bool: return false # no A_STEAL
static func adventure_site_founding() -> bool: return true # functional 0.47.05; v50 removal trap
const SITE_BUILD_HOURS := 1
static func site_retire_ready(named: bool, main_hall: bool, claimed: bool) -> bool: return named and main_hall and claimed
const ARENA := {"width": 144, "levels": 9, "z_min": -4, "z_max": 4, "sides": 99, "layouts": 1} # v50 choice/9999 struck
const ARENA_CONFLICT_STATES := ["No Quarter", "Lethal", "Non-lethal", "Brawl", "Training", "Horseplay", "Encounter"]
const RAW_OBJECT_FILES := 78
static func v50_mod_layout() -> bool: return false # no data/vanilla/mods SELECT-CUT
const FPS_CAP := 100
const G_FPS_CAP := 50
static func fps_cap_uncapped(cap: int) -> bool: return cap == 0
static func v50_perf_percentages_are_classic() -> bool: return false
