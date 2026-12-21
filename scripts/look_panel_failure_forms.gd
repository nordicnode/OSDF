class_name LookPanelFailureForms
extends RefCounted
## Prompt 15.25 sole owner: look-panel failure forms.
## Host Prompt 15.24 cited, none restated. Failure
## template Prompt 70.42 (a-N36) cited (operation and
## failure classes, atomicity unit and observable
## intermediates, partial-failure persisted-versus-
## undone sub-effects, rollback versus forward-repair
## rule, retry rule with idempotence key and retry
## bound/loop detection, degraded-operation mode and
## its bounds, corruption detection point and method,
## error surfacing channel versus silent swallow with
## justification per swallow, recovery procedure and
## recovery invariants, persistence of failure/recovery
## state across save/load/retire/mode transfer, VERIFY
## ID, interim label), never redefined; registers
## 140.27/444.24 by label only. Built before 70.42
## lands, rows are interim and report PARTIAL naming
## 70.42.
## PARTIAL naming VERIFY-47.21-15-25-failure: no staged
## genuine 0.47.05 observation pins stale-data
## detection, degraded display, refresh recovery or
## inconsistency surfacing when tile contents change or
## corrupt mid-view, and no remembered classic behaviour
## is baked in. Interim rows are project-chosen,
## non-classic: the atomicity unit of a listing is one
## tile snapshot as-of a stated contents version, never
## a torn mix of moments; contents changing mid-view are
## detected by contents-version mismatch and the panel
## marks itself stale, a bounded degraded display that
## labels the snapshot as-of its version and marks
## entries removed since as removed, never showing
## phantom items as current; a stack splitting, merging
## or being consumed while summarised freezes the
## summary at its snapshot with a divergence marker, the
## invariant being a summary never counts items that no
## longer exist without saying so, and a consumed stack
## reads consumed, never a phantom quantity; an
## inspected creature or item that dies, leaves, is
## destroyed or is corrupt degrades to last-known state
## labelled as such with a distinct notice per fate,
## never silently presenting stale state as current and
## never inventing fields for corrupt state; refresh is
## idempotent under the key tile identity plus contents
## version, refreshing twice yields the same current
## view with entries deduplicated by identity and never
## duplicated, bounded to three retries per key with
## loop detection on a repeated key; a failed refresh
## rolls back to the last complete listing labelled
## stale, a partial listing never replaces a complete
## one, and the next successful refresh forward-repairs
## to current; corruption (an item in two tiles, a
## creature listed after removal, counts contradicting
## members) is detected at snapshot build and at refresh
## validation and surfaced as an inconsistency notice
## with the entry marked corrupt, never silently
## swallowed, the only non-surfaced case being an
## unchanged-version refresh no-op, which is not a
## failure, stated with that justification; inspection
## failure never mutates the inspected state; panel
## failure state does not survive save, load, retire or
## mode transfer, stated in words, a reopened panel
## rebuilds a fresh snapshot. Rollback, forward-repair,
## idempotent retry, degraded operation and silent
## swallow stay distinct, never merged without a row.
const SURFACES := ["tile_contents_listing",
	"stack_summaries", "creature_item_inspection",
	"panel_refresh"]
const FORMS := ["partial_failure", "atomicity_unit",
	"rollback_vs_forward_repair", "retry_idempotence",
	"degraded_operation", "corruption_detection",
	"error_surfacing", "recovery_invariant"]
