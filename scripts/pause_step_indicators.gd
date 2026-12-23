class_name PauseStepIndicators
extends RefCounted
## Prompt 14.14 — Pause/step/indicators and unpause-from-menu. SOLE OWNER.
## Exact-DF evidence first (standing rule): genuine 0.47.05 captures
## 11 fortress, 23 designations, 56 building, 34 stockpiles, 35 zones,
## 38 building tasks, 30 squads (1920x900, viewed) + interface.txt
## [BIND:D_PAUSE][SYM:0:Space] [BIND:D_ONESTEP][KEY:.]
## [BIND:A_WAIT][KEY:.] [BIND:A_SHORT_WAIT][KEY:,]
## [BIND:FPS_UP][SYM:4:Equals] [BIND:FPS_DOWN][SYM:4:Minus]
## init [FPS:NO] [FPS_CAP:100]; d_init [IDLERS:TOP] "IDLERS: <number>".
## Captures CONTRADICT spec interim footer: d/b/p/i/q paused show NO
## Space footer; *PAUSED* top-left (LCYAN on GREEN, row0 x1-8, claim403) is the
## indication, Idlers: 17 top-right (YELLOW on olive). Squads alone
## shows footer "Space: Resume .: One-Step" (ref 30). Evidence ships;
## VRF-14.14-submenu-pause-footer discharged on refs 23/56/34/35/38/30.
## No v50 pause button/speed controls/status bar.
const INTERIM := "candidate project-chosen non-classic"
# 8 mode rows: mode, space, dot, retained, exception
const MODE_ROWS: Array = [
 ["fortress","toggle pause, stay","1 tick, pause","cursor/menu/selection","none verified"],
 ["designate_d","toggle pause, stay in d menu","1 tick, pause, stay","menu/cursor/designations","no Space footer ref23"],
 ["stockpile_p","toggle pause, stay in p menu","1 tick, pause, stay","menu/cursor/selection","no Space footer ref34"],
 ["building_b","toggle pause, stay in b menu","1 tick, pause, stay","menu/cursor/selection","no Space footer ref56"],
 ["zones_i","toggle pause, stay in i menu","1 tick, pause, stay","menu/cursor/selection","no Space footer ref35"],
 ["building_query_q","toggle pause, stay in q menu","1 tick, pause, stay","menu/cursor/selection","no Space footer ref38"],
 ["cursor_modes","toggle pause, stay","1 tick, pause, stay","cursor/anchor/selection","VERIFY exception row"],
 ["squads","toggle pause, stay","1 tick, pause, stay","menu/selection/orders","NO auto-pause; footer ref30"],
]
# 6 control rows: control, effect, default/range (14.7/14.12 cited)
const CONTROL_ROWS: Array = [
 ["fortress .","exactly 1 tick","paused frame-step"],
 ["adventure ,","1 tick","14.12 pinned interface"],
 ["adventure .","10 ticks","14.12 pinned interface"],
 [". while running","pause + 1 tick",INTERIM+" VRF-14.14-verify-1"],
 ["Alt+=","FPS cap +10 (14.7 interim)","default 100 bounds 1..1000 clamp"],
 ["Alt+-","FPS cap -10 (14.7 interim)","default 100 bounds 1..1000 clamp"],
]
const AUTO_PAUSE_EXEMPT: Array[String] = ["squads","main"]
static func auto_pauses_on_entry(screen_id: String) -> bool:
 return not (screen_id in AUTO_PAUSE_EXEMPT)
static func enter_menu(ui: Dictionary, screen_id: String) -> bool:
 # Quoted rule: entering all menus except squads automatically pauses.
 if not auto_pauses_on_entry(screen_id): return false
 if not bool(ui.get("paused",false)):
  ui["paused"]=true; ui["pause_reason"]="menu_auto"
  ui["auto_pause_prior_running"]=true
 return true
static func esc_result(prior_running: bool, auto_paused: bool) -> String:
 # VERIFY VRF-14.14-verify-2 interim: Esc does not restore running;
 # remains paused until Space (never silently unpauses).
 return "remains_paused" if auto_paused or not prior_running else "running"
static func announcement_composition(player_paused: bool, announcement_paused: bool, space_pressed: bool) -> Dictionary:
 # VERIFY VRF-14.14-verify-3 interim composition (12.11 cited):
 # Space clears player pause only; announcement pause stays until
 # dismissal, game never runs under uncleared announcement pause.
 var p := player_paused
 if space_pressed: p = not p
 return {"player_paused":p,"announcement_paused":announcement_paused,
  "running": not p and not announcement_paused}
static func footer_for(mode: String, paused: bool) -> String:
 # Exact refs: main + squads only.
 if mode in ["fortress","main","squads"]:
  return "Space: Resume .: One-Step" if paused else "Space: Pause"
 return ""
static func indicator_rows() -> Array:
 # arrangement, paused text/colour/cell, idler form/colour/cell, fps
 var rows:Array=[]
 for a in ["menu+minimap","menu-wide","menu-right","map-only","minimap-only"]:
  rows.append([a,"*PAUSED* LCYAN on GREEN row0 x1-8","Idlers: n YELLOW on olive row0 right (IDLERS:TOP)","[FPS:NO] default; enabled never displaces"])
 return rows
static func toggle_pause(ui: Dictionary) -> bool:
 ui["paused"]=not bool(ui.get("paused",false))
 ui["pause_reason"]="player" if bool(ui["paused"]) else "running"
 if not bool(ui["paused"]):
  ui["pending_pause"]=false; ui["pending_pause_entry"]={}
 return bool(ui["paused"])
