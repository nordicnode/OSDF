class_name LookPanelBoundaryForms
extends RefCounted
## Prompt 15.23 sole owner: look-panel boundary forms.
## Host Prompt 15.22 cited, none restated. Boundary
## template Prompt 70.40 (a-N36) cited (subject/value
## class, boundary form, threshold value/unit, behaviour
## below, exactly at and above, approach-from-below
## versus above pair, boundary ownership, overflow fate
## and discarded quantity, rounding at percentage/ratio
## edges, persistence and save/load/retire/mode-transfer
## survival, VERIFY ID, interim label), never redefined;
## registers 140.25/444.22 by label only. Built before
## 70.40 lands, rows are interim and report PARTIAL
## naming 70.40.
## PARTIAL naming VERIFY-45.21-15-23-boundary: no staged
## genuine 0.47.05 look capture pins inspection-radius
## edge inclusion, contents-list cap or truncation form,
## description-detail thresholds, or boundary-tile
## ownership, and no remembered classic behaviour is
## baked in. Interim rows are project-chosen,
## non-classic: inspection radius 10 tiles Chebyshev
## with the exact edge tile included and owned by the
## inspected region; contents list cap 20 entries with a
## list exactly at the cap complete and any overflow cut
## with a "+N more" marker naming the omitted quantity,
## never a silent cut; description detail is a cliff,
## never a gradient, full at distance <= 2 tiles,
## summary at 3-5, name-only at >= 6 on a fresh panel,
## the exact threshold taking the nearer detail, with a
## 1-tile hysteresis dead band when moving farther so
## detail cannot flicker at a boundary; a boundary tile
## shared by two regions is owned by the lower region id
## and counted once, never double-counted or unowned.
## Inclusive never merges with exclusive, cliff never
## with gradient, and saturation/truncation never with
## wraparound or refusal: nothing wraps, nothing is
## refused, and every discarded quantity is named.
const SURFACES := ["inspection_radius", "contents_list",
	"description_detail_level", "region_edge"]
const FORMS := ["inclusive_or_exclusive_edge", "list_cap",
	"truncation", "detail_cliff_or_gradient",
	"boundary_tile_ownership"]