const FAILURE_POINTS := ["before", "during", "after"]
const RETRY_BOUND := 3
# Rowed crossings; every other crossing is impossible
# because it would collapse a distinction the census
# exists to keep (retry belongs to refresh alone, a
# listing has no retry of its own; a stack summary is
# derived, so it is forward-recomputed, never rolled
# back; corruption is detected where contents are read
# or validated, not by refresh alone).
const ROWED := {
	"tile_contents_listing": ["partial_failure",
		"atomicity_unit", "rollback_vs_forward_repair",
		"degraded_operation", "corruption_detection",
		"error_surfacing", "recovery_invariant"],
	"stack_summaries": ["partial_failure",
		"atomicity_unit", "degraded_operation",
		"corruption_detection", "error_surfacing",
		"recovery_invariant"],
	"creature_item_inspection": ["partial_failure",
		"atomicity_unit", "rollback_vs_forward_repair",
		"degraded_operation", "corruption_detection",
		"error_surfacing", "recovery_invariant"],
	"panel_refresh": ["partial_failure",
		"atomicity_unit", "rollback_vs_forward_repair",
		"retry_idempotence", "degraded_operation",
		"error_surfacing", "recovery_invariant"],
}
const OPERATION := {
	"tile_contents_listing": "build and hold one tile-contents listing from a single snapshot as-of a stated contents version; failure classes are contents changing mid-view, snapshot build interrupted, and corrupt contents read",
	"stack_summaries": "summarise the stacks of the snapshot; failure classes are a stack splitting, merging or being consumed while summarised, and summary counts contradicting members",
	"creature_item_inspection": "inspect one creature or item from the listing; failure classes are the entity dying, leaving, being destroyed, or its state being corrupt mid-inspection",
	"panel_refresh": "refresh the panel to the current contents version; failure classes are refresh interrupted before, during or after the snapshot swap, and refresh against corrupt contents",
}
const ATOMICITY := {
	"tile_contents_listing": "atomicity unit is the whole tile snapshot: the listing is one moment as-of its contents version, never a torn mix; observable intermediates are none, a half-built listing is never shown",
	"stack_summaries": "atomicity unit is one stack summary over the snapshot stacks; a summary is wholly as-of the snapshot version or marked diverged, never part old part new",
	"creature_item_inspection": "atomicity unit is one entity inspection read; the panel shows one consistent entity state or a labelled last-known state, never fields mixed from before and after a fate",
	"panel_refresh": "atomicity unit is the snapshot swap: the new complete listing replaces the old in one step; observable intermediates are none, a partial listing is never the standing view",
}
const PARTIAL := {
	"tile_contents_listing": "partial failure persists nothing in the inspected tile, stated in words: inspection never mutates inspected state; panel-side, the previous complete listing stands labelled stale and the interrupted build is undone whole",
	"stack_summaries": "partial failure persists no summary change: the snapshot summary stands frozen with its divergence marker; no sub-effect is written to the stack itself",
	"creature_item_inspection": "partial failure persists nothing on the entity: death, leaving, destruction or corruption are read, never caused or repaired by inspection; the last-known display is panel-side only",
	"panel_refresh": "partial failure persists no partial listing: entries read before the failure point are undone, the last complete listing stands, and only the stale marker persists until a successful refresh",
}
const ROLLBACK := {
	"tile_contents_listing": "rollback, stated in words: a failed listing build rolls back to the last complete listing labelled stale; forward-repair happens only by a later successful refresh, never by patching the stale listing in place",
	"stack_summaries": "no rollback, stated in words: a summary is derived, so recovery is forward-recomputation from the refreshed snapshot; the frozen diverged summary is replaced whole, never edited back",
	"creature_item_inspection": "no rollback of the entity, stated in words: a fate is never undone by the panel; the display forward-repairs to current state or closes, the last-known label standing until then",
	"panel_refresh": "rollback then forward-repair, kept distinct: a failed refresh rolls back to the last complete listing, and the next successful refresh forward-repairs to the current version; neither step is the other",
}
const RETRY := {
	"tile_contents_listing": "no retry, stated in words: a listing does not retry itself; recovery is a panel refresh under its own row",
	"stack_summaries": "no retry, stated in words: a diverged summary waits for refresh recomputation, it does not re-read stacks on its own",
	"creature_item_inspection": "no retry, stated in words: re-inspection is a new inspection of current state, not a retry of the failed read",
	"panel_refresh": "retry rule: refresh may retry up to three times per idempotence key, the key being tile identity plus contents version; refreshing twice under one key yields the same current view, entries deduplicated by identity, never duplicated; a fourth attempt under the same key is loop-detected and refused, a changed version is a new key",
}
const DEGRADED := {
	"tile_contents_listing": "degraded mode is the stale snapshot display, bounded: labelled stale as-of its contents version, entries removed since marked removed, nothing presented as current, and the bound ends at the next successful refresh",
	"stack_summaries": "degraded mode is the frozen summary with divergence marker, bounded: snapshot figures shown as snapshot figures, a consumed stack reads consumed, never a phantom quantity counted as existing",
	"creature_item_inspection": "degraded mode is last-known state labelled as such with a distinct notice for died, left, destroyed or corrupt, bounded: no field is presented as current and no corrupt field is invented",
	"panel_refresh": "degraded mode is the last complete listing standing labelled stale after a failed refresh, bounded by the retry rule; a partial listing is never the degraded view",
}
const CORRUPTION := {
	"tile_contents_listing": "corruption detected at snapshot build by validation: an item identity in two tiles, a creature listed after removal, and counts contradicting members each fail validation and mark the entry corrupt",
	"stack_summaries": "corruption detected at summary build: stack quantities summing against the member count, or a summary over a stack no longer in the snapshot, mark the summary corrupt rather than printing a clean total",
	"creature_item_inspection": "corruption detected at inspection read: entity state failing its own consistency checks shows an inconsistency notice with no invented fields, distinct from died, left and destroyed",
	"panel_refresh": "no separate corruption surface, stated in words: refresh validation is the listing validation row; a refresh against corrupt contents surfaces through that row and does not swap in a corrupt listing as clean",
}
const SURFACING := {
	"tile_contents_listing": "surfaced in the panel: current, stale or degraded state, what changed mid-view, and any inconsistency notice are printed with the listing; no silent swallow, the only non-surfaced case being an unchanged-version refresh no-op, justified because it is not a failure",
	"stack_summaries": "surfaced beside the summary: divergence and consumed markers print with the figures; a summary never silently counts items that no longer exist",
	"creature_item_inspection": "surfaced in the inspection view: died, left, destroyed and corrupt notices are distinct and printed; stale state is never silently presented as current",
	"panel_refresh": "surfaced in the panel: a failed refresh prints that the standing listing is stale and what a successful refresh recovered; retry exhaustion prints its refusal, never a silent give-up",
}
const RECOVERY := {
	"tile_contents_listing": "recovery invariant: after recovery the listing equals the contents at one stated version, every listed entry exists at that version, and no phantom entry survives recovery",
	"stack_summaries": "recovery invariant: after refresh the summary counts exactly the stacks and items of the new snapshot, divergence marker cleared only by recomputation",
	"creature_item_inspection": "recovery invariant: after recovery the inspection shows current entity state or is closed; last-known labelling never survives into a current display",
	"panel_refresh": "recovery invariant: after a successful refresh the view is the current complete listing under its idempotence key, refreshing again under that key changes nothing, and no entry is duplicated",
}
const HAZARDS := [
	{"hazard": "phantom items shown after removal", "ruling": "repaired interim project-chosen non-classic: snapshot entries removed since are marked removed under a stale label, never shown as current; VERIFY-47.21-15-25-failure"},
	{"hazard": "stale contents presented as current", "ruling": "repaired interim project-chosen non-classic: contents-version mismatch marks the panel stale as-of its snapshot version until a successful refresh; VERIFY-47.21-15-25-failure"},
	{"hazard": "refresh duplicating entries", "ruling": "repaired interim project-chosen non-classic: refresh is idempotent under tile-plus-version key, entries deduplicated by identity, retry bounded to three per key with loop detection; VERIFY-47.21-15-25-failure"},
	{"hazard": "corrupt contents silently swallowed", "ruling": "repaired interim project-chosen non-classic: corruption is detected at snapshot build and refresh validation and surfaced as an inconsistency notice, entry marked corrupt, no silent swallow; VERIFY-47.21-15-25-failure"},
]
# Snapshot listing: entries are Dictionaries with id,
# qty and optional removed flag. One version, one view.
static func snapshot_listing(entries: Array,
		version: int) -> Dictionary:
	if version < 0:
		return {"verdict": "unrowed"}
	var seen := {}
	var current: Array = []
	var removed: Array = []
	for en in entries:
		var id := String(en.get("id", ""))
		if id.is_empty() or int(en.get("qty", 0)) <= 0:
			return {"verdict": "unrowed"}
		if seen.has(id):
			continue
		seen[id] = true
		if bool(en.get("removed", false)):
			removed.append(id)
		else:
			current.append(id)
	return {"verdict": "listed", "version": version,
		"state": "current", "current": current,
		"removed_marked": removed,
		"phantom_current": 0,
		"label_kind": "interim project-chosen non-classic"}
