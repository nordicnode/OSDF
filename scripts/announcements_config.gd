class_name AnnouncementsConfig
extends RefCounted

## Classic Dwarf Fortress 0.47.05 data/init/announcements.txt routing configuration loader.
## Sole owner of announcements.txt parsing and routing options.
##
## Supported routing options (exact set; short and long forms accepted identically):
##   BOX   / DO_MEGA                        -> centred framed modal (pauses play; More/Okay)
##   P     / PAUSE                          -> pause the simulation
##   R     / RECENTER                       -> recenter camera on event location (if location exists)
##   A_D   / A_DISPLAY                      -> display in Adventure mode
##   D_D   / D_DISPLAY                      -> display in Fortress mode
##   UCR   / UNIT_COMBAT_REPORT             -> create combat/hunting/sparring report if none active & append
##   UCR_A / UNIT_COMBAT_REPORT_ALL_ACTIVE  -> append ONLY to already active reports (never creates one)
##   ALERT                                  -> light ALERT routing indicator on main view
##   NONE                                   -> suppress all routing options for this label
##
## Colour is NOT parsed from announcements.txt; each label's colour is fixed in CP437.ANNOUNCEMENT_TYPES.
## Classic defaults ship strictly as data in data/init/announcements.txt, never hardcoded in the engine.
## Malformed lines, unknown labels, and unknown options are written to the error log with file and line;
## affected labels fall back to SAFE_FALLBACK_RULE so the game starts cleanly without crashing.
## There is NO in-game announcement settings screen and NO prefs folder split.

const DEFAULT_ANNOUNCEMENTS_TXT_PATH := "res://data/init/announcements.txt"
const ERROR_LOG_PATH := "user://errorlog.txt"

## Single-owner announcements.txt option list (Prompt 12.11 Requirement 3).
## Exact 8 option groups; no colour token, no settings screen, no prefs/ split.
## Edit data/init/announcements.txt as text and restart to apply changes.
## Prompts 12.1, 12.2, 12.3, 12.6, and 12.10 cite this table without additions, omissions, or renamed tokens.
const OPTION_GROUPS_TABLE: Array[Dictionary] = [
	{
		"index": 1,
		"group": "D_D",
		"tokens": ["D_D", "D_DISPLAY"],
		"effect": "Display announcement in Fortress (Dwarf) mode bottom lines and `a` list.",
		"source": "Classic DF 0.47.05 data/init/announcements.txt",
		"verdict": "PINNED",
	},
	{
		"index": 2,
		"group": "A_D",
		"tokens": ["A_D", "A_DISPLAY"],
		"effect": "Display announcement in Adventure mode.",
		"source": "Classic DF 0.47.05 data/init/announcements.txt",
		"verdict": "PINNED",
	},
	{
		"index": 3,
		"group": "P/PAUSE",
		"tokens": ["P", "PAUSE"],
		"effect": "Pause the simulation immediately when the announcement fires.",
		"source": "Classic DF 0.47.05 data/init/announcements.txt",
		"verdict": "PINNED",
	},
	{
		"index": 4,
		"group": "R/RECENTER",
		"tokens": ["R", "RECENTER"],
		"effect": "Recenter camera and z-level on the event location (only if a location exists).",
		"source": "Classic DF 0.47.05 data/init/announcements.txt",
		"verdict": "PINNED",
	},
	{
		"index": 5,
		"group": "BOX/DO_MEGA",
		"tokens": ["BOX", "DO_MEGA"],
		"effect": "Open centred framed announcement box modal (More/Okay; pauses play; Enter dismisses).",
		"source": "Classic DF 0.47.05 data/init/announcements.txt",
		"verdict": "PINNED",
	},
	{
		"index": 6,
		"group": "UCR/UCR_A",
		"tokens": ["UCR", "UNIT_COMBAT_REPORT", "UCR_A", "UNIT_COMBAT_REPORT_ALL_ACTIVE"],
		"effect": "Route to unit combat/hunting/sparring reports (see UCR_RECIPIENT_SET_TABLE).",
		"source": "Classic DF 0.47.05 data/init/announcements.txt",
		"verdict": "PINNED_GRAMMAR_RECIPIENT_VERIFY",
	},
	{
		"index": 7,
		"group": "ALERT",
		"tokens": ["ALERT"],
		"effect": "Light the ALERT routing indicator ('A') on the fortress main view (cleared by `a` screen).",
		"source": "Classic DF 0.47.05 data/init/announcements.txt",
		"verdict": "PINNED",
	},
	{
		"index": 8,
		"group": "NONE",
		"tokens": ["NONE"],
		"effect": "Suppress all routing options for this label (silent: no display, pause, recenter, box, report, or alert).",
		"source": "Classic DF 0.47.05 data/init/announcements.txt",
		"verdict": "PINNED",
	},
]

## Single-owner UCR versus UCR_A recipient-set table (Prompt 12.11 Requirement 3).
## Transcribed from Classic DF 0.47.05 / DF2014:announcements.txt evidence or carried VERIFY/PARTIAL;
## never inferred from token names. Prompts 12.1 and 12.10 cite these rows instead of restating them.
const UCR_RECIPIENT_SET_TABLE: Array[Dictionary] = [
	{
		"route_token": "UCR / UNIT_COMBAT_REPORT",
		"recipient_set": "Creates a new active combat/hunting/sparring report if none is active for living on-map actor/target participants, appends the event line to that report, and lights the corresponding report flag (C/H/S); dead units receive only their fatal event; off-map units are excluded.",
		"creates_report_for": "Living on-map actor/target participants (and fatal event for a unit killed by that event) when no active report exists.",
		"appends_only_for": "Living on-map participants with an already-active engagement report.",
		"when_no_active_report": "Creates a new active report of the event's kind (combat/hunting/sparring) and lights C/H/S flag.",
		"source": "DF2014:announcements.txt & DF2014:Announcement; 0.47.05 in-game capture required for exact witness/corpse edge cases",
		"verdict": "VERIFY/PARTIAL (safe default: creates report for living on-map actor/target & lights C/H/S; register: VRF_12_11_UCR_RECIPIENTS)",
	},
	{
		"route_token": "UCR_A / UNIT_COMBAT_REPORT_ALL_ACTIVE",
		"recipient_set": "Appends ONLY to already-active combat/hunting/sparring reports matching on-map participants or witnesses within active engagement; NEVER creates a new report and NEVER lights C/H/S flags; does nothing for reports when no active report exists.",
		"creates_report_for": "None (never creates a new report).",
		"appends_only_for": "Already-active combat/hunting/sparring reports for matching living on-map participants / eligible witnesses.",
		"when_no_active_report": "No report is created and no C/H/S report flag is lit (event is dropped from reports).",
		"source": "DF2014:announcements.txt & DF2014:Announcement; 0.47.05 in-game capture required for exact all-active scope",
		"verdict": "VERIFY/PARTIAL (safe default: append-only to existing active reports, never creates or lights C/H/S; register: VRF_12_11_UCR_A_RECIPIENTS)",
	},
]

const HAS_COLOR_TOKEN := false
const HAS_SETTINGS_SCREEN := false
const HAS_PREFS_SPLIT := false

