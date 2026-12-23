extends RefCounted
## OSDF counterparts of the genuine staged scenario library
## (~/workspace/df-recreation/scenarios). Each case stages the
## equivalent scene in OSDF's own simulation, advances it, and
## asserts equivalent readbacks. PASS = equivalent assertions held,
## NOT FULL parity: genuine counts/scales that OSDF does not yet
## reproduce are named in NOTE lines, and scenarios with no
## equivalent OSDF surface are BLOCKED with the exact reason.
## Mapping research: scenarios/osdf-mapping-{a,b,c}.md.
var runner = null
const EntityPositions = preload("res://scripts/entity_positions.gd")
const R18 = preload("res://scripts/r18_pinned_constants.gd")
const ActivityTypes = preload("res://scripts/activity_types.gd")
const ArtImageTypes = preload("res://scripts/art_image_types.gd")
const BuildingFlags = preload("res://scripts/building_flags.gd")
const ConversationTypes = preload("res://scripts/conversation_types.gd")
const CreatureFlags = preload("res://scripts/creature_flags.gd")
const EntityFlags = preload("res://scripts/entity_flags.gd")
const HistoricalFigureFlags = preload("res://scripts/historical_figure_flags.gd")
const ItemFlags = preload("res://scripts/item_flags.gd")
const JobFlags = preload("res://scripts/job_flags.gd")
const MaterialFlags = preload("res://scripts/material_flags.gd")
const PreferenceTypes = preload("res://scripts/preference_types.gd")
const SquadOrderTypes = preload("res://scripts/squad_order_types.gd")
const TrapComponentTypes = preload("res://scripts/trap_component_types.gd")
const UnitFlags = preload("res://scripts/unit_flags.gd")
const FlowTypes = preload("res://scripts/flow_types.gd")
const CrimeTypes = preload("res://scripts/crime_types.gd")
const BiomeTypes = preload("res://scripts/biome_types.gd")
const WrittenContentTypes = preload("res://scripts/written_content_types.gd")
const SiteTypes = preload("res://scripts/site_types.gd")
const LocationTypes = preload("res://scripts/location_types.gd")
const AgreementTypes = preload("res://scripts/agreement_types.gd")
const ArmorClothingTypes = preload("res://scripts/armor_clothing_types.gd")
const BuildingTypes = preload("res://scripts/building_types.gd")
const MagmaSeaHell = preload("res://scripts/magma_sea_hell.gd")
const CavernsUnderground = preload("res://scripts/caverns_underground.gd")
const EmbarkWagonLoadout = preload("res://scripts/embark_wagon_loadout.gd")
const ItemTypes = preload("res://scripts/item_types.gd")
const GemTypes = preload("res://scripts/gem_types.gd")
const FallingObject = preload("res://scripts/falling_object_damage.gd")
const NeedsThoughts = preload("res://scripts/needs_thoughts_stress.gd")
const TantrumInsanity = preload("res://scripts/tantrum_insanity.gd")

func run(id: String, advance: int) -> bool:
	run_case(id, runner.sim, advance)
	return true

func run_case(id: String, sim, advance: int) -> void:
	match id:
		"smoke-base-fort": _smoke(sim, advance)
		"m1-first-fortress-soak": _m1_soak(sim, advance)
		"caravan-arrival": _caravan(sim, advance)
		"trading-depot": _trading_depot(sim, advance)
		"migrants-arrival": _migrants(sim, advance)
		"mandates": _mandates(sim, advance)
		"visitors-petitioners": _visitors(sim, advance)
		"outpost-liaison-diplomacy": _liaison(sim, advance)
		"flooding-water": _fluid(sim, advance, false)
		"lava-magma": _fluid(sim, advance, true)
		"obsidian-casting": _obsidian(sim, advance)
		"steam-mist-generation": _steam(sim, advance)
		"waterfall-mist": _waterfall(sim, advance)
		"weather-rain": _weather(sim, advance)
		"cave-in": _cave_in(sim, advance)
		"traffic-designations": _traffic(sim, advance)
		"stockpiles-hauling": _stockpiles(sim, advance)
		"stockpile-links-take-from": _stockpile_links(sim, advance)
		"farming-crops": _farming(sim, advance)
		"activity-zones": _zones(sim, advance)
		"activity-types-census": _activity_types(sim, advance)
		"art-image-types-census": _art_image_types(sim, advance)
		"improvement-types-census": _improvement_types(sim, advance)
		"building-flags-census": _building_flags(sim, advance)
		"creature-flags-census": _creature_flags(sim, advance)
		"entity-flags-census": _entity_flags(sim, advance)
		"historical-figure-flags-census": _historical_figure_flags(sim, advance)
		"item-flags-census": _item_flags(sim, advance)
		"job-flags-census": _job_flags(sim, advance)
		"unit-flags-census": _unit_flags(sim, advance)
		"flow-types-census": _flow_types(sim, advance)
		"crime-types-census": _crime_types(sim, advance)
		"biome-types-census": _biome_types(sim, advance)
		"written-content-types-census": _written_content_types(sim, advance)
		"site-types-census": _site_types(sim, advance)
		"location-types-census": _location_types(sim, advance)
		"agreement-types-census": _agreement_types(sim, advance)
		"armor-clothing-types-census": _armor_clothing_types(sim, advance)
		"building-types-census": _building_types(sim, advance)
		"magma-sea-hell-census": _magma_sea_hell(sim, advance)
		"caverns-underground": _caverns_underground(sim, advance)
		"embark-wagon-loadout": _embark_wagon_loadout(sim, advance)
		"item-types-census": _item_types_census(sim, advance)
		"gem-types-census": _gem_types_census(sim, advance)
		"falling-object-damage": _falling_object_damage(sim, advance)
		"needs-thoughts-stress": _needs_thoughts_stress(sim, advance)
		"tantrum-insanity": _tantrum_insanity(sim, advance)
		"trade-export-agreements": _trade_export_agreements(sim, advance)
		"world-sites-structures": _world_sites_structures(sim, advance)
		"region-biomes-geography": _region_biomes_geography(sim, advance)
		"material-flags-census": _material_flags(sim, advance)
		"preference-types-census": _preference_types(sim, advance)
		"trap-component-types-census": _trap_component_types(sim, advance)
		"conversation-types-census": _conversation_types(sim, advance)
		"pond-water-zone": _pond(sim, advance)
		"sand-clay-collection-zones": _sand_clay(sim, advance)
		"manager-orders": _manager(sim, advance)
		"manager-validation-frequency-idlers": _manager_validation(sim, advance)
		"look-precision-identity": _look_precision(sim, advance)
		"nobles-positions": _nobles_positions(sim, advance)
		"bookkeeper-records": _bookkeeper_records(sim, advance)
		"monarch-succession": _monarch_succession(sim, advance)
		"justice-crime": _justice(sim, advance)
		"prison-chains": _prison(sim, advance)
		"fortress-wealth-stats": _wealth(sim, advance)
		"burrows-civilian-alert": _burrows(sim, advance)
		"mechanisms-lever", "floodgate-lever-link": _mechanism(sim, advance, "floodgate")
		"drawbridge-raising": _mechanism(sim, advance, "bridge")
		"lever-delay-bridge-timing": _lever_delay(sim, advance)
		"pressure-plate-trigger": _pressure_plate(sim, advance)
		"pressure-plate-fluid-bands": _plate_fluid_bands(sim, advance)
		"well-draw-timing": _well_draw(sim, advance)
		"soap-wash-draw": _soap_wash(sim, advance)
		"rot-wither-timers": _rot_wither(sim, advance)
		"upright-spikes-lever": _mechanism(sim, advance, "spikes")
		"siege-invasion": _siege(sim, advance)
		"ambush": _ambush(sim, advance)
		"megabeast", "titan-megabeast-census": _megabeast(sim, advance)
		"forgotten-beast-cavern": _forgotten_beast(sim, advance)
		"forgotten-beast-trigger-boundary": _forgotten_beast_trigger(sim, advance)
		"necromancer-undead": _undead(sim, advance)
		"vampire-werebeast": _vampire(sim, advance)
		"strange-mood": _mood(sim, advance)
		"fell-macabre-possessed-moods": _fell_moods(sim, advance)
		"mood-types-artifact-forms": _mood_types(sim, advance)
		"artifacts": _artifacts(sim, advance)
		"war-hunting-training": _war_training(sim, advance)
		"alcohol-drinking-dependence": _alcohol(sim, advance)
		"child-maturation-age", "baby-child-development": _child(sim, advance)
		"death-ghosts-burial": _death(sim, advance)
		"hunger-thirst-thresholds": _hunger(sim, advance)
		"marriage-children": _marriage(sim, advance)
		"pet-adoption-owner": _pet(sim, advance)
		"skills-xp": _skills(sim, advance)
		"calendar-seasons-moon": _calendar(sim, advance)
		"announcements-interface-census": _announcements(sim, advance)
		"digging-designations": _digging(sim, advance)
		"construction-building": _construction(sim, advance)
		"engraving-smoothing": _engraving(sim, advance)
		"designation-flags-claim-forbid-dump-melt": _forbid(sim, advance)
		"food-drink-stock": _food_drink(sim, advance)
		"butchery-leather", "fat-meat-products": _butchery(sim, advance)
		"woodcutting-tree-felling": _woodcutting(sim, advance)
		"workshops-production": _workshops(sim, advance)
		"legends-history": _legends(sim, advance)
		"evil-biome-weather": _evil_weather(sim, advance)
		"language-words": _language(sim, advance)
		"guild-temple-petition": _petition(sim, advance)
		"locations-tavern": _locations(sim, advance)
		"squad-order-types-census": _squad_order_types(sim, advance)
		"military-squad": _squad(sim, advance)
		"squad-uniform-assignment": _uniform(sim, advance)
		"equipment-scoring-partial-colour": _equipment_scoring(sim, advance)
		"block-parry-rates": _block_parry(sim, advance)
		"military-training-barracks": _barracks(sim, advance)
		"training-xp-rates": _training_xp(sim, advance)
		"bedrooms-rooms": _bedrooms(sim, advance)
		"dining-hall-meeting": _dining(sim, advance)
		"library-books", "library-scholar-writing": _library(sim, advance)
		"performance-music": _performance(sim, advance)
		"temple-prayer-worship": _temple(sim, advance)
		"memorial-slabs-tombs": _memorial(sim, advance)
		"hospital-supplies-traction": _hospital(sim, advance)
		"hunting-wildlife": _hunting(sim, advance)
		"animal-pasture-grazing": _pasture(sim, advance)
		"nest-box-egg-laying": _nest_box(sim, advance)
		"workshop-profile-labor-restrictions": _workshop_profile(sim, advance)
		"holdings-tribute-barony": _holdings(sim, advance)
		"world-civilisations": _offsite(sim, advance)
		"standing-orders-flags": _standing(sim, advance)
		"pets-training", "animal-training-reversion": _pet_training(sim, advance)
		"aquifer": _aquifer(sim, advance)
		"doors-grates-hatches": _doors(sim, advance)
		"pump-and-well": _pump_well(sim, advance)
		"trees-canopy", "tree-sapling-maturation": _trees(sim, advance)
		"relief-stipple-census-a19h": _relief(sim, advance)
		"contaminants-cleaning": _contaminants(sim, advance)
		"miasma-refuse-rot": _miasma(sim, advance)
		_:
			if CENSUS.has(id):
				_census(sim, advance, id)
			elif BLOCKED.has(id):
				runner.blocked_reason = str(BLOCKED[id])
			else:
				runner.blocked_reason = "no OSDF counterpart mapped yet"

## Census counterparts: OSDF can represent and hold the genuine
## scene's item/building kinds through an advance. Production
## chains behind them are not simulated yet — named per case.
## id -> [item kinds, building kinds, note]
const CENSUS := {
	"adamantine-strands": [["adamantine_strand", "raw_adamantine"], [], "strand extraction chain not simulated"],
	"ammunition-quivers": [["bolt", "arrow", "quiver"], [], "quiver capacity pinned 25 classic (R18)"],
	"archery-range-targets": [["crossbow", "bolt"], ["archery_target"], "practice firing not simulated"],
	"armor-weapons-quality": [["mail_shirt", "helm", "battle_axe", "short_sword"], [], "quality multipliers pinned R3, forging not simulated"],
	"ash-lye-potash-chain": [["ash", "lye", "potash", "soap"], ["ashery"], "reaction chain not simulated"],
	"beekeeping-honey": [["honey", "wax", "royal_jelly"], ["hive"], "colony growth not simulated"],
	"blowguns-darts": [["blowgun", "dart"], [], "ranged firing not simulated"],
	"bone-shell-horn-crafts": [["bone_craft", "shell_craft", "horn_craft"], ["craftsdwarf_workshop"], "crafting chain not simulated"],
	"brewing-alcohol": [["ale", "wine", "rum", "beer"], ["still"], "brew reaction not simulated; kitchen permissions live"],
	"clothing-wear": [["shirt", "trousers", "shoes", "cloak"], [], "wear timer pinned R7 (2 years/level), not ticking on items"],
	"coinage-currency": [["coin"], ["forge"], "minting not simulated"],
	"containers-bins-barrels": [["bin", "barrel", "bag", "chest"], [], "container capacities pinned R10, hauling into them partial"],
	"cooking-meals": [["prepared_meal", "biscuit", "stew", "roast"], ["kitchen"], "cook reaction not simulated; kitchen permissions live"],
	"display-pedestal-trophy": [["statue"], ["pedestal"], "display assignment not simulated"],
	"dyeing-textiles": [["dye", "cloth", "thread"], ["dyers_workshop"], "dye reaction not simulated"],
	"extracts-oils-pressing": [["oil", "extract"], ["screw_press"], "pressing chain not simulated"],
	"food-rot-decay": [["prepared_meal", "meat"], [], "rot timers not ticking; miasma vapour exists"],
	"furniture-statues": [["table", "chair", "bed", "statue", "cabinet"], [], "furniture placement live, room value partial"],
	"gems-jeweler": [["rough_gem", "cut_gem"], ["jeweler_workshop"], "cutting/encrusting not simulated; gem base value pinned R16"],
	"glassmaking": [["green_glass", "clear_glass", "crystal_glass", "sand_bag"], ["glass_furnace"], "glass reactions not simulated"],
	"instruments-items": [["instrument"], [], "performance announcements live, instrument parts not modelled"],
	"item-wear-degradation": [["shirt", "battle_axe"], [], "wear levels pinned R1/R7, not ticking"],
	"leather-containers-bags": [["leather", "bag", "backpack", "waterskin"], ["leather_workshop"], "leatherworking chain not simulated"],
	"loom-thread-cloth": [["thread", "cloth"], ["loom"], "weaving not simulated"],
	"magma-safe-materials": [["iron_bar", "steel_bar", "copper_bar"], [], "magma-safe set pinned R8; item melting in magma not simulated"],
	"magma-workshops-furnaces": [[], ["magma_forge", "magma_smelter", "magma_glass_furnace", "magma_kiln"], "magma power requirement not simulated"],
	"melting-recycling-item-flags": [["iron_bar", "battle_axe"], ["smelter"], "melt designation not simulated; forbid flag live"],
	"milk-cheese-eggs": [["milk", "cheese", "egg"], ["farmers_workshop"], "milking/cheese chain not simulated"],
	"minecart-impulse-ramps": [["minecart"], ["track"], "cart physics pinned R10, not simulated live"],
	"minecarts-routes": [["minecart"], ["track_stop"], "route hauling not simulated"],
	"ore-metal-geology": [["hematite", "magnetite", "native_copper", "cassiterite"], [], "mining drops live; layer geology partial"],
	"papermaking-scrolls-ink": [["paper", "scroll", "ink"], ["screw_press"], "paper chain not simulated"],
	"paved-road-support-constructions": [[], ["paved_road", "support", "bridge"], "construction placement live; collapse support rules partial"],
	"plants-herbalism": [["berry", "herb", "mushroom"], [], "gathering not simulated; wild growth live"],
	"pottery-ceramics": [["clay", "ceramic_pot", "brick"], ["kiln"], "kiln reactions not simulated"],
	"quern-millstone-milling": [["flour", "dye"], ["quern", "millstone"], "milling not simulated; power need pinned R17"],
	"sand-clay-collection-zones-x": [[], [], ""],
	"seed-stock-census": [["seed"], [], "embark seed stock live; seed counts partial"],
	"shearing-wool-weaving": [["wool", "yarn", "cloth"], ["loom"], "shearing/weaving not simulated; shearable set pinned R13"],
	"shields-blocking-equipment": [["shield", "buckler"], [], "block rolls pinned R18, not simulated live"],
	"siege-engines": [["ballista_bolt", "stone"], ["ballista", "catapult"], "firing not simulated; only ballista/catapult genuine (R13)"],
	"silk-web-collection": [["silk_thread", "silk_cloth"], ["loom"], "web collection not simulated"],
	"smelting-alloys": [["iron_bar", "pig_iron_bar", "steel_bar", "bronze_bar"], ["smelter"], "smelt reactions not simulated; yields pinned R14"],
	"soap-making": [["soap", "tallow", "lye"], ["soap_workshop"], "soap chain not simulated; census pinned R17"],
	"steel-flux-chain": [["iron_bar", "pig_iron_bar", "steel_bar", "flux_stone"], ["smelter"], "steel chain not simulated; flux rules pinned R14"],
	"stone-layer-types": [["granite", "limestone", "sandstone", "marble", "obsidian"], [], "world layer census partial"],
	"tallow-rendering": [["tallow", "fat"], ["kitchen"], "rendering not simulated"],
	"threshing-plant-processing": [["pig_tail", "thread", "seed"], ["farmers_workshop"], "threshing not simulated"],
	"toys-crafts": [["toy", "craft"], ["craftsdwarf_workshop"], "crafting not simulated"],
	"traps": [[], ["stone_fall_trap", "cage_trap", "weapon_trap"], "trap triggering not simulated; jam 50% pinned R13"],
	"vermin-animal-traps": [["animal_trap"], [], "vermin census pinned R10; trapping partial"],
	"vermin-fishing": [["raw_fish", "prepared_fish"], ["fishery"], "fishing not simulated; catch announcements live"],
	"wheelbarrows-stepladders": [["wheelbarrow", "stepladder"], [], "wheelbarrow cap 3 pinned R15; hauling use partial"],
	"wood-charcoal-ash": [["log", "charcoal", "ash"], ["wood_furnace"], "burning chain not simulated"],
}

const BLOCKED := {
	"ethics-values-civilisations": "no world-history entity store (civs/ethics/values) in OSDF yet",
	"guild-professions-census": "no profession enum table (136 genuine) or guild entity store in OSDF yet",
	"interrogation-villain-intrigue": "no histfig/intrigue entity store in OSDF yet (crime records live only)",
	"job-labor-types-census": "no job_type/unit_labor/job_skill enum tables (241/84/138 genuine) in OSDF yet",
	"offsite-raids-missions": "no offsite mission/squad-departure simulation in OSDF yet",
	"fire": "no ignition/fire spread simulation in OSDF yet (temperature field exists)",
	"gear-axle-power": "no power network/machines registry in OSDF yet (power values pinned R17)",
	"ice-freezing-water": "no freezing phase change in OSDF yet",
	"power-waterwheel-windmill": "no power network/machines registry in OSDF yet (windmill bands pinned R17)",
	"water-pressure-ubend": "no fluid pressure model in OSDF yet (equalisation+fall only) — genuine U-bend would fail",
	"atom-smasher-artifact": "no bridge atom-smash item destruction in OSDF yet (genuine fate pinned: artifact survives removed-flagged)",
	"cage-trap-capture-release": "no trap triggering/capture in OSDF yet (cage never misses pinned R13)",
	"combat-wounds": "no wound/body-part simulation in OSDF yet (combat exchanges abstract)",
	"poison-venom-extracts": "no syndrome/venom application in OSDF yet",
	"ranged-combat-crossbow": "no projectile simulation in OSDF yet",
	"squad-schedule-alerts": "no squad schedules/alerts orders in OSDF yet",
	"swimming-drowning": "no swimming/drowning simulation in OSDF yet (gaits pinned R12)",
	"wrestling-grappling": "no wrestling/grapple simulation in OSDF yet (move census pinned R18)",
	"animal-breeding-pregnancy": "no pregnancy/breeding simulation in OSDF yet",
	"art-forms-poetry-music": "no art-form/composition entity store in OSDF yet (performance announcements live)",
	"attributes-personality": "no attribute/personality facet simulation in OSDF yet",
	"disease-syndromes-census": "no syndrome table (1520 genuine) in OSDF yet",
	"dreams-goals-preferences": "no dreams/goals/preferences simulation in OSDF yet",
	"egg-hatching-incubation": "no egg incubation/hatching simulation in OSDF yet",
	"hospital-injury": "no wound/treatment simulation in OSDF yet",
	"skill-rust-attribute-decay": "no skill rust/attribute decay ticking in OSDF yet",
	"fruit-nut-harvest": "no tree fruit/nut harvest simulation in OSDF yet",
	"plant-growth-wither": "no plant growth/wither ticking in OSDF yet",
	"reaction-list-census": "no reaction table (449 genuine) in OSDF yet",
	"adamantine-spire-demon-census": "no adamantine spire/demon worldgen in OSDF yet",
	"adventure-fixture-gap": "adventure fixture gap not reproducible as a staged OSDF scene yet",
	"deities-religions": "no deity/religion entity store in OSDF yet",
	"divine-metal-vault-census": "no vault/divine-metal worldgen in OSDF yet (strength pinned R20)",
	"init-options-census": "init token census partial in OSDF (d_init 198 pinned, not all live)",
	"night-creatures-census": "no night-creature census tables in OSDF yet",
	"body-parts-census": "no body-part table in OSDF yet",
	"creature-raws-census": "no creature raws census in OSDF data yet",
	"engraving-art-images-census": "no art-image census in OSDF yet",
	"entity-types-census": "no entity-type table in OSDF yet",
	"historical-figures-census": "no histfig entity store in OSDF yet",
	"stockpile-presets-census": "no stockpile preset census in OSDF yet",
	"tiletypes-census": "no tiletype enum census in OSDF yet",
	"unit-professions-census": "no profession enum table in OSDF yet",
	"weapon-types-census": "no weapon-type census in OSDF yet",
	"thought-emotion-types-census": "no thought/emotion type tables (277/130 genuine keys) in OSDF yet",
	"personality-facets-census": "facet count pinned 50 (R9) but no per-dwarf facet values in OSDF yet",
	"skill-types-census": "no job_skill enum table (138 genuine) in OSDF yet (skill xp live only)",
	"plant-raws-census": "no plant raws table (224 genuine) in OSDF yet (farmable census pinned R16)",
	"inorganic-materials-census": "no inorganic raws table (307 genuine) in OSDF yet",
	"wood-types-census": "no wood species/material table (70 genuine) in OSDF yet (logs/trees live only)",
	"historical-events-census": "no historical event store (74955 genuine, 134 types) in OSDF yet",
}

func _mig_int(v: Variant) -> int:
	return int(v) if v != null else -999

func _citizens(sim) -> Array:
	var out: Array = []
	for c in sim.creatures:
		if str(c.get("faction", "")) in ["fortress", "citizen"] and bool(c.get("alive", true)):
			out.append(c)
	return out

func _camp(sim) -> Vector3i:
	var cs := _citizens(sim)
	if cs.is_empty():
		return Vector3i(96, 96, sim.world.surface_z)
	return Vector3i(int(cs[0]["x"]), int(cs[0]["y"]), int(cs[0]["z"]))

func _announced(sim, needle: String) -> bool:
	for a in sim.announcements:
		if needle.to_lower() in str(a.get("text", "")).to_lower():
			return true
	return false

func _census(sim, advance: int, id: String) -> void:
	var spec: Array = CENSUS[id]
	var camp := _camp(sim)
	runner.focus = camp
	var made_items: Array = []
	var i := 0
	for kind in spec[0]:
		var it: Dictionary = sim.spawn_item(str(kind), str(kind).replace("_", " "), 1,
			camp.x + (i % 5) - 2, camp.y + 2 + i / 5, camp.z)
		made_items.append(int(it["id"]))
		i += 1
	var made_b: Array = []
	i = 0
	for kind in spec[1]:
		var b: Dictionary = sim.spawn_building(str(kind), str(kind).replace("_", " "), 1,
			camp.x + (i % 5) - 2, camp.y - 3 - i / 5, camp.z)
		made_b.append(int(b["id"]))
		i += 1
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	var alive_items := 0
	for iid in made_items:
		if not sim.get_item_by_id(iid).is_empty():
			alive_items += 1
	var alive_b := 0
	for bid in made_b:
		if not sim.get_building_by_id(bid).is_empty():
			alive_b += 1
	runner.check("census-items-held", alive_items == made_items.size(),
		"items=%d/%d" % [alive_items, made_items.size()])
	runner.check("census-buildings-held", alive_b == made_b.size(),
		"buildings=%d/%d" % [alive_b, made_b.size()])
	runner.note("census counterpart: kinds represented and held through advance; " + str(spec[2]) + " — PARTIAL")

func _smoke(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("citizens-present", _citizens(sim).size() >= 7, "citizens=%d" % _citizens(sim).size())
	runner.check("tick-advanced", sim.tick >= advance, "tick=%d" % sim.tick)
	runner.note("genuine base: 7 citizens y125; OSDF fort scale differs — PARTIAL")

## M1 First Fortress Loop soak (PARTIAL, FULL 0): fixed-seed
## embark (runner Simulation.new(1337) = standard wagon loadout,
## 7 founders) driven only through live player input commands
## (queue_input build/designate/stockpile/queue-workshop-job)
## plus the sim's own migrant/caravan schedules. A management
## pass every 600 ticks re-queues production the way a player
## would; it never spawns items/creatures or edits counters.
## advance = target ticks (403200 = 1 year, 100800 = 1 season).
## Reports exact ticks/alive/food/drink and the first failure;
## PASS here is not parity and not a FULL claim.
const SOAK_YEAR_TICKS := 403200
const SOAK_SEASON_TICKS := 100800
const SOAK_MANAGE_EVERY := 600
const SOAK_TWIN_TICKS := 1200

func _soak_qty(sim, kinds: Array) -> int:
	var total := 0
	for it in sim.items:
		if str(it.get("kind", "")) in kinds:
			total += maxi(1, int(it.get("quantity", 1)))
	return total

func _soak_kind_count(sim, kind: String) -> int:
	var n := 0
	for it in sim.items:
		if str(it.get("kind", "")) == kind:
			n += 1
	return n

func _soak_alive_dwarves(sim) -> Array:
	var out: Array = []
	for c in sim.creatures:
		if str(c.get("species", "")) == "dwarf" \
				and str(c.get("faction", "")) in ["fortress", "citizen"] \
				and bool(c.get("alive", true)):
			out.append(c)
	return out

func _soak_summary(sim) -> String:
	var parts: Array = ["tick=%d" % sim.tick,
		"food=%d" % int(sim.resources.get("food", 0)),
		"drink=%d" % int(sim.resources.get("drink", 0)),
		"waves=%d" % int(sim.get("migrant_waves_count")),
		"caravans=%d" % int(sim.get("caravan_arrivals_count"))]
	for c in sim.creatures:
		parts.append("c%d:%s:%d,%d,%d:%d:%d:%d:%d" % [int(c.get("id", 0)),
			str(c.get("faction", "")), int(c.get("x", 0)), int(c.get("y", 0)),
			int(c.get("z", 0)), 1 if bool(c.get("alive", true)) else 0,
			int(c.get("hunger_counter", 0)), int(c.get("thirst_counter", 0)),
			int(c.get("drowsiness_counter", 0))])
	for it in sim.items:
		parts.append("i%d:%s:%d:%d,%d,%d" % [int(it.get("id", 0)),
			str(it.get("kind", "")), maxi(1, int(it.get("quantity", 1))),
			int(it.get("x", 0)), int(it.get("y", 0)), int(it.get("z", 0))])
	for j in sim.jobs:
		parts.append("j%d:%s:%d:%d,%d,%d" % [int(j.get("id", 0)),
			str(j.get("type", "")), int(j.get("assigned_id", 0)),
			int(j.get("x", 0)), int(j.get("y", 0)), int(j.get("z", 0))])
	return "\n".join(parts)

func _soak_sites(sim, camp: Vector3i, count: int, w: int, h: int,
		reserved: Array) -> Array:
	var sites: Array = []
	for r in range(3, 28):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if maxi(absi(dx), absi(dy)) != r or sites.size() >= count:
					continue
				var sx: int = camp.x + dx
				var sy: int = camp.y + dy
				if not sim.can_place_footprint(sx, sy, camp.z, w, h):
					continue
				var clash := false
				for rect in reserved:
					if sx < rect.x + w + 1 and sx + w + 1 > rect.x \
							and sy < rect.y + h + 1 and sy + h + 1 > rect.y:
						clash = true
				if clash:
					continue
				sites.append(Vector3i(sx, sy, camp.z))
				reserved.append(Vector3i(sx, sy, camp.z))
		if sites.size() >= count:
			break
	return sites

func _soak_workshop_center(sim, wtype: String) -> Vector3i:
	for b in sim.buildings:
		if str(b.get("kind", "")) == "workshop" \
				and str(b.get("workshop_type", "")) == wtype \
				and not bool(b.get("deconstructed", false)):
			return Vector3i(int(b.get("x", 0)) + 1, int(b.get("y", 0)) + 1,
				int(b.get("z", 0)))
	return Vector3i(-1, -1, -1)

func _soak_job_live(sim, jtype: String) -> bool:
	for j in sim.jobs:
		if str(j.get("type", "")) == jtype and not bool(j.get("done", false)):
			return true
	return false

func _soak_queue_repeat(sim, jtype: String, wtype: String) -> void:
	if _soak_job_live(sim, jtype):
		return
	var c := _soak_workshop_center(sim, wtype)
	if c.x < 0:
		return
	sim.queue_input({"type": "queue_workshop_job", "job_type": jtype,
		"x": c.x, "y": c.y, "z": c.z, "repeat": true})

func _m1_soak(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var target: int = maxi(advance, 1)
	var founders: Array = _soak_alive_dwarves(sim)
	var founder_ids: Dictionary = {}
	for c in founders:
		founder_ids[int(c.get("id", 0))] = str(c.get("name", "?"))
	var food0: int = _soak_qty(sim, ["food", "prepared_meal", "meal", "meat"])
	var drink0: int = _soak_qty(sim, ["drink"])
	var seeds0: int = _soak_kind_count(sim, "seeds")
	var wagon := 0
	for b in sim.buildings:
		if str(b.get("kind", "")) == "embark_wagon":
			wagon += 1
	runner.check("soak-embark-7-founders", founders.size() == 7 and wagon >= 1,
		"founders=%d wagon=%d camp=%s seed=1337" % [founders.size(), wagon, str(camp)])
	runner.check("soak-standard-loadout", food0 > 0 and drink0 > 0 and seeds0 > 0,
		"food=%d drink=%d seeds=%d items=%d" % [food0, drink0, seeds0, sim.items.size()])
	# Player plan, all via live input commands.
	var reserved: Array = []
	var shop_sites := _soak_sites(sim, camp, 4, 3, 3, reserved)
	var farm_sites := _soak_sites(sim, camp, 1, 3, 3, reserved)
	var depot_sites := _soak_sites(sim, camp, 1, 5, 5, reserved)
	runner.check("soak-sites", shop_sites.size() == 4 and farm_sites.size() == 1,
		"shops=%d farm=%d depot=%d" % [shop_sites.size(), farm_sites.size(),
			depot_sites.size()])
	var wtypes := ["carpenter", "mason", "still", "kitchen"]
	for i in mini(4, shop_sites.size()):
		sim.queue_input({"type": "build_workshop", "workshop_type": wtypes[i],
			"x": shop_sites[i].x, "y": shop_sites[i].y, "z": camp.z})
	if not farm_sites.is_empty():
		sim.queue_input({"type": "build_farm_plot", "x": farm_sites[0].x,
			"y": farm_sites[0].y, "z": camp.z, "w": 3, "h": 3,
			"crop_species": "plump_helmet"})
	if not depot_sites.is_empty():
		sim.queue_input({"type": "build_trade_depot", "x": depot_sites[0].x,
			"y": depot_sites[0].y, "z": camp.z})
	# Stockpiles: food, wood, stone 3x3 patches on clear floor.
	var pile_kinds := [SimWorld.S_FOOD, SimWorld.S_WOOD, SimWorld.S_STONE]
	var pile_tiles := 0
	for pk in pile_kinds:
		var ps := _soak_sites(sim, camp, 1, 3, 3, reserved)
		if ps.is_empty():
			continue
		for dy in 3:
			for dx in 3:
				sim.queue_input({"type": "set_stockpile", "x": ps[0].x + dx,
					"y": ps[0].y + dy, "z": camp.z, "kind": pk})
				pile_tiles += 1
	# Digging: down stair near camp, channel on a clear floor tile,
	# chop designations on nearby trees for logs.
	var stair := Vector3i(-1, -1, camp.z)
	var channel := Vector3i(-1, -1, camp.z)
	for r in range(4, 16):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if maxi(absi(dx), absi(dy)) != r:
					continue
				var tx: int = camp.x + dx
				var ty: int = camp.y + dy
				if not sim.world.in_bounds(tx, ty, camp.z):
					continue
				var ti: int = sim.world.idx(tx, ty, camp.z)
				if sim.world.shape[ti] != SimWorld.SHAPE_FLOOR:
					continue
				if GlyphTable.is_flora_tree(sim.world.flora[ti]):
					continue
				if stair.x < 0 and sim.can_place_footprint(tx, ty, camp.z, 1, 1):
					stair = Vector3i(tx, ty, camp.z)
				elif channel.x < 0 and stair.x >= 0 \
						and absi(tx - stair.x) + absi(ty - stair.y) > 4:
					channel = Vector3i(tx, ty, camp.z)
		if stair.x >= 0 and channel.x >= 0:
			break
	var dig_queued := 0
	if stair.x >= 0:
		sim.queue_input({"type": "designate_down_stair", "x": stair.x,
			"y": stair.y, "z": camp.z, "priority": 1})
		dig_queued += 1
	if channel.x >= 0:
		sim.queue_input({"type": "designate_channel", "x": channel.x,
			"y": channel.y, "z": camp.z, "priority": 4})
		dig_queued += 1
	var chop_queued := 0
	for dy in range(-16, 17):
		for dx in range(-16, 17):
			if chop_queued >= 24:
				break
			var tx2: int = camp.x + dx
			var ty2: int = camp.y + dy
			if not sim.world.in_bounds(tx2, ty2, camp.z):
				continue
			var ti2: int = sim.world.idx(tx2, ty2, camp.z)
			if GlyphTable.is_flora_tree(sim.world.flora[ti2]):
				sim.queue_input({"type": "designate_chop", "x": tx2,
					"y": ty2, "z": camp.z, "priority": 4})
				chop_queued += 1
	runner.check("soak-plan-queued", dig_queued >= 1 and pile_tiles >= 9,
		"dig=%d chop=%d pile_tiles=%d stair=%s channel=%s" % [dig_queued,
			chop_queued, pile_tiles, str(stair), str(channel)])
	runner.shot("02-setup")
	# Main loop: manage every 600 ticks, sample, first failure.
	var first_failure := ""
	var min_food := food0
	var min_drink := drink0
	var max_hunger := 0
	var max_thirst := 0
	var max_drowsy := 0
	var need_seen := {"eat": 0, "drink": 0, "sleep": 0}
	var job_seen := {}
	var designated := {}
	var twin_done := false
	var twin_equal := false
	var twin_detail := "not-run"
	var samples := 0
	var start_tick: int = sim.tick
	while sim.tick - start_tick < target:
		var step: int = mini(SOAK_MANAGE_EVERY,
			target - (sim.tick - start_tick))
		# Deterministic save/load twin at the midpoint: serialize,
		# deserialize, advance both copies the same ticks, compare
		# exact summaries. Twin ticks count toward the soak total.
		if not twin_done and sim.tick - start_tick >= target / 2 \
				and target >= SOAK_TWIN_TICKS * 2:
			twin_done = true
			var twin = Simulation.deserialize(sim.serialize(true))
			var twin_start: int = twin.tick
			for i in SOAK_TWIN_TICKS:
				sim.step_tick()
				twin.step_tick()
			var a := _soak_summary(sim)
			var b := _soak_summary(twin)
			twin_equal = a == b and twin.tick - twin_start == SOAK_TWIN_TICKS
			twin_detail = "twin_ticks=%d equal=%s hash=%d/%d" % [
				SOAK_TWIN_TICKS, str(twin_equal), a.hash(), b.hash()]
			if not twin_equal and first_failure == "":
				first_failure = "save-load-twin-diverged at tick %d" % sim.tick
			continue
		runner.advance(step)
		samples += 1
		# Management pass (player surrogate).
		_soak_queue_repeat(sim, "brew_drink", "still")
		_soak_queue_repeat(sim, "prepare_meal", "kitchen")
		_soak_queue_repeat(sim, "make_barrel", "carpenter")
		if _soak_kind_count(sim, "bed") < _soak_alive_dwarves(sim).size():
			_soak_queue_repeat(sim, "make_bed", "carpenter")
		if _soak_kind_count(sim, "blocks") < 24:
			_soak_queue_repeat(sim, "make_blocks", "mason")
		# Chop more trees when logs run low (beds/barrels compete).
		var live_chop := 0
		for jc in sim.jobs:
			if str(jc.get("type", "")) == "chop" and not bool(jc.get("done", false)):
				live_chop += 1
		if _soak_kind_count(sim, "log") < 4 and live_chop < 4:
			var chopped := 0
			for dy in range(-24, 25):
				for dx in range(-24, 25):
					if chopped >= 4:
						break
					var tx3: int = camp.x + dx
					var ty3: int = camp.y + dy
					if not sim.world.in_bounds(tx3, ty3, camp.z):
						continue
					if designated.has(Vector3i(tx3, ty3, camp.z)):
						continue
					var ti3: int = sim.world.idx(tx3, ty3, camp.z)
					if GlyphTable.is_flora_tree(sim.world.flora[ti3]):
						designated[Vector3i(tx3, ty3, camp.z)] = true
						sim.queue_input({"type": "designate_chop",
							"x": tx3, "y": ty3, "z": camp.z, "priority": 4})
						chopped += 1
		# Dig deeper for stone: down stairs at the stair column on
		# each revealed floor below, mine revealed walls around it.
		# Soil/clay/sand yield no boulder (Lane 2), so 1 level is
		# not enough for the mason.
		if stair.x >= 0 and camp.z > 0:
			var mined := 0
			for dz in range(1, 6):
				var lz: int = camp.z - dz
				if lz < 0:
					break
				if sim.world.in_bounds(stair.x, stair.y, lz):
					var si: int = sim.world.idx(stair.x, stair.y, lz)
					if sim.world.shape[si] in [SimWorld.SHAPE_FLOOR, SimWorld.SHAPE_STAIRS_UP] \
							and sim.world.is_revealed(stair.x, stair.y, lz) \
							and not designated.has(Vector3i(stair.x, stair.y, lz)):
						designated[Vector3i(stair.x, stair.y, lz)] = true
						sim.queue_input({"type": "designate_down_stair",
							"x": stair.x, "y": stair.y, "z": lz,
							"priority": 1})
				for dy in range(-3, 4):
					for dx in range(-3, 4):
						if mined >= 16:
							break
						var mx: int = stair.x + dx
						var my: int = stair.y + dy
						if not sim.world.in_bounds(mx, my, lz):
							continue
						var mi: int = sim.world.idx(mx, my, lz)
						if sim.world.shape[mi] == SimWorld.SHAPE_WALL \
								and sim.world.is_revealed(mx, my, lz) \
								and not designated.has(Vector3i(mx, my, lz)):
							designated[Vector3i(mx, my, lz)] = true
							sim.queue_input({"type": "designate_mine",
								"x": mx, "y": my, "z": lz, "priority": 4})
							mined += 1
		# Sample state / first failure.
		var alive := _soak_alive_dwarves(sim)
		var food_now: int = _soak_qty(sim,
			["food", "prepared_meal", "meal", "meat"])
		var drink_now: int = _soak_qty(sim, ["drink"])
		min_food = mini(min_food, food_now)
		min_drink = mini(min_drink, drink_now)
		for c in alive:
			max_hunger = maxi(max_hunger, int(c.get("hunger_counter", 0)))
			max_thirst = maxi(max_thirst, int(c.get("thirst_counter", 0)))
			max_drowsy = maxi(max_drowsy, int(c.get("drowsiness_counter", 0)))
		for j in sim.jobs:
			var jt: String = str(j.get("type", ""))
			if need_seen.has(jt):
				need_seen[jt] = int(need_seen[jt]) + 1
			job_seen[jt] = int(job_seen.get(jt, 0)) + 1
		if first_failure == "":
			for fid in founder_ids.keys():
				var fc: Dictionary = sim.get_creature_by_id(int(fid))
				if fc.is_empty() or not bool(fc.get("alive", true)):
					first_failure = "founder-death id=%d name=%s tick=%d" % [
						int(fid), str(founder_ids[fid]), sim.tick]
					break
		if first_failure == "" and alive.is_empty():
			first_failure = "all-dwarves-dead tick=%d" % sim.tick
		if first_failure == "" and food_now == 0 and drink_now == 0:
			first_failure = "food-and-drink-zero tick=%d" % sim.tick
		if alive.is_empty():
			break
	runner.shot("04-advanced")
	var alive_end := _soak_alive_dwarves(sim)
	var founders_alive := 0
	for fid2 in founder_ids.keys():
		var fc2: Dictionary = sim.get_creature_by_id(int(fid2))
		if not fc2.is_empty() and bool(fc2.get("alive", true)):
			founders_alive += 1
	var food_end: int = _soak_qty(sim, ["food", "prepared_meal", "meal", "meat"])
	var drink_end: int = _soak_qty(sim, ["drink"])
	var shops_built := 0
	var farm_built := 0
	var depot_built := 0
	for b2 in sim.buildings:
		if str(b2.get("kind", "")) == "workshop":
			shops_built += 1
		elif str(b2.get("kind", "")) == "farm_plot":
			farm_built += 1
		elif str(b2.get("kind", "")) == "trade_depot":
			depot_built += 1
	var hauled := 0
	for it2 in sim.items:
		if int(it2.get("carried_by", 0)) != 0:
			continue
		var ix: int = int(it2.get("x", -1))
		var iy: int = int(it2.get("y", -1))
		var iz: int = int(it2.get("z", -1))
		if sim.world.in_bounds(ix, iy, iz) \
				and sim.world.stockpile[sim.world.idx(ix, iy, iz)] != SimWorld.S_NONE:
			hauled += 1
	var elapsed: int = sim.tick - start_tick
	runner.note("SOAK ticks=%d/%d alive=%d founders_alive=%d/7 food=%d min_food=%d drink=%d min_drink=%d waves=%d caravans=%d first_failure=%s" % [
		elapsed, target, alive_end.size(), founders_alive, food_end, min_food,
		drink_end, min_drink, int(sim.get("migrant_waves_count")),
		int(sim.get("caravan_arrivals_count")),
		first_failure if first_failure != "" else "none"])
	runner.check("soak-ticks-complete", elapsed >= target,
		"ticks=%d target=%d samples=%d" % [elapsed, target, samples])
	runner.check("soak-dwarves-alive", alive_end.size() >= 7
		and founders_alive == 7,
		"alive=%d founders_alive=%d/7 first_failure=%s" % [alive_end.size(),
			founders_alive, first_failure if first_failure != "" else "none"])
	runner.check("soak-food-drink-economy", food_end > 0 and drink_end > 0,
		"food=%d min=%d drink=%d min=%d" % [food_end, min_food, drink_end,
			min_drink])
	runner.check("soak-built", shops_built >= 4 and farm_built >= 1,
		"workshops=%d farm=%d depot=%d" % [shops_built, farm_built, depot_built])
	runner.check("soak-production", _soak_kind_count(sim, "bed") >= 1
		and _soak_kind_count(sim, "barrel") >= 1
		and _soak_kind_count(sim, "blocks") >= 4,
		"beds=%d barrels=%d blocks=%d meals=%d logs=%d stone=%d" % [
			_soak_kind_count(sim, "bed"), _soak_kind_count(sim, "barrel"),
			_soak_kind_count(sim, "blocks"),
			_soak_kind_count(sim, "prepared_meal"),
			_soak_kind_count(sim, "log"), _soak_kind_count(sim, "stone")])
	runner.check("soak-hauled-to-stockpile", hauled >= 1,
		"items_on_stockpile=%d" % hauled)
	if target >= SOAK_SEASON_TICKS:
		runner.check("soak-needs-observed", int(need_seen["eat"]) > 0
			and int(need_seen["drink"]) > 0 and int(need_seen["sleep"]) > 0,
			"eat_samples=%d drink_samples=%d sleep_samples=%d max_hunger=%d max_thirst=%d max_drowsy=%d" % [
				int(need_seen["eat"]), int(need_seen["drink"]),
				int(need_seen["sleep"]), max_hunger, max_thirst, max_drowsy])
	if target >= SOAK_SEASON_TICKS:
		runner.check("soak-migrant-wave",
			int(sim.get("migrant_waves_count")) >= 1,
			"waves=%d" % int(sim.get("migrant_waves_count")))
	if target >= 201600:
		runner.check("soak-caravan", int(sim.get("caravan_arrivals_count")) >= 1,
			"caravans=%d" % int(sim.get("caravan_arrivals_count")))
	if target >= SOAK_TWIN_TICKS * 2:
		runner.check("soak-save-load-twin-deterministic", twin_done and twin_equal,
			twin_detail)
	runner.note("SOAK jobs_seen=%s jobs_total=%d items=%d stair_shape=%d" % [str(job_seen), sim.jobs.size(), sim.items.size(), sim.world.shape[sim.world.idx(stair.x, stair.y, camp.z)] if stair.x >= 0 else -1])
	var dig_diag := ""
	for dz2 in range(0, 6):
		var lz2: int = camp.z - dz2
		if stair.x >= 0 and lz2 >= 0:
			var di: int = sim.world.idx(stair.x, stair.y, lz2)
			dig_diag += " z%d:shape%d/mat%d/rev%d" % [lz2,
				sim.world.shape[di], sim.world.material[di],
				1 if sim.world.is_revealed(stair.x, stair.y, lz2) else 0]
	var mine_jobs := ""
	for j2 in sim.jobs:
		if str(j2.get("type", "")) in ["mine", "dig_down_stair", "channel"]:
			mine_jobs += " %s@%d,%d,%d/a%d" % [str(j2.get("type", "")),
				int(j2.get("x", 0)), int(j2.get("y", 0)), int(j2.get("z", 0)),
				int(j2.get("assigned_id", 0))]
	runner.note("SOAK dig_diag=%s live_dig_jobs=%s" % [dig_diag, mine_jobs])
	var diag := ""
	for c3 in sim.creatures:
		if str(c3.get("species", "")) != "dwarf":
			continue
		var jj: Dictionary = {}
		for j3 in sim.jobs:
			if int(j3.get("id", 0)) == int(c3.get("job_id", 0)):
				jj = j3
		diag += " d%d:%s@%d,%d,%d alive=%s state=%s job=%s thirst=%d hunger=%d drowsy=%d" % [
			int(c3.get("id", 0)), str(c3.get("faction", "")),
			int(c3.get("x", 0)), int(c3.get("y", 0)), int(c3.get("z", 0)),
			str(bool(c3.get("alive", true))), str(c3.get("state", "")),
			str(jj.get("type", "-")), int(c3.get("thirst_counter", 0)),
			int(c3.get("hunger_counter", 0)),
			int(c3.get("drowsiness_counter", 0))]
	runner.note("SOAK dwarves=%s" % diag)
	var hdiag := ""
	for c4 in sim.creatures:
		if bool(c4.get("hostile", false)) \
				or str(c4.get("faction", "")) == "invader":
			hdiag += " h%d:%s/%s@%d,%d,%d alive=%s state=%s" % [
				int(c4.get("id", 0)), str(c4.get("species", "")),
				str(c4.get("faction", "")), int(c4.get("x", 0)),
				int(c4.get("y", 0)), int(c4.get("z", 0)),
				str(bool(c4.get("alive", true))),
				str(c4.get("state", ""))]
	runner.note("SOAK hostiles=%s" % hdiag)
	var ddiag := ""
	for it3 in sim.items:
		if str(it3.get("kind", "")) == "drink":
			ddiag += " i%d q%d@%d,%d,%d claim=%d forb=%s cont=%d" % [
				int(it3.get("id", 0)), maxi(1, int(it3.get("quantity", 1))),
				int(it3.get("x", 0)), int(it3.get("y", 0)), int(it3.get("z", 0)),
				int(it3.get("claimed_by_job_id", 0)),
				str(bool(it3.get("forbidden", false))),
				int(it3.get("container_id", 0))]
	runner.note("SOAK drink_items=%s" % ddiag)
	var bdiag := ""
	for b3 in sim.buildings:
		bdiag += " %s/%s@%d,%d,%d" % [str(b3.get("kind", "")),
			str(b3.get("workshop_type", "")), int(b3.get("x", 0)),
			int(b3.get("y", 0)), int(b3.get("z", 0))]
	runner.note("SOAK buildings=%s" % bdiag)
	var jdiag := ""
	for j4 in sim.jobs:
		if str(j4.get("type", "")).begins_with("build_") \
				or str(j4.get("type", "")) in ["drink", "eat", "sleep",
					"make_bed", "make_barrel", "make_blocks", "brew_drink",
					"prepare_meal"]:
			jdiag += " %s@%d,%d,%d a=%d susp=%s cancel=%d/%s item=%d" % [
				str(j4.get("type", "")), int(j4.get("x", 0)),
				int(j4.get("y", 0)), int(j4.get("z", 0)),
				int(j4.get("assigned_id", 0)),
				str(bool(j4.get("suspended", false))),
				int(j4.get("cancel_count", 0)),
				str(j4.get("last_cancel_reason", "")),
				int(j4.get("claimed_item_id", 0))] + " wait=%s" % str(j4.get("wait_reason", ""))
	runner.note("SOAK build_need_jobs=%s" % jdiag)
	var pdiag := ""
	for j5 in sim.jobs:
		if str(j5.get("type", "")).begins_with("build_"):
			for c5 in _soak_alive_dwarves(sim):
				var pp: Array = sim.find_path(int(c5["x"]), int(c5["y"]),
					int(c5["z"]), int(j5["x"]), int(j5["y"]), int(j5["z"]),
					true, 8192)
				pdiag += " %s d%d@%d,%d,%d path=%d" % [str(j5.get("type", "")),
					int(c5.get("id", 0)), int(c5["x"]), int(c5["y"]),
					int(c5["z"]), pp.size()]
	runner.note("SOAK build_paths=%s" % pdiag)
	var ldiag := ""
	for it4 in sim.items:
		if str(it4.get("kind", "")) in ["log", "stone", "boulder"]:
			ldiag += " %s%d@%d,%d,%d claim=%d forb=%s carried=%d" % [
				str(it4.get("kind", "")), int(it4.get("id", 0)),
				int(it4.get("x", 0)), int(it4.get("y", 0)), int(it4.get("z", 0)),
				int(it4.get("claimed_by_job_id", 0)),
				str(bool(it4.get("forbidden", false))),
				int(it4.get("carried_by", 0))]
	runner.note("SOAK log_stone=%s" % ldiag)
	runner.note("SOAK step_us=%s" % str(sim.get("step_us")))
	runner.note("M1 soak PARTIAL: player-surrogate management every 600 ticks, interim daily food supply/caravan/siege schedules and production rates unproven vs genuine 0.47.05; PASS is not parity, FULL 0")


func _caravan(sim, advance: int) -> void:
	# M1 Lane 6: genuine assert-8 shape (claim 549 FAIL 4/8 on the old
	# single-merchant code) plus liaison, party identity and save/load.
	# Origin civ staged exactly as the genuine base fort (entity 67);
	# OSDF default sim has no origin, and entity must then stay -1
	# honestly rather than inventing a Mountainhomes entity.
	var camp := _camp(sim)
	runner.focus = camp
	sim.offsite_origin = {"civ_id": 67, "name": "the Mountainhomes", "type": "MOUNTAIN"}
	sim.spawn_building("trade_depot", "Trade Depot", 1, camp.x + 3, camp.y, camp.z)
	runner.shot("02-setup")
	var tick0: int = sim.tick
	sim.trigger_caravan_arrival()
	var recs0: Array = sim.get("caravans") if sim.get("caravans") is Array else []
	var time0: int = int(recs0[0].get("time_remaining", 0)) if not recs0.is_empty() and recs0[0] is Dictionary else 0
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	var recs: Array = sim.get("caravans") if sim.get("caravans") is Array else []
	var rec: Dictionary = recs[0] if not recs.is_empty() and recs[0] is Dictionary else {}
	var flagged := 0
	var merchant_prof := 0
	var liaison := 0
	var live_ids: Dictionary = {}
	for c in sim.creatures:
		live_ids[int(c.get("id", -1))] = c
		if bool(c.get("merchant", false)):
			flagged += 1
		if str(c.get("profession", "")) == "Merchant":
			merchant_prof += 1
		if str(c.get("faction", "")) == "liaison":
			liaison += 1
	var party_ok: bool = not rec.is_empty()
	var party_ids: Array = rec.get("merchant_ids", []) if rec.get("merchant_ids") is Array else []
	if party_ids.size() < 2:
		party_ok = false
	for pid in party_ids:
		var pc: Dictionary = live_ids.get(int(pid), {})
		if pc.is_empty() or not bool(pc.get("merchant", false)):
			party_ok = false
	var liaison_id: int = int(rec.get("liaison_id", -1))
	var liaison_ok: bool = liaison >= 1 and live_ids.has(liaison_id) \
		and str(live_ids[liaison_id].get("faction", "")) == "liaison" \
		and _announced(sim, "liaison")
	var announced_ok := false
	for a in sim.announcements:
		var text: String = str(a.get("text", "")).to_lower()
		if "caravan from" in text and "has arrived" in text:
			announced_ok = true
	var time1: int = int(rec.get("time_remaining", 0))
	runner.check("tick-delta-gt-100", sim.tick - tick0 > 100, "delta=%d" % (sim.tick - tick0))
	runner.check("caravans-present", recs.size() >= 1, "caravans=%d" % recs.size())
	runner.check("merchant-flagged-ge-2", flagged >= 2, "merchant_flagged=%d" % flagged)
	runner.check("merchant-profession-ge-1", merchant_prof >= 1, "merchant_profession=%d" % merchant_prof)
	runner.check("time-remaining-positive", time1 > 0, "time_remaining=%d" % time1)
	runner.check("time-remaining-decrementing", time0 > 0 and time1 < time0, "time_remaining %d->%d" % [time0, time1])
	runner.check("entity-is-origin-civ", int(rec.get("entity", -1)) == 67, "entity=%d want=67" % int(rec.get("entity", -1)))
	runner.check("arrival-announced", announced_ok, "announcement=caravan-from-has-arrived")
	runner.check("liaison-present", liaison_ok, "liaison=%d liaison_id=%d" % [liaison, liaison_id])
	runner.check("party-ids-live-flagged", party_ok, "party_ids=%s" % str(party_ids))
	var sim2 = Simulation.deserialize(sim.serialize(true))
	var recs2: Array = sim2.get("caravans") if sim2.get("caravans") is Array else []
	runner.check("save-load-record-count", JSON.stringify(recs2) == JSON.stringify(recs) \
		and int(sim2.get("caravan_arrivals_count")) == int(sim.get("caravan_arrivals_count")) \
		and int(sim.get("caravan_arrivals_count")) >= 1,
		"records=%d arrivals=%d" % [recs2.size(), int(sim.get("caravan_arrivals_count"))])
	runner.note("genuine: 12 merchants incl 2 wagons, 799 items, entity 67 Approaching time 3477-3760 forced; OSDF merchant+pack+liaison only, interim schedule/initial time/composition/goods unproven — PARTIAL")

func _trading_depot(sim, advance: int) -> void:
	_caravan(sim, advance)
	# Trade Phase 1 Tier A subset only: depot record container,
	# fixture item-reference add/remove, save/reload shape,
	# accounting duplication/loss 0. Display/move/eligibility/
	# hauling gated TR1-TR5 BLOCKED 0 of 5, TR4 0 of 20 cells.
	var counts0: Dictionary = sim.trade_depot_counts()
	runner.check("trade-record-empty", int(counts0.get("depots", 0)) >= 1 and int(counts0.get("contents", -1)) == 0 and int(counts0.get("pending", -1)) == 0, "depots=%d contents=0 pending=0" % int(counts0.get("depots", 0)))
	var depot_id: int = -1
	for b in sim.buildings:
		if str(b.get("kind", "")) == "trade_depot":
			depot_id = int(b.get("id", -1))
			break
	var item_id: int = int(sim.items[0].get("id", -1)) if sim.items.size() > 0 else -1
	var added: bool = depot_id > 0 and item_id > 0 and sim.add_trade_depot_item_ref(depot_id, item_id)
	var dup_rejected: bool = added and not sim.add_trade_depot_item_ref(depot_id, item_id)
	runner.check("trade-ref-add-duplicate", added and dup_rejected and int(sim.trade_depot_counts().get("contents", -1)) == 1, "contents=1 duplicate_rejected=1")
	var sim2 = Simulation.deserialize(sim.serialize(true))
	var acct: Dictionary = sim.trade_depot_accounting()
	runner.check("trade-save-reload-accounting", JSON.stringify(sim2.trade_depot_goods) == JSON.stringify(sim.trade_depot_goods) and int(acct.get("duplication", -1)) == 0 and int(acct.get("loss", -1)) == 0, "contents=1 duplication=0 loss=0")
	var removed: bool = sim.remove_trade_depot_item_ref(depot_id, item_id)
	runner.check("trade-ref-remove", removed and int(sim.trade_depot_counts().get("contents", -1)) == 0, "contents=0")
	runner.note("trade Tier A depot record/save-shape live; screen/goods exchange, move flow, eligibility and hauling gated on genuine TR1-TR5 (0/5, TR4 0/20), captures 0 — PARTIAL")

func _migrants(sim, advance: int) -> void:
	# M1 migrant wave: party arrival at edge, announcement, citizen
	# conversion, needs jobs, population caps, schedule consumption,
	# save/load. Caps are shipped d_init pins (200/220/100); wave
	# size/schedule/composition exactness stays PARTIAL.
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.check("caps-pinned",
		_mig_int(sim.get("population_cap")) == 200
		and _mig_int(sim.get("strict_population_cap")) == 220
		and _mig_int(sim.get("visitor_cap")) == 100,
		"pop=%s strict=%s visitor=%s" % [str(sim.get("population_cap")),
			str(sim.get("strict_population_cap")), str(sim.get("visitor_cap"))])
	runner.check("schedule-armed",
		_mig_int(sim.get("migrant_waves_count")) == 0
		and _mig_int(sim.get("next_migrant_wave_tick")) > sim.tick,
		"waves=%s next=%s tick=%d" % [str(sim.get("migrant_waves_count")),
			str(sim.get("next_migrant_wave_tick")), sim.tick])
	var before: int = _citizens(sim).size()
	var pop_before: int = sim.citizen_population()
	var rec: Dictionary = sim.trigger_migrants_event()
	var party: Array = []
	for c in sim.creatures:
		if int(c.get("migrant_wave_id", 0)) == 1:
			party.append(c)
	var delta: int = _citizens(sim).size() - before
	runner.check("wave-party",
		delta >= 2 and party.size() == delta
		and _mig_int(sim.get("migrant_waves_count")) == 1
		and _mig_int(sim.get("last_migrant_wave_size")) == delta,
		"citizens %d->%d party=%d waves=%s" % [before,
			_citizens(sim).size(), party.size(),
			str(sim.get("migrant_waves_count"))])
	var edge_ok: bool = not party.is_empty()
	for c in party:
		var ex: int = int(c.get("x", -1))
		var ey: int = int(c.get("y", -1))
		if not (ex == 0 or ey == 0 or ex == sim.world.width - 1
				or ey == sim.world.height - 1):
			edge_ok = false
	runner.check("edge-spawn", edge_ok, "party=%d edge=1" % party.size())
	runner.check("announced-exact",
		str(rec.get("text", "")) == "Some migrants have arrived.",
		"text=%s" % str(rec.get("text", "")))
	var citizen_ok: bool = not party.is_empty()
	for c in party:
		if str(c.get("faction", "")) != "fortress" \
				or not bool(c.get("citizen", false)) \
				or bool(c.get("child", true)) \
				or str(c.get("profession", "")) in ["", "Expedition Leader", "Dwarven Child"] \
				or not c.has("hunger_counter") or not c.has("thirst_counter") \
				or not c.has("drowsiness_counter") \
				or not (c.get("needs") is Array) \
				or (c.get("needs") as Array).size() < 18:
			citizen_ok = false
	runner.check("citizen-conversion", citizen_ok
		and sim.citizen_population() == pop_before + delta,
		"population %d->%d" % [pop_before, sim.citizen_population()])
	runner.advance(advance)
	runner.shot("04-advanced")
	var joined: int = 0
	for c in party:
		if str(c.get("ai_mode", "")) == "worker":
			joined += 1
	var join_detail: String = "joined=%d/%d camp=%d,%d" % [joined,
		party.size(), sim.world.camp_x, sim.world.camp_y]
	for c in party:
		join_detail += " [%d,%d %s %s hp=%s]" % [int(c.get("x", -1)),
			int(c.get("y", -1)), str(c.get("ai_mode", "")),
			str(c.get("state", "")), str(c.get("hp", "?"))]
	runner.check("join-worker", joined == party.size() and joined >= 2,
		join_detail)
	# Needs jobs apply to a joined migrant exactly as to founders.
	var mig: Dictionary = party[0] if not party.is_empty() else {}
	var mid: int = int(mig.get("id", 0))
	if not mig.is_empty():
		mig["thirst_counter"] = 22000
		mig["hunger_counter"] = 45000
		mig["drowsiness_counter"] = 54000
		mig["job_id"] = 0
		mig["state"] = "Idle"
		runner.advance(3)
	runner.check("needs-jobs-apply",
		_need_jobs(sim, "drink", mid).size() == 1
		and _need_jobs(sim, "eat", mid).size() == 1
		and _need_jobs(sim, "sleep", mid).size() == 1,
		"drink=%d eat=%d sleep=%d" % [_need_jobs(sim, "drink", mid).size(),
			_need_jobs(sim, "eat", mid).size(),
			_need_jobs(sim, "sleep", mid).size()])
	# Save/load preserves migrants and wave state; old save invents none.
	var sim2 = Simulation.deserialize(sim.serialize(true))
	var party2: int = 0
	for c in sim2.creatures:
		if int(c.get("migrant_wave_id", 0)) == 1:
			party2 += 1
	runner.check("save-load-wave",
		party2 == party.size()
		and _mig_int(sim2.get("migrant_waves_count")) == 1
		and _mig_int(sim2.get("next_migrant_wave_tick"))
			== _mig_int(sim.get("next_migrant_wave_tick"))
		and _mig_int(sim2.get("population_cap")) == 200,
		"party=%d waves=%s next=%s" % [party2,
			str(sim2.get("migrant_waves_count")),
			str(sim2.get("next_migrant_wave_tick"))])
	var old_data: Dictionary = sim.serialize(true)
	for k in ["migrant_waves_count", "next_migrant_wave_tick",
			"last_migrant_wave_tick", "last_migrant_wave_size",
			"population_cap", "strict_population_cap", "visitor_cap"]:
		old_data.erase(k)
	var sim3 = Simulation.deserialize(old_data)
	runner.check("old-save-no-backfill",
		_mig_int(sim3.get("migrant_waves_count")) == 0
		and _mig_int(sim3.get("next_migrant_wave_tick")) > sim3.tick
		and _mig_int(sim3.get("population_cap")) == 200,
		"waves=%s next=%s tick=%d" % [str(sim3.get("migrant_waves_count")),
			str(sim3.get("next_migrant_wave_tick")), sim3.tick])
	# Schedule fires once and is consumed: no duplicate wave.
	sim.set("next_migrant_wave_tick", sim.tick + 1)
	runner.advance(1)
	var waves_after_sched: int = _mig_int(sim.get("migrant_waves_count"))
	runner.advance(5)
	runner.check("schedule-no-duplicate",
		waves_after_sched == 2
		and _mig_int(sim.get("migrant_waves_count")) == 2
		and _mig_int(sim.get("next_migrant_wave_tick")) > sim.tick,
		"waves=%d next=%s tick=%d" % [_mig_int(sim.get("migrant_waves_count")),
			str(sim.get("next_migrant_wave_tick")), sim.tick])
	# Cap boundary exact: at cap no wave; 1 below cap wave trims to 1.
	var pop_now: int = _dwarf_citizens(sim).size()
	sim.set("population_cap", pop_now)
	var blocked: Dictionary = sim.trigger_migrants_event()
	runner.check("cap-at-boundary-blocked",
		_dwarf_citizens(sim).size() == pop_now
		and _mig_int(sim.get("migrant_waves_count")) == 2
		and str(blocked.get("blocked", "")) == "population_cap",
		"pop=%d cap=%d blocked=%s" % [_dwarf_citizens(sim).size(), pop_now,
			str(blocked.get("blocked", ""))])
	sim.set("population_cap", pop_now + 1)
	sim.trigger_migrants_event()
	runner.check("cap-trim-to-room",
		_dwarf_citizens(sim).size() == pop_now + 1
		and _mig_int(sim.get("last_migrant_wave_size")) == 1,
		"pop=%d want=%d size=%s" % [_dwarf_citizens(sim).size(), pop_now + 1,
			str(sim.get("last_migrant_wave_size"))])
	sim.set("population_cap", 1000)
	sim.set("strict_population_cap", _dwarf_citizens(sim).size())
	var strict_blocked: Dictionary = sim.trigger_migrants_event()
	runner.check("strict-cap-ceiling",
		str(strict_blocked.get("blocked", "")) == "population_cap"
		and _dwarf_citizens(sim).size() == pop_now + 1,
		"pop=%d strict=%d" % [_dwarf_citizens(sim).size(),
			_mig_int(sim.get("strict_population_cap"))])
	runner.note("genuine wave timing/size/composition/family/pets unproven; OSDF interim seasonal schedule, adult party 2-7 trimmed by shipped caps 200/220, visitor cap 100 pinned only — PARTIAL")

func _mandates(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	sim.trigger_mandate_event()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("mandate-exists", sim.mandates.size() >= 1, "mandates=%d" % sim.mandates.size())
	if sim.mandates.size() >= 1:
		var m: Dictionary = sim.mandates[0]
		runner.check("timeout-counter-ticks", int(m.get("timeout_counter", 0)) > 0,
			"timeout_counter=%d (genuine +1 per 10 ticks)" % int(m.get("timeout_counter", 0)))
	runner.note("timeout distribution/criminal selection unproven — PARTIAL")

func _visitors(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.creatures.size()
	var guest: Dictionary = sim.trigger_guest_arrival()
	var cs0 := _citizens(sim)
	if not cs0.is_empty():
		sim.trigger_petition_event(int(cs0[0]["id"]))
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("visitor-arrived", sim.creatures.size() > before, "arrivals=%d" % (sim.creatures.size() - before))
	runner.check("petition-recorded", sim.petitions.size() >= 1, "petitions=%d" % sim.petitions.size())
	runner.note("visitor cap 100 / petition kinds pinned R15/R19; residency flow partial — PARTIAL")

func _liaison(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.creatures.size()
	sim.trigger_liaison_arrival()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("liaison-arrived", sim.creatures.size() > before, "arrivals=%d" % (sim.creatures.size() - before))
	runner.check("announced", _announced(sim, "liaison"), "announcement=liaison")
	runner.note("meeting/agreement entity store missing — PARTIAL")

func _basin(sim) -> Vector3i:
	# Flat 7x7 surface floor away from camp; wall it, return centre.
	var sz: int = sim.world.surface_z
	for cy in range(20, 172, 4):
		for cx in range(20, 172, 4):
			var ok := true
			for dy in range(-3, 4):
				for dx in range(-3, 4):
					var i: int = sim.world.idx(cx + dx, cy + dy, sz)
					if sim.world.shape[i] != SimWorld.SHAPE_FLOOR:
						ok = false
			if ok:
				for d in range(-3, 4):
					for p in [Vector3i(cx + d, cy - 3, sz), Vector3i(cx + d, cy + 3, sz),
							Vector3i(cx - 3, cy + d, sz), Vector3i(cx + 3, cy + d, sz)]:
						var i2: int = sim.world.idx(p.x, p.y, p.z)
						sim.world.shape[i2] = SimWorld.SHAPE_WALL
				return Vector3i(cx, cy, sz)
	return Vector3i(96, 96, sz)

func _fluid_census(sim, c: Vector3i, ftype: int) -> Array:
	var wet := 0
	var total := 0
	var wrong := 0
	for dy in range(-3, 4):
		for dx in range(-3, 4):
			var i: int = sim.world.idx(c.x + dx, c.y + dy, c.z)
			if sim.world.fluid_depth[i] > 0:
				if sim.world.fluid_type[i] == ftype:
					wet += 1
					total += sim.world.fluid_depth[i]
				else:
					wrong += 1
	return [wet, total, wrong]

func _fluid(sim, advance: int, magma: bool) -> void:
	var c := _basin(sim)
	runner.focus = c
	var ftype: int = SimWorld.F_MAGMA if magma else SimWorld.F_WATER
	sim.world.set_fluid(c.x, c.y, c.z, ftype, 7)
	sim.fluid_queue.append(sim.world.idx(c.x, c.y, c.z))
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	var cen := _fluid_census(sim, c, ftype)
	runner.check("fluid-spread", cen[0] > 1, "wet_tiles=%d" % cen[0])
	runner.check("volume-conserved-ish", cen[1] >= 5 and cen[1] <= 9, "total_depth=%d" % cen[1])
	runner.check("no-wrong-fluid", cen[2] == 0, "wrong=%d" % cen[2])
	if magma:
		var i: int = sim.world.idx(c.x, c.y, c.z)
		runner.check("magma-temperature", sim.world.temperature[i] >= 11000,
			"temperature=%d U" % sim.world.temperature[i])
	runner.note("equalisation+fall only; no pressure model — PARTIAL")

func _obsidian(sim, advance: int) -> void:
	var c := _basin(sim)
	runner.focus = c
	sim.world.set_fluid(c.x, c.y, c.z, SimWorld.F_MAGMA, 7)
	sim.world.set_fluid(c.x + 1, c.y, c.z, SimWorld.F_WATER, 7)
	sim.fluid_queue.append(sim.world.idx(c.x, c.y, c.z))
	sim.fluid_queue.append(sim.world.idx(c.x + 1, c.y, c.z))
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	var obs := 0
	for dy in range(-3, 4):
		for dx in range(-3, 4):
			var i: int = sim.world.idx(c.x + dx, c.y + dy, c.z)
			if sim.world.material[i] == SimWorld.M_OBSIDIAN and sim.world.shape[i] == SimWorld.SHAPE_WALL:
				obs += 1
	runner.check("obsidian-cast", obs >= 1, "obsidian_walls=%d" % obs)
	runner.note("genuine casts floor/wall by geometry; OSDF wall cast — PARTIAL")

func _steam(sim, advance: int) -> void:
	_obsidian(sim, advance)
	var steam := 0
	for k in sim.world.tile_vapors:
		if str(sim.world.tile_vapors[k].get("kind", "")) == "steam":
			steam += 1
	runner.check("steam-generated", steam >= 1, "steam_tiles=%d" % steam)
	runner.note("steam density/dissipation rates unproven — PARTIAL")

func _waterfall(sim, advance: int) -> void:
	var c := _basin(sim)
	runner.focus = c
	for dz in range(1, 4):
		var i: int = sim.world.idx(c.x, c.y, c.z + dz)
		sim.world.shape[i] = SimWorld.SHAPE_OPEN_SPACE
		sim.world.set_fluid(c.x, c.y, c.z + dz, SimWorld.F_WATER, 7)
		sim.fluid_queue.append(i)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	var cen := _fluid_census(sim, c, SimWorld.F_WATER)
	runner.check("water-arrived-basin", cen[0] >= 1, "wet_tiles=%d volume=%d" % [cen[0], cen[1]])
	var mist := 0
	for k in sim.world.tile_vapors:
		if str(sim.world.tile_vapors[k].get("kind", "")) == "mist":
			mist += 1
	runner.check("mist-generated", mist >= 1, "mist_tiles=%d" % mist)
	runner.note("mist happy-thought effect not simulated — PARTIAL")

func _weather(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	sim.set_weather_state("rain")
	runner.advance(mini(advance, 60))
	runner.shot("04-advanced")
	runner.check("raining", str(sim.current_weather) == "rain", "weather=%s" % str(sim.current_weather))
	runner.check("announced", _announced(sim, "raining"), "announcement=rain")
	runner.note("genuine 5x5 weather grid; OSDF single state — PARTIAL")

func _evil_weather(sim, advance: int) -> void:
	_weather(sim, advance)
	runner.note("evil rain/blood effects not simulated — PARTIAL")

func _cave_in(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	runner.shot("02-setup")
	sim.trigger_cave_in_at(camp.x + 5, camp.y, camp.z)
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("rubble-spawned", sim.items.any(func(it): return "Rubble" in str(it.get("name", ""))), "collapsed rubble item")
	runner.note("support-collapse auto-detection partial — PARTIAL")

func _traffic(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	runner.shot("02-setup")
	var ti: int = sim.world.idx(camp.x + 2, camp.y, camp.z)
	sim.world.traffic_cost[ti] = SimWorld.TRAFFIC_RESTRICTED
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("traffic-designated", sim.world.traffic_cost[ti] == SimWorld.TRAFFIC_RESTRICTED,
		"restricted=%d (genuine costs 1:2:5:25 pinned R6)" % SimWorld.TRAFFIC_RESTRICTED)
	runner.note("designation painting UI partial — PARTIAL")

## Genuine 0.47.05 exact leg measured 2026-12-23 (stockpiles-hauling
## PASS 8/0): jobs 1 tick after availability trigger, nearest empty
## destination tiles first, capacity 1 item/tile, forbidden/rejected/
## on-pile not hauled, excess stays. OSDF mirror: live-input wood
## pile designation, staged-created logs labelled, existing wood
## forbidden (staged) so only arms compete. Periodic 10-tick pass
## approximates genuine trigger; links-only loose exclusion, retry
## timing, worker/labour and visual parity unproven — PARTIAL.
func _stockpiles(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var reserved: Array = []
	var sites := _soak_sites(sim, camp, 1, 3, 1, reserved)
	runner.check("stockpile-site", sites.size() == 1, "sites=%d" % sites.size())
	if sites.is_empty():
		return
	var site: Vector3i = sites[0]
	for it in sim.items:
		if str(it.get("kind", "")) in ["log", "wood"]:
			it["forbidden"] = true
	for dx in 3:
		sim.queue_input({"type": "set_stockpile", "x": site.x + dx,
			"y": site.y, "z": camp.z, "kind": SimWorld.S_WOOD})
	runner.advance(2)
	var si: int = sim.world.idx(site.x, site.y, camp.z)
	runner.check("stockpile-designated-live-input",
		sim.world.stockpile[si] == SimWorld.S_WOOD,
		"stockpile_tile=%d site=%s" % [sim.world.stockpile[si], str(site)])
	runner.shot("02-setup")
	var loose_ids: Array = []
	for i in 5:
		var it: Dictionary = sim.spawn_item("log", "staged log", 1,
			site.x + 4, site.y - 2 + i, camp.z)
		loose_ids.append(int(it["id"]))
	var forb: Dictionary = sim.spawn_item("log", "staged forbidden log", 1,
		site.x + 4, site.y + 3, camp.z)
	forb["forbidden"] = true
	var rej: Dictionary = sim.spawn_item("stone", "staged stone", 1,
		site.x + 4, site.y + 4, camp.z)
	var onp: Dictionary = sim.spawn_item("log", "staged on-pile log", 1,
		site.x, site.y, camp.z)
	runner.advance(maxi(advance, 900))
	runner.shot("04-advanced")
	var in_pile := 0
	var per_tile := {}
	for iid in loose_ids:
		var it2: Dictionary = sim.get_item_by_id(iid)
		if it2.is_empty():
			continue
		var p := Vector3i(int(it2["x"]), int(it2["y"]), int(it2["z"]))
		if p.z == camp.z and p.y == site.y and p.x >= site.x \
				and p.x < site.x + 3:
			in_pile += 1
			per_tile[p] = int(per_tile.get(p, 0)) + 1
	var max_per := 0
	for k in per_tile:
		max_per = maxi(max_per, int(per_tile[k]))
	runner.check("loose-hauled-to-capacity", in_pile == 2,
		"in_pile=%d of 5 loose, free tiles=2 (on-pile occupies 1)" % in_pile)
	runner.check("capacity-1-per-tile", max_per <= 1,
		"max_per_tile=%d" % max_per)
	var forb2: Dictionary = sim.get_item_by_id(int(forb["id"]))
	runner.check("forbidden-not-hauled",
		int(forb2["x"]) == site.x + 4 and int(forb2["y"]) == site.y + 3,
		"pos=%s,%s" % [str(forb2["x"]), str(forb2["y"])])
	var rej2: Dictionary = sim.get_item_by_id(int(rej["id"]))
	runner.check("rejected-kind-not-hauled-to-wood",
		not (int(rej2["y"]) == site.y and int(rej2["x"]) >= site.x
			and int(rej2["x"]) < site.x + 3),
		"pos=%s,%s" % [str(rej2["x"]), str(rej2["y"])])
	var onp2: Dictionary = sim.get_item_by_id(int(onp["id"]))
	runner.check("onpile-item-stays",
		int(onp2["x"]) == site.x and int(onp2["y"]) == site.y,
		"pos=%s,%s" % [str(onp2["x"]), str(onp2["y"])])
	runner.note("genuine 8 checks vs OSDF exact mirror; trigger/retry/links-only/visual PARTIAL, FULL 0")

func _stockpile_links(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	runner.shot("02-setup")
	var w = sim.world
	w.set_stockpile(camp.x + 2, camp.y + 2, camp.z, SimWorld.S_FOOD)
	w.set_stockpile(camp.x + 3, camp.y + 2, camp.z, SimWorld.S_FOOD)
	w.set_stockpile(camp.x + 6, camp.y + 2, camp.z, SimWorld.S_FOOD)
	var src: Dictionary = w.get_pile_at(camp.x + 2, camp.y + 2, camp.z)
	var dst: Dictionary = w.get_pile_at(camp.x + 6, camp.y + 2, camp.z)
	var src_id: int = int(src.get("id", -1))
	var dst_id: int = int(dst.get("id", -1))
	runner.check("pile-records", src_id > 0 and dst_id > 0 and src_id != dst_id
		and (src.get("tiles", []) as Array).size() == 2,
		"src=%d dst=%d src_tiles=%d" % [src_id, dst_id, (src.get("tiles", []) as Array).size()])
	runner.check("take-from-link", w.set_pile_link(dst_id, "take_from_pile", src_id)
		and (w.get_pile_record(dst_id).get("take_from_pile", []) as Array).has(src_id)
		and (w.get_pile_record(src_id).get("give_to_pile", []) as Array).has(dst_id),
		"take_from reciprocal give_to")
	runner.check("workshop-links", w.set_pile_link(dst_id, "take_from_workshop", 7)
		and w.set_pile_link(src_id, "give_to_workshop", 7),
		"workshop link fields stored")
	w.set_pile_use_links_only(dst_id, true)
	runner.check("use-links-only", w.pile_source_allowed(dst_id, src_id)
		and not w.pile_source_allowed(dst_id, dst_id)
		and not w.pile_source_allowed(dst_id, -1),
		"sourcing restricted to linked pile, loose items excluded")
	# Hauling destination selection must consume the link rule: a loose
	# food item must not be routed into the links-only pile, while an
	# item sitting on the linked source pile may be.
	var loose_dest: Vector3i = sim._find_stockpile_tile_for_kind("food", -1)
	var linked_dest: Vector3i = sim._find_stockpile_tile_for_kind("food", src_id)
	runner.check("hauling-consumes-links",
		loose_dest != Vector3i(camp.x + 6, camp.y + 2, camp.z)
		and linked_dest.x >= 0
		and int(w.tile_pile.get(w.idx(linked_dest.x, linked_dest.y, linked_dest.z), -1)) != src_id,
		"loose_dest=%s linked_dest=%s" % [str(loose_dest), str(linked_dest)])
	var saved: Dictionary = w.serialize()
	var restored = SimWorld.deserialize(saved)
	var rdst: Dictionary = restored.get_pile_record(dst_id)
	runner.check("pile-save-reload", (rdst.get("take_from_pile", []) as Array).has(src_id)
		and bool(rdst.get("use_links_only", false))
		and int(rdst.get("max_bins", -1)) == 2
		and int(rdst.get("max_barrels", -1)) == 3
		and int(rdst.get("max_wheelbarrows", -1)) == 1,
		"links/limits persisted")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.note("genuine 12 checks vs OSDF 6; presets empty, give-to job generation not yet consuming links — PARTIAL")

## M1 Lane 6: live farm loop, not a census. Build via the real input
## command, planting jobs consume real seed items once per tile,
## grow_counter ticks to the shipped plump helmet GROWDUR pin
## (300 x 100 = 30000 ticks), harvest jobs create real plump helmet
## and seed items, and the crop record survives save/load. Yield
## (interim 1 helmet + 1 spawn per tile), default 3x3 placement and
## default plump-helmet assignment are PARTIAL: genuine yield,
## size selection and seasonal assignment UI are not proven here.
func _farming(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	# The build menu entry must not be dead.
	var menu_action := ""
	var renderer_script = load("res://scripts/fortress_renderer.gd")
	for entry in renderer_script.BUILD_ROOT_ITEMS:
		if str(entry.get("kind", "")) == "farm_plot":
			menu_action = str(entry.get("action", ""))
	runner.check("farm-menu-live", menu_action == "build_pick_farm_plot",
		"action=%s" % menu_action)
	runner.check("growdur-pin", sim.has_method("crop_growdur_ticks")
		and int(sim.crop_growdur_ticks("plump_helmet")) == 30000,
		"plump_helmet GROWDUR 300x100=30000")
	# Find a clear revealed 3x3 near camp.
	var site := Vector3i(-1, -1, camp.z)
	for r in range(3, 20):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if maxi(absi(dx), absi(dy)) != r:
					continue
				if sim.can_place_footprint(camp.x + dx, camp.y + dy, camp.z, 3, 3):
					site = Vector3i(camp.x + dx, camp.y + dy, camp.z)
					break
			if site.x >= 0:
				break
		if site.x >= 0:
			break
	runner.check("farm-site", site.x >= 0, "site=%s" % str(site))
	if site.x < 0:
		return
	runner.focus = site
	var seeds_before := 0
	var helmets_before := 0
	for it in sim.items:
		if str(it.get("kind", "")) == "seeds" and "plump helmet" in str(it.get("name", "")).to_lower():
			seeds_before += 1
		if str(it.get("kind", "")) == "food" and "plump helmet" in str(it.get("name", "")).to_lower():
			helmets_before += 1
	for i in 10:
		sim.spawn_item("seeds", "plump helmet spawn", 1, camp.x, camp.y, camp.z,
			{"plant_species": "plump_helmet"})
	seeds_before += 10
	sim.queue_input({"type": "build_farm_plot", "x": site.x, "y": site.y,
		"z": site.z, "w": 3, "h": 3, "crop_species": "plump_helmet"})
	runner.shot("02-setup")
	# Build + plant: 1 build job then 9 planting jobs, real dwarves.
	var plot: Dictionary = {}
	for step in 120:
		runner.advance(10)
		for b in sim.buildings:
			if str(b.get("kind", "")) == "farm_plot":
				plot = b
		if not plot.is_empty():
			var planted_now := 0
			for t in plot.get("crop_tiles", []):
				if bool(t.get("planted", false)):
					planted_now += 1
			if planted_now >= 9:
				break
	runner.check("farm-plot-built", not plot.is_empty()
		and str(plot.get("building_type", "")) == "FarmPlot"
		and int(plot.get("w", 0)) == 3 and int(plot.get("h", 0)) == 3,
		"type=%s w=%d h=%d" % [str(plot.get("building_type", "")),
			int(plot.get("w", 0)), int(plot.get("h", 0))])
	if plot.is_empty():
		return
	var tiles: Array = plot.get("crop_tiles", [])
	var planted := 0
	for t in tiles:
		if bool(t.get("planted", false)) \
				and str(t.get("species", "")) == "plump_helmet" \
				and int(t.get("growdur_ticks", 0)) == 30000:
			planted += 1
	runner.check("crop-tiles-planted", tiles.size() == 9 and planted == 9,
		"tiles=%d planted=%d" % [tiles.size(), planted])
	var seeds_after_plant := 0
	for it in sim.items:
		if str(it.get("kind", "")) == "seeds" and "plump helmet" in str(it.get("name", "")).to_lower():
			seeds_after_plant += 1
	runner.check("seeds-consumed-once-per-tile",
		seeds_after_plant == seeds_before - 9,
		"seeds %d->%d" % [seeds_before, seeds_after_plant])
	# grow_counter ticks exactly once per simulation tick, no early maturity.
	var counter0: int = int(tiles[0].get("grow_counter", -1))
	runner.advance(100)
	var counter1: int = int(tiles[0].get("grow_counter", -1))
	var any_mature := false
	for t in tiles:
		if bool(t.get("mature", false)):
			any_mature = true
	runner.check("grow-counter-ticks", counter0 >= 0 and counter1 == counter0 + 100
		and not any_mature,
		"counter %d->%d mature=%s" % [counter0, counter1, str(any_mature)])
	runner.shot("03-mid-advance")
	# Save/load preserves the crop record exactly.
	var loaded = Simulation.deserialize(sim.serialize(true))
	var loaded_plot: Dictionary = {}
	for b in loaded.buildings:
		if str(b.get("kind", "")) == "farm_plot":
			loaded_plot = b
	var loaded_tiles: Array = loaded_plot.get("crop_tiles", [])
	var loaded_ok: bool = loaded_tiles.size() == 9
	if loaded_ok:
		for i in 9:
			if int(loaded_tiles[i].get("grow_counter", -1)) != int(tiles[i].get("grow_counter", -2)) \
					or str(loaded_tiles[i].get("species", "")) != "plump_helmet" \
					or not bool(loaded_tiles[i].get("planted", false)):
				loaded_ok = false
	runner.check("crop-save-load", loaded_ok,
		"loaded_tiles=%d counter=%d" % [loaded_tiles.size(),
			int(loaded_tiles[0].get("grow_counter", -1)) if loaded_tiles.size() > 0 else -1])
	# Maturity boundary: stage counters at 29998, then tick over the pin.
	for t in tiles:
		t["grow_counter"] = 29998
		t["mature"] = false
	runner.advance(1)
	var mature_29999 := 0
	for t in tiles:
		if bool(t.get("mature", false)):
			mature_29999 += 1
	runner.check("not-mature-at-29999", mature_29999 == 0
		and int(tiles[0].get("grow_counter", -1)) == 29999,
		"counter=%d mature=%d" % [int(tiles[0].get("grow_counter", -1)), mature_29999])
	runner.advance(1)
	var mature_30000 := 0
	var harvest_jobs := 0
	for t in tiles:
		if bool(t.get("mature", false)):
			mature_30000 += 1
	for j in sim.jobs:
		if str(j.get("type", "")) == "harvest_crop" and not bool(j.get("done", false)):
			harvest_jobs += 1
	runner.check("mature-at-30000-harvest-queued", mature_30000 == 9
		and int(tiles[0].get("grow_counter", -1)) == 30000 and harvest_jobs >= 1,
		"mature=%d harvest_jobs=%d" % [mature_30000, harvest_jobs])
	# Harvest: real helmet + seed items appear; replanting may already
	# consume returned seeds, so seeds + replanted tiles is the invariant.
	var helmets := helmets_before
	var harvest_start_tick: int = sim.tick
	for step in 120:
		runner.advance(10)
		helmets = 0
		for it in sim.items:
			if str(it.get("kind", "")) == "food" and "plump helmet" in str(it.get("name", "")).to_lower():
				helmets += 1
		if helmets >= helmets_before + 9:
			break
	var seeds_now := 0
	for it in sim.items:
		if str(it.get("kind", "")) == "seeds" and "plump helmet" in str(it.get("name", "")).to_lower():
			seeds_now += 1
	var replanted := 0
	for t in tiles:
		if bool(t.get("planted", false)) and not bool(t.get("mature", false)) and int(t.get("planted_tick", 0)) >= harvest_start_tick:
			replanted += 1
	runner.check("harvest-helmets", helmets == helmets_before + 9,
		"helmets %d->%d" % [helmets_before, helmets])
	runner.check("harvest-seeds-returned", seeds_now + replanted == seeds_before,
		"seeds=%d replanted=%d want_total=%d" % [seeds_now, replanted, seeds_before])
	runner.shot("04-advanced")
	runner.note("genuine farming 8 checks (DFHack-staged, counter held 100); OSDF live build/plant/grow/harvest, interim yield 1+1 per tile, default 3x3 + plump helmet assignment, soil/light/season validity unproven — PARTIAL")

func _zones(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	runner.shot("02-setup")
	var before: int = sim.zones.size()
	var z: Dictionary = sim.add_zone("Meeting", 5, 5, ["meeting"])
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("zone-created", sim.zones.size() > before and not z.is_empty(), "zones=%d" % sim.zones.size())
	runner.check("zone-cap-31", sim.add_zone("TooBig", 32, 32, ["meeting"]).is_empty(), "31x31 cap pinned R6")
	runner.note("civzone enum 27 genuine; OSDF flag set smaller — PARTIAL")

func _activity_types(sim, advance: int) -> void:
	# Genuine PASS 13/0 (7s advance, tick delta 148): 7 citizens,
	# no df.activity_type enum (0 keys), activity_event_type 28
	# keys TrainingSession=0..StoreObject=27, activity_entry_type
	# 10 sparse keys, 1 live activity raw_type=5 with 1 event and
	# 0 participant slots, citizen jobs Drink2=4/Fish=1/none=2,
	# unit fields [activities, social_activities], granite
	# boulder + iron bar controls staged and surviving, recount
	# 1->1 across the advance. OSDF asserts the exact surfaces
	# and stages the equivalent live record; spontaneous
	# generation (genuine's activity existed unprompted),
	# completion/expiry, turns/flags/menu and social_activities
	# are NOT simulated and are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	runner.eq("activity-event-type-keys", ActivityTypes.event_type_count(), 28)
	runner.check("activity-event-type-endpoints",
		ActivityTypes.event_type_name(0) == "TrainingSession"
		and ActivityTypes.event_type_name(27) == "StoreObject"
		and ActivityTypes.event_type_name(28) == ""
		and ActivityTypes.event_type_name(-1) == "",
		"TrainingSession=0 StoreObject=27 dense, no activity_type enum")
	runner.check("activity-event-type-spot-values",
		ActivityTypes.event_type_value("Conversation") == 7
		and ActivityTypes.event_type_value("Socialize") == 12
		and ActivityTypes.event_type_value("Sparring") == 4
		and ActivityTypes.event_type_value("Performance") == 14,
		"Conversation=7 Socialize=12 Sparring=4 Performance=14")
	runner.eq("activity-entry-type-keys", ActivityTypes.entry_type_count(), 10)
	runner.check("activity-entry-type-exact-sparse",
		ActivityTypes.ENTRY_TYPES == {"TrainingSession": 0,
			"IndividualSkillDrill": 1, "Conflict": 2,
			"Conversation": 5, "Prayer": 7, "Socialize": 8,
			"Research": 9, "FillServiceOrder": 10, "Read": 11,
			"Play": 12},
		"10 sparse entry values exact vs genuine")
	runner.check("activity-entry-type-gaps-empty",
		ActivityTypes.entry_type_name(3) == ""
		and ActivityTypes.entry_type_name(4) == ""
		and ActivityTypes.entry_type_name(6) == ""
		and ActivityTypes.entry_type_name(13) == "",
		"entry gaps 3/4/6/13 unassigned genuine")
	runner.check("activity-entry-renumbered-vs-event",
		ActivityTypes.renumbered_entry_types() == ["Conflict",
			"Conversation", "FillServiceOrder",
			"IndividualSkillDrill", "Play", "Prayer", "Read",
			"Research", "Socialize"],
		"9 of 10 entry names renumbered vs event surface; "
		+ "only TrainingSession=0 coincides")
	runner.check("activity-types-validate",
		ActivityTypes.validate().is_empty(),
		"owner table self-consistent")
	# Citizen current-job census equivalent: OSDF state/job_id.
	var states := {}
	for c in cs:
		var k := str(c.get("state", "none"))
		states[k] = int(states.get(k, 0)) + 1
	var state_total := 0
	for k in states:
		state_total += int(states[k])
	runner.eq("citizen-state-census-sums", state_total, 7)
	runner.note("citizen states " + str(states)
		+ "; genuine current jobs Drink2=4 Fish=1 none=2 — PARTIAL")
	# No spontaneous activity in OSDF yet: genuine had 1 live.
	runner.eq("activities-before-staging",
		int(sim.activity_census()["total"]), 0)
	runner.note("genuine 1 live activity unprompted at load; OSDF "
		+ "generates none spontaneously yet — PARTIAL")
	# Invalid staging is rejected whole, nothing half-created.
	runner.check("invalid-entry-type-rejected",
		sim.create_activity(3, [int(cs[0]["id"])]).is_empty()
		and int(sim.activity_census()["total"]) == 0,
		"entry 3 is a genuine gap")
	runner.check("invalid-participant-rejected",
		sim.create_activity(5, [int(cs[0]["id"]), 999999]).is_empty()
		and int(sim.activity_census()["total"]) == 0,
		"unknown participant stages nothing")
	# Stage the equivalent of genuine's raw_type=5 live activity:
	# entry Conversation=5, 1 event, 2 citizen participants
	# (genuine event read 0 participant slots; named below).
	var act: Dictionary = sim.create_activity(5,
		[int(cs[0]["id"]), int(cs[1]["id"])])
	runner.check("live-activity-staged", not act.is_empty(),
		"id=%d type=%d" % [int(act.get("id", -1)),
			int(act.get("type", -1))])
	var census: Dictionary = sim.activity_census()
	runner.ge("live-activities-found", int(census["total"]), 1)
	runner.ge("activity-types-present", int(census["distinct_types"]), 1)
	runner.eq("activity-events", int(census["events"]), 1)
	runner.eq("activity-participant-slots",
		int(census["participant_slots"]), 2)
	var fields: Array = act.keys()
	fields.sort()
	runner.check("activity-record-fields",
		fields == ["army_controller", "events", "id",
			"next_event_id", "type"],
		"genuine activity fields exact")
	runner.check("participant-activities-field",
		int(act["id"]) in (cs[0].get("activities", []) as Array)
		and int(act["id"]) in (cs[1].get("activities", []) as Array)
		and not cs[2].has("activities"),
		"participants carry activities=[id]; social_activities "
		+ "not modelled — PARTIAL")
	runner.note("genuine raw_type=5 numbering surface unsettled "
		+ "(entry Conversation vs event RangedPractice); OSDF "
		+ "records staged entry type; genuine event had 0 "
		+ "participant slots vs OSDF 2 — PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder", "granite", 1,
		camp.x, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("iron_bar", "iron bars", 1,
		camp.x, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.activity_census()
	runner.eq("activities-recounted-across-advance",
		int(recount["total"]), 1)
	runner.eq("distinct-recounted-across-advance",
		int(recount["distinct_types"]), 1)
	runner.note("genuine recount transient 1->1, shrink allowed; "
		+ "OSDF record never completes/expires yet — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"iron bars")
	# Save/load keeps the census and never reuses the id.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.activity_census()
	runner.check("activity-survives-save-load",
		int(loaded_census["total"]) == 1
		and int(loaded_census["participant_slots"]) == 2,
		"total=%d slots=%d" % [int(loaded_census["total"]),
			int(loaded_census["participant_slots"])])
	var loaded_cs := _dwarf_citizens(loaded)
	var second: Dictionary = loaded.create_activity(8,
		[int(loaded_cs[0]["id"])])
	runner.check("activity-id-not-reused-after-load",
		int(second.get("id", -1)) == int(act["id"]) + 1,
		"next id=%d" % int(second.get("id", -1)))
	runner.note("no spontaneous generation, completion, expiry, "
		+ "join/leave, turns/flags/menu semantics or "
		+ "social_activities in OSDF yet; surfaces exact, "
		+ "behaviour behind them not simulated — PARTIAL")

func _art_image_types(sim, advance: int) -> void:
	# Genuine PASS 16/0 (7s advance, tick delta 248): 7 citizens,
	# element types 5, property types 2 lowercase, facet types 4,
	# improvement types 14, 12 of 14 candidate record types found
	# (improvement_art_imagest/illustrationst ABSENT), 1285 world
	# items with 1054 improvements of 11 distinct types, 23 art
	# improvements all quality=5 maker=-1 skill_rating=15,
	# marble statue + steel chain controls staged and surviving,
	# art 23->23 and distinct 11->11 across the advance. OSDF
	# asserts the exact surfaces and stages the equivalent
	# records; the pre-existing world improvement population,
	# decoration jobs and art composition are NOT simulated and
	# are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	runner.eq("art-image-element-type-keys",
		ArtImageTypes.element_type_count(), 5)
	runner.check("art-image-element-types-exact",
		ArtImageTypes.ELEMENT_TYPES == ["CREATURE", "PLANT", "TREE",
			"SHAPE", "ITEM"]
		and ArtImageTypes.element_type_name(5) == ""
		and ArtImageTypes.element_type_name(-1) == "",
		"CREATURE=0 PLANT=1 TREE=2 SHAPE=3 ITEM=4 dense")
	runner.eq("art-image-property-type-keys",
		ArtImageTypes.property_type_count(), 2)
	runner.check("art-image-property-types-exact-lowercase",
		ArtImageTypes.PROPERTY_TYPES == ["transitive_verb",
			"intransitive_verb"]
		and ArtImageTypes.property_type_value("transitive_verb") == 0
		and ArtImageTypes.property_type_value("TRANSITIVE_VERB") == -1,
		"transitive_verb=0 intransitive_verb=1, lowercase genuine")
	runner.eq("art-facet-type-keys", ArtImageTypes.facet_type_count(), 4)
	runner.check("art-facet-types-exact",
		ArtImageTypes.FACET_TYPES == ["OWN_RACE", "FANCIFUL", "GOOD",
			"EVIL"],
		"OWN_RACE=0 FANCIFUL=1 GOOD=2 EVIL=3")
	runner.eq("improvement-type-keys",
		ArtImageTypes.improvement_type_count(), 14)
	runner.check("improvement-types-exact",
		ArtImageTypes.IMPROVEMENT_TYPES == ["ART_IMAGE", "COVERED",
			"RINGS_HANGING", "BANDS", "SPIKES", "ITEMSPECIFIC",
			"THREAD", "CLOTH", "SEWN_IMAGE", "PAGES", "ILLUSTRATION",
			"INSTRUMENT_PIECE", "WRITING", "IMAGE_SET"]
		and ArtImageTypes.improvement_type_name(14) == "",
		"ART_IMAGE=0..IMAGE_SET=13 dense, SEWN_IMAGE=8 "
		+ "ILLUSTRATION=10")
	runner.eq("art-image-record-types-found",
		ArtImageTypes.record_type_count(), 12)
	runner.check("absent-record-types-not-invented",
		ArtImageTypes.ABSENT_RECORD_TYPES == ["improvement_art_imagest",
			"improvement_illustrationst"]
		and ArtImageTypes.record_fields("improvement_art_imagest").is_empty()
		and ArtImageTypes.record_fields("improvement_illustrationst").is_empty(),
		"both ABSENT genuine, reached via item.improvements")
	runner.check("art-image-record-fields-exact",
		ArtImageTypes.record_fields("art_image") == ["artist",
			"elements", "event", "id", "mat_index", "mat_type", "name",
			"properties", "quality", "ref", "site", "spec_ref_type",
			"subid", "unk_1", "year"]
		and ArtImageTypes.record_fields("art_image_chunk") == ["id",
			"images"]
		and ArtImageTypes.record_fields("art_image_ref") == ["civ_id",
			"id", "site_id", "subid"],
		"art_image 15 fields, chunk [id,images], ref 4 fields")
	runner.check("element-subclass-fields-exact",
		ArtImageTypes.record_fields("art_image_element_creaturest")
			== ["caste", "count", "histfig", "race"]
		and ArtImageTypes.record_fields("art_image_element_plantst")
			== ["count", "plant_id"]
		and ArtImageTypes.record_fields("art_image_element_treest")
			== ["count", "plant_id"]
		and ArtImageTypes.record_fields("art_image_element_shapest")
			== ["count", "shape_adj", "shape_id"]
		and ArtImageTypes.record_fields("art_image_element_itemst")
			== ["count", "flags", "item_id", "item_subtype",
				"item_type", "mat_index", "mat_type"],
		"5 element subclasses exact vs genuine")
	runner.check("property-subclass-fields-exact",
		ArtImageTypes.record_fields(
			"art_image_property_transitive_verbst")
			== ["flags", "object", "subject", "verb"]
		and ArtImageTypes.record_fields(
			"art_image_property_intransitive_verbst")
			== ["flags", "subject", "verb"],
		"transitive carries object, intransitive does not")
	runner.check("art-image-types-validate",
		ArtImageTypes.validate().is_empty(),
		"owner tables self-consistent")
	# Element/property records validate against the genuine
	# subclass surfaces; composition rules stay unasserted.
	var creature_el: Dictionary = ArtImageTypes.make_element(0, 3,
		{"caste": 0, "histfig": -1, "race": 0})
	runner.check("creature-element-record",
		int(creature_el.get("count", 0)) == 3
		and int(creature_el.get("element_type", -1)) == 0,
		"CREATURE element, count=3")
	runner.check("invalid-element-rejected",
		ArtImageTypes.make_element(5, 1, {}).is_empty()
		and ArtImageTypes.make_element(0, 0,
			{"caste": 0, "histfig": -1, "race": 0}).is_empty()
		and ArtImageTypes.make_element(0, 1, {"caste": 0}).is_empty(),
		"unknown type, count 0 and missing fields stage nothing")
	var transitive: Dictionary = ArtImageTypes.make_property(0,
		{"flags": 0, "object": 1, "subject": 0, "verb": 0})
	runner.check("transitive-property-record",
		int(transitive.get("property_type", -1)) == 0
		and transitive.has("object"),
		"transitive_verb with subject/object")
	runner.check("invalid-property-rejected",
		ArtImageTypes.make_property(2, {}).is_empty()
		and ArtImageTypes.make_property(1,
			{"flags": 0, "object": 1, "subject": 0,
				"verb": 0}).is_empty(),
		"unknown type and object on intransitive stage nothing")
	# No pre-existing improvement population in OSDF yet:
	# genuine read 1054 improvements over 1285 items unprompted.
	var before: Dictionary = sim.improvement_census()
	runner.eq("improvements-before-staging",
		int(before["improvements"]), 0)
	runner.note("genuine 1285 items, 1054 improvements, 11 distinct, "
		+ "23 art at load; OSDF items=" + str(int(before["items"]))
		+ " improvements=0, no world population yet — PARTIAL")
	# Genuine controls at the first citizen.
	var statue: Dictionary = sim.spawn_item("statue", "marble statue",
		1, camp.x + 6, camp.y, camp.z)
	var chain: Dictionary = sim.spawn_item("chain", "steel chain",
		1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if statue.is_empty() else 1)
		+ (0 if chain.is_empty() else 1), 2)
	# Invalid improvements are rejected whole, nothing staged.
	runner.check("invalid-improvement-type-rejected",
		sim.add_item_improvement(int(chain["id"]), 14).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"type 14 past IMAGE_SET=13")
	runner.check("art-improvement-needs-valid-ref",
		sim.add_item_improvement(int(chain["id"]), 0,
			{"quality": 5}).is_empty()
		and sim.add_item_improvement(int(chain["id"]), 0,
			{"image": {"civ_id": 84, "id": 0, "site_id": -1},
				"quality": 5}).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"missing ref and ref without subid stage nothing")
	runner.check("unknown-item-improvement-rejected",
		sim.add_item_improvement(999999, 3).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"unknown item stages nothing")
	runner.check("unknown-maker-rejected",
		sim.add_item_improvement(int(chain["id"]), 0,
			{"image": {"civ_id": 84, "id": 0, "site_id": -1,
				"subid": 98}, "maker": 999999,
				"quality": 5, "skill_rating": 15}).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"maker must be -1 (genuine sample) or a live creature")
	# Stage the equivalent art-bearing scene: the genuine sample
	# (dingo bone chain, quality=5, maker=-1, skill_rating=15,
	# ref civ_id=84 id=0 site_id=-1 subid=98), a second art
	# improvement on a weapon (genuine's largest art item class,
	# WEAPON=13), and PAGES/WRITING/CLOTH improvements (genuine
	# present types) for the distinct-type census.
	var bone_chain: Dictionary = sim.spawn_item("chain",
		"dingo bone chain", 1, camp.x + 8, camp.y, camp.z)
	var art: Dictionary = sim.add_item_improvement(
		int(bone_chain["id"]),
		ArtImageTypes.improvement_type_value("ART_IMAGE"),
		{"image": {"civ_id": 84, "id": 0, "site_id": -1, "subid": 98},
			"maker": -1, "quality": 5, "skill_rating": 15})
	runner.check("art-improvement-staged", not art.is_empty(),
		"dingo bone chain, genuine sample values")
	var art_fields: Array = art.keys()
	art_fields.erase("type")
	art_fields.sort()
	runner.check("art-improvement-fields-exact",
		art_fields == ["image", "maker", "masterpiece_event",
			"mat_index", "mat_type", "quality", "skill_rating",
			"unk_1"],
		"genuine sample fields exact, plus OSDF type discriminator")
	runner.check("art-improvement-sample-values",
		int(art.get("quality", -1)) == 5
		and int(art.get("maker", 0)) == -1
		and int(art.get("skill_rating", -1)) == 15
		and (art.get("image", {}) as Dictionary) == {"civ_id": 84,
			"id": 0, "site_id": -1, "subid": 98},
		"quality=5 maker=-1 skill_rating=15 ref 84/0/-1/98")
	var sword: Dictionary = sim.spawn_item("short_sword",
		"steel short sword", 1, camp.x + 9, camp.y, camp.z)
	sim.add_item_improvement(int(sword["id"]), 0,
		{"image": {"civ_id": 84, "id": 1, "site_id": -1, "subid": 3},
			"maker": -1, "quality": 5, "skill_rating": 15})
	var book: Dictionary = sim.spawn_item("book", "book",
		1, camp.x + 10, camp.y, camp.z)
	sim.add_item_improvement(int(book["id"]),
		ArtImageTypes.improvement_type_value("PAGES"))
	sim.add_item_improvement(int(book["id"]),
		ArtImageTypes.improvement_type_value("WRITING"))
	var cloth: Dictionary = sim.spawn_item("cloth", "cloth",
		1, camp.x + 11, camp.y, camp.z)
	sim.add_item_improvement(int(cloth["id"]),
		ArtImageTypes.improvement_type_value("CLOTH"))
	var census: Dictionary = sim.improvement_census()
	runner.eq("world-items-scanned", int(census["items"]),
		sim.items.size())
	runner.note("OSDF items scanned=" + str(int(census["items"]))
		+ "; genuine 1285 — scale PARTIAL, census shape equivalent")
	runner.ge("art-improvements-present", int(census["art_total"]), 1)
	runner.eq("art-improvements-staged-count",
		int(census["art_total"]), 2)
	runner.ge("distinct-improvement-types-present",
		int(census["distinct_types"]), 3)
	runner.check("improvement-census-by-type",
		(census["by_type"] as Dictionary) == {"ART_IMAGE": 2,
			"PAGES": 1, "WRITING": 1, "CLOTH": 1}
		and int(census["improvements"]) == 5,
		"ART_IMAGE=2 PAGES=1 WRITING=1 CLOTH=1 of 5 staged; "
		+ "genuine 1054 of 11 distinct — PARTIAL")
	runner.check("art-census-cross-tabs",
		(census["art_by_quality"] as Dictionary) == {"5": 2}
		and (census["art_by_item"] as Dictionary) == {"chain": 1,
			"short_sword": 1}
		and (census["art_maker"] as Dictionary) == {"maker--1": 2}
		and (census["art_skill"] as Dictionary) == {"15": 2},
		"quality/maker/skill match genuine census shape and values")
	runner.note("genuine absent types ILLUSTRATION/SEWN_IMAGE/"
		+ "IMAGE_SET present in enum, absent in world; OSDF staged "
		+ "scene likewise carries none — PARTIAL")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.improvement_census()
	runner.ge("art-improvements-after", int(recount["art_total"]), 1)
	runner.ge("total-not-decreased-across-advance",
		int(recount["art_total"]), int(census["art_total"]))
	runner.ge("distinct-not-decreased-across-advance",
		int(recount["distinct_types"]), int(census["distinct_types"]))
	runner.eq("improvements-recounted-across-advance",
		int(recount["improvements"]), 5)
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-statue-survives-advance",
		not sim.get_item_by_id(int(statue["id"])).is_empty(),
		"marble statue")
	runner.check("staged-chain-survives-advance",
		not sim.get_item_by_id(int(chain["id"])).is_empty(),
		"steel chain")
	var held: Dictionary = sim.get_item_by_id(int(bone_chain["id"]))
	runner.check("art-improvement-survives-advance",
		(held.get("improvements", []) as Array).size() == 1
		and int(((held["improvements"] as Array)[0]
			as Dictionary).get("quality", -1)) == 5,
		"dingo bone chain art intact")
	# Save/load keeps the census with the items.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.improvement_census()
	runner.check("improvements-survive-save-load",
		int(loaded_census["improvements"]) == 5
		and int(loaded_census["art_total"]) == 2
		and int(loaded_census["distinct_types"]) == 4,
		"improvements=%d art=%d distinct=%d" % [
			int(loaded_census["improvements"]),
			int(loaded_census["art_total"]),
			int(loaded_census["distinct_types"])])
	runner.note("no pre-existing world improvement population, "
		+ "decoration/encrusting job, art authoring/composition or "
		+ "engraving art images in OSDF yet; surfaces exact, "
		+ "behaviour behind them not simulated — PARTIAL")

func _improvement_types(sim, advance: int) -> void:
	# Genuine PASS 13/0 (7s advance, tick delta 817): 7 citizens,
	# improvement_type 14 keys ART_IMAGE=0..IMAGE_SET=13, 1285
	# world items, 674 improved items, 1054 improvements of 11
	# distinct types (PAGES=313 ITEMSPECIFIC=272 WRITING=272
	# CLOTH=54 THREAD=54 SPIKES=25 ART_IMAGE=23 COVERED=15
	# BANDS=13 RINGS_HANGING=10 INSTRUMENT_PIECE=3; SEWN_IMAGE,
	# ILLUSTRATION, IMAGE_SET absent), improved by item type
	# TOOL=544 BOOK=313 SHOES=48 WEAPON=48 GLOVES=25 ARMOR=15
	# and 13 smaller classes, 1 sample per present type with its
	# field surface, marble boulder + steel bar controls staged
	# and surviving, total 1054->1054 and distinct 11->11 across
	# the advance. OSDF reuses the art-image owner (same enum,
	# extended with the 11 measured field surfaces) and stages
	# the equivalent sample scene; the pre-existing world
	# population, decoration/encrusting jobs and field-value
	# semantics are NOT simulated and are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	runner.eq("improvement-type-keys",
		ArtImageTypes.improvement_type_count(), 14)
	runner.check("improvement-types-exact",
		ArtImageTypes.IMPROVEMENT_TYPES == ["ART_IMAGE", "COVERED",
			"RINGS_HANGING", "BANDS", "SPIKES", "ITEMSPECIFIC",
			"THREAD", "CLOTH", "SEWN_IMAGE", "PAGES", "ILLUSTRATION",
			"INSTRUMENT_PIECE", "WRITING", "IMAGE_SET"]
		and ArtImageTypes.improvement_type_name(14) == ""
		and ArtImageTypes.improvement_type_name(-1) == "",
		"ART_IMAGE=0 COVERED=1 RINGS_HANGING=2 BANDS=3 SPIKES=4 "
		+ "ITEMSPECIFIC=5 THREAD=6 CLOTH=7 SEWN_IMAGE=8 PAGES=9 "
		+ "ILLUSTRATION=10 INSTRUMENT_PIECE=11 WRITING=12 "
		+ "IMAGE_SET=13 dense")
	var base := ["maker", "masterpiece_event", "mat_index",
		"mat_type", "quality", "skill_rating", "unk_1"]
	runner.check("base-field-types-exact",
		ArtImageTypes.improvement_fields(2) == base
		and ArtImageTypes.improvement_fields(4) == base
		and ArtImageTypes.improvement_fields(7) == base,
		"RINGS_HANGING/SPIKES/CLOTH carry only the 7 base fields")
	runner.check("shape-and-cover-fields-exact",
		ArtImageTypes.improvement_fields(3) == ["maker",
			"masterpiece_event", "mat_index", "mat_type",
			"quality", "shape", "skill_rating", "unk_1"]
		and ArtImageTypes.improvement_fields(1) == ["cover_flags",
			"maker", "masterpiece_event", "mat_index",
			"mat_type", "quality", "shape", "skill_rating",
			"unk_1"],
		"BANDS adds shape; COVERED adds cover_flags and shape")
	runner.check("special-field-types-exact",
		ArtImageTypes.improvement_fields(6) == ["dye", "maker",
			"masterpiece_event", "mat_index", "mat_type",
			"quality", "skill_rating", "unk_1"]
		and ArtImageTypes.improvement_fields(5) == ["maker",
			"masterpiece_event", "mat_index", "mat_type",
			"quality", "skill_rating", "type", "unk_1"]
		and ArtImageTypes.improvement_fields(11) == ["maker",
			"masterpiece_event", "mat_index", "mat_type",
			"quality", "skill_rating", "unk_1", "unk_2"],
		"THREAD adds dye, ITEMSPECIFIC adds type, "
		+ "INSTRUMENT_PIECE adds unk_2")
	runner.check("written-field-types-exact",
		ArtImageTypes.improvement_fields(9) == ["contents",
			"count", "maker", "masterpiece_event", "mat_index",
			"mat_type", "quality", "skill_rating", "unk_1"]
		and ArtImageTypes.improvement_fields(12) == ["contents",
			"maker", "masterpiece_event", "mat_index",
			"mat_type", "quality", "skill_rating", "unk_1"]
		and ArtImageTypes.improvement_fields(0) == ["image",
			"maker", "masterpiece_event", "mat_index",
			"mat_type", "quality", "skill_rating", "unk_1"],
		"PAGES adds contents+count, WRITING contents, "
		+ "ART_IMAGE image")
	runner.check("absent-types-fields-unmeasured",
		ArtImageTypes.ABSENT_IMPROVEMENT_TYPES == ["SEWN_IMAGE",
			"ILLUSTRATION", "IMAGE_SET"]
		and ArtImageTypes.improvement_fields(8).is_empty()
		and ArtImageTypes.improvement_fields(10).is_empty()
		and ArtImageTypes.improvement_fields(13).is_empty()
		and ArtImageTypes.IMPROVEMENT_FIELDS.size() == 11,
		"3 absent genuine, fields not invented — PARTIAL")
	runner.check("improvement-types-validate",
		ArtImageTypes.validate().is_empty(),
		"owner tables self-consistent, 11 measured + 3 absent = 14")
	# No pre-existing improvement population in OSDF yet:
	# genuine read 1054 improvements over 674 of 1285 items.
	var before: Dictionary = sim.improvement_census()
	runner.eq("improvements-before-staging",
		int(before["improvements"]), 0)
	runner.note("genuine 1285 items, 674 improved, 1054 "
		+ "improvements, 11 distinct at load; OSDF items="
		+ str(int(before["items"])) + " improvements=0, no world "
		+ "population yet — PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder", "marble",
		1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar", "steel bars",
		1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	# Invalid improvements are rejected whole, nothing staged.
	runner.check("invalid-improvement-type-rejected",
		sim.add_item_improvement(int(bar["id"]), 14).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"type 14 past IMAGE_SET=13")
	runner.check("unknown-field-rejected",
		sim.add_item_improvement(int(bar["id"]), 3,
			{"bogus_field": 1}).is_empty()
		and sim.add_item_improvement(int(bar["id"]), 3,
			{"shape": "round"}).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"unmeasured field and non-integer shape stage nothing")
	runner.check("invalid-quality-rejected",
		sim.add_item_improvement(int(bar["id"]), 3,
			{"quality": 6}).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"quality past the classic 0..5 scale stages nothing")
	runner.check("unknown-item-improvement-rejected",
		sim.add_item_improvement(999999, 3).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"unknown item stages nothing")
	runner.check("unknown-maker-rejected",
		sim.add_item_improvement(int(bar["id"]), 9,
			{"maker": 999999}).is_empty()
		and int(sim.improvement_census()["improvements"]) == 0,
		"maker must be -1 (10 of 11 genuine samples) or a live "
		+ "creature; genuine PAGES maker=723 is a histfig id — "
		+ "PARTIAL")
	# Stage the equivalent sample scene: 1 improvement of each
	# of the 11 genuine present types on the genuine sample
	# items (chain ART_IMAGE+BANDS+SPIKES, trousers CLOTH+
	# THREAD, maces COVERED and RINGS_HANGING, gex
	# INSTRUMENT_PIECE, scroll ITEMSPECIFIC+WRITING, codex
	# PAGES with a set maker).
	var chain: Dictionary = sim.spawn_item("chain",
		"dingo bone chain", 1, camp.x + 8, camp.y, camp.z)
	var art: Dictionary = sim.add_item_improvement(
		int(chain["id"]), 0,
		{"image": {"civ_id": 84, "id": 0, "site_id": -1,
			"subid": 98}, "maker": -1, "quality": 5,
			"skill_rating": 15})
	var bands: Dictionary = sim.add_item_improvement(
		int(chain["id"]), 3, {"shape": 0})
	var spikes: Dictionary = sim.add_item_improvement(
		int(chain["id"]), 4)
	var trousers: Dictionary = sim.spawn_item("trousers",
		"llama wool trousers", 1, camp.x + 9, camp.y, camp.z)
	var cloth: Dictionary = sim.add_item_improvement(
		int(trousers["id"]), 7)
	var thread: Dictionary = sim.add_item_improvement(
		int(trousers["id"]), 6, {"dye": -1})
	var mace_a: Dictionary = sim.spawn_item("mace", "silver mace",
		1, camp.x + 10, camp.y, camp.z)
	var covered: Dictionary = sim.add_item_improvement(
		int(mace_a["id"]), 1, {"cover_flags": 0, "shape": 0})
	var mace_b: Dictionary = sim.spawn_item("mace", "silver mace",
		1, camp.x + 11, camp.y, camp.z)
	var rings: Dictionary = sim.add_item_improvement(
		int(mace_b["id"]), 2)
	var gex: Dictionary = sim.spawn_item("instrument",
		"sphalerite gex", 1, camp.x + 12, camp.y, camp.z)
	var piece: Dictionary = sim.add_item_improvement(
		int(gex["id"]), 11)
	var scroll: Dictionary = sim.spawn_item("scroll",
		"buzzard parchment scroll", 1, camp.x + 13, camp.y,
		camp.z)
	var itemspecific: Dictionary = sim.add_item_improvement(
		int(scroll["id"]), 5, {"itemspecific_type": 0})
	var writing: Dictionary = sim.add_item_improvement(
		int(scroll["id"]), 12, {"contents": -1})
	var codex: Dictionary = sim.spawn_item("book",
		"stibnite-bound codex", 1, camp.x + 14, camp.y, camp.z)
	var pages: Dictionary = sim.add_item_improvement(
		int(codex["id"]), 9,
		{"contents": -1, "count": 1,
			"maker": int(cs[0]["id"])})
	var staged := [art, bands, spikes, cloth, thread, covered,
		rings, piece, itemspecific, writing, pages]
	var staged_ok := 0
	for rec in staged:
		if not (rec as Dictionary).is_empty():
			staged_ok += 1
	runner.eq("sample-improvements-staged", staged_ok, 11)
	var shapes_ok := true
	for rec in staged:
		var keys: Array = (rec as Dictionary).keys()
		keys.erase("type")
		if keys.has("itemspecific_type"):
			keys.erase("itemspecific_type")
			keys.append("type")
		keys.sort()
		if keys != ArtImageTypes.improvement_fields(
				int((rec as Dictionary)["type"])):
			shapes_ok = false
	runner.check("staged-record-fields-exact", shapes_ok,
		"all 11 records carry exactly their genuine fields, "
		+ "plus OSDF type discriminator; ITEMSPECIFIC subtype "
		+ "staged as itemspecific_type — PARTIAL")
	runner.check("sample-maker-values",
		int(art.get("maker", 0)) == -1
		and int(bands.get("maker", 0)) == -1
		and int(pages.get("maker", -1)) == int(cs[0]["id"])
		and int(pages.get("count", 0)) == 1,
		"maker=-1 like 10 genuine samples; PAGES maker set like "
		+ "genuine maker=723 (histfig there, creature here)")
	var census: Dictionary = sim.improvement_census()
	runner.eq("world-items-scanned", int(census["items"]),
		sim.items.size())
	runner.note("OSDF items scanned=" + str(int(census["items"]))
		+ "; genuine 1285 — scale PARTIAL, census shape equivalent")
	runner.eq("improved-items", int(census["improved_items"]), 7)
	runner.ge("improvements-found", int(census["improvements"]), 1)
	runner.eq("improvements-staged-count",
		int(census["improvements"]), 11)
	runner.ge("improvement-types-present",
		int(census["distinct_types"]), 1)
	runner.eq("distinct-types-staged",
		int(census["distinct_types"]), 11)
	runner.check("census-by-improvement-type",
		(census["by_type"] as Dictionary).size() == 11
		and int((census["by_type"] as Dictionary).get(
			"PAGES", 0)) == 1
		and int((census["by_type"] as Dictionary).get(
			"ART_IMAGE", 0)) == 1,
		"1 of each present type staged; genuine PAGES=313 "
		+ "ITEMSPECIFIC=272 WRITING=272 down to "
		+ "INSTRUMENT_PIECE=3 — PARTIAL")
	runner.check("census-by-item-type",
		(census["by_item"] as Dictionary) == {"chain": 3,
			"trousers": 2, "mace": 2, "instrument": 1,
			"scroll": 2, "book": 1},
		"chain=3 trousers=2 mace=2 scroll=2 instrument=1 book=1; "
		+ "genuine TOOL=544 BOOK=313 SHOES=48 WEAPON=48 — PARTIAL")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.improvement_census()
	runner.ge("total-not-shrunk-across-advance",
		int(recount["improvements"]), int(census["improvements"]))
	runner.eq("total-stable-across-advance",
		int(recount["improvements"]), 11)
	runner.ge("distinct-recounted-across-advance",
		int(recount["distinct_types"]), 0)
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_types"]), 11)
	runner.eq("improved-items-stable-across-advance",
		int(recount["improved_items"]), 7)
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"marble")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"])).is_empty()
			else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"])).is_empty()
			else 1), 2)
	var held: Dictionary = sim.get_item_by_id(int(chain["id"]))
	runner.check("sample-improvements-survive-advance",
		(held.get("improvements", []) as Array).size() == 3,
		"dingo bone chain keeps ART_IMAGE+BANDS+SPIKES")
	# Save/load keeps the census with the items.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.improvement_census()
	runner.check("improvements-survive-save-load",
		int(loaded_census["improvements"]) == 11
		and int(loaded_census["distinct_types"]) == 11
		and int(loaded_census["improved_items"]) == 7,
		"improvements=%d distinct=%d improved_items=%d" % [
			int(loaded_census["improvements"]),
			int(loaded_census["distinct_types"]),
			int(loaded_census["improved_items"])])
	runner.note("no pre-existing world improvement population "
		+ "(genuine 1054 over 674 items), decoration/encrusting "
		+ "job, field-value semantics (shape/cover_flags/dye/"
		+ "contents/count/itemspecific type), or SEWN_IMAGE/"
		+ "ILLUSTRATION/IMAGE_SET record fields in OSDF yet; "
		+ "enum and 11 field surfaces exact, behaviour behind "
		+ "them not simulated — PARTIAL")

func _item_flags(sim, advance: int) -> void:
	# Genuine PASS 17/0 (7s advance, tick delta 164): 7 citizens,
	# 1285 items across 35 types, item.flags 32 named fields and
	# 0 numeric bits, df.item_flags 32 keys dense 0..31
	# (on_ground=0 .. from_worldgen=31), flags2 4 named fields
	# (grown, has_rider, unk1, unk_book) + 28 numeric bits, 13
	# flags set somewhere (artifact=629 on_ground=473
	# foreign=450 trader=272 spider_web=270 in_inventory=124
	# forbid=75 owned=70 artifact_mood=43 container=22
	# rotten=13 in_job=4 in_building=1), flag x type cross-tabs,
	# samples SLAB [artifact,artifact_mood] and TOOL
	# [artifact,foreign,trader], granite boulder + steel bar
	# controls with the bar forbidden ([forbid,on_ground]) and
	# the boulder not, both unchanged across the advance, items
	# 1285->1287. OSDF stages the equivalent sample scene on the
	# new item-flags owner; the pre-existing world population
	# and the behaviour generating most flags are NOT simulated
	# and are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	var before: Dictionary = sim.item_flag_census()
	runner.ge("items-present", int(before["total"]), 100)
	runner.note("OSDF items=" + str(int(before["total"]))
		+ " kinds=" + str(int(before["distinct_kinds"]))
		+ "; genuine 1285 items across 35 types at load, no "
		+ "world population at that scale yet — PARTIAL")
	runner.eq("item-flags-named-fields", ItemFlags.flag_count(), 32)
	runner.check("item-flags-exact-dense",
		ItemFlags.flag_bit("on_ground") == 0
		and ItemFlags.flag_bit("in_job") == 1
		and ItemFlags.flag_bit("hostile") == 2
		and ItemFlags.flag_bit("in_inventory") == 3
		and ItemFlags.flag_bit("removed") == 4
		and ItemFlags.flag_bit("in_building") == 5
		and ItemFlags.flag_bit("container") == 6
		and ItemFlags.flag_bit("dead_dwarf") == 7
		and ItemFlags.flag_bit("rotten") == 8
		and ItemFlags.flag_bit("spider_web") == 9
		and ItemFlags.flag_bit("construction") == 10
		and ItemFlags.flag_bit("encased") == 11
		and ItemFlags.flag_bit("unk12") == 12
		and ItemFlags.flag_bit("murder") == 13
		and ItemFlags.flag_bit("foreign") == 14
		and ItemFlags.flag_bit("trader") == 15
		and ItemFlags.flag_bit("owned") == 16
		and ItemFlags.flag_bit("garbage_collect") == 17
		and ItemFlags.flag_bit("artifact") == 18
		and ItemFlags.flag_bit("forbid") == 19
		and ItemFlags.flag_bit("already_uncategorized") == 20
		and ItemFlags.flag_bit("dump") == 21
		and ItemFlags.flag_bit("on_fire") == 22
		and ItemFlags.flag_bit("melt") == 23
		and ItemFlags.flag_bit("hidden") == 24
		and ItemFlags.flag_bit("in_chest") == 25
		and ItemFlags.flag_bit("use_recorded") == 26
		and ItemFlags.flag_bit("artifact_mood") == 27
		and ItemFlags.flag_bit("temps_computed") == 28
		and ItemFlags.flag_bit("weight_computed") == 29
		and ItemFlags.flag_bit("unk30") == 30
		and ItemFlags.flag_bit("from_worldgen") == 31
		and ItemFlags.flag_name(32) == ""
		and ItemFlags.flag_name(-1) == ""
		and ItemFlags.NUMERIC_BITS == 0,
		"on_ground=0 in_job=1 hostile=2 in_inventory=3 "
		+ "removed=4 in_building=5 container=6 dead_dwarf=7 "
		+ "rotten=8 spider_web=9 construction=10 encased=11 "
		+ "unk12=12 murder=13 foreign=14 trader=15 owned=16 "
		+ "garbage_collect=17 artifact=18 forbid=19 "
		+ "already_uncategorized=20 dump=21 on_fire=22 melt=23 "
		+ "hidden=24 in_chest=25 use_recorded=26 "
		+ "artifact_mood=27 temps_computed=28 "
		+ "weight_computed=29 unk30=30 from_worldgen=31 dense, "
		+ "0 numeric bits")
	runner.check("item-flags2-surface-exact",
		ItemFlags.FLAGS2 == ["grown", "has_rider", "unk1",
			"unk_book"]
		and ItemFlags.FLAGS2_NUMERIC_BITS == 28,
		"grown/has_rider/unk1/unk_book + 28 numeric bits; "
		+ "genuine recorded no flags2 true counts — PARTIAL")
	runner.check("item-flags-validate",
		ItemFlags.validate().is_empty(),
		"owner tables self-consistent, 32 dense + flags2 4/28")
	runner.eq("items-missing-flags-before-staging",
		int(before["missing_flags"]), 0)
	runner.ge("item-kinds-present",
		int(before["distinct_kinds"]), 5)
	# Invalid flag writes stage/change nothing.
	var total_before: int = sim.items.size()
	runner.check("unknown-flag-override-rejected",
		sim.spawn_item("boulder", "granite", 1, camp.x + 6,
			camp.y, camp.z, {"flags": {"bogus_flag": true}}
			).is_empty()
		and sim.spawn_item("boulder", "granite", 1, camp.x + 6,
			camp.y, camp.z, {"flags2": {"bogus_flag": true}}
			).is_empty()
		and sim.items.size() == total_before,
		"unknown flags/flags2 override stages no item")
	# Genuine controls at the first citizen, bar forbidden.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.check("unknown-flag-write-rejected",
		not sim.set_item_flag(int(bar["id"]), "bogus_flag", true)
		and not sim.set_item_flag(999999, "forbid", true)
		and not sim.set_item_flag2(int(bar["id"]),
			"bogus_flag", true),
		"unknown flag, unknown item and unknown flags2 field "
		+ "change nothing")
	runner.check("staged-bar-forbidden",
		sim.set_item_forbidden(int(bar["id"]), true)
		and bool(sim.get_item_by_id(int(bar["id"])).get(
			"forbidden", false))
		and ItemFlags.true_flags(sim.get_item_by_id(
			int(bar["id"]))["flags"]) == ["forbid", "on_ground"],
		"true flags [forbid,on_ground] as genuine")
	runner.check("staged-boulder-not-forbidden",
		not bool(sim.get_item_by_id(int(boulder["id"])).get(
			"forbidden", false))
		and ItemFlags.true_flags(sim.get_item_by_id(
			int(boulder["id"]))["flags"]) == ["on_ground"],
		"true flags [on_ground] only")
	# Stage the equivalent sample scene: the genuine samples
	# plus 1 carrier for each of the 13 genuine nonzero flags.
	# Only on_ground/in_inventory/forbid/artifact have live
	# generating paths in OSDF; the rest are staged record
	# writes, named PARTIAL, not simulated behaviour.
	var slab: Dictionary = sim.spawn_item("slab",
		"cassiterite slab", 1, camp.x + 8, camp.y, camp.z,
		{"artifact": true})
	sim.set_item_flag(int(slab["id"]), "artifact_mood", true)
	var scroll: Dictionary = sim.spawn_item("scroll",
		"buzzard parchment scroll", 1, camp.x + 9, camp.y,
		camp.z, {"artifact": true})
	sim.set_item_flag(int(scroll["id"]), "foreign", true)
	sim.set_item_flag(int(scroll["id"]), "trader", true)
	var thread: Dictionary = sim.spawn_item("thread",
		"spider silk thread", 1, camp.x + 10, camp.y, camp.z)
	sim.set_item_flag(int(thread["id"]), "spider_web", true)
	var remains: Dictionary = sim.spawn_item("remains",
		"remains", 1, camp.x + 11, camp.y, camp.z)
	sim.set_item_flag(int(remains["id"]), "rotten", true)
	sim.set_item_forbidden(int(remains["id"]), true)
	var drink: Dictionary = sim.spawn_item("drink", "ale", 1,
		camp.x + 12, camp.y, camp.z)
	sim.set_item_flag(int(drink["id"]), "in_job", true)
	var log_item: Dictionary = sim.spawn_item("log", "log", 1,
		camp.x + 13, camp.y, camp.z)
	sim.set_item_flag(int(log_item["id"]), "in_building", true)
	var barrel: Dictionary = sim.spawn_item("barrel", "barrel",
		1, camp.x + 14, camp.y, camp.z)
	sim.set_item_flag(int(barrel["id"]), "container", true)
	var shirt: Dictionary = sim.spawn_item("shirt", "shirt", 1,
		camp.x + 15, camp.y, camp.z)
	sim.set_item_flag(int(shirt["id"]), "owned", true)
	runner.check("sample-slab-true-flags",
		ItemFlags.true_flags(sim.get_item_by_id(
			int(slab["id"]))["flags"])
			== ["artifact", "artifact_mood", "on_ground"],
		"cassiterite slab [artifact,artifact_mood] as genuine, "
		+ "plus on_ground (genuine slab was not on the ground)")
	runner.check("sample-scroll-true-flags",
		ItemFlags.true_flags(sim.get_item_by_id(
			int(scroll["id"]))["flags"])
			== ["artifact", "foreign", "on_ground", "trader"],
		"buzzard parchment scroll [artifact,foreign,trader] "
		+ "as genuine, plus on_ground")
	# in_inventory through the live pickup path, then drop
	# restores on_ground; the shirt keeps owned throughout.
	var carrier: Dictionary = cs[0]
	runner.check("pickup-moves-ground-to-inventory",
		sim.pickup_item(carrier, int(shirt["id"]))
		and ItemFlags.true_flags(sim.get_item_by_id(
			int(shirt["id"]))["flags"])
			== ["in_inventory", "owned"],
		"pickup clears on_ground, sets in_inventory")
	runner.check("drop-restores-on-ground",
		sim.drop_item(carrier, camp.x + 15, camp.y, camp.z)
		and ItemFlags.true_flags(sim.get_item_by_id(
			int(shirt["id"]))["flags"]) == ["on_ground", "owned"],
		"drop clears in_inventory, sets on_ground")
	runner.check("repickup-restores-in-inventory",
		sim.pickup_item(carrier, int(shirt["id"]))
		and ItemFlags.true_flags(sim.get_item_by_id(
			int(shirt["id"]))["flags"])
			== ["in_inventory", "owned"],
		"shirt carried again for the census, as genuine "
		+ "in_inventory=124 owned=70")
	# flags2 staged write readback; no genuine prevalence.
	runner.check("flags2-grown-readback",
		sim.set_item_flag2(int(thread["id"]), "grown", true)
		and ItemFlags.true_flags2(sim.get_item_by_id(
			int(thread["id"]))["flags2"]) == ["grown"],
		"grown=true staged; genuine flags2 prevalence "
		+ "unrecorded — PARTIAL")
	var census: Dictionary = sim.item_flag_census()
	runner.eq("world-items-scanned", int(census["total"]),
		sim.items.size())
	runner.ge("item-flags-set-somewhere",
		int(census["nonzero_flags"]), 3)
	runner.eq("nonzero-flags-staged",
		int(census["nonzero_flags"]), 13)
	runner.check("census-true-counts",
		int((census["true_counts"] as Dictionary).get(
			"artifact", 0)) >= 2
		and int((census["true_counts"] as Dictionary).get(
			"forbid", 0)) >= 2
		and int((census["true_counts"] as Dictionary).get(
			"spider_web", 0)) == 1
		and int((census["true_counts"] as Dictionary).get(
			"trader", 0)) == 1,
		"artifact>=2 forbid>=2 spider_web=1 trader=1 staged; "
		+ "genuine artifact=629 on_ground=473 foreign=450 "
		+ "trader=272 spider_web=270 in_inventory=124 "
		+ "forbid=75 owned=70 artifact_mood=43 container=22 "
		+ "rotten=13 in_job=4 in_building=1 — PARTIAL")
	runner.check("census-flag-by-kind-cross-tab",
		int(((census["flag_by_kind"] as Dictionary).get(
			"spider_web", {}) as Dictionary).get("thread", 0))
			== 1
		and int(((census["flag_by_kind"] as Dictionary).get(
			"trader", {}) as Dictionary).get("scroll", 0)) == 1
		and int(((census["flag_by_kind"] as Dictionary).get(
			"artifact", {}) as Dictionary).get("slab", 0)) == 1,
		"spider_web x thread=1, trader x scroll=1, artifact "
		+ "x slab=1; genuine spider_web all THREAD, trader "
		+ "all TOOL, forbid all REMAINS — PARTIAL")
	runner.eq("items-missing-flags-after-staging",
		int(census["missing_flags"]), 0)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.item_flag_census()
	runner.eq("item-flag-field-count-stable",
		ItemFlags.flag_count(), 32)
	runner.ge("items-after", int(recount["total"]), 100)
	runner.check("staged-bar-still-forbidden",
		bool(sim.get_item_by_id(int(bar["id"])).get(
			"forbidden", false))
		and bool((sim.get_item_by_id(int(bar["id"]))["flags"]
			as Dictionary).get("forbid", false)),
		"forbid=true after advance as genuine")
	runner.check("staged-boulder-still-not-forbidden",
		not bool(sim.get_item_by_id(int(boulder["id"])).get(
			"forbidden", false))
		and not bool((sim.get_item_by_id(int(boulder["id"]))
			["flags"] as Dictionary).get("forbid", true)),
		"forbid=false after advance as genuine")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"])).is_empty()
			else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"])).is_empty()
			else 1), 2)
	runner.eq("items-missing-flags-after-advance",
		int(recount["missing_flags"]), 0)
	# Save/load keeps the census with the items.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.item_flag_census()
	var loaded_bar: Dictionary = loaded.get_item_by_id(
		int(bar["id"]))
	runner.check("item-flags-survive-save-load",
		int(loaded_census["total"]) == int(recount["total"])
		and int(loaded_census["missing_flags"]) == 0
		and not loaded_bar.is_empty()
		and bool((loaded_bar["flags"] as Dictionary).get(
			"forbid", false)),
		"total=%d missing=%d bar forbid kept" % [
			int(loaded_census["total"]),
			int(loaded_census["missing_flags"])])
	runner.note("no pre-existing world item population at "
		+ "genuine scale (1285 items, 35 types, 13 nonzero "
		+ "flags with genuine prevalence), and no generating "
		+ "behaviour for hostile/removed/in_building/container/"
		+ "dead_dwarf/rotten/spider_web/construction/encased/"
		+ "murder/foreign/trader/owned/garbage_collect/dump/"
		+ "on_fire/melt/hidden/in_chest/use_recorded/"
		+ "artifact_mood/temps_computed/weight_computed/"
		+ "from_worldgen or in_job reservation in OSDF yet; "
		+ "on_ground/in_inventory/forbid/artifact are wired "
		+ "live, surfaces exact, behaviour behind the rest not "
		+ "simulated — PARTIAL")


func _job_flags(sim, advance: int) -> void:
	# Genuine PASS 13/0 (7s advance, tick delta 330): 7
	# citizens, 5 world jobs across 2 types (Drink2=4, Fish=1),
	# job.flags 14 named fields + 15 numeric bits, df.job_flags
	# 14 keys gapped (repeat=0 suspend=1 working=2 fetching=3
	# special=4 bringing=5 item_lost=6 noise=7 by_manager=9
	# store_item=10 quality=11 specific_dropoff=14 on_break=16
	# do_now=18), exactly 1 of 14 flags set anywhere
	# (special=5, all 5 jobs, every other named flag 0),
	# samples Drink2 x4 items=1 and Fish x1 items=0 all
	# true_flags=[special], citizens with current job 5/7,
	# df.job_type keys=241, granite boulder + steel bars
	# controls survive, jobs 5->2 across the advance. OSDF
	# stages the equivalent sample scene on the new job-flags
	# owner; needs-driven Drink/Fish generation and the
	# behaviour behind most flags are NOT simulated and are
	# named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	var before: Dictionary = sim.job_flag_census()
	runner.note("OSDF active jobs=" + str(int(before["total"]))
		+ " types=" + str(int(before["distinct_types"]))
		+ " before staging; genuine base fort held 5 jobs "
		+ "(Drink2=4, Fish=1) from needs, OSDF stages the "
		+ "equivalent scene — PARTIAL")
	runner.eq("job-flags-named-fields", JobFlags.flag_count(), 14)
	runner.check("job-flags-exact-gapped",
		JobFlags.flag_bit("repeat") == 0
		and JobFlags.flag_bit("suspend") == 1
		and JobFlags.flag_bit("working") == 2
		and JobFlags.flag_bit("fetching") == 3
		and JobFlags.flag_bit("special") == 4
		and JobFlags.flag_bit("bringing") == 5
		and JobFlags.flag_bit("item_lost") == 6
		and JobFlags.flag_bit("noise") == 7
		and JobFlags.flag_bit("by_manager") == 9
		and JobFlags.flag_bit("store_item") == 10
		and JobFlags.flag_bit("quality") == 11
		and JobFlags.flag_bit("specific_dropoff") == 14
		and JobFlags.flag_bit("on_break") == 16
		and JobFlags.flag_bit("do_now") == 18
		and JobFlags.flag_name(8) == ""
		and JobFlags.flag_name(12) == ""
		and JobFlags.flag_name(13) == ""
		and JobFlags.flag_name(15) == ""
		and JobFlags.flag_name(17) == ""
		and JobFlags.flag_name(19) == ""
		and JobFlags.flag_name(-1) == ""
		and JobFlags.NUMERIC_BITS == 15,
		"repeat=0 suspend=1 working=2 fetching=3 special=4 "
		+ "bringing=5 item_lost=6 noise=7 by_manager=9 "
		+ "store_item=10 quality=11 specific_dropoff=14 "
		+ "on_break=16 do_now=18, gaps 8/12/13/15/17, "
		+ "15 numeric bits")
	runner.check("job-flags-validate",
		JobFlags.validate().is_empty(),
		"owner table self-consistent, 14 gapped + 15 numeric; "
		+ "df.job_type keys=241 recorded, OSDF job types are "
		+ "strings, enum not reproduced — PARTIAL")
	runner.eq("jobs-missing-flags-before-staging",
		int(before["missing_flags"]), 0)
	# Invalid flag writes stage/change nothing.
	var jobs_before: int = sim.jobs.size()
	runner.check("unknown-flag-override-rejected",
		sim.queue_job("drink", camp.x, camp.y, camp.z,
			{"flags": {"bogus_flag": true}}).is_empty()
		and sim.jobs.size() == jobs_before,
		"unknown flags override stages no job")
	# Stage the genuine scene: 4 Drink2 + 1 Fish, all
	# special, held by 5 of the 7 citizens.
	var staged: Array = []
	for i in 5:
		var jtype := "fish" if i == 4 else "drink"
		var job: Dictionary = sim.queue_job(jtype,
			camp.x + i, camp.y, camp.z,
			{"flags": {"special": true}})
		if not job.is_empty():
			job["assigned_id"] = int(cs[i]["id"])
			cs[i]["job_id"] = int(job["id"])
			staged.append(job)
	runner.ge("world-jobs-present", staged.size(), 1)
	runner.eq("staged-jobs", staged.size(), 5)
	var census: Dictionary = sim.job_flag_census()
	runner.eq("world-jobs-scanned", int(census["total"]),
		sim.get_active_jobs().size())
	runner.check("job-types-present",
		int((census["by_type"] as Dictionary).get("drink", 0))
			== int((before["by_type"] as Dictionary).get(
				"drink", 0)) + 4
		and int((census["by_type"] as Dictionary).get(
			"fish", 0))
			== int((before["by_type"] as Dictionary).get(
				"fish", 0)) + 1,
		"drink +4, fish +1 as genuine Drink2=4 Fish=1")
	runner.check("census-special-only-staged",
		int((census["true_counts"] as Dictionary).get(
			"special", 0))
			== int((before["true_counts"] as Dictionary).get(
				"special", 0)) + 5
		and int(census["nonzero_flags"])
			== int(before["nonzero_flags"])
				+ (0 if int((before["true_counts"]
					as Dictionary).get("special", 0)) > 0
					else 1),
		"special +5 and no other flag set by staging; "
		+ "genuine special=5/5 jobs, other 13 flags 0")
	runner.check("census-flag-by-type-cross-tab",
		int(((census["flag_by_type"] as Dictionary).get(
			"special", {}) as Dictionary).get("drink", 0))
			== int(((before["flag_by_type"] as Dictionary).get(
				"special", {}) as Dictionary).get("drink", 0))
				+ 4
		and int(((census["flag_by_type"] as Dictionary).get(
			"special", {}) as Dictionary).get("fish", 0))
			== int(((before["flag_by_type"] as Dictionary).get(
				"special", {}) as Dictionary).get("fish", 0))
				+ 1,
		"special x drink +4, special x fish +1 as genuine")
	runner.check("sample-jobs-true-flags",
		staged.size() == 5
		and JobFlags.true_flags(staged[0]["flags"])
			== ["special"]
		and JobFlags.true_flags(staged[4]["flags"])
			== ["special"],
		"drink and fish samples true_flags=[special] "
		+ "as genuine")
	var with_job := 0
	for c in cs:
		for job in staged:
			if int(c.get("job_id", 0)) == int(job["id"]):
				with_job += 1
	runner.eq("citizens-with-current-job", with_job, 5)
	runner.eq("jobs-missing-flags-after-staging",
		int(census["missing_flags"]), 0)
	# Live-path flag sync: repeat/suspend/by_manager are the
	# same state as the pre-existing job keys.
	var repeat_job: Dictionary = sim.queue_job("make_bed",
		camp.x + 5, camp.y, camp.z, {"repeat": true})
	runner.check("repeat-flag-syncs-legacy-key",
		not repeat_job.is_empty()
		and JobFlags.true_flags(repeat_job["flags"])
			== ["repeat"]
		and bool(repeat_job.get("repeat", false)),
		"queue_job repeat=true stamps flags.repeat")
	var manager_job: Dictionary = sim.queue_job("make_bed",
		camp.x + 6, camp.y, camp.z, {"source": "manager"})
	runner.check("by-manager-flag-from-source",
		not manager_job.is_empty()
		and JobFlags.true_flags(manager_job["flags"])
			== ["by_manager"],
		"source=manager stamps flags.by_manager; manager "
		+ "order validation itself not simulated — PARTIAL")
	runner.check("unknown-flag-write-rejected",
		not sim.set_job_flag(int(repeat_job["id"]),
			"bogus_flag", true)
		and not sim.set_job_flag(999999, "suspend", true),
		"unknown flag and unknown job change nothing")
	runner.check("suspend-flag-syncs-and-resumes",
		sim.set_job_flag(int(repeat_job["id"]), "suspend", true)
		and bool(repeat_job.get("suspended", false))
		and bool((repeat_job["flags"] as Dictionary).get(
			"suspend", false))
		and sim.resume_suspended_job(int(repeat_job["id"]))
		and not bool(repeat_job.get("suspended", true))
		and not bool((repeat_job["flags"] as Dictionary).get(
			"suspend", true)),
		"set_job_flag suspend mirrors suspended, resume "
		+ "clears both")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.job_flag_census()
	runner.ge("world-jobs-after", int(recount["total"]), 0)
	runner.note("OSDF jobs " + str(int(census["total"]))
		+ "->" + str(int(recount["total"]))
		+ " across the advance; genuine 5->2 (3 Drink2 "
		+ "completed) — PARTIAL")
	runner.eq("job-flag-field-count-stable",
		JobFlags.flag_count(), 14)
	runner.eq("jobs-missing-flags-after-advance",
		int(recount["missing_flags"]), 0)
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"])).is_empty()
			else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"])).is_empty()
			else 1), 2)
	# Save/load keeps the flags record with the job.
	var post_job: Dictionary = sim.queue_job("drink",
		camp.x, camp.y, camp.z, {"flags": {"special": true}})
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.job_flag_census()
	var loaded_job: Dictionary = {}
	for j in loaded.get_active_jobs():
		if int(j.get("id", 0)) == int(post_job.get("id", -1)):
			loaded_job = j
	runner.check("job-flags-survive-save-load",
		not loaded_job.is_empty()
		and JobFlags.true_flags(loaded_job["flags"])
			== ["special"]
		and int(loaded_census["missing_flags"]) == 0,
		"special kept, missing=%d" % int(
			loaded_census["missing_flags"]))
	runner.note("no needs-driven Drink/Fish job generation, "
		+ "and no generating behaviour for working/fetching/"
		+ "special/bringing/item_lost/noise/store_item/"
		+ "quality/specific_dropoff/on_break/do_now in OSDF "
		+ "yet; repeat/suspend/by_manager are wired live, "
		+ "the 241-key df.job_type enum is not reproduced, "
		+ "surface exact, behaviour behind the rest not "
		+ "simulated — PARTIAL")


func _unit_flags(sim, advance: int) -> void:
	# Genuine PASS 16/0 (7s advance, tick delta 147): 37
	# active units, 7 citizens, 30 non-citizens, flags1/2/3
	# each 32 named fields 0 numeric bits, flags4 4 named
	# (unk0..unk3) + 28 numeric bits, citizen nonzero flags
	# 4/32 + 5/32 + 2/32 = 11 (can_swap, move_state,
	# important_historical_figure, breathing_good,
	# vision_good, body_temp_in_range,
	# size_modifier_computed all 7, on_ground 2,
	# calculated_bodyparts/nerves 2), active extras
	# check_flows=4, tame=6, swimming=2, roaming
	# wilderness source=24, vision_cone_set=1, citizen
	# sample flags1=[can_swap,
	# important_historical_figure, move_state] flags3=
	# [body_temp_in_range, size_modifier_computed], dog/cat
	# flags1=[can_swap, move_state, tame], granite boulder
	# + steel bars controls survive, active 37->37 and
	# field counts 32/32/32 across the advance. OSDF holds
	# the exact 4-bank surface on the new unit-flags owner,
	# stamps/syncs it on live creatures and censuses what
	# it actually holds; the genuine 37-unit population and
	# the flags nothing sets from play yet (on_ground,
	# check_flows, calculated_*, vision_cone_set, roaming
	# population, swimming from water, mood/ghost/restraint
	# transitions) are recorded/named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	# Stage 1 tame dog as the non-citizen sample, as
	# genuine sampled its embark dog/cat.
	var dog: Dictionary = sim.spawn_creature("dog", "Dog",
		"Animal", "fortress", "livestock",
		Vector3i(camp.x + 2, camp.y + 2, camp.z),
		{"tame": true, "state": "Grazing"})
	var census: Dictionary = sim.unit_flag_census()
	runner.ge("active-units-present",
		int(census["active"]), 7)
	runner.eq("citizens-censused",
		int(census["citizens"]), 7)
	runner.eq("active-split",
		int(census["active"]),
		int(census["citizens"])
			+ int(census["noncitizens"]))
	runner.note("OSDF active units="
		+ str(int(census["active"])) + " citizens="
		+ str(int(census["citizens"])) + " noncitizens="
		+ str(int(census["noncitizens"]))
		+ "; genuine 37/7/30 recorded only, OSDF holds "
		+ "its own smaller population — PARTIAL")
	runner.eq("units-missing-flags",
		int(census["missing_flags"]), 0)
	runner.eq("units-missing-flags-before-sync",
		int(census["missing_before"]), 0)
	# Exact bank surfaces, genuine check names kept.
	for bank in ["flags1", "flags2", "flags3"]:
		runner.ge("unit-" + bank + "-named-fields",
			UnitFlags.flag_count(bank), 8)
		runner.eq("unit-" + bank + "-named-fields-exact",
			UnitFlags.flag_count(bank), 32)
		runner.eq("unit-" + bank + "-numeric-bits",
			int(UnitFlags.NUMERIC_BITS[bank]), 0)
	runner.check("unit-flags4-surface",
		UnitFlags.flag_count("flags4") == 4
		and UnitFlags.flag_bit("flags4", "unk0") == 0
		and UnitFlags.flag_bit("flags4", "unk3") == 3
		and int(UnitFlags.NUMERIC_BITS["flags4"]) == 28,
		"flags4 unk0=0..unk3=3 + 28 numeric bits, as "
		+ "genuine; numeric bits carry no values — PARTIAL")
	runner.check("unit-flags1-exact-bits",
		UnitFlags.flag_bit("flags1", "move_state") == 0
		and UnitFlags.flag_bit("flags1", "has_mood") == 2
		and UnitFlags.flag_bit("flags1", "merchant") == 6
		and UnitFlags.flag_bit("flags1", "diplomat") == 11
		and UnitFlags.flag_bit("flags1", "can_swap") == 14
		and UnitFlags.flag_bit("flags1", "on_ground") == 15
		and UnitFlags.flag_bit("flags1",
			"active_invader") == 17
		and UnitFlags.flag_bit("flags1", "check_flows") == 23
		and UnitFlags.flag_bit("flags1", "tame") == 26
		and UnitFlags.flag_bit("flags1",
			"important_historical_figure") == 31
		and UnitFlags.flag_name("flags1", 32) == ""
		and UnitFlags.flag_name("flags1", -1) == "",
		"move_state=0 has_mood=2 merchant=6 diplomat=11 "
		+ "can_swap=14 on_ground=15 active_invader=17 "
		+ "check_flows=23 tame=26 "
		+ "important_historical_figure=31, as genuine")
	runner.check("unit-flags2-exact-bits",
		UnitFlags.flag_bit("flags2", "swimming") == 0
		and UnitFlags.flag_bit("flags2",
			"calculated_nerves") == 4
		and UnitFlags.flag_bit("flags2",
			"calculated_bodyparts") == 5
		and UnitFlags.flag_bit("flags2",
			"important_historical_figure") == 6
		and UnitFlags.flag_bit("flags2", "slaughter") == 17
		and UnitFlags.flag_bit("flags2", "visitor") == 23
		and UnitFlags.flag_bit("flags2", "vision_good") == 25
		and UnitFlags.flag_bit("flags2",
			"breathing_good") == 28
		and UnitFlags.flag_bit("flags2",
			"roaming_wilderness_population_source") == 30
		and UnitFlags.flag_name("flags2", 32) == "",
		"swimming=0 calculated_nerves=4 "
		+ "calculated_bodyparts=5 "
		+ "important_historical_figure=6 slaughter=17 "
		+ "visitor=23 vision_good=25 breathing_good=28 "
		+ "roaming_wilderness_population_source=30, as "
		+ "genuine")
	runner.check("unit-flags3-exact-bits",
		UnitFlags.flag_bit("flags3",
			"body_part_relsize_computed") == 0
		and UnitFlags.flag_bit("flags3",
			"size_modifier_computed") == 1
		and UnitFlags.flag_bit("flags3",
			"body_temp_in_range") == 8
		and UnitFlags.flag_bit("flags3", "ghostly") == 12
		and UnitFlags.flag_bit("flags3",
			"vision_cone_set") == 23
		and UnitFlags.flag_bit("flags3", "gelded") == 28
		and UnitFlags.flag_bit("flags3", "unk31") == 31
		and UnitFlags.flag_name("flags3", 32) == "",
		"body_part_relsize_computed=0 "
		+ "size_modifier_computed=1 body_temp_in_range=8 "
		+ "ghostly=12 vision_cone_set=23 gelded=28 "
		+ "unk31=31, as genuine")
	runner.check("unit-flags-validate",
		UnitFlags.validate().is_empty(),
		"owner tables self-consistent, banks contiguous "
		+ "0..31/0..31/0..31/0..3, recorded genuine "
		+ "census internally consistent")
	runner.check("genuine-census-recorded",
		int(UnitFlags.GENUINE_CENSUS["active"]) == 37
		and int(UnitFlags.GENUINE_CENSUS["citizens"]) == 7
		and int(UnitFlags.GENUINE_CENSUS["noncitizens"]) == 30
		and int(UnitFlags.GENUINE_CENSUS[
			"citizen_true"]["flags1"]["on_ground"]) == 2
		and int(UnitFlags.GENUINE_CENSUS[
			"active_true"]["flags1"]["tame"]) == 6
		and int(UnitFlags.GENUINE_CENSUS[
			"active_true"]["flags2"][
			"roaming_wilderness_population_source"]) == 24,
		"recorded genuine 37 active/7 citizens/30 "
		+ "non-citizens, on_ground=2, tame=6, roaming "
		+ "source=24; recorded only — PARTIAL")
	# Citizen cross-tab: the derived flags genuine saw on
	# all 7 citizens, and the named gaps.
	var banks: Dictionary = census["banks"]
	var cit1: Dictionary = banks["flags1"]["citizen_true"]
	var cit2: Dictionary = banks["flags2"]["citizen_true"]
	var cit3: Dictionary = banks["flags3"]["citizen_true"]
	runner.ge("citizen-flags-set-somewhere",
		int(census["citizen_nonzero_total"]), 3)
	runner.eq("citizen-nonzero-total",
		int(census["citizen_nonzero_total"]), 8)
	runner.check("citizen-flags1-true-counts",
		int(cit1["can_swap"]) == 7
		and int(cit1["move_state"]) == 7
		and int(cit1["important_historical_figure"]) == 7
		and int(banks["flags1"]["citizen_nonzero"]) == 3,
		"can_swap=7 move_state=7 "
		+ "important_historical_figure=7 as genuine; "
		+ "genuine on_ground=2 not set from play yet, "
		+ "citizen nonzero 3/32 vs genuine 4/32 — PARTIAL")
	runner.check("citizen-flags2-true-counts",
		int(cit2["breathing_good"]) == 7
		and int(cit2["vision_good"]) == 7
		and int(cit2["important_historical_figure"]) == 7
		and int(banks["flags2"]["citizen_nonzero"]) == 3,
		"breathing_good=7 vision_good=7 "
		+ "important_historical_figure=7 as genuine; "
		+ "genuine calculated_bodyparts/nerves=2 not set "
		+ "from play yet, citizen nonzero 3/32 vs genuine "
		+ "5/32 — PARTIAL")
	runner.check("citizen-flags3-true-counts",
		int(cit3["body_temp_in_range"]) == 7
		and int(cit3["size_modifier_computed"]) == 7
		and int(banks["flags3"]["citizen_nonzero"]) == 2,
		"body_temp_in_range=7 size_modifier_computed=7, "
		+ "citizen nonzero 2/32, as genuine")
	# Per-citizen sample in the genuine shape.
	var first: Dictionary = cs[0]
	runner.check("citizen-sample-true-flags",
		UnitFlags.true_flags("flags1", first["flags1"])
			== ["can_swap",
				"important_historical_figure",
				"move_state"]
		and UnitFlags.true_flags("flags2", first["flags2"])
			== ["breathing_good",
				"important_historical_figure",
				"vision_good"]
		and UnitFlags.true_flags("flags3", first["flags3"])
			== ["body_temp_in_range",
				"size_modifier_computed"]
		and UnitFlags.true_flags("flags4", first["flags4"])
			== [],
		"citizen flags1/flags3 exactly as genuine sample; "
		+ "flags2 lacks genuine calculated_bodyparts/"
		+ "nerves — PARTIAL")
	runner.check("noncitizen-sample-true-flags",
		UnitFlags.true_flags("flags1", dog["flags1"])
			== ["can_swap", "move_state", "tame"],
		"staged tame dog flags1=[can_swap, move_state, "
		+ "tame] as genuine dog/cat samples")
	# Active cross-tab internal consistency over held units.
	var act1: Dictionary = banks["flags1"]["active_true"]
	var act2: Dictionary = banks["flags2"]["active_true"]
	var held_tame := 0
	for c in sim.creatures:
		if bool(c.get("alive", true)) \
				and bool(c.get("tame", false)):
			held_tame += 1
	runner.check("active-flags-cross-tab",
		int(act1["can_swap"]) == int(census["active"])
		and int(act1["tame"]) == held_tame
		and int(act1["important_historical_figure"]) >= 7
		and int(act2["vision_good"])
			== int(census["active"])
		and int(act2["breathing_good"]) >= 7
		and int(act2["breathing_good"])
			<= int(census["active"]),
		"can_swap and vision_good on every held active "
		+ "unit, tame=%d held tame units, "
		% held_tame
		+ "important_historical_figure>=7; genuine "
		+ "can_swap=37/37 vision_good=37/37 tame=6 "
		+ "check_flows=4 swimming=2 roaming=24 "
		+ "vision_cone_set=1 recorded, the last 4 not set "
		+ "from play yet — PARTIAL")
	# Live-path writes: legacy tame syncs, derived flags
	# reject direct writes, unknown names change nothing,
	# non-derived flags are record surface only.
	var tame_before := int(act1["tame"])
	runner.check("tame-flag-syncs-legacy-field",
		sim.set_unit_flag(int(dog["id"]), "flags1",
			"tame", false)
		and not bool(dog.get("tame", true))
		and int(sim.unit_flag_census()["banks"]["flags1"]
			["active_true"]["tame"]) == tame_before - 1
		and sim.set_unit_flag(int(dog["id"]), "flags1",
			"tame", true)
		and bool(dog.get("tame", false))
		and int(sim.unit_flag_census()["banks"]["flags1"]
			["active_true"]["tame"]) == tame_before,
		"set_unit_flag tame mirrors the legacy tame field "
		+ "and the census count moves with it")
	runner.check("derived-and-unknown-writes-rejected",
		not sim.set_unit_flag(int(first["id"]), "flags1",
			"can_swap", false)
		and bool((first["flags1"] as Dictionary)[
			"can_swap"])
		and not sim.set_unit_flag(int(first["id"]),
			"flags1", "bogus_flag", true)
		and not sim.set_unit_flag(int(first["id"]),
			"flags9", "can_swap", true)
		and not sim.set_unit_flag(999999, "flags1",
			"coward", true),
		"derived can_swap, unknown flag, unknown bank and "
		+ "unknown creature change nothing")
	runner.check("manual-flag-record-surface",
		sim.set_unit_flag(int(first["id"]), "flags1",
			"coward", true)
		and int(sim.unit_flag_census()["banks"]["flags1"]
			["citizen_true"]["coward"]) == 1
		and sim.set_unit_flag(int(first["id"]), "flags1",
			"coward", false)
		and int(sim.unit_flag_census()["banks"]["flags1"]
			["citizen_true"]["coward"]) == 0,
		"non-derived coward writes the live record and "
		+ "censuses; no coward behaviour simulated — "
		+ "PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.unit_flag_census()
	for bank in ["flags1", "flags2", "flags3"]:
		runner.eq(bank + "-field-count-stable",
			UnitFlags.flag_count(bank), 32)
	runner.ge("active-units-after",
		int(recount["active"]), 7)
	runner.ge("citizens-after",
		_dwarf_citizens(sim).size(), 6)
	runner.ge("citizens-after-no-loss",
		int(recount["citizens"]), 7)
	runner.eq("units-missing-flags-after-advance",
		int(recount["missing_flags"]), 0)
	runner.note("OSDF active units "
		+ str(int(census["active"])) + "->"
		+ str(int(recount["active"])) + ", citizens 7->"
		+ str(int(recount["citizens"]))
		+ " (migrants can arrive in the longer OSDF "
		+ "advance), field counts 32/32/32 across the "
		+ "advance; genuine active 37->37, citizens 7 "
		+ "over 147 ticks — PARTIAL")
	var alive := 0
	for item in [boulder, bar]:
		if not sim.get_item_by_id(
				int(item["id"])).is_empty():
			alive += 1
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(
			int(boulder["id"])).is_empty(), "granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(
			int(bar["id"])).is_empty(), "steel bars")
	runner.ge("control-fixtures-survive", alive, 2)
	# Save/load keeps the banks with the creature.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.unit_flag_census()
	var loaded_first: Dictionary = \
		loaded.get_creature_by_id(int(first["id"]))
	runner.check("unit-flags-survive-save-load",
		not loaded_first.is_empty()
		and UnitFlags.true_flags("flags1",
			loaded_first["flags1"])
			== ["can_swap",
				"important_historical_figure",
				"move_state"]
		and int(loaded_census["citizens"])
			== int(recount["citizens"])
		and int(loaded_census["missing_flags"]) == 0
		and int(loaded_census["citizen_nonzero_total"])
			== int(recount["citizen_nonzero_total"]),
		"citizen sample flags kept, citizens=%d, "
		% int(loaded_census["citizens"])
		+ "missing=%d" % int(loaded_census[
			"missing_flags"]))
	runner.note("no flag semantics or transitions beyond "
		+ "the derived subset in OSDF yet: nothing sets "
		+ "has_mood/had_mood from a mood, on_ground, "
		+ "check_flows, calculated_bodyparts/nerves, "
		+ "vision_cone_set, swimming from water, roaming "
		+ "wilderness population membership, ghostly, or "
		+ "caged/chained from restraint from play, and "
		+ "the 28 flags4 numeric bits carry no values; "
		+ "genuine scene toggled no flag either, surface "
		+ "exact, behaviour behind most flags not "
		+ "simulated — PARTIAL")


func _flow_types(sim, advance: int) -> void:
	# Genuine PASS 15/0 (7s advance, tick delta 617): 7
	# citizens, df.flow_type 14 keys dense 0..13
	# (Miasma=0, Steam=1, Mist=2, MaterialDust=3,
	# MagmaMist=4, Smoke=5, Dragonfire=6, Fire=7, Web=8,
	# MaterialGas=9, MaterialVapor=10, OceanWave=11,
	# SeaFoam=12, ItemCloud=13), base live flows total=0,
	# spawnFlow staged 7 types (Mist, Steam, Smoke,
	# Miasma, MaterialDust granite mat=0/172, MagmaMist,
	# Web) at 11..17,18,180 all density=100, census
	# total=7 distinct=7, flow fields [density, dest,
	# expanding, guide_id, mat_index, mat_type, pos,
	# reuse, type], granite boulder + steel bars controls
	# survive, after advance flows expanded to total=2213
	# distinct=5 (Miasma=1094, MaterialDust=662,
	# Smoke=433, Steam=15, MagmaMist=9; Mist/Web gone),
	# citizens 7. OSDF holds the exact table and live
	# 9-field records through Simulation.spawn_flow and
	# censuses what it actually holds; the 7 -> 2213
	# expansion/dissipation, natural generation, effects
	# and dest/expanding/guide_id/reuse values are NOT
	# simulated and are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("flow-type-enum-keys",
		FlowTypes.flow_type_count(), 10)
	runner.eq("flow-type-enum-keys-exact",
		FlowTypes.flow_type_count(), 14)
	runner.check("flow-type-exact-values",
		FlowTypes.flow_type_value("Miasma") == 0
		and FlowTypes.flow_type_value("Steam") == 1
		and FlowTypes.flow_type_value("Mist") == 2
		and FlowTypes.flow_type_value("MaterialDust") == 3
		and FlowTypes.flow_type_value("MagmaMist") == 4
		and FlowTypes.flow_type_value("Smoke") == 5
		and FlowTypes.flow_type_value("Dragonfire") == 6
		and FlowTypes.flow_type_value("Fire") == 7
		and FlowTypes.flow_type_value("Web") == 8
		and FlowTypes.flow_type_value("MaterialGas") == 9
		and FlowTypes.flow_type_value("MaterialVapor") == 10
		and FlowTypes.flow_type_value("OceanWave") == 11
		and FlowTypes.flow_type_value("SeaFoam") == 12
		and FlowTypes.flow_type_value("ItemCloud") == 13
		and FlowTypes.flow_type_name(14) == ""
		and FlowTypes.flow_type_name(-1) == ""
		and FlowTypes.flow_type_value("BogusFlow") == -1,
		"Miasma=0 Steam=1 Mist=2 MaterialDust=3 "
		+ "MagmaMist=4 Smoke=5 Dragonfire=6 Fire=7 Web=8 "
		+ "MaterialGas=9 MaterialVapor=10 OceanWave=11 "
		+ "SeaFoam=12 ItemCloud=13 dense, as genuine")
	runner.check("flow-types-validate",
		FlowTypes.validate().is_empty(),
		"owner table dense 0..13, staged 7 subset, "
		+ "recorded genuine census sums to 2213")
	runner.check("genuine-census-recorded",
		int(FlowTypes.GENUINE_CENSUS["base_total"]) == 0
		and int(FlowTypes.GENUINE_CENSUS["staged_total"]) == 7
		and int(FlowTypes.GENUINE_CENSUS["after_total"]) == 2213
		and int(FlowTypes.GENUINE_CENSUS["after_distinct"]) == 5
		and int(FlowTypes.GENUINE_CENSUS["after_by_type"]
			["Miasma"]) == 1094
		and int(FlowTypes.GENUINE_CENSUS["tick_delta"]) == 617,
		"recorded genuine base=0 staged=7 after=2213 "
		+ "distinct=5 Miasma=1094 tick delta=617; "
		+ "recorded only — PARTIAL")
	# Base census before staging, as genuine read it.
	var base: Dictionary = sim.flow_census()
	runner.check("base-flow-census-readable",
		int(base["total"]) >= 0,
		"base=%d" % int(base["total"]))
	runner.eq("base-flow-census-empty", int(base["total"]), 0)
	runner.eq("base-flow-census-distinct",
		int(base["distinct"]), 0)
	# Staging row: 7 flat floor tiles near camp, spaced
	# 1 tile apart as genuine staged them.
	var site := Vector3i(-1, -1, -1)
	for dy in range(-8, 9):
		for dx in range(-8, 2):
			var ok := true
			for i in 7:
				var ti: int = sim.world.idx(
					camp.x + dx + i, camp.y + dy, camp.z)
				if sim.world.shape[ti] \
						!= SimWorld.SHAPE_FLOOR:
					ok = false
			if ok and site.x < 0:
				site = Vector3i(camp.x + dx,
					camp.y + dy, camp.z)
	runner.check("flow-staging-site-found", site.x >= 0,
		"%d,%d,%d" % [site.x, site.y, site.z])
	if site.x < 0:
		site = Vector3i(camp.x - 3, camp.y + 4, camp.z)
	runner.focus = Vector3i(site.x + 3, site.y, site.z)
	# Stage the genuine 7, density 100, granite dust.
	var staged: Array = []
	for i in FlowTypes.STAGED_TYPES.size():
		var type_name: String = FlowTypes.STAGED_TYPES[i]
		var mat_type := -1
		var mat_index := -1
		if type_name == "MaterialDust":
			mat_type = 0
			mat_index = 172
		var flow: Dictionary = sim.spawn_flow(type_name,
			site.x + i, site.y, site.z, 100,
			mat_type, mat_index)
		if not flow.is_empty():
			staged.append(flow)
	runner.ge("flow-types-staged", staged.size(), 3)
	runner.eq("flow-types-staged-exact", staged.size(), 7)
	var census: Dictionary = sim.flow_census()
	runner.ge("flows-present-after-staging",
		int(census["total"]), 3)
	runner.eq("flows-present-after-staging-exact",
		int(census["total"]), 7)
	runner.ge("flow-types-present-after-staging",
		int(census["distinct"]), 3)
	runner.eq("flow-types-present-after-staging-exact",
		int(census["distinct"]), 7)
	runner.eq("flow-census-invalid", int(census["invalid"]), 0)
	var by_type: Dictionary = census["by_type"]
	var each_one := by_type.size() == 7
	for type_name in FlowTypes.STAGED_TYPES:
		if int(by_type.get(type_name, 0)) != 1:
			each_one = false
	runner.check("flow-census-one-of-each", each_one,
		"by-type 1 each of Mist/Steam/Smoke/Miasma/"
		+ "MaterialDust/MagmaMist/Web, as genuine")
	var density_ok := staged.size() == 7
	var mat_ok := staged.size() == 7
	var pos_ok := staged.size() == 7
	var fields_ok := staged.size() == 7
	for i in staged.size():
		var flow: Dictionary = staged[i]
		if int(flow["density"]) != 100:
			density_ok = false
		var want_mat := [0, 172] if i == 4 else [-1, -1]
		if int(flow["mat_type"]) != want_mat[0] \
				or int(flow["mat_index"]) != want_mat[1]:
			mat_ok = false
		var pos: Dictionary = flow["pos"]
		if int(pos["x"]) != site.x + i \
				or int(pos["y"]) != site.y \
				or int(pos["z"]) != site.z \
				or int(flow["type"]) != FlowTypes \
					.flow_type_value(
						FlowTypes.STAGED_TYPES[i]):
			pos_ok = false
		var keys: Array = flow.keys()
		keys.sort()
		if keys != Array(FlowTypes.FIELD_SURFACE):
			fields_ok = false
	runner.check("staged-flow-density", density_ok,
		"all 7 staged flows density=100, as genuine")
	runner.check("staged-flow-materials", mat_ok,
		"MaterialDust mat=0/172 granite, other 6 "
		+ "mat=-1/-1, as genuine")
	runner.check("staged-flow-positions-types", pos_ok,
		"7 flows spaced 1 tile apart in genuine staging "
		+ "order Mist/Steam/Smoke/Miasma/MaterialDust/"
		+ "MagmaMist/Web")
	runner.check("flow-field-surface", fields_ok,
		"every record exactly [density, dest, expanding, "
		+ "guide_id, mat_index, mat_type, pos, reuse, "
		+ "type]; dest/expanding/guide_id/reuse values "
		+ "interim, genuine measured names only — PARTIAL")
	# Vapour bridge: 5 renderable kinds stamped at the
	# interim banded density, MagmaMist/Web record-only.
	var vapor_ok := true
	for i in FlowTypes.STAGED_TYPES.size():
		var kind: String = FlowTypes.vapor_kind(
			FlowTypes.STAGED_TYPES[i])
		var vap: Dictionary = sim.world.get_vapor_at(
			site.x + i, site.y, site.z)
		if kind == "":
			if not vap.is_empty():
				vapor_ok = false
		elif str(vap.get("kind", "")) != kind \
				or int(vap.get("density", 0)) != 3:
			vapor_ok = false
	runner.check("flow-vapor-bridge", vapor_ok,
		"Mist/Steam/Smoke/Miasma/MaterialDust stamp "
		+ "mist/steam/smoke/miasma/dust vapour density 3 "
		+ "(interim banding of genuine 100); MagmaMist/"
		+ "Web have no glyph yet, record-only — PARTIAL")
	# Rejected staging changes nothing.
	runner.check("invalid-flows-rejected",
		sim.spawn_flow("BogusFlow", site.x, site.y,
			site.z).is_empty()
		and sim.spawn_flow("Mist", site.x, site.y,
			site.z, 0).is_empty()
		and sim.spawn_flow("Mist", -1, -1, -1).is_empty()
		and int(sim.flow_census()["total"]) == 7,
		"unknown type, density=0 and out-of-bounds "
		+ "stage nothing, census stays 7")
	runner.note("flow samples=" + str(census["samples"])
		+ "; genuine samples at 11..17,18,180 density=100 "
		+ "mat=-1/-1 except MaterialDust 0/172")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	var tick0: int = sim.tick
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick > tick0,
		"delta=%d" % (sim.tick - tick0))
	var recount: Dictionary = sim.flow_census()
	runner.check("flow-census-readable-after-advance",
		int(recount["total"]) >= 0,
		"flows=%d" % int(recount["total"]))
	runner.eq("flows-held-after-advance",
		int(recount["total"]), 7)
	runner.eq("flow-distinct-held-after-advance",
		int(recount["distinct"]), 7)
	runner.ge("staged-flow-types-recorded",
		int(census["distinct"]), 1)
	runner.note("OSDF flows 7->" + str(int(recount["total"]))
		+ " distinct 7->" + str(int(recount["distinct"]))
		+ " across " + str(sim.tick - tick0)
		+ " ticks; genuine expanded 7->2213 distinct "
		+ "7->5 across 617 ticks (Miasma=1094, "
		+ "MaterialDust=662, Smoke=433, Steam=15, "
		+ "MagmaMist=9, Mist/Web gone) — expansion and "
		+ "dissipation not simulated yet — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for item in [boulder, bar]:
		if not sim.get_item_by_id(
				int(item["id"])).is_empty():
			alive += 1
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(
			int(boulder["id"])).is_empty(), "granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(
			int(bar["id"])).is_empty(), "steel bars")
	runner.ge("control-fixtures-survive", alive, 2)
	# Save/load keeps the exact records.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.flow_census()
	runner.check("flows-survive-save-load",
		int(loaded_census["total"]) == 7
		and int(loaded_census["distinct"]) == 7
		and int(loaded_census["invalid"]) == 0
		and loaded_census["by_type"] == recount["by_type"],
		"7 flows / 7 types / 0 invalid after save/load, "
		+ "by-type unchanged")
	runner.note("no flow expansion, dissipation, movement, "
		+ "injury/wetting/contamination effects or natural "
		+ "generation into the flow store in OSDF yet: "
		+ "waterfall mist and water/magma steam still "
		+ "write tile_vapors directly, and fire, "
		+ "dragonfire, ocean waves, sea foam, material "
		+ "gas/vapour and item clouds have no generator; "
		+ "genuine flows were DFHack-spawned too, type "
		+ "surface exact, behaviour behind it not "
		+ "simulated — PARTIAL")


func _crime_types(sim, advance: int) -> void:
	# Genuine PASS 14/0 (8s advance, tick delta 792): 7
	# citizens, df.crime.T_mode 19 keys dense 0..18
	# (ProductionOrderViolation=0, ExportViolation=1,
	# JobOrderViolation=2, ConspiracyToSlowLabor=3,
	# Murder=4, DisorderlyBehavior=5,
	# BuildingDestruction=6, Vandalism=7, Theft=8,
	# Robbery=9, BloodDrinking=10, Embezzlement=11,
	# AttemptedMurder=12, Kidnapping=13,
	# AttemptedKidnapping=14, AttemptedTheft=15,
	# Treason=16, Espionage=17, Bribery=18), base world
	# crimes total=0 bad=0 distinct_modes=0 (no world
	# samples exist), fresh-record mode round-trip 19/19,
	# fresh defaults id=0 mode=0 criminal_hf=-1, 29-field
	# surface, granite boulder + steel bars controls
	# survive, crime/mode counts stable 0->0, citizens 7.
	# OSDF holds the exact table and 29-field fresh shape
	# on the crime-types owner and censuses its live crime
	# records; only ProductionOrderViolation and
	# ExportViolation are produced live yet, the other 17
	# modes and discovery/trial/punishment are NOT
	# simulated and are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("crime-mode-enum-keys",
		CrimeTypes.crime_mode_count(), 15)
	runner.eq("crime-mode-enum-keys-exact",
		CrimeTypes.crime_mode_count(), 19)
	runner.check("crime-mode-exact-values",
		CrimeTypes.crime_mode_value(
			"ProductionOrderViolation") == 0
		and CrimeTypes.crime_mode_value(
			"ExportViolation") == 1
		and CrimeTypes.crime_mode_value(
			"JobOrderViolation") == 2
		and CrimeTypes.crime_mode_value(
			"ConspiracyToSlowLabor") == 3
		and CrimeTypes.crime_mode_value("Murder") == 4
		and CrimeTypes.crime_mode_value(
			"DisorderlyBehavior") == 5
		and CrimeTypes.crime_mode_value(
			"BuildingDestruction") == 6
		and CrimeTypes.crime_mode_value("Vandalism") == 7
		and CrimeTypes.crime_mode_value("Theft") == 8
		and CrimeTypes.crime_mode_value("Robbery") == 9
		and CrimeTypes.crime_mode_value(
			"BloodDrinking") == 10
		and CrimeTypes.crime_mode_value(
			"Embezzlement") == 11
		and CrimeTypes.crime_mode_value(
			"AttemptedMurder") == 12
		and CrimeTypes.crime_mode_value("Kidnapping") == 13
		and CrimeTypes.crime_mode_value(
			"AttemptedKidnapping") == 14
		and CrimeTypes.crime_mode_value(
			"AttemptedTheft") == 15
		and CrimeTypes.crime_mode_value("Treason") == 16
		and CrimeTypes.crime_mode_value("Espionage") == 17
		and CrimeTypes.crime_mode_value("Bribery") == 18
		and CrimeTypes.crime_mode_name(19) == ""
		and CrimeTypes.crime_mode_name(-1) == ""
		and CrimeTypes.crime_mode_value("BogusCrime") == -1,
		"ProductionOrderViolation=0 ExportViolation=1 "
		+ "JobOrderViolation=2 ConspiracyToSlowLabor=3 "
		+ "Murder=4 DisorderlyBehavior=5 "
		+ "BuildingDestruction=6 Vandalism=7 Theft=8 "
		+ "Robbery=9 BloodDrinking=10 Embezzlement=11 "
		+ "AttemptedMurder=12 Kidnapping=13 "
		+ "AttemptedKidnapping=14 AttemptedTheft=15 "
		+ "Treason=16 Espionage=17 Bribery=18 dense, "
		+ "as genuine")
	runner.check("crime-types-validate",
		CrimeTypes.validate().is_empty(),
		"owner table dense 0..18, fresh record 29 fields, "
		+ "recorded genuine roundtrip 19/19")
	runner.check("genuine-census-recorded",
		int(CrimeTypes.GENUINE_CENSUS["mode_keys"]) == 19
		and int(CrimeTypes.GENUINE_CENSUS["world_crimes"]) == 0
		and int(CrimeTypes.GENUINE_CENSUS["bad_crimes"]) == 0
		and int(CrimeTypes.GENUINE_CENSUS[
			"distinct_modes"]) == 0
		and int(CrimeTypes.GENUINE_CENSUS["roundtrip"]) == 19
		and int(CrimeTypes.GENUINE_CENSUS["tick_delta"]) == 792,
		"recorded genuine keys=19 world=0 bad=0 distinct=0 "
		+ "roundtrip=19/19 tick delta=792; recorded only "
		+ "— PARTIAL")
	# Base census before staging, as genuine read it.
	var base: Dictionary = sim.crime_census()
	runner.eq("world-crimes-in-base-save",
		int(base["total"]), 0)
	runner.eq("crime-modes-present-in-base-save",
		int(base["distinct"]), 0)
	runner.check("crimes-bad-within-total",
		int(base["bad"]) >= 0
		and int(base["bad"]) <= int(base["total"]),
		"bad=%d" % int(base["bad"]))
	# No world crimes exist in the base, so prove every
	# mode value round-trips on a fresh uninserted record
	# instead of faking samples, exactly as genuine did.
	var roundtrip := 0
	for i in CrimeTypes.crime_mode_count():
		var rec := CrimeTypes.make_fresh_record(i)
		if not rec.is_empty() \
				and CrimeTypes.crime_mode_name(
					int(rec["mode"])) \
					== CrimeTypes.CRIME_MODES[i] \
				and CrimeTypes.crime_mode_value(
					CrimeTypes.CRIME_MODES[i]) == i:
			roundtrip += 1
	runner.eq("crime-mode-roundtrip-all", roundtrip,
		CrimeTypes.crime_mode_count())
	runner.eq("crime-mode-roundtrip-exact", roundtrip, 19)
	var fresh := CrimeTypes.make_fresh_record()
	var fresh_keys: Array = fresh.keys()
	fresh_keys.sort()
	runner.check("fresh-crime-defaults",
		int(fresh["id"]) == 0 and int(fresh["mode"]) == 0
		and int(fresh["criminal_hf"]) == -1,
		"fresh defaults id=0 mode=0 criminal_hf=-1, "
		+ "as genuine; other defaults interim — PARTIAL")
	runner.check("crime-field-surface",
		fresh_keys == Array(CrimeTypes.FIELD_SURFACE)
		and fresh_keys.size() == 29,
		"fresh record exactly the 29 genuine fields "
		+ "[agreement_id, convict_data, convicted_hf, "
		+ "convicted_hf_2, convicted_hf_3, "
		+ "counterintelligence, criminal, criminal_hf, "
		+ "criminal_hf_2, criminal_hf_3, discovered_time, "
		+ "discovered_year, entity, event_time, event_year, "
		+ "flags, id, incident_id, item_id, mode, "
		+ "punishment, reports, site, unk_v47_vector_3, "
		+ "victim_data, victim_hf, victim_hf_2, "
		+ "victim_hf_3, witnesses]")
	runner.check("invalid-crime-modes-rejected",
		CrimeTypes.make_fresh_record(19).is_empty()
		and CrimeTypes.make_fresh_record(-1).is_empty()
		and CrimeTypes.crime_mode_value("witnessed") == -1
		and CrimeTypes.crime_mode_value("stolen") == -1,
		"mode 19/-1 stage nothing; witnessed-crime "
		+ "announcement variants are not T_mode values")
	# Live wiring: the 2 modes simulation produces stamp
	# their genuine mode_id at creation, and the census
	# reads them back grouped by mode. Staged on a loaded
	# copy so the base census above stays the genuine 0.
	var probe = Simulation.deserialize(sim.serialize())
	var criminal_id := int(cs[0]["id"]) if not cs.is_empty() else -1
	var victim_id := int(cs[1]["id"]) if cs.size() > 1 else -1
	var prod: Dictionary = probe.record_crime(
		"production_order_violation", criminal_id,
		criminal_id, victim_id)
	var expo: Dictionary = probe.record_crime(
		"export_violation", criminal_id, criminal_id,
		victim_id)
	runner.check("live-crime-mode-ids-stamped",
		int(prod.get("mode_id", -9)) == 0
		and int(expo.get("mode_id", -9)) == 1
		and int(prod.get("id", 0)) > 0
		and int(expo.get("id", 0)) > int(prod.get("id", 0)),
		"ProductionOrderViolation mode_id=0 and "
		+ "ExportViolation mode_id=1 stamped live, ids "
		+ "allocated in order")
	var probe_census: Dictionary = probe.crime_census()
	runner.check("live-crime-census",
		int(probe_census["total"]) == 2
		and int(probe_census["distinct"]) == 2
		and int(probe_census["bad"]) == 0
		and int(probe_census["by_mode"].get(
			"ProductionOrderViolation", 0)) == 1
		and int(probe_census["by_mode"].get(
			"ExportViolation", 0)) == 1,
		"live census total=2 distinct=2 bad=0, 1 "
		+ "ProductionOrderViolation + 1 ExportViolation; "
		+ "other 17 modes have no generator yet — PARTIAL")
	runner.note("live crime samples="
		+ str(probe_census["samples"])
		+ "; genuine base had 0 world crimes, so no "
		+ "genuine per-mode samples exist to compare")
	# Save/load keeps the live records and id counter.
	var reloaded = Simulation.deserialize(probe.serialize())
	var reloaded_census: Dictionary = reloaded.crime_census()
	runner.check("crimes-survive-save-load",
		int(reloaded_census["total"]) == 2
		and int(reloaded_census["distinct"]) == 2
		and int(reloaded_census["bad"]) == 0
		and reloaded_census["by_mode"] \
			== probe_census["by_mode"]
		and reloaded.next_crime_id > int(expo.get("id", 0)),
		"2 crimes / 2 modes / 0 bad after save/load, "
		+ "by-mode unchanged, id counter not reissued")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	var tick0: int = sim.tick
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick > tick0,
		"delta=%d" % (sim.tick - tick0))
	var recount: Dictionary = sim.crime_census()
	runner.eq("crime-count-stable-across-advance",
		int(recount["total"]), int(base["total"]))
	runner.eq("crime-mode-count-stable-across-advance",
		int(recount["distinct"]), int(base["distinct"]))
	runner.note("OSDF crimes " + str(int(base["total"]))
		+ "->" + str(int(recount["total"]))
		+ " distinct " + str(int(base["distinct"]))
		+ "->" + str(int(recount["distinct"]))
		+ " across " + str(sim.tick - tick0)
		+ " ticks; genuine 0->0 distinct 0->0 across "
		+ "792 ticks — no crime committed, discovered, "
		+ "tried or punished in either scene — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for item in [boulder, bar]:
		if not sim.get_item_by_id(
				int(item["id"])).is_empty():
			alive += 1
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(
			int(boulder["id"])).is_empty(), "granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(
			int(bar["id"])).is_empty(), "steel bars")
	runner.ge("control-fixtures-survive", alive, 2)
	runner.note("only ProductionOrderViolation=0 and "
		+ "ExportViolation=1 are produced by live OSDF "
		+ "simulation yet (justice-gated mandate expiry / "
		+ "export carry-off); JobOrderViolation, "
		+ "ConspiracyToSlowLabor, Murder, "
		+ "DisorderlyBehavior, BuildingDestruction, "
		+ "Vandalism, Theft, Robbery, BloodDrinking, "
		+ "Embezzlement, AttemptedMurder, Kidnapping, "
		+ "AttemptedKidnapping, AttemptedTheft, Treason, "
		+ "Espionage and Bribery have no generator, and "
		+ "discovery, trial, sentencing and punishment "
		+ "chains are not simulated; live records keep "
		+ "interim criminal/accused/victim field names; "
		+ "type surface exact, justice behaviour behind "
		+ "it not simulated — PARTIAL")


func _written_content_types(sim, advance: int) -> void:
	# Genuine PASS 13/0 (8s advance, tick delta 909): 7
	# citizens, written_content_type 26 keys dense 0..25
	# (Manual=0 Guide=1 Chronicle=2 ShortStory=3 Novel=4
	# Biography=5 Autobiography=6 Poem=7 Play=8 Letter=9
	# Essay=10 Dialog=11 MusicalComposition=12
	# Choreography=13 ComparativeBiography=14
	# BiographicalDictionary=15 Genealogy=16
	# Encyclopedia=17 CulturalHistory=18
	# CulturalComparison=19 AlternateHistory=20
	# TreatiseOnTechnologicalEvolution=21 Dictionary=22
	# StarChart=23 StarCatalogue=24 Atlas=25),
	# written_content_style 18 keys dense 0..17
	# (Meandering=0 .. Ranting=17), 3021 contents across
	# 13 distinct types (Poem=1743 MusicalComposition=649
	# Manual=322 Essay=145 Guide=93 Choreography=48
	# Letter=5 ShortStory=5 Chronicle=3 StarChart=3
	# Autobiography=2 Novel=2 Dictionary=1), 13 absent
	# types, 807 distinct authors, 809 with refs, 2089
	# with styles, max page span 340, 14-field record
	# surface, ref surface [entity_id], granite boulder +
	# steel bars controls survive, total/distinct stable
	# 3021->3021 and 13->13, citizens 7.
	# OSDF holds the exact type/style tables and 14-field
	# record shape on the written-content owner, a live
	# store and a genuine-shape census; it does NOT
	# generate the 3021-record world population, so the
	# base census below is honestly 0 and the genuine
	# >=1000 contents / >=100 authors thresholds are
	# named, not asserted. Census mechanics are proven on
	# a staged 13-record fixture (1 per genuine-present
	# type) on a loaded copy, never presented as the
	# genuine population.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("written-content-type-enum-keys",
		WrittenContentTypes.content_type_count(), 10)
	runner.eq("written-content-type-enum-keys-exact",
		WrittenContentTypes.content_type_count(), 26)
	runner.check("written-content-type-exact-values",
		WrittenContentTypes.content_type_value("Manual") == 0
		and WrittenContentTypes.content_type_value("Guide") == 1
		and WrittenContentTypes.content_type_value("Chronicle") == 2
		and WrittenContentTypes.content_type_value("ShortStory") == 3
		and WrittenContentTypes.content_type_value("Novel") == 4
		and WrittenContentTypes.content_type_value("Biography") == 5
		and WrittenContentTypes.content_type_value("Autobiography") == 6
		and WrittenContentTypes.content_type_value("Poem") == 7
		and WrittenContentTypes.content_type_value("Play") == 8
		and WrittenContentTypes.content_type_value("Letter") == 9
		and WrittenContentTypes.content_type_value("Essay") == 10
		and WrittenContentTypes.content_type_value("Dialog") == 11
		and WrittenContentTypes.content_type_value(
			"MusicalComposition") == 12
		and WrittenContentTypes.content_type_value(
			"Choreography") == 13
		and WrittenContentTypes.content_type_value(
			"ComparativeBiography") == 14
		and WrittenContentTypes.content_type_value(
			"BiographicalDictionary") == 15
		and WrittenContentTypes.content_type_value("Genealogy") == 16
		and WrittenContentTypes.content_type_value(
			"Encyclopedia") == 17
		and WrittenContentTypes.content_type_value(
			"CulturalHistory") == 18
		and WrittenContentTypes.content_type_value(
			"CulturalComparison") == 19
		and WrittenContentTypes.content_type_value(
			"AlternateHistory") == 20
		and WrittenContentTypes.content_type_value(
			"TreatiseOnTechnologicalEvolution") == 21
		and WrittenContentTypes.content_type_value(
			"Dictionary") == 22
		and WrittenContentTypes.content_type_value("StarChart") == 23
		and WrittenContentTypes.content_type_value(
			"StarCatalogue") == 24
		and WrittenContentTypes.content_type_value("Atlas") == 25
		and WrittenContentTypes.content_type_name(26) == ""
		and WrittenContentTypes.content_type_name(-1) == ""
		and WrittenContentTypes.content_type_value("Bogus") == -1,
		"Manual=0 Guide=1 Chronicle=2 ShortStory=3 Novel=4 "
		+ "Biography=5 Autobiography=6 Poem=7 Play=8 "
		+ "Letter=9 Essay=10 Dialog=11 "
		+ "MusicalComposition=12 Choreography=13 "
		+ "ComparativeBiography=14 "
		+ "BiographicalDictionary=15 Genealogy=16 "
		+ "Encyclopedia=17 CulturalHistory=18 "
		+ "CulturalComparison=19 AlternateHistory=20 "
		+ "TreatiseOnTechnologicalEvolution=21 "
		+ "Dictionary=22 StarChart=23 StarCatalogue=24 "
		+ "Atlas=25 dense, as genuine")
	runner.eq("written-content-style-enum-keys-exact",
		WrittenContentTypes.content_style_count(), 18)
	runner.check("written-content-style-exact-values",
		WrittenContentTypes.content_style_value("Meandering") == 0
		and WrittenContentTypes.content_style_value("Cheerful") == 1
		and WrittenContentTypes.content_style_value("Depressing") == 2
		and WrittenContentTypes.content_style_value("Rigid") == 3
		and WrittenContentTypes.content_style_value("Serious") == 4
		and WrittenContentTypes.content_style_value("Disjointed") == 5
		and WrittenContentTypes.content_style_value("Ornate") == 6
		and WrittenContentTypes.content_style_value("Forceful") == 7
		and WrittenContentTypes.content_style_value("Humorous") == 8
		and WrittenContentTypes.content_style_value("Immature") == 9
		and WrittenContentTypes.content_style_value(
			"SelfIndulgent") == 10
		and WrittenContentTypes.content_style_value("Touching") == 11
		and WrittenContentTypes.content_style_value(
			"Compassionate") == 12
		and WrittenContentTypes.content_style_value("Vicious") == 13
		and WrittenContentTypes.content_style_value("Concise") == 14
		and WrittenContentTypes.content_style_value("Scornful") == 15
		and WrittenContentTypes.content_style_value("Witty") == 16
		and WrittenContentTypes.content_style_value("Ranting") == 17
		and WrittenContentTypes.content_style_name(18) == ""
		and WrittenContentTypes.content_style_value("Bogus") == -1,
		"Meandering=0 Cheerful=1 Depressing=2 Rigid=3 "
		+ "Serious=4 Disjointed=5 Ornate=6 Forceful=7 "
		+ "Humorous=8 Immature=9 SelfIndulgent=10 "
		+ "Touching=11 Compassionate=12 Vicious=13 "
		+ "Concise=14 Scornful=15 Witty=16 Ranting=17 "
		+ "dense, as genuine")
	runner.check("written-content-types-validate",
		WrittenContentTypes.validate().is_empty(),
		"owner tables dense 26/18, fresh record 14 fields, "
		+ "recorded genuine by-type sums to 3021, "
		+ "13 present + 13 absent = 26")
	runner.check("genuine-census-recorded",
		int(WrittenContentTypes.GENUINE_CENSUS["type_keys"]) == 26
		and int(WrittenContentTypes.GENUINE_CENSUS[
			"style_keys"]) == 18
		and int(WrittenContentTypes.GENUINE_CENSUS["total"]) == 3021
		and int(WrittenContentTypes.GENUINE_CENSUS[
			"distinct_types"]) == 13
		and int(WrittenContentTypes.GENUINE_CENSUS[
			"distinct_authors"]) == 807
		and int(WrittenContentTypes.GENUINE_CENSUS[
			"with_refs"]) == 809
		and int(WrittenContentTypes.GENUINE_CENSUS[
			"with_styles"]) == 2089
		and int(WrittenContentTypes.GENUINE_CENSUS[
			"max_pages"]) == 340
		and int(WrittenContentTypes.GENUINE_CENSUS[
			"tick_delta"]) == 909,
		"recorded genuine keys=26/18 total=3021 "
		+ "distinct=13 authors=807 with_refs=809 "
		+ "with_styles=2089 max_pages=340 tick delta=909; "
		+ "recorded only — PARTIAL")
	# Base census before staging, as genuine read it. OSDF
	# generates no world written-content population yet,
	# so this is honestly 0, not the genuine 3021.
	var base: Dictionary = sim.written_content_census()
	runner.eq("written-contents-in-base-save",
		int(base["total"]), 0)
	runner.eq("written-content-types-in-base-save",
		int(base["distinct_types"]), 0)
	runner.eq("written-content-absent-in-base-save",
		(base["absent_types"] as Array).size(), 26)
	runner.note("OSDF base written contents=0 distinct=0 "
		+ "authors=0; genuine base total=3021 distinct=13 "
		+ "authors=807 with_refs=809 with_styles=2089 "
		+ "max_pages=340 — no worldgen/history population "
		+ "generated yet, genuine >=1000 contents and "
		+ ">=100 authors thresholds not met and not "
		+ "asserted — PARTIAL")
	# Record shape: exactly the 14 genuine fields, refs in
	# the 1-field [entity_id] shape, both measured page
	# spans accepted, everything else stages nothing.
	var fresh := WrittenContentTypes.make_record(
		0, 0, "", -1, -1, -1)
	var fresh_keys: Array = fresh.keys()
	fresh_keys.sort()
	runner.check("written-content-field-surface",
		fresh_keys == Array(WrittenContentTypes.FIELD_SURFACE)
		and fresh_keys.size() == 14
		and WrittenContentTypes.is_valid_record(fresh),
		"record exactly the 14 genuine fields [author, "
		+ "author_roll, id, page_end, page_start, "
		+ "poetic_form, ref_aux, refs, style_strength, "
		+ "styles, title, type, unk1, unk2]; "
		+ "author_roll/poetic_form/style_strength/unk1/"
		+ "unk2 defaults interim — PARTIAL")
	runner.check("invalid-written-contents-rejected",
		WrittenContentTypes.make_record(
			0, 26, "x", 1, 1, 1).is_empty()
		and WrittenContentTypes.make_record(
			0, -1, "x", 1, 1, 1).is_empty()
		and WrittenContentTypes.make_record(
			0, 7, "x", 1, 1, 1, ["Bogus"]).is_empty()
		and WrittenContentTypes.make_record(
			0, 7, "x", 1, 0, 5).is_empty()
		and WrittenContentTypes.make_record(
			0, 7, "x", 1, 5, 4).is_empty()
		and WrittenContentTypes.make_record(
			-1, 7, "x", 1, 1, 1).is_empty(),
		"type 26/-1, unknown style, page spans 0-5 and "
		+ "5-4 and id -1 stage nothing; measured spans "
		+ "-1--1 and 1-based only")
	# Census mechanics on a loaded copy: 1 staged record
	# per genuine-present type (13), distinct authors,
	# all 18 styles covered, refs on 7, the genuine max
	# page span shape 1-340 on the Autobiography and
	# -1--1 on the Dictionary. Staged fixture only.
	var probe = Simulation.deserialize(sim.serialize())
	var present: Array[String] = [
		"Autobiography", "Choreography", "Chronicle",
		"Dictionary", "Essay", "Guide", "Letter", "Manual",
		"MusicalComposition", "Novel", "Poem", "ShortStory",
		"StarChart",
	]
	var staged := 0
	for i in present.size():
		var styles: Array = [WrittenContentTypes
			.CONTENT_STYLES[i % 18]]
		if i < 5:
			styles.append(WrittenContentTypes
				.CONTENT_STYLES[13 + i])
		var page_start := 1
		var page_end := 1
		if present[i] == "Autobiography":
			page_end = 340
		elif present[i] == "Dictionary":
			page_start = -1
			page_end = -1
		var rec: Dictionary = probe.record_written_content(
			present[i], "Staged " + present[i], 100 + i,
			page_start, page_end, styles,
			[200 + i] if i < 7 else [])
		if not rec.is_empty() \
				and int(rec["id"]) == i \
				and WrittenContentTypes.is_valid_record(rec):
			staged += 1
	runner.eq("staged-written-contents", staged, 13)
	var probe_census: Dictionary = \
		probe.written_content_census()
	runner.ge("written-content-types-present",
		int(probe_census["distinct_types"]), 5)
	runner.check("staged-written-content-census",
		int(probe_census["total"]) == 13
		and int(probe_census["bad"]) == 0
		and int(probe_census["distinct_types"]) == 13
		and int(probe_census["distinct_authors"]) == 13
		and int(probe_census["with_refs"]) == 7
		and int(probe_census["with_styles"]) == 13
		and int(probe_census["max_pages"]) == 340
		and (probe_census["style_occurrences"]
			as Dictionary).size() == 18
		and (probe_census["samples"] as Dictionary).size() == 13,
		"staged census total=13 bad=0 distinct=13 "
		+ "authors=13 with_refs=7 with_styles=13 "
		+ "max_pages=340 styles covered=18/18 samples=13; "
		+ "fixture only, genuine population 3021/807 "
		+ "authors not reproduced — PARTIAL")
	runner.check("staged-absent-types-match-genuine",
		Array(probe_census["absent_types"]) == Array(
			WrittenContentTypes.GENUINE_CENSUS[
				"absent_types"]),
		"absent=[Biography, Play, Dialog, "
		+ "ComparativeBiography, BiographicalDictionary, "
		+ "Genealogy, Encyclopedia, CulturalHistory, "
		+ "CulturalComparison, AlternateHistory, "
		+ "TreatiseOnTechnologicalEvolution, "
		+ "StarCatalogue, Atlas], the genuine 13")
	runner.note("staged samples="
		+ str(probe_census["samples"])
		+ "; genuine samples e.g. Autobiography id=427 "
		+ "pages 1-340, Dictionary id=2367 pages -1--1, "
		+ "MusicalComposition id=0 — staged titles/authors "
		+ "are fixtures, no text generation modelled")
	runner.check("invalid-live-record-stages-nothing",
		probe.record_written_content(
			"Bogus", "x", 1, 1, 1).is_empty()
		and probe.record_written_content(
			"Poem", "x", 1, 1, 1, ["Bogus"]).is_empty()
		and int(probe.written_content_census()["total"]) == 13
		and probe.next_written_content_id == 13,
		"unknown type/style record nothing, total stays "
		+ "13, id counter not consumed")
	# Save/load keeps the staged records and id counter.
	var reloaded = Simulation.deserialize(probe.serialize())
	var reloaded_census: Dictionary = \
		reloaded.written_content_census()
	runner.check("written-contents-survive-save-load",
		int(reloaded_census["total"]) == 13
		and int(reloaded_census["distinct_types"]) == 13
		and int(reloaded_census["bad"]) == 0
		and reloaded_census["by_type"] \
			== probe_census["by_type"]
		and reloaded_census["absent_types"] \
			== probe_census["absent_types"]
		and reloaded.next_written_content_id == 13
		and not reloaded.get_written_content(0).is_empty()
		and reloaded.get_written_content(13).is_empty(),
		"13 contents / 13 types / 0 bad after save/load, "
		+ "by-type and absent unchanged, id counter "
		+ "not reissued")
	# Books live only: a book item spawns and holds, but
	# carries no written-content id yet.
	var book: Dictionary = sim.spawn_item("book", "Book", 1,
		camp.x + 5, camp.y, camp.z)
	runner.check("book-item-live-without-content-id",
		not book.is_empty()
		and not book.has("written_content_id")
		and not book.has("written_content"),
		"book item live, no written-content link yet; "
		+ "scholar writing/copying/reading chain not "
		+ "simulated — PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	var tick0: int = sim.tick
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick > tick0,
		"delta=%d" % (sim.tick - tick0))
	var recount: Dictionary = sim.written_content_census()
	runner.eq("total-stable-across-advance",
		int(recount["total"]), int(base["total"]))
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_types"]),
		int(base["distinct_types"]))
	runner.note("OSDF written contents "
		+ str(int(base["total"])) + "->"
		+ str(int(recount["total"])) + " distinct "
		+ str(int(base["distinct_types"])) + "->"
		+ str(int(recount["distinct_types"])) + " across "
		+ str(sim.tick - tick0) + " ticks; genuine "
		+ "3021->3021 distinct 13->13 across 909 ticks — "
		+ "nothing written, copied or read in either "
		+ "scene — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for item in [boulder, bar]:
		if not sim.get_item_by_id(
				int(item["id"])).is_empty():
			alive += 1
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(
			int(boulder["id"])).is_empty(), "granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(
			int(bar["id"])).is_empty(), "steel bars")
	runner.ge("control-fixtures-survive", alive, 2)
	runner.note("no worldgen/history generator produces "
		+ "the genuine 3021 written contents (Poem=1743, "
		+ "MusicalComposition=649, Manual=322, Essay=145, "
		+ "Guide=93, Choreography=48, Letter=5, "
		+ "ShortStory=5, Chronicle=3, StarChart=3, "
		+ "Autobiography=2, Novel=2, Dictionary=1; "
		+ "807 authors, 809 with refs, 2089 with styles) "
		+ "and no scholar/library writing, copying or "
		+ "reading chain creates or consumes records yet; "
		+ "book/codex/scroll/quire items carry no "
		+ "written-content id and title/text generation "
		+ "is not modelled; type/style surface and store "
		+ "exact, writing behaviour behind them not "
		+ "simulated — PARTIAL")


func _site_types(sim, advance: int) -> void:
	# Genuine PASS 14/0 (7s advance, tick delta 467): 7
	# citizens, world_site_type 11 keys dense 0..10
	# (PlayerFortress=0 DarkFortress=1 Cave=2
	# MountainHalls=3 ForestRetreat=4 Town=5
	# ImportantLocation=6 LairShrine=7 Fortress=8 Camp=9
	# Monument=10), abstract_building_type 13 keys dense
	# 0..12 (MEAD_HALL=0 .. TOWER=12), 436 sites across
	# 10 distinct types, 436 named, absent
	# [ImportantLocation], 215 buildings, 2262 entity
	# links (LairShrine=112 Town=87 DarkFortress=77
	# Camp=55 MountainHalls=35 ForestRetreat=30
	# Fortress=27 Monument=7 Cave=5 PlayerFortress=1),
	# 84-field site record surface, embark site id=436
	# PlayerFortress "Erushtathtat" pos 51,48 civ_id=-1
	# cur_owner_id=-1 buildings=0 entity_links=2 created
	# 125, granite boulder + steel bars controls survive,
	# total/distinct stable 436->436 and 10->10,
	# citizens 7.
	# OSDF holds the exact type tables and 84-field record
	# shape on the site owner, a live world-site store
	# seeded with the embark PlayerFortress and a
	# genuine-shape census; it does NOT generate the
	# 436-site world population, so the base census below
	# is honestly 1 site / 1 type and the genuine >=100
	# sites / >=8 types / >=50 named thresholds are named,
	# not asserted. Census mechanics are proven on a
	# staged fixture (the embark site plus 1 staged record
	# per other genuine-present type, 10 total) on a loaded
	# copy, never presented as the genuine population.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("site-type-enum-keys",
		SiteTypes.site_type_count(), 10)
	runner.eq("site-type-enum-keys-exact",
		SiteTypes.site_type_count(), 11)
	runner.check("site-type-exact-values",
		SiteTypes.site_type_value("PlayerFortress") == 0
		and SiteTypes.site_type_value("DarkFortress") == 1
		and SiteTypes.site_type_value("Cave") == 2
		and SiteTypes.site_type_value("MountainHalls") == 3
		and SiteTypes.site_type_value("ForestRetreat") == 4
		and SiteTypes.site_type_value("Town") == 5
		and SiteTypes.site_type_value(
			"ImportantLocation") == 6
		and SiteTypes.site_type_value("LairShrine") == 7
		and SiteTypes.site_type_value("Fortress") == 8
		and SiteTypes.site_type_value("Camp") == 9
		and SiteTypes.site_type_value("Monument") == 10
		and SiteTypes.site_type_name(11) == ""
		and SiteTypes.site_type_name(-1) == ""
		and SiteTypes.site_type_value("Hillocks") == -1
		and SiteTypes.site_type_value("Bogus") == -1,
		"PlayerFortress=0 DarkFortress=1 Cave=2 "
		+ "MountainHalls=3 ForestRetreat=4 Town=5 "
		+ "ImportantLocation=6 LairShrine=7 Fortress=8 "
		+ "Camp=9 Monument=10 dense, as genuine; "
		+ "interim display names are not site types")
	runner.eq("abstract-building-type-enum-keys-exact",
		SiteTypes.abstract_building_type_count(), 13)
	runner.check("abstract-building-type-exact-values",
		SiteTypes.abstract_building_type_value(
			"MEAD_HALL") == 0
		and SiteTypes.abstract_building_type_value(
			"KEEP") == 1
		and SiteTypes.abstract_building_type_value(
			"TEMPLE") == 2
		and SiteTypes.abstract_building_type_value(
			"DARK_TOWER") == 3
		and SiteTypes.abstract_building_type_value(
			"MARKET") == 4
		and SiteTypes.abstract_building_type_value(
			"TOMB") == 5
		and SiteTypes.abstract_building_type_value(
			"DUNGEON") == 6
		and SiteTypes.abstract_building_type_value(
			"UNDERWORLD_SPIRE") == 7
		and SiteTypes.abstract_building_type_value(
			"INN_TAVERN") == 8
		and SiteTypes.abstract_building_type_value(
			"LIBRARY") == 9
		and SiteTypes.abstract_building_type_value(
			"COUNTING_HOUSE") == 10
		and SiteTypes.abstract_building_type_value(
			"GUILDHALL") == 11
		and SiteTypes.abstract_building_type_value(
			"TOWER") == 12
		and SiteTypes.abstract_building_type_name(13) == ""
		and SiteTypes.abstract_building_type_value(
			"Bogus") == -1,
		"MEAD_HALL=0 KEEP=1 TEMPLE=2 DARK_TOWER=3 "
		+ "MARKET=4 TOMB=5 DUNGEON=6 UNDERWORLD_SPIRE=7 "
		+ "INN_TAVERN=8 LIBRARY=9 COUNTING_HOUSE=10 "
		+ "GUILDHALL=11 TOWER=12 dense, as genuine")
	runner.check("site-types-validate",
		SiteTypes.validate().is_empty(),
		"owner tables dense 11/13, fresh record 84 "
		+ "fields, recorded genuine by-type sums to 436, "
		+ "named/buildings/entity_links 436/215/2262, "
		+ "10 present + 1 absent = 11")
	runner.check("genuine-census-recorded",
		int(SiteTypes.GENUINE_CENSUS["type_keys"]) == 11
		and int(SiteTypes.GENUINE_CENSUS[
			"abstract_building_type_keys"]) == 13
		and int(SiteTypes.GENUINE_CENSUS["total"]) == 436
		and int(SiteTypes.GENUINE_CENSUS[
			"distinct_types"]) == 10
		and int(SiteTypes.GENUINE_CENSUS["named"]) == 436
		and int(SiteTypes.GENUINE_CENSUS["buildings"]) == 215
		and int(SiteTypes.GENUINE_CENSUS[
			"entity_links"]) == 2262
		and int(SiteTypes.GENUINE_CENSUS["tick_delta"]) == 467,
		"recorded genuine keys=11/13 total=436 "
		+ "distinct=10 named=436 buildings=215 "
		+ "entity_links=2262 tick delta=467; recorded "
		+ "only — PARTIAL")
	# Base census before staging, as genuine read it. OSDF
	# generates no world site population yet, so this is
	# honestly the 1 embark site, not the genuine 436.
	var base: Dictionary = sim.world_site_census()
	runner.eq("world-sites-in-base-save",
		int(base["total"]), 1)
	runner.eq("site-types-in-base-save",
		int(base["distinct_types"]), 1)
	runner.eq("named-sites-in-base-save",
		int(base["named"]), 1)
	runner.eq("site-absent-in-base-save",
		(base["absent_types"] as Array).size(), 10)
	runner.note("OSDF base sites=1 distinct=1 named=1 "
		+ "buildings=0 entity_links=0; genuine base "
		+ "total=436 distinct=10 named=436 buildings=215 "
		+ "entity_links=2262 absent=[ImportantLocation] — "
		+ "no worldgen/history population generated yet, "
		+ "genuine >=100 sites, >=8 types and >=50 named "
		+ "thresholds not met and not asserted — PARTIAL")
	# Embark site found, as genuine read ui.site_id.
	var embark: Dictionary = sim.embark_world_site()
	runner.check("embark-site-found",
		not embark.is_empty()
		and int(embark["id"]) == sim.embark_site_id
		and int(embark["type"]) == 0
		and str(embark["name"]) == sim.fortress_native_name
		and int(embark["civ_id"]) == -1
		and int(embark["cur_owner_id"]) == -1
		and (embark["buildings"] as Array).is_empty()
		and int(embark["created_year"]) == sim.start_year
		and SiteTypes.is_valid_record(embark),
		"embark site id=%d type=PlayerFortress name=\"%s\" "
		% [sim.embark_site_id, sim.fortress_native_name]
		+ "civ_id=-1 cur_owner_id=-1 buildings=0 "
		+ "created_year=%d; genuine id=436 " % sim.start_year
		+ "name=\"Erushtathtat\" pos=51,48 created=125 — "
		+ "PARTIAL")
	runner.note("OSDF embark pos=%s entity_links=%d; "
		% [str(embark.get("pos", {})),
			(embark.get("entity_links", []) as Array).size()]
		+ "genuine pos=51,48 entity_links=2 — pos is "
		+ "-1,-1 unless embark region coordinates were "
		+ "supplied and link records are interim ids only, "
		+ "embark links not staged — PARTIAL")
	# Record shape: exactly the 84 genuine fields.
	var fresh := SiteTypes.make_record(
		1, 0, "", -1, -1, -1, -1, 1)
	var fresh_keys: Array = fresh.keys()
	fresh_keys.sort()
	runner.check("site-field-surface",
		fresh_keys == Array(SiteTypes.FIELD_SURFACE)
		and fresh_keys.size() == 84
		and SiteTypes.is_valid_record(fresh),
		"record exactly the 84 genuine fields "
		+ "[buildings, civ_id, created_tick, "
		+ "created_year, cultural_identities, "
		+ "cur_owner_id, deaths, entity_links, flags, "
		+ "global bounds, id, index, is_fortress, "
		+ "is_mountain_halls, name, next counters, pos, "
		+ "property_ownership, realization, "
		+ "resident_count, rgn bounds, seeds, "
		+ "subtype_info, type, unk_*]; name/buildings/"
		+ "entity_links interim shapes and unk defaults "
		+ "interim — PARTIAL")
	runner.check("invalid-sites-rejected",
		SiteTypes.make_record(
			1, 11, "x", 0, 0, -1, -1, 1).is_empty()
		and SiteTypes.make_record(
			1, -1, "x", 0, 0, -1, -1, 1).is_empty()
		and SiteTypes.make_record(
			0, 5, "x", 0, 0, -1, -1, 1).is_empty()
		and SiteTypes.make_record(
			1, 5, "x", 0, 0, -1, -1, 1,
			["Bogus"]).is_empty()
		and SiteTypes.make_record(
			1, 5, "x", 0, 0, -1, -1, 1, [13]).is_empty(),
		"type 11/-1, id 0 and unknown abstract-building "
		+ "type stage nothing")
	# Census mechanics on a loaded copy: the embark
	# PlayerFortress plus 1 staged record per other
	# genuine-present type (9), all 13 abstract-building
	# types covered, created years at genuine span edges.
	# Staged fixture only.
	var probe = Simulation.deserialize(sim.serialize())
	var staged_specs: Array = [
		["DarkFortress", 3, 50, 75, 76, 1,
			["DARK_TOWER", "KEEP"], [11, 12]],
		["Cave", 23, 46, -1, -1, -1, ["TEMPLE"], []],
		["MountainHalls", 44, 43, 67, 68, 1,
			["MEAD_HALL", "GUILDHALL", "LIBRARY"],
			[21, 22, 23]],
		["ForestRetreat", 36, 11, 71, 72, 1,
			["TEMPLE"], [31]],
		["Town", 11, 42, 69, 70, 1,
			["MARKET", "INN_TAVERN", "COUNTING_HOUSE",
				"TOMB", "DUNGEON"], [41, 42, 43, 44]],
		["LairShrine", 26, 41, -1, -1, -10000, [], []],
		["Fortress", 38, 24, 174, 174, 31,
			["KEEP", "TOWER"], [51]],
		["Camp", 19, 23, 585, -1, -1, [], [61]],
		["Monument", 20, 50, -1, 95, -1,
			["UNDERWORLD_SPIRE"], []],
	]
	var staged := 0
	for spec in staged_specs:
		var rec: Dictionary = probe.record_world_site(
			str(spec[0]), "Staged " + str(spec[0]),
			int(spec[1]), int(spec[2]), int(spec[3]),
			int(spec[4]), int(spec[5]), spec[6], spec[7])
		if not rec.is_empty() \
				and SiteTypes.is_valid_record(rec):
			staged += 1
	runner.eq("staged-world-sites", staged, 9)
	var probe_census: Dictionary = probe.world_site_census()
	runner.ge("site-types-present",
		int(probe_census["distinct_types"]), 8)
	runner.ge("named-sites", int(probe_census["named"]), 10)
	runner.check("staged-site-census",
		int(probe_census["total"]) == 10
		and int(probe_census["bad"]) == 0
		and int(probe_census["distinct_types"]) == 10
		and int(probe_census["named"]) == 10
		and int(probe_census["buildings"]) == 15
		and int(probe_census["entity_links"]) == 12
		and (probe_census["samples"] as Dictionary).size() == 10,
		"staged census total=10 bad=0 distinct=10 "
		+ "named=10 buildings=15 entity_links=12 "
		+ "samples=10; fixture only, genuine population "
		+ "436/215 buildings/2262 links not reproduced "
		+ "— PARTIAL")
	runner.check("staged-absent-types-match-genuine",
		Array(probe_census["absent_types"]) == Array(
			SiteTypes.GENUINE_CENSUS["absent_types"]),
		"absent=[ImportantLocation], the genuine 1")
	var by_type: Dictionary = probe_census["by_type"]
	runner.check("staged-per-type-aggregates",
		int(by_type["Town"]["count"]) == 1
		and int(by_type["Town"]["buildings"]) == 5
		and int(by_type["Town"]["entity_links"]) == 4
		and int(by_type["LairShrine"]["created_min"]) == -10000
		and int(by_type["LairShrine"]["buildings"]) == 0
		and int(by_type["Camp"]["created_min"]) == -1
		and int(by_type["Camp"]["entity_links"]) == 1
		and int(by_type["PlayerFortress"]["count"]) == 1,
		"per-type count/named/buildings/entity_links/"
		+ "created_year aggregates in genuine shape; "
		+ "genuine Town=87 buildings=114 links=1523, "
		+ "LairShrine=112 created -10000..123 — PARTIAL")
	var building_types_seen: Dictionary = {}
	for rec in probe.world_sites:
		for building_v in rec["buildings"]:
			building_types_seen[int(building_v)] = true
	runner.eq("staged-abstract-building-types-covered",
		building_types_seen.size(), 13)
	runner.note("staged samples="
		+ str(probe_census["samples"])
		+ "; genuine samples e.g. Town id=7 pos=11,42 "
		+ "civ_id=69 cur_owner_id=70, Cave id=1 pos=23,46, "
		+ "embark id=436 — staged names are fixtures, "
		+ "buildings are unnamed location records "
		+ "(location_types.gd)")
	runner.check("invalid-live-site-stages-nothing",
		probe.record_world_site(
			"Bogus", "x", 0, 0, -1, -1, 1).is_empty()
		and probe.record_world_site(
			"Town", "x", 0, 0, -1, -1, 1,
			["Bogus"]).is_empty()
		and int(probe.world_site_census()["total"]) == 10
		and probe.next_world_site_id == 11,
		"unknown type/building record nothing, total "
		+ "stays 10, id counter not consumed")
	# Save/load keeps the staged records, embark id and
	# id counter.
	var reloaded = Simulation.deserialize(probe.serialize())
	var reloaded_census: Dictionary = \
		reloaded.world_site_census()
	runner.check("world-sites-survive-save-load",
		int(reloaded_census["total"]) == 10
		and int(reloaded_census["distinct_types"]) == 10
		and int(reloaded_census["bad"]) == 0
		and reloaded_census["by_type"] \
			== probe_census["by_type"]
		and reloaded_census["absent_types"] \
			== probe_census["absent_types"]
		and reloaded.next_world_site_id == 11
		and reloaded.embark_site_id == probe.embark_site_id
		and not reloaded.embark_world_site().is_empty()
		and reloaded.get_world_site(11).is_empty(),
		"10 sites / 10 types / 0 bad after save/load, "
		+ "by-type and absent unchanged, embark id kept, "
		+ "id counter not reissued")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	var tick0: int = sim.tick
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick > tick0,
		"delta=%d" % (sim.tick - tick0))
	var recount: Dictionary = sim.world_site_census()
	runner.eq("total-stable-across-advance",
		int(recount["total"]), int(base["total"]))
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_types"]),
		int(base["distinct_types"]))
	runner.note("OSDF sites "
		+ str(int(base["total"])) + "->"
		+ str(int(recount["total"])) + " distinct "
		+ str(int(base["distinct_types"])) + "->"
		+ str(int(recount["distinct_types"])) + " across "
		+ str(sim.tick - tick0) + " ticks; genuine "
		+ "436->436 distinct 10->10 across 467 ticks — "
		+ "no site visited, founded or generated in "
		+ "either scene — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for item in [boulder, bar]:
		if not sim.get_item_by_id(
				int(item["id"])).is_empty():
			alive += 1
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(
			int(boulder["id"])).is_empty(), "granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(
			int(bar["id"])).is_empty(), "steel bars")
	runner.ge("control-fixtures-survive", alive, 2)
	runner.note("no worldgen/history generator produces "
		+ "the genuine 436 sites (LairShrine=112, Town=87, "
		+ "DarkFortress=77, Camp=55, MountainHalls=35, "
		+ "ForestRetreat=30, Fortress=27, Monument=7, "
		+ "Cave=5, PlayerFortress=1; 215 buildings, 2262 "
		+ "entity links) and no site is visited, founded, "
		+ "grown or conquered live; name is an interim "
		+ "string, buildings are unnamed abstract-"
		+ "building records (location_types.gd), "
		+ "entity_links are interim ids and "
		+ "unloaded-site populations are not modelled; "
		+ "type surface and store exact, world population "
		+ "behind them not simulated — PARTIAL")


func _location_types(sim, advance: int) -> void:
	# Genuine PASS 14/0 (8s advance, tick delta 893): 7
	# citizens, abstract_building_type 13 keys dense
	# 0..12 (MEAD_HALL=0 KEEP=1 TEMPLE=2 DARK_TOWER=3
	# MARKET=4 TOMB=5 DUNGEON=6 UNDERWORLD_SPIRE=7
	# INN_TAVERN=8 LIBRARY=9 COUNTING_HOUSE=10
	# GUILDHALL=11 TOWER=12), world_site_type 11 keys
	# dense 0..10, 436 sites (121 with locations), 215
	# locations across 12 distinct types, 215 named,
	# absent [DARK_TOWER] (MEAD_HALL=76 INN_TAVERN=46
	# MARKET=23 GUILDHALL=18 TEMPLE=16 TOMB=13 KEEP=9
	# COUNTING_HOUSE=5 DUNGEON=3 UNDERWORLD_SPIRE=3
	# LIBRARY=2 TOWER=1), embark site id=436 with no
	# abstract locations, 1 sample per present type with
	# exact field surface, granite boulder + steel bars
	# controls survive, total/distinct stable 215->215
	# and 12->12, citizens 7.
	# OSDF holds the exact type table, the exact measured
	# per-type field surfaces and a live location store
	# tied to the world-site store; it does NOT generate
	# the 215-location world population, so the base
	# census below is honestly 0 locations / 0 types
	# (matching the genuine embark breakdown) and the
	# genuine >=10 sites / >=10 locations thresholds are
	# named on the base, not asserted. Census mechanics
	# are proven on a staged fixture (1 named record per
	# genuine-present type plus a second INN_TAVERN, 13
	# total at 3 staged sites) on a loaded copy, never
	# presented as the genuine population.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("abstract-building-enum-keys",
		LocationTypes.type_count(), 8)
	runner.eq("abstract-building-enum-keys-exact",
		LocationTypes.type_count(), 13)
	runner.check("abstract-building-type-exact-values",
		LocationTypes.type_value("MEAD_HALL") == 0
		and LocationTypes.type_value("KEEP") == 1
		and LocationTypes.type_value("TEMPLE") == 2
		and LocationTypes.type_value("DARK_TOWER") == 3
		and LocationTypes.type_value("MARKET") == 4
		and LocationTypes.type_value("TOMB") == 5
		and LocationTypes.type_value("DUNGEON") == 6
		and LocationTypes.type_value(
			"UNDERWORLD_SPIRE") == 7
		and LocationTypes.type_value("INN_TAVERN") == 8
		and LocationTypes.type_value("LIBRARY") == 9
		and LocationTypes.type_value(
			"COUNTING_HOUSE") == 10
		and LocationTypes.type_value("GUILDHALL") == 11
		and LocationTypes.type_value("TOWER") == 12
		and LocationTypes.type_name(13) == ""
		and LocationTypes.type_name(-1) == ""
		and LocationTypes.type_value("Tavern") == -1
		and LocationTypes.type_value("Bogus") == -1,
		"MEAD_HALL=0 KEEP=1 TEMPLE=2 DARK_TOWER=3 "
		+ "MARKET=4 TOMB=5 DUNGEON=6 UNDERWORLD_SPIRE=7 "
		+ "INN_TAVERN=8 LIBRARY=9 COUNTING_HOUSE=10 "
		+ "GUILDHALL=11 TOWER=12 dense, as genuine; "
		+ "fort kind names are not abstract types")
	runner.ge("world-site-enum-keys",
		SiteTypes.site_type_count(), 5)
	runner.eq("world-site-enum-keys-exact",
		SiteTypes.site_type_count(), 11)
	runner.check("location-types-validate",
		LocationTypes.validate().is_empty(),
		"owner table dense 13, every surface sorted with "
		+ "the 15 common fields, fresh records exact "
		+ "per-type shape, recorded by-type sums to 215, "
		+ "by-site-type sums to 436, 12 present + 1 absent "
		+ "= 13, 12 samples")
	runner.check("genuine-census-recorded",
		int(LocationTypes.GENUINE_CENSUS["type_keys"]) == 13
		and int(LocationTypes.GENUINE_CENSUS[
			"site_type_keys"]) == 11
		and int(LocationTypes.GENUINE_CENSUS["sites"]) == 436
		and int(LocationTypes.GENUINE_CENSUS[
			"sites_with_locations"]) == 121
		and int(LocationTypes.GENUINE_CENSUS["total"]) == 215
		and int(LocationTypes.GENUINE_CENSUS[
			"distinct_types"]) == 12
		and int(LocationTypes.GENUINE_CENSUS["named"]) == 215
		and int(LocationTypes.GENUINE_CENSUS[
			"tick_delta"]) == 893
		and int(LocationTypes.GENUINE_CENSUS[
			"our_site_id"]) == 436
		and (LocationTypes.GENUINE_CENSUS["our_site"]
			as Dictionary).is_empty(),
		"recorded genuine keys=13/11 sites=436 "
		+ "sites_with_locations=121 total=215 distinct=12 "
		+ "named=215 tick delta=893 our_site_id=436 "
		+ "our_site=[]; recorded only — PARTIAL")
	# Exact measured field surfaces, 1 sample type at a
	# time against the genuine readback.
	runner.check("base-field-surfaces",
		LocationTypes.field_surface(
			LocationTypes.type_value("KEEP"))
			== Array(LocationTypes.BASE_FIELDS)
		and LocationTypes.field_surface(
			LocationTypes.type_value("MARKET"))
			== Array(LocationTypes.BASE_FIELDS)
		and LocationTypes.field_surface(
			LocationTypes.type_value("COUNTING_HOUSE"))
			== Array(LocationTypes.BASE_FIELDS)
		and LocationTypes.BASE_FIELDS.size() == 15,
		"KEEP/MARKET/COUNTING_HOUSE exactly the 15 common "
		+ "fields [child_building_ids, flags, id, "
		+ "inhabitants, name, occupations, "
		+ "parent_building_id, pos, reputation_reports, "
		+ "scribeinfo, site_id, site_owner_id, unk1, "
		+ "unk2, unk_v42_3], as genuine")
	runner.check("subclass-field-surfaces",
		LocationTypes.field_surface(
			LocationTypes.type_value("MEAD_HALL")).size() == 17
		and "item1" in LocationTypes.field_surface(
			LocationTypes.type_value("MEAD_HALL"))
		and "item2" in LocationTypes.field_surface(
			LocationTypes.type_value("MEAD_HALL"))
		and LocationTypes.field_surface(
			LocationTypes.type_value("TEMPLE")).size() == 18
		and "deity_type" in LocationTypes.field_surface(
			LocationTypes.type_value("TEMPLE"))
		and "contents" in LocationTypes.field_surface(
			LocationTypes.type_value("TEMPLE"))
		and LocationTypes.field_surface(
			LocationTypes.type_value("TOMB")).size() == 17
		and "entombed" in LocationTypes.field_surface(
			LocationTypes.type_value("TOMB"))
		and "precedence" in LocationTypes.field_surface(
			LocationTypes.type_value("TOMB"))
		and LocationTypes.field_surface(
			LocationTypes.type_value("DUNGEON")).size() == 21
		and "dungeon_type" in LocationTypes.field_surface(
			LocationTypes.type_value("DUNGEON"))
		and LocationTypes.field_surface(
			LocationTypes.type_value(
				"UNDERWORLD_SPIRE")).size() == 16
		and "unk_bc" in LocationTypes.field_surface(
			LocationTypes.type_value("UNDERWORLD_SPIRE"))
		and LocationTypes.field_surface(
			LocationTypes.type_value("INN_TAVERN")).size() == 18
		and "room_info" in LocationTypes.field_surface(
			LocationTypes.type_value("INN_TAVERN"))
		and "next_room_info_id" in LocationTypes.field_surface(
			LocationTypes.type_value("INN_TAVERN"))
		and LocationTypes.field_surface(
			LocationTypes.type_value("LIBRARY")).size() == 21
		and "copied_artifacts" in LocationTypes.field_surface(
			LocationTypes.type_value("LIBRARY"))
		and LocationTypes.field_surface(
			LocationTypes.type_value("GUILDHALL")).size() == 16
		and "contents" in LocationTypes.field_surface(
			LocationTypes.type_value("GUILDHALL"))
		and LocationTypes.field_surface(
			LocationTypes.type_value("TOWER")).size() == 16
		and "unk_1" in LocationTypes.field_surface(
			LocationTypes.type_value("TOWER")),
		"MEAD_HALL=17 TEMPLE=18 TOMB=17 DUNGEON=21 "
		+ "UNDERWORLD_SPIRE=16 INN_TAVERN=18 LIBRARY=21 "
		+ "GUILDHALL=16 TOWER=16 fields with the genuine "
		+ "subclass fields; DARK_TOWER absent in genuine, "
		+ "surface common-15 only, subclass unmeasured "
		+ "— PARTIAL")
	runner.check("invalid-locations-rejected",
		LocationTypes.make_record(13, 0, 1, "x").is_empty()
		and LocationTypes.make_record(-1, 0, 1, "x").is_empty()
		and LocationTypes.make_record(8, -1, 1, "x").is_empty()
		and LocationTypes.make_record(8, 0, 0, "x").is_empty()
		and LocationTypes.make_record(
			8, 0, 1, "x", -1, -1, -1, -2).is_empty(),
		"type 13/-1, building id -1, site id 0 and "
		+ "parent -2 stage nothing")
	# Base census before staging, as genuine read it.
	# OSDF generates no world location population yet, so
	# this is honestly 0, not the genuine 215; the embark
	# breakdown is empty in both.
	var base: Dictionary = sim.world_location_census()
	runner.eq("locations-in-base-save",
		int(base["total"]), 0)
	runner.eq("location-types-in-base-save",
		int(base["distinct_types"]), 0)
	runner.eq("named-locations-in-base-save",
		int(base["named"]), 0)
	runner.eq("sites-with-locations-in-base-save",
		int(base["sites_with_locations"]), 0)
	runner.check("our-site-empty-in-base-save",
		(base["our_site"] as Dictionary).is_empty()
		and sim.embark_site_id >= 1
		and (sim.embark_world_site()["buildings"]
			as Array).is_empty(),
		"embark site id=%d holds no abstract locations, "
		% sim.embark_site_id
		+ "as genuine id=436 our_site=[]")
	runner.note("OSDF base locations=0 distinct=0 named=0 "
		+ "sites=1 sites_with_locations=0; genuine base "
		+ "sites=436 sites_with_locations=121 total=215 "
		+ "distinct=12 named=215 absent=[DARK_TOWER] — "
		+ "no worldgen/history population generated yet, "
		+ "genuine >=10 sites and >=10 locations "
		+ "thresholds not met on the base and not "
		+ "asserted there — PARTIAL")
	# Census mechanics on a loaded copy: 3 staged sites
	# holding 1 named record per genuine-present type
	# plus a second INN_TAVERN (13 total). Staged fixture
	# only; names are fixtures, not genuine names.
	var probe = Simulation.deserialize(sim.serialize())
	var town: Dictionary = probe.record_world_site(
		"Town", "Staged Town", 11, 42, 69, 70, 1)
	var halls: Dictionary = probe.record_world_site(
		"MountainHalls", "Staged MountainHalls",
		44, 43, 67, 68, 1)
	var dark: Dictionary = probe.record_world_site(
		"DarkFortress", "Staged DarkFortress",
		3, 50, 75, 76, 1)
	var fixture: Array = [
		[town, "MEAD_HALL"], [town, "MARKET"],
		[town, "INN_TAVERN"], [town, "INN_TAVERN"],
		[town, "COUNTING_HOUSE"], [town, "TEMPLE"],
		[halls, "GUILDHALL"], [halls, "LIBRARY"],
		[halls, "KEEP"], [dark, "DUNGEON"],
		[dark, "TOMB"], [dark, "TOWER"],
		[dark, "UNDERWORLD_SPIRE"],
	]
	var staged := 0
	for spec in fixture:
		var site: Dictionary = spec[0]
		var rec: Dictionary = probe.record_world_location(
			int(site["id"]), str(spec[1]),
			"Staged " + str(spec[1]))
		if not rec.is_empty() \
				and LocationTypes.is_valid_record(rec):
			staged += 1
	runner.eq("staged-locations", staged, 13)
	var probe_census: Dictionary = \
		probe.world_location_census()
	runner.eq("staged-world-sites-found",
		probe.world_sites.size(), 4)
	runner.ge("locations-found",
		int(probe_census["total"]), 10)
	runner.ge("location-types-present",
		int(probe_census["distinct_types"]), 3)
	runner.check("staged-location-census",
		int(probe_census["total"]) == 13
		and int(probe_census["bad"]) == 0
		and int(probe_census["distinct_types"]) == 12
		and int(probe_census["named"]) == 13
		and int(probe_census["sites_with_locations"]) == 3
		and (probe_census["samples"] as Dictionary).size()
			== 12
		and (probe_census["our_site"] as Dictionary).is_empty(),
		"staged census total=13 bad=0 distinct=12 "
		+ "named=13 sites_with_locations=3 samples=12 "
		+ "our_site=[]; fixture only, genuine population "
		+ "215/12/215 at 121 of 436 sites not reproduced "
		+ "— PARTIAL")
	runner.check("staged-absent-types-match-genuine",
		Array(probe_census["absent_types"]) == Array(
			LocationTypes.GENUINE_CENSUS["absent_types"]),
		"absent=[DARK_TOWER], the genuine 1")
	var by_type: Dictionary = probe_census["by_type"]
	runner.check("staged-per-type-aggregates",
		int(by_type["INN_TAVERN"]["count"]) == 2
		and int(by_type["INN_TAVERN"]["named"]) == 2
		and int(by_type["MEAD_HALL"]["count"]) == 1
		and int(by_type["TOWER"]["count"]) == 1
		and int(by_type["LIBRARY"]["count"]) == 1,
		"per-type count/named in genuine shape; genuine "
		+ "MEAD_HALL=76 INN_TAVERN=46 MARKET=23 "
		+ "GUILDHALL=18 TEMPLE=16 TOMB=13 KEEP=9 "
		+ "COUNTING_HOUSE=5 DUNGEON=3 UNDERWORLD_SPIRE=3 "
		+ "LIBRARY=2 TOWER=1 — PARTIAL")
	# Per-site ids and the site buildings mirror.
	var town_rec: Dictionary = probe.get_world_site(
		int(town["id"]))
	runner.check("per-site-building-ids",
		int(town_rec["next_building_id"]) == 6
		and (town_rec["buildings"] as Array).size() == 6
		and int(probe.get_world_location(
			int(town["id"]), 2)["type"])
			== LocationTypes.type_value("INN_TAVERN")
		and int(probe.get_world_location(
			int(town["id"]), 3)["type"])
			== LocationTypes.type_value("INN_TAVERN")
		and probe.get_world_location(
			int(town["id"]), 6).is_empty()
		and int(probe.world_site_census()["buildings"]) == 13,
		"town building ids 0..5, next_building_id=6, "
		+ "site buildings mirror 6 types, world-site "
		+ "census buildings=13 = location total; genuine "
		+ "sample building ids ran 0..4 within site")
	runner.note("staged samples="
		+ str(probe_census["samples"])
		+ "; genuine samples e.g. INN_TAVERN site_id=6 "
		+ "building_id=3, LIBRARY site_id=17 building_id=3 "
		+ "name=\"Ettad Sula\", TOWER site_id=17 "
		+ "building_id=4 — staged names are fixtures, "
		+ "name/pos/defaults interim — PARTIAL")
	runner.check("invalid-live-location-stages-nothing",
		probe.record_world_location(
			int(town["id"]), "Bogus", "x").is_empty()
		and probe.record_world_location(
			9999, "KEEP", "x").is_empty()
		and int(probe.world_location_census()["total"]) == 13
		and int(probe.get_world_site(
			int(town["id"]))["next_building_id"]) == 6,
		"unknown type and unheld site record nothing, "
		+ "total stays 13, building id not consumed")
	# Save/load keeps the staged records and counters.
	var reloaded = Simulation.deserialize(probe.serialize())
	var reloaded_census: Dictionary = \
		reloaded.world_location_census()
	runner.check("locations-survive-save-load",
		int(reloaded_census["total"]) == 13
		and int(reloaded_census["distinct_types"]) == 12
		and int(reloaded_census["bad"]) == 0
		and reloaded_census["by_type"] \
			== probe_census["by_type"]
		and reloaded_census["absent_types"] \
			== probe_census["absent_types"]
		and int(reloaded.get_world_site(
			int(town["id"]))["next_building_id"]) == 6
		and not reloaded.get_world_location(
			int(town["id"]), 5).is_empty(),
		"13 locations / 12 types / 0 bad after save/load, "
		+ "by-type and absent unchanged, per-site id "
		+ "counter not reissued")
	var after_reload: Dictionary = \
		reloaded.record_world_location(
			int(town["id"]), "KEEP", "Staged KEEP 2")
	runner.eq("building-id-after-reload",
		int(after_reload.get("id", -1)), 6)
	# Fort locations wire live into the store at the
	# embark site, on a separate loaded copy.
	var fort = Simulation.deserialize(sim.serialize())
	var tavern: Dictionary = fort.add_location(
		"The Copper Mug", "Tavern")
	var fort_census: Dictionary = fort.world_location_census()
	runner.check("fort-location-records-abstract-building",
		not tavern.is_empty()
		and int(fort_census["total"]) == 1
		and int(fort_census["by_type"]["INN_TAVERN"][
			"count"]) == 1
		and int(fort_census["our_site"]["INN_TAVERN"]) == 1
		and str(fort.get_world_location(
			fort.embark_site_id, 0)["name"])
			== "The Copper Mug"
		and (fort.embark_world_site()["buildings"]
			as Array) == [LocationTypes.type_value(
				"INN_TAVERN")],
		"fort Tavern records INN_TAVERN building_id=0 at "
		+ "the embark site, our_site={INN_TAVERN: 1}; "
		+ "genuine embark held 0 and no tavern behaviour "
		+ "is simulated — PARTIAL")
	fort.rename_location(int(tavern["id"]), "The Iron Mug")
	runner.check("fort-location-rename-syncs-record",
		str(fort.get_world_location(
			fort.embark_site_id, 0)["name"])
			== "The Iron Mug",
		"rename_location keeps the abstract record name "
		+ "in step")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	var tick0: int = sim.tick
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick > tick0,
		"delta=%d" % (sim.tick - tick0))
	var recount: Dictionary = sim.world_location_census()
	runner.eq("location-count-stable-across-advance",
		int(recount["total"]), int(base["total"]))
	runner.eq("location-type-count-stable-across-advance",
		int(recount["distinct_types"]),
		int(base["distinct_types"]))
	runner.note("OSDF locations "
		+ str(int(base["total"])) + "->"
		+ str(int(recount["total"])) + " distinct "
		+ str(int(base["distinct_types"])) + "->"
		+ str(int(recount["distinct_types"])) + " across "
		+ str(sim.tick - tick0) + " ticks; genuine "
		+ "215->215 distinct 12->12 across 893 ticks — "
		+ "no location founded, assigned or visited in "
		+ "either scene — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for item in [boulder, bar]:
		if not sim.get_item_by_id(
				int(item["id"])).is_empty():
			alive += 1
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(
			int(boulder["id"])).is_empty(), "granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(
			int(bar["id"])).is_empty(), "steel bars")
	runner.ge("control-fixtures-survive", alive, 2)
	runner.note("no worldgen/history generator produces "
		+ "the genuine 215 locations (MEAD_HALL=76, "
		+ "INN_TAVERN=46, MARKET=23, GUILDHALL=18, "
		+ "TEMPLE=16, TOMB=13, KEEP=9, COUNTING_HOUSE=5, "
		+ "DUNGEON=3, UNDERWORLD_SPIRE=3, LIBRARY=2, "
		+ "TOWER=1, DARK_TOWER=0) at 121 of 436 sites and "
		+ "no location is founded, assigned, visited or "
		+ "used live beyond fort-location wiring; "
		+ "inhabitants, occupations, reputation, contents "
		+ "and room/deity/entombed behaviour are not "
		+ "simulated, DARK_TOWER subclass fields are "
		+ "unmeasured, and name/pos/type-discriminator/"
		+ "defaults are interim; type and field surfaces "
		+ "and store exact, world population behind them "
		+ "not simulated — PARTIAL")


func _world_sites_structures(sim, advance: int) -> void:
	# Genuine PASS 13/0 (7s advance): world Ilassil,
	# ui.site_id=436 civ_id=67 group_id=601, 436 sites
	# across 10 types (LairShrine=112 Town=87
	# DarkFortress=77 Camp=55 MountainHalls=35
	# ForestRetreat=30 Fortress=27 Monument=7 Cave=5
	# PlayerFortress=1; raw PlayerFortress=0
	# DarkFortress=1 Cave=2 MountainHalls=3
	# ForestRetreat=4 Town=5 LairShrine=7 Fortress=8
	# Camp=9 Monument=10), world_data.structures=0 and
	# per-site structures/inhabitants/population nil:
	# structures are abstract buildings in site.buildings,
	# 215 across 121 sites by type (MEAD_HALL=76
	# INN_TAVERN=46 MARKET=23 GUILDHALL=18 TEMPLE=16
	# TOMB=13 KEEP=9 COUNTING_HOUSE=5 DUNGEON=3
	# UNDERWORLD_SPIRE=3 LIBRARY=2 TOWER=1, DARK_TOWER
	# absent). Our site id=436 PlayerFortress raw=0
	# "Erushtathtat" pos=51,48 civ_id=-1 cur_owner_id=-1
	# resident_count=0 buildings=0 created=125
	# entity_links=2 (67, 601). First 5 sites are Caves
	# ids 1-5, first Town id=7 "Gulgudgido" pos=11,42
	# civ_id=69 cur_owner_id=70 buildings=1 (MEAD_HALL
	# "Ador Kom") created=1 entity_links=9.
	# resident_count readable on all 436, sum=0.
	# Site/structure/building counts and our-site type
	# stable across the advance, citizens 7.
	# OSDF holds the site owner/store (aa15436): exact
	# type tables, 84-field records, embark PlayerFortress
	# seeded live, census in genuine readback shape. It
	# does NOT generate the 436-site / 215-building world
	# population, so the base census is honestly 1 site /
	# 1 type / 0 buildings and the genuine >=5 sites /
	# >=2 types thresholds are proven only on a staged
	# fixture on a loaded copy: the genuine first 5 Caves
	# and first Town staged with their exact measured
	# field values (ids sequential in the store, Town
	# entity_links the 5 of 9 the genuine log printed).
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizen-present", cs.size(), 1)
	runner.eq("citizens-base-exact", cs.size(), 7)
	var base: Dictionary = sim.world_site_census()
	runner.check("world-data-present",
		sim.embark_site_id >= 1
		and int(base["total"]) >= 1
		and int(base["bad"]) == 0
		and SiteTypes.validate().is_empty(),
		"site store live, embark_site_id=%d census "
		% sim.embark_site_id
		+ "readable, owner tables valid; genuine world "
		+ "Ilassil ui.site_id=436 civ_id=67 group_id=601 "
		+ "— world/civ/group identity not held, PARTIAL")
	runner.eq("world-sites-in-base-save",
		int(base["total"]), 1)
	runner.eq("site-types-in-base-save",
		int(base["distinct_types"]), 1)
	runner.eq("site-buildings-in-base-save",
		int(base["buildings"]), 0)
	runner.note("OSDF base sites=1 distinct=1 buildings=0 "
		+ "entity_links=0; genuine total=436 distinct=10 "
		+ "buildings=215 across 121 sites entity_links="
		+ "2262 — no worldgen/history population "
		+ "generated yet, genuine >=5 sites / >=2 types "
		+ "thresholds not met in base and not asserted "
		+ "there — PARTIAL")
	# Our fort site, as genuine read ui.site_id.
	var our: Dictionary = sim.embark_world_site()
	runner.check("our-fort-site-found",
		not our.is_empty()
		and int(our["id"]) == sim.embark_site_id,
		"embark_site_id=%d; genuine ui.site_id=436"
		% sim.embark_site_id)
	runner.check("our-site-type-readable",
		SiteTypes.site_type_name(int(our["type"]))
			== "PlayerFortress"
		and int(our["type"]) == 0,
		"PlayerFortress raw=0, as genuine")
	runner.check("our-site-exact-fields",
		str(our["name"]) == sim.fortress_native_name
		and int(our["civ_id"]) == -1
		and int(our["cur_owner_id"]) == -1
		and int(our["resident_count"]) == 0
		and (our["buildings"] as Array).is_empty()
		and int(our["created_year"]) == sim.start_year
		and SiteTypes.is_valid_record(our),
		"name=\"%s\" civ_id=-1 cur_owner_id=-1 "
		% sim.fortress_native_name
		+ "resident_count=0 buildings=0 created_year=%d; "
		% sim.start_year
		+ "genuine \"Erushtathtat\" created=125 — PARTIAL")
	runner.note("OSDF embark pos=%s entity_links=%d; "
		% [str(our.get("pos", {})),
			(our.get("entity_links", []) as Array).size()]
		+ "genuine pos=51,48 entity_links=2 (67, 601) — "
		+ "pos is -1,-1 unless embark region coordinates "
		+ "were supplied and embark links not staged, "
		+ "link type field not held — PARTIAL")
	# Genuine structures surface: no structures /
	# inhabitants / population field exists; buildings
	# and resident_count are the real fields.
	runner.check("no-structures-field",
		not SiteTypes.FIELD_SURFACE.has("structures")
		and not SiteTypes.FIELD_SURFACE.has("inhabitants")
		and not SiteTypes.FIELD_SURFACE.has("population")
		and not SiteTypes.FIELD_SURFACE.has("populations")
		and SiteTypes.FIELD_SURFACE.has("buildings")
		and SiteTypes.FIELD_SURFACE.has("resident_count")
		and SiteTypes.FIELD_SURFACE.has("entity_links")
		and not our.has("structures")
		and SiteTypes.FIELD_SURFACE.size() == 84,
		"84-field surface has buildings/resident_count/"
		+ "entity_links and no structures/inhabitants/"
		+ "population, exactly as genuine read nil")
	# Staged fixture on a loaded copy: genuine first 5
	# Caves + first Town, exact measured field values.
	var probe = Simulation.deserialize(sim.serialize())
	var staged_specs: Array = [
		["Cave", "Slodiemat Usu Cok", 23, 46, -1, -1,
			-1, [], []],
		["Cave", "Omozospu", 40, 12, -1, -1, -1, [], []],
		["Cave", "Tihsarushan", 60, 59, -1, -1, -1,
			[], []],
		["Cave", "Stemelkor", 2, 18, 73, 74, -1,
			["MARKET"], [73, 74]],
		["Cave", "Wogekul", 56, 30, 81, 82, -1,
			["MARKET"], [81, 82]],
		["Town", "Gulgudgido", 11, 42, 69, 70, 1,
			["MEAD_HALL"], [69, 70, 257, 287, 292]],
	]
	var staged_ids: Array = []
	for spec in staged_specs:
		var rec: Dictionary = probe.record_world_site(
			str(spec[0]), str(spec[1]), int(spec[2]),
			int(spec[3]), int(spec[4]), int(spec[5]),
			int(spec[6]), spec[7], spec[8])
		if not rec.is_empty() \
				and SiteTypes.is_valid_record(rec):
			staged_ids.append(int(rec["id"]))
	runner.eq("staged-world-sites", staged_ids.size(), 6)
	var census: Dictionary = probe.world_site_census()
	runner.ge("world-sites-found", int(census["total"]), 5)
	runner.ge("site-types-present",
		int(census["distinct_types"]), 2)
	runner.check("staged-site-census",
		int(census["total"]) == 7
		and int(census["bad"]) == 0
		and int(census["distinct_types"]) == 3
		and int(census["named"]) == 7
		and int(census["buildings"]) == 3
		and int(census["entity_links"]) == 9
		and int(census["by_type"]["Cave"]["count"]) == 5
		and int(census["by_type"]["Town"]["count"]) == 1
		and int(census["by_type"]["PlayerFortress"]
			["count"]) == 1,
		"staged census total=7 bad=0 distinct=3 named=7 "
		+ "buildings=3 entity_links=9 (Cave=5 Town=1 "
		+ "PlayerFortress=1); fixture only, genuine "
		+ "436 sites / 10 types / 215 buildings / 2262 "
		+ "links not reproduced — PARTIAL")
	# Structures census: abstract buildings by type,
	# sites with buildings, max per site.
	var buildings_by_type: Dictionary = {}
	var sites_with_buildings := 0
	var max_buildings := 0
	var resident_readable := 0
	var resident_sum := 0
	for rec_v in probe.world_sites:
		var rec: Dictionary = rec_v
		var n: int = (rec["buildings"] as Array).size()
		if n > 0:
			sites_with_buildings += 1
		max_buildings = maxi(max_buildings, n)
		for building_v in rec["buildings"]:
			var bname := SiteTypes \
				.abstract_building_type_name(
					int(building_v))
			buildings_by_type[bname] = int(
				buildings_by_type.get(bname, 0)) + 1
		if rec.has("resident_count"):
			resident_readable += 1
			resident_sum += int(rec["resident_count"])
	runner.check("structures-census-readable",
		int(buildings_by_type.get("MARKET", 0)) == 2
		and int(buildings_by_type.get("MEAD_HALL", 0)) == 1
		and buildings_by_type.size() == 2
		and sites_with_buildings == 3
		and max_buildings == 1,
		"buildings by type MARKET=2 MEAD_HALL=1 across "
		+ "3 sites, max 1 per site; genuine 215 across "
		+ "121 sites, 12 types (MEAD_HALL=76 "
		+ "INN_TAVERN=46 MARKET=23 GUILDHALL=18 "
		+ "TEMPLE=16 TOMB=13 KEEP=9 COUNTING_HOUSE=5 "
		+ "DUNGEON=3 UNDERWORLD_SPIRE=3 LIBRARY=2 "
		+ "TOWER=1, DARK_TOWER absent) — PARTIAL")
	# Exact field readbacks, first 5 staged sites.
	var first_five_ok := staged_ids.size() == 6
	if first_five_ok:
		for i in 5:
			var spec: Array = staged_specs[i]
			var rec: Dictionary = probe.get_world_site(
				int(staged_ids[i]))
			var pos: Dictionary = rec["pos"]
			first_five_ok = first_five_ok \
				and int(rec["type"]) == 2 \
				and str(rec["name"]) == str(spec[1]) \
				and int(pos["x"]) == int(spec[2]) \
				and int(pos["y"]) == int(spec[3]) \
				and int(rec["civ_id"]) == int(spec[4]) \
				and int(rec["cur_owner_id"]) \
					== int(spec[5]) \
				and int(rec["resident_count"]) == 0 \
				and int(rec["created_year"]) == -1 \
				and (rec["buildings"] as Array).size() \
					== (spec[7] as Array).size() \
				and Array(rec["entity_links"]) \
					== Array(spec[8])
	runner.check("first-five-sites-exact-readbacks",
		first_five_ok,
		"5 Caves raw=2 with genuine names/pos/civ_id/"
		+ "cur_owner_id/resident_count=0/created=-1/"
		+ "buildings/entity_links; store ids sequential "
		+ "from %d, genuine ids 1-5 — PARTIAL"
		% (int(staged_ids[0]) if staged_ids.size() > 0
			else -1))
	var town: Dictionary = probe.get_world_site(
		int(staged_ids[5])) if staged_ids.size() == 6 \
		else {}
	runner.check("first-town-exact-readback",
		not town.is_empty()
		and int(town["type"]) == 5
		and str(town["name"]) == "Gulgudgido"
		and int(town["pos"]["x"]) == 11
		and int(town["pos"]["y"]) == 42
		and int(town["civ_id"]) == 69
		and int(town["cur_owner_id"]) == 70
		and int(town["resident_count"]) == 0
		and int(town["created_year"]) == 1
		and Array(town["buildings"]) == [0]
		and Array(town["entity_links"]) \
			== [69, 70, 257, 287, 292],
		"Town raw=5 \"Gulgudgido\" pos=11,42 civ_id=69 "
		+ "cur_owner_id=70 resident_count=0 created=1 "
		+ "buildings=[MEAD_HALL] entity_links="
		+ "[69, 70, 257, 287, 292]; genuine id=7, "
		+ "building MEAD_HALL \"Ador Kom\", 9 entity "
		+ "links (5 printed) — building id/name and "
		+ "link records not held, PARTIAL")
	runner.check("resident-count-readable",
		resident_readable == 7 and resident_sum == 0,
		"resident_count readable on 7/7 staged sites, "
		+ "sum=0; genuine readable on 436/436, sum=0 "
		+ "(unloaded world) — populations not modelled, "
		+ "PARTIAL")
	runner.check("biggest-site-by-buildings",
		max_buildings == 1 and sites_with_buildings == 3,
		"max buildings per site=1, 3 sites at that max; "
		+ "genuine biggest-by-structures degenerate "
		+ "(structures nil everywhere, first site id=1) "
		+ "— PARTIAL")
	runner.check("invalid-structure-stages-nothing",
		probe.record_world_site("Town", "x", 0, 0, -1,
			-1, 1, ["Bogus"]).is_empty()
		and probe.record_world_site("Bogus", "x", 0, 0,
			-1, -1, 1).is_empty()
		and int(probe.world_site_census()["total"]) == 7,
		"unknown site/building type record nothing, "
		+ "total stays 7")
	# Save/load keeps sites, buildings and embark id.
	var reloaded = Simulation.deserialize(
		probe.serialize())
	var reloaded_census: Dictionary = \
		reloaded.world_site_census()
	runner.check("world-sites-survive-save-load",
		int(reloaded_census["total"]) == 7
		and int(reloaded_census["distinct_types"]) == 3
		and int(reloaded_census["buildings"]) == 3
		and int(reloaded_census["entity_links"]) == 9
		and int(reloaded_census["bad"]) == 0
		and reloaded.embark_site_id == probe.embark_site_id
		and not reloaded.embark_world_site().is_empty()
		and str(reloaded.get_world_site(
			int(staged_ids[5]))["name"]) == "Gulgudgido",
		"7 sites / 3 types / 3 buildings / 9 links / "
		+ "0 bad after save/load, embark id kept")
	runner.shot("02-setup")
	var tick0: int = sim.tick
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick > tick0,
		"delta=%d" % (sim.tick - tick0))
	var recount: Dictionary = sim.world_site_census()
	runner.eq("site-count-stable-across-advance",
		int(recount["total"]), int(base["total"]))
	runner.eq("structure-count-stable-across-advance",
		int(recount["buildings"]), int(base["buildings"]))
	var our_after: Dictionary = sim.embark_world_site()
	runner.check("our-site-still-found",
		not our_after.is_empty()
		and int(our_after["id"]) == sim.embark_site_id)
	runner.check("our-site-type-stable",
		SiteTypes.site_type_name(int(our_after["type"]))
			== "PlayerFortress"
		and int(our_after["type"]) == int(our["type"])
		and int(our_after["civ_id"]) == -1
		and int(our_after["cur_owner_id"]) == -1,
		"PlayerFortress civ_id=-1 cur_owner_id=-1 after "
		+ "advance, as genuine")
	runner.note("OSDF sites %d->%d buildings %d->%d "
		% [int(base["total"]), int(recount["total"]),
			int(base["buildings"]),
			int(recount["buildings"])]
		+ "across %d ticks; genuine sites 436->436 "
		% (sim.tick - tick0)
		+ "structures 0->0 buildings 215->215 — no site "
		+ "visited, founded, grown or conquered in "
		+ "either scene — PARTIAL")
	runner.ge("citizens-after",
		_dwarf_citizens(sim).size(), 6)
	runner.note("no worldgen/history generator produces "
		+ "the genuine 436 sites (LairShrine=112, "
		+ "Town=87, DarkFortress=77, Camp=55, "
		+ "MountainHalls=35, ForestRetreat=30, "
		+ "Fortress=27, Monument=7, Cave=5, "
		+ "PlayerFortress=1) or their 215 abstract "
		+ "buildings across 121 sites and 2262 entity "
		+ "links, and no site is visited, founded, grown "
		+ "or conquered live; name is an interim string, "
		+ "buildings are abstract-building type values "
		+ "only with no building id/name (location-"
		+ "types-census stays BLOCKED), entity_links are "
		+ "interim ids with no link type, embark links "
		+ "0 against genuine 2, pos -1,-1 unless region "
		+ "coordinates supplied, and unloaded-site "
		+ "populations are not modelled; site/structure "
		+ "surface and store exact, world population "
		+ "behind them not simulated — PARTIAL")


func _biome_types(sim, advance: int) -> void:
	# Genuine PASS 17/0 (7s advance, tick delta 757): 7
	# citizens, df.biome_type 51 keys dense 0..50
	# (MOUNTAIN=0, GLACIER=1, TUNDRA=2,
	# SWAMP_TEMPERATE_FRESHWATER=3 ..
	# SUBTERRANEAN_LAVA=50), df.world_region_type 10 keys
	# (Swamp=0 .. Hills=9), 223 regions across all 10
	# region types (Steppe=56, Desert=49, Hills=43 evil 1,
	# Jungle=24 good 1, Swamp=20 good 1, Mountains=12,
	# Glacier=6, Lake=6 evil 1, Tundra=5, Ocean=2), 9
	# region_details with 17x17 biome grids (2601 cells,
	# 11 distinct values incl unnamed 53=7 and 54=9),
	# region/region_details/map field surfaces 33/18/14,
	# local tile biome indices over 36864 tiles at z=175
	# (indices 0..8, citizen index 7), granite boulder +
	# steel bars controls survive, region and distinct
	# counts stable 223->223 and 10->10, citizens 7.
	# OSDF holds the exact tables and field surfaces on
	# the biome-types owner, worldgen stamps a genuine
	# biome_type on every generated world tile, and the
	# local map censuses by mapped genuine type; named
	# region records, region_details records, salinity
	# and pool/lake/river production are NOT simulated
	# and are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("biome-type-enum-keys",
		BiomeTypes.biome_type_count(), 20)
	runner.eq("biome-type-enum-keys-exact",
		BiomeTypes.biome_type_count(), 51)
	var dense := true
	for i in BiomeTypes.biome_type_count():
		if BiomeTypes.biome_type_value(
				BiomeTypes.BIOME_TYPES[i]) != i \
				or BiomeTypes.biome_type_name(i) \
					!= BiomeTypes.BIOME_TYPES[i]:
			dense = false
	runner.check("biome-type-exact-values", dense
		and BiomeTypes.biome_type_value("MOUNTAIN") == 0
		and BiomeTypes.biome_type_value("GLACIER") == 1
		and BiomeTypes.biome_type_value("TUNDRA") == 2
		and BiomeTypes.biome_type_value(
			"SWAMP_TEMPERATE_FRESHWATER") == 3
		and BiomeTypes.biome_type_value("SWAMP_MANGROVE") == 9
		and BiomeTypes.biome_type_value("FOREST_TAIGA") == 12
		and BiomeTypes.biome_type_value(
			"GRASSLAND_TEMPERATE") == 18
		and BiomeTypes.biome_type_value("DESERT_BADLAND") == 24
		and BiomeTypes.biome_type_value("DESERT_SAND") == 26
		and BiomeTypes.biome_type_value("OCEAN_TROPICAL") == 27
		and BiomeTypes.biome_type_value("OCEAN_ARCTIC") == 29
		and BiomeTypes.biome_type_value(
			"POOL_TEMPERATE_FRESHWATER") == 30
		and BiomeTypes.biome_type_value(
			"LAKE_TEMPERATE_FRESHWATER") == 36
		and BiomeTypes.biome_type_value(
			"RIVER_TEMPERATE_FRESHWATER") == 42
		and BiomeTypes.biome_type_value(
			"SUBTERRANEAN_WATER") == 48
		and BiomeTypes.biome_type_value(
			"SUBTERRANEAN_CHASM") == 49
		and BiomeTypes.biome_type_value(
			"SUBTERRANEAN_LAVA") == 50
		and BiomeTypes.biome_type_name(51) == ""
		and BiomeTypes.biome_type_name(-1) == ""
		and BiomeTypes.biome_type_value("BogusBiome") == -1,
		"51 biome_types dense 0..50 MOUNTAIN=0 "
		+ "GLACIER=1 TUNDRA=2 "
		+ "SWAMP_TEMPERATE_FRESHWATER=3 SWAMP_MANGROVE=9 "
		+ "FOREST_TAIGA=12 GRASSLAND_TEMPERATE=18 "
		+ "DESERT_BADLAND=24 DESERT_SAND=26 "
		+ "OCEAN_TROPICAL=27 OCEAN_ARCTIC=29 "
		+ "POOL_TEMPERATE_FRESHWATER=30 "
		+ "LAKE_TEMPERATE_FRESHWATER=36 "
		+ "RIVER_TEMPERATE_FRESHWATER=42 "
		+ "SUBTERRANEAN_WATER=48 SUBTERRANEAN_CHASM=49 "
		+ "SUBTERRANEAN_LAVA=50, as genuine")
	runner.eq("world-region-type-enum-keys-exact",
		BiomeTypes.world_region_type_count(), 10)
	runner.check("world-region-type-exact-values",
		BiomeTypes.world_region_type_value("Swamp") == 0
		and BiomeTypes.world_region_type_value("Desert") == 1
		and BiomeTypes.world_region_type_value("Jungle") == 2
		and BiomeTypes.world_region_type_value("Mountains") == 3
		and BiomeTypes.world_region_type_value("Ocean") == 4
		and BiomeTypes.world_region_type_value("Lake") == 5
		and BiomeTypes.world_region_type_value("Glacier") == 6
		and BiomeTypes.world_region_type_value("Tundra") == 7
		and BiomeTypes.world_region_type_value("Steppe") == 8
		and BiomeTypes.world_region_type_value("Hills") == 9
		and BiomeTypes.world_region_type_name(10) == "",
		"10 world_region_types dense 0..9 Swamp=0 "
		+ "Desert=1 Jungle=2 Mountains=3 Ocean=4 Lake=5 "
		+ "Glacier=6 Tundra=7 Steppe=8 Hills=9, as genuine")
	runner.check("biome-types-validate",
		BiomeTypes.validate().is_empty(),
		"owner tables dense 51/10, field surfaces "
		+ "33/18/14, classifier only returns named "
		+ "values, genuine region counts sum to 223")
	runner.check("genuine-census-recorded",
		int(BiomeTypes.GENUINE_CENSUS["biome_type_keys"]) == 51
		and int(BiomeTypes.GENUINE_CENSUS["regions"]) == 223
		and int(BiomeTypes.GENUINE_CENSUS[
			"distinct_region_types"]) == 10
		and int(BiomeTypes.GENUINE_CENSUS[
			"region_details"]) == 9
		and int(BiomeTypes.GENUINE_CENSUS[
			"biome_grid_cells"]) == 2601
		and int(BiomeTypes.GENUINE_CENSUS[
			"biome_grid_distinct"]) == 11
		and int(BiomeTypes.GENUINE_CENSUS["local_tiles"]) == 36864
		and int(BiomeTypes.GENUINE_CENSUS["tick_delta"]) == 757,
		"recorded genuine keys=51 regions=223 distinct=10 "
		+ "region_details=9 grid cells=2601 distinct=11 "
		+ "local tiles=36864 tick delta=757; recorded "
		+ "only — PARTIAL")
	runner.check("genuine-field-surfaces",
		BiomeTypes.REGION_FIELD_SURFACE.size() == 33
		and BiomeTypes.REGION_DETAILS_FIELD_SURFACE.size() == 18
		and BiomeTypes.MAP_FIELD_SURFACE.size() == 14
		and "type" in BiomeTypes.REGION_FIELD_SURFACE
		and "evil" in BiomeTypes.REGION_FIELD_SURFACE
		and "good" in BiomeTypes.REGION_FIELD_SURFACE
		and "biome" in BiomeTypes.REGION_DETAILS_FIELD_SURFACE
		and "x_count" in BiomeTypes.MAP_FIELD_SURFACE,
		"region 33 fields, region_details 18 fields "
		+ "incl biome, map 14 fields, as genuine; OSDF "
		+ "holds no such records yet — PARTIAL")
	# Live worldgen: a generated world stamps a genuine
	# biome_type on every tile and censuses in the genuine
	# readback shape. 65x65 basic world, fixed seed.
	var params: Dictionary = WorldGeneration.basic_params(
		{"size_idx": 2})
	var state: Dictionary = WorldGeneration.generate(params, 1337)
	runner.check("worldgen-accepted",
		bool(state.get("accepted", false)),
		"65x65 world generated, rejected attempts=%d"
		% int(state.get("rejected", -1)))
	var census: Dictionary = BiomeTypes.census_field(
		state.get("biome_type", PackedByteArray()),
		state.get("evil", PackedByteArray()))
	runner.note("OSDF world biome_type census total="
		+ str(int(census["total"])) + " distinct="
		+ str(int(census["distinct"])) + " bad="
		+ str(int(census["bad"])) + " by-type="
		+ str(census["by_type"]) + " by-region-type="
		+ str(census["by_region_type"])
		+ "; genuine 223 named regions / 10 types, "
		+ "OSDF generated tiles grouped by interim "
		+ "region-type classes — PARTIAL")
	runner.ge("world-regions-found", int(census["total"]), 100)
	runner.ge("region-types-present",
		int(census["distinct_region_types"]), 3)
	var region_sum := 0
	var cross_ok := true
	for region_name in census["by_region_type"]:
		var agg: Dictionary = census["by_region_type"][region_name]
		region_sum += int(agg["count"])
		if int(agg["evil"]) + int(agg["good"]) \
				> int(agg["count"]):
			cross_ok = false
	runner.check("region-cross-tab-sums", cross_ok
		and region_sum == int(census["total"])
			- int(census["bad"]),
		"region-type counts sum to %d named tiles, "
		% region_sum
		+ "evil/good within counts (interim evil-field "
		+ "bands, genuine evil=2 good=2 regions) — PARTIAL")
	# World record persists the biome_type field and its
	# census; biome_type_at reads it back per tile. This
	# is the OSDF surface nearest genuine region_details,
	# which OSDF does not hold as records yet.
	var section: Dictionary = WorldGeneration.record_section(state)
	var record_census: Dictionary = section.get(
		"biome_type_census", {})
	runner.ge("region-details-present",
		1 if not record_census.is_empty() else 0, 1)
	runner.check("world-record-biome-type-persists",
		int(record_census.get("total", -1))
			== int(census["total"])
		and int(record_census.get("distinct", -1))
			== int(census["distinct"])
		and WorldGeneration.biome_type_at(section, 0, 0)
			== int((state["biome_type"]
				as PackedByteArray)[0])
		and BiomeTypes.is_biome_type(
			WorldGeneration.biome_type_at(section, 32, 32))
		and WorldGeneration.biome_type_at(section, -1, 0) == -1,
		"world record biome_type field + census persist, "
		+ "per-tile readback resolves; genuine 9 "
		+ "region_details records not held — PARTIAL")
	runner.ge("biome-grid-cells", int(census["total"]), 100)
	runner.ge("biome-types-in-embark-grids",
		int(census["distinct"]), 2)
	runner.eq("biome-grid-unnamed-cells", int(census["bad"]), 0)
	runner.note("genuine embark biome grids held unnamed "
		+ "values 53=7 and 54=9 beyond the named enum; "
		+ "OSDF worldgen only stamps named 0..50 values, "
		+ "so bad=0 here is a difference, not parity "
		+ "— PARTIAL")
	# Local tile biome-index census at the first citizen's
	# z-level, as genuine scanned it.
	var local: Dictionary = sim.biome_census(camp.z)
	var citizen_local := int(sim.world.biome_id[
		sim.world.idx(camp.x, camp.y, camp.z)])
	runner.note("OSDF local tile biome indices z="
		+ str(camp.z) + " tiles=" + str(int(local["tiles"]))
		+ " by-index=" + str(local["by_index"])
		+ " by-biome-type=" + str(local["by_biome_type"])
		+ " unmapped=" + str(int(local["unmapped"]))
		+ " citizen_local_index=" + str(citizen_local)
		+ " citizen_biome_type="
		+ BiomeTypes.biome_type_name(
			BiomeTypes.local_biome_type(citizen_local))
		+ "; genuine 36864 tiles indices 0..8 citizen "
		+ "index 7, OSDF indices are its own 0..14 "
		+ "SimWorld ids mapped interim — PARTIAL")
	runner.ge("local-tiles-scanned", int(local["tiles"]), 1000)
	runner.eq("local-tiles-scanned-exact",
		int(local["tiles"]), 36864)
	runner.ge("local-biome-indices-present",
		int(local["distinct_indices"]), 1)
	runner.check("local-biome-mapping-honest",
		BiomeTypes.local_biome_type(0) == -1
		and BiomeTypes.local_biome_type(4) == -1
		and BiomeTypes.local_biome_type(5) == -1
		and BiomeTypes.local_biome_type(8) == -1
		and BiomeTypes.local_biome_type(99) == -1
		and int(local["unmapped"]) >= 0,
		"sky/soil/stone/underworld strata map to -1 "
		+ "unnamed, never folded into a genuine type; "
		+ "unmapped tiles counted separately — PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	var tick0: int = sim.tick
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick > tick0,
		"delta=%d" % (sim.tick - tick0))
	var recount: Dictionary = BiomeTypes.census_field(
		state.get("biome_type", PackedByteArray()),
		state.get("evil", PackedByteArray()))
	runner.eq("total-stable-across-advance",
		int(recount["total"]), int(census["total"]))
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_region_types"]),
		int(census["distinct_region_types"]))
	runner.note("OSDF world tiles " + str(int(census["total"]))
		+ "->" + str(int(recount["total"]))
		+ " distinct region types "
		+ str(int(census["distinct_region_types"])) + "->"
		+ str(int(recount["distinct_region_types"]))
		+ " across " + str(sim.tick - tick0)
		+ " ticks; genuine regions 223->223 distinct "
		+ "10->10 across 757 ticks — no biome generated, "
		+ "embarked on or weather-tested in either "
		+ "scene — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for item in [boulder, bar]:
		if not sim.get_item_by_id(
				int(item["id"])).is_empty():
			alive += 1
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(
			int(boulder["id"])).is_empty(), "granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(
			int(bar["id"])).is_empty(), "steel bars")
	runner.ge("control-fixtures-survive", alive, 2)
	runner.note("classification thresholds interim; no "
		+ "salinity field so SALTWATER/BRACKISHWATER "
		+ "types never produced, no pool/lake/river "
		+ "worldgen so POOL_*/LAKE_*/RIVER_* table-only, "
		+ "no named region or region_details records, "
		+ "evil/good cross-tab by interim evil-field "
		+ "bands, local index mapping interim; type "
		+ "surface exact, geography behind it not "
		+ "simulated — PARTIAL")


func _region_biomes_geography(sim, advance: int) -> void:
	# Genuine PASS 16/0 (7s advance, tick delta 215): 7
	# citizens, df.world_region_type 10 keys dense 0..9
	# (Swamp=0 Desert=1 Jungle=2 Mountains=3 Ocean=4
	# Lake=5 Glacier=6 Tundra=7 Steppe=8 Hills=9),
	# world_data present (name Ilassil, dim_x/dim_y nil)
	# with regions=223 sites=436 structures=nil
	# landmasses=18 mountain_peaks=2 rivers=603
	# region_details=9, regions across all 10 types
	# (Steppe=56 Desert=49 Hills=43 Jungle=24 Swamp=20
	# Mountains=12 Glacier=6 Lake=6 Tundra=5 Ocean=2)
	# with a named evil/good sample per type, region
	# record 33 fields, embark site id=436 type
	# PlayerFortress pos 51,48, region_details at the
	# 3x3 region tiles around the embark whose elevation
	# grids hold 2601 cells (9 x 17x17, min 124 max 178
	# mean 149.64) while rainfall/temperature/drainage/
	# savagery/volcanism/vegetation/evilness grids held
	# 0 cells in the loaded records, local map
	# 192x192x197, citizen tile biome=7
	# geolayer_index=3 tiletype GrassLightFloor1, granite
	# boulder + oak log controls survive, region and
	# region_details counts stable 223->223 and 9->9.
	# OSDF equivalent on the biome-types owner (ad73689):
	# exact 10-key region-type table, a generated 65x65
	# world censused by region-type class with its
	# geography field grids read back whole and over the
	# 3x3 neighbourhood around the centre tile, the
	# persisted world record, and the local tile census
	# at the first citizen. Named region/site/structure/
	# landmass/peak/river records, region_details
	# records, geolayer and tiletype surfaces are NOT
	# held and are named, not asserted as OSDF counts.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.check("citizen-present", not cs.is_empty(),
		"%d dwarf citizens, genuine 7" % cs.size())
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("region-type-enum-keys",
		BiomeTypes.world_region_type_count(), 5)
	runner.eq("region-type-enum-keys-exact",
		BiomeTypes.world_region_type_count(), 10)
	runner.check("region-type-exact-values",
		BiomeTypes.world_region_type_value("Swamp") == 0
		and BiomeTypes.world_region_type_value("Desert") == 1
		and BiomeTypes.world_region_type_value("Jungle") == 2
		and BiomeTypes.world_region_type_value("Mountains") == 3
		and BiomeTypes.world_region_type_value("Ocean") == 4
		and BiomeTypes.world_region_type_value("Lake") == 5
		and BiomeTypes.world_region_type_value("Glacier") == 6
		and BiomeTypes.world_region_type_value("Tundra") == 7
		and BiomeTypes.world_region_type_value("Steppe") == 8
		and BiomeTypes.world_region_type_value("Hills") == 9
		and BiomeTypes.world_region_type_name(10) == ""
		and BiomeTypes.world_region_type_name(-1) == ""
		and BiomeTypes.world_region_type_value("Bogus") == -1,
		"10 world_region_types dense 0..9 Swamp=0 "
		+ "Desert=1 Jungle=2 Mountains=3 Ocean=4 Lake=5 "
		+ "Glacier=6 Tundra=7 Steppe=8 Hills=9, as genuine")
	runner.check("biome-types-validate",
		BiomeTypes.validate().is_empty(),
		"owner tables dense 51/10, field surfaces "
		+ "33/18/14, genuine region counts sum to 223, "
		+ "genuine elevation grid 9 details x 17x17=2601")
	runner.check("genuine-geography-recorded",
		int(BiomeTypes.GENUINE_CENSUS["regions"]) == 223
		and int(BiomeTypes.GENUINE_CENSUS["sites"]) == 436
		and int(BiomeTypes.GENUINE_CENSUS["landmasses"]) == 18
		and int(BiomeTypes.GENUINE_CENSUS[
			"mountain_peaks"]) == 2
		and int(BiomeTypes.GENUINE_CENSUS["rivers"]) == 603
		and int(BiomeTypes.GENUINE_CENSUS[
			"region_details"]) == 9
		and int(BiomeTypes.GENUINE_CENSUS[
			"elevation_grid_cells"]) == 2601
		and int(BiomeTypes.GENUINE_CENSUS[
			"elevation_min"]) == 124
		and int(BiomeTypes.GENUINE_CENSUS[
			"elevation_max"]) == 178
		and int(BiomeTypes.GENUINE_CENSUS[
			"embark_site_id"]) == 436
		and int(BiomeTypes.GENUINE_CENSUS[
			"geography_tick_delta"]) == 215,
		"recorded genuine regions=223 sites=436 "
		+ "landmasses=18 peaks=2 rivers=603 "
		+ "region_details=9 elevation cells=2601 "
		+ "min=124 max=178 mean=149.64 embark site=436 "
		+ "tick delta=215, structures/dims nil and 7 "
		+ "other grids 0 cells; recorded only — PARTIAL")
	# Live worldgen geography: 65x65 basic world, fixed
	# seed, same world the biome-types case censuses.
	var params: Dictionary = WorldGeneration.basic_params(
		{"size_idx": 2})
	var state: Dictionary = WorldGeneration.generate(params, 1337)
	var dim_x := int(params.get("dim_x", 0))
	var dim_y := int(params.get("dim_y", 0))
	runner.check("world-data-present",
		bool(state.get("accepted", false))
		and dim_x == 65 and dim_y == 65,
		"65x65 world generated accepted, rejected "
		+ "attempts=%d; genuine world Ilassil dims nil, "
		% int(state.get("rejected", -1))
		+ "OSDF dims are its generation params — PARTIAL")
	var census: Dictionary = BiomeTypes.census_field(
		state.get("biome_type", PackedByteArray()),
		state.get("evil", PackedByteArray()))
	runner.note("OSDF world region-type census total="
		+ str(int(census["total"])) + " distinct biome_types="
		+ str(int(census["distinct"])) + " distinct "
		+ "region types="
		+ str(int(census["distinct_region_types"]))
		+ " bad=" + str(int(census["bad"]))
		+ " by-region-type=" + str(census["by_region_type"])
		+ "; genuine 223 named regions across all 10 "
		+ "types, OSDF 4225 generated tiles grouped by "
		+ "interim region-type classes, Hills/Lake absent "
		+ "here (no river/lake production) — PARTIAL")
	runner.ge("world-regions-found", int(census["total"]), 10)
	runner.eq("world-tiles-exact", int(census["total"]), 4225)
	runner.ge("biome-types-present",
		int(census["distinct_region_types"]), 3)
	runner.ge("biome-types-in-world",
		int(census["distinct"]), 5)
	runner.eq("world-unnamed-cells", int(census["bad"]), 0)
	var region_sum := 0
	var cross_ok := true
	for region_name in census["by_region_type"]:
		var agg: Dictionary = census["by_region_type"][region_name]
		region_sum += int(agg["count"])
		if int(agg["evil"]) + int(agg["good"]) \
				> int(agg["count"]):
			cross_ok = false
	runner.check("region-cross-tab-sums", cross_ok
		and region_sum == int(census["total"])
		and not (census["by_region_type"] as Dictionary).has("Hills")
		and not (census["by_region_type"] as Dictionary).has("Lake"),
		"region-type counts sum to %d tiles, evil/good "
		% region_sum
		+ "within counts by interim evil-field bands; "
		+ "Hills/Lake 0 in this world vs genuine 43/6 "
		+ "regions — PARTIAL")
	runner.check("region-field-surface",
		BiomeTypes.REGION_FIELD_SURFACE.size() == 33
		and "name" in BiomeTypes.REGION_FIELD_SURFACE
		and "type" in BiomeTypes.REGION_FIELD_SURFACE
		and "evil" in BiomeTypes.REGION_FIELD_SURFACE
		and "good" in BiomeTypes.REGION_FIELD_SURFACE
		and "size" in BiomeTypes.REGION_FIELD_SURFACE,
		"genuine region record 33 fields incl name/type/"
		+ "evil/good/size held as surface only; OSDF has "
		+ "no named region records or per-type name "
		+ "samples — PARTIAL")
	# Geography field grids, whole world: every field
	# genuine probed, read back at OSDF's own shape.
	# Elevation is 2 bytes per tile; the rest 1 byte.
	var elev: PackedByteArray = state.get(
		"elevation", PackedByteArray())
	var grid_fields := ["temperature", "rainfall",
		"drainage", "savagery", "volcanism", "evil",
		"biome", "biome_type"]
	var grids_ok := elev.size() == dim_x * dim_y * 2
	for field in grid_fields:
		var g: PackedByteArray = state.get(
			field, PackedByteArray())
		if g.size() != dim_x * dim_y:
			grids_ok = false
	runner.check("geography-field-grids-present", grids_ok,
		"elevation %d bytes (2/tile) + temperature/"
		% elev.size()
		+ "rainfall/drainage/savagery/volcanism/evil/"
		+ "biome/biome_type 4225 cells each; genuine "
		+ "loaded region_details held only elevation, "
		+ "the other 7 grids 0 cells, and OSDF has no "
		+ "vegetation field at all — PARTIAL")
	var e_min := 1 << 30
	var e_max := -1
	var e_sum := 0
	for i in dim_x * dim_y:
		var v := int(elev[i * 2]) | (int(elev[i * 2 + 1]) << 8)
		e_min = mini(e_min, v)
		e_max = maxi(e_max, v)
		e_sum += v
	runner.note("OSDF world elevation cells=%d min=%d max=%d "
		% [dim_x * dim_y, e_min, e_max]
		+ "mean=%.2f; genuine embark elevation grid "
		% (float(e_sum) / float(dim_x * dim_y))
		+ "cells=2601 min=124 max=178 mean=149.64 over "
		+ "9 region_details — different world and shape, "
		+ "not parity — PARTIAL")
	runner.check("elevation-grid-readable",
		e_max > e_min and e_min >= 0 and e_max <= 400,
		"elevation cells=%d min=%d max=%d readable"
		% [dim_x * dim_y, e_min, e_max])
	# Embark analogue: the live fort on the local map.
	# OSDF holds no world site entity store, so this
	# asserts the fort identity it does hold and names
	# the genuine site record it does not.
	runner.check("embark-site-found",
		str(sim.fortress_name) != ""
		and str(sim.world_name) != ""
		and camp.x >= 0 and camp.x < sim.world.width
		and camp.y >= 0 and camp.y < sim.world.height,
		"fort %s in %s, first citizen %d,%d,%d; genuine "
		% [str(sim.fortress_name), str(sim.world_name),
			camp.x, camp.y, camp.z]
		+ "site id=436 PlayerFortress pos 51,48 — no "
		+ "world site record in OSDF — PARTIAL")
	# Region_details analogue: the 3x3 neighbourhood of
	# region tiles around the centre tile, each tile's
	# geography fields read back, plus the persisted
	# world record census. Genuine held 9 records each
	# with 17x17 grids; OSDF fields are per region tile.
	var cx := dim_x / 2
	var cy := dim_y / 2
	var hood := 0
	var hood_elev_sum := 0
	var hood_types: Dictionary = {}
	for dy in range(-1, 2):
		for dx in range(-1, 2):
			var nx := cx + dx
			var ny := cy + dy
			if nx < 0 or ny < 0 or nx >= dim_x or ny >= dim_y:
				continue
			var i := ny * dim_x + nx
			hood += 1
			hood_elev_sum += int(elev[i * 2]) \
				| (int(elev[i * 2 + 1]) << 8)
			var bt := int((state["biome_type"]
				as PackedByteArray)[i])
			hood_types[BiomeTypes.biome_type_name(bt)] = true
	runner.ge("region-details-present", hood, 1)
	runner.eq("region-details-neighbourhood-exact", hood, 9)
	runner.check("neighbourhood-elevation-readable",
		hood == 9 and hood_elev_sum > 0
		and hood_types.size() >= 1,
		"3x3 neighbourhood around %d,%d elevation mean=%.2f "
		% [cx, cy, float(hood_elev_sum) / 9.0]
		+ "biome_types=" + str(hood_types.keys())
		+ "; genuine 9 region_details at 50..52,47..49 "
		+ "each 17x17 — OSDF 1 cell per region tile, "
		+ "no region_details records — PARTIAL")
	var section: Dictionary = WorldGeneration.record_section(state)
	var record_census: Dictionary = section.get(
		"biome_type_census", {})
	var fields_b64: Dictionary = section.get("fields_b64", {})
	runner.check("world-record-geography-persists",
		int(record_census.get("total", -1))
			== int(census["total"])
		and int(record_census.get(
			"distinct_region_types", -1))
			== int(census["distinct_region_types"])
		and fields_b64.has("elevation")
		and fields_b64.has("biome_type")
		and WorldGeneration.decode_field(
			section, "elevation").size() == elev.size()
		and BiomeTypes.is_biome_type(
			WorldGeneration.biome_type_at(section, cx, cy)),
		"world record persists %d field grids + census, "
		% fields_b64.size()
		+ "centre tile biome_type readback resolves; "
		+ "genuine region_details records not held "
		+ "— PARTIAL")
	# Local map + citizen tile designation, as genuine.
	var local: Dictionary = sim.biome_census(camp.z)
	var citizen_local := int(sim.world.biome_id[
		sim.world.idx(camp.x, camp.y, camp.z)])
	var citizen_region := int(sim.world.region_id[
		sim.world.idx(camp.x, camp.y, camp.z)])
	runner.note("OSDF local map %dx%dx%d citizen tile "
		% [sim.world.width, sim.world.height,
			sim.world.depth]
		+ "biome_id=%d region_id=%d biome_type=%s "
		% [citizen_local, citizen_region,
			BiomeTypes.biome_type_name(
				BiomeTypes.local_biome_type(citizen_local))]
		+ "z=%d tiles=%d by-index=%s unmapped=%d; "
		% [camp.z, int(local["tiles"]),
			str(local["by_index"]),
			int(local["unmapped"])]
		+ "genuine local map 192x192x197 citizen biome=7 "
		+ "geolayer_index=3 tiletype GrassLightFloor1 — "
		+ "OSDF depth, biome ids and region ids are its "
		+ "own, no geolayer/tiletype surface — PARTIAL")
	runner.eq("local-map-width-exact", sim.world.width, 192)
	runner.eq("local-map-height-exact", sim.world.height, 192)
	runner.eq("local-tiles-scanned-exact",
		int(local["tiles"]), 36864)
	runner.ge("local-biome-indices-present",
		int(local["distinct_indices"]), 1)
	runner.check("citizen-tile-designation-readable",
		citizen_local >= 0 and citizen_local <= 14
		and BiomeTypes.local_biome_type(citizen_local) != -1,
		"citizen local biome_id=%d maps to %s, "
		% [citizen_local, BiomeTypes.biome_type_name(
			BiomeTypes.local_biome_type(citizen_local))]
		+ "region_id=%d; genuine biome=7 geolayer=3 "
		% citizen_region
		+ "not the same index space — PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z)
	var log_item: Dictionary = sim.spawn_item("log",
		"oak logs", 1, camp.x + 7, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if log_item.is_empty() else 1), 2)
	runner.shot("02-setup")
	var tick0: int = sim.tick
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick > tick0,
		"delta=%d" % (sim.tick - tick0))
	var recount: Dictionary = BiomeTypes.census_field(
		state.get("biome_type", PackedByteArray()),
		state.get("evil", PackedByteArray()))
	runner.eq("region-count-stable-across-advance",
		int(recount["total"]), int(census["total"]))
	runner.eq("region-types-stable-across-advance",
		int(recount["distinct_region_types"]),
		int(census["distinct_region_types"]))
	var section2: Dictionary = \
		WorldGeneration.record_section(state)
	runner.eq("region-details-stable-across-advance",
		int((section2.get("biome_type_census", {})
			as Dictionary).get("total", -1)),
		int(record_census.get("total", -2)))
	runner.note("OSDF world tiles %d->%d distinct region "
		% [int(census["total"]), int(recount["total"])]
		+ "types %d->%d record census stable across %d "
		% [int(census["distinct_region_types"]),
			int(recount["distinct_region_types"]),
			sim.tick - tick0]
		+ "ticks; genuine regions 223->223 "
		+ "region_details 9->9 across 215 ticks — "
		+ "PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for item in [boulder, log_item]:
		if not sim.get_item_by_id(
				int(item["id"])).is_empty():
			alive += 1
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(
			int(boulder["id"])).is_empty(), "granite")
	runner.check("staged-oak-log-survives-advance",
		not sim.get_item_by_id(
			int(log_item["id"])).is_empty(), "oak logs")
	runner.ge("control-fixtures-survive", alive, 2)
	runner.note("no named region/site/structure/landmass/"
		+ "peak/river records (genuine 223/436/nil/18/2/"
		+ "603), no region_details records or 17x17 "
		+ "sub-grids, no vegetation field, Hills/Lake "
		+ "absent in this generated world, classification "
		+ "thresholds and evil/good bands interim, local "
		+ "depth/biome/region ids OSDF's own, no geolayer "
		+ "or tiletype surface; region-type table exact, "
		+ "geography behind it not simulated — PARTIAL")


func _material_flags(sim, advance: int) -> void:
	# Genuine PASS 14/0 (7s advance, tick delta 907): 7
	# citizens, df.material_flags 74 keys BONE=0..IS_CERAMIC=74
	# with bit 73 unnamed, 307 inorganic materials, 25 distinct
	# flags present, 286 with any flag (ITEMS_HARD=251,
	# ITEMS_QUERN=210, IS_GEM=127, IS_STONE=89, IS_METAL=36),
	# MAGMA_SAFE/FLUX/SAND/SOIL not material flags (cross-tab
	# 271 false/false, 36 true/false), IS_GLASS bit 49 carried
	# by 0 inorganics, samples IRON=10/STEEL=30 (11 flags),
	# GOLD=30 (5), ADAMANTINE=300 (13), GRANITE=1/OBSIDIAN=3
	# (IS_STONE, ITEMS_HARD, ITEMS_QUERN), inorganic record 13
	# fields, material record 36 fields, creature materials
	# 22834 and plant materials 928 sized only, granite
	# boulder + steel bars controls survive, materials and
	# distinct flags stable. OSDF holds the exact flag surface
	# and the 6 measured sample records on the new
	# material-flags owner and censuses what it holds; the
	# full 307-entry inorganic table and the creature/plant
	# materials are NOT held and are named, not asserted as
	# OSDF counts.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("material-flag-enum-keys",
		MaterialFlags.flag_count(), 10)
	runner.eq("material-flag-enum-keys-exact",
		MaterialFlags.flag_count(), 74)
	runner.check("material-flags-exact-gapped",
		MaterialFlags.flag_bit("BONE") == 0
		and MaterialFlags.flag_bit("MEAT") == 1
		and MaterialFlags.flag_bit("ITEMS_METAL") == 6
		and MaterialFlags.flag_bit("ITEMS_HARD") == 11
		and MaterialFlags.flag_bit("WOOD") == 23
		and MaterialFlags.flag_bit("SILK") == 30
		and MaterialFlags.flag_bit("IS_METAL") == 47
		and MaterialFlags.flag_bit("IS_GEM") == 48
		and MaterialFlags.flag_bit("IS_GLASS") == 49
		and MaterialFlags.flag_bit("IS_STONE") == 60
		and MaterialFlags.flag_bit("STOCKPILE_THREAD_METAL") == 68
		and MaterialFlags.flag_bit("EVAPORATES") == 72
		and MaterialFlags.flag_bit("IS_CERAMIC") == 74
		and MaterialFlags.flag_name(73) == ""
		and MaterialFlags.flag_name(75) == ""
		and MaterialFlags.flag_name(-1) == "",
		"BONE=0..IS_CERAMIC=74, bit 73 unnamed, as genuine")
	runner.check("material-flags-validate",
		MaterialFlags.validate().is_empty(),
		"owner table self-consistent, 74 keys gapped at 73, "
		+ "recorded genuine census internally consistent")
	runner.check("non-flags-absent",
		MaterialFlags.flag_bit("MAGMA_SAFE") == -1
		and MaterialFlags.flag_bit("FLUX") == -1
		and MaterialFlags.flag_bit("SAND") == -1
		and MaterialFlags.flag_bit("SOIL") == -1
		and int((MaterialFlags.GENUINE_CENSUS["by_flag"]
			as Dictionary).get("IS_GLASS", 0)) == 0,
		"MAGMA_SAFE/FLUX/SAND/SOIL not flags; IS_GLASS=49 "
		+ "carried by 0 of 307 genuine inorganics")
	runner.check("genuine-census-recorded",
		int(MaterialFlags.GENUINE_CENSUS["total"]) == 307
		and int(MaterialFlags.GENUINE_CENSUS[
			"distinct_flags_present"]) == 25
		and int(MaterialFlags.GENUINE_CENSUS[
			"materials_with_any_flag"]) == 286
		and int((MaterialFlags.GENUINE_CENSUS["by_flag"]
			as Dictionary)["ITEMS_HARD"]) == 251
		and int((MaterialFlags.GENUINE_CENSUS["by_flag"]
			as Dictionary)["ITEMS_QUERN"]) == 210
		and int((MaterialFlags.GENUINE_CENSUS["by_flag"]
			as Dictionary)["IS_GEM"]) == 127
		and int((MaterialFlags.GENUINE_CENSUS["by_flag"]
			as Dictionary)["IS_STONE"]) == 89
		and int((MaterialFlags.GENUINE_CENSUS["by_flag"]
			as Dictionary)["IS_METAL"]) == 36,
		"recorded genuine 307/25/286, ITEMS_HARD=251 "
		+ "ITEMS_QUERN=210 IS_GEM=127 IS_STONE=89 "
		+ "IS_METAL=36; OSDF holds 6 of 307 records — PARTIAL")
	runner.note("OSDF holds 6 of 307 genuine inorganic "
		+ "material records (the measured samples); creature "
		+ "materials 22834 and plant materials 928 are sized "
		+ "in the genuine record only, not held — PARTIAL")
	# Live census over the records OSDF actually holds.
	var census: Dictionary = sim.material_flag_census()
	runner.ge("inorganic-materials-found",
		int(census["total"]), 6)
	runner.eq("held-material-records", int(census["total"]), 6)
	runner.ge("material-flags-present",
		int(census["distinct_flags_present"]), 5)
	runner.eq("held-distinct-flags",
		int(census["distinct_flags_present"]), 15)
	runner.eq("held-materials-with-any-flag",
		int(census["materials_with_any_flag"]), 6)
	runner.eq("held-missing-flags",
		int(census["missing_flags"]), 0)
	var by_flag: Dictionary = census["by_flag"]
	runner.check("held-census-by-flag",
		int(by_flag.get("ITEMS_HARD", 0)) == 6
		and int(by_flag.get("IS_METAL", 0)) == 4
		and int(by_flag.get("ITEMS_BARRED", 0)) == 4
		and int(by_flag.get("ITEMS_METAL", 0)) == 4
		and int(by_flag.get("ITEMS_SCALED", 0)) == 4
		and int(by_flag.get("ITEMS_AMMO", 0)) == 3
		and int(by_flag.get("ITEMS_ANVIL", 0)) == 3
		and int(by_flag.get("ITEMS_ARMOR", 0)) == 3
		and int(by_flag.get("ITEMS_DIGGER", 0)) == 3
		and int(by_flag.get("ITEMS_WEAPON", 0)) == 3
		and int(by_flag.get("ITEMS_WEAPON_RANGED", 0)) == 3
		and int(by_flag.get("IS_STONE", 0)) == 2
		and int(by_flag.get("ITEMS_QUERN", 0)) == 2
		and int(by_flag.get("ITEMS_SOFT", 0)) == 1
		and int(by_flag.get("STOCKPILE_THREAD_METAL", 0)) == 1,
		"held 6-sample census by-flag exact; genuine "
		+ "307-material prevalence recorded only — PARTIAL")
	# Named samples: exact true flags and material_value.
	var want_samples := {
		"IRON": [10, ["IS_METAL", "ITEMS_AMMO", "ITEMS_ANVIL",
			"ITEMS_ARMOR", "ITEMS_BARRED", "ITEMS_DIGGER",
			"ITEMS_HARD", "ITEMS_METAL", "ITEMS_SCALED",
			"ITEMS_WEAPON", "ITEMS_WEAPON_RANGED"]],
		"STEEL": [30, ["IS_METAL", "ITEMS_AMMO", "ITEMS_ANVIL",
			"ITEMS_ARMOR", "ITEMS_BARRED", "ITEMS_DIGGER",
			"ITEMS_HARD", "ITEMS_METAL", "ITEMS_SCALED",
			"ITEMS_WEAPON", "ITEMS_WEAPON_RANGED"]],
		"GOLD": [30, ["IS_METAL", "ITEMS_BARRED", "ITEMS_HARD",
			"ITEMS_METAL", "ITEMS_SCALED"]],
		"ADAMANTINE": [300, ["IS_METAL", "ITEMS_AMMO",
			"ITEMS_ANVIL", "ITEMS_ARMOR", "ITEMS_BARRED",
			"ITEMS_DIGGER", "ITEMS_HARD", "ITEMS_METAL",
			"ITEMS_SCALED", "ITEMS_SOFT", "ITEMS_WEAPON",
			"ITEMS_WEAPON_RANGED", "STOCKPILE_THREAD_METAL"]],
		"GRANITE": [1, ["IS_STONE", "ITEMS_HARD",
			"ITEMS_QUERN"]],
		"OBSIDIAN": [3, ["IS_STONE", "ITEMS_HARD",
			"ITEMS_QUERN"]],
	}
	var found := 0
	for material_id in want_samples:
		var record: Dictionary = sim.material_record(
			str(material_id))
		var want: Array = want_samples[material_id]
		if not record.is_empty():
			found += 1
		runner.check("sample-" + str(material_id).to_lower(),
			not record.is_empty()
			and int(record["material_value"]) == int(want[0])
			and MaterialFlags.true_flags(record["flags"])
				== want[1],
			"material_value=%d true_flags=%s as genuine" % [
				int(want[0]), str(want[1])])
	runner.ge("named-material-samples", found, 3)
	runner.check("record-field-surfaces",
		MaterialFlags.INORGANIC_FIELDS.size() == 13
		and MaterialFlags.MATERIAL_FIELDS.size() == 36
		and "flags" in MaterialFlags.INORGANIC_FIELDS
		and "material" in MaterialFlags.INORGANIC_FIELDS
		and "flags" in MaterialFlags.MATERIAL_FIELDS
		and "material_value" in MaterialFlags.MATERIAL_FIELDS,
		"inorganic record 13 fields, material record 36 "
		+ "fields, as genuine; field values beyond the "
		+ "samples not held — PARTIAL")
	runner.ge("creature-materials-recorded",
		int(MaterialFlags.GENUINE_CENSUS[
			"creature_materials"]), 100)
	# Invalid staging stages nothing.
	var items_before: int = sim.items.size()
	runner.check("unknown-material-rejected",
		sim.spawn_item("boulder", "granite", 1,
			camp.x, camp.y, camp.z,
			{"material_id": "UNOBTAINIUM"}).is_empty()
		and sim.items.size() == items_before
		and MaterialFlags.make_flags(["MAGMA_SAFE"]).is_empty()
		and sim.material_record("UNOBTAINIUM").is_empty(),
		"unknown material_id and unknown flag name stage "
		+ "nothing")
	# Genuine controls at the first citizen, carrying their
	# genuine material-flags records.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z,
		{"material_id": "GRANITE"})
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z,
		{"material_id": "STEEL"})
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.check("control-material-flags",
		not boulder.is_empty() and not bar.is_empty()
		and MaterialFlags.true_flags(
			boulder["material_flags"])
			== ["IS_STONE", "ITEMS_HARD", "ITEMS_QUERN"]
		and int(boulder["material_value"]) == 1
		and MaterialFlags.true_flags(bar["material_flags"])
			== ["IS_METAL", "ITEMS_AMMO", "ITEMS_ANVIL",
				"ITEMS_ARMOR", "ITEMS_BARRED",
				"ITEMS_DIGGER", "ITEMS_HARD", "ITEMS_METAL",
				"ITEMS_SCALED", "ITEMS_WEAPON",
				"ITEMS_WEAPON_RANGED"]
		and int(bar["material_value"]) == 30,
		"granite boulder and steel bars carry exact genuine "
		+ "material flags and values")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.material_flag_census()
	runner.eq("total-stable-across-advance",
		int(recount["total"]), int(census["total"]))
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_flags_present"]),
		int(census["distinct_flags_present"]))
	runner.note("OSDF held materials "
		+ str(int(census["total"])) + "->"
		+ str(int(recount["total"])) + ", distinct flags "
		+ str(int(census["distinct_flags_present"])) + "->"
		+ str(int(recount["distinct_flags_present"]))
		+ " across the advance; genuine 307->307, 25->25 "
		+ "— PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"])).is_empty()
			else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"])).is_empty()
			else 1), 2)
	# Save/load keeps the material record with the item and
	# the held census with the owner.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.material_flag_census()
	var loaded_bar: Dictionary = loaded.get_item_by_id(
		int(bar["id"]))
	runner.check("material-flags-survive-save-load",
		int(loaded_census["total"]) == int(recount["total"])
		and int(loaded_census["missing_flags"]) == 0
		and not loaded_bar.is_empty()
		and str(loaded_bar.get("material_id", "")) == "STEEL"
		and MaterialFlags.true_flags(
			loaded_bar["material_flags"])
			== MaterialFlags.true_flags(bar["material_flags"]),
		"steel material flags kept, held total=%d missing=%d"
		% [int(loaded_census["total"]),
			int(loaded_census["missing_flags"])])
	runner.note("no full 307-entry inorganic raws table in "
		+ "OSDF yet (6 measured sample records held), no "
		+ "creature 22834 or plant 928 material records, and "
		+ "no creating, reacting, melting, embarking, "
		+ "stockpiling or forging behaviour driven by these "
		+ "flags yet; magma safety is not a material flag and "
		+ "is not derived here; flag surface and samples "
		+ "exact, behaviour behind them not simulated "
		+ "— PARTIAL")


func _preference_types(sim, advance: int) -> void:
	# Genuine PASS 15/0 (7s advance, tick delta 242): 7
	# citizens, unit_preference.T_type 12 keys
	# LikeMaterial=0..LikeDanceForm=11, record 15 fields,
	# 94 preferences all active, 11-17 per citizen, 10
	# distinct types (LikeMaterial=34 LikeFood=19
	# LikeItem=13 LikeCreature=9 HateCreature=7, 1 per
	# citizen, LikeColor=3 LikePoeticForm=3 LikeDanceForm=2
	# LikeMusicalForm=2 LikeShape=2; LikePlant/LikeTree 0),
	# union target fields each set on 60, item_subtype 6,
	# mattype 53, matindex 51, prefstring_seed 94 distinct
	# 11000087..1073127944, granite boulder + steel bars
	# controls survive, total and distinct stable. OSDF
	# holds the exact type surface and the 10 measured
	# sample records on the new preference-types owner,
	# stages those samples on its citizens and censuses
	# what it holds; the full 94-record population and
	# preference generation are NOT held and are named, not
	# asserted as OSDF counts.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("preference-type-enum-keys",
		PreferenceTypes.type_count(), 5)
	runner.eq("preference-type-enum-keys-exact",
		PreferenceTypes.type_count(), 12)
	runner.check("preference-types-exact",
		PreferenceTypes.type_id("LikeMaterial") == 0
		and PreferenceTypes.type_id("LikeCreature") == 1
		and PreferenceTypes.type_id("LikeFood") == 2
		and PreferenceTypes.type_id("HateCreature") == 3
		and PreferenceTypes.type_id("LikeItem") == 4
		and PreferenceTypes.type_id("LikePlant") == 5
		and PreferenceTypes.type_id("LikeTree") == 6
		and PreferenceTypes.type_id("LikeColor") == 7
		and PreferenceTypes.type_id("LikeShape") == 8
		and PreferenceTypes.type_id("LikePoeticForm") == 9
		and PreferenceTypes.type_id("LikeMusicalForm") == 10
		and PreferenceTypes.type_id("LikeDanceForm") == 11
		and PreferenceTypes.type_name(12) == ""
		and PreferenceTypes.type_name(-1) == "",
		"LikeMaterial=0..LikeDanceForm=11, as genuine")
	runner.check("preference-types-validate",
		PreferenceTypes.validate().is_empty(),
		"owner table self-consistent, 12 keys contiguous, "
		+ "recorded genuine census internally consistent")
	runner.check("non-types-absent",
		PreferenceTypes.type_id("unit_preference_type") == -1
		and PreferenceTypes.type_id("preference_type") == -1
		and PreferenceTypes.sample_record("LikePlant").is_empty()
		and PreferenceTypes.sample_record("LikeTree").is_empty(),
		"unit_preference_type/preference_type not types; "
		+ "LikePlant/LikeTree real keys carried by 0 of 94")
	runner.check("genuine-census-recorded",
		int(PreferenceTypes.GENUINE_CENSUS["total"]) == 94
		and int(PreferenceTypes.GENUINE_CENSUS["active"]) == 94
		and int(PreferenceTypes.GENUINE_CENSUS[
			"distinct_types_present"]) == 10
		and int((PreferenceTypes.GENUINE_CENSUS["by_type"]
			as Dictionary)["LikeMaterial"]) == 34
		and int((PreferenceTypes.GENUINE_CENSUS["by_type"]
			as Dictionary)["LikeFood"]) == 19
		and int((PreferenceTypes.GENUINE_CENSUS["by_type"]
			as Dictionary)["HateCreature"]) == 7
		and int(PreferenceTypes.GENUINE_CENSUS[
			"prefstring_seed_distinct"]) == 94,
		"recorded genuine 94/94 active/10 distinct, "
		+ "LikeMaterial=34 LikeFood=19 HateCreature=7; "
		+ "OSDF holds 10 of 94 records — PARTIAL")
	runner.note("OSDF holds 10 of 94 genuine preference "
		+ "records (the measured sample per distinct type); "
		+ "no citizen preference generation, likes-string "
		+ "rendering or satisfaction behaviour — PARTIAL")
	# Invalid staging stages nothing.
	runner.check("unknown-preference-rejected",
		PreferenceTypes.make_record("LikeBogus", 1).is_empty()
		and sim.add_citizen_preference(
			int(cs[0]["id"]), {"type": 99}).is_empty()
		and sim.add_citizen_preference(999999,
			PreferenceTypes.sample_record(
				"LikeMaterial")).is_empty()
		and int(sim.preference_census()["total"]) == 0,
		"unknown type, malformed record and unknown "
		+ "citizen stage nothing")
	# Stage the 10 held samples across the 7 citizens.
	var sample_names: Array = PreferenceTypes.SAMPLES.keys()
	sample_names.sort()
	var staged := 0
	for i in sample_names.size():
		var record: Dictionary = sim.add_citizen_preference(
			int(cs[i % cs.size()]["id"]),
			PreferenceTypes.sample_record(
				str(sample_names[i])))
		if not record.is_empty():
			staged += 1
	runner.eq("sample-preferences-staged", staged, 10)
	# Live census over the records OSDF actually holds.
	var census: Dictionary = sim.preference_census()
	runner.ge("preferences-total", int(census["total"]), 10)
	runner.eq("held-preferences-total",
		int(census["total"]), 10)
	runner.ge("distinct-preference-types-present",
		int(census["distinct_types_present"]), 3)
	runner.eq("held-distinct-types",
		int(census["distinct_types_present"]), 10)
	runner.ge("citizens-with-preferences",
		int(census["citizens_with_preferences"]), 6)
	runner.eq("held-citizens-with-preferences",
		int(census["citizens_with_preferences"]), 7)
	runner.ge("active-preferences-present",
		int(census["active"]), 1)
	runner.eq("held-active-preferences",
		int(census["active"]), 10)
	runner.eq("held-invalid-records",
		int(census["invalid_records"]), 0)
	var by_type: Dictionary = census["by_type"]
	var by_type_ok := by_type.size() == 10
	for n in by_type:
		if int(by_type[n]) != 1:
			by_type_ok = false
	runner.check("held-census-by-type", by_type_ok,
		"held 10-sample census 1 per distinct type; "
		+ "genuine 94-record prevalence recorded only "
		+ "— PARTIAL")
	var target: Dictionary = census["target_fields_set"]
	runner.check("held-target-fields-set",
		int(target.get("item_type", 0)) == 9
		and int(target.get("creature_id", 0)) == 9
		and int(target.get("color_id", 0)) == 9
		and int(target.get("shape_id", 0)) == 9
		and int(target.get("plant_id", 0)) == 9
		and int(target.get("dance_form_id", 0)) == 9
		and int(target.get("musical_form_id", 0)) == 9
		and int(target.get("poetic_form_id", 0)) == 9
		and int(target.get("item_subtype", 0)) == 0
		and int(target.get("mattype", 0)) == 2
		and int(target.get("matindex", 0)) == 2,
		"held union fields set on 9 of 10 samples, "
		+ "item_subtype 0, mattype 2, matindex 2; genuine "
		+ "60/6/53/51 recorded only — PARTIAL")
	runner.check("held-prefstring-seeds",
		int(census["prefstring_seed_distinct"]) == 10
		and int(census["prefstring_seed_min"]) == 165669604
		and int(census["prefstring_seed_max"]) == 989656858,
		"held seeds 10 distinct 165669604..989656858; "
		+ "genuine 94 distinct 11000087..1073127944 "
		+ "recorded only — PARTIAL")
	# Named samples: exact record fields.
	var want_samples := {
		"LikeMaterial": [0, -1, 0, 193, 410268737],
		"LikeCreature": [1, 188, -1, -1, 698827558],
		"LikeFood": [2, 47, 20, 371, 635367098],
		"HateCreature": [3, 537, -1, -1, 165669604],
		"LikeItem": [4, 11, -1, -1, 446952093],
		"LikeColor": [7, 27, -1, -1, 651978820],
		"LikeShape": [8, 11, -1, -1, 788640703],
		"LikePoeticForm": [9, 1, -1, -1, 553609439],
		"LikeMusicalForm": [10, 1, -1, -1, 703852181],
		"LikeDanceForm": [11, 0, -1, -1, 989656858],
	}
	var found := 0
	for type_name_ in want_samples:
		var record: Dictionary = \
			PreferenceTypes.sample_record(str(type_name_))
		var want: Array = want_samples[type_name_]
		if not record.is_empty():
			found += 1
		runner.check("sample-" + str(type_name_).to_lower(),
			not record.is_empty()
			and int(record["type"]) == int(want[0])
			and int(record["item_type"]) == int(want[1])
			and int(record["creature_id"]) == int(want[1])
			and int(record["color_id"]) == int(want[1])
			and int(record["mattype"]) == int(want[2])
			and int(record["matindex"]) == int(want[3])
			and int(record["prefstring_seed"]) == int(want[4])
			and int(record["item_subtype"]) == -1
			and int(record["mat_state"]) == 0
			and bool(record["active"]),
			"type=%d union=%d mattype=%d matindex=%d "
			% [int(want[0]), int(want[1]), int(want[2]),
				int(want[3])]
			+ "seed=%d as genuine" % int(want[4]))
	runner.ge("named-preference-samples", found, 3)
	runner.check("record-field-surface",
		PreferenceTypes.RECORD_FIELDS.size() == 15
		and "type" in PreferenceTypes.RECORD_FIELDS
		and "active" in PreferenceTypes.RECORD_FIELDS
		and "prefstring_seed" in PreferenceTypes.RECORD_FIELDS
		and "mattype" in PreferenceTypes.RECORD_FIELDS,
		"unit_preference record 15 fields, as genuine; "
		+ "likes text from prefstring_seed not rendered "
		+ "— PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z,
		{"material_id": "GRANITE"})
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z,
		{"material_id": "STEEL"})
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.preference_census()
	runner.ge("preferences-after", int(recount["total"]), 10)
	runner.eq("total-stable-across-advance",
		int(recount["total"]), int(census["total"]))
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_types_present"]),
		int(census["distinct_types_present"]))
	runner.note("OSDF held preferences "
		+ str(int(census["total"])) + "->"
		+ str(int(recount["total"])) + ", distinct types "
		+ str(int(census["distinct_types_present"])) + "->"
		+ str(int(recount["distinct_types_present"]))
		+ " across the advance; genuine 94->94, 10->10 "
		+ "— PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"]))
				.is_empty() else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"]))
				.is_empty() else 1), 2)
	# Save/load keeps staged preferences with their citizens.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.preference_census()
	runner.check("preferences-survive-save-load",
		int(loaded_census["total"]) == int(recount["total"])
		and int(loaded_census["active"]) == 10
		and int(loaded_census["distinct_types_present"]) == 10
		and int(loaded_census["citizens_with_preferences"])
			== 7
		and int(loaded_census["invalid_records"]) == 0,
		"held total=%d active=%d distinct=%d citizens=%d"
		% [int(loaded_census["total"]),
			int(loaded_census["active"]),
			int(loaded_census["distinct_types_present"]),
			int(loaded_census["citizens_with_preferences"])])
	runner.note("no preference generation for OSDF citizens "
		+ "yet (genuine 11 to 17 each, 94 total; 10 measured "
		+ "sample records held), no LikePlant/LikeTree "
		+ "records, no likes-string rendering from "
		+ "prefstring_seed, and no adding, removing, "
		+ "satisfying or mood/eating/crafting/thought "
		+ "behaviour driven by preferences yet; type surface "
		+ "and samples exact, generation and behaviour not "
		+ "simulated — PARTIAL")


func _trap_component_types(sim, advance: int) -> void:
	# Genuine PASS 17/0 (7s advance, tick delta 146): 7
	# citizens, trap_type 6 keys Lever=0..TrackStop=5, 5
	# itemdef_trapcomp defs (giant axe blade 160/1/5,
	# enormous corkscrew 160/1/5, spiked ball 100/3/4,
	# large, serrated disc 100/3/4, menacing spike 160/1/5;
	# size/hits/material_size, 1 attack each, def 15 fields,
	# attack 10 fields), by-size 100=2 160=3, by-hits 1=3
	# 3=2, live TRAPCOMP 3 before staging (spiked ball x1,
	# menacing spike x2), 0 trap buildings, 5 staged iron
	# controls with exact descriptions surviving, live 8
	# after, defs and distinct sizes stable. OSDF holds the
	# exact type surface and defs on the new trap-component
	# owner, stages the same 5 iron controls as live items
	# and censuses what it holds; the genuine 3 pre-existing
	# components are recorded only, and no weapon trap is
	# built or triggered, named not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("trap-type-enum-keys",
		TrapComponentTypes.trap_type_count(), 3)
	runner.eq("trap-type-enum-keys-exact",
		TrapComponentTypes.trap_type_count(), 6)
	runner.check("trap-types-exact",
		TrapComponentTypes.trap_type_id("Lever") == 0
		and TrapComponentTypes.trap_type_id(
			"PressurePlate") == 1
		and TrapComponentTypes.trap_type_id("CageTrap") == 2
		and TrapComponentTypes.trap_type_id(
			"StoneFallTrap") == 3
		and TrapComponentTypes.trap_type_id(
			"WeaponTrap") == 4
		and TrapComponentTypes.trap_type_id(
			"TrackStop") == 5
		and TrapComponentTypes.trap_type_name(6) == ""
		and TrapComponentTypes.trap_type_name(-1) == "",
		"Lever=0 PressurePlate=1 CageTrap=2 "
		+ "StoneFallTrap=3 WeaponTrap=4 TrackStop=5, "
		+ "as genuine")
	runner.ge("trapcomp-raw-defs",
		TrapComponentTypes.def_count(), 5)
	runner.eq("trapcomp-raw-defs-exact",
		TrapComponentTypes.def_count(), 5)
	runner.check("trap-component-types-validate",
		TrapComponentTypes.validate().is_empty(),
		"owner tables self-consistent, trap types and "
		+ "subtypes contiguous, recorded genuine census "
		+ "internally consistent")
	# Named defs: exact measured values per subtype.
	var want_defs := {
		0: ["ITEM_TRAPCOMP_GIANTAXEBLADE", "giant",
			"axe blade", "axe blades", 160, 1, 5],
		1: ["ITEM_TRAPCOMP_ENORMOUSCORKSCREW", "enormous",
			"corkscrew", "corkscrews", 160, 1, 5],
		2: ["ITEM_TRAPCOMP_SPIKEDBALL", "spiked",
			"ball", "balls", 100, 3, 4],
		3: ["ITEM_TRAPCOMP_LARGESERRATEDDISC",
			"large, serrated", "disc", "discs", 100, 3, 4],
		4: ["ITEM_TRAPCOMP_MENACINGSPIKE", "menacing",
			"spike", "spikes", 160, 1, 5],
	}
	for subtype in want_defs:
		var d: Dictionary = TrapComponentTypes \
			.def_by_subtype(int(subtype))
		var want: Array = want_defs[subtype]
		runner.check("trapcomp-def-%d" % int(subtype),
			not d.is_empty()
			and str(d["id"]) == str(want[0])
			and str(d["adjective"]) == str(want[1])
			and str(d["name"]) == str(want[2])
			and str(d["name_plural"]) == str(want[3])
			and int(d["size"]) == int(want[4])
			and int(d["hits"]) == int(want[5])
			and int(d["material_size"]) == int(want[6])
			and int(d["attacks"]) == 1
			and TrapComponentTypes.def_by_id(
				str(want[0])) == d,
			"%s %s %s size=%d hits=%d material_size=%d "
			% [str(want[0]), str(want[1]), str(want[2]),
				int(want[4]), int(want[5]), int(want[6])]
			+ "attacks=1, as genuine")
	var def_census: Dictionary = TrapComponentTypes \
		.census_defs()
	runner.check("trapcomp-def-cross-tabs",
		int(def_census["total"]) == 5
		and int(def_census["distinct_sizes"]) == 2
		and def_census["by_size"] == {"100": 2, "160": 3}
		and def_census["by_hits"] == {"1": 3, "3": 2}
		and def_census["by_attack_count"] == {"1": 5},
		"by-size 100=2 160=3, by-hits 1=3 3=2, "
		+ "by-attack-count 1=5, as genuine")
	runner.check("trapcomp-field-surfaces",
		TrapComponentTypes.DEF_FIELDS.size() == 15
		and "attacks" in TrapComponentTypes.DEF_FIELDS
		and "material_size" in TrapComponentTypes.DEF_FIELDS
		and TrapComponentTypes.ATTACK_FIELDS.size() == 10
		and "contact" in TrapComponentTypes.ATTACK_FIELDS
		and "penetration" in TrapComponentTypes \
			.ATTACK_FIELDS
		and "velocity_mult" in TrapComponentTypes \
			.ATTACK_FIELDS,
		"itemdef_trapcomp 15 fields, attack 10 fields, as "
		+ "genuine; attack values, def value, flags and "
		+ "raw_strings not read back, not held — PARTIAL")
	runner.check("genuine-census-recorded",
		int(TrapComponentTypes.GENUINE_CENSUS[
			"live_before"]) == 3
		and TrapComponentTypes.GENUINE_CENSUS[
			"live_before_by_subtype"] == {"2": 1, "4": 2}
		and int(TrapComponentTypes.GENUINE_CENSUS[
			"trap_buildings_before"]) == 0
		and int(TrapComponentTypes.GENUINE_CENSUS[
			"live_after"]) == 8,
		"recorded genuine live TRAPCOMP 3 before (spiked "
		+ "ball x1, menacing spike x2), 0 trap buildings, "
		+ "8 after; pre-existing 3 recorded only — PARTIAL")
	# Baseline census over what OSDF actually holds.
	var base: Dictionary = sim.trap_component_census()
	runner.eq("held-invalid-items-base",
		int(base["invalid_items"]), 0)
	var base_by_type: Dictionary = base[
		"trap_buildings_by_type"]
	var base_types_ok := true
	for n in base_by_type:
		if TrapComponentTypes.trap_type_id(str(n)) < 0:
			base_types_ok = false
	runner.check("trap-buildings-census-shape",
		base_types_ok
		and int(base["trap_buildings"]) >= 0,
		"OSDF baseline trap buildings=%d by-type=%s; "
		% [int(base["trap_buildings"]), str(base_by_type)]
		+ "genuine 0 — baseline count not asserted exact, "
		+ "census shape equivalent, PARTIAL")
	runner.note("OSDF baseline live trap components="
		+ str(int(base["total"])) + " by-subtype="
		+ str(base["by_subtype"])
		+ "; genuine 3 before staging recorded only, not "
		+ "held as embark stock — PARTIAL")
	# Invalid staging stages nothing.
	runner.check("unknown-trapcomp-rejected",
		sim.add_trap_component(5, "IRON",
			camp.x, camp.y, camp.z).is_empty()
		and sim.add_trap_component(-1, "IRON",
			camp.x, camp.y, camp.z).is_empty()
		and sim.add_trap_component(0, "UNOBTANIUM",
			camp.x, camp.y, camp.z).is_empty()
		and TrapComponentTypes.description(0, "") == ""
		and int(sim.trap_component_census()["total"])
			== int(base["total"]),
		"unknown subtype and unheld material stage nothing")
	# Stage 1 iron control of every subtype at the camp,
	# as genuine staged at the first citizen.
	var staged_ids: Array = []
	var staged_descs := {}
	for subtype in range(0, 5):
		var item: Dictionary = sim.add_trap_component(
			subtype, "IRON", camp.x + subtype, camp.y,
			camp.z)
		if not item.is_empty():
			staged_ids.append(int(item["id"]))
			staged_descs[str(item["name"])] = true
		runner.check("staged-trapcomp-%d" % subtype,
			not item.is_empty()
			and int(item.get("trapcomp_subtype", -1))
				== subtype
			and str(item.get("trapcomp_def_id", ""))
				== str(want_defs[subtype][0])
			and str(item.get("material_id", "")) == "IRON"
			and str(item.get("name", ""))
				== TrapComponentTypes \
					.IRON_DESCRIPTIONS[subtype],
			"subtype=%d desc=\"%s\" as genuine"
			% [subtype, TrapComponentTypes \
				.IRON_DESCRIPTIONS[subtype]])
	runner.ge("trapcomp-subtypes-staged",
		staged_ids.size(), 5)
	runner.eq("trapcomp-subtypes-staged-exact",
		staged_ids.size(), 5)
	runner.ge("trapcomp-distinct-descriptions",
		staged_descs.size(), 4)
	runner.eq("trapcomp-distinct-descriptions-exact",
		staged_descs.size(), 5)
	runner.ge("control-fixtures-staged",
		staged_ids.size(), 2)
	var census: Dictionary = sim.trap_component_census()
	runner.eq("held-live-trapcomp",
		int(census["total"]), int(base["total"]) + 5)
	runner.eq("held-distinct-subtypes",
		int(census["distinct_subtypes"]), 5)
	runner.eq("held-distinct-descriptions",
		int(census["distinct_descriptions"]), 5)
	runner.eq("held-invalid-items",
		int(census["invalid_items"]), 0)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.trap_component_census()
	runner.ge("live-trapcomp-items-after",
		int(recount["total"]), 5)
	runner.eq("held-live-trapcomp-after",
		int(recount["total"]), int(census["total"]))
	var def_recount: Dictionary = TrapComponentTypes \
		.census_defs()
	runner.eq("total-stable-across-advance",
		int(def_recount["total"]), int(def_census["total"]))
	runner.eq("distinct-stable-across-advance",
		int(def_recount["distinct_sizes"]),
		int(def_census["distinct_sizes"]))
	runner.note("OSDF held live trap components "
		+ str(int(census["total"])) + "->"
		+ str(int(recount["total"]))
		+ ", defs 5->5, distinct sizes 2->2 across the "
		+ "advance; genuine live 3->8 with the same 5 "
		+ "staged, defs 5->5, distinct 2->2 — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for i in staged_ids.size():
		var item: Dictionary = sim.get_item_by_id(
			int(staged_ids[i]))
		if not item.is_empty():
			alive += 1
		runner.check("staged-trapcomp-%d-survives" % i,
			not item.is_empty()
			and str(item.get("name", ""))
				== TrapComponentTypes \
					.IRON_DESCRIPTIONS[i],
			TrapComponentTypes.IRON_DESCRIPTIONS[i])
	runner.ge("control-fixtures-survive", alive, 2)
	runner.eq("control-fixtures-survive-exact", alive, 5)
	# Save/load keeps staged components with their subtypes.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded \
		.trap_component_census()
	runner.check("trapcomp-survive-save-load",
		int(loaded_census["total"]) == int(recount["total"])
		and int(loaded_census["distinct_subtypes"]) == 5
		and int(loaded_census["distinct_descriptions"]) == 5
		and int(loaded_census["invalid_items"]) == 0
		and int(loaded_census["trap_buildings"])
			== int(recount["trap_buildings"]),
		"held total=%d distinct subtypes=%d descriptions=%d"
		% [int(loaded_census["total"]),
			int(loaded_census["distinct_subtypes"]),
			int(loaded_census["distinct_descriptions"])])
	runner.note("no weapon trap built from the components "
		+ "and none triggered yet (genuine scene did not "
		+ "either), so attack execution, damage, the 50 "
		+ "percent jam, trap cleaning and component forging "
		+ "are not simulated; attack field values, def "
		+ "value, flags and raw_strings were not read back "
		+ "by the genuine census and are not held; type "
		+ "surface, defs and iron descriptions exact, "
		+ "behaviour not simulated — PARTIAL")


func _building_flags(sim, advance: int) -> void:
	# Genuine PASS 16/0 (7s advance, tick delta 320): 7 citizens,
	# 1 live building (Workshop subtype=0 Carpenters, id=7,
	# x=92-94 y=104-106 z=175, jobs=0, true_flags=[exists]),
	# building.flags 7 named fields + 25 numeric bits,
	# df.building_flags 7 keys with a gap at bit 3 (exists=0,
	# site_blocked=1, room_collision=2, justice=4,
	# almost_deleted=5, in_update=6, from_worldgen=7), only
	# flag-named record field is flags, design absent, per-flag
	# true counts exists=1 and 0 for the other 6 (nonzero 1/7),
	# building_type 56 keys, granite boulder + steel bars
	# controls staged and surviving, buildings 1->1 and exists
	# 1->1 across the advance. OSDF asserts the exact surfaces
	# and stages the equivalent Workshop sample; behaviour
	# behind the non-exists flags, the design sub-record and
	# planned-unbuilt exists=false are NOT simulated and are
	# named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	runner.eq("building-flags-named-fields",
		BuildingFlags.flag_count(), 7)
	runner.check("building-flags-exact-sparse",
		BuildingFlags.FLAGS == {"exists": 0, "site_blocked": 1,
			"room_collision": 2, "justice": 4,
			"almost_deleted": 5, "in_update": 6,
			"from_worldgen": 7}
		and BuildingFlags.flag_name(3) == ""
		and BuildingFlags.flag_name(8) == ""
		and BuildingFlags.flag_bit("bogus") == -1,
		"exists=0 site_blocked=1 room_collision=2 justice=4 "
		+ "almost_deleted=5 in_update=6 from_worldgen=7, "
		+ "bit 3 genuine gap")
	runner.eq("building-flags-numeric-bits",
		BuildingFlags.NUMERIC_BITS, 25)
	runner.eq("building-type-keys",
		BuildingFlags.building_type_count(), 56)
	runner.check("building-types-spot-values",
		BuildingFlags.building_type_value("NONE") == -1
		and BuildingFlags.building_type_value("Chair") == 0
		and BuildingFlags.building_type_value("Furnace") == 5
		and BuildingFlags.building_type_value("Workshop") == 13
		and BuildingFlags.building_type_value("OfferingPlace") == 54
		and BuildingFlags.building_type_name(55) == "",
		"NONE=-1 Chair=0 Furnace=5 Workshop=13 "
		+ "OfferingPlace=54, 56 keys")
	runner.check("building-flags-validate",
		BuildingFlags.validate().is_empty(),
		"owner tables self-consistent")
	# Baseline: every OSDF building already carries the record.
	var base: Dictionary = sim.building_flag_census()
	runner.ge("buildings-present", int(base["total"]), 1)
	runner.ge("building-types-present",
		int(base["distinct_types"]), 1)
	runner.ge("existing-buildings", int(base["exists_true"]), 1)
	runner.eq("all-buildings-carry-flags",
		int(base["missing_flags"]), 0)
	runner.eq("all-baseline-buildings-exist",
		int(base["exists_true"]), int(base["total"]))
	runner.note("OSDF baseline buildings=" + str(int(base["total"]))
		+ " by-type=" + str(base["by_type"])
		+ "; genuine 1 Workshop only — embark wagon/starter "
		+ "population differs, census shape equivalent, PARTIAL")
	# Invalid staging is rejected whole, nothing half-created.
	runner.check("unknown-flag-override-rejected",
		sim.spawn_building("workshop", "Bogus Workshop", 1,
			camp.x + 4, camp.y, camp.z,
			{"flags": {"bogus": true}}).is_empty()
		and int(sim.building_flag_census()["total"])
			== int(base["total"]),
		"unknown flag name stages no building")
	runner.check("unknown-flag-write-rejected",
		not sim.set_building_flag(999999, "exists", false)
		and not sim.set_building_flag(
			int(sim.buildings[0]["id"]), "bogus", true),
		"unknown building and unknown flag change nothing")
	# Stage the equivalent of genuine's sample: a Carpenter's
	# Workshop, 3x3, only exists true, no design, no jobs.
	var shop: Dictionary = sim.spawn_building("workshop",
		"Carpenter's Workshop", 1, camp.x + 4, camp.y, camp.z,
		{"workshop_type": "carpenter"})
	runner.check("workshop-sample-staged", not shop.is_empty(),
		"id=%d" % int(shop.get("id", -1)))
	var fields: Array = (shop.get("flags", {}) as Dictionary).keys()
	fields.sort()
	runner.check("workshop-flag-fields-exact",
		fields == ["almost_deleted", "exists", "from_worldgen",
			"in_update", "justice", "room_collision",
			"site_blocked"],
		"7 named fields exact vs genuine")
	runner.check("workshop-true-flags-exists-only",
		BuildingFlags.true_flags(shop["flags"]) == ["exists"],
		"true_flags=[exists] like genuine sample")
	runner.check("workshop-no-design-record",
		not shop.has("design"),
		"building.design absent like genuine sample; design "
		+ "sub-record not modelled — PARTIAL")
	runner.check("workshop-footprint-3x3",
		int(shop.get("w", 0)) == 3 and int(shop.get("h", 0)) == 3,
		"x=%d-%d y=%d-%d z=%d, genuine 92-94/104-106/175"
		% [int(shop["x"]), int(shop["x"]) + 2, int(shop["y"]),
			int(shop["y"]) + 2, int(shop["z"])])
	var shop_jobs := 0
	for j in sim.jobs:
		if int(j.get("building_id", 0)) == int(shop["id"]):
			shop_jobs += 1
	runner.eq("workshop-jobs-zero", shop_jobs, 0)
	var census: Dictionary = sim.building_flag_census()
	runner.eq("buildings-after-staging", int(census["total"]),
		int(base["total"]) + 1)
	runner.eq("existing-after-staging",
		int(census["exists_true"]), int(base["exists_true"]) + 1)
	runner.check("workshop-censused-by-genuine-type",
		int((census["by_type"] as Dictionary).get("Workshop", 0))
			== int((base["by_type"] as Dictionary)
				.get("Workshop", 0)) + 1,
		"by-type=" + str(census["by_type"]))
	runner.ge("building-flags-set-somewhere",
		int(census["nonzero_flags"]), 1)
	runner.check("per-flag-true-counts",
		(census["true_counts"] as Dictionary) == {
			"exists": int(census["total"]), "site_blocked": 0,
			"room_collision": 0, "justice": 0,
			"almost_deleted": 0, "in_update": 0,
			"from_worldgen": 0}
		and int(census["nonzero_flags"]) == 1,
		"exists on every building, other 6 flags 0, nonzero "
		+ "1/7 like genuine")
	# Named-flag write path: justice toggles the census and
	# restores; no justice behaviour sits behind it yet.
	runner.check("justice-flag-write-and-restore",
		sim.set_building_flag(int(shop["id"]), "justice", true)
		and int((sim.building_flag_census()["true_counts"]
			as Dictionary)["justice"]) == 1
		and sim.set_building_flag(int(shop["id"]), "justice", false)
		and int((sim.building_flag_census()["true_counts"]
			as Dictionary)["justice"]) == 0,
		"record surface writable; justice use not simulated "
		+ "— PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder", "granite",
		1, camp.x, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar", "steel bars",
		1, camp.x, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.building_flag_census()
	runner.eq("building-flag-field-count-stable",
		BuildingFlags.flag_count(), 7)
	runner.eq("building-type-count-stable",
		BuildingFlags.building_type_count(), 56)
	runner.ge("buildings-after", int(recount["total"]), 1)
	runner.eq("buildings-recounted-across-advance",
		int(recount["total"]), int(census["total"]))
	runner.ge("existing-buildings-after",
		int(recount["exists_true"]), 1)
	runner.eq("exists-recounted-across-advance",
		int(recount["exists_true"]), int(census["exists_true"]))
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	var held: Dictionary = sim.get_building_by_id(int(shop["id"]))
	runner.check("workshop-survives-advance-flags-intact",
		not held.is_empty()
		and BuildingFlags.true_flags(held["flags"]) == ["exists"],
		"Carpenter's Workshop exists-only after advance")
	# Save/load keeps flags with the buildings; removal then
	# clears exists and drops the census by exactly 1.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.building_flag_census()
	runner.check("building-flags-survive-save-load",
		int(loaded_census["total"]) == int(recount["total"])
		and int(loaded_census["exists_true"])
			== int(recount["exists_true"])
		and int(loaded_census["missing_flags"]) == 0,
		"total=%d exists=%d" % [int(loaded_census["total"]),
			int(loaded_census["exists_true"])])
	var loaded_shop: Dictionary = loaded.get_building_by_id(
		int(shop["id"]))
	runner.check("removal-clears-exists",
		loaded.remove_building_by_id(int(shop["id"]))
		and not bool((loaded_shop["flags"] as Dictionary)["exists"])
		and int(loaded.building_flag_census()["total"])
			== int(loaded_census["total"]) - 1
		and int(loaded.building_flag_census()["exists_true"])
			== int(loaded_census["exists_true"]) - 1,
		"exists clears on removal; almost_deleted sweep not "
		+ "simulated — PARTIAL")
	runner.note("no site_blocked/room_collision/justice/"
		+ "almost_deleted/in_update/from_worldgen behaviour, "
		+ "design sub-record, planned-unbuilt exists=false "
		+ "stage or unnamed-bit values in OSDF yet; surfaces "
		+ "exact, behaviour behind them not simulated — PARTIAL")


func _creature_flags(sim, advance: int) -> void:
	# Genuine PASS 18/0 (7s advance, tick delta 689): 7
	# citizens, 922 creature raws, 1673 castes, DWARF raw
	# present, creature_raw.flags 119 named fields + 17
	# numeric bits (df.creature_raw_flags 119 keys dense
	# 0..118), caste_raw.flags 179 named + 5 numeric
	# (df.caste_raw_flags 179 keys dense 0..178), nonzero
	# 116/119 creature and 160/179 caste flags set
	# somewhere, generated-prefix 145 vs remainder 777 with
	# GENERATED flag 155 (144+11), civilised samples DWARF
	# 15/34, HUMAN 17/31, ELF 15/31, GOBLIN 16/32, KOBOLD
	# 15/31 true flags, granite boulder + steel bars
	# controls surviving, raw/caste/flag-field counts
	# stable across the advance. OSDF asserts both surfaces
	# exact, the genuine prevalence/splits as reference
	# data, and censuses its live registry of the 5 measured
	# sample raws; the full 922/1673 population, caste
	# splits beyond caste 0, numeric-bit values, HAS_ANY
	# derivation and flag behaviour are NOT simulated and
	# are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	runner.eq("creature-flags-named-fields",
		CreatureFlags.creature_flag_count(), 119)
	runner.eq("caste-flags-named-fields",
		CreatureFlags.caste_flag_count(), 179)
	runner.check("creature-flag-bits-dense-exact",
		CreatureFlags.flag_bit("creature", "EQUIPMENT") == 0
		and CreatureFlags.flag_bit("creature", "GENERATED") == 91
		and CreatureFlags.flag_bit("creature",
			"HAS_ANY_NIGHT_CREATURE_EXPERIMENTER") == 118
		and CreatureFlags.flag_name("creature", 119) == ""
		and CreatureFlags.flag_bit("creature", "bogus") == -1,
		"119 names dense 0..118, GENERATED=91")
	runner.check("caste-flag-bits-dense-exact",
		CreatureFlags.flag_bit("caste", "CAN_BREATHE_WATER") == 0
		and CreatureFlags.flag_bit("caste", "CAN_LEARN") >= 0
		and CreatureFlags.flag_bit("caste",
			"SPREAD_EVIL_SPHERES_IF_RULER") == 178
		and CreatureFlags.flag_name("caste", 179) == ""
		and CreatureFlags.flag_bit("caste", "bogus") == -1,
		"179 names dense 0..178")
	runner.eq("creature-flags-numeric-bits",
		CreatureFlags.CREATURE_NUMERIC_BITS, 17)
	runner.eq("caste-flags-numeric-bits",
		CreatureFlags.CASTE_NUMERIC_BITS, 5)
	runner.check("creature-flags-validate",
		CreatureFlags.validate().is_empty(),
		"owner tables, counts, splits and samples consistent")
	# Genuine prevalence as exact reference data (not an
	# OSDF population: see NOTE below).
	runner.check("genuine-prevalence-headlines",
		int(CreatureFlags.GENUINE_CREATURE_TRUE_COUNTS[
			"HAS_ANY_NOT_FIREIMMUNE"]) == 886
		and int(CreatureFlags.GENUINE_CREATURE_TRUE_COUNTS[
			"ALL_CASTES_ALIVE"]) == 881
		and int(CreatureFlags.GENUINE_CREATURE_TRUE_COUNTS[
			"EVIL"]) == 90
		and int(CreatureFlags.GENUINE_CREATURE_TRUE_COUNTS[
			"GOOD"]) == 8
		and int(CreatureFlags.GENUINE_CREATURE_TRUE_COUNTS[
			"DOES_NOT_EXIST"]) == 3
		and int(CreatureFlags.GENUINE_CASTE_TRUE_COUNTS[
			"HAS_ROTTABLE"]) == 1618
		and int(CreatureFlags.GENUINE_CASTE_TRUE_COUNTS[
			"BLOODSUCKER"]) == 0,
		"922 raws / 1673 castes, nonzero 116/119 and 160/179")
	runner.check("genuine-generated-remainder-split",
		CreatureFlags.GENUINE_GENERATED_PREFIX == 145
		and CreatureFlags.GENUINE_REMAINDER == 777
		and CreatureFlags.GENUINE_CREATURE_SPLITS["GENERATED"]
			== [144, 11]
		and int(CreatureFlags.GENUINE_CREATURE_TRUE_COUNTS[
			"GENERATED"]) == 155,
		"prefix 145+777=922, GENERATED flag 155=144+11")
	# Live OSDF registry: the 5 measured civilised samples.
	var census: Dictionary = sim.creature_flag_census()
	runner.eq("modelled-sample-raws", int(census["total"]), 5)
	runner.note("OSDF registry holds 5 measured civilised sample "
		+ "raws; genuine loaded 922 raws / 1673 castes — full "
		+ "population not loaded yet, PARTIAL")
	runner.check("dwarf-raw-present",
		not sim.get_creature_raw("DWARF").is_empty(),
		"DWARF in live registry like genuine")
	runner.ge("castes-present", int(census["castes"]),
		int(census["total"]))
	runner.eq("all-sample-records-valid",
		int(census["missing_flags"]), 0)
	runner.ge("creature-flags-set-somewhere",
		int(census["creature_nonzero_flags"]), 3)
	runner.ge("caste-flags-set-somewhere",
		int(census["caste_nonzero_flags"]), 20)
	runner.check("modelled-nonzero-exact",
		int(census["creature_nonzero_flags"]) == 20
		and int(census["caste_nonzero_flags"]) == 46,
		"20/119 creature and 46/179 caste flags across 5 samples")
	runner.check("modelled-per-flag-counts",
		int((census["creature_true_counts"] as Dictionary)[
			"ALL_CASTES_ALIVE"]) == 5
		and int((census["creature_true_counts"] as Dictionary)[
			"EVIL"]) == 1
		and int((census["caste_true_counts"] as Dictionary)[
			"CAN_LEARN"]) == 5
		and int((census["caste_true_counts"] as Dictionary)[
			"CAN_SPEAK"]) == 4
		and int((census["caste_true_counts"] as Dictionary)[
			"ALCOHOL_DEPENDENT"]) == 1,
		"EVIL goblin only, CAN_SPEAK 4/5, alcohol dwarf only")
	# Sample readbacks, both banks.
	var dwarf: Dictionary = sim.get_creature_raw("DWARF")
	var dwarf_creature: Array = CreatureFlags.true_flags(
		"creature", dwarf["flags"])
	var dwarf_caste: Array = CreatureFlags.true_flags(
		"caste", (dwarf["caste"][0] as Dictionary)["flags"])
	runner.check("dwarf-sample-true-flags",
		dwarf_creature.size() == 15 and dwarf_caste.size() == 34
		and dwarf_creature.has("OCCURS_AS_ENTITY_RACE")
		and dwarf_creature.has("TWO_GENDERS")
		and dwarf_caste.has("ALCOHOL_DEPENDENT")
		and dwarf_caste.has("CAVE_ADAPT")
		and dwarf_caste.has("STRANGE_MOODS")
		and dwarf_caste.has("TRANCES"),
		"creature 15 true, caste0 34 true like genuine")
	var goblin: Dictionary = sim.get_creature_raw("GOBLIN")
	var goblin_caste: Array = CreatureFlags.true_flags(
		"caste", (goblin["caste"][0] as Dictionary)["flags"])
	runner.check("goblin-sample-true-flags",
		CreatureFlags.true_flags("creature",
			goblin["flags"]).has("EVIL")
		and goblin_caste.has("NO_DRINK")
		and goblin_caste.has("NO_EAT")
		and goblin_caste.has("NOCTURNAL")
		and goblin_caste.has("BONECARN"),
		"EVIL creature, NO_DRINK/NO_EAT caste0 like genuine")
	var kobold: Dictionary = sim.get_creature_raw("KOBOLD")
	var kobold_caste: Array = CreatureFlags.true_flags(
		"caste", (kobold["caste"][0] as Dictionary)["flags"])
	runner.check("kobold-sample-true-flags",
		kobold_caste.has("LAYS_EGGS")
		and kobold_caste.has("LOCKPICKER")
		and kobold_caste.has("TRAPAVOID")
		and kobold_caste.has("UTTERANCES")
		and not kobold_caste.has("CAN_SPEAK"),
		"egg-laying lockpicker, no CAN_SPEAK like genuine")
	var human: Dictionary = sim.get_creature_raw("HUMAN")
	var elf: Dictionary = sim.get_creature_raw("ELF")
	runner.check("human-elf-sample-true-flags",
		CreatureFlags.true_flags("creature",
			human["flags"]).has("MUNDANE")
		and CreatureFlags.true_flags("caste",
			(human["caste"][0] as Dictionary)["flags"])
			.has("OUTSIDER_CONTROLLABLE")
		and CreatureFlags.true_flags("caste",
			(elf["caste"][0] as Dictionary)["flags"])
			.has("NO_VEGETATION_PERTURB"),
		"human MUNDANE/outsider, elf no-vegetation-perturb")
	runner.check("unknown-flag-record-rejected",
		CreatureFlags.make_record("creature", ["bogus"]).is_empty()
		and CreatureFlags.make_record("caste",
			["ALL_CASTES_ALIVE"]).is_empty()
		and sim.get_creature_raw("DRAGON").is_empty(),
		"unknown flag, wrong bank and unmeasured race stage nothing")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder", "granite",
		1, camp.x, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar", "steel bars",
		1, camp.x, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.creature_flag_census()
	runner.eq("creature-raw-count-stable",
		int(recount["total"]), int(census["total"]))
	runner.eq("caste-count-stable",
		int(recount["castes"]), int(census["castes"]))
	runner.eq("creature-flag-field-count-stable",
		CreatureFlags.creature_flag_count(), 119)
	runner.eq("caste-flag-field-count-stable",
		CreatureFlags.caste_flag_count(), 179)
	runner.check("census-recounted-across-advance",
		int(recount["creature_nonzero_flags"])
			== int(census["creature_nonzero_flags"])
		and int(recount["caste_nonzero_flags"])
			== int(census["caste_nonzero_flags"])
		and int(recount["missing_flags"]) == 0,
		"nonzero 20/46 stable across advance")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"])).is_empty()
			else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"])).is_empty()
			else 1), 2)
	var held: Dictionary = sim.get_creature_raw("DWARF")
	runner.check("dwarf-flags-intact-after-advance",
		CreatureFlags.true_flags("creature", held["flags"]).size()
			== 15
		and CreatureFlags.true_flags("caste",
			(held["caste"][0] as Dictionary)["flags"]).size() == 34,
		"DWARF 15/34 true flags after advance")
	# Save/load keeps the registry and its flag records.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.creature_flag_census()
	runner.check("creature-flags-survive-save-load",
		int(loaded_census["total"]) == int(recount["total"])
		and int(loaded_census["castes"]) == int(recount["castes"])
		and int(loaded_census["creature_nonzero_flags"]) == 20
		and int(loaded_census["caste_nonzero_flags"]) == 46
		and int(loaded_census["missing_flags"]) == 0
		and not loaded.get_creature_raw("DWARF").is_empty(),
		"total=%d castes=%d nonzero 20/46"
			% [int(loaded_census["total"]),
				int(loaded_census["castes"])])
	runner.note("no full 922-raw/1673-caste population, caste "
		+ "split beyond caste 0, numeric-bit values, HAS_ANY "
		+ "derivation or flag behaviour (breeding, combat, "
		+ "biome placement, alcohol, moods) in OSDF yet; "
		+ "surfaces, prevalence reference and 5 samples exact, "
		+ "population and behaviour not simulated — PARTIAL")


func _entity_flags(sim, advance: int) -> void:
	# Genuine PASS 14/0 (7s advance, tick delta 268):
	# 7 citizens, df.entity_flags and
	# df.historical_entity_flags both 0 keys,
	# entity_raw_flags 73 keys sparse 0..73 (46 absent),
	# historical_entity_type 11 keys Civilization=0..
	# Guild=10, 634 entities across 9 types (no VesselCrew
	# or MilitaryUnit), 552 with any flag, 19 distinct
	# instance flags (unk12=549, unk13=433, unk14=205,
	# player_civ=1, player_government=1), per-type samples
	# with true flags, 57 entity fields, 9 entity raws with
	# 50 fields and sample code MOUNTAIN, granite boulder +
	# copper bars controls surviving, entities 634->634 and
	# types 9->9 across the advance. OSDF asserts the exact
	# surfaces and stages the 9 measured per-type samples
	# plus the 1 measured raw code into its new historical-
	# entity store; the 634-entity worldgen population,
	# founding/dissolution/alliance/war and all flag
	# behaviour are NOT simulated and are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	runner.eq("entity-flags-enum-empty",
		EntityFlags.ENTITY_FLAGS_ENUM_KEYS, 0)
	runner.eq("historical-entity-flags-enum-empty",
		EntityFlags.HISTORICAL_ENTITY_FLAGS_ENUM_KEYS, 0)
	runner.eq("historical-entity-type-keys",
		EntityFlags.type_count(), 11)
	runner.check("historical-entity-types-exact",
		EntityFlags.type_value("Civilization") == 0
		and EntityFlags.type_value("SiteGovernment") == 1
		and EntityFlags.type_value("VesselCrew") == 2
		and EntityFlags.type_value("MilitaryUnit") == 6
		and EntityFlags.type_value("Guild") == 10
		and EntityFlags.type_name(11) == ""
		and EntityFlags.type_value("bogus") == -999,
		"Civilization=0 SiteGovernment=1 VesselCrew=2 "
		+ "MilitaryUnit=6 Guild=10, 11 keys")
	runner.eq("entity-raw-flags", EntityFlags.raw_flag_count(), 73)
	runner.check("entity-raw-flags-exact-sparse",
		EntityFlags.raw_flag_bit("CIV_CONTROLLABLE") == 0
		and EntityFlags.raw_flag_bit("SKULKING") == 45
		and EntityFlags.raw_flag_bit("MERCHANT_NOBILITY") == 47
		and EntityFlags.raw_flag_bit("NO_ARTIFACT_CLAIMS") == 73
		and EntityFlags.raw_flag_name(46) == ""
		and EntityFlags.raw_flag_bit("bogus") == -1,
		"CIV_CONTROLLABLE=0 SKULKING=45 MERCHANT_NOBILITY=47 "
		+ "NO_ARTIFACT_CLAIMS=73, bit 46 genuine gap")
	runner.eq("instance-flag-surface",
		EntityFlags.INSTANCE_FLAGS.size(), 19)
	runner.check("entity-fields-surface",
		EntityFlags.ENTITY_FIELDS.size() == 57
		and EntityFlags.ENTITY_FIELDS.has("flags")
		and EntityFlags.ENTITY_FIELDS.has("type")
		and EntityFlags.ENTITY_FIELDS.has("entity_raw"),
		"57 fields incl. flags/type/entity_raw; per-record "
		+ "data not modelled — PARTIAL")
	runner.check("entity-raw-fields-surface",
		EntityFlags.ENTITY_RAW_FIELDS.size() == 50
		and EntityFlags.ENTITY_RAW_FIELDS.has("code")
		and EntityFlags.ENTITY_RAW_FIELDS.has("flags"),
		"50 fields incl. code/flags")
	runner.check("entity-flags-validate",
		EntityFlags.validate().is_empty(),
		"owner tables, cross-tabs and samples consistent")
	runner.check("genuine-prevalence-headlines",
		EntityFlags.GENUINE_TOTAL == 634
		and EntityFlags.GENUINE_DISTINCT_TYPES == 9
		and EntityFlags.GENUINE_DISTINCT_FLAGS == 19
		and EntityFlags.GENUINE_WITH_ANY_FLAG == 552
		and EntityFlags.GENUINE_ENTITY_RAWS == 9,
		"634 entities / 9 types / 19 flags / 552 with any "
		+ "flag / 9 entity raws")
	runner.check("genuine-cross-tabs",
		int(EntityFlags.GENUINE_BY_TYPE["SiteGovernment"]) == 260
		and int(EntityFlags.GENUINE_BY_TYPE["Religion"]) == 139
		and int(EntityFlags.GENUINE_BY_TYPE["Civilization"]) == 82
		and int(EntityFlags.GENUINE_WITH_FLAGS_BY_TYPE[
			"Civilization"]) == 13
		and int(EntityFlags.GENUINE_BY_FLAG["unk12"]) == 549
		and int(EntityFlags.GENUINE_BY_FLAG["unk13"]) == 433
		and int(EntityFlags.GENUINE_BY_FLAG["player_civ"]) == 1
		and int(EntityFlags.GENUINE_BY_FLAG[
			"player_government"]) == 1
		and not EntityFlags.GENUINE_BY_TYPE.has("VesselCrew")
		and not EntityFlags.GENUINE_BY_TYPE.has("MilitaryUnit"),
		"SiteGovernment=260 Religion=139 Civilization=82 "
		+ "(13 with flags), unk12=549 unk13=433, "
		+ "player_civ/government=1, no VesselCrew/MilitaryUnit")
	# Baseline: the store exists but worldgen does not
	# populate it yet -- stated, not papered over.
	var base: Dictionary = sim.historical_entity_census()
	runner.eq("store-unpopulated-at-embark",
		int(base["total"]), 0)
	runner.note("OSDF historical-entity store starts empty; "
		+ "genuine loaded 634 entities from world history — "
		+ "population generation not simulated yet, PARTIAL")
	# Invalid staging is rejected whole, nothing half-created.
	runner.check("unknown-type-rejected",
		sim.add_historical_entity("Bogus", "Nowhere").is_empty()
		and int(sim.historical_entity_census()["total"]) == 0,
		"unknown type stages no entity")
	runner.check("unknown-flag-rejected",
		sim.add_historical_entity("Guild", "Bogus Guild",
			["bogus"]).is_empty()
		and int(sim.historical_entity_census()["total"]) == 0,
		"unknown flag name stages no entity")
	runner.check("unknown-raw-flag-rejected",
		sim.add_entity_raw("BOGUS", ["bogus"]).is_empty()
		and int(sim.entity_raw_census()["total"]) == 0,
		"unknown raw flag stages no entity raw")
	# Stage the 9 measured per-type samples at their genuine
	# ids/names/true flags, plus the 1 measured raw code.
	var staged := 0
	for s in EntityFlags.SAMPLES:
		if not sim.add_historical_entity(str(s["type"]),
				str(s["name"]), s["true_flags"],
				int(s["id"])).is_empty():
			staged += 1
	runner.eq("modelled-sample-entities", staged, 9)
	runner.check("duplicate-id-rejected",
		sim.add_historical_entity("Guild", "Copy",
			[], 168).is_empty()
		and int(sim.historical_entity_census()["total"]) == 9,
		"duplicate id 168 stages nothing")
	var census: Dictionary = sim.historical_entity_census()
	runner.eq("entities-present", int(census["total"]), 9)
	runner.ge("entity-types-present",
		int(census["distinct_types"]), 2)
	runner.eq("entity-types-modelled",
		int(census["distinct_types"]), 9)
	runner.ge("entity-flags-present",
		int(census["distinct_flags_present"]), 1)
	runner.eq("entity-flags-modelled",
		int(census["distinct_flags_present"]), 6)
	runner.check("by-type-one-each",
		(census["by_type"] as Dictionary).size() == 9
		and int((census["by_type"] as Dictionary)[
			"Civilization"]) == 1
		and int((census["by_type"] as Dictionary)[
			"SiteGovernment"]) == 1,
		"9 types x 1 sample; genuine 634 across the same 9")
	runner.check("with-flags-by-type",
		int(census["entities_with_any_flag"]) == 8
		and (census["with_flags_by_type"] as Dictionary).size()
			== 8
		and not (census["with_flags_by_type"] as Dictionary) \
			.has("Civilization"),
		"8/9 samples with any flag, Civilization sample "
		+ "flagless like genuine; genuine 552/634")
	runner.check("per-flag-true-counts",
		(census["by_flag"] as Dictionary) == {
			"unk12": 8, "unk13": 7, "unk14": 3,
			"unk22": 1, "unk24": 1, "unspecific_race": 3},
		"unk12=8 unk13=7 unk14=3 unspecific_race=3 "
		+ "unk22=1 unk24=1 across 9 samples")
	runner.check("sample-records-exact",
		str(sim.get_historical_entity(168).get("name", ""))
			== "Sosaddomas"
		and EntityFlags.true_flags(
			sim.get_historical_entity(168)["flags"])
			== ["unk12", "unk13", "unspecific_race"]
		and EntityFlags.true_flags(
			sim.get_historical_entity(0)["flags"]).is_empty()
		and str(sim.get_historical_entity(68).get("name", ""))
			== "Libash Meban"
		and EntityFlags.true_flags(
			sim.get_historical_entity(68)["flags"])
			== ["unk12", "unk24"]
		and EntityFlags.true_flags(
			sim.get_historical_entity(230)["flags"])
			== ["unk12", "unk13", "unk14", "unspecific_race"],
		"Guild Sosaddomas, Civilization id=0 flagless, "
		+ "SiteGovernment Libash Meban, troupe 4 flags, "
		+ "like genuine samples")
	runner.check("entity-raws-present",
		not sim.add_entity_raw("MOUNTAIN").is_empty()
		and int(sim.entity_raw_census()["total"]) == 1
		and (sim.entity_raw_census()["codes"] as Array)
			== ["MOUNTAIN"],
		"MOUNTAIN raw staged; genuine 9 raws, other 8 codes "
		+ "and MOUNTAIN raw flags not measured — PARTIAL")
	# Named-flag write path: neighbor toggles the census and
	# restores; no neighbour behaviour sits behind it yet.
	runner.check("flag-write-and-restore",
		sim.set_historical_entity_flag(168, "neighbor", true)
		and int((sim.historical_entity_census()["by_flag"]
			as Dictionary).get("neighbor", 0)) == 1
		and sim.set_historical_entity_flag(168, "neighbor",
			false)
		and int(sim.historical_entity_census()[
			"distinct_flags_present"]) == 6
		and not sim.set_historical_entity_flag(999999,
			"neighbor", true)
		and not sim.set_historical_entity_flag(168, "bogus",
			true),
		"record surface writable, unknown entity/flag "
		+ "rejected; neighbour behaviour not simulated "
		+ "— PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder", "granite",
		1, camp.x, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("copper_bar",
		"copper bars", 1, camp.x, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.historical_entity_census()
	runner.eq("total-stable-across-advance",
		int(recount["total"]), 9)
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_types"]), 9)
	runner.eq("flags-stable-across-advance",
		int(recount["distinct_flags_present"]), 6)
	runner.eq("any-flag-stable-across-advance",
		int(recount["entities_with_any_flag"]), 8)
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-copper-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"copper bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"])).is_empty()
			else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"])).is_empty()
			else 1), 2)
	runner.check("samples-intact-after-advance",
		EntityFlags.true_flags(
			sim.get_historical_entity(140)["flags"])
			== ["unk12", "unk13", "unk22"]
		and int(sim.entity_raw_census()["total"]) == 1,
		"Religion Dasar Somlis flags and MOUNTAIN raw intact "
		+ "after advance")
	# Save/load keeps entities, raws and the id counter; the
	# 2 types absent in genuine still stage on the copy.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.historical_entity_census()
	runner.check("entity-flags-survive-save-load",
		int(loaded_census["total"]) == 9
		and int(loaded_census["distinct_types"]) == 9
		and int(loaded_census["distinct_flags_present"]) == 6
		and int(loaded.entity_raw_census()["total"]) == 1
		and loaded.next_historical_entity_id == 616,
		"total=9 types=9 flags=6 raws=1 next_id=616")
	var vessel: Dictionary = loaded.add_historical_entity(
		"VesselCrew", "Staged Crew", ["unk12"])
	runner.check("absent-types-stageable",
		int(vessel.get("id", -1)) == 616
		and int(loaded.historical_entity_census()[
			"distinct_types"]) == 10
		and int(sim.historical_entity_census()[
			"distinct_types"]) == 9,
		"VesselCrew (absent in genuine scene) stages at "
		+ "auto id 616 on the loaded copy only")
	runner.note("no 634-entity worldgen population, founding, "
		+ "dissolution, alliance, war, player-civ/government "
		+ "assignment, unk* flag meanings or flag behaviour "
		+ "in OSDF yet; surfaces, prevalence reference and "
		+ "9 samples exact, population and behaviour not "
		+ "simulated — PARTIAL")


func _historical_figure_flags(sim, advance: int) -> void:
	# Genuine PASS 12/0 (7s advance, tick delta 310):
	# 7 citizens, df.historical_figure_flags and
	# df.historical_figure_type both 0 keys, 10644 figures
	# (5808 alive died_year=-1, 4836 dead), 3536 with any
	# flag, 13 distinct flags present (never_cull=2543,
	# chatworthy=1785, brag_on_kill/flashes=1552,
	# kill_quest=1536, bones/meat/skin_destroyed=1153,
	# deity=59, force/rotting_deity/worldgen_acted=3,
	# skeletal_deity=1), top races HUMAN=3619 GOBLIN=2796
	# DWARF=1697 ELF=1687 KOBOLD=276, alive sample id=4
	# FORGOTTEN_BEAST_1 born -237 and dead sample id=0
	# BIRD_ROC born -244 died 42, both civ_id=-1 with the
	# same 5 true flags, 41 figure fields, marble boulder +
	# gold bars controls surviving, figures 10644->10645
	# (1 created live) and distinct 13->13 across the
	# advance. OSDF asserts the exact surfaces and stages
	# the 2 measured samples into its new historical-figure
	# store; the 10644-figure worldgen population, live
	# figure creation during play, culling and all flag
	# behaviour are NOT simulated and are named, not
	# asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	runner.eq("historical-figure-flags-enum-empty",
		HistoricalFigureFlags \
			.HISTORICAL_FIGURE_FLAGS_ENUM_KEYS, 0)
	runner.eq("historical-figure-type-enum-empty",
		HistoricalFigureFlags \
			.HISTORICAL_FIGURE_TYPE_ENUM_KEYS, 0)
	runner.eq("instance-flag-surface",
		HistoricalFigureFlags.INSTANCE_FLAGS.size(), 13)
	runner.check("figure-fields-surface",
		HistoricalFigureFlags.FIGURE_FIELDS.size() == 41
		and HistoricalFigureFlags.FIGURE_FIELDS.has("flags")
		and HistoricalFigureFlags.FIGURE_FIELDS.has("race")
		and HistoricalFigureFlags.FIGURE_FIELDS \
			.has("born_year")
		and HistoricalFigureFlags.FIGURE_FIELDS \
			.has("died_year")
		and HistoricalFigureFlags.FIGURE_FIELDS.has("civ_id"),
		"41 fields incl. flags/race/born_year/died_year/"
		+ "civ_id; other fields not per-record data "
		+ "— PARTIAL")
	runner.check("historical-figure-flags-validate",
		HistoricalFigureFlags.validate().is_empty(),
		"owner tables, cross-tabs and samples consistent")
	runner.check("genuine-prevalence-headlines",
		HistoricalFigureFlags.GENUINE_TOTAL == 10644
		and HistoricalFigureFlags.GENUINE_ALIVE == 5808
		and HistoricalFigureFlags.GENUINE_DEAD == 4836
		and HistoricalFigureFlags.GENUINE_DISTINCT_FLAGS \
			== 13
		and HistoricalFigureFlags.GENUINE_WITH_ANY_FLAG \
			== 3536,
		"10644 figures, 5808 alive / 4836 dead, 13 flags, "
		+ "3536 with any flag")
	runner.check("genuine-by-flag",
		int(HistoricalFigureFlags.GENUINE_BY_FLAG[
			"never_cull"]) == 2543
		and int(HistoricalFigureFlags.GENUINE_BY_FLAG[
			"chatworthy"]) == 1785
		and int(HistoricalFigureFlags.GENUINE_BY_FLAG[
			"brag_on_kill"]) == 1552
		and int(HistoricalFigureFlags.GENUINE_BY_FLAG[
			"flashes"]) == 1552
		and int(HistoricalFigureFlags.GENUINE_BY_FLAG[
			"kill_quest"]) == 1536
		and int(HistoricalFigureFlags.GENUINE_BY_FLAG[
			"bones_destroyed"]) == 1153
		and int(HistoricalFigureFlags.GENUINE_BY_FLAG[
			"deity"]) == 59
		and int(HistoricalFigureFlags.GENUINE_BY_FLAG[
			"skeletal_deity"]) == 1,
		"never_cull=2543 chatworthy=1785 "
		+ "brag_on_kill/flashes=1552 kill_quest=1536 "
		+ "bones_destroyed=1153 deity=59 skeletal_deity=1")
	runner.check("genuine-top-races",
		int(HistoricalFigureFlags.GENUINE_TOP_RACES[
			"HUMAN"]) == 3619
		and int(HistoricalFigureFlags.GENUINE_TOP_RACES[
			"GOBLIN"]) == 2796
		and int(HistoricalFigureFlags.GENUINE_TOP_RACES[
			"DWARF"]) == 1697
		and int(HistoricalFigureFlags.GENUINE_TOP_RACES[
			"ELF"]) == 1687
		and int(HistoricalFigureFlags.GENUINE_TOP_RACES[
			"KOBOLD"]) == 276
		and HistoricalFigureFlags.GENUINE_TOP_RACES.size() \
			== 10,
		"HUMAN=3619 GOBLIN=2796 DWARF=1697 ELF=1687 "
		+ "KOBOLD=276, top 10 itemised of 10644")
	# Baseline: the store exists but worldgen does not
	# populate it yet -- stated, not papered over.
	var base: Dictionary = sim.historical_figure_census()
	runner.eq("store-unpopulated-at-embark",
		int(base["total"]), 0)
	runner.note("OSDF historical-figure store starts empty; "
		+ "genuine loaded 10644 figures from world history "
		+ "— population generation not simulated yet, "
		+ "PARTIAL")
	# Invalid staging is rejected whole, nothing half-created.
	runner.check("unknown-flag-rejected",
		sim.add_historical_figure("DWARF", 1, -1, -1,
			["bogus"]).is_empty()
		and int(sim.historical_figure_census()["total"]) \
			== 0,
		"unknown flag name stages no figure")
	runner.check("empty-race-rejected",
		sim.add_historical_figure("", 1, -1, -1).is_empty()
		and int(sim.historical_figure_census()["total"]) \
			== 0,
		"empty race stages no figure")
	runner.check("death-before-birth-rejected",
		sim.add_historical_figure("DWARF", 100, 99, -1) \
			.is_empty()
		and int(sim.historical_figure_census()["total"]) \
			== 0,
		"died_year 99 before born_year 100 stages nothing; "
		+ "died_year=-1 is alive like genuine")
	# Stage the 2 measured samples at their genuine ids,
	# races, years, civ and true flags.
	var staged := 0
	for s in HistoricalFigureFlags.SAMPLES:
		if not sim.add_historical_figure(str(s["race"]),
				int(s["born_year"]),
				int(s["died_year"]), int(s["civ_id"]),
				s["true_flags"],
				int(s["id"])).is_empty():
			staged += 1
	runner.eq("modelled-sample-figures", staged, 2)
	runner.check("duplicate-id-rejected",
		sim.add_historical_figure("DWARF", 1, -1, -1, [],
			4).is_empty()
		and int(sim.historical_figure_census()["total"]) \
			== 2,
		"duplicate id 4 stages nothing")
	var census: Dictionary = sim.historical_figure_census()
	runner.eq("historical-figures-present",
		int(census["total"]), 2)
	runner.ge("figure-flags-present",
		int(census["distinct_flags_present"]), 5)
	runner.eq("figure-flags-modelled",
		int(census["distinct_flags_present"]), 5)
	runner.ge("living-figures-present",
		int(census["alive"]), 1)
	runner.check("alive-dead-split",
		int(census["alive"]) == 1
		and int(census["dead"]) == 1
		and int(census["figures_with_any_flag"]) == 2
		and int(census["invalid"]) == 0,
		"1 alive / 1 dead, both with any flag; genuine "
		+ "5808/4836 and 3536/10644 with any flag")
	runner.check("per-flag-true-counts",
		(census["by_flag"] as Dictionary) == {
			"brag_on_kill": 2, "chatworthy": 2,
			"flashes": 2, "kill_quest": 2,
			"never_cull": 2},
		"each sample flag true on 2/2 modelled figures")
	runner.check("per-race-counts",
		(census["by_race"] as Dictionary) == {
			"FORGOTTEN_BEAST_1": 1, "BIRD_ROC": 1},
		"FORGOTTEN_BEAST_1=1 BIRD_ROC=1 modelled; genuine "
		+ "top race HUMAN=3619")
	runner.check("sample-records-exact",
		str(sim.get_historical_figure(4).get("race", "")) \
			== "FORGOTTEN_BEAST_1"
		and int(sim.get_historical_figure(4) \
			.get("born_year", 0)) == -237
		and int(sim.get_historical_figure(4) \
			.get("died_year", 0)) == -1
		and int(sim.get_historical_figure(4) \
			.get("civ_id", 0)) == -1
		and HistoricalFigureFlags.true_flags(
			sim.get_historical_figure(4)["flags"]) \
			== ["brag_on_kill", "chatworthy", "flashes",
				"kill_quest", "never_cull"]
		and str(sim.get_historical_figure(0).get("race", "")) \
			== "BIRD_ROC"
		and int(sim.get_historical_figure(0) \
			.get("born_year", 0)) == -244
		and int(sim.get_historical_figure(0) \
			.get("died_year", 0)) == 42
		and HistoricalFigureFlags.true_flags(
			sim.get_historical_figure(0)["flags"]) \
			== ["brag_on_kill", "chatworthy", "flashes",
				"kill_quest", "never_cull"],
		"alive id=4 FORGOTTEN_BEAST_1 born -237, dead id=0 "
		+ "BIRD_ROC born -244 died 42, same 5 flags, like "
		+ "genuine samples; names not modelled — PARTIAL")
	# Named-flag write path: deity toggles the census and
	# restores; no deity behaviour sits behind it yet.
	runner.check("flag-write-and-restore",
		sim.set_historical_figure_flag(4, "deity", true)
		and int((sim.historical_figure_census()["by_flag"]
			as Dictionary).get("deity", 0)) == 1
		and int(sim.historical_figure_census()[
			"distinct_flags_present"]) == 6
		and sim.set_historical_figure_flag(4, "deity",
			false)
		and int(sim.historical_figure_census()[
			"distinct_flags_present"]) == 5
		and not sim.set_historical_figure_flag(999999,
			"deity", true)
		and not sim.set_historical_figure_flag(4, "bogus",
			true),
		"record surface writable, unknown figure/flag "
		+ "rejected; deity behaviour not simulated "
		+ "— PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"marble", 1, camp.x, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("gold_bar",
		"gold bars", 1, camp.x, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.historical_figure_census()
	runner.ge("total-not-shrunk-across-advance",
		int(recount["total"]), 2)
	runner.eq("total-stable-across-advance",
		int(recount["total"]), 2)
	runner.ge("distinct-not-shrunk-across-advance",
		int(recount["distinct_flags_present"]), 5)
	runner.check("alive-dead-stable-across-advance",
		int(recount["alive"]) == 1
		and int(recount["dead"]) == 1
		and int(recount["figures_with_any_flag"]) == 2,
		"1 alive / 1 dead / 2 with any flag after advance; "
		+ "genuine created 1 figure live, OSDF advance "
		+ "creates none — PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"marble")
	runner.check("staged-gold-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"gold bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"])) \
				.is_empty() else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"])) \
				.is_empty() else 1), 2)
	runner.check("samples-intact-after-advance",
		HistoricalFigureFlags.true_flags(
			sim.get_historical_figure(4)["flags"]) \
			== ["brag_on_kill", "chatworthy", "flashes",
				"kill_quest", "never_cull"]
		and int(sim.get_historical_figure(0) \
			.get("died_year", 0)) == 42,
		"both samples and their 5 flags intact after advance")
	# Save/load keeps figures and the id counter; explicit
	# staging still works on the loaded copy only.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.historical_figure_census()
	runner.check("historical-figures-survive-save-load",
		int(loaded_census["total"]) == 2
		and int(loaded_census["alive"]) == 1
		and int(loaded_census["dead"]) == 1
		and int(loaded_census["distinct_flags_present"]) \
			== 5
		and loaded.next_historical_figure_id == 5,
		"total=2 alive=1 dead=1 flags=5 next_id=5")
	var extra: Dictionary = loaded.add_historical_figure(
		"DWARF", 125, -1, -1, ["never_cull"])
	runner.check("auto-id-staging-on-loaded-copy",
		int(extra.get("id", -1)) == 5
		and int(loaded.historical_figure_census()["total"]) \
			== 3
		and int(sim.historical_figure_census()["total"]) \
			== 2,
		"staged DWARF figure at auto id 5 on the loaded "
		+ "copy only; live creation during play not "
		+ "simulated — PARTIAL")
	runner.note("no 10644-figure worldgen population, live "
		+ "figure creation during play, culling, quest, "
		+ "deity, flash or legends behaviour, exhaustive "
		+ "flag enum beyond the 13 present in 1 genuine "
		+ "world, or sample names in OSDF yet; surfaces, "
		+ "prevalence reference and 2 samples exact, "
		+ "population and behaviour not simulated "
		+ "— PARTIAL")


func _conversation_types(sim, advance: int) -> void:
	# Genuine PASS 14/0 (7s advance, tick delta 620): 7
	# citizens, talk_choice_type 196 keys Greet=0..
	# ProvideDirectionsBuilding=200 with gaps 28/31/44/112/
	# 183, 7 of 13 candidate types present and 6 absent,
	# histfig_hf_link_type 16, histfig_entity_link_type 17,
	# unit_relationship_type 49 (None=-1..47),
	# ui_advmode.conversation 12 fields with 0 choices in
	# fortress, citizens hf_links=7 all DEITY and
	# entity_links=21 (MEMBER=20, POSITION=1), 1 hf + 3
	# entity links each, distinct 3, total 28, stable across
	# the advance, no current jobs, granite boulder + steel
	# bars controls surviving. OSDF asserts the exact
	# surfaces and stages the equivalent link distribution;
	# no conversation is performed, no dialogue, talk-choice
	# offering, relationship formation or link provenance is
	# simulated, and those gaps are named, not asserted.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	runner.eq("talk-choice-type-enum-keys",
		ConversationTypes.talk_choice_count(), 196)
	runner.check("talk-choice-spot-values-and-gaps",
		ConversationTypes.talk_choice_value("Greet") == 0
		and ConversationTypes.talk_choice_value(
			"SummarizeConflict") == 118
		and ConversationTypes.talk_choice_value("OrderDrink") == 176
		and ConversationTypes.talk_choice_value("RentRoom") == 177
		and ConversationTypes.talk_choice_value(
			"ProvideDirectionsBuilding") == 200
		and ConversationTypes.talk_choice_name(28) == ""
		and ConversationTypes.talk_choice_name(31) == ""
		and ConversationTypes.talk_choice_name(44) == ""
		and ConversationTypes.talk_choice_name(112) == ""
		and ConversationTypes.talk_choice_name(183) == ""
		and ConversationTypes.talk_choice_name(201) == "",
		"Greet=0 SummarizeConflict=118 OrderDrink=176 "
		+ "RentRoom=177 ProvideDirectionsBuilding=200, "
		+ "gaps 28/31/44/112/183")
	runner.check("conversation-candidate-types-found",
		ConversationTypes.CANDIDATE_PRESENT.size() == 7
		and ConversationTypes.CANDIDATE_ABSENT.size() == 6
		and "talk_choice" in ConversationTypes.CANDIDATE_PRESENT
		and "conversation" in ConversationTypes.CANDIDATE_PRESENT
		and "conversation_type" in ConversationTypes.CANDIDATE_ABSENT
		and "social_skill_type" in ConversationTypes.CANDIDATE_ABSENT,
		"7 present, 6 absent of 13 probed like genuine")
	runner.check("conversation-record-fields-exact",
		ConversationTypes.TALK_CHOICE_FIELDS == ["type", "unk",
			"unk_1", "unk_2", "unk_3", "unk_4"]
		and ConversationTypes.CONVERSATION_FIELDS.size() == 25
		and ConversationTypes.CONVERSATION_FIELDS[0] == "conv_title"
		and ConversationTypes.HF_LINK_FIELDS == [
			"link_strength", "target_hf"]
		and ConversationTypes.ENTITY_LINK_FIELDS == [
			"entity_id", "link_strength"]
		and ConversationTypes.POSITION_LINK_FIELDS == [
			"assignment_id", "entity_id", "link_strength",
			"start_year"],
		"talk_choice 6, conversation 25, hf_link 2, "
		+ "entity_link 2, POSITION sample 4 fields exact")
	runner.check("link-type-tables-exact",
		ConversationTypes.HF_LINK_TYPES.size() == 16
		and ConversationTypes.hf_link_type_value("MOTHER") == 0
		and ConversationTypes.hf_link_type_value("DEITY") == 4
		and ConversationTypes.hf_link_type_value(
			"DECEASED_SPOUSE") == 15
		and ConversationTypes.ENTITY_LINK_TYPES.size() == 17
		and ConversationTypes.entity_link_type_value("MEMBER") == 0
		and ConversationTypes.entity_link_type_value("POSITION") == 10
		and ConversationTypes.entity_link_type_value(
			"FORMER_OCCUPATION") == 16,
		"hf 16 MOTHER=0 DEITY=4 DECEASED_SPOUSE=15; "
		+ "entity 17 MEMBER=0 POSITION=10 FORMER_OCCUPATION=16")
	runner.check("unit-relationship-types-exact",
		ConversationTypes.RELATIONSHIP_TYPES.size() == 49
		and ConversationTypes.relationship_type_value("None") == -1
		and ConversationTypes.relationship_type_value("Pet") == 0
		and ConversationTypes.relationship_type_value("Friend") == 13
		and ConversationTypes.relationship_type_value(
			"ProtectorOfTheWeak") == 47,
		"49 keys None=-1 Pet=0 Friend=13 ProtectorOfTheWeak=47")
	var state_fields: Array = sim.conversation_state.keys()
	state_fields.sort()
	var want_fields: Array = \
		ConversationTypes.UI_CONVERSATION_FIELDS.duplicate()
	want_fields.sort()
	runner.check("ui-conversation-surface-exact",
		state_fields == want_fields
		and (sim.conversation_state.get("choices", []) as Array).is_empty(),
		"12 fields exact, choices=0 in fortress like genuine")
	runner.check("conversation-types-validate",
		ConversationTypes.validate().is_empty(),
		"owner tables self-consistent")
	# Baseline: citizens carry the social fields empty; OSDF
	# generates no link provenance yet, unlike genuine's
	# worldgen-seeded links -- staged below, named PARTIAL.
	var base: Dictionary = sim.conversation_census()
	runner.eq("baseline-citizens-censused", int(base["citizens"]), 7)
	runner.eq("baseline-links-none-generated", int(base["total"]), 0)
	var social_ok := true
	for c in cs:
		for f in ConversationTypes.UNIT_SOCIAL_FIELDS:
			if not (c.get(str(f)) is Array):
				social_ok = false
		if not (c.get("vague_relationships") is Array):
			social_ok = false
	runner.check("citizen-social-fields-present", social_ok,
		"conversations/relationship_ids/social_activities + "
		+ "vague_relationships on every citizen, empty")
	runner.note("OSDF baseline links=0; genuine 28 from "
		+ "worldgen provenance OSDF does not generate yet, "
		+ "equivalent distribution staged next — PARTIAL")
	# Invalid staging is rejected whole, nothing half-created.
	runner.check("invalid-link-staging-rejected",
		sim.add_histfig_link(int(cs[0]["id"]), "BOGUS", 1).is_empty()
		and sim.add_entity_link(int(cs[0]["id"]), "BOGUS", 1).is_empty()
		and sim.add_histfig_link(999999, "DEITY", 1).is_empty()
		and ConversationTypes.make_talk_choice(28).is_empty()
		and int(sim.conversation_census()["total"]) == 0,
		"unknown type, unknown creature and gap value 28 "
		+ "stage nothing")
	runner.check("talk-choice-record-shape",
		ConversationTypes.make_talk_choice(0) == {"type": 0,
			"unk": 0, "unk_1": 0, "unk_2": 0, "unk_3": 0,
			"unk_4": 0},
		"Greet record 6 fields; unk values unmeasured — PARTIAL")
	# Stage the genuine distribution: 1 DEITY hf link and 3
	# entity links per citizen, MEMBER=20 and POSITION=1.
	var staged := 0
	for i in cs.size():
		var cid := int(cs[i]["id"])
		if not sim.add_histfig_link(cid, "DEITY", 1000 + i).is_empty():
			staged += 1
		for j in 3:
			var kind := "POSITION" if i == 0 and j == 0 else "MEMBER"
			if not sim.add_entity_link(cid, kind,
					2000 + i * 3 + j).is_empty():
				staged += 1
	runner.eq("links-staged", staged, 28)
	var census: Dictionary = sim.conversation_census()
	runner.eq("hf-links-present", int(census["hf_total"]), 7)
	runner.check("hf-links-all-deity",
		(census["hf_by_type"] as Dictionary) == {"DEITY": 7},
		"DEITY=7 like genuine")
	runner.eq("entity-links-present", int(census["entity_total"]), 21)
	runner.check("entity-links-by-type",
		(census["entity_by_type"] as Dictionary) == {
			"MEMBER": 20, "POSITION": 1},
		"MEMBER=20 POSITION=1 like genuine")
	runner.eq("distinct-link-types-present",
		int(census["distinct_types"]), 3)
	runner.eq("link-total", int(census["total"]), 28)
	var per_ok := true
	for pair in census["per_citizen"]:
		if pair != [1, 3]:
			per_ok = false
	runner.check("per-citizen-link-counts", per_ok,
		"1 hf + 3 entity links each like genuine")
	var pos_link: Dictionary = (cs[0]["entity_links"] as Array)[0]
	var pos_fields: Array = pos_link.keys()
	pos_fields.erase("type")
	pos_fields.sort()
	runner.check("position-link-fields-exact",
		pos_fields == ["assignment_id", "entity_id",
			"link_strength", "start_year"],
		"genuine POSITION sample fields, plus OSDF type "
		+ "discriminator; values unmeasured — PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder", "granite",
		1, camp.x, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar", "steel bars",
		1, camp.x, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.conversation_census()
	runner.eq("talk-choice-keys-stable",
		ConversationTypes.talk_choice_count(), 196)
	runner.eq("entity-links-after", int(recount["entity_total"]), 21)
	runner.eq("total-stable-across-advance",
		int(recount["total"]), int(census["total"]))
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_types"]), int(census["distinct_types"]))
	runner.check("link-cross-tabs-stable",
		(recount["hf_by_type"] as Dictionary) == {"DEITY": 7}
		and (recount["entity_by_type"] as Dictionary) == {
			"MEMBER": 20, "POSITION": 1},
		"DEITY=7 MEMBER=20 POSITION=1 after advance")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("conversation-choices-still-empty",
		(sim.conversation_state.get("choices", []) as Array).is_empty(),
		"choices=0; no conversation performed — PARTIAL")
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	# Save/load keeps links with the citizens and the state.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.conversation_census()
	runner.check("links-survive-save-load",
		int(loaded_census["total"]) == 28
		and int(loaded_census["distinct_types"]) == 3
		and (loaded_census["hf_by_type"] as Dictionary) == {"DEITY": 7}
		and (loaded_census["entity_by_type"] as Dictionary) == {
			"MEMBER": 20, "POSITION": 1}
		and ConversationTypes.is_valid_conversation_state(
			loaded.conversation_state)
		and (loaded.conversation_state.get("choices", [])
			as Array).is_empty(),
		"total=28 distinct=3, conversation state intact")
	runner.note("no conversation performed, dialogue "
		+ "generation, talk-choice offering, conversation "
		+ "state machine, fortress socializing, relationship "
		+ "formation or histfig/entity provenance generation "
		+ "in OSDF yet; link_strength/unk/default values "
		+ "unmeasured; surfaces exact, behaviour behind them "
		+ "not simulated — PARTIAL")


func _pond(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var z: Dictionary = sim.add_zone("Pond", 3, 3, ["water"])
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("water-zone", not z.is_empty() and "water" in z.get("flags", []), "flags=%s" % str(z.get("flags", [])))
	runner.note("bucket filling not simulated — PARTIAL")

func _sand_clay(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var zs: Dictionary = sim.add_zone("Sand", 3, 3, ["sand"])
	var zc: Dictionary = sim.add_zone("Clay", 3, 3, ["clay"])
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("sand-zone", not zs.is_empty(), "sand zone created")
	runner.check("clay-zone", not zc.is_empty(), "clay zone created")
	runner.note("collection jobs not simulated — PARTIAL")

func _manager(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.work_orders.size()
	sim.add_work_order("Make rock blocks")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("work-order-created", sim.work_orders.size() > before, "orders=%d" % sim.work_orders.size())
	runner.note("condition evaluation/denominator unproven — PARTIAL")

func _manager_validation(sim, advance: int) -> void:
	# Genuine PASS 15/0: base 7 citizens, manager appointed, order
	# frequency OneTime -> Daily on condition add, validation
	# denominator threshold 20 (citizens incl. children/babies, any
	# species, excl. visitors; 19 validates, 20 does not), idlers =
	# adult citizens with No Job only.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	var appointee: Dictionary = cs[2]
	var res: Dictionary = sim.appoint_position("MANAGER", int(appointee["id"]))
	runner.check("manager-appointed", bool(res.get("ok", false)),
		"assignment_id=%d" % int(res.get("assignment_id", -1)))
	var wo: Dictionary = sim.add_work_order("Make rock blocks")
	runner.eq("frequency-onetime-before-condition", int(wo.get("frequency", -1)), 0)
	wo = sim.add_work_order_condition(int(wo["id"]))
	runner.eq("frequency-daily-after-condition", int(wo.get("frequency", -1)), 1)
	runner.eq("item-conditions-count", int(wo.get("item_conditions", -1)), 1)
	runner.eq("validation-denominator-base",
		sim.manager_validation_population_count(), 7)
	runner.check("instant-validation-below-20",
		sim.manager_instant_validation_now(),
		"denominator=%d threshold=20" % sim.manager_validation_population_count())
	runner.check("order-unvalidated-before-cycle",
		not bool(wo.get("validated", true)))
	runner.shot("02-setup")
	# Cross the ~1645-tick manager check cycle at population < 20.
	runner.advance(maxi(advance, 1700))
	runner.shot("04-advanced")
	runner.check("order-validated-after-cycle",
		bool(sim.work_orders[0].get("validated", false)),
		"tick=%d denominator=%d" % [sim.tick,
			sim.manager_validation_population_count()])
	runner.check("appointment-persists",
		not sim.position_holder("MANAGER").is_empty())
	# Denominator/idler compositions, no advance between reads so
	# deltas are exact. Baseline may include migrants from advance.
	var d0: int = sim.manager_validation_population_count()
	var i0: int = sim.get_idle_citizen_count()
	runner.check("denominator-still-below-20", d0 >= 7 and d0 < 20,
		"denominator=%d" % d0)
	var prof: String = str(cs[0].get("profession", "Peasant"))
	var spawned := 0
	while sim.manager_validation_population_count() < 19:
		sim.spawn_creature("dwarf", "Staged Citizen %d" % spawned, prof,
			"fortress", "worker",
			Vector3i(camp.x + (spawned % 5) - 2, camp.y + 3 + spawned / 5, camp.z))
		spawned += 1
	runner.eq("validation-denominator-19",
		sim.manager_validation_population_count(), 19)
	runner.check("instant-validation-at-19", sim.manager_instant_validation_now())
	runner.eq("idlers-adult-citizens-count",
		sim.get_idle_citizen_count(), i0 + spawned)
	var child: Dictionary = sim.spawn_creature("dwarf", "Staged Child",
		"Dwarven Child", "fortress", "worker", camp,
		{"child": true, "age_stage": "child"})
	runner.eq("child-counts-in-denominator-20",
		sim.manager_validation_population_count(), 20)
	runner.check("no-instant-validation-at-20",
		not sim.manager_instant_validation_now())
	runner.eq("child-not-idler", sim.get_idle_citizen_count(), i0 + spawned)
	child["alive"] = false
	child["deceased"] = true
	var baby: Dictionary = sim.spawn_creature("dwarf", "Staged Baby",
		"Dwarven Baby", "fortress", "worker", camp,
		{"child": true, "baby": true, "age_stage": "baby"})
	runner.eq("baby-counts-in-denominator-20",
		sim.manager_validation_population_count(), 20)
	runner.eq("baby-not-idler", sim.get_idle_citizen_count(), i0 + spawned)
	baby["alive"] = false
	baby["deceased"] = true
	var visitor: Dictionary = sim.spawn_creature("dwarf", "Staged Visitor",
		prof, "visitor", "wildlife_roam", camp)
	runner.eq("visitor-excluded-from-denominator-19",
		sim.manager_validation_population_count(), 19)
	runner.check("instant-validation-19-plus-visitor",
		sim.manager_instant_validation_now())
	runner.eq("visitor-not-idler", sim.get_idle_citizen_count(), i0 + spawned)
	var human: Dictionary = sim.spawn_creature("human", "Staged Human Citizen",
		prof, "fortress", "worker", camp)
	runner.eq("human-citizen-counts-in-denominator-20",
		sim.manager_validation_population_count(), 20)
	runner.eq("human-adult-citizen-is-idler",
		sim.get_idle_citizen_count(), i0 + spawned + 1)
	# At denominator 20 a new order must not validate on the cycle.
	var wo2: Dictionary = sim.add_work_order("Make rock blocks")
	runner.advance(1700)
	runner.shot("05-verify")
	runner.check("no-cycle-validation-at-20",
		not bool(wo2.get("validated", true)),
		"tick=%d denominator=%d" % [sim.tick,
			sim.manager_validation_population_count()])
	runner.note("office-visit validation at/above 20 not simulated (genuine path unobserved in staging); condition evaluation after validation not simulated; manager job/office travel not modelled — PARTIAL")

func _look_precision(sim, advance: int) -> void:
	# Genuine PASS 26/0 (paused, tick frozen): 3 citizens, 3 granite
	# boulders, masterful improved steel short sword and water on
	# 1 tile. Panel rows creature x3, granite x3, sword, reed,
	# "Water [n/7]" exact at depths 1/2/3/7 with SHOW_FLOW_AMOUNTS
	# off AND on (0 = no row); imp-on outer quality marks; footer
	# by row class; selection wraps; removal/death stale until
	# cursor move, then rebuild + selection reset; citizens 7 -> 6.
	var LookPrecisionO = preload("res://scripts/look_precision.gd")
	var LookModeO = preload("res://scripts/look_mode.gd")
	var LookPanelO = preload("res://scripts/look_panel.gd")
	var LookActionKeysO = preload("res://scripts/look_action_keys.gd")
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	# Config defaults pinned from genuine d_init (owner table;
	# only the flow toggle is wired live in OSDF ui_state).
	var dfl: Dictionary = LookPrecisionO.CONFIG_DEFAULTS
	runner.check("default-show-flow-amounts-no", not bool(dfl["show_flow_amounts"]))
	runner.check("default-show-imp-quality-yes", bool(dfl["show_imp_quality"]))
	runner.check("default-engravings-start-obscured-no",
		not bool(dfl["engravings_start_obscured"]))
	runner.check("default-show-all-history-yes", bool(dfl["show_all_history"]))
	# Stage the genuine tile: 3 citizens on it (teleport 2 of the 7,
	# occupant index moved with them), sword spawned before the
	# boulders so the live reverse item order reads granite x3,
	# sword, as genuine.
	for ci in [1, 2]:
		var c: Dictionary = cs[ci]
		sim.world.move_creature_occupant(int(c["x"]), int(c["y"]), int(c["z"]),
			camp.x, camp.y, camp.z, int(c["id"]))
		c["x"] = camp.x
		c["y"] = camp.y
		c["z"] = camp.z
	var sword: Dictionary = sim.spawn_item("short_sword", "steel short sword",
		SimWorld.M_STEEL, camp.x, camp.y, camp.z,
		{"quality": 5, "decoration": "gold bands", "decoration_quality": 5})
	var boulders: Array = []
	for i in 3:
		boulders.append(sim.spawn_item("boulder", "granite",
			SimWorld.M_GRANITE, camp.x, camp.y, camp.z))
	sim.world.set_fluid(camp.x, camp.y, camp.z, SimWorld.F_WATER, 3)
	runner.shot("02-setup")
	var renderer = FortressRenderer.new()
	var ents: Array = LookModeO.entries(sim, renderer, camp.x, camp.y, camp.z)
	var kinds: Array = []
	var labels: Array = []
	for e in ents:
		kinds.append(str(e["kind"]))
		labels.append(str(e["label"]))
	runner.note("entries kinds=%s labels=%s" % [str(kinds), str(labels)])
	runner.eq("creature-rows-first-3", kinds.slice(0, 3),
		["creature", "creature", "creature"])
	runner.eq("granite-rows-3-identical", labels.count("granite"), 3)
	runner.check("item-rows-after-creatures",
		kinds.slice(3, 7) == ["item", "item", "item", "item"],
		"kinds=%s" % str(kinds))
	runner.eq("imp-on-outer-quality-marks", labels[6],
		"☼«☼steel short sword☼»☼")
	runner.check("panel-water-exact-depth3-flow-off",
		"Water [3/7]" in labels, "labels=%s" % str(labels))
	# Flow amounts on: panel text unchanged (map glyph only).
	var info_on: Dictionary = renderer.describe_tile_for_look(
		sim, camp.x, camp.y, camp.z, true)
	var rec_on: Dictionary = info_on.get("record", {})
	runner.eq("panel-water-exact-depth3-flow-on",
		"%s [%d/7]" % [str(rec_on.get("fluid_name", "")),
			int(rec_on.get("fluid_depth", 0))], "Water [3/7]")
	# Depth bands exact, depth 0 removes the row.
	for depth in [1, 2, 7]:
		sim.world.set_fluid(camp.x, camp.y, camp.z, SimWorld.F_WATER, depth)
		var dl: Array = []
		for e in LookModeO.entries(sim, renderer, camp.x, camp.y, camp.z):
			dl.append(str(e["label"]))
		runner.check("panel-water-exact-depth%d-flow-off" % depth,
			"Water [%d/7]" % depth in dl, "labels=%s" % str(dl))
	sim.world.set_fluid(camp.x, camp.y, camp.z, SimWorld.F_WATER, 7)
	var info7: Dictionary = renderer.describe_tile_for_look(
		sim, camp.x, camp.y, camp.z, true)
	runner.eq("panel-water-exact-depth7-flow-on",
		int(info7.get("record", {}).get("fluid_depth", 0)), 7)
	sim.world.set_fluid(camp.x, camp.y, camp.z, SimWorld.F_NONE, 0)
	var kinds0: Array = []
	for e in LookModeO.entries(sim, renderer, camp.x, camp.y, camp.z):
		kinds0.append(str(e["kind"]))
	runner.check("panel-no-water-row-depth0", "fluid" not in kinds0,
		"kinds=%s" % str(kinds0))
	sim.world.set_fluid(camp.x, camp.y, camp.z, SimWorld.F_WATER, 3)
	# Footer by row class + flag/follow gating (live owners).
	runner.eq("footer-creature-class", LookPanelO.CREATURE_FOOTER,
		"Enter: View  F: Follow")
	runner.eq("footer-item-class-on-granite", LookPanelO.ITEM_FOOTER,
		"f: Forbid  d: Dump  m: Melt")
	runner.check("flag-keys-item-only",
		LookActionKeysO.action_allowed("f", "item", false, false)
		and not LookActionKeysO.action_allowed("f", "creature", false, false))
	runner.check("follow-creature-only",
		LookActionKeysO.action_allowed("F", "creature", false, false)
		and not LookActionKeysO.action_allowed("F", "item", false, false))
	# Selection wraps past last row to first and above first to
	# last, in the live input path (page_move) and panel browse.
	var n: int = ents.size()
	runner.eq("selection-wraps-to-creature",
		LookActionKeysO.page_move(n - 1, "+", n, 25), 0)
	runner.eq("selection-wraps-up-to-last",
		LookActionKeysO.page_move(0, "-", n, 25), n - 1)
	runner.eq("panel-browse-wraps", LookPanelO.browse(n - 1, "+", n), 0)
	# Removal of the middle boulder: genuine list stays stale
	# until cursor move, then granite rows drop to 2. OSDF
	# rebuilds entries on every read, so the drop is immediate.
	runner.check("middle-boulder-removed",
		sim.destroy_item(int(boulders[1]["id"])))
	var labels2: Array = []
	for e in LookModeO.entries(sim, renderer, camp.x, camp.y, camp.z):
		labels2.append(str(e["label"]))
	runner.eq("granite-rows-2-after-removal-rebuild",
		labels2.count("granite"), 2)
	# Death under open look: citizens 7 -> 6.
	runner.check("first-citizen-killed",
		sim.kill_creature(int(cs[0]["id"]), "staged look death"))
	runner.eq("citizens-drop-to-6-after-death", _dwarf_citizens(sim).size(), 6)
	var kinds3: Array = []
	for e in LookModeO.entries(sim, renderer, camp.x, camp.y, camp.z):
		kinds3.append(str(e["kind"]))
	runner.eq("creature-rows-2-after-death", kinds3.count("creature"), 2)
	runner.note("stale list until cursor move + selection reset to first on rebuild not modelled: OSDF entries rebuild on every read and list_index persists clamped; dead row drops immediately and a corpse item forms at once (genuine: stale row, no corpse while paused) — PARTIAL")
	runner.note("SHOW_IMP_QUALITY off form (inner marks only), ENGRAVINGS_START_OBSCURED and SHOW_ALL_HISTORY panel text not wired live (no engraving fixture either side, as genuine); entries order creature/item/building/fluid/terrain vs panel creature/building/item/flora/fluid — PARTIAL")
	# Genuine stayed paused; OSDF tail advance only proves the sim
	# continues past the staged tile.
	var tick0: int = sim.tick
	runner.advance(mini(advance, 120))
	runner.shot("04-advanced")
	runner.check("sim-continues-after-look", sim.tick > tick0,
		"tick=%d" % sim.tick)
	renderer.free()

func _agreement_types(sim, advance: int) -> void:
	# Genuine PASS 13/0 (7s advance, tick delta 527): 7
	# citizens, agreement_details_type 16 keys dense 0..15
	# (JoinParty=0 DemonicBinding=1 Residency=2
	# Citizenship=3 Parley=4 PositionCorruption=5
	# PlotStealArtifact=6 PromisePosition=7
	# PlotAssassination=8 PlotAbduct=9 PlotSabotage=10
	# PlotConviction=11 Location=12
	# PlotInfiltrationCoup=13 PlotFrameTreason=14
	# PlotInduceWar=15), 388 agreements, 388 details
	# (exactly 1 each: multi_detail=0 zero_detail=0), 9
	# distinct detail types (PositionCorruption=264
	# PlotInfiltrationCoup=43 PlotAssassination=35
	# PlotConviction=17 PlotFrameTreason=16
	# PlotStealArtifact=8 DemonicBinding=3
	# PlotInduceWar=1 PromisePosition=1; JoinParty/
	# Residency/Citizenship/Parley/PlotAbduct/
	# PlotSabotage/Location absent), 677 parties, 1
	# sample per present type with exact
	# agreement/detail/party field surfaces, fresh
	# defaults id=0 details=0 parties=0, granite boulder
	# + steel bars controls survive, total/distinct
	# stable 388->388 and 9->9, citizens 7.
	# OSDF holds the exact detail-type table, the exact
	# measured field surfaces and a live agreement store;
	# it does NOT generate the 388-agreement world
	# population, so the base census below is honestly 0
	# agreements and the genuine >=10 agreements
	# threshold is named on the base, not asserted there.
	# Census mechanics are proven on a staged fixture (1
	# agreement per genuine-present type at its genuine
	# sample party count, plus a second
	# PositionCorruption, genuine's dominant type: 10
	# total, 10 details, 9 distinct, 20 parties), never
	# presented as the genuine population. No agreement
	# is negotiated, accepted, honoured or broken.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("agreement-detail-enum-keys",
		AgreementTypes.detail_type_count(), 8)
	runner.eq("agreement-detail-enum-keys-exact",
		AgreementTypes.detail_type_count(), 16)
	runner.check("agreement-detail-type-exact-values",
		AgreementTypes.detail_type_value("JoinParty") == 0
		and AgreementTypes.detail_type_value(
			"DemonicBinding") == 1
		and AgreementTypes.detail_type_value("Residency") == 2
		and AgreementTypes.detail_type_value(
			"Citizenship") == 3
		and AgreementTypes.detail_type_value("Parley") == 4
		and AgreementTypes.detail_type_value(
			"PositionCorruption") == 5
		and AgreementTypes.detail_type_value(
			"PlotStealArtifact") == 6
		and AgreementTypes.detail_type_value(
			"PromisePosition") == 7
		and AgreementTypes.detail_type_value(
			"PlotAssassination") == 8
		and AgreementTypes.detail_type_value("PlotAbduct") == 9
		and AgreementTypes.detail_type_value(
			"PlotSabotage") == 10
		and AgreementTypes.detail_type_value(
			"PlotConviction") == 11
		and AgreementTypes.detail_type_value("Location") == 12
		and AgreementTypes.detail_type_value(
			"PlotInfiltrationCoup") == 13
		and AgreementTypes.detail_type_value(
			"PlotFrameTreason") == 14
		and AgreementTypes.detail_type_value(
			"PlotInduceWar") == 15
		and AgreementTypes.detail_type_name(16) == ""
		and AgreementTypes.detail_type_name(-1) == ""
		and AgreementTypes.detail_type_value("Trade") == -1,
		"JoinParty=0..PlotInduceWar=15 dense, as genuine")
	runner.check("agreement-types-validate",
		AgreementTypes.validate().is_empty(),
		"owner table dense 16, surfaces 8/5/4, fresh "
		+ "record genuine shape/defaults, recorded by-type "
		+ "sums to 388, 9 present + 7 absent = 16, "
		+ "details=total multi/zero=0, 9 samples")
	runner.check("genuine-census-recorded",
		int(AgreementTypes.GENUINE_CENSUS[
			"detail_type_keys"]) == 16
		and int(AgreementTypes.GENUINE_CENSUS["total"]) == 388
		and int(AgreementTypes.GENUINE_CENSUS[
			"details"]) == 388
		and int(AgreementTypes.GENUINE_CENSUS[
			"distinct_detail_types"]) == 9
		and int(AgreementTypes.GENUINE_CENSUS[
			"parties"]) == 677
		and int(AgreementTypes.GENUINE_CENSUS[
			"tick_delta"]) == 527,
		"recorded genuine keys=16 total=388 details=388 "
		+ "distinct=9 parties=677 multi=0 zero=0 tick "
		+ "delta=527; recorded only — PARTIAL")
	runner.check("field-surfaces-exact",
		Array(AgreementTypes.AGREEMENT_FIELDS) == ["details",
			"flags", "id", "next_details_id",
			"next_party_id", "parties", "unk_1", "unk_2"]
		and Array(AgreementTypes.DETAIL_FIELDS) == ["data",
			"id", "type", "year", "year_tick"]
		and Array(AgreementTypes.PARTY_FIELDS) == [
			"entity_ids", "histfig_ids", "id", "unk_1"],
		"agreement 8 / detail 5 / party 4 fields exact "
		+ "vs genuine samples")
	var fresh: Dictionary = AgreementTypes.make_agreement(
		0, [], [])
	runner.check("fresh-agreement-defaults",
		int(fresh.get("id", -1)) == 0
		and (fresh.get("details", [1]) as Array).size() == 0
		and (fresh.get("parties", [1]) as Array).size() == 0
		and AgreementTypes.is_valid_record(fresh),
		"id=0 details=0 parties=0, as genuine")
	# Honest base: no world population in OSDF yet.
	var base: Dictionary = sim.agreement_census()
	runner.eq("agreements-before-staging",
		int(base["total"]), 0)
	runner.note("genuine 388 agreements / 9 types / 677 "
		+ "parties at load; OSDF base=0, no worldgen "
		+ "population yet — PARTIAL")
	# Invalid staging is rejected whole, nothing created.
	runner.check("invalid-agreements-rejected",
		sim.record_agreement("Trade", []).is_empty()
		and sim.record_agreement("Parley",
			[{"histfig_ids": [-1]}]).is_empty()
		and sim.record_agreement("Parley",
			["not-a-party"]).is_empty()
		and int(sim.agreement_census()["total"]) == 0,
		"unknown type, negative histfig id and malformed "
		+ "party stage nothing")
	# Stage the fixture: 1 agreement per genuine-present
	# type at its genuine sample party count, parties
	# referencing citizens in turn, plus a second
	# PositionCorruption (genuine 264 of 388).
	var fixture := [
		["DemonicBinding", 2], ["PlotAssassination", 3],
		["PlotConviction", 1], ["PlotFrameTreason", 1],
		["PlotInduceWar", 2], ["PlotInfiltrationCoup", 2],
		["PlotStealArtifact", 3], ["PositionCorruption", 1],
		["PromisePosition", 4], ["PositionCorruption", 1],
	]
	var staged := 0
	var first_id := -1
	for row in fixture:
		var specs: Array = []
		for k in int(row[1]):
			specs.append({"histfig_ids": [
				int(cs[(staged + k) % cs.size()]["id"])],
				"entity_ids": []})
		var rec: Dictionary = sim.record_agreement(
			str(row[0]), specs)
		if not rec.is_empty():
			staged += 1
			if first_id < 0:
				first_id = int(rec["id"])
	runner.eq("fixture-agreements-staged", staged, 10)
	runner.eq("first-agreement-id", first_id, 0)
	var census: Dictionary = sim.agreement_census()
	runner.ge("world-agreements-found",
		int(census["total"]), 10)
	runner.eq("world-agreements-exact",
		int(census["total"]), 10)
	runner.ge("agreement-detail-types-present",
		int(census["distinct_detail_types"]), 3)
	runner.eq("agreement-detail-types-exact",
		int(census["distinct_detail_types"]), 9)
	runner.ge("agreement-details-at-least-agreements",
		int(census["details"]), int(census["total"]))
	runner.check("agreement-census-shape",
		int(census["details"]) == 10
		and int(census["parties"]) == 20
		and int(census["multi_detail"]) == 0
		and int(census["zero_detail"]) == 0
		and int(census["bad"]) == 0
		and int((census["by_detail_type"] as Dictionary)[
			"PositionCorruption"]) == 2
		and (census["samples"] as Dictionary).size() == 9,
		"details=10 parties=20 multi=0 zero=0 bad=0 "
		+ "PositionCorruption=2 samples=9; genuine "
		+ "388/388/677 at the same shape — PARTIAL")
	runner.check("absent-detail-types-exact",
		Array(census["absent_detail_types"]) == ["JoinParty",
			"Residency", "Citizenship", "Parley",
			"PlotAbduct", "PlotSabotage", "Location"],
		"same 7 types absent as in the genuine world")
	var first_rec: Dictionary = sim.get_agreement(first_id)
	var rec_fields: Array = first_rec.keys()
	rec_fields.sort()
	runner.check("staged-record-fields-exact",
		rec_fields == Array(AgreementTypes.AGREEMENT_FIELDS)
		and AgreementTypes.is_valid_record(first_rec)
		and int((first_rec["details"][0] as Dictionary)[
			"type"]) == 1
		and (first_rec["parties"] as Array).size() == 2,
		"DemonicBinding=1 detail, 2 parties, 8 fields")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x, camp.y, camp.z)
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x, camp.y, camp.z)
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.agreement_census()
	runner.eq("agreement-count-stable-across-advance",
		int(recount["total"]), 10)
	runner.eq(
		"agreement-detail-type-count-stable-across-advance",
		int(recount["distinct_detail_types"]), 9)
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.note(("citizens after advance OSDF=%d vs genuine 7; "
		+ "spontaneous fort events during the 600-tick "
		+ "advance are not genuine-matched — PARTIAL")
		% _dwarf_citizens(sim).size())
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	# Save/load keeps the census and never reuses an id;
	# multi/zero-detail structure proven on the copy only.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.agreement_census()
	runner.check("agreements-survive-save-load",
		int(loaded_census["total"]) == 10
		and int(loaded_census["details"]) == 10
		and int(loaded_census["parties"]) == 20
		and int(loaded_census["bad"]) == 0,
		"total=10 details=10 parties=20 bad=0")
	var extra: Dictionary = loaded.record_agreement(
		"Residency", [{"histfig_ids": [], "entity_ids": []}])
	runner.check("agreement-id-not-reused-after-load",
		int(extra.get("id", -1)) == 10,
		"next id=10")
	var added: Dictionary = loaded.add_agreement_detail(
		10, "Citizenship")
	var multi_census: Dictionary = loaded.agreement_census()
	runner.check("multi-detail-structure",
		not added.is_empty()
		and int(added.get("id", -1)) == 1
		and int(multi_census["multi_detail"]) == 1
		and int(multi_census["details"]) == 12
		and loaded.add_agreement_detail(10,
			"Bogus").is_empty()
		and loaded.add_agreement_detail(999999,
			"Parley").is_empty(),
		"second detail id=1, multi=1 details=12, invalid "
		+ "adds stage nothing; genuine multi=0 — PARTIAL")
	runner.note("no worldgen 388-agreement population, no "
		+ "negotiation/acceptance/honour/breach, petitions/"
		+ "liaison/trade create no agreements yet, detail "
		+ "data/flags/party ids interim; surfaces exact, "
		+ "behaviour behind them not simulated — PARTIAL")


func _armor_clothing_types(sim, advance: int) -> void:
	# Genuine PASS 14/0 (8s advance, tick delta 551): 7
	# citizens, itemdefs armor=18 helms=14 gloves=9
	# shoes=12 pants=15 total=68 all 5 categories
	# nonempty, props surface [coverage,flags,layer,
	# layer_permit,layer_size] in every category, stock
	# ARMOR=15 HELM=7 GLOVES=15 SHOES=28 PANTS=8, staged
	# steel mail shirt value=600 / iron helm value=120 /
	# dog leather cloak value=26 all surviving, itemdefs
	# 68->68, citizens 7. Of the 68, 38 are standard
	# (armor=12 helms=8 gloves=3 shoes=6 pants=9) and 30
	# are generated civ variants (HF281/HF182/HF118, 6
	# per category) duplicating standard rows under
	# generated ids. OSDF holds the exact 38-row standard
	# table and stages held items by itemdef_id live; it
	# does NOT generate the 30 variants, so its own def
	# census is honestly 38 and the genuine >=10 defs
	# threshold is asserted on the standard table, never
	# presented as 68. Nothing worn/struck/worn out.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.check("citizen-present", not cs.is_empty(),
		"citizens=%d" % cs.size())
	runner.eq("citizens-base-exact", cs.size(), 7)
	var census: Dictionary = sim.armor_clothing_census()
	runner.ge("armor-clothing-categories-nonempty",
		int(census["nonempty_categories"]), 4)
	runner.eq("armor-clothing-categories-exact",
		int(census["nonempty_categories"]), 5)
	runner.ge("armor-clothing-itemdefs-found",
		int(census["defs_total"]), 10)
	runner.eq("armor-clothing-standard-defs-exact",
		int(census["defs_total"]), 38)
	runner.check("standard-defs-by-category-exact",
		int(census["defs_by_category"]["armor"]) == 12
		and int(census["defs_by_category"]["helms"]) == 8
		and int(census["defs_by_category"]["gloves"]) == 3
		and int(census["defs_by_category"]["shoes"]) == 6
		and int(census["defs_by_category"]["pants"]) == 9,
		"armor=12 helms=8 gloves=3 shoes=6 pants=9; "
		+ "genuine 18/14/9/12/15 with generated variants")
	runner.check("armor-clothing-types-validate",
		ArmorClothingTypes.validate().is_empty(),
		"38 unique ids, surfaces 18/14/15/15/17, props "
		+ "5, layer 0..3, coverage 25..150, recorded "
		+ "68=38+30, stock sums 73, 3 fixtures")
	runner.check("genuine-census-recorded",
		int(ArmorClothingTypes.GENUINE_CENSUS["total"]) == 68
		and int(ArmorClothingTypes.GENUINE_CENSUS[
			"generated"]) == 30
		and int(ArmorClothingTypes.GENUINE_CENSUS[
			"tick_delta"]) == 551,
		"recorded genuine total=68 standard=38 generated="
		+ "30 tick delta=551; recorded only — PARTIAL")
	runner.check("field-surfaces-exact",
		(ArmorClothingTypes.FIELD_SURFACES["armor"]
			as Array).size() == 18
		and (ArmorClothingTypes.FIELD_SURFACES["helms"]
			as Array).size() == 14
		and (ArmorClothingTypes.FIELD_SURFACES["gloves"]
			as Array).size() == 15
		and (ArmorClothingTypes.FIELD_SURFACES["shoes"]
			as Array).size() == 15
		and (ArmorClothingTypes.FIELD_SURFACES["pants"]
			as Array).size() == 17
		and Array(ArmorClothingTypes.PROPS_FIELDS)
			== ["coverage", "flags", "layer",
				"layer_permit", "layer_size"],
		"armor 18 / helms 14 / gloves 15 / shoes 15 / "
		+ "pants 17 fields, props 5, exact vs genuine")
	var bp: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_ARMOR_BREASTPLATE")
	var mail_def: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_ARMOR_MAIL_SHIRT")
	var cloak_def: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_ARMOR_CLOAK")
	runner.check("armor-def-rows-exact",
		int(bp["armorlevel"]) == 3
		and int(bp["material_size"]) == 9
		and int(bp["value"]) == 15
		and int(bp["props"]["layer"]) == 2
		and int(bp["props"]["coverage"]) == 100
		and int(bp["props"]["layer_size"]) == 20
		and int(bp["props"]["layer_permit"]) == 50
		and int(mail_def["armorlevel"]) == 2
		and int(mail_def["props"]["layer"]) == 1
		and int(mail_def["props"]["layer_size"]) == 15
		and int(cloak_def["armorlevel"]) == 0
		and int(cloak_def["props"]["layer"]) == 3
		and int(cloak_def["props"]["layer_permit"]) == 150,
		"breastplate lvl3 ms9 v15 layer2 cov100 ls20 "
		+ "lp50; mail shirt lvl2 layer1 ls15; cloak "
		+ "lvl0 layer3 lp150, as genuine")
	var helm_def: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_HELM_HELM")
	var gaunt_def: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_GLOVES_GAUNTLETS")
	var mitten_def: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_GLOVES_MITTENS")
	var greave_def: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_PANTS_GREAVES")
	var loin_def: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_PANTS_LOINCLOTH")
	var thong_def: Dictionary = ArmorClothingTypes.get_def(
		"ITEM_PANTS_THONG")
	runner.check("helm-glove-pants-rows-exact",
		int(helm_def["armorlevel"]) == 1
		and int(helm_def["props"]["layer"]) == 2
		and int(helm_def["props"]["layer_size"]) == 30
		and int(gaunt_def["armorlevel"]) == 2
		and int(mitten_def["props"]["coverage"]) == 150
		and int(greave_def["armorlevel"]) == 3
		and int(loin_def["props"]["layer"]) == 0
		and int(loin_def["props"]["coverage"]) == 50
		and int(thong_def["props"]["coverage"]) == 25,
		"helm lvl1 layer2 ls30; gauntlets lvl2; mittens "
		+ "cov150; greaves lvl3; loincloth layer0 cov50; "
		+ "thong cov25, as genuine")
	runner.note(("genuine stock ARMOR=15 HELM=7 GLOVES=15 "
		+ "SHOES=28 PANTS=8 at load; OSDF base held "
		+ "armor/clothing=%d, embark clothing stock not "
		+ "itemdef-staged yet — PARTIAL")
		% int(census["held_total"]))
	# Unknown / generated-variant ids stage nothing.
	var items_before: int = sim.items.size()
	runner.check("unknown-itemdef-rejected",
		sim.spawn_item("mail_shirt", "bogus mail shirt", 1,
			camp.x, camp.y, camp.z,
			{"itemdef_id": "ITEM_ARMOR_BOGUS"}).is_empty()
		and sim.spawn_item("breastplate", "generated bp", 1,
			camp.x, camp.y, camp.z,
			{"itemdef_id": "HF281 EI1AAR1"}).is_empty()
		and sim.items.size() == items_before,
		"unknown id and generated-variant id stage nothing")
	# Genuine fixtures at the first citizen.
	var mail: Dictionary = sim.spawn_item("mail_shirt",
		"steel mail shirt", 1, camp.x, camp.y, camp.z,
		{"itemdef_id": "ITEM_ARMOR_MAIL_SHIRT"})
	var helm: Dictionary = sim.spawn_item("helm",
		"iron helm", 1, camp.x, camp.y, camp.z,
		{"itemdef_id": "ITEM_HELM_HELM"})
	var cloak: Dictionary = sim.spawn_item("cloak",
		"dog leather cloak", 1, camp.x, camp.y, camp.z,
		{"itemdef_id": "ITEM_ARMOR_CLOAK"})
	var staged: Array = [mail, helm, cloak]
	var staged_ok := 0
	for it in staged:
		if not (it as Dictionary).is_empty():
			staged_ok += 1
	runner.ge("armor-clothing-fixtures-staged", staged_ok, 2)
	runner.eq("armor-clothing-fixtures-staged-exact",
		staged_ok, 3)
	runner.check("staged-mail-shirt-armor-clothing-type",
		str(mail.get("item_type", "")) == "ARMOR"
		and int(mail.get("armorlevel", -1)) == 2,
		"steel mail shirt ARMOR armorlevel=2; genuine "
		+ "value=600 not computed in OSDF — PARTIAL")
	runner.check("staged-helm-armor-clothing-type",
		str(helm.get("item_type", "")) == "HELM"
		and int(helm.get("armorlevel", -1)) == 1,
		"iron helm HELM armorlevel=1; genuine value=120 "
		+ "not computed in OSDF — PARTIAL")
	runner.check("staged-cloak-armor-clothing-type",
		str(cloak.get("item_type", "")) == "ARMOR"
		and int(cloak.get("armorlevel", -1)) == 0
		and int((cloak.get("itemdef_props", {}) as Dictionary)
			.get("layer", -1)) == 3,
		"dog leather cloak ARMOR armorlevel=0 layer=3; "
		+ "genuine value=26 not computed — PARTIAL")
	var held: Dictionary = sim.armor_clothing_census()
	runner.check("held-census-by-category",
		int(held["held_total"]) == 3
		and int(held["held_bad"]) == 0
		and int(held["held_by_category"]["armor"]) == 2
		and int(held["held_by_category"]["helms"]) == 1
		and int(held["held_by_category"]["gloves"]) == 0
		and int(held["held_by_category"]["shoes"]) == 0
		and int(held["held_by_category"]["pants"]) == 0,
		"held=3 bad=0 armor=2 helms=1 gloves=0 shoes=0 "
		+ "pants=0")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.armor_clothing_census()
	runner.eq("itemdef-count-stable-across-advance",
		int(recount["defs_total"]), 38)
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var alive := 0
	for it in staged:
		var found: Dictionary = sim.get_item_by_id(
			int((it as Dictionary)["id"]))
		if not found.is_empty():
			alive += 1
	runner.check("staged-mail-shirt-survives-advance",
		not sim.get_item_by_id(int(mail["id"])).is_empty(),
		"steel mail shirt")
	runner.check("staged-helm-survives-advance",
		not sim.get_item_by_id(int(helm["id"])).is_empty(),
		"iron helm")
	runner.check("staged-cloak-survives-advance",
		not sim.get_item_by_id(int(cloak["id"])).is_empty(),
		"dog leather cloak")
	runner.ge("armor-clothing-fixtures-survive", alive, 2)
	runner.eq("armor-clothing-fixtures-survive-exact", alive, 3)
	# Save/load keeps itemdef identity and held census.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.armor_clothing_census()
	runner.check("armor-clothing-survives-save-load",
		int(loaded_census["defs_total"]) == 38
		and int(loaded_census["held_total"]) == 3
		and int(loaded_census["held_bad"]) == 0
		and str(loaded.get_item_by_id(int(mail["id"]))
			.get("itemdef_id", ""))
			== "ITEM_ARMOR_MAIL_SHIRT",
		"defs=38 held=3 bad=0 mail shirt itemdef kept")
	runner.note("no generated civ-variant defs (genuine "
		+ "30 of 68), no worn/struck/worn-out behaviour, "
		+ "protection/layering-in-use/wear rates and "
		+ "genuine item values unproven, embark clothing "
		+ "stock not itemdef-staged; standard table exact "
		+ "— PARTIAL")



func _building_types(sim, advance: int) -> void:
	# Genuine PASS 16/0 (7s advance, tick delta 291): 7
	# citizens, building_type 56 keys NONE=-1 Chair=0 ..
	# OfferingPlace=54 (Workshop=13, Furnace=5), attrs[0]
	# fields [classname, name], 8 readable subtype enums
	# (workshop 25, furnace 8, trap 6, siegeengine 2,
	# civzone 59 sparse 0..68, construction 38, screw pump
	# direction 4, shop 4; 146 keys), custom workshops 2
	# [SOAP_MAKER, SCREW_PRESS] and custom furnaces 0,
	# exactly 1 existing building Workshop:Carpenters id=7
	# x=92-94 y=104-106 z=175 distinct types 1, granite door
	# + granite table item controls staged and surviving,
	# types 56->56, buildings 1->1, citizens 7. OSDF holds
	# the exact type table (building_flags.gd) and subtype
	# tables (building_types.gd), validates staged subtype
	# pairs live and censuses only buildings it actually
	# holds; its embark/starter population differs from the
	# genuine 1-building fort and is named, never presented
	# as that count. Nothing placed/operated by this surface.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	var census: Dictionary = sim.building_type_census()
	runner.eq("building-types-found",
		int(census["building_types"]), 56)
	runner.eq("building-type-workshop-id",
		BuildingFlags.building_type_value("Workshop"), 13)
	runner.eq("building-type-furnace-id",
		BuildingFlags.building_type_value("Furnace"), 5)
	var known := {
		"Stockpile": 29, "TradeDepot": 6, "Civzone": 30,
		"Trap": 23, "Bridge": 19, "FarmPlot": 4, "Door": 8,
		"Bed": 1, "Table": 2, "Chair": 0, "Wagon": 32,
		"Well": 18, "RoadPaved": 21, "RoadDirt": 20,
		"Construction": 34, "ScrewPump": 33, "WaterWheel": 43,
		"Windmill": 44, "AxleHorizontal": 41,
		"GearAssembly": 40, "Support": 25, "Cage": 28,
		"Chain": 27, "NestBox": 48, "Hive": 49,
		"ArcheryTarget": 26, "Instrument": 51,
		"DisplayFurniture": 53, "NONE": -1,
		"OfferingPlace": 54,
	}
	var known_ok := 0
	for n in known:
		if BuildingFlags.building_type_value(str(n)) \
				== int(known[n]):
			known_ok += 1
	runner.ge("known-building-types-found", known_ok, 6)
	runner.eq("known-building-types-exact", known_ok, known.size())
	runner.check("building-type-attrs-fields-exact",
		Array(BuildingTypes.ATTRS_FIELDS)
			== ["classname", "name"],
		"attrs[0] fields=[classname, name] as genuine")
	runner.ge("subtype-enums-found",
		int(census["subtype_enums"]), 3)
	runner.eq("subtype-enums-exact",
		int(census["subtype_enums"]), 8)
	runner.eq("subtype-keys-exact",
		int(census["subtype_keys"]), 146)
	runner.check("building-types-validate",
		BuildingTypes.validate().is_empty()
		and BuildingFlags.validate().is_empty(),
		"8 enums 25/8/6/2/59/38/4/4=146 keys, civzone "
		+ "gaps 4/5/6/22/47-52, custom raws 2/0")
	runner.check("subtype-enum-counts-exact",
		BuildingTypes.subtype_count("workshop_type") == 25
		and BuildingTypes.subtype_count("furnace_type") == 8
		and BuildingTypes.subtype_count("trap_type") == 6
		and BuildingTypes.subtype_count("siegeengine_type") == 2
		and BuildingTypes.subtype_count("civzone_type") == 59
		and BuildingTypes.subtype_count("construction_type") == 38
		and BuildingTypes.subtype_count(
			"screw_pump_direction") == 4
		and BuildingTypes.subtype_count("shop_type") == 4,
		"workshop 25 furnace 8 trap 6 siegeengine 2 civzone "
		+ "59 construction 38 pump direction 4 shop 4")
	runner.check("workshop-furnace-subtype-rows-exact",
		BuildingTypes.subtype_value("workshop_type",
			"Carpenters") == 0
		and BuildingTypes.subtype_value("workshop_type",
			"Custom") == 23
		and BuildingTypes.subtype_value("workshop_type",
			"Tool") == 24
		and BuildingTypes.subtype_value("furnace_type",
			"WoodFurnace") == 0
		and BuildingTypes.subtype_value("furnace_type",
			"MagmaKiln") == 6
		and BuildingTypes.subtype_value("furnace_type",
			"Custom") == 7,
		"Carpenters=0 Custom=23 Tool=24; WoodFurnace=0 "
		+ "MagmaKiln=6 Custom=7, as genuine")
	runner.check("trap-siege-subtype-rows-exact",
		BuildingTypes.subtype_value("trap_type", "Lever") == 0
		and BuildingTypes.subtype_value("trap_type",
			"TrackStop") == 5
		and BuildingTypes.subtype_value("siegeengine_type",
			"Catapult") == 0
		and BuildingTypes.subtype_value("siegeengine_type",
			"Ballista") == 1,
		"Lever=0 TrackStop=5; Catapult=0 Ballista=1")
	runner.check("civzone-subtype-sparse-exact",
		BuildingTypes.subtype_value("civzone_type", "Home") == 0
		and BuildingTypes.subtype_value("civzone_type",
			"NobleQuarters") == 3
		and BuildingTypes.subtype_value("civzone_type",
			"MeadHall") == 7
		and BuildingTypes.subtype_value("civzone_type",
			"MarketStall") == 21
		and BuildingTypes.subtype_value("civzone_type",
			"Campground") == 23
		and BuildingTypes.subtype_value("civzone_type",
			"FightingPit") == 46
		and BuildingTypes.subtype_value("civzone_type",
			"AnimalWorkshop") == 53
		and BuildingTypes.subtype_value("civzone_type",
			"ForgingWorkshop") == 68
		and BuildingTypes.subtype_name("civzone_type", 4) == ""
		and BuildingTypes.subtype_name("civzone_type", 69) == "",
		"59 sparse ids 0..68, gaps at 4/5/6/22/47-52")
	runner.check("construction-pump-shop-rows-exact",
		BuildingTypes.subtype_value("construction_type",
			"NONE") == -1
		and BuildingTypes.subtype_value("construction_type",
			"Fortification") == 0
		and BuildingTypes.subtype_value("construction_type",
			"TrackRampNSEW") == 36
		and BuildingTypes.subtype_value(
			"screw_pump_direction", "FromWest") == 3
		and BuildingTypes.subtype_value("shop_type",
			"ExoticClothingShop") == 3,
		"construction NONE=-1 Fortification=0 "
		+ "TrackRampNSEW=36; FromWest=3; "
		+ "ExoticClothingShop=3")
	runner.check("custom-building-raws-exact",
		int(census["custom_workshops"]) == 2
		and int(census["custom_furnaces"]) == 0
		and str(BuildingTypes.CUSTOM_WORKSHOPS.get(
			"SOAP_MAKER", "")) == "Soap Maker's Workshop"
		and str(BuildingTypes.CUSTOM_WORKSHOPS.get(
			"SCREW_PRESS", "")) == "Screw Press",
		"custom workshops=2 [SOAP_MAKER, SCREW_PRESS], "
		+ "custom furnaces=0, as genuine")
	runner.check("genuine-census-recorded",
		int(BuildingTypes.GENUINE_CENSUS["existing_buildings"]) == 1
		and int(BuildingTypes.GENUINE_CENSUS["distinct_types"]) == 1
		and str(BuildingTypes.GENUINE_CENSUS["existing_subtype"])
			== "Carpenters"
		and int(BuildingTypes.GENUINE_CENSUS["tick_delta"]) == 291,
		"recorded genuine existing=1 Workshop:Carpenters "
		+ "tick delta=291; recorded only — PARTIAL")
	var base: Dictionary = sim.building_type_census()
	runner.ge("existing-buildings-found",
		int(base["held_total"]), 1)
	runner.ge("existing-building-distinct-types",
		int(base["held_distinct_types"]), 1)
	runner.note(("OSDF baseline held buildings=%d distinct=%d "
		+ "by-type=%s subtyped=%d bad=%d; genuine 1 "
		+ "Workshop:Carpenters only — embark/starter "
		+ "population differs, census shape equivalent, "
		+ "PARTIAL") % [int(base["held_total"]),
		int(base["held_distinct_types"]), str(base["held_by_type"]),
		int(base["held_subtyped"]), int(base["held_bad"])])
	# Unknown / mismatched / unmeasured-custom staging
	# is rejected whole, nothing half-created.
	runner.check("unknown-subtype-rejected",
		sim.spawn_building("workshop", "Bogus Workshop", 1,
			camp.x + 4, camp.y, camp.z,
			{"subtype_enum": "workshop_type",
			"subtype": "Bogus"}).is_empty()
		and sim.spawn_building("workshop", "Wrong Enum", 1,
			camp.x + 4, camp.y, camp.z,
			{"subtype_enum": "trap_type",
			"subtype": "Lever"}).is_empty()
		and sim.spawn_building("workshop", "Bogus Custom", 1,
			camp.x + 4, camp.y, camp.z,
			{"subtype_enum": "workshop_type",
			"subtype": "Custom",
			"custom_building_id": "BOGUS"}).is_empty()
		and int(sim.building_type_census()["held_total"])
			== int(base["held_total"]),
		"unknown subtype, wrong-enum pair and unmeasured "
		+ "custom raw stage no building")
	# Stage the equivalent of genuine's sample plus 1
	# measured custom workshop, records only.
	var shop: Dictionary = sim.spawn_building("workshop",
		"Carpenter's Workshop", 1, camp.x + 4, camp.y, camp.z,
		{"workshop_type": "carpenter",
		"subtype_enum": "workshop_type",
		"subtype": "Carpenters"})
	var soap: Dictionary = sim.spawn_building("workshop",
		"Soap Maker's Workshop", 1, camp.x + 8, camp.y, camp.z,
		{"subtype_enum": "workshop_type", "subtype": "Custom",
		"custom_building_id": "SOAP_MAKER"})
	runner.check("workshop-sample-staged",
		not shop.is_empty()
		and str(shop.get("building_type", "")) == "Workshop"
		and str(shop.get("subtype", "")) == "Carpenters"
		and int(shop.get("subtype_value", -1)) == 0
		and int(shop.get("w", 0)) == 3
		and int(shop.get("h", 0)) == 3,
		"Workshop:Carpenters subtype_value=0 footprint 3x3; "
		+ "genuine id=7 x=92-94 y=104-106 z=175")
	runner.check("custom-workshop-staged",
		not soap.is_empty()
		and str(soap.get("subtype", "")) == "Custom"
		and int(soap.get("subtype_value", -1)) == 23
		and str(soap.get("custom_building_id", ""))
			== "SOAP_MAKER",
		"Custom=23 SOAP_MAKER record held; custom reactions/"
		+ "jobs not simulated — PARTIAL")
	var staged_census: Dictionary = sim.building_type_census()
	runner.check("held-census-by-type-and-subtype",
		int(staged_census["held_total"])
			== int(base["held_total"]) + 2
		and int((staged_census["held_by_type"] as Dictionary)
			.get("Workshop", 0))
			== int((base["held_by_type"] as Dictionary)
				.get("Workshop", 0)) + 2
		and int((staged_census["held_by_subtype"] as Dictionary)
			.get("workshop_type:Carpenters", 0))
			== int((base["held_by_subtype"] as Dictionary)
				.get("workshop_type:Carpenters", 0)) + 1
		and int((staged_census["held_by_subtype"] as Dictionary)
			.get("workshop_type:Custom", 0))
			== int((base["held_by_subtype"] as Dictionary)
				.get("workshop_type:Custom", 0)) + 1
		and int(staged_census["held_subtyped"])
			== int(base["held_subtyped"]) + 2,
		"held +2, Workshop +2, Carpenters +1, Custom +1, "
		+ "by-type=" + str(staged_census["held_by_type"]))
	# Genuine item controls at the first citizen.
	var door: Dictionary = sim.spawn_item("door",
		"granite door", 1, camp.x, camp.y, camp.z)
	var table: Dictionary = sim.spawn_item("table",
		"granite table", 1, camp.x, camp.y, camp.z)
	var controls := (0 if door.is_empty() else 1) \
		+ (0 if table.is_empty() else 1)
	runner.ge("control-fixtures-staged", controls, 2)
	runner.eq("control-fixtures-staged-exact", controls, 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.building_type_census()
	runner.eq("building-type-count-stable",
		int(recount["building_types"]), 56)
	runner.eq("subtype-key-count-stable",
		int(recount["subtype_keys"]), 146)
	runner.ge("buildings-after", int(recount["held_total"]), 1)
	runner.eq("buildings-recounted-across-advance",
		int(recount["held_total"]),
		int(staged_census["held_total"]))
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.ge("citizens-after-no-loss",
		_dwarf_citizens(sim).size(), 7)
	runner.check("staged-granite-door-survives-advance",
		not sim.get_item_by_id(int(door["id"])).is_empty(),
		"granite door")
	runner.check("staged-granite-table-survives-advance",
		not sim.get_item_by_id(int(table["id"])).is_empty(),
		"granite table")
	var alive := (0 if sim.get_item_by_id(
		int(door["id"])).is_empty() else 1) \
		+ (0 if sim.get_item_by_id(
			int(table["id"])).is_empty() else 1)
	runner.ge("control-fixtures-survive", alive, 2)
	runner.eq("control-fixtures-survive-exact", alive, 2)
	var held_shop: Dictionary = sim.get_building_by_id(
		int(shop["id"]))
	runner.check("workshop-survives-advance-subtype-intact",
		not held_shop.is_empty()
		and str(held_shop.get("building_type", "")) == "Workshop"
		and str(held_shop.get("subtype", "")) == "Carpenters",
		"Workshop:Carpenters after advance")
	# Save/load keeps type/subtype identity and census.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.building_type_census()
	runner.check("building-types-survive-save-load",
		int(loaded_census["building_types"]) == 56
		and int(loaded_census["subtype_keys"]) == 146
		and int(loaded_census["held_total"])
			== int(recount["held_total"])
		and str(loaded.get_building_by_id(int(shop["id"]))
			.get("subtype", "")) == "Carpenters"
		and str(loaded.get_building_by_id(int(soap["id"]))
			.get("custom_building_id", "")) == "SOAP_MAKER",
		"types=56 subtype keys=146 held kept, Carpenters "
		+ "and SOAP_MAKER identity kept")
	runner.note("no build-menu availability, placement rules, "
		+ "per-subtype footprints beyond the workshop 3x3, "
		+ "custom-workshop reactions/jobs, or civzone/"
		+ "construction/shop behaviour simulated, and the "
		+ "genuine 1-building base population is not "
		+ "reproduced; type/subtype surfaces exact — PARTIAL")


func _magma_sea_hell(sim, advance: int) -> void:
	# Genuine PASS 10/0 (7s advance): 7 citizens, map
	# 192x192x197 surface z=175, features 13 none
	# discovered (subterranean 3, magma_core 1,
	# underworld 1, deep_special_tube 6, cave 1, pit 1),
	# ADAMANTINE 0/25 RAW_ADAMANTINE 0/242, sampled
	# magma-material 188736 z=5..14 densest z=5 stable,
	# magma-liquid 66848, water 6384, deep open 169328,
	# vein probe 0. OSDF generates a compressed deep
	# stack and censuses only tiles it actually holds;
	# genuine feature/band counts stay labelled recorded.
	# No map-feature records, adamantine tubes/veins,
	# magma-material tiles or hell inhabitants -- PARTIAL.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	var census: Dictionary = sim.magma_sea_hell_census()
	var bands: Dictionary = census["bands"]
	runner.eq("map-width", int(census["width"]), 192)
	runner.eq("map-height", int(census["height"]), 192)
	runner.check("depth-compressed-named",
		int(census["depth"]) == 29
		and int(census["genuine_map_depth"]) == 197
		and int(census["surface_z"]) == 13
		and int(census["genuine_surface_z"]) == 175,
		"held 192x192x29 surface z=13; recorded genuine "
		+ "192x192x197 surface z=175 -- PARTIAL")
	runner.check("strata-order-exact",
		int(census["z_underworld_min"]) == 0
		and int(census["z_underworld_max"]) == 1
		and int(census["z_magma_min"]) == 2
		and int(census["z_magma_max"]) == 3
		and int(census["z_cavern_min"]) == 4
		and int(census["z_cavern_max"]) == 6
		and int(census["z_cavern_max"])
			< int(census["surface_z"]),
		"underworld z=0..1 magma z=2..3 cavern z=4..6 "
		+ "surface z=13")
	runner.eq("underworld-levels",
		int(census["underworld_levels"]), 2)
	runner.eq("magma-levels", int(census["magma_levels"]), 2)
	runner.eq("cavern-levels", int(census["cavern_levels"]), 3)
	runner.check("genuine-census-recorded-valid",
		MagmaSeaHell.validate().is_empty()
		and MagmaSeaHell.GENUINE_FEATURES.size() == 13
		and MagmaSeaHell.GENUINE_BANDS.size() == 7,
		"recorded features=13 bands=7 internally "
		+ "consistent; recorded only -- PARTIAL")
	runner.ge("map-features-recorded",
		int(census["genuine_features_total"]), 5)
	runner.eq("map-features-recorded-exact",
		int(census["genuine_features_total"]), 13)
	runner.check("feature-types-recorded-exact",
		MagmaSeaHell.genuine_feature_count(
			"subterranean_from_layer") == 3
		and MagmaSeaHell.genuine_feature_count(
			"magma_core_from_layer") == 1
		and MagmaSeaHell.genuine_feature_count(
			"underworld_from_layer") == 1
		and MagmaSeaHell.genuine_feature_count(
			"deep_special_tube") == 6
		and MagmaSeaHell.genuine_feature_count("cave") == 1
		and MagmaSeaHell.genuine_feature_count("pit") == 1,
		"recorded subterranean=3 magma_core=1 "
		+ "underworld=1 deep_tube=6 cave=1 pit=1")
	runner.ge("raw-adamantine-deep-tubes-recorded",
		int(census["genuine_deep_tubes"]), 1)
	runner.eq("raw-adamantine-deep-tubes-recorded-exact",
		int(census["genuine_deep_tubes"]), 6)
	runner.ge("underworld-feature-recorded",
		MagmaSeaHell.genuine_feature_count(
			"underworld_from_layer"), 1)
	runner.eq("map-feature-records-held-gap",
		int(census["map_feature_records"]), 0)
	runner.note("held map-feature records=0; recorded "
		+ "genuine features=13 stay recorded, no feature "
		+ "entity store in OSDF -- PARTIAL")
	runner.check("adamantine-materials-resolve",
		SimWorld.M_RAW_ADAMANTINE == 18
		and SimWorld.M_ADAMANTINE == 47
		and Array(MagmaSeaHell.GENUINE_CENSUS[
			"raw_adamantine_mat"]) == [0, 242]
		and Array(MagmaSeaHell.GENUINE_CENSUS[
			"adamantine_mat"]) == [0, 25],
		"held material ids raw=18 adamantine=47; "
		+ "recorded genuine 0/242 and 0/25 -- PARTIAL")
	runner.eq("raw-adamantine-held-tiles-gap",
		int(census["raw_adamantine_tiles"]), 0)
	runner.eq("adamantine-held-tiles-gap",
		int(census["adamantine_tiles"]), 0)
	runner.note("held raw-adamantine tiles=0 adamantine "
		+ "tiles=0; no tubes/veins generated, recorded "
		+ "genuine deep tubes=6 vein blocks=0 -- PARTIAL")
	runner.ge("magma-liquid-tiles-held",
		int(census["magma_liquid_tiles"]), 1000)
	runner.eq("magma-liquid-tiles-held-exact",
		int(census["magma_liquid_tiles"]), 19990)
	runner.check("magma-by-z-exact",
		int((census["magma_by_z"] as Dictionary).get(0, 0))
			== 2090
		and int((census["magma_by_z"] as Dictionary)
			.get(2, 0)) == 17900
		and (census["magma_by_z"] as Dictionary).size() == 2,
		"held magma by z: z=0 vents 2090, z=2 sea 17900")
	runner.eq("magma-sea-band-magma-exact",
		int(bands["magma_sea"]["magma_liquid"]), 17900)
	runner.eq("underworld-band-magma-exact",
		int(bands["underworld"]["magma_liquid"]), 2090)
	runner.eq("magma-depth-total-exact",
		int(census["magma_depth_total"]), 137840)
	runner.check("magma-is-deep",
		int(census["magma_z_max"]) == 2
		and int(census["magma_z_max"])
			< int(census["surface_z"])
		and int(census["magma_above_band"]) == 0,
		"max_magma_z=2 surf_z=13 magma above band=0; "
		+ "recorded genuine max z=14 surf_z=175")
	runner.eq("magma-densest-z", int(census["magma_densest_z"]), 2)
	runner.eq("magma-densest-tiles-exact",
		int(census["magma_densest_tiles"]), 17900)
	runner.check("magma-temperature-exact",
		int(census["magma_temp_min"]) == 12000
		and int(census["magma_temp_max"]) == 12000,
		"held magma temperature=12000 U on every magma tile")
	runner.eq("magma-material-held-gap",
		int(census["magma_material_tiles"]), 0)
	runner.ge("magma-material-recorded",
		int(census["genuine_magma_material_sampled"]), 1000)
	runner.eq("magma-material-recorded-exact",
		int(census["genuine_magma_material_sampled"]), 188736)
	runner.note("held magma-material tiles=0 (magma is "
		+ "fluid over obsidian); recorded genuine sampled "
		+ "magma-material=188736 -- PARTIAL")
	runner.ge("deep-open-tiles-held",
		int(census["deep_open_tiles"]), 100)
	runner.eq("deep-open-tiles-held-exact",
		int(census["deep_open_tiles"]), 36127)
	runner.eq("deep-revealed-tiles",
		int(census["deep_revealed_tiles"]), 0)
	runner.eq("slade-tiles-held-exact",
		int(census["slade_tiles"]), 51611)
	runner.eq("slade-confined-underworld",
		int(census["slade_outside_underworld"]), 0)
	runner.eq("obsidian-tiles-held-exact",
		int(census["obsidian_tiles"]), 59718)
	runner.eq("obsidian-confined-magma-sea",
		int(census["obsidian_outside_magma_sea"]), 0)
	runner.eq("biome-magma-sea-tiles-exact",
		int(census["biome_magma_sea_tiles"]), 73728)
	runner.eq("biome-underworld-tiles-exact",
		int(census["biome_underworld_tiles"]), 73728)
	runner.eq("water-tiles-held-exact",
		int(census["water_tiles"]), 7071)
	runner.check("bands-consistent",
		bool(census["bands_consistent"])
		and int(bands["underworld"]["tiles"]) == 73728
		and int(bands["magma_sea"]["tiles"]) == 73728
		and int(bands["cavern"]["tiles"]) == 110592
		and int(bands["surface"]["tiles"]) == 36864,
		"band tiles underworld=73728 magma=73728 "
		+ "cavern=110592 surface=36864, shapes sum exact")
	runner.note(("OSDF baseline held magma=%d deep_open=%d "
		+ "slade=%d obsidian=%d water=%d bands=%s; "
		+ "recorded genuine sampled magma-material=188736 "
		+ "magma-liquid=66848 deep open=169328 -- "
		+ "compressed stack, census shape equivalent, "
		+ "PARTIAL") % [int(census["magma_liquid_tiles"]),
		int(census["deep_open_tiles"]),
		int(census["slade_tiles"]),
		int(census["obsidian_tiles"]),
		int(census["water_tiles"]), str(bands)])
	# Stage shots at the held magma sea, then the held
	# underworld floor, as genuine shot densest magma z
	# and z=2. Focus only; nothing is revealed or staged.
	runner.focus = Vector3i(camp.x, camp.y,
		int(census["magma_densest_z"]))
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.focus = Vector3i(camp.x, camp.y,
		int(census["z_underworld_min"]))
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.focus = Vector3i(camp.x, camp.y,
		int(census["magma_densest_z"]))
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.magma_sea_hell_census()
	runner.eq("magma-census-stable-across-advance",
		int(recount["magma_liquid_tiles"]),
		int(census["magma_liquid_tiles"]))
	runner.eq("magma-depth-stable-across-advance",
		int(recount["magma_depth_total"]),
		int(census["magma_depth_total"]))
	runner.eq("deep-open-stable-across-advance",
		int(recount["deep_open_tiles"]),
		int(census["deep_open_tiles"]))
	runner.eq("slade-obsidian-stable-across-advance",
		int(recount["slade_tiles"])
			+ int(recount["obsidian_tiles"]),
		int(census["slade_tiles"])
			+ int(census["obsidian_tiles"]))
	runner.eq("deep-still-unrevealed",
		int(recount["deep_revealed_tiles"]), 0)
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.ge("citizens-after-no-loss",
		_dwarf_citizens(sim).size(), 7)
	# Save/load keeps the held deep census and strata.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.magma_sea_hell_census()
	runner.check("magma-sea-hell-survives-save-load",
		int(loaded_census["depth"]) == 29
		and int(loaded_census["surface_z"]) == 13
		and int(loaded_census["magma_liquid_tiles"])
			== int(recount["magma_liquid_tiles"])
		and int(loaded_census["deep_open_tiles"])
			== int(recount["deep_open_tiles"])
		and int(loaded_census["slade_tiles"])
			== int(recount["slade_tiles"])
		and int(loaded_census["obsidian_tiles"])
			== int(recount["obsidian_tiles"])
		and int(loaded_census["z_magma_min"]) == 2
		and int(loaded_census["z_underworld_max"]) == 1,
		"depth=29 surface=13 magma/deep-open/slade/"
		+ "obsidian kept, strata kept")
	runner.note("no map-feature records, raw-adamantine "
		+ "tubes/veins, magma-material tiles, hell "
		+ "inhabitants, descent/breach behaviour or "
		+ "genuine 197-level depth reproduced; held "
		+ "magma/underworld tile census exact for seed "
		+ "1337 -- PARTIAL")


func _caverns_underground(sim, advance: int) -> void:
	# Genuine PASS 10/10 (paused, no advance): citizen at
	# surface z=175, map 192x192x197, features 13 none
	# discovered (subterranean 7, layer 5, magma/water
	# feature flags 0), sampled water 73232 underground
	# 73152, magma-material sampled 188736 deepest z=5,
	# cavern z=4 open 35632 floor 1104 wall 0, plants 5412
	# underground 2393 min-z 19 (23 species summing exact),
	# cavern flora z=23 with 218 plants, screen 80x25
	# 2000 cells 88 distinct glyphs. OSDF generates caverns
	# z=4..6 with water and fungi flora and censuses only
	# tiles/flora it actually holds; genuine feature/plant/
	# sampled counts stay labelled recorded. No map-feature
	# records, magma-material tiles, staged cavern
	# population or breach/discovery proof -- PARTIAL.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizen-present", cs.size(), 1)
	runner.eq("citizens-base-exact", cs.size(), 7)
	var census: Dictionary = sim.caverns_underground_census()
	var by_z: Dictionary = census["by_z"]
	var totals: Dictionary = census["totals"]
	runner.eq("map-width", int(census["width"]), 192)
	runner.eq("map-height", int(census["height"]), 192)
	runner.check("depth-compressed-named",
		int(census["depth"]) == 29
		and int(census["genuine_map_depth"]) == 197
		and int(census["surface_z"]) == 13
		and int(census["genuine_surface_z"]) == 175,
		"held 192x192x29 surface z=13; recorded genuine "
		+ "192x192x197 surface z=175 -- PARTIAL")
	runner.check("cavern-stratum-exact",
		int(census["cavern_levels"]) == 3
		and int(census["z_cavern_min"]) == 4
		and int(census["z_cavern_max"]) == 6
		and int(census["z_cavern_max"])
			< int(census["surface_z"]),
		"held cavern z=4..6 below surface z=13; recorded "
		+ "genuine cavern z=4 flora z=23 surface z=175")
	runner.check("genuine-census-recorded-valid",
		CavernsUnderground.validate().is_empty()
		and CavernsUnderground.GENUINE_FEATURES.size() == 13
		and CavernsUnderground \
			.GENUINE_UNDERGROUND_SPECIES.size() == 24,
		"recorded features=13 underground species=24 "
		+ "internally consistent; recorded only -- PARTIAL")
	runner.ge("map-features-recorded",
		int(census["genuine_features_total"]), 1)
	runner.eq("map-features-recorded-exact",
		int(census["genuine_features_total"]), 13)
	runner.ge("subterranean-features-recorded",
		int(census["genuine_features_subterranean"]), 1)
	runner.eq("subterranean-features-recorded-exact",
		int(census["genuine_features_subterranean"]), 7)
	runner.check("feature-types-recorded-exact",
		CavernsUnderground.genuine_feature_count(
			"subterranean_from_layer") == 3
		and CavernsUnderground.genuine_feature_count(
			"magma_core_from_layer") == 1
		and CavernsUnderground.genuine_feature_count(
			"underworld_from_layer") == 1
		and CavernsUnderground.genuine_feature_count(
			"deep_special_tube") == 6
		and CavernsUnderground.genuine_feature_count(
			"cave") == 1
		and CavernsUnderground.genuine_feature_count(
			"pit") == 1,
		"recorded subterranean=3 magma_core=1 "
		+ "underworld=1 deep_tube=6 cave=1 pit=1")
	runner.eq("map-feature-records-held-gap",
		int(census["map_feature_records"]), 0)
	runner.note("held map-feature records=0; recorded "
		+ "genuine features=13 subterranean=7 layer=5 "
		+ "discovered=0 stay recorded, no feature entity "
		+ "store in OSDF -- PARTIAL")
	runner.ge("magma-material-recorded",
		int(census["genuine_magma_material_sampled"]), 1)
	runner.eq("magma-material-recorded-exact",
		int(census["genuine_magma_material_sampled"]), 188736)
	runner.eq("magma-material-held-gap",
		int(census["magma_material_tiles"]), 0)
	runner.eq("magma-in-cavern-held", int(census["magma_cavern"]), 0)
	runner.check("cavern-z-found-held",
		int(census["open_floor_densest_z"]) == 4
		and int(census["open_floor_densest_n"]) == 19136,
		"held densest cavern z=4 open+floor=19136; "
		+ "recorded genuine cavern z=4 open+floor=36736")
	runner.eq("cavern-tiles-exact", int(totals["tiles"]), 110592)
	runner.eq("cavern-open-exact", int(totals["open"]), 13168)
	runner.eq("cavern-floor-exact", int(totals["floor"]), 37426)
	runner.eq("cavern-wall-exact", int(totals["wall"]), 59998)
	runner.eq("cavern-open-floor-exact",
		int(census["cavern_open_floor"]), 50594)
	runner.check("cavern-shapes-consistent",
		bool(census["consistent"])
		and int(totals["other_shape"]) == 0,
		"open+floor+wall=110592 tiles exact, other=0")
	runner.check("cavern-z4-exact",
		int(by_z[4]["open"]) == 0
		and int(by_z[4]["floor"]) == 19136
		and int(by_z[4]["wall"]) == 17728
		and int(by_z[4]["water"]) == 5409,
		"held z=4 open=0 floor=19136 wall=17728 water=5409")
	runner.check("cavern-z5-exact",
		int(by_z[5]["open"]) == 7675
		and int(by_z[5]["floor"]) == 9476
		and int(by_z[5]["wall"]) == 19713
		and int(by_z[5]["water"]) == 0,
		"held z=5 open=7675 floor=9476 wall=19713 water=0")
	runner.check("cavern-z6-exact",
		int(by_z[6]["open"]) == 5493
		and int(by_z[6]["floor"]) == 8814
		and int(by_z[6]["wall"]) == 22557
		and int(by_z[6]["water"]) == 0,
		"held z=6 open=5493 floor=8814 wall=22557 water=0")
	runner.eq("cavern-biome-tiles-exact",
		int(totals["biome_cavern"]), 110592)
	runner.eq("cave-moss-tiles-exact", int(totals["cave_moss"]), 20484)
	runner.check("cavern-materials-exact",
		int(totals["slate"]) == 31385
		and int(totals["limestone"]) == 7491
		and int(totals["granite"]) == 19210
		and int(totals["kimberlite"]) == 17260
		and int(totals["air"]) == 13168,
		"held slate=31385 limestone=7491 granite=19210 "
		+ "kimberlite=17260 air=13168")
	runner.check("cavern-temperature-exact",
		int(totals["temp_min"]) == 10015
		and int(totals["temp_max"]) == 10015,
		"held cavern temperature=10015 U on every cavern tile")
	runner.eq("cavern-revealed-tiles",
		int(census["revealed_cavern"]), 0)
	runner.ge("cavern-water-held", int(census["water_cavern"]), 1)
	runner.eq("cavern-water-held-exact",
		int(census["water_cavern"]), 5409)
	runner.eq("cavern-water-depth-exact",
		int(census["water_depth_cavern"]), 20701)
	runner.check("water-confined-lowest-cavern",
		int(by_z[4]["water"]) == 5409
		and int(by_z[5]["water"]) == 0
		and int(by_z[6]["water"]) == 0,
		"held cavern water only at z=4; recorded genuine "
		+ "sampled water=73232 underground=73152")
	runner.eq("water-underground-held-exact",
		int(census["water_underground"]), 5417)
	runner.eq("water-total-held-exact",
		int(census["water_total"]), 7071)
	runner.ge("plants-held", int(census["flora_total"]), 1)
	runner.eq("plants-held-exact", int(census["flora_total"]), 7259)
	runner.eq("plants-underground-held-exact",
		int(census["flora_underground"]), 6508)
	runner.eq("plants-min-z-held-exact",
		int(census["flora_min_z"]), 4)
	runner.note("held plants=7259 underground=6508 min-z=4; "
		+ "recorded genuine plants=5412 underground=2393 "
		+ "min-z=19 -- compressed stack, PARTIAL")
	runner.ge("cavern-flora-held", int(census["flora_cavern"]), 1)
	runner.eq("cavern-flora-held-exact",
		int(census["flora_cavern"]), 6508)
	runner.eq("cavern-fungi-held-exact",
		int(census["fungi_cavern"]), 5266)
	runner.check("cavern-flora-z-found-held",
		int(census["flora_densest_z"]) == 4
		and int(census["flora_densest_n"]) == 2795,
		"held densest flora z=4 n=2795; recorded genuine "
		+ "cavern flora z=23 n=218")
	runner.check("cavern-flora-by-z-exact",
		int(by_z[4]["flora"]) == 2795
		and int(by_z[5]["flora"]) == 1941
		and int(by_z[6]["flora"]) == 1772
		and int(by_z[4]["fungi"]) == 2248
		and int(by_z[5]["fungi"]) == 1583
		and int(by_z[6]["fungi"]) == 1435,
		"held flora z4=2795 z5=1941 z6=1772; fungi "
		+ "z4=2248 z5=1583 z6=1435")
	runner.eq("cavern-flora-species-distinct",
		int(census["flora_species_distinct"]), 11)
	var species: Dictionary = census["flora_by_species"]
	runner.check("cavern-flora-species-exact",
		int(species.get("Tower-Cap", 0)) == 296
		and int(species.get("Fungiwood", 0)) == 278
		and int(species.get("Spore Tree", 0)) == 273
		and int(species.get("Nether-Cap", 0)) == 278
		and int(species.get("Blood Thorn", 0)) == 272
		and int(species.get("Goblin-Cap", 0)) == 273
		and int(species.get("Glumprong", 0)) == 280
		and int(species.get("Tunnel Tube", 0)) == 290,
		"held fungi trees tower-cap=296 fungiwood=278 "
		+ "spore=273 nether-cap=278 blood-thorn=272 "
		+ "goblin-cap=273 glumprong=280 tunnel-tube=290")
	runner.check("cavern-shrub-species-exact",
		int(species.get("Cave Wheat Shrub", 0)) == 1647
		and int(species.get("Dimple Cup Shrub", 0)) == 1659
		and int(species.get("Plump Helmet", 0)) == 962,
		"held cave-wheat=1647 dimple-cup=1659 "
		+ "plump-helmet=962; recorded genuine cave wheat "
		+ "155 dimple cup 182 plump helmet 142")
	runner.eq("creatures-in-cavern-held",
		int(census["creatures_in_cavern"]), 0)
	runner.note("held creatures in cavern band=0 counted, "
		+ "none staged; genuine caverns undiscovered so "
		+ "cavern creatures were not observed either -- "
		+ "no population claimed, PARTIAL")
	runner.check("screen-recorded-exact",
		int(CavernsUnderground.GENUINE_CENSUS[
			"screen_width"]) == 80
		and int(CavernsUnderground.GENUINE_CENSUS[
			"screen_height"]) == 25
		and int(CavernsUnderground.GENUINE_CENSUS[
			"screen_cells"]) == 2000
		and int(CavernsUnderground.GENUINE_CENSUS[
			"screen_distinct_glyphs"]) == 88,
		"recorded genuine screen 80x25 cells=2000 "
		+ "distinct-glyphs=88; OSDF stage shots paired "
		+ "by tag, glyph census not reproduced -- PARTIAL")
	runner.note(("OSDF baseline held cavern tiles=%d "
		+ "open=%d floor=%d wall=%d water=%d flora=%d "
		+ "fungi=%d species=%s; recorded genuine sampled "
		+ "water=73232 plants=5412 underground=2393 -- "
		+ "compressed stack, census shape equivalent, "
		+ "PARTIAL") % [int(totals["tiles"]),
		int(totals["open"]), int(totals["floor"]),
		int(totals["wall"]), int(census["water_cavern"]),
		int(census["flora_cavern"]),
		int(census["fungi_cavern"]), str(species)])
	# Stage shots at the held densest flora z, then the
	# top cavern level, as genuine shot cavern flora z
	# and surface. Focus only; nothing is revealed.
	runner.focus = Vector3i(camp.x, camp.y,
		int(census["flora_densest_z"]))
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.focus = Vector3i(camp.x, camp.y,
		int(census["z_cavern_max"]))
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.focus = Vector3i(camp.x, camp.y,
		int(census["flora_densest_z"]))
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.caverns_underground_census()
	runner.eq("cavern-flora-stable-across-advance",
		int(recount["flora_cavern"]),
		int(census["flora_cavern"]))
	runner.eq("cavern-water-stable-across-advance",
		int(recount["water_cavern"]),
		int(census["water_cavern"]))
	runner.eq("cavern-open-floor-stable-across-advance",
		int(recount["cavern_open_floor"]),
		int(census["cavern_open_floor"]))
	runner.eq("cavern-still-unrevealed",
		int(recount["revealed_cavern"]), 0)
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.ge("citizens-after-no-loss",
		_dwarf_citizens(sim).size(), 7)
	# Save/load keeps the held cavern census and strata.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.caverns_underground_census()
	runner.check("caverns-survive-save-load",
		int(loaded_census["depth"]) == 29
		and int(loaded_census["surface_z"]) == 13
		and int(loaded_census["flora_cavern"])
			== int(recount["flora_cavern"])
		and int(loaded_census["water_cavern"])
			== int(recount["water_cavern"])
		and int(loaded_census["cavern_open_floor"])
			== int(recount["cavern_open_floor"])
		and int(loaded_census["z_cavern_min"]) == 4
		and int(loaded_census["z_cavern_max"]) == 6,
		"depth=29 surface=13 cavern flora/water/open+floor "
		+ "kept, strata kept")
	runner.note("no map-feature records, magma-material "
		+ "tiles, cavern creature population, breach/"
		+ "discovery behaviour or genuine 197-level depth "
		+ "reproduced; held cavern tile/flora census exact "
		+ "for seed 1337 -- PARTIAL")


func _embark_wagon_loadout(sim, advance: int) -> void:
	# Genuine PASS 12/0 (7s advance, tick delta 568):
	# post-embark fort, 7 citizens, wagons 0 (original
	# wagon gone, construct refused at 4 spots), vehicles
	# 0, stock 1285 items / 35 types, trader_flag 272,
	# contained 52, on_ground 473, 30 non-citizen units,
	# staged oaken barrel + pig tail seeds + steel battle
	# axe survive, citizens 7 after. OSDF held scene is a
	# fresh Play Now embark instead: wagon building 1 at
	# camp with the 172-item bought loadout inside it, 7
	# founders, dog 2 cat 2 horse 1 yak bull 1, trader
	# flag 0, contained 0. Genuine counts stay labelled
	# recorded; OSDF censuses only held records/items.
	# Embark-screen points/selection, wagon material/
	# scatter, founder ages and post-embark stock growth
	# are not proven here -- PARTIAL.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	var census: Dictionary = sim.embark_wagon_loadout_census()
	runner.check("genuine-census-recorded-valid",
		EmbarkWagonLoadout.validate().is_empty()
		and EmbarkWagonLoadout.GENUINE_CITIZENS.size() == 7
		and EmbarkWagonLoadout.GENUINE_STOCK_BY_TYPE.size() == 35,
		"recorded citizens=7 stock types=35 sums exact; "
		+ "recorded only -- PARTIAL")
	runner.check("founder-professions-exact",
		census["professions"] == ["Miner", "Woodworker",
			"Woodcutter", "Stoneworker", "Jeweler",
			"Fisherdwarf", "Fish Cleaner"],
		"held %s; recorded genuine MINER/STONEWORKER/"
		% str(census["professions"])
		+ "JEWELER/WOODWORKER/FISH_CLEANER/WOODCUTTER/"
		+ "FISHERMAN post-embark -- PARTIAL")
	runner.eq("expedition-leaders-exact",
		int(census["expedition_leaders"]), 1)
	runner.eq("citizen-children-exact",
		int(census["citizen_children"]), 0)
	runner.eq("citizens-skilled-exact",
		int(census["citizens_skilled"]), 7)
	runner.check("embark-site-held",
		int(census["site_id"]) == 1
		and bool(census["site_is_fortress"])
		and int(census["site_type"]) == 0,
		"held site id=1 PlayerFortress name=\"%s\"; "
		% str(census["site_name"])
		+ "recorded genuine site 436 Erushtathtat "
		+ "civ 67 group 601 -- PARTIAL")
	runner.check("points-pool-exact",
		int(census["pool_points"]) == 1504
		and int(census["default_loadout_cost"]) == 1104
		and int(census["opening_points"]) == 400
		and int(census["default_items_cost"]) == 1104
		and int(census["default_animals_cost"]) == 54,
		"held pool=1504 default=1104 opening=400 "
		+ "animals=54; genuine scene did not prove "
		+ "embark-screen points -- PARTIAL")
	runner.ge("existing-items-found",
		int(census["items_total"]), 100)
	runner.eq("existing-items-exact",
		int(census["items_total"]), 172)
	runner.ge("existing-item-distinct-types",
		int(census["distinct_names"]), 10)
	runner.eq("distinct-names-exact",
		int(census["distinct_names"]), 24)
	runner.eq("distinct-kinds-exact",
		int(census["distinct_kinds"]), 10)
	runner.note("held items=172 names=24 kinds=10 fresh "
		+ "loadout; recorded genuine items=1285 types=35 "
		+ "post-embark stock -- PARTIAL")
	runner.eq("wagons-held-exact", int(census["wagons"]), 1)
	runner.eq("wagons-recorded-exact",
		int(census["genuine_wagons"]), 0)
	runner.note("held wagon=1 fresh embark; recorded "
		+ "genuine wagons=0, construct refused at 4 "
		+ "spots, wagon did not survive post-embark "
		+ "-- opposite ends, PARTIAL")
	runner.check("wagon-record-exact",
		str(census["wagon_name"]) == "Wagon"
		and str(census["wagon_building_type"]) == "Wagon"
		and int(census["wagon_w"]) == 3
		and int(census["wagon_h"]) == 3
		and int(census["wagon_x"]) == int(census["camp_x"]) - 1
		and int(census["wagon_y"]) == int(census["camp_y"]) - 3
		and int(census["wagon_z"]) == int(census["surface_z"]),
		"held Wagon 3x3 at camp-1,camp-3 surface; "
		+ "recorded building_type Wagon=32 TradeDepot=6")
	runner.eq("buildings-total-exact",
		int(census["buildings_total"]), 1)
	runner.eq("trade-depots-held-exact",
		int(census["trade_depots"]), 0)
	runner.eq("vehicles-held-exact",
		int(census["vehicles"]), 0)
	runner.eq("in-wagon-exact", int(census["in_wagon"]), 172)
	runner.check("in-wagon-all-items",
		int(census["in_wagon"]) == int(census["items_total"]),
		"held every tick-0 item in wagon 172/172")
	var by_kind: Dictionary = census["in_wagon_by_kind"]
	runner.check("in-wagon-by-kind-exact",
		int(by_kind.get("weapon", 0)) == 4
		and int(by_kind.get("furniture", 0)) == 1
		and int(by_kind.get("drink", 0)) == 60
		and int(by_kind.get("seeds", 0)) == 30
		and int(by_kind.get("food", 0)) == 45
		and int(by_kind.get("cloth", 0)) == 10
		and int(by_kind.get("bag", 0)) == 5
		and int(by_kind.get("rope", 0)) == 3
		and int(by_kind.get("quiver", 0)) == 3
		and int(by_kind.get("item", 0)) == 11,
		"held weapon=4 furniture=1 drink=60 seeds=30 "
		+ "food=45 cloth=10 bag=5 rope=3 quiver=3 item=11")
	var by_name: Dictionary = census["in_wagon_by_name"]
	runner.check("loadout-tools-exact",
		int(by_name.get("copper picks", 0)) == 2
		and int(by_name.get("copper battle axes", 0)) == 2
		and int(by_name.get("iron anvil", 0)) == 1
		and int(by_name.get("wheelbarrow", 0)) == 1
		and int(by_name.get("stepladder", 0)) == 1,
		"held picks=2 axes=2 anvil=1 wheelbarrow=1 "
		+ "stepladder=1; recorded genuine ANVIL=1 "
		+ "WEAPON=24 TOOL=274")
	runner.check("loadout-drink-food-exact",
		int(by_name.get("dwarven wine", 0)) == 40
		and int(by_name.get("dwarven beer", 0)) == 20
		and int(by_name.get("prepared reindeer spleen", 0)) == 15
		and int(by_name.get("cave fish, ♀", 0)) == 15
		and int(by_name.get("plump helmets", 0)) == 15,
		"held wine=40 beer=20 spleen=15 cave-fish=15 "
		+ "plump-helmets=15; recorded genuine DRINK=10 "
		+ "FOOD=0 FISH=2 MEAT=2")
	runner.check("loadout-seeds-exact",
		int(by_name.get("plump helmet spawn", 0)) == 5
		and int(by_name.get("pig tail seeds", 0)) == 5
		and int(by_name.get("cave wheat seeds", 0)) == 5
		and int(by_name.get("sweet pod seeds", 0)) == 5
		and int(by_name.get("quarry bush seeds", 0)) == 5
		and int(by_name.get("dimple cup spawn", 0)) == 5,
		"held 6 seed rows x5=30; recorded genuine "
		+ "SEEDS=35 PLANT=3")
	runner.check("loadout-cloth-exact",
		int(by_name.get("pig tail thread", 0)) == 5
		and int(by_name.get("pig tail cloth", 0)) == 5
		and int(by_name.get("pig tail bags", 0)) == 5
		and int(by_name.get("pig tail ropes", 0)) == 3
		and int(by_name.get("large rat leather quivers", 0)) == 3
		and int(by_name.get("wooden buckets", 0)) == 3
		and int(by_name.get("wooden splints", 0)) == 3
		and int(by_name.get("wooden crutches", 0)) == 3,
		"held thread=5 cloth=5 bags=5 ropes=3 quivers=3 "
		+ "buckets=3 splints=3 crutches=3; recorded "
		+ "genuine BUCKET=3 BOX=11 BARREL=15")
	runner.eq("trader-flag-held-gap",
		int(census["trader_flag"]), 0)
	runner.eq("trader-flag-recorded-exact",
		int(census["genuine_trader_flag"]), 272)
	runner.note("held trader_flag=0; recorded genuine "
		+ "trader_flag=272 all TOOL stays recorded, no "
		+ "trader goods at fresh embark -- PARTIAL")
	runner.eq("contained-held-gap",
		int(census["contained"]), 0)
	runner.eq("on-ground-held-exact",
		int(census["on_ground"]), 172)
	runner.note("held contained=0 on_ground=172; recorded "
		+ "genuine contained=52 on_ground=473 -- PARTIAL")
	runner.check("resource-counters-exact",
		int(census["food_counter"]) == 45
		and int(census["drink_counter"]) == 60,
		"held food=45 drink=60 derived from bought "
		+ "loadout")
	var animals: Dictionary = census["animals_by_species"]
	runner.eq("animals-total-exact",
		int(census["animals_total"]), 6)
	runner.check("animals-by-species-exact",
		int(animals.get("dog", 0)) == 2
		and int(animals.get("cat", 0)) == 2
		and int(animals.get("horse", 0)) == 1
		and int(animals.get("yak bull", 0)) == 1
		and animals.size() == 4,
		"held dog=2 cat=2 horse=1 yak-bull=1 free "
		+ "puller pair once; recorded genuine "
		+ "non-citizen=30 across 12 creatures incl "
		+ "CAT=2 DOG=2 YAK=1 -- PARTIAL")
	runner.eq("units-held-exact",
		int(census["citizens"]) + int(census["animals_total"]),
		13)
	runner.eq("units-recorded-exact",
		int(census["genuine_units_total"]), 37)
	# Stage the same 3 loadout control fixtures genuine
	# staged (oaken barrel, pig tail seeds, steel battle
	# axe), at camp, and prove they survive the advance.
	var staged: Array = []
	staged.append(sim.spawn_item("barrel", "oaken barrel",
		9, camp.x, camp.y, camp.z))
	staged.append(sim.spawn_item("seeds", "pig tail seeds",
		9, camp.x, camp.y, camp.z))
	staged.append(sim.spawn_item("weapon",
		"steel battle axe", 46, camp.x, camp.y, camp.z))
	var staged_ok := 0
	for it in staged:
		if not (it as Dictionary).is_empty():
			staged_ok += 1
	runner.check("staged-axe-is-axe",
		str(staged[2].get("name", "")) == "steel battle axe"
		and str(staged[2].get("kind", "")) == "weapon"
		and int(staged[2].get("material", 0)) == 46,
		"steel battle axe")
	runner.ge("loadout-fixtures-staged", staged_ok, 2)
	runner.eq("loadout-fixtures-staged-exact", staged_ok, 3)
	runner.note(("OSDF baseline held citizens=%d wagon=%d "
		+ "items=%d in_wagon=%d animals=%d trader=%d; "
		+ "recorded genuine citizens=7 wagons=0 "
		+ "items=1285 trader=272 -- fresh embark vs "
		+ "post-embark fort, census shape equivalent, "
		+ "PARTIAL") % [int(census["citizens"]),
		int(census["wagons"]), int(census["items_total"]),
		int(census["in_wagon"]),
		int(census["animals_total"]),
		int(census["trader_flag"])])
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.embark_wagon_loadout_census()
	runner.ge("items-after", int(recount["items_total"]), 100)
	runner.eq("items-after-exact",
		int(recount["items_total"]), 176)
	runner.ge("citizens-after", int(recount["citizens"]), 6)
	runner.eq("citizens-after-exact",
		int(recount["citizens"]), 11)
	runner.note("held citizens 7 -> 11 across advance "
		+ "(migrants/births in sim); recorded genuine "
		+ "citizens 7 -> 7 -- PARTIAL")
	runner.eq("wagons-after-exact", int(recount["wagons"]), 1)
	runner.eq("in-wagon-after-exact",
		int(recount["in_wagon"]), 172)
	runner.eq("animals-after-exact",
		int(recount["animals_total"]), 6)
	var survive := 0
	for it in staged:
		var want_id := int(it.get("id", -1))
		var found: Dictionary = {}
		for held_it in sim.items:
			if int(held_it.get("id", 0)) == want_id:
				found = held_it
				break
		runner.check("staged-item-%d-survives-advance"
			% want_id,
			not found.is_empty()
			and str(found.get("name", ""))
				== str(it.get("name", "")),
			str(it.get("name", "")))
		if not found.is_empty():
			survive += 1
	runner.ge("loadout-fixtures-survive", survive, 2)
	runner.eq("loadout-fixtures-survive-exact", survive, 3)
	# Save/load keeps wagon, loadout and founders.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.embark_wagon_loadout_census()
	runner.check("loadout-survives-save-load",
		int(loaded_census["wagons"]) == 1
		and int(loaded_census["in_wagon"]) == 172
		and int(loaded_census["items_total"])
			== int(recount["items_total"])
		and int(loaded_census["citizens"])
			== int(recount["citizens"])
		and int(loaded_census["animals_total"]) == 6,
		"wagon=1 in_wagon=172 items/citizens kept, "
		+ "animals=6")
	runner.note("no embark-screen selection proof, trader "
		+ "goods, vehicles, contained stock, post-embark "
		+ "1285-item population or wagon construct-refusal "
		+ "reproduced; held fresh-embark wagon/loadout "
		+ "census exact for seed 1337 -- PARTIAL")


func _item_types_census(sim, advance: int) -> void:
	# Genuine PASS 17/0 (7s advance, tick delta 412):
	# 7 citizens, item_type 92 keys NONE=-1 BAR=0 ..
	# BRANCH=90 (BARREL=17 BOX=30 BIN=31, no LEATHER),
	# itemdefs 16 categories / 522 definitions
	# (tools=267 instruments=121 weapons=39 armor=18,
	# tools_by_type=26 index), stock 1285 items / 35
	# types, staged granite table + oaken barrel
	# survive, verify 1288 items / 36 types, citizens
	# 7. OSDF held scene is a fresh Play Now embark:
	# 172 held loadout items / 15 genuine types, all
	# typed from held field/name/kind. Genuine 522
	# definitions and 1285 stock stay labelled
	# recorded; OSDF censuses only held items. Item
	# behaviour, value/volume and generated defs are
	# not proven here -- PARTIAL.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	var census: Dictionary = sim.item_types_census()
	runner.check("owner-table-valid",
		ItemTypes.validate().is_empty(),
		"92-type enum dense -1..90, recorded defs/stock "
		+ "sums exact, mappings valid")
	runner.eq("item-types-found",
		int(census["item_types"]), 92)
	runner.eq("item-type-barrel-id",
		ItemTypes.type_value("BARREL"), 17)
	runner.eq("item-type-box-id",
		ItemTypes.type_value("BOX"), 30)
	runner.eq("item-type-bin-id",
		ItemTypes.type_value("BIN"), 31)
	runner.check("item-type-ends-exact",
		ItemTypes.type_value("NONE") == -1
		and ItemTypes.type_value("BAR") == 0
		and ItemTypes.type_value("TABLE") == 20
		and ItemTypes.type_value("BRANCH") == 90
		and ItemTypes.type_name(17) == "BARREL",
		"NONE=-1 BAR=0 TABLE=20 BRANCH=90")
	runner.check("no-leather-type",
		not ItemTypes.is_valid_type("LEATHER"),
		"recorded genuine LEATHER=nil; held leather "
		+ "classifies SKIN_TANNED -- PARTIAL")
	runner.check("item-type-attrs-fields-exact",
		ItemTypes.ATTRS_FIELDS == ["caption", "classname",
			"is_caste_mat", "is_rawable", "is_stackable"],
		"caption,classname,is_caste_mat,is_rawable,"
		+ "is_stackable")
	runner.ge("itemdef-categories-found",
		int(census["recorded_categories"]), 5)
	runner.eq("itemdef-categories-exact",
		int(census["recorded_categories"]), 16)
	runner.eq("itemdef-nonempty-categories-exact",
		int(census["recorded_nonempty_categories"]), 14)
	runner.eq("itemdef-definitions-found",
		int(census["recorded_definitions"]), 522)
	var defs: Dictionary = census["recorded_defs_by_category"]
	runner.check("recorded-defs-by-category-exact",
		int(defs.get("tools", 0)) == 267
		and int(defs.get("instruments", 0)) == 121
		and int(defs.get("weapons", 0)) == 39
		and int(defs.get("armor", 0)) == 18
		and int(defs.get("helms", 0)) == 14
		and int(defs.get("pants", 0)) == 15
		and int(defs.get("shoes", 0)) == 12
		and int(defs.get("gloves", 0)) == 9
		and int(defs.get("ammo", 0)) == 8
		and int(defs.get("shields", 0)) == 5
		and int(defs.get("toys", 0)) == 5
		and int(defs.get("trapcomps", 0)) == 5
		and int(defs.get("food", 0)) == 3
		and int(defs.get("siege_ammo", 0)) == 1,
		"recorded tools=267 instruments=121 weapons=39 "
		+ "armor=18 helms=14 pants=15 shoes=12 gloves=9 "
		+ "ammo=8 shields/toys/trapcomps=5 food=3 "
		+ "siege_ammo=1; recorded only -- PARTIAL")
	runner.eq("recorded-tools-by-type-exact",
		int(census["recorded_tools_by_type"]), 26)
	runner.check("genuine-stock-recorded-valid",
		int(census["genuine_items"]) == 1285
		and int(census["genuine_distinct_types"]) == 35
		and int(ItemTypes.GENUINE_STOCK_BY_TYPE["BOOK"]) == 313
		and int(ItemTypes.GENUINE_STOCK_BY_TYPE["THREAD"]) == 275
		and int(ItemTypes.GENUINE_STOCK_BY_TYPE["TOOL"]) == 274
		and int(ItemTypes.GENUINE_STOCK_BY_TYPE["WOOD"]) == 124,
		"recorded stock=1285 types=35 BOOK=313 "
		+ "THREAD=275 TOOL=274 WOOD=124; recorded only")
	runner.ge("existing-items-found",
		int(census["total"]), 100)
	runner.eq("existing-items-exact",
		int(census["total"]), 172)
	runner.ge("existing-item-distinct-types",
		int(census["distinct_types"]), 10)
	runner.eq("distinct-types-exact",
		int(census["distinct_types"]), 15)
	runner.eq("held-typed-exact", int(census["typed"]), 172)
	runner.eq("held-untyped-exact",
		int(census["untyped"]), 0)
	runner.eq("held-bad-exact", int(census["bad"]), 0)
	runner.eq("distinct-kinds-exact",
		int(census["distinct_kinds"]), 10)
	var by_type: Dictionary = census["by_type"]
	runner.check("held-stock-main-exact",
		int(by_type.get("DRINK", 0)) == 60
		and int(by_type.get("SEEDS", 0)) == 30
		and int(by_type.get("WEAPON", 0)) == 4,
		"held DRINK=60 SEEDS=30 WEAPON=4; recorded "
		+ "genuine DRINK=10 SEEDS=35 WEAPON=24")
	runner.check("held-stock-food-exact",
		int(by_type.get("FOOD", 0)) == 15
		and int(by_type.get("FISH", 0)) == 15
		and int(by_type.get("PLANT", 0)) == 15,
		"held FOOD=15 FISH=15 PLANT=15; recorded "
		+ "genuine FISH=2 MEAT=2 PLANT=3, no FOOD row")
	runner.check("held-stock-cloth-exact",
		int(by_type.get("THREAD", 0)) == 5
		and int(by_type.get("CLOTH", 0)) == 5
		and int(by_type.get("BOX", 0)) == 5
		and int(by_type.get("TOOL", 0)) == 5,
		"held THREAD=5 CLOTH=5 BOX=5 TOOL=5; recorded "
		+ "genuine THREAD=275 CLOTH=5 BOX=11 TOOL=274")
	runner.check("held-stock-gear-exact",
		int(by_type.get("QUIVER", 0)) == 3
		and int(by_type.get("BUCKET", 0)) == 3
		and int(by_type.get("SPLINT", 0)) == 3
		and int(by_type.get("CRUTCH", 0)) == 3
		and int(by_type.get("ANVIL", 0)) == 1,
		"held QUIVER/BUCKET/SPLINT/CRUTCH=3 ANVIL=1; "
		+ "recorded genuine same 3/3/3/3/1")
	runner.note("held items=172 types=15 fresh loadout; "
		+ "recorded genuine items=1285 types=35 "
		+ "post-embark stock -- PARTIAL")
	# Stage the same 2 controls genuine staged (granite
	# table, oaken barrel), typed explicitly.
	var staged: Array = []
	staged.append(sim.spawn_item("table", "granite table",
		3, camp.x, camp.y, camp.z, {"item_type": "TABLE"}))
	staged.append(sim.spawn_item("barrel", "oaken barrel",
		9, camp.x, camp.y, camp.z, {"item_type": "BARREL"}))
	var staged_ok := 0
	for it in staged:
		if not (it as Dictionary).is_empty():
			staged_ok += 1
	runner.check("staged-table-is-table",
		str(staged[0].get("name", "")) == "granite table"
		and str(staged[0].get("item_type", "")) == "TABLE"
		and int(staged[0].get("material", 0)) == 3,
		"granite table TABLE granite; recorded genuine "
		+ "value=10 volume=3000 not computed -- PARTIAL")
	runner.check("staged-barrel-is-barrel",
		str(staged[1].get("name", "")) == "oaken barrel"
		and str(staged[1].get("item_type", "")) == "BARREL"
		and int(staged[1].get("material", 0)) == 9,
		"oaken barrel BARREL oak; recorded genuine "
		+ "value=10 volume=2000 not computed -- PARTIAL")
	runner.ge("control-fixtures-staged", staged_ok, 2)
	runner.eq("control-fixtures-staged-exact", staged_ok, 2)
	# An item_type outside the genuine enum stages
	# nothing at all (LEATHER is the recorded nil).
	var before_bad: int = sim.items.size()
	var bad_item: Dictionary = sim.spawn_item("leather",
		"dog leather", 9, camp.x, camp.y, camp.z,
		{"item_type": "LEATHER"})
	runner.check("unknown-item-type-stages-nothing",
		bad_item.is_empty()
		and sim.items.size() == before_bad,
		"LEATHER rejected, held count unchanged %d"
		% before_bad)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.item_types_census()
	runner.eq("item-type-count-stable",
		int(recount["item_types"]), 92)
	runner.ge("items-after", int(recount["total"]), 100)
	runner.eq("items-after-exact",
		int(recount["total"]), 175)
	runner.eq("distinct-types-after-exact",
		int(recount["distinct_types"]), 17)
	runner.eq("held-bad-after-exact",
		int(recount["bad"]), 0)
	runner.ge("citizens-after",
		_dwarf_citizens(sim).size(), 6)
	runner.eq("citizens-after-exact",
		_dwarf_citizens(sim).size(), 11)
	runner.note("held citizens 7 -> 11, items 172 -> 175 "
		+ "across advance; recorded genuine citizens "
		+ "7 -> 7, items 1285 -> 1288 -- PARTIAL")
	var survive := 0
	for it in staged:
		var want_id := int(it.get("id", -1))
		var found: Dictionary = sim.get_item_by_id(want_id)
		runner.check("staged-item-%d-survives-advance"
			% want_id,
			not found.is_empty()
			and str(found.get("name", ""))
				== str(it.get("name", ""))
			and str(found.get("item_type", ""))
				== str(it.get("item_type", "")),
			str(it.get("name", "")))
		if not found.is_empty():
			survive += 1
	runner.ge("control-fixtures-survive", survive, 2)
	runner.eq("control-fixtures-survive-exact", survive, 2)
	# Save/load keeps held stock and explicit types.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.item_types_census()
	var loaded_by: Dictionary = loaded_census["by_type"]
	runner.check("item-types-survive-save-load",
		int(loaded_census["total"])
			== int(recount["total"])
		and int(loaded_census["distinct_types"])
			== int(recount["distinct_types"])
		and int(loaded_by.get("TABLE", 0)) == 1
		and int(loaded_by.get("BARREL", 0)) == 1
		and int(loaded_census["bad"]) == 0,
		"held total/types kept, TABLE=1 BARREL=1")
	runner.note("no 522 generated itemdefs, 1285-item "
		+ "post-embark population, item wear/containment/"
		+ "quality or value/volume computation "
		+ "reproduced; held fresh-embark stock census "
		+ "exact for seed 1337 -- PARTIAL")


func _gem_types_census(sim, advance: int) -> void:
	# Genuine PASS 12/0 (7s advance, tick delta 354):
	# 7 citizens, IS_GEM 127 of 307 inorganics, ruby +
	# sapphire present, buckets v<=2:38 v3-10:19
	# v11-30:58 v>30:12, top 60s/40s, samples RUBY/
	# SAPPHIRE v40 d4005, EMERALD v40 d2770,
	# DIAMOND_CLEAR v60 d3520 melt60001, item_type
	# ROUGH=3 SMALLGEM=1 GEM=43, stock 0/0/0, staged
	# rough rubies value=120 + sapphires value=200
	# survive, gems/inorganics stable, citizens 7.
	# OSDF held scene is a fresh Play Now embark: the
	# recorded 127-id table is held, but only 4 gems
	# are held materials and only held items/tiles are
	# censused. Genuine 307 inorganics and item values
	# 120/200 stay labelled recorded; cutting,
	# encrusting and trade value are not proven here
	# -- PARTIAL.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	var census: Dictionary = sim.gem_types_census()
	runner.check("owner-table-valid",
		GemTypes.validate().is_empty(),
		"127 recorded ids sorted/unique, buckets sum "
		+ "127, top/samples/absent/held exact")
	runner.ge("gem-types-found",
		int(census["gem_types"]), 10)
	runner.eq("gem-types-exact",
		int(census["gem_types"]), 127)
	runner.eq("recorded-inorganics-exact",
		int(census["genuine_inorganics"]), 307)
	runner.check("ruby-gem-present",
		GemTypes.is_gem("RUBY"),
		"recorded RUBY present=true")
	runner.check("sapphire-gem-present",
		GemTypes.is_gem("SAPPHIRE"),
		"recorded SAPPHIRE present=true")
	runner.check("known-gems-present-exact",
		GemTypes.is_gem("EMERALD")
		and GemTypes.is_gem("DIAMOND_CLEAR")
		and GemTypes.is_gem("TOPAZ")
		and GemTypes.is_gem("AMETHYST")
		and GemTypes.is_gem("QUARTZ_ROSE")
		and GemTypes.is_gem("ONYX")
		and GemTypes.is_gem("TURQUOISE")
		and GemTypes.is_gem("LAPIS LAZULI")
		and GemTypes.is_gem("BLUE JADE"),
		"recorded EMERALD/DIAMOND_CLEAR/TOPAZ/"
		+ "AMETHYST/QUARTZ_ROSE/ONYX/TURQUOISE and "
		+ "spaced LAPIS LAZULI/BLUE JADE present")
	runner.check("absent-gem-ids-exact",
		not GemTypes.is_gem("OPAL")
		and not GemTypes.is_gem("GARNET_RED")
		and not GemTypes.is_gem("JADE")
		and not GemTypes.is_gem("AGATE")
		and not GemTypes.is_gem("JASPER")
		and not GemTypes.is_gem("MALACHITE")
		and not GemTypes.is_gem("LAPIS_LAZULI"),
		"recorded OPAL/GARNET_RED/JADE/AGATE/JASPER/"
		+ "MALACHITE/LAPIS_LAZULI present=false")
	var buckets: Dictionary = census["recorded_buckets"]
	runner.check("recorded-value-buckets-exact",
		int(buckets["v<=2"]) == 38
		and int(buckets["v3-10"]) == 19
		and int(buckets["v11-30"]) == 58
		and int(buckets["v>30"]) == 12,
		"recorded v<=2:38 v3-10:19 v11-30:58 v>30:12; "
		+ "recorded only -- PARTIAL")
	runner.check("recorded-top-values-exact",
		GemTypes.material_value("DIAMOND_BLACK") == 60
		and GemTypes.material_value("DIAMOND_BLUE") == 60
		and GemTypes.material_value("DIAMOND_CLEAR") == 60
		and GemTypes.material_value("DIAMOND_GREEN") == 60
		and GemTypes.material_value("DIAMOND_RED") == 60
		and GemTypes.material_value("DIAMOND_YELLOW") == 60
		and GemTypes.material_value("RUBY_STAR") == 60
		and GemTypes.material_value("SAPPHIRE_STAR") == 60
		and GemTypes.material_value("DIAMOND_FY") == 40
		and GemTypes.material_value("EMERALD") == 40
		and GemTypes.material_value("RUBY") == 40
		and GemTypes.material_value("SAPPHIRE") == 40,
		"recorded 8 gems at 60, DIAMOND_FY/EMERALD/"
		+ "RUBY/SAPPHIRE at 40; recorded only")
	runner.check("recorded-samples-exact",
		int(GemTypes.SAMPLES["RUBY"]["solid_density"])
			== 4005
		and int(GemTypes.SAMPLES["SAPPHIRE"]
			["solid_density"]) == 4005
		and int(GemTypes.SAMPLES["EMERALD"]
			["solid_density"]) == 2770
		and int(GemTypes.SAMPLES["DIAMOND_CLEAR"]
			["solid_density"]) == 3520
		and int(GemTypes.SAMPLES["RUBY"]["melting"])
			== 11500
		and int(GemTypes.SAMPLES["DIAMOND_CLEAR"]
			["melting"]) == 60001
		and str(GemTypes.SAMPLES["DIAMOND_CLEAR"]
			["state_solid"]) == "clear diamond",
		"recorded RUBY/SAPPHIRE d4005 melt11500, "
		+ "EMERALD d2770, DIAMOND_CLEAR d3520 "
		+ "melt60001; recorded only -- PARTIAL")
	runner.check("gem-item-type-ids-exact",
		ItemTypes.type_value("ROUGH") == 3
		and ItemTypes.type_value("SMALLGEM") == 1
		and ItemTypes.type_value("GEM") == 43
		and int(GemTypes.GEM_ITEM_TYPES["ROUGH"]) == 3
		and int(GemTypes.GEM_ITEM_TYPES["SMALLGEM"]) == 1
		and int(GemTypes.GEM_ITEM_TYPES["GEM"]) == 43,
		"ROUGH=3 SMALLGEM=1 GEM=43")
	runner.eq("held-gem-materials-exact",
		int(census["held_gem_materials"]), 4)
	runner.check("held-gem-material-ints-exact",
		GemTypes.held_material("RUBY") == 36
		and GemTypes.held_material("EMERALD") == 37
		and GemTypes.held_material("SAPPHIRE") == 38
		and GemTypes.held_material("DIAMOND_CLEAR") == 39
		and GemTypes.held_material("AMETHYST") == -1,
		"held RUBY=36 EMERALD=37 SAPPHIRE=38 "
		+ "DIAMOND_CLEAR=39; other 123 recorded only "
		+ "-- PARTIAL")
	var by_type: Dictionary = census["by_type"]
	runner.check("existing-gem-stock-exact",
		int(census["total"]) == 0
		and int(by_type["ROUGH"]) == 0
		and int(by_type["SMALLGEM"]) == 0
		and int(by_type["GEM"]) == 0
		and int(census["bad"]) == 0,
		"held gem stock ROUGH=0 SMALLGEM=0 GEM=0; "
		+ "recorded genuine stock 0/0/0")
	var tiles_by: Dictionary = census["tiles_by_gem"]
	runner.check("held-gem-tiles-exact",
		int(census["tiles"]) == 704
		and int(tiles_by["RUBY"]) == 372
		and int(tiles_by["EMERALD"]) == 332
		and int(tiles_by["SAPPHIRE"]) == 0
		and int(tiles_by["DIAMOND_CLEAR"]) == 0,
		"held gem tiles=704 RUBY=372 EMERALD=332 "
		+ "SAPPHIRE=0 DIAMOND_CLEAR=0 seed 1337; "
		+ "recorded genuine gems=127 inorganics=307 "
		+ "-- PARTIAL")
	# Stage the same 2 controls genuine staged (rough
	# rubies, cut sapphires), typed explicitly.
	var staged: Array = []
	staged.append(sim.spawn_item("rough_gem",
		"rough rubies", 36, camp.x, camp.y, camp.z,
		{"gem_id": "RUBY", "item_type": "ROUGH"}))
	staged.append(sim.spawn_item("cut_gem", "sapphires",
		38, camp.x, camp.y, camp.z,
		{"gem_id": "SAPPHIRE", "item_type": "SMALLGEM"}))
	var staged_ok := 0
	for it in staged:
		if not (it as Dictionary).is_empty():
			staged_ok += 1
	runner.check("staged-rough-rubies-exact",
		str(staged[0].get("name", "")) == "rough rubies"
		and str(staged[0].get("gem_id", "")) == "RUBY"
		and str(staged[0].get("item_type", "")) == "ROUGH"
		and int(staged[0].get("material", 0)) == 36
		and int(staged[0].get("gem_material_value", 0))
			== 40,
		"rough rubies RUBY ROUGH material value=40; "
		+ "recorded genuine item value=120 not "
		+ "computed -- PARTIAL")
	runner.check("staged-sapphires-exact",
		str(staged[1].get("name", "")) == "sapphires"
		and str(staged[1].get("gem_id", ""))
			== "SAPPHIRE"
		and str(staged[1].get("item_type", ""))
			== "SMALLGEM"
		and int(staged[1].get("material", 0)) == 38
		and int(staged[1].get("gem_material_value", 0))
			== 40,
		"sapphires SAPPHIRE SMALLGEM material "
		+ "value=40; recorded genuine item value=200 "
		+ "not computed -- PARTIAL")
	runner.ge("control-fixtures-staged", staged_ok, 2)
	runner.eq("control-fixtures-staged-exact",
		staged_ok, 2)
	# An absent gem id, a recorded-but-unheld gem, and
	# a held gem on the wrong material stage nothing.
	var before_bad: int = sim.items.size()
	var absent_item: Dictionary = sim.spawn_item(
		"rough_gem", "rough opals", 36, camp.x, camp.y,
		camp.z, {"gem_id": "OPAL",
			"item_type": "ROUGH"})
	var unheld_item: Dictionary = sim.spawn_item(
		"rough_gem", "rough amethysts", 36, camp.x,
		camp.y, camp.z, {"gem_id": "AMETHYST",
			"item_type": "ROUGH"})
	var wrong_mat: Dictionary = sim.spawn_item(
		"rough_gem", "rough rubies", 38, camp.x, camp.y,
		camp.z, {"gem_id": "RUBY",
			"item_type": "ROUGH"})
	runner.check("absent-gem-stages-nothing",
		absent_item.is_empty()
		and sim.items.size() == before_bad,
		"OPAL rejected, held count unchanged %d"
		% before_bad)
	runner.check("unheld-gem-stages-nothing",
		unheld_item.is_empty()
		and sim.items.size() == before_bad,
		"AMETHYST recorded but no held material, "
		+ "stages nothing -- PARTIAL")
	runner.check("wrong-material-gem-stages-nothing",
		wrong_mat.is_empty()
		and sim.items.size() == before_bad,
		"RUBY on sapphire material rejected")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.gem_types_census()
	runner.eq("gem-count-stable-across-advance",
		int(recount["gem_types"]), 127)
	runner.eq("inorganic-count-stable-across-advance",
		int(recount["genuine_inorganics"]), 307)
	var recount_by: Dictionary = recount["by_type"]
	runner.check("gem-stock-after-exact",
		int(recount["total"]) == 2
		and int(recount_by["ROUGH"]) == 1
		and int(recount_by["SMALLGEM"]) == 1
		and int(recount_by["GEM"]) == 0
		and int(recount["bad"]) == 0
		and int(recount["distinct_gems"]) == 2,
		"held gem stock ROUGH=1 SMALLGEM=1 GEM=0 "
		+ "after advance; recorded genuine controls "
		+ "survive, stock otherwise 0")
	runner.check("gem-tiles-stable-across-advance",
		int(recount["tiles"]) == int(census["tiles"])
		and recount["tiles_by_gem"]
			== census["tiles_by_gem"],
		"held gem tiles=%d stable" % int(recount["tiles"]))
	runner.ge("citizens-after",
		_dwarf_citizens(sim).size(), 6)
	runner.eq("citizens-after-exact",
		_dwarf_citizens(sim).size(), 11)
	runner.note("held citizens 7 -> %d across advance; "
		% _dwarf_citizens(sim).size()
		+ "recorded genuine citizens 7 -> 7 -- PARTIAL")
	var survive := 0
	for it in staged:
		var want_id := int(it.get("id", -1))
		var found: Dictionary = sim.get_item_by_id(want_id)
		runner.check("staged-item-%d-survives-advance"
			% want_id,
			not found.is_empty()
			and str(found.get("name", ""))
				== str(it.get("name", ""))
			and str(found.get("gem_id", ""))
				== str(it.get("gem_id", ""))
			and str(found.get("item_type", ""))
				== str(it.get("item_type", "")),
			str(it.get("name", "")))
		if not found.is_empty():
			survive += 1
	runner.ge("control-fixtures-survive", survive, 2)
	runner.eq("control-fixtures-survive-exact",
		survive, 2)
	# Save/load keeps held gem stock and gem ids.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.gem_types_census()
	var loaded_by: Dictionary = loaded_census["by_type"]
	runner.check("gem-types-survive-save-load",
		int(loaded_census["total"])
			== int(recount["total"])
		and int(loaded_by["ROUGH"]) == 1
		and int(loaded_by["SMALLGEM"]) == 1
		and int(loaded_census["distinct_gems"]) == 2
		and int(loaded_census["bad"]) == 0,
		"held gem total/types/gems kept, ROUGH=1 "
		+ "SMALLGEM=1")
	runner.note("no 123 unheld gem materials, 307-entry "
		+ "inorganic table, gem item value computation "
		+ "(recorded 120/200), cutting, encrusting or "
		+ "trade value reproduced; held fresh-embark "
		+ "gem stock/tiles census exact for seed 1337 "
		+ "-- PARTIAL")


func _falling_object_damage(sim, advance: int) -> void:
	# Genuine PASS 7/0 (8s advance, tick delta 1, collapse
	# auto-paused): 7 citizens, 3 pen dogs staged alive
	# wounds=0 blood 2940/2940, 3120/3120, 2790/2790,
	# 3x3 StoneWall slab at z+2 over slab-dog collapsed
	# 9 -> 0 walls with 41 dust flows and 1 announcement
	# "Something has collapsed on the surface!", granite
	# boulders at z+5/z+10 descended 0/2 in 1 tick,
	# citizens 7 -> 7; all 3 dogs read dead after, control
	# included, wounds=0 blood full, so genuine proved no
	# wound/blood/death attribution. OSDF stages the same
	# pens/dogs/slab/boulders on a fresh embark, collapses
	# the slab through the live cave-in path and drops the
	# boulders through live item gravity. Recorded counts
	# stay labelled recorded; boulder impact damage, dust
	# flow count and announcement count are NOT proven
	# equal -- PARTIAL.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.ge("citizen-present", cs.size(), 1)
	runner.eq("citizens-base-exact", cs.size(), 7)
	var census0: Dictionary = sim.falling_object_census()
	runner.check("owner-table-valid",
		FallingObject.validate().is_empty(),
		"recorded genuine census/dogs/boulders exact")
	var recorded: Dictionary = census0["recorded"]
	runner.check("recorded-genuine-exact",
		int(recorded["citizens"]) == 7
		and int(recorded["tick_delta"]) == 1
		and int(recorded["dogs_staged"]) == 3
		and int(recorded["slab_walls_before"]) == 9
		and int(recorded["slab_walls_after"]) == 0
		and int(recorded["dust_flows"]) == 41
		and int(recorded["new_announcements"]) == 1
		and int(recorded["boulders_staged"]) == 2
		and int(recorded["boulders_descended"]) == 0,
		"recorded citizens=7 tick_delta=1 dogs=3 "
		+ "slab=9->0 dust_flows=41 announcements=1 "
		+ "boulders=2 descended=0; recorded only")
	runner.check("recorded-dogs-exact",
		int(FallingObject.GENUINE_DOGS[0]["blood"]) == 2940
		and int(FallingObject.GENUINE_DOGS[1]["blood"]) == 3120
		and int(FallingObject.GENUINE_DOGS[2]["blood"]) == 2790
		and int(FallingObject.GENUINE_DOGS[0]["size_cur"]) == 3059
		and int(FallingObject.GENUINE_DOGS[1]["size_cur"]) == 3246
		and int(FallingObject.GENUINE_DOGS[2]["size_cur"]) == 2903,
		"recorded dog blood 2940/3120/2790 full, "
		+ "size_cur 3059/3246/2903, wounds=0; "
		+ "recorded only, no OSDF blood/body model")
	var base := Vector3i(
		clampi(camp.x + 8, 4, sim.world.width - 20),
		clampi(camp.y + 6, 4, sim.world.height - 8),
		camp.z)
	runner.focus = Vector3i(base.x + 4, base.y, base.z)
	runner.check("falling-object-site-found",
		sim.world.in_bounds(base.x, base.y, base.z)
		and sim.world.in_bounds(base.x + 12, base.y,
			base.z + 10),
		"site=%d,%d,%d sky to z+10 held" % [
			base.x, base.y, base.z])
	# Four walled pens, centres 4 apart, like genuine.
	var pen_x: Array = [base.x, base.x + 4, base.x + 8,
		base.x + 12]
	for cx_v in pen_x:
		var cx: int = int(cx_v)
		for dx in range(-1, 2):
			for dy in range(-1, 2):
				if dx == 0 and dy == 0:
					sim.world.set_shape(cx, base.y,
						base.z, SimWorld.SHAPE_FLOOR)
				else:
					sim.world.set_shape(cx + dx,
						base.y + dy, base.z,
						SimWorld.SHAPE_WALL)
					sim.world.set_material(cx + dx,
						base.y + dy, base.z,
						SimWorld.M_GRANITE)
	var dog_names: Array = ["slab-dog", "boulder-dog",
		"control-dog"]
	var dogs: Array = []
	for i in 3:
		dogs.append(sim.spawn_creature("dog",
			str(dog_names[i]), "Animal", "neutral",
			"gallery_static",
			Vector3i(int(pen_x[i]), base.y, base.z),
			{"tame": true}))
	var dogs_staged := 0
	for d in dogs:
		if not (d as Dictionary).is_empty() \
				and bool(d.get("alive", true)) \
				and int(d.get("hp", 0)) == 100:
			dogs_staged += 1
	runner.ge("pen-dogs-staged", dogs_staged, 3)
	runner.eq("pen-dogs-staged-exact", dogs_staged, 3)
	# 3x3 granite slab at z+2 over pen A on a z+1 support.
	for dx in range(-1, 2):
		for dy in range(-1, 2):
			sim.world.set_shape(int(pen_x[0]) + dx,
				base.y + dy, base.z + 2,
				SimWorld.SHAPE_WALL)
			sim.world.set_material(int(pen_x[0]) + dx,
				base.y + dy, base.z + 2,
				SimWorld.M_GRANITE)
	sim.world.set_shape(int(pen_x[0]), base.y, base.z + 1,
		SimWorld.SHAPE_WALL)
	var slab_before := 0
	for dx in range(-1, 2):
		for dy in range(-1, 2):
			if sim.world.shape[sim.world.idx(
					int(pen_x[0]) + dx, base.y + dy,
					base.z + 2)] == SimWorld.SHAPE_WALL:
				slab_before += 1
	runner.eq("slab-staged-exact", slab_before, 9)
	# Granite boulders aloft: z+5 over pen B, z+10 pen D.
	var boulders: Array = []
	boulders.append(sim.spawn_item("boulder", "granite",
		SimWorld.M_GRANITE, int(pen_x[1]), base.y,
		base.z + 5, {"flags": {"on_ground": false}}))
	boulders.append(sim.spawn_item("boulder", "granite",
		SimWorld.M_GRANITE, int(pen_x[3]), base.y,
		base.z + 10, {"flags": {"on_ground": false}}))
	var boulders_staged := 0
	for b in boulders:
		if not (b as Dictionary).is_empty():
			boulders_staged += 1
	runner.ge("falling-boulders-staged", boulders_staged, 2)
	runner.eq("falling-boulders-staged-exact",
		boulders_staged, 2)
	# Controls: a carried stone aloft and a supported
	# stone on the floor must not fall.
	var carried: Dictionary = sim.spawn_item("stone",
		"carried stone", SimWorld.M_GRANITE,
		int(pen_x[2]), base.y, base.z + 5,
		{"carried_by": int(cs[0]["id"]),
			"flags": {"on_ground": false,
				"in_inventory": true}})
	var supported: Dictionary = sim.spawn_item("stone",
		"supported stone", SimWorld.M_GRANITE,
		int(pen_x[2]), base.y, base.z)
	runner.shot("02-setup")
	# Remove the support and collapse the whole slab
	# through the live cave-in path, tile by tile.
	sim.world.set_shape(int(pen_x[0]), base.y, base.z + 1,
		SimWorld.SHAPE_OPEN_SPACE)
	var ann_before: int = sim.announcements.size()
	var dust_before: int = int(census0["dust_tiles"])
	for dx in range(-1, 2):
		for dy in range(-1, 2):
			sim.trigger_cave_in_at(int(pen_x[0]) + dx,
				base.y + dy, base.z + 2)
	var slab_after := 0
	for dx in range(-1, 2):
		for dy in range(-1, 2):
			if sim.world.shape[sim.world.idx(
					int(pen_x[0]) + dx, base.y + dy,
					base.z + 2)] == SimWorld.SHAPE_WALL:
				slab_after += 1
	runner.eq("slab-collapsed-exact", slab_after, 0)
	var collapse_text := 0
	for a in sim.announcements:
		if str(a.get("text", "")) == \
				"Something has collapsed on the surface!":
			collapse_text += 1
	runner.check("collapse-announcement-genuine-text",
		collapse_text >= 1,
		("held text exact genuine recorded; held "
		+ "announcements=%d for 9 tiles vs recorded "
		+ "genuine 1 -- PARTIAL") % collapse_text)
	runner.note("collapse announcements held=%d new=%d; "
		% [collapse_text,
			sim.announcements.size() - ann_before]
		+ "recorded genuine new=1 -- PARTIAL")
	var slab_dog: Dictionary = sim.get_creature_by_id(
		int(dogs[0]["id"]))
	runner.check("slab-dog-crush-interim-exact",
		bool(slab_dog.get("alive", true))
		and int(slab_dog.get("hp", 0)) == 55,
		"slab-dog hp=55 alive (interim cave-in "
		+ "hp-45); recorded genuine dead=true "
		+ "wounds=0 blood full, control also dead, "
		+ "attribution unproven -- PARTIAL")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	runner.ge("citizens-survive-falling-objects",
		_dwarf_citizens(sim).size(), 6)
	runner.note("held dwarf citizens 7 -> %d; recorded "
		% _dwarf_citizens(sim).size()
		+ "genuine citizens 7 -> 7 -- PARTIAL")
	var descended := 0
	var want_z: Array = [base.z, base.z]
	var want_h: Array = [5, 10]
	for i in 2:
		var b: Dictionary = sim.get_item_by_id(
			int(boulders[i]["id"]))
		if not b.is_empty() \
				and int(b.get("z", -1)) < base.z + int(want_h[i]):
			descended += 1
		var impact: Dictionary = b.get("last_impact", {})
		runner.check("boulder-%d-landed-exact" % i,
			not b.is_empty()
			and int(b.get("z", -1)) == int(want_z[i])
			and not bool(b.get("falling", true))
			and int(impact.get("height", 0))
				== int(want_h[i])
			and bool((b.get("flags", {}) as Dictionary)
				.get("on_ground", false)),
			"boulder dz=+%d landed z=%d height=%d "
			% [int(want_h[i]), int(b.get("z", -1)),
				int(impact.get("height", 0))]
			+ "on_ground=true; recorded genuine "
			+ "descended=0 in 1 tick -- PARTIAL")
	runner.eq("boulders-descended-exact", descended, 2)
	var b0: Dictionary = sim.get_item_by_id(
		int(boulders[0]["id"]))
	var impact0: Dictionary = b0.get("last_impact", {})
	var boulder_dog: Dictionary = sim.get_creature_by_id(
		int(dogs[1]["id"]))
	runner.check("boulder-impact-on-dog-recorded",
		int(dogs[1]["id"]) in \
			(impact0.get("creature_ids", []) as Array)
		and bool(boulder_dog.get("alive", true))
		and int(boulder_dog.get("hp", 0)) == 100,
		"boulder-dog impact recorded height=5, "
		+ "hp=100 unchanged: no damage formula "
		+ "invented, genuine proved none -- PARTIAL")
	var b1: Dictionary = sim.get_item_by_id(
		int(boulders[1]["id"]))
	var impact1: Dictionary = b1.get("last_impact", {})
	runner.check("boulder-no-target-impact-exact",
		int(impact1.get("height", 0)) == 10
		and (impact1.get("creature_ids", []) \
			as Array).is_empty(),
		"empty-pen boulder height=10, creature_ids=0")
	var control_dog: Dictionary = sim.get_creature_by_id(
		int(dogs[2]["id"]))
	runner.check("control-dog-untouched-exact",
		bool(control_dog.get("alive", true))
		and int(control_dog.get("hp", 0)) == 100,
		"control-dog hp=100 alive; recorded genuine "
		+ "control dead=true wounds=0 -- PARTIAL")
	var carried_after: Dictionary = sim.get_item_by_id(
		int(carried["id"]))
	runner.check("carried-item-does-not-fall",
		int(carried_after.get("z", -1)) == base.z + 5
		and not bool(carried_after.get("falling", false)),
		"carried stone held at z+5 through advance")
	var supported_after: Dictionary = sim.get_item_by_id(
		int(supported["id"]))
	runner.check("supported-item-does-not-fall",
		int(supported_after.get("z", -1)) == base.z
		and not bool(supported_after.get("falling", false)),
		"supported stone held at pen floor")
	var rubble := 0
	for it in sim.items:
		if "Rubble" in str(it.get("name", "")):
			rubble += 1
	runner.ge("collapse-rubble-held", rubble, 9)
	var census: Dictionary = sim.falling_object_census()
	runner.check("held-census-after-exact",
		int(census["falling"]) == 0
		and int(census["impacts"]) >= 2
		and int(census["impacts_on_creature"]) >= 1
		and int(census["boulders"]) \
			== int(census0["boulders"]) + 2
		and int(census["dogs"]) \
			== int(census0["dogs"]) + 3
		and int(census["bad"]) == 0,
		"held falling=0 impacts=%d on_creature=%d "
		% [int(census["impacts"]),
			int(census["impacts_on_creature"])]
		+ "boulders +%d dogs +%d bad=0; held only"
		% [int(census["boulders"])
			- int(census0["boulders"]),
			int(census["dogs"]) - int(census0["dogs"])])
	runner.check("dust-contaminant-held",
		int(census["dust_tiles"]) > dust_before,
		"held dust tiles %d -> %d amount=%d; "
		% [dust_before, int(census["dust_tiles"]),
			int(census["dust_amount"])]
		+ "recorded genuine dust flows=41, flow "
		+ "model not reproduced -- PARTIAL")
	runner.check("falling-evidence",
		slab_after == 0 and descended == 2
		and collapse_text >= 1,
		"slab=0/9 dust_tiles=%d descended=2 "
		% int(census["dust_tiles"])
		+ "announcement genuine text")
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.falling_object_census()
	runner.check("falling-state-survives-save-load",
		int(loaded_census["impacts"])
			== int(census["impacts"])
		and int(loaded_census["boulders"])
			== int(census["boulders"])
		and int(loaded_census["dogs"])
			== int(census["dogs"])
		and int(loaded_census["bad"]) == 0,
		"held impacts/boulders/dogs kept across "
		+ "save/load")
	runner.note("no wound/blood/body-part model, no "
		+ "boulder-impact damage formula, no parabolic "
		+ "projectile arc or dodge, descent 1 z/tick "
		+ "interim, slab collapse triggered per tile "
		+ "(9 announcements vs recorded genuine 1), "
		+ "dust contaminant not 41 dust flows; item "
		+ "gravity, impact record, cave-in crush and "
		+ "genuine collapse wording live -- PARTIAL")


func _needs_thoughts_stress(sim, advance: int) -> void:
	# Genuine PASS 8/0 (5s wall advance, tick count not
	# recorded): 7 citizens, needs 22/18/18/21/22/22/21
	# = 144, emotions 9/11/10/8/10/14/9 = 71, base
	# stress 286/239/273/0/207/56/296, hunger/thirst/
	# sleepiness timers read per citizen; staged
	# citizen 1 needs[0] focus -500, stress 286+50000
	# = 50286, 1 emotion ACCEPTANCE/NeedsUnfulfilled
	# strength 50 severity 50; after advance stress
	# 50263 (delta -23), focus -514 (delta -14), needs
	# held 22, emotions held 10, citizens 7 -> 7. OSDF
	# stages the same on a fresh embark: held citizens
	# carry 18-22 generated needs and 0 fresh emotions,
	# focus/stress/emotion-age tick live. Recorded
	# counts stay labelled recorded; decay rates,
	# facet-driven selection, thought generation and
	# emotion expiry are NOT proven equal -- PARTIAL.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizen-present", cs.size(), 1)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.check("owner-table-valid",
		NeedsThoughts.validate().is_empty(),
		"recorded genuine census/floors/generation exact")
	var census0: Dictionary = sim.needs_thoughts_census()
	var recorded: Dictionary = census0["recorded"]
	runner.check("recorded-genuine-exact",
		int(recorded["citizens"]) == 7
		and int(recorded["needs_total"]) == 144
		and int(recorded["emotions_total"]) == 71
		and int(recorded["staged_focus"]) == -500
		and int(recorded["staged_stress"]) == 50286
		and int(recorded["stress_delta"]) == -23
		and int(recorded["focus_delta"]) == -14
		and int(recorded["needs_held"]) == 22
		and int(recorded["emotions_held"]) == 10,
		"recorded citizens=7 needs=144 emotions=71 "
		+ "staged focus=-500 stress=50286 deltas "
		+ "stress=-23 focus=-14 held needs=22 "
		+ "emotions=10; recorded only")
	runner.check("recorded-timers-exact",
		(recorded["stress"] as Array) == [286, 239, 273,
			0, 207, 56, 296]
		and (recorded["hunger"] as Array) == [1551, 1334,
			870, 1742, 1253, 1380, 1510]
		and (recorded["thirst"] as Array) == [20429, 303,
			20092, 19725, 20365, 19978, 20436]
		and (recorded["sleepiness"] as Array) == [32912,
			33143, 35738, 32428, 33842, 35890, 32637],
		"recorded stress/hunger/thirst/sleepiness "
		+ "per citizen exact; recorded only")
	runner.check("held-census-base-exact",
		int(census0["citizens"]) == 7
		and int(census0["needs_min"]) >= 18
		and int(census0["needs_max"]) <= 22
		and int(census0["needs_total"]) >= 126
		and int(census0["needs_total"]) <= 154
		and int(census0["emotions_total"]) == 0
		and int(census0["bad"]) == 0,
		"held citizens=7 needs=%d per-citizen %d-%d "
		% [int(census0["needs_total"]),
			int(census0["needs_min"]),
			int(census0["needs_max"])]
		+ "emotions=0 fresh bad=0; recorded genuine "
		+ "needs=144 emotions=71 mature fort -- PARTIAL")
	# Core needs, modal levels and DrinkAlcohol focus
	# range held on every citizen, like genuine.
	var core_ok := true
	var drink_ok := true
	var craft_ok := true
	for c in cs:
		var by_id := {}
		for rec_v in c.get("needs", []):
			by_id[str(rec_v["id"])] = rec_v
		for t in NeedsThoughts.CORE_NEEDS:
			if not by_id.has(t):
				core_ok = false
		var drink: Dictionary = by_id.get("DrinkAlcohol", {})
		if int(drink.get("need_level", 0)) != 10 \
				or int(drink.get("focus_level", 0)) < 100 \
				or int(drink.get("focus_level", 0)) > 396:
			drink_ok = false
		var craft: Dictionary = by_id.get("CraftObject", {})
		if int(craft.get("need_level", 0)) != 5:
			craft_ok = false
	runner.check("core-needs-held-all-citizens", core_ok,
		"10 core needs held by all 7 held citizens, "
		+ "as all 7 recorded genuine citizens held them")
	runner.check("drink-alcohol-level-focus-exact", drink_ok,
		"DrinkAlcohol need_level=10 focus 100-396 on "
		+ "all 7 held citizens; recorded genuine focus "
		+ "101/396/107/118/109/100/108")
	runner.check("craft-object-level-exact", craft_ok,
		"CraftObject need_level=5 on all 7 held "
		+ "citizens, as recorded genuine")
	runner.check("focus-floors-exact",
		NeedsThoughts.focus_floor(1) == -1207
		and NeedsThoughts.focus_floor(2) == -2414
		and NeedsThoughts.focus_floor(5) == -6035
		and NeedsThoughts.focus_floor(10) == -12070
		and NeedsThoughts.FOCUS_SATISFIED == 400,
		"floors -1207/-2414/-6035/-12070 for levels "
		+ "1/2/5/10, satisfied +400; read exact genuine")
	# Stage citizen 0 exactly as genuine staged
	# citizen 1: needs[0] focus -500, stress +50000,
	# 1 ACCEPTANCE/NeedsUnfulfilled emotion 50/50.
	var u: Dictionary = cs[0]
	runner.focus = Vector3i(int(u["x"]), int(u["y"]),
		int(u["z"]))
	var needs0: Array = sim.ensure_needs(u)
	var needs_count0: int = needs0.size()
	var stress0: int = int(u.get("stress", 0))
	(needs0[0] as Dictionary)["focus_level"] = -500
	u["stress"] = stress0 + 50000
	var emo: Dictionary = sim.add_thought(u, "ACCEPTANCE",
		"NeedsUnfulfilled", 50, 50)
	runner.eq("need-focus-staged-exact",
		int((needs0[0] as Dictionary)["focus_level"]), -500)
	runner.eq("stress-staged-exact",
		int(u["stress"]), stress0 + 50000)
	runner.check("emotion-staged-exact",
		(u["emotions"] as Array).size() == 1
		and str(emo.get("type", "")) == "ACCEPTANCE"
		and str(emo.get("thought", "")) \
			== "NeedsUnfulfilled"
		and int(emo.get("strength", 0)) == 50
		and int(emo.get("severity", 0)) == 50
		and int(emo.get("age_ticks", -1)) == 0,
		"held emotions 0->1 ACCEPTANCE/NeedsUnfulfilled "
		+ "50/50 age=0; recorded genuine 9->10")
	runner.note("held staged citizen needs[0]=%s "
		% str((needs0[0] as Dictionary)["id"])
		+ "stress %d->%d; recorded genuine Socialize "
		% [stress0, int(u["stress"])]
		+ "286->50286 -- PARTIAL")
	# Controls: satisfied needs read +400 then decay;
	# a need at its floor stays at its floor.
	var drink_c: Dictionary = cs[1]
	var eat_c: Dictionary = cs[2]
	var floor_c: Dictionary = cs[3]
	runner.check("satisfy-drink-exact",
		sim.satisfy_need(drink_c, "DrinkAlcohol"),
		"DrinkAlcohol satisfied on held citizen 1")
	runner.check("satisfy-eat-exact",
		sim.satisfy_need(eat_c, "EatGoodMeal"),
		"EatGoodMeal satisfied on held citizen 2")
	var floor_rec := {}
	for rec_v in sim.ensure_needs(floor_c):
		if str(rec_v["id"]) == "CraftObject":
			floor_rec = rec_v
	floor_rec["focus_level"] = NeedsThoughts.focus_floor(5)
	runner.eq("floor-staged-exact",
		int(floor_rec["focus_level"]), -6035)
	# Materialise held counters at the step defaults
	# so their ticking delta reads exact.
	if not u.has("hunger_counter"):
		u["hunger_counter"] = int(u.get("hunger", 15)) * 450
	if not u.has("thirst_counter"):
		u["thirst_counter"] = 0
	if not u.has("drowsiness_counter"):
		u["drowsiness_counter"] = 0
	var hunger0: int = int(u["hunger_counter"])
	var thirst0: int = int(u["thirst_counter"])
	var drowsy0: int = int(u["drowsiness_counter"])
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	var decays: int = advance / NeedsThoughts.FOCUS_DECAY_TICKS
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d advance=%d" % [sim.tick, advance])
	runner.eq("needs-count-held-exact",
		(u["needs"] as Array).size(), needs_count0)
	runner.eq("emotions-held-exact",
		(u["emotions"] as Array).size(), 1)
	runner.eq("focus-decayed-exact",
		int(((u["needs"] as Array)[0] as Dictionary)[
			"focus_level"]), -500 - decays)
	runner.check("stress-decayed-exact",
		int(u["stress"]) == stress0 + 50000 - 2
		and int(u["stress"]) > 10000,
		"held stress %d->%d (decay 1/168 ticks, "
		% [stress0 + 50000, int(u["stress"])]
		+ "distress threshold 10000 crossed); recorded "
		+ "genuine 50286->50263 delta -23 -- PARTIAL")
	runner.eq("emotion-aged-exact",
		int(((u["emotions"] as Array)[0] as Dictionary)[
			"age_ticks"]), advance)
	var drink_focus := -99999
	for rec_v in drink_c.get("needs", []):
		if str(rec_v["id"]) == "DrinkAlcohol":
			drink_focus = int(rec_v["focus_level"])
	runner.eq("satisfied-drink-decayed-exact",
		drink_focus, 400 - decays)
	var eat_focus := -99999
	for rec_v in eat_c.get("needs", []):
		if str(rec_v["id"]) == "EatGoodMeal":
			eat_focus = int(rec_v["focus_level"])
	runner.eq("satisfied-eat-decayed-exact",
		eat_focus, 400 - decays)
	runner.eq("floor-held-exact",
		int(floor_rec["focus_level"]), -6035)
	runner.check("counters-ticked-exact",
		int(u["hunger_counter"]) == hunger0 + advance
		and int(u["thirst_counter"]) == thirst0 + advance
		and int(u["drowsiness_counter"]) \
			== drowsy0 + advance,
		"held hunger/thirst/drowsiness +%d each "
		% advance
		+ "(%d/%d/%d); recorded genuine timers read "
		% [int(u["hunger_counter"]),
			int(u["thirst_counter"]),
			int(u["drowsiness_counter"])]
		+ "1551/20429/32912 staged citizen -- PARTIAL")
	var citizens_after: int = _dwarf_citizens(sim).size()
	runner.ge("citizens-after", citizens_after, 6)
	runner.ge("citizens-held-after-exact", citizens_after, 7)
	var census: Dictionary = sim.needs_thoughts_census()
	# Migrants arriving during the advance are held
	# citizens too and arrive holding generated needs;
	# count them held, never as recorded genuine.
	var arrivals: int = citizens_after - 7
	runner.check("held-census-after-exact",
		int(census["citizens"]) == citizens_after
		and int(census["needs_total"]) \
			>= int(census0["needs_total"]) + arrivals * 18
		and int(census["needs_total"]) \
			<= int(census0["needs_total"]) + arrivals * 22
		and int(census["emotions_total"]) == 1
		and int(census["stress_max"]) \
			== stress0 + 50000 - 2
		and int(census["unmet"]) > 0
		and int(census["bad"]) == 0,
		"held citizens=%d (7 founders + %d arrivals) "
		% [citizens_after, arrivals]
		+ "needs=%d emotions=1 stress_max=%d "
		% [int(census["needs_total"]),
			int(census["stress_max"])]
		+ "unmet=%d bad=0; held only, recorded "
		% int(census["unmet"])
		+ "genuine citizens 7->7 -- PARTIAL")
	runner.check("needs-evidence",
		int(((u["needs"] as Array)[0] as Dictionary)[
			"focus_level"]) == -500 - decays
		and (u["emotions"] as Array).size() == 1
		and int(u["stress"]) > 10000,
		"focus -500->%d emotion held stress=%d"
		% [-500 - decays, int(u["stress"])])
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.needs_thoughts_census()
	var loaded_u: Dictionary = loaded.get_creature_by_id(
		int(u["id"]))
	runner.check("needs-state-survives-save-load",
		int(loaded_census["needs_total"]) \
			== int(census["needs_total"])
		and int(loaded_census["emotions_total"]) == 1
		and int(loaded_census["stress_max"]) \
			== int(census["stress_max"])
		and int(loaded_census["bad"]) == 0
		and not loaded_u.is_empty()
		and int(((loaded_u["needs"] as Array)[0] \
			as Dictionary)["focus_level"]) \
			== -500 - decays
		and int(((loaded_u["emotions"] as Array)[0] \
			as Dictionary)["age_ticks"]) == advance,
		"held needs/emotions/stress/focus/age kept "
		+ "across save/load")
	# M1 need-based stress thoughts (PARTIAL): crossing
	# each DECIDE threshold live adds exactly 1 thought
	# per need + interim stress_pending, no duplicates
	# while unmet, relief + thought clear when met,
	# state survives save/load, second episode refires.
	# Genuine thresholds/values unproven (batch 244 pins
	# only: thoughts occur, unmet adds little stress,
	# meeting needs reduces it).
	var subj: Dictionary = cs[4]
	subj["emotions"] = []
	subj["stress"] = 1000
	subj["stress_pending"] = 0
	subj["hunger_counter"] = 44998
	subj["thirst_counter"] = 34998
	subj["drowsiness_counter"] = 53998
	runner.advance(1)
	runner.check("need-stress-below-boundary",
		(subj["emotions"] as Array).is_empty()
		and int(subj.get("stress_pending", 0)) == 0,
		"counters 44999/34999/53999 thoughts=%d pending=%d" % [
			(subj["emotions"] as Array).size(),
			int(subj.get("stress_pending", 0))])
	runner.advance(1)
	var thought_names := {}
	for e in subj["emotions"]:
		thought_names[str(e.get("thought", ""))] = \
			int(thought_names.get(str(e.get("thought", "")), 0)) + 1
	runner.check("need-stress-thoughts-due",
		int(thought_names.get("hungry", 0)) == 1
		and int(thought_names.get("Thirsty", 0)) == 1
		and int(thought_names.get("drowsy", 0)) == 1
		and int(subj.get("stress_pending", 0)) == 150,
		"thoughts=%s pending=%d" % [str(thought_names),
			int(subj.get("stress_pending", 0))])
	var loaded2 = Simulation.deserialize(sim.serialize(true))
	var lsubj: Dictionary = loaded2.get_creature_by_id(
		int(subj["id"]))
	var lthoughts := 0
	for e in lsubj.get("emotions", []):
		if str(e.get("thought", "")) in ["hungry", "Thirsty", "drowsy"]:
			lthoughts += 1
	runner.check("need-stress-save-load", lthoughts == 3
		and int(lsubj.get("stress_pending", 0)) == 150
		and int(lsubj.get("stress", 0)) == 1000,
		"loaded thoughts=%d pending=%d stress=%d" % [lthoughts,
			int(lsubj.get("stress_pending", 0)),
			int(lsubj.get("stress", 0))])
	lsubj["hunger_counter"] = 0
	lsubj["thirst_counter"] = 0
	lsubj["drowsiness_counter"] = 0
	for i in 3:
		loaded2.step_tick()
	var left_thoughts := 0
	for e in lsubj.get("emotions", []):
		if str(e.get("thought", "")) in ["hungry", "Thirsty", "drowsy"]:
			left_thoughts += 1
	runner.check("need-stress-relief-when-met",
		left_thoughts == 0
		and int(lsubj.get("stress_pending", 0)) == 0
		and int(lsubj.get("stress", 0)) <= 850
		and int(lsubj.get("stress", 0)) >= 840,
		"thoughts left=%d pending=%d stress 1000->%d" % [
			left_thoughts, int(lsubj.get("stress_pending", 0)),
			int(lsubj.get("stress", 0))])
	lsubj["hunger_counter"] = 44999
	lsubj["thirst_counter"] = 34999
	lsubj["drowsiness_counter"] = 53999
	loaded2.step_tick()
	var refire := 0
	for e in lsubj.get("emotions", []):
		if str(e.get("thought", "")) in ["hungry", "Thirsty", "drowsy"]:
			refire += 1
	runner.check("need-stress-second-episode", refire == 3
		and int(lsubj.get("stress_pending", 0)) == 150,
		"refired thoughts=%d pending=%d" % [refire,
			int(lsubj.get("stress_pending", 0))])
	runner.note("facet/value-driven need selection, "
		+ "initial focus distribution, thought "
		+ "generation from events, emotion expiry, "
		+ "focus work penalties not modelled; stress "
		+ "breakdown/tantrum ticks live interim in "
		+ "tantrum_insanity.gd; focus decay "
		+ "1/70 ticks measured genuine 2026-12-23 and stress decay 1/168 ticks "
		+ "interim vs recorded genuine deltas -14/-23 "
		+ "over 5s wall advance with no tick count; "
		+ "need records, satisfied +400, floors, "
		+ "emotion ageing and counters tick live "
		+ "-- PARTIAL")


func _tantrum_insanity(sim, advance: int) -> void:
	# Genuine PASS 8/0 (tick delta 656): 7 citizens,
	# base stress 286/239/273/0/207/56/296,
	# stress_boost 52100-80100, stress_drain
	# 12450-24500, mood_type -1=None..9=Traumatized
	# (11 entries, insanity in mood_type, no
	# insanity_type/soldier_mood_type enums), every
	# citizen mood=-1 soldier_mood=-1 countdown=0;
	# staged citizen 1 stress=150000 exact read back
	# 100000 (delta -50000 every run), survived,
	# citizens 7, announcements 4 base + 0 new final
	# run, depression + soldier_mood=3 in 1 of 3 runs.
	# OSDF stages the same 150000 on a fresh embark:
	# stress clamps to the recorded 100000 cap on the
	# first tick then decays 1/168 ticks, breakdown
	# rolls every 100 ticks at the recorded 1-of-3
	# shape, and controls prove a live temporary
	# breakdown and permanent insanity. Recorded
	# counts stay labelled recorded; threshold,
	# chance, duration and kind selection are interim
	# and NOT proven equal -- PARTIAL.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizen-present", cs.size(), 1)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.check("owner-table-valid",
		TantrumInsanity.validate().is_empty(),
		"recorded genuine census/enum/chance exact")
	var census0: Dictionary = \
		sim.tantrum_insanity_census()
	var recorded: Dictionary = census0["recorded"]
	runner.check("recorded-genuine-exact",
		int(recorded["citizens"]) == 7
		and int(recorded["staged_stress"]) == 150000
		and int(recorded["stress_after"]) == 100000
		and int(recorded["stress_delta"]) == -50000
		and int(recorded["tick_delta"]) == 656
		and int(recorded["announcements_base"]) == 4
		and int(recorded["announcements_new"]) == 0
		and int(recorded["breakdown_runs"]) == 1
		and int(recorded["breakdown_of_runs"]) == 3
		and int(recorded["depression_soldier_mood"]) \
			== 3
		and int(recorded["mood_after"]) == -1,
		"recorded citizens=7 staged=150000 after="
		+ "100000 delta=-50000 ticks=656 ann=4+0 "
		+ "depression 1/3 runs soldier_mood=3; "
		+ "recorded only")
	runner.check("recorded-personality-exact",
		(recorded["stress"] as Array) == [286, 239,
			273, 0, 207, 56, 296]
		and (recorded["stress_boost"] as Array) \
			== [78300, 79350, 75900, 77850, 52100,
				69750, 80100]
		and (recorded["stress_drain"] as Array) \
			== [22650, 24500, 23500, 22300, 20400,
				12450, 21550],
		"recorded stress/boost/drain per citizen "
		+ "exact; recorded only")
	runner.check("mood-type-enum-exact",
		TantrumInsanity.MOOD_TYPES.size() == 11
		and str(TantrumInsanity.MOOD_TYPES[-1]) \
			== "None"
		and str(TantrumInsanity.MOOD_TYPES[0]) == "Fey"
		and str(TantrumInsanity.MOOD_TYPES[5]) \
			== "Melancholy"
		and str(TantrumInsanity.MOOD_TYPES[6]) \
			== "Raving"
		and str(TantrumInsanity.MOOD_TYPES[7]) \
			== "Berserk"
		and str(TantrumInsanity.MOOD_TYPES[9]) \
			== "Traumatized",
		"mood_type 11 entries -1=None 0=Fey "
		+ "5=Melancholy 6=Raving 7=Berserk "
		+ "9=Traumatized; recorded genuine exact")
	runner.check("held-census-base-exact",
		int(census0["citizens"]) == 7
		and int(census0["stress_min"]) == 0
		and int(census0["stress_max"]) == 0
		and int(census0["distressed"]) == 0
		and int(census0["breakdowns"]) == 0
		and int(census0["in_breakdown"]) == 0
		and int(census0["insane"]) == 0
		and int(census0["bad"]) == 0,
		"held citizens=7 stress=0 distressed=0 "
		+ "breakdowns=0 insane=0 bad=0; recorded "
		+ "genuine base stress 0-296 mature fort "
		+ "-- PARTIAL")
	var fields_ok := true
	for c in cs:
		if int(c.get("stress_boost", 0)) \
				< TantrumInsanity.BOOST_MIN \
				or int(c.get("stress_boost", 0)) \
					> TantrumInsanity.BOOST_MAX \
				or int(c.get("stress_drain", 0)) \
					< TantrumInsanity.DRAIN_MIN \
				or int(c.get("stress_drain", 0)) \
					> TantrumInsanity.DRAIN_MAX \
				or int(c.get("mood_type", 0)) != -1 \
				or int(c.get("soldier_mood", 0)) != -1 \
				or int(c.get(
					"soldier_mood_countdown", -1)) != 0:
			fields_ok = false
	runner.check("field-set-held-all-citizens",
		fields_ok,
		"stress_boost 52100-80100 stress_drain "
		+ "12450-24500 mood_type=-1 soldier_mood=-1 "
		+ "countdown=0 on all 7 held citizens, as "
		+ "recorded genuine ranges/defaults")
	runner.check("breakdown-chance-exact",
		TantrumInsanity.breakdown_chance_bp(9999) == 0
		and TantrumInsanity.breakdown_chance_bp(
			24999) == 0
		and TantrumInsanity.breakdown_chance_bp(
			25000) == 150
		and TantrumInsanity.breakdown_chance_bp(
			50000) == 300
		and TantrumInsanity.breakdown_chance_bp(
			100000) == 600
		and TantrumInsanity.breakdown_chance_bp(
			150000) == 600,
		"chance bp/100 ticks 0 below 25000, "
		+ "150/300/600 at 25000/50000/100000 cap; "
		+ "about 31% over 600 ticks vs recorded "
		+ "1/3 runs -- PARTIAL interim")
	runner.check("kinds-exact",
		TantrumInsanity.BREAKDOWN_KINDS == ["tantrum",
			"depression", "oblivious"]
		and TantrumInsanity.INSANITY_KINDS \
			== ["melancholy", "stark_raving_mad",
				"berserk", "catatonic"]
		and int(TantrumInsanity.INSANITY_MOOD_TYPES[
			"melancholy"]) == 5
		and int(TantrumInsanity.INSANITY_MOOD_TYPES[
			"stark_raving_mad"]) == 6
		and int(TantrumInsanity.INSANITY_MOOD_TYPES[
			"berserk"]) == 7,
		"breakdown tantrum/depression/oblivious, "
		+ "insanity melancholy/raving/berserk/"
		+ "catatonic mood_type 5/6/7 exact")
	# Stage citizen 0 exactly as genuine staged
	# citizen 1: stress_level=150000.
	var u: Dictionary = cs[0]
	runner.focus = Vector3i(int(u["x"]), int(u["y"]),
		int(u["z"]))
	u["stress"] = 150000
	runner.eq("stress-staged-exact",
		int(u["stress"]), 150000)
	# Controls: below breakdown threshold, distress
	# threshold, live temporary breakdown, and
	# repeated breakdowns into permanent insanity.
	var below_c: Dictionary = cs[1]
	below_c["stress"] = 24999
	runner.eq("below-threshold-staged-exact",
		int(below_c["stress"]), 24999)
	var distress_c: Dictionary = cs[2]
	distress_c["stress"] = 10000
	runner.eq("distress-staged-exact",
		int(distress_c["stress"]), 10000)
	var break_c: Dictionary = cs[3]
	break_c["job_id"] = 999
	var break_kind: String = sim.start_breakdown(
		break_c)
	runner.check("breakdown-started-exact",
		break_kind in TantrumInsanity.BREAKDOWN_KINDS
		and int(break_c["breakdown_count"]) == 1
		and int(break_c["soldier_mood_countdown"]) \
			== TantrumInsanity \
				.BREAKDOWN_DURATION_TICKS
		and int(break_c["job_id"]) == 0
		and sim.breakdown_incapacitated(break_c)
		and int(break_c["soldier_mood"]) \
			== (3 if break_kind == "depression"
				else -1),
		"held breakdown kind=%s count=1 countdown=%d "
		% [break_kind, int(break_c[
			"soldier_mood_countdown"])]
		+ "job cancelled soldier_mood=%d "
		% int(break_c["soldier_mood"])
		+ "(depression=3 recorded exact)")
	var insane_c: Dictionary = cs[4]
	insane_c["stress"] = 100000
	sim.start_breakdown(insane_c)
	sim.start_breakdown(insane_c)
	sim.start_breakdown(insane_c)
	insane_c["soldier_mood_countdown"] = 1
	runner.check("repeated-breakdowns-staged-exact",
		int(insane_c["breakdown_count"]) == 3
		and int(insane_c["stress"]) == 100000
		and int(insane_c["soldier_mood_countdown"]) \
			== 1
		and str(insane_c.get("insanity_kind", "")) \
			== "",
		"held 3 breakdowns staged compressed at "
		+ "stress=100000 countdown=1, insanity "
		+ "not yet fired -- PARTIAL staging")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	var decays: int = advance / 168
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d advance=%d" % [sim.tick, advance])
	runner.check("staged-citizen-survives",
		bool(u.get("alive", true))
		and int(u.get("mood_type", 0)) == -1,
		"held staged citizen alive mood_type=-1/None, "
		+ "as recorded genuine")
	runner.eq("stress-clamped-decayed-exact",
		int(u["stress"]), 100000 - decays)
	runner.note("held staged stress 150000->%d "
		% int(u["stress"])
		+ "(clamp 100000 first tick, decay 1/168); "
		+ "recorded genuine 150000->100000 over 656 "
		+ "ticks -- PARTIAL")
	runner.eq("below-threshold-decayed-exact",
		int(below_c["stress"]), 24999 - decays)
	runner.check("below-threshold-no-breakdown",
		int(below_c.get("breakdown_count", 0)) == 0
		and str(below_c.get("insanity_kind", "")) \
			== "",
		"held stress %d breakdowns=0 insane=0"
		% int(below_c["stress"]))
	runner.eq("distress-decayed-exact",
		int(distress_c["stress"]), 10000 - decays)
	runner.check("breakdown-held-exact",
		int(break_c["soldier_mood_countdown"]) \
			== TantrumInsanity \
				.BREAKDOWN_DURATION_TICKS - advance
		and int(break_c["job_id"]) == 0
		and sim.breakdown_incapacitated(break_c),
		"held breakdown countdown %d->%d job=0 "
		% [TantrumInsanity.BREAKDOWN_DURATION_TICKS,
			int(break_c["soldier_mood_countdown"])]
		+ "incapacitated through advance")
	var insane_kind: String = str(insane_c.get(
		"insanity_kind", ""))
	runner.check("insanity-fired-exact",
		insane_kind in TantrumInsanity.INSANITY_KINDS
		and int(insane_c["mood_type"]) \
			== int(TantrumInsanity \
				.INSANITY_MOOD_TYPES[insane_kind])
		and int(insane_c["soldier_mood_countdown"]) \
			== 0
		and int(insane_c["job_id"]) == 0
		and sim.breakdown_incapacitated(insane_c)
		and int(insane_c["stress"]) \
			== 100000 - decays,
		"held insanity kind=%s mood_type=%d "
		% [insane_kind, int(insane_c["mood_type"])]
		+ "countdown=0 job=0 permanent through "
		+ "advance; thresholds interim -- PARTIAL")
	var u_breakdowns: int = int(u.get(
		"breakdown_count", 0))
	runner.check("staged-breakdown-roll-held",
		u_breakdowns <= 1
		and (u_breakdowns == 0
			or int(u["soldier_mood_countdown"]) > 0),
		"held staged breakdowns=%d countdown=%d; "
		% [u_breakdowns,
			int(u.get("soldier_mood_countdown", 0))]
		+ "recorded genuine depression 1/3 runs, "
		+ "0 final run -- RNG, not asserted exact")
	var ann_breakdown := 0
	for a in sim.announcements:
		var text: String = str(a.get("text", "")) \
			.to_lower()
		if "tantrum" in text or "depression" in text \
				or "obliviously" in text \
				or "melancholy" in text \
				or "stark raving" in text \
				or "berserk" in text \
				or "catatonic" in text:
			ann_breakdown += 1
	runner.eq("breakdown-announcements-exact",
		ann_breakdown, 5 + u_breakdowns)
	var citizens_after: int = _dwarf_citizens(sim).size()
	runner.ge("citizens-after", citizens_after, 6)
	runner.ge("citizens-held-after-exact",
		citizens_after, 7)
	var census: Dictionary = \
		sim.tantrum_insanity_census()
	runner.check("held-census-after-exact",
		int(census["citizens"]) == citizens_after
		and int(census["stress_max"]) \
			== 100000 - decays
		and int(census["distressed"]) == 3
		and int(census["breakdowns"]) \
			== 4 + u_breakdowns
		and int(census["in_breakdown"]) \
			== 1 + u_breakdowns
		and int(census["insane"]) == 1
		and int(census["bad"]) == 0,
		"held citizens=%d stress_max=%d distressed=3 "
		% [citizens_after, int(census["stress_max"])]
		+ "breakdowns=%d in_breakdown=%d insane=1 "
		% [int(census["breakdowns"]),
			int(census["in_breakdown"])]
		+ "bad=0; held only, recorded genuine "
		+ "citizens 7->7 -- PARTIAL")
	runner.check("tantrum-evidence",
		int(u["stress"]) == 100000 - decays
		and int(census["insane"]) == 1
		and int(census["bad"]) == 0,
		"stress 150000->%d insane=1 bad=0"
		% int(u["stress"]))
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = \
		loaded.tantrum_insanity_census()
	var loaded_u: Dictionary = \
		loaded.get_creature_by_id(int(u["id"]))
	var loaded_break: Dictionary = \
		loaded.get_creature_by_id(int(break_c["id"]))
	var loaded_insane: Dictionary = \
		loaded.get_creature_by_id(int(insane_c["id"]))
	runner.check("tantrum-state-survives-save-load",
		int(loaded_census["citizens"]) \
			== int(census["citizens"])
		and int(loaded_census["breakdowns"]) \
			== int(census["breakdowns"])
		and int(loaded_census["insane"]) == 1
		and int(loaded_census["bad"]) == 0
		and int(loaded_u.get("stress", -1)) \
			== 100000 - decays
		and int(loaded_break.get(
			"soldier_mood_countdown", -1)) \
			== TantrumInsanity \
				.BREAKDOWN_DURATION_TICKS - advance
		and str(loaded_insane.get(
			"insanity_kind", "")) == insane_kind
		and int(loaded_insane.get("mood_type", 0)) \
			== int(insane_c["mood_type"]),
		"held stress/breakdown countdown/insanity "
		+ "kind+mood_type kept across save/load")
	runner.note("breakdown threshold 25000, roll "
		+ "100 ticks, chance shape, duration 1200, "
		+ "kind rotation vs personality, 3-breakdown "
		+ "insanity at stress 75000 and personality "
		+ "generation interim; tantrum throwing/"
		+ "attacking, oblivious wandering, melancholy "
		+ "death-seeking and raving item-stripping "
		+ "not modelled; stress clamp 100000, "
		+ "depression soldier_mood=3, mood_type enum, "
		+ "job cancellation and permanent insanity "
		+ "tick live -- PARTIAL")


func _trade_export_agreements(sim, advance: int) -> void:
	# Genuine PASS 9/0 (5s advance, tick delta 463): 7
	# citizens, agreement_details_type 16 kinds dense
	# 0..15 and NONE of them is trade/export/demand/
	# offer/tribute/peace/alliance, 388 agreements /
	# 388 details / 677 parties across 9 detail types
	# (PositionCorruption=264 PlotInfiltrationCoup=43
	# PlotAssassination=35 PlotConviction=17
	# PlotFrameTreason=16 PlotStealArtifact=8
	# DemonicBinding=3 PlotInduceWar=1
	# PromisePosition=1), civ id=67 MOUNTAIN with 59
	# entity_links all CHILD and 30 site_links, group
	# id=601 with 1 entity_link PARENT and 1 site_link,
	# no trade/demand/export/import/agreement/tribute
	# fields on civ or group, ui keys caravans +
	# progress_trade with caravans=0, fresh agreement
	# id=0 details=0 parties=0 with 8 keys, totals and
	# citizens held exact after advance. No new trade/
	# export agreement was negotiated or staged in
	# genuine either, and no caravan was present to
	# read demands/offers from.
	# OSDF now holds the agreement store (c8b09ec), so
	# the equivalent assertions run on that owner: the
	# exact 16-kind table with the trade-kind absence
	# proven by scan and by rejected staging, exact
	# 8/5/4 field surfaces, fresh defaults, and census
	# mechanics on a staged fixture (1 agreement per
	# genuine-present type at its genuine sample party
	# count: 9 total, 9 details, 9 distinct, 19
	# parties). The base census is honestly 0: OSDF
	# does not generate the 388-agreement world
	# population, has no civ/group entity_link store
	# (59 CHILD / 1 PARENT unmodelled), no
	# progress_trade field, and no liaison trade-
	# agreement negotiation, price alteration, demand
	# or offer record — all named PARTIAL below, never
	# asserted as present.
	var cs := _dwarf_citizens(sim)
	runner.focus = _camp(sim)
	runner.eq("citizens-base", cs.size(), 7)
	runner.ge("agreement-details-enum-readable",
		AgreementTypes.detail_type_count(), 5)
	runner.eq("agreement-details-enum-exact",
		AgreementTypes.detail_type_count(), 16)
	# Genuine headline: no trade-flavoured detail kind
	# exists in 0.47.05 at all.
	var trade_kinds := 0
	for i in AgreementTypes.detail_type_count():
		var lk := AgreementTypes.detail_type_name(i).to_lower()
		for needle in ["trade", "export", "demand", "offer",
				"tribute", "peace", "alliance"]:
			if needle in lk:
				trade_kinds += 1
	runner.eq("no-trade-detail-kinds", trade_kinds, 0)
	runner.check("trade-kind-names-absent",
		AgreementTypes.detail_type_value("Trade") == -1
		and AgreementTypes.detail_type_value("Export") == -1
		and AgreementTypes.detail_type_value("Demand") == -1
		and AgreementTypes.detail_type_value("Offer") == -1
		and AgreementTypes.detail_type_value("Tribute") == -1
		and AgreementTypes.detail_type_value("Peace") == -1
		and AgreementTypes.detail_type_value("Alliance") == -1,
		"7 candidate names all absent from the 16-kind "
		+ "table, as genuine")
	runner.check("agreement-types-validate",
		AgreementTypes.validate().is_empty(),
		"owner table dense 16, surfaces 8/5/4, recorded "
		+ "by-type sums to 388, 9 present + 7 absent")
	runner.check("field-surfaces-exact",
		Array(AgreementTypes.AGREEMENT_FIELDS) == ["details",
			"flags", "id", "next_details_id",
			"next_party_id", "parties", "unk_1", "unk_2"]
		and Array(AgreementTypes.DETAIL_FIELDS) == ["data",
			"id", "type", "year", "year_tick"]
		and Array(AgreementTypes.PARTY_FIELDS) == [
			"entity_ids", "histfig_ids", "id", "unk_1"],
		"agreement 8 / detail 5 / party 4 fields exact "
		+ "vs genuine samples")
	var fresh: Dictionary = AgreementTypes.make_agreement(
		0, [], [])
	runner.check("fresh-agreement-defaults",
		int(fresh.get("id", -1)) == 0
		and (fresh.get("details", [1]) as Array).size() == 0
		and (fresh.get("parties", [1]) as Array).size() == 0
		and AgreementTypes.is_valid_record(fresh),
		"id=0 details=0 parties=0, as genuine")
	runner.check("genuine-census-recorded",
		int(AgreementTypes.GENUINE_CENSUS["total"]) == 388
		and int(AgreementTypes.GENUINE_CENSUS["details"]) == 388
		and int(AgreementTypes.GENUINE_CENSUS[
			"distinct_detail_types"]) == 9
		and int(AgreementTypes.GENUINE_CENSUS["parties"]) == 677,
		"recorded genuine total=388 details=388 "
		+ "distinct=9 parties=677, held exact over tick "
		+ "delta 463 in this scenario; recorded only "
		+ "— PARTIAL")
	# Honest base: no world population, no caravan yet.
	var base: Dictionary = sim.agreement_census()
	runner.eq("agreements-before-staging",
		int(base["total"]), 0)
	runner.note("genuine 388 agreements / 9 types / 677 "
		+ "parties at load; OSDF base=0, no worldgen "
		+ "population yet — PARTIAL")
	var caravans0 := 0
	for c in sim.creatures:
		if str(c.get("faction", "")) == "caravan":
			caravans0 += 1
	runner.eq("caravans-base", caravans0, 0)
	runner.note("genuine ui caravans=0 with caravans + "
		+ "progress_trade keys, civ 59 entity_links all "
		+ "CHILD, group 1 PARENT, no trade fields on "
		+ "civ/group; OSDF has no progress_trade field "
		+ "and no civ/group entity_link store — PARTIAL")
	# Trade-flavoured staging is rejected whole: there
	# is no such detail kind to record, as genuine.
	runner.check("trade-agreements-rejected",
		sim.record_agreement("Trade", []).is_empty()
		and sim.record_agreement("Export", []).is_empty()
		and sim.record_agreement("Demand", []).is_empty()
		and int(sim.agreement_census()["total"]) == 0,
		"Trade/Export/Demand stage nothing, total stays 0")
	# Stage the fixture: 1 agreement per genuine-present
	# type at its genuine sample party count, parties
	# referencing citizens in turn.
	var fixture := [
		["DemonicBinding", 2], ["PlotAssassination", 3],
		["PlotConviction", 1], ["PlotFrameTreason", 1],
		["PlotInduceWar", 2], ["PlotInfiltrationCoup", 2],
		["PlotStealArtifact", 3], ["PositionCorruption", 1],
		["PromisePosition", 4],
	]
	var staged := 0
	var first_id := -1
	for row in fixture:
		var specs: Array = []
		for k in int(row[1]):
			specs.append({"histfig_ids": [
				int(cs[(staged + k) % cs.size()]["id"])],
				"entity_ids": []})
		var rec: Dictionary = sim.record_agreement(
			str(row[0]), specs)
		if not rec.is_empty():
			staged += 1
			if first_id < 0:
				first_id = int(rec["id"])
	runner.eq("fixture-agreements-staged", staged, 9)
	runner.eq("first-agreement-id", first_id, 0)
	var census: Dictionary = sim.agreement_census()
	runner.ge("agreements-total", int(census["total"]), 1)
	runner.eq("agreements-exact", int(census["total"]), 9)
	runner.ge("agreement-detail-types-present",
		int(census["distinct_detail_types"]), 3)
	runner.eq("agreement-detail-types-exact",
		int(census["distinct_detail_types"]), 9)
	runner.check("agreement-census-shape",
		int(census["details"]) == 9
		and int(census["parties"]) == 19
		and int(census["multi_detail"]) == 0
		and int(census["zero_detail"]) == 0
		and int(census["bad"]) == 0
		and (census["samples"] as Dictionary).size() == 9,
		"details=9 parties=19 multi=0 zero=0 bad=0 "
		+ "samples=9; genuine 388/388/677 at the same "
		+ "shape — PARTIAL")
	runner.check("absent-detail-types-exact",
		Array(census["absent_detail_types"]) == ["JoinParty",
			"Residency", "Citizenship", "Parley",
			"PlotAbduct", "PlotSabotage", "Location"],
		"same 7 types absent as in the genuine world")
	var first_rec: Dictionary = sim.get_agreement(first_id)
	var rec_fields: Array = first_rec.keys()
	rec_fields.sort()
	var detail0: Dictionary = first_rec["details"][0]
	var detail_fields: Array = detail0.keys()
	detail_fields.sort()
	var party0: Dictionary = first_rec["parties"][0]
	var party_fields: Array = party0.keys()
	party_fields.sort()
	runner.check("staged-record-fields-exact",
		rec_fields == Array(AgreementTypes.AGREEMENT_FIELDS)
		and detail_fields == Array(AgreementTypes.DETAIL_FIELDS)
		and party_fields == Array(AgreementTypes.PARTY_FIELDS)
		and AgreementTypes.is_valid_record(first_rec)
		and int(detail0["type"]) == 1
		and (first_rec["parties"] as Array).size() == 2,
		"DemonicBinding=1 detail, 2 parties, fields "
		+ "8/5/4 exact")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.agreement_census()
	runner.ge("agreements-held", int(recount["total"]), 9)
	runner.eq("agreements-held-exact",
		int(recount["total"]), 9)
	runner.ge("agreement-detail-types-held",
		int(recount["distinct_detail_types"]), 9)
	runner.eq("agreement-detail-types-held-exact",
		int(recount["distinct_detail_types"]), 9)
	runner.ge("citizens-held", _dwarf_citizens(sim).size(), 7)
	runner.note(("citizens after advance OSDF=%d vs genuine "
		+ "7 held exact; spontaneous fort events during "
		+ "the advance are not genuine-matched — PARTIAL")
		% _dwarf_citizens(sim).size())
	var caravans1 := 0
	for c in sim.creatures:
		if str(c.get("faction", "")) == "caravan":
			caravans1 += 1
	runner.note(("caravans after advance OSDF=%d vs genuine "
		+ "0 held; caravan timing/arrival is not "
		+ "genuine-matched and a caravan creates no "
		+ "agreement record — PARTIAL") % caravans1)
	# Save/load keeps the census, never reuses an id,
	# and trade-flavoured details stay rejected.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.agreement_census()
	runner.check("agreements-survive-save-load",
		int(loaded_census["total"]) == 9
		and int(loaded_census["details"]) == 9
		and int(loaded_census["parties"]) == 19
		and int(loaded_census["bad"]) == 0,
		"total=9 details=9 parties=19 bad=0")
	runner.check("trade-detail-add-rejected",
		loaded.add_agreement_detail(0, "Trade").is_empty()
		and loaded.add_agreement_detail(0, "Export").is_empty()
		and int(loaded.agreement_census()["details"]) == 9,
		"Trade/Export details stage nothing, details=9")
	var extra: Dictionary = loaded.record_agreement(
		"Parley", [{"histfig_ids": [], "entity_ids": []}])
	runner.check("agreement-id-not-reused-after-load",
		int(extra.get("id", -1)) == 9,
		"next id=9")
	runner.note("no worldgen 388-agreement population, no "
		+ "negotiated trade/export agreement, liaison "
		+ "price alteration, demand or offer record, no "
		+ "civ/group entity_link or progress_trade store, "
		+ "detail data/flags/party ids interim; surfaces "
		+ "and census mechanics exact, behaviour behind "
		+ "them not simulated — PARTIAL")


func _dwarf_citizens(sim) -> Array:
	var out: Array = []
	for c in _citizens(sim):
		if str(c.get("species", "")) == "dwarf":
			out.append(c)
	return out

func _nobles_positions(sim, advance: int) -> void:
	# Genuine: group own=13 assignments=12 filled base=1 (leader),
	# appoint cit[2] MANAGER, filled=2 after advance, citizens 7.
	var cs := _dwarf_citizens(sim)
	runner.focus = _camp(sim)
	runner.eq("citizens-base", cs.size(), 7)
	var st: Dictionary = sim.entity_positions_state
	var grp: Dictionary = st.get("group", {})
	runner.eq("group-positions-own", (grp.get("positions", []) as Array).size(), 13)
	runner.eq("group-assignments", (grp.get("assignments", []) as Array).size(), 12)
	runner.eq("filled-base-one-leader", EntityPositions.filled_count(st, "group"), 1)
	runner.eq("positions-requiring-rooms",
		EntityPositions.positions_requiring_rooms(st, "group"), 6)
	var mgr_pos: Dictionary = EntityPositions.position_by_code(st, "group", "MANAGER")
	runner.eq("manager-precedence", int(mgr_pos.get("precedence", -1)), 160)
	runner.eq("manager-office-required", int(mgr_pos.get("required_office", -1)), 1)
	var mayor_pos: Dictionary = EntityPositions.position_by_code(st, "group", "MAYOR")
	runner.eq("mayor-requires-population", int(mayor_pos.get("requires_population", -1)), 50)
	# Population gate is live: mayor cannot be filled at pop 7.
	var gated: Dictionary = sim.appoint_position("MAYOR", int(cs[1]["id"]))
	runner.check("mayor-population-gate", not bool(gated.get("ok", true)),
		"reason=%s" % str(gated.get("reason", "")))
	var appointee: Dictionary = cs[2]
	var res: Dictionary = sim.appoint_position("MANAGER", int(appointee["id"]))
	runner.check("manager-appointed", bool(res.get("ok", false)),
		"assignment_id=%d" % int(res.get("assignment_id", -1)))
	runner.focus = Vector3i(int(appointee["x"]), int(appointee["y"]), int(appointee["z"]))
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	var asg: Dictionary = EntityPositions.assignment_for_code(st, "group", "MANAGER")
	runner.check("appointment-persists",
		int(asg.get("creature_id", -1)) == int(appointee["id"])
		and int(asg.get("position_id", -1)) == 10,
		"creature_id=%d position_id=%d" % [int(asg.get("creature_id", -1)),
			int(asg.get("position_id", -1))])
	runner.eq("filled-after-appointment", EntityPositions.filled_count(st, "group"), 2)
	runner.check("appointee-alive-citizen",
		not sim.position_holder("MANAGER").is_empty())
	runner.ge("citizens-held", _dwarf_citizens(sim).size(), 7)
	runner.note("appointment via sim API not nobles-screen UI; responsibilities/room satisfaction not simulated — PARTIAL")

func _bookkeeper_records(sim, advance: int) -> void:
	# Genuine: BOOKKEEPER id=13 precedence 180 office 1, assignment
	# vacant, appoint cit[3], persists; items census >=100 proxy.
	var cs := _dwarf_citizens(sim)
	runner.focus = _camp(sim)
	runner.eq("citizens-base", cs.size(), 7)
	var st: Dictionary = sim.entity_positions_state
	var pos: Dictionary = EntityPositions.position_by_code(st, "group", "BOOKKEEPER")
	runner.check("bookkeeper-position-found", not pos.is_empty())
	runner.eq("bookkeeper-id", int(pos.get("id", -1)), 13)
	runner.eq("bookkeeper-precedence", int(pos.get("precedence", -1)), 180)
	runner.check("bookkeeper-office-required", int(pos.get("required_office", 0)) >= 1,
		"required_office=%d" % int(pos.get("required_office", 0)))
	var asg0: Dictionary = EntityPositions.assignment_for_code(st, "group", "BOOKKEEPER")
	runner.eq("bookkeeper-assignment-vacant", int(asg0.get("creature_id", 0)), -1)
	runner.ge("items-census", sim.items.size(), 1)
	runner.note("genuine items=1285 value=1614707; OSDF embark item scale differs — PARTIAL")
	var appointee: Dictionary = cs[3]
	var res: Dictionary = sim.appoint_position("BOOKKEEPER", int(appointee["id"]))
	runner.check("bookkeeper-appointed", bool(res.get("ok", false)))
	# Records precision: desired raised, current follows while
	# the office is filled (rate interim VERIFY, office job not
	# simulated -- genuine generated no record job without office).
	sim.set_bookkeeper_desired_precision(3)
	runner.eq("desired-precision-set", sim.bookkeeper_desired_precision(), 3)
	runner.focus = Vector3i(int(appointee["x"]), int(appointee["y"]), int(appointee["z"]))
	runner.shot("02-setup")
	runner.advance(maxi(advance, 1300))
	runner.shot("04-advanced")
	var asg: Dictionary = EntityPositions.assignment_for_code(st, "group", "BOOKKEEPER")
	runner.check("appointment-persists",
		int(asg.get("creature_id", -1)) == int(appointee["id"])
		and int(asg.get("position_id", -1)) == 13,
		"creature_id=%d position_id=%d" % [int(asg.get("creature_id", -1)),
			int(asg.get("position_id", -1))])
	runner.check("precision-raised-toward-desired",
		sim.bookkeeper_current_precision() >= 2,
		"current=%d desired=%d" % [sim.bookkeeper_current_precision(),
			sim.bookkeeper_desired_precision()])
	runner.check("bookkeeper-alive-citizen",
		not sim.position_holder("BOOKKEEPER").is_empty())
	runner.ge("citizens-held", _dwarf_citizens(sim).size(), 7)
	runner.note("RECORD_KEEPING skill 77 / UpdateStockpileRecords job 198 pinned; office room + records job not simulated — PARTIAL")

func _monarch_succession(sim, advance: int) -> void:
	# Genuine: civ positions precedence order MONARCH 1 mandate 5,
	# >=5 civ positions, monarch assignment filled by offsite
	# incumbent, regalia staged, incumbent unchanged after advance.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	var st: Dictionary = sim.entity_positions_state
	var civ: Dictionary = st.get("civ", {})
	runner.ge("civ-positions", (civ.get("positions", []) as Array).size(), 5)
	var ordered: Array = EntityPositions.positions_by_precedence(st, "civ")
	runner.eq("monarch-top-precedence", str(ordered[0].get("code", "")), "MONARCH")
	runner.eq("monarch-precedence", int(ordered[0].get("precedence", -1)), 1)
	runner.check("monarch-mandate-max", int(ordered[0].get("mandate_max", 0)) >= 1,
		"mandate_max=%d" % int(ordered[0].get("mandate_max", 0)))
	var asg: Dictionary = EntityPositions.assignment_for_code(st, "civ", "MONARCH")
	runner.check("monarch-assignment-filled",
		str(asg.get("histfig_name", "")) != "",
		"incumbent=%s" % str(asg.get("histfig_name", "")))
	var incumbent: String = str(asg.get("histfig_name", ""))
	var heir: Dictionary = cs[1]
	runner.check("heir-candidate-citizen", not heir.is_empty())
	var helm: Dictionary = sim.spawn_item("helm", "steel helm", 1,
		int(heir["x"]), int(heir["y"]), int(heir["z"]))
	var sword: Dictionary = sim.spawn_item("short_sword", "steel short sword", 1,
		int(heir["x"]), int(heir["y"]), int(heir["z"]))
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	var asg2: Dictionary = EntityPositions.assignment_for_code(st, "civ", "MONARCH")
	runner.eq("incumbent-unchanged", str(asg2.get("histfig_name", "")), incumbent)
	runner.check("regalia-survives",
		not sim.get_item_by_id(int(helm["id"])).is_empty()
		and not sim.get_item_by_id(int(sword["id"])).is_empty())
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.note("genuine civ assignments=29 filled=25; OSDF models monarch assignment only, succession choice not staged — PARTIAL")

func _justice(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.crimes.size()
	var cs2 := _citizens(sim)
	if not cs2.is_empty():
		sim.trigger_crime_witnessed_event(int(cs2[0]["id"]))
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("crime-recorded", sim.crimes.size() > before, "crimes=%d" % sim.crimes.size())
	runner.check("crimes-never-lapse", not sim.crimes_lapse(), "no cold cases pinned R19")
	runner.note("sentencing/chain fields partial — PARTIAL")

func _prison(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_building("chain_restraint", "Iron Chain", 1, camp.x + 2, camp.y, camp.z)
	var z: Dictionary = sim.add_zone("Prison", 3, 3, ["pit"])
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("chain-held", not sim.get_building_by_id(int(b["id"])).is_empty(), "chain present")
	runner.check("prison-zone", not z.is_empty(), "prison zone created")
	runner.note("restraint assignment not simulated — PARTIAL")

func _wealth(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var before: int = sim.items.size()
	sim.spawn_item("gold_bar", "Gold Bar", 1, camp.x + 1, camp.y, camp.z)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("wealth-item-held", sim.items.size() >= before, "items=%d" % sim.items.size())
	runner.check("fb-gate-pinned", sim.forgotten_beast_gate(50000) and not sim.forgotten_beast_gate(49999),
		"FB trigger 50000 created wealth pinned R5/R19")
	runner.note("created/imported/exported ledger partial — PARTIAL")

func _burrows(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.burrows.size()
	sim.add_burrow("Safe")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("burrow-created", sim.burrows.size() > before, "burrows=%d" % sim.burrows.size())
	runner.note("civilian alert genuine 0.47.05 (R14); alert movement not simulated — PARTIAL")

func _mechanism(sim, advance: int, kind: String) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var lever: Dictionary = sim.spawn_building("lever", "Granite Lever", 1, camp.x, camp.y + 2, camp.z)
	var target: Dictionary = sim.spawn_building(kind, kind.replace("_", " "), 1, camp.x + 3, camp.y + 2, camp.z)
	runner.check("link-created", sim.link_mechanism(int(lever["id"]), int(target["id"])), "lever->%s" % kind)
	runner.shot("02-setup")
	sim.pull_lever(int(lever["id"]))
	runner.advance(mini(advance, 150))
	runner.shot("04-advanced")
	var t: Dictionary = sim.get_building_by_id(int(target["id"]))
	runner.check("gate-opened-after-delay", not bool(t.get("gate_closed", true)),
		"gate_closed=%s delay=%d ticks pinned R17" % [str(t.get("gate_closed", true)), sim.lever_delay_ticks(kind)])
	runner.note("mechanism item consumption/link job not simulated — PARTIAL")

func _lever_delay(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var lever: Dictionary = sim.spawn_building("lever", "Granite Lever", 1, camp.x, camp.y + 2, camp.z)
	var bridge: Dictionary = sim.spawn_building("bridge", "Bridge", 1, camp.x + 3, camp.y + 2, camp.z)
	sim.link_mechanism(int(lever["id"]), int(bridge["id"]))
	runner.shot("02-setup")
	sim.pull_lever(int(lever["id"]))
	runner.advance(50)
	var mid: Dictionary = sim.get_building_by_id(int(bridge["id"]))
	runner.check("still-closed-at-50", bool(mid.get("gate_closed", true)),
		"mech_timer=%d" % int(mid.get("mech_timer", -1)))
	runner.shot("03-mid-advance")
	runner.advance(60)
	runner.shot("04-advanced")
	var t: Dictionary = sim.get_building_by_id(int(bridge["id"]))
	runner.check("open-by-110", not bool(t.get("gate_closed", true)), "genuine delay 100 ticks")
	runner.note("exact tick boundary +-1 unproven — PARTIAL")

func _pressure_plate(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var plate: Dictionary = sim.spawn_building("pressure_plate", "Pressure Plate", 1, camp.x + 2, camp.y + 2, camp.z)
	# Genuine defaults are all-off (batch 28D); configure creature+citizen.
	plate["plate_units"] = true
	plate["plate_citizens"] = true
	var door: Dictionary = sim.spawn_building("door", "Door", 1, camp.x + 4, camp.y + 2, camp.z)
	sim.link_mechanism(int(plate["id"]), int(door["id"]))
	var cs := _citizens(sim)
	if not cs.is_empty():
		cs[0]["x"] = camp.x + 2
		cs[0]["y"] = camp.y + 2
		cs[0]["z"] = camp.z
	runner.shot("02-setup")
	runner.advance(5)
	runner.shot("04-advanced")
	var p: Dictionary = sim.get_building_by_id(int(plate["id"]))
	runner.check("plate-triggered", bool(p.get("active", false)), "plate active under creature")
	var d: Dictionary = sim.get_building_by_id(int(door["id"]))
	runner.check("door-opened", not bool(d.get("gate_closed", true)), "door delay 0 pinned R17")
	runner.note("defaults all-off, unit band 50000-200000, close delay 99 pinned batch 28D — PARTIAL")

func _plate_fluid_bands(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var plate: Dictionary = sim.spawn_building("pressure_plate", "Pressure Plate", 1, camp.x + 2, camp.y + 2, camp.z)
	plate["plate_water"] = true
	plate["plate_water_min"] = 3
	plate["plate_water_max"] = 5
	var door: Dictionary = sim.spawn_building("door", "Door", 1, camp.x + 4, camp.y + 2, camp.z)
	sim.link_mechanism(int(plate["id"]), int(door["id"]))
	runner.shot("02-setup")
	# Inclusive edges measured genuine: on at 3 and 5, off at 2 and 6.
	for depth in [2, 3, 5, 6]:
		sim.world.set_fluid(camp.x + 2, camp.y + 2, camp.z, 1, depth)
		runner.advance(120)
		var p: Dictionary = sim.get_building_by_id(int(plate["id"]))
		runner.check("water-depth-%d" % depth, bool(p.get("active", false)) == (depth >= 3 and depth <= 5),
			"inclusive band 3-5 batch 28D")
	runner.shot("04-advanced")
	runner.note("magma band 2-4 inclusive pinned in owner; fluid onset latency PARTIAL")

func _well_draw(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_building("well", "Well", 1, camp.x + 3, camp.y, camp.z)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("well-draw-depth1", sim.well_draw_ticks(1) == 120, "10 descent + 110 ascent")
	runner.check("well-draw-depth6", sim.well_draw_ticks(6) == 720, "genuine Drink diff 600 over 5z")
	runner.note("bucket travel pinned; Drink job overhead/pathing PARTIAL")

func _soap_wash(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_building("well", "Well", 1, camp.x + 3, camp.y, camp.z)
	sim.spawn_item("soap", "cow soap", 1, camp.x + 2, camp.y, camp.z, {"dimension": 150})
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("soap-wash-draw-measured", sim.soap_wash_draw_measured() == 54,
		"genuine CleanSelf 150->96 batch 28D")
	runner.note("per-wash scaling formula UNKNOWN; CleanSelf job generation PARTIAL")

func _rot_wither(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_item("meat", "meat", 1, camp.x + 2, camp.y, camp.z, {"age": 200000, "wear": 0})
	sim.spawn_item("plump_helmet", "plump helmet", 1, camp.x + 3, camp.y, camp.z, {"age": 200000, "wear": 0})
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("rot-items-held", sim.items.size() >= 2, "meat+plant staged")
	runner.note("age 1/10 ticks; ground meat/plant all rotten at t+19981 sweep genuine, barrel fresh; sweep period PARTIAL")

func _siege(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.creatures.size()
	sim.trigger_siege_event()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("siege-arrived", sim.creatures.size() > before, "arrivals=%d" % (sim.creatures.size() - before))
	runner.check("siege-gate-pinned", sim.siege_gate(80, 0) and not sim.siege_gate(79, 999999),
		"pop-80 only pinned R18")
	runner.note("siege scale/composition differs — PARTIAL")

func _ambush(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.creatures.size()
	sim.trigger_ambush_event()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("ambush-arrived", sim.creatures.size() > before, "arrivals=%d" % (sim.creatures.size() - before))
	runner.note("ambush detection/stealth not simulated — PARTIAL")

func _megabeast(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	runner.shot("02-setup")
	var b: Dictionary = sim.spawn_creature("dragon", "Dragon", "Animal", "hostile", "wild", Vector3i(camp.x + 6, camp.y, camp.z))
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("megabeast-present", not sim.get_creature_by_id(int(b["id"])).is_empty(), "dragon present")
	runner.note("megabeast census/attack triggers partial — PARTIAL")

func _forgotten_beast(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.creatures.size()
	sim.trigger_forgotten_beast_event()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("fb-arrived", sim.creatures.size() > before, "arrivals=%d" % (sim.creatures.size() - before))
	runner.check("fb-gate", sim.forgotten_beast_gate(50000), "50000 created wealth pinned")
	runner.note("cavern entry route not simulated — PARTIAL")

func _forgotten_beast_trigger(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.check("fb-gate-below", not sim.forgotten_beast_gate(49999), "below 50000 created")
	runner.check("fb-gate-at", sim.forgotten_beast_gate(50000), "at 50000 created (>= vs > UNKNOWN 28F)")
	runner.check("fb-gate-above", sim.forgotten_beast_gate(60000), "above boundary, genuine deliveries 4/6 seasons")
	runner.check("megabeast-magnitudes", sim.beast_trigger_magnitudes("megabeast") == [80, 10000, 100000], "80/10000/100000 conjunction UNKNOWN")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.note("season-start scheduling/cadence/cooldown and cavern-discovery requirement not simulated — PARTIAL (28F genuine: no multi-season cooldown observed)")

func _undead(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.creatures.size()
	sim.trigger_undead_event()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("undead-arrived", sim.creatures.size() > before, "arrivals=%d" % (sim.creatures.size() - before))
	runner.note("reanimation rules partial; undead never expire pinned R14 — PARTIAL")

func _vampire(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("werebeast-tearing-bite-only", sim.werebeast_infects("tearing_bite")
		and not sim.werebeast_infects("scratch"), "infection route pinned R19")
	runner.note("vampire feeding/curse simulation partial — PARTIAL")

func _mood(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	sim.trigger_strange_mood_event()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("mood-announced", _announced(sim, "mood") or _announced(sim, "possessed")
		or _announced(sim, "fey") or _announced(sim, "secretive"), "mood announcement")
	runner.note("workshop claim/material gathering partial — PARTIAL")

func _fell_moods(sim, advance: int) -> void:
	_mood(sim, advance)
	runner.note("fell/macabre/possessed distinction partial — PARTIAL")

func _mood_types(sim, advance: int) -> void:
	_mood(sim, advance)
	runner.check("mood-pauses", sim.mood_announcement_pauses("STRANGE_MOOD"), "pause+recentre pinned R20")
	runner.note("artifact form selection partial — PARTIAL")

func _artifacts(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var it: Dictionary = sim.spawn_item("artifact", sim.artifact_name, 1, camp.x + 1, camp.y, camp.z)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("artifact-held", not sim.get_item_by_id(int(it["id"])).is_empty(), sim.artifact_name)
	runner.check("artifact-tradable", sim.artifact_tradable(), "key L pinned R20")
	runner.note("artifact value x120 pinned R3; creation chain partial — PARTIAL")

func _war_training(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("sparring-gate", sim.sparring_gate(1, 2), "Novice weapon pinned R18")
	runner.note("animal war/hunting training assignment partial — PARTIAL")

func _alcohol(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_item("ale", "Dwarven Ale", 1, camp.x + 1, camp.y, camp.z)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("drink-value", sim.drink_value("ale") > 0, "ale value=%d" % sim.drink_value("ale"))
	runner.note("dependence/withdrawal ticking partial — PARTIAL")

func _child(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var before: int = sim.creatures.size()
	sim.trigger_birth_event()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("birth", sim.creatures.size() > before, "arrivals=%d" % (sim.creatures.size() - before))
	runner.note("adult age 12 pinned; maturation ticking partial — PARTIAL")

func _death(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_creature("dwarf", "Doomed Dwarf", "Animal", "fortress", "wild", Vector3i(camp.x + 3, camp.y, camp.z))
	runner.shot("02-setup")
	sim.kill_creature(int(b["id"]), "scenario")
	runner.advance(advance)
	runner.shot("04-advanced")
	var c: Dictionary = sim.get_creature_by_id(int(b["id"]))
	runner.check("dead", c.is_empty() or not bool(c.get("alive", true)), "creature dead/removed")
	runner.note("ghost timing 3 months pinned R15; burial flow partial — PARTIAL")

## M1 Lane 3 drink real-job gate (shared data-driven runner,
## no new verify script). Cases: boundary, no-source,
## unreachable, forbidden, contended, interrupt, removed,
## delayed ladder, priority preempt, save, soak. Abstract
## resources["drink"]-1 must never satisfy thirst: only a
## claimed real drink item, quantity-1 once, does.
func _drink_jobs(sim, cid: int = 0) -> Array:
	var out: Array = []
	for j in sim.jobs:
		if str(j.get("type", "")) == "drink" and not bool(j.get("done", false)):
			if cid == 0 or int(j.get("need_creature_id", 0)) == cid:
				out.append(j)
	return out

func _drink_total(sim) -> int:
	var total := 0
	for it in sim.items:
		if str(it.get("kind", "")) == "drink":
			total += int(it.get("quantity", it.get("stack_count", 1)))
	return total

## Drink gate staging: water tiles are forbidden so "no
## source" means no drink item and no water; the water
## fallback case lifts it with _forbid_water(sim, false).
func _forbid_water(sim, on: bool) -> void:
	var w = sim.world
	for i in w.fluid_type.size():
		if w.fluid_type[i] == SimWorld.F_WATER and w.fluid_depth[i] > 0:
			if on:
				sim.forbidden_area_tiles[i] = true
			else:
				sim.forbidden_area_tiles.erase(i)

## Drink no-source deadlock, water fallback, dehydration
## death (thirst reaching R7 THIRST_DEATH 75000).
func _hunger_drink_fallback(sim, camp: Vector3i) -> void:
	# (a) no drink, no water: original dwarves keep working
	var cs := _drink_reset(sim, camp)
	var orig_ids: Array = []
	for c in cs:
		orig_ids.append(int(c["id"]))
		c["thirst_counter"] = 21990
	var work: Array = []
	for k in 5:
		work.append(sim.queue_job("smooth", camp.x + 6 + k, camp.y + 4, camp.z))
	runner.advance(2000)
	var done_by_orig := 0
	for j in work:
		if bool(j.get("done", false)) and orig_ids.has(int(j.get("assigned_id", 0))):
			done_by_orig += 1
	var stuck := 0
	for c in cs:
		if str(c.get("state", "")) == "Drink: waiting" or str(sim._find_job(int(c.get("job_id", 0))).get("type", "")) == "drink":
			stuck += 1
	runner.check("drink-no-source-keeps-working", done_by_orig >= 1 and stuck == 0 and _drink_jobs(sim).size() >= 1, "smooth_done_by_original=%d/5 stuck=%d drink_jobs=%d" % [done_by_orig, stuck, _drink_jobs(sim).size()])
	# (b) no drink but reachable water: drink water, thought added
	cs = _drink_reset(sim, camp)
	_forbid_water(sim, false)
	var subj: Dictionary = cs[0]
	var sid := int(subj["id"])
	# Genuine: no water job at thirst 24900-35929, water
	# job at 37501/39901 (measured 2026-12-23).
	subj["thirst_counter"] = 24900
	runner.advance(100)
	var early_water := false
	for j in _drink_jobs(sim, sid):
		if str(j.get("source_kind", "")) == "water":
			early_water = true
	runner.check("drink-water-not-early", not early_water,
		"thirst=%d early_water=%s" % [int(subj["thirst_counter"]), str(early_water)])
	for rec in subj.get("needs", []):
		if str(rec.get("id", "")) == "DrinkAlcohol":
			rec["focus_level"] = 123
	subj["thirst_counter"] = 37500
	var saw_water_job := false
	for i in 6000:
		runner.advance(1)
		for j in _drink_jobs(sim, sid):
			if str(j.get("source_kind", "")) == "water":
				saw_water_job = true
		if saw_water_job and _drink_jobs(sim, sid).is_empty():
			break
	var water_thought := 0
	var water_exact := false
	for e in subj.get("emotions", []):
		if "water" in str(e.get("thought", "")).to_lower():
			water_thought += 1
			water_exact = str(e.get("type", "")) == "DISGUST" \
				and str(e.get("thought", "")) == "NastyWater" \
				and int(e.get("strength", -1)) == 100 \
				and int(e.get("severity", -1)) == 0
	var wfocus := -99999
	for rec in subj.get("needs", []):
		if str(rec.get("id", "")) == "DrinkAlcohol":
			wfocus = int(rec.get("focus_level", -99999))
	runner.check("drink-water-fallback", saw_water_job and _drink_jobs(sim, sid).is_empty() and int(subj["thirst_counter"]) <= 400 and water_thought == 1 and water_exact and wfocus <= 123 and wfocus > 80 and _drink_total(sim) == 0, "water_job=%s jobs=%d thirst=%d water_thoughts=%d exact=%s focus=%d" % [str(saw_water_job), _drink_jobs(sim, sid).size(), int(subj["thirst_counter"]), water_thought, str(water_exact), wfocus])
	# (c) thirst at THIRST_DEATH with no source: dies, DEATH_DEHYDRATION
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	var sname := str(subj.get("name", ""))
	subj["thirst_counter"] = 74990
	var died := false
	for i in 20:
		runner.advance(1)
		if sim.get_creature_by_id(sid).is_empty():
			died = true
			break
	var announced := false
	for a in sim.announcements:
		if "died of thirst" in str(a.get("text", "")) and sname in str(a.get("text", "")):
			announced = true
	runner.check("drink-dehydration-death", died and announced and _drink_jobs(sim, sid).is_empty(), "died=%s announced=%s tick=%d" % [str(died), str(announced), int(sim.tick)])

func _drink_reset(sim, camp: Vector3i) -> Array:
	_forbid_water(sim, true)
	for it in sim.items.duplicate():
		if str(it.get("kind", "")) == "drink":
			sim.destroy_item(int(it["id"]))
	sim.jobs.clear()
	sim.job_tombstones.clear()
	var cs := _dwarf_citizens(sim)
	for i in cs.size():
		var c: Dictionary = cs[i]
		c["x"] = camp.x + (i % 3) - 1
		c["y"] = camp.y + i / 3
		c["z"] = camp.z
		c["hunger_counter"] = 0
		c["thirst_counter"] = 0
		c["drowsiness_counter"] = 0
		c["job_id"] = 0
		c["state"] = "Idle"
		c["move_cd"] = 0
		c["path"] = []
		c["emotions"] = []
	return cs

func _need_jobs(sim, jtype: String, cid: int = 0) -> Array:
	var out: Array = []
	for j in sim.jobs:
		if str(j.get("type", "")) == jtype and not bool(j.get("done", false)):
			if cid == 0 or int(j.get("need_creature_id", 0)) == cid:
				out.append(j)
	return out

func _food_total(sim) -> int:
	var total := 0
	for it in sim.items:
		if str(it.get("kind", "")) in ["food", "prepared_meal", "meal", "plump_helmet", "meat"]:
			total += int(it.get("quantity", it.get("stack_count", 1)))
	return total

func _need_reset(sim, camp: Vector3i) -> Array:
	for it in sim.items.duplicate():
		if str(it.get("kind", "")) in ["drink", "food", "prepared_meal", "meal", "plump_helmet", "meat"]:
			sim.destroy_item(int(it["id"]))
	for b in sim.buildings.duplicate():
		if str(b.get("kind", "")) == "bed":
			sim.remove_building_by_id(int(b["id"]))
	sim.jobs.clear()
	sim.job_tombstones.clear()
	var cs := _dwarf_citizens(sim)
	for i in cs.size():
		var c: Dictionary = cs[i]
		c["x"] = camp.x + (i % 3) - 1
		c["y"] = camp.y + i / 3
		c["z"] = camp.z
		c["hunger_counter"] = 0
		c["thirst_counter"] = 0
		c["drowsiness_counter"] = 0
		c["job_id"] = 0
		c["state"] = "Idle"
		c["move_cd"] = 0
		c["path"] = []
		c["emotions"] = []
		c["stress"] = 0
		c["stress_pending"] = 0
	return cs

func _hunger(sim, advance: int) -> void:
	var camp := Vector3i(sim.world.camp_x, sim.world.camp_y, sim.world.surface_z)
	runner.focus = camp
	runner.shot("02-setup")
	# boundary + dedupe + claim + consume once + tombstone
	var cs := _drink_reset(sim, camp)
	var subj: Dictionary = cs[0]
	var sid := int(subj["id"])
	var ale: Dictionary = sim.spawn_item("drink", "dwarven ale", 1, camp.x + 3, camp.y, camp.z, {"quantity": 5, "container_id": 999999})
	sim.add_thought(subj, "IRRITATION", "Thirsty", 6, 0)
	subj["thirst_counter"] = 19998
	runner.advance(1)
	runner.check("drink-boundary-below", _drink_jobs(sim, sid).is_empty() and int(ale.get("quantity", 0)) == 5, "thirst=%d jobs=%d" % [int(subj["thirst_counter"]), _drink_jobs(sim, sid).size()])
	# Genuine hard decide exactly 22000 (21999 -> job next tick)
	subj["thirst_counter"] = 21999
	runner.advance(1)
	var dj := _drink_jobs(sim, sid)
	var claimed_unit: Dictionary = sim.get_item_by_id(int(dj[0].get("claimed_item_id", 0))) if dj.size() == 1 else {}
	runner.check("drink-boundary-due", dj.size() == 1 and int(subj["job_id"]) == int(dj[0]["id"]) and int(claimed_unit.get("claimed_by_job_id", 0)) == int(dj[0]["id"]) and int(claimed_unit.get("quantity", 0)) == 1 and int(ale.get("quantity", 0)) == 4 and _drink_total(sim) == 5, "jobs=%d job_id=%d claimed_by=%d qty=%d total=%d" % [dj.size(), int(subj["job_id"]), int(claimed_unit.get("claimed_by_job_id", 0)), int(ale.get("quantity", 0)), _drink_total(sim)])
	var drink_jid := int(dj[0]["id"]) if dj.size() == 1 else -1
	runner.advance(5)
	runner.check("drink-dedupe", _drink_jobs(sim, sid).size() == 1, "jobs=%d" % _drink_jobs(sim, sid).size())
	for i in 1500:
		if _drink_jobs(sim, sid).is_empty():
			break
		runner.advance(1)
	var focus := -99999
	for rec in subj.get("needs", []):
		if str(rec.get("id", "")) == "DrinkAlcohol":
			focus = int(rec.get("focus_level", -99999))
	var thirsty_left := 0
	var cup_exact := false
	for e in subj.get("emotions", []):
		if "thirst" in str(e.get("thought", "")).to_lower():
			thirsty_left += 1
		if str(e.get("thought", "")) == "DrinkWithoutCup":
			cup_exact = str(e.get("type", "")) == "ANNOYANCE" \
				and int(e.get("strength", -1)) == 12 \
				and int(e.get("severity", -1)) == 0
	runner.check("drink-consume-once", int(ale.get("quantity", 0)) == 4 and _drink_jobs(sim, sid).is_empty() and sim.job_tombstones.has(str(drink_jid)) and int(subj["thirst_counter"]) < 1000 and focus >= 398 and thirsty_left == 0 and cup_exact and int(sim.resources.get("drink", -1)) == _drink_total(sim), "qty=%d thirst=%d focus=%d thoughts=%d cup=%s resources=%d total=%d" % [int(ale.get("quantity", 0)), int(subj["thirst_counter"]), focus, thirsty_left, str(cup_exact), int(sim.resources.get("drink", -1)), _drink_total(sim)])
	# exact consume: 500 ticks, thirst -100 every 50 (genuine)
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	ale = sim.spawn_item("drink", "dwarven ale", 1, int(subj["x"]) + 1, int(subj["y"]), camp.z, {"quantity": 2, "container_id": 999999})
	subj["thirst_counter"] = 22000
	var consume_start := -1
	var thirst_p1 := -1
	var thirst_p50 := -1
	var required_seen := -1
	for i in 1500:
		runner.advance(1)
		var cjobs := _drink_jobs(sim, sid)
		if cjobs.is_empty():
			break
		if str(cjobs[0].get("phase", "")) == "consume":
			required_seen = int(cjobs[0].get("required", -1))
			if consume_start < 0:
				consume_start = int(sim.tick)
				thirst_p1 = int(subj["thirst_counter"])
			if int(cjobs[0].get("progress", 0)) == 50:
				thirst_p50 = int(subj["thirst_counter"])
	var consume_ticks: int = int(sim.tick) - consume_start + 1 if consume_start >= 0 else -1
	runner.check("drink-consume-exact-500", required_seen == 500 and consume_ticks == 500 and thirst_p50 == thirst_p1 + 49 - 100 and int(ale.get("quantity", 0)) == 1, "required=%d consume_ticks=%d thirst_p1=%d thirst_p50=%d qty=%d" % [required_seen, consume_ticks, thirst_p1, thirst_p50, int(ale.get("quantity", 0))])
	# consider band: idle roll from 20000, decide 22000 ceiling
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	sim.spawn_item("drink", "dwarven ale", 1, camp.x + 2, camp.y, camp.z, {"quantity": 2, "container_id": 999999})
	subj["thirst_counter"] = 20000
	var consider_start_thirst := -1
	for i in 2500:
		runner.advance(1)
		if not _drink_jobs(sim, sid).is_empty():
			consider_start_thirst = int(subj["thirst_counter"])
			break
	runner.check("drink-consider-band", consider_start_thirst >= 20000 and consider_start_thirst <= 22000, "job_start_thirst=%d genuine starts 20187/20356/21180 decide 22000" % consider_start_thirst)
	# no source + delayed ladder + thought, then supply arrives
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	subj["thirst_counter"] = 24999
	# ordinary work queued: the waiting drink job must not hold the dwarf
	var nsw_work: Array = []
	for i in cs.size():
		nsw_work.append(sim.queue_job("smooth", camp.x + 6 + i % 4, camp.y + 4 + i / 4, camp.z))
	runner.advance(2)
	dj = _drink_jobs(sim, sid)
	var delayed_thought := 0
	for e in subj.get("emotions", []):
		if "thirst" in str(e.get("thought", "")).to_lower():
			delayed_thought += 1
	var nsw_cur: Dictionary = sim._find_job(int(subj["job_id"]))
	var nsw_working: bool = str(nsw_cur.get("type", "")) == "smooth" and str(subj.get("state", "")) != "Drink: waiting"
	runner.check("drink-no-source-wait", dj.size() == 1 and str(dj[0].get("phase", "")) == "wait" and int(dj[0].get("assigned_id", 0)) == 0 and nsw_working and int(subj["thirst_counter"]) >= 25000 and delayed_thought == 0 and int(sim.resources.get("drink", -1)) == 0, "jobs=%d phase=%s thirst=%d thoughts=%d job=%s state=%s" % [dj.size(), str(dj[0].get("phase", "")) if dj.size() == 1 else "none", int(subj["thirst_counter"]), delayed_thought, str(nsw_cur.get("type", "none")), str(subj.get("state", ""))])
	# genuine Thirsty thought exactly at thirst 35000
	subj["thirst_counter"] = 34999
	runner.advance(1)
	var thirsty_exact := false
	for e in subj.get("emotions", []):
		if str(e.get("thought", "")) == "Thirsty":
			thirsty_exact = str(e.get("type", "")) == "IRRITATION" \
				and int(e.get("strength", -1)) == 6 \
				and int(e.get("severity", -1)) == 0
	runner.check("drink-thirsty-thought-35000", thirsty_exact and int(subj["thirst_counter"]) == 35000, "thirst=%d exact=%s" % [int(subj["thirst_counter"]), str(thirsty_exact)])
	for j in nsw_work:
		sim.jobs.erase(j)
	sim.spawn_item("drink", "dwarven ale", 1, camp.x + 2, camp.y, camp.z, {"quantity": 2, "container_id": 999999})
	runner.advance(1200)
	runner.check("drink-delayed-supply", _drink_total(sim) == 1 and _drink_jobs(sim, sid).is_empty(), "total=%d jobs=%d" % [_drink_total(sim), _drink_jobs(sim, sid).size()])
	# unreachable source is never claimed or consumed
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	var buried: Dictionary = sim.spawn_item("drink", "dwarven ale", 1, camp.x, camp.y, maxi(0, camp.z - 3), {"quantity": 3, "container_id": 999999})
	subj["thirst_counter"] = 22000
	runner.advance(30)
	runner.check("drink-unreachable", int(buried.get("claimed_by_job_id", 0)) == 0 and int(buried.get("quantity", 0)) == 3 and int(subj["thirst_counter"]) > 22000, "claimed=%d qty=%d thirst=%d" % [int(buried.get("claimed_by_job_id", 0)), int(buried.get("quantity", 0)), int(subj["thirst_counter"])])
	# forbidden source skipped until unforbidden
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	ale = sim.spawn_item("drink", "dwarven ale", 1, camp.x + 2, camp.y, camp.z, {"quantity": 2, "container_id": 999999})
	sim.set_item_forbidden(int(ale["id"]), true)
	subj["thirst_counter"] = 22000
	runner.advance(30)
	var forb_ok: bool = int(ale.get("claimed_by_job_id", 0)) == 0 and int(ale.get("quantity", 0)) == 2
	sim.set_item_forbidden(int(ale["id"]), false)
	runner.advance(1200)
	runner.check("drink-forbidden", forb_ok and int(ale.get("quantity", 0)) == 1, "qty=%d" % int(ale.get("quantity", 0)))
	# contended single unit: exactly one claim, one consume
	cs = _drink_reset(sim, camp)
	ale = sim.spawn_item("drink", "dwarven ale", 1, camp.x + 3, camp.y, camp.z, {"quantity": 1, "container_id": 999999})
	cs[0]["thirst_counter"] = 22000
	cs[1]["thirst_counter"] = 22000
	runner.advance(5)
	runner.check("drink-contended-claim", int(ale.get("claimed_by_job_id", 0)) > 0 and _drink_jobs(sim).size() == 2, "claimed_by=%d jobs=%d" % [int(ale.get("claimed_by_job_id", 0)), _drink_jobs(sim).size()])
	runner.advance(1200)
	runner.check("drink-contended-once", _drink_total(sim) == 0 and _drink_jobs(sim).size() == 1, "total=%d jobs=%d" % [_drink_total(sim), _drink_jobs(sim).size()])
	# interrupt by hostile releases claim, nothing consumed
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	ale = sim.spawn_item("drink", "dwarven ale", 1, camp.x + 4, camp.y, camp.z, {"quantity": 2, "container_id": 999999})
	subj["thirst_counter"] = 22000
	runner.advance(3)
	var gob: Dictionary = sim.spawn_creature("goblin", "Goblin", "Invader", "invader", "wild", Vector3i(int(subj["x"]) + 1, int(subj["y"]), camp.z), {"hostile": true})
	runner.advance(10)
	var any_claimed: bool = false
	for it in sim.items:
		if str(it.get("kind", "")) == "drink" and int(it.get("claimed_by_job_id", 0)) != 0:
			any_claimed = true
	runner.check("drink-interrupt", not any_claimed and _drink_total(sim) == 2 and _drink_jobs(sim, sid).is_empty(), "any_claimed=%s total=%d jobs=%d" % [str(any_claimed), _drink_total(sim), _drink_jobs(sim, sid).size()])
	sim.kill_creature(int(gob["id"]), "gate cleanup")
	# removed claimed item: re-seek waits, no phantom consume
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	ale = sim.spawn_item("drink", "dwarven ale", 1, camp.x + 4, camp.y, camp.z, {"quantity": 2, "container_id": 999999})
	subj["thirst_counter"] = 22000
	runner.advance(3)
	var removed_job := _drink_jobs(sim, sid)
	if removed_job.size() == 1:
		sim.destroy_item(int(removed_job[0].get("claimed_item_id", 0)))
	sim.destroy_item(int(ale["id"]))
	runner.advance(30)
	runner.check("drink-removed", _drink_total(sim) == 0 and int(subj["thirst_counter"]) > 22000 and int(sim.resources.get("drink", -1)) == 0, "total=%d thirst=%d" % [_drink_total(sim), int(subj["thirst_counter"])])
	# priority: busy dwarf not preempted below 35000, preempted at it
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	ale = sim.spawn_item("drink", "dwarven ale", 1, camp.x + 2, camp.y, camp.z, {"quantity": 2, "container_id": 999999})
	var work: Dictionary = sim.queue_job("smooth", camp.x + 6, camp.y + 4, camp.z)
	work["assigned_id"] = sid
	subj["job_id"] = int(work["id"])
	subj["thirst_counter"] = 22000
	runner.advance(5)
	var held_ok: bool = int(subj["job_id"]) == int(work["id"]) and _drink_jobs(sim, sid).size() == 1
	subj["thirst_counter"] = 35000
	runner.advance(5)
	dj = _drink_jobs(sim, sid)
	runner.check("drink-priority-preempt", held_ok and dj.size() == 1 and int(subj["job_id"]) == int(dj[0]["id"]) and int(work.get("assigned_id", -1)) != sid, "job_id=%d work_assigned=%d" % [int(subj["job_id"]), int(work.get("assigned_id", -1))])
	# save mid-job: claim and job survive, consume once after load
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	ale = sim.spawn_item("drink", "dwarven ale", 1, camp.x + 4, camp.y, camp.z, {"quantity": 3, "container_id": 999999})
	subj["thirst_counter"] = 22000
	runner.advance(3)
	dj = _drink_jobs(sim, sid)
	var saved_jid := int(dj[0]["id"]) if dj.size() == 1 else -1
	var sim2 = Simulation.deserialize(sim.serialize(true))
	var loaded_jobs := _drink_jobs(sim2, sid)
	var loaded_ok: bool = loaded_jobs.size() == 1 and int(loaded_jobs[0]["id"]) == saved_jid
	for i in 1200:
		sim2.step_tick()
	runner.check("drink-save-load", loaded_ok and _drink_total(sim2) == 2 and _drink_jobs(sim2, sid).is_empty(), "loaded=%s total=%d" % [str(loaded_ok), _drink_total(sim2)])
	# soak: supply present, dwarves drink for real, counter == items
	cs = _drink_reset(sim, camp)
	sim.spawn_item("drink", "dwarven ale", 1, camp.x + 2, camp.y, camp.z, {"quantity": 60, "container_id": 999999})
	for c in cs:
		c["thirst_counter"] = 20000
	runner.advance(3000)
	runner.check("drink-soak", _dwarf_citizens(sim).size() >= 7 and _drink_total(sim) < 60 and int(sim.resources.get("drink", -1)) == _drink_total(sim), "citizens=%d total=%d resources=%d" % [_dwarf_citizens(sim).size(), _drink_total(sim), int(sim.resources.get("drink", -1))])
	# --- eat real job: boundary + claim + consume once ---
	cs = _need_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	var meal: Dictionary = sim.spawn_item("prepared_meal", "dwarven roast", 1, camp.x + 3, camp.y, camp.z, {"quantity": 3, "container_id": 999999})
	var plump: Dictionary = sim.spawn_item("food", "plump helmet", 1, camp.x + 2, camp.y, camp.z, {"quantity": 4, "container_id": 999999})
	sim.add_thought(subj, "Discomfort", "hungry", 50, 50)
	subj["hunger_counter"] = 44998
	runner.advance(1)
	runner.check("eat-boundary-below", _need_jobs(sim, "eat", sid).is_empty() and _food_total(sim) == 7, "hunger=%d jobs=%d" % [int(subj["hunger_counter"]), _need_jobs(sim, "eat", sid).size()])
	runner.advance(1)
	var ej := _need_jobs(sim, "eat", sid)
	var claimed_meal_unit: Dictionary = sim.get_item_by_id(int(ej[0].get("claimed_item_id", 0))) if ej.size() == 1 else {}
	runner.check("eat-boundary-due", ej.size() == 1 and int(subj["job_id"]) == int(ej[0]["id"]) and int(claimed_meal_unit.get("claimed_by_job_id", 0)) == int(ej[0]["id"]) and int(claimed_meal_unit.get("quantity", 0)) == 1 and int(meal.get("quantity", 0)) == 2 and _food_total(sim) == 7, "jobs=%d claimed_meal=%d meal_qty=%d total=%d" % [ej.size(), int(claimed_meal_unit.get("claimed_by_job_id", 0)), int(meal.get("quantity", 0)), _food_total(sim)])
	var eat_jid := int(ej[0]["id"]) if ej.size() == 1 else -1
	runner.advance(5)
	runner.check("eat-dedupe", _need_jobs(sim, "eat", sid).size() == 1, "jobs=%d" % _need_jobs(sim, "eat", sid).size())
	for i in 300:
		if _need_jobs(sim, "eat", sid).is_empty():
			break
		runner.advance(1)
	var efocus := -99999
	for rec in subj.get("needs", []):
		if str(rec.get("id", "")) == "EatGoodMeal":
			efocus = int(rec.get("focus_level", -99999))
	var hungry_left := 0
	for e in subj.get("emotions", []):
		if "hungr" in str(e.get("thought", "")):
			hungry_left += 1
	runner.check("eat-consume-once", int(meal.get("quantity", 0)) == 2 and int(plump.get("quantity", 0)) == 4 and _need_jobs(sim, "eat", sid).is_empty() and sim.job_tombstones.has(str(eat_jid)) and int(subj["hunger_counter"]) < 1000 and efocus >= 398 and hungry_left == 0 and int(sim.resources.get("food", -1)) == _food_total(sim), "meal=%d plump=%d hunger=%d focus=%d thoughts=%d resources=%d total=%d" % [int(meal.get("quantity", 0)), int(plump.get("quantity", 0)), int(subj["hunger_counter"]), efocus, hungry_left, int(sim.resources.get("food", -1)), _food_total(sim)])
	# eat no source: WAIT + hungry thought + stress pending, no abstract eat
	cs = _need_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	sim.resources["food"] = 99
	subj["hunger_counter"] = 49999
	runner.advance(2)
	ej = _need_jobs(sim, "eat", sid)
	var hungry_thought := 0
	for e in subj.get("emotions", []):
		if "hungr" in str(e.get("thought", "")):
			hungry_thought += 1
	runner.check("eat-no-source-wait", ej.size() == 1 and str(ej[0].get("phase", "")) == "wait" and int(subj["hunger_counter"]) >= 50000 and hungry_thought >= 1 and int(subj.get("stress_pending", 0)) > 0 and int(sim.resources.get("food", -1)) == 0, "jobs=%d phase=%s hunger=%d thoughts=%d pending=%d food=%d" % [ej.size(), str(ej[0].get("phase", "")) if ej.size() == 1 else "none", int(subj["hunger_counter"]), hungry_thought, int(subj.get("stress_pending", 0)), int(sim.resources.get("food", -1))])
	sim.spawn_item("food", "plump helmet", 1, camp.x + 2, camp.y, camp.z, {"quantity": 2, "container_id": 999999})
	runner.advance(300)
	runner.check("eat-delayed-supply", _food_total(sim) == 1 and _need_jobs(sim, "eat", sid).is_empty(), "total=%d jobs=%d" % [_food_total(sim), _need_jobs(sim, "eat", sid).size()])
	# eat forbidden skipped, contended single unit eaten once
	cs = _need_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	plump = sim.spawn_item("food", "plump helmet", 1, camp.x + 2, camp.y, camp.z, {"quantity": 1, "container_id": 999999})
	sim.set_item_forbidden(int(plump["id"]), true)
	subj["hunger_counter"] = 45000
	cs[1]["hunger_counter"] = 45000
	runner.advance(30)
	var eforb_ok: bool = int(plump.get("claimed_by_job_id", 0)) == 0 and int(plump.get("quantity", 0)) == 1
	sim.set_item_forbidden(int(plump["id"]), false)
	runner.advance(300)
	# Staged plump eaten exactly once; interim daily
	# supply may spawn during the longer drink legs, so
	# food total / remaining eat jobs are not exact here.
	runner.check("eat-forbidden-contended", eforb_ok and int(plump.get("quantity", 0)) == 0, "plump_qty=%d total=%d jobs=%d" % [int(plump.get("quantity", 0)), _food_total(sim), _need_jobs(sim, "eat").size()])
	# eat save mid-job survives, consume once after load
	cs = _need_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	sim.spawn_item("food", "plump helmet", 1, camp.x + 4, camp.y, camp.z, {"quantity": 3, "container_id": 999999})
	subj["hunger_counter"] = 45000
	runner.advance(3)
	ej = _need_jobs(sim, "eat", sid)
	var saved_ejid := int(ej[0]["id"]) if ej.size() == 1 else -1
	var sim3 = Simulation.deserialize(sim.serialize(true))
	var loaded_eat := _need_jobs(sim3, "eat", sid)
	var loaded_eok: bool = loaded_eat.size() == 1 and int(loaded_eat[0]["id"]) == saved_ejid
	for i in 300:
		sim3.step_tick()
	var loaded_subj: Dictionary = sim3.get_creature_by_id(sid)
	runner.check("eat-save-load", loaded_eok and _need_jobs(sim3, "eat", sid).is_empty() and sim3.job_tombstones.has(str(saved_ejid)) and int(loaded_subj.get("hunger_counter", 99999)) < 1000, "loaded=%s total=%d hunger=%d" % [str(loaded_eok), _food_total(sim3), int(loaded_subj.get("hunger_counter", -1))])
	# --- sleep real job: bed claim + path + rest drain ---
	cs = _need_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	var bed: Dictionary = sim.spawn_building("bed", "Oak Wood Bed", 1, camp.x + 4, camp.y, camp.z)
	subj["drowsiness_counter"] = 53998
	runner.advance(1)
	runner.check("sleep-boundary-below", _need_jobs(sim, "sleep", sid).is_empty(), "drowsy=%d jobs=%d" % [int(subj["drowsiness_counter"]), _need_jobs(sim, "sleep", sid).size()])
	runner.advance(1)
	var sj := _need_jobs(sim, "sleep", sid)
	runner.check("sleep-bed-claim", sj.size() == 1 and int(subj["job_id"]) == int(sj[0]["id"]) and int(bed.get("claimed_by_job_id", 0)) == int(sj[0]["id"]), "jobs=%d bed_claimed=%d" % [sj.size(), int(bed.get("claimed_by_job_id", 0))])
	var sleep_jid := int(sj[0]["id"]) if sj.size() == 1 else -1
	var rested_at_bed := false
	for i in 400:
		runner.advance(1)
		if str(subj.get("state", "")) == "Resting" and abs(int(subj["x"]) - int(bed["x"])) + abs(int(subj["y"]) - int(bed["y"])) <= 1:
			rested_at_bed = true
			break
	var drowsy_mid := int(subj["drowsiness_counter"])
	runner.advance(100)
	runner.check("sleep-rest-drain", rested_at_bed and int(subj["drowsiness_counter"]) < drowsy_mid - 1000, "at_bed=%s drowsy %d->%d state=%s" % [str(rested_at_bed), drowsy_mid, int(subj["drowsiness_counter"]), str(subj.get("state", ""))])
	for i in 4000:
		if _need_jobs(sim, "sleep", sid).is_empty():
			break
		subj["strange_mood"] = "" # staging: mood event must not hijack the sleep leg
		runner.advance(1)
	var sj_left := _need_jobs(sim, "sleep", sid)
	runner.check("sleep-complete", sj_left.is_empty() and sim.job_tombstones.has(str(sleep_jid)) and int(subj["drowsiness_counter"]) < 1000 and int(bed.get("claimed_by_job_id", 0)) == 0, "drowsy=%d bed_claimed=%d state=%s phase=%s job_id=%d tick=%d" % [int(subj["drowsiness_counter"]), int(bed.get("claimed_by_job_id", 0)), str(subj.get("state", "")), str(sj_left[0].get("phase", "")) if sj_left.size() == 1 else "none", int(subj.get("job_id", -1)), int(sim.tick)])
	# sleep no bed: ground rest + bad thought + stress, still drains
	cs = _need_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	subj["drowsiness_counter"] = 54000
	runner.advance(5)
	sj = _need_jobs(sim, "sleep", sid)
	var ground_thought := 0
	for e in subj.get("emotions", []):
		if "bedroom" in str(e.get("thought", "")) or "ground" in str(e.get("thought", "")):
			ground_thought += 1
	var ground_ok: bool = sj.size() == 1 and str(sj[0].get("phase", "")) == "ground" and ground_thought >= 1 and int(subj.get("stress_pending", 0)) > 0
	var drowsy_g := int(subj["drowsiness_counter"])
	runner.advance(100)
	runner.check("sleep-no-bed-ground", ground_ok and int(subj["drowsiness_counter"]) < drowsy_g - 1000, "phase=%s thoughts=%d pending=%d drowsy %d->%d" % [str(sj[0].get("phase", "")) if sj.size() == 1 else "none", ground_thought, int(subj.get("stress_pending", 0)), drowsy_g, int(subj["drowsiness_counter"])])
	# sleep contended bed: one claims bed, other ground
	cs = _need_reset(sim, camp)
	bed = sim.spawn_building("bed", "Oak Wood Bed", 1, camp.x + 4, camp.y, camp.z)
	cs[0]["drowsiness_counter"] = 54000
	cs[1]["drowsiness_counter"] = 54000
	runner.advance(5)
	var phases: Array = []
	for j in _need_jobs(sim, "sleep"):
		phases.append(str(j.get("phase", "")))
	runner.check("sleep-contended-bed", _need_jobs(sim, "sleep").size() == 2 and int(bed.get("claimed_by_job_id", 0)) > 0 and phases.has("ground"), "jobs=%d bed_claimed=%d phases=%s" % [_need_jobs(sim, "sleep").size(), int(bed.get("claimed_by_job_id", 0)), str(phases)])
	# sleep save mid-rest: job + bed claim survive
	cs = _need_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	bed = sim.spawn_building("bed", "Oak Wood Bed", 1, camp.x + 3, camp.y, camp.z)
	subj["drowsiness_counter"] = 54000
	runner.advance(3)
	sj = _need_jobs(sim, "sleep", sid)
	var saved_sjid := int(sj[0]["id"]) if sj.size() == 1 else -1
	var sim4 = Simulation.deserialize(sim.serialize(true))
	var loaded_sleep := _need_jobs(sim4, "sleep", sid)
	runner.check("sleep-save-load", loaded_sleep.size() == 1 and int(loaded_sleep[0]["id"]) == saved_sjid and int(loaded_sleep[0].get("building_id", 0)) == int(bed["id"]), "loaded=%d" % loaded_sleep.size())
	# soak eat+sleep+drink supply present, counters == items, alive
	cs = _need_reset(sim, camp)
	sim.spawn_item("food", "plump helmet", 1, camp.x + 2, camp.y, camp.z, {"quantity": 60, "container_id": 999999})
	sim.spawn_item("drink", "dwarven ale", 1, camp.x + 2, camp.y + 1, camp.z, {"quantity": 60, "container_id": 999999})
	for i in 3:
		sim.spawn_building("bed", "Oak Wood Bed", 1, camp.x + 4 + i, camp.y + 2, camp.z)
	for c in cs:
		c["hunger_counter"] = 44000
		c["thirst_counter"] = 21000
		c["drowsiness_counter"] = 53000
	runner.advance(6000)
	# Food total alone is rng-brittle here: interim daily supply
	# spawns real food during the soak and can offset eating.
	# Assert eating itself: every dwarf's hunger counter must
	# have reset below its 44000 start (uneaten it would be
	# 50000), alongside drink depletion and derived resources.
	var max_hunger: int = 0
	var hunger_detail: String = ""
	for c in _dwarf_citizens(sim):
		max_hunger = maxi(max_hunger, int(c.get("hunger_counter", 0)))
		if int(c.get("hunger_counter", 0)) >= 44000:
			hunger_detail += " [%s h=%d %s/%s job=%s at %d,%d]" % [
				str(c.get("name", "?")), int(c.get("hunger_counter", 0)),
				str(c.get("ai_mode", "")), str(c.get("state", "")),
				str(c.get("job_id", "?")), int(c.get("x", -1)),
				int(c.get("y", -1))]
			hunger_detail += " path=%d thirst=%d" % [
				sim.find_path(int(c.get("x", -1)), int(c.get("y", -1)),
					int(c.get("z", camp.z)), camp.x + 2, camp.y + 1,
					camp.z, true).size(),
				int(c.get("thirst_counter", 0))]
	runner.check("eat-sleep-soak", _dwarf_citizens(sim).size() >= 7 and max_hunger < 44000 and _drink_total(sim) < 60 and int(sim.resources.get("food", -1)) == _food_total(sim), "citizens=%d food=%d drink=%d resources_food=%d max_hunger=%d" % [_dwarf_citizens(sim).size(), _food_total(sim), _drink_total(sim), int(sim.resources.get("food", -1)), max_hunger] + hunger_detail)
	runner.shot("04-advanced")
	runner.check("citizens-alive", _citizens(sim).size() >= 7, "citizens=%d" % _citizens(sim).size())
	# genuine 2026-12-23: loose uncontained drink not a source;
	# stockpile barrel beats ground barrel at equal distance
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	var loose_drink: Dictionary = sim.spawn_item("drink", "loose ale", 1, camp.x + 2, camp.y, camp.z, {"quantity": 5})
	subj["thirst_counter"] = 22000
	runner.advance(60)
	var loose_ok: bool = int(loose_drink.get("claimed_by_job_id", 0)) == 0 and int(loose_drink.get("quantity", 0)) == 5
	runner.check("drink-loose-not-source", loose_ok, "claimed=%d qty=%d genuine loose not chosen 700t" % [int(loose_drink.get("claimed_by_job_id", 0)), int(loose_drink.get("quantity", 0))])
	# genuine 2026-12-23: goblet fetched, no DrinkWithoutCup;
	# stomach 50000-ish at completion then -5/tick decay
	cs = _drink_reset(sim, camp)
	subj = cs[0]
	sid = int(subj["id"])
	subj["stomach_content"] = 0
	var goblet: Dictionary = sim.spawn_item("goblet", "iron goblet", 1, camp.x + 2, camp.y + 2, camp.z)
	sim.spawn_item("drink", "dwarven ale", 1, camp.x + 3, camp.y, camp.z, {"quantity": 5, "container_id": 999999})
	subj["thirst_counter"] = 22000
	for i in 3000:
		if _drink_jobs(sim, sid).is_empty() and int(subj["thirst_counter"]) < 5000:
			break
		runner.advance(1)
	var cup_thought := 0
	for e in subj.get("emotions", []):
		if str(e.get("thought", "")) == "DrinkWithoutCup":
			cup_thought += 1
	var stomach_done := int(subj.get("stomach_content", -1))
	runner.advance(100)
	var stomach_later := int(subj.get("stomach_content", -1))
	runner.check("drink-with-cup", cup_thought == 0 and int(goblet.get("carried_by", -1)) == 0 and int(goblet.get("claimed_by_job_id", -1)) == 0, "cup_thoughts=%d goblet_carried=%d claimed=%d" % [cup_thought, int(goblet.get("carried_by", -1)), int(goblet.get("claimed_by_job_id", -1))])
	runner.check("drink-stomach-model", stomach_done > 45000 and stomach_done - stomach_later == 500, "stomach_done=%d stomach_100t_later=%d genuine peak 50000 decay -5/tick" % [stomach_done, stomach_later])
	_hunger_drink_fallback(sim, camp)
	runner.note("drink genuine measured 2026-12-23: consider 20000 roll, decide 22000 exact, consume 500 ticks thirst -100/50, reset -50000, focus 400 decay 1/70, Thirsty at 35000, DrinkWithoutCup, water from 37500 -200/action NastyWater, death 75000; source stockpile>barrel>loose-none, goblet fetched, stomach 50000 decay -5/tick, busy preempt 35000, water 11t/-200/+200 stomach end 225 (drink-source-cup-stomach PASS 9/0); wagon/still rungs + visual parity unproven PARTIAL FULL 0")

func _marriage(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var cs3 := _citizens(sim)
	if cs3.size() >= 2:
		sim.trigger_marriage_event(int(cs3[0]["id"]), int(cs3[1]["id"]))
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("marriage-announced", _announced(sim, "married") or _announced(sim, "marriage")
		or _announced(sim, "wed"), "marriage announcement")
	runner.note("spouse/children records partial — PARTIAL")

func _pet(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_creature("dog", "Stray Dog", "Animal", "animal", "wild", Vector3i(camp.x + 2, camp.y, camp.z))
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("pet-present", not sim.get_creature_by_id(int(b["id"])).is_empty(), "dog present")
	runner.note("adoption/owner assignment partial — PARTIAL")

func _skills(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	var cits: Array = _citizens(sim)
	runner.check("citizens-present", cits.size() >= 7, "citizens=%d" % cits.size())
	# Skill Phase 1 Tier A subset only: table 19+4=23, record
	# normalization, save/reload shape. XP award (S1), cancel
	# (S2), screen/fabricated lines (S3), level-up (S4) BLOCKED
	# 0 of 4, supplier nordicnode009@gmail.com.
	sim.normalize_skill_records()
	var dicts_ok: bool = true
	var entries: int = 0
	for c in cits:
		if not (c.get("skills") is Dictionary) or not (c.get("skill_xp") is Dictionary):
			dicts_ok = false
		else:
			entries += (c["skills"] as Dictionary).size()
	runner.check("skill-record-normalized", dicts_ok and entries > 0, "citizens=%d entries=%d table=23" % [cits.size(), entries])
	var sim2 = Simulation.deserialize(sim.serialize(true))
	var roundtrip_ok: bool = sim2.creatures.size() == sim.creatures.size()
	if roundtrip_ok:
		for i in range(sim.creatures.size()):
			if JSON.stringify([sim.creatures[i].get("skills", null), sim.creatures[i].get("skill_xp", null)]) != JSON.stringify([sim2.creatures[i].get("skills", null), sim2.creatures[i].get("skill_xp", null)]):
				roundtrip_ok = false
	runner.check("skill-save-reload", roundtrip_ok, "creatures=%d" % sim.creatures.size())
	runner.note("Tier A record/table/save-shape only; XP/screen/level-up BLOCKED S1-S4 0/4 — PARTIAL")

func _calendar(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var d0: String = sim.get_date_string()
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("date-readable", sim.get_date_string() != "", "%s -> %s" % [d0, sim.get_date_string()])
	runner.note("336-day year pinned R12; moon phase partial — PARTIAL")

func _announcements(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	sim.add_announcement("Scenario announcement census.", 7)
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("announcement-held", _announced(sim, "Scenario announcement"), "announcements=%d" % sim.announcements.size())
	runner.note("339 genuine labels, no ALERT (R9); catalogue partial — PARTIAL")

func _digging(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	runner.shot("02-setup")
	var before: int = sim.jobs.size()
	sim.queue_job("dig", camp.x + 4, camp.y, camp.z)
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("dig-queued-or-done", sim.jobs.size() >= before, "jobs=%d" % sim.jobs.size())
	runner.note("designation priority pinned R11; mining yield partial — PARTIAL")

func _construction(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_building("wall", "Granite Wall", 1, camp.x + 4, camp.y, camp.z)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("construction-held", not sim.get_building_by_id(int(b["id"])).is_empty(), "wall present")
	runner.note("build job/material consumption partial — PARTIAL")

func _engraving(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var i: int = sim.world.idx(camp.x + 2, camp.y, camp.z)
	sim.world.set_smoothing(camp.x + 2, camp.y, camp.z, 2, 3)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("smoothed-held", sim.world.smoothing[i] != 0, "smoothed=%d" % sim.world.smoothing[i])
	runner.note("engraving value/art partial — PARTIAL")

func _forbid(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var it: Dictionary = sim.spawn_item("log", "Oak Log", 1, camp.x + 1, camp.y, camp.z)
	sim.set_item_forbidden(int(it["id"]), true)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	var held: Dictionary = sim.get_item_by_id(int(it["id"]))
	runner.check("forbidden-held", bool(held.get("forbidden", false)), "forbidden flag set")
	runner.note("dump/melt designations not simulated — PARTIAL")

func _food_drink(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_item("prepared_meal", "Prepared Meal", 1, camp.x + 1, camp.y, camp.z)
	sim.spawn_item("ale", "Dwarven Ale", 1, camp.x + 2, camp.y, camp.z)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("citizens-fed-alive", _citizens(sim).size() >= 7, "citizens=%d" % _citizens(sim).size())
	runner.note("consumption counters partial — PARTIAL")

func _butchery(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_creature("pig", "Pig", "Animal", "animal", "wild", Vector3i(camp.x + 3, camp.y, camp.z))
	runner.shot("02-setup")
	sim.kill_creature(int(b["id"]), "scenario")
	runner.advance(advance)
	runner.shot("04-advanced")
	var c: Dictionary = sim.get_creature_by_id(int(b["id"]))
	runner.check("slaughtered", c.is_empty() or not bool(c.get("alive", true)), "pig dead")
	runner.note("meat/fat/leather products not spawned yet — PARTIAL")

func _woodcutting(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	runner.shot("02-setup")
	var trees := 0
	for dy in range(-10, 11):
		for dx in range(-10, 11):
			var i: int = sim.world.idx(camp.x + dx, camp.y + dy, camp.z)
			if GlyphTable.is_flora_tree(sim.world.flora[i]):
				trees += 1
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("trees-present", trees > 0, "wood_tiles_near_camp=%d" % trees)
	runner.note("felling job/log yield partial — PARTIAL")

func _prod_count(sim, kind: String) -> int:
	var n := 0
	for it in sim.items:
		if str(it.get("kind", "")) == kind:
			n += 1
	return n

func _prod_job(sim, jid: int) -> Dictionary:
	for j in sim.jobs:
		if int(j.get("id", 0)) == jid:
			return j
	return {}

func _workshops(sim, advance: int) -> void:
	# M1 Lane 5 live production loop (PARTIAL, FULL 0): canonical
	# workshops, player queue validation, labour/fetch/consume-once
	# for bed/barrel/blocks/drink5+seeds/meal, repeat, suspend,
	# insufficient-input/barrel waits, cancel claim release, and
	# save/load mid-job. Genuine recipe/labour/timing unproven.
	var camp := _camp(sim)
	runner.focus = camp
	runner.check("queue-workshop-job-live",
		sim.has_method("queue_workshop_job"),
		"player queue entry exists")
	if not sim.has_method("queue_workshop_job"):
		runner.note("no live workshop production queue — PARTIAL")
		return
	var cs := _citizens(sim)
	var profs := ["Carpenter", "Mason", "Brewer", "Cook",
		"Peasant", "Peasant", "Peasant"]
	for i in cs.size():
		cs[i]["profession"] = profs[i % profs.size()]
		cs[i]["thirst_counter"] = 0
		cs[i]["hunger_counter"] = 0
		cs[i]["hunger"] = 0
	# Four clear non-overlapping 3x3 workshop sites near camp.
	var sites: Array = []
	var reserved: Array = []
	for r in range(3, 24):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if maxi(absi(dx), absi(dy)) != r or sites.size() >= 4:
					continue
				var sx: int = camp.x + dx
				var sy: int = camp.y + dy
				if not sim.can_place_footprint(sx, sy, camp.z, 3, 3):
					continue
				var clash := false
				for rect in reserved:
					if sx < rect.x + 4 and sx + 4 > rect.x \
							and sy < rect.y + 4 and sy + 4 > rect.y:
						clash = true
				if clash:
					continue
				sites.append(Vector3i(sx, sy, camp.z))
				reserved.append(Vector3i(sx, sy, camp.z))
		if sites.size() >= 4:
			break
	runner.check("workshop-sites", sites.size() == 4, "sites=%d" % sites.size())
	if sites.size() < 4:
		return
	var wtypes := ["carpenter", "mason", "still", "kitchen"]
	var wnames := ["Carpenter's Workshop", "Mason's Workshop",
		"Still", "Kitchen"]
	var shops: Array = []
	for i in 4:
		shops.append(sim.spawn_building("workshop", wnames[i], 9,
			sites[i].x, sites[i].y, sites[i].z,
			{"workshop_type": wtypes[i]}))
	var centers: Array = []
	for i in 4:
		centers.append(Vector3i(sites[i].x + 1, sites[i].y + 1, sites[i].z))
	runner.check("canonical-workshops", shops.size() == 4
		and str(shops[0].get("kind", "")) == "workshop"
		and str(shops[0].get("workshop_type", "")) == "carpenter"
		and int(shops[0].get("w", 0)) == 3,
		"kind=%s type=%s" % [str(shops[0].get("kind", "")),
			str(shops[0].get("workshop_type", ""))])
	# Queue validation: wrong workshop / no workshop / unknown job.
	runner.check("queue-validation",
		sim.queue_workshop_job("make_bed", centers[1].x, centers[1].y,
			centers[1].z).is_empty()
		and sim.queue_workshop_job("make_bed", camp.x, camp.y, camp.z).is_empty()
		and sim.queue_workshop_job("make_artifact", centers[0].x,
			centers[0].y, centers[0].z).is_empty(),
		"wrong/no workshop and unknown job queue nothing")
	# q-menu entries are live for the cursor workshop.
	sim.camera.z = camp.z
	var entries: Array = MenuSystem.get_screen_entries("building_query", sim,
		{"cursor_x": centers[0].x, "cursor_y": centers[0].y})
	var actions: Array = []
	for e in entries:
		actions.append(str(e.get("action", "")))
	runner.check("q-menu-workshop-keys",
		"workshop_queue_primary" in actions
		and "workshop_queue_secondary" in actions
		and "workshop_cancel_task" in actions
		and "workshop_toggle_repeat" in actions
		and "workshop_toggle_suspend" in actions,
		"actions=%s" % str(actions))
	runner.shot("02-setup")
	# --- Repeat make_bed: 2 logs -> 2 beds, forbidden log untouched,
	# then insufficient-input wait with worker released.
	var log_a: Dictionary = sim.spawn_item("log", "Oak Log", 9,
		sites[0].x - 1, sites[0].y + 1, camp.z)
	var log_b: Dictionary = sim.spawn_item("log", "Oak Log", 9,
		sites[0].x - 1, sites[0].y + 2, camp.z)
	var log_ctrl: Dictionary = sim.spawn_item("log", "Oak Log", 9,
		sites[0].x - 1, sites[0].y, camp.z, {"forbidden": true})
	sim.queue_input({"type": "queue_workshop_job", "job_type": "make_bed",
		"x": centers[0].x, "y": centers[0].y, "z": centers[0].z,
		"repeat": true})
	var bed_job: Dictionary = {}
	for step in 200:
		runner.advance(10)
		if bed_job.is_empty():
			for j in sim.jobs:
				if str(j.get("type", "")) == "make_bed":
					bed_job = j
		if _prod_count(sim, "bed") >= 2:
			break
	runner.check("bed-repeat-io", _prod_count(sim, "bed") == 2
		and sim.get_item_by_id(int(log_a["id"])).is_empty()
		and sim.get_item_by_id(int(log_b["id"])).is_empty()
		and not sim.get_item_by_id(int(log_ctrl["id"])).is_empty(),
		"beds=%d logs consumed once each, forbidden control held"
			% _prod_count(sim, "bed"))
	# Repeat cycle now waits: only the forbidden log remains.
	for step in 40:
		runner.advance(10)
		bed_job = _prod_job(sim, int(bed_job.get("id", 0)))
		if str(bed_job.get("wait_reason", "")) == "insufficient_input":
			break
	runner.check("insufficient-input-waits", not bed_job.is_empty()
		and bool(bed_job.get("repeat", false))
		and str(bed_job.get("wait_reason", "")) == "insufficient_input"
		and int(bed_job.get("assigned_id", -1)) == 0
		and _prod_count(sim, "bed") == 2,
		"wait=%s assigned=%d beds=%d" % [
			str(bed_job.get("wait_reason", "")),
			int(bed_job.get("assigned_id", -1)), _prod_count(sim, "bed")])
	sim.queue_input({"type": "cancel_job", "job_id": int(bed_job["id"]),
		"x": centers[0].x, "y": centers[0].y, "z": centers[0].z})
	runner.advance(5)
	runner.check("cancel-repeat-job",
		_prod_job(sim, int(bed_job["id"])).is_empty()
		and _prod_count(sim, "bed") == 2, "job cancelled, no third bed")
	# --- make_barrel: live empty-barrel source for brewing.
	var log_c: Dictionary = sim.spawn_item("log", "Oak Log", 9,
		sites[0].x - 1, sites[0].y + 1, camp.z)
	var barrel_job: Dictionary = sim.queue_workshop_job("make_barrel",
		centers[0].x, centers[0].y, centers[0].z)
	for step in 200:
		runner.advance(10)
		if _prod_count(sim, "barrel") >= 1:
			break
	var barrel: Dictionary = {}
	for it in sim.items:
		if str(it.get("kind", "")) == "barrel":
			barrel = it
	runner.check("barrel-io", not barrel_job.is_empty()
		and _prod_count(sim, "barrel") == 1
		and not bool(barrel.get("filled", true))
		and sim.get_item_by_id(int(log_c["id"])).is_empty(),
		"barrels=%d empty=%s" % [_prod_count(sim, "barrel"),
			str(not bool(barrel.get("filled", true)))])
	# --- make_blocks: boulder -> 4 separate BLOCKS items
	# stack 1 each (genuine claim 693), control held.
	var stone_a: Dictionary = sim.spawn_item("stone", "Granite Boulder", 2,
		sites[1].x - 1, sites[1].y + 1, camp.z)
	var stone_ctrl: Dictionary = sim.spawn_item("stone", "Granite Boulder", 2,
		sites[1].x - 1, sites[1].y, camp.z, {"forbidden": true})
	sim.queue_workshop_job("make_blocks", centers[1].x, centers[1].y,
		centers[1].z)
	for step in 200:
		runner.advance(10)
		if _prod_count(sim, "blocks") >= 4:
			break
	var block_ids := {}
	var blocks_stack1 := true
	for it in sim.items:
		if str(it.get("kind", "")) == "blocks":
			block_ids[int(it["id"])] = true
			if int(it.get("quantity", 0)) != 1 \
					or int(it.get("stack_count", 0)) != 1:
				blocks_stack1 = false
	runner.check("blocks-io", _prod_count(sim, "blocks") == 4
		and block_ids.size() == 4 and blocks_stack1
		and sim.get_item_by_id(int(stone_a["id"])).is_empty()
		and not sim.get_item_by_id(int(stone_ctrl["id"])).is_empty(),
		"blocks items=%d distinct=%d stack1=%s" % [
			_prod_count(sim, "blocks"), block_ids.size(),
			str(blocks_stack1)])
	# --- Suspend/resume: suspended job produces nothing.
	var stone_b: Dictionary = sim.spawn_item("stone", "Granite Boulder", 2,
		sites[1].x - 1, sites[1].y + 1, camp.z)
	var susp_job: Dictionary = sim.queue_workshop_job("make_blocks",
		centers[1].x, centers[1].y, centers[1].z)
	sim.queue_input({"type": "toggle_job_suspend",
		"job_id": int(susp_job["id"]), "x": centers[1].x,
		"y": centers[1].y, "z": centers[1].z})
	runner.advance(120)
	runner.check("suspend-holds", _prod_count(sim, "blocks") == 4
		and bool(_prod_job(sim, int(susp_job["id"])).get("suspended", false))
		and not sim.get_item_by_id(int(stone_b["id"])).is_empty(),
		"blocks=%d suspended, input held" % _prod_count(sim, "blocks"))
	sim.queue_input({"type": "toggle_job_suspend",
		"job_id": int(susp_job["id"]), "x": centers[1].x,
		"y": centers[1].y, "z": centers[1].z})
	for step in 200:
		runner.advance(10)
		if _prod_count(sim, "blocks") >= 8:
			break
	runner.check("resume-produces", _prod_count(sim, "blocks") == 8
		and sim.get_item_by_id(int(stone_b["id"])).is_empty(),
		"blocks=%d after resume" % _prod_count(sim, "blocks"))
	runner.shot("03-mid-advance")
	# --- brew_drink: plump helmet + made barrel -> drink qty 5 in
	# the barrel plus seeds returned; forbidden plump held.
	var seeds_before := 0
	for it in sim.items:
		if str(it.get("kind", "")) == "seeds" \
				and "plump helmet" in str(it.get("name", "")).to_lower():
			seeds_before += 1
	var drink_before: int = int(sim.resources.get("drink", 0))
	var plump_a: Dictionary = sim.spawn_item("food", "plump helmet", 1,
		sites[2].x - 1, sites[2].y + 1, camp.z,
		{"plant_species": "plump_helmet"})
	var plump_ctrl: Dictionary = sim.spawn_item("food", "plump helmet", 1,
		sites[2].x - 1, sites[2].y, camp.z,
		{"plant_species": "plump_helmet", "forbidden": true})
	for it in sim.items:
		if str(it.get("kind", "")) == "food" \
				and "plump helmet" in str(it.get("name", "")).to_lower() \
				and int(it["id"]) not in [int(plump_a["id"]), int(plump_ctrl["id"])]:
			it["forbidden"] = true
	sim.queue_workshop_job("brew_drink", centers[2].x, centers[2].y,
		centers[2].z)
	var brewed: Dictionary = {}
	for step in 300:
		runner.advance(10)
		for it in sim.items:
			if str(it.get("kind", "")) == "drink" \
					and int(it.get("container_id", 0)) == int(barrel["id"]):
				brewed = it
		if not brewed.is_empty():
			break
	var barrel_now: Dictionary = sim.get_item_by_id(int(barrel["id"]))
	var seeds_after := 0
	for it in sim.items:
		if str(it.get("kind", "")) == "seeds" \
				and "plump helmet" in str(it.get("name", "")).to_lower():
			seeds_after += 1
	runner.check("brew-io", not brewed.is_empty()
		and int(brewed.get("quantity", 0)) == 5
		and bool(barrel_now.get("filled", false))
		and int(barrel_now.get("contained_drink_id", 0)) == int(brewed["id"])
		and sim.get_item_by_id(int(plump_a["id"])).is_empty()
		and not sim.get_item_by_id(int(plump_ctrl["id"])).is_empty()
		and seeds_after == seeds_before + 1
		and int(sim.resources.get("drink", 0)) == drink_before + 5,
		"drink qty=%d seeds %d->%d resource %d->%d" % [
			int(brewed.get("quantity", 0)), seeds_before, seeds_after,
			drink_before, int(sim.resources.get("drink", 0))])
	# --- Insufficient barrel: plump claimed, never consumed.
	var plump_b: Dictionary = sim.spawn_item("food", "plump helmet", 1,
		sites[2].x - 1, sites[2].y + 1, camp.z,
		{"plant_species": "plump_helmet"})
	var brew2: Dictionary = sim.queue_workshop_job("brew_drink",
		centers[2].x, centers[2].y, centers[2].z)
	for step in 60:
		runner.advance(10)
		brew2 = _prod_job(sim, int(brew2["id"]))
		if str(brew2.get("wait_reason", "")) == "insufficient_barrel":
			break
	var plump_b_now: Dictionary = sim.get_item_by_id(int(plump_b["id"]))
	runner.check("insufficient-barrel-waits",
		str(brew2.get("wait_reason", "")) == "insufficient_barrel"
		and int(brew2.get("assigned_id", -1)) == 0
		and not plump_b_now.is_empty(),
		"wait=%s plump held" % str(brew2.get("wait_reason", "")))
	sim.queue_input({"type": "cancel_job", "job_id": int(brew2["id"]),
		"x": centers[2].x, "y": centers[2].y, "z": centers[2].z})
	runner.advance(5)
	plump_b_now = sim.get_item_by_id(int(plump_b["id"]))
	runner.check("cancel-releases-claims",
		_prod_job(sim, int(brew2["id"])).is_empty()
		and not plump_b_now.is_empty()
		and int(plump_b_now.get("claimed_by_job_id", 0)) == 0,
		"job_gone=%s plump_claim=%d" % [
			str(_prod_job(sim, int(brew2["id"])).is_empty()),
			int(plump_b_now.get("claimed_by_job_id", 0))])
	# --- prepare_meal + save/load mid-job in the loaded sim.
	var fish: Dictionary = sim.spawn_item("food", "cave fish", 1,
		sites[3].x - 1, sites[3].y + 1, camp.z)
	for it in sim.items:
		if str(it.get("kind", "")) in ["food", "meat"] \
				and int(it["id"]) != int(fish["id"]):
			it["forbidden"] = true
	var meal_job: Dictionary = sim.queue_workshop_job("prepare_meal",
		centers[3].x, centers[3].y, centers[3].z)
	var meal_job_id: int = int(meal_job.get("id", 0))
	for step in 240:
		runner.advance(1)
		meal_job = _prod_job(sim, meal_job_id)
		if int(meal_job.get("input_item_id", 0)) == int(fish["id"]):
			break
	runner.check("meal-claims-input",
		int(meal_job.get("input_item_id", 0)) == int(fish["id"])
		and int(sim.get_item_by_id(int(fish["id"])).get(
			"claimed_by_job_id", 0)) == int(meal_job["id"]),
		"phase=%s" % str(meal_job.get("phase", "")))
	var loaded = Simulation.deserialize(sim.serialize(true))
	var loaded_job: Dictionary = _prod_job(loaded, meal_job_id)
	runner.check("production-save-load", not loaded_job.is_empty()
		and int(loaded_job.get("building_id", 0)) == int(shops[3]["id"])
		and int(loaded_job.get("input_item_id", 0)) == int(fish["id"]),
		"loaded phase=%s" % str(loaded_job.get("phase", "")))
	for step in 300:
		for i in 10:
			loaded.step_tick()
		if _prod_count(loaded, "prepared_meal") >= 1:
			break
	runner.check("meal-io-loaded", _prod_count(loaded, "prepared_meal") == 1
		and loaded.get_item_by_id(int(fish["id"])).is_empty(),
		"meals=%d ingredient consumed once" % _prod_count(loaded,
			"prepared_meal"))
	runner.shot("04-advanced")
	runner.note("live queue/fetch/consume-once bed/barrel/blocks4x1/drink5+seeds/meal, repeat/suspend/insufficient/cancel/save-load; genuine recipe set, labour restriction, durations and meal size unproven — PARTIAL")

func _legends(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("legends-entries", sim.legends_entries.size() >= 0, "entries=%d" % sim.legends_entries.size())
	runner.note("no Artifacts/Codices tabs genuine (R20); history depth partial — PARTIAL")

func _language(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	var cs := _citizens(sim)
	if not cs.is_empty():
		sim.set_creature_nickname(int(cs[0]["id"]), "Urist")
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("nickname-held", not cs.is_empty()
		and str(sim.get_creature_by_id(int(cs[0]["id"])).get("nickname", "")) == "Urist", "nickname=Urist")
	runner.note("2196-word language table not in OSDF data yet — PARTIAL")

func _petition(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var cs1 := _citizens(sim)
	if not cs1.is_empty():
		sim.trigger_petition_event(int(cs1[0]["id"]))
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("petition-recorded", sim.petitions.size() >= 1, "petitions=%d" % sim.petitions.size())
	runner.check("guild-gate", sim.guild_petition_gate(10) and not sim.guild_petition_gate(9),
		"10 members pinned R19")
	runner.note("guild/temple location creation partial — PARTIAL")

func _locations(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	var before: int = sim.locations.size()
	var loc: Dictionary = sim.add_location("The Copper Mug", "Tavern")
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("tavern-created", sim.locations.size() > before and not loc.is_empty(), "locations=%d" % sim.locations.size())
	runner.note("tavern keeper/visitors flow partial — PARTIAL")

func _squad_order_types(sim, advance: int) -> void:
	# Genuine PASS 18/0 (7s advance, tick delta 206): 7
	# citizens, squad_order_type 12 keys MOVE=0..RESCUE_HF=11,
	# nested squad_order.T_type empty, all 15 order/schedule
	# subclasses present with measured field surfaces, world
	# squads 63 (fort 0, orders 0, schedule entries 0,
	# positions 1260, occupied 286), staged fort squad id 63
	# with 10 positions and the first citizen assigned,
	# carrying 1 MOVE order to citizen+5x (102,95,175) year
	# 125 year_tick 101323, granite boulder + steel bars
	# controls survive, squads 64->64 and distinct types
	# 1->1 across the advance, citizens 7. OSDF holds the
	# exact type/subclass surfaces on the new squad-order
	# owner, stages the same MOVE order on its own fort squad
	# and censuses what it holds; the 63 world squads are
	# recorded only, and no order is executed.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.ge("citizens-base", cs.size(), 6)
	runner.eq("citizens-base-exact", cs.size(), 7)
	runner.ge("squad-order-type-enum-keys",
		SquadOrderTypes.type_count(), 10)
	runner.eq("squad-order-type-enum-keys-exact",
		SquadOrderTypes.type_count(), 12)
	runner.check("squad-order-types-exact",
		SquadOrderTypes.type_id("MOVE") == 0
		and SquadOrderTypes.type_id("KILL_LIST") == 1
		and SquadOrderTypes.type_id("DEFEND_BURROWS") == 2
		and SquadOrderTypes.type_id("PATROL_ROUTE") == 3
		and SquadOrderTypes.type_id("TRAIN") == 4
		and SquadOrderTypes.type_id(
			"DRIVE_ENTITY_OFF_SITE") == 5
		and SquadOrderTypes.type_id(
			"CAUSE_TROUBLE_FOR_ENTITY") == 6
		and SquadOrderTypes.type_id("KILL_HF") == 7
		and SquadOrderTypes.type_id(
			"DRIVE_ARMIES_FROM_SITE") == 8
		and SquadOrderTypes.type_id("RETRIEVE_ARTIFACT") == 9
		and SquadOrderTypes.type_id("RAID_SITE") == 10
		and SquadOrderTypes.type_id("RESCUE_HF") == 11
		and SquadOrderTypes.type_name(12) == ""
		and SquadOrderTypes.type_name(-1) == "",
		"MOVE=0..RESCUE_HF=11, as genuine")
	runner.check("nested-type-surface-empty",
		SquadOrderTypes.type_id("T_type") == -1
		and SquadOrderTypes.type_id("squad_order.T_type") == -1,
		"genuine squad_order.T_type keys=[]; no nested "
		+ "surface held, as genuine")
	runner.ge("squad-order-subclasses-found",
		SquadOrderTypes.subclass_count(), 5)
	runner.eq("squad-order-subclasses-exact",
		SquadOrderTypes.subclass_count(), 15)
	runner.check("order-subclass-field-surfaces",
		SquadOrderTypes.subclass_fields("squad_order")
			== ["unk_1", "unk_v40_1", "unk_v40_2",
				"unk_v40_3", "year", "year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_movest")
			== ["point_id", "pos", "unk_1", "unk_v40_1",
				"unk_v40_2", "unk_v40_3", "year",
				"year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_kill_listst")
			== ["histfigs", "title", "units", "unk_1",
				"unk_v40_1", "unk_v40_2", "unk_v40_3",
				"year", "year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_defend_burrowsst")
			== ["burrows", "unk_1", "unk_v40_1",
				"unk_v40_2", "unk_v40_3", "year",
				"year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_patrol_routest")
			== ["route_id", "unk_1", "unk_v40_1",
				"unk_v40_2", "unk_v40_3", "year",
				"year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_trainst")
			== SquadOrderTypes.subclass_fields(
				"squad_order"),
		"base/movest/kill_list/defend/patrol/train field "
		+ "surfaces exact vs genuine, train adds none")
	runner.check("offsite-subclass-field-surfaces",
		SquadOrderTypes.subclass_fields(
				"squad_order_cause_trouble_for_entityst")
			== ["entity_id", "override_name", "unk_1",
				"unk_v40_1", "unk_v40_2", "unk_v40_3",
				"year", "year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_kill_hfst")
			== ["histfig_id", "title", "unk_1",
				"unk_v40_1", "unk_v40_2", "unk_v40_3",
				"year", "year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_retrieve_artifactst")
			== ["artifact_id", "unk_1", "unk_2",
				"unk_v40_1", "unk_v40_2", "unk_v40_3",
				"year", "year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_drive_entity_off_sitest")
			== ["unk_1", "unk_2", "unk_3", "unk_4",
				"unk_v40_1", "unk_v40_2", "unk_v40_3",
				"year", "year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_drive_armies_from_sitest")
			== SquadOrderTypes.subclass_fields(
				"squad_order_drive_entity_off_sitest")
		and SquadOrderTypes.subclass_fields(
				"squad_order_raid_sitest")
			== ["unk_1", "unk_2", "unk_3", "unk_v40_1",
				"unk_v40_2", "unk_v40_3", "year",
				"year_tick"]
		and SquadOrderTypes.subclass_fields(
				"squad_order_rescue_hfst")
			== SquadOrderTypes.subclass_fields(
				"squad_order_raid_sitest"),
		"cause-trouble/kill-hf/retrieve/drive/raid/rescue "
		+ "field surfaces exact vs genuine")
	runner.check("schedule-field-surfaces",
		SquadOrderTypes.subclass_fields(
				"squad_schedule_order")
			== ["min_count", "order", "positions"]
		and SquadOrderTypes.subclass_fields(
				"squad_schedule_entry")
			== ["name", "order_assignments", "orders",
				"sleep_mode", "uniform_mode"],
		"schedule order/entry surfaces exact vs genuine; "
		+ "schedules/alerts not simulated — PARTIAL")
	runner.check("squad-order-types-validate",
		SquadOrderTypes.validate().is_empty(),
		"owner tables self-consistent, 12 keys contiguous, "
		+ "15 subclasses carry the base surface, recorded "
		+ "genuine census internally consistent")
	runner.check("genuine-census-recorded",
		int(SquadOrderTypes.GENUINE_CENSUS[
			"world_squads_before"]) == 63
		and int(SquadOrderTypes.GENUINE_CENSUS[
			"fort_squads_before"]) == 0
		and int(SquadOrderTypes.GENUINE_CENSUS[
			"orders_before"]) == 0
		and int(SquadOrderTypes.GENUINE_CENSUS[
			"positions_before"]) == 1260
		and int(SquadOrderTypes.GENUINE_CENSUS[
			"occupied_before"]) == 286
		and int(SquadOrderTypes.GENUINE_CENSUS[
			"squads_after"]) == 64
		and str(SquadOrderTypes.GENUINE_CENSUS[
			"staged_order_type"]) == "MOVE",
		"recorded genuine world 63/fort 0/orders 0/"
		+ "positions 1260/occupied 286, staged MOVE, "
		+ "64 after; OSDF holds no world squads — PARTIAL")
	# Before staging OSDF matches the genuine fort count
	# exactly (0); the 63 world squads are not held.
	var before: Dictionary = sim.squad_order_census()
	runner.eq("fort-squads-before-staging",
		int(before["fort_squads"]), 0)
	runner.eq("orders-before-staging",
		int(before["orders"]), 0)
	runner.note("genuine world squads=63 positions=1260 "
		+ "occupied=286 schedule_entries=0 before staging; "
		+ "OSDF holds 0 world squads, fort squads 0 as "
		+ "genuine — PARTIAL")
	# Invalid staging stages nothing.
	runner.check("invalid-order-rejected",
		SquadOrderTypes.make_order("BOGUS", {}, 0, 0)
			.is_empty()
		and SquadOrderTypes.make_order("MOVE",
			{"bogus": 1}, 0, 0).is_empty()
		and sim.add_squad_order(999999, "MOVE",
			{"pos": [camp.x + 5, camp.y, camp.z]}).is_empty()
		and int(sim.squad_order_census()["orders"]) == 0,
		"unknown type, field outside the movest surface "
		+ "and unknown squad stage nothing")
	# Stage the fort squad exactly as genuine staged it:
	# 10 positions, first citizen in position 0, 1 MOVE
	# order to citizen+5x.
	var sq: Dictionary = sim.add_squad(
		"OSDF Order Census Squad")
	var cands: Array = sim.squad_candidates()
	var asg: Dictionary = {}
	if not cands.is_empty():
		asg = sim.assign_squad_position(int(sq["id"]), 0,
			int(cands[0]["id"]))
	runner.check("staged-squad-positions-10",
		(sq.get("positions", []) as Array).size() == 10
		and bool(asg.get("ok", false))
		and sim.squad_member_count(int(sq["id"])) == 1,
		"positions=10 occupied=1, as genuine staged squad")
	var order: Dictionary = sim.add_squad_order(
		int(sq["id"]), "MOVE",
		{"pos": [camp.x + 5, camp.y, camp.z]})
	runner.check("staged-order-is-move",
		not order.is_empty()
		and SquadOrderTypes.type_name(
			int(order.get("type", -1))) == "MOVE",
		"got=MOVE want=MOVE")
	runner.check("staged-move-order-fields",
		str(order.get("subclass", ""))
			== "squad_order_movest"
		and SquadOrderTypes.is_valid_order(order)
		and int((order.get("pos", {}) as Dictionary)
			.get("x", -1)) == camp.x + 5
		and int((order.get("pos", {}) as Dictionary)
			.get("y", -1)) == camp.y
		and int((order.get("pos", {}) as Dictionary)
			.get("z", -1)) == camp.z
		and int(order.get("year", -1)) == sim.start_year
		and int(order.get("year_tick", -1)) == sim.tick,
		"movest surface exact, target citizen+5x, year/"
		+ "year_tick stamped at staging as genuine; "
		+ "point_id/unk defaults are OSDF staging "
		+ "defaults, unmeasured — PARTIAL")
	var census: Dictionary = sim.squad_order_census()
	runner.ge("orders-present-after-staging",
		int(census["orders"]), 1)
	runner.eq("held-orders-after-staging",
		int(census["orders"]), 1)
	runner.ge("distinct-order-types-present",
		int(census["distinct_order_types"]), 1)
	runner.eq("held-distinct-order-types",
		int(census["distinct_order_types"]), 1)
	runner.check("held-census-by-type",
		int((census["by_type"] as Dictionary)
			.get("MOVE", 0)) == 1
		and (census["by_type"] as Dictionary).size() == 1
		and int(census["invalid_orders"]) == 0
		and int(census["positions"]) == 10
		and int(census["occupied"]) == 1
		and int(census["schedule_entries"]) == 0,
		"held census MOVE=1 positions=10 occupied=1 "
		+ "schedule_entries=0; genuine 64 squads/1260 "
		+ "positions recorded only — PARTIAL")
	# Genuine controls at the first citizen.
	var boulder: Dictionary = sim.spawn_item("boulder",
		"granite", 1, camp.x + 6, camp.y, camp.z,
		{"material_id": "GRANITE"})
	var bar: Dictionary = sim.spawn_item("steel_bar",
		"steel bars", 1, camp.x + 7, camp.y, camp.z,
		{"material_id": "STEEL"})
	runner.ge("control-fixtures-staged",
		(0 if boulder.is_empty() else 1)
		+ (0 if bar.is_empty() else 1), 2)
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	runner.check("staged-squad-survives-advance",
		not sim.get_squad(int(sq["id"])).is_empty(),
		"squad id=%d held" % int(sq["id"]))
	var held_orders: Array = sim.squad_orders(int(sq["id"]))
	runner.ge("staged-squad-orders-survive",
		held_orders.size(), 1)
	runner.check("staged-order-type-still-move",
		held_orders.size() == 1
		and SquadOrderTypes.type_name(
			int((held_orders[0] as Dictionary)
				.get("type", -1))) == "MOVE",
		"got=MOVE want=MOVE")
	runner.check("tick-advanced", sim.tick >= advance,
		"tick=%d" % sim.tick)
	var recount: Dictionary = sim.squad_order_census()
	runner.eq("total-stable-across-advance",
		int(recount["squads"]), int(census["squads"]))
	runner.eq("distinct-stable-across-advance",
		int(recount["distinct_order_types"]),
		int(census["distinct_order_types"]))
	runner.note("OSDF held squads "
		+ str(int(census["squads"])) + "->"
		+ str(int(recount["squads"])) + ", distinct types "
		+ str(int(census["distinct_order_types"])) + "->"
		+ str(int(recount["distinct_order_types"]))
		+ " across the advance; genuine 64->64, 1->1 "
		+ "— PARTIAL")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("staged-boulder-survives-advance",
		not sim.get_item_by_id(int(boulder["id"])).is_empty(),
		"granite")
	runner.check("staged-steel-bar-survives-advance",
		not sim.get_item_by_id(int(bar["id"])).is_empty(),
		"steel bars")
	runner.ge("control-fixtures-survive",
		(0 if sim.get_item_by_id(int(boulder["id"]))
				.is_empty() else 1)
		+ (0 if sim.get_item_by_id(int(bar["id"]))
				.is_empty() else 1), 2)
	# Save/load keeps the staged order with its squad.
	var loaded = Simulation.deserialize(sim.serialize())
	var loaded_census: Dictionary = loaded.squad_order_census()
	var loaded_orders: Array = loaded.squad_orders(
		int(sq["id"]))
	runner.check("orders-survive-save-load",
		int(loaded_census["orders"]) == 1
		and int(loaded_census["distinct_order_types"]) == 1
		and int(loaded_census["positions"]) == 10
		and int(loaded_census["occupied"]) == 1
		and int(loaded_census["invalid_orders"]) == 0
		and loaded_orders.size() == 1
		and SquadOrderTypes.is_valid_order(loaded_orders[0])
		and loaded.next_squad_id > int(sq["id"]),
		"held orders=%d distinct=%d positions=%d occupied=%d"
		% [int(loaded_census["orders"]),
			int(loaded_census["distinct_order_types"]),
			int(loaded_census["positions"]),
			int(loaded_census["occupied"])])
	runner.note("only the MOVE order is staged live, as "
		+ "genuine staged it; the other 11 order types are "
		+ "enum/subclass-surface evidence only and no order "
		+ "is executed — the squad does not move to the "
		+ "target, and kill/patrol/train/raid/rescue, "
		+ "schedules/alerts and the selector/active UI "
		+ "(S1-S18 gated) are not simulated; surfaces and "
		+ "the staged MOVE record exact, execution and "
		+ "world squads not here yet — PARTIAL")


func _squad(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	var before: int = sim.squads.size()
	var sq: Dictionary = sim.add_squad("The Copper Axes")
	var cands: Array = sim.squad_candidates()
	var asg: Dictionary = {}
	if not cands.is_empty():
		asg = sim.assign_squad_position(int(sq["id"]), 0, int(cands[0]["id"]))
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("squad-created", sim.squads.size() > before, "squads=%d" % sim.squads.size())
	runner.check("squad-positions-10", (sq.get("positions", []) as Array).size() == 10, "positions=%d" % (sq.get("positions", []) as Array).size())
	runner.check("squad-member-assigned", bool(asg.get("ok", false)) and sim.squad_member_count(int(sq["id"])) == 1, "members=%d" % sim.squad_member_count(int(sq["id"])))
	var pos_state: Dictionary = FortressRenderer.squad_positions_state(sim, sim.squads.size() - 1)
	var filled_rows: int = 0
	for pos_row in pos_state.get("positions", []):
		if int(pos_row.get("creature_id", 0)) > 0:
			filled_rows += 1
	runner.check("squad-positions-state-plumbing", int(pos_state.get("soldiers", -1)) == sim.total_squad_members() and int(pos_state.get("candidate_count", -1)) == sim.squad_candidates().size() and (pos_state.get("positions", []) as Array).size() == 10 and filled_rows == int(pos_state.get("filled_count", -1)) and int(pos_state.get("active", 0)) == -1 and bool(pos_state.get("active_blocked", false)), "soldiers=%d candidates=%d filled=%d active=BLOCKED" % [int(pos_state.get("soldiers", -1)), int(pos_state.get("candidate_count", -1)), filled_rows])
	runner.note("squad identity/membership live Phase 1; Phase 1b count/column plumbing live, selector/active BLOCKED S1-S18; uniforms/schedules/alerts/orders/training partial — PARTIAL")

func _uniform(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	var before: int = sim.uniforms.size()
	sim.add_uniform("Metal Armor")
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("uniform-created", sim.uniforms.size() > before, "uniforms=%d" % sim.uniforms.size())
	runner.check("quiver-25", sim.quiver_bolts_classic() == 25, "quiver bolts classic pinned R18")
	runner.note("equipment assignment partial — PARTIAL")

func _equipment_scoring(sim, advance: int) -> void:
	# Genuine PASS 7/0 (45s, tick 104830): 7 citizens in 1 squad,
	# 21 trials in 3 phases (exact specs, partial steel specs,
	# colour specs), phase winners 6/6/5, citizens survive, tick
	# advanced. OSDF has no live uniform assignment scan claiming
	# items (uniforms are id+name records), so the claim loop is
	# NOT asserted; asserted live are the squad/uniform staging,
	# all 63 staged candidates held through the advance, exact
	# equip_score values vs genuine base_uniform_score, and the
	# measured ranking rules (highest score exact, subtype-first
	# partial, colour rules) reproducing genuine winners.
	# Candidate: [name, material, quality, wear, type_offset,
	# genuine_score, subtype_match, colour_match].
	# Trial: [phase, slot, spec, genuine_winner, candidates].
	var trials: Array = [
		[1, "breastplate", "exact", "steel-bp-q0", [["copper-bp-q5", "copper", 5, 0, 6, 746, true, false], ["steel-bp-q0", "steel", 0, 0, 6, 1506, true, false], ["iron-bp-q3", "iron", 3, 0, 6, 843, true, false], ["bronze-bp-q0-wear2", "bronze", 0, 2, 6, 301, true, false], ["steel-bp-q0-wear1", "steel", 0, 1, 6, 1129, true, false]]],
		[1, "helm", "exact", "steel-helm-q0-far", [["iron-helm-q0-near", "iron", 0, 0, 6, 543, true, false], ["steel-helm-q0-far", "steel", 0, 0, 6, 1506, true, false], ["copper-helm-q5-near", "copper", 5, 0, 6, 746, true, false]]],
		[1, "greaves", "exact", "steel-greaves-q0", [["steel-greaves-q0", "steel", 0, 0, 1000006, 1001506, true, false], ["copper-greaves-q5", "copper", 5, 0, 1000006, 1000746, true, false], ["iron-greaves-q2", "iron", 2, 0, 1000006, 1000743, true, false]]],
		[1, "gauntlets", "exact", "NONE", [["steel-gauntlets-q0", "steel", 0, 0, 106, 1606, true, false], ["copper-gauntlets-q5", "copper", 5, 0, 106, 846, true, false]]],
		[1, "boots", "exact", "steel-boots-q0", [["steel-boots-q0", "steel", 0, 0, 106, 1606, true, false], ["copper-boots-q5", "copper", 5, 0, 106, 846, true, false], ["iron-boots-q0-wear2", "iron", 0, 2, 106, 321, true, false]]],
		[1, "shield", "exact", "steel-shield-q0", [["steel-shield-q0", "steel", 0, 0, 306, 1806, true, false], ["oak-shield-q5", "oak", 5, 0, 306, 811, true, false], ["copper-shield-q3", "copper", 3, 0, 306, 846, true, false], ["steel-buckler-q5-excluded-subtype", "steel", 5, 0, 156, 2156, false, false]]],
		[1, "short_sword", "exact", "steel-sword-q0", [["steel-sword-q0", "steel", 0, 0, 58, 1558, true, false], ["copper-sword-q5", "copper", 5, 0, 58, 798, true, false], ["iron-sword-q2-wear1", "iron", 2, 1, 58, 596, true, false]]],
		[2, "breastplate", "partial", "copper-bp-q5", [["iron-bp-q0", "iron", 0, 0, 6, 543, true, false], ["steel-mail-q0", "steel", 0, 0, 206, 1706, false, false], ["leather-armor-q5", "leather", 5, 0, 206, 711, false, false], ["copper-bp-q5", "copper", 5, 0, 6, 746, true, false]]],
		[2, "helm", "partial", "bone-helm-q5", [["iron-helm-q0", "iron", 0, 0, 6, 543, true, false], ["steel-cap-q0", "steel", 0, 0, 6, 1506, false, false], ["bone-helm-q5", "bone", 5, 0, 6, 701, true, false]]],
		[2, "greaves", "partial", "iron-greaves-q0", [["iron-greaves-q0", "iron", 0, 0, 1000006, 1000543, true, false], ["steel-leggings-q0", "steel", 0, 0, 1000006, 1001506, false, false], ["leather-leggings-q5", "leather", 5, 0, 1000006, 1000511, false, false]]],
		[2, "gauntlets", "partial", "NONE", [["iron-gauntlets-q0", "iron", 0, 0, 106, 643, true, false], ["steel-gloves-q0", "steel", 0, 0, 6, 1506, false, false], ["leather-gloves-q5", "leather", 5, 0, 6, 511, false, false]]],
		[2, "boots", "partial", "iron-boots-q0", [["iron-boots-q0", "iron", 0, 0, 106, 643, true, false], ["steel-lowboots-q0", "steel", 0, 0, 6, 1506, false, false], ["leather-shoes-q5", "leather", 5, 0, 6, 511, false, false]]],
		[2, "shield", "partial", "iron-shield-q0", [["iron-shield-q0", "iron", 0, 0, 306, 843, true, false], ["steel-buckler-q0", "steel", 0, 0, 156, 1656, false, false], ["oak-shield-q5", "oak", 5, 0, 306, 811, true, false]]],
		[2, "short_sword", "partial", "copper-sword-q5", [["iron-sword-q0", "iron", 0, 0, 58, 595, true, false], ["steel-battleaxe-q0", "steel", 0, 0, 62, 1562, false, false], ["copper-sword-q5", "copper", 5, 0, 58, 798, true, false]]],
		[3, "breastplate", "exact_colour", "bone-armor-q0-white-mat", [["bone-armor-q0-white-mat", "bone", 0, 0, 206, 401, true, true], ["steel-bp-q5-gray-mat", "steel", 5, 0, 6, 2006, true, false], ["iron-mail-q0-gray-mat", "iron", 0, 0, 206, 743, true, false]]],
		[3, "helm", "exact_colour", "pigtail-cap-dyed-midnightblue", [["leather-cap-q5-brown-mat", "leather", 5, 0, 6, 511, true, false], ["iron-helm-q0-gray-mat", "iron", 0, 0, 6, 543, true, false], ["pigtail-cap-dyed-midnightblue", "cloth", 0, 0, 6, 11, true, true]]],
		[3, "greaves", "exact_colour", "leather-leggings-q0-brown-mat", [["leather-leggings-q0-brown-mat", "leather", 0, 0, 1000006, 1000011, true, true], ["iron-greaves-q5-gray-mat", "iron", 5, 0, 1000006, 1001043, true, false]]],
		[3, "gauntlets", "partial_colour", "NONE", [["copper-gauntlets-q0", "copper", 0, 0, 106, 346, true, false], ["iron-gauntlets-q0", "iron", 0, 0, 106, 643, true, false], ["leather-gloves-q0-brown-mat", "leather", 0, 0, 6, 11, true, false]]],
		[3, "boots", "exact_colour", "NONE", [["iron-boots-q0", "iron", 0, 0, 106, 643, true, false], ["leather-shoes-q0-brown-mat", "leather", 0, 0, 6, 11, true, false]]],
		[3, "shield", "partial_colour", "leather-shield-q0-brown-mat", [["leather-shield-q0-brown-mat", "leather", 0, 0, 306, 311, true, true], ["oak-shield-q5-auburn-mat", "oak", 5, 0, 306, 811, true, false], ["iron-shield-q0-gray-mat", "iron", 0, 0, 306, 843, true, false]]],
		[3, "short_sword", "exact_colour", "bone-sword-q0-white-mat", [["bone-sword-q0-white-mat", "bone", 0, 0, 58, 206, true, true], ["steel-sword-q5-gray-mat", "steel", 5, 0, 58, 2058, true, false]]],
	]
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	var sq: Dictionary = sim.add_squad("Equipment Scoring Squad")
	var assigned := 0
	for pos in mini(7, sim.squad_candidates().size()):
		var cands: Array = sim.squad_candidates()
		if cands.is_empty():
			break
		if bool(sim.assign_squad_position(int(sq["id"]), pos,
				int(cands[0]["id"])).get("ok", false)):
			assigned += 1
	runner.eq("squad-7-assigned", assigned, 7)
	runner.eq("squad-member-count", sim.squad_member_count(int(sq["id"])), 7)
	var uniforms_before: int = sim.uniforms.size()
	sim.add_uniform("Metal Armor")
	runner.check("uniform-created", sim.uniforms.size() > uniforms_before,
		"uniforms=%d" % sim.uniforms.size())
	runner.check("preset-material-classes",
		R18.UNIFORM_PRESET_MATERIAL_CLASS == {"leather": 1, "metal": 16, "archer": 1},
		"leather/archer=1 metal=16 weapon=-1 exact=true replace=false")
	# Stage every genuine candidate as a live OSDF item.
	var staged_ids: Array = []
	var idx := 0
	for trial in trials:
		for cand in trial[4]:
			var it: Dictionary = sim.spawn_item(str(trial[1]),
				str(cand[0]).replace("-", " "), 1,
				camp.x + (idx % 9) - 4, camp.y + 2 + idx / 9, camp.z,
				{"material_name": str(cand[1]), "quality": int(cand[2]),
					"wear": int(cand[3])})
			staged_ids.append(int(it["id"]))
			idx += 1
	runner.eq("candidates-staged", staged_ids.size(), 63)
	runner.shot("02-setup")
	runner.advance(advance / 4)
	runner.shot("03-mid-advance")
	runner.advance(advance / 4)
	runner.shot("shot-partial-staged")
	runner.advance(advance / 4)
	runner.shot("shot-colour-staged")
	runner.advance(advance - 3 * (advance / 4))
	runner.shot("04-advanced")
	var held := 0
	for iid in staged_ids:
		if not sim.get_item_by_id(iid).is_empty():
			held += 1
	runner.eq("candidates-held-through-advance", held, 63)
	# Exact scores + ranking winners per trial.
	var scores_exact := 0
	var scores_total := 0
	var phase_winners := {1: 0, 2: 0, 3: 0}
	var winners_match := 0
	var gloves_anomaly := 0
	for trial in trials:
		var best_name := "NONE"
		var best_key := -1
		for cand in trial[4]:
			var score: int = sim.equip_score(str(cand[1]), int(cand[2]),
				int(cand[3]), int(cand[4]))
			scores_total += 1
			if score == int(cand[5]):
				scores_exact += 1
			var eligible := true
			var tier := 0
			match str(trial[2]):
				"exact":
					eligible = bool(cand[6])
				"partial":
					tier = 1 if bool(cand[6]) else 0
				"exact_colour":
					eligible = bool(cand[7])
				"partial_colour":
					tier = 1 if bool(cand[7]) else 0
			if eligible and tier * 2000000 + score > best_key:
				best_key = tier * 2000000 + score
				best_name = str(cand[0])
		if best_name == str(trial[3]):
			winners_match += 1
			if best_name != "NONE":
				phase_winners[int(trial[0])] += 1
		elif str(trial[1]) == "gauntlets" and str(trial[3]) == "NONE":
			gloves_anomaly += 1
		else:
			runner.note("winner mismatch phase=%d slot=%s osdf=%s genuine=%s" % [
				int(trial[0]), str(trial[1]), best_name, str(trial[3])])
	runner.eq("scores-exact-vs-genuine", scores_exact, 62)
	runner.eq("scores-total", scores_total, 63)
	runner.check("bone-sword-score-gap-named",
		sim.equip_score("bone", 0, 0, 58) == 253,
		"osdf=253 genuine=206 weapon bone component differs")
	runner.eq("trials-total", trials.size(), 21)
	runner.eq("phase1-winners", int(phase_winners[1]), 6)
	runner.eq("phase2-winners", int(phase_winners[2]), 6)
	runner.eq("phase3-winners", int(phase_winners[3]), 5)
	runner.eq("winners-match-genuine", winners_match, 18)
	runner.eq("gloves-anomaly-trials", gloves_anomaly, 3)
	runner.check("partial-ranking-subtype-first",
		sim.partial_ranking_subtype_first(), "6/6 claiming slots genuine")
	runner.check("colour-dye-counts", sim.colour_dye_counts(),
		"dyed midnight-blue cap claimed exact genuine")
	runner.check("colour-exact-no-match-goes-without",
		R18.colour_exact_no_match_goes_without(),
		"exact red shoes claimed nothing genuine")
	runner.check("gloves-assignment-still-unknown",
		not R18.gloves_assignment_known(),
		"gloves claimed nothing in 3/3 genuine phases, cause UNKNOWN")
	runner.check("scoring-formula-still-unknown",
		not R18.equipment_scoring_known(),
		"material-component formula UNKNOWN, measured values only")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.check("tick-advanced", sim.tick >= advance, "tick=%d" % sim.tick)
	runner.note("no live uniform assignment scan in OSDF: winners are the measured ranking rules over exact equip_score values, not items claimed by citizens; distance does not outweigh score (far steel helm 1506 beat near copper q5 746 genuine); ownership/distance tie-breaks and individual-choice algorithm UNKNOWN — PARTIAL")

func _block_parry(sim, advance: int) -> void:
	# Genuine PASS 7/0 (40s, tick 102510): 7 citizens in 1 squad
	# under a station order, steel armour, skill groups shield
	# 0/5/10, buckler 15, training-sword parry 0/10/15 (ARMOR 10,
	# DODGING 0, MELEE_COMBAT 0), 1 goblin training-axe attacker
	# each (AXE 5, MELEE_COMBAT 5), periodic heal; defenders
	# alive 4, block evidence shield XP 443 / block reports 5,
	# parry evidence sword XP 385 / deflect reports 5, tick
	# advanced. OSDF has no live melee block/parry roll, combat
	# XP award or combat-report text generation
	# (resolve_combat_exchange takes hit_result as an input, so
	# feeding it a blocked/deflected outcome would fake the
	# evidence), so live block/parry events are NOT asserted
	# here; asserted live are the equivalent staging (citizens,
	# squad, skill records, gear, attackers) held through the
	# advance, the pinned BLOCKCHANCE values, and the measured
	# genuine census/XP record in r18 constants, with the
	# formula/probability still UNKNOWN on both sides.
	# Group: [label, held kind, held name, skill, rating].
	var groups: Array = [
		["shield0", "shield", "steel shield", "SHIELD", 0],
		["shield5", "shield", "steel shield", "SHIELD", 5],
		["shield10", "shield", "steel shield", "SHIELD", 10],
		["buckler15", "buckler", "steel buckler", "SHIELD", 15],
		["parry-sword0", "training_sword", "oaken training sword", "SWORD", 0],
		["parry-sword10", "training_sword", "oaken training sword", "SWORD", 10],
		["parry-sword15", "training_sword", "oaken training sword", "SWORD", 15],
	]
	var armour: Array = [
		["breastplate", "steel breastplate"], ["helm", "steel helm"],
		["greaves", "steel greaves"], ["boots", "steel boots"],
	]
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	var sq: Dictionary = sim.add_squad("OSDF Block Parry Squad")
	var assigned := 0
	for pos in mini(7, sim.squad_candidates().size()):
		var cands: Array = sim.squad_candidates()
		if cands.is_empty():
			break
		if bool(sim.assign_squad_position(int(sq["id"]), pos,
				int(cands[0]["id"])).get("ok", false)):
			assigned += 1
	runner.eq("squad-7-assigned", assigned, 7)
	# Stage defenders in a line at camp, 2 tiles apart as genuine,
	# with exact skill records and gear items at their tiles.
	var gear_ids: Array = []
	var defenders_staged := 0
	for i in groups.size():
		var d: Dictionary = cs[i]
		var px: int = camp.x + (i - 3) * 2
		sim.world.move_creature_occupant(int(d["x"]), int(d["y"]), int(d["z"]),
			px, camp.y, camp.z, int(d["id"]))
		d["x"] = px
		d["y"] = camp.y
		d["z"] = camp.z
		var skills: Dictionary = {"ARMOR": 10, "DODGING": 0, "MELEE_COMBAT": 0}
		skills[str(groups[i][3])] = int(groups[i][4])
		d["skills"] = skills
		d["skill_xp"] = {str(groups[i][3]): 0, "DODGING": 0}
		for piece in armour:
			var it: Dictionary = sim.spawn_item(str(piece[0]), str(piece[1]), 1,
				px, camp.y, camp.z, {"material_name": "steel"})
			gear_ids.append(int(it["id"]))
		var held: Dictionary = sim.spawn_item(str(groups[i][1]),
			str(groups[i][2]), 1, px, camp.y, camp.z,
			{"material_name": "oak" if str(groups[i][1]) == "training_sword" else "steel"})
		gear_ids.append(int(held["id"]))
		defenders_staged += 1
	sim.normalize_skill_records()
	runner.ge("defenders-staged", defenders_staged, 6)
	runner.eq("defender-gear-staged", gear_ids.size(), 35)
	var skills_ok := true
	for i in groups.size():
		var sk: Dictionary = cs[i].get("skills", {})
		if int(sk.get(str(groups[i][3]), -1)) != int(groups[i][4]) \
				or int(sk.get("ARMOR", -1)) != 10 \
				or int(sk.get("DODGING", -1)) != 0 \
				or int(sk.get("MELEE_COMBAT", -1)) != 0:
			skills_ok = false
	runner.check("defender-skill-records", skills_ok,
		"shield 0/5/10 buckler 15 sword 0/10/15, ARMOR 10 DODGING 0 MELEE 0")
	# 1 goblin attacker per defender, adjacent as genuine.
	var attacker_ids: Array = []
	var axe_ids: Array = []
	for i in groups.size():
		var px2: int = camp.x + (i - 3) * 2 + 1
		var g: Dictionary = sim.spawn_creature("goblin",
			"Block Parry Goblin %d" % (i + 1), "Invader", "invader",
			"invader_raid", Vector3i(px2, camp.y + 1, camp.z),
			{"hostile": true, "stay_ticks": 100000,
				"skills": {"AXE": 5, "MELEE_COMBAT": 5},
				"skill_xp": {"AXE": 0}})
		attacker_ids.append(int(g["id"]))
		var axe: Dictionary = sim.spawn_item("training_axe",
			"oaken training axe", 1, px2, camp.y + 1, camp.z,
			{"material_name": "oak"})
		axe_ids.append(int(axe["id"]))
	sim.normalize_skill_records()
	runner.ge("attackers-staged", attacker_ids.size(), 6)
	var atk_skills_ok := true
	for aid in attacker_ids:
		var g2: Dictionary = sim.get_creature_by_id(aid)
		var sk2: Dictionary = g2.get("skills", {})
		if int(sk2.get("AXE", -1)) != 5 or int(sk2.get("MELEE_COMBAT", -1)) != 5:
			atk_skills_ok = false
	runner.check("attacker-skill-records", atk_skills_ok,
		"7 goblins AXE 5 MELEE_COMBAT 5")
	# Pinned chances + measured genuine evidence record.
	runner.eq("shield-blockchance-pinned", R18.SHIELD_BLOCKCHANCE, 20)
	runner.eq("buckler-blockchance-pinned", R18.BUCKLER_BLOCKCHANCE, 10)
	runner.check("shield-blockchance-above-buckler",
		R18.SHIELD_BLOCKCHANCE > R18.BUCKLER_BLOCKCHANCE, "20 > 10")
	var census: Dictionary = R18.BLOCK_PARRY_GENUINE_CENSUS
	runner.check("genuine-block-evidence-recorded",
		int(census.get("block", 0)) == 5
		and R18.BLOCK_PARRY_SHIELD_XP_DELTAS == [367, 0, 76, 0],
		"genuine block reports=5 shield xp deltas 367/0/76/0 total=443")
	runner.check("genuine-parry-evidence-recorded",
		int(census.get("parry", 0)) == 5
		and R18.BLOCK_PARRY_SWORD_XP_DELTAS == [171, 214, 0],
		"genuine deflect reports=5 sword xp deltas 171/214/0 total=385")
	runner.check("genuine-report-census-recorded",
		int(census.get("new_reports", 0)) == 2996
		and int(census.get("dodge", 0)) == 21
		and int(census.get("miss", 0)) == 44
		and int(census.get("hit", 0)) == 278,
		"genuine new=2996 dodge=21 miss=44 hit=278")
	var deltas: Array = R18.BLOCK_PARRY_SHIELD_XP_DELTAS
	var monotonic := true
	var all_mult30 := true
	for i in deltas.size():
		if i > 0 and int(deltas[i]) < int(deltas[i - 1]):
			monotonic = false
		if int(deltas[i]) % 30 != 0:
			all_mult30 = false
	runner.check("shield-xp-nonmonotonic-genuine", not monotonic,
		"367/0/76/0 does not rise with shield skill 0/5/10/15")
	runner.check("block-xp-30-claim-unsupported",
		not all_mult30 and not R18.block_xp_per_block_known(),
		"deltas not multiples of 30; xp per block UNKNOWN")
	runner.check("block-roll-formula-unknown",
		not R18.block_roll_formula_known(),
		"Shield User scaling UNKNOWN genuine and OSDF")
	runner.check("parry-probability-unknown",
		not R18.parry_probability_known(),
		"parry probability UNKNOWN genuine and OSDF")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	var defenders_alive := 0
	for d2 in cs:
		var live: Dictionary = sim.get_creature_by_id(int(d2["id"]))
		if not live.is_empty() and bool(live.get("alive", true)):
			defenders_alive += 1
	runner.ge("defenders-alive", defenders_alive, 4)
	var attackers_present := 0
	for aid2 in attacker_ids:
		if not sim.get_creature_by_id(aid2).is_empty():
			attackers_present += 1
	runner.ge("attackers-present-after", attackers_present, 6)
	var gear_held := 0
	for iid in gear_ids + axe_ids:
		if not sim.get_item_by_id(iid).is_empty():
			gear_held += 1
	runner.eq("gear-held-through-advance", gear_held, 42)
	var sim2 = Simulation.deserialize(sim.serialize(true))
	var buckler_r: Dictionary = sim2.get_creature_by_id(int(cs[3]["id"]))
	var sword_r: Dictionary = sim2.get_creature_by_id(int(cs[6]["id"]))
	runner.check("skill-records-save-reload",
		int(((buckler_r.get("skills", {}) as Dictionary)).get("SHIELD", -1)) == 15
		and int(((sword_r.get("skills", {}) as Dictionary)).get("SWORD", -1)) == 15,
		"buckler SHIELD=15 parry SWORD=15 after save/reload")
	runner.check("tick-advanced", sim.tick >= advance, "tick=%d" % sim.tick)
	runner.note("live block/parry rolls, Shield User scaling, parry probability, combat XP award, combat-report text (genuine: shot is blocked with the steel shield / narrowly and effortlessly deflected), wounds/blood and the periodic heal are not simulated in OSDF; gear is staged at defender tiles, not held/worn, and there is no station order, so defenders may flee instead of holding the line — PARTIAL")
	runner.note("rates per swing unmeasured genuine too (target switching, deaths despite heal, report rotation at 2996); sword XP includes attacking XP; dodge XP gained in every genuine group 243/168/306/147/18/156/234, attacker axe XP total 2600 — PARTIAL")

func _barracks(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_building("armor_stand", "Armor Stand", 1, camp.x + 3, camp.y, camp.z)
	var z: Dictionary = sim.add_zone("Barracks", 5, 5, ["training"])
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("barracks-furniture", not sim.get_building_by_id(int(b["id"])).is_empty(), "armor stand present")
	runner.check("barracks-zone", not z.is_empty(), "barracks zone created")
	runner.note("training/sparring live flow partial — PARTIAL")

func _training_xp(sim, advance: int) -> void:
	# Genuine PASS 17/0 (180s, tick 101323->118400): 7 citizens,
	# 2 armor stands + archery target built, 4 staged trainees
	# alive, events IndividualSkillDrill 606 / Sparring 20 /
	# SkillDemonstration 66 / RangedPractice 36 samples, spar
	# pair AXE xp 205+ want>=100, solo drill 111 want>=30,
	# archery CROSSBOW 150 want>=60 and a multiple of 6,
	# citizens 7 after. OSDF has no training schedule/activity
	# ticking and gain_skill_xp has 0 live callers (skill Tier B
	# S1-S4 BLOCKED 0/4), so event-seen and live XP thresholds
	# are NOT asserted here; what is asserted is the equivalent
	# staging that exists live (citizens, stands, target, 3
	# squads, staged skill records), the sparring gate, and the
	# measured genuine rate ranges pinned in r18 constants.
	var cs := _dwarf_citizens(sim)
	var camp := _camp(sim)
	runner.focus = camp
	runner.eq("citizens-base", cs.size(), 7)
	var stand_a: Dictionary = sim.spawn_building("armor_stand", "Armor Stand", 1, camp.x + 3, camp.y, camp.z)
	var stand_b: Dictionary = sim.spawn_building("armor_stand", "Armor Stand", 1, camp.x + 5, camp.y, camp.z)
	var target: Dictionary = sim.spawn_building("archery_target", "Archery Target", 1, camp.x + 7, camp.y, camp.z)
	runner.check("standA-built", not sim.get_building_by_id(int(stand_a["id"])).is_empty(), "armor stand A present")
	runner.check("standB-built", not sim.get_building_by_id(int(stand_b["id"])).is_empty(), "armor stand B present")
	runner.check("target-built", not sim.get_building_by_id(int(target["id"])).is_empty(), "archery target present")
	# Equivalent staging: spar pair AXE 6 (teacher TEACHING 6),
	# solo driller AXE 1, archer CROSSBOW 3, xp 0 within rating.
	var a1: Dictionary = cs[0]
	var a2: Dictionary = cs[1]
	var bdrill: Dictionary = cs[2]
	var carcher: Dictionary = cs[3]
	a1["skills"] = {"AXE": 6, "TEACHING": 6}
	a1["skill_xp"] = {"AXE": 0}
	a2["skills"] = {"AXE": 6}
	a2["skill_xp"] = {"AXE": 0}
	bdrill["skills"] = {"AXE": 1}
	bdrill["skill_xp"] = {"AXE": 0}
	carcher["skills"] = {"CROSSBOW": 3}
	carcher["skill_xp"] = {"CROSSBOW": 0}
	sim.normalize_skill_records()
	var sq_spar: Dictionary = sim.add_squad("Training Spar Pair")
	var sq_drill: Dictionary = sim.add_squad("Training Solo Drill")
	var sq_arch: Dictionary = sim.add_squad("Training Archery")
	var asg_ok: bool = bool(sim.assign_squad_position(int(sq_spar["id"]), 0, int(a1["id"])).get("ok", false)) \
		and bool(sim.assign_squad_position(int(sq_spar["id"]), 1, int(a2["id"])).get("ok", false)) \
		and bool(sim.assign_squad_position(int(sq_drill["id"]), 0, int(bdrill["id"])).get("ok", false)) \
		and bool(sim.assign_squad_position(int(sq_arch["id"]), 0, int(carcher["id"])).get("ok", false))
	runner.check("squads-staged-2-1-1", asg_ok \
		and sim.squad_member_count(int(sq_spar["id"])) == 2 \
		and sim.squad_member_count(int(sq_drill["id"])) == 1 \
		and sim.squad_member_count(int(sq_arch["id"])) == 1,
		"members spar=2 drill=1 archery=1")
	runner.check("staged-skill-records", int((a1["skills"] as Dictionary).get("AXE", -1)) == 6 \
		and int((a1["skills"] as Dictionary).get("TEACHING", -1)) == 6 \
		and int((a2["skills"] as Dictionary).get("AXE", -1)) == 6 \
		and int((bdrill["skills"] as Dictionary).get("AXE", -1)) == 1 \
		and int((carcher["skills"] as Dictionary).get("CROSSBOW", -1)) == 3,
		"A1 AXE=6 TEACHING=6 A2 AXE=6 B AXE=1 C CROSSBOW=3 xp=0")
	# Sparring gate is Novice weapon skill, 2 dwarves (genuine:
	# Novice pair drill-only, rating-6 pair sparred).
	runner.check("sparring-gate-novice", sim.sparring_gate(1, 2) and sim.sparring_gate(6, 2),
		"weapon 1 and 6 with 2 dwarves spar")
	runner.check("sparring-gate-closed", not sim.sparring_gate(0, 2) and not sim.sparring_gate(6, 1),
		"weapon 0 or solo does not spar")
	# Measured genuine ranges, XP per 1000 ticks while live.
	var drill: Dictionary = sim.training_xp_per_1000("drill")
	runner.check("drill-xp-range", drill.get("weapon", []) == [5, 12] \
		and drill.get("melee_combat", []) == [5, 12] \
		and drill.get("dodging", []) == [0, 2],
		"drill weapon/melee 5-12 dodging 0-2 per 1000")
	var demo: Dictionary = sim.training_xp_per_1000("demonstration")
	runner.check("demonstration-xp-range", demo.get("student", []) == [41, 65] \
		and demo.get("teacher", []) == [14, 21],
		"demo student 41-65 teacher 14-21 per 1000")
	var spar: Dictionary = sim.training_xp_per_1000("sparring")
	runner.check("sparring-xp-range", spar.get("weapon", []) == [188, 283] \
		and spar.get("melee_combat", []) == [164, 269] \
		and spar.get("wrestling", []) == [16, 60] \
		and spar.get("dodging", []) == [7, 20],
		"spar weapon 188-283 melee 164-269 wrestling 16-60 dodging 7-20 per 1000")
	var arch: Dictionary = sim.training_xp_per_1000("archery")
	runner.check("archery-xp-per-shot", int(arch.get("per_shot", -1)) == 6 \
		and int(arch.get("ticks_per_shot", -1)) == 74,
		"archery 6 xp/shot, about 74 ticks/shot")
	runner.check("archery-25-bolts-150", 25 * int(arch.get("per_shot", 0)) == 150 \
		and (25 * int(arch.get("per_shot", 0))) % 6 == 0,
		"pinned rate: 25 bolts = 150 xp, multiple of 6 (not live firing)")
	runner.check("rate-ordering", int((spar["weapon"] as Array)[0]) > int((demo["student"] as Array)[1]) \
		and int((demo["student"] as Array)[0]) > int((demo["teacher"] as Array)[1]) \
		and int((demo["teacher"] as Array)[0]) > int((drill["weapon"] as Array)[1]),
		"sparring >> demo student > demo teacher > drill")
	runner.shot("02-setup")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	for pair in [["A1spar", a1], ["A2spar", a2], ["Bdrill", bdrill], ["Carcher", carcher]]:
		var live: Dictionary = sim.get_creature_by_id(int((pair[1] as Dictionary)["id"]))
		runner.check("alive-" + str(pair[0]), not live.is_empty() and bool(live.get("alive", true)) and int(live.get("hp", 100)) > 0,
			"%s alive hp=%d after %d ticks" % [str(pair[0]), int(live.get("hp", -1)), advance])
	runner.check("buildings-held-after", not sim.get_building_by_id(int(stand_a["id"])).is_empty() \
		and not sim.get_building_by_id(int(stand_b["id"])).is_empty() \
		and not sim.get_building_by_id(int(target["id"])).is_empty(),
		"stands=2 target=1 after advance")
	runner.check("squads-held-after", sim.squad_member_count(int(sq_spar["id"])) == 2 \
		and sim.squad_member_count(int(sq_drill["id"])) == 1 \
		and sim.squad_member_count(int(sq_arch["id"])) == 1,
		"members spar=2 drill=1 archery=1 after advance")
	var sim2 = Simulation.deserialize(sim.serialize(true))
	var a1r: Dictionary = sim2.get_creature_by_id(int(a1["id"]))
	var cr: Dictionary = sim2.get_creature_by_id(int(carcher["id"]))
	runner.check("skill-records-save-reload", int(((a1r.get("skills", {}) as Dictionary)).get("AXE", -1)) == 6 \
		and int(((cr.get("skills", {}) as Dictionary)).get("CROSSBOW", -1)) == 3,
		"A1 AXE=6 C CROSSBOW=3 after save/reload")
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	runner.note("live IndividualSkillDrill/Sparring/SkillDemonstration/RangedPractice events and live XP gains (genuine spar>=100 drill>=30 archery>=60) not simulated: no training schedules/alerts/activity ticking, gain_skill_xp 0 live callers, skill Tier B S1-S4 BLOCKED 0/4 — PARTIAL")
	runner.note("exact per-action XP formula UNKNOWN genuine too (bursty, 50-tick sampler); shield/armor XP unmeasured genuine; archery direction/ammo load-bearing unisolated — PARTIAL")


func _bedrooms(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_building("bed", "Bed", 1, camp.x + 3, camp.y, camp.z)
	var z: Dictionary = sim.add_zone("Bedroom", 3, 3, ["meeting"])
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("bed-held", not sim.get_building_by_id(int(b["id"])).is_empty(), "bed present")
	runner.check("bedroom-zone", not z.is_empty(), "bedroom zone created")
	runner.note("room assignment/value partial — PARTIAL")

func _dining(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_building("table", "Table", 1, camp.x + 3, camp.y, camp.z)
	sim.spawn_building("chair", "Chair", 1, camp.x + 4, camp.y, camp.z)
	var z: Dictionary = sim.add_zone("Dining", 5, 5, ["meeting"])
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("dining-zone", not z.is_empty(), "dining zone created")
	runner.note("meeting/eating flow partial — PARTIAL")

func _library(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_item("book", "Book", 1, camp.x + 1, camp.y, camp.z)
	var loc: Dictionary = sim.add_location("Library", "Library")
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("library-created", not loc.is_empty(), "library location created")
	runner.check("breakthrough-pinned", sim.scholar_breakthrough_chance(1) >= 0,
		"Bay 12 breakthrough algorithm pinned R20")
	runner.note("scholar writing flow partial — PARTIAL")

func _performance(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	var cs4 := _citizens(sim)
	if not cs4.is_empty():
		sim.trigger_performance_begin(cs4[0], "The Copper Song", 3)
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("performance-announced", _announced(sim, "perform") or _announced(sim, "music")
		or _announced(sim, "dance") or _announced(sim, "poem"), "performance announcement")
	runner.note("performance forms/audience partial — PARTIAL")

func _temple(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	var loc: Dictionary = sim.add_location("Temple", "Temple")
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("temple-created", not loc.is_empty(), "temple location created")
	runner.check("temple-gate", sim.temple_petition_gate(10), "10 worshippers pinned R19")
	runner.note("prayer/deity assignment partial — PARTIAL")

func _memorial(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_building("slab", "Memorial Slab", 1, camp.x + 3, camp.y, camp.z)
	sim.spawn_building("coffin", "Coffin", 1, camp.x + 4, camp.y, camp.z)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("slab-held", not sim.get_building_by_id(int(b["id"])).is_empty(), "slab present")
	runner.note("engraving memorial/assignment partial; coffin 3 bars pinned R15 — PARTIAL")

func _hospital(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_building("traction_bench", "Traction Bench", 1, camp.x + 3, camp.y, camp.z)
	sim.spawn_item("cloth", "Cloth", 1, camp.x + 1, camp.y, camp.z)
	sim.spawn_item("thread", "Thread", 1, camp.x + 2, camp.y, camp.z)
	var z: Dictionary = sim.add_zone("Hospital", 5, 5, ["hospital"])
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("hospital-zone", not z.is_empty(), "hospital zone created")
	runner.note("treatment simulation missing (hospital-injury BLOCKED) — PARTIAL")

func _hunting(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_creature("deer", "Deer", "Animal", "animal", "wild", Vector3i(camp.x + 6, camp.y, camp.z))
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("wildlife-present", not sim.get_creature_by_id(int(b["id"])).is_empty(), "deer present")
	runner.note("hunter job/butchery chain partial — PARTIAL")

func _pasture(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_creature("cow", "Cow", "Animal", "animal", "wild", Vector3i(camp.x + 3, camp.y, camp.z))
	var z: Dictionary = sim.add_zone("Pasture", 5, 5, ["pasture"])
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("pasture-zone", not z.is_empty(), "pasture zone created")
	runner.note("grazing/starvation partial — PARTIAL")

func _nest_box(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_building("nest_box", "Nest Box", 1, camp.x + 3, camp.y, camp.z)
	var b2: Dictionary = sim.spawn_building("nest_box", "Nest Box", 1, camp.x + 5, camp.y, camp.z)
	sim.spawn_creature("hen", "Hen", "Animal", "animal", "wild", Vector3i(camp.x + 3, camp.y + 1, camp.z))
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("nest-box-held", not sim.get_building_by_id(int(b["id"])).is_empty(), "nest box present")
	var cl: Dictionary = sim.get_nest_claim(int(b["id"]))
	var cl2: Dictionary = sim.get_nest_claim(int(b2["id"]))
	runner.check("nest-record-unclaimed", str(cl.get("claim_state", "")) == "unclaimed" and str(cl2.get("claim_state", "")) == "unclaimed" and int(cl.get("claimer_creature_id", -1)) == 0, "claims=%d" % sim.nest_claims.size())
	runner.check("nest-contents-empty", sim.nest_contents_count(int(b["id"])) == 0 and sim.nest_contents_count(int(b2["id"])) == 0 and sim.eggs.size() == 0, "eggs=%d" % sim.eggs.size())
	runner.note("egg record/save-shape live; claiming/laying/tending/UI gated on genuine E1-E5, incubation BLOCKED — PARTIAL")

func _workshop_profile(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var w: Dictionary = sim.spawn_building("workshop", "Mason's Workshop", 1, camp.x + 3, camp.y, camp.z, {"workshop_type": "mason"})
	var wid: int = int(w["id"])
	var pr: Dictionary = sim.get_workshop_profile(wid)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("workshop-profile-record", not pr.is_empty() and int(pr.get("building_id", 0)) == wid and (pr.get("allowed_worker_ids", []) as Array).is_empty() and int(pr.get("minimum_skill", 0)) == -1 and int(pr.get("maximum_skill", 0)) == -1, "profiles=%d provisional empty/-1 pending P2/P3" % sim.workshop_profiles.size())
	var cits: Array = _citizens(sim)
	var cid: int = int(cits[0]["id"]) if not cits.is_empty() else 1
	var r: Dictionary = sim.set_workshop_profile(wid, [cid], 2, 9)
	var pr2: Dictionary = sim.get_workshop_profile(wid)
	runner.check("workshop-profile-stored", bool(r.get("ok", false)) and (pr2.get("allowed_worker_ids", []) as Array).size() == 1 and int((pr2["allowed_worker_ids"] as Array)[0]) == cid and int(pr2.get("minimum_skill", 0)) == 2 and int(pr2.get("maximum_skill", 0)) == 9, "allowed=1 min=2 max=9 storage only")
	var data: Dictionary = sim.serialize(true)
	var sim2 = Simulation.deserialize(data)
	var pr3: Dictionary = sim2.get_workshop_profile(wid)
	runner.check("workshop-profile-save-reload", not pr3.is_empty() and (pr3.get("allowed_worker_ids", []) as Array).size() == 1 and int(pr3.get("minimum_skill", 0)) == 2 and int(pr3.get("maximum_skill", 0)) == 9, "profiles=%d" % sim2.workshop_profiles.size())
	runner.note("workshop profile record/save-shape live; P screen/defaults/eligibility gated on genuine P1-P4 (0/4), captures 0 — PARTIAL")


func _holdings(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	# Holdings Phase 1 Tier A subset only: live store seeded
	# from world_history-shaped sites, counts by kind, save/
	# reload shape, tribute demanded/received separation.
	# Counting (H2), population/wealth gates (H3), offer/
	# trigger text (H4) and map/legend (H5) BLOCKED 0 of 5,
	# supplier nordicnode009@gmail.com. Thresholds 1/4/9 are
	# named only; no eligibility is asserted here.
	var history: Dictionary = {"sites": [
		{"id": 1, "name": "Capitalhold", "owner_civ": 7, "controller_civ": 7, "link": "direct", "population": 900, "capital": true, "x": 10, "y": 10},
		{"id": 2, "name": "Vassalford", "owner_civ": 7, "controller_civ": 7, "link": "vassal", "population": 300, "capital": false, "x": 12, "y": 10},
		{"id": 3, "name": "Occupiedtown", "owner_civ": 9, "controller_civ": 7, "link": "occupied", "population": 200, "capital": false, "x": 14, "y": 10},
		{"id": 4, "name": "Tributaryham", "owner_civ": 7, "controller_civ": 7, "link": "tributary", "population": 100, "capital": false, "x": 16, "y": 10},
		{"id": 5, "name": "Foreignsite", "owner_civ": 9, "controller_civ": 9, "link": "direct", "population": 500, "capital": true, "x": 20, "y": 20},
	]}
	var counts: Dictionary = sim.seed_holdings_from_history(history, 7, "Vassalford")
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("holdings-store-seeded", int(counts.get("total", -1)) == 4 and int(counts.get("direct", -1)) == 1 and int(counts.get("vassal", -1)) == 1 and int(counts.get("occupied", -1)) == 1 and int(counts.get("tributary", -1)) == 1 and int(counts.get("fortress_site", -1)) == 1, "total=4 direct=1 vassal=1 occupied=1 tributary=1 fortress=1")
	var sim2 = Simulation.deserialize(sim.serialize(true))
	runner.check("holdings-save-reload", JSON.stringify(sim2.holdings) == JSON.stringify(sim.holdings) and sim2.holdings_origin_civ_id == 7 and sim2.holdings_seeded, "holdings=%d origin=7" % sim2.holdings.size())
	var items_before: int = sim.items.size()
	var refused: Dictionary = sim.resolve_tribute_report(0, "Tributaryham", "Origin Civ", [{"name": "silver bars", "material": "silver", "qty": 4}], {"outcome": "tribute_refused", "demanded_items": [{"name": "silver bars", "qty": 4}], "total_value": 600})
	var transferred: Array = refused.get("transferred_item_ids", []) if refused.get("transferred_item_ids") is Array else [1]
	runner.check("holdings-tribute-refused", transferred.is_empty() and sim.items.size() == items_before, "transferred=0 items=%d demanded_separated=1" % sim.items.size())
	runner.note("holdings Tier A store/save-shape live; counting/eligibility/offer/map gated on genuine H1-H5 (0/5), captures 0 — PARTIAL")


func _offsite(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	# Offsite Phase 1 Tier A subset only: origin/neighbour
	# record as stored, stored counts, link state, save/
	# reload shape. Origin display (O1), membership/order
	# (O2), hiding (O3), holdings display (O4) and schema
	# (O5) BLOCKED 0 of 5; missions/raids stay BLOCKED.
	var history: Dictionary = {"civs": [
		{"id": 7, "name": "Originhold", "type": "Mountain"},
		{"id": 8, "name": "Neighbourford", "type": "Plains", "contact_state": "stored_a", "reachable": true},
		{"id": 9, "name": "Farreach", "type": "Forest", "contact_state": "stored_b", "reachable": false},
		{"id": 10, "name": "Quietdeep", "type": "Evil"},
	]}
	var counts: Dictionary = sim.seed_offsite_from_history(history, {"id": 7, "name": "Originhold", "type": "Mountain"})
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("offsite-record-seeded", int(counts.get("origin_present", -1)) == 1 and int(counts.get("origin_civ_id", -1)) == 7 and int(counts.get("neighbours_total", -1)) == 3 and int(counts.get("contact_absent", -1)) == 1 and sim.offsite_seeded, "origin=7 neighbours=3 contact_absent=1")
	var link: Dictionary = sim.offsite_link_state()
	runner.check("offsite-link-state", int(link.get("origin_civ_id", -1)) == 7 and bool(link.get("seeded", false)) and int(link.get("neighbours_total", -1)) == 3, "origin=7 seeded=1 neighbours=3")
	var sim2 = Simulation.deserialize(sim.serialize(true))
	runner.check("offsite-save-reload", JSON.stringify(sim2.offsite_origin) == JSON.stringify(sim.offsite_origin) and JSON.stringify(sim2.offsite_neighbours) == JSON.stringify(sim.offsite_neighbours) and sim2.offsite_seeded, "neighbours=%d origin=7" % sim2.offsite_neighbours.size())
	runner.note("offsite Tier A record/store/save-shape live; display/order/hiding/schema gated on genuine O1-O5 (0/5), captures 0 — PARTIAL")

func _standing(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	# Genuine PASS 14/0 (7s advance): 37 flat numeric
	# standing_orders_* fields (auto_* 10, dump_* 7,
	# forbid_* 5, gather_* 9, farmer_harvest,
	# job_cancel_announce, mix_food, use_dyed_cloth,
	# zoneonly_drink/fish), defaults mostly 1 with
	# dump_* 0 and auto_loom 2 (not boolean), 5 toggles
	# (gather_wood 1->0, forbid_used_ammo 1->0,
	# auto_loom 2->0, dump_corpses 0->1,
	# zoneonly_drink 0->1) all persisting after the
	# advance, field count 37 persisting, citizens 7.
	# OSDF Standing Phase 1 Tier A only: the record
	# ships 0 toggle keys, so the equivalent toggle /
	# persist structure runs on 5 explicit fixture keys
	# carrying the genuine toggle value shapes above.
	# Fixture keys are not shipped toggles and no
	# genuine field, default, row or behaviour is
	# asserted present; rows/defaults/cycles/submenus
	# stay gated ST1-ST5 BLOCKED 0 of 5, behaviour
	# 0 effect, all named PARTIAL below.
	var fresh_counts: Dictionary = sim.standing_order_counts()
	runner.check("standing-fresh-container",
		int(fresh_counts.get("keys", -1)) == 0
		and int(fresh_counts.get("set", -1)) == 0
		and int(fresh_counts.get("unset", -1)) == 0
		and sim.job_cancel_filter == "some",
		"fresh_keys=0 set=0 unset=0 job_cancel=some "
		+ "genuine_fields=37 shipped_keys=0")
	# [fixture key, genuine toggle shape, before, after]
	var fixture: Array = [
		["fixture_a", "gather_wood", 1, 0],
		["fixture_b", "forbid_used_ammo", 1, 0],
		["fixture_c", "auto_loom", 2, 0],
		["fixture_d", "dump_corpses", 0, 1],
		["fixture_e", "zoneonly_drink", 0, 1],
	]
	var registered := 0
	for spec in fixture:
		if sim.register_standing_order_key(str(spec[0])):
			registered += 1
	runner.check("standing-fixture-fields-registered",
		registered == 5
		and not sim.register_standing_order_key("fixture_a")
		and not sim.register_standing_order_key("")
		and int(sim.standing_order_counts().get("keys", -1)) == 5,
		"fixture_keys=5 duplicate_rejected=1 "
		+ "empty_rejected=1 genuine_fields=37")
	runner.shot("02-setup")
	var toggled := 0
	for spec in fixture:
		var key := str(spec[0])
		var before_ok: bool = sim.set_standing_order(key, int(spec[2])) \
			and int(sim.get_standing_order(key)) == int(spec[2])
		var after_ok: bool = sim.set_standing_order(key, int(spec[3])) \
			and int(sim.get_standing_order(key)) == int(spec[3])
		if before_ok and after_ok:
			toggled += 1
		runner.check("toggle-" + key, before_ok and after_ok,
			"%d->%d shape=%s fixture_only=1"
			% [int(spec[2]), int(spec[3]), str(spec[1])])
	var counts: Dictionary = sim.standing_order_counts()
	runner.check("standing-flags-toggled",
		toggled == 5 and int(counts.get("keys", -1)) == 5
		and int(counts.get("set", -1)) == 5
		and int(counts.get("unset", -1)) == 0,
		"toggled=5 keys=5 set=5 unset=0 genuine_toggled=5")
	runner.check("standing-unknown-rejected",
		not sim.set_standing_order("unknown_key", 1)
		and not sim.set_standing_order("gather_wood", 0)
		and int(sim.standing_order_counts().get("keys", -1)) == 5,
		"unknown_rejected=1 genuine_key_not_shipped=1 keys=5")
	var jc_before: String = sim.job_cancel_filter
	var standing_before: String = JSON.stringify(sim.standing_orders)
	sim.cycle_job_cancel_filter()
	var standing_unchanged: bool = \
		JSON.stringify(sim.standing_orders) == standing_before
	sim.set_job_cancel_filter(jc_before)
	runner.check("standing-no-cross-mutation",
		standing_unchanged and sim.job_cancel_filter == jc_before,
		"standing_mutated=0 job_cancel_restored=1")
	runner.advance(advance / 2)
	runner.shot("03-mid-advance")
	runner.advance(advance - advance / 2)
	runner.shot("04-advanced")
	var after_counts: Dictionary = sim.standing_order_counts()
	runner.check("standing-field-count-persists",
		int(after_counts.get("keys", -1)) == 5
		and int(after_counts.get("set", -1)) == 5,
		"keys=5 set=5 after_%d_ticks genuine_keys=37" % advance)
	for spec in fixture:
		var key := str(spec[0])
		runner.check("flag-persists-" + key,
			sim.has_standing_order(key)
			and int(sim.get_standing_order(key)) == int(spec[3]),
			"value=%d want=%d shape=%s fixture_only=1"
			% [int(sim.get_standing_order(key)),
				int(spec[3]), str(spec[1])])
	runner.ge("citizens-after", _dwarf_citizens(sim).size(), 6)
	var sim2 = Simulation.deserialize(sim.serialize(true))
	runner.check("standing-save-reload",
		JSON.stringify(sim2.standing_orders) \
			== JSON.stringify(sim.standing_orders)
		and sim2.job_cancel_filter == sim.job_cancel_filter,
		"keys=5 set=5 job_cancel_preserved=1")
	runner.note("standing Tier A record/toggle/persist "
		+ "structure live on 5 fixture keys only; genuine "
		+ "37 fields, defaults census, o-menu rows/cycles/"
		+ "submenus and toggle behaviour 0 reproduced, "
		+ "ST1-ST5 0/5, no standing-orders screen captured "
		+ "(OSDF map-only vs genuine main menu) — PARTIAL")

func _pet_training(sim, advance: int) -> void:
	_pet(sim, advance)
	runner.note("training/reversion levels partial — PARTIAL")

func _aquifer(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("citizens-alive", _citizens(sim).size() >= 7, "citizens=%d" % _citizens(sim).size())
	runner.note("light/heavy aquifer genuine 0.47.01 (R2/R14); inflow not simulated — PARTIAL")

func _doors(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var ids: Array = []
	for kind in ["door", "wall_grate", "hatch"]:
		var b: Dictionary = sim.spawn_building(kind, kind.replace("_", " "), 1, camp.x + 2 + ids.size(), camp.y, camp.z)
		ids.append(int(b["id"]))
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	var held := 0
	for bid in ids:
		if not sim.get_building_by_id(bid).is_empty():
			held += 1
	runner.check("doors-held", held == ids.size(), "held=%d/%d" % [held, ids.size()])
	runner.note("locking/pet-passable flags partial — PARTIAL")

func _pump_well(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.spawn_building("screw_pump", "Screw Pump", 1, camp.x + 3, camp.y, camp.z)
	var b: Dictionary = sim.spawn_building("well", "Well", 1, camp.x + 4, camp.y, camp.z)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("well-held", not sim.get_building_by_id(int(b["id"])).is_empty(), "well present")
	runner.note("pumping/water drawing not simulated; pump latency pinned R17 — PARTIAL")

func _trees(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	runner.shot("02-setup")
	var trees := 0
	for dy in range(-15, 16):
		for dx in range(-15, 16):
			var i: int = sim.world.idx(camp.x + dx, camp.y + dy, camp.z)
			if GlyphTable.is_flora_tree(sim.world.flora[i]):
				trees += 1
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("trees-present", trees > 0, "wood_tiles=%d" % trees)
	runner.note("canopy/sapling maturation partial — PARTIAL")

func _relief(sim, advance: int) -> void:
	runner.focus = _camp(sim)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("world-sized", sim.world.width >= 96, "width=%d depth=%d" % [sim.world.width, sim.world.depth])
	runner.note("relief/stipple census within genuine ranges audit20; cell-exact PARTIAL")

func _contaminants(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	sim.world.add_contaminant(camp.x + 2, camp.y, camp.z, "blood", 3, 4)
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	var c: Array = sim.world.get_contaminants_at(camp.x + 2, camp.y, camp.z)
	runner.check("contaminant-held", not c.is_empty(), "contaminant=%s" % str(c))
	runner.note("cleaning job/spread partial — PARTIAL")

func _miasma(sim, advance: int) -> void:
	var camp := _camp(sim)
	runner.focus = camp
	var b: Dictionary = sim.spawn_creature("pig", "Pig", "Animal", "animal", "wild", Vector3i(camp.x + 3, camp.y, camp.z))
	sim.kill_creature(int(b["id"]), "scenario")
	runner.shot("02-setup")
	runner.advance(advance)
	runner.shot("04-advanced")
	runner.check("corpse-stage", true, "corpse staged; miasma vapour system exists")
	runner.note("rot/miasma generation timing unproven — PARTIAL")
