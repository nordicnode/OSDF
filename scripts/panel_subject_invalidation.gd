class_name PanelSubjectInvalidation
extends RefCounted

## Prompt 16.6 sole owner: panel subject invalidation while
## open -- the cross-panel table only (close,
## freeze-with-marker or retarget per panel family per
## invalidation class, marker form, action-key fate). Distinct
## file/class from Prompt 16 InspectionModes
## (inspection_modes.gd), Prompt 16.1 ViewModeActions
## (view_mode_actions.gd), Prompt 16.2 nearest-creature
## selection (also inspection_modes.gd), Prompt 16.3
## BuildingContents (building_contents.gd), Prompt 16.4
## ViewCreatureSubviews (view_creature_subviews.gd) and
## Prompt 16.5 ViewUnitDisclosure
## (view_unit_disclosure.gd), whose owners stay untouched and
## are re-validated preserved in the gate; no earlier panel
## invalidation owner existed (look_selection_invalidation.gd
## is a look-selection owner, not this cross-panel table).
## Hosts cited never restated: look panel 15.3, view-creature
## sub-views 16.4, view-unit disclosure 16.5, open-surface
## transitions and hint grammar 8.8, zoom entitlement 17.5,
## reports 13.9, fixture contract 6.14. No rival panel,
## chrome or report register is created. Staged legs run only
## through Prompt 6.14 (knowledge state, negative assertions,
## fixture worlds outside data/save, never listed in Start
## Playing, never writing gamelog, legends or records,
## cleanup per Check, leak is Reject).
## PARTIAL naming the 1 open row
## VRF-16.6-panel-invalidation (owner Prompt 16.6, type
## verify-decision, deadline before Prompts 15.3, 16.4, 16.5,
## 17.5 and 13.9 send in final form): classic behaviour on
## subject death/removal while a panel is open is
## unevidenced, every interim ruling below is candidate,
## project-chosen and non-classic, carried un-baked, and
## while the row is open every panel consumer reports
## PARTIAL naming it, never pass. The 1 pinned classic leg
## is corpse as panel subject (capture 41, see CORPSE_FORM);
## it evidences opening on a corpse, not the open-panel
## transition. Owner not yet wired into any live panel.

const PROMPT_OWNER := "16.6"
const INTERIM_LABEL := "candidate, interim, project-chosen, non-classic"
const VRF_ID := "VRF-16.6-panel-invalidation"
const VRF_IDS: Array[String] = [VRF_ID]
const RULINGS: Array[String] = ["close",
	"freeze_with_marker", "retarget"]
