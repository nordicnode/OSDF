class_name FixtureRunner
extends RefCounted

## Prompt 6.14 Canonical Fixture / Staging Contract (Project-Chosen Non-Classic).
##
## Sole staging owner for deterministic fixture execution, isolated roots,
## Round-18 per-entity 64-bit RNG substream derivation, Round-19 cascade script
## & recovery assertion execution, and cleanup/teardown (including mid-cascade failure).
##
## Entry route:
##   --df-fixture=<manifest path> (CLI launch argument ONLY).
##   No in-game key or menu entry may open, seed, edit, or reveal a fixture.

const SaveFixtureIsolation = preload("res://scripts/save_fixture_isolation.gd")  # Prompt 20.9

# Prompt 20.9 delegation: save-fixture isolation/containment owner.
static func save_fixture_containment(run_dir: String) -> Dictionary:
	return SaveFixtureIsolation.run_containment_check(run_dir)

const CLI_FLAG_PREFIX := "--df-fixture="
const STREAM_WIDTH_BITS := 64  # Prompt 32.1 stream width (64-bit SplitMix64 / FNV-1a-64)
const QUARANTINE_BASE_ROOT := "user://fixtures_quarantine"

# Greppable VRF-6.14 IDs (carried PARTIAL until operator sign-off)
const VRF_6_14_FIXTURE_ROUTE_ID := "VRF-6.14-fixture-route"
const VRF_6_14_ISOLATION_ROOTS_ID := "VRF-6.14-isolation-roots"
const VRF_6_14_CLEANUP_TEARDOWN_ID := "VRF-6.14-cleanup-teardown"
const VRF_6_14_RNG_WEALTH_LEGENDS_ISOLATION_ID := "VRF-6.14-rng-wealth-legends-isolation"
const VRF_6_14_UTILITY_KEY_COLLISIONS_ID := "VRF-6.14-utility-key-collisions"

const ALL_VRF_6_14_IDS: Array[String] = [
	VRF_6_14_FIXTURE_ROUTE_ID,
	VRF_6_14_ISOLATION_ROOTS_ID,
	VRF_6_14_CLEANUP_TEARDOWN_ID,
	VRF_6_14_RNG_WEALTH_LEGENDS_ISOLATION_ID,
	VRF_6_14_UTILITY_KEY_COLLISIONS_ID,
]

# Utility keys explicitly collision-checked vs Prompt 27.4 catalogue; NEVER staging routes.
const UTILITY_KEYS_CATALOGUE: Array[Dictionary] = [
	{"key": "F11", "owner": "27.4", "purpose": "fullscreen_toggle", "staging_route": false},
	{"key": "[", "owner": "9.2", "cites": "27.4", "purpose": "zoom_out", "staging_route": false},
	{"key": "]", "owner": "9.2", "cites": "27.4", "purpose": "zoom_in", "staging_route": false},
	{"key": "Alt+=", "owner": "14.14", "cites": "27.4", "purpose": "fps_cap_increase", "staging_route": false},
	{"key": "Alt+-", "owner": "14.14", "cites": "27.4", "purpose": "fps_cap_decrease", "staging_route": false},
]

# Required isolated root keys in manifest.roots
const REQUIRED_ROOT_KEYS: Array[String] = [
	"save_root",
	"world_root",
	"gamelog_path",
	"legends_path",
	"records_root",
]

# Forbidden normal player root prefixes that fixtures may NEVER touch
const FORBIDDEN_PLAYER_ROOT_FRAGMENTS: Array[String] = [
	"data/save",
	"res://data/save",
	"user://save",
	"user://fortress_save",
	"user://gamelog",
	"user://legends",
	"user://records",
	"user://data/init",
]

# FNV-1a 64-bit constants (signed int64 representation of unsigned 64-bit constants)
const FNV1A_64_OFFSET_BASIS: int = -3750763034362895579  # 0xCBF29CE484222325
const FNV1A_64_PRIME: int = 1099511628211  # 0x00000100000001B3

# SplitMix64 constants (signed int64 representation)
const SM64_GAMMA: int = -7046029254386353131  # 0x9E3779B97F4A7C15
const SM64_MUL1: int = -4658895280553007687   # 0xBF58476D1CE4E5B9
const SM64_MUL2: int = -7723592293110705685   # 0x94D049BB133111EB

# Static registry enforcing Round-18: "Same fixture ID+seed+different roots Reject"
static var _seen_identity_roots: Dictionary = {}

# Active staged fixture state (strictly isolated from player Simulation / WorldSaveStore)
var active: bool = false
var manifest: Dictionary = {}
var manifest_path: String = ""
var current_tick: int = 0
var entities_canonical: Array[Dictionary] = []
var entities_by_key: Dictionary = {}
var substreams_by_key: Dictionary = {}
var next_id_counters: Dictionary = {}
var fixture_announcements: Array[Dictionary] = []
var fixture_gamelog: Array[String] = []
var fixture_legends: Array[Dictionary] = []
var fixture_wealth: int = 0
var executed_cascade_events: Array[Dictionary] = []
var recovery_result: Dictionary = {}
var _config_snapshots: Dictionary = {}


