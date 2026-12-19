extends RefCounted

## Prompt 1.16 sole owner: core authority record.
## Host Prompt 1.15 cited, restated none. Template owner
## Prompt 70.47 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.47 and
## VERIFY-52.15-1-16-authority. Registers 140.32/444.29
## cited by label only. Office/mandate/burrow/forbidding/
## ownership owners cited, never restated; round 35 cited
## for contested-control resolution, round 47 for mid-act
## revocation recovery. Genuine 0.47.05 init/interface
## text checked 2026-12-19 names authority only in
## forbidding binds (ITEM_FORBID, ORDERS_AUTOFORBID and
## kin) and mandate announcements (NEW_MANDATE,
## MANDATE_ENDS); no general holder/source/scope,
## grant/delegation/revocation, contested-control,
## override/refusal or transfer rule is named, so no
## classic authority rule is claimed; every ruling below
## is interim, project-chosen and non-classic.
## Hazards repaired, labelled interim: foundation
## authority forms are owned once here, never reinvented
## per system; the player-versus-simulation boundary is
## rowed per record, never drawn by accident; grant,
## delegation, revocation, expiry, contest, override,
## refusal and transfer rule identically for identical
## shapes across modes; granted never collapses with
## delegated, revoked with expired, contested with
## overridden, refused with no-authority, or overridden
## with refused; unknown/unmapped holder is never
## presented as authorised.
## No quirk is silently preserved or fixed.

const VERIFY_ROW := "VERIFY-52.15-1-16-authority"
const TEMPLATE_OWNER := "70.47"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items", "records_settings",
	"save_load", "mode_transitions",
	"transformation_transfer"]
const FORMS := ["holder_source_scope",
	"grant_delegation_revocation", "contested_control",
	"override_refusal_handling",
	"transfer_death_appointment_absence",
	"player_simulation_boundary",
	"forbidden_allowed_toggles"]
const VARIANTS := ["granted", "delegated", "revoked",
	"contested", "overridden", "refused", "expired",
	"no_authority"]
const SOURCES := ["player", "office", "ownership",
	"delegation", "simulation"]
const ACTS := ["command", "forbid", "own", "operate",
	"override"]
const TRANSFER_CAUSES := ["death", "appointment",
	"absence"]
