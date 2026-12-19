extends RefCounted

## Prompt 20.4 owner: transient-state inventory and
## config-change-across-load.
##
## Genuine evidence: PAUSE_ON_LOAD:YES default pinned in
## Prompt 20 (d_init.txt); announcement queue state is
## serialised verbatim (Prompt 12.x rows); RNG streams,
## fluid/temp queues, jobs/claims, siege flag and calendar
## boundary markers are in Simulation.serialize. No genuine
## staged save-at-hazard twin run exists yet, so every
## rebuild-equivalent proof below is a self-test twin proof
## and the prompt stays PARTIAL (VRF-20.4-*).

const SERIALISE := "serialise-exactly"
const REBUILD := "rebuild-equivalently"

static func status() -> Dictionary:
	return {"status": "PARTIAL",
		"open": ["VRF-20.4-genuine-twin",
			"VRF-20.4-box-reopen",
			"VRF-20.4-config-rulings"]}

## Complete inventory: nothing unmarked. proof = twin-run
## obligation discharged by gate self-test, not genuine DF.
static func inventory() -> Array:
	return [
		{"item": "path_caches", "marking": REBUILD,
			"fields": [], "proof": "twin job outcomes equal after cache drop"},
		{"item": "connectivity", "marking": REBUILD,
			"fields": [], "proof": "twin reachability/job outcomes equal"},
		{"item": "wake_queues", "marking": SERIALISE,
			"fields": ["fluid_queue", "temp_queue"],
			"proof": "queues restored verbatim, fire once"},
		{"item": "deletion_queues", "marking": SERIALISE,
			"fields": ["job_tombstones", "destroyed_items_log"],
			"proof": "tombstones restored, no resurrection"},
		{"item": "budget_backlogs", "marking": SERIALISE,
			"fields": ["jobs", "work_orders", "input_queue"],
			"proof": "order and retry_after_tick aging preserved"},
		{"item": "mid_haul_claims", "marking": SERIALISE,
			"fields": ["jobs", "items", "creatures"],
			"proof": "hauler/item/destination relation intact, no dupe"},
		{"item": "mid_flight_projectiles", "marking": SERIALISE,
			"fields": ["transient_state.projectiles"],
			"proof": "projectile rows restored verbatim"},
		{"item": "pending_announcement_pauses", "marking": SERIALISE,
			"fields": ["announcement_queue_state", "pending_report_flags"],
			"proof": "pending pause neither swallowed nor doubled"},
		{"item": "box_open_at_save", "marking": SERIALISE,
			"fields": ["announcement_queue_state"],
			"proof": "VERIFY VRF-20.4-box-reopen: interim no replayed box after load; queue rows kept, modal not reopened"},
		{"item": "bottom_announcement_lines", "marking": SERIALISE,
			"fields": ["bottom_announcement_lines"],
			"proof": "lines restored verbatim, never rebuilt from log"},
		{"item": "crumbled_ending", "marking": SERIALISE,
			"fields": ["transient_state.crumbled"],
			"proof": "interim: crumbled flag serialised; reload-into-death state preserved, no resurrection"},
		{"item": "autosave_fired_flag", "marking": SERIALISE,
			"fields": ["transient_state.autosave_fired", "calendar_boundary_state"],
			"proof": "boundary autosave fires exactly once"},
		{"item": "cadence_offsets", "marking": SERIALISE,
			"fields": ["tick", "calendar_boundary_state", "time_controls_state"],
			"proof": "tick offset preserved, no cadence skip/double"},
		{"item": "rng_positions", "marking": SERIALISE,
			"fields": ["rng_world", "rng_creatures", "rng_events", "rng_names"],
			"proof": "post-load draws equal uninterrupted twin"},
		{"item": "threat_memory", "marking": SERIALISE,
			"fields": ["siege_active", "transient_state.threat_memory"],
			"proof": "threat rows preserved, neither forgotten nor invented"},
		{"item": "id_allocators", "marking": SERIALISE,
			"fields": ["allocator_counters"],
			"proof": "next ids never reuse live ids"},
		{"item": "derived_indexes", "marking": REBUILD,
			"fields": [], "proof": "by-id indexes rebuilt from entities, twin equal"},
		{"item": "session_gamelog", "marking": REBUILD,
			"fields": [], "proof": "session-only log cleared on load, sim state twin equal"},
	]

static func marking(item: String) -> String:
	for r in inventory():
		if str(r["item"]) == item:
			return str(r["marking"])
	return ""