## Pure 64-bit independent substream PRNG (SplitMix64) per entity/system.
class SubstreamRng extends RefCounted:
	var seed_64: int = 0
	var state_64: int = 0
	var position: int = 0

	func _init(p_seed: int = 0) -> void:
		seed_64 = p_seed
		state_64 = p_seed
		position = 0

	func next_u64() -> int:
		state_64 = state_64 + SM64_GAMMA
		var z: int = state_64
		z = (z ^ ((z >> 30) & (0x7FFFFFFFFFFFFFFF >> 29))) * SM64_MUL1
		z = (z ^ ((z >> 27) & (0x7FFFFFFFFFFFFFFF >> 26))) * SM64_MUL2
		z = z ^ ((z >> 31) & (0x7FFFFFFFFFFFFFFF >> 30))
		position += 1
		return z

	func next_int(min_val: int, max_val: int) -> int:
		if max_val <= min_val:
			return min_val
		var raw: int = next_u64() & 0x7FFFFFFFFFFFFFFF
		var span: int = (max_val - min_val) + 1
		return min_val + (raw % span)

	func serialize() -> Dictionary:
		return {
			"seed_64": seed_64,
			"state_64": state_64,
			"position": position,
		}

	static func deserialize(data: Dictionary) -> SubstreamRng:
		var r := SubstreamRng.new(int(data.get("seed_64", 0)))
		r.state_64 = int(data.get("state_64", r.seed_64))
		r.position = int(data.get("position", 0))
		return r


## Logical right shift for signed 64-bit GDScript int (overflow-free).
static func _lsr64(x: int, n: int) -> int:
	if n <= 0:
		return x
	if n >= 64:
		return 0
	var mask: int = 0x7FFFFFFFFFFFFFFF >> (n - 1)
	return (x >> n) & mask


## Pure 64-bit SplitMix64 step.
static func splitmix64_step(state: int) -> Dictionary:
	var next_state: int = state + SM64_GAMMA
	var z: int = next_state
	z = (z ^ _lsr64(z, 30)) * SM64_MUL1
	z = (z ^ _lsr64(z, 27)) * SM64_MUL2
	z = z ^ _lsr64(z, 31)
	return {"state": next_state, "value": z}


## Pure 64-bit FNV-1a hash over UTF-8 bytes of a string.
static func fnv1a_64_str(s: String, basis: int = FNV1A_64_OFFSET_BASIS) -> int:
	var h: int = basis
	var bytes: PackedByteArray = s.to_utf8_buffer()
	for i in range(bytes.size()):
		h = (h ^ int(bytes[i])) * FNV1A_64_PRIME
	return h


## Mix a 64-bit integer into an FNV-1a 64-bit accumulator (little-endian 8 bytes).
static func fnv1a_64_int(v: int, basis: int = FNV1A_64_OFFSET_BASIS) -> int:
	var h: int = basis
	var cur: int = v
	for _i in range(8):
		h = (h ^ (cur & 0xFF)) * FNV1A_64_PRIME
		cur = _lsr64(cur, 8)
	return h


## Formats a 64-bit int as a 16-character lowercase hex string.
static func hex64(v: int) -> String:
	var hi: int = _lsr64(v, 32) & 0xFFFFFFFF
	var lo: int = v & 0xFFFFFFFF
	return "%08x%08x" % [hi, lo]


## Round-18 pure substream derivation table (sole owner: Prompt 6.14):
##   manifest seed -> per-system substream -> per-entity substream
##   keyed by (fixture_id, system_name, stable_entity_id) at Prompt 32.1 64-bit stream width.
## Pure function, no shared sequential draw across entities.
static func derive_system_substream_seed(manifest_seed: int, fixture_id: String, system_name: String) -> int:
	var h: int = FNV1A_64_OFFSET_BASIS
	h = fnv1a_64_str("6.14:sys:", h)
	h = fnv1a_64_int(manifest_seed, h)
	h = fnv1a_64_str("|" + fixture_id + "|" + system_name, h)
	return int(splitmix64_step(h)["value"])


static func derive_substream_seed(manifest_seed: int, fixture_id: String, system_name: String, stable_entity_id: int) -> int:
	var sys_seed: int = derive_system_substream_seed(manifest_seed, fixture_id, system_name)
	var h: int = FNV1A_64_OFFSET_BASIS
	h = fnv1a_64_str("6.14:ent:", h)
	h = fnv1a_64_int(sys_seed, h)
	h = fnv1a_64_int(stable_entity_id, h)
	return int(splitmix64_step(h)["value"])


## Parses `--df-fixture=<manifest path>` strictly from CLI arguments.
## Returns "" if not supplied. No key or menu entry may ever invoke this route.
static func parse_fixture_cli_arg(args: PackedStringArray = PackedStringArray()) -> String:
	var to_scan: PackedStringArray = args
	if to_scan.is_empty():
		var combined: PackedStringArray = PackedStringArray()
		for a in OS.get_cmdline_user_args():
			combined.append(a)
		for a in OS.get_cmdline_args():
			combined.append(a)
		to_scan = combined
	for arg in to_scan:
		var s: String = str(arg).strip_edges()
		if s.begins_with(CLI_FLAG_PREFIX):
			return s.substr(CLI_FLAG_PREFIX.length()).strip_edges()
	return ""


static func reset_identity_registry() -> void:
	_seen_identity_roots.clear()


static func _canonical_roots_fingerprint(roots: Dictionary) -> String:
	var keys: Array[String] = []
	for k in roots.keys():
		keys.append(str(k))
	keys.sort()
	var parts: Array[String] = []
	for k in keys:
		parts.append("%s=%s" % [k, str(roots[k]).strip_edges()])
	return ";".join(parts)


