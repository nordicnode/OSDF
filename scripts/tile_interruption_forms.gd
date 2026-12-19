extends RefCounted
## Prompt 2.36: tile interruption forms. Sole
## owner of interruption source and priority,
## suspension point, saved state, resumption
## and nesting for tiles. Host Prompt 2.35
## cited, restated none. Template Prompt 70.59
## cited, never redefined; registers
## 140.44/444.41 by label only; failure 47,
## authority 52, precedence 35, selection 50,
## lifecycle 41, dependency 60,
## reversibility 57, cost 55, capacity 56,
## aggregation 46, provenance 48,
## granularity 63 cited. All rows interim,
## project-chosen, non-classic, PARTIAL naming
## VERIFY-64-01-F16-2-36-interruption.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only SUSPENDBUILDING and
## BUILDJOB_SUSPEND binds and
## CONSTRUCTION_SUSPENDED, LINKAGE_SUSPENDED,
## ADV_SLEEP_INTERRUPTED and
## COMBAT_EVENT_ATTACK_INTERRUPTED tokens; no
## interruptible subject, source, priority,
## suspension point, saved state, resumption
## trigger or point, cost, nesting or
## recording rule is claimed, tokens not
## generalised.

const VERIFY_ID := \
	"VERIFY-64-01-F16-2-36-interruption"
const SURFACES := ["tile_designation",
	"digging_construction_tile",
	"fluid_flow_tiles", "tile_collapse",
	"tile_inspection"]
const TRANSITIONS := ["interrupt", "preempt",
	"suspend", "resume", "restart", "abandon"]
const VARIANTS := ["running", "interrupted",
	"preempted", "suspended", "resumed",
	"restarted", "abandoned", "compensated",
	"uninterruptible", "no_interruption"]
const SOURCES := ["danger", "need", "order",
	"cancellation", "incapacity", "destruction",
	"save_load", "material_removed"]
const SUSPENSION_POINTS := ["immediate",
	"safe_boundary", "never"]
const RESUMPTION_POINTS := ["continue",
	"restart", "compensate", "abandon"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible",
	"reason", "rule", "outcome",
	"interruptible_subject",
	"interruption_source",
	"preemption_priority", "suspension_point",
	"state_saved_on_suspension",
	"resumption_trigger", "resumption_point",
	"interruption_cost",
	"nested_interruption_handling",
	"interruption_recording", "verify_id",
	"interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_interruption" and \
			transition in ["interrupt",
			"preempt", "suspend"]:
		return "no interruption rowed, so no " \
			+ "source, priority or suspension " \
			+ "point is invented; " \
			+ "no-interruption distinct from " \
			+ "running and uninterruptible"
	if variant == "uninterruptible" and \
			transition in ["interrupt",
			"preempt"]:
		return "an uninterruptible subject is " \
			+ "never interrupted or preempted; " \
			+ "uninterruptible distinct from " \
			+ "running"
	if variant == "running" and transition in \
			["restart", "abandon"]:
		return "a running record is not the " \
			+ "outcome of restarting or " \
			+ "abandoning; running distinct " \
			+ "from resumed and restarted"
	if variant == "abandoned" and transition in \
			["resume", "restart"]:
		return "abandoned work never resumes or " \
			+ "restarts and never silently " \
			+ "completes; abandoned distinct " \
			+ "from compensated"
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
					"id": surface + "/"
						+ transition + "/"
						+ variant,
					"surface": surface,
					"transition": transition,
					"variant": variant,
					"impossible":
						reason != "",
					"reason": reason,
					"rule": "interim rule for "
						+ variant + " on "
						+ surface + " via "
						+ transition
						+ "; running distinct "
						+ "interrupted, "
						+ "interrupted distinct "
						+ "preempted, preempted "
						+ "distinct suspended, "
						+ "suspended distinct "
						+ "resumed, resumed "
						+ "distinct restarted, "
						+ "restarted distinct "
						+ "abandoned, abandoned "
						+ "distinct compensated, "
						+ "uninterruptible and "
						+ "no-interruption "
						+ "distinct running",
					"outcome": variant,
					"interruptible_subject":
						"tile job, designation, "
						+ "fluid update or tile "
						+ "inspection as rowed "
						+ "for " + surface,
					"interruption_source":
						"danger, need, order, "
						+ "cancellation, "
						+ "incapacity, "
						+ "destruction, "
						+ "save/load or material "
						+ "removed as rowed; "
						+ "sources that must "
						+ "queue or be ignored "
						+ "stated in words, "
						+ "absence of a source "
						+ "never blank",
					"preemption_priority":
						"rowed priority "
						+ "comparison decides "
						+ "preemption against "
						+ "queueing or ignoring; "
						+ "unrowed priority "
						+ "refused",
					"suspension_point":
						"immediately, at a safe "
						+ "boundary, or never, "
						+ "as rowed; absence of "
						+ "a suspension point "
						+ "stated in words",
					"state_saved_on_suspension":
						"progress, inputs "
						+ "consumed, position, "
						+ "designation, partial "
						+ "output and claimant "
						+ "saved as rowed; "
						+ "discarded, dropped "
						+ "or returned inputs "
						+ "stated with cost, "
						+ "never vanishing",
					"resumption_trigger":
						"rowed trigger and "
						+ "resumer with "
						+ "prerequisites "
						+ "rechecked; absence "
						+ "of a resumption path "
						+ "stated in words",
					"resumption_point":
						"continue from saved "
						+ "state, restart from "
						+ "the beginning, "
						+ "compensate for "
						+ "partial work, or "
						+ "abandon outright, as "
						+ "rowed only",
					"interruption_cost":
						"rowed cost of "
						+ "interrupting, "
						+ "suspending, resuming, "
						+ "restarting, "
						+ "compensating and "
						+ "abandoning stated "
						+ "per path",
					"nested_interruption_handling":
						"a second interruption "
						+ "of a suspended "
						+ "subject stacks as "
						+ "rowed, inner resumes "
						+ "first, outer "
						+ "abandonment while "
						+ "inner is live ruled "
						+ "in words, outer "
						+ "suspension never "
						+ "corrupted",
					"interruption_recording":
						"each interrupt, "
						+ "preempt, suspend, "
						+ "resume, restart, "
						+ "abandon and "
						+ "compensate event "
						+ "recorded where rowed, "
						+ "surviving save/load "
						+ "and subject "
						+ "destruction as rowed, "
						+ "provenance 48 cited",
					"verify_id": VERIFY_ID,
					"interim_label":
						"interim "
						+ "project-chosen "
						+ "non-classic",
				})
	return {"rows": rows,
		"impossible": impossible}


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
				errors.append("missing "
					+ field + " " + row["id"])
	return {"ok": errors.is_empty(),
		"errors": errors,
		"rows": c["rows"].size(),
		"impossible": c["impossible"]}


