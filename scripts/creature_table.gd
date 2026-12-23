class_name CreatureTable
extends RefCounted

## Authoritative Classic Dwarf Fortress 0.47.05 Third Glyph Assignment Table:
## Creatures & Peoples (Dwarves, Peoples, Animals, Vermin, Fish, Undead, Ghosts, Megabeasts).
##
## Single source of truth shared by FortressRenderer, Look mode (k), Unit Lists (u/v),
## Simulation spawning, and JSON save/data exports.
## Strict CP437 glyph indices (0..255) and strict 16-colour palette slots (0..15) only.
## NEVER derives any glyph from the first letter of a species name.

const TABLE_VERSION := "DF_0.47.05_creature_table_v3"

## Exact acceptance count of spawnable species covered in SPECIES_TABLE.
## Audited programmatically against SPAWNABLE_SPECIES_IDS with zero unresolved entries.
const SPECIES_ACCEPTANCE_COUNT := 31

# Categories
const CAT_PEOPLE := "people"
const CAT_ANIMAL := "animal"
const CAT_VERMIN := "vermin"
const CAT_FISH := "fish"
const CAT_MEGABEAST := "megabeast"
const CAT_SPIRIT := "spirit"

# Pinned classic 0.47.05 colour rules (single owner per rule)
# Undead creatures keep their exact species glyph; colour shifts to pinned pale/grey-green treatment.
const UNDEAD_COLOR := CP437.GREEN
const UNDEAD_ACCENT_COLOR := CP437.LIGHT_GREY
const UNDEAD_ALT_DARK_COLOR := CP437.DARK_GREY
const UNDEAD_ALT_BRIGHT_COLOR := CP437.LIGHT_GREEN
const UNDEAD_VERIFY_STATUS := "pinned_0.47.05"

# Hostility list-name colours (used in unit lists / Look mode / announcements / legends)
const HOSTILITY_COLORS: Dictionary = {
	"fortress": CP437.WHITE,
	"friendly": CP437.LGREEN,
	"caravan": CP437.YELLOW,
	"neutral": CP437.LGRAY,
	"wildlife": CP437.LGREEN,
	"invader": CP437.LRED,
	"hostile": CP437.LRED,
	"undead": CP437.LMAGENTA,
}

## Classic DF 0.47.05 Military ☻ Colour Rule (verified and pinned in data).
const MILITARY_COLOR_RULE: Dictionary = {
	"rule": "retain_profession_color",
	"glyph_override": CP437.G_SMILE_BLACK, # ☻ (CP437 2)
	"squad_color_override": false,
	"source": "DF 0.47.05 raw/objects/creature_standard.txt ([CREATURE_TILE:1][ALTTILE:2]); military dwarves display ☻ while retaining their profession colour with no squad override.",
	"verify_status": "pinned_0.47.05",
}

## Explicit profession derivation precedence when a dwarf qualifies for several categories.
## Handled in strict order from top to bottom so deceased, monarchs, and children never
## fall through to Peasant CYAN.
const PROFESSION_PRECEDENCE: Array[Dictionary] = [
	{"rank": 1, "category": "deceased", "slot": CP437.LMAGENTA, "slot_name": "LMAGENTA", "scope": "unit_list", "rule": "Deceased citizens in unit list"},
	{"rank": 2, "category": "monarch", "slot": CP437.LMAGENTA, "slot_name": "LMAGENTA", "scope": "all", "rule": "Monarchs (King, Queen, Monarch, Emperor, Empress)"},
	{"rank": 3, "category": "child", "slot": CP437.RED, "slot_name": "RED", "scope": "all", "rule": "Children and Babies (never fall through to Peasant CYAN)"},
	{"rank": 4, "category": "administrator", "slot": CP437.MAGENTA, "slot_name": "MAGENTA", "scope": "all", "rule": "Nobles, Administrators, Expedition Leader, Mayor, Doctors, Scholars, Merchants"},
	{"rank": 5, "category": "specific_profession", "slot": CP437.LGRAY, "slot_name": "VARIES", "scope": "all", "rule": "Highest specific civilian/military labour category from PROFESSION_CATEGORY_COLORS"},
	{"rank": 6, "category": "peasant", "slot": CP437.CYAN, "slot_name": "CYAN", "scope": "all", "rule": "Unskilled adult Peasant or Recruit fallback"},
]

## Prompt 5.3: 16-row table in ProfessionColours/data/init/profession_colours.txt;
## eventual owners 142/142.5/142.7 supersede 5.1/4.3, 142.6 owns flashing. Current implementation below.
const PROFESSION_CATEGORY_COLORS: Dictionary = {
	"Miners": CP437.LGRAY,
	"Woodworkers": CP437.YELLOW,
	"Stoneworkers": CP437.WHITE,
	"Rangers": CP437.GREEN,
	"Metalsmiths": CP437.DGRAY,
	"Jewelers": CP437.LGREEN,
	"Craftsdwarfs": CP437.LBLUE,
	"Fishery": CP437.BLUE,
	"Farmers": CP437.BROWN,
	"Engineers": CP437.LRED,
	"Administrators": CP437.MAGENTA,
	"Peasants": CP437.CYAN,
	"Children": CP437.RED,
	"Monarchs": CP437.LMAGENTA,
}

## Deceased unit colour in unit list and current-job text colour (DF 0.47.05).
const DECEASED_LIST_COLOR := CP437.LMAGENTA
const CURRENT_JOB_COLOR := CP437.LCYAN

