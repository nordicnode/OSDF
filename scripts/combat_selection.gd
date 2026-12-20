class_name CombatSelection
extends RefCounted
## Prompt 12.71 - Combat selection
## forms: target/weapon candidate
## pools, engagement eligibility
## and threat ranking. SOLE OWNER
## of the selection layer host
## 12.70 leaves unruled; host
## cited, restated none. Template
## 70.45 cited, never redefined.
## Registers 140.30/444.27 by
## label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :119 CITIZEN_DEATH A_D:D_D:UCR_A,
## :134 EXHAUSTION A_D:UCR_A,
## :135 PAIN_KO A_D:UCR_A,
## :143 MARTIAL_TRANCE A_D:D_D,
## :145/:146 NIGHT_ATTACK_STARTS/
## ENDS BOX, :159 UNDEAD_ATTACK
## BOX:P:R; interface.txt :303
## A_COMBAT_ATTACK, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :1207
## D_MILITARY_ADD_WEAPON, :1223
## D_SQUADS_KILL, :1225
## D_SQUADS_KILL_LIST, :1227
## D_SQUADS_KILL_RECT. No candidate
## pool, eligibility filter order,
## ranking criteria or weights,
## tie-breaking, exclusion kind or
## selection persistence class
## evidenced in genuine init text;
## no candidate, eligibility,
## ranking or tie-break token in
## init text beyond the noble
## candidate bind; no remembered
## classic selection behaviour
## baked.
## PARTIAL naming 70.45 and
## VERIFY-50.18-12-71-selection.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-50.18-12-71-selection"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"combat_attack_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"add_weapon_bind": true,
	"squads_kill_bind": true,
	"squads_kill_list_bind": true,
	"squads_kill_rect_bind": true,
	"candidate_pool_evidenced": false,
	"eligibility_filter_evidenced": false,
	"ranking_criteria_evidenced": false,
	"tie_breaking_evidenced": false,
	"exclusion_kind_evidenced": false,
	"selection_persistence_evidenced": false,
}
const SURFACES := ["target_acquisition",
	"attack_weapon_choice",
	"body_part_selection",
	"fleeing_pursuit"]
const FORMS := ["pool_definition_timing",
	"eligibility_filters",
	"ranking_criteria",
	"tie_breaking",
	"exclusion_kind",
	"persistence_reselection"]
const HAZARDS := {
	"ally_noncombatant_invisible_targeted": "repaired interim: an ally non-combatant or invisible opponent is hard-filtered out of the pool interim and never silently targeted interim; faithful candidate classic ally non-combatant or invisible opponent silently targeted VERIFY-flagged",
	"unwieldable_unreachable_chosen": "repaired interim: an unwieldable weapon or unreachable body part is ineligible interim and passed over interim, never silently chosen interim; faithful candidate classic unwieldable weapon or unreachable part silently chosen VERIFY-flagged",
	"tie_breaks_by_iteration": "repaired interim: exact threat ties break by stated deterministic candidate identity interim, never by iteration order interim, and any random draw would cite round 38 interim; faithful candidate classic ties breaking by iteration order VERIFY-flagged",
	"target_churns_unruled": "repaired interim: a selected target persists sticky interim until a rowed invalidation trigger interim, never persisting past invalidation or churning each tick interim; faithful candidate classic unruled persistence or churn VERIFY-flagged",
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
		"selection_site_chooser": _site(surface),
		"candidate_pool_timing": _pool(surface),
		"eligibility_filters_order": _filters(surface),
		"ranking_criteria_weights": _rank(surface),
		"tie_breaking": _tie(surface),
		"exclusion_kinds_release": _excl(surface),
		"empty_pool_outcome": _empty(surface),
		"persistence_invalidation": _persist(surface),
		"unknown_unrankable": _unknown(surface),
		"template": "70.45 cited, never redefined interim; host 12.70 cited; registers 140.30/444.27 by label",
		"label": LABEL, "verify": VERIFY}

static func _site(surface: String) -> String:
	match surface:
		"target_acquisition":
			return "selection site target acquisition interim, chooser the combatant interim, markers combatant opponent range visibility engagement threat interim"
		"attack_weapon_choice":
			return "selection site attack and weapon choice interim, chooser the combatant interim, markers weapon attack grip skill ammunition interim"
		"body_part_selection":
			return "selection site body-part selection interim, chooser the attacker interim, markers body part armour reachability interim"
		_:
			return "selection site fleeing and pursuit interim, chooser the pursuer or fleeing combatant interim, markers opponent flight range threat pursuit interim"