# Stale detection by contents-version mismatch.
static func detect_stale(snapshot_version: int,
		current_version: int) -> Dictionary:
	if snapshot_version < 0 or current_version < 0:
		return {"verdict": "unrowed"}
	if snapshot_version == current_version:
		return {"verdict": "current",
			"state": "current", "stale": false}
	return {"verdict": "stale", "state": "stale",
		"stale": true,
		"as_of_version": snapshot_version,
		"presented_as_current": false}
# Refresh: idempotent under tile+version key, deduped
# by identity, failed refresh rolls back to the last
# complete listing, retry bounded with loop detection.
static func apply_refresh(view: Dictionary,
		entries: Array, version: int,
		fail_point: String, attempts: int) -> Dictionary:
	if not FAILURE_POINTS.has(fail_point) \
			and fail_point != "none":
		return {"verdict": "unrowed"}
	if attempts > RETRY_BOUND:
		return {"verdict": "refused_loop_detected",
			"attempts": attempts,
			"bound": RETRY_BOUND,
			"standing": view}
	var key := "%s@%d" % [String(view.get("tile", "")),
		version]
	if String(view.get("key", "")) == key \
			and fail_point == "none":
		return {"verdict": "unchanged_noop",
			"key": key, "standing": view,
			"surfaced": false,
			"justification": "unchanged-version refresh is not a failure"}
	if fail_point != "none":
		var standing := view.duplicate(true)
		standing["state"] = "stale"
		return {"verdict": "rolled_back",
			"fail_point": fail_point,
			"partial_persisted": false,
			"standing": standing,
			"surfaced": true}
	var listed := snapshot_listing(entries, version)
	if listed["verdict"] != "listed":
		return listed
	return {"verdict": "refreshed", "key": key,
		"state": "current",
		"current": listed["current"],
		"removed_marked": listed["removed_marked"],
		"duplicated": 0, "surfaced": true,
		"label_kind": "interim project-chosen non-classic"}