const KNOWN_EVENT_TYPES: Array[String] = [
	# Prompt 12.2 share(12.2) labels (59)
	"D_MIGRANTS_ARRIVAL",
	"MIGRANTS_ARRIVAL_DANGER",
	"NO_MIGRANTS",
	"MIGRANTS_DISCOURAGED",
	"CARAVAN_ARRIVAL",
	"FIRST_CARAVAN_ARRIVAL",
	"MERCHANT_UNLOAD",
	"MERCHANT_NEED_DEPOT",
	"MERCHANT_WAGONS_BYPASSED",
	"MERCHANT_LEAVING_SOON",
	"MERCHANT_DEPARTED",
	"LIAISON_ARRIVAL",
	"LIAISON_DEPARTED",
	"DIPLOMAT_ARRIVAL",
	"DIPLOMAT_DEPARTED",
	"TRADE_DIPLOMAT_ARRIVAL",
	"TRADE_DIPLOMAT_DEPARTED",
	"MONARCH_ARRIVAL",
	"MONARCH_ARRIVAL_HASTY",
	"NOBLE_ARRIVAL",
	"GUEST_ARRIVAL",
	"EMBARK_ARRIVAL",
	"SEASON_CHANGE",
	"AMBUSH_THIEF",
	"AMBUSH_SNATCHER",
	"AMBUSH_MISCHIEVOUS",
	"AMBUSH_AMBUSHER",
	"AMBUSH_AMBUSHER_NATURE",
	"AMBUSH_THIEF_SUPPORT",
	"AMBUSH_THIEF_SUPPORT_SKULKING",
	"AMBUSH_THIEF_SUPPORT_NATURE",
	"AMBUSH_SNATCHER_SUPPORT",
	"AMBUSH_DEFENDER",
	"AMBUSH_RESIDENT",
	"AMBUSH_OTHER",
	"AMBUSH_INJURED",
	"AMBUSH_INCAPACITATED",
	"CARAVAN_AMBUSH",
	"THIEF_ESCAPED",
	"SNATCHER_ESCAPED",
	"AMBUSH_DEFEATED",
	"MEGABEAST_ARRIVAL",
	"BEAST_ATTACK",
	"TITAN_ARRIVAL",
	"WEREBEAST_ARRIVAL",
	"UNDEAD_ATTACK",
	"FEATURE_DISCOVERY",
	"STRUCK_MAGMA",
	"FEATURE_DISCOVERY_UNDERGROUND_RIVER",
	"FEATURE_DISCOVERY_UNDERGROUND_POOL",
	"FEATURE_DISCOVERY_CHASM",
	"STRUCK_MINERAL",
	"STRUCK_ECONOMIC_STONE",
	"STRUCK_DEEP_METAL",
	"STRUCK_GEM",
	"ERA_CHANGE",
	"UNDERWORLD_BREACH",
	"DIG_CANCEL_HFS",
	"MONARCH_STATUS_CHANGE",
	# Prompt 12.3 share(12.3) labels (82)
	"BIRTH_CITIZEN",
	"BIRTH_ANIMAL",
	"BIRTH_WILD",
	"BABY_GROWN_TO_CHILD",
	"CHILD_GROWN_TO_ADULT",
	"DWARF_MARRIED",
	"PROFESSION_CHANGED",
	"CITIZEN_BECOMES_SOLDIER",
	"SOLDIER_BECOMES_CITIZEN",
	"NEW_CITIZEN",
	"SKILL_GAINED_LEGENDARY",
	"MAYOR_ELECTED",
	"EXPEDITION_LEADER_REPLACED",
	"FORT_POSITION_SUCCESSION",
	"MONARCH_SUCCESSION",
	"NOBLE_APPOINTED",
	"AGREEMENT_CONCLUDED",
	"PETITION_RECEIVED",
	"PETITION_IGNORED",
	"RUMOUR_ARRIVED",
	"PARTY_STARTED",
	"SCHOLAR_DISCOVERY",
	"PET_ADOPTED",
	"PET_LOST",
	"PET_DEATH",
	"PET_MISSING",
	"PET_STARVED",
	"ANIMAL_TRAINED",
	"TRAINING_KNOWLEDGE_GAINED",
	"ANIMAL_REVERTED_WILD",
	"STRANGE_MOOD",
	"MOOD_BUILDING_CLAIMED",
	"ARTIFACT_BEGUN",
	"MADE_ARTIFACT",
	"NAMED_ARTIFACT",
	"ITEM_ATTACHMENT",
	"NAMED_ITEM",
	"MOOD_FAIL_BERSERK",
	"MOOD_FAIL_STARK_RAVING_MAD",
	"MOOD_FAIL_MELANCHOLY",
	"MASTERPIECE_CRAFTED",
	"MASTERPIECE_COOKED",
	"MASTERPIECE_DYED",
	"MASTERPIECE_ENGRAVED",
	"MASTERPIECE_IMPROVED",
	"MASTERPIECE_ADDED_ITEM",
	"MASTERPIECE_ARCH_DESIGN",
	"MASTERPIECE_ARCH_CONSTRUCT",
	"MASTERPIECE_DEFACED",
	"MASTERPIECE_LOST",
	"BOOK_WRITTEN",
	"NEW_MANDATE",
	"MANDATE_MATERIAL",
	"MANDATE_ENDED",
	"MANDATE_VIOLATED",
	"EXPORT_BAN",
	"EXPORT_BAN_ENDED",
	"DEMAND_MADE",
	"DEMAND_FORGOTTEN",
	"CITIZEN_DEATH",
	"CITIZEN_MISSING",
	"ANIMAL_DEATH",
	"CITIZEN_SNATCHED",
	"CITIZEN_ABDUCTED",
	"CRIME_WITNESSED",
	"CRIME_WITNESSED_HANDOFF",
	"CRIME_WITNESSED_STOLEN",
	"CRIME_WITNESSED_MOVED",
	"CRIME_MISSING_PROPERTY",
	"TAVERN_BRAWL",
	"STRESSED_CITIZEN",
	"CITIZEN_TANTRUM",
	"BERSERK_CITIZEN",
	"CITIZEN_LOST_TO_STRESS",
	"POSSESSED_TANTRUM",
	"CITIZEN_OBLIVIOUS",
	"CITIZEN_STARK_RAVING_MAD",
	"CITIZEN_MELANCHOLY",
	"CITIZEN_DEPRESSED",
	"CITIZEN_CATATONIC",
	"CITIZEN_ENRAGED",
	"PERFORMANCE_STARTED",
	# Prompt 12.4 share(12.4) labels (85)
	"DIG_CANCEL_DAMP",
	"DIG_CANCEL_WARM",
	"UNABLE_TO_COMPLETE_BUILDING",
	"CONSTRUCTION_SUSPENDED",
	"MECHANISM_LINK_SUSPENDED",
	"POWER_LOST_JOB_REMOVED",
	"WORK_ORDER_COMPLETE",
	"JOB_CANCEL_GENERIC",
	"BUILDING_DECONSTRUCTED",
	"WELL_DRY",
	"WELL_FROZEN",
	"MAGMA_DEFLECTED",
	"BUILDING_DESTROYED",
	"GHOST_TOPPLE",
	"CAVE_COLLAPSE",
	"SURFACE_COLLAPSE",
	"ENGRAVING_MELTED",
	"ENGRAVING_DEFACED",
	"TREE_FALL_INJURY",
	"ANIMAL_TRAP_CATCH",
	"ANIMAL_TRAP_ROBBED",
	"VERMIN_CAGE_ESCAPE",
	"VERMIN_TRAP_ESCAPE",
	"VERMIN_BITE",
	"VERMIN_DISTURBED",
	"GREMLIN_LEVER",
	"GREMLIN_PRESSURE_PLATE",
	"GREMLIN_CAGE",
	"GREMLIN_RESTRAINT",
	"WEATHER_BECOMES_RAIN",
	"WEATHER_BECOMES_SNOW",
	"WEATHER_BECOMES_CLEAR",
	"WEATHER_STRANGE_RAIN",
	"WEATHER_EVIL_CLOUD",
	"SEASON_SPRING",
	"SEASON_SUMMER",
	"SEASON_AUTUMN",
	"SEASON_WINTER",
	"SEASON_WET",
	"SEASON_DRY",
	"FOOD_WARNING",
	"DEATH_STARVATION",
	"DEATH_DEHYDRATION",
	"RESEARCH_BREAKTHROUGH",
	"ACTIVITY_PERFORMANCE_BEGIN",
	"ACTIVITY_PERFORMANCE_END",
	"ACTIVITY_APPRENTICESHIP",
	"ACTIVITY_COMPOSITION",
	"COMBAT_STRIKE_DETAILS",
	"COMBAT_COUNTERSTRIKE",
	"COMBAT_OBSTRUCTED_SHOT",
	"COMBAT_WRESTLE_LOCK",
	"COMBAT_WRESTLE_CHOKEHOLD",
	"COMBAT_WRESTLE_TAKEDOWN",
	"COMBAT_WRESTLE_THROW",
	"COMBAT_DODGE",
	"COMBAT_PARRY",
	"COMBAT_BLOCK",
	"COMBAT_DEFLECT",
	"COMBAT_MISS",
	"COMBAT_SEVERED_PART",
	"COMBAT_BLEEDING",
	"COMBAT_UNCONSCIOUS",
	"COMBAT_FIRE_IGNITE",
	"COMBAT_TRAP_TRIGGERED",
	"COMBAT_CAGE_TRAPPED",
	"COMBAT_SPIKE_TRAP",
	"COMBAT_WEAPON_TRAP",
	"COMBAT_STONE_FALL_TRAP",
	"COMBAT_DROWNING",
	"COMBAT_MAGMA_SUBMERGED",
	"ENEMY_DEATH",
	"REGULAR_DEATH",
	"DEATH_OLD_AGE",
	"DEATH_BLEEDING",
	"DEATH_SUFFOCATION",
	"DEATH_CRUSHED",
	"DEATH_DROWNED",
	"DEATH_MAGMA",
	"HUNTING_KILL",
	"HUNTING_SHOT",
	"SPARRING_STRIKE",
	"SPARRING_DODGE",
	"DIAGNOSIS_COMPLETE",
	"CRIME_CONVICTED",
	# Genuine 0.47.05 labels restored FULL batch 6 census (genuine announcements.txt)
	"ENDGAME_EVENT_1",
	"ENDGAME_EVENT_2",
	"STRUCK_ECONOMIC_MINERAL",
	"COMBAT_TWIST_WEAPON",
	"COMBAT_LET_ITEM_DROP",
	"COMBAT_START_CHARGE",
	"COMBAT_SURPRISE_CHARGE",
	"COMBAT_JUMP_DODGE_PROJ",
	"COMBAT_JUMP_DODGE_STRIKE",
	"COMBAT_CHARGE_DEFENDER_TUMBLES",
	"COMBAT_CHARGE_DEFENDER_KNOCKED_OVER",
	"COMBAT_CHARGE_ATTACKER_TUMBLES",
	"COMBAT_CHARGE_ATTACKER_BOUNCE_BACK",
	"COMBAT_CHARGE_TANGLE_TOGETHER",
	"COMBAT_CHARGE_TANGLE_TUMBLE",
	"COMBAT_CHARGE_RUSH_BY",
	"COMBAT_CHARGE_MANAGE_STOP",
	"COMBAT_CHARGE_OBSTACLE_SLAM",
	"COMBAT_WRESTLE_RELEASE_LOCK",
	"COMBAT_WRESTLE_RELEASE_CHOKE",
	"COMBAT_WRESTLE_STRANGLE_KO",
	"COMBAT_GRAB_TEAR",
	"COMBAT_STRIKE_DETAILS_2",
	"COMBAT_EVENT_ENRAGED",
	"COMBAT_EVENT_STUCKIN",
	"COMBAT_EVENT_LATCH_BP",
	"COMBAT_EVENT_LATCH_GENERAL",
	"COMBAT_EVENT_PROPELLED_AWAY",
	"COMBAT_EVENT_KNOCKED_OUT",
	"COMBAT_EVENT_STUNNED",
	"COMBAT_EVENT_WINDED",
	"COMBAT_EVENT_NAUSEATED",
	"MIGRANT_ARRIVAL_NAMED",
	"MIGRANT_ARRIVAL",
	"AMBUSH_HERO",
	"D_MIGRANT_ARRIVAL",
	"MISCHIEF_LEVER",
	"MISCHIEF_PLATE",
	"MISCHIEF_CAGE",
	"MISCHIEF_CHAIN",
	"BIRTH_WILD_ANIMAL",
	"MAGMA_DEFACES_ENGRAVING",
	"ENGRAVING_MELTS",
	"MASTERPIECE_ARCHITECTURE",
	"MASTERPIECE_CONSTRUCTION",
	"MASTER_ARCHITECTURE_LOST",
	"MASTER_CONSTRUCTION_LOST",
	"ADV_REACTION_PRODUCTS",
	"CANCEL_JOB",
	"ADV_CREATURE_DEATH",
	"UNIT_PROJECTILE_SLAM_BLOW_APART",
	"UNIT_PROJECTILE_SLAM",
	"UNIT_PROJECTILE_SLAM_INTO_UNIT",
	"LOSE_HOLD_OF_ITEM",
	"FREE_FROM_WEB",
	"OVERCOME_PARALYSIS",
	"NOT_STUNNED",
	"PAIN_KO",
	"BREAK_GRIP",
	"NO_BREAK_GRIP",
	"BLOCK_FIRE",
	"BREATHE_FIRE",
	"SHOOT_WEB",
	"PULL_OUT_DROP",
	"MAT_BREATH",
	"ADVENTURE_INTRO",
	"CREATURE_SOUND",
	"MECHANISM_SOUND",
	"CREATURE_STEALS_OBJECT",
	"FOUND_TRAP",
	"STRANGE_RAIN_SNOW",
	"STRANGE_CLOUD",
	"SIMPLE_ANIMAL_ACTION",
	"FLOUNDER_IN_LIQUID",
	"TRAINING_DOWN_TO_SEMI_WILD",
	"TRAINING_FULL_REVERSION",
	"ANIMAL_TRAINING_KNOWLEDGE",
	"SKIP_ON_LIQUID",
	"DODGE_FLYING_OBJECT",
	"REGULAR_CONVERSATION",
	"CONFLICT_CONVERSATION",
	"FLAME_HIT",
	"EMBRACE",
	"BANDIT_EMPTY_CONTAINER",
	"BANDIT_GRAB_ITEM",
	"COMBAT_EVENT_ATTACK_INTERRUPTED",
	"FAIL_TO_GRAB_SURFACE",
	"LOSE_HOLD_OF_SURFACE",
	"TRAVEL_COMPLAINT",
	"LOSE_EMOTION",
	"REORGANIZE_POSSESSIONS",
	"PUSH_ITEM",
	"DRAW_ITEM",
	"STRAP_ITEM",
	"GAIN_SITE_CONTROL",
	"MOVED_OUT_OF_RANGE",
	"CANNOT_JUMP",
	"NO_TRACKS",
	"ALREADY_SEARCHED_AREA",
	"SEARCH_FOUND_SOMETHING",
	"SEARCH_FOUND_NOTHING",
	"NOTHING_TO_INTERACT",
	"NOTHING_TO_EXAMINE",
	"YOU_UNYIELDED",
	"YOU_STRAP_ITEM",
	"YOU_DRAW_ITEM",
	"NO_GRASP_TO_DRAW_ITEM",
	"NO_ITEM_TO_STRAP",
	"NO_INV_TO_REMOVE",
	"NO_INV_TO_WEAR",
	"NO_INV_TO_EAT",
	"NO_INV_TO_CONTAIN",
	"NO_INV_TO_DROP",
	"NOTHING_TO_PICK_UP",
	"NO_INV_TO_THROW",
	"NO_INV_TO_FIRE",
	"NO_GRASP_FOR_PICKUP",
	"CANNOT_CLIMB",
	"CANNOT_STAND",
	"MUST_UNRETRACT_FIRST",
	"CANNOT_REST",
	"CANNOT_MAKE_CAMPFIRE",
	"MADE_CAMPFIRE",
	"CANNOT_SET_FIRE",
	"SET_FIRE",
	"NO_INV_INTERACTION",
	"EMPTY_CONTAINER",
	"TAKE_OUT_OF_CONTAINER",
	"NO_CONTAINER_FOR_ITEM",
	"PUT_INTO_CONTAINER",
	"EAT_ITEM",
	"DRINK_ITEM",
	"CONSUME_FAILURE",
	"DROP_ITEM",
	"PICK_UP_ITEM",
	"YOU_BUILDING_INTERACTION",
	"YOU_ITEM_INTERACTION",
	"YOU_TEMPERATURE_EFFECTS",
	"RESOLVE_SHARED_ITEMS",
	"COUGH_BLOOD",
	"VOMIT_BLOOD",
	"POWER_LEARNED",
	"YOU_FEED_ON_SUCKEE",
	"PROFESSION_CHANGES",
	"MERCHANTS_NEED_DEPOT",
	"MERCHANTS_LEAVING_SOON",
	"MERCHANTS_EMBARKED",
	"PET_ADOPTS_OWNER",
	"JOBS_REMOVED_FROM_UNPOWERED_BUILDING",
	"ARTWORK_DEFACED",
	"DYED_MASTERPIECE",
	"COOKED_MASTERPIECE",
	"MANDATE_ENDS",
	"ELECTION_RESULTS",
	"LINKAGE_SUSPENDED",
	"NEW_DEMAND",
	"SOMEBODY_GROWS_UP",
	"GUILD_REQUEST_TAKEN",
	"GUILD_WAGES_CHANGED",
	"NEW_WORK_MANDATE",
	"CITIZEN_BECOMES_NONSOLDIER",
	"PARTY_ORGANIZED",
	"BUILDING_TOPPLED_BY_GHOST",
	"MASTERFUL_IMPROVEMENT",
	"MASTERPIECE_ENGRAVING",
	"MARRIAGE",
	"CANNOT_SPEAK",
	"SERVICE_ORDER_DELIVERY",
	"PERFORMANCE_START_FAILURE",
	"BEGIN_ACTIVITY",
	"MIDDLE_OF_ACTIVITY",
	"ACTIVITY_SECTION_CHANGE",
	"CONCLUDE_ACTIVITY",
	"LEARNED_WRITTEN_CONTENT",
	"LEARNED_ART_FORM",
	"PERFORMER_UPDATE",
	"BUILDING_DESTROYED_OR_TOPPLED",
	"COMPOSITION_COMPLETE",
	"COMPOSITION_FAILED",
	"NEW_APPRENTICESHIP",
	"CHOP_TREE",
	"RUMOR_SPREAD",
	"SERVICE_ORDER_RUMOR_RECEIVED",
	"RETURNING_RUMOR_RECEIVED",
	"NEW_MARKET_LINK",
	"EMERGENCY_TACTICAL_CONTROL",
	"AGREEMENT_SATISFIED",
	"AGREEMENT_WARNING",
	"AGREEMENT_ABANDONED",
	"NEW_GUILD",
	"CRIME_WITNESS_HANDOFF",
	"CRIME_WITNESS_STOLEN",
	"CRIME_WITNESS_ITEM_MOVED",
	"CRIME_WITNESS_ITEM_MISSING",
	"MOUNT",
	"CANNOT_MOUNT",
	"FAILED_MOUNT",
	"DISMOUNT",
	"FAILED_DISMOUNT",
	# Prompt 12.7 share(12.7) labels (exact 20)
	"REACHED_PEAK",
	"QUOTA_FILLED",
	"JOB_OVERWRITTEN",
	"PRICES_ALTERED",
	"SLOWDOWN_ENDS",
	"FAREWELL_HELPER",
	"SITE_PRESENT",
	"LAND_GAINS_STATUS",
	"LAND_ELEVATED_STATUS",
	"CURIOUS_GUZZLER",
	"TRIGGER_WEB",
	"DIPLOMAT_LEFT_UNHAPPY",
	"NAMED_RESIDENT_CREATURE",
	"PET_LOSES_DEAD_OWNER",
	"RECRUIT_PROMOTED",
	"SOLDIER_BECOMES_MASTER",
	"NO_MARRIAGE_CELEBRATION",
	"CANNOT_CHOP_TREE",
	"CANNOT_CONSTRUCT",
	"NOTHING_TO_CATCH_IN_WATER",
	# Prompt 12.8 share(12.8) Combat labels (C = 32)
	"COMBAT_STRIKE_SLASH",
	"COMBAT_STRIKE_BLUNT",
	"COMBAT_STRIKE_PIERCE",
	"COMBAT_STRIKE_PROJECTILE",
	"COMBAT_STRIKE_LASH",
	"COMBAT_STRIKE_BITE",
	"COMBAT_STRIKE_SCRATCH",
	"COMBAT_WRESTLE_CATCH_ATTACK",
	"COMBAT_WRESTLE_GRAB",
	"COMBAT_WRESTLE_RELEASE_LATCH",
	"COMBAT_WRESTLE_RELEASE_HOLD",
	"COMBAT_WRESTLE_RELEASE_GRIP",
	"COMBAT_WRESTLE_STRUGGLE",
	"COMBAT_WRESTLE_GOUGE",
	"COMBAT_WRESTLE_PINCH",
	"COMBAT_WRESTLE_STRANGLE_HOLD",
	"COMBAT_WRESTLE_ADJUST_GRIP",
	"COMBAT_WRESTLE_BREAK_GRIP",
	"COMBAT_BREATH_ATTACK",
	"COMBAT_SPIT_ATTACK",
	"COMBAT_WEB_ATTACK",
	"COMBAT_KNOCKED_BACK",
	"COMBAT_PAIN_GIVE_IN",
	"COMBAT_UNABLE_TO_STAND",
	"COMBAT_KNOCKED_UNCONSCIOUS",
	"COMBAT_CHARGE_COLLISION",
	"COMBAT_STUNNED",
	"COMBAT_WINDED",
	"COMBAT_YIELD",
	"COMBAT_FLEE",
	"COMBAT_LODGED_WEAPON",
	"COMBAT_COLLIDE_TERRAIN",
	# Prompt 12.8 share(12.8) Unit-State labels (exact 10; GHOST_ATTACK counted once inside the 10)
	"FALL_OVER",
	"VOMIT",
	"MARTIAL_TRANCE",
	"CAUGHT_IN_FLAMES",
	"CAUGHT_IN_WEB",
	"STAND_UP",
	"REGAIN_CONSCIOUSNESS",
	"PARALYZED",
	"EXHAUSTION",
	"GHOST_ATTACK",
	# Prompt 12.8 share(12.8) Adventure labels (A = 50; individual TRAVEL_* and NIGHT_ATTACK_* members)
	"ADV_AWAKEN",
	"DAWN_BREAKS",
	"NOON",
	"NIGHTFALL",
	"YOU_YIELDED",
	"CURRENT_SMELL",
	"CURRENT_WEATHER",
	"CURRENT_TEMPERATURE",
	"CURRENT_DATE",
	"INTERACTION_ACTOR",
	"INTERACTION_TARGET",
	"BODY_TRANSFORMATION",
	"TRAVEL_SITE_DISCOVERY",
	"TRAVEL_SITE_BUMP",
	"TRAVEL_REALLY_TIRED",
	"TRAVEL_WEATHER",
	"TRAVEL_AMBUSH",
	"TRAVEL_CONFLICT",
	"TRAVEL_TRACKS",
	"TRAVEL_CAMP_SIGHTED",
	"TRAVEL_NIGHTFALL",
	"NIGHT_ATTACK_STARTS",
	"NIGHT_ATTACK_ENDS",
	"NIGHT_ATTACK_TRAVEL",
	"NIGHT_ATTACK_REST",
	"ADV_SLAB_READ",
	"ADV_HEAR_SOUND",
	"ADV_SLEEP_WAKE",
	"ADV_SLEEP_INTERRUPTED",
	"ADV_CAMP_STARTED",
	"ADV_TRACK_FOUND",
	"ADV_FAST_TRAVEL_START",
	"ADV_FAST_TRAVEL_END",
	"ADV_COMPANION_JOIN",
	"ADV_COMPANION_LEAVE",
	"ADV_RUMOR_LEARNED",
	"ADV_QUEST_RECEIVED",
	"ADV_QUEST_COMPLETE",
	"ADV_CLAIM_SITE",
	"ADV_RETIRE",
	"ADV_SWIM_DANGER",
	"ADV_CLIMB_FALL",
	"ADV_SNEAK_SPOTTED",
	"ADV_SNEAK_HIDDEN",
	"ADV_STEAL_CAUGHT",
	"ADV_CONVERSATION_GREET",
	"ADV_CONVERSATION_REFUSE",
	"ADV_BUTCHER_COMPLETE",
	"ADV_FIRE_LIT",
	"ADV_SKILL_IMPROVED",
	# Prompt 12.1 retained non-12.2/12.3/12.4/12.7/12.8 engine labels (no SIEGE, no DRINK_WARNING)
	"BIRTH",
	"DEATH",
	"MOOD",
	"MANDATE",
	"CAVE_IN",
	"JOB_CANCEL",
	"COMBAT",
	"COMBAT_STRIKE",
	"COMBAT_DETAIL",
	"HUNTING_EVENT",
	"SPARRING_EVENT",
	"DIG",
	"BUILD",
	"WILDLIFE",
	"SYSTEM",
	# Prompt 12.11 wiki-lead 9-label BOX set additions (MOUNTAINHOME carries explicit VERIFY flag; excluded from T/shares)
	"DEITY_CURSE",
	"NEW_HOLDING",
	"MOUNTAINHOME",
	# Prompt 12.12 canonical family labels (caravan, migrant, society; single owner: AnnouncementFamilies)
	"MERCHANTS_UNLOADING",
	"NEED_DEPOT",
	"WAGONS_BYPASSED",
	"CARAVAN_LEAVING_SOON",
	"CARAVAN_EMBARKED",
	"D_MIGRANT_ARRIVAL_DANGER",
	"D_MIGRANT_ARRIVAL_DISCOURAGED",
	"D_NO_MIGRANT_ARRIVAL",
	"MANDATE_IMPOSED",
	"BARON_ELEVATED",
]

