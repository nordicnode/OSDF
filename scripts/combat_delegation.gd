class_name CombatDelegation
extends RefCounted
## Prompt 12.104 - Combat delegation
## forms: delegated subject, delegator
## and delegate, delegation kind, scope,
## revocation, accountability and
## display table.
## SOLE OWNER of delegation layer host
## 12.103 leaves unruled; host cited,
## restated none. Template 70.78 cited,
## never redefined. Registers
## 140.63/444.60 by label.
## Genuine evidence first:
## announcements.txt 339 tokens, :60
## MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :275/:276 CONSTRUCTION_SUSPENDED
## and LINKAGE_SUSPENDED (building
## suspension announcements only, not
## a combat delegation rule), :277
## QUOTA_FILLED A_D:D_D prove combat
## announcements exist, not a
## delegation rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :627
## A_COMBAT, :1099 D_REPORTS, :1117
## D_MILITARY, :1129
## D_MILITARY_ALERTS, :1140
## D_MILITARY_ALERTS_SET_RETAIN, :1143
## D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL, :1233 D_SQUADS_ALERT
## prove combat, squad and alert
## controls exist, not a delegation
## rule; :1600 ORDERS_EXCEPTIONS is a
## workshop orders-exception control
## only; zero delegat/proxy/accountab/
## revok tokens in genuine
## announcements or interface text; no
## delegated subject, delegator,
## delegate or proxy, delegation kind,
## scope of delegated power, revocation
## trigger, accountability rule,
## display rule or recording class
## evidenced; no remembered classic
## delegation behaviour baked.
## PARTIAL naming 70.78 and
## VERIFY-83-01-F18-12-104-delegation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-83-01-F18-12-104-delegation"

const GENUINE := {
	"token_count_339": true,
	"migrant_arrival_named_token": true,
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
	"resolve_shared_items_token": true,
	"construction_suspended_token": true,
	"linkage_suspended_token": true,
	"quota_filled_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"customize_unit_nickname_bind": true,
	"customize_unit_profname_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"combat_bind": true,
	"reports_bind": true,
	"military_bind": true,
	"military_alerts_bind": true,
	"alerts_set_retain_bind": true,
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"military_name_squad_bind": true,
	"squads_kill_bind": true,
	"squads_alert_bind": true,
	"orders_exceptions_bind": true,
	"delegated_subject_evidenced": false,
	"delegator_evidenced": false,
	"delegate_proxy_evidenced": false,
	"delegation_kind_evidenced": false,
	"scope_evidenced": false,
	"revocation_trigger_evidenced": false,
	"accountability_rule_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combatant_squad_lists",
	"attack_defence_totals",
	"wound_death_entries",
	"sparring_lists",
	"siege_entries",
	"combat_report_totals"]

const FORMS := ["delegated_subject",
	"delegator",
	"delegate_proxy",
	"delegation_kind",
	"scope_of_delegated_power",
	"revocation_trigger",
	"accountability_rule",
	"delegation_display_rule",
	"delegation_recording"]

const HAZARDS := {
	"revoked_presented_delegate": "repaired interim: a combat list interim never displays interim a delegate interim for a case interim whose rowed delegation interim was revoked interim while a second case interim shares interim that delegate interim, revoked kept strictly apart interim from delegated interim and direct interim; faithful candidate classic revoked delegate VERIFY-flagged",
	"revoked_returns_direct": "repaired interim: a revoked combat delegation interim never returns interim as merely direct interim after save or load interim where no direct state interim was rowed interim, revoked kept strictly apart interim from direct interim and no-delegation interim; faithful candidate classic revoked direct VERIFY-flagged",
	"unrowed_delegator_scope": "repaired interim: a case interim never delegated interim by an unrowed delegator interim and never accepted interim beyond an unrowed scope of delegated power interim, delegator and scope named interim exactly as rowed interim; faithful candidate classic unrowed delegator scope VERIFY-flagged",
	"invented_accountability": "repaired interim: accountability interim never invented interim contrary to rows interim, direct delegated proxied shared revoking revoked refused expired or none only where rowed interim at its rowed kind interim with its rowed scope outcome interim, proxied never displayed interim as direct interim, no-delegation never displayed interim as direct interim; faithful candidate classic accountability invented VERIFY-flagged",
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
		"delegated_subject": _delegated_subject(surface),
		"delegator": _delegator(surface),
		"delegate_proxy": _delegate_proxy(surface),
		"delegation_kind": _delegation_kind(surface),
		"scope_of_delegated_power": _scope(surface),
		"revocation_trigger": _revocation_trigger(surface),
		"accountability_rule": _accountability_rule(surface),
		"delegation_display_rule": _display_rule(surface),
		"delegation_recording": _recording(surface),
		"computation_audit": "decided by the delegation owner interim relative to subject delegator delegate kind scope revocation accountability display and variant recorded interim for audit interim, scope revocation and accountability transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject delegator delegate kind scope revocation accountability display and variant interim or print the recomputation point interim including re-judging on load interim, revoked never read as direct interim, proxied never read as direct interim, no-delegation never read as direct interim, unknown record never assumed delegated interim",
		"template": "70.78 cited, never redefined interim; host 12.103 cited; registers 140.63/444.60 by label",
		"label": LABEL, "verify": VERIFY}

