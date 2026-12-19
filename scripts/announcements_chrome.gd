class_name AnnouncementsChrome
extends RefCounted

## Prompt 12.20 — Announcements list screen chrome.
## Owns only operated list furniture: header, date column, wrap, footer,
## empty text, display order, opening position. Generation/routing/retention/
## colours/zoom cited Prompt 12.6; selector/indicator/paging cited CHR-LIST-*
## Prompt 8.7; same-tick order (tick, sequence ID) cited Prompt 12.22.
## Every local string/position candidate interim, project-chosen, NON-CLASSIC,
## behind VRF-12.20-* rows. PARTIAL while rows open; discharged=0.

const PROMPT_OWNER := "12.20"
const VRF_IDS: Array[String] = [
	"VRF-12.20-header", "VRF-12.20-date-column", "VRF-12.20-wrap",
	"VRF-12.20-footer-keys", "VRF-12.20-empty", "VRF-12.20-display-order",
	"VRF-12.20-date-column-overflow", "VRF-12.20-list-while-running",
	"VRF-12.20-entry-identity", "VRF-12.20-row-budget",
	"VRF-12.20-log-recovery",
]
const HEADER := "Announcements"
const FOOTER := "+/-: Scroll  Enter: Zoom to location  Esc: Done"
const EMPTY := "No recent announcements."
const COL_SELECTOR := 0
const COL_DATE := 2
const DATE_WIDTH := 22
const COL_TEXT := 25
const TEXT_WIDTH_80 := 55
const ANNOUNCEMENT_ROWS := 0 # full-screen list, stated explicitly
const MALFORMED := "[malformed announcement entry]"
const MONTHS: Array[String] = TickPhaseCalendar.MONTHS # Prompt 14.15 owner

static func ordinal_suffix(day: int) -> String:
	return TickPhaseCalendar.ordinal_suffix(day)

static func format_date(day: int, month: String, year: int) -> String:
	# Exact ref 16 form, no "of" (Prompt 14.15 discharged).
	return TickPhaseCalendar.format_date(day, month, year)

## Stored tick date rendered once; never re-derived at render (a-C9).
## Accepts stored exact "1st Granite, 251"; legacy interim "of"/Yr forms normalised.
static func entry_date(e: Dictionary) -> String:
	if e.has("day") and e.has("month") and e.has("year"):
		return format_date(int(e["day"]), str(e["month"]), int(e["year"]))
	var s := str(e.get("date_str", e.get("date", ""))).strip_edges()
	if s.is_empty():
		return ""
	if " of " in s:
		return s.replace(" of ", " ")
	var parts := s.split(" ", false)
	if parts.size() >= 4 and parts[0] == "Yr":
		return format_date(int(parts[3]), parts[2], int(parts[1]))
	if parts.size() >= 3:
		return "%s %s" % [parts[0], " ".join(parts.slice(1))]
	return s

static func date_overflow(date: String) -> bool:
	return date.length() > DATE_WIDTH

## Overflow ruling interim: date column widens, text shifts right, date
## never truncated. Longest exact form "28th Limestone, 999" is 19 cells.
static func text_col_for(entries: Array) -> int:
	var w := DATE_WIDTH
	for e_v in entries:
		w = maxi(w, entry_date(e_v).length())
	return COL_DATE + w + 1

static func text_width(total_cols: int, text_col: int = COL_TEXT) -> int:
	return maxi(1, total_cols - text_col)

static func wrap_text(text: String, width: int) -> Array[String]:
	var w := maxi(1, width)
	var out: Array[String] = []
	var line := ""
	for word_v in text.replace("\n", " ").replace("\r", "").split(" ", false):
		var word := str(word_v)
		while word.length() > w:
			if not line.is_empty():
				out.append(line)
				line = ""
			out.append(word.substr(0, w))
			word = word.substr(w)
		if line.is_empty():
			line = word
		elif line.length() + 1 + word.length() <= w:
			line += " " + word
		else:
			out.append(line)
			line = word
	if not line.is_empty() or out.is_empty():
		out.append(line)
	return out

