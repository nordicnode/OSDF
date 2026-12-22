class_name ViewCreatureSubviews
extends RefCounted

## Prompt 16.4 sole owner: view-creature sub-views g/i/p/w panels,
## z status (St), Enter: View Activity in g. Distinct file/class
## from Prompt 16 InspectionModes (inspection_modes.gd), Prompt
## 16.1 ViewModeActions (view_mode_actions.gd), Prompt 16.2
## nearest-creature selection (also inspection_modes.gd) and
## Prompt 16.3 BuildingContents (building_contents.gd), whose
## owners stay untouched and are re-validated preserved in the
## gate; no earlier view-creature sub-view frame owner exists.
## Routes: g general (Gen; inside it c Combat, b Labor, m Misc,
## Enter: View Activity), i inventory (Inv), p preferences (Prf;
## inside it l profession, a pet, e expel), w wounds (Wnd), z
## status (St) full-screen, not a profile panel. Enter is not a
## peer route: "Enter: View Activity" in the g footer only.
## Selector/scroll/pagination/text-entry chrome cites Prompt 8.7
## CHR right-column rows by label, never redefined here; menu
## column width W cites Prompt 6.13 geometry (FortressLayoutTable
## MENU_PANE_COLS), never a second width. Subject invalidation
## while open is Prompt 16.6's (VRF-16.6-panel-invalidation),
## cited never restated: a dead/removed subject is refused here,
## never silently presented live and actionable, and no private
## close/freeze/retarget rule is invented.
## PARTIAL naming all 8 open rows VRF-16.4-subview-letters,
## VRF-16.4-general-mock, VRF-16.4-inventory-mock,
## VRF-16.4-preferences-labors-mock, VRF-16.4-wounds-colour-scale,
## VRF-16.4-profile-mock, VRF-16.4-job-mock and
## VRF-16.4-footer-hints (owner Prompt 16.4, deadline before
## Prompt 17 is implemented): pinned letters/labels below are
## classic only where evidenced (captures 54/55/63-67,
## interface.txt binds); every interim mock is project-chosen,
## non-classic and labelled interim in frame metadata, and no
## interim ships as classic. Corrected scopes, IDs retained:
## preferences-labors = p preferences plus g's b Labor route,
## profile = z status (St), job = Enter: View Activity. Owner
## not yet wired into the live view-units panel.

const PROMPT_OWNER := "16.4"
const INTERIM_LABEL := "project-chosen, non-classic, interim"
const CHROME_CITED := "8.7" # CHR right-column rows, by label only
const GEOMETRY_CITED := "6.13" # menu-column width W identity
const DEFAULT_WIDTH := 30 # FortressLayoutTable.MENU_PANE_COLS (W)
const DEFAULT_HEIGHT := 25
const STATUS_WIDTH := 80 # z is full-screen, not menu-column
const NICKNAME_LABEL := "Nickname: " # interim, Prompt 8.7 entry
const NICKNAME_MAX := 32 # VRF-8.5-max-nickname interim, cited
const VRF_IDS: Array[String] = [
	"VRF-16.4-subview-letters",
	"VRF-16.4-general-mock",
	"VRF-16.4-inventory-mock",
	"VRF-16.4-preferences-labors-mock",
	"VRF-16.4-wounds-colour-scale",
	"VRF-16.4-profile-mock",
	"VRF-16.4-job-mock",
	"VRF-16.4-footer-hints",
]
const VRF_INVALIDATION := "VRF-16.6-panel-invalidation"
const TABS_FOOTER := "g:Gen i:Inv p:Prf w:Wnd z:St" # pinned 63-66
const DONE_FOOTER := "ESC: Done f: Follow v: Next" # pinned 63-66
const GEN_FOOTER := "c: Combat b: Labor m: Misc" # pinned 63
const ACTIVITY_FOOTER := "Enter: View Activity" # pinned, g only
const CHILD_PREFS := "A child does as it pleases!" # pinned 65
# Interim wounds colour scale, palette names only (grey spelled
# grey); unharmed white cited from Prompt 16.1.
const WOUND_COLOURS := {
	"unharmed": "white",
	"minor": "yellow",
	"serious": "light red",
	"critical": "red",
	"missing": "red",
	"healed": "light grey",
	"scarred": "light grey",
}
const WOUND_TEXT := {
	"unharmed": "Unharmed",
	"minor": "Minor injury",
	"serious": "Serious injury",
	"critical": "Critical",
	"missing": "Missing",
	"healed": "Healed",
	"scarred": "Scarred",
}
const PALETTE: Array[String] = ["black", "blue", "green", "cyan",
	"red", "magenta", "brown", "light grey", "dark grey",
	"light blue", "light green", "light cyan", "light red",
	"light magenta", "yellow", "white"]
