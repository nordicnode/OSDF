class_name ReportsChrome
extends RefCounted

## Prompt 13.9 — Reports list/detail chrome: rows, unread form, empty text.
## Chrome legs cited by CHR ID from Prompt 8.7 (CHR-LIST-*/CHR-TEXT-*),
## flag colours cited from Prompt 13.3, grouping keys from Prompt 13.5;
## none restated here. Every local string/position is a candidate interim,
## project-chosen, NON-CLASSIC, behind its VRF-13.9-* row until quoted
## genuine 0.47.05 evidence discharges it. PARTIAL: retention-under-flood
## leg owned by Prompt 13.10 (numeric position); not covered here.

const PROMPT_OWNER := "13.9"
const VRF_IDS: Array[String] = [
	"VRF-13.9-list-header-footer", "VRF-13.9-entry-columns",
	"VRF-13.9-unread-marker", "VRF-13.9-group-header",
	"VRF-13.9-detail-chrome", "VRF-13.9-empty-string",
	"VRF-13.9-date-form", "VRF-13.9-group-count-field",
	"VRF-13.9-report-cap-unread", "VRF-13.9-eviction-order",
	"VRF-13.9-report-identity", "VRF-13.9-row-geometry",
]
# Column map (80-col anchor; subject field scales with total columns).
const COL_SELECTOR := 0
const COL_UNREAD := 2
const COL_FLAG := 4
const COL_DATE := 6
const DATE_WIDTH := 22
const COL_SUBJECT := 29
const SUBJECT_WIDTH_80 := 51
const HEADER := "Reports"
const FOOTER := "Enter: View  Esc: Done"
const DETAIL_FOOTER := "Esc: Done"
const EMPTY := "No recent reports."
const ANNOUNCEMENT_ROWS := 3 # cited Prompt 6.13 interim

static func subject_width(total_cols: int) -> int:
	return maxi(1, total_cols - COL_SUBJECT)

static func _blank_row(total_cols: int) -> Array:
	var cells: Array = []
	for i in range(total_cols):
		cells.append(" ")
	return cells

static func _put(cells: Array, col: int, text: String, width: int) -> void:
	var n: int = mini(width, text.length())
	for i in range(n):
		if col + i < cells.size():
			cells[col + i] = text[i]

## Entry row, cell-exact. Returns {row, date_overflow}.
## Date overflow (>22) is stated PARTIAL, never silent truncation of year:
## row shows first 22 and date_overflow=true for caller to report.
static func format_entry(rep: Dictionary, selected: bool, total_cols: int = 80, disambiguator: String = "") -> Dictionary:
	var cells := _blank_row(total_cols)
	if selected:
		cells[COL_SELECTOR] = ">"
	if bool(rep.get("unread", false)):
		cells[COL_UNREAD] = "*"
	var flag: String = str(rep.get("flag_letter", ""))
	if flag.is_empty():
		flag = ReportsSystem.get_report_flag_letter(rep)
	if not flag.is_empty():
		cells[COL_FLAG] = flag[0]
	var date: String = str(rep.get("date_str", ""))
	_put(cells, COL_DATE, date, DATE_WIDTH)
	var subject: String = str(rep.get("subject", rep.get("list_sentence", "")))
	if subject.is_empty():
		subject = ReportsSystem.get_report_list_sentence(rep)
	var sw: int = subject_width(total_cols)
	if not disambiguator.is_empty() and subject.length() > sw - disambiguator.length():
		subject = subject.substr(0, maxi(0, sw - disambiguator.length())) + disambiguator
	_put(cells, COL_SUBJECT, subject, sw)
	return {"row": "".join(cells), "date_overflow": date.length() > DATE_WIDTH}

## Group header: count reserved OUTSIDE truncating label (Round-25 a-C19);
## label clips, count never does. No unread marker ever.
static func format_group(label: String, count: int, flag: String, selected: bool, total_cols: int = 80) -> String:
	var cells := _blank_row(total_cols)
	if selected:
		cells[COL_SELECTOR] = ">"
	if not flag.is_empty():
		cells[COL_FLAG] = flag[0]
	var count_str: String = "(%d)" % count
	var sw: int = subject_width(total_cols)
	var label_w: int = maxi(0, sw - count_str.length() - 1)
	_put(cells, COL_SUBJECT, label, label_w)
	_put(cells, total_cols - count_str.length(), count_str, count_str.length())
	return "".join(cells)

