class_name CombatCost
extends RefCounted
## Prompt 12.76 - Combat cost forms:
## equipment/ammunition cost, loot
## appraisal/credit, quality premium,
## sunk expenditure recording. SOLE
## OWNER of cost layer host 12.75
## leaves unruled; host cited,
## restated none. Template 70.50
## cited, never redefined. Registers
## 140.35/444.32 by label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :93 TRADE_DIPLOMAT_ARRIVAL
## A_D:D_D:P:R, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN A_D:D_D:P:R,
## :119 CITIZEN_DEATH, :134
## EXHAUSTION, :135 PAIN_KO, :143
## MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX,
## :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM A_D:D_D,
## :251-:255 MERCHANTS family,
## :283 PRICES_ALTERED A_D:D_D,
## :336 AGREEMENT_WARNING A_D:D_D;
## interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :907 HOTKEY_BUILDING_TRADEDEPOT,
## :1117 D_MILITARY, :1119
## D_MILITARY_CREATE_SQUAD, :1125
## D_MILITARY_CANCEL_ORDERS, :1129
## D_MILITARY_ALERTS, :1872
## BUILDJOB_DEPOT_TRADE, :2090
## TRADE_VIEW, :2092 TRADE_TRADE,
## :2094 TRADE_OFFER, :2096
## TRADE_SEIZE; raw MATERIAL_VALUE
## tokens (material_template_default
## :18 value 1, inorganic_metal :15
## value 10, :57 value 30) prove a
## material value basis exists, no
## equipment price, ammunition cost,
## loot appraisal, quality premium,
## depreciation, affordability,
## settlement, credit/debt, discount,
## sunk-cost or cost-recording class
## evidenced in genuine init text;
## no cost/appraisal/credit/debt/
## discount/premium/sunk/afford/
## depreciation/loot token in init
## text (PRICES_ALTERED is trade
## price change, not combat cost);
## no remembered classic prices or
## costs baked. PARTIAL naming
## 70.50 and VERIFY-55.18-12-76-cost.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-55.18-12-76-cost"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"trade_diplomat_token": true,
	"megabeast_arrival_token": true,
	"berserk_citizen_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"citizen_tantrum_token": true,
	"merchants_family_token": true,
	"prices_altered_token": true,
	"agreement_warning_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"trade_depot_bind": true,
	"military_bind": true,
	"create_squad_bind": true,
	"cancel_orders_bind": true,
	"alerts_bind": true,
	"depot_trade_bind": true,
	"trade_view_bind": true,
	"trade_trade_bind": true,
	"trade_offer_bind": true,
	"trade_seize_bind": true,
	"material_value_raw": true,
	"equipment_price_evidenced": false,
	"ammunition_cost_evidenced": false,
	"loot_appraisal_evidenced": false,
	"quality_premium_evidenced": false,
	"depreciation_evidenced": false,
	"affordability_evidenced": false,
	"settlement_evidenced": false,
	"credit_debt_evidenced": false,
	"discount_evidenced": false,
	"sunk_cost_evidenced": false,
	"cost_recording_evidenced": false,
}
const SURFACES := ["melee_combat",
	"ranged_combat", "wrestling",
	"charge_dodge", "combat_reports"]
const FORMS := ["what_costs",
	"who_pays_bears",
	"price_basis",
	"exchange_medium_rate",
	"value_appraisal",
	"depreciation_appreciation",
	"affordability",
	"payment_settlement",
	"credit_debt",
	"discount_premium",
	"sunk_opportunity_cost",
	"cost_recording"]
