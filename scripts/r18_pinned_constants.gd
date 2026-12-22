extends RefCounted
## Discharge batch 25: R18 pinned corrections (2026-12-20 research, Prompts 285-329).
## PARTIAL: 164 PINNED / 166 NARROWED / 45 UNKNOWN. Equipment scoring, block/parry
## formulae, training XP rates (pre-0.43 structure only), megabeast AND-vs-OR UNKNOWN.
# Squads/uniforms/equipment.
const POSITION_PRECEDENCE := {"commander": 120, "militia_captain": 200, "captain_of_the_guard": 105, "sheriff": 130}
const GUARD_REQUIRES_POPULATION := 50
const GUARD_ROOM_VALUE := 250
static func civ_military_offered_in_fort() -> bool: return false # general/lieutenant/captain never
const UNIFORM_PRESETS := ["leather", "metal", "archer", "no_uniform"]
const ARCHER_PRESET_BOLTS := 250
const UNIFORM_CATEGORIES := 7 # + material/colour; backpack/flask/quiver auto, never slots
static func over_clothing_default() -> bool: return true
static func partial_match_default() -> bool: return true
static func equipment_scoring_known() -> bool: return false # full material-component formula UNKNOWN
# Discharge batch 28E measured 2026-12-21 genuine staged (equipment-scoring-partial-colour
# PASS 7/0, 21 trials): winner = highest base_uniform_score; quality +100/level,
# wear x0.75 (wear1) / x0.5 (wear2); reachable distance does not outweigh score.
const EQUIP_SCORE_QUALITY_PER_LEVEL := 100
const EQUIP_SCORE_WEAR_MULT := [1.0, 0.75, 0.5]
const EQUIP_SCORE_MATERIAL_COMPONENT := {"steel": 1500, "bronze": 596, "iron": 537, "copper": 240, "bone": 195, "leather": 5, "oak": 5, "cloth": 5} # bp/helm base +6; bone/leather/oak/cloth measured batch 28E trials (bone helm q5 701, leather shield 311, oak shield q5 811, dyed pig-tail cap 11); bone sword measured 206 vs 253 here, weapon component differs; formula UNKNOWN
const EQUIP_SCORE_TYPE_OFFSET := {"shield": 300, "gauntlets": 100, "boots": 100, "sword": 52, "pants": 1000000}
static func equip_score(material: String, quality: int, wear: int, type_offset: int = 6) -> int:
	var base: int = int(EQUIP_SCORE_MATERIAL_COMPONENT.get(material, 0)) + type_offset + EQUIP_SCORE_QUALITY_PER_LEVEL * quality
	return int(floor(base * float(EQUIP_SCORE_WEAR_MULT[clampi(wear, 0, 2)])))
# Partial ranking measured: exact subtype in wrong material beats exact material
# in wrong subtype (6/6 slots); within subtype higher score wins.
static func partial_ranking_subtype_first() -> bool: return true
# Colour measured: material colour matches (bone=white, leather=brown), dyed
# cloth counts (midnight-blue dyed cap claimed exact), exact colour no-match
# goes without, partial colour prefers colour match over higher score.
static func colour_dye_counts() -> bool: return true
static func colour_exact_no_match_goes_without() -> bool: return true
# Gloves slot claimed nothing in 3/3 staged phases even stripped: cause UNKNOWN.
static func gloves_assignment_known() -> bool: return false
# Preset templates measured: 7 generic slots, leather/archer material_class 1,
# metal 16, weapon -1, template exact=true replace=false.
const UNIFORM_PRESET_MATERIAL_CLASS := {"leather": 1, "metal": 16, "archer": 1}
static func assignment_priority() -> String: return "squad_order_p_screen" # green check = reserved not worn
const SHIELD_BLOCKCHANCE := 20
const BUCKLER_BLOCKCHANCE := 10
static func block_roll_formula_known() -> bool: return false # batch 28E staged: block events/XP real, shield XP non-monotonic (0:+367 5:+0 10:+76 buckler15:+0), 30-XP/block unsupported; formula UNKNOWN
# Measured genuine 0.47.05, scenario block-parry-rates (2026-12-21,
# PASS 7/0, 40s, tick 102510): 7 stationed defenders (shield skill
# 0/5/10, buckler 15, training-sword 0/10/15) vs 7 goblin training-axe
# attackers, periodic heal. Report census over 2996 new reports;
# defenders alive 4, attackers alive 6. Rates per swing NOT measured
# (melee-cluster confounds, report rotation); sword XP includes
# attacking XP, not parry alone.
const BLOCK_PARRY_GENUINE_CENSUS := {"new_reports": 2996, "block": 5, "parry": 5, "dodge": 21, "miss": 44, "hit": 278}
const BLOCK_PARRY_SHIELD_XP_DELTAS := [367, 0, 76, 0] # shield0/5/10, buckler15
const BLOCK_PARRY_SWORD_XP_DELTAS := [171, 214, 0] # sword0/10/15, incl. attacking
const BLOCK_PARRY_DODGE_XP_DELTAS := [243, 168, 306, 147, 18, 156, 234]
const BLOCK_PARRY_ATTACKER_AXE_XP_TOTAL := 2600
static func block_xp_per_block_known() -> bool: return false # claimed 30 XP/block unsupported by deltas above
static func armour_user_multiplier_known() -> bool: return false
static func supplies_drink_states() -> int: return 3 # 3-state order; food is a count
const QUIVER_BOLTS_CLASSIC := 25 # count 25; observed 25-49 by stack, v50 25-49 rule trap
const HUNTER_AMMO_RESERVATION := 100
static func ammo_assignment_scope() -> String: return "squad_total_lifo" # bin-locked stacks excluded
# Training/barracks/orders.
static func barracks_painted_zone() -> bool: return false # furniture-anchored, v50 trap
static func barracks_equipment_storage_works() -> bool: return false # bug 1445 replicate
const SPARRING_MIN_WEAPON_SKILL := 1 # Novice, not Competent Fighter (corrects R14)
static func sparring_gate(weapon_skill: int, dwarves: int) -> bool: return dwarves >= 2 and weapon_skill >= SPARRING_MIN_WEAPON_SKILL
static func training_xp_rates_known() -> bool: return true # measured ranges below, batch 28B staged genuine
static func training_xp_formula_known() -> bool: return false # exact per-action roll still UNKNOWN, bursty
# Measured genuine 0.47.05, scenario training-xp-rates (2026-12-21, 5 runs,
# 50-tick sampler, skill rating/experience readback). XP is experience within
# rating. Rates are XP per 1000 ticks while that activity event is live.
const TRAINING_EVENT_COUNTDOWN := 3000 # sparring + individual drill struct default
const DEMONSTRATION_ROUNDS := 15 # train_rounds; train_countdown 20, wait_countdown 100
const DRILL_XP_PER_1000 := {"weapon": [5, 12], "melee_combat": [5, 12], "dodging": [0, 2]}
# Solo Novice drill: weapon XP == melee XP exactly (66/66, 85/85, 100/100).
const DEMONSTRATION_XP_PER_1000 := {"student": [41, 65], "teacher": [14, 21]}
const SPARRING_XP_PER_1000 := {"weapon": [188, 283], "melee_combat": [164, 269],
	"wrestling": [16, 60], "dodging": [7, 20]}
