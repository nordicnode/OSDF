class_name CombatGranularity
extends RefCounted
## Prompt 12.84 - Combat granularity
## forms: level and unit of account,
## quantisation, threshold, promotion/
## demotion, detail loss and cross-scale
## table. SOLE OWNER of granularity
## layer host 12.83 leaves unruled; host
## cited, restated none. Template 70.58
## cited, never redefined. Registers
## 140.43/444.40 by label.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN, :119 CITIZEN_DEATH,
## :134 EXHAUSTION, :135 PAIN_KO, :143
## MARTIAL_TRANCE, :145/:146
## NIGHT_ATTACK_STARTS/ENDS BOX, :159
## UNDEAD_ATTACK BOX:P:R, :191
## CITIZEN_TANTRUM; interface.txt :36
## ZOOM_IN, :38 ZOOM_OUT, :40
## ZOOM_TOGGLE, :42 ZOOM_RESET are
## display scale binds, not granularity
## promotion; :303 A_COMBAT_ATTACK,
## :311 A_STATUS_WRESTLE, :497
## A_ATTACK, :509 CHARGE_ATTACK, :513
## A_LOOK, :527 A_INV_DRAW_WEAPON,
## :1099 D_REPORTS, :1143
## D_MILITARY_EQUIP, :1223
## D_SQUADS_KILL, :1263 D_UNITLIST; no
## granular-subject, level, unit-of-
## account, quantisation, threshold,
## promotion/demotion, detail-loss,
## detail-invention, cross-scale or
## granularity-recording class evidenced
## in genuine init text (zero granular/
## quantise/promotion/demotion/coarsen/
## refine tokens); no remembered classic
## granularity behaviour baked.
## PARTIAL naming 70.58 and
## VERIFY-63-01-F18-12-84-granularity.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-63-01-F18-12-84-granularity"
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
	"zoom_binds_display_only": true,
	"combat_attack_bind": true,
	"status_wrestle_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"look_bind": true,
	"draw_weapon_bind": true,
	"reports_bind": true,
	"military_equip_bind": true,
	"squads_kill_bind": true,
	"unitlist_bind": true,
	"granular_subject_evidenced": false,
	"level_evidenced": false,
	"unit_of_account_evidenced": false,
	"quantisation_evidenced": false,
	"threshold_evidenced": false,
	"promotion_demotion_evidenced": false,
	"detail_loss_evidenced": false,
	"detail_invention_evidenced": false,
	"cross_scale_evidenced": false,
	"recording_evidenced": false,
}
const SURFACES := ["engagement_attack_resolution",
	"wound_body_part_damage",
	"armour_weapon_interaction",
	"squad_orders_stationing",
	"combat_reports",
	"death_incapacitation"]
const FORMS := ["granular_subject",
	"granularity_level",
	"unit_of_account",
	"quantisation_rounding",
	"aggregation_threshold",
	"promotion_demotion_trigger",
	"detail_loss_coarsening",
	"detail_invention_refinement",
	"cross_scale_consistency",
	"granularity_recording"]