# Rowed crossings; every other crossing is impossible
# because it would collapse a distinction the census
# exists to keep (e.g. a truncation form for the
# inspection radius would silently discard edge tiles
# instead of ruling them in or out).
const ROWED := {
	"inspection_radius": ["inclusive_or_exclusive_edge",
		"boundary_tile_ownership"],
	"contents_list": ["inclusive_or_exclusive_edge",
		"list_cap", "truncation"],
	"description_detail_level": [
		"inclusive_or_exclusive_edge",
		"detail_cliff_or_gradient"],
	"region_edge": ["inclusive_or_exclusive_edge",
		"boundary_tile_ownership"],
}
const RADIUS_TILES := 10
const LIST_CAP := 20
const FULL_MAX_TILES := 2
const SUMMARY_MAX_TILES := 5
const THRESHOLDS := {
	"inspection_radius": "10 tiles, Chebyshev distance from the viewer tile, interim project-chosen value and unit",
	"contents_list": "20 entries, interim project-chosen value and unit",
	"description_detail_level": "2 tiles and 5 tiles, Chebyshev distance, interim project-chosen values and unit",
	"region_edge": "the boundary tile itself, 0 tiles inside either region, interim project-chosen unit",
}
const BELOW := {
	"inspection_radius": "distance 9 tiles and below: target inspectable, inside the radius",
	"contents_list": "19 entries and below: list complete, every entry shown, no marker",
	"description_detail_level": "distance 2 tiles and below full detail; 3-5 tiles summary detail on a fresh panel",
	"region_edge": "tile strictly inside one region: owned by that region alone",
}
const EXACTLY_AT := {
	"inspection_radius": "distance exactly 10 tiles: edge tile included and inspectable, never merged with merely near or assumed inside",
	"contents_list": "exactly 20 entries: list complete at the cap, all 20 shown, no truncation marker",
	"description_detail_level": "distance exactly 2 tiles full detail and exactly 5 tiles summary detail: the exact threshold takes the nearer detail",
	"region_edge": "the boundary tile itself: owned by the inspected region, or by the lower region id when two regions meet",
}
const ABOVE := {
	"inspection_radius": "distance 11 tiles and above: target excluded, not inspectable, not clamped or wrapped into range",
	"contents_list": "21 entries and above: first 20 shown plus a '+N more' marker naming the omitted quantity",
	"description_detail_level": "distance 6 tiles and above name-only detail on a fresh panel, the rowed detail floor",
	"region_edge": "tile strictly inside the neighbouring region: owned by the neighbour, excluded from the inspected region",
}
const APPROACH := {
	"inspection_radius": "approach from below (moving closer) and from above (moving farther) agree: 10 included, 11 excluded, no hysteresis and no dead band on this surface, stated in words",
	"contents_list": "approach from below (list growing to the cap) and from above (list shrinking to the cap) agree: exactly 20 complete with no marker either way, no hysteresis, stated in words",
	"description_detail_level": "approach from below (moving closer): full rises at 2, summary at 5; approach from above (moving farther): full retained through 3 and summary through 6, a 1-tile hysteresis dead band past each threshold so detail never flickers at a boundary",
	"region_edge": "approach from below (inside the inspected region) and from above (inside the neighbour) agree on the single owner; crossing the boundary tile changes ownership exactly once, no hysteresis, stated in words",
}
const OWNERSHIP := {
	"inspection_radius": "the inspected region owns its boundary tile at exactly 10 tiles; no other region counts it",
	"contents_list": "the list owns its 20 shown entries; the omitted quantity is owned by the '+N more' marker, never dropped unowned",
	"description_detail_level": "the nearer detail level owns each exact threshold distance, 2 and 5 tiles",
	"region_edge": "single owner always: inspected region, or lower region id when two regions meet; counted once, never double-counted, never unowned",
}
const OVERFLOW := {
	"inspection_radius": "no overflow, no saturation, no wraparound and no refusal, stated in words: beyond-edge targets are excluded and the discarded quantity is every target past 10 tiles, named as excluded",
	"contents_list": "truncation, never saturation, wraparound or refusal: overflow fate is cut with indication, discarded quantity is total minus 20 and is printed in the '+N more' marker, never a silent cut reading as complete",
	"description_detail_level": "saturation at the name-only floor past 5 tiles on a fresh panel, stated in words; no wraparound back to full detail and no refusal to describe",
	"region_edge": "no overflow, no wraparound and no refusal, stated in words: a boundary tile is never discarded, it has exactly one owner",
}
const ROUNDING := {
	"inspection_radius": "no percentage or ratio falloff and no rounding, stated in words: integer Chebyshev tile distance decides inclusion, never a rounded distance",
	"contents_list": "no percentage or ratio and no rounding, stated in words: entry counts are exact integers",
	"description_detail_level": "no gradient, no percentage falloff and no rounding, stated in words: detail steps are cliffs at integer tile thresholds",
	"region_edge": "no percentage, ratio or rounding, stated in words: ownership is decided by tile identity and region id, never by a rounded share",
}
const HAZARDS := [
	{"hazard": "edge tiles included or excluded contrary to rows", "ruling": "repaired interim project-chosen non-classic: exactly 10 tiles included and owned by the inspected region, 11 excluded, integer Chebyshev distance with no rounding; VERIFY-45.21-15-23-boundary"},
	{"hazard": "lists truncating without indication", "ruling": "repaired interim project-chosen non-classic: cap 20, exactly 20 complete, past the cap a '+N more' marker names the omitted quantity, never a silent cut; VERIFY-45.21-15-23-boundary"},
	{"hazard": "detail flipping at unrowed distances", "ruling": "repaired interim project-chosen non-classic: cliffs at 2 and 5 tiles taking the nearer detail exactly at threshold, 1-tile hysteresis dead band moving farther, no gradient; VERIFY-45.21-15-23-boundary"},
	{"hazard": "boundary tile double-counted or unowned", "ruling": "repaired interim project-chosen non-classic: single owner, inspected region or lower region id when two regions meet, counted once; VERIFY-45.21-15-23-boundary"},
]
# Inspection radius: exact edge included, beyond excluded.
static func inspectable(distance_tiles: int) -> bool:
	return distance_tiles >= 0 \
		and distance_tiles <= RADIUS_TILES