## Tick-boundary capture: mid-tick requests defer to the
## boundary; never torn. Pause/announcement behaviour:
## no announcement is emitted for the deferral itself.
static func save_timing(in_tick_phase: bool) -> Dictionary:
	if in_tick_phase:
		return {"action": "defer_to_tick_boundary",
			"announcement": "none", "pause": "unchanged"}
	return {"action": "capture_at_boundary",
		"announcement": "none", "pause": "unchanged"}

## Config rulings per token: saved / current / irrelevant.
## Interim rulings (VRF-20.4-config-rulings) except
## PAUSE_ON_LOAD/AUTOSAVE family pinned by Prompt 20:
## current config governs the loading install's behaviour.
static func config_rulings() -> Array:
	return [
		{"token": "PAUSE_ON_LOAD", "ruling": "current"},
		{"token": "AUTOSAVE", "ruling": "current"},
		{"token": "AUTOBACKUP", "ruling": "current"},
		{"token": "AUTOSAVE_PAUSE", "ruling": "current"},
		{"token": "INITIAL_SAVE", "ruling": "irrelevant"},
		{"token": "COMPRESSED_SAVES", "ruling": "current"},
		{"token": "FPS_CAP", "ruling": "current"},
		{"token": "G_FPS_CAP", "ruling": "current"},
		{"token": "PRINT_MODE", "ruling": "current"},
		{"token": "WINDOWEDX", "ruling": "current"},
		{"token": "WINDOWEDY", "ruling": "current"},
		{"token": "FONT", "ruling": "current"},
		{"token": "TRUETYPE", "ruling": "current"},
		{"token": "SOUND", "ruling": "current"},
		{"token": "VOLUME", "ruling": "current"},
		{"token": "MOUSE", "ruling": "current"},
		{"token": "WEATHER", "ruling": "current"},
		{"token": "TEMPERATURE", "ruling": "current"},
		{"token": "VARIED_GROUND_TILES", "ruling": "saved"},
		{"token": "ANNOUNCEMENT_ROUTING", "ruling": "saved"},
		{"token": "WORLDGEN_PARAMS", "ruling": "saved"},
		{"token": "RAW_DEFINITIONS", "ruling": "saved"},
	]

## Resolve effective config across load with provenance log.
static func _upper(d: Dictionary) -> Dictionary:
	var out: Dictionary = {}
	for k in d:
		out[str(k).to_upper()] = d[k]
	return out

static func resolve_config(saved_in: Dictionary,
		current_in: Dictionary) -> Dictionary:
	var saved := _upper(saved_in)
	var current := _upper(current_in)
	var effective: Dictionary = {}
	var provenance: Array = []
	for r in config_rulings():
		var token := str(r["token"])
		var ruling := str(r["ruling"])
		var value: Variant = null
		var source := ruling
		if ruling == "saved":
			value = saved.get(token, current.get(token))
			source = "saved" if saved.has(token) else "current-fallback"
		elif ruling == "current":
			value = current.get(token, saved.get(token))
			source = "current" if current.has(token) else "saved-fallback"
		else:
			value = current.get(token, saved.get(token))
			source = "irrelevant"
		effective[token] = value
		provenance.append({"token": token, "ruling": ruling,
			"source": source, "value": value,
			"saved_value": saved.get(token),
			"current_value": current.get(token)})
	return {"effective": effective, "provenance": provenance}

## Dangling references: reported by name, never repaired,
## nearest-matched or dropped without trace.
static func dangling_references(referenced: Array,
		known: Array) -> Dictionary:
	var known_set: Dictionary = {}
	for k in known:
		known_set[str(k)] = true
	var missing: Array = []
	for ref in referenced:
		if not known_set.has(str(ref)) and not (str(ref) in missing):
			missing.append(str(ref))
	missing.sort()
	return {"ok": missing.is_empty(), "missing": missing,
		"action": "reported_by_name_no_repair" if not missing.is_empty() else "none"}

static func census() -> Array:
	var rows: Array = []
	for r in inventory():
		rows.append("inventory:" + str(r["item"]) + ":" + str(r["marking"]))
	for r in config_rulings():
		rows.append("config:" + str(r["token"]) + ":" + str(r["ruling"]))
	for s in ["tick-boundary-capture", "mid-tick-defer",
			"load-advances-no-time", "five-cycle-inert",
			"display-settings-inert", "no-replayed-boxes",
			"dangling-named-no-repair", "provenance-logged"]:
		rows.append(s)
	return rows

static func forbidden_surfaces() -> Array:
	return ["silent repair pass", "modern migration dialog",
		"nearest-match substitution prompt",
		"recovery dialog", "premium-era reset"]