static func new_state() -> Dictionary:
	return {"subjects": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, sid: String,
		surface: String, subject: String,
		priority: int, suspension_point: String,
		resumption_point: String, cost: int,
		total_progress: int, tile_version: int,
		allowed_sources: Array,
		queue_sources: Array,
		ignore_sources: Array,
		uninterruptible: bool) -> Dictionary:
	if state["subjects"].has(sid):
		return _refuse("duplicate subject id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if suspension_point not in SUSPENSION_POINTS:
		return _refuse("unrowed suspension point")
	if resumption_point not in RESUMPTION_POINTS:
		return _refuse("unrowed resumption point")
	if cost < 0:
		return _refuse("negative cost unrowed")
	if total_progress <= 0:
		return _refuse("total progress must be "
			+ "positive")
	for src in allowed_sources + queue_sources \
			+ ignore_sources:
		if src not in SOURCES:
			return _refuse("unrowed source "
				+ str(src))
	state["subjects"][sid] = {
		"id": sid, "surface": surface,
		"subject": subject, "priority": priority,
		"suspension_point": suspension_point,
		"resumption_point": resumption_point,
		"cost": cost, "cost_paid": 0,
		"total_progress": total_progress,
		"progress": 0, "tile_version": tile_version,
		"allowed_sources": allowed_sources.duplicate(),
		"queue_sources": queue_sources.duplicate(),
		"ignore_sources": ignore_sources.duplicate(),
		"uninterruptible": uninterruptible,
		"variant": "uninterruptible" \
			if uninterruptible else "running",
		"inputs": [], "returned_inputs": [],
		"dropped_inputs": [], "claimant": "",
		"position": "", "designation": "",
		"partial_output": "", "completed": false,
		"source": "", "saved": {}, "stack": [],
		"pending_source": "",
		"compensated_amount": 0, "events": [],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true,
		"outcome": state["subjects"][sid]["variant"]}


static func define_no_interruption(
		state: Dictionary, sid: String,
		surface: String,
		subject: String) -> Dictionary:
	if state["subjects"].has(sid):
		return _refuse("duplicate subject id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["subjects"][sid] = {
		"id": sid, "surface": surface,
		"subject": subject, "priority": 0,
		"suspension_point":
			"absent: no suspension point rowed",
		"resumption_point":
			"absent: no resumption path rowed",
		"cost": 0, "cost_paid": 0,
		"total_progress": 0, "progress": 0,
		"tile_version": 0, "allowed_sources": [],
		"queue_sources": [], "ignore_sources": [],
		"uninterruptible": false,
		"variant": "no_interruption",
		"inputs": [], "returned_inputs": [],
		"dropped_inputs": [], "claimant": "",
		"position": "", "designation": "",
		"partial_output": "", "completed": false,
		"source": "", "saved": {}, "stack": [],
		"pending_source": "",
		"compensated_amount": 0, "events": [],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_interruption"}


static func _subject(state: Dictionary,
		sid: String) -> Dictionary:
	return state["subjects"].get(sid, {})


static func set_work(state: Dictionary,
		sid: String, claimant: String,
		position: String, designation: String,
		inputs: Array) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	s["claimant"] = claimant
	s["position"] = position
	s["designation"] = designation
	s["inputs"] = inputs.duplicate()
	return {"ok": true, "outcome": s["variant"]}


static func advance(state: Dictionary,
		sid: String, amount: int) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] not in ["running", "resumed",
			"restarted", "uninterruptible"]:
		return _refuse("only running work "
			+ "advances; suspended is not running")
	if amount < 0:
		return _refuse("negative progress unrowed")
	s["progress"] = mini(s["total_progress"],
		int(s["progress"]) + amount)
	if s["progress"] >= s["total_progress"]:
		s["completed"] = true
		s["partial_output"] = "finished"
	return {"ok": true, "outcome": s["variant"],
		"progress": s["progress"],
		"completed": s["completed"]}


static func finish_tile(state: Dictionary,
		sid: String) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if not s["completed"] or \
			int(s["progress"]) < \
			int(s["total_progress"]):
		return _refuse("partial progress never "
			+ "invents a finished tile")
	return {"ok": true, "outcome": "finished"}


static func _snapshot(s: Dictionary) -> Dictionary:
	return {"progress": s["progress"],
		"inputs": s["inputs"].duplicate(),
		"claimant": s["claimant"],
		"position": s["position"],
		"designation": s["designation"],
		"partial_output": s["partial_output"],
		"tile_version": s["tile_version"],
		"variant": s["variant"]}


static func _interrupt(state: Dictionary,
		sid: String, source: String,
		source_priority: int, mode: String,
		boundary_interval: int) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] == "no_interruption":
		return _refuse("no interruption rowed, "
			+ "no source invented")
	if s["uninterruptible"]:
		return _refuse("uninterruptible subject "
			+ "never interrupted or preempted")
	if s["variant"] not in ["running", "resumed",
			"restarted"]:
		return _refuse("only running work is "
			+ "interrupted; use nested "
			+ "interruption for suspended work")
	if source in s["ignore_sources"]:
		return {"ok": true, "outcome": "ignored",
			"variant": s["variant"]}
	if source in s["queue_sources"]:
		s["pending_source"] = source
		return {"ok": true, "outcome": "queued",
			"variant": s["variant"]}
	if source not in s["allowed_sources"]:
		return _refuse("interruption by unrowed "
			+ "source refused")
	if mode == "preempt" and \
			source_priority <= int(s["priority"]):
		return _refuse("preemption at unrowed "
			+ "priority refused; source must "
			+ "outrank subject")
	if s["suspension_point"] == "never":
		return _refuse("no suspension point "
			+ "rowed; work stops never")
	if s["suspension_point"] == "safe_boundary" \
			and boundary_interval > 0 and \
			int(s["progress"]) % boundary_interval \
			!= 0:
		s["pending_source"] = source
		return {"ok": true,
			"outcome": "queued_until_boundary",
			"variant": s["variant"]}
	s["saved"] = _snapshot(s)
	s["source"] = source
	s["pending_source"] = ""
	s["cost_paid"] = int(s["cost_paid"]) \
		+ int(s["cost"])
	s["variant"] = {"interrupt": "interrupted",
		"preempt": "preempted",
		"suspend": "suspended"}[mode]
	s["events"].append(mode + ":" + source)
	return {"ok": true, "outcome": s["variant"],
		"saved_progress": s["saved"]["progress"],
		"cost_paid": s["cost_paid"]}