const ROUTES := [
	{"key": "g", "label": "Gen", "bind": "UNITVIEW_GEN"},
	{"key": "i", "label": "Inv", "bind": "UNITVIEW_INV"},
	{"key": "p", "label": "Prf", "bind": "UNITVIEW_PRF"},
	{"key": "w", "label": "Wnd", "bind": "UNITVIEW_WND"},
	{"key": "z", "label": "St", "bind": "UNITVIEW_PRF_VIEW"},
]
const GEN_ROUTES := {"c": "Combat", "b": "Labor", "m": "Misc"}
const PREF_ROUTES := {"l": "Profession", "a": "Pet", "e": "Expel"}


static func _seg(row: int, col: int, text: String, fg: String,
		kind: String) -> Dictionary:
	return {"row": row, "col": col, "text": text, "fg": fg,
		"bg": "black", "kind": kind}


static func _frame(tab: String, width: int, height: int,
		subject: Dictionary) -> Dictionary:
	return {"tab": tab, "width": width, "height": height,
		"subject_id": int(subject.get("id", -1)),
		"segments": [], "footer": [], "verify": [],
		"interim": true, "interim_label": INTERIM_LABEL,
		"chrome_cited": CHROME_CITED,
		"geometry_cited": GEOMETRY_CITED,
		"invalid_subject": false, "actionable": true}


static func _header(f: Dictionary, subject: Dictionary,
		sub_view: String) -> void:
	# Interim frame row 0 "<name> - <sub-view>" white on black,
	# hard-truncated at W-1; row 1 blank; fields from row 2.
	var name: String = str(subject.get("name", "creature"))
	f["segments"].append(_seg(0, 0,
		("%s - %s" % [name, sub_view]).substr(0, int(f["width"])),
		"white", "interim-header"))


static func _footer(f: Dictionary, lines: Array,
		kind: String) -> void:
	# Footer pinned to the last rows, from column 0, truncated.
	var h: int = int(f["height"])
	var w: int = int(f["width"])
	for i in lines.size():
		var row: int = h - lines.size() + i
		f["footer"].append(str(lines[i]).substr(0, w))
		f["segments"].append(_seg(row, 0,
			str(lines[i]).substr(0, w), "light grey", kind))


static func _refused(tab: String, width: int, height: int,
		subject: Dictionary) -> Dictionary:
	# 16.6 cited: never present a dead/removed subject as live.
	var f := _frame(tab, width, height, subject)
	f["invalid_subject"] = true
	f["actionable"] = false
	f["verify"] = [VRF_INVALIDATION]
	return f


static func _dead(subject: Dictionary) -> bool:
	return subject.is_empty() or not bool(subject.get("alive", true)) \
		or bool(subject.get("removed", false))