static func _pool(surface: String) -> String:
	match surface:
		"target_acquisition":
			return "candidate pool interim: opponents known to the combatant enter interim, live timing re-evaluated per tick interim, pool entry on becoming known interim and exit on death flight or loss of knowledge interim, snapshot never frozen past its tick interim"
		"attack_weapon_choice":
			return "candidate pool interim: wieldable available weapons and attacks enter interim, live timing at each attack interim, entry on grasp or availability interim and exit on drop breakage or ammunition exhaustion interim"
		"body_part_selection":
			return "candidate pool interim: body parts of the selected opponent enter interim, live timing at each attack interim, entry while present interim and exit when missing interim"
		_:
			return "candidate pool interim: fleeing opponents known to the pursuer enter interim, live timing per tick interim, exit on escape death or loss of knowledge interim"

static func _filters(surface: String) -> String:
	match surface:
		"target_acquisition":
			return "eligibility filters interim, hard in order allegiance not ally, combatant not non-combatant, visible or otherwise known citing round 40, reachable, in range interim; already-engaged is a soft filter interim deprioritising but never excluding interim; facts consulted only as entitled interim"
		"attack_weapon_choice":
			return "eligibility filters interim, hard in order wieldable grip, available not dropped or broken, ammunition present where the attack needs it interim; skill and material are soft ranking inputs interim never hard exclusions interim"
		"body_part_selection":
			return "eligibility filters interim, hard in order part present not missing, reachable interim; armoured is a soft filter interim deprioritising interim, an ineligible top-ranked part is passed over interim never chosen interim"
		_:
			return "eligibility filters interim, hard in order opponent fleeing or engaged, known citing round 40, reachable interim; range is soft for pursuit interim, hard for striking interim"

static func _rank(surface: String) -> String:
	match surface:
		"target_acquisition":
			return "ranking interim: threat descending first interim, distance ascending second interim, total order once tie-breaking applies interim, weights stated interim never iteration accident interim"
		"attack_weapon_choice":
			return "ranking interim: expected effectiveness descending interim combining weapon material quality and skill interim, ammunition cost ascending second interim, total order once tie-breaking applies interim"
		"body_part_selection":
			return "ranking interim: vulnerability descending interim, armour coverage ascending second interim, total order once tie-breaking applies interim"
		_:
			return "ranking interim: threat descending first interim, distance ascending second interim, a fleeing opponent never outranks an engaging one on distance alone interim"

static func _tie(surface: String) -> String:
	return "tie-breaking interim for " + surface \
		+ ": exact ties break by stated deterministic candidate identity ascending interim, never by iteration order interim, no random draw interim and any future draw cites round 38 interim, tied distinct from clear-winner interim"

static func _excl(surface: String) -> String:
	match surface:
		"target_acquisition":
			return "exclusion interim: deferred until known interim, reserved or claimed by another combatant deprioritised interim never silently stolen interim, permanent for allies and non-combatants interim, release on death flight or claim lapse interim, excluded distinct from available interim"
		"attack_weapon_choice":
			return "exclusion interim: deferred while ungrasped interim, claimed while wielded by another interim, permanent while broken interim, release on grasp repair or drop interim"
		"body_part_selection":
			return "exclusion interim: deferred while unreachable interim, permanent while missing interim, release when reachable again interim, armoured never excluded only deprioritised interim"
		_:
			return "exclusion interim: deferred while unknown interim, permanent on escape or death interim, release never for escaped interim, a fled opponent re-enters only as a fresh pool entry interim"

static func _empty(surface: String) -> String:
	return "empty-pool outcome interim for " + surface \
		+ ": no eligible candidate means no selection interim, no invented opponent weapon attack or body part interim, empty-pool distinct from single-candidate interim, combatant idles or holds interim per orders interim"

static func _persist(surface: String) -> String:
	match surface:
		"target_acquisition":
			return "persistence interim: selected target sticky interim until invalidation by death flight out of range or a higher-threat entrant interim, churn bound one switch per invalidation interim, focus-fire and switching ruled interim, save load retire transform transfer mode-transfer preserve selection and exclusion exactly as rowed interim or print the invalidation point interim"
		"attack_weapon_choice":
			return "persistence interim: weapon choice re-selected at each attack interim, sticky within one attack interim, invalidation by drop breakage or ammunition exhaustion interim, save load retire transform transfer mode-transfer preserve pool and ranking interim"
		"body_part_selection":
			return "persistence interim: body part re-selected at each attack interim, never sticky across attacks interim, invalidation by part missing or unreachable interim, save load retire transform transfer mode-transfer preserve ranking interim"
		_:
			return "persistence interim: pursuit target sticky interim until escape death or loss of knowledge interim, re-selection only on invalidation interim, churn bound one switch per invalidation interim, save load retire transform transfer mode-transfer preserve pursuit selection interim"