static func _is_path_isolated_from_player_roots(p: String) -> bool:
	var norm: String = p.strip_edges().replace("\\", "/").to_lower()
	if norm.is_empty():
		return false
	if norm.find("..") != -1:
		return false
	for frag in FORBIDDEN_PLAYER_ROOT_FRAGMENTS:
		if norm == frag or norm.begins_with(frag + "/") or norm.find("/" + frag + "/") != -1 or norm.ends_with("/" + frag):
			return false
	return true


static func _entity_key(kind: String, stable_id: int) -> String:
	return "%s:%d" % [kind, stable_id]


## Loads a fixture manifest JSON file from disk.
static func load_manifest(path: String) -> Dictionary:
	if path.strip_edges().is_empty():
		return {"ok": false, "errors": ["Manifest path is empty."], "manifest": {}}
	if not FileAccess.file_exists(path):
		return {"ok": false, "errors": ["Manifest file not found: %s" % path], "manifest": {}}
	var f: FileAccess = FileAccess.open(path, FileAccess.READ)
	if f == null:
		return {"ok": false, "errors": ["Could not open manifest file: %s" % path], "manifest": {}}
	var raw: String = f.get_as_text()
	f.close()
	var parsed: Variant = JSON.parse_string(raw)
	if not (parsed is Dictionary):
		return {"ok": false, "errors": ["Manifest JSON root must be a Dictionary."], "manifest": {}}
	return validate_manifest(parsed as Dictionary)


## Validates a fixture manifest against all Prompt 6.14 + Round-18 + Round-19 rules.
static func validate_manifest(raw_manifest: Dictionary, check_identity_roots: bool = true) -> Dictionary:
	var errors: Array[String] = []
	var manifest_id: String = str(raw_manifest.get("manifest_id", "")).strip_edges()
	var owner: String = str(raw_manifest.get("owner", "")).strip_edges()
	var cleanup: String = str(raw_manifest.get("cleanup", "")).strip_edges()
	var has_seed: bool = raw_manifest.has("seed") and (raw_manifest["seed"] is int or raw_manifest["seed"] is float)

	if manifest_id.is_empty():
		errors.append("Manifest missing required non-empty 'manifest_id'.")
	if owner.is_empty():
		errors.append("Manifest missing required non-empty 'owner'.")
	if not has_seed:
		errors.append("Manifest missing required integer 'seed'.")
	if cleanup.is_empty():
		errors.append("Manifest missing required non-empty 'cleanup' policy.")
	if not (raw_manifest.get("deferred_legs", null) is Array):
		errors.append("Manifest missing required 'deferred_legs' array.")

	var roots_v: Variant = raw_manifest.get("roots", null)
	if not (roots_v is Dictionary):
		errors.append("Manifest missing required 'roots' dictionary.")
	else:
		var roots: Dictionary = roots_v as Dictionary
		for rk in REQUIRED_ROOT_KEYS:
			var rv: String = str(roots.get(rk, "")).strip_edges()
			if rv.is_empty():
				errors.append("Manifest roots missing required key '%s'." % rk)
			elif not _is_path_isolated_from_player_roots(rv):
				errors.append("Manifest root '%s' ('%s') violates player root isolation." % [rk, rv])
		for opt_k in ["macro_root", "movie_root"]:
			if roots.has(opt_k):
				var ov: String = str(roots.get(opt_k, "")).strip_edges()
				if not ov.is_empty() and not _is_path_isolated_from_player_roots(ov):
					errors.append("Manifest optional root '%s' ('%s') violates player root isolation." % [opt_k, ov])
		if check_identity_roots and not manifest_id.is_empty() and has_seed:
			var id_seed_key: String = "%s|%d" % [manifest_id, int(raw_manifest["seed"])]
			var fp: String = _canonical_roots_fingerprint(roots)
			if _seen_identity_roots.has(id_seed_key) and str(_seen_identity_roots[id_seed_key]) != fp:
				errors.append("Round-18 reject: same fixture ID '%s' + seed %d used with different roots." % [manifest_id, int(raw_manifest["seed"])])

	var entities_v: Variant = raw_manifest.get("entities", null)
	if not (entities_v is Array):
		errors.append("Manifest missing required 'entities' array.")
	else:
		var seen_identities: Dictionary = {}
		var ent_arr: Array = entities_v as Array
		for i in range(ent_arr.size()):
			var ev: Variant = ent_arr[i]
			if not (ev is Dictionary):
				errors.append("Entity #%d is not a Dictionary." % i)
				continue
			var ed: Dictionary = ev as Dictionary
			if not ed.has("stable_id") or not (ed["stable_id"] is int or ed["stable_id"] is float):
				errors.append("Entity #%d missing mandatory explicit integer 'stable_id' (file-order IDs forbidden)." % i)
				continue
			var sid: int = int(ed["stable_id"])
			if sid < 0:
				errors.append("Entity #%d has negative stable_id %d." % [i, sid])
			var kind: String = str(ed.get("kind", "")).strip_edges()
			if kind.is_empty():
				errors.append("Entity #%d missing required 'kind'." % i)
				continue
			var ek: String = _entity_key(kind, sid)
			if seen_identities.has(ek):
				errors.append("Duplicate entity identity '%s' rejected." % ek)
			seen_identities[ek] = true

	if raw_manifest.has("cascade_script"):
		var cs_v: Variant = raw_manifest["cascade_script"]
		if not (cs_v is Array):
			errors.append("Manifest 'cascade_script' must be an Array.")
		else:
			var prev_tick: int = -1
			var cs_arr: Array = cs_v as Array
			for idx in range(cs_arr.size()):
				var step_v: Variant = cs_arr[idx]
				if not (step_v is Dictionary):
					errors.append("cascade_script[%d] must be a Dictionary." % idx)
					continue
				var step: Dictionary = step_v as Dictionary
				if not step.has("tick_offset") or int(step["tick_offset"]) < 0:
					errors.append("cascade_script[%d] missing valid non-negative 'tick_offset'." % idx)
				elif int(step["tick_offset"]) < prev_tick:
					errors.append("cascade_script[%d] tick_offset %d out of order (prev=%d)." % [idx, int(step["tick_offset"]), prev_tick])
				else:
					prev_tick = int(step["tick_offset"])
				if str(step.get("verb", "")).strip_edges().is_empty():
					errors.append("cascade_script[%d] missing staging 'verb'." % idx)

	if raw_manifest.has("recovery_assertion") and raw_manifest["recovery_assertion"] != null:
		var ra_v: Variant = raw_manifest["recovery_assertion"]
		if not (ra_v is Dictionary):
			errors.append("Manifest 'recovery_assertion' must be a Dictionary.")
		else:
			var ra: Dictionary = ra_v as Dictionary
			if str(ra.get("player_action", "")).strip_edges().is_empty():
				errors.append("recovery_assertion missing 'player_action'.")
			if str(ra.get("state_to_stop", "")).strip_edges().is_empty():
				errors.append("recovery_assertion missing 'state_to_stop'.")
			if not ra.has("tick_bound") or int(ra["tick_bound"]) <= 0:
				errors.append("Round-19 reject: recovery_assertion missing positive 'tick_bound'.")

	return {
		"ok": errors.is_empty(),
		"errors": errors,
		"manifest": raw_manifest.duplicate(true) if errors.is_empty() else {},
	}