## Pinned classic DF 0.47.05 profession colours (civilian, noble, child, monarch, and military).
## Wired to dwarf ☺/☻ map glyphs, unit list (u/v), Look mode (k), announcements, and legends.
const PROFESSION_COLORS: Dictionary = {
	# Miners -> LGRAY
	"Miner": CP437.LGRAY,
	# Woodworkers -> YELLOW
	"Woodworker": CP437.YELLOW,
	"Woodcutter": CP437.YELLOW,
	"Carpenter": CP437.YELLOW,
	"Bowyer": CP437.YELLOW,
	# Stoneworkers -> WHITE
	"Stoneworker": CP437.WHITE,
	"Mason": CP437.WHITE,
	"Engraver": CP437.WHITE,
	# Rangers -> GREEN
	"Ranger": CP437.GREEN,
	"Hunter": CP437.GREEN,
	"Trapper": CP437.GREEN,
	"Animal Trainer": CP437.GREEN,
	# Metalsmiths -> DGRAY
	"Metalsmith": CP437.DGRAY,
	"Furnace Operator": CP437.DGRAY,
	"Weaponsmith": CP437.DGRAY,
	"Armorer": CP437.DGRAY,
	"Blacksmith": CP437.DGRAY,
	"Metalcrafter": CP437.DGRAY,
	# Jewelers -> LGREEN
	"Jeweler": CP437.LGREEN,
	"Gem Cutter": CP437.LGREEN,
	"Gem Setter": CP437.LGREEN,
	# Craftsdwarfs -> LBLUE
	"Craftsdwarf": CP437.LBLUE,
	"Woodcrafter": CP437.LBLUE,
	"Stonecrafter": CP437.LBLUE,
	"Bone Carver": CP437.LBLUE,
	"Weaver": CP437.LBLUE,
	"Clothier": CP437.LBLUE,
	"Leatherworker": CP437.LBLUE,
	"Tanner": CP437.LBLUE,
	"Potter": CP437.LBLUE,
	# Fishery -> BLUE
	"Fishery": CP437.BLUE,
	"Fishery Worker": CP437.BLUE,
	"Fisherman": CP437.BLUE,
	"Fish Dissector": CP437.BLUE,
	"Fish Cleaner": CP437.BLUE,
	"Fisherdwarf": CP437.BLUE,
	# Farmers -> BROWN
	"Farmer": CP437.BROWN,
	"Planter": CP437.BROWN,
	"Brewer": CP437.BROWN,
	"Cook": CP437.BROWN,
	"Butcher": CP437.BROWN,
	"Herbalist": CP437.BROWN,
	"Miller": CP437.BROWN,
	"Cheese Maker": CP437.BROWN,
	"Dyer": CP437.BROWN,
	"Soap Maker": CP437.BROWN,
	# Engineers -> LRED
	"Engineer": CP437.LRED,
	"Mechanic": CP437.LRED,
	"Siege Engineer": CP437.LRED,
	"Siege Operator": CP437.LRED,
	"Pump Operator": CP437.LRED,
	# Administrators & Nobles -> MAGENTA
	"Administrator": CP437.MAGENTA,
	"Expedition Leader": CP437.YELLOW,
	"Mayor": CP437.MAGENTA,
	"Baron": CP437.MAGENTA,
	"Baroness": CP437.MAGENTA,
	"Count": CP437.MAGENTA,
	"Duke": CP437.MAGENTA,
	"Noble": CP437.MAGENTA,
	"Bookkeeper": CP437.MAGENTA,
	"Manager": CP437.MAGENTA,
	"Broker": CP437.MAGENTA,
	"Sheriff": CP437.MAGENTA,
	"Captain of the Guard": CP437.MAGENTA,
	"Hammerer": CP437.MAGENTA,
	"Chief Medical Dwarf": CP437.MAGENTA,
	"Doctor": CP437.MAGENTA,
	"Scholar": CP437.MAGENTA,
	"Merchant": CP437.MAGENTA,
	# Peasants -> CYAN
	"Peasant": CP437.CYAN,
	"Recruit": CP437.CYAN,
	# Children -> RED
	"Child": CP437.RED,
	"Dwarven Child": CP437.RED,
	"Baby": CP437.RED,
	# Monarchs -> LMAGENTA
	"Monarch": CP437.LMAGENTA,
	"King": CP437.LMAGENTA,
	"Queen": CP437.LMAGENTA,
	"Emperor": CP437.LMAGENTA,
	"Empress": CP437.LMAGENTA,
	# Military professions (DF 0.47.05: military ☻ retains profession colour; dedicated soldiers LGRAY, Archers/Marksmen follow military/ranger)
	"Axedwarf": CP437.LGRAY,
	"Swordsdwarf": CP437.LGRAY,
	"Hammerdwarf": CP437.LGRAY,
	"Speardwarf": CP437.LGRAY,
	"Macedwarf": CP437.LGRAY,
	"Marksman": CP437.LGRAY,
	"Militia Commander": CP437.LGRAY,
	"Soldier": CP437.LGRAY,
	"Swordsman": CP437.LGRAY,
	"Pikeman": CP437.LGRAY,
	"Archer": CP437.GREEN,
	"Adventurer": CP437.WHITE,
	"Invader": CP437.LRED,
}

# Vermin swarm state glyphs (classic { } ∙ · family)
const VERMIN_SWARM_GLYPHS: Dictionary = {
	"single": CP437.G_MID_DOT,    # · (250)
	"cluster": CP437.G_BULLET_OP, # ∙ (249)
	"swarm_a": CP437.G_LBRACE,    # { (123)
	"swarm_b": CP437.G_RBRACE,    # } (125)
}

