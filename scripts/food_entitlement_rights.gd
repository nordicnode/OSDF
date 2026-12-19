extends RefCounted
## Prompt 19.30 sole owner: food rights -- communal stores,
## personal provisions, seed reserve, eating entitlement.
## Cites 19.1 kitchen permissions/surface, 19.15/19.21/19.24
## seed cooking/transformation/provenance, 20.22 ownership
## fields, 14.36 transfer commit order. Restates none.
## Exact-classic evidence: genuine 0.47.05 interface.txt
## KITCHEN_COOK, KITCHEN_BREW, HOTKEY_KITCHEN_COOK_2/3/4,
## HOTKEY_STILL_BREW, ORDERS_GATHER_FOOD, ORDERS_MIXFOODS,
## BUILDJOB_CAGE_WATER; d_init SPECIFIC_SEED_CAP:200,
## FORTRESS_SEED_CAP:3000 (19.24). No genuine staging of
## scarce marked food across actor classes yet, so every
## entitlement cell interim candidate project-chosen
## non-classic behind VERIFY-33.14-food-entitlement-rights;
## consumers report PARTIAL naming it. No invented marker:
## kitchen/stocks surfaces stay exactly as 19.1/19.7 show.
const REGISTER_IDS := ["VERIFY-33.14-food-entitlement-rights"]
const OPEN_IDS := REGISTER_IDS
const LABEL := "candidate_interim_project_chosen_non_classic"
const CLASSES := ["communal_prepared", "communal_ingredient",
	"seed_reserve", "personal_provisions", "foreign_visitor",
	"prisoner_ration"]
const ACTORS := ["citizen", "child", "visitor", "prisoner",
	"pet", "livestock"]
const RIGHTS := ["eat", "drink", "cook", "brew", "haul",
	"forbid", "reserve", "feed_animal"]
# class -> [owner_kind, custodian, observable surface]
const CLASS_TABLE := {
	"communal_prepared": ["fortress", "fortress_stockpile",
		"stocks_white_19.7_kitchen_19.1_no_marker"],
	"communal_ingredient": ["fortress", "fortress_stockpile",
		"kitchen_categories_19.1_no_marker"],
	"seed_reserve": ["fortress_seed_reserve", "seed_stockpile",
		"food_stores_seeds_row_19.8_kitchen_seeds_19.1"],
	"personal_provisions": ["named_dwarf", "owner_possession",
		"stocks_red_others_property_19.7_no_new_marker"],
	"foreign_visitor": ["foreign_party", "visitor_possession",
		"stocks_red_others_property_19.7_no_new_marker"],
	"prisoner_ration": ["fortress_for_named_prisoner",
		"justice_custodian", "no_marker_ration_delivery_only"],
}
# Rights per class x actor, RIGHTS order. Personal/foreign
# rows are owner-identity rows: attempt() additionally
# requires actor id == owner id (or printed consent).
# Seed reserve is a PROPERTY RIGHT interim repaired:
# scarcity never overrides; cooking/eating/brewing refused
# for every actor, citizen haul/forbid/reserve only.
const RIGHTS_TABLE := {
	"communal_prepared": {
		"citizen": [true, true, false, false, true, true, false, true],
		"child": [true, true, false, false, true, false, false, false],
		"visitor": [true, true, false, false, false, false, false, false],
		"prisoner": [false, false, false, false, false, false, false, false],
		"pet": [false, false, false, false, false, false, false, false],
		"livestock": [false, false, false, false, false, false, false, false]},
	"communal_ingredient": {
		"citizen": [true, false, true, true, true, true, true, true],
		"child": [true, false, false, false, true, false, false, false],
		"visitor": [false, false, false, false, false, false, false, false],
		"prisoner": [false, false, false, false, false, false, false, false],
		"pet": [false, false, false, false, false, false, false, false],
		"livestock": [false, false, false, false, false, false, false, false]},
	"seed_reserve": {
		"citizen": [false, false, false, false, true, true, true, false],
		"child": [false, false, false, false, true, false, false, false],
		"visitor": [false, false, false, false, false, false, false, false],
		"prisoner": [false, false, false, false, false, false, false, false],
		"pet": [false, false, false, false, false, false, false, false],
		"livestock": [false, false, false, false, false, false, false, false]},
	"personal_provisions": {
		"citizen": [true, true, true, true, true, true, true, true],
		"child": [true, true, false, false, true, false, false, false],
		"visitor": [false, false, false, false, false, false, false, false],
		"prisoner": [false, false, false, false, false, false, false, false],
		"pet": [false, false, false, false, false, false, false, false],
		"livestock": [false, false, false, false, false, false, false, false]},
	"foreign_visitor": {
		"citizen": [false, false, false, false, false, false, false, false],
		"child": [false, false, false, false, false, false, false, false],
		"visitor": [true, true, false, false, true, true, true, false],
		"prisoner": [false, false, false, false, false, false, false, false],
		"pet": [false, false, false, false, false, false, false, false],
		"livestock": [false, false, false, false, false, false, false, false]},
	"prisoner_ration": {
		"citizen": [false, false, false, false, true, true, true, false],
		"child": [false, false, false, false, false, false, false, false],
		"visitor": [false, false, false, false, false, false, false, false],
		"prisoner": [true, true, false, false, false, false, false, false],
		"pet": [false, false, false, false, false, false, false, false],
		"livestock": [false, false, false, false, false, false, false, false]},
}
const UNABLE_WHY := {
	"prisoner": "custody_no_communal_access_ration_only",
	"pet": "no_entitlement_fed_by_citizen_or_vermin",
	"livestock": "no_entitlement_graze_or_fed_by_citizen",
	"visitor": "guest_entitlement_prepared_only",
	"child": "no_labour_cook_brew_forbid_reserve",
}
const HAZARDS := [
	["starving_eat_seed_reserve_end_planting",
		"repaired_seed_reserve_property_right_scarcity_no_override"],
	["personal_provisions_taken_by_hungry_first",
		"repaired_owner_only_refusal_theft_surface"],
	["prisoner_starves_beside_full_stores",
		"repaired_ration_entitlement_drawn_from_communal"],
	["visitor_eats_fortress_food_no_payment",
		"faithful_preserved_prepared_communal_guest_entitlement"],
]
const SCARCITY := [
	["last_portion_two_entitled", "earliest_claim_tick_then_lowest_actor_id_one_winner_14.36"],
	["starving_reaches_forbidden", "refusal_forbidden_no_scarcity_override"],
	["starving_reaches_foreign", "refusal_unlawful_taking_is_theft"],
	["starving_reaches_seed_reserve", "refusal_property_right_no_override"],
	["kitchen_hungry_hauler_same_tick", "one_printed_winner_commit_14.36_consumed_at_most_once"],
]