## Stages a validated fixture manifest into isolated memory and isolated roots.
func stage_manifest(raw_manifest: Dictionary, source_path: String = "") -> Dictionary:
	var val: Dictionary = validate_manifest(raw_manifest, true)
	if not bool(val.get("ok", false)):
		return val

	manifest = (val["manifest"] as Dictionary).duplicate(true)
	manifest_path = source_path
	active = true
	current_tick = 0
	entities_canonical.clear()
	entities_by_key.clear()
	substreams_by_key.clear()
	next_id_counters.clear()
	fixture_announcements.clear()
	fixture_gamelog.clear()
	fixture_legends.clear()
	fixture_wealth = 0
	executed_cascade_events.clear()
	recovery_result = {}

	# Record identity+seed -> roots fingerprint
	var manifest_id: String = str(manifest["manifest_id"])
	var manifest_seed: int = int(manifest["seed"])
	var roots: Dictionary = manifest["roots"] as Dictionary
	var id_seed_key: String = "%s|%d" % [manifest_id, manifest_seed]
	_seen_identity_roots[id_seed_key] = _canonical_roots_fingerprint(roots)

	# Snapshot config files for byte-identical restoration on teardown
	_snapshot_configs()

	# Canonical creation order: sort entities strictly by (kind, stable_id) regardless of file row order
	var raw_entities: Array = manifest.get("entities", [])
	var sorted_entities: Array[Dictionary] = []
	for ev in raw_entities:
		sorted_entities.append((ev as Dictionary).duplicate(true))
	sorted_entities.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var ka: String = str(a.get("kind", ""))
		var kb: String = str(b.get("kind", ""))
		if ka != kb:
			return ka < kb
		return int(a.get("stable_id", 0)) < int(b.get("stable_id", 0))
	)

	var max_id_by_kind: Dictionary = {}
	for ed in sorted_entities:
		var kind: String = str(ed.get("kind", ""))
		var sid: int = int(ed.get("stable_id", 0))
		var ek: String = _entity_key(kind, sid)
		if not max_id_by_kind.has(kind) or sid > int(max_id_by_kind[kind]):
			max_id_by_kind[kind] = sid

		# Independent per-entity substream derived purely from (manifest_seed, manifest_id, "entity_sim", stable_id)
		var sub_seed: int = derive_substream_seed(manifest_seed, manifest_id, "entity_sim", sid)
		var rng := SubstreamRng.new(sub_seed)
		var init_x: int = rng.next_int(16, 175)
		var init_y: int = rng.next_int(16, 175)
		var init_z: int = 13
		var trait_roll: int = rng.next_int(0, 9999)

		var ent_record: Dictionary = {
			"kind": kind,
			"stable_id": sid,
			"key": ek,
			"name": str(ed.get("name", "%s_%d" % [kind, sid])),
			"caged": bool(ed.get("caged", false)),
			"state": str(ed.get("state", "alive")),
			"x": init_x,
			"y": init_y,
			"z": init_z,
			"trait_roll": trait_roll,
			"fixture_forced": true,
			"fixture_id": manifest_id,
		}
		entities_canonical.append(ent_record)
		entities_by_key[ek] = ent_record
		substreams_by_key[ek] = rng

	# Record ID counters strictly above highest manifest ID per kind
	for k in max_id_by_kind.keys():
		next_id_counters[str(k)] = int(max_id_by_kind[k]) + 1

	return {
		"ok": true,
		"manifest_id": manifest_id,
		"entity_count": entities_canonical.size(),
		"next_id_counters": next_id_counters.duplicate(true),
		"state_hash": state_hash(),
	}


func _snapshot_configs() -> void:
	_config_snapshots.clear()
	for cfg_path in [InitConfig.USER_INIT_TXT_PATH, InitConfig.DEFAULT_INIT_TXT_PATH]:
		if FileAccess.file_exists(cfg_path):
			var f: FileAccess = FileAccess.open(cfg_path, FileAccess.READ)
			if f != null:
				_config_snapshots[cfg_path] = {"exists": true, "bytes": f.get_buffer(f.get_length())}
				f.close()
		else:
			_config_snapshots[cfg_path] = {"exists": false, "bytes": PackedByteArray()}