const CONTEST_RULES := ["player_wins", "office_wins",
	"first_holder_wins", "simulation_wins"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
	"transform", "transfer", "mode_transfer"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/contested_control":
		"save/load itself contests no control; it persists holder, source, scope and duration verbatim or invalidates them at the printed point, and any contest happened at its own site before saving",
	"mode_transitions/forbidden_allowed_toggles":
		"a mode transition itself toggles no forbidden/allowed state; the rowed toggle carries across or invalidates there, never a fresh toggle by crossing",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var key := "%s/%s" % [surface, form]
				var impossible: bool = IMPOSSIBLE.has(key)
				rows.append({
					"surface": surface,
					"authority_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"authority_site_act_owner": "authority site and act owner named on " + surface + ", or no authority site in words",
					"holder_source": "holder kind and source named, player/office/ownership/delegation/simulation, or no authority holder recorded and no source in words; unknown/unmapped holder explicit, never authorised",
					"scope_duration": "scope and duration named, or no scope or duration in words; scope never widened by delegation, transfer or crossing",
					"grant_delegation_revocation": "grant/delegation/revocation acts and actors named, or no grant/delegation/revocation act in words; granted distinct from delegated, revoked distinct from expired, delegation always carries a revocation or expiry row",
					"contested_control": "contested-control resolution named citing round 35, or no contested-control resolution in words; contested distinct from overridden",
					"override_refusal": "override and refusal handling and reporters named, or no refusal/override handling in words; refused distinct from no-authority, overridden distinct from refused",
					"transfer": "transfer on death/appointment/absence and observers named citing round 47 for mid-act revocation recovery, or no transfer on death/appointment/absence in words",
					"player_simulation_boundary": "player-versus-simulation boundary named per mode, where player authority ends and simulation authority begins, never drawn by accident",
					"forbidden_allowed": "forbidden/allowed toggles as authority acts named with actor, or no toggle in words; a forbidden act is refused, never no-authority",
					"decider_audit": "who decides authority state, when relative to the act it gates, and what record survives for later inspection, named per row",
					"crossing_persistence": "holder, scope and duration after save/load/retire/transform/transfer/mode-transfer stated per row, or the recomputation/invalidation point printed",
					"distinction": "granted/delegated, revoked/expired, contested/overridden, refused/no-authority and overridden/refused never merge without a row",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _records := {} # record_id -> authority record
var _unknown := {} # holder_id -> true, never authorised
var _events: Array = [] # rowed change events


func register_unknown(holder_id: String) -> Dictionary:
	if holder_id == "" or _unknown.has(holder_id):
		return {"ok": false,
			"reason": "duplicate or blank holder id"}
	_unknown[holder_id] = true
	return {"ok": true, "holder_id": holder_id,
		"state": "unknown"}


# Grant authority: holder, source, scope, duration,
# contest rule, observers and crossing points all
# rowed in words; an act claim with no holder/source/
# scope row is refused.
func grant(record_id: String, surface: String,
		site: String, act: String, holder: String,
		source: String, scope: Array, duration: int,
		actor: String, contest_rule: String,
		observers: Array, persists_across: Array,
		can_delegate: bool = false) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if record_id == "" or _records.has(record_id):
		return {"ok": false,
			"reason": "duplicate or blank record id"}
	if site == "" or holder == "" or actor == "":
		return {"ok": false, "reason":
			"site, holder and granting actor required"}
	if _unknown.has(holder):
		return {"ok": false, "reason":
			"unknown holder never authorised"}
	if not ACTS.has(act):
		return {"ok": false, "reason": "unrowed act"}
	if not SOURCES.has(source):
		return {"ok": false, "reason":
			"source player/office/ownership/delegation/simulation required"}
	if scope.is_empty():
		return {"ok": false, "reason": "scope required"}
	if duration == 0:
		return {"ok": false, "reason":
			"duration required, -1 permanent in words"}
	if not CONTEST_RULES.has(contest_rule):
		return {"ok": false, "reason":
			"contested-control resolution rule required"}
	if observers.is_empty():
		return {"ok": false,
			"reason": "change-event observers required"}
	for point in persists_across:
		if not PERSISTENCE_POINTS.has(String(point)):
			return {"ok": false,
				"reason": "unrowed persistence point"}
	_records[record_id] = {
		"record_id": record_id, "surface": surface,
		"site": site, "act": act, "holder": holder,
		"source": source, "scope": scope.duplicate(),
		"duration": duration, "granted_at": 0,
		"expires_at": -1 if duration < 0 else duration,
		"state": "granted", "delegator": "",
		"parent": "", "can_delegate": can_delegate,
		"contest_rule": contest_rule,
		"observers": observers.duplicate(),
		"persists_across": persists_across.duplicate(),
		"forbidden": false, "revoked_by": "",
		"revoke_reason": "", "overridden_by": "",
		"boundary": "player" if source == "player"
			else "simulation",
	}
	_events.append({"event": "granted",
		"record_id": record_id, "actor": actor,
		"holder": holder, "observers": observers.duplicate()})
	return {"ok": true, "record_id": record_id,
		"state": "granted"}


# Delegate from a granted/delegated record that rows
# delegation: scope only narrows, duration only
# shortens, state delegated never presented as granted.
func delegate(parent_id: String, record_id: String,
		holder: String, scope: Array, duration: int,
		actor: String) -> Dictionary:
	var parent: Dictionary = _records.get(parent_id, {})
	if parent.is_empty():
		return {"ok": false, "reason": "unrowed parent"}
	if not ["granted", "delegated"].has(
			String(parent["state"])):
		return {"ok": false, "reason":
			"only granted/delegated authority delegates"}
	if not bool(parent["can_delegate"]):
		return {"ok": false, "reason":
			"delegation not rowed on parent"}
	if record_id == "" or _records.has(record_id) \
			or holder == "" or actor == "":
		return {"ok": false,
			"reason": "record, holder and actor required"}
	if _unknown.has(holder):
		return {"ok": false, "reason":
			"unknown holder never authorised"}
	if scope.is_empty():
		return {"ok": false, "reason": "scope required"}
	for item in scope:
		if not parent["scope"].has(item):
			return {"ok": false, "reason":
				"delegation scope never widens"}
	if duration == 0:
		return {"ok": false, "reason":
			"delegation carries revocation or expiry row"}
	if int(parent["duration"]) > 0 and (duration < 0
			or duration > int(parent["duration"])):
		return {"ok": false, "reason":
			"delegation duration never extends parent"}
	var rec: Dictionary = parent.duplicate(true)
	rec["record_id"] = record_id
	rec["holder"] = holder
	rec["source"] = "delegation"
	rec["scope"] = scope.duplicate()
	rec["duration"] = duration
	rec["expires_at"] = -1 if duration < 0 else duration
	rec["state"] = "delegated"
	rec["delegator"] = String(parent["holder"])
	rec["parent"] = parent_id
	rec["forbidden"] = false
	_records[record_id] = rec
	_events.append({"event": "delegated",
		"record_id": record_id, "parent": parent_id,
		"actor": actor, "holder": holder,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "record_id": record_id,
		"state": "delegated"}


# Attempt the rowed act. Outcomes stay distinct:
# allowed, refused (forbidden toggle, revoked, expired),
# overridden, no_authority (wrong holder/act/scope),
# unknown (unmapped holder, never authorised).
func attempt(record_id: String, holder: String,
		act: String, scope_item: String) -> Dictionary:
	if _unknown.has(holder):
		return {"ok": true, "allowed": false,
			"state": "unknown"}
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty():
		return {"ok": true, "allowed": false,
			"state": "no_authority"}
	if String(rec["holder"]) != holder \
			or String(rec["act"]) != act \
			or not rec["scope"].has(scope_item):
		return {"ok": true, "allowed": false,
			"state": "no_authority"}
	match String(rec["state"]):
		"granted", "delegated":
			if bool(rec["forbidden"]):
				return {"ok": true, "allowed": false,
					"state": "refused",
					"reason": "forbidden toggle"}
			return {"ok": true, "allowed": true,
				"state": String(rec["state"])}
		"overridden":
			return {"ok": true, "allowed": false,
				"state": "overridden"}
		"contested":
			return {"ok": true, "allowed": false,
				"state": "contested"}
		_:
			return {"ok": true, "allowed": false,
				"state": "refused",
				"reason": String(rec["state"])}


# Forbidden/allowed toggle as an authority act: only
# the holder or the player toggles, actor named.
func set_forbidden(record_id: String, actor: String,
		forbidden: bool) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty():
		return {"ok": false, "reason": "unrowed record"}
	if actor != String(rec["holder"]) and actor != "player":
		return {"ok": false, "reason":
			"toggle is an authority act, actor must hold it"}
	rec["forbidden"] = forbidden
	_events.append({"event": "forbidden" if forbidden
		else "allowed", "record_id": record_id,
		"actor": actor,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "forbidden": forbidden}


# Revoke: actor and reason named, distinct from expiry.
# A revoked delegation stops acting as rowed (round 47
# cited for mid-act recovery, not restated).
func revoke(record_id: String, actor: String,
		reason: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "" or reason == "":
		return {"ok": false,
			"reason": "record, actor and reason required"}
	if not ["granted", "delegated", "contested"].has(
			String(rec["state"])):
		return {"ok": false, "reason":
			"only live authority is revoked"}
	rec["state"] = "revoked"
	rec["revoked_by"] = actor
	rec["revoke_reason"] = reason
	_events.append({"event": "revoked",
		"record_id": record_id, "actor": actor,
		"reason": reason,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "revoked"}


# Advance time: live records past expiry expire,
# distinct from revoked; permanent records never expire.
func tick(now: int) -> Dictionary:
	var expired: Array = []
	for record_id in _records:
		var rec: Dictionary = _records[record_id]
		if ["granted", "delegated"].has(String(rec["state"])) \
				and int(rec["expires_at"]) >= 0 \
				and now >= int(rec["expires_at"]):
			rec["state"] = "expired"
			expired.append(record_id)
			_events.append({"event": "expired",
				"record_id": record_id, "actor": "simulation",
				"observers": rec["observers"].duplicate()})
	return {"ok": true, "expired": expired}


# Contest control under the rowed rule (round 35
# cited): challenger source wins only as rowed; loser
# is refused, winner overriding leaves the former
# holder overridden, never refused or revoked.
func contest(record_id: String, challenger: String,
		challenger_source: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or challenger == "" \
			or not SOURCES.has(challenger_source):
		return {"ok": false,
			"reason": "record, challenger and source required"}
	if _unknown.has(challenger):
		return {"ok": false, "reason":
			"unknown holder never authorised"}
	if not ["granted", "delegated"].has(String(rec["state"])):
		return {"ok": false, "reason":
			"only live authority is contested"}
	rec["state"] = "contested"
	var rule := String(rec["contest_rule"])
	var challenger_wins := false
	match rule:
		"player_wins":
			challenger_wins = challenger_source == "player" \
				and String(rec["source"]) != "player"
		"office_wins":
			challenger_wins = challenger_source == "office" \
				and String(rec["source"]) != "office"
		"simulation_wins":
			challenger_wins = challenger_source == "simulation" \
				and String(rec["source"]) != "simulation"
		"first_holder_wins":
			challenger_wins = false
	if challenger_wins:
		var former := String(rec["holder"])
		rec["holder"] = challenger
		rec["source"] = challenger_source
		rec["state"] = "granted"
		rec["overridden_by"] = challenger
		_events.append({"event": "overridden",
			"record_id": record_id, "actor": challenger,
			"former_holder": former, "rule": rule,
			"observers": rec["observers"].duplicate()})
		return {"ok": true, "state": "overridden",
			"holder": challenger, "former_holder": former}
	rec["state"] = "granted" if String(rec["delegator"]) == "" \
		else "delegated"
	_events.append({"event": "refused",
		"record_id": record_id, "actor": challenger,
		"rule": rule,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "refused",
		"holder": String(rec["holder"])}


# Direct override by a named higher source: former
# holder overridden, distinct from refused/revoked.
func override(record_id: String, actor: String,
		source: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or actor == "" \
			or not SOURCES.has(source):
		return {"ok": false,
			"reason": "record, actor and source required"}
	if not ["granted", "delegated"].has(String(rec["state"])):
		return {"ok": false, "reason":
			"only live authority is overridden"}
	rec["state"] = "overridden"
	rec["overridden_by"] = actor
	_events.append({"event": "overridden",
		"record_id": record_id, "actor": actor,
		"source": source,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "state": "overridden"}


# Transfer on death/appointment/absence only: scope
# and duration preserved, observers named, unknown
# successor never authorised.
func transfer(record_id: String, new_holder: String,
		cause: String, actor: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() or new_holder == "" or actor == "":
		return {"ok": false,
			"reason": "record, successor and actor required"}
	if not TRANSFER_CAUSES.has(cause):
		return {"ok": false, "reason":
			"transfer cause death/appointment/absence required"}
	if _unknown.has(new_holder):
		return {"ok": false, "reason":
			"unknown holder never authorised"}
	if not ["granted", "delegated"].has(String(rec["state"])):
		return {"ok": false, "reason":
			"only live authority transfers"}
	var former := String(rec["holder"])
	rec["holder"] = new_holder
	_events.append({"event": "transferred",
		"record_id": record_id, "actor": actor,
		"cause": cause, "former_holder": former,
		"holder": new_holder,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "holder": new_holder,
		"state": String(rec["state"]),
		"scope": rec["scope"].duplicate(),
		"duration": int(rec["duration"])}


func state_of(record_id: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty():
		return {"ok": true, "state": "no_authority"}
	return {"ok": true, "state": String(rec["state"]),
		"holder": String(rec["holder"]),
		"source": String(rec["source"]),
		"boundary": String(rec["boundary"]),
		"forbidden": bool(rec["forbidden"])}


func events() -> Array:
	return _events.duplicate(true)


# Crossing a persistence point: rowed points keep
# holder/scope/duration verbatim; unrowed points
# invalidate explicitly and print the point, never
# silently re-grant.
func cross_point(record_id: String,
		point: String) -> Dictionary:
	var rec: Dictionary = _records.get(record_id, {})
	if rec.is_empty() \
			or not PERSISTENCE_POINTS.has(point):
		return {"ok": false,
			"reason": "unrowed record or persistence point"}
	if rec["persists_across"].has(point):
		return {"ok": true, "persisted": true,
			"state": String(rec["state"]),
			"holder": String(rec["holder"])}
	rec["state"] = "no_authority"
	rec["holder"] = ""
	_events.append({"event": "invalidated",
		"record_id": record_id, "actor": "simulation",
		"point": point,
		"observers": rec["observers"].duplicate()})
	return {"ok": true, "persisted": false,
		"invalidation_point": point,
		"state": "no_authority"}


func serialize() -> Dictionary:
	return {
		"records": _records.duplicate(true),
		"unknown": _unknown.duplicate(true),
		"events": _events.duplicate(true),
		"verify_row": VERIFY_ROW,
		"label": LABEL,
	}


# Load verbatim; forged records refused: delegated
# without delegator/parent, granted carrying a
# delegator, revoked without actor/reason, expired
# without expiry, unknown holder authorised, empty
# scope, unrowed source/act/rule, truncated sets.
func deserialize(data: Dictionary) -> Dictionary:
	for field in ["records", "unknown", "events"]:
		if not data.has(field):
			return {"ok": false,
				"reason": "truncated authority record"}
	var records: Dictionary = data["records"]
	var unknown: Dictionary = data["unknown"]
	for record_id in records:
		var rec: Dictionary = records[record_id]
		if not SURFACES.has(String(rec.get("surface", ""))) \
				or not ACTS.has(String(rec.get("act", ""))) \
				or not SOURCES.has(String(rec.get("source", ""))) \
				or not CONTEST_RULES.has(
					String(rec.get("contest_rule", ""))):
			return {"ok": false,
				"reason": "unrowed authority field on load"}
		if Array(rec.get("scope", [])).is_empty():
			return {"ok": false,
				"reason": "scope dropped on load"}
		if unknown.has(String(rec.get("holder", ""))):
			return {"ok": false, "reason":
				"unknown holder authorised on load"}
		var state := String(rec.get("state", ""))
		if not VARIANTS.has(state) \
				and state != "no_authority":
			return {"ok": false,
				"reason": "unrowed authority state on load"}
		if state == "delegated" and (
				String(rec.get("delegator", "")) == ""
				or String(rec.get("parent", "")) == ""
				or not records.has(String(rec["parent"]))):
			return {"ok": false, "reason":
				"delegated without delegator/parent on load"}
		if state == "granted" \
				and String(rec.get("delegator", "")) != "":
			return {"ok": false, "reason":
				"delegated presented as granted on load"}
		if state == "revoked" and (
				String(rec.get("revoked_by", "")) == ""
				or String(rec.get("revoke_reason", "")) == ""):
			return {"ok": false, "reason":
				"revoked without actor/reason on load"}
		if state == "expired" \
				and int(rec.get("expires_at", -1)) < 0:
			return {"ok": false,
				"reason": "expired without expiry on load"}
		if state == "overridden" \
				and String(rec.get("overridden_by", "")) == "":
			return {"ok": false, "reason":
				"overridden without actor on load"}
	_records = records.duplicate(true)
	_unknown = unknown.duplicate(true)
	_events = Array(data["events"]).duplicate(true)
	return {"ok": true}
