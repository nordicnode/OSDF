class_name LookPanelGeometry
extends RefCounted
## Prompt 15.3 sole owner: look panel geometry/footer/cursor.
## Audit22 genuine fortress look (look-precision-identity scenario,
## 1600x900 viewed): header "s: Search" (s RED, label WHITE) above
## entries, NO section rows, indent rx+1, selected = bright natural
## colour (creature LGRAY->WHITE, item BROWN->YELLOW, fluid BLUE->
## LBLUE); ref25 blue-selected/no-header form is not fortress look.
## unselected natural colour (Apple leaves GREEN 0,128,0), environment
## row 19 (Inside BROWN/Light YELLOW/Above Ground LGREEN), footer row 22
## ESC: Done +-*/: Scroll (keys LGREEN, labels WHITE), map cursor X yellow.
## Spec header/sections/footer interims struck, not shipped. Open VERIFY:
## row truncation (long names) and empty-section form (bare tile) - no
## genuine capture pins either; interim hard-truncate, no (none) rows.
const ENTRY_INDENT := 1
const ENTRY_TOP_OFFSET := 1 # below menu_top row: entries start row 2 at 80x25
const ENV_FROM_BOTTOM := 6 # env row 19 of 25
const FOOTER_FROM_BOTTOM := 3 # footer row 22 of 25
const SELECTED_FG := 9 # legacy ref25 value, unused by fortress look (audit22)
static func brighten(fg: int) -> int:
	return fg + 8 if fg >= 0 and fg < 8 else fg # LGRAY7->WHITE15, BROWN6->YELLOW14
const CURSOR_GLYPH := "X"
const CURSOR_FG := 14 # CP437.YELLOW
const HEADER := "s: Search" # audit22 genuine fortress look
const SECTIONS: Array = [] # none ship
static func truncate_row(text: String, width: int) -> String:
	# interim VERIFY VRF-15.3-row-truncation: hard truncate, no ellipsis
	return text.substr(0, maxi(0, width - ENTRY_INDENT))
static func scroll_window(count: int, sel: int, capacity: int) -> Vector2i:
	# keep selected visible, no scrollbar/marker invented
	if count <= capacity or capacity <= 0: return Vector2i(0, count)
	var start: int = clampi(sel - capacity + 1, 0, count - capacity)
	if sel < start: start = sel
	return Vector2i(start, start + capacity)
static func validate() -> Array:
	var e: Array = []
	if HEADER != "s: Search" or not SECTIONS.is_empty(): e.append("header/sections")
	if brighten(7) != 15 or brighten(6) != 14 or brighten(1) != 9 or brighten(15) != 15: e.append("brighten")
	if truncate_row("abcdefghijklmnopqrstuvwxyz0123456789", 30).length() != 29: e.append("truncate")
	if scroll_window(50, 49, 10) != Vector2i(40, 50): e.append("scroll end")
	if scroll_window(50, 0, 10) != Vector2i(0, 10): e.append("scroll start")
	if scroll_window(3, 2, 10) != Vector2i(0, 3): e.append("scroll small")
	return e
