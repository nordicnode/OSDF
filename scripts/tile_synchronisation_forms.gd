extends RefCounted
## Prompt 2.40: tile synchronisation forms. Sole
## owner of barrier and rendezvous, readiness, wait,
## release, skew and late/missing handling for tiles.
## Host Prompt 2.39 cited, restated none. Template
## Prompt 70.63 cited, never redefined; registers
## 140.48/444.45 by label only; redundancy 67 and
## dependency 60, interruption 64 and feedback 65,
## granularity 63 and measurement 36, failure 47 and
## absence 43, provenance 48 cited by label only.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming
## VERIFY-68-01-F16-2-40-synchronisation.
## Genuine 0.47.05 init/interface checked 2026-12-19
## names only vertical synchronization display
## behaviour in init.txt, A_WAIT/A_SHORT_WAIT/
## A_SLEEP_WAIT and CIV_MISSION_RELEASE_OTHERS
## binds, and COMBAT_WRESTLE_RELEASE announcement
## tokens; no coordinating subjects, synchronisation
## kind, rendezvous/phase point, readiness condition,
## wait/hold rule, release trigger, skew/tolerance
## window, late/early/missing handling or recording
## rule for tiles is claimed, and those tokens are
## not generalised.

const VERIFY_ID := \
	"VERIFY-68-01-F16-2-40-synchronisation"
const SURFACES := ["tile_designation_digging",
	"construction_placement", "fluid_magma_flow",
	"temperature_updates", "cave_in_checks",
	"tile_reveal_hiding"]
const TRANSITIONS := ["wait", "release", "skew",
	"desynchronise"]
const VARIANTS := ["synchronised",
	"waiting_at_barrier", "released", "skewed",
	"late", "early", "missing_participant",
	"desynchronised", "no_synchronisation"]
const KINDS := ["barrier", "rendezvous",
	"simultaneous_start", "simultaneous_finish",
	"phase_lock", "none"]
const SUBJECTS := ["tile", "fluid_volume",
	"temperature_cell", "designation_batch",
	"reveal_frontier", "none"]
const WAIT_RULES := ["hold_until_release",
	"hold_with_timeout", "hold_interruptible",
	"hold_abandonable", "none"]
const HANDLINGS := ["proceed", "wait",
	"substitute", "desynchronise"]