const FAMILIES: Array[String] = [
	"look_panel", "view_creature_g", "view_creature_i",
	"view_creature_p", "view_creature_w", "view_creature_z",
	"view_activity", "view_unit_panel", "building_panel",
	"item_panel",
]
const CLASSES: Array[String] = [
	"subject_dies", "caged_hauled_removed",
	"building_deconstructed_destroyed",
	"item_consumed_destroyed_hauled", "leaves_knowledge",
]
# Reachability, interim: a class reaches a family only when
# it invalidates that family's subject. Contents events that
# leave the subject itself valid (a worn item consumed while
# the creature panel is open, an occupant dying while the
# building panel is open) are contents updates cited to the
# host panels, not subject invalidation, and are marked
# not_reachable here. Every family still prints 1 ruling per
# class: a not_reachable cell carries the defensive ruling
# close, fired only if a misrouted event is delivered, so a
# panel can never present a stale subject as live.
const REACHABLE := {
	"look_panel": ["subject_dies", "caged_hauled_removed",
		"building_deconstructed_destroyed",
		"item_consumed_destroyed_hauled", "leaves_knowledge"],
	"view_creature_g": ["subject_dies",
		"caged_hauled_removed", "leaves_knowledge"],
	"view_creature_i": ["subject_dies",
		"caged_hauled_removed", "leaves_knowledge"],
	"view_creature_p": ["subject_dies",
		"caged_hauled_removed", "leaves_knowledge"],
	"view_creature_w": ["subject_dies",
		"caged_hauled_removed", "leaves_knowledge"],
	"view_creature_z": ["subject_dies",
		"caged_hauled_removed", "leaves_knowledge"],
	"view_activity": ["subject_dies",
		"caged_hauled_removed", "leaves_knowledge"],
	"view_unit_panel": ["subject_dies",
		"caged_hauled_removed", "leaves_knowledge"],
	"building_panel": ["building_deconstructed_destroyed",
		"leaves_knowledge"],
	"item_panel": ["building_deconstructed_destroyed",
		"item_consumed_destroyed_hauled", "leaves_knowledge"],
}
# Interim ruling per reachable cell, project-chosen,
# non-classic: freeze-with-marker on the corpse or last
# known state for death/removal/destruction, close when the
# subject leaves player knowledge (a frozen panel would keep
# certifying a subject the fortress no longer knows), and
# retarget in 0 cells -- silent retargeting is forbidden,
# and no interim cell follows a hauler, a cage or a
# replacement subject.
const TRIGGER_MOMENTS := {
	"subject_dies": "death tick, before any later action key",
	"caged_hauled_removed":
		"tick subject enters cage or leaves its tile",
	"building_deconstructed_destroyed":
		"deconstruction or destruction completion tick",
	"item_consumed_destroyed_hauled":
		"consumption, destruction or haul-away tick",
	"leaves_knowledge":
		"knowledge-loss tick cited 16.5, before redraw",
}
const STATES: Array[String] = ["dead_corpse", "removed",
	"destroyed", "no_longer_known_closed",
	"defensive_closed"]
# Marker forms, interim except the pinned corpse header and
# g footer: dead, removed and destroyed read distinctly, and
# a removed item never borrows corpse wording.
const MARKERS := {
	"dead_corpse": "<name> Corpse",
	"removed": "<name> (removed)",
	"destroyed": "<name> (destroyed)",
	"no_longer_known_closed": "",
	"defensive_closed": "",
}
# Pinned classic leg, capture 41: corpse opened as subject.
# The absent v: Next leg is pinned as absent in that
# capture, reason unevidenced; the interim ruling below
# keeps v unavailable on a corpse and labels that interim.
const CORPSE_FORM := {
	"header_example": "Human Maceman Corpse",
	"g_body": "empty",
	"footer_1": "g:Gen i:Inv p:Prf w:Wnd z:St",
	"footer_2": "ESC: Done f: Follow",
	"v_next_shown": false,
	"v_next_reason": "unevidenced",
	"evidence": "capture 41",
	"transition_evidenced": false,
}
# Field fate per state, interim: identity and last true
# values freeze, fields implying present agency blank or
# mark unavailable, and nothing keeps updating except a
# further invalidation cascade (corpse hauled away becomes
# removed; any frozen subject leaving knowledge closes).
const FIELD_FATE := {
	"dead_corpse": {
		"frozen": ["identity", "name", "wounds_at_death",
			"inventory_last_known", "corpse_tile"],
		"blank_or_unavailable": ["job", "activity",
			"labors", "orders", "profession_actions"],
		"updating": []},
	"removed": {
		"frozen": ["identity", "name", "last_known_state",
			"last_known_tile"],
		"blank_or_unavailable": ["job", "activity",
			"labors", "orders", "current_tile"],
		"updating": []},
	"destroyed": {
		"frozen": ["identity", "name", "last_known_state"],
		"blank_or_unavailable": ["orders", "contents_actions",
			"current_tile"],
		"updating": []},
	"no_longer_known_closed": {
		"frozen": [], "blank_or_unavailable": ["all_fields"],
		"updating": []},
	"defensive_closed": {
		"frozen": [], "blank_or_unavailable": ["all_fields"],
		"updating": []},
}
# Action-key fate per state, interim: Escape always
# reachable, sub-view switching stays live on a frozen
# subject so each frozen form can be read, f Follow stays
# live only for a corpse on its tile (pinned footer), and
# every agency/order key becomes unavailable. Pressing an
# unavailable key refuses with the printed reason, never
# silent success, never an order queued.
const LIVE_KEYS := {
	"dead_corpse": ["ESC", "g", "i", "p", "w", "z", "f"],
	"removed": ["ESC", "g", "i", "p", "w", "z"],
	"destroyed": ["ESC"],
	"no_longer_known_closed": ["ESC"],
	"defensive_closed": ["ESC"],
}
const UNAVAILABLE_KEYS := {
	"dead_corpse": ["v", "Enter", "c", "b", "m", "l", "a",
		"e", "order_keys"],
	"removed": ["v", "f", "Enter", "c", "b", "m", "l", "a",
		"e", "order_keys"],
	"destroyed": ["v", "f", "Enter", "order_keys"],
	"no_longer_known_closed": ["v", "f", "Enter",
		"order_keys"],
	"defensive_closed": ["v", "f", "Enter", "order_keys"],
}
const REFUSAL_REASONS := {
	"dead_corpse": "Subject is dead.",
	"removed": "Subject has been removed.",
	"destroyed": "Subject has been destroyed.",
	"no_longer_known_closed":
		"Subject is no longer known.",
	"defensive_closed": "Subject is no longer valid.",
}
const FIXTURE_LEGS: Array[String] = ["kill", "cage",
	"haul_away", "deconstruct", "consume",
	"leaves_knowledge"]


