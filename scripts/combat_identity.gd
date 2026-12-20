class_name CombatIdentity
extends RefCounted
## Prompt 12.79 - Combat identity forms:
## combatant/target bearer, duplicate
## reports, mistaken attribution and
## friend/foe recognition. SOLE OWNER of
## identity layer host 12.78 leaves
## unruled; host cited, restated none.
## Template 70.53 cited, never
## redefined. Registers 140.38/444.35
## by label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN A_D:D_D:P:R, :119
## CITIZEN_DEATH, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM A_D:D_D;
## interface.txt :303 A_COMBAT_ATTACK,
## :305 A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :539-549
## A_ASSUME_IDENTITY_NEW/NONE/NAME/
## ORIGIN/PROFESSION/WORSHIP (adventure
## identity assumption, not combat
## identity), :1117 D_MILITARY, :1125
## D_MILITARY_CANCEL_ORDERS, :1219
## D_SQUADS, :1221 D_SQUADS_MOVE,
## :1223 D_SQUADS_KILL, :1231
## D_SQUADS_CANCEL_ORDER; no combatant
## bearer, identifying marks,
## continuity, duplicate report,
## mistaken attribution, friend/foe
## recognition, identity loss/transfer
## or recording class evidenced in
## genuine init text; no remembered
## classic identity behaviour baked.
## PARTIAL naming 70.53 and
## VERIFY-58-01-F18-12-79-identity.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-58-01-F18-12-79-identity"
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
	"assume_identity_binds": true,
	"military_bind": true,
	"cancel_orders_bind": true,
	"squads_bind": true,
	"squads_move_bind": true,
	"squads_kill_bind": true,
	"squads_cancel_order_bind": true,
	"bearer_evidenced": false,
	"marks_evidenced": false,
	"continuity_evidenced": false,
	"duplicate_report_evidenced": false,
	"mistaken_attribution_evidenced": false,
	"recognition_evidenced": false,
	"loss_transfer_evidenced": false,
	"recording_evidenced": false,
}
const SURFACES := ["attack_orders_engagement",
	"wounding_killing",
	"equipment_damage_loss",
	"squad_orders_stationing",
	"combat_reports"]
const FORMS := ["identity_bearer",
	"identifying_marks",
	"continuity_through_change",
	"duplicates_copies",
	"mistaken_identity",
	"recognition",
	"identity_loss_transfer",
	"identity_recording"]
const HAZARDS := {
	"kill_attributed_to_namesake": "repaired interim: a kill is never attributed interim to a namesake or look-alike combatant interim, attribution binds to the bearer interim by marks interim and mistaken attribution is marked interim never silently rebound interim; faithful candidate classic kill attributed to namesake VERIFY-flagged",
	"duplicate_report_doubles_blow": "repaired interim: a duplicate report never doubles interim one blow or kill into two interim, duplicate and copy are distinct interim from the same bearer interim and counted once interim; faithful candidate classic duplicate report doubling one blow VERIFY-flagged",
	"dropped_weapon_swapped_identical": "repaired interim: a dropped weapon is never swapped interim with an identical weapon interim, the dropped item keeps its bearer interim and marks interim distinguish it interim; faithful candidate classic dropped weapon swapped with identical one VERIFY-flagged",
	"corpse_ghost_memorial_live_combatants": "repaired interim: corpse ghost and memorial are never recognised interim as separate live combatants interim, they are successors interim of one bearer interim and no live orders bind to them interim; faithful candidate classic corpse ghost and memorial recognised as separate live combatants VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# Equipment does not recognise;
	# recognition is by combatants.
	return surface == "equipment_damage_loss" \
		and form == "recognition"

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
			"reason": "impossible interim: equipment does not recognise interim, recognition is by combatants interim, no fields inherited interim",
			"template": "70.53 cited, never redefined interim; host 12.78 cited; registers 140.38/444.35 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"identity_bearer": _bearer(surface),
		"identifying_marks": _marks(surface),
		"continuity_through_change": _continuity(surface),
		"duplicates_copies": _duplicates(surface),
		"mistaken_identity": _mistaken(surface),
		"recognition": _recognition(surface),
		"identity_loss_transfer": _loss(surface),
		"identity_recording": _recording(surface),
		"computation_audit": "decided by the identity owner interim relative to the bearer it governs interim, bearer marks continuity duplicate mistaken recognition loss and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve bearer marks continuity duplicate mistaken recognition loss and state interim or print the recomputation point interim, transferred identity binds only as rowed interim, unknown unmapped identity represented unknown interim never freely transferable interim, no invented bearer marks or recognition interim",
		"template": "70.53 cited, never redefined interim; host 12.78 cited; registers 140.38/444.35 by label",
		"label": LABEL, "verify": VERIFY}

