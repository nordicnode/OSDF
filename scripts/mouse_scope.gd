class_name MouseScope
extends RefCounted
## Prompt 9.1 sole owner: classic mouse scope, closed list of 13 areas.
## Evidence: genuine 0.47.05 init.txt [MOUSE:YES] (line 121, "Change this
## to NO if you don't want to have the mouse involved at all") and
## [MOUSE_PICTURE:NO]; ref 20-options-esc.png pins Esc label
## "Music and Sound" and "Export Local Image". Per-area left/right/wheel
## behaviour otherwise unpinned: VERIFY per row, right/wheel do nothing
## until pinned, never assigned by analogy. No prompt length cap (Mikey
## 2026-12-18): full detail here.
## Right-click classic behaviours are exactly these 4, catalogued only:
const RIGHT_CLICK_BEHAVIOURS := ["scroll_list", "cycle_tabs", "move_cursor", "border_move_view"]
const MOUSE_REQUIRED_SCREEN := "world_painter"
const WORLD_PAINTER_HELP := "Painting requires the mouse. Every other part of the game is fully completable by keyboard alone."
# [id, label, left, right, drag, wheel, keyboard_path, evidence]
const AREAS := [
 ["advanced_worldgen", "Advanced world generation", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "arrows/Enter/Esc parameter editing", "VERIFY"],
 ["arena_creature_creation", "Arena creature creation", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "arrows/Enter creature setup", "VERIFY"],
 ["esc_music_entry", "Music and Sound", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "Esc menu arrows/Enter", "label pinned ref20-options-esc; behaviour VERIFY"],
 ["local_image_export", "Export Local Image", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "Esc menu Export Local Image, arrows/Enter", "label pinned ref20; behaviour VERIFY"],
 ["designations_menu_top", "Designations menu (top only, not submenus)", "move cursor to tile + confirm designation, same validity/confirmation as Enter", "none-unpinned", true, "none-unpinned", "d, cursor keys, Enter", "live; submenu exclusion VERIFY"],
 ["burrows", "Burrows", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "w, arrows/Enter", "VERIFY"],
 ["nobles", "Nobles and administrators", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "n, arrows/Enter", "VERIFY"],
 ["military", "Military", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "m, arrows/Tab/Enter", "VERIFY"],
 ["custom_stockpile_settings", "Custom stockpile settings", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "p then custom settings keys", "VERIFY"],
 ["health", "Health", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "z health tab keys", "VERIFY"],
 ["economic_stone", "Economic stone", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "z stone tab keys", "VERIFY"],
 ["move_goods_to_depot", "Move goods to depot", "catalogued-VERIFY", "none-unpinned", false, "none-unpinned", "depot trade keys", "VERIFY"],
 ["world_painter", "World painter", "paint (mouse required)", "none-unpinned", true, "none-unpinned", "none for painting; all other screens keyboard-complete", "VERIFY; requirement stated in help"],
]
static func count() -> int: return AREAS.size()
static func is_allowed(area_id: String) -> bool:
 for r in AREAS:
  if r[0] == area_id: return true
 return false
static func row(area_id: String) -> Array:
 for r in AREAS:
  if r[0] == area_id: return r
 return []
## button: "left"/"right"/"wheel"/"hover"/"drag". Unlisted, right, wheel,
## hover, and MOUSE off always "none": never cancel, never z-change,
## never selector move. Left only in catalogued areas; drag only where row says.
static func effect(area_id: String, button: String, mouse_on: bool) -> String:
 if not mouse_on: return "none"
 var r := row(area_id)
 if r.is_empty(): return "none"
 if button == "left": return str(r[2])
 if button == "drag" and bool(r[4]): return str(r[2])
 return "none"
## Live menu id -> catalogued area, "" = clicks ignored entirely.
## Designation submenus/properties, stockpile placement, build placement,
## look, units, stocks, main menu: unlisted, keyboard-only.
static func area_for_menu(menu_id: String) -> String:
 match menu_id:
  "designate": return "designations_menu_top"
  "burrows": return "burrows"
  "nobles": return "nobles"
  "military": return "military"
  _: return ""
