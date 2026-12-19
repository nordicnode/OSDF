extends RefCounted

## Prompt 2.19: tile failure forms. Sole owner of the
## failure layer over host Prompt 2.18 (cited, restated
## none). Instantiates Prompt 70.42 template (cited,
## never redefined); registers 140.27/444.24 by label
## only. All rows interim/project-chosen/non-classic,
## PARTIAL naming VERIFY-47.16-2-19-failure. Genuine
## 0.47.05 init/interface names only the CAVE_COLLAPSE
## announcement token and save-corruption prose in
## init.txt, and no partial-failure, atomicity,
## rollback, retry, degraded-mode, corruption-detection
## or recovery rule, so no classic failure rule is
## claimed.

const VERIFY_ID := "VERIFY-47.16-2-19-failure"
const SURFACES := ["fluid_flow", "cave_in",
	"temperature", "pathing_connectivity",
	"tile_flag_integrity"]
const FORMS := ["partial_failure", "atomicity_unit",
	"rollback_vs_forward_repair",
	"retry_idempotence", "degraded_mode",
	"corruption_detection", "error_surfacing",
	"recovery_invariant"]
const POINTS := ["before", "during", "after"]
const REQUIRED_FIELDS := ["id", "surface", "form",
	"failure_point", "operation_class",
	"failure_class", "atomicity_unit",
	"observable_intermediates",
	"persisted_vs_undone", "rollback_or_forward",
	"retry_rule", "degraded_mode_bounds",
	"corruption_detection", "error_surfacing",
	"recovery_procedure", "recovery_invariant",
	"persistence", "verify_id", "interim_label",
	"hazard_ruling", "feedback_surface"]
const RETRY_BOUND := 3

# form|point -> impossible reason, every surface
const IMPOSSIBLE := {
	"partial_failure|before":
		"failure before the atomicity unit applies nothing; no partial state exists to persist or undo",
	"rollback_vs_forward_repair|before":
		"nothing applied before the unit; neither rollback nor forward-repair has sub-effects to act on",
	"degraded_mode|before":
		"degraded mode is entered from a failed unit; before the unit no failure has occurred to degrade from",
}


static func census() -> Dictionary:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for point in POINTS:
				var key: String = surface + "|" + form \
					+ "|" + point
				var imp: bool = IMPOSSIBLE.has(
					form + "|" + point)
				rows.append({
					"id": key,
					"surface": surface,
					"form": form,
					"failure_point": point,
					"impossible": imp,
					"reason": IMPOSSIBLE.get(
						form + "|" + point, ""),
					"operation_class": surface,
					"failure_class": form,
					"atomicity_unit":
						"fluid body tick sweep, one paired debit/credit move indivisible; cave-in one collapse resolution; temperature one tile sweep; connectivity one region recomputation; flag repair one tile",
					"observable_intermediates":
						"completed sub-effects stand and are named; no half-applied move, half-fallen tile or half-recomputed region is observable",
					"persisted_vs_undone":
						"before: nothing persisted, nothing undone; during: completed sub-effects persist, remainder deferred, none silently undone; after: all sub-effects persist, failure is surfacing only",
					"rollback_or_forward":
						"forward-repair on the next sweep or retry under the same work id; rollback only where no sub-effect has been observed, never after damage or moved volume stands",
					"retry_rule":
						"retry carries the original work id as idempotence key, bound 3 attempts, loop detection refuses beyond the bound; no retry without a key",
					"degraded_mode_bounds":
						"bounded degraded mode only where rowed: prior connectivity filtered by current passability, inconsistent temperature tile excluded and named; no degraded mode for fluid volume or flag integrity",
					"corruption_detection":
						"detected at sweep start and on load by flag-consistency census: fluid without flow, support without structure, occupancy without occupant; stale connectivity detected by revision mismatch",
					"error_surfacing":
						"surfaced in the rowed channel with tiles, volume and support conserved stated; no silent swallow, every correction reported, silent self-healing refused",
					"recovery_procedure":
						"forward-repair to a consistent new state under the same work id, deferred sub-effects completed exactly once, repair report retained",
					"recovery_invariant":
						"fluid volume conserved exactly, support removed exactly once, damage applied exactly once per work id, no path offered through tiles current state forbids, heat delta named and bounded",
					"persistence":
						"failure and recovery state persists across save/load/retire/mode-transfer: deferred sub-effects, applied work ids, degraded bounds and repair report verbatim; already-recovered state recovers as a no-op",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen non-classic",
					"hazard_ruling":
						"repaired labelled interim: interrupted fluid creating or destroying volume, cave-in retry double-applying damage, stale connectivity offering forbidden paths and inconsistent flags silently self-healed all refused",
					"feedback_surface":
						"tiles updated, volume and support conserved, detection point and degraded-or-current pathing stated; unrowed failures show no invented outcome",
				})
	return {"rows": rows}


