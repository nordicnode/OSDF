extends RefCounted
## Prompt 2.42: tile allocation forms. Sole owner of
## allocated subject and recipient pool, share, rule,
## reallocation, remainder and over-allocation for
## tiles. Host Prompt 2.41 cited, restated none.
## Template Prompt 70.65 cited, never redefined;
## registers 140.50/444.47 by label only;
## contention 69, dependency 60, selection 50,
## capacity 56, custody 61, obligation 53,
## failure 47, absence 43, provenance 48 cited.
## All rows interim, project-chosen, non-classic,
## PARTIAL naming VERIFY-70-01-F16-2-42-allocation.
## Genuine 0.47.05 init/interface checked 2026-12-19
## names only the QUOTA_FILLED announcement token;
## no allocated subject, recipient pool, allocation
## kind, share or quota, allocation rule,
## reallocation trigger, remainder handling,
## over-allocation handling or recording rule for
## tiles is claimed, and that token is not
## generalised.

const VERIFY_ID := \
	"VERIFY-70-01-F16-2-42-allocation"
const SURFACES := ["tile_occupancy_designation",
	"terrain_construction_placement",
	"fluid_temperature_update",
	"pathing_cost_assignment",
	"tile_reveal_concealment"]
const TRANSITIONS := ["allocate", "share",
	"rotate", "reallocate", "withdraw"]
const VARIANTS := ["unallocated", "allocated",
	"shared", "rotated", "reallocated",
	"remainder", "over_allocated", "withdrawn",
	"no_allocation"]
const KINDS := ["exclusive", "shared",
	"rotating", "proportional", "none"]
const SUBJECT_KINDS := ["tile", "designation",
	"occupancy_slot", "update_budget",
	"pathing_cost_share"]
const POOL_KINDS := ["occupant", "construction",
	"fluid_body", "pathing_region", "map_pool"]
const RULES := ["equal_split",
	"proportional_to_quota", "first_recipient",
	"rotating_turn"]
const REMAINDER_HANDLINGS := ["held", "pooled",
	"discarded", "carried_forward", "stranded"]
const OVER_HANDLINGS := ["refused", "queued",
	"scaled_back", "withdrawn",
	"allowed_past_bound"]
const REQUIRED_FIELDS := ["id", "surface",
	"transition", "variant", "impossible", "reason",
	"rule", "outcome", "allocated_subject",
	"recipient_pool", "allocation_kind",
	"share_or_quota", "allocation_rule",
	"reallocation_trigger",
	"unallocated_remainder_handling",
	"over_allocation_handling",
	"allocation_recording", "verify_id",
	"interim_label"]


