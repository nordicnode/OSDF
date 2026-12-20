class_name CombatProvenance
extends RefCounted
## Prompt 12.69 - Combat provenance
## forms: wound/deed attribution,
## weapon derivation and inherited
## enmity. SOLE OWNER of the
## provenance layer host 12.68
## leaves unruled; host cited,
## restated none. Template 70.43
## cited, never redefined.
## Registers 140.28/444.25 by
## label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :99 MADE_ARTIFACT BOX:P:R,
## :100 NAMED_ARTIFACT BOX:P:R,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :119 CITIZEN_DEATH A_D:D_D:UCR_A,
## :134 EXHAUSTION A_D:UCR_A,
## :135 PAIN_KO A_D:UCR_A,
## :143 MARTIAL_TRANCE A_D:D_D,
## :145/:146 NIGHT_ATTACK_STARTS/
## ENDS BOX, :159 UNDEAD_ATTACK
## BOX:P:R; interface.txt :303
## A_COMBAT_ATTACK, :509
## CHARGE_ATTACK, :1117 D_MILITARY,
## :1223 D_SQUADS_KILL.
## No origin, derivation chain,
## source attribution, copied
## versus original, inherited
## versus acquired, provenance
## loss/forgery or lineage
## persistence class evidenced in
## genuine init text; no grudge,
## provenance, forged or maker
## token in init text; no
## remembered classic provenance
## behaviour baked.
## PARTIAL naming 70.43 and
## VERIFY-48.18-12-69-provenance.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-48.18-12-69-provenance"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"made_artifact_token": true,
	"named_artifact_token": true,
	"megabeast_arrival_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"combat_attack_bind": true,
	"charge_attack_bind": true,
	"military_bind": true,
	"squads_kill_bind": true,
	"origin_form_evidenced": false,
	"derivation_chain_evidenced": false,
	"source_attribution_evidenced": false,
	"copied_vs_original_evidenced": false,
	"inherited_vs_acquired_evidenced": false,
	"loss_forgery_evidenced": false,
	"lineage_persistence_evidenced": false,
}
const SURFACES := ["attack_resolution",
	"wound_application",
	"equipment_breakage",
	"death_corpse_creation",
	"squad_orders"]
const FORMS := ["origin_derivation",
	"source_attribution",
	"copied_vs_original",
	"inherited_vs_acquired",
	"loss_forgery",
	"lineage_persistence"]
const REACHABLE := {
	"attack_resolution": ["origin_derivation",
		"source_attribution",
		"copied_vs_original",
		"inherited_vs_acquired",
		"loss_forgery",
		"lineage_persistence"],
	"wound_application": ["origin_derivation",
		"source_attribution",
		"inherited_vs_acquired",
		"loss_forgery",
		"lineage_persistence"],
	"equipment_breakage": ["origin_derivation",
		"source_attribution",
		"inherited_vs_acquired",
		"loss_forgery",
		"lineage_persistence"],
	"death_corpse_creation": [
		"origin_derivation",
		"source_attribution",
		"copied_vs_original",
		"inherited_vs_acquired",
		"loss_forgery",
		"lineage_persistence"],
	"squad_orders": ["origin_derivation",
		"source_attribution",
		"copied_vs_original",
		"inherited_vs_acquired",
		"loss_forgery",
		"lineage_persistence"],
}
const HAZARDS := {
	"forged_kill_claim_accepted": "repaired interim: a forged kill claim is detected against the derivation chain interim and never credited as genuine interim, forgery surfaced interim; faithful candidate classic forged claim accepted VERIFY-flagged",
	"copied_report_as_original": "repaired interim: a copied combat report carries copy status and generation interim and never presents as the original interim; faithful candidate classic copy indistinguishable from original VERIFY-flagged",
	"inherited_enmity_conflated": "repaired interim: inherited enmity names its inheritance source and generation interim, distinct from enmity acquired by witnessed events interim, never merged interim; faithful candidate classic inherited and acquired conflated VERIFY-flagged",
	"attribution_lost_across_save_legends": "repaired interim: wound and corpse provenance keeps attacker weapon maker and order attribution across save and legends interim, rowed loss represented as loss interim never unknown or silent continuity interim; faithful candidate classic attribution lost across save or legends VERIFY-flagged",
}

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var reach: bool = REACHABLE[surface].has(form)
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": reach,
		"impossible": not reach,
		"thing_provenance_classes": _classes(surface, reach),
		"origin_originator": _origin(surface, reach),
		"derivation_chain": _chain(surface, reach),
		"copied_vs_original": _copied(surface, form, reach),
		"inherited_vs_acquired": _inherited(surface, form, reach),
		"loss_forgery_detection": _loss(surface, reach),
		"lineage_persistence": _persist(surface, reach),
		"unknown_unattributable": _unknown(surface, reach),
		"template": "70.43 cited, never redefined interim; host 12.68 cited; registers 140.28/444.25 by label",
		"label": LABEL, "verify": VERIFY}