static func validate_census() -> Dictionary:
	var errors: Array = []
	var seen := {}
	var imp := 0
	for row in census()["rows"]:
		if seen.has(row["id"]):
			errors.append("dup " + row["id"])
		seen[row["id"]] = true
		if row["impossible"]:
			imp += 1
			if String(row["reason"]).is_empty():
				errors.append("no reason " + row["id"])
		for f in REQUIRED_FIELDS:
			if not row.has(f) \
					or String(row[f]).is_empty():
				errors.append(
					"field %s %s" % [f, row["id"]])
	if seen.size() != SURFACES.size() * FORMS.size() \
			* POINTS.size():
		errors.append("row count")
	return {"ok": errors.is_empty(), "errors": errors,
		"rows": seen.size(), "impossible": imp}


## Fluid: atomic unit is one paired debit/credit move
## inside the body tick sweep. Interruption between
## moves leaves completed moves standing, defers the
## remainder to the next sweep, and conserves total
## volume exactly; creation/destruction refused.
static func apply_fluid_moves(depths: Dictionary,
		moves: Array, interrupt_after: int) -> Dictionary:
	var out := depths.duplicate()
	var total_before := 0
	for t in out:
		var d := int(out[t])
		if d < 0 or d > 7:
			return {"ok": false,
				"reason": "depth out of range refused"}
		total_before += d
	var applied := 0
	var deferred: Array = []
	for i in moves.size():
		if interrupt_after >= 0 and i >= interrupt_after:
			deferred.append(moves[i])
			continue
		var mv: Array = moves[i]
		var src := String(mv[0])
		var dst := String(mv[1])
		var amt := int(mv[2])
		if amt <= 0 or not out.has(src) \
				or not out.has(dst):
			return {"ok": false,
				"reason": "unrowed fluid move refused"}
		if int(out[src]) - amt < 0:
			return {"ok": false,
				"reason":
				"move destroying volume refused"}
		if int(out[dst]) + amt > 7:
			return {"ok": false,
				"reason":
				"move creating volume past cap refused"}
		out[src] = int(out[src]) - amt
		out[dst] = int(out[dst]) + amt
		applied += 1
	var total_after := 0
	for t in out:
		total_after += int(out[t])
	return {"ok": true, "depths": out,
		"applied": applied, "deferred": deferred,
		"total_before": total_before,
		"total_after": total_after,
		"volume_conserved": total_before == total_after}


## Cave-in: sub-effects persist once under the work id;
## retry with the same id is a no-op, never double
## damage. Retry without a key refused.
static func apply_collapse(state: Dictionary,
		work_id: String, fallen: Array,
		damage: Dictionary) -> Dictionary:
	if work_id.is_empty():
		return {"ok": false,
			"reason": "retry without idempotence key refused"}
	var applied: Array = state.get("applied_work_ids", [])
	if applied.has(work_id):
		return {"ok": true, "already_applied": true,
			"state": state,
			"damage_applied": {}}
	var out := state.duplicate(true)
	var tiles: Array = out.get("fallen_tiles", [])
	for t in fallen:
		if not tiles.has(t):
			tiles.append(t)
	out["fallen_tiles"] = tiles
	var dmg: Dictionary = out.get("damage", {})
	for who in damage:
		dmg[who] = int(dmg.get(who, 0)) \
			+ int(damage[who])
	out["damage"] = dmg
	applied = applied.duplicate()
	applied.append(work_id)
	out["applied_work_ids"] = applied
	return {"ok": true, "already_applied": false,
		"state": out, "damage_applied": damage}


static func retry_attempt(attempts: int) -> Dictionary:
	if attempts < 0:
		return {"ok": false,
			"reason": "negative attempt count refused"}
	if attempts >= RETRY_BOUND:
		return {"ok": false,
			"reason":
			"retry bound reached, loop detection refuses"}
	return {"ok": true, "attempt": attempts + 1,
		"bound": RETRY_BOUND}


## Temperature: inconsistent tile is excluded, named,
## and recomputed as the integer average of consistent
## neighbours; heat delta named, degraded until the
## next sweep, never silently invented or lost.
static func repair_temperature(temps: Dictionary,
		inconsistent: Array) -> Dictionary:
	if temps.is_empty():
		return {"ok": false,
			"reason": "empty temperature set refused"}
	var consistent: Array = []
	for t in temps:
		if not inconsistent.has(t):
			consistent.append(int(temps[t]))
	if consistent.is_empty():
		return {"ok": false,
			"reason":
			"no consistent neighbour to recompute from refused"}
	var sum := 0
	for v in consistent:
		sum += v
	var avg := sum / consistent.size()
	var out := temps.duplicate()
	var report: Array = []
	for t in inconsistent:
		if not out.has(t):
			return {"ok": false,
				"reason":
				"inconsistent tile not in set refused"}
		report.append({"tile": t,
			"was": int(out[t]), "now": avg,
			"heat_delta": avg - int(out[t])})
		out[t] = avg
	return {"ok": true, "temps": out, "report": report,
		"degraded_until": "next sweep",
		"surfaced": true}


