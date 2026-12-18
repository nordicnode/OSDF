class_name BoxModal
extends RefCounted
## Prompt 11.6 BOX modal: frame geometry, wrap, hint line, queue presentation.
## ALL figures candidate interim, project-chosen, NON-CLASSIC behind VRF-11.6-*.
## 11.4 owns only-framed-surface/pauses/Enter/repeat; 12.10/12.11 pause/BOX machine
## cited, never restated. Pagination cites 8.7 CHR-TEXT-paging/-indicator.
const VRF_IDS: Array[String] = ["VRF-11.6-box-size-rule","VRF-11.6-border-set","VRF-11.6-title-hint","VRF-11.6-wrap-indent","VRF-11.6-box-colours","VRF-11.6-overflow","VRF-11.6-box-queue","VRF-11.6-box-queue-depth","VRF-11.6-box-dismissal-timing","VRF-11.6-box-order","VRF-11.6-box-formula","VRF-11.6-box-failure"]
const MAX_WRAP := 60
const LINES_PER_PAGE := 17
const MIN_W := 24
const MAX_W := 64
const MIN_H := 5
const MAX_H := 21
const QUEUE_CAP := 32
const HINT_CLOSE := "Enter: Close"
const HINT_MORE := "Enter: More"
# Queue-depth policy (interim, printed): cap 32 open+pending; below cap never
# coalesce; at cap coalesce same family/label into pending entry with
# coalesced_count; distinct family at cap drops incoming lowest-priority
# (info/season) else drops incoming. Never unbounded, never silent: decision returned.
const LOW_PRIORITY_LABELS: Array[String] = ["SEASON_SPRING","SEASON_SUMMER","SEASON_AUTUMN","SEASON_WINTER","WEATHER_CLEAR","RAIN_START","SNOW_START"]
# Disclosure table per BOX label: [label, name_shown, epithet_history, recenter, queue_count]
# Interim: generic beast text, epithet/history withheld, no RECENTER beyond 12.11 row,
# queue count shown. Reject naming/recentring beyond row.
const DISCLOSURE: Array = [
 ["MEGABEAST_ARRIVAL","generic","withheld",false,true],
 ["BEAST_ATTACK","generic","withheld",false,true],
 ["TITAN_ARRIVAL","generic","withheld",false,true],
 ["WEREBEAST_ARRIVAL","generic","withheld",false,true],
 ["UNDEAD_ATTACK","generic","withheld",false,true],
 ["MADE_ARTIFACT","artifact-name-in-text","withheld",false,true],
 ["CARAVAN_ARRIVAL","generic","withheld",false,true],
 ["MONARCH_ARRIVAL","generic","withheld",false,true],
 ["ERA_CHANGE","generic","withheld",false,true],
 ["FEATURE_DISCOVERY","generic","withheld",false,true],
 ["STRUCK_DEEP_METAL","generic","withheld",false,true],
 ["*","generic","withheld",false,true],
]
# Input-ownership precedence (interim): BOX top; underlying modal preserved/resumes.
const PRECEDENCE: Array[String] = ["box","save","trade","embark","text_entry","menu","map"]
const FAILURE_RULES: Dictionary = {
 "rebound_dismissal": "Enter always available exit; rebound key is additional, never replacement",
 "box_over_modal": "BOX renders/owns input above save/embark/trade; underlying modal state preserved and resumes after queue empties",
 "stale_subject": "deleted subject renders generic disclosure text, never stale name/epithet",
 "save_quit_queue": "queue persisted exactly (12.16), never dropped, never blocks save",
}

static func disclosure_for(label: String) -> Dictionary:
	for r in DISCLOSURE:
		if str(r[0]) == label or str(r[0]) == "*":
			return {"label":label,"name_shown":r[1],"epithet_history":r[2],"recenter":r[3],"queue_count_shown":r[4],"interim":"candidate project-chosen non-classic [VRF-11.6-box-queue]"}
	return {}

static func wrap_text(text: String, wrap_w: int) -> Array[String]:
	var out: Array[String] = []
	if wrap_w < 1: wrap_w = 1
	for para in text.split("\n", true):
		if para.is_empty():
			out.append("")
			continue
		var cur := ""
		for raw_word in para.split(" ", false):
			var word := raw_word
			while word.length() > wrap_w:
				if not cur.is_empty():
					out.append(cur); cur = ""
				out.append(word.substr(0, wrap_w))
				word = word.substr(wrap_w)
			if cur.is_empty():
				cur = word
			elif cur.length() + 1 + word.length() <= wrap_w:
				cur += " " + word
			else:
				out.append(cur); cur = word
		out.append(cur)
	if out.is_empty(): out.append("")
	return out

static func geometry(text: String, total_cols: int, total_rows: int, page: int = 0) -> Dictionary:
	var wrap_w: int = mini(MAX_WRAP, maxi(1, total_cols - 4))
	var wrapped := wrap_text(text, wrap_w)
	var pages: int = maxi(1, int(ceil(float(wrapped.size()) / float(LINES_PER_PAGE))))
	var p: int = clampi(page, 0, pages - 1)
	var page_lines: Array[String] = []
	for i in range(p * LINES_PER_PAGE, mini(wrapped.size(), (p + 1) * LINES_PER_PAGE)):
		page_lines.append(wrapped[i])
	var longest := 0
	for l in page_lines: longest = maxi(longest, l.length())
	var box_w: int = clampi(longest + 4, MIN_W, mini(MAX_W, maxi(MIN_W, total_cols)))
	var box_h: int = clampi(page_lines.size() + 4, MIN_H, mini(MAX_H, maxi(MIN_H, total_rows)))
	return {"wrap_width":wrap_w,"wrapped":wrapped,"pages":pages,"page":p,"page_lines":page_lines,
		"box_w":box_w,"box_h":box_h,"left":int(floor(float(total_cols - box_w) / 2.0)),
		"top":int(floor(float(total_rows - box_h) / 2.0)),
		"hint": HINT_MORE if p < pages - 1 else HINT_CLOSE,
		"indicator": "Page %d/%d" % [p + 1, pages]}