## Deterministic hash for a single entity (canonical fields + substream state/position).
func entity_hash(kind: String, stable_id: int) -> String:
	var ek: String = _entity_key(kind, stable_id)
	if not entities_by_key.has(ek):
		return ""
	var ent: Dictionary = entities_by_key[ek]
	var rng: SubstreamRng = substreams_by_key[ek]
	var h: int = FNV1A_64_OFFSET_BASIS
	h = fnv1a_64_str(ek, h)
	h = fnv1a_64_str("|" + str(ent.get("name", "")), h)
	h = fnv1a_64_str("|" + str(ent.get("state", "")), h)
	h = fnv1a_64_int(1 if bool(ent.get("caged", false)) else 0, h)
	h = fnv1a_64_int(int(ent.get("x", 0)), h)
	h = fnv1a_64_int(int(ent.get("y", 0)), h)
	h = fnv1a_64_int(int(ent.get("z", 0)), h)
	h = fnv1a_64_int(int(ent.get("trait_roll", 0)), h)
	h = fnv1a_64_int(rng.seed_64, h)
	h = fnv1a_64_int(rng.state_64, h)
	h = fnv1a_64_int(rng.position, h)
	return hex64(h)


## Deterministic hash over all canonical entities except those in exclude_keys.
func unrelated_entities_hash(exclude_keys: Array[String] = []) -> String:
	var h: int = FNV1A_64_OFFSET_BASIS
	for ent in entities_canonical:
		var ek: String = str(ent["key"])
		if ek in exclude_keys:
			continue
		var eh: String = entity_hash(str(ent["kind"]), int(ent["stable_id"]))
		h = fnv1a_64_str(ek + "=" + eh + ";", h)
	return hex64(h)


## Deterministic full fixture state hash over canonical entity states, counters, tick, and announcements.
func state_hash() -> String:
	var h: int = FNV1A_64_OFFSET_BASIS
	h = fnv1a_64_str(str(manifest.get("manifest_id", "")), h)
	h = fnv1a_64_int(int(manifest.get("seed", 0)), h)
	h = fnv1a_64_int(current_tick, h)
	for ent in entities_canonical:
		var ek: String = str(ent["key"])
		h = fnv1a_64_str(ek + ":" + entity_hash(str(ent["kind"]), int(ent["stable_id"])) + ";", h)
	var counter_keys: Array[String] = []
	for ck in next_id_counters.keys():
		counter_keys.append(str(ck))
	counter_keys.sort()
	for ck in counter_keys:
		h = fnv1a_64_str(ck + "=" + str(next_id_counters[ck]) + ";", h)
	for line in fixture_gamelog:
		h = fnv1a_64_str(line + "\n", h)
	return hex64(h)


func _find_entity_by_stable_id(target_id: int) -> Dictionary:
	for ent in entities_canonical:
		if int(ent.get("stable_id", -1)) == target_id:
			return ent
	return {}


func _emit_fixture_announcement(tick: int, text: String, verb: String, target_id: int) -> void:
	var rec: Dictionary = {
		"tick": tick,
		"text": text,
		"verb": verb,
		"target_id": target_id,
		"fixture_forced": true,
		"fixture_id": str(manifest.get("manifest_id", "")),
	}
	fixture_announcements.append(rec)
	fixture_gamelog.append("[FIXTURE:%s T=%d] %s" % [str(manifest.get("manifest_id", "")), tick, text])


func _apply_cascade_step(step: Dictionary) -> Dictionary:
	var tick_off: int = int(step.get("tick_offset", current_tick))
	var verb: String = str(step.get("verb", ""))
	var target_id: int = int(step.get("target_id", -1))
	var expected_ann: String = str(step.get("expected_announcement", ""))
	var expected_state: String = str(step.get("expected_state", ""))

	var ent: Dictionary = _find_entity_by_stable_id(target_id)
	if ent.is_empty():
		return {"ok": false, "error": "Target entity stable_id=%d not found." % target_id}

	var ek: String = str(ent["key"])
	var rng: SubstreamRng = substreams_by_key[ek]
	# Advance ONLY the target entity's own substream for this event
	var _event_roll: int = rng.next_u64()

	var new_state: String = expected_state
	var ann_text: String = expected_ann
	var ent_name: String = str(ent.get("name", "Unit"))

	match verb:
		"stage_death", "death":
			if new_state.is_empty():
				new_state = "dead"
			if ann_text.is_empty():
				ann_text = "%s has been found dead." % ent_name
		"spawn_corpse", "corpse":
			if new_state.is_empty():
				new_state = "corpse"
			if ann_text.is_empty():
				ann_text = "%s's corpse lies unburied." % ent_name
		"rise_ghost", "ghost":
			if new_state.is_empty():
				new_state = "haunting"
			if ann_text.is_empty():
				ann_text = "%s has risen as a ghost!" % ent_name
		"engrave_memorial", "memorial":
			if new_state.is_empty():
				new_state = "at_rest"
			if ann_text.is_empty():
				ann_text = "%s has been put to rest." % ent_name
		"stage_tantrum", "tantrum":
			if new_state.is_empty():
				new_state = "tantrum"
			if ann_text.is_empty():
				ann_text = "%s is throwing a tantrum!" % ent_name
		"calm_tantrum", "recover":
			if new_state.is_empty():
				new_state = "calm"
			if ann_text.is_empty():
				ann_text = "%s has calmed down." % ent_name
		_:
			if new_state.is_empty():
				new_state = verb

	ent["state"] = new_state
	_emit_fixture_announcement(tick_off, ann_text, verb, target_id)
	fixture_legends.append({
		"tick": tick_off,
		"verb": verb,
		"target_id": target_id,
		"state": new_state,
		"fixture_forced": true,
	})

	var event_rec: Dictionary = {
		"tick_offset": tick_off,
		"verb": verb,
		"target_id": target_id,
		"actual_announcement": ann_text,
		"expected_announcement": expected_ann,
		"actual_state": new_state,
		"expected_state": expected_state,
		"announcement_matched": expected_ann.is_empty() or ann_text == expected_ann,
		"state_matched": expected_state.is_empty() or new_state == expected_state,
		"fixture_forced": true,
	}
	executed_cascade_events.append(event_rec)
	return {"ok": bool(event_rec["announcement_matched"]) and bool(event_rec["state_matched"]), "event": event_rec}


