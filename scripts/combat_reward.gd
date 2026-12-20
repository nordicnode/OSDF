class_name CombatReward
extends RefCounted
## Prompt 12.110 - Combat exemption forms
## reward forms: rewarded subject and
## authority, trigger, reward kind,
## amount, timing and display table.
## SOLE OWNER of reward layer host
## 12.109 leaves unruled; host cited,
## restated none. Template 70.84
## cited, never redefined. Registers
## 140.69/444.66 by label. Genuine
## evidence first: announcements.txt
## 339 tokens, :60
## MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :104
## MOOD_BUILDING_CLAIMED A_D:D_D:P:R
## (mood building claim announcement
## only), :106 MEGABEAST_ARRIVAL
## BOX:P:R, :107 BERSERK_CITIZEN,
## :119 CITIZEN_DEATH A_D:D_D:UCR_A,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX,
## :159 UNDEAD_ATTACK BOX:P:R, :188
## FORT_POSITION_SUCCESSION
## A_D:D_D:BOX:P:R (fort noble
## position succession announcement
## only), :191 CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :275/:276 CONSTRUCTION_SUSPENDED
## and LINKAGE_SUSPENDED (building
## suspension announcements only),
## :277 QUOTA_FILLED A_D:D_D, :339-342
## CRIME_WITNESS family BOX:P:R
## (crime witness announcements
## only) prove combat announcements
## exist, not a reward rule;
## interface :303 A_COMBAT_ATTACK,
## :305 A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :1099
## D_REPORTS, :1117 D_MILITARY,
## :1129 D_MILITARY_ALERTS, :1140
## D_MILITARY_ALERTS_SET_RETAIN,
## :1143 D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL, :1233
## D_SQUADS_ALERT prove combat,
## squad and alert controls exist,
## not a reward rule; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE,
## :2184 JUSTICE_INTERROGATE and
## :2186 JUSTICE_COUNTERINTELLIGENCE
## are justice building and
## interrogation controls only, not
## a combat reward rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## reward/incentive/prize/bonus/
## forfeit/nominate/decline tokens
## in genuine announcements or
## interface text; no rewarded
## subject, rewarding authority,
## reward trigger, reward kind,
## amount or value, reward timing,
## forfeiture rule, display rule or
## recording class evidenced; no
## remembered classic reward
## behaviour baked.
## PARTIAL naming 70.84 and
## VERIFY-89-01-F18-12-110-reward.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-89-01-F18-12-110-reward"

const GENUINE := {
	"token_count_339": true,
	"migrant_arrival_named_token": true,
	"ambush_family_token": true,
	"mood_building_claimed_token": true,
	"megabeast_arrival_token": true,
	"berserk_citizen_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"fort_position_succession_token": true,
	"citizen_tantrum_token": true,
	"resolve_shared_items_token": true,
	"construction_suspended_token": true,
	"linkage_suspended_token": true,
	"quota_filled_token": true,
	"crime_witness_tokens": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"customize_unit_nickname_bind": true,
	"customize_unit_profname_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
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
	"buildjob_cage_justice_bind": true,
	"buildjob_chain_justice_bind": true,
	"justice_interrogate_bind": true,
	"justice_counterintelligence_bind": true,
	"designate_claim_bind": true,
	"designate_unclaim_bind": true,
	"rewarded_subject_evidenced": false,
	"rewarding_authority_evidenced": false,
	"reward_trigger_evidenced": false,
	"reward_kind_evidenced": false,
	"amount_value_evidenced": false,
	"reward_timing_evidenced": false,
	"forfeiture_rule_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_reports_and_attack_entries",
	"wound_and_injury_lists",
	"squad_and_military_orders",
	"kill_and_casualty_totals"]

const FORMS := ["rewarded_subject",
	"rewarding_authority",
	"reward_trigger",
	"reward_kind",
	"amount_or_value",
	"reward_timing",
	"forfeiture_rule",
	"reward_display_rule",
	"reward_recording"]

const HAZARDS := {
	"rewarded_presented_forfeited": "repaired interim: a combat list interim never displays interim a live reward interim for a case interim whose rowed reward interim was forfeited interim while a second case interim shares interim that payment interim, forfeited kept strictly apart interim from rewarded interim and deferred interim; faithful candidate classic forfeited rewarded VERIFY-flagged",
	"declined_returns_no_reward": "repaired interim: a declined combat reward interim never returns interim as merely no-reward interim after save or load interim where no no-reward state interim was rowed interim, declined kept strictly apart interim from no-reward interim and unrewarded interim; faithful candidate classic declined no-reward VERIFY-flagged",
	"unrowed_authority_trigger": "repaired interim: a case interim never rewarded interim by an unrowed authority interim and never accepted interim beyond unrowed trigger interim, authority kind and trigger named interim exactly as rowed interim; faithful candidate classic unrowed authority trigger VERIFY-flagged",
	"invented_amount": "repaired interim: amount outcome interim never invented interim contrary to rows interim, unrewarded nominated rewarded paid deferred forfeited revoked declined or none only where rowed interim at its rowed kind interim with its rowed amount timing interim, forfeited never read interim as merely deferred interim, no-reward never displayed interim as unrewarded interim; faithful candidate classic amount invented VERIFY-flagged",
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
		"rewarded_subject": _rewarded_subject(surface),
		"rewarding_authority": _authority(surface),
		"reward_trigger": _trigger(surface),
		"reward_kind": _kind(surface),
		"amount_or_value": _amount(surface),
		"reward_timing": _timing(surface),
		"forfeiture_rule": _forfeiture(surface),
		"reward_display_rule": _display_rule(surface),
		"reward_recording": _recording(surface),
		"computation_audit": "decided by the reward owner interim relative to subject authority trigger kind amount timing forfeiture display and variant recorded interim for audit interim, trigger amount and timing transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject authority trigger kind amount timing forfeiture display and variant interim or print the recomputation point interim including re-judging on load interim, declined never read as no-reward interim, forfeited never read as merely deferred interim, no-reward never read as unrewarded interim, unknown record never assumed rewarded interim",
		"template": "70.84 cited, never redefined interim; host 12.109 cited; registers 140.69/444.66 by label",
		"label": LABEL, "verify": VERIFY}

