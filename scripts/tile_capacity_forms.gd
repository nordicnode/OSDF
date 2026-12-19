extends RefCounted
## Prompt 2.28: tile capacity forms. Sole owner
## of per-tile occupancy capacity, footprint
## and designation-queue capacity, and
## displacement overflow. Host Prompt 2.27
## cited, restated none. Template Prompt 70.51
## cited, never redefined; registers
## 140.36/444.33 by label only; basis/unit
## cites round 36 measurement, quota/limit
## rounds 52 authority and 45 boundary,
## occupancy rounds 46 aggregation and 34
## scale, allocation round 50 selection,
## overflow round 47 failure, queueing round
## 39 concurrency, sharing rounds 51 topology
## and 39, expansion/contraction rounds 41
## lifecycle and 34, recording rounds 55 cost,
## 53 obligation and 54 risk cited. All rows
## interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-56.16-2-28-capacity.
## Genuine 0.47.05 init/interface checked
## 2026-12-19 names only QUOTA_FILLED
## announcement token and population, visitor,
## invasion and seed caps in d_init; no
## per-tile or footprint occupancy basis or
## quota, building/designation/path reserve,
## stacking, displacement, waitlist or digging
## expansion rule is claimed, and no classic
## capacities/quotas/limits are invented.

const VERIFY_ID := "VERIFY-56.16-2-28-capacity"
const SURFACES := ["tile_types_shapes",
	"floors_walls_ramps_stairs",
	"constructions_footprints",
	"designation_digging_queues",
	"shared_tile_contents"]
const FORMS := ["capacity_holder",
	"capacity_basis_unit", "quota_limit",
	"current_occupancy", "headroom",
	"allocation_reservation", "overflow_full",
	"queueing_waiting", "sharing_contention",
	"expansion_contraction",
	"capacity_recording"]
const VARIANTS := ["under_capacity",
	"at_capacity", "over_capacity", "reserved",
	"waitlisted", "expanded", "contracted",
	"no_capacity"]
const BASES := ["item_count", "creature_count",
	"fluid_depth", "footprint_tiles",
	"queue_slots", "volume"]
const EXPAND_CAUSES := ["digging",
	"construction", "renovation"]
const REQUIRED_FIELDS := ["id", "surface",
	"form", "variant", "impossible", "reason",
	"capacity_holder", "capacity_basis_unit",
	"quota_limit", "current_occupancy",
	"headroom", "allocation_reservation",
	"overflow_full", "queueing_waiting",
	"sharing_contention",
	"expansion_contraction",
	"capacity_recording", "identities",
	"decided_by", "decided_when",
	"audit_record", "persistence",
	"unknown_representation",
	"feedback_surface", "verify_id",
	"interim_label"]