static func _impossible(transition: String,
		variant: String) -> String:
	if variant == "no_allocation":
		return "no allocation rowed, so no " \
			+ transition + " is invented; " \
			+ "no-allocation distinct from " \
			+ "unallocated, and the surface " \
			+ "prints its no-allocation row " \
			+ "explicitly"
	if variant == "unallocated" and transition \
			== "withdraw":
		return "nothing allocated yet, so " \
			+ "nothing can be withdrawn; " \
			+ "unallocated distinct from " \
			+ "withdrawn and remainder"
	if variant == "withdrawn" and transition \
			== "rotate":
		return "a withdrawn share has no " \
			+ "recipient to rotate to; " \
			+ "withdrawn distinct from " \
			+ "rotated and unallocated"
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
						+ "; unallocated distinct "
						+ "allocated, allocated "
						+ "distinct shared, shared "
						+ "distinct rotated, rotated "
						+ "distinct reallocated, "
						+ "reallocated distinct "
						+ "remainder, remainder "
						+ "distinct over-allocated, "
						+ "over-allocated distinct "
						+ "withdrawn, withdrawn "
						+ "distinct no-allocation, "
						+ "remainder distinct "
						+ "unallocated",
					"outcome": variant,
					"allocated_subject":
						"tile, designation, "
						+ "occupancy slot, update "
						+ "budget or pathing-cost "
						+ "share as rowed for "
						+ surface + "; absence "
						+ "stated in words, never "
						+ "assumed",
					"recipient_pool":
						"occupant, construction, "
						+ "fluid body, pathing "
						+ "region or map pool as "
						+ "rowed; absence stated "
						+ "in words, never blank",
					"allocation_kind":
						"exclusive, shared, "
						+ "rotating, proportional "
						+ "or none as rowed, never "
						+ "blended or unnamed; "
						+ "absence of allocation "
						+ "stated explicitly",
					"share_or_quota":
						"rowed share or quota "
						+ "each recipient carries "
						+ "before it counts; a "
						+ "share counted without "
						+ "its quota refused, "
						+ "selection 50 and "
						+ "capacity 56 cited",
					"allocation_rule":
						"rowed rule distributing "
						+ "the subject, never by "
						+ "arrival accident or an "
						+ "unrowed tiebreak; a "
						+ "recipient declared by an "
						+ "unrowed rule refused, "
						+ "contention 69 and "
						+ "dependency 60 cited",
					"reallocation_trigger":
						"rowed trigger, share "
						+ "moved, pool to pool, "
						+ "and whether the old "
						+ "quota is released "
						+ "before the new one "
						+ "counts; absence stated",
					"unallocated_remainder_handling":
						"remainder held, pooled, "
						+ "discarded, carried "
						+ "forward or left "
						+ "stranded as rowed; "
						+ "remainder strictly "
						+ "apart from unallocated, "
						+ "failure 47 and absence "
						+ "43 cited",
					"over_allocation_handling":
						"excess refused, queued, "
						+ "scaled back, withdrawn "
						+ "or allowed past the "
						+ "bound as rowed; "
						+ "over-allocated strictly "
						+ "apart from shared, "
						+ "custody 61 and "
						+ "obligation 53 cited",
					"allocation_recording":
						"allocate, share, rotate, "
						+ "reallocate, withdraw, "
						+ "remainder and "
						+ "over-allocation events "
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
	return {"allocations": {}}


static func _refuse(why: String) -> Dictionary:
	return {"ok": false, "outcome": "refused",
		"reason": why}