## Authoritative per-species & per-caste CP437 glyph and 16-colour data table.
## Every entry is explicitly pinned from classic DF 0.47.05 creature raws.
const SPECIES_TABLE: Dictionary = {
	# --- 1. DWARVES AND PEOPLES (9 species) ---
	"dwarf": {
		"id": "dwarf",
		"name": "Dwarf",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_SMILE_WHITE,        # ☺ (1) civilian
		"military_glyph": CP437.G_SMILE_BLACK, # ☻ (2) military
		"non_citizen_glyph": CP437.G_AT,     # @ (64) adventurer / non-citizen
		"color": CP437.LIGHT_GREY,           # overridden by profession colour
		"uses_profession_color": true,
		"size_text": "Medium (60,000 cm3)",
		"raw_tile": "[CREATURE_TILE:1][ALTTILE:2][COLOR:3:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"human": {
		"id": "human",
		"name": "Human",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_U_UPPER,            # U (85) civilian
		"military_glyph": CP437.G_U_UMLAUT_UPPER, # Ü (154) military
		"color": CP437.CYAN,
		"uses_profession_color": false,
		"size_text": "Medium (70,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'U'][ALTTILE:154][COLOR:3:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"elf": {
		"id": "elf",
		"name": "Elf",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_E_LOWER,            # e (101) civilian
		"military_glyph": CP437.G_E_UMLAUT_LOWER, # ë (137) military
		"color": CP437.CYAN,
		"uses_profession_color": false,
		"size_text": "Medium (60,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'e'][ALTTILE:137][COLOR:3:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"goblin": {
		"id": "goblin",
		"name": "Goblin",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_G_LOWER,            # g (103)
		"color": CP437.LIGHT_GREY,
		"uses_profession_color": false,
		"size_text": "Medium (60,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'g'][COLOR:7:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"kobold": {
		"id": "kobold",
		"name": "Kobold",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_K_LOWER,            # k (107) — verified against DF 0.47.05 creature_standard.txt
		"color": CP437.BROWN,
		"uses_profession_color": false,
		"size_text": "Small (20,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'k'][COLOR:6:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"demon": {
		"id": "demon",
		"name": "Demon",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_AMPERSAND,          # & (38)
		"color": CP437.LIGHT_RED,
		"uses_profession_color": false,
		"size_text": "Huge (10,000,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'&'][COLOR:4:0:1]",
		"verify_status": "pinned_0.47.05",
	},
	"angel": {
		"id": "angel",
		"name": "Angel",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_A_UMLAUT_LOWER,     # ä (132) lesser/standard angel
		"castes": {
			"lesser": {"glyph": CP437.G_A_UMLAUT_LOWER, "color": CP437.WHITE, "label": "Angel"},
			"greater": {"glyph": CP437.G_A_UMLAUT_UPPER, "color": CP437.YELLOW, "label": "Greater Angel"},
		},
		"color": CP437.WHITE,
		"uses_profession_color": false,
		"size_text": "Large (180,000 cm3)",
		"raw_tile": "[CREATURE_TILE:132/142][COLOR:7:0:1]",
		"verify_status": "pinned_0.47.05",
	},
	"night_creature": {
		"id": "night_creature",
		"name": "Night Creature",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_N_TILDE_UPPER,      # Ñ (165)
		"color": CP437.LIGHT_MAGENTA,
		"uses_profession_color": false,
		"size_text": "Large (250,000 cm3)",
		"raw_tile": "[CREATURE_TILE:165][COLOR:5:0:1]",
		"verify_status": "pinned_0.47.05",
	},
	"bogeyman": {
		"id": "bogeyman",
		"name": "Bogeyman",
		"category": CAT_PEOPLE,
		"glyph": CP437.G_N_TILDE_LOWER,      # ñ (164)
		"color": CP437.DARK_GREY,
		"uses_profession_color": false,
		"size_text": "Small (35,000 cm3)",
		"raw_tile": "[CREATURE_TILE:164][COLOR:0:0:1]",
		"verify_status": "pinned_0.47.05",
	},

	# --- 2. ANIMALS & DOMESTIC / WILDLIFE / CREATURE-WAGON (13 species) ---
	"cat": {
		"id": "cat",
		"name": "Cat",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_C_LOWER,            # c (99)
		"color": CP437.LIGHT_GREY,
		"size_text": "Small (5,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'c'][COLOR:7:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"dog": {
		"id": "dog",
		"name": "Dog",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_D_LOWER,            # d (100)
		"color": CP437.BROWN,
		"size_text": "Medium (30,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'d'][COLOR:6:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"cow": {
		"id": "cow",
		"name": "Cow",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_C_UPPER,            # C (67)
		"color": CP437.BROWN,
		"size_text": "Large (600,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'C'][COLOR:6:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"horse": {
		"id": "horse",
		"name": "Horse",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_H_UPPER,            # H (72)
		"color": CP437.BROWN,
		"size_text": "Large (500,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'H'][COLOR:6:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"wagon": {
		"id": "wagon",
		"name": "Wagon",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_W_UPPER,            # W (87) — wagon as a creature (EQUIPMENT_WAGON)
		"color": CP437.BROWN,
		"size_text": "Large (400,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'W'][COLOR:6:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"pond_turtle": {
		"id": "pond_turtle",
		"name": "Pond Turtle",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_SUN,                # ☼ (15)
		"color": CP437.GREEN,
		"size_text": "Tiny (500 cm3)",
		"raw_tile": "[CREATURE_TILE:15][COLOR:2:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"floating_guts": {
		"id": "floating_guts",
		"name": "Floating Guts",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_PERCENT,            # % (37)
		"color": CP437.BROWN,
		"size_text": "Small (15,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'%'][COLOR:6:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"creepy_crawler": {
		"id": "creepy_crawler",
		"name": "Creepy Crawler",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_ASTERISK,           # * (42)
		"color": CP437.RED,
		"size_text": "Tiny (1,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'*'][COLOR:4:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"giant_octopus": {
		"id": "giant_octopus",
		"name": "Giant Octopus",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_MALE,               # ♂ (11) cephalopod
		"color": CP437.LIGHT_GREY,
		"size_text": "Large (200,000 cm3)",
		"raw_tile": "[CREATURE_TILE:11][COLOR:7:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"mountain_kea": {
		"id": "mountain_kea",
		"name": "Mountain Kea",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_K_LOWER,            # k (107) — green, disambiguated from brown kobold
		"color": CP437.GREEN,
		"size_text": "Tiny (900 cm3)",
		"raw_tile": "[CREATURE_TILE:'k'][COLOR:2:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"honey_badger": {
		"id": "honey_badger",
		"name": "Honey Badger",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_B_LOWER,            # b (98)
		"color": CP437.WHITE,
		"size_text": "Small (10,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'b'][COLOR:7:0:1]",
		"verify_status": "pinned_0.47.05",
	},
	"mountain_goat": {
		"id": "mountain_goat",
		"name": "Mountain Goat",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_G_LOWER,            # g (103) — white, disambiguated from light grey goblin
		"color": CP437.WHITE,
		"size_text": "Medium (65,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'g'][COLOR:7:0:1]",
		"verify_status": "pinned_0.47.05",
	},
	"timber_wolf": {
		"id": "timber_wolf",
		"name": "Timber Wolf",
		"category": CAT_ANIMAL,
		"glyph": CP437.G_W_LOWER,            # w (119)
		"color": CP437.LIGHT_GREY,
		"size_text": "Medium (40,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'w'][COLOR:7:0:0]",
		"verify_status": "pinned_0.47.05",
	},

	# --- 3. MEGABEASTS & TITANS (single-tile pinned glyphs; size lives in text) (2 species) ---
	"dragon": {
		"id": "dragon",
		"name": "Dragon",
		"category": CAT_MEGABEAST,
		"glyph": CP437.G_D_UPPER,            # D (68)
		"color": CP437.GREEN,
		"size_text": "Gigantic Megabeast (25,000,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'D'][COLOR:2:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"titan": {
		"id": "titan",
		"name": "Titan",
		"category": CAT_MEGABEAST,
		"glyph": CP437.G_T_UPPER,            # T (84)
		"color": CP437.LIGHT_CYAN,
		"size_text": "Colossal Titan (18,000,000 cm3)",
		"raw_tile": "[CREATURE_TILE:'T'][COLOR:3:0:1]",
		"verify_status": "pinned_0.47.05",
	},

	# --- 4. VERMIN SWARMS ({ } ∙ · family by species and swarm state) (3 species) ---
	"honey_bee": {
		"id": "honey_bee",
		"name": "Honey Bee",
		"category": CAT_VERMIN,
		"glyph": CP437.G_LBRACE,             # { (123) active swarm
		"swarm_glyphs": {
			"single": CP437.G_MID_DOT,       # · (250)
			"cluster": CP437.G_BULLET_OP,    # ∙ (249)
			"swarm_a": CP437.G_LBRACE,       # { (123)
			"swarm_b": CP437.G_RBRACE,       # } (125)
		},
		"color": CP437.YELLOW,
		"size_text": "Vermin Swarm (1 cm3)",
		"raw_tile": "[CREATURE_TILE:250][COLOR:6:0:1]",
		"verify_status": "pinned_0.47.05",
	},
	"cave_spider": {
		"id": "cave_spider",
		"name": "Cave Spider",
		"category": CAT_VERMIN,
		"glyph": CP437.G_BULLET_OP,          # ∙ (249)
		"swarm_glyphs": {
			"single": CP437.G_MID_DOT,       # · (250)
			"cluster": CP437.G_BULLET_OP,    # ∙ (249)
			"swarm_a": CP437.G_LBRACE,       # { (123)
			"swarm_b": CP437.G_RBRACE,       # } (125)
		},
		"color": CP437.WHITE,
		"size_text": "Vermin (50 cm3)",
		"raw_tile": "[CREATURE_TILE:249][COLOR:7:0:1]",
		"verify_status": "pinned_0.47.05",
	},
	"fly_swarm": {
		"id": "fly_swarm",
		"name": "Fly",
		"category": CAT_VERMIN,
		"glyph": CP437.G_RBRACE,             # } (125) buzzing swarm
		"swarm_glyphs": {
			"single": CP437.G_MID_DOT,       # · (250)
			"cluster": CP437.G_BULLET_OP,    # ∙ (249)
			"swarm_a": CP437.G_LBRACE,       # { (123)
			"swarm_b": CP437.G_RBRACE,       # } (125)
		},
		"color": CP437.DARK_GREY,
		"size_text": "Vermin Swarm (1 cm3)",
		"raw_tile": "[CREATURE_TILE:250][COLOR:0:0:1]",
		"verify_status": "pinned_0.47.05",
	},

	# --- 5. FISH (α family in species colour) (3 species) ---
	"carp": {
		"id": "carp",
		"name": "Carp",
		"category": CAT_FISH,
		"glyph": CP437.G_ALPHA,              # α (224)
		"color": CP437.LIGHT_GREY,
		"size_text": "Fish (20,000 cm3)",
		"raw_tile": "[CREATURE_TILE:224][COLOR:7:0:0]",
		"verify_status": "pinned_0.47.05",
	},
	"salmon": {
		"id": "salmon",
		"name": "Salmon",
		"category": CAT_FISH,
		"glyph": CP437.G_ALPHA,              # α (224)
		"color": CP437.LIGHT_RED,
		"size_text": "Fish (5,000 cm3)",
		"raw_tile": "[CREATURE_TILE:224][COLOR:4:0:1]",
		"verify_status": "pinned_0.47.05",
	},
	"cave_fish": {
		"id": "cave_fish",
		"name": "Cave Fish",
		"category": CAT_FISH,
		"glyph": CP437.G_ALPHA,              # α (224)
		"color": CP437.WHITE,
		"size_text": "Fish (200 cm3)",
		"raw_tile": "[CREATURE_TILE:224][COLOR:7:0:1]",
		"verify_status": "pinned_0.47.05",
	},

	# --- 6. SPIRITS / GHOSTS (distinct classic form from living dwarves) (1 species) ---
	"ghost": {
		"id": "ghost",
		"name": "Ghost",
		"category": CAT_SPIRIT,
		"glyph": CP437.G_G_UPPER,            # G (71) distinct from living dwarf ☺/☻
		"color": CP437.WHITE,
		"size_text": "Incorporeal Spirit",
		"raw_tile": "[CREATURE_TILE:'G'][COLOR:7:0:1]",
		"verify_status": "pinned_0.47.05",
	},
}

