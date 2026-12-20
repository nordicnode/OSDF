extends RefCounted
## Prompt 8.10 owner PARTIAL: footer
## indicator budget, CHR family cell
## reservation and overflow loser.
## Successor to implemented 8.7; 8.8 hint
## grammar, 8.11 selector identity, 8.12
## disambiguator entitlement, 12.20/13.9
## list consumers, 17.3/18.2 footers and
## 6.14 fixture cited, none restated.
## Genuine pins: announcements/reports
## header "Page  15/15" / "Page  1/1"
## (two spaces, top-left, never sharing
## the footer hint row); evidenced list
## footers (unit/job/stocks) carry hints
## only, no n/N, no Esc hint; Esc exit
## bound LEAVESCREEN SYM:0:ESC and
## LEAVESCREEN_ALL SYM:1:ESC (genuine
## interface.txt). Overflow loser, drop
## order, dropped-hint signal, search
## count form, indicator identity under
## rename/re-sort: unobservable, interim,
## never classic. CHR-LIST/CHR-TEXT
## footer indicator placement in 8.7 is
## an OSDF deviation: no evidenced list
## footer gains an indicator here.
const VERIFY_ROWS := [
	"VRF-8.10-footer-indicator-budget",
	"VRF-8.10-indicator-identity",
	"VRF-8.10-dropped-hint-signal"]
const LABEL := "candidate interim project-chosen non-classic"
const FAMILIES := ["MENU", "LIST", "TEXT", "ENTRY"]
# Hint priority classes, low drops first.
# Esc class exists only where a surface
# actually prints an Esc hint; this
# owner never invents one.
const PRIORITY := {"decorative": 0,
	"secondary": 1, "primary": 2, "esc": 3}
const GENUINE := {
	"page_form": "Page  n/N",
	"page_spaces": 2,
	"page_placement": "top header row, left-aligned",
	"page_shares_footer": false,
	"list_footer_indicator_evidenced": false,
	"list_footer_esc_hint_evidenced": false,
	"leavescreen": "SYM:0:ESC",
	"leavescreen_all": "SYM:1:ESC",
	"overflow_evidenced": false,
	"search_count_evidenced": false}

static func budget_row(family: String) -> Dictionary:
	if family not in FAMILIES:
		return {"ok": false,
			"error": "unknown CHR family refused"}
	var indicator := "none evidenced; none gained"
	var bound := "grid width; hint row(s) reserved by 8.7 cited"
	if family == "TEXT":
		indicator = "Page  n/N header-left, whole"
		bound = "grid width; top header row, never footer"
	return {"ok": true, "family": family,
		"bound": bound,
		"indicator": indicator,
		"width_domain": "len(indicator) exact for actual n/N, no classic maximum invented, separator cells counted",
		"at_cap": "indicator protected whole; never truncates, abbreviates or caps (no 999+)",
		"overflow_loser": "search count first, then whole hints lowest priority first, Esc hint last only where surface prints one",
		"drop_order": "decorative, secondary, primary, esc; separators reclaimed with dropped hint; never mid-verb cut",
		"signal": "interim marker '>' in one reserved cell whenever anything dropped; complete footer has no marker",
		"search_count": "interim 'Matches: n' whole or dropped before hints; dropped marked, zero prints 'Matches: 0', never identical",
		"identity": "indicator denotes position only, never identity; re-sort fate cites 8.11; duplicate-name search counts rows",
		"disambiguator": "marker distinguishes dropped from complete/zero; name disambiguator cites 8.12, none invented here",
		"verify": VERIFY_ROWS, "label": LABEL}

static func census() -> Array:
	var out := []
	for f in FAMILIES:
		out.append(budget_row(f))
	return out

static func page_indicator(n: int, total: int) -> String:
	return "Page  %d/%d" % [n, total]

# hints: Array of {"text": String,
# "class": priority class}. Returns exact
# rendered row plus dropped order, for
# 6.14 cell diffing; no player surface
# invented for the budget itself.
static func layout(family: String, width: int,
		hints: Array, n: int, total: int,
		search_count: int = -1) -> Dictionary:
	if family not in FAMILIES or width <= 0:
		return {"ok": false,
			"error": "unknown family or width refused"}
	for h in hints:
		if String(h.get("class", "")) not in PRIORITY:
			return {"ok": false,
				"error": "unknown hint class refused"}
	var indicator := ""
	if family == "TEXT":
		indicator = page_indicator(n, total)
	if indicator.length() > width:
		return {"ok": true, "family": family,
			"rendered": indicator,
			"outcome": "indicator exceeds grid width: stated whole, never clipped",
			"dropped": [], "marker": false,
			"label": LABEL}
	# Reserve one marker cell up front when
	# anything could drop, so the signal
	# itself never causes a silent loss.
	var kept: Array = hints.duplicate()
	var dropped: Array = []
	var count_text := ""
	if search_count >= 0:
		count_text = "Matches: %d" % search_count
	var count_dropped := false
	while true:
		var parts: Array = []
		if indicator != "":
			parts.append(indicator)
		for h in kept:
			parts.append(String(h["text"]))
		if count_text != "":
			parts.append(count_text)
		var rendered := "  ".join(parts)
		var need_marker := dropped.size() > 0 \
			or count_dropped
		var total_len := rendered.length() \
			+ (2 if need_marker else 0)
		if total_len <= width:
			if need_marker:
				rendered += "  >" if rendered != "" \
					else ">"
			return {"ok": true, "family": family,
				"rendered": rendered,
				"outcome": "fits" if not need_marker \
					else "overflow absorbed by drops",
				"dropped": dropped,
				"count_dropped": count_dropped,
				"marker": need_marker,
				"indicator_whole": indicator == "" \
					or indicator in rendered,
				"label": LABEL}
		# Loser order: search count, then
		# lowest-priority whole hint; ties
		# drop rightmost first.
		if count_text != "":
			count_text = ""
			count_dropped = true
			dropped.append("search_count")
			continue
		if kept.is_empty():
			return {"ok": true, "family": family,
				"rendered": indicator,
				"outcome": "only indicator remains, whole",
				"dropped": dropped,
				"count_dropped": count_dropped,
				"marker": dropped.size() > 0,
				"label": LABEL}
		var worst := 0
		for i in kept.size():
			if PRIORITY[kept[i]["class"]] \
					<= PRIORITY[kept[worst]["class"]]:
				worst = i
		dropped.append(String(kept[worst]["text"]))
		kept.remove_at(worst)
	return {"ok": false, "error": "unreachable"}