static func _impossible(surface: String,
		form: String, variant: String) -> String:
	if variant == "no_capacity" and form in [
			"quota_limit", "current_occupancy",
			"headroom", "allocation_reservation"]:
		return "no capacity held, so no quota, " \
			+ "occupancy, headroom or " \
			+ "reservation is carried; " \
			+ "no-capacity distinct from " \
			+ "zero quota"
	if surface == "tile_types_shapes" \
			and form == "queueing_waiting" \
			and variant == "waitlisted":
		return "a shape alone queues nothing; " \
			+ "waiting attaches to a holder " \
			+ "with a rowed quota"
	if surface == "tile_types_shapes" \
			and form == "overflow_full" \
			and variant == "over_capacity":
		return "a shape alone overflows nothing; " \
			+ "overflow attaches to a holder " \
			+ "with a rowed quota"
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
					"capacity_holder": "named "
						+ "tile, footprint, "
						+ "queue or shared-tile "
						+ "holder, or no holder "
						+ "in words; unmapped "
						+ "capacity never "
						+ "unlimited",
					"capacity_basis_unit":
						"round 36 rowed basis "
						+ "item/creature/fluid-"
						+ "depth/footprint/queue-"
						+ "slot/volume, or no "
						+ "basis in words; fluid "
						+ "never counted on an "
						+ "item basis unrowed",
					"quota_limit": "rounds 52/45 "
						+ "quota rowed per "
						+ "holder, zero quota "
						+ "explicit, or no quota "
						+ "in words; no invented "
						+ "classic limits",
					"current_occupancy": "round "
						+ "46/34 occupants and "
						+ "units counted on the "
						+ "rowed basis, or no "
						+ "occupancy in words",
					"headroom": "quota minus "
						+ "occupancy minus "
						+ "reserved, stated per "
						+ "holder, or no headroom "
						+ "in words; reserved "
						+ "never available",
					"allocation_reservation":
						"round 50 allocation or "
						+ "reservation named "
						+ "holder and units, or "
						+ "no allocation in "
						+ "words; double "
						+ "allocation refused",
					"overflow_full": "round 47 "
						+ "full behaviour "
						+ "refused, stacked, "
						+ "displaced to a named "
						+ "destination or "
						+ "waitlisted, or no "
						+ "overflow in words",
					"queueing_waiting": "round 39 "
						+ "waiting order and "
						+ "promotion when "
						+ "headroom frees, or no "
						+ "queueing in words; "
						+ "waitlisted never "
						+ "admitted, never left "
						+ "waiting on freed "
						+ "capacity",
					"sharing_contention":
						"rounds 51/39 stacking "
						+ "and contention among "
						+ "items, creatures and "
						+ "fluids rowed, who is "
						+ "refused or moved "
						+ "first, or no "
						+ "contention in words",
					"expansion_contraction":
						"rounds 41/34 digging or "
						+ "construction expands, "
						+ "contraction never "
						+ "below occupancy plus "
						+ "reserved, or no "
						+ "expansion in words; "
						+ "expanded distinct "
						+ "unfilled, contracted "
						+ "distinct emptied",
					"capacity_recording":
						"rounds 55/53/54 "
						+ "recording surface and "
						+ "audit row, or no "
						+ "recording in words",
					"identities": "tile/footprint/"
						+ "construction/"
						+ "designation/item/"
						+ "creature/fluid/path/"
						+ "waiter identities",
					"decided_by": "round 52 "
						+ "holder authority at "
						+ "event time, before "
						+ "admission",
					"decided_when": "at defining, "
						+ "allocating, reserving, "
						+ "releasing, admitting, "
						+ "refusing, queueing, "
						+ "displacing, expanding "
						+ "or contracting",
					"audit_record": "holder/basis/"
						+ "quota/occupancy/"
						+ "headroom/occupant/"
						+ "waiter/destination/"
						+ "actor/tick/reporter/"
						+ "observers kept",
					"persistence": "tuple verbatim "
						+ "across save/load/"
						+ "retire/transform/"
						+ "transfer/mode-transfer, "
						+ "or printed "
						+ "recomputation point",
					"unknown_representation":
						"unmapped capacity is "
						+ "never shown unlimited "
						+ "and gets no invented "
						+ "quota, basis or holder",
					"feedback_surface": "tile/"
						+ "footprint/queue/"
						+ "allocation/reservation/"
						+ "waitlist/overflow/state "
						+ "where rowed; interim "
						+ "never classic, states "
						+ "never collapsed",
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


# Registry state: {holders: {id: holder},
# audit: [], seq: int}. Holder: {id, tile,
# surface, kind, basis, quota, occupants
# {who: {units, basis}}, reserved_units,
# reserved_for, waitlist [{who, units, basis}],
# state, created_tick}.
static func new_state() -> Dictionary:
	return {"holders": {}, "audit": [], "seq": 0}


static func _audit(state: Dictionary,
		entry: Dictionary) -> void:
	state["seq"] = int(state["seq"]) + 1
	entry["seq"] = state["seq"]
	state["audit"].append(entry)


static func occupancy_units(h: Dictionary) \
		-> int:
	var total := 0
	for who in h["occupants"]:
		total += int(h["occupants"][who]["units"])
	return total


static func headroom(h: Dictionary) -> int:
	if h["kind"] == "no_capacity":
		return -1
	return int(h["quota"]) - occupancy_units(h) \
		- int(h["reserved_units"])


static func _refresh_state(h: Dictionary) \
		-> void:
	if h["kind"] == "no_capacity":
		h["state"] = "no_capacity"
	elif not h["waitlist"].is_empty():
		h["state"] = "waitlisted"
	elif int(h["reserved_units"]) > 0 \
			and headroom(h) == 0:
		h["state"] = "reserved"
	elif headroom(h) == 0:
		h["state"] = "at_capacity"
	else:
		h["state"] = "under_capacity"