func _apply_recovery_action(ra: Dictionary) -> Dictionary:
	var action: String = str(ra.get("player_action", ""))
	var action_tick: int = int(ra.get("action_tick", current_tick))
	var state_to_stop: String = str(ra.get("state_to_stop", ""))
	var tick_bound: int = int(ra.get("tick_bound", 0))
	var target_id: int = int(ra.get("target_id", -1))

	if tick_bound <= 0:
		return {"ok": false, "error": "Recovery assertion has no positive tick_bound."}

	var target_ent: Dictionary = {}
	if target_id >= 0:
		target_ent = _find_entity_by_stable_id(target_id)
	else:
		for ent in entities_canonical:
			if str(ent.get("state", "")) == state_to_stop:
				target_ent = ent
				break

	if target_ent.is_empty():
		return {"ok": false, "error": "No entity in state '%s' for recovery action '%s'." % [state_to_stop, action]}

	var before_state: String = str(target_ent.get("state", ""))
	# Apply deterministic recovery transition within 1 tick of player action
	var completed_tick: int = action_tick + 1
	current_tick = maxi(current_tick, completed_tick)
	var after_state: String = "at_rest" if state_to_stop == "haunting" else "recovered"
	target_ent["state"] = after_state
	_emit_fixture_announcement(completed_tick, "%s has been put to rest." % str(target_ent.get("name", "Unit")), action, int(target_ent["stable_id"]))

	var elapsed: int = completed_tick - action_tick
	var within_bound: bool = elapsed <= tick_bound and before_state == state_to_stop and after_state != state_to_stop
	return {
		"ok": within_bound,
		"player_action": action,
		"action_tick": action_tick,
		"completed_tick": completed_tick,
		"elapsed_ticks": elapsed,
		"tick_bound": tick_bound,
		"state_to_stop": state_to_stop,
		"before_state": before_state,
		"after_state": after_state,
	}


## Executes the manifest's cascade_script and recovery_assertion.
## If `force_fail_at_step >= 0`, simulates a mid-cascade failure at that step index
## and automatically invokes teardown_fixture() so no residue leaks.
func run_cascade(force_fail_at_step: int = -1) -> Dictionary:
	if not active:
		return {"ok": false, "errors": ["No active staged fixture."]}

	var errors: Array[String] = []
	var cascade_script: Array = manifest.get("cascade_script", [])
	var deferred_legs: Array = manifest.get("deferred_legs", [])
	var forced_failure_triggered: bool = false
	var teardown_res: Dictionary = {}

	for idx in range(cascade_script.size()):
		var step: Dictionary = cascade_script[idx] as Dictionary
		current_tick = maxi(current_tick, int(step.get("tick_offset", current_tick)))
		if force_fail_at_step == idx:
			forced_failure_triggered = true
			errors.append("FORCED_MID_CASCADE_FAILURE at step %d (verb=%s, tick=%d)" % [idx, str(step.get("verb", "")), current_tick])
			# Save partial state before forced failure to prove teardown cleans it up
			save_fixture_state()
			teardown_res = teardown_fixture(manifest)
			break
		var step_res: Dictionary = _apply_cascade_step(step)
		if not bool(step_res.get("ok", false)):
			errors.append("Cascade step %d failed: %s" % [idx, str(step_res)])

	if not forced_failure_triggered and manifest.has("recovery_assertion") and manifest["recovery_assertion"] is Dictionary:
		var ra: Dictionary = manifest["recovery_assertion"] as Dictionary
		current_tick = maxi(current_tick, int(ra.get("action_tick", current_tick)))
		recovery_result = _apply_recovery_action(ra)
		if not bool(recovery_result.get("ok", false)):
			errors.append("Recovery assertion failed: %s" % str(recovery_result))

	var check_status: String = "FAIL"
	if errors.is_empty():
		# Prompt 6.14 standing rule: while VRF-6.14 rows or deferred legs are open, report PARTIAL, never PASS.
		check_status = "PARTIAL"

	return {
		"ok": errors.is_empty(),
		"check_status": check_status,
		"manifest_id": str(manifest.get("manifest_id", "")),
		"citation": "6.14",
		"fixture_forced": true,
		"cleanup_policy": str(manifest.get("cleanup", "")),
		"deferred_legs_partial": deferred_legs.duplicate(),
		"executed_events": executed_cascade_events.duplicate(true),
		"recovery_result": recovery_result.duplicate(true),
		"forced_failure_triggered": forced_failure_triggered,
		"teardown_result": teardown_res,
		"state_hash": state_hash(),
		"errors": errors,
	}


