class_name AnnouncementCatalogue
extends RefCounted

## Classic Dwarf Fortress 0.47.05 Pinned Announcement Catalogue & Share Table.
##
## Source: Classic Dwarf Fortress 0.47.05 data/init/announcements.txt
##         (Unverified classic text/routing rows are explicitly flagged VERIFY;
##          v50 wiki's 349-label list and ~150 underestimates are rejected.)
##
## Share Arithmetic (disjoint and exhaustive):
##   share(12.2) + share(12.3) + share(12.4) + share(12.7) + share(12.8) == T
##   where:
##     - share(12.7) == 20 (exact)
##     - GHOST_ATTACK is counted once, in share(12.8)
##     - GUEST_ARRIVAL is a single label counted once, in share(12.2) (guest departure is silent)
##     - SIEGE does NOT exist as a 0.47.05 label and sits in no share
##     - MOUNTAINHOME and SATISFIED_MONARCH carry explicit VERIFY flags and are
##       EXCLUDED from T and every share assertion until verified against a real 0.47.05 install.
##
## Prompt 12.2 implements ONLY the share(12.2) rows in data/init/announcements.txt.
## Colour is fixed per label here (and in CP437.ANNOUNCEMENT_TYPES) and is NEVER parsed
## from data/init/announcements.txt.

const SOURCE_FILE := "data/init/announcements.txt"
const SOURCE_VERSION := "0.47.05"
const SOURCE_HEADER := "Classic Dwarf Fortress 0.47.05 data/init/announcements.txt (unverified rows explicitly flagged VERIFY)"
const EXPECTED_SHARE_12_7 := 20

## Explicitly excluded VERIFY rows (volcanic-wall / Mountainhome exclusion per Prompt 12.2 Req 1).
## Excluded from T and all share assertions until verified against a real 0.47.05 install.
const EXCLUDED_VERIFY_ROWS: Array[Dictionary] = [
	{
		"label_id": "MOUNTAINHOME",
		"owning_prompt": "EXCLUDED_VERIFY",
		"mode": "D",
		"trigger": "Fortress becomes the Mountainhome (VERIFY existence in 0.47.05)",
		"text_pattern": "VERIFY",
		"colour": CP437.LMAGENTA,
		"colour_name": "LMAGENTA",
		"default_routing": "VERIFY",
		"source": "0.47.05 VERIFY (excluded from T and shares)",
		"verify_status": "VERIFY",
		"has_location": false,
		"excluded_from_counts": true,
	},
	{
		"label_id": "SATISFIED_MONARCH",
		"owning_prompt": "EXCLUDED_VERIFY",
		"mode": "D",
		"trigger": "Monarch satisfied / Mountainhome quest (VERIFY existence in 0.47.05)",
		"text_pattern": "VERIFY",
		"colour": CP437.LMAGENTA,
		"colour_name": "LMAGENTA",
		"default_routing": "VERIFY",
		"source": "0.47.05 VERIFY (excluded from T and shares)",
		"verify_status": "VERIFY",
		"has_location": false,
		"excluded_from_counts": true,
	},
	{
		"label_id": "GHOST_RISE",
		"owning_prompt": "EXCLUDED_VERIFY",
		"mode": "D",
		"trigger": "Unburied dwarf rises as a ghost ('...has risen and is haunting the fortress!' existence/text/label/defaults VERIFY)",
		"text_pattern": "<name>, Ghostly <Profession> has risen and is haunting the fortress! (VERIFY)",
		"colour": CP437.LMAGENTA,
		"colour_name": "LMAGENTA",
		"default_routing": "VERIFY",
		"source": "0.47.05 VERIFY (excluded from T and shares until VERIFY resolves)",
		"verify_status": "VERIFY",
		"has_location": true,
		"excluded_from_counts": true,
	},
	{
		"label_id": "GHOST_PUT_TO_REST",
		"owning_prompt": "EXCLUDED_VERIFY",
		"mode": "D",
		"trigger": "Ghost laid to rest by burial/memorial slab ('Urist, Ghostly Cheesemaker has been put to rest.' vs no such label VERIFY)",
		"text_pattern": "<name>, Ghostly <Profession> has been put to rest. (VERIFY)",
		"colour": CP437.LCYAN,
		"colour_name": "LCYAN",
		"default_routing": "VERIFY",
		"source": "0.47.05 VERIFY (excluded from T and shares until VERIFY resolves)",
		"verify_status": "VERIFY",
		"has_location": false,
		"excluded_from_counts": true,
	},
]

## Prompt 12.3 Substitution Rule (every 12.3 citizen template uses "<name>, <Profession> ...").
## Bare-name templates ("<name> is taken by a fey mood!") are rejected.
const PROFESSION_SUBSTITUTION_RULE: Dictionary = {
	"format": "<name>, <Profession> ...",
	"adult_citizen": "Custom profession if set, else highest-skill / assigned profession (e.g. Metalcrafter, Bowyer, Miner).",
	"child_or_baby": "Dwarven Child / Dwarven Baby (VERIFY against 0.47.05).",
	"resident_or_visitor": "Species + role/profession (e.g. Human Spearman, Poet, Mercenary; VERIFY against 0.47.05).",
	"noble_or_monarch": "Noble position title when acting in office, else profession (VERIFY against 0.47.05).",
	"artifact_name_rule": "MADE_ARTIFACT shows the untranslated Dwarven artifact name only (e.g. 'Lonsust Stato'), with NO English translation.",
}

## Classic DF 0.47.05 STRANGE_MOOD variant text templates (all use "<name>, <Profession> ..."; VERIFY).
const STRANGE_MOOD_VARIANTS: Dictionary = {
	"fey": "<name>, <Profession> is taken by a fey mood!",
	"secretive": "<name>, <Profession> withdraws from society...",
	"possessed": "<name>, <Profession> has been possessed!",
	"fell": "<name>, <Profession> is taken by a fell mood!",
	"macabre": "<name>, <Profession> is taken by a macabre mood!",
}

## Classic DF 0.47.05 CITIZEN_DEATH text variants (single CITIZEN_DEATH label; NO separate found-dead label).
const CITIZEN_DEATH_VARIANTS: Dictionary = {
	"found_dead": "<name>, <Profession> has been found dead.",
	"witnessed": "<name>, <Profession> has died. (VERIFY witnessed-death template)",
}

## Siege arrival mechanism record (Prompt 12.2 Req 3):
## There is NO SIEGE label in Classic DF 0.47.05 announcements.txt; never ship a SIEGE identifier.
## The full 16-row siege-variant table is owned by insert 321.7 (cross-referenced here, not duplicated).
const SIEGE_MECHANISM_VERIFY: Dictionary = {
	"canonical_goblin_text": "A vile force of darkness has arrived!",
	"colour": CP437.LRED,
	"colour_name": "LRED",
	"mechanism": "Hardcoded siege arrival popup/announcement (NO SIEGE label in 0.47.05 announcements.txt)",
	"verify_status": "VERIFY",
	"cross_ref": "321.7 (16-row siege variant table: goblin vs human/dwarf/undead/experiments)",
	"default_box_verify": true,
	"default_recenter_verify": false,
}

## Prompt 12.4 Designation, Collapse, Season & Food Warning Safe Defaults (Prompt 12.14 VERIFY Register).
## Each unresolved row's shipped behaviour is gated behind a single named constant greppable by its register ID.
const SAFE_DEFAULT_VRF_12_4_DAMP_STONE: Dictionary = {
	"register_id": "VRF_12_4_DAMP_STONE",
	"label_id": "DIG_CANCEL_DAMP",
	"text": "Digging designation cancelled: damp stone located.",
	"default_routing": "[DIG_CANCEL_DAMP:D_D:P:R]",
	"up_stair_into_damp_stone_warns": false,
}

const SAFE_DEFAULT_VRF_12_4_WARM_STONE: Dictionary = {
	"register_id": "VRF_12_4_WARM_STONE",
	"label_id": "DIG_CANCEL_WARM",
	"text": "Digging designation cancelled: warm stone located.",
	"default_routing": "[DIG_CANCEL_WARM:D_D:P:R]",
}

const SAFE_DEFAULT_VRF_12_4_COLLAPSE_VARIANTS: Dictionary = {
	"register_id": "VRF_12_4_COLLAPSE_VARIANTS",
	"cavern_label": "CAVE_COLLAPSE",
	"cavern_text": "A section of the cavern has collapsed!",
	"surface_label": "SURFACE_COLLAPSE",
	"surface_text": "A section of the surface has collapsed!",
	"default_routing": "[A_D:D_D:P:R:ALERT]",
}

const SAFE_DEFAULT_VRF_12_4_TREE_FALL: Dictionary = {
	"register_id": "VRF_12_4_TREE_FALL",
	"label_id": "TREE_FALL_INJURY",
	"emit_tree_fall_injury": false,
	"note": "Safe default keeps tree-fall injury silent until VRF_12_4_TREE_FALL is discharged from 0.47.05 evidence.",
}

const SAFE_DEFAULT_VRF_12_4_WET_DRY_WORDING: Dictionary = {
	"register_id": "VRF_12_4_WET_DRY_WORDING",
	"wet_label": "SEASON_WET",
	"dry_label": "SEASON_DRY",
	"wet_text": "The wet season has arrived. (VERIFY)",
	"dry_text": "The dry season has arrived. (VERIFY)",
	"default_routing": "[A_D:D_D]",
}

const SAFE_DEFAULT_VRF_12_4_FOOD_WARNING: Dictionary = {
	"register_id": "VRF_12_4_FOOD_WARNING",
	"label_id": "FOOD_WARNING",
	"text": "You are running low on food!",
	"default_routing": "[FOOD_WARNING:A_D:D_D:ALERT]",
	"drink_warning_exists": false,
	"low_min": 5,
	"low_per_dwarf": 2,
	"rearm_min": 10,
	"rearm_per_dwarf": 3,
}

const UP_STAIR_DAMP_STONE_RULE: Dictionary = {
	"register_id": "VRF_12_4_DAMP_STONE",
	"warm_register_id": "VRF_12_4_WARM_STONE",
	"up_stair_into_damp_stone_warns": false,
	"note": "An up-stair designation into damp stone gives NO warning; normal mine/channel cancels once per designation area.",
	"spelling_verify": "Digging designation cancelled: damp stone located. / warm stone located. (canceled vs cancelled, capital D VERIFY vs 0.47.05)",
}

const COLLAPSE_VARIANTS_VERIFY: Dictionary = {
	"register_id": "VRF_12_4_COLLAPSE_VARIANTS",
	"tree_fall_register_id": "VRF_12_4_TREE_FALL",
	"cavern_label": "CAVE_COLLAPSE",
	"cavern_text": "A section of the cavern has collapsed!",
	"surface_label": "SURFACE_COLLAPSE",
	"surface_text": "A section of the surface has collapsed! (VERIFY)",
	"tree_fall_injury": "VERIFY (silence-vs-report stated explicitly as TREE_FALL_INJURY VERIFY row)",
	"stranded_miner": "Silent until thirst (no stranded-miner announcement).",
}

const SEASON_WET_DRY_VERIFY: Dictionary = {
	"register_id": "VRF_12_4_WET_DRY_WORDING",
	"season_four_labels": ["SEASON_SPRING", "SEASON_SUMMER", "SEASON_AUTUMN", "SEASON_WINTER"],
	"season_four_routing": "Display-only (A_D:D_D; NO PAUSE, NO BOX, NO ALERT; defaults VERIFY against 0.47.05)",
	"wet_dry_substitution_rule": "VERIFY against Prompt 52.1 req 5 (which line replaces which in tropical wet/dry biomes).",
	"hemisphere_rule": "No hemisphere flip in 0.47.05 (R5 pinned, 0.40.09): seasons simultaneous in both hemispheres.",
}

const FOOD_WARNING_RULE: Dictionary = {
	"register_id": "VRF_12_4_FOOD_WARNING",
	"label_id": "FOOD_WARNING",
	"default_routing": "[FOOD_WARNING:A_D:D_D:ALERT]",
	"text_lead": "You are running low on food!",
	"drink_warning_exists": false,
	"threshold_formula": "VERIFY (per-dwarf vs absolute; safe default VRF_12_4_FOOD_WARNING low = max(5, pop * 2))",
	"rearm_rule": "Fires once per shortage; does not repeat daily while shortage continues; safe default VRF_12_4_FOOD_WARNING re-arms when food >= max(10, pop * 3).",
	"verify_status": "VERIFY",
}

## Prompt 12.7 Req 2: Exact classic DF 0.47.05 stress-family labels (all counted in share(12.3); no PAUSE/BOX).
const STRESS_FAMILY_LABELS: Array[String] = [
	"STRESSED_CITIZEN",
	"CITIZEN_LOST_TO_STRESS",
	"CITIZEN_TANTRUM",
	"BERSERK_CITIZEN",
	"POSSESSED_TANTRUM",
]

## Prompt 12.7 Req 3: Exact 20 added real classic DF 0.47.05 labels (share(12.7) == 20).
const SHARE_12_7_LABELS: Array[String] = [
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
]

## Prompt 12.7 Req 4: Starvation surface VERIFY table (tied to FOOD_WARNING; cross-ref Prompt 158.1 status-flash table).
const STARVATION_SURFACE_VERIFY: Dictionary = {
	"food_warning_label": "FOOD_WARNING",
	"drink_warning_exists": false,
	"found_dead_vs_witnessed_starved": "VERIFY against 0.47.05 (CITIZEN_DEATH 'has been found dead.' vs DEATH_STARVATION/DEATH_DEHYDRATION '<name>, <Profession> has starved to death!' / 'has died of thirst!')",
	"status_flash_cross_ref": "Prompt 158.1 (flashing Hungry/Thirsty/Starving/Dehydrated glyphs/colours VERIFY; not duplicated here)",
	"eat_drink_job_cancel": "VERIFY against 0.47.05 (eat/drink job-cancel line)",
	"vermin_hunting_announcement": "VERIFY against 0.47.05 (starving dwarf hunting vermin announcement)",
	"verify_status": "VERIFY",
}

## Prompt 12.8 Constants: Combat (C), Unit-State (exact 10), Adventure (A), UCR/UCR_A Recipient Rule, and Combat Sentence Templates.
const SHARE_12_8_COMBAT_COUNT := 32
const SHARE_12_8_UNIT_STATE_COUNT := 10
const SHARE_12_8_ADVENTURE_COUNT := 50

## Exact 10 Unit-State labels in share(12.8) (GHOST_ATTACK counted once inside the 10).
const UNIT_STATE_10_LABELS: Array[String] = [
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
]

## Pinned repeat suppression cooldowns (ticks per unit) for unit-state labels so they never flood every tick.
const UNIT_STATE_COOLDOWN_TICKS: Dictionary = {
	"FALL_OVER": 20,
	"VOMIT": 30,
	"MARTIAL_TRANCE": 100,
	"CAUGHT_IN_FLAMES": 40,
	"CAUGHT_IN_WEB": 30,
	"STAND_UP": 20,
	"REGAIN_CONSCIOUSNESS": 25,
	"PARALYZED": 40,
	"EXHAUSTION": 50,
	"GHOST_ATTACK": 20,
}

## Precise UCR and UCR_A recipient rule (Prompt 12.8 Req 4).
const UCR_RECIPIENT_RULE: Dictionary = {
	"ucr_rule": "Creates a new active engagement report (combat/hunting/sparring) if none is active for any living on-map participant, appends the entry, and lights the matching report flag (C/H/S).",
	"ucr_a_rule": "Appends ONLY to already-active reports matching participants or active engagement; NEVER creates a new report and NEVER lights C/H/S flags.",
	"actor_selection": "Initiating unit receives the report entry if alive and on-map (or on its own fatal/final action).",
	"target_selection": "Target unit receives the report entry if alive and on-map, or on the fatal event that kills it.",
	"witness_selection": "Living, conscious, on-map units within 12 tiles on the same z-level are eligible witnesses for UCR_A active-report inclusion; witnesses never create standalone fortress bottom-line alerts for distant wild-animal fights.",
	"dead_recipient": "A dead unit receives only the fatal event that killed it; subsequent UCR events never create new reports for already-dead units.",
	"off_map_recipient": "Off-map units are excluded from report creation and report inclusion.",
	"adventurer_recipient": "In adventure mode, the adventurer receives A_D display lines directly and UCR/UCR_A entries when actor, target, or witness.",
	"fortress_visibility_vs_report": "Fortress bottom-line display is controlled strictly by D_D (or fortress citizen-under-attack alert rule), decoupled from UCR/UCR_A report inclusion. Sparring and distant wild-animal fights route to reports (UCR/UCR_A) with NO D_D so they never spam fortress bottom announcement lines.",
	"verify_status": "VERIFY",
}

## Adventure interrupt/paging rules (cross-ref inserts 425.16, 428.8, 429.8; VERIFY).
const ADVENTURE_PAGING_RULES: Dictionary = {
	"wait_keys": ". (one turn) and , (wait/rest) advance adventure clock and trigger DAWN_BREAKS (06:00), NOON (12:00), NIGHTFALL (20:00) without fortress calendar announcements.",
	"paging_key": "Space advances paged adventure announcements when multiple lines queue in one turn (VERIFY).",
	"log_key": "a opens the adventure announcements log.",
	"cross_ref": "425.16, 428.8, 429.8",
	"verify_status": "VERIFY",
}

## Required 8 verbatim combat verb templates (Prompt 12.8 Req 1; cross-ref 316.5, 316.6, 316.9).
const REQUIRED_VERBATIM_COMBAT_TEMPLATES: Array[String] = [
	"You slash",
	"You miss",
	"You block",
	"You dodge",
	"You give in to pain",
	"You are no longer able to stand",
	"You have been knocked unconscious",
	"You regain consciousness",
]

