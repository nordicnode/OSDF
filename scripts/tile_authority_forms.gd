extends RefCounted
## Prompt 2.24: tile authority forms. Sole owner of
## who may designate, forbid or claim tiles, and
## contested designation control. Host Prompt 2.23
## cited, restated none. Template Prompt 70.47 cited,
## never redefined; registers 140.32/444.29 by label
## only. All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-52.16-2-24-authority. Genuine
## 0.47.05 init/interface names only designate, forbid
## and claim binds and autoforbid/refuse orders; no
## authority holder, grant, delegation, revocation,
## contested-control, override, refusal or transfer
## rule is claimed.

const VERIFY_ID := "VERIFY-52.16-2-24-authority"
const SURFACES := ["tile_types_shapes",
	"floors_walls_ramps_stairs", "constructions",
	"designation_digging"]
const FORMS := ["holder_source_scope",
	"grant_delegation_revocation", "contested_control",
	"override_refusal_handling",
	"transfer_death_appointment_absence",
	"player_simulation_boundary",
	"forbidden_allowed_toggles"]
const VARIANTS := ["granted", "delegated", "revoked",
	"contested", "overridden", "refused", "expired",
	"no_authority"]
const HOLDERS := ["player", "office", "citizen",
	"simulation", "unknown"]
const SOURCES := ["player", "office", "ownership",
	"delegation", "simulation", "none"]
const ACTS := ["designate_dig", "designate_build",
	"designate_stockpile", "forbid_tile",
	"forbid_contents", "claim_tile",
	"remove_designation", "unforbid"]
const SCOPES := ["tile", "contents",
	"tile_and_contents", "area"]
const RANK := {"player": 3, "office": 2,
	"simulation": 1, "citizen": 0, "unknown": -1}
const REQUIRED_FIELDS := ["id", "surface", "form",
	"variant", "impossible", "reason", "holder_kinds",
	"source", "scope", "duration", "grant_act",
	"delegation_act", "revocation_act",
	"contested_resolution", "override_handling",
	"refusal_handling", "transfer_rule",
	"player_simulation_boundary", "forbid_toggle",
	"decided_by", "decided_when", "audit_record",
	"persistence", "unknown_representation",
	"feedback_surface", "verify_id", "interim_label"]


static func _impossible(surface: String, form: String,
		variant: String) -> String:
	if surface == "tile_types_shapes" \
			and form == "forbidden_allowed_toggles" \
			and variant in ["granted", "delegated"]:
		return "a shape alone holds no forbid toggle; " \
			+ "forbid lives on tile or contents"
	if surface == "tile_types_shapes" \
			and form == "contested_control" \
			and variant == "contested":
		return "shape alone contests nothing; contest " \
			+ "needs competing designation acts"
	if form == "player_simulation_boundary" \
			and variant in ["delegated", "expired"]:
		return "the player-versus-simulation boundary " \
			+ "is not delegated and does not expire"
	if form == "transfer_death_appointment_absence" \
			and variant == "no_authority":
		return "no authority held, so nothing transfers"
	return ""


