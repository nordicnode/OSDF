class_name CombatObligation
extends RefCounted
## Prompt 12.74 - Combat obligation
## forms: who must fight/hold/
## retreat/protect under orders,
## refusal breach vs excuse,
## commander-death transfer. SOLE
## OWNER of obligation layer host
## 12.73 leaves unruled; host cited,
## restated none. Template 70.48
## cited, never redefined. Registers
## 140.33/444.30 by label only.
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
## :191 CITIZEN_TANTRUM A_D:D_D;
## interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :1117 D_MILITARY, :1119
## D_MILITARY_CREATE_SQUAD, :1125
## D_MILITARY_CANCEL_ORDERS.
## No duty source, obligor/obligee,
## standard/deadline, discharge,
## breach, excuse, sanction,
## delegation/substitution or
## transfer/inheritance class
## evidenced in genuine init text;
## no obligation/duty/sanction/
## breach/excuse/delegation token
## in init text; no remembered
## classic obligation behaviour
## baked. PARTIAL naming 70.48 and
## VERIFY-53.18-12-74-obligation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-53.18-12-74-obligation"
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
	"attack_bind": true,
	"charge_attack_bind": true,
	"military_bind": true,
	"create_squad_bind": true,
	"cancel_orders_bind": true,
	"duty_source_evidenced": false,
	"obligor_obligee_evidenced": false,
	"standard_deadline_evidenced": false,
	"discharge_evidenced": false,
	"breach_excuse_evidenced": false,
	"sanction_evidenced": false,
	"delegation_substitution_evidenced": false,
	"transfer_inheritance_evidenced": false,
}
const SURFACES := ["melee_combat",
	"ranged_combat", "wrestling",
	"charge_dodge", "combat_reports"]
const FORMS := ["duty_source",
	"obligor_obligee",
	"standard_deadline",
	"discharge_fulfilment",
	"breach_default",
	"excuse_impossibility",
	"sanction_remedy",
	"delegation_substitution",
	"transfer_inheritance",
	"conflicting_duties",
	"player_simulation_boundary"]
const HAZARDS := {
	"fleeing_sanctioned_where_excused": "repaired interim: a soldier fleeing under fear is excused interim and reported interim, never sanctioned interim where excuse was rowed interim; faithful candidate classic fleeing soldier sanctioned where excuse was rowed VERIFY-flagged",
	"command_duty_vanishes": "repaired interim: command duty transfers to exactly one successor on commander death interim, never vanishing interim and never duplicating interim, no successor reported interim with duty held by squad interim; faithful candidate classic command duty vanishing on commander death VERIFY-flagged",
	"retreat_discharged_while_holding": "repaired interim: a retreat order is discharged interim only when the squad has left the held position interim or the order is countermanded interim, never while the squad still holds interim; faithful candidate classic retreat order treated as discharged while squad still holds VERIFY-flagged",
	"civilian_unprotected_no_obligor": "repaired interim: a protect duty names its soldier obligor and civilian obligee interim, an unprotected civilian with no obligor is reported interim never silently unrowed interim; faithful candidate classic civilian left unprotected with no obligor VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# A report records duty; it cannot
	# delegate or transfer duty itself.
	return surface == "combat_reports" \
		and form in ["delegation_substitution",
			"transfer_inheritance"]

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
			"reason": "impossible interim: a combat report records duty source obligor and state interim, it delegates substitutes transfers or inherits no duty interim, no fields inherited interim",
			"template": "70.48 cited, never redefined interim; host 12.73 cited; registers 140.33/444.30 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"duty_source": _source(surface),
		"obligor_obligee": _parties(surface),
		"standard_deadline": _standard(surface),
		"discharge_fulfilment": _discharge(surface),
		"breach_default": _breach(surface),
		"excuse_impossibility": _excuse(surface),
		"sanction_remedy": _sanction(surface),
		"delegation_substitution": _delegation(surface),
		"transfer_inheritance": _transfer(surface),
		"conflicting_duties": _conflict(surface),
		"player_simulation_boundary": _boundary(surface),
		"computation_audit": "decided by the obligation owner interim relative to the performance it governs interim, source obligor obligee standard deadline and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim",
		"persistence": "save load retire transform transfer mode-transfer preserve source obligor obligee standard and deadline interim or print the recomputation point interim, unknown obligation represented unknown interim never binding interim, no invented obligor deadline or sanction interim",
		"template": "70.48 cited, never redefined interim; host 12.73 cited; registers 140.33/444.30 by label",
		"label": LABEL, "verify": VERIFY}

static func _source(surface: String) -> String:
	return "source interim for " + surface \
		+ ": squad order interim is the duty source interim, office mandate contract owners cited interim never restated interim, markers soldier squad commander enemy civilian station order retreat order report interim, no duty source recorded interim where no order stands interim"

static func _parties(surface: String) -> String:
	match surface:
		"melee_combat", "ranged_combat":
			return "parties interim: soldier obligor interim must fight interim, squad and protected civilian obligee interim, commander obligee for the order interim, no-obligation distinct from excused interim"
		"wrestling":
			return "parties interim: grappler obligor interim only where ordered interim, held creature is no obligee interim, un-ordered grapple choice carries no obligor interim"
		"charge_dodge":
			return "parties interim: soldier obligor interim must hold retreat or protect as ordered interim, civilian obligee interim for protect interim, station order names the obligor interim"
		_:
			return "parties interim: report cites obligor and obligee of the duty interim, report itself is no obligor interim, unknown obligor never invented interim"

static func _standard(surface: String) -> String:
	return "standard interim for " + surface \
		+ ": fight hold retreat protect standard is the ordered act interim, deadline is order expiry countermand or target resolution interim, pending distinct from overdue interim, no standard or deadline interim where no duty stands interim"