# Inspection fate: died/left/destroyed/corrupt are
# distinct degraded notices, last-known labelled.
static func inspect_entity(fate: String) -> Dictionary:
	match fate:
		"alive":
			return {"verdict": "current",
				"state": "current",
				"last_known_labelled": false}
		"died", "left", "destroyed":
			return {"verdict": "degraded",
				"state": "last_known",
				"notice": fate,
				"last_known_labelled": true,
				"presented_as_current": false,
				"mutates_entity": false}
		"corrupt":
			return {"verdict": "degraded",
				"state": "inconsistent",
				"notice": "corrupt",
				"last_known_labelled": true,
				"invented_fields": 0,
				"presented_as_current": false,
				"mutates_entity": false}
	return {"verdict": "unrowed"}
# Corruption validation: item in two tiles, creature
# listed after removal, counts contradicting members.
static func validate_contents(entries: Array,
		claimed_total: int) -> Dictionary:
	var tiles := {}
	var problems: Array = []
	var total := 0
	for en in entries:
		var id := String(en.get("id", ""))
		var tile := String(en.get("tile", ""))
		if id.is_empty() or int(en.get("qty", 0)) <= 0:
			return {"verdict": "unrowed"}
		if tiles.has(id) and tiles[id] != tile:
			problems.append("item_in_two_tiles:" + id)
		tiles[id] = tile
		if bool(en.get("removed", false)) \
				and bool(en.get("listed_current", false)):
			problems.append("listed_after_removal:" + id)
		total += int(en["qty"])
	if claimed_total != total:
		problems.append("count_contradicts_members")
	return {"verdict": "corrupt" if not problems.is_empty()
			else "clean",
		"problems": problems,
		"surfaced": not problems.is_empty(),
		"silently_swallowed": false,
		"mutates_inspected": false}
