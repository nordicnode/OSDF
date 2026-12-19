class_name TabArrangements
extends RefCounted
## Prompt 11.3 sole owner. Evidence: genuine 0.47.05 captures refs 11-15
## (80x25): FIVE Tab arrangements, contradicting spec interim 3 rows
## (single/double/hidden) and 32/64/0 menu cols. Evidence ships.
## Cycle: menu+minimap -> menu-wide -> menu-right -> map-only ->
## minimap-only -> wrap. Top bar survivors in every arrangement:
## *PAUSED* (when paused), alert letters (SIEGE etc), Dwarf Fortress
## title, Idlers: N, z indication (right-edge strip in refs; our Z field
## interim). FPS: [FPS:NO] default absent; [FPS:YES] sim(gfx) at interim
## cell (0,0) [VRF-14.7-fps-counter-position OPEN].
const ARRANGEMENTS: Array = [
 ["menu_and_minimap",true,true,"ref11"],["menu_wide",true,false,"ref12"],
 ["menu_right",true,false,"ref13"],["map_only",false,false,"ref14"],
 ["minimap_only",false,true,"ref15"]]
const SURVIVORS: Array[String] = ["pause","alerts","idlers","fps","zlevel"]
const BAN_LIST: Array[String] = ["date","season","wealth","population","menu_fragment","announcement_line_as_survivor","invented_badge","viewport_rectangle"]
const ANNOUNCEMENT_LINES := 1 # one centred line in bottom frame row, pinned live capture
const ANNOUNCEMENT_RESERVED_ROWS := 0 # no reserved band; map to row above frame
const MINIMAP_MARKER := "X" # single cell, rectangle count 0
const START_ARRANGEMENT := 0
const PERSISTS_ACROSS_SAVE_LOAD := false # interim, reset to start on load
static func next_arrangement(cur: int) -> int:
	return (cur + 1) % ARRANGEMENTS.size()
static func survivors(state: Dictionary) -> Array:
	var out: Array = []
	if bool(state.get("paused",false)): out.append("pause")
	if str(state.get("alert","")) != "": out.append("alerts")
	out.append("idlers")
	if bool(state.get("fps_on",false)): out.append("fps")
	out.append("zlevel")
	return out
static func minimap_tiles_per_cell(embark_tiles_x: int, embark_tiles_y: int, mm_cols: int, mm_rows: int) -> Vector2i:
	if mm_cols <= 0 or mm_rows <= 0: return Vector2i.ZERO
	return Vector2i(ceili(float(embark_tiles_x)/mm_cols), ceili(float(embark_tiles_y)/mm_rows))