## Stated safe fallback rule used ONLY when a label is missing from announcements.txt
## or when its line in announcements.txt is malformed / contains an unknown option.
## Display-only (non-pausing, non-recentering, non-modal, non-alerting, non-reporting).
const SAFE_FALLBACK_RULE: Dictionary = {
	"a_display": true,
	"d_display": true,
	"pause": false,
	"recenter": false,
	"box": false,
	"ucr": false,
	"ucr_a": false,
	"alert": false,
}

static var _initialized: bool = false
static var _rules: Dictionary = {}
static var _loaded_from_path: String = ""
static var _load_errors: Array[String] = []
static var _last_error_log_path: String = ERROR_LOG_PATH


static func get_option_groups_table() -> Array[Dictionary]:
	return OPTION_GROUPS_TABLE.duplicate(true)


static func get_ucr_recipient_set_table() -> Array[Dictionary]:
	return UCR_RECIPIENT_SET_TABLE.duplicate(true)


static func _empty_rule() -> Dictionary:
	return {
		"a_display": false,
		"d_display": false,
		"pause": false,
		"recenter": false,
		"box": false,
		"ucr": false,
		"ucr_a": false,
		"alert": false,
	}


static func _safe_fallback_rule() -> Dictionary:
	return SAFE_FALLBACK_RULE.duplicate()



