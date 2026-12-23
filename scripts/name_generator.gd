class_name NameGenerator
extends RefCounted

# Explicit preloads: no global class cache in fresh archive.
const TextEntry = preload("res://scripts/text_entry.gd")
const SeededRng = preload("res://scripts/seeded_rng.gd")

## Deterministic Seeded Dwarf Fortress 0.47.05-style Language & Naming Generator.
##
## Guarantees:
##   - Uses ONLY SeededRng (never global randi/randf/RandomNumberGenerator).
##   - Produces authentic Dwarven/fantasy compound names for fortresses, groups,
##     worlds, sites, artifacts, squads, burrows, locations, patrol routes, and dwarves.
##   - Never produces placeholder text, lorem ipsum, or numbered defaults like "Squad 1".
##   - All outputs are clamped to their pinned TextEntry.FIELD_SPECS max_len.

const FORTRESS_PREFIXES: Array[String] = [
	"Granite", "Copper", "Iron", "Anvil", "Hammer", "Gold", "Ember", "Magma",
	"Obsidian", "Flint", "Slate", "Amber", "Opal", "Torch", "Boat", "Shield",
	"Pick", "Delve", "Stone", "Crag", "Coal", "Ore", "Bronze", "Silver",
]

const FORTRESS_SUFFIXES: Array[String] = [
	"hold", "deep", "hearth", "spire", "vault", "forge", "gate", "hall",
	"murdered", "beards", "peak", "delve", "helm", "watch", "crest", "keep",
	"works", "bastion", "cavern", "hollow", "crown", "shaft", "ridge", "maw",
]

const GROUP_ADJECTIVES: Array[String] = [
	"Copper", "Iron", "Granite", "Golden", "Gilded", "Sooty", "Deep", "Stout",
	"Obsidian", "Molten", "Ashen", "Ochre", "Brazen", "Crimson", "Stalwart", "Pale",
]

const GROUP_NOUNS: Array[String] = [
	"Beards", "Hammers", "Picks", "Anvils", "Shields", "Delvers", "Miners",
	"Axes", "Forges", "Torches", "Helms", "Masons", "Vessels", "Sparks",
]

const GROUP_OF_NOUNS: Array[String] = [
	"Granite", "Embers", "Copper", "Iron", "Obsidian", "Stone", "Gold",
	"Hammers", "Anvils", "Torches", "Caverns", "Peaks", "Casks", "Flint",
]

const SQUAD_ADJECTIVES: Array[String] = [
	"Iron", "Copper", "Granite", "Ember", "Deep", "Obsidian", "Stout", "Bronze",
	"Silver", "Flint", "Ashen", "Crimson", "Torch", "Molten", "Slate", "Brazen",
]

const SQUAD_NOUNS: Array[String] = [
	"Axes", "Hammers", "Shields", "Picks", "Guard", "Blades", "Spears",
	"Maces", "Watch", "Helms", "Fists", "Bolts", "Vanguard", "Wardens",
]

const BURROW_ADJECTIVES: Array[String] = [
	"Inner", "Deep", "Lower", "Upper", "Granite", "Safe", "Hearth", "Forge",
	"Vault", "Gate", "North", "South", "Eastern", "Western", "Stone", "Torch",
]

const BURROW_NOUNS: Array[String] = [
	"Hold", "Refuge", "Ward", "Hall", "Vault", "Shelter", "Keep", "Delve",
	"Sanctum", "Quarter", "Hollow", "Chamber",
]

const LOCATION_ADJECTIVES: Array[String] = [
	"Amber", "Golden", "Copper", "Iron", "Warm", "Sooty", "Gilded", "Deep",
	"Foaming", "Carved", "Smoky", "Gleaming", "Stout", "Quiet", "Opal", "Bronze",
]

const LOCATION_NOUNS: Array[String] = [
	"Cask", "Anvil", "Tankard", "Hearth", "Pick", "Lantern", "Crown", "Goblet",
	"Hammer", "Mug", "Spire", "Tome", "Chalice", "Keg", "Pillar", "Gem",
]

const ROUTE_ADJECTIVES: Array[String] = [
	"North", "South", "East", "West", "Outer", "Inner", "Deep", "Upper",
	"Cavern", "Gate", "Rampart", "Ridge", "Bridge", "Vault", "River", "Cliff",
]

const ROUTE_NOUNS: Array[String] = [
	"Watch", "Patrol", "Circuit", "Sweep", "March", "Beat", "Round", "Guard",
]

const WORLD_PREFIXES: Array[String] = [
	"Realm", "Continent", "Lands", "World", "Expanse", "Dominion", "Peaks", "Vales",
]

const WORLD_THEMES: Array[String] = [
	"Granite", "Embers", "Copper", "Obsidian", "Storms", "Echoes", "Spires",
	"Caverns", "Iron", "Amber", "Shadows", "Hammers", "Ores", "Torches",
]

const DWARF_FIRST_NAMES: Array[String] = [
	"Urist", "Kogan", "Doren", "Thikut", "Rith", "Mistem", "Bomrek", "Zefon",
	"Asob", "Inod", "Kadol", "Lorbam", "Meng", "Nomal", "Onul", "Stukos",
	"Alath", "Dakost", "Erush", "Morul", "Oddom", "Rakust", "Sodel", "Tobul",
]

# Native-language compounds only (genuine staged: Kivishardes).
const DWARF_SURNAMES: Array[String] = [
	"Kivishardes", "Lorbamthikut", "Bomrekdoren", "Mistemkogan",
	"Rakustvabok", "Zuntirsazir", "Akithlaltur", "Stinthadokbod",
	"Ushrirthikut", "Kadollorbam", "Dorenmistem", "Vabokrakust",
	"Sazirkadol", "Lalturbomrek", "Okbodakith", "Thikutlorbam",
]