## Pathing: failed recomputation keeps prior
## connectivity as bounded degraded mode, filtered by
## current passability so no path is offered through
## tiles the current state forbids. Stale detected by
## revision mismatch.
static func degraded_connectivity(prior: Dictionary,
		current_passable: Array,
		prior_revision: int,
		current_revision: int) -> Dictionary:
	var regions := {}
	for rid in prior:
		var kept: Array = []
		for t in prior[rid]:
			if current_passable.has(t):
				kept.append(t)
		regions[rid] = kept
	return {"ok": true, "regions": regions,
		"degraded": prior_revision != current_revision,
		"stale_detected":
			prior_revision != current_revision}


static func path_offered(path: Array,
		forbidden: Array) -> Dictionary:
	for t in path:
		if forbidden.has(t):
			return {"ok": false,
				"reason":
				"path through forbidden tile refused"}
	return {"ok": true, "path": path}


## Flag integrity: detection census, forward-repair to
## a consistent new state, every repair surfaced in a
## report; silent self-healing refused by claim rule.
static func detect_inconsistent(tile: Dictionary) \
		-> Array:
	var issues: Array = []
	if int(tile.get("fluid_depth", 0)) > 0 \
			and not bool(tile.get("flow_flag", false)):
		issues.append("fluid_without_flow")
	if bool(tile.get("support_flag", false)) \
			and not bool(tile.get("structure", false)):
		issues.append("support_without_structure")
	if bool(tile.get("occupied_flag", false)) \
			and String(tile.get("occupant", "")) == "":
		issues.append("occupancy_without_occupant")
	return issues


static func repair_flags(tile: Dictionary) -> Dictionary:
	var issues := detect_inconsistent(tile)
	var out := tile.duplicate()
	var report: Array = []
	for issue in issues:
		match issue:
			"fluid_without_flow":
				out["flow_flag"] = true
			"support_without_structure":
				out["support_flag"] = false
			"occupancy_without_occupant":
				out["occupied_flag"] = false
		report.append({"issue": issue,
			"repair": "forward to consistent state",
			"surfaced": true})
	return {"ok": true, "tile": out, "report": report,
		"consistent": detect_inconsistent(out).is_empty(),
		"silent": false}


static func resolve_claim(claim: String) -> Dictionary:
	match claim:
		"volume_created_on_interrupt", \
		"volume_destroyed_on_interrupt", \
		"cavein_retry_double_damage", \
		"stale_connectivity_forbidden_path", \
		"silent_flag_self_heal", \
		"silent_swallow_without_justification", \
		"retry_without_idempotence_key", \
		"degraded_mode_without_bounds", \
		"rollback_after_observed_damage":
			return {"ok": false,
				"reason": "hazard refused: " + claim}
		"forward_repair_next_sweep", \
		"idempotent_retry_same_work_id", \
		"bounded_degraded_filtered_connectivity", \
		"surfaced_forward_repair":
			return {"ok": true, "claim": claim}
	return {"ok": false, "reason": "unrowed claim refused"}


static func serialize(state: Dictionary) -> Dictionary:
	return {"deferred": state.get("deferred", []),
		"applied_work_ids":
			state.get("applied_work_ids", []),
		"degraded": state.get("degraded", {}),
		"repair_report": state.get("repair_report", []),
		"verify_id": VERIFY_ID}


static func deserialize(data: Dictionary) -> Dictionary:
	for f in ["deferred", "applied_work_ids",
			"degraded", "repair_report"]:
		if not data.has(f):
			return {"ok": false,
				"reason": "missing fields refused"}
	var seen := {}
	for wid in data["applied_work_ids"]:
		if seen.has(wid):
			return {"ok": false,
				"reason":
				"duplicate applied work id refused"}
		seen[wid] = true
	var degraded: Dictionary = data["degraded"]
	if bool(degraded.get("active", false)) \
			and String(degraded.get("bounds", "")) == "":
		return {"ok": false,
			"reason":
			"degraded mode without bounds refused"}
	for entry in data["repair_report"]:
		if not bool(entry.get("surfaced", false)):
			return {"ok": false,
				"reason":
				"silent repair entry refused"}
	return {"ok": true, "deferred": data["deferred"],
		"applied_work_ids": data["applied_work_ids"],
		"degraded": degraded,
		"repair_report": data["repair_report"]}