## FULL batch 8 (2026-12-19): producer migration onto genuine labels.
## Genuine 0.47.05 announcements.txt census: exactly 339 labels, options
## BOX/DO_MEGA, P/PAUSE, R/RECENTER, A_D, D_D, UCR, UCR_A only (no ALERT,
## no NONE in the genuine file). Invented producer labels resolve through
## INVENTED_TO_GENUINE at the single add_announcement choke point; labels
## with no genuine equivalent are named in NO_GENUINE_EQUIVALENT and stay
## PARTIAL, never silently mapped to a wrong genuine type.
const GENUINE_LABELS: Array[String] = [
	"REACHED_PEAK", "ERA_CHANGE", "ENDGAME_EVENT_1", "ENDGAME_EVENT_2",
	"FEATURE_DISCOVERY", "STRUCK_DEEP_METAL", "STRUCK_MINERAL", "STRUCK_ECONOMIC_MINERAL",
	"COMBAT_TWIST_WEAPON", "COMBAT_LET_ITEM_DROP", "COMBAT_START_CHARGE", "COMBAT_SURPRISE_CHARGE",
	"COMBAT_JUMP_DODGE_PROJ", "COMBAT_JUMP_DODGE_STRIKE", "COMBAT_DODGE", "COMBAT_COUNTERSTRIKE",
	"COMBAT_BLOCK", "COMBAT_PARRY", "COMBAT_CHARGE_COLLISION", "COMBAT_CHARGE_DEFENDER_TUMBLES",
	"COMBAT_CHARGE_DEFENDER_KNOCKED_OVER", "COMBAT_CHARGE_ATTACKER_TUMBLES", "COMBAT_CHARGE_ATTACKER_BOUNCE_BACK", "COMBAT_CHARGE_TANGLE_TOGETHER",
	"COMBAT_CHARGE_TANGLE_TUMBLE", "COMBAT_CHARGE_RUSH_BY", "COMBAT_CHARGE_MANAGE_STOP", "COMBAT_CHARGE_OBSTACLE_SLAM",
	"COMBAT_WRESTLE_LOCK", "COMBAT_WRESTLE_CHOKEHOLD", "COMBAT_WRESTLE_TAKEDOWN", "COMBAT_WRESTLE_THROW",
	"COMBAT_WRESTLE_RELEASE_LOCK", "COMBAT_WRESTLE_RELEASE_CHOKE", "COMBAT_WRESTLE_RELEASE_GRIP", "COMBAT_WRESTLE_STRUGGLE",
	"COMBAT_WRESTLE_RELEASE_LATCH", "COMBAT_WRESTLE_STRANGLE_KO", "COMBAT_WRESTLE_ADJUST_GRIP", "COMBAT_GRAB_TEAR",
	"COMBAT_STRIKE_DETAILS", "COMBAT_STRIKE_DETAILS_2", "COMBAT_EVENT_ENRAGED", "COMBAT_EVENT_STUCKIN",
	"COMBAT_EVENT_LATCH_BP", "COMBAT_EVENT_LATCH_GENERAL", "COMBAT_EVENT_PROPELLED_AWAY", "COMBAT_EVENT_KNOCKED_OUT",
	"COMBAT_EVENT_STUNNED", "COMBAT_EVENT_WINDED", "COMBAT_EVENT_NAUSEATED", "MIGRANT_ARRIVAL_NAMED",
	"MIGRANT_ARRIVAL", "DIG_CANCEL_WARM", "DIG_CANCEL_DAMP", "AMBUSH_DEFENDER",
	"AMBUSH_RESIDENT", "AMBUSH_HERO", "AMBUSH_THIEF", "AMBUSH_THIEF_SUPPORT_SKULKING",
	"AMBUSH_THIEF_SUPPORT_NATURE", "AMBUSH_THIEF_SUPPORT", "AMBUSH_MISCHIEVOUS", "AMBUSH_SNATCHER",
	"AMBUSH_SNATCHER_SUPPORT", "AMBUSH_AMBUSHER_NATURE", "AMBUSH_AMBUSHER", "AMBUSH_INJURED",
	"AMBUSH_OTHER", "AMBUSH_INCAPACITATED", "CARAVAN_ARRIVAL", "NOBLE_ARRIVAL",
	"D_MIGRANTS_ARRIVAL", "D_MIGRANT_ARRIVAL", "D_MIGRANT_ARRIVAL_DISCOURAGED", "D_NO_MIGRANT_ARRIVAL",
	"ANIMAL_TRAP_CATCH", "ANIMAL_TRAP_ROBBED", "MISCHIEF_LEVER", "MISCHIEF_PLATE",
	"MISCHIEF_CAGE", "MISCHIEF_CHAIN", "DIPLOMAT_ARRIVAL", "LIAISON_ARRIVAL",
	"TRADE_DIPLOMAT_ARRIVAL", "CAVE_COLLAPSE", "BIRTH_CITIZEN", "BIRTH_ANIMAL",
	"BIRTH_WILD_ANIMAL", "STRANGE_MOOD", "MADE_ARTIFACT", "NAMED_ARTIFACT",
	"ITEM_ATTACHMENT", "VERMIN_CAGE_ESCAPE", "TRIGGER_WEB", "MOOD_BUILDING_CLAIMED",
	"ARTIFACT_BEGUN", "MEGABEAST_ARRIVAL", "BERSERK_CITIZEN", "MAGMA_DEFACES_ENGRAVING",
	"ENGRAVING_MELTS", "MASTERPIECE_ARCHITECTURE", "MASTERPIECE_CONSTRUCTION", "MASTER_ARCHITECTURE_LOST",
	"MASTER_CONSTRUCTION_LOST", "ADV_AWAKEN", "ADV_SLEEP_INTERRUPTED", "ADV_REACTION_PRODUCTS",
	"CANCEL_JOB", "ADV_CREATURE_DEATH", "CITIZEN_DEATH", "PET_DEATH",
	"FALL_OVER", "CAUGHT_IN_FLAMES", "CAUGHT_IN_WEB", "UNIT_PROJECTILE_SLAM_BLOW_APART",
	"UNIT_PROJECTILE_SLAM", "UNIT_PROJECTILE_SLAM_INTO_UNIT", "VOMIT", "LOSE_HOLD_OF_ITEM",
	"REGAIN_CONSCIOUSNESS", "FREE_FROM_WEB", "PARALYZED", "OVERCOME_PARALYSIS",
	"NOT_STUNNED", "EXHAUSTION", "PAIN_KO", "BREAK_GRIP",
	"NO_BREAK_GRIP", "BLOCK_FIRE", "BREATHE_FIRE", "SHOOT_WEB",
	"PULL_OUT_DROP", "STAND_UP", "MARTIAL_TRANCE", "MAT_BREATH",
	"NIGHT_ATTACK_STARTS", "NIGHT_ATTACK_ENDS", "NIGHT_ATTACK_TRAVEL", "GHOST_ATTACK",
	"TRAVEL_SITE_DISCOVERY", "TRAVEL_SITE_BUMP", "ADVENTURE_INTRO", "CREATURE_SOUND",
	"MECHANISM_SOUND", "CREATURE_STEALS_OBJECT", "FOUND_TRAP", "BODY_TRANSFORMATION",
	"INTERACTION_ACTOR", "INTERACTION_TARGET", "UNDEAD_ATTACK", "CITIZEN_MISSING",
	"PET_MISSING", "STRANGE_RAIN_SNOW", "STRANGE_CLOUD", "SIMPLE_ANIMAL_ACTION",
	"FLOUNDER_IN_LIQUID", "TRAINING_DOWN_TO_SEMI_WILD", "TRAINING_FULL_REVERSION", "ANIMAL_TRAINING_KNOWLEDGE",
	"SKIP_ON_LIQUID", "DODGE_FLYING_OBJECT", "REGULAR_CONVERSATION", "CONFLICT_CONVERSATION",
	"FLAME_HIT", "EMBRACE", "BANDIT_EMPTY_CONTAINER", "BANDIT_GRAB_ITEM",
	"COMBAT_EVENT_ATTACK_INTERRUPTED", "COMBAT_WRESTLE_CATCH_ATTACK", "FAIL_TO_GRAB_SURFACE", "LOSE_HOLD_OF_SURFACE",
	"TRAVEL_COMPLAINT", "LOSE_EMOTION", "REORGANIZE_POSSESSIONS", "PUSH_ITEM",
	"DRAW_ITEM", "STRAP_ITEM", "GAIN_SITE_CONTROL", "FORT_POSITION_SUCCESSION",
	"STRESSED_CITIZEN", "CITIZEN_LOST_TO_STRESS", "CITIZEN_TANTRUM", "MOVED_OUT_OF_RANGE",
	"CANNOT_JUMP", "NO_TRACKS", "ALREADY_SEARCHED_AREA", "SEARCH_FOUND_SOMETHING",
	"SEARCH_FOUND_NOTHING", "NOTHING_TO_INTERACT", "NOTHING_TO_EXAMINE", "YOU_YIELDED",
	"YOU_UNYIELDED", "YOU_STRAP_ITEM", "YOU_DRAW_ITEM", "NO_GRASP_TO_DRAW_ITEM",
	"NO_ITEM_TO_STRAP", "NO_INV_TO_REMOVE", "NO_INV_TO_WEAR", "NO_INV_TO_EAT",
	"NO_INV_TO_CONTAIN", "NO_INV_TO_DROP", "NOTHING_TO_PICK_UP", "NO_INV_TO_THROW",
	"NO_INV_TO_FIRE", "CURRENT_SMELL", "CURRENT_WEATHER", "CURRENT_TEMPERATURE",
	"CURRENT_DATE", "NO_GRASP_FOR_PICKUP", "CANNOT_CLIMB", "CANNOT_STAND",
	"MUST_UNRETRACT_FIRST", "CANNOT_REST", "CANNOT_MAKE_CAMPFIRE", "MADE_CAMPFIRE",
	"CANNOT_SET_FIRE", "SET_FIRE", "DAWN_BREAKS", "NOON",
	"NIGHTFALL", "NO_INV_INTERACTION", "EMPTY_CONTAINER", "TAKE_OUT_OF_CONTAINER",
	"NO_CONTAINER_FOR_ITEM", "PUT_INTO_CONTAINER", "EAT_ITEM", "DRINK_ITEM",
	"CONSUME_FAILURE", "DROP_ITEM", "PICK_UP_ITEM", "YOU_BUILDING_INTERACTION",
	"YOU_ITEM_INTERACTION", "YOU_TEMPERATURE_EFFECTS", "RESOLVE_SHARED_ITEMS", "COUGH_BLOOD",
	"VOMIT_BLOOD", "POWER_LEARNED", "YOU_FEED_ON_SUCKEE", "PROFESSION_CHANGES",
	"RECRUIT_PROMOTED", "SOLDIER_BECOMES_MASTER", "MERCHANTS_UNLOADING", "MERCHANTS_NEED_DEPOT",
	"MERCHANT_WAGONS_BYPASSED", "MERCHANTS_LEAVING_SOON", "MERCHANTS_EMBARKED", "PET_LOSES_DEAD_OWNER",
	"PET_ADOPTS_OWNER", "VERMIN_BITE", "UNABLE_TO_COMPLETE_BUILDING", "JOBS_REMOVED_FROM_UNPOWERED_BUILDING",
	"CITIZEN_SNATCHED", "VERMIN_DISTURBED", "LAND_GAINS_STATUS", "LAND_ELEVATED_STATUS",
	"MASTERPIECE_CRAFTED", "ARTWORK_DEFACED", "ANIMAL_TRAINED", "DYED_MASTERPIECE",
	"COOKED_MASTERPIECE", "MANDATE_ENDS", "SLOWDOWN_ENDS", "FAREWELL_HELPER",
	"ELECTION_RESULTS", "SITE_PRESENT", "CONSTRUCTION_SUSPENDED", "LINKAGE_SUSPENDED",
	"QUOTA_FILLED", "JOB_OVERWRITTEN", "NOTHING_TO_CATCH_IN_WATER", "DEMAND_FORGOTTEN",
	"NEW_DEMAND", "NEW_MANDATE", "PRICES_ALTERED", "NAMED_RESIDENT_CREATURE",
	"SOMEBODY_GROWS_UP", "GUILD_REQUEST_TAKEN", "GUILD_WAGES_CHANGED", "NEW_WORK_MANDATE",
	"CITIZEN_BECOMES_SOLDIER", "CITIZEN_BECOMES_NONSOLDIER", "PARTY_ORGANIZED", "POSSESSED_TANTRUM",
	"BUILDING_TOPPLED_BY_GHOST", "MASTERFUL_IMPROVEMENT", "MASTERPIECE_ENGRAVING", "MARRIAGE",
	"NO_MARRIAGE_CELEBRATION", "CURIOUS_GUZZLER", "WEATHER_BECOMES_CLEAR", "WEATHER_BECOMES_SNOW",
	"WEATHER_BECOMES_RAIN", "SEASON_WET", "SEASON_DRY", "SEASON_SPRING",
	"SEASON_SUMMER", "SEASON_AUTUMN", "SEASON_WINTER", "GUEST_ARRIVAL",
	"CANNOT_SPEAK", "RESEARCH_BREAKTHROUGH", "SERVICE_ORDER_DELIVERY", "PERFORMANCE_START_FAILURE",
	"BEGIN_ACTIVITY", "MIDDLE_OF_ACTIVITY", "ACTIVITY_SECTION_CHANGE", "CONCLUDE_ACTIVITY",
	"LEARNED_WRITTEN_CONTENT", "LEARNED_ART_FORM", "PERFORMER_UPDATE", "BUILDING_DESTROYED_OR_TOPPLED",
	"DEITY_CURSE", "COMPOSITION_COMPLETE", "COMPOSITION_FAILED", "NEW_APPRENTICESHIP",
	"PETITION_IGNORED", "CANNOT_CHOP_TREE", "CHOP_TREE", "CANNOT_CONSTRUCT",
	"RUMOR_SPREAD", "SERVICE_ORDER_RUMOR_RECEIVED", "RETURNING_RUMOR_RECEIVED", "NEW_HOLDING",
	"NEW_MARKET_LINK", "EMERGENCY_TACTICAL_CONTROL", "AGREEMENT_SATISFIED", "AGREEMENT_WARNING",
	"AGREEMENT_ABANDONED", "NEW_GUILD", "CRIME_WITNESS_HANDOFF", "CRIME_WITNESS_STOLEN",
	"CRIME_WITNESS_ITEM_MOVED", "CRIME_WITNESS_ITEM_MISSING", "MOUNT", "CANNOT_MOUNT",
	"FAILED_MOUNT", "DISMOUNT", "FAILED_DISMOUNT",
]
const INVENTED_TO_GENUINE := {
	"ACTIVITY_APPRENTICESHIP": "NEW_APPRENTICESHIP",
	"ACTIVITY_COMPOSITION": "COMPOSITION_COMPLETE",
	"ACTIVITY_PERFORMANCE_BEGIN": "BEGIN_ACTIVITY",
	"ACTIVITY_PERFORMANCE_END": "CONCLUDE_ACTIVITY",
	"ANIMAL_REVERTED_WILD": "TRAINING_FULL_REVERSION",
	"BABY_GROWN_TO_CHILD": "SOMEBODY_GROWS_UP",
	"BIRTH": "BIRTH_CITIZEN",
	"BIRTH_WILD": "BIRTH_WILD_ANIMAL",
	"BUILDING_DESTROYED": "BUILDING_DESTROYED_OR_TOPPLED",
	"CARAVAN_EMBARKED": "MERCHANTS_EMBARKED",
	"CARAVAN_LEAVING_SOON": "MERCHANTS_LEAVING_SOON",
	"CHILD_GROWN_TO_ADULT": "SOMEBODY_GROWS_UP",
	"COMBAT_BLEEDING": "COMBAT_STRIKE_DETAILS_2",
	"COMBAT_BREATH_ATTACK": "BREATHE_FIRE",
	"COMBAT_CAGE_TRAPPED": "ANIMAL_TRAP_CATCH",
	"COMBAT_COLLIDE_TERRAIN": "COMBAT_CHARGE_OBSTACLE_SLAM",
	"COMBAT_DEFLECT": "COMBAT_PARRY",
	"COMBAT_DROWNING": "FLOUNDER_IN_LIQUID",
	"COMBAT_FIRE_IGNITE": "CAUGHT_IN_FLAMES",
	"COMBAT_FLEE": "COMBAT_STRIKE_DETAILS",
	"COMBAT_KNOCKED_BACK": "COMBAT_EVENT_PROPELLED_AWAY",
	"COMBAT_KNOCKED_UNCONSCIOUS": "COMBAT_EVENT_KNOCKED_OUT",
	"COMBAT_LODGED_WEAPON": "COMBAT_EVENT_STUCKIN",
	"COMBAT_MAGMA_SUBMERGED": "FLOUNDER_IN_LIQUID",
	"COMBAT_MISS": "COMBAT_STRIKE_DETAILS",
	"COMBAT_OBSTRUCTED_SHOT": "COMBAT_STRIKE_DETAILS",
	"COMBAT_PAIN_GIVE_IN": "PAIN_KO",
	"COMBAT_SEVERED_PART": "COMBAT_STRIKE_DETAILS_2",
	"COMBAT_SPIKE_TRAP": "FOUND_TRAP",
	"COMBAT_SPIT_ATTACK": "COMBAT_STRIKE_DETAILS",
	"COMBAT_STONE_FALL_TRAP": "FOUND_TRAP",
	"COMBAT_STRIKE_BITE": "COMBAT_STRIKE_DETAILS",
	"COMBAT_STRIKE_BLUNT": "COMBAT_STRIKE_DETAILS",
	"COMBAT_STRIKE_LASH": "COMBAT_STRIKE_DETAILS",
	"COMBAT_STRIKE_PIERCE": "COMBAT_STRIKE_DETAILS",
	"COMBAT_STRIKE_PROJECTILE": "COMBAT_STRIKE_DETAILS",
	"COMBAT_STRIKE_SCRATCH": "COMBAT_STRIKE_DETAILS",
	"COMBAT_STRIKE_SLASH": "COMBAT_STRIKE_DETAILS",
	"COMBAT_STUNNED": "COMBAT_EVENT_STUNNED",
	"COMBAT_TRAP_TRIGGERED": "FOUND_TRAP",
	"COMBAT_UNABLE_TO_STAND": "CANNOT_STAND",
	"COMBAT_UNCONSCIOUS": "COMBAT_EVENT_KNOCKED_OUT",
	"COMBAT_WEAPON_TRAP": "FOUND_TRAP",
	"COMBAT_WEB_ATTACK": "SHOOT_WEB",
	"COMBAT_WINDED": "COMBAT_EVENT_WINDED",
	"COMBAT_WRESTLE_BREAK_GRIP": "BREAK_GRIP",
	"COMBAT_WRESTLE_GOUGE": "COMBAT_WRESTLE_LOCK",
	"COMBAT_WRESTLE_GRAB": "COMBAT_WRESTLE_LOCK",
	"COMBAT_WRESTLE_PINCH": "COMBAT_WRESTLE_LOCK",
	"COMBAT_WRESTLE_RELEASE_HOLD": "COMBAT_WRESTLE_RELEASE_LOCK",
	"COMBAT_WRESTLE_STRANGLE_HOLD": "COMBAT_WRESTLE_CHOKEHOLD",
	"COMBAT_YIELD": "YOU_YIELDED",
	"DEATH_DEHYDRATION": "CITIZEN_DEATH",
	"DEATH_STARVATION": "CITIZEN_DEATH",
	"DEMAND_MADE": "NEW_DEMAND",
	"D_MIGRANT_ARRIVAL_DANGER": "D_MIGRANT_ARRIVAL",
	"EXPORT_BAN": "NEW_MANDATE",
	"EXPORT_BAN_ENDED": "MANDATE_ENDS",
	"GHOST_TOPPLE": "BUILDING_TOPPLED_BY_GHOST",
	"GREMLIN_CAGE": "MISCHIEF_CAGE",
	"GREMLIN_LEVER": "MISCHIEF_LEVER",
	"GREMLIN_PRESSURE_PLATE": "MISCHIEF_PLATE",
	"GREMLIN_RESTRAINT": "MISCHIEF_CHAIN",
	"JOB_CANCEL": "CANCEL_JOB",
	"MANDATE_ENDED": "MANDATE_ENDS",
	"MANDATE_IMPOSED": "NEW_MANDATE",
	"MANDATE_MATERIAL": "NEW_MANDATE",
	"MAYOR_ELECTED": "ELECTION_RESULTS",
	"MECHANISM_LINK_SUSPENDED": "LINKAGE_SUSPENDED",
	"MERCHANT_DEPARTED": "MERCHANTS_EMBARKED",
	"MERCHANT_LEAVING_SOON": "MERCHANTS_LEAVING_SOON",
	"MERCHANT_UNLOAD": "MERCHANTS_UNLOADING",
	"MIGRANTS_ARRIVAL_DANGER": "D_MIGRANT_ARRIVAL",
	"MIGRANTS_DISCOURAGED": "D_MIGRANT_ARRIVAL_DISCOURAGED",
	"MONARCH_SUCCESSION": "FORT_POSITION_SUCCESSION",
	"NEED_DEPOT": "MERCHANTS_NEED_DEPOT",
	"NO_MIGRANTS": "D_NO_MIGRANT_ARRIVAL",
	"POWER_LOST_JOB_REMOVED": "JOBS_REMOVED_FROM_UNPOWERED_BUILDING",
	"RUMOUR_ARRIVED": "RETURNING_RUMOR_RECEIVED",
	"STRUCK_ECONOMIC_STONE": "STRUCK_ECONOMIC_MINERAL",
	"STRUCK_GEM": "STRUCK_MINERAL",
	"STRUCK_MAGMA": "FEATURE_DISCOVERY",
	"SURFACE_COLLAPSE": "CAVE_COLLAPSE",
	"TRAINING_KNOWLEDGE_GAINED": "ANIMAL_TRAINING_KNOWLEDGE",
	"UNDERWORLD_BREACH": "FEATURE_DISCOVERY",
	"WAGONS_BYPASSED": "MERCHANT_WAGONS_BYPASSED",
	"WEATHER_EVIL_CLOUD": "STRANGE_CLOUD",
	"WEATHER_STRANGE_RAIN": "STRANGE_RAIN_SNOW",
}
const NO_GENUINE_EQUIVALENT: Array[String] = [
	"AMBUSH_DEFEATED", "ANIMAL_DEATH", "DIPLOMAT_LEFT_UNHAPPY", "LIAISON_DEPARTED",
	"MANDATE_VIOLATED", "MASTERPIECE_LOST", "PETITION_RECEIVED", "WORK_ORDER_COMPLETE",
	"FOOD_WARNING", "GHOST_PUT_TO_REST", "GHOST_RISE", "MOUNTAINHOME",
	"SATISFIED_MONARCH", "TREE_FALL_INJURY", "FIRST_CARAVAN_ARRIVAL", "EMBARK_ARRIVAL",
	"WEREBEAST_ARRIVAL", "BEAST_ATTACK", "MONARCH_ARRIVAL", "CRIME_WITNESSED",
	"MASTERPIECE_LOST",
]
static func is_genuine_label(event_type: String) -> bool:
	return event_type.strip_edges().to_upper() in GENUINE_LABELS
