extends RefCounted

## Prompt 2.3 sole owner: revealed flag field, defaults,
## every writer, every reader, save/load/abandon/reclaim
## fate. Cites Prompt 6.10 adjacency rows, Prompt 48.5
## scope, Prompt 20.13 persistence and Prompt 12.17
## register by label; restates none of their tables.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no revealed-flag field, default,
## writer, reader or save rule: REVEAL_ALL_HISTORY in
## world_gen is history revelation, ADVENTURER_Z_VIEWS
## UNHIDDEN is an adventure view trigger, neither is
## generalised to the fortress tile flag. Behavioural
## rows below match the shipped code and the captured
## unrevealed presentation (Prompt 6.8/6.10); storage
## form, writer timings and reclaim rows are interim,
## candidate, project-chosen, non-classic while
## VRF-2.3-revealed-flag-census is open, so consumers
## report PARTIAL naming it, never pass.
## Hazards repaired, labelled interim: revelation
## derived from dug state, tile type, creature
## presence or designation state is refused (breached
## undug cavern revealed, dug sealed pocket neighbours
## unrevealed); un-revealing through the public setter
## is refused, the flag is binary and permanent;
## a reader sampling authoritative contents to draw,
## count or list without a printed exception row is
## refused; a missing save field silently treated as
## revealed or dug-derived is refused, the printed
## migration default is unrevealed.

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
const VERIFY_ROW := "VRF-2.3-revealed-flag-census"
const LABEL := "interim candidate project-chosen non-classic"

const FIELD := {
	"name": "revealed",
	"type": "one bit, FLAG_REVEALED (1<<0), in per-tile tile_flags PackedByteArray",
	"owner_record": "SimWorld tile record, index idx(x,y,z), one flag per tile (not per column, not per site)",
	"relation": "independent of dug/constructed/natural/feature state; constructed tiles carry FLAG_CONSTRUCTED separately, feature discovery is recorded per biome in discovered_features separately",
	"derivable_from": "nothing: not dug state, not tile type, not creature presence, not designation state",
	"counterexample_breached": "breached-but-undug cavern tiles are revealed and undug",
	"counterexample_sealed": "dug-but-sealed pocket neighbours stay unrevealed",
	"label": LABEL,
}

# id, region, default, Prompt 6.10 adjacency cite, code path token
const DEFAULTS := [
	["def-surface", "surface floor/ramp/river", true, "adj-embark-surface", "tile_flags[i_surf] = tile_flags[i_surf] | FLAG_REVEALED"],
	["def-sky", "sky above surface", true, "adj-sky", "tile_flags[isky] = FLAG_REVEALED"],
	["def-mountain-outermost", "mountain-edge and outermost mountain tile (exposed cliff face)", true, "adj-mountain-outermost", "Reveal the visible cliff face"],
	["def-mountain-interior", "mountain interior rock under sky floor", false, "adj-mountain-outermost", "Interior hillside rock"],
	["def-underground", "underground soil/stone", false, "adj-8n", "tile_flags.fill(0)"],
	["def-cavern", "cavern layers", false, "adj-8n", "tile_flags.fill(0)"],
	["def-magma-feature", "magma sea/pipe and feature tiles", false, "adj-8n", "tile_flags.fill(0)"],
	["def-embark-chamber", "seeded embark stair shaft and dug chamber plus 1-tile wall rim", true, "adj-8n", "reveal_around(camp_x"],
	["def-arena", "object testing arena nine levels", true, "adj-embark-surface", "SimWorld.FLAG_REVEALED"],
]