const DWARVEN_ROOTS: Array[String] = [
	"Kogan", "Ushrir", "Kadol", "Bomrek", "Stinthad", "Akith", "Sazir", "Laltur",
	"Doren", "Thikut", "Zuntir", "Vabok", "Okbod", "Rakust", "Mistem", "Lorbam",
]

const ARTIFACT_ADJECTIVES: Array[String] = [
	"Gleaming", "Searing", "Ancient", "Unbroken", "Resonant", "Gilded",
	"Forged", "Radiant", "Deep", "Stalwart",
]

const ARTIFACT_NOUNS: Array[String] = [
	"Crown", "Hammer", "Pick", "Anvil", "Shield", "Helm", "Goblet", "Axe", "Ring", "Scepter",
]


static func _clamp_field(field_id: String, raw: String) -> String:
	return raw.substr(0, TextEntry.get_max_len(field_id))


static func generate_fortress_name(rng: SeededRng) -> String:
	var p: String = str(rng.pick(FORTRESS_PREFIXES))
	var s: String = str(rng.pick(FORTRESS_SUFFIXES))
	if p.to_lower() == s.to_lower():
		s = "hold"
	return _clamp_field("fortress_name", p + s)


## Genuine embark names are a native (Dwarven) name plus a distinct
## translated name; the welcome screen prints both (audit18 found
## ours printing the same name twice). Word-list composition is
## interim behind VERIFY-208; the two-form split is pinned.
static func generate_fortress_native_name(rng: SeededRng, translated: String) -> String:
	var r1: String = str(rng.pick(DWARVEN_ROOTS))
	var r2: String = str(rng.pick(DWARVEN_ROOTS))
	if r2 == r1:
		r2 = "Zas"
	var out := "%s %s" % [r1, r2]
	if out.to_lower() == translated.strip_edges().to_lower():
		out += " Zas"
	return _clamp_field("fortress_name", out)


static func generate_group_name(rng: SeededRng) -> String:
	var style: int = rng.next_int(0, 2)
	var out: String = ""
	if style == 0:
		out = "The %s %s" % [str(rng.pick(GROUP_ADJECTIVES)), str(rng.pick(GROUP_NOUNS))]
	elif style == 1:
		out = "The Guild of %s" % str(rng.pick(GROUP_OF_NOUNS))
	else:
		out = "The %s of %s" % [str(rng.pick(GROUP_NOUNS)), str(rng.pick(GROUP_OF_NOUNS))]
	return _clamp_field("group_name", out)


static func generate_world_name(rng: SeededRng) -> String:
	var out: String = "The %s of %s" % [str(rng.pick(WORLD_PREFIXES)), str(rng.pick(WORLD_THEMES))]
	return _clamp_field("world_name", out)


static func generate_squad_name(rng: SeededRng) -> String:
	var out: String = "The %s %s" % [str(rng.pick(SQUAD_ADJECTIVES)), str(rng.pick(SQUAD_NOUNS))]
	return _clamp_field("squad_name", out)


static func generate_burrow_name(rng: SeededRng) -> String:
	var out: String = "The %s %s" % [str(rng.pick(BURROW_ADJECTIVES)), str(rng.pick(BURROW_NOUNS))]
	return _clamp_field("burrow_name", out)


static func generate_location_name(rng: SeededRng) -> String:
	var style: int = rng.next_int(0, 1)
	var out: String = ""
	if style == 0:
		out = "The %s %s" % [str(rng.pick(LOCATION_ADJECTIVES)), str(rng.pick(LOCATION_NOUNS))]
	else:
		out = "The Hall of %s" % str(rng.pick(GROUP_OF_NOUNS))
	return _clamp_field("location_name", out)


static func generate_patrol_route_name(rng: SeededRng) -> String:
	var out: String = "%s %s" % [str(rng.pick(ROUTE_ADJECTIVES)), str(rng.pick(ROUTE_NOUNS))]
	return _clamp_field("patrol_route_name", out)


static func generate_dwarf_name(rng: SeededRng) -> String:
	var out: String = "%s %s" % [str(rng.pick(DWARF_FIRST_NAMES)), str(rng.pick(DWARF_SURNAMES))]
	return _clamp_field("adventurer_name", out)


static func generate_artifact_name(rng: SeededRng) -> String:
	var r1: String = str(rng.pick(DWARVEN_ROOTS))
	var r2: String = str(rng.pick(DWARVEN_ROOTS))
	var adj: String = str(rng.pick(ARTIFACT_ADJECTIVES))
	var noun: String = str(rng.pick(ARTIFACT_NOUNS))
	return "%s-%s, the %s %s" % [r1, r2, adj, noun]


## Classic DF 0.47.05 MADE_ARTIFACT shows ONLY the untranslated Dwarven artifact name
## (e.g., "Lonsust Stato"), with NO English translation appended.
static func generate_untranslated_artifact_name(rng: SeededRng) -> String:
	var r1: String = str(rng.pick(DWARVEN_ROOTS))
	var r2: String = str(rng.pick(DWARVEN_ROOTS))
	if r2 == r1:
		r2 = "Stato"
	return "%s %s" % [r1, r2]


static func generate_for_field(field_id: String, rng: SeededRng) -> String:
	match field_id:
		"fortress_name":
			return generate_fortress_name(rng)
		"group_name":
			return generate_group_name(rng)
		"world_name":
			return generate_world_name(rng)
		"squad_name":
			return generate_squad_name(rng)
		"burrow_name":
			return generate_burrow_name(rng)
		"location_name":
			return generate_location_name(rng)
		"patrol_route_name":
			return generate_patrol_route_name(rng)
		"adventurer_name":
			return generate_dwarf_name(rng)
	return ""
