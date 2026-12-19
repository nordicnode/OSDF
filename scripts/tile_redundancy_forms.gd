extends RefCounted
## Prompt 2.39: tile redundancy forms. Sole owner of
## primary and backup, equivalence, activation,
## switchover, degradation and restoration for tiles.
## Host Prompt 2.38 cited, restated none. Template
## Prompt 70.62 cited, never redefined; registers
## 140.47/444.44 by label only; failure 47 and
## dependency 60, equivalence 49 and custody 61,
## cost 55 and interruption 64, capacity 56 and
## granularity 63, lifecycle 41 and reversibility 57,
## provenance 48, propagation 66 cited by label only.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-67-01-F16-2-39-redundancy.
## Genuine 0.47.05 init/interface checked 2026-12-19
## names only AUTOBACKUP save copying in d_init and
## D_MILITARY_REPLACE_CLOTHING / NOBLELIST_REPLACE
## binds; no primary subject, backup/substitute
## subject, redundancy kind, equivalence requirement,
## activation trigger, switchover rule or cost,
## degraded capability, restoration rule or recording
## rule for tiles is claimed, and those tokens are
## not generalised.

const VERIFY_ID := "VERIFY-67-01-F16-2-39-redundancy"
const SURFACES := ["floor_wall_tiles",
	"ramps_stairs", "constructed_natural_tiles",
	"fluid_covered_tiles", "designation_overlays",
	"cursor_tile_inspection"]
const TRANSITIONS := ["primary", "backup",
	"switchover", "restore"]
const VARIANTS := ["primary_active", "backup_active",
	"substituted", "degraded", "failed_over",
	"restored", "no_backup", "backup_unavailable",
	"contested_substitute"]
const KINDS := ["duplicate", "standby", "substitute",
	"degraded_mode", "none"]
const SUBJECTS := ["primary_tile", "primary_glyph",
	"substitute_material", "substitute_construction",
	"standby_route_tile", "degraded_passable_form",
	"fallback_display_glyph"]