static func resolve_label(event_type: String) -> String:
	var key: String = event_type.strip_edges().to_upper()
	return str(INVENTED_TO_GENUINE.get(key, key))

static func is_known_label(event_type: String) -> bool:
	return event_type.strip_edges().to_upper() in KNOWN_EVENT_TYPES


static func init_config(path: String = DEFAULT_ANNOUNCEMENTS_TXT_PATH, error_log_path: String = ERROR_LOG_PATH) -> Dictionary:
	if _initialized and path == _loaded_from_path:
		return {
			"ok": _load_errors.is_empty(),
			"path": _loaded_from_path,
			"rules": _rules.duplicate(true),
			"errors": _load_errors.duplicate(),
			"error_log_path": _last_error_log_path,
		}
	return load_announcements_txt(path, error_log_path)


static func reload_announcements_txt(path: String = DEFAULT_ANNOUNCEMENTS_TXT_PATH, error_log_path: String = ERROR_LOG_PATH) -> Dictionary:
	_initialized = false
	return load_announcements_txt(path, error_log_path)


static func get_loaded_path() -> String:
	if not _initialized:
		init_config()
	return _loaded_from_path


static func get_load_errors() -> Array[String]:
	if not _initialized:
		init_config()
	return _load_errors.duplicate()


static func get_all_rules() -> Dictionary:
	if not _initialized:
		init_config()
	return _rules.duplicate(true)


