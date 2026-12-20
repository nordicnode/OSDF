extends RefCounted
## Prompt 8.13 owner PARTIAL: typed-search
## precedence vs global key dispatch.
## Host 8.4 (exception catalogue, numeric
## entry) and 8.5 cited, never restated;
## template 70.27 cited, not landed;
## registers 140.15/444.12 by label only;
## 6.14 fixture cited. Genuine pins:
## case pairs are distinct binds (z/Z,
## l/L in interface.txt), LEAVESCREEN is
## SYM:0:ESC, and one keydown generates
## both type_key and type_unicode events
## (unicode suppressed at modifier >= 2,
## g_src/enabler_input.cpp). Winner per
## field type, exemption, stacking,
## tie-break, loser fate: unobservable,
## interim, never classic.
const VERIFY_ROWS := [
	"VERIFY-35.19-precedence"]
const LABEL := "candidate interim project-chosen non-classic"
const CONTEXTS := ["typed_search",
	"numeric_entry", "name_field", "closed"]
const KEY_CLASSES := ["lower_letter",
	"upper_letter", "digit", "punctuation",
	"space", "exit_esc", "enter",
	"editing", "navigation",
	"modifier_combo"]
const GENUINE := {
	"case_pairs_distinct_binds": true,
	"leavescreen": "SYM:0:ESC",
	"dual_event_generation": true,
	"unicode_suppressed_modifier_gte_2": true,
	"winner_evidenced": false,
	"exemption_evidenced": false}

# Interim printed total order while a field
# is open: exit > screen-local editing/
# navigation/enter > search character >
# global hotkey. Closed: no exemption,
# screen-local/global dispatch as bound.
static func _winner(context: String,
		key_class: String) -> Dictionary:
	if context == "closed":
		if key_class == "exit_esc":
			return {"winner": "screen_local",
				"effect": "leave screen"}
		return {"winner": "global_or_screen_local",
			"effect": "dispatch as bound; no search claimant exists"}
	match key_class:
		"exit_esc":
			return {"winner": "exit",
				"effect": "close field, text kept as host 8.4 rules; never swallowed as text"}
		"enter":
			return {"winner": "screen_local",
				"effect": "confirm field; never inserted as text"}
		"editing", "navigation":
			return {"winner": "screen_local",
				"effect": "edit or move caret/selection; never inserted as text"}
		"modifier_combo":
			return {"winner": "none",
				"effect": "no unicode claimant generated; global suppressed while field open"}
	if context == "numeric_entry" \
			and key_class not in ["digit",
			"punctuation"]:
		return {"winner": "none",
			"effect": "non-numeric character refused by field; global suppressed"}
	return {"winner": "search_character",
		"effect": "inserted as text, case preserved; global and screen-local letter commands suppressed"}

static func table_row(context: String,
		key_class: String) -> Dictionary:
	if context not in CONTEXTS \
			or key_class not in KEY_CLASSES:
		return {"ok": false,
			"error": "unknown context or key class refused"}
	var w := _winner(context, key_class)
	var open_field := context != "closed"
	return {"ok": true, "context": context,
		"key_class": key_class,
		"claimants": "search_character, screen_local, global_hotkey" if open_field else "screen_local, global_hotkey",
		"resource": "the single key press and its dual type_key/type_unicode events",
		"rank": "exit > screen_local(editing/navigation/enter) > search_character > global_hotkey" if open_field else "no exemption; bound dispatch only",
		"winner": w["winner"],
		"effect": w["effect"],
		"exemption_scope": "the one open field only; no other screen, list or global surface" if open_field else "none",
		"exemption_duration": "from field open to exit/enter close; breaks on close, recovers only on reopen" if open_field else "none",
		"stacking_ceiling": "1; a second field cannot stack an exemption over the first",
		"tie_break": "printed rank above; iteration/check order never decides",
		"case_pair": "lower and upper are distinct claimants (genuine z/Z, l/L binds); both insert their own case as text while open, dispatch their own bind while closed",
		"loser_fate": "suppressed for the press and dropped with a count; never queued, deferred, retargeted or resurfaced",
		"evaluation_order": "precedence decided before host 8.4 base transitions; winner visible same tick, loser never fires",
		"feedback": "entered text and field exit are visible; swallowed global/screen-local keys show no command effect and increment the dropped count",
		"hazards": "global firing while typing: repaired-interim (suppressed); search swallowing exit: repaired-interim (exit wins); case inconsistency: repaired-interim (distinct claimants, printed row)",
		"verify": VERIFY_ROWS, "label": LABEL}

static func census() -> Array:
	var out := []
	for c in CONTEXTS:
		for k in KEY_CLASSES:
			out.append(table_row(c, k))
	return out

# Resolve one press. claimants_present lists
# which classes actually claim this key;
# result is order-independent by rank.
static func resolve(context: String,
		key_class: String,
		claimants_present: Array) -> Dictionary:
	var row := table_row(context, key_class)
	if not row["ok"]:
		return row
	var winner := String(row["winner"])
	if winner == "global_or_screen_local":
		winner = "screen_local" \
			if "screen_local" in claimants_present \
			else "global_hotkey"
	if winner not in claimants_present \
			and winner != "none":
		# Winner class does not claim this key:
		# next printed rank that does, else none.
		winner = "none"
		for cand in ["exit", "screen_local",
				"search_character",
				"global_hotkey"]:
			if cand in claimants_present:
				winner = cand
				break
	var losers := []
	for c in claimants_present:
		if c != winner:
			losers.append(c)
	return {"ok": true, "winner": winner,
		"losers_dropped": losers,
		"dropped_count": losers.size(),
		"verify": VERIFY_ROWS, "label": LABEL}