const TRIGGERS := ["primary_impassable",
	"primary_destroyed", "primary_unavailable",
	"equivalence_failure", "player_designation"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "primary_subject",
	"backup_subject", "redundancy_kind",
	"equivalence_requirement", "activation_trigger",
	"switchover_rule_cost", "degraded_capability",
	"restoration_rule", "redundancy_recording",
	"verify_id", "interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_backup" and transition \
			in ["backup", "switchover", "restore"]:
		return "no backup rowed, so no backup, " \
			+ "switchover or restoration is " \
			+ "invented; no-backup distinct from " \
			+ "backup-unavailable and restored"
	if variant == "backup_unavailable" \
			and transition == "switchover":
		return "backup rowed but unavailable, so " \
			+ "switchover to it is impossible; " \
			+ "backup-unavailable distinct from " \
			+ "no-backup and backup-active"
	if variant == "primary_active" \
			and transition == "restore":
		return "primary already active, so there " \
			+ "is nothing to restore; restoration " \
			+ "is its own transition, never " \
			+ "collapsed into switchover"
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
						+ "; primary-active distinct "
						+ "backup-active, backup-active "
						+ "distinct substituted, "
						+ "substituted distinct degraded, "
						+ "degraded distinct failed-over, "
						+ "failed-over distinct restored, "
						+ "restored distinct no-backup, "
						+ "no-backup distinct "
						+ "backup-unavailable, "
						+ "backup-unavailable distinct "
						+ "contested-substitute, degraded "
						+ "distinct primary-active",
					"outcome": variant,
					"primary_subject":
						"primary tile or glyph as "
						+ "rowed for " + surface
						+ "; absence stated in words",
					"backup_subject":
						"substitute material or "
						+ "construction, standby route "
						+ "tile, degraded passable form "
						+ "or fallback display glyph as "
						+ "rowed; absence of a backup "
						+ "stated in words, never blank, "
						+ "and a fallback glyph is never "
						+ "presented as the primary tile",
					"redundancy_kind":
						"duplicate, standby, "
						+ "substitute, degraded-mode or "
						+ "none as rowed; absence of a "
						+ "backup prints its no-backup "
						+ "row explicitly",
					"equivalence_requirement":
						"what a substitute must match "
						+ "as rowed; an ineligible "
						+ "substitute is refused, "
						+ "equivalence 49 and custody 61 "
						+ "cited",
					"activation_trigger":
						"rowed trigger only; activation "
						+ "from an unrowed trigger "
						+ "refused, failure 47 and "
						+ "dependency 60 cited",
					"switchover_rule_cost":
						"rowed switchover rule and "
						+ "cost; cost silently invented "
						+ "contrary to rows refused, "
						+ "cost 55 and interruption 64 "
						+ "cited",
					"degraded_capability":
						"precisely what capability is "
						+ "reduced while on backup as "
						+ "rowed; degraded strictly "
						+ "apart from full primary "
						+ "capability, capacity 56 and "
						+ "granularity 63 cited",
					"restoration_rule":
						"how and when return to "
						+ "primary happens as rowed, "
						+ "its own transition never "
						+ "collapsed into switchover so "
						+ "return is never instant and "
						+ "free contrary to rows, "
						+ "lifecycle 41 and reversibility "
						+ "57 cited",
					"redundancy_recording":
						"activation, switchover, "
						+ "degradation and restoration "
						+ "recorded where rowed, "
						+ "surviving save/load/transform/"
						+ "transfer and destruction as "
						+ "rowed; contested substitutes "
						+ "recorded contested, never "
						+ "presented settled, provenance "
						+ "48 cited",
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
	return {"redundancies": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, pid: String,
		surface: String, primary: String,
		backup: String, kind: String,
		equivalence_required: Array,
		equivalence_met: Array, trigger: String,
		switchover_cost: int,
		primary_capability: int,
		backup_capability: int,
		restoration_cost: int) -> Dictionary:
	if state["redundancies"].has(pid):
		return _refuse("duplicate redundancy id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if primary not in SUBJECTS:
		return _refuse("unrowed primary subject")
	if kind not in KINDS:
		return _refuse("unrowed redundancy kind")
	if kind == "none":
		return define_no_backup(state, pid, surface,
			primary)
	if backup not in SUBJECTS:
		return _refuse("unrowed backup/substitute "
			+ "subject; absence of a backup must "
			+ "be rowed as no-backup, not invented")
	if trigger not in TRIGGERS:
		return _refuse("activation from an unrowed "
			+ "trigger refused")
	if switchover_cost < 0 or restoration_cost < 0:
		return _refuse("switchover or restoration "
			+ "cost invented contrary to rows "
			+ "refused")
	if primary_capability <= 0 \
			or backup_capability < 0 \
			or backup_capability > primary_capability:
		return _refuse("capability invented contrary "
			+ "to rows refused; backup capability "
			+ "never exceeds primary capability")
	state["redundancies"][pid] = {
		"id": pid, "surface": surface,
		"primary": primary, "backup": backup,
		"kind": kind,
		"equivalence_required":
			equivalence_required.duplicate(),
		"equivalence_met": equivalence_met.duplicate(),
		"trigger": trigger,
		"switchover_cost": switchover_cost,
		"primary_capability": primary_capability,
		"backup_capability": backup_capability,
		"restoration_cost": restoration_cost,
		"variant": "primary_active",
		"primary_impassable": false,
		"backup_available": true,
		"contested": false, "contenders": [],
		"cost_paid": 0, "events": ["primary"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "primary_active"}


static func define_no_backup(state: Dictionary,
		pid: String, surface: String,
		primary: String) -> Dictionary:
	if state["redundancies"].has(pid):
		return _refuse("duplicate redundancy id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if primary not in SUBJECTS:
		return _refuse("unrowed primary subject")
	state["redundancies"][pid] = {
		"id": pid, "surface": surface,
		"primary": primary,
		"backup": "absent: no backup rowed",
		"kind": "none",
		"equivalence_required": [],
		"equivalence_met": [],
		"trigger": "absent: no trigger rowed",
		"switchover_cost": 0,
		"primary_capability": 100,
		"backup_capability": 0,
		"restoration_cost": 0,
		"variant": "no_backup",
		"primary_impassable": false,
		"backup_available": false,
		"contested": false, "contenders": [],
		"cost_paid": 0, "events": ["no_backup"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_backup"}


static func _entry(state: Dictionary,
		pid: String) -> Dictionary:
	return state["redundancies"].get(pid, {})


static func _equivalence_ok(e: Dictionary) -> bool:
	for req in e["equivalence_required"]:
		if req not in e["equivalence_met"]:
			return false
	return true


static func activate(state: Dictionary, pid: String,
		trigger: String,
		failover: bool = false) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown redundancy")
	if e["variant"] == "no_backup":
		return _refuse("no backup rowed; no backup, "
			+ "switchover or restoration invented, "
			+ "no-backup distinct "
			+ "backup-unavailable")
	if trigger != e["trigger"]:
		return _refuse("backup activated from an "
			+ "unrowed trigger refused")
	if not bool(e["backup_available"]):
		e["variant"] = "backup_unavailable"
		e["events"].append("backup_unavailable")
		return {"ok": true,
			"outcome": "backup_unavailable"}
	if bool(e["contested"]):
		return _refuse("contested substitute is "
			+ "left contested, never presented "
			+ "as settled")
	if not _equivalence_ok(e) \
			and e["kind"] != "degraded_mode":
		return _refuse("ineligible substitute "
			+ "refused; equivalence requirement "
			+ "not met in full")
	e["cost_paid"] = int(e["cost_paid"]) \
		+ int(e["switchover_cost"])
	if failover:
		e["variant"] = "failed_over"
	elif int(e["backup_capability"]) \
			< int(e["primary_capability"]):
		e["variant"] = "degraded"
	elif e["kind"] == "substitute":
		e["variant"] = "substituted"
	else:
		e["variant"] = "backup_active"
	e["events"].append("switchover:" + e["variant"])
	return {"ok": true, "outcome": e["variant"],
		"capability": e["backup_capability"],
		"cost_paid": e["cost_paid"]}


static func set_primary_impassable(
		state: Dictionary, pid: String,
		impassable: bool) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown redundancy")
	e["primary_impassable"] = impassable
	e["events"].append("primary_impassable:"
		+ str(impassable))
	return {"ok": true,
		"outcome": e["variant"],
		"primary_impassable": impassable}


static func traffic_crosses(state: Dictionary,
		pid: String, via: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown redundancy")
	if via == "primary" \
			and bool(e["primary_impassable"]):
		return _refuse("traffic crossing a tile "
			+ "rowed impassable as if freely "
			+ "passable refused; standby route "
			+ "carries traffic only where rowed")
	if via == "backup" and e["variant"] in \
			["primary_active", "no_backup",
			"backup_unavailable",
			"contested_substitute"]:
		return _refuse("backup route not active; "
			+ "traffic never crosses on a backup "
			+ "that has not switched over")
	if via not in ["primary", "backup"]:
		return _refuse("unrowed traffic route")
	var cap := int(e["primary_capability"]) \
		if via == "primary" \
		else int(e["backup_capability"])
	e["events"].append("traffic:" + via)
	return {"ok": true, "outcome": e["variant"],
		"via": via, "capability": cap}


static func contest(state: Dictionary, pid: String,
		contenders: Array) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown redundancy")
	if e["variant"] == "no_backup":
		return _refuse("no backup rowed; no "
			+ "contested substitute invented")
	if contenders.size() < 2:
		return _refuse("contested substitute needs "
			+ "competing substitutes rowed")
	e["contested"] = true
	e["contenders"] = contenders.duplicate()
	e["variant"] = "contested_substitute"
	e["events"].append("contested")
	return {"ok": true,
		"outcome": "contested_substitute",
		"contenders": e["contenders"].duplicate()}


static func resolve_contest(state: Dictionary,
		pid: String, chosen: String,
		authority: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown redundancy")
	if not bool(e["contested"]):
		return _refuse("substitute is not contested")
	if authority != "rowed_resolution":
		return _refuse("contested substitute left "
			+ "contested, never presented as "
			+ "settled without a rowed resolution")
	if chosen not in e["contenders"]:
		return _refuse("chosen substitute is not a "
			+ "rowed contender")
	e["contested"] = false
	e["backup"] = chosen
	e["variant"] = "primary_active"
	e["events"].append("contest_resolved:" + chosen)
	return {"ok": true, "outcome": "primary_active",
		"backup": chosen}


static func set_backup_available(
		state: Dictionary, pid: String,
		available: bool) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown redundancy")
	if e["variant"] == "no_backup":
		return _refuse("no backup rowed; "
			+ "backup-unavailable never presented "
			+ "for a no-backup row")
	e["backup_available"] = available
	if not available:
		e["variant"] = "backup_unavailable"
		e["events"].append("backup_unavailable")
	return {"ok": true, "outcome": e["variant"]}


static func restore(state: Dictionary, pid: String,
		rule: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown redundancy")
	if e["variant"] in ["primary_active",
			"no_backup", "restored"]:
		return _refuse("nothing on backup to "
			+ "restore; restoration is its own "
			+ "transition, never collapsed into "
			+ "switchover")
	if rule != "rowed_restoration":
		return _refuse("return to primary only "
			+ "under its restoration row; instant "
			+ "free restoration collapsed into "
			+ "switchover refused")
	if bool(e["primary_impassable"]):
		return _refuse("primary still impassable; "
			+ "restoration refused until the "
			+ "primary resumes its role under "
			+ "its row")
	e["cost_paid"] = int(e["cost_paid"]) \
		+ int(e["restoration_cost"])
	e["variant"] = "restored"
	e["events"].append("restore")
	return {"ok": true, "outcome": "restored",
		"capability": e["primary_capability"],
		"cost_paid": e["cost_paid"]}


static func present(state: Dictionary, pid: String,
		as_variant: String) -> Dictionary:
	var e := _entry(state, pid)
	if e.is_empty():
		return _refuse("unknown redundancy")
	if as_variant == "primary_tile_itself" \
			and e["backup"] \
			== "fallback_display_glyph":
		return _refuse("fallback glyph presented "
			+ "as the primary tile itself refused")
	if as_variant != e["variant"]:
		return _refuse("presented as " + as_variant
			+ " but rowed " + e["variant"]
			+ "; degraded never full capability, "
			+ "no-backup never "
			+ "backup-unavailable, contested "
			+ "never settled, restored never "
			+ "primary-active")
	return {"ok": true, "outcome": as_variant}


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("redundancies"):
		return _refuse("forged save: no redundancies")
	for pid in saved["redundancies"]:
		var e: Dictionary = saved["redundancies"][pid]
		if e.get("variant", "") not in VARIANTS:
			return _refuse("forged save: unrowed "
				+ "variant")
		if e["variant"] == "no_backup" and \
				str(e.get("backup", "")) \
				!= "absent: no backup rowed":
			return _refuse("forged save: no-backup "
				+ "carrying a backup, presented "
				+ "backup-unavailable or active")
		if e["variant"] == "degraded" and \
				int(e.get("backup_capability", 0)) \
				>= int(e.get(
					"primary_capability", 0)):
			return _refuse("forged save: degraded "
				+ "presented as full capability")
		if bool(e.get("contested", false)) and \
				e["variant"] != "contested_substitute":
			return _refuse("forged save: contested "
				+ "substitute presented settled as "
				+ e["variant"])
		if int(e.get("switchover_cost", 0)) < 0 \
				or int(e.get(
					"restoration_cost", 0)) < 0:
			return _refuse("forged save: switchover "
				+ "or restoration cost invented "
				+ "contrary to rows")
		if e["variant"] == "backup_active" and \
				not bool(e.get(
					"backup_available", true)):
			return _refuse("forged save: "
				+ "backup-active while backup "
				+ "unavailable")
		if e["variant"] == "restored" and \
				bool(e.get("primary_impassable",
					false)):
			return _refuse("forged save: restored "
				+ "onto an impassable primary")
	return {"ok": true, "outcome": "loaded",
		"state": saved.duplicate(true)}