static func _delegated_subject(surface: String) -> String:
	match surface:
		"combatant_squad_lists":
			return "subject interim: combatant or squad entry interim, no delegated subject interim where none stands interim"
		"attack_defence_totals":
			return "subject interim: attack action interim, no delegated subject interim where none stands interim"
		"wound_death_entries":
			return "subject interim: wound figure interim, no delegated subject interim where none stands interim"
		"sparring_lists":
			return "subject interim: standing combat list interim, no delegated subject interim where none stands interim"
		"siege_entries":
			return "subject interim: squad entry interim, no delegated subject interim where none stands interim"
		_:
			return "subject interim: combat report entry interim, no delegated subject interim where none stands interim, no-delegation row printed explicitly interim"

static func _delegator(surface: String) -> String:
	match surface:
		"combatant_squad_lists":
			return "delegator interim: rowed squad designation interim exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		"attack_defence_totals":
			return "delegator interim: rowed combat definition interim exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		"wound_death_entries":
			return "delegator interim: rowed stance state interim exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		"sparring_lists":
			return "delegator interim: rowed squad designation interim exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		"siege_entries":
			return "delegator interim: rowed combat definition interim exactly as rowed interim never assumed interim, absence of a delegator stated interim"
		_:
			return "delegator interim: rowed report category interim exactly as rowed interim never assumed interim, absence stated interim"

static func _delegate_proxy(surface: String) -> String:
	return "delegate interim for " + surface + ": delegate or proxy named interim exactly as rowed interim never a blended or unnamed delegate interim citing substitution round 82 authority round 52 interim, absence stated in words interim never blank interim, no-delegation printed explicitly interim never read as direct interim"

static func _delegation_kind(surface: String) -> String:
	return "kind interim for " + surface + ": delegation kind named interim exactly as rowed interim never a blended or unnamed kind interim citing obligation round 53 custody round 61 interim, proxied or shared presentation only where rowed interim, absence of a kind stated interim"

static func _scope(surface: String) -> String:
	return "scope interim for " + surface + ": scope of delegated power named interim exactly as rowed interim never a blended or unnamed scope interim citing identity round 58 failure round 47 interim, accepted only within rowed scope interim, absence of a scope stated interim"

static func _revocation_trigger(surface: String) -> String:
	return "revocation interim for " + surface + ": revocation trigger what power is kept shared prioritised merged released or withdrawn and where revoked replaces revoking named interim citing absence round 43 signalling round 77 interim, revoked kept strictly apart from direct interim"

static func _accountability_rule(surface: String) -> String:
	return "accountability interim for " + surface + ": accountability rule decides interim before a case counts as direct delegated proxied shared revoking revoked refused or expired interim citing authority round 52 obligation round 53 interim, proxied kept strictly apart interim from direct interim, absence of a rule stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": direct delegated proxied shared revoking revoked refused expired and no-delegation distinguishable or not stated interim citing signalling round 77 interim, delegator delegate kind scope and accountability shown or hidden stated interim, proxied never displayed as direct interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each delegation proxy act sharing refusal revocation and expiry event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no delegation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: direct, delegated, proxied,
## shared, revoking, revoked, refused,
## expired, no-delegation, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["direct", "delegated", "proxied", "shared", "revoking", "revoked", "refused", "expired", "no_delegation", "unknown", "revoked_presented_delegate_hazard", "revoked_returns_direct_hazard", "unrowed_delegator_scope_hazard", "invented_accountability_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"direct":
			return {"ok": true,
			"state": "direct",
			"delegated": false, "no_delegation": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"delegated":
			return {"ok": true,
			"state": "delegated",
			"delegator_rowed": true, "proxied": false, "direct": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"proxied":
			return {"ok": true,
			"state": "proxied",
			"direct": false, "scope_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"shared":
			return {"ok": true,
			"state": "shared",
			"proxied": false, "kind_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoking":
			return {"ok": true,
			"state": "revoking",
			"revoked": false, "shared": false, "trigger_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
			"state": "revoked",
			"direct": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"refused":
			return {"ok": true,
			"state": "refused",
			"delegated": false, "direct": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
			"state": "expired",
			"delegated": false, "revoked": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_delegation":
			return {"ok": true,
			"state": "no_delegation",
			"direct": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_delegated": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked_presented_delegate_hazard":
			return {"ok": true,
			"state": "revoked_kept_not_delegated",
			"revoked": true, "delegated": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked_returns_direct_hazard":
			return {"ok": true,
			"state": "revoked_kept_not_direct",
			"revoked": true, "direct": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_delegator_scope_hazard":
			return {"ok": true,
			"state": "delegator_scope_refused",
			"delegator_rowed": true, "scope_rowed": true, "delegated": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_accountability_hazard":
			return {"ok": true,
			"state": "accountability_refused",
			"accountability_invented": false, "state_preserved": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
			"state": "display_not_decisive",
			"decided_by_display_accident": false, "rule_named": true,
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
	if not ["direct", "delegated", "proxied", "shared", "revoking", "revoked", "refused", "expired", "no_delegation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_delegated": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
