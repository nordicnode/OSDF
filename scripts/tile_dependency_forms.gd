extends RefCounted
## Prompt 2.32: tile dependency forms. Sole
## owner of prerequisite and satisfaction,
## blocking/unblocking, cascade, cycle and
## waiver for tiles. Host Prompt 2.31 cited,
## restated none. Template Prompt 70.55 cited,
## never redefined; registers 140.40/444.37 by
## label only; precedence 35, selection 50,
## topology 51, authority 52, obligation 53,
## causality 42, capacity 56, representation 59
## cited. All rows interim, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-60-01-F16-2-32-dependency.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only D_DESIGNATE/
## DESIGNATE_DIG/DESIGNATE_CHANNEL/
## DESIGNATE_REMOVE_CONSTRUCTION binds,
## COMBAT_BLOCK/BLOCK_FIRE announcement tokens,
## HOTKEY_*_BLOCKS/STOCKPILE_BARBLOCK binds and
## EROSION_CYCLE_COUNT; no prerequisite, kind,
## satisfaction, blocking/unblocking, cascade,
## cycle or waiver/substitution rule is claimed,
## tokens not generalised.

const VERIFY_ID := \
	"VERIFY-60-01-F16-2-32-dependency"
const SURFACES := [
	"designation_job_creation",
	"mining_construction_tile_change",
	"fluid_temperature_tile_state",
	"look_pathing_stored_record",
	"tile_persistence_transfer"]
const TRANSITIONS := ["start", "continue",
	"complete"]
const FORMS := ["dependent_subject",
	"prerequisite_requirement",
	"dependency_kind", "satisfaction_state",
	"blocking_waiting", "unblocking_trigger",
	"cascade_on_prerequisite_loss",
	"dependency_cycle", "waiver_substitution",
	"dependency_recording"]
const VARIANTS := ["satisfied", "unsatisfied",
	"partially_satisfied", "blocked", "waived",
	"substituted", "cyclic", "broken",
	"no_dependency"]
const KINDS := ["hard", "soft", "partial",
	"alternative"]
const REQUIRED_FIELDS := ["id", "surface",
	"form", "variant", "impossible", "reason",
	"dependent_subject",
	"prerequisite_requirement",
	"dependency_kind", "satisfaction_state",
	"blocking_waiting", "unblocking_trigger",
	"cascade_on_prerequisite_loss",
	"dependency_cycle", "waiver_substitution",
	"dependency_recording", "identities",
	"decided_by", "decided_when",
	"audit_record", "persistence",
	"unknown_representation",
	"feedback_surface", "verify_id",
	"interim_label"]