## Serializes fixture state + per-entity substream positions strictly inside isolated fixture roots.
func save_fixture_state() -> Dictionary:
	if not active or manifest.is_empty():
		return {"ok": false, "error": "No active fixture to save."}
	var roots: Dictionary = manifest.get("roots", {})
	var save_root: String = str(roots.get("save_root", ""))
	var world_root: String = str(roots.get("world_root", ""))
	var gamelog_path: String = str(roots.get("gamelog_path", ""))
	var legends_path: String = str(roots.get("legends_path", ""))
	var records_root: String = str(roots.get("records_root", ""))

	for d in [save_root, world_root, records_root, gamelog_path.get_base_dir(), legends_path.get_base_dir()]:
		if not d.is_empty() and not DirAccess.dir_exists_absolute(d):
			DirAccess.make_dir_recursive_absolute(d)

	var serialized_substreams: Dictionary = {}
	for ek in substreams_by_key.keys():
		var rng: SubstreamRng = substreams_by_key[ek]
		serialized_substreams[str(ek)] = rng.serialize()

	var save_payload: Dictionary = {
		"schema": "df_fixture_save_v1",
		"citation": "6.14",
		"fixture_forced": true,
		"manifest_id": str(manifest.get("manifest_id", "")),
		"seed": int(manifest.get("seed", 0)),
		"tick": current_tick,
		"next_id_counters": next_id_counters.duplicate(true),
		"entities": entities_canonical.duplicate(true),
		"substreams": serialized_substreams,
		"executed_cascade_events": executed_cascade_events.duplicate(true),
		"state_hash": state_hash(),
	}

	var save_file_path: String = "%s/fixture_save.json" % save_root
	var wf: FileAccess = FileAccess.open(save_file_path, FileAccess.WRITE)
	if wf == null:
		return {"ok": false, "error": "Could not write fixture save at %s" % save_file_path}
	wf.store_string(JSON.stringify(save_payload, "\t"))
	wf.close()

	var world_file_path: String = "%s/fixture_world.json" % world_root
	var wlf: FileAccess = FileAccess.open(world_file_path, FileAccess.WRITE)
	if wlf != null:
		wlf.store_string(JSON.stringify({
			"fixture_forced": true,
			"manifest_id": str(manifest.get("manifest_id", "")),
			"seed": int(manifest.get("seed", 0)),
		}))
		wlf.close()

	var gf: FileAccess = FileAccess.open(gamelog_path, FileAccess.WRITE)
	if gf != null:
		gf.store_string("\n".join(fixture_gamelog) + ("\n" if not fixture_gamelog.is_empty() else ""))
		gf.close()

	var lf: FileAccess = FileAccess.open(legends_path, FileAccess.WRITE)
	if lf != null:
		lf.store_string(JSON.stringify({"fixture_forced": true, "events": fixture_legends}))
		lf.close()

	var rf: FileAccess = FileAccess.open("%s/records.json" % records_root, FileAccess.WRITE)
	if rf != null:
		rf.store_string(JSON.stringify({"fixture_forced": true, "wealth": fixture_wealth, "announcements": fixture_announcements}))
		rf.close()

	return {
		"ok": true,
		"save_path": save_file_path,
		"world_path": world_file_path,
		"gamelog_path": gamelog_path,
		"legends_path": legends_path,
		"records_path": "%s/records.json" % records_root,
	}


static func _delete_tree_recursive(path: String) -> void:
	if path.is_empty():
		return
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)
		return
	if not DirAccess.dir_exists_absolute(path):
		return
	var dir: DirAccess = DirAccess.open(path)
	if dir == null:
		return
	dir.list_dir_begin()
	var entry: String = dir.get_next()
	while not entry.is_empty():
		if entry != "." and entry != "..":
			var child: String = "%s/%s" % [path, entry]
			if dir.current_is_dir():
				_delete_tree_recursive(child)
			else:
				DirAccess.remove_absolute(child)
		entry = dir.get_next()
	dir.list_dir_end()
	DirAccess.remove_absolute(path)


