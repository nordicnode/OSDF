extends RefCounted
## Prompt 20.9 sole owner: save fixtures isolation root and deferred
## content legs. Fixture state only under Prompt 6.14's contract, cited
## never restated: explicit non-player route, separate fixture roots,
## stated teardown, fixture-forced states labelled. Candidate interim
## root/protocol/format, project-chosen, non-classic. Adds no screen;
## no fixture save ever lists in Start Playing (world list scans only
## the player save root, world_save_store.gd SAVE_ROOT).
const FIXTURE_SAVE_ROOT := "user://fixtures/save_fixtures"
const PLAYER_SAVE_ROOT := "user://save"
const PLAYER_LOCAL_SAVE := "user://fortress_save_v3.json"
const PLAYER_CONFIG_ROOT := "user://data/init"
# Whole-tree hash scope incl. config (VRF-20.9-tree-hash-scope):
# every sibling a save operation could touch.
const PLAYER_HASH_SCOPE: Array[String] = [
	PLAYER_SAVE_ROOT, PLAYER_LOCAL_SAVE, PLAYER_CONFIG_ROOT]
const FORBIDDEN_FRAGMENTS: Array[String] = [
	"data/save", "user://save", "user://fortress_save",
	"user://gamelog", "user://legends", "user://records",
	"user://data/init"]
const VRF_ROWS: Array[Dictionary] = [
	{"id": "VRF-20.9-fixture-save-root", "owner": "20.9",
		"type": "verify-decision",
		"deadline": "before Prompt 20 is implemented",
		"interim": "candidate interim project-chosen non-classic"},
	{"id": "VRF-20.9-fault-injection-containment", "owner": "20.9",
		"type": "verify-decision",
		"deadline": "before Prompt 20 is implemented",
		"interim": "candidate interim project-chosen non-classic"},
	{"id": "VRF-20.9-tree-hash-scope", "owner": "20.9",
		"type": "verify-decision",
		"deadline": "before Prompt 20.6 is implemented",
		"interim": "candidate interim project-chosen non-classic"},
]
# Deferred content legs, Prompt 19.9 model cited never restated.
# Fixture evidence never discharges a D-item; re-run against real
# produced state when the discharger sends, recorded against the ID.
const D_ITEMS: Array[Dictionary] = [
	{"id": "D-20-mid-siege-reload", "owner": "20",
		"leg": "mid-siege save/reload exactness",
		"discharger": "siege producer prompts", "status": "open"},
	{"id": "D-20.4-hauler", "owner": "20.4",
		"leg": "hauler save/reload leg",
		"discharger": "hauling producer prompts", "status": "open"},
	{"id": "D-20.4-projectile", "owner": "20.4",
		"leg": "projectile save/reload leg",
		"discharger": "projectile producer prompts", "status": "open"},
	{"id": "D-20.4-season-twin", "owner": "20.4",
		"leg": "season-twin save/reload leg",
		"discharger": "season producer prompts", "status": "open"},
	{"id": "D-21.1-esc-matrix", "owner": "21.1",
		"leg": "eight-state Esc matrix",
		"discharger": "fortress-state producer prompts",
		"status": "open"},
	{"id": "D-21.2-retire-legends", "owner": "21.2",
		"leg": "retire and Legends legs",
		"discharger": "section 13", "status": "open"},
	{"id": "D-21.3-date-advance", "owner": "21.3",
		"leg": "citation of Prompt 70.1 date-advance row",
		"discharger": "70.1", "status": "open"},
]

static func open_items() -> Array:
	var out := []
	for r in VRF_ROWS:
		out.append(str(r["id"]))
	for d in D_ITEMS:
		if str(d["status"]) == "open":
			out.append(str(d["id"]))
	return out

static func status() -> Dictionary:
	var ids := open_items()
	return {"status": "PARTIAL" if not ids.is_empty()
		else "pass-eligible", "open_ids": ids}

# --- path guard: fixture work may only write inside the fixture root
static func is_fixture_path(path: String) -> bool:
	var p := path.replace("\\", "/")
	if not p.begins_with(FIXTURE_SAVE_ROOT + "/") \
			and p != FIXTURE_SAVE_ROOT:
		return false
	for frag in FORBIDDEN_FRAGMENTS:
		if frag in p:
			return false
	return true

static func guard_write(path: String) -> Dictionary:
	if is_fixture_path(path):
		return {"ok": true}
	return {"ok": false, "reason":
		"refused: outside fixture save root " + path}

