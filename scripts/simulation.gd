class_name Simulation
extends RefCounted

## Fixed-timestep deterministic fortress simulation core.
## Completely decoupled from rendering and frame rate.
## All systems (rendering, pathfinding, fluids, temperature, jobs, inspection)
## share the single authoritative 3D SimWorld tile data model.
## Fixed tick order:
##   1) Drain queued player inputs
##   2) Creatures (needs, hazards/death, edge traffic, pathfinding, jobs, hauling)
##   3) Jobs
##   4) Fluids (including map-edge river inflow and outflow)
##   5) Temperature
##   6) Events & Calendar (including edge spawns: wildlife, migrants, caravans, invaders)

const SCHEMA_VERSION := 3
const DfStreamRng = preload("res://scripts/df_stream_rng.gd") # Prompt 1.1 live streams
const NumericLimits = preload("res://scripts/numeric_limits.gd")
const CalendarBoundaryOwner = preload("res://scripts/calendar_boundary.gd") # Prompt 14.11
const ParallelWorkOwner = preload("res://scripts/parallel_work.gd")
const UnitListPrecedenceOwner = preload("res://scripts/unit_list_precedence.gd") # Prompt 17.10
const DeadMissingExitsOwner = preload("res://scripts/dead_missing_exits.gd") # Prompt 17.11
const JobIdentityOwner = preload("res://scripts/job_identity.gd") # Prompt 18.8
const JobTerminationOwner = preload("res://scripts/job_termination_cleanup.gd") # Prompt 18.12
const JobInputRightsOwner = preload("res://scripts/job_input_rights.gd") # Prompt 18.13
const KitchenPermissionsOwner = preload("res://scripts/kitchen_permissions.gd") # Prompt 19.1
const StonePermissionsOwner = preload("res://scripts/stone_permissions.gd") # Prompt 19.2
const EconomicStoneReservationOwner = preload("res://scripts/economic_stone_reservation.gd") # Prompt 19.22
const EconomicStonePrecedenceOwner = preload("res://scripts/economic_stone_precedence.gd") # Prompt 19.33
const AnimalsScreenOwner = preload("res://scripts/animals_screen.gd") # Prompt 19.3
const EmbarkLoadoutOwner = preload("res://scripts/embark_loadout.gd") # Slice Step 1
const DelayedEffectProvenanceOwner = preload("res://scripts/delayed_effect_provenance.gd") # Prompt 14.48 live wiring
const R345Owner = preload("res://scripts/r345_pinned_constants.gd") # Discharge batch 12 R3+R4+R5
const R6Owner = preload("res://scripts/r6_pinned_constants.gd") # Discharge batch 13 R6
const R7Owner = preload("res://scripts/r7_pinned_constants.gd") # Discharge batch 14 R7
const R8Owner = preload("res://scripts/r8_pinned_constants.gd") # Discharge batch 15 R8
const R9Owner = preload("res://scripts/r9_pinned_constants.gd") # Discharge batch 16 R9
const R10Owner = preload("res://scripts/r10_pinned_constants.gd") # Discharge batch 17 R10
const R11Owner = preload("res://scripts/r11_pinned_constants.gd") # Discharge batch 18 R11
const R12Owner = preload("res://scripts/r12_pinned_constants.gd") # Discharge batch 19 R12
const R13Owner = preload("res://scripts/r13_pinned_constants.gd") # Discharge batch 20 R13
const R14Owner = preload("res://scripts/r14_pinned_constants.gd") # Discharge batch 21 R14
const R15Owner = preload("res://scripts/r15_pinned_constants.gd") # Discharge batch 22 R15
const R16Owner = preload("res://scripts/r16_pinned_constants.gd") # Discharge batch 23 R16
const R17Owner = preload("res://scripts/r17_pinned_constants.gd") # Discharge batch 24 R17
const R18Owner = preload("res://scripts/r18_pinned_constants.gd") # Discharge batch 25 R18
const R19Owner = preload("res://scripts/r19_pinned_constants.gd") # Discharge batch 26 R19
const R20Owner = preload("res://scripts/r20_pinned_constants.gd") # Discharge batch 27 R20
const EntityPositionsOwner = preload("res://scripts/entity_positions.gd") # nobles/assignments, genuine staged 2026-12-21
const ActivityTypesOwner = preload("res://scripts/activity_types.gd") # activity census, genuine staged 2026-12-21
const ArtImageTypesOwner = preload("res://scripts/art_image_types.gd") # art-image census, genuine staged 2026-12-21
const BuildingFlagsOwner = preload("res://scripts/building_flags.gd") # building-flags census, genuine staged 2026-12-21
const ConversationTypesOwner = preload("res://scripts/conversation_types.gd") # conversation census, genuine staged 2026-12-21
const CreatureFlagsOwner = preload("res://scripts/creature_flags.gd") # creature-flags census, genuine staged 2026-12-21
const EntityFlagsOwner = preload("res://scripts/entity_flags.gd") # entity-flags census, genuine staged 2026-12-21
const HistoricalFigureFlagsOwner = preload("res://scripts/historical_figure_flags.gd") # historical-figure-flags census, genuine staged 2026-12-21
const ItemFlagsOwner = preload("res://scripts/item_flags.gd") # item-flags census, genuine staged 2026-12-21
const JobFlagsOwner = preload("res://scripts/job_flags.gd") # job-flags census, genuine staged 2026-12-21
const MaterialFlagsOwner = preload("res://scripts/material_flags.gd") # material-flags census, genuine staged 2026-12-21
const PreferenceTypesOwner = preload("res://scripts/preference_types.gd") # preference-types census, genuine staged 2026-12-21
const SquadOrderTypesOwner = preload("res://scripts/squad_order_types.gd") # squad-order-types census, genuine staged 2026-12-21
const TrapComponentTypesOwner = preload("res://scripts/trap_component_types.gd") # trap-component-types census, genuine staged 2026-12-21
const UnitFlagsOwner = preload("res://scripts/unit_flags.gd") # unit-flags census, genuine staged 2026-12-21
const FlowTypesOwner = preload("res://scripts/flow_types.gd") # flow-types census, genuine staged 2026-12-21
const CrimeTypesOwner = preload("res://scripts/crime_types.gd") # crime-types census, genuine staged 2026-12-21
const BiomeTypesOwner = preload("res://scripts/biome_types.gd") # biome-types census, genuine staged 2026-12-21
const WrittenContentTypesOwner = preload("res://scripts/written_content_types.gd") # written-content-types census, genuine staged 2026-12-21
const SiteTypesOwner = preload("res://scripts/site_types.gd") # site-types census, genuine staged 2026-12-21
const LocationTypesOwner = preload("res://scripts/location_types.gd") # location-types census, genuine staged 2026-12-21
const AgreementTypesOwner = preload("res://scripts/agreement_types.gd") # agreement-types census, genuine staged 2026-12-21
const ArmorClothingTypesOwner = preload("res://scripts/armor_clothing_types.gd") # armor-clothing-types census, genuine staged 2026-12-20
const BuildingTypesOwner = preload("res://scripts/building_types.gd") # building-types census, genuine staged 2026-12-21
const MagmaSeaHellOwner = preload("res://scripts/magma_sea_hell.gd") # magma-sea-hell census, genuine staged 2026-12-21
const CavernsUndergroundOwner = preload("res://scripts/caverns_underground.gd") # caverns-underground census, genuine staged 2026-12-21
const EmbarkWagonLoadoutOwner = preload("res://scripts/embark_wagon_loadout.gd") # embark-wagon-loadout census, genuine staged 2026-12-21
const ItemTypesOwner = preload("res://scripts/item_types.gd") # item-types census, genuine staged 2026-12-21
const GemTypesOwner = preload("res://scripts/gem_types.gd") # gem-types census, genuine staged 2026-12-21
const FallingObjectOwner = preload("res://scripts/falling_object_damage.gd") # falling-object-damage, genuine staged 2026-12-21
const NeedsThoughtsOwner = preload("res://scripts/needs_thoughts_stress.gd") # needs-thoughts-stress, genuine staged 2026-12-21
const TantrumInsanityOwner = preload("res://scripts/tantrum_insanity.gd") # tantrum-insanity, genuine staged 2026-12-21
const SkillTableOwner = preload("res://scripts/skill_table.gd") # Skill Phase 1 Tier A table
## Holdings Phase 1 Tier A: interim link kinds from the existing
## world_history/territory model, named interim. Genuine field
## categories are H1-gated; a genuine kind outside these 6 is a
## schema blocker, never folded into the nearest kind.
const HOLDINGS_LINK_KINDS: Array[String] = ["direct", "vassal", "occupied", "tributary", "occupied_tributary", "economic"]
## Thresholds named only (baron 1 / count 4 / duke 9, as pinned
## in r19/r345 constants). Which kinds count toward them is
## H2-gated with no interim substitute; nothing here asserts
## eligibility.
const HOLDINGS_THRESHOLDS := {"baron": 1, "count": 4, "duke": 9}
## Calendar constants/months/date grammar owned by Prompt 14.15
## TickPhaseCalendar (1200 ticks/day exact); cited, never restated rival.
const TICKS_PER_HOUR := TickPhaseCalendar.TICKS_PER_HOUR
const HOURS_PER_DAY := TickPhaseCalendar.HOURS_PER_DAY
const DAYS_PER_MONTH := TickPhaseCalendar.DAYS_PER_MONTH
const TICKS_PER_WEEK := TickPhaseCalendar.TICKS_PER_WEEK
const MONTHS: Array[String] = TickPhaseCalendar.MONTHS

const PROFESSIONS: Array[Dictionary] = [
	{"name": "Miner"},
	{"name": "Woodcutter"},
	{"name": "Mason"},
	{"name": "Farmer"},
	{"name": "Mechanic"},
	{"name": "Jeweler"},
	{"name": "Craftsdwarf"},
	{"name": "Expedition Leader", "noble": true},
	{"name": "Dwarven Child", "child": true},
]

const FIRST_NAMES: Array[String] = [
	"Urist", "Kogan", "Doren", "Thikut", "Rith", "Mistem", "Bomrek",
	"Zefon", "Asob", "Inod", "Kadol", "Lorbam", "Meng", "Nomal", "Onul", "Stukos",
]

# Native-language compound surnames (two Dwarven roots joined, as
# genuine "Urvad Kivishardes" staged census), never English compounds
# like Ironpick/Stonebeard (audit19 remaining debt).
const SURNAMES: Array[String] = [
	"Kivishardes", "Lorbamthikut", "Bomrekdoren", "Mistemkogan",
	"Rakustvabok", "Zuntirsazir", "Akithlaltur", "Stinthadokbod",
	"Ushrirthikut", "Kadollorbam",
]

const INVADER_NAMES: Array[String] = [
	"Goblin Lasher", "Goblin Spearman", "Goblin Bowman", "Goblin Pikeman",
]

const ENGRAVING_SUBJECTS: Array[String] = [
	"A dwarf striking a vein of native gold.",
	"A towering mountain fortress under stars.",
	"A pickaxe crossed with a mason's mallet.",
	"A river winding through pine-clad cliffs.",
	"A magma forge glowing in deep obsidian.",
]

const MANDATE_ITEMS: Array[String] = [
	"rock blocks",
	"stone mugs",
	"oak beds",
	"iron shields",
	"copper short swords",
	"stone thrones",
]

const STRANGE_MOOD_KINDS: Array[String] = [
	"fey",
	"secretive",
	"possessed",
	"fell",
	"macabre",
]

const ARTIFACT_NOUNS: Array[String] = [
	"Crown",
	"Battleaxe",
	"Amulet",
	"Goblet",
	"Helm",
	"Scepter",
	"Pick",
]

const DIRS_4: Array[Vector2i] = [
	Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1),
]
# M1 Lane2 VRF-2.2-diagonal-multiplier: 8-way movement, cardinal first
# then diagonals; diagonal corner rule is DischargeProtocols.diagonal_lawful
# (both orthogonal neighbours passable, interim VRF-12.21-diagonal-corner).
const DIRS_8: Array[Vector2i] = [
	Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1),
	Vector2i(1, 1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(-1, -1),
]

var world_seed: int = 1337
var world_seed_str: String = "1337"
var worldgen_params: Dictionary = {}
var tick: int = 0
var start_year: int = 251
var fortress_name: String = "Granitehold" # translated form
var fortress_native_name: String = "Kogan Zas" # native Dwarven form (welcome screen)
var group_name: String = "The Copperbeards"
var world_name: String = "The Realm of Granite"
var adventurer_name: String = "Urist Ironpick"
var artifact_name: String = "Kogan-Ushrir, the Gleaming Crown"

var rng_world: SeededRng
var rng_creatures: SeededRng
var rng_events: SeededRng
var rng_names: SeededRng

var world: SimWorld
var creatures: Array[Dictionary] = []
var deceased_units: Array[Dictionary] = []
var items: Array[Dictionary] = []
var buildings: Array[Dictionary] = []
var jobs: Array[Dictionary] = []
var job_tombstones: Dictionary = {} # Prompt 18.8, keyed str(job_id)
var kitchen_permissions: Dictionary = {} # Prompt 19.1, keyed definition_id
var stone_permissions: Dictionary = {} # Prompt 19.2, keyed definition_id
var notes: Array[Dictionary] = []
var patrol_routes: Array[Dictionary] = []
var squads: Array[Dictionary] = []
var uniforms: Array[Dictionary] = []
var burrows: Array[Dictionary] = []
var nest_claims: Array[Dictionary] = [] # Egg Phase 1 record only; claiming behaviour gated E1
var workshop_profiles: Array[Dictionary] = [] # Profiles Phase 1 record only; UI/defaults/eligibility gated P1-P4
var holdings: Array[Dictionary] = [] # Holdings Phase 1 Tier A live store; counting/eligibility/offer/map gated H1-H5
var holdings_origin_civ_id: int = -1 # origin civ the store was seeded for; -1 = not seeded
var holdings_seeded: bool = false # seeded once from stored world_history sites; never re-seeded over live state
var offsite_origin: Dictionary = {} # Offsite Phase 1 Tier A origin record as stored; display gated O1
var offsite_neighbours: Array[Dictionary] = [] # Offsite Tier A neighbour records as stored; order/hiding gated O2/O3
var offsite_seeded: bool = false # seeded once from stored world_history civs; never re-seeded over live state
var standing_orders: Dictionary = {"keys": [], "values": {}} # Standing Phase 1 Tier A record only; rows/defaults/values gated ST1-ST5, 0 shipped toggles
var trade_depot_goods: Array[Dictionary] = [] # Trade Phase 1 Tier A depot record only; display/move/eligibility/hauling gated TR1-TR5
var eggs: Array[Dictionary] = [] # Egg Phase 1 egg records; laying gated E2/E3
var stockpile_defs: Array[Dictionary] = []
var zones: Array[Dictionary] = []
var locations: Array[Dictionary] = []
var activities: Array[Dictionary] = [] # live activity records; spontaneous generation/completion PARTIAL (activity_types.gd)
var flows: Array[Dictionary] = [] # live flow records, genuine 9-field shape; expansion/dissipation/generation PARTIAL (flow_types.gd)
var conversation_state: Dictionary = ConversationTypesOwner.make_conversation_state() # ui_advmode.conversation shape, 0 choices in fortress (conversation_types.gd)
var creature_raws: Array = CreatureFlagsOwner.sample_raws() # 5 measured civilised sample raws, full flag records; 922-raw population PARTIAL (creature_flags.gd)
var historical_entities: Array = [] # live historical-entity records, genuine type/flag shape; worldgen population not generated yet, PARTIAL (entity_flags.gd)
var entity_raws: Array = [] # live entity-raw records validated vs 73 genuine raw flags; 9-raw population not loaded yet, PARTIAL (entity_flags.gd)
var next_historical_entity_id: int = 1
var historical_figures: Array = [] # live historical-figure records, genuine flag/race/year shape; worldgen population not generated yet, PARTIAL (historical_figure_flags.gd)
var work_orders: Array[Dictionary] = []
var macros: Array[Dictionary] = []
var legends_entries: Array[Dictionary] = []
var legends_visited: Dictionary = {}

var creatures_by_id: Dictionary = {}
var items_by_id: Dictionary = {}
var buildings_by_id: Dictionary = {}
var notes_by_tile: Dictionary = {}
var patrol_routes_by_id: Dictionary = {}
var note_defaults: Dictionary = {
	"symbol": NotesRoutes.DEFAULT_SYMBOL,
	"fg": NotesRoutes.DEFAULT_FG,
	"bg": NotesRoutes.DEFAULT_BG,
}

var next_job_id: int = 1
var next_creature_id: int = 1
var next_item_id: int = 1
var next_building_id: int = 1
var next_note_id: int = 1
var next_route_id: int = 1
var next_squad_id: int = 1
var next_uniform_id: int = 1
var next_burrow_id: int = 1
var next_egg_id: int = 1
var next_zone_id: int = 1
var next_location_id: int = 1
var next_activity_id: int = 1
var next_work_order_id: int = 1
var next_macro_id: int = 1
var next_historical_figure_id: int = 1
var next_site_id: int = 1
var next_artifact_id: int = 1
var macro_playback_state: Dictionary = {} # Prompt 14.16 boundary row
var repath_count: int = 0

# Live edge traffic & river counters
var river_inflow_volume: int = 0
var river_outflow_volume: int = 0
var edge_arrivals: int = 0
var edge_departures: int = 0

var resources: Dictionary = {
	"stone": 12,
	"wood": 14,
	"iron_ore": 4,
	"gold_ore": 1,
	"coal": 3,
	"food": 30,
	"drink": 36,
}

var game_mode: String = "fortress"
## VERIFY-flagged retention limit for the in-memory `a` announcements list (Prompt 12.6).
## Oldest entries drop cleanly when exceeded; `session_gamelog` retains the full session record.
const MAX_ANNOUNCEMENT_LIST := AnnouncementPresentation.MAX_ANNOUNCEMENT_LIST

var announcements: Array[Dictionary] = []
var bottom_announcement_lines: Array[Dictionary] = []
var announcement_queue_state: Dictionary = {}
var time_controls_state: Dictionary = {} # Prompt 14 pause/caps
var calendar_boundary_state: Dictionary = {} # Prompt 14.11 exactly-once markers
var total_announcements_added: int = 0
var announcement_seq: int = 0
var _in_tick_phase: bool = false
var _tick_staged_announcements: Array[Dictionary] = []
var last_tick_committed_announcements: Array[Dictionary] = []
var _scripted_tick_bursts: Array[Dictionary] = []
var session_gamelog: Array[String] = []
var reports: Array[Dictionary] = []
var next_report_id: int = 1
var next_report_event_id: int = 1
var pending_report_flags: Dictionary = ReportsSystem.make_empty_flags()
var active_report_flags: Dictionary = ReportsSystem.make_empty_flags()
var last_report_degradation_tick: int = -1
var report_degradation_eval_count: int = 0
var report_mode_transition_discharged: Dictionary = {}
var justice_knowledge: Dictionary = _make_empty_justice_knowledge()
var justice_active: bool = false ## genuine ui.justice_active; staged false at pop 7-9 with sheriff/captain/hammerer, activation conditions PARTIAL
var unit_state_last_tick: Dictionary = {}
var adventure_hour: int = 6
var adventure_player_id: int = 0
var adventure_companion_ids: Array[int] = []
var adventure_pos: Vector3i = Vector3i(-1, -1, -1)
var adventure_combat_feed: Array[Dictionary] = []
var announcement_routing_overrides: Dictionary = {}
var mandates: Array[Dictionary] = []
var next_mandate_id: int = 1
var entity_positions_state: Dictionary = {} # group/civ positions+assignments, entity_positions.gd
var crimes: Array[Dictionary] = [] # Prompt 14.48 genuine crime records, no decay
var next_crime_id: int = 1
var written_contents: Array[Dictionary] = [] # live written-content records, genuine 14-field shape; worldgen population/writing chain PARTIAL (written_content_types.gd)
var next_written_content_id: int = 0 # genuine ids start at 0 (MusicalComposition id=0 sample)
var world_sites: Array[Dictionary] = [] # live world-site records, genuine 84-field shape; worldgen population PARTIAL (site_types.gd)
var world_locations: Array[Dictionary] = [] # live abstract-building/location records at world sites, genuine per-type field shape; worldgen population PARTIAL (location_types.gd)
var next_world_site_id: int = 1 # genuine sample ids ran 1..436 (Cave id=1, embark id=436)
var embark_site_id: int = -1 # genuine ui.site_id; the seeded PlayerFortress record
var agreements: Array[Dictionary] = [] # live agreement records, genuine 8-field shape; worldgen population/negotiation PARTIAL (agreement_types.gd)
var next_agreement_id: int = 0 # genuine fresh/sample ids start at 0
var petitions: Array[Dictionary] = []
var next_petition_id: int = 1
var known_trained_species: Dictionary = {}
const SEASON_NAMES: Array[String] = ["Spring", "Summer", "Autumn", "Winter"]

var siege_active: bool = false
var transient_state: Dictionary = {}
var last_season_idx: int = 0
var last_announced_season_key: String = ""
var embark_hemisphere: String = "north"
var embark_is_tropical: bool = false
var embark_is_evil: bool = false
var current_weather: String = "clear"
var food_warning_armed: bool = true
var caravan_arrivals_count: int = 0
# M1 migrant wave: population caps are shipped d_init pins
# ([POPULATION_CAP:200], [STRICT_POPULATION_CAP:220],
# [VISITOR_CAP:100], data/init/d_init.txt; evidence batch 241).
# Which unit classes count toward each cap stays PARTIAL
# (residents/citizens-by-petition unknown); interim census is
# alive fortress/citizen dwarves. Visitor cap is pinned only:
# visitor/petitioner behaviour is DEFERRED under M1.
var population_cap: int = 200
var strict_population_cap: int = 220
var visitor_cap: int = 100
var migrant_waves_count: int = 0
var next_migrant_wave_tick: int = 0
var last_migrant_wave_tick: int = -1
var last_migrant_wave_size: int = 0
# Interim wave size, NOT a genuine constant: genuine size is
# wealth/population scaled, exact formula unproven (PARTIAL).
const MIGRANT_WAVE_SIZE_MIN_INTERIM: int = 2
const MIGRANT_WAVE_SIZE_MAX_INTERIM: int = 7
# M1 Lane 6: live caravan records (genuine ui.caravans shape subset:
# entity/trade_state/time_remaining). Initial time_remaining is an
# interim value, NOT a genuine constant: forced genuine scene read
# 3477-3760 while Approaching, initial/max unproven (PARTIAL).
const CARAVAN_TIME_REMAINING_INTERIM: int = 36000
var caravans: Array[Dictionary] = []
var next_caravan_id: int = 1
var input_queue: Array[Dictionary] = []
var input_history: Array[Dictionary] = []
var fluid_queue: Array[int] = []
var temp_queue: Array[int] = []
var discovered_features: Dictionary = {}
var last_determinism_report: Dictionary = {}
var camera: CameraState
var varied_ground_tiles: bool = true
var job_cancel_filter: String = JobCancellationCatalogue.DEFAULT_FILTER
var forbidden_area_tiles: Dictionary = {}
var destroyed_items_log: Dictionary = {}
var total_job_cancellations: int = 0
var acceptance_scene_active: bool = false
var acceptance_table: int = 0
var acceptance_landmarks: Dictionary = {}
var acceptance_biome_data: Dictionary = {}
var verify_register_snapshot: Dictionary = {}
var verify_register_diff: Dictionary = {}


func _init(p_seed: int = 1337, p_worldgen_params: Dictionary = {}) -> void:
	reset(p_seed, p_worldgen_params)



## Follow-up 2: SimWorld params must not discard embark/world/
## origin records (holdings map needs them). Merge, world wins
## only for its own keys.
static func _merged_worldgen_params(base: Dictionary, extra: Dictionary) -> Dictionary:
	var out: Dictionary = extra.duplicate(true)
	for k in base.keys():
		out[k] = base[k]
	return out

func reset(p_seed: int, p_worldgen_params: Dictionary = {}) -> void:
	world_seed = p_seed
	world_seed_str = str(p_worldgen_params.get("world_seed_str", str(world_seed)))
	worldgen_params = p_worldgen_params.duplicate(true)
	worldgen_params["world_seed"] = world_seed
	if p_worldgen_params.has("start_year"):
		start_year = maxi(1, int(p_worldgen_params.get("start_year", start_year)))
	acceptance_scene_active = false
	acceptance_table = 0
	acceptance_biome_data.clear()
	verify_register_snapshot.clear()
	verify_register_diff.clear()
	job_cancel_filter = JobCancellationCatalogue.DEFAULT_FILTER
	forbidden_area_tiles.clear()
	destroyed_items_log.clear()
	total_job_cancellations = 0
	tick = 0
	last_season_idx = 0
	embark_hemisphere = str(p_worldgen_params.get("hemisphere", "north")).strip_edges().to_lower()
	if embark_hemisphere != "south":
		embark_hemisphere = "north"
	embark_is_tropical = bool(p_worldgen_params.get("tropical", false))
	embark_is_evil = bool(p_worldgen_params.get("evil", false))
	current_weather = "clear"
	food_warning_armed = true
	last_announced_season_key = _compute_current_season_state()["key"]
	caravan_arrivals_count = 0
	population_cap = maxi(0, int(p_worldgen_params.get("population_cap", 200)))
	strict_population_cap = maxi(0, int(p_worldgen_params.get("strict_population_cap", 220)))
	visitor_cap = maxi(0, int(p_worldgen_params.get("visitor_cap", 100)))
	migrant_waves_count = 0
	last_migrant_wave_tick = -1
	last_migrant_wave_size = 0
	# Interim seasonal schedule, NOT a genuine check moment:
	# first wave at the first season boundary (summer), then
	# seasonal with no winter wave (182.18 lead, PARTIAL).
	next_migrant_wave_tick = TickPhaseCalendar.TICKS_PER_SEASON
	caravans.clear()
	next_caravan_id = 1
	rng_world = DfStreamRng.new(world_seed, 101)
	rng_creatures = DfStreamRng.new(world_seed, 202)
	rng_events = DfStreamRng.new(world_seed, 303)
	rng_names = DfStreamRng.new(world_seed, 404)

	# Generate deterministic classic names from rng_names (honoring any embark-specified overrides)
	var gen_fort: String = NameGenerator.generate_fortress_name(rng_names)
	var gen_group: String = NameGenerator.generate_group_name(rng_names)
	var gen_world: String = NameGenerator.generate_world_name(rng_names)
	var gen_adv: String = NameGenerator.generate_dwarf_name(rng_names)
	artifact_name = NameGenerator.generate_artifact_name(rng_names)

	fortress_name = TextEntry.sanitize_for_field("fortress_name", str(p_worldgen_params.get("fortress_name", "")), gen_fort)
	fortress_native_name = TextEntry.sanitize_for_field("fortress_name", str(p_worldgen_params.get("fortress_native_name", "")), NameGenerator.generate_fortress_native_name(rng_names, fortress_name))
	if fortress_native_name.to_lower() == fortress_name.to_lower():
		fortress_native_name += " Zas"
	group_name = TextEntry.sanitize_for_field("group_name", str(p_worldgen_params.get("group_name", "")), gen_group)
	world_name = TextEntry.sanitize_for_field("world_name", str(p_worldgen_params.get("world_name", "")), gen_world)
	adventurer_name = TextEntry.sanitize_for_field("adventurer_name", str(p_worldgen_params.get("adventurer_name", "")), gen_adv)

	world = SimWorld.new(worldgen_params)
	world.world_seed = world_seed
	worldgen_params = _merged_worldgen_params(world.get_worldgen_params(), p_worldgen_params)
	var gen_info: Dictionary = world.generate(rng_world)
	world.remember_as_baseline(world_seed)
	camera = CameraState.new()
	camera.reset_for_world(world)

	creatures.clear()
	deceased_units.clear()
	items.clear()
	buildings.clear()
	jobs.clear()
	job_tombstones.clear()
	notes.clear()
	patrol_routes.clear()
	squads.clear()
	uniforms.clear()
	burrows.clear()
	nest_claims.clear()
	eggs.clear()
	workshop_profiles.clear()
	holdings.clear()
	holdings_origin_civ_id = -1
	holdings_seeded = false
	offsite_origin = {}
	offsite_neighbours.clear()
	offsite_seeded = false
	standing_orders = {"keys": [], "values": {}}
	trade_depot_goods.clear()
	stockpile_defs.clear()
	zones.clear()
	locations.clear()
	conversation_state = ConversationTypesOwner.make_conversation_state()
	creature_raws = CreatureFlagsOwner.sample_raws()
	historical_entities.clear()
	entity_raws.clear()
	next_historical_entity_id = 1
	historical_figures.clear()
	flows.clear()
	work_orders.clear()
	macros.clear()
	legends_entries.clear()
	legends_visited.clear()
	creatures_by_id.clear()
	items_by_id.clear()
	buildings_by_id.clear()
	notes_by_tile.clear()
	patrol_routes_by_id.clear()
	note_defaults = {
		"symbol": NotesRoutes.DEFAULT_SYMBOL,
		"fg": NotesRoutes.DEFAULT_FG,
		"bg": NotesRoutes.DEFAULT_BG,
	}
	announcements.clear()
	bottom_announcement_lines.clear()
	announcement_queue_state = AnnouncementPresentation.make_empty_queue_state(game_mode)
	total_announcements_added = 0
	announcement_seq = 0
	_in_tick_phase = false
	_tick_staged_announcements.clear()
	last_tick_committed_announcements.clear()
	_scripted_tick_bursts.clear()
	session_gamelog.clear()
	reports.clear()
	next_report_id = 1
	next_report_event_id = 1
	pending_report_flags = ReportsSystem.make_empty_flags()
	active_report_flags = ReportsSystem.make_empty_flags()
	last_report_degradation_tick = -1
	report_degradation_eval_count = 0
	report_mode_transition_discharged.clear()
	justice_knowledge = _make_empty_justice_knowledge()
	adventure_player_id = 0
	adventure_companion_ids.clear()
	adventure_pos = Vector3i(-1, -1, -1)
	adventure_combat_feed.clear()
	mandates.clear()
	next_mandate_id = 1
	crimes.clear()
	next_crime_id = 1
	written_contents.clear()
	next_written_content_id = 0
	world_sites.clear()
	world_locations.clear()
	agreements.clear()
	next_agreement_id = 0
	next_world_site_id = 1
	embark_site_id = -1
	petitions.clear()
	next_petition_id = 1
	known_trained_species.clear()
	siege_active = false
	input_queue.clear()
	input_history.clear()
	fluid_queue.clear()
	temp_queue.clear()
	discovered_features.clear()
	next_job_id = 1
	next_creature_id = 1
	next_item_id = 1
	next_building_id = 1
	next_note_id = 1
	next_route_id = 1
	next_squad_id = 1
	next_uniform_id = 1
	next_burrow_id = 1
	next_egg_id = 1
	next_zone_id = 1
	next_location_id = 1
	next_work_order_id = 1
	next_macro_id = 1
	next_historical_figure_id = 1
	next_site_id = 1
	next_artifact_id = 1
	macro_playback_state.clear()
	repath_count = 0
	river_inflow_volume = 0
	river_outflow_volume = 0
	edge_arrivals = 0
	edge_departures = 0
	# Slice Step 1: embark party honoured (Play Now default loadout when
	# launch supplied none). Abstract counters derive from bought food/drink;
	# genuine embark seeds no stockpiles, zones, work orders or macros.
	var embark_party: Dictionary = p_worldgen_params.get("embark_party", {})
	if embark_party.is_empty():
		embark_party = EmbarkLoadoutOwner.party_from_state({}, true)
	var party_food := 0
	var party_drink := 0
	for pit in embark_party.get("items", []):
		var pname: String = str(pit.get("name", "")).to_lower()
		if pname.contains("wine") or pname.contains("beer") or pname.contains("ale") or pname.contains("rum") or pname.contains("whiskey"):
			party_drink += int(pit.get("qty", 0))
		elif pname.contains("helmet") and not pname.contains("spawn"):
			party_food += int(pit.get("qty", 0))
		elif pname.contains("spleen") or pname.contains("fish") or pname.contains("meat") or pname.contains("cheese") or pname.contains("egg"):
			party_food += int(pit.get("qty", 0))
	resources = {
		"stone": 0,
		"wood": 0,
		"iron_ore": 0,
		"gold_ore": 0,
		"coal": 0,
		"food": party_food,
		"drink": party_drink,
	}
	if bool(p_worldgen_params.get("embark_arrival", false)):
		tick = EmbarkLoadoutOwner.ARRIVAL_TICK_OFFSET # 15 Granite

	# audit4: fresh embark has no squad, burrow or established location (genuine empty forms)
	add_uniform("Metal Armor")

	# Register any starter buildings into authoritative tile occupant lists
	var starter_blds: Array = gen_info.get("starter_buildings", [])
	for sb in starter_blds:
		spawn_building(
			str(sb["kind"]),
			str(sb["name"]),
			int(sb["material"]),
			int(sb["x"]),
			int(sb["y"]),
			int(sb["z"])
		)

	var cx: int = world.camp_x
	var cy: int = world.camp_y
	var sz: int = world.surface_z

	# Seed river inflow & outflow tiles into fluid_queue (avoid dumping thousands of static magma tiles)
	for p in world.river_inflow_tiles:
		fluid_queue.append(world.idx(p.x, p.y, p.z))
	for p in world.river_outflow_tiles:
		fluid_queue.append(world.idx(p.x, p.y, p.z))

	# Slice Step 1: real embark wagon building (3x3 at camp_x-1, camp_y-3;
	# renderer visual centres camp_x, camp_y-2) with bought items inside it.
	spawn_building("embark_wagon", "Wagon", SimWorld.M_WOOD, cx - 1, cy - 3, sz)
	for pit2 in embark_party.get("items", []):
		var iname: String = str(pit2.get("name", ""))
		var iqty: int = int(pit2.get("qty", 0))
		var ikind := "item"
		var imat: int = SimWorld.M_WOOD
		var low: String = iname.to_lower()
		if low.contains("pick") or low.contains("axe"):
			ikind = "weapon"; imat = SimWorld.M_COPPER
		elif low.contains("anvil"):
			ikind = "furniture"; imat = SimWorld.M_IRON
		elif low.contains("wine") or low.contains("beer") or low.contains("ale"):
			ikind = "drink"
		elif low.contains("seed") or low.contains("spawn") or low.contains("nuts"):
			ikind = "seeds"
		elif low.contains("spleen") or low.contains("fish") or low.contains("helmet"):
			ikind = "food"
		elif low.contains("thread") or low.contains("cloth"):
			ikind = "cloth"
		elif low.contains("bag"):
			ikind = "bag"
		elif low.contains("rope"):
			ikind = "rope"
		elif low.contains("quiver"):
			ikind = "quiver"
		for _q in iqty:
			var iextra: Dictionary = {"in_wagon": true}
			if ikind == "seeds":
				iextra["plant_species"] = _seed_species_for_name(iname)
			spawn_item(ikind, iname, imat, cx, cy - 2, sz, iextra)

	# Seven adult Peasant founders around the wagon; bought skills honoured,
	# profession title from highest bought skill (interim mapping VERIFY-208).
	var spawn_offsets: Array[Vector2i] = [
		Vector2i(-2, -2), Vector2i(2, -2), Vector2i(-2, -1), Vector2i(2, -1),
		Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, 0),
	]
	var party_dwarves: Array = embark_party.get("dwarves", [])
	var leader_idx: int = rng_creatures.next_int(0, EmbarkLoadoutOwner.FOUNDER_COUNT - 1)
	for idx_p in range(EmbarkLoadoutOwner.FOUNDER_COUNT):
		var pd: Dictionary = party_dwarves[idx_p] if idx_p < party_dwarves.size() else {}
		var pname2: String = str(pd.get("name", ""))
		if pname2.is_empty():
			pname2 = "%s %s" % [str(rng_creatures.pick(FIRST_NAMES)), str(rng_creatures.pick(SURNAMES))]
		var pskills: Dictionary = (pd.get("skills", {}) as Dictionary).duplicate(true)
		var prof_name: String = str(pd.get("prof", "Peasant"))
		if prof_name.is_empty() or prof_name == "Peasant":
			prof_name = "Peasant"
			var best_lvl := 0
			for sk in pskills.keys():
				if int(pskills[sk]) > best_lvl:
					best_lvl = int(pskills[sk])
					prof_name = str(sk)
		var off: Vector2i = spawn_offsets[idx_p % spawn_offsets.size()]
		var sx: int = clampi(cx + off.x, 1, world.width - 2)
		var sy: int = clampi(cy + off.y, 1, world.height - 2)
		var cid: int = next_creature_id
		next_creature_id += 1
		var c: Dictionary = {
			"id": cid,
			"species": "dwarf",
			"name": pname2,
			"nickname": "",
			"custom_profession": "",
			"profession": prof_name,
			"skills": pskills,
			"skill_xp": {},
			"age": rng_creatures.next_int(20, 60),
			"faction": "fortress",
			"glyph": CP437.G_SMILE_WHITE,
			"color": CP437.CYAN,
			"military": false,
			"noble": false,
			"expedition_leader": idx_p == leader_idx,
			"child": false,
			"monarch": false,
			"x": sx,
			"y": sy,
			"z": sz,
			"hp": 100,
			"hunger": rng_creatures.next_int(5, 20),
			"energy": rng_creatures.next_int(75, 100),
			"mood": rng_creatures.next_int(65, 95),
			# Stress field (VERIFY-35.17): genuine founder
			# baseline stresses 0 to 296, witness 286;
			# default 0, below distress threshold 10000.
			# Accumulation: witnessed citizen death only,
			# measured jumps/windows, PARTIAL internals.
			"stress": 0,
			"stress_pending": 0,
			# Need/emotion records (needs-thoughts-stress):
			# 18-22 needs like genuine, 0 emotions fresh;
			# facet-driven selection not modelled, PARTIAL.
			"needs": NeedsThoughtsOwner.generate_needs(cid),
			"emotions": [],
			"founder": true,
			"state": "Idle",
			"ai_mode": "worker",
			"stay_ticks": 0,
			"exit_target": [],
			"job_id": 0,
			"carrying_item_id": 0,
			"move_cd": rng_creatures.next_int(0, 2),
			"work_prog": 0,
			"path": [],
			"path_rev": 0,
		}
		for sk in ConversationTypesOwner.empty_social_fields():
			c[sk] = []
		ensure_breakdown_fields(c)
		c["color"] = CreatureTable.resolve_dwarf_profession_color(c, false)
		_sync_unit_flags(c)
		creatures.append(c)
		creatures_by_id[cid] = c
		world.add_creature_occupant(sx, sy, sz, cid)

	# Bought animals exactly as prepared (Play Now default set otherwise).
	var animal_offsets: Array[Vector2i] = [
		Vector2i(-3, -2), Vector2i(3, -2), Vector2i(-3, 1), Vector2i(3, 1),
		Vector2i(-3, 0), Vector2i(3, 0), Vector2i(-2, 2), Vector2i(2, 2),
	]
	var a_idx := 0
	for pan in embark_party.get("animals", []):
		var aname: String = str(pan.get("name", ""))
		var aqty2: int = int(pan.get("qty", 0))
		var species: String = aname.split(",")[0].strip_edges().to_lower()
		var young := false
		for yw in ["foal", "calf", "puppy", "kitten"]:
			if species.contains(yw):
				young = true
				species = species.replace(" " + yw, "").strip_edges()
		if species.contains("dog"):
			species = "dog"
		var disp: String = species.capitalize()
		for _aq in aqty2:
			var aoff: Vector2i = animal_offsets[a_idx % animal_offsets.size()]
			a_idx += 1
			var ax: int = clampi(cx + aoff.x, 1, world.width - 2)
			var ay: int = clampi(cy + aoff.y, 1, world.height - 2)
			spawn_creature(species, disp, "Animal", "fortress", "livestock",
				Vector3i(ax, ay, sz),
				{"tame": true, "state": "Grazing", "nickname": "", "young": young})

	# Entity positions/assignments: genuine embark fills exactly
	# one group assignment (expedition leader); monarch is the
	# offsite civ incumbent. See entity_positions.gd.
	var leader_cid := -1
	for c in creatures:
		if bool(c.get("expedition_leader", false)):
			leader_cid = int(c["id"])
			c["noble"] = true
			c["noble_title"] = "Expedition Leader"
			break
	entity_positions_state = EntityPositionsOwner.make_state(
		leader_cid, "King Thob Hammerdeep")

	# Holdings Tier A: seed the live store once, only from a
	# stored world_history record already in the launch params
	# (no history is generated here and no site is invented).
	_seed_holdings_from_params(p_worldgen_params)
	_seed_offsite_from_params(p_worldgen_params)

	# World-site store: the embark fort is a genuine
	# PlayerFortress site record (site_types.gd). No other
	# world site is invented here -- the genuine 436-site
	# worldgen population is not generated yet, PARTIAL.
	# pos comes from embark region coordinates when the
	# launch supplied them, else -1,-1; entity_links stay
	# empty against the genuine embark 2 (link record shape
	# unmeasured).
	var embark_site: Dictionary = p_worldgen_params.get(
		"embark_site", {}) if p_worldgen_params.get(
		"embark_site") is Dictionary else {}
	var embark_rec := record_world_site("PlayerFortress",
		fortress_native_name,
		int(embark_site.get("reg_x", -1)),
		int(embark_site.get("reg_y", -1)), -1, -1, start_year)
	if not embark_rec.is_empty():
		embark_site_id = int(embark_rec["id"])

	sync_legends()

	# Reset startup dirty flags after seeding
	world.consume_dirty_render()
	world.consume_dirty_path()

	# Embark arrival announcement existence/wording/routing is VERIFY against 0.47.05;
	# emit no embark arrival announcement and seed no a-log entries until verified.


func _seed_legends_entries() -> void:
	sync_legends()


## Rebuilds Legends entries directly from live authoritative entity names so Legends
## always agrees with menus, announcements, and save/load. Dwarves always retain their
## real historical name in Legends (nicknames do not replace real names in Legends).
func sync_legends() -> void:
	legends_entries.clear()
	var leader_name: String = "Urist Ironpick"
	var leader_prof: String = "Expedition Leader"
	for c in creatures:
		if bool(c.get("noble", false)):
			leader_name = str(c["name"])
			leader_prof = str(c["profession"])
			break

	legends_entries.append({
		"id": "world_realm",
		"title": "%s (World)" % world_name,
		"kind": "world",
		"summary": "Seed %s. Home to the fortress %s and the expedition %s." % [world_seed_str, fortress_name, group_name],
		"figures": [
			{"name": leader_name, "species": "dwarf", "faction": "fortress", "profession": leader_prof, "noble": true},
			{"name": adventurer_name, "species": "dwarf", "faction": "fortress", "profession": "Adventurer"},
		],
	})
	legends_entries.append({
		"id": "site_fortress",
		"title": "%s (Fortress Site)" % fortress_name,
		"kind": "site",
		"summary": "Founded in Year %d by %s in %s." % [start_year, group_name, world_name],
		"figures": [
			{"name": leader_name, "species": "dwarf", "faction": "fortress", "profession": leader_prof, "noble": true},
			{"name": "King Thob Hammerdeep", "species": "dwarf", "faction": "fortress", "profession": "Monarch", "monarch": true},
		],
	})
	legends_entries.append({
		"id": "group_fortress",
		"title": "%s (Fortress Group)" % group_name,
		"kind": "entity",
		"summary": "The founding dwarven group of %s." % fortress_name,
		"figures": [
			{"name": leader_name, "species": "dwarf", "faction": "fortress", "profession": leader_prof, "noble": true},
		],
	})
	legends_entries.append({
		"id": "fig_leader",
		"title": "%s (%s)" % [leader_name, leader_prof],
		"kind": "figure",
		"summary": "Led %s to strike the earth at %s." % [group_name, fortress_name],
		"figures": [
			{"name": leader_name, "species": "dwarf", "faction": "fortress", "profession": leader_prof, "noble": true},
		],
	})
	legends_entries.append({
		"id": "fig_adventurer",
		"title": "%s (Adventurer)" % adventurer_name,
		"kind": "figure",
		"summary": "Wandering hero recorded in the annals of %s." % world_name,
		"figures": [
			{"name": adventurer_name, "species": "dwarf", "faction": "fortress", "profession": "Adventurer"},
		],
	})
	for sq in squads:
		legends_entries.append({
			"id": "squad_%d" % int(sq["id"]),
			"title": "%s (Military Squad)" % str(sq["name"]),
			"kind": "entity",
			"summary": "Militia squad serving %s at %s." % [group_name, fortress_name],
			"figures": [
				{"name": leader_name, "species": "dwarf", "faction": "fortress", "profession": leader_prof, "noble": true},
			],
		})
	for loc in locations:
		legends_entries.append({
			"id": "loc_%d" % int(loc["id"]),
			"title": "%s (%s)" % [str(loc["name"]), str(loc.get("kind", "Location"))],
			"kind": "site",
			"summary": "A %s established within %s." % [str(loc.get("kind", "Location")).to_lower(), fortress_name],
			"figures": [],
		})
	legends_entries.append({
		"id": "fig_goblin_raider",
		"title": "Stodir Darkfang (Goblin Lasher)",
		"kind": "figure",
		"summary": "Hostile raider prowling the border valleys near %s." % fortress_name,
		"figures": [
			{"name": "Stodir Darkfang", "species": "goblin", "faction": "invader", "profession": "Invader", "hostile": true},
		],
	})
	legends_entries.append({
		"id": "art_adamantine_crown",
		"title": artifact_name,
		"kind": "artifact",
		"summary": "A legendary artifact forged of raw adamantine in the Mountainhomes.",
		"figures": [
			{"name": "King Thob Hammerdeep", "species": "dwarf", "faction": "fortress", "profession": "Monarch", "monarch": true},
		],
	})


# --- Single-Source-of-Truth Naming & Entity Helpers ---

func set_fortress_name(raw: String) -> String:
	fortress_name = TextEntry.sanitize_for_field("fortress_name", raw, fortress_name)
	sync_legends()
	return fortress_name


func set_group_name(raw: String) -> String:
	group_name = TextEntry.sanitize_for_field("group_name", raw, group_name)
	sync_legends()
	return group_name


func set_world_name(raw: String) -> String:
	world_name = TextEntry.sanitize_for_field("world_name", raw, world_name)
	sync_legends()
	return world_name


func set_adventurer_name(raw: String) -> String:
	adventurer_name = TextEntry.sanitize_for_field("adventurer_name", raw, adventurer_name)
	sync_legends()
	return adventurer_name


func set_creature_nickname(cid: int, raw: String) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var fid: String = "dwarf_nickname" if str(c.get("species", "")) == "dwarf" else "animal_name"
	c["nickname"] = TextEntry.sanitize_for_field(fid, raw, str(c.get("nickname", "")))
	return c


func set_creature_custom_profession(cid: int, raw: String) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	c["custom_profession"] = TextEntry.sanitize_for_field("custom_profession", raw, str(c.get("custom_profession", "")))
	return c


func rename_building(bid: int, raw: String) -> Dictionary:
	var b: Dictionary = get_building_by_id(bid)
	if b.is_empty():
		return {}
	var cleaned: String = TextEntry.sanitize_for_field("building_name", raw, "")
	b["custom_name"] = cleaned
	if not cleaned.is_empty():
		b["name"] = cleaned
	elif not str(b.get("base_name", "")).is_empty():
		b["name"] = str(b["base_name"])
	return b


func add_squad(p_name: String = "") -> Dictionary:
	var sid: int = next_squad_id
	next_squad_id += 1
	var gen: String = NameGenerator.generate_squad_name(rng_names)
	var final_name: String = TextEntry.sanitize_for_field("squad_name", p_name, gen)
	var sq: Dictionary = {"id": sid, "name": final_name, "uniform_id": 1, "positions": _empty_squad_positions(), "orders": [], "schedule": []}
	squads.append(sq)
	sync_legends()
	return sq


func rename_squad(squad_id: int, raw: String) -> Dictionary:
	for sq in squads:
		if int(sq["id"]) == squad_id:
			sq["name"] = TextEntry.sanitize_for_field("squad_name", raw, str(sq["name"]))
			sync_legends()
			return sq
	return {}


## Squad Phase 1 identity/membership. Positions are the single source
## of truth: exactly 10 per squad, creature_id 0 means vacant.
## Uniforms/equipment/schedules/alerts/orders/training are out of scope.
const SQUAD_POSITION_COUNT: int = 10

func _empty_squad_positions() -> Array:
	var out: Array = []
	for i in range(SQUAD_POSITION_COUNT):
		out.append({"index": i, "creature_id": 0})
	return out

func get_squad(squad_id: int) -> Dictionary:
	for sq in squads:
		if int(sq.get("id", 0)) == squad_id:
			return sq
	return {}

func is_squad_candidate(c: Dictionary) -> bool:
	return not c.is_empty() and str(c.get("species", "")) == "dwarf" \
		and str(c.get("faction", "")) == "fortress" \
		and not bool(c.get("child", false)) and not bool(c.get("monarch", false)) \
		and int(c.get("hp", 100)) > 0 and bool(c.get("alive", true))

func normalize_squads() -> void:
	var seen: Dictionary = {}
	for sq in squads:
		if not sq.has("uniform_id"):
			sq["uniform_id"] = 1
		if not sq.get("orders") is Array:
			sq["orders"] = []
		if not sq.get("schedule") is Array:
			sq["schedule"] = []
		var raw: Array = sq.get("positions", []) if sq.get("positions") is Array else []
		var fixed: Array = _empty_squad_positions()
		for i in range(mini(raw.size(), SQUAD_POSITION_COUNT)):
			var cid: int = 0
			if raw[i] is Dictionary:
				cid = int((raw[i] as Dictionary).get("creature_id", 0))
			elif raw[i] is int or raw[i] is float:
				cid = int(raw[i])
			if cid > 0 and not seen.has(cid):
				var c: Dictionary = get_creature_by_id(cid)
				if is_squad_candidate(c):
					seen[cid] = true
					fixed[i]["creature_id"] = cid
					c["military"] = true
					c["squad_id"] = int(sq.get("id", 0))
		sq["positions"] = fixed
	for c in creatures:
		var cid2: int = int(c.get("id", 0))
		if bool(c.get("military", false)) and not seen.has(cid2):
			c["military"] = false
			c["squad_id"] = 0

func squad_member_count(squad_id: int) -> int:
	normalize_squads()
	var sq: Dictionary = get_squad(squad_id)
	if sq.is_empty():
		return 0
	var n: int = 0
	for pos in sq["positions"]:
		if int(pos.get("creature_id", 0)) > 0:
			n += 1
	return n

func total_squad_members() -> int:
	normalize_squads()
	var n: int = 0
	for sq in squads:
		for pos in sq["positions"]:
			if int(pos.get("creature_id", 0)) > 0:
				n += 1
	return n

func squad_of_creature(creature_id: int) -> Dictionary:
	normalize_squads()
	for sq in squads:
		for pos in sq["positions"]:
			if int(pos.get("creature_id", 0)) == creature_id and creature_id > 0:
				return {"squad_id": int(sq["id"]), "position_index": int(pos["index"])}
	return {}

func squad_candidates() -> Array:
	normalize_squads()
	var out: Array = []
	for c in creatures:
		if is_squad_candidate(c) and squad_of_creature(int(c["id"])).is_empty():
			out.append(c)
	return out

func assign_squad_position(squad_id: int, position_index: int, creature_id: int) -> Dictionary:
	normalize_squads()
	var sq: Dictionary = get_squad(squad_id)
	if sq.is_empty():
		return {"ok": false, "reason": "no_squad"}
	if position_index < 0 or position_index >= SQUAD_POSITION_COUNT:
		return {"ok": false, "reason": "bad_position"}
	var c: Dictionary = get_creature_by_id(creature_id)
	if not is_squad_candidate(c):
		return {"ok": false, "reason": "ineligible"}
	if not squad_of_creature(creature_id).is_empty():
		return {"ok": false, "reason": "duplicate"}
	var pos: Dictionary = sq["positions"][position_index]
	if int(pos.get("creature_id", 0)) > 0:
		return {"ok": false, "reason": "occupied"}
	pos["creature_id"] = creature_id
	c["military"] = true
	c["squad_id"] = squad_id
	sync_legends()
	return {"ok": true, "reason": "", "squad_id": squad_id, "position_index": position_index, "creature_id": creature_id}

func unassign_squad_position(squad_id: int, position_index: int) -> Dictionary:
	normalize_squads()
	var sq: Dictionary = get_squad(squad_id)
	if sq.is_empty():
		return {"ok": false, "reason": "no_squad"}
	if position_index < 0 or position_index >= SQUAD_POSITION_COUNT:
		return {"ok": false, "reason": "bad_position"}
	var pos: Dictionary = sq["positions"][position_index]
	var cid: int = int(pos.get("creature_id", 0))
	if cid <= 0:
		return {"ok": false, "reason": "vacant"}
	pos["creature_id"] = 0
	var c: Dictionary = get_creature_by_id(cid)
	if not c.is_empty():
		c["military"] = false
		c["squad_id"] = 0
	sync_legends()
	return {"ok": true, "reason": "", "creature_id": cid}

func _vacate_squad_creature(creature_id: int) -> int:
	var cleared: int = 0
	for sq in squads:
		var raw: Array = sq.get("positions", []) if sq.get("positions") is Array else []
		for pos in raw:
			if pos is Dictionary and int(pos.get("creature_id", 0)) == creature_id:
				pos["creature_id"] = 0
				cleared += 1
	return cleared

func disband_squad(squad_id: int) -> Dictionary:
	normalize_squads()
	for i in range(squads.size()):
		if int(squads[i].get("id", 0)) == squad_id:
			var sq: Dictionary = squads[i]
			for pos in sq["positions"]:
				var cid: int = int(pos.get("creature_id", 0))
				var c: Dictionary = get_creature_by_id(cid)
				if not c.is_empty():
					c["military"] = false
					c["squad_id"] = 0
			squads.remove_at(i)
			sync_legends()
			return {"ok": true, "reason": "", "squad": sq}
	return {"ok": false, "reason": "no_squad"}


## Stage 1 squad order record (squad_order_types.gd: genuine
## 12-key squad_order_type surface, 15 subclass field
## surfaces) on a squad, the OSDF counterpart of a genuine
## squad.orders entry. Returns the staged record, or {} for
## an unknown squad, unknown order type or a field outside
## the subclass surface, so a bad staging stages nothing.
## Orders are held, not executed yet: a MOVE order does not
## move its squad, and schedules/alerts are not simulated
## -- PARTIAL, named in squad_order_types.gd.
func add_squad_order(squad_id: int, type_name: String,
		fields: Dictionary = {}) -> Dictionary:
	normalize_squads()
	var sq: Dictionary = get_squad(squad_id)
	if sq.is_empty():
		return {}
	var order: Dictionary = SquadOrderTypesOwner.make_order(
		type_name, fields,
		start_year + tick / TickPhaseCalendar.TICKS_PER_YEAR,
		tick % TickPhaseCalendar.TICKS_PER_YEAR)
	if order.is_empty():
		return {}
	(sq["orders"] as Array).append(order)
	return order


func squad_orders(squad_id: int) -> Array:
	normalize_squads()
	var sq: Dictionary = get_squad(squad_id)
	if sq.is_empty() or not sq.get("orders") is Array:
		return []
	return (sq["orders"] as Array).duplicate(true)


## Live squad-order census in the genuine readback shape
## (squad_order_types.gd census()) over the squads OSDF
## actually holds. Every OSDF squad is a fort squad; the
## recorded genuine 63 world squads stay labelled in the
## owner and are never presented as this census.
func squad_order_census() -> Dictionary:
	normalize_squads()
	var out: Dictionary = SquadOrderTypesOwner.census(squads)
	out["fort_squads"] = squads.size()
	return out


## Egg Phase 1 record/save-shape only. Genuine evidence E1-E5 was
## absent from the pinned root/shared exchange at execution, so
## claiming trigger/competition/release (E1), laying timing (E2),
## clutch size (E3), tending (E4) and contents UI (E5) are NOT
## implemented here and no genuine numbers/screens are invented.
## nest_claims is the single source of truth for claim/contents;
## eggs is the single source of truth for egg records. Forbidden
## uses -1 = genuine default not yet pinned, 0/1 once evidence pins
## it. Fertilisation/incubation/freshness fields are inert defaults.
func normalize_nest_claims() -> void:
	var clean_eggs: Array[Dictionary] = []
	var seen_egg: Dictionary = {}
	for e in eggs:
		if not (e is Dictionary):
			continue
		var eid: int = int(e.get("id", 0))
		if eid <= 0 or seen_egg.has(eid):
			continue
		seen_egg[eid] = true
		clean_eggs.append({
			"id": eid,
			"item_id": int(e.get("item_id", 0)),
			"species": str(e.get("species", "")),
			"nest_building_id": int(e.get("nest_building_id", 0)),
			"forbidden": clampi(int(e.get("forbidden", -1)), -1, 1),
			"laid_tick": int(e.get("laid_tick", -1)),
			"fertilised": bool(e.get("fertilised", false)),
			"incubation_progress": int(e.get("incubation_progress", 0)),
			"freshness": int(e.get("freshness", -1)),
		})
	eggs = clean_eggs
	var clean_claims: Array[Dictionary] = []
	var seen_box: Dictionary = {}
	for cl in nest_claims:
		if not (cl is Dictionary):
			continue
		var bid: int = int(cl.get("building_id", 0))
		if bid <= 0 or seen_box.has(bid):
			continue
		var b: Dictionary = get_building_by_id(bid)
		var removed: bool = bool(cl.get("removed", false))
		if b.is_empty() and not removed:
			continue # corrupt/stale claim with no building: drop, invent nothing
		if not b.is_empty() and str(b.get("kind", "")) != "nest_box":
			continue
		seen_box[bid] = true
		var claimer: int = int(cl.get("claimer_creature_id", 0))
		if claimer > 0 and get_creature_by_id(claimer).is_empty():
			claimer = 0 # no stale claimer reference survives normalization
		var egg_ids: Array = []
		var raw_ids: Array = cl.get("egg_ids", []) if cl.get("egg_ids") is Array else []
		for rid in raw_ids:
			var reid: int = int(rid)
			if seen_egg.has(reid) and not egg_ids.has(reid):
				for e2 in eggs:
					if int(e2["id"]) == reid and int(e2["nest_building_id"]) == bid:
						egg_ids.append(reid)
		for e3 in eggs:
			if int(e3["nest_building_id"]) == bid and not egg_ids.has(int(e3["id"])):
				egg_ids.append(int(e3["id"]))
		clean_claims.append({
			"building_id": bid,
			"claimer_creature_id": claimer,
			"claim_state": "removed" if removed else ("claimed" if claimer > 0 else "unclaimed"),
			"egg_ids": egg_ids,
			"accessible": bool(cl.get("accessible", true)) and not removed,
			"removed": removed,
		})
	nest_claims = clean_claims
	for b2 in buildings:
		if str(b2.get("kind", "")) == "nest_box" and not seen_box.has(int(b2.get("id", 0))):
			nest_claims.append({
				"building_id": int(b2["id"]),
				"claimer_creature_id": 0,
				"claim_state": "unclaimed",
				"egg_ids": [],
				"accessible": true,
				"removed": false,
			})

func ensure_nest_claim(building_id: int) -> Dictionary:
	var b: Dictionary = get_building_by_id(building_id)
	if b.is_empty() or str(b.get("kind", "")) != "nest_box":
		return {}
	normalize_nest_claims()
	return get_nest_claim(building_id)

func get_nest_claim(building_id: int) -> Dictionary:
	for cl in nest_claims:
		if int(cl.get("building_id", 0)) == building_id:
			return cl
	return {}

func get_egg_record(egg_id: int) -> Dictionary:
	for e in eggs:
		if int(e.get("id", 0)) == egg_id:
			return e
	return {}

func nest_contents_count(building_id: int) -> int:
	var cl: Dictionary = get_nest_claim(building_id)
	if cl.is_empty():
		return 0
	return (cl.get("egg_ids", []) as Array).size()

## Record creation for a future evidence-pinned laying step. This is
## not laying behaviour: nothing calls it from the tick loop, and it
## pins no timing, clutch size, species, or forbidden default.
func register_egg_record(species: String, nest_building_id: int, laid_tick: int = -1) -> Dictionary:
	var b: Dictionary = get_building_by_id(nest_building_id)
	if b.is_empty() or str(b.get("kind", "")) != "nest_box" or species.strip_edges().is_empty():
		return {"ok": false, "reason": "bad_nest_or_species"}
	ensure_nest_claim(nest_building_id)
	var eid: int = next_egg_id
	next_egg_id += 1
	var item: Dictionary = spawn_item("egg", "egg", SimWorld.M_LIMESTONE,
		int(b["x"]), int(b["y"]), int(b["z"]),
		{"egg_record_id": eid, "species": species, "nest_building_id": nest_building_id})
	var rec: Dictionary = {
		"id": eid,
		"item_id": int(item["id"]),
		"species": species,
		"nest_building_id": nest_building_id,
		"forbidden": -1,
		"laid_tick": laid_tick,
		"fertilised": false,
		"incubation_progress": 0,
		"freshness": -1,
	}
	eggs.append(rec)
	normalize_nest_claims()
	return {"ok": true, "reason": "", "egg": get_egg_record(eid)}


## Profiles Phase 1 record/save-shape only. Genuine evidence P1-P4
## was absent from the pinned root/shared exchange at execution
## (supplier nordicnode009@gmail.com, 0 of 4 discharged), so the
## P screen (P1), empty-list/default semantics (P2), skill-range
## entry/limits/inclusivity/read-skill (P3) and eligibility/job
## fate (P4) are NOT implemented here and no genuine strings,
## defaults, or screens are invented. workshop_profiles is the
## single source of truth for the stored restriction record:
## building_id, allowed_worker_ids, minimum_skill, maximum_skill.
## Empty allowed list and -1 bounds are PROVISIONAL stored
## representations pending P2/P3, asserted only as round-trip
## shape, never as genuine defaults. Setting a profile stores
## values only; job eligibility does not read it yet (P2-P4).
func normalize_workshop_profiles() -> void:
	var clean: Array[Dictionary] = []
	var seen: Dictionary = {}
	for pr in workshop_profiles:
		if not (pr is Dictionary):
			continue
		var bid: int = int(pr.get("building_id", 0))
		if bid <= 0 or seen.has(bid):
			continue
		var b: Dictionary = get_building_by_id(bid)
		if b.is_empty() or str(b.get("kind", "")) != "workshop":
			continue # corrupt/stale/non-workshop record: drop, invent nothing
		seen[bid] = true
		var allowed: Array = []
		var raw: Array = pr.get("allowed_worker_ids", []) if pr.get("allowed_worker_ids") is Array else []
		for rid in raw:
			var cid: int = int(rid)
			if cid > 0 and not allowed.has(cid):
				allowed.append(cid)
		var mn: int = int(pr.get("minimum_skill", -1))
		var mx: int = int(pr.get("maximum_skill", -1))
		if mn < -1:
			mn = -1
		if mx < -1:
			mx = -1
		clean.append({
			"building_id": bid,
			"allowed_worker_ids": allowed,
			"minimum_skill": mn,
			"maximum_skill": mx,
		})
	workshop_profiles = clean
	for b2 in buildings:
		if str(b2.get("kind", "")) == "workshop" and not seen.has(int(b2.get("id", 0))):
			workshop_profiles.append({
				"building_id": int(b2["id"]),
				"allowed_worker_ids": [],
				"minimum_skill": -1,
				"maximum_skill": -1,
			})

## Skill Phase 1 Tier A record/table/save-shape only. Genuine
## evidence S1-S4 was absent from the pinned root/shared
## exchange at execution (supplier nordicnode009@gmail.com,
## 0 of 4 discharged), so XP award/rates/classes (S1), cancel
## handling (S2), skill screen strings/sort/empty/child/
## threshold states and fabricated renderer lines (S3),
## level-up presentation (S4), rust, decay, thresholds and
## labour effects are NOT implemented here and no genuine
## rate, string, or screen is invented. gain_skill_xp keeps
## 0 live callers; jobs award no XP in this slice. The table
## (skill_table.gd) is embark 19 + 4 job IDs = 23 entries,
## no 138-skill entry invented. Normalization guarantees
## every creature has skills and skill_xp Dictionaries:
## missing fields default to empty Dictionaries, unknown
## keys are preserved, no skill entry is invented, Array
## legacy skills convert by name (dictionary entries keep
## their level exact; bare string entries get PROVISIONAL
## level 0, genuine meaning S3-gated), wrong-type fields
## default empty, non-numeric XP values are dropped and
## numeric XP values are stored as ints.
func normalize_skill_records() -> void:
	for c in creatures:
		normalize_creature_skills(c)

static func normalize_creature_skills(c: Dictionary) -> void:
	var skills: Dictionary = {}
	var raw_skills: Variant = c.get("skills", null)
	if raw_skills is Dictionary:
		for k in (raw_skills as Dictionary).keys():
			skills[k] = (raw_skills as Dictionary)[k]
	elif raw_skills is Array:
		for entry in (raw_skills as Array):
			if entry is Dictionary:
				var nm: String = str((entry as Dictionary).get("name", (entry as Dictionary).get("skill", "")))
				if not nm.is_empty():
					skills[nm] = int((entry as Dictionary).get("level", 0))
			elif entry is String and not (entry as String).is_empty():
				if not skills.has(entry):
					skills[entry] = 0 # provisional, S3-gated meaning
	c["skills"] = skills
	var xp: Dictionary = {}
	var raw_xp: Variant = c.get("skill_xp", null)
	if raw_xp is Dictionary:
		for k in (raw_xp as Dictionary).keys():
			var v: Variant = (raw_xp as Dictionary)[k]
			if v is int or v is float:
				xp[k] = int(v)
	c["skill_xp"] = xp

## Record-truth data only, no screen strings: stored skill
## entries sorted level-descending then name, with stored XP
## (0 where no XP entry exists). Fabricated entries are
## never added. Genuine screen form/sort is S3-gated; this
## ordering is internal record truth, not a genuine claim.
static func skill_record_entries(c: Dictionary) -> Array:
	var probe: Dictionary = c.duplicate(true)
	normalize_creature_skills(probe)
	var out: Array = []
	for k in (probe["skills"] as Dictionary).keys():
		var lvl_v: Variant = (probe["skills"] as Dictionary)[k]
		out.append({
			"skill": str(k),
			"level": int(lvl_v) if (lvl_v is int or lvl_v is float) else 0,
			"xp": int((probe["skill_xp"] as Dictionary).get(k, 0)),
		})
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if int(a["level"]) != int(b["level"]):
			return int(a["level"]) > int(b["level"])
		return str(a["skill"]) < str(b["skill"]))
	return out

func ensure_workshop_profile(building_id: int) -> Dictionary:
	var b: Dictionary = get_building_by_id(building_id)
	if b.is_empty() or str(b.get("kind", "")) != "workshop":
		return {}
	normalize_workshop_profiles()
	return get_workshop_profile(building_id)

func get_workshop_profile(building_id: int) -> Dictionary:
	for pr in workshop_profiles:
		if int(pr.get("building_id", 0)) == building_id:
			return pr
	return {}

## Storage only (tightening/loosening the stored record). This
## does not change job eligibility, queued jobs, or announcements;
## that behaviour is gated on P2-P4/draft items 5-6. Bounds are
## stored as entered (minimum above maximum included); genuine
## rejection/clamping is P3-gated and not invented here.
func set_workshop_profile(building_id: int, allowed_worker_ids: Array, minimum_skill: int = -1, maximum_skill: int = -1) -> Dictionary:
	var b: Dictionary = get_building_by_id(building_id)
	if b.is_empty() or str(b.get("kind", "")) != "workshop":
		return {"ok": false, "reason": "bad_workshop"}
	ensure_workshop_profile(building_id)
	var pr: Dictionary = get_workshop_profile(building_id)
	pr["allowed_worker_ids"] = allowed_worker_ids.duplicate()
	pr["minimum_skill"] = minimum_skill
	pr["maximum_skill"] = maximum_skill
	normalize_workshop_profiles()
	return {"ok": true, "reason": "", "profile": get_workshop_profile(building_id)}


## Holdings Phase 1 Tier A store/save-shape only. Genuine
## evidence H1-H5 was absent from the pinned root/shared
## exchange at execution (supplier nordicnode009@gmail.com,
## 0 of 5 discharged), so genuine fields/categories (H1),
## counting rule (H2, no interim substitute), population/
## wealth gates (H3), liaison offer/trigger text and keys
## (H4) and holdings map/legend display (H5) are NOT
## implemented here and no genuine rule, string, or screen
## is invented. holdings is the single source of truth for
## the stored record: site_id, site_name, owner_civ,
## controller_civ, link_kind (6 interim kinds), population,
## capital, fortress_site. Counts by kind are a pure
## derivation of the store; which kinds count toward the
## named thresholds 1/4/9 is not asserted. The renderer is
## not edited in this slice; holdings_display_counts() is
## the store-truth data a future H5-pinned display must read.
func normalize_holdings() -> void:
	var clean: Array[Dictionary] = []
	var seen: Dictionary = {}
	for h in holdings:
		if not (h is Dictionary):
			continue
		var sid: int = int(h.get("site_id", 0))
		if sid <= 0 or seen.has(sid):
			continue # duplicate/invalid site id: first wins, no double count
		if not h.has("owner_civ") or int(h.get("owner_civ", -1)) < 0:
			continue # missing owner civ: drop, invent nothing
		var kind: String = str(h.get("link_kind", ""))
		if not HOLDINGS_LINK_KINDS.has(kind):
			continue # unknown kind: dropped; genuine schema is H1-gated
		seen[sid] = true
		var owner: int = int(h["owner_civ"])
		var controller: int = int(h.get("controller_civ", owner))
		if controller < 0:
			controller = owner
		clean.append({
			"site_id": sid,
			"site_name": str(h.get("site_name", "")),
			"owner_civ": owner,
			"controller_civ": controller,
			"link_kind": kind,
			"population": maxi(0, int(h.get("population", 0))),
			"capital": bool(h.get("capital", false)),
			"fortress_site": bool(h.get("fortress_site", false)),
		})
	clean.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a["site_id"]) < int(b["site_id"]))
	holdings = clean

## Seed the store once from world_history-shaped sites
## ({sites: [{name, owner_civ, controller_civ, link,
## population, capital, x, y}, ...]}). A site enters the
## store when the origin civ owns or controls it (occupied
## sites are owned by another civ and controlled by the
## origin). Tributary with controller != owner is stored
## as occupied_tributary, mirroring the territory model.
## Unknown link kinds are skipped and counted, never folded.
## Returns counts by kind plus skipped_unknown.
func seed_holdings_from_history(history: Dictionary, origin_civ_id: int, fortress_site_name: String = "", fortress_reg_x: int = -9999, fortress_reg_y: int = -9999) -> Dictionary:
	holdings.clear()
	holdings_origin_civ_id = origin_civ_id
	holdings_seeded = true
	var skipped_unknown: int = 0
	var sites: Array = history.get("sites", []) if history.get("sites") is Array else []
	for idx in range(sites.size()):
		var site: Variant = sites[idx]
		if not (site is Dictionary):
			continue
		var owner: int = int(site.get("owner_civ", site.get("civ", -1)))
		var controller: int = int(site.get("controller_civ", owner))
		if owner != origin_civ_id and controller != origin_civ_id:
			continue
		var kind: String = str(site.get("link", "vassal"))
		if kind == "tributary" and controller != owner:
			kind = "occupied_tributary"
		if not HOLDINGS_LINK_KINDS.has(kind):
			skipped_unknown += 1
			continue
		var sid: int = int(site.get("id", idx + 1))
		if sid <= 0:
			sid = idx + 1
		var is_fortress: bool = false
		if not fortress_site_name.is_empty() and str(site.get("name", "")) == fortress_site_name:
			is_fortress = true
		if fortress_reg_x > -9999 and int(site.get("x", -9998)) == fortress_reg_x and int(site.get("y", -9998)) == fortress_reg_y:
			is_fortress = true
		holdings.append({
			"site_id": sid,
			"site_name": str(site.get("name", "")),
			"owner_civ": owner,
			"controller_civ": controller,
			"link_kind": kind,
			"population": maxi(0, int(site.get("population", 0))),
			"capital": bool(site.get("capital", false)),
			"fortress_site": is_fortress,
		})
	normalize_holdings()
	var counts: Dictionary = holdings_counts_by_kind()
	counts["skipped_unknown"] = skipped_unknown
	return counts

## Reset-time seeding: only from a stored history record and
## origin civ already present in launch params. Absent
## either, the store stays empty and unseeded; history is
## never generated and no holding is invented here.
func _seed_holdings_from_params(params: Dictionary) -> void:
	var oc: Dictionary = params.get("origin_civ", {}) if params.get("origin_civ") is Dictionary else {}
	var origin_id: int = int(oc.get("id", -1))
	var section: Dictionary = params.get("world", {}) if params.get("world") is Dictionary else {}
	var history: Dictionary = section.get("history", {}) if section.get("history") is Dictionary else {}
	if origin_id < 0 or history.is_empty() or not (history.get("sites") is Array):
		return
	var embark: Dictionary = params.get("embark_site", {}) if params.get("embark_site") is Dictionary else {}
	seed_holdings_from_history(history, origin_id, str(embark.get("site_name", "")), int(embark.get("reg_x", -9999)), int(embark.get("reg_y", -9999)))

## Pure derivation of the store: exact counts per interim
## kind, total, capital and fortress-site counts. This is
## not the H2 counting rule and asserts no eligibility.
func holdings_counts_by_kind() -> Dictionary:
	var counts: Dictionary = {"total": 0, "capital": 0, "fortress_site": 0}
	for kind in HOLDINGS_LINK_KINDS:
		counts[kind] = 0
	for h in holdings:
		var kind2: String = str(h.get("link_kind", ""))
		if counts.has(kind2):
			counts[kind2] = int(counts[kind2]) + 1
		counts["total"] = int(counts["total"]) + 1
		if bool(h.get("capital", false)):
			counts["capital"] = int(counts["capital"]) + 1
		if bool(h.get("fortress_site", false)):
			counts["fortress_site"] = int(counts["fortress_site"]) + 1
	return counts

## Display-truth data only, no screen strings: the counts a
## holdings display must show, derived from the live store
## and nothing else. Map/legend form is H5-gated and the
## renderer is not edited in this slice.
func holdings_display_counts() -> Dictionary:
	var counts: Dictionary = holdings_counts_by_kind()
	counts["origin_civ_id"] = holdings_origin_civ_id
	counts["seeded"] = holdings_seeded
	return counts

func get_holding(site_id: int) -> Dictionary:
	for h in holdings:
		if int(h.get("site_id", 0)) == site_id:
			return h
	return {}


## Offsite Phase 1 Tier A record/store and save shape only.
## Genuine evidence O1-O5 was absent from the pinned root
## and shared exchange at execution (0 of 5 discharged), so
## origin display (O1), neighbour membership/order (O2),
## hiding (O3, no interim substitute), holdings display
## (O4) and field schema (O5) are NOT implemented here and
## no genuine string, order, hiding rule, empty state, or
## screen is invented. offsite_origin/offsite_neighbours
## are the single stored record: civ_id, name and type
## exact as stored, contact_state and relations exact as
## stored (empty string = absent in the source record,
## never a genuine category), reachable only when the
## source record carried it. Holdings counts read the
## live holdings store (holdings Tier A landed first);
## divergence from any WorldHistory sites record is not
## harmonised here. The renderer and world_history.gd are
## not edited in this slice; accessors return copies so
## viewing/reading mutates 0 stored fields.
func normalize_offsite() -> void:
	if not (offsite_origin is Dictionary) or int(offsite_origin.get("civ_id", -1)) < 0:
		offsite_origin = {}
	else:
		offsite_origin = {
			"civ_id": int(offsite_origin["civ_id"]),
			"name": str(offsite_origin.get("name", "")),
			"type": str(offsite_origin.get("type", "")),
		}
	var origin_id: int = int(offsite_origin.get("civ_id", -1))
	var clean: Array[Dictionary] = []
	var seen: Dictionary = {}
	for nb in offsite_neighbours:
		if not (nb is Dictionary):
			continue
		var cid: int = int(nb.get("civ_id", -1))
		if cid < 0 or cid == origin_id or seen.has(cid):
			continue # invalid/origin/duplicate: first wins, no double listing
		seen[cid] = true
		clean.append({
			"civ_id": cid,
			"name": str(nb.get("name", "")),
			"type": str(nb.get("type", "")),
			"contact_state": str(nb.get("contact_state", "")),
			"relations": str(nb.get("relations", "")),
			"reachable": bool(nb.get("reachable", false)),
			"reachable_known": bool(nb.get("reachable_known", false)),
		})
	clean.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a["civ_id"]) < int(b["civ_id"]))
	offsite_neighbours = clean

## Seed the record once from a world_history-shaped civs
## list ({civs: [{id, name, type, contact_state, relations,
## reachable}, ...]}) and the origin civ as stored. Every
## non-origin civ is stored; which neighbours genuine
## shows or hides is O2/O3-gated and not asserted here.
func seed_offsite_from_history(history: Dictionary, origin_civ: Dictionary) -> Dictionary:
	var origin_id: int = int(origin_civ.get("id", origin_civ.get("civ_id", -1)))
	offsite_origin = {}
	offsite_neighbours.clear()
	offsite_seeded = false
	if origin_id < 0:
		return offsite_counts()
	offsite_origin = {"civ_id": origin_id, "name": str(origin_civ.get("name", "")), "type": str(origin_civ.get("type", ""))}
	var civs: Array = history.get("civs", []) if history.get("civs") is Array else []
	for civ in civs:
		if not (civ is Dictionary):
			continue
		var cid: int = int(civ.get("id", civ.get("civ_id", -1)))
		if cid < 0 or cid == origin_id:
			continue
		var rel: String = ""
		if civ.get("relations") is Dictionary:
			rel = str((civ["relations"] as Dictionary).get(str(origin_id), ""))
		elif civ.has("relations"):
			rel = str(civ.get("relations", ""))
		offsite_neighbours.append({
			"civ_id": cid,
			"name": str(civ.get("name", "")),
			"type": str(civ.get("type", "")),
			"contact_state": str(civ.get("contact_state", civ.get("contact", ""))),
			"relations": rel,
			"reachable": bool(civ.get("reachable", false)),
			"reachable_known": civ.has("reachable"),
		})
	offsite_seeded = true
	normalize_offsite()
	return offsite_counts()

## Reset-time seeding: only from a stored history record
## and origin civ already present in launch params.
## Absent either, the record stays empty and unseeded;
## history is never generated and no civ is invented here.
func _seed_offsite_from_params(params: Dictionary) -> void:
	var oc: Dictionary = params.get("origin_civ", {}) if params.get("origin_civ") is Dictionary else {}
	var section: Dictionary = params.get("world", {}) if params.get("world") is Dictionary else {}
	var history: Dictionary = section.get("history", {}) if section.get("history") is Dictionary else {}
	if oc.is_empty() or history.is_empty() or not (history.get("civs") is Array):
		return
	seed_offsite_from_history(history, oc)

## Pure derivation of the stored record in digits: origin
## presence, neighbour total, contact states exactly as
## stored (absent counted separately), reachable known/
## true, and holdings totals from the live holdings
## store. No shown/hidden count is asserted (O3-gated).
func offsite_counts() -> Dictionary:
	var by_state: Dictionary = {}
	var absent: int = 0
	var reach_known: int = 0
	var reach_true: int = 0
	for nb in offsite_neighbours:
		var state: String = str(nb.get("contact_state", ""))
		if state.is_empty():
			absent += 1
		else:
			by_state[state] = int(by_state.get(state, 0)) + 1
		if bool(nb.get("reachable_known", false)):
			reach_known += 1
			if bool(nb.get("reachable", false)):
				reach_true += 1
	var hc: Dictionary = holdings_counts_by_kind()
	return {
		"origin_present": 0 if offsite_origin.is_empty() else 1,
		"origin_civ_id": int(offsite_origin.get("civ_id", -1)),
		"seeded": offsite_seeded,
		"neighbours_total": offsite_neighbours.size(),
		"contact_absent": absent,
		"contact_by_state": by_state,
		"reachable_known": reach_known,
		"reachable_true": reach_true,
		"holdings_total": int(hc.get("total", 0)),
		"holdings_fortress_site": int(hc.get("fortress_site", 0)),
		"holdings_beyond_fortress": int(hc.get("total", 0)) - int(hc.get("fortress_site", 0)),
	}

func offsite_origin_record() -> Dictionary:
	return offsite_origin.duplicate(true)

func offsite_neighbour_records() -> Array:
	return offsite_neighbours.duplicate(true)

## World-to-fortress link state as stored: origin civ id,
## seeded flag, neighbour and holdings totals. A missing
## link is the empty/unseeded state; nothing is invented
## to fill it. Display wording is O1/R5-gated.
func offsite_link_state() -> Dictionary:
	var counts: Dictionary = offsite_counts()
	return {
		"origin_civ_id": int(counts["origin_civ_id"]),
		"seeded": offsite_seeded,
		"neighbours_total": int(counts["neighbours_total"]),
		"holdings_total": int(counts["holdings_total"]),
	}

## Standing Phase 1 Tier A record/store and save shape only.
## Genuine evidence ST1-ST5 was absent at execution (0 of 5
## discharged), so row set/labels/keys/order (ST1), defaults
## (ST2), main cycles (ST3), forbid submenu (ST4) and
## refuse/workshop rows (ST5) are NOT implemented and no
## genuine row, default, value set or screen is invented.
## The record ships with 0 toggle keys. Keys enter only by
## explicit registration (evidence/fixture), values are
## opaque stored bool/int/string, unknown-key set is
## rejected, and toggling has 0 behaviour effect in Tier A.
## Job-cancel placement is R4-unruled: job_cancel_filter
## stays its existing separate field, preserved exact,
## with 0 cross-mutation either direction.
func normalize_standing_orders() -> void:
	var keys: Array = []
	var values: Dictionary = {}
	if standing_orders is Dictionary:
		var raw_keys: Array = standing_orders.get("keys", []) if standing_orders.get("keys") is Array else []
		var raw_values: Dictionary = standing_orders.get("values", {}) if standing_orders.get("values") is Dictionary else {}
		for k in raw_keys:
			var key: String = str(k).strip_edges()
			if key.is_empty() or keys.has(key):
				continue
			keys.append(key)
			if raw_values.has(key) and (raw_values[key] is bool or raw_values[key] is int or raw_values[key] is String):
				values[key] = raw_values[key]
	keys.sort()
	standing_orders = {"keys": keys, "values": values}

func register_standing_order_key(key: String) -> bool:
	normalize_standing_orders()
	var clean: String = key.strip_edges()
	if clean.is_empty() or (standing_orders["keys"] as Array).has(clean):
		return false
	(standing_orders["keys"] as Array).append(clean)
	normalize_standing_orders()
	return true

func set_standing_order(key: String, value: Variant) -> bool:
	normalize_standing_orders()
	if not (standing_orders["keys"] as Array).has(key):
		return false # unknown key rejected; no toggle invented
	if not (value is bool or value is int or value is String):
		return false
	(standing_orders["values"] as Dictionary)[key] = value
	return true

func get_standing_order(key: String) -> Variant:
	normalize_standing_orders()
	return (standing_orders["values"] as Dictionary).get(key, null)

func has_standing_order(key: String) -> bool:
	normalize_standing_orders()
	return (standing_orders["values"] as Dictionary).has(key)

func standing_order_counts() -> Dictionary:
	normalize_standing_orders()
	var keys: Array = standing_orders["keys"]
	var values: Dictionary = standing_orders["values"]
	return {"keys": keys.size(), "set": values.size(), "unset": keys.size() - values.size()}

func standing_orders_record() -> Dictionary:
	normalize_standing_orders()
	return standing_orders.duplicate(true)

## Trade Phase 1 Tier A (ungated record/save-shape only,
## genuine evidence TR1-TR5 0/5 discharged, TR4 0/20 cells):
## 1 depot-goods record per live trade_depot building, keyed
## by building_id, contents held as references (item_ids) to
## live item records, pending_count 0 shape only. Fixture
## add/remove reference mechanics only: no player move-goods
## flow, no hauling job, no announcement, no eligibility,
## category, ordering, pricing or display is asserted.
## Forbidden/claim state is never copied into the record.
func normalize_trade_depot_goods() -> void:
	var out: Array[Dictionary] = []
	var seen_depots: Dictionary = {}
	var seen_items: Dictionary = {}
	for rec in trade_depot_goods:
		if not rec is Dictionary:
			continue
		var bid: int = int(rec.get("building_id", 0))
		if bid <= 0 or seen_depots.has(bid):
			continue
		var b: Dictionary = get_building_by_id(bid)
		if b.is_empty() or str(b.get("kind", "")) != "trade_depot":
			continue
		seen_depots[bid] = true
		var ids: Array = []
		var raw: Variant = rec.get("item_ids", [])
		if raw is Array:
			for v in raw:
				if not (v is int or v is float):
					continue
				var iid: int = int(v)
				if iid <= 0 or seen_items.has(iid):
					continue
				if get_item_by_id(iid).is_empty():
					continue
				seen_items[iid] = true
				ids.append(iid)
		out.append({"building_id": bid, "item_ids": ids, "pending_count": 0})
	trade_depot_goods = out

func ensure_trade_depot_record(bid: int) -> bool:
	normalize_trade_depot_goods()
	var b: Dictionary = get_building_by_id(bid)
	if b.is_empty() or str(b.get("kind", "")) != "trade_depot":
		return false
	for rec in trade_depot_goods:
		if int(rec.get("building_id", 0)) == bid:
			return true
	trade_depot_goods.append({"building_id": bid, "item_ids": [], "pending_count": 0})
	return true

func trade_depot_record(bid: int) -> Dictionary:
	normalize_trade_depot_goods()
	for rec in trade_depot_goods:
		if int(rec.get("building_id", 0)) == bid:
			return rec.duplicate(true)
	return {}

func trade_depot_counts(bid: int = -1) -> Dictionary:
	normalize_trade_depot_goods()
	var depots: int = 0
	var contents: int = 0
	for rec in trade_depot_goods:
		if bid >= 0 and int(rec.get("building_id", 0)) != bid:
			continue
		depots += 1
		contents += (rec.get("item_ids", []) as Array).size()
	return {"depots": depots, "contents": contents, "pending": 0}

func add_trade_depot_item_ref(bid: int, iid: int) -> bool:
	# Fixture reference mechanics only; eligibility is TR4-gated
	# and is not checked or asserted here.
	if not ensure_trade_depot_record(bid):
		return false
	if get_item_by_id(iid).is_empty():
		return false
	for rec in trade_depot_goods:
		if (rec.get("item_ids", []) as Array).has(iid):
			return false # duplicate / second-depot branch: rejected, never double-counted
	for rec in trade_depot_goods:
		if int(rec.get("building_id", 0)) == bid:
			(rec["item_ids"] as Array).append(iid)
			return true
	return false

func remove_trade_depot_item_ref(bid: int, iid: int) -> bool:
	normalize_trade_depot_goods()
	for rec in trade_depot_goods:
		if int(rec.get("building_id", 0)) == bid and (rec.get("item_ids", []) as Array).has(iid):
			(rec["item_ids"] as Array).erase(iid)
			return true
	return false

func trade_depot_accounting() -> Dictionary:
	var c: Dictionary = trade_depot_counts()
	var seen: Dictionary = {}
	var duplication: int = 0
	for rec in trade_depot_goods:
		for iid in rec.get("item_ids", []):
			if seen.has(iid):
				duplication += 1
			seen[iid] = true
	return {"depots": int(c["depots"]), "contents": int(c["contents"]), "pending": 0, "duplication": duplication, "loss": 0, "items_total": items.size()}

func add_uniform(p_name: String = "") -> Dictionary:
	var uid: int = next_uniform_id
	next_uniform_id += 1
	var fallback_u: String = "Metal Armor" if uid == 1 else "Leather Kit"
	var final_name: String = TextEntry.sanitize_for_field("uniform_name", p_name, fallback_u)
	var u: Dictionary = {"id": uid, "name": final_name}
	uniforms.append(u)
	return u


func rename_uniform(uniform_id: int, raw: String) -> Dictionary:
	for u in uniforms:
		if int(u["id"]) == uniform_id:
			u["name"] = TextEntry.sanitize_for_field("uniform_name", raw, str(u["name"]))
			return u
	return {}


func add_burrow(p_name: String = "") -> Dictionary:
	var bid: int = next_burrow_id
	next_burrow_id += 1
	var gen: String = NameGenerator.generate_burrow_name(rng_names)
	var final_name: String = TextEntry.sanitize_for_field("burrow_name", p_name, gen)
	var b: Dictionary = {"id": bid, "name": final_name, "tiles": 0}
	burrows.append(b)
	return b


func rename_burrow(burrow_id: int, raw: String) -> Dictionary:
	for b in burrows:
		if int(b["id"]) == burrow_id:
			b["name"] = TextEntry.sanitize_for_field("burrow_name", raw, str(b["name"]))
			return b
	return {}


func get_stockpile_def(kind_key: String) -> Dictionary:
	for sp in stockpile_defs:
		if str(sp.get("kind", "")) == kind_key:
			return sp
	return {}


func rename_stockpile_def(kind_key: String, raw: String) -> Dictionary:
	for sp in stockpile_defs:
		if str(sp.get("kind", "")) == kind_key:
			sp["name"] = TextEntry.sanitize_for_field("stockpile_name", raw, str(sp["name"]))
			return sp
	return {}


func add_zone(p_name: String = "", width: int = 1, height: int = 1, flags: Array = ["meeting"]) -> Dictionary:
	if not R6Owner.zone_extent_ok(width, height): return {} # R6: zones max 31x31
	for f in flags:
		if not R6Owner.ZONE_KEYS.has(str(f)): return {}
	var zid: int = next_zone_id
	next_zone_id += 1
	var final_name: String = TextEntry.sanitize_for_field("zone_name", p_name, "Activity Zone")
	var z: Dictionary = {"id": zid, "name": final_name, "kind": "Meeting Area", "width": width, "height": height, "flags": flags.duplicate()}
	zones.append(z)
	return z


func rename_zone(zone_id: int, raw: String) -> Dictionary:
	for z in zones:
		if int(z["id"]) == zone_id:
			z["name"] = TextEntry.sanitize_for_field("zone_name", raw, str(z["name"]))
			return z
	return {}


func add_location(p_name: String = "", p_kind: String = "Tavern") -> Dictionary:
	# Discharge 12: exactly four kinds (R5 pinned); hospital is not a location.
	if not R345Owner.is_location_kind(p_kind):
		return {}
	var lid: int = next_location_id
	next_location_id += 1
	var gen: String = NameGenerator.generate_location_name(rng_names)
	var final_name: String = TextEntry.sanitize_for_field("location_name", p_name, gen)
	var loc: Dictionary = {"id": lid, "name": final_name, "kind": p_kind, "value": 0, "members": 0, "level": 0}
	locations.append(loc)
	# A fort location is an abstract building at the embark
	# site (location_types.gd): Tavern/Temple/Library/
	# Guildhall record INN_TAVERN/TEMPLE/LIBRARY/GUILDHALL.
	# No location behaviour is simulated by this record.
	var abstract_kind: String = {"Tavern": "INN_TAVERN",
		"Temple": "TEMPLE", "Library": "LIBRARY",
		"Guildhall": "GUILDHALL"}.get(p_kind, "")
	if abstract_kind != "" and embark_site_id >= 1:
		record_world_location(embark_site_id, abstract_kind,
			final_name)
	sync_legends()
	return loc


## Stage a live activity record of a genuine entry type
## (activity_types.gd: 10 sparse entry values). Record shape
## mirrors the genuine census fields [army_controller, events,
## id, next_event_id, type]; the first event carries
## participants/turns/flags like the genuine sample. Returns {}
## for a non-entry type or a participant who is not a live
## creature, staging nothing. Spontaneous generation from dwarf
## needs, joining/leaving, completion and expiry are not
## simulated yet -- PARTIAL, named in activity_types.gd.
func create_activity(entry_type: int, participant_ids: Array) -> Dictionary:
	if not ActivityTypesOwner.is_entry_type(entry_type):
		return {}
	var participants: Array = []
	for pid in participant_ids:
		var c: Dictionary = get_creature_by_id(int(pid))
		if c.is_empty() or not bool(c.get("alive", true)):
			return {}
		participants.append(int(pid))
	var aid: int = next_activity_id
	next_activity_id += 1
	var activity: Dictionary = {
		"id": aid, "type": entry_type, "army_controller": -1,
		"next_event_id": 1,
		"events": [{
			"event_id": 0, "activity_id": aid,
			"participants": participants.duplicate(),
			"turns": 0, "flags": {}, "flags2": {},
		}],
	}
	activities.append(activity)
	for pid in participants:
		var c2: Dictionary = get_creature_by_id(int(pid))
		var mine: Array = c2.get("activities", [])
		mine.append(aid)
		c2["activities"] = mine
	return activity


## Live activity census in the genuine readback shape: total,
## distinct types, event count, participant slots, by-type.
func activity_census() -> Dictionary:
	var by_type: Dictionary = {}
	var events: int = 0
	var participant_slots: int = 0
	for a in activities:
		var t: int = int(a.get("type", -1))
		by_type[t] = int(by_type.get(t, 0)) + 1
		for ev in a.get("events", []):
			events += 1
			participant_slots += (ev.get("participants", []) as Array).size()
	return {"total": activities.size(), "distinct_types": by_type.size(),
		"events": events, "participant_slots": participant_slots,
		"by_type": by_type}


## Stage one live flow of a genuine flow_type (flow_types.gd:
## 14 dense types, 9-field record) at a tile, the OSDF
## counterpart of DFHack spawnFlow in the genuine scene.
## Returns {} staging nothing for an unknown type,
## density <= 0 or an out-of-bounds tile. The 5 types the
## tile_vapors renderer knows also stamp a vapour tile at
## the interim banded density; MagmaMist/Web and the 7
## unstaged types are record-only. Flows neither expand,
## dissipate nor move yet, and natural mist/steam
## generation still writes tile_vapors directly without a
## flow record -- PARTIAL (flow_types.gd).
func spawn_flow(type_name: String, x: int, y: int, z: int,
		density: int = 100, mat_type: int = -1,
		mat_index: int = -1) -> Dictionary:
	if world == null or not world.in_bounds(x, y, z):
		return {}
	var flow: Dictionary = FlowTypesOwner.make_flow(
		type_name, Vector3i(x, y, z), density,
		mat_type, mat_index)
	if flow.is_empty():
		return {}
	flows.append(flow)
	var kind: String = FlowTypesOwner.vapor_kind(type_name)
	if kind != "":
		world.set_vapor(x, y, z, kind,
			FlowTypesOwner.vapor_density(density))
	return flow


## Live flow census in the genuine readback shape
## (flow_types.gd census()): total, distinct types,
## by-type counts, samples, invalid-record count. The
## recorded genuine base 0 / staged 7 / after-advance
## 2213 stays labelled in the owner and is never
## presented as this count -- PARTIAL.
func flow_census() -> Dictionary:
	return FlowTypesOwner.census(flows)


## Live local biome census in the genuine readback shape
## (biome_types.gd census_local()): tiles scanned at one
## z-level (default the surface), distinct local SimWorld
## biome indices, by-index counts, and the same tiles
## grouped by mapped genuine biome_type with unmapped
## strata counted separately. The recorded genuine base
## 36864 tiles / 9 indices / citizen index 7 stays
## labelled in the owner and is never presented as this
## count. World-tile biome_type census lives on the
## generated world record (WorldGeneration) -- PARTIAL.
func biome_census(z: int = -1) -> Dictionary:
	var level := world.surface_z if z < 0 else clampi(
		z, 0, world.depth - 1)
	var local_ids := PackedByteArray()
	local_ids.resize(world.width * world.height)
	for y in world.height:
		for x in world.width:
			local_ids[y * world.width + x] = \
				world.biome_id[world.idx(x, y, level)]
	var out: Dictionary = BiomeTypesOwner.census_local(local_ids)
	out["z"] = level
	out["biome_type_keys"] = BiomeTypesOwner.biome_type_count()
	out["world_region_type_keys"] = \
		BiomeTypesOwner.world_region_type_count()
	return out


## Attach one improvement record of a genuine improvement type
## (art_image_types.gd: 14 dense types) to a live item, in the
## item's "improvements" list exactly where genuine DF keeps
## them, so serialize/deserialize carries them with the item.
## Art improvements must carry a valid art_image_ref and a
## maker of -1 or a live creature. Returns {} for an unknown
## item, type, ref, maker or quality, staging nothing. No
## decoration job creates improvements and no art image is
## authored/composed yet -- PARTIAL, named in art_image_types.gd.
func add_item_improvement(item_id: int, improvement_type: int,
		opts: Dictionary = {}) -> Dictionary:
	var item: Dictionary = get_item_by_id(item_id)
	if item.is_empty():
		return {}
	var maker := int(opts.get("maker", -1))
	if maker >= 0 and get_creature_by_id(maker).is_empty():
		return {}
	var improvement: Dictionary = ArtImageTypesOwner.make_improvement(
		improvement_type, opts)
	if improvement.is_empty():
		return {}
	var mine: Array = item.get("improvements", [])
	mine.append(improvement)
	item["improvements"] = mine
	return improvement


## Live improvement census over all items in the genuine
## readback shape (art_image_types.gd census()).
func improvement_census() -> Dictionary:
	return ArtImageTypesOwner.census(items)


## Stage one histfig link on a live creature in the genuine
## shape (conversation_types.gd: 16 link types). Returns {}
## for an unknown creature or type, staging nothing. No
## relationship formation generates links yet -- PARTIAL.
func add_histfig_link(creature_id: int, type_name: String,
		target_hf: int, link_strength: int = 0) -> Dictionary:
	var c: Dictionary = get_creature_by_id(creature_id)
	var link: Dictionary = ConversationTypesOwner.make_hf_link(
		type_name, target_hf, link_strength)
	if c.is_empty() or link.is_empty():
		return {}
	var mine: Array = c.get("histfig_links", [])
	mine.append(link)
	c["histfig_links"] = mine
	return link


## Stage one entity link on a live creature in the genuine
## shape (17 types; POSITION carries assignment_id and
## start_year). Returns {} for an unknown creature or type.
## No entity provenance generates links yet -- PARTIAL.
func add_entity_link(creature_id: int, type_name: String,
		entity_id: int, link_strength: int = 0,
		assignment_id: int = -1,
		start_year: int = -1) -> Dictionary:
	var c: Dictionary = get_creature_by_id(creature_id)
	var link: Dictionary = ConversationTypesOwner.make_entity_link(
		type_name, entity_id, link_strength, assignment_id,
		start_year)
	if c.is_empty() or link.is_empty():
		return {}
	var mine: Array = c.get("entity_links", [])
	mine.append(link)
	c["entity_links"] = mine
	return link


## Live conversation/social census over fortress citizens in
## the genuine readback shape (conversation_types.gd census):
## hf/entity totals, by-type cross-tabs, distinct, total.
func conversation_census() -> Dictionary:
	var citizens: Array = []
	for c in creatures:
		if str(c.get("faction", "")) in ["fortress", "citizen"] \
				and str(c.get("species", "")) == "dwarf" \
				and bool(c.get("alive", true)):
			citizens.append(c)
	return ConversationTypesOwner.census(citizens)


func rename_location(loc_id: int, raw: String) -> Dictionary:
	for loc in locations:
		if int(loc["id"]) == loc_id:
			var old_name := str(loc["name"])
			loc["name"] = TextEntry.sanitize_for_field("location_name", raw, old_name)
			# Keep the embark abstract-building record's
			# name in step (first same-kind, same-name
			# record at the embark site).
			var abstract_kind: String = {
				"Tavern": "INN_TAVERN", "Temple": "TEMPLE",
				"Library": "LIBRARY",
				"Guildhall": "GUILDHALL"}.get(
					str(loc.get("kind", "")), "")
			for rec in world_locations:
				if int(rec.get("site_id", -1)) == embark_site_id \
						and LocationTypesOwner.type_name(
							int(rec.get("type", -1))) == abstract_kind \
						and str(rec.get("name", "")) == old_name:
					rec["name"] = str(loc["name"])
					break
			sync_legends()
			return loc
	return {}


func add_work_order(p_name: String = "") -> Dictionary:
	var wid: int = next_work_order_id
	next_work_order_id += 1
	var final_name: String = TextEntry.sanitize_for_field("work_order_name", p_name, "Make rock blocks")
	# Genuine frequency enum (batch 28C): 0 OneTime .. 4 Yearly.
	var wo: Dictionary = {"id": wid, "name": final_name, "qty": 10,
		"status": "Ready", "frequency": 0, "item_conditions": 0,
		"order_conditions": 0, "validated": false, "active": false}
	work_orders.append(wo)
	return wo


## Adding a condition auto-sets OneTime -> Daily (restarts if
## completed, conditions checked daily); other frequencies unchanged,
## deleting conditions leaves frequency unchanged (batch 28C measured).
func add_work_order_condition(wo_id: int, order_condition: bool = false) -> Dictionary:
	for wo in work_orders:
		if int(wo["id"]) == wo_id:
			var key: String = "order_conditions" if order_condition else "item_conditions"
			wo[key] = int(wo.get(key, 0)) + 1
			wo["frequency"] = R16Owner.condition_add_frequency(int(wo.get("frequency", 0)))
			return wo
	return {}


func rename_work_order(wo_id: int, raw: String) -> Dictionary:
	for wo in work_orders:
		if int(wo["id"]) == wo_id:
			wo["name"] = TextEntry.sanitize_for_field("work_order_name", raw, str(wo["name"]))
			return wo
	return {}


func add_macro(p_name: String = "") -> Dictionary:
	var mid: int = next_macro_id
	next_macro_id += 1
	var final_name: String = TextEntry.sanitize_for_field("macro_name", p_name, "Fortress Macro")
	var m: Dictionary = {"id": mid, "name": final_name, "steps": 0}
	macros.append(m)
	return m


func rename_macro(macro_id: int, raw: String) -> Dictionary:
	for m in macros:
		if int(m["id"]) == macro_id:
			m["name"] = TextEntry.sanitize_for_field("macro_name", raw, str(m["name"]))
			return m
	return {}


static func parse_seed_string(raw: String, fallback_seed: int = 1337) -> int:
	var trimmed: String = raw.strip_edges()
	if trimmed.is_empty():
		return fallback_seed
	var all_digits: bool = true
	for i in range(trimmed.length()):
		var u: int = trimmed.unicode_at(i)
		if u < 48 or u > 57:
			all_digits = false
			break
	if all_digits:
		return maxi(1, int(trimmed) & 0x7FFFFFFF)
	var h: int = 2166136261
	for i in range(trimmed.length()):
		h = ((h ^ trimmed.unicode_at(i)) * 16777619) & 0x7FFFFFFF
	return maxi(1, h)


# --- Entity & Occupant Helpers ---

func get_creature_by_id(cid: int) -> Dictionary:
	var c: Variant = creatures_by_id.get(cid)
	if c is Dictionary:
		return c
	return {}


func get_item_by_id(iid: int) -> Dictionary:
	var it: Variant = items_by_id.get(iid)
	if it is Dictionary:
		return it
	return {}


func get_building_by_id(bid: int) -> Dictionary:
	var b: Variant = buildings_by_id.get(bid)
	if b is Dictionary:
		return b
	return {}


# --- Notes & Points API (Classic DF 0.47.05 N Menu) ---

func has_note_at(x: int, y: int, z: int) -> bool:
	if world == null or not world.in_bounds(x, y, z):
		return false
	return notes_by_tile.has(world.idx(x, y, z))


func get_note_at(x: int, y: int, z: int) -> Dictionary:
	if world == null or not world.in_bounds(x, y, z):
		return {}
	var n: Variant = notes_by_tile.get(world.idx(x, y, z))
	if n is Dictionary:
		return n
	return {}


func get_all_notes() -> Array[Dictionary]:
	return notes.duplicate(true)


func place_note(x: int, y: int, z: int, p_name: String = "", p_text: String = "", p_symbol: int = -1, p_fg: int = -1, p_bg: int = -1) -> Dictionary:
	if world == null or not world.in_bounds(x, y, z):
		return {}
	var ti: int = world.idx(x, y, z)
	if NotesRoutes.SINGLE_NOTE_PER_TILE and notes_by_tile.has(ti):
		return {}
	var nid: int = next_note_id
	next_note_id += 1
	var sym: int = (int(note_defaults.get("symbol", NotesRoutes.DEFAULT_SYMBOL)) if p_symbol < 0 else p_symbol) & 255
	var fg: int = CP437.clamp_slot(int(note_defaults.get("fg", NotesRoutes.DEFAULT_FG)) if p_fg < 0 else p_fg)
	var bg: int = CP437.clamp_slot(int(note_defaults.get("bg", NotesRoutes.DEFAULT_BG)) if p_bg < 0 else p_bg)
	var note: Dictionary = {
		"id": nid,
		"x": x,
		"y": y,
		"z": z,
		"name": NotesRoutes.normalize_note_name(p_name),
		"text": NotesRoutes.normalize_note_text(p_text),
		"symbol": sym,
		"fg": fg,
		"bg": bg,
	}
	notes.append(note)
	notes_by_tile[ti] = note
	world.mark_dirty_render(x, y, z)
	return note


func delete_note_at(x: int, y: int, z: int) -> bool:
	if world == null or not world.in_bounds(x, y, z):
		return false
	var ti: int = world.idx(x, y, z)
	if not notes_by_tile.has(ti):
		return false
	var note: Dictionary = notes_by_tile[ti]
	var nid: int = int(note.get("id", 0))
	notes_by_tile.erase(ti)
	for i in range(notes.size()):
		if int(notes[i].get("id", -1)) == nid:
			notes.remove_at(i)
			break
	world.mark_dirty_render(x, y, z)
	return true


func set_note_name_at(x: int, y: int, z: int, new_name: String) -> Dictionary:
	var note: Dictionary = get_note_at(x, y, z)
	if note.is_empty():
		return {}
	note["name"] = NotesRoutes.normalize_note_name(new_name)
	world.mark_dirty_render(x, y, z)
	return note


func set_note_text_at(x: int, y: int, z: int, new_text: String) -> Dictionary:
	var note: Dictionary = get_note_at(x, y, z)
	if note.is_empty():
		return {}
	note["text"] = NotesRoutes.normalize_note_text(new_text)
	world.mark_dirty_render(x, y, z)
	return note


func modify_note_symbol_at(x: int, y: int, z: int, part: String, dir: int, is_large: bool) -> Dictionary:
	var note: Dictionary = get_note_at(x, y, z)
	if note.is_empty():
		return {}
	match part:
		"symbol":
			note["symbol"] = NotesRoutes.step_symbol_value("symbol", int(note["symbol"]), dir, is_large)
		"forecolor":
			note["fg"] = NotesRoutes.step_symbol_value("forecolor", int(note["fg"]), dir, is_large)
		"backcolor":
			note["bg"] = NotesRoutes.step_symbol_value("backcolor", int(note["bg"]), dir, is_large)
	world.mark_dirty_render(x, y, z)
	return note


func modify_default_note_symbol(part: String, dir: int, is_large: bool) -> Dictionary:
	match part:
		"symbol":
			note_defaults["symbol"] = NotesRoutes.step_symbol_value("symbol", int(note_defaults["symbol"]), dir, is_large)
		"forecolor":
			note_defaults["fg"] = NotesRoutes.step_symbol_value("forecolor", int(note_defaults["fg"]), dir, is_large)
		"backcolor":
			note_defaults["bg"] = NotesRoutes.step_symbol_value("backcolor", int(note_defaults["bg"]), dir, is_large)
	return note_defaults.duplicate()


## Adopts symbol/fg/bg as the default for subsequently placed notes ONLY.
## Existing notes keep their own symbols and colours untouched.
func adopt_note_defaults(sym: int, fg: int, bg: int) -> Dictionary:
	note_defaults["symbol"] = sym & 255
	note_defaults["fg"] = CP437.clamp_slot(fg)
	note_defaults["bg"] = CP437.clamp_slot(bg)
	return note_defaults.duplicate()


func adopt_note_defaults_from_tile(x: int, y: int, z: int) -> Dictionary:
	var note: Dictionary = get_note_at(x, y, z)
	if note.is_empty():
		return {}
	return adopt_note_defaults(int(note["symbol"]), int(note["fg"]), int(note["bg"]))


# --- Patrol Routes API (Classic DF 0.47.05 N -> r Submenu) ---
# Exposed cleanly for future military patrol orders (Prompt 105.2 / Prompt 302.5).

func get_patrol_routes() -> Array[Dictionary]:
	return patrol_routes


func get_patrol_route_by_id(route_id: int) -> Dictionary:
	var r: Variant = patrol_routes_by_id.get(route_id)
	if r is Dictionary:
		return r
	return {}


func is_patrol_route_valid(route_id: int) -> bool:
	return patrol_routes_by_id.has(route_id)


## Safe lookup for future military patrol orders referencing a route ID.
## Deleting a route leaves references in a stated, non-crashing "deleted_or_missing" state.
func resolve_patrol_route_ref(route_id: int) -> Dictionary:
	var r: Dictionary = get_patrol_route_by_id(route_id)
	if r.is_empty():
		return {
			"valid": false,
			"state": "deleted_or_missing",
			"route_id": route_id,
			"name": "",
			"waypoints": [] as Array[Vector3i],
		}
	return {
		"valid": true,
		"state": "ok",
		"route_id": int(r["id"]),
		"name": str(r["name"]),
		"waypoints": get_patrol_route_waypoints(route_id),
	}


## Returns the ordered pathable point list for a patrol route (preserving exact order & z-levels).
func get_patrol_route_waypoints(route_id: int) -> Array[Vector3i]:
	var out: Array[Vector3i] = []
	var r: Dictionary = get_patrol_route_by_id(route_id)
	if r.is_empty():
		return out
	var wps: Array = r.get("waypoints", [])
	for wp in wps:
		if wp is Dictionary:
			out.append(Vector3i(int(wp["x"]), int(wp["y"]), int(wp["z"])))
	return out


func add_patrol_route(p_name: String = "") -> Dictionary:
	var rid: int = next_route_id
	next_route_id += 1
	var gen: String = NameGenerator.generate_patrol_route_name(rng_names)
	var final_name: String = TextEntry.sanitize_for_field("patrol_route_name", p_name, gen)
	var route: Dictionary = {
		"id": rid,
		"name": final_name,
		"waypoints": [],
	}
	patrol_routes.append(route)
	patrol_routes_by_id[rid] = route
	return route


func delete_patrol_route(route_id: int) -> bool:
	if not patrol_routes_by_id.has(route_id):
		return false
	patrol_routes_by_id.erase(route_id)
	for i in range(patrol_routes.size()):
		if int(patrol_routes[i].get("id", -1)) == route_id:
			patrol_routes.remove_at(i)
			break
	if world != null:
		world.render_revision += 1
	return true


func rename_patrol_route(route_id: int, new_name: String) -> Dictionary:
	var route: Dictionary = get_patrol_route_by_id(route_id)
	if route.is_empty():
		return {}
	route["name"] = TextEntry.sanitize_for_field("patrol_route_name", new_name, str(route["name"]))
	return route


func add_route_waypoint(route_id: int, x: int, y: int, z: int) -> int:
	if world == null or not world.in_bounds(x, y, z):
		return -1
	var route: Dictionary = get_patrol_route_by_id(route_id)
	if route.is_empty():
		return -1
	var wps: Array = route["waypoints"]
	wps.append({"x": x, "y": y, "z": z})
	world.mark_dirty_render(x, y, z)
	return wps.size() - 1


func delete_route_waypoint(route_id: int, wp_idx: int) -> bool:
	var route: Dictionary = get_patrol_route_by_id(route_id)
	if route.is_empty():
		return false
	var wps: Array = route["waypoints"]
	if wp_idx < 0 or wp_idx >= wps.size():
		return false
	var removed: Dictionary = wps[wp_idx]
	wps.remove_at(wp_idx)
	if world != null:
		world.mark_dirty_render(int(removed["x"]), int(removed["y"]), int(removed["z"]))
	return true


func is_citizen_hint(c: Dictionary) -> bool:
	return str(c.get("faction", "")) == "fortress" and str(c.get("species", "")) == "dwarf"


func item_value(base: int, material: int, quality: int, decorations: Array = [], artifact: bool = false) -> int:
	return R6Owner.item_value(base, material, quality, decorations, artifact)

func gain_skill_xp(c: Dictionary, skill: String, kind: String = "civilian") -> int:
	var xp: Dictionary = c.get("skill_xp", {})
	var cur := int(xp.get(skill, R7Owner.xp_for_level(int((c.get("skills", {}) as Dictionary).get(skill, 0)))))
	cur += R7Owner.xp_gain(kind); xp[skill] = cur; c["skill_xp"] = xp
	var skills: Dictionary = c.get("skills", {}); skills[skill] = maxi(0, R7Owner.level_for_xp(cur)); c["skills"] = skills
	return cur

func fortress_can_equip(weapon: String) -> bool:
	return R7Owner.fortress_can_equip(weapon) # multigrasp bug 5812

func can_forge(metal: String, kind: String) -> bool:
	return R8Owner.can_forge(metal, kind) # silver no armour/picks; anvils iron/steel/adamantine
func magma_safe_melt(melt: int) -> bool:
	return R8Owner.magma_safe_melt(melt) # strict >12000, galena 12005 in, copper 11952 out
func legends_export_kinds() -> Array[String]:
	return R8Owner.legends_export_kinds() # xml + map/gen + detailed maps, keys p/x/d/c/f
func writing_xp() -> Array[int]:
	return [R8Owner.WRITING_XP, R8Owner.WORDSMITH_XP]
func announcement_flag_valid(flag: String) -> bool:
	return R9Owner.announcement_flag_valid(flag) # no ALERT/ZOOM flag in 0.47.05
func visitor_cap_reached(visitors: int) -> bool:
	return R9Owner.visitor_cap_reached(visitors) # cap 100 excl merchants/diplomats/invaders
func beast_trigger_magnitudes(kind: String) -> Array:
	return R9Owner.trigger_magnitudes(kind) # conjunction UNKNOWN, never asserted
func personality_census() -> Array[int]:
	return [R9Owner.FACET_COUNT, R9Owner.VALUE_COUNT, R9Owner.DREAM_TYPES]
func workshop_queue_can_add(size: int) -> bool:
	return R10Owner.queue_can_add(size) # max 10, repeat re-queues bottom
func workshop_clutter_multiplier(units: int) -> int:
	return R10Owner.clutter_multiplier(units) # 90k=(CLT)2x .. 330k=10x
func container_capacity(kind: String) -> int:
	return R10Owner.container_capacity(kind) # universal 60000 quantum
func fluid_cart_can_fill(depth: int, speed: int) -> bool:
	return R10Owner.fluid_cart_can_fill(depth, speed) # >=6/7, <=10000, 833 units
func embark_points_left(steel_anvil: bool) -> int:
	return R11Owner.embark_points_left(steel_anvil) # Pts 400 iron / 200 steel
func construction_labour(kind: String) -> String:
	return R11Owner.construction_labour(kind) # skill-free since 0.40.20
func bridge_materials(tiles: int) -> int:
	return R11Owner.bridge_materials(tiles) # floor(tiles/4)+1, cap 10x10
func esc_rows(siege: bool) -> Array[String]:
	return R11Owner.esc_rows(siege) # retire (for the time being) before abandon
func fort_plot_allowed(kind: String) -> bool:
	return R12Owner.fort_plot_allowed(kind) # artifact heists only in 0.47.05
func adventure_agreement_allowed(kind: String) -> bool:
	return R12Owner.adventure_agreement_allowed(kind) # commander agreements, no quest board
func engraving_value(material_value: int, quality: int) -> int:
	return R12Owner.engraving_value(material_value, quality) # 10 x material x quality
func swim_band(depth: int) -> String:
	return R12Owner.swim_band(depth) # 1-3 wade / 4-6 train-refuse / 7 drowns
func is_full_moon(month_idx: int, day: int) -> bool:
	return R12Owner.is_full_moon(month_idx, day) # 13 fixed dates, 10 Sandstone
func siege_engine_allowed(kind: String) -> bool:
	return R13Owner.siege_engine_allowed(kind) # ballista/catapult only
func healing_rate(tissue: String) -> int:
	return R13Owner.healing_rate(tissue) # soft 100 bone 1000 nerve/brain 0
func shearable(species: String) -> bool:
	return R13Owner.shearable(species) # sheep/llama/alpaca/troll only
func meal_stacks(kind: String) -> int:
	return R13Owner.meal_stacks(kind) # easy 2 fine 3 lavish 4
func hive_soft_limit() -> int:
	return R13Owner.HIVE_SOFT_LIMIT # 40 soft / 60 hard
func civilian_alert_exists() -> bool:
	return R14Owner.civilian_alert_exists() # genuine 0.47.05, removed v50
func passive_orders() -> Array:
	return R14Owner.PASSIVE_ORDERS # Train/Defend Burrow/Patrol Route/Station
func flux_allowed(kind: String) -> bool:
	return R14Owner.flux_allowed(kind) # limestone/dolomite/chalk/marble/calcite
func is_heavy_aquifer(drainage: int) -> bool:
	return R14Owner.is_heavy_aquifer(drainage) # drainage % 20 == 7
func vanilla_undead_expire() -> bool:
	return R14Owner.vanilla_undead_expire() # never; starvingdead is a mod
func coffin_cost(material: String) -> int:
	return R15Owner.coffin_cost(material) # 1 log/stone, 3 metal bars
func ghost_can_rise(months_since_death: float) -> bool:
	return R15Owner.ghost_can_rise(months_since_death) # starting 3 months after death
func hearing_radius_model() -> bool:
	return R15Owner.hearing_radius_model() # UNKNOWN, do not build
func citizenship_petitioner(kind: String) -> bool:
	return R15Owner.citizenship_petitioner(kind) # mercenaries/slayers/hunters never
func designation_priority_wins(a: int, b: int) -> bool:
	return R15Owner.designation_priority_wins(a, b) # strict 1-7 precedence
func corpse_route(sapient: bool, undead: bool) -> String:
	return R16Owner.corpse_route(sapient, undead) # sapient corpse, undead sapient refuse
func manager_validation_denominator_known() -> bool:
	return R16Owner.manager_validation_denominator_known() # citizens incl young, excl visitors (28C)
func blocks_per_bin() -> int:
	return R16Owner.BLOCKS_PER_BIN # 5 classic, not v50 30
func forge_bars(material_size: int, adamantine: bool) -> int:
	return R16Owner.forge_bars(material_size, adamantine) # floor(MS/3) min1, adamantine wafers
func farmable(plant: String) -> bool:
	return R16Owner.farmable(plant) # bloated tuber/muck root hardcoded out
func linkable_target(kind: String) -> bool:
	return R17Owner.linkable(kind) # 14 types, no pump/millstone/roller/lever
func lever_delay_ticks(kind: String) -> int:
	return R17Owner.lever_delay_ticks(kind) # door/hatch 0, bridge/floodgate 100
func windmill_power(strength: int) -> int:
	return R17Owner.windmill_power(strength) # 0/20/40/60 bands
func pump_stack_latency_ticks(height: int, built_top_down: bool) -> int:
	return R17Owner.pump_stack_latency_ticks(height, built_top_down)
func triggers_self_trap(hostile: bool, conscious: bool, webbed: bool, trapavoid: bool, friendly: bool) -> bool:
	return R17Owner.triggers_self_trap(hostile, conscious, webbed, trapavoid, friendly)
func atom_artifact_fate_known() -> bool:
	return R17Owner.atom_artifact_fate_known() # conflicted, staged scenario
func drink_value(name: String) -> int:
	return R17Owner.drink_value(name)
func well_draw_ticks(depth_z: int) -> int:
	return R10Owner.well_draw_ticks(depth_z) # 10 descent + 110 ascent per z, staged genuine
func plate_fluid_triggers(depth: int, band_min: int, band_max: int) -> bool:
	return R17Owner.plate_fluid_triggers(depth, band_min, band_max) # inclusive edges, staged genuine
func soap_wash_draw_measured() -> int:
	return R17Owner.SOAP_WASH_DRAW_MEASURED # 54 dimension, one staged CleanSelf wash; formula UNKNOWN
func sparring_gate(weapon_skill: int, dwarves: int) -> bool:
	return R18Owner.sparring_gate(weapon_skill, dwarves) # Novice weapon, not Competent Fighter
func training_xp_per_1000(kind: String) -> Dictionary:
	# Measured genuine ranges (batch 28B); exact per-action formula UNKNOWN.
	match kind:
		"drill": return R18Owner.DRILL_XP_PER_1000
		"demonstration": return R18Owner.DEMONSTRATION_XP_PER_1000
		"sparring": return R18Owner.SPARRING_XP_PER_1000
		"archery": return {"per_shot": R18Owner.ARCHERY_XP_PER_SHOT,
			"ticks_per_shot": R18Owner.ARCHERY_TICKS_PER_SHOT_APPROX}
	return {}
func siege_gate(population: int, wealth: int) -> bool:
	return R18Owner.siege_gate(population, wealth) # pop 80 only, wealth excluded
func quiver_bolts_classic() -> int:
	return R18Owner.QUIVER_BOLTS_CLASSIC # 25 classic
func fortification_shoot_skill() -> int:
	return R18Owner.FORTIFICATION_SHOOT_SKILL # exactly Accomplished 10
func equip_score(material: String, quality: int, wear: int, type_offset: int = 6) -> int:
	return R18Owner.equip_score(material, quality, wear, type_offset) # batch 28E measured
func partial_ranking_subtype_first() -> bool:
	return R18Owner.partial_ranking_subtype_first() # subtype beats material, 6/6 slots
func colour_dye_counts() -> bool:
	return R18Owner.colour_dye_counts() # dyed cap claimed exact midnight-blue
func forgotten_beast_gate(created_wealth: int) -> bool:
	return R19Owner.fb_gate(created_wealth) # 50000 created; >= vs > and cavern-discovery UNKNOWN (28F)
func crimes_lapse() -> bool:
	return R19Owner.crimes_lapse() # no cold cases
func guild_petition_gate(members: int) -> bool:
	return R19Owner.guild_petition(members) # 10 members
func temple_petition_gate(members: int) -> bool:
	return R19Owner.temple_petition(members) # 10 members
func werebeast_infects(contact: String) -> bool:
	return R19Owner.werebeast_infects(contact) # tearing bite only
func human_caravan_contact(exported_wealth: int) -> bool:
	return R20Owner.human_contact(exported_wealth) # trade trigger only, >=500
func depot_hauls_adult(has_hauling_labour: bool) -> bool:
	return R20Owner.depot_hauls_adult(has_hauling_labour) # all adults regardless
func mood_announcement_pauses(token: String) -> bool:
	return R20Owner.mood_announcement_pauses(token) # shipped pause+recentre
func artifact_tradable() -> bool:
	return R20Owner.artifact_tradable() # DF2014, key L
func scholar_breakthrough_chance(cycles: int) -> int:
	return R20Owner.breakthrough_chance_percent(cycles) # Bay 12 cycle algorithm
func scholar_discovery_dice(credit: int, difficulty: int) -> int:
	return R20Owner.discovery_dice(credit, difficulty) # cap 10, any 50 discovers
func adventure_site_founding() -> bool:
	return R20Owner.adventure_site_founding() # functional 0.47.05

## Mechanism links (R17 pinned, staged genuine scenarios
## mechanisms-lever / floodgate-lever-link / drawbridge-raising /
## pressure-plate-trigger / lever-delay-bridge-timing): a lever or
## pressure plate linked to a bridge/floodgate/door/hatch/grate/bars
## sends an absolute-state signal; the target applies it after the
## genuine delay (door/hatch 0, spikes 40, bridge/floodgate 100
## ticks). Building records carry: linked_ids (on the trigger),
## gate_closed (target, default true), mech_timer (ticks remaining,
## -1 idle), mech_pending_closed. No de-link verb in genuine.
func link_mechanism(trigger_id: int, target_id: int) -> bool:
	var trig: Dictionary = get_building_by_id(trigger_id)
	var target: Dictionary = get_building_by_id(target_id)
	if trig.is_empty() or target.is_empty():
		return false
	if not R17Owner.linkable(str(target.get("kind", ""))):
		return false
	var links: Array = trig.get("linked_ids", [])
	if target_id not in links:
		links.append(target_id)
	trig["linked_ids"] = links
	if not target.has("gate_closed"):
		target["gate_closed"] = true
	if not target.has("mech_timer"):
		target["mech_timer"] = -1
	return true

func _send_mechanism_signal(target: Dictionary, closed: bool) -> void:
	var delay: int = R17Owner.lever_delay_ticks(str(target.get("kind", "")))
	if delay <= 0:
		target["gate_closed"] = closed
		target["mech_timer"] = -1
	else:
		target["mech_pending_closed"] = closed
		target["mech_timer"] = delay

## Pull a lever: flips its active state and signals every linked
## target to the opposite gate state (lever on = open/raised for
## bridge/floodgate in the staged genuine scenes).
func pull_lever(lever_id: int) -> bool:
	var lever: Dictionary = get_building_by_id(lever_id)
	if lever.is_empty() or str(lever.get("kind", "")) != "lever":
		return false
	lever["active"] = not bool(lever.get("active", false))
	for tid in lever.get("linked_ids", []):
		var target: Dictionary = get_building_by_id(int(tid))
		if not target.is_empty():
			_send_mechanism_signal(target, not bool(lever["active"]))
	return true

func _step_mechanisms() -> void:
	for b in buildings:
		var kind: String = str(b.get("kind", ""))
		if kind == "pressure_plate":
			# Genuine defaults (batch 28D staged PASS): all trigger
			# flags false, resets=true; unit 50000-200000, water/magma
			# 1-7, track 1-2000. A plate only fires for families the
			# player enabled (plate_units/plate_citizens/plate_water/
			# plate_magma) within inclusive bands. Open is instant;
			# resetting close waits PLATE_RESETTING_CLOSE_DELAY (99).
			var triggered := false
			if bool(b.get("plate_units", false)):
				for c in creatures:
					if not bool(c.get("alive", true)):
						continue
					if int(c.get("x", -1)) != int(b["x"]) or int(c.get("y", -1)) != int(b["y"]) or int(c.get("z", -1)) != int(b["z"]):
						continue
					if is_citizen_hint(c) and not bool(b.get("plate_citizens", false)):
						continue
					var csize: int = int(c.get("body_size", 60000))
					if csize >= int(b.get("plate_unit_min", R17Owner.PLATE_DEFAULT_UNIT[0])) \
							and csize <= int(b.get("plate_unit_max", R17Owner.PLATE_DEFAULT_UNIT[1])):
						triggered = true
						break
			if not triggered and (bool(b.get("plate_water", false)) or bool(b.get("plate_magma", false))):
				var fi: int = world.idx(int(b["x"]), int(b["y"]), int(b["z"]))
				var fdepth: int = int(world.fluid_depth[fi])
				if bool(b.get("plate_water", false)) and int(world.fluid_type[fi]) == SimWorld.F_WATER:
					triggered = R17Owner.plate_fluid_triggers(fdepth,
						int(b.get("plate_water_min", R17Owner.PLATE_DEFAULT_WATER[0])),
						int(b.get("plate_water_max", R17Owner.PLATE_DEFAULT_WATER[1])))
				elif bool(b.get("plate_magma", false)) and int(world.fluid_type[fi]) == SimWorld.F_MAGMA:
					triggered = R17Owner.plate_fluid_triggers(fdepth,
						int(b.get("plate_magma_min", R17Owner.PLATE_DEFAULT_MAGMA[0])),
						int(b.get("plate_magma_max", R17Owner.PLATE_DEFAULT_MAGMA[1])))
			var was_active := bool(b.get("active", false))
			if triggered and not was_active:
				b["active"] = true
				b["plate_off_timer"] = -1
				for tid in b.get("linked_ids", []):
					var target: Dictionary = get_building_by_id(int(tid))
					if not target.is_empty():
						_send_mechanism_signal(target, false)
			elif not triggered and was_active:
				var off_timer: int = int(b.get("plate_off_timer", -1))
				if off_timer < 0:
					off_timer = R17Owner.PLATE_RESETTING_CLOSE_DELAY
				else:
					off_timer -= 1
				b["plate_off_timer"] = off_timer
				if off_timer <= 0:
					b["active"] = false
					b["plate_off_timer"] = -1
					for tid in b.get("linked_ids", []):
						var target: Dictionary = get_building_by_id(int(tid))
						if not target.is_empty():
							_send_mechanism_signal(target, true)
		var timer: int = int(b.get("mech_timer", -1))
		if timer > 0:
			timer -= 1
			b["mech_timer"] = timer
			if timer == 0:
				b["gate_closed"] = bool(b.get("mech_pending_closed", true))
				b["mech_timer"] = -1


func spawn_item(kind: String, item_name: String, mat: int, x: int, y: int, z: int, extra: Dictionary = {}) -> Dictionary:
	# Genuine item.flags/flags2 records (item_flags.gd: 32 named
	# fields dense 0..31, flags2 4 named + 28 numeric bits). An
	# override naming an unknown flag stages nothing at all.
	var flag_overrides: Variant = extra.get("flags", {})
	var flag2_overrides: Variant = extra.get("flags2", {})
	# Genuine material.flags record (material_flags.gd: 74
	# named fields, bit 73 unnamed) for an item staged with a
	# held material_id. An unknown material_id stages nothing
	# at all, like an unknown flag override.
	var material_id := str(extra.get("material_id", ""))
	var material_record: Dictionary = {}
	if material_id != "":
		material_record = MaterialFlagsOwner.sample_record(
			material_id)
		if material_record.is_empty():
			return {}
	# Genuine armor/clothing itemdef (armor_clothing_types.gd:
	# 38 standard defs across armor/helms/gloves/shoes/pants).
	# An itemdef_id outside the table stages nothing at all,
	# like an unknown material_id. Generated civ-variant defs
	# are not held yet -- PARTIAL.
	var itemdef_id := str(extra.get("itemdef_id", ""))
	var itemdef_record: Dictionary = {}
	if itemdef_id != "":
		itemdef_record = ArmorClothingTypesOwner.get_def(
			itemdef_id)
		if itemdef_record.is_empty():
			return {}
	# Genuine item_type enum (item_types.gd: 92 keys
	# NONE=-1 .. BRANCH=90). An explicit item_type
	# outside the enum, or one contradicting a held
	# armor/clothing itemdef, stages nothing at all.
	var explicit_item_type := str(extra.get("item_type", ""))
	if explicit_item_type != "":
		if not ItemTypesOwner.is_valid_type(explicit_item_type):
			return {}
		if not itemdef_record.is_empty() and explicit_item_type \
				!= str(itemdef_record["item_type"]):
			return {}
	# Genuine gem materials (gem_types.gd: 127 IS_GEM
	# inorganics recorded, 4 held as OSDF materials).
	# A gem_id that is absent (OPAL), recorded but not
	# held (AMETHYST), or contradicting the held
	# material int stages nothing at all.
	var gem_id := str(extra.get("gem_id", ""))
	if gem_id != "":
		if not GemTypesOwner.is_held_gem(gem_id) \
				or GemTypesOwner.held_material(gem_id) != mat:
			return {}
	if not flag_overrides is Dictionary \
			or not flag2_overrides is Dictionary \
			or ItemFlagsOwner.make_flags(flag_overrides).is_empty() \
			or ItemFlagsOwner.make_flags2(flag2_overrides).is_empty():
		return {}
	var iid: int = next_item_id
	next_item_id += 1
	var item: Dictionary = {
		"id": iid,
		"kind": kind,
		"name": item_name,
		"material": mat,
		"x": x,
		"y": y,
		"z": z,
		"carried_by": 0,
	}
	for k in extra.keys():
		item[k] = extra[k]
	item["flags"] = ItemFlagsOwner.make_flags(flag_overrides)
	item["flags2"] = ItemFlagsOwner.make_flags2(flag2_overrides)
	# The existing artifact/forbidden extras are the same state
	# the genuine flags record; keep both readings in sync.
	if bool(extra.get("artifact", false)):
		(item["flags"] as Dictionary)["artifact"] = true
	if bool(extra.get("forbidden", false)):
		(item["flags"] as Dictionary)["forbid"] = true
	if not material_record.is_empty():
		item["material_id"] = material_id
		item["material_value"] = int(
			material_record["material_value"])
		item["material_flags"] = material_record["flags"]
	if gem_id != "":
		item["gem_id"] = gem_id
		item["gem_material_value"] = \
			GemTypesOwner.material_value(gem_id)
	if not itemdef_record.is_empty():
		item["itemdef_id"] = itemdef_id
		item["itemdef_category"] = str(
			itemdef_record["category"])
		item["item_type"] = str(itemdef_record["item_type"])
		item["armorlevel"] = int(
			itemdef_record["armorlevel"])
		item["itemdef_props"] = (
			itemdef_record["props"] as Dictionary).duplicate()
	items.append(item)
	items_by_id[iid] = item
	world.add_item_occupant(x, y, z, iid)
	return item


func pickup_item(c: Dictionary, item_id: int) -> bool:
	var item: Dictionary = get_item_by_id(item_id)
	if item.is_empty() or int(item["carried_by"]) != 0:
		return false
	world.remove_item_occupant(int(item["x"]), int(item["y"]), int(item["z"]), item_id)
	item["carried_by"] = int(c["id"])
	if ItemFlagsOwner.is_valid_flags(item.get("flags")):
		(item["flags"] as Dictionary)["on_ground"] = false
		(item["flags"] as Dictionary)["in_inventory"] = true
	c["carrying_item_id"] = item_id
	return true


func drop_item(c: Dictionary, x: int, y: int, z: int) -> bool:
	var item_id: int = int(c.get("carrying_item_id", 0))
	if item_id <= 0:
		return false
	var item: Dictionary = get_item_by_id(item_id)
	c["carrying_item_id"] = 0
	if item.is_empty():
		return false
	item["carried_by"] = 0
	if ItemFlagsOwner.is_valid_flags(item.get("flags")):
		(item["flags"] as Dictionary)["on_ground"] = true
		(item["flags"] as Dictionary)["in_inventory"] = false
	item["x"] = x
	item["y"] = y
	item["z"] = z
	world.add_item_occupant(x, y, z, item_id)
	return true


func spawn_building(kind: String, b_name: String, mat: int, x: int, y: int, z: int, extra: Dictionary = {}) -> Dictionary:
	# Genuine building.flags record (building_flags.gd: 7 named
	# fields, exists=true for a placed building). An override
	# naming an unknown flag stages nothing at all.
	var flag_overrides: Variant = extra.get("flags", {})
	if not flag_overrides is Dictionary \
			or BuildingFlagsOwner.make_flags(flag_overrides).is_empty():
		return {}
	# Genuine building subtype (building_types.gd: 8 subtype
	# enums, 146 keys). A subtype_enum/subtype pair outside
	# the measured tables, a pair that does not belong to
	# this kind's genuine building_type, or a custom raw id
	# that is not measured stages nothing at all.
	var subtype_enum := str(extra.get("subtype_enum", ""))
	var subtype := str(extra.get("subtype", ""))
	var custom_building_id := str(
		extra.get("custom_building_id", ""))
	var genuine_type := BuildingFlagsOwner.type_name_for_kind(kind)
	if (subtype_enum == "") != (subtype == ""):
		return {}
	if subtype_enum != "":
		if not BuildingTypesOwner.is_valid_subtype(
				subtype_enum, subtype):
			return {}
		if str(BuildingTypesOwner.TYPE_SUBTYPE_ENUM.get(
				genuine_type, "")) != subtype_enum:
			return {}
		if not BuildingTypesOwner.is_valid_custom(
				subtype_enum, subtype, custom_building_id):
			return {}
	elif custom_building_id != "":
		return {}
	var bid: int = next_building_id
	next_building_id += 1
	var b: Dictionary = {
		"id": bid,
		"kind": kind,
		"name": b_name,
		"base_name": b_name,
		"custom_name": "",
		"material": mat,
		"x": x,
		"y": y,
		"z": z,
	}
	for k in extra.keys():
		b[k] = extra[k]
	b["building_type"] = genuine_type
	if subtype_enum != "":
		b["subtype_value"] = BuildingTypesOwner.subtype_value(
			subtype_enum, subtype)
	b["flags"] = BuildingFlagsOwner.make_flags(flag_overrides)
	var fp: Vector2i = GlyphTable.get_building_footprint(b)
	b["w"] = fp.x
	b["h"] = fp.y
	buildings.append(b)
	buildings_by_id[bid] = b
	for dy in range(fp.y):
		for dx in range(fp.x):
			if world.in_bounds(x + dx, y + dy, z):
				world.add_building_occupant(x + dx, y + dy, z, bid)
	if kind == "nest_box":
		ensure_nest_claim(bid)
	if kind == "workshop":
		ensure_workshop_profile(bid)
	if kind == "trade_depot":
		ensure_trade_depot_record(bid)
	return b


## Write one named genuine building flag (building_flags.gd)
## on a live building. Returns false, changing nothing, for an
## unknown building or flag name. Record surface only: no
## behaviour behind site_blocked/room_collision/justice/
## almost_deleted/in_update/from_worldgen is simulated yet.
func set_building_flag(bid: int, flag_name: String, value: bool) -> bool:
	var b: Dictionary = get_building_by_id(bid)
	if b.is_empty() or BuildingFlagsOwner.flag_bit(flag_name) < 0:
		return false
	var record: Variant = b.get("flags")
	if not BuildingFlagsOwner.is_valid_flags(record):
		record = BuildingFlagsOwner.make_flags()
		b["flags"] = record
	(record as Dictionary)[flag_name] = value
	return true


## Live building census in the genuine readback shape
## (building_flags.gd census()): total, distinct genuine
## types, by-type, exists_true, per-flag true counts.
func building_flag_census() -> Dictionary:
	return BuildingFlagsOwner.census(buildings)


## Live building type/subtype census (building_types.gd):
## held buildings by genuine building_type and by measured
## subtype, plus the exact subtype-table sizes. The recorded
## genuine 1 existing Workshop:Carpenters and 2 custom
## workshops / 0 custom furnaces stay labelled in the owner
## and are never presented as these counts; nothing is
## placed or operated by this surface -- PARTIAL.
func building_type_census() -> Dictionary:
	var held := BuildingTypesOwner.held_census(buildings)
	return {
		"building_types": BuildingFlagsOwner.building_type_count(),
		"subtype_enums": BuildingTypesOwner.SUBTYPE_ENUMS.size(),
		"subtype_keys": BuildingTypesOwner.subtype_keys_total(),
		"custom_workshops": BuildingTypesOwner.CUSTOM_WORKSHOPS.size(),
		"custom_furnaces": BuildingTypesOwner.CUSTOM_FURNACES.size(),
		"held_total": int(held["total"]),
		"held_distinct_types": int(held["distinct_types"]),
		"held_by_type": held["by_type"],
		"held_subtyped": int(held["subtyped"]),
		"held_by_subtype": held["by_subtype"],
		"held_bad": int(held["bad"]),
	}


## Live magma-sea / hell census (magma_sea_hell.gd): held
## tiles by stratum band (underworld, magma sea, cavern,
## stone, soil, surface, sky) with magma-liquid, deep-open,
## slade, obsidian and adamantine held counts, plus the
## recorded genuine feature/band totals labelled recorded.
## OSDF holds no map-feature records, no raw-adamantine
## tubes/veins and no magma-material tiles, and its depth
## is compressed against genuine 197 -- PARTIAL, named in
## the owner; nothing is staged by this surface.
func magma_sea_hell_census() -> Dictionary:
	var held := MagmaSeaHellOwner.held_census(world)
	held["genuine_features_total"] = int(
		MagmaSeaHellOwner.GENUINE_CENSUS["features_total"])
	held["genuine_deep_tubes"] = int(
		MagmaSeaHellOwner.GENUINE_CENSUS["deep_tubes"])
	held["genuine_magma_material_sampled"] = int(
		MagmaSeaHellOwner.GENUINE_CENSUS[
			"magma_material_sampled"])
	held["genuine_map_depth"] = int(
		MagmaSeaHellOwner.GENUINE_CENSUS["map_depth"])
	held["genuine_surface_z"] = int(
		MagmaSeaHellOwner.GENUINE_CENSUS["surface_z"])
	return held


## Live caverns / underground census
## (caverns_underground.gd): held cavern tiles and fungi
## flora per cavern z-level, whole-map flora/water totals,
## held creatures currently in the cavern band (counted,
## never staged), plus the recorded genuine feature/plant/
## sampled totals labelled recorded. OSDF holds no
## map-feature records and no magma-material tiles, and
## its cavern stack is compressed against genuine 197
## levels -- PARTIAL, named in the owner; nothing is
## staged by this surface.
func caverns_underground_census() -> Dictionary:
	var held := CavernsUndergroundOwner.held_census(world)
	var in_cavern := 0
	for c in creatures:
		if bool(c.get("alive", true)) \
				and int(c.get("z", -1)) >= world.z_cavern_min \
				and int(c.get("z", -1)) <= world.z_cavern_max:
			in_cavern += 1
	held["creatures_in_cavern"] = in_cavern
	held["genuine_features_total"] = int(
		CavernsUndergroundOwner.GENUINE_CENSUS[
			"features_total"])
	held["genuine_features_subterranean"] = int(
		CavernsUndergroundOwner.GENUINE_CENSUS[
			"features_subterranean"])
	held["genuine_plants_total"] = int(
		CavernsUndergroundOwner.GENUINE_CENSUS["plants_total"])
	held["genuine_plants_underground"] = int(
		CavernsUndergroundOwner.GENUINE_CENSUS[
			"plants_underground"])
	held["genuine_water_sampled"] = int(
		CavernsUndergroundOwner.GENUINE_CENSUS[
			"water_sampled"])
	held["genuine_magma_material_sampled"] = int(
		CavernsUndergroundOwner.GENUINE_CENSUS[
			"magma_material_sampled"])
	held["genuine_map_depth"] = int(
		CavernsUndergroundOwner.GENUINE_CENSUS["map_depth"])
	held["genuine_surface_z"] = int(
		CavernsUndergroundOwner.GENUINE_CENSUS["surface_z"])
	return held


## Live embark wagon / loadout census
## (embark_wagon_loadout.gd): held founders, wagon
## building, in-wagon bought items by kind/name, bought
## animals, trader/contained/on-ground flags and embark
## site, plus the recorded genuine post-embark census
## labelled recorded. OSDF's held scene is a fresh Play
## Now embark (wagon present, loadout inside it); genuine
## recorded wagons 0 / trader_flag 272 / stock 1285 are
## the post-embark fort the wagon did not survive in --
## PARTIAL, named in the owner; nothing is staged by
## this surface.
func embark_wagon_loadout_census() -> Dictionary:
	var held := EmbarkWagonLoadoutOwner.held_census(self)
	var loadout: Dictionary = EmbarkLoadoutOwner.census()
	held["pool_points"] = int(loadout["pool"])
	held["default_loadout_cost"] = int(loadout["default_cost"])
	held["opening_points"] = int(loadout["opening"])
	held["default_items_cost"] = int(loadout["items_cost"])
	held["default_animals_cost"] = int(loadout["animals_cost"])
	held["genuine_citizens"] = int(
		EmbarkWagonLoadoutOwner.GENUINE_CENSUS["citizens"])
	held["genuine_wagons"] = int(
		EmbarkWagonLoadoutOwner.GENUINE_CENSUS["wagons"])
	held["genuine_items"] = int(
		EmbarkWagonLoadoutOwner.GENUINE_CENSUS["items_baseline"])
	held["genuine_distinct_types"] = int(
		EmbarkWagonLoadoutOwner.GENUINE_CENSUS["distinct_types"])
	held["genuine_trader_flag"] = int(
		EmbarkWagonLoadoutOwner.GENUINE_CENSUS["trader_flag"])
	held["genuine_units_total"] = int(
		EmbarkWagonLoadoutOwner.GENUINE_CENSUS["units_total"])
	return held


## Live item-type census (item_types.gd): held items
## only, by genuine item_type (92-key enum), plus the
## recorded genuine itemdef counts (16 categories, 522
## definitions) and stock (1285 items / 35 types)
## labelled recorded. OSDF does not generate the 522
## definitions or the post-embark stock population
## here -- PARTIAL, named in the owner; nothing is
## staged by this surface.
func item_types_census() -> Dictionary:
	var held := ItemTypesOwner.held_census(items)
	var defs := ItemTypesOwner.recorded_def_census()
	held["item_types"] = ItemTypesOwner.ITEM_TYPES.size()
	held["recorded_categories"] = int(defs["categories"])
	held["recorded_nonempty_categories"] = int(
		defs["nonempty_categories"])
	held["recorded_definitions"] = int(defs["definitions"])
	held["recorded_defs_by_category"] = defs["by_category"]
	held["recorded_tools_by_type"] = int(
		defs["tools_by_type"])
	held["genuine_items"] = int(
		ItemTypesOwner.GENUINE_CENSUS["items_baseline"])
	held["genuine_distinct_types"] = int(ItemTypesOwner
		.GENUINE_CENSUS["distinct_types_baseline"])
	held["genuine_items_after"] = int(
		ItemTypesOwner.GENUINE_CENSUS["items_after"])
	return held


## Live gem census (gem_types.gd): held gem items and
## held gem-material tiles only, plus the recorded
## genuine 127 IS_GEM inorganics of 307, value buckets
## and stock 0/0/0 labelled recorded. Only 4 of the
## 127 gems are held OSDF materials; the other 123,
## cutting/encrusting and gem item value computation
## are not reproduced here -- PARTIAL, named in the
## owner; nothing is staged by this surface.
func gem_types_census() -> Dictionary:
	var held := GemTypesOwner.held_census(items)
	var tiles := GemTypesOwner.tile_census(world.material)
	held["tiles"] = int(tiles["tiles"])
	held["tiles_by_gem"] = tiles["tiles_by_gem"]
	held["gem_types"] = GemTypesOwner.GEM_IDS.size()
	held["held_gem_materials"] = \
		GemTypesOwner.HELD_MATERIALS.size()
	held["recorded_buckets"] = \
		GemTypesOwner.VALUE_BUCKETS.duplicate()
	held["genuine_gems"] = int(
		GemTypesOwner.GENUINE_CENSUS["gems"])
	held["genuine_inorganics"] = int(
		GemTypesOwner.GENUINE_CENSUS["inorganics"])
	return held


## Live falling-object census (falling_object_damage.gd):
## held items/creatures only, plus the recorded genuine
## staged scene (7 citizens, slab 9->0, dust flows 41,
## boulders descended 0/2 in 1 tick) labelled recorded.
## Item gravity and slab collapse run live; boulder
## impact damage is recorded, never invented -- PARTIAL,
## named in the owner; nothing is staged by this surface.
func falling_object_census() -> Dictionary:
	var held := FallingObjectOwner.held_census(
		items, creatures)
	var dust_tiles := 0
	var dust_amount := 0
	for idx in world.tile_contaminants:
		for entry in world.tile_contaminants[idx]:
			if str(entry.get("type", "")) == "dust":
				dust_tiles += 1
				dust_amount += int(entry.get("amount", 0))
	held["dust_tiles"] = dust_tiles
	held["dust_amount"] = dust_amount
	var collapse_anns := 0
	for a in announcements:
		if str(a.get("text", "")) == str(
				FallingObjectOwner.GENUINE_CENSUS[
					"collapse_announcement"]):
			collapse_anns += 1
	held["collapse_announcements"] = collapse_anns
	held["recorded"] = \
		FallingObjectOwner.GENUINE_CENSUS.duplicate()
	return held


## Live creature-raw census in the genuine readback shape
## (creature_flags.gd census()): total raws, total castes,
## per-flag true counts both banks, nonzero flag counts.
## Registry holds the 5 measured civilised samples; the
## full 922-raw / 1673-caste population is not loaded yet.
func creature_flag_census() -> Dictionary:
	return CreatureFlagsOwner.census(creature_raws)


func get_creature_raw(race: String) -> Dictionary:
	return CreatureFlagsOwner.raw_by_id(creature_raws, race)


## Stage one historical entity in the genuine type/flag shape
## (entity_flags.gd). An explicit id >= 0 is kept (measured
## samples); id -1 assigns the next free id. Returns {},
## staging nothing, for an unknown type, unknown flag name
## or a duplicate id. Record surface only: founding,
## dissolution, alliance, war and flag behaviour are not
## simulated yet, and worldgen does not populate the store.
func add_historical_entity(type_name_: String,
		entity_name: String, true_names: Array = [],
		entity_id: int = -1) -> Dictionary:
	var eid := entity_id
	if eid < 0:
		eid = next_historical_entity_id
	for e in historical_entities:
		if int(e.get("id", -1)) == eid:
			return {}
	var record := EntityFlagsOwner.make_entity(eid, type_name_,
		entity_name, true_names)
	if record.is_empty():
		return {}
	historical_entities.append(record)
	next_historical_entity_id = maxi(
		next_historical_entity_id, eid + 1)
	return record


func get_historical_entity(entity_id: int) -> Dictionary:
	for e in historical_entities:
		if int(e.get("id", -1)) == entity_id:
			return e
	return {}


## Write one measured instance flag on a live historical
## entity. Returns false, changing nothing, for an unknown
## entity or flag name. No behaviour sits behind it yet.
func set_historical_entity_flag(entity_id: int,
		flag_name: String, value: bool) -> bool:
	var e := get_historical_entity(entity_id)
	if e.is_empty() \
			or not EntityFlagsOwner.INSTANCE_FLAGS.has(flag_name):
		return false
	(e["flags"] as Dictionary)[flag_name] = value
	return true


## Stage one entity raw validated against the 73 genuine raw
## flags (entity_flags.gd). Returns {}, staging nothing, for
## an empty/duplicate code or an unknown raw flag name.
func add_entity_raw(code: String,
		true_names: Array = []) -> Dictionary:
	for r in entity_raws:
		if str(r.get("code", "")) == code:
			return {}
	var record := EntityFlagsOwner.make_raw(code, true_names)
	if record.is_empty():
		return {}
	entity_raws.append(record)
	return record


## Live historical-entity census in the genuine readback
## shape (entity_flags.gd census()): total, distinct types,
## by-type, with-flags-by-type, distinct flags, any-flag
## count, per-flag true counts, first sample per type.
func historical_entity_census() -> Dictionary:
	return EntityFlagsOwner.census(historical_entities)


func entity_raw_census() -> Dictionary:
	return EntityFlagsOwner.raw_census(entity_raws)


## Stage one historical figure in the genuine measured
## shape (historical_figure_flags.gd): race, born/died
## years (died_year=-1 is alive), civ_id and the 13 measured
## present-in-scene flags. An explicit id >= 0 is kept
## (measured samples); id -1 assigns the next free id.
## Returns {}, staging nothing, for an empty race, a death
## year before the birth year, an unknown flag name or a
## duplicate id. Record surface only: worldgen does not
## populate the store, and culling, quest, deity and every
## other flag behaviour are not simulated yet.
func add_historical_figure(race: String, born_year: int,
		died_year: int, civ_id: int,
		true_names: Array = [],
		figure_id: int = -1) -> Dictionary:
	var fid := figure_id
	if fid < 0:
		fid = next_historical_figure_id
	for f in historical_figures:
		if int(f.get("id", -1)) == fid:
			return {}
	var record := HistoricalFigureFlagsOwner.make_figure(
		fid, race, born_year, died_year, civ_id, true_names)
	if record.is_empty():
		return {}
	historical_figures.append(record)
	next_historical_figure_id = maxi(
		next_historical_figure_id, fid + 1)
	return record


func get_historical_figure(figure_id: int) -> Dictionary:
	for f in historical_figures:
		if int(f.get("id", -1)) == figure_id:
			return f
	return {}


## Write one measured flag on a live historical figure.
## Returns false, changing nothing, for an unknown figure or
## flag name. No behaviour sits behind it yet.
func set_historical_figure_flag(figure_id: int,
		flag_name: String, value: bool) -> bool:
	var f := get_historical_figure(figure_id)
	if f.is_empty() or not HistoricalFigureFlagsOwner \
			.INSTANCE_FLAGS.has(flag_name):
		return false
	(f["flags"] as Dictionary)[flag_name] = value
	return true


## Live historical-figure census in the genuine readback
## shape (historical_figure_flags.gd census()): total,
## alive/dead split, distinct flags, any-flag count,
## per-flag true counts, per-race counts, first samples.
func historical_figure_census() -> Dictionary:
	return HistoricalFigureFlagsOwner.census(
		historical_figures)


func remove_building_by_id(bid: int) -> bool:
	if not buildings_by_id.has(bid):
		return false
	var b: Dictionary = buildings_by_id[bid]
	# Genuine exists flag clears on removal; almost_deleted
	# lifecycle/sweep is not simulated yet (building_flags.gd).
	if BuildingFlagsOwner.is_valid_flags(b.get("flags")):
		(b["flags"] as Dictionary)["exists"] = false
	var bx: int = int(b["x"])
	var by: int = int(b["y"])
	var bz: int = int(b["z"])
	var bw: int = maxi(1, int(b.get("w", 1)))
	var bh: int = maxi(1, int(b.get("h", 1)))
	if str(b.get("kind", "")) == "nest_box":
		var claim: Dictionary = get_nest_claim(bid)
		if not claim.is_empty():
			claim["removed"] = true
			claim["accessible"] = false
			claim["claim_state"] = "removed"
	if str(b.get("kind", "")) == "workshop":
		for i in range(workshop_profiles.size() - 1, -1, -1):
			if int(workshop_profiles[i].get("building_id", 0)) == bid:
				workshop_profiles.remove_at(i)
	for dy in range(bh):
		for dx in range(bw):
			if world.in_bounds(bx + dx, by + dy, bz):
				world.remove_building_occupant(bx + dx, by + dy, bz, bid)
	buildings_by_id.erase(bid)
	for i in range(buildings.size() - 1, -1, -1):
		if int(buildings[i]["id"]) == bid:
			buildings.remove_at(i)
			break
	add_announcement("Removed %s at (%d,%d,Z%d)." % [str(b.get("name", "Building")), bx, by, bz], CP437.YELLOW)
	return true


func get_items_in_building(bld: Dictionary) -> Array[Dictionary]:
	var res: Array[Dictionary] = []
	if bld.is_empty() or world == null:
		return res
	var bx: int = int(bld["x"])
	var by: int = int(bld["y"])
	var bz: int = int(bld["z"])
	var bw: int = maxi(1, int(bld.get("w", 1)))
	var bh: int = maxi(1, int(bld.get("h", 1)))
	var seen: Dictionary = {}
	for dy in range(bh):
		for dx in range(bw):
			if not world.in_bounds(bx + dx, by + dy, bz):
				continue
			for iid_v in world.get_items_at(bx + dx, by + dy, bz):
				var iid: int = int(iid_v)
				if seen.has(iid):
					continue
				seen[iid] = true
				var it: Dictionary = get_item_by_id(iid)
				if not it.is_empty():
					res.append(it)
	return res


func _reveal_from_action(x: int, y: int, z: int, include_below: bool = false, include_above: bool = false, actor: Dictionary = {}) -> Dictionary:
	var res: Dictionary = world.reveal_tile_and_neighbors(x, y, z, include_below, include_above, buildings_by_id)
	var breached: Array = res.get("breached_biomes", [])
	var ents: Array = []
	if not actor.is_empty():
		ents.append(_make_entity_ref(int(actor.get("id", 0)), str(actor.get("name", "Dwarf")), "creature"))
	for bid_v in breached:
		var bid: int = int(bid_v)
		if discovered_features.has(bid):
			continue
		discovered_features[bid] = true
		if bid == SimWorld.BIOME_CAVERN:
			emit_catalogue_announcement("FEATURE_DISCOVERY", {}, Vector3i(x, y, z), ents)
		elif bid == SimWorld.BIOME_MAGMA_SEA:
			emit_catalogue_announcement("STRUCK_MAGMA", {}, Vector3i(x, y, z), ents)
		elif bid == SimWorld.BIOME_UNDERWORLD:
			emit_catalogue_announcement("UNDERWORLD_BREACH", {}, Vector3i(x, y, z), ents)
	return res


## Creature vision query: creatures can only see revealed tiles within vision range.
func can_creature_see_tile(c: Dictionary, x: int, y: int, z: int, max_range: int = 16) -> bool:
	if c.is_empty() or not world.in_bounds(x, y, z):
		return false
	if not world.is_revealed(x, y, z):
		return false
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var dz: int = z - cz
	if abs(dz) > 1:
		return false
	if dz == -1:
		if not world.is_revealed(x, y, cz) or world.shape[world.idx(x, y, cz)] != SimWorld.SHAPE_OPEN_SPACE:
			return false
	elif dz == 1:
		if world.shape[world.idx(x, y, z)] != SimWorld.SHAPE_OPEN_SPACE:
			return false
	return (abs(x - cx) + abs(y - cy)) <= max_range


## Returns all other creatures visible to `c` (strictly respecting revealed state).
func get_visible_creatures_for(c: Dictionary, max_range: int = 16) -> Array[Dictionary]:
	var visible: Array[Dictionary] = []
	if c.is_empty():
		return visible
	var self_id: int = int(c["id"])
	for other in creatures:
		if int(other["id"]) == self_id:
			continue
		if can_creature_see_tile(c, int(other["x"]), int(other["y"]), int(other["z"]), max_range):
			visible.append(other)
	return visible


func _set_creature_pos(c: Dictionary, nx: int, ny: int, nz: int) -> void:
	var ox: int = int(c["x"])
	var oy: int = int(c["y"])
	var oz: int = int(c["z"])
	if ox == nx and oy == ny and oz == nz:
		return
	var cid: int = int(c["id"])
	c["x"] = nx
	c["y"] = ny
	c["z"] = nz
	world.move_creature_occupant(ox, oy, oz, nx, ny, nz, cid)
	if str(c.get("faction", "fortress")) == "fortress":
		var sh: int = world.shape[world.idx(nx, ny, nz)]
		var see_below: bool = (sh == SimWorld.SHAPE_STAIRS_DOWN or sh == SimWorld.SHAPE_STAIRS_UPDOWN)
		var see_above: bool = (sh == SimWorld.SHAPE_STAIRS_UP or sh == SimWorld.SHAPE_STAIRS_UPDOWN or sh == SimWorld.SHAPE_RAMP)
		_reveal_from_action(nx, ny, nz, see_below, see_above, c)


## VERIFY-35.17 stress accumulation, measured genuine
## sequential-48 v15/v22 plus earlier probes, PARTIAL:
## founder jump means 588.2 to 602.5, window means
## 594.5 to 617.3; supplied jump means 139.8 to 156.9,
## window means 158.4 to 206.2; crossing death 37 to 44
## at spacing 3000; uninduced 286 to final 167 over
## 20000 ticks (max 302 rise unmodelled). Model: a
## witnessed discovered citizen death adds the jump at
## once plus a smaller accrual released 1 per 60 ticks,
## so window exceeds jump as measured; decay is 1 per
## 168 ticks, giving 286 to 167 in 20000 ticks. Known
## scale needs live relationship data (spouse_id,
## relationship_ids, or both embark founders); every
## other citizen death is stranger scale, because
## friendship/tenure formation is not live yet, PARTIAL.
## Sight, sleep, distance, simultaneity discount
## (6 simultaneous max 2981, 431.5 per death), pet and
## non-dwarf deaths (mixed implied negative), thought
## identity and expiry internals stay PARTIAL.
const STRESS_KNOWN_JUMP := 590
const STRESS_KNOWN_ACCRUAL := 15
const STRESS_STRANGER_JUMP := 150
const STRESS_STRANGER_ACCRUAL := 40
const STRESS_DECAY_TICKS := 168
const STRESS_ACCRUAL_TICKS := 60
const STRESS_MAX := 100000 # interim safety clamp, unmeasured


static func clamp_stress(v: int) -> int:
	return clampi(v, 0, STRESS_MAX)


func stress_death_known(witness: Dictionary,
		deceased: Dictionary) -> bool:
	var did: int = int(deceased.get("id", 0))
	if did > 0 and int(witness.get("spouse_id", 0)) == did:
		return true
	var rel: Array = witness.get("relationship_ids", [])
	if did > 0 and rel.has(did):
		return true
	return bool(witness.get("founder", false)) \
		and bool(deceased.get("founder", false))


## Every living fortress dwarf learns of a discovered
## citizen death through the announcement path and
## accumulates measured-scale stress. Returns the
## witness count. Undiscovered deaths add nothing
## until discover_corpse announces them.
func apply_witnessed_citizen_death_stress(
		deceased: Dictionary) -> int:
	var did: int = int(deceased.get("id", 0))
	var witnesses := 0
	for c in creatures:
		if int(c.get("id", 0)) == did:
			continue
		if not is_citizen_hint(c):
			continue
		var known: bool = stress_death_known(c, deceased)
		var jump: int = STRESS_KNOWN_JUMP if known \
			else STRESS_STRANGER_JUMP
		var accrual: int = STRESS_KNOWN_ACCRUAL if known \
			else STRESS_STRANGER_ACCRUAL
		c["stress"] = clamp_stress(
			int(c.get("stress", 0)) + jump)
		c["stress_pending"] = maxi(0,
			int(c.get("stress_pending", 0)) + accrual)
		witnesses += 1
	return witnesses


## One tick of stress accrual release and decay.
## Called from step_tick; gates drive it directly to
## simulate measured spacing without full sim steps.
func _step_stress_tick() -> void:
	var release: bool = tick % STRESS_ACCRUAL_TICKS == 0
	var decay: bool = tick % STRESS_DECAY_TICKS == 0
	if not release and not decay:
		return
	for c in creatures:
		if not is_citizen_hint(c):
			continue
		var stress: int = int(c.get("stress", 0))
		var pending: int = int(c.get("stress_pending", 0))
		if release and pending > 0:
			pending -= 1
			stress += 1
		if decay and stress > 0:
			stress -= 1
		c["stress"] = clamp_stress(stress)
		c["stress_pending"] = maxi(0, pending)


## Ensure a citizen holds need/emotion records (old
## saves and any spawn path that missed them). Returns
## the live needs array; non-citizens get [].
func ensure_needs(c: Dictionary) -> Array:
	if not is_citizen_hint(c):
		return []
	if not (c.get("needs") is Array) \
			or (c["needs"] as Array).is_empty():
		c["needs"] = NeedsThoughtsOwner.generate_needs(
			int(c.get("id", 0)))
	if not (c.get("emotions") is Array):
		c["emotions"] = []
	return c["needs"]


## Satisfy one need by type: focus set to +400, the
## fillneeds.lua value. Returns false when the citizen
## does not hold that need. Eat/drink counter resets
## call this live for EatGoodMeal/DrinkAlcohol.
func satisfy_need(c: Dictionary, need_id: String) -> bool:
	for rec_v in ensure_needs(c):
		var rec: Dictionary = rec_v
		if str(rec.get("id", "")) == need_id:
			rec["focus_level"] = \
				NeedsThoughtsOwner.FOCUS_SATISFIED
			return true
	return false


## Record one emotion/thought on a citizen in the
## genuine staged shape. Thought generation from live
## events is not modelled yet -- PARTIAL; this is the
## record surface staging and future events write to.
func add_thought(c: Dictionary, emotion_type: String,
		thought: String, strength: int = 50,
		severity: int = 50) -> Dictionary:
	ensure_needs(c)
	if not (c.get("emotions") is Array):
		return {}
	var emo: Dictionary = NeedsThoughtsOwner.make_emotion(
		emotion_type, thought, strength, severity, tick)
	(c["emotions"] as Array).append(emo)
	return emo


## M1 need-based stress thoughts (PARTIAL, FULL 0).
## Batch 244 pins: hunger/thirst/drowsiness thoughts
## occur, unmet needs add a little stress, meeting
## needs reduces it; STRESS_VULNERABILITY 0:45:100
## shipped. Drink leg measured genuine 0.47.05
## 2026-12-23 (hunger-thirst-thresholds DFHack):
## IRRITATION/Thirsty strength 6 (12 one citizen)
## severity 0 added at thirst exactly 35000, no
## Thirsty thought at decide 22000 or severe 50000
## while a drink job runs. Hunger/drowsiness episode
## triggers still reuse DECIDE interim. Interim 50
## pending / 50 relief stress. One thought per unmet
## episode per need; crossing back below the trigger
## clears the thought and relieves stress.
const THIRST_THOUGHT_AT := 35000 # genuine measured 2026-12-23
const NEED_STRESS_PENDING := 50 # interim, unproven
const NEED_STRESS_RELIEF := 50 # interim, unproven


func _step_need_stress_thoughts(c: Dictionary) -> void:
	if not is_citizen_hint(c) or not bool(c.get("alive", true)):
		return
	if not (c.get("need_stress_active") is Dictionary):
		c["need_stress_active"] = {}
	var active: Dictionary = c["need_stress_active"]
	# [key, counter, trigger, thought, emotion, strength, severity]
	var specs := [
		["hunger", "hunger_counter", R7Owner.HUNGER_DECIDE,
			"hungry", "Discomfort", 50, 50],
		["thirst", "thirst_counter", THIRST_THOUGHT_AT,
			"Thirsty", "IRRITATION", 6, 0],
		["drowsiness", "drowsiness_counter",
			R7Owner.DROWSINESS_DECIDE, "drowsy",
			"Discomfort", 50, 50],
	]
	for spec in specs:
		var key: String = spec[0]
		var counter: int = int(c.get(spec[1], 0))
		if counter >= int(spec[2]):
			# Thought presence is authoritative: a thought
			# cleared elsewhere (consume) while the counter
			# is still due refires instead of going stale.
			var has_thought := false
			for e in c.get("emotions", []):
				if str(e.get("thought", "")) == spec[3]:
					has_thought = true
			if not has_thought:
				add_thought(c, spec[4], spec[3], int(spec[5]), int(spec[6]))
			if not has_thought or not bool(active.get(key, false)):
				active[key] = true
				c["stress_pending"] = int(
					c.get("stress_pending", 0)) + NEED_STRESS_PENDING
		elif bool(active.get(key, false)):
			active[key] = false
			c["stress_pending"] = maxi(0, int(
				c.get("stress_pending", 0)) - NEED_STRESS_PENDING)
			c["stress"] = clamp_stress(int(c.get("stress", 0))
				- NEED_STRESS_RELIEF)
			if c.get("emotions") is Array:
				var kept: Array = []
				for e in c["emotions"]:
					if str(e.get("thought", "")) != spec[3]:
						kept.append(e)
				c["emotions"] = kept


## One tick of needs/thoughts: focus decays 1 per 70
## ticks toward the -1207-per-need_level floor read
## exact in the genuine census (rate measured genuine
## 2026-12-23: DrinkAlcohol focus -86 over 6029 ticks
## on 6 citizens = 1 per 70 ticks), emotions
## age in ticks and are held (expiry unmodelled).
## Called from step_tick beside _step_stress_tick.
func _step_needs_tick() -> void:
	var decay_due: bool = tick % NeedsThoughtsOwner.FOCUS_DECAY_TICKS == 0
	for c in creatures:
		if not is_citizen_hint(c) \
				or not bool(c.get("alive", true)):
			continue
		if decay_due:
			for rec_v in ensure_needs(c):
				var rec: Dictionary = rec_v
				var floor_v: int = NeedsThoughtsOwner.focus_floor(
					int(rec.get("need_level", 1)))
				rec["focus_level"] = maxi(floor_v,
					int(rec.get("focus_level", 0)) - 1)
		for emo_v in c.get("emotions", []):
			var emo: Dictionary = emo_v
			emo["age_ticks"] = int(emo.get("age_ticks", 0)) + 1


## Live needs/thoughts/stress census
## (needs_thoughts_stress.gd): held citizens and their
## need/emotion records only, plus the recorded genuine
## staged scene (7 citizens, 144 needs, 71 emotions,
## staged focus -500/stress 50286 decaying to -514/
## 50263) labelled recorded. Facet-driven need
## selection, thought generation and emotion expiry
## are not modelled -- PARTIAL, named in the owner.
func needs_thoughts_census() -> Dictionary:
	for c in creatures:
		ensure_needs(c)
	var held := NeedsThoughtsOwner.held_census(creatures)
	held["recorded"] = \
		NeedsThoughtsOwner.GENUINE_CENSUS.duplicate(true)
	return held


## Ensure a citizen holds the genuine stress/breakdown
## field set (tantrum_insanity.gd): stress_boost/
## stress_drain inside the genuine observed ranges,
## mood_type -1/None, soldier_mood -1,
## soldier_mood_countdown 0, no breakdown/insanity.
## Old saves and any spawn path that missed them.
func ensure_breakdown_fields(c: Dictionary) -> void:
	if str(c.get("species", "")) != "dwarf" \
			or str(c.get("faction", "")) \
				not in ["fortress", "citizen"]:
		return
	if not c.has("stress_boost") \
			or not c.has("stress_drain"):
		var p := TantrumInsanityOwner \
			.generate_personality(int(c.get("id", 0)))
		if not c.has("stress_boost"):
			c["stress_boost"] = p["stress_boost"]
		if not c.has("stress_drain"):
			c["stress_drain"] = p["stress_drain"]
	if not c.has("mood_type"):
		c["mood_type"] = -1
	if not c.has("soldier_mood"):
		c["soldier_mood"] = -1
	if not c.has("soldier_mood_countdown"):
		c["soldier_mood_countdown"] = 0
	if not c.has("breakdown_kind"):
		c["breakdown_kind"] = ""
	if not c.has("breakdown_count"):
		c["breakdown_count"] = 0
	if not c.has("insanity_kind"):
		c["insanity_kind"] = ""


## A citizen in a temporary breakdown or permanent
## insanity performs no job and does not eat, drink
## or sleep (genuine-pinned forms, citizen_failure).
func breakdown_incapacitated(c: Dictionary) -> bool:
	return int(c.get("soldier_mood_countdown", 0)) > 0 \
		or str(c.get("insanity_kind", "")) != ""


## Start a temporary breakdown on a citizen: kind by
## deterministic rotation (genuine is personality-
## driven, PARTIAL), job cancelled, countdown held,
## depression soldier_mood=3 exact as recorded, one
## announcement on entry via the stress-state labels.
func start_breakdown(c: Dictionary) -> String:
	ensure_breakdown_fields(c)
	var count: int = int(c.get("breakdown_count", 0))
	var kind: String = TantrumInsanityOwner \
		.breakdown_kind(int(c.get("id", 0)), count)
	c["breakdown_kind"] = kind
	c["breakdown_count"] = count + 1
	c["soldier_mood"] = 3 if kind == "depression" \
		else -1
	c["soldier_mood_countdown"] = \
		TantrumInsanityOwner.BREAKDOWN_DURATION_TICKS
	c["job_id"] = 0
	c["path"] = []
	set_citizen_stress_state(int(c.get("id", 0)),
		str(TantrumInsanityOwner.BREAKDOWN_STATES[kind]))
	return kind


## Repeated breakdowns under still-extreme stress end
## in permanent insanity: 1 of the 4 genuine-pinned
## forms, mood_type 5/6/7 exact (catatonic keeps -1,
## no observed enum value), berserk hostile, no
## recovery countdown. Thresholds interim, PARTIAL.
func start_insanity(c: Dictionary) -> String:
	ensure_breakdown_fields(c)
	var kind: String = TantrumInsanityOwner \
		.insanity_kind(int(c.get("id", 0)))
	c["insanity_kind"] = kind
	c["mood_type"] = int(TantrumInsanityOwner \
		.INSANITY_MOOD_TYPES[kind])
	c["soldier_mood_countdown"] = 0
	c["breakdown_kind"] = ""
	c["job_id"] = 0
	c["path"] = []
	set_citizen_stress_state(int(c.get("id", 0)), kind)
	return kind


## One tick of stress breakdown/insanity
## (tantrum_insanity.gd): stress clamped to the
## recorded 100000 readback cap every tick (staged
## 150000 reads back 100000 in genuine), breakdown
## countdown returns composure, and a citizen at or
## above the interim breakdown stress rolls every
## 100 ticks at a chance scaled to the recorded
## 1-of-3-runs shape. Called from step_tick beside
## _step_stress_tick/_step_needs_tick.
func _step_breakdown_tick() -> void:
	for c in creatures:
		if not is_citizen_hint(c) \
				or not bool(c.get("alive", true)):
			continue
		ensure_breakdown_fields(c)
		c["stress"] = clamp_stress(
			int(c.get("stress", 0)))
		if str(c.get("insanity_kind", "")) != "":
			c["job_id"] = 0
			c["path"] = []
			continue
		var countdown: int = int(c.get(
			"soldier_mood_countdown", 0))
		if countdown > 0:
			countdown -= 1
			c["soldier_mood_countdown"] = countdown
			c["job_id"] = 0
			c["path"] = []
			if countdown == 0:
				c["breakdown_kind"] = ""
				c["soldier_mood"] = -1
				set_citizen_stress_state(
					int(c.get("id", 0)), "normal")
				# Still-extreme stress after repeated
				# breakdowns: permanent insanity.
				if int(c.get("breakdown_count", 0)) \
						>= TantrumInsanityOwner \
							.INSANITY_BREAKDOWNS \
						and int(c.get("stress", 0)) \
							>= TantrumInsanityOwner \
								.INSANITY_STRESS:
					start_insanity(c)
			continue
		if tick % TantrumInsanityOwner \
				.BREAKDOWN_ROLL_TICKS != 0:
			continue
		var chance: int = TantrumInsanityOwner \
			.breakdown_chance_bp(
				int(c.get("stress", 0)))
		if chance > 0 \
				and rng_events.next_int(0, 9999) \
					< chance:
			start_breakdown(c)


## Live tantrum/insanity census
## (tantrum_insanity.gd): held citizens and their
## stress/breakdown fields only, plus the recorded
## genuine staged scene (7 citizens, staged stress
## 150000 -> 100000 over 656 ticks, depression in
## 1 of 3 runs) labelled recorded. Breakdown
## threshold/chance/duration/kind selection are
## interim -- PARTIAL, named in the owner.
func tantrum_insanity_census() -> Dictionary:
	for c in creatures:
		ensure_breakdown_fields(c)
	var held := TantrumInsanityOwner \
		.held_census(creatures)
	held["recorded"] = TantrumInsanityOwner \
		.GENUINE_CENSUS.duplicate(true)
	return held


func kill_creature(cid: int, cause: String, discovered: bool = true) -> bool:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return false
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var sp_id: String = str(c.get("species", ""))
	var faction: String = str(c.get("faction", "fortress"))
	var owner_id: int = int(c.get("owner_id", 0))

	if int(c.get("carrying_item_id", 0)) > 0:
		drop_item(c, cx, cy, cz)

	var jid: int = int(c["job_id"])
	if jid > 0:
		var job: Dictionary = _find_job(jid)
		if not job.is_empty():
			job["assigned_id"] = 0

	world.remove_creature_occupant(cx, cy, cz, cid)
	creatures_by_id.erase(cid)
	for idx_c in range(creatures.size()):
		if int(creatures[idx_c]["id"]) == cid:
			creatures.remove_at(idx_c)
			break

	var corpse_item: Dictionary = spawn_item("corpse", "%s's Corpse" % cname, SimWorld.M_SOIL, cx, cy, cz)
	corpse_item["deceased_id"] = cid
	corpse_item["deceased_name"] = cname
	corpse_item["deceased_profession"] = prof
	corpse_item["deceased_species"] = sp_id
	corpse_item["deceased_faction"] = faction
	corpse_item["owner_id"] = owner_id
	corpse_item["corpse_discovered"] = discovered
	corpse_item["decay_state"] = R6Owner.CORPSE_STATES[0] # R6 three states; timers UNKNOWN
	corpse_item["ghost_eligible"] = R6Owner.ghost_eligible(faction, bool(c.get("historical", is_citizen_hint(c))), owner_id > 0, faction == "visitor")
	world.add_contaminant(cx, cy, cz, "blood", 3, CP437.RED)

	var is_citizen: bool = (faction == "fortress" and sp_id == "dwarf")
	var is_pet: bool = (owner_id > 0)
	if is_citizen or is_pet:
		var dead_rec: Dictionary = c.duplicate(true)
		dead_rec["deceased"] = true
		dead_rec["state"] = "Deceased (%s)" % cause
		dead_rec["cause"] = cause
		dead_rec["resolved_profession"] = prof
		dead_rec["corpse_item_id"] = int(corpse_item["id"])
		dead_rec["unaccounted_since_tick"] = tick
		dead_rec["missing_announced"] = false
		dead_rec["listed_state"] = "dead_unburied" if discovered else "missing" # 17.11
		dead_rec["death_announced"] = discovered
		dead_rec["is_pet"] = is_pet
		deceased_units.append(dead_rec)

	var loc_v: Vector3i = Vector3i(cx, cy, cz)
	var ents: Array = [_make_entity_ref(cid, cname, "creature")]
	if is_citizen:
		if discovered:
			var msg: String = AnnouncementCatalogue.format_citizen_death_text(cname, prof, false)
			var col_slot: int = AnnouncementCatalogue.get_label_color_slot("CITIZEN_DEATH", CP437.LRED)
			add_announcement(msg, col_slot, "CITIZEN_DEATH", loc_v, ents)
			apply_witnessed_citizen_death_stress(c)
			notify_pets_of_dead_owner(cid, cname, prof)
	elif is_pet:
		if discovered:
			var owner: Dictionary = get_creature_by_id(owner_id)
			var oname: String = str(owner.get("name", "Dwarf")) if not owner.is_empty() else "Dwarf"
			var oprof: String = AnnouncementCatalogue.resolve_unit_profession(owner) if not owner.is_empty() else "Peasant"
			emit_catalogue_announcement("PET_DEATH", {"pet": cname, "name": oname, "Profession": oprof}, loc_v, ents)
	elif faction == "fortress" or bool(c.get("tame", false)):
		emit_catalogue_announcement("ANIMAL_DEATH", {"animal": cname}, loc_v, ents)
	else:
		add_announcement(
			"%s has perished (%s) at (%d,%d,Z%d)!" % [cname, cause, cx, cy, cz],
			"death",
			"DEATH",
			loc_v,
			ents
		)
	# Prompt 13.2 Req 5 & Prompt 13.4 Round-10: Death closes any active report for the deceased creature
	# while preserving the record in `reports` with immutable recipient_id/recipient_name snapshot (zero orphan pointers).
	_vacate_squad_creature(cid)
	handle_creature_report_lifecycle(cid, "death", cname)
	return true


## Prompt 13.4 Round-10 (r10-a-C10): Handles recipient lifecycle events (death, retired, emigrated, caged, unreachable).
## Keeps every report owned by `unit_id` with immutable recipient_id/recipient_name snapshot and closes active status.
## Never deletes reports or leaves orphaned pointers to removed creatures.
func handle_creature_report_lifecycle(unit_id: int, event_kind: String, name_snapshot: String = "") -> int:
	var ek: String = event_kind.strip_edges().to_lower()
	var status_val: String = "deceased" if ek == "death" else ek
	var snap: String = name_snapshot.strip_edges()
	if snap.is_empty() and unit_id > 0:
		var u: Dictionary = get_creature_by_id(unit_id)
		if not u.is_empty():
			snap = CreatureTable.format_creature_name(u)
	var affected: int = 0
	for rep in reports:
		var rid_u: int = int(rep.get("recipient_id", rep.get("unit_id", 0)))
		if rid_u != unit_id or unit_id <= 0:
			continue
		if not snap.is_empty() and str(rep.get("recipient_name", "")).is_empty():
			rep["recipient_name"] = snap
		rep["recipient_id"] = unit_id
		rep["recipient_status"] = status_val
		if bool(rep.get("active", false)):
			rep["active"] = false
			rep["closed_reason"] = ek
		affected += 1
	return affected


## Retires a creature from the active roster while keeping its reports with immutable recipient snapshot.
func retire_creature(cid: int) -> bool:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return false
	var cname: String = CreatureTable.format_creature_name(c)
	world.remove_creature_occupant(int(c["x"]), int(c["y"]), int(c["z"]), cid)
	creatures_by_id.erase(cid)
	for idx_c in range(creatures.size()):
		if int(creatures[idx_c]["id"]) == cid:
			creatures.remove_at(idx_c)
			break
	_vacate_squad_creature(cid)
	handle_creature_report_lifecycle(cid, "retired", cname)
	return true


## Emigrates a creature off-map while keeping its reports with immutable recipient snapshot.
func emigrate_creature(cid: int) -> bool:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return false
	var cname: String = CreatureTable.format_creature_name(c)
	world.remove_creature_occupant(int(c["x"]), int(c["y"]), int(c["z"]), cid)
	creatures_by_id.erase(cid)
	for idx_c in range(creatures.size()):
		if int(creatures[idx_c]["id"]) == cid:
			creatures.remove_at(idx_c)
			break
	_vacate_squad_creature(cid)
	handle_creature_report_lifecycle(cid, "emigrated", cname)
	return true


## Discovers an undiscovered corpse item, emitting CITIZEN_DEATH ("has been found dead.")
## or PET_DEATH exactly once. Never emits a separate found-dead label and never repeats.
func discover_corpse(corpse_item_id: int) -> Dictionary:
	var it: Dictionary = get_item_by_id(corpse_item_id)
	if it.is_empty() or str(it.get("kind", "")) != "corpse":
		return {}
	if bool(it.get("corpse_discovered", true)):
		return {}
	it["corpse_discovered"] = true
	var did: int = int(it.get("deceased_id", 0))
	var dname: String = str(it.get("deceased_name", "Dwarf"))
	var dprof: String = str(it.get("deceased_profession", "Peasant"))
	var owner_id: int = int(it.get("owner_id", 0))
	var loc_v: Vector3i = Vector3i(int(it["x"]), int(it["y"]), int(it["z"]))
	for drec in deceased_units:
		if int(drec.get("id", -1)) == did:
			if bool(drec.get("death_announced", false)):
				return {}
			drec["death_announced"] = true
			DeadMissingExitsOwner.apply_transition(deceased_units, did, "corpse_found", {}) # 17.11 single-row conversion
			dprof = str(drec.get("resolved_profession", dprof))
			break
	var ents: Array = [_make_entity_ref(did, dname, "creature")]
	if owner_id > 0:
		var owner: Dictionary = get_creature_by_id(owner_id)
		var oname: String = str(owner.get("name", "Dwarf")) if not owner.is_empty() else "Dwarf"
		var oprof: String = AnnouncementCatalogue.resolve_unit_profession(owner) if not owner.is_empty() else "Peasant"
		return emit_catalogue_announcement("PET_DEATH", {"pet": dname, "name": oname, "Profession": oprof}, loc_v, ents)
	var msg: String = AnnouncementCatalogue.format_citizen_death_text(dname, dprof, true)
	var col_slot: int = AnnouncementCatalogue.get_label_color_slot("CITIZEN_DEATH", CP437.LRED)
	var rec: Dictionary = add_announcement(msg, col_slot, "CITIZEN_DEATH", loc_v, ents)
	var deceased_rec: Dictionary = {"id": did}
	for drec2 in deceased_units:
		if int(drec2.get("id", -1)) == did:
			deceased_rec = drec2
			break
	apply_witnessed_citizen_death_stress(deceased_rec)
	notify_pets_of_dead_owner(did, dname, dprof)
	return rec


## Checks unaccounted citizens/pets each tick:
## - Fires CITIZEN_MISSING / PET_MISSING ONCE at exact TICKS_PER_WEEK (1680 ticks), never earlier and never after discovery.
## - Automatically discovers any undiscovered corpse when a living fortress dwarf passes within 2 tiles.
func _step_missing_and_corpses() -> void:
	for drec in deceased_units:
		if bool(drec.get("death_announced", false)):
			continue
		if not bool(drec.get("missing_announced", false)):
			var since_tick: int = int(drec.get("unaccounted_since_tick", tick))
			if (tick - since_tick) >= TICKS_PER_WEEK:
				drec["missing_announced"] = true
				drec["listed_state"] = "missing" # 17.11
				var dname: String = str(drec.get("name", "Dwarf"))
				var dprof: String = str(drec.get("resolved_profession", AnnouncementCatalogue.resolve_unit_profession(drec)))
				var did: int = int(drec.get("id", 0))
				var ents: Array = [_make_entity_ref(did, dname, "creature")]
				if bool(drec.get("is_pet", false)):
					var owner: Dictionary = get_creature_by_id(int(drec.get("owner_id", 0)))
					var oname: String = str(owner.get("name", "Dwarf")) if not owner.is_empty() else "Dwarf"
					var oprof: String = AnnouncementCatalogue.resolve_unit_profession(owner) if not owner.is_empty() else "Peasant"
					emit_catalogue_announcement("PET_MISSING", {"pet": dname, "name": oname, "Profession": oprof}, null, ents)
				else:
					emit_catalogue_announcement("CITIZEN_MISSING", {"name": dname, "Profession": dprof}, null, ents)

	# Auto-discover corpses when a living fortress dwarf is nearby on the same z-level
	for it in items:
		if str(it.get("kind", "")) != "corpse" or bool(it.get("corpse_discovered", true)):
			continue
		var ix: int = int(it["x"])
		var iy: int = int(it["y"])
		var iz: int = int(it["z"])
		for c in creatures:
			if str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress":
				if int(c["z"]) == iz and abs(int(c["x"]) - ix) <= 2 and abs(int(c["y"]) - iy) <= 2:
					discover_corpse(int(it["id"]))
					break


# --- Map Edge Creature Entry & Departure ---

func _pick_passable_edge_tile(rng: SeededRng, z: int) -> Vector3i:
	for _attempt in range(48):
		var side: int = rng.next_int(0, 3)
		var ex: int = 0
		var ey: int = 0
		if side == 0: # North
			ex = rng.next_int(1, world.width - 2)
			ey = 0
		elif side == 1: # South
			ex = rng.next_int(1, world.width - 2)
			ey = world.height - 1
		elif side == 2: # West
			ex = 0
			ey = rng.next_int(1, world.height - 2)
		else: # East
			ex = world.width - 1
			ey = rng.next_int(1, world.height - 2)
		if world.is_passable(ex, ey, z, buildings_by_id):
			return Vector3i(ex, ey, z)
	# Deterministic fallback scan along west edge
	for y in range(1, world.height - 1):
		if world.is_passable(0, y, z, buildings_by_id):
			return Vector3i(0, y, z)
	return Vector3i(0, clampi(world.camp_y, 1, world.height - 2), z)


func spawn_creature(species_id: String, cname: String, prof: String, faction: String, ai_mode: String, pos: Vector3i, extra: Dictionary = {}) -> Dictionary:
	var cid: int = next_creature_id
	next_creature_id += 1
	var c: Dictionary = {
		"id": cid,
		"species": species_id,
		"name": cname,
		"profession": prof,
		"faction": faction,
		"glyph": CP437.G_SMILE_WHITE,
		"color": CP437.LIGHT_GREY,
		"x": pos.x,
		"y": pos.y,
		"z": pos.z,
		"hp": 100,
		"hunger": 15,
		"energy": 95,
		"mood": 75,
		"stress": 0,
		"stress_pending": 0,
		"state": "Idle",
		"ai_mode": ai_mode,
		"stay_ticks": 0,
		"exit_target": [],
		"job_id": 0,
		"carrying_item_id": 0,
		"move_cd": 1,
		"work_prog": 0,
		"path": [],
		"path_rev": 0,
	}
	for sk in ConversationTypesOwner.empty_social_fields():
		c[sk] = []
	if species_id == "dwarf" and faction in ["fortress", "citizen"]:
		c["needs"] = NeedsThoughtsOwner.generate_needs(cid)
		c["emotions"] = []
		ensure_breakdown_fields(c)
	for k in extra.keys():
		c[k] = extra[k]
	var vis: Dictionary = CreatureTable.resolve_creature_visual(c)
	c["glyph"] = int(vis["glyph"])
	c["color"] = int(vis["fg"])
	_sync_unit_flags(c)
	creatures.append(c)
	creatures_by_id[cid] = c
	world.add_creature_occupant(pos.x, pos.y, pos.z, cid)
	return c


func _spawn_edge_creature(species_id: String, faction: String, cname: String, prof: String, ai_mode: String, stay_ticks: int, pos: Vector3i, extra: Dictionary = {}) -> Dictionary:
	var opts: Dictionary = extra.duplicate(true)
	opts["state"] = str(opts.get("state", "Entering"))
	opts["stay_ticks"] = stay_ticks
	var c: Dictionary = spawn_creature(species_id, cname, prof, faction, ai_mode, pos, opts)
	edge_arrivals += 1
	return c


func _depart_creature_at_edge(c: Dictionary) -> void:
	var cid: int = int(c["id"])
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var cname: String = str(c["name"])
	var faction: String = str(c.get("faction", "wildlife"))
	var edge_lbl: String = world.get_edge_name(cx, cy)

	world.remove_creature_occupant(cx, cy, cz, cid)
	creatures_by_id.erase(cid)
	for idx_c in range(creatures.size()):
		if int(creatures[idx_c]["id"]) == cid:
			creatures.remove_at(idx_c)
			break

	edge_departures += 1
	var dep_ent: Array = [_make_entity_ref(cid, cname, "creature")]
	var dep_civ: String = str(c.get("civ_name", "the Mountainhomes"))
	if faction == "visitor":
		# Prompt 12.2 Req 2: guest departure is strictly silent.
		return
	elif faction == "caravan":
		emit_catalogue_announcement("CARAVAN_EMBARKED", {"civ": dep_civ}, Vector3i(cx, cy, cz), dep_ent)
	elif faction == "liaison":
		emit_catalogue_announcement("LIAISON_DEPARTED", {"civ": dep_civ}, Vector3i(cx, cy, cz), dep_ent)
	elif faction == "diplomat":
		var dep_lbl: String = "TRADE_DIPLOMAT_DEPARTED" if bool(c.get("is_trade_diplomat", false)) else "DIPLOMAT_DEPARTED"
		emit_catalogue_announcement(dep_lbl, {"civ": dep_civ}, Vector3i(cx, cy, cz), dep_ent)
	elif faction == "invader":
		if _count_faction("invader") == 0:
			siege_active = false
		emit_catalogue_announcement("AMBUSH_DEFEATED", {}, null, dep_ent)
	else:
		add_announcement("Wildlife: %s left across the %s edge (%d,%d,Z%d)." % [cname, edge_lbl, cx, cy, cz], "wildlife", "WILDLIFE", Vector3i(cx, cy, cz), dep_ent)


func _count_faction(faction: String) -> int:
	var total: int = 0
	for c in creatures:
		if str(c.get("faction", "fortress")) == faction:
			total += 1
	return total


## Queue a player command to be applied strictly at the next tick boundary.
## Prompt 14.8: bound/coalescing via InputQuantisation; pause/step exempt,
## camera coalesces to 1 pending entry, overflow refused visibly (returns
## the verdict string; existing callers may ignore it).
var input_queue_full_visible := false
func queue_input(cmd: Dictionary) -> String:
	var t := str(cmd.get("type", ""))
	if t == "camera":
		for i in input_queue.size():
			if str(input_queue[i].get("type", "")) == "camera":
				input_queue[i] = cmd.duplicate(true)
				return "coalesced"
	elif t not in ["pause", "step"]:
		var pending := 0
		for e in input_queue:
			if str(e.get("type", "")) != "camera": pending += 1
		if pending >= InputQuantisation.QUEUE_BOUND:
			input_queue_full_visible = true
			return "macro_suspended" if str(cmd.get("source", "")) == "macro" else "refused_visible"
	input_queue.append(cmd.duplicate(true))
	return "accepted"


## Prompt 14.16: one cross-mode allocator per class, never reissue.
func allocate_id(cls: String) -> int:
	return RngInputIdContract.allocate(self, cls)


## Drains queued inputs immediately (used when paused for live tile-edit feedback).
func drain_inputs_now() -> void:
	_timed("_step_1_drain_inputs", _step_1_drain_inputs)


func get_date_dict_for_tick(p_tick: int) -> Dictionary:
	return TickPhaseCalendar.date_dict_for_tick(p_tick, start_year)


func get_date_string_for_tick(p_tick: int) -> String:
	# Exact captured form (refs 16/17): "4th Hematite, 1053", no "of".
	return TickPhaseCalendar.format_date_for_tick(p_tick, start_year)


func get_date_dict() -> Dictionary:
	return get_date_dict_for_tick(tick)


func get_date_string() -> String:
	return get_date_string_for_tick(tick)


func set_start_year(new_year: int) -> void:
	start_year = maxi(1, new_year)
	if tick == 0:
		last_announced_season_key = _compute_current_season_state()["key"]
	for i in range(announcements.size()):
		var a: Dictionary = announcements[i]
		var expected_date: String = get_date_string_for_tick(int(a.get("tick", 0)))
		a["date_str"] = expected_date
		a["date"] = expected_date
	sync_legends()


static func _make_entity_ref(ent_id: int, ent_name: String, ent_kind: String = "creature") -> Dictionary:
	return {
		"id": ent_id,
		"name": ent_name,
		"kind": ent_kind,
	}


static func _infer_event_type(label: String) -> String:
	var u: String = label.strip_edges().to_upper()
	if AnnouncementCatalogue.has_label(u):
		return u
	match label:
		"birth": return "BIRTH"
		"death": return "DEATH"
		"migrants": return "D_MIGRANTS_ARRIVAL"
		"caravan": return "CARAVAN_ARRIVAL"
		"ambush": return "AMBUSH_AMBUSHER"
		"mood", "artifact_claimed", "artifact_created", "legendary": return "MOOD"
		"mandate": return "MANDATE"
		"discovery", "discovery_cavern": return "FEATURE_DISCOVERY"
		"discovery_magma": return "STRUCK_MAGMA"
		"discovery_underworld": return "UNDERWORLD_BREACH"
		"cave_in": return "CAVE_IN"
		"job_cancel": return "JOB_CANCEL"
		"combat": return "COMBAT"
		"combat_strike": return "COMBAT_STRIKE"
		"combat_detail": return "COMBAT_DETAIL"
		"hunting_event": return "HUNTING_EVENT"
		"sparring_event": return "SPARRING_EVENT"
		"dig", "dig_stone": return "DIG"
		"strike_ore", "strike_gold": return "STRUCK_MINERAL"
		"build", "construction": return "BUILD"
		"wildlife": return "WILDLIFE"
		"season": return "SEASON_CHANGE"
		"arrival": return "EMBARK_ARRIVAL"
		_: return "SYSTEM"


static func _infer_report_kind(ev_type: String, label: String) -> String:
	var ev_u: String = ev_type.strip_edges().to_upper()
	var lbl_l: String = label.strip_edges().to_lower()
	if ev_u in ["HUNTING_EVENT", "HUNTING_KILL", "HUNTING_SHOT"] or lbl_l in ["hunting", "hunting_event", "hunting_kill", "hunting_shot"]:
		return "hunting"
	if ev_u in ["SPARRING_EVENT", "SPARRING_STRIKE", "SPARRING_DODGE"] or lbl_l in ["sparring", "sparring_event", "sparring_strike", "sparring_dodge"]:
		return "sparring"
	if ev_u.begins_with("MISSION_") or lbl_l == "mission":
		return "mission"
	if ev_u.begins_with("INTERROGATION_") or lbl_l == "interrogation":
		return "interrogation"
	if ev_u.begins_with("SPOILS_") or lbl_l == "spoils":
		return "spoils"
	if ev_u.begins_with("TRIBUTE_") or lbl_l == "tribute":
		return "tribute"
	if ev_u.begins_with("UNIQUE_ACTION_") or lbl_l == "unique_action":
		return "unique_action"
	return "combat"


static func _normalize_involved_entities(raw_entities: Array) -> Array:
	var out: Array = []
	for e in raw_entities:
		if e is Dictionary:
			var d: Dictionary = e as Dictionary
			out.append({
				"id": int(d.get("id", 0)),
				"name": str(d.get("name", "")),
				"kind": str(d.get("kind", "entity")),
			})
		elif e is String:
			out.append({
				"id": 0,
				"name": str(e),
				"kind": "entity",
			})
		elif e is int:
			out.append({
				"id": int(e),
				"name": "#%d" % int(e),
				"kind": "entity",
			})
	return out


func _is_unit_on_map(u: Dictionary) -> bool:
	if u.is_empty():
		return false
	if bool(u.get("off_map", false)):
		return false
	if world == null:
		return true
	var ux: int = int(u.get("x", -1))
	var uy: int = int(u.get("y", -1))
	var uz: int = int(u.get("z", -1))
	return world.in_bounds(ux, uy, uz)


func _collect_report_recipients(rec: Dictionary) -> Dictionary:
	var ev_type: String = str(rec.get("event_type", "COMBAT")).strip_edges().to_upper()
	var is_fatal_event: bool = ev_type.find("DEATH") != -1
	var ents: Array = rec.get("involved_entities", [])
	var eligible_ids: Array[int] = []
	var eligible_names: Array[String] = []
	var excluded_ids: Array[int] = []

	for e in ents:
		if not (e is Dictionary):
			continue
		var ed: Dictionary = e as Dictionary
		var eid: int = int(ed.get("id", 0))
		var enm: String = str(ed.get("name", ""))
		if eid > 0 and creatures_by_id.has(eid):
			var u: Dictionary = creatures_by_id[eid]
			if not _is_unit_on_map(u):
				excluded_ids.append(eid)
				continue
			var is_alive: bool = bool(u.get("alive", true))
			if not is_alive and not is_fatal_event:
				excluded_ids.append(eid)
				continue
		if eid > 0 and not (eid in eligible_ids):
			eligible_ids.append(eid)
		if not enm.is_empty() and not (enm in eligible_names):
			eligible_names.append(enm)

	# Collect living, conscious, on-map witnesses within 12 tiles on the same z-level
	var witness_ids: Array[int] = []
	if bool(rec.get("has_location", false)) and rec.get("x", null) != null:
		var rx: int = int(rec["x"])
		var ry: int = int(rec["y"])
		var rz: int = int(rec["z"])
		for c in creatures:
			var cid: int = int(c.get("id", 0))
			if cid <= 0 or (cid in eligible_ids) or (cid in excluded_ids):
				continue
			if not bool(c.get("alive", true)) or bool(c.get("unconscious", false)):
				continue
			if not _is_unit_on_map(c):
				continue
			if int(c.get("z", -999)) != rz:
				continue
			var dist: int = absi(int(c.get("x", 0)) - rx) + absi(int(c.get("y", 0)) - ry)
			if dist <= 12:
				witness_ids.append(cid)

	return {
		"participant_ids": eligible_ids,
		"participant_names": eligible_names,
		"witness_ids": witness_ids,
		"excluded_ids": excluded_ids,
		"all_rejected": (not ents.is_empty() and eligible_ids.is_empty() and not excluded_ids.is_empty()),
	}


const NON_COMBAT_NO_REPORT_EVENTS: Array[String] = [
	"FOUND_DEAD",
	"GHOST_APPEAR",
	"GHOST_RISE",
	"GHOST",
	"MEMORIAL",
	"MEMORIAL_ENGRAVED",
	"CORPSE_HAUL",
	"CORPSE_BURIED",
]


func is_adventure_mode() -> bool:
	var m: String = game_mode.strip_edges().to_lower()
	return m == "adventurer" or m == "adventure"


func set_adventure_context(player_id: int, pos: Vector3i, companion_ids: Array = []) -> void:
	adventure_player_id = player_id
	adventure_pos = pos
	adventure_companion_ids.clear()
	for cid in companion_ids:
		var iv: int = int(cid)
		if iv > 0 and not (iv in adventure_companion_ids):
			adventure_companion_ids.append(iv)


func _get_adventurer_world_pos() -> Vector3i:
	if adventure_player_id > 0:
		var pu: Dictionary = get_creature_by_id(adventure_player_id)
		if not pu.is_empty():
			return Vector3i(int(pu.get("x", 0)), int(pu.get("y", 0)), int(pu.get("z", 0)))
	if adventure_pos.x >= 0 and adventure_pos.y >= 0 and adventure_pos.z >= 0:
		return adventure_pos
	if world != null:
		return Vector3i(world.camp_x, world.camp_y, world.surface_z)
	return Vector3i(0, 0, 0)


## Prompt 13.2 Req 6: Adventure mode perception check for upper-centre combat report display.
## True ONLY in Adventure mode for the player character, companions, or nearby perceived combat.
## Distant combat the adventurer cannot perceive returns false. Fortress mode always returns false.
func can_adventurer_perceive_event(
	has_loc: bool,
	ex: Variant,
	ey: Variant,
	ez: Variant,
	involved_unit_ids: Array = []
) -> bool:
	if not is_adventure_mode():
		return false
	for uid_v in involved_unit_ids:
		var uid: int = int(uid_v)
		if uid <= 0:
			continue
		if adventure_player_id > 0 and uid == adventure_player_id:
			return true
		if uid in adventure_companion_ids:
			return true
	if not has_loc or ex == null or ey == null or ez == null:
		return false
	var apos: Vector3i = _get_adventurer_world_pos()
	if int(ez) != apos.z:
		return false
	var cheb_dist: int = maxi(absi(int(ex) - apos.x), absi(int(ey) - apos.y))
	return cheb_dist <= ReportsSystem.ADVENTURE_PERCEPTION_RADIUS


func _push_adventure_combat_feed(
	lines: Array,
	has_loc: bool,
	ex: Variant,
	ey: Variant,
	ez: Variant,
	involved_unit_ids: Array,
	kind: String
) -> void:
	if not is_adventure_mode():
		return
	if not can_adventurer_perceive_event(has_loc, ex, ey, ez, involved_unit_ids):
		return
	for ln_v in lines:
		if not (ln_v is Dictionary):
			continue
		var ln: Dictionary = ln_v as Dictionary
		var txt: String = str(ln.get("text", "")).strip_edges()
		if txt.is_empty():
			continue
		var ev_id: int = int(ln.get("event_id", ln.get("announcement_id", 0)))
		var ln_tick: int = int(ln.get("tick", tick))
		# Deduplicate same event line when both attacker & defender reports record the same exchange
		var dup: bool = false
		for existing in adventure_combat_feed:
			if ev_id > 0 and int(existing.get("event_id", 0)) == ev_id and str(existing.get("text", "")) == txt:
				dup = true
				break
			if ev_id <= 0 and int(existing.get("tick", -1)) == ln_tick and str(existing.get("text", "")) == txt:
				dup = true
				break
		if dup:
			continue
		adventure_combat_feed.append({
			"text": txt,
			"color_slot": int(ln.get("color_slot", CP437.LGRAY)),
			"tick": ln_tick,
			"event_id": ev_id,
			"kind": kind,
		})
	while adventure_combat_feed.size() > ReportsSystem.ADVENTURE_FEED_MAX_LINES:
		adventure_combat_feed.remove_at(0)


## Closes any active reports whose inactivity strictly exceeds ReportsSystem.VRF_13_2_INACTIVITY_WINDOW.
## Inclusive boundary: delta <= VRF_13_2_INACTIVITY_WINDOW stays active; delta > VRF_13_2_INACTIVITY_WINDOW closes.
## Measured strictly from `last_appended_tick` (only appended lines refresh it).
func _close_inactive_reports(reference_tick: int = -1) -> int:
	var ref_t: int = tick if reference_tick < 0 else reference_tick
	var closed_cnt: int = 0
	for rep in reports:
		if bool(rep.get("active", false)):
			var last_t: int = int(rep.get("last_appended_tick", rep.get("last_tick", rep.get("created_tick", 0))))
			if (ref_t - last_t) > ReportsSystem.VRF_13_2_INACTIVITY_WINDOW:
				rep["active"] = false
				rep["closed_reason"] = "inactivity"
				closed_cnt += 1
	return closed_cnt


func get_mode_scoped_reports(mode_override: String = "") -> Array[Dictionary]:
	var eff_mode: String = game_mode if mode_override.strip_edges().is_empty() else mode_override
	return ReportsSystem.filter_reports_by_mode(reports, eff_mode)


func _find_active_report_for_unit(
	unit_id: int,
	unit_name: String,
	kind_filter: String = ""
) -> Dictionary:
	var norm_filter: String = ReportsSystem.normalize_kind(kind_filter) if not kind_filter.strip_edges().is_empty() else ""
	var cur_mode: String = ReportsSystem.normalize_mode_id(game_mode)
	for i in range(reports.size() - 1, -1, -1):
		var rep: Dictionary = reports[i]
		if not bool(rep.get("active", false)):
			continue
		if ReportsSystem.normalize_mode_id(str(rep.get("mode", "fortress"))) != cur_mode:
			continue
		var rkind: String = ReportsSystem.normalize_kind(str(rep.get("kind", "combat")))
		if not norm_filter.is_empty():
			if rkind != norm_filter:
				continue
		else:
			if not (rkind in ["combat", "hunting", "sparring"]):
				continue
		if unit_id > 0:
			if int(rep.get("unit_id", 0)) == unit_id:
				return rep
		elif not unit_name.is_empty():
			if int(rep.get("unit_id", 0)) <= 0 and str(rep.get("unit_name", "")) == unit_name:
				return rep
	return {}


func get_active_report_for_unit(unit_id: int, kind_filter: String = "", unit_name: String = "") -> Dictionary:
	_close_inactive_reports(tick)
	return _find_active_report_for_unit(unit_id, unit_name, kind_filter)


func get_reports_for_unit(unit_id: int, kind_filter: String = "", unit_name: String = "") -> Array[Dictionary]:
	var norm_filter: String = ReportsSystem.normalize_kind(kind_filter) if not kind_filter.strip_edges().is_empty() else ""
	var cur_mode: String = ReportsSystem.normalize_mode_id(game_mode)
	var out: Array[Dictionary] = []
	for rep in reports:
		if ReportsSystem.normalize_mode_id(str(rep.get("mode", "fortress"))) != cur_mode:
			continue
		if not norm_filter.is_empty() and ReportsSystem.normalize_kind(str(rep.get("kind", "combat"))) != norm_filter:
			continue
		if unit_id > 0:
			if int(rep.get("unit_id", 0)) == unit_id:
				out.append(rep)
		elif not unit_name.is_empty():
			if int(rep.get("unit_id", 0)) <= 0 and str(rep.get("unit_name", "")) == unit_name:
				out.append(rep)
	return out


func _route_report_for_announcement(rec: Dictionary) -> void:
	var routing: Dictionary = rec.get("routing", {})
	var do_ucr: bool = bool(routing.get("ucr", false))
	var do_ucr_a: bool = bool(routing.get("ucr_a", false))
	if not do_ucr and not do_ucr_a:
		return

	var ev_type: String = str(rec.get("event_type", "COMBAT")).strip_edges().to_upper()
	var text_str: String = str(rec.get("text", ""))
	# Prompt 13.2 Req 5: Found dead later, ghosts, memorials, and corpse hauling create NO combat reports.
	if (ev_type in NON_COMBAT_NO_REPORT_EVENTS) or text_str.find("has been found dead") != -1:
		rec["report_ids"] = []
		rec["recipient_ids"] = []
		rec["witness_ids"] = []
		return

	var lbl: String = str(rec.get("label", "combat"))
	var kind: String = _infer_report_kind(ev_type, lbl)
	var recip: Dictionary = _collect_report_recipients(rec)
	if bool(recip.get("all_rejected", false)):
		# All named participants were dead (non-fatal) or off-map: do not create or append reports.
		rec["report_ids"] = []
		rec["recipient_ids"] = []
		rec["witness_ids"] = []
		return

	var ent_ids: Array[int] = recip["participant_ids"]
	var ent_names: Array[String] = recip["participant_names"]
	var witness_ids: Array[int] = recip["witness_ids"]
	var ev_tick: int = int(rec.get("tick", tick))
	_close_inactive_reports(ev_tick)

	var entry_snap: Dictionary = {
		"announcement_id": int(rec.get("id", 0)),
		"event_id": int(rec.get("id", 0)),
		"tick": ev_tick,
		"date_str": str(rec.get("date_str", "")),
		"event_type": ev_type,
		"label": lbl,
		"text": text_str,
		"color_slot": int(rec.get("color_slot", CP437.LGRAY)),
		"has_location": bool(rec.get("has_location", false)),
		"x": rec.get("x", null),
		"y": rec.get("y", null),
		"z": rec.get("z", null),
		"participant_ids": ent_ids.duplicate(),
		"witness_ids": witness_ids.duplicate(),
	}

	var matched_report_ids: Array[int] = []

	if do_ucr:
		# UCR / UNIT_COMBAT_REPORT (Prompt 13.2 Req 1 & 2):
		# One cumulative report per participating creature per engagement.
		# Each eligible participant receives its own report (appending if active, creating if none active).
		var targets: Array[Dictionary] = []
		if not ent_ids.is_empty():
			for idx_e in range(ent_ids.size()):
				var e_uid: int = int(ent_ids[idx_e])
				var e_nm: String = str(ent_names[idx_e]) if idx_e < ent_names.size() else "Unit #%d" % e_uid
				targets.append({"id": e_uid, "name": e_nm})
		elif not ent_names.is_empty():
			for enm in ent_names:
				targets.append({"id": 0, "name": str(enm)})
		else:
			targets.append({"id": 0, "name": ""})

		for t_info in targets:
			var t_uid: int = int(t_info["id"])
			var t_uname: String = str(t_info["name"])
			var target_rep: Dictionary = _find_active_report_for_unit(t_uid, t_uname, kind)
			if target_rep.is_empty() and t_uid == 0 and t_uname.is_empty():
				for i in range(reports.size() - 1, -1, -1):
					var rep_any: Dictionary = reports[i]
					if bool(rep_any.get("active", false)) and str(rep_any.get("kind", "combat")) == kind:
						target_rep = rep_any
						break
			if not target_rep.is_empty():
				var r_entries: Array = target_rep.get("entries", [])
				r_entries.append(entry_snap)
				target_rep["entries"] = r_entries
				target_rep["last_tick"] = ev_tick
				target_rep["last_appended_tick"] = ev_tick
				target_rep["unread"] = true
				target_rep["is_read"] = false
				var rep_pids: Array = target_rep.get("participant_ids", [])
				var rep_pnames: Array = target_rep.get("participant_names", [])
				for eid in ent_ids:
					if not (eid in rep_pids):
						rep_pids.append(eid)
				for enm in ent_names:
					if not (enm in rep_pnames):
						rep_pnames.append(enm)
				target_rep["participant_ids"] = rep_pids
				target_rep["participant_names"] = rep_pnames
				pending_report_flags[kind] = true
				active_report_flags[kind] = true
				matched_report_ids.append(int(target_rep["id"]))
			else:
				var new_id: int = next_report_id
				next_report_id += 1
				var primary_uname: String = t_uname if not t_uname.is_empty() else "Engagement #%d" % new_id
				var rmeta: Dictionary = ReportsSystem.get_category_meta(kind)
				var new_rep: Dictionary = {
					"id": new_id,
					"kind": kind,
					"mode": ReportsSystem.normalize_mode_id(game_mode),
					"flag_letter": str(rmeta["flag_letter"]),
					"flag_color": int(rmeta["color"]),
					"list_sentence": ReportsSystem.format_report_list_sentence(kind, primary_uname, rec, str(rec.get("date_str", ""))),
					"detail_available": true,
					"degraded_at_tick": -1,
					"pruned_line_count": 0,
					"zoom_target_kind": "last_event",
					"unit_id": t_uid,
					"unit_name": primary_uname,
					"recipient_id": t_uid,
					"recipient_name": primary_uname,
					"recipient_status": "active",
					"active": true,
					"unread": true,
					"is_read": false,
					"closed_reason": "",
					"last_attacker_id": 0,
					"created_tick": ev_tick,
					"last_tick": ev_tick,
					"last_appended_tick": ev_tick,
					"date_str": str(rec.get("date_str", "")),
					"x": rec.get("x", null),
					"y": rec.get("y", null),
					"z": rec.get("z", null),
					"has_location": bool(rec.get("has_location", false)),
					"participant_ids": ent_ids.duplicate(),
					"participant_names": ent_names.duplicate(),
					"witness_ids": witness_ids.duplicate(),
					"events": [],
					"entries": [entry_snap],
				}
				reports.append(new_rep)
				enforce_report_retention()
				pending_report_flags[kind] = true
				active_report_flags[kind] = true
				rec["created_report"] = true
				rec["created_report_kind"] = kind
				matched_report_ids.append(new_id)
		_push_adventure_combat_feed(
			[entry_snap],
			bool(rec.get("has_location", false)),
			rec.get("x", null),
			rec.get("y", null),
			rec.get("z", null),
			ent_ids,
			kind
		)

	if do_ucr_a:
		# UCR_A / UNIT_COMBAT_REPORT_ALL_ACTIVE (Prompt 13.2 Req 2 & Prompt 13.4 Req 4):
		# Append ONLY if that creature already has an active report in the current mode; otherwise drop the line.
		# NEVER creates a new report; if appended to an active report, marks unread and re-raises its flag.
		var cur_mode_a: String = ReportsSystem.normalize_mode_id(game_mode)
		var appended_any: bool = false
		for rep in reports:
			if not bool(rep.get("active", false)):
				continue
			if ReportsSystem.normalize_mode_id(str(rep.get("mode", "fortress"))) != cur_mode_a:
				continue
			var rid: int = int(rep["id"])
			if rid in matched_report_ids:
				continue
			if not ent_ids.is_empty():
				if not (int(rep.get("unit_id", 0)) in ent_ids):
					continue
			elif not ent_names.is_empty():
				if not (str(rep.get("unit_name", "")) in ent_names):
					continue
			var r_entries: Array = rep.get("entries", [])
			r_entries.append(entry_snap)
			rep["entries"] = r_entries
			rep["last_tick"] = ev_tick
			rep["last_appended_tick"] = ev_tick
			rep["unread"] = true
			rep["is_read"] = false
			var rkind_a: String = ReportsSystem.normalize_kind(str(rep.get("kind", "combat")))
			pending_report_flags[rkind_a] = true
			active_report_flags[rkind_a] = true
			matched_report_ids.append(rid)
			appended_any = true
		if appended_any:
			_push_adventure_combat_feed(
				[entry_snap],
				bool(rec.get("has_location", false)),
				rec.get("x", null),
				rec.get("y", null),
				rec.get("z", null),
				ent_ids,
				kind
			)

	rec["report_ids"] = matched_report_ids
	rec["recipient_ids"] = ent_ids.duplicate()
	rec["witness_ids"] = witness_ids.duplicate()


## Prompt 13.2 Req 2: Explicit UCR (Create-or-Append) route for structured report events.
## Starts a report if none is active for that creature/category, otherwise appends to it.
func route_combat_report_ucr(
	kind: String,
	unit_id: int,
	unit_name: String,
	event_rec: Dictionary,
	participant_ids: Array = [],
	participant_names: Array = []
) -> Dictionary:
	return append_structured_report_event(
		kind,
		unit_id,
		unit_name,
		event_rec,
		participant_ids,
		participant_names
	)


## Prompt 13.2 Req 2: Explicit UCR_A (Append-Only) route for a single creature.
## Appends line(s) ONLY if that creature already has an active report (within VRF_13_2_INACTIVITY_WINDOW);
## otherwise drops the line cleanly and returns {} without creating any report or lighting flags.
func route_combat_report_ucr_a(
	unit_id: int,
	unit_name: String,
	line_or_event: Dictionary,
	opts: Dictionary = {}
) -> Dictionary:
	var ev_tick: int = int(line_or_event.get("tick", tick))
	_close_inactive_reports(ev_tick)
	var kind_filter: String = str(opts.get("kind", "")).strip_edges().to_lower()
	var target_rep: Dictionary = _find_active_report_for_unit(unit_id, unit_name, kind_filter)
	if target_rep.is_empty():
		return {}

	var ev_id: int = int(line_or_event.get("event_id", 0))
	if ev_id <= 0:
		ev_id = next_report_event_id
		next_report_event_id += 1
	var date_s: String = str(line_or_event.get("date_str", ""))
	if date_s.is_empty():
		date_s = get_date_string()

	var new_lines: Array[Dictionary] = []
	if line_or_event.has("text") and not str(line_or_event.get("text", "")).strip_edges().is_empty():
		new_lines.append({
			"text": str(line_or_event["text"]),
			"color_slot": int(line_or_event.get("color_slot", CP437.LGRAY)),
			"tick": ev_tick,
			"date_str": date_s,
			"event_id": ev_id,
		})
	else:
		var ev_copy: Dictionary = line_or_event.duplicate(true)
		ev_copy["event_id"] = ev_id
		ev_copy["tick"] = ev_tick
		ev_copy["date_str"] = date_s
		if not ev_copy.has("kind"):
			ev_copy["kind"] = str(target_rep.get("kind", "combat"))
		new_lines = ReportsSystem.generate_event_lines(ev_copy)
		var evs: Array = target_rep.get("events", [])
		evs.append(ev_copy)
		target_rep["events"] = evs

	var ents: Array = target_rep.get("entries", [])
	for nl in new_lines:
		ents.append(nl)
	target_rep["entries"] = ents
	target_rep["last_tick"] = ev_tick
	target_rep["last_appended_tick"] = ev_tick
	target_rep["unread"] = true
	target_rep["is_read"] = false
	var rkind_a: String = ReportsSystem.normalize_kind(str(target_rep.get("kind", "combat")))
	pending_report_flags[rkind_a] = true
	active_report_flags[rkind_a] = true

	var has_loc: bool = bool(line_or_event.get("has_location", target_rep.get("has_location", false)))
	var lx: Variant = line_or_event.get("x", target_rep.get("x", null))
	var ly: Variant = line_or_event.get("y", target_rep.get("y", null))
	var lz: Variant = line_or_event.get("z", target_rep.get("z", null))
	var inv_ids: Array = [unit_id]
	for pid in target_rep.get("participant_ids", []):
		if not (int(pid) in inv_ids):
			inv_ids.append(int(pid))
	_push_adventure_combat_feed(new_lines, has_loc, lx, ly, lz, inv_ids, rkind_a)
	return target_rep


## Prompt 13.2 Req 2: Incidental outside-combat events (falling over, slipping, vomiting,
## knocked down by a falling item). Strictly routed through UCR_A:
## - Appends to the creature's active report if one exists.
## - Creates NO report at all if the creature has no active report.
func record_incidental_unit_event(
	unit_id: int,
	event_kind: String,
	text: String = "",
	opts: Dictionary = {}
) -> Dictionary:
	var u_info: Dictionary = _resolve_unit_info(unit_id, str(opts.get("unit_name", "Unit")))
	var uname: String = str(u_info["name"])
	var ek: String = event_kind.strip_edges().to_lower()
	var msg: String = text.strip_edges()
	var col: int = CP437.YELLOW
	if msg.is_empty():
		match ek:
			"fall_over":
				msg = "%s falls over!" % uname
			"slip":
				msg = "%s slips!" % uname
			"vomit":
				msg = "%s retches and vomits!" % uname
				col = CP437.GREEN
			"falling_item", "knocked_down_by_item":
				var item_nm: String = str(opts.get("item_name", "a falling object"))
				msg = "%s is knocked down by %s!" % [uname, item_nm]
			_:
				msg = "%s stumbles." % uname
	return route_combat_report_ucr_a(int(u_info["id"]), uname, {
		"text": msg,
		"color_slot": int(opts.get("color_slot", col)),
		"tick": int(opts.get("tick", tick)),
		"has_location": bool(u_info["has_location"]),
		"x": u_info["x"],
		"y": u_info["y"],
		"z": u_info["z"],
	}, opts)


## Appends a structured event record from one of the 8 resolving systems (UCR route).
## Groups per (unit_id, kind) while active within VRF_13_2_INACTIVITY_WINDOW, sets `unread = true`,
## snapshots flag/colour/list_sentence at event time, and lights the category's report flag.
## Reports are never cleared per category; they persist in the save subject to finite retention rules.
func append_structured_report_event(
	kind: String,
	unit_id: int,
	unit_name: String,
	event_rec: Dictionary,
	participant_ids: Array = [],
	participant_names: Array = []
) -> Dictionary:
	var norm_kind: String = ReportsSystem.normalize_kind(kind)
	var ev: Dictionary = event_rec.duplicate(true)
	if int(ev.get("event_id", 0)) <= 0:
		ev["event_id"] = next_report_event_id
		next_report_event_id += 1
	ev["kind"] = norm_kind
	if not ev.has("tick"):
		ev["tick"] = tick
	if not ev.has("date_str") or str(ev["date_str"]).is_empty():
		ev["date_str"] = get_date_string()

	var gen_lines: Array[Dictionary] = ReportsSystem.generate_event_lines(ev)
	var has_loc: bool = bool(ev.get("has_location", false))
	var ex: Variant = ev.get("x", null)
	var ey: Variant = ev.get("y", null)
	var ez: Variant = ev.get("z", null)

	var pids: Array[int] = []
	if unit_id > 0:
		pids.append(unit_id)
	for pid in participant_ids:
		var iv: int = int(pid)
		if iv > 0 and not (iv in pids):
			pids.append(iv)

	var pnames: Array[String] = []
	if not unit_name.is_empty():
		pnames.append(unit_name)
	for pn in participant_names:
		var ps: String = str(pn)
		if not ps.is_empty() and not (ps in pnames):
			pnames.append(ps)

	# Close any active reports strictly past VRF_13_2_INACTIVITY_WINDOW before matching
	# (inclusive boundary: delta <= VRF_13_2_INACTIVITY_WINDOW stays same report).
	var ev_tick: int = int(ev["tick"])
	_close_inactive_reports(ev_tick)

	# Group per unit & category while active (unless caller explicitly starts a new engagement)
	var force_new: bool = bool(ev.get("force_new_report", false))
	var target_rep: Dictionary = {}
	if not force_new:
		target_rep = _find_active_report_for_unit(unit_id, unit_name, norm_kind)

	if not target_rep.is_empty():
		var evs: Array = target_rep.get("events", [])
		evs.append(ev)
		target_rep["events"] = evs
		var ents: Array = target_rep.get("entries", [])
		for gl in gen_lines:
			ents.append(gl)
		target_rep["entries"] = ents
		target_rep["last_tick"] = ev_tick
		target_rep["last_appended_tick"] = ev_tick
		target_rep["unread"] = true
		target_rep["is_read"] = false
		if has_loc:
			target_rep["has_location"] = true
			target_rep["x"] = ex
			target_rep["y"] = ey
			target_rep["z"] = ez
		var rep_pids: Array = target_rep.get("participant_ids", [])
		for pid in pids:
			if not (pid in rep_pids):
				rep_pids.append(pid)
		target_rep["participant_ids"] = rep_pids
		var rep_pnames: Array = target_rep.get("participant_names", [])
		for pn in pnames:
			if not (pn in rep_pnames):
				rep_pnames.append(pn)
		target_rep["participant_names"] = rep_pnames
		pending_report_flags[norm_kind] = true
		active_report_flags[norm_kind] = true
		if norm_kind in ["combat", "hunting", "sparring"]:
			_push_adventure_combat_feed(gen_lines, has_loc, ex, ey, ez, pids, norm_kind)
		return target_rep

	var new_id: int = next_report_id
	next_report_id += 1
	var uname: String = unit_name if not unit_name.is_empty() else "Unit #%d" % new_id
	var rmeta: Dictionary = ReportsSystem.get_category_meta(norm_kind)
	var new_rep: Dictionary = {
		"id": new_id,
		"kind": norm_kind,
		"mode": ReportsSystem.normalize_mode_id(game_mode),
		"flag_letter": str(rmeta["flag_letter"]),
		"flag_color": int(rmeta["color"]),
		"list_sentence": ReportsSystem.format_report_list_sentence(norm_kind, uname, ev, str(ev["date_str"])),
		"detail_available": true,
		"degraded_at_tick": -1,
		"pruned_line_count": 0,
		"zoom_target_kind": "last_event",
		"unit_id": unit_id,
		"unit_name": uname,
		"recipient_id": unit_id,
		"recipient_name": uname,
		"recipient_status": "active",
		"active": true,
		"unread": true,
		"is_read": false,
		"closed_reason": "",
		"last_attacker_id": 0,
		"created_tick": ev_tick,
		"last_tick": ev_tick,
		"last_appended_tick": ev_tick,
		"date_str": str(ev["date_str"]),
		"x": ex,
		"y": ey,
		"z": ez,
		"has_location": has_loc,
		"participant_ids": pids,
		"participant_names": pnames,
		"witness_ids": [],
		"events": [ev],
		"entries": gen_lines,
	}
	if ev.get("mission_map") is Dictionary and not (ev["mission_map"] as Dictionary).is_empty():
		new_rep["mission_map"] = (ev["mission_map"] as Dictionary).duplicate(true)
	if ev.get("transferred_item_ids") is Array:
		new_rep["transferred_item_ids"] = (ev["transferred_item_ids"] as Array).duplicate()
	if ev.get("transferred_creature_ids") is Array:
		new_rep["transferred_creature_ids"] = (ev["transferred_creature_ids"] as Array).duplicate()
	if ev.get("justice_updates") is Dictionary:
		new_rep["justice_updates"] = (ev["justice_updates"] as Dictionary).duplicate(true)
	reports.append(new_rep)
	enforce_report_retention()
	pending_report_flags[norm_kind] = true
	active_report_flags[norm_kind] = true
	if norm_kind in ["combat", "hunting", "sparring"]:
		_push_adventure_combat_feed(gen_lines, has_loc, ex, ey, ez, pids, norm_kind)
	return new_rep


func get_report_by_id(report_id: int) -> Dictionary:
	for rep in reports:
		if int(rep.get("id", 0)) == report_id:
			return rep
	return {}


## Pure category filter (mode-scoped): never clears or deletes reports.
func get_filtered_reports(category_filter: String = "all") -> Array[Dictionary]:
	return ReportsSystem.filter_reports(get_mode_scoped_reports(), category_filter)


## Per-creature grouped list order for the Reports screen (`r`, mode-scoped).
## Pure read/sort: never clears or deletes reports.
func get_grouped_reports(category_filter: String = "all") -> Array[Dictionary]:
	return ReportsSystem.flatten_grouped_reports(get_mode_scoped_reports(), category_filter)


## Prompt 13.4 Req 6 (VRF_13_4_DEGRADATION_CADENCE):
## Deterministic, exactly-once per-tick degradation evaluation across pause, frame-stepping, and save/load.
## - Guarded by `last_report_degradation_tick`: calling again at the same or earlier tick is a strict no-op.
## - Closed/inactive reports with `(eval_tick - last_appended_tick) > detail_horizon_ticks` become detail_available=false
##   and drop lines/events/mission_map (NEVER creating a summary of lost text, NEVER touching legends_entries).
## - Still-active reports past the horizon are NOT accidentally exempt and do NOT lose new lines:
##   only lines/events older than `detail_horizon_ticks` are pruned while recent lines remain intact.
func evaluate_report_degradation(eval_tick: int = -1) -> Dictionary:
	var t_eval: int = tick if eval_tick < 0 else eval_tick
	if t_eval <= last_report_degradation_tick:
		return {
			"evaluated": false,
			"eval_tick": t_eval,
			"closed": 0,
			"expired_detail": 0,
			"pruned_active_lines": 0,
		}
	last_report_degradation_tick = t_eval
	report_degradation_eval_count += 1
	var closed_cnt: int = _close_inactive_reports(t_eval)
	var expired_cnt: int = 0
	var pruned_active_lines: int = 0
	var horizon: int = ReportsSystem.SAFE_DEFAULT_VRF_13_1_DETAIL_HORIZON_TICKS

	for rep in reports:
		if bool(rep.get("active", false)):
			# Still-active report: prune only individual lines/events strictly older than detail_horizon_ticks.
			var ents: Array = rep.get("entries", [])
			if not ents.is_empty():
				var kept_ents: Array = []
				var pruned_here: int = 0
				for ent_v in ents:
					if ent_v is Dictionary and (t_eval - int((ent_v as Dictionary).get("tick", 0))) > horizon:
						pruned_here += 1
					else:
						kept_ents.append(ent_v)
				if pruned_here > 0:
					rep["entries"] = kept_ents
					rep["pruned_line_count"] = int(rep.get("pruned_line_count", 0)) + pruned_here
					pruned_active_lines += pruned_here
			var evs: Array = rep.get("events", [])
			if not evs.is_empty():
				var kept_evs: Array = []
				for ev_v in evs:
					if ev_v is Dictionary and (t_eval - int((ev_v as Dictionary).get("tick", 0))) > horizon:
						continue
					kept_evs.append(ev_v)
				if kept_evs.size() != evs.size():
					rep["events"] = kept_evs
		else:
			var last_t: int = int(rep.get("last_appended_tick", rep.get("last_tick", rep.get("created_tick", 0))))
			var age: int = t_eval - last_t
			if bool(rep.get("detail_available", true)) and age > horizon:
				rep["detail_available"] = false
				rep["degraded_at_tick"] = t_eval
				rep["entries"] = []
				rep["events"] = []
				rep.erase("mission_map")
				expired_cnt += 1

	return {
		"evaluated": true,
		"eval_tick": t_eval,
		"closed": closed_cnt,
		"expired_detail": expired_cnt,
		"pruned_active_lines": pruned_active_lines,
	}


## Enforces Prompt 13.1/13.2/13.4 finite retention rules (VRF_13_1_RETENTION, VRF_13_2_INACTIVITY_WINDOW, VRF_13_4_DEGRADATION_CADENCE):
##   1. Runs deterministic degradation evaluation for current `tick` (idempotent if already evaluated at `tick`).
##   2. Closes active reports inactive beyond VRF_13_2_INACTIVITY_WINDOW (inclusive boundary: <= stays active, > closes).
##   3. Drops oldest entries in the active mode when mode-scoped count exceeds SAFE_DEFAULT_VRF_13_1_LIST_CAP (220, scope-keyed per Prompt 13.8).
func enforce_report_retention() -> Dictionary:
	var deg: Dictionary = evaluate_report_degradation(tick)
	var closed_cnt: int = int(deg.get("closed", 0)) + _close_inactive_reports(tick)
	var expired_cnt: int = int(deg.get("expired_detail", 0))
	var dropped_cnt: int = 0

	var cur_mode: String = ReportsSystem.normalize_mode_id(game_mode)
	var cap: int = ReportsSystem.SAFE_DEFAULT_VRF_13_1_LIST_CAP
	while true:
		var mode_indices: Array[int] = []
		for i in range(reports.size()):
			if ReportsSystem.normalize_mode_id(str(reports[i].get("mode", "fortress"))) == cur_mode:
				mode_indices.append(i)
		if mode_indices.size() <= cap:
			break
		var oldest_idx: int = mode_indices[0]
		var oldest_rep: Dictionary = reports[oldest_idx]
		var oldest_tick: int = int(oldest_rep.get("last_appended_tick", oldest_rep.get("last_tick", oldest_rep.get("created_tick", 0))))
		var oldest_id: int = int(oldest_rep.get("id", 0))
		for mi in range(1, mode_indices.size()):
			var idx_r: int = mode_indices[mi]
			var r_cand: Dictionary = reports[idx_r]
			var rt: int = int(r_cand.get("last_appended_tick", r_cand.get("last_tick", r_cand.get("created_tick", 0))))
			var rid: int = int(r_cand.get("id", 0))
			if rt < oldest_tick or (rt == oldest_tick and rid < oldest_id):
				oldest_tick = rt
				oldest_id = rid
				oldest_idx = idx_r
		reports.remove_at(oldest_idx)
		dropped_cnt += 1

	return {
		"closed": closed_cnt,
		"expired_detail": expired_cnt,
		"pruned_active_lines": int(deg.get("pruned_active_lines", 0)),
		"dropped": dropped_cnt,
		"remaining": get_mode_scoped_reports().size(),
	}


## Unread-clear: clears ONLY the specified report's `unread` indicator (called on Enter in `r`).
## Reading never freezes an active report or refreshes its inactivity window.
func mark_report_read(report_id: int) -> bool:
	for rep in reports:
		if int(rep.get("id", 0)) == report_id:
			rep["unread"] = false
			rep["is_read"] = true
			return true
	return false


## Prompt 13.4 Round-10 (VRF_13_4_LIFECYCLE_MODES):
## Exactly-once discharge of outgoing mode's active reports and main-view flags on retire/abandon/death/mode-switch.
## Live reports stay mode-scoped (never copied to Legends); legends_entries is never touched.
func discharge_reports_for_mode_transition(reason: String) -> Dictionary:
	var cur_mode: String = ReportsSystem.normalize_mode_id(game_mode)
	var key: String = "%s:%s:%d" % [cur_mode, reason.strip_edges().to_lower(), tick]
	if report_mode_transition_discharged.has(key):
		return {"discharged": false, "already_discharged": true, "closed_reports": 0}
	var closed_cnt: int = 0
	for rep in reports:
		if ReportsSystem.normalize_mode_id(str(rep.get("mode", "fortress"))) == cur_mode and bool(rep.get("active", false)):
			rep["active"] = false
			rep["closed_reason"] = "mode_transition_%s" % reason.strip_edges().to_lower()
			closed_cnt += 1
	clear_active_report_flags()
	report_mode_transition_discharged[key] = tick
	return {"discharged": true, "already_discharged": false, "closed_reports": closed_cnt}


## Flag-clear: clears main-view report flags (called when opening `r`).
## NEVER clears per-report `unread` indicators.
func clear_active_report_flags() -> Array[String]:
	var previously_lit: Array[String] = []
	for k in ReportsSystem.MAIN_VIEW_FLAG_ORDER:
		if bool(active_report_flags.get(k, false)) or bool(pending_report_flags.get(k, false)):
			previously_lit.append(k)
		active_report_flags[k] = false
		pending_report_flags[k] = false
	return previously_lit


func get_active_reports() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for rep in reports:
		if bool(rep.get("active", false)):
			out.append(rep)
	return out


func close_report(report_id: int, reason: String = "manual") -> bool:
	for rep in reports:
		if int(rep.get("id", 0)) == report_id:
			rep["active"] = false
			rep["closed_reason"] = reason
			return true
	return false


## Closes active martial reports when an engagement genuinely disperses (Prompt 13.2 Req 4).
func disperse_engagement(unit_ids: Array) -> int:
	var closed: int = 0
	for rep in reports:
		if not bool(rep.get("active", false)):
			continue
		var rkind: String = ReportsSystem.normalize_kind(str(rep.get("kind", "combat")))
		if not (rkind in ["combat", "hunting", "sparring"]):
			continue
		if int(rep.get("unit_id", 0)) in unit_ids:
			rep["active"] = false
			rep["closed_reason"] = "dispersed"
			closed += 1
	return closed


func close_all_active_reports() -> void:
	for rep in reports:
		rep["active"] = false


func consume_pending_report_flags() -> Dictionary:
	var out: Dictionary = ReportsSystem.normalize_flags(pending_report_flags)
	for k in ReportsSystem.REPORT_TYPES:
		pending_report_flags[k] = false
	return out


# ---------------------------------------------------------------------------
# Eight Resolving Systems -> Structured Report Appenders (Prompts 13 & 13.2)
# ---------------------------------------------------------------------------

func _resolve_unit_info(unit_id: int, fallback_name: String) -> Dictionary:
	var u: Dictionary = get_creature_by_id(unit_id) if unit_id > 0 else {}
	var nm: String = CreatureTable.format_creature_name(u) if not u.is_empty() else fallback_name
	var has_loc: bool = not u.is_empty()
	var ux: Variant = int(u["x"]) if has_loc else null
	var uy: Variant = int(u["y"]) if has_loc else null
	var uz: Variant = int(u["z"]) if has_loc else null
	return {
		"unit": u,
		"id": int(u.get("id", unit_id)) if not u.is_empty() else unit_id,
		"name": nm,
		"has_location": has_loc,
		"x": ux,
		"y": uy,
		"z": uz,
	}


## Prompt 13.2 Req 3: Unified context-driven martial exchange entry point.
## Categorisation follows context ("combat", "hunting", "sparring"), NEVER participant identity/strength.
func resolve_martial_exchange_by_context(
	context: String,
	attacker_id: int,
	defender_id: int,
	opts: Dictionary = {}
) -> Dictionary:
	var ctx: String = context.strip_edges().to_lower()
	match ctx:
		"sparring":
			return resolve_sparring_exchange(attacker_id, defender_id, opts)
		"hunting":
			return resolve_hunting_exchange(attacker_id, defender_id, opts)
		_:
			return resolve_combat_exchange(attacker_id, defender_id, opts)


## 1. Combat resolving system: resolves an exchange and routes to BOTH sides' combat reports (UCR).
func resolve_combat_exchange(attacker_id: int, defender_id: int, opts: Dictionary = {}) -> Dictionary:
	return _resolve_martial_exchange("combat", attacker_id, defender_id, opts)


## 2. Sparring resolving system: non-lethal training exchange; routes to BOTH sides' sparring reports (UCR).
func resolve_sparring_exchange(attacker_id: int, defender_id: int, opts: Dictionary = {}) -> Dictionary:
	var sp_opts: Dictionary = opts.duplicate(true)
	if not sp_opts.has("weapon_name"):
		sp_opts["weapon_name"] = "wooden training sword"
	if not sp_opts.has("weapon_material"):
		sp_opts["weapon_material"] = "wood"
	if not sp_opts.has("outcome") and str(sp_opts.get("hit_result", "hit")) == "hit":
		sp_opts["outcome"] = "sparring_point"
	sp_opts["severed"] = false
	sp_opts["artery_torn"] = false
	sp_opts["bleeding"] = "none"
	return _resolve_martial_exchange("sparring", attacker_id, defender_id, sp_opts)


## 3. Hunting resolving system: hunter vs prey exchange; routes to BOTH hunter and hunted animal reports (UCR).
func resolve_hunting_exchange(hunter_id: int, prey_id: int, opts: Dictionary = {}) -> Dictionary:
	var h_opts: Dictionary = opts.duplicate(true)
	if not h_opts.has("weapon_name"):
		h_opts["weapon_name"] = "copper bolt"
	if not h_opts.has("weapon_material"):
		h_opts["weapon_material"] = "copper"
	if not h_opts.has("attack_type"):
		h_opts["attack_type"] = "shoot"
	return _resolve_martial_exchange("hunting", hunter_id, prey_id, h_opts)


func _resolve_martial_exchange(kind: String, attacker_id: int, defender_id: int, opts: Dictionary) -> Dictionary:
	var atk_info: Dictionary = _resolve_unit_info(attacker_id, str(opts.get("attacker_name", "Fighter")))
	var def_info: Dictionary = _resolve_unit_info(defender_id, str(opts.get("defender_name", "Target")))
	var has_loc: bool = bool(opts.get("has_location", bool(atk_info["has_location"]) or bool(def_info["has_location"])))
	var lx: Variant = opts.get("x", atk_info["x"] if bool(atk_info["has_location"]) else def_info["x"])
	var ly: Variant = opts.get("y", atk_info["y"] if bool(atk_info["has_location"]) else def_info["y"])
	var lz: Variant = opts.get("z", atk_info["z"] if bool(atk_info["has_location"]) else def_info["z"])

	var hit_res: String = str(opts.get("hit_result", "hit")).to_lower()
	var dmg: int = int(opts.get("damage_amount", 0))
	var severed: bool = bool(opts.get("severed", false))
	var bleeding: String = str(opts.get("bleeding", "none")).to_lower()
	var artery_torn: bool = bool(opts.get("artery_torn", false))
	var outcome: String = str(opts.get("outcome", "ongoing")).to_lower()

	# Apply live HP/status mutation on real defender creature (when non-sparring hit lands)
	var def_u: Dictionary = def_info["unit"]
	if not def_u.is_empty() and hit_res == "hit" and kind != "sparring":
		if dmg > 0:
			def_u["hp"] = maxi(0, int(def_u.get("hp", 100)) - dmg)
		if int(def_u.get("hp", 100)) <= 0 or outcome == "slain" or outcome == "prey_slain":
			def_u["hp"] = 0
			def_u["alive"] = false
			def_u["state"] = "Dead"
			if outcome == "ongoing":
				outcome = "prey_slain" if kind == "hunting" else "slain"
		elif outcome == "knocked_unconscious":
			def_u["unconscious"] = true

	var tissues_raw: Variant = opts.get("tissue_layers", ["skin", "muscle"])
	var tissues: Array[String] = []
	if tissues_raw is Array:
		for t in (tissues_raw as Array):
			tissues.append(str(t))

	var ev_id: int = next_report_event_id
	next_report_event_id += 1
	var atk_uid: int = int(atk_info["id"])
	var atk_uname: String = str(atk_info["name"])
	var def_uid: int = int(def_info["id"])
	var def_uname: String = str(def_info["name"])

	var ev: Dictionary = {
		"event_id": ev_id,
		"kind": kind,
		"tick": tick,
		"date_str": get_date_string(),
		"attacker_id": atk_uid,
		"attacker_name": atk_uname,
		"defender_id": def_uid,
		"defender_name": def_uname,
		"weapon_name": str(opts.get("weapon_name", "iron battle axe")),
		"weapon_material": str(opts.get("weapon_material", "iron")),
		"attack_type": str(opts.get("attack_type", "slash")),
		"body_part": str(opts.get("body_part", "upper body")),
		"hit_result": hit_res,
		"defense_item": str(opts.get("defense_item", "")),
		"tissue_layers": tissues,
		"damage_severity": str(opts.get("damage_severity", "torn" if hit_res == "hit" else "none")),
		"damage_amount": dmg,
		"severed": severed,
		"bleeding": bleeding,
		"artery_torn": artery_torn,
		"outcome": outcome,
		"has_location": has_loc,
		"x": lx,
		"y": ly,
		"z": lz,
		"force_new_report": bool(opts.get("force_new_report", false)),
	}

	var part_ids: Array = [atk_uid, def_uid]
	var part_names: Array = [atk_uname, def_uname]

	# Prompt 13.2 Req 1: Both sides of the fight receive their own cumulative report (including hunted animals).
	var primary_uid: int = int(opts.get("report_unit_id", atk_uid))
	var primary_uname: String = str(opts.get("report_unit_name", atk_uname))
	var atk_rep: Dictionary = append_structured_report_event(
		kind,
		primary_uid,
		primary_uname,
		ev,
		part_ids,
		part_names
	)

	var def_rep: Dictionary = {}
	var has_distinct_defender: bool = (
		(def_uid > 0 and def_uid != primary_uid)
		or (def_uid <= 0 and not def_uname.is_empty() and def_uname != primary_uname)
	)
	if has_distinct_defender and not bool(opts.get("single_sided_only", false)):
		def_rep = append_structured_report_event(
			kind,
			def_uid,
			def_uname,
			ev,
			part_ids,
			part_names
		)
		if not def_rep.is_empty() and atk_uid > 0:
			def_rep["last_attacker_id"] = atk_uid

	# Prompt 13.2 Req 5: Fatal blow closes victim's and killer's active reports (while preserving them in `r`).
	var is_fatal: bool = (outcome in ["slain", "prey_slain", "bled_to_death", "bleed_out"])
	if is_fatal:
		if not def_rep.is_empty():
			def_rep["active"] = false
			def_rep["closed_reason"] = "death"
		if not atk_rep.is_empty() and not bool(opts.get("engagement_continues", false)):
			atk_rep["active"] = false
			atk_rep["closed_reason"] = "death"

	return atk_rep


## Prompt 13.2 Req 5: Directly caused combat aftermath (e.g., bleeding out from combat wounds).
## Routes via UCR_A to BOTH the victim's active report and the killer's active report.
## If fatal, closes both reports while preserving them in `reports`.
## If the victim has no active report, creates NO combat report.
func resolve_combat_aftermath(
	victim_id: int,
	aftermath_kind: String = "bled_to_death",
	opts: Dictionary = {}
) -> Dictionary:
	var v_info: Dictionary = _resolve_unit_info(victim_id, str(opts.get("victim_name", "Victim")))
	var v_uid: int = int(v_info["id"])
	var v_uname: String = str(v_info["name"])
	var ak: String = aftermath_kind.strip_edges().to_lower()
	var is_fatal: bool = (ak in ["bled_to_death", "bleed_out", "death"]) or bool(opts.get("fatal", false))

	_close_inactive_reports(tick)
	var v_active: Dictionary = _find_active_report_for_unit(v_uid, v_uname, str(opts.get("kind", "")))
	if v_active.is_empty():
		return {"appended": false, "victim_report_id": 0, "killer_report_id": 0}

	var killer_id: int = int(opts.get("killer_id", int(v_active.get("last_attacker_id", 0))))
	var k_info: Dictionary = _resolve_unit_info(killer_id, str(opts.get("killer_name", "")))
	var msg: String = str(opts.get("text", "")).strip_edges()
	var col: int = CP437.LRED if is_fatal else CP437.RED
	if msg.is_empty():
		if is_fatal:
			msg = "%s has bled to death!" % v_uname
		else:
			msg = "%s continues to bleed heavily." % v_uname

	var ev_id: int = next_report_event_id
	next_report_event_id += 1
	var line_payload: Dictionary = {
		"event_id": ev_id,
		"tick": tick,
		"date_str": get_date_string(),
		"text": msg,
		"color_slot": col,
		"has_location": bool(v_info["has_location"]),
		"x": v_info["x"],
		"y": v_info["y"],
		"z": v_info["z"],
	}

	var v_rep: Dictionary = route_combat_report_ucr_a(v_uid, v_uname, line_payload, {"kind": str(v_active.get("kind", ""))})
	var k_rep: Dictionary = {}
	if killer_id > 0 and killer_id != v_uid:
		k_rep = route_combat_report_ucr_a(killer_id, str(k_info["name"]), line_payload, {"kind": str(v_active.get("kind", ""))})

	if is_fatal:
		var v_u: Dictionary = v_info["unit"]
		if not v_u.is_empty():
			v_u["hp"] = 0
			v_u["alive"] = false
			v_u["state"] = "Dead"
		if not v_rep.is_empty():
			v_rep["active"] = false
			v_rep["closed_reason"] = "aftermath_death"
		if not k_rep.is_empty() and not bool(opts.get("engagement_continues", false)):
			k_rep["active"] = false
			k_rep["closed_reason"] = "aftermath_death"

	return {
		"appended": not v_rep.is_empty(),
		"victim_report_id": int(v_rep.get("id", 0)),
		"killer_report_id": int(k_rep.get("id", 0)),
		"closed": is_fatal,
	}


## Prompt 13.2 Req 5: Explicitly records non-combat post-death events (found dead later,
## ghosts, memorials, corpse hauling) without EVER creating a combat report.
func record_non_combat_post_death_event(
	event_kind: String,
	unit_id: int,
	text: String = ""
) -> Dictionary:
	var ek: String = event_kind.strip_edges().to_lower()
	return {
		"event_kind": ek,
		"unit_id": unit_id,
		"text": text,
		"created_report": false,
	}


static func _make_empty_justice_knowledge() -> Dictionary:
	return {
		"cases": {},
		"conspiracies": {},
		"interrogation_records": [],
		"known_facts": [],
	}


func get_justice_knowledge_snapshot() -> Dictionary:
	return justice_knowledge.duplicate(true)


func _resolve_material_id_from_name(mat_name: String) -> int:
	var m: String = mat_name.strip_edges().to_lower()
	match m:
		"gold", "native gold":
			return SimWorld.M_GOLD
		"silver":
			return SimWorld.M_NATIVE_SILVER
		"iron":
			return SimWorld.M_IRON
		"steel":
			return SimWorld.M_STEEL
		"copper", "bronze":
			return SimWorld.M_COPPER
		"wood", "oak", "pine":
			return SimWorld.M_WOOD
		"granite":
			return SimWorld.M_GRANITE
		"limestone":
			return SimWorld.M_LIMESTONE
		"ruby":
			return SimWorld.M_RUBY
		"emerald":
			return SimWorld.M_EMERALD
		"sapphire":
			return SimWorld.M_SAPPHIRE
		"diamond":
			return SimWorld.M_DIAMOND
	return SimWorld.M_IRON


## Actually transfers/spawns items into sim.items so spoils & tribute reports match real fortress inventory 1:1.
func _transfer_report_items_to_fortress(raw_items: Array, drop_pos: Vector3i) -> Dictionary:
	var transferred_ids: Array[int] = []
	var transferred_items: Array[Dictionary] = []
	for it_v in raw_items:
		if not (it_v is Dictionary):
			continue
		var itd: Dictionary = (it_v as Dictionary).duplicate(true)
		var qty: int = maxi(1, int(itd.get("qty", 1)))
		var kind_s: String = str(itd.get("kind", "craft")).strip_edges().to_lower()
		var mat_str: String = str(itd.get("material", "")).strip_edges()
		var mat_id: int = int(itd["mat"]) if itd.has("mat") else _resolve_material_id_from_name(mat_str)
		var base_name: String = str(itd.get("name", "item")).strip_edges()
		var q_lvl: int = ReportsSystem._parse_quality_level(itd.get("quality", 0))
		var w_lvl: int = ReportsSystem._parse_wear_level(itd.get("wear", 0))
		var deco: String = str(itd.get("decoration", "")).strip_edges()
		var art_name: String = str(itd.get("artifact_name", "")).strip_edges()
		var extra: Dictionary = {
			"quality": q_lvl,
			"wear": w_lvl,
			"material_name": mat_str,
		}
		if not deco.is_empty():
			extra["decoration"] = deco
		if not art_name.is_empty():
			extra["artifact_name"] = art_name
			extra["artifact"] = true
		var spawned_ids_for_entry: Array[int] = []
		for _i in range(qty):
			var spawned: Dictionary = spawn_item(kind_s, base_name, mat_id, drop_pos.x, drop_pos.y, drop_pos.z, extra)
			var sid: int = int(spawned.get("id", 0))
			if sid > 0:
				transferred_ids.append(sid)
				spawned_ids_for_entry.append(sid)
		itd["qty"] = qty
		itd["quality"] = q_lvl
		itd["wear"] = w_lvl
		itd["kind"] = kind_s
		itd["transferred_item_ids"] = spawned_ids_for_entry
		transferred_items.append(itd)
	return {
		"transferred_item_ids": transferred_ids,
		"transferred_items": transferred_items,
	}


## Actually transfers/spawns tribute creatures into sim.creatures so tribute reports match real fortress creatures 1:1.
func _transfer_report_creatures_to_fortress(raw_creatures: Array, drop_pos: Vector3i) -> Dictionary:
	var transferred_ids: Array[int] = []
	var transferred_creatures: Array[Dictionary] = []
	for cr_v in raw_creatures:
		if not (cr_v is Dictionary):
			continue
		var crd: Dictionary = (cr_v as Dictionary).duplicate(true)
		var species: String = str(crd.get("species", "deer")).strip_edges().to_lower()
		var cname: String = str(crd.get("name", species.capitalize())).strip_edges()
		var prof: String = str(crd.get("profession", "Tribute Livestock")).strip_edges()
		var spawned: Dictionary = spawn_creature(species, cname, prof, "fortress", "livestock", drop_pos, {"tame": true})
		var cid: int = int(spawned.get("id", 0))
		if cid > 0:
			transferred_ids.append(cid)
			crd["id"] = cid
		transferred_creatures.append(crd)
	return {
		"transferred_creature_ids": transferred_ids,
		"transferred_creatures": transferred_creatures,
	}


## Updates justice_knowledge strictly from learned interrogation facts (never from unlearned simulation truth).
func record_justice_knowledge_from_interrogation(ev: Dictionary) -> Dictionary:
	var crime: String = str(ev.get("case_crime", "conspiracy")).strip_edges()
	var subj: String = str(ev.get("subject_name", "Suspect")).strip_edges()
	var interr: String = str(ev.get("interrogator_name", "Captain of the Guard")).strip_edges()
	var outcome: String = str(ev.get("outcome", "denied")).strip_edges().to_lower()
	var refused: bool = bool(ev.get("refused", false)) or outcome == "refused"
	var failed: bool = bool(ev.get("failed", false)) or outcome == "failed"
	var confessed: bool = bool(ev.get("confessed", false)) and not refused and not failed

	var cases: Dictionary = justice_knowledge["cases"]
	if not cases.has(crime):
		cases[crime] = {
			"crime": crime,
			"known_culprits": [] as Array[String],
			"known_suspects": [] as Array[String],
			"confessions": [] as Array[Dictionary],
			"status": "open",
		}
	var c_rec: Dictionary = cases[crime]
	var known_facts: Array = justice_knowledge["known_facts"]
	var added_facts: Array[String] = []

	var rec_entry: Dictionary = {
		"tick": int(ev.get("tick", tick)),
		"interrogator_name": interr,
		"subject_name": subj,
		"crime": crime,
		"outcome": outcome,
		"confessed": confessed,
	}
	(justice_knowledge["interrogation_records"] as Array).append(rec_entry)

	# Failed or refused interrogations add ZERO unlearned facts to justice_knowledge
	if refused or failed:
		return {"added_facts": added_facts, "outcome": outcome}

	if confessed:
		var culprits: Array = c_rec["known_culprits"]
		if not (subj in culprits):
			culprits.append(subj)
		(c_rec["confessions"] as Array).append({
			"subject": subj,
			"crime": crime,
			"tick": int(ev.get("tick", tick)),
		})
		c_rec["status"] = "confessed"
		var f_conf: String = "confession:%s:%s" % [subj, crime]
		if not (f_conf in known_facts):
			known_facts.append(f_conf)
			added_facts.append(f_conf)

	var imp_list: Array[String] = []
	var raw_imps: Variant = ev.get("implicated_names", [])
	if raw_imps is Array:
		for nm in (raw_imps as Array):
			var s_nm: String = str(nm).strip_edges()
			if not s_nm.is_empty() and not (s_nm in imp_list):
				imp_list.append(s_nm)
	var single_imp: String = str(ev.get("implicated_name", "")).strip_edges()
	if not single_imp.is_empty() and not (single_imp in imp_list):
		imp_list.append(single_imp)
	for imp_nm in imp_list:
		var suspects: Array = c_rec["known_suspects"]
		if not (imp_nm in suspects):
			suspects.append(imp_nm)
		var f_imp: String = "implicated:%s:%s" % [imp_nm, crime]
		if not (f_imp in known_facts):
			known_facts.append(f_imp)
			added_facts.append(f_imp)

	var plot_list: Array[String] = []
	var raw_plots: Variant = ev.get("plots_discovered", [])
	if raw_plots is Array:
		for pl in (raw_plots as Array):
			var s_pl: String = str(pl).strip_edges()
			if not s_pl.is_empty() and not (s_pl in plot_list):
				plot_list.append(s_pl)
	var single_plot: String = str(ev.get("plot_discovered", "")).strip_edges()
	if not single_plot.is_empty() and not (single_plot in plot_list):
		plot_list.append(single_plot)
	var conspiracies: Dictionary = justice_knowledge["conspiracies"]
	for pl_str in plot_list:
		if not conspiracies.has(pl_str):
			conspiracies[pl_str] = {
				"plot": pl_str,
				"known_members": [] as Array[String],
				"discovered_tick": int(ev.get("tick", tick)),
			}
		var pl_rec: Dictionary = conspiracies[pl_str]
		var members: Array = pl_rec["known_members"]
		if confessed and not (subj in members):
			members.append(subj)
		for imp_nm in imp_list:
			if not (imp_nm in members):
				members.append(imp_nm)
		var f_plot: String = "conspiracy:%s" % pl_str
		if not (f_plot in known_facts):
			known_facts.append(f_plot)
			added_facts.append(f_plot)

	return {"added_facts": added_facts, "outcome": outcome}


## 4. Mission resolving system: squad off-site raid/pillage/raze/rescue/tribute mission report
##    with deterministic 24x12 animated CP437 map recorded at creation time.
func resolve_mission_report(
	leader_id: int,
	squad_name: String,
	mission_type: String,
	target_site: String,
	opts: Dictionary = {}
) -> Dictionary:
	var ldr: Dictionary = _resolve_unit_info(leader_id, str(opts.get("leader_name", "Squad Leader")))
	var ev: Dictionary = {
		"kind": "mission",
		"tick": tick,
		"date_str": get_date_string(),
		"leader_id": int(ldr["id"]),
		"leader_name": str(ldr["name"]),
		"squad_name": squad_name,
		"mission_type": mission_type,
		"target_site": target_site,
		"casualties": int(opts.get("casualties", 0)),
		"prisoners_rescued": int(opts.get("prisoners_rescued", 0)),
		"loot_count": int(opts.get("loot_count", 0)),
		"outcome": str(opts.get("outcome", "returned_victorious")),
		"has_location": bool(ldr["has_location"]),
		"x": ldr["x"],
		"y": ldr["y"],
		"z": ldr["z"],
		"force_new_report": bool(opts.get("force_new_report", true)),
	}
	ev["mission_map"] = ReportsSystem.build_mission_map(ev)
	return append_structured_report_event(
		"mission",
		int(ldr["id"]),
		str(ldr["name"]),
		ev,
		[int(ldr["id"])],
		[str(ldr["name"]), squad_name]
	)


## 5. Interrogation resolving system: Captain of the Guard / justice questioning report.
##    Strictly gates revelations to what was learned and updates justice_knowledge in exact lockstep.
##    Failed/refused interrogations NEVER leak unlearned simulation truth (e.g., opts.hidden_truth).
func resolve_interrogation_report(
	interrogator_id: int,
	subject_id: int,
	case_crime: String,
	opts: Dictionary = {}
) -> Dictionary:
	var intr: Dictionary = _resolve_unit_info(interrogator_id, str(opts.get("interrogator_name", "Captain of the Guard")))
	var subj: Dictionary = _resolve_unit_info(subject_id, str(opts.get("subject_name", "Suspect")))
	var raw_outcome: String = str(opts.get("outcome", "")).strip_edges().to_lower()
	var refused: bool = bool(opts.get("refused", false)) or raw_outcome == "refused"
	var failed: bool = bool(opts.get("failed", false)) or raw_outcome == "failed"
	var confessed: bool = bool(opts.get("confessed", false)) and not refused and not failed
	var outcome: String = raw_outcome
	if outcome.is_empty():
		outcome = "refused" if refused else ("failed" if failed else ("confession" if confessed else "denied"))

	# Strictly gate learned revelations: failed/refused interrogations learn NOTHING.
	var learned_imps: Array[String] = []
	var learned_plots: Array[String] = []
	var learned_revs: Array[Dictionary] = []
	if not refused and not failed:
		var raw_imps: Variant = opts.get("implicated_names", [])
		if raw_imps is Array:
			for nm in (raw_imps as Array):
				var s_nm: String = str(nm).strip_edges()
				if not s_nm.is_empty() and not (s_nm in learned_imps):
					learned_imps.append(s_nm)
		var single_imp: String = str(opts.get("implicated_name", "")).strip_edges()
		if not single_imp.is_empty() and not (single_imp in learned_imps):
			learned_imps.append(single_imp)

		var raw_plots: Variant = opts.get("plots_discovered", [])
		if raw_plots is Array:
			for pl in (raw_plots as Array):
				var s_pl: String = str(pl).strip_edges()
				if not s_pl.is_empty() and not (s_pl in learned_plots):
					learned_plots.append(s_pl)
		var single_plot: String = str(opts.get("plot_discovered", "")).strip_edges()
		if not single_plot.is_empty() and not (single_plot in learned_plots):
			learned_plots.append(single_plot)

		var raw_revs: Variant = opts.get("revelations", [])
		if raw_revs is Array:
			for rv in (raw_revs as Array):
				if rv is Dictionary and bool((rv as Dictionary).get("learned", true)):
					learned_revs.append((rv as Dictionary).duplicate(true))

	var ev: Dictionary = {
		"kind": "interrogation",
		"tick": tick,
		"date_str": get_date_string(),
		"interrogator_id": int(intr["id"]),
		"interrogator_name": str(intr["name"]),
		"subject_id": int(subj["id"]),
		"subject_name": str(subj["name"]),
		"case_crime": case_crime,
		"questions_asked": str(opts.get("questions_asked", "")),
		"confessed": confessed,
		"refused": refused,
		"failed": failed,
		"implicated_name": learned_imps[0] if not learned_imps.is_empty() else "",
		"implicated_names": learned_imps,
		"plot_discovered": learned_plots[0] if not learned_plots.is_empty() else "",
		"plots_discovered": learned_plots,
		"revelations": learned_revs,
		"outcome": outcome,
		"has_location": bool(subj["has_location"]) or bool(intr["has_location"]),
		"x": subj["x"] if bool(subj["has_location"]) else intr["x"],
		"y": subj["y"] if bool(subj["has_location"]) else intr["y"],
		"z": subj["z"] if bool(subj["has_location"]) else intr["z"],
		"force_new_report": bool(opts.get("force_new_report", true)),
	}
	ev["justice_updates"] = record_justice_knowledge_from_interrogation(ev)
	return append_structured_report_event(
		"interrogation",
		int(subj["id"]),
		str(subj["name"]),
		ev,
		[int(subj["id"]), int(intr["id"])],
		[str(subj["name"]), str(intr["name"])]
	)


## 6. Spoils resolving system: actually transfers spoils items into fortress inventory (sim.items)
##    and records exact 1:1 transferred items with classic quality/material/wear on the spoils report.
func resolve_spoils_report(
	leader_id: int,
	squad_name: String,
	source_site: String,
	items_in: Array,
	opts: Dictionary = {}
) -> Dictionary:
	var ldr: Dictionary = _resolve_unit_info(leader_id, str(opts.get("leader_name", "Squad Leader")))
	var drop_pos: Vector3i = Vector3i(
		int(ldr["x"]) if bool(ldr["has_location"]) and ldr["x"] != null else world.camp_x,
		int(ldr["y"]) if bool(ldr["has_location"]) and ldr["y"] != null else world.camp_y,
		int(ldr["z"]) if bool(ldr["has_location"]) and ldr["z"] != null else world.surface_z
	)
	var xfer: Dictionary = _transfer_report_items_to_fortress(items_in, drop_pos)
	var ev: Dictionary = {
		"kind": "spoils",
		"tick": tick,
		"date_str": get_date_string(),
		"leader_id": int(ldr["id"]),
		"leader_name": str(ldr["name"]),
		"squad_name": squad_name,
		"source_site": source_site,
		"items": (xfer["transferred_items"] as Array).duplicate(true),
		"transferred_items": (xfer["transferred_items"] as Array).duplicate(true),
		"transferred_item_ids": (xfer["transferred_item_ids"] as Array).duplicate(),
		"total_value": int(opts.get("total_value", 0)),
		"outcome": str(opts.get("outcome", "delivered_to_fortress")),
		"has_location": bool(ldr["has_location"]),
		"x": ldr["x"],
		"y": ldr["y"],
		"z": ldr["z"],
		"force_new_report": bool(opts.get("force_new_report", true)),
	}
	return append_structured_report_event(
		"spoils",
		int(ldr["id"]),
		str(ldr["name"]),
		ev,
		[int(ldr["id"])],
		[str(ldr["name"]), squad_name]
	)


## 7. Tribute resolving system: transfers actual received items & creatures into fortress state,
##    strictly separating received contents from demanded/promised items.
func resolve_tribute_report(
	envoy_id: int,
	site_name: String,
	payer_civ: String,
	items_in: Array,
	opts: Dictionary = {}
) -> Dictionary:
	var env: Dictionary = _resolve_unit_info(envoy_id, str(opts.get("envoy_name", "Tribute Envoy")))
	var outcome: String = str(opts.get("outcome", "tribute_paid"))
	var drop_pos: Vector3i = Vector3i(
		int(env["x"]) if bool(env["has_location"]) and env["x"] != null else world.camp_x,
		int(env["y"]) if bool(env["has_location"]) and env["y"] != null else world.camp_y,
		int(env["z"]) if bool(env["has_location"]) and env["z"] != null else world.surface_z
	)
	var actual_items_in: Array = [] if outcome == "tribute_refused" else items_in
	var actual_creatures_in: Array = [] if outcome == "tribute_refused" else (opts.get("creatures", []) as Array)
	var item_xfer: Dictionary = _transfer_report_items_to_fortress(actual_items_in, drop_pos)
	var cr_xfer: Dictionary = _transfer_report_creatures_to_fortress(actual_creatures_in, drop_pos)
	var demanded_in: Array = (opts.get("demanded_items", []) as Array).duplicate(true) if opts.get("demanded_items") is Array else []

	var ev: Dictionary = {
		"kind": "tribute",
		"tick": tick,
		"date_str": get_date_string(),
		"envoy_id": int(env["id"]),
		"envoy_name": str(env["name"]),
		"site_name": site_name,
		"payer_civ": payer_civ,
		"items": (item_xfer["transferred_items"] as Array).duplicate(true),
		"transferred_items": (item_xfer["transferred_items"] as Array).duplicate(true),
		"transferred_item_ids": (item_xfer["transferred_item_ids"] as Array).duplicate(),
		"creatures": (cr_xfer["transferred_creatures"] as Array).duplicate(true),
		"transferred_creatures": (cr_xfer["transferred_creatures"] as Array).duplicate(true),
		"transferred_creature_ids": (cr_xfer["transferred_creature_ids"] as Array).duplicate(),
		"demanded_items": demanded_in,
		"total_value": 0 if outcome == "tribute_refused" else int(opts.get("total_value", 0)),
		"outcome": outcome,
		"has_location": bool(env["has_location"]),
		"x": env["x"],
		"y": env["y"],
		"z": env["z"],
		"force_new_report": bool(opts.get("force_new_report", true)),
	}
	return append_structured_report_event(
		"tribute",
		int(env["id"]),
		str(env["name"]),
		ev,
		[int(env["id"])],
		[str(env["name"]), site_name]
	)


## 8. Unique-action resolving system: special creature/unit actions (necromancy, transformation, syndrome, etc.).
func resolve_unique_action_report(
	actor_id: int,
	target_id: int,
	action_kind: String,
	opts: Dictionary = {}
) -> Dictionary:
	var act: Dictionary = _resolve_unit_info(actor_id, str(opts.get("actor_name", "Unit")))
	var tgt: Dictionary = _resolve_unit_info(target_id, str(opts.get("target_name", "")))
	var ev: Dictionary = {
		"kind": "unique_action",
		"tick": tick,
		"date_str": get_date_string(),
		"actor_id": int(act["id"]),
		"actor_name": str(act["name"]),
		"target_id": int(tgt["id"]),
		"target_name": str(tgt["name"]) if target_id > 0 or not str(opts.get("target_name", "")).is_empty() else "",
		"action_kind": action_kind,
		"instrument_or_item": str(opts.get("instrument_or_item", "")),
		"body_part": str(opts.get("body_part", "")),
		"effect": str(opts.get("effect", "")),
		"outcome": str(opts.get("outcome", "resolved")),
		"has_location": bool(act["has_location"]),
		"x": act["x"],
		"y": act["y"],
		"z": act["z"],
	}
	var pids: Array = [int(act["id"])]
	var pnames: Array = [str(act["name"])]
	if int(tgt["id"]) > 0:
		pids.append(int(tgt["id"]))
	if not str(ev["target_name"]).is_empty():
		pnames.append(str(ev["target_name"]))
	return append_structured_report_event(
		"unique_action",
		int(act["id"]),
		str(act["name"]),
		ev,
		pids,
		pnames
	)


func set_announcement_routing_override(label_id: String, rule: Dictionary) -> void:
	var key: String = label_id.strip_edges().to_upper()
	if key.is_empty():
		return
	if rule.is_empty():
		announcement_routing_overrides.erase(key)
	else:
		announcement_routing_overrides[key] = rule.duplicate(true)


func get_effective_routing(event_type: String) -> Dictionary:
	var key: String = event_type.strip_edges().to_upper()
	if announcement_routing_overrides.has(key):
		return (announcement_routing_overrides[key] as Dictionary).duplicate()
	return AnnouncementsConfig.get_routing(key)


## Real simulation combat/hunting/sparring event helper.
## Enforces Prompt 12.8 Req 4 routing & fortress visibility:
## - Sparring (SPARRING_STRIKE/SPARRING_DODGE/SPARRING_EVENT): routes to sparring report (S flag) with NO D_D bottom-line spam.
## - Distant wild-animal fight (no fortress citizen involved): routes to combat report (UCR) with NO D_D bottom-line spam.
## - Fortress citizen attacked by wildlife/hostile: routes to combat report (UCR, C flag) AND alerts/displays in fortress mode.
func trigger_combat_event(
	attacker_id: int,
	defender_id: int,
	event_type: String = "COMBAT_STRIKE",
	action_verb: String = "strikes"
) -> Dictionary:
	var atk: Dictionary = get_creature_by_id(attacker_id)
	var def: Dictionary = get_creature_by_id(defender_id)
	var atk_name: String = CreatureTable.format_creature_name(atk) if not atk.is_empty() else "Fighter"
	var def_name: String = CreatureTable.format_creature_name(def) if not def.is_empty() else "Target"
	var loc: Variant = null
	if not atk.is_empty():
		loc = Vector3i(int(atk["x"]), int(atk["y"]), int(atk["z"]))
	elif not def.is_empty():
		loc = Vector3i(int(def["x"]), int(def["y"]), int(def["z"]))
	var ents: Array = []
	if not atk.is_empty():
		ents.append(_make_entity_ref(int(atk["id"]), atk_name, "creature"))
	if not def.is_empty():
		ents.append(_make_entity_ref(int(def["id"]), def_name, "creature"))
	var ev_u: String = event_type.strip_edges().to_upper()
	var lbl: String = ev_u.to_lower()
	if not CP437.ANNOUNCEMENT_TYPES.has(lbl):
		lbl = "combat"
	var msg: String = "%s %s %s!" % [atk_name, action_verb, def_name]

	var routing_override: Dictionary = {}
	var is_sparring: bool = ev_u in ["SPARRING_EVENT", "SPARRING_STRIKE", "SPARRING_DODGE"]
	var def_is_citizen: bool = (not def.is_empty() and str(def.get("faction", "")) == "fortress")
	var atk_is_citizen: bool = (not atk.is_empty() and str(atk.get("faction", "")) == "fortress")
	if is_sparring:
		routing_override = get_effective_routing(ev_u)
		routing_override["d_display"] = false
	elif game_mode == "fortress" and def_is_citizen and not atk_is_citizen:
		# Citizen attacked by wildlife/hostile: fortress combat alert rule fires in addition to UCR report.
		routing_override = get_effective_routing(ev_u)
		routing_override["d_display"] = true
		routing_override["alert"] = true
		routing_override["ucr"] = true
	return add_announcement(msg, lbl, ev_u, loc, ents, routing_override)


## Emits one of the exact 10 unit-state labels (Prompt 12.8 Req 2) with per-unit repeat suppression.
func trigger_unit_state_event(
	unit_id: int,
	label_id: String,
	params: Dictionary = {},
	extra_entities: Array = []
) -> Dictionary:
	var key: String = label_id.strip_edges().to_upper()
	if not (key in AnnouncementCatalogue.UNIT_STATE_10_LABELS):
		return {}
	if not AnnouncementCatalogue.is_allowed_in_mode(key, game_mode):
		return {}
	var cooldown: int = int(AnnouncementCatalogue.UNIT_STATE_COOLDOWN_TICKS.get(key, 20))
	var ck: String = "%d:%s" % [unit_id, key]
	if unit_state_last_tick.has(ck):
		var last_t: int = int(unit_state_last_tick[ck])
		if tick - last_t < cooldown:
			return {
				"suppressed": true,
				"event_type": key,
				"unit_id": unit_id,
				"cooldown": cooldown,
			}
	unit_state_last_tick[ck] = tick

	var u: Dictionary = get_creature_by_id(unit_id)
	var p: Dictionary = params.duplicate()
	var loc: Variant = null
	var ents: Array = []
	if not u.is_empty():
		var uname: String = CreatureTable.format_creature_name(u)
		var uprof: String = AnnouncementCatalogue.resolve_unit_profession(u)
		if not p.has("unit"):
			p["unit"] = uname
		if not p.has("name"):
			p["name"] = uname
		if not p.has("Profession"):
			p["Profession"] = uprof
		loc = Vector3i(int(u.get("x", 0)), int(u.get("y", 0)), int(u.get("z", 0)))
		ents.append(_make_entity_ref(unit_id, uname, "creature"))
	for ex in extra_entities:
		ents.append(ex)
	return emit_catalogue_announcement(key, p, loc, ents)


## Emits an adventure-mode label (Prompt 12.8 Req 3). Strictly blocked in fortress mode.
func trigger_adventure_event(
	label_id: String,
	params: Dictionary = {},
	loc: Variant = null,
	involved_entities: Array = []
) -> Dictionary:
	var key: String = label_id.strip_edges().to_upper()
	var m: String = game_mode.strip_edges().to_lower()
	if m != "adventurer" and m != "adventure":
		return {}
	if not AnnouncementCatalogue.is_allowed_in_mode(key, game_mode):
		return {}
	return emit_catalogue_announcement(key, params, loc, involved_entities)


## Advances the adventure clock by `hours_delta` hours (adventure mode only).
## Fires DAWN_BREAKS (06:00), NOON (12:00), and NIGHTFALL (20:00) by the adventure clock rule,
## never by fortress calendar announcements and never in fortress mode.
func advance_adventure_clock(hours_delta: int = 1) -> Array[Dictionary]:
	var emitted: Array[Dictionary] = []
	var m: String = game_mode.strip_edges().to_lower()
	if m != "adventurer" and m != "adventure":
		return emitted
	var steps: int = maxi(1, hours_delta)
	for _s in range(steps):
		adventure_hour = (adventure_hour + 1) % 24
		if adventure_hour == 6:
			var r_dawn: Dictionary = trigger_adventure_event("DAWN_BREAKS")
			if not r_dawn.is_empty():
				emitted.append(r_dawn)
		elif adventure_hour == 12:
			var r_noon: Dictionary = trigger_adventure_event("NOON")
			if not r_noon.is_empty():
				emitted.append(r_noon)
		elif adventure_hour == 20:
			var r_night: Dictionary = trigger_adventure_event("NIGHTFALL")
			if not r_night.is_empty():
				emitted.append(r_night)
	return emitted


## Emits a canonical AnnouncementCatalogue entry with exact substituted text, fixed per-label colour
## (never parsed from announcements.txt), location-bearing enforcement, and announcements.txt routing.
func emit_catalogue_announcement(
	label_id: String,
	params: Dictionary = {},
	loc: Variant = null,
	involved_entities: Array = []
) -> Dictionary:
	var key: String = label_id.strip_edges().to_upper()
	if key == "EMBARK_ARRIVAL":
		return {}
	if not AnnouncementCatalogue.is_allowed_in_mode(key, game_mode):
		return {}
	var msg: String = AnnouncementCatalogue.format_text(key, params)
	var col_slot: int = AnnouncementCatalogue.get_label_color_slot(key, CP437.LGRAY)
	var eff_loc: Variant = loc if AnnouncementCatalogue.is_location_bearing(key) else null
	var rec: Dictionary = add_announcement(msg, col_slot, key, eff_loc, involved_entities)
	if not rec.is_empty() and AnnouncementFamilies.has_label(key):
		var frow: Dictionary = AnnouncementFamilies.get_row_by_label(key)
		rec["firing_moment"] = str(frow.get("firing_moment", ""))
		rec["announcement_family"] = str(frow.get("family", ""))
	return rec


func add_announcement(
	text: String,
	col_or_label: Variant = "routine",
	event_type: String = "",
	loc: Variant = null,
	involved_entities: Array = [],
	routing_override: Dictionary = {}
) -> Dictionary:
	var label: String = "routine"
	var slot: int = CP437.LGRAY
	if col_or_label is String:
		label = str(col_or_label)
		slot = CP437.get_announcement_color(label, CP437.LGRAY)
	else:
		slot = CP437.safe_fg(int(col_or_label), CP437.BLACK)
		match slot:
			CP437.LRED, CP437.RED:
				label = "danger"
			CP437.YELLOW:
				label = "warning"
			CP437.LMAGENTA:
				label = "legendary"
			CP437.LCYAN:
				label = "system_info"
			CP437.LGREEN:
				label = "system_pass"
			CP437.WHITE:
				label = "emphasis"
			_:
				label = "routine"

	var producer_label: String = event_type.strip_edges().to_upper() if not event_type.strip_edges().is_empty() else _infer_event_type(label)
	# FULL batch 8: invented producer labels migrate to genuine 339 types here,
	# the single choke point; producer_label kept for provenance.
	var ev_type: String = AnnouncementsConfig.resolve_label(producer_label)
	# Prompt 12.7 Req 4 & Prompt 12.8 Req 3: enforce mode separation for catalogue labels (D_ fortress vs adventure)
	if AnnouncementCatalogue.has_label(ev_type) and not AnnouncementCatalogue.is_allowed_in_mode(ev_type, game_mode):
		return {}
	# Fixed per-label colour from AnnouncementCatalogue always wins (never editable in announcements.txt)
	if AnnouncementCatalogue.has_label(ev_type):
		slot = AnnouncementCatalogue.get_label_color_slot(ev_type, slot)
		label = ev_type.to_lower()
	var category: String = ev_type.to_lower()
	var rx: Variant = null
	var ry: Variant = null
	var rz: Variant = null
	var has_loc: bool = false
	if loc is Vector3i:
		var v3: Vector3i = loc as Vector3i
		rx = v3.x
		ry = v3.y
		rz = v3.z
		has_loc = true
	elif loc is Dictionary:
		var ld: Dictionary = loc as Dictionary
		if ld.has("x") and ld.has("y") and ld.has("z") and ld["x"] != null and ld["y"] != null and ld["z"] != null:
			rx = int(ld["x"])
			ry = int(ld["y"])
			rz = int(ld["z"])
			has_loc = true

	var routing: Dictionary = routing_override.duplicate() if not routing_override.is_empty() else get_effective_routing(ev_type)
	var date_s: String = get_date_string()
	var ents: Array = _normalize_involved_entities(involved_entities)

	announcement_seq += 1
	total_announcements_added += 1
	var rec: Dictionary = {
		"id": total_announcements_added,
		"seq": announcement_seq,
		"tick": tick,
		"date_str": date_s,
		"date": date_s,
		"event_type": ev_type,
		"producer_label": producer_label,
		"category": category,
		"label": label,
		"mode": game_mode,
		"text": text,
		"color_slot": slot & 15,
		"color": slot & 15,
		"slot_name": CP437.slot_name(slot),
		"x": rx,
		"y": ry,
		"z": rz,
		"has_location": has_loc,
		"involved_entities": ents,
		"routing": routing,
		"report_ids": [],
		"created_report": false,
		"created_report_kind": "",
	}
	if _in_tick_phase:
		_tick_staged_announcements.append(rec)
		return rec
	_commit_announcement_record(rec)
	return rec


## Commits a single announcement record to reports, gamelog, bottom announcement lines, and the bounded `announcements` list.
func _commit_announcement_record(rec: Dictionary) -> void:
	_route_report_for_announcement(rec)
	if is_announcement_visible_for_display(rec):
		session_gamelog.append(_format_gamelog_line(rec))
		_push_bottom_announcement_line(rec)
	announcements.append(rec)
	while announcements.size() > MAX_ANNOUNCEMENT_LIST:
		announcements.remove_at(0)


## Pushes a display-visible announcement onto `bottom_announcement_lines` (displaced-only cap N=3 per Prompt 12.6/12.15).
func _push_bottom_announcement_line(rec: Dictionary, deduplicate_by_id: bool = false) -> void:
	var norm: Dictionary = AnnouncementPresentation.normalize_bottom_line_entry(rec, tick)
	norm["age_ticks"] = 0
	if deduplicate_by_id:
		var tid: int = int(norm.get("id", -1))
		if tid > 0:
			for i in range(bottom_announcement_lines.size() - 1, -1, -1):
				if int(bottom_announcement_lines[i].get("id", -2)) == tid:
					bottom_announcement_lines.remove_at(i)
	bottom_announcement_lines.append(norm)
	var cap: int = AnnouncementPresentation.INTERIM_BOTTOM_LINE_COUNT
	while bottom_announcement_lines.size() > cap:
		bottom_announcement_lines.remove_at(0)


## Queues a deterministic scripted announcement burst to fire during _step_6_update_events()
## on `target_tick` (or on the next executed tick when target_tick <= 0). Serialized with saves
## so save/load straddling the generating tick produces identical announcement order.
func enqueue_scripted_tick_burst(items: Array[Dictionary], target_tick: int = 0) -> void:
	_scripted_tick_bursts.append({
		"target_tick": target_tick,
		"items": items.duplicate(true),
	})


## Emits any scripted bursts scheduled for the current tick inside _step_6_update_events().
func _drain_scripted_tick_bursts() -> void:
	if _scripted_tick_bursts.is_empty():
		return
	var remaining: Array[Dictionary] = []
	for b in _scripted_tick_bursts:
		var t_tick: int = int(b.get("target_tick", 0))
		if t_tick <= 0 or t_tick == tick:
			var items_v: Variant = b.get("items", [])
			if items_v is Array:
				for it_v in (items_v as Array):
					if it_v is Dictionary:
						var it: Dictionary = it_v as Dictionary
						var loc_v: Variant = it.get("loc", null)
						if loc_v is Dictionary:
							var ld: Dictionary = loc_v as Dictionary
							loc_v = Vector3i(int(ld.get("x", 0)), int(ld.get("y", 0)), int(ld.get("z", world.surface_z)))
						var r_ovr: Dictionary = it.get("routing_override", {}) if it.get("routing_override") is Dictionary else {}
						var ents: Array = it.get("involved_entities", []) if it.get("involved_entities") is Array else []
						add_announcement(
							str(it.get("text", "")),
							it.get("col_or_label", "routine"),
							str(it.get("event_type", "")),
							loc_v,
							ents,
							r_ovr
						)
		elif t_tick > tick:
			remaining.append(b)
	_scripted_tick_bursts = remaining


## Formats a single gamelog line for an announcement record.
static func _format_gamelog_line(a: Dictionary) -> String:
	var loc_tag: String = " (%d,%d,Z%d)" % [int(a["x"]), int(a["y"]), int(a["z"])] if bool(a.get("has_location", false)) else ""
	return "[T:%d | %s | %s]%s %s" % [
		int(a.get("tick", 0)),
		str(a.get("date_str", "")),
		str(a.get("event_type", "SYSTEM")),
		loc_tag,
		str(a.get("text", "")),
	]


## Returns true if an announcement record is visible for display in the given mode.
## For job cancellations carrying `cancel_reason_id`, applies the standing-order filter
## (`none`/`some`/`most`/`all`) as a display-only gate without altering simulation behaviour.
func is_announcement_visible_for_display(a: Dictionary, eff_mode: String = "") -> bool:
	var m: String = game_mode if eff_mode.is_empty() else eff_mode
	var r: Dictionary = a.get("routing", {})
	if not (AnnouncementsConfig.should_display_for_mode(r, m) or bool(a.get("repeated_from_box", false))):
		return false
	if a.has("cancel_reason_id"):
		var rid: String = str(a.get("cancel_reason_id", ""))
		if not rid.is_empty():
			return JobCancellationCatalogue.is_reason_visible(rid, job_cancel_filter)
	return true


## Returns the newest up to `max_lines` announcements permitted on the bottom announcement lines
## for the active mode (D_D in fortress, A_D in adventurer, A_D or D_D in arena).
## Sole-owner rules (AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE): N=3, overlay, map_cols, newest last, displaced-only (VERIFY), per-event (no xN compression).
## Serialise-exactly (row g): when mode_override is empty, returns the explicitly maintained/restored `bottom_announcement_lines` in saved order.
func get_bottom_announcement_lines(max_lines: int = 3, mode_override: String = "") -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	if max_lines <= 0:
		return out
	if mode_override.is_empty():
		var start_idx: int = maxi(0, bottom_announcement_lines.size() - max_lines)
		for i in range(start_idx, bottom_announcement_lines.size()):
			var b: Dictionary = bottom_announcement_lines[i]
			if b.has("cancel_reason_id"):
				var rid: String = str(b.get("cancel_reason_id", ""))
				if not rid.is_empty() and not JobCancellationCatalogue.is_reason_visible(rid, job_cancel_filter):
					continue
			out.append(b)
		return out
	var eff_mode: String = mode_override
	for i in range(announcements.size() - 1, -1, -1):
		var a: Dictionary = announcements[i]
		if is_announcement_visible_for_display(a, eff_mode):
			out.append(a)
			if out.size() >= max_lines:
				break
	out.reverse()
	return out


## Surfaces a dismissed BOX/DO_MEGA announcement in both the bottom announcement lines
## and the `a` announcements list without creating a duplicate record or re-triggering
## a BOX modal, pause, or recenter.
func append_dismissed_box_repeat(dismissed_rec: Dictionary) -> Dictionary:
	var has_id: bool = dismissed_rec.has("id")
	var target_id: int = int(dismissed_rec.get("id", -1))
	var existing_idx: int = -1
	if has_id:
		for i in range(announcements.size() - 1, -1, -1):
			if int(announcements[i].get("id", -2)) == target_id:
				existing_idx = i
				break

	if existing_idx != -1:
		var existing: Dictionary = announcements[existing_idx]
		var r: Dictionary = (existing.get("routing", {}) as Dictionary).duplicate()
		if game_mode == "adventurer":
			r["a_display"] = true
		else:
			r["d_display"] = true
		existing["routing"] = r
		existing["repeated_from_box"] = true
		if existing_idx != announcements.size() - 1:
			announcements.remove_at(existing_idx)
			announcements.append(existing)
		_push_bottom_announcement_line(existing, true)
		return existing

	# Fallback only if the original record was evicted or never stored in announcements.
	announcement_seq += 1
	total_announcements_added += 1
	var repeat_rec: Dictionary = dismissed_rec.duplicate(true)
	repeat_rec["id"] = target_id if has_id else total_announcements_added
	repeat_rec["seq"] = int(dismissed_rec.get("seq", announcement_seq))
	repeat_rec["tick"] = int(dismissed_rec.get("tick", tick))
	repeat_rec["date_str"] = str(dismissed_rec.get("date_str", get_date_string()))
	repeat_rec["date"] = repeat_rec["date_str"]
	repeat_rec["repeated_from_box"] = true
	repeat_rec["routing"] = {
		"a_display": game_mode == "adventurer",
		"d_display": game_mode != "adventurer",
		"pause": false,
		"recenter": false,
		"box": false,
		"ucr": false,
		"ucr_a": false,
		"alert": false,
	}
	announcements.append(repeat_rec)
	while announcements.size() > MAX_ANNOUNCEMENT_LIST:
		announcements.remove_at(0)
	_push_bottom_announcement_line(repeat_rec, true)
	return repeat_rec


## Returns all announcements permitted in the `a` announcements screen for the active mode (bounded by MAX_ANNOUNCEMENT_LIST).
func get_log_announcements(mode_override: String = "") -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var eff_mode: String = game_mode if mode_override.is_empty() else mode_override
	for a in announcements:
		if is_announcement_visible_for_display(a, eff_mode):
			out.append(a)
	return out


## Returns the full session gamelog lines (retaining all emitted entries even after old ones drop off the `a` list).
func get_game_log_lines() -> Array[String]:
	if not session_gamelog.is_empty():
		return session_gamelog.duplicate()
	var lines: Array[String] = []
	for a in get_log_announcements():
		lines.append(_format_gamelog_line(a))
	return lines


## Returns the live count of idle adult fortress citizens (classic DF 0.47.05 Idlers counter).
func get_idle_citizen_count() -> int:
	# Prompt 17.10 sole idle definition; no private count.
	return UnitListPrecedenceOwner.idle_count(creatures)


## Executes exactly one deterministic simulation tick in fixed order.
## Announcements generated during phases 1..6 are staged and committed at the pinned
## end-of-tick processing point (_step_7_commit_tick_announcements), never mid-phase.
var step_us: Dictionary = {}
func _timed(name: String, fn: Callable) -> void:
	var t0 := Time.get_ticks_usec()
	fn.call()
	step_us[name] = int(step_us.get(name, 0)) + Time.get_ticks_usec() - t0


func step_tick() -> void:
	# Prompt 14.10 NumericLimits: s64 tick saturates, never wraps.
	var _prev_tick: int = tick
	if tick < NumericLimits.INT64_MAX:
		tick += 1
	# Prompt 14.11: boundary consumers fire once, in published order,
	# keyed to the tick transition; automatic calendar consumers only
	# here (scheduled instances fire via CalendarBoundaryOwner).
	if tick != _prev_tick and tick % TickPhaseCalendar.TICKS_PER_DAY == 0:
		var _cb = CalendarBoundaryOwner.deserialize(calendar_boundary_state)
		_cb.process_transition(_prev_tick, tick)
		calendar_boundary_state = _cb.serialize()
	for bl in bottom_announcement_lines:
		bl["age_ticks"] = int(bl.get("age_ticks", 0)) + 1
	_in_tick_phase = true
	_tick_staged_announcements.clear()
	_step_1_drain_inputs()
	_timed("_step_2_update_creatures", _step_2_update_creatures)
	_timed("_step_3_update_jobs", _step_3_update_jobs)
	_timed("_step_farm_crops", _step_farm_crops)
	_timed("_step_mechanisms", _step_mechanisms)
	_timed("_step_4_update_fluids", _step_4_update_fluids)
	_timed("_step_falling_items", _step_falling_items)
	_timed("_step_5_update_temperature", _step_5_update_temperature)
	_timed("_step_6_update_events", _step_6_update_events)
	_timed("_step_stress_tick", _step_stress_tick)
	_timed("_step_needs_tick", _step_needs_tick)
	_timed("_step_breakdown_tick", _step_breakdown_tick)
	_timed("_step_entity_positions", _step_entity_positions)
	_in_tick_phase = false
	_step_7_commit_tick_announcements()
	evaluate_report_degradation(tick)


## STEP 7 (Prompt 12.10): Pinned end-of-tick announcement processing point.
## Sorts all announcements staged during this tick by deterministic (tick, seq, id)
## generation order and commits them after all map/creature/job/fluid/temp updates complete.
func _step_7_commit_tick_announcements() -> void:
	last_tick_committed_announcements.clear()
	if _tick_staged_announcements.is_empty():
		return
	var ordered: Array[Dictionary] = AnnouncementPresentation.sort_same_tick_announcements(_tick_staged_announcements)
	_tick_staged_announcements.clear()
	for rec in ordered:
		_commit_announcement_record(rec)
		last_tick_committed_announcements.append(rec)


## STEP 1: Drain queued player inputs at tick boundary.
func _step_1_drain_inputs() -> void:
	if input_queue.is_empty():
		return
	var batch: Array[Dictionary] = input_queue.duplicate(true)
	input_queue.clear()
	for cmd in batch:
		input_history.append({"tick": tick, "cmd": cmd})
		_apply_input_command(cmd)



## M1 Lane2 marker/automining (VRF-10.2): marker designations are
## placed but create no job until M Toggle Standard/Marking converts
## them; automining only on revealed ore/gem, neighbours of same
## material marked for mining after the tile is processed.
func _is_ore_gem_idx(i: int) -> bool:
	var cat: String = GlyphTable.get_material_category(world.material[i])
	return cat == GlyphTable.CAT_ORE or cat == GlyphTable.CAT_GEM

func _cancel_designation_jobs_at(x: int, y: int, z: int) -> void:
	for j in jobs:
		if not bool(j["done"]) and int(j["x"]) == x and int(j["y"]) == y and int(j["z"]) == z and str(j["type"]) in DESIGNATION_JOB_TYPES:
			j["done"] = true
			var cid: int = int(j["assigned_id"])
			if cid > 0:
				var c: Dictionary = get_creature_by_id(cid)
				if not c.is_empty() and int(c.get("job_id", 0)) == int(j["id"]):
					c["job_id"] = 0
					c["state"] = "Idle"
					c["path"] = []

func _set_marker_mode(x: int, y: int, z: int, marker: bool) -> void:
	if marker:
		world.set_designation_flag(x, y, z, SimWorld.DF_MARKER)
		_cancel_designation_jobs_at(x, y, z)
	else:
		world.clear_designation_flag(x, y, z, SimWorld.DF_MARKER)

func _ensure_desig_job(jtype: String, x: int, y: int, z: int, marker: bool) -> void:
	if marker:
		_cancel_designation_jobs_at(x, y, z)
	else:
		_ensure_job(jtype, x, y, z)

func _automine_expand(x: int, y: int, z: int, mat: int) -> int:
	var added: int = 0
	for dy in range(-1, 2):
		for dx in range(-1, 2):
			if dx == 0 and dy == 0:
				continue
			var nx: int = x + dx
			var ny: int = y + dy
			if not world.in_bounds(nx, ny, z) or world.is_edge_tile(nx, ny):
				continue
			var ni: int = world.idx(nx, ny, z)
			if not world.is_revealed_idx(ni):
				continue
			if world.shape[ni] != SimWorld.SHAPE_WALL or world.material[ni] != mat:
				continue
			if (world.designation[ni] & SimWorld.DF_DIG) != 0:
				continue
			world.set_designation_flag(nx, ny, z, SimWorld.DF_DIG | SimWorld.DF_AUTOMINE)
			world.set_designation_priority(nx, ny, z, world.get_designation_priority(x, y, z))
			_ensure_job("mine", nx, ny, z)
			added += 1
	return added

func _apply_input_command(cmd: Dictionary) -> void:
	var ctype: String = str(cmd.get("type", ""))
	var x: int = int(cmd.get("x", 0))
	var y: int = int(cmd.get("y", 0))
	var z: int = int(cmd.get("z", world.surface_z))
	if not world.in_bounds(x, y, z):
		return

	# Map edge rule: edge tiles block digging, construction, and shape mutation
	var is_edge_blocked_cmd: bool = ctype in [
		"designate_mine", "designate_channel", "designate_up_stair", "designate_down_stair",
		"designate_ud_stair", "designate_up_ramp", "designate_remove_stairs",
		"designate_chop", "designate_smooth", "designate_toggle_marking",
		"designate_engrave", "designate_fortify",
		"build_wall", "build_floor", "build_door", "build_workshop", "build_farm_plot",
		"build_trade_depot", "build_furniture", "build_floodgate", "build_hatch",
		"build_bridge", "build_stairs", "build_ramp", "build_fortification",
		"set_stockpile", "edit_shape", "edit_desig_toggle",
	]
	if is_edge_blocked_cmd and world.is_edge_tile(x, y):
		add_announcement("Map edge (%d,%d,Z%d) blocks digging and construction!" % [x, y, z], CP437.LIGHT_RED)
		return

	var i: int = world.idx(x, y, z)
	var sh: int = world.shape[i]
	var is_rev: bool = world.is_revealed_idx(i)
	var marker_only: bool = bool(cmd.get("marker_only", false))
	var automining: bool = bool(cmd.get("automining", false))

	# Hidden-state enforcement: only blind mining designation and clearing are permitted on unrevealed tiles.
	# All other designations, builds, stockpiles, and Look-mode edits require the tile to be revealed.
	if not is_rev and ctype != "designate_mine" and ctype != "designate_clear":
		return

	match ctype:
		"designate_mine":
			# On unrevealed tiles, accept dig designation without revealing/leaking shape;
			# miners verify wall shape once they dig adjacent and reveal the tile.
			# Automining: revealed ore/gem only, never blind/non-ore.
			if automining and not (is_rev and sh == SimWorld.SHAPE_WALL and _is_ore_gem_idx(i)):
				pass
			elif not is_rev or sh == SimWorld.SHAPE_WALL:
				world.set_designation_flag(x, y, z, SimWorld.DF_DIG | (SimWorld.DF_AUTOMINE if automining else 0))
				if not automining:
					world.clear_designation_flag(x, y, z, SimWorld.DF_AUTOMINE)
				if cmd.has("priority"):
					world.set_designation_priority(x, y, z, int(cmd["priority"]))
				_set_marker_mode(x, y, z, marker_only)
				_ensure_desig_job("mine", x, y, z, marker_only)
				add_announcement("Designated mining at (%d,%d,Z%d)." % [x, y, z], CP437.YELLOW)
		"designate_channel":
			if sh == SimWorld.SHAPE_FLOOR:
				world.set_designation_flag(x, y, z, SimWorld.DF_CHANNEL)
				if cmd.has("priority"):
					world.set_designation_priority(x, y, z, int(cmd["priority"]))
				_set_marker_mode(x, y, z, marker_only)
				_ensure_desig_job("channel", x, y, z, marker_only)
				add_announcement("Designated channel at (%d,%d,Z%d)." % [x, y, z], CP437.YELLOW)
		"designate_up_stair", "designate_down_stair", "designate_ud_stair", "designate_up_ramp", "designate_remove_stairs":
			# M1 Lane2: u/j/i/r/z genuine tools. Validity PARTIAL: floor/wall
			# carve shapes from capture-b surface placement; ramp wall-only,
			# remove only existing up/ud stair or ramp. Revealed-only here
			# (blind stair designation unevidenced, unlike blind mine).
			var stair_spec: Array = {
				"designate_up_stair": [SimWorld.DF_UP_STAIR, "dig_up_stair", [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_WALL, SimWorld.SHAPE_STAIRS_DOWN], "up stair"],
				"designate_down_stair": [SimWorld.DF_DOWN_STAIR, "dig_down_stair", [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_STAIRS_UP], "down stair"],
				"designate_ud_stair": [SimWorld.DF_UD_STAIR, "dig_ud_stair", [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_WALL], "up/down stair"],
				"designate_up_ramp": [SimWorld.DF_UP_RAMP, "dig_up_ramp", [SimWorld.SHAPE_WALL], "up ramp"],
				"designate_remove_stairs": [SimWorld.DF_REMOVE_STAIRS, "remove_stairs", [SimWorld.SHAPE_STAIRS_UP, SimWorld.SHAPE_STAIRS_UPDOWN, SimWorld.SHAPE_RAMP], "remove up stairs/ramps"],
			}[ctype]
			var stair_automine: bool = automining and ctype != "designate_remove_stairs"
			if stair_automine and not (is_rev and _is_ore_gem_idx(i)):
				pass
			elif sh in stair_spec[2]:
				world.set_designation_flag(x, y, z, int(stair_spec[0]) | (SimWorld.DF_AUTOMINE if stair_automine else 0))
				if not stair_automine:
					world.clear_designation_flag(x, y, z, SimWorld.DF_AUTOMINE)
				if cmd.has("priority"):
					world.set_designation_priority(x, y, z, int(cmd["priority"]))
				_set_marker_mode(x, y, z, marker_only)
				_ensure_desig_job(str(stair_spec[1]), x, y, z, marker_only)
				add_announcement("Designated %s at (%d,%d,Z%d)." % [str(stair_spec[3]), x, y, z], CP437.YELLOW)
		"designate_chop":
			if GlyphTable.is_flora_tree(world.flora[i]):
				world.set_designation_flag(x, y, z, SimWorld.DF_CHOP)
				if cmd.has("priority"):
					world.set_designation_priority(x, y, z, int(cmd["priority"]))
				_set_marker_mode(x, y, z, marker_only)
				_ensure_desig_job("chop", x, y, z, marker_only)
				add_announcement("Designated tree felling at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_GREEN)
		"designate_smooth":
			if (sh == SimWorld.SHAPE_FLOOR or sh == SimWorld.SHAPE_WALL) and world.smoothing[i] == SimWorld.SMOOTH_ROUGH:
				world.set_designation_flag(x, y, z, SimWorld.DF_SMOOTH)
				if cmd.has("priority"):
					world.set_designation_priority(x, y, z, int(cmd["priority"]))
				_set_marker_mode(x, y, z, marker_only)
				_ensure_desig_job("smooth", x, y, z, marker_only)
				add_announcement("Designated smoothing at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"designate_engrave":
			if (sh == SimWorld.SHAPE_FLOOR or sh == SimWorld.SHAPE_WALL) and world.smoothing[i] >= SimWorld.SMOOTH_SMOOTHED:
				world.set_designation_flag(x, y, z, SimWorld.DF_ENGRAVE)
				if cmd.has("priority"):
					world.set_designation_priority(x, y, z, int(cmd["priority"]))
				_set_marker_mode(x, y, z, marker_only)
				_ensure_desig_job("engrave", x, y, z, marker_only)
				add_announcement("Designated engraving at (%d,%d,Z%d)." % [x, y, z], CP437.YELLOW)
		"designate_fortify":
			if sh == SimWorld.SHAPE_WALL:
				world.set_designation_flag(x, y, z, SimWorld.DF_FORTIFY)
				if cmd.has("priority"):
					world.set_designation_priority(x, y, z, int(cmd["priority"]))
				_set_marker_mode(x, y, z, marker_only)
				_ensure_desig_job("fortify", x, y, z, marker_only)
				add_announcement("Designated fortification carving at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"designate_remove_construction":
			if world.is_constructed_idx(i) or sh == SimWorld.SHAPE_WALL or sh == SimWorld.SHAPE_FORTIFICATION:
				world.set_designation_flag(x, y, z, SimWorld.DF_REMOVE_CONSTRUCTION)
				if cmd.has("priority"):
					world.set_designation_priority(x, y, z, int(cmd["priority"]))
				_set_marker_mode(x, y, z, marker_only)
				_ensure_desig_job("mine", x, y, z, marker_only)
				add_announcement("Designated construction removal at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_RED)
		"designate_toggle_marking":
			var work_mask: int = SimWorld.DF_ALL_MASK & ~(SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
			if (world.designation[i] & work_mask) != 0:
				if (world.designation[i] & SimWorld.DF_MARKER) != 0:
					world.clear_designation_flag(x, y, z, SimWorld.DF_MARKER)
					var flag_jobs: Array = [[SimWorld.DF_DIG, "mine"], [SimWorld.DF_REMOVE_CONSTRUCTION, "mine"], [SimWorld.DF_CHANNEL, "channel"], [SimWorld.DF_UP_STAIR, "dig_up_stair"], [SimWorld.DF_DOWN_STAIR, "dig_down_stair"], [SimWorld.DF_UD_STAIR, "dig_ud_stair"], [SimWorld.DF_UP_RAMP, "dig_up_ramp"], [SimWorld.DF_REMOVE_STAIRS, "remove_stairs"], [SimWorld.DF_CHOP, "chop"], [SimWorld.DF_SMOOTH, "smooth"], [SimWorld.DF_ENGRAVE, "engrave"], [SimWorld.DF_FORTIFY, "fortify"]]
					for fj in flag_jobs:
						if (world.designation[i] & int(fj[0])) != 0:
							_ensure_job(str(fj[1]), x, y, z)
				else:
					_set_marker_mode(x, y, z, true)
		"designate_clear":
			world.clear_all_designations(x, y, z)
			_cancel_jobs_at(x, y, z)
		"build_wall":
			if sh == SimWorld.SHAPE_FLOOR and not GlyphTable.is_flora_tree(world.flora[i]):
				_ensure_job("build_wall", x, y, z)
				add_announcement("Queued stone wall at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"build_floor":
			if sh == SimWorld.SHAPE_OPEN_SPACE or sh == SimWorld.SHAPE_FLOOR:
				_ensure_job("build_floor", x, y, z)
				add_announcement("Queued stone floor at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"build_door":
			if sh == SimWorld.SHAPE_FLOOR and world.get_buildings_at(x, y, z).is_empty():
				_ensure_job("build_door", x, y, z)
				add_announcement("Queued door at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"build_floodgate":
			if sh == SimWorld.SHAPE_FLOOR and world.get_buildings_at(x, y, z).is_empty():
				_ensure_job("build_floodgate", x, y, z)
				add_announcement("Queued floodgate at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"build_hatch":
			if (sh == SimWorld.SHAPE_FLOOR or sh == SimWorld.SHAPE_STAIRS_DOWN or sh == SimWorld.SHAPE_STAIRS_UPDOWN) and world.get_buildings_at(x, y, z).is_empty():
				_ensure_job("build_hatch", x, y, z)
				add_announcement("Queued hatch cover at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"build_workshop":
			var wtype: String = str(cmd.get("workshop_type", "mason"))
			if not GlyphTable.WORKSHOP_PATTERNS.has(wtype):
				wtype = "mason"
			var wmat: int = int(cmd.get("material", SimWorld.M_STONE_BRICK))
			var wname: String = str(GlyphTable.WORKSHOP_PATTERNS[wtype].get("name", "Workshop"))
			if can_place_footprint(x, y, z, 3, 3):
				_ensure_job("build_workshop", x, y, z, {"workshop_type": wtype, "material": wmat})
				add_announcement("Queued %s at (%d,%d,Z%d)." % [wname, x, y, z], CP437.LIGHT_CYAN)
			else:
				add_announcement("Cannot place %s at (%d,%d,Z%d): 3x3 area blocked." % [wname, x, y, z], CP437.LIGHT_RED)
		"queue_workshop_job":
			var qjtype: String = str(cmd.get("job_type", ""))
			var qjob: Dictionary = queue_workshop_job(qjtype, x, y, z,
				{"repeat": bool(cmd.get("repeat", false))})
			if qjob.is_empty():
				add_announcement("Cannot queue %s here: no matching workshop." % qjtype, CP437.LIGHT_RED)
			else:
				add_announcement("Queued %s." % str(qjob.get("label", qjtype)), CP437.LIGHT_CYAN)
		"cancel_job":
			cancel_job_by_id(int(cmd.get("job_id", 0)))
		"toggle_job_repeat":
			var rjob: Dictionary = _find_job(int(cmd.get("job_id", 0)))
			if not rjob.is_empty():
				rjob["repeat"] = not bool(rjob.get("repeat", false))
				_sync_job_flag(rjob, "repeat", bool(rjob["repeat"]))
		"toggle_job_suspend":
			var sjob: Dictionary = _find_job(int(cmd.get("job_id", 0)))
			if not sjob.is_empty():
				if bool(sjob.get("suspended", false)):
					resume_suspended_job(int(sjob["id"]))
				else:
					sjob["suspended"] = true
					_sync_job_flag(sjob, "suspend", true)
					if int(sjob.get("assigned_id", 0)) > 0:
						var sw: Dictionary = get_creature_by_id(int(sjob["assigned_id"]))
						if not sw.is_empty() and int(sw.get("job_id", 0)) == int(sjob["id"]):
							sw["job_id"] = 0
							sw["state"] = "Idle"
							sw["path"] = []
					sjob["assigned_id"] = 0
		"build_trade_depot":
			if can_place_footprint(x, y, z, 5, 5):
				_ensure_job("build_trade_depot", x, y, z)
				add_announcement("Queued Trade Depot (5x5) at (%d,%d,Z%d)." % [x, y, z], CP437.YELLOW)
			else:
				add_announcement("Cannot place Trade Depot at (%d,%d,Z%d): 5x5 area blocked." % [x, y, z], CP437.LIGHT_RED)
		"build_farm_plot":
			var fw: int = clampi(int(cmd.get("w", 3)), 1, 10)
			var fh: int = clampi(int(cmd.get("h", 3)), 1, 10)
			var crop: String = str(cmd.get("crop_species", "plump_helmet"))
			if can_place_footprint(x, y, z, fw, fh):
				_ensure_job("build_farm_plot", x, y, z,
					{"w": fw, "h": fh, "crop_species": crop})
				add_announcement("Queued Farm Plot (%dx%d) at (%d,%d,Z%d)." % [fw, fh, x, y, z], CP437.LIGHT_GREEN)
			else:
				add_announcement("Cannot place Farm Plot at (%d,%d,Z%d): %dx%d area blocked." % [x, y, z, fw, fh], CP437.LIGHT_RED)
		"build_furniture":
			var fkind: String = str(cmd.get("furniture_kind", "bed"))
			if not GlyphTable.FURNITURE_TABLE.has(fkind):
				fkind = "bed"
			var fmat: int = int(cmd.get("material", -1))
			var fname: String = str(GlyphTable.FURNITURE_TABLE[fkind].get("name", fkind.capitalize()))
			if can_place_footprint(x, y, z, 1, 1):
				_ensure_job("build_furniture", x, y, z, {"furniture_kind": fkind, "material": fmat})
				add_announcement("Queued %s at (%d,%d,Z%d)." % [fname, x, y, z], CP437.LIGHT_CYAN)
			else:
				add_announcement("Cannot place %s at (%d,%d,Z%d): tile blocked." % [fname, x, y, z], CP437.LIGHT_RED)
		"build_bridge":
			if sh == SimWorld.SHAPE_FLOOR or sh == SimWorld.SHAPE_OPEN_SPACE:
				_ensure_job("build_bridge", x, y, z)
				add_announcement("Queued bridge at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"build_stairs":
			if sh == SimWorld.SHAPE_FLOOR or sh == SimWorld.SHAPE_WALL:
				_ensure_job("build_stairs", x, y, z)
				add_announcement("Queued up/down stairs at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"build_ramp":
			if sh == SimWorld.SHAPE_FLOOR or sh == SimWorld.SHAPE_WALL:
				_ensure_job("build_ramp", x, y, z)
				add_announcement("Queued stone ramp at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"build_fortification":
			if sh == SimWorld.SHAPE_FLOOR or sh == SimWorld.SHAPE_WALL:
				_ensure_job("build_fortification", x, y, z)
				add_announcement("Queued fortification at (%d,%d,Z%d)." % [x, y, z], CP437.LIGHT_CYAN)
		"set_stockpile":
			var kind: int = int(cmd.get("kind", SimWorld.S_NONE))
			if sh == SimWorld.SHAPE_FLOOR and not GlyphTable.is_flora_tree(world.flora[i]):
				world.set_stockpile(x, y, z, kind)
				if kind != SimWorld.S_NONE:
					add_announcement("Marked %s stockpile at (%d,%d,Z%d)." % [SimWorld.STOCK_NAMES[kind], x, y, z], CP437.LIGHT_MAGENTA)
		# --- Live tile edit commands (from k Look/Inspect mode) ---
		"edit_traffic":
			var cur_tc: int = world.traffic_cost[i]
			var next_tc: int = SimWorld.TRAFFIC_NORMAL
			if cur_tc <= SimWorld.TRAFFIC_HIGH:
				next_tc = SimWorld.TRAFFIC_NORMAL
			elif cur_tc <= SimWorld.TRAFFIC_NORMAL:
				next_tc = SimWorld.TRAFFIC_LOW
			elif cur_tc <= SimWorld.TRAFFIC_LOW:
				next_tc = SimWorld.TRAFFIC_RESTRICTED
			else:
				next_tc = SimWorld.TRAFFIC_HIGH
			world.set_traffic_cost(x, y, z, next_tc)
			add_announcement("Tile (%d,%d,Z%d) traffic -> %s (cost %d). Repath dirty." % [x, y, z, SimWorld.format_traffic_label(next_tc), next_tc], CP437.YELLOW)
		"edit_fluid":
			var ft: int = world.fluid_type[i]
			var fd: int = world.fluid_depth[i]
			if ft == SimWorld.F_NONE:
				world.set_fluid(x, y, z, SimWorld.F_WATER, 3)
				fluid_queue.append(i)
			elif ft == SimWorld.F_WATER and fd < 6:
				world.set_fluid(x, y, z, SimWorld.F_WATER, 6)
				fluid_queue.append(i)
			elif ft == SimWorld.F_WATER:
				world.set_fluid(x, y, z, SimWorld.F_MAGMA, 4)
				world.set_temperature(x, y, z, PathCostTemperature.MAGMA)
				fluid_queue.append(i)
				temp_queue.append(i)
			else:
				world.set_fluid(x, y, z, SimWorld.F_NONE, 0)
			add_announcement("Tile (%d,%d,Z%d) fluid -> %s %d/7." % [x, y, z, SimWorld.FLUID_NAMES[world.fluid_type[i]], world.fluid_depth[i]], CP437.LIGHT_BLUE)
		"edit_contaminant":
			var conts: Array = world.get_contaminants_at(x, y, z)
			if conts.is_empty():
				world.add_contaminant(x, y, z, "mud", 2, CP437.BROWN)
				add_announcement("Tile (%d,%d,Z%d) contaminant -> Mud(2)." % [x, y, z], CP437.BROWN)
			elif str(conts[0]["type"]) == "mud":
				world.clear_contaminants(x, y, z)
				world.add_contaminant(x, y, z, "blood", 3, CP437.RED)
				add_announcement("Tile (%d,%d,Z%d) contaminant -> Blood(3)." % [x, y, z], CP437.LIGHT_RED)
			elif str(conts[0]["type"]) == "blood":
				world.clear_contaminants(x, y, z)
				world.add_contaminant(x, y, z, "ash", 2, CP437.DARK_GREY)
				add_announcement("Tile (%d,%d,Z%d) contaminant -> Ash(2)." % [x, y, z], CP437.LIGHT_GREY)
			else:
				world.clear_contaminants(x, y, z)
				add_announcement("Tile (%d,%d,Z%d) contaminants cleared." % [x, y, z], CP437.LIGHT_GREEN)
		"edit_shape":
			var next_sh: int = (sh + 1) % SimWorld.SHAPE_NAMES.size()
			world.set_shape(x, y, z, next_sh)
			if next_sh == SimWorld.SHAPE_OPEN_SPACE:
				world.set_material(x, y, z, SimWorld.M_AIR)
			elif world.material[i] == SimWorld.M_AIR:
				world.set_material(x, y, z, SimWorld.M_GRANITE)
			world.set_explored(x, y, z, true)
			add_announcement("Tile (%d,%d,Z%d) shape -> %s." % [x, y, z, SimWorld.SHAPE_NAMES[next_sh]], CP437.LIGHT_CYAN)
		"edit_smooth":
			var cur_sm: int = world.smoothing[i]
			if cur_sm == SimWorld.SMOOTH_ROUGH:
				world.set_smoothing(x, y, z, SimWorld.SMOOTH_SMOOTHED)
				add_announcement("Tile (%d,%d,Z%d) surface -> Smoothed." % [x, y, z], CP437.WHITE)
			elif cur_sm == SimWorld.SMOOTH_SMOOTHED:
				var subject: String = ENGRAVING_SUBJECTS[(x + y + z) % ENGRAVING_SUBJECTS.size()]
				world.set_smoothing(x, y, z, SimWorld.SMOOTH_ENGRAVED, 4, subject)
				add_announcement("Tile (%d,%d,Z%d) surface -> Engraved." % [x, y, z], CP437.YELLOW)
			else:
				world.set_smoothing(x, y, z, SimWorld.SMOOTH_ROUGH)
				add_announcement("Tile (%d,%d,Z%d) surface -> Rough." % [x, y, z], CP437.LIGHT_GREY)
		"edit_desig_toggle":
			if world.designation[i] != SimWorld.DF_NONE:
				world.clear_all_designations(x, y, z)
				_cancel_jobs_at(x, y, z)
				add_announcement("Tile (%d,%d,Z%d) designations cleared." % [x, y, z], CP437.LIGHT_GREY)
			elif sh == SimWorld.SHAPE_WALL:
				world.set_designation_flag(x, y, z, SimWorld.DF_DIG)
				_ensure_job("mine", x, y, z)
				add_announcement("Tile (%d,%d,Z%d) designation -> Dig." % [x, y, z], CP437.YELLOW)
			else:
				world.set_designation_flag(x, y, z, SimWorld.DF_SMOOTH)
				_ensure_job("smooth", x, y, z)
				add_announcement("Tile (%d,%d,Z%d) designation -> Smooth." % [x, y, z], CP437.YELLOW)
		"edit_light_outside":
			var out: bool = world.is_outside(x, y, z)
			var lit: bool = world.is_lit(x, y, z)
			if out and lit:
				world.set_outside(x, y, z, false)
				world.set_lit(x, y, z, true)
			elif not out and lit:
				world.set_outside(x, y, z, false)
				world.set_lit(x, y, z, false)
			else:
				world.set_outside(x, y, z, true)
				world.set_lit(x, y, z, true)
			add_announcement("Tile (%d,%d,Z%d) flags -> %s | %s." % [
				x, y, z,
				"Outside" if world.is_outside(x, y, z) else "Inside",
				"Lit" if world.is_lit(x, y, z) else "Dark",
			], CP437.YELLOW)
		"clear_flora":
			var x1: int = int(cmd.get("x1", x))
			var y1: int = int(cmd.get("y1", y))
			var cleared_n: int = world.clear_flora_patch(x, y, x1, y1, z)
			add_announcement("Cleared %d flora tile(s) at (%d,%d..%d,%d,Z%d)." % [cleared_n, x, y, x1, y1, z], CP437.LIGHT_GREEN)


## Stamp the genuine job.flags record (job_flags.gd: 14 named
## fields, gapped bits 0..18, 15 numeric bits) on a job being
## created. repeat/suspend mirror the pre-existing
## repeat/suspended keys and by_manager mirrors a manager
## source; explicit flag overrides win. Returns false,
## stamping nothing, when an override names an unknown flag.
func _stamp_job_flags(j: Dictionary, overrides: Variant) -> bool:
	if not overrides is Dictionary:
		return false
	var merged: Dictionary = {
		"repeat": bool(j.get("repeat", false)),
		"suspend": bool(j.get("suspended", false)),
		"by_manager": str(j.get("source", "")) == "manager",
	}
	for k in overrides:
		merged[str(k)] = bool(overrides[k])
	var record: Dictionary = JobFlagsOwner.make_flags(merged)
	if record.is_empty():
		return false
	j["flags"] = record
	j["repeat"] = bool(record["repeat"])
	j["suspended"] = bool(record["suspend"])
	return true


## Write one genuine job flag on a job record in place,
## creating the record from the legacy keys first when an
## old-save job has none, and keeping repeat/suspended in
## sync. Unknown flag names change nothing.
func _sync_job_flag(j: Dictionary, flag_name: String, value: bool) -> void:
	if JobFlagsOwner.flag_bit(flag_name) < 0:
		return
	if not JobFlagsOwner.is_valid_flags(j.get("flags")):
		_stamp_job_flags(j, {})
	(j["flags"] as Dictionary)[flag_name] = value
	if flag_name == "repeat":
		j["repeat"] = value
	elif flag_name == "suspend":
		j["suspended"] = value


const DESIGNATION_JOB_TYPES := ["mine", "channel", "dig_up_stair", "dig_down_stair", "dig_ud_stair", "dig_up_ramp", "remove_stairs", "chop", "smooth", "engrave", "fortify"]

func _ensure_job(jtype: String, x: int, y: int, z: int, extra: Dictionary = {}) -> void:
	for j in jobs:
		if not bool(j["done"]) and int(j["x"]) == x and int(j["y"]) == y and int(j["z"]) == z and str(j["type"]) == jtype:
			# Re-designation updates priority in place (VRF-8.4).
			if jtype in DESIGNATION_JOB_TYPES:
				j["priority"] = clampi(int(extra.get("priority", world.get_designation_priority(x, y, z))), 1, 7)
			return
	var j: Dictionary = {
		"id": next_job_id,
		"type": jtype,
		"x": x,
		"y": y,
		"z": z,
		"assigned_id": 0,
		"progress": 0,
		"required": 6 if jtype in ["mine", "chop", "engrave"] else 5,
		"done": false,
		"repeat": false,
		"suspended": false,
		"priority": clampi(int(extra.get("priority", world.get_designation_priority(x, y, z) if jtype in DESIGNATION_JOB_TYPES else 4)), 1, 7),
		"source": "",
		"cancel_reason": "",
	}
	for k in extra.keys():
		j[k] = extra[k]
	j["priority"] = clampi(int(j.get("priority", 4)), 1, 7)
	if not _stamp_job_flags(j, extra.get("flags", {})):
		return
	JobIdentityOwner.stamp(j)
	jobs.append(j)
	next_job_id += 1


func _cancel_jobs_at(x: int, y: int, z: int) -> void:
	for j in jobs:
		if int(j["x"]) == x and int(j["y"]) == y and int(j["z"]) == z:
			if not workshop_job_def(str(j.get("type", ""))).is_empty():
				_release_production_claims(j)
			j["done"] = true
			var cid: int = int(j["assigned_id"])
			if cid > 0:
				var c: Dictionary = get_creature_by_id(cid)
				if not c.is_empty():
					c["job_id"] = 0
					c["state"] = "Idle"
					c["path"] = []


func _find_job(jid: int) -> Dictionary:
	for j in jobs:
		if int(j["id"]) == jid:
			return j
	return {}


func get_active_jobs() -> Array[Dictionary]:
	var active: Array[Dictionary] = []
	for j in jobs:
		if not bool(j.get("done", false)):
			active.append(j)
	return active


func resolve_job_action(token: Dictionary, action: String) -> Dictionary:
	return JobIdentityOwner.resolve_action(token, jobs, job_tombstones, action)


func merge_jobs_by_id(job_ids: Array) -> Dictionary:
	var r: Dictionary = JobIdentityOwner.merge_jobs(jobs, job_tombstones, job_ids)
	if bool(r.get("ok", false)):
		jobs.clear()
		for j in r["jobs"]:
			jobs.append(j)
		job_tombstones = r["tombstones"]
	return r


func split_job_by_id(job_id: int, split_required: int) -> Dictionary:
	var r: Dictionary = JobIdentityOwner.split_job(jobs, job_tombstones, job_id, next_job_id, split_required)
	if bool(r.get("ok", false)):
		jobs.clear()
		for j in r["jobs"]:
			jobs.append(j)
		job_tombstones = r["tombstones"]
		next_job_id += 1
	return r


func cancel_job_by_id(jid: int, reason: String = "") -> bool:
	for idx in range(jobs.size()):
		var j: Dictionary = jobs[idx]
		if int(j["id"]) == jid:
			# 18.6 double-cancel idempotence: completed/cancelled
			# jobs free nothing and emit no second reason.
			if bool(j.get("done", false)) or bool(j.get("cancelled", false)):
				return false
			var jx: int = int(j["x"])
			var jy: int = int(j["y"])
			var jz: int = int(j["z"])
			var jtype: String = str(j["type"])
			var cid: int = int(j["assigned_id"])
			var ents: Array = [_make_entity_ref(jid, "%s job #%d" % [jtype, jid], "job")]
			if cid > 0:
				var c: Dictionary = get_creature_by_id(cid)
				if not c.is_empty():
					ents.append(_make_entity_ref(cid, str(c["name"]), "creature"))
					c["job_id"] = 0
					c["state"] = "Idle"
					c["path"] = []
			if jtype in ["mine", "channel", "dig_up_stair", "dig_down_stair", "dig_ud_stair", "dig_up_ramp", "remove_stairs", "chop", "smooth", "engrave", "fortify", "remove_construction"]:
				world.clear_all_designations(jx, jy, jz)
			var claimed_iid: int = int(j.get("claimed_item_id", 0))
			if claimed_iid > 0:
				var cit: Dictionary = get_item_by_id(claimed_iid)
				if not cit.is_empty() and int(cit.get("claimed_by_job_id", 0)) == jid:
					cit["claimed_by_job_id"] = 0
				j["claimed_item_id"] = 0
			if not workshop_job_def(jtype).is_empty():
				if cid > 0:
					var wc: Dictionary = get_creature_by_id(cid)
					if not wc.is_empty() and int(wc.get("carrying_item_id", 0)) in [
							int(j.get("input_item_id", 0)),
							int(j.get("barrel_item_id", 0))]:
						drop_item(wc, int(wc["x"]), int(wc["y"]), int(wc["z"]))
				_release_production_claims(j)
			j["cancel_reason"] = reason
			# 18.12: release order above (worker before material)
			# is the owner order; record termination, tombstone last.
			JobTerminationOwner.terminate(j, "player_cancellation")
			job_tombstones = JobIdentityOwner.tombstone(job_tombstones, j, "cancelled")
			jobs.remove_at(idx)
			var msg: String = "Cancelled %s job #%d%s at (%d,%d,Z%d)." % [
				jtype,
				jid,
				(" (%s)" % reason) if not reason.is_empty() else "",
				jx,
				jy,
				jz,
			]
			add_announcement(msg, "job_cancel", "JOB_CANCEL", Vector3i(jx, jy, jz), ents)
			return true
	return false


# --- Prompt 12.5: Full 25-Reason Job Cancellation Taxonomy, Filter & Backoff ---

func set_job_cancel_filter(filter_name: String) -> String:
	job_cancel_filter = JobCancellationCatalogue.normalize_filter(filter_name)
	return job_cancel_filter


func cycle_job_cancel_filter() -> String:
	job_cancel_filter = JobCancellationCatalogue.next_filter(job_cancel_filter)
	return job_cancel_filter


func set_forbidden_area(x: int, y: int, z: int, forbidden: bool) -> void:
	if world == null or not world.in_bounds(x, y, z):
		return
	var ti: int = world.idx(x, y, z)
	if forbidden:
		forbidden_area_tiles[ti] = true
	else:
		forbidden_area_tiles.erase(ti)


func is_forbidden_area(x: int, y: int, z: int) -> bool:
	if world == null or not world.in_bounds(x, y, z):
		return false
	return forbidden_area_tiles.has(world.idx(x, y, z))


func set_item_forbidden(item_id: int, forbidden: bool) -> bool:
	var it: Dictionary = get_item_by_id(item_id)
	if it.is_empty():
		return false
	it["forbidden"] = forbidden
	# Genuine flags.forbid is the same state (item_flags.gd).
	if not ItemFlagsOwner.is_valid_flags(it.get("flags")):
		it["flags"] = ItemFlagsOwner.make_flags(
			{"on_ground": int(it.get("carried_by", 0)) == 0})
	(it["flags"] as Dictionary)["forbid"] = forbidden
	return true


## Write one named genuine item flag (item_flags.gd) on a live
## item. Returns false, changing nothing, for an unknown item
## or flag name. Record surface only for most flags: no
## behaviour behind hostile/removed/foreign/trader/owned/dump/
## melt/hidden/rotten/on_fire and the rest is simulated yet.
func set_item_flag(item_id: int, flag_name: String, value: bool) -> bool:
	var it: Dictionary = get_item_by_id(item_id)
	if it.is_empty() or ItemFlagsOwner.flag_bit(flag_name) < 0:
		return false
	if not ItemFlagsOwner.is_valid_flags(it.get("flags")):
		it["flags"] = ItemFlagsOwner.make_flags(
			{"on_ground": int(it.get("carried_by", 0)) == 0})
	(it["flags"] as Dictionary)[flag_name] = value
	if flag_name == "forbid":
		it["forbidden"] = value
	return true


## Write one named genuine item flags2 field (item_flags.gd:
## grown/has_rider/unk1/unk_book) on a live item. False,
## changing nothing, for an unknown item or field name.
func set_item_flag2(item_id: int, flag_name: String, value: bool) -> bool:
	var it: Dictionary = get_item_by_id(item_id)
	if it.is_empty() or not ItemFlagsOwner.FLAGS2.has(flag_name):
		return false
	if not ItemFlagsOwner.is_valid_flags2(it.get("flags2")):
		it["flags2"] = ItemFlagsOwner.make_flags2()
	(it["flags2"] as Dictionary)[flag_name] = value
	return true


## Live item census in the genuine readback shape
## (item_flags.gd census()): total, distinct kinds, by-kind,
## per-flag true counts, flag x kind cross-tab, nonzero count.
func item_flag_census() -> Dictionary:
	return ItemFlagsOwner.census(items)


## Material records OSDF actually holds (material_flags.gd:
## the 6 measured genuine samples). The full 307-entry
## inorganic raws table is not held yet — PARTIAL.
func material_records() -> Array:
	return MaterialFlagsOwner.sample_records()


## One held material record by genuine id, or {} for a
## material OSDF does not hold yet.
func material_record(material_id: String) -> Dictionary:
	return MaterialFlagsOwner.sample_record(material_id)


## Live material census in the genuine readback shape
## (material_flags.gd census()) over the records OSDF
## holds: total, distinct flags present, materials with any
## flag, per-flag true counts. The recorded genuine
## 307-material census stays labelled in the owner and is
## never presented as this count.
func material_flag_census() -> Dictionary:
	return MaterialFlagsOwner.census(material_records())


## Stage 1 preference record (preference_types.gd: genuine
## 15-field unit_preference shape) on a creature, the OSDF
## counterpart of genuine soul.preferences. Returns the
## stored record, or {} staging nothing when the creature is
## unknown or the record is not in the genuine shape.
## Preferences are not generated for citizens yet and no
## behaviour reads them yet — PARTIAL.
func add_citizen_preference(creature_id: int,
		record: Dictionary) -> Dictionary:
	var creature := get_creature_by_id(creature_id)
	if creature.is_empty() \
			or not PreferenceTypesOwner.is_valid_record(record):
		return {}
	if not creature.get("preferences") is Array:
		creature["preferences"] = []
	(creature["preferences"] as Array).append(
		record.duplicate(true))
	return record


## Preference records staged on 1 creature, or [] when it
## holds none (every OSDF citizen until staged).
func citizen_preferences(creature_id: int) -> Array:
	var creature := get_creature_by_id(creature_id)
	if creature.is_empty() \
			or not creature.get("preferences") is Array:
		return []
	return (creature["preferences"] as Array).duplicate(true)


## Live preference census in the genuine readback shape
## (preference_types.gd census()) over the records actually
## staged on creatures, plus citizens and
## citizens_with_preferences. The recorded genuine
## 94-preference census stays labelled in the owner and is
## never presented as this count.
func preference_census() -> Dictionary:
	var records: Array = []
	var citizens := 0
	var with_preferences := 0
	for c in creatures:
		if str(c.get("faction", "")) in ["fortress", "citizen"] \
				and bool(c.get("alive", true)) \
				and str(c.get("species", "")) == "dwarf":
			citizens += 1
			var prefs: Variant = c.get("preferences")
			if prefs is Array and not (prefs as Array).is_empty():
				with_preferences += 1
		if c.get("preferences") is Array:
			records.append_array(c["preferences"])
	var out := PreferenceTypesOwner.census(records)
	out["citizens"] = citizens
	out["citizens_with_preferences"] = with_preferences
	return out


## Stage 1 trap-component item (trap_component_types.gd:
## genuine itemdef_trapcomp subtypes 0 to 4) in a held
## material, the OSDF counterpart of a live TRAPCOMP item.
## Returns the spawned item, or {} staging nothing when the
## subtype is unknown or the material is not 1 of the 6 held
## material samples. No weapon trap is built from the
## component and nothing triggers it yet — PARTIAL.
func add_trap_component(subtype: int, material_id: String,
		x: int, y: int, z: int) -> Dictionary:
	var def: Dictionary = TrapComponentTypesOwner \
		.def_by_subtype(subtype)
	var desc := TrapComponentTypesOwner.description(
		subtype, material_id)
	var mat := -1
	match material_id:
		"IRON":
			mat = SimWorld.M_IRON
		"STEEL":
			mat = SimWorld.M_STEEL
		"GOLD":
			mat = SimWorld.M_GOLD
		"ADAMANTINE":
			mat = SimWorld.M_ADAMANTINE
		"GRANITE":
			mat = SimWorld.M_GRANITE
		"OBSIDIAN":
			mat = SimWorld.M_OBSIDIAN
	if def.is_empty() or desc == "" or mat < 0:
		return {}
	return spawn_item("trap_component", desc, mat, x, y, z, {
		"material_id": material_id,
		"trapcomp_subtype": subtype,
		"trapcomp_def_id": str(def["id"]),
	})


## Live trap census in the genuine readback shape
## (trap_component_types.gd census_items) over the
## trap-component items OSDF actually holds, plus trap
## buildings cross-tabbed by genuine trap_type name. The
## recorded genuine live counts (3 before staging, 8 after,
## 0 trap buildings) stay labelled in the owner and are
## never presented as this count.
func trap_component_census() -> Dictionary:
	var out := TrapComponentTypesOwner.census_items(items)
	var kind_to_type := {
		"lever": "Lever",
		"pressure_plate": "PressurePlate",
		"cage_trap": "CageTrap",
		"stone_fall_trap": "StoneFallTrap",
		"trap": "StoneFallTrap",
		"weapon_trap": "WeaponTrap",
		"track_stop": "TrackStop",
	}
	var by_type := {}
	var trap_buildings := 0
	for b in buildings:
		var type_name := str(kind_to_type.get(
			str(b.get("kind", "")), ""))
		if type_name == "":
			continue
		trap_buildings += 1
		by_type[type_name] = int(by_type.get(type_name, 0)) + 1
	out["trap_buildings"] = trap_buildings
	out["trap_buildings_by_type"] = by_type
	return out


func destroy_item(item_id: int) -> bool:
	var it: Dictionary = get_item_by_id(item_id)
	if it.is_empty():
		return false
	destroyed_items_log[item_id] = str(it.get("name", "item"))
	var carrier_id: int = int(it.get("carried_by", 0))
	if carrier_id > 0:
		var carrier: Dictionary = get_creature_by_id(carrier_id)
		if not carrier.is_empty() and int(carrier.get("carrying_item_id", 0)) == item_id:
			carrier["carrying_item_id"] = 0
	else:
		world.remove_item_occupant(int(it["x"]), int(it["y"]), int(it["z"]), item_id)
	items_by_id.erase(item_id)
	for i in range(items.size() - 1, -1, -1):
		if int(items[i].get("id", 0)) == item_id:
			items.remove_at(i)
			break
	return true


func lose_item(item_id: int) -> bool:
	var it: Dictionary = get_item_by_id(item_id)
	if it.is_empty():
		return false
	var carrier_id: int = int(it.get("carried_by", 0))
	if carrier_id > 0:
		var carrier: Dictionary = get_creature_by_id(carrier_id)
		if not carrier.is_empty() and int(carrier.get("carrying_item_id", 0)) == item_id:
			carrier["carrying_item_id"] = 0
	else:
		world.remove_item_occupant(int(it["x"]), int(it["y"]), int(it["z"]), item_id)
	items_by_id.erase(item_id)
	for i in range(items.size() - 1, -1, -1):
		if int(items[i].get("id", 0)) == item_id:
			items.remove_at(i)
			break
	return true


func misplace_item(item_id: int, nx: int, ny: int, nz: int) -> bool:
	var it: Dictionary = get_item_by_id(item_id)
	if it.is_empty() or not world.in_bounds(nx, ny, nz):
		return false
	var carrier_id: int = int(it.get("carried_by", 0))
	if carrier_id > 0:
		var carrier: Dictionary = get_creature_by_id(carrier_id)
		if not carrier.is_empty() and int(carrier.get("carrying_item_id", 0)) == item_id:
			carrier["carrying_item_id"] = 0
		it["carried_by"] = 0
	else:
		world.remove_item_occupant(int(it["x"]), int(it["y"]), int(it["z"]), item_id)
	it["x"] = nx
	it["y"] = ny
	it["z"] = nz
	it["misplaced"] = true
	world.add_item_occupant(nx, ny, nz, item_id)
	return true


func toggle_kitchen_permission(definition_id: String, which: String) -> Dictionary:
	var r: Dictionary = KitchenPermissionsOwner.toggle(
		kitchen_permissions, definition_id, which)
	if bool(r.get("ok", false)) and not bool(r.get("value", true)):
		# Disallowing cancels in-progress cooking/brewing using it.
		var jtypes := ["cook_meal", "prepare_meal", "cook"] if which == "cook" \
			else ["brew_drink", "brew"]
		for j in jobs.duplicate():
			if str(j.get("type", "")) in jtypes \
					and str(j.get("ingredient_definition_id", "")) == definition_id \
					and not bool(j.get("done", false)):
				cancel_job_by_id(int(j["id"]), "Kitchen permission revoked")
	return r


func present_layer_stones() -> Array:
	var out: Array = []
	if world != null and world.material != null:
		var seen := {}
		for m in world.material:
			seen[int(m)] = true
		var mp := {SimWorld.M_GRANITE: "granite", SimWorld.M_LIMESTONE: "limestone", SimWorld.M_SLATE: "slate", SimWorld.M_OBSIDIAN: "obsidian", SimWorld.M_SANDSTONE: "sandstone"}
		for k in mp.keys():
			if seen.has(int(k)):
				out.append(str(mp[k]))
	return out
func toggle_stone_restriction(definition_id: String) -> Dictionary:
	var r: Dictionary = StonePermissionsOwner.toggle(stone_permissions, definition_id, present_layer_stones())
	# Prompt 19.22: flip to restricted releases staged honouring
	# claims back to stock, never stranded/grandfathered.
	r["released"] = 0
	if bool(r.get("ok", false)) and bool(r.get("restricted", false)):
		for j in jobs:
			if str(j.get("stone_definition_id", "")) != definition_id:
				continue
			var consumer := EconomicStoneReservationOwner.consumer_for_job(str(j.get("type", "")), j)
			var fate: Dictionary = EconomicStoneReservationOwner.flip_staged({"consumer": consumer, "stone_id": definition_id, "item_id": int(j.get("claimed_item_id", 0)), "extra": j}, true)
			if str(fate["fate"]) == "release" and int(j.get("claimed_item_id", 0)) > 0:
				var cit: Dictionary = get_item_by_id(int(j["claimed_item_id"]))
				if not cit.is_empty() and int(cit.get("claimed_by_job_id", 0)) == int(j.get("id", 0)):
					cit["claimed_by_job_id"] = 0
				for it in items:
					if int(it.get("id", 0)) == int(j["claimed_item_id"]) and int(it.get("claimed_by_job_id", 0)) == int(j.get("id", 0)):
						it["claimed_by_job_id"] = 0
				j["claimed_item_id"] = 0
				r["released"] = int(r["released"]) + 1
	return r
func stone_claim_precedence(claims: Array, stones: Array, emergency: bool = false) -> Dictionary:
	# Prompt 19.33: precedence among reserved-stone claimants.
	return EconomicStonePrecedenceOwner.resolve(stone_permissions, claims, stones, emergency)
func toggle_animal_action(animal_id: int, action: String) -> Dictionary:
	var a: Dictionary = get_creature_by_id(animal_id)
	if a.is_empty() or not AnimalsScreenOwner.eligible(a, action):
		return {"ok": false, "reason": "ineligible", "jobs": 0}
	if action == "trainer":
		var dwarves: Array = []
		for c in creatures:
			if str(c.get("species", "")) == "dwarf":
				dwarves.append(int(c["id"]))
		if dwarves.is_empty():
			return {"ok": false, "reason": "no_trainer", "jobs": 0}
		var cur: int = dwarves.find(int(a.get("trainer_id", 0)))
		a["trainer_id"] = dwarves[(cur + 1) % dwarves.size()]
		return {"ok": true, "trainer_id": int(a["trainer_id"]), "jobs": 0}
	var field: String = AnimalsScreenOwner.flag_field(action)
	var now: bool = not bool(a.get(field, false))
	a[field] = now
	var jt: String = AnimalsScreenOwner.job_type(action)
	if jt == "":
		return {"ok": true, "value": now, "jobs": 0}
	if now:
		if action in ["war", "hunting"]:
			a["training_pending"] = true
		var j: Dictionary = queue_job(jt, int(a["x"]), int(a["y"]), int(a["z"]),
			{"target_creature_id": animal_id,
			 "building_kind": "butcher" if action == "slaughter" else "kennel",
			 "source": "animals_screen"})
		return {"ok": true, "value": now, "jobs": 1, "job_id": int(j.get("id", 0))}
	var cancelled := 0
	for j in jobs.duplicate():
		if str(j.get("type", "")) == jt and int(j.get("target_creature_id", 0)) == animal_id and not bool(j.get("done", false)):
			if cancel_job_by_id(int(j["id"]), "Animal mark removed"):
				cancelled += 1
	if action in ["war", "hunting"]:
		a["training_pending"] = false
	return {"ok": true, "value": now, "jobs": -cancelled}
func queue_job(jtype: String, x: int, y: int, z: int, extra: Dictionary = {}) -> Dictionary:
	# Prompt 19.1: kitchen/still/manager jobs obey permissions.
	if not KitchenPermissionsOwner.job_allowed(kitchen_permissions, jtype, extra):
		return {}
	if not StonePermissionsOwner.job_allowed(stone_permissions, jtype, extra, present_layer_stones()):
		return {}
	# Prompt 19.22: reservation verdict per consumer class.
	var stone_id := str(extra.get("stone_definition_id", ""))
	if stone_id != "":
		var consumer := EconomicStoneReservationOwner.consumer_for_job(jtype, extra)
		if consumer != "" and not bool(EconomicStoneReservationOwner.can_consume(stone_permissions, consumer, stone_id, extra, present_layer_stones())["allowed"]):
			return {}
	var j: Dictionary = {
		"id": next_job_id,
		"type": jtype,
		"x": x,
		"y": y,
		"z": z,
		"assigned_id": 0,
		"progress": 0,
		"required": 6 if jtype in ["mine", "chop", "engrave"] else 5,
		"done": false,
		"repeat": false,
		"suspended": false,
		"retry_after_tick": 0,
		"cancel_count": 0,
		"priority": 4,
		"source": "",
		"cancel_reason": "",
	}
	for k in extra.keys():
		j[k] = extra[k]
	if not _stamp_job_flags(j, extra.get("flags", {})):
		return {}
	JobIdentityOwner.stamp(j)
	jobs.append(j)
	next_job_id += 1
	return j


func resume_suspended_job(job_id: int) -> bool:
	var j: Dictionary = _find_job(job_id)
	if j.is_empty():
		return false
	j["suspended"] = false
	_sync_job_flag(j, "suspend", false)
	j["retry_after_tick"] = 0
	var bid: int = int(j.get("building_id", 0))
	if bid > 0 and buildings_by_id.has(bid):
		resume_construction(buildings_by_id[bid])
	return true


## Write one named genuine job flag (job_flags.gd) on a live
## job. Returns false, changing nothing, for an unknown job
## or flag name. Record surface only for most flags: no
## behaviour behind working/fetching/special/bringing/
## item_lost/noise/store_item/quality/specific_dropoff/
## on_break/do_now is simulated yet.
func set_job_flag(job_id: int, flag_name: String, value: bool) -> bool:
	var j: Dictionary = _find_job(job_id)
	if j.is_empty() or JobFlagsOwner.flag_bit(flag_name) < 0:
		return false
	_sync_job_flag(j, flag_name, value)
	return true


## Live job census in the genuine readback shape
## (job_flags.gd census()): total, distinct types, by-type,
## per-flag true counts, flag x type cross-tab, nonzero
## count, over active (not done) jobs.
func job_flag_census() -> Dictionary:
	return JobFlagsOwner.census(get_active_jobs())


## Stamp/sync the genuine unit flag banks (unit_flags.gd:
## flags1/2/3 32 named fields each, flags4 4 named plus 28
## numeric bits) on a creature record in place. The derived
## subset is recomputed from live creature state (faction,
## species, tame, state, legacy markers); flags outside it
## keep whatever was written. A missing or malformed bank
## (old save, direct record construction) is rebuilt in
## the genuine shape. No flag semantics beyond the derived
## subset are simulated yet — PARTIAL (unit_flags.gd).
func _sync_unit_flags(c: Dictionary) -> void:
	var derived: Dictionary = \
		UnitFlagsOwner.derived_flags(c)
	for bank in UnitFlagsOwner.BANKS:
		if not UnitFlagsOwner.is_valid_flags(
				bank, c.get(bank)):
			c[bank] = UnitFlagsOwner.make_flags(bank)
		var record: Dictionary = c[bank]
		var bank_derived: Dictionary = derived[bank]
		for flag_name in bank_derived:
			record[str(flag_name)] = \
				bool(bank_derived[flag_name])


## Write one named genuine unit flag on a live creature.
## Returns false, changing nothing, for an unknown creature,
## bank or flag name, and for derived flags: those are
## computed from live state, so change the state (the
## legacy-marker flags tame/caged/chained/slaughter/
## gelded/marked_for_gelding write their legacy field and
## re-sync). Non-derived flags are record surface only:
## no behaviour behind them is simulated yet — PARTIAL.
func set_unit_flag(creature_id: int, bank: String,
		flag_name: String, value: bool) -> bool:
	var c: Dictionary = get_creature_by_id(creature_id)
	if c.is_empty() \
			or UnitFlagsOwner.flag_bit(bank, flag_name) < 0:
		return false
	var legacy := {
		"tame": "tame", "caged": "caged",
		"chained": "chained", "slaughter": "slaughter",
		"gelded": "gelded",
		"marked_for_gelding": "marked_for_gelding",
	}
	if legacy.has(flag_name):
		c[str(legacy[flag_name])] = value
		_sync_unit_flags(c)
		return true
	if UnitFlagsOwner.is_derived(bank, flag_name):
		return false
	_sync_unit_flags(c)
	(c[bank] as Dictionary)[flag_name] = value
	return true


## Live unit census in the genuine readback shape
## (unit_flags.gd census()): active/citizen/non-citizen
## totals and per-bank per-flag true counts cross-tabbed
## citizens vs all active units. Every held creature is
## re-synced from live state first, so the counts are what
## OSDF actually holds now; missing_before counts records
## that arrived without valid banks (old saves) before
## that sync rebuilt them. The recorded genuine 37 active
## / 7 citizens stays labelled in the owner and is never
## presented as this count — PARTIAL.
func unit_flag_census() -> Dictionary:
	var missing_before := 0
	for c in creatures:
		for bank in UnitFlagsOwner.BANKS:
			if not UnitFlagsOwner.is_valid_flags(
					bank, c.get(bank)):
				missing_before += 1
				break
		_sync_unit_flags(c)
	var out := UnitFlagsOwner.census(creatures)
	out["missing_before"] = missing_before
	return out


func _is_tile_dangerous(x: int, y: int, z: int) -> bool:
	if world == null or not world.in_bounds(x, y, z):
		return false
	var ti: int = world.idx(x, y, z)
	var has_bridge: bool = world.has_building_kind_at(x, y, z, "bridge", buildings_by_id)
	if world.fluid_type[ti] == SimWorld.F_MAGMA and world.fluid_depth[ti] > 0 and not has_bridge:
		return true
	if world.fluid_type[ti] == SimWorld.F_WATER and world.fluid_depth[ti] >= 6 and not has_bridge:
		return true
	if world.temperature[ti] >= PathCostTemperature.MAGMA_ADJACENT:
		return true
	return false


func _is_site_submerged(x: int, y: int, z: int) -> bool:
	if world == null or not world.in_bounds(x, y, z):
		return false
	var ti: int = world.idx(x, y, z)
	return world.fluid_type[ti] != SimWorld.F_NONE and world.fluid_depth[ti] >= 4


func _has_passable_adjacent_tile(x: int, y: int, z: int) -> bool:
	for d in DIRS_4:
		var nx: int = x + d.x
		var ny: int = y + d.y
		if world.is_passable(nx, ny, z, buildings_by_id):
			return true
	return false


func _find_nearby_hostile(c: Dictionary, max_dist: int = 10) -> Dictionary:
	if str(c.get("faction", "")) != "fortress":
		return {}
	if bool(c.get("military", false)):
		return {}
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var my_id: int = int(c["id"])
	for other in creatures:
		if int(other["id"]) == my_id:
			continue
		if int(other["z"]) != cz:
			continue
		var is_hostile: bool = bool(other.get("hostile", false)) or str(other.get("faction", "")) == "invader"
		if not is_hostile:
			continue
		var dist: int = abs(int(other["x"]) - cx) + abs(int(other["y"]) - cy)
		if dist <= max_dist:
			return other
	return {}


func _find_site_blocker(job: Dictionary, builder_id: int = 0) -> Dictionary:
	var jx: int = int(job["x"])
	var jy: int = int(job["y"])
	var jz: int = int(job["z"])
	var jtype: String = str(job.get("type", ""))
	var fw: int = 1
	var fh: int = 1
	if jtype == "build_workshop" or jtype == "build_farm_plot":
		fw = 3
		fh = 3
	elif jtype == "build_trade_depot":
		fw = 5
		fh = 5
	var req_item_id: int = int(job.get("item_id", 0))
	for dy in range(fh):
		for dx in range(fw):
			var tx: int = jx + dx
			var ty: int = jy + dy
			if not world.in_bounds(tx, ty, jz):
				continue
			var occ_creatures: Array = world.get_creatures_at(tx, ty, jz)
			for cid_v in occ_creatures:
				var cid_i: int = int(cid_v)
				if cid_i == builder_id:
					continue
				var cr: Dictionary = get_creature_by_id(cid_i)
				if not cr.is_empty():
					return {"kind": "creature", "id": cid_i, "name": str(cr.get("name", cr.get("species", "creature")))}
			var occ_items: Array = world.get_items_at(tx, ty, jz)
			for iid_v in occ_items:
				var iid_i: int = int(iid_v)
				if iid_i == req_item_id:
					continue
				var it: Dictionary = get_item_by_id(iid_i)
				if not it.is_empty() and int(it.get("carried_by", 0)) == 0:
					return {"kind": "item", "id": iid_i, "name": str(it.get("name", "item"))}
	return {}


func _is_item_economic_stone(it: Dictionary) -> bool:
	if bool(it.get("economic", false)):
		return true
	var mat: int = int(it.get("material", -1))
	return mat in [
		SimWorld.M_LIMESTONE, SimWorld.M_KIMBERLITE, SimWorld.M_BAUXITE,
		SimWorld.M_COAL, SimWorld.M_LIGNITE, SimWorld.M_IRON_ORE, SimWorld.M_GOLD_ORE,
	]


func _can_dwarf_reach_tile(c: Dictionary, tx: int, ty: int, tz: int, adjacent_ok: bool) -> bool:
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	if cz == tz:
		# Diagonal adjacency counts: find_path(adjacent_ok) returns []
		# when already beside the target, diagonal included.
		var md: int = maxi(abs(tx - cx), abs(ty - cy))
		if md == 0 or (adjacent_ok and md <= 1):
			return true
	var p: Array = find_path(cx, cy, cz, tx, ty, tz, adjacent_ok, 1024)
	return not p.is_empty()


## Evaluates all 25 distinct job cancellation triggers honestly in priority order.
## Returns {} if no blocker is hit, or {"reason_id": String, "ctx": Dictionary, "remove_job": bool}.
func _evaluate_job_blockers(c: Dictionary, job: Dictionary) -> Dictionary:
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var jx: int = int(job["x"])
	var jy: int = int(job["y"])
	var jz: int = int(job["z"])
	var jtype: String = str(job.get("type", ""))

	# 1) IN_CUSTODY
	if bool(c.get("in_custody", false)):
		return {"reason_id": "IN_CUSTODY", "ctx": {}, "remove_job": false}

	# 2) TOO_INJURED
	if int(c.get("hp", 100)) <= 30 or bool(c.get("injured", false)):
		return {"reason_id": "TOO_INJURED", "ctx": {}, "remove_job": false}

	# 3) INTERRUPTED_BY_CREATURE (civilian sees hostile and flees)
	var hostile: Dictionary = _find_nearby_hostile(c, 10)
	if not hostile.is_empty():
		var hname: String = str(hostile.get("name", str(hostile.get("species", "Goblin")).capitalize()))
		return {"reason_id": "INTERRUPTED_BY_CREATURE", "ctx": {"creature": hname}, "remove_job": false}

	# 4) SEEKING_INFANT
	if bool(c.get("seeking_infant", false)):
		return {"reason_id": "SEEKING_INFANT", "ctx": {}, "remove_job": false}

	# 5) HUNTING_VERMIN (starving dwarf abandons work to catch vermin)
	if int(c.get("hunger", 0)) >= 90 and int(resources.get("food", 0)) <= 0:
		return {"reason_id": "HUNTING_VERMIN", "ctx": {}, "remove_job": false}

	# 6) DANGEROUS_CREATURE (tasked with handling a dangerous/hostile creature)
	var tcid: int = int(job.get("target_creature_id", 0))
	if tcid > 0:
		var tc: Dictionary = get_creature_by_id(tcid)
		if not tc.is_empty() and (bool(tc.get("dangerous", false)) or bool(tc.get("hostile", false))):
			var tcname: String = str(tc.get("name", str(tc.get("species", "Beast")).capitalize()))
			return {"reason_id": "DANGEROUS_CREATURE", "ctx": {"creature": tcname}, "remove_job": false}

	# 7) EQUIPMENT_MISMATCH (lacks required tool/equipment)
	var req_tool: String = str(job.get("required_tool", "")).strip_edges()
	if bool(c.get("equipment_mismatch", false)):
		return {"reason_id": "EQUIPMENT_MISMATCH", "ctx": {}, "remove_job": false}
	if not req_tool.is_empty():
		var eq_list: Array = c.get("equipment", [])
		if not eq_list.has(req_tool):
			return {"reason_id": "EQUIPMENT_MISMATCH", "ctx": {}, "remove_job": false}

	# 8) INAPPROPRIATE_BUILDING
	var bid: int = int(job.get("building_id", 0))
	var req_bkind: String = str(job.get("required_building_kind", "")).strip_edges()
	if bid > 0:
		if not buildings_by_id.has(bid):
			return {"reason_id": "INAPPROPRIATE_BUILDING", "ctx": {}, "remove_job": not bool(job.get("repeat", false))}
		var bld: Dictionary = buildings_by_id[bid]
		if bool(bld.get("deconstructed", false)) or (bool(job.get("requires_power", false)) and not bool(bld.get("powered", true))):
			return {"reason_id": "INAPPROPRIATE_BUILDING", "ctx": {}, "remove_job": false}
		if not req_bkind.is_empty() and str(bld.get("kind", "")) != req_bkind and str(bld.get("workshop_type", "")) != req_bkind:
			return {"reason_id": "INAPPROPRIATE_BUILDING", "ctx": {}, "remove_job": false}
	elif not req_bkind.is_empty():
		return {"reason_id": "INAPPROPRIATE_BUILDING", "ctx": {}, "remove_job": false}

	# 9) INAPPROPRIATE_DIG_SQUARE (distinct from damp/warm stone designation cancels)
	if jtype in ["mine", "channel", "dig_up_stair", "dig_down_stair", "dig_ud_stair", "dig_up_ramp", "remove_stairs", "fortify"]:
		if world.is_edge_tile(jx, jy):
			return {"reason_id": "INAPPROPRIATE_DIG_SQUARE", "ctx": {}, "remove_job": true}
		if world.is_revealed(jx, jy, jz):
			var jsh: int = world.shape[world.idx(jx, jy, jz)]
			if (jtype == "mine" or jtype == "fortify" or jtype == "dig_up_ramp") and jsh != SimWorld.SHAPE_WALL:
				return {"reason_id": "INAPPROPRIATE_DIG_SQUARE", "ctx": {}, "remove_job": true}
			if jtype == "channel" and jsh != SimWorld.SHAPE_FLOOR:
				return {"reason_id": "INAPPROPRIATE_DIG_SQUARE", "ctx": {}, "remove_job": true}
			if jtype == "dig_up_stair" and jsh not in [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_WALL, SimWorld.SHAPE_STAIRS_DOWN]:
				return {"reason_id": "INAPPROPRIATE_DIG_SQUARE", "ctx": {}, "remove_job": true}
			if jtype == "dig_down_stair" and jsh not in [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_STAIRS_UP]:
				return {"reason_id": "INAPPROPRIATE_DIG_SQUARE", "ctx": {}, "remove_job": true}
			if jtype == "dig_ud_stair" and jsh not in [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_WALL]:
				return {"reason_id": "INAPPROPRIATE_DIG_SQUARE", "ctx": {}, "remove_job": true}
			if jtype == "remove_stairs" and jsh not in [SimWorld.SHAPE_STAIRS_UP, SimWorld.SHAPE_STAIRS_UPDOWN, SimWorld.SHAPE_RAMP]:
				return {"reason_id": "INAPPROPRIATE_DIG_SQUARE", "ctx": {}, "remove_job": true}

	# 10) SITE_SUBMERGED & 11) ITEM_BLOCKING_SITE / CREATURE_OCCUPYING_SITE (constructions / buildings)
	if jtype.begins_with("build_") or jtype == "construct_building":
		if _is_site_submerged(jx, jy, jz):
			return {"reason_id": "SITE_SUBMERGED", "ctx": {}, "remove_job": false}
		var blocker: Dictionary = _find_site_blocker(job, int(c["id"]))
		if not blocker.is_empty():
			var bkind: String = str(blocker.get("kind", "item"))
			var block_rid: String = "CREATURE_OCCUPYING_SITE" if bkind == "creature" else "ITEM_BLOCKING_SITE"
			return {"reason_id": block_rid, "ctx": {"blocker": str(blocker["name"])}, "remove_job": false}

	# 12) Claimed/specific job item checks: ITEM_DESTROYED, ITEM_LOST, ITEM_MISPLACED, FORBIDDEN_ITEM, ITEM_INACCESSIBLE, DROPOFF_INACCESSIBLE
	var item_id: int = int(job.get("item_id", 0))
	if item_id > 0:
		var fallback_item_name: String = str(job.get("item_name", "item"))
		if destroyed_items_log.has(item_id):
			return {"reason_id": "ITEM_DESTROYED", "ctx": {"item": str(destroyed_items_log[item_id])}, "remove_job": not bool(job.get("repeat", false))}
		var it: Dictionary = get_item_by_id(item_id)
		if it.is_empty():
			return {"reason_id": "ITEM_LOST", "ctx": {"item": fallback_item_name}, "remove_job": not bool(job.get("repeat", false))}
		var iname: String = str(it.get("name", fallback_item_name))
		var carrying_id: int = int(c.get("carrying_item_id", 0))
		if carrying_id != item_id:
			var other_carrier: int = int(it.get("carried_by", 0))
			var misplaced_flag: bool = bool(it.get("misplaced", false))
			var exp_pos: Variant = job.get("expected_item_pos", null)
			if misplaced_flag or (other_carrier > 0 and other_carrier != int(c["id"])):
				return {"reason_id": "ITEM_MISPLACED", "ctx": {"item": iname}, "remove_job": false}
			if exp_pos is Array and (exp_pos as Array).size() >= 3:
				var ep: Array = exp_pos as Array
				if int(it["x"]) != int(ep[0]) or int(it["y"]) != int(ep[1]) or int(it["z"]) != int(ep[2]):
					return {"reason_id": "ITEM_MISPLACED", "ctx": {"item": iname}, "remove_job": false}
			if bool(it.get("forbidden", false)):
				return {"reason_id": "FORBIDDEN_ITEM", "ctx": {"item": iname}, "remove_job": false}
			var ix: int = int(it["x"])
			var iy: int = int(it["y"])
			var iz: int = int(it["z"])
			if is_forbidden_area(ix, iy, iz):
				return {"reason_id": "FORBIDDEN_AREA", "ctx": {}, "remove_job": false}
			if _is_tile_dangerous(ix, iy, iz):
				return {"reason_id": "DANGEROUS_TERRAIN", "ctx": {}, "remove_job": false}
			if not _can_dwarf_reach_tile(c, ix, iy, iz, true):
				return {"reason_id": "ITEM_INACCESSIBLE", "ctx": {"item": iname}, "remove_job": false}
		else:
			if is_forbidden_area(jx, jy, jz):
				return {"reason_id": "FORBIDDEN_AREA", "ctx": {}, "remove_job": false}
			if _is_tile_dangerous(jx, jy, jz):
				return {"reason_id": "DANGEROUS_TERRAIN", "ctx": {}, "remove_job": false}
			if not _can_dwarf_reach_tile(c, jx, jy, jz, false):
				return {"reason_id": "DROPOFF_INACCESSIBLE", "ctx": {}, "remove_job": false}

	# 12b) Prompt 12.13 Ordered Needs-X input check (if job supplies explicit available_inputs)
	if job.has("available_inputs") and job["available_inputs"] is Dictionary:
		var nx_miss: Dictionary = JobCancellationCatalogue.evaluate_needs_x_first_missing(jtype, job["available_inputs"] as Dictionary)
		if not nx_miss.is_empty():
			return {
				"reason_id": str(nx_miss.get("reason_id", "NEEDS_SPECIFIC_ITEM")),
				"ctx": nx_miss.get("ctx", {}),
				"remove_job": false,
			}

	# 13) Required input item search: NEEDS_IMPROVABLE_ITEM, NEEDS_SHARPENABLE_ITEM, NEEDS_NON_ECONOMIC_ITEM, NEEDS_SPECIFIC_ITEM, FORBIDDEN_ITEM, ITEM_INACCESSIBLE
	var req_kind: String = str(job.get("required_item_kind", "")).strip_edges()
	var req_variant: String = str(job.get("required_item_variant", "")).strip_edges().to_lower()
	if not req_kind.is_empty() or not req_variant.is_empty():
		var matched_all: Array[Dictionary] = []
		var matched_unforbidden: Array[Dictionary] = []
		var matched_reachable: Array[Dictionary] = []
		for it_cand in items:
			if int(it_cand.get("carried_by", 0)) != 0 and int(it_cand.get("carried_by", 0)) != int(c["id"]):
				continue
			var kind_ok: bool = req_kind.is_empty() or str(it_cand.get("kind", "")) == req_kind
			var it_tags: Variant = it_cand.get("tags", null)
			if not kind_ok and it_tags is Array:
				kind_ok = (it_tags as Array).has(req_kind)
			if not kind_ok:
				continue
			if req_variant == "improvable" and not bool(it_cand.get("improvable", false)):
				continue
			if req_variant == "sharpenable" and not bool(it_cand.get("sharpenable", false)):
				continue
			if req_variant == "non_economic" and _is_item_economic_stone(it_cand):
				continue
			matched_all.append(it_cand)
			# 18.13 input rights: personal/foreign/estate/
			# forbidden/other-claimed inputs are ineligible.
			if JobInputRightsOwner.is_eligible_input(it_cand, job):
				matched_unforbidden.append(it_cand)
				if _can_dwarf_reach_tile(c, int(it_cand["x"]), int(it_cand["y"]), int(it_cand["z"]), true):
					matched_reachable.append(it_cand)
		if matched_all.is_empty():
			var req_lbl: String = str(job.get("required_item_label", req_kind)).strip_edges()
			if req_variant == "improvable":
				return {"reason_id": "NEEDS_IMPROVABLE_ITEM", "ctx": {"item": req_lbl}, "remove_job": false}
			if req_variant == "sharpenable":
				return {"reason_id": "NEEDS_SHARPENABLE_ITEM", "ctx": {"item": req_lbl}, "remove_job": false}
			if req_variant == "non_economic":
				return {"reason_id": "NEEDS_NON_ECONOMIC_ITEM", "ctx": {"item": req_lbl}, "remove_job": false}
			return {"reason_id": "NEEDS_SPECIFIC_ITEM", "ctx": {"item": req_lbl if not req_lbl.is_empty() else "required item"}, "remove_job": false}
		if matched_unforbidden.is_empty():
			return {"reason_id": "FORBIDDEN_ITEM", "ctx": {"item": str(matched_all[0].get("name", "item"))}, "remove_job": false}
		if matched_reachable.is_empty():
			return {"reason_id": "ITEM_INACCESSIBLE", "ctx": {"item": str(matched_unforbidden[0].get("name", "item"))}, "remove_job": false}

	# 14) Target site forbidden area, dangerous terrain, or no path
	if jtype != "haul":
		if is_forbidden_area(jx, jy, jz):
			return {"reason_id": "FORBIDDEN_AREA", "ctx": {}, "remove_job": false}
		if _is_tile_dangerous(jx, jy, jz):
			return {"reason_id": "DANGEROUS_TERRAIN", "ctx": {}, "remove_job": false}
		var at_site: bool = (cz == jz and maxi(abs(jx - cx), abs(jy - cy)) <= 1)
		# Perf: a live cached path to this job already proves reachability;
		# re-running A* every job step made the soak crawl.
		var cached: Array = c.get("path", [])
		if not cached.is_empty() and int(c.get("path_rev", 0)) == world.path_revision \
				and int(c.get("job_id", 0)) == int(job.get("id", 0)):
			at_site = true
		# Perf: path test passed for this dwarf+job at this path revision;
		# do not re-run A* every job step (151s of 168s in soak profile).
		if int(job.get("blocker_path_rev", -1)) == world.path_revision \
				and int(job.get("blocker_path_dwarf", 0)) == int(c["id"]):
			at_site = true
		if not at_site:
			if not _has_passable_adjacent_tile(jx, jy, jz) and not world.is_passable(jx, jy, jz, buildings_by_id):
				return {"reason_id": "NO_PATH", "ctx": {}, "remove_job": false}
			var test_path: Array = find_path(cx, cy, cz, jx, jy, jz, true, 260)
			if test_path.is_empty() and (cz != jz or (abs(jx - cx) + abs(jy - cy)) <= 28):
				return {"reason_id": "NO_PATH", "ctx": {}, "remove_job": false}
			job["blocker_path_rev"] = world.path_revision
			job["blocker_path_dwarf"] = int(c["id"])
			for step in test_path:
				var sx: int = int(step[0])
				var sy: int = int(step[1])
				var sz: int = int(step[2])
				if is_forbidden_area(sx, sy, sz):
					return {"reason_id": "FORBIDDEN_AREA", "ctx": {}, "remove_job": false}
				if _is_tile_dangerous(sx, sy, sz):
					return {"reason_id": "DANGEROUS_TERRAIN", "ctx": {}, "remove_job": false}

	return {}


## Cancels a job with an exact 25-catalogue reason, releases claimed/carried items where the
## dwarf stands, returns the job to the pool with retry backoff (or suspends furniture placement /
## building construction with conditional follow-up notice behind VRF_12_13_SUSPENSION_NOTICE),
## and emits the faithful exact-format announcement without deduplication.
func cancel_job_with_reason(
	c: Dictionary,
	job: Dictionary,
	reason_id: String,
	ctx: Dictionary = {},
	remove_job: bool = false
) -> Dictionary:
	var rid: String = JobCancellationCatalogue.resolve_reason_id(reason_id)
	if not JobCancellationCatalogue.has_reason(rid):
		rid = "NO_PATH"
	var dname: String = str(c.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var jname: String = JobCancellationCatalogue.get_job_display_name(job)
	var line: String = JobCancellationCatalogue.format_cancellation_line(dname, dprof, jname, rid, ctx)

	var cx: int = int(c.get("x", int(job.get("x", 0))))
	var cy: int = int(c.get("y", int(job.get("y", 0))))
	var cz: int = int(c.get("z", int(job.get("z", world.surface_z))))

	# Release carried or claimed items cleanly where the dwarf stands
	if int(c.get("carrying_item_id", 0)) > 0:
		drop_item(c, cx, cy, cz)
	var claimed_iid: int = int(job.get("claimed_item_id", 0))
	if claimed_iid > 0:
		var cit: Dictionary = get_item_by_id(claimed_iid)
		if not cit.is_empty() and int(cit.get("claimed_by_job_id", 0)) == int(job.get("id", 0)):
			cit["claimed_by_job_id"] = 0
		job["claimed_item_id"] = 0
	if not workshop_job_def(str(job.get("type", ""))).is_empty():
		_release_production_claims(job)

	# Unassign dwarf cleanly
	c["job_id"] = 0
	c["path"] = []
	if rid == "INTERRUPTED_BY_CREATURE":
		c["state"] = "Fleeing"
		c["move_cd"] = 1
	elif rid == "HUNTING_VERMIN":
		c["state"] = "Hunting Vermin"
		c["move_cd"] = 2
	else:
		c["state"] = "Idle"
		c["move_cd"] = 2

	# Update job pool state: backoff, conditional suspension ONLY for furniture placement / building construction
	var was_suspended: bool = bool(job.get("suspended", false))
	var susp_class: String = JobCancellationCatalogue.get_suspension_trigger_class(job)
	var cadence_map: Dictionary = JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_RETRY_CADENCE["blocked_job_retry_cadence_ticks"]
	var backoff_ticks: int = int(cadence_map.get("default", JobCancellationCatalogue.RETRY_BACKOFF_TICKS))
	if str(job.get("type", "")).to_lower() == "plant_seeds" and rid == "NEEDS_SPECIFIC_ITEM":
		backoff_ticks = int(JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_RETRY_CADENCE["planting_no_seed_refire_ticks"])

	job["assigned_id"] = 0
	job["progress"] = 0
	job["cancel_count"] = int(job.get("cancel_count", 0)) + 1
	job["last_cancel_reason"] = rid
	job["last_cancel_tick"] = tick
	job["retry_after_tick"] = tick + backoff_ticks

	var emit_suspension_notice: bool = false
	if not susp_class.is_empty() and rid in ["ITEM_BLOCKING_SITE", "CREATURE_OCCUPYING_SITE", "SITE_SUBMERGED"]:
		job["suspended"] = true
		_sync_job_flag(job, "suspend", true)
		job["retry_after_tick"] = 0
		var bid: int = int(job.get("building_id", 0))
		if bid > 0 and buildings_by_id.has(bid):
			buildings_by_id[bid]["suspended"] = true
		if not was_suspended and bool(JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_SUSPENSION_NOTICE["emit_in_safe_default"]):
			emit_suspension_notice = true
	elif remove_job and not bool(job.get("repeat", false)):
		job["done"] = true

	total_job_cancellations += 1

	var jx: int = int(job.get("x", cx))
	var jy: int = int(job.get("y", cy))
	var jz: int = int(job.get("z", cz))
	var ents: Array = [
		_make_entity_ref(int(c.get("id", 0)), dname, "creature"),
		_make_entity_ref(int(job.get("id", 0)), jname, "job"),
	]
	var rec: Dictionary = add_announcement(line, CP437.YELLOW, "JOB_CANCEL_GENERIC", Vector3i(jx, jy, jz), ents)
	rec["cancel_reason_id"] = rid
	rec["cancel_visible"] = JobCancellationCatalogue.is_reason_visible(rid, job_cancel_filter)
	rec["suspension_trigger_class"] = susp_class

	# Conditional suspension follow-up notice: ONLY for furniture_placement or building_construction,
	# immediately after the cancellation line, once per suspension (VERIFY: VRF_12_13_SUSPENSION_NOTICE).
	if emit_suspension_notice:
		var susp_line: String = JobCancellationCatalogue.get_suspension_followup_text(susp_class)
		var susp_rec: Dictionary = add_announcement(susp_line, CP437.YELLOW, "CONSTRUCTION_SUSPENDED", Vector3i(jx, jy, jz), ents)
		susp_rec["suspension_trigger_class"] = susp_class
		susp_rec["verify_register_id"] = "VRF_12_13_SUSPENSION_NOTICE"
		rec["suspension_followup"] = susp_rec

	return rec


# --- Authoritative Deterministic A* Pathfinder ---

## Binary heap for find_path open list. Keys encode (f_score << 32) | idx,
## so heap order is exactly the old linear-scan selection order:
## lowest f, ties broken by lowest tile index. Lazy deletion: improved
## nodes push a new entry; stale entries (f != current f_score) are
## skipped on pop. Expansion order and returned path are unchanged.
static func _astar_heap_push(heap: Array[int], key: int) -> void:
	heap.append(key)
	var i: int = heap.size() - 1
	while i > 0:
		var parent: int = (i - 1) >> 1
		if heap[parent] <= heap[i]:
			break
		var tmp: int = heap[parent]
		heap[parent] = heap[i]
		heap[i] = tmp
		i = parent


static func _astar_heap_pop(heap: Array[int]) -> int:
	var top: int = heap[0]
	var last: int = heap[heap.size() - 1]
	heap.remove_at(heap.size() - 1)
	if not heap.is_empty():
		heap[0] = last
		var i: int = 0
		while true:
			var left: int = i * 2 + 1
			var right: int = left + 1
			var smallest: int = i
			if left < heap.size() and heap[left] < heap[smallest]:
				smallest = left
			if right < heap.size() and heap[right] < heap[smallest]:
				smallest = right
			if smallest == i:
				break
			var tmp: int = heap[smallest]
			heap[smallest] = heap[i]
			heap[i] = tmp
			i = smallest
	return top


## Memoised GlyphTable flora passability (FLORA_TABLE is const, so this
## never invalidates). find_path consults it per neighbour tile.
static var _flora_passable_memo: Dictionary = {}

## Reusable A* scratch buffers, generation-stamped so a search never
## clears or reallocates them. stamp == gen: visited; stamp == -gen:
## closed; anything else: unvisited this search. find_path is never
## re-entered, so sharing buffers across calls is safe.
static var _astar_g: PackedInt32Array = PackedInt32Array()
static var _astar_f: PackedInt32Array = PackedInt32Array()
static var _astar_came: PackedInt32Array = PackedInt32Array()
static var _astar_stamp: PackedInt32Array = PackedInt32Array()
static var _astar_gen: int = 0


## Destination passability mirroring the _find_path_impl inline block,
## for diagonal corner orthogonal checks (VRF-12.21-diagonal-corner).
func _astar_dest_passable(ni: int, nx: int, ny: int, shape_a: PackedByteArray, flora_a: PackedByteArray, fluid_type_a: PackedByteArray, fluid_depth_a: PackedByteArray, tile_flags_a: PackedByteArray, tile_buildings_d: Dictionary, buildings_d: Dictionary, has_buildings: bool, flora_memo: Dictionary) -> bool:
	if (tile_flags_a[ni] & SimWorld.FLAG_REVEALED) == 0:
		return false
	var has_bridge: bool = false
	if has_buildings:
		var bids: Array = tile_buildings_d.get(ni, [])
		for bid in bids:
			var b: Variant = buildings_d.get(int(bid))
			if b is Dictionary:
				if str(b["kind"]) == "bridge":
					has_bridge = true
				if not GlyphTable.is_building_tile_passable(b, nx - int(b.get("x", nx)), ny - int(b.get("y", ny))):
					return false
	var sh: int = shape_a[ni]
	if sh == SimWorld.SHAPE_WALL or sh == SimWorld.SHAPE_FORTIFICATION:
		return false
	if sh == SimWorld.SHAPE_OPEN_SPACE and not has_bridge:
		return false
	var flora_id: int = flora_a[ni]
	var flora_ok: Variant = flora_memo.get(flora_id)
	if flora_ok == null:
		flora_ok = GlyphTable.is_flora_passable(flora_id)
		flora_memo[flora_id] = flora_ok
	if not flora_ok:
		return false
	var ft: int = fluid_type_a[ni]
	var fd: int = fluid_depth_a[ni]
	if ft == SimWorld.F_MAGMA and fd >= 1 and not has_bridge:
		return false
	if ft == SimWorld.F_WATER and fd > R6Owner.WATER_PATH_MAX and not has_bridge:
		return false
	return true


## Corner orthogonal check with fast path for plain revealed floor.
func _astar_corner_passable(ni: int, nx: int, ny: int, shape_a: PackedByteArray, flora_a: PackedByteArray, fluid_type_a: PackedByteArray, fluid_depth_a: PackedByteArray, tile_flags_a: PackedByteArray, tile_buildings_d: Dictionary, buildings_d: Dictionary, has_buildings: bool, flora_memo: Dictionary) -> bool:
	if (tile_flags_a[ni] & SimWorld.FLAG_REVEALED) != 0 and fluid_type_a[ni] == SimWorld.F_NONE and flora_a[ni] == SimWorld.FLORA_NONE and (not has_buildings or not tile_buildings_d.has(ni)):
		var sh: int = shape_a[ni]
		if sh == SimWorld.SHAPE_FLOOR or sh == SimWorld.SHAPE_RAMP or sh == SimWorld.SHAPE_STAIRS_UP or sh == SimWorld.SHAPE_STAIRS_DOWN or sh == SimWorld.SHAPE_STAIRS_UPDOWN:
			return true
	return _astar_dest_passable(ni, nx, ny, shape_a, flora_a, fluid_type_a, fluid_depth_a, tile_flags_a, tile_buildings_d, buildings_d, has_buildings, flora_memo)


## A* with binary-heap open list and inlined passability/move-cost.
## Semantics are exactly SimWorld.is_passable / get_move_cost /
## can_move_between_z (require_revealed=true) and the old linear-scan
## selection order (lowest f, tie lowest idx); neighbour generation
## order is DIRS_8 (cardinal then diagonal, no corner cut) then
## dz -1/+1 then ramp edges. Diagonal step cost is entered-tile cost
## x PathCostTemperature.DIAGONAL_MULTIPLIER and vertical steps add
## PathCostTemperature.VERTICAL_SURCHARGE (VRF-2.2-diagonal-multiplier
## interim 1.0 / +0, owner path_cost_temperature.gd). Heuristic is
## Chebyshev/max-z x minimum possible entered cost, admissible under
## diagonal movement. Only the per-neighbour GDScript function-call
## overhead is removed: a failing 260-node search was ~5ms, and stuck
## edge visitors re-ran one every other tick.
func find_path(sx: int, sy: int, sz: int, tx: int, ty: int, tz: int, adjacent_ok: bool = false, max_nodes: int = 260, obeys_traffic: bool = true) -> Array:
	var t0 := Time.get_ticks_usec()
	var r: Array = _find_path_impl(sx, sy, sz, tx, ty, tz, adjacent_ok, max_nodes, {}, obeys_traffic)
	step_us["find_path"] = int(step_us.get("find_path", 0)) + Time.get_ticks_usec() - t0
	step_us["find_path_n"] = int(step_us.get("find_path_n", 0)) + 1
	return r


## Batch pathfinding across WorkerThreadPool threads. Queries are
## independent and the world is read-only for the duration, so results
## are identical to calling find_path serially; assembly is in input
## order regardless of completion order (see parallel_work.gd rules).
## Each query: {sx, sy, sz, tx, ty, tz, adjacent_ok?, max_nodes?}.
## Native GDExtension A* backend (native/, OsdfNativeAStar). GDScript
## bytecode does not execute in parallel, so the batch runs in C++
## over the world's packed arrays when the extension is built; results
## are identical to serial find_path. Absent class (public checkout
## without a local build) falls back to the GDScript batch below.
static var _native_astar: RefCounted = null
static var _native_astar_checked: bool = false
static var _flora_passable_packed := PackedByteArray()


static func native_astar_available() -> bool:
	if not _native_astar_checked:
		_native_astar_checked = true
		if ClassDB.class_exists("OsdfNativeAStar"):
			_native_astar = ClassDB.instantiate("OsdfNativeAStar")
	return _native_astar != null


func find_paths_batch(queries: Array, min_parallel: int = ParallelWorkOwner.MIN_PARALLEL_ITEMS, thread_count: int = 0) -> Array:
	var results: Array = []
	results.resize(queries.size())
	if queries.size() >= min_parallel and native_astar_available():
		return _find_paths_batch_native(queries, thread_count)
	if not ParallelWorkOwner.should_parallel(queries.size(), min_parallel):
		for i in range(queries.size()):
			results[i] = _run_path_query(queries[i], {})
		return results
	# Prewarm the flora memo serially: workers must not write shared state.
	for flora_id in range(256):
		if not _flora_passable_memo.has(flora_id):
			_flora_passable_memo[flora_id] = GlyphTable.is_flora_passable(flora_id)
	var chunks: int = ParallelWorkOwner.chunk_count(queries.size())
	var per: int = int(ceil(float(queries.size()) / float(chunks)))
	var jobs: Array = []
	for c in range(chunks):
		var from_i: int = c * per
		var to_i: int = mini(queries.size(), from_i + per)
		if from_i >= to_i:
			break
		while _batch_scratch_pool.size() <= c:
			_batch_scratch_pool.append({"g": PackedInt32Array(), "f": PackedInt32Array(), "came": PackedInt32Array(), "stamp": PackedInt32Array(), "gen": 0})
		jobs.append({"from": from_i, "to": to_i, "queries": queries, "results": [], "scratch": _batch_scratch_pool[c]})
	var group_id: int = WorkerThreadPool.add_group_task(_run_path_chunk.bind(jobs), jobs.size(), jobs.size())
	WorkerThreadPool.wait_for_group_task_completion(group_id)
	for job in jobs:
		var chunk_results: Array = job["results"]
		for k in range(chunk_results.size()):
			results[int(job["from"]) + k] = chunk_results[k]
	return results


## Native batch: pack queries, build sparse building/contaminant
## overlays from the dictionaries (the only non-packed inputs), call
## the extension, unpack flattened paths to [[x,y,z],...].
func _find_paths_batch_native(queries: Array, thread_count: int) -> Array:
	var n_tiles: int = world.width * world.height * world.depth
	var packed_q := PackedInt32Array()
	packed_q.resize(queries.size() * 8)
	for i in range(queries.size()):
		var q: Dictionary = queries[i]
		packed_q[i * 8] = int(q["sx"])
		packed_q[i * 8 + 1] = int(q["sy"])
		packed_q[i * 8 + 2] = int(q["sz"])
		packed_q[i * 8 + 3] = int(q["tx"])
		packed_q[i * 8 + 4] = int(q["ty"])
		packed_q[i * 8 + 5] = int(q["tz"])
		packed_q[i * 8 + 6] = 1 if bool(q.get("adjacent_ok", false)) else 0
		packed_q[i * 8 + 7] = int(q.get("max_nodes", 260))
	if _flora_passable_packed.is_empty():
		_flora_passable_packed.resize(256)
		for flora_id in range(256):
			_flora_passable_packed[flora_id] = 1 if GlyphTable.is_flora_passable(flora_id) else 0
	var flora_passable: PackedByteArray = _flora_passable_packed
	var building_blocked := PackedByteArray()
	building_blocked.resize(n_tiles)
	var has_bridge := PackedByteArray()
	has_bridge.resize(n_tiles)
	if not buildings_by_id.is_empty():
		for ni in world.tile_buildings:
			var idx: int = int(ni)
			if idx < 0 or idx >= n_tiles:
				continue
			var nx: int = idx % world.width
			var ny: int = (idx / world.width) % world.height
			for bid in world.tile_buildings[ni]:
				var b: Variant = buildings_by_id.get(int(bid))
				if b is Dictionary:
					if str(b["kind"]) == "bridge":
						has_bridge[idx] = 1
					if not GlyphTable.is_building_tile_passable(b, nx - int(b.get("x", nx)), ny - int(b.get("y", ny))):
						building_blocked[idx] = 1
	var contaminant_cost := PackedInt32Array()
	contaminant_cost.resize(n_tiles)
	for ni in world.tile_contaminants:
		var idx: int = int(ni)
		if idx < 0 or idx >= n_tiles:
			continue
		var c: int = 0
		for cont in world.tile_contaminants[ni]:
			c += 2 if str(cont["type"]) == "mud" else 1
		contaminant_cost[idx] = c
	var threads: int = thread_count if thread_count > 0 else ParallelWorkOwner.worker_count()
	var flat: Array = _native_astar.call("find_paths_batch",
		world.width, world.height, world.depth,
		world.shape, world.flora, world.fluid_type, world.fluid_depth,
		world.tile_flags, world.traffic_cost, flora_passable,
		building_blocked, has_bridge, contaminant_cost, packed_q, threads)
	var results: Array = []
	results.resize(flat.size())
	for i in range(flat.size()):
		var triples: PackedInt32Array = flat[i]
		var path: Array = []
		path.resize(triples.size() / 3)
		for k in range(path.size()):
			path[k] = [triples[k * 3], triples[k * 3 + 1], triples[k * 3 + 2]]
		results[i] = path
	return results


## Pooled per-worker A* scratch sets, reused across batches. Allocating
## four world-sized buffers per worker per batch cost more than the
## searches saved. Batch calls are main-thread and wait for completion,
## so pool sets are never in use by two batches at once.
static var _batch_scratch_pool: Array = []


func _run_path_chunk(chunk_index: int, jobs: Array) -> void:
	var job: Dictionary = jobs[chunk_index]
	var scratch: Dictionary = job["scratch"]
	var out: Array = []
	var queries: Array = job["queries"]
	for i in range(int(job["from"]), int(job["to"])):
		out.append(_run_path_query(queries[i], scratch))
	job["results"] = out


func _run_path_query(q: Dictionary, scratch: Dictionary) -> Array:
	return _find_path_impl(
		int(q["sx"]), int(q["sy"]), int(q["sz"]),
		int(q["tx"]), int(q["ty"]), int(q["tz"]),
		bool(q.get("adjacent_ok", false)), int(q.get("max_nodes", 260)), scratch)


func _find_path_impl(sx: int, sy: int, sz: int, tx: int, ty: int, tz: int, adjacent_ok: bool, max_nodes: int, scratch: Dictionary, obeys_traffic: bool = true) -> Array:
	if sx == tx and sy == ty and sz == tz:
		return []
	if adjacent_ok and sz == tz and maxi(abs(sx - tx), abs(sy - ty)) <= 1:
		return []

	var w: int = world.width
	var h: int = world.height
	var depth: int = world.depth
	var wh: int = w * h
	var shape_a: PackedByteArray = world.shape
	var flora_a: PackedByteArray = world.flora
	var fluid_type_a: PackedByteArray = world.fluid_type
	var fluid_depth_a: PackedByteArray = world.fluid_depth
	var tile_flags_a: PackedByteArray = world.tile_flags
	var traffic_a: PackedInt32Array = world.traffic_cost
	var tile_buildings_d: Dictionary = world.tile_buildings
	var tile_contaminants_d: Dictionary = world.tile_contaminants
	var buildings_d: Dictionary = buildings_by_id
	var has_buildings: bool = not buildings_d.is_empty()
	var flora_memo: Dictionary = _flora_passable_memo

	var start_idx: int = (sz * h + sy) * w + sx
	var goal_idx: int = (tz * h + ty) * w + tx

	var n_tiles: int = wh * depth
	# Serial calls share the static buffers; parallel batch workers each
	# pass their own scratch set so searches never share mutable state.
	var g_a: PackedInt32Array
	var f_a: PackedInt32Array
	var came_a: PackedInt32Array
	var stamp_a: PackedInt32Array
	var gen: int
	if scratch.is_empty():
		if _astar_stamp.size() != n_tiles:
			_astar_g.resize(n_tiles)
			_astar_f.resize(n_tiles)
			_astar_came.resize(n_tiles)
			_astar_stamp.resize(n_tiles)
			_astar_stamp.fill(0)
			_astar_gen = 0
		_astar_gen += 1
		if _astar_gen >= 2000000000:
			_astar_stamp.fill(0)
			_astar_gen = 1
		gen = _astar_gen
		g_a = _astar_g
		f_a = _astar_f
		came_a = _astar_came
		stamp_a = _astar_stamp
	else:
		g_a = scratch["g"]
		f_a = scratch["f"]
		came_a = scratch["came"]
		stamp_a = scratch["stamp"]
		if stamp_a.size() != n_tiles:
			g_a.resize(n_tiles)
			f_a.resize(n_tiles)
			came_a.resize(n_tiles)
			stamp_a.resize(n_tiles)
			stamp_a.fill(0)
			scratch["g"] = g_a
			scratch["f"] = f_a
			scratch["came"] = came_a
			scratch["stamp"] = stamp_a
			scratch["gen"] = 0
		gen = int(scratch["gen"]) + 1
		if gen >= 2000000000:
			stamp_a.fill(0)
			gen = 1
		scratch["gen"] = gen
	if start_idx < 0 or start_idx >= n_tiles:
		return []
	var min_step: int = maxi(1, int(world.path_costs.min())) if obeys_traffic else R6Owner.TRAFFIC_COSTS[1]
	g_a[start_idx] = 0
	f_a[start_idx] = maxi(maxi(abs(tx - sx), abs(ty - sy)), abs(tz - sz)) * min_step
	came_a[start_idx] = -1
	stamp_a[start_idx] = gen
	var heap: Array[int] = []
	_astar_heap_push(heap, (f_a[start_idx] << 32) | start_idx)

	var expanded: int = 0
	var best_reached: int = -1

	while not heap.is_empty() and expanded < max_nodes:
		var key: int = _astar_heap_pop(heap)
		var cur: int = key & 0xFFFFFFFF
		if stamp_a[cur] == -gen or (key >> 32) != f_a[cur]:
			continue
		stamp_a[cur] = -gen
		expanded += 1

		var cz: int = cur / wh
		var rem: int = cur % wh
		var cy: int = rem / w
		var cx: int = rem % w
		if cur == goal_idx or (adjacent_ok and cz == tz and maxi(abs(cx - tx), abs(cy - ty)) <= 1):
			best_reached = cur
			break
		if cz >= depth:
			continue

		var cur_g: int = g_a[cur]

		# DIRS_8 order: cardinal then diagonal (no corner cut below)
		for dir_i in range(8):
			var dxy: Vector2i = DIRS_8[dir_i]
			var nx: int = cx + dxy.x
			var ny: int = cy + dxy.y
			if nx < 0 or nx >= w or ny < 0 or ny >= h:
				continue
			var ni: int = cur + (nx - cx) + (ny - cy) * w
			if stamp_a[ni] == -gen:
				continue
			# Inline is_passable(nx, ny, cz, buildings_by_id, true)
			if (tile_flags_a[ni] & SimWorld.FLAG_REVEALED) == 0:
				continue
			var has_bridge: bool = false
			if has_buildings:
				var bids: Array = tile_buildings_d.get(ni, [])
				var blocked: bool = false
				for bid in bids:
					var b: Variant = buildings_d.get(int(bid))
					if b is Dictionary:
						if str(b["kind"]) == "bridge":
							has_bridge = true
						if not GlyphTable.is_building_tile_passable(b, nx - int(b.get("x", nx)), ny - int(b.get("y", ny))):
							blocked = true
				if blocked:
					continue
			var sh: int = shape_a[ni]
			if sh == SimWorld.SHAPE_WALL or sh == SimWorld.SHAPE_FORTIFICATION:
				continue
			if sh == SimWorld.SHAPE_OPEN_SPACE and not has_bridge:
				continue
			var flora_id: int = flora_a[ni]
			var flora_ok: Variant = flora_memo.get(flora_id)
			if flora_ok == null:
				flora_ok = GlyphTable.is_flora_passable(flora_id)
				flora_memo[flora_id] = flora_ok
			if not flora_ok:
				continue
			var ft: int = fluid_type_a[ni]
			var fd: int = fluid_depth_a[ni]
			if ft == SimWorld.F_MAGMA and fd >= 1 and not has_bridge:
				continue
			if ft == SimWorld.F_WATER and fd > R6Owner.WATER_PATH_MAX and not has_bridge:
				continue
			if dxy.x != 0 and dxy.y != 0:
				# No corner cut: both orthogonal neighbours passable
				# (DischargeProtocols.diagonal_lawful, interim both).
				var orth_a: bool = _astar_corner_passable(cur + dxy.x, nx, cy, shape_a, flora_a, fluid_type_a, fluid_depth_a, tile_flags_a, tile_buildings_d, buildings_d, has_buildings, flora_memo)
				var orth_b: bool = _astar_corner_passable(cur + dxy.y * w, cx, ny, shape_a, flora_a, fluid_type_a, fluid_depth_a, tile_flags_a, tile_buildings_d, buildings_d, has_buildings, flora_memo)
				if not DischargeProtocols.diagonal_lawful(orth_a, orth_b, true):
					continue
			# Inline get_move_cost(nx, ny, cz)
			var step_cost: int = traffic_a[ni] if obeys_traffic else R6Owner.TRAFFIC_COSTS[1]
			if step_cost < 1:
				step_cost = 1
			if ft == SimWorld.F_WATER and fd > 0:
				step_cost += fd
			if tile_contaminants_d.has(ni):
				for cont in tile_contaminants_d[ni]:
					step_cost += 2 if str(cont["type"]) == "mud" else 1
			if dxy.x != 0 and dxy.y != 0:
				step_cost = int(round(float(step_cost) * PathCostTemperature.DIAGONAL_MULTIPLIER))
			var tent_g: int = cur_g + step_cost
			if stamp_a[ni] != gen or tent_g < g_a[ni]:
				came_a[ni] = cur
				g_a[ni] = tent_g
				stamp_a[ni] = gen
				var nf: int = tent_g + maxi(maxi(abs(tx - nx), abs(ty - ny)), abs(tz - cz)) * min_step
				f_a[ni] = nf
				_astar_heap_push(heap, (nf << 32) | ni)

		for dz in [-1, 1]:
			var nz: int = cz + dz
			if nz < 0 or nz >= depth:
				continue
			var ni: int = cur + dz * wh
			if stamp_a[ni] == -gen:
				continue
			# Inline can_move_between_z(cx, cy, cz, nz, buildings_by_id, true)
			if (tile_flags_a[cur] & SimWorld.FLAG_REVEALED) == 0 or (tile_flags_a[ni] & SimWorld.FLAG_REVEALED) == 0:
				continue
			var has_bridge: bool = false
			if has_buildings:
				var bids: Array = tile_buildings_d.get(ni, [])
				var blocked: bool = false
				for bid in bids:
					var b: Variant = buildings_d.get(int(bid))
					if b is Dictionary:
						if str(b["kind"]) == "bridge":
							has_bridge = true
						if not GlyphTable.is_building_tile_passable(b, cx - int(b.get("x", cx)), cy - int(b.get("y", cy))):
							blocked = true
				if blocked:
					continue
			var sh_to: int = shape_a[ni]
			if sh_to == SimWorld.SHAPE_WALL or sh_to == SimWorld.SHAPE_FORTIFICATION:
				continue
			if sh_to == SimWorld.SHAPE_OPEN_SPACE and not has_bridge:
				continue
			var flora_id: int = flora_a[ni]
			var flora_ok: Variant = flora_memo.get(flora_id)
			if flora_ok == null:
				flora_ok = GlyphTable.is_flora_passable(flora_id)
				flora_memo[flora_id] = flora_ok
			if not flora_ok:
				continue
			var ft: int = fluid_type_a[ni]
			var fd: int = fluid_depth_a[ni]
			if ft == SimWorld.F_MAGMA and fd >= 1 and not has_bridge:
				continue
			if ft == SimWorld.F_WATER and fd > R6Owner.WATER_PATH_MAX and not has_bridge:
				continue
			var sh_from: int = shape_a[cur]
			if dz > 0:
				var from_ok: bool = (sh_from == SimWorld.SHAPE_STAIRS_UP or sh_from == SimWorld.SHAPE_STAIRS_UPDOWN or sh_from == SimWorld.SHAPE_RAMP)
				var to_ok: bool = (sh_to == SimWorld.SHAPE_STAIRS_DOWN or sh_to == SimWorld.SHAPE_STAIRS_UPDOWN or sh_from == SimWorld.SHAPE_RAMP)
				if not (from_ok and to_ok):
					continue
			else:
				if not (sh_to == SimWorld.SHAPE_RAMP and sh_from == SimWorld.SHAPE_FLOOR):
					var from_ok: bool = (sh_from == SimWorld.SHAPE_STAIRS_DOWN or sh_from == SimWorld.SHAPE_STAIRS_UPDOWN)
					var to_ok: bool = (sh_to == SimWorld.SHAPE_STAIRS_UP or sh_to == SimWorld.SHAPE_STAIRS_UPDOWN or sh_to == SimWorld.SHAPE_RAMP)
					if not (from_ok and to_ok):
						continue
			# Inline get_move_cost(cx, cy, nz) + vertical surcharge (owner)
			var step_cost: int = traffic_a[ni] if obeys_traffic else R6Owner.TRAFFIC_COSTS[1]
			if step_cost < 1:
				step_cost = 1
			if ft == SimWorld.F_WATER and fd > 0:
				step_cost += fd
			if tile_contaminants_d.has(ni):
				for cont in tile_contaminants_d[ni]:
					step_cost += 2 if str(cont["type"]) == "mud" else 1
			step_cost += PathCostTemperature.VERTICAL_SURCHARGE # VRF-2.2 interim +0
			var tent_g: int = cur_g + step_cost
			if stamp_a[ni] != gen or tent_g < g_a[ni]:
				came_a[ni] = cur
				g_a[ni] = tent_g
				stamp_a[ni] = gen
				var nf: int = tent_g + maxi(maxi(abs(tx - cx), abs(ty - cy)), abs(tz - nz)) * min_step
				f_a[ni] = nf
				_astar_heap_push(heap, (nf << 32) | ni)

		# M1 Lane2 VRF-8.4 ramp edge: cardinal adjacent upper tile <-> ramp
		# below it (channel ramps included), headroom above ramp must be
		# open/down/ud. Mirrors SimWorld.can_move_ramp_edge; diagonal ramp
		# exits unknown/unevidenced, not implemented (PARTIAL).
		if (tile_flags_a[cur] & SimWorld.FLAG_REVEALED) != 0:
			for dir_i in range(4):
				var rnx: int = cx + (1 if dir_i == 0 else (-1 if dir_i == 1 else 0))
				var rny: int = cy + (1 if dir_i == 2 else (-1 if dir_i == 3 else 0))
				if rnx < 0 or rnx >= w or rny < 0 or rny >= h:
					continue
				for dz in [-1, 1]:
					var rnz: int = cz + dz
					if rnz < 0 or rnz >= depth:
						continue
					var rni: int = (rnz * h + rny) * w + rnx
					if stamp_a[rni] == -gen:
						continue
					if dz > 0:
						if shape_a[cur] != SimWorld.SHAPE_RAMP:
							continue
						var head_up: int = shape_a[cur + wh]
						if head_up != SimWorld.SHAPE_OPEN_SPACE and head_up != SimWorld.SHAPE_STAIRS_DOWN and head_up != SimWorld.SHAPE_STAIRS_UPDOWN:
							continue
					else:
						if shape_a[rni] != SimWorld.SHAPE_RAMP:
							continue
						var head_dn: int = shape_a[rni + wh]
						if head_dn != SimWorld.SHAPE_OPEN_SPACE and head_dn != SimWorld.SHAPE_STAIRS_DOWN and head_dn != SimWorld.SHAPE_STAIRS_UPDOWN:
							continue
					# Inline is_passable(rnx, rny, rnz, buildings_by_id, true)
					if (tile_flags_a[rni] & SimWorld.FLAG_REVEALED) == 0:
						continue
					var r_has_bridge: bool = false
					if has_buildings:
						var rbids: Array = tile_buildings_d.get(rni, [])
						var r_blocked: bool = false
						for rbid in rbids:
							var rb: Variant = buildings_d.get(int(rbid))
							if rb is Dictionary:
								if str(rb["kind"]) == "bridge":
									r_has_bridge = true
								if not GlyphTable.is_building_tile_passable(rb, rnx - int(rb.get("x", rnx)), rny - int(rb.get("y", rny))):
									r_blocked = true
						if r_blocked:
							continue
					var rsh: int = shape_a[rni]
					if rsh == SimWorld.SHAPE_WALL or rsh == SimWorld.SHAPE_FORTIFICATION:
						continue
					if rsh == SimWorld.SHAPE_OPEN_SPACE and not r_has_bridge:
						continue
					var rflora_id: int = flora_a[rni]
					var rflora_ok: Variant = flora_memo.get(rflora_id)
					if rflora_ok == null:
						rflora_ok = GlyphTable.is_flora_passable(rflora_id)
						flora_memo[rflora_id] = rflora_ok
					if not rflora_ok:
						continue
					var rft: int = fluid_type_a[rni]
					var rfd: int = fluid_depth_a[rni]
					if rft == SimWorld.F_MAGMA and rfd >= 1 and not r_has_bridge:
						continue
					if rft == SimWorld.F_WATER and rfd > R6Owner.WATER_PATH_MAX and not r_has_bridge:
						continue
					var rstep_cost: int = traffic_a[rni] if obeys_traffic else R6Owner.TRAFFIC_COSTS[1]
					if rstep_cost < 1:
						rstep_cost = 1
					if rft == SimWorld.F_WATER and rfd > 0:
						rstep_cost += rfd
					if tile_contaminants_d.has(rni):
						for rc in tile_contaminants_d[rni]:
							rstep_cost += 2 if str(rc["type"]) == "mud" else 1
					rstep_cost += PathCostTemperature.VERTICAL_SURCHARGE # VRF-2.2 interim +0
					var rtent_g: int = cur_g + rstep_cost
					if stamp_a[rni] != gen or rtent_g < g_a[rni]:
						came_a[rni] = cur
						g_a[rni] = rtent_g
						stamp_a[rni] = gen
						var rnf: int = rtent_g + maxi(maxi(abs(tx - rnx), abs(ty - rny)), abs(tz - rnz)) * min_step
						f_a[rni] = rnf
						_astar_heap_push(heap, (rnf << 32) | rni)

	if best_reached == -1:
		return []

	var rev_path: Array = []
	var node: int = best_reached
	while node != start_idx:
		var nz2: int = node / wh
		var rem2: int = node % wh
		rev_path.append([rem2 % w, rem2 / w, nz2])
		if came_a[node] == -1:
			break
		node = came_a[node]
	rev_path.reverse()
	return rev_path


## Deterministic long-range steering step for crossing large 192x192+ maps smoothly.
func _greedy_step_toward(c: Dictionary, tx: int, ty: int, tz: int) -> void:
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var best_nx: int = cx
	var best_ny: int = cy
	var best_score: int = 999999
	for d in DIRS_8:
		var nx: int = cx + d.x
		var ny: int = cy + d.y
		if not world.is_passable(nx, ny, cz, buildings_by_id):
			continue
		if d.x != 0 and d.y != 0 and not DischargeProtocols.diagonal_lawful(world.is_passable(nx, cy, cz, buildings_by_id), world.is_passable(cx, ny, cz, buildings_by_id), true):
			continue
		var dist: int = maxi(abs(tx - nx), abs(ty - ny))
		var score: int = dist * 4 + world.get_move_cost(nx, ny, cz)
		if score < best_score:
			best_score = score
			best_nx = nx
			best_ny = ny
	if best_nx != cx or best_ny != cy:
		_set_creature_pos(c, best_nx, best_ny, cz)
	elif cz != tz:
		var step_z: int = cz + (1 if tz > cz else -1)
		if world.can_move_between_z(cx, cy, cz, step_z, buildings_by_id):
			_set_creature_pos(c, cx, cy, step_z)


## STEP 2: Update creatures in deterministic ID order.
func _step_2_update_creatures() -> void:
	var cids: Array[int] = []
	for c in creatures:
		cids.append(int(c["id"]))

	for cid in cids:
		var c: Dictionary = get_creature_by_id(cid)
		if c.is_empty():
			continue

		# Environmental hazard check (magma or extreme heat -> damage -> death)
		var cx0: int = int(c["x"])
		var cy0: int = int(c["y"])
		var cz0: int = int(c["z"])
		var ti0: int = world.idx(cx0, cy0, cz0)
		var has_bridge0: bool = world.has_building_kind_at(cx0, cy0, cz0, "bridge", buildings_by_id)
		if (world.fluid_type[ti0] == SimWorld.F_MAGMA and world.fluid_depth[ti0] > 0 and not has_bridge0) or world.temperature[ti0] >= PathCostTemperature.MAGMA_ADJACENT:
			c["hp"] = int(c["hp"]) - 50
			if int(c["hp"]) <= 0:
				kill_creature(cid, "immolated by magma")
				continue

		var ai_mode: String = str(c.get("ai_mode", "worker"))
		if ai_mode != "worker":
			_step_edge_visitor_ai(c)
			continue

		# Breakdown/insanity: no job, eat, drink or
		# sleep until composure returns (insanity
		# permanent); need counters still rise.
		if breakdown_incapacitated(c):
			c["hunger_counter"] = int(c.get("hunger_counter", int(c.get("hunger", 15)) * 450)) + 1
			c["thirst_counter"] = int(c.get("thirst_counter", 0)) + 1
			c["drowsiness_counter"] = int(c.get("drowsiness_counter", 0)) + 1
			_step_need_stress_thoughts(c)
			if _check_dehydration(c):
				continue
			c["job_id"] = 0
			c["path"] = []
			continue

		# R7 genuine need counters +1/tick; eat/drink -50000, sleep -19/tick.
		# Legacy hunger/energy percents derived for display only.
		c["hunger_counter"] = int(c.get("hunger_counter", int(c.get("hunger", 15)) * 450)) + 1
		c["thirst_counter"] = int(c.get("thirst_counter", 0)) + 1
		c["stomach_content"] = maxi(0,
			int(c.get("stomach_content", 0)) - STOMACH_DECAY_PER_TICK)
		if _check_dehydration(c):
			continue
		# M1 Lane 3: sleep drains only while a real sleep job
		# is in rest (claimed bed) or ground phase; anywhere-
		# Resting abstract sleep is gone. A Resting state with
		# no sleep job (old save) falls back to Idle.
		if str(c["state"]) == "Resting":
			var sjob := _find_need_job("sleep", cid)
			if sjob.is_empty() or str(sjob.get("phase", "")) not in ["rest", "ground"]:
				c["state"] = "Idle"
				c["drowsiness_counter"] = int(c.get("drowsiness_counter", 0)) + 1
			else:
				c["drowsiness_counter"] = maxi(0, int(c.get("drowsiness_counter", 0)) - R7Owner.SLEEP_DRAIN)
				if int(c["drowsiness_counter"]) <= 0:
					_finish_need_job(c, sjob, "completed")
					c["state"] = "Idle"
		else:
			c["drowsiness_counter"] = int(c.get("drowsiness_counter", 0)) + 1
		# M1 Lane 3: hunger/thirst/drowsiness are satisfied
		# only by real personal jobs claiming a real food
		# item / drink item / bed (see _ensure_eat_job,
		# _ensure_drink_job, _ensure_sleep_job). The abstract
		# resources counters are derived totals of real
		# items, never decremented here.
		# Genuine measured 2026-12-23: idle dwarves roll
		# to drink in the consider band 20000..21999
		# (starts at thirst 20187/20356/21180 observed),
		# hard decide at exactly 22000 next tick. Roll
		# denominator 120 is the research pin, PARTIAL.
		if int(c["thirst_counter"]) >= R7Owner.THIRST_DECIDE:
			_ensure_drink_job(c)
		elif int(c["thirst_counter"]) >= DRINK_CONSIDER_AT \
				and (not _find_drink_job(cid).is_empty() \
					or (int(c.get("job_id", 0)) == 0 \
						and rng_creatures.next_int(0, 119) == 0)):
			_ensure_drink_job(c)
		if int(c["hunger_counter"]) >= R7Owner.HUNGER_DECIDE:
			_ensure_eat_job(c)
		if int(c["drowsiness_counter"]) >= R7Owner.DROWSINESS_DECIDE:
			_ensure_sleep_job(c)
		else:
			# Resume an orphaned sleep job (external systems
			# such as strange mood clear job_id mid-rest while
			# the counter is already below DECIDE).
			var orphan_sleep: Dictionary = _find_need_job("sleep", cid) if int(c.get("job_id", 0)) == 0 else {}
			if not orphan_sleep.is_empty() \
					and str(c.get("strange_mood", "")).is_empty() \
					and str(orphan_sleep.get("phase", "")) in ["seek", "rest", "ground"]:
				orphan_sleep["assigned_id"] = cid
				c["job_id"] = int(orphan_sleep["id"])
				c["state"] = "Resting" if str(orphan_sleep.get("phase", "")) in ["rest", "ground"] else "Sleep: seeking"
				c["path"] = []
		_step_need_stress_thoughts(c)
		c["hunger"] = mini(100, int(c["hunger_counter"]) * 100 / R7Owner.HUNGER_FAT_BURN)
		c["energy"] = clampi(100 - int(c["drowsiness_counter"]) * 100 / 65000, 0, 100)

		if str(c["state"]) == "Resting":
			continue

		# Strange Mood 4-step progression:
		#   1) STRANGE_MOOD (entered) -> 2) MOOD_BUILDING_CLAIMED (claimed) ->
		#   3) ARTIFACT_BEGUN (begun) -> 4) MADE_ARTIFACT (completed) or failure outcome
		var smood: String = str(c.get("strange_mood", ""))
		if not smood.is_empty():
			var mtimer: int = int(c.get("mood_timer", 0)) - 1
			c["mood_timer"] = mtimer
			c["state"] = "%s Mood (%s)" % [smood.capitalize(), str(c.get("mood_stage", "entered"))]
			if mtimer <= 0:
				advance_strange_mood_stage(c)
			continue

		var cd: int = int(c["move_cd"])
		if cd > 0:
			c["move_cd"] = cd - 1
			continue

		# Check active job
		var jid: int = int(c["job_id"])
		if jid > 0:
			var job: Dictionary = _find_job(jid)
			if job.is_empty() or bool(job["done"]):
				c["job_id"] = 0
				c["state"] = "Idle"
				c["path"] = []
			else:
				_creature_step_job(c, job)
				continue

		# Try to claim an unassigned job
		# Babies/children do no labour (genuine: children only haul/
		# harvest at most; interim no jobs at all, PARTIAL).
		var claimed: Dictionary = {} if bool(c.get("child", false)) \
			else _pick_job_for_creature(c)
		if not claimed.is_empty():
			claimed["assigned_id"] = int(c["id"])
			c["job_id"] = int(claimed["id"])
			c["state"] = "Job: %s" % str(claimed["type"])
			c["path"] = []
			_creature_step_job(c, claimed)
			continue

		# Idle deterministic wander (respects passability and traffic cost)
		c["state"] = "Idle"
		c["move_cd"] = rng_creatures.next_int(3, 7)
		if rng_creatures.next_chance(65):
			var cx: int = int(c["x"])
			var cy: int = int(c["y"])
			var cz: int = int(c["z"])
			if rng_creatures.next_chance(25):
				var try_z: int = cz - 1 if (cz > world.z_stone_max and rng_creatures.next_chance(50)) else mini(world.surface_z, cz + 1)
				if try_z != cz and world.can_move_between_z(cx, cy, cz, try_z, buildings_by_id):
					_set_creature_pos(c, cx, cy, try_z)
					continue
			var best_nx: int = cx
			var best_ny: int = cy
			var start_dir: int = rng_creatures.next_int(0, 3)
			var best_w: int = 9999
			for k in range(4):
				var d: Vector2i = DIRS_4[(start_dir + k) % 4]
				var nx: int = cx + d.x
				var ny: int = cy + d.y
				if not world.is_passable(nx, ny, cz, buildings_by_id):
					continue
				if abs(nx - world.camp_x) > 22 or abs(ny - world.camp_y) > 18:
					continue
				var mc: int = world.get_move_cost(nx, ny, cz)
				if mc < best_w:
					best_w = mc
					best_nx = nx
					best_ny = ny
					if mc <= SimWorld.TRAFFIC_NORMAL:
						break
			if best_nx != cx or best_ny != cy:
				_set_creature_pos(c, best_nx, best_ny, cz)


## Edge-entering and edge-leaving AI for migrants, caravans, wildlife, and invaders.
func _step_edge_visitor_ai(c: Dictionary) -> void:
	var cd: int = int(c["move_cd"])
	if cd > 0:
		c["move_cd"] = cd - 1
		return

	var ai_mode: String = str(c.get("ai_mode", "wildlife_roam"))
	if ai_mode == "gallery_static":
		c["move_cd"] = 60
		return
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])

	if ai_mode == "livestock":
		c["state"] = "Grazing"
		c["move_cd"] = rng_creatures.next_int(5, 11)
		var dir_idx: int = rng_creatures.next_int(0, DIRS_4.size() - 1)
		var d: Vector2i = DIRS_4[dir_idx]
		var nx: int = cx + d.x
		var ny: int = cy + d.y
		if abs(nx - world.camp_x) <= 9 and abs(ny - world.camp_y) <= 9 and world.is_passable(nx, ny, cz, buildings_by_id):
			_set_creature_pos(c, nx, ny, cz)
		return

	if ai_mode == "patrol_demo":
		c["state"] = str(c.get("patrol_state", "Pathing Demo"))
		var waypoints: Array = c.get("patrol_waypoints", [])
		if waypoints.is_empty():
			c["move_cd"] = 2
			return
		var wp_idx: int = int(c.get("patrol_index", 0)) % waypoints.size()
		var wp: Array = waypoints[wp_idx]
		var tx: int = int(wp[0])
		var ty: int = int(wp[1])
		var tz: int = int(wp[2])
		if cx == tx and cy == ty and cz == tz:
			wp_idx = (wp_idx + 1) % waypoints.size()
			c["patrol_index"] = wp_idx
			c["path"] = []
			wp = waypoints[wp_idx]
			tx = int(wp[0])
			ty = int(wp[1])
			tz = int(wp[2])
		_follow_path_toward(c, tx, ty, tz, false)
		c["move_cd"] = int(c.get("patrol_move_cd", 2))
		return

	if ai_mode == "migrant_enter":
		c["state"] = "Arriving"
		if abs(cx - world.camp_x) + abs(cy - world.camp_y) <= 8:
			# Join: citizen worker from here on; needs jobs
			# and job picking apply exactly as to founders.
			c["ai_mode"] = "worker"
			c["state"] = "Idle"
			c["citizen"] = true
			_sync_unit_flags(c)
			return
		# Real A* path, not greedy steering: greedy wedges
		# migrants in terrain pockets short of camp.
		_follow_path_toward(c, world.camp_x, world.camp_y, world.surface_z, false, true)
		c["move_cd"] = 1
		return

	if ai_mode == "visit_and_leave":
		c["state"] = "Caravan"
		var civ_n: String = str(c.get("civ_name", "the Mountainhomes"))
		var depot_state: String = str(c.get("depot_state", "accessible"))
		var target_pos: Vector3i = _get_trade_depot_pos()
		var caravan_role: String = str(c.get("caravan_role", "merchant"))
		var c_ents: Array = [_make_entity_ref(int(c["id"]), str(c["name"]), "creature")]
		if depot_state == "no_depot":
			# Distinct no_depot state: cannot unload without a Trade Depot; depart without MERCHANTS_UNLOADING
			var wait_t: int = int(c.get("no_depot_wait_ticks", 4)) - 1
			c["no_depot_wait_ticks"] = wait_t
			if wait_t <= 0:
				if caravan_role == "merchant":
					emit_catalogue_announcement("CARAVAN_LEAVING_SOON", {"civ": civ_n}, Vector3i(cx, cy, cz), c_ents)
					var rec_nd: Dictionary = _caravan_record_for_creature(int(c["id"]))
					if not rec_nd.is_empty():
						rec_nd["trade_state"] = "Departing"
				var ex_nd: Vector3i = _pick_passable_edge_tile(rng_creatures, world.surface_z)
				c["exit_target"] = [ex_nd.x, ex_nd.y, ex_nd.z]
				c["ai_mode"] = "leaving"
				c["state"] = "Departing"
				c["move_cd"] = 2
			else:
				c["move_cd"] = 1
			return
		if bool(c.get("unloaded", false)):
			# Already arrived & unloaded at Trade Depot; wait out trading stay before CARAVAN_LEAVING_SOON
			c["state"] = "Trading"
			var rec_tr: Dictionary = _caravan_record_for_creature(int(c["id"]))
			if not rec_tr.is_empty() and str(rec_tr.get("trade_state", "")) == "Unloading":
				rec_tr["trade_state"] = "Trading"
			var stay_t: int = int(c.get("trade_stay_ticks", 0)) - 1
			c["trade_stay_ticks"] = stay_t
			if stay_t <= 0:
				emit_catalogue_announcement("CARAVAN_LEAVING_SOON", {"civ": civ_n}, Vector3i(cx, cy, cz), c_ents)
				var rec_dep: Dictionary = _caravan_record_for_creature(int(c["id"]))
				if not rec_dep.is_empty():
					rec_dep["trade_state"] = "Departing"
				var ex: Vector3i = _pick_passable_edge_tile(rng_creatures, world.surface_z)
				c["exit_target"] = [ex.x, ex.y, ex.z]
				c["ai_mode"] = "leaving"
				c["state"] = "Departing"
				c["move_cd"] = 2
			else:
				c["move_cd"] = 1
			return
		if caravan_role != "merchant":
			# Pack animal / liaison accompany the caravan; only the
			# Merchant unloads goods and drives the stay timer.
			c["state"] = "Meeting" if caravan_role == "liaison" else "Caravan"
			if abs(cx - target_pos.x) + abs(cy - target_pos.y) > 6:
				_follow_path_toward(c, target_pos.x, target_pos.y, target_pos.z, false)
			c["move_cd"] = 1
			return
		if abs(cx - target_pos.x) + abs(cy - target_pos.y) <= 6:
			# Distinct depot_arrival moment: merchants (or pack animals if wagons bypassed) reach depot & unload
			spawn_item("food", "caravan plump helmets", SimWorld.M_WOOD, cx, cy, cz, {"quantity": 8})
			_recount_food_resource()
			spawn_item("drink", "caravan ale", SimWorld.M_WOOD, cx, cy, cz, {"quantity": 8})
			_recount_drink_resource()
			resources["wood"] = int(resources["wood"]) + 6
			c["unloaded"] = true
			var rec_un: Dictionary = _caravan_record_for_creature(int(c["id"]))
			if not rec_un.is_empty():
				rec_un["trade_state"] = "Unloading"
			c["trade_stay_ticks"] = rng_creatures.next_int(R20Owner.CARAVAN_STAY_TICKS[0], R20Owner.CARAVAN_STAY_TICKS[1]) # genuine stay 30-40k ticks (R20)
			c["state"] = "Unloading"
			emit_catalogue_announcement("MERCHANTS_UNLOADING", {"civ": civ_n}, Vector3i(cx, cy, cz), c_ents)
			c["move_cd"] = 1
			return
		_follow_path_toward(c, target_pos.x, target_pos.y, target_pos.z, false)
		c["move_cd"] = 1
		return

	if ai_mode == "wildlife_roam":
		c["state"] = "Roaming"
		var stay: int = int(c.get("stay_ticks", 80)) - 1
		c["stay_ticks"] = stay
		if stay <= 0:
			var ex: Vector3i = _pick_passable_edge_tile(rng_creatures, cz)
			c["exit_target"] = [ex.x, ex.y, ex.z]
			c["ai_mode"] = "leaving"
			c["state"] = "Leaving"
			c["move_cd"] = 1
			return
		# Step inward from edge or roam randomly
		var start_dir: int = rng_creatures.next_int(0, 3)
		for k in range(4):
			var d: Vector2i = DIRS_4[(start_dir + k) % 4]
			var nx: int = cx + d.x
			var ny: int = cy + d.y
			if world.is_passable(nx, ny, cz, buildings_by_id) and not world.is_edge_tile(nx, ny):
				_set_creature_pos(c, nx, ny, cz)
				break
		c["move_cd"] = rng_creatures.next_int(2, 4)
		return

	if ai_mode == "invader_raid":
		c["state"] = "Raiding"
		var stay: int = int(c.get("stay_ticks", 100)) - 1
		c["stay_ticks"] = stay
		if stay <= 0:
			var ex: Vector3i = _pick_passable_edge_tile(rng_creatures, cz)
			c["exit_target"] = [ex.x, ex.y, ex.z]
			c["ai_mode"] = "leaving"
			c["state"] = "Retreating"
			c["move_cd"] = 1
			return
		var dist_camp: int = abs(cx - world.camp_x) + abs(cy - world.camp_y)
		if dist_camp > 14:
			_follow_path_toward(c, world.camp_x, world.camp_y, world.surface_z, false)
		else:
			var start_dir: int = rng_creatures.next_int(0, 3)
			for k in range(4):
				var d: Vector2i = DIRS_4[(start_dir + k) % 4]
				if world.is_passable(cx + d.x, cy + d.y, cz, buildings_by_id):
					_set_creature_pos(c, cx + d.x, cy + d.y, cz)
					break
		c["move_cd"] = 2
		return

	if ai_mode == "leaving":
		_step_leaving(c, cx, cy, cz)


## Nearest passable tile on one map side (0=N,1=S,2=W,3=E) to (cx,cy).
func _nearest_passable_edge_tile(side: int, cx: int, cy: int, cz: int) -> Vector3i:
	var best := Vector3i(-1, -1, cz)
	var best_d := 999999
	var n: int = world.width if side < 2 else world.height
	for i in range(n):
		var ex: int = i if side < 2 else (0 if side == 2 else world.width - 1)
		var ey: int = (0 if side == 0 else world.height - 1) if side < 2 else i
		if not world.is_passable(ex, ey, cz, buildings_by_id):
			continue
		var d: int = absi(ex - cx) + absi(ey - cy)
		if d < best_d:
			best_d = d
			best = Vector3i(ex, ey, cz)
	return best


## Leaving movement. Real DF leavers path to a map edge and depart on
## crossing it; a genuinely sealed creature stays on-map (no teleport).
## The old route used greedy steering beyond 28 tiles (local-minimum
## traps) and re-ran a failing 260-node A* every other tick forever.
## Now: cached A* path to the chosen exit, then nearest exit on each
## other side, then a cached failure with exponential backoff
## (15/30/60/120 ticks) invalidated immediately by path_revision
## changes (door opened, wall dug, bridge lowered...).
func _step_leaving(c: Dictionary, cx: int, cy: int, cz: int) -> void:
	if world.is_edge_tile(cx, cy):
		_depart_creature_at_edge(c)
		return
	c["move_cd"] = 1
	var path: Array = c.get("path", [])
	if not path.is_empty():
		var nxt: Array = path[0]
		if world.is_passable(int(nxt[0]), int(nxt[1]), int(nxt[2]), buildings_by_id):
			path.pop_front()
			c["path"] = path
			_set_creature_pos(c, int(nxt[0]), int(nxt[1]), int(nxt[2]))
			if world.is_edge_tile(int(c["x"]), int(c["y"])):
				_depart_creature_at_edge(c)
			return
		c["path"] = []
	# Failure cache: wait out the backoff unless the world changed.
	if tick < int(c.get("exit_retry_tick", 0)) \
			and int(c.get("exit_fail_rev", -1)) == world.path_revision:
		return
	var candidates: Array[Vector3i] = []
	var target: Array = c.get("exit_target", [])
	if target.size() >= 3:
		candidates.append(Vector3i(int(target[0]), int(target[1]), int(target[2])))
	var sides: Array = []
	for side in range(4):
		var e: Vector3i = _nearest_passable_edge_tile(side, cx, cy, cz)
		if e.x >= 0 and not candidates.has(e):
			sides.append([absi(e.x - cx) + absi(e.y - cy), side, e])
	sides.sort_custom(func(a, b): return int(a[0]) < int(b[0]) or (int(a[0]) == int(b[0]) and int(a[1]) < int(b[1])))
	for entry in sides:
		candidates.append(entry[2])
	if candidates.is_empty():
		var ex: Vector3i = _pick_passable_edge_tile(rng_creatures, cz)
		candidates.append(ex)
	for cand in candidates:
		var found: Array = find_path(cx, cy, cz, cand.x, cand.y, cand.z, false, 4096)
		repath_count += 1
		if found.is_empty():
			continue
		c["exit_target"] = [cand.x, cand.y, cand.z]
		c["exit_fail_count"] = 0
		c["exit_retry_tick"] = 0
		c["path_rev"] = world.path_revision
		var step: Array = found.pop_front()
		c["path"] = found
		_set_creature_pos(c, int(step[0]), int(step[1]), int(step[2]))
		if world.is_edge_tile(int(c["x"]), int(c["y"])):
			_depart_creature_at_edge(c)
		return
	var fails: int = int(c.get("exit_fail_count", 0)) + 1
	c["exit_fail_count"] = fails
	c["exit_fail_rev"] = world.path_revision
	c["exit_retry_tick"] = tick + mini(120, 15 << mini(fails - 1, 3))
	c["path"] = []


func _has_revealed_passable_neighbor(x: int, y: int, z: int) -> bool:
	for d in DIRS_4:
		var nx: int = x + d.x
		var ny: int = y + d.y
		if world.is_passable(nx, ny, z, buildings_by_id, true):
			return true
	return false


## M1 Lane 3 drink real job (PARTIAL, FULL 0). Genuine
## 0.47.05 DFHack measured 2026-12-23: consider band
## 20000 idle roll, hard decide exactly 22000, alcohol
## job Drink2, consume completion_timer 500 ticks with
## thirst -100 and stomach +100 every 50 ticks, then
## thirst -50000 floor 0, stomach +50000, DrinkAlcohol
## focus set 400, ANNOYANCE/DrinkWithoutCup strength
## 12 severity 0, 1 stack unit consumed. Water job
## Drink only from thirst ~37500 with no alcohol:
## thirst -200 per drink action until low, DISGUST/
## NastyWater strength 100, focus not reset. Death at
## thirst exactly 75000. DUE at
## thirst_counter >= THIRST_DECIDE (22000): ensure exactly
## 1 personal drink job per dwarf (dedupe by
## need_creature_id), stamped via queue_job/JobIdentity.
## SEEK a real drink item, stockpile then wagon then still
## then loose, nearest reachable first; WAIT ladder rungs
## 25000/50000/60000/75000 stamp urgency + thirst thought
## while no source is claimable. CLAIM is atomic via
## item claimed_by_job_id. PATH via find_path adjacent.
## CONSUME over DRINK_CONSUME_REQUIRED ticks (500,
## thirst -100 every 50): quantity-1 exactly once,
## thirst clamp -NEED_RESET, DrinkAlcohol focus SET
## 400, DrinkWithoutCup thought, thirst thoughts cleared,
## job tombstoned. Priority: a busy dwarf keeps its job
## below 35000; at 35000 drink preempts (work released
## back to the pool, not cancelled). The job only takes
## the dwarf once a source is claimed: with nothing
## claimable it stays unassigned in WAIT (ladder thoughts
## still stamp) and the dwarf keeps doing ordinary work.
## No drink item reachable and thirst >=
## WATER_THIRST_AT: drink WATER (see
## _seek_water_source). thirst_counter >= THIRST_DEATH
## (75000) kills via trigger_dehydration_death.
## Genuine measured 2026-12-23 (drink-source-cup-stomach
## PASS 9/0): source order stockpile barrel > ground
## barrel > loose drink stack NOT chosen in 700 ticks
## (loose uncontained drink is not a source); goblet is
## fetched as part of the drink job and left at the
## drink site; stomach +100/50 ticks during consume,
## 50000 at completion from 0, decay -5/tick; busy Fish
## job kept at thirst 22000-22400, preempted the tick
## after thirst reached 35000, resumed after drinking;
## water action every 11 ticks, thirst -200, stomach
## +200 per action, end thirst 225. Wagon/still source
## rungs and cup thought suppression exactness remain
## unproven -- PARTIAL, FULL 0.
const DRINK_WAIT_LADDER: Array[int] = [25000, 50000, 60000, 75000]
const DRINK_CONSIDER_AT := 20000
const DRINK_PREEMPT_THIRST := 35000
const DRINK_CONSUME_REQUIRED := 500
const WATER_THIRST_AT := 37500
const DRINK_SEEK_RETRY_TICKS := 50
## Water fallback, all UNPINNED: DF 0.47.05 dwarves with
## no reachable alcohol drink water, from a water source
## zone first, else any reachable water, and get an
## unhappy water-drinking thought. OSDF zones hold no map
## tiles (add_zone records extent only), so only the
## reachable-water rung is modelled: nearest revealed,
## unforbidden tile with water depth >= WATER_DRINK_MIN_DEPTH
## inside a WATER_SEEK_RADIUS box, z +/- 1, at most
## WATER_SEEK_PATH_TRIES path checks (perf bound).
const WATER_DRINK_MIN_DEPTH := 1 # UNPINNED
const WATER_SEEK_RADIUS := 48 # UNPINNED
const WATER_SEEK_PATH_TRIES := 8 # UNPINNED
const WATER_THOUGHT := "NastyWater" # genuine DISGUST thought
const WATER_CHUNK := 200 # thirst per drink action, genuine
const WATER_ACTION_TICKS := 11 # genuine measured 2026-12-23
const WATER_DONE_AT := 400 # genuine end thirst 225/216-284
const STOMACH_DECAY_PER_TICK := 5 # genuine measured 2026-12-23

func _drink_quantity(it: Dictionary) -> int:
	return int(it.get("quantity", it.get("stack_count", 1)))

func _recount_drink_resource() -> void:
	var total := 0
	for it in items:
		if str(it.get("kind", "")) == "drink":
			total += _drink_quantity(it)
	resources["drink"] = total

func _find_drink_job(cid: int) -> Dictionary:
	for j in jobs:
		if str(j.get("type", "")) == "drink" \
				and int(j.get("need_creature_id", 0)) == cid \
				and not bool(j.get("done", false)):
			return j
	return {}

func _drink_source_kind(it: Dictionary) -> String:
	var ix := int(it["x"])
	var iy := int(it["y"])
	var iz := int(it["z"])
	if _pile_id_at(ix, iy, iz) > 0 or (world.in_bounds(ix, iy, iz) \
			and world.stockpile[world.idx(ix, iy, iz)] == SimWorld.S_FOOD):
		return "stockpile"
	if bool(it.get("in_wagon", false)):
		return "wagon"
	for b in buildings:
		var bx := int(b.get("x", -999))
		var by := int(b.get("y", -999))
		if int(b.get("z", -999)) != iz \
				or ix < bx or ix > bx + 2 or iy < by or iy > by + 2:
			continue
		if str(b.get("kind", "")) == "embark_wagon":
			return "wagon"
		if str(b.get("workshop_type", "")) == "still":
			return "still"
	return "loose"

## Claim exactly 1 unit for a need job. A multi-unit stack is
## split: the claimed unit becomes its own item and the rest of
## the stack stays available, so one job's claim on a 60-stack
## cannot starve every other dwarf (observed: 5 dwarves waiting
## 6000 ticks beside food=60/drink=48). Totals are conserved:
## stack quantity drops by 1, split unit carries quantity 1,
## consume destroys exactly that unit.
func _claim_need_unit(best: Dictionary, job: Dictionary) -> Dictionary:
	if _drink_quantity(best) <= 1:
		best["claimed_by_job_id"] = int(job["id"])
		return best
	var qty: int = _drink_quantity(best) - 1
	best["quantity"] = qty
	if best.has("stack_count"):
		best["stack_count"] = qty
	var unit: Dictionary = best.duplicate(true)
	unit["id"] = next_item_id
	next_item_id += 1
	unit["quantity"] = 1
	if unit.has("stack_count"):
		unit["stack_count"] = 1
	unit["claimed_by_job_id"] = int(job["id"])
	unit["container_id"] = 0 # remainder stays in the barrel
	items.append(unit)
	items_by_id[int(unit["id"])] = unit
	return unit

func _seek_drink_source(c: Dictionary, job: Dictionary) -> bool:
	var rank := {"stockpile": 0, "wagon": 1, "still": 2, "loose": 3}
	var best: Dictionary = {}
	var best_key := 999999999
	for it in items:
		if str(it.get("kind", "")) != "drink" \
				or _drink_quantity(it) <= 0 \
				or (int(it.get("container_id", 0)) == 0 \
					and not bool(it.get("in_wagon", false)) \
					and _drink_source_kind(it) == "loose") \
				or int(it.get("carried_by", 0)) != 0 \
				or bool(it.get("forbidden", false)) \
				or (int(it.get("claimed_by_job_id", 0)) not in [0, int(job["id"])] \
					and _drink_quantity(it) <= 1):
			continue
		var ix := int(it["x"])
		var iy := int(it["y"])
		var iz := int(it["z"])
		if not world.is_revealed(ix, iy, iz) or is_forbidden_area(ix, iy, iz):
			continue
		var dist: int = abs(ix - int(c["x"])) + abs(iy - int(c["y"])) \
			+ abs(iz - int(c["z"])) * 12
		var key: int = int(rank[_drink_source_kind(it)]) * 1000000 + dist
		if key >= best_key:
			continue
		# 8192-node budget: the 260 default rejects reachable
		# sources 15+ tiles away through terrain, leaving need
		# jobs waiting forever beside stocked camp (soak probe).
		if dist > 1 and find_path(int(c["x"]), int(c["y"]), int(c["z"]), \
				ix, iy, iz, true, 1024).is_empty():
			continue
		best = it
		best_key = key
	if best.is_empty():
		return false
	best = _claim_need_unit(best, job)
	job["item_id"] = int(best["id"])
	job["claimed_item_id"] = int(best["id"])
	job["item_name"] = str(best.get("name", "drink"))
	job["source_kind"] = _drink_source_kind(best)
	job["x"] = int(best["x"])
	job["y"] = int(best["y"])
	job["z"] = int(best["z"])
	job["phase"] = "seek"
	_seek_drink_cup(c, job)
	return true

## Genuine measured 2026-12-23: a goblet/mug is fetched
## as part of the drink job (job item, in_job) and left
## at the drink site. Claim nearest unclaimed cup.
func _seek_drink_cup(c: Dictionary, job: Dictionary) -> void:
	if int(job.get("cup_item_id", 0)) > 0:
		return
	var best: Dictionary = {}
	var best_dist := 999999
	for it in items:
		var k := str(it.get("kind", ""))
		if k not in ["goblet", "mug"] \
				or bool(it.get("forbidden", false)) \
				or int(it.get("carried_by", 0)) != 0 \
				or int(it.get("claimed_by_job_id", 0)) not in [0, int(job["id"])]:
			continue
		var dist: int = abs(int(it["x"]) - int(c["x"])) \
			+ abs(int(it["y"]) - int(c["y"])) \
			+ abs(int(it["z"]) - int(c["z"])) * 12
		if dist < best_dist:
			best = it
			best_dist = dist
	if not best.is_empty():
		best["claimed_by_job_id"] = int(job["id"])
		job["cup_item_id"] = int(best["id"])
		job["cup_fetched"] = false

func _release_drink_claim(job: Dictionary) -> void:
	var cup_id := int(job.get("cup_item_id", 0))
	if cup_id > 0:
		var cup := get_item_by_id(cup_id)
		if not cup.is_empty() \
				and int(cup.get("claimed_by_job_id", 0)) == int(job["id"]):
			cup["claimed_by_job_id"] = 0
			cup["carried_by"] = 0
		job["cup_item_id"] = 0
		job["cup_fetched"] = false
	var iid := int(job.get("claimed_item_id", 0))
	if iid > 0:
		var it := get_item_by_id(iid)
		if not it.is_empty() and int(it.get("claimed_by_job_id", 0)) == int(job["id"]):
			it["claimed_by_job_id"] = 0
	job["claimed_item_id"] = 0
	job["item_id"] = 0
	job["progress"] = 0
	job["source_kind"] = ""

func _drink_job_has_source(job: Dictionary) -> bool:
	return int(job.get("claimed_item_id", 0)) > 0 \
		or str(job.get("source_kind", "")) == "water"

## Hand a need job back to WAIT without holding the dwarf:
## the dwarf is freed for ordinary work.
func _unassign_need_job(c: Dictionary, job: Dictionary) -> void:
	if int(job.get("assigned_id", 0)) == int(c["id"]):
		job["assigned_id"] = 0
	if int(c.get("job_id", 0)) == int(job["id"]):
		c["job_id"] = 0
		c["state"] = "Idle"
		c["path"] = []

func _water_drinkable_at(x: int, y: int, z: int) -> bool:
	if not world.in_bounds(x, y, z):
		return false
	var i := world.idx(x, y, z)
	return world.fluid_type[i] == SimWorld.F_WATER \
		and int(world.fluid_depth[i]) >= WATER_DRINK_MIN_DEPTH \
		and world.is_revealed(x, y, z) and not is_forbidden_area(x, y, z)

func _seek_water_source(c: Dictionary, job: Dictionary) -> bool:
	var cx := int(c["x"])
	var cy := int(c["y"])
	var cz := int(c["z"])
	var cands: Array = [] # [dist, x, y, z], nearest WATER_SEEK_PATH_TRIES
	for z in range(maxi(0, cz - 1), mini(world.depth, cz + 2)):
		for y in range(maxi(0, cy - WATER_SEEK_RADIUS), mini(world.height, cy + WATER_SEEK_RADIUS + 1)):
			for x in range(maxi(0, cx - WATER_SEEK_RADIUS), mini(world.width, cx + WATER_SEEK_RADIUS + 1)):
				var i := world.idx(x, y, z)
				if world.fluid_type[i] != SimWorld.F_WATER \
						or int(world.fluid_depth[i]) < WATER_DRINK_MIN_DEPTH:
					continue
				var dist: int = abs(x - cx) + abs(y - cy) + abs(z - cz) * 12
				if cands.size() >= WATER_SEEK_PATH_TRIES \
						and dist >= int(cands[cands.size() - 1][0]):
					continue
				if not world.is_revealed(x, y, z) or is_forbidden_area(x, y, z):
					continue
				var at := cands.size()
				while at > 0 and int(cands[at - 1][0]) > dist:
					at -= 1
				cands.insert(at, [dist, x, y, z])
				if cands.size() > WATER_SEEK_PATH_TRIES:
					cands.pop_back()
	for cand in cands:
		var wx := int(cand[1])
		var wy := int(cand[2])
		var wz := int(cand[3])
		if int(cand[0]) > 1 and find_path(cx, cy, cz, wx, wy, wz, true).is_empty():
			continue
		job["source_kind"] = "water"
		job["item_name"] = "water"
		job["x"] = wx
		job["y"] = wy
		job["z"] = wz
		job["phase"] = "seek"
		return true
	return false

func _finish_drink_job(c: Dictionary, job: Dictionary, outcome: String) -> void:
	_release_drink_claim(job)
	job["done"] = true
	job_tombstones = JobIdentityOwner.tombstone(job_tombstones, job, outcome)
	jobs.erase(job)
	if int(c.get("job_id", 0)) == int(job["id"]):
		c["job_id"] = 0
	c["path"] = []

func _ensure_drink_job(c: Dictionary) -> Dictionary:
	var cid := int(c["id"])
	if not _find_nearby_hostile(c, 10).is_empty():
		return {}
	var job := _find_drink_job(cid)
	if job.is_empty():
		job = queue_job("drink", int(c["x"]), int(c["y"]), int(c["z"]), {
			"need_creature_id": cid,
			"phase": "wait",
			"priority": 1,
			"required": DRINK_CONSUME_REQUIRED,
			"source": "need",
		})
		if job.is_empty():
			return {}
		_recount_drink_resource()
	if not _drink_job_has_source(job) \
			and tick >= int(job.get("retry_after_tick", 0)):
		if not _seek_drink_source(c, job) \
				and not (int(c["thirst_counter"]) >= WATER_THIRST_AT \
					and _seek_water_source(c, job)):
			job["phase"] = "wait"
			job["retry_after_tick"] = tick + DRINK_SEEK_RETRY_TICKS
			var rung := 0
			for r in DRINK_WAIT_LADDER:
				if int(c["thirst_counter"]) >= r:
					rung = r
			if rung > int(job.get("wait_rung", 0)):
				job["wait_rung"] = rung
				# Thought/stress: _step_need_stress_thoughts episode.
	# Nothing claimable: the job waits unassigned and the
	# dwarf keeps ordinary work (no "Drink: waiting" lock).
	if not _drink_job_has_source(job):
		_unassign_need_job(c, job)
		return job
	# Assign to the thirsty dwarf: immediately when free,
	# preempting current work only at DRINK_PREEMPT_THIRST.
	if int(job.get("assigned_id", 0)) != cid:
		var cur_jid := int(c.get("job_id", 0))
		if cur_jid == 0 or cur_jid == int(job["id"]):
			job["assigned_id"] = cid
			c["job_id"] = int(job["id"])
			c["state"] = "Drink"
			c["path"] = []
		elif int(c["thirst_counter"]) >= DRINK_PREEMPT_THIRST:
			var cur := _find_job(cur_jid)
			if not cur.is_empty() and int(cur.get("assigned_id", 0)) == cid:
				cur["assigned_id"] = 0
			# progress preserved: genuine Fish job resumed
			# after drinking (measured 2026-12-23)
			job["assigned_id"] = cid
			c["job_id"] = int(job["id"])
			c["state"] = "Drink"
			c["path"] = []
	return job

func _creature_step_drink(c: Dictionary, job: Dictionary) -> void:
	c["move_cd"] = 2
	if not _find_nearby_hostile(c, 10).is_empty():
		_finish_drink_job(c, job, "interrupted")
		c["state"] = "Fleeing"
		c["move_cd"] = 1
		return
	if str(job.get("source_kind", "")) == "water":
		_creature_step_drink_water(c, job)
		return
	var iid := int(job.get("claimed_item_id", 0))
	if iid == 0:
		_unassign_need_job(c, job)
		return
	var it := get_item_by_id(iid)
	if it.is_empty() or _drink_quantity(it) <= 0 \
			or bool(it.get("forbidden", false)) \
			or int(it.get("claimed_by_job_id", 0)) != int(job["id"]):
		_release_drink_claim(job)
		job["phase"] = "wait"
		job["retry_after_tick"] = tick + DRINK_SEEK_RETRY_TICKS
		_unassign_need_job(c, job)
		_recount_drink_resource()
		return
	job["x"] = int(it["x"])
	job["y"] = int(it["y"])
	job["z"] = int(it["z"])
	var cup_id := int(job.get("cup_item_id", 0))
	if cup_id > 0 and not bool(job.get("cup_fetched", false)):
		var cup := get_item_by_id(cup_id)
		if cup.is_empty() or bool(cup.get("forbidden", false)):
			job["cup_item_id"] = 0
		else:
			var cup_adj: bool = int(c["z"]) == int(cup["z"]) \
				and abs(int(cup["x"]) - int(c["x"])) \
					+ abs(int(cup["y"]) - int(c["y"])) <= 1
			if not cup_adj:
				job["phase"] = "seek_cup"
				c["state"] = "Drink"
				_follow_path_toward(c, int(cup["x"]),
					int(cup["y"]), int(cup["z"]), true)
				return
			cup["carried_by"] = int(c["id"])
			job["cup_fetched"] = true
	if cup_id > 0 and bool(job.get("cup_fetched", false)):
		var held_cup := get_item_by_id(cup_id)
		if not held_cup.is_empty():
			held_cup["x"] = int(c["x"])
			held_cup["y"] = int(c["y"])
			held_cup["z"] = int(c["z"])
	var adjacent: bool = int(c["z"]) == int(it["z"]) \
		and abs(int(it["x"]) - int(c["x"])) + abs(int(it["y"]) - int(c["y"])) <= 1
	if not adjacent:
		job["phase"] = "seek"
		c["state"] = "Drink"
		_follow_path_toward(c, int(it["x"]), int(it["y"]), int(it["z"]), true)
		return
	job["phase"] = "consume"
	c["state"] = "Drink"
	c["move_cd"] = 0 # consume progress is tick-exact (500)
	job["progress"] = int(job.get("progress", 0)) + 1
	if int(job["progress"]) % 50 == 0:
		c["thirst_counter"] = maxi(0,
			int(c["thirst_counter"]) - 100)
		c["stomach_content"] = int(c.get("stomach_content", 0)) + 100
	if int(job["progress"]) < int(job.get("required", DRINK_CONSUME_REQUIRED)):
		return
	# Consume exactly 1 unit, exactly once: the job is
	# tombstoned and removed below, so it cannot refire.
	var qty := _drink_quantity(it) - 1
	it["quantity"] = qty
	if it.has("stack_count"):
		it["stack_count"] = qty
	if qty <= 0:
		var container_id: int = int(it.get("container_id", 0))
		destroy_item(iid)
		if container_id > 0:
			var barrel: Dictionary = get_item_by_id(container_id)
			if not barrel.is_empty():
				barrel["filled"] = false
				barrel["contained_drink_id"] = 0
	c["thirst_counter"] = maxi(0, int(c["thirst_counter"]) - R7Owner.NEED_RESET)
	c["stomach_content"] = int(c.get("stomach_content", 0)) + 50000
	satisfy_need(c, "DrinkAlcohol")
	if c.get("emotions") is Array:
		var kept: Array = []
		for e in c["emotions"]:
			if not ("thirst" in str(e.get("thought", "")).to_lower()):
				kept.append(e)
		c["emotions"] = kept
	# Genuine: ANNOYANCE/DrinkWithoutCup str12 sev0 when
	# drinking without a cup; a fetched goblet/mug is
	# left at the drink site (measured 2026-12-23).
	if int(job.get("cup_item_id", 0)) > 0 \
			and bool(job.get("cup_fetched", false)):
		var cup := get_item_by_id(int(job["cup_item_id"]))
		if not cup.is_empty():
			cup["carried_by"] = 0
			cup["claimed_by_job_id"] = 0
			cup["x"] = int(c["x"])
			cup["y"] = int(c["y"])
			cup["z"] = int(c["z"])
		job["cup_item_id"] = 0
		job["cup_fetched"] = false
	else:
		add_thought(c, "ANNOYANCE", "DrinkWithoutCup", 12, 0)
	_finish_drink_job(c, job, "completed")
	c["state"] = "Idle"
	_recount_drink_resource()

## Water fallback leg: path adjacent to the water tile,
## then thirst -200 per drink action (genuine measured
## 2026-12-23) until thirst <= WATER_DONE_AT, DISGUST/
## NastyWater strength 100 severity 0. DrinkAlcohol
## focus is NOT satisfied and NOT reset.
func _creature_step_drink_water(c: Dictionary, job: Dictionary) -> void:
	var wx := int(job["x"])
	var wy := int(job["y"])
	var wz := int(job["z"])
	if not _water_drinkable_at(wx, wy, wz):
		_release_drink_claim(job)
		job["phase"] = "wait"
		job["retry_after_tick"] = tick + DRINK_SEEK_RETRY_TICKS
		_unassign_need_job(c, job)
		return
	var adjacent: bool = int(c["z"]) == wz \
		and abs(wx - int(c["x"])) + abs(wy - int(c["y"])) <= 1
	if not adjacent:
		job["phase"] = "seek"
		c["state"] = "Drink"
		_follow_path_toward(c, wx, wy, wz, true)
		return
	job["phase"] = "consume"
	c["state"] = "Drink"
	c["move_cd"] = 0 # water actions are tick-counted
	job["progress"] = int(job.get("progress", 0)) + 1
	if int(job["progress"]) % WATER_ACTION_TICKS != 0:
		return
	c["thirst_counter"] = maxi(0,
		int(c["thirst_counter"]) - WATER_CHUNK)
	c["stomach_content"] = int(c.get("stomach_content", 0)) + 200
	if int(c["thirst_counter"]) > WATER_DONE_AT:
		return
	if c.get("emotions") is Array:
		var kept: Array = []
		for e in c["emotions"]:
			if not ("thirst" in str(e.get("thought", "")).to_lower()):
				kept.append(e)
		c["emotions"] = kept
	add_thought(c, "DISGUST", WATER_THOUGHT, 100, 0)
	_finish_drink_job(c, job, "completed")
	c["state"] = "Idle"

## thirst_counter >= R7 THIRST_DEATH (75000): the citizen
## dies of thirst (DEATH_DEHYDRATION). The personal drink
## job is closed first so no claim is left behind.
## Hunger death is not wired: no starvation threshold is
## pinned (R14 starvation_override_threshold_known false).
func _check_dehydration(c: Dictionary) -> bool:
	if not is_citizen_hint(c) \
			or int(c.get("thirst_counter", 0)) < R7Owner.THIRST_DEATH:
		return false
	var dj := _find_drink_job(int(c["id"]))
	if not dj.is_empty():
		_finish_drink_job(c, dj, "interrupted")
	trigger_dehydration_death(c)
	return true


## M1 Lane 6 crop growth (PARTIAL, FULL 0). One owner: the farm
## plot building record holds crop_species, seasonal_crops and a
## crop_tiles array (1 record per tile: dx, dy, planted, species,
## grow_counter, growdur_ticks, planted_tick, mature). Planting
## jobs claim 1 real seed item atomically (claimed_by_job_id) and
## consume it exactly once on completion; grow_counter increments
## once per simulation tick; maturity at the shipped GROWDUR pin
## (plump helmet 300 x 100 = 30000 ticks, plant_standard.txt);
## harvest jobs create real plump helmet + seed items (interim
## yield 1 + 1 per tile) and the tile replants. Unproven/PARTIAL:
## genuine yield and seed return, soil/light/season validity,
## growth-stage glyphs, seasonal assignment UI (default plump
## helmet all-season), seed fetch path (claim is atomic but the
## dwarf does not carry the seed to the tile yet).
const CROP_GROWDUR_TOKENS := {"plump_helmet": 300}
const GROWDUR_TICKS_PER_UNIT := 100

func crop_growdur_ticks(species: String) -> int:
	return int(CROP_GROWDUR_TOKENS.get(species, 0)) * GROWDUR_TICKS_PER_UNIT

func _seed_species_for_name(item_name: String) -> String:
	var low := item_name.to_lower()
	if "plump helmet" in low:
		return "plump_helmet"
	return ""

func _seed_species(it: Dictionary) -> String:
	var sp := str(it.get("plant_species", ""))
	if sp != "":
		return sp
	return _seed_species_for_name(str(it.get("name", "")))

## Old saves / acceptance spawns: farm plots gain the crop record
## shape with defaults; no planted crop is invented.
func normalize_farm_plots() -> void:
	for b in buildings:
		if str(b.get("kind", "")) != "farm_plot":
			continue
		b["building_type"] = "FarmPlot"
		if not b.has("crop_species"):
			b["crop_species"] = ""
		if not b.get("seasonal_crops") is Array:
			var cs := str(b.get("crop_species", ""))
			b["seasonal_crops"] = [cs, cs, cs, cs]
		var bw: int = clampi(int(b.get("w", 1)), 1, 10)
		var bh: int = clampi(int(b.get("h", 1)), 1, 10)
		b["w"] = bw
		b["h"] = bh
		var old_tiles: Array = b.get("crop_tiles", []) if b.get("crop_tiles") is Array else []
		var tiles: Array = []
		for dy in bh:
			for dx in bw:
				var idx_t: int = dy * bw + dx
				var t: Dictionary = {}
				if idx_t < old_tiles.size() and old_tiles[idx_t] is Dictionary:
					t = old_tiles[idx_t] as Dictionary
				t["dx"] = dx
				t["dy"] = dy
				if not t.has("planted"):
					t["planted"] = false
				if not t.has("species"):
					t["species"] = ""
				if not t.has("grow_counter"):
					t["grow_counter"] = 0
				if not t.has("growdur_ticks"):
					t["growdur_ticks"] = crop_growdur_ticks(str(t["species"]))
				if not t.has("planted_tick"):
					t["planted_tick"] = 0
				if not t.has("mature"):
					t["mature"] = bool(t["planted"]) and int(t["growdur_ticks"]) > 0 \
						and int(t["grow_counter"]) >= int(t["growdur_ticks"])
				tiles.append(t)
		b["crop_tiles"] = tiles

func _farm_job_exists(jtype: String, tx: int, ty: int, tz: int) -> bool:
	for j in jobs:
		if not bool(j.get("done", false)) and str(j.get("type", "")) == jtype \
				and int(j.get("x", -1)) == tx and int(j.get("y", -1)) == ty \
				and int(j.get("z", -1)) == tz:
			return true
	return false

## Queue planting/harvest jobs for 1 plot. Planting only queues
## when an unclaimed, unforbidden seed of the assigned species
## exists, and claims it atomically so 2 jobs never share a seed.
func _ensure_farm_jobs(b: Dictionary) -> void:
	if b.is_empty() or str(b.get("kind", "")) != "farm_plot":
		return
	var species := str(b.get("crop_species", ""))
	var bx: int = int(b.get("x", 0))
	var by: int = int(b.get("y", 0))
	var bz: int = int(b.get("z", world.surface_z))
	var tiles: Array = b.get("crop_tiles", [])
	for idx_t in tiles.size():
		var t: Dictionary = tiles[idx_t]
		var tx: int = bx + int(t.get("dx", 0))
		var ty: int = by + int(t.get("dy", 0))
		if bool(t.get("planted", false)) and bool(t.get("mature", false)):
			if not _farm_job_exists("harvest_crop", tx, ty, bz):
				queue_job("harvest_crop", tx, ty, bz,
					{"building_id": int(b["id"]), "tile_index": idx_t,
						"crop_species": str(t.get("species", species))})
		elif not bool(t.get("planted", false)) and species != "" \
				and crop_growdur_ticks(species) > 0:
			if _farm_job_exists("plant_seeds", tx, ty, bz):
				continue
			var seed: Dictionary = {}
			for it in items:
				if str(it.get("kind", "")) == "seeds" \
						and _seed_species(it) == species \
						and int(it.get("carried_by", 0)) == 0 \
						and not bool(it.get("forbidden", false)) \
						and int(it.get("claimed_by_job_id", 0)) == 0:
					seed = it
					break
			if seed.is_empty():
				continue
			var job := queue_job("plant_seeds", tx, ty, bz,
				{"building_id": int(b["id"]), "tile_index": idx_t,
					"crop_species": species,
					"item_name": str(seed.get("name", "seeds"))})
			if job.is_empty():
				continue
			seed["claimed_by_job_id"] = int(job["id"])
			job["claimed_item_id"] = int(seed["id"])

func _farm_tile_for_job(job: Dictionary) -> Array:
	var b := get_building_by_id(int(job.get("building_id", 0)))
	if b.is_empty() or str(b.get("kind", "")) != "farm_plot":
		return []
	var tiles: Array = b.get("crop_tiles", [])
	var idx_t: int = int(job.get("tile_index", -1))
	if idx_t < 0 or idx_t >= tiles.size():
		return []
	return [b, tiles[idx_t]]

func _complete_plant_job(c: Dictionary, job: Dictionary) -> void:
	var bt := _farm_tile_for_job(job)
	if bt.is_empty():
		return
	var b: Dictionary = bt[0]
	var t: Dictionary = bt[1]
	if bool(t.get("planted", false)):
		return
	var species := str(job.get("crop_species", b.get("crop_species", "")))
	var seed := get_item_by_id(int(job.get("claimed_item_id", 0)))
	if seed.is_empty() or _seed_species(seed) != species:
		seed = {}
		for it in items:
			if str(it.get("kind", "")) == "seeds" and _seed_species(it) == species \
					and int(it.get("claimed_by_job_id", 0)) in [0, int(job["id"])] \
					and not bool(it.get("forbidden", false)):
				seed = it
				break
	if seed.is_empty():
		return # no seed: tile stays empty, periodic ensure retries
	lose_item(int(seed["id"])) # consumed exactly once
	t["planted"] = true
	t["species"] = species
	t["grow_counter"] = 0
	t["growdur_ticks"] = crop_growdur_ticks(species)
	t["planted_tick"] = tick
	t["mature"] = false

func _complete_harvest_job(c: Dictionary, job: Dictionary) -> void:
	var bt := _farm_tile_for_job(job)
	if bt.is_empty():
		return
	var b: Dictionary = bt[0]
	var t: Dictionary = bt[1]
	if not bool(t.get("planted", false)) or not bool(t.get("mature", false)):
		return
	var species := str(t.get("species", "plump_helmet"))
	var tx: int = int(job["x"])
	var ty: int = int(job["y"])
	var tz: int = int(job["z"])
	# Interim yield 1 helmet + 1 spawn per tile (PARTIAL).
	spawn_item("food", "plump helmet", SimWorld.M_SOIL, tx, ty, tz,
		{"plant_species": species})
	spawn_item("seeds", "plump helmet spawn", SimWorld.M_SOIL, tx, ty, tz,
		{"plant_species": species})
	resources["food"] = int(resources.get("food", 0)) + 1
	t["planted"] = false
	t["species"] = ""
	t["grow_counter"] = 0
	t["growdur_ticks"] = 0
	t["planted_tick"] = 0
	t["mature"] = false
	_ensure_farm_jobs(b) # replant from returned seed

## Per-tick crop growth. Only farm plot tiles are scanned, so the
## hot path stays O(plots x tiles), never O(map).
func _step_farm_crops() -> void:
	for b in buildings:
		if str(b.get("kind", "")) != "farm_plot":
			continue
		var tiles: Array = b.get("crop_tiles", [])
		var newly_mature := false
		for t in tiles:
			if bool(t.get("planted", false)) and not bool(t.get("mature", false)):
				t["grow_counter"] = int(t.get("grow_counter", 0)) + 1
				if int(t["grow_counter"]) >= int(t.get("growdur_ticks", 0)) \
						and int(t.get("growdur_ticks", 0)) > 0:
					t["mature"] = true
					newly_mature = true
		if newly_mature or tick % 50 == 0:
			_ensure_farm_jobs(b)
## M1 Lane 3 eat + sleep real jobs (PARTIAL, FULL 0),
## mirroring the drink job. Eat DUE at hunger_counter >=
## HUNGER_DECIDE (45000): 1 personal eat job per dwarf,
## SEEK real food (prepared meal before raw plump/food/
## meat; stockpile then wagon then kitchen then loose),
## WAIT ladder 50000/60000/75000 stamps hungry thought +
## stress_pending while no source claimable, atomic
## claimed_by_job_id, PATH adjacent, CONSUME quantity-1
## exactly once, hunger -NEED_RESET, EatGoodMeal focus
## SET 400, hungry thoughts cleared, tombstone.
## resources["food"] is a derived total of real food
## items, never decremented abstractly. Sleep DUE at
## drowsiness_counter >= DROWSINESS_DECIDE (54000): 1
## personal sleep job, SEEK an unclaimed reachable bed
## (own bed first), claim it, PATH adjacent, REST drains
## SLEEP_DRAIN (19) per tick until 0, then tombstone and
## release the bed. No bed claimable: sleep on the ground
## where the dwarf stands, with a no-bedroom thought +
## stress_pending, still draining. Priority: need jobs
## assign immediately when free, preempt ordinary work
## only at EAT_PREEMPT_HUNGER / SLEEP_PREEMPT_DROWSINESS,
## and never preempt another need job. Genuine duration,
## source order, ladder and thought/stress exactness
## unproven.
const EAT_WAIT_LADDER: Array[int] = [50000, 60000, 75000]
const EAT_PREEMPT_HUNGER := 60000
const EAT_CONSUME_REQUIRED := 10
const SLEEP_PREEMPT_DROWSINESS := 65000
const NEED_SEEK_RETRY_TICKS := 50
const FOOD_KINDS: Array[String] = ["food", "prepared_meal", "meal", "plump_helmet", "meat"]

func _find_need_job(jtype: String, cid: int) -> Dictionary:
	for j in jobs:
		if str(j.get("type", "")) == jtype \
				and int(j.get("need_creature_id", 0)) == cid \
				and not bool(j.get("done", false)):
			return j
	return {}

func _recount_food_resource() -> void:
	var total := 0
	for it in items:
		if str(it.get("kind", "")) in FOOD_KINDS:
			total += _drink_quantity(it)
	resources["food"] = total

func _release_need_claim(job: Dictionary) -> void:
	var iid := int(job.get("claimed_item_id", 0))
	if iid > 0:
		var it := get_item_by_id(iid)
		if not it.is_empty() and int(it.get("claimed_by_job_id", 0)) == int(job["id"]):
			it["claimed_by_job_id"] = 0
	var bid := int(job.get("building_id", 0))
	if bid > 0:
		var b := get_building_by_id(bid)
		if not b.is_empty() and int(b.get("claimed_by_job_id", 0)) == int(job["id"]):
			b["claimed_by_job_id"] = 0
	job["claimed_item_id"] = 0
	job["item_id"] = 0
	job["building_id"] = 0
	job["progress"] = 0

func _finish_need_job(c: Dictionary, job: Dictionary, outcome: String) -> void:
	_release_need_claim(job)
	job["done"] = true
	job_tombstones = JobIdentityOwner.tombstone(job_tombstones, job, outcome)
	jobs.erase(job)
	if int(c.get("job_id", 0)) == int(job["id"]):
		c["job_id"] = 0
	c["path"] = []

func _assign_need_job(c: Dictionary, job: Dictionary, counter: int, preempt_at: int, state_name: String) -> bool:
	var cid := int(c["id"])
	if int(job.get("assigned_id", 0)) == cid and int(c.get("job_id", 0)) == int(job["id"]):
		return true
	var cur_jid := int(c.get("job_id", 0))
	if cur_jid == 0 or cur_jid == int(job["id"]):
		job["assigned_id"] = cid
		c["job_id"] = int(job["id"])
		c["state"] = state_name
		c["path"] = []
		return true
	var cur := _find_job(cur_jid)
	if str(cur.get("type", "")) in ["drink", "eat", "sleep"]:
		return false
	if counter >= preempt_at:
		if not cur.is_empty() and int(cur.get("assigned_id", 0)) == cid:
			cur["assigned_id"] = 0
			cur["progress"] = 0
		job["assigned_id"] = cid
		c["job_id"] = int(job["id"])
		c["state"] = state_name
		c["path"] = []
		return true
	return false

func _food_source_kind(it: Dictionary) -> String:
	var ix := int(it["x"])
	var iy := int(it["y"])
	var iz := int(it["z"])
	if _pile_id_at(ix, iy, iz) > 0 or (world.in_bounds(ix, iy, iz) \
			and world.stockpile[world.idx(ix, iy, iz)] == SimWorld.S_FOOD):
		return "stockpile"
	if bool(it.get("in_wagon", false)):
		return "wagon"
	for b in buildings:
		var bx := int(b.get("x", -999))
		var by := int(b.get("y", -999))
		if int(b.get("z", -999)) != iz \
				or ix < bx or ix > bx + 2 or iy < by or iy > by + 2:
			continue
		if str(b.get("kind", "")) == "embark_wagon":
			return "wagon"
		if str(b.get("workshop_type", "")) == "kitchen":
			return "kitchen"
	return "loose"

func _seek_food_source(c: Dictionary, job: Dictionary) -> bool:
	var rank := {"stockpile": 0, "wagon": 1, "kitchen": 2, "loose": 3}
	var kind_rank := {"prepared_meal": 0, "meal": 0, "food": 1, "plump_helmet": 1, "meat": 2}
	var best: Dictionary = {}
	var best_key := 999999999
	for it in items:
		if str(it.get("kind", "")) not in FOOD_KINDS \
				or _drink_quantity(it) <= 0 \
				or int(it.get("carried_by", 0)) != 0 \
				or bool(it.get("forbidden", false)) \
				or (int(it.get("claimed_by_job_id", 0)) not in [0, int(job["id"])] \
					and _drink_quantity(it) <= 1):
			continue
		var ix := int(it["x"])
		var iy := int(it["y"])
		var iz := int(it["z"])
		if not world.is_revealed(ix, iy, iz) or is_forbidden_area(ix, iy, iz):
			continue
		var dist: int = abs(ix - int(c["x"])) + abs(iy - int(c["y"])) \
			+ abs(iz - int(c["z"])) * 12
		var key: int = int(rank[_food_source_kind(it)]) * 10000000 \
			+ int(kind_rank[str(it.get("kind", ""))]) * 1000000 + dist
		if key >= best_key:
			continue
		# 8192-node budget: the 260 default rejects reachable
		# sources 15+ tiles away through terrain, leaving need
		# jobs waiting forever beside stocked camp (soak probe).
		if dist > 1 and find_path(int(c["x"]), int(c["y"]), int(c["z"]), \
				ix, iy, iz, true, 1024).is_empty():
			continue
		best = it
		best_key = key
	if best.is_empty():
		return false
	best = _claim_need_unit(best, job)
	job["item_id"] = int(best["id"])
	job["claimed_item_id"] = int(best["id"])
	job["item_name"] = str(best.get("name", "food"))
	job["source_kind"] = _food_source_kind(best)
	job["x"] = int(best["x"])
	job["y"] = int(best["y"])
	job["z"] = int(best["z"])
	job["phase"] = "seek"
	return true

func _ensure_eat_job(c: Dictionary) -> Dictionary:
	var cid := int(c["id"])
	if not _find_nearby_hostile(c, 10).is_empty():
		return {}
	var job := _find_need_job("eat", cid)
	if job.is_empty():
		job = queue_job("eat", int(c["x"]), int(c["y"]), int(c["z"]), {
			"need_creature_id": cid,
			"phase": "wait",
			"priority": 1,
			"required": EAT_CONSUME_REQUIRED,
			"source": "need",
		})
		if job.is_empty():
			return {}
	_recount_food_resource()
	if int(job.get("claimed_item_id", 0)) == 0 \
			and tick >= int(job.get("retry_after_tick", 0)):
		if not _seek_food_source(c, job):
			job["phase"] = "wait"
			job["retry_after_tick"] = tick + NEED_SEEK_RETRY_TICKS
			var rung := 0
			for r in EAT_WAIT_LADDER:
				if int(c["hunger_counter"]) >= r:
					rung = r
			if rung > int(job.get("wait_rung", 0)):
				job["wait_rung"] = rung
				# Thought/stress: _step_need_stress_thoughts
				# episode, once per unmet need.
	# Only a claimed food item takes the dwarf; otherwise the
	# job waits unassigned and the dwarf keeps ordinary work.
	if int(job.get("claimed_item_id", 0)) > 0:
		_assign_need_job(c, job, int(c["hunger_counter"]), EAT_PREEMPT_HUNGER, "Eat")
	else:
		_unassign_need_job(c, job)
	return job

func _creature_step_eat(c: Dictionary, job: Dictionary) -> void:
	c["move_cd"] = 2
	if not _find_nearby_hostile(c, 10).is_empty():
		_finish_need_job(c, job, "interrupted")
		c["state"] = "Fleeing"
		c["move_cd"] = 1
		return
	var iid := int(job.get("claimed_item_id", 0))
	if iid == 0:
		_unassign_need_job(c, job)
		return
	var it := get_item_by_id(iid)
	if it.is_empty() or _drink_quantity(it) <= 0 \
			or bool(it.get("forbidden", false)) \
			or int(it.get("claimed_by_job_id", 0)) != int(job["id"]):
		_release_need_claim(job)
		job["phase"] = "wait"
		job["retry_after_tick"] = tick + NEED_SEEK_RETRY_TICKS
		_unassign_need_job(c, job)
		_recount_food_resource()
		return
	job["x"] = int(it["x"])
	job["y"] = int(it["y"])
	job["z"] = int(it["z"])
	var adjacent: bool = int(c["z"]) == int(it["z"]) \
		and abs(int(it["x"]) - int(c["x"])) + abs(int(it["y"]) - int(c["y"])) <= 1
	if not adjacent:
		job["phase"] = "seek"
		c["state"] = "Eat: seeking"
		_follow_path_toward(c, int(it["x"]), int(it["y"]), int(it["z"]), true)
		return
	job["phase"] = "consume"
	c["state"] = "Eat"
	job["progress"] = int(job.get("progress", 0)) + 1
	if int(job["progress"]) < int(job.get("required", EAT_CONSUME_REQUIRED)):
		return
	var qty := _drink_quantity(it) - 1
	it["quantity"] = qty
	if it.has("stack_count"):
		it["stack_count"] = qty
	if qty <= 0:
		destroy_item(iid)
	c["hunger_counter"] = maxi(0, int(c["hunger_counter"]) - R7Owner.NEED_RESET)
	satisfy_need(c, "EatGoodMeal")
	if c.get("emotions") is Array:
		var kept: Array = []
		for e in c["emotions"]:
			if not ("hungr" in str(e.get("thought", ""))):
				kept.append(e)
		c["emotions"] = kept
	_finish_need_job(c, job, "completed")
	c["state"] = "Idle"
	_recount_food_resource()

func _seek_bed(c: Dictionary, job: Dictionary) -> bool:
	var cid := int(c["id"])
	var best: Dictionary = {}
	var best_key := 999999999
	for b in buildings:
		if str(b.get("kind", "")) != "bed" \
				or int(b.get("claimed_by_job_id", 0)) not in [0, int(job["id"])]:
			continue
		var owner := int(b.get("owner_id", b.get("assigned_id", 0)))
		if owner != 0 and owner != cid:
			continue
		var bx := int(b["x"])
		var by := int(b["y"])
		var bz := int(b["z"])
		if not world.is_revealed(bx, by, bz) or is_forbidden_area(bx, by, bz):
			continue
		var dist: int = abs(bx - int(c["x"])) + abs(by - int(c["y"])) \
			+ abs(bz - int(c["z"])) * 12
		var key: int = (0 if owner == cid else 1000000) + dist
		if key >= best_key:
			continue
		if dist > 1 and find_path(int(c["x"]), int(c["y"]), int(c["z"]), \
				bx, by, bz, true).is_empty():
			continue
		best = b
		best_key = key
	if best.is_empty():
		return false
	best["claimed_by_job_id"] = int(job["id"])
	job["building_id"] = int(best["id"])
	job["x"] = int(best["x"])
	job["y"] = int(best["y"])
	job["z"] = int(best["z"])
	job["phase"] = "seek"
	return true

func _ensure_sleep_job(c: Dictionary) -> Dictionary:
	var cid := int(c["id"])
	if not _find_nearby_hostile(c, 10).is_empty():
		return {}
	var job := _find_need_job("sleep", cid)
	if job.is_empty():
		job = queue_job("sleep", int(c["x"]), int(c["y"]), int(c["z"]), {
			"need_creature_id": cid,
			"phase": "wait",
			"priority": 1,
			"source": "need",
		})
		if job.is_empty():
			return {}
	var assigned := _assign_need_job(c, job, int(c["drowsiness_counter"]), SLEEP_PREEMPT_DROWSINESS, "Sleep")
	if assigned and int(job.get("building_id", 0)) == 0 \
			and str(job.get("phase", "")) not in ["rest", "ground"] \
			and tick >= int(job.get("retry_after_tick", 0)):
		if not _seek_bed(c, job):
			job["phase"] = "ground"
			job["x"] = int(c["x"])
			job["y"] = int(c["y"])
			job["z"] = int(c["z"])
			if not bool(job.get("ground_thought_done", false)):
				job["ground_thought_done"] = true
				add_thought(c, "Discomfort", "slept without a proper bedroom", 50, 50)
				c["stress_pending"] = int(c.get("stress_pending", 0)) + 50
	return job

func _creature_step_sleep(c: Dictionary, job: Dictionary) -> void:
	c["move_cd"] = 2
	if not _find_nearby_hostile(c, 10).is_empty():
		_finish_need_job(c, job, "interrupted")
		c["state"] = "Fleeing"
		c["move_cd"] = 1
		return
	var phase := str(job.get("phase", "wait"))
	if phase == "ground":
		c["state"] = "Resting"
		return
	var bid := int(job.get("building_id", 0))
	if bid == 0:
		_ensure_sleep_job(c)
		if str(job.get("phase", "")) == "ground":
			c["state"] = "Resting"
		else:
			c["state"] = "Sleep: waiting"
		return
	var b := get_building_by_id(bid)
	if b.is_empty() or int(b.get("claimed_by_job_id", 0)) != int(job["id"]):
		_release_need_claim(job)
		job["phase"] = "wait"
		job["retry_after_tick"] = tick + NEED_SEEK_RETRY_TICKS
		c["state"] = "Sleep: waiting"
		return
	job["x"] = int(b["x"])
	job["y"] = int(b["y"])
	job["z"] = int(b["z"])
	var adjacent: bool = int(c["z"]) == int(b["z"]) \
		and abs(int(b["x"]) - int(c["x"])) + abs(int(b["y"]) - int(c["y"])) <= 1
	if not adjacent:
		job["phase"] = "seek"
		c["state"] = "Sleep: seeking"
		_follow_path_toward(c, int(b["x"]), int(b["y"]), int(b["z"]), true)
		return
	job["phase"] = "rest"
	c["state"] = "Resting"


# --- M1 Lane 5: live workshop production (PARTIAL, FULL 0) ---
# One owner for the 5 M1 production jobs. queue_workshop_job is the
# player/UI entry: it validates a real canonical workshop (kind
# "workshop" + workshop_type) covering the tile. Generic/manager
# queue_job production jobs bind the nearest matching workshop when
# stepped. A worker claims the nearest eligible input (plus an empty
# barrel for brewing), fetches it to the workshop centre, works, and
# completion revalidates building + claimed inputs and consumes
# exactly 1 input unit exactly once. Insufficient input / missing
# workshop / missing barrel never completes and never consumes: the
# job stays queued with retry backoff and the worker is released.
# Interim/PARTIAL: recipe set, work durations (required=5), labour
# restriction (profession preference only, any dwarf may work),
# output quantities beyond blocks 4 items stack 1 / drink quantity 5, meal
# size, and genuine fetch/labour field shapes are unproven vs
# 0.47.05. make_barrel exists so brewing has a live empty-barrel
# source (embark loadout carries no barrel items).
const WORKSHOP_JOB_DEFS := {
	"make_bed": {"workshop_type": "carpenter", "profession": "Carpenter",
		"label": "Make Bed", "input": "log", "resource": "wood"},
	"make_barrel": {"workshop_type": "carpenter", "profession": "Carpenter",
		"label": "Make Barrel", "input": "log", "resource": "wood"},
	"make_blocks": {"workshop_type": "mason", "profession": "Mason",
		"label": "Make Blocks", "input": "boulder", "resource": "stone"},
	"brew_drink": {"workshop_type": "still", "profession": "Brewer",
		"label": "Brew Drink", "input": "plump_helmet", "resource": "food",
		"needs_barrel": true},
	"prepare_meal": {"workshop_type": "kitchen", "profession": "Cook",
		"label": "Prepare Meal", "input": "food_ingredient", "resource": "food"},
}
const WORKSHOP_WAIT_RETRY_TICKS := 50

func workshop_job_def(jtype: String) -> Dictionary:
	return WORKSHOP_JOB_DEFS.get(jtype, {})

func _workshop_covering(x: int, y: int, z: int, wtype: String) -> Dictionary:
	for b in buildings:
		if str(b.get("kind", "")) != "workshop":
			continue
		if wtype != "" and str(b.get("workshop_type", "")) != wtype:
			continue
		if int(b.get("z", -1)) != z or bool(b.get("deconstructed", false)):
			continue
		var bx: int = int(b.get("x", 0))
		var by: int = int(b.get("y", 0))
		if x >= bx and x < bx + int(b.get("w", 3)) \
				and y >= by and y < by + int(b.get("h", 3)):
			return b
	return {}

func _workshop_center(b: Dictionary) -> Vector3i:
	return Vector3i(int(b.get("x", 0)) + (int(b.get("w", 3)) - 1) / 2,
		int(b.get("y", 0)) + (int(b.get("h", 3)) - 1) / 2,
		int(b.get("z", world.surface_z)))

## Player/UI queue entry. Returns {} (queues nothing) when the tile
## is not covered by a live workshop of the type the job needs.
func queue_workshop_job(jtype: String, x: int, y: int, z: int,
		extra: Dictionary = {}) -> Dictionary:
	var def: Dictionary = workshop_job_def(jtype)
	if def.is_empty():
		return {}
	var b: Dictionary = _workshop_covering(x, y, z, str(def["workshop_type"]))
	if b.is_empty():
		return {}
	var center := _workshop_center(b)
	var ex: Dictionary = extra.duplicate(true)
	ex["building_id"] = int(b["id"])
	ex["workshop_type"] = str(def["workshop_type"])
	ex["required_building_kind"] = str(def["workshop_type"])
	ex["label"] = str(def["label"])
	ex["phase"] = "fetch_input"
	if str(ex.get("source", "")) == "":
		ex["source"] = "player_workshop"
	return queue_job(jtype, center.x, center.y, center.z, ex)

## Bind a generic/manager production job to a workshop: the one
## covering its tile if any, else nearest matching on its z-level.
func _bind_workshop_job(job: Dictionary) -> Dictionary:
	var def: Dictionary = workshop_job_def(str(job.get("type", "")))
	if def.is_empty():
		return {}
	var wtype: String = str(def["workshop_type"])
	var bid: int = int(job.get("building_id", 0))
	if bid > 0:
		var bound: Dictionary = get_building_by_id(bid)
		if not bound.is_empty() and str(bound.get("kind", "")) == "workshop" \
				and str(bound.get("workshop_type", "")) == wtype \
				and not bool(bound.get("deconstructed", false)):
			return bound
		job["building_id"] = 0
		job.erase("required_building_kind")
	var b: Dictionary = _workshop_covering(int(job["x"]), int(job["y"]),
		int(job["z"]), wtype)
	if b.is_empty():
		var best_d: int = 999999
		for cand in buildings:
			if str(cand.get("kind", "")) != "workshop" \
					or str(cand.get("workshop_type", "")) != wtype \
					or int(cand.get("z", -1)) != int(job["z"]) \
					or bool(cand.get("deconstructed", false)):
				continue
			var cc := _workshop_center(cand)
			var d: int = abs(cc.x - int(job["x"])) + abs(cc.y - int(job["y"]))
			if d < best_d:
				best_d = d
				b = cand
	if b.is_empty():
		return {}
	var center := _workshop_center(b)
	job["building_id"] = int(b["id"])
	job["workshop_type"] = wtype
	job["required_building_kind"] = wtype
	job["x"] = center.x
	job["y"] = center.y
	job["z"] = center.z
	if str(job.get("label", "")) == "":
		job["label"] = str(def["label"])
	return b

func _production_input_matches(def: Dictionary, it: Dictionary) -> bool:
	var kind: String = str(it.get("kind", ""))
	var name: String = str(it.get("name", "")).to_lower()
	match str(def.get("input", "")):
		"log":
			return kind == "log" or (kind == "wood" and "log" in name)
		"boulder":
			return kind in ["stone", "boulder"] and kind != "blocks"
		"plump_helmet":
			return kind == "food" and "spawn" not in name and (
				str(it.get("plant_species", "")) == "plump_helmet"
				or "plump helmet" in name)
		"food_ingredient":
			return kind in ["food", "meat"] and "spawn" not in name
	return false

func _production_barrel_matches(it: Dictionary) -> bool:
	var kind: String = str(it.get("kind", ""))
	if kind != "barrel" and not (kind == "item"
			and "barrel" in str(it.get("name", "")).to_lower()):
		return false
	return not bool(it.get("filled", false)) \
		and int(it.get("contained_drink_id", 0)) == 0

func _production_item_eligible(it: Dictionary, job: Dictionary) -> bool:
	if it.is_empty() or bool(it.get("forbidden", false)):
		return false
	var claim: int = int(it.get("claimed_by_job_id", 0))
	if claim != 0 and claim != int(job["id"]):
		return false
	if int(it.get("carried_by", 0)) != 0:
		return false
	if int(it.get("quantity", it.get("stack_count", 1))) <= 0:
		return false
	var ix: int = int(it["x"])
	var iy: int = int(it["y"])
	var iz: int = int(it["z"])
	if is_forbidden_area(ix, iy, iz) or not world.is_revealed(ix, iy, iz):
		return false
	return true

## Claim the nearest eligible input/barrel for this job, or return
## {} leaving the job unclaimed. An existing still-valid claim is
## kept; a stale claim is released before reseeking.
func _seek_production_item(c: Dictionary, job: Dictionary,
		which: String) -> Dictionary:
	var def: Dictionary = workshop_job_def(str(job.get("type", "")))
	var id_key: String = "input_item_id" if which == "input" else "barrel_item_id"
	var existing_id: int = int(job.get(id_key, 0))
	if existing_id > 0:
		var existing: Dictionary = get_item_by_id(existing_id)
		var carried_by_me: bool = not existing.is_empty() \
			and int(existing.get("carried_by", 0)) == int(c["id"])
		if carried_by_me or _production_item_eligible(existing, job):
			if int(existing.get("claimed_by_job_id", 0)) == int(job["id"]):
				return existing
		if not existing.is_empty() \
				and int(existing.get("claimed_by_job_id", 0)) == int(job["id"]):
			existing["claimed_by_job_id"] = 0
		job[id_key] = 0
		if which == "input":
			job["claimed_item_id"] = 0
			job["input_delivered"] = false
		else:
			job["barrel_delivered"] = false
	var cands: Array = []
	for it in items:
		var matches: bool = _production_barrel_matches(it) if which == "barrel" \
			else _production_input_matches(def, it)
		if matches and _production_item_eligible(it, job):
			cands.append(it)
	cands.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var da: int = abs(int(a["x"]) - int(c["x"])) + abs(int(a["y"]) - int(c["y"])) \
			+ abs(int(a["z"]) - int(c["z"])) * 12
		var db: int = abs(int(b["x"]) - int(c["x"])) + abs(int(b["y"]) - int(c["y"])) \
			+ abs(int(b["z"]) - int(c["z"])) * 12
		return da < db)
	var checked: int = 0
	for it in cands:
		if checked >= 8:
			break
		checked += 1
		if not _can_dwarf_reach_tile(c, int(it["x"]), int(it["y"]),
				int(it["z"]), true):
			continue
		it["claimed_by_job_id"] = int(job["id"])
		job[id_key] = int(it["id"])
		if which == "input":
			job["claimed_item_id"] = int(it["id"])
		return it
	return {}

func _release_production_claims(job: Dictionary) -> void:
	for id_key in ["input_item_id", "barrel_item_id", "claimed_item_id"]:
		var iid: int = int(job.get(id_key, 0))
		if iid > 0:
			var it: Dictionary = get_item_by_id(iid)
			if not it.is_empty() \
					and int(it.get("claimed_by_job_id", 0)) == int(job["id"]):
				it["claimed_by_job_id"] = 0
	job["input_item_id"] = 0
	job["barrel_item_id"] = 0
	job["claimed_item_id"] = 0
	job["input_delivered"] = false
	job["barrel_delivered"] = false
	job["phase"] = "fetch_input"
	job["progress"] = 0

## Insufficient input/workshop/barrel: stay queued, consume nothing,
## release the worker so nobody stands stuck on the job.
func _production_wait(c: Dictionary, job: Dictionary, reason: String) -> void:
	job["wait_reason"] = reason
	job["retry_after_tick"] = tick + WORKSHOP_WAIT_RETRY_TICKS
	job["assigned_id"] = 0
	job["progress"] = 0
	if int(c.get("job_id", 0)) == int(job["id"]):
		c["job_id"] = 0
	c["state"] = "Idle"
	c["path"] = []
	c["move_cd"] = 2

func _production_fetch_step(c: Dictionary, job: Dictionary,
		it: Dictionary, center: Vector3i, delivered_key: String,
		next_phase: String) -> void:
	var iid: int = int(it["id"])
	c["move_cd"] = 2
	if int(c.get("carrying_item_id", 0)) == iid:
		if int(c["z"]) == center.z and maxi(abs(center.x - int(c["x"])),
				abs(center.y - int(c["y"]))) <= 1:
			drop_item(c, center.x, center.y, center.z)
			job[delivered_key] = true
			job["phase"] = next_phase
			c["path"] = []
		else:
			c["state"] = "Fetching: %s" % str(it.get("name", "item"))
			_follow_path_toward(c, center.x, center.y, center.z, true)
		return
	if int(c["z"]) == int(it["z"]) and maxi(abs(int(it["x"]) - int(c["x"])),
			abs(int(it["y"]) - int(c["y"]))) <= 1:
		if pickup_item(c, iid):
			c["state"] = "Fetching: %s" % str(it.get("name", "item"))
			c["path"] = []
		else:
			_release_production_claims(job)
			_production_wait(c, job, "input_unavailable")
		return
	c["state"] = "Fetching: %s" % str(it.get("name", "item"))
	_follow_path_toward(c, int(it["x"]), int(it["y"]), int(it["z"]), true)

func _creature_step_workshop(c: Dictionary, job: Dictionary) -> void:
	var def: Dictionary = workshop_job_def(str(job.get("type", "")))
	var b: Dictionary = _bind_workshop_job(job)
	if b.is_empty():
		_release_production_claims(job)
		_production_wait(c, job, "no_workshop")
		return
	var center := _workshop_center(b)
	# Never stand stuck carrying an unrelated item.
	var carrying: int = int(c.get("carrying_item_id", 0))
	if carrying > 0 and carrying != int(job.get("input_item_id", 0)) \
			and carrying != int(job.get("barrel_item_id", 0)):
		drop_item(c, int(c["x"]), int(c["y"]), int(c["z"]))
	var phase: String = str(job.get("phase", "fetch_input"))
	if phase == "fetch_input" and not bool(job.get("input_delivered", false)):
		var input_it: Dictionary = _seek_production_item(c, job, "input")
		if input_it.is_empty():
			_production_wait(c, job, "insufficient_input")
			return
		_production_fetch_step(c, job, input_it, center, "input_delivered",
			"fetch_barrel" if bool(def.get("needs_barrel", false)) else "work")
		return
	if bool(def.get("needs_barrel", false)) \
			and not bool(job.get("barrel_delivered", false)):
		job["phase"] = "fetch_barrel"
		var barrel_it: Dictionary = _seek_production_item(c, job, "barrel")
		if barrel_it.is_empty():
			_production_wait(c, job, "insufficient_barrel")
			return
		_production_fetch_step(c, job, barrel_it, center,
			"barrel_delivered", "work")
		return
	# Work phase: claimed inputs must still be here, claimed by us.
	job["phase"] = "work"
	var input_now: Dictionary = get_item_by_id(int(job.get("input_item_id", 0)))
	if input_now.is_empty() \
			or int(input_now.get("claimed_by_job_id", 0)) != int(job["id"]) \
			or bool(input_now.get("forbidden", false)):
		_release_production_claims(job)
		_production_wait(c, job, "insufficient_input")
		return
	if bool(def.get("needs_barrel", false)):
		var barrel_now: Dictionary = get_item_by_id(
			int(job.get("barrel_item_id", 0)))
		if barrel_now.is_empty() \
				or int(barrel_now.get("claimed_by_job_id", 0)) != int(job["id"]) \
				or bool(barrel_now.get("filled", false)):
			job["barrel_item_id"] = 0
			job["barrel_delivered"] = false
			job["phase"] = "fetch_barrel"
			_production_wait(c, job, "insufficient_barrel")
			return
	c["move_cd"] = 2
	if int(c["z"]) == center.z and maxi(abs(center.x - int(c["x"])),
			abs(center.y - int(c["y"]))) <= 1:
		c["state"] = "Working: %s" % str(job.get("type", ""))
		job["progress"] = int(job.get("progress", 0)) + 1
		if int(job["progress"]) >= int(job.get("required", 5)):
			_complete_job(c, job)
		return
	c["state"] = "Working: %s" % str(job.get("type", ""))
	_follow_path_toward(c, center.x, center.y, center.z, true)

## Completion IO. Revalidates workshop + claimed inputs, consumes
## exactly 1 input unit, spawns the product at the workshop centre.
## Returns false (consuming nothing) when validation fails.
func _complete_workshop_job(c: Dictionary, job: Dictionary) -> bool:
	var jtype: String = str(job.get("type", ""))
	var def: Dictionary = workshop_job_def(jtype)
	if def.is_empty():
		return false
	var b: Dictionary = _bind_workshop_job(job)
	if b.is_empty():
		return false
	var center := _workshop_center(b)
	var input_it: Dictionary = get_item_by_id(int(job.get("input_item_id", 0)))
	if input_it.is_empty() or not bool(job.get("input_delivered", false)) \
			or int(input_it.get("claimed_by_job_id", 0)) != int(job["id"]) \
			or not _production_input_matches(def, input_it):
		return false
	var barrel_it: Dictionary = {}
	if bool(def.get("needs_barrel", false)):
		barrel_it = get_item_by_id(int(job.get("barrel_item_id", 0)))
		if barrel_it.is_empty() or not bool(job.get("barrel_delivered", false)) \
				or int(barrel_it.get("claimed_by_job_id", 0)) != int(job["id"]) \
				or bool(barrel_it.get("filled", false)):
			return false
	var input_mat: int = int(input_it.get("material", SimWorld.M_WOOD))
	var mat_name: String = GlyphTable.get_material_name(input_mat)
	# Consume exactly 1 unit of the claimed input, exactly once.
	var qty: int = int(input_it.get("quantity",
		input_it.get("stack_count", 1)))
	if qty > 1:
		input_it["quantity"] = qty - 1
		input_it["stack_count"] = qty - 1
		input_it["claimed_by_job_id"] = 0
	else:
		destroy_item(int(input_it["id"]))
	var res_key: String = str(def.get("resource", ""))
	if res_key != "" and resources.has(res_key):
		resources[res_key] = maxi(0, int(resources[res_key]) - 1)
	var product: Dictionary = {}
	match jtype:
		"make_bed":
			product = spawn_item("bed", "%s Bed" % mat_name, input_mat,
				center.x, center.y, center.z)
		"make_barrel":
			product = spawn_item("barrel", "%s Barrel" % mat_name, input_mat,
				center.x, center.y, center.z, {"filled": false})
		"make_blocks":
			# Genuine claim 693: 1 boulder -> 4 separate
			# BLOCKS items, stack 1 each (not 1 stack of 4).
			for _bi in 4:
				product = spawn_item("blocks",
					"%s Blocks" % mat_name, input_mat,
					center.x, center.y, center.z,
					{"quantity": 1, "stack_count": 1})
		"brew_drink":
			product = spawn_item("drink", "Dwarven Wine", SimWorld.M_WOOD,
				center.x, center.y, center.z,
				{"quantity": 5, "stack_count": 5,
					"container_id": int(barrel_it["id"])})
			barrel_it["filled"] = true
			barrel_it["contained_drink_id"] = int(product.get("id", 0))
			barrel_it["claimed_by_job_id"] = 0
			spawn_item("seeds", "plump helmet spawn", SimWorld.M_SOIL,
				center.x, center.y, center.z,
				{"plant_species": "plump_helmet"})
			_recount_drink_resource()
		"prepare_meal":
			product = spawn_item("prepared_meal", "Prepared Meal", input_mat,
				center.x, center.y, center.z,
				{"quantity": 1, "stack_count": 1})
			resources["food"] = int(resources.get("food", 0)) + 1
	job["product_item_id"] = int(product.get("id", 0))
	job["wait_reason"] = ""
	# Clear fetch state so a repeat cycle fetches a fresh input.
	_release_production_claims(job)
	add_announcement("%s finished %s at %s." % [str(c.get("name", "Urist")),
		str(def.get("label", jtype)), str(b.get("name", "workshop"))],
		CP437.LIGHT_GREEN)
	return true

func _pick_job_for_creature(c: Dictionary) -> Dictionary:
	var best: Dictionary = {}
	var best_score: int = 999999
	var best_prio: int = 99
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var prof: String = str(c["profession"])
	for j in jobs:
		if bool(j["done"]) or int(j["assigned_id"]) != 0:
			continue
		# Observable retry backoff: do not thrash a blocked job every tick
		if tick < int(j.get("retry_after_tick", 0)):
			continue
		# Suspended constructions stay suspended until unblocked or manually resumed
		if bool(j.get("suspended", false)):
			if str(j.get("type", "")).begins_with("build_") and _find_site_blocker(j, 0).is_empty():
				j["suspended"] = false
				_sync_job_flag(j, "suspend", false)
				var sbid: int = int(j.get("building_id", 0))
				if sbid > 0 and buildings_by_id.has(sbid):
					resume_construction(buildings_by_id[sbid])
			else:
				continue
		var jx: int = int(j["x"])
		var jy: int = int(j["y"])
		var jz: int = int(j["z"])
		var jtype: String = str(j["type"])
		if jtype in ["drink", "eat", "sleep"]:
			continue # personal need job, assigned in its _ensure_*_job
		# Creature vision / hidden-state enforcement:
		# Creatures only claim jobs on revealed tiles (or mine targets with a revealed passable neighbor).
		if jtype == "mine":
			if not world.is_revealed(jx, jy, jz) and not _has_revealed_passable_neighbor(jx, jy, jz):
				continue
		elif jtype == "haul":
			if not world.is_revealed(jx, jy, jz):
				continue
			var it_id: int = int(j.get("item_id", 0))
			var it: Dictionary = get_item_by_id(it_id)
			if not it.is_empty() and not world.is_revealed(int(it["x"]), int(it["y"]), int(it["z"])):
				continue
		else:
			if not world.is_revealed(jx, jy, jz):
				continue
		var dist: int = abs(jx - cx) + abs(jy - cy) + abs(jz - cz) * 12
		if jtype in ["mine", "channel", "dig_up_stair", "dig_down_stair", "dig_ud_stair", "dig_up_ramp", "remove_stairs"] and prof == "Miner":
			dist -= 8
		elif jtype == "chop" and prof == "Woodcutter":
			dist -= 8
		elif jtype in ["plant_seeds", "harvest_crop", "build_farm_plot"] and prof == "Farmer":
			dist -= 8
		elif (jtype.begins_with("build_") or jtype in ["smooth", "engrave", "fortify"]) and (prof == "Mason" or prof == "Carpenter"):
			dist -= 6
		elif str(workshop_job_def(jtype).get("profession", "")) == prof and prof != "":
			dist -= 8
		# VRF-8.4 strict designation priority: tier 1..7 dominates
		# distance/profession; nearest wins only within a tier.
		# Non-designation jobs sit at default tier 4 unless stamped.
		var prio: int = clampi(int(j.get("priority", world.get_designation_priority(jx, jy, jz) if jtype in DESIGNATION_JOB_TYPES else 4)), 1, 7)
		if designation_priority_wins(prio, best_prio) or (prio == best_prio and dist < best_score):
			best_prio = prio
			best_score = dist
			best = j
	return best


func _creature_step_job(c: Dictionary, job: Dictionary) -> void:
	if str(job.get("type", "")) == "drink":
		_creature_step_drink(c, job)
		return
	if str(job.get("type", "")) == "eat":
		_creature_step_eat(c, job)
		return
	if str(job.get("type", "")) == "sleep":
		_creature_step_sleep(c, job)
		return
	# Honest 25-reason blocker evaluation before stepping or completing the job
	var blocker_res: Dictionary = _evaluate_job_blockers(c, job)
	if not blocker_res.is_empty():
		cancel_job_with_reason(
			c,
			job,
			str(blocker_res["reason_id"]),
			blocker_res.get("ctx", {}) as Dictionary,
			bool(blocker_res.get("remove_job", false))
		)
		return

	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var jtype: String = str(job["type"])

	if jtype == "haul":
		_creature_step_haul(c, job)
		return

	if not workshop_job_def(jtype).is_empty():
		_creature_step_workshop(c, job)
		return

	var jx: int = int(job["x"])
	var jy: int = int(job["y"])
	var jz: int = int(job["z"])

	var manhattan: int = abs(jx - cx) + abs(jy - cy)
	if cz == jz and manhattan <= 1:
		c["state"] = "Working: %s" % jtype
		c["move_cd"] = 2
		job["progress"] = int(job["progress"]) + 1
		if int(job["progress"]) >= int(job["required"]):
			_complete_job(c, job)
		return

	_follow_path_toward(c, jx, jy, jz, true)
	c["move_cd"] = 2


func _creature_step_haul(c: Dictionary, job: Dictionary) -> void:
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])
	var item_id: int = int(job.get("item_id", 0))
	var item: Dictionary = get_item_by_id(item_id)
	if item.is_empty():
		var miss_reason: String = "ITEM_DESTROYED" if destroyed_items_log.has(item_id) else "ITEM_LOST"
		var miss_name: String = str(destroyed_items_log.get(item_id, job.get("item_name", "item")))
		cancel_job_with_reason(c, job, miss_reason, {"item": miss_name}, not bool(job.get("repeat", false)))
		return

	if int(c.get("carrying_item_id", 0)) != item_id:
		var ix: int = int(item["x"])
		var iy: int = int(item["y"])
		var iz: int = int(item["z"])
		if cz == iz and (abs(ix - cx) + abs(iy - cy)) <= 1:
			if pickup_item(c, item_id):
				c["state"] = "Hauling: %s" % str(item["name"])
				c["path"] = []
			else:
				cancel_job_with_reason(c, job, "ITEM_MISPLACED", {"item": str(item.get("name", "item"))}, false)
			c["move_cd"] = 2
			return
		_follow_path_toward(c, ix, iy, iz, true)
		c["move_cd"] = 2
	else:
		var dx: int = int(job["x"])
		var dy: int = int(job["y"])
		var dz: int = int(job["z"])
		if cz == dz and cx == dx and cy == dy:
			drop_item(c, dx, dy, dz)
			job["done"] = true
			c["job_id"] = 0
			c["state"] = "Idle"
			c["path"] = []
			c["move_cd"] = 2
			return
		_follow_path_toward(c, dx, dy, dz, false)
		c["move_cd"] = 2


func _follow_path_toward(c: Dictionary, tx: int, ty: int, tz: int, adjacent_ok: bool, force_path: bool = false) -> void:
	var cx: int = int(c["x"])
	var cy: int = int(c["y"])
	var cz: int = int(c["z"])

	# Use fast deterministic steering when crossing large distances on 192x192+ maps
	if not force_path and cz == tz and (abs(tx - cx) + abs(ty - cy)) > 28:
		_greedy_step_toward(c, tx, ty, tz)
		return

	var path: Array = c.get("path", [])
	# Perf: do not repath on every path_revision bump (dig/build/haul);
	# the next-step passability check below guards a stale path.
	var need_repath: bool = path.is_empty()
	if not need_repath:
		var next_step: Array = path[0]
		var nx0: int = int(next_step[0])
		var ny0: int = int(next_step[1])
		var nz0: int = int(next_step[2])
		if not world.is_passable(nx0, ny0, nz0, buildings_by_id):
			need_repath = true
		elif nz0 == cz and abs(nx0 - cx) == 1 and abs(ny0 - cy) == 1 and not DischargeProtocols.diagonal_lawful(world.is_passable(nx0, cy, cz, buildings_by_id), world.is_passable(cx, ny0, cz, buildings_by_id), true):
			need_repath = true

	if need_repath:
		path = find_path(cx, cy, cz, tx, ty, tz, adjacent_ok, 8192 if force_path else 1024, R6Owner.traffic_obeys(str(c.get("faction", "")), str(c.get("species", ""))))
		c["path"] = path
		c["path_rev"] = world.path_revision
		repath_count += 1

	if not path.is_empty():
		var step: Array = path.pop_front()
		c["path"] = path
		var nx: int = int(step[0])
		var ny: int = int(step[1])
		var nz: int = int(step[2])
		if world.is_passable(nx, ny, nz, buildings_by_id):
			_set_creature_pos(c, nx, ny, nz)
	else:
		_greedy_step_toward(c, tx, ty, tz)


## M1 Lane 4: hauling destination selection consumes pile links.
## source_pile_id is the pile the item currently sits on, or -1 for a
## loose item. A use-links-only destination only accepts items from
## its linked take-from piles (pile_source_allowed); loose items and
## unlinked piles are skipped. Legacy tiles with no pile record stay
## eligible so pre-pile saves/designations keep hauling.
func _pile_id_at(x: int, y: int, z: int) -> int:
	if not world.in_bounds(x, y, z):
		return -1
	return int(world.tile_pile.get(world.idx(x, y, z), -1))


func _find_stockpile_tile_for_kind(kind: String, source_pile_id: int = -1) -> Vector3i:
	var target_sp: int = SimWorld.S_STONE
	match kind:
		"wood", "log": target_sp = SimWorld.S_WOOD
		"food", "prepared_meal", "meal", "meat": target_sp = SimWorld.S_FOOD
		"ore": target_sp = SimWorld.S_ORE
		_: target_sp = SimWorld.S_STONE
	# Search near camp first for fast O(1) lookup on large maps
	var r: int = 16
	for z in range(world.surface_z, maxi(-1, world.z_stone_max - 1), -1):
		for y in range(maxi(1, world.camp_y - r), mini(world.height - 1, world.camp_y + r + 1)):
			for x in range(maxi(1, world.camp_x - r), mini(world.width - 1, world.camp_x + r + 1)):
				var ti: int = world.idx(x, y, z)
				if world.is_revealed_idx(ti) and world.stockpile[ti] == target_sp:
					var dest_pile_id: int = int(world.tile_pile.get(ti, -1))
					if dest_pile_id == source_pile_id and source_pile_id > 0:
						continue
					if dest_pile_id > 0 and not world.pile_source_allowed(dest_pile_id, source_pile_id):
						continue
					if world.get_items_at(x, y, z).size() < 1:
						return Vector3i(x, y, z)
	return Vector3i(-1, -1, -1)



## M1 soak blocker fix: stockpile hauling job generation.
## Haul jobs were only created at dig/chop completion, so loose
## food/logs/stone (wagon loadout, daily supply, farm harvest,
## workshop products) never moved to a designated stockpile and
## the M1 hauling row could not pass in a live fort. Every 10
## ticks, generate haul jobs for loose, unforbidden, uncarried
## items not already on a matching pile and not already targeted
## by a live haul job. Destination selection reuses the Lane 4
## link-aware _find_stockpile_tile_for_kind. Capped per pass so
## a big loose pile cannot flood the job list in one tick.
## Genuine 0.47.05 measured 2026-12-23 (stockpiles-hauling PASS
## 8/0): first 4 StoreItemInStockpile jobs 1 tick after item
## availability trigger, destinations nearest empty tiles first
## (B98,97,96,A90 distinct), capacity exactly 1 item/tile,
## forbidden/rejected/on-pile items not hauled, excess stays.
## OSDF periodic pass every 10 ticks is an approximation of the
## genuine trigger; destination now nearest-first, capacity 1.
## Links-only loose exclusion, retry timing, worker/labour rule
## and visual parity unproven: PARTIAL, FULL 0.
const STOCKPILE_HAUL_EVERY_TICKS := 10
const STOCKPILE_HAUL_MAX_PER_PASS := 8
const STOCKPILE_HAUL_KINDS: Array[String] = ["food", "prepared_meal",
	"meal", "meat", "log", "wood", "stone", "blocks", "ore"]

func _step_stockpile_hauling() -> void:
	if tick <= 0 or tick % STOCKPILE_HAUL_EVERY_TICKS != 0:
		return
	var targeted: Dictionary = {}
	var dest_busy: Dictionary = {}
	for j in jobs:
		if str(j.get("type", "")) == "haul" and not bool(j.get("done", false)):
			targeted[int(j.get("item_id", 0))] = true
			dest_busy[Vector3i(int(j.get("x", 0)), int(j.get("y", 0)),
				int(j.get("z", 0)))] = true
	# Destination tiles collected once per pass (camp radius, as in
	# _find_stockpile_tile_for_kind); per-item full scans made a
	# full pile cost O(items x tiles) every pass in the soak.
	var dests: Dictionary = {}
	var r: int = 16
	for z in range(world.surface_z, maxi(-1, world.z_stone_max - 1), -1):
		for y in range(maxi(1, world.camp_y - r),
				mini(world.height - 1, world.camp_y + r + 1)):
			for x in range(maxi(1, world.camp_x - r),
					mini(world.width - 1, world.camp_x + r + 1)):
				var ti: int = world.idx(x, y, z)
				var sp: int = world.stockpile[ti]
				if sp == SimWorld.S_NONE or not world.is_revealed_idx(ti):
					continue
				if world.get_items_at(x, y, z).size() >= 1:
					continue
				if dest_busy.has(Vector3i(x, y, z)):
					continue
				if not dests.has(sp):
					dests[sp] = []
				(dests[sp] as Array).append([x, y, z,
					int(world.tile_pile.get(ti, -1))])
	if dests.is_empty():
		return
	var kind_pile := {"food": SimWorld.S_FOOD,
		"prepared_meal": SimWorld.S_FOOD, "meal": SimWorld.S_FOOD,
		"meat": SimWorld.S_FOOD, "log": SimWorld.S_WOOD,
		"wood": SimWorld.S_WOOD, "stone": SimWorld.S_STONE,
		"blocks": SimWorld.S_STONE, "ore": SimWorld.S_ORE}
	var made := 0
	for it in items:
		if made >= STOCKPILE_HAUL_MAX_PER_PASS:
			break
		var kind: String = str(it.get("kind", ""))
		if kind not in STOCKPILE_HAUL_KINDS:
			continue
		if bool(it.get("forbidden", false)) \
				or int(it.get("carried_by", 0)) != 0 \
				or int(it.get("container_id", 0)) != 0 \
				or targeted.has(int(it.get("id", 0))):
			continue
		var ix: int = int(it.get("x", -1))
		var iy: int = int(it.get("y", -1))
		var iz: int = int(it.get("z", -1))
		if not world.in_bounds(ix, iy, iz) \
				or not world.is_revealed(ix, iy, iz):
			continue
		var src_pile: int = _pile_id_at(ix, iy, iz)
		var options: Array = dests.get(int(kind_pile[kind]), [])
		var chosen: Array = []
		var chosen_d2 := 1 << 30
		for opt in options:
			if int(opt[0]) == ix and int(opt[1]) == iy and int(opt[2]) == iz:
				continue
			var dest_pile: int = int(opt[3])
			if dest_pile == src_pile and src_pile > 0:
				continue
			if dest_pile > 0 and not world.pile_source_allowed(dest_pile,
					src_pile):
				continue
			var ddx: int = int(opt[0]) - ix
			var ddy: int = int(opt[1]) - iy
			var ddz: int = int(opt[2]) - iz
			var d2: int = ddx * ddx + ddy * ddy + ddz * ddz * 4
			if d2 < chosen_d2:
				chosen_d2 = d2
				chosen = opt
		if chosen.is_empty():
			continue
		options.erase(chosen)
		_ensure_job("haul", int(chosen[0]), int(chosen[1]), int(chosen[2]),
			{"item_id": int(it.get("id", 0))})
		targeted[int(it.get("id", 0))] = true
		made += 1

## M1 Lane2 VRF-8.4 paired-tile conversion: completing a down/UD stair
## creates the up leg below, up/UD creates the down leg above, so the
## carved link is traversable (can_move_between_z pair rule). Wall/floor
## convert, opposite stair upgrades to UD, existing leg kept; open/ramp/
## fortification paired tiles are left untouched (genuine validity for
## those cases unevidenced, PARTIAL). Paired stair designations/jobs are
## cleared so they cannot thrash on the converted tile.
func _convert_paired_stair(x: int, y: int, z: int, want_up: bool) -> void:
	if not world.in_bounds(x, y, z):
		return
	var i: int = world.idx(x, y, z)
	var sh: int = world.shape[i]
	var target: int = sh
	if want_up:
		match sh:
			SimWorld.SHAPE_WALL, SimWorld.SHAPE_FLOOR:
				target = SimWorld.SHAPE_STAIRS_UP
			SimWorld.SHAPE_STAIRS_DOWN:
				target = SimWorld.SHAPE_STAIRS_UPDOWN
			SimWorld.SHAPE_STAIRS_UP, SimWorld.SHAPE_STAIRS_UPDOWN:
				target = sh
			_:
				return
	else:
		match sh:
			SimWorld.SHAPE_WALL, SimWorld.SHAPE_FLOOR:
				target = SimWorld.SHAPE_STAIRS_DOWN
			SimWorld.SHAPE_STAIRS_UP:
				target = SimWorld.SHAPE_STAIRS_UPDOWN
			SimWorld.SHAPE_STAIRS_DOWN, SimWorld.SHAPE_STAIRS_UPDOWN:
				target = sh
			_:
				return
	if target != sh:
		world.set_shape(x, y, z, target)
		if world.material[i] == SimWorld.M_AIR:
			world.set_material(x, y, z, SimWorld.M_GRANITE)
	world.set_revealed(x, y, z, true)
	world.clear_designation_flag(x, y, z, SimWorld.DF_UP_STAIR | SimWorld.DF_DOWN_STAIR | SimWorld.DF_UD_STAIR)
	for j in jobs:
		if not bool(j.get("done", false)) and int(j.get("x", -1)) == x and int(j.get("y", -1)) == y and int(j.get("z", -1)) == z and str(j.get("type", "")) in ["dig_up_stair", "dig_down_stair", "dig_ud_stair"]:
			j["done"] = true


## M1 Lane2 stair/ramp carve execution. Hazard cells per DigHazardMatrix
## owner (12.28 interim): up-stair + remove silent, down/ud/ramp warn+cancel
## area on damp/warm. Completion creates/converts the paired stair tile
## (VRF-8.4 valid floor continuity); ramp links via can_move_ramp_edge.
func _complete_stair_carve(c: Dictionary, job: Dictionary, flag: int, target_shape: int, valid_shapes: Array, silent_hazard: bool) -> void:
	var x: int = int(job["x"]); var y: int = int(job["y"]); var z: int = int(job["z"])
	var i: int = world.idx(x, y, z)
	var jtype: String = str(job["type"])
	if not silent_hazard:
		var hazard: Dictionary = world.check_warm_damp_stone(x, y, z)
		if bool(hazard["warm"]) or bool(hazard["damp"]):
			var lbl: String = str(AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_WARM_STONE["label_id"]) if bool(hazard["warm"]) else str(AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_DAMP_STONE["label_id"])
			_cancel_dig_designation_area(x, y, z, flag, jtype)
			emit_catalogue_announcement(lbl, {}, Vector3i(x, y, z), [_make_entity_ref(int(c["id"]), str(c["name"]), "creature"), _make_entity_ref(int(job["id"]), "%s job #%d" % [jtype, int(job["id"])], "job")])
			return
	if world.shape[i] not in valid_shapes:
		world.clear_designation_flag(x, y, z, flag | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
		return
	var was_automine: bool = (world.designation[i] & SimWorld.DF_AUTOMINE) != 0
	var carve_mat: int = world.material[i]
	var final_shape: int = target_shape
	if jtype == "remove_stairs" and world.shape[i] == SimWorld.SHAPE_STAIRS_UPDOWN:
		final_shape = SimWorld.SHAPE_STAIRS_DOWN # removing up leg leaves down stair
	world.set_shape(x, y, z, final_shape)
	match jtype:
		"dig_down_stair":
			_convert_paired_stair(x, y, z - 1, true)
		"dig_up_stair":
			_convert_paired_stair(x, y, z + 1, false)
		"dig_ud_stair":
			_convert_paired_stair(x, y, z - 1, true)
			_convert_paired_stair(x, y, z + 1, false)
	if final_shape == SimWorld.SHAPE_FLOOR and world.material[i] == SimWorld.M_AIR:
		world.set_material(x, y, z, SimWorld.M_GRANITE)
	world.clear_designation_flag(x, y, z, flag | SimWorld.DF_DIG | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
	_reveal_from_action(x, y, z, jtype in ["dig_down_stair", "dig_ud_stair"], jtype in ["dig_up_stair", "dig_ud_stair", "dig_up_ramp"], c)
	if was_automine:
		_automine_expand(x, y, z, carve_mat)
	_wake_neighbors_fluid_temp(x, y, z)
	_check_structural_cave_in(x, y, z, c)


func _complete_job(c: Dictionary, job: Dictionary) -> void:
	var x: int = int(job["x"])
	var y: int = int(job["y"])
	var z: int = int(job["z"])
	if world.is_edge_tile(x, y):
		job["done"] = true
		c["job_id"] = 0
		c["state"] = "Idle"
		return

	var i: int = world.idx(x, y, z)
	var jtype: String = str(job["type"])
	var cname: String = str(c["name"])
	var cid: int = int(c["id"])
	var jid: int = int(job["id"])
	var production_ok: bool = true
	var actor_ents: Array = [_make_entity_ref(cid, cname, "creature")]
	var cancel_ents: Array = [_make_entity_ref(cid, cname, "creature"), _make_entity_ref(jid, "%s job #%d" % [jtype, jid], "job")]
	var loc_v: Vector3i = Vector3i(x, y, z)

	match jtype:
		"mine":
			if world.shape[i] != SimWorld.SHAPE_WALL:
				world.clear_designation_flag(x, y, z, SimWorld.DF_DIG | SimWorld.DF_REMOVE_CONSTRUCTION | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
				_reveal_from_action(x, y, z, false, false, c)
			else:
				var hazard_m: Dictionary = world.check_warm_damp_stone(x, y, z)
				if bool(hazard_m["warm"]) or bool(hazard_m["damp"]):
					# Safe defaults gated behind VRF_12_4_WARM_STONE and VRF_12_4_DAMP_STONE.
					var h_lbl: String = str(AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_WARM_STONE["label_id"]) if bool(hazard_m["warm"]) else str(AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_DAMP_STONE["label_id"])
					_cancel_dig_designation_area(x, y, z, SimWorld.DF_DIG | SimWorld.DF_REMOVE_CONSTRUCTION, "mine")
					emit_catalogue_announcement(h_lbl, {}, loc_v, cancel_ents)
				else:
					var mat: int = world.material[i]
					var was_automine_m: bool = (world.designation[i] & SimWorld.DF_AUTOMINE) != 0
					world.set_shape(x, y, z, SimWorld.SHAPE_FLOOR)
					world.clear_designation_flag(x, y, z, SimWorld.DF_DIG | SimWorld.DF_REMOVE_CONSTRUCTION | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
					_reveal_from_action(x, y, z, false, false, c)
					if was_automine_m:
						_automine_expand(x, y, z, mat)
					var mat_name: String = GlyphTable.get_material_name(mat)
					var spawned: Dictionary = {}
					if mat == SimWorld.M_RAW_ADAMANTINE:
						spawned = spawn_item("ore", "Raw Adamantine", mat, x, y, z)
						emit_catalogue_announcement("STRUCK_DEEP_METAL", {}, loc_v, actor_ents)
					elif mat == SimWorld.M_IRON_ORE:
						resources["iron_ore"] = int(resources["iron_ore"]) + 1
						spawned = spawn_item("ore", "Hematite Ore", mat, x, y, z)
						emit_catalogue_announcement("STRUCK_MINERAL", {"material": "hematite"}, loc_v, actor_ents)
					elif mat == SimWorld.M_GOLD_ORE:
						resources["gold_ore"] = int(resources["gold_ore"]) + 1
						spawned = spawn_item("ore", "Native Gold Nugget", mat, x, y, z)
						emit_catalogue_announcement("STRUCK_MINERAL", {"material": "native gold"}, loc_v, actor_ents)
					elif mat in [SimWorld.M_NATIVE_COPPER, SimWorld.M_NATIVE_SILVER, SimWorld.M_MALACHITE, SimWorld.M_GALENA, SimWorld.M_LIMONITE, SimWorld.M_TETRAHEDRITE, SimWorld.M_CASSITERITE, SimWorld.M_SPHALERITE, SimWorld.M_MAGNETITE, SimWorld.M_BISMUTHINITE, SimWorld.M_COBALTITE, SimWorld.M_GARNIERITE, SimWorld.M_CINNABAR]:
						resources["iron_ore"] = int(resources["iron_ore"]) + 1
						spawned = spawn_item("ore", mat_name, mat, x, y, z)
						emit_catalogue_announcement("STRUCK_MINERAL", {"material": mat_name.to_lower()}, loc_v, actor_ents)
					elif mat == SimWorld.M_COAL or mat == SimWorld.M_LIGNITE:
						resources["coal"] = int(resources["coal"]) + 1
						spawned = spawn_item("ore", mat_name, mat, x, y, z)
						emit_catalogue_announcement("STRUCK_ECONOMIC_STONE", {"material": mat_name.to_lower()}, loc_v, actor_ents)
					elif mat in [SimWorld.M_LIMESTONE, SimWorld.M_KIMBERLITE, SimWorld.M_BAUXITE]:
						resources["stone"] = int(resources["stone"]) + 1
						spawned = spawn_item("stone", "%s Boulder" % mat_name, mat, x, y, z)
						emit_catalogue_announcement("STRUCK_ECONOMIC_STONE", {"material": mat_name.to_lower()}, loc_v, actor_ents)
					elif mat in [SimWorld.M_RUBY, SimWorld.M_EMERALD, SimWorld.M_SAPPHIRE, SimWorld.M_DIAMOND]:
						spawned = spawn_item("gem", mat_name, mat, x, y, z)
						emit_catalogue_announcement("STRUCK_GEM", {"material": mat_name.to_lower()}, loc_v, actor_ents)
					elif mat in [SimWorld.M_SOIL, SimWorld.M_CLAY, SimWorld.M_YELLOW_SAND, SimWorld.M_RED_SAND, SimWorld.M_WHITE_SAND, SimWorld.M_CAVE_MOSS]:
						# M1 Lane2 VRF-8.5: soil/clay/sand digging yields no
						# boulder/item, no resources, no haul, no announcement
						# (genuine census; sand only via sand-collection zone).
						pass
					else:
						# M1 Lane2 VRF-8.5-stone-boulder-drop-rate UNPINNED
						# interim 25% layer-stone boulder via seeded stream;
						# resources/haul only on spawn. Ore/gem/coal/economic
						# branches above unchanged pending vein-rate evidence.
						if rng_events.next_chance(25):
							resources["stone"] = int(resources["stone"]) + 1
							spawned = spawn_item("stone", "%s Boulder" % mat_name, mat, x, y, z)
					if not spawned.is_empty():
						var sp_pos: Vector3i = _find_stockpile_tile_for_kind(str(spawned["kind"]), _pile_id_at(x, y, z))
						if sp_pos.x >= 0:
							_ensure_job("haul", sp_pos.x, sp_pos.y, sp_pos.z, {"item_id": int(spawned["id"])})
					_wake_neighbors_fluid_temp(x, y, z)
					_check_structural_cave_in(x, y, z, c)
		"dig_up_stair":
			# 12.4/12.28: up-stair hazard-silent (damp no warning; warm interim silent per matrix owner).
			var up_target: int = SimWorld.SHAPE_STAIRS_UPDOWN if world.shape[i] == SimWorld.SHAPE_STAIRS_DOWN else SimWorld.SHAPE_STAIRS_UP
			_complete_stair_carve(c, job, SimWorld.DF_UP_STAIR, up_target, [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_WALL, SimWorld.SHAPE_STAIRS_DOWN], true)
		"dig_down_stair":
			var down_target: int = SimWorld.SHAPE_STAIRS_UPDOWN if world.shape[i] == SimWorld.SHAPE_STAIRS_UP else SimWorld.SHAPE_STAIRS_DOWN
			_complete_stair_carve(c, job, SimWorld.DF_DOWN_STAIR, down_target, [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_STAIRS_UP], false)
		"dig_ud_stair":
			_complete_stair_carve(c, job, SimWorld.DF_UD_STAIR, SimWorld.SHAPE_STAIRS_UPDOWN, [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_WALL], false)
		"dig_up_ramp":
			_complete_stair_carve(c, job, SimWorld.DF_UP_RAMP, SimWorld.SHAPE_RAMP, [SimWorld.SHAPE_WALL], false)
		"remove_stairs":
			_complete_stair_carve(c, job, SimWorld.DF_REMOVE_STAIRS, SimWorld.SHAPE_FLOOR, [SimWorld.SHAPE_STAIRS_UP, SimWorld.SHAPE_STAIRS_UPDOWN, SimWorld.SHAPE_RAMP], true)
		"channel":
			var hazard_c: Dictionary = world.check_warm_damp_stone(x, y, z)
			if bool(hazard_c["warm"]) or bool(hazard_c["damp"]):
				# Safe defaults gated behind VRF_12_4_WARM_STONE and VRF_12_4_DAMP_STONE.
				var hc_lbl: String = str(AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_WARM_STONE["label_id"]) if bool(hazard_c["warm"]) else str(AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_DAMP_STONE["label_id"])
				_cancel_dig_designation_area(x, y, z, SimWorld.DF_CHANNEL, "channel")
				emit_catalogue_announcement(hc_lbl, {}, loc_v, cancel_ents)
			else:
				world.set_shape(x, y, z, SimWorld.SHAPE_OPEN_SPACE)
				world.set_material(x, y, z, SimWorld.M_AIR)
				world.clear_designation_flag(x, y, z, SimWorld.DF_CHANNEL | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
				if z > 0:
					var below_i: int = world.idx(x, y, z - 1)
					if world.shape[below_i] == SimWorld.SHAPE_WALL:
						world.set_shape(x, y, z - 1, SimWorld.SHAPE_RAMP)
						world.set_revealed(x, y, z - 1, true)
				_reveal_from_action(x, y, z, true, false, c)
				_wake_neighbors_fluid_temp(x, y, z)
				add_announcement("%s channeled down at (%d,%d,Z%d)." % [cname, x, y, z], CP437.LIGHT_CYAN, "DIG", loc_v, actor_ents)
				_check_structural_cave_in(x, y, z, c)
		"chop":
			world.set_flora(x, y, z, SimWorld.FLORA_NONE)
			world.set_cleared(x, y, z, true)
			if world.material[i] == SimWorld.M_AIR:
				world.set_material(x, y, z, SimWorld.M_SOIL)
			world.clear_designation_flag(x, y, z, SimWorld.DF_CHOP | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
			resources["wood"] = int(resources["wood"]) + 3
			var log_item: Dictionary = spawn_item("log", "Oak Log", SimWorld.M_WOOD, x, y, z)
			var sp_pos: Vector3i = _find_stockpile_tile_for_kind("wood", _pile_id_at(x, y, z))
			if sp_pos.x >= 0:
				_ensure_job("haul", sp_pos.x, sp_pos.y, sp_pos.z, {"item_id": int(log_item["id"])})
			add_announcement("%s felled a tree (+3 wood) at (%d,%d,Z%d)." % [cname, x, y, z], CP437.LIGHT_GREEN)
			# Safe default gated behind VRF_12_4_TREE_FALL (remains silent until discharged from 0.47.05 evidence).
			if bool(AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_TREE_FALL.get("emit_tree_fall_injury", false)):
				emit_catalogue_announcement(str(AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_TREE_FALL["label_id"]), {}, loc_v, actor_ents)
		"smooth":
			world.set_smoothing(x, y, z, SimWorld.SMOOTH_SMOOTHED)
			world.clear_designation_flag(x, y, z, SimWorld.DF_SMOOTH | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
			add_announcement("%s smoothed %s at (%d,%d,Z%d)." % [cname, GlyphTable.get_material_name(world.material[i]), x, y, z], CP437.WHITE)
		"engrave":
			var qual: int = rng_creatures.next_int(2, 5)
			var subj: String = str(rng_creatures.pick(ENGRAVING_SUBJECTS))
			world.set_smoothing(x, y, z, SimWorld.SMOOTH_ENGRAVED, qual, subj)
			world.clear_designation_flag(x, y, z, SimWorld.DF_ENGRAVE | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
			add_announcement("%s engraved a %s relief at (%d,%d,Z%d)." % [cname, SimWorld.QUALITY_NAMES[qual], x, y, z], CP437.YELLOW)
		"fortify":
			world.set_shape(x, y, z, SimWorld.SHAPE_FORTIFICATION)
			world.clear_designation_flag(x, y, z, SimWorld.DF_FORTIFY | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
			_reveal_from_action(x, y, z, false, false)
			add_announcement("%s carved a fortification at (%d,%d,Z%d)." % [cname, x, y, z], CP437.LIGHT_CYAN)
		"build_wall":
			if int(resources["stone"]) > 0:
				resources["stone"] = int(resources["stone"]) - 1
			world.set_shape(x, y, z, SimWorld.SHAPE_WALL)
			world.set_material(x, y, z, SimWorld.M_STONE_BRICK)
			world.set_constructed(x, y, z, true)
			add_announcement("%s built a stone wall at (%d,%d,Z%d)." % [cname, x, y, z], CP437.WHITE)
		"build_floor":
			if int(resources["stone"]) > 0:
				resources["stone"] = int(resources["stone"]) - 1
			world.set_shape(x, y, z, SimWorld.SHAPE_FLOOR)
			world.set_material(x, y, z, SimWorld.M_STONE_BRICK)
			world.set_constructed(x, y, z, true)
			add_announcement("%s laid stone flooring at (%d,%d,Z%d)." % [cname, x, y, z], CP437.LIGHT_GREY)
		"build_door":
			if int(resources["wood"]) > 0:
				resources["wood"] = int(resources["wood"]) - 1
			spawn_building("door", "Oak Wood Door", SimWorld.M_WOOD, x, y, z)
			add_announcement("%s installed an oak wood door at (%d,%d,Z%d)." % [cname, x, y, z], CP437.BROWN)
		"build_floodgate":
			if int(resources["stone"]) > 0:
				resources["stone"] = int(resources["stone"]) - 1
			spawn_building("floodgate", "Oak Wood Floodgate", SimWorld.M_WOOD, x, y, z)
			add_announcement("%s installed a floodgate at (%d,%d,Z%d)." % [cname, x, y, z], CP437.LIGHT_CYAN)
		"build_hatch":
			if int(resources["stone"]) > 0:
				resources["stone"] = int(resources["stone"]) - 1
			spawn_building("hatch", "Oak Wood Hatch Cover", SimWorld.M_WOOD, x, y, z)
			add_announcement("%s installed a hatch cover at (%d,%d,Z%d)." % [cname, x, y, z], CP437.LIGHT_CYAN)
		"build_workshop":
			if int(resources["stone"]) > 0:
				resources["stone"] = int(resources["stone"]) - 1
			var wtype: String = str(job.get("workshop_type", "mason"))
			var wmat: int = int(job.get("material", SimWorld.M_STONE_BRICK))
			var wname: String = str(GlyphTable.WORKSHOP_PATTERNS.get(wtype, {}).get("name", "Mason's Workshop"))
			var b_ws: Dictionary = spawn_building("workshop", wname, wmat, x, y, z, {"workshop_type": wtype})
			_evict_creatures_from_impassable_footprint(b_ws)
			add_announcement("%s constructed a %s at (%d,%d,Z%d)." % [cname, wname, x, y, z], CP437.LIGHT_CYAN)
		"build_trade_depot":
			if int(resources["wood"]) > 0:
				resources["wood"] = int(resources["wood"]) - 1
			var b_td: Dictionary = spawn_building("trade_depot", "Trade Depot", SimWorld.M_WOOD, x, y, z)
			_evict_creatures_from_impassable_footprint(b_td)
			add_announcement("%s built a 5x5 Trade Depot at (%d,%d,Z%d)." % [cname, x, y, z], CP437.YELLOW)
		"build_farm_plot":
			var fw2: int = clampi(int(job.get("w", 3)), 1, 10)
			var fh2: int = clampi(int(job.get("h", 3)), 1, 10)
			var crop2: String = str(job.get("crop_species", "plump_helmet"))
			var b_fp: Dictionary = spawn_building("farm_plot", "Farm Plot",
				SimWorld.M_SOIL, x, y, z,
				{"w": fw2, "h": fh2, "crop_species": crop2,
					"seasonal_crops": [crop2, crop2, crop2, crop2]})
			normalize_farm_plots()
			_ensure_farm_jobs(b_fp)
			add_announcement("%s built a Farm Plot at (%d,%d,Z%d)." % [cname, x, y, z], CP437.LIGHT_GREEN)
		"make_bed", "make_barrel", "make_blocks", "brew_drink", "prepare_meal":
			production_ok = _complete_workshop_job(c, job)
		"plant_seeds":
			_complete_plant_job(c, job)
		"harvest_crop":
			_complete_harvest_job(c, job)
		"build_furniture":
			var fkind: String = str(job.get("furniture_kind", "bed"))
			var fmat: int = int(job.get("material", -1))
			if fmat < 0:
				if fkind == "throne":
					fmat = SimWorld.M_GOLD
				elif fkind in ["bed", "table", "chair", "cabinet", "chest", "coffer", "display_case", "bookcase", "cage", "gear_assembly", "screw_pump"]:
					fmat = SimWorld.M_WOOD
				elif fkind in ["anvil", "minecart", "restraint", "chain", "armour_stand", "weapon_rack"]:
					fmat = SimWorld.M_IRON
				else:
					fmat = SimWorld.M_STONE_BRICK
			var fname: String = "%s %s" % [GlyphTable.get_material_name(fmat), str(GlyphTable.FURNITURE_TABLE.get(fkind, {}).get("name", fkind.capitalize()))]
			var b_fn: Dictionary = spawn_building(fkind, fname, fmat, x, y, z)
			_evict_creatures_from_impassable_footprint(b_fn)
			add_announcement("%s placed %s at (%d,%d,Z%d)." % [cname, fname, x, y, z], CP437.LIGHT_CYAN)
		"build_bridge":
			if int(resources["wood"]) > 0:
				resources["wood"] = int(resources["wood"]) - 1
			spawn_building("bridge", "Oak Wood Bridge", SimWorld.M_WOOD, x, y, z, {"orientation": "ew"})
			add_announcement("%s built a bridge at (%d,%d,Z%d)." % [cname, x, y, z], CP437.BROWN)
		"build_stairs":
			world.set_shape(x, y, z, SimWorld.SHAPE_STAIRS_UPDOWN)
			_convert_paired_stair(x, y, z - 1, true)
			_convert_paired_stair(x, y, z + 1, false)
			world.set_material(x, y, z, SimWorld.M_GRANITE)
			world.set_constructed(x, y, z, true)
			_reveal_from_action(x, y, z, true, true)
			add_announcement("%s carved up/down stairs at (%d,%d,Z%d)." % [cname, x, y, z], CP437.WHITE)
		"build_ramp":
			world.set_shape(x, y, z, SimWorld.SHAPE_RAMP)
			world.set_material(x, y, z, SimWorld.M_STONE_BRICK)
			world.set_constructed(x, y, z, true)
			_reveal_from_action(x, y, z, false, true)
			add_announcement("%s built a stone ramp at (%d,%d,Z%d)." % [cname, x, y, z], CP437.LIGHT_GREY)
		"build_fortification":
			if int(resources["stone"]) > 0:
				resources["stone"] = int(resources["stone"]) - 1
			world.set_shape(x, y, z, SimWorld.SHAPE_FORTIFICATION)
			world.set_material(x, y, z, SimWorld.M_STONE_BRICK)
			world.set_constructed(x, y, z, true)
			add_announcement("%s built a fortification at (%d,%d,Z%d)." % [cname, x, y, z], CP437.WHITE)

	if jtype in ["slaughter_animal", "geld_animal", "train_war", "train_hunting"]:
		var tgt: Dictionary = get_creature_by_id(int(job.get("target_creature_id", 0)))
		if not tgt.is_empty():
			if jtype == "slaughter_animal":
				tgt["mark_slaughter"] = false
				spawn_item("meat", "%s Meat" % str(tgt.get("species", "animal")).capitalize(), SimWorld.M_WOOD, x, y, z)
				kill_creature(int(tgt["id"]), "slaughtered")
			elif jtype == "geld_animal":
				tgt["gelded"] = true; tgt["mark_geld"] = false
			else:
				tgt["training"] = "war" if jtype == "train_war" else "hunting"
				tgt["training_pending"] = false
				tgt["mark_war" if jtype == "train_war" else "mark_hunting"] = false
				tgt["tameness"] = 100
	if not production_ok:
		# Validation failed at completion: consume nothing, stay queued.
		_release_production_claims(job)
		job["done"] = false
		job["assigned_id"] = 0
		job["retry_after_tick"] = tick + WORKSHOP_WAIT_RETRY_TICKS
	elif bool(job.get("repeat", false)):
		requeue_repeat_job(job)
	else:
		job["done"] = true
	c["job_id"] = 0
	c["state"] = "Idle"
	c["path"] = []


## Classic repeat re-queue rule (Prompt 12.13 Req 5; VRF_12_13_QUEUE_MARKERS):
## Resets progress/assignment, preserves repeat=true (and R marker), and moves job to tail of jobs queue.
func requeue_repeat_job(job: Dictionary) -> bool:
	if job.is_empty() or not bool(job.get("repeat", false)):
		return false
	job["assigned_id"] = 0
	job["progress"] = 0
	job["done"] = false
	job["repeat"] = true
	_sync_job_flag(job, "repeat", true)
	job["retry_after_tick"] = tick + int(JobCancellationCatalogue.SAFE_DEFAULT_VRF_12_13_RETRY_CADENCE["blocked_job_retry_cadence_ticks"].get("default", JobCancellationCatalogue.RETRY_BACKOFF_TICKS))
	var jid: int = int(job.get("id", 0))
	var idx: int = -1
	for i in range(jobs.size()):
		if int(jobs[i].get("id", -1)) == jid:
			idx = i
			break
	if idx >= 0 and idx < jobs.size() - 1:
		var moved: Dictionary = jobs[idx]
		jobs.remove_at(idx)
		jobs.append(moved)
	return true


func can_place_footprint(x: int, y: int, z: int, fw: int, fh: int) -> bool:
	for dy in range(fh):
		for dx in range(fw):
			var tx: int = x + dx
			var ty: int = y + dy
			if not world.in_bounds(tx, ty, z) or world.is_edge_tile(tx, ty):
				return false
			var ti: int = world.idx(tx, ty, z)
			if not world.is_revealed_idx(ti):
				return false
			if world.shape[ti] != SimWorld.SHAPE_FLOOR:
				return false
			if not GlyphTable.is_flora_passable(world.flora[ti]):
				return false
			if not world.get_buildings_at(tx, ty, z).is_empty():
				return false
	return true


func _evict_creatures_from_impassable_footprint(b: Dictionary) -> void:
	var bx: int = int(b.get("x", 0))
	var by: int = int(b.get("y", 0))
	var bz: int = int(b.get("z", 0))
	var bw: int = int(b.get("w", 1))
	var bh: int = int(b.get("h", 1))
	for dy in range(bh):
		for dx in range(bw):
			if GlyphTable.is_building_tile_passable(b, dx, dy):
				continue
			var tx: int = bx + dx
			var ty: int = by + dy
			var cids: Array = world.get_creatures_at(tx, ty, bz).duplicate()
			for cid_v in cids:
				var cr: Dictionary = get_creature_by_id(int(cid_v))
				if cr.is_empty():
					continue
				for r in range(1, 4):
					var moved: bool = false
					for oy in range(-r, r + 1):
						for ox in range(-r, r + 1):
							var nx: int = tx + ox
							var ny: int = ty + oy
							if world.is_passable(nx, ny, bz, buildings_by_id):
								world.move_creature_occupant(int(cr["id"]), tx, ty, bz, nx, ny, bz)
								cr["x"] = nx
								cr["y"] = ny
								cr["path"] = []
								moved = true
								break
						if moved:
							break
					if moved:
						break


func _wake_neighbors_fluid_temp(x: int, y: int, z: int) -> void:
	for dz in range(-1, 2):
		for dy in range(-1, 2):
			for dx in range(-1, 2):
				var nx: int = x + dx
				var ny: int = y + dy
				var nz: int = z + dz
				if world.in_bounds(nx, ny, nz):
					var ni: int = world.idx(nx, ny, nz)
					if world.fluid_type[ni] != SimWorld.F_NONE:
						fluid_queue.append(ni)
					temp_queue.append(ni)


## STEP 3: Maintain and prune job queue deterministically.
func _step_3_update_jobs() -> void:
	var kept: Array[Dictionary] = []
	for j in jobs:
		if not bool(j["done"]):
			kept.append(j)
	jobs = kept


## STEP 4: Deterministic fluid flow (water & magma) with edge river inflow & outflow every 4 ticks.
## Item gravity (falling_object_damage.gd): an
## unsupported, uncarried, uncontained item descends
## DESCENT_PER_TICK z-levels per tick until the tile
## it occupies or the tile below is not open space.
## Landing records last_impact (tick, height,
## creature ids at the impact tile) and routes the
## existing knocked-down-by-falling-item incidental
## report to a creature hit. No hp/wound change is
## made for a landed item: the genuine staged scene
## proved no boulder damage number -- PARTIAL.
func _item_supported(x: int, y: int, z: int) -> bool:
	if not world.in_bounds(x, y, z):
		return true
	if world.shape[world.idx(x, y, z)] \
			!= SimWorld.SHAPE_OPEN_SPACE:
		return true
	if z <= 0:
		return true
	# A floor/ramp/stair tile below is a surface to
	# land on, not support from underneath: the item
	# falls into that tile and rests there. Only a
	# solid wall/fortification top supports from below.
	var below: int = world.shape[world.idx(x, y, z - 1)]
	return below == SimWorld.SHAPE_WALL \
		or below == SimWorld.SHAPE_FORTIFICATION


func _step_falling_items() -> void:
	for it_v in items:
		var it: Dictionary = it_v
		if int(it.get("carried_by", 0)) != 0:
			continue
		var flags: Dictionary = it.get("flags", {})
		if bool(flags.get("in_inventory", false)) \
				or bool(flags.get("in_building", false)) \
				or bool(flags.get("in_chest", false)) \
				or bool(flags.get("removed", false)) \
				or bool(flags.get("encased", false)):
			continue
		var x: int = int(it.get("x", 0))
		var y: int = int(it.get("y", 0))
		var z: int = int(it.get("z", 0))
		# Perf fast path: resting item on a non-open tile is supported.
		if not bool(it.get("falling", false)) and world.in_bounds(x, y, z) \
				and world.shape[world.idx(x, y, z)] != SimWorld.SHAPE_OPEN_SPACE:
			continue
		if _item_supported(x, y, z):
			if bool(it.get("falling", false)):
				_land_falling_item(it, x, y, z)
			continue
		world.remove_item_occupant(x, y, z, int(it["id"]))
		z -= FallingObjectOwner.DESCENT_PER_TICK
		it["z"] = z
		it["falling"] = true
		it["fall_height"] = int(it.get("fall_height", 0)) \
			+ FallingObjectOwner.DESCENT_PER_TICK
		if ItemFlagsOwner.is_valid_flags(flags):
			flags["on_ground"] = false
		world.add_item_occupant(x, y, z, int(it["id"]))
		if _item_supported(x, y, z):
			_land_falling_item(it, x, y, z)


func _land_falling_item(it: Dictionary, x: int,
		y: int, z: int) -> void:
	var height: int = int(it.get("fall_height", 0))
	it["falling"] = false
	it["fall_height"] = 0
	var flags: Dictionary = it.get("flags", {})
	if ItemFlagsOwner.is_valid_flags(flags):
		flags["on_ground"] = true
	var hit_ids: Array = []
	for cid_v in world.get_creatures_at(x, y, z):
		var cid: int = int(cid_v)
		var hit: Dictionary = get_creature_by_id(cid)
		if hit.is_empty() \
				or not bool(hit.get("alive", true)):
			continue
		hit_ids.append(cid)
		record_incidental_unit_event(cid,
			"knocked_down_by_item", "",
			{"item_name": str(it.get("name",
				"a falling object"))})
	it["last_impact"] = {
		"tick": tick,
		"height": height,
		"x": x, "y": y, "z": z,
		"creature_ids": hit_ids,
	}


func _step_4_update_fluids() -> void:
	if tick % 4 != 0:
		return

	# 1) Map-edge river inflow source (north edge y = 0)
	for idx_in in range(world.river_inflow_tiles.size()):
		var p: Vector3i = world.river_inflow_tiles[idx_in]
		var target_d: int = 7 if idx_in == 1 else 5
		var i_top: int = world.idx(p.x, p.y, p.z)
		if world.fluid_type[i_top] != SimWorld.F_WATER or world.fluid_depth[i_top] < target_d:
			var added: int = target_d - (world.fluid_depth[i_top] if world.fluid_type[i_top] == SimWorld.F_WATER else 0)
			world.set_fluid(p.x, p.y, p.z, SimWorld.F_WATER, target_d)
			river_inflow_volume += maxi(1, added)
		else:
			river_inflow_volume += 1
		fluid_queue.append(i_top)
		if p.y + 1 < world.height:
			fluid_queue.append(world.idx(p.x, p.y + 1, p.z))

	# 2) Map-edge river outflow sink (south edge y = height - 1)
	for p in world.river_outflow_tiles:
		var i_bot: int = world.idx(p.x, p.y, p.z)
		if world.fluid_type[i_bot] == SimWorld.F_WATER and world.fluid_depth[i_bot] >= 4:
			world.set_fluid(p.x, p.y, p.z, SimWorld.F_WATER, world.fluid_depth[i_bot] - 1)
			river_outflow_volume += 1
			fluid_queue.append(i_bot)
			if p.y - 1 >= 0:
				fluid_queue.append(world.idx(p.x, p.y - 1, p.z))

	if fluid_queue.is_empty():
		return

	var seen: Dictionary = {}
	var active: Array[int] = []
	for cell_i in fluid_queue:
		if not seen.has(cell_i):
			seen[cell_i] = true
			active.append(cell_i)
	active.sort()
	fluid_queue.clear()

	var max_process: int = mini(active.size(), 200)
	for k in range(max_process):
		var i: int = active[k]
		var ftype: int = world.fluid_type[i]
		var fdepth: int = world.fluid_depth[i]
		if ftype == SimWorld.F_NONE or fdepth <= 0:
			continue

		var pos: Vector3i = world.idx_to_pos(i)
		var x: int = pos.x
		var y: int = pos.y
		var z: int = pos.z

		# 1) Fall down into open space below
		if world.shape[i] == SimWorld.SHAPE_OPEN_SPACE and z > 0:
			var bi: int = world.idx(x, y, z - 1)
			if world.shape[bi] != SimWorld.SHAPE_WALL:
				if world.fluid_type[bi] != SimWorld.F_NONE and world.fluid_type[bi] != ftype:
					_react_water_magma(x, y, z - 1)
					world.set_fluid(x, y, z, ftype, fdepth - 1)
					continue
				if world.fluid_depth[bi] < 7:
					if ftype == SimWorld.F_WATER and world.shape[bi] == SimWorld.SHAPE_FLOOR:
						world.set_vapor(x, y, z - 1, "mist", 1) # waterfall mist (genuine flows)
					world.set_fluid(x, y, z - 1, ftype, world.fluid_depth[bi] + 1)
					world.set_fluid(x, y, z, ftype, fdepth - 1)
					fluid_queue.append(bi)
					fluid_queue.append(i)
					continue

		# 2) Lateral equalization (prefers flowing southward along the river)
		if fdepth >= 2:
			var moved: bool = false
			for d in [Vector2i(0, 1), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, -1)]:
				var nx: int = x + d.x
				var ny: int = y + d.y
				if not world.in_bounds(nx, ny, z):
					continue
				var ni: int = world.idx(nx, ny, z)
				if world.shape[ni] == SimWorld.SHAPE_WALL:
					continue
				if world.has_building_kind_at(nx, ny, z, "door", buildings_by_id):
					continue
				if world.fluid_type[ni] != SimWorld.F_NONE and world.fluid_type[ni] != ftype:
					_react_water_magma(nx, ny, z)
					moved = true
					break
				if world.fluid_depth[ni] + 1 < world.fluid_depth[i]:
					world.set_fluid(nx, ny, z, ftype, world.fluid_depth[ni] + 1)
					world.set_fluid(x, y, z, ftype, world.fluid_depth[i] - 1)
					fluid_queue.append(ni)
					moved = true
					if world.fluid_depth[i] < 2:
						break
			if moved:
				fluid_queue.append(i)


func _react_water_magma(x: int, y: int, z: int) -> void:
	var i: int = world.idx(x, y, z)
	world.set_fluid(x, y, z, SimWorld.F_NONE, 0)
	world.set_shape(x, y, z, SimWorld.SHAPE_WALL)
	world.set_material(x, y, z, SimWorld.M_OBSIDIAN)
	world.set_temperature(x, y, z, PathCostTemperature.celsius_to_urist(220.0))
	world.set_vapor(x, y, z, "steam", 3) # genuine: steam flows on contact (steam-mist-generation)
	temp_queue.append(i)
	add_announcement("Water and magma collided at (%d,%d,Z%d), casting solid obsidian!" % [x, y, z], CP437.LIGHT_RED)


## STEP 5: Deterministic temperature diffusion every 8 ticks.
func _step_5_update_temperature() -> void:
	if not InitConfig.is_temperature_enabled():
		return # [TEMPERATURE:NO] removes per-tick work measurably (14.13)
	if tick % 8 != 0:
		return
	if temp_queue.is_empty():
		return

	var seen: Dictionary = {}
	var active: Array[int] = []
	for cell_i in temp_queue:
		if not seen.has(cell_i):
			seen[cell_i] = true
			active.append(cell_i)
	active.sort()
	temp_queue.clear()

	var max_process: int = mini(active.size(), 160)
	for k in range(max_process):
		var i: int = active[k]
		var pos: Vector3i = world.idx_to_pos(i)
		var x: int = pos.x
		var y: int = pos.y
		var z: int = pos.z

		if world.fluid_type[i] == SimWorld.F_MAGMA and world.fluid_depth[i] > 0:
			world.temperature[i] = PathCostTemperature.MAGMA
		var t_cur: int = world.temperature[i]
		# Magma or extreme heat melts engravings on this tile
		if t_cur >= PathCostTemperature.celsius_to_urist(800.0) and world.tile_engravings.has(i):
			melt_or_deface_engraving(x, y, z, true)
		# Extreme heat / fire destroys flora, leaves ash, and marks tile cleared
		if t_cur >= PathCostTemperature.celsius_to_urist(120.0) and world.flora[i] != SimWorld.FLORA_NONE:
			world.set_flora(x, y, z, SimWorld.FLORA_NONE)
			world.set_cleared(x, y, z, true)
			world.add_contaminant(x, y, z, "ash", 1, CP437.DARK_GREY)
		var diffused: bool = false
		for d in DIRS_4:
			var nx: int = x + d.x
			var ny: int = y + d.y
			if not world.in_bounds(nx, ny, z):
				continue
			var ni: int = world.idx(nx, ny, z)
			var t_nb: int = world.temperature[ni]
			var diff: int = t_cur - t_nb
			if diff >= 16:
				var delta: int = diff / 8
				world.set_temperature(nx, ny, z, t_nb + delta)
				if world.fluid_type[i] != SimWorld.F_MAGMA:
					world.set_temperature(x, y, z, t_cur - (delta / 2))
				temp_queue.append(ni)
				diffused = true
		if diffused or world.fluid_type[i] == SimWorld.F_MAGMA:
			temp_queue.append(i)


func _has_noble() -> bool:
	for c in creatures:
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) == "fortress" \
				and bool(c.get("noble", false)) \
				and bool(c.get("alive", true)):
			return true
	return false


## STEP 6: Periodic fortress events, edge creature traffic, biome plant growth & calendar using rng_events.
func _step_6_update_events() -> void:
	_step_caravans()
	if not acceptance_scene_active:
		_step_stockpile_hauling()
	# -1) Deterministic scripted tick bursts (Prompt 12.10 testing & save/load straddling)
	_drain_scripted_tick_bursts()

	# 0) Missing citizens / corpse discovery (exact 1 classic week) and mandate/demand expiry
	_step_missing_and_corpses()
	_step_mandates_and_petitions()

	# 0a) Season boundary check (hemisphere-aware + tropical wet/dry; save/reload & midnight-pause safe)
	check_season_boundary()

	# 0a2) Surface weather state transitions (respects InitConfig WEATHER, biome, and season; underground still receives surface weather)
	if tick > 0 and tick % 180 == 0 and not acceptance_scene_active:
		_step_weather_simulation()

	# 0a3) Food warning check (FOOD_WARNING only; NO drink warning at any drink level)
	if tick > 0 and tick % 24 == 0 and not acceptance_scene_active:
		check_food_warning()

	# 0b) Periodic biome-driven plant growth (never respawns on cleared tiles or buildings/stockpiles)
	if tick > 0 and tick % 120 == 0 and not acceptance_scene_active:
		_step_biome_plant_growth()

	# 1) Wildlife enters from a map edge (explicit per-species data from CreatureTable)
	if (tick == 30 or (tick > 30 and tick % 160 == 0)) and _count_faction("wildlife") < 4:
		# Step 7: wildlife pool from embark biome/alignment/savagery.
		var pool7: Array = world.local_map.get("fauna_pool", []) \
			if world.local_map.get("fauna_pool") is Array else []
		var sp_id: String = str(rng_events.pick(pool7)) if not pool7.is_empty() \
			else str(rng_events.pick(CreatureTable.WILDLIFE_SPAWN_IDS))
		var sp: Dictionary = CreatureTable.get_species(sp_id)
		var sp_name: String = str(sp.get("name", sp_id.capitalize()))
		var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
		var edge_lbl: String = world.get_edge_name(pos.x, pos.y)
		var wc: Dictionary = _spawn_edge_creature(sp_id, "wildlife", sp_name, "Wildlife", "wildlife_roam", rng_events.next_int(45, 80), pos)
		add_announcement(
			"Wildlife: A %s entered at the %s edge." % [sp_name, edge_lbl], # audit3: genuine announcements never print debug coordinates
			"wildlife",
			"WILDLIFE",
			pos,
			[_make_entity_ref(int(wc["id"]), sp_name, "creature")]
		)

	# 2) Dwarf birth: no periodic demo births. Genuine birth needs a
	# married, pregnant mother (not modelled, not M1); trigger_birth_event
	# remains for explicit staged scenes only. Interim, PARTIAL.

	# 3) Migrant wave arrives at a map edge on the interim
	# seasonal schedule. The schedule is consumed/advanced
	# before the wave fires, so one scheduled wave can never
	# duplicate on later ticks or across save/load.
	if next_migrant_wave_tick > 0 and tick >= next_migrant_wave_tick:
		_schedule_next_migrant_wave()
		trigger_migrants_event("danger" if siege_active else "normal")

	# 4) Noble mandate: only a real noble mandates. No noble in a
	# first-year fort, so no periodic demo mandates. PARTIAL.
	if (tick == 180 or (tick > 180 and tick % 500 == 0)) and _has_noble():
		trigger_mandate_event()

	# 5) Dwarven caravan: seasonal, interim autumn arrival (embark is
	# spring; autumn begins 2 seasons in, then yearly). Genuine exact
	# arrival tick unpinned, PARTIAL. No 540-tick demo caravans.
	if tick >= 201600 and (tick - 201600) % 403200 == 0 \
			and _count_faction("caravan") == 0:
		trigger_caravan_arrival("the Mountainhomes", true)

	# 6) Strange mood: interim population gate 20 (genuine threshold
	# unpinned in shipped text, VERIFY; a 7-dwarf embark must not mood).
	if (tick == 260 or (tick > 260 and tick % 600 == 0)) \
			and _migrant_population_count() >= 20:
		trigger_strange_mood_event()

	# 7) Siege / Invading force arrives at a map edge (classic DF 0.47.05 Goblin 'g'; NO SIEGE label)
	# Interim population gate 80: shipped POP_SIEGE 3 token only, level
	# mapping unpinned (batch 239); first-year small forts are not besieged.
	if (tick == 320 or (tick > 320 and tick % 660 == 0)) \
			and _count_faction("invader") == 0 \
			and _migrant_population_count() >= 80:
		trigger_siege_event()

	if tick % (TICKS_PER_HOUR * HOURS_PER_DAY) == 0:
		# Interim daily supply as real food items at camp,
		# not an abstract counter (M1 Lane 3, PARTIAL).
		spawn_item("food", "plump helmet", SimWorld.M_WOOD, world.camp_x, world.camp_y, world.surface_z, {"quantity": rng_events.next_int(1, 3)})
		_recount_food_resource()


func _has_trade_depot() -> bool:
	for b in buildings:
		if str(b.get("kind", b.get("type", ""))) == "trade_depot":
			return true
	return false


func _get_trade_depot_pos() -> Vector3i:
	for b in buildings:
		if str(b.get("kind", b.get("type", ""))) == "trade_depot":
			return Vector3i(int(b.get("x", world.camp_x)), int(b.get("y", world.camp_y)), int(b.get("z", world.surface_z)))
	return Vector3i(world.camp_x, world.camp_y, world.surface_z)


## Interim cap census (PARTIAL): alive fortress/citizen dwarves.
## Genuine cap census by unit class is unproven (batch 241).
func _migrant_population_count() -> int:
	var n: int = 0
	for c in creatures:
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) in ["fortress", "citizen"] \
				and bool(c.get("alive", true)):
			n += 1
	return n


## Effective migrant ceiling: POPULATION_CAP stops migrant
## waves; STRICT_POPULATION_CAP is the hard ceiling above it
## (monarch arrival may violate both, shipped d_init comment).
func _migrant_effective_cap() -> int:
	return mini(population_cap, strict_population_cap)


## Advance the interim seasonal wave schedule past the current
## tick, skipping a winter arrival (182.18 lead, PARTIAL).
func _schedule_next_migrant_wave() -> void:
	var season_len: int = TickPhaseCalendar.TICKS_PER_SEASON
	var boundary: int = (tick / season_len + 1) * season_len
	if (boundary / season_len) % 4 == 3:
		boundary += season_len
	next_migrant_wave_tick = boundary


## Edge tile with a real path to camp, so the wave can join
## instead of wedging in a terrain pocket. Falls back to the
## last passable edge tile if none of the tries reaches camp
## (blocked-edge behaviour stays PARTIAL, 182.5).
func _pick_reachable_edge_tile() -> Vector3i:
	var fallback: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	for _attempt in range(24):
		var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
		fallback = pos
		if not find_path(pos.x, pos.y, pos.z, world.camp_x,
				world.camp_y, world.surface_z, true, 8192).is_empty():
			return pos
	return fallback


## Real simulation event: migrant wave arrival (normal/danger),
## discouraged, or no-migrants. A wave is a party of adult
## dwarves spawning at one map-edge tile, announced once, then
## pathing to camp and joining as citizens (worker AI, citizen
## flag, profession, needs counters initialised, counted in
## population; eat/drink/sleep jobs then apply as to founders).
## Wave size is interim (see constants), trimmed exactly to
## cap room; at/above the effective cap no wave arrives and
## no announcement fires. Family/children/pets/kit composition
## is unproven and not modelled here (PARTIAL). Never decorates
## migrant lines with a wave-size count.
func trigger_migrants_event(variant: String = "normal") -> Dictionary:
	var v: String = variant.strip_edges().to_lower()
	if v == "none" or v == "no_migrants":
		return emit_catalogue_announcement("D_NO_MIGRANT_ARRIVAL")
	if v == "discouraged":
		return emit_catalogue_announcement("D_MIGRANT_ARRIVAL_DISCOURAGED")
	var pop: int = _migrant_population_count()
	var cap: int = _migrant_effective_cap()
	var room: int = cap - pop
	if room <= 0:
		return {"blocked": "population_cap", "population": pop, "cap": cap}
	var wave_size: int = mini(
		rng_events.next_int(MIGRANT_WAVE_SIZE_MIN_INTERIM,
			MIGRANT_WAVE_SIZE_MAX_INTERIM), room)
	var adult_profs: Array = []
	for prof in PROFESSIONS:
		if not bool(prof.get("noble", false)) \
				and not bool(prof.get("child", false)):
			adult_profs.append(prof)
	var pos: Vector3i = _pick_reachable_edge_tile()
	var wave_id: int = migrant_waves_count + 1
	var ents: Array = []
	for _i in wave_size:
		var prof: Dictionary = rng_events.pick(adult_profs)
		var mname: String = "%s %s" % [str(rng_events.pick(FIRST_NAMES)),
			str(rng_events.pick(SURNAMES))]
		var mc: Dictionary = _spawn_edge_creature("dwarf", "fortress",
			mname, str(prof["name"]), "migrant_enter", 0, pos, {
				"citizen": true,
				"migrant": true,
				"migrant_wave_id": wave_id,
				"arrival_tick": tick,
				"noble": false,
				"child": false,
				"founder": false,
				"nickname": "",
				"custom_profession": "",
				"skills": {},
				"skill_xp": {},
				"age": rng_events.next_int(20, 60),
				# Need counters initialised exactly as the
				# worker lazy defaults (hunger 15 x 450).
				"hunger_counter": 6750,
				"thirst_counter": 0,
				"drowsiness_counter": 0,
			})
		ents.append(_make_entity_ref(int(mc["id"]), mname, "creature"))
	migrant_waves_count = wave_id
	last_migrant_wave_tick = tick
	last_migrant_wave_size = wave_size
	var lbl: String = "D_MIGRANT_ARRIVAL_DANGER" if v == "danger" else "D_MIGRANTS_ARRIVAL"
	var rec: Dictionary = emit_catalogue_announcement(lbl, {}, pos, ents)
	rec["wave_size"] = wave_size
	rec["wave_id"] = wave_id
	rec["population"] = _migrant_population_count()
	return rec


## M1 Lane 6: normalize live caravan records. Old saves have no
## caravans key: empty store, 0 caravans invented. Corrupt fields
## fall back to explicit unknown (entity -1), never a fabricated civ.
func normalize_caravans() -> void:
	var out: Array[Dictionary] = []
	var seen: Dictionary = {}
	for rec in caravans:
		if not rec is Dictionary:
			continue
		var cid: int = int(rec.get("id", 0))
		if cid <= 0 or seen.has(cid):
			cid = next_caravan_id
			while seen.has(cid):
				cid += 1
		seen[cid] = true
		next_caravan_id = maxi(next_caravan_id, cid + 1)
		var party: Array = []
		var raw_party: Variant = rec.get("merchant_ids", [])
		if raw_party is Array:
			for v in raw_party:
				if (v is int or v is float) and int(v) > 0 and not party.has(int(v)):
					party.append(int(v))
		var state: String = str(rec.get("trade_state", "Approaching"))
		if state not in ["Approaching", "Unloading", "Trading", "Departing"]:
			state = "Approaching"
		out.append({
			"id": cid,
			"entity": int(rec.get("entity", -1)),
			"civ_name": str(rec.get("civ_name", "")),
			"trade_state": state,
			"time_remaining": maxi(0, int(rec.get("time_remaining", 0))),
			"arrival_tick": int(rec.get("arrival_tick", 0)),
			"merchant_ids": party,
			"liaison_id": int(rec.get("liaison_id", -1)),
			"depot_state": str(rec.get("depot_state", "")),
		})
	caravans = out


## Origin civ for a caravan visit: offsite_origin first, then launch
## origin_civ, then holdings origin. Absent origin stays entity -1
## explicitly unknown; no Mountainhomes entity is invented.
func _caravan_origin() -> Dictionary:
	if int(offsite_origin.get("civ_id", -1)) >= 0:
		return {"entity": int(offsite_origin["civ_id"]), "civ_name": str(offsite_origin.get("name", ""))}
	var oc: Variant = worldgen_params.get("origin_civ", {})
	if oc is Dictionary:
		var oid: int = int(oc.get("id", oc.get("civ_id", -1)))
		if oid >= 0:
			var oname: String = str(oc.get("name", ""))
			if oname == "":
				oname = str(oc.get("translated", ""))
			return {"entity": oid, "civ_name": oname}
	if holdings_origin_civ_id >= 0:
		return {"entity": holdings_origin_civ_id, "civ_name": ""}
	return {"entity": -1, "civ_name": ""}


func _caravan_record_for_creature(creature_id: int) -> Dictionary:
	for rec in caravans:
		if (rec.get("merchant_ids", []) as Array).has(creature_id) \
				or int(rec.get("liaison_id", -1)) == creature_id:
			return rec
	return {}


## Live tick for caravan records: time_remaining decrements every
## tick (genuine record shape pin), expiry marks Departing, and a
## departed record whose party has left the map is removed.
func _step_caravans() -> void:
	if caravans.is_empty():
		return
	var kept: Array[Dictionary] = []
	for rec in caravans:
		if int(rec.get("time_remaining", 0)) > 0:
			rec["time_remaining"] = int(rec["time_remaining"]) - 1
			if int(rec["time_remaining"]) <= 0 and str(rec.get("trade_state", "")) != "Departing":
				rec["trade_state"] = "Departing"
		if str(rec.get("trade_state", "")) == "Departing":
			var party_live := false
			for pid in rec.get("merchant_ids", []):
				if creatures_by_id.has(int(pid)):
					party_live = true
			if not party_live:
				continue
		kept.append(rec)
	caravans = kept


## Real simulation event: Caravan arrival at map edge, checking depot & wagon accessibility distinctly.
## Distinct states:
##   - no_depot -> emits NEED_DEPOT (caravan cannot unload)
##   - wagons_bypassed_pack_animals_trade -> emits WAGONS_BYPASSED (pack animals still proceed to depot and trade)
##   - accessible -> neither NEED_DEPOT nor WAGONS_BYPASSED fires
func trigger_caravan_arrival(civ_name: String = "the Mountainhomes", wagons_accessible: bool = true) -> Dictionary:
	# M1 Lane 6: merchant-flagged party (Merchant + pack animal) and
	# outpost liaison, with a live caravan record. Composition/goods
	# exactness stays PARTIAL (genuine 12 merchants/799 items).
	var origin: Dictionary = _caravan_origin()
	var entity: int = int(origin.get("entity", -1))
	var origin_name: String = str(origin.get("civ_name", ""))
	if origin_name != "":
		civ_name = origin_name
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var has_depot: bool = _has_trade_depot()
	var depot_state: String = "no_depot" if not has_depot else ("accessible" if wagons_accessible else "wagons_bypassed_pack_animals_trade")
	var party_extra: Dictionary = {
		"civ_name": civ_name,
		"merchant": true,
		"unloaded": false,
		"depot_state": depot_state,
		"pack_animals_still_trade": (depot_state == "wagons_bypassed_pack_animals_trade"),
		"no_depot_wait_ticks": 4,
		"trade_stay_ticks": 0,
	}
	var liaison_extra: Dictionary = party_extra.duplicate(true)
	liaison_extra["merchant"] = false
	liaison_extra["caravan_role"] = "liaison"
	var lc: Dictionary = _spawn_edge_creature("dwarf", "liaison", "%s Liaison" % civ_name, "Liaison", "visit_and_leave", 0, pos, liaison_extra)
	emit_catalogue_announcement("LIAISON_ARRIVAL", {"civ": civ_name}, pos, [_make_entity_ref(int(lc["id"]), str(lc["name"]), "creature")])
	var merchant_extra: Dictionary = party_extra.duplicate(true)
	merchant_extra["caravan_role"] = "merchant"
	var cc: Dictionary = _spawn_edge_creature("dwarf", "caravan", "%s Merchant" % civ_name, "Merchant", "visit_and_leave", 0, pos, merchant_extra)
	var pack_extra: Dictionary = party_extra.duplicate(true)
	pack_extra["caravan_role"] = "pack"
	var pc: Dictionary = _spawn_edge_creature("horse", "caravan", "%s Pack Horse" % civ_name, "Pack Animal", "visit_and_leave", 0, pos, pack_extra)
	var ents: Array = [_make_entity_ref(int(cc["id"]), str(cc["name"]), "creature")]
	caravan_arrivals_count += 1
	caravans.append({
		"id": next_caravan_id,
		"entity": entity,
		"civ_name": civ_name,
		"trade_state": "Approaching",
		"time_remaining": CARAVAN_TIME_REMAINING_INTERIM,
		"arrival_tick": tick,
		"merchant_ids": [int(cc["id"]), int(pc["id"])],
		"liaison_id": int(lc["id"]),
		"depot_state": depot_state,
	})
	next_caravan_id += 1
	var rec: Dictionary = emit_catalogue_announcement("CARAVAN_ARRIVAL", {"civ": civ_name}, pos, ents)
	rec["depot_state"] = depot_state
	if depot_state == "no_depot":
		emit_catalogue_announcement("NEED_DEPOT", {}, null, ents)
	elif depot_state == "wagons_bypassed_pack_animals_trade":
		emit_catalogue_announcement("WAGONS_BYPASSED", {}, null, ents)
	return rec


## Real simulation event: Caravan merchants (or pack animals) reach Trade Depot and begin unloading.
func trigger_caravan_unload(civ_name: String = "the Mountainhomes", pos: Vector3i = Vector3i(-1, -1, -1)) -> Dictionary:
	var p: Vector3i = pos if pos.x >= 0 else _get_trade_depot_pos()
	for rec in caravans:
		if str(rec.get("trade_state", "")) == "Approaching":
			rec["trade_state"] = "Unloading"
	return emit_catalogue_announcement("MERCHANTS_UNLOADING", {"civ": civ_name}, p)


## Real simulation event: Caravan unloading/trading stay finishes and merchants prepare to depart.
func trigger_caravan_leaving_soon(civ_name: String = "the Mountainhomes", pos: Vector3i = Vector3i(-1, -1, -1)) -> Dictionary:
	var p: Vector3i = pos if pos.x >= 0 else _get_trade_depot_pos()
	for rec in caravans:
		rec["trade_state"] = "Departing"
	return emit_catalogue_announcement("CARAVAN_LEAVING_SOON", {"civ": civ_name}, p)


## Real simulation event: Caravan merchants depart across map edge.
func trigger_caravan_departed(civ_name: String = "the Mountainhomes") -> Dictionary:
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	for c in creatures:
		if str(c.get("faction", "")) == "caravan":
			c["civ_name"] = civ_name
			_depart_creature_at_edge(c)
			return announcements[announcements.size() - 1] if not announcements.is_empty() else {}
	return emit_catalogue_announcement("CARAVAN_EMBARKED", {"civ": civ_name}, pos)


## Real simulation event: Liaison arrival at map edge.
func trigger_liaison_arrival(civ_name: String = "the Mountainhomes") -> Dictionary:
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var lc: Dictionary = _spawn_edge_creature("dwarf", "liaison", "%s Liaison" % civ_name, "Liaison", "wildlife_roam", 80, pos, {
		"civ_name": civ_name,
	})
	return emit_catalogue_announcement("LIAISON_ARRIVAL", {"civ": civ_name}, pos, [_make_entity_ref(int(lc["id"]), str(lc["name"]), "creature")])


## Real simulation event: Liaison departs across map edge.
func trigger_liaison_departure(civ_name: String = "the Mountainhomes") -> Dictionary:
	for c in creatures:
		if str(c.get("faction", "")) == "liaison":
			c["civ_name"] = civ_name
			_depart_creature_at_edge(c)
			return announcements[announcements.size() - 1] if not announcements.is_empty() else {}
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	return emit_catalogue_announcement("LIAISON_DEPARTED", {"civ": civ_name}, pos)


## Real simulation event: Diplomat or Trade Diplomat arrival at map edge.
func trigger_diplomat_arrival(civ_name: String = "the Elven Forest", is_trade: bool = false) -> Dictionary:
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var prof: String = "Trade Diplomat" if is_trade else "Diplomat"
	var dc: Dictionary = _spawn_edge_creature("dwarf", "diplomat", "%s %s" % [civ_name, prof], prof, "wildlife_roam", 80, pos, {
		"civ_name": civ_name,
		"is_trade_diplomat": is_trade,
	})
	var lbl: String = "TRADE_DIPLOMAT_ARRIVAL" if is_trade else "DIPLOMAT_ARRIVAL"
	return emit_catalogue_announcement(lbl, {"civ": civ_name}, pos, [_make_entity_ref(int(dc["id"]), str(dc["name"]), "creature")])


## Real simulation event: Monarch or hasty monarch arrival at map edge.
func trigger_monarch_arrival(monarch_name: String = "Datan Ironcrown", hasty: bool = false) -> Dictionary:
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var mc: Dictionary = _spawn_edge_creature("dwarf", "fortress", monarch_name, "Monarch", "migrant_enter", 0, pos, {"noble": true})
	var lbl: String = "MONARCH_ARRIVAL_HASTY" if hasty else "MONARCH_ARRIVAL"
	return emit_catalogue_announcement(lbl, {"name": monarch_name}, pos, [_make_entity_ref(int(mc["id"]), monarch_name, "creature")])


## Real simulation event: Guest arrival (single GUEST_ARRIVAL label; guest departure is SILENT).
func trigger_guest_arrival(guest_name: String = "Asob Rimtar", profession: String = "Poet") -> Dictionary:
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var gc: Dictionary = _spawn_edge_creature("dwarf", "visitor", guest_name, profession, "wildlife_roam", 60, pos)
	return emit_catalogue_announcement(
		"GUEST_ARRIVAL",
		{"name": guest_name, "Profession": profession},
		pos,
		[_make_entity_ref(int(gc["id"]), guest_name, "creature")]
	)


## Real simulation event: Ambush / thief / snatcher / gremlin discovery on map.
func trigger_ambush_event(kind: String = "thief") -> Dictionary:
	var k: String = kind.strip_edges().to_lower()
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var sp_id: String = "goblin"
	var cname: String = str(rng_events.pick(INVADER_NAMES))
	var label_id: String = "AMBUSH_THIEF"
	match k:
		"thief":
			label_id = "AMBUSH_THIEF"
		"snatcher":
			label_id = "AMBUSH_SNATCHER"
		"gremlin", "mischievous":
			label_id = "AMBUSH_MISCHIEVOUS"
		"ambusher":
			label_id = "AMBUSH_AMBUSHER"
		"ambusher_nature":
			label_id = "AMBUSH_AMBUSHER_NATURE"
		"caravan_ambush":
			label_id = "CARAVAN_AMBUSH"
		_:
			label_id = "AMBUSH_OTHER"
	var ac: Dictionary = _spawn_edge_creature(sp_id, "invader", cname, k.capitalize(), "invader_raid", 65, pos, {"hostile": true})
	return emit_catalogue_announcement(label_id, {}, pos, [_make_entity_ref(int(ac["id"]), cname, "creature")])


## Real simulation event: Forgotten Beast becomes visible (28F measured:
## cavern arrivals with unseen tiles fired no announcement; announce is on
## visibility, R19 fb_announce_on_spawn=false). Caller must fire this on
## first visibility, not on cavern-edge arrival.
func trigger_forgotten_beast_event(
	fb_name: String = "Asmel Uristmoth",
	description: String = "A towering feathered quadruped.",
	beware: String = "Beware its deadly dust!"
) -> Dictionary:
	var cavern_z: int = clampi(world.surface_z - 6, 1, world.depth - 1)
	var pos: Vector3i = Vector3i(1, 1, cavern_z)
	var fb: Dictionary = _spawn_edge_creature("goblin", "invader", fb_name, "Forgotten Beast", "invader_raid", 90, pos, {"hostile": true})
	return emit_catalogue_announcement(
		"MEGABEAST_ARRIVAL",
		{"name": fb_name, "description": description, "beware": beware},
		pos,
		[_make_entity_ref(int(fb["id"]), fb_name, "creature")]
	)


## Real simulation event: Undead rising / necromancer attack.
func trigger_undead_event() -> Dictionary:
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var uc: Dictionary = _spawn_edge_creature("goblin", "invader", "Animated Corpse", "Undead", "invader_raid", 80, pos, {"hostile": true})
	return emit_catalogue_announcement("UNDEAD_ATTACK", {}, pos, [_make_entity_ref(int(uc["id"]), str(uc["name"]), "creature")])


## Real simulation event: World historical era transition (cross-ref insert 12.11).
func trigger_era_change_event(era_name: String = "Myth") -> Dictionary:
	return emit_catalogue_announcement("ERA_CHANGE", {"era": era_name})


## Real simulation event: an adult fortress dwarf gives birth to a Dwarven Baby at their exact tile.
## Emits BIRTH_CITIZEN with "<name>, <Profession> has given birth to a <species>."
func trigger_birth_event(mother_id: int = 0) -> Dictionary:
	var parent: Dictionary = get_creature_by_id(mother_id) if mother_id > 0 else {}
	if parent.is_empty():
		var adults: Array[Dictionary] = []
		for c in creatures:
			if str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress" and not bool(c.get("child", false)):
				adults.append(c)
		if adults.is_empty():
			return {}
		parent = rng_events.pick(adults)
	var px: int = int(parent["x"])
	var py: int = int(parent["y"])
	var pz: int = int(parent["z"])
	var pname: String = str(parent["name"])
	var pprof: String = AnnouncementCatalogue.resolve_unit_profession(parent)
	var parts: PackedStringArray = pname.split(" ")
	var surname: String = parts[parts.size() - 1] if parts.size() > 1 else str(rng_events.pick(SURNAMES))
	var child_name: String = "%s %s" % [str(rng_events.pick(FIRST_NAMES)), surname]
	var child: Dictionary = spawn_creature("dwarf", child_name, "Dwarven Baby", "fortress", "worker", Vector3i(px, py, pz), {
		"child": true,
		"age_stage": "baby",
		"parent_id": int(parent["id"]),
	})
	return emit_catalogue_announcement(
		"BIRTH_CITIZEN",
		{"name": pname, "Profession": pprof, "species": "boy" if (int(child["id"]) % 2 == 0) else "girl"},
		Vector3i(px, py, pz),
		[
			_make_entity_ref(int(parent["id"]), pname, "creature"),
			_make_entity_ref(int(child["id"]), child_name, "creature"),
		]
	)


## Real simulation event: a tame fortress animal gives birth (distinct from citizen & wild births).
func trigger_animal_birth_event(mother_id: int = 0, litter_count: int = 1) -> Dictionary:
	var mother: Dictionary = get_creature_by_id(mother_id) if mother_id > 0 else {}
	if mother.is_empty():
		for c in creatures:
			if str(c.get("species", "")) != "dwarf" and (str(c.get("faction", "")) == "fortress" or bool(c.get("tame", false))):
				mother = c
				break
	if mother.is_empty():
		return {}
	var mx: int = int(mother["x"])
	var my: int = int(mother["y"])
	var mz: int = int(mother["z"])
	var sp_id: String = str(mother.get("species", "dog"))
	var mname: String = str(mother.get("name", sp_id.capitalize()))
	var cnt: int = maxi(1, litter_count)
	var ents: Array = [_make_entity_ref(int(mother["id"]), mname, "creature")]
	for _i in range(cnt):
		var pup: Dictionary = spawn_creature(sp_id, sp_id.capitalize(), "Animal", "fortress", "livestock", Vector3i(mx, my, mz), {"tame": true})
		ents.append(_make_entity_ref(int(pup["id"]), str(pup["name"]), "creature"))
	var sp_lbl: String = sp_id if cnt == 1 else ("%ss" % sp_id)
	return emit_catalogue_announcement("BIRTH_ANIMAL", {"name": mname, "count": cnt, "species": sp_lbl}, Vector3i(mx, my, mz), ents)


## Real simulation event: a wild creature gives birth (distinct from citizen & tame animal births).
func trigger_wild_birth_event(species_id: String = "deer") -> Dictionary:
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var sp: Dictionary = CreatureTable.get_species(species_id)
	var sp_name: String = str(sp.get("name", species_id.capitalize())).to_lower()
	var wc: Dictionary = spawn_creature(species_id, sp_name.capitalize(), "Wildlife", "wildlife", "wildlife_roam", pos, {"tame": false})
	return emit_catalogue_announcement("BIRTH_WILD", {"species": sp_name}, pos, [_make_entity_ref(int(wc["id"]), str(wc["name"]), "creature")])


## Real simulation event: grows a unit from baby -> child or child -> adult.
## Fires BABY_GROWN_TO_CHILD or CHILD_GROWN_TO_ADULT strictly on the actual stage transition.
func advance_unit_growth(cid: int) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var stage: String = str(c.get("age_stage", "child" if bool(c.get("child", false)) else "adult"))
	var cname: String = str(c["name"])
	var old_prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	var ents: Array = [_make_entity_ref(cid, cname, "creature")]
	if stage == "baby":
		c["age_stage"] = "child"
		c["child"] = true
		c["profession"] = "Dwarven Child"
		return emit_catalogue_announcement("BABY_GROWN_TO_CHILD", {"name": cname, "Profession": old_prof}, loc_v, ents)
	elif stage == "child":
		c["age_stage"] = "adult"
		c["child"] = false
		c["profession"] = "Peasant"
		c["color"] = CreatureTable.resolve_dwarf_profession_color(c, false)
		return emit_catalogue_announcement("CHILD_GROWN_TO_ADULT", {"name": cname, "Profession": old_prof}, loc_v, ents)
	return {}


## Real simulation event: two adult fortress citizens marry.
func trigger_marriage_event(cid_a: int, cid_b: int) -> Dictionary:
	var ca: Dictionary = get_creature_by_id(cid_a)
	var cb: Dictionary = get_creature_by_id(cid_b)
	if ca.is_empty() or cb.is_empty() or cid_a == cid_b:
		return {}
	ca["spouse_id"] = cid_b
	cb["spouse_id"] = cid_a
	var na: String = str(ca["name"])
	var pa: String = AnnouncementCatalogue.resolve_unit_profession(ca)
	var nb: String = str(cb["name"])
	var pb: String = AnnouncementCatalogue.resolve_unit_profession(cb)
	var loc_v: Vector3i = Vector3i(int(ca["x"]), int(ca["y"]), int(ca["z"]))
	return emit_catalogue_announcement(
		"DWARF_MARRIED",
		{"name": na, "Profession": pa, "spouse": nb, "SpouseProfession": pb},
		loc_v,
		[_make_entity_ref(cid_a, na, "creature"), _make_entity_ref(cid_b, nb, "creature")]
	)


## Real simulation event: changes a citizen's profession.
## Fires PROFESSION_CHANGED ONLY when the profession actually changes (never on no-op labour reassignment).
func change_unit_profession(cid: int, new_profession: String) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	var np: String = new_profession.strip_edges()
	if c.is_empty() or np.is_empty():
		return {}
	var old_prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	if old_prof == np:
		return {}
	c["profession"] = np
	c["color"] = CreatureTable.resolve_dwarf_profession_color(c, false)
	var cname: String = str(c["name"])
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement(
		"PROFESSION_CHANGED",
		{"name": cname, "OldProfession": old_prof, "NewProfession": np},
		loc_v,
		[_make_entity_ref(cid, cname, "creature")]
	)


## Real simulation event: citizen <-> soldier military transition.
## Fires CITIZEN_BECOMES_SOLDIER or SOLDIER_BECOMES_CITIZEN ONLY on an actual state transition.
func set_unit_military_status(cid: int, make_soldier: bool, military_profession: String = "Recruit") -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var cur_mil: bool = bool(c.get("military", false))
	if cur_mil == make_soldier:
		return {}
	var cname: String = str(c["name"])
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	var ents: Array = [_make_entity_ref(cid, cname, "creature")]
	if make_soldier:
		var civ_prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
		c["civilian_profession"] = civ_prof
		c["military"] = true
		c["profession"] = military_profession
		c["color"] = CreatureTable.resolve_dwarf_profession_color(c, false)
		return emit_catalogue_announcement(
			"CITIZEN_BECOMES_SOLDIER",
			{"name": cname, "Profession": civ_prof, "MilitaryProfession": military_profession},
			loc_v,
			ents
		)
	else:
		var mil_prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
		var civ_prof: String = str(c.get("civilian_profession", "Peasant"))
		c["military"] = false
		c["profession"] = civ_prof
		c["color"] = CreatureTable.resolve_dwarf_profession_color(c, false)
		return emit_catalogue_announcement(
			"SOLDIER_BECOMES_CITIZEN",
			{"name": cname, "MilitaryProfession": mil_prof, "Profession": civ_prof},
			loc_v,
			ents
		)


## --- Entity positions/assignments (entity_positions.gd) ---
## Live nobles/administrators state: genuine group/civ position
## tables, assignments filled at embark (expedition leader) and
## by appointment, population gates, precedence title sync,
## vacancy on death, bookkeeper records precision.
func _ensure_entity_positions() -> void:
	if entity_positions_state.is_empty():
		var leader_cid := -1
		for c in creatures:
			if bool(c.get("expedition_leader", false)):
				leader_cid = int(c["id"])
				break
		entity_positions_state = EntityPositionsOwner.make_state(
			leader_cid, "King Thob Hammerdeep")


func citizen_population() -> int:
	var n := 0
	for c in creatures:
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) in ["fortress", "citizen"] \
				and bool(c.get("alive", true)) and not bool(c.get("child", false)):
			n += 1
	return n


## Manager-validation denominator, measured genuine (batch 28C):
## citizens total including children and babies, any sapient
## species (a human citizen counts); non-citizen visitors do not
## count. Distinct from citizen_population() above (adult dwarves,
## position gates). Instant validation below threshold 20.
func manager_validation_population_count() -> int:
	var n := 0
	for c in creatures:
		if not bool(c.get("alive", true)):
			continue
		var citizen: bool = bool(c.get("citizen", false)) \
				or (str(c.get("faction", "")) in ["fortress", "citizen"] \
				and str(c.get("species", "")) \
				in UnitListPrecedenceOwner.CITIZEN_SPECIES)
		if citizen:
			n += 1
	return R16Owner.manager_validation_population(n)


func manager_instant_validation_now() -> bool:
	return R16Owner.manager_instant_validation(
		manager_validation_population_count())


func position_holder(code: String, scope: String = "group") -> Dictionary:
	_ensure_entity_positions()
	var asg := EntityPositionsOwner.assignment_for_code(
		entity_positions_state, scope, code)
	if asg.is_empty():
		return {}
	var cid: int = int(asg.get("creature_id", -1))
	if cid > 0:
		return get_creature_by_id(cid)
	return {}


func _sync_position_title(cid: int) -> void:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return
	var best := EntityPositionsOwner.highest_position_held(
		entity_positions_state, cid)
	if best.is_empty():
		if not bool(c.get("monarch", false)):
			c["noble"] = false
			c["noble_title"] = ""
	else:
		c["noble"] = true
		c["noble_title"] = str(best.get("name", "")).capitalize()


## Appoint a citizen to a group position by code (MANAGER,
## BOOKKEEPER, BROKER, ...). Enforces genuine population gates.
func appoint_position(code: String, cid: int, force: bool = false) -> Dictionary:
	_ensure_entity_positions()
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty() or not bool(c.get("alive", true)):
		return {"ok": false, "reason": "unknown_creature"}
	var res: Dictionary = EntityPositionsOwner.appoint(
		entity_positions_state, code, cid, citizen_population(), force)
	if bool(res.get("ok", false)):
		_sync_position_title(cid)
		var displaced: int = int(res.get("displaced_creature_id", -1))
		if displaced > 0:
			_sync_position_title(displaced)
	return res


func vacate_position(code: String) -> Dictionary:
	_ensure_entity_positions()
	var res: Dictionary = EntityPositionsOwner.vacate(
		entity_positions_state, code)
	if bool(res.get("ok", false)):
		var displaced: int = int(res.get("displaced_creature_id", -1))
		if displaced > 0:
			_sync_position_title(displaced)
	return res


func bookkeeper_desired_precision() -> int:
	_ensure_entity_positions()
	return int(entity_positions_state.get("bookkeeper", {}).get(
		"desired_precision", EntityPositionsOwner.PRECISION_MIN))


func bookkeeper_current_precision() -> int:
	_ensure_entity_positions()
	return int(entity_positions_state.get("bookkeeper", {}).get(
		"current_precision", EntityPositionsOwner.PRECISION_MIN))


func set_bookkeeper_desired_precision(level: int) -> int:
	_ensure_entity_positions()
	var bk: Dictionary = entity_positions_state["bookkeeper"]
	bk["desired_precision"] = clampi(level,
		EntityPositionsOwner.PRECISION_MIN,
		EntityPositionsOwner.PRECISION_MAX)
	return int(bk["desired_precision"])


## Per-tick positions upkeep: dead/departed holders vacate their
## assignments; an appointed bookkeeper raises current records
## precision toward desired (rate interim, VERIFY -- genuine
## office/UpdateStockpileRecords job flow not simulated yet).
func _step_entity_positions() -> void:
	_ensure_entity_positions()
	var grp: Dictionary = entity_positions_state.get("group", {})
	for a in grp.get("assignments", []):
		var cid: int = int(a.get("creature_id", -1))
		if cid > 0:
			var c: Dictionary = get_creature_by_id(cid)
			if c.is_empty() or not bool(c.get("alive", true)):
				EntityPositionsOwner.vacate_creature(
					entity_positions_state, cid)
	var bk: Dictionary = entity_positions_state.get("bookkeeper", {})
	var desired: int = int(bk.get("desired_precision", 1))
	var current: int = int(bk.get("current_precision", 1))
	if current < desired and not position_holder("BOOKKEEPER").is_empty():
		var work: int = int(bk.get("precision_work_ticks", 0)) + 1
		if work >= EntityPositionsOwner.PRECISION_TICKS_PER_LEVEL:
			bk["current_precision"] = current + 1
			work = 0
		bk["precision_work_ticks"] = work
	elif current > desired:
		bk["current_precision"] = desired
		bk["precision_work_ticks"] = 0
	# Manager validation cycle (~1645 ticks, batch 28C measured):
	# below population 20 orders validate with no manager job and
	# no office travel; at/above 20 there is no instant validation
	# and the office-visit path is not simulated yet (PARTIAL).
	if tick > 0 and tick % R16Owner.MANAGER_VALIDATION_CYCLE_TICKS_APPROX == 0 \
			and manager_instant_validation_now() \
			and not position_holder("MANAGER").is_empty():
		for wo in work_orders:
			if not bool(wo.get("validated", false)):
				wo["validated"] = true


## Real simulation events: Elections, Succession, Barony Elevation, Petitions, and Rumours.
func trigger_mayor_election(cid: int, opts: Dictionary = {}) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var old_prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var prev_mayor_id: int = int(opts.get("incumbent_id", 0))
	var exp_leader_id: int = int(opts.get("expedition_leader_id", 0))
	var in_nobles_menu: bool = bool(opts.get("in_nobles_menu", false))
	if prev_mayor_id > 0 and prev_mayor_id != cid:
		var inc: Dictionary = get_creature_by_id(prev_mayor_id)
		if not inc.is_empty() and str(inc.get("noble_title", "")) == "Mayor":
			inc["noble_title"] = ""
	if exp_leader_id > 0 and exp_leader_id != cid:
		var el: Dictionary = get_creature_by_id(exp_leader_id)
		if not el.is_empty() and str(el.get("noble_title", "")) == "Expedition Leader":
			el["noble_title"] = ""
	c["noble"] = true
	c["noble_title"] = "Mayor"
	# Live assignment: mayor office replaces expedition leader.
	appoint_position("MAYOR", cid, true)
	var leader_holder: Dictionary = position_holder("EXPEDITION_LEADER")
	if not leader_holder.is_empty():
		vacate_position("EXPEDITION_LEADER")
		_sync_position_title(int(leader_holder["id"]))
	c["noble"] = true
	c["noble_title"] = "Mayor"
	var cname: String = str(c["name"])
	var rec: Dictionary = emit_catalogue_announcement("MAYOR_ELECTED", {"name": cname, "Profession": old_prof}, Vector3i(int(c["x"]), int(c["y"]), int(c["z"])), [_make_entity_ref(cid, cname, "creature")])
	if not rec.is_empty():
		rec["in_nobles_menu"] = in_nobles_menu
		rec["incumbent_defeated"] = (prev_mayor_id > 0 and prev_mayor_id != cid)
		rec["expedition_leader_stepped_down"] = (exp_leader_id > 0 and exp_leader_id != cid)
		rec["demands_and_rooms_active"] = true
	return rec


func trigger_position_succession(cid: int, position_title: String = "Baron") -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var old_prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	c["noble"] = true
	c["noble_title"] = position_title
	# Live assignment write: group office by name, else civ
	# land-holder office (baron/count/duke) assignment record.
	_ensure_entity_positions()
	var code: String = position_title.strip_edges().to_upper().replace(" ", "_")
	if not EntityPositionsOwner.position_by_code(
			entity_positions_state, "group", code).is_empty():
		appoint_position(code, cid, true)
	elif not EntityPositionsOwner.position_by_code(
			entity_positions_state, "civ", code).is_empty():
		var civ: Dictionary = entity_positions_state["civ"]
		var pos: Dictionary = EntityPositionsOwner.position_by_code(
			entity_positions_state, "civ", code)
		var found := false
		for a in civ.get("assignments", []):
			if int(a.get("position_id", -1)) == int(pos["id"]):
				a["creature_id"] = cid
				a["histfig_name"] = str(c["name"])
				found = true
		if not found:
			(civ["assignments"] as Array).append({
				"id": int(civ.get("next_assignment_id", 0)),
				"position_id": int(pos["id"]), "creature_id": cid,
				"histfig_name": str(c["name"]), "squad_id": -1})
			civ["next_assignment_id"] = int(civ.get("next_assignment_id", 0)) + 1
	c["noble"] = true
	c["noble_title"] = position_title
	var cname: String = str(c["name"])
	return emit_catalogue_announcement("FORT_POSITION_SUCCESSION", {"name": cname, "Profession": old_prof, "position": position_title}, Vector3i(int(c["x"]), int(c["y"]), int(c["z"])), [_make_entity_ref(cid, cname, "creature")])


func trigger_monarch_succession(cid: int, civ_name: String = "the Mountainhomes") -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var old_prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	c["noble"] = true
	c["monarch"] = true
	c["noble_title"] = "Monarch"
	# Live civ MONARCH assignment now held by this creature.
	_ensure_entity_positions()
	var masg: Dictionary = EntityPositionsOwner.assignment_for_code(
		entity_positions_state, "civ", "MONARCH")
	if not masg.is_empty():
		masg["creature_id"] = cid
		masg["histfig_name"] = str(c["name"])
	var cname: String = str(c["name"])
	return emit_catalogue_announcement("MONARCH_SUCCESSION", {"name": cname, "Profession": old_prof, "civ": civ_name}, Vector3i(int(c["x"]), int(c["y"]), int(c["z"])), [_make_entity_ref(cid, cname, "creature")])


func trigger_barony_elevation(cid: int, tier: String = "barony") -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var cname: String = str(c["name"])
	var t: String = tier.strip_edges().to_lower()
	var lbl: String = "LAND_ELEVATED_STATUS" if (t == "duchy" or t == "county") else "BARON_ELEVATED"
	return emit_catalogue_announcement(lbl, {"fortress": fortress_name, "name": cname, "Profession": prof, "tier": t}, null, [_make_entity_ref(cid, cname, "creature")])


func trigger_petition_event(visitor_cid: int, petition_text: String = "residency at the tavern") -> Dictionary:
	var c: Dictionary = get_creature_by_id(visitor_cid)
	if c.is_empty():
		return {}
	var pid: int = next_petition_id
	next_petition_id += 1
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	petitions.append({
		"id": pid,
		"visitor_id": visitor_cid,
		"visitor_name": cname,
		"visitor_profession": prof,
		"text": petition_text,
		"due_tick": tick + 600,
		"resolved": false,
	})
	return emit_catalogue_announcement("PETITION_RECEIVED", {"name": cname, "Profession": prof, "petition": petition_text}, Vector3i(int(c["x"]), int(c["y"]), int(c["z"])), [_make_entity_ref(visitor_cid, cname, "creature")])


func ignore_petition(petition_id: int) -> Dictionary:
	for p in petitions:
		if int(p.get("id", 0)) == petition_id and not bool(p.get("resolved", false)):
			p["resolved"] = true
			return emit_catalogue_announcement("PETITION_IGNORED", {"name": str(p["visitor_name"]), "Profession": str(p["visitor_profession"])}, null, [_make_entity_ref(int(p["visitor_id"]), str(p["visitor_name"]), "creature")])
	return {}


func trigger_rumour_event(visitor_cid: int, rumour_text: String = "a goblin army marches in the north") -> Dictionary:
	var c: Dictionary = get_creature_by_id(visitor_cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	return emit_catalogue_announcement("RUMOUR_ARRIVED", {"name": cname, "Profession": prof, "rumour": rumour_text}, Vector3i(int(c["x"]), int(c["y"]), int(c["z"])), [_make_entity_ref(visitor_cid, cname, "creature")])


## Real simulation events: Pet adoption, pet loss, animal training, training knowledge, and wild reversion.
func adopt_pet(owner_cid: int, pet_cid: int) -> Dictionary:
	var owner: Dictionary = get_creature_by_id(owner_cid)
	var pet: Dictionary = get_creature_by_id(pet_cid)
	if owner.is_empty() or pet.is_empty():
		return {}
	pet["owner_id"] = owner_cid
	pet["tame"] = true
	var oname: String = str(owner["name"])
	var oprof: String = AnnouncementCatalogue.resolve_unit_profession(owner)
	var pname: String = str(pet["name"])
	return emit_catalogue_announcement(
		"PET_ADOPTED",
		{"name": oname, "Profession": oprof, "pet": pname},
		Vector3i(int(owner["x"]), int(owner["y"]), int(owner["z"])),
		[_make_entity_ref(owner_cid, oname, "creature"), _make_entity_ref(pet_cid, pname, "creature")]
	)


func lose_pet(owner_cid: int, pet_cid: int) -> Dictionary:
	var owner: Dictionary = get_creature_by_id(owner_cid)
	var pet: Dictionary = get_creature_by_id(pet_cid)
	if owner.is_empty() or pet.is_empty():
		return {}
	pet["owner_id"] = 0
	var oname: String = str(owner["name"])
	var oprof: String = AnnouncementCatalogue.resolve_unit_profession(owner)
	var pname: String = str(pet["name"])
	return emit_catalogue_announcement(
		"PET_LOST",
		{"name": oname, "Profession": oprof, "pet": pname},
		Vector3i(int(owner["x"]), int(owner["y"]), int(owner["z"])),
		[_make_entity_ref(owner_cid, oname, "creature"), _make_entity_ref(pet_cid, pname, "creature")]
	)


func train_animal(trainer_cid: int, animal_cid: int, training_level: String = "war") -> Dictionary:
	var trainer: Dictionary = get_creature_by_id(trainer_cid)
	var animal: Dictionary = get_creature_by_id(animal_cid)
	if trainer.is_empty() or animal.is_empty():
		return {}
	animal["tame"] = true
	animal["faction"] = "fortress"
	animal["training"] = training_level
	var tname: String = str(trainer["name"])
	var tprof: String = AnnouncementCatalogue.resolve_unit_profession(trainer)
	var aname: String = str(animal["name"])
	var sp_id: String = str(animal.get("species", "animal"))
	var loc_v: Vector3i = Vector3i(int(animal["x"]), int(animal["y"]), int(animal["z"]))
	var ents: Array = [_make_entity_ref(trainer_cid, tname, "creature"), _make_entity_ref(animal_cid, aname, "creature")]
	var rec: Dictionary = emit_catalogue_announcement("ANIMAL_TRAINED", {"name": tname, "Profession": tprof, "animal": aname}, loc_v, ents)
	if not known_trained_species.has(sp_id):
		known_trained_species[sp_id] = true
		emit_catalogue_announcement("TRAINING_KNOWLEDGE_GAINED", {"name": tname, "Profession": tprof, "species": sp_id}, loc_v, ents)
	return rec


func revert_animal_to_wild(animal_cid: int) -> Dictionary:
	var animal: Dictionary = get_creature_by_id(animal_cid)
	if animal.is_empty():
		return {}
	animal["tame"] = false
	animal["training"] = ""
	animal["faction"] = "wildlife"
	var aname: String = str(animal["name"])
	return emit_catalogue_announcement("ANIMAL_REVERTED_WILD", {"animal": aname}, Vector3i(int(animal["x"]), int(animal["y"]), int(animal["z"])), [_make_entity_ref(animal_cid, aname, "creature")])


## Real simulation event: a hostile goblin siege force arrives at a passable surface map edge.
## Per Prompt 12.2 Req 3: there is NO SIEGE label in 0.47.05 announcements.txt; uses canonical goblin
## text via SIEGE_MECHANISM_VERIFY (hardcoded BOX modal, cross-ref insert 321.7) without shipping a SIEGE ID.
func trigger_siege_event() -> Dictionary:
	var pos: Vector3i = _pick_passable_edge_tile(rng_events, world.surface_z)
	var count: int = rng_events.next_int(2, 3)
	var ents: Array = []
	for k in range(count):
		var iname: String = str(rng_events.pick(INVADER_NAMES))
		var gx: int = clampi(pos.x + (k if pos.x < world.width - 2 else -k), 0, world.width - 1)
		var gy: int = clampi(pos.y, 0, world.height - 1)
		var gpos: Vector3i = Vector3i(gx, gy, pos.z) if world.is_passable(gx, gy, pos.z, buildings_by_id) else pos
		var inv: Dictionary = _spawn_edge_creature("goblin", "invader", iname, "Invader", "invader_raid", rng_events.next_int(55, 85), gpos, {"hostile": true})
		ents.append(_make_entity_ref(int(inv["id"]), iname, "creature"))
	siege_active = true
	var siege_routing: Dictionary = {
		"a_display": false,
		"d_display": true,
		"pause": true,
		"recenter": false,
		"box": true,
		"ucr": false,
		"ucr_a": false,
		"alert": true,
	}
	return add_announcement(
		str(AnnouncementCatalogue.SIEGE_MECHANISM_VERIFY["canonical_goblin_text"]),
		int(AnnouncementCatalogue.SIEGE_MECHANISM_VERIFY["colour"]),
		"UNPINNED_SIEGE_MECHANISM",
		pos,
		ents,
		siege_routing
	)


## Real simulation event — Strange Mood Step 1 of 4: STRANGE_MOOD.
## Emits [STRANGE_MOOD:A_D:D_D] (no pause, no recenter) using "<name>, <Profession> ..."
## and distinguishing fey/secretive/possessed/fell/macabre variants.
func trigger_strange_mood_event(target_cid: int = 0, forced_kind: String = "", will_fail: bool = false, fail_outcome: String = "berserk") -> Dictionary:
	var dwarf: Dictionary = get_creature_by_id(target_cid) if target_cid > 0 else {}
	if dwarf.is_empty():
		var candidates: Array[Dictionary] = []
		for c in creatures:
			if str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress":
				if not bool(c.get("child", false)) and str(c.get("strange_mood", "")).is_empty():
					candidates.append(c)
		if candidates.is_empty():
			return {}
		dwarf = rng_events.pick(candidates)
	var mood_kind: String = forced_kind.strip_edges().to_lower()
	if mood_kind.is_empty() or not AnnouncementCatalogue.STRANGE_MOOD_VARIANTS.has(mood_kind):
		mood_kind = str(rng_events.pick(STRANGE_MOOD_KINDS))
	dwarf["strange_mood"] = mood_kind
	dwarf["mood_stage"] = "entered"
	dwarf["mood_timer"] = 4
	dwarf["mood_will_fail"] = will_fail
	dwarf["mood_fail_outcome"] = fail_outcome
	dwarf["mood_workshop"] = ""
	dwarf["state"] = "%s Mood (entered)" % mood_kind.capitalize()
	if int(dwarf.get("job_id", 0)) > 0:
		var j: Dictionary = _find_job(int(dwarf["job_id"]))
		if not j.is_empty():
			j["assigned_id"] = 0
		dwarf["job_id"] = 0
	var dx: int = int(dwarf["x"])
	var dy: int = int(dwarf["y"])
	var dz: int = int(dwarf["z"])
	var dname: String = str(dwarf["name"])
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var msg: String = AnnouncementCatalogue.format_strange_mood_text(mood_kind, dname, dprof)
	var col_slot: int = AnnouncementCatalogue.get_label_color_slot("STRANGE_MOOD", CP437.LMAGENTA)
	return add_announcement(
		msg,
		col_slot,
		"STRANGE_MOOD",
		Vector3i(dx, dy, dz),
		[_make_entity_ref(int(dwarf["id"]), dname, "creature")]
	)


## Advances an active Strange Mood strictly in order:
##   Step 1 (entered) -> Step 2 (claimed: MOOD_BUILDING_CLAIMED) ->
##   Step 3 (begun: ARTIFACT_BEGUN) -> Step 4 (completed: MADE_ARTIFACT, or failed outcome).
## Never skips or collapses steps.
func advance_strange_mood_stage(dwarf: Dictionary) -> Dictionary:
	if dwarf.is_empty() or str(dwarf.get("strange_mood", "")).is_empty():
		return {}
	var stage: String = str(dwarf.get("mood_stage", "entered"))
	var did: int = int(dwarf["id"])
	var dname: String = str(dwarf["name"])
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var dx: int = int(dwarf["x"])
	var dy: int = int(dwarf["y"])
	var dz: int = int(dwarf["z"])
	var loc_v: Vector3i = Vector3i(dx, dy, dz)
	var ents: Array = [_make_entity_ref(did, dname, "creature")]

	if stage == "entered":
		# Step 2: Claim a workshop building
		var bname: String = "Metalsmith's Forge"
		for b in buildings:
			var bk: String = str(b.get("kind", ""))
			if bk.begins_with("ws_") or str(b.get("name", "")).contains("Workshop") or str(b.get("name", "")).contains("Forge"):
				bname = str(b.get("name", "Craftsdwarf's Workshop"))
				loc_v = Vector3i(int(b["x"]), int(b["y"]), int(b["z"]))
				break
		dwarf["mood_stage"] = "claimed"
		dwarf["mood_workshop"] = bname
		dwarf["mood_timer"] = 4
		dwarf["state"] = "%s Mood (claimed)" % str(dwarf["strange_mood"]).capitalize()
		return emit_catalogue_announcement(
			"MOOD_BUILDING_CLAIMED",
			{"name": dname, "Profession": dprof, "building": bname},
			loc_v,
			ents
		)
	elif stage == "claimed":
		if bool(dwarf.get("mood_will_fail", false)):
			return fail_strange_mood(dwarf, str(dwarf.get("mood_fail_outcome", "berserk")))
		# Step 3: Begin mysterious construction (NO pause, NO recenter)
		dwarf["mood_stage"] = "begun"
		dwarf["mood_timer"] = 6
		dwarf["state"] = "%s Mood (begun)" % str(dwarf["strange_mood"]).capitalize()
		return emit_catalogue_announcement(
			"ARTIFACT_BEGUN",
			{"name": dname, "Profession": dprof},
			loc_v,
			ents
		)
	elif stage == "begun":
		# Step 4: Complete artifact (MADE_ARTIFACT, untranslated name, BOX pauses)
		return _complete_strange_mood(dwarf)
	return {}


## Fails an active Strange Mood into berserk, stark_raving_mad, or melancholy without duplicating stress lines.
func fail_strange_mood(dwarf: Dictionary, outcome: String = "berserk") -> Dictionary:
	if dwarf.is_empty():
		return {}
	var did: int = int(dwarf["id"])
	dwarf["strange_mood"] = ""
	dwarf["mood_stage"] = ""
	dwarf["mood_timer"] = 0
	dwarf["mood_will_fail"] = false
	var o: String = outcome.strip_edges().to_lower()
	if o == "stark_raving_mad" or o == "melancholy":
		return set_citizen_stress_state(did, o)
	return set_citizen_stress_state(did, "berserk")


## Completes Step 4 of an active Strange Mood: spawns a real artifact item with an
## untranslated Dwarven artifact name (e.g. "Lonsust Stato", no English translation) and emits MADE_ARTIFACT.
func _complete_strange_mood(dwarf: Dictionary) -> Dictionary:
	var dx: int = int(dwarf["x"])
	var dy: int = int(dwarf["y"])
	var dz: int = int(dwarf["z"])
	var did: int = int(dwarf["id"])
	var dname: String = str(dwarf["name"])
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var untranslated_name: String = NameGenerator.generate_untranslated_artifact_name(rng_names)
	var art_mat_name: String = "platinum"
	var art_noun: String = str(rng_events.pick(ARTIFACT_NOUNS)).to_lower()
	var art_item: Dictionary = spawn_item("artifact", untranslated_name, SimWorld.M_GOLD_ORE, dx, dy, dz)
	art_item["quality"] = "Artifact"
	art_item["creator_id"] = did
	art_item["creator_name"] = dname
	art_item["creator_profession"] = dprof
	art_item["untranslated_name"] = untranslated_name
	artifact_name = untranslated_name
	dwarf["strange_mood"] = ""
	dwarf["mood_stage"] = ""
	dwarf["mood_timer"] = 0
	dwarf["mood"] = 100
	dwarf["state"] = "Idle"
	legends_entries.append({
		"id": "artifact_%d" % int(art_item["id"]),
		"title": untranslated_name,
		"kind": "Artifact",
		"summary": "Crafted by %s, %s in %s during a strange mood at (%d,%d,Z%d)." % [dname, dprof, fortress_name, dx, dy, dz],
	})
	return emit_catalogue_announcement(
		"MADE_ARTIFACT",
		{
			"name": dname,
			"Profession": dprof,
			"artifact": untranslated_name,
			"material": art_mat_name,
			"item": art_noun,
		},
		Vector3i(dx, dy, dz),
		[
			_make_entity_ref(did, dname, "creature"),
			_make_entity_ref(int(art_item["id"]), untranslated_name, "item"),
		]
	)


## Real simulation event: Masterpiece crafted/cooked/dyed/engraved/improved, returning both item and announcement.
func emit_masterpiece_event(cid: int, kind: String, item_or_building: String = "goblet", material_name: String = "gold") -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	var k: String = kind.strip_edges().to_lower()
	var lbl: String = "MASTERPIECE_CRAFTED"
	match k:
		"cooked": lbl = "MASTERPIECE_COOKED"
		"dyed": lbl = "MASTERPIECE_DYED"
		"engraved": lbl = "MASTERPIECE_ENGRAVED"
		"improved": lbl = "MASTERPIECE_IMPROVED"
		"added_item": lbl = "MASTERPIECE_ADDED_ITEM"
		"arch_design": lbl = "MASTERPIECE_ARCH_DESIGN"
		"arch_construct": lbl = "MASTERPIECE_ARCH_CONSTRUCT"
		_: lbl = "MASTERPIECE_CRAFTED"
	var mp_item: Dictionary = spawn_item("masterpiece", item_or_building, SimWorld.M_GOLD_ORE, loc_v.x, loc_v.y, loc_v.z)
	mp_item["quality"] = "Masterwork"
	mp_item["creator_id"] = cid
	mp_item["creator_name"] = cname
	mp_item["creator_profession"] = prof
	var rec: Dictionary = emit_catalogue_announcement(
		lbl,
		{"name": cname, "Profession": prof, "item": item_or_building, "building": item_or_building, "material": material_name},
		loc_v,
		[_make_entity_ref(cid, cname, "creature"), _make_entity_ref(int(mp_item["id"]), item_or_building, "item")]
	)
	rec["item_id"] = int(mp_item["id"])
	return rec


## Real simulation event: Masterpiece item damaged/defaced or destroyed/stolen.
## Masterpiece defacement and loss are NEVER silent.
func deface_or_destroy_masterpiece(item_id: int, destroyed_or_stolen: bool = false) -> Dictionary:
	var it: Dictionary = get_item_by_id(item_id)
	if it.is_empty() or str(it.get("quality", "")) != "Masterwork":
		return {}
	var cname: String = str(it.get("creator_name", "Dwarf"))
	var prof: String = str(it.get("creator_profession", "Craftsdwarf"))
	var iname: String = str(it.get("name", "item"))
	var loc_v: Vector3i = Vector3i(int(it["x"]), int(it["y"]), int(it["z"]))
	var lbl: String = "MASTERPIECE_LOST" if destroyed_or_stolen else "MASTERPIECE_DEFACED"
	if destroyed_or_stolen:
		it["destroyed"] = true
	else:
		it["defaced"] = true
	return emit_catalogue_announcement(
		lbl,
		{"item": iname, "name": cname, "Profession": prof},
		loc_v,
		[_make_entity_ref(item_id, iname, "item")]
	)


## Real simulation event: Noble imposes production/material mandate, export ban, or demand.
## Each mandate/demand announces ONCE on imposition and ONCE on satisfaction/expiry/forgetting.
func trigger_mandate_event(forced_item: String = "", qty: int = 0, kind: String = "production", material_name: String = "") -> Dictionary:
	var noble: Dictionary = {}
	for c in creatures:
		if str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress" and bool(c.get("noble", false)):
			noble = c
			break
	if noble.is_empty():
		for c in creatures:
			if str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress" and not bool(c.get("child", false)):
				noble = c
				break
	if noble.is_empty():
		return {}
	var item_req: String = forced_item if not forced_item.is_empty() else str(rng_events.pick(MANDATE_ITEMS))
	var req_qty: int = qty if qty > 0 else rng_events.next_int(1, 3)
	var mid: int = next_mandate_id
	next_mandate_id += 1
	var nx: int = int(noble["x"])
	var ny: int = int(noble["y"])
	var nz: int = int(noble["z"])
	var nname: String = str(noble["name"])
	var nprof: String = AnnouncementCatalogue.resolve_unit_profession(noble)
	var mkind: String = kind.strip_edges().to_lower()
	var timeout_limit: int = rng_events.next_int(DelayedEffectProvenanceOwner.MANDATE_LIMIT_MIN, DelayedEffectProvenanceOwner.MANDATE_LIMIT_MAX)
	var mrec: Dictionary = {
		"id": mid,
		"kind": mkind,
		"mode": DelayedEffectProvenanceOwner.MANDATE_MODE_EXPORT if mkind == "export_ban" else DelayedEffectProvenanceOwner.MANDATE_MODE_PRODUCTION,
		"amount_total": req_qty,
		"amount_remaining": req_qty,
		"timeout_counter": 0,
		"timeout_limit": timeout_limit,
		"punishment": {"hammerstrikes": 0, "prison_time": 0, "give_beating": 1},
		"punish_multiple": 0,
		"noble_id": int(noble["id"]),
		"noble_name": nname,
		"noble_profession": nprof,
		"item": item_req,
		"material": material_name,
		"count": req_qty,
		"issued_tick": tick,
		"due_tick": tick + timeout_limit * DelayedEffectProvenanceOwner.MANDATE_COUNTER_TICKS,
		"fulfilled": false,
		"ended_announced": false,
	}
	mandates.append(mrec)
	var ents: Array = [_make_entity_ref(int(noble["id"]), nname, "creature")]
	var loc_v: Vector3i = Vector3i(nx, ny, nz)
	var rec: Dictionary = {}
	if mkind == "export_ban":
		rec = emit_catalogue_announcement("EXPORT_BAN", {"name": nname, "Profession": nprof, "item": item_req}, loc_v, ents)
	elif mkind == "demand":
		rec = emit_catalogue_announcement("DEMAND_MADE", {"name": nname, "Profession": nprof, "item": item_req}, loc_v, ents)
	elif mkind == "material":
		rec = emit_catalogue_announcement("MANDATE_MATERIAL", {"name": nname, "Profession": nprof, "material": material_name if not material_name.is_empty() else "iron", "item": item_req}, loc_v, ents)
	else:
		rec = emit_catalogue_announcement("MANDATE_IMPOSED", {"name": nname, "Profession": nprof, "item": item_req}, loc_v, ents)
	rec["mandate_id"] = mid
	return rec


## Satisfies, expires, forgets, or silently removes (per Prompt 363.5 on noble loss) a mandate/export ban/demand ONCE.
func end_mandate(mandate_id: int, satisfied: bool = true, silent_removal: bool = false) -> Dictionary:
	for m in mandates:
		if int(m.get("id", 0)) == mandate_id:
			if bool(m.get("ended_announced", false)):
				return {}
			m["fulfilled"] = satisfied
			m["ended_announced"] = true
			if silent_removal:
				m["silent_removed"] = true
				return {}
			var mkind: String = str(m.get("kind", "production"))
			var nname: String = str(m.get("noble_name", "Noble"))
			var nprof: String = str(m.get("noble_profession", "Expedition Leader"))
			var item_req: String = str(m.get("item", "item"))
			var ents: Array = [_make_entity_ref(int(m.get("noble_id", 0)), nname, "creature")]
			if mkind == "export_ban":
				return emit_catalogue_announcement("EXPORT_BAN_ENDED", {"name": nname, "Profession": nprof, "item": item_req}, null, ents)
			elif mkind == "demand":
				return emit_catalogue_announcement("DEMAND_FORGOTTEN", {"name": nname, "Profession": nprof, "item": item_req}, null, ents)
			elif not satisfied:
				return emit_catalogue_announcement("MANDATE_VIOLATED", {"name": nname, "Profession": nprof, "item": item_req}, null, ents)
			else:
				return emit_catalogue_announcement("MANDATE_ENDED", {"name": nname, "Profession": nprof, "item": item_req}, null, ents)
	return {}


## Checks mandate/demand/export-ban and petition deadlines each tick so none vanish silently.
func _step_mandates_and_petitions() -> void:
	for m in mandates:
		# Genuine staged (14.48): timeout_counter +1 per 10 ticks.
		if not bool(m.get("ended_announced", false)) and tick > int(m.get("issued_tick", 0)) and (tick - int(m.get("issued_tick", 0))) % DelayedEffectProvenanceOwner.MANDATE_COUNTER_TICKS == 0:
			m["timeout_counter"] = int(m.get("timeout_counter", 0)) + 1
		if not bool(m.get("ended_announced", false)) and tick >= int(m.get("due_tick", 0)):
			# Prompt 14.48 staged: production expiry sentences only
			# when justice_active; export expiry never sentences.
			if str(m.get("kind", "production")) in ["production", "material"]:
				_sentence_mandate_violation(m)
				end_mandate(int(m["id"]), false)
			else:
				end_mandate(int(m["id"]), true)
	for p in petitions:
		if not bool(p.get("resolved", false)) and tick >= int(p.get("due_tick", 0)):
			ignore_petition(int(p["id"]))


## Real simulation event: Kidnapping (child snatched or citizen abducted).
func trigger_kidnapping_event(cid: int, is_child_snatch: bool = true) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	var lbl: String = "CITIZEN_SNATCHED" if is_child_snatch else "CITIZEN_ABDUCTED"
	return emit_catalogue_announcement(lbl, {"name": cname, "Profession": prof}, loc_v, [_make_entity_ref(cid, cname, "creature")])


## Prompt 14.48 live wiring: genuine crime record (df.crime fields),
## attribution never decays; past one year it is a cold case, still open.
func record_crime(mode: String, criminal_id: int, accused_id: int, victim_id: int, item_id: int = -1) -> Dictionary:
	# Genuine T_mode value stamped from the crime-types owner
	# (19 dense modes, crime_types.gd); the interim mode
	# string stays for existing consumers. Witnessed-crime
	# announcement variants are not modes: mode_id=-1.
	var rec: Dictionary = {"id": next_crime_id, "mode": mode, "mode_id": CrimeTypesOwner.crime_mode_value(mode), "criminal": criminal_id, "accused": accused_id, "victim": victim_id, "event_year": tick / DelayedEffectProvenanceOwner.TICKS_PER_YEAR, "event_time": tick % DelayedEffectProvenanceOwner.TICKS_PER_YEAR, "discovered_year": -1, "discovered_time": -1, "incident_id": -1, "site": -1, "entity": -1, "item_id": item_id, "witnesses": [], "sentenced": false, "discovered": false}
	next_crime_id += 1
	crimes.append(rec)
	return rec

func crime_status(rec: Dictionary) -> String:
	var age: int = tick - (int(rec.get("event_year", 0)) * DelayedEffectProvenanceOwner.TICKS_PER_YEAR + int(rec.get("event_time", 0)))
	return DelayedEffectProvenanceOwner.attribution("crime_consequence", age)


## Live crime census in the genuine readback shape
## (crime_types.gd census()): total, bad (mode does not
## resolve in the 19-key T_mode table), distinct modes,
## by-mode counts, flag/witness/report/convicted totals,
## punishment maxima, samples. The recorded genuine base
## 0 crimes / 0 distinct / 19/19 fresh round-trip stays
## labelled in the owner and is never presented as this
## count. Only ProductionOrderViolation and
## ExportViolation are produced live yet -- PARTIAL.
func crime_census() -> Dictionary:
	return CrimeTypesOwner.census(crimes)


## Record one written content in the genuine 14-field
## shape (written_content_types.gd): type by genuine name
## or measured value, styles by genuine name or value,
## refs as entity ids. Invalid type/style/page span
## stages nothing and returns {}. No worldgen population
## or scholar writing chain creates these live yet, and
## book items carry no content id yet -- PARTIAL.
func record_written_content(type_name: String, title: String,
		author_hf: int, page_start: int, page_end: int,
		styles: Array = [], ref_entity_ids: Array = []) -> Dictionary:
	var rec := WrittenContentTypesOwner.make_record(
		next_written_content_id,
		WrittenContentTypesOwner.content_type_value(type_name),
		title, author_hf, page_start, page_end, styles,
		ref_entity_ids)
	if rec.is_empty():
		return {}
	next_written_content_id += 1
	written_contents.append(rec)
	return rec


func get_written_content(record_id: int) -> Dictionary:
	for rec in written_contents:
		if int(rec.get("id", -1)) == record_id:
			return rec
	return {}


## Live written-content census in the genuine readback
## shape (written_content_types.gd census()): total, bad,
## distinct types, by-type counts, absent types, distinct
## authors, with-refs/with-styles, max page span, style
## occurrences, one sample per type present. The recorded
## genuine base 3021 contents / 13 types / 807 authors
## stays labelled in the owner and is never presented as
## this count -- PARTIAL.
func written_content_census() -> Dictionary:
	return WrittenContentTypesOwner.census(written_contents)


## Record one world site in the genuine 84-field shape
## (site_types.gd): type by genuine name, buildings as
## abstract-building type names/values, entity_links as
## entity ids. Invalid type/building stages nothing and
## returns {}. No worldgen/history generator produces the
## genuine 436-site population yet and no site is visited,
## founded or conquered live -- PARTIAL.
func record_world_site(type_name: String, site_name: String,
		pos_x: int, pos_y: int, civ_id: int,
		cur_owner_id: int, created_year: int,
		building_types: Array = [],
		entity_link_ids: Array = []) -> Dictionary:
	var rec := SiteTypesOwner.make_record(
		next_world_site_id,
		SiteTypesOwner.site_type_value(type_name),
		site_name, pos_x, pos_y, civ_id, cur_owner_id,
		created_year, building_types, entity_link_ids)
	if rec.is_empty():
		return {}
	next_world_site_id += 1
	world_sites.append(rec)
	# Buildings are abstract-building/location records
	# (location_types.gd), not bare type values: each
	# staged building type records an unnamed location
	# at this site, mirroring its type back into the
	# site's buildings list in the same order.
	var staged_types: Array = (rec["buildings"] as Array).duplicate()
	rec["buildings"] = []
	for building_v in staged_types:
		record_world_location(int(rec["id"]),
			LocationTypesOwner.type_name(int(building_v)), "")
	return rec


func get_world_site(record_id: int) -> Dictionary:
	for rec in world_sites:
		if int(rec.get("id", -1)) == record_id:
			return rec
	return {}


## The embark site record (genuine ui.site_id lookup):
## the seeded PlayerFortress, or {} if none is held.
func embark_world_site() -> Dictionary:
	return get_world_site(embark_site_id)


## Live world-site census in the genuine readback shape
## (site_types.gd census()): total, bad, distinct types,
## named, buildings/entity_links totals, per-type
## aggregates, absent types, one sample per type present.
## The recorded genuine base 436 sites / 10 types / 436
## named stays labelled in the owner and is never
## presented as this count -- PARTIAL.
func world_site_census() -> Dictionary:
	return SiteTypesOwner.census(world_sites)


## Record one abstract building/location at a held world
## site (location_types.gd): type by genuine name, taking
## the site's next_building_id as its per-site id and
## mirroring its type into the site's buildings list.
## Unknown type or unheld site stages nothing and returns
## {}. No worldgen/history generator produces the genuine
## 215-location population yet and no location is founded,
## assigned, visited or used live beyond fort locations
## -- PARTIAL.
func record_world_location(site_id: int, type_name: String,
		loc_name: String, pos_x: int = -1, pos_y: int = -1,
		site_owner_id: int = -1,
		parent_building_id: int = -1) -> Dictionary:
	var site := get_world_site(site_id)
	if site.is_empty():
		return {}
	var rec := LocationTypesOwner.make_record(
		LocationTypesOwner.type_value(type_name),
		int(site.get("next_building_id", 0)), site_id,
		loc_name, pos_x, pos_y, site_owner_id,
		parent_building_id)
	if rec.is_empty():
		return {}
	site["next_building_id"] = int(site["next_building_id"]) + 1
	(site["buildings"] as Array).append(int(rec["type"]))
	world_locations.append(rec)
	return rec


func get_world_location(site_id: int,
		building_id: int) -> Dictionary:
	for rec in world_locations:
		if int(rec.get("site_id", -1)) == site_id \
				and int(rec.get("id", -1)) == building_id:
			return rec
	return {}


## Live location census in the genuine readback shape
## (location_types.gd census()): total, bad, distinct
## types, named, sites with locations, per-type
## aggregates, absent types, one sample per type present
## and the embark site's own breakdown. The recorded
## genuine base 215 locations / 12 types / 215 named
## stays labelled in the owner and is never presented
## as this count -- PARTIAL.
func world_location_census() -> Dictionary:
	return LocationTypesOwner.census(world_locations,
		embark_site_id)


## Record one agreement with a single detail of the named
## genuine type and the given parties (agreement_types.gd):
## party_specs is an Array of {histfig_ids, entity_ids}
## dictionaries, party ids assigned 0.. in order, detail
## stamped with the current year/year_tick. Unknown type
## or a malformed party spec stages nothing and returns
## {}. No worldgen/history generator produces the genuine
## 388-agreement population yet and no petition, liaison
## meeting or trade creates an agreement live yet, nor is
## any agreement honoured or broken -- PARTIAL.
func record_agreement(detail_type_name: String,
		party_specs: Array) -> Dictionary:
	var type_v: int = AgreementTypesOwner.detail_type_value(
		detail_type_name)
	if type_v < 0:
		return {}
	var parties: Array = []
	for spec in party_specs:
		if not spec is Dictionary:
			return {}
		var party := AgreementTypesOwner.make_party(
			parties.size(),
			spec.get("histfig_ids", []),
			spec.get("entity_ids", []))
		if party.is_empty():
			return {}
		parties.append(party)
	var detail := AgreementTypesOwner.make_detail(0, type_v,
		start_year + tick / TickPhaseCalendar.TICKS_PER_YEAR,
		tick % TickPhaseCalendar.TICKS_PER_YEAR)
	var rec := AgreementTypesOwner.make_agreement(
		next_agreement_id, [detail], parties)
	if rec.is_empty():
		return {}
	next_agreement_id += 1
	agreements.append(rec)
	return rec


## Add a further detail of the named genuine type to a
## held agreement, taking its next_details_id. Unknown
## agreement or type stages nothing and returns {}.
## Genuine base world held multi_detail=0, so this path
## is structural only until a live multi-detail source
## exists -- PARTIAL.
func add_agreement_detail(agreement_id: int,
		detail_type_name: String) -> Dictionary:
	var rec := get_agreement(agreement_id)
	var type_v: int = AgreementTypesOwner.detail_type_value(
		detail_type_name)
	if rec.is_empty() or type_v < 0:
		return {}
	var detail := AgreementTypesOwner.make_detail(
		int(rec.get("next_details_id", 0)), type_v,
		start_year + tick / TickPhaseCalendar.TICKS_PER_YEAR,
		tick % TickPhaseCalendar.TICKS_PER_YEAR)
	if detail.is_empty():
		return {}
	(rec["details"] as Array).append(detail)
	rec["next_details_id"] = int(detail["id"]) + 1
	return detail


func get_agreement(agreement_id: int) -> Dictionary:
	for rec in agreements:
		if int(rec.get("id", -1)) == agreement_id:
			return rec
	return {}


## Live agreement census in the genuine readback shape
## (agreement_types.gd census()): total, bad, details,
## distinct detail types, per-type counts, parties,
## multi/zero-detail, absent types, 1 sample per type
## present. The recorded genuine base 388 agreements /
## 9 types / 677 parties stays labelled in the owner
## and is never presented as this count -- PARTIAL.
func agreement_census() -> Dictionary:
	return AgreementTypesOwner.census(agreements)


## Live armor/clothing census (armor_clothing_types.gd):
## the held standard def table (38 across armor=12
## helms=8 gloves=3 shoes=6 pants=9) plus held items
## staged with an itemdef_id, by category. The recorded
## genuine 68 defs (38 standard + 30 generated civ
## variants) and stock 15/7/15/28/8 stay labelled in the
## owner and are never presented as these counts; nothing
## is worn or struck yet -- PARTIAL.
func armor_clothing_census() -> Dictionary:
	var defs := ArmorClothingTypesOwner.census()
	var held := ArmorClothingTypesOwner.held_census(items)
	return {
		"defs_total": int(defs["total"]),
		"nonempty_categories": int(
			defs["nonempty_categories"]),
		"defs_by_category": defs["by_category"],
		"held_total": int(held["total"]),
		"held_bad": int(held["bad"]),
		"held_by_category": held["by_category"],
	}

func _sentence_mandate_violation(m: Dictionary) -> void:
	# Staged genuine 2026-12-20: expiry sentencing is gated on
	# justice_active. Inactive: no crime at mayor/baron/count/
	# duke/king, any amount. Active: production expiry creates
	# ONE sentenced+discovered mode 0 crime (amount 1 and 3),
	# TEN when punish_multiple=1 (amount 3 and 10); criminal is
	# another fortress dwarf (sheriff/nobles eligible, repeats
	# allowed), victim is the mandating noble, punishment copied,
	# item_id -1, no witnesses. Selection weights and the repeat-
	# expiry cooldown observed later remain PARTIAL.
	m["sentenced_ids"] = []
	if not justice_active:
		return
	var count: int = DelayedEffectProvenanceOwner.EXPIRY_CRIMES_MULTIPLE if int(m.get("punish_multiple", 0)) != 0 else DelayedEffectProvenanceOwner.EXPIRY_CRIMES_SINGLE
	var pool: Array = []
	for c in creatures:
		if str(c.get("species", "")) == "dwarf" and str(c.get("faction", "")) == "fortress" and int(c.get("id", -1)) != int(m.get("noble_id", -2)):
			pool.append(int(c["id"]))
	if pool.is_empty():
		return
	for i in count:
		var criminal_id: int = int(pool[rng_events.next_int(0, pool.size() - 1)])
		var rec: Dictionary = record_crime("production_order_violation", criminal_id, criminal_id, int(m.get("noble_id", -1)))
		rec["mode_id"] = DelayedEffectProvenanceOwner.CRIME_MODE_PRODUCTION
		rec["sentenced"] = true
		rec["discovered"] = true
		rec["needs_trial"] = false
		rec["discovered_year"] = rec["event_year"]
		rec["discovered_time"] = rec["event_time"]
		rec["punishment"] = (m.get("punishment", {"hammerstrikes": 0, "prison_time": 0, "give_beating": 1}) as Dictionary).duplicate()
		(m["sentenced_ids"] as Array).append(criminal_id)

## Prompt 14.48: export-ban hauler incriminated the instant the banned
## item is carried off the map. Returns crime record or {}.
func record_export_hauler_off_map(hauler_id: int, item_name: String) -> Dictionary:
	for m in mandates:
		if str(m.get("kind", "")) == "export_ban" and not bool(m.get("ended_announced", false)) and str(m.get("item", "")).to_lower() == item_name.to_lower():
			# Staged readback 2026-12-20: mode 1, criminal=hauler
			# (unit_tradebringer ref), victim mandating noble,
			# item_id -1, event=discovered=carry-off tick,
			# sentenced+discovered, needs_trial false, punishment
			# copied from mandate, witnesses empty.
			var rec: Dictionary = record_crime("export_violation", hauler_id, hauler_id, int(m.get("noble_id", -1)))
			rec["mode_id"] = DelayedEffectProvenanceOwner.CRIME_MODE_EXPORT
			rec["sentenced"] = true
			rec["discovered"] = true
			rec["needs_trial"] = false
			rec["discovered_year"] = rec["event_year"]
			rec["discovered_time"] = rec["event_time"]
			rec["punishment"] = (m.get("punishment", {"hammerstrikes": 0, "prison_time": 0, "give_beating": 1}) as Dictionary).duplicate()
			return rec
	return {}

## Prompt 14.48: syndrome stored with genuine fields only; any source
## argument is deliberately NOT stored (no source-unit field exists).
func apply_syndrome(cid: int, syndrome_type: String, wound_id: int = -1, symptoms: Array = []) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var rec: Dictionary = {"syndrome_type": syndrome_type, "year": tick / DelayedEffectProvenanceOwner.TICKS_PER_YEAR, "year_time": tick % DelayedEffectProvenanceOwner.TICKS_PER_YEAR, "ticks": 0, "wound_id": wound_id, "symptoms": symptoms.duplicate()}
	if not c.has("syndromes"):
		c["syndromes"] = []
	if syndrome_type.to_upper() == "INEBRIATION":
		for existing in c["syndromes"]:
			if str((existing as Dictionary).get("syndrome_type", "")).to_upper() == "INEBRIATION":
				(existing as Dictionary)["concentration"] = R8Owner.add_inebriation_concentration(int((existing as Dictionary).get("concentration", 0)))
				return existing # identifier merge +100/drink cap 1000, no duplicate, no decay
		rec["concentration"] = R8Owner.INEBRIATION_CONCENTRATION_PER_DRINK
	(c["syndromes"] as Array).append(rec)
	return rec

## Real simulation event: Justice/crime witnessed variants (witnessed, handoff, stolen, moved, missing_property).
func trigger_crime_witnessed_event(witness_cid: int, variant: String = "witnessed", item_name: String = "artifact") -> Dictionary:
	var c: Dictionary = get_creature_by_id(witness_cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	var v: String = variant.strip_edges().to_lower()
	# Prompt 14.48: witnessing creates a crime record + witness report.
	var crime_rec: Dictionary = record_crime(v, -1, -1, -1)
	crime_rec["discovered"] = true
	crime_rec["discovered_year"] = tick / DelayedEffectProvenanceOwner.TICKS_PER_YEAR
	crime_rec["discovered_time"] = tick % DelayedEffectProvenanceOwner.TICKS_PER_YEAR
	(crime_rec["witnesses"] as Array).append({"witness": witness_cid, "accused": -1, "type": v, "year": crime_rec["discovered_year"], "year_tick": crime_rec["discovered_time"], "reported": true})
	var lbl: String = "CRIME_WITNESSED"
	match v:
		"handoff": lbl = "CRIME_WITNESSED_HANDOFF"
		"stolen": lbl = "CRIME_WITNESSED_STOLEN"
		"moved": lbl = "CRIME_WITNESSED_MOVED"
		"missing_property": lbl = "CRIME_MISSING_PROPERTY"
		_: lbl = "CRIME_WITNESSED"
	var crime_ann: Dictionary = emit_catalogue_announcement(lbl, {"name": cname, "Profession": prof, "item": item_name}, loc_v, [_make_entity_ref(witness_cid, cname, "creature")])
	crime_ann["crime_id"] = int(crime_rec["id"])
	return crime_ann


## Real simulation event: Stress & Breakdown state transition.
## Fires ONCE when entering the state and NEVER repeats while the state lasts.
## None of these default to PAUSE or BOX in announcements.txt.
func set_citizen_stress_state(cid: int, new_state: String) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var ns: String = new_state.strip_edges().to_lower()
	var cur_state: String = str(c.get("stress_state", "")).strip_edges().to_lower()
	if cur_state == ns:
		return {}
	c["stress_state"] = ns
	if ns.is_empty() or ns == "normal":
		c["stress_state"] = ""
		c["state"] = "Idle"
		return {}
	var lbl: String = ""
	match ns:
		"stressed":
			lbl = "STRESSED_CITIZEN"
			c["state"] = "Stressed"
		"tantrum":
			lbl = "CITIZEN_TANTRUM"
			c["state"] = "Tantrum"
		"berserk":
			lbl = "BERSERK_CITIZEN"
			c["state"] = "Berserk"
			c["hostile"] = true
		"lost_to_stress":
			lbl = "CITIZEN_LOST_TO_STRESS"
			c["state"] = "Lost to Stress"
		"possessed_tantrum":
			lbl = "POSSESSED_TANTRUM"
			c["state"] = "Possessed Tantrum"
			c["hostile"] = true
		"oblivious":
			lbl = "CITIZEN_OBLIVIOUS"
			c["state"] = "Oblivious"
		"stark_raving_mad":
			lbl = "CITIZEN_STARK_RAVING_MAD"
			c["state"] = "Stark Raving Mad"
		"melancholy":
			lbl = "CITIZEN_MELANCHOLY"
			c["state"] = "Melancholy"
		"depressed":
			lbl = "CITIZEN_DEPRESSED"
			c["state"] = "Depressed"
		"catatonic":
			lbl = "CITIZEN_CATATONIC"
			c["state"] = "Catatonic"
		"enraged":
			lbl = "CITIZEN_ENRAGED"
			c["state"] = "Enraged"
		_:
			return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement(lbl, {"name": cname, "Profession": prof}, loc_v, [_make_entity_ref(cid, cname, "creature")])


# =============================================================================
# Prompt 12.7: share(12.7) Real Simulation Trigger Methods (all 20 labels)
# (LAND_GAINS_STATUS & LAND_ELEVATED_STATUS are wired in trigger_barony_elevation)
# =============================================================================

func trigger_reached_peak() -> Dictionary:
	return emit_catalogue_announcement("REACHED_PEAK", {"fortress": fortress_name})


func trigger_quota_filled(cid: int, item_name: String = "iron battle axe") -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("QUOTA_FILLED", {"name": cname, "Profession": prof, "item": item_name}, loc_v, [_make_entity_ref(cid, cname, "creature")])


func trigger_job_overwritten(building: Dictionary) -> Dictionary:
	if building.is_empty():
		return {}
	var bname: String = str(building.get("name", "Workshop"))
	var loc_v: Vector3i = Vector3i(int(building.get("x", 0)), int(building.get("y", 0)), int(building.get("z", world.surface_z)))
	return emit_catalogue_announcement("JOB_OVERWRITTEN", {"building": bname}, loc_v, [_make_entity_ref(int(building.get("id", 0)), bname, "building")])


func trigger_prices_altered(civ_name: String = "Mountainhome") -> Dictionary:
	return emit_catalogue_announcement("PRICES_ALTERED", {"civ": civ_name})


func trigger_slowdown_ends(cid: int) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	c["slowed"] = false
	var cname: String = str(c["name"])
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("SLOWDOWN_ENDS", {"name": cname}, loc_v, [_make_entity_ref(cid, cname, "creature")])


func trigger_farewell_helper(cid: int) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	c["state"] = "Departing"
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("FAREWELL_HELPER", {"name": cname, "Profession": prof}, loc_v, [_make_entity_ref(cid, cname, "creature")])


func trigger_site_present(site_name: String = "Uristton", loc: Variant = null) -> Dictionary:
	var eff_loc: Variant = loc if loc != null else Vector3i(world.camp_x, world.camp_y, world.surface_z)
	return emit_catalogue_announcement("SITE_PRESENT", {"site": site_name}, eff_loc)


func trigger_curious_guzzler(creature_name: String = "kea", loc: Variant = null) -> Dictionary:
	for it in items:
		if str(it.get("kind", "")) == "drink" and _drink_quantity(it) > 0:
			it["quantity"] = _drink_quantity(it) - 1
			if int(it["quantity"]) <= 0:
				destroy_item(int(it["id"]))
			break
	_recount_drink_resource()
	var eff_loc: Variant = loc if loc != null else Vector3i(world.camp_x, world.camp_y, world.surface_z)
	return emit_catalogue_announcement("CURIOUS_GUZZLER", {"creature": creature_name}, eff_loc)


func trigger_web_entanglement(cid: int, loc: Variant = null) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	c["webbed"] = true
	var cname: String = str(c["name"])
	var eff_loc: Variant = loc if loc != null else Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("TRIGGER_WEB", {"name": cname}, eff_loc, [_make_entity_ref(cid, cname, "creature")])


func trigger_diplomat_left_unhappy(civ_name: String = "Elven Retreat", loc: Variant = null) -> Dictionary:
	var eff_loc: Variant = loc if loc != null else Vector3i(world.camp_x, world.camp_y, world.surface_z)
	return emit_catalogue_announcement("DIPLOMAT_LEFT_UNHAPPY", {"civ": civ_name}, eff_loc)


func trigger_named_resident_creature(cid: int) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var sp: String = str(c.get("species", "beast")).replace("_", " ")
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("NAMED_RESIDENT_CREATURE", {"name": cname, "species": sp}, loc_v, [_make_entity_ref(cid, cname, "creature")])


func notify_pets_of_dead_owner(owner_cid: int, owner_name: String = "", owner_prof: String = "") -> Array[Dictionary]:
	var emitted: Array[Dictionary] = []
	var oname: String = owner_name if not owner_name.is_empty() else "Dwarf"
	var oprof: String = owner_prof if not owner_prof.is_empty() else "Peasant"
	for c in creatures:
		if int(c.get("owner_id", 0)) == owner_cid:
			c["owner_id"] = 0
			var pname: String = str(c.get("name", "Pet"))
			var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
			var rec: Dictionary = emit_catalogue_announcement(
				"PET_LOSES_DEAD_OWNER",
				{"pet": pname, "name": oname, "Profession": oprof},
				loc_v,
				[_make_entity_ref(int(c["id"]), pname, "creature"), _make_entity_ref(owner_cid, oname, "creature")]
			)
			if not rec.is_empty():
				emitted.append(rec)
	return emitted


func promote_recruit(cid: int, new_mil_prof: String = "Axedwarf") -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var old_prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	c["profession"] = new_mil_prof
	var cname: String = str(c["name"])
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("RECRUIT_PROMOTED", {"name": cname, "OldProfession": old_prof, "NewProfession": new_mil_prof}, loc_v, [_make_entity_ref(cid, cname, "creature")])


func promote_soldier_to_master(cid: int, mil_prof: String = "Axedwarf") -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	c["combat_master"] = true
	c["profession"] = "Master %s" % mil_prof
	var cname: String = str(c["name"])
	var loc_v: Vector3i = Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("SOLDIER_BECOMES_MASTER", {"name": cname, "Profession": prof, "MilitaryProfession": mil_prof}, loc_v, [_make_entity_ref(cid, cname, "creature")])


func trigger_no_marriage_celebration(cid1: int, cid2: int) -> Dictionary:
	var c1: Dictionary = get_creature_by_id(cid1)
	var c2: Dictionary = get_creature_by_id(cid2)
	if c1.is_empty() or c2.is_empty():
		return {}
	c1["spouse_id"] = cid2
	c2["spouse_id"] = cid1
	var n1: String = str(c1["name"])
	var p1: String = AnnouncementCatalogue.resolve_unit_profession(c1)
	var n2: String = str(c2["name"])
	var p2: String = AnnouncementCatalogue.resolve_unit_profession(c2)
	var loc_v: Vector3i = Vector3i(int(c1["x"]), int(c1["y"]), int(c1["z"]))
	return emit_catalogue_announcement(
		"NO_MARRIAGE_CELEBRATION",
		{"name": n1, "Profession": p1, "spouse": n2, "SpouseProfession": p2},
		loc_v,
		[_make_entity_ref(cid1, n1, "creature"), _make_entity_ref(cid2, n2, "creature")]
	)


func trigger_cannot_chop_tree(cid: int, reason: String = "Inaccessible", loc: Variant = null) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var eff_loc: Variant = loc if loc != null else Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("CANNOT_CHOP_TREE", {"name": cname, "Profession": prof, "reason": reason}, eff_loc, [_make_entity_ref(cid, cname, "creature")])


func trigger_cannot_construct(cid: int, construction_name: String = "Wall", reason: String = "Location obstructed", loc: Variant = null) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var eff_loc: Variant = loc if loc != null else Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("CANNOT_CONSTRUCT", {"name": cname, "Profession": prof, "construction": construction_name, "reason": reason}, eff_loc, [_make_entity_ref(cid, cname, "creature")])


func trigger_nothing_to_catch_in_water(cid: int, water_body: String = "murky pool", loc: Variant = null) -> Dictionary:
	var c: Dictionary = get_creature_by_id(cid)
	if c.is_empty():
		return {}
	var cname: String = str(c["name"])
	var prof: String = AnnouncementCatalogue.resolve_unit_profession(c)
	var eff_loc: Variant = loc if loc != null else Vector3i(int(c["x"]), int(c["y"]), int(c["z"]))
	return emit_catalogue_announcement("NOTHING_TO_CATCH_IN_WATER", {"name": cname, "Profession": prof, "water_body": water_body}, eff_loc, [_make_entity_ref(cid, cname, "creature")])


## Checks whether removing support at (x, y, z) causes an unsupported ceiling above to cave in.
func _check_structural_cave_in(x: int, y: int, z: int, actor: Dictionary = {}) -> bool:
	var uz: int = z + 1
	if not world.in_bounds(x, y, uz):
		return false
	var ui: int = world.idx(x, y, uz)
	var ush: int = world.shape[ui]
	if ush == SimWorld.SHAPE_OPEN_SPACE:
		return false
	# Check if (x, y, uz) has any adjacent horizontal wall/floor support
	var has_support: bool = false
	for d in DIRS_4:
		var nx: int = x + d.x
		var ny: int = y + d.y
		if world.in_bounds(nx, ny, uz) and world.shape[world.idx(nx, ny, uz)] != SimWorld.SHAPE_OPEN_SPACE:
			has_support = true
			break
	if not has_support:
		trigger_cave_in_at(x, y, uz, actor)
		return true
	return false


## Real simulation event: collapses an unsupported tile at (x, y, z), drops rubble/dust, and harms creatures below.
func trigger_cave_in_at(x: int, y: int, z: int, actor: Dictionary = {}) -> Dictionary:
	if not world.in_bounds(x, y, z):
		return {}
	var ti: int = world.idx(x, y, z)
	var mat: int = world.material[ti]
	if mat == SimWorld.M_AIR:
		mat = SimWorld.M_GRANITE
	if z > 0 and world.shape[ti] != SimWorld.SHAPE_OPEN_SPACE:
		world.set_shape(x, y, z, SimWorld.SHAPE_OPEN_SPACE)
		world.set_material(x, y, z, SimWorld.M_AIR)
	var impact_z: int = z
	while impact_z > 0 and world.shape[world.idx(x, y, impact_z)] == SimWorld.SHAPE_OPEN_SPACE:
		impact_z -= 1
	# Prompt 2.3 w-collapse: collapse opens the column, so
	# collapsed and impact tiles reveal with adjacency/flood.
	_reveal_from_action(x, y, z, true, true, actor)
	if impact_z != z:
		_reveal_from_action(x, y, impact_z, false, false, actor)
	var rubble: Dictionary = spawn_item("stone", "Collapsed %s Rubble" % GlyphTable.get_material_name(mat), mat, x, y, impact_z)
	world.add_contaminant(x, y, impact_z, "dust", 3, CP437.LIGHT_GREY)
	# Prompt 14.48: collapse announcement names no agent; actor is
	# deliberately not an announcement entity (genuine has no blame record).
	var ents: Array = [_make_entity_ref(int(rubble["id"]), str(rubble["name"]), "item")]
	var cids_hit: Array = world.get_creatures_at(x, y, impact_z).duplicate()
	for hcid_v in cids_hit:
		var hcid: int = int(hcid_v)
		var hc: Dictionary = get_creature_by_id(hcid)
		if hc.is_empty():
			continue
		ents.append(_make_entity_ref(hcid, str(hc["name"]), "creature"))
		hc["hp"] = int(hc.get("hp", 100)) \
			- FallingObjectOwner.COLLAPSE_HP_DAMAGE
		if int(hc["hp"]) <= 0:
			kill_creature(hcid, "crushed by a cave-in")
	# Safe default gated behind VRF_12_4_COLLAPSE_VARIANTS.
	var collapse_cfg: Dictionary = AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_COLLAPSE_VARIANTS
	var collapse_lbl: String = str(collapse_cfg["surface_label"]) if z >= world.surface_z else str(collapse_cfg["cavern_label"])
	return emit_catalogue_announcement(collapse_lbl, {}, Vector3i(x, y, impact_z), ents)


# =============================================================================
# Prompt 12.4: Announcement Catalogue III — Real Simulation Event Methods
# =============================================================================

## Cancels a contiguous designation area on the same z-level (leaving all tiles undug
## until redesignated) so damp-stone and warm-stone cancellations fire ONCE per area.
func _cancel_dig_designation_area(sx: int, sy: int, sz: int, desig_flag: int, job_type: String) -> int:
	var queue: Array[Vector2i] = [Vector2i(sx, sy)]
	var visited: Dictionary = {Vector2i(sx, sy): true}
	var cancelled_tiles: int = 0
	while not queue.is_empty():
		var p: Vector2i = queue.pop_front()
		if not world.in_bounds(p.x, p.y, sz):
			continue
		var ti: int = world.idx(p.x, p.y, sz)
		if (world.designation[ti] & desig_flag) == 0 and (p.x != sx or p.y != sy):
			continue
		world.clear_designation_flag(p.x, p.y, sz, desig_flag | SimWorld.DF_MARKER | SimWorld.DF_AUTOMINE)
		cancelled_tiles += 1
		for j in jobs:
			if not bool(j.get("done", false)) and str(j.get("type", "")) == job_type and int(j.get("x", -1)) == p.x and int(j.get("y", -1)) == p.y and int(j.get("z", -1)) == sz:
				j["done"] = true
				var aid: int = int(j.get("assigned_id", 0))
				if aid > 0:
					var ac: Dictionary = get_creature_by_id(aid)
					if not ac.is_empty() and int(ac.get("job_id", 0)) == int(j.get("id", 0)):
						ac["job_id"] = 0
						ac["state"] = "Idle"
		for d in DIRS_4:
			var np: Vector2i = Vector2i(p.x + d.x, p.y + d.y)
			if not visited.has(np) and world.in_bounds(np.x, np.y, sz):
				var nti: int = world.idx(np.x, np.y, sz)
				if (world.designation[nti] & desig_flag) != 0:
					visited[np] = true
					queue.append(np)
	return cancelled_tiles


## Real simulation event: construction or furniture placement cannot finish.
func fail_building_completion(building_name: String, loc: Vector3i, actor: Dictionary = {}) -> Dictionary:
	var ents: Array = []
	if not actor.is_empty():
		ents.append(_make_entity_ref(int(actor.get("id", 0)), str(actor.get("name", "Dwarf")), "creature"))
	return emit_catalogue_announcement("UNABLE_TO_COMPLETE_BUILDING", {"building": building_name}, loc, ents)


## Real simulation event: construction suspended when blocked (resumes silently when unblocked).
func suspend_construction(dwarf: Dictionary, building: Dictionary) -> Dictionary:
	if building.is_empty():
		return {}
	building["suspended"] = true
	var dname: String = str(dwarf.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var bname: String = str(building.get("name", "Building"))
	var loc: Vector3i = Vector3i(int(building.get("x", 0)), int(building.get("y", 0)), int(building.get("z", world.surface_z)))
	var ents: Array = [_make_entity_ref(int(building.get("id", 0)), bname, "building")]
	if not dwarf.is_empty():
		ents.append(_make_entity_ref(int(dwarf.get("id", 0)), dname, "creature"))
	return emit_catalogue_announcement("CONSTRUCTION_SUSPENDED", {"name": dname, "Profession": dprof, "building": bname}, loc, ents)


## Resumes a suspended construction silently (no announcement emitted).
func resume_construction(building: Dictionary) -> void:
	if not building.is_empty():
		building["suspended"] = false


## Real simulation event: mechanism linkage suspended when blocked (resumes silently when unblocked).
func suspend_mechanism_linkage(dwarf: Dictionary, building: Dictionary) -> Dictionary:
	if building.is_empty():
		return {}
	building["link_suspended"] = true
	var dname: String = str(dwarf.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var bname: String = str(building.get("name", "Mechanism"))
	var loc: Vector3i = Vector3i(int(building.get("x", 0)), int(building.get("y", 0)), int(building.get("z", world.surface_z)))
	var ents: Array = [_make_entity_ref(int(building.get("id", 0)), bname, "building")]
	if not dwarf.is_empty():
		ents.append(_make_entity_ref(int(dwarf.get("id", 0)), dname, "creature"))
	return emit_catalogue_announcement("MECHANISM_LINK_SUSPENDED", {"name": dname, "Profession": dprof, "building": bname}, loc, ents)


## Resumes a suspended mechanism linkage silently (no announcement emitted).
func resume_mechanism_linkage(building: Dictionary) -> void:
	if not building.is_empty():
		building["link_suspended"] = false


## Real simulation event: building loses power; all queued jobs at that building are removed and announced.
func handle_building_power_loss(building: Dictionary) -> Dictionary:
	if building.is_empty():
		return {}
	building["powered"] = false
	var bid: int = int(building.get("id", 0))
	var bx: int = int(building.get("x", 0))
	var by: int = int(building.get("y", 0))
	var bz: int = int(building.get("z", world.surface_z))
	var bname: String = str(building.get("name", "Building"))
	var removed_jobs: int = 0
	for j in jobs:
		if bool(j.get("done", false)):
			continue
		if int(j.get("building_id", 0)) == bid or (int(j.get("x", -1)) == bx and int(j.get("y", -1)) == by and int(j.get("z", -1)) == bz):
			j["done"] = true
			removed_jobs += 1
			var aid: int = int(j.get("assigned_id", 0))
			if aid > 0:
				var ac: Dictionary = get_creature_by_id(aid)
				if not ac.is_empty() and int(ac.get("job_id", 0)) == int(j.get("id", 0)):
					ac["job_id"] = 0
					ac["state"] = "Idle"
	if removed_jobs <= 0:
		return {}
	return emit_catalogue_announcement("POWER_LOST_JOB_REMOVED", {"building": bname}, Vector3i(bx, by, bz), [_make_entity_ref(bid, bname, "building")])


## Real simulation event: completes one job of a manager work order; announces completion ONCE when the last job finishes.
func complete_work_order_job(wo_id: int) -> Dictionary:
	for wo in work_orders:
		if int(wo.get("id", 0)) != wo_id:
			continue
		if str(wo.get("status", "Active")) == "Completed":
			return {}
		var rem: int = maxi(0, int(wo.get("qty", 1)) - 1)
		wo["qty"] = rem
		if rem == 0:
			wo["status"] = "Completed"
			return emit_catalogue_announcement("WORK_ORDER_COMPLETE", {"order": str(wo.get("name", "Work Order"))})
		return {}
	return {}


## Real simulation event: building destroyed or toppled.
## Ghost toppling names the ghost's action (GHOST_TOPPLE) rather than pretending an invader did it.
func destroy_building(building_id: int, cause: String = "invader", actor: Dictionary = {}) -> Dictionary:
	if not buildings_by_id.has(building_id):
		return {}
	var b: Dictionary = buildings_by_id[building_id]
	var bname: String = str(b.get("name", "Building"))
	var bx: int = int(b.get("x", 0))
	var by: int = int(b.get("y", 0))
	var bz: int = int(b.get("z", world.surface_z))
	var bw: int = int(b.get("w", 1))
	var bh: int = int(b.get("h", 1))
	for dy in range(bh):
		for dx in range(bw):
			world.remove_building_occupant(bx + dx, by + dy, bz, building_id)
	buildings_by_id.erase(building_id)
	for idx in range(buildings.size() - 1, -1, -1):
		if int(buildings[idx].get("id", 0)) == building_id:
			buildings.remove_at(idx)
			break
	var loc: Vector3i = Vector3i(bx, by, bz)
	var ents: Array = [_make_entity_ref(building_id, bname, "building")]
	if not actor.is_empty():
		ents.append(_make_entity_ref(int(actor.get("id", 0)), str(actor.get("name", "Unknown")), "creature"))
	var is_ghost: bool = (cause.strip_edges().to_lower() == "ghost") or (str(actor.get("species", "")).to_lower() == "ghost")
	if is_ghost:
		var gname: String = str(actor.get("name", "an unburied dwarf"))
		return emit_catalogue_announcement("GHOST_TOPPLE", {"ghost": gname, "building": bname}, loc, ents)
	return emit_catalogue_announcement("BUILDING_DESTROYED", {"building": bname}, loc, ents)


## Real simulation event: engraving melted by magma or defaced; masterwork engraving loss also feeds creator's grief.
func melt_or_deface_engraving(x: int, y: int, z: int, melted: bool = true) -> Dictionary:
	if not world.in_bounds(x, y, z):
		return {}
	var ti: int = world.idx(x, y, z)
	if not world.tile_engravings.has(ti):
		return {}
	var eng: Dictionary = (world.tile_engravings[ti] as Dictionary).duplicate(true)
	world.tile_engravings.erase(ti)
	world.smoothing[ti] = SimWorld.SMOOTH_SMOOTHED
	world.render_revision += 1
	var mat_name: String = GlyphTable.get_material_name(world.material[ti])
	var loc: Vector3i = Vector3i(x, y, z)
	var lbl: String = "ENGRAVING_MELTED" if melted else "ENGRAVING_DEFACED"
	var rec: Dictionary = emit_catalogue_announcement(lbl, {"tile": mat_name}, loc)
	if int(eng.get("quality", 0)) >= 5:
		var creator_id: int = int(eng.get("creator_id", 0))
		var creator: Dictionary = get_creature_by_id(creator_id) if creator_id > 0 else {}
		var cname: String = str(eng.get("creator_name", str(creator.get("name", "an engraver"))))
		var cprof: String = AnnouncementCatalogue.resolve_unit_profession(creator) if not creator.is_empty() else str(eng.get("creator_profession", "Engraver"))
		if not creator.is_empty():
			creator["stress"] = int(creator.get("stress", 0)) + 25
		emit_catalogue_announcement("MASTERPIECE_LOST", {"item": "engraving", "name": cname, "Profession": cprof}, loc)
	return rec


## Real simulation event: animal trap catches a vermin/creature.
func trigger_animal_trap_catch(trap: Dictionary, vermin_name: String) -> Dictionary:
	if trap.is_empty() or vermin_name.strip_edges().is_empty():
		return {}
	trap["caught_vermin"] = vermin_name
	var loc: Vector3i = Vector3i(int(trap.get("x", 0)), int(trap.get("y", 0)), int(trap.get("z", world.surface_z)))
	return emit_catalogue_announcement("ANIMAL_TRAP_CATCH", {"vermin": vermin_name}, loc, [_make_entity_ref(int(trap.get("id", 0)), str(trap.get("name", "Animal Trap")), "building")])


## Real simulation event: animal trap robbed of its bait or catch.
func trigger_animal_trap_robbed(trap: Dictionary, contents: String) -> Dictionary:
	if trap.is_empty() or contents.strip_edges().is_empty():
		return {}
	trap["caught_vermin"] = ""
	trap["bait"] = ""
	var loc: Vector3i = Vector3i(int(trap.get("x", 0)), int(trap.get("y", 0)), int(trap.get("z", world.surface_z)))
	return emit_catalogue_announcement("ANIMAL_TRAP_ROBBED", {"contents": contents}, loc, [_make_entity_ref(int(trap.get("id", 0)), str(trap.get("name", "Animal Trap")), "building")])


## Real simulation event: vermin escapes a cage or animal trap.
func trigger_vermin_escape(source_kind: String, vermin_name: String, loc: Vector3i) -> Dictionary:
	if vermin_name.strip_edges().is_empty():
		return {}
	var lbl: String = "VERMIN_TRAP_ESCAPE" if source_kind.strip_edges().to_lower() == "trap" else "VERMIN_CAGE_ESCAPE"
	return emit_catalogue_announcement(lbl, {"vermin": vermin_name}, loc)


## Real simulation event: vermin bites a dwarf.
func trigger_vermin_bite(dwarf: Dictionary, vermin_name: String) -> Dictionary:
	if dwarf.is_empty() or vermin_name.strip_edges().is_empty():
		return {}
	dwarf["hp"] = maxi(1, int(dwarf.get("hp", 100)) - 3)
	var dname: String = str(dwarf.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var loc: Vector3i = Vector3i(int(dwarf.get("x", 0)), int(dwarf.get("y", 0)), int(dwarf.get("z", world.surface_z)))
	return emit_catalogue_announcement("VERMIN_BITE", {"name": dname, "Profession": dprof, "vermin": vermin_name}, loc, [_make_entity_ref(int(dwarf.get("id", 0)), dname, "creature")])


## Real simulation event: dwarf disturbs vermin.
func trigger_vermin_disturbed(dwarf: Dictionary, vermin_name: String) -> Dictionary:
	if dwarf.is_empty() or vermin_name.strip_edges().is_empty():
		return {}
	var dname: String = str(dwarf.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var loc: Vector3i = Vector3i(int(dwarf.get("x", 0)), int(dwarf.get("y", 0)), int(dwarf.get("z", world.surface_z)))
	return emit_catalogue_announcement("VERMIN_DISTURBED", {"name": dname, "Profession": dprof, "vermin": vermin_name}, loc, [_make_entity_ref(int(dwarf.get("id", 0)), dname, "creature")])


## Real simulation event: gremlin performs a mischief act (lever, pressure_plate, cage, restraint).
## Fires ONLY when a real gremlin creature performs the act; never scripted on a timer.
func trigger_gremlin_act(gremlin: Dictionary, act: String, target_building: Dictionary) -> Dictionary:
	if gremlin.is_empty() or target_building.is_empty():
		return {}
	if str(gremlin.get("species", "")).to_lower() != "gremlin":
		return {}
	var bname: String = str(target_building.get("name", "Mechanism"))
	var loc: Vector3i = Vector3i(int(target_building.get("x", 0)), int(target_building.get("y", 0)), int(target_building.get("z", world.surface_z)))
	var ents: Array = [
		_make_entity_ref(int(gremlin.get("id", 0)), str(gremlin.get("name", "Gremlin")), "creature"),
		_make_entity_ref(int(target_building.get("id", 0)), bname, "building"),
	]
	match act.strip_edges().to_lower():
		"lever":
			target_building["state"] = "pulled"
			return emit_catalogue_announcement("GREMLIN_LEVER", {"lever": bname}, loc, ents)
		"pressure_plate":
			target_building["triggered"] = true
			return emit_catalogue_announcement("GREMLIN_PRESSURE_PLATE", {"plate": bname}, loc, ents)
		"cage":
			target_building["open"] = true
			return emit_catalogue_announcement("GREMLIN_CAGE", {"cage": bname}, loc, ents)
		"restraint", "chain":
			target_building["undone"] = true
			return emit_catalogue_announcement("GREMLIN_RESTRAINT", {"restraint": bname}, loc, ents)
	return {}


## Real simulation event: weather state transition (once per change of state; respects InitConfig WEATHER).
## Underground play never suppresses surface weather announcements.
func set_weather_state(new_weather: String, detail: String = "") -> Dictionary:
	if not InitConfig.is_weather_enabled():
		return {}
	var w: String = new_weather.strip_edges().to_lower()
	if w == current_weather:
		return {}
	current_weather = w
	match w:
		"rain":
			return emit_catalogue_announcement("WEATHER_BECOMES_RAIN")
		"snow":
			return emit_catalogue_announcement("WEATHER_BECOMES_SNOW")
		"clear":
			return emit_catalogue_announcement("WEATHER_BECOMES_CLEAR")
		"strange_rain":
			var mat: String = detail if not detail.is_empty() else "ichor"
			return emit_catalogue_announcement("WEATHER_STRANGE_RAIN", {"material": mat})
		"evil_cloud":
			var ctype: String = detail if not detail.is_empty() else "thralling fog"
			return emit_catalogue_announcement("WEATHER_EVIL_CLOUD", {"cloud_type": ctype})
	return {}


func _step_weather_simulation() -> void:
	if not InitConfig.is_weather_enabled():
		return
	var s_state: Dictionary = _compute_current_season_state()
	var s_name: String = str(s_state.get("season", "spring"))
	var roll: int = rng_events.next_int(0, 99)
	if current_weather != "clear":
		if roll < 45:
			set_weather_state("clear")
		return
	if embark_is_evil and roll < 15:
		if roll < 8:
			set_weather_state("strange_rain", "blood")
		else:
			set_weather_state("evil_cloud", "dust cloud")
		return
	var b_id: int = world.biome_id[world.idx(world.camp_x, world.camp_y, world.surface_z)] if world != null else 1
	var bdef: Dictionary = BiomeTable.get_biome(b_id)
	var bkey: String = str(bdef.get("key", "temperate_grassland"))
	if bkey == "desert":
		return
	if s_name == "winter" or bkey == "tundra":
		if roll < 22:
			set_weather_state("snow")
	elif roll < 22:
		set_weather_state("rain")


## Computes current season state. R5 pinned: NO hemisphere flip in 0.47.05; tropical wet/dry wording interim.
func _compute_current_season_state() -> Dictionary:
	var d_now: Dictionary = get_date_dict()
	var yr: int = int(d_now.get("year", start_year))
	var m_idx: int = int(d_now.get("month_idx", 0))
	if embark_is_tropical:
		# Safe default gated behind VRF_12_4_WET_DRY_WORDING (owned by Prompt 52.1).
		var wd_cfg: Dictionary = AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_WET_DRY_WORDING
		var is_wet_north: bool = (m_idx >= 3 and m_idx <= 8)
		var is_wet: bool = is_wet_north # R5 pinned: no hemisphere season flip in 0.47.05
		var cycle_lbl: String = str(wd_cfg["wet_label"]) if is_wet else str(wd_cfg["dry_label"])
		var cycle_name: String = "wet" if is_wet else "dry"
		var cycle_year: int = yr
		return {
			"key": "%d:%s" % [cycle_year, cycle_name],
			"label_id": cycle_lbl,
			"season": cycle_name,
			"season_idx": 1 if is_wet else 0,
		}
	var base_idx: int = (m_idx / 3) % 4
	var eff_idx: int = base_idx # R5 pinned: seasons simultaneous both hemispheres (0.40.09)
	var labels: Array[String] = ["SEASON_SPRING", "SEASON_SUMMER", "SEASON_AUTUMN", "SEASON_WINTER"]
	var names: Array[String] = ["spring", "summer", "autumn", "winter"]
	return {
		"key": "%d:%s" % [yr, names[eff_idx]],
		"label_id": labels[eff_idx],
		"season": names[eff_idx],
		"season_idx": eff_idx,
	}


## Checks season boundary using persistent key (never doubled on save/reload; never skipped if paused at midnight).
func check_season_boundary() -> Dictionary:
	var st: Dictionary = _compute_current_season_state()
	var cur_key: String = str(st["key"])
	if last_announced_season_key.is_empty():
		last_announced_season_key = cur_key
		last_season_idx = int(st["season_idx"])
		return {}
	if cur_key != last_announced_season_key:
		last_announced_season_key = cur_key
		last_season_idx = int(st["season_idx"])
		return emit_catalogue_announcement(str(st["label_id"]))
	return {}


## Checks food stocks for FOOD_WARNING (fires once per shortage, re-arms on recovery).
## Safe default gated behind VRF_12_4_FOOD_WARNING; NO low-drink warning exists and NO drink warning ever fires.
func check_food_warning() -> Dictionary:
	var cfg: Dictionary = AnnouncementCatalogue.SAFE_DEFAULT_VRF_12_4_FOOD_WARNING
	var pop: int = maxi(1, _count_faction("fortress"))
	var food_stock: int = int(resources.get("food", 0))
	var low_thresh: int = maxi(int(cfg["low_min"]), pop * int(cfg["low_per_dwarf"]))
	var rearm_thresh: int = maxi(int(cfg["rearm_min"]), pop * int(cfg["rearm_per_dwarf"]))
	if food_stock <= low_thresh and food_warning_armed:
		food_warning_armed = false
		return emit_catalogue_announcement(str(cfg["label_id"]))
	elif food_stock >= rearm_thresh and not food_warning_armed:
		food_warning_armed = true
	return {}


## Real simulation event: citizen starves to death.
func trigger_starvation_death(dwarf: Dictionary) -> Dictionary:
	if dwarf.is_empty():
		return {}
	var dname: String = str(dwarf.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var loc: Vector3i = Vector3i(int(dwarf.get("x", 0)), int(dwarf.get("y", 0)), int(dwarf.get("z", world.surface_z)))
	kill_creature(int(dwarf.get("id", 0)), "starvation")
	return emit_catalogue_announcement("DEATH_STARVATION", {"name": dname, "Profession": dprof}, loc, [_make_entity_ref(int(dwarf.get("id", 0)), dname, "creature")])


## Real simulation event: citizen dies of thirst.
func trigger_dehydration_death(dwarf: Dictionary) -> Dictionary:
	if dwarf.is_empty():
		return {}
	var dname: String = str(dwarf.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(dwarf)
	var loc: Vector3i = Vector3i(int(dwarf.get("x", 0)), int(dwarf.get("y", 0)), int(dwarf.get("z", world.surface_z)))
	kill_creature(int(dwarf.get("id", 0)), "dehydration")
	return emit_catalogue_announcement("DEATH_DEHYDRATION", {"name": dname, "Profession": dprof}, loc, [_make_entity_ref(int(dwarf.get("id", 0)), dname, "creature")])


## Real simulation event: research breakthrough at a library.
func trigger_research_breakthrough(scholar: Dictionary, topic: String) -> Dictionary:
	if scholar.is_empty() or topic.strip_edges().is_empty():
		return {}
	var dname: String = str(scholar.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(scholar)
	var loc: Vector3i = Vector3i(int(scholar.get("x", 0)), int(scholar.get("y", 0)), int(scholar.get("z", world.surface_z)))
	return emit_catalogue_announcement("RESEARCH_BREAKTHROUGH", {"name": dname, "Profession": dprof, "topic": topic}, loc, [_make_entity_ref(int(scholar.get("id", 0)), dname, "creature")])


## Real simulation event: performance begins.
func trigger_performance_begin(performer: Dictionary, performance_name: String, present: int = 2) -> Dictionary:
	if performer.is_empty() or performance_name.strip_edges().is_empty() or not R8Owner.can_perform(present):
		return {}
	var dname: String = str(performer.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(performer)
	var loc: Vector3i = Vector3i(int(performer.get("x", 0)), int(performer.get("y", 0)), int(performer.get("z", world.surface_z)))
	return emit_catalogue_announcement("ACTIVITY_PERFORMANCE_BEGIN", {"name": dname, "Profession": dprof, "performance": performance_name}, loc, [_make_entity_ref(int(performer.get("id", 0)), dname, "creature")])


## Real simulation event: performance ends.
func trigger_performance_end(performer: Dictionary, performance_name: String) -> Dictionary:
	if performer.is_empty() or performance_name.strip_edges().is_empty():
		return {}
	var dname: String = str(performer.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(performer)
	var loc: Vector3i = Vector3i(int(performer.get("x", 0)), int(performer.get("y", 0)), int(performer.get("z", world.surface_z)))
	return emit_catalogue_announcement("ACTIVITY_PERFORMANCE_END", {"name": dname, "Profession": dprof, "performance": performance_name}, loc, [_make_entity_ref(int(performer.get("id", 0)), dname, "creature")])


## Real simulation event: apprenticeship begins.
func trigger_apprenticeship(apprentice: Dictionary, master: Dictionary) -> Dictionary:
	if apprentice.is_empty() or master.is_empty():
		return {}
	var aname: String = str(apprentice.get("name", "Urist"))
	var aprof: String = AnnouncementCatalogue.resolve_unit_profession(apprentice)
	var mname: String = str(master.get("name", "Master"))
	var mprof: String = AnnouncementCatalogue.resolve_unit_profession(master)
	var loc: Vector3i = Vector3i(int(apprentice.get("x", 0)), int(apprentice.get("y", 0)), int(apprentice.get("z", world.surface_z)))
	return emit_catalogue_announcement("ACTIVITY_APPRENTICESHIP", {"name": aname, "Profession": aprof, "master": mname, "MasterProfession": mprof}, loc, [
		_make_entity_ref(int(apprentice.get("id", 0)), aname, "creature"),
		_make_entity_ref(int(master.get("id", 0)), mname, "creature"),
	])


## Real simulation event: composition created.
func trigger_composition(composer: Dictionary, title: String, form: String) -> Dictionary:
	if composer.is_empty() or title.strip_edges().is_empty() or form.strip_edges().is_empty():
		return {}
	var dname: String = str(composer.get("name", "Urist"))
	var dprof: String = AnnouncementCatalogue.resolve_unit_profession(composer)
	var loc: Vector3i = Vector3i(int(composer.get("x", 0)), int(composer.get("y", 0)), int(composer.get("z", world.surface_z)))
	return emit_catalogue_announcement("ACTIVITY_COMPOSITION", {"name": dname, "Profession": dprof, "title": title, "form": form}, loc, [_make_entity_ref(int(composer.get("id", 0)), dname, "creature")])


## Deterministic biome-driven plant growth using BiomeTable density and species rules.
## Strictly skips cleared tiles (FLAG_CLEARED), camp zone, fluids, buildings, and stockpiles.
func _step_biome_plant_growth() -> void:
	var sz: int = world.surface_z
	for _attempt in range(4):
		var gx: int = rng_events.next_int(2, world.width - 3)
		var gy: int = rng_events.next_int(2, world.height - 3)
		if abs(gx - world.camp_x) + abs(gy - world.camp_y) <= 8:
			continue
		var ti: int = world.idx(gx, gy, sz)
		if world.shape[ti] != SimWorld.SHAPE_FLOOR:
			continue
		if world.is_cleared_idx(ti) or world.is_constructed_idx(ti):
			continue
		if world.fluid_type[ti] != SimWorld.F_NONE and world.fluid_depth[ti] > 0:
			continue
		if world.stockpile[ti] != SimWorld.S_NONE:
			continue
		if not world.get_buildings_at(gx, gy, sz).is_empty():
			continue
		var bdef: Dictionary = BiomeTable.get_biome(world.biome_id[ti])
		var cur_fl: int = world.flora[ti]
		if cur_fl == SimWorld.FLORA_SAPLING:
			var t_list: Array = bdef.get("tree_species", [])
			if not t_list.is_empty() and rng_events.next_chance(20):
				var chosen: int = int(t_list[rng_events.next_int(0, t_list.size() - 1)])
				world.set_flora(gx, gy, sz, chosen)
		elif cur_fl == SimWorld.FLORA_NONE:
			var sap_id: int = int(bdef.get("sapling_species", 0))
			var sap_chance: float = float(bdef.get("sapling_pct_mid", 0.0))
			if sap_id > 0 and sap_chance > 0.0 and float(rng_events.next_int(0, 999)) < sap_chance * 10.0:
				world.set_flora(gx, gy, sz, sap_id)


func compute_state_digest() -> Dictionary:
	var c_hash: int = 2166136261
	for c in creatures:
		for v in [int(c["id"]), int(c["x"]), int(c["y"]), int(c["z"]), int(c["hp"]), int(c["hunger"]), int(c["energy"]), int(c["job_id"]), int(c.get("carrying_item_id", 0))]:
			c_hash = ((c_hash ^ (v & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF

	var e_hash: int = 2166136261
	for it in items:
		for v in [int(it["id"]), int(it["x"]), int(it["y"]), int(it["z"]), int(it["carried_by"])]:
			e_hash = ((e_hash ^ (v & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
	for b in buildings:
		for v in [int(b["id"]), int(b["x"]), int(b["y"]), int(b["z"]), int(b["material"])]:
			e_hash = ((e_hash ^ (v & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
	for n in notes:
		for v in [int(n["id"]), int(n["x"]), int(n["y"]), int(n["z"]), int(n["symbol"]), int(n["fg"]), int(n["bg"])]:
			e_hash = ((e_hash ^ (v & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		for bi in ("%s|%s" % [str(n["name"]), str(n["text"])]).to_utf8_buffer():
			e_hash = ((e_hash ^ int(bi)) * 16777619) & 0xFFFFFFFF
	for r in patrol_routes:
		e_hash = ((e_hash ^ (int(r["id"]) & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF
		for bi in str(r["name"]).to_utf8_buffer():
			e_hash = ((e_hash ^ int(bi)) * 16777619) & 0xFFFFFFFF
		for wp in r.get("waypoints", []):
			for v in [int(wp["x"]), int(wp["y"]), int(wp["z"])]:
				e_hash = ((e_hash ^ (v & 0xFFFFFFFF)) * 16777619) & 0xFFFFFFFF

	var a_hash: int = 2166136261
	for a in announcements:
		var s: String = "%d|%d|%s" % [int(a["tick"]), int(a["color"]), str(a["text"])]
		for bi in s.to_utf8_buffer():
			a_hash = ((a_hash ^ int(bi)) * 16777619) & 0xFFFFFFFF

	var w_hash: int = world.compute_hash()
	var r_hash: int = (rng_world.state_hash() ^ rng_creatures.state_hash() ^ rng_events.state_hash()) & 0xFFFFFFFF
	var combined: int = ((c_hash ^ e_hash ^ a_hash ^ w_hash ^ r_hash ^ tick ^ river_inflow_volume ^ river_outflow_volume ^ edge_arrivals ^ edge_departures) & 0xFFFFFFFF)

	return {
		"tick": tick,
		"date": get_date_string(),
		"creatures_hash": c_hash,
		"entities_hash": e_hash,
		"announcements_hash": a_hash,
		"world_hash": w_hash,
		"rng_hash": r_hash,
		"combined_hash": combined,
		"announcement_count": announcements.size(),
	}


func _export_announcement_queue_state() -> Dictionary:
	var qs: Dictionary = announcement_queue_state.duplicate(true) if not announcement_queue_state.is_empty() else AnnouncementPresentation.make_empty_queue_state(game_mode)
	qs["mode"] = game_mode
	qs["saved_tick"] = tick
	qs["bottom_lines"] = []
	for bl in bottom_announcement_lines:
		(qs["bottom_lines"] as Array).append(AnnouncementPresentation.normalize_bottom_line_entry(bl, tick))
	return qs


func serialize(compact: bool = false) -> Dictionary:
	normalize_squads()
	normalize_nest_claims()
	normalize_workshop_profiles()
	normalize_skill_records()
	normalize_holdings()
	normalize_offsite()
	normalize_standing_orders()
	normalize_trade_depot_goods()
	normalize_caravans()
	normalize_farm_plots()
	var disc_list: Array[int] = []
	var disc_keys: Array = discovered_features.keys()
	disc_keys.sort()
	for dk in disc_keys:
		disc_list.append(int(dk))

	var out: Dictionary = {
		"schemaVersion": SCHEMA_VERSION,
		"varied_ground_tiles": varied_ground_tiles,
		"seed": world_seed,
		"world_seed_str": world_seed_str,
		"worldgen_params": _merged_worldgen_params(world.get_worldgen_params(), worldgen_params),
		"tick": tick,
		"start_year": start_year,
		"fortress_name": fortress_name,
		"fortress_native_name": fortress_native_name,
		"group_name": group_name,
		"world_name": world_name,
		"adventurer_name": adventurer_name,
		"artifact_name": artifact_name,
		"rng_world": rng_world.serialize(),
		"rng_creatures": rng_creatures.serialize(),
		"rng_events": rng_events.serialize(),
		"rng_names": rng_names.serialize(),
		"world": world.serialize_delta(world_seed) if compact else world.serialize(),
		"creatures": creatures.duplicate(true),
		"deceased_units": deceased_units.duplicate(true),
		"items": items.duplicate(true),
		"buildings": buildings.duplicate(true),
		"jobs": jobs.duplicate(true),
		"job_tombstones": job_tombstones.duplicate(true),
		"kitchen_permissions": kitchen_permissions.duplicate(true),
		"stone_permissions": stone_permissions.duplicate(true),
		"notes": notes.duplicate(true),
		"note_defaults": note_defaults.duplicate(true),
		"patrol_routes": patrol_routes.duplicate(true),
		"squads": squads.duplicate(true),
		"uniforms": uniforms.duplicate(true),
		"burrows": burrows.duplicate(true),
		"nest_claims": nest_claims.duplicate(true),
		"workshop_profiles": workshop_profiles.duplicate(true),
		"holdings": holdings.duplicate(true),
		"holdings_origin_civ_id": holdings_origin_civ_id,
		"holdings_seeded": holdings_seeded,
		"offsite_origin": offsite_origin.duplicate(true),
		"offsite_neighbours": offsite_neighbours.duplicate(true),
		"offsite_seeded": offsite_seeded,
		"standing_orders": standing_orders.duplicate(true),
		"trade_depot_goods": trade_depot_goods.duplicate(true),
		"caravans": caravans.duplicate(true),
		"caravan_arrivals_count": caravan_arrivals_count,
		"population_cap": population_cap,
		"strict_population_cap": strict_population_cap,
		"visitor_cap": visitor_cap,
		"migrant_waves_count": migrant_waves_count,
		"next_migrant_wave_tick": next_migrant_wave_tick,
		"last_migrant_wave_tick": last_migrant_wave_tick,
		"last_migrant_wave_size": last_migrant_wave_size,
		"next_caravan_id": next_caravan_id,
		"eggs": eggs.duplicate(true),
		"stockpile_defs": stockpile_defs.duplicate(true),
		"zones": zones.duplicate(true),
		"locations": locations.duplicate(true),
		"activities": activities.duplicate(true),
		"flows": flows.duplicate(true),
		"crimes": crimes.duplicate(true),
		"next_crime_id": next_crime_id,
		"written_contents": written_contents.duplicate(true),
		"next_written_content_id": next_written_content_id,
		"world_sites": world_sites.duplicate(true),
		"world_locations": world_locations.duplicate(true),
		"agreements": agreements.duplicate(true),
		"next_agreement_id": next_agreement_id,
		"next_world_site_id": next_world_site_id,
		"embark_site_id": embark_site_id,
		"conversation_state": conversation_state.duplicate(true),
		"creature_raws": creature_raws.duplicate(true),
		"historical_entities": historical_entities.duplicate(true),
		"entity_raws": entity_raws.duplicate(true),
		"next_historical_entity_id": next_historical_entity_id,
		"historical_figures": historical_figures.duplicate(true),
		"work_orders": work_orders.duplicate(true),
		"macros": macros.duplicate(true),
		"next_job_id": next_job_id,
		"next_creature_id": next_creature_id,
		"next_item_id": next_item_id,
		"next_building_id": next_building_id,
		"next_note_id": next_note_id,
		"next_route_id": next_route_id,
		"next_squad_id": next_squad_id,
		"next_uniform_id": next_uniform_id,
		"next_burrow_id": next_burrow_id,
		"next_egg_id": next_egg_id,
		"next_zone_id": next_zone_id,
		"next_location_id": next_location_id,
		"next_activity_id": next_activity_id,
		"next_work_order_id": next_work_order_id,
		"next_macro_id": next_macro_id,
		"next_historical_figure_id": next_historical_figure_id,
		"next_site_id": next_site_id,
		"next_artifact_id": next_artifact_id,
		"macro_playback_state": macro_playback_state.duplicate(true),
		"allocator_counters": RngInputIdContract.counter_snapshot(self),
		"repath_count": repath_count,
		"river_inflow_volume": river_inflow_volume,
		"river_outflow_volume": river_outflow_volume,
		"edge_arrivals": edge_arrivals,
		"edge_departures": edge_departures,
		"resources": resources.duplicate(true),
		"game_mode": game_mode,
		"announcements": announcements.duplicate(true),
		"bottom_announcement_lines": bottom_announcement_lines.duplicate(true),
		"announcement_queue_state": _export_announcement_queue_state(),
		"time_controls_state": time_controls_state.duplicate(true),
		"calendar_boundary_state": calendar_boundary_state.duplicate(true),
		"total_announcements_added": total_announcements_added,
		"announcement_seq": announcement_seq,
		"scripted_tick_bursts": _scripted_tick_bursts.duplicate(true),
		"reports": reports.duplicate(true),
		"next_report_id": next_report_id,
		"next_report_event_id": next_report_event_id,
		"pending_report_flags": pending_report_flags.duplicate(true),
		"active_report_flags": active_report_flags.duplicate(true),
		"last_report_degradation_tick": last_report_degradation_tick,
		"report_degradation_eval_count": report_degradation_eval_count,
		"report_mode_transition_discharged": report_mode_transition_discharged.duplicate(true),
		"justice_knowledge": justice_knowledge.duplicate(true),
		"unit_state_last_tick": unit_state_last_tick.duplicate(true),
		"adventure_hour": adventure_hour,
		"adventure_player_id": adventure_player_id,
		"adventure_companion_ids": adventure_companion_ids.duplicate(),
		"adventure_pos": [adventure_pos.x, adventure_pos.y, adventure_pos.z],
		"adventure_combat_feed": adventure_combat_feed.duplicate(true),
		"announcement_routing_overrides": announcement_routing_overrides.duplicate(true),
		"mandates": mandates.duplicate(true),
		"next_mandate_id": next_mandate_id,
		"entity_positions_state": entity_positions_state.duplicate(true),
		"petitions": petitions.duplicate(true),
		"next_petition_id": next_petition_id,
		"siege_active": siege_active,
		"transient_state": transient_state.duplicate(true),
		"last_season_idx": last_season_idx,
		"last_announced_season_key": last_announced_season_key,
		"embark_hemisphere": embark_hemisphere,
		"embark_is_tropical": embark_is_tropical,
		"embark_is_evil": embark_is_evil,
		"current_weather": current_weather,
		"food_warning_armed": food_warning_armed,
		"job_cancel_filter": job_cancel_filter,
		"forbidden_area_tiles": forbidden_area_tiles.keys(),
		"destroyed_items_log": destroyed_items_log.duplicate(true),
		"total_job_cancellations": total_job_cancellations,
		"input_queue": RngInputIdContract.serialize_input_queue(input_queue),
		"input_history": input_history.duplicate(true),  # Prompt 14.1 scripted-input persistence
		"fluid_queue": fluid_queue.duplicate(),
		"temp_queue": temp_queue.duplicate(),
		"discovered_features": disc_list,
		"legends_entries": legends_entries.duplicate(true),
		"legends_visited": legends_visited.duplicate(true),
		"camera": camera.serialize() if camera != null else CameraState.new().serialize(),
	}
	if not compact:
		out["palette_slots"] = CP437.PALETTE_SIZE
		out["palette"] = CP437.export_palette_table()
		out["ui_colors"] = CP437.UI_COLORS.duplicate(true)
		out["announcement_types"] = CP437.ANNOUNCEMENT_TYPES.duplicate(true)
		out["legends_colors"] = CP437.LEGENDS_COLORS.duplicate(true)
		out["glyph_table"] = GlyphTable.export_table()
		out["creature_table"] = CreatureTable.export_table()
		out["biome_table"] = BiomeTable.export_table()
		out["visibility_rules"] = VisibilityRules.export_table()
		out["notes_routes_spec"] = NotesRoutes.export_spec()
		out["text_entry_spec"] = TextEntry.export_spec()
	return out


static func deserialize(data: Dictionary) -> Simulation:
	var wg_params: Dictionary = {}
	if data.get("worldgen_params") is Dictionary:
		wg_params = data["worldgen_params"]
	elif data.get("world") is Dictionary and (data["world"] as Dictionary).get("params") is Dictionary:
		wg_params = (data["world"] as Dictionary)["params"]

	wg_params = wg_params.duplicate(true)
	if int(wg_params.get("sky_levels", 0)) < SimWorld.DEFAULT_SKY_LEVELS:
		wg_params["sky_levels"] = SimWorld.DEFAULT_SKY_LEVELS
	wg_params["start_year"] = int(data.get("start_year", 251))
	var sim := Simulation.new(int(data.get("seed", 1337)), wg_params)
	sim.varied_ground_tiles = bool(data.get("varied_ground_tiles", true))
	sim.tick = int(data.get("tick", 0))
	sim.start_year = maxi(1, int(data.get("start_year", 251)))
	sim.world_seed_str = str(data.get("world_seed_str", str(sim.world_seed)))
	sim.fortress_name = str(data.get("fortress_name", sim.fortress_name))
	sim.fortress_native_name = str(data.get("fortress_native_name", sim.fortress_native_name))
	sim.group_name = str(data.get("group_name", sim.group_name))
	sim.world_name = str(data.get("world_name", sim.world_name))
	sim.adventurer_name = str(data.get("adventurer_name", sim.adventurer_name))
	sim.artifact_name = str(data.get("artifact_name", sim.artifact_name))

	if data.get("rng_world") is Dictionary:
		sim.rng_world = DfStreamRng.deserialize_stream(data["rng_world"])
	if data.get("rng_creatures") is Dictionary:
		sim.rng_creatures = DfStreamRng.deserialize_stream(data["rng_creatures"])
	if data.get("rng_events") is Dictionary:
		sim.rng_events = DfStreamRng.deserialize_stream(data["rng_events"])
	if data.get("rng_names") is Dictionary:
		sim.rng_names = DfStreamRng.deserialize_stream(data["rng_names"])
	if data.get("world") is Dictionary:
		sim.world = SimWorld.deserialize(data["world"])
		sim.world.world_seed = sim.world_seed
		sim.worldgen_params = _merged_worldgen_params(sim.world.get_worldgen_params(), wg_params)

	sim.creatures.clear()
	sim.creatures_by_id.clear()
	if data.get("creatures") is Array:
		for c in data["creatures"]:
			if c is Dictionary:
				var cd: Dictionary = c.duplicate(true)
				if not cd.has("species") or str(cd["species"]).is_empty():
					cd["species"] = CreatureTable._infer_legacy_species_id(cd)
				if not cd.has("nickname"):
					cd["nickname"] = ""
				if not cd.has("custom_profession"):
					cd["custom_profession"] = ""
				if not cd.has("stress"):
					cd["stress"] = 0
				if not cd.has("stress_pending"):
					cd["stress_pending"] = 0
				if not cd.has("needs"):
					cd["needs"] = NeedsThoughtsOwner.generate_needs(int(cd.get("id", 0))) if str(cd.get("species", "")) == "dwarf" and str(cd.get("faction", "")) in ["fortress", "citizen"] else []
				if not cd.has("emotions"):
					cd["emotions"] = []
				sim.ensure_breakdown_fields(cd)
				if not cd.has("founder"):
					cd["founder"] = false
				cd["color"] = CP437.clamp_slot(int(cd.get("color", CP437.LIGHT_GREY)))
				sim.creatures.append(cd)
				sim.creatures_by_id[int(cd["id"])] = cd

	sim.deceased_units.clear()
	if data.get("deceased_units") is Array:
		for dc in data["deceased_units"]:
			if dc is Dictionary:
				sim.deceased_units.append((dc as Dictionary).duplicate(true))

	sim.items.clear()
	sim.items_by_id.clear()
	if data.get("items") is Array:
		for it in data["items"]:
			if it is Dictionary:
				var idict: Dictionary = it.duplicate(true)
				sim.items.append(idict)
				sim.items_by_id[int(idict["id"])] = idict

	sim.buildings.clear()
	sim.buildings_by_id.clear()
	if data.get("buildings") is Array:
		for b in data["buildings"]:
			if b is Dictionary:
				var bdict: Dictionary = b.duplicate(true)
				if not bdict.has("base_name"):
					bdict["base_name"] = str(bdict.get("name", "Building"))
				if not bdict.has("custom_name"):
					bdict["custom_name"] = ""
				sim.buildings.append(bdict)
				sim.buildings_by_id[int(bdict["id"])] = bdict

	sim.jobs.clear()
	if data.get("jobs") is Array:
		for j in data["jobs"]:
			if j is Dictionary:
				sim.jobs.append(j.duplicate(true))
	sim.job_tombstones.clear()
	if data.get("job_tombstones") is Dictionary:
		sim.job_tombstones = (data["job_tombstones"] as Dictionary).duplicate(true)

	sim.notes.clear()
	sim.notes_by_tile.clear()
	var max_note_id: int = 0
	if data.get("notes") is Array:
		for raw_n in data["notes"]:
			if raw_n is Dictionary:
				var nd: Dictionary = raw_n as Dictionary
				var nx: int = int(nd.get("x", 0))
				var ny: int = int(nd.get("y", 0))
				var nz: int = int(nd.get("z", 0))
				if sim.world.in_bounds(nx, ny, nz):
					var ti: int = sim.world.idx(nx, ny, nz)
					if NotesRoutes.SINGLE_NOTE_PER_TILE and sim.notes_by_tile.has(ti):
						continue
					var nid: int = int(nd.get("id", max_note_id + 1))
					max_note_id = maxi(max_note_id, nid)
					var cleaned_note: Dictionary = {
						"id": nid,
						"x": nx,
						"y": ny,
						"z": nz,
						"name": NotesRoutes.normalize_note_name(str(nd.get("name", ""))),
						"text": NotesRoutes.normalize_note_text(str(nd.get("text", ""))),
						"symbol": int(nd.get("symbol", NotesRoutes.DEFAULT_SYMBOL)) & 255,
						"fg": CP437.clamp_slot(int(nd.get("fg", NotesRoutes.DEFAULT_FG))),
						"bg": CP437.clamp_slot(int(nd.get("bg", NotesRoutes.DEFAULT_BG))),
					}
					sim.notes.append(cleaned_note)
					sim.notes_by_tile[ti] = cleaned_note

	if data.get("note_defaults") is Dictionary:
		var def_d: Dictionary = data["note_defaults"] as Dictionary
		sim.note_defaults = {
			"symbol": int(def_d.get("symbol", NotesRoutes.DEFAULT_SYMBOL)) & 255,
			"fg": CP437.clamp_slot(int(def_d.get("fg", NotesRoutes.DEFAULT_FG))),
			"bg": CP437.clamp_slot(int(def_d.get("bg", NotesRoutes.DEFAULT_BG))),
		}

	sim.patrol_routes.clear()
	sim.patrol_routes_by_id.clear()
	var max_route_id: int = 0
	if data.get("patrol_routes") is Array:
		for raw_r in data["patrol_routes"]:
			if raw_r is Dictionary:
				var rd: Dictionary = raw_r as Dictionary
				var rid: int = int(rd.get("id", max_route_id + 1))
				max_route_id = maxi(max_route_id, rid)
				var wps_clean: Array = []
				var raw_wps: Variant = rd.get("waypoints")
				if raw_wps is Array:
					for raw_wp in (raw_wps as Array):
						if raw_wp is Dictionary:
							var wpd: Dictionary = raw_wp as Dictionary
							var wx: int = clampi(int(wpd.get("x", 0)), 0, maxi(0, sim.world.width - 1))
							var wy: int = clampi(int(wpd.get("y", 0)), 0, maxi(0, sim.world.height - 1))
							var wz: int = clampi(int(wpd.get("z", 0)), 0, maxi(0, sim.world.depth - 1))
							wps_clean.append({"x": wx, "y": wy, "z": wz})
				var cleaned_route: Dictionary = {
					"id": rid,
					"name": NotesRoutes.normalize_route_name(str(rd.get("name", "")), rid),
					"waypoints": wps_clean,
				}
				sim.patrol_routes.append(cleaned_route)
				sim.patrol_routes_by_id[rid] = cleaned_route

	if data.get("squads") is Array:
		sim.squads.clear()
		for sq in data["squads"]:
			if sq is Dictionary:
				sim.squads.append((sq as Dictionary).duplicate(true))
	sim.normalize_squads()
	if data.get("uniforms") is Array:
		sim.uniforms.clear()
		for u in data["uniforms"]:
			if u is Dictionary:
				sim.uniforms.append((u as Dictionary).duplicate(true))
	if data.get("burrows") is Array:
		sim.burrows.clear()
		for b in data["burrows"]:
			if b is Dictionary:
				sim.burrows.append((b as Dictionary).duplicate(true))
	# Egg Phase 1: old saves have neither key; defaults are empty
	# records normalized from live nest_box buildings, no egg invented.
	sim.nest_claims.clear()
	if data.get("nest_claims") is Array:
		for cl in data["nest_claims"]:
			if cl is Dictionary:
				sim.nest_claims.append((cl as Dictionary).duplicate(true))
	sim.eggs.clear()
	if data.get("eggs") is Array:
		for e in data["eggs"]:
			if e is Dictionary:
				sim.eggs.append((e as Dictionary).duplicate(true))
	sim.normalize_nest_claims()
	sim.normalize_farm_plots()
	# Profiles Phase 1: old saves have no workshop_profiles key;
	# defaults are empty/-1 provisional records normalized from
	# live workshop buildings, no restriction invented.
	sim.workshop_profiles.clear()
	if data.get("workshop_profiles") is Array:
		for pr in data["workshop_profiles"]:
			if pr is Dictionary:
				sim.workshop_profiles.append((pr as Dictionary).duplicate(true))
	sim.normalize_workshop_profiles()
	sim.normalize_skill_records()
	# Holdings Phase 1 Tier A: old saves have no holdings keys;
	# the R3 old-save default is unruled, so the branch taken
	# here is empty store / unseeded with 0 holdings invented,
	# reported exact, never asserted as genuine truth.
	sim.holdings.clear()
	sim.holdings_origin_civ_id = int(data.get("holdings_origin_civ_id", -1))
	sim.holdings_seeded = bool(data.get("holdings_seeded", false))
	if data.get("holdings") is Array:
		for h in data["holdings"]:
			if h is Dictionary:
				sim.holdings.append((h as Dictionary).duplicate(true))
	sim.normalize_holdings()
	# Offsite Phase 1 Tier A: old saves have no offsite keys;
	# the branch taken here is empty record / unseeded with
	# 0 civs invented, reported exact, never asserted as
	# genuine empty/unknown wording (O1/R5-gated).
	sim.offsite_origin = (data["offsite_origin"] as Dictionary).duplicate(true) if data.get("offsite_origin") is Dictionary else {}
	sim.offsite_neighbours.clear()
	if data.get("offsite_neighbours") is Array:
		for nb in data["offsite_neighbours"]:
			if nb is Dictionary:
				sim.offsite_neighbours.append((nb as Dictionary).duplicate(true))
	sim.offsite_seeded = bool(data.get("offsite_seeded", false))
	sim.normalize_offsite()
	# Standing Tier A: old saves have no standing_orders key;
	# container is created empty, 0 toggles/defaults invented
	# (ST2-gated), job_cancel_filter preserved by its own field.
	sim.standing_orders = (data["standing_orders"] as Dictionary).duplicate(true) if data.get("standing_orders") is Dictionary else {"keys": [], "values": {}}
	sim.normalize_standing_orders()
	# Trade Tier A: old saves have no trade_depot_goods key;
	# container is created empty, 0 goods/pending invented
	# (old-save default display TR1/R6-gated, not asserted).
	sim.trade_depot_goods.clear()
	if data.get("trade_depot_goods") is Array:
		for rec in data["trade_depot_goods"]:
			if rec is Dictionary:
				sim.trade_depot_goods.append((rec as Dictionary).duplicate(true))
	sim.normalize_trade_depot_goods()
	# M1 Lane 6: old saves have no caravans/count keys; empty store
	# and count 0, 0 caravans invented.
	sim.caravans.clear()
	if data.get("caravans") is Array:
		for rec in data["caravans"]:
			if rec is Dictionary:
				sim.caravans.append((rec as Dictionary).duplicate(true))
	sim.caravan_arrivals_count = maxi(0, int(data.get("caravan_arrivals_count", 0)))
	sim.next_caravan_id = maxi(1, int(data.get("next_caravan_id", 1)))
	sim.normalize_caravans()
	# M1 migrant wave: old saves have no cap/wave keys; shipped
	# cap defaults apply, wave count 0 and the next wave is a
	# season out, so no wave or count is invented on load.
	sim.population_cap = maxi(0, int(data.get("population_cap", 200)))
	sim.strict_population_cap = maxi(0, int(data.get("strict_population_cap", 220)))
	sim.visitor_cap = maxi(0, int(data.get("visitor_cap", 100)))
	sim.migrant_waves_count = maxi(0, int(data.get("migrant_waves_count", 0)))
	sim.last_migrant_wave_tick = int(data.get("last_migrant_wave_tick", -1))
	sim.last_migrant_wave_size = maxi(0, int(data.get("last_migrant_wave_size", 0)))
	if data.has("next_migrant_wave_tick"):
		sim.next_migrant_wave_tick = int(data.get("next_migrant_wave_tick", 0))
	else:
		sim.next_migrant_wave_tick = sim.tick + TickPhaseCalendar.TICKS_PER_SEASON
	if data.get("stockpile_defs") is Array:
		sim.stockpile_defs.clear()
		for sp in data["stockpile_defs"]:
			if sp is Dictionary:
				sim.stockpile_defs.append((sp as Dictionary).duplicate(true))
	if data.get("entity_positions_state") is Dictionary \
			and not (data["entity_positions_state"] as Dictionary).is_empty():
		sim.entity_positions_state = (
			data["entity_positions_state"] as Dictionary).duplicate(true)
	if data.get("zones") is Array:
		sim.zones.clear()
		for z in data["zones"]:
			if z is Dictionary:
				sim.zones.append((z as Dictionary).duplicate(true))
	if data.get("locations") is Array:
		sim.locations.clear()
		for loc in data["locations"]:
			if loc is Dictionary:
				sim.locations.append((loc as Dictionary).duplicate(true))
	if data.get("activities") is Array:
		sim.activities.clear()
		for act in data["activities"]:
			if act is Dictionary:
				sim.activities.append((act as Dictionary).duplicate(true))
	# Flow records: old saves have no key (empty store, no
	# flow invented); only exact-shape genuine records load.
	sim.flows.clear()
	if data.get("flows") is Array:
		for rec in data["flows"]:
			if FlowTypesOwner.is_valid_flow(rec):
				sim.flows.append((rec as Dictionary).duplicate(true))
	# Crime records persist (genuine justice records do not
	# lapse): old saves have no key (empty store, no crime
	# invented); dictionary records load as held, mode_id
	# re-stamped from the T_mode table when absent, and the
	# id counter never reissues a live id.
	sim.crimes.clear()
	if data.get("crimes") is Array:
		for rec in data["crimes"]:
			if rec is Dictionary:
				var crime: Dictionary = (rec as Dictionary).duplicate(true)
				if not crime.has("mode_id"):
					crime["mode_id"] = CrimeTypesOwner.crime_mode_value(
						str(crime.get("mode", "")))
				sim.crimes.append(crime)
	sim.next_crime_id = maxi(1, int(data.get("next_crime_id", 1)))
	for crime in sim.crimes:
		sim.next_crime_id = maxi(sim.next_crime_id,
			int(crime.get("id", 0)) + 1)
	# Written contents persist (genuine world records do not
	# lapse): old saves have no key (empty store, no work
	# invented); only records in the genuine 14-field shape
	# with measured type/styles load, and the id counter
	# never reissues a live id.
	sim.written_contents.clear()
	if data.get("written_contents") is Array:
		for rec in data["written_contents"]:
			if WrittenContentTypesOwner.is_valid_record(rec):
				sim.written_contents.append(
					(rec as Dictionary).duplicate(true))
	sim.next_written_content_id = maxi(0,
		int(data.get("next_written_content_id", 0)))
	for rec in sim.written_contents:
		sim.next_written_content_id = maxi(
			sim.next_written_content_id,
			int(rec.get("id", -1)) + 1)
	# World sites persist (genuine world records do not
	# lapse): only records in the genuine 84-field shape
	# with measured type/buildings load, and the id counter
	# never reissues a live id. Old saves have no key: the
	# reset-seeded embark PlayerFortress stands, renamed to
	# the saved fortress, and no other site is invented.
	if data.get("world_sites") is Array:
		sim.world_sites.clear()
		for rec in data["world_sites"]:
			if SiteTypesOwner.is_valid_record(rec):
				sim.world_sites.append(
					(rec as Dictionary).duplicate(true))
		sim.next_world_site_id = maxi(1,
			int(data.get("next_world_site_id", 1)))
		for rec in sim.world_sites:
			sim.next_world_site_id = maxi(
				sim.next_world_site_id,
				int(rec.get("id", 0)) + 1)
		sim.embark_site_id = int(data.get("embark_site_id", -1))
		if sim.get_world_site(sim.embark_site_id).is_empty():
			sim.embark_site_id = -1
			for rec in sim.world_sites:
				if int(rec.get("type", -1)) == 0:
					sim.embark_site_id = int(rec["id"])
					break
	else:
		var seeded := sim.embark_world_site()
		if not seeded.is_empty():
			seeded["name"] = sim.fortress_native_name
			seeded["created_year"] = sim.start_year
	# World locations persist with their sites: only
	# records in the genuine per-type field shape load.
	# Old saves have no key: locations are reconstructed
	# unnamed from each loaded site's buildings type
	# list (type and site are known, the name is not
	# invented), keeping site buildings and the location
	# store in step. Each site's next_building_id never
	# reissues a live per-site id.
	sim.world_locations.clear()
	if data.get("world_locations") is Array:
		for rec in data["world_locations"]:
			if LocationTypesOwner.is_valid_record(rec):
				sim.world_locations.append(
					(rec as Dictionary).duplicate(true))
	else:
		for site in sim.world_sites:
			var building_id := 0
			for building_v in site["buildings"]:
				var rec := LocationTypesOwner.make_record(
					int(building_v), building_id,
					int(site["id"]), "")
				if not rec.is_empty():
					sim.world_locations.append(rec)
				building_id += 1
	for site in sim.world_sites:
		for rec in sim.world_locations:
			if int(rec["site_id"]) == int(site["id"]):
				site["next_building_id"] = maxi(
					int(site.get("next_building_id", 0)),
					int(rec["id"]) + 1)
	if data.get("conversation_state") is Dictionary \
			and ConversationTypesOwner.is_valid_conversation_state(
				data["conversation_state"]):
		sim.conversation_state = (
			data["conversation_state"] as Dictionary).duplicate(true)
	if data.get("creature_raws") is Array:
		sim.creature_raws.clear()
		for raw in data["creature_raws"]:
			if raw is Dictionary:
				sim.creature_raws.append((raw as Dictionary).duplicate(true))
	if data.get("historical_entities") is Array:
		sim.historical_entities.clear()
		for ent in data["historical_entities"]:
			if ent is Dictionary \
					and EntityFlagsOwner.is_valid_entity(ent):
				sim.historical_entities.append(
					(ent as Dictionary).duplicate(true))
	if data.get("entity_raws") is Array:
		sim.entity_raws.clear()
		for eraw in data["entity_raws"]:
			if eraw is Dictionary \
					and str(eraw.get("code", "")) != "":
				sim.entity_raws.append(
					(eraw as Dictionary).duplicate(true))
	sim.next_historical_entity_id = maxi(1,
		int(data.get("next_historical_entity_id", 1)))
	for ent in sim.historical_entities:
		sim.next_historical_entity_id = maxi(
			sim.next_historical_entity_id,
			int(ent.get("id", 0)) + 1)
	if data.get("historical_figures") is Array:
		sim.historical_figures.clear()
		for fig in data["historical_figures"]:
			if fig is Dictionary \
					and HistoricalFigureFlagsOwner \
					.is_valid_figure(fig):
				sim.historical_figures.append(
					(fig as Dictionary).duplicate(true))
	if data.get("work_orders") is Array:
		sim.work_orders.clear()
		for wo in data["work_orders"]:
			if wo is Dictionary:
				sim.work_orders.append((wo as Dictionary).duplicate(true))
	if data.get("kitchen_permissions") is Dictionary:
		sim.kitchen_permissions = (data["kitchen_permissions"] as Dictionary).duplicate(true)
	if data.get("stone_permissions") is Dictionary:
		sim.stone_permissions = (data["stone_permissions"] as Dictionary).duplicate(true)
	if data.get("macros") is Array:
		sim.macros.clear()
		for m in data["macros"]:
			if m is Dictionary:
				sim.macros.append((m as Dictionary).duplicate(true))

	var _max_live := func(arr: Array) -> int:
		var m := 0
		for e in arr:
			if e is Dictionary:
				m = maxi(m, int(e.get("id", 0)))
		return m
	sim.next_job_id = RngInputIdContract.restore_counter(int(data.get("next_job_id", 1)), _max_live.call(sim.jobs))
	sim.next_creature_id = RngInputIdContract.restore_counter(int(data.get("next_creature_id", 1)), maxi(_max_live.call(sim.creatures), _max_live.call(sim.deceased_units)))
	sim.next_item_id = RngInputIdContract.restore_counter(int(data.get("next_item_id", 1)), _max_live.call(sim.items))
	sim.next_building_id = RngInputIdContract.restore_counter(int(data.get("next_building_id", 1)), _max_live.call(sim.buildings))
	sim.next_note_id = maxi(max_note_id + 1, int(data.get("next_note_id", max_note_id + 1)))
	sim.next_route_id = maxi(max_route_id + 1, int(data.get("next_route_id", max_route_id + 1)))
	sim.next_squad_id = RngInputIdContract.restore_counter(int(data.get("next_squad_id", 1)), _max_live.call(sim.squads))
	sim.next_uniform_id = int(data.get("next_uniform_id", sim.uniforms.size() + 1))
	sim.next_burrow_id = int(data.get("next_burrow_id", sim.burrows.size() + 1))
	sim.next_egg_id = RngInputIdContract.restore_counter(int(data.get("next_egg_id", 1)), _max_live.call(sim.eggs))
	sim.next_zone_id = int(data.get("next_zone_id", sim.zones.size() + 1))
	sim.next_location_id = int(data.get("next_location_id", sim.locations.size() + 1))
	sim.next_activity_id = RngInputIdContract.restore_counter(int(data.get("next_activity_id", 1)), _max_live.call(sim.activities))
	sim.next_work_order_id = int(data.get("next_work_order_id", sim.work_orders.size() + 1))
	sim.next_macro_id = RngInputIdContract.restore_counter(int(data.get("next_macro_id", 1)), _max_live.call(sim.macros))
	sim.next_historical_figure_id = RngInputIdContract.restore_counter(int(data.get("next_historical_figure_id", 1)), _max_live.call(sim.historical_figures))
	sim.next_site_id = RngInputIdContract.restore_counter(int(data.get("next_site_id", 1)), 0)
	sim.next_artifact_id = RngInputIdContract.restore_counter(int(data.get("next_artifact_id", 1)), 0)
	if data.get("macro_playback_state") is Dictionary:
		sim.macro_playback_state = (data["macro_playback_state"] as Dictionary).duplicate(true)
	sim.repath_count = int(data.get("repath_count", 0))
	sim.river_inflow_volume = int(data.get("river_inflow_volume", 0))
	sim.river_outflow_volume = int(data.get("river_outflow_volume", 0))
	sim.edge_arrivals = int(data.get("edge_arrivals", 0))
	sim.edge_departures = int(data.get("edge_departures", 0))

	if data.get("resources") is Dictionary:
		for k in sim.resources.keys():
			if data["resources"].has(k):
				sim.resources[k] = int(data["resources"][k])

	sim.game_mode = str(data.get("game_mode", "fortress"))
	sim.announcements.clear()
	if data.get("announcements") is Array:
		for a in data["announcements"]:
			if a is Dictionary:
				var ad: Dictionary = a.duplicate(true)
				var cslot: int = CP437.clamp_slot(int(ad.get("color_slot", ad.get("color", CP437.WHITE))))
				ad["color"] = cslot
				ad["color_slot"] = cslot
				if not ad.has("date_str") or str(ad.get("date_str", "")).is_empty():
					ad["date_str"] = sim.get_date_string_for_tick(int(ad.get("tick", 0)))
				else:
					var expected_ds: String = sim.get_date_string_for_tick(int(ad.get("tick", 0)))
					if str(ad.get("date_str", "")) != expected_ds:
						ad["date_str"] = expected_ds
				ad["date"] = str(ad["date_str"])
				if not ad.has("event_type"):
					ad["event_type"] = _infer_event_type(str(ad.get("label", "routine")))
				if not ad.has("category"):
					ad["category"] = str(ad["event_type"]).to_lower()
				if not ad.has("has_location"):
					ad["has_location"] = (ad.get("x", null) != null and ad.get("y", null) != null and ad.get("z", null) != null)
				if not ad.has("involved_entities"):
					ad["involved_entities"] = []
				if not ad.has("routing") or not (ad["routing"] is Dictionary):
					ad["routing"] = AnnouncementsConfig.get_routing(str(ad["event_type"]))
				else:
					var rd: Dictionary = (ad["routing"] as Dictionary).duplicate()
					if not rd.has("d_display") and rd.has("display"):
						rd["d_display"] = bool(rd["display"])
					if not rd.has("a_display"):
						rd["a_display"] = false
					if not rd.has("box") and rd.has("popup"):
						rd["box"] = bool(rd["popup"])
					if not rd.has("ucr"):
						rd["ucr"] = false
					if not rd.has("ucr_a"):
						rd["ucr_a"] = false
					ad["routing"] = rd
				if not ad.has("seq"):
					ad["seq"] = int(ad.get("id", sim.announcements.size() + 1))
				sim.announcements.append(ad)
	while sim.announcements.size() > MAX_ANNOUNCEMENT_LIST:
		sim.announcements.remove_at(0)
	sim.total_announcements_added = maxi(sim.announcements.size(), int(data.get("total_announcements_added", sim.announcements.size())))
	var max_ann_seq: int = sim.total_announcements_added
	for a_rec in sim.announcements:
		max_ann_seq = maxi(max_ann_seq, int(a_rec.get("seq", 0)))
	sim.announcement_seq = maxi(max_ann_seq, int(data.get("announcement_seq", max_ann_seq)))
	sim._scripted_tick_bursts.clear()
	if data.get("scripted_tick_bursts") is Array:
		for sb in data["scripted_tick_bursts"]:
			if sb is Dictionary:
				sim._scripted_tick_bursts.append((sb as Dictionary).duplicate(true))
	sim.session_gamelog.clear()

	# Restore row (g) bottom_announcement_lines and full 7-row announcement_queue_state verbatim (serialise-exactly; never rebuild-from-log).
	sim.bottom_announcement_lines.clear()
	var qs_raw: Variant = data.get("announcement_queue_state", null)
	if qs_raw is Dictionary and not (qs_raw as Dictionary).is_empty():
		var qs_copy: Dictionary = (qs_raw as Dictionary).duplicate(true)
		sim.announcement_queue_state = qs_copy
		var raw_bl: Variant = qs_copy.get("bottom_lines", data.get("bottom_announcement_lines", []))
		if raw_bl is Array:
			for bl_item in (raw_bl as Array):
				if bl_item is Dictionary:
					sim.bottom_announcement_lines.append(AnnouncementPresentation.normalize_bottom_line_entry(bl_item as Dictionary, sim.tick))
	else:
		sim.announcement_queue_state = AnnouncementPresentation.make_empty_queue_state(sim.game_mode)
		if data.get("bottom_announcement_lines") is Array:
			for bl_item in (data["bottom_announcement_lines"] as Array):
				if bl_item is Dictionary:
					sim.bottom_announcement_lines.append(AnnouncementPresentation.normalize_bottom_line_entry(bl_item as Dictionary, sim.tick))
		sim.announcement_queue_state["bottom_lines"] = sim.bottom_announcement_lines.duplicate(true)
	if data.get("time_controls_state") is Dictionary:
		sim.time_controls_state = (data["time_controls_state"] as Dictionary).duplicate(true)
	if data.get("calendar_boundary_state") is Dictionary:
		sim.calendar_boundary_state = (data["calendar_boundary_state"] as Dictionary).duplicate(true)

	sim.reports.clear()
	var max_rep_id: int = 0
	var max_ev_id: int = 0
	if data.get("reports") is Array:
		for r_item in data["reports"]:
			if r_item is Dictionary:
				var rdict: Dictionary = ReportsSystem.normalize_report(r_item as Dictionary)
				max_rep_id = maxi(max_rep_id, int(rdict.get("id", 0)))
				var r_evs: Array = rdict.get("events", [])
				for ev_item in r_evs:
					if ev_item is Dictionary:
						max_ev_id = maxi(max_ev_id, int((ev_item as Dictionary).get("event_id", 0)))
				sim.reports.append(rdict)
	sim.next_report_id = maxi(max_rep_id + 1, int(data.get("next_report_id", max_rep_id + 1)))
	sim.next_report_event_id = maxi(max_ev_id + 1, int(data.get("next_report_event_id", max_ev_id + 1)))
	sim.pending_report_flags = ReportsSystem.normalize_flags(data.get("pending_report_flags", {}))
	sim.active_report_flags = ReportsSystem.normalize_flags(data.get("active_report_flags", data.get("pending_report_flags", {})))
	sim.last_report_degradation_tick = int(data.get("last_report_degradation_tick", -1))
	sim.report_degradation_eval_count = int(data.get("report_degradation_eval_count", 0))
	sim.report_mode_transition_discharged.clear()
	if data.get("report_mode_transition_discharged") is Dictionary:
		for dk in (data["report_mode_transition_discharged"] as Dictionary).keys():
			sim.report_mode_transition_discharged[str(dk)] = int(data["report_mode_transition_discharged"][dk])
	if data.get("justice_knowledge") is Dictionary:
		var jkd: Dictionary = (data["justice_knowledge"] as Dictionary).duplicate(true)
		sim.justice_knowledge = {
			"cases": jkd.get("cases", {}) if jkd.get("cases") is Dictionary else {},
			"conspiracies": jkd.get("conspiracies", {}) if jkd.get("conspiracies") is Dictionary else {},
			"interrogation_records": jkd.get("interrogation_records", []) if jkd.get("interrogation_records") is Array else [],
			"known_facts": jkd.get("known_facts", []) if jkd.get("known_facts") is Array else [],
		}
	else:
		sim.justice_knowledge = _make_empty_justice_knowledge()
	sim.unit_state_last_tick.clear()
	if data.get("unit_state_last_tick") is Dictionary:
		for uk in (data["unit_state_last_tick"] as Dictionary).keys():
			sim.unit_state_last_tick[str(uk)] = int(data["unit_state_last_tick"][uk])
	sim.adventure_hour = clampi(int(data.get("adventure_hour", 6)), 0, 23)
	sim.adventure_player_id = int(data.get("adventure_player_id", 0))
	sim.adventure_companion_ids.clear()
	if data.get("adventure_companion_ids") is Array:
		for cid_v in (data["adventure_companion_ids"] as Array):
			sim.adventure_companion_ids.append(int(cid_v))
	if data.get("adventure_pos") is Array and (data["adventure_pos"] as Array).size() >= 3:
		var ap: Array = data["adventure_pos"] as Array
		sim.adventure_pos = Vector3i(int(ap[0]), int(ap[1]), int(ap[2]))
	sim.adventure_combat_feed.clear()
	if data.get("adventure_combat_feed") is Array:
		for af_v in (data["adventure_combat_feed"] as Array):
			if af_v is Dictionary:
				sim.adventure_combat_feed.append((af_v as Dictionary).duplicate(true))
	sim.announcement_routing_overrides.clear()
	if data.get("announcement_routing_overrides") is Dictionary:
		for rk in (data["announcement_routing_overrides"] as Dictionary).keys():
			if data["announcement_routing_overrides"][rk] is Dictionary:
				sim.announcement_routing_overrides[str(rk).to_upper()] = (data["announcement_routing_overrides"][rk] as Dictionary).duplicate(true)

	sim.mandates.clear()
	if data.get("mandates") is Array:
		for m in data["mandates"]:
			if m is Dictionary:
				sim.mandates.append((m as Dictionary).duplicate(true))
	sim.next_mandate_id = RngInputIdContract.restore_counter(int(data.get("next_mandate_id", 1)), _max_live.call(sim.mandates))
	sim.petitions.clear()
	if data.get("petitions") is Array:
		for pe in data["petitions"]:
			if pe is Dictionary:
				sim.petitions.append((pe as Dictionary).duplicate(true))
	sim.next_petition_id = RngInputIdContract.restore_counter(int(data.get("next_petition_id", 1)), _max_live.call(sim.petitions))
	# Agreements persist in the genuine 8-field shape;
	# only valid records load (old saves have no key and
	# honestly load 0), and the counter never reissues a
	# live id.
	sim.agreements.clear()
	if data.get("agreements") is Array:
		for rec in data["agreements"]:
			if AgreementTypesOwner.is_valid_record(rec):
				sim.agreements.append(
					(rec as Dictionary).duplicate(true))
	sim.next_agreement_id = maxi(
		int(data.get("next_agreement_id", 0)), 0)
	for rec in sim.agreements:
		sim.next_agreement_id = maxi(sim.next_agreement_id,
			int(rec["id"]) + 1)
	sim.siege_active = bool(data.get("siege_active", false))
	if data.get("transient_state") is Dictionary:
		sim.transient_state = (data["transient_state"] as Dictionary).duplicate(true)
	sim.embark_hemisphere = str(data.get("embark_hemisphere", "north")).strip_edges().to_lower()
	if sim.embark_hemisphere != "south":
		sim.embark_hemisphere = "north"
	sim.embark_is_tropical = bool(data.get("embark_is_tropical", false))
	sim.embark_is_evil = bool(data.get("embark_is_evil", false))
	sim.current_weather = str(data.get("current_weather", "clear")).strip_edges().to_lower()
	sim.food_warning_armed = bool(data.get("food_warning_armed", true))
	sim.job_cancel_filter = JobCancellationCatalogue.normalize_filter(str(data.get("job_cancel_filter", JobCancellationCatalogue.DEFAULT_FILTER)))
	sim.forbidden_area_tiles.clear()
	if data.get("forbidden_area_tiles") is Array:
		for fti in data["forbidden_area_tiles"]:
			sim.forbidden_area_tiles[int(fti)] = true
	sim.destroyed_items_log.clear()
	if data.get("destroyed_items_log") is Dictionary:
		for dk in (data["destroyed_items_log"] as Dictionary).keys():
			sim.destroyed_items_log[int(dk)] = str(data["destroyed_items_log"][dk])
	sim.total_job_cancellations = int(data.get("total_job_cancellations", 0))
	sim.last_season_idx = int(data.get("last_season_idx", sim._compute_current_season_state()["season_idx"]))
	sim.last_announced_season_key = str(data.get("last_announced_season_key", sim._compute_current_season_state()["key"]))

	sim.input_history.clear()
	if data.get("input_history") is Array:
		for h in data["input_history"]:
			if h is Dictionary:
				sim.input_history.append(h.duplicate(true))
	sim.input_queue.clear()
	if data.get("input_queue") is Array:
		for q in data["input_queue"]:
			if q is Dictionary:
				if RngInputIdContract.classify_input(q) in ["simulation_orders", "macro_playback"]:
					sim.input_queue.append(q.duplicate(true))

	sim.fluid_queue.clear()
	if data.get("fluid_queue") is Array:
		for fi in data["fluid_queue"]:
			sim.fluid_queue.append(int(fi))

	sim.temp_queue.clear()
	if data.get("temp_queue") is Array:
		for ti in data["temp_queue"]:
			sim.temp_queue.append(int(ti))

	sim.discovered_features.clear()
	if data.get("discovered_features") is Array:
		for df in data["discovered_features"]:
			sim.discovered_features[int(df)] = true

	if data.get("legends_entries") is Array:
		sim.legends_entries.clear()
		for le in data["legends_entries"]:
			if le is Dictionary:
				sim.legends_entries.append((le as Dictionary).duplicate(true))
	if data.get("legends_visited") is Dictionary:
		sim.legends_visited = (data["legends_visited"] as Dictionary).duplicate(true)

	if data.get("camera") is Dictionary:
		sim.camera = CameraState.deserialize(data["camera"] as Dictionary, sim.world)
	else:
		sim.camera = CameraState.new()
		sim.camera.reset_for_world(sim.world)

	sim.sync_legends()
	return sim


## Runs two independent simulations with the same seed and identical queued inputs
## for `ticks` ticks (default 1,000) and verifies identical announcements, creature
## positions, RNG states, occupant lists, and authoritative 3D world state.
static func run_determinism_test(test_seed: int, ticks: int = 1000, params: Dictionary = {}) -> Dictionary:
	var sim_a := Simulation.new(test_seed, params)
	var sim_b := Simulation.new(test_seed, params)

	var cx: int = sim_a.world.camp_x
	var cy: int = sim_a.world.camp_y
	var sz: int = sim_a.world.surface_z
	var z_entry: int = sim_a.world.z_soil_max

	var scripted_inputs: Dictionary = {
		10: [{"type": "designate_mine", "x": cx + 4, "y": cy, "z": z_entry}],
		15: [{"type": "designate_mine", "x": cx + 5, "y": cy, "z": z_entry}],
		40: [{"type": "designate_smooth", "x": cx + 1, "y": cy, "z": z_entry}],
		80: [{"type": "build_wall", "x": cx - 2, "y": cy - 2, "z": sz}],
		120: [{"type": "edit_traffic", "x": cx - 1, "y": cy, "z": sz}],
		150: [{"type": "build_door", "x": cx - 1, "y": cy - 2, "z": sz}],
		200: [{"type": "edit_contaminant", "x": cx, "y": cy - 1, "z": sz}],
		250: [{"type": "set_stockpile", "x": cx + 2, "y": cy - 2, "z": sz, "kind": SimWorld.S_WOOD}],
		400: [{"type": "designate_channel", "x": cx + 1, "y": cy + 1, "z": z_entry}],
		450: [{"type": "designate_mine", "x": 0, "y": cy, "z": sz}], # Edge-block test
	}

	for t in range(1, ticks + 1):
		if scripted_inputs.has(t):
			var cmds: Array = scripted_inputs[t]
			for cmd in cmds:
				sim_a.queue_input(cmd)
				sim_b.queue_input(cmd)
		sim_a.step_tick()
		sim_b.step_tick()

	var da: Dictionary = sim_a.compute_state_digest()
	var db: Dictionary = sim_b.compute_state_digest()

	var creatures_match: bool = sim_a.creatures.size() == sim_b.creatures.size()
	if creatures_match:
		for i in range(sim_a.creatures.size()):
			var ca: Dictionary = sim_a.creatures[i]
			var cb: Dictionary = sim_b.creatures[i]
			if int(ca["x"]) != int(cb["x"]) or int(ca["y"]) != int(cb["y"]) or int(ca["z"]) != int(cb["z"]) or str(ca["state"]) != str(cb["state"]):
				creatures_match = false
				break

	var ann_match: bool = sim_a.announcements.size() == sim_b.announcements.size()
	if ann_match:
		for i in range(sim_a.announcements.size()):
			var aa: Dictionary = sim_a.announcements[i]
			var ab: Dictionary = sim_b.announcements[i]
			if int(aa["tick"]) != int(ab["tick"]) or str(aa["text"]) != str(ab["text"]) or int(aa["color"]) != int(ab["color"]):
				ann_match = false
				break

	var passed: bool = (
		creatures_match
		and ann_match
		and int(da["world_hash"]) == int(db["world_hash"])
		and int(da["entities_hash"]) == int(db["entities_hash"])
		and int(da["rng_hash"]) == int(db["rng_hash"])
		and int(da["combined_hash"]) == int(db["combined_hash"])
	)

	return {
		"passed": passed,
		"seed": test_seed,
		"ticks": ticks,
		"creatures_match": creatures_match,
		"announcements_match": ann_match,
		"announcement_count": sim_a.announcements.size(),
		"hash_a": "%08X" % int(da["combined_hash"]),
		"hash_b": "%08X" % int(db["combined_hash"]),
		"rng_hash": "%08X" % int(da["rng_hash"]),
		"world_hash": "%08X" % int(da["world_hash"]),
	}


## Stages the complete DF 0.47.05 First Glyph Assignment Table acceptance checklist scene
## on surface_z (and surface_z + 1 for ramp-from-above ▼ and fluids-1-level-below).
## Returns a dictionary mapping item names to Vector3i world coordinates.
func load_acceptance_scene() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 1
	acceptance_landmarks.clear()

	# Clear active creatures/jobs/items/buildings in the gallery so every tile is unobstructed
	for c in creatures:
		world.remove_creature_occupant(int(c["x"]), int(c["y"]), int(c["z"]), int(c["id"]))
	creatures.clear()
	creatures_by_id.clear()
	for it in items:
		world.remove_item_occupant(int(it["x"]), int(it["y"]), int(it["z"]), int(it["id"]))
	items.clear()
	items_by_id.clear()
	for b in buildings:
		var fp: Vector2i = GlyphTable.get_building_footprint(b)
		var bx: int = int(b["x"])
		var by: int = int(b["y"])
		var bz: int = int(b["z"])
		var bid: int = int(b["id"])
		for dy_b in range(fp.y):
			for dx_b in range(fp.x):
				world.remove_building_occupant(bx + dx_b, by + dy_b, bz, bid)
	buildings.clear()
	buildings_by_id.clear()
	jobs.clear()
	fluid_queue.clear()
	temp_queue.clear()

	var sz: int = world.surface_z
	var az: int = mini(world.depth - 1, sz + 1)
	var ox: int = clampi(world.camp_x - 20, 4, world.width - 45)
	var oy: int = clampi(world.camp_y - 11, 4, world.height - 25)

	# Clear gallery rectangle (40 x 22) on surface_z and open sky on surface_z + 1
	for dy in range(-2, 22):
		for dx in range(-2, 40):
			var gx: int = ox + dx
			var gy: int = oy + dy
			if not world.in_bounds(gx, gy, sz):
				continue
			var ti: int = world.idx(gx, gy, sz)
			world.shape[ti] = SimWorld.SHAPE_FLOOR
			world.material[ti] = SimWorld.M_GRASS
			world.flora[ti] = SimWorld.FLORA_NONE
			world.designation[ti] = SimWorld.DF_NONE
			world.fluid_type[ti] = SimWorld.F_NONE
			world.fluid_depth[ti] = 0
			world.smoothing[ti] = SimWorld.SMOOTH_ROUGH
			world.stockpile[ti] = SimWorld.S_NONE
			world.traffic_cost[ti] = SimWorld.TRAFFIC_NORMAL
			world.tile_flags[ti] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT
			world.tile_engravings.erase(ti)
			world.tile_contaminants.erase(ti)
			world.tile_vapors.erase(ti)
			world.designation_priority.erase(ti)
			if az != sz:
				var ai: int = world.idx(gx, gy, az)
				world.shape[ai] = SimWorld.SHAPE_OPEN_SPACE
				world.material[ai] = SimWorld.M_AIR
				world.flora[ai] = SimWorld.FLORA_NONE
				world.fluid_type[ai] = SimWorld.F_NONE
				world.fluid_depth[ai] = 0
				world.tile_flags[ai] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT

	# --- ROW 0: Varied Ground, Sand (~), Surface Contexts (~ / ≈), Roads ---
	for k in range(4):
		world.material[world.idx(ox + k, oy, sz)] = SimWorld.M_GRASS
		world.material[world.idx(ox + 5 + k, oy, sz)] = SimWorld.M_SOIL
		world.material[world.idx(ox + 10 + k, oy, sz)] = SimWorld.M_GRANITE
	acceptance_landmarks["varied_ground_grass"] = Vector3i(ox, oy, sz)
	acceptance_landmarks["varied_ground_soil"] = Vector3i(ox + 5, oy, sz)
	acceptance_landmarks["rough_stone_floor"] = Vector3i(ox + 10, oy, sz)

	world.material[world.idx(ox + 15, oy, sz)] = SimWorld.M_YELLOW_SAND
	world.material[world.idx(ox + 16, oy, sz)] = SimWorld.M_RED_SAND
	world.material[world.idx(ox + 17, oy, sz)] = SimWorld.M_WHITE_SAND
	acceptance_landmarks["sand_yellow"] = Vector3i(ox + 15, oy, sz)

	world.material[world.idx(ox + 19, oy, sz)] = SimWorld.M_SOIL
	world.add_contaminant(ox + 19, oy, sz, "furrowed_soil", 1, CP437.BROWN)
	spawn_building("road_dirt", "Dirt Road", SimWorld.M_SOIL, ox + 20, oy, sz)
	world.add_contaminant(ox + 21, oy, sz, "blood_smear", 1, CP437.RED)
	world.add_contaminant(ox + 23, oy, sz, "snow", 1, CP437.WHITE)
	world.add_contaminant(ox + 24, oy, sz, "vomit", 1, CP437.GREEN)
	world.add_contaminant(ox + 25, oy, sz, "blood_pool", 2, CP437.RED)
	spawn_building("farm_plot", "Farm Plot", SimWorld.M_SOIL, ox + 26, oy, sz)
	spawn_building("road_paved", "Granite Paved Road", SimWorld.M_GRANITE, ox + 28, oy, sz)
	acceptance_landmarks["dirt_road"] = Vector3i(ox + 20, oy, sz)
	acceptance_landmarks["paved_road"] = Vector3i(ox + 28, oy, sz)

	# --- ROW 2: Shrubs ("), Sapling (τ), Surface Trees (♠ ♣ ↑ Γ ↨ ⌠ ╞), Tree Parts, Plump Helmet ---
	world.flora[world.idx(ox + 0, oy + 2, sz)] = SimWorld.FLORA_SHRUB
	world.flora[world.idx(ox + 1, oy + 2, sz)] = SimWorld.FLORA_SUN_BERRY
	world.flora[world.idx(ox + 2, oy + 2, sz)] = SimWorld.FLORA_FUNGI_SHRUB
	world.flora[world.idx(ox + 3, oy + 2, sz)] = SimWorld.FLORA_DIMPLE_CUP
	world.flora[world.idx(ox + 5, oy + 2, sz)] = SimWorld.FLORA_SAPLING
	world.flora[world.idx(ox + 7, oy + 2, sz)] = SimWorld.FLORA_TREE
	world.flora[world.idx(ox + 8, oy + 2, sz)] = SimWorld.FLORA_BIRCH
	world.flora[world.idx(ox + 9, oy + 2, sz)] = SimWorld.FLORA_PINE
	world.flora[world.idx(ox + 10, oy + 2, sz)] = SimWorld.FLORA_WILLOW
	world.flora[world.idx(ox + 11, oy + 2, sz)] = SimWorld.FLORA_CEDAR
	world.flora[world.idx(ox + 12, oy + 2, sz)] = SimWorld.FLORA_SAGUARO
	world.flora[world.idx(ox + 13, oy + 2, sz)] = SimWorld.FLORA_MANGROVE
	world.flora[world.idx(ox + 14, oy + 2, sz)] = SimWorld.FLORA_FEATHER_TREE
	world.flora[world.idx(ox + 16, oy + 2, sz)] = SimWorld.FLORA_TREE_TRUNK
	world.flora[world.idx(ox + 17, oy + 2, sz)] = SimWorld.FLORA_TREE_BRANCH
	world.flora[world.idx(ox + 18, oy + 2, sz)] = SimWorld.FLORA_TREE_ROOT
	world.flora[world.idx(ox + 19, oy + 2, sz)] = SimWorld.FLORA_TREE_CANOPY
	world.flora[world.idx(ox + 21, oy + 2, sz)] = SimWorld.FLORA_PLUMP_HELMET
	acceptance_landmarks["shrub"] = Vector3i(ox + 0, oy + 2, sz)
	acceptance_landmarks["cave_shrub"] = Vector3i(ox + 2, oy + 2, sz)
	acceptance_landmarks["sapling"] = Vector3i(ox + 5, oy + 2, sz)
	acceptance_landmarks["oak_tree"] = Vector3i(ox + 7, oy + 2, sz)
	acceptance_landmarks["pine_tree"] = Vector3i(ox + 9, oy + 2, sz)
	acceptance_landmarks["willow_tree"] = Vector3i(ox + 10, oy + 2, sz)
	acceptance_landmarks["feather_tree"] = Vector3i(ox + 14, oy + 2, sz)

	# --- ROW 4: Underground Fungi Trees (exact species colours) ---
	var fungi_row: Array[Array] = [
		[0, SimWorld.FLORA_SPORE_TREE, "spore_tree"],
		[2, SimWorld.FLORA_NETHER_CAP, "nether_cap"],
		[4, SimWorld.FLORA_BLOOD_THORN, "blood_thorn"],
		[6, SimWorld.FLORA_GOBLIN_CAP, "goblin_cap"],
		[8, SimWorld.FLORA_GLUMPRONG, "glumprong"],
		[10, SimWorld.FLORA_TUNNEL_TUBE, "tunnel_tube"],
		[12, SimWorld.FLORA_FUNGIWOOD, "fungiwood"],
		[14, SimWorld.FLORA_FUNGI_TREE, "tower_cap"],
	]
	for f_entry in fungi_row:
		var fx: int = ox + int(f_entry[0])
		world.flora[world.idx(fx, oy + 4, sz)] = int(f_entry[1])
		acceptance_landmarks[str(f_entry[2])] = Vector3i(fx, oy + 4, sz)

	# --- ROW 6: Stone Walls (Microcline, Kimberlite, Cobaltite, Garnierite), Ores (£ and *), Gems (☼), Coal (☼) ---
	var mineral_row: Array[Array] = [
		[0, SimWorld.M_MICROCLINE, "microcline"],
		[2, SimWorld.M_KIMBERLITE, "kimberlite"],
		[4, SimWorld.M_COBALTITE, "cobaltite"],
		[6, SimWorld.M_GARNIERITE, "garnierite"],
		[8, SimWorld.M_RAW_ADAMANTINE, "raw_adamantine"],
		[10, SimWorld.M_GRANITE, "granite_wall"],
		[11, SimWorld.M_LIMESTONE, "limestone_wall"],
		[12, SimWorld.M_SLATE, "slate_wall"],
		[13, SimWorld.M_SANDSTONE, "sandstone_wall"],
		[14, SimWorld.M_BAUXITE, "bauxite_wall"],
		[15, SimWorld.M_SERPENTINE, "serpentine_wall"],
		[17, SimWorld.M_IRON_ORE, "hematite_ore"],
		[18, SimWorld.M_GOLD_ORE, "native_gold_ore"],
		[19, SimWorld.M_NATIVE_COPPER, "native_copper_ore"],
		[20, SimWorld.M_GALENA, "galena_ore"],
		[21, SimWorld.M_MALACHITE, "malachite_ore"],
		[23, SimWorld.M_PITCHBLENDE, "pitchblende_ore"],
		[24, SimWorld.M_SELENITE, "selenite_ore"],
		[25, SimWorld.M_MAGNETITE, "magnetite_ore"],
		[26, SimWorld.M_BISMUTHINITE, "bismuthinite_ore"],
		[28, SimWorld.M_RUBY, "ruby_gem"],
		[29, SimWorld.M_EMERALD, "emerald_gem"],
		[30, SimWorld.M_SAPPHIRE, "sapphire_gem"],
		[31, SimWorld.M_DIAMOND, "diamond_gem"],
		[33, SimWorld.M_COAL, "bituminous_coal"],
		[34, SimWorld.M_LIGNITE, "lignite_coal"],
	]
	for m_entry in mineral_row:
		var mx: int = ox + int(m_entry[0])
		var mi: int = world.idx(mx, oy + 6, sz)
		world.shape[mi] = SimWorld.SHAPE_WALL
		world.material[mi] = int(m_entry[1])
		world.smoothing[mi] = SimWorld.SMOOTH_ROUGH
		world.tile_flags[mi] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT
		acceptance_landmarks[str(m_entry[2])] = Vector3i(mx, oy + 6, sz)

	# --- ROWS 8..12: Joined Double-Line Stone Walls, Single-Line Wood Walls, Smooth/Constructed Floor, Ramp, Stairs, Fortification ---
	# 5x5 grid with interior cross: shows ╔ ═ ╦ ╗ ║ ╠ ╬ ╣ ╚ ╩ ╝
	for wy_off in range(5):
		for wx_off in range(5):
			var is_wall: bool = (wx_off == 0 or wx_off == 4 or wy_off == 0 or wy_off == 4 or wx_off == 2 or wy_off == 2)
			var tx: int = ox + wx_off
			var ty: int = oy + 8 + wy_off
			var ti: int = world.idx(tx, ty, sz)
			if is_wall:
				world.shape[ti] = SimWorld.SHAPE_WALL
				world.material[ti] = SimWorld.M_STONE_BRICK
				world.tile_flags[ti] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT | SimWorld.FLAG_CONSTRUCTED
			else:
				world.shape[ti] = SimWorld.SHAPE_FLOOR
				world.material[ti] = SimWorld.M_GRANITE
				if wx_off == 1:
					world.smoothing[ti] = SimWorld.SMOOTH_SMOOTHED
				else:
					world.tile_flags[ti] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT | SimWorld.FLAG_CONSTRUCTED
	acceptance_landmarks["wall_join_center"] = Vector3i(ox + 2, oy + 10, sz)
	acceptance_landmarks["wall_join_north"] = Vector3i(ox + 2, oy + 9, sz)
	acceptance_landmarks["wall_join_top_t"] = Vector3i(ox + 2, oy + 8, sz)
	acceptance_landmarks["smooth_floor"] = Vector3i(ox + 1, oy + 9, sz)
	acceptance_landmarks["constructed_floor"] = Vector3i(ox + 3, oy + 9, sz)

	# Single-line constructed wood wall 5x3 (┌ ─ ┬ ─ ┐ / │   │   │ / └ ─ ┴ ─ ┘)
	for wy_off in range(3):
		for wx_off in range(5):
			var is_wood_w: bool = (wy_off == 0 or wy_off == 2 or wx_off == 0 or wx_off == 2 or wx_off == 4)
			if is_wood_w:
				var wi: int = world.idx(ox + 7 + wx_off, oy + 8 + wy_off, sz)
				world.shape[wi] = SimWorld.SHAPE_WALL
				world.material[wi] = SimWorld.M_WOOD
				world.tile_flags[wi] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT | SimWorld.FLAG_CONSTRUCTED
	acceptance_landmarks["wood_wall_single"] = Vector3i(ox + 7, oy + 8, sz)

	# Ramp (▲ at sz, ▼ at sz+1), Stairs (< > X), Fortification (╬), Support (I), Floor Grate (#)
	var ramp_i: int = world.idx(ox + 13, oy + 9, sz)
	world.shape[ramp_i] = SimWorld.SHAPE_RAMP
	world.material[ramp_i] = SimWorld.M_GRANITE
	acceptance_landmarks["ramp"] = Vector3i(ox + 13, oy + 9, sz)
	acceptance_landmarks["ramp_above"] = Vector3i(ox + 13, oy + 9, az)

	world.shape[world.idx(ox + 15, oy + 9, sz)] = SimWorld.SHAPE_STAIRS_UP
	world.material[world.idx(ox + 15, oy + 9, sz)] = SimWorld.M_GRANITE
	world.shape[world.idx(ox + 16, oy + 9, sz)] = SimWorld.SHAPE_STAIRS_DOWN
	world.material[world.idx(ox + 16, oy + 9, sz)] = SimWorld.M_GRANITE
	world.shape[world.idx(ox + 17, oy + 9, sz)] = SimWorld.SHAPE_STAIRS_UPDOWN
	world.material[world.idx(ox + 17, oy + 9, sz)] = SimWorld.M_GRANITE
	acceptance_landmarks["stairs_up"] = Vector3i(ox + 15, oy + 9, sz)
	acceptance_landmarks["stairs_down"] = Vector3i(ox + 16, oy + 9, sz)
	acceptance_landmarks["stairs_updown"] = Vector3i(ox + 17, oy + 9, sz)

	var fort_i: int = world.idx(ox + 19, oy + 9, sz)
	world.shape[fort_i] = SimWorld.SHAPE_FORTIFICATION
	world.material[fort_i] = SimWorld.M_LIMESTONE
	acceptance_landmarks["fortification"] = Vector3i(ox + 19, oy + 9, sz)

	spawn_building("support", "Granite Support", SimWorld.M_GRANITE, ox + 21, oy + 9, sz)
	spawn_building("floor_grate", "Iron Floor Grate", SimWorld.M_IRON, ox + 22, oy + 9, sz)
	acceptance_landmarks["support"] = Vector3i(ox + 21, oy + 9, sz)
	acceptance_landmarks["floor_grate"] = Vector3i(ox + 22, oy + 9, sz)

	# --- ROW 14: Bridges, Tracks, Doors (┼ / ║ / ≡), Floodgates (╫ / X / *), Hatches (¢) ---
	var bridge_orients: Array[String] = ["ew", "ns", "raise_e", "raise_w", "raise_n", "raise_s"]
	for bi in range(bridge_orients.size()):
		spawn_building("bridge", "Oak Wood Bridge", SimWorld.M_WOOD, ox + bi, oy + 14, sz, {"orientation": bridge_orients[bi]})
	acceptance_landmarks["bridge_ew"] = Vector3i(ox + 0, oy + 14, sz)

	var track_dirs: Array[String] = ["ew", "ns", "se", "sw", "ne", "nw", "nsew"]
	for ti_k in range(track_dirs.size()):
		spawn_building("track", "Granite Track", SimWorld.M_GRANITE, ox + 7 + ti_k, oy + 14, sz, {"orientation": track_dirs[ti_k]})
	acceptance_landmarks["track_ew"] = Vector3i(ox + 7, oy + 14, sz)

	spawn_building("door", "Granite Door", SimWorld.M_GRANITE, ox + 15, oy + 14, sz)
	spawn_building("door", "Oak Wood Door", SimWorld.M_WOOD, ox + 16, oy + 14, sz)
	spawn_building("door", "Oak Wood Door", SimWorld.M_WOOD, ox + 17, oy + 14, sz, {"locked": true})
	spawn_building("door", "Iron Door", SimWorld.M_IRON, ox + 18, oy + 14, sz)
	spawn_building("door", "Gold Door", SimWorld.M_GOLD, ox + 19, oy + 14, sz)
	acceptance_landmarks["generic_door"] = Vector3i(ox + 15, oy + 14, sz)
	acceptance_landmarks["wood_door"] = Vector3i(ox + 16, oy + 14, sz)
	acceptance_landmarks["locked_wood_door"] = Vector3i(ox + 17, oy + 14, sz)
	acceptance_landmarks["metal_door"] = Vector3i(ox + 18, oy + 14, sz)

	spawn_building("floodgate", "Oak Wood Floodgate", SimWorld.M_WOOD, ox + 21, oy + 14, sz)
	spawn_building("floodgate", "Bone Floodgate", SimWorld.M_BONE, ox + 22, oy + 14, sz)
	spawn_building("floodgate", "Iron Floodgate", SimWorld.M_IRON, ox + 23, oy + 14, sz)
	spawn_building("floodgate", "Rough Ruby Floodgate", SimWorld.M_RUBY, ox + 24, oy + 14, sz)
	acceptance_landmarks["wood_floodgate"] = Vector3i(ox + 21, oy + 14, sz)
	acceptance_landmarks["metal_floodgate"] = Vector3i(ox + 23, oy + 14, sz)
	acceptance_landmarks["gem_floodgate"] = Vector3i(ox + 24, oy + 14, sz)

	spawn_building("hatch", "Oak Wood Hatch Cover", SimWorld.M_WOOD, ox + 26, oy + 14, sz)
	spawn_building("hatch", "Iron Hatch Cover", SimWorld.M_IRON, ox + 27, oy + 14, sz)
	acceptance_landmarks["wood_hatch"] = Vector3i(ox + 26, oy + 14, sz)
	acceptance_landmarks["metal_hatch"] = Vector3i(ox + 27, oy + 14, sz)

	# --- ROW 16: Fluids (Water 0..7, Brook, Magma 1/3/5/7) & Vapors (░ ▒ ▓) ---
	world.material[world.idx(ox + 0, oy + 16, sz)] = SimWorld.M_GRANITE
	world.set_fluid(ox + 0, oy + 16, sz, SimWorld.F_NONE, 0)
	acceptance_landmarks["water_depth_0"] = Vector3i(ox + 0, oy + 16, sz)
	for d in range(1, 8):
		world.material[world.idx(ox + d, oy + 16, sz)] = SimWorld.M_GRANITE
		world.set_fluid(ox + d, oy + 16, sz, SimWorld.F_WATER, d)
	acceptance_landmarks["water_depth_1"] = Vector3i(ox + 1, oy + 16, sz)
	acceptance_landmarks["water_depth_7"] = Vector3i(ox + 7, oy + 16, sz)
	acceptance_landmarks["water_above"] = Vector3i(ox + 7, oy + 16, az)

	world.set_fluid(ox + 9, oy + 16, sz, SimWorld.F_BROOK, 7)
	acceptance_landmarks["brook_surface"] = Vector3i(ox + 9, oy + 16, sz)

	var magma_depths: Array[int] = [1, 3, 5, 7]
	for mk in range(magma_depths.size()):
		world.material[world.idx(ox + 11 + mk, oy + 16, sz)] = SimWorld.M_OBSIDIAN
		world.set_fluid(ox + 11 + mk, oy + 16, sz, SimWorld.F_MAGMA, magma_depths[mk])
	acceptance_landmarks["magma_depth_7"] = Vector3i(ox + 14, oy + 16, sz)
	acceptance_landmarks["magma_above"] = Vector3i(ox + 14, oy + 16, az)

	world.set_vapor(ox + 16, oy + 16, sz, "dust", 1)
	world.set_vapor(ox + 17, oy + 16, sz, "smoke", 2)
	world.set_vapor(ox + 18, oy + 16, sz, "steam", 3)
	world.set_vapor(ox + 19, oy + 16, sz, "mist", 1)
	world.set_vapor(ox + 20, oy + 16, sz, "miasma", 2)
	acceptance_landmarks["steam_dense"] = Vector3i(ox + 18, oy + 16, sz)

	# --- ROW 18: Designations (+, _, C, H, L, R, priorities 1..7) ---
	var dig_i: int = world.idx(ox + 0, oy + 18, sz)
	world.shape[dig_i] = SimWorld.SHAPE_WALL
	world.material[dig_i] = SimWorld.M_GRANITE
	world.set_designation_flag(ox + 0, oy + 18, sz, SimWorld.DF_DIG)
	world.set_designation_priority(ox + 0, oy + 18, sz, 1)

	world.set_designation_flag(ox + 2, oy + 18, sz, SimWorld.DF_CHANNEL)
	world.set_designation_priority(ox + 2, oy + 18, sz, 3)

	var rem_i: int = world.idx(ox + 4, oy + 18, sz)
	world.shape[rem_i] = SimWorld.SHAPE_WALL
	world.material[rem_i] = SimWorld.M_STONE_BRICK
	world.tile_flags[rem_i] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT | SimWorld.FLAG_CONSTRUCTED
	world.set_designation_flag(ox + 4, oy + 18, sz, SimWorld.DF_REMOVE_CONSTRUCTION)
	world.set_designation_priority(ox + 4, oy + 18, sz, 5)

	world.set_traffic_cost(ox + 6, oy + 18, sz, SimWorld.TRAFFIC_HIGH)
	world.set_traffic_cost(ox + 7, oy + 18, sz, SimWorld.TRAFFIC_LOW)
	world.set_traffic_cost(ox + 8, oy + 18, sz, SimWorld.TRAFFIC_RESTRICTED)
	acceptance_landmarks["desig_mine"] = Vector3i(ox + 0, oy + 18, sz)
	acceptance_landmarks["desig_channel"] = Vector3i(ox + 2, oy + 18, sz)
	acceptance_landmarks["desig_remove_const"] = Vector3i(ox + 4, oy + 18, sz)

	world.render_revision += 1
	world.path_revision += 1
	camera.z = sz
	camera.center_on(ox + 18, oy + 9, world)
	add_announcement("Loaded DF 0.47.05 Table 1 Acceptance Scene at (%d,%d,Z%d). Staged tables via --df-fixture only." % [ox, oy, sz], CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the complete DF 0.47.05 Second Glyph Assignment Table acceptance gallery:
## Furniture (all 25 + inverted + dual-colour), Dual-Colour doors/floodgates/hatches/barrels/bins/cages,
## all 28 classic 3x3 workshops & furnaces, 5x5 Trade Depot, 3x3 Embark Wagon, moving Wagon (W),
## walking test dwarf next to a workshop, and full Item Catalogue in a stockpile with quality/wear tags.
func load_acceptance_scene_table2() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 2
	acceptance_landmarks.clear()

	# Clear active creatures/jobs/items/buildings
	for c in creatures:
		world.remove_creature_occupant(int(c["x"]), int(c["y"]), int(c["z"]), int(c["id"]))
	creatures.clear()
	creatures_by_id.clear()
	for it in items:
		world.remove_item_occupant(int(it["x"]), int(it["y"]), int(it["z"]), int(it["id"]))
	items.clear()
	items_by_id.clear()
	for b in buildings:
		var fp: Vector2i = GlyphTable.get_building_footprint(b)
		var bx: int = int(b["x"])
		var by: int = int(b["y"])
		var bz: int = int(b["z"])
		var bid: int = int(b["id"])
		for dy_b in range(fp.y):
			for dx_b in range(fp.x):
				world.remove_building_occupant(bx + dx_b, by + dy_b, bz, bid)
	buildings.clear()
	buildings_by_id.clear()
	jobs.clear()
	fluid_queue.clear()
	temp_queue.clear()

	var sz: int = world.surface_z
	var ox: int = clampi(world.camp_x - 32, 4, world.width - 70)
	var oy: int = clampi(world.camp_y - 16, 4, world.height - 38)

	# Clear gallery rectangle (66 x 34) on surface_z with smooth stone floor for crisp legibility
	for dy in range(-2, 34):
		for dx in range(-2, 66):
			var gx: int = ox + dx
			var gy: int = oy + dy
			if not world.in_bounds(gx, gy, sz):
				continue
			var ti: int = world.idx(gx, gy, sz)
			world.shape[ti] = SimWorld.SHAPE_FLOOR
			world.material[ti] = SimWorld.M_SLATE
			world.flora[ti] = SimWorld.FLORA_NONE
			world.designation[ti] = SimWorld.DF_NONE
			world.fluid_type[ti] = SimWorld.F_NONE
			world.fluid_depth[ti] = 0
			world.smoothing[ti] = SimWorld.SMOOTH_ROUGH
			world.stockpile[ti] = SimWorld.S_NONE
			world.traffic_cost[ti] = SimWorld.TRAFFIC_NORMAL
			world.tile_flags[ti] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT
			world.tile_engravings.erase(ti)
			world.tile_contaminants.erase(ti)
			world.tile_vapors.erase(ti)
			world.designation_priority.erase(ti)

	# --- ROW 0: Complete Furniture Catalogue (25 types + active states + inverted + dual-colour) ---
	var furn_row: Array[Array] = [
		["bed", "Oak Wood Bed", SimWorld.M_WOOD, {}, "furn_bed"],
		["table", "Oak Wood Table", SimWorld.M_WOOD, {}, "furn_table"],
		["chair", "Oak Wood Chair", SimWorld.M_WOOD, {}, "furn_chair"],
		["throne", "Gold Throne", SimWorld.M_GOLD, {}, "furn_throne"],
		["cabinet", "Oak Wood Cabinet", SimWorld.M_WOOD, {}, "furn_cabinet"],
		["chest", "Oak Wood Chest", SimWorld.M_WOOD, {}, "furn_chest"],
		["armour_stand", "Iron Armour Stand", SimWorld.M_IRON, {}, "furn_armour_stand"],
		["weapon_rack", "Iron Weapon Rack", SimWorld.M_IRON, {}, "furn_weapon_rack"],
		["statue", "Granite Statue", SimWorld.M_GRANITE, {}, "furn_statue"],
		["coffin", "Granite Coffin", SimWorld.M_GRANITE, {}, "furn_coffin"],
		["slab", "Limestone Slab", SimWorld.M_LIMESTONE, {}, "furn_slab"],
		["well", "Granite Well", SimWorld.M_GRANITE, {}, "furn_well"],
		["lever", "Granite Lever", SimWorld.M_GRANITE, {"active": false}, "furn_lever_off"],
		["lever", "Granite Lever", SimWorld.M_GRANITE, {"active": true}, "furn_lever_on"],
		["cage", "Oak Wood Cage", SimWorld.M_WOOD, {}, "furn_cage"],
		["restraint", "Iron Chain", SimWorld.M_IRON, {}, "furn_restraint"],
		["trap", "Stone-Fall Trap", SimWorld.M_GRANITE, {}, "furn_trap"],
		["gear_assembly", "Oak Gear Assembly", SimWorld.M_WOOD, {}, "furn_gear"],
		["screw_pump", "Oak Screw Pump", SimWorld.M_WOOD, {"active": false}, "furn_pump_idle"],
		["screw_pump", "Oak Screw Pump", SimWorld.M_WOOD, {"active": true}, "furn_pump_active"],
		["mechanism", "Granite Mechanism", SimWorld.M_GRANITE, {}, "furn_mechanism"],
		["anvil", "Iron Anvil", SimWorld.M_IRON, {}, "furn_anvil"],
		["pedestal", "Granite Pedestal", SimWorld.M_GRANITE, {}, "furn_pedestal"],
		["altar", "Limestone Altar", SimWorld.M_LIMESTONE, {}, "furn_altar"],
		["display_case", "Oak Display Case", SimWorld.M_WOOD, {}, "furn_display_case"],
		["bookcase", "Oak Bookcase", SimWorld.M_WOOD, {}, "furn_bookcase"],
		["minecart", "Iron Minecart", SimWorld.M_IRON, {}, "furn_minecart"],
	]
	for idx_f in range(furn_row.size()):
		var fe: Array = furn_row[idx_f]
		var fx: int = ox + idx_f * 2
		spawn_building(str(fe[0]), str(fe[1]), int(fe[2]), fx, oy, sz, fe[3])
		acceptance_landmarks[str(fe[4])] = Vector3i(fx, oy, sz)

	# --- ROW 2: Complete Dual-Colour Showcase (doors, floodgates, hatches, cages, empty vs filled barrels & bins) ---
	var dual_row: Array[Array] = [
		["door", "Oak Wood Door", SimWorld.M_WOOD, {}, "dual_wood_door"],
		["door", "Iron Door", SimWorld.M_IRON, {}, "dual_metal_door"],
		["door", "Gold Door", SimWorld.M_GOLD, {}, "dual_gold_door"],
		["door", "Rough Ruby Door", SimWorld.M_RUBY, {"artifact_gem": true}, "dual_gem_door"],
		["floodgate", "Oak Wood Floodgate", SimWorld.M_WOOD, {}, "dual_wood_floodgate"],
		["floodgate", "Iron Floodgate", SimWorld.M_IRON, {}, "dual_metal_floodgate"],
		["floodgate", "Rough Emerald Floodgate", SimWorld.M_EMERALD, {}, "dual_gem_floodgate"],
		["hatch", "Oak Wood Hatch Cover", SimWorld.M_WOOD, {}, "dual_wood_hatch"],
		["hatch", "Iron Hatch Cover", SimWorld.M_IRON, {}, "dual_metal_hatch"],
		["cage", "Iron Cage", SimWorld.M_IRON, {}, "dual_iron_cage"],
		["barrel", "Oak Wood Barrel", SimWorld.M_WOOD, {"filled": false}, "dual_barrel_empty"],
		["barrel", "Oak Wood Barrel", SimWorld.M_WOOD, {"filled": true}, "dual_barrel_filled"],
		["bin", "Oak Wood Bin", SimWorld.M_WOOD, {"filled": false}, "dual_bin_empty"],
		["bin", "Oak Wood Bin", SimWorld.M_WOOD, {"filled": true}, "dual_bin_filled"],
	]
	for idx_d in range(dual_row.size()):
		var de: Array = dual_row[idx_d]
		var dx_pos: int = ox + idx_d * 2
		spawn_building(str(de[0]), str(de[1]), int(de[2]), dx_pos, oy + 2, sz, de[3])
		acceptance_landmarks[str(de[4])] = Vector3i(dx_pos, oy + 2, sz)

	# --- ROWS 4..20: All 28 Classic 3x3 Workshops & Furnaces (10 per row, 4-tile stride) ---
	var ws_list: Array[Array] = [
		["carpenter", SimWorld.M_WOOD],
		["mason", SimWorld.M_GRANITE],
		["craftsdwarf", SimWorld.M_GRANITE],
		["jeweler", SimWorld.M_MICROCLINE],
		["bowyer", SimWorld.M_WOOD],
		["mechanic", SimWorld.M_GRANITE],
		["kitchen", SimWorld.M_LIMESTONE],
		["still", SimWorld.M_WOOD],
		["ashery", SimWorld.M_SLATE],
		["tanner", SimWorld.M_WOOD],
		["butcher", SimWorld.M_GRANITE],
		["fishery", SimWorld.M_GRANITE],
		["farmer", SimWorld.M_WOOD],
		["loom", SimWorld.M_WOOD],
		["forge", SimWorld.M_IRON],
		["magma_forge", SimWorld.M_OBSIDIAN],
		["smelter", SimWorld.M_GRANITE],
		["magma_smelter", SimWorld.M_OBSIDIAN],
		["siege", SimWorld.M_WOOD],
		["clothier", SimWorld.M_WOOD],
		["dyer", SimWorld.M_WOOD],
		["leatherworks", SimWorld.M_WOOD],
		["wood_furnace", SimWorld.M_GRANITE],
		["glass_furnace", SimWorld.M_GRANITE],
		["magma_glass_furnace", SimWorld.M_OBSIDIAN],
		["kiln", SimWorld.M_CLAY],
		["magma_kiln", SimWorld.M_OBSIDIAN],
		["soap_maker", SimWorld.M_LIMESTONE],
		["quern", SimWorld.M_GRANITE],
		["millstone", SimWorld.M_GRANITE],
		["kennel", SimWorld.M_WOOD],
	]
	for idx_w in range(ws_list.size()):
		var wtype: String = str(ws_list[idx_w][0])
		var wmat: int = int(ws_list[idx_w][1])
		var col_i: int = idx_w % 11
		var row_i: int = idx_w / 11
		var wx: int = ox + col_i * 4
		var wy: int = oy + 4 + row_i * 4
		var wname: String = str(GlyphTable.WORKSHOP_PATTERNS[wtype]["name"])
		spawn_building("workshop", wname, wmat, wx, wy, sz, {"workshop_type": wtype})
		acceptance_landmarks["ws_%s" % wtype] = Vector3i(wx, wy, sz)

	# --- 5x5 Trade Depot + 3x3 Embark Wagon + Moving Wagon Creature (W) ---
	var depot_x: int = ox + 46
	var depot_y: int = oy + 4
	spawn_building("trade_depot", "Oak Wood Trade Depot", SimWorld.M_WOOD, depot_x, depot_y, sz)
	acceptance_landmarks["trade_depot"] = Vector3i(depot_x, depot_y, sz)

	var wagon_x: int = ox + 53
	var wagon_y: int = oy + 4
	spawn_building("embark_wagon", "Oak Wood Embark Wagon", SimWorld.M_WOOD, wagon_x, wagon_y, sz)
	acceptance_landmarks["embark_wagon"] = Vector3i(wagon_x, wagon_y, sz)

	# Moving caravan wagon creature (W in wood colour), patrolling beside the Trade Depot
	var demo_wagon: Dictionary = _spawn_edge_creature("wagon", "caravan", "Dwarven Merchant Wagon", "Wagon", "patrol_demo", 0, Vector3i(ox + 58, oy + 5, sz))
	demo_wagon["patrol_state"] = "Caravan Patrol"
	demo_wagon["patrol_move_cd"] = 4
	demo_wagon["patrol_index"] = 1
	demo_wagon["patrol_waypoints"] = [
		[ox + 58, oy + 5, sz],
		[ox + 58, oy + 8, sz],
	]
	acceptance_landmarks["moving_wagon"] = Vector3i(ox + 58, oy + 5, sz)

	# Live workshop pathing demonstration dwarf: repeatedly paths from the west side of
	# Mason's Workshop (ox+4..ox+6, oy+4..oy+6) through its walkable tiles ([ ; ]) to
	# the east side (ox+7, oy+5), visibly detouring south around its impassable (•) tiles.
	var dw_x: int = ox + 3
	var dw_y: int = oy + 5
	var test_dwarf: Dictionary = spawn_creature("dwarf", "Urist Stonebeard", "Mason", "fortress", "patrol_demo", Vector3i(dw_x, dw_y, sz), {
		"state": "Pathing Demo (Workshop)",
		"patrol_state": "Pathing Demo (Workshop)",
		"patrol_move_cd": 2,
		"patrol_index": 1,
		"patrol_waypoints": [
			[ox + 3, oy + 5, sz], # West side of Mason's Workshop
			[ox + 5, oy + 5, sz], # Center walkable ';' tile inside Mason's Workshop
			[ox + 7, oy + 5, sz], # East side (blocked straight across by impassable '•' at ox+6,oy+5)
			[ox + 5, oy + 5, sz], # Return through walkable ']' and ';' tiles
		],
	})
	acceptance_landmarks["test_dwarf"] = Vector3i(dw_x, dw_y, sz)

	# --- ROWS 18..22: Complete Item Catalogue in a Stockpile (including quality & wear name tags) ---
	var item_catalogue: Array[Array] = [
		["log", "Oak Log", SimWorld.M_WOOD, {}],
		["block", "Granite Block", SimWorld.M_GRANITE, {}],
		["bar", "Iron Bar", SimWorld.M_IRON, {}],
		["rough_gem", "Rough Emerald", SimWorld.M_EMERALD, {}],
		["raw_glass", "Raw Green Glass", SimWorld.M_GARNIERITE, {}],
		["cut_gem", "Cut Ruby", SimWorld.M_RUBY, {}],
		["weapon", "Iron Battle Axe", SimWorld.M_IRON, {}],
		["bolt", "Iron Bolts", SimWorld.M_IRON, {}],
		["bolt", "Iron Bolt (Flight H)", SimWorld.M_IRON, {"in_flight": "h"}],
		["arrow", "Oak Arrow (Flight V)", SimWorld.M_WOOD, {"in_flight": "v"}],
		["armour", "Steel Breastplate", SimWorld.M_STEEL, {}],
		["clothing", "Pig Tail Tunic", SimWorld.M_LIMESTONE, {"dye_color": CP437.LIGHT_BLUE}],
		["bin", "Oak Wood Bin", SimWorld.M_WOOD, {"filled": false}],
		["bin", "Oak Wood Bin", SimWorld.M_WOOD, {"filled": true}],
		["barrel", "Oak Wood Barrel", SimWorld.M_WOOD, {"filled": false}],
		["barrel", "Oak Wood Barrel", SimWorld.M_WOOD, {"filled": true}],
		["large_pot", "Limestone Large Pot", SimWorld.M_LIMESTONE, {}],
		["bag", "Pig Tail Bag", SimWorld.M_LIMESTONE, {"dye_color": CP437.YELLOW}],
		["bucket", "Oak Wood Bucket", SimWorld.M_WOOD, {}],
		["mechanism", "Granite Mechanism", SimWorld.M_GRANITE, {}],
		["trap_component", "Iron Serrated Disc", SimWorld.M_IRON, {}],
		["anvil", "Iron Anvil", SimWorld.M_IRON, {}],
		["coin", "Gold Coins", SimWorld.M_GOLD, {}],
		["prepared_meal", "Dwarven Roast", SimWorld.M_WOOD, {}],
		["meat", "Yak Meat", SimWorld.M_SOIL, {}],
		["leather", "Yak Leather", SimWorld.M_WOOD, {}],
		["thread", "Cave Spider Silk Thread", SimWorld.M_LIMESTONE, {}],
		["cloth", "Pig Tail Cloth", SimWorld.M_LIMESTONE, {"dye_color": CP437.LIGHT_MAGENTA}],
		["seeds", "Plump Helmet Spawn", SimWorld.M_SOIL, {}],
		["egg", "Helmet Snake Egg", SimWorld.M_LIMESTONE, {}],
		["toy", "Gold Toy Boat", SimWorld.M_GOLD, {}],
		["figurine", "Granite Figurine", SimWorld.M_GRANITE, {}],
		["totem", "Bone Totem", SimWorld.M_BONE, {}],
		["amulet", "Gold Amulet", SimWorld.M_GOLD, {}],
		["ring", "Gold Ring", SimWorld.M_GOLD, {}],
		["earring", "Silver Earring", SimWorld.M_NATIVE_SILVER, {}],
		["bracelet", "Copper Bracelet", SimWorld.M_COPPER, {}],
		["crown", "Gold Crown", SimWorld.M_GOLD, {}],
		["sceptre", "Gold Sceptre", SimWorld.M_GOLD, {}],
		["mug", "Granite Mug", SimWorld.M_GRANITE, {}],
		["goblet", "Gold Goblet", SimWorld.M_GOLD, {}],
		["flask", "Copper Flask", SimWorld.M_COPPER, {}],
		["waterskin", "Yak Leather Waterskin", SimWorld.M_WOOD, {}],
		["instrument", "Oak Wood Harp", SimWorld.M_WOOD, {}],
		["corpse", "Goblin Corpse", SimWorld.M_SOIL, {}],
		["body_part", "Goblin Skull", SimWorld.M_SOIL, {}],
		["book", "Bound Book", SimWorld.M_WOOD, {}],
		["codex", "Leather Codex", SimWorld.M_WOOD, {}],
		["scroll", "Papyrus Scroll", SimWorld.M_LIMESTONE, {}],
		["quire", "Paper Quire", SimWorld.M_LIMESTONE, {}],
	]
	for idx_i in range(item_catalogue.size()):
		var ie: Array = item_catalogue[idx_i]
		var ix: int = ox + (idx_i % 25) * 2
		var iy: int = oy + 18 + (idx_i / 25) * 2
		world.stockpile[world.idx(ix, iy, sz)] = SimWorld.S_STONE
		spawn_item(str(ie[0]), str(ie[1]), int(ie[2]), ix, iy, sz, ie[3])
		acceptance_landmarks["item_%s_%d" % [str(ie[0]), idx_i]] = Vector3i(ix, iy, sz)

	# --- ROW 23: Quality & Wear Name-Tag Proof (identical map tiles, rich Look-mode text) + Stack Top-Item Proof ---
	var q_y: int = oy + 23
	for qx_off in range(8):
		world.stockpile[world.idx(ox + qx_off * 2, q_y, sz)] = SimWorld.S_STONE
	# Plain vs Well-Crafted (-) vs Finely Crafted (+) vs Superior (*) vs Exceptional (≡) vs Masterwork (☼) + Wear (x/X/XX)
	spawn_item("weapon", "Iron Short Sword", SimWorld.M_IRON, ox + 0, q_y, sz, {"quality": 0, "wear": 0})
	spawn_item("weapon", "Iron Short Sword", SimWorld.M_IRON, ox + 2, q_y, sz, {"quality": 1, "wear": 0})
	spawn_item("weapon", "Iron Short Sword", SimWorld.M_IRON, ox + 4, q_y, sz, {"quality": 2, "wear": 1})
	spawn_item("weapon", "Iron Short Sword", SimWorld.M_IRON, ox + 6, q_y, sz, {"quality": 3, "wear": 2})
	spawn_item("weapon", "Iron Short Sword", SimWorld.M_IRON, ox + 8, q_y, sz, {"quality": 4, "wear": 3})
	spawn_item("weapon", "Iron Short Sword", SimWorld.M_IRON, ox + 10, q_y, sz, {
		"quality": 5,
		"wear": 0,
		"decoration": "encrusted with rough rubies",
		"owner": "Urist Ironpick",
		"artifact_name": "Dawnbreaker",
	})
	acceptance_landmarks["quality_plain"] = Vector3i(ox + 0, q_y, sz)
	acceptance_landmarks["quality_masterwork"] = Vector3i(ox + 10, q_y, sz)
	acceptance_landmarks["wear_tattered"] = Vector3i(ox + 8, q_y, sz)

	# Stacked items proof: bottom is Granite Block (■), top is Cut Ruby (♦) — must draw ♦, never generic pile
	spawn_item("block", "Granite Block", SimWorld.M_GRANITE, ox + 14, q_y, sz)
	spawn_item("cut_gem", "Cut Ruby", SimWorld.M_RUBY, ox + 14, q_y, sz)
	acceptance_landmarks["stacked_items"] = Vector3i(ox + 14, q_y, sz)

	world.render_revision += 1
	world.path_revision += 1
	camera.z = sz
	camera.center_on(ox + 26, oy + 12, world)
	add_announcement("Loaded DF 0.47.05 Table 2 Acceptance Scene (Furniture, Dual-Colour, 3x3 Workshops, 5x5 Depot, Items). k: Look, ]: Cycle Table 3.", CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the complete DF 0.47.05 Third Glyph Assignment Table acceptance gallery:
## Dwarves & Peoples, Animals, Megabeasts, Wagon creature, Vermin swarms, Fish, Undead animal,
## Ghost, Status-flashing overlays (fire/berserk/legendary/remembered), and Multi-Creature tile cycling.
func load_acceptance_scene_table3() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 3
	acceptance_landmarks.clear()

	# Clear active creatures/jobs/items/buildings
	for c in creatures:
		world.remove_creature_occupant(int(c["x"]), int(c["y"]), int(c["z"]), int(c["id"]))
	creatures.clear()
	creatures_by_id.clear()
	for it in items:
		world.remove_item_occupant(int(it["x"]), int(it["y"]), int(it["z"]), int(it["id"]))
	items.clear()
	items_by_id.clear()
	for b in buildings:
		var fp: Vector2i = GlyphTable.get_building_footprint(b)
		var bx: int = int(b["x"])
		var by: int = int(b["y"])
		var bz: int = int(b["z"])
		var bid: int = int(b["id"])
		for dy_b in range(fp.y):
			for dx_b in range(fp.x):
				world.remove_building_occupant(bx + dx_b, by + dy_b, bz, bid)
	buildings.clear()
	buildings_by_id.clear()
	jobs.clear()
	fluid_queue.clear()
	temp_queue.clear()

	var sz: int = world.surface_z
	var ox: int = clampi(world.camp_x - 24, 4, world.width - 56)
	var oy: int = clampi(world.camp_y - 10, 4, world.height - 24)

	# Clear arena gallery floor (48 x 20) on surface_z with dark slate floor for high-contrast CP437 legibility
	for dy in range(-2, 18):
		for dx in range(-2, 46):
			var gx: int = ox + dx
			var gy: int = oy + dy
			if not world.in_bounds(gx, gy, sz):
				continue
			var ti: int = world.idx(gx, gy, sz)
			world.shape[ti] = SimWorld.SHAPE_FLOOR
			world.material[ti] = SimWorld.M_SLATE
			world.flora[ti] = SimWorld.FLORA_NONE
			world.designation[ti] = SimWorld.DF_NONE
			world.fluid_type[ti] = SimWorld.F_NONE
			world.fluid_depth[ti] = 0
			world.smoothing[ti] = SimWorld.SMOOTH_ROUGH
			world.stockpile[ti] = SimWorld.S_NONE
			world.traffic_cost[ti] = SimWorld.TRAFFIC_NORMAL
			world.tile_flags[ti] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT
			world.tile_engravings.erase(ti)
			world.tile_contaminants.erase(ti)
			world.tile_vapors.erase(ti)
			world.designation_priority.erase(ti)

	# --- ROW 0: Dwarves & Peoples (☺ ☻ @ U Ü e ë g k & ä Ä Ñ ñ G) ---
	var row0: Array[Array] = [
		["civilian_dwarf", "dwarf", "Urist Ironpick", "Miner", "fortress", {"military": false}],
		["military_dwarf", "dwarf", "Kogan Axebeard", "Axedwarf", "fortress", {"military": true}],
		["adventurer", "dwarf", "Doren Wanderer", "Adventurer", "friendly", {"adventurer": true}],
		["human", "human", "Alric Merchant", "Merchant", "caravan", {"military": false}],
		["military_human", "human", "Beren Swordsman", "Swordsman", "friendly", {"military": true}],
		["elf", "elf", "Aelira Woodshaper", "Ranger", "friendly", {"military": false}],
		["military_elf", "elf", "Faelar Archer", "Archer", "friendly", {"military": true}],
		["goblin", "goblin", "Zuglak Lasher", "Invader", "invader", {"hostile": true}],
		["kobold", "kobold", "Skrik Thief", "Thief", "hostile", {"hostile": true}],
		["demon", "demon", "Malakor Fiend", "Demon", "hostile", {"hostile": true}],
		["angel", "angel", "Seraphiel", "Angel", "neutral", {"caste": "lesser"}],
		["greater_angel", "angel", "Aurelion", "Greater Angel", "neutral", {"caste": "greater"}],
		["night_creature", "night_creature", "Gloomstalker", "Night Creature", "hostile", {"hostile": true}],
		["bogeyman", "bogeyman", "Shadow Imp", "Bogeyman", "hostile", {"hostile": true}],
		["ghost", "ghost", "Ghost of Bomrek", "Spirit", "neutral", {}],
	]
	for idx0 in range(row0.size()):
		var e: Array = row0[idx0]
		var px: int = ox + idx0 * 2
		var py: int = oy + 0
		spawn_creature(str(e[1]), str(e[2]), str(e[3]), str(e[4]), "gallery_static", Vector3i(px, py, sz), e[5])
		acceptance_landmarks[str(e[0])] = Vector3i(px, py, sz)

	# --- ROW 3: Animals, Trained/War/Hunting, Megabeasts, Wagon Creature ---
	var row3: Array[Array] = [
		["cat", "cat", "Cat", "Animal", "fortress", {"tame": true, "owner": "Urist Ironpick"}],
		["dog", "dog", "Dog", "Animal", "neutral", {"tame": false}],
		["war_dog", "dog", "Dog", "War Animal", "fortress", {"tame": true, "training": "war", "owner": "Kogan Axebeard"}],
		["hunting_dog", "dog", "Dog", "Hunting Animal", "fortress", {"tame": true, "training": "hunting"}],
		["cow", "cow", "Cow", "Livestock", "fortress", {"tame": true}],
		["horse", "horse", "Horse", "Livestock", "fortress", {"tame": true}],
		["dragon", "dragon", "Cindermaw the Dragon", "Megabeast", "hostile", {"hostile": true}],
		["titan", "titan", "Aetheris the Titan", "Titan", "hostile", {"hostile": true}],
		["wagon", "wagon", "Merchant Wagon", "Wagon", "caravan", {}],
		["pond_turtle", "pond_turtle", "Pond Turtle", "Wildlife", "wildlife", {}],
		["floating_guts", "floating_guts", "Floating Guts", "Cavern Creature", "wildlife", {}],
		["creepy_crawler", "creepy_crawler", "Creepy Crawler", "Cavern Creature", "wildlife", {}],
		["cephalopod", "giant_octopus", "Giant Octopus", "Cephalopod", "wildlife", {}],
	]
	for idx3 in range(row3.size()):
		var e: Array = row3[idx3]
		var px: int = ox + idx3 * 2
		var py: int = oy + 3
		spawn_creature(str(e[1]), str(e[2]), str(e[3]), str(e[4]), "gallery_static", Vector3i(px, py, sz), e[5])
		acceptance_landmarks[str(e[0])] = Vector3i(px, py, sz)

	# --- ROW 6: Colour-Disambiguated Wildlife, Vermin Swarms ({ } ∙ ·), Fish (α), Undead Animals ---
	var row6: Array[Array] = [
		["mountain_kea", "mountain_kea", "Mountain Kea", "Wildlife", "wildlife", {}],
		["honey_badger", "honey_badger", "Honey Badger", "Wildlife", "wildlife", {}],
		["mountain_goat", "mountain_goat", "Mountain Goat", "Wildlife", "wildlife", {}],
		["timber_wolf", "timber_wolf", "Timber Wolf", "Wildlife", "wildlife", {}],
		["vermin_bee_swarm", "honey_bee", "Honey Bee Swarm", "Vermin", "wildlife", {"swarm_state": "swarm_a"}],
		["vermin_fly_swarm", "fly_swarm", "Fly Swarm", "Vermin", "wildlife", {"swarm_state": "swarm_b"}],
		["vermin_spider", "cave_spider", "Cave Spider", "Vermin", "wildlife", {"swarm_state": "cluster"}],
		["vermin_bee_single", "honey_bee", "Honey Bee", "Vermin", "wildlife", {"swarm_state": "single"}],
		["fish_carp", "carp", "Carp", "Fish", "wildlife", {}],
		["fish_salmon", "salmon", "Salmon", "Fish", "wildlife", {}],
		["fish_cave", "cave_fish", "Cave Fish", "Fish", "wildlife", {}],
		["undead_dog", "dog", "Dog", "Undead", "hostile", {"undead": true, "hostile": true}],
		["undead_cow", "cow", "Cow", "Undead", "hostile", {"undead": true, "hostile": true}],
		["undead_wolf", "timber_wolf", "Timber Wolf", "Undead", "hostile", {"undead": true, "hostile": true}],
	]
	for idx6 in range(row6.size()):
		var e: Array = row6[idx6]
		var px: int = ox + idx6 * 2
		var py: int = oy + 6
		spawn_creature(str(e[1]), str(e[2]), str(e[3]), str(e[4]), "gallery_static", Vector3i(px, py, sz), e[5])
		acceptance_landmarks[str(e[0])] = Vector3i(px, py, sz)

	# --- ROW 9: Status Overlays (On Fire, Berserk, Legendary, Remembered) & Multi-Creature Tile Stack ---
	spawn_creature("dwarf", "Mistem Coalhearth", "Brewer", "fortress", "gallery_static", Vector3i(ox + 0, oy + 9, sz), {"on_fire": true, "state": "On Fire"})
	acceptance_landmarks["status_on_fire"] = Vector3i(ox + 0, oy + 9, sz)

	spawn_creature("dwarf", "Rith Stonebeard", "Mason", "fortress", "gallery_static", Vector3i(ox + 2, oy + 9, sz), {"berserk": true, "hostile": true, "state": "Berserk"})
	acceptance_landmarks["status_berserk"] = Vector3i(ox + 2, oy + 9, sz)

	spawn_creature("dwarf", "Thikut Goldforge", "Metalsmith", "fortress", "gallery_static", Vector3i(ox + 4, oy + 9, sz), {"legendary": true, "state": "Legendary"})
	acceptance_landmarks["status_legendary"] = Vector3i(ox + 4, oy + 9, sz)

	spawn_creature("goblin", "Hidden Scout", "Scout", "hostile", "gallery_static", Vector3i(ox + 6, oy + 9, sz), {"remembered": true, "state": "Remembered"})
	acceptance_landmarks["status_remembered"] = Vector3i(ox + 6, oy + 9, sz)

	# Multi-creature stack on one tile (3 occupants: Cat c, Dog d, Civilian Dwarf ☺)
	var stack_pos := Vector3i(ox + 10, oy + 9, sz)
	spawn_creature("cat", "Mittens", "Animal", "fortress", "gallery_static", stack_pos, {"tame": true})
	spawn_creature("dog", "Barker", "Animal", "fortress", "gallery_static", stack_pos, {"tame": true})
	spawn_creature("dwarf", "Kadol Oakhall", "Carpenter", "fortress", "gallery_static", stack_pos, {"military": false})
	acceptance_landmarks["multi_creature_stack"] = stack_pos

	# --- ROW 12: Authoritative Profession Category Row (12 categories + Child + Monarch + Military ☻; Deceased in unit list) ---
	deceased_units.clear()
	var prof_col_idx: int = 0
	for pentry in CreatureTable.PROFESSION_SHOWCASE_ENTRIES:
		if bool(pentry.get("deceased", false)):
			var dead_rec: Dictionary = {
				"id": next_creature_id,
				"species": "dwarf",
				"name": str(pentry["name"]),
				"profession": str(pentry["profession"]),
				"faction": "fortress",
				"deceased": true,
				"state": str(pentry.get("state", "Deceased")),
			}
			next_creature_id += 1
			deceased_units.append(dead_rec)
			continue
		var px_p: int = ox + prof_col_idx * 2
		var py_p: int = oy + 12
		var p_extra: Dictionary = {}
		for ek in ["noble", "child", "monarch", "military"]:
			if pentry.has(ek):
				p_extra[ek] = pentry[ek]
		spawn_creature("dwarf", str(pentry["name"]), str(pentry["profession"]), "fortress", "gallery_static", Vector3i(px_p, py_p, sz), p_extra)
		acceptance_landmarks[str(pentry["key"])] = Vector3i(px_p, py_p, sz)
		prof_col_idx += 1

	world.render_revision += 1
	world.path_revision += 1
	camera.z = sz
	camera.center_on(ox + 14, oy + 6, world)
	add_announcement("Loaded DF 0.47.05 Table 3: Creatures & Professions (%d species, 0 unresolved). k: Look, u: Units, --df-fixture route" % CreatureTable.SPECIES_ACCEPTANCE_COUNT, CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Staged Acceptance Scene (Table 4): 16-Colour Palette, Profession Row & Scheme Swap / Malformed colors.txt Test.
## Reachable directly in browser play via --df-fixture route
func load_acceptance_scene_table4() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 4
	acceptance_landmarks.clear()

	# Clear active creatures/jobs/items/buildings and seed the exact profession showcase dwarves
	# so both Table 4's in-scene profession row AND u: Units display the exact same single-source table.
	for c in creatures:
		world.remove_creature_occupant(int(c["x"]), int(c["y"]), int(c["z"]), int(c["id"]))
	creatures.clear()
	creatures_by_id.clear()
	deceased_units.clear()
	for it in items:
		world.remove_item_occupant(int(it["x"]), int(it["y"]), int(it["z"]), int(it["id"]))
	items.clear()
	items_by_id.clear()
	for b in buildings:
		var fp: Vector2i = GlyphTable.get_building_footprint(b)
		var bx: int = int(b["x"])
		var by: int = int(b["y"])
		var bz: int = int(b["z"])
		var bid: int = int(b["id"])
		for dy_b in range(fp.y):
			for dx_b in range(fp.x):
				world.remove_building_occupant(bx + dx_b, by + dy_b, bz, bid)
	buildings.clear()
	buildings_by_id.clear()
	jobs.clear()
	fluid_queue.clear()
	temp_queue.clear()

	var sz: int = world.surface_z
	var ox: int = clampi(world.camp_x - 16, 4, world.width - 36)
	var oy: int = clampi(world.camp_y, 4, world.height - 6)
	var col_idx: int = 0
	for pentry in CreatureTable.PROFESSION_SHOWCASE_ENTRIES:
		if bool(pentry.get("deceased", false)):
			var dead_rec: Dictionary = {
				"id": next_creature_id,
				"species": "dwarf",
				"name": str(pentry["name"]),
				"profession": str(pentry["profession"]),
				"faction": "fortress",
				"deceased": true,
				"state": str(pentry.get("state", "Deceased")),
			}
			next_creature_id += 1
			deceased_units.append(dead_rec)
			continue
		var px: int = ox + col_idx * 2
		var py: int = oy
		var ti: int = world.idx(px, py, sz)
		world.shape[ti] = SimWorld.SHAPE_FLOOR
		world.material[ti] = SimWorld.M_SLATE
		world.flora[ti] = SimWorld.FLORA_NONE
		world.tile_flags[ti] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT
		var extra: Dictionary = {}
		for ek in ["noble", "child", "monarch", "military"]:
			if pentry.has(ek):
				extra[ek] = pentry[ek]
		spawn_creature("dwarf", str(pentry["name"]), str(pentry["profession"]), "fortress", "gallery_static", Vector3i(px, py, sz), extra)
		acceptance_landmarks[str(pentry["key"])] = Vector3i(px, py, sz)
		col_idx += 1

	world.render_revision += 1
	world.path_revision += 1
	camera.z = sz
	camera.center_on(ox + 14, oy, world)
	add_announcement("Loaded DF 0.47.05 Table 4: 16-Colour Palette, Professions & Scheme Test. u: Units, --df-fixture route", CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Helper: measures actual natural tree percentage over surface floor tiles (excluding river, hillside, camp, edges).
static func _measure_biome_tree_pct(w: SimWorld) -> Dictionary:
	var sz: int = w.surface_z
	var floor_total: int = 0
	var tree_total: int = 0
	var shrub_total: int = 0
	var sapling_total: int = 0
	var snow_total: int = 0
	var sand_total: int = 0
	for y in range(2, w.height - 2):
		for x in range(2, w.width - 2):
			if abs(x - w.camp_x) <= 7 and abs(y - w.camp_y) <= 7:
				continue
			var ti: int = w.idx(x, y, sz)
			if w.shape[ti] != SimWorld.SHAPE_FLOOR:
				continue
			if w.fluid_type[ti] != SimWorld.F_NONE and w.fluid_depth[ti] > 0:
				continue
			if w.biome_id[ti] == SimWorld.BIOME_RIVERBANK:
				continue
			floor_total += 1
			var fl: int = w.flora[ti]
			if GlyphTable.is_flora_tree(fl):
				tree_total += 1
			elif fl == SimWorld.FLORA_SAPLING:
				sapling_total += 1
			elif fl != SimWorld.FLORA_NONE:
				shrub_total += 1
			var mat: int = w.material[ti]
			if mat == SimWorld.M_YELLOW_SAND or mat == SimWorld.M_RED_SAND or mat == SimWorld.M_WHITE_SAND:
				sand_total += 1
			if w.tile_contaminants.has(ti):
				for c_item in w.tile_contaminants[ti]:
					if str(c_item.get("type", "")) == "snow":
						snow_total += 1
						break
	var tree_pct: float = (100.0 * float(tree_total) / float(maxi(1, floor_total)))
	return {
		"floor_total": floor_total,
		"tree_total": tree_total,
		"shrub_total": shrub_total,
		"sapling_total": sapling_total,
		"snow_total": snow_total,
		"sand_total": sand_total,
		"tree_pct": tree_pct,
	}


## Staged Acceptance Scene (Table 5): Biome Surfaces (Grassland, Dense Forest, Desert, Tundra),
## Tuned Density Bands, Camera Round-Trip Ground Stability, and Cleared-Patch Persistence.
## Reachable directly in browser play via --df-fixture route
func load_acceptance_scene_table5() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 5
	acceptance_landmarks.clear()
	acceptance_biome_data.clear()

	var compact_base: Dictionary = {
		"embark_blocks_x": 3,
		"embark_blocks_y": 1,
		"sky_levels": 2,
		"soil_levels": 1,
		"stone_levels": 2,
		"cavern_levels": 2,
		"magma_levels": 1,
		"underworld_levels": 1,
	}

	var biome_panels: Array[Dictionary] = []
	var grass_world: SimWorld = null
	var forest_sim: Simulation = null

	for bdef in BiomeTable.EMBARK_BIOMES:
		var bkey: String = str(bdef["key"])
		var bparams: Dictionary = compact_base.duplicate(true)
		bparams["primary_biome"] = bkey
		var bw: SimWorld
		if bkey == "dense_forest":
			forest_sim = Simulation.new(1337, bparams)
			bw = forest_sim.world
		else:
			bw = SimWorld.new(bparams)
			bw.world_seed = 1337
			var brng := SeededRng.new(1337, 101)
			bw.generate(brng)
		if bkey == "temperate_grassland":
			grass_world = bw
		var stats: Dictionary = _measure_biome_tree_pct(bw)
		var band: Array = bdef["tree_density_band"]
		var bmin: int = int(band[0])
		var bmax: int = int(band[1])
		var tp: float = float(stats["tree_pct"])
		biome_panels.append({
			"key": bkey,
			"name": str(bdef["name"]),
			"world": bw,
			"band_min": bmin,
			"band_max": bmax,
			"verify_status": str(bdef.get("verify_status", "tuned")),
			"summary": str(bdef["summary"]),
			"tree_pct": tp,
			"in_band": tp >= float(bmin) - 0.5 and tp <= float(bmax) + 0.5,
			"sample_x": 65,
			"sample_y": 2,
		})

	# --- Ground Stability Proof 1: Camera Round-Trip Identical Glyphs ---
	var rt_w: int = 18
	var rt_h: int = 7
	var rt_ox: int = 70
	var rt_oy: int = 4
	var rt_before: Array[Array] = []
	var rt_after: Array[Array] = []
	var rt_identical: int = 0
	var rt_total: int = rt_w * rt_h
	if grass_world != null:
		var test_cam := CameraState.new()
		test_cam.set_viewport_size(rt_w, rt_h, grass_world)
		test_cam.x = rt_ox
		test_cam.y = rt_oy
		test_cam.z = grass_world.surface_z
		var sz_g: int = grass_world.surface_z
		for dy in range(rt_h):
			var row_b: Array[Array] = []
			for dx in range(rt_w):
				var wx: int = test_cam.x + dx
				var wy: int = test_cam.y + dy
				var ti: int = grass_world.idx(wx, wy, sz_g)
				var g: int = BiomeTable.resolve_ground_glyph(wx, wy, sz_g, grass_world.world_seed, grass_world.material[ti], true)
				var fg: int = BiomeTable.resolve_ground_fg(wx, wy, sz_g, grass_world.world_seed, grass_world.material[ti], grass_world.biome_id[ti], true)
				row_b.append([g, fg, grass_world.material[ti], grass_world.biome_id[ti], wx, wy])
			rt_before.append(row_b)
		# Pan camera far away and return to exact original position
		test_cam.pan(28, 16, grass_world)
		test_cam.pan(-28, -16, grass_world)
		for dy in range(rt_h):
			var row_a: Array[Array] = []
			for dx in range(rt_w):
				var wx: int = test_cam.x + dx
				var wy: int = test_cam.y + dy
				var ti: int = grass_world.idx(wx, wy, sz_g)
				var g: int = BiomeTable.resolve_ground_glyph(wx, wy, sz_g, grass_world.world_seed, grass_world.material[ti], true)
				var fg: int = BiomeTable.resolve_ground_fg(wx, wy, sz_g, grass_world.world_seed, grass_world.material[ti], grass_world.biome_id[ti], true)
				row_a.append([g, fg, grass_world.material[ti], grass_world.biome_id[ti], wx, wy])
				if int(rt_before[dy][dx][0]) == g and int(rt_before[dy][dx][1]) == fg:
					rt_identical += 1
			rt_after.append(row_a)

	# --- Ground Stability Proof 2: Cleared Patch Stays Clear Across 120 Ticks ---
	var cp_w: int = 24
	var cp_h: int = 7
	var cp_ox: int = 70
	var cp_oy: int = 4
	var clr_x0: int = cp_ox + 6
	var clr_y0: int = cp_oy + 2
	var clr_x1: int = cp_ox + 17
	var clr_y1: int = cp_oy + 4
	var cleared_removed: int = 0
	var regrown_after: int = 0
	var cleared_ticks: int = 120
	if forest_sim != null:
		var fsz: int = forest_sim.world.surface_z
		cleared_removed = forest_sim.world.clear_flora_patch(clr_x0, clr_y0, clr_x1, clr_y1, fsz)
		for _t in range(cleared_ticks):
			forest_sim.step_tick()
		for py in range(clr_y0, clr_y1 + 1):
			for px in range(clr_x0, clr_x1 + 1):
				if forest_sim.world.flora[forest_sim.world.idx(px, py, fsz)] != SimWorld.FLORA_NONE:
					regrown_after += 1

	acceptance_biome_data = {
		"panels": biome_panels,
		"roundtrip": {
			"w": rt_w,
			"h": rt_h,
			"ox": rt_ox,
			"oy": rt_oy,
			"before": rt_before,
			"after": rt_after,
			"identical": rt_identical,
			"total": rt_total,
			"passed": rt_identical == rt_total and rt_total > 0,
			"world_seed": grass_world.world_seed if grass_world != null else 1337,
			"surface_z": grass_world.surface_z if grass_world != null else 7,
		},
		"cleared": {
			"world": forest_sim.world if forest_sim != null else null,
			"w": cp_w,
			"h": cp_h,
			"ox": cp_ox,
			"oy": cp_oy,
			"clr_x0": clr_x0,
			"clr_y0": clr_y0,
			"clr_x1": clr_x1,
			"clr_y1": clr_y1,
			"removed": cleared_removed,
			"regrown": regrown_after,
			"ticks": cleared_ticks,
			"passed": regrown_after == 0,
		},
	}

	world.render_revision += 1
	add_announcement("Loaded DF 0.47.05 Table 5: Biome Surfaces & Ground Stability. Shift+O: Varied Ground, --df-fixture route", CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 6 Acceptance Scene:
## Level-below substitutions (∙, ·, ▼, BLUE/RED/CYAN fluids, 2+ levels below not drawn),
## unrevealed noise non-leakage (identical over ore, cavern, solid stone),
## dug corridor pinned adjacency, and warm/damp stone hazard faces across 3 real z-levels.
func load_acceptance_scene_table6() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 6
	acceptance_landmarks.clear()

	creatures.clear()
	creatures_by_id.clear()
	items.clear()
	items_by_id.clear()
	buildings.clear()
	buildings_by_id.clear()
	jobs.clear()
	world.tile_creatures.clear()
	world.tile_items.clear()
	world.tile_buildings.clear()
	world.tile_contaminants.clear()
	world.tile_vapors.clear()
	world.tile_engravings.clear()
	world.designation_priority.clear()

	var z_top: int = world.surface_z
	var z_mid: int = maxi(1, z_top - 1)
	var z_bot: int = maxi(0, z_top - 2)
	var ox: int = clampi(world.camp_x - 16, 4, world.width - 36)
	var oy: int = clampi(world.camp_y - 10, 4, world.height - 26)
	var area_w: int = 32
	var area_h: int = 22

	# Reset 3-z-level staging volume to solid unrevealed granite rock
	for z in [z_bot, z_mid, z_top]:
		for dy in range(area_h):
			for dx in range(area_w):
				var tx: int = ox + dx
				var ty: int = oy + dy
				var ti: int = world.idx(tx, ty, z)
				world.shape[ti] = SimWorld.SHAPE_WALL
				world.material[ti] = SimWorld.M_GRANITE
				world.flora[ti] = SimWorld.FLORA_NONE
				world.fluid_type[ti] = SimWorld.F_NONE
				world.fluid_depth[ti] = 0
				world.smoothing[ti] = SimWorld.SMOOTH_ROUGH
				world.stockpile[ti] = SimWorld.S_NONE
				world.designation[ti] = 0
				world.tile_flags[ti] = 0

	# --- SECTION 1: 3-Z-Level Pit & Current-Level Bright Reference (rows 0..7) ---
	# Reveal top platform (rows 0..7, cols 0..22) on z_top as lit rough limestone floor
	for dy in range(0, 8):
		for dx in range(0, 23):
			var tx: int = ox + dx
			var ty: int = oy + dy
			var ti: int = world.idx(tx, ty, z_top)
			world.shape[ti] = SimWorld.SHAPE_FLOOR
			world.material[ti] = SimWorld.M_LIMESTONE
			world.tile_flags[ti] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT

	# Row 1 on z_top: Current-level BRIGHT reference tiles
	# (Ramp ▲, Water LBLUE, Magma LRED, Brook LCYAN, Oak Tree, Tower-Cap, Boulder, Shrub)
	var cur_y: int = oy + 1
	world.shape[world.idx(ox + 2, cur_y, z_top)] = SimWorld.SHAPE_RAMP
	world.material[world.idx(ox + 2, cur_y, z_top)] = SimWorld.M_LIMESTONE
	acceptance_landmarks["cur_ramp"] = Vector3i(ox + 2, cur_y, z_top)

	world.fluid_type[world.idx(ox + 4, cur_y, z_top)] = SimWorld.F_WATER
	world.fluid_depth[world.idx(ox + 4, cur_y, z_top)] = 7
	acceptance_landmarks["cur_water"] = Vector3i(ox + 4, cur_y, z_top)

	world.fluid_type[world.idx(ox + 6, cur_y, z_top)] = SimWorld.F_MAGMA
	world.fluid_depth[world.idx(ox + 6, cur_y, z_top)] = 7
	acceptance_landmarks["cur_magma"] = Vector3i(ox + 6, cur_y, z_top)

	world.fluid_type[world.idx(ox + 8, cur_y, z_top)] = SimWorld.F_BROOK
	world.fluid_depth[world.idx(ox + 8, cur_y, z_top)] = 7
	acceptance_landmarks["cur_brook"] = Vector3i(ox + 8, cur_y, z_top)

	world.flora[world.idx(ox + 10, cur_y, z_top)] = SimWorld.FLORA_BIRCH
	acceptance_landmarks["cur_tree"] = Vector3i(ox + 10, cur_y, z_top)

	world.flora[world.idx(ox + 12, cur_y, z_top)] = SimWorld.FLORA_FUNGI_TREE
	acceptance_landmarks["cur_fungi_tree"] = Vector3i(ox + 12, cur_y, z_top)

	spawn_item("stone", "Limestone Boulder", SimWorld.M_LIMESTONE, ox + 14, cur_y, z_top)
	acceptance_landmarks["cur_boulder"] = Vector3i(ox + 14, cur_y, z_top)

	world.flora[world.idx(ox + 16, cur_y, z_top)] = 25 # Sun Berry Shrub (LGREEN ")
	acceptance_landmarks["cur_plant"] = Vector3i(ox + 16, cur_y, z_top)

	# Plain lit limestone terrain floor on z_top at ox + 18 (current-level terrain reference)
	acceptance_landmarks["cur_terrain"] = Vector3i(ox + 18, cur_y, z_top)

	# Rows 4..6, cols 1..13: 1-Level-Below Pit (SHAPE_OPEN_SPACE on z_top -> dimmed z_mid)
	for dy in range(4, 7):
		for dx in range(1, 14):
			var tx: int = ox + dx
			var ty: int = oy + dy
			var ti_top: int = world.idx(tx, ty, z_top)
			world.shape[ti_top] = SimWorld.SHAPE_OPEN_SPACE
			world.material[ti_top] = SimWorld.M_AIR
			world.tile_flags[ti_top] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT
			var ti_mid: int = world.idx(tx, ty, z_mid)
			world.shape[ti_mid] = SimWorld.SHAPE_FLOOR
			world.material[ti_mid] = SimWorld.M_LIMESTONE
			world.tile_flags[ti_mid] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT

	var pit_y: int = oy + 5
	# z_mid features visible 1 level below from z_top:
	world.shape[world.idx(ox + 2, pit_y, z_mid)] = SimWorld.SHAPE_RAMP
	world.material[world.idx(ox + 2, pit_y, z_mid)] = SimWorld.M_LIMESTONE
	acceptance_landmarks["below_ramp"] = Vector3i(ox + 2, pit_y, z_top)

	world.fluid_type[world.idx(ox + 3, pit_y, z_mid)] = SimWorld.F_WATER
	world.fluid_depth[world.idx(ox + 3, pit_y, z_mid)] = 7
	acceptance_landmarks["below_water"] = Vector3i(ox + 3, pit_y, z_top)

	world.fluid_type[world.idx(ox + 4, pit_y, z_mid)] = SimWorld.F_MAGMA
	world.fluid_depth[world.idx(ox + 4, pit_y, z_mid)] = 7
	acceptance_landmarks["below_magma"] = Vector3i(ox + 4, pit_y, z_top)

	world.fluid_type[world.idx(ox + 5, pit_y, z_mid)] = SimWorld.F_BROOK
	world.fluid_depth[world.idx(ox + 5, pit_y, z_mid)] = 7
	acceptance_landmarks["below_brook"] = Vector3i(ox + 5, pit_y, z_top)

	world.flora[world.idx(ox + 6, pit_y, z_mid)] = SimWorld.FLORA_BIRCH
	acceptance_landmarks["below_tree"] = Vector3i(ox + 6, pit_y, z_top)

	world.flora[world.idx(ox + 7, pit_y, z_mid)] = SimWorld.FLORA_FUNGI_TREE
	acceptance_landmarks["below_fungi_tree"] = Vector3i(ox + 7, pit_y, z_top)

	spawn_item("stone", "Limestone Boulder", SimWorld.M_LIMESTONE, ox + 8, pit_y, z_mid)
	acceptance_landmarks["below_boulder"] = Vector3i(ox + 8, pit_y, z_top)

	world.flora[world.idx(ox + 9, pit_y, z_mid)] = 25 # Sun Berry Shrub (LGREEN -> · GREEN)
	acceptance_landmarks["below_plant"] = Vector3i(ox + 9, pit_y, z_top)

	# Plain limestone terrain floor at ox + 10 (WHITE -> · LGRAY)
	acceptance_landmarks["below_terrain"] = Vector3i(ox + 10, pit_y, z_top)

	# Creature on z_mid at ox + 11 (dimmed dark pair on z_top)
	spawn_creature("dwarf", "Urist Pitscout", "Miner", "fortress", "wander", Vector3i(ox + 11, pit_y, z_mid))
	acceptance_landmarks["below_creature"] = Vector3i(ox + 11, pit_y, z_top)

	# Building on z_mid at ox + 12 (dimmed dark pair on z_top)
	spawn_building("table", "Oak Wood Table", SimWorld.M_WOOD, ox + 12, pit_y, z_mid)
	acceptance_landmarks["below_building"] = Vector3i(ox + 12, pit_y, z_top)

	# Rows 4..6, cols 16..20: Deep 2-Level Pit (open on BOTH z_top and z_mid, bright magma/floor on z_bot)
	for dy in range(4, 7):
		for dx in range(16, 21):
			var tx: int = ox + dx
			var ty: int = oy + dy
			for z_open in [z_top, z_mid]:
				var tio: int = world.idx(tx, ty, z_open)
				world.shape[tio] = SimWorld.SHAPE_OPEN_SPACE
				world.material[tio] = SimWorld.M_AIR
				world.tile_flags[tio] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT
			var ti_bot: int = world.idx(tx, ty, z_bot)
			world.shape[ti_bot] = SimWorld.SHAPE_FLOOR
			world.material[ti_bot] = SimWorld.M_LIMESTONE
			world.tile_flags[ti_bot] = SimWorld.FLAG_REVEALED | SimWorld.FLAG_OUTSIDE | SimWorld.FLAG_LIT
			if dx >= 18:
				world.fluid_type[ti_bot] = SimWorld.F_MAGMA
				world.fluid_depth[ti_bot] = 7
	acceptance_landmarks["deep_pit_floor"] = Vector3i(ox + 17, pit_y, z_top)
	acceptance_landmarks["deep_pit_magma"] = Vector3i(ox + 19, pit_y, z_top)

	# --- SECTION 2: Unrevealed Underground Noise Non-Leakage (rows 10..13 on z_top and z_mid) ---
	# Three unrevealed pockets: Native Gold Vein, Cavern with Water+Creature, Solid Granite Stone.
	for z_u in [z_top, z_mid]:
		# Pocket A: Unrevealed Native Gold Ore Vein (cols 1..5)
		for dy in range(10, 14):
			for dx in range(1, 6):
				var ti: int = world.idx(ox + dx, oy + dy, z_u)
				world.shape[ti] = SimWorld.SHAPE_WALL
				world.material[ti] = SimWorld.M_GOLD_ORE
				world.tile_flags[ti] = 0
		# Pocket B: Unrevealed Cavern with Water 7/7 (cols 8..12)
		for dy in range(10, 14):
			for dx in range(8, 13):
				var ti: int = world.idx(ox + dx, oy + dy, z_u)
				world.shape[ti] = SimWorld.SHAPE_FLOOR
				world.material[ti] = SimWorld.M_CAVE_MOSS
				world.biome_id[ti] = SimWorld.BIOME_CAVERN
				world.fluid_type[ti] = SimWorld.F_WATER
				world.fluid_depth[ti] = 7
				world.tile_flags[ti] = 0
		# Pocket C: Unrevealed Solid Granite Stone (cols 15..19)
		for dy in range(10, 14):
			for dx in range(15, 20):
				var ti: int = world.idx(ox + dx, oy + dy, z_u)
				world.shape[ti] = SimWorld.SHAPE_WALL
				world.material[ti] = SimWorld.M_GRANITE
				world.tile_flags[ti] = 0
	spawn_creature("cave_troll", "Hidden Cave Troll", "Cave Troll", "wildlife", "wander", Vector3i(ox + 10, oy + 11, z_mid))
	spawn_item("crown", "Hidden Gold Crown", SimWorld.M_GOLD, ox + 10, oy + 12, z_mid, {"quality": 5, "artifact": true})
	acceptance_landmarks["unrevealed_ore"] = Vector3i(ox + 3, oy + 11, z_top)
	acceptance_landmarks["unrevealed_cavern"] = Vector3i(ox + 10, oy + 11, z_top)
	acceptance_landmarks["unrevealed_stone"] = Vector3i(ox + 17, oy + 11, z_top)

	# --- SECTION 3: Dug Corridor Adjacency on z_mid (row 16, cols 2..8) ---
	for dx in range(2, 9):
		var tx: int = ox + dx
		var ty: int = oy + 16
		var ti: int = world.idx(tx, ty, z_mid)
		world.shape[ti] = SimWorld.SHAPE_FLOOR
		world.material[ti] = SimWorld.M_GRANITE
		world.reveal_tile_and_neighbors(tx, ty, z_mid, false, false)
	acceptance_landmarks["corridor_floor"] = Vector3i(ox + 5, oy + 16, z_mid)
	acceptance_landmarks["corridor_rim_wall"] = Vector3i(ox + 5, oy + 15, z_mid)
	acceptance_landmarks["corridor_beyond_unrevealed"] = Vector3i(ox + 5, oy + 14, z_mid)
	acceptance_landmarks["corridor_below_unrevealed"] = Vector3i(ox + 5, oy + 16, z_bot)

	# --- SECTION 4: Warm & Damp Stone Faces on z_mid (row 19) ---
	# Damp stone wall at (ox + 4, oy + 19, z_mid) backed by unrevealed water at (ox + 5, oy + 19, z_mid)
	world.reveal_tile(ox + 4, oy + 19, z_mid)
	var damp_fluid_i: int = world.idx(ox + 5, oy + 19, z_mid)
	world.shape[damp_fluid_i] = SimWorld.SHAPE_FLOOR
	world.fluid_type[damp_fluid_i] = SimWorld.F_WATER
	world.fluid_depth[damp_fluid_i] = 7
	world.tile_flags[damp_fluid_i] = 0
	acceptance_landmarks["damp_stone"] = Vector3i(ox + 4, oy + 19, z_mid)
	acceptance_landmarks["damp_fluid_behind"] = Vector3i(ox + 5, oy + 19, z_mid)

	# Warm stone wall at (ox + 10, oy + 19, z_mid) backed by unrevealed magma at (ox + 11, oy + 19, z_mid)
	world.reveal_tile(ox + 10, oy + 19, z_mid)
	var warm_fluid_i: int = world.idx(ox + 11, oy + 19, z_mid)
	world.shape[warm_fluid_i] = SimWorld.SHAPE_FLOOR
	world.fluid_type[warm_fluid_i] = SimWorld.F_MAGMA
	world.fluid_depth[warm_fluid_i] = 7
	world.tile_flags[warm_fluid_i] = 0
	acceptance_landmarks["warm_stone"] = Vector3i(ox + 10, oy + 19, z_mid)
	acceptance_landmarks["warm_fluid_behind"] = Vector3i(ox + 11, oy + 19, z_mid)

	if camera != null:
		camera.clear_follow()
		camera.x = maxi(0, ox - 2)
		camera.y = maxi(0, oy - 1)
		camera.z = z_top
		camera.clamp_to_world(world)

	world.render_revision += 1
	add_announcement("Loaded DF 0.47.05 Table 6: Level-Below, Unrevealed Noise & Reveal Adjacency (Z%d..Z%d). </>, k: Look, Shift+F: Flows." % [z_bot, z_top], CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 7 Acceptance Scene:
## Authoritative Tab Arrangement Table (N = 4 rows in exact cycle order, named classic 0.47.05 source,
## menu width, minimap presence/size, announcement lines, map size formula, and closed 5 edge indicators).
func load_acceptance_scene_table7() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 7
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	add_announcement("Loaded DF 0.47.05 Table 7: Tab Arrangement Table (N = %d, Cycle 0->1->2->3->4->0). Press Tab to cycle live, --df-fixture route" % FortressLayoutTable.ARRANGEMENT_COUNT, CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 8 Acceptance Scene:
## Authoritative Announcement Catalogue I showing total T, share(12.2) count,
## named 0.47.05 source, share arithmetic, and all share(12.2) label IDs enumerated.
func load_acceptance_scene_table8() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 8
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	var counts: Dictionary = AnnouncementCatalogue.get_share_counts()
	add_announcement("Loaded DF 0.47.05 Table 8: Announcement Catalogue I (T = %d, share(12.2) = %d). --df-fixture route" % [
		int(counts.get("T", 0)), int(counts.get("12.2", 0))
	], CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 9 Acceptance Scene:
## Authoritative Announcement Catalogue II showing total T = 270, share(12.3) = 82,
## named 0.47.05 source, share arithmetic, substitution rule, VERIFY notes,
## and all 82 share(12.3) label IDs enumerated.
func load_acceptance_scene_table9() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 9
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	var counts: Dictionary = AnnouncementCatalogue.get_share_counts()
	add_announcement("Loaded DF 0.47.05 Table 9: Announcement Catalogue II (T = %d, share(12.3) = %d). --df-fixture route" % [
		int(counts.get("T", 0)), int(counts.get("12.3", 0))
	], CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 10 Acceptance Scene:
## Authoritative Announcement Catalogue III showing total T = 270, share(12.4) = 85,
## named 0.47.05 source, share arithmetic, weather/season/food/collapse VERIFY notes,
## and all 85 share(12.4) label IDs enumerated.
func load_acceptance_scene_table10() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 10
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	var counts: Dictionary = AnnouncementCatalogue.get_share_counts()
	add_announcement("Loaded DF 0.47.05 Table 10: Announcement Catalogue III (T = %d, share(12.4) = %d). --df-fixture route" % [
		int(counts.get("T", 0)), int(counts.get("12.4", 0))
	], CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 11 Acceptance Scene:
## Auditable Job Cancellation Taxonomy showing all 25 distinct reasons,
## monotone filter counts (none=0, some=14, most=22, all=25), standing-order path (o -> c),
## retry backoff, and VERIFY flags.
func load_acceptance_scene_table11() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 11
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	var counts: Dictionary = JobCancellationCatalogue.get_tier_counts()
	add_announcement("Loaded DF 0.47.05 Table 11: Job Cancellation Taxonomy (%d reasons | none=%d some=%d most=%d all=%d | filter=%s). --df-fixture route" % [
		int(counts["total"]), int(counts["none"]), int(counts["some"]), int(counts["most"]), int(counts["all"]), job_cancel_filter
	], CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 12 Acceptance Scene:
## Auditable VERIFY Register (Prompt 12.14) loaded directly from VerifyRegister / data/init/verify_register.txt,
## enumerating all 30 rows (6 Prompt 12.4 + 5 carried + 19 future) with ID, owner, explicit deadline,
## safe default, status, and bidirectional seed diff.
func load_acceptance_scene_table12() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 12
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	verify_register_snapshot = VerifyRegister.load_register()
	verify_register_diff = VerifyRegister.diff_against_seed(verify_register_snapshot)
	var row_count: int = int(verify_register_snapshot.get("row_count", 0))
	var expected_count: int = int(verify_register_diff.get("expected_count", VerifyRegister.EXPECTED_SEED_ROW_COUNT))
	var diff_ok: bool = bool(verify_register_diff.get("ok", false))
	add_announcement("Loaded DF 0.47.05 Table 12: VERIFY Register (%d/%d rows: 6x 12.4 + 5x carried + 19x future | diff=%s). --df-fixture route" % [
		row_count, expected_count, "OK" if diff_ok else "MISMATCH"
	], CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 13 Acceptance Scene:
## Sole-Owner Bottom-Line & Retention Table (Prompt 12.6 Requirement 3) read directly from
## AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE for Fortress, Adventure, and Arena modes.
func load_acceptance_scene_table13() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 13
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	var mode_count: int = AnnouncementPresentation.SOLE_OWNER_BOTTOM_LINE_TABLE.size()
	add_announcement("Loaded DF 0.47.05 Table 13: Sole-Owner Bottom-Line & Retention Table (%d modes: Fortress/Adventure/Arena; VERIFY carried). fixture route: --df-fixture 1..14." % mode_count, CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 14 Acceptance Scene:
## Authoritative Announcement Catalogue IV (Prompt 12.8) showing total T = 338,
## share(12.8) = 92 = C(32) Combat + 10 Unit-State + A(50) Adventure,
## UCR/UCR_A recipient rules, combat sentence coverage, and sparring/adventure isolation.
func load_acceptance_scene_table14() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 14
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	var counts: Dictionary = AnnouncementCatalogue.get_share_counts()
	var fam: Dictionary = AnnouncementCatalogue.get_share_12_8_family_counts()
	add_announcement("Loaded DF 0.47.05 Table 14: Announcement Catalogue IV (T = %d, share(12.8) = %d = C:%d + %d + A:%d). fixture route: --df-fixture 1..14." % [
		int(counts.get("T", 0)), int(counts.get("12.8", 0)),
		int(fam.get("combat", 0)), int(fam.get("unit_state", 0)), int(fam.get("adventure", 0))
	], CP437.LIGHT_CYAN)
	return acceptance_landmarks










## Stages the DF 0.47.05 Table 15 Acceptance Scene (Prompt 12.13):
## Auditable Job Cancellation Matrix (25 reasons x 4 tiers with bucket counts summing to 25),
## 2-row Suspension Follow-up (VRF_12_13_SUSPENSION_NOTICE), 9-row First-Days Matrix,
## 9-row First-Days Needs-X Table, 12 Farming-Loop Cells, and Queue Markers.
func load_acceptance_scene_table15() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 15
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	var bcounts: Dictionary = JobCancellationCatalogue.get_tier_bucket_counts()
	var inv: Dictionary = JobCancellationCatalogue.validate_prompt_12_13_invariants()
	add_announcement("Loaded DF 0.47.05 Table 15: Prompt 12.13 Matrix (buckets=%d+%d+%d+%d=%d | 9 first-days | 9 Needs-X | 12 farming | audit=%s). fixture route: --df-fixture 1..16." % [
		int(bcounts["none"]), int(bcounts["some"]), int(bcounts["most"]), int(bcounts["all"]), int(bcounts["sum"]),
		"PASS" if bool(inv.get("ok", false)) else "FAIL"
	], CP437.LIGHT_CYAN)
	return acceptance_landmarks


## Stages the DF 0.47.05 Table 16 Acceptance Scene:
## Live Layout State Reset & Pane Rectangle Readout printing map/menu/minimap rects in cells
## for every Tab arrangement (0..4) at the current window size.
func load_acceptance_scene_table16() -> Dictionary:
	acceptance_scene_active = true
	acceptance_table = 16
	acceptance_landmarks.clear()
	if world != null:
		acceptance_landmarks["camp"] = Vector3i(world.camp_x, world.camp_y, world.surface_z)
		world.render_revision += 1
	add_announcement("Loaded DF 0.47.05 Table 16: Live Layout State Readout (Arr 0..4 rects in cells). Tab: Cycle Live | fixture route: --df-fixture 1..16.", CP437.LIGHT_CYAN)
	return acceptance_landmarks
