extends SceneTree
## Prompt 12.76 gate. PASS PARTIAL naming
## VERIFY-55.18-12-76-cost, 70.50.
const Owner = preload("res://scripts/combat_cost.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339", "ambush_family_token", "trade_diplomat_token", "megabeast_arrival_token",
			"berserk_citizen_token", "citizen_death_token", "exhaustion_token",
			"pain_ko_token", "martial_trance_token", "night_attack_tokens",
			"undead_attack_token", "citizen_tantrum_token", "merchants_family_token",
			"prices_altered_token", "agreement_warning_token", "combat_attack_bind",
			"combat_dodge_bind", "combat_chargedef_bind", "attack_bind",
			"charge_attack_bind", "trade_depot_bind", "military_bind",
			"create_squad_bind", "cancel_orders_bind", "alerts_bind",
			"depot_trade_bind", "trade_view_bind", "trade_trade_bind",
			"trade_offer_bind", "trade_seize_bind", "material_value_raw"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["equipment_price_evidenced", "ammunition_cost_evidenced", "loot_appraisal_evidenced",
			"quality_premium_evidenced", "depreciation_evidenced",
			"affordability_evidenced", "settlement_evidenced",
			"credit_debt_evidenced", "discount_evidenced",
			"sunk_cost_evidenced", "cost_recording_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 60 or c["reachable"] != 58 \
			or c["impossible"] != 2 \
			or c["hazards"] != 4:
		fails.append("census 60/58/2/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "combat_reports" \
						or f not in ["payment_settlement",
							"credit_debt"]:
					fails.append("impossible only report settle/credit")
				continue
			for fld in ["what_costs",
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
					"cost_recording",
					"computation_audit",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.50") < 0:
				fails.append("template cited")
	# Check legs: priced, unpriced, paid,
	# unpaid, credited, debited,
	# depreciated, appreciated, no-cost.
	for it in ["weapon", "armour",
			"ammunition", "loot", "repair"]:
		var pr: Dictionary = Owner.evaluate(
			{"variant": "priced", "item": it})
		if pr["state"] != "priced" \
				or not pr["charged"] or pr["paid"]:
			fails.append("priced distinct paid " + it)
		var un: Dictionary = Owner.evaluate(
			{"variant": "unpriced", "item": it})
		if un["state"] != "unpriced" \
				or un["free"] or un["charged"]:
			fails.append("unpriced distinct no-cost " + it)
	var unaff: Dictionary = Owner.evaluate(
		{"variant": "priced", "item": "weapon",
		"affordable": false})
	if unaff["state"] != "unaffordable_refused" \
			or unaff["charged"]:
		fails.append("unaffordable refused")
	var paid: Dictionary = Owner.evaluate(
		{"variant": "paid", "item": "repair"})
	if paid["state"] != "paid" \
			or not paid["paid"]:
		fails.append("paid settled")
	var unpaid: Dictionary = Owner.evaluate(
		{"variant": "unpaid", "item": "repair"})
	if unpaid["state"] != "unpaid" \
			or unpaid["paid"] or unpaid["debited"]:
		fails.append("unpaid distinct debited")
	var loot: Dictionary = Owner.evaluate(
		{"variant": "credited", "item": "loot"})
	if loot["state"] != "credited" \
			or not loot["credited"] \
			or loot["settled"]:
		fails.append("loot credited distinct settled")
	var loser: Dictionary = Owner.evaluate(
		{"variant": "credited", "item": "loot",
		"credit_to_loser": true})
	if loser["state"] != "credit_refused" \
			or loser["credited"]:
		fails.append("loot credit to loser refused")
	var lost: Dictionary = Owner.evaluate(
		{"variant": "credited",
		"item": "ammunition",
		"recovered": false})
	if lost["state"] != "sunk" \
			or lost["credited"] or not lost["sunk"]:
		fails.append("lost ammunition sunk never credited")
	var rec: Dictionary = Owner.evaluate(
		{"variant": "credited",
		"item": "ammunition",
		"recovered": true})
	if rec["state"] != "credited" \
			or not rec["credited"]:
		fails.append("recovered ammunition credited")
	var deb: Dictionary = Owner.evaluate(
		{"variant": "debited", "item": "repair"})
	if deb["state"] != "debited" \
			or not deb["debited"] or deb["paid"]:
		fails.append("debited distinct unpaid paid")
	var dep: Dictionary = Owner.evaluate(
		{"variant": "depreciated",
		"item": "armour"})
	if dep["state"] != "depreciated" \
			or dep["discounted"]:
		fails.append("depreciated distinct discounted")
	var app: Dictionary = Owner.evaluate(
		{"variant": "appreciated",
		"item": "weapon"})
	if app["state"] != "appreciated" \
			or app["premium_bearing"]:
		fails.append("appreciated distinct premium")
	var prem: Dictionary = Owner.evaluate(
		{"variant": "premium", "item": "weapon",
		"basis_row": true})
	if prem["state"] != "premium" \
			or not prem["charged"]:
		fails.append("premium with basis stands")
	var premn: Dictionary = Owner.evaluate(
		{"variant": "premium", "item": "weapon",
		"basis_row": false})
	if premn["state"] != "premium_refused" \
			or premn["charged"]:
		fails.append("premium no basis refused")
	var dead: Dictionary = Owner.evaluate(
		{"variant": "repair_debit",
		"item": "repair",
		"bearer_alive": false})
	if dead["state"] != "fortress_bears" \
			or dead["bearer"] != "fortress" \
			or not dead["settlement_rowed"]:
		fails.append("dead repair fortress bears settlement")
	var alive: Dictionary = Owner.evaluate(
		{"variant": "repair_debit",
		"item": "repair",
		"bearer_alive": true})
	if alive["state"] != "debited" \
			or alive["bearer"] != "combatant":
		fails.append("alive repair debited combatant")
	var nc: Dictionary = Owner.evaluate(
		{"variant": "no_cost", "item": "none"})
	if nc["state"] != "no_cost" \
			or not nc["free"] or nc["charged"]:
		fails.append("no-cost distinct unpriced")
	var nbad: Dictionary = Owner.evaluate(
		{"variant": "no_cost",
		"item": "weapon"})
	if nbad["state"] != "invalid_no_cost" \
			or nbad["free"]:
		fails.append("no-cost carrying item invalid")
	var unk: Dictionary = Owner.evaluate(
		{"variant": "unknown",
		"item": "loot"})
	if unk["state"] != "unknown" \
			or unk["free"]:
		fails.append("unknown never free")
	if Owner.evaluate({"variant": "bogus",
			"item": "loot"})["ok"]:
		fails.append("unknown variant refused")
	if Owner.evaluate({"variant": "priced",
			"item": "bogus"})["ok"]:
		fails.append("unknown item refused")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		for st in ["priced", "unpriced",
				"paid", "unpaid", "credited",
				"debited", "depreciated",
				"appreciated", "no_cost",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st)
			if not p["preserved"] \
					or p["represented_as"] != st \
					or p["unknown_free"]:
				fails.append("persist " + b + " " + st)
	if Owner.persist_boundary("bogus",
			"priced")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save",
			"bogus")["ok"]:
		fails.append("unknown state refused")
	for h in ["expended_ammunition_credited_back_lost",
			"loot_credited_to_loser",
			"quality_premium_no_basis",
			"repair_debited_dead_no_settlement"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "what_costs")["ok"]:
		fails.append("unknown surface")
	if Owner.row("melee_combat", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_76_gate PASS PARTIAL census 60 VERIFY-55.18-12-76-cost")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