static func get_routing(event_type: String) -> Dictionary:
	if not _initialized:
		init_config()
	var key: String = event_type.strip_edges().to_upper()
	if _rules.has(key):
		return (_rules[key] as Dictionary).duplicate()
	return _safe_fallback_rule()


## Mode-aware display check:
## - "fortress": D_D / D_DISPLAY
## - "adventurer": A_D / A_DISPLAY
## - "arena": classic Object Testing Arena displays announcements with A_D or D_D
static func should_display_for_mode(routing: Dictionary, mode: String = "fortress") -> bool:
	var m: String = mode.strip_edges().to_lower()
	if m == "adventurer" or m == "adventure":
		return bool(routing.get("a_display", false))
	if m == "arena":
		return bool(routing.get("a_display", false)) or bool(routing.get("d_display", false))
	return bool(routing.get("d_display", false))


static func should_display(event_type: String, mode: String = "fortress") -> bool:
	return should_display_for_mode(get_routing(event_type), mode)


static func should_d_display(event_type: String) -> bool:
	return bool(get_routing(event_type).get("d_display", false))


static func should_a_display(event_type: String) -> bool:
	return bool(get_routing(event_type).get("a_display", false))


static func should_pause(event_type: String) -> bool:
	return bool(get_routing(event_type).get("pause", false))