static func interrupt(state: Dictionary,
		sid: String, source: String,
		source_priority: int) -> Dictionary:
	return _interrupt(state, sid, source,
		source_priority, "interrupt", 0)


static func preempt(state: Dictionary,
		sid: String, source: String,
		source_priority: int) -> Dictionary:
	return _interrupt(state, sid, source,
		source_priority, "preempt", 0)


static func suspend(state: Dictionary,
		sid: String, source: String,
		source_priority: int,
		boundary_interval: int) -> Dictionary:
	return _interrupt(state, sid, source,
		source_priority, "suspend",
		boundary_interval)


static func drop_inputs(state: Dictionary,
		sid: String, returned: bool) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] not in ["interrupted",
			"preempted", "suspended"]:
		return _refuse("inputs drop only on "
			+ "suspension")
	if returned:
		s["returned_inputs"] = \
			s["inputs"].duplicate()
	else:
		s["dropped_inputs"] = \
			s["inputs"].duplicate()
		s["cost_paid"] = int(s["cost_paid"]) \
			+ int(s["cost"])
	s["inputs"] = []
	return {"ok": true,
		"outcome": "returned" if returned \
			else "dropped_with_cost",
		"returned": s["returned_inputs"].size(),
		"dropped": s["dropped_inputs"].size(),
		"cost_paid": s["cost_paid"]}


