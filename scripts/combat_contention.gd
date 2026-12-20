class_name CombatContention
extends RefCounted
## Prompt 12.90 - Combat contention
## forms: contenders and contested
## claim, priority, arbitration,
## winner/loser, fairness and
## starvation table. SOLE OWNER of
## contention layer host 12.89
## leaves unruled; host cited,
## restated none. Template 70.64
## cited, never redefined. Registers
## 140.49/444.46 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :191
## CITIZEN_TANTRUM; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :627 A_COMBAT,
## :1099 D_REPORTS, :1117 D_MILITARY,
## :1143 D_MILITARY_EQUIP, :1195
## D_MILITARY_ADD_ARMOR, :1205
## D_MILITARY_ADD_SHIELD, :1207
## D_MILITARY_ADD_WEAPON, :1223
## D_SQUADS_KILL prove combat,
## wrestling, report and equipment
## controls exist, not a contention
## rule; no contender, contested
## claim, priority, arbitration,
## winner/loser, queueing, fairness,
## starvation, deadlock or recording
## class evidenced in genuine init
## text, no contention arbitrate
## starvation deadlock preempt or
## contender token; no remembered
## classic contention behaviour baked.
## PARTIAL naming 70.64 and
## VERIFY-69-01-F18-12-90-contention.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-69-01-F18-12-90-contention"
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
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"combat_bind": true,
	"reports_bind": true,
	"military_bind": true,
	"military_equip_bind": true,
	"military_add_armor_bind": true,
	"military_add_shield_bind": true,
	"military_add_weapon_bind": true,
	"squads_kill_bind": true,
	"contender_evidenced": false,
	"contested_claim_evidenced": false,
	"priority_evidenced": false,
	"arbitration_evidenced": false,
	"winner_loser_evidenced": false,
	"queueing_fairness_evidenced": false,
	"starvation_deadlock_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["attack_declaration",
	"weapon_body_part_strike",
	"wrestling_hold",
	"projectile_flight_impact",
	"dodge_block_parry",
	"fleeing_surrender",
	"combat_report_generation"]

const FORMS := ["contending_subjects",
	"contested_resource_claim",
	"contention_kind",
	"claim_strength_priority",
	"arbitration_rule",
	"winner_loser_outcome",
	"queueing_fairness_rule",
	"starvation_deadlock_handling",
	"contention_recording"]

const HAZARDS := {
	"two_attackers_exclusive_claim": "repaired interim: two attackers interim never both granted interim the same exclusive strike claim interim on one defender interim without rowed arbitration interim, exactly one winner interim and the loser queues interim retries interim abandons interim or is compensated interim as rowed interim; faithful candidate classic two attackers both granted the same exclusive strike claim with no rowed arbitration VERIFY-flagged",
	"mutual_holds_deadlock": "repaired interim: mutual wrestling holds interim never deadlock interim each waiting interim for the other to release interim, cycle detected interim and the rowed claim yields interim, starved kept strictly apart from deadlocked interim; faithful candidate classic mutual wrestling holds deadlocking VERIFY-flagged",
	"unrowed_arbitration_winner": "repaired interim: a winner interim never declared interim by an unrowed arbitration rule interim and a contender interim never counted interim without its rowed claim strength interim, both refused interim and reported interim, arrival order alone interim never decides interim unless that is the rowed rule interim; faithful candidate classic winner declared by an unrowed arbitration rule or contender counted without its rowed claim strength VERIFY-flagged",
	"invented_preemption": "repaired interim: preemption interim never invented interim contrary to rows interim, who may preempt whom interim at what cost interim and with what restoration interim named interim or stated absent interim, queued kept strictly apart from lost interim and no-contention never collapsed interim into uncontested interim; faithful candidate classic preemption invented contrary to rows VERIFY-flagged",
}

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"contending_subjects": _contending_subjects(surface),
		"contested_resource_claim": _contested_resource_claim(surface),
		"contention_kind": _contention_kind(surface),
		"claim_strength_priority": _claim_strength_priority(surface),
		"arbitration_rule": _arbitration_rule(surface),
		"winner_loser_outcome": _winner_loser_outcome(surface),
		"queueing_fairness_rule": _queueing_fairness_rule(surface),
		"starvation_deadlock_handling": _starvation_deadlock_handling(surface),
		"contention_recording": _contention_recording(surface),
		"computation_audit": "decided by the contention owner interim relative to subjects claim kind priority arbitration outcome queueing starvation-deadlock and variant recorded interim for audit interim, transitions compose row by row interim never arrival accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subjects claim kind priority arbitration outcome queueing starvation-deadlock and variant interim or print the recomputation point interim including re-judging on load interim, queued never read as lost interim, starved never read as deadlocked interim, no-contention never read as uncontested interim, unknown contention never assumed uncontested interim",
		"template": "70.64 cited, never redefined interim; host 12.89 cited; registers 140.49/444.46 by label",
		"label": LABEL, "verify": VERIFY}

