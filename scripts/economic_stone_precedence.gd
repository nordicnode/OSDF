extends RefCounted
## Prompt 19.33 sole owner: precedence among reserved-stone
## claimants. 19.22 owns reservation verdicts per consumer,
## 19.2 permissions, 19.15 seed ruling, 70.27 precedence
## template, registers 140.15/444.12: cited, never restated
## or redefined. This insert prints only its rows
## instantiating that template; no rival vocabulary.
## Genuine evidence: ref48 stone screen (19.2/19.22) says
## restricted stones are reserved for listed tasks; no
## genuine capture stages competing claimants, emergency
## walling or trade against one reserved boulder, so every
## rank/exemption/tie-break/loser row below is candidate
## interim project-chosen non-classic behind
## VERIFY-35.13-precedence; PARTIAL naming it. Absence of a
## classic rule prints as absence, never a guessed classic.
## Hazard rulings (candidate interim, VERIFY-flagged):
## exempt taking reserved while unreserved available is
## REPAIRED (unreserved first for non-specific claimants);
## emergency exemption persisting past the emergency is
## REPAIRED (bounded to the active emergency, then expires);
## reserved consumed with no feedback is REPAIRED (notice
## printed on every reserved consumption). None silently
## preserved or silently fixed: these rows are the source.
const Reservation = preload("res://scripts/economic_stone_reservation.gd")
const REGISTER_IDS := ["VERIFY-35.13-precedence"]
const OPEN_IDS := REGISTER_IDS
# stance: honours | exempt | honours_unless_emergency |
# honours_exception (19.22 verdict cited for base classes).
# specific: claim names one material; unreserved stone of
# another material does not satisfy it, so preference order
# is unreserved-matching first, then reserved if eligible.
# Non-specific: unreserved any first, reserved last.
const CLAIMANTS := {
	"emergency_walling": {"rank": 100, "stance": "honours_unless_emergency",
		"specific": false, "loser": "deferred_queued"},
	"listed_reaction": {"rank": 90, "stance": "exempt",
		"specific": true, "loser": "deferred_queued"},
	"mood_demand": {"rank": 80, "stance": "honours_exception",
		"specific": true, "loser": "deferred_queued"},
	"mandate": {"rank": 70, "stance": "honours_exception",
		"specific": true, "loser": "deferred_queued"},
	"construction": {"rank": 60, "stance": "honours_exception",
		"specific": true, "loser": "deferred_queued"},
	"building_material_selection": {"rank": 50,
		"stance": "honours_exception", "specific": true,
		"loser": "deferred_queued"},
	"mechanisms": {"rank": 40, "stance": "honours",
		"specific": false, "loser": "deferred_queued"},
	"trade": {"rank": 30, "stance": "honours",
		"specific": false, "loser": "deferred_queued"},
	"generic_stone_job": {"rank": 20, "stance": "honours",
		"specific": false, "loser": "deferred_queued"},
	"crafts": {"rank": 10, "stance": "honours",
		"specific": false, "loser": "deferred_queued"},
}
const CLAIMANT_ORDER := ["emergency_walling", "listed_reaction",
	"mood_demand", "mandate", "construction",
	"building_material_selection", "mechanisms", "trade",
	"generic_stone_job", "crafts"]
const HAZARDS := [
	{"id": "exempt_takes_reserved_unreserved_available",
		"ruling": "repaired",
		"rule": "non-specific exempt/emergency claimants prefer unreserved stone first; reserved only when no unreserved stone remains"},
	{"id": "emergency_exemption_persists_past_emergency",
		"ruling": "repaired",
		"rule": "exemption begins at emergency start, expires at emergency end, never a standing licence for the class"},
	{"id": "reserved_consumed_no_feedback",
		"ruling": "repaired",
		"rule": "every reserved consumption prints a notice naming claimant and stone; loser feedback names reservation"},
]
static func claimant(name: String) -> Dictionary:
	return (CLAIMANTS.get(name, {}) as Dictionary).duplicate(true)