const HAZARDS := {
	"expended_ammunition_credited_back_lost": "repaired interim: expended ammunition lost interim is sunk expenditure interim recorded against the shooter interim squad interim, never credited back interim while lost interim, recovered ammunition credited interim only on recovery interim; faithful candidate classic expended ammunition credited back while lost VERIFY-flagged",
	"loot_credited_to_loser": "repaired interim: loot and captured goods are appraised interim and credited interim to the capturing fortress interim, never to the loser interim who lost them interim, appraisal before and after capture both recorded interim; faithful candidate classic loot credited to the loser VERIFY-flagged",
	"quality_premium_no_basis": "repaired interim: a quality or material premium stands interim only with its basis row interim naming quality material and appraisal interim, premium with no basis row refused interim and reported interim; faithful candidate classic quality premium with no basis row VERIFY-flagged",
	"repair_debited_dead_no_settlement": "repaired interim: repair cost for a dead combatant equipment is borne interim by the fortress interim with settlement rowed interim, never debited interim to the dead combatant interim with no settlement ruling interim; faithful candidate classic repair debited to a dead combatant with no settlement ruling VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# A report records cost; it settles
	# no payment and extends no credit.
	return surface == "combat_reports" \
		and form in ["payment_settlement",
			"credit_debt"]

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
			"reason": "impossible interim: a combat report records cost appraisal and sunk expenditure interim, it settles no payment interim and extends no credit interim, no fields inherited interim",
			"template": "70.50 cited, never redefined interim; host 12.75 cited; registers 140.35/444.32 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"what_costs": _what_costs(surface),
		"who_pays_bears": _who_pays_bears(surface),
		"price_basis": _price_basis(surface),
		"exchange_medium_rate": _exchange_medium_rate(surface),
		"value_appraisal": _value_appraisal(surface),
		"depreciation_appreciation": _depreciation_appreciation(surface),
		"affordability": _affordability(surface),
		"payment_settlement": _payment_settlement(surface),
		"credit_debt": _credit_debt(surface),
		"discount_premium": _discount_premium(surface),
		"sunk_opportunity_cost": _sunk_opportunity_cost(surface),
		"cost_recording": _cost_recording(surface),
		"computation_audit": "decided by the cost owner interim relative to the equipment ammunition loot or repair it governs interim, charge bearer basis appraisal settlement and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim stating order and intermediate bearer interim",
		"persistence": "save load retire transform transfer mode-transfer preserve charge bearer basis appraisal settlement credit and sunk state interim or print the recomputation point interim, transferred balances bind only as rowed interim, unknown unmapped cost represented unknown interim never free interim, no invented price rate bearer or balance interim",
		"template": "70.50 cited, never redefined interim; host 12.75 cited; registers 140.35/444.32 by label",
		"label": LABEL, "verify": VERIFY}

static func _what_costs(surface: String) -> String:
	match surface:
			"melee_combat":
				return "cost interim: weapon and armour acquisition wear and repair interim, no cost interim where no equipment is expended damaged or repaired interim, priced distinct from paid interim"
			"ranged_combat":
				return "cost interim: weapon armour and expended ammunition interim, each expended shot a sunk cost interim, no cost interim where no shot is loosed interim, priced distinct from paid interim"
			"wrestling":
				return "cost interim: equipment wear interim separate from value added interim, no cost interim where no equipment is worn or damaged interim"
			"charge_dodge":
				return "cost interim: equipment wear and damage from momentum collision and falls interim, sunk spending stands interim if the charge or dodge fails interim, no cost interim where nothing is worn or damaged interim"
			_:
				return "cost interim: report cites the charge of the engagement interim, report itself carries no cost interim, unknown cost never invented interim"

static func _who_pays_bears(surface: String) -> String:
	return "bearer interim for " + surface \
			+ ": fortress bears equipment ammunition loot and repair cost interim citing round 53 obligation interim for who must pay interim, squad and combatant named interim where rowed interim, dead combatant never bearer interim without settlement ruling interim, no payer or bearer interim where no cost stands interim"

static func _price_basis(surface: String) -> String:
	return "basis interim for " + surface \
			+ ": material value and quality basis interim citing round 36 measurement interim for what any number or unit means interim, no invented classic prices interim, unpriced distinct from no-cost interim, no price basis interim where nothing is priced interim"

static func _exchange_medium_rate(surface: String) -> String:
	return "exchange interim for " + surface \
			+ ": loot and captured goods change hands interim only as rowed interim citing round 49 equivalence interim for fungibility and substitution interim, no exchange interim where nothing changes hands interim, no invented exchange rate interim"

static func _value_appraisal(surface: String) -> String:
	return "appraisal interim for " + surface \
			+ ": equipment and loot appraised interim before and after the engagement interim, reappraisal rowed interim with named appraiser interim, credited distinct from paid interim, no appraisal interim where nothing is valued interim"

static func _depreciation_appreciation(surface: String) -> String:
	return "depreciation interim for " + surface \
			+ ": wear damage and breakage depreciate interim, quality and material appreciation rowed interim with basis interim, depreciated distinct from discounted interim, appreciated distinct from premium-bearing interim, no depreciation or appreciation interim where value is unchanged interim"

static func _affordability(surface: String) -> String:
	return "affordability interim for " + surface \
			+ ": charge affordable interim only against a rowed fortress balance interim, unaffordable charge refused interim and reported interim never silently waived interim, no affordability interim where no charge stands interim"

static func _payment_settlement(surface: String) -> String:
	match surface:
			"wrestling":
				return "settlement interim: immediate credited debited or unpaid settlement stated interim per row interim, unpaid distinct from debited interim, no settlement interim where no charge stands interim"
			"combat_reports":
				return "settlement interim: report records the settlement that was made interim, report settles nothing interim"
			_:
				return "settlement interim for " + surface \
					+ ": payment settled interim by the bearer interim as rowed interim, paid distinct from priced interim and from credited interim, write-off rowed interim with named actor interim, no settlement interim where no charge stands interim"