## Bidirectional 1-to-1 Combat Sentence Template <-> Label mapping (Prompt 12.8 Req 1; cross-ref 316.5, 316.6, 316.9).
## Every COMBAT_* label in share(12.8) and share(12.4) maps to at least one sentence template here,
## and every combat sentence template maps to exactly one valid label.
const COMBAT_SENTENCE_TEMPLATES: Array[Dictionary] = [
	# --- share(12.8) C=32 COMBAT_* labels ---
	{"label_id": "COMBAT_STRIKE_SLASH", "template": "You slash <defender> in the <part> with your <weapon>!", "third_person": "<attacker> slashes <defender> in the <part> with <weapon>!", "verify": "VERBATIM_LEAD"},
	{"label_id": "COMBAT_STRIKE_BLUNT", "template": "<attacker> strikes <defender> in the <part> with <weapon>! (VERIFY)", "third_person": "<attacker> bashes <defender> in the <part>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_STRIKE_PIERCE", "template": "<attacker> stabs <defender> in the <part> with <weapon>! (VERIFY)", "third_person": "<attacker> pierces <defender> in the <part>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_STRIKE_PROJECTILE", "template": "The <projectile> strikes <defender> in the <part>! (VERIFY)", "third_person": "The <projectile> hits <defender>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_STRIKE_LASH", "template": "<attacker> lashes <defender> in the <part> with <weapon>! (VERIFY)", "third_person": "<attacker> whips <defender> in the <part>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_STRIKE_BITE", "template": "<attacker> bites <defender> in the <part>! (VERIFY)", "third_person": "<attacker> latches onto <defender>'s <part>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_STRIKE_SCRATCH", "template": "<attacker> scratches <defender> in the <part>! (VERIFY)", "third_person": "<attacker> rakes <defender>'s <part>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_CATCH_ATTACK", "template": "<defender> catches <attacker>'s <part> with <grab_part>! (VERIFY)", "third_person": "<defender> catches the attack! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_GRAB", "template": "<attacker> grabs <defender> by the <part>! (VERIFY)", "third_person": "<attacker> seizes <defender>'s <part>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_RELEASE_LATCH", "template": "<attacker> releases the latch on <defender>'s <part>. (VERIFY)", "third_person": "<attacker> lets go of the bite. (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_RELEASE_HOLD", "template": "<attacker> releases the hold on <defender>'s <part>. (VERIFY)", "third_person": "<attacker> lets go of the hold. (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_RELEASE_GRIP", "template": "<attacker> releases the grip on <defender>'s <part>. (VERIFY)", "third_person": "<attacker> lets go of <defender>. (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_STRUGGLE", "template": "<defender> struggles in vain! (VERIFY)", "third_person": "<defender> struggles against the grip! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_GOUGE", "template": "<attacker> gouges <defender>'s <part>! (VERIFY)", "third_person": "<attacker> gouges <defender>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_PINCH", "template": "<attacker> pinches <defender>'s <part>! (VERIFY)", "third_person": "<attacker> pinches <defender>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_STRANGLE_HOLD", "template": "<attacker> strangles <defender>'s <part>! (VERIFY)", "third_person": "<attacker> chokes <defender>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_ADJUST_GRIP", "template": "<attacker> adjusts grip on <defender>'s <part>. (VERIFY)", "third_person": "<attacker> shifts grip. (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_BREAK_GRIP", "template": "<defender> breaks <attacker>'s grip! (VERIFY)", "third_person": "<defender> breaks free! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_BREATH_ATTACK", "template": "<attacker> breathes <substance>! (VERIFY)", "third_person": "<attacker> unleashes a breath attack! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_SPIT_ATTACK", "template": "<attacker> spits a glob of <substance>! (VERIFY)", "third_person": "<attacker> spits at <defender>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WEB_ATTACK", "template": "<attacker> shoots out thick strands of webbing! (VERIFY)", "third_person": "<attacker> sprays webs! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_KNOCKED_BACK", "template": "<defender> is knocked back! (VERIFY)", "third_person": "<defender> is sent flying! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_PAIN_GIVE_IN", "template": "You give in to pain.", "third_person": "<unit> gives in to pain.", "verify": "VERBATIM_LEAD"},
	{"label_id": "COMBAT_UNABLE_TO_STAND", "template": "You are no longer able to stand.", "third_person": "<unit> can no longer stand.", "verify": "VERBATIM_LEAD"},
	{"label_id": "COMBAT_KNOCKED_UNCONSCIOUS", "template": "You have been knocked unconscious!", "third_person": "<unit> has been knocked unconscious!", "verify": "VERBATIM_LEAD"},
	{"label_id": "COMBAT_CHARGE_COLLISION", "template": "<attacker> collides with <defender>! (VERIFY)", "third_person": "<attacker> slams into <defender>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_STUNNED", "template": "<unit> is stunned! (VERIFY)", "third_person": "<unit> reels in a daze! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WINDED", "template": "<unit> is winded! (VERIFY)", "third_person": "<unit> gasps for air! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_YIELD", "template": "<unit> yields! (VERIFY)", "third_person": "<unit> surrenders! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_FLEE", "template": "<unit> flees in terror! (VERIFY)", "third_person": "<unit> turns and flees! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_LODGED_WEAPON", "template": "The <weapon> has lodged firmly in the wound! (VERIFY)", "third_person": "The <weapon> sticks in the wound! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_COLLIDE_TERRAIN", "template": "<unit> slams into an obstacle! (VERIFY)", "third_person": "<unit> crashes into the wall! (VERIFY)", "verify": "VERIFY"},
	# --- share(12.4) 23 COMBAT_* labels ---
	{"label_id": "COMBAT_STRIKE_DETAILS", "template": "<attacker> strikes <defender> in the <part>, bruising the muscle! (VERIFY)", "third_person": "Wound detail line (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_COUNTERSTRIKE", "template": "<defender> counterstrikes <attacker>! (VERIFY)", "third_person": "<defender> strikes back! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_OBSTRUCTED_SHOT", "template": "The <projectile> strikes an obstacle! (VERIFY)", "third_person": "Shot obstructed! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_LOCK", "template": "<attacker> locks <defender>'s <part>! (VERIFY)", "third_person": "<attacker> bends <defender>'s joint! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_CHOKEHOLD", "template": "<attacker> places <defender> in a chokehold! (VERIFY)", "third_person": "<attacker> chokes <defender>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_TAKEDOWN", "template": "<attacker> takes <defender> down! (VERIFY)", "third_person": "<attacker> slams <defender> to the ground! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WRESTLE_THROW", "template": "<attacker> throws <defender>! (VERIFY)", "third_person": "<attacker> hurls <defender>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_DODGE", "template": "You dodge the attack!", "third_person": "<defender> jumps away from <attacker>!", "verify": "VERBATIM_LEAD"},
	{"label_id": "COMBAT_PARRY", "template": "<defender> parries the attack with <weapon>! (VERIFY)", "third_person": "<defender> parries <attacker>! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_BLOCK", "template": "You block the attack with your <shield>!", "third_person": "<defender> blocks <attacker> with <shield>!", "verify": "VERBATIM_LEAD"},
	{"label_id": "COMBAT_DEFLECT", "template": "The attack glances away off <defender>'s <armor>! (VERIFY)", "third_person": "Attack deflected! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_MISS", "template": "You miss <defender>!", "third_person": "<attacker> misses <defender>!", "verify": "VERBATIM_LEAD"},
	{"label_id": "COMBAT_SEVERED_PART", "template": "The severed part sails off in an arc! (VERIFY)", "third_person": "<defender>'s <part> is severed! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_BLEEDING", "template": "An artery has been opened by the attack! (VERIFY)", "third_person": "<defender> is bleeding! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_UNCONSCIOUS", "template": "<unit> falls unconscious! (VERIFY)", "third_person": "<unit> loses consciousness! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_FIRE_IGNITE", "template": "<unit> catches fire! (VERIFY)", "third_person": "<unit> bursts into flames! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_TRAP_TRIGGERED", "template": "<unit> triggers a trap! (VERIFY)", "third_person": "A trap has been triggered! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_CAGE_TRAPPED", "template": "<unit> is caught in a cage trap! (VERIFY)", "third_person": "Unit cage-trapped! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_SPIKE_TRAP", "template": "<unit> is impaled on an upright spear! (VERIFY)", "third_person": "Spike trap hit! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_WEAPON_TRAP", "template": "<unit> is struck by a weapon trap! (VERIFY)", "third_person": "Weapon trap hit! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_STONE_FALL_TRAP", "template": "<unit> is struck by a falling stone trap! (VERIFY)", "third_person": "Stone-fall trap hit! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_DROWNING", "template": "<unit> is drowning! (VERIFY)", "third_person": "<unit> struggles for air underwater! (VERIFY)", "verify": "VERIFY"},
	{"label_id": "COMBAT_MAGMA_SUBMERGED", "template": "<unit> is submerged in magma! (VERIFY)", "third_person": "<unit> burns in magma! (VERIFY)", "verify": "VERIFY"},
	# --- Unit-state verbatim wake template ---
	{"label_id": "REGAIN_CONSCIOUSNESS", "template": "You regain consciousness.", "third_person": "<unit> regains consciousness.", "verify": "VERBATIM_LEAD"},
]

## Helper to build a compact catalogue row (all 8 required columns populated plus repeat_rule, family, report_destination, fortress_visibility).
static func _r(
	label_id: String,
	owning_prompt: String,
	mode: String,
	trigger: String,
	text_pattern: String,
	colour: int,
	default_routing: String,
	source: String = "0.47.05 announcements.txt (VERIFY)",
	verify_status: String = "VERIFY",
	has_location: bool = true,
	cross_ref: String = "",
	repeat_rule: String = "",
	family: String = "",
	report_destination: String = "none",
	fortress_visibility: String = ""
) -> Dictionary:
	var fvis: String = fortress_visibility
	if fvis.is_empty():
		if mode.strip_edges().to_upper() == "A":
			fvis = "never"
		elif default_routing.find(":D_D") != -1:
			fvis = "fortress_and_report" if (default_routing.find(":UCR") != -1) else "fortress_bottom_and_log"
		elif default_routing.find(":UCR") != -1:
			fvis = "report_only"
		else:
			fvis = "none"
	return {
		"label_id": label_id,
		"owning_prompt": owning_prompt,
		"mode": mode,
		"trigger": trigger,
		"text_pattern": text_pattern,
		"colour": colour,
		"colour_name": CP437.slot_name(colour),
		"default_routing": default_routing,
		"source": source,
		"verify_status": verify_status,
		"has_location": has_location,
		"cross_ref": cross_ref,
		"repeat_rule": repeat_rule,
		"family": family,
		"report_destination": report_destination,
		"fortress_visibility": fvis,
	}


static var _rows_cache: Array[Dictionary] = []
static var _rows_by_id: Dictionary = {}


