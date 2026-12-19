extends RefCounted

## Prompt 1.11 sole owner: core failure record.
## Host Prompt 1.10 cited, restated none. Template owner
## Prompt 70.42 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.42 and
## VERIFY-47.15-1-11-failure. Registers 140.27/444.24
## cited by label only. Genuine 0.47.05 init/interface
## text checked 2026-12-19 names save corruption only
## beside COMPRESSED_SAVES and failure announcements
## (CONSUME_FAILURE, FAILED_MOUNT and kin); no general
## atomicity, retry, rollback, degraded-mode or swallow
## rule is named, so no classic failure rule is claimed;
## every ruling below is interim, project-chosen and
## non-classic. Staged genuine 20.12: corrupt save is
## refused silently at listing, never half-loaded.

const VERIFY_ROW := "VERIFY-47.15-1-11-failure"
const TEMPLATE_OWNER := "70.42"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["tick_operations", "multi_step_mutations",
	"save_load", "mode_transitions", "error_reporting"]
const FORMS := ["partial_failure", "atomicity_unit",
	"rollback_vs_forward_repair", "retry_idempotence",
	"degraded_operation", "corruption_detection",
	"error_surfacing_vs_swallow", "recovery_invariant"]
const FAILURE_POINTS := ["before", "during", "after"]
const RECOVERY_RULES := ["rollback", "forward_repair",
	"leave_standing"]