## Malformed ruling interim: skip-with-marker, never silent identity shift.
## Duplicate ID: first wins, later becomes marker with synthetic negative ID.
## Unparseable/missing date: marker date, entry identity preserved.
static func sanitize(entries: Array) -> Array:
	var seen := {}
	var out: Array = []
	var synth := -1
	for e_v in entries:
		if not (e_v is Dictionary):
			out.append({"id": synth, "seq": synth, "tick": 0, "text": MALFORMED, "date_str": "", "malformed": true})
			synth -= 1
			continue
		var e: Dictionary = (e_v as Dictionary).duplicate()
		var id := int(e.get("id", 0))
		if id == 0 or seen.has(id) or str(e.get("text", "")).is_empty():
			out.append({"id": synth, "seq": int(e.get("seq", synth)), "tick": int(e.get("tick", 0)), "text": MALFORMED, "date_str": entry_date(e), "malformed": true, "orig_id": id})
			synth -= 1
			continue
		seen[id] = true
		if entry_date(e).is_empty():
			e["date_str"] = "Date unknown"
			e["malformed_date"] = true
		out.append(e)
	return out

## Chronological oldest top, newest bottom; same-tick (tick, sequence ID).
static func ordered(entries: Array) -> Array:
	var out := sanitize(entries)
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var ta := int(a.get("tick", 0)); var tb := int(b.get("tick", 0))
		if ta != tb: return ta < tb
		return int(a.get("seq", a.get("id", 0))) < int(b.get("seq", b.get("id", 0))))
	return out

static func visible_rows(total_rows: int) -> int:
	# Local anchors win: header0 blank1 body2..rows-3 blank rows-2 footer rows-1.
	return maxi(1, total_rows - 4 - ANNOUNCEMENT_ROWS)

static func page_step(total_rows: int) -> int:
	return visible_rows(total_rows)

static func clamp_selector(idx: int, total: int) -> int:
	return 0 if total <= 0 else clampi(idx, 0, total - 1)

static func indicator(sel: int, total: int) -> String:
	return "0/0" if total <= 0 else "%d/%d" % [clamp_selector(sel, total) + 1, total]

static func opening_index(entries: Array) -> int:
	return maxi(0, entries.size() - 1)

## Selector anchored by entry ID under append/trim; fallback next survivor
## by (tick, sequence ID) in old order, else previous, else empty (0).
static func restore_selector(entries: Array, wanted_id: int, old_order_ids: Array) -> int:
	for i in range(entries.size()):
		if int((entries[i] as Dictionary).get("id", 0)) == wanted_id:
			return i
	var pos := old_order_ids.find(wanted_id)
	if pos >= 0:
		for j in range(pos + 1, old_order_ids.size()):
			for i in range(entries.size()):
				if int((entries[i] as Dictionary).get("id", 0)) == int(old_order_ids[j]):
					return i
		for j in range(pos - 1, -1, -1):
			for i in range(entries.size()):
				if int((entries[i] as Dictionary).get("id", 0)) == int(old_order_ids[j]):
					return i
	return opening_index(entries)

## Location precedence interim: stored event tile wins; entity only when no
## coordinates. Culled/moved entity never re-points at current occupant.
## No/abstract location: pinned no-op {} (camera unmoved, no error text).
static func recentre_target(e: Dictionary) -> Dictionary:
	if bool(e.get("has_location", false)) and e.get("x") != null and e.get("y") != null and e.get("z") != null:
		return {"kind": "tile", "x": int(e["x"]), "y": int(e["y"]), "z": int(e["z"])}
	var ents: Array = e.get("involved_entities", [])
	if not ents.is_empty() and ents[0] is Dictionary and int((ents[0] as Dictionary).get("id", 0)) != 0:
		return {"kind": "entity", "id": int((ents[0] as Dictionary)["id"])}
	return {}