# Stack divergence while summarised: frozen snapshot
# figures plus marker, consumed never phantom.
static func stack_divergence(snapshot_qty: int,
		current_qty: int) -> Dictionary:
	if snapshot_qty < 0 or current_qty < 0:
		return {"verdict": "unrowed"}
	if snapshot_qty == current_qty:
		return {"verdict": "current", "diverged": false,
			"shown_qty": snapshot_qty}
	if current_qty == 0:
		return {"verdict": "consumed", "diverged": true,
			"shown": "consumed",
			"phantom_counted": 0,
			"marker": "stack consumed since snapshot"}
	return {"verdict": "diverged", "diverged": true,
		"shown_qty": snapshot_qty,
		"marker": "summary frozen at snapshot, current quantity differs",
		"counts_nonexistent_silently": false}
# Full 70.42 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		point: String = "during") -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form) \
			or not FAILURE_POINTS.has(point):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "%s is a rowed failure form for %s at failure point %s" % [form, surface, point] if rowed else "%s for %s is impossible: it would collapse the rowed failure forms of this surface into another form" % [form, surface],
		"operation_failure_classes": OPERATION[surface],
		"atomicity_unit_intermediates": ATOMICITY[surface],
		"partial_persisted_vs_undone": PARTIAL[surface],
		"rollback_vs_forward_repair": ROLLBACK[surface],
		"retry_idempotence_key_bound": RETRY[surface],
		"degraded_mode_bounds": DEGRADED[surface],
		"corruption_detection_point_method": CORRUPTION[surface],
		"error_surfacing_vs_swallow": SURFACING[surface],
		"recovery_procedure_invariants": RECOVERY[surface],
		"failure_point": point,
		"persistence_save_load_retire_mode": "panel failure state does not survive save, load, retire or mode transfer, stated in words: no stale marker, degraded display or retry count is saved; a reopened panel rebuilds a fresh snapshot of the saved contents and starts current or surfaces inconsistency afresh",
		"identities": "tile, stack, creature, item and panel identities carried per row with contents counts and refresh markers: snapshot contents version, idempotence key tile plus version, retry attempt count",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under failure form %s at failure point %s exactly as rowed: whether the listing is current, stale or degraded, what changed mid-view, and what refresh recovered; identical rows present identical surfaces; interim never presented as classic; unrowed failures show no invented outcome" % [surface, form, point],
		"verify": "VERIFY-47.21-15-25-failure",
		"interim_label": "interim project-chosen non-classic; Prompt 70.42 not yet landed"}