## Builds and caches the complete pinned Classic DF 0.47.05 announcement table.
## Columns on every row:
##   label_id, owning_prompt, mode, trigger, text_pattern, colour, default_routing, source
##   (plus colour_name, verify_status, has_location, cross_ref).
static func get_table() -> Array[Dictionary]:
	if not _rows_cache.is_empty():
		return _rows_cache

	var rows: Array[Dictionary] = []

	# =========================================================================
	# SHARE (12.2): ARRIVALS, THREATS, AND DISCOVERIES (59 rows)
	# Implemented as data in data/init/announcements.txt by Prompt 12.2.
	# =========================================================================

	# --- 12.2 Arrivals: Migrants (single owner: AnnouncementFamilies, Prompt 12.12) ---
	rows.append(_r(
		"D_MIGRANTS_ARRIVAL", "12.2", "D",
		"Seasonal migrant wave arrives at map edge",
		AnnouncementFamilies.get_exact_text_pattern("D_MIGRANTS_ARRIVAL"),
		AnnouncementFamilies.get_color_slot("D_MIGRANTS_ARRIVAL", CP437.LGREEN), "[D_MIGRANTS_ARRIVAL:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (canonical text; wiki lead [D_MIGRANTS_ARRIVAL:A_D:D_D] VERIFY)", "VERIFY", true, "12.12"
	))
	rows.append(_r(
		"MIGRANTS_ARRIVAL_DANGER", "12.2", "D",
		"Migrant wave arrives despite active danger/siege",
		AnnouncementFamilies.get_exact_text_pattern("D_MIGRANT_ARRIVAL_DANGER"),
		AnnouncementFamilies.get_color_slot("D_MIGRANT_ARRIVAL_DANGER", CP437.LGREEN), "[MIGRANTS_ARRIVAL_DANGER:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (single owner: AnnouncementFamilies; VERIFY)", "VERIFY", true, "12.12"
	))
	rows.append(_r(
		"NO_MIGRANTS", "12.2", "D",
		"Migration window passes with zero migrants attracted",
		AnnouncementFamilies.get_exact_text_pattern("D_NO_MIGRANT_ARRIVAL"),
		AnnouncementFamilies.get_color_slot("D_NO_MIGRANT_ARRIVAL", CP437.LGRAY), "[NO_MIGRANTS:D_D]",
		"0.47.05 announcements.txt (canonical text; wiki lead [D_NO_MIGRANT_ARRIVAL:A_D:D_D] VERIFY)", "VERIFY", false, "12.12"
	))
	rows.append(_r(
		"MIGRANTS_DISCOURAGED", "12.2", "D",
		"Fortress danger/conditions discourage migrants",
		AnnouncementFamilies.get_exact_text_pattern("D_MIGRANT_ARRIVAL_DISCOURAGED"),
		AnnouncementFamilies.get_color_slot("D_MIGRANT_ARRIVAL_DISCOURAGED", CP437.YELLOW), "[MIGRANTS_DISCOURAGED:D_D]",
		"0.47.05 announcements.txt (wiki lead [D_MIGRANT_ARRIVAL_DISCOURAGED:A_D:D_D] VERIFY)", "VERIFY", false, "12.12"
	))

	# --- 12.2 Arrivals: Caravans & Merchants (single owner: AnnouncementFamilies, Prompt 12.12) ---
	rows.append(_r(
		"CARAVAN_ARRIVAL", "12.2", "D",
		"Trading caravan from a civilisation arrives at map edge",
		AnnouncementFamilies.get_exact_text_pattern("CARAVAN_ARRIVAL"),
		AnnouncementFamilies.get_color_slot("CARAVAN_ARRIVAL", CP437.YELLOW), "[CARAVAN_ARRIVAL:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (single owner: AnnouncementFamilies; VERIFY)", "VERIFY", true, "12.12"
	))
	rows.append(_r(
		"FIRST_CARAVAN_ARRIVAL", "12.2", "D",
		"First caravan arrives at a newly founded fortress",
		"A caravan from <civ> has arrived. Build a trade depot to trade with them.",
		CP437.YELLOW, "[FIRST_CARAVAN_ARRIVAL:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true, "12.12"
	))
	rows.append(_r(
		"MERCHANT_UNLOAD", "12.2", "D",
		"Caravan merchants reach trade depot and begin unloading",
		AnnouncementFamilies.get_exact_text_pattern("MERCHANTS_UNLOADING"),
		AnnouncementFamilies.get_color_slot("MERCHANTS_UNLOADING", CP437.YELLOW), "[MERCHANT_UNLOAD:D_D]",
		"0.47.05 announcements.txt (single owner: AnnouncementFamilies; VERIFY)", "VERIFY", true, "12.12"
	))
	rows.append(_r(
		"MERCHANT_NEED_DEPOT", "12.2", "D",
		"Caravan arrives with no trade depot built",
		AnnouncementFamilies.get_exact_text_pattern("NEED_DEPOT"),
		AnnouncementFamilies.get_color_slot("NEED_DEPOT", CP437.YELLOW), "[MERCHANT_NEED_DEPOT:D_D:P:ALERT]",
		"0.47.05 announcements.txt (single owner: AnnouncementFamilies; VERIFY)", "VERIFY", false, "12.12"
	))
	rows.append(_r(
		"MERCHANT_WAGONS_BYPASSED", "12.2", "D",
		"Merchant wagons cannot find a 3-tile-wide path to trade depot",
		AnnouncementFamilies.get_exact_text_pattern("WAGONS_BYPASSED"),
		AnnouncementFamilies.get_color_slot("WAGONS_BYPASSED", CP437.YELLOW), "[MERCHANT_WAGONS_BYPASSED:D_D:P:ALERT]",
		"0.47.05 announcements.txt (single owner: AnnouncementFamilies; VERIFY)", "VERIFY", false, "12.12"
	))
	rows.append(_r(
		"MERCHANT_LEAVING_SOON", "12.2", "D",
		"Caravan prepares to pack up and depart",
		AnnouncementFamilies.get_exact_text_pattern("CARAVAN_LEAVING_SOON"),
		AnnouncementFamilies.get_color_slot("CARAVAN_LEAVING_SOON", CP437.YELLOW), "[MERCHANT_LEAVING_SOON:D_D]",
		"0.47.05 announcements.txt (single owner: AnnouncementFamilies; VERIFY)", "VERIFY", true, "12.12"
	))
	rows.append(_r(
		"MERCHANT_DEPARTED", "12.2", "D",
		"Caravan merchants depart across map edge",
		AnnouncementFamilies.get_exact_text_pattern("CARAVAN_EMBARKED"),
		AnnouncementFamilies.get_color_slot("CARAVAN_EMBARKED", CP437.YELLOW), "[MERCHANT_DEPARTED:D_D]",
		"0.47.05 announcements.txt (single owner: AnnouncementFamilies; VERIFY)", "VERIFY", true, "12.12"
	))

	# --- 12.2 Arrivals: Liaisons & Diplomats ---
	rows.append(_r(
		"LIAISON_ARRIVAL", "12.2", "D",
		"Civilisation liaison arrives at map edge",
		"A liaison from <civ> has arrived.",
		CP437.LCYAN, "[LIAISON_ARRIVAL:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"LIAISON_DEPARTED", "12.2", "D",
		"Civilisation liaison departs across map edge",
		"The liaison from <civ> has departed.",
		CP437.LCYAN, "[LIAISON_DEPARTED:D_D]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"DIPLOMAT_ARRIVAL", "12.2", "D",
		"Foreign diplomat arrives at map edge",
		"A diplomat from <civ> has arrived.",
		CP437.LCYAN, "[DIPLOMAT_ARRIVAL:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"DIPLOMAT_DEPARTED", "12.2", "D",
		"Foreign diplomat departs across map edge",
		"The diplomat from <civ> has departed.",
		CP437.LCYAN, "[DIPLOMAT_DEPARTED:D_D]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"TRADE_DIPLOMAT_ARRIVAL", "12.2", "D",
		"Trade diplomat arrives at map edge",
		"A trade diplomat from <civ> has arrived.",
		CP437.LCYAN, "[TRADE_DIPLOMAT_ARRIVAL:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"TRADE_DIPLOMAT_DEPARTED", "12.2", "D",
		"Trade diplomat departs across map edge",
		"The trade diplomat from <civ> has departed.",
		CP437.LCYAN, "[TRADE_DIPLOMAT_DEPARTED:D_D]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))

	# --- 12.2 Arrivals: Nobles & Monarch (MOUNTAINHOME/SATISFIED_MONARCH excluded per Req 1) ---
	rows.append(_r(
		"MONARCH_ARRIVAL", "12.2", "D",
		"Monarch arrives at fortress",
		"The monarch <name> has arrived! (VERIFY)",
		CP437.LMAGENTA, "[MONARCH_ARRIVAL:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (VERIFY text & routing)", "VERIFY", true
	))
	rows.append(_r(
		"MONARCH_ARRIVAL_HASTY", "12.2", "D",
		"Hasty monarch arrives fleeing homeland fall",
		"The monarch <name> has arrived hastily! (VERIFY)",
		CP437.LMAGENTA, "[MONARCH_ARRIVAL_HASTY:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (VERIFY text & routing)", "VERIFY", true
	))
	rows.append(_r(
		"NOBLE_ARRIVAL", "12.2", "D",
		"Appointed noble arrives at fortress",
		"A noble, <name>, has arrived. (VERIFY)",
		CP437.YELLOW, "[NOBLE_ARRIVAL:D_D:BOX:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))

	# --- 12.2 Arrivals: Guest (single label; guest departure is SILENT) ---
	rows.append(_r(
		"GUEST_ARRIVAL", "12.2", "D",
		"Visitor/performer/scholar/mercenary guest arrives at map edge (departure is silent)",
		"<name>, <Profession> is visiting.",
		CP437.LCYAN, "[GUEST_ARRIVAL:D_D:ALERT]",
		"0.47.05 announcements.txt (single label per Prompt 12.7; routing VERIFY)", "VERIFY", true
	))

	# --- 12.2 Arrivals: Embark & Season Boundary ---
	rows.append(_r(
		"EMBARK_ARRIVAL", "12.2", "D",
		"Expedition embarks at site (VERIFY existence, exact wording, initial a-log state)",
		"Strike the earth!",
		CP437.WHITE, "[EMBARK_ARRIVAL:D_D]",
		"0.47.05 VERIFY (classic beat; not baked 15 Granite)", "VERIFY", false
	))
	rows.append(_r(
		"SEASON_CHANGE", "12.2", "D",
		"Calendar crosses Spring/Summer/Autumn/Winter season boundary",
		"<Season> has arrived.",
		CP437.WHITE, "[SEASON_CHANGE:D_D]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", false
	))

	# --- 12.2 Threats: Ambush Family ---
	rows.append(_r(
		"AMBUSH_THIEF", "12.2", "A/D",
		"Skulking thief discovered on map",
		"Thief! Protect the hoard from skulking filth!",
		CP437.LRED, "[AMBUSH_THIEF:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (canonical text; routing VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_SNATCHER", "12.2", "A/D",
		"Child snatcher discovered on map",
		"Snatcher! Protect the children!",
		CP437.LRED, "[AMBUSH_SNATCHER:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (canonical text; routing VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_MISCHIEVOUS", "12.2", "A/D",
		"Gremlin discovered on map",
		"A gremlin! Drive it away!",
		CP437.LRED, "[AMBUSH_MISCHIEVOUS:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (canonical text; routing VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_AMBUSHER", "12.2", "A/D",
		"Hostile ambush party revealed on map",
		"Ambush! Curse them!",
		CP437.LRED, "[AMBUSH_AMBUSHER:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_AMBUSHER_NATURE", "12.2", "A/D",
		"Natural predator ambusher revealed",
		"An ambush! Drive them out!",
		CP437.LRED, "[AMBUSH_AMBUSHER_NATURE:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_THIEF_SUPPORT", "12.2", "A/D",
		"Thief support party revealed",
		"Thief! Protect the hoard from skulking filth!",
		CP437.LRED, "[AMBUSH_THIEF_SUPPORT:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_THIEF_SUPPORT_SKULKING", "12.2", "A/D",
		"Skulking thief support revealed",
		"Thief! Protect the hoard from skulking filth!",
		CP437.LRED, "[AMBUSH_THIEF_SUPPORT_SKULKING:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_THIEF_SUPPORT_NATURE", "12.2", "A/D",
		"Nature thief support revealed",
		"Thief! Protect the hoard from skulking filth!",
		CP437.LRED, "[AMBUSH_THIEF_SUPPORT_NATURE:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_SNATCHER_SUPPORT", "12.2", "A/D",
		"Snatcher support party revealed",
		"Snatcher! Protect the children!",
		CP437.LRED, "[AMBUSH_SNATCHER_SUPPORT:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_DEFENDER", "12.2", "A/D",
		"Hidden defender ambush revealed",
		"An ambush of defenders has been revealed! (VERIFY)",
		CP437.LRED, "[AMBUSH_DEFENDER:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_RESIDENT", "12.2", "A/D",
		"Hidden site resident revealed",
		"A hidden resident has been revealed! (VERIFY)",
		CP437.LRED, "[AMBUSH_RESIDENT:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_OTHER", "12.2", "A/D",
		"Other hidden ambusher revealed",
		"An ambush has been discovered! (VERIFY)",
		CP437.LRED, "[AMBUSH_OTHER:A_D:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_INJURED", "12.2", "A/D",
		"Injured hidden creature revealed",
		"An injured ambusher has been revealed! (VERIFY)",
		CP437.LRED, "[AMBUSH_INJURED:A_D:D_D:P:R]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_INCAPACITATED", "12.2", "A/D",
		"Incapacitated hidden creature revealed",
		"An incapacitated ambusher has been revealed! (VERIFY)",
		CP437.LRED, "[AMBUSH_INCAPACITATED:A_D:D_D:P:R]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"CARAVAN_AMBUSH", "12.2", "D",
		"Trading caravan ambushed by hostiles",
		"The caravan has been ambushed! (VERIFY)",
		CP437.LRED, "[CARAVAN_AMBUSH:D_D:P:R:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"THIEF_ESCAPED", "12.2", "D",
		"Thief escapes off map edge with stolen item",
		"A thief has escaped with <item>! (VERIFY)",
		CP437.LRED, "[THIEF_ESCAPED:D_D:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"SNATCHER_ESCAPED", "12.2", "D",
		"Snatcher escapes off map edge with abducted child",
		"A snatcher has escaped with <name>! (VERIFY)",
		CP437.LRED, "[SNATCHER_ESCAPED:D_D:P:ALERT]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"AMBUSH_DEFEATED", "12.2", "D",
		"Ambush force defeated or driven off",
		"The ambush has been defeated. (VERIFY)",
		CP437.LGREEN, "[AMBUSH_DEFEATED:D_D]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", false
	))

	# --- 12.2 Threats: Beasts, Megabeasts, Titans, Werebeasts, Undead ---
	rows.append(_r(
		"MEGABEAST_ARRIVAL", "12.2", "A/D",
		"Forgotten Beast or Megabeast arrives at cavern/map edge (even if sealed and unseen)",
		"The Forgotten Beast <name> has come! <description> <beware>",
		CP437.LRED, "[MEGABEAST_ARRIVAL:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (wiki-lead [MEGABEAST_ARRIVAL:A_D:D_D:BOX], no RECENTER; VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"BEAST_ATTACK", "12.2", "A/D",
		"Semi-megabeast or named beast arrives at map edge",
		"<name> has come! <description>",
		CP437.LRED, "[BEAST_ATTACK:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"TITAN_ARRIVAL", "12.2", "A/D",
		"Titan arrives at map edge",
		"The Titan <name> has come! <description>",
		CP437.LRED, "[TITAN_ARRIVAL:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"WEREBEAST_ARRIVAL", "12.2", "A/D",
		"Werebeast arrives at map edge",
		"The <werebeast> <name> has come! <description> Now you will know why you fear the night.",
		CP437.LRED, "[WEREBEAST_ARRIVAL:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"UNDEAD_ATTACK", "12.2", "A/D",
		"Necromancer siege or undead rising event",
		"The dead walk. Hide while you still can!",
		CP437.LMAGENTA, "[UNDEAD_ATTACK:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (canonical text; routing VERIFY)", "VERIFY", true
	))

	# --- 12.2 Discoveries & World Events ---
	rows.append(_r(
		"FEATURE_DISCOVERY", "12.2", "A/D",
		"Dwarf breaches subterranean cavern (respects Prompt 6.8 revealed state)",
		"You have discovered an expansive cavern deep underground.",
		CP437.LCYAN, "[FEATURE_DISCOVERY:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (wiki-lead [FEATURE_DISCOVERY:A_D:D_D:BOX], no RECENTER; VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"STRUCK_MAGMA", "12.2", "A/D",
		"Dwarf breaches magma sea or magma pipe (respects Prompt 6.8 revealed state)",
		"You have discovered a sea of magma deep underground.",
		CP437.LRED, "[STRUCK_MAGMA:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"FEATURE_DISCOVERY_UNDERGROUND_RIVER", "12.2", "D",
		"Dwarf breaches underground river",
		"You have discovered an underground river.",
		CP437.LBLUE, "[FEATURE_DISCOVERY_UNDERGROUND_RIVER:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"FEATURE_DISCOVERY_UNDERGROUND_POOL", "12.2", "D",
		"Dwarf breaches underground pool",
		"You have discovered an underground pool.",
		CP437.LBLUE, "[FEATURE_DISCOVERY_UNDERGROUND_POOL:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"FEATURE_DISCOVERY_CHASM", "12.2", "D",
		"Dwarf breaches subterranean chasm",
		"You have discovered a deep chasm.",
		CP437.LGRAY, "[FEATURE_DISCOVERY_CHASM:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"STRUCK_MINERAL", "12.2", "D",
		"Mining event strikes an ore/mineral tile (e.g. hematite)",
		"You have struck <material>!",
		CP437.YELLOW, "[STRUCK_MINERAL:D_D:ALERT]",
		"0.47.05 announcements.txt (canonical template; routing VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"STRUCK_ECONOMIC_STONE", "12.2", "D",
		"Mining event strikes an economic stone (coal, flux, etc.)",
		"You have struck <material>!",
		CP437.YELLOW, "[STRUCK_ECONOMIC_STONE:D_D]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"STRUCK_DEEP_METAL", "12.2", "A/D",
		"Mining event strikes raw adamantine (repeat scope per-tile/spire/fortress VERIFY)",
		"Raw adamantine! Praise the miners!",
		CP437.LCYAN, "[STRUCK_DEEP_METAL:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (wiki-lead [STRUCK_DEEP_METAL:A_D:D_D:BOX]; VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"STRUCK_GEM", "12.2", "D",
		"Mining event strikes a rough gem cluster",
		"You have struck <material>!",
		CP437.LGREEN, "[STRUCK_GEM:D_D]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"ERA_CHANGE", "12.2", "A/D",
		"World transitions to a new historical age (cross-ref insert 12.11 BOX machine)",
		"The Age of <era> has begun.",
		CP437.WHITE, "[ERA_CHANGE:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY text & routing)", "VERIFY", false, "12.11"
	))
	rows.append(_r(
		"UNDERWORLD_BREACH", "12.2", "A/D",
		"Endgame underworld / clown event breached (respects Prompt 6.8 revealed state)",
		"Horrifying screams come from the darkness below!",
		CP437.LMAGENTA, "[UNDERWORLD_BREACH:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"DIG_CANCEL_HFS", "12.2", "A/D",
		"Mining breaches underworld spire into hidden fun stuff",
		"You have breached the underworld! (VERIFY)",
		CP437.LMAGENTA, "[DIG_CANCEL_HFS:A_D:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", true
	))
	rows.append(_r(
		"MONARCH_STATUS_CHANGE", "12.2", "D",
		"Civilisation monarch status changes (succession/elevation)",
		"<name> has become the monarch of <civ>. (VERIFY)",
		CP437.LMAGENTA, "[MONARCH_STATUS_CHANGE:D_D:BOX]",
		"0.47.05 announcements.txt (VERIFY)", "VERIFY", false
	))

	# =========================================================================
	# SHARE (12.3): CITIZEN LIFE, DEATH, STRESS AND SOCIETY (82 rows)
	# Implemented as data in data/init/announcements.txt by Prompt 12.3.
	# Every citizen template uses "<name>, <Profession> ...".
	# Includes the 5 corrected 12.7 stress/death/missing labels under their
	# corrected names (no PAUSE/BOX defaults on any of the 5).
	# =========================================================================
	var share_12_3_defs: Array[Array] = [
		# --- 12.3.1 Births, Growth & Society (24 rows) ---
		["BIRTH_CITIZEN", "D", "Citizen gives birth (names mother and child/species)", "<name>, <Profession> has given birth to a <species>.", CP437.LGREEN, "[BIRTH_CITIZEN:D_D:ALERT]"],
		["BIRTH_ANIMAL", "D", "Tame animal gives birth", "<name> has given birth to <count> <species>.", CP437.GREEN, "[BIRTH_ANIMAL:D_D]"],
		["BIRTH_WILD", "D", "Wild animal gives birth", "A wild <species> has given birth.", CP437.GREEN, "[BIRTH_WILD:D_D]"],
		["BABY_GROWN_TO_CHILD", "D", "Baby grows into a child", "<name>, <Profession> has grown to become a Dwarven Child.", CP437.LGREEN, "[BABY_GROWN_TO_CHILD:D_D]"],
		["CHILD_GROWN_TO_ADULT", "D", "Child grows into an adult", "<name>, <Profession> has grown to become a Peasant.", CP437.LGREEN, "[CHILD_GROWN_TO_ADULT:D_D]"],
		["DWARF_MARRIED", "D", "Two citizens marry", "<name>, <Profession> and <spouse>, <SpouseProfession> have married!", CP437.LGREEN, "[DWARF_MARRIED:D_D]"],
		["PROFESSION_CHANGED", "D", "Citizen changes profession (actual transition only)", "<name>, <OldProfession> has become a <NewProfession>.", CP437.LCYAN, "[PROFESSION_CHANGED:D_D]"],
		["CITIZEN_BECOMES_SOLDIER", "D", "Citizen enters military service", "<name>, <Profession> has become a <MilitaryProfession>.", CP437.WHITE, "[CITIZEN_BECOMES_SOLDIER:D_D]"],
		["SOLDIER_BECOMES_CITIZEN", "D", "Soldier returns to civilian life", "<name>, <MilitaryProfession> has returned to civilian life as a <Profession>.", CP437.WHITE, "[SOLDIER_BECOMES_CITIZEN:D_D]"],
		["NEW_CITIZEN", "D", "Resident or visitor becomes a fortress citizen", "<name>, <Profession> has become a citizen of <fortress>.", CP437.LGREEN, "[NEW_CITIZEN:D_D]"],
		["SKILL_GAINED_LEGENDARY", "D", "Unit reaches Legendary skill", "<name>, <Profession> has become a Legendary <skill>!", CP437.LMAGENTA, "[SKILL_GAINED_LEGENDARY:D_D]"],
		["MAYOR_ELECTED", "D", "Mayor elected (single owner: AnnouncementFamilies 12.12; VERIFY)", AnnouncementFamilies.get_exact_text_pattern("MAYOR_ELECTED"), AnnouncementFamilies.get_color_slot("MAYOR_ELECTED", CP437.YELLOW), "[MAYOR_ELECTED:D_D:ALERT]"],
		["EXPEDITION_LEADER_REPLACED", "D", "Expedition leader replaced (cross-ref 12.12; VERIFY)", "<name>, <Profession> has replaced the expedition leader.", CP437.YELLOW, "[EXPEDITION_LEADER_REPLACED:D_D]"],
		["FORT_POSITION_SUCCESSION", "D", "Succession to fortress noble position", "<name>, <Profession> has succeeded to the position of <position>.", CP437.YELLOW, "[FORT_POSITION_SUCCESSION:D_D:BOX]"],
		["MONARCH_SUCCESSION", "D", "Succession to civilisation monarch position", "<name>, <Profession> has become the monarch of <civ>!", CP437.LMAGENTA, "[MONARCH_SUCCESSION:D_D:BOX]"],
		["NOBLE_APPOINTED", "D", "Noble position appointed", "<name>, <Profession> has been appointed <position>.", CP437.YELLOW, "[NOBLE_APPOINTED:D_D]"],
		["AGREEMENT_CONCLUDED", "D", "Site or diplomatic agreement concluded (VERIFY)", "An agreement has been concluded with <name>, <Profession>. (VERIFY)", CP437.YELLOW, "[AGREEMENT_CONCLUDED:D_D]"],
		["PETITION_RECEIVED", "D", "Visitor submits petition", "<name>, <Profession> has submitted a petition: <petition>.", CP437.YELLOW, "[PETITION_RECEIVED:D_D:ALERT]"],
		["PETITION_IGNORED", "D", "Submitted petition ignored or expired", "A petition from <name>, <Profession> has been ignored.", CP437.LGRAY, "[PETITION_IGNORED:D_D]"],
		["RUMOUR_ARRIVED", "D", "Visitor or caravan brings outside rumour", "<name>, <Profession> brings word from afar: <rumour>.", CP437.LCYAN, "[RUMOUR_ARRIVED:D_D]"],
		["PARTY_STARTED", "D", "Citizen throws a party", "<name>, <Profession> is throwing a party!", CP437.LGREEN, "[PARTY_STARTED:D_D]"],
		["SCHOLAR_DISCOVERY", "D", "Scholar makes a discovery", "<name>, <Profession> has made a discovery in <topic>!", CP437.LCYAN, "[SCHOLAR_DISCOVERY:D_D]"],

		# --- 12.3.2 Pets & Animal Training (8 rows) ---
		["PET_ADOPTED", "D", "Citizen adopts a pet", "<name>, <Profession> has adopted <pet>.", CP437.LGREEN, "[PET_ADOPTED:D_D]"],
		["PET_LOST", "D", "Citizen loses a pet", "<name>, <Profession> has lost a pet: <pet>.", CP437.YELLOW, "[PET_LOST:D_D]"],
		["PET_DEATH", "D", "Owned pet found dead", "<pet>, owned by <name>, <Profession>, has been found dead.", CP437.RED, "[PET_DEATH:D_D]"],
		["PET_MISSING", "D", "Owned pet missing for a week", "<pet>, owned by <name>, <Profession>, has been missing for a week.", CP437.YELLOW, "[PET_MISSING:D_D]"],
		["PET_STARVED", "D", "Grazing pet or livestock starves to death", "<pet> has starved to death!", CP437.LRED, "[PET_STARVED:D_D]"],
		["ANIMAL_TRAINED", "D", "Trainer trains a wild or tame animal", "<name>, <Profession> has trained <animal>.", CP437.LGREEN, "[ANIMAL_TRAINED:D_D]"],
		["TRAINING_KNOWLEDGE_GAINED", "D", "Fortress gains animal training knowledge for species", "<name>, <Profession> has gained training knowledge of <species>.", CP437.LCYAN, "[TRAINING_KNOWLEDGE_GAINED:D_D]"],
		["ANIMAL_REVERTED_WILD", "D", "Trained animal reverts to wild state", "<animal> has reverted to a wild state!", CP437.YELLOW, "[ANIMAL_REVERTED_WILD:D_D]"],

		# --- 12.3.3 Strange Moods, Artifacts & Masterpieces (21 rows) ---
		["STRANGE_MOOD", "A/D", "Step 1: Dwarf enters strange mood (fey/secretive/possessed/fell/macabre; no pause/recenter)", "<name>, <Profession> is taken by a fey mood!", CP437.LMAGENTA, "[STRANGE_MOOD:A_D:D_D]"],
		["MOOD_BUILDING_CLAIMED", "A/D", "Step 2: Moody dwarf claims workshop (no pause/recenter)", "<name>, <Profession> has claimed a <building>.", CP437.LCYAN, "[MOOD_BUILDING_CLAIMED:A_D:D_D]"],
		["ARTIFACT_BEGUN", "A/D", "Step 3: Moody dwarf begins mysterious construction (no pause/recenter)", "<name>, <Profession> has begun a mysterious construction!", CP437.LCYAN, "[ARTIFACT_BEGUN:A_D:D_D]"],
		["MADE_ARTIFACT", "A/D", "Step 4: Moody dwarf creates artifact (untranslated artifact name; BOX pauses)", "<name>, <Profession> has created <artifact>, a <material> <item>!", CP437.LMAGENTA, "[MADE_ARTIFACT:A_D:D_D:BOX]"],
		["NAMED_ARTIFACT", "D", "Artifact receives a name", "<name>, <Profession> has named <artifact>.", CP437.LMAGENTA, "[NAMED_ARTIFACT:D_D]"],
		["ITEM_ATTACHMENT", "D", "Unit grows attached to an item", "<name>, <Profession> has grown attached to <item>.", CP437.LCYAN, "[ITEM_ATTACHMENT:D_D]"],
		["NAMED_ITEM", "D", "Unit names a favoured item", "<name>, <Profession> has named <item> <item_name>!", CP437.LCYAN, "[NAMED_ITEM:D_D]"],
		["MOOD_FAIL_BERSERK", "A/D", "Mood fails into berserk outcome (VERIFY)", "<name>, <Profession> has gone berserk!", CP437.LRED, "[MOOD_FAIL_BERSERK:A_D:D_D]"],
		["MOOD_FAIL_STARK_RAVING_MAD", "A/D", "Mood fails into stark raving mad outcome (VERIFY)", "<name>, <Profession> has gone stark raving mad!", CP437.LMAGENTA, "[MOOD_FAIL_STARK_RAVING_MAD:A_D:D_D]"],
		["MOOD_FAIL_MELANCHOLY", "A/D", "Mood fails into melancholy outcome (VERIFY)", "<name>, <Profession> has been stricken by melancholy!", CP437.LBLUE, "[MOOD_FAIL_MELANCHOLY:A_D:D_D]"],
		["MASTERPIECE_CRAFTED", "D", "Masterwork item crafted", "<name>, <Profession> has created a masterpiece <item>!", CP437.LCYAN, "[MASTERPIECE_CRAFTED:D_D]"],
		["MASTERPIECE_COOKED", "D", "Masterwork meal prepared", "<name>, <Profession> has prepared a masterpiece meal!", CP437.LCYAN, "[MASTERPIECE_COOKED:D_D]"],
		["MASTERPIECE_DYED", "D", "Masterwork dyeing completed", "<name>, <Profession> has dyed a masterpiece!", CP437.LCYAN, "[MASTERPIECE_DYED:D_D]"],
		["MASTERPIECE_ENGRAVED", "D", "Masterwork engraving created", "<name>, <Profession> has engraved a masterpiece!", CP437.LCYAN, "[MASTERPIECE_ENGRAVED:D_D]"],
		["MASTERPIECE_IMPROVED", "D", "Masterwork item improved", "<name>, <Profession> has improved a masterpiece <item>!", CP437.LCYAN, "[MASTERPIECE_IMPROVED:D_D]"],
		["MASTERPIECE_ADDED_ITEM", "D", "Masterwork decoration/encrusting added", "<name>, <Profession> has encrusted a masterpiece with <material>!", CP437.LCYAN, "[MASTERPIECE_ADDED_ITEM:D_D]"],
		["MASTERPIECE_ARCH_DESIGN", "D", "Masterwork architecture designed", "<name>, <Profession> has designed a masterpiece <building>!", CP437.LCYAN, "[MASTERPIECE_ARCH_DESIGN:D_D]"],
		["MASTERPIECE_ARCH_CONSTRUCT", "D", "Masterwork building constructed", "<name>, <Profession> has constructed a masterpiece <building>!", CP437.LCYAN, "[MASTERPIECE_ARCH_CONSTRUCT:D_D]"],
		["MASTERPIECE_DEFACED", "D", "Masterwork item damaged or defaced", "A masterpiece <item> created by <name>, <Profession> has been defaced!", CP437.YELLOW, "[MASTERPIECE_DEFACED:D_D]"],
		["MASTERPIECE_LOST", "D", "Masterwork item destroyed or stolen", "A masterpiece <item> created by <name>, <Profession> has been lost!", CP437.LRED, "[MASTERPIECE_LOST:D_D]"],
		["BOOK_WRITTEN", "D", "Scholar writes book or scroll", "<name>, <Profession> has written <title>.", CP437.LCYAN, "[BOOK_WRITTEN:D_D]"],

		# --- 12.3.4 Mandates & Demands (single owner: AnnouncementFamilies 12.12) (8 rows) ---
		["NEW_MANDATE", "D", "Noble imposes production mandate (single owner: AnnouncementFamilies 12.12; VERIFY)", AnnouncementFamilies.get_exact_text_pattern("MANDATE_IMPOSED"), AnnouncementFamilies.get_color_slot("MANDATE_IMPOSED", CP437.YELLOW), "[NEW_MANDATE:D_D:ALERT]"],
		["MANDATE_MATERIAL", "D", "Noble imposes material mandate (cross-ref 12.12; VERIFY)", "<name>, <Profession> has mandated the use of <material> in <item>.", CP437.YELLOW, "[MANDATE_MATERIAL:D_D:ALERT]"],
		["MANDATE_ENDED", "D", "Mandate satisfied or expired (single owner: AnnouncementFamilies 12.12; VERIFY)", AnnouncementFamilies.get_exact_text_pattern("MANDATE_ENDED"), AnnouncementFamilies.get_color_slot("MANDATE_ENDED", CP437.LGRAY), "[MANDATE_ENDED:D_D]"],
		["MANDATE_VIOLATED", "D", "Mandate violated (cross-ref 12.12; VERIFY)", "The mandate of <name>, <Profession> for <item> has been violated!", CP437.LRED, "[MANDATE_VIOLATED:D_D:ALERT]"],
		["EXPORT_BAN", "D", "Noble imposes export ban (single owner: AnnouncementFamilies 12.12; VERIFY)", AnnouncementFamilies.get_exact_text_pattern("EXPORT_BAN"), AnnouncementFamilies.get_color_slot("EXPORT_BAN", CP437.YELLOW), "[EXPORT_BAN:D_D:ALERT]"],
		["EXPORT_BAN_ENDED", "D", "Export ban ended (cross-ref 12.12; VERIFY)", "The export ban of <name>, <Profession> on <item> has ended.", CP437.LGRAY, "[EXPORT_BAN_ENDED:D_D]"],
		["DEMAND_MADE", "D", "Noble makes a demand (single owner: AnnouncementFamilies 12.12; VERIFY)", AnnouncementFamilies.get_exact_text_pattern("DEMAND_MADE"), AnnouncementFamilies.get_color_slot("DEMAND_MADE", CP437.YELLOW), "[DEMAND_MADE:D_D:ALERT]"],
		["DEMAND_FORGOTTEN", "D", "Noble forgets or expires a demand (single owner: AnnouncementFamilies 12.12; VERIFY)", AnnouncementFamilies.get_exact_text_pattern("DEMAND_FORGOTTEN"), AnnouncementFamilies.get_color_slot("DEMAND_FORGOTTEN", CP437.LGRAY), "[DEMAND_FORGOTTEN:D_D]"],

		# --- 12.3.5 Death, Missing, Kidnapping & Crime Witnessed (11 rows) ---
		["CITIZEN_DEATH", "A/D", "Citizen corpse discovered or death witnessed (NO separate found-dead label; no PAUSE/BOX)", "<name>, <Profession> has been found dead.", CP437.LRED, "[CITIZEN_DEATH:A_D:D_D:UCR_A:ALERT]"],
		["CITIZEN_MISSING", "A/D", "Citizen unaccounted for exact 1 classic week (no PAUSE/BOX)", "<name>, <Profession> has been missing for a week.", CP437.YELLOW, "[CITIZEN_MISSING:A_D:D_D:UCR_A:ALERT]"],
		["ANIMAL_DEATH", "D", "Tame non-pet animal dies", "<animal> has been found dead.", CP437.RED, "[ANIMAL_DEATH:D_D]"],
		["CITIZEN_SNATCHED", "D", "Child snatched by snatcher", "<name>, <Profession> has been snatched!", CP437.LRED, "[CITIZEN_SNATCHED:D_D:P:R:ALERT]"],
		["CITIZEN_ABDUCTED", "D", "Citizen taken/abducted", "<name>, <Profession> has been taken!", CP437.LRED, "[CITIZEN_ABDUCTED:D_D:P:R:ALERT]"],
		["CRIME_WITNESSED", "D", "Citizen witnesses a crime", "<name>, <Profession> has witnessed a crime!", CP437.YELLOW, "[CRIME_WITNESSED:D_D:ALERT]"],
		["CRIME_WITNESSED_HANDOFF", "D", "Citizen witnesses a suspicious handoff", "<name>, <Profession> has witnessed a suspicious handoff!", CP437.YELLOW, "[CRIME_WITNESSED_HANDOFF:D_D:ALERT]"],
		["CRIME_WITNESSED_STOLEN", "D", "Citizen witnesses theft of property", "<name>, <Profession> has witnessed the theft of <item>!", CP437.YELLOW, "[CRIME_WITNESSED_STOLEN:D_D:ALERT]"],
		["CRIME_WITNESSED_MOVED", "D", "Citizen notices moved property", "<name>, <Profession> has noticed <item> was moved!", CP437.YELLOW, "[CRIME_WITNESSED_MOVED:D_D]"],
		["CRIME_MISSING_PROPERTY", "D", "Citizen reports missing property", "<name>, <Profession> has reported <item> missing!", CP437.YELLOW, "[CRIME_MISSING_PROPERTY:D_D:ALERT]"],
		["TAVERN_BRAWL", "D", "Citizen starts a tavern brawl", "<name>, <Profession> has started a brawl!", CP437.YELLOW, "[TAVERN_BRAWL:D_D]"],

		# --- 12.3.6 Stress & Breakdown (12 rows; NO PAUSE/BOX on any; exact 12.7 stress family) ---
		["STRESSED_CITIZEN", "A/D", "Citizen enters high-stress state (once per episode; no PAUSE/BOX; VERIFY)", "<name>, <Profession> is stressed! (VERIFY)", CP437.YELLOW, "[STRESSED_CITIZEN:A_D:D_D]"],
		["CITIZEN_TANTRUM", "A/D", "Citizen enters tantrum state (once per episode; no PAUSE/BOX)", "<name>, <Profession> is throwing a tantrum!", CP437.LRED, "[CITIZEN_TANTRUM:A_D:D_D]"],
		["BERSERK_CITIZEN", "A/D", "Citizen goes berserk (once per episode; distinct from POSSESSED_TANTRUM; no PAUSE/BOX)", "<name>, <Profession> has gone berserk!", CP437.LRED, "[BERSERK_CITIZEN:A_D:D_D]"],
		["CITIZEN_LOST_TO_STRESS", "A/D", "Citizen lost to stress breakdown (once per episode; no PAUSE/BOX)", "<name>, <Profession> has been lost to stress!", CP437.LMAGENTA, "[CITIZEN_LOST_TO_STRESS:A_D:D_D]"],
		["POSSESSED_TANTRUM", "A/D", "Possessed citizen throws a possessed tantrum (once per episode; distinct from BERSERK_CITIZEN; no PAUSE/BOX; VERIFY)", "<name>, <Profession> has thrown a possessed tantrum! (VERIFY)", CP437.LMAGENTA, "[POSSESSED_TANTRUM:A_D:D_D]"],
		["CITIZEN_OBLIVIOUS", "A/D", "Citizen stumbles around obliviously (once on entry; no PAUSE/BOX)", "<name>, <Profession> is stumbling around obliviously!", CP437.LBLUE, "[CITIZEN_OBLIVIOUS:A_D:D_D]"],
		["CITIZEN_STARK_RAVING_MAD", "A/D", "Citizen goes stark raving mad (once on entry; no PAUSE/BOX)", "<name>, <Profession> has gone stark raving mad!", CP437.LMAGENTA, "[CITIZEN_STARK_RAVING_MAD:A_D:D_D]"],
		["CITIZEN_MELANCHOLY", "A/D", "Citizen stricken by melancholy (once on entry; no PAUSE/BOX)", "<name>, <Profession> has been stricken by melancholy!", CP437.LBLUE, "[CITIZEN_MELANCHOLY:A_D:D_D]"],
		["CITIZEN_DEPRESSED", "A/D", "Citizen falls into depression (once on entry; no PAUSE/BOX)", "<name>, <Profession> has become depressed.", CP437.LBLUE, "[CITIZEN_DEPRESSED:A_D:D_D]"],
		["CITIZEN_CATATONIC", "A/D", "Citizen becomes catatonic (once on entry; no PAUSE/BOX)", "<name>, <Profession> has become catatonic!", CP437.LBLUE, "[CITIZEN_CATATONIC:A_D:D_D]"],
		["CITIZEN_ENRAGED", "A/D", "Citizen becomes enraged (once on entry; no PAUSE/BOX)", "<name>, <Profession> has become enraged!", CP437.LRED, "[CITIZEN_ENRAGED:A_D:D_D]"],
		["PERFORMANCE_STARTED", "D", "Citizen or visitor begins a performance", "<name>, <Profession> has begun a performance.", CP437.LCYAN, "[PERFORMANCE_STARTED:D_D]"],
	]
	for d in share_12_3_defs:
		rows.append(_r(str(d[0]), "12.3", str(d[1]), str(d[2]), str(d[3]), int(d[4]), str(d[5])))

	# =========================================================================
	# SHARE (12.4): JOBS, BUILDINGS, WEATHER, SEASONS, COLLAPSE, TRAPS & ACTIVITIES (85 rows)
	# Implemented as data in data/init/announcements.txt by Prompt 12.4.
	# =========================================================================
	var share_12_4_defs: Array[Array] = [
		# --- 12.4.1 Designation, Building & Work Order Events (12 rows) ---
		["DIG_CANCEL_DAMP", "D", "Digging cancelled: damp stone located (once per designation area; up-stair gives no warning)", "Digging designation cancelled: damp stone located.", CP437.LCYAN, "[DIG_CANCEL_DAMP:D_D:P:R]"],
		["DIG_CANCEL_WARM", "D", "Digging cancelled: warm stone located (once per designation area)", "Digging designation cancelled: warm stone located.", CP437.LRED, "[DIG_CANCEL_WARM:D_D:P:R]"],
		["UNABLE_TO_COMPLETE_BUILDING", "D", "Construction or furniture placement cannot finish", "Unable to complete building.", CP437.YELLOW, "[UNABLE_TO_COMPLETE_BUILDING:D_D]"],
		["CONSTRUCTION_SUSPENDED", "D", "Construction suspended when blocked (resumes silently when unblocked)", "<name>, <Profession> has suspended construction of <building>.", CP437.YELLOW, "[CONSTRUCTION_SUSPENDED:D_D]"],
		["MECHANISM_LINK_SUSPENDED", "D", "Mechanism linkage suspended when blocked (resumes silently when unblocked)", "<name>, <Profession> has suspended linking <building>.", CP437.YELLOW, "[MECHANISM_LINK_SUSPENDED:D_D]"],
		["POWER_LOST_JOB_REMOVED", "D", "Jobs queued at a building that loses power are removed", "Jobs at <building> have been removed due to lack of power.", CP437.YELLOW, "[POWER_LOST_JOB_REMOVED:D_D]"],
		["WORK_ORDER_COMPLETE", "D", "Manager work order completed (fires once when last job finishes)", "Work order <order> has been completed.", CP437.LGREEN, "[WORK_ORDER_COMPLETE:D_D]"],
		["JOB_CANCEL_GENERIC", "D", "Generic job cancellation (cross-ref Prompt 12.5 cancellation matrix)", "<name>, <Profession> cancels <job>: <reason>.", CP437.YELLOW, "[JOB_CANCEL_GENERIC:D_D]"],
		["BUILDING_DECONSTRUCTED", "D", "Building deconstructed", "<building> has been deconstructed.", CP437.LGRAY, "[BUILDING_DECONSTRUCTED:D_D]"],
		["WELL_DRY", "D", "Well dries up", "<building> has run dry!", CP437.YELLOW, "[WELL_DRY:D_D]"],
		["WELL_FROZEN", "D", "Well freezes", "<building> has frozen!", CP437.LCYAN, "[WELL_FROZEN:D_D]"],
		["MAGMA_DEFLECTED", "D", "Obsidian cast from water and magma", "Magma and water have cast obsidian.", CP437.LRED, "[MAGMA_DEFLECTED:D_D]"],

		# --- 12.4.2 Destruction, Collapse & Engravings (7 rows) ---
		["BUILDING_DESTROYED", "D", "Building destroyed or toppled by building destroyer/hazard", "<building> has been destroyed!", CP437.LRED, "[BUILDING_DESTROYED:D_D:P:R]"],
		["GHOST_TOPPLE", "D", "Ghost topples furniture or building (names ghost's action, never an invader)", "The ghost of <ghost> has toppled <building>!", CP437.LMAGENTA, "[GHOST_TOPPLE:D_D]"],
		["CAVE_COLLAPSE", "A/D", "Cavern section collapses (once when tiles fall; never for ordinary digging/channeling)", "A section of the cavern has collapsed!", CP437.LRED, "[CAVE_COLLAPSE:A_D:D_D:P:R:ALERT]"],
		["SURFACE_COLLAPSE", "A/D", "Surface section collapses (collapse variant; dust/pause/recenter routing VERIFY)", "A section of the surface has collapsed!", CP437.LRED, "[SURFACE_COLLAPSE:A_D:D_D:P:R:ALERT]"],
		["ENGRAVING_MELTED", "D", "Engraving melted by magma (masterwork also triggers creator grief)", "An engraving on <tile> has been melted by magma!", CP437.LRED, "[ENGRAVING_MELTED:D_D]"],
		["ENGRAVING_DEFACED", "D", "Engraving defaced (masterwork also triggers creator grief)", "An engraving on <tile> has been defaced!", CP437.YELLOW, "[ENGRAVING_DEFACED:D_D]"],
		["TREE_FALL_INJURY", "D", "Tree-fall injury silence-vs-report (VERIFY row; stranded miner stays silent until thirst)", "VERIFY", CP437.YELLOW, "[TREE_FALL_INJURY:D_D]"],

		# --- 12.4.3 Traps, Vermin & Gremlins (10 rows) ---
		["ANIMAL_TRAP_CATCH", "D", "Animal trap catches a vermin/creature", "A <vermin> has been caught in an animal trap.", CP437.LGREEN, "[ANIMAL_TRAP_CATCH:D_D]"],
		["ANIMAL_TRAP_ROBBED", "D", "Animal trap robbed of its bait or catch", "An animal trap has been robbed of its <contents>!", CP437.YELLOW, "[ANIMAL_TRAP_ROBBED:D_D]"],
		["VERMIN_CAGE_ESCAPE", "D", "Vermin escapes from a cage", "A <vermin> has escaped from its cage!", CP437.YELLOW, "[VERMIN_CAGE_ESCAPE:D_D]"],
		["VERMIN_TRAP_ESCAPE", "D", "Vermin escapes from an animal trap", "A <vermin> has escaped from an animal trap!", CP437.YELLOW, "[VERMIN_TRAP_ESCAPE:D_D]"],
		["VERMIN_BITE", "D", "Vermin bites a dwarf", "<name>, <Profession> has been bitten by a <vermin>!", CP437.LRED, "[VERMIN_BITE:D_D]"],
		["VERMIN_DISTURBED", "D", "Dwarf disturbs vermin", "<name>, <Profession> has disturbed a <vermin>!", CP437.YELLOW, "[VERMIN_DISTURBED:D_D]"],
		["GREMLIN_LEVER", "D", "Gremlin pulls a lever (real gremlin act only, never timed)", "A gremlin has pulled <lever>!", CP437.LMAGENTA, "[GREMLIN_LEVER:D_D:P:R:ALERT]"],
		["GREMLIN_PRESSURE_PLATE", "D", "Gremlin triggers a pressure plate (real gremlin act only, never timed)", "A gremlin has triggered <plate>!", CP437.LMAGENTA, "[GREMLIN_PRESSURE_PLATE:D_D:P:R:ALERT]"],
		["GREMLIN_CAGE", "D", "Gremlin opens a cage (real gremlin act only, never timed)", "A gremlin has opened <cage>!", CP437.LMAGENTA, "[GREMLIN_CAGE:D_D:P:R:ALERT]"],
		["GREMLIN_RESTRAINT", "D", "Gremlin undoes a chain or restraint (real gremlin act only, never timed)", "A gremlin has undone <restraint>!", CP437.LMAGENTA, "[GREMLIN_RESTRAINT:D_D:P:R:ALERT]"],

		# --- 12.4.4 Weather (5 rows; once per state change; respects biome & WEATHER config) ---
		["WEATHER_BECOMES_RAIN", "A/D", "Rain begins (state transition to rain; exact trigger VERIFY)", "It has started raining.", CP437.LBLUE, "[WEATHER_BECOMES_RAIN:A_D:D_D]"],
		["WEATHER_BECOMES_SNOW", "A/D", "Snow storm begins (state transition to snow; exact trigger VERIFY)", "A snow storm has come.", CP437.WHITE, "[WEATHER_BECOMES_SNOW:A_D:D_D]"],
		["WEATHER_BECOMES_CLEAR", "A/D", "Weather clears (state transition to clear; exact trigger VERIFY)", "The weather has cleared.", CP437.WHITE, "[WEATHER_BECOMES_CLEAR:A_D:D_D]"],
		["WEATHER_STRANGE_RAIN", "A/D", "Strange rain begins in evil biome (distinct from ordinary rain; VERIFY)", "Strange <material> rain has started falling!", CP437.LMAGENTA, "[WEATHER_STRANGE_RAIN:A_D:D_D:P]"],
		["WEATHER_EVIL_CLOUD", "A/D", "Evil cloud or fog rolls in (distinct from ordinary weather; VERIFY)", "A sinister <cloud_type> has rolled in!", CP437.LMAGENTA, "[WEATHER_EVIL_CLOUD:A_D:D_D:P]"],

		# --- 12.4.5 Seasons & Wet/Dry Cycles (6 rows; display-only NO PAUSE/BOX/ALERT; hemisphere-aware) ---
		["SEASON_SPRING", "A/D", "Spring begins (display-only; no hemisphere flip, R5 pinned)", "Spring has arrived!", CP437.LGREEN, "[SEASON_SPRING:A_D:D_D]"],
		["SEASON_SUMMER", "A/D", "Summer begins (display-only; no hemisphere flip, R5 pinned)", "It is now summer.", CP437.YELLOW, "[SEASON_SUMMER:A_D:D_D]"],
		["SEASON_AUTUMN", "A/D", "Autumn begins (display-only; no hemisphere flip, R5 pinned)", "Autumn has come.", CP437.BROWN, "[SEASON_AUTUMN:A_D:D_D]"],
		["SEASON_WINTER", "A/D", "Winter begins (display-only; no hemisphere flip, R5 pinned)", "Winter is here.", CP437.LCYAN, "[SEASON_WINTER:A_D:D_D]"],
		["SEASON_WET", "A/D", "Tropical wet season begins (wording & substitution VERIFY vs Prompt 52.1 req 5)", "The wet season has arrived. (VERIFY)", CP437.LBLUE, "[SEASON_WET:A_D:D_D]"],
		["SEASON_DRY", "A/D", "Tropical dry season begins (wording & substitution VERIFY vs Prompt 52.1 req 5)", "The dry season has arrived. (VERIFY)", CP437.YELLOW, "[SEASON_DRY:A_D:D_D]"],

		# --- 12.4.6 Food Warning, Starvation/Dehydration, Research & Activities (8 rows; NO drink warning) ---
		["FOOD_WARNING", "A/D", "Low food warning (once per shortage; re-arms on recovery; NO drink warning exists; threshold VERIFY)", "You are running low on food!", CP437.LRED, "[FOOD_WARNING:A_D:D_D:ALERT]"],
		["DEATH_STARVATION", "D", "Citizen starves to death (tied to FOOD_WARNING; VERIFY)", "<name>, <Profession> has starved to death!", CP437.LRED, "[DEATH_STARVATION:D_D:P:R:ALERT]"],
		["DEATH_DEHYDRATION", "D", "Citizen dies of thirst (tied to FOOD_WARNING; VERIFY)", "<name>, <Profession> has died of thirst!", CP437.LRED, "[DEATH_DEHYDRATION:D_D:P:R:ALERT]"],
		["RESEARCH_BREAKTHROUGH", "D", "Scholar achieves research breakthrough at library (VERIFY)", "<name>, <Profession> has made a breakthrough in <topic>!", CP437.LCYAN, "[RESEARCH_BREAKTHROUGH:D_D]"],
		["ACTIVITY_PERFORMANCE_BEGIN", "D", "Performance begins (real activity only; VERIFY)", "<name>, <Profession> has begun performing <performance>.", CP437.LCYAN, "[ACTIVITY_PERFORMANCE_BEGIN:D_D]"],
		["ACTIVITY_PERFORMANCE_END", "D", "Performance ends (real activity only; VERIFY)", "<name>, <Profession> has finished performing <performance>.", CP437.LGRAY, "[ACTIVITY_PERFORMANCE_END:D_D]"],
		["ACTIVITY_APPRENTICESHIP", "D", "Apprenticeship begins (real activity only; VERIFY)", "<name>, <Profession> has become an apprentice to <master>, <MasterProfession>.", CP437.LGREEN, "[ACTIVITY_APPRENTICESHIP:D_D]"],
		["ACTIVITY_COMPOSITION", "D", "Composition created (real activity only; VERIFY)", "<name>, <Profession> has composed <title>, a <form>!", CP437.LCYAN, "[ACTIVITY_COMPOSITION:D_D]"],

		# --- 12.4.7 Combat, Traps, Hazards, Hunting, Sparring, Medical & Justice (37 rows) ---
		["COMBAT_STRIKE_DETAILS", "A/D", "Detailed combat strike", "VERIFY", CP437.RED, "[COMBAT_STRIKE_DETAILS:A_D:UCR]"],
		["COMBAT_COUNTERSTRIKE", "A/D", "Combat counterstrike", "VERIFY", CP437.RED, "[COMBAT_COUNTERSTRIKE:A_D:UCR]"],
		["COMBAT_OBSTRUCTED_SHOT", "A/D", "Projectile obstructed", "VERIFY", CP437.LGRAY, "[COMBAT_OBSTRUCTED_SHOT:A_D:UCR]"],
		["COMBAT_WRESTLE_LOCK", "A/D", "Wrestle joint lock", "VERIFY", CP437.RED, "[COMBAT_WRESTLE_LOCK:A_D:UCR]"],
		["COMBAT_WRESTLE_CHOKEHOLD", "A/D", "Wrestle chokehold", "VERIFY", CP437.RED, "[COMBAT_WRESTLE_CHOKEHOLD:A_D:UCR]"],
		["COMBAT_WRESTLE_TAKEDOWN", "A/D", "Wrestle takedown", "VERIFY", CP437.RED, "[COMBAT_WRESTLE_TAKEDOWN:A_D:UCR]"],
		["COMBAT_WRESTLE_THROW", "A/D", "Wrestle throw", "VERIFY", CP437.RED, "[COMBAT_WRESTLE_THROW:A_D:UCR]"],
		["COMBAT_DODGE", "A/D", "Attack dodged", "You dodge the attack!", CP437.LGRAY, "[COMBAT_DODGE:A_D:UCR]"],
		["COMBAT_PARRY", "A/D", "Attack parried", "VERIFY", CP437.LGRAY, "[COMBAT_PARRY:A_D:UCR]"],
		["COMBAT_BLOCK", "A/D", "Attack blocked with shield", "You block the attack with your <shield>!", CP437.LGRAY, "[COMBAT_BLOCK:A_D:UCR]"],
		["COMBAT_DEFLECT", "A/D", "Attack deflected by armor", "VERIFY", CP437.LGRAY, "[COMBAT_DEFLECT:A_D:UCR]"],
		["COMBAT_MISS", "A/D", "Attack missed", "You miss <defender>!", CP437.LGRAY, "[COMBAT_MISS:A_D:UCR]"],
		["COMBAT_SEVERED_PART", "A/D", "Body part severed in combat", "VERIFY", CP437.LRED, "[COMBAT_SEVERED_PART:A_D:UCR]"],
		["COMBAT_BLEEDING", "A/D", "Combat bleeding detail", "VERIFY", CP437.RED, "[COMBAT_BLEEDING:A_D:UCR_A]"],
		["COMBAT_UNCONSCIOUS", "A/D", "Unit knocked unconscious", "VERIFY", CP437.LRED, "[COMBAT_UNCONSCIOUS:A_D:UCR_A]"],
		["COMBAT_FIRE_IGNITE", "A/D", "Unit catches fire", "VERIFY", CP437.LRED, "[COMBAT_FIRE_IGNITE:A_D:D_D:UCR]"],
		["COMBAT_TRAP_TRIGGERED", "A/D", "Unit triggers trap", "VERIFY", CP437.YELLOW, "[COMBAT_TRAP_TRIGGERED:A_D:D_D:UCR]"],
		["COMBAT_CAGE_TRAPPED", "D", "Unit caught in cage trap", "VERIFY", CP437.LGREEN, "[COMBAT_CAGE_TRAPPED:D_D]"],
		["COMBAT_SPIKE_TRAP", "D", "Unit impaled on upright spear/spike", "VERIFY", CP437.LRED, "[COMBAT_SPIKE_TRAP:D_D:UCR]"],
		["COMBAT_WEAPON_TRAP", "D", "Unit struck by weapon trap", "VERIFY", CP437.LRED, "[COMBAT_WEAPON_TRAP:D_D:UCR]"],
		["COMBAT_STONE_FALL_TRAP", "D", "Unit struck by stone-fall trap", "VERIFY", CP437.YELLOW, "[COMBAT_STONE_FALL_TRAP:D_D:UCR]"],
		["COMBAT_DROWNING", "A/D", "Unit drowning", "VERIFY", CP437.LBLUE, "[COMBAT_DROWNING:A_D:D_D:UCR]"],
		["COMBAT_MAGMA_SUBMERGED", "A/D", "Unit submerged in magma", "VERIFY", CP437.LRED, "[COMBAT_MAGMA_SUBMERGED:A_D:D_D:UCR]"],
		["ENEMY_DEATH", "A/D", "Hostile unit slain", "VERIFY", CP437.RED, "[ENEMY_DEATH:A_D:UCR]"],
		["REGULAR_DEATH", "A/D", "Unit dies in combat", "VERIFY", CP437.LRED, "[REGULAR_DEATH:A_D:UCR]"],
		["DEATH_OLD_AGE", "D", "Unit dies of old age", "<name>, <Profession> has died of old age.", CP437.LGRAY, "[DEATH_OLD_AGE:D_D]"],
		["DEATH_BLEEDING", "A/D", "Unit bleeds to death", "<name>, <Profession> has bled to death.", CP437.LRED, "[DEATH_BLEEDING:A_D:D_D:UCR]"],
		["DEATH_SUFFOCATION", "A/D", "Unit suffocates", "<name>, <Profession> has suffocated.", CP437.LRED, "[DEATH_SUFFOCATION:A_D:D_D:UCR]"],
		["DEATH_CRUSHED", "D", "Unit crushed by bridge/cave-in", "<name>, <Profession> has been crushed!", CP437.LRED, "[DEATH_CRUSHED:D_D:P:R:ALERT]"],
		["DEATH_DROWNED", "D", "Unit drowned", "<name>, <Profession> has drowned!", CP437.LBLUE, "[DEATH_DROWNED:D_D:P:R:ALERT]"],
		["DEATH_MAGMA", "D", "Unit melted in magma", "<name>, <Profession> has burned to death!", CP437.LRED, "[DEATH_MAGMA:D_D:P:R:ALERT]"],
		["HUNTING_KILL", "D", "Hunter slays prey", "VERIFY", CP437.LGREEN, "[HUNTING_KILL:D_D:UCR]"],
		["HUNTING_SHOT", "D", "Hunter fires at prey", "VERIFY", CP437.LGREEN, "[HUNTING_SHOT:D_D:UCR]"],
		["SPARRING_STRIKE", "A/D", "Soldier spars (routes to S report; NO D_D bottom-line spam)", "VERIFY", CP437.LCYAN, "[SPARRING_STRIKE:A_D:UCR]"],
		["SPARRING_DODGE", "A/D", "Soldier dodges in sparring (routes to active S report; NO D_D bottom-line spam)", "VERIFY", CP437.LCYAN, "[SPARRING_DODGE:A_D:UCR_A]"],
		["DIAGNOSIS_COMPLETE", "D", "Doctor completes diagnosis", "VERIFY", CP437.WHITE, "[DIAGNOSIS_COMPLETE:D_D]"],
		["CRIME_CONVICTED", "D", "Suspect convicted of crime", "VERIFY", CP437.YELLOW, "[CRIME_CONVICTED:D_D:ALERT]"],
	]
	for d in share_12_4_defs:
		rows.append(_r(str(d[0]), "12.4", str(d[1]), str(d[2]), str(d[3]), int(d[4]), str(d[5])))

	# =========================================================================
	# SHARE (12.7): EXACTLY 20 ADDED LABELS (20 rows)
	# Owned by Prompt 12.7 (implemented as data in data/init/announcements.txt;
	# share(12.7) == 20 exact; LAND_GAINS_STATUS & LAND_ELEVATED_STATUS separate;
	# CANNOT_CHOP_TREE & CANNOT_CONSTRUCT separate; no placeholder text).
	# =========================================================================
	var share_12_7_defs: Array[Array] = [
		["REACHED_PEAK", "D", "Fortress reaches a population/wealth peak milestone (VERIFY trigger & text against 0.47.05)", "<fortress> has reached a new peak! (VERIFY)", CP437.YELLOW, "[REACHED_PEAK:D_D]", false, "once per milestone"],
		["QUOTA_FILLED", "D", "Trade export or production quota filled (VERIFY trigger & text against 0.47.05)", "<name>, <Profession> has filled a quota for <item>. (VERIFY)", CP437.LGREEN, "[QUOTA_FILLED:D_D]", true, "once per filled quota"],
		["JOB_OVERWRITTEN", "D", "Queued workshop/building job is overwritten by a higher-priority task (VERIFY trigger & text against 0.47.05)", "A job at <building> has been overwritten. (VERIFY)", CP437.YELLOW, "[JOB_OVERWRITTEN:D_D]", true, "per overwritten job"],
		["PRICES_ALTERED", "D", "Trade agreement alters caravan prices for the season (VERIFY trigger & text against 0.47.05)", "Trade prices with <civ> have been altered. (VERIFY)", CP437.YELLOW, "[PRICES_ALTERED:D_D]", false, "once per trade agreement"],
		["SLOWDOWN_ENDS", "A/D", "Temporary movement or combat slowdown effect expires (VERIFY trigger & text against 0.47.05)", "The slowdown on <name> has ended. (VERIFY)", CP437.LGRAY, "[SLOWDOWN_ENDS:A_D:D_D]", true, "once per slowdown expiry"],
		["FAREWELL_HELPER", "D", "Temporary helper/escort bids farewell and departs (VERIFY trigger & text against 0.47.05)", "<name>, <Profession> bids farewell and departs. (VERIFY)", CP437.LCYAN, "[FAREWELL_HELPER:D_D]", true, "once per departing helper"],
		["SITE_PRESENT", "A", "Adventurer arrives at or discovers a site on the map (adventure-only; VERIFY trigger & text against 0.47.05)", "You have arrived at <site>. (VERIFY)", CP437.WHITE, "[SITE_PRESENT:A_D]", true, "once per site entry"],
		["LAND_GAINS_STATUS", "D", "Site gains landed status (barony; separate from LAND_ELEVATED_STATUS; single owner: AnnouncementFamilies 12.12; VERIFY)", AnnouncementFamilies.get_exact_text_pattern("BARON_ELEVATED"), AnnouncementFamilies.get_color_slot("BARON_ELEVATED", CP437.YELLOW), "[LAND_GAINS_STATUS:D_D:BOX]", false, "once on barony elevation"],
		["LAND_ELEVATED_STATUS", "D", "Site elevated in landed status (county/duchy; separate from LAND_GAINS_STATUS; cross-ref 12.12; VERIFY)", "<fortress> has been elevated to a <tier> under <name>, <Profession>.", CP437.YELLOW, "[LAND_ELEVATED_STATUS:D_D:BOX]", false, "once per tier elevation"],
		["CURIOUS_GUZZLER", "A/D", "Wild/curious creature drinks from fortress alcohol barrels (VERIFY trigger & text against 0.47.05)", "A <creature> has been drinking from the fortress alcohol stores! (VERIFY)", CP437.YELLOW, "[CURIOUS_GUZZLER:A_D:D_D]", true, "per guzzling incident"],
		["TRIGGER_WEB", "A/D", "Unit steps into and triggers a spider or forgotten-beast web (VERIFY text & routing against 0.47.05)", "<name> is caught in a web! (VERIFY)", CP437.LGRAY, "[TRIGGER_WEB:A_D:D_D]", true, "per web entanglement"],
		["DIPLOMAT_LEFT_UNHAPPY", "D", "Foreign diplomat departs unhappy after failed or missed meeting (VERIFY text & routing against 0.47.05)", "The diplomat from <civ> has left unhappy! (VERIFY)", CP437.LRED, "[DIPLOMAT_LEFT_UNHAPPY:D_D:ALERT]", true, "once per unhappy departure"],
		["NAMED_RESIDENT_CREATURE", "A/D", "Named resident creature or historical beast is encountered at the site (VERIFY trigger & text against 0.47.05)", "<name> the <species> is resident here! (VERIFY)", CP437.LMAGENTA, "[NAMED_RESIDENT_CREATURE:A_D:D_D]", true, "once per resident encounter"],
		["PET_LOSES_DEAD_OWNER", "D", "Owned pet loses its deceased master (VERIFY text & routing against 0.47.05)", "<pet> has lost its owner, <name>, <Profession>. (VERIFY)", CP437.YELLOW, "[PET_LOSES_DEAD_OWNER:D_D]", true, "once per pet on owner death"],
		["RECRUIT_PROMOTED", "D", "Military recruit is promoted to a combat profession (VERIFY text & routing against 0.47.05)", "<name>, <OldProfession> has been promoted to <NewProfession>! (VERIFY)", CP437.LGREEN, "[RECRUIT_PROMOTED:D_D]", true, "once per promotion"],
		["SOLDIER_BECOMES_MASTER", "D", "Soldier attains combat mastery (Weapon Lord / Master; VERIFY text & routing against 0.47.05)", "<name>, <Profession> has become a Master <MilitaryProfession>! (VERIFY)", CP437.LMAGENTA, "[SOLDIER_BECOMES_MASTER:D_D]", true, "once per mastery"],
		["NO_MARRIAGE_CELEBRATION", "D", "Two citizens marry without holding a marriage celebration (VERIFY trigger & text against 0.47.05)", "<name>, <Profession> and <spouse>, <SpouseProfession> have married without a celebration. (VERIFY)", CP437.LGRAY, "[NO_MARRIAGE_CELEBRATION:D_D]", true, "once per marriage"],
		["CANNOT_CHOP_TREE", "D", "Woodcutter cannot chop a designated tree (separate from CANNOT_CONSTRUCT; VERIFY text & routing against 0.47.05)", "<name>, <Profession> cannot chop tree: <reason>. (VERIFY)", CP437.YELLOW, "[CANNOT_CHOP_TREE:D_D]", true, "per failed tree-chop attempt"],
		["CANNOT_CONSTRUCT", "D", "Builder cannot construct a designated wall/floor/construction (separate from CANNOT_CHOP_TREE; VERIFY text & routing against 0.47.05)", "<name>, <Profession> cannot construct <construction>: <reason>. (VERIFY)", CP437.YELLOW, "[CANNOT_CONSTRUCT:D_D]", true, "per failed construction attempt"],
		["NOTHING_TO_CATCH_IN_WATER", "D", "Fisherdwarf finds no fish remaining in water body (VERIFY text & routing against 0.47.05)", "<name>, <Profession> cancels Fish: There is nothing to catch in the <water_body>. (VERIFY)", CP437.LCYAN, "[NOTHING_TO_CATCH_IN_WATER:D_D]", true, "per depleted fishing check"],
	]
	for d in share_12_7_defs:
		rows.append(_r(str(d[0]), "12.7", str(d[1]), str(d[2]), str(d[3]), int(d[4]), str(d[5]), "0.47.05 announcements.txt (Prompt 12.7; VERIFY)", "VERIFY", bool(d[6]), "", str(d[7])))

	# =========================================================================
	# SHARE (12.8): COMBAT (C=32) + UNIT-STATE (10) + ADVENTURE (A=50) = 92 rows
	# Owned by Prompt 12.8 (disjoint by family; GHOST_ATTACK counted ONCE inside
	# the 10 unit-state labels; GHOST_RISE & GHOST_PUT_TO_REST excluded VERIFY).
	# =========================================================================

	# --- 12.8.1 Combat Labels (C = 32; cross-ref 316.5, 316.6, 316.9) ---
	var share_12_8_combat_defs: Array[Array] = [
		["COMBAT_STRIKE_SLASH", "A/D", "Edged/slashing combat strike lands (cross-ref 316.5/316.6)", "You slash <defender> in the <part> with your <weapon>!", CP437.RED, "[COMBAT_STRIKE_SLASH:A_D:UCR]", "combat", "report_only"],
		["COMBAT_STRIKE_BLUNT", "A/D", "Blunt/bashing combat strike lands (VERIFY)", "<attacker> strikes <defender> in the <part> with <weapon>! (VERIFY)", CP437.RED, "[COMBAT_STRIKE_BLUNT:A_D:UCR]", "combat", "report_only"],
		["COMBAT_STRIKE_PIERCE", "A/D", "Piercing/stabbing combat strike lands (VERIFY)", "<attacker> stabs <defender> in the <part> with <weapon>! (VERIFY)", CP437.RED, "[COMBAT_STRIKE_PIERCE:A_D:UCR]", "combat", "report_only"],
		["COMBAT_STRIKE_PROJECTILE", "A/D", "Ranged projectile strikes target (VERIFY)", "The <projectile> strikes <defender> in the <part>! (VERIFY)", CP437.RED, "[COMBAT_STRIKE_PROJECTILE:A_D:UCR]", "combat", "report_only"],
		["COMBAT_STRIKE_LASH", "A/D", "Whip or lash attack strikes target (VERIFY)", "<attacker> lashes <defender> in the <part> with <weapon>! (VERIFY)", CP437.RED, "[COMBAT_STRIKE_LASH:A_D:UCR]", "combat", "report_only"],
		["COMBAT_STRIKE_BITE", "A/D", "Bite attack lands on target (VERIFY)", "<attacker> bites <defender> in the <part>! (VERIFY)", CP437.RED, "[COMBAT_STRIKE_BITE:A_D:UCR]", "combat", "report_only"],
		["COMBAT_STRIKE_SCRATCH", "A/D", "Claw/scratch attack lands on target (VERIFY)", "<attacker> scratches <defender> in the <part>! (VERIFY)", CP437.RED, "[COMBAT_STRIKE_SCRATCH:A_D:UCR]", "combat", "report_only"],
		["COMBAT_WRESTLE_CATCH_ATTACK", "A/D", "Defender catches incoming attack in wrestling (VERIFY)", "<defender> catches <attacker>'s <part> with <grab_part>! (VERIFY)", CP437.LGRAY, "[COMBAT_WRESTLE_CATCH_ATTACK:A_D:UCR]", "combat", "report_only"],
		["COMBAT_WRESTLE_GRAB", "A/D", "Attacker grabs opponent body part or item (VERIFY)", "<attacker> grabs <defender> by the <part>! (VERIFY)", CP437.RED, "[COMBAT_WRESTLE_GRAB:A_D:UCR]", "combat", "report_only"],
		["COMBAT_WRESTLE_RELEASE_LATCH", "A/D", "Attacker releases bite/latch hold (VERIFY)", "<attacker> releases the latch on <defender>'s <part>. (VERIFY)", CP437.LGRAY, "[COMBAT_WRESTLE_RELEASE_LATCH:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_WRESTLE_RELEASE_HOLD", "A/D", "Attacker releases wrestling hold (VERIFY)", "<attacker> releases the hold on <defender>'s <part>. (VERIFY)", CP437.LGRAY, "[COMBAT_WRESTLE_RELEASE_HOLD:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_WRESTLE_RELEASE_GRIP", "A/D", "Attacker releases wrestling grip (VERIFY)", "<attacker> releases the grip on <defender>'s <part>. (VERIFY)", CP437.LGRAY, "[COMBAT_WRESTLE_RELEASE_GRIP:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_WRESTLE_STRUGGLE", "A/D", "Grappled unit struggles against hold (VERIFY)", "<defender> struggles in vain! (VERIFY)", CP437.LGRAY, "[COMBAT_WRESTLE_STRUGGLE:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_WRESTLE_GOUGE", "A/D", "Attacker gouges opponent body part (VERIFY)", "<attacker> gouges <defender>'s <part>! (VERIFY)", CP437.LRED, "[COMBAT_WRESTLE_GOUGE:A_D:UCR]", "combat", "report_only"],
		["COMBAT_WRESTLE_PINCH", "A/D", "Attacker pinches opponent body part (VERIFY)", "<attacker> pinches <defender>'s <part>! (VERIFY)", CP437.RED, "[COMBAT_WRESTLE_PINCH:A_D:UCR]", "combat", "report_only"],
		["COMBAT_WRESTLE_STRANGLE_HOLD", "A/D", "Attacker strangles opponent throat/part (VERIFY)", "<attacker> strangles <defender>'s <part>! (VERIFY)", CP437.LRED, "[COMBAT_WRESTLE_STRANGLE_HOLD:A_D:UCR]", "combat", "report_only"],
		["COMBAT_WRESTLE_ADJUST_GRIP", "A/D", "Attacker adjusts wrestling grip (VERIFY)", "<attacker> adjusts grip on <defender>'s <part>. (VERIFY)", CP437.LGRAY, "[COMBAT_WRESTLE_ADJUST_GRIP:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_WRESTLE_BREAK_GRIP", "A/D", "Defender breaks opponent grip (VERIFY)", "<defender> breaks <attacker>'s grip! (VERIFY)", CP437.LGRAY, "[COMBAT_WRESTLE_BREAK_GRIP:A_D:UCR]", "combat", "report_only"],
		["COMBAT_BREATH_ATTACK", "A/D", "Creature uses breath attack (VERIFY)", "<attacker> breathes <substance>! (VERIFY)", CP437.LRED, "[COMBAT_BREATH_ATTACK:A_D:UCR]", "combat", "report_only"],
		["COMBAT_SPIT_ATTACK", "A/D", "Creature spits substance at target (VERIFY)", "<attacker> spits a glob of <substance>! (VERIFY)", CP437.GREEN, "[COMBAT_SPIT_ATTACK:A_D:UCR]", "combat", "report_only"],
		["COMBAT_WEB_ATTACK", "A/D", "Creature shoots webbing at target (VERIFY)", "<attacker> shoots out thick strands of webbing! (VERIFY)", CP437.WHITE, "[COMBAT_WEB_ATTACK:A_D:UCR]", "combat", "report_only"],
		["COMBAT_KNOCKED_BACK", "A/D", "Unit knocked back by impact (VERIFY)", "<defender> is knocked back! (VERIFY)", CP437.YELLOW, "[COMBAT_KNOCKED_BACK:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_PAIN_GIVE_IN", "A/D", "Unit gives in to severe pain (cross-ref 316.5/316.6)", "You give in to pain.", CP437.LRED, "[COMBAT_PAIN_GIVE_IN:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_UNABLE_TO_STAND", "A/D", "Unit can no longer stand due to injury/nerve loss (cross-ref 316.5/316.6)", "You are no longer able to stand.", CP437.LRED, "[COMBAT_UNABLE_TO_STAND:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_KNOCKED_UNCONSCIOUS", "A/D", "Unit knocked unconscious by trauma (cross-ref 316.5/316.6)", "You have been knocked unconscious!", CP437.LRED, "[COMBAT_KNOCKED_UNCONSCIOUS:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_CHARGE_COLLISION", "A/D", "Charging unit collides with target (VERIFY)", "<attacker> collides with <defender>! (VERIFY)", CP437.YELLOW, "[COMBAT_CHARGE_COLLISION:A_D:UCR]", "combat", "report_only"],
		["COMBAT_STUNNED", "A/D", "Unit stunned in combat (VERIFY)", "<unit> is stunned! (VERIFY)", CP437.YELLOW, "[COMBAT_STUNNED:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_WINDED", "A/D", "Unit winded in combat (VERIFY)", "<unit> is winded! (VERIFY)", CP437.YELLOW, "[COMBAT_WINDED:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_YIELD", "A/D", "Combatant yields in combat (separate from YOU_YIELDED; VERIFY)", "<unit> yields! (VERIFY)", CP437.LCYAN, "[COMBAT_YIELD:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_FLEE", "A/D", "Combatant flees in terror (VERIFY)", "<unit> flees in terror! (VERIFY)", CP437.YELLOW, "[COMBAT_FLEE:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_LODGED_WEAPON", "A/D", "Weapon lodges firmly in wound (VERIFY)", "The <weapon> has lodged firmly in the wound! (VERIFY)", CP437.RED, "[COMBAT_LODGED_WEAPON:A_D:UCR_A]", "combat", "report_only"],
		["COMBAT_COLLIDE_TERRAIN", "A/D", "Knocked-back unit slams into terrain obstacle (VERIFY)", "<unit> slams into an obstacle! (VERIFY)", CP437.RED, "[COMBAT_COLLIDE_TERRAIN:A_D:UCR_A]", "combat", "report_only"],
	]
	for d in share_12_8_combat_defs:
		rows.append(_r(str(d[0]), "12.8", str(d[1]), str(d[2]), str(d[3]), int(d[4]), str(d[5]), "0.47.05 announcements.txt (Prompt 12.8 Combat; VERIFY)", "VERIFY", true, "316.5/316.6/316.9", "per_combat_event", "combat", str(d[6]), str(d[7])))

	# --- 12.8.2 Unit-State Labels (EXACT 10; GHOST_ATTACK counted once inside the 10) ---
	var share_12_8_unit_state_defs: Array[Array] = [
		["FALL_OVER", "A/D", "Unit loses footing/balance and falls over (citizens/adventurer/other; report-only in fortress)", "<unit> falls over. (VERIFY)", CP437.LGRAY, "[FALL_OVER:A_D:UCR_A]", "cooldown_20_ticks_per_unit", "combat", "report_only"],
		["VOMIT", "A/D", "Unit vomits from cave adaptation/nausea/poison (citizens/adventurer/other; report-only in fortress)", "<unit> retches! (VERIFY)", CP437.LGREEN, "[VOMIT:A_D:UCR_A]", "cooldown_30_ticks_per_unit", "combat", "report_only"],
		["MARTIAL_TRANCE", "D", "Fortress dwarf enters martial trance against multiple foes (fortress citizens only)", "<name>, <Profession> has entered a martial trance!", CP437.LCYAN, "[MARTIAL_TRANCE:D_D:UCR]", "once_per_trance_episode", "combat", "fortress_and_report"],
		["CAUGHT_IN_FLAMES", "A/D", "Unit ignites / is caught in flames (separate from CAUGHT_IN_WEB; citizens/adventurer/other)", "<name> is caught in flames! (VERIFY)", CP437.LRED, "[CAUGHT_IN_FLAMES:A_D:D_D:UCR]", "once_per_ignition_episode", "combat", "fortress_and_report"],
		["CAUGHT_IN_WEB", "A/D", "Unit becomes entangled in webbing (separate from CAUGHT_IN_FLAMES; citizens/adventurer/other)", "<name> is caught in a web! (VERIFY)", CP437.WHITE, "[CAUGHT_IN_WEB:A_D:UCR]", "once_per_web_entanglement", "combat", "report_only"],
		["STAND_UP", "A/D", "Prone unit stands back up (citizens/adventurer/other; report-only in fortress)", "<unit> stands up. (VERIFY)", CP437.LGRAY, "[STAND_UP:A_D:UCR_A]", "cooldown_20_ticks_per_unit", "combat", "report_only"],
		["REGAIN_CONSCIOUSNESS", "A/D", "Unconscious unit regains consciousness (separate status; never merged; report-only in fortress)", "You regain consciousness.", CP437.LCYAN, "[REGAIN_CONSCIOUSNESS:A_D:UCR_A]", "once_per_wake_transition", "combat", "report_only"],
		["PARALYZED", "A/D", "Unit paralyzed by venom/syndrome/nerve damage (separate status; never merged; report-only in fortress)", "<unit> is paralyzed! (VERIFY)", CP437.LMAGENTA, "[PARALYZED:A_D:UCR_A]", "once_per_paralysis_onset", "combat", "report_only"],
		["EXHAUSTION", "A/D", "Unit becomes exhausted from exertion (separate status; never merged; report-only in fortress)", "<unit> is exhausted! (VERIFY)", CP437.YELLOW, "[EXHAUSTION:A_D:UCR_A]", "once_per_exhaustion_tier", "combat", "report_only"],
		["GHOST_ATTACK", "A/D", "Ghost attacks living unit (counted ONCE inside the 10; GHOST_RISE/GHOST_PUT_TO_REST remain excluded VERIFY)", "<name> has been attacked by a ghost! (VERIFY)", CP437.LMAGENTA, "[GHOST_ATTACK:A_D:D_D:UCR:ALERT]", "per_ghost_attack_cooldown_20_ticks", "combat", "fortress_and_report"],
	]
	for d in share_12_8_unit_state_defs:
		rows.append(_r(str(d[0]), "12.8", str(d[1]), str(d[2]), str(d[3]), int(d[4]), str(d[5]), "0.47.05 announcements.txt (Prompt 12.8 Unit-State; VERIFY)", "VERIFY", true, "", str(d[6]), "unit_state", str(d[7]), str(d[8])))

	# --- 12.8.3 Adventure Labels (A = 50; mode=A never leaks into fortress; individual TRAVEL_* and NIGHT_ATTACK_*) ---
	var share_12_8_adv_defs: Array[Array] = [
		["ADV_AWAKEN", "A", "Adventurer awakens at start of journey or after sleep (adventure-only; cross-ref 425.16)", "You awaken in <location>. (VERIFY)", CP437.WHITE, "[ADV_AWAKEN:A_D]", false, "none", "425.16"],
		["DAWN_BREAKS", "A", "Adventure clock reaches 06:00 dawn (adventure clock rule, NOT fortress calendar; cross-ref 425.16)", "Dawn breaks. (VERIFY)", CP437.YELLOW, "[DAWN_BREAKS:A_D]", false, "none", "425.16"],
		["NOON", "A", "Adventure clock reaches 12:00 noon (adventure clock rule, NOT fortress calendar; cross-ref 425.16)", "It is noon. (VERIFY)", CP437.WHITE, "[NOON:A_D]", false, "none", "425.16"],
		["NIGHTFALL", "A", "Adventure clock reaches 20:00 nightfall (adventure clock rule, NOT fortress calendar; cross-ref 425.16)", "Night has fallen. (VERIFY)", CP437.LBLUE, "[NIGHTFALL:A_D]", false, "none", "425.16"],
		["YOU_YIELDED", "A", "Adventurer yields to opponent in combat (adventure-only)", "You yield! (VERIFY)", CP437.LCYAN, "[YOU_YIELDED:A_D:UCR_A]", true, "combat", "425.16"],
		["CURRENT_SMELL", "A", "Adventurer senses current odour/smell (sensed-state; never leaks to fortress; cross-ref 428.8)", "You smell <smell>. (VERIFY)", CP437.LGREEN, "[CURRENT_SMELL:A_D]", false, "none", "428.8"],
		["CURRENT_WEATHER", "A", "Adventurer senses current weather (sensed-state; never leaks to fortress; cross-ref 428.8)", "It is raining. (VERIFY)", CP437.LBLUE, "[CURRENT_WEATHER:A_D]", false, "none", "428.8"],
		["CURRENT_TEMPERATURE", "A", "Adventurer senses current ambient temperature (sensed-state; never leaks to fortress; cross-ref 428.8)", "It is <temperature>. (VERIFY)", CP437.LCYAN, "[CURRENT_TEMPERATURE:A_D]", false, "none", "428.8"],
		["CURRENT_DATE", "A", "Adventurer checks current calendar date (sensed-state; never leaks to fortress; cross-ref 428.8)", "It is <date_str>. (VERIFY)", CP437.WHITE, "[CURRENT_DATE:A_D]", false, "none", "428.8"],
		["INTERACTION_ACTOR", "A", "Actor side of a creature/power interaction (separate from INTERACTION_TARGET; VERIFY)", "<actor> uses <interaction> on <target>! (VERIFY)", CP437.LMAGENTA, "[INTERACTION_ACTOR:A_D:UCR]", true, "combat", "429.8"],
		["INTERACTION_TARGET", "A", "Target side of a creature/power interaction (separate from INTERACTION_ACTOR; VERIFY)", "<target> is affected by <interaction>! (VERIFY)", CP437.LMAGENTA, "[INTERACTION_TARGET:A_D:UCR]", true, "combat", "429.8"],
		["BODY_TRANSFORMATION", "A", "Unit undergoes body transformation (covers all transformation cases without per-form labels; VERIFY)", "<name> has transformed into a <form>! (VERIFY)", CP437.LRED, "[BODY_TRANSFORMATION:A_D:UCR]", true, "combat", "429.8"],
		# Individual TRAVEL_* members (9 labels; never hidden behind family name)
		["TRAVEL_SITE_DISCOVERY", "A", "Adventurer discovers a new site during fast travel (cross-ref 429.8)", "You have discovered <site>! (VERIFY)", CP437.LGREEN, "[TRAVEL_SITE_DISCOVERY:A_D]", true, "none", "429.8"],
		["TRAVEL_SITE_BUMP", "A", "Adventurer reaches site boundary during fast travel (cross-ref 429.8)", "You have arrived at <site>. (VERIFY)", CP437.WHITE, "[TRAVEL_SITE_BUMP:A_D]", true, "none", "429.8"],
		["TRAVEL_REALLY_TIRED", "A", "Adventurer becomes too tired to continue fast travel (cross-ref 429.8)", "You are really tired and need to rest. (VERIFY)", CP437.YELLOW, "[TRAVEL_REALLY_TIRED:A_D]", false, "none", "429.8"],
		["TRAVEL_WEATHER", "A", "Weather changes during fast travel leg (cross-ref 429.8)", "The weather changes to <weather> during travel. (VERIFY)", CP437.LBLUE, "[TRAVEL_WEATHER:A_D]", false, "none", "429.8"],
		["TRAVEL_AMBUSH", "A", "Adventurer ambushed during fast travel leg (pauses travel; cross-ref 429.8)", "You have been ambushed while traveling! (VERIFY)", CP437.LRED, "[TRAVEL_AMBUSH:A_D:P]", true, "none", "429.8"],
		["TRAVEL_CONFLICT", "A", "Adventurer encounters ongoing conflict during fast travel (pauses travel; cross-ref 429.8)", "You come upon a battle while traveling! (VERIFY)", CP437.LRED, "[TRAVEL_CONFLICT:A_D:P]", true, "none", "429.8"],
		["TRAVEL_TRACKS", "A", "Adventurer spots creature tracks during fast travel (cross-ref 429.8)", "You spot tracks of <creature> while traveling. (VERIFY)", CP437.LGRAY, "[TRAVEL_TRACKS:A_D]", true, "none", "429.8"],
		["TRAVEL_CAMP_SIGHTED", "A", "Adventurer sights a camp during fast travel (cross-ref 429.8)", "You sight a camp in the distance. (VERIFY)", CP437.YELLOW, "[TRAVEL_CAMP_SIGHTED:A_D]", true, "none", "429.8"],
		["TRAVEL_NIGHTFALL", "A", "Night falls during fast travel leg (cross-ref 429.8)", "Night falls as you travel. (VERIFY)", CP437.LBLUE, "[TRAVEL_NIGHTFALL:A_D]", false, "none", "429.8"],
		# Individual NIGHT_ATTACK_* members (4 labels; never hidden behind family name)
		["NIGHT_ATTACK_STARTS", "A", "Night creatures / bogeymen begin a night attack (cross-ref 429.8)", "You hear cackling in the darkness! A night attack begins! (VERIFY)", CP437.LRED, "[NIGHT_ATTACK_STARTS:A_D:P]", true, "none", "429.8"],
		["NIGHT_ATTACK_ENDS", "A", "Dawn drives off night creatures ending night attack (cross-ref 429.8)", "The night creatures flee before the dawn! (VERIFY)", CP437.YELLOW, "[NIGHT_ATTACK_ENDS:A_D]", false, "none", "429.8"],
		["NIGHT_ATTACK_TRAVEL", "A", "Night attack interrupts fast travel at night (cross-ref 429.8)", "You are attacked by creatures of the night while traveling! (VERIFY)", CP437.LRED, "[NIGHT_ATTACK_TRAVEL:A_D:P]", true, "none", "429.8"],
		["NIGHT_ATTACK_REST", "A", "Night attack interrupts adventurer camp/sleep (cross-ref 429.8)", "Your rest is interrupted by a night attack! (VERIFY)", CP437.LRED, "[NIGHT_ATTACK_REST:A_D:P]", true, "none", "429.8"],
		# Additional 25 Classic Adventure labels (ADV_*)
		["ADV_SLAB_READ", "A", "Adventurer reads secret slab (adventure-only; VERIFY)", "You read the secrets inscribed on <slab>. (VERIFY)", CP437.LMAGENTA, "[ADV_SLAB_READ:A_D:BOX]", true, "none", "425.16"],
		["ADV_HEAR_SOUND", "A", "Adventurer hears an ambient or off-screen sound (sensed-state; cross-ref 428.8)", "You hear <sound>. (VERIFY)", CP437.WHITE, "[ADV_HEAR_SOUND:A_D]", true, "none", "428.8"],
		["ADV_SLEEP_WAKE", "A", "Adventurer wakes up normally after sleep", "You wake up feeling rested. (VERIFY)", CP437.LGREEN, "[ADV_SLEEP_WAKE:A_D]", false, "none", "425.16"],
		["ADV_SLEEP_INTERRUPTED", "A", "Adventurer sleep interrupted by nearby threat", "Your sleep is interrupted! (VERIFY)", CP437.LRED, "[ADV_SLEEP_INTERRUPTED:A_D:P]", true, "none", "425.16"],
		["ADV_CAMP_STARTED", "A", "Adventurer sets up camp in wilderness", "You make camp. (VERIFY)", CP437.YELLOW, "[ADV_CAMP_STARTED:A_D]", true, "none", "425.16"],
		["ADV_TRACK_FOUND", "A", "Adventurer examines creature tracks on local map", "You find tracks of <creature>. (VERIFY)", CP437.LGRAY, "[ADV_TRACK_FOUND:A_D]", true, "none", "428.8"],
		["ADV_FAST_TRAVEL_START", "A", "Adventurer enters fast travel mode", "You begin traveling. (VERIFY)", CP437.WHITE, "[ADV_FAST_TRAVEL_START:A_D]", false, "none", "429.8"],
		["ADV_FAST_TRAVEL_END", "A", "Adventurer exits fast travel mode to local map", "You stop traveling. (VERIFY)", CP437.WHITE, "[ADV_FAST_TRAVEL_END:A_D]", true, "none", "429.8"],
		["ADV_COMPANION_JOIN", "A", "NPC joins adventurer party", "<name> has joined your party. (VERIFY)", CP437.LGREEN, "[ADV_COMPANION_JOIN:A_D]", true, "none", "425.16"],
		["ADV_COMPANION_LEAVE", "A", "Companion leaves adventurer party", "<name> has left your party. (VERIFY)", CP437.YELLOW, "[ADV_COMPANION_LEAVE:A_D]", true, "none", "425.16"],
		["ADV_RUMOR_LEARNED", "A", "Adventurer learns a rumor in conversation", "You learn of <rumor>. (VERIFY)", CP437.LCYAN, "[ADV_RUMOR_LEARNED:A_D]", false, "none", "425.16"],
		["ADV_QUEST_RECEIVED", "A", "Adventurer accepts a quest/commission", "You accept the task from <name>. (VERIFY)", CP437.YELLOW, "[ADV_QUEST_RECEIVED:A_D]", false, "none", "425.16"],
		["ADV_QUEST_COMPLETE", "A", "Adventurer completes a quest/commission", "You have completed the task! (VERIFY)", CP437.LGREEN, "[ADV_QUEST_COMPLETE:A_D]", false, "none", "425.16"],
		["ADV_CLAIM_SITE", "A", "Adventurer claims a site or fortress", "You claim <site>! (VERIFY)", CP437.YELLOW, "[ADV_CLAIM_SITE:A_D]", true, "none", "425.16"],
		["ADV_RETIRE", "A", "Adventurer retires from adventuring", "You retire from adventuring. (VERIFY)", CP437.WHITE, "[ADV_RETIRE:A_D]", false, "none", "425.16"],
		["ADV_SWIM_DANGER", "A", "Adventurer struggles to swim in deep water", "You struggle to stay afloat! (VERIFY)", CP437.LBLUE, "[ADV_SWIM_DANGER:A_D]", true, "none", "425.16"],
		["ADV_CLIMB_FALL", "A", "Adventurer loses grip while climbing", "You lose your grip and fall! (VERIFY)", CP437.LRED, "[ADV_CLIMB_FALL:A_D]", true, "none", "425.16"],
		["ADV_SNEAK_SPOTTED", "A", "Sneaking adventurer is spotted by a creature", "You have been spotted by <creature>! (VERIFY)", CP437.YELLOW, "[ADV_SNEAK_SPOTTED:A_D]", true, "none", "428.8"],
		["ADV_SNEAK_HIDDEN", "A", "Adventurer successfully slips into stealth", "You slip out of sight. (VERIFY)", CP437.DGRAY, "[ADV_SNEAK_HIDDEN:A_D]", false, "none", "428.8"],
		["ADV_STEAL_CAUGHT", "A", "Adventurer caught stealing an item", "You have been caught stealing! (VERIFY)", CP437.LRED, "[ADV_STEAL_CAUGHT:A_D]", true, "none", "425.16"],
		["ADV_CONVERSATION_GREET", "A", "NPC greets adventurer", "<name> greets you. (VERIFY)", CP437.WHITE, "[ADV_CONVERSATION_GREET:A_D]", true, "none", "425.16"],
		["ADV_CONVERSATION_REFUSE", "A", "NPC refuses to speak with adventurer", "<name> refuses to speak with you. (VERIFY)", CP437.LGRAY, "[ADV_CONVERSATION_REFUSE:A_D]", true, "none", "425.16"],
		["ADV_BUTCHER_COMPLETE", "A", "Adventurer finishes butchering a corpse", "You finish butchering <corpse>. (VERIFY)", CP437.LGREEN, "[ADV_BUTCHER_COMPLETE:A_D]", true, "none", "425.16"],
		["ADV_FIRE_LIT", "A", "Adventurer lights a campfire", "You start a fire. (VERIFY)", CP437.YELLOW, "[ADV_FIRE_LIT:A_D]", true, "none", "425.16"],
		["ADV_SKILL_IMPROVED", "A", "Adventurer gains a skill level", "You feel more skilled in <skill>. (VERIFY)", CP437.LCYAN, "[ADV_SKILL_IMPROVED:A_D]", false, "none", "425.16"],
	]
	for d in share_12_8_adv_defs:
		rows.append(_r(str(d[0]), "12.8", str(d[1]), str(d[2]), str(d[3]), int(d[4]), str(d[5]), "0.47.05 announcements.txt (Prompt 12.8 Adventure; VERIFY)", "VERIFY", bool(d[6]), str(d[8]), "per_adventure_event", "adventure", str(d[7]), "never"))

	_rows_cache = rows
	_rows_by_id.clear()
	for row in _rows_cache:
		_rows_by_id[str(row["label_id"])] = row
	return _rows_cache


static func get_total_T() -> int:
	return get_table().size()


static func get_share_counts() -> Dictionary:
	var table: Array[Dictionary] = get_table()
	var counts: Dictionary = {
		"12.2": 0,
		"12.3": 0,
		"12.4": 0,
		"12.7": 0,
		"12.8": 0,
		"T": table.size(),
	}
	for row in table:
		var owner: String = str(row.get("owning_prompt", ""))
		if counts.has(owner):
			counts[owner] = int(counts[owner]) + 1
	return counts


static func get_share_12_2_ids() -> Array[String]:
	var out: Array[String] = []
	for row in get_table():
		if str(row.get("owning_prompt", "")) == "12.2":
			out.append(str(row["label_id"]))
	return out


static func get_share_12_3_ids() -> Array[String]:
	var out: Array[String] = []
	for row in get_table():
		if str(row.get("owning_prompt", "")) == "12.3":
			out.append(str(row["label_id"]))
	return out


static func get_share_12_4_ids() -> Array[String]:
	var out: Array[String] = []
	for row in get_table():
		if str(row.get("owning_prompt", "")) == "12.4":
			out.append(str(row["label_id"]))
	return out


static func get_share_12_7_ids() -> Array[String]:
	var out: Array[String] = []
	for row in get_table():
		if str(row.get("owning_prompt", "")) == "12.7":
			out.append(str(row["label_id"]))
	return out


static func get_share_12_8_ids() -> Array[String]:
	var out: Array[String] = []
	for row in get_table():
		if str(row.get("owning_prompt", "")) == "12.8":
			out.append(str(row["label_id"]))
	return out


static func get_share_12_8_family_ids(family_name: String) -> Array[String]:
	var fam: String = family_name.strip_edges().to_lower()
	var out: Array[String] = []
	for row in get_table():
		if str(row.get("owning_prompt", "")) == "12.8" and str(row.get("family", "")).strip_edges().to_lower() == fam:
			out.append(str(row["label_id"]))
	return out


static func get_share_12_8_family_counts() -> Dictionary:
	var c_count: int = get_share_12_8_family_ids("combat").size()
	var u_count: int = get_share_12_8_family_ids("unit_state").size()
	var a_count: int = get_share_12_8_family_ids("adventure").size()
	return {
		"combat": c_count,
		"unit_state": u_count,
		"adventure": a_count,
		"total": c_count + u_count + a_count,
	}


static func get_all_combat_label_ids() -> Array[String]:
	var out: Array[String] = []
	for row in get_table():
		var lid: String = str(row.get("label_id", ""))
		if lid.begins_with("COMBAT_"):
			out.append(lid)
	return out


static func get_combat_templates_for_label(label_id: String) -> Array[Dictionary]:
	var key: String = label_id.strip_edges().to_upper()
	var out: Array[Dictionary] = []
	for entry in COMBAT_SENTENCE_TEMPLATES:
		if str(entry.get("label_id", "")).strip_edges().to_upper() == key:
			out.append(entry.duplicate(true))
	return out


## Validates bidirectional combat sentence template coverage (Prompt 12.8 Req 1 & Req 5):
## - Every COMBAT_* label in the table has >= 1 mapped sentence template.
## - Every entry in COMBAT_SENTENCE_TEMPLATES maps to an existing valid label in the table.
## - All 8 required verbatim combat verb templates exist in COMBAT_SENTENCE_TEMPLATES.
static func validate_combat_sentence_coverage() -> Dictionary:
	var errors: Array[String] = []
	var combat_ids: Array[String] = get_all_combat_label_ids()
	var label_to_count: Dictionary = {}
	var all_templates_concat: Array[String] = []

	for entry in COMBAT_SENTENCE_TEMPLATES:
		var lid: String = str(entry.get("label_id", "")).strip_edges().to_upper()
		var tmpl: String = str(entry.get("template", "")).strip_edges()
		if lid.is_empty() or not has_label(lid):
			errors.append("Combat sentence template '%s' references unknown label '%s'." % [tmpl, lid])
		elif tmpl.is_empty():
			errors.append("Combat sentence template for label '%s' is empty." % lid)
		else:
			label_to_count[lid] = int(label_to_count.get(lid, 0)) + 1
			all_templates_concat.append(tmpl)

	var missing_templates_for_labels: Array[String] = []
	for cid in combat_ids:
		if int(label_to_count.get(cid, 0)) <= 0:
			missing_templates_for_labels.append(cid)
	if not missing_templates_for_labels.is_empty():
		errors.append("COMBAT_* labels without sentence templates: %s" % ", ".join(missing_templates_for_labels))

	var missing_verbatim: Array[String] = []
	for req_v in REQUIRED_VERBATIM_COMBAT_TEMPLATES:
		var found: bool = false
		for t in all_templates_concat:
			if t.find(req_v) != -1:
				found = true
				break
		if not found:
			missing_verbatim.append(req_v)
	if not missing_verbatim.is_empty():
		errors.append("Missing required verbatim combat templates: %s" % ", ".join(missing_verbatim))

	return {
		"ok": errors.is_empty(),
		"combat_label_count": combat_ids.size(),
		"template_count": COMBAT_SENTENCE_TEMPLATES.size(),
		"missing_templates_for_labels": missing_templates_for_labels,
		"missing_verbatim": missing_verbatim,
		"errors": errors,
	}


## Returns true if `label_id` is permitted to fire in `active_mode` ("fortress", "adventurer"/"adventure", "arena").
## Enforces Prompt 12.7 Req 4 mode separation:
## - D_-prefixed fortress labels and mode="D" labels NEVER fire in adventure mode.
## - mode="A" adventure-only labels NEVER fire in fortress mode.
## - mode="A/D" labels may fire in either mode (subject to per-mode announcements.txt display routing).
static func is_allowed_in_mode(label_id: String, active_mode: String = "fortress") -> bool:
	var key: String = label_id.strip_edges().to_upper()
	var m: String = active_mode.strip_edges().to_lower()
	var is_adv: bool = (m == "adventurer" or m == "adventure")
	var is_fort: bool = (m == "fortress" or m == "dwarf_fortress" or m.is_empty())
	if key.begins_with("D_") and is_adv:
		return false
	var row: Dictionary = get_row(key)
	if row.is_empty():
		return true
	var row_mode: String = str(row.get("mode", "A/D")).strip_edges().to_upper()
	if row_mode == "D" or row_mode == "FORTRESS":
		return not is_adv
	if row_mode == "A" or row_mode == "ADVENTURE":
		return not is_fort
	return true


## Bidirectional diff between the shipped catalogue label IDs and a pinned ID set.
static func diff_catalogue_against_pinned(pinned_ids: Array[String]) -> Dictionary:
	var shipped_map: Dictionary = {}
	for row in get_table():
		shipped_map[str(row["label_id"])] = true
	var pinned_map: Dictionary = {}
	for pid in pinned_ids:
		pinned_map[str(pid).strip_edges().to_upper()] = true
	var missing: Array[String] = []
	var extra: Array[String] = []
	for pid in pinned_map.keys():
		if not shipped_map.has(pid):
			missing.append(str(pid))
	for sid in shipped_map.keys():
		if not pinned_map.has(sid):
			extra.append(str(sid))
	return {
		"ok": missing.is_empty() and extra.is_empty(),
		"shipped_count": shipped_map.size(),
		"pinned_count": pinned_map.size(),
		"missing": missing,
		"extra": extra,
	}


## Resolves the classic DF 0.47.05 "<Profession>" token for a unit per unit class:
## - Adult citizen: custom profession if set, else assigned/highest-skill profession.
## - Child / baby: "Dwarven Child" / "Dwarven Baby" (VERIFY).
## - Visitor / resident: species + role/profession (e.g. "Human Spearman"; VERIFY).
## - Noble / monarch: noble position title when present, else profession (VERIFY).
static func resolve_unit_profession(c: Dictionary) -> String:
	if c.is_empty():
		return "Peasant"
	var custom_prof: String = str(c.get("custom_profession", "")).strip_edges()
	if not custom_prof.is_empty():
		return custom_prof
	var age_stage: String = str(c.get("age_stage", "")).strip_edges().to_lower()
	if age_stage == "baby":
		return "Dwarven Baby"
	if age_stage == "child" or bool(c.get("child", false)):
		var p_child: String = str(c.get("profession", "")).strip_edges()
		if p_child.is_empty() or p_child == "Child":
			return "Dwarven Child"
		return p_child
	var noble_title: String = str(c.get("noble_title", "")).strip_edges()
	if not noble_title.is_empty():
		return noble_title
	var faction: String = str(c.get("faction", "fortress")).strip_edges().to_lower()
	var prof: String = str(c.get("profession", "")).strip_edges()
	if faction == "visitor" or faction == "resident":
		var sp_id: String = str(c.get("species", "")).strip_edges()
		if not sp_id.is_empty() and sp_id != "dwarf" and not prof.to_lower().begins_with(sp_id.to_lower()):
			return "%s %s" % [sp_id.capitalize(), prof if not prof.is_empty() else "Visitor"]
		return prof if not prof.is_empty() else "Visitor"
	return prof if not prof.is_empty() else "Peasant"


## Formats STRANGE_MOOD text for the 5 classic mood variants (fey, secretive, possessed, fell, macabre)
## strictly using "<name>, <Profession> ...".
static func format_strange_mood_text(mood_kind: String, unit_name: String, profession: String) -> String:
	var k: String = mood_kind.strip_edges().to_lower()
	var tmpl: String = str(STRANGE_MOOD_VARIANTS.get(k, STRANGE_MOOD_VARIANTS["fey"]))
	return tmpl.replace("<name>", unit_name).replace("<Profession>", profession)


## Formats CITIZEN_DEATH text for corpse discovery ("has been found dead.") vs witnessed death (VERIFY).
## Single CITIZEN_DEATH label covers both cases; there is NO separate found-dead label.
static func format_citizen_death_text(unit_name: String, profession: String, discovered_corpse: bool = true) -> String:
	var tmpl: String = str(CITIZEN_DEATH_VARIANTS["found_dead" if discovered_corpse else "witnessed"])
	return tmpl.replace("<name>", unit_name).replace("<Profession>", profession)


static func get_row(label_id: String) -> Dictionary:
	if _rows_by_id.is_empty():
		get_table()
	var key: String = label_id.strip_edges().to_upper()
	if _rows_by_id.has(key):
		return (_rows_by_id[key] as Dictionary).duplicate()
	if AnnouncementFamilies.has_label(key):
		var frow: Dictionary = AnnouncementFamilies.get_row_by_label(key)
		var fdefs: Dictionary = frow.get("defaults", {})
		return {
			"label_id": key,
			"owning_prompt": "12.12",
			"mode": "D",
			"trigger": str(frow.get("firing_moment_detail", "")),
			"text_pattern": str(frow.get("exact_text_pattern", "")),
			"colour": int(frow.get("color", CP437.LGRAY)),
			"colour_name": str(frow.get("color_name", "LGRAY")),
			"default_routing": str(fdefs.get("bracket_token", "")),
			"source": str(frow.get("source", AnnouncementFamilies.SOURCE_PRIMARY)),
			"verify_status": str(frow.get("verdict", "VERIFY")),
			"has_location": bool(frow.get("has_location", false)),
			"firing_moment": str(frow.get("firing_moment", "")),
			"family": str(frow.get("family", "")),
		}
	return {}


static func has_label(label_id: String) -> bool:
	if _rows_by_id.is_empty():
		get_table()
	var key: String = label_id.strip_edges().to_upper()
	return _rows_by_id.has(key) or AnnouncementFamilies.has_label(key)


## Fixed per-label colour lookup (NEVER read from announcements.txt).
static func get_label_color_slot(label_id: String, fallback: int = CP437.LGRAY) -> int:
	var row: Dictionary = get_row(label_id)
	if not row.is_empty():
		return CP437.safe_fg(int(row["colour"]), CP437.BLACK)
	return CP437.safe_fg(fallback, CP437.BLACK)


static func is_location_bearing(label_id: String) -> bool:
	var row: Dictionary = get_row(label_id)
	if not row.is_empty():
		return bool(row.get("has_location", false))
	return false


## Formats a canonical text pattern by substituting <key> tokens from `params`.
## Never paraphrases canonical short lines; never decorates migrant lines with counts.
static func format_text(label_id: String, params: Dictionary = {}) -> String:
	var key: String = label_id.strip_edges().to_upper()
	if AnnouncementFamilies.has_label(key):
		return AnnouncementFamilies.format_text(key, params)
	var row: Dictionary = get_row(key)
	if row.is_empty():
		return ""
	var out: String = str(row.get("text_pattern", ""))
	for k in params.keys():
		var placeholder: String = "<%s>" % str(k)
		out = out.replace(placeholder, str(params[k]))
	return out


## Validates all Prompt 12.2 + Prompt 12.3 + Prompt 12.4 count discipline, disjointness, and exclusion invariants.
static func validate_table_invariants(check_announcements_txt: bool = true) -> Dictionary:
	var errors: Array[String] = []
	var checks: Array[String] = []
	var table: Array[Dictionary] = get_table()
	var counts: Dictionary = get_share_counts()
	var total_t: int = int(counts["T"])

	# 1. Reject v50 349 and ~150 underestimates
	if total_t == 349 or total_t <= 160:
		errors.append("Invalid total T=%d (must not be v50's 349 or ~150 underestimate)." % total_t)
	else:
		checks.append("total_T_in_classic_range_ok (T=%d)" % total_t)

	# 2. Check exact share(12.7) == 20, share(12.3) == 82, share(12.4) == 85
	var s122: int = int(counts["12.2"])
	var s123: int = int(counts["12.3"])
	var s124: int = int(counts["12.4"])
	var s127: int = int(counts["12.7"])
	var s128: int = int(counts["12.8"])
	if s127 != EXPECTED_SHARE_12_7:
		errors.append("share(12.7) must be exactly %d, got %d." % [EXPECTED_SHARE_12_7, s127])
	else:
		checks.append("share_12_7_exact_20_ok")
	if s123 != 82:
		errors.append("share(12.3) must be exactly 82, got %d." % s123)
	else:
		checks.append("share_12_3_exact_82_ok")
	if s124 != 85:
		errors.append("share(12.4) must be exactly 85, got %d." % s124)
	else:
		checks.append("share_12_4_exact_85_ok")

	# 3. Arithmetic sum: share(12.2) + share(12.3) + share(12.4) + 20 + share(12.8) == T
	var sum_shares: int = s122 + s123 + s124 + s127 + s128
	if sum_shares != total_t:
		errors.append("Share sum mismatch: %d+%d+%d+%d+%d=%d != T=%d." % [s122, s123, s124, s127, s128, sum_shares, total_t])
	else:
		checks.append("share_arithmetic_exact_sum_ok (%d+%d+%d+%d+%d=%d)" % [s122, s123, s124, s127, s128, total_t])

	# 4. Disjointness, required columns, GHOST_ATTACK, GUEST_ARRIVAL, no SIEGE, no FOUND_DEAD, no DRINK_WARNING, no excluded VERIFY labels, no v50 labels
	var seen_ids: Dictionary = {}
	var ghost_attack_count: int = 0
	var ghost_attack_owner: String = ""
	var guest_arrival_count: int = 0
	var guest_arrival_owner: String = ""
	var required_cols: Array[String] = ["label_id", "owning_prompt", "mode", "trigger", "text_pattern", "colour", "default_routing", "source"]
	var valid_owners: Array[String] = ["12.2", "12.3", "12.4", "12.7", "12.8"]
	var forbidden_v50_substrings: Array[String] = ["WAGE", "MOUNT_", "EMERGENCY"] # GUILD genuine 0.47.01, R5 pinned
	var excluded_ids: Array[String] = ["MOUNTAINHOME", "SATISFIED_MONARCH", "GHOST_RISE", "GHOST_PUT_TO_REST"]

	for row in table:
		for col in required_cols:
			if not row.has(col):
				errors.append("Row missing required column '%s': %s" % [col, str(row)])
		var lid: String = str(row.get("label_id", ""))
		var owner: String = str(row.get("owning_prompt", ""))
		if seen_ids.has(lid):
			errors.append("Duplicate label_id '%s' across shares." % lid)
		seen_ids[lid] = owner
		if not (owner in valid_owners):
			errors.append("Invalid owning_prompt '%s' for label '%s'." % [owner, lid])
		if lid == "GHOST_ATTACK":
			ghost_attack_count += 1
			ghost_attack_owner = owner
		if lid == "GUEST_ARRIVAL":
			guest_arrival_count += 1
			guest_arrival_owner = owner
			if str(row.get("text_pattern", "")) != "<name>, <Profession> is visiting.":
				errors.append("GUEST_ARRIVAL text_pattern mismatch: '%s'." % str(row.get("text_pattern", "")))
		if lid.begins_with("GUEST_ARRIVAL_") or lid.find("VISITOR_ARRIVAL") != -1:
			errors.append("Forbidden split guest-arrival label '%s' found (GUEST_ARRIVAL must be a single label)." % lid)
		if lid == "GUEST_DEPARTURE":
			errors.append("Forbidden 'GUEST_DEPARTURE' label found (guest departure is silent).")
		if lid == "SIEGE":
			errors.append("Forbidden invented label 'SIEGE' found in table.")
		if lid.find("FOUND_DEAD") != -1:
			errors.append("Forbidden separate found-dead label '%s' found in table (CITIZEN_DEATH covers found dead)." % lid)
		if lid.find("DRINK_WARNING") != -1 or lid.find("LOW_DRINK") != -1 or lid.find("THIRST_WARNING") != -1:
			errors.append("Forbidden low-drink warning label '%s' found in table (only FOOD_WARNING exists)." % lid)
		if lid in ["GHOST_LAID_TO_REST", "GHOST_APPEARANCE"]:
			errors.append("Unresolved/struck ghost label '%s' must not exist in table." % lid)
		if lid in ["BARONY_OFFERED", "COUNTY_OFFERED", "DUCHY_OFFERED", "LAND_GAINS", "LAND_ELEVATED", "ELEVATED_STATUS", "MIGRANTS_ARRIVAL"]:
			errors.append("Struck label '%s' must not exist in table." % lid)
		if lid in excluded_ids:
			errors.append("Excluded VERIFY label '%s' must not be in T or any share." % lid)
		for bad_sub in forbidden_v50_substrings:
			if lid.find(bad_sub) != -1:
				errors.append("Post-0.47 v50 label '%s' forbidden in 0.47.05 table." % lid)
		var rmode: String = str(row.get("mode", "")).strip_edges().to_upper()
		if not (rmode in ["D", "A", "A/D"]):
			errors.append("Invalid mode '%s' on label '%s' (expected D, A, or A/D)." % [rmode, lid])
		var droute: String = str(row.get("default_routing", ""))
		if lid.begins_with("D_") and (rmode != "D" or droute.find(":A_D") != -1):
			errors.append("D_-prefixed fortress label '%s' must have mode='D' and no A_D routing." % lid)
		if rmode == "D" and droute.find(":A_D") != -1:
			errors.append("Fortress-only label '%s' must not route A_D." % lid)
		if rmode == "A" and droute.find(":D_D") != -1:
			errors.append("Adventure-only label '%s' must not route D_D." % lid)

	if ghost_attack_count != 1 or ghost_attack_owner != "12.8":
		errors.append("GHOST_ATTACK must appear once in share(12.8); got count=%d owner='%s'." % [ghost_attack_count, ghost_attack_owner])
	else:
		checks.append("ghost_attack_once_in_12_8_ok")

	if guest_arrival_count != 1 or guest_arrival_owner != "12.2":
		errors.append("GUEST_ARRIVAL must appear once in share(12.2); got count=%d owner='%s'." % [guest_arrival_count, guest_arrival_owner])
	else:
		checks.append("guest_arrival_once_in_12_2_ok")

	# 4b. Verify Prompt 12.4 exact verbatim texts (including byte-exact weather terminal periods)
	var exact_12_4_texts: Dictionary = {
		"DIG_CANCEL_DAMP": "Digging designation cancelled: damp stone located.",
		"DIG_CANCEL_WARM": "Digging designation cancelled: warm stone located.",
		"CAVE_COLLAPSE": "A section of the cavern has collapsed!",
		"WEATHER_BECOMES_RAIN": "It has started raining.",
		"WEATHER_BECOMES_SNOW": "A snow storm has come.",
		"WEATHER_BECOMES_CLEAR": "The weather has cleared.",
		"SEASON_SPRING": "Spring has arrived!",
		"SEASON_SUMMER": "It is now summer.",
		"SEASON_AUTUMN": "Autumn has come.",
		"SEASON_WINTER": "Winter is here.",
		"FOOD_WARNING": "You are running low on food!",
	}
	for k124 in exact_12_4_texts.keys():
		var r124: Dictionary = get_row(str(k124))
		if r124.is_empty():
			errors.append("Missing required share(12.4) label '%s'." % str(k124))
		elif str(r124.get("text_pattern", "")) != str(exact_12_4_texts[k124]):
			errors.append("Text mismatch for '%s': got '%s', expected '%s'." % [str(k124), str(r124.get("text_pattern", "")), str(exact_12_4_texts[k124])])
	checks.append("prompt_12_4_verbatim_texts_ok")

	# 4c. Verify all 10 named spot rows exist in catalogue
	var spot_rows_10: Array[String] = [
		"D_MIGRANTS_ARRIVAL", "FOOD_WARNING", "SEASON_SPRING", "CITIZEN_DEATH",
		"WEATHER_BECOMES_RAIN", "WEATHER_BECOMES_CLEAR", "LAND_GAINS_STATUS",
		"LAND_ELEVATED_STATUS", "CITIZEN_MISSING", "SEASON_WINTER",
	]
	for spot_id in spot_rows_10:
		if get_row(spot_id).is_empty():
			errors.append("Missing required named spot row '%s' in catalogue." % spot_id)
	checks.append("ten_named_spot_rows_ok")

	# 4d. Verify Prompt 12.7 Req 2 (5 stress labels in share(12.3)) and Req 3 (exact 20 share(12.7) labels with real trigger/text/default)
	for slbl in STRESS_FAMILY_LABELS:
		var srow: Dictionary = get_row(slbl)
		if srow.is_empty():
			errors.append("Missing required stress-family label '%s'." % slbl)
		elif str(srow.get("owning_prompt", "")) != "12.3":
			errors.append("Stress-family label '%s' must be counted in share(12.3), got '%s'." % [slbl, str(srow.get("owning_prompt", ""))])
	checks.append("stress_family_5_in_share_12_3_ok")

	var actual_127_ids: Array[String] = get_share_12_7_ids()
	for req127 in SHARE_12_7_LABELS:
		var r127: Dictionary = get_row(req127)
		if r127.is_empty():
			errors.append("Missing required share(12.7) label '%s'." % req127)
		else:
			if str(r127.get("owning_prompt", "")) != "12.7":
				errors.append("Label '%s' must be owned by share(12.7), got '%s'." % [req127, str(r127.get("owning_prompt", ""))])
			if str(r127.get("trigger", "")).strip_edges().is_empty():
				errors.append("share(12.7) label '%s' lacks trigger." % req127)
			var tp: String = str(r127.get("text_pattern", "")).strip_edges()
			if tp.is_empty() or tp == "VERIFY":
				errors.append("share(12.7) label '%s' has empty/placeholder text_pattern '%s'." % [req127, tp])
			if str(r127.get("default_routing", "")).strip_edges().is_empty():
				errors.append("share(12.7) label '%s' lacks default_routing." % req127)
	for aid127 in actual_127_ids:
		if not (aid127 in SHARE_12_7_LABELS):
			errors.append("Unexpected extra label '%s' in share(12.7)." % aid127)
	checks.append("share_12_7_exact_20_labels_ok")

	# 5. Verify EXCLUDED_VERIFY_ROWS holds MOUNTAINHOME, SATISFIED_MONARCH, GHOST_RISE, GHOST_PUT_TO_REST with VERIFY
	var excl_ids_found: Array[String] = []
	for er in EXCLUDED_VERIFY_ROWS:
		excl_ids_found.append(str(er.get("label_id", "")))
		if str(er.get("verify_status", "")) != "VERIFY":
			errors.append("Excluded row '%s' missing VERIFY flag." % str(er.get("label_id", "")))
	if not ("MOUNTAINHOME" in excl_ids_found and "SATISFIED_MONARCH" in excl_ids_found and "GHOST_RISE" in excl_ids_found and "GHOST_PUT_TO_REST" in excl_ids_found):
		errors.append("EXCLUDED_VERIFY_ROWS must contain MOUNTAINHOME, SATISFIED_MONARCH, GHOST_RISE, and GHOST_PUT_TO_REST.")
	else:
		checks.append("excluded_verify_rows_ok")

	# 6. Verify SIEGE, FOUND_DEAD, DRINK_WARNING, ghost-unverified, and struck land/migrant labels are NOT in AnnouncementsConfig.KNOWN_EVENT_TYPES
	if AnnouncementsConfig.is_known_label("SIEGE"):
		errors.append("Forbidden 'SIEGE' label is still registered in AnnouncementsConfig.KNOWN_EVENT_TYPES.")
	else:
		checks.append("no_siege_label_in_config_ok")
	for struck_cfg in [
		"FOUND_DEAD", "CITIZEN_FOUND_DEAD",
		"GHOST_LAID_TO_REST", "GHOST_APPEARANCE", "GHOST_RISE", "GHOST_PUT_TO_REST",
		"DRINK_WARNING", "LOW_DRINK", "THIRST_WARNING",
		"BARONY_OFFERED", "COUNTY_OFFERED", "DUCHY_OFFERED",
		"LAND_GAINS", "LAND_ELEVATED", "ELEVATED_STATUS", "MIGRANTS_ARRIVAL",
	]:
		if AnnouncementsConfig.is_known_label(struck_cfg):
			errors.append("Struck label '%s' registered in AnnouncementsConfig.KNOWN_EVENT_TYPES." % struck_cfg)
	checks.append("no_struck_labels_in_config_ok")

	# 7. Verify all share(12.2), share(12.3), share(12.4), share(12.7), and share(12.8) rows are present as data in data/init/announcements.txt
	var fam_12_8: Dictionary = get_share_12_8_family_counts()
	var c128: int = int(fam_12_8["combat"])
	var u128: int = int(fam_12_8["unit_state"])
	var a128: int = int(fam_12_8["adventure"])
	if c128 != SHARE_12_8_COMBAT_COUNT or u128 != SHARE_12_8_UNIT_STATE_COUNT or a128 != SHARE_12_8_ADVENTURE_COUNT or (c128 + u128 + a128) != s128:
		errors.append("share(12.8) family count mismatch: C=%d + U=%d + A=%d != share(12.8)=%d (expected %d+%d+%d)." % [
			c128, u128, a128, s128, SHARE_12_8_COMBAT_COUNT, SHARE_12_8_UNIT_STATE_COUNT, SHARE_12_8_ADVENTURE_COUNT
		])
	else:
		checks.append("share_12_8_family_counts_ok (C=%d + 10 + A=%d = %d)" % [c128, a128, s128])

	# Verify exact 10 unit-state labels (GHOST_ATTACK once inside the 10)
	var actual_u10: Array[String] = get_share_12_8_family_ids("unit_state")
	for req_u in UNIT_STATE_10_LABELS:
		if not (req_u in actual_u10):
			errors.append("Missing required unit-state label '%s' in share(12.8)." % req_u)
	for act_u in actual_u10:
		if not (act_u in UNIT_STATE_10_LABELS):
			errors.append("Unexpected extra unit-state label '%s' in share(12.8)." % act_u)
	if actual_u10.size() == 10 and ("GHOST_ATTACK" in actual_u10) and ("CAUGHT_IN_FLAMES" in actual_u10) and ("CAUGHT_IN_WEB" in actual_u10):
		checks.append("unit_state_exact_10_ok")

	# Verify INTERACTION_ACTOR and INTERACTION_TARGET separate, BODY_TRANSFORMATION, and individual TRAVEL_*/NIGHT_ATTACK_*
	var adv_ids_128: Array[String] = get_share_12_8_family_ids("adventure")
	var travel_count: int = 0
	var night_attack_count: int = 0
	for aid in adv_ids_128:
		if aid.begins_with("TRAVEL_"):
			travel_count += 1
		if aid.begins_with("NIGHT_ATTACK_"):
			night_attack_count += 1
	if not ("INTERACTION_ACTOR" in adv_ids_128 and "INTERACTION_TARGET" in adv_ids_128 and "BODY_TRANSFORMATION" in adv_ids_128):
		errors.append("Missing INTERACTION_ACTOR, INTERACTION_TARGET, or BODY_TRANSFORMATION in share(12.8) adventure family.")
	if travel_count < 4 or night_attack_count < 2:
		errors.append("TRAVEL_* (%d) or NIGHT_ATTACK_* (%d) members missing/hidden behind family name." % [travel_count, night_attack_count])
	else:
		checks.append("adventure_individual_families_ok (TRAVEL_*=%d, NIGHT_ATTACK_*=%d)" % [travel_count, night_attack_count])

	# Verify bidirectional combat sentence template coverage
	var cov: Dictionary = validate_combat_sentence_coverage()
	if not bool(cov.get("ok", false)):
		for ce in cov.get("errors", []):
			errors.append(str(ce))
	else:
		checks.append("combat_sentence_template_coverage_ok (%d combat labels, %d templates)" % [
			int(cov.get("combat_label_count", 0)), int(cov.get("template_count", 0))
		])

	if check_announcements_txt:
		var share_122_ids: Array[String] = get_share_12_2_ids()
		var share_123_ids: Array[String] = get_share_12_3_ids()
		var share_124_ids: Array[String] = get_share_12_4_ids()
		var share_127_ids: Array[String] = get_share_12_7_ids()
		var share_128_ids: Array[String] = get_share_12_8_ids()
		var missing_from_known: Array[String] = []
		for lid in share_122_ids:
			if not AnnouncementsConfig.is_known_label(lid):
				missing_from_known.append(lid)
		for lid in share_123_ids:
			if not AnnouncementsConfig.is_known_label(lid):
				missing_from_known.append(lid)
		for lid in share_124_ids:
			if not AnnouncementsConfig.is_known_label(lid):
				missing_from_known.append(lid)
		for lid in share_127_ids:
			if not AnnouncementsConfig.is_known_label(lid):
				missing_from_known.append(lid)
		for lid in share_128_ids:
			if not AnnouncementsConfig.is_known_label(lid):
				missing_from_known.append(lid)
		if not missing_from_known.is_empty():
			errors.append("share(12.2/12.3/12.4/12.7/12.8) labels missing from AnnouncementsConfig: %s" % ", ".join(missing_from_known))
		else:
			checks.append("all_shares_in_config_ok (%d+%d+%d+%d+%d=%d)" % [
				share_122_ids.size(), share_123_ids.size(), share_124_ids.size(), share_127_ids.size(), share_128_ids.size(), total_t
			])

		if FileAccess.file_exists(AnnouncementsConfig.DEFAULT_ANNOUNCEMENTS_TXT_PATH):
			var f: FileAccess = FileAccess.open(AnnouncementsConfig.DEFAULT_ANNOUNCEMENTS_TXT_PATH, FileAccess.READ)
			if f != null:
				var raw: String = f.get_as_text()
				f.close()
				var parsed: Dictionary = AnnouncementsConfig.parse_announcements_txt_string(raw, AnnouncementsConfig.DEFAULT_ANNOUNCEMENTS_TXT_PATH, false)
				if not bool(parsed.get("ok", false)):
					errors.append("data/init/announcements.txt parse errors: %s" % str(parsed.get("errors", [])))
				var seen_in_file: Dictionary = parsed.get("seen_keys", {})
				var rules_in_file: Dictionary = parsed.get("rules", {})
				var missing_in_file: Array[String] = []
				for lid in share_122_ids:
					if not seen_in_file.has(lid):
						missing_in_file.append(lid)
				for lid in share_123_ids:
					if not seen_in_file.has(lid):
						missing_in_file.append(lid)
				for lid in share_124_ids:
					if not seen_in_file.has(lid):
						missing_in_file.append(lid)
				for lid in share_127_ids:
					if not seen_in_file.has(lid):
						missing_in_file.append(lid)
				for lid in share_128_ids:
					if not seen_in_file.has(lid):
						missing_in_file.append(lid)
				if not missing_in_file.is_empty():
					errors.append("share(12.2/12.3/12.4/12.7/12.8) labels missing from data/init/announcements.txt: %s" % ", ".join(missing_in_file))
				else:
					checks.append("all_shares_present_in_announcements_txt_ok (%d/%d)" % [total_t, total_t])

				# Verify sparring labels NEVER have D_D (no bottom-announcement-line spam)
				for sp_lbl in ["SPARRING_STRIKE", "SPARRING_DODGE", "SPARRING_EVENT"]:
					var spr: Dictionary = rules_in_file.get(sp_lbl, {})
					if bool(spr.get("d_display", false)):
						errors.append("Sparring label '%s' must NOT have D_D in announcements.txt (would spam bottom lines)." % sp_lbl)
				# Verify adventure labels NEVER have D_D in announcements.txt
				for adv_lbl in adv_ids_128:
					var advr: Dictionary = rules_in_file.get(adv_lbl, {})
					if bool(advr.get("d_display", false)):
						errors.append("Adventure label '%s' must NOT have D_D in announcements.txt." % adv_lbl)
				checks.append("sparring_and_adventure_no_fortress_leak_ok")

				# Verify stress family (5) + CITIZEN_DEATH + CITIZEN_MISSING have NO PAUSE and NO BOX in announcements.txt
				var no_pause_box_7: Array[String] = [
					"STRESSED_CITIZEN", "CITIZEN_TANTRUM", "BERSERK_CITIZEN",
					"CITIZEN_LOST_TO_STRESS", "POSSESSED_TANTRUM",
					"CITIZEN_DEATH", "CITIZEN_MISSING",
				]
				for lbl7 in no_pause_box_7:
					var r7: Dictionary = rules_in_file.get(lbl7, {})
					if bool(r7.get("pause", false)) or bool(r7.get("box", false)):
						errors.append("Label '%s' must NOT default to PAUSE or BOX in announcements.txt." % lbl7)
				# Verify mood sequence defaults: only MADE_ARTIFACT has BOX; STRANGE_MOOD/MOOD_BUILDING_CLAIMED/ARTIFACT_BEGUN have no PAUSE/BOX/RECENTER
				for mlbl in ["STRANGE_MOOD", "MOOD_BUILDING_CLAIMED", "ARTIFACT_BEGUN"]:
					var mr: Dictionary = rules_in_file.get(mlbl, {})
					if bool(mr.get("pause", false)) or bool(mr.get("box", false)) or bool(mr.get("recenter", false)):
						errors.append("Mood step '%s' must NOT default to PAUSE, BOX, or RECENTER in announcements.txt." % mlbl)
				var made_r: Dictionary = rules_in_file.get("MADE_ARTIFACT", {})
				if not bool(made_r.get("box", false)):
					errors.append("MADE_ARTIFACT must default to BOX in announcements.txt.")
				else:
					checks.append("mood_and_stress_routing_defaults_ok")

				# Verify weather three are strictly [A_D:D_D] (no BOX, no PAUSE, no RECENTER, no ALERT)
				for wlbl in ["WEATHER_BECOMES_RAIN", "WEATHER_BECOMES_SNOW", "WEATHER_BECOMES_CLEAR"]:
					var wr: Dictionary = rules_in_file.get(wlbl, {})
					if not bool(wr.get("a_display", false)) or not bool(wr.get("d_display", false)) or bool(wr.get("box", false)) or bool(wr.get("pause", false)) or bool(wr.get("recenter", false)) or bool(wr.get("alert", false)):
						errors.append("Weather label '%s' must default to [A_D:D_D] with no BOX/PAUSE/RECENTER/ALERT." % wlbl)

				# Verify season four are strictly display-only (A_D:D_D, NO PAUSE, NO BOX, NO ALERT)
				for slbl in ["SEASON_SPRING", "SEASON_SUMMER", "SEASON_AUTUMN", "SEASON_WINTER"]:
					var sr: Dictionary = rules_in_file.get(slbl, {})
					if not bool(sr.get("a_display", false)) or not bool(sr.get("d_display", false)) or bool(sr.get("pause", false)) or bool(sr.get("box", false)) or bool(sr.get("alert", false)):
						errors.append("Season label '%s' must be display-only [A_D:D_D] with no PAUSE/BOX/ALERT." % slbl)
				# Verify FOOD_WARNING routing [FOOD_WARNING:A_D:D_D:ALERT]
				var fw_r: Dictionary = rules_in_file.get("FOOD_WARNING", {})
				if not bool(fw_r.get("a_display", false)) or not bool(fw_r.get("d_display", false)) or not bool(fw_r.get("alert", false)):
					errors.append("FOOD_WARNING must default to [FOOD_WARNING:A_D:D_D:ALERT] in announcements.txt.")
				else:
					checks.append("weather_season_and_food_warning_routing_ok")
		else:
			errors.append("data/init/announcements.txt not found.")

	return {
		"ok": errors.is_empty(),
		"errors": errors,
		"checks": checks,
		"counts": counts,
		"share_12_8_families": fam_12_8,
	}