static func _impossible(surface: String,
		form: String, variant: String) -> String:
	if variant == "no_dependency" and form in [
			"prerequisite_requirement",
			"dependency_kind",
			"satisfaction_state",
			"blocking_waiting",
			"unblocking_trigger",
			"cascade_on_prerequisite_loss",
			"dependency_cycle",
			"waiver_substitution"]:
		return "no dependency rowed, so no " \
			+ "prerequisite, kind, " \
			+ "satisfaction, blocking, " \
			+ "trigger, cascade, cycle or " \
			+ "waiver is invented; " \
			+ "no-dependency distinct " \
			+ "from unsatisfied"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var reason := _impossible(surface,
					form, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + form
						+ "/" + variant,
					"surface": surface,
					"form": form,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"dependent_subject":
						"tile designation/job, "
						+ "mining/construction "
						+ "change, fluid/"
						+ "temperature use, look/"
						+ "path reader or stored "
						+ "record named with "
						+ "start/continue/"
						+ "complete transition, "
						+ "or no subject in words",
					"prerequisite_requirement":
						"material, diggability, "
						+ "designation type, "
						+ "worker, tool, access, "
						+ "support, fluid depth, "
						+ "temperature, "
						+ "contamination, stored "
						+ "record or transferred "
						+ "state requirement "
						+ "named, or no "
						+ "prerequisite in words",
					"dependency_kind":
						"hard/soft/partial/"
						+ "alternative kind "
						+ "rowed per prerequisite, "
						+ "or no kind in words; "
						+ "kinds never borrowed "
						+ "across prerequisites",
					"satisfaction_state":
						"satisfied/unsatisfied/"
						+ "partially-satisfied "
						+ "judged by named judge "
						+ "on rowed evidence, or "
						+ "no satisfaction ruling "
						+ "in words; waived/"
						+ "substituted never "
						+ "originally satisfied",
					"blocking_waiting":
						"what blocks/waits and "
						+ "for which prerequisite, "
						+ "blocked distinct "
						+ "partially-satisfied, "
						+ "cyclic/broken never "
						+ "merely waiting, or no "
						+ "blocking ruling in "
						+ "words",
					"unblocking_trigger":
						"satisfaction, drying, "
						+ "cooling, access opening "
						+ "or record refresh "
						+ "trigger named; blocked "
						+ "dependent unblocks on "
						+ "its trigger and never "
						+ "without it, or no "
						+ "trigger in words",
					"cascade_on_prerequisite_loss":
						"collapse, flood or "
						+ "material change "
						+ "cascades to rowed "
						+ "rooms, stockpiles, "
						+ "paths and jobs only, "
						+ "never absent and never "
						+ "beyond rowed "
						+ "dependents, or no "
						+ "cascade ruling in "
						+ "words",
					"dependency_cycle":
						"two tiles each requiring "
						+ "the other detected and "
						+ "named, breaking by "
						+ "granted waiver/removal, "
						+ "never deadlocking "
						+ "silently, cyclic "
						+ "distinct broken, or no "
						+ "cycle ruling in words",
					"waiver_substitution":
						"waiver/substitution only "
						+ "by rowed granted actor, "
						+ "substitute named, "
						+ "waived/substituted "
						+ "distinct satisfied, or "
						+ "no waiver-substitution "
						+ "ruling in words",
					"dependency_recording":
						"dependent/prerequisite/"
						+ "kind/judge/actor/"
						+ "trigger/event/tick "
						+ "record kept, or no "
						+ "record in words",
					"identities": "tile/material/"
						+ "designation/worker/"
						+ "tool/fluid-depth/"
						+ "temperature/room/"
						+ "stockpile/path/stored-"
						+ "tile-record identities",
					"decided_by": "named judge/"
						+ "actor at designation, "
						+ "satisfaction, waiver, "
						+ "substitution, loss or "
						+ "cycle-breaking time",
					"decided_when": "at start, "
						+ "continue or complete; "
						+ "satisfying, withdrawing, "
						+ "substituting, blocking, "
						+ "unblocking, cascading, "
						+ "cycle forming/breaking, "
						+ "saving, loading or "
						+ "transferring",
					"audit_record": "dependent/"
						+ "prerequisite/kind/"
						+ "event/actor/judge/tick/"
						+ "reporter/observers kept",
					"persistence": "tuple verbatim "
						+ "across save/load/"
						+ "transform/transfer, "
						+ "re-judged on load, or "
						+ "printed recomputation",
					"unknown_representation":
						"unknown prerequisite "
						+ "never shown satisfied, "
						+ "waived or unblocked",
					"feedback_surface": "tile/"
						+ "material/designation/"
						+ "fluid state and each "
						+ "room/path/job dependent "
						+ "with state where rowed; "
						+ "interim never classic, "
						+ "blocked/partial never "
						+ "satisfied, waived/"
						+ "substituted never "
						+ "originally satisfied, "
						+ "cyclic/broken never "
						+ "merely waiting",
					"verify_id": VERIFY_ID,
					"interim_label": "interim "
						+ "project-chosen "
						+ "non-classic",
				})
	return {"rows": rows, "impossible": impossible}


static func validate_census() -> Dictionary:
	var c := census()
	var errors: Array = []
	var seen := {}
	for row in c["rows"]:
		if seen.has(row["id"]):
			errors.append("duplicate " + row["id"])
		seen[row["id"]] = true
		for field in REQUIRED_FIELDS:
			if not row.has(field) \
					or str(row[field]) == "":
				if field == "reason" \
						and not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"rows": c["rows"].size(),
		"impossible": c["impossible"],
		"errors": errors}


# Registry: {records:{id:rec}, audit:[], seq}
# rec: surface, transition, subject{}, prereqs[]
#   each {name,kind,group,satisfied,fraction,
#   threshold,waived,waived_by,substitute,
#   lost,depends_on_id}, state, judge,
#   waiver_authority[], cascade_targets[],
#   broken_targets[], cycle_members[],
#   proceeded, no_dependency
static func new_state() -> Dictionary:
	return {"records": {}, "audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func _rec(state: Dictionary,
		id: String) -> Dictionary:
	if not state["records"].has(id):
		return {}
	return state["records"][id]