static func should_box(event_type: String) -> bool:
	return bool(get_routing(event_type).get("box", false))


static func should_popup(event_type: String) -> bool:
	return should_box(event_type)


static func should_recenter(event_type: String) -> bool:
	return bool(get_routing(event_type).get("recenter", false))


static func should_ucr(event_type: String) -> bool:
	return bool(get_routing(event_type).get("ucr", false))


static func should_ucr_a(event_type: String) -> bool:
	return bool(get_routing(event_type).get("ucr_a", false))


static func should_alert(event_type: String) -> bool:
	return bool(get_routing(event_type).get("alert", false))


## Appends error lines to the error log file (default user://errorlog.txt).
static func write_error_log(errors: Array[String], log_path: String = ERROR_LOG_PATH) -> bool:
	if errors.is_empty() or log_path.is_empty():
		return true
	var existing: String = ""
	if FileAccess.file_exists(log_path):
		var rf: FileAccess = FileAccess.open(log_path, FileAccess.READ)
		if rf != null:
			existing = rf.get_as_text()
			rf.close()
	var wf: FileAccess = FileAccess.open(log_path, FileAccess.WRITE)
	if wf == null:
		return false
	if not existing.is_empty():
		wf.store_string(existing)
		if not existing.ends_with("\n"):
			wf.store_string("\n")
	for err in errors:
		wf.store_line(str(err))
	wf.close()
	return true