static func classify(food: Dictionary) -> String:
	if CLASSES.has(str(food.get("food_class", ""))):
		return str(food["food_class"])
	if bool(food.get("seed_reserve", false)):
		return "seed_reserve"
	if bool(food.get("prisoner_ration", false)):
		return "prisoner_ration"
	if str(food.get("faction", "")) not in ["", "fortress"]:
		return "foreign_visitor"
	if int(food.get("owner_id", 0)) != 0:
		return "personal_provisions"
	if str(food.get("kind", "")) in ["prepared_meal", "meal",
			"drink", "ale", "beer", "wine", "mead", "rum"]:
		return "communal_prepared"
	return "communal_ingredient"

static func rights(food_class: String, actor: String) -> Dictionary:
	if not CLASSES.has(food_class) or not ACTORS.has(actor):
		return {}
	var out: Dictionary = {}
	for i in RIGHTS.size():
		out[RIGHTS[i]] = bool(RIGHTS_TABLE[food_class][actor][i])
	return out

static func rows() -> Array:
	var out: Array = []
	for fc in CLASSES:
		for actor in ACTORS:
			var t: Array = CLASS_TABLE[fc]
			out.append({
				"food_class": fc, "actor_class": actor,
				"asset_class": "food",
				"owner_before": str(t[0]),
				"owner_after": str(t[0]),
				"possessor": "holder_never_owner_by_possession",
				"custodian": str(t[1]),
				"claimants": "entitled_actors_only_printed_row",
				"rights": rights(fc, actor),
				"transfer_trigger": "lawful_consumption_or_cook_commit",
				"transfer_moment": "commit_phase_14.36_title_to_eater_or_product",
				"dispute_state": "none_until_unlawful_taking",
				"resolution_trigger": "report_accusation_restitution_row",
				"observable": str(t[2]),
				"unable_why": str(UNABLE_WHY.get(actor, "")),
				"label": LABEL,
			})
	return out

