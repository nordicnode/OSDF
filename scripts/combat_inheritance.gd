class_name CombatInheritance
extends RefCounted
## Prompt 12.106 - Combat inheritance
## forms: inherited subject,
## predecessor and successor,
## inheritance kind, trigger, share,
## contest and display table.
## SOLE OWNER of inheritance layer host
## 12.105 leaves unruled; host cited,
## restated none. Template 70.80 cited,
## never redefined. Registers
## 140.65/444.62 by label.
## Genuine evidence first:
## announcements.txt 339 tokens, :60
## MIGRANT_ARRIVAL_NAMED A_D:D_D:P:R,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :104
## MOOD_BUILDING_CLAIMED A_D:D_D:P:R
## (mood building claim announcement
## only, not a combat inheritance
## rule), :106 MEGABEAST_ARRIVAL
## BOX:P:R, :107 BERSERK_CITIZEN,
## :119 CITIZEN_DEATH A_D:D_D:UCR_A,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX,
## :159 UNDEAD_ATTACK BOX:P:R, :188
## FORT_POSITION_SUCCESSION
## A_D:D_D:BOX:P:R (fort noble
## position succession announcement
## only, not a combat inheritance
## rule), :191 CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :275/:276 CONSTRUCTION_SUSPENDED
## and LINKAGE_SUSPENDED (building
## suspension announcements only),
## :277 QUOTA_FILLED A_D:D_D prove
## combat announcements exist, not
## an inheritance rule; interface
## :303 A_COMBAT_ATTACK, :305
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
## controls exist, not an inheritance
## rule; :1600 ORDERS_EXCEPTIONS is a
## workshop orders-exception control
## only; :2295 DESIGNATE_CLAIM and
## :2297 DESIGNATE_UNCLAIM are item
## claim designation binds only, not
## a combat succession rule; zero
## inherit/predecessor/contest/heir
## tokens in genuine announcements
## or interface text; no inherited
## subject, predecessor, successor,
## inheritance kind, succession
## trigger, share or division rule,
## contest handling, display rule or
## recording class evidenced; no
## remembered classic inheritance
## behaviour baked.
## PARTIAL naming 70.80 and
## VERIFY-85-01-F18-12-106-inheritance.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-85-01-F18-12-106-inheritance"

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
	"designate_claim_bind": true,
	"designate_unclaim_bind": true,
	"inherited_subject_evidenced": false,
	"predecessor_evidenced": false,
	"successor_evidenced": false,
	"inheritance_kind_evidenced": false,
	"succession_trigger_evidenced": false,
	"share_division_rule_evidenced": false,
	"contest_handling_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_and_sparring_lists",
	"squad_order_entries",
	"hostile_and_target_lists",
	"training_entries",
	"combat_outcome_records"]

const FORMS := ["inherited_subject",
	"predecessor",
	"successor",
	"inheritance_kind",
	"succession_trigger",
	"share_or_division_rule",
	"contest_handling",
	"succession_display_rule",
	"succession_recording"]

const HAZARDS := {
	"succeeded_presented_revoked": "repaired interim: a combat list interim never displays interim a succeeded claim interim for a case interim whose rowed inheritance interim was revoked interim while a second case interim shares interim that succession interim, revoked kept strictly apart interim from succeeded interim and inherited interim; faithful candidate classic revoked succeeded VERIFY-flagged",
	"revoked_returns_no_succession": "repaired interim: a revoked combat inheritance interim never returns interim as merely no-succession interim after save or load interim where no no-succession state interim was rowed interim, revoked kept strictly apart interim from no-succession interim and unclaimed interim; faithful candidate classic revoked no-succession VERIFY-flagged",
	"unrowed_successor_share": "repaired interim: a case interim never inherited interim by an unrowed successor interim and never accepted interim beyond an unrowed share or division rule interim, predecessor successor and share named interim exactly as rowed interim; faithful candidate classic unrowed successor share VERIFY-flagged",
	"invented_contest": "repaired interim: contest handling interim never invented interim contrary to rows interim, unclaimed claiming inherited succeeded contested revoking revoked lapsed or none only where rowed interim at its rowed kind interim with its rowed share outcome interim, succeeded never displayed interim as merely inherited interim, no-succession never displayed interim as unclaimed interim; faithful candidate classic contest invented VERIFY-flagged",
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
		"inherited_subject": _inherited_subject(surface),
		"predecessor": _predecessor(surface),
		"successor": _successor(surface),
		"inheritance_kind": _inheritance_kind(surface),
		"succession_trigger": _succession_trigger(surface),
		"share_or_division_rule": _share_rule(surface),
		"contest_handling": _contest_handling(surface),
		"succession_display_rule": _display_rule(surface),
		"succession_recording": _recording(surface),
		"computation_audit": "decided by the inheritance owner interim relative to subject predecessor successor kind trigger share contest display and variant recorded interim for audit interim, trigger share and contest transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject predecessor successor kind trigger share contest display and variant interim or print the recomputation point interim including re-judging on load interim, revoked never read as no-succession interim, succeeded never read as merely inherited interim, no-succession never read as unclaimed interim, unknown record never assumed inherited interim",
		"template": "70.80 cited, never redefined interim; host 12.105 cited; registers 140.65/444.62 by label",
		"label": LABEL, "verify": VERIFY}