static func define(state: Dictionary, aid: String,
		surface: String, kind: String,
		subject: String, subject_kind: String,
		pool_kind: String, total: int,
		rule: String, reallocation_trigger: String,
		remainder_handling: String,
		over_handling: String,
		rotation_period: int) -> Dictionary:
	if state["allocations"].has(aid):
		return _refuse("duplicate allocation id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	if kind not in KINDS:
		return _refuse("unrowed allocation kind; "
			+ "never a blended or unnamed kind")
	if kind == "none":
		return define_no_allocation(state, aid,
			surface)
	if subject == "":
		return _refuse("allocated subject must "
			+ "be rowed; absence stated, "
			+ "never blank")
	if subject_kind not in SUBJECT_KINDS:
		return _refuse("unrowed allocated "
			+ "subject kind; subjects are "
			+ "rowed, never assumed")
	if pool_kind not in POOL_KINDS:
		return _refuse("unrowed recipient pool; "
			+ "pools are rowed, never assumed")
	if total <= 0:
		return _refuse("share total invented "
			+ "contrary to rows refused")
	if rule not in RULES:
		return _refuse("unrowed allocation rule; "
			+ "a recipient declared by it "
			+ "refused")
	if kind == "rotating" and rule \
			!= "rotating_turn":
		return _refuse("rotating kind needs the "
			+ "rowed rotating-turn rule")
	if kind != "rotating" and rule \
			== "rotating_turn":
		return _refuse("rotation invented "
			+ "contrary to rows refused")
	if reallocation_trigger == "":
		return _refuse("reallocation trigger "
			+ "must be rowed; absence stated, "
			+ "never blank")
	if remainder_handling \
			not in REMAINDER_HANDLINGS:
		return _refuse("unrowed remainder "
			+ "handling")
	if over_handling not in OVER_HANDLINGS:
		return _refuse("unrowed over-allocation "
			+ "handling")
	if kind == "rotating" and rotation_period <= 0:
		return _refuse("rotation period invented "
			+ "contrary to rows refused")
	state["allocations"][aid] = {
		"id": aid, "surface": surface,
		"kind": kind, "subject": subject,
		"subject_kind": subject_kind,
		"pool_kind": pool_kind, "total": total,
		"rule": rule, "rule_used": "",
		"reallocation_trigger":
			reallocation_trigger,
		"remainder_handling": remainder_handling,
		"over_handling": over_handling,
		"rotation_period": rotation_period,
		"rotation_index": 0, "recipients": {},
		"remainder": 0, "discarded": 0,
		"stranded": 0, "queued_excess": 0,
		"pool_returned": 0,
		"variant": "unallocated",
		"events": ["defined"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "unallocated"}


static func define_no_allocation(
		state: Dictionary, aid: String,
		surface: String) -> Dictionary:
	if state["allocations"].has(aid):
		return _refuse("duplicate allocation id")
	if surface not in SURFACES:
		return _refuse("unrowed surface")
	state["allocations"][aid] = {
		"id": aid, "surface": surface,
		"kind": "none",
		"subject":
			"absent: no allocated subject rowed",
		"subject_kind": "tile",
		"pool_kind": "map_pool", "total": 0,
		"rule": "equal_split", "rule_used": "",
		"reallocation_trigger":
			"absent: no trigger rowed",
		"remainder_handling": "held",
		"over_handling": "refused",
		"rotation_period": 0, "rotation_index": 0,
		"recipients": {}, "remainder": 0,
		"discarded": 0, "stranded": 0,
		"queued_excess": 0, "pool_returned": 0,
		"variant": "no_allocation",
		"events": ["no_allocation"],
		"verify_id": VERIFY_ID,
		"interim_label":
			"interim project-chosen non-classic",
	}
	return {"ok": true, "outcome": "no_allocation"}


static func _entry(state: Dictionary,
		aid: String) -> Dictionary:
	return state["allocations"].get(aid, {})


static func add_recipient(state: Dictionary,
		aid: String, recipient: String,
		quota: int) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown allocation")
	if e["variant"] == "no_allocation":
		return _refuse("no allocation rowed; no "
			+ "recipient invented, "
			+ "no-allocation distinct from "
			+ "unallocated")
	if quota <= 0:
		return _refuse("share counted without "
			+ "its rowed quota refused")
	if e["recipients"].has(recipient):
		return _refuse("duplicate recipient")
	e["recipients"][recipient] = {
		"quota": quota, "share": 0,
		"state": "unallocated",
	}
	e["events"].append("recipient:" + recipient)
	return {"ok": true, "outcome": e["variant"]}


static func _allocated_sum(e: Dictionary) -> int:
	var total := 0
	for recipient in e["recipients"]:
		total += int(e["recipients"][recipient]
			["share"])
	return total


static func _settle_variant(e: Dictionary) -> void:
	var holders := 0
	for recipient in e["recipients"]:
		if int(e["recipients"][recipient]
				["share"]) > 0:
			holders += 1
	if _allocated_sum(e) > int(e["total"]):
		e["variant"] = "over_allocated"
	elif int(e["remainder"]) > 0:
		e["variant"] = "remainder"
	elif holders > 1:
		e["variant"] = "shared"
	elif holders == 1:
		e["variant"] = "allocated"
	else:
		e["variant"] = "unallocated"


static func allocate(state: Dictionary,
		aid: String, rule: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown allocation")
	if e["variant"] == "no_allocation":
		return _refuse("no allocation rowed; no "
			+ "distribution invented")
	if rule != e["rule"]:
		return _refuse("recipient declared by "
			+ "an unrowed allocation rule "
			+ "refused; never by arrival "
			+ "accident or unrowed tiebreak")
	if e["recipients"].is_empty():
		return _refuse("no recipient pool rowed; "
			+ "absence stated, never assumed")
	if e["kind"] == "exclusive" and \
			e["recipients"].size() > 1:
		return _refuse("one tile allocated "
			+ "exclusively to two occupants "
			+ "at once refused; "
			+ "over-allocation never shown "
			+ "as shared")
	var names: Array = e["recipients"].keys()
	names.sort()
	for recipient in names:
		e["recipients"][recipient]["share"] = 0
		e["recipients"][recipient]["state"] = \
			"unallocated"
	e["remainder"] = 0
	match e["kind"]:
		"exclusive":
			e["recipients"][names[0]]["share"] = \
				int(e["total"])
		"rotating":
			var idx := int(e["rotation_index"]) \
				% names.size()
			e["recipients"][names[idx]]["share"] \
				= int(e["total"])
		"proportional":
			var quota_sum := 0
			for recipient in names:
				quota_sum += int(
					e["recipients"][recipient]
					["quota"])
			for recipient in names:
				e["recipients"][recipient][
					"share"] = int(e["total"]) \
					* int(e["recipients"][
						recipient]["quota"]) \
					/ quota_sum
			e["remainder"] = int(e["total"]) \
				- _allocated_sum(e)
		_:
			var each := int(e["total"]) \
				/ names.size()
			for recipient in names:
				e["recipients"][recipient][
					"share"] = each
			e["remainder"] = int(e["total"]) \
				- _allocated_sum(e)
	for recipient in names:
		if int(e["recipients"][recipient]
				["share"]) > 0:
			e["recipients"][recipient]["state"] \
				= "allocated"
	e["rule_used"] = rule
	_settle_variant(e)
	e["events"].append("allocate:" + rule
		+ ":remainder:" + str(e["remainder"]))
	return {"ok": true, "outcome": e["variant"],
		"remainder": int(e["remainder"]),
		"allocated": _allocated_sum(e)}


static func allocate_extra(state: Dictionary,
		aid: String, recipient: String,
		amount: int) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown allocation")
	if not e["recipients"].has(recipient):
		return _refuse("recipient declared by "
			+ "an unrowed allocation rule "
			+ "refused")
	if amount <= 0:
		return _refuse("share invented contrary "
			+ "to rows refused")
	if e["kind"] == "exclusive":
		for other in e["recipients"]:
			if other != recipient and int(
					e["recipients"][other]
					["share"]) > 0:
				return _refuse("one tile "
					+ "allocated exclusively "
					+ "to two occupants at "
					+ "once refused; "
					+ "over-allocation never "
					+ "shown as shared")
	var headroom := int(e["total"]) \
		- _allocated_sum(e)
	if amount <= headroom:
		e["recipients"][recipient]["share"] = \
			int(e["recipients"][recipient]
				["share"]) + amount
		e["recipients"][recipient]["state"] = \
			"allocated"
		e["remainder"] = maxi(0,
			int(e["remainder"]) - amount)
		_settle_variant(e)
		e["events"].append("extra:" + recipient
			+ ":" + str(amount))
		return {"ok": true,
			"outcome": e["variant"]}
	match e["over_handling"]:
		"refused":
			return _refuse("over-allocation "
				+ "past the rowed bound "
				+ "refused as rowed; "
				+ "over-allocated distinct "
				+ "from shared")
		"queued":
			e["queued_excess"] = int(
				e["queued_excess"]) + amount \
				- maxi(headroom, 0)
			if headroom > 0:
				e["recipients"][recipient][
					"share"] = int(
					e["recipients"][recipient]
					["share"]) + headroom
				e["remainder"] = 0
			_settle_variant(e)
			e["events"].append("over_queued:"
				+ recipient)
			return {"ok": true,
				"outcome": e["variant"],
				"queued_excess":
					int(e["queued_excess"])}
		"scaled_back":
			if headroom > 0:
				e["recipients"][recipient][
					"share"] = int(
					e["recipients"][recipient]
					["share"]) + headroom
				e["remainder"] = 0
			_settle_variant(e)
			e["events"].append("over_scaled_back:"
				+ recipient)
			return {"ok": true,
				"outcome": e["variant"],
				"scaled_to": maxi(headroom, 0)}
		"withdrawn":
			e["events"].append("over_withdrawn:"
				+ recipient)
			return {"ok": true,
				"outcome": e["variant"],
				"withdrawn_excess": amount}
		_:
			e["recipients"][recipient]["share"] \
				= int(e["recipients"][
					recipient]["share"]) \
					+ amount
			e["recipients"][recipient]["state"] \
				= "allocated"
			e["variant"] = "over_allocated"
			e["events"].append("over_allocated:"
				+ recipient + ":" + str(amount))
			return {"ok": true,
				"outcome": "over_allocated",
				"allocated": _allocated_sum(e)}


static func rotate(state: Dictionary,
		aid: String, tick: int) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown allocation")
	if e["kind"] != "rotating":
		return _refuse("rotation invented "
			+ "contrary to rows refused; no "
			+ "rotation where none is rowed")
	if tick <= 0 or tick % int(
			e["rotation_period"]) != 0:
		return _refuse("rotation only at its "
			+ "rowed period refused early")
	e["rotation_index"] = int(e["rotation_index"]) \
		+ 1
	var r := allocate(state, aid, e["rule"])
	if not r["ok"]:
		return r
	e["variant"] = "rotated"
	e["events"].append("rotated:" + str(tick))
	return {"ok": true, "outcome": "rotated",
		"rotation_index":
			int(e["rotation_index"])}


static func reallocate(state: Dictionary,
		aid: String, from_recipient: String,
		to_recipient: String, amount: int,
		trigger: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown allocation")
	if trigger != e["reallocation_trigger"]:
		return _refuse("reallocation only on "
			+ "the rowed trigger; unrowed "
			+ "trigger refused")
	if not e["recipients"].has(from_recipient) \
			or not e["recipients"].has(
				to_recipient):
		return _refuse("recipient declared by "
			+ "an unrowed allocation rule "
			+ "refused")
	if amount <= 0 or amount > int(
			e["recipients"][from_recipient]
			["share"]):
		return _refuse("share moved invented "
			+ "contrary to rows refused")
	e["recipients"][from_recipient]["share"] = \
		int(e["recipients"][from_recipient]
			["share"]) - amount
	e["events"].append("old_quota_released:"
		+ from_recipient + ":" + str(amount))
	e["recipients"][to_recipient]["share"] = \
		int(e["recipients"][to_recipient]
			["share"]) + amount
	e["recipients"][to_recipient]["state"] = \
		"allocated"
	e["events"].append("new_quota_counted:"
		+ to_recipient + ":" + str(amount))
	e["variant"] = "reallocated"
	return {"ok": true, "outcome": "reallocated"}


static func withdraw(state: Dictionary,
		aid: String, recipient: String,
		withdrawer: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown allocation")
	if not e["recipients"].has(recipient):
		return _refuse("only a rowed recipient "
			+ "withdraws")
	if withdrawer == "":
		return _refuse("who withdraws must be "
			+ "rowed; absence stated, never "
			+ "blank")
	var released := int(
		e["recipients"][recipient]["share"])
	if released <= 0:
		return _refuse("nothing allocated to "
			+ "withdraw; unallocated distinct "
			+ "from withdrawn")
	e["recipients"][recipient]["share"] = 0
	e["recipients"][recipient]["state"] = \
		"withdrawn"
	match e["remainder_handling"]:
		"discarded":
			e["discarded"] = int(e["discarded"]) \
				+ released
		"stranded":
			e["stranded"] = int(e["stranded"]) \
				+ released
		_:
			e["remainder"] = int(e["remainder"]) \
				+ released
	e["variant"] = "withdrawn"
	e["events"].append("withdrawn:" + recipient
		+ ":by:" + withdrawer + ":released:"
		+ str(released) + ":to:"
		+ e["remainder_handling"])
	return {"ok": true, "outcome": "withdrawn",
		"released": released}


static func remove_subject(state: Dictionary,
		aid: String) -> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown allocation")
	var returned := _allocated_sum(e) \
		+ int(e["remainder"]) \
		+ int(e["stranded"])
	for recipient in e["recipients"]:
		e["recipients"][recipient]["share"] = 0
		e["recipients"][recipient]["state"] = \
			"unallocated"
	e["remainder"] = 0
	e["stranded"] = 0
	e["pool_returned"] = int(e["pool_returned"]) \
		+ returned
	e["variant"] = "unallocated"
	e["events"].append(
		"subject_removed_remainder_returned:"
		+ str(returned))
	return {"ok": true, "outcome": "unallocated",
		"pool_returned": returned}


static func present(state: Dictionary,
		aid: String, as_variant: String) \
		-> Dictionary:
	var e := _entry(state, aid)
	if e.is_empty():
		return _refuse("unknown allocation")
	if as_variant not in VARIANTS:
		return _refuse("unrowed variant")
	if as_variant != e["variant"]:
		return _refuse("never present "
			+ e["variant"] + " as " + as_variant
			+ "; remainder never unallocated, "
			+ "over-allocated never shared, "
			+ "no-allocation never "
			+ "unallocated, interim never "
			+ "classic")
	return {"ok": true, "outcome": as_variant}


static func save_state(state: Dictionary) \
		-> Dictionary:
	return state.duplicate(true)


static func load_state(saved: Dictionary) \
		-> Dictionary:
	if not saved.has("allocations"):
		return _refuse("forged save: no "
			+ "allocations")
	for aid in saved["allocations"]:
		var e: Dictionary = \
			saved["allocations"][aid]
		var holders := 0
		var sum := 0
		for recipient in e["recipients"]:
			var r: Dictionary = \
				e["recipients"][recipient]
			if int(r["share"]) > 0:
				holders += 1
				sum += int(r["share"])
				if int(r["quota"]) <= 0:
					return _refuse(
						"forged save: share "
						+ "counted without "
						+ "its rowed quota")
		if e["kind"] == "exclusive" and \
				holders > 1:
			return _refuse("forged save: one "
				+ "tile allocated exclusively "
				+ "to two occupants, "
				+ "over-allocation shown "
				+ "as shared")
		if e["kind"] == "none" and \
				not e["recipients"].is_empty():
			return _refuse("forged save: "
				+ "no-allocation carrying "
				+ "recipients")
		if e["rule_used"] != "" and \
				e["rule_used"] != e["rule"]:
			return _refuse("forged save: "
				+ "recipient declared by an "
				+ "unrowed allocation rule")
		if e["variant"] == "remainder" and \
				int(e["remainder"]) <= 0:
			return _refuse("forged save: "
				+ "remainder presented with "
				+ "no remainder held")
		if e["variant"] == "unallocated" and \
				(sum > 0 or int(
					e["remainder"]) > 0):
			return _refuse("forged save: "
				+ "remainder presented as "
				+ "unallocated")
		if e["variant"] == "over_allocated" \
				and sum <= int(e["total"]):
			return _refuse("forged save: "
				+ "over-allocated within "
				+ "the rowed bound")
		if e["variant"] == "shared" and \
				e["kind"] == "exclusive":
			return _refuse("forged save: "
				+ "over-allocation presented "
				+ "as shared")
		if e["variant"] == "rotated" and \
				e["kind"] != "rotating":
			return _refuse("forged save: "
				+ "rotation invented contrary "
				+ "to rows")
	return {"ok": true, "state": saved.duplicate(true)}