# id, trigger, geometry, timing, can_unreveal, code file, code token
const WRITERS := [
	["w-embark-defaults", "embark/world generation", "surface, sky, exposed cliff face, seeded chamber", "generation, before first tick", false, "scripts/sim_world.gd", "func generate("],
	["w-digging-adjacency", "mine job completion opens a tile", "tile plus 8-neighbours same z, flood through connected open space plus wall rim", "on job completion, never on designation", false, "scripts/simulation.gd", "\"mine\":"],
	["w-channel", "channel job completion", "tile, 8-neighbours, z-1 below and flood", "on job completion", false, "scripts/simulation.gd", "\"channel\":"],
	["w-ramp-construction", "ramp built or carved", "tile, 8-neighbours, z+1 above", "on job completion", false, "scripts/simulation.gd", "\"build_ramp\":"],
	["w-stair-construction", "stairs built or up-stair dug", "tile, 8-neighbours, z-1 and z+1 for up/down stairs", "on job completion", false, "scripts/simulation.gd", "\"build_stairs\":"],
	["w-fortification-carve", "fortification carved from wall", "tile plus 8-neighbours; nothing reveals through the fortification itself", "on job completion", false, "scripts/simulation.gd", "\"fortify\":"],
	["w-construction-removal", "construction removed by mine/remove job opening the tile", "as digging adjacency", "on job completion", false, "scripts/simulation.gd", "DF_REMOVE_CONSTRUCTION"],
	["w-natural-breach", "any opening into connected open space (cavern, magma, underworld, pocket)", "least-fixed-point flood through pass-through tiles plus 1-tile wall rim, z only via open/stair/ramp/channel", "on breach tick", false, "scripts/sim_world.gd", "func reveal_tile_and_neighbors("],
	["w-collapse", "structural cave-in collapses a tile", "collapsed tile, impact tile, adjacency and flood", "on collapse tick", false, "scripts/simulation.gd", "func trigger_cave_in_at("],
	["w-feature-discovery", "first breach of cavern/magma/underworld biome", "no extra tiles beyond breach flood; records discovered_features and fires announcement once", "on breach tick", false, "scripts/simulation.gd", "discovered_features[bid] = true"],
	["w-creature-movement", "fortress creature steps onto a tile", "tile plus 8-neighbours, z via stair/ramp underfoot", "on movement step", false, "scripts/simulation.gd", "func _set_creature_pos("],
	["w-adventure-movement", "adventurer steps onto a tile", "tile plus 8-neighbours, z-1 and z+1", "on movement step", false, "scripts/main.gd", "adv_sim.world.reveal_tile_and_neighbors"],
	["w-reclaim", "reclaim/unretire of a saved fortress", "exactly the saved flag set, no recomputation", "on load", false, "scripts/sim_world.gd", "static func deserialize("],
	["w-reveal-all-setting", "reveal-all setting", "none: no classic fortress reveal-all token exists in checked init/interface text, no writer is minted", "never", false, "scripts/revealed_flag_census.gd", "w-reveal-all-setting"],
	["w-arena-layout", "arena construction", "all nine arena levels", "arena setup", false, "scripts/arena_layout.gd", "SimWorld.FLAG_REVEALED"],
	["w-fixture-staging", "Prompt 6.14 fixture staging only, never player-reachable", "fixture volume only, may clear flags inside the fixture", "fixture setup", true, "scripts/simulation.gd", "acceptance_landmarks"],
	["w-debug-edit-shape", "look-mode debug shape edit", "edited tile only", "on edit", false, "scripts/simulation.gd", "\"edit_shape\":"],
	["w-migration-old-sky", "loading a save with fewer sky levels than current default", "newly added sky levels only", "on load migration", false, "scripts/sim_world.gd", "old_sky_levels"],
]