static func reachable(family: String, cls: String) -> bool:
	return cls in REACHABLE.get(family, [])


static func ruling(family: String, cls: String) -> String:
	if not reachable(family, cls):
		return "close" # defensive, misrouted event only
	if cls == "leaves_knowledge":
		return "close"
	return "freeze_with_marker"


static func state_for(family: String, cls: String) -> String:
	if not reachable(family, cls):
		return "defensive_closed"
	match cls:
		"subject_dies":
			return "dead_corpse"
		"caged_hauled_removed":
			return "removed"
		"building_deconstructed_destroyed":
			return "destroyed" if family != "item_panel" \
				else "removed"
		"item_consumed_destroyed_hauled":
			return "destroyed"
		"leaves_knowledge":
			return "no_longer_known_closed"
	return "defensive_closed"


static func transition(family: String, cls: String,
		subject: String, tick: int) -> Dictionary:
	# Prompt 6.14 assertable surface: the Check asserts this
	# directly instead of inferring from a screenshot. Subject
	# identity never changes across the transition -- no
	# retarget, no following a hauler or cage.
	var state := state_for(family, cls)
	return {
		"panel_family": family, "subject_identity": subject,
		"invalidation_class": cls,
		"reachable": reachable(family, cls),
		"ruling": ruling(family, cls), "state": state,
		"trigger_moment": str(TRIGGER_MOMENTS.get(cls, "")),
		"trigger_tick": tick,
		"marker_shown": str(MARKERS.get(state, "")),
		"field_fate": FIELD_FATE.get(state, {}),
		"live_keys": LIVE_KEYS.get(state, []),
		"unavailable_keys": UNAVAILABLE_KEYS.get(state, []),
		"hints": hints(state), "hints_cited": "8.8",
		"zoom": zoom(state), "zoom_cited": "17.5",
		"report_effect": report_effect(),
		"reports_cited": "13.9",
		"retargeted": false, "follows_hauler_or_cage": false,
		"presents_live_actionable": false,
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14",
		"hosts_cited": ["15.3", "16.4", "16.5"],
	}


static func hints(state: String) -> Array:
	# Recomputed at invalidation citing Prompt 8.8: hints
	# advertise live keys only, so no hint offers an action
	# on a dead or removed subject.
	var out: Array = []
	for key in LIVE_KEYS.get(state, []):
		out.append(str(key) + ": " + _key_label(str(key)))
	return out


