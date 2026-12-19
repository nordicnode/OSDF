extends RefCounted

## Prompt 1.20 sole owner: core capacity record.
## Host Prompt 1.19 cited, restated none. Template owner
## Prompt 70.51 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.51 and
## VERIFY-56.15-1-20-capacity. Registers 140.36/444.33
## cited by label only. Basis/unit citing round 36
## measurement, quota/limit rounds 52 authority and 45
## boundary, occupancy rounds 46 aggregation and 34
## scale, allocation round 50 selection, overflow round
## 47 failure, queueing round 39 concurrency, sharing
## rounds 51 topology and 39, expansion/contraction
## rounds 41 lifecycle and 34, recording rounds 55
## cost, 53 obligation and 54 risk where touched, all
## cited, never restated. Genuine 0.47.05 init/interface
## text checked 2026-12-19 names specific caps only:
## POPULATION_CAP, STRICT_POPULATION_CAP,
## BABY_CHILD_CAP, VISITOR_CAP, INVASION_SOLDIER_CAP,
## INVASION_MONSTER_CAP, SPECIFIC_SEED_CAP and
## FORTRESS_SEED_CAP in d_init.txt, and the
## QUOTA_FILLED announcement; no general container
## basis/unit, quota, inbound or transformed-member
## reserve, overflow reject/queue/spill, waitlist,
## common-pool contention, or transition
## expansion/contraction rule is named, so no classic
## capacity rule and no invented classic capacities are
## claimed; every ruling below is interim,
## project-chosen, non-classic, amounts in interim
## units named by their basis in words. Hazards
## repaired, labelled interim: a member silently
## dropped when its receiving container is full is
## refused as a policy (overflow is explicit refused,
## waitlisted or spilled, recorded, never silent); the
## same place double-allocated to an inbound and a
## transformed member is refused (one member, one
## admitted or reserved place across all containers,
## transfer allocates receiving capacity before the
## member leaves its source); a reservation surviving
## container destruction and blocking a new holder is
## refused (destruction releases every reservation and
## waitlist place, the id may be recreated); occupancy
## recomputed on load so an over-capacity container
## reports headroom it never had is refused (stored
## occupancy, reserved amount and headroom must equal
## the member and reservation sums, divergence
## refused, never silently recomputed).
## Under-capacity, at-capacity, over-capacity,
## reserved, waitlisted, expanded, contracted and
## no-capacity never collapse; no-capacity is distinct
## from zero quota and is never unlimited; unmapped
## capacity is never shown as unlimited. No quirk
## preserved.

const VERIFY_ROW := "VERIFY-56.15-1-20-capacity"
const TEMPLATE_OWNER := "70.51"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items",
	"records_settings", "save_load", "mode_transitions",
	"transformation_transfer",
	"container_creation_destruction"]
const FORMS := ["capacity_holder_container",
	"capacity_basis_unit", "quota_limit",
	"current_use_occupancy", "headroom_remaining",
	"allocation_reservation", "overflow_full_behaviour",
	"queueing_waiting_when_full", "sharing_contention",
	"expansion_contraction", "capacity_recording"]
const VARIANTS := ["under_capacity", "at_capacity",
	"over_capacity", "reserved", "waitlisted",
	"expanded", "contracted", "no_capacity"]
