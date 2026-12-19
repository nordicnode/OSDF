extends RefCounted

## Prompt 2.5 sole owner: revealed-content freshness,
## live versus last-seen rendering by content class.
## Extends Prompt 2.3 (revealed flag cited, never a
## second revealed state); Prompt 2.4 adjacency,
## Prompt 4.11 draw order, Prompt 6.8 reveal rendering
## and Prompt 12.31 announcement entitlement cited by
## label, restated none. No rival revealed, memory or
## visibility register is created.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no freshness, last-seen, remembered
## or snapshot rule: REVEAL_ALL_HISTORY in world_gen is
## history revelation, ADVENTURER_Z_VIEWS UNHIDDEN is an
## adventure view trigger, neither generalised. The
## per-class table below matches shipped rendering
## (revealed gate, then authoritative contents read
## live every render) and is interim, candidate,
## project-chosen, non-classic while
## VRF-2.5-revealed-freshness is open, so consumers
## report PARTIAL naming it, never pass.
## Printed ruling, not a rendering accident: there is
## no remembered state, so remembered and current
## render identically because both are the live tile;
## a revealed-but-unobserved tile is known current,
## never stale, and carries no stale marker. The only
## hidden form is the never-revealed tile (Prompt 2.3
## flag clear, Prompt 6.8 noise).
## Hazards repaired, labelled interim: freezing any
## class at first sight (last-seen snapshot) is
## refused; hiding a live creature, item, fluid,
## terrain change or designation on a revealed tile
## behind a wall or after sealing is refused; a
## snapshot refreshed through an unentitled channel
## is refused because no snapshot exists to refresh
## and no channel here reveals an unrevealed tile;
## load refreshing stale contents to live, or
## resurrecting never-seen contents, is refused:
## load restores the Prompt 2.3 flag and authoritative
## contents, revealed tiles render live, unrevealed
## tiles render noise exactly as before save.

## FULL batch 8 staged genuine evidence 2026-12-19: expendable copy,
## DF v0.47.05 + DFHack 0.47.05-r5, copied region1 fort, map 192x192x195.
## Designation carries one hidden bit (fields: flow_size, pile, dig, smooth,
## hidden, geolayer_index, light, subterranean, outside, biome, liquid_type,
## water_table, rained, traffic, flow_forbid, liquid_static, feature_local,
## feature_global, water_stagnant, water_salt) - no last-seen/snapshot field.
## Census: surface z=178 and sky z=179..194 fully shown (36864/36864 each);
## below surface shown counts fall with depth (z=177:34391, z=175:25835,
## z=170:1092, z=167:67, deeper fully hidden). Hidden is independent of
## shape/dug state: hidden FLOOR 99308, hidden EMPTY 194122, hidden RAMP
## 5441, shown WALL 9647. Writer timings, un-reveal and precedence remain
## unproven genuine, so PARTIAL stands.
const VERIFY_ROW := "VRF-2.5-revealed-freshness"
const LABEL := "interim candidate project-chosen non-classic"

# id, class, revealed-but-unobserved rendering,
# what the player sees, snapshot stored,
# refresh rule, change signalling, save fate,
# code file, code token
const CLASSES := [
	["fresh-terrain", "terrain", "live",
		"current shape/material/smoothing/flora glyph",
		"none stored",
		"continuous: read live every render, no re-observation, partial re-observation concept does not arise",
		"visible on next render of the tile; no stale marker; no announcement minted here (12.31)",
		"no snapshot field; authoritative terrain and 2.3 flag saved, load renders live if revealed, noise if not",
		"scripts/fortress_renderer.gd",
		"var sh: int = w.shape[i]"],
	["fresh-fluid", "fluid", "live",
		"current fluid type and depth glyph (depth digit where SHOW_FLOW amounts on)",
		"none stored",
		"continuous: read live every render, sealing the tile does not freeze the level",
		"visible on next render of the tile; no stale marker; warm/damp hazard boolean stays Prompt 2.3 reader row",
		"no snapshot field; authoritative fluid saved, load renders live if revealed, noise if not",
		"scripts/fortress_renderer.gd",
		"var ft: int = w.fluid_type[i]"],
	["fresh-item", "item", "live",
		"current top item glyph on the tile, items arriving or leaving unseen appear and vanish live",
		"none stored",
		"continuous: tile_items read live every render",
		"visible on next render of the tile; no stale marker; no announcement minted here (12.31)",
		"no snapshot field; authoritative items and occupants saved, load renders live if revealed, noise if not",
		"scripts/fortress_renderer.gd",
		"if w.tile_items.has(i)"],
	["fresh-creature", "creature", "live",
		"current creature glyph, movement through revealed-but-sealed space tracked live",
		"none stored",
		"continuous: tile_creatures read live every render, no sight line required once revealed",
		"visible on next render of the tile; no stale marker; announcements only per 12.31 entitlement",
		"no snapshot field; authoritative creatures and occupants saved, load renders live if revealed, noise if not",
		"scripts/fortress_renderer.gd",
		"if tile_creatures.has(ti):"],
	["fresh-designation", "designation", "live",
		"current designation overlay in designation view, cleared designations vanish live",
		"none stored",
		"continuous: designation array read live every render in designation view",
		"visible on next render in designation view; no stale marker",
		"no snapshot field; authoritative designation saved, load renders live if revealed, noise if not",
		"scripts/fortress_renderer.gd",
		"var desig: int = w.designation[ti]"],
	["fresh-building", "building", "live",
		"current building glyph, construction and removal unseen appear live",
		"none stored",
		"continuous: tile_buildings read live every render",
		"visible on next render of the tile; no stale marker",
		"no snapshot field; authoritative buildings saved, load renders live if revealed, noise if not",
		"scripts/fortress_renderer.gd",
		"var has_blds: bool = w.tile_buildings.has(i)"],
	["fresh-flora-vapor", "flora and vapor", "live",
		"current flora and vapor glyphs, growth, fire and miasma unseen appear live",
		"none stored",
		"continuous: flora and tile_vapors read live every render",
		"visible on next render of the tile; no stale marker",
		"no snapshot field; authoritative flora/vapors saved, load renders live if revealed, noise if not",
		"scripts/fortress_renderer.gd",
		"if w.tile_vapors.has(i):"],
]