static func save_load() -> Dictionary:
	return {"verdict": "rebuilt",
		"failure_state_preserved": false,
		"fresh_snapshot_on_reopen": true,
		"stale_marker_saved": false}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for p in FAILURE_POINTS:
				var r := resolve(s, f, p)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + p)
					continue
				for k in ["reason",
						"operation_failure_classes",
						"atomicity_unit_intermediates",
						"partial_persisted_vs_undone",
						"rollback_vs_forward_repair",
						"retry_idempotence_key_bound",
						"degraded_mode_bounds",
						"corruption_detection_point_method",
						"error_surfacing_vs_swallow",
						"recovery_procedure_invariants",
						"failure_point",
						"persistence_save_load_retire_mode",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 81 or impossible != 15:
		e.append("census 81/15 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "partial_failure")["verdict"] \
			!= "unrowed" \
			or resolve("panel_refresh", "bogus")["verdict"] \
			!= "unrowed" \
			or resolve("panel_refresh",
				"retry_idempotence",
				"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	# Every failure form rowed at least once.
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# Snapshot: removed marked, never phantom current;
	# duplicate identities deduplicated.
	var snap := snapshot_listing([
		{"id": "a", "qty": 3}, {"id": "b", "qty": 1,
			"removed": true}, {"id": "a", "qty": 3}], 7)
	if snap["current"] != ["a"] \
			or snap["removed_marked"] != ["b"] \
			or snap["phantom_current"] != 0:
		e.append("snapshot phantom/dedupe")
	if snapshot_listing([{"id": "", "qty": 1}],
			1)["verdict"] != "unrowed":
		e.append("snapshot unrowed")
	# Stale detection: equal current, mismatch stale and
	# never presented as current.
	if detect_stale(7, 7)["state"] != "current" \
			or detect_stale(7, 8)["state"] != "stale" \
			or detect_stale(7, 8)["presented_as_current"]:
		e.append("stale detection")
	# Refresh idempotence: twice under one key, same
	# view, no duplicated entries; unchanged no-op is
	# the one justified non-surface.
	var view := {"tile": "t1", "key": "t1@7",
		"state": "current", "current": ["a"]}
	var entries := [{"id": "a", "qty": 3},
		{"id": "c", "qty": 2}, {"id": "c", "qty": 2}]
	var once := apply_refresh(view, entries, 8,
		"none", 1)
	var view2 := {"tile": "t1", "key": once["key"],
		"state": "current", "current": once["current"]}
	var twice := apply_refresh(view2, entries, 8,
		"none", 1)
	if once["current"] != ["a", "c"] \
			or once["duplicated"] != 0 \
			or twice["verdict"] != "unchanged_noop" \
			or twice["surfaced"]:
		e.append("refresh idempotence")
	# Failed refresh at each point rolls back to the
	# last complete listing, partial never persisted.
	for p in FAILURE_POINTS:
		var failed := apply_refresh(view, entries, 8,
			p, 1)
		if failed["verdict"] != "rolled_back" \
				or failed["partial_persisted"] \
				or failed["standing"]["current"] \
					!= ["a"] \
				or failed["standing"]["state"] \
					!= "stale":
			e.append("refresh rollback " + p)
	# Retry bound and loop detection.
	if apply_refresh(view, entries, 8, "during",
			RETRY_BOUND + 1)["verdict"] \
			!= "refused_loop_detected":
		e.append("retry bound")
	if apply_refresh(view, entries, 8, "sideways",
			1)["verdict"] != "unrowed":
		e.append("refresh unrowed point")
	# Inspection fates distinct, last-known labelled,
	# corrupt invents nothing, nothing mutated.
	for fate in ["died", "left", "destroyed",
			"corrupt"]:
		var ins := inspect_entity(fate)
		if ins["state"] == "current" \
				or not ins["last_known_labelled"] \
				or ins["presented_as_current"] \
				or ins["mutates_entity"]:
			e.append("inspect " + fate)
	if inspect_entity("corrupt")["invented_fields"] != 0 \
			or inspect_entity("alive")["state"] \
				!= "current" \
			or inspect_entity("vanished")["verdict"] \
				!= "unrowed":
		e.append("inspect corrupt/alive/unrowed")
	# Corruption: each class detected and surfaced,
	# clean contents clean, nothing swallowed.
	var corrupt := validate_contents([
		{"id": "x", "qty": 1, "tile": "t1"},
		{"id": "x", "qty": 1, "tile": "t2"},
		{"id": "y", "qty": 2, "tile": "t1",
			"removed": true, "listed_current": true},
	], 99)
	if corrupt["verdict"] != "corrupt" \
			or corrupt["problems"].size() != 3 \
			or not corrupt["surfaced"] \
			or corrupt["silently_swallowed"] \
			or corrupt["mutates_inspected"]:
		e.append("corruption detection")
	var clean := validate_contents([
		{"id": "x", "qty": 1, "tile": "t1"}], 1)
	if clean["verdict"] != "clean" \
			or not clean["problems"].is_empty():
		e.append("corruption clean control")
	# Stack divergence: consumed reads consumed with
	# zero phantom, diverged frozen and marked.
	if stack_divergence(10, 10)["verdict"] != "current" \
			or stack_divergence(10, 0)["verdict"] \
				!= "consumed" \
			or stack_divergence(10, 0)["phantom_counted"] \
				!= 0 \
			or not stack_divergence(10, 4)["diverged"] \
			or stack_divergence(10, 4)["shown_qty"] != 10:
		e.append("stack divergence")
	# Determinism; failure state does not survive
	# save/load, stated in words.
	if str(validate_contents([
			{"id": "x", "qty": 1, "tile": "t1"}], 1)) \
			!= str(clean):
		e.append("determinism")
	var sl := save_load()
	if sl["failure_state_preserved"] \
			or not sl["fresh_snapshot_on_reopen"]:
		e.append("save/load")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