static func resume(state: Dictionary,
		sid: String, trigger: String,
		current_tile_version: int,
		prerequisites_ok: bool) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] not in ["interrupted",
			"preempted", "suspended"]:
		return _refuse("only interrupted, "
			+ "preempted or suspended work "
			+ "resumes; abandoned never resumes")
	if trigger == "":
		return _refuse("resumption without a "
			+ "rowed trigger refused")
	if not prerequisites_ok:
		return _refuse("prerequisites rechecked "
			+ "and unmet; resumption refused")
	if not s["stack"].is_empty():
		return _refuse("inner interruption is "
			+ "live; inner resumes first")
	var saved: Dictionary = s["saved"]
	if s["resumption_point"] == "continue" and \
			current_tile_version != \
			int(saved.get("tile_version", -1)):
		return _refuse("suspended subject "
			+ "resuming on a changed tile "
			+ "refused; restart, compensate "
			+ "or abandon instead")
	s["tile_version"] = current_tile_version
	match s["resumption_point"]:
		"continue":
			s["progress"] = saved["progress"]
			s["inputs"] = saved["inputs"].duplicate()
			s["claimant"] = saved["claimant"]
			s["variant"] = "resumed"
		"restart":
			s["progress"] = 0
			s["variant"] = "restarted"
		"compensate":
			s["compensated_amount"] = \
				int(saved["progress"]) \
				* int(s["cost"])
			s["variant"] = "compensated"
		"abandon":
			s["returned_inputs"] = \
				saved["inputs"].duplicate()
			s["variant"] = "abandoned"
	s["cost_paid"] = int(s["cost_paid"]) \
		+ int(s["cost"])
	s["events"].append("resume:" + trigger)
	return {"ok": true, "outcome": s["variant"],
		"progress": s["progress"],
		"compensated_amount":
			s["compensated_amount"],
		"completed": s["completed"]}


static func restart(state: Dictionary,
		sid: String) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] not in ["interrupted",
			"preempted", "suspended"]:
		return _refuse("only suspended work "
			+ "restarts; abandoned never restarts")
	s["progress"] = 0
	s["completed"] = false
	s["partial_output"] = ""
	s["variant"] = "restarted"
	s["cost_paid"] = int(s["cost_paid"]) \
		+ int(s["cost"])
	s["events"].append("restart")
	return {"ok": true, "outcome": "restarted",
		"progress": 0}


static func compensate(state: Dictionary,
		sid: String) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] not in ["interrupted",
			"preempted", "suspended"]:
		return _refuse("only suspended partial "
			+ "work is compensated")
	var saved: Dictionary = s["saved"]
	s["compensated_amount"] = \
		int(saved.get("progress", s["progress"])) \
		* int(s["cost"])
	s["variant"] = "compensated"
	s["events"].append("compensate")
	return {"ok": true, "outcome": "compensated",
		"compensated_amount":
			s["compensated_amount"],
		"completed": s["completed"]}