## Eligibility for one reserved stone. Base classes cite
## 19.22 can_consume; emergency_walling is eligible only
## while an emergency is active; trade honours; unknown
## claimants inherit nothing and are refused.
static func eligible_reserved(perms: Dictionary, name: String,
		stone_id: String, extra: Dictionary = {},
		emergency: bool = false) -> Dictionary:
	var c := claimant(name)
	if c.is_empty():
		return {"allowed": false, "why": "no_claimant_row"}
	if name == "emergency_walling":
		return {"allowed": emergency,
			"why": "emergency_exemption" if emergency else "reservation_honoured"}
	if name == "trade":
		return {"allowed": false, "why": "reservation_honoured"}
	var v: Dictionary = Reservation.can_consume(perms, name,
		stone_id, extra)
	return {"allowed": bool(v["allowed"]), "why": str(v["why"])}
## Exemption bounds: begins/expires with the emergency,
## breaks on emergency end, recovers only on a new
## emergency. Stacking ceiling is one: repeated emergency
## flags never raise rank or widen scope.
static func exemption_active(name: String, emergency: bool,
		stacked: int = 1) -> Dictionary:
	var active := name == "emergency_walling" and emergency
	return {"active": active, "ceiling": 1,
		"effective_stack": 1 if active else 0,
		"requested_stack": stacked,
		"scope": "single active emergency, reserved stone only after unreserved exhausted",
		"duration": "emergency start to emergency end; expires immediately after",
		"breaks": "emergency end", "recovers": "new emergency only"}
## Full 70.27 tuple for a claimant pair conflict.
static func tuple_for(a: String, b: String, emergency: bool,
		unreserved_available: bool) -> Dictionary:
	var w := pairwise_winner(a, b, emergency, unreserved_available)
	return {
		"claimant_classes": [a, b],
		"resource": "one reserved stone",
		"decided_when": "claim allocation, before consumption, after 19.22 base verdict",
		"rank_and_composition": "total order by printed rank; eligibility gates reserved stone before rank; unreserved preference applies before reserved contest for non-specific claimants",
		"ranks": {a: int(claimant(a).get("rank", -1)),
			b: int(claimant(b).get("rank", -1))},
		"stances": {a: str(claimant(a).get("stance", "absent")),
			b: str(claimant(b).get("stance", "absent"))},
		"preference_order": "unreserved matching/any first for non-specific; specific claimants take matching material only",
		"exemption_scope_and_duration": "emergency_walling only, single active emergency, expires at emergency end; other exemptions are 19.22 rows cited",
		"override_stacking_ceiling": 1,
		"lawful_tie_break": "earlier claim tick, then lower claim id; never iteration/insertion/check order",
		"loser_fate": "deferred_queued with reservation feedback; never vanishes, retargets or resurfaces except re-allocation when stone frees",
		"evaluation_order": "19.22 base verdict first, then eligibility, preference, rank, tie-break; winner visible to loser same allocation tick",
		"feedback_surface": "stone screen reservation display (19.2), job material selection, notice on reserved consumption, loser Needs non-economic rock feedback (19.22/18.9 cited)",
		"emergency": emergency,
		"unreserved_available": unreserved_available,
		"pairwise_winner_reserved": w,
		"interim": "candidate interim project-chosen non-classic; VERIFY-35.13-precedence open",
	}
## Winner of the reserved stone alone (unreserved stone is
## taken first by non-specific claimants and does not
## contest it). "" means neither may take it: stone stays.
static func pairwise_winner(a: String, b: String,
		emergency: bool, _unreserved_available: bool,
		perms: Dictionary = {}, stone_id: String = "marble",
		extra_a: Dictionary = {}, extra_b: Dictionary = {}) -> String:
	if a == b:
		return "impossible_self_pair"
	var ea := bool(eligible_reserved(perms, a, stone_id,
		extra_a, emergency)["allowed"])
	var eb := bool(eligible_reserved(perms, b, stone_id,
		extra_b, emergency)["allowed"])
	if ea and not eb:
		return a
	if eb and not ea:
		return b
	if not ea and not eb:
		return ""
	return a if int(claimant(a)["rank"]) > int(claimant(b)["rank"]) else b