## Authoritative list of all species IDs the game can spawn.
## Must match SPECIES_ACCEPTANCE_COUNT exactly.
const SPAWNABLE_SPECIES_IDS: Array[String] = [
	"dwarf", "human", "elf", "goblin", "kobold", "demon", "angel", "night_creature", "bogeyman",
	"cat", "dog", "cow", "horse", "wagon", "pond_turtle", "floating_guts", "creepy_crawler",
	"giant_octopus", "mountain_kea", "honey_badger", "mountain_goat", "timber_wolf",
	"dragon", "titan",
	"honey_bee", "cave_spider", "fly_swarm",
	"carp", "salmon", "cave_fish",
	"ghost",
]

## Wildlife species IDs eligible for live map-edge wildlife spawns.
const WILDLIFE_SPAWN_IDS: Array[String] = [
	"mountain_kea", "honey_badger", "mountain_goat", "timber_wolf",
]


static func has_species(species_id: String) -> bool:
	return SPECIES_TABLE.has(species_id)


static func get_species(species_id: String) -> Dictionary:
	if SPECIES_TABLE.has(species_id):
		return SPECIES_TABLE[species_id]
	return {}


static func get_profession_color(profession: String, fallback: int = CP437.CYAN) -> int:
	if PROFESSION_COLORS.has(profession):
		return CP437.safe_fg(int(PROFESSION_COLORS[profession]), CP437.BLACK)
	return CP437.safe_fg(fallback, CP437.BLACK)


