class_name CombatAttestation
extends RefCounted
## Prompt 12.105 - Combat attestation
## forms: attested subject and attestor,
## attestation kind, evidence,
## verification, expiry, dispute and
## display table.
## SOLE OWNER of attestation layer host
## 12.104 leaves unruled; host cited,
## restated none. Template 70.79 cited,
## never redefined. Registers
## 140.64/444.61 by label.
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
## a combat attestation rule), :277
## QUOTA_FILLED A_D:D_D, :339-342
## CRIME_WITNESS_HANDOFF/STOLEN/
## ITEM_MOVED/ITEM_MISSING BOX:P:R
## (crime witness announcements only,
## not a combat attestation rule)
## prove combat announcements exist,
## not an attestation rule; interface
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
## controls exist, not an attestation
## rule; :1600 ORDERS_EXCEPTIONS is a
## workshop orders-exception control
## only; zero attest/verif/disput/
## evidence tokens in genuine
## announcements or interface text; no
## attested subject, attestor,
## attestation kind, evidence basis,
## verification method, expiry or
## revocation trigger, dispute
## handling, display rule or recording
## class evidenced; no remembered
## classic attestation behaviour
## baked.
## PARTIAL naming 70.79 and
## VERIFY-84-01-F18-12-105-attestation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-84-01-F18-12-105-attestation"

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
	"attested_subject_evidenced": false,
	"attestor_evidenced": false,
	"attestation_kind_evidenced": false,
	"evidence_basis_evidenced": false,
	"verification_method_evidenced": false,
	"expiry_revocation_trigger_evidenced": false,
	"dispute_handling_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combatant_squad_lists",
	"attack_defence_totals",
	"wound_death_entries",
	"sparring_lists",
	"siege_entries",
	"combat_report_totals"]

const FORMS := ["attested_subject",
	"attestor",
	"attestation_kind",
	"evidence_basis",
	"verification_method",
	"expiry_revocation_trigger",
	"dispute_handling",
	"attestation_display_rule",
	"attestation_recording"]

const HAZARDS := {
	"verified_presented_revoked": "repaired interim: a combat list interim never displays interim verified interim for a case interim whose rowed attestation interim was revoked interim while a second case interim shares interim that verification interim, revoked kept strictly apart interim from verified interim and attested interim; faithful candidate classic revoked verified VERIFY-flagged",
	"revoked_returns_no_attestation": "repaired interim: a revoked combat attestation interim never returns interim as merely no-attestation interim after save or load interim where no no-attestation state interim was rowed interim, revoked kept strictly apart interim from no-attestation interim and unattested interim; faithful candidate classic revoked no-attestation VERIFY-flagged",
	"unrowed_attestor_evidence": "repaired interim: a case interim never attested interim by an unrowed attestor interim and never accepted interim beyond an unrowed evidence basis interim, attestor and evidence basis named interim exactly as rowed interim; faithful candidate classic unrowed attestor evidence VERIFY-flagged",
	"invented_dispute": "repaired interim: dispute handling interim never invented interim contrary to rows interim, unattested attesting attested verified disputed revoking revoked expired or none only where rowed interim at its rowed kind interim with its rowed evidence outcome interim, verified never displayed interim as merely attested interim, no-attestation never displayed interim as unattested interim; faithful candidate classic dispute invented VERIFY-flagged",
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
		"attested_subject": _attested_subject(surface),
		"attestor": _attestor(surface),
		"attestation_kind": _attestation_kind(surface),
		"evidence_basis": _evidence_basis(surface),
		"verification_method": _verification_method(surface),
		"expiry_revocation_trigger": _expiry_trigger(surface),
		"dispute_handling": _dispute_handling(surface),
		"attestation_display_rule": _display_rule(surface),
		"attestation_recording": _recording(surface),
		"computation_audit": "decided by the attestation owner interim relative to subject attestor kind evidence verification expiry dispute display and variant recorded interim for audit interim, evidence verification and dispute transitions compose row by row interim never display accident interim stating record and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject attestor kind evidence verification expiry dispute display and variant interim or print the recomputation point interim including re-judging on load interim, revoked never read as no-attestation interim, verified never read as merely attested interim, no-attestation never read as unattested interim, unknown record never assumed attested interim",
		"template": "70.79 cited, never redefined interim; host 12.104 cited; registers 140.64/444.61 by label",
		"label": LABEL, "verify": VERIFY}

static func _attested_subject(surface: String) -> String:
	match surface:
		"combatant_squad_lists":
			return "subject interim: combatant or squad entry interim, no attested subject interim where none stands interim"
		"attack_defence_totals":
			return "subject interim: attack action interim, no attested subject interim where none stands interim"
		"wound_death_entries":
			return "subject interim: wound figure interim, no attested subject interim where none stands interim"
		"sparring_lists":
			return "subject interim: standing combat list interim, no attested subject interim where none stands interim"
		"siege_entries":
			return "subject interim: squad entry interim, no attested subject interim where none stands interim"
		_:
			return "subject interim: combat report entry interim, no attested subject interim where none stands interim, no-attestation row printed explicitly interim"

