class_name StaleRowActions
extends RefCounted
## Prompt 18.6 sole owner: stale-row actions in unit/job lists.
## Exact evidence refs 53-unit-list + 26-job-list viewed: footer
## verbs pinned (17.1), no stale-feedback form captured in genuine
## 0.47.05, so every feedback form below is interim candidate
## project-chosen non-classic behind VRF-18.6-stale-row-actions.
## Cites 8.8 selector fate, 12.23 reasons, 17.5 entitlement,
## 16.6 freeze-with-marker; creates no rival register.
const VRF := "VRF-18.6-stale-row-actions"
const LISTS := ["units", "jobs", "missing"]
const ACTIONS := {"units": ["zoom", "view", "order"],
	"jobs": ["zoom", "cancel", "suspend", "repeat", "remove_worker"],
	"missing": ["zoom", "view", "order"]}
const CLASSES := ["died", "completed", "cancelled_elsewhere",
	"left_entitlement", "removed", "resolved_found_dead",
	"resolved_returned", "resolved_gone"]
# Interim ruling: action binds to rendered subject identity,
# revalidated at keypress; never to row-position inheritor.
# Refresh between render and keypress: refuse + re-render,
# selector keeps place (8.8), exit always reachable.
const ATOMICITY := "bind rendered identity; revalidate at keypress; refuse and re-render on mismatch; never act on inheritor"

static func feedback(list_id: String, action: String,
		cls: String, entitled: bool = true) -> String:
	# Knowledge limits: unentitled fate/location/cause never named.
	if not entitled:
		return "That entry is no longer available."
	match cls:
		"died": return "That unit is deceased."
		"completed": return "That job is already completed."
		"cancelled_elsewhere": return "That job was already cancelled."
		"left_entitlement": return "That entry is no longer listed."
		"removed": return "That entry no longer exists."
		"resolved_found_dead": return "That unit was found deceased."
		"resolved_returned": return "That unit has returned."
		"resolved_gone": return "That unit is confirmed gone."
	return "That entry is no longer available."

static func table() -> Array:
	var rows: Array = []
	for list_id in LISTS:
		for action in ACTIONS[list_id]:
			for cls in CLASSES:
				rows.append({"list": list_id, "action": action,
					"class": cls, "outcome": "refuse_refresh",
					"feedback": feedback(list_id, action, cls),
					"feedback_unentitled": feedback(list_id, action, cls, false),
					"selector": "keeps place, clamped (8.8)",
					"exit_reachable": true, "silent": false,
					"claims_success": false})
	return rows

## Resolve one keypress. rendered_id is identity shown; current is
## current subject state ({} if removed); entitled = player may
## know fate (17.5/16.5). Zoom-to-dead: refuse, never corpse tile
## as live, never frozen panel invented (16.6 cited, interim).
static func resolve(list_id: String, action: String,
		rendered_id: int, current: Dictionary,
		entitled: bool = true) -> Dictionary:
	if current.is_empty() or int(current.get("id", -1)) != rendered_id:
		return {"outcome": "refuse_refresh", "class": "removed",
			"feedback": feedback(list_id, action, "removed", entitled),
			"acted_id": 0, "zoom": {}, "selector": "keeps place, clamped (8.8)"}
	var cls := ""
	if bool(current.get("done", false)): cls = "completed"
	elif bool(current.get("cancelled", false)): cls = "cancelled_elsewhere"
	elif bool(current.get("deceased", false)) or not bool(current.get("alive", true)):
		cls = "resolved_found_dead" if list_id == "missing" else "died"
	elif bool(current.get("returned", false)): cls = "resolved_returned"
	elif bool(current.get("confirmed_gone", false)): cls = "resolved_gone"
	elif not bool(current.get("entitled", true)): cls = "left_entitlement"
	if cls != "":
		return {"outcome": "refuse_refresh", "class": cls,
			"feedback": feedback(list_id, action, cls, entitled),
			"acted_id": 0, "zoom": {},
			"selector": "keeps place, clamped (8.8)"}
	return {"outcome": "act", "class": "", "feedback": "",
		"acted_id": rendered_id,
		"zoom": {"x": int(current.get("x", 0)), "y": int(current.get("y", 0)),
			"z": int(current.get("z", 0))} if action == "zoom" else {},
		"selector": "unchanged"}

## Double-cancel idempotence: second cancel (completed/cancelled/
## removed) changes no counts, frees nothing, emits no second
## 12.23 reason; feedback names resolved state, identically.
static func cancel_outcome(job: Dictionary) -> Dictionary:
	if job.is_empty():
		return {"cancel": false, "feedback": feedback("jobs", "cancel", "removed"),
			"free_materials": false, "emit_reason": false}
	if bool(job.get("done", false)):
		return {"cancel": false, "feedback": feedback("jobs", "cancel", "completed"),
			"free_materials": false, "emit_reason": false}
	if bool(job.get("cancelled", false)):
		return {"cancel": false, "feedback": feedback("jobs", "cancel", "cancelled_elsewhere"),
			"free_materials": false, "emit_reason": false}
	return {"cancel": true, "feedback": "", "free_materials": true,
		"emit_reason": true}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	var rows := table()
	var expect := 0
	for list_id in LISTS: expect += ACTIONS[list_id].size() * CLASSES.size()
	if rows.size() != expect: errs.append("table size")
	for r in rows:
		if bool(r["silent"]) or bool(r["claims_success"]):
			errs.append("silent/success cell")
		if str(r["feedback_unentitled"]) != "That entry is no longer available.":
			errs.append("knowledge leak form")
	return errs