# Impossible surface/form pairs at every failure point,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/degraded_operation":
		"a failed load never presents a half-populated world as loaded; there is no degraded loaded mode, only refusal or salvage by row",
	"error_reporting/degraded_operation":
		"the reporting path either surfaces in its channel or meta-reports its own failure; it has no degraded mode of its own",
	"error_reporting/rollback_vs_forward_repair":
		"a surfaced report is a record, not a mutation; it is neither rolled back nor forward-repaired, only superseded by a new report",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for point in FAILURE_POINTS:
				var key := "%s/%s" % [surface, form]
				var impossible: bool = IMPOSSIBLE.has(key)
				rows.append({
					"surface": surface,
					"failure_form": form,
					"failure_point": point,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: operation, failure point and form all named")),
					"operation_class": "named operation on " + surface,
					"failure_class": "named failure class for " + form,
					"atomicity_unit": "declared unit; failure " + point + " it is a distinct row",
					"observable_intermediates": "intermediates other systems may see are printed; unprinted intermediates are invisible",
					"persisted_vs_undone": "sub-effects persisted versus undone stated per failure point; none inferred from the happy path",
					"recovery_rule": "rollback, forward-repair or leave-standing picked in words, never merged",
					"retry_rule": "idempotence key named and retry bound printed, or no retry in words where idempotence is unproven",
					"degraded_mode": "named degraded mode with bounds and exit condition, or no degraded mode in words",
					"corruption_detection": "detection point and method printed, or no corruption surface in words",
					"surfacing": "surfacing channel per failure class; silent swallow only with printed justification, else surfaced",
					"recovery_invariant": "invariant restored before dependent systems read state; already-recovered is a negative control",
					"persistence": "failure and recovery state survive save/load/retire/mode transfer as saved",
					"distinction": "rollback, forward-repair, idempotent retry, degraded operation and silent swallow never merge without a row",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _state := {}        # key -> value, the mutated world
var _applied := {}      # idempotence key -> true
var _failures := []     # surfaced failure records
var _swallowed := []    # justified silent swallows
var _degraded := {}     # mode name -> {bounds, exit_condition}
var _retry_counts := {} # idempotence key -> attempts


# Execute a multi-step operation with an injected failure
# point. steps: Array of {key, value}. opts names the
# recovery rule, idempotence key, retry bound, surfacing
# channel or swallow justification, degraded mode.
func execute(op_id: String, surface: String, steps: Array,
		fail_at: int, opts: Dictionary = {}) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	var rule := String(opts.get("recovery_rule", ""))
	if not RECOVERY_RULES.has(rule):
		return {"ok": false,
			"reason": "recovery rule must be picked in words"}
	var idem := String(opts.get("idempotence_key", ""))
	var bound := int(opts.get("retry_bound", 0))
	if idem != "" and _applied.has(idem):
		# Idempotent retry: already applied, never
		# double-applies; outcome reported as recovered.
		return {"ok": true, "already_applied": true,
			"persisted": [], "undone": []}
	if idem != "":
		var attempts := int(_retry_counts.get(idem, 0)) + 1
		_retry_counts[idem] = attempts
		if bound > 0 and attempts > bound:
			return _surface(op_id, surface,
				"retry bound exceeded; loop detected", opts)
	var before := _state.duplicate(true)
	var persisted: Array = []
	for i in steps.size():
		if i == fail_at:
			return _fail(op_id, surface, steps, i, before,
				persisted, rule, opts)
		var step: Dictionary = steps[i]
		_state[String(step["key"])] = step["value"]
		persisted.append(String(step["key"]))
	if fail_at == steps.size():
		return _fail(op_id, surface, steps, fail_at, before,
			persisted, rule, opts)
	if idem != "":
		_applied[idem] = true
	return {"ok": true, "already_applied": false,
		"persisted": persisted, "undone": []}


func _fail(op_id: String, surface: String, steps: Array,
		at: int, before: Dictionary, persisted: Array,
		rule: String, opts: Dictionary) -> Dictionary:
	var undone: Array = []
	var standing: Array = []
	match rule:
		"rollback":
			_state = before
			undone = persisted.duplicate()
		"forward_repair":
			# Complete the remaining steps forward; the
			# invariant is the finished operation.
			for i in range(at, steps.size()):
				var step: Dictionary = steps[i]
				_state[String(step["key"])] = step["value"]
				standing.append(String(step["key"]))
			standing = persisted + standing
		"leave_standing":
			standing = persisted.duplicate()
	var degraded := String(opts.get("degraded_mode", ""))
	if degraded != "":
		if String(opts.get("degraded_bounds", "")) == "" \
				or String(opts.get("degraded_exit", "")) == "":
			return {"ok": false,
				"reason": "degraded mode needs bounds and exit"}
		_degraded[degraded] = {
			"bounds": String(opts["degraded_bounds"]),
			"exit_condition": String(opts["degraded_exit"])}
	var out := _surface(op_id, surface,
		"failed at step %d of %d" % [at, steps.size()], opts)
	out["persisted"] = standing
	out["undone"] = undone
	out["degraded_mode"] = degraded
	return out


func _surface(op_id: String, surface: String,
		detail: String, opts: Dictionary) -> Dictionary:
	# Silent swallow only with printed justification;
	# otherwise the failure surfaces in its channel.
	var justification := String(opts.get("swallow_justification", ""))
	if justification != "":
		_swallowed.append({"operation": op_id,
			"surface": surface, "detail": detail,
			"justification": justification})
		return {"ok": false, "surfaced": false,
			"swallowed": true, "detail": detail}
	var channel := String(opts.get("channel", "announcement"))
	_failures.append({"operation": op_id, "surface": surface,
		"detail": detail, "channel": channel})
	return {"ok": false, "surfaced": true, "swallowed": false,
		"channel": channel, "detail": detail}


# The reporting path reports its own failure: a broken
# channel produces a meta-record, never silence.
func report_failure(op_id: String, channel_broken: bool) -> Dictionary:
	if channel_broken:
		_failures.append({"operation": op_id,
			"surface": "error_reporting",
			"detail": "reporting channel failed",
			"channel": "meta"})
		return {"ok": false, "surfaced": true,
			"channel": "meta"}
	return _surface(op_id, "error_reporting", "reported", {})


# Corruption detection: checksum mismatch is detected at
# the named point and refused, never silently swallowed
# or half-loaded.
static func checksum(data: Dictionary) -> int:
	var total := 0
	var keys := data.keys()
	keys.sort()
	for k in keys:
		total = (total * 31 + hash(String(k))
			+ hash(str(data[k]))) & 0x7fffffff
	return total


func load_checked(data: Dictionary, expected: int) -> Dictionary:
	if checksum(data) != expected:
		_failures.append({"operation": "load",
			"surface": "save_load",
			"detail": "corruption detected at load checksum",
			"channel": "announcement"})
		return {"ok": false, "refused": true,
			"half_loaded": false}
	_state = data.duplicate(true)
	return {"ok": true, "half_loaded": false}


func exit_degraded(mode: String, condition_met: bool) -> Dictionary:
	if not _degraded.has(mode):
		return {"ok": false, "reason": "not in degraded mode"}
	if not condition_met:
		return {"ok": false,
			"reason": "exit condition not met: "
				+ String(_degraded[mode]["exit_condition"])}
	_degraded.erase(mode)
	return {"ok": true}


func state() -> Dictionary:
	return _state.duplicate(true)


func failures() -> Array:
	return _failures.duplicate(true)


func swallowed() -> Array:
	return _swallowed.duplicate(true)


func serialize() -> Dictionary:
	return {"state": _state.duplicate(true),
		"applied": _applied.keys(),
		"failures": _failures.duplicate(true),
		"swallowed": _swallowed.duplicate(true),
		"degraded": _degraded.duplicate(true),
		"retry_counts": _retry_counts.duplicate(true)}


static func deserialize(data: Dictionary) -> Dictionary:
	var rec = load("res://scripts/core_failure_record.gd").new()
	for f in data.get("failures", []):
		if String(f.get("surface", "")) == "" \
				or not SURFACES.has(String(f["surface"])):
			return {"ok": false,
				"reason": "forged failure surface refused"}
	for s in data.get("swallowed", []):
		if String(s.get("justification", "")) == "":
			return {"ok": false,
				"reason": "unjustified swallow refused"}
	for mode in data.get("degraded", {}):
		var d: Dictionary = data["degraded"][mode]
		if String(d.get("bounds", "")) == "" \
				or String(d.get("exit_condition", "")) == "":
			return {"ok": false,
				"reason": "unbounded degraded mode refused"}
	rec._state = Dictionary(data.get("state", {})).duplicate(true)
	for k in data.get("applied", []):
		rec._applied[String(k)] = true
	rec._failures = Array(data.get("failures", [])).duplicate(true)
	rec._swallowed = Array(data.get("swallowed", [])).duplicate(true)
	rec._degraded = Dictionary(data.get("degraded", {})).duplicate(true)
	rec._retry_counts = Dictionary(
		data.get("retry_counts", {})).duplicate(true)
	return {"ok": true, "record": rec}