static func _unknown(surface: String) -> String:
	return "unknown interim for " + surface \
		+ ": unknown opponents weapons or parts stay unrankable interim, listed as unknown interim never ranked interim, never presented as eligible available or clear-winner interim, interim never presented as classic interim"

static func census() -> Dictionary:
	return {"rows": SURFACES.size() \
			* FORMS.size(),
		"reachable": SURFACES.size() \
			* FORMS.size(),
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: empty, single,
## clear-winner, exact-tie,
## ineligible-top-ranked,
## excluded/reserved and
## death/flight invalidation pools.
## Candidate: {id, eligible, excluded,
## unknown, threat, distance}.
static func select(candidates: Array) \
		-> Dictionary:
	var ranked: Array = []
	var unrankable: Array = []
	for c in candidates:
		if bool(c.get("unknown", false)):
			unrankable.append(c["id"])
			continue
		if not bool(c.get("eligible", false)):
			continue
		if bool(c.get("excluded", false)):
			continue
		ranked.append(c)
	ranked.sort_custom(func(a, b):
		if int(a["threat"]) != int(b["threat"]):
			return int(a["threat"]) \
				> int(b["threat"])
		if int(a["distance"]) \
				!= int(b["distance"]):
			return int(a["distance"]) \
				< int(b["distance"])
		return String(a["id"]) \
			< String(b["id"]))
	if ranked.is_empty():
		return {"ok": true, "selected": "",
			"empty_pool": true,
			"invented": false,
			"unrankable": unrankable,
			"label": LABEL, "verify": VERIFY}
	var tied := false
	if ranked.size() > 1:
		tied = int(ranked[0]["threat"]) \
			== int(ranked[1]["threat"]) \
			and int(ranked[0]["distance"]) \
			== int(ranked[1]["distance"])
	return {"ok": true,
		"selected": ranked[0]["id"],
		"empty_pool": false,
		"single": ranked.size() == 1,
		"tied": tied,
		"clear_winner": not tied,
		"ranked_count": ranked.size(),
		"unrankable": unrankable,
		"invented": false,
		"label": LABEL, "verify": VERIFY}

static func eligibility(c: Dictionary) \
		-> Dictionary:
	# Hard filters in stated order.
	for f in ["ally", "non_combatant",
			"invisible", "unreachable",
			"out_of_range", "unwieldable",
			"missing_part"]:
		if bool(c.get(f, false)):
			return {"ok": true,
				"eligible": false,
				"failed_filter": f,
				"label": LABEL,
				"verify": VERIFY}
	return {"ok": true, "eligible": true,
		"failed_filter": "",
		"soft_deprioritised":
			bool(c.get("already_engaged", false))
			or bool(c.get("armoured", false)),
		"label": LABEL, "verify": VERIFY}

static func exclusion(kind: String) \
		-> Dictionary:
	match kind:
		"deferred":
			return {"ok": true, "kind": kind,
				"available": false,
				"release": "when known reachable or grasped interim",
				"label": LABEL,
				"verify": VERIFY}
		"reserved", "claimed":
			return {"ok": true, "kind": kind,
				"available": false,
				"release": "on death flight or claim lapse interim",
				"label": LABEL,
				"verify": VERIFY}
		"permanent":
			return {"ok": true, "kind": kind,
				"available": false,
				"release": "never interim, fresh entry only interim",
				"label": LABEL,
				"verify": VERIFY}
		"available":
			return {"ok": true, "kind": kind,
				"available": true,
				"release": "not excluded interim",
				"label": LABEL,
				"verify": VERIFY}
	return {"ok": false, "label": LABEL,
		"verify": VERIFY}

static func persistence(current: String,
		event: String) -> Dictionary:
	if current.is_empty():
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if event in ["death", "flight",
			"out_of_range",
			"higher_threat_entrant",
			"escape", "loss_of_knowledge",
			"drop", "breakage",
			"ammunition_exhaustion"]:
		return {"ok": true,
			"current": current,
			"event": event,
			"invalidated": true,
			"reselect": true,
			"churn_bound": 1,
			"label": LABEL, "verify": VERIFY}
	if event == "none":
		return {"ok": true,
			"current": current,
			"event": event,
			"invalidated": false,
			"reselect": false,
			"sticky": true,
			"label": LABEL, "verify": VERIFY}
	return {"ok": false, "label": LABEL,
		"verify": VERIFY}

static func persist_boundary(
		boundary: String,
		invalidated: bool) -> Dictionary:
	if not ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": not invalidated,
		"represented_as": "invalidated" \
			if invalidated else "selection",
		"unknown_ranked": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
