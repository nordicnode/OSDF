class_name CombatCapacity
extends RefCounted
## Prompt 12.77 - Combat capacity forms:
## squad, equipment-slot and
## ammunition-container capacity,
## reinforcement queue and overflow.
## SOLE OWNER of capacity layer host
## 12.76 leaves unruled; host cited,
## restated none. Template 70.51
## cited, never redefined. Registers
## 140.36/444.33 by label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :107 BERSERK_CITIZEN A_D:D_D:P:R,
## :119 CITIZEN_DEATH, :134
## EXHAUSTION, :135 PAIN_KO, :143
## MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX,
## :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM A_D:D_D,
## :277 QUOTA_FILLED A_D:D_D;
## interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :1117
## D_MILITARY, :1119
## D_MILITARY_CREATE_SQUAD, :1121
## D_MILITARY_DISBAND_SQUAD, :1123
## D_MILITARY_CREATE_SUB_SQUAD, :1125
## D_MILITARY_CANCEL_ORDERS, :1143
## D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1219
## D_SQUADS, :1223 D_SQUADS_KILL;
## raw item_tool CONTAINER_CAPACITY
## values (:13 100000, :32 3000,
## :42 1000, :149 2000, :159 10000,
## :170 60000, :180 5000, :198 1000,
## :211 500000, :223 100000) prove a
## container capacity basis exists, no
## squad quota, equipment-slot basis,
## leader/ammunition/reinforcement
## reserve, engagement-place
## contention, overflow, queueing,
## sharing or expansion class
## evidenced in genuine init text;
## no capacity/headroom/waitlist/
## overflow/queue token in init text
## (QUOTA_FILLED is a production
## quota announcement, not combat
## capacity); no remembered classic
## capacities baked. PARTIAL naming
## 70.51 and
## VERIFY-56.18-12-77-capacity.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-56.18-12-77-capacity"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"berserk_citizen_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"citizen_tantrum_token": true,
	"quota_filled_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"military_bind": true,
	"create_squad_bind": true,
	"disband_squad_bind": true,
	"create_sub_squad_bind": true,
	"cancel_orders_bind": true,
	"equip_bind": true,
	"ammunition_bind": true,
	"squads_bind": true,
	"squads_kill_bind": true,
	"container_capacity_raw": true,
	"squad_quota_evidenced": false,
	"equipment_slot_basis_evidenced": false,
	"leader_reserve_evidenced": false,
	"ammunition_reserve_evidenced": false,
	"reinforcement_reserve_evidenced": false,
	"engagement_contention_evidenced": false,
	"overflow_evidenced": false,
	"queueing_evidenced": false,
	"sharing_evidenced": false,
	"expansion_evidenced": false,
}
const SURFACES := ["squads_formations",
	"equipment_slots",
	"quiver_ammunition",
	"engaging_target",
	"reinforcements_loot"]
const FORMS := ["capacity_holder",
	"capacity_basis",
	"quota_limit",
	"occupancy",
	"headroom",
	"allocation_reservation",
	"overflow_full",
	"queueing_waiting",
	"sharing_contention",
	"expansion_contraction",
	"capacity_recording"]