static func _refused(reason: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": reason}


static func _prereq(state: Dictionary,
		id: String, name: String) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty():
		return {}
	for p in r["prereqs"]:
		if p["name"] == name:
			return p
	return {}


static func _cycle_members(state: Dictionary,
		start: String) -> Array:
	# DFS over depends_on_id edges; returns the
	# cycle containing start, or [].
	var stack: Array = [start]
	var path: Array = []
	var on_path := {}
	var visited := {}
	while not stack.is_empty():
		var cur: String = stack[stack.size() - 1]
		if not visited.has(cur):
			visited[cur] = true
			path.append(cur)
			on_path[cur] = true
			var r := _rec(state, cur)
			var pushed := false
			if not r.is_empty():
				for p in r["prereqs"]:
					var nxt := str(p.get(
						"depends_on_id", ""))
					if nxt == "" or bool(p.get(
							"waived", false)) \
							or str(p.get(
								"substitute",
								"")) != "":
						continue
					if on_path.has(nxt):
						var cyc: Array = []
						var take := false
						for n in path:
							if n == nxt:
								take = true
							if take:
								cyc.append(n)
						return cyc
					if not visited.has(nxt):
						stack.append(nxt)
						pushed = true
			if pushed:
				continue
		stack.pop_back()
		if not path.is_empty() \
				and path[path.size() - 1] == cur:
			path.pop_back()
			on_path.erase(cur)
	return []


static func _evaluate(state: Dictionary,
		id: String) -> String:
	var r := _rec(state, id)
	if r.is_empty():
		return ""
	if bool(r["no_dependency"]):
		r["state"] = "no_dependency"
		return r["state"]
	for p in r["prereqs"]:
		if bool(p.get("lost", false)):
			r["state"] = "broken"
			return r["state"]
	var cyc := _cycle_members(state, id)
	r["cycle_members"] = cyc
	if not cyc.is_empty():
		r["state"] = "cyclic"
		return r["state"]
	var blocked := false
	var partial := false
	var soft_open := false
	var any_waived := false
	var any_substituted := false
	var alt_groups := {}
	for p in r["prereqs"]:
		if bool(p.get("waived", false)):
			any_waived = true
			continue
		if str(p.get("substitute", "")) != "":
			any_substituted = true
			continue
		match str(p["kind"]):
			"hard":
				if not bool(p["satisfied"]):
					blocked = true
			"soft":
				if not bool(p["satisfied"]):
					soft_open = true
			"partial":
				var frac := float(p.get(
					"fraction", 0.0))
				if frac >= 1.0:
					pass
				elif frac > 0.0:
					partial = true
				else:
					blocked = true
			"alternative":
				var g := str(p.get("group", ""))
				if not alt_groups.has(g):
					alt_groups[g] = false
				if bool(p["satisfied"]):
					alt_groups[g] = true
	for g in alt_groups:
		if not alt_groups[g]:
			blocked = true
	if blocked:
		r["state"] = "blocked"
	elif partial:
		r["state"] = "partially_satisfied"
	elif any_waived:
		r["state"] = "waived"
	elif any_substituted:
		r["state"] = "substituted"
	elif soft_open:
		r["state"] = "unsatisfied"
	else:
		r["state"] = "satisfied"
	return r["state"]


static func define(state: Dictionary, id: String,
		surface: String, transition: String,
		subject: Dictionary, prereqs: Array,
		judge: String, waiver_authority: Array,
		cascade_targets: Array,
		tick: int) -> Dictionary:
	if not surface in SURFACES:
		return _refused("unrowed surface")
	if not transition in TRANSITIONS:
		return _refused("unrowed transition")
	if state["records"].has(id):
		return _refused("duplicate record id")
	if judge == "" or judge == "unknown":
		return _refused("unnamed judge; "
			+ "satisfaction judged by nobody "
			+ "refused")
	var norm: Array = []
	var names := {}
	for p in prereqs:
		var name := str(p.get("name", ""))
		var kind := str(p.get("kind", ""))
		if name == "" or names.has(name):
			return _refused("unnamed or "
				+ "duplicate prerequisite")
		if not kind in KINDS:
			return _refused("unrowed dependency "
				+ "kind for " + name)
		if kind == "alternative" \
				and str(p.get("group", "")) == "":
			return _refused("alternative "
				+ "prerequisite without a "
				+ "rowed alternative group")
		var frac := float(p.get("fraction", 0.0))
		if frac < 0.0 or frac > 1.0:
			return _refused("partial fraction "
				+ "outside 0..1")
		names[name] = true
		norm.append({"name": name, "kind": kind,
			"group": str(p.get("group", "")),
			"satisfied": bool(p.get(
				"satisfied", false)),
			"fraction": frac,
			"threshold": float(p.get(
				"threshold", 0.5)),
			"waived": false, "waived_by": "",
			"substitute": "", "lost": false,
			"depends_on_id": str(p.get(
				"depends_on_id", ""))})
	var rec := {"id": id, "surface": surface,
		"transition": transition,
		"subject": subject.duplicate(true),
		"prereqs": norm, "state": "",
		"judge": judge,
		"waiver_authority":
			waiver_authority.duplicate(),
		"cascade_targets":
			cascade_targets.duplicate(),
		"broken_targets": [],
		"cycle_members": [], "proceeded": false,
		"proceeded_state": "",
		"no_dependency": norm.is_empty(),
		"created_tick": tick}
	state["records"][id] = rec
	# A new edge can close a cycle through other
	# records; re-judge every record.
	for rid in state["records"]:
		_evaluate(state, rid)
	_audit(state, {"act": "define", "id": id,
		"surface": surface,
		"transition": transition, "judge": judge,
		"tick": tick, "outcome": rec["state"]})
	return {"ok": true, "outcome": rec["state"]}


static func satisfy(state: Dictionary,
		id: String, name: String, actor: String,
		fraction: float, tick: int) -> Dictionary:
	var r := _rec(state, id)
	var p := _prereq(state, id, name)
	if r.is_empty() or p.is_empty() \
			or actor == "" or actor == "unknown":
		return _refused("no such prerequisite or "
			+ "unnamed actor")
	if bool(r["no_dependency"]):
		return _refused("no-dependency record "
			+ "carrying a prerequisite refused")
	if bool(p.get("lost", false)):
		return _refused("lost prerequisite "
			+ "satisfied without restoration "
			+ "refused; broken stands")
	var was := str(r["state"])
	if str(p["kind"]) == "partial":
		if fraction < 0.0 or fraction > 1.0:
			return _refused("partial fraction "
				+ "outside 0..1")
		p["fraction"] = fraction
		p["satisfied"] = fraction >= 1.0
	else:
		p["satisfied"] = true
	var now := _evaluate(state, id)
	_audit(state, {"act": "satisfy", "id": id,
		"prerequisite": name, "actor": actor,
		"tick": tick, "outcome": now,
		"unblocked": was == "blocked"
			and now != "blocked"})
	return {"ok": true, "outcome": now,
		"unblocked": was == "blocked"
			and now != "blocked"}


static func withdraw(state: Dictionary,
		id: String, name: String, actor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	var p := _prereq(state, id, name)
	if r.is_empty() or p.is_empty() \
			or actor == "":
		return _refused("no such prerequisite or "
			+ "unnamed actor")
	p["satisfied"] = false
	p["fraction"] = 0.0
	var now := _evaluate(state, id)
	_audit(state, {"act": "withdraw", "id": id,
		"prerequisite": name, "actor": actor,
		"tick": tick, "outcome": now})
	return {"ok": true, "outcome": now}


static func lose(state: Dictionary, id: String,
		name: String, actor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	var p := _prereq(state, id, name)
	if r.is_empty() or p.is_empty() \
			or actor == "":
		return _refused("no such prerequisite or "
			+ "unnamed actor")
	# Hazard repaired: prerequisite loss cascades
	# to every rowed dependent, never silently
	# leaving rooms/paths/stockpiles broken.
	p["lost"] = true
	p["satisfied"] = false
	r["broken_targets"] = \
		r["cascade_targets"].duplicate()
	var now := _evaluate(state, id)
	_audit(state, {"act": "lose", "id": id,
		"prerequisite": name, "actor": actor,
		"tick": tick, "outcome": now,
		"cascade": r["broken_targets"].duplicate()})
	return {"ok": true, "outcome": now,
		"cascade": r["broken_targets"].duplicate()}


static func waive(state: Dictionary, id: String,
		name: String, actor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	var p := _prereq(state, id, name)
	if r.is_empty() or p.is_empty():
		return _refused("no such prerequisite")
	# Hazard repaired: waiver only by a rowed
	# granted actor.
	if not actor in r["waiver_authority"]:
		return _refused("waiver by actor the row "
			+ "does not grant refused")
	if bool(p.get("lost", false)):
		return _refused("lost prerequisite waived "
			+ "refused; broken distinct waived")
	p["waived"] = true
	p["waived_by"] = actor
	for rid in state["records"]:
		_evaluate(state, rid)
	_audit(state, {"act": "waive", "id": id,
		"prerequisite": name, "actor": actor,
		"tick": tick, "outcome": r["state"]})
	return {"ok": true, "outcome": r["state"]}


static func substitute(state: Dictionary,
		id: String, name: String,
		substitute_name: String, actor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	var p := _prereq(state, id, name)
	if r.is_empty() or p.is_empty() \
			or substitute_name == "":
		return _refused("no such prerequisite or "
			+ "unnamed substitute")
	if not actor in r["waiver_authority"]:
		return _refused("substitution by actor "
			+ "the row does not grant refused")
	if bool(p.get("lost", false)):
		return _refused("lost prerequisite "
			+ "substituted refused; broken "
			+ "distinct substituted")
	p["substitute"] = substitute_name
	for rid in state["records"]:
		_evaluate(state, rid)
	_audit(state, {"act": "substitute", "id": id,
		"prerequisite": name,
		"substitute": substitute_name,
		"actor": actor, "tick": tick,
		"outcome": r["state"]})
	return {"ok": true, "outcome": r["state"]}


static func proceed(state: Dictionary,
		id: String, actor: String,
		tick: int) -> Dictionary:
	var r := _rec(state, id)
	if r.is_empty() or actor == "":
		return _refused("no such dependent or "
			+ "unnamed actor")
	var now := _evaluate(state, id)
	# Hazard repaired: a tile never changes before
	# its material/access/support prerequisite was
	# satisfied, waived or substituted.
	if now in ["blocked", "cyclic", "broken"]:
		return _refused("dependent proceeding on "
			+ now + " prerequisite refused; "
			+ now + " never presented satisfied")
	if now == "partially_satisfied":
		for p in r["prereqs"]:
			if str(p["kind"]) == "partial" \
					and not bool(p.get(
						"waived", false)) \
					and str(p.get(
						"substitute",
						"")) == "" \
					and float(p["fraction"]) \
						< float(p["threshold"]):
				return _refused("partial "
					+ "prerequisite below "
					+ "rowed threshold; "
					+ "partially-satisfied "
					+ "never presented "
					+ "satisfied")
	r["proceeded"] = true
	r["proceeded_state"] = now
	_audit(state, {"act": "proceed", "id": id,
		"actor": actor, "tick": tick,
		"outcome": now})
	return {"ok": true, "outcome": now}


static func export_state(state: Dictionary) \
		-> Dictionary:
	return {"records": state["records"]
			.duplicate(true),
		"audit": state["audit"].duplicate(true),
		"seq": state["seq"]}


static func import_state(data: Dictionary) \
		-> Dictionary:
	if not data.has("records"):
		return {"ok": false, "reason": "no records"}
	var probe := {"records":
			data["records"].duplicate(true),
		"audit": [], "seq": 0}
	for id in probe["records"]:
		var r: Dictionary = probe["records"][id]
		if not r["surface"] in SURFACES \
				or not r["transition"] \
					in TRANSITIONS \
				or not r["state"] in VARIANTS:
			return {"ok": false,
				"reason": "forged surface/"
					+ "transition/state"}
		if bool(r["no_dependency"]) \
				and not r["prereqs"].is_empty():
			return {"ok": false,
				"reason": "no-dependency "
					+ "carrying prerequisite"}
		for p in r["prereqs"]:
			if not str(p["kind"]) in KINDS:
				return {"ok": false,
					"reason": "forged kind"}
			if bool(p.get("waived", false)) \
					and not str(p.get(
						"waived_by", "")) \
						in r["waiver_authority"]:
				return {"ok": false,
					"reason": "waiver by "
						+ "ungranted actor"}
			if r["state"] == "substituted" \
					and str(p.get(
						"substitute",
						"")) == "" \
					and not bool(p.get(
						"waived", false)) \
					and not bool(p.get(
						"satisfied", false)):
				return {"ok": false,
					"reason": "substituted "
						+ "without substitute"}
		# Re-judge on load: stored state must
		# match the recomputed state.
		var stored := str(r["state"])
		var judged := _evaluate(probe, id)
		if judged != stored:
			return {"ok": false,
				"reason": "stored state " + stored
					+ " contradicts re-judged "
					+ judged}
		if bool(r.get("proceeded", false)) \
				and str(r.get(
					"proceeded_state", "")) \
					in ["blocked", "cyclic",
						"broken"]:
			return {"ok": false,
				"reason": "proceeded on "
					+ stored + " prerequisite"}
	return {"ok": true, "state": {
		"records": data["records"].duplicate(true),
		"audit": data.get("audit", [])
			.duplicate(true),
		"seq": data.get("seq", 0)}}