## Pure parser for classic DF 0.47.05 data/init/announcements.txt text.
## Recognizes [LABEL:option:option:...] tokens and ignores plain non-bracket comment lines.
## Exact valid options:
##   BOX / DO_MEGA, P / PAUSE, R / RECENTER,
##   A_D / A_DISPLAY, D_D / D_DISPLAY,
##   UCR / UNIT_COMBAT_REPORT, UCR_A / UNIT_COMBAT_REPORT_ALL_ACTIVE,
##   ALERT, NONE.
## Malformed lines, unknown labels, and unknown options are recorded with file and line;
## any affected known label falls back to SAFE_FALLBACK_RULE.
static func parse_announcements_txt_string(raw_text: String, source_path: String = "data/init/announcements.txt", log_push_error: bool = false) -> Dictionary:
	var rules: Dictionary = {}
	for k in KNOWN_EVENT_TYPES:
		rules[k] = _safe_fallback_rule()
	var seen_keys: Dictionary = {}
	var errors: Array[String] = []
	var fallback_labels: Array[String] = []

	var lines: PackedStringArray = raw_text.replace("\r\n", "\n").replace("\r", "\n").split("\n")
	for idx in range(lines.size()):
		var line_no: int = idx + 1
		var line: String = lines[idx]
		var trimmed: String = line.strip_edges()
		if trimmed.is_empty():
			continue

		# Check for stray closing bracket with no opening bracket on a line that looks like a broken token
		var first_open: int = line.find("[")
		var first_close: int = line.find("]")
		if first_open == -1:
			if first_close != -1:
				var msg_stray: String = "%s:%d: Malformed line (unexpected ']'): '%s'" % [source_path, line_no, trimmed]
				errors.append(msg_stray)
				if log_push_error:
					push_warning("announcements.txt parse error: %s" % msg_stray)
			continue

		# Ignore plain comment prose lines that mention "[LABEL:option:option:...]" in documentation
		# only if there is non-whitespace text before '[' AND the line does not start with '['.
		if not trimmed.begins_with("["):
			continue

		var pos: int = 0
		var n: int = line.length()
		while pos < n:
			var open_idx: int = line.find("[", pos)
			if open_idx == -1:
				# Check for trailing stray ']' after last valid token
				var stray_close: int = line.find("]", pos)
				if stray_close != -1:
					var msg_tail: String = "%s:%d: Malformed line (stray ']'): '%s'" % [source_path, line_no, trimmed]
					errors.append(msg_tail)
					if log_push_error:
						push_warning("announcements.txt parse error: %s" % msg_tail)
				break
			var close_idx: int = line.find("]", open_idx + 1)
			if close_idx == -1:
				var partial_body: String = line.substr(open_idx + 1).strip_edges()
				var partial_parts: PackedStringArray = partial_body.split(":")
				var partial_lbl: String = partial_parts[0].strip_edges().to_upper() if partial_parts.size() > 0 else ""
				var msg_unclosed: String = "%s:%d: Malformed token (missing closing ']'): '%s'" % [source_path, line_no, trimmed]
				errors.append(msg_unclosed)
				if log_push_error:
					push_warning("announcements.txt parse error: %s" % msg_unclosed)
				if is_known_label(partial_lbl):
					rules[partial_lbl] = _safe_fallback_rule()
					seen_keys[partial_lbl] = true
					if not (partial_lbl in fallback_labels):
						fallback_labels.append(partial_lbl)
				break

			var body: String = line.substr(open_idx + 1, close_idx - open_idx - 1).strip_edges()
			pos = close_idx + 1
			if body.is_empty():
				var msg_empty: String = "%s:%d: Malformed empty token '[]'" % [source_path, line_no]
				errors.append(msg_empty)
				if log_push_error:
					push_warning("announcements.txt parse error: %s" % msg_empty)
				continue

			# Reject nested '[' inside token
			if body.find("[") != -1:
				var msg_nested: String = "%s:%d: Malformed token (nested '['): '[%s]'" % [source_path, line_no, body]
				errors.append(msg_nested)
				if log_push_error:
					push_warning("announcements.txt parse error: %s" % msg_nested)
				continue

			var parts: PackedStringArray = body.split(":")
			var ev_key: String = parts[0].strip_edges().to_upper()
			if ev_key.is_empty():
				var msg_nolbl: String = "%s:%d: Malformed token (missing label): '[%s]'" % [source_path, line_no, body]
				errors.append(msg_nolbl)
				if log_push_error:
					push_warning("announcements.txt parse error: %s" % msg_nolbl)
				continue

			if not is_known_label(ev_key):
				var msg_unk_lbl: String = "%s:%d: Unknown announcement label '%s' in '[%s]'" % [source_path, line_no, ev_key, body]
				errors.append(msg_unk_lbl)
				if log_push_error:
					push_warning("announcements.txt parse error: %s" % msg_unk_lbl)
				continue

			var rule: Dictionary = _empty_rule()
			var had_bad_option: bool = false
			var saw_none: bool = false
			seen_keys[ev_key] = true

			for p_idx in range(1, parts.size()):
				var tok: String = parts[p_idx].strip_edges().to_upper()
				if tok.is_empty():
					var msg_empty_opt: String = "%s:%d: Empty option in '[%s]' for label '%s'" % [source_path, line_no, body, ev_key]
					errors.append(msg_empty_opt)
					if log_push_error:
						push_warning("announcements.txt parse error: %s" % msg_empty_opt)
					had_bad_option = true
					continue
				match tok:
					"BOX", "DO_MEGA":
						rule["box"] = true
					"P", "PAUSE":
						rule["pause"] = true
					"R", "RECENTER":
						rule["recenter"] = true
					"A_D", "A_DISPLAY":
						rule["a_display"] = true
					"D_D", "D_DISPLAY":
						rule["d_display"] = true
					"UCR", "UNIT_COMBAT_REPORT":
						rule["ucr"] = true
					"UCR_A", "UNIT_COMBAT_REPORT_ALL_ACTIVE":
						rule["ucr_a"] = true
					"ALERT":
						rule["alert"] = true
					"NONE":
						saw_none = true
					_:
						var msg_flag: String = "%s:%d: Unknown option '%s' for label '%s' in '[%s]'" % [source_path, line_no, tok, ev_key, body]
						errors.append(msg_flag)
						if log_push_error:
							push_warning("announcements.txt parse error: %s" % msg_flag)
						had_bad_option = true

			if had_bad_option:
				rules[ev_key] = _safe_fallback_rule()
				if not (ev_key in fallback_labels):
					fallback_labels.append(ev_key)
			elif saw_none:
				rules[ev_key] = _empty_rule()
			else:
				rules[ev_key] = rule

	return {
		"ok": errors.is_empty(),
		"path": source_path,
		"rules": rules,
		"seen_keys": seen_keys,
		"errors": errors,
		"fallback_labels": fallback_labels,
	}


static func load_announcements_txt(path: String = DEFAULT_ANNOUNCEMENTS_TXT_PATH, error_log_path: String = ERROR_LOG_PATH) -> Dictionary:
	_rules.clear()
	for k in KNOWN_EVENT_TYPES:
		_rules[k] = _safe_fallback_rule()
	_load_errors.clear()
	_loaded_from_path = path
	_last_error_log_path = error_log_path
	_initialized = true

	if not FileAccess.file_exists(path):
		var msg_missing: String = "%s:0: announcements.txt file not found; falling back to safe defaults." % path
		_load_errors.append(msg_missing)
		push_warning("announcements.txt parse error: %s" % msg_missing)
	else:
		var f: FileAccess = FileAccess.open(path, FileAccess.READ)
		if f == null:
			var msg_open: String = "%s:0: Could not open announcements.txt; falling back to safe defaults." % path
			_load_errors.append(msg_open)
			push_warning("announcements.txt parse error: %s" % msg_open)
		else:
			var raw_text: String = f.get_as_text()
			f.close()
			var parsed: Dictionary = parse_announcements_txt_string(raw_text, path, true)
			_rules = (parsed["rules"] as Dictionary).duplicate(true)
			for err in parsed["errors"]:
				_load_errors.append(str(err))

	if not _load_errors.is_empty() and not error_log_path.is_empty():
		write_error_log(_load_errors, error_log_path)

	return {
		"ok": _load_errors.is_empty(),
		"path": path,
		"rules": _rules.duplicate(true),
		"errors": _load_errors.duplicate(),
		"error_log_path": error_log_path,
	}
