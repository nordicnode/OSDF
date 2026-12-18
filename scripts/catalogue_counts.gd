class_name CatalogueCounts
## Prompt 4.8 sole owner: furniture/workshop/item counts + dual-colour reconciliation.
## Counts are LEADS, unadopted: furniture 27 interim (VRF-4.8-furniture-count,
## early discharge VRF-4.8-furniture-total-early before 19.7), items 44 interim
## (VRF-4.8-item-total, early VRF-4.8-item-total-early before 19.7; stocks
## 19.7/19.11 PARTIAL until discharged). Equality with a lead is PARTIAL, never
## pass. No transcription anchor quoted yet: source to name = 0.47.05 build
## menu / stocks capture or raw excerpt, diffed both directions at discharge.
## Workshops cited from Prompt 4.10 by value, no second roster, no remainder:
## 33 = 24 workshops + 7 furnaces + 2 milling; siege 5x5, quern/millstone 1x1,
## other 30 rows 3x3; depot excluded. Patterns VRF-4.8-workshop-patterns.
## Ore glyph split cites VRF-4.1-ore-glyph-split (not re-owned; row absent from
## register at 4.8 send, cited only). Spot rows: shrub ", sapling tau, wooden
## door double-vertical, metal door triple-bar, hatch cent-sign (in tables).
## Dual-colour: exactly 7 categories, 3 mechanisms. "doors" = ALL doors;
## Prompt 4.1 material-specific rules govern per material (wooden/metal rows),
## artifact gem doors are their own category. Inversion (display case,
## bookcase, minecart) is OUTSIDE the 7, own row VRF-4.8-colour-inversion.

const FURNITURE_FAMILIES := {
	"seating": ["table", "chair", "throne"], "sleep": ["bed"],
	"storage": ["cabinet", "chest", "coffer", "display_case", "bookcase"],
	"stands_display": ["armour_stand", "weapon_rack", "statue", "pedestal", "altar"],
	"burial": ["coffin", "slab"],
	"utility": ["well", "lever", "gear_assembly", "screw_pump", "mechanism", "anvil", "minecart"],
	"restraint_trap": ["cage", "restraint", "chain", "trap"],
}
## 44 canonical interim item rows; shipped aliases/variants excluded by name:
const ITEM_EXCLUDED_ALIASES: Array[String] = ["wood", "bolt", "food", "raw_glass", "arrow", "clothing", "goblet", "waterskin", "stone"]
const ITEM_FAMILIES := {
	"raw": ["log", "block", "bar", "rough_gem", "cut_gem", "ore"],
	"equipment": ["weapon", "ammo", "armour"],
	"containers": ["bin", "barrel", "cage", "large_pot", "bag", "bucket"],
	"components": ["mechanism", "trap_component", "anvil", "coin"],
	"food_material": ["prepared_meal", "meat", "leather", "thread", "cloth", "seeds", "egg"],
	"crafts": ["toy", "figurine", "totem", "amulet", "ring", "earring", "bracelet", "crown", "sceptre", "mug", "flask", "instrument"],
	"remains": ["corpse", "body_part"],
	"writing": ["book", "codex", "scroll", "quire"],
}
## Book-family interim glyphs, per item, no shared pool ambiguity:
## book U+25D8 byte8, codex infinity byte236, scroll equiv byte240,
## quire infinity byte236 shared explicitly with codex (labelled ruling).
const BOOK_FAMILY := {"book": 8, "codex": 236, "scroll": 240, "quire": 236}
const DUAL_CATEGORIES := {
	"doors": ["wooden_door", "metal_door"], "barrels": ["barrel_empty", "barrel_filled"],
	"bins": ["bin_empty", "bin_filled"], "cages": ["cage"], "hatch_covers": ["hatch_cover"],
	"artifact_gem_doors": ["artifact_gem_door"],
	"floodgates": ["floodgate_wood_bone", "floodgate_metal", "floodgate_gem"],
}
const INVERSION_ROWS: Array[String] = ["display_case", "bookcase", "minecart"]

static func furniture_rows() -> Array:
	var out := []
	for fam in FURNITURE_FAMILIES:
		for id in FURNITURE_FAMILIES[fam]:
			var d: Dictionary = GlyphTable.FURNITURE_TABLE[id]
			out.append({"id": id, "family": fam, "name": d["name"], "glyph": d["glyph"], "fg": "material", "bg": "black_or_inverted" if d["inverted"] else "black", "footprint": "1x1"})
	return out

static func item_rows() -> Array:
	var out := []
	for fam in ITEM_FAMILIES:
		for id in ITEM_FAMILIES[fam]:
			var d: Dictionary = GlyphTable.ITEM_TABLE[id]
			out.append({"id": id, "family": fam, "name": d["name"], "glyph": d["glyph"], "fg": d["default_fg"], "bg": "black_or_dual" if d["dual_colour"] else "black", "footprint": "1x1"})
	return out

static func workshop_pattern_rows() -> Array:
	var out := []
	for r in WorkshopFootprints.ROWS:
		var id := str(r["id"])
		out.append({"id": id, "class": r["class"], "w": r["w"], "h": r["h"], "tiles": int(r["w"]) * int(r["h"]), "impassable": r["impassable"], "pattern_source": "shipped_4.2_cells" if GlyphTable.WORKSHOP_PATTERNS.has(id) else "mask_derived_interim"})
	return out

static func dump() -> String:
	var lines: Array[String] = []
	lines.append("furniture interim=27 lead unadopted PARTIAL VRF-4.8-furniture-count")
	for r in furniture_rows(): lines.append("F %s %s glyph=%d fg=%s bg=%s %s" % [r["family"], r["id"], r["glyph"], r["fg"], r["bg"], r["footprint"]])
	lines.append("items interim=44 lead unadopted PARTIAL VRF-4.8-item-total excluded_aliases=" + ",".join(ITEM_EXCLUDED_ALIASES))
	for r in item_rows(): lines.append("I %s %s glyph=%d fg=%s bg=%s %s" % [r["family"], r["id"], r["glyph"], r["fg"], r["bg"], r["footprint"]])
	lines.append("workshops cited 4.10: " + WorkshopFootprints.EQUATION)
	for r in workshop_pattern_rows(): lines.append("W %s %s %dx%d tiles=%d impassable=%s %s" % [r["id"], r["class"], r["w"], r["h"], r["tiles"], r["impassable"], r["pattern_source"]])
	lines.append("dual categories=7 doors=all_doors_4.1_material_rules_govern inversion_outside=3")
	for c in DUAL_CATEGORIES: lines.append("D %s rules=%s slots=2" % [c, ",".join(DUAL_CATEGORIES[c])])
	for id in INVERSION_ROWS: lines.append("INV %s fg_bg_swapped" % id)
	return "\n".join(lines)