## Census: every claimant pair x emergency x unreserved,
## plus impossible self-pairs printed, never omitted.
static func census() -> Array:
	var out: Array = []
	for i in CLAIMANT_ORDER.size():
		for j in range(i + 1, CLAIMANT_ORDER.size()):
			for emergency in [false, true]:
				for unres in [false, true]:
					out.append(tuple_for(CLAIMANT_ORDER[i],
						CLAIMANT_ORDER[j], emergency, unres))
	for name in CLAIMANT_ORDER:
		var t := tuple_for(name, name, false, false)
		t["impossible"] = "self-pair conflict cannot occur; printed absent"
		out.append(t)
	return out
static func _claim_less(x: Dictionary, y: Dictionary) -> bool:
	var rx := int(claimant(str(x["consumer"])).get("rank", -1))
	var ry := int(claimant(str(y["consumer"])).get("rank", -1))
	if rx != ry:
		return rx > ry
	if int(x.get("tick", 0)) != int(y.get("tick", 0)):
		return int(x.get("tick", 0)) < int(y.get("tick", 0))
	return int(x.get("id", 0)) < int(y.get("id", 0))
## Allocate stones to competing claims deterministically.
## claims: {id, consumer, tick, stone_definition_id, extra}
## stones: {id, definition_id, restricted}
## Returns allocations, losers with fate, notices.
static func resolve(perms: Dictionary, claims: Array,
		stones: Array, emergency: bool = false) -> Dictionary:
	var ordered := claims.duplicate(true)
	ordered.sort_custom(_claim_less)
	var remaining := stones.duplicate(true)
	var allocations: Array = []
	var losers: Array = []
	var notices: Array = []
	for claim in ordered:
		var name := str(claim.get("consumer", ""))
		var c := claimant(name)
		var want := str(claim.get("stone_definition_id", ""))
		var extra: Dictionary = claim.get("extra", {})
		var pick := -1
		# Preference: unreserved first (matching if specific,
		# any if not), then reserved if eligible.
		for pass_reserved in [false, true]:
			for idx in remaining.size():
				var s: Dictionary = remaining[idx]
				if bool(s.get("restricted", false)) != pass_reserved:
					continue
				if bool(c.get("specific", false)) and want != "" \
						and str(s.get("definition_id", "")) != want:
					continue
				if pass_reserved and not bool(eligible_reserved(
						perms, name, str(s.get("definition_id", "")),
						extra, emergency)["allowed"]):
					continue
				pick = idx
				break
			if pick >= 0:
				break
		if pick >= 0:
			var s: Dictionary = remaining[pick]
			remaining.remove_at(pick)
			allocations.append({"claim_id": int(claim.get("id", 0)),
				"consumer": name, "stone_id": int(s.get("id", 0)),
				"definition_id": str(s.get("definition_id", "")),
				"restricted": bool(s.get("restricted", false))})
			if bool(s.get("restricted", false)):
				notices.append("Reserved stone consumed: " \
					+ str(s.get("definition_id", "")) + " by " + name)
		else:
			losers.append({"claim_id": int(claim.get("id", 0)),
				"consumer": name, "fate": "deferred_queued",
				"feedback": Reservation.starvation_feedback(name,
					want if want != "" else "marble")})
	return {"allocations": allocations, "losers": losers,
		"notices": notices, "remaining": remaining,
		"emergency": emergency,
		"interim": "candidate interim project-chosen non-classic; VERIFY-35.13-precedence open"}
static func validate() -> Array:
	var errs: Array = []
	if CLAIMANT_ORDER.size() != 10:
		errs.append("claimant count")
	var ranks := {}
	for name in CLAIMANT_ORDER:
		var c := claimant(name)
		if c.is_empty():
			errs.append("missing " + name)
			continue
		if ranks.has(int(c["rank"])):
			errs.append("rank clash " + name)
		ranks[int(c["rank"])] = name
		if str(c["stance"]) not in ["honours", "exempt",
				"honours_unless_emergency", "honours_exception"]:
			errs.append("stance " + name)
	if census().size() != 45 * 4 + 10:
		errs.append("census size " + str(census().size()))
	for h in HAZARDS:
		if str(h["ruling"]) not in ["repaired", "faithful_preserved"]:
			errs.append("hazard ruling")
	return errs