static func define(state: Dictionary,
		id: String, tile: String,
		surface: String, kind: String,
		basis: String, quota: int,
		tick: int) -> Dictionary:
	if not surface in SURFACES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed surface"}
	if kind not in ["capacity", "zero_quota",
			"no_capacity"]:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed capacity kind"}
	if state["holders"].has(id):
		return {"ok": false, "outcome": "refused",
			"reason": "duplicate holder id"}
	if kind == "capacity":
		if quota <= 0:
			return {"ok": false,
				"outcome": "refused",
				"reason": "capacity with no "
					+ "quota; use zero-quota "
					+ "or no-capacity "
					+ "explicitly"}
		if not basis in BASES:
			return {"ok": false,
				"outcome": "refused",
				"reason": "unrowed capacity basis"}
	elif kind == "zero_quota":
		# Zero quota distinct from no-capacity:
		# a rowed basis and a quota of exactly
		# zero, admitting nothing.
		if quota != 0 or not basis in BASES:
			return {"ok": false,
				"outcome": "refused",
				"reason": "zero quota needs "
					+ "quota zero on a rowed "
					+ "basis"}
	else:
		if quota >= 0 or basis != "":
			return {"ok": false,
				"outcome": "refused",
				"reason": "no-capacity carrying "
					+ "quota or basis refused"}
		quota = -1
	var h := {"id": id, "tile": tile,
		"surface": surface, "kind": kind,
		"basis": basis, "quota": quota,
		"occupants": {}, "reserved_units": 0,
		"reserved_for": "", "waitlist": [],
		"state": kind, "created_tick": tick}
	_refresh_state(h)
	state["holders"][id] = h
	_audit(state, {"act": "define", "id": id,
		"tile": tile, "tick": tick,
		"outcome": h["state"], "quota": quota})
	return {"ok": true, "outcome": h["state"],
		"quota": quota, "headroom": headroom(h)}


static func _holder(state: Dictionary,
		id: String) -> Dictionary:
	if not state["holders"].has(id):
		return {}
	return state["holders"][id]


static func _check_admission(h: Dictionary,
		who: String, units: int,
		basis: String) -> String:
	if who == "" or who == "unknown":
		return "unnamed occupant refused"
	if units <= 0:
		return "non-positive units refused"
	if h["kind"] == "no_capacity":
		return "no capacity held; never " \
			+ "unlimited, admission refused"
	# Repaired, interim: occupancy counts only
	# on the holder's rowed basis; fluid depth
	# never counts against an item quota.
	if basis != h["basis"]:
		return "occupancy on an unrowed basis " \
			+ "refused; holder basis is " \
			+ str(h["basis"])
	if h["occupants"].has(who):
		return "occupant already admitted; " \
			+ "double allocation refused"
	return ""


static func admit(state: Dictionary,
		id: String, who: String, units: int,
		basis: String, tick: int) -> Dictionary:
	var h := _holder(state, id)
	if h.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no holder to admit to"}
	var err := _check_admission(h, who, units,
		basis)
	if err != "":
		return {"ok": false, "outcome": "refused",
			"reason": err}
	if units > headroom(h):
		return {"ok": false, "outcome": "refused",
			"reason": "over capacity refused; "
				+ "occupancy unchanged, "
				+ "waitlist or displace "
				+ "explicitly",
			"headroom": headroom(h)}
	h["occupants"][who] = {"units": units,
		"basis": basis}
	_refresh_state(h)
	_audit(state, {"act": "admit", "id": id,
		"who": who, "units": units, "tick": tick,
		"outcome": h["state"],
		"headroom": headroom(h)})
	return {"ok": true, "outcome": h["state"],
		"occupancy": occupancy_units(h),
		"headroom": headroom(h)}


static func reserve(state: Dictionary,
		id: String, who: String, units: int,
		tick: int) -> Dictionary:
	var h := _holder(state, id)
	if h.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no holder to reserve"}
	if who == "" or who == "unknown" \
			or units <= 0:
		return {"ok": false, "outcome": "refused",
			"reason": "unnamed reservation or "
				+ "non-positive units refused"}
	if h["kind"] == "no_capacity":
		return {"ok": false, "outcome": "refused",
			"reason": "no capacity to reserve"}
	if units > headroom(h):
		return {"ok": false, "outcome": "refused",
			"reason": "reservation beyond "
				+ "headroom refused",
			"headroom": headroom(h)}
	# Reserved distinct from occupied and from
	# available: headroom falls, occupancy
	# stands.
	h["reserved_units"] = \
		int(h["reserved_units"]) + units
	h["reserved_for"] = who
	_refresh_state(h)
	_audit(state, {"act": "reserve", "id": id,
		"who": who, "units": units, "tick": tick,
		"outcome": "reserved",
		"headroom": headroom(h)})
	return {"ok": true, "outcome": "reserved",
		"occupancy": occupancy_units(h),
		"headroom": headroom(h)}