static func attempt(food: Dictionary, actor: Dictionary,
		right: String) -> Dictionary:
	var fc := classify(food)
	var ac := str(actor.get("actor_class", "citizen"))
	if not RIGHTS.has(right) or not ACTORS.has(ac):
		return {"ok": false, "reason": "refused_unknown_right_or_actor",
			"food_class": fc}
	if bool(food.get("forbidden", false)) and right in [
			"eat", "drink", "cook", "brew", "feed_animal"]:
		return {"ok": false, "reason": "refused_forbidden",
			"food_class": fc, "theft_if_forced": true}
	if not bool(rights(fc, ac).get(right, false)):
		return {"ok": false,
			"reason": "refused_entitlement_" + fc + "_" + ac,
			"food_class": fc, "theft_if_forced": right in [
				"eat", "drink", "cook", "brew"]}
	# Owner-identity rows: personal only its owner, foreign
	# only its foreign holder; consent is the printed route
	# for cooking another's ingredients.
	if fc in ["personal_provisions", "foreign_visitor"]:
		var owner := int(food.get("owner_id", 0))
		if owner != 0 and int(actor.get("id", -1)) != owner \
				and not bool(actor.get("owner_consent", false)):
			return {"ok": false, "reason": "refused_not_owner_" + fc,
				"food_class": fc, "theft_if_forced": true}
	if fc == "prisoner_ration" and ac == "prisoner" \
			and int(food.get("prisoner_id", 0)) != 0 \
			and int(actor.get("id", -1)) != int(food["prisoner_id"]):
		return {"ok": false, "reason": "refused_other_prisoner_ration",
			"food_class": fc, "theft_if_forced": true}
	return {"ok": true, "reason": "lawful_entitlement",
		"food_class": fc,
		"title_passes": "at_consumption_commit_14.36" if right in [
			"eat", "drink"] else "unchanged_custody_only"}

# Last-portion contest: entitled eat/drink claims only,
# earliest claim tick then lowest actor id, one winner per
# portion, consumed at most once (14.36 cited).
static func contest(food: Dictionary, claims: Array,
		portions: int) -> Dictionary:
	var entitled: Array = []
	var refused: Array = []
	for c in claims:
		var r := attempt(food, c, str(c.get("right", "eat")))
		if r["ok"]:
			entitled.append(c)
		else:
			refused.append({"id": int(c.get("id", 0)),
				"reason": str(r["reason"])})
	entitled.sort_custom(func(a, b):
		if int(a.get("claim_tick", 0)) != int(b.get("claim_tick", 0)):
			return int(a.get("claim_tick", 0)) < int(b.get("claim_tick", 0))
		return int(a.get("id", 0)) < int(b.get("id", 0)))
	var winners: Array = []
	for i in mini(portions, entitled.size()):
		winners.append(int(entitled[i].get("id", 0)))
	return {"winners": winners, "refused": refused,
		"consumed": winners.size()}

# Ingredient title into product: communal stays communal,
# personal cooked by owner/consent stays personal, seed
# reserve and foreign never transform under fortress jobs.
static func transform_title(food: Dictionary,
		actor: Dictionary) -> Dictionary:
	var fc := classify(food)
	var r := attempt(food, actor, "cook")
	if not r["ok"]:
		return {"ok": false, "reason": str(r["reason"]),
			"product_class": ""}
	return {"ok": true, "reason": "lawful_cook",
		"product_class": "personal_provisions" if fc ==
			"personal_provisions" else "communal_prepared",
		"ingredient_owner_retains": "title_in_product" if fc ==
			"personal_provisions" else "none_communal"}

static func unlawful_taking(food: Dictionary,
		actor: Dictionary) -> Dictionary:
	return {"act": "theft", "food_class": classify(food),
		"actor_class": str(actor.get("actor_class", "")),
		"consequence": "report_accusation_entitlement_restitution",
		"observable": "report_residue_no_silent_eating_job",
		"label": LABEL}

static func validate() -> Array:
	var errs: Array = []
	if rows().size() != 36:
		errs.append("rows_not_36")
	for fc in CLASSES:
		for actor in ACTORS:
			if rights(fc, actor).size() != 8:
				errs.append("rights_" + fc + "_" + actor)
	if HAZARDS.size() != 4 or SCARCITY.size() != 5:
		errs.append("hazard_scarcity_count")
	return errs