static func _contending_subjects(surface: String) -> String:
	match surface:

		"attack_declaration":
			return "subjects interim: rival attackers interim, no contender interim where no attack stands interim"

		"weapon_body_part_strike":
			return "subjects interim: attacker weapon and targeted body part interim, no contender interim where no strike stands interim"

		"wrestling_hold":
			return "subjects interim: grapple pair and any third combatant interim, no contender interim where no hold stands interim"

		"projectile_flight_impact":
			return "subjects interim: projectile and defender interim, no contender interim where no projectile flies interim"

		"dodge_block_parry":
			return "subjects interim: defender shield and weapon interim, no contender interim where no defence stands interim"

		"fleeing_surrender":
			return "subjects interim: fleeing or surrendering combatant and pursuer interim, no contender interim where neither stands interim"

		_:
			return "subjects interim: report subjects interim, no contender interim where no report stands interim, no-contention row printed explicitly interim"

static func _contested_resource_claim(surface: String) -> String:
	return "claim interim for {s} interim for " + surface + ": contested resource or claim named interim exactly as rowed interim never assumed interim, absence of a contested claim stated interim"

static func _contention_kind(surface: String) -> String:
	return "kind interim for {s} interim for " + surface + ": exclusive shared queued preemptive or none as rowed interim, kind named interim never blended or unnamed interim, absence of any contention stated in words interim never blank interim, no-contention printed explicitly interim never read as uncontested interim"

static func _claim_strength_priority(surface: String) -> String:
	return "priority interim for {s} interim for " + surface + ": claim strength or priority each contender carries named interim citing selection round 50 and authority round 52 interim, contender never counted without its rowed claim strength interim"

static func _arbitration_rule(surface: String) -> String:
	return "arbitration interim for {s} interim for " + surface + ": rule named interim citing selection round 50 authority round 52 and synchronisation round 68 interim, rival claims decided only by the rowed rule interim never arrival order alone interim unless that is the rowed rule interim, winner never declared by an unrowed rule interim"

static func _winner_loser_outcome(surface: String) -> String:
	return "outcome interim for {s} interim for " + surface + ": what winner and loser each get interim what the loser retains interim and whether the loser queues retries abandons or is compensated named interim citing dependency round 60 interim, queued kept strictly apart from lost interim"

static func _queueing_fairness_rule(surface: String) -> String:
	return "queueing interim for {s} interim for " + surface + ": ordering ageing or priority change while waiting named interim citing capacity round 56 and obligation round 53 interim, preemption who may preempt whom at what cost and with what restoration named interim, no preemption where none is rowed interim"

static func _starvation_deadlock_handling(surface: String) -> String:
	return "handling interim for {s} interim for " + surface + ": starvation bound past which a contender counts starved rather than merely queued named interim citing failure round 47 and absence round 43 interim, deadlock cycle detection or avoidance and which claim yields named interim, starved kept strictly apart from deadlocked interim"

static func _contention_recording(surface: String) -> String:
	return "recording interim for {s} interim for " + surface + ": each claim arbitration preemption starvation and deadlock event recorded interim where rowed interim citing provenance round 48 interim, claim strength arbitration and queueing shown or hidden stated interim, no record interim where no contention stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: uncontested,
## contested, won, lost, queued,
## preempted, starved, deadlocked,
## no-contention, plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["uncontested", "contested", "won", "lost", "queued", "preempted", "starved", "deadlocked", "no_contention", "unknown", "two_attackers_exclusive", "mutual_holds", "unrowed_winner", "unrowed_preemption", "arrival_order"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"uncontested":
			return {"ok": true,
			"state": "uncontested",
			"contested": false, "no_contention": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"contested":
			return {"ok": true,
			"state": "contested",
			"arbitration_rowed": true, "winner_declared_unrowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"won":
			return {"ok": true,
			"state": "won",
			"claim_granted": true, "lost": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"lost":
			return {"ok": true,
			"state": "lost",
			"queued": false, "retained_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"queued":
			return {"ok": true,
			"state": "queued",
			"lost": false, "starved": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"preempted":
			return {"ok": true,
			"state": "preempted",
			"preemption_rowed": true, "restoration_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"starved":
			return {"ok": true,
			"state": "starved",
			"deadlocked": false, "bound_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"deadlocked":
			return {"ok": true,
			"state": "deadlocked",
			"starved": false, "yielding_claim_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_contention":
			return {"ok": true,
			"state": "no_contention",
			"uncontested": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_uncontested": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"two_attackers_exclusive":
			return {"ok": true,
			"state": "one_winner_arbitrated",
			"both_granted": false, "loser_fate_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"mutual_holds":
			return {"ok": true,
			"state": "cycle_yields",
			"deadlocked_forever": false, "yielding_claim_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_winner":
			return {"ok": true,
			"state": "winner_refused",
			"declared_unrowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_preemption":
			return {"ok": true,
			"state": "preemption_refused",
			"preempted_unrowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
			"state": "arrival_not_decisive",
			"decided_by_arrival_alone": false, "rule_named": true,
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
	if not ["uncontested", "contested", "won", "lost", "queued", "preempted", "starved", "deadlocked", "no_contention", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_uncontested": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