static func release_reservation(
		state: Dictionary, id: String,
		units: int, tick: int) -> Dictionary:
	var h := _holder(state, id)
	if h.is_empty() or units <= 0 \
			or units > int(h["reserved_units"]):
		return {"ok": false, "outcome": "refused",
			"reason": "no such reservation"}
	h["reserved_units"] = \
		int(h["reserved_units"]) - units
	if int(h["reserved_units"]) == 0:
		h["reserved_for"] = ""
	var promoted := _promote(state, h, tick)
	_refresh_state(h)
	_audit(state, {"act": "release_reservation",
		"id": id, "units": units, "tick": tick,
		"outcome": h["state"],
		"promoted": promoted})
	return {"ok": true, "outcome": h["state"],
		"headroom": headroom(h),
		"promoted": promoted}


static func waitlist(state: Dictionary,
		id: String, who: String, units: int,
		basis: String, tick: int) -> Dictionary:
	var h := _holder(state, id)
	if h.is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "no holder to wait for"}
	var err := _check_admission(h, who, units,
		basis)
	if err != "":
		return {"ok": false, "outcome": "refused",
			"reason": err}
	for entry in h["waitlist"]:
		if entry["who"] == who:
			return {"ok": false,
				"outcome": "refused",
				"reason": "already waitlisted"}
	if units <= headroom(h) \
			and h["waitlist"].is_empty():
		return {"ok": false, "outcome": "refused",
			"reason": "headroom stands; admit "
				+ "instead of waitlisting"}
	h["waitlist"].append({"who": who,
		"units": units, "basis": basis,
		"since_tick": tick})
	_refresh_state(h)
	_audit(state, {"act": "waitlist", "id": id,
		"who": who, "units": units, "tick": tick,
		"outcome": "waitlisted",
		"place": h["waitlist"].size()})
	return {"ok": true, "outcome": "waitlisted",
		"place": h["waitlist"].size()}


# Repaired, interim: freed capacity promotes
# the waitlist head in order; a designation is
# never waitlisted forever after the capacity
# that blocked it freed. FIFO only: a head
# that does not fit blocks later waiters.
static func _promote(state: Dictionary,
		h: Dictionary, tick: int) -> Array:
	var promoted: Array = []
	while not h["waitlist"].is_empty():
		var head: Dictionary = h["waitlist"][0]
		if int(head["units"]) > headroom(h):
			break
		h["waitlist"].pop_front()
		h["occupants"][head["who"]] = {
			"units": int(head["units"]),
			"basis": head["basis"]}
		promoted.append(head["who"])
		_audit(state, {"act": "promote",
			"id": h["id"], "who": head["who"],
			"units": int(head["units"]),
			"tick": tick, "outcome": "admitted",
			"headroom": headroom(h)})
	return promoted


static func release_occupant(state: Dictionary,
		id: String, who: String,
		tick: int) -> Dictionary:
	var h := _holder(state, id)
	if h.is_empty() \
			or not h["occupants"].has(who):
		return {"ok": false, "outcome": "refused",
			"reason": "no such occupant"}
	h["occupants"].erase(who)
	var promoted := _promote(state, h, tick)
	_refresh_state(h)
	_audit(state, {"act": "release_occupant",
		"id": id, "who": who, "tick": tick,
		"outcome": h["state"],
		"promoted": promoted,
		"headroom": headroom(h)})
	return {"ok": true, "outcome": h["state"],
		"headroom": headroom(h),
		"promoted": promoted}


static func displace(state: Dictionary,
		id: String, who: String,
		destination: String,
		tick: int) -> Dictionary:
	var h := _holder(state, id)
	if h.is_empty() \
			or not h["occupants"].has(who):
		return {"ok": false, "outcome": "refused",
			"reason": "no such occupant"}
	# Repaired, interim: displacement names a
	# destination and writes a record; a
	# creature is never displaced from a full
	# tile with neither.
	if destination == "" \
			or destination == "unknown" \
			or destination == h["tile"]:
		return {"ok": false, "outcome": "refused",
			"reason": "displacement with no "
				+ "destination refused; "
				+ "occupant stands"}
	h["occupants"].erase(who)
	var promoted := _promote(state, h, tick)
	_refresh_state(h)
	_audit(state, {"act": "displace", "id": id,
		"who": who, "from": h["tile"],
		"destination": destination,
		"tick": tick, "outcome": "displaced",
		"promoted": promoted})
	return {"ok": true, "outcome": "displaced",
		"destination": destination,
		"headroom": headroom(h),
		"promoted": promoted}