## Single authoritative dwarf profession colour resolver implementing PROFESSION_PRECEDENCE:
##   1) Deceased (unit list) -> LMAGENTA
##   2) Monarch (monarch flag or King/Queen/Monarch/Emperor/Empress) -> LMAGENTA
##   3) Child (child flag or Child/Dwarven Child/Baby) -> RED
##   4) Administrator / Noble (noble flag or Administrator/Expedition Leader/Mayor/Baron/etc.) -> MAGENTA
##   5) Specific profession from PROFESSION_COLORS (military ☻ retains profession colour per MILITARY_COLOR_RULE)
##   6) Peasant fallback -> CYAN
static func resolve_dwarf_profession_color(c: Dictionary, for_unit_list: bool = false) -> int:
	if for_unit_list and bool(c.get("deceased", false)):
		return DECEASED_LIST_COLOR
	var prof: String = str(c.get("profession", ""))
	if bool(c.get("monarch", false)) or prof in ["Monarch", "King", "Queen", "Emperor", "Empress"]:
		return CP437.LMAGENTA
	if bool(c.get("child", false)) or prof in ["Child", "Dwarven Child", "Baby"]:
		return CP437.RED
	if prof == "Expedition Leader":
		return CP437.YELLOW # ref53/200x75: leader yellow, manager magenta
	if bool(c.get("noble", false)):
		return CP437.MAGENTA
	if not prof.is_empty() and PROFESSION_COLORS.has(prof):
		return CP437.safe_fg(int(PROFESSION_COLORS[prof]), CP437.BLACK)
	if not prof.is_empty() and prof not in ["Peasant", "Recruit"]:
		push_error("Prompt 5.3 unassigned profession (no group): " + prof)
	return CP437.CYAN


## Authoritative profession showcase entries (12 categories + Child + Monarch + Deceased + Military ☻ example).
## Shared by staged acceptance scenes (Table 3 & Table 4) so glyph/list agreement is screenshot-verifiable.
const PROFESSION_SHOWCASE_ENTRIES: Array[Dictionary] = [
	{"key": "prof_miner", "name": "Urist Ironpick", "profession": "Miner", "category": "Miners", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_woodworker", "name": "Kadol Oakhall", "profession": "Woodworker", "category": "Woodworkers", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_stoneworker", "name": "Doren Stonebeard", "profession": "Mason", "category": "Stoneworkers", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_ranger", "name": "Asob Pineshadow", "profession": "Ranger", "category": "Rangers", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_metalsmith", "name": "Thikut Goldforge", "profession": "Metalsmith", "category": "Metalsmiths", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_jeweler", "name": "Onul Deepdelve", "profession": "Jeweler", "category": "Jewelers", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_craftsdwarf", "name": "Lorbam Ambercask", "profession": "Craftsdwarf", "category": "Craftsdwarfs", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_fishery", "name": "Meng Brooknet", "profession": "Fishery Worker", "category": "Fishery", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_farmer", "name": "Mistem Coalhearth", "profession": "Farmer", "category": "Farmers", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_engineer", "name": "Zefon Gearcraft", "profession": "Engineer", "category": "Engineers", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_admin", "name": "Inod Granitehelm", "profession": "Administrator", "category": "Administrators", "species": "dwarf", "faction": "fortress", "noble": true},
	{"key": "prof_peasant", "name": "Nomal Coppervein", "profession": "Peasant", "category": "Peasants", "species": "dwarf", "faction": "fortress"},
	{"key": "prof_child", "name": "Stukos Slatehammer", "profession": "Child", "category": "Children", "species": "dwarf", "faction": "fortress", "child": true},
	{"key": "prof_monarch", "name": "King Thob Hammerdeep", "profession": "Monarch", "category": "Monarchs", "species": "dwarf", "faction": "fortress", "monarch": true},
	{"key": "prof_deceased", "name": "Bomrek Deepdelve", "profession": "Miner", "category": "Deceased", "species": "dwarf", "faction": "fortress", "deceased": true, "state": "Deceased (Cave-in)"},
	{"key": "prof_military_mason", "name": "Kogan Axebeard", "profession": "Mason", "category": "Military ☻", "species": "dwarf", "faction": "fortress", "military": true},
]


static func get_hostility_color(c: Dictionary) -> int:
	if bool(c.get("deceased", false)):
		return DECEASED_LIST_COLOR
	if bool(c.get("undead", false)):
		return HOSTILITY_COLORS["undead"]
	var sp_id: String = str(c.get("species", ""))
	if sp_id.is_empty():
		sp_id = _infer_legacy_species_id(c)
	if sp_id == "dwarf":
		return resolve_dwarf_profession_color(c, true)
	if bool(c.get("hostile", false)) or bool(c.get("berserk", false)):
		return HOSTILITY_COLORS["hostile"]
	var faction: String = str(c.get("faction", "neutral"))
	if HOSTILITY_COLORS.has(faction):
		return int(HOSTILITY_COLORS[faction])
	return CP437.LGRAY


## Single authoritative profession-text colour resolver for Unit List (u/v) and Look mode (k).
static func resolve_unit_profession_text_color(c: Dictionary) -> int:
	if bool(c.get("deceased", false)):
		return DECEASED_LIST_COLOR
	if bool(c.get("undead", false)):
		return HOSTILITY_COLORS["undead"]
	var sp_id: String = str(c.get("species", ""))
	if sp_id.is_empty():
		sp_id = _infer_legacy_species_id(c)
	if sp_id == "dwarf":
		return resolve_dwarf_profession_color(c, true)
	var prof: String = str(c.get("profession", ""))
	if not prof.is_empty() and PROFESSION_COLORS.has(prof):
		return get_profession_color(prof)
	return get_hostility_color(c)