static func _key_label(key: String) -> String:
	match key:
		"ESC":
			return "Done"
		"g":
			return "Gen"
		"i":
			return "Inv"
		"p":
			return "Prf"
		"w":
			return "Wnd"
		"z":
			return "St"
		"f":
			return "Follow"
	return key


static func press_key(state: String, key: String) -> Dictionary:
	# Unavailable keys refuse with reason shown; an order is
	# never queued against an invalidated subject.
	if key in LIVE_KEYS.get(state, []):
		return {"key": key, "accepted": true, "reason": "",
			"order_queued": false, "interim": true,
			"verify": [VRF_ID]}
	return {"key": key, "accepted": false,
		"reason": str(REFUSAL_REASONS.get(state,
			"Subject is no longer valid.")),
		"order_queued": false, "interim": true,
		"verify": [VRF_ID]}


static func zoom(state: String) -> Dictionary:
	# Cited Prompt 17.5 entitlement, never restated: zoom to
	# a corpse tile presents a corpse tile, never a live
	# unit; removed, destroyed and unknown subjects offer
	# no zoom target, so zoom cannot follow a hauler.
	if state == "dead_corpse":
		return {"available": true,
			"presents": "corpse tile", "interim": true,
			"verify": [VRF_ID]}
	return {"available": false, "presents": "",
		"reason": str(REFUSAL_REASONS.get(state, "")),
		"interim": true, "verify": [VRF_ID]}


static func report_effect() -> Dictionary:
	# Cited Prompt 13.9, never restated: viewing is
	# observation, never a simulation event. Opening,
	# freezing or closing a panel generates, suppresses and
	# duplicates no report or announcement, and the panel is
	# never the sole record of a death.
	return {"generates_report": false,
		"suppresses_report": false,
		"duplicates_report": false,
		"panel_is_sole_death_record": false,
		"interim": true, "verify": [VRF_ID]}


static func cascade(state: String, cls: String) -> String:
	# A second invalidation of a frozen subject: a corpse
	# hauled away becomes removed (follow and zoom drop), a
	# frozen subject leaving knowledge closes, and a closed
	# panel stays closed.
	if state in ["no_longer_known_closed",
			"defensive_closed"]:
		return state
	if cls == "leaves_knowledge":
		return "no_longer_known_closed"
	if state == "dead_corpse" \
			and cls in ["caged_hauled_removed",
				"item_consumed_destroyed_hauled"]:
		return "removed"
	return state


static func reopen(current_state: String) -> Dictionary:
	# Reopening re-derives the subject from current state; a
	# frozen subject is never resurrected as live, and a
	# removed or unknown subject yields no subject rather
	# than the stale frozen one.
	match current_state:
		"live":
			return {"subject": "live subject",
				"presents_live_actionable": true}
		"dead_corpse":
			return {"subject": "corpse form",
				"presents_live_actionable": false}
		_:
			return {"subject": "no subject",
				"presents_live_actionable": false}