# id, surface, view, exception knowledge row or "", code file, code token
const READERS := [
	["r-main-render", "main map render", "revealed", "", "scripts/fortress_renderer.gd", "is_rev: bool = w.is_revealed_idx(ti)"],
	["r-unrevealed-noise", "unrevealed underground noise glyphs (6.8)", "revealed", "", "scripts/visibility_rules.gd", "func sample_unrevealed_noise("],
	["r-look", "loo[k] look inspection", "revealed", "", "scripts/sim_world.gd", "func get_inspected_tile_record("],
	["r-minimap", "minimap sampling", "revealed", "", "scripts/fortress_renderer.gd", "tile_flags[bi] & SimWorld.FLAG_REVEALED"],
	["r-mouse-hover-click", "mouse hover and click-inspect (9.3)", "revealed", "", "scripts/fortress_renderer.gd", "sim.world.is_revealed(pcx, pcy, cur_z)"],
	["r-designation-preview", "designation and placement previews", "revealed", "", "scripts/simulation.gd", "Hidden-state enforcement"],
	["r-placement-footprint", "building footprint placement", "revealed", "", "scripts/simulation.gd", "func can_place_footprint("],
	["r-pathfinding", "pathfinding passability", "revealed-gated authoritative geometry", "knowledge row: geometry read only for revealed tiles unless require_revealed=false internal caller", "scripts/sim_world.gd", "func is_passable("],
	["r-depot-access", "depot access path check", "revealed-gated authoritative geometry", "knowledge row: as pathfinding", "scripts/sim_world.gd", "func can_move_between_z("],
	["r-creature-vision", "creature vision", "revealed", "", "scripts/simulation.gd", "func can_creature_see_tile("],
	["r-job-claiming", "job claiming and haul item visibility", "revealed", "", "scripts/simulation.gd", "Creatures only claim jobs on revealed tiles"],
	["r-stocks", "stocks membership", "revealed", "", "scripts/stocks_scope_staleness.gd", "fortress_revealed"],
	["r-unit-list", "unit-list membership", "revealed", "", "scripts/unit_list_membership.gd", "func discovered("],
	["r-image-export", "image export (28.14)", "revealed", "", "scripts/local_image_exporter.gd", "revealed/unrevealed noise"],
	["r-legends-embark", "legends and embark readouts sampling tiles", "revealed", "", "scripts/menu_system.gd", "sim.world.is_revealed(cx, cy, cz)"],
	["r-save-serializer", "save serializer", "authoritative", "knowledge row: persistence must store the flag itself, displays nothing", "scripts/sim_world.gd", "\"tf\": _rle_encode_bytes(tile_flags)"],
	["r-authoritative-record", "internal authoritative tile record", "authoritative", "knowledge row: internal only, player surfaces use get_inspected_tile_record", "scripts/sim_world.gd", "func get_tile_record("],
	["r-warm-damp", "warm/damp stone hazard check", "authoritative fluid boolean only", "knowledge row: announces hazard without revealing the fluid tile", "scripts/sim_world.gd", "func check_warm_damp_stone("],
	["r-simulation-physics", "fluid/temperature/structural simulation", "authoritative", "knowledge row: simulation truth, never a display surface", "scripts/simulation.gd", "func trigger_cave_in_at("],
]

# id, transition, fate, cite
const FATE := [
	["f-save", "save", "tile_flags stored verbatim (tf RLE, or tf_d delta against worldgen baseline)", "20.13"],
	["f-load", "load", "flag set restored byte-identical, no recomputation, no discovery re-fire (discovered_features persisted separately)", "20.13"],
	["f-autosave", "autosave", "as save, same serializer", "20.13"],
	["f-abandon", "abandon", "fortress_sim cleared in the world record; tile fate on later reclaim is interim, old layout/cavern/feature classes not separately evidenced", "48.5"],
	["f-retire", "retire", "saved fortress restored as saved on unretire", "48.5"],
	["f-reclaim", "reclaim", "interim: exactly the saved flag set per class (layout, cavern breach, feature), never dug-derived", "48.5"],
	["f-migration-missing-field", "older save lacking tf", "printed default unrevealed for every tile, never revealed, never dug-derived", "2.3"],
	["f-migration-delta", "delta save lacking tf_d", "worldgen baseline defaults stand, printed here, no extra revelation", "2.3"],
	["f-migration-old-sky", "save with fewer sky levels", "only newly added sky levels revealed", "2.3"],
]

