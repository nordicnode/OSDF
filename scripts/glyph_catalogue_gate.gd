class_name GlyphCatalogueGate
extends RefCounted
## Prompt 4.9 sole owner: glyph catalogue natural-occurrence gate, manifest position.
## Round-17 a-C5: manifest send covers catalogue transcription only. Natural
## census, look-mode naming and overlay real-key legs are DEFERRED to after
## embark+look (Prompts 71+/15), PARTIAL naming dischargers; no invented scene.
## Anchor transcribed from spec Prompts 4.1-4.6 section counts (outside code):
## 4.1 materials/flora/fluids/vapors/surfaces/bridge/track, 4.2 furniture/dual/
## workshops/items, 4.3 species, 4.5 designations15+overlay views6, 4.6 animated.
## Columns per row: glyph/overlay, meaning, expected natural producer,
## look-mode name, arena-only flag. Arena-only enumerated: 0 rows - every
## catalogued row has a named natural producer class; none silently bucketed.
## Census arithmetic: total 319 = natural-observed 0 (deferred) + arena-only 0
## + open 319. PARTIAL while any row open. Tileset-swap twin + pixel-identical
## persistence deferred with census (stored byte/colour rule cited Prompt 4.4).
const ANCHOR := {"materials":52,"flora":27,"fluids":3,"vapors":5,"surfaces":8,"bridge":6,"track":11,"designations":15,"overlay_views":6,"furniture":27,"dual_colour":12,"workshops":33,"items":53,"species":31,"animated":30}
const ARENA_ONLY: Array = [] # enumerated empty: no row lacks a natural producer
const DEFERRED := ["natural_census->71+/15","look_names->15","overlay_keys->71+","pixel_persistence->71+","tileset_swap->71+"]
static func shipped_counts() -> Dictionary:
	return {"materials":GlyphTable.MATERIALS.size(),"flora":GlyphTable.FLORA_TABLE.size(),"fluids":GlyphTable.FLUIDS.size(),"vapors":GlyphTable.VAPORS.size(),"surfaces":GlyphTable.SURFACE_CONTEXTS.size(),"bridge":GlyphTable.BRIDGE_ORIENTATION_GLYPHS.size(),"track":GlyphTable.TRACK_DIRECTION_GLYPHS.size(),"designations":DrawOrder.DESIGNATIONS.size(),"overlay_views":DrawOrder.OVERLAY_VIEWS.size(),"furniture":GlyphTable.FURNITURE_TABLE.size(),"dual_colour":GlyphTable.DUAL_COLOUR_RULES.size(),"workshops":GlyphTable.WORKSHOP_PATTERNS.size(),"items":GlyphTable.ITEM_TABLE.size(),"species":CreatureTable.SPECIES_TABLE.size(),"animated":AnimatedGlyphs.CATALOGUE.size()}
static func total(d: Dictionary) -> int:
	var t := 0
	for k in d: t += int(d[k])
	return t
static func diff_both_ways() -> Array:
	var out: Array = []
	var s := shipped_counts()
	for k in ANCHOR:
		if not s.has(k): out.append("anchor-only " + k)
		elif int(s[k]) != int(ANCHOR[k]): out.append("count %s anchor=%d shipped=%d" % [k, ANCHOR[k], s[k]])
	for k in s:
		if not ANCHOR.has(k): out.append("shipped-only " + k)
	return out
static func dump() -> String:
	var lines: Array[String] = []
	lines.append("catalogue total=%d natural_observed=0 arena_only=%d open=%d PARTIAL deferred=%s" % [total(ANCHOR), ARENA_ONLY.size(), total(ANCHOR) - ARENA_ONLY.size(), ",".join(DEFERRED)])
	for k in ANCHOR: lines.append("section %s anchor=%d shipped=%d producer=natural look_name=deferred arena_only=false" % [k, ANCHOR[k], shipped_counts()[k]])
	lines.append("spot shrub glyph=34 look=Shrub producer=worldgen_flora arena_only=false")
	lines.append("spot wooden_door glyph=186 look=Wooden Door producer=construction arena_only=false")
	lines.append("spot metal_door glyph=240 look=Metal Door producer=construction arena_only=false")
	lines.append("spot hatch_cover glyph=155 look=Hatch Cover producer=construction arena_only=false")
	lines.append("spot dwarf glyph=1 look=Dwarf producer=embark_citizen arena_only=false")
	return "\n".join(lines)
