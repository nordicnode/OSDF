class_name CombatAuthority
extends RefCounted
## Prompt 12.73 - Combat authority
## forms: who may order attack/kill,
## squad command authority, refusal
## and override in combat. SOLE OWNER
## of authority layer host 12.72
## leaves unruled; host cited,
## restated none. Template 70.47
## cited, never redefined. Registers
## 140.32/444.29 by label only.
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
## D_MILITARY_CANCEL_ORDERS, :1219
## D_SQUADS, :1221 D_SQUADS_MOVE,
## :1223 D_SQUADS_KILL, :1225
## D_SQUADS_KILL_LIST, :1227
## D_SQUADS_KILL_RECT, :1231
## D_SQUADS_CANCEL_ORDER.
## No authority holder/source/scope,
## grant/delegation/revocation,
## contested-control, override/refusal
## or transfer-on-death/absence class
## evidenced in genuine init text;
## no authority/refusal/override/
## delegation/revocation/contested
## token in init text; no remembered
## classic authority behaviour baked.
## PARTIAL naming 70.47 and
## VERIFY-52.18-12-73-authority.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-52.18-12-73-authority"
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
	"squads_bind": true,
	"squads_move_bind": true,
	"squads_kill_bind": true,
	"squads_kill_list_bind": true,
	"squads_kill_rect_bind": true,
	"squads_cancel_order_bind": true,
	"holder_source_scope_evidenced": false,
	"grant_delegation_revocation_evidenced": false,
	"contested_control_evidenced": false,
	"override_refusal_evidenced": false,
	"transfer_death_absence_evidenced": false,
	"player_simulation_boundary_evidenced": false,
}
const SURFACES := ["melee_combat",
	"ranged_combat", "wrestling",
	"charge_dodge", "combat_reports"]
const FORMS := ["holder_source_scope",
	"grant_delegation_revocation",
	"contested_control",
	"override_refusal",
	"transfer_death_absence",
	"player_simulation_boundary",
	"forbidden_allowed_toggles"]
const HAZARDS := {
	"kill_ordered_no_authority": "repaired interim: a kill ordered by an actor with no command authority is refused interim and reported interim, never executed interim; faithful candidate classic kill ordered by an actor with no command authority VERIFY-flagged",
	"squad_authority_vanishes_duplicates": "repaired interim: squad authority transfers to exactly one successor on captain death interim, never vanishing interim and never duplicating interim; faithful candidate classic squad authority vanishing or duplicating when a captain dies VERIFY-flagged",
	"refusal_flight_silently_overridden": "repaired interim: refusal and flight against orders are reported interim as refused interim, never silently overridden interim; faithful candidate classic refusal or flight silently overridden VERIFY-flagged",
	"simulation_seizes_unrowed": "repaired interim: berserk tantrum and loyalty seizure of a combatant is rowed interim with holder source and reporter interim, never unrowed interim; faithful candidate classic simulation states seizing a combatant unrowed VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# A report cites authority; it cannot
	# toggle forbidden/allowed itself.
	return surface == "combat_reports" \
		and form == "forbidden_allowed_toggles"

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
			"reason": "impossible interim: a combat report cites holder source and scope facts interim, it toggles no forbidden or allowed state interim, no fields inherited interim",
			"template": "70.47 cited, never redefined interim; host 12.72 cited; registers 140.32/444.29 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"authority_site_holder": _holder(surface),
		"source_scope_duration": _scope(surface),
		"grant_delegation_revocation": _grant(surface),
		"contested_control": _contest(surface),
		"override_refusal": _refusal(surface),
		"transfer_death_absence": _transfer(surface),
		"player_simulation_boundary": _boundary(surface),
		"forbidden_allowed_toggles": _toggle(surface),
		"computation_audit": "decided by the authority owner interim before the act it gates interim, holder source scope grant contest refusal override and transfer recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim",
		"persistence": "save load retire transform transfer mode-transfer preserve holder scope and duration interim or print the recomputation point interim, unknown holder represented unknown interim never authorised interim",
		"template": "70.47 cited, never redefined interim; host 12.72 cited; registers 140.32/444.29 by label",
		"label": LABEL, "verify": VERIFY}

static func _holder(surface: String) -> String:
	match surface:
		"melee_combat", "ranged_combat":
			return "holder interim: player orders attack and kill interim through squad interim, captain holds delegated squad command interim, markers combatant squad captain soldier target interim, granted distinct from delegated interim, no-authority distinct from refused interim"
		"wrestling":
			return "holder interim: player orders grapple interim through squad interim, captain holds delegated command interim, markers grappler held creature squad captain interim, a grapple order carries squad authority only interim"
		"charge_dodge":
			return "holder interim: player orders station move and kill interim, captain holds delegated command interim, markers soldier squad captain station order interim, soldier holds no order authority interim"
		_:
			return "holder interim: report cites the authority holder of the fight interim for the command leg only interim, markers report combatant squad captain interim, unknown holder never presented authorised interim"