# Repaired, interim: a multi-tile footprint is
# admitted atomically across every covered
# tile; one full tile refuses the whole
# placement, never a partial footprint.
static func place_footprint(state: Dictionary,
		footprint: String, holder_ids: Array,
		units_each: int, basis: String,
		tick: int) -> Dictionary:
	if footprint == "" or footprint == "unknown" \
			or holder_ids.is_empty() \
			or units_each <= 0:
		return {"ok": false, "outcome": "refused",
			"reason": "unnamed footprint, no "
				+ "tiles or non-positive "
				+ "units refused"}
	var seen := {}
	for hid in holder_ids:
		if seen.has(hid):
			return {"ok": false,
				"outcome": "refused",
				"reason": "footprint tile "
					+ "listed twice"}
		seen[hid] = true
		var h := _holder(state, hid)
		if h.is_empty():
			return {"ok": false,
				"outcome": "refused",
				"reason": "no holder " + str(hid)}
		var err := _check_admission(h, footprint,
			units_each, basis)
		if err != "":
			return {"ok": false,
				"outcome": "refused",
				"reason": err}
		if units_each > headroom(h):
			return {"ok": false,
				"outcome": "refused",
				"reason": "footprint tile "
					+ str(hid) + " has no "
					+ "headroom; whole "
					+ "placement refused, "
					+ "nothing admitted",
				"blocked": hid}
	for hid in holder_ids:
		var h: Dictionary = state["holders"][hid]
		h["occupants"][footprint] = {
			"units": units_each, "basis": basis}
		_refresh_state(h)
	_audit(state, {"act": "place_footprint",
		"footprint": footprint,
		"tiles": holder_ids.duplicate(),
		"units_each": units_each, "tick": tick,
		"outcome": "admitted"})
	return {"ok": true, "outcome": "admitted",
		"tiles": holder_ids.size()}


static func expand(state: Dictionary,
		id: String, delta: int, cause: String,
		tick: int) -> Dictionary:
	var h := _holder(state, id)
	if h.is_empty() or delta <= 0:
		return {"ok": false, "outcome": "refused",
			"reason": "no holder or "
				+ "non-positive expansion"}
	if h["kind"] == "no_capacity":
		return {"ok": false, "outcome": "refused",
			"reason": "no capacity to expand; "
				+ "define a holder first"}
	if not cause in EXPAND_CAUSES:
		return {"ok": false, "outcome": "refused",
			"reason": "unrowed expansion cause"}
	# Expanded distinct from merely unfilled:
	# quota itself grows, then waiters promote.
	h["quota"] = int(h["quota"]) + delta
	if h["kind"] == "zero_quota":
		h["kind"] = "capacity"
	var promoted := _promote(state, h, tick)
	_refresh_state(h)
	_audit(state, {"act": "expand", "id": id,
		"delta": delta, "cause": cause,
		"tick": tick, "outcome": "expanded",
		"quota": h["quota"],
		"promoted": promoted})
	return {"ok": true, "outcome": "expanded",
		"quota": h["quota"],
		"headroom": headroom(h),
		"promoted": promoted}


static func contract(state: Dictionary,
		id: String, delta: int,
		tick: int) -> Dictionary:
	var h := _holder(state, id)
	if h.is_empty() or delta <= 0:
		return {"ok": false, "outcome": "refused",
			"reason": "no holder or "
				+ "non-positive contraction"}
	if h["kind"] == "no_capacity":
		return {"ok": false, "outcome": "refused",
			"reason": "no capacity to contract"}
	var new_quota := int(h["quota"]) - delta
	# Contracted distinct from emptied:
	# contraction below occupancy plus reserved
	# would force displacement, so it refuses.
	if new_quota < occupancy_units(h) \
			+ int(h["reserved_units"]):
		return {"ok": false, "outcome": "refused",
			"reason": "contraction below "
				+ "occupancy plus reserved "
				+ "refused; occupants stand",
			"occupancy": occupancy_units(h)}
	h["quota"] = new_quota
	if new_quota == 0:
		h["kind"] = "zero_quota"
	_refresh_state(h)
	_audit(state, {"act": "contract", "id": id,
		"delta": delta, "tick": tick,
		"outcome": "contracted",
		"quota": new_quota,
		"occupancy": occupancy_units(h)})
	return {"ok": true, "outcome": "contracted",
		"quota": new_quota,
		"occupancy": occupancy_units(h),
		"headroom": headroom(h)}