const HAZARDS := {
	"reinforcement_past_quota_reserved_leader": "repaired interim: a reinforcement is never admitted interim past squad quota interim while a reserved leader place stands empty interim, the reinforcement waitlists interim and the leader reservation stands interim until filled or released interim; faithful candidate classic reinforcement admitted past quota with reserved leader place empty VERIFY-flagged",
	"reserved_ammunition_displaced": "repaired interim: ammunition of a reserved type is never displaced interim by unreserved ammunition in a full quiver interim, unreserved pickup is refused or waitlisted interim and the reserve stands interim; faithful candidate classic reserved ammunition displaced by unreserved ammunition VERIFY-flagged",
	"engage_no_queue_record": "repaired interim: a combatant unable to engage interim always carries a queueing and contention record interim naming target place and order interim, never silently unable interim; faithful candidate classic combatant unable to engage with no queueing record VERIFY-flagged",
	"loot_vanishes_container_full": "repaired interim: loot never vanishes interim because the holder container was full at pickup interim, loot is left in place interim or waitlisted interim with the refusal recorded interim; faithful candidate classic loot vanishing on full container VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# Engagement places are contended,
	# not an expandable container;
	# loot holding queues no waiter.
	return surface == "engaging_target" \
		and form == "expansion_contraction"

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if _impossible(surface, form):
		return {"ok": true,
			"key": surface + "__" + form,
			"reachable": false,
			"impossible": true,
			"reason": "impossible interim: engagement places are contended interim, not a container that expands or contracts interim, no fields inherited interim",
			"template": "70.51 cited, never redefined interim; host 12.76 cited; registers 140.36/444.33 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"capacity_holder": _holder(surface),
		"capacity_basis": _basis(surface),
		"quota_limit": _quota(surface),
		"occupancy": _occupancy(surface),
		"headroom": _headroom(surface),
		"allocation_reservation": _allocation(surface),
		"overflow_full": _overflow(surface),
		"queueing_waiting": _queueing(surface),
		"sharing_contention": _sharing(surface),
		"expansion_contraction": _expansion(surface),
		"capacity_recording": _recording(surface),
		"computation_audit": "decided by the capacity owner interim relative to the holder it governs interim, holder basis quota occupancy headroom allocation and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim stating order and intermediate occupancy and headroom interim",
		"persistence": "save load retire transform transfer mode-transfer preserve holder basis quota occupancy headroom allocation waitlist and state interim or print the recomputation point interim, transferred capacity binds only as rowed interim, unknown unmapped capacity represented unknown interim never unlimited interim, no invented quota occupancy or headroom interim",
		"template": "70.51 cited, never redefined interim; host 12.76 cited; registers 140.36/444.33 by label",
		"label": LABEL, "verify": VERIFY}

static func _holder(surface: String) -> String:
	match surface:
		"squads_formations":
			return "holder interim: the squad and its formation interim, leader place named interim, no holder interim where no squad stands interim"
		"equipment_slots":
			return "holder interim: the combatant equipment slot set interim per weapon armour and equipment class interim, no holder interim where nothing is worn or wielded interim"
		"quiver_ammunition":
			return "holder interim: the quiver or ammunition container interim, reserved ammunition type named interim, no holder interim where no container is carried interim"
		"engaging_target":
			return "holder interim: the target engagement places interim, each place named interim, no holder interim where no target is engaged interim"
		_:
			return "holder interim: the receiving squad or loot container interim, reinforcement and loot named interim, no holder interim where nothing waits or is held interim"

static func _basis(surface: String) -> String:
	return "basis interim for " + surface \
		+ ": member item volume or place basis interim citing round 36 measurement interim for what any number or unit means interim, no invented classic capacities interim, no basis interim where no capacity stands interim"

static func _quota(surface: String) -> String:
	return "quota interim for " + surface \
		+ ": limit stated interim citing rounds 52 authority and 45 boundary interim, at-capacity distinct from over-capacity interim, no-capacity distinct from zero quota interim, no quota interim where no limit is rowed interim"

static func _occupancy(surface: String) -> String:
	return "occupancy interim for " + surface \
		+ ": current use counted interim citing rounds 46 aggregation and 34 scale interim, reserved places counted reserved interim never available interim, no occupancy interim where nothing is held interim"

static func _headroom(surface: String) -> String:
	return "headroom interim for " + surface \
		+ ": quota less occupancy and reservations interim, under-capacity distinct from reserved interim, expanded distinct from merely unfilled interim, no headroom interim at or over capacity interim"

static func _allocation(surface: String) -> String:
	return "allocation interim for " + surface \
		+ ": places allocated and reserved interim citing round 50 selection interim, leader ammunition type and reinforcement reservations named interim, double allocation refused interim, no allocation interim where no place is granted interim"

static func _overflow(surface: String) -> String:
	return "overflow interim for " + surface \
		+ ": full behaviour stated interim citing round 47 failure interim, overflow refused waitlisted or left in place interim never silently admitted or vanished interim, no overflow interim under capacity interim"

static func _queueing(surface: String) -> String:
	return "queueing interim for " + surface \
		+ ": waiters queue interim citing round 39 concurrency interim, waitlisted distinct from refused and from admitted interim, waitlist place recorded interim, no queueing interim where headroom stands interim"

static func _sharing(surface: String) -> String:
	return "sharing interim for " + surface \
		+ ": contention order stated interim citing rounds 51 topology and 39 concurrency interim, displaced combatant named interim with queue record interim, no sharing interim where no contention stands interim"

static func _expansion(surface: String) -> String:
	if surface == "engaging_target":
		return "expansion interim: engagement places do not expand interim, contention resolves by queue order interim"
	return "expansion interim for " + surface \
		+ ": raising squad or container size expands capacity interim citing rounds 41 lifecycle and 34 scale interim, contraction never evicts silently interim, contracted distinct from emptied interim, no expansion interim where size is unchanged interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface \
		+ ": holder quota occupancy headroom allocation waitlist and overflow recorded interim citing rounds 55 cost 53 obligation and 54 risk interim where touched interim, unrecorded capacity never presented as unlimited interim, no capacity record interim where no capacity stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 1,
		"impossible": 1,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: under, at, over,
## reserved, waitlisted, expanded,
## contracted, no-capacity.
## ctx: {variant, surface, occupancy,
## quota, reserved, matches_reserve,
## hazard_case}
## variant: under/at/over/reserved/
## waitlisted/expanded/contracted/
## no_capacity/unknown/admit/pickup/
## engage/loot_pickup
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["under", "at", "over",
			"reserved", "waitlisted",
			"expanded", "contracted",
			"no_capacity", "unknown",
			"admit", "pickup", "engage",
			"loot_pickup"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var occ := int(ctx.get("occupancy", 0))
	var quota := int(ctx.get("quota", 0))
	var reserved := int(ctx.get("reserved", 0))
	if occ < 0 or quota < 0 or reserved < 0:
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var headroom := quota - occ - reserved
	match variant:
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"unlimited": false,
				"admitted": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_capacity":
			# No capacity is not zero quota
			# and never unlimited.
			return {"ok": true,
				"state": "no_capacity",
				"quota": -1,
				"unlimited": false,
				"admitted": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"under":
			if headroom <= 0:
				return {"ok": true,
					"state": "invalid_under",
					"headroom": headroom,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "under_capacity",
				"headroom": headroom,
				"admitted": true,
				"reported": false,
				"label": LABEL, "verify": VERIFY}
		"at":
			return {"ok": true,
				"state": "at_capacity",
				"headroom": headroom,
				"admitted": false,
				"waitlisted": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"over":
			return {"ok": true,
				"state": "over_capacity",
				"headroom": headroom,
				"admitted": false,
				"waitlisted": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"reserved":
			# Reserved is never available
			# to a non-matching candidate.
			if bool(ctx.get("matches_reserve", false)):
				return {"ok": true,
					"state": "reserved_for_candidate",
					"admitted": true,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "reserved",
				"admitted": false,
				"waitlisted": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"waitlisted":
			if headroom > 0:
				return {"ok": true,
					"state": "admitted_from_waitlist",
					"admitted": true,
					"waitlisted": false,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "waitlisted",
				"admitted": false,
				"waitlisted": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expanded":
			return {"ok": true,
				"state": "expanded",
				"headroom": headroom,
				"merely_unfilled": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"contracted":
			return {"ok": true,
				"state": "contracted",
				"headroom": headroom,
				"emptied": false,
				"evicted_silently": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"admit":
			# Reinforcement past quota while
			# reserved leader place empty:
			# never admitted, waitlists.
			if headroom > 0:
				return {"ok": true,
					"state": "admitted",
					"admitted": true,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "waitlisted",
				"admitted": false,
				"waitlisted": true,
				"reserve_stands": reserved > 0,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"pickup":
			# Unreserved ammunition never
			# displaces reserved type.
			if headroom > 0:
				return {"ok": true,
					"state": "picked_up",
					"admitted": true,
					"displaced_reserved": false,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "pickup_refused",
				"admitted": false,
				"displaced_reserved": false,
				"reserve_stands": reserved > 0,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"engage":
			if headroom > 0:
				return {"ok": true,
					"state": "engaged",
					"admitted": true,
					"queue_recorded": true,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "waitlisted",
				"admitted": false,
				"waitlisted": true,
				"queue_recorded": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			# loot_pickup: full container
			# leaves loot, never vanishes.
			if headroom > 0:
				return {"ok": true,
					"state": "loot_held",
					"admitted": true,
					"vanished": false,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "loot_left_in_place",
				"admitted": false,
				"vanished": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}

static func persist_boundary(
		boundary: String,
		state: String) -> Dictionary:
	if not ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["under_capacity", "at_capacity",
			"over_capacity", "reserved",
			"waitlisted", "expanded",
			"contracted", "no_capacity",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_unlimited": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