# --- whole-tree hash (read-only; player tree hashed, never written)
static func _collect(root: String, into: Array) -> void:
	var d := DirAccess.open(root)
	if d == null:
		return
	for f in d.get_files():
		into.append(root + "/" + f)
	for sub in d.get_directories():
		_collect(root + "/" + sub, into)

static func tree_hash(roots: Array) -> Dictionary:
	var files: Array = []
	for root in roots:
		var r := str(root)
		if FileAccess.file_exists(r):
			files.append(r)
		else:
			_collect(r, files)
	files.sort()
	var per_file := {}
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	for f in files:
		var bytes := FileAccess.get_file_as_bytes(str(f))
		var fc := HashingContext.new()
		fc.start(HashingContext.HASH_SHA256)
		fc.update(bytes)
		var fh := fc.finish().hex_encode()
		per_file[str(f)] = fh
		ctx.update((str(f) + "\n" + fh + "\n").to_utf8_buffer())
	return {"hash": ctx.finish().hex_encode(),
		"files": per_file, "file_count": files.size()}

static func hash_diff(before: Dictionary, after: Dictionary) -> Array:
	var changed := []
	var bf: Dictionary = before["files"]
	var af: Dictionary = after["files"]
	for k in bf:
		if not af.has(k) or str(af[k]) != str(bf[k]):
			changed.append(str(k))
	for k in af:
		if not bf.has(k):
			changed.append(str(k))
	changed.sort()
	return changed

# --- fixture save record: labelled fixture state, checksum trailer
static func fixture_record(payload: Dictionary) -> String:
	var body := JSON.stringify(payload)
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(body.to_utf8_buffer())
	return body + "\nSHA256:" + ctx.finish().hex_encode() + "\n"

static func parse_fixture_record(text: String) -> Dictionary:
	var idx := text.rfind("\nSHA256:")
	if idx < 0:
		return {"ok": false, "error": "truncated: checksum missing"}
	var body := text.substr(0, idx)
	var want := text.substr(idx + 8).strip_edges()
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(body.to_utf8_buffer())
	if ctx.finish().hex_encode() != want:
		return {"ok": false, "error": "corrupt: checksum mismatch"}
	var parsed = JSON.parse_string(body)
	if typeof(parsed) != TYPE_DICTIONARY:
		return {"ok": false, "error": "corrupt: payload not a record"}
	return {"ok": true, "record": parsed}

static func write_fixture_file(path: String, text: String,
		quota_bytes: int = -1) -> Dictionary:
	var g := guard_write(path)
	if not g["ok"]:
		return g
	DirAccess.make_dir_recursive_absolute(path.get_base_dir())
	if quota_bytes >= 0 and text.to_utf8_buffer().size() > quota_bytes:
		# Simulated disk-full inside the fixture root only.
		return {"ok": false, "error": "disk_full_simulated",
			"path": path}
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		return {"ok": false, "error": "open_failed", "path": path}
	f.store_string(text)
	f.close()
	return {"ok": true, "path": path}

