class_name LookNaming
extends RefCounted
## Prompt 15.4 sole owner: tile-line template, header row, entry-row naming.
## EXACT DF evidence overrides spec header candidate: ref 25-look-around.png
## shows NO header row, entries start immediately ("Dense meadow-grass",
## "Apple leaves", capitalised natural names, no article). Spec candidate
## header "Look" rejected, VRF-15.4-header-string discharged on ref25.
## Remaining templates candidate interim project-chosen non-classic behind
## VRF-15.4-* rows. Quality tags cite glyph_table QUALITY_TAGS incl.
## exceptional "≡" which spec candidate list omitted.
const HEADER := ""
const QUALITY_TAGS: Array[String] = ["", "-", "+", "*", "≡", "☼"]
const WEAR_TAGS: Array[String] = ["", "x", "X", "XX"]
const SLOTS := ["material", "shape", "fluid", "contaminant", "engraving", "designation"]
static func article(word: String) -> String:
	if word.is_empty(): return "a"
	return "an" if "aeiou".contains(word.substr(0, 1).to_lower()) else "a"
static func tile_line(material: String, shape: String, fluid_n: int, fluid: String, contaminant: String, engraved: bool, designation: String) -> String:
	if material.is_empty() and shape.is_empty() and fluid_n <= 0 and contaminant.is_empty() and not engraved and designation.is_empty():
		return "open space"
	var parts: Array[String] = []
	var ms := (material + " " + shape).strip_edges()
	if not ms.is_empty(): parts.append(ms)
	if fluid_n > 0 and not fluid.is_empty(): parts.append("%d/7 %s" % [clampi(fluid_n, 1, 7), fluid])
	if not contaminant.is_empty(): parts.append(contaminant + " spatter")
	if engraved: parts.append("engraved")
	if not designation.is_empty(): parts.append("designated for " + designation)
	return ", ".join(parts)
static func creature_row(species: String, named: String = "") -> String:
	if not named.is_empty(): return named
	return article(species) + " " + species
static func item_row(material: String, type_name: String, quality: int = 0, wear: int = 0, stack: int = 1) -> String:
	var q: String = QUALITY_TAGS[clampi(quality, 0, 5)]
	var w: String = WEAR_TAGS[clampi(wear, 0, 3)]
	var phrase := (w + material + " " + type_name).strip_edges()
	var out := article(phrase) + " " + q + phrase + q
	if stack > 1: out += " [%d]" % stack
	return out
static func building_row(material: String, building: String, quality: int = 0, named: String = "") -> String:
	if not named.is_empty(): return named
	var q: String = QUALITY_TAGS[clampi(quality, 0, 5)]
	var phrase := (material + " " + building).strip_edges()
	return article(phrase) + " " + q + phrase + q
static func validate() -> Array:
	var e: Array = []
	if tile_line("granite", "floor", 3, "water", "blood", true, "digging") != "granite floor, 3/7 water, blood spatter, engraved, designated for digging": e.append("tile full")
	if tile_line("sandstone", "wall", 0, "", "blood", false, "") != "sandstone wall, blood spatter": e.append("tile wall")
	if tile_line("", "", 0, "", "", false, "") != "open space": e.append("open space")
	if tile_line("", "floor", 0, "", "", false, "") != "floor": e.append("shape alone")
	if item_row("steel", "sword", 5, 1) != "a ☼xsteel sword☼": e.append("masterwork worn")
	if item_row("steel", "bolts", 0, 0, 25) != "a steel bolts [25]": e.append("stack")
	if building_row("granite", "door") != "a granite door": e.append("door")
	if building_row("", "farm plot") != "a farm plot": e.append("farm plot")
	if creature_row("dwarf") != "a dwarf" or creature_row("elf") != "an elf": e.append("creature")
	if HEADER != "": e.append("header")
	return e