static func display_text(entry: Dictionary) -> String:
	# Disclosure + stale subject: only text field renders; never involved/date/location/epithet.
	if bool(entry.get("subject_deleted", false)) or bool(entry.get("stale_subject", false)):
		return str(entry.get("generic_text", "Something has happened."))
	return str(entry.get("text", ""))

static func render(grid: TerminalGrid, ui: Dictionary) -> Rect2i:
	var popup_q: Array = ui.get("popup_queue", []) if ui.get("popup_queue") is Array else []
	if popup_q.is_empty(): return Rect2i()
	var entry: Dictionary = popup_q[0]
	var page: int = int(ui.get("box_page", 0))
	var g := geometry(display_text(entry), grid.cols, grid.rows, page)
	ui["box_page"] = int(g["page"])
	var bx: int = g["left"]; var by: int = g["top"]; var bw: int = g["box_w"]; var bh: int = g["box_h"]
	grid.fill_rect(bx, by, bw, bh, CP437.G_SPACE, CP437.BLACK, CP437.BLACK)
	grid.set_cell(bx, by, CP437.G_BOX_TL, CP437.WHITE, CP437.BLACK)
	grid.set_cell(bx + bw - 1, by, CP437.G_BOX_TR, CP437.WHITE, CP437.BLACK)
	grid.set_cell(bx, by + bh - 1, CP437.G_BOX_BL, CP437.WHITE, CP437.BLACK)
	grid.set_cell(bx + bw - 1, by + bh - 1, CP437.G_BOX_BR, CP437.WHITE, CP437.BLACK)
	for cx in range(bx + 1, bx + bw - 1):
		grid.set_cell(cx, by, CP437.G_BOX_H, CP437.WHITE, CP437.BLACK)
		grid.set_cell(cx, by + bh - 1, CP437.G_BOX_H, CP437.WHITE, CP437.BLACK)
	for cy in range(by + 1, by + bh - 1):
		grid.set_cell(bx, cy, CP437.G_BOX_V, CP437.WHITE, CP437.BLACK)
		grid.set_cell(bx + bw - 1, cy, CP437.G_BOX_V, CP437.WHITE, CP437.BLACK)
	var lines: Array = g["page_lines"]
	for i in range(lines.size()):
		grid.put_text(bx + 2, by + 1 + i, str(lines[i]), CP437.LGRAY, CP437.BLACK, bw - 4)
	# blank row is by+bh-3 (fill), hint row by+bh-2, bottom border by+bh-1
	grid.put_text(bx + 2, by + bh - 2, str(g["hint"]), CP437.DGRAY, CP437.BLACK, bw - 4)
	var right := ""
	if int(g["pages"]) > 1: right = str(g["indicator"])
	if popup_q.size() > 1:
		right = (right + " " if not right.is_empty() else "") + "+%d waiting" % (popup_q.size() - 1)
	if not right.is_empty():
		grid.put_text(bx + bw - 2 - right.length(), by + bh - 2, right, CP437.DGRAY, CP437.BLACK, right.length())
	return Rect2i(bx, by, bw, bh)

static func enqueue_decision(open_count: int, pending: Array, entry: Dictionary) -> Dictionary:
	if open_count + pending.size() < QUEUE_CAP:
		return {"action":"enqueue","coalesced_count":0}
	var label := str(entry.get("event_type", ""))
	for pe in pending:
		if pe is Dictionary and str(pe.get("event_type","")) == label:
			return {"action":"coalesce","coalesced_count":int(pe.get("coalesced_count",1)) + 1}
	return {"action":"drop_incoming","coalesced_count":0,"reason":"queue cap %d, distinct family" % QUEUE_CAP}

static func sort_pending(pending: Array) -> Array:
	var arr := pending.duplicate()
	arr.sort_custom(func(a, b): return int(a.get("seq", a.get("id",0))) < int(b.get("seq", b.get("id",0))))
	return arr

static func record_dismissal_intent(ui: Dictionary, entry: Dictionary, tick: int) -> Dictionary:
	var intents: Array = ui.get("box_dismissal_intents", []) if ui.get("box_dismissal_intents") is Array else []
	var rec := {"seq":int(entry.get("seq", entry.get("id",0))),"id":int(entry.get("id",0)),
		"queued_tick":tick,"resolution_tick":-1,"paused_at_dismissal":bool(ui.get("paused", false))}
	intents.append(rec); ui["box_dismissal_intents"] = intents
	return rec

static func apply_dismissal_intents(ui: Dictionary, tick: int, paused: bool) -> Array:
	# All dismissals in one paused interval resolve at first tick after unpause, seq order.
	var intents: Array = ui.get("box_dismissal_intents", []) if ui.get("box_dismissal_intents") is Array else []
	if paused: return intents
	var pending: Array = []
	for r in intents:
		if int(r.get("resolution_tick",-1)) < 0: pending.append(r)
	pending.sort_custom(func(a,b): return int(a["seq"]) < int(b["seq"]))
	for r in pending: r["resolution_tick"] = tick
	ui["box_dismissal_intents"] = intents
	return intents