static func read_fixture_file(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {"ok": false, "error": "missing", "path": path}
	return {"ok": true, "text": FileAccess.get_file_as_string(path)}

# --- fault legs, all targets fixture copies inside the fixture root
static func leg_kill_during_write(dir: String) -> Dictionary:
	# Partial tmp written, rename never happens: prior save intact.
	var target := dir + "/region_fixture/world.json"
	var good := fixture_record({"fixture": true, "tick": 100})
	var w := write_fixture_file(target, good)
	if not w["ok"]:
		return w
	var partial := write_fixture_file(target + ".tmp",
		good.substr(0, good.length() / 2))
	if not partial["ok"]:
		return partial
	var back := read_fixture_file(target)
	var parsed := parse_fixture_record(str(back["text"]))
	return {"ok": parsed["ok"] and int(parsed["record"]["tick"]) == 100,
		"leg": "kill_during_write", "leftover": target + ".tmp"}

static func leg_kill_during_copy_out(dir: String) -> Dictionary:
	var src := dir + "/region_fixture/world.json"
	var dst := dir + "/copy_out/world.json"
	var back := read_fixture_file(src)
	if not back["ok"]:
		return back
	var text := str(back["text"])
	var w := write_fixture_file(dst, text.substr(0, text.length() / 3))
	if not w["ok"]:
		return w
	var parsed := parse_fixture_record(
		str(read_fixture_file(dst)["text"]))
	# Partial copy is detected, never presented as a loadable save.
	return {"ok": not parsed["ok"], "leg": "kill_during_copy_out",
		"detected": str(parsed["error"])}

static func leg_disk_full(dir: String) -> Dictionary:
	var target := dir + "/region_fixture/world.json"
	var before := str(read_fixture_file(target)["text"])
	var big := fixture_record({"fixture": true, "tick": 200,
		"blob": "x".repeat(4096)})
	var w := write_fixture_file(target, big, 64)
	var after := str(read_fixture_file(target)["text"])
	return {"ok": not w["ok"] and after == before,
		"leg": "disk_full", "error": str(w.get("error", ""))}

static func leg_truncation(dir: String) -> Dictionary:
	var target := dir + "/truncated/world.json"
	var good := fixture_record({"fixture": true, "tick": 300})
	write_fixture_file(target, good)
	# Truncation cuts a fixture file, never a player file.
	write_fixture_file(target, good.substr(0, good.length() - 20))
	var parsed := parse_fixture_record(
		str(read_fixture_file(target)["text"]))
	return {"ok": not parsed["ok"], "leg": "truncation",
		"detected": str(parsed["error"])}

static func round_trip(dir: String) -> Dictionary:
	var target := dir + "/round_trip/world.json"
	var payload := {"fixture": true, "label": "fixture-forced",
		"tick": 4242, "units": 7}
	write_fixture_file(target, fixture_record(payload))
	var parsed := parse_fixture_record(
		str(read_fixture_file(target)["text"]))
	var ok: bool = parsed["ok"] \
		and int(parsed["record"]["tick"]) == 4242 \
		and str(parsed["record"]["label"]) == "fixture-forced"
	return {"ok": ok, "leg": "serialisation_round_trip"}

# --- teardown per 6.14: remove fixture tree, assert normal roots clean
static func _delete_tree(path: String) -> void:
	var d := DirAccess.open(path)
	if d == null:
		return
	for f in d.get_files():
		DirAccess.remove_absolute(path + "/" + f)
	for sub in d.get_directories():
		_delete_tree(path + "/" + sub)
	DirAccess.remove_absolute(path)

static func teardown(dir: String) -> Dictionary:
	if not is_fixture_path(dir):
		return {"ok": false, "reason": "teardown outside fixture root"}
	_delete_tree(dir)
	return {"ok": not DirAccess.dir_exists_absolute(dir),
		"removed": dir}

static func normal_roots_fixture_free() -> Dictionary:
	# No fixture marker may appear under the player roots.
	var files: Array = []
	_collect(PLAYER_SAVE_ROOT, files)
	for f in files:
		if "fixture" in str(f).to_lower():
			return {"ok": false, "polluted": str(f)}
	return {"ok": true}

# Full containment Check: hash player tree (incl. config) before and
# after every fault leg; any difference fails naming the changed path,
# never a silent restore. Reachable legs reported separately from
# deferred content legs; PARTIAL while any D/VRF item is open.
static func run_containment_check(run_dir: String,
		player_scope: Array = PLAYER_HASH_SCOPE) -> Dictionary:
	if not is_fixture_path(run_dir):
		return {"ok": false, "reason": "run dir outside fixture root"}
	var legs := []
	var failures := []
	var leg_fns := ["leg_kill_during_write", "leg_kill_during_copy_out",
		"leg_disk_full", "leg_truncation", "round_trip"]
	for fn in leg_fns:
		var before := tree_hash(player_scope)
		var res: Dictionary
		match fn:
			"leg_kill_during_write":
				res = leg_kill_during_write(run_dir)
			"leg_kill_during_copy_out":
				res = leg_kill_during_copy_out(run_dir)
			"leg_disk_full":
				res = leg_disk_full(run_dir)
			"leg_truncation":
				res = leg_truncation(run_dir)
			_:
				res = round_trip(run_dir)
		var after := tree_hash(player_scope)
		var changed := hash_diff(before, after)
		res["player_tree_identical"] = changed.is_empty()
		res["changed_paths"] = changed
		if not res["ok"] or not changed.is_empty():
			failures.append(str(res.get("leg", fn)))
		legs.append(res)
	var td := teardown(run_dir)
	var clean := normal_roots_fixture_free()
	if not td["ok"] or not clean["ok"]:
		failures.append("teardown_or_pollution")
	return {"ok": failures.is_empty(), "legs": legs,
		"failures": failures, "teardown": td,
		"normal_roots_clean": clean,
		"deferred_content_legs": D_ITEMS.duplicate(true),
		"status": status()}