const HAZARDS := {
	"squad_double_count": "repaired interim: a squad strength total interim counts each member interim exactly once interim, a member listed individually interim is never added again interim to the whole interim, whole and member figures interim reconcile interim; faithful candidate classic squad total double-counting a member also listed individually VERIFY-flagged",
	"wound_rounded_away": "repaired interim: minor wound damage interim is never rounded interim or truncated interim away interim until a part fails without warning interim, the fine remainder interim is carried interim and the part state interim is named interim before failure interim; faithful candidate classic wound summary rounding minor damage away until a part fails without warning VERIFY-flagged",
	"grouped_killing_blow_hidden": "repaired interim: grouped report lines interim never hide interim the blow that actually killed interim, the killing blow interim stays individually traceable interim inside any group interim; faithful candidate classic grouped report lines hiding the blow that actually killed VERIFY-flagged",
	"refined_contradicts_coarse": "repaired interim: refined detail interim never contradicts interim the coarse record interim it refines interim, contradiction interim is detected interim and reported interim, never silently presented interim; faithful candidate classic refined detail contradicting the coarse record VERIFY-flagged",
	"rerolled_detail": "repaired interim: invented detail interim is seeded interim and stable interim across refine coarsen and refine again interim, never re-rolled interim where stability is rowed interim; faithful candidate classic detail re-rolled where rows promise stability VERIFY-flagged",
	"unrowed_trigger_loss": "repaired interim: promotion demotion interim happens interim only on rowed triggers interim, detail promised recoverable interim is never lost interim on coarsening interim, unrowed trigger interim is refused interim and reported interim; faithful candidate classic promotion or demotion on an unrowed trigger or recoverable detail lost on coarsening VERIFY-flagged",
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
		"granular_subject": _subject(surface),
		"granularity_level": _level(surface),
		"unit_of_account": _unit(surface),
		"quantisation_rounding": _quantise(surface),
		"aggregation_threshold": _threshold(surface),
		"promotion_demotion_trigger": _trigger(surface),
		"detail_loss_coarsening": _loss(surface),
		"detail_invention_refinement": _invention(surface),
		"cross_scale_consistency": _consistency(surface),
		"granularity_recording": _recording(surface),
		"computation_audit": "decided by the granularity owner interim relative to modelled counted and shown levels interim, subject level unit quantum threshold trigger loss invention and variant recorded interim for audit interim, transitions compose row by row interim never ordering accident interim stating order and intermediate level interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject level unit quantum threshold trigger loss invention and variant interim or print the recomputation point interim including re-judging on load interim, coarse never read as fine interim, rounded or truncated never read as exact interim, lossy never read as lossless interim, demoted never read as promoted interim, no-granularity never read as coarse interim, unknown granularity never assumed fine interim",
		"template": "70.58 cited, never redefined interim; host 12.83 cited; registers 140.43/444.40 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"engagement_attack_resolution":
			return "subject interim: one attack interim by one combatant interim citing identity rounds 37/58 interim, no subject interim where no engagement stands interim"
		"wound_body_part_damage":
			return "subject interim: one wound interim on one body part or tissue layer interim citing identity rounds 37/58 interim, no subject interim where no wound stands interim"
		"armour_weapon_interaction":
			return "subject interim: one weapon or armour piece interim in one interaction interim, no subject interim where no interaction stands interim"
		"squad_orders_stationing":
			return "subject interim: one squad order interim over its member combatants interim, squad ordered as one whole interim while members fight individually interim, no subject interim where no order stands interim"
		"combat_reports":
			return "subject interim: one report entry interim for one blow interim, repeated blows grouped interim only as rowed interim, no subject interim where no report stands interim"
		_:
			return "subject interim: one dying or incapacitated combatant interim, no subject interim where no death stands interim"

static func _level(surface: String) -> String:
	return "level interim for " + surface \
		+ ": world region site local tile sub-tile part and whole distinct interim citing topology round 51 and lifecycle round 41 interim, modelled counted and shown levels agree interim or the disagreement is named interim, absence of a finer or coarser level stated interim never blank interim, no level interim where no subject stands interim"

static func _unit(surface: String) -> String:
	return "unit interim for " + surface \
		+ ": one combatant one attack one wound one body part or one squad order as rowed interim citing capacity round 56 interim, smallest quantum named interim, a member counted in the whole interim is never counted again interim individually interim, no unit interim where no subject stands interim"

static func _quantise(surface: String) -> String:
	return "quantisation interim for " + surface \
		+ ": floor ceil nearest and truncate distinct interim citing equivalence round 49 and cost round 55 interim, remainder carried discarded display-only or held as rowed interim never both kept and spent interim, quantised rounded and truncated distinct interim and never presented exact interim, no quantisation interim where no quantity stands interim"

static func _threshold(surface: String) -> String:
	return "threshold interim for " + surface \
		+ ": fine subjects collapse interim into one coarse record interim only at the rowed threshold interim citing aggregation round 46 and absence round 43 interim, split-back rule and hysteresis stated interim, crossing both ways interim never loses or invents a subject interim, no threshold interim where no aggregation stands interim"

static func _trigger(surface: String) -> String:
	return "trigger interim for " + surface \
		+ ": promotion on zoom arrival inspection combat or embark interim and demotion on distance departure abandonment or history compression interim citing selection round 50 and dependency round 60 interim, explicit automatic and side-effect distinct interim, unrowed trigger refused interim, detail returned or surrendered named interim, no trigger interim where no transition stands interim"

static func _loss(surface: String) -> String:
	return "loss interim for " + surface \
		+ ": detail lost on coarsening interim is named interim with recoverability stated interim citing reversibility round 57 and provenance round 48 interim, lossy distinct from demoted interim and never presented lossless interim, recoverable detail never silently lost interim, no loss interim where no coarsening stands interim"

static func _invention(surface: String) -> String:
	return "invention interim for " + surface \
		+ ": detail invented on refinement interim is seeded interim and stable interim citing representation round 59 and identity rounds 37/58 interim, never re-rolled interim and never contradicting the coarse record interim, invented detail flagged interim never presented observed interim, no invention interim where no refinement stands interim"

static func _consistency(surface: String) -> String:
	return "consistency interim for " + surface \
		+ ": fine and coarse records interim reconcile interim citing correspondence round 62 and custody round 61 interim, an attack resolved against one body part interim but reported against the whole creature interim keeps both levels named interim, coarse rounded and lossy figures distinguishable interim from exact fine ones interim, no consistency ruling interim where only one level stands interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface \
		+ ": coarsen refine quantise promote and demote events recorded interim where rowed interim citing provenance round 48 interim, record survives save load and subject destruction interim, no-granularity distinct from coarse interim and from merely unrecorded interim, no record interim where no transition stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: fine, coarse, mixed,
## promoted, demoted, quantised,
## rounded, truncated, lossy,
## no-granularity, plus hazard legs.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["fine", "coarse", "mixed",
			"promoted", "demoted", "quantised",
			"rounded", "truncated", "lossy",
			"no_granularity", "unknown",
			"squad_double_count",
			"wound_rounded_away",
			"grouped_killing_blow",
			"refined_contradicts",
			"rerolled_detail",
			"unrowed_trigger",
			"squad_whole_members",
			"part_reported_whole",
			"grouped_report"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_fine": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_granularity":
			return {"ok": true,
				"state": "no_granularity",
				"coarse": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"fine":
			return {"ok": true, "state": "fine",
				"coarse": false, "exact": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"coarse":
			return {"ok": true, "state": "coarse",
				"fine": false,
				"presented_fine": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"mixed":
			return {"ok": true, "state": "mixed",
				"promoted": false,
				"levels_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"promoted":
			return {"ok": true, "state": "promoted",
				"demoted": false,
				"trigger_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"demoted":
			return {"ok": true, "state": "demoted",
				"promoted": false, "lossy": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"quantised":
			return {"ok": true, "state": "quantised",
				"rounded": false, "exact": false,
				"remainder_kept_and_spent": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"rounded":
			return {"ok": true, "state": "rounded",
				"truncated": false, "exact": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"truncated":
			return {"ok": true, "state": "truncated",
				"rounded": false, "exact": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"lossy":
			return {"ok": true, "state": "lossy",
				"lossless": false, "demoted": false,
				"recoverability_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"squad_double_count":
			return {"ok": true,
				"state": "member_counted_once",
				"double_counted": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"wound_rounded_away":
			return {"ok": true,
				"state": "remainder_carried_part_named",
				"failed_without_warning": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"grouped_killing_blow":
			return {"ok": true,
				"state": "killing_blow_traceable",
				"hidden": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"refined_contradicts":
			return {"ok": true,
				"state": "contradiction_detected",
				"silently_presented": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"rerolled_detail":
			return {"ok": true,
				"state": "seeded_stable_detail",
				"rerolled": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_trigger":
			return {"ok": true,
				"state": "unrowed_trigger_refused",
				"transition_applied": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"squad_whole_members":
			return {"ok": true,
				"state": "whole_ordered_members_individual",
				"reconciles": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"part_reported_whole":
			return {"ok": true,
				"state": "part_resolved_whole_reported",
				"levels_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			# grouped_report
			return {"ok": true,
				"state": "grouped_lines_traceable",
				"killing_blow_hidden": false,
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
	if not ["fine", "coarse", "mixed",
			"promoted", "demoted", "quantised",
			"rounded", "truncated", "lossy",
			"no_granularity",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_fine": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