## Teardown / cleanup: deletes or quarantines all fixture files under isolated roots,
## restores snapshotted configs byte-identically, and verifies normal roots & Start Playing are clean.
func teardown_fixture(target_manifest: Dictionary = {}) -> Dictionary:
	var m: Dictionary = target_manifest if not target_manifest.is_empty() else manifest
	var roots: Dictionary = m.get("roots", {})
	var cleanup_mode: String = str(m.get("cleanup", "delete")).to_lower()
	var manifest_id: String = str(m.get("manifest_id", "unknown"))
	var errors: Array[String] = []

	var root_paths: Array[String] = []
	for rk in ["save_root", "world_root", "records_root", "macro_root", "movie_root"]:
		var p: String = str(roots.get(rk, "")).strip_edges()
		if not p.is_empty():
			root_paths.append(p)
	for fk in ["gamelog_path", "legends_path"]:
		var fp: String = str(roots.get(fk, "")).strip_edges()
		if not fp.is_empty():
			root_paths.append(fp)

	if cleanup_mode == "quarantine":
		var q_dir: String = "%s/%s_t%d" % [QUARANTINE_BASE_ROOT, manifest_id, current_tick]
		if not DirAccess.dir_exists_absolute(q_dir):
			DirAccess.make_dir_recursive_absolute(q_dir)
		for rp in root_paths:
			if FileAccess.file_exists(rp):
				var src_f: FileAccess = FileAccess.open(rp, FileAccess.READ)
				if src_f != null:
					var data: PackedByteArray = src_f.get_buffer(src_f.get_length())
					src_f.close()
					var dst_f: FileAccess = FileAccess.open("%s/%s" % [q_dir, rp.get_file()], FileAccess.WRITE)
					if dst_f != null:
						dst_f.store_buffer(data)
						dst_f.close()
				DirAccess.remove_absolute(rp)
			elif DirAccess.dir_exists_absolute(rp):
				_delete_tree_recursive(rp)
	else:
		for rp in root_paths:
			_delete_tree_recursive(rp)

	# Remove parent fixture folder if empty (e.g. user://fixtures/<manifest_id>)
	var save_root: String = str(roots.get("save_root", "")).strip_edges()
	if not save_root.is_empty():
		var parent_dir: String = save_root.get_base_dir()
		if parent_dir.begins_with("user://fixtures/") and DirAccess.dir_exists_absolute(parent_dir):
			_delete_tree_recursive(parent_dir)

	# Restore snapshotted configs byte-identically
	var config_byte_identical: bool = true
	for cfg_path in _config_snapshots.keys():
		var snap: Dictionary = _config_snapshots[cfg_path]
		var existed: bool = bool(snap.get("exists", false))
		var orig_bytes: PackedByteArray = snap.get("bytes", PackedByteArray())
		if existed:
			var need_restore: bool = true
			if FileAccess.file_exists(cfg_path):
				var cf: FileAccess = FileAccess.open(cfg_path, FileAccess.READ)
				if cf != null:
					var cur_bytes: PackedByteArray = cf.get_buffer(cf.get_length())
					cf.close()
					if cur_bytes == orig_bytes:
						need_restore = false
			if need_restore and str(cfg_path).begins_with("user://"):
				var base_d: String = str(cfg_path).get_base_dir()
				if not DirAccess.dir_exists_absolute(base_d):
					DirAccess.make_dir_recursive_absolute(base_d)
				var rf: FileAccess = FileAccess.open(cfg_path, FileAccess.WRITE)
				if rf != null:
					rf.store_buffer(orig_bytes)
					rf.close()
				else:
					config_byte_identical = false
					errors.append("Failed to restore config file: %s" % cfg_path)
		else:
			if FileAccess.file_exists(cfg_path) and str(cfg_path).begins_with("user://"):
				DirAccess.remove_absolute(cfg_path)

	# Verify all active fixture roots are empty/removed
	for rp in root_paths:
		if FileAccess.file_exists(rp) or DirAccess.dir_exists_absolute(rp):
			errors.append("Teardown residue remains at: %s" % rp)

	# Verify normal WorldSaveStore / Start Playing has zero fixture worlds
	var store := WorldSaveStore.new()
	var folders: Array[String] = store.list_world_folders()
	for folder in folders:
		if folder.find(manifest_id) != -1 or folder.begins_with("fixture_"):
			errors.append("Fixture leaked into Start Playing world folder list: %s" % folder)

	active = false
	return {
		"ok": errors.is_empty(),
		"manifest_id": manifest_id,
		"cleanup_mode": cleanup_mode,
		"config_byte_identical": config_byte_identical,
		"start_playing_clean": errors.is_empty(),
		"errors": errors,
	}


## Helper building the canonical Prompt 6.14 Round-19 pattern fixture manifest:
##   death -> corpse -> ghost -> memorial stops haunting
##   deferred legs named: ghost 176.6, burial/memorial 175.5/175.8, tantrum recovery 163.7
static func build_pattern_fixture_manifest(root_base: String = "user://fixtures/pattern_haunting_6_14", seed_val: int = 61401) -> Dictionary:
	return {
		"manifest_id": "pattern_death_corpse_ghost_memorial_6_14",
		"owner": "6.14",
		"seed": seed_val,
		"roots": {
			"save_root": "%s/save" % root_base,
			"world_root": "%s/world" % root_base,
			"gamelog_path": "%s/logs/gamelog.txt" % root_base,
			"legends_path": "%s/legends/legends.json" % root_base,
			"records_root": "%s/records" % root_base,
			"macro_root": "%s/macros" % root_base,
			"movie_root": "%s/movies" % root_base,
		},
		"cleanup": "delete",
		"deferred_legs": [
			"ghost 176.6",
			"burial/memorial 175.5/175.8",
			"tantrum recovery 163.7",
		],
		"entities": [
			{"stable_id": 101, "kind": "dwarf", "name": "Urist McHaunted", "caged": false},
			{"stable_id": 102, "kind": "dwarf", "name": "Doren McMason", "caged": false},
			{"stable_id": 201, "kind": "item", "name": "granite slab", "caged": false},
		],
		"cascade_script": [
			{
				"tick_offset": 10,
				"verb": "stage_death",
				"target_id": 101,
				"expected_announcement": "Urist McHaunted has been found dead.",
				"expected_state": "dead",
			},
			{
				"tick_offset": 20,
				"verb": "spawn_corpse",
				"target_id": 101,
				"expected_announcement": "Urist McHaunted's corpse lies unburied.",
				"expected_state": "corpse",
			},
			{
				"tick_offset": 50,
				"verb": "rise_ghost",
				"target_id": 101,
				"expected_announcement": "Urist McHaunted has risen as a ghost!",
				"expected_state": "haunting",
			},
		],
		"recovery_assertion": {
			"player_action": "engrave_memorial_slab",
			"action_tick": 60,
			"target_id": 101,
			"state_to_stop": "haunting",
			"tick_bound": 5,
		},
	}