static func general_frame(subject: Dictionary, skills: Array,
		width: int = DEFAULT_WIDTH,
		height: int = DEFAULT_HEIGHT) -> Dictionary:
	if _dead(subject):
		return _refused("g", width, height, subject)
	var f := _frame("g", width, height, subject)
	f["verify"] = ["VRF-16.4-general-mock",
		"VRF-16.4-subview-letters", "VRF-16.4-footer-hints"]
	_header(f, subject, "Gen")
	# Interim g order: name, occupation/profession, then skills.
	# Label column 0 width 14, value column 15 width W-15.
	var fields := [["Name", str(subject.get("name", ""))],
		["Occupation", str(subject.get("profession", ""))]]
	var y := 2
	for fld in fields:
		f["segments"].append(_seg(y, 0,
			str(fld[0]).substr(0, 14), "yellow", "interim-label"))
		f["segments"].append(_seg(y, 15,
			str(fld[1]).substr(0, maxi(0, width - 15)),
			"light grey", "interim-value"))
		y += 1
	if skills.is_empty():
		f["segments"].append(_seg(y, 2, "(none)", "dark grey",
			"interim-empty"))
	else:
		for sk in skills:
			if y >= height - 4:
				break # overflow scrolls, Prompt 8.7 CHR cited
			var sname: String = str(sk.get("name", "")) \
				if sk is Dictionary else str(sk)
			var level: String = str(sk.get("level", "")) \
				if sk is Dictionary else ""
			f["segments"].append(_seg(y, 2, sname.substr(0, 20),
				"light grey", "interim-skill"))
			f["segments"].append(_seg(y, 23,
				level.substr(0, maxi(0, width - 23)),
				"light grey", "interim-skill-level"))
			y += 1
	_footer(f, [GEN_FOOTER, ACTIVITY_FOOTER, TABS_FOOTER,
		DONE_FOOTER], "pinned-footer")
	return f


static func labor_frame(subject: Dictionary, labors: Array,
		width: int = DEFAULT_WIDTH,
		height: int = DEFAULT_HEIGHT) -> Dictionary:
	# Interim b-Labor mock on g's b route, never inside p.
	if _dead(subject):
		return _refused("b", width, height, subject)
	var f := _frame("b", width, height, subject)
	f["verify"] = ["VRF-16.4-preferences-labors-mock",
		"VRF-16.4-footer-hints"]
	_header(f, subject, "Labor")
	var y := 2
	if labors.is_empty():
		f["segments"].append(_seg(y, 2, "(none)", "dark grey",
			"interim-empty"))
	else:
		for lb in labors:
			if y >= height - 2:
				break
			var on: bool = bool(lb.get("on", false)) \
				if lb is Dictionary else false
			var lname: String = str(lb.get("name", "")) \
				if lb is Dictionary else str(lb)
			f["segments"].append(_seg(y, 2, lname.substr(0, 20),
				"light grey", "interim-labor"))
			f["segments"].append(_seg(y, 23,
				("On" if on else "Off").substr(0,
					maxi(0, width - 23)),
				"light green" if on else "dark grey",
				"interim-labor-state"))
			y += 1
	_footer(f, [TABS_FOOTER, DONE_FOOTER], "interim-footer")
	return f


static func inventory_frame(subject: Dictionary, items: Array,
		width: int = DEFAULT_WIDTH,
		height: int = DEFAULT_HEIGHT) -> Dictionary:
	if _dead(subject):
		return _refused("i", width, height, subject)
	var f := _frame("i", width, height, subject)
	f["verify"] = ["VRF-16.4-inventory-mock",
		"VRF-16.4-subview-letters", "VRF-16.4-footer-hints"]
	_header(f, subject, "Inv")
	var y := 2
	if items.is_empty():
		f["segments"].append(_seg(y, 2, "(none)", "dark grey",
			"interim-empty"))
	else:
		for it in items:
			if y >= height - 2:
				break
			var text: String = str(it.get("text", "")) \
				if it is Dictionary else str(it)
			var marker: String = str(it.get("marker", "")) \
				if it is Dictionary else ""
			# Item text column 2 width W-14; marker column W-11
			# width 11, never inside truncatable item text.
			# Contaminants (bloodstains, mud, goo) carry blank.
			f["segments"].append(_seg(y, 2,
				text.substr(0, maxi(0, width - 14)),
				"light grey", "interim-item"))
			var mtext := ""
			if marker == "worn":
				mtext = "(worn)"
			elif marker == "held":
				mtext = "(held)"
			if not mtext.is_empty():
				f["segments"].append(_seg(y, width - 11,
					mtext.substr(0, 11), "light cyan",
					"interim-marker"))
			y += 1
	_footer(f, [TABS_FOOTER, DONE_FOOTER], "pinned-footer")
	return f