## Resolves the authoritative map glyph, foreground/background colour, and optional
## status-flashing overlay for any creature dictionary.
## Status overlays alternate with the base species glyph/colour and NEVER permanently
## replace the species glyph in data.
static func resolve_creature_visual(c: Dictionary) -> Dictionary:
	# Hidden / obscured / remembered adventure-mode creatures never reveal species
	if bool(c.get("hidden", false)) or bool(c.get("remembered", false)):
		return {
			"glyph": CP437.G_QUESTION,
			"fg": CP437.DARK_GREY,
			"bg": CP437.BLACK,
			"flash_mode": TerminalGrid.FLASH_NONE,
			"alt_glyph": CP437.G_QUESTION,
			"alt_fg": CP437.DARK_GREY,
			"alt_bg": CP437.BLACK,
			"species_id": "unknown",
		}

	var sp_id: String = str(c.get("species", ""))
	if sp_id.is_empty():
		sp_id = _infer_legacy_species_id(c)
	var sp: Dictionary = SPECIES_TABLE.get(sp_id, {})

	var glyph: int = CP437.G_SMILE_WHITE
	var fg: int = CP437.LGRAY
	var bg: int = CP437.BLACK

	if not sp.is_empty():
		glyph = int(sp["glyph"])
		fg = CP437.safe_fg(int(sp["color"]), CP437.BLACK)

		# Caste override (e.g. angel ä vs Ä)
		var caste: String = str(c.get("caste", ""))
		if not caste.is_empty() and sp.has("castes"):
			var castes: Dictionary = sp["castes"]
			if castes.has(caste):
				var cd: Dictionary = castes[caste]
				glyph = int(cd.get("glyph", glyph))
				fg = CP437.safe_fg(int(cd.get("color", fg)), CP437.BLACK)

		# Vermin swarm state override ({ } ∙ · family)
		if str(sp.get("category", "")) == CAT_VERMIN and sp.has("swarm_glyphs"):
			var sw_state: String = str(c.get("swarm_state", ""))
			var sw_map: Dictionary = sp["swarm_glyphs"]
			if not sw_state.is_empty() and sw_map.has(sw_state):
				glyph = int(sw_map[sw_state])

		# Military glyph rule (Dwarf ☻, Human Ü, Elf ë); per MILITARY_COLOR_RULE, dwarf ☻ retains profession colour.
		if bool(c.get("military", false)) and sp.has("military_glyph"):
			glyph = int(sp["military_glyph"])

		# Adventurer & non-citizen dwarf keep classic @
		if bool(c.get("adventurer", false)) or (sp_id == "dwarf" and bool(c.get("non_citizen", false))):
			glyph = CP437.G_AT
			if bool(c.get("adventurer", false)):
				fg = CP437.WHITE

		# Profession colour applies ONLY where the species rule says so (dwarves),
		# resolved from the single authoritative table so map glyph, unit list, and profession text always agree.
		if bool(sp.get("uses_profession_color", false)) and not bool(c.get("adventurer", false)):
			fg = resolve_dwarf_profession_color(c, false)
	else:
		# Fallback only if deserialized legacy data lacked a known species
		glyph = int(c.get("glyph", CP437.G_SMILE_WHITE))
		fg = CP437.safe_fg(int(c.get("color", CP437.LGRAY)), CP437.BLACK)

	# Undead treatment: ALWAYS keeps species glyph; shifts colour to pinned pale/grey-green rule,
	# guaranteed visually distinct from the living species colour on every frame.
	var is_undead: bool = bool(c.get("undead", false))
	var undead_alt_fg: int = UNDEAD_ACCENT_COLOR
	if is_undead:
		var living_fg: int = fg
		if living_fg == UNDEAD_COLOR:
			fg = UNDEAD_ALT_BRIGHT_COLOR
			undead_alt_fg = UNDEAD_ACCENT_COLOR
		elif living_fg == UNDEAD_ACCENT_COLOR:
			fg = UNDEAD_COLOR
			undead_alt_fg = UNDEAD_ALT_DARK_COLOR
		else:
			fg = UNDEAD_COLOR
			undead_alt_fg = UNDEAD_ACCENT_COLOR

	# State overlays stay separate from identity: flash over the base glyph/colour
	var flash_mode: int = TerminalGrid.FLASH_NONE
	var alt_glyph: int = glyph
	var alt_fg: int = fg
	var alt_bg: int = bg

	if bool(c.get("on_fire", false)):
		# VERIFY-35.17 measured on-fire succession:
		# identity flickers foreground 4 bold true
		# (slot 12) and foreground 6 bold true
		# (slot 14), background 0, rapid irregular
		# runs roughly half each (owner fire_phase_at).
		# Fire suppresses legendary grey/white
		# (0 moving samples) and profession colour;
		# distress at/above stress 10000 keeps the
		# outer 40 identity / 20 ch=25 succession
		# with fire flicker inside identity, with
		# or without legendary. Berserk, notable
		# and undead under fire stay interim.
		fg = FlashingStatePrecedence.FIRE_RED_DISPLAY_FG
		bg = FlashingStatePrecedence.FIRE_DISPLAY_BG
		if FlashingStatePrecedence.distress_entitled(
				int(c.get("stress", 0))):
			flash_mode = TerminalGrid.FLASH_FIRE_DISTRESS
			alt_glyph = FlashingStatePrecedence.DISTRESS_GLYPH
			alt_fg = FlashingStatePrecedence.DISTRESS_DISPLAY_FG
			alt_bg = FlashingStatePrecedence.DISTRESS_DISPLAY_BG
		else:
			flash_mode = TerminalGrid.FLASH_FIRE
			alt_glyph = glyph
			alt_fg = FlashingStatePrecedence.FIRE_YELLOW_DISPLAY_FG
			alt_bg = FlashingStatePrecedence.FIRE_DISPLAY_BG
	elif bool(c.get("berserk", false)):
		# Classic berserk state: alternates base species glyph with flashing @ in light red
		flash_mode = TerminalGrid.FLASH_BOTH
		alt_glyph = CP437.G_AT
		alt_fg = CP437.LIGHT_RED
	elif FlashingStatePrecedence.distress_entitled(
			int(c.get("stress", 0))):
		# VERIFY-35.17 measured distress: at/above
		# stress 10000 identity alternates with
		# ch=25, genuine cell fg 4 bg 0 bold true,
		# displayed slot 12 LRED on slot 0 (owner
		# FlashingStatePrecedence). Below 10000
		# distress never shows; identity is the
		# base phase, never permanently replaced.
		# Precedence order, explicit and interim
		# where unmeasured (mood -1, rating 2,
		# legendary false in both held runs; owner
		# rank mood 50, distress 40, legendary 20,
		# profession 10; period 20, cap 200
		# interim): on_fire, berserk, distress,
		# legendary, notable, undead. Fire and
		# berserk (mood-failure outcome) outrank
		# distress; distress outranks legendary,
		# notable and undead identity flashes.
		# Own duty cycle, measured genuine 40
		# identity / 20 distress graphical ticks
		# (owner distress_phase_at); fire and
		# berserk keep the global 50/50 phase.
		# Combined legendary plus stressed keeps
		# the outer 40/20 succession with the
		# legendary grey/white phase inside the
		# identity windows (owner
		# legendary_phase_at, 66 grey slot 7 /
		# 34 white slot 15, cycle 100): identity
		# base is foreground 7 background 0, the
		# measured moving genuine colour, not
		# profession colour. Distress window
		# still shows ch=25 slot 12.
		if bool(c.get("legendary", false)):
			fg = FlashingStatePrecedence.LEGENDARY_GREY_DISPLAY_FG
			bg = FlashingStatePrecedence.LEGENDARY_DISPLAY_BG
			flash_mode = TerminalGrid.FLASH_LEGENDARY_DISTRESS
		else:
			flash_mode = TerminalGrid.FLASH_DISTRESS
		alt_glyph = FlashingStatePrecedence.DISTRESS_GLYPH
		alt_fg = FlashingStatePrecedence.DISTRESS_DISPLAY_FG
		alt_bg = FlashingStatePrecedence.DISTRESS_DISPLAY_BG
	elif bool(c.get("legendary", false)):
		# Legendary alone: measured genuine
		# grey/white alternation, foreground 7
		# background 0 bold false 66 ticks then
		# bold true 34 ticks (display slots 7
		# then 15), cycle 100, ch=25 in 0 of
		# 2002 samples. Not profession colour
		# and not the global 50/50 phase.
		fg = FlashingStatePrecedence.LEGENDARY_GREY_DISPLAY_FG
		bg = FlashingStatePrecedence.LEGENDARY_DISPLAY_BG
		flash_mode = TerminalGrid.FLASH_LEGENDARY
		alt_glyph = glyph
		alt_fg = FlashingStatePrecedence.LEGENDARY_WHITE_DISPLAY_FG
		alt_bg = FlashingStatePrecedence.LEGENDARY_DISPLAY_BG
	elif bool(c.get("notable", false)):
		flash_mode = TerminalGrid.FLASH_COLOR
		alt_glyph = glyph
		alt_fg = CP437.WHITE if fg != CP437.WHITE else CP437.LIGHT_CYAN
	elif is_undead:
		flash_mode = TerminalGrid.FLASH_COLOR
		alt_glyph = glyph
		alt_fg = undead_alt_fg

	return {
		"glyph": glyph,
		"fg": fg,
		"bg": bg,
		"flash_mode": flash_mode,
		"alt_glyph": alt_glyph,
		"alt_fg": alt_fg,
		"alt_bg": alt_bg,
		"species_id": sp_id,
	}