## Identical-after-truncation subjects get shown disambiguator " #<id>".
static func disambiguators(reps: Array, total_cols: int = 80) -> Dictionary:
	var seen: Dictionary = {}
	var out: Dictionary = {}
	var sw: int = subject_width(total_cols)
	for rep_v in reps:
		var rep: Dictionary = rep_v
		var subject: String = str(rep.get("subject", rep.get("list_sentence", "")))
		var key: String = subject.substr(0, sw)
		if seen.has(key):
			out[int(seen[key])] = " #%d" % int(seen[key])
			out[int(rep.get("id", 0))] = " #%d" % int(rep.get("id", 0))
		else:
			seen[key] = int(rep.get("id", 0))
	return out

static func visible_rows(total_rows: int) -> int:
	return maxi(1, total_rows - 1 - 1 - 1 - ANNOUNCEMENT_ROWS)

static func page_step(total_rows: int) -> int:
	return visible_rows(total_rows)

static func clamp_selector(idx: int, total: int) -> int:
	if total <= 0:
		return 0
	return clampi(idx, 0, total - 1)

static func indicator(sel: int, total: int) -> String:
	return "0/0" if total <= 0 else "%d/%d" % [clamp_selector(sel, total) + 1, total]

static func detail_header(subject: String, date: String, total_cols: int = 80) -> String:
	var s: String = subject
	if not date.is_empty():
		s += "  " + date
	return s.substr(0, total_cols)

## Detail wrap: width total-2, indent 2, continuations indent 2.
static func wrap_detail(text: String, total_cols: int = 80) -> Array[String]:
	var width: int = maxi(4, total_cols - 2)
	var out: Array[String] = []
	var line: String = ""
	for word in text.split(" ", false):
		var w: String = word
		while w.length() > width - 2:
			if not line.is_empty():
				out.append("  " + line)
				line = ""
			out.append("  " + w.substr(0, width - 2))
			w = w.substr(width - 2)
		if line.is_empty():
			line = w
		elif line.length() + 1 + w.length() <= width - 2:
			line += " " + w
		else:
			out.append("  " + line)
			line = w
	if not line.is_empty() or out.is_empty():
		out.append("  " + line)
	return out

static func detail_pages(lines: Array, total_rows: int) -> int:
	var per: int = visible_rows(total_rows)
	return maxi(1, int(ceil(float(maxi(1, lines.size())) / float(per))))

static func clamp_page(page: int, pages: int) -> int:
	return clampi(page, 1, maxi(1, pages))

## Unread semantics interim: opening detail marks read; list/cursor do not.
static func on_list_open(rep: Dictionary) -> void:
	pass

static func on_cursor_pass(rep: Dictionary) -> void:
	pass

static func on_detail_open(rep: Dictionary) -> void:
	rep["unread"] = false

## Eviction: total order (tick, sequence ID); trim at tick end only;
## post-trim/same-tick mints never evicted same tick; flags keyed by ID
## ride on the report dicts, never transferred. Cap cited Prompt 13.5.
static func trim_at_tick_end(reports: Array, cap: int, current_tick: int) -> Array:
	var sorted: Array = reports.duplicate()
	sorted.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var ta: int = int(a.get("tick", a.get("created_tick", 0)))
		var tb: int = int(b.get("tick", b.get("created_tick", 0)))
		if ta != tb:
			return ta < tb
		return int(a.get("id", 0)) < int(b.get("id", 0)))
	var excess: int = sorted.size() - cap
	var out: Array = []
	for rep_v in sorted:
		var rep: Dictionary = rep_v
		var t: int = int(rep.get("tick", rep.get("created_tick", 0)))
		if excess > 0 and t < current_tick:
			excess -= 1
			continue
		out.append(rep)
	return out

## Selector restore by ID, fallback next survivor in list order.
static func restore_selector(reports: Array, wanted_id: int, old_order_ids: Array) -> int:
	for i in range(reports.size()):
		if int((reports[i] as Dictionary).get("id", 0)) == wanted_id:
			return i
	var pos: int = old_order_ids.find(wanted_id)
	if pos >= 0:
		for j in range(pos + 1, old_order_ids.size()):
			for i in range(reports.size()):
				if int((reports[i] as Dictionary).get("id", 0)) == int(old_order_ids[j]):
					return i
	return clamp_selector(reports.size() - 1, reports.size())