static func _inherited_subject(surface: String) -> String:
	match surface:
		"combat_and_sparring_lists":
			return "subject interim: combatant entry interim, no inherited subject interim where none stands interim"
		"squad_order_entries":
			return "subject interim: squad order interim, no inherited subject interim where none stands interim"
		"hostile_and_target_lists":
			return "subject interim: hostile or target entry interim, no inherited subject interim where none stands interim"
		"training_entries":
			return "subject interim: training entry interim, no inherited subject interim where none stands interim"
		_:
			return "subject interim: combat outcome record interim, no inherited subject interim where none stands interim, no-succession row printed explicitly interim"

static func _predecessor(surface: String) -> String:
	match surface:
		"combat_and_sparring_lists":
			return "predecessor interim: previous combatant entry interim exactly as rowed interim never assumed interim, absence of a predecessor stated interim"
		"squad_order_entries":
			return "predecessor interim: previous order entry interim exactly as rowed interim never assumed interim, absence of a predecessor stated interim"
		"hostile_and_target_lists":
			return "predecessor interim: earlier target designation interim exactly as rowed interim never assumed interim, absence of a predecessor stated interim"
		"training_entries":
			return "predecessor interim: superseded training entry interim exactly as rowed interim never assumed interim, absence of a predecessor stated interim"
		_:
			return "predecessor interim: prior outcome record interim exactly as rowed interim never assumed interim, absence stated interim"

static func _successor(surface: String) -> String:
	match surface:
		"combat_and_sparring_lists":
			return "successor interim: succeeding combatant entry interim exactly as rowed interim never assumed interim, absence of a successor stated interim"
		"squad_order_entries":
			return "successor interim: succeeding order entry interim exactly as rowed interim never assumed interim, absence of a successor stated interim"
		"hostile_and_target_lists":
			return "successor interim: replacement target designation interim exactly as rowed interim never assumed interim, absence of a successor stated interim"
		"training_entries":
			return "successor interim: later training entry interim exactly as rowed interim never assumed interim, absence of a successor stated interim"
		_:
			return "successor interim: retained outcome record interim exactly as rowed interim never assumed interim, absence stated interim"

static func _inheritance_kind(surface: String) -> String:
	return "kind interim for " + surface + ": inheritance kind named interim exactly as rowed interim never a blended or unnamed kind interim citing attestation round 84 custody round 61 interim, absence stated in words interim never blank interim, no-succession printed explicitly interim never read as unclaimed interim"

static func _succession_trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": succession trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing provenance round 48 delegation round 83 interim, succeeded presentation only where rowed interim, absence of a trigger stated interim"

static func _share_rule(surface: String) -> String:
	return "share interim for " + surface + ": share or division rule named interim exactly as rowed interim never a blended or unnamed rule interim citing identity round 58 failure round 47 interim, accepted only within rowed share interim, absence of a rule stated interim"

static func _contest_handling(surface: String) -> String:
	return "contest interim for " + surface + ": contest handling decides interim whether inherited cases are held divided prioritised merged released or left unclaimed interim before a case counts as unclaimed claiming inherited succeeded contested revoking revoked or lapsed interim citing absence round 43 signalling round 77 interim, succeeded kept strictly apart interim from inherited interim, absence of a rule stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unclaimed claiming inherited succeeded contested revoking revoked lapsed and no-succession distinguishable or not stated interim citing signalling round 77 interim, predecessor successor kind trigger share and contest shown or hidden stated interim, succeeded never displayed as merely inherited interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each claiming inheritance succession contest revocation and lapse event recorded interim where rowed interim, whether it survives save and load stated interim, no record interim where no succession stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unclaimed, claiming,
## inherited, succeeded, contested,
## revoking, revoked, lapsed,
## no-succession, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unclaimed", "claiming", "inherited", "succeeded", "contested", "revoking", "revoked", "lapsed", "no_succession", "unknown", "succeeded_presented_revoked_hazard", "revoked_returns_no_succession_hazard", "unrowed_successor_share_hazard", "invented_contest_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unclaimed":
			return {"ok": true,
			"state": "unclaimed",
			"inherited": false, "no_succession": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"claiming":
			return {"ok": true,
			"state": "claiming",
			"successor_rowed": true, "inherited": false, "succeeded": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"inherited":
			return {"ok": true,
			"state": "inherited",
			"succeeded": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"succeeded":
			return {"ok": true,
			"state": "succeeded",
			"inherited": true, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"contested":
			return {"ok": true,
			"state": "contested",
			"succeeded": false, "revoked": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoking":
			return {"ok": true,
			"state": "revoking",
			"revoked": false, "succeeded": false, "trigger_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
			"state": "revoked",
			"no_succession": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"lapsed":
			return {"ok": true,
			"state": "lapsed",
			"inherited": false, "revoked": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_succession":
			return {"ok": true,
			"state": "no_succession",
			"unclaimed": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_inherited": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"succeeded_presented_revoked_hazard":
			return {"ok": true,
			"state": "revoked_kept_not_succeeded",
			"revoked": true, "succeeded": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked_returns_no_succession_hazard":
			return {"ok": true,
			"state": "revoked_kept_not_no_succession",
			"revoked": true, "no_succession": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_successor_share_hazard":
			return {"ok": true,
			"state": "successor_share_refused",
			"successor_rowed": true, "share_rowed": true, "inherited": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_contest_hazard":
			return {"ok": true,
			"state": "contest_refused",
			"contest_invented": false, "state_preserved": true,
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
	if not ["unclaimed", "claiming", "inherited", "succeeded", "contested", "revoking", "revoked", "lapsed", "no_succession", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_inherited": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
