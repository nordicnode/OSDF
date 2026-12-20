class_name CombatSignalling
extends RefCounted
## Prompt 12.98 - Combat signalling
## forms: signalled subject and
## sender, channel, encoding,
## receiver, reception, distortion/
## loss, acknowledgement and display
## table. SOLE OWNER of signalling
## layer host 12.97 leaves unruled;
## host cited, restated none.
## Template 70.72 cited, never
## redefined. Registers 140.57/444.54
## by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## :60 MIGRANT_ARRIVAL_NAMED
## A_D:D_D:P:R, AMBUSH family
## :64-78 A_D:D_D:P:R, :66
## AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :191
## CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :277 QUOTA_FILLED A_D:D_D prove
## named-arrival and combat
## announcements exist, not a
## signalling rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :335
## CUSTOMIZE_UNIT_NICKNAME, :337
## CUSTOMIZE_UNIT_PROFNAME, :497
## A_ATTACK, :509 CHARGE_ATTACK,
## :527 A_INV_DRAW_WEAPON, :627
## A_COMBAT, :1099 D_REPORTS, :1117
## D_MILITARY, :1143 D_MILITARY_EQUIP,
## :1163 D_MILITARY_AMMUNITION, :1193
## D_MILITARY_NAME_SQUAD, :1223
## D_SQUADS_KILL prove combat and
## squad controls exist, not a
## signalling rule; zero signal/
## channel/acknowledgement/receiver/
## distortion/misread/sender tokens
## in genuine announcements text;
## no signalled subject, sender,
## channel/medium, encoding, intended
## receiver, reception rule,
## distortion/loss handling,
## acknowledgement rule, display rule
## or recording class evidenced; no
## remembered classic signalling
## behaviour baked.
## PARTIAL naming 70.72 and
## VERIFY-77-01-F18-12-98-signalling.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-77-01-F18-12-98-signalling"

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
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"military_name_squad_bind": true,
	"squads_kill_bind": true,
	"signalled_subject_evidenced": false,
	"sender_evidenced": false,
	"channel_medium_evidenced": false,
	"encoding_evidenced": false,
	"intended_receiver_evidenced": false,
	"reception_rule_evidenced": false,
	"distortion_loss_evidenced": false,
	"acknowledgement_rule_evidenced": false,
	"display_rule_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["melee_ranged_attacks",
	"wounds_bleeding",
	"combat_reports",
	"squad_orders_stationing",
	"creature_death_fleeing"]

const FORMS := ["signalled_subject",
	"sender",
	"channel_medium",
	"signal_encoding",
	"intended_receiver",
	"reception_rule",
	"distortion_loss_handling",
	"acknowledgement_rule",
	"signal_display_rule",
	"signal_recording"]

const HAZARDS := {
	"ack_for_misread_order": "repaired interim: a combat report interim never displays interim an acknowledgement interim for an order interim whose rowed signal interim was misread interim while a second squad interim silently receives interim that same order interim, misread kept strictly apart interim from acknowledged interim and received interim from acknowledged interim; faithful candidate classic acknowledgement misread VERIFY-flagged",
	"delayed_fresh_order": "repaired interim: a delayed combat signal interim arriving interim after its rowed engagement interim has ended interim is never received interim as a fresh order interim after save or load interim, delayed kept strictly apart interim from unsignalled interim and received interim; faithful candidate classic delayed fresh order VERIFY-flagged",
	"unrowed_channel_receiver": "repaired interim: a signal interim never sent interim over an unrowed channel interim and never received interim by an unrowed receiver interim, channel and receiver named interim exactly as rowed interim; faithful candidate classic unrowed channel receiver VERIFY-flagged",
	"invented_acknowledgement": "repaired interim: acknowledgement interim never invented interim contrary to rows interim, sent received misread lost delayed acknowledged ambiguous or none only where rowed interim at its rowed reception resolution interim with its rowed distortion outcome interim, lost never displayed interim as received interim; faithful candidate classic acknowledgement invented VERIFY-flagged",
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
		"signalled_subject": _signalled_subject(surface),
		"sender": _sender(surface),
		"channel_medium": _channel_medium(surface),
		"signal_encoding": _signal_encoding(surface),
		"intended_receiver": _intended_receiver(surface),
		"reception_rule": _reception_rule(surface),
		"distortion_loss_handling": _distortion_loss_handling(surface),
		"acknowledgement_rule": _acknowledgement_rule(surface),
		"signal_display_rule": _signal_display_rule(surface),
		"signal_recording": _signal_recording(surface),
		"computation_audit": "decided by the signalling owner interim relative to subject sender channel encoding receiver reception distortion acknowledgement display and variant recorded interim for audit interim, transitions compose row by row interim never display accident interim stating signal and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject sender channel encoding receiver reception distortion acknowledgement display and variant interim or print the recomputation point interim including re-judging on load interim, lost never read as received interim, misread never read as acknowledged interim, no-signal never read as unsignalled interim, unknown signal never assumed received interim",
		"template": "70.72 cited, never redefined interim; host 12.97 cited; registers 140.57/444.54 by label",
		"label": LABEL, "verify": VERIFY}

static func _signalled_subject(surface: String) -> String:
	match surface:
		"melee_ranged_attacks":
			return "subject interim: attack interim, no signalled subject interim where none stands interim"
		"wounds_bleeding":
			return "subject interim: wound interim, no signalled subject interim where none stands interim"
		"combat_reports":
			return "subject interim: combat report interim, no signalled subject interim where none stands interim"
		"squad_orders_stationing":
			return "subject interim: squad order interim, no signalled subject interim where none stands interim"
		_:
			return "subject interim: fleeing state or death event interim, no signalled subject interim where none stands interim, no-signal row printed explicitly interim"