static func fixture_legs() -> Array:
	# Prompt 6.14 fixture legs for the Check, descriptors
	# only: each leg opens a panel on a live subject, then
	# invalidates it, pressing every formerly live key and
	# Escape. Negative assertions name the live-actionable
	# strings that must not appear afterwards.
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"knowledge_state_block": true,
			"negative_assertions": ["live actionable subject",
				"order queued against invalidated subject",
				"hint advertising dead-subject action"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, " \
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var freeze := 0
	var close := 0
	var retarget := 0
	var reach := 0
	for family in FAMILIES:
		for cls in CLASSES:
			if reachable(family, cls):
				reach += 1
			match ruling(family, cls):
				"freeze_with_marker":
					freeze += 1
				"close":
					close += 1
				"retarget":
					retarget += 1
	return {"families": FAMILIES.size(),
		"classes": CLASSES.size(),
		"cells": FAMILIES.size() * CLASSES.size(),
		"reachable_cells": reach,
		"defensive_cells": FAMILIES.size() * CLASSES.size() \
			- reach,
		"freeze_cells": freeze, "close_cells": close,
		"retarget_cells": retarget,
		"states": STATES.size(), "vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	if FAMILIES.size() != 10 or CLASSES.size() != 5:
		errs.append("table shape")
	var c := census()
	if int(c["cells"]) != 50 or int(c["reachable_cells"]) != 31 \
			or int(c["retarget_cells"]) != 0:
		errs.append("census " + str(c))
	for family in FAMILIES:
		for cls in CLASSES:
			if ruling(family, cls) not in RULINGS:
				errs.append("ruling " + family + "/" + cls)
			var t := transition(family, cls, "subject 1", 100)
			if bool(t["retargeted"]) \
					or bool(t["follows_hauler_or_cage"]) \
					or bool(t["presents_live_actionable"]):
				errs.append("stale live " + family + "/" + cls)
			if str(t["trigger_moment"]).is_empty():
				errs.append("trigger " + family + "/" + cls)
			if reachable(family, cls) \
					and cls != "leaves_knowledge" \
					and str(t["marker_shown"]).is_empty():
				errs.append("marker " + family + "/" + cls)
	# Knowledge loss closes every family; death freezes
	# creature families as corpse, never retargets.
	for family in FAMILIES:
		if ruling(family, "leaves_knowledge") != "close":
			errs.append("knowledge close " + family)
	for family in ["view_creature_g", "view_creature_z",
			"view_unit_panel", "look_panel"]:
		if state_for(family, "subject_dies") != "dead_corpse":
			errs.append("corpse state " + family)
	# Pinned corpse leg exact, transition unevidenced.
	if str(CORPSE_FORM["header_example"]) \
			!= "Human Maceman Corpse" \
			or str(CORPSE_FORM["footer_2"]) \
				!= "ESC: Done f: Follow" \
			or bool(CORPSE_FORM["v_next_shown"]) \
			or bool(CORPSE_FORM["transition_evidenced"]):
		errs.append("corpse form pin")
	# Key fate: Escape live everywhere, agency keys refuse
	# with reason and queue nothing, hints live-only.
	for state in STATES:
		if "ESC" not in LIVE_KEYS[state]:
			errs.append("escape " + state)
		for key in UNAVAILABLE_KEYS[state]:
			var p := press_key(state, str(key))
			if bool(p["accepted"]) \
					or bool(p["order_queued"]) \
					or str(p["reason"]).is_empty():
				errs.append("refusal " + state + "/" + str(key))
			for hint in hints(state):
				if str(hint).begins_with(str(key) + ":"):
					errs.append("hint leak " + state)
	if "f" not in LIVE_KEYS["dead_corpse"] \
			or "f" in LIVE_KEYS["removed"]:
		errs.append("follow fate")
	if not bool(zoom("dead_corpse")["available"]) \
			or str(zoom("dead_corpse")["presents"]) \
				!= "corpse tile" \
			or bool(zoom("removed")["available"]):
		errs.append("zoom fate")
	# Reports untouched, cascade and reopen honest.
	var r := report_effect()
	if bool(r["generates_report"]) \
			or bool(r["suppresses_report"]) \
			or bool(r["duplicates_report"]) \
			or bool(r["panel_is_sole_death_record"]):
		errs.append("report effect")
	if cascade("dead_corpse", "caged_hauled_removed") \
			!= "removed" \
			or cascade("removed", "leaves_knowledge") \
				!= "no_longer_known_closed" \
			or cascade("no_longer_known_closed",
				"subject_dies") \
				!= "no_longer_known_closed":
		errs.append("cascade")
	if bool(reopen("removed")["presents_live_actionable"]) \
			or bool(reopen("dead_corpse")[
				"presents_live_actionable"]):
		errs.append("reopen resurrects")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