static func radius_verdict(distance_tiles: int) -> String:
	if distance_tiles < 0:
		return "unrowed"
	if distance_tiles < RADIUS_TILES:
		return "below_inside"
	if distance_tiles == RADIUS_TILES:
		return "exactly_at_edge_included"
	return "above_excluded"
# Contents list: exactly at cap complete, past it cut
# with the omitted quantity named.
static func contents_list(total_entries: int) -> Dictionary:
	if total_entries < 0:
		return {"verdict": "unrowed"}
	var shown: int = mini(total_entries, LIST_CAP)
	var omitted: int = maxi(0, total_entries - LIST_CAP)
	return {"verdict": "listed", "total": total_entries,
		"shown": shown, "omitted": omitted,
		"complete": omitted == 0,
		"marker": "" if omitted == 0 \
			else "+%d more" % omitted,
		"label_kind": "interim project-chosen non-classic"}
# Detail cliff with hysteresis: fresh or moving closer
# takes the nearer detail at the exact threshold;
# moving farther retains it through threshold + 1.
static func detail_level(distance_tiles: int,
		approach: String = "fresh") -> String:
	if distance_tiles < 0:
		return "unrowed"
	var full_max := FULL_MAX_TILES
	var summary_max := SUMMARY_MAX_TILES
	if approach == "farther":
		full_max += 1
		summary_max += 1
	elif approach != "fresh" and approach != "closer":
		return "unrowed"
	if distance_tiles <= full_max:
		return "full"
	if distance_tiles <= summary_max:
		return "summary"
	return "name_only"
# Boundary tile: exactly one owner, counted once.
static func boundary_owner(region_ids: Array) -> Dictionary:
	if region_ids.is_empty():
		return {"verdict": "unrowed"}
	var owner: int = region_ids[0]
	for id in region_ids:
		owner = mini(owner, int(id))
	return {"verdict": "owned", "owner": owner,
		"counted_once": true,
		"claimants": region_ids.size(),
		"label_kind": "interim project-chosen non-classic"}
# Full 70.40 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "%s is a rowed boundary form for %s" % [form, surface] if rowed else "%s for %s is impossible: it would collapse the rowed boundary forms of this surface into another form" % [form, surface],
		"subject_value_class": "look panel, surface %s" % surface,
		"boundary_form": form,
		"threshold_value_unit": THRESHOLDS[surface],
		"behaviour_below": BELOW[surface],
		"behaviour_exactly_at": EXACTLY_AT[surface],
		"behaviour_above": ABOVE[surface],
		"approach_from_below_and_above": APPROACH[surface],
		"boundary_ownership": OWNERSHIP[surface],
		"overflow_fate_discarded_quantity": OVERFLOW[surface],
		"rounding_percentage_ratio_edge": ROUNDING[surface],
		"persistence_save_load_retire_mode": "save, load, retire and mode transfer preserve no inspection state, stated in words: a reopened panel re-derives inclusion, truncation and detail from these same rows rather than remembering a stale edge decision",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under boundary form %s exactly as rowed below, exactly at and above the threshold; identical boundary rows present identical surfaces; interim never presented as classic" % [surface, form],
		"verify": "VERIFY-45.21-15-23-boundary",
		"interim_label": "interim project-chosen non-classic; Prompt 70.40 not yet landed"}