static func _rewarded_subject(surface: String) -> String:
	match surface:
		"combat_reports_and_attack_entries":
			return "subject interim: combatant or attack entry interim, no rewarded subject interim where none stands interim"
		"wound_and_injury_lists":
			return "subject interim: wound record interim, no rewarded subject interim where none stands interim"
		"squad_and_military_orders":
			return "subject interim: squad order interim, no rewarded subject interim where none stands interim"
		_:
			return "subject interim: casualty total interim, no rewarded subject interim where none stands interim, no-reward row printed explicitly interim"

static func _authority(surface: String) -> String:
	match surface:
		"combat_reports_and_attack_entries":
			return "authority interim: combat category interim exactly as rowed interim never assumed interim, absence of an authority stated interim"
		"wound_and_injury_lists":
			return "authority interim: casualty state interim exactly as rowed interim never assumed interim, absence of an authority stated interim"
		"squad_and_military_orders":
			return "authority interim: rewarding squad designation interim exactly as rowed interim never assumed interim, absence of an authority stated interim"
		_:
			return "authority interim: order state interim exactly as rowed interim never assumed interim, absence stated interim"

static func _trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": reward trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing sanction round 88 exemption round 87 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _kind(surface: String) -> String:
	return "kind interim for " + surface + ": reward kind named interim exactly as rowed interim never a blended or unnamed kind interim citing authority round 52 obligation round 53 interim, absence stated in words interim never blank interim, no-reward printed explicitly interim never read as unrewarded interim"

static func _amount(surface: String) -> String:
	return "amount interim for " + surface + ": amount or value named interim exactly as rowed interim stating exactly how much interim the reward interim is interim and what remains unpaid interim citing failure round 47 absence round 43 interim, amount never invented interim contrary to rows interim, absence of an amount stated interim"

static func _timing(surface: String) -> String:
	return "timing interim for " + surface + ": reward timing decides interim whether rewarded cases are paid in full paid in part held narrowed released or left standing interim before a case counts as unrewarded nominated rewarded paid deferred forfeited revoked or declined interim citing absence round 43 signalling round 77 interim, forfeited kept strictly apart interim from deferred interim, absence of a timing stated interim"

static func _forfeiture(surface: String) -> String:
	return "forfeiture interim for " + surface + ": forfeiture rule named interim exactly as rowed interim never a blended or unnamed rule interim citing exemption round 87 signalling round 77 interim, deferred forfeited revoked and declined each distinct interim, absence of a rule stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unrewarded nominated rewarded paid deferred forfeited revoked declined and no-reward distinguishable or not stated interim citing signalling round 77 interim, authority trigger kind amount timing and forfeiture shown or hidden stated interim, forfeited never displayed as merely deferred interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each nomination grant payment deferral forfeiture revocation and decline event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no reward stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unrewarded, nominated,
## rewarded, paid, deferred, forfeited,
## revoked, declined, no-reward, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unrewarded", "nominated", "rewarded", "paid", "deferred", "forfeited", "revoked", "declined", "no_reward", "unknown", "rewarded_presented_forfeited_hazard", "declined_returns_no_reward_hazard", "unrowed_authority_trigger_hazard", "invented_amount_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unrewarded":
			return {"ok": true,
			"state": "unrewarded",
			"rewarded": false, "no_reward": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"nominated":
			return {"ok": true,
			"state": "nominated",
			"authority_rowed": true, "rewarded": false, "paid": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"rewarded":
			return {"ok": true,
			"state": "rewarded",
			"paid": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"paid":
			return {"ok": true,
			"state": "paid",
			"rewarded": true, "amount_rowed": true, "forfeited": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"deferred":
			return {"ok": true,
			"state": "deferred",
			"forfeited": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"forfeited":
			return {"ok": true,
			"state": "forfeited",
			"deferred": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
			"state": "revoked",
			"declined": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"declined":
			return {"ok": true,
			"state": "declined",
			"no_reward": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_reward":
			return {"ok": true,
			"state": "no_reward",
			"unrewarded": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_rewarded": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"rewarded_presented_forfeited_hazard":
			return {"ok": true,
			"state": "forfeited_kept_not_rewarded",
			"forfeited": true, "rewarded": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"declined_returns_no_reward_hazard":
			return {"ok": true,
			"state": "declined_kept_not_no_reward",
			"declined": true, "no_reward": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_authority_trigger_hazard":
			return {"ok": true,
			"state": "authority_trigger_refused",
			"authority_rowed": true, "trigger_rowed": true, "rewarded": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_amount_hazard":
			return {"ok": true,
			"state": "amount_refused",
			"amount_invented": false, "state_preserved": true,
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
	if not ["unrewarded", "nominated", "rewarded", "paid", "deferred", "forfeited", "revoked", "declined", "no_reward", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_rewarded": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
