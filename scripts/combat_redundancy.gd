class_name CombatRedundancy
extends RefCounted
## Prompt 12.88 - Combat redundancy
## forms: primary and backup,
## equivalence, activation,
## switchover, degradation and
## restoration table. SOLE OWNER of
## redundancy layer host 12.87
## leaves unruled; host cited,
## restated none. Template 70.62
## cited, never redefined. Registers
## 140.47/444.44 by label.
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
## redundancy rule; no primary,
## backup, equivalence, activation,
## switchover, degradation,
## restoration or recording class
## evidenced in genuine init text, no
## backup substitute redundancy
## standby fallback degraded restore
## switchover failover or primary
## token; no remembered classic
## redundancy behaviour baked.
## PARTIAL naming 70.62 and
## VERIFY-67-01-F18-12-88-redundancy.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-67-01-F18-12-88-redundancy"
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
	"primary_evidenced": false,
	"backup_evidenced": false,
	"equivalence_evidenced": false,
	"activation_evidenced": false,
	"switchover_evidenced": false,
	"degradation_evidenced": false,
	"restoration_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["melee_ranged_attacks",
	"weapon_shield_use",
	"armour_protection",
	"wrestling_grappling",
	"squad_orders",
	"retreat_combat_reports"]

const FORMS := ["primary_subject",
	"backup_substitute_subject",
	"redundancy_kind",
	"equivalence_requirement",
	"activation_trigger",
	"switchover_rule_cost",
	"degraded_capability",
	"restoration_rule",
	"redundancy_recording"]

const HAZARDS := {
	"both_primary_substitute_strike": "repaired interim: a combatant interim never strikes interim with both primary and substitute weapons interim in one action interim, exactly one interim strikes interim; faithful candidate classic combatant striking with both primary and substitute weapons in one action VERIFY-flagged",
	"degraded_presented_full": "repaired interim: a degraded unarmed mode interim never presented interim at full armed capability interim, reduction named interim; faithful candidate classic degraded unarmed mode presented at full armed capability VERIFY-flagged",
	"unrowed_trigger_ineligible": "repaired interim: backup interim never activated interim from an unrowed trigger interim and an ineligible substitute interim never accepted interim, both refused interim and reported interim; faithful candidate classic backup activated from an unrowed trigger or an ineligible substitute accepted VERIFY-flagged",
	"switchover_cost_invented": "repaired interim: switchover cost interim never silently invented interim contrary to rows interim, cost named interim or stated absent interim; faithful candidate classic switchover cost silently invented contrary to rows VERIFY-flagged",
	"restoration_collapsed_switchover": "repaired interim: restoration interim never collapsed interim into switchover interim, return to primary interim never instant and free interim unless rowed interim; faithful candidate classic restoration collapsed into switchover so return to primary happens instantly and free VERIFY-flagged",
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
		"primary_subject": _primary_subject(surface),
		"backup_substitute_subject": _backup_substitute_subject(surface),
		"redundancy_kind": _redundancy_kind(surface),
		"equivalence_requirement": _equivalence_requirement(surface),
		"activation_trigger": _activation_trigger(surface),
		"switchover_rule_cost": _switchover_rule_cost(surface),
		"degraded_capability": _degraded_capability(surface),
		"restoration_rule": _restoration_rule(surface),
		"redundancy_recording": _redundancy_recording(surface),
		"computation_audit": "decided by the redundancy owner interim relative to primary backup kind equivalence activation switchover degradation restoration and variant recorded interim for audit interim, transitions compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve primary backup kind equivalence activation switchover degradation restoration and variant interim or print the recomputation point interim including re-judging on load interim, degraded never read as primary-active interim, no-backup never read as backup-unavailable interim, contested-substitute never read as settled interim, unknown redundancy never assumed primary-active interim",
		"template": "70.62 cited, never redefined interim; host 12.87 cited; registers 140.47/444.44 by label",
		"label": LABEL, "verify": VERIFY}

static func _primary_subject(surface: String) -> String:
	match surface:

		"melee_ranged_attacks":
			return "subject interim: one primary weapon or tactic interim, no primary interim where no attack stands interim"

		"weapon_shield_use":
			return "subject interim: one primary weapon or shield interim, no primary interim where nothing is wielded interim"

		"armour_protection":
			return "subject interim: one primary armour piece interim, no primary interim where no armour is worn interim"

		"wrestling_grappling":
			return "subject interim: one primary limb or hold interim, no primary interim where no grapple stands interim"

		"squad_orders":
			return "subject interim: one primary combatant interim, no primary interim where no squad stands interim"

		_:
			return "subject interim: one primary tactic interim, no primary interim where no retreat or report stands interim"

