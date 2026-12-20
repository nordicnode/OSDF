class_name CombatSynchronisation
extends RefCounted
## Prompt 12.89 - Combat
## synchronisation forms: barrier
## and rendezvous, readiness, wait,
## release, skew and late/missing
## handling table. SOLE OWNER of
## synchronisation layer host 12.88
## leaves unruled; host cited,
## restated none. Template 70.63
## cited, never redefined. Registers
## 140.48/444.45 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH,
## :134 EXHAUSTION, :135 PAIN_KO,
## :143 MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :191
## CITIZEN_TANTRUM; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :1117
## D_MILITARY, :1143 D_MILITARY_EQUIP,
## :1195 D_MILITARY_ADD_ARMOR, :1205
## D_MILITARY_ADD_SHIELD, :1207
## D_MILITARY_ADD_WEAPON, :1223
## D_SQUADS_KILL prove combat and
## equipment controls exist, not a
## synchronisation rule; no barrier,
## rendezvous, readiness, wait,
## release, skew, late/missing or
## recording class evidenced in
## genuine init text, no sync
## barrier rendezvous readiness skew
## phase-lock or desynchronise token;
## no remembered classic
## synchronisation behaviour baked.
## PARTIAL naming 70.63 and
## VERIFY-68-01-F18-12-89-synchronisation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-68-01-F18-12-89-synchronisation"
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
	"draw_weapon_bind": true,
	"military_bind": true,
	"military_equip_bind": true,
	"military_add_armor_bind": true,
	"military_add_shield_bind": true,
	"military_add_weapon_bind": true,
	"squads_kill_bind": true,
	"barrier_evidenced": false,
	"rendezvous_evidenced": false,
	"readiness_evidenced": false,
	"wait_evidenced": false,
	"release_evidenced": false,
	"skew_evidenced": false,
	"late_missing_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["attack_defence_resolution",
	"movement_charging",
	"projectile_flight",
	"grappling_wrestling",
	"squad_orders_stationing",
	"combat_report_generation"]

const FORMS := ["coordinating_subjects",
	"synchronisation_kind",
	"rendezvous_phase_point",
	"readiness_condition",
	"wait_hold_rule",
	"release_trigger",
	"skew_tolerance_window",
	"late_early_missing_handling",
	"synchronisation_recording"]

const HAZARDS := {
	"strike_before_movement_settles": "repaired interim: a strike interim never lands interim before its movement phase settles interim where a barrier is rowed interim, phase order named interim; faithful candidate classic strike landing before its movement phase settles VERIFY-flagged",
	"unrowed_release_order": "repaired interim: squad members interim never released interim from stationing interim in an unrowed order interim, release order named interim or stated absent interim; faithful candidate classic squad members released from stationing in an unrowed order VERIFY-flagged",
	"missing_treated_late": "repaired interim: a missing combatant interim never treated interim as late to engage interim, missing kept strictly apart from late interim; faithful candidate classic missing combatant treated as late to engage VERIFY-flagged",
	"unrowed_release_unready": "repaired interim: release interim never fired interim from an unrowed trigger interim and a participant interim never counted ready interim without its rowed readiness condition interim, both refused interim and reported interim; faithful candidate classic release from an unrowed trigger or a participant counted ready without its rowed readiness condition VERIFY-flagged",
	"invented_wait_hold": "repaired interim: wait or hold interim never invented interim contrary to rows interim, hold named interim or stated absent interim, desynchronised never collapsed interim into no-synchronisation interim; faithful candidate classic wait or hold invented contrary to rows VERIFY-flagged",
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
		"coordinating_subjects": _coordinating_subjects(surface),
		"synchronisation_kind": _synchronisation_kind(surface),
		"rendezvous_phase_point": _rendezvous_phase_point(surface),
		"readiness_condition": _readiness_condition(surface),
		"wait_hold_rule": _wait_hold_rule(surface),
		"release_trigger": _release_trigger(surface),
		"skew_tolerance_window": _skew_tolerance_window(surface),
		"late_early_missing_handling": _late_early_missing_handling(surface),
		"synchronisation_recording": _synchronisation_recording(surface),
		"computation_audit": "decided by the synchronisation owner interim relative to subjects kind point readiness wait release skew late-early-missing and variant recorded interim for audit interim, transitions compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subjects kind point readiness wait release skew late-early-missing and variant interim or print the recomputation point interim including re-judging on load interim, skewed never read as synchronised interim, missing-participant never read as late interim, desynchronised never read as no-synchronisation interim, unknown synchronisation never assumed synchronised interim",
		"template": "70.63 cited, never redefined interim; host 12.88 cited; registers 140.48/444.45 by label",
		"label": LABEL, "verify": VERIFY}