static func _scope(surface: String) -> String:
	match surface:
		"melee_combat", "ranged_combat":
			return "scope interim for " + surface \
				+ ": kill order scopes one named target interim or a rectangle area interim, duration until target dead order cancelled or countermanded interim, player countermands interim captain cannot widen scope interim"
		"wrestling":
			return "scope interim: grapple order scopes one held creature interim, duration until release death or countermand interim, no area grapple scope interim"
		"charge_dodge":
			return "scope interim: station order scopes one station area interim, duration until cancelled countermanded or alert changed interim, charge and dodge choices inside scope are soldier simulation interim"
		_:
			return "scope interim: report scope is the cited fight interim, duration is the report record interim, report grants no order scope interim"

static func _grant(surface: String) -> String:
	return "grant interim for " + surface \
		+ ": player grants squad command by appointment interim, captain delegates to a named successor interim only on death or absence interim, revocation by player countermand interim stops acting at the next decision interim citing round 47 interim, expiry by duration end interim distinct from revoked interim, delegation with no revocation or expiry row refused interim"

static func _contest(surface: String) -> String:
	return "contest interim for " + surface \
		+ ": player captain and simulation contest one combatant interim, berserk and tantrum seize interim overriding player and captain interim, loyalty contests interim and player order wins interim, contested distinct from overridden interim, resolution citing round 35 interim"

static func _refusal(surface: String) -> String:
	match surface:
		"charge_dodge":
			return "refusal interim: soldier may flee against orders interim under fear interim, reported refused interim never silently overridden interim, station order overridden only by player countermand interim, overridden distinct from refused interim"
		"wrestling":
			return "refusal interim: grapple order refused interim when holder has no authority interim or simulation seizes interim, refusal reported interim with reporter interim"
		_:
			return "refusal interim for " + surface \
				+ ": order from no-authority holder refused interim, soldier refusal and flight reported interim, override only by higher holder interim or simulation seizure interim, refused distinct from no-authority interim"

static func _transfer(surface: String) -> String:
	return "transfer interim for " + surface \
		+ ": captain death transfers command to exactly one named successor interim, absence delegates to the named successor interim for the absence duration interim, appointment transfers interim from prior holder interim, authority never vanishes interim never duplicates interim, observers squad and report interim"

static func _boundary(surface: String) -> String:
	return "boundary interim for " + surface \
		+ ": player authority ends where berserk tantrum or loyalty simulation seizes interim, simulation never issues squad orders interim, player never directly orders a berserk combatant interim, boundary crossing reported interim"

static func _toggle(surface: String) -> String:
	return "toggle interim for " + surface \
		+ ": forbidden and allowed toggles are player authority acts interim, captain and soldier cannot toggle interim, toggle state cited interim never assumed interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 1,
		"impossible": 1,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: granted, delegated,
## revoked, contested, overridden,
## refused, expired, no-authority.
## ctx: {holder, variant, simulation,
## soldier_refuses}
## holder: player/captain/soldier/none/
## unknown; simulation: none/berserk/
## tantrum/loyalty.
static func order(ctx: Dictionary) \
		-> Dictionary:
	var holder := String(ctx.get("holder", ""))
	var variant := String(ctx.get("variant", ""))
	var sim := String(ctx.get("simulation", "none"))
	if not ["player", "captain", "soldier",
			"none", "unknown"].has(holder):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["granted", "delegated", "revoked",
			"contested", "overridden",
			"refused", "expired",
			"no_authority"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["none", "berserk", "tantrum",
			"loyalty"].has(sim):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if holder == "none" or holder == "unknown" \
			or variant == "no_authority":
		return {"ok": true, "executed": false,
			"state": "no_authority",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if holder == "soldier":
		return {"ok": true, "executed": false,
			"state": "no_authority",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "revoked":
		return {"ok": true, "executed": false,
			"state": "revoked",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "expired":
		return {"ok": true, "executed": false,
			"state": "expired",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if sim == "berserk" or sim == "tantrum":
		return {"ok": true, "executed": false,
			"state": "overridden",
			"seized_by": sim,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if bool(ctx.get("soldier_refuses", false)):
		return {"ok": true, "executed": false,
			"state": "refused",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if sim == "loyalty" \
			or variant == "contested":
		return {"ok": true, "executed": true,
			"state": "contested",
			"winner": "player",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "overridden":
		return {"ok": true, "executed": false,
			"state": "overridden",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	if variant == "refused":
		return {"ok": true, "executed": false,
			"state": "refused",
			"reported": true,
			"label": LABEL, "verify": VERIFY}
	return {"ok": true, "executed": true,
		"state": variant,
		"reported": true,
		"label": LABEL, "verify": VERIFY}

static func transfer(event: String,
		successor_named: bool) -> Dictionary:
	match event:
		"captain_dies", "captain_absent", "appointment":
			if not successor_named:
				return {"ok": true,
					"state": "no_successor",
					"holders_after": 0,
					"reported": true,
					"label": LABEL,
					"verify": VERIFY}
			return {"ok": true,
				"state": "transferred",
				"holders_after": 1,
				"vanished": false,
				"duplicated": false,
				"reported": true,
				"label": LABEL,
				"verify": VERIFY}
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
	if not ["granted", "delegated", "revoked",
			"contested", "overridden",
			"refused", "expired",
			"no_authority", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_authorised": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