static func _classes(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no thing or provenance class inherited interim"
	match surface:
		"attack_resolution":
			return "thing the blow interim, identities attacker defender weapon maker order interim, provenance classes origin derivation attribution interim"
		"wound_application":
			return "thing the wound interim, identities attack weapon target part interim, provenance classes derivation inherited acquired interim"
		"equipment_breakage":
			return "thing the damaged or broken item interim, identities item maker owner breaker interim, provenance classes maker lineage damage attribution interim"
		"death_corpse_creation":
			return "thing the corpse and death record interim, identities creature killer weapon order interim, provenance classes killing derivation credit interim"
		_:
			return "thing the squad order interim, identities squad order source member interim, provenance classes order provenance initiative interim"

static func _origin(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no origin event inherited interim"
	match surface:
		"attack_resolution":
			return "origin event the committed blow interim, originator the attacker interim, weapon and its maker and any directing order named interim, credit never floats unattributed interim"
		"wound_application":
			return "origin event the specific attack interim, originator attacker and weapon interim, wound derived from that attack alone interim"
		"equipment_breakage":
			return "origin event the causing attack interim, damage originator the breaker interim, prior maker and ownership lineage stated beside interim never overwritten interim"
		"death_corpse_creation":
			return "origin event the killing blow interim, originator killer weapon and order interim or explicit unknown where unattributable interim"
		_:
			return "origin event the order issuance interim, originator the order source interim, member actions derive from it interim"

static func _chain(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no derivation chain inherited interim"
	match surface:
		"attack_resolution":
			return "derivation chain order through attacker and weapon to effect interim, each step with its source interim, a missing step named interim never skipped silently interim"
		"wound_application":
			return "derivation chain attack to wound interim, later infection treatment decay are separate acquired steps interim each with its own source interim"
		"equipment_breakage":
			return "derivation chain maker to owner to breaker interim, maker attribution and breaker attribution distinct steps interim"
		"death_corpse_creation":
			return "derivation chain killing derivation to corpse and death record interim, killer weapon order preserved interim"
		_:
			return "derivation chain order source to squad to member action interim, individual initiative an acquired step distinct from the inherited order interim"

static func _copied(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: no copy distinction inherited interim, copied never merged with original interim"
	if form != "copied_vs_original":
		return "copied versus original interim: originals and copies distinct interim, copy generation stated interim where a copy exists interim"
	match surface:
		"attack_resolution":
			return "copied interim: a copied combat report carries copy status and generation interim, never presented as the original interim"
		"death_corpse_creation":
			return "copied interim: a copied death record or kill claim carries copy status interim, credit follows the original derivation interim"
		_:
			return "copied interim: a copied order record carries copy status and generation interim, authority follows the original order interim"

static func _inherited(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no inherited source inherited interim"
	if form != "inherited_vs_acquired":
		return "inherited versus acquired interim: inherited state names its inheritance source interim, acquired state names its acquiring event interim, never merged interim"
	match surface:
		"wound_application":
			return "inherited interim: what the wound inherits from its derivation interim distinct from infection treatment decay acquired later interim"
		"squad_orders":
			return "inherited interim: the order is inherited by members interim, individual initiative is acquired interim, enmity inherited from a named source and generation interim distinct from enmity acquired by witnessed events interim"
		_:
			return "inherited interim: inherited enmity and grudges name inheritance source and generation interim, distinct from acquired enmity interim, forged attribution distinct from genuine descent interim"

static func _loss(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no loss or forgery surface inherited interim"
	return "loss and forgery interim: provenance loss points named interim, forged kill claims and forged attribution detected against the derivation chain interim and never credited interim, loss distinct from unknown provenance interim, interim never presented as classic interim"

static func _persist(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no lineage persistence inherited interim"
	return "lineage persistence interim: save load retire transform transfer mode-transfer preserve exactly the rowed lineage interim, legends keep killer weapon maker order attribution interim, rowed loss represented as loss interim never unknown or silent continuity interim, ungranted outcomes not invented at boundaries interim"

static func _unknown(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no unknown representation inherited interim"
	return "unknown interim: unattributable provenance represented as explicit unknown interim, never back-filled from resemblance interim, unknown distinct from loss interim and from no provenance interim"

static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		reach += REACHABLE[s].size()
	return {"rows": SURFACES.size() \
			* FORMS.size(),
		"reachable": reach,
		"impossible": SURFACES.size() \
			* FORMS.size() - reach,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: original, copied,
## inherited, acquired, forged and
## provenance-lost cases.
static func attribute_blow(order: String,
		attacker: String, weapon: String,
		maker: String) -> Dictionary:
	if attacker.is_empty() or weapon.is_empty():
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true,
		"chain": [order, attacker, weapon,
			maker],
		"order": order if not order.is_empty() \
			else "unknown",
		"attacker": attacker, "weapon": weapon,
		"maker": maker if not maker.is_empty() \
			else "unknown",
		"unattributed": false,
		"label": LABEL, "verify": VERIFY}

static func wound_derivation(
		attack_id: String,
		later: String) -> Dictionary:
	if attack_id.is_empty():
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "attack": attack_id,
		"inherited": "wound from " + attack_id,
		"acquired": later if not later.is_empty() \
			else "none",
		"merged": false,
		"label": LABEL, "verify": VERIFY}

static func equipment_damage(maker: String,
		owner: String, breaker: String) \
		-> Dictionary:
	if breaker.is_empty():
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true,
		"maker": maker if not maker.is_empty() \
			else "unknown",
		"owner": owner, "breaker": breaker,
		"maker_overwritten": false,
		"label": LABEL, "verify": VERIFY}

static func death_record(killer: String,
		weapon: String, order: String) \
		-> Dictionary:
	return {"ok": true,
		"killer": killer if not killer.is_empty() \
			else "unknown",
		"weapon": weapon if not weapon.is_empty() \
			else "unknown",
		"order": order if not order.is_empty() \
			else "unknown",
		"explicit_unknown": killer.is_empty(),
		"label": LABEL, "verify": VERIFY}

static func enmity(kind: String,
		source: String, generation: int) \
		-> Dictionary:
	if kind == "inherited":
		if source.is_empty() or generation < 1:
			return {"ok": false, "label": LABEL,
				"verify": VERIFY}
		return {"ok": true, "kind": kind,
			"source": source,
			"generation": generation,
			"merged": false,
			"label": LABEL, "verify": VERIFY}
	if kind == "acquired":
		if source.is_empty():
			return {"ok": false, "label": LABEL,
				"verify": VERIFY}
		return {"ok": true, "kind": kind,
			"witnessed_event": source,
			"generation": 0, "merged": false,
			"label": LABEL, "verify": VERIFY}
	return {"ok": false, "label": LABEL,
		"verify": VERIFY}

static func report_status(original: bool,
		generation: int, forged: bool) \
		-> Dictionary:
	if forged:
		return {"ok": true, "credited": false,
			"detected": true, "surfaced": true,
			"presented_as_original": false,
			"label": LABEL, "verify": VERIFY}
	if original:
		return {"ok": true, "credited": true,
			"copy": false, "generation": 0,
			"presented_as_original": true,
			"label": LABEL, "verify": VERIFY}
	if generation < 1:
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "credited": true,
		"copy": true, "generation": generation,
		"presented_as_original": false,
		"label": LABEL, "verify": VERIFY}

static func persist_lineage(boundary: String,
		lost: bool) -> Dictionary:
	if not ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer", "legends"].has(
			boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": not lost,
		"represented_as": "loss" if lost \
			else "lineage",
		"unknown": false,
		"silent_continuity": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