static func _discharge(surface: String) -> String:
	return "discharge interim for " + surface \
		+ ": fulfilled interim when the standard is met interim, discharged interim when countermanded released or retreat completed interim, fulfilled distinct from discharged interim, transferred distinct from discharged interim"

static func _breach(surface: String) -> String:
	return "breach interim for " + surface \
		+ ": wilful refusal interim is breached interim and reported interim, breached distinct from excused interim, no breach definition interim where no duty stands interim"

static func _excuse(surface: String) -> String:
	return "excuse interim for " + surface \
		+ ": fleeing under fear wound unconsciousness berserk tantrum or impossibility interim is excused interim neither breach interim nor sanctioned interim, excused distinct from no-obligation interim"

static func _sanction(surface: String) -> String:
	return "sanction interim for " + surface \
		+ ": breach is reported to commander interim, no automatic punishment interim is rowed interim, remedy is re-order or substitution interim, no sanction interim for excused or no-obligation interim"

static func _delegation(surface: String) -> String:
	return "delegation interim for " + surface \
		+ ": commander may substitute a named soldier interim, delegated duty binds the new obligor interim only as rowed interim, original obligor released interim only on substitution interim"

static func _transfer(surface: String) -> String:
	return "transfer interim for " + surface \
		+ ": commander death absence or appointment transfers command duty to exactly one successor interim, orders transfer mid-battle interim unchanged interim, duty never vanishes interim never duplicates interim, no successor reported interim"

static func _conflict(surface: String) -> String:
	return "conflict interim for " + surface \
		+ ": protect-civilian wins over hold interim, retreat countermand wins over hold interim, citing round 35 interim for which duty wins interim, losing duty discharged interim not breached interim"

static func _boundary(surface: String) -> String:
	return "boundary interim for " + surface \
		+ ": ordered fight hold retreat protect are duties interim, charge dodge grapple choices inside orders are simulation interim no order compels interim, berserk tantrum fear are simulation interim excusing interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 2,
		"impossible": 2,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: fulfilled, pending,
## overdue, breached, excused,
## discharged, transferred,
## no-obligation.
## ctx: {duty, performance, excuse}
## duty: fight/hold/retreat/protect/
## none/unknown; performance:
## met/pending/past_deadline/
## wilful_refusal/fleeing/
## impossible/released/
## commander_dies; excuse:
## none/fear/wound/berserk.
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var duty := String(ctx.get("duty", ""))
	var perf := String(ctx.get("performance", ""))
	var excuse := String(ctx.get("excuse", "none"))
	if not ["fight", "hold", "retreat",
			"protect", "none",
			"unknown"].has(duty):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["met", "pending",
			"past_deadline",
			"wilful_refusal", "fleeing",
			"impossible", "released",
			"commander_dies"].has(perf):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["none", "fear", "wound",
			"berserk"].has(excuse):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if duty == "none":
		return {"ok": true,
			"state": "no_obligation",
			"obligor": "none",
			"sanction": "none",
			"reported": false,
			"label": LABEL, "verify": VERIFY}
	if duty == "unknown":
		return {"ok": true,
			"state": "unknown",
			"binding": false,
			"obligor": "unknown",
			"sanction": "none",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if perf == "commander_dies":
		if bool(ctx.get("successor_named", false)):
			return {"ok": true,
				"state": "transferred",
				"obligors_after": 1,
				"vanished": false,
				"duplicated": false,
				"reported": true,
				"label": LABEL,
				"verify": VERIFY}
		return {"ok": true,
			"state": "no_successor",
			"obligors_after": 0,
			"held_by": "squad",
			"vanished": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if perf == "impossible" \
			or excuse in ["wound", "berserk"]:
		return {"ok": true, "state": "excused",
			"sanction": "none",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if perf == "fleeing":
		# Fear flight is excuse interim,
		# never sanctioned interim.
		return {"ok": true, "state": "excused",
			"sanction": "none",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if perf == "wilful_refusal":
		return {"ok": true, "state": "breached",
			"sanction": "reported_to_commander",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if perf == "released":
		return {"ok": true,
			"state": "discharged",
			"sanction": "none",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if perf == "met":
		if duty == "retreat" \
				and bool(ctx.get("still_holding", false)):
			return {"ok": true,
				"state": "pending",
				"discharged": false,
				"reported": true,
				"label": LABEL,
				"verify": VERIFY}
		return {"ok": true,
			"state": "fulfilled",
			"sanction": "none",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if perf == "past_deadline":
		return {"ok": true, "state": "overdue",
			"sanction": "none",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	return {"ok": true, "state": "pending",
		"sanction": "none",
		"reported": false,
		"label": LABEL, "verify": VERIFY}

static func conflict(a: String,
		b: String) -> Dictionary:
	var pair := [a, b]
	pair.sort()
	if pair == ["hold", "protect"]:
		return {"ok": true, "winner": "protect",
			"loser_state": "discharged",
			"label": LABEL, "verify": VERIFY}
	if pair == ["hold", "retreat"]:
		return {"ok": true, "winner": "retreat",
			"loser_state": "discharged",
			"label": LABEL, "verify": VERIFY}
	if a == b and a in ["fight", "hold",
			"retreat", "protect"]:
		return {"ok": true, "winner": a,
			"loser_state": "none",
			"label": LABEL, "verify": VERIFY}
	return {"ok": false, "label": LABEL,
		"verify": VERIFY}

static func persist_boundary(
		boundary: String,
		state: String) -> Dictionary:
	if not ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["fulfilled", "pending",
			"overdue", "breached",
			"excused", "discharged",
			"transferred",
			"no_obligation",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_binding": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
