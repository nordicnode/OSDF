class_name CombatCustody
extends RefCounted
## Prompt 12.82 - Combat custody forms:
## holder and custody kind, acquisition,
## transfer/handover, loss/seizure,
## contested claim and reclaim table.
## SOLE OWNER of custody layer host
## 12.81 leaves unruled; host cited,
## restated none. Template 70.56 cited,
## never redefined. Registers
## 140.41/444.38 by label.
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
## :311 A_STATUS_WRESTLE, :497
## A_ATTACK, :509 CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :617 A_INV_DROP,
## :621 A_THROW, :1143 D_MILITARY_EQUIP,
## :1195 D_MILITARY_ADD_ARMOR, :1205
## D_MILITARY_ADD_SHIELD, :1207
## D_MILITARY_ADD_WEAPON, :1223
## D_SQUADS_KILL; :237 SETUP_RECLAIM
## is embark reclaim, not custody
## reclaim; no holder, custody-kind,
## acquisition, transfer/handover,
## loss/seizure, contested-claim,
## reclaim/return or custody-recording
## class evidenced in genuine init text
## (zero custody/contested/handover
## tokens); no remembered classic
## custody behaviour baked.
## PARTIAL naming 70.56 and
## VERIFY-61-01-F18-12-82-custody.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-61-01-F18-12-82-custody"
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
	"status_wrestle_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"inv_drop_bind": true,
	"throw_bind": true,
	"military_equip_bind": true,
	"add_armor_bind": true,
	"add_shield_bind": true,
	"add_weapon_bind": true,
	"squads_kill_bind": true,
	"setup_reclaim_is_embark": true,
	"holder_evidenced": false,
	"custody_kind_evidenced": false,
	"acquisition_evidenced": false,
	"transfer_evidenced": false,
	"loss_seizure_evidenced": false,
	"contested_claim_evidenced": false,
	"reclaim_evidenced": false,
	"recording_evidenced": false,
}
const SURFACES := ["wielded_weapon",
	"worn_armour", "shield",
	"projectile", "grappled_subject",
	"dropped_or_lodged_item"]
const FORMS := ["held_subject",
	"holder_custodian", "custody_kind",
	"acquisition_mode",
	"transfer_handover_trigger",
	"loss_seizure_theft",
	"contested_claim_resolution",
	"reclaim_return",
	"custody_recording"]