static func census() -> Dictionary:
	var rows: Array = []
	var impossible := 0
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var reason := _impossible(surface, form,
					variant)
				if reason != "":
					impossible += 1
				rows.append({
					"id": surface + "/" + form + "/"
						+ variant,
					"surface": surface, "form": form,
					"variant": variant,
					"impossible": reason != "",
					"reason": reason,
					"holder_kinds": "player/office/"
						+ "citizen/simulation/unknown",
					"source": "player/office/ownership/"
						+ "delegation/simulation/none",
					"scope": "tile/contents/"
						+ "tile_and_contents/area",
					"duration": "player indefinite; "
						+ "office tenure; delegation "
						+ "rowed ticks; simulation "
						+ "until player override",
					"grant_act": "grant by player only, "
						+ "named actor and tick",
					"delegation_act": "player delegates "
						+ "to office, scope never beyond "
						+ "grantor scope",
					"revocation_act": "player revokes; "
						+ "placed designations stand, "
						+ "new acts refused",
					"contested_resolution": "one active "
						+ "designation per tile; higher "
						+ "rank overrides, equal rank "
						+ "earlier grant stands, loser "
						+ "revoked never expired",
					"override_handling": "player "
						+ "overrides office/simulation; "
						+ "citizen override refused and "
						+ "reported, never silent",
					"refusal_handling": "citizen may "
						+ "refuse execution, reported; "
						+ "designation stands",
					"transfer_rule": "office delegation "
						+ "transfers to successor on "
						+ "death/appointment, scope and "
						+ "duration preserved; player "
						+ "never transfers; citizen "
						+ "holds nothing to transfer",
					"player_simulation_boundary":
						"simulation autoforbid binds "
						+ "citizens and office, never "
						+ "player; player unforbid lifts",
					"forbid_toggle": "forbid is an "
						+ "authority act binding citizens "
						+ "and office, never its grantor",
					"decided_by": "authority owner at "
						+ "act time, before the act",
					"decided_when": "before the gated act",
					"audit_record": "actor/holder/source/"
						+ "scope/tick/outcome/reporter/"
						+ "observers retained",
					"persistence": "holder/scope/duration/"
						+ "state verbatim across save/"
						+ "load/retire/transform/transfer/"
						+ "mode-transfer",
					"unknown_representation": "unknown "
						+ "holder is no authority, "
						+ "never authorised",
					"feedback_surface": "holder/source/"
						+ "scope/state shown where rowed; "
						+ "interim never classic",
					"verify_id": VERIFY_ID,
					"interim_label": "interim "
						+ "project-chosen non-classic",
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
		"impossible": c["impossible"], "errors": errors}


# Registry state: {grants: {holder_id: grant},
# tiles: {tile_id: {designation, forbid, audit: []}},
# seq: int}. Grant: {holder, kind, source, scope,
# acts, state, expires_tick, grantor}.
static func new_state() -> Dictionary:
	return {"grants": {}, "tiles": {}, "seq": 0}


static func _audit(state: Dictionary, tile: String,
		entry: Dictionary) -> void:
	if not state["tiles"].has(tile):
		state["tiles"][tile] = {"designation": {},
			"forbid": {}, "audit": []}
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["tiles"][tile]["audit"].append(entry)


static func grant(state: Dictionary, grantor: String,
		holder_id: String, kind: String,
		source: String, scope: String, acts: Array,
		duration: int, tick: int) -> Dictionary:
	# Only the player grants; delegation is a grant
	# with source delegation to an office holder.
	if grantor != "player":
		return {"ok": false,
			"reason": "only player grants"}
	if not HOLDERS.has(kind) or kind == "unknown" \
			or kind == "citizen":
		return {"ok": false,
			"reason": "holder kind holds no authority"}
	if not SOURCES.has(source) or source == "none":
		return {"ok": false, "reason": "unrowed source"}
	if not SCOPES.has(scope):
		return {"ok": false, "reason": "unrowed scope"}
	for act in acts:
		if not ACTS.has(act):
			return {"ok": false,
				"reason": "unrowed act " + str(act)}
	if duration < -1 or duration == 0:
		return {"ok": false,
			"reason": "duration rowed positive or -1"}
	var g := {"holder": holder_id, "kind": kind,
		"source": source, "scope": scope, "acts": acts,
		"state": "delegated" if source == "delegation"
			else "granted",
		"expires_tick": -1 if duration < 0
			else tick + duration,
		"grantor": grantor}
	state["grants"][holder_id] = g
	return {"ok": true, "grant": g}


static func _live(state: Dictionary, holder_id: String,
		tick: int) -> Dictionary:
	# Player authority is inherent, never granted,
	# delegated, revoked or expired.
	if holder_id == "player":
		return {"ok": true, "kind": "player",
			"source": "player", "scope": "area",
			"acts": ACTS, "state": "granted"}
	if not state["grants"].has(holder_id):
		return {"ok": false, "state": "no_authority",
			"reason": "no holder rowed"}
	var g: Dictionary = state["grants"][holder_id]
	if g["state"] in ["revoked", "expired"]:
		return {"ok": false, "state": g["state"],
			"reason": "authority " + g["state"]}
	if int(g["expires_tick"]) >= 0 \
			and tick >= int(g["expires_tick"]):
		g["state"] = "expired"
		return {"ok": false, "state": "expired",
			"reason": "delegation expired"}
	return {"ok": true, "kind": g["kind"],
		"source": g["source"], "scope": g["scope"],
		"acts": g["acts"], "state": g["state"]}


static func attempt(state: Dictionary, actor: String,
		act: String, tile: String,
		tick: int) -> Dictionary:
	# One authority act over one tile. Designation
	# acts contest the tile's single active slot.
	if not ACTS.has(act):
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed act"}
	var live := _live(state, actor, tick)
	if not live["ok"]:
		_audit(state, tile, {"actor": actor, "act": act,
			"outcome": "refused", "tick": tick,
			"reporter": "authority_owner",
			"observers": ["player"]})
		return {"ok": false, "outcome": "refused",
			"state": live["state"],
			"reason": live["reason"]}
	if not live["acts"].has(act):
		_audit(state, tile, {"actor": actor, "act": act,
			"outcome": "refused", "tick": tick,
			"reporter": "authority_owner",
			"observers": ["player"]})
		return {"ok": false, "outcome": "refused",
			"reason": "act outside granted scope"}
	if act in ["forbid_tile", "forbid_contents"]:
		_audit(state, tile, {"actor": actor, "act": act,
			"outcome": "forbidden", "tick": tick,
			"reporter": "authority_owner",
			"observers": ["citizens", "office"]})
		state["tiles"][tile]["forbid"] = {
			"by": actor, "kind": live["kind"],
			"scope": "tile" if act == "forbid_tile"
				else "contents",
			"binds": ["citizen", "office"]}
		return {"ok": true, "outcome": "forbidden",
			"binds": ["citizen", "office"]}
	if act == "unforbid":
		var f: Dictionary = state["tiles"].get(tile,
			{}).get("forbid", {})
		if f.is_empty():
			return {"ok": false, "outcome": "refused",
				"reason": "nothing forbidden"}
		# Only player, or the forbidding holder,
		# lifts a forbid; citizens never do.
		if actor != "player" and actor != f["by"]:
			return {"ok": false, "outcome": "refused",
				"reason": "forbid binds this actor"}
		state["tiles"][tile]["forbid"] = {}
		_audit(state, tile, {"actor": actor, "act": act,
			"outcome": "allowed", "tick": tick,
			"reporter": "authority_owner",
			"observers": ["citizens", "office"]})
		return {"ok": true, "outcome": "allowed"}
	if act == "remove_designation":
		var d: Dictionary = state["tiles"].get(tile,
			{}).get("designation", {})
		if d.is_empty():
			return {"ok": false, "outcome": "refused",
				"reason": "no designation"}
		if actor != "player" and actor != d["by"]:
			return {"ok": false, "outcome": "refused",
				"reason": "designation held by another"}
		state["tiles"][tile]["designation"] = {}
		_audit(state, tile, {"actor": actor, "act": act,
			"outcome": "revoked", "tick": tick,
			"reporter": "authority_owner",
			"observers": ["player", "office"]})
		return {"ok": true, "outcome": "revoked"}
	# Designation / claim acts contest one slot.
	if not state["tiles"].has(tile):
		state["tiles"][tile] = {"designation": {},
			"forbid": {}, "audit": []}
	var cur: Dictionary = state["tiles"][tile][
		"designation"]
	if cur.is_empty():
		state["tiles"][tile]["designation"] = {
			"act": act, "by": actor,
			"kind": live["kind"], "tick": tick}
		_audit(state, tile, {"actor": actor, "act": act,
			"outcome": "granted", "tick": tick,
			"reporter": "authority_owner",
			"observers": ["player", "office"]})
		return {"ok": true, "outcome": "granted"}
	if int(RANK[live["kind"]]) > int(RANK[cur["kind"]]):
		var loser := str(cur["act"])
		state["tiles"][tile]["designation"] = {
			"act": act, "by": actor,
			"kind": live["kind"], "tick": tick}
		_audit(state, tile, {"actor": actor, "act": act,
			"outcome": "overridden", "tick": tick,
			"loser": loser, "loser_state": "revoked",
			"reporter": "authority_owner",
			"observers": ["player", "office",
				"citizens"]})
		return {"ok": true, "outcome": "overridden",
			"loser": loser, "loser_state": "revoked"}
	_audit(state, tile, {"actor": actor, "act": act,
		"outcome": "contested", "tick": tick,
		"standing": cur["act"],
		"reporter": "authority_owner",
		"observers": ["player", "office"]})
	return {"ok": false, "outcome": "contested",
		"standing": cur["act"],
		"reason": "earlier or higher grant stands"}


static func citizen_refuse(state: Dictionary,
		citizen: String, tile: String,
		tick: int) -> Dictionary:
	# A citizen may refuse execution, reported; the
	# designation stands and is never overridden.
	var d: Dictionary = state["tiles"].get(tile,
		{}).get("designation", {})
	if d.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no designation to refuse"}
	_audit(state, tile, {"actor": citizen,
		"act": "refuse_execution",
		"outcome": "refused", "tick": tick,
		"reporter": citizen,
		"observers": ["player", "office"]})
	return {"ok": true, "outcome": "refused",
		"designation_stands": true}


static func revoke(state: Dictionary, actor: String,
		holder_id: String, tick: int) -> Dictionary:
	if actor != "player":
		return {"ok": false,
			"reason": "only grantor revokes"}
	if not state["grants"].has(holder_id):
		return {"ok": false, "reason": "no such grant"}
	var g: Dictionary = state["grants"][holder_id]
	if g["state"] in ["revoked", "expired"]:
		return {"ok": false,
			"reason": "already " + g["state"]}
	g["state"] = "revoked"
	# Placed designations stand; new acts refused.
	return {"ok": true, "state": "revoked",
		"placed_stand": true, "tick": tick}


static func transfer(state: Dictionary,
		from_id: String, to_id: String,
		cause: String) -> Dictionary:
	if cause not in ["death", "appointment", "absence"]:
		return {"ok": false, "reason": "unrowed cause"}
	if from_id == "player":
		return {"ok": false,
			"reason": "player authority never transfers"}
	if not state["grants"].has(from_id):
		return {"ok": false,
			"reason": "no authority to transfer"}
	var g: Dictionary = state["grants"][from_id]
	if g["kind"] != "office":
		return {"ok": false,
			"reason": "only office delegation transfers"}
	if g["state"] in ["revoked", "expired"]:
		return {"ok": false,
			"reason": "dead delegation transfers nothing"}
	var moved := g.duplicate(true)
	moved["holder"] = to_id
	state["grants"][to_id] = moved
	state["grants"].erase(from_id)
	return {"ok": true, "holder": to_id,
		"scope": moved["scope"],
		"expires_tick": moved["expires_tick"],
		"cause": cause}


static func resolve_claim(claim: String) -> Dictionary:
	# Hazard claims refused by name, never repaired
	# silently and never preserved as classic.
	if claim in ["contested_by_accident",
			"forbid_binds_ungranted",
			"citizen_silent_override",
			"claim_no_holder",
			"unknown_as_authorised",
			"revoked_as_expired",
			"contested_as_overridden",
			"refused_as_no_authority",
			"granted_as_delegated"]:
		return {"ok": false, "claim": claim,
			"reason": "hazard refused, interim ruling"}
	return {"ok": false, "claim": claim,
		"reason": "unrowed claim"}


static func serialize(state: Dictionary) -> Dictionary:
	return {"grants": state["grants"].duplicate(true),
		"tiles": state["tiles"].duplicate(true),
		"seq": state["seq"]}


static func deserialize(data: Dictionary) -> Dictionary:
	if not data.has("grants") or not data.has("tiles"):
		return {"ok": false, "reason": "missing fields"}
	for holder_id in data["grants"]:
		var g: Dictionary = data["grants"][holder_id]
		if g.get("kind", "") in ["unknown", "citizen"]:
			return {"ok": false,
				"reason": "forged authorised holder"}
		if g.get("state", "") not in ["granted",
				"delegated", "revoked", "expired"]:
			return {"ok": false,
				"reason": "forged grant state"}
	for tile in data["tiles"]:
		var t: Dictionary = data["tiles"][tile]
		var f: Dictionary = t.get("forbid", {})
		if not f.is_empty() and f.get("binds", []) \
				.has("player"):
			return {"ok": false,
				"reason": "forged forbid binding player"}
		var d: Dictionary = t.get("designation", {})
		if not d.is_empty() and d.get("kind", "") \
				in ["citizen", "unknown"]:
			return {"ok": false,
				"reason": "forged designation holder"}
	return {"ok": true, "state": {
		"grants": data["grants"].duplicate(true),
		"tiles": data["tiles"].duplicate(true),
		"seq": int(data.get("seq", 0))}}
