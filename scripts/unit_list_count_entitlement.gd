class_name UnitListCountEntitlement
extends RefCounted
const ShellOwner = preload("res://scripts/unit_list_shell.gd")
const MembershipOwner = preload("res://scripts/unit_list_membership.gd")
const ScaleOwner = preload("res://scripts/unit_list_scale.gd")
const IdentityOwner = preload("res://scripts/unit_list_identity_keys.gd")
## Prompt 17.7 sole owner: unit-list count entitlement.
## Exact evidence viewed decent-sized: unitlist-capture
## 05-others-big (Citizens (26) Pets/Livestock (18) Others (35)
## Dead/Missing (6)) and 06-deadmissing-big (Dead/Missing (6)
## over exactly six rows). No genuine staged record pins counts
## against undiscovered/not-yet-known-missing units, so semantics
## ship interim candidate project-chosen non-classic behind
## VRF-17.7-list-counts, never baked: counts follow row
## entitlement (17.5) in every category; widths/disambiguator
## 17.6 and listing entitlement 17.5 cited, never restated.
const VRF := "VRF-17.7-list-counts"
# tab: [semantics, disclosure]
const CATEGORY_ROWS := {
	0: ["row_entitlement", "known citizens/residents only; unwitnessed dead remain counted until known-missing beat"],
	1: ["row_entitlement", "known tame/livestock only; unwitnessed dead remain counted until known-missing beat"],
	2: ["row_entitlement", "discovered others only; undiscovered population never censused"],
	3: ["row_entitlement", "known deceased/missing only; not-yet-known-missing never counted early"],
}
# transition: [rows_move, counts_move, same_beat, note]
const TRANSITIONS := {
	"discovered": ["enter_category", "increment_category", true, "row and count appear together"],
	"known_missing": ["prior_category_to_dead_missing", "decrement_prior_increment_dead_missing", true, "17.5 missing beat moves both"],
	"missing_found_dead": ["stay_dead_missing_status_deceased", "unchanged", true, "status only, count stands"],
	"missing_found_alive": ["dead_missing_to_prior_category", "decrement_dead_missing_increment_prior", true, "row and count return together"],
	"undiscovered_dies": ["none", "none", true, "hidden death leaks nothing"],
	"undiscovered_departs": ["none", "none", true, "hidden departure leaks nothing"],
	"undiscovered_removed": ["none", "none", true, "hidden removal leaks nothing"],
	"retention_expires": ["expire_with_count", "decrement_with_row", true, "17.6 retention cited; row/count expire together"],
}
## Single snapshot: counts, page counts, scroll extent and search
## matches all derive from the entitled row sets only, computed
## in one pass so no surface can move in a different beat.
static func snapshot(creatures: Array, deceased: Array, revealed: Dictionary, now_tick: int = 0, page_size: int = 18) -> Dictionary:
	var rows: Array = []
	var counts: Array[int] = [0, 0, 0, 0]
	var pages: Array[int] = [0, 0, 0, 0]
	for tab in range(4):
		var tab_rows: Array = ShellOwner.units_for_tab(creatures, deceased, tab, revealed, now_tick)
		rows.append(tab_rows)
		counts[tab] = tab_rows.size()
		pages[tab] = page_count(tab_rows.size(), page_size)
	return {"rows": rows, "counts": counts, "page_counts": pages,
		"scroll_extents": counts.duplicate(), "now_tick": now_tick}
static func page_count(row_count: int, page_size: int) -> int:
	if row_count <= 0: return 0
	return int(ceil(float(row_count) / float(maxi(1, page_size))))
## Search matches entitled rows only; a hidden unit cannot be
## enumerated by elimination through match counts.
static func search_matches(rows: Array, query: String) -> Array:
	# 17.8 entitled search fields only; unentitled alias never matches.
	return IdentityOwner.search_matches(rows, query)
static func search_count(creatures: Array, deceased: Array, tab: int, revealed: Dictionary, query: String, now_tick: int = 0) -> int:
	return search_matches(ShellOwner.units_for_tab(creatures, deceased, tab, revealed, now_tick), query).size()
## Zoom/selection act on entitled rows only (17.5 zoom, 17.6 id
## identity cited); a count change never retargets selection
## onto a newly entitled unit: selection follows its unit id,
## clamping only when that unit itself leaves entitlement.
static func resolve_selection(rows: Array, selected_id: int, fallback_index: int) -> int:
	return ScaleOwner.resolve_selected_id(rows, selected_id, fallback_index)
static func zoom_entitled(c: Dictionary, tile_revealed: bool, now_tick: int = 0) -> bool:
	return MembershipOwner.zoom_ruling(c, tile_revealed, now_tick) != "refused"
static func validate() -> Array[String]:
	var errs: Array[String] = []
	if CATEGORY_ROWS.size() != 4: errs.append("category rows")
	for tab in CATEGORY_ROWS:
		if str(CATEGORY_ROWS[tab][0]) != "row_entitlement": errs.append("semantics %d" % tab)
	if TRANSITIONS.size() != 8: errs.append("transitions")
	for k in TRANSITIONS:
		if not bool(TRANSITIONS[k][2]): errs.append("same beat " + k)
	if page_count(0, 18) != 0 or page_count(18, 18) != 1 or page_count(19, 18) != 2:
		errs.append("page count")
	return errs