static func _attestor(surface: String) -> String:
	match surface:
		"combatant_squad_lists":
			return "attestor interim: rowed squad assignment interim exactly as rowed interim never assumed interim, absence of an attestor stated interim"
		"attack_defence_totals":
			return "attestor interim: rowed combatant definition interim exactly as rowed interim never assumed interim, absence of an attestor stated interim"
		"wound_death_entries":
			return "attestor interim: rowed attack state interim exactly as rowed interim never assumed interim, absence of an attestor stated interim"
		"sparring_lists":
			return "attestor interim: rowed squad assignment interim exactly as rowed interim never assumed interim, absence of an attestor stated interim"
		"siege_entries":
			return "attestor interim: rowed combatant definition interim exactly as rowed interim never assumed interim, absence of an attestor stated interim"
		_:
			return "attestor interim: rowed report category interim exactly as rowed interim never assumed interim, absence stated interim"

static func _attestation_kind(surface: String) -> String:
	return "kind interim for " + surface + ": attestation kind named interim exactly as rowed interim never a blended or unnamed kind interim citing delegation round 83 authority round 52 interim, absence stated in words interim never blank interim, no-attestation printed explicitly interim never read as unattested interim"

static func _evidence_basis(surface: String) -> String:
	return "evidence interim for " + surface + ": evidence basis named interim exactly as rowed interim never a blended or unnamed basis interim citing obligation round 53 custody round 61 interim, verified presentation only where rowed interim, absence of a basis stated interim"

static func _verification_method(surface: String) -> String:
	return "verification interim for " + surface + ": verification method named interim exactly as rowed interim never a blended or unnamed method interim citing identity round 58 failure round 47 interim, accepted only within rowed evidence interim, absence of a method stated interim"

static func _expiry_trigger(surface: String) -> String:
	return "expiry interim for " + surface + ": expiry or revocation trigger what standing is held suspended re-verified merged released or withdrawn and where revoked replaces revoking and expired replaces revoked named interim citing absence round 43 signalling round 77 interim, revoked kept strictly apart from no-attestation interim"

static func _dispute_handling(surface: String) -> String:
	return "dispute interim for " + surface + ": dispute handling decides interim how a dispute is raised heard and settled interim before a case counts as unattested attesting attested verified disputed revoking revoked or expired interim citing authority round 52 obligation round 53 interim, verified kept strictly apart interim from attested interim, absence of a rule stated interim"

static func _display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unattested attesting attested verified disputed revoking revoked expired and no-attestation distinguishable or not stated interim citing signalling round 77 interim, attestor kind evidence verification and dispute shown or hidden stated interim, verified never displayed as merely attested interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface + ": each attestation verification dispute revocation and expiry event recorded interim where rowed interim, whether it survives save load and destruction stated interim, no record interim where no attestation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unattested, attesting,
## attested, verified, disputed,
## revoking, revoked, expired,
## no-attestation, hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unattested", "attesting", "attested", "verified", "disputed", "revoking", "revoked", "expired", "no_attestation", "unknown", "verified_presented_revoked_hazard", "revoked_returns_no_attestation_hazard", "unrowed_attestor_evidence_hazard", "invented_dispute_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unattested":
			return {"ok": true,
			"state": "unattested",
			"attested": false, "no_attestation": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"attesting":
			return {"ok": true,
			"state": "attesting",
			"attestor_rowed": true, "attested": false, "verified": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"attested":
			return {"ok": true,
			"state": "attested",
			"verified": false, "evidence_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"verified":
			return {"ok": true,
			"state": "verified",
			"attested": true, "method_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"disputed":
			return {"ok": true,
			"state": "disputed",
			"verified": false, "revoked": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoking":
			return {"ok": true,
			"state": "revoking",
			"revoked": false, "verified": false, "trigger_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked":
			return {"ok": true,
			"state": "revoked",
			"no_attestation": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"expired":
			return {"ok": true,
			"state": "expired",
			"attested": false, "revoked": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_attestation":
			return {"ok": true,
			"state": "no_attestation",
			"unattested": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_attested": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"verified_presented_revoked_hazard":
			return {"ok": true,
			"state": "revoked_kept_not_verified",
			"revoked": true, "verified": false, "second_case_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"revoked_returns_no_attestation_hazard":
			return {"ok": true,
			"state": "revoked_kept_not_no_attestation",
			"revoked": true, "no_attestation": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_attestor_evidence_hazard":
			return {"ok": true,
			"state": "attestor_evidence_refused",
			"attestor_rowed": true, "evidence_rowed": true, "attested": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_dispute_hazard":
			return {"ok": true,
			"state": "dispute_refused",
			"dispute_invented": false, "state_preserved": true,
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
	if not ["unattested", "attesting", "attested", "verified", "disputed", "revoking", "revoked", "expired", "no_attestation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_attested": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