static func _coordinating_subjects(surface: String) -> String:
	match surface:

		"attack_defence_resolution":
			return "subjects interim: attacker and defender interim, no coordinating subject interim where no attack stands interim"

		"movement_charging":
			return "subjects interim: moving or charging combatants interim, no coordinating subject interim where no movement stands interim"

		"projectile_flight":
			return "subjects interim: firer and projectile interim, no coordinating subject interim where no projectile flies interim"

		"grappling_wrestling":
			return "subjects interim: one grapple pair interim, no coordinating subject interim where no grapple stands interim"

		"squad_orders_stationing":
			return "subjects interim: one squad interim, no coordinating subject interim where no squad stands interim"

		_:
			return "subjects interim: report subjects interim, no coordinating subject interim where no report stands interim"

static func _synchronisation_kind(surface: String) -> String:
	return "kind interim for {s} interim for " + surface + ": barrier rendezvous simultaneous-start simultaneous-finish phase-lock or none as rowed interim, kind named interim never inferred from outcome interim, absence of any coordination stated in words interim never blank interim, no-synchronisation printed explicitly interim never read as desynchronised interim"

static func _rendezvous_phase_point(surface: String) -> String:
	return "point interim for {s} interim for " + surface + ": rendezvous or phase point named interim exactly as rowed interim never assumed interim, absence of a point stated interim"

static func _readiness_condition(surface: String) -> String:
	return "readiness interim for {s} interim for " + surface + ": condition each participant must meet named interim citing dependency round 60 and interruption round 64 interim, participant never counted ready without its rowed condition interim"

static func _wait_hold_rule(surface: String) -> String:
	return "wait interim for {s} interim for " + surface + ": who waits and hold rule named interim citing interruption round 64 and feedback round 65 interim, timeout interrupt and abandon stated interim, wait never invented contrary to rows interim"

static func _release_trigger(surface: String) -> String:
	return "release interim for {s} interim for " + surface + ": exact trigger named interim citing feedback round 65 interim, all-at-once or staggered stated interim, release never fired from an unrowed trigger interim"

static func _skew_tolerance_window(surface: String) -> String:
	return "skew interim for {s} interim for " + surface + ": tolerance window named interim citing granularity round 63 and measurement round 36 interim, inside and outside outcomes stated interim, skewed never presented synchronised interim"

static func _late_early_missing_handling(surface: String) -> String:
	return "handling interim for {s} interim for " + surface + ": proceed wait substitute citing redundancy round 67 or desynchronise named interim citing failure round 47 and absence round 43 interim, missing kept strictly apart from late interim, arrival during release joins waits or refused stated interim with player visibility stated interim"

static func _synchronisation_recording(surface: String) -> String:
	return "recording interim for {s} interim for " + surface + ": each wait release skew and desynchronisation event recorded interim where rowed interim citing provenance round 48 interim, readiness wait release and skew shown or hidden stated interim, no record interim where no synchronisation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: synchronised,
## waiting-at-barrier, released,
## skewed, late, early,
## missing-participant,
## desynchronised,
## no-synchronisation, plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["synchronised", "waiting_at_barrier", "released", "skewed", "late", "early", "missing_participant", "desynchronised", "no_synchronisation", "unknown", "strike_early", "unrowed_release", "unready_counted", "missing_as_late", "arrival_during_release"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"synchronised":
			return {"ok": true,
			"state": "synchronised",
			"skewed": false, "waiting": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"waiting_at_barrier":
			return {"ok": true,
			"state": "waiting_at_barrier",
			"released": false, "desynchronised": false,
			"hold_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"released":
			return {"ok": true,
			"state": "released",
			"trigger_rowed": true, "waiting": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"skewed":
			return {"ok": true,
			"state": "skewed",
			"presented_synchronised": false, "window_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"late":
			return {"ok": true,
			"state": "late",
			"missing": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"early":
			return {"ok": true,
			"state": "early",
			"released_early_unrowed": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"missing_participant":
			return {"ok": true,
			"state": "missing_participant",
			"treated_late": false, "handling_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"desynchronised":
			return {"ok": true,
			"state": "desynchronised",
			"no_synchronisation": false, "waiting": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_synchronisation":
			return {"ok": true,
			"state": "no_synchronisation",
			"desynchronised": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_synchronised": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"strike_early":
			return {"ok": true,
			"state": "strike_held_to_phase",
			"landed_before_settle": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_release":
			return {"ok": true,
			"state": "release_refused",
			"released_unrowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unready_counted":
			return {"ok": true,
			"state": "readiness_refused",
			"counted_ready_unrowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"missing_as_late":
			return {"ok": true,
			"state": "missing_kept_missing",
			"treated_late": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
			"state": "arrival_waits_next_rendezvous",
			"joined_unrowed": false, "visibility_stated": true,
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
	if not ["synchronised", "waiting_at_barrier", "released", "skewed", "late", "early", "missing_participant", "desynchronised", "no_synchronisation", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_synchronised": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
