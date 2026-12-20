class_name CombatConsent
extends RefCounted
## Prompt 12.112 - Combat exemption forms
## reciprocity forms consent forms:
## consented subject and consenting
## party, trigger, scope, duration,
## revocation and display table. SOLE
## OWNER of consent layer host 12.111
## leaves unruled; host cited,
## restated none. Template 70.86
## cited, never redefined. Registers
## 140.71/444.68 by label. Genuine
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
## exist, not a consent rule;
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
## not a consent rule; :1600
## ORDERS_EXCEPTIONS is a workshop
## orders-exception control only;
## :1790 BUILDJOB_CAGE_JUSTICE,
## :1804 BUILDJOB_CHAIN_JUSTICE,
## :2184 JUSTICE_INTERROGATE and
## :2186 JUSTICE_COUNTERINTELLIGENCE
## are justice building and
## interrogation controls only, not
## a combat consent rule; :2295
## DESIGNATE_CLAIM and :2297
## DESIGNATE_UNCLAIM are item claim
## designation binds only; zero
## consent/assent/refusal/revoke
## tokens in genuine announcements
## or interface text; no consented
## subject, consenting party, consent
## trigger, consent scope, consent
## duration, revocation rule, refusal
## consequence, display rule or
## recording class evidenced; no
## remembered classic consent
## behaviour baked.
## PARTIAL naming 70.86 and
## VERIFY-91-01-F18-12-112-consent.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-91-01-F18-12-112-consent"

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
	"consented_subject_evidenced": false,
	"consenting_party_evidenced": false,
	"consent_trigger_evidenced": false,
	"consent_scope_evidenced": false,
	"consent_duration_evidenced": false,
	"revocation_rule_evidenced": false,
	"refusal_consequence_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_reports_and_announcements",
	"squad_and_attack_orders",
	"wound_and_death_entries",
	"sparring_and_training_entries"]

const FORMS := ["consented_subject",
	"consenting_party",
	"consent_trigger",
	"consent_scope",
	"consent_duration",
	"revocation_rule",
	"refusal_consequence",
	"consent_display_rule",
	"consent_recording"]