static func _backup_substitute_subject(surface: String) -> String:
	return "backup interim for {s} interim for " + surface + ": substitute weapon or limb standby squad member or degraded unarmed mode exactly as rowed interim never assumed interim, absence of a backup stated in words interim never blank interim, no-backup printed explicitly interim never read as backup-unavailable interim"

static func _redundancy_kind(surface: String) -> String:
	return "kind interim for {s} interim for " + surface + ": duplicate standby substitute degraded-mode or none as rowed interim, kind named interim never inferred from outcome interim"

static func _equivalence_requirement(surface: String) -> String:
	return "equivalence interim for {s} interim for " + surface + ": what a substitute must match named interim citing equivalence round 49 and custody round 61 interim, ineligible substitute refused interim, absence of an equivalence path stated interim"

static func _activation_trigger(surface: String) -> String:
	return "activation interim for {s} interim for " + surface + ": trigger named interim citing failure round 47 and dependency round 60 interim, backup activated only on the rowed trigger interim, unrowed trigger refused interim"

static func _switchover_rule_cost(surface: String) -> String:
	return "switchover interim for {s} interim for " + surface + ": rule and cost named interim citing cost round 55 and interruption round 64 interim, no invented classic cost interim, primary and substitute never both strike in one action interim"

static func _degraded_capability(surface: String) -> String:
	return "degraded interim for {s} interim for " + surface + ": capability reduced while on backup named precisely interim citing capacity round 56 and granularity round 63 interim, degraded never presented at full primary capability interim"

static func _restoration_rule(surface: String) -> String:
	return "restoration interim for {s} interim for " + surface + ": return to primary as its own transition interim citing lifecycle round 41 and reversibility round 57 interim, never collapsed into switchover interim, never instant and free interim unless rowed interim, absence of a restoration path stated interim"

static func _redundancy_recording(surface: String) -> String:
	return "recording interim for {s} interim for " + surface + ": each activation switchover degradation and restoration event recorded interim where rowed interim citing provenance round 48 interim, contested substitute never presented settled interim, no record interim where no redundancy stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: primary-active,
## backup-active, substituted,
## degraded, failed-over, restored,
## no-backup, backup-unavailable,
## contested-substitute, plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["primary_active", "backup_active", "substituted", "degraded", "failed_over", "restored", "no_backup", "backup_unavailable", "contested_substitute", "unknown", "both_strike", "unrowed_trigger", "ineligible_substitute", "standby_enters", "primary_resumes"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"primary_active":
			return {"ok": true,
			"state": "primary_active",
			"backup_active": false, "degraded": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"backup_active":
			return {"ok": true,
			"state": "backup_active",
			"primary_active": false, "trigger_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"substituted":
			return {"ok": true,
			"state": "substituted",
			"equivalence_met": true, "ineligible_accepted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"degraded":
			return {"ok": true,
			"state": "degraded",
			"full_capability": false, "presented_full": false,
			"reduction_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"failed_over":
			return {"ok": true,
			"state": "failed_over",
			"primary_unavailable": true, "switchover_cost_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"restored":
			return {"ok": true,
			"state": "restored",
			"collapsed_into_switchover": false, "instant_free": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_backup":
			return {"ok": true,
			"state": "no_backup",
			"backup_unavailable": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"backup_unavailable":
			return {"ok": true,
			"state": "backup_unavailable",
			"no_backup": false, "backup_exists": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"contested_substitute":
			return {"ok": true,
			"state": "contested_substitute",
			"presented_settled": false, "competing_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_primary_active": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"both_strike":
			return {"ok": true,
			"state": "single_strike_only",
			"both_struck": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_trigger":
			return {"ok": true,
			"state": "activation_refused",
			"activated_unrowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"ineligible_substitute":
			return {"ok": true,
			"state": "substitute_refused",
			"ineligible_accepted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"standby_enters":
			return {"ok": true,
			"state": "standby_entered_on_trigger",
			"entered_unrowed": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
			"state": "primary_resumed_by_restoration",
			"resumed_instant_free": false,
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
	if not ["primary_active", "backup_active", "substituted", "degraded", "failed_over", "restored", "no_backup", "backup_unavailable", "contested_substitute", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_primary_active": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