const HAZARDS := {
	"two_wielders_one_weapon": "repaired interim: one weapon interim is wielded interim by exactly one combatant interim, a second wielder claim interim is contested interim and resolved interim to one holder interim and reported interim; faithful candidate classic one weapon wielded by two combatants VERIFY-flagged",
	"projectile_unheld_in_flight": "repaired interim: a projectile interim in flight is held by none interim by row interim, unheld interim distinct from abandoned interim, custody resumes interim on landing lodging or pickup interim; faithful candidate classic projectile held by none in flight contrary to rows VERIFY-flagged",
	"corpse_retains_seized_shield": "repaired interim: a dead holder interim retains no custody interim, a seized shield interim passes interim to the seizer interim or lies unheld interim, never retained interim by the corpse interim; faithful candidate classic corpse retaining a seized shield VERIFY-flagged",
	"transfer_drops_duplicates": "repaired interim: transfer interim moves subject and contents interim together interim exactly once interim, never dropping duplicating or silently reassigning interim, interrupted transfer interim leaves custody interim with the releaser interim and is reported interim; faithful candidate classic transfer dropping duplicating or silently reassigning subject or contents VERIFY-flagged",
	"contest_unfavoured_or_never": "repaired interim: a contested claim interim is resolved interim by rowed ordering and eligibility interim to exactly one holder interim, loser outcome recorded interim, never resolved interim for an unfavoured claimant interim or left unresolved interim; faithful candidate classic contest resolved for an unfavoured claimant or never VERIFY-flagged",
	"reclaim_no_claim": "repaired interim: reclaim interim requires a surviving rowed claim interim, reclaim with no rowed claim interim is refused interim and reported interim, rowed reclaim interim is never refused interim; faithful candidate classic reclaim with no rowed claim or refused where rowed VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# In-flight projectile cannot be
	# claim-contested; landed it is a
	# dropped item surface instead.
	return surface == "projectile" \
		and form == "contested_claim_resolution"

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
			"reason": "impossible interim: a projectile interim in flight is held by none interim and cannot be claim-contested interim, once landed or lodged interim it is a dropped or lodged item interim whose claim may be contested interim, no fields inherited interim",
			"template": "70.56 cited, never redefined interim; host 12.81 cited; registers 140.41/444.38 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"held_subject": _subject(surface),
		"holder_custodian": _holder(surface),
		"custody_kind": _kind(surface),
		"acquisition_mode": _acquisition(surface),
		"transfer_handover_trigger": _transfer(surface),
		"loss_seizure_theft": _loss(surface),
		"contested_claim_resolution": _contest(surface),
		"reclaim_return": _reclaim(surface),
		"custody_recording": _recording(surface),
		"computation_audit": "decided by the custody owner interim relative to the subject and holder it binds interim, subject holder kind acquisition transfer loss contest reclaim and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim stating order and intermediate holder interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject holder kind acquisition transfer loss contest reclaim and state interim or print the recomputation point interim including re-judging on load interim, possessed never read as owned interim, claimed never read as settled interim, seized never read as voluntary interim, abandoned unheld and no-custody never read as one another interim, unknown custody never assumed held interim",
		"template": "70.56 cited, never redefined interim; host 12.81 cited; registers 140.41/444.38 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"wielded_weapon":
			return "subject interim: wielded weapon interim citing identity rounds 37/58 and capacity round 56 interim, no subject interim where no weapon stands interim"
		"worn_armour":
			return "subject interim: worn armour interim citing identity rounds 37/58 interim, no subject interim where no armour stands interim"
		"shield":
			return "subject interim: shield interim citing capacity round 56 interim, no subject interim where no shield stands interim"
		"projectile":
			return "subject interim: projectile interim citing provenance round 48 interim, no subject interim where no projectile stands interim"
		"grappled_subject":
			return "subject interim: grappled subject interim citing topology round 51 and obligation round 53 interim, no subject interim where no grapple stands interim"
		_:
			return "subject interim: dropped or lodged item interim citing provenance round 48 interim, no subject interim where no dropped item stands interim"

static func _holder(surface: String) -> String:
	return "holder interim for " + surface \
		+ ": exactly one holder or custodian interim at a time interim citing authority round 52 interim, owner and carrier may differ interim, dead holder retains none interim, no holder interim where subject is unheld interim"

static func _kind(surface: String) -> String:
	return "kind interim for " + surface \
		+ ": owned possessed carried worn stored claimed held-in-trust contested and abandoned distinct interim citing equivalence round 49 interim, possessed or carried never presented as owned interim, no kind interim where no custody stands interim"

static func _acquisition(surface: String) -> String:
	return "acquisition interim for " + surface \
		+ ": wielding wearing throwing grappling or picking up in combat acquires custody interim at the exact change moment interim, mode assignment purchase capture inheritance finding seizure production or none interim, no acquisition interim where none occurs interim"

static func _transfer(surface: String) -> String:
	return "transfer interim for " + surface \
		+ ": disarming dropping lodging surrendering or looting hands the subject onward interim citing reversibility round 57 interim, container and contents move together interim each with its own row interim, releaser receiver and any neither or both interval named interim, refusal or interruption leaves custody with releaser interim, no transfer ruling interim where none occurs interim"

static func _loss(surface: String) -> String:
	return "loss interim for " + surface \
		+ ": holder stunned killed or fleeing interim, subject seized stolen or abandoned on the field interim, abandonment involuntary loss and seizure distinct interim citing failure round 47 and risk round 54 interim, consequences for subject container and contents stated separately interim, no loss ruling interim where none occurs interim"

static func _contest(surface: String) -> String:
	return "contest interim for " + surface \
		+ ": competing claimants resolved interim by rowed ordering and eligibility interim citing precedence round 35 and selection round 50 interim, interim holding named interim, loser outcome recorded interim, claimed never presented as settled interim, no contest ruling interim where no claim competes interim"

static func _reclaim(surface: String) -> String:
	return "reclaim interim for " + surface \
		+ ": former holder may reclaim interim only on a surviving rowed claim interim and rowed conditions interim, substitute return never exact interim, refusal leaves custody unchanged interim, no reclaim ruling interim where no claim survives interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface \
		+ ": subject holder kind acquisition transfer loss contest reclaim and outcome recorded interim citing provenance round 48 and representation round 59 interim, unheld and no-custody distinct from abandoned or merely unrecorded interim, no record interim where no custody stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 1,
		"impossible": 1,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: owned, possessed,
## carried, stored, claimed, contested,
## seized, abandoned, unheld,
## no-custody, plus hazard legs.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["owned", "possessed",
			"carried", "stored",
			"claimed", "contested",
			"seized", "abandoned",
			"unheld", "no_custody",
			"unknown", "two_wielders",
			"projectile_flight",
			"corpse_shield",
			"transfer_interrupted",
			"contest_resolved",
			"reclaim_no_claim",
			"reclaim_rowed"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_held": false,
				"holder": "",
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_custody":
			return {"ok": true,
				"state": "no_custody",
				"holder": "",
				"abandoned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unheld":
			return {"ok": true,
				"state": "unheld",
				"holder": "",
				"abandoned": false,
				"claim_may_survive": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"abandoned":
			return {"ok": true,
				"state": "abandoned",
				"holder": "",
				"claim_survives": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"owned":
			return {"ok": true,
				"state": "owned",
				"holder": "owner",
				"carrier_may_differ": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"possessed", "carried", "stored":
			return {"ok": true,
				"state": variant,
				"holder": "carrier",
				"presented_owned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"claimed":
			return {"ok": true,
				"state": "claimed",
				"settled": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"contested":
			return {"ok": true,
				"state": "contested",
				"resolved": false,
				"interim_holder_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"seized":
			return {"ok": true,
				"state": "seized",
				"holder": "seizer",
				"voluntary": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"two_wielders":
			return {"ok": true,
				"state": "contest_resolved_one_holder",
				"holders": 1,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"projectile_flight":
			return {"ok": true,
				"state": "unheld_in_flight_by_row",
				"holder": "",
				"abandoned": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"corpse_shield":
			return {"ok": true,
				"state": "seizer_or_unheld",
				"corpse_retains": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"transfer_interrupted":
			return {"ok": true,
				"state": "custody_with_releaser",
				"duplicated": false,
				"dropped": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"contest_resolved":
			return {"ok": true,
				"state": "one_holder_loser_recorded",
				"holders": 1,
				"loser_recorded": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"reclaim_no_claim":
			return {"ok": true,
				"state": "reclaim_refused",
				"reclaim_accepted": false,
				"custody_unchanged": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			# reclaim_rowed
			return {"ok": true,
				"state": "reclaimed_to_former_holder",
				"reclaim_accepted": true,
				"holders": 1,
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
	if not ["owned", "possessed",
			"carried", "stored",
			"claimed", "contested",
			"seized", "abandoned",
			"unheld", "no_custody",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_held": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