## Body lines for ordered entries. Each: {entry_index,id,first,date,text,fg}
static func body_lines(entries: Array, total_cols: int) -> Dictionary:
	var tc := text_col_for(entries)
	var tw := text_width(total_cols, tc)
	var lines: Array = []
	for i in range(entries.size()):
		var e: Dictionary = entries[i]
		var wrapped := wrap_text(str(e.get("text", "")), tw)
		for k in range(wrapped.size()):
			lines.append({"entry_index": i, "id": int(e.get("id", 0)), "first": k == 0,
				"date": entry_date(e) if k == 0 else "", "text": wrapped[k],
				"fg": int(e.get("color_slot", e.get("color", 7))) & 15})
	return {"lines": lines, "text_col": tc, "text_width": tw}

## Scroll offset (in lines) keeping selected entry visible; opening newest
## last line above footer. Over-page entry: line-wise scroll, still one entry.
static func scroll_for(lines: Array, sel_entry: int, total_rows: int, prev_offset: int = -1) -> int:
	var vis := visible_rows(total_rows)
	if lines.is_empty():
		return 0
	var first := -1
	var last := -1
	for i in range(lines.size()):
		if int((lines[i] as Dictionary)["entry_index"]) == sel_entry:
			if first < 0: first = i
			last = i
	if first < 0:
		return clampi(maxi(0, prev_offset), 0, maxi(0, lines.size() - vis))
	var off := prev_offset
	if off < 0:
		off = maxi(0, last - vis + 1) # opening: newest last line visible
	if first < off:
		off = first
	elif last >= off + vis:
		off = last - vis + 1
		if last - first + 1 > vis:
			off = first # over-page: show from its first line, page line-wise
	return clampi(off, 0, maxi(0, lines.size() - vis))

## Full frame as strings (80x25 anchors; scales by derivation).
static func frame(entries_in: Array, total_cols: int = 80, total_rows: int = 25, sel_entry: int = -1, prev_offset: int = -1) -> Dictionary:
	var entries := ordered(entries_in)
	var sel := opening_index(entries) if sel_entry < 0 else clamp_selector(sel_entry, entries.size())
	var rows: Array[String] = []
	for r in range(total_rows):
		rows.append(" ".repeat(total_cols))
	rows[0] = (HEADER + " ".repeat(total_cols)).substr(0, total_cols)
	rows[total_rows - 1] = (FOOTER + " ".repeat(total_cols)).substr(0, total_cols)
	var ind := indicator(sel, entries.size())
	var fx := total_cols - ind.length()
	if fx > FOOTER.length():
		rows[total_rows - 1] = rows[total_rows - 1].substr(0, fx) + ind
	if entries.is_empty():
		rows[2] = ("  " + EMPTY + " ".repeat(total_cols)).substr(0, total_cols)
		return {"rows": rows, "entries": entries, "selected": 0, "offset": 0, "indicator": ind, "text_col": COL_TEXT}
	var bl := body_lines(entries, total_cols)
	var lines: Array = bl["lines"]
	var tc := int(bl["text_col"])
	var off := scroll_for(lines, sel, total_rows, prev_offset)
	var vis := visible_rows(total_rows)
	for k in range(vis):
		var li := off + k
		if li >= lines.size():
			break
		var ln: Dictionary = lines[li]
		var cells: Array = []
		for c in range(total_cols): cells.append(" ")
		if bool(ln["first"]) and int(ln["entry_index"]) == sel:
			cells[COL_SELECTOR] = ">"
		var date := str(ln["date"])
		for c in range(mini(date.length(), tc - COL_DATE - 1)):
			cells[COL_DATE + c] = date[c]
		var text := str(ln["text"])
		for c in range(mini(text.length(), total_cols - tc)):
			cells[tc + c] = text[c]
		rows[2 + k] = "".join(cells)
	return {"rows": rows, "entries": entries, "selected": sel, "offset": off, "indicator": ind, "text_col": tc, "lines": lines}
