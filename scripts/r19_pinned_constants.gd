extends RefCounted
## Discharge batch 26: R19 pinned corrections (Prompts 330-384).
## PARTIAL: 153 PINNED / 167 NARROWED / 55 UNKNOWN. FB cadence, werebeast
## infection probability, election scoring, mandate frequency, sentence
## branch choice, location-value formula UNKNOWN - never invented.
# Forgotten beasts/demons/caverns.
const FB_TRIGGER := [0, 0, 50000] # created wealth; pop/exported/noise stale
static func fb_gate(created_wealth: int) -> bool: return created_wealth >= 50000 # >= vs > UNKNOWN (batch 28F: exact created wealth unreadable in r8, boundary bounded not proven)
static func fb_boundary_exact_known() -> bool: return false # 28F: no FB in 4 seasons at created (45000,50000), FB deliveries 4/6 seasons at (60000,65000), cavern discovered both phases
static func fb_cavern_discovery_known() -> bool: return false # wiki says discovered cavern required; 28F undiscovered baseline 1 season no FB event - weak, UNKNOWN
static func fb_worldgen_count_token() -> bool: return false # unlike TITAN/DEMON_NUMBER
static func fb_announce_on_spawn() -> bool: return false # on visibility, BOX pause recentre
const DEMON_NUMBER := {"large": 52, "medium": 28, "pocket": 20} # types, not individuals
const LARGE_PRESET := {"titan": 33, "demon": 52, "werebeast": 26, "secret": 52}
const SLADE := {"density": 200000, "tile": 176, "undiggable": true}
const RAW_ADAMANTINE := {"thread_metal": 100, "value": 250, "tile": 156}
const ADAMANTINE := {"value": 300, "density": 200, "strength": 5000000, "max_edge": 100000}
const CAVERN_LAYERS := 3
const LEVELS := {"above_ground": 15, "above_1": 5, "above_2": 1, "above_3": 1, "above_4": 1, "above_5": 2, "at_bottom": 1}
const FLORA_DEPTH := {"tower_cap": [1, 2], "fungiwood": [1, 2], "black_cap": [2, 3], "goblin_cap": [2, 3], "tunnel_tube": [2, 3], "spore_tree": [2, 3], "nether_cap": [3, 3], "blood_thorn": [3, 3], "plump_helmet": [1, 3], "cave_moss": [1, 3], "floor_fungi": [1, 3]}
static func per_layer_grass_split() -> bool: return false # both grasses 1:3, invented split rejected
static func fb_cadence_known() -> bool: return false # 28F measured: season-start Megabeast timed events (cavern layer_id) deliver FBs, 4/6 eligible seasons incl. consecutive - no multi-season cooldown observed, exact probability UNKNOWN
static func demon_wave_formula_known() -> bool: return false
# Werebeasts/vampires/necromancers/evil.
const WEREBEAST_TRIGGER := [50, 5000, 50000] # stale 20:0:0 rejected
const WEREBEAST_FORM_POOL := 74 # 10 reptile + 64 mammal, NARROWED census
static func werebeast_infects(contact: String) -> bool: return contact == "tearing_bite"
static func werebeast_infection_probability_known() -> bool: return false # not deterministic
static func werebeast_single_date() -> bool: return false # ~1.75-day drifting window, 13/year
static func transform_heals() -> bool: return true # wounds/needs both ways, not insanity
static func vampire_bite_infects() -> bool: return false # ingestion only
static func vampire_conviction_executes() -> bool: return false # normal justice penalty
static func necromancer_siege_pop_gate() -> bool: return false # proximity/reachability only
const RAISE_RANGE_EXTRACT := 10 # prose ~15 rejected; constancy UNKNOWN
const EVIL_TYPES_LARGE := {"cloud": 26, "rain": 26}
static func weather_no_disables_evil() -> bool: return false
static func strange_cloud_pauses() -> bool: return true # rain does not
const INTELLIGENT_UNDEAD_POWERS := [1, 5] # not stale 1-4
static func animated_dead_skill_retention_known() -> bool: return false # sources contradict
# Nobles/mandates.
const POSITION_COUNT := 23
const PRECEDENCE := {"monarch": 1, "duke": 20, "count": 30, "baron": 40, "general": 50, "mayor": 60, "champion": 65, "diplomat": 70, "liaison": 80, "lieutenant": 100, "captain_of_guard": 105, "dungeon_master": 108, "expedition_leader": 110, "militia_commander": 120, "sheriff": 130, "hammerer": 150, "manager": 160, "chief_medical": 165, "broker": 170, "bookkeeper": 180, "captain": 190, "militia_captain": 200}
const REQUIRES_POPULATION_50 := ["mayor", "captain_of_guard", "dungeon_master"] # only these
const MAYOR_ROOMS := [500, 500, 500, 0]
const MONARCH_ROOMS := [10000, 10000, 10000, 10000]
const MANDATE_DEMAND_CAPS := {"monarch": [5, 10], "duke": [3, 5], "count": [2, 3], "baron": [1, 2], "mayor": [1, 2], "consort": [0, 0]}
const HOLDINGS_REQUIRED := {"baron": 1, "count": 4, "duke": 9}
const LAND_HOLDER_TRIGGERS := [[20, 10000, 100000], [20, 20000, 200000], [20, 30000, 300000]]
const FORT_RANK_POP := {"hamlet": 20, "village": 50, "town": 80, "city": 110, "metropolis": 140}
const MONARCH_POP_FLOOR := 80
static func dungeon_master_appears() -> bool: return false # dead since 0.34.06
static func heir_replaces_dead_landholder() -> bool: return false # position erased in fort play
static func election_scoring_known() -> bool: return false
static func monarch_thresholds_known() -> bool: return false # 10000/7500 candidate only
static func mayor_election_immediate_at_50() -> bool: return false # next season start
# Justice/interrogation/loyalty.
static func crimes_lapse() -> bool: return false # no cold cases; backlog en masse
static func cold_case_tab() -> bool: return false # v50 trap; z-status i/c binds
const JUSTICE_BINDS := {"interrogate": "i", "counterintelligence": "c", "read_report": "r"}
const WITNESS_ANNOUNCEMENTS := 4 # all BOX pause recentre
const PUNISHMENT_EXEMPT_COUNT := 9
static func severity_ladder() -> Array: return ["beating", "imprisonment", "hammering"]
static func sentence_branch_known() -> bool: return false # serious/capital magnitudes NARROWED
static func interrogation_heist_only() -> bool: return true # 0.47.01 channel
static func interrogation_probabilities_known() -> bool: return false
const LOYALTY_RESTORE_STRENGTH := 100
static func quester_death_cascade_genuine() -> bool: return false # fixed 0.47.04
const CHAINED_PRISONER_AREA := 9 # 3x3 around restraint
# Locations/religion/performance.
const LOCATION_TYPES := ["tavern", "temple", "library", "guildhall"]
const PRIESTHOOD_COUNTS := [10, 25]
const TEMPLE_VALUES := [2000, 10000]
const GUILD_COUNTS := [10, 25]
const GUILDHALL_VALUES := [2000, 10000]
const VISITOR_CAP := 100
static func guild_petition(members: int) -> bool: return members >= 10
static func temple_petition(members: int) -> bool: return members >= 10
static func hospital_location() -> bool: return false # v50 trap; zone i-h
static func altar_has_function() -> bool: return false # 0.47.05 functionless
const DWARF_SCHOLAR_BRANCHES := 9
const BOOKCASE_CAPACITY := 100000
const DISCOVERY_GATE_CYCLES := 50
static func location_value_formula_known() -> bool: return false
static func broker_gated_value_display() -> bool: return false # unproven, leaning v50
static func citizenship_timer_known() -> bool: return false # ~2 years only