static func preferences_frame(subject: Dictionary,
		width: int = DEFAULT_WIDTH,
		height: int = DEFAULT_HEIGHT) -> Dictionary:
	if _dead(subject):
		return _refused("p", width, height, subject)
	var f := _frame("p", width, height, subject)
	f["verify"] = ["VRF-16.4-preferences-labors-mock",
		"VRF-16.4-subview-letters", "VRF-16.4-footer-hints"]
	_header(f, subject, "Prf")
	if bool(subject.get("is_child", false)):
		# Pinned child leg (capture 65): single body line, no
		# l/e footer legs.
		f["segments"].append(_seg(2, 0,
			CHILD_PREFS.substr(0, width), "white", "pinned-body"))
		_footer(f, [TABS_FOOTER, DONE_FOOTER], "pinned-footer")
	else:
		# Adult p body/footer and l-profession/a-pet screens are
		# VERIFY: not invented, not asserted. Unevidenced footer
		# legs ship only as labelled interim; l is profession
		# (never a labor list), a is pet, e is expel.
		f["adult_body_verify"] = true
		_footer(f, ["l: Profession a: Pet e: Expel",
			TABS_FOOTER, DONE_FOOTER], "interim-footer")
	return f


static func wounds_frame(subject: Dictionary, parts: Array,
		width: int = DEFAULT_WIDTH,
		height: int = DEFAULT_HEIGHT) -> Dictionary:
	if _dead(subject):
		return _refused("w", width, height, subject)
	var f := _frame("w", width, height, subject)
	f["verify"] = ["VRF-16.4-wounds-colour-scale",
		"VRF-16.4-subview-letters", "VRF-16.4-footer-hints"]
	_header(f, subject, "Wnd")
	var y := 2
	for part in parts:
		if y >= height - 2:
			break
		var pname: String = str(part.get("name", "")) \
			if part is Dictionary else str(part)
		var state: String = str(part.get("state", "unharmed")) \
			if part is Dictionary else "unharmed"
		if not WOUND_COLOURS.has(state):
			state = "unharmed"
		var fg: String = str(WOUND_COLOURS[state])
		# Body part column 2 width 18, status column 21 width
		# W-21; body-part text takes its status colour.
		f["segments"].append(_seg(y, 2, pname.substr(0, 18), fg,
			"interim-body-part"))
		f["segments"].append(_seg(y, 21,
			str(WOUND_TEXT[state]).substr(0, maxi(0, width - 21)),
			fg, "interim-wound-status"))
		y += 1
	_footer(f, [TABS_FOOTER, DONE_FOOTER], "pinned-footer")
	return f


static func status_frame(subject: Dictionary,
		owned_objects: int, follow_hotkey: String = "None",
		width: int = STATUS_WIDTH,
		height: int = DEFAULT_HEIGHT) -> Dictionary:
	# Pinned z leg: full-screen status (St) surface, subject
	# title, Owned Objects, follow-hotkey line, Enter Thoughts
	# and preferences, r Relationships, y Customize. "k: Kills"
	# presence is conditional and VERIFY, so never pinned here.
	# h Health is bound (interface.txt) with its screen VERIFY;
	# nickname/profession-name n/p sit under customize.
	if _dead(subject):
		return _refused("z", width, height, subject)
	var f := _frame("z", width, height, subject)
	f["verify"] = ["VRF-16.4-profile-mock",
		"VRF-16.4-footer-hints"]
	f["fullscreen"] = true
	f["routes"] = {"Enter": "Thoughts and preferences",
		"r": "Relationships", "y": "Customize", "h": "Health",
		"n": "Nickname", "p": "Profession name"}
	var title: String = str(subject.get("name", "creature"))
	var prof: String = str(subject.get("profession", ""))
	if not prof.is_empty():
		title = "%s, %s" % [title, prof]
	f["segments"].append(_seg(0, 0, title.substr(0, width),
		"white", "pinned-title"))
	f["segments"].append(_seg(2, 0,
		("Owned Objects: %d" % owned_objects).substr(0, width),
		"white", "pinned-owned"))
	_footer(f, ["Set Follow Hotkey (F1 etc.): " + follow_hotkey,
		"Enter: Thoughts and preferences r: Relationships " +
		"y: Customize"], "pinned-footer")
	return f