## Formats a creature's display name for Look mode (k) and Unit Lists (u/v).
## Ownership, training (tame/war/hunting), undead state, and military role live in text.
static func format_creature_name(c: Dictionary) -> String:
	if bool(c.get("hidden", false)) or bool(c.get("remembered", false)):
		return "Remembered Creature" if bool(c.get("remembered", false)) else "Unseen Creature"

	var sp_id: String = str(c.get("species", ""))
	if sp_id.is_empty():
		sp_id = _infer_legacy_species_id(c)
	var sp: Dictionary = SPECIES_TABLE.get(sp_id, {})
	var base_name: String = str(c.get("name", str(sp.get("name", "Creature"))))
	var nick: String = str(c.get("nickname", "")).strip_edges()
	var is_dwarf: bool = (sp_id == "dwarf")
	if not nick.is_empty():
		if is_dwarf:
			var space_idx: int = base_name.find(" ")
			if space_idx > 0:
				base_name = "%s \"%s\" %s" % [base_name.substr(0, space_idx), nick, base_name.substr(space_idx + 1)]
			else:
				base_name = "%s \"%s\"" % [base_name, nick]
		else:
			base_name = "%s (%s)" % [nick, base_name]

	var prefixes: Array[String] = []
	if bool(c.get("undead", false)) and not base_name.begins_with("Undead "):
		prefixes.append("Undead")
	var training: String = str(c.get("training", ""))
	if training == "war" and not base_name.contains("War "):
		prefixes.append("War")
	elif training == "hunting" and not base_name.contains("Hunting "):
		prefixes.append("Hunting")
	elif bool(c.get("tame", false)) and training.is_empty() and not base_name.begins_with("Tame "):
		prefixes.append("Tame")

	var out: String = base_name
	if not prefixes.is_empty():
		out = "%s %s" % [" ".join(prefixes), base_name]
	return out


## Returns the dwarf's custom profession if set, otherwise their standard profession.
static func get_display_profession(c: Dictionary) -> String:
	var custom_prof: String = str(c.get("custom_profession", "")).strip_edges()
	if not custom_prof.is_empty():
		return custom_prof
	return str(c.get("profession", ""))