# Knowledge-predicate schema rows (Prompt 12.17 shape,
# canonical table owned by Prompt 63.14): entity/event,
# knower, surface, timing/trigger, grade, as-of/staleness,
# naming form.
const KNOWLEDGE_ROWS := [
	["tile contents", "player", "main render/look/minimap/export", "when flag flips revealed", "exact", "current, never stale, never re-hides", "tile name as revealed"],
	["tile contents", "player", "main render/look/minimap/export", "before flag flips", "none, noise only", "current", "no name, negative assertion applies"],
	["feature biome", "player", "announcement", "first breach tick", "exact", "once, persisted in discovered_features", "FEATURE_DISCOVERY/STRUCK_MAGMA/UNDERWORLD_BREACH"],
	["fluid behind stone", "player", "dig cancellation", "dig attempt adjacent to fluid", "hazard boolean only", "current", "warm/damp stone, fluid tile unnamed"],
]

const REQUIRED_WRITERS := ["w-embark-defaults", "w-digging-adjacency",
	"w-channel", "w-ramp-construction", "w-stair-construction",
	"w-construction-removal", "w-natural-breach", "w-collapse",
	"w-feature-discovery", "w-creature-movement", "w-reclaim",
	"w-reveal-all-setting"]
const REQUIRED_READERS := ["r-main-render", "r-unrevealed-noise",
	"r-look", "r-minimap", "r-mouse-hover-click",
	"r-designation-preview", "r-pathfinding", "r-depot-access",
	"r-creature-vision", "r-stocks", "r-unit-list",
	"r-image-export", "r-legends-embark"]


static func census() -> Dictionary:
	return {"field": FIELD.duplicate(true),
		"defaults": DEFAULTS.duplicate(true),
		"writers": WRITERS.duplicate(true),
		"readers": READERS.duplicate(true),
		"fate": FATE.duplicate(true),
		"knowledge_rows": KNOWLEDGE_ROWS.duplicate(true),
		"verify_row": VERIFY_ROW, "label": LABEL}


static func validate_census() -> Dictionary:
	var errors: Array[String] = []
	var seen := {}
	for row in DEFAULTS:
		if seen.has(row[0]):
			errors.append("duplicate default " + row[0])
		seen[row[0]] = true
		if not String(row[3]).begins_with("adj-"):
			errors.append("default without 6.10 cite " + row[0])
	for row in WRITERS:
		if seen.has(row[0]):
			errors.append("duplicate writer " + row[0])
		seen[row[0]] = true
		if bool(row[4]) and row[0] != "w-fixture-staging":
			errors.append("un-reveal writer outside fixture " + row[0])
		if String(row[1]) == "" or String(row[2]) == "" \
				or String(row[3]) == "":
			errors.append("writer row incomplete " + row[0])
	for id in REQUIRED_WRITERS:
		if not seen.has(id):
			errors.append("required writer missing " + id)
	for row in READERS:
		if seen.has(row[0]):
			errors.append("duplicate reader " + row[0])
		seen[row[0]] = true
		if String(row[2]) != "revealed" and String(row[3]) == "":
			errors.append("authoritative reader without exception row " + row[0])
	for id in REQUIRED_READERS:
		if not seen.has(id):
			errors.append("required reader missing " + id)
	for row in FATE:
		if seen.has(row[0]):
			errors.append("duplicate fate " + row[0])
		seen[row[0]] = true
	for row in KNOWLEDGE_ROWS:
		if row.size() != 7:
			errors.append("knowledge row schema width")
	return {"ok": errors.is_empty(), "errors": errors,
		"defaults": DEFAULTS.size(), "writers": WRITERS.size(),
		"readers": READERS.size(), "fate": FATE.size(),
		"knowledge_rows": KNOWLEDGE_ROWS.size()}


## Refusal helpers: the hazards, enforced as decisions.
static func derivation_refused(source: String) -> bool:
	return source in ["dug_state", "tile_type",
		"creature_presence", "designation_state"]


static func unreveal_refused(writer_id: String) -> bool:
	return writer_id != "w-fixture-staging"


static func authoritative_display_refused(reader_id: String) -> bool:
	for row in READERS:
		if row[0] == reader_id:
			return String(row[2]) != "revealed" \
				and String(row[3]) == ""
	return true


static func missing_field_default() -> bool:
	return false