static func _credit_debt(surface: String) -> String:
	return "credit interim for " + surface \
			+ ": loot credit and repair debit recorded interim against named parties interim, credited distinct from settled interim, sunk cost distinct from debt interim, credit to the loser refused interim, no credit or debt interim where none is rowed interim"

static func _discount_premium(surface: String) -> String:
	return "premium interim for " + surface \
			+ ": quality and material premium stands interim only with basis row interim citing round 52 authority interim for who may set or forbid a price interim, discount basis named interim, premium with no basis refused interim, no discount or premium interim where none is rowed interim"

static func _sunk_opportunity_cost(surface: String) -> String:
	return "sunk interim for " + surface \
			+ ": expended ammunition and failed-charge spending are sunk interim citing round 54 risk interim where the cost is realised harm or exposure interim, sunk distinct from debt interim and from recoverable interim, recovered ammunition credited interim only on recovery interim, no sunk or opportunity cost interim where nothing is expended interim"

static func _cost_recording(surface: String) -> String:
	return "recording interim for " + surface \
			+ ": charge appraisal settlement credit and write-off recorded interim on the rowed surface interim citing rounds 46 aggregation 48 provenance 40 knowledge 41 lifecycle 47 failure 45 boundary and 50 selection interim never restated interim, unrecorded cost never presented as free interim, no cost record interim where no cost stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 2,
		"impossible": 2,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: priced, unpriced,
## paid, unpaid, credited, debited,
## depreciated, appreciated, no-cost.
## ctx: {variant, item, basis_row,
## bearer_alive, recovered,
## credit_to_loser, affordable}
## variant: priced/unpriced/paid/
## unpaid/credited/debited/
## depreciated/appreciated/no_cost/
## unknown/premium/repair_debit;
## item: weapon/armour/ammunition/
## loot/repair/none.
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var item := String(ctx.get("item", "none"))
	if not ["priced", "unpriced", "paid",
			"unpaid", "credited", "debited",
			"depreciated", "appreciated",
			"no_cost", "unknown", "premium",
			"repair_debit"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["weapon", "armour",
			"ammunition", "loot", "repair",
			"none"].has(item):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if variant == "unknown":
		return {"ok": true,
			"state": "unknown",
			"free": false,
			"charged": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "no_cost":
		if item != "none":
			return {"ok": true,
				"state": "invalid_no_cost",
				"free": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "no_cost",
			"free": true,
			"charged": false,
			"reported": false,
			"label": LABEL, "verify": VERIFY}
	if variant == "unpriced":
		# A thing exists; no price rowed.
		# Unpriced is never no-cost/free.
		return {"ok": true,
			"state": "unpriced",
			"free": false,
			"charged": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "premium":
		if not bool(ctx.get("basis_row", false)):
			return {"ok": true,
				"state": "premium_refused",
				"charged": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "premium",
			"charged": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "repair_debit":
		if not bool(ctx.get("bearer_alive", true)):
			return {"ok": true,
				"state": "fortress_bears",
				"bearer": "fortress",
				"settlement_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "debited",
			"bearer": "combatant",
			"settlement_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "credited":
		if bool(ctx.get("credit_to_loser", false)):
			return {"ok": true,
				"state": "credit_refused",
				"credited": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		if item == "ammunition" \
				and not bool(ctx.get(
					"recovered", false)):
			# Lost expended ammunition is
			# sunk, never credited back.
			return {"ok": true,
				"state": "sunk",
				"credited": false,
				"sunk": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "credited",
			"credited": true,
			"settled": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "priced":
		if not bool(ctx.get("affordable", true)):
			return {"ok": true,
				"state": "unaffordable_refused",
				"charged": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		return {"ok": true,
			"state": "priced",
			"charged": true,
			"paid": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "paid":
		return {"ok": true,
			"state": "paid",
			"charged": true,
			"paid": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "unpaid":
		return {"ok": true,
			"state": "unpaid",
			"charged": true,
			"paid": false,
			"debited": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "debited":
		return {"ok": true,
			"state": "debited",
			"charged": true,
			"debited": true,
			"paid": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "depreciated":
		return {"ok": true,
			"state": "depreciated",
			"discounted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"state": "appreciated",
		"premium_bearing": false,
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
	if not ["priced", "unpriced", "paid",
			"unpaid", "credited", "debited",
			"depreciated", "appreciated",
			"no_cost", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_free": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