const OVERFLOW_POLICIES := ["reject", "queue", "spill"]
const RESERVE_PURPOSES := ["inbound", "transformed",
	"transferred", "general"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
	"transform", "transfer", "mode_transfer"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/allocation_reservation":
		"save/load itself allocates and reserves nothing; quota, occupancy, reservations and waitlists persist verbatim across the round trip or invalidate at the printed point, and any allocation was rowed at its own site before saving",
	"mode_transitions/expansion_contraction":
		"a mode transition itself expands and contracts no container; quota crosses at its rowed value, the receiving container admits, reserves, waitlists or refuses as rowed, and any expansion was rowed before the handover",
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
					"capacity_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"capacity_holder_container": "capacity holder and container named, or no holder in words; unknown holder never bound",
					"capacity_basis_unit": "capacity basis and unit named in words citing round 36 measurement, or no basis in words; bare invented classic capacity refused",
					"quota_limit": "quota/limit named citing rounds 52 authority and 45 boundary, or no quota in words; no-capacity distinct from zero quota, never unlimited",
					"current_use_occupancy": "current use and occupancy named citing rounds 46 aggregation and 34 scale, or no occupancy in words; occupancy is the member sum, never recomputed into headroom on load",
					"headroom_remaining": "headroom remaining named as quota less occupancy less reserved amount, or no headroom in words; reserved places are not available headroom",
					"allocation_reservation": "allocation/reservation for inbound, transformed or transferred members named citing round 50 selection, or no allocation in words; one member holds one admitted or reserved place, never double-allocated",
					"overflow_full_behaviour": "overflow/full behaviour reject, queue or spill named citing round 47 failure, or no overflow in words; a member silently dropped when full is refused as a policy",
					"queueing_waiting_when_full": "queueing/waiting when full named citing round 39 concurrency, or no queueing in words; waitlisted is not admitted and promotes only with rowed headroom",
					"sharing_contention": "sharing/contention for a common pool named citing rounds 51 topology and 39, or no sharing in words; first rowed allocation holds the pool place, later contention refused or waitlisted, never double-allocated",
					"expansion_contraction": "expansion/contraction of capacity named citing rounds 41 lifecycle and 34, or no expansion in words; expanded distinct from merely unfilled, contracted from emptied, contraction below occupancy drops no member",
					"capacity_recording": "capacity recording surface named citing rounds 55 cost, 53 obligation and 54 risk where touched, or no recording in words; destruction releases every reservation and waitlist place",
					"crossing_persistence": "quota, occupancy, reservations, waitlists and pool after save/load/retire/transform/transfer/mode-transfer stated per row, or the recomputation/invalidation point printed; invalidation preserves occupancy and lands unknown/unmapped, never unlimited",
					"distinction": "under-capacity/at-capacity/over-capacity/reserved/waitlisted/expanded/contracted/no-capacity never merge without a row; unmapped capacity never shown as unlimited",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _records := {} # container_id -> capacity record
var _pools := {} # pool_id -> common pool
var _unknown := {} # holder/member id -> true, unmapped
var _events: Array = [] # rowed change events
var _seq := 0


# Unknown/unmapped capacity is explicit and never
# unlimited: a registered unknown holder or member
# cannot hold, reserve or occupy a place until mapped.
func register_unknown(party_id: String) -> Dictionary:
	if party_id == "" or _unknown.has(party_id):
		return {"ok": false,
			"reason": "duplicate or blank party id"}
	_unknown[party_id] = true
	return {"ok": true, "party_id": party_id,
		"state": "unknown_unmapped"}


static func _has_letter(text: String) -> bool:
	for i in text.length():
		var c := text.unicode_at(i)
		if (c >= 65 and c <= 90) or (c >= 97 and c <= 122):
			return true
	return false


func _event(kind: String, container_id: String,
		member: String, actor: String,
		detail: String) -> void:
	_seq += 1
	_events.append({"seq": _seq, "kind": kind,
		"container_id": container_id, "member": member,
		"actor": actor, "detail": detail})


func events() -> Array:
	return _events.duplicate(true)


func _pool_used(pool_id: String) -> int:
	var used := 0
	for cid in _records:
		var rec: Dictionary = _records[cid]
		if String(rec["pool_id"]) == pool_id:
			used += int(rec["occupancy"]) \
				+ int(rec["reserved_amount"])
	return used


func _available(rec: Dictionary) -> int:
	var avail := int(rec["headroom"])
	var pool_id := String(rec["pool_id"])
	if pool_id != "" and _pools.has(pool_id):
		var pool_avail := int(_pools[pool_id]["quota"]) \
			- _pool_used(pool_id)
		avail = mini(avail, pool_avail)
	return avail


func _refresh(rec: Dictionary) -> void:
	var occ := 0
	for member in rec["members"]:
		occ += int(rec["members"][member])
	var res := 0
	for member in rec["reservations"]:
		res += int(rec["reservations"][member]["amount"])
	rec["occupancy"] = occ
	rec["reserved_amount"] = res
	if bool(rec["no_capacity"]):
		rec["headroom"] = 0
	else:
		rec["headroom"] = int(rec["quota"]) - occ - res


func _variant(rec: Dictionary) -> String:
	if bool(rec["unknown_unmapped"]):
		return "unknown_unmapped"
	if bool(rec["no_capacity"]):
		return "no_capacity"
	if int(rec["occupancy"]) > int(rec["quota"]):
		return "over_capacity"
	if int(rec["occupancy"]) + int(rec["reserved_amount"]) \
			>= int(rec["quota"]):
		return "at_capacity"
	if not rec["waitlist"].is_empty():
		return "waitlisted"
	if int(rec["reserved_amount"]) > 0:
		return "reserved"
	if bool(rec["expanded"]):
		return "expanded"
	if bool(rec["contracted"]):
		return "contracted"
	return "under_capacity"


func _place_of(member: String) -> String:
	for cid in _records:
		var rec: Dictionary = _records[cid]
		if rec["members"].has(member) \
				or rec["reservations"].has(member):
			return String(cid)
	return ""


func _waitlisted_in(member: String) -> String:
	for cid in _records:
		for entry in _records[cid]["waitlist"]:
			if String(entry["member"]) == member:
				return String(cid)
	return ""


func _check_common(container_id: String, surface: String,
		holder: String, actor: String,
		observers: Array,
		persists_across: Array) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if container_id == "" or _records.has(container_id):
		return {"ok": false,
			"reason": "duplicate or blank container id"}
	if holder == "" or actor == "":
		return {"ok": false,
			"reason": "holder and actor required"}
	if _unknown.has(holder):
		return {"ok": false, "reason":
			"unknown/unmapped holder; map before capacity row, never unlimited"}
	if observers.is_empty():
		return {"ok": false,
			"reason": "change-event observers required"}
	for point in persists_across:
		if not PERSISTENCE_POINTS.has(String(point)):
			return {"ok": false,
				"reason": "unrowed persistence point"}
	return {"ok": true}


func _base(container_id: String, surface: String,
		holder: String, observers: Array,
		persists_across: Array) -> Dictionary:
	return {
		"container_id": container_id, "surface": surface,
		"holder": holder, "basis": "", "quota": 0,
		"occupancy": 0, "reserved_amount": 0,
		"headroom": 0, "members": {}, "reservations": {},
		"waitlist": [], "overflow_policy": "reject",
		"spill_target": "", "queue_policy": "",
		"sharing_policy": "", "pool_id": "",
		"expansion_policy": "", "recording": "",
		"no_capacity": false, "no_capacity_reason": "",
		"expanded": false, "contracted": false,
		"unknown_unmapped": false, "invalidation_point": "",
		"observers": observers.duplicate(),
		"persists_across": persists_across.duplicate(),
	}


# A common pool containers share and contend for: pool
# quota in interim units on a named basis; container
# allocations draw pool headroom as well as their own.
func create_pool(pool_id: String, quota: int,
		basis: String, actor: String,
		observers: Array) -> Dictionary:
	if pool_id == "" or _pools.has(pool_id):
		return {"ok": false,
			"reason": "duplicate or blank pool id"}
	if quota < 0 or not _has_letter(basis):
		return {"ok": false, "reason":
			"pool quota and basis in words required citing round 36; invented classic capacity refused"}
	if actor == "" or observers.is_empty():
		return {"ok": false,
			"reason": "actor and observers required"}
	_pools[pool_id] = {"pool_id": pool_id,
		"quota": quota, "basis": basis}
	_event("pool_created", pool_id, "", actor, basis)
	return {"ok": true, "pool_id": pool_id,
		"quota": quota, "used": 0, "headroom": quota}


# Open a capacity container: holder, basis/unit in
# words, quota (zero quota is a rowed state distinct
# from no-capacity), overflow policy reject/queue/
# spill (silent drop refused), queueing, sharing,
# expansion and recording policies all rowed in words.
func create_container(container_id: String,
		surface: String, holder: String, basis: String,
		quota: int, overflow_policy: String,
		queue_policy: String, sharing_policy: String,
		expansion_policy: String, recording: String,
		actor: String, observers: Array,
		persists_across: Array, pool_id: String = "",
		spill_target: String = "") -> Dictionary:
	var common := _check_common(container_id, surface,
		holder, actor, observers, persists_across)
	if not common["ok"]:
		return common
	if quota < 0:
		return {"ok": false, "reason":
			"negative quota refused; zero quota and no-capacity are separate rows"}
	if not _has_letter(basis):
		return {"ok": false, "reason":
			"capacity basis/unit in words required citing round 36; invented classic capacity refused"}
	if not OVERFLOW_POLICIES.has(overflow_policy):
		return {"ok": false, "reason":
			"overflow policy must be reject, queue or spill; silently dropping a member when full is refused"}
	if overflow_policy == "spill" and spill_target == "":
		return {"ok": false,
			"reason": "spill policy requires a named spill target container"}
	if not _has_letter(queue_policy) \
			or not _has_letter(sharing_policy) \
			or not _has_letter(expansion_policy) \
			or not _has_letter(recording):
		return {"ok": false, "reason":
			"queueing, sharing, expansion and recording policies in words required"}
	if pool_id != "" and not _pools.has(pool_id):
		return {"ok": false,
			"reason": "unrowed common pool; create the pool first"}
	var rec := _base(container_id, surface, holder,
		observers, persists_across)
	rec["basis"] = basis
	rec["quota"] = quota
	rec["overflow_policy"] = overflow_policy
	rec["spill_target"] = spill_target
	rec["queue_policy"] = queue_policy
	rec["sharing_policy"] = sharing_policy
	rec["pool_id"] = pool_id
	rec["expansion_policy"] = expansion_policy
	rec["recording"] = recording
	_refresh(rec)
	_records[container_id] = rec
	_event("container_created", container_id, "", actor,
		"quota %d on basis %s" % [quota, basis])
	return state_of(container_id)


# Explicit no-capacity ruling: examined, holds nothing,
# distinct from zero quota and never unlimited.
func create_no_capacity(container_id: String,
		surface: String, holder: String, reason: String,
		recording: String, actor: String,
		observers: Array,
		persists_across: Array = []) -> Dictionary:
	var common := _check_common(container_id, surface,
		holder, actor, observers, persists_across)
	if not common["ok"]:
		return common
	if not _has_letter(reason) \
			or not _has_letter(recording):
		return {"ok": false, "reason":
			"no-capacity reason and recording in words required"}
	var rec := _base(container_id, surface, holder,
		observers, persists_across)
	rec["basis"] = "no capacity: " + reason
	rec["no_capacity"] = true
	rec["no_capacity_reason"] = reason
	rec["recording"] = recording
	rec["queue_policy"] = "no queueing: no capacity"
	rec["sharing_policy"] = "no sharing: no capacity"
	rec["expansion_policy"] = \
		"no expansion: no-capacity ruling stands"
	_refresh(rec)
	_records[container_id] = rec
	_event("no_capacity_created", container_id, "",
		actor, reason)
	return state_of(container_id)


func _live(container_id: String) -> Dictionary:
	if not _records.has(container_id):
		return {"ok": false,
			"reason": "unknown/unmapped container",
			"state": "unknown_unmapped"}
	var rec: Dictionary = _records[container_id]
	if bool(rec["unknown_unmapped"]):
		return {"ok": false, "reason":
			"capacity unknown/unmapped after invalidation at %s; never unlimited" \
				% String(rec["invalidation_point"]),
			"state": "unknown_unmapped"}
	if bool(rec["no_capacity"]):
		return {"ok": false, "reason":
			"no-capacity container holds nothing; distinct from zero quota, never unlimited",
			"state": "no_capacity"}
	return {"ok": true, "rec": rec}


func _check_member(member: String, amount: int) -> Dictionary:
	if member == "" or amount <= 0:
		return {"ok": false,
			"reason": "named member and positive amount in interim units required"}
	if _unknown.has(member):
		return {"ok": false, "reason":
			"unknown/unmapped member; never allocated a place"}
	return {"ok": true}


func _promote(container_id: String, actor: String) -> void:
	var rec: Dictionary = _records[container_id]
	var changed := true
	while changed and not rec["waitlist"].is_empty():
		changed = false
		var head: Dictionary = rec["waitlist"][0]
		var member := String(head["member"])
		var amount := int(head["amount"])
		if _place_of(member) != "":
			break
		if amount <= _available(rec):
			rec["waitlist"].pop_front()
			rec["members"][member] = amount
			_refresh(rec)
			_event("waitlist_promoted", container_id,
				member, actor,
				"admitted with rowed headroom")
			changed = true


# Reserve a place for an inbound, transformed or
# transferred member before it arrives: reserved
# places are not available headroom, one member holds
# one place, full containers waitlist or refuse as
# rowed, never silently drop.
func reserve(container_id: String, member: String,
		amount: int, purpose: String,
		actor: String) -> Dictionary:
	var live := _live(container_id)
	if not live["ok"]:
		return live
	var chk := _check_member(member, amount)
	if not chk["ok"]:
		return chk
	if not RESERVE_PURPOSES.has(purpose):
		return {"ok": false,
			"reason": "unrowed reservation purpose"}
	var place := _place_of(member)
	if place != "":
		return {"ok": false, "reason":
			"member already holds an admitted or reserved place in %s; double allocation refused" % place}
	if _waitlisted_in(member) != "":
		return {"ok": false,
			"reason": "member already waitlisted; one queue place"}
	var rec: Dictionary = live["rec"]
	if amount <= _available(rec):
		rec["reservations"][member] = {
			"amount": amount, "purpose": purpose}
		_refresh(rec)
		_event("reserved", container_id, member, actor,
			purpose)
		var st := state_of(container_id)
		st["reserved_member"] = member
		return st
	return _overflow(container_id, member, amount,
		purpose, actor, true)


func _overflow(container_id: String, member: String,
		amount: int, purpose: String, actor: String,
		is_reserve: bool) -> Dictionary:
	var rec: Dictionary = _records[container_id]
	var policy := String(rec["overflow_policy"])
	if policy == "queue":
		rec["waitlist"].append({"member": member,
			"amount": amount, "purpose": purpose})
		_event("waitlisted", container_id, member,
			actor, "full; waitlisted, not admitted")
		var st := state_of(container_id)
		st["waitlisted_member"] = member
		st["admitted"] = false
		return st
	if policy == "spill":
		var target_id := String(rec["spill_target"])
		if _records.has(target_id):
			var target: Dictionary = _records[target_id]
			if not bool(target["no_capacity"]) \
					and not bool(target["unknown_unmapped"]) \
					and amount <= _available(target):
				if is_reserve:
					target["reservations"][member] = {
						"amount": amount,
						"purpose": purpose}
				else:
					target["members"][member] = amount
				_refresh(target)
				_event("spilled", container_id, member,
					actor, "spilled to " + target_id)
				var st := state_of(target_id)
				st["spilled_from"] = container_id
				st["admitted"] = not is_reserve
				return st
		_event("overflow_refused", container_id, member,
			actor, "spill target full or unmapped; refused explicitly, never silently dropped")
		return {"ok": false, "state": "refused",
			"reason": "spill target cannot take the member; refused explicitly, never silently dropped",
			"container_id": container_id,
			"member": member}
	_event("overflow_refused", container_id, member,
		actor, "full; refused explicitly, never silently dropped")
	return {"ok": false, "state": "refused",
		"reason": "container full; member refused explicitly and recorded, never silently dropped",
		"container_id": container_id, "member": member}


# Admit a member: a matching reservation converts, a
# free place admits, a full container rejects,
# waitlists or spills as rowed.
func admit(container_id: String, member: String,
		amount: int, actor: String) -> Dictionary:
	var live := _live(container_id)
	if not live["ok"]:
		return live
	var chk := _check_member(member, amount)
	if not chk["ok"]:
		return chk
	var rec: Dictionary = live["rec"]
	if rec["members"].has(member):
		return {"ok": false,
			"reason": "member already admitted here"}
	if rec["reservations"].has(member):
		var held := int(rec["reservations"][member]["amount"])
		if amount != held:
			return {"ok": false, "reason":
				"admission amount must equal the reserved amount"}
		rec["reservations"].erase(member)
		rec["members"][member] = amount
		_refresh(rec)
		_event("admitted_from_reservation",
			container_id, member, actor, "")
		var st := state_of(container_id)
		st["admitted"] = true
		return st
	var place := _place_of(member)
	if place != "":
		return {"ok": false, "reason":
			"member already holds an admitted or reserved place in %s; double allocation refused" % place}
	if _waitlisted_in(member) != "":
		return {"ok": false,
			"reason": "member already waitlisted; promotion only with rowed headroom"}
	if amount <= _available(rec):
		rec["members"][member] = amount
		_refresh(rec)
		_event("admitted", container_id, member, actor, "")
		var st := state_of(container_id)
		st["admitted"] = true
		return st
	return _overflow(container_id, member, amount,
		"general", actor, false)


func release_member(container_id: String, member: String,
		actor: String) -> Dictionary:
	if not _records.has(container_id):
		return {"ok": false,
			"reason": "unknown/unmapped container",
			"state": "unknown_unmapped"}
	var rec: Dictionary = _records[container_id]
	if not rec["members"].has(member):
		return {"ok": false,
			"reason": "member not admitted here"}
	rec["members"].erase(member)
	_refresh(rec)
	_event("released", container_id, member, actor, "")
	_promote(container_id, actor)
	return state_of(container_id)


func release_reservation(container_id: String,
		member: String, actor: String) -> Dictionary:
	if not _records.has(container_id):
		return {"ok": false,
			"reason": "unknown/unmapped container",
			"state": "unknown_unmapped"}
	var rec: Dictionary = _records[container_id]
	if not rec["reservations"].has(member):
		return {"ok": false,
			"reason": "no reservation for member here"}
	rec["reservations"].erase(member)
	_refresh(rec)
	_event("reservation_released", container_id, member,
		actor, "")
	_promote(container_id, actor)
	return state_of(container_id)


func cancel_waitlist(container_id: String,
		member: String, actor: String) -> Dictionary:
	if not _records.has(container_id):
		return {"ok": false,
			"reason": "unknown/unmapped container",
			"state": "unknown_unmapped"}
	var rec: Dictionary = _records[container_id]
	for i in rec["waitlist"].size():
		if String(rec["waitlist"][i]["member"]) == member:
			rec["waitlist"].remove_at(i)
			_event("waitlist_cancelled", container_id,
				member, actor, "")
			return state_of(container_id)
	return {"ok": false,
		"reason": "member not waitlisted here"}


# Expand quota: expanded distinct from merely unfilled;
# waitlist promotes only into the new rowed headroom.
func expand(container_id: String, new_quota: int,
		actor: String, reason: String) -> Dictionary:
	var live := _live(container_id)
	if not live["ok"]:
		return live
	if not _has_letter(reason):
		return {"ok": false,
			"reason": "expansion reason in words required"}
	var rec: Dictionary = live["rec"]
	if new_quota <= int(rec["quota"]):
		return {"ok": false, "reason":
			"expansion must raise quota; contraction is a separate row"}
	rec["quota"] = new_quota
	rec["expanded"] = true
	rec["contracted"] = false
	_refresh(rec)
	_event("expanded", container_id, "", actor, reason)
	_promote(container_id, actor)
	return state_of(container_id)


# Contract quota: contracted distinct from emptied;
# contracting below occupancy is over-capacity and
# drops no member, reservations stand.
func contract(container_id: String, new_quota: int,
		actor: String, reason: String) -> Dictionary:
	var live := _live(container_id)
	if not live["ok"]:
		return live
	if not _has_letter(reason):
		return {"ok": false,
			"reason": "contraction reason in words required"}
	var rec: Dictionary = live["rec"]
	if new_quota < 0 or new_quota >= int(rec["quota"]):
		return {"ok": false, "reason":
			"contraction must lower quota to a non-negative value"}
	rec["quota"] = new_quota
	rec["contracted"] = true
	rec["expanded"] = false
	_refresh(rec)
	_event("contracted", container_id, "", actor, reason)
	return state_of(container_id)


# Transfer (or transformation into the receiving
# container): receiving capacity is allocated before
# the member leaves its source; if the receiver cannot
# take it the member stays, never dropped between.
func transfer_member(from_id: String, to_id: String,
		member: String, actor: String,
		purpose: String = "transferred") -> Dictionary:
	if not _records.has(from_id):
		return {"ok": false,
			"reason": "unknown/unmapped source container",
			"state": "unknown_unmapped"}
	var source: Dictionary = _records[from_id]
	if not source["members"].has(member):
		return {"ok": false,
			"reason": "member not admitted in source"}
	if from_id == to_id:
		return {"ok": false,
			"reason": "transfer to the same container refused"}
	var amount := int(source["members"][member])
	# Allocate receiving capacity first, as a reservation
	# the member's source place temporarily backs: check
	# receiver headroom without moving the member.
	var live := _live(to_id)
	if not live["ok"]:
		_event("transfer_refused", from_id, member, actor,
			"receiver cannot take member; member stays in source")
		return {"ok": false, "state": "refused",
			"reason": "receiving container cannot take the member; member stays in source, never dropped",
			"member": member, "container_id": from_id}
	var target: Dictionary = live["rec"]
	if amount > _available(target):
		_event("transfer_refused", from_id, member, actor,
			"receiver full; member stays in source")
		return {"ok": false, "state": "refused",
			"reason": "receiving container full; member stays in source, never dropped or silently waitlisted between holders",
			"member": member, "container_id": from_id}
	source["members"].erase(member)
	_refresh(source)
	target["members"][member] = amount
	_refresh(target)
	_event("transferred", to_id, member, actor,
		"%s from %s, receiving capacity allocated first" \
			% [purpose, from_id])
	_promote(from_id, actor)
	var st := state_of(to_id)
	st["admitted"] = true
	st["transferred_from"] = from_id
	return st


# Destroy a container: occupied containers refuse;
# every reservation and waitlist place is released so
# nothing blocks a new holder reusing the id.
func destroy_container(container_id: String,
		actor: String) -> Dictionary:
	if not _records.has(container_id):
		return {"ok": false,
			"reason": "unknown/unmapped container",
			"state": "unknown_unmapped"}
	var rec: Dictionary = _records[container_id]
	if not rec["members"].is_empty():
		return {"ok": false, "reason":
			"occupied container cannot be destroyed; members are never dropped"}
	var released_res: Array = rec["reservations"].keys()
	var released_wait: Array = []
	for entry in rec["waitlist"]:
		released_wait.append(String(entry["member"]))
	_records.erase(container_id)
	_event("container_destroyed", container_id, "", actor,
		"released reservations %s waitlist %s" \
			% [str(released_res), str(released_wait)])
	return {"ok": true, "container_id": container_id,
		"state": "destroyed",
		"released_reservations": released_res,
		"released_waitlist": released_wait}


func state_of(container_id: String) -> Dictionary:
	if not _records.has(container_id):
		return {"ok": false,
			"state": "unknown_unmapped",
			"container_id": container_id}
	var rec: Dictionary = _records[container_id]
	var waiters: Array = []
	for entry in rec["waitlist"]:
		waiters.append(String(entry["member"]))
	var st := {
		"ok": true, "container_id": container_id,
		"surface": rec["surface"], "holder": rec["holder"],
		"basis": rec["basis"], "quota": rec["quota"],
		"occupancy": rec["occupancy"],
		"reserved_amount": rec["reserved_amount"],
		"headroom": rec["headroom"],
		"available": _available(rec) \
			if not bool(rec["no_capacity"]) else 0,
		"members": rec["members"].duplicate(),
		"reservations": rec["reservations"].duplicate(true),
		"waitlist": waiters,
		"overflow_policy": rec["overflow_policy"],
		"pool_id": rec["pool_id"],
		"no_capacity": rec["no_capacity"],
		"expanded": rec["expanded"],
		"contracted": rec["contracted"],
		"state": _variant(rec),
		"verify_row": VERIFY_ROW,
		"template_owner": TEMPLATE_OWNER,
		"label": LABEL,
	}
	if String(rec["pool_id"]) != "":
		st["pool_used"] = _pool_used(String(rec["pool_id"]))
		st["pool_quota"] = \
			int(_pools[rec["pool_id"]]["quota"])
	return st


# Crossing a persistence point: rowed points preserve
# the tuple; unrowed points invalidate at the printed
# point, occupancy preserved, landing unknown/unmapped
# and never unlimited.
func cross_point(container_id: String,
		point: String) -> Dictionary:
	if not PERSISTENCE_POINTS.has(point):
		return {"ok": false,
			"reason": "unrowed persistence point"}
	if not _records.has(container_id):
		return {"ok": false,
			"state": "unknown_unmapped",
			"container_id": container_id}
	var rec: Dictionary = _records[container_id]
	if rec["persists_across"].has(point):
		_event("crossed_persisted", container_id, "",
			"system", point)
		var st := state_of(container_id)
		st["persisted"] = true
		st["point"] = point
		return st
	rec["unknown_unmapped"] = true
	rec["invalidation_point"] = point
	_event("crossed_invalidated", container_id, "",
		"system", point)
	var st := state_of(container_id)
	st["persisted"] = false
	st["point"] = point
	st["invalidation_point"] = point
	return st


func serialize() -> Dictionary:
	return {
		"records": _records.duplicate(true),
		"pools": _pools.duplicate(true),
		"unknown": _unknown.keys(),
		"events": _events.duplicate(true),
		"seq": _seq,
	}


func deserialize(data: Dictionary) -> Dictionary:
	for key in ["records", "pools", "unknown", "events",
			"seq"]:
		if not data.has(key):
			return {"ok": false,
				"reason": "truncated capacity record: missing " + key}
	if data.has("orphan_reservations") \
			and not data["orphan_reservations"].is_empty():
		return {"ok": false, "reason":
			"reservation surviving container destruction refused"}
	var unknown := {}
	for party in data["unknown"]:
		unknown[String(party)] = true
	var pools: Dictionary = data["pools"]
	for pool_id in pools:
		var pool: Dictionary = pools[pool_id]
		if int(pool.get("quota", -1)) < 0 \
				or not _has_letter(String(pool.get("basis", ""))):
			return {"ok": false,
				"reason": "pool quota/basis dropped or forged"}
	var records: Dictionary = data["records"]
	var places := {}
	for cid in records:
		var rec: Dictionary = records[cid]
		for field in ["surface", "holder", "basis",
				"quota", "occupancy", "reserved_amount",
				"headroom", "members", "reservations",
				"waitlist", "overflow_policy",
				"queue_policy", "sharing_policy",
				"pool_id", "expansion_policy",
				"recording", "no_capacity", "expanded",
				"contracted", "unknown_unmapped",
				"invalidation_point", "observers",
				"persists_across"]:
			if not rec.has(field):
				return {"ok": false, "reason":
					"truncated capacity record: missing " + field}
		if not SURFACES.has(String(rec["surface"])):
			return {"ok": false,
				"reason": "unrowed surface in save"}
		if String(rec["holder"]) == "" \
				or unknown.has(String(rec["holder"])):
			return {"ok": false,
				"reason": "unknown holder bound in save"}
		if not _has_letter(String(rec["basis"])):
			return {"ok": false,
				"reason": "dropped capacity basis in save"}
		if not OVERFLOW_POLICIES.has(
				String(rec["overflow_policy"])):
			return {"ok": false, "reason":
				"silent-drop or unrowed overflow policy in save refused"}
		if String(rec["pool_id"]) != "" \
				and not pools.has(String(rec["pool_id"])):
			return {"ok": false,
				"reason": "unrowed common pool in save"}
		if bool(rec.get("destroyed", false)) and (
				not rec["reservations"].is_empty()
				or not rec["waitlist"].is_empty()):
			return {"ok": false, "reason":
				"reservation surviving container destruction refused"}
		var occ := 0
		for member in rec["members"]:
			if unknown.has(String(member)):
				return {"ok": false,
					"reason": "unknown member bound in save"}
			if places.has(String(member)):
				return {"ok": false, "reason":
					"member double-allocated across containers in save refused"}
			places[String(member)] = String(cid)
			occ += int(rec["members"][member])
		var res := 0
		for member in rec["reservations"]:
			if unknown.has(String(member)):
				return {"ok": false,
					"reason": "unknown member bound in save"}
			if places.has(String(member)):
				return {"ok": false, "reason":
					"member double-allocated across containers in save refused"}
			places[String(member)] = String(cid)
			res += int(rec["reservations"][member]["amount"])
		for entry in rec["waitlist"]:
			var waiter := String(entry["member"])
			if rec["members"].has(waiter) \
					or rec["reservations"].has(waiter):
				return {"ok": false, "reason":
					"waitlisted member also admitted/reserved in save refused"}
		if bool(rec["no_capacity"]):
			if int(rec["quota"]) != 0 or occ != 0 \
					or res != 0 \
					or not rec["waitlist"].is_empty():
				return {"ok": false, "reason":
					"no-capacity carrying quota/occupancy/reservation in save refused"}
		else:
			if int(rec["quota"]) < 0:
				return {"ok": false,
					"reason": "negative quota in save"}
			if int(rec["occupancy"]) != occ \
					or int(rec["reserved_amount"]) != res:
				return {"ok": false, "reason":
					"occupancy recomputed on load refused: stored occupancy/reserved must equal member/reservation sums"}
			if int(rec["headroom"]) != int(rec["quota"]) \
					- occ - res:
				return {"ok": false, "reason":
					"invented headroom in save refused: headroom is quota less occupancy less reserved"}
		if bool(rec["unknown_unmapped"]) \
				and String(rec["invalidation_point"]) == "":
			return {"ok": false, "reason":
				"unknown/unmapped without invalidation point in save refused"}
	# Pool contention in the save: pool places are not
	# double-allocated beyond pool quota.
	var saved_records := _records
	_records = records
	for pool_id in pools:
		if _pool_used(String(pool_id)) \
				> int(pools[pool_id]["quota"]):
			_records = saved_records
			return {"ok": false, "reason":
				"common pool over-allocated in save refused"}
	_records = records.duplicate(true)
	_pools = pools.duplicate(true)
	_unknown = unknown
	_events = data["events"].duplicate(true)
	_seq = int(data["seq"])
	return {"ok": true, "containers": _records.size(),
		"pools": _pools.size()}