# id, channel, refresh effect, entitlement owner cite
const CHANNELS := [
	["ch-direct-sight", "direct sight / camera on tile",
		"none needed: already live; sight does not reveal beyond Prompt 2.3 writers",
		"2.3"],
	["ch-adjacency", "adjacency to a revealed tile",
		"none needed: already live; adjacency reveals only via Prompt 2.3/2.4 writers",
		"2.3, 2.4"],
	["ch-designation-work", "designation work completing",
		"none needed: already live; completion reveals only via Prompt 2.3 writers",
		"2.3"],
	["ch-announcement", "announcement",
		"none: announcements never refresh, reveal or freeze contents here",
		"12.31"],
	["ch-save-load", "save and reload",
		"none: no snapshot to refresh or vanish; flag and contents restored as saved",
		"2.3, 20.13"],
	["ch-migration", "loading a save lacking snapshot data",
		"printed default: no snapshot exists in any save, live table applies, nothing granted beyond the 2.3 flag",
		"2.5"],
]

const REQUIRED_CLASSES := ["terrain", "fluid", "item",
	"creature", "designation"]


static func census() -> Dictionary:
	return {"classes": CLASSES.duplicate(true),
		"channels": CHANNELS.duplicate(true),
		"verify_row": VERIFY_ROW, "label": LABEL}


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var seen := {}
	var classes_seen := {}
	for row in CLASSES:
		if row.size() != 10:
			errors.append("class row width " + String(row[0]))
			continue
		if seen.has(row[0]):
			errors.append("duplicate class " + row[0])
		seen[row[0]] = true
		classes_seen[row[1]] = true
		if String(row[2]) != "live":
			errors.append("class not live " + row[0])
		if String(row[4]) != "none stored":
			errors.append("snapshot stored " + row[0])
		for col in [3, 5, 6, 7]:
			if String(row[col]) == "":
				errors.append("class row incomplete " + row[0])
	for cls in REQUIRED_CLASSES:
		if not classes_seen.has(cls):
			errors.append("required class missing " + cls)
	for row in CHANNELS:
		if seen.has(row[0]):
			errors.append("duplicate channel " + row[0])
		seen[row[0]] = true
		if String(row[2]) == "" or String(row[3]) == "":
			errors.append("channel row incomplete " + row[0])
	return {"ok": errors.is_empty(), "errors": errors,
		"classes": CLASSES.size(),
		"channels": CHANNELS.size()}


## Refusal helpers: the hazards, enforced as decisions.
static func freshness_of(content_class: String) -> String:
	for row in CLASSES:
		if row[1] == content_class:
			return String(row[2])
	return ""


static func freeze_refused(content_class: String) -> bool:
	# No class freezes at first sight; unknown classes
	# inherit nothing by analogy and are refused too.
	return freshness_of(content_class) != "last-seen"


static func snapshot_refresh_refused(channel: String) -> bool:
	# No snapshot exists, so every channel claiming to
	# refresh one is refused, entitled or not.
	for row in CHANNELS:
		if row[1].begins_with(channel):
			return true
	return true


static func second_revealed_state_refused() -> bool:
	return true


static func load_refresh_refused() -> bool:
	# Load neither refreshes stale contents (none exist)
	# nor resurrects never-seen contents (unrevealed
	# tiles stay noise per Prompt 2.3/6.8).
	return true