static func view_activity(from_tab: String) -> Dictionary:
	# Pinned Enter leg: g footer only; i/p/w show no Enter leg
	# and whether Enter acts there is unevidenced. Contents are
	# VERIFY; no interim job frame is shipped.
	if from_tab != "g":
		return {"available": false, "from": from_tab,
			"verify": ["VRF-16.4-job-mock"]}
	return {"available": true, "from": "g",
		"label": ACTIVITY_FOOTER, "contents_verify": true,
		"segments": [], "verify": ["VRF-16.4-job-mock"]}


static func switch_tab(state: Dictionary, tab: String) -> Dictionary:
	# Switching keeps creature, cursor and pause state; Esc is
	# Prompt 16.1's, cited. Unknown tabs change nothing.
	var out := state.duplicate(true)
	if tab in ["g", "i", "p", "w", "z", "b"]:
		out["tab"] = tab
	return out


static func nickname_accepted(text: String) -> bool:
	return text.length() <= NICKNAME_MAX


static func nickname_append(current: String, ch: String) -> Dictionary:
	# Interim 32 maximum: 32 cells accepted, 33rd refused.
	if ch.length() != 1 or current.length() >= NICKNAME_MAX:
		return {"accepted": false, "text": current,
			"label": NICKNAME_LABEL, "max": NICKNAME_MAX}
	return {"accepted": true, "text": current + ch,
		"label": NICKNAME_LABEL, "max": NICKNAME_MAX}


static func render_rows(f: Dictionary) -> Array:
	# Cell-for-cell text rows, hard-truncated, no wrap/ellipsis.
	var w: int = int(f["width"])
	var rows: Array = []
	for r in int(f["height"]):
		var chars: Array = []
		chars.resize(w)
		for i in w:
			chars[i] = " "
		rows.append(chars)
	for seg in f["segments"]:
		var row: int = int(seg["row"])
		var col: int = int(seg["col"])
		if row < 0 or row >= rows.size():
			continue
		var text: String = str(seg["text"])
		for i in text.length():
			if col + i >= 0 and col + i < w:
				rows[row][col + i] = text[i]
	var out: Array = []
	for chars in rows:
		out.append("".join(chars))
	return out


static func census() -> Dictionary:
	return {"routes": ROUTES.size(), "gen_routes": GEN_ROUTES.size(),
		"pref_routes": PREF_ROUTES.size(),
		"vrf_rows": VRF_IDS.size(),
		"wound_states": WOUND_COLOURS.size(),
		"frames": 6, "nickname_max": NICKNAME_MAX}


static func validate() -> Array:
	var errs: Array = []
	if ROUTES.size() != 5:
		errs.append("routes")
	if VRF_IDS.size() != 8:
		errs.append("vrf rows")
	var seen := {}
	for rid in VRF_IDS:
		if seen.has(rid):
			errs.append("vrf duplicate " + rid)
		seen[rid] = true
	for state in WOUND_COLOURS:
		if str(WOUND_COLOURS[state]) not in PALETTE:
			errs.append("palette " + state)
	if str(WOUND_COLOURS["unharmed"]) != "white":
		errs.append("unharmed white")
	if PREF_ROUTES.get("l") != "Profession" \
			or PREF_ROUTES.get("a") != "Pet" \
			or PREF_ROUTES.get("e") != "Expel":
		errs.append("pref routes")
	if GEN_ROUTES.get("b") != "Labor":
		errs.append("gen labor route")
	if not nickname_accepted("x".repeat(32)) \
			or nickname_accepted("x".repeat(33)):
		errs.append("nickname boundary")
	if bool(view_activity("i")["available"]) \
			or not bool(view_activity("g")["available"]):
		errs.append("activity g only")
	return errs