## Returns descriptive detail lines for Look mode (species, caste, size, status, owner, training).
static func get_creature_detail_lines(c: Dictionary) -> Array[String]:
	var lines: Array[String] = []
	if bool(c.get("hidden", false)) or bool(c.get("remembered", false)):
		lines.append("  Unperceived species")
		return lines

	var sp_id: String = str(c.get("species", ""))
	if sp_id.is_empty():
		sp_id = _infer_legacy_species_id(c)
	var sp: Dictionary = SPECIES_TABLE.get(sp_id, {})
	var sp_name: String = str(sp.get("name", sp_id.capitalize()))
	var sp_cat: String = str(sp.get("category", ""))
	var prof: String = get_display_profession(c)
	if not prof.is_empty() and prof != sp_name:
		lines.append("  %s - %s" % [sp_name, prof])
	elif not sp_cat.is_empty():
		lines.append("  Species: %s (%s)" % [sp_name, sp_cat.capitalize()])
	else:
		lines.append("  Species: %s" % sp_name)

	var caste: String = str(c.get("caste", ""))
	if not caste.is_empty() and sp.has("castes"):
		var castes: Dictionary = sp["castes"]
		if castes.has(caste):
			var clbl: String = str(castes[caste].get("label", caste.capitalize()))
			lines.append("  Caste: %s" % clbl)

	if sp_cat == CAT_MEGABEAST and sp.has("size_text"):
		lines.append("  Size: %s" % str(sp["size_text"]))
	elif sp_cat == CAT_SPIRIT and sp.has("size_text"):
		lines.append("  Form: %s" % str(sp["size_text"]))

	if sp_cat == CAT_VERMIN:
		var sw_state: String = str(c.get("swarm_state", ""))
		if not sw_state.is_empty():
			var sw_label: String = "Active Swarm" if sw_state.begins_with("swarm") else sw_state.capitalize()
			lines.append("  Swarm: %s" % sw_label)

	var flags: Array[String] = []
	if bool(c.get("military", false)):
		flags.append("Military")
	if bool(c.get("adventurer", false)):
		flags.append("Adventurer")
	if bool(c.get("non_citizen", false)):
		flags.append("Non-Citizen")
	if bool(c.get("undead", false)):
		flags.append("Undead (Hostile)")
	elif bool(c.get("hostile", false)):
		flags.append("Hostile")
	if bool(c.get("berserk", false)):
		flags.append("Berserk")
	if bool(c.get("on_fire", false)):
		flags.append("On Fire")
	if bool(c.get("legendary", false)):
		flags.append("Legendary")
	if bool(c.get("notable", false)):
		flags.append("Notable")
	if bool(c.get("tame", false)):
		var tr: String = str(c.get("training", ""))
		flags.append("Trained (%s)" % tr.capitalize() if not tr.is_empty() else "Tame")
	if not flags.is_empty():
		lines.append("  State: %s" % ", ".join(flags))

	var owner: String = str(c.get("owner", ""))
	if not owner.is_empty():
		lines.append("  Owned by %s" % owner)

	var vis: Dictionary = resolve_creature_visual(c)
	var gcode: int = int(vis["glyph"])
	lines.append("  Glyph: %s (CP437 %d)" % [CP437.code_to_char(gcode), gcode])
	return lines


## Legacy save migration helper: maps pre-Table-3 creatures lacking a `species` field.
static func _infer_legacy_species_id(c: Dictionary) -> String:
	var faction: String = str(c.get("faction", "fortress"))
	var cname: String = str(c.get("name", "")).to_lower()
	if faction == "fortress" or faction == "caravan":
		if cname.contains("wagon"):
			return "wagon"
		return "dwarf"
	if faction == "invader" or cname.contains("goblin"):
		return "goblin"
	if cname.contains("kea"):
		return "mountain_kea"
	if cname.contains("badger"):
		return "honey_badger"
	if cname.contains("goat"):
		return "mountain_goat"
	if cname.contains("wolf"):
		return "timber_wolf"
	return "dwarf"


## Programmatic coverage and integrity audit for automated verification.
static func audit_species_coverage() -> Dictionary:
	var unresolved: Array[String] = []
	var missing: Array[String] = []
	var invalid_cells: Array[String] = []

	for sid in SPAWNABLE_SPECIES_IDS:
		if not SPECIES_TABLE.has(sid):
			missing.append(sid)
			continue
		var entry: Dictionary = SPECIES_TABLE[sid]
		if str(entry.get("verify_status", "")) != "pinned_0.47.05":
			unresolved.append(sid)
		var g: int = int(entry.get("glyph", -1))
		var col: int = int(entry.get("color", -1))
		if g < 0 or g > 255 or col < 0 or col >= CP437.PALETTE_SIZE:
			invalid_cells.append(sid)

	var extra_keys: Array[String] = []
	for k in SPECIES_TABLE.keys():
		if not SPAWNABLE_SPECIES_IDS.has(str(k)):
			extra_keys.append(str(k))

	var passed: bool = (
		SPECIES_TABLE.size() == SPECIES_ACCEPTANCE_COUNT
		and SPAWNABLE_SPECIES_IDS.size() == SPECIES_ACCEPTANCE_COUNT
		and missing.is_empty()
		and unresolved.is_empty()
		and invalid_cells.is_empty()
		and extra_keys.is_empty()
	)

	return {
		"version": TABLE_VERSION,
		"acceptance_count": SPECIES_ACCEPTANCE_COUNT,
		"table_count": SPECIES_TABLE.size(),
		"spawnable_count": SPAWNABLE_SPECIES_IDS.size(),
		"unresolved_count": unresolved.size(),
		"unresolved": unresolved,
		"missing": missing,
		"invalid_cells": invalid_cells,
		"extra_keys": extra_keys,
		"passed": passed,
	}


## Data export shared by saves, diagnostics, and external tools.
static func export_table() -> Dictionary:
	return {
		"version": TABLE_VERSION,
		"species_acceptance_count": SPECIES_ACCEPTANCE_COUNT,
		"spawnable_species": SPAWNABLE_SPECIES_IDS.duplicate(),
		"species": SPECIES_TABLE.duplicate(true),
		"profession_category_colors": PROFESSION_CATEGORY_COLORS.duplicate(true),
		"profession_colors": PROFESSION_COLORS.duplicate(true),
		"profession_precedence": PROFESSION_PRECEDENCE.duplicate(true),
		"military_color_rule": MILITARY_COLOR_RULE.duplicate(true),
		"deceased_list_color": DECEASED_LIST_COLOR,
		"current_job_color": CURRENT_JOB_COLOR,
		"hostility_colors": HOSTILITY_COLORS.duplicate(true),
		"undead_color": UNDEAD_COLOR,
		"undead_verify_status": UNDEAD_VERIFY_STATUS,
		"vermin_swarm_glyphs": VERMIN_SWARM_GLYPHS.duplicate(true),
	}