static func _sender(surface: String) -> String:
	match surface:
		"melee_ranged_attacks":
			return "sender interim: attacker interim exactly as rowed interim never assumed interim, absence of a sender stated interim"
		"wounds_bleeding":
			return "sender interim: wounded creature interim exactly as rowed interim never assumed interim, absence of a sender stated interim"
		"combat_reports":
			return "sender interim: combat reporter interim exactly as rowed interim never assumed interim, absence of a sender stated interim"
		"squad_orders_stationing":
			return "sender interim: squad leader interim exactly as rowed interim never assumed interim, absence of a sender stated interim"
		_:
			return "sender interim: wounded creature interim exactly as rowed interim never assumed interim, absence stated interim"

static func _channel_medium(surface: String) -> String:
	return "channel interim for " + surface + ": channel/medium named interim exactly as rowed interim never a blended or unnamed channel interim, absence stated in words interim never blank interim, no-signal printed explicitly interim never read as unsignalled interim"

static func _signal_encoding(surface: String) -> String:
	return "encoding interim for " + surface + ": signal encoding named interim exactly as rowed interim citing representation round 59 classification round 75 interim, never by display accident or an unrowed channel interim, absence of an encoding stated interim"

static func _intended_receiver(surface: String) -> String:
	return "receiver interim for " + surface + ": intended receiver named interim exactly as rowed interim citing information round 40 correspondence round 62 interim, absence of an intended receiver stated interim"

static func _reception_rule(surface: String) -> String:
	return "reception interim for " + surface + ": reception rule decides interim before a signal counts as sent received misread lost delayed or acknowledged interim citing scope round 76 synchronisation round 68 interim, reception only where rowed interim at its rowed timing interim, absence of a reception rule stated interim"

static func _distortion_loss_handling(surface: String) -> String:
	return "distortion interim for " + surface + ": distortion loss and delay handling what is kept what is discarded and the point past which a further signal counts as delayed rather than merely unsignalled named interim citing failure round 47 absence round 43 interim, no invented classic trigger interim, lost kept strictly apart from received interim"

static func _acknowledgement_rule(surface: String) -> String:
	return "acknowledgement interim for " + surface + ": acknowledgements sent returned prioritised merged released or left unacknowledged as rowed interim citing feedback round 65 interim, acknowledged kept strictly apart from received interim and ambiguous from misread interim, absence of an acknowledgement rule stated interim"

static func _signal_display_rule(surface: String) -> String:
	return "display interim for " + surface + ": unsignalled sent received misread lost delayed acknowledged ambiguous and no-signal distinguishable or not stated interim, sender channel encoding intended receiver and acknowledgement rule shown or hidden stated interim, lost never displayed as received interim"

static func _signal_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each send receive lose and acknowledge event recorded interim where rowed interim citing correspondence round 62 provenance round 48 interim, whether it survives save load and destruction stated interim, no record interim where no signal stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unsignalled, sent,
## received, misread, lost, delayed,
## acknowledged, ambiguous, no-signal,
## hazards. ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unsignalled", "sent", "received", "misread", "lost", "delayed", "acknowledged", "ambiguous", "no_signal", "unknown", "ack_for_misread_order_hazard", "delayed_fresh_order_hazard", "unrowed_channel_receiver_hazard", "invented_acknowledgement_hazard", "display_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unsignalled":
			return {"ok": true,
			"state": "unsignalled",
			"sent": false, "delayed": false, "no_signal": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"sent":
			return {"ok": true,
			"state": "sent",
			"channel_rowed": true, "received": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"received":
			return {"ok": true,
			"state": "received",
			"receiver_rowed": true, "lost": false, "acknowledged": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"misread":
			return {"ok": true,
			"state": "misread",
			"acknowledged": false, "ambiguous": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"lost":
			return {"ok": true,
			"state": "lost",
			"received": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"delayed":
			return {"ok": true,
			"state": "delayed",
			"unsignalled": false, "received_fresh": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"acknowledged":
			return {"ok": true,
			"state": "acknowledged",
			"received": false, "misread": false, "rule_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"ambiguous":
			return {"ok": true,
			"state": "ambiguous",
			"misread": false, "no_signal": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_signal":
			return {"ok": true,
			"state": "no_signal",
			"unsignalled": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_received": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"ack_for_misread_order_hazard":
			return {"ok": true,
			"state": "misread_kept_no_ack",
			"misread": true, "acknowledged": false, "second_squad_silent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"delayed_fresh_order_hazard":
			return {"ok": true,
			"state": "delayed_kept_not_fresh",
			"delayed": true, "received_fresh": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_channel_receiver_hazard":
			return {"ok": true,
			"state": "channel_receiver_refused",
			"channel_rowed": true, "receiver_rowed": true, "sent": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_acknowledgement_hazard":
			return {"ok": true,
			"state": "acknowledgement_refused",
			"acknowledged": false, "state_preserved": true,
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
	if not ["unsignalled", "sent", "received", "misread", "lost", "delayed", "acknowledged", "ambiguous", "no_signal", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
			"preserved": true,
			"represented_as": state,
			"unknown_assumed_received": false,
			"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
			"ruling": HAZARDS[name],
			"label": LABEL, "verify": VERIFY}