const ARCHERY_XP_PER_SHOT := 6 # exact: 25 bolts -> 150 XP, every delta +6
const ARCHERY_TICKS_PER_SHOT_APPROX := 74 # 25 shots over ~1850 ticks, then bolts out
static func danger_room_safe_optimal() -> bool: return false # emergent, 0.43-nerfed, dangerous
static func archery_xp_per() -> String: return "shot_not_hit" # one shooter/target, >=1 tile standoff
static func direct_orders_ignore_burrows() -> bool: return true # override scheduled
static func kill_order_cancels_on_caging() -> bool: return false # death only
const STATION_SCATTER := 7 # 7x7, move order with point_id, no separate class
const TRAINABLE_LINES := 22
static func war_animal_assignment_reversible() -> bool: return false # v-p-a irreversible, cage-blocking
static func sparring_combat_report() -> bool: return false
# Melee/armour/wounds.
static func blunt_penetration_matters() -> bool: return false # inert
const ATTACK_TIMING := {"standard": [3, 3], "whip": [4, 4], "kick": [4, 4]}
const SQUARENESS_RANGE := [0, 20]
static func parry_probability_known() -> bool: return false
static func mail_covers_more_than_breastplate() -> bool: return true # edge->blunt undampened
static func armour_wear_exists() -> bool: return true # 0.47.05, stale 0.40 text rejected
const PAIN_KO_THRESHOLD := 150
const PAIN_BROKEN_BONE_APPROX := 165
static func faint_pale_percent_known() -> bool: return false # 50/25 is v50 trap
static func blood_regen_known() -> bool: return false
# Wrestling/ranged/morale/reports.
const WRESTLING_MOVE_TYPES := 13 # + grip-break pair, shipped census closed
static func wrestling_axis() -> String: return "mass_blood_adjusted" # unconscious removes size gate
static func bow_equals_crossbow() -> bool: return true # arrow == bolt in raws
const FORTIFICATION_SHOOT_SKILL := 10 # exactly Accomplished
const DRAGON_BREATH_RANGE := 15 # not wiki 20+
static func webbed_triggers_traps() -> bool: return true # even vs TRAPAVOID; spinners immune
static func trance_races() -> Array: return ["dwarf"] # [TRANCES] once; roll bonus, enrage is damage
static func morale_bug_7161_genuine() -> bool: return true # replicate/flag, never silently fix
const SLAYER_NOTABLE_KILLS := 5
static func weapon_naming_kill_threshold() -> int: return -1 # none; no proven effectiveness, 2x v50 trap
static func kill_credit() -> String: return "final_blow_only"
# Sieges/ambushes/megabeasts.
const SIEGE_POP_TRIGGER := 80 # POP_SIEGE:3 only; production/trade siege triggers 0, wealth excluded
static func siege_gate(population: int, _wealth: int) -> bool: return population >= SIEGE_POP_TRIGGER
const FIRST_CONTACT := {"elf": [20, 5000, 500], "kobold": [20, 5000, 500], "goblin": [50, 25000, 2500], "human_trade": [500]}
static func contact_conjunction_known() -> bool: return false
const INVASION_CAPS := {"soldiers": 120, "monsters": 40} # serious only; raids/mounts/ambushers excluded
static func elf_invader_peace_wildlife() -> bool: return true # ignore neutrals; human/goblin not
static func detection_radius_known() -> bool: return false # no fixed radius; do not merge 15/3
const BEAST_TRIGGERS := {"megabeast": [80, 10000, 100000], "semimegabeast": [50, 5000, 50000], "titan": [80, -1, 100000], "werebeast": [50, 5000, 50000], "forgotten_beast_created": [0, 0, 50000]}
static func megabeast_and_or_known() -> bool: return false # biggest beast UNKNOWN
static func megabeast_scheduling_gated() -> bool: return false # 28F measured: Megabeast timed event scheduled at pop7/created<5000/exported0 - scheduling not AND-gated
static func megabeast_delivery_and_or_known() -> bool: return false # 28F: surface (layer=-1) event delivered no megabeast at pop9/exported0/created~60k; pop>=80/exported>=10000 legs untested
static func v50_difficulty_presets() -> bool: return false