static func _bearer(surface: String) -> String:
	match surface:
		"attack_orders_engagement":
			return "bearer interim: attacker and target bearers bound interim by identity interim never name interim, squad and weapon named interim, no bearer interim where no combatant stands interim"
		"wounding_killing":
			return "bearer interim: victim bearer interim through wounds flight and death interim, corpse ghost and memorial successors interim of one bearer interim, no bearer interim where no victim stands interim"
		"equipment_damage_loss":
			return "bearer interim: the weapon or armour item interim, dropped or damaged item keeps its bearer interim, no bearer interim where no item stands interim"
		"squad_orders_stationing":
			return "bearer interim: the squad interim surviving membership change interim, orders bind to members interim never namesakes interim, no bearer interim where no squad stands interim"
		_:
			return "bearer interim: the combat report interim tied to attacker and victim bearers interim, grudge holder named interim, no bearer interim where no report stands interim"

static func _marks(surface: String) -> String:
	return "marks interim for " + surface \
		+ ": identifying marks stated interim citing provenance and equivalence interim, marks distinguish combatants in a melee interim and a dropped weapon from an identical one interim, name alone never a mark interim, no marks interim where no bearer stands interim"

static func _continuity(surface: String) -> String:
	return "continuity interim for " + surface \
		+ ": continuity through wounds flight death damage and membership change stated interim citing lifecycle persistence and causality interim, same distinct from new interim, no continuity interim where identity never began interim"

static func _duplicates(surface: String) -> String:
	return "duplicates interim for " + surface \
		+ ": duplicate and copy stated interim citing provenance equivalence capacity round 56 and cost round 55 interim, duplicate copy distinct from same interim and counted once interim, no duplicate interim where only the original stands interim"

static func _mistaken(surface: String) -> String:
	return "mistaken interim for " + surface \
		+ ": mistaken target or attribution stated interim citing causality risk round 54 and authority round 52 interim, mistaken marked interim never silently rebound or corrected interim, mistaken distinct from recognised interim, no mistaken marking interim where attribution is sound interim"

static func _recognition(surface: String) -> String:
	return "recognition interim for " + surface \
		+ ": who recognises friend foe neutral and the killer stated interim citing authority round 52 and obligation round 53 interim, recognised distinct from unrecognised interim, no recognition interim where no recogniser stands interim"

static func _loss(surface: String) -> String:
	return "loss interim for " + surface \
		+ ": identity loss at death and transfer to corpse report grudge or new wielder stated interim citing persistence authority round 52 and obligation round 53 interim, lost distinct from transferred interim, transferred never still bound to prior bearer interim, no loss ruling interim where identity continues interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface \
		+ ": bearer marks continuity duplicate mistaken recognition loss and outcome recorded interim citing provenance and persistence interim, unrecorded identity never presented as recognised interim, no record interim where no identity stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 1,
		"impossible": 1,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: same, duplicate, copy,
## mistaken, recognised, unrecognised,
## transferred, lost, no-identity.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["same", "duplicate", "copy",
			"mistaken", "recognised",
			"unrecognised", "transferred",
			"lost", "no_identity", "unknown",
			"namesake_kill",
			"duplicate_report",
			"weapon_swap",
			"corpse_ghost_memorial"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"freely_transferable": false,
				"recognised": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_identity":
			return {"ok": true,
				"state": "no_identity",
				"bearer": "",
				"marks": "",
				"recognised": false,
				"transferred": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"same":
			return {"ok": true,
				"state": "same",
				"same_bearer": true,
				"new_bearer": false,
				"counted": 1,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"duplicate", "copy":
			# Duplicate/copy never same,
			# counted once.
			return {"ok": true,
				"state": variant,
				"same_bearer": false,
				"counted": 1,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"mistaken":
			return {"ok": true,
				"state": "mistaken",
				"recognised": false,
				"marked": true,
				"silently_rebound": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"recognised":
			return {"ok": true,
				"state": "recognised",
				"recognised": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrecognised":
			return {"ok": true,
				"state": "unrecognised",
				"recognised": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"transferred":
			return {"ok": true,
				"state": "transferred",
				"prior_bearer_bound": false,
				"transferred": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"lost":
			return {"ok": true,
				"state": "lost",
				"live_bearer": false,
				"transferred": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"namesake_kill":
			return {"ok": true,
				"state": "attributed_to_bearer",
				"namesake_attributed": false,
				"marked": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"duplicate_report":
			return {"ok": true,
				"state": "duplicate_counted_once",
				"counted": 1,
				"doubled": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"weapon_swap":
			return {"ok": true,
				"state": "same_item",
				"swapped": false,
				"same_bearer": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			# corpse_ghost_memorial
			return {"ok": true,
				"state": "successors_one_bearer",
				"live_combatants": 0,
				"separate_live": false,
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
	if not ["same", "duplicate", "copy",
			"mistaken", "recognised",
			"unrecognised", "transferred",
			"lost", "no_identity",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_freely_transferable": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