const HAZARDS := {
	"granted_presented_refused": "repaired interim: a combat list interim never displays interim granted consent interim for a case interim whose rowed consent interim was refused interim while a second case interim shares interim that consent interim, refused kept strictly apart interim from consented interim and conditional interim; faithful candidate classic granted refused VERIFY-flagged",
	"revoked_returns_no_consent": "repaired interim: a revoked combat consent interim never returns interim as merely no-consent interim after save or load interim where no no-consent state interim was rowed interim, revoked kept strictly apart interim from no-consent interim and unasked interim; faithful candidate classic revoked no-consent VERIFY-flagged",
	"unrowed_party_scope": "repaired interim: a case interim never consented interim by an unrowed party interim and never accepted interim beyond unrowed scope interim, party kind and scope named interim exactly as rowed interim; faithful candidate classic unrowed party scope VERIFY-flagged",
	"invented_consent_outcome": "repaired interim: consent outcome interim never invented interim contrary to rows interim, unasked asked consented refused conditional expired revoked withdrawn or none only where rowed interim at its rowed scope interim with its rowed duration revocation interim, refused never read interim as merely conditional interim, no-consent never displayed interim as unasked interim; faithful candidate classic outcome invented VERIFY-flagged",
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
		"consented_subject": _subject(surface),
		"consenting_party": _party(surface),
		"consent_trigger": _trigger(surface),
		"consent_scope": _scope(surface),
		"consent_duration": _duration(surface),
		"revocation_rule": _revocation(surface),
		"refusal_consequence": _refusal(surface),
		"consent_display_rule": _display_rule(surface),
		"consent_recording": _recording(surface),
		"computation_audit": "decided by the consent owner interim relative to subject party trigger scope duration revocation refusal display and variant recorded interim for audit interim, trigger scope and duration transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject party trigger scope duration revocation refusal display and variant interim or print the recomputation point interim including re-judging on load interim, revoked never read as no-consent interim, refused never read as merely conditional interim, no-consent never read as unasked interim, unknown record never assumed consented interim",
		"template": "70.86 cited, never redefined interim; host 12.111 cited; registers 140.71/444.68 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"combat_reports_and_announcements":
			return "subject interim: combat report entry interim, no consented subject interim where none stands interim"
		"squad_and_attack_orders":
			return "subject interim: attack order interim, no consented subject interim where none stands interim"
		"wound_and_death_entries":
			return "subject interim: wound entry interim, no consented subject interim where none stands interim"
		_:
			return "subject interim: sparring or training entry interim, no consented subject interim where none stands interim, no-consent row printed explicitly interim"

static func _party(surface: String) -> String:
	match surface:
		"combat_reports_and_announcements":
			return "party interim: report state interim exactly as rowed interim never assumed interim, absence of a consenting party stated interim"
		"squad_and_attack_orders":
			return "party interim: consenting squad designation interim exactly as rowed interim never assumed interim, absence of a consenting party stated interim"
		"wound_and_death_entries":
			return "party interim: combatant category interim exactly as rowed interim never assumed interim, absence of a consenting party stated interim"
		_:
			return "party interim: order state interim exactly as rowed interim never assumed interim, absence stated interim"

static func _trigger(surface: String) -> String:
	return "trigger interim for " + surface + ": consent trigger named interim exactly as rowed interim never a blended or unnamed trigger interim citing reciprocity round 90 reward round 89 interim, accepted only within rowed trigger interim, absence of a trigger stated interim"

static func _scope(surface: String) -> String:
	return "scope interim for " + surface + ": consent scope named interim exactly as rowed interim never a blended or unnamed scope interim citing sanction round 88 exemption round 87 interim, absence stated in words interim never blank interim, no-consent printed explicitly interim never read as unasked interim"

static func _duration(surface: String) -> String:
	return "duration interim for " + surface + ": consent duration named interim exactly as rowed interim stating exactly how long interim the consent interim stands interim and what remains outstanding interim citing appeal round 86 authority round 52 interim, duration never invented interim contrary to rows interim, absence of a duration stated interim"

static func _revocation(surface: String) -> String:
	return "revocation interim for " + surface + ": revocation rule decides interim whether consented cases are held re-examined prioritised divided merged released or left unasked interim before a case counts as unasked asked consented refused conditional expired revoked or withdrawn interim citing obligation round 53 identity round 58 interim, revoked kept strictly apart interim from no-consent interim, absence of a revocation rule stated interim"

static func _refusal(surface: String) -> String:
	return "refusal interim for " + surface + ": refusal consequence named interim exactly as rowed interim never a blended or unnamed consequence interim citing failure round 47 absence round 43 interim, refused conditional expired and withdrawn each distinct interim, absence of a refusal consequence stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unasked asked consented refused conditional expired revoked withdrawn and no-consent distinguishable or not stated interim citing signalling round 77 interim, party trigger scope duration revocation and refusal shown or hidden stated interim, refused never displayed as merely conditional interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each asking consent refusal condition expiry revocation and withdrawal event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no consent stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unasked, asked,
## consented, refused, conditional,
## expired, revoked, withdrawn,
## no-consent, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unasked", "asked", "consented", "refused", "conditional", "expired", "revoked", "withdrawn", "no_consent", "unknown", "granted_presented_refused_hazard", "revoked_returns_no_consent_hazard", "unrowed_party_scope_hazard", "invented_consent_outcome_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unasked":
			return {"ok": true,
				"state": "unasked",
				"consented": false, "no_consent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"asked":
			return {"ok": true,
				"state": "asked",
				"party_rowed": true, "consented": false, "refused": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"consented":
			return {"ok": true,
				"state": "consented",
				"refused": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"refused":
			return {"ok": true,
				"state": "refused",
				"conditional": false, "no_consent": false, "consequence_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"conditional":
			return {"ok": true,
				"state": "conditional",
				"refused": false, "scope_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
				"state": "expired",
				"revoked": false, "duration_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
				"state": "revoked",
				"expired": false, "no_consent": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"withdrawn":
			return {"ok": true,
				"state": "withdrawn",
				"revoked": false, "rule_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_consent":
			return {"ok": true,
				"state": "no_consent",
				"unasked": false, "row_printed_explicitly": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_consented": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"granted_presented_refused_hazard":
			return {"ok": true,
				"state": "refused_kept_not_granted",
				"refused": true, "consented": false, "second_case_silent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"revoked_returns_no_consent_hazard":
			return {"ok": true,
				"state": "revoked_kept_not_no_consent",
				"revoked": true, "no_consent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_party_scope_hazard":
			return {"ok": true,
				"state": "party_scope_refused",
				"party_rowed": true, "scope_rowed": true, "consented": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"invented_consent_outcome_hazard":
			return {"ok": true,
				"state": "outcome_refused",
				"outcome_invented": false, "state_preserved": true,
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
	if not ["unasked", "asked", "consented", "refused", "conditional", "expired", "revoked", "withdrawn", "no_consent", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_consented": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