const JOIN_RULES := ["join_current", "wait_next",
	"refused"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "coordinating_subjects",
	"synchronisation_kind", "rendezvous_phase_point",
	"readiness_condition", "wait_hold_rule",
	"release_trigger", "skew_tolerance_window",
	"late_early_missing_handling",
	"synchronisation_recording", "verify_id",
	"interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_synchronisation":
		return "no synchronisation rowed, so no " \
			+ transition + " is invented; " \
			+ "no-synchronisation distinct from " \
			+ "desynchronised and " \
			+ "waiting-at-barrier, and the " \
			+ "surface prints its " \
			+ "no-synchronisation row explicitly"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for transition in TRANSITIONS:
			for variant in VARIANTS:
				var reason := _impossible(
					transition, variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + transition
						+ "/" + variant,
					"surface": surface,
					"transition": transition,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"rule": "interim rule for "
						+ variant + " on " + surface
						+ " via " + transition
						+ "; synchronised distinct "
						+ "waiting-at-barrier, "
						+ "waiting-at-barrier distinct "
						+ "released, released distinct "
						+ "skewed, skewed distinct "
						+ "late, late distinct early, "
						+ "early distinct "
						+ "missing-participant, "
						+ "missing-participant distinct "
						+ "desynchronised, "
						+ "desynchronised distinct "
						+ "no-synchronisation, "
						+ "waiting-at-barrier distinct "
						+ "desynchronised",
					"outcome": variant,
					"coordinating_subjects":
						"tile, fluid volume, "
						+ "temperature cell, "
						+ "designation batch or "
						+ "reveal frontier as rowed "
						+ "for " + surface
						+ "; no coordinating "
						+ "subject stated in words, "
						+ "never assumed",
					"synchronisation_kind":
						"barrier, rendezvous, "
						+ "simultaneous-start, "
						+ "simultaneous-finish, "
						+ "phase-lock or none as "
						+ "rowed; absence of any "
						+ "coordination stated, "
						+ "never blank",
					"rendezvous_phase_point":
						"rowed rendezvous or phase "
						+ "point; absence stated "
						+ "in words",
					"readiness_condition":
						"rowed condition each "
						+ "participant must meet "
						+ "before it counts ready; "
						+ "counted ready without it "
						+ "refused, dependency 60 "
						+ "and interruption 64 cited",
					"wait_hold_rule":
						"who waits under what hold "
						+ "rule as rowed, with "
						+ "timeout, interruption or "
						+ "abandonment as rowed; "
						+ "wait/hold invented "
						+ "contrary to rows refused",
					"release_trigger":
						"exact rowed release "
						+ "trigger, all-at-once or "
						+ "staggered as rowed; "
						+ "release from an unrowed "
						+ "trigger refused, feedback "
						+ "65 cited",
					"skew_tolerance_window":
						"rowed tolerance window; "
						+ "inside it skewed but "
						+ "held, outside it "
						+ "desynchronised, skewed "
						+ "never presented "
						+ "synchronised, granularity "
						+ "63 and measurement 36 "
						+ "cited",
					"late_early_missing_handling":
						"proceed, wait, substitute "
						+ "citing redundancy 67, or "
						+ "desynchronise as rowed; "
						+ "missing strictly apart "
						+ "from late, arrival during "
						+ "release joins current, "
						+ "waits next or refused as "
						+ "rowed, failure 47 and "
						+ "absence 43 cited",
					"synchronisation_recording":
						"wait, release, skew and "
						+ "desynchronisation events "
						+ "recorded where rowed, "
						+ "surviving save/load/"
						+ "transform/transfer and "
						+ "destruction as rowed, "
						+ "provenance 48 cited",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim project-chosen "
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
			if not row.has(field) or \
					str(row[field]) == "":
				if field == "reason" and \
						not row["impossible"]:
					continue
				errors.append("missing " + field
					+ " " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors, "rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"groups": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, gid: String,
		surface: String, subject: String,
		kind: String, participants: Array,
		readiness_required: Array,
		wait_rule: String, release_trigger: String,
		skew_tolerance: int, late_handling: String,
		missing_handling: String,
		join_rule: String,
		release_mode: String = "all_at_once") \
		-> Dictionary:
	if state["groups"].has(gid):
		return _refuse("duplicate synchronisation id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if subject not in SUBJECTS:
		return _refuse("unrowed coordinating subject")
	if kind not in KINDS:
		return _refuse("unrowed synchronisation kind")
	if kind == "none":
		return define_no_synchronisation(state, gid,
			surface)
	if participants.size() < 2:
		return _refuse("synchronisation needs at "
			+ "least two coordinating participants "
			+ "rowed")
	if wait_rule not in WAIT_RULES \
			or wait_rule == "none":
		return _refuse("wait/hold invented contrary "
			+ "to rows refused; a barrier group "
			+ "rows its hold rule")
	if release_trigger == "":
		return _refuse("release trigger must be "
			+ "rowed; release from an unrowed "
			+ "trigger refused")
	if skew_tolerance < 0:
		return _refuse("skew tolerance invented "
			+ "contrary to rows refused")
	if late_handling not in HANDLINGS \
			or missing_handling not in HANDLINGS:
		return _refuse("unrowed late/missing "
			+ "participant handling")
	if join_rule not in JOIN_RULES:
		return _refuse("unrowed arrival-during-"
			+ "release rule")
	if release_mode not in ["all_at_once",
			"staggered"]:
		return _refuse("unrowed release mode")
	var parts := {}
	for p in participants:
		parts[p] = {"state": "pending",
			"offset": 0, "ready": false}
	state["groups"][gid] = {
		"id": gid, "surface": surface,
		"subject": subject, "kind": kind,
		"participants": parts,
		"readiness_required":
			readiness_required.duplicate(),
		"wait_rule": wait_rule,
		"release_trigger": release_trigger,
		"skew_tolerance": skew_tolerance,
		"late_handling": late_handling,
		"missing_handling": missing_handling,
		"join_rule": join_rule,
		"release_mode": release_mode,
		"variant": "waiting_at_barrier",
		"released_by": "", "events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true,
		"outcome": "waiting_at_barrier"}


static func define_no_synchronisation(
		state: Dictionary, gid: String,
		surface: String) -> Dictionary:
	if state["groups"].has(gid):
		return _refuse("duplicate synchronisation id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["groups"][gid] = {
		"id": gid, "surface": surface,
		"subject": "none", "kind": "none",
		"participants": {},
		"readiness_required": [],
		"wait_rule": "none",
		"release_trigger":
			"absent: no release trigger rowed",
		"skew_tolerance": 0,
		"late_handling": "wait",
		"missing_handling": "wait",
		"join_rule": "refused",
		"release_mode": "all_at_once",
		"variant": "no_synchronisation",
		"released_by": "",
		"events": ["no_synchronisation"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true,
		"outcome": "no_synchronisation"}


static func _entry(state: Dictionary,
		gid: String) -> Dictionary:
	return state["groups"].get(gid, {})


static func _readiness_ok(e: Dictionary,
		met: Array) -> bool:
	for req in e["readiness_required"]:
		if req not in met:
			return false
	return true


static func arrive(state: Dictionary, gid: String,
		participant: String, met: Array,
		offset: int = 0,
		phase: String = "at_point") -> Dictionary:
	var e := _entry(state, gid)
	if e.is_empty():
		return _refuse("unknown synchronisation")
	if e["variant"] == "no_synchronisation":
		return _refuse("no synchronisation rowed; "
			+ "no barrier arrival invented, "
			+ "no-synchronisation distinct "
			+ "desynchronised")
	if not e["participants"].has(participant):
		if e["variant"] == "released":
			return _arrive_during_release(e,
				participant)
		return _refuse("unrowed participant; "
			+ "coordinating subjects are rowed, "
			+ "never assumed")
	if not _readiness_ok(e, met):
		return _refuse("participant counted ready "
			+ "without its rowed readiness "
			+ "condition refused")
	var p: Dictionary = e["participants"][participant]
	p["ready"] = true
	p["offset"] = offset
	if phase == "early":
		p["state"] = "early"
		e["variant"] = "early"
		e["events"].append("early:" + participant)
		return {"ok": true, "outcome": "early",
			"held": true}
	if phase == "late" \
			or e["variant"] == "released":
		p["state"] = "late"
		e["events"].append("late:" + participant)
		if e["join_rule"] == "refused":
			return _refuse("late arrival refused "
				+ "outright as rowed; late "
				+ "distinct missing-participant")
		e["variant"] = "late"
		return {"ok": true, "outcome": "late",
			"join_rule": e["join_rule"]}
	if absi(offset) > int(e["skew_tolerance"]):
		p["state"] = "desynchronised"
		e["variant"] = "desynchronised"
		e["events"].append(
			"desynchronised:" + participant)
		return {"ok": true,
			"outcome": "desynchronised",
			"offset": offset}
	if offset != 0:
		p["state"] = "skewed"
		e["variant"] = "skewed"
		e["events"].append("skewed:" + participant)
		return {"ok": true, "outcome": "skewed",
			"offset": offset, "held": true}
	p["state"] = "waiting"
	e["events"].append("arrive:" + participant)
	var all_ready := true
	for name in e["participants"]:
		if not bool(e["participants"][name]["ready"]):
			all_ready = false
	e["variant"] = "synchronised" if all_ready \
		else "waiting_at_barrier"
	return {"ok": true, "outcome": e["variant"]}


static func _arrive_during_release(e: Dictionary,
		participant: String) -> Dictionary:
	e["events"].append("late:" + participant)
	if e["join_rule"] == "refused":
		return _refuse("arrival during release "
			+ "refused outright as rowed")
	e["variant"] = "late"
	return {"ok": true, "outcome": "late",
		"join_rule": e["join_rule"]}


static func mark_missing(state: Dictionary,
		gid: String, participant: String) \
		-> Dictionary:
	var e := _entry(state, gid)
	if e.is_empty():
		return _refuse("unknown synchronisation")
	if not e["participants"].has(participant):
		return _refuse("unrowed participant")
	var p: Dictionary = e["participants"][participant]
	p["state"] = "missing"
	p["ready"] = false
	e["variant"] = "missing_participant"
	e["events"].append("missing:" + participant)
	return {"ok": true,
		"outcome": "missing_participant"}


static func substitute(state: Dictionary,
		gid: String, missing: String,
		replacement: String) -> Dictionary:
	var e := _entry(state, gid)
	if e.is_empty():
		return _refuse("unknown synchronisation")
	if e["missing_handling"] != "substitute":
		return _refuse("substitution not rowed for "
			+ "missing participants; missing "
			+ "distinct late")
	if not e["participants"].has(missing) \
			or e["participants"][missing]["state"] \
			!= "missing":
		return _refuse("only a missing participant "
			+ "is substituted, redundancy 67 "
			+ "cited")
	e["participants"].erase(missing)
	e["participants"][replacement] = {
		"state": "waiting", "offset": 0,
		"ready": true}
	e["variant"] = "waiting_at_barrier"
	e["events"].append("substitute:" + replacement)
	return {"ok": true,
		"outcome": "waiting_at_barrier"}


static func _missing_names(e: Dictionary) -> Array:
	var out: Array = []
	for name in e["participants"]:
		var st: String = \
			e["participants"][name]["state"]
		if st == "missing" or st == "pending":
			out.append(name)
	return out


static func release(state: Dictionary, gid: String,
		trigger: String) -> Dictionary:
	var e := _entry(state, gid)
	if e.is_empty():
		return _refuse("unknown synchronisation")
	if e["variant"] == "no_synchronisation":
		return _refuse("no synchronisation rowed; "
			+ "no release invented")
	if trigger != e["release_trigger"]:
		return _refuse("release from an unrowed "
			+ "trigger refused")
	if e["variant"] == "desynchronised":
		return _refuse("desynchronised group is "
			+ "not released as synchronised; "
			+ "desynchronised distinct "
			+ "no-synchronisation")
	var missing := _missing_names(e)
	if not missing.is_empty():
		match e["missing_handling"]:
			"wait":
				e["variant"] = \
					"missing_participant"
				return _refuse("missing "
					+ "participant; group waits "
					+ "as rowed, missing never "
					+ "treated as late")
			"desynchronise":
				e["variant"] = "desynchronised"
				e["events"].append(
					"desynchronised:missing")
				return {"ok": true,
					"outcome": "desynchronised"}
			"substitute":
				return _refuse("missing "
					+ "participant awaits its "
					+ "rowed substitute")
			"proceed":
				e["events"].append(
					"proceed_missing:"
					+ ",".join(missing))
	e["variant"] = "released"
	e["released_by"] = trigger
	e["events"].append("release:" + trigger
		+ ":" + e["release_mode"])
	return {"ok": true, "outcome": "released",
		"release_mode": e["release_mode"],
		"missing": missing}


static func advance(state: Dictionary, gid: String,
		what: String) -> Dictionary:
	var e := _entry(state, gid)
	if e.is_empty():
		return _refuse("unknown synchronisation")
	if e["variant"] != "released" \
			and e["variant"] != "no_synchronisation":
		return _refuse(what + " advancing ahead of "
			+ "the tile state it depends on "
			+ "refused; participants hold at "
			+ "the barrier until the rowed "
			+ "release")
	e["events"].append("advance:" + what)
	return {"ok": true, "outcome": e["variant"]}


static func desynchronise(state: Dictionary,
		gid: String, why: String) -> Dictionary:
	var e := _entry(state, gid)
	if e.is_empty():
		return _refuse("unknown synchronisation")
	if e["variant"] == "no_synchronisation":
		return _refuse("no synchronisation rowed; "
			+ "desynchronisation never collapsed "
			+ "into no-synchronisation")
	e["variant"] = "desynchronised"
	e["events"].append("desynchronise:" + why)
	return {"ok": true, "outcome": "desynchronised"}


static func present(state: Dictionary, gid: String,
		as_variant: String) -> Dictionary:
	var e := _entry(state, gid)
	if e.is_empty():
		return _refuse("unknown synchronisation")
	if as_variant != e["variant"]:
		return _refuse("presented as " + as_variant
			+ " but rowed " + e["variant"]
			+ "; skewed never synchronised, "
			+ "missing-participant never late, "
			+ "desynchronised never "
			+ "no-synchronisation")
	return {"ok": true, "outcome": as_variant}


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("groups"):
		return _refuse("forged save: no groups")
	for gid in saved["groups"]:
		var e: Dictionary = saved["groups"][gid]
		if e.get("variant", "") not in VARIANTS:
			return _refuse("forged save: unrowed "
				+ "variant")
		if e["variant"] == "no_synchronisation" \
				and e.get("kind", "") != "none":
			return _refuse("forged save: "
				+ "desynchronised collapsed "
				+ "into no-synchronisation")
		if e["variant"] == "synchronised":
			for name in e.get("participants", {}):
				var p: Dictionary = \
					e["participants"][name]
				if int(p.get("offset", 0)) != 0 \
						or not bool(p.get(
							"ready", false)):
					return _refuse("forged "
						+ "save: skewed or "
						+ "unready presented "
						+ "synchronised")
		if e["variant"] == "late":
			for name in e.get("participants", {}):
				if e["participants"][name].get(
						"state", "") == "missing":
					return _refuse("forged "
						+ "save: missing "
						+ "participant presented "
						+ "as late")
		if e["variant"] == "released":
			if str(e.get("released_by", "")) \
					!= str(e.get(
						"release_trigger", "")):
				return _refuse("forged save: "
					+ "released from an "
					+ "unrowed trigger")
			if e.get("missing_handling", "") \
					== "wait":
				for name in e.get(
						"participants", {}):
					var st: String = \
						e["participants"][name] \
						.get("state", "")
					if st == "missing" \
							or st == "pending":
						return _refuse(
							"forged save: "
							+ "released while "
							+ "missing handling "
							+ "rows wait")
		if int(e.get("skew_tolerance", 0)) < 0:
			return _refuse("forged save: skew "
				+ "tolerance invented contrary "
				+ "to rows")
	return {"ok": true, "outcome": "loaded",
		"state": saved.duplicate(true)}
