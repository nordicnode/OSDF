extends RefCounted
## Prompt 8.11 owner PARTIAL: open-screen
## set-mutation transitions. Successor to
## implemented 8.8; 8.7 CHR families, 8.10
## footer budget, 8.12 disambiguator
## entitlement, 12.20/13.9/15.3 consumers
## and 6.14 fixture cited, none restated.
## Genuine pins: Esc exit bound
## LEAVESCREEN SYM:0:ESC (interface.txt);
## header "Page  n/N" two spaces top-left
## where printed, evidenced list footers
## hints only, no n/N, no Esc hint (8.10).
## Selector/page/hint fate under live
## mutation, rename/merge/split identity,
## feedback signal: unobservable in
## genuine evidence, interim, never
## classic. Name-string matching is never
## identity; selector held by stable ID.
const VERIFY_ROWS := [
	"VRF-8.8-list-mutation-transitions",
	"VRF-8.11-row-identity-transitions",
	"VRF-8.11-mutation-feedback"]
const LABEL := "candidate interim project-chosen non-classic"
const FAMILIES := ["MENU", "LIST", "TEXT", "ENTRY"]
const TRANSITIONS := [
	"empty_to_nonempty", "nonempty_to_empty",
	"selected_removed", "unselected_removed",
	"inserted_above", "inserted_at",
	"inserted_below", "page_shrink",
	"rename_resort", "merge", "split",
	"subject_death_transform"]
const GENUINE := {
	"leavescreen": "SYM:0:ESC",
	"page_form": "Page  n/N",
	"page_spaces": 2,
	"list_footer_indicator_evidenced": false,
	"list_footer_esc_hint_evidenced": false,
	"mutation_fate_evidenced": false,
	"feedback_evidenced": false}

static func transition_row(family: String,
		transition: String) -> Dictionary:
	if family not in FAMILIES \
			or transition not in TRANSITIONS:
		return {"ok": false,
			"error": "unknown family or transition refused"}
	var mutable := family in ["LIST", "TEXT"]
	return {"ok": true, "family": family,
		"transition": transition,
		"mutable": mutable,
		"selector": "hold stable ID if survives; clamp nearest surviving row (next, else previous) if removed; none on empty; never name-string, never out of range" if mutable else "set cannot mutate while open on this family; no row improvised",
		"page": "header Page  n/N re-derived post-mutation where printed, none gained; stranded page clamps to last surviving; empty prints 8.8 empty form, never 1/0 or 0/0",
		"hints": "re-derived atomically from performable verbs; unperformable hint drops whole under 8.10 budget, never clips",
		"feedback": "interim: retarget/arrival signalled by selector redraw on new row; confirm gated in mutation beat, never same-beat",
		"esc": "available and exits in every resulting state; hint only where classic prints one, mutation never adds/removes it",
		"verify": VERIFY_ROWS, "label": LABEL}

static func census() -> Array:
	var out := []
	for f in FAMILIES:
		for t in TRANSITIONS:
			out.append(transition_row(f, t))
	return out

# ids: Array of stable ID Strings (order =
# display order). mutation keys: kind,
# id (subject), new_ids (post-mutation
# order for insert/merge/split/rename).
# Returns post state for 6.14 diffing.
static func apply_mutation(ids: Array,
		selected: String, page: int,
		page_size: int,
		mutation: Dictionary) -> Dictionary:
	var kind := String(mutation.get("kind", ""))
	if kind not in TRANSITIONS or page_size <= 0:
		return {"ok": false,
			"error": "unknown transition or page size refused"}
	var post: Array = mutation.get("new_ids", ids).duplicate()
	var sel := selected
	var retargeted := false
	if post.is_empty():
		sel = ""
		retargeted = selected != ""
	elif selected == "":
		# First arrival into open empty screen:
		# selector takes first row, gated.
		sel = String(post[0])
		retargeted = true
	elif selected not in post:
		# Removed/merged-away/dead subject:
		# clamp to row now at old index, else last.
		var idx := clampi(ids.find(selected),
			0, post.size() - 1)
		sel = String(post[idx])
		retargeted = true
	# Surviving ID (incl. rename/re-sort,
	# insert above/at/below, split keeping
	# original ID): selector follows ID.
	var pages := 0
	if not post.is_empty():
		pages = int(ceil(float(post.size()) \
			/ float(page_size)))
	var new_page := 0
	if pages > 0:
		new_page = clampi(page, 1, pages)
	return {"ok": true, "ids": post,
		"selected": sel,
		"selected_index": post.find(sel),
		"page": new_page, "pages": pages,
		"page_indicator": ("Page  %d/%d" \
			% [new_page, pages]) if pages > 0 else "",
		"empty": post.is_empty(),
		"retargeted": retargeted,
		"confirm_gated": retargeted,
		"esc_available": true,
		"label": LABEL}