static func abandon(state: Dictionary,
		sid: String, scope: String) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] in ["abandoned",
			"no_interruption"]:
		return _refuse("already abandoned or "
			+ "no interruption rowed")
	if scope == "outer" and \
			not s["stack"].is_empty():
		return _refuse("outer subject abandoned "
			+ "while inner interruption is "
			+ "live refused; resolve inner "
			+ "first")
	if scope == "inner" and \
			not s["stack"].is_empty():
		var frame: Dictionary = s["stack"].pop_back()
		s["saved"] = frame["saved"]
		s["source"] = frame["source"]
		s["variant"] = "suspended"
		s["events"].append("abandon:inner")
		return {"ok": true,
			"outcome": "inner_abandoned",
			"variant": "suspended",
			"saved_progress":
				s["saved"]["progress"]}
	s["returned_inputs"] = s["inputs"].duplicate()
	s["inputs"] = []
	s["completed"] = false
	s["variant"] = "abandoned"
	s["cost_paid"] = int(s["cost_paid"]) \
		+ int(s["cost"])
	s["events"].append("abandon")
	return {"ok": true, "outcome": "abandoned",
		"completed": false,
		"returned": s["returned_inputs"].size()}


static func nested_interrupt(state: Dictionary,
		sid: String, source: String,
		source_priority: int) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["variant"] not in ["interrupted",
			"preempted", "suspended"]:
		return _refuse("nested interruption "
			+ "needs a suspended subject")
	if source not in s["allowed_sources"]:
		return _refuse("nested interruption by "
			+ "unrowed source refused")
	if source_priority <= int(s["priority"]):
		return _refuse("nested interruption at "
			+ "unrowed priority refused")
	s["stack"].append({"saved": s["saved"],
		"source": s["source"],
		"variant": s["variant"]})
	s["source"] = source
	s["variant"] = "suspended"
	s["cost_paid"] = int(s["cost_paid"]) \
		+ int(s["cost"])
	s["events"].append("nested:" + source)
	return {"ok": true, "outcome": "suspended",
		"depth": s["stack"].size(),
		"outer_saved_progress":
			s["stack"][-1]["saved"]["progress"]}


static func resume_inner(state: Dictionary,
		sid: String) -> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if s["stack"].is_empty():
		return _refuse("no inner interruption "
			+ "to resume")
	var frame: Dictionary = s["stack"].pop_back()
	s["saved"] = frame["saved"]
	s["source"] = frame["source"]
	s["variant"] = "suspended"
	s["events"].append("resume:inner")
	return {"ok": true,
		"outcome": "inner_resumed",
		"variant": "suspended",
		"saved_progress": s["saved"]["progress"],
		"depth": s["stack"].size()}


static func present(state: Dictionary,
		sid: String, as_variant: String) \
		-> Dictionary:
	var s := _subject(state, sid)
	if s.is_empty():
		return _refuse("unknown subject")
	if as_variant == "completed" and \
			not s["completed"]:
		return _refuse("abandoned or partial "
			+ "work never presented completed")
	if as_variant != s["variant"]:
		return _refuse("presented as " + as_variant
			+ " but rowed " + s["variant"]
			+ "; suspended never running, "
			+ "uninterruptible never "
			+ "interruptible, abandoned never "
			+ "completed, no-interruption "
			+ "never interrupted")
	return {"ok": true, "outcome": as_variant}


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("subjects"):
		return _refuse("forged save: no subjects")
	for sid in saved["subjects"]:
		var s: Dictionary = saved["subjects"][sid]
		if s.get("variant", "") not in VARIANTS:
			return _refuse("forged save: "
				+ "unrowed variant")
		if s["variant"] == "no_interruption" and \
				str(s.get("source", "")) != "":
			return _refuse("forged save: "
				+ "no-interruption carrying "
				+ "a source, presented "
				+ "interrupted")
		if bool(s.get("uninterruptible", false)) \
				and s["variant"] in \
				["interrupted", "preempted"]:
			return _refuse("forged save: "
				+ "uninterruptible presented "
				+ "interruptible")
		if s["variant"] == "abandoned" and \
				bool(s.get("completed", false)):
			return _refuse("forged save: "
				+ "abandoned work silently "
				+ "completed")
		if s["variant"] == "running" and \
				not (s.get("saved", {}) as Dictionary) \
				.is_empty() and \
				str(s.get("source", "")) != "":
			return _refuse("forged save: "
				+ "suspended presented running")
		if int(s.get("progress", 0)) > \
				int(s.get("total_progress", 0)) \
				and s["variant"] != \
				"no_interruption":
			return _refuse("forged save: "
				+ "progress inventing a "
				+ "finished tile")
		for frame in s.get("stack", []):
			if not (frame as Dictionary).has("saved") \
					or not (frame as Dictionary) \
					.has("source"):
				return _refuse("forged save: "
					+ "nested interruption "
					+ "corrupting the outer "
					+ "suspension")
	return {"ok": true, "outcome": "loaded",
		"state": saved.duplicate(true)}