static func claim_hazard(claim: String) \
		-> Dictionary:
	var hazards := {
		"displaced_no_destination":
			"destination and record required",
		"footprint_partial_admission":
			"every footprint tile needs "
			+ "headroom, atomically",
		"fluid_against_item_quota":
			"occupancy counts on the rowed "
			+ "basis only",
		"waitlisted_forever":
			"freed capacity promotes in order",
		"over_capacity_admitted":
			"full refuses; occupancy stands",
		"reserved_as_available":
			"reserved headroom is not free",
		"waitlisted_as_admitted":
			"waiting is not admission",
		"expanded_as_unfilled":
			"quota growth distinct from room",
		"contracted_as_emptied":
			"occupants stand through "
			+ "contraction",
		"no_capacity_as_zero_quota":
			"no holder distinct from quota "
			+ "zero",
		"unmapped_as_unlimited":
			"unmapped capacity never unlimited",
		"double_allocation":
			"one admission per occupant",
	}
	if hazards.has(claim):
		return {"ok": false, "outcome": "refused",
			"reason": hazards[claim]}
	return {"ok": false, "outcome": "refused",
		"reason": "unrowed hazard claim"}


static func serialize(state: Dictionary) \
		-> Dictionary:
	return {"holders": state["holders"]
			.duplicate(true),
		"audit": state["audit"].duplicate(true),
		"seq": state["seq"]}


static func deserialize(data: Dictionary) \
		-> Dictionary:
	if not data.has("holders") \
			or not data.has("audit") \
			or not data.has("seq"):
		return {"ok": false,
			"reason": "missing fields"}
	for id in data["holders"]:
		var h: Dictionary = data["holders"][id]
		for field in ["tile", "surface", "kind",
				"basis", "quota", "occupants",
				"reserved_units", "reserved_for",
				"waitlist", "state"]:
			if not h.has(field):
				return {"ok": false,
					"reason": "missing " + field}
		if not h["surface"] in SURFACES:
			return {"ok": false,
				"reason": "forged surface"}
		if h["kind"] == "no_capacity":
			var carries: bool = \
				int(h["quota"]) >= 0 \
				or h["basis"] != "" \
				or not h["occupants"].is_empty() \
				or int(h["reserved_units"]) != 0 \
				or not h["waitlist"].is_empty()
			if carries:
				return {"ok": false,
					"reason": "no-capacity "
						+ "carrying quota, "
						+ "occupancy, "
						+ "reservation or "
						+ "waitlist"}
			continue
		if not h["basis"] in BASES:
			return {"ok": false,
				"reason": "forged basis"}
		if h["kind"] == "zero_quota" \
				and int(h["quota"]) != 0:
			return {"ok": false,
				"reason": "zero quota carrying "
					+ "quota"}
		if int(h["quota"]) < 0 \
				or int(h["reserved_units"]) < 0:
			return {"ok": false,
				"reason": "negative quota or "
					+ "reservation"}
		for who in h["occupants"]:
			if who == "" or who == "unknown":
				return {"ok": false,
					"reason": "unknown occupant"}
			if h["occupants"][who]["basis"] \
					!= h["basis"]:
				return {"ok": false,
					"reason": "occupant on "
						+ "unrowed basis"}
			if int(h["occupants"][who]
					["units"]) <= 0:
				return {"ok": false,
					"reason": "non-positive "
						+ "occupancy"}
		if occupancy_units(h) \
				+ int(h["reserved_units"]) \
				> int(h["quota"]):
			return {"ok": false,
				"reason": "over capacity or "
					+ "reserved beyond quota"}
		for entry in h["waitlist"]:
			if entry["who"] == "" \
					or entry["who"] == "unknown" \
					or entry["basis"] \
						!= h["basis"]:
				return {"ok": false,
					"reason": "forged waiter"}
		if not h["waitlist"].is_empty() \
				and int(h["waitlist"][0]
					["units"]) <= headroom(h):
			return {"ok": false,
				"reason": "waitlist head fits "
					+ "standing headroom; "
					+ "waitlisted forever "
					+ "refused"}
	return {"ok": true, "state": {
		"holders": data["holders"]
			.duplicate(true),
		"audit": data["audit"].duplicate(true),
		"seq": data["seq"]}}