static func save_load(state: Dictionary) -> Dictionary:
	return {"verdict": "rederived",
		"preserves_inspection_state": false,
		"state": state.duplicate()}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			var r := resolve(s, f)
			if r["verdict"] == "rowed":
				rowed += 1
			elif r["verdict"] == "impossible":
				impossible += 1
			else:
				e.append("row " + s + f); continue
			for k in ["reason", "subject_value_class",
					"boundary_form",
					"threshold_value_unit",
					"behaviour_below",
					"behaviour_exactly_at",
					"behaviour_above",
					"approach_from_below_and_above",
					"boundary_ownership",
					"overflow_fate_discarded_quantity",
					"rounding_percentage_ratio_edge",
					"persistence_save_load_retire_mode",
					"surface", "feedback_surface",
					"verify", "interim_label"]:
				if String(r.get(k, "")).is_empty():
					e.append("tuple " + k)
	if rowed != 9 or impossible != 11:
		e.append("census 9/11 got %d/%d" % [rowed, impossible])
	if resolve("bogus", "list_cap")["verdict"] != "unrowed" \
			or resolve("contents_list", "bogus")["verdict"] \
			!= "unrowed":
		e.append("unrowed")
	# Every boundary form rowed at least once.
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# Radius threshold-1, threshold, threshold+1.
	if not inspectable(9) or not inspectable(10) \
			or inspectable(11) or inspectable(-1):
		e.append("radius inclusion")
	if radius_verdict(9) != "below_inside" \
			or radius_verdict(10) \
			!= "exactly_at_edge_included" \
			or radius_verdict(11) != "above_excluded":
		e.append("radius verdicts")
	# List cap-1, cap, cap+1 and far past: exactly at
	# cap complete, omitted quantity always named.
	var c19 := contents_list(19)
	var c20 := contents_list(20)
	var c21 := contents_list(21)
	var c57 := contents_list(57)
	if c19["shown"] != 19 or not c19["complete"] \
			or c19["marker"] != "":
		e.append("list below cap")
	if c20["shown"] != 20 or not c20["complete"] \
			or c20["omitted"] != 0 or c20["marker"] != "":
		e.append("list exactly at cap")
	if c21["shown"] != 20 or c21["complete"] \
			or c21["omitted"] != 1 \
			or c21["marker"] != "+1 more":
		e.append("list cap+1")
	if c57["shown"] != 20 or c57["omitted"] != 37 \
			or c57["marker"] != "+37 more":
		e.append("list far past cap")
	if contents_list(0)["complete"] != true \
			or contents_list(-1)["verdict"] != "unrowed":
		e.append("list empty/unrowed")
	# Detail cliffs: exact thresholds take nearer detail
	# fresh/closer; farther retains through threshold+1
	# (hysteresis dead band), then steps. No gradient:
	# only three levels ever appear.
	if detail_level(1) != "full" \
			or detail_level(2) != "full" \
			or detail_level(3) != "summary" \
			or detail_level(5) != "summary" \
			or detail_level(6) != "name_only":
		e.append("detail fresh cliffs")
	if detail_level(2, "closer") != "full" \
			or detail_level(3, "closer") != "summary" \
			or detail_level(5, "closer") != "summary" \
			or detail_level(6, "closer") != "name_only":
		e.append("detail closer approach")
	if detail_level(3, "farther") != "full" \
			or detail_level(4, "farther") != "summary" \
			or detail_level(6, "farther") != "summary" \
			or detail_level(7, "farther") != "name_only":
		e.append("detail farther hysteresis")
	if detail_level(-1) != "unrowed" \
			or detail_level(2, "sideways") != "unrowed":
		e.append("detail unrowed")
	var levels := {}
	for d in range(0, 15):
		for a in ["fresh", "closer", "farther"]:
			levels[detail_level(d, a)] = true
	if levels.size() != 3:
		e.append("detail gradient invented")
	# Boundary ownership: single owner, lower id wins a
	# meeting, order never changes the owner.
	var o1 := boundary_owner([7])
	var o2 := boundary_owner([7, 3])
	var o3 := boundary_owner([3, 7])
	if o1["owner"] != 7 or o2["owner"] != 3 \
			or o3["owner"] != 3 \
			or not o2["counted_once"]:
		e.append("boundary ownership")
	if boundary_owner([])["verdict"] != "unrowed":
		e.append("boundary unowned invented")
	# Determinism; save/load preserves no inspection
	# state and re-derives from the rows.
	if str(contents_list(21)) != str(contents_list(21)) \
			or detail_level(3, "farther") \
			!= detail_level(3, "farther"):
		e.append("determinism")
	var sl := save_load({"edge_decision": "stale"})
	if sl["preserves_inspection_state"] \
			or sl["verdict"] != "rederived":
		e.append("save/load")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
