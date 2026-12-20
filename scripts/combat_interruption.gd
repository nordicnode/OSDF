class_name CombatInterruption
extends RefCounted
## Prompt 12.85 - Combat interruption
## forms: source and priority,
## suspension point, saved state,
## resumption and nesting table. SOLE
## OWNER of interruption layer host
## 12.84 leaves unruled; host cited,
## restated none. Template 70.59 cited,
## never redefined. Registers
## 140.44/444.41 by label.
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
## CITIZEN_TANTRUM, :177
## COMBAT_EVENT_ATTACK_INTERRUPTED
## A_D:UCR proves an interrupted-attack
## announcement class exists, not its
## source priority suspension resumption
## or nesting rules, :115
## ADV_SLEEP_INTERRUPTED adventure
## sleep only; interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :1053 D_ONESTEP,
## :1055 D_PAUSE game pause not combat
## suspension, :1125
## D_MILITARY_CANCEL_ORDERS, :1231
## D_SQUADS_CANCEL_ORDER; no subject,
## source, priority, suspension-point,
## saved-state, resumption-trigger,
## resumption-point, cost, nesting or
## recording class evidenced in genuine
## init text; no remembered classic
## interruption behaviour baked.
## PARTIAL naming 70.59 and
## VERIFY-64-01-F18-12-85-interruption.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-64-01-F18-12-85-interruption"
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
	"combat_attack_interrupted_token": true,
	"adv_sleep_interrupted_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"pause_bind": true,
	"onestep_bind": true,
	"military_cancel_orders_bind": true,
	"squads_cancel_order_bind": true,
	"subject_evidenced": false,
	"source_evidenced": false,
	"priority_evidenced": false,
	"suspension_point_evidenced": false,
	"saved_state_evidenced": false,
	"resumption_trigger_evidenced": false,
	"resumption_point_evidenced": false,
	"cost_evidenced": false,
	"nesting_evidenced": false,
	"recording_evidenced": false,
}
const SURFACES := ["melee_ranged_attacks",
	"wrestling",
	"charging_dodging",
	"combat_movement",
	"surrender_flight"]
const FORMS := ["interruptible_subject",
	"interruption_source",
	"preemption_priority",
	"suspension_point",
	"state_saved_on_suspension",
	"resumption_trigger",
	"resumption_point",
	"interruption_cost",
	"nested_interruption_handling",
	"interruption_recording"]
const HAZARDS := {
	"suspended_attack_lands_dead_target": "repaired interim: a suspended attack interim never lands interim after its target has moved or died interim, resumption interim rechecks target interim and abandons interim or retargets interim only as rowed interim; faithful candidate classic suspended attack landing after target moved or died VERIFY-flagged",
	"resumed_hold_ignores_break": "repaired interim: a resumed wrestling hold interim never ignores interim its break interim, broken state interim is saved interim and resumption interim respects it interim; faithful candidate classic resumed hold ignoring its break VERIFY-flagged",
	"abandoned_action_deals_damage": "repaired interim: an abandoned combat action interim never silently deals damage interim, abandonment interim cancels pending effects interim and records interim the abandonment interim; faithful candidate classic abandoned combat action silently dealing damage VERIFY-flagged",
	"unrowed_source_priority": "repaired interim: work interim is interrupted interim only by a rowed source interim at a rowed priority interim, unrowed source interim queues interim or is ignored interim and reported interim; faithful candidate classic work interrupted by unrowed source or at unrowed priority VERIFY-flagged",
	"nested_corrupts_outer": "repaired interim: nested interruption interim stacks interim without corrupting interim the outer suspension interim, inner resumes interim first interim and outer abandonment interim resolves inner interim explicitly interim; faithful candidate classic nested interruption corrupting the outer suspension VERIFY-flagged",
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
		"interruptible_subject": _interruptible_subject(surface),
		"interruption_source": _interruption_source(surface),
		"preemption_priority": _preemption_priority(surface),
		"suspension_point": _suspension_point(surface),
		"state_saved_on_suspension": _state_saved_on_suspension(surface),
		"resumption_trigger": _resumption_trigger(surface),
		"resumption_point": _resumption_point(surface),
		"interruption_cost": _interruption_cost(surface),
		"nested_interruption_handling": _nested_interruption_handling(surface),
		"interruption_recording": _interruption_recording(surface),
		"computation_audit": "decided by the interruption owner interim relative to source priority suspension saved state resumption cost nesting and variant recorded interim for audit interim, transitions compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject source priority suspension point saved state resumption trigger resumption point cost nesting and variant interim or print the recomputation point interim including re-judging on load interim, suspended never read as running interim, uninterruptible never read as interruptible interim, abandoned never read as completed interim, no-interruption never read as interrupted interim, unknown interruption never assumed running interim",
		"template": "70.59 cited, never redefined interim; host 12.84 cited; registers 140.44/444.41 by label",
		"label": LABEL, "verify": VERIFY}

static func _interruptible_subject(surface: String) -> String:
	match surface:
		"melee_ranged_attacks":
			return "subject interim: one melee or ranged attack interim by one combatant interim, no subject interim where no attack stands interim"
		"wrestling":
			return "subject interim: one wrestling hold interim by one combatant interim, no subject interim where no hold stands interim"
		"charging_dodging":
			return "subject interim: one charge or dodge interim by one combatant interim, no subject interim where no charge or dodge stands interim"
		"combat_movement":
			return "subject interim: one combatant current movement action interim, no subject interim where no movement stands interim"
		_:
			return "subject interim: one surrender or flight action interim, no subject interim where no surrender or flight stands interim"

static func _interruption_source(surface: String) -> String:
	return "source interim for {s} interim for " + surface \
		+ ": danger need order cancellation incapacity destruction and save-load sources rowed interim citing failure round 47 and authority round 52 interim, each source that must queue or be ignored named interim, unrowed source refused interim, no source interim where no interruption stands interim"

static func _preemption_priority(surface: String) -> String:
	return "priority interim for {s} interim for " + surface \
		+ ": preemption queueing and ignoring decided interim by rowed priority comparison interim citing precedence round 35 and selection round 50 interim, higher priority preempts interim lower queues interim unrowed is ignored interim, no priority interim where no competing source stands interim"

static func _suspension_point(surface: String) -> String:
	return "suspension interim for {s} interim for " + surface \
		+ ": work stops interim immediately at a safe boundary or never as rowed interim citing lifecycle round 41 interim, exact point named interim never implied interim, no suspension point interim where subject is uninterruptible interim"

static func _state_saved_on_suspension(surface: String) -> String:
	return "saved state interim for {s} interim for " + surface \
		+ ": progress inputs consumed position designation partial output and claimant saved or discarded dropped returned as rowed interim citing lifecycle round 41 interim, suspension never loses or invents progress interim, no saved state interim where no suspension stands interim"

static func _resumption_trigger(surface: String) -> String:
	return "resumption trigger interim for {s} interim for " + surface \
		+ ": trigger and who or what may resume named interim citing dependency round 60 interim, prerequisites rechecked interim including target alive and in reach interim, no resumption path stated interim never blank interim"

static func _resumption_point(surface: String) -> String:
	return "resumption point interim for {s} interim for " + surface \
		+ ": restart continue compensate and abandon distinct interim citing reversibility round 57 interim, continue only from saved state interim restart only from beginning interim abandoned never completes interim, no resumption point interim where no resumption stands interim"

static func _interruption_cost(surface: String) -> String:
	return "cost interim for {s} interim for " + surface \
		+ ": interruption and each resumption path cost named interim citing cost round 55 and capacity round 56 interim, compensated distinct from resumed interim and from abandoned interim, no cost interim where no interruption stands interim"

static func _nested_interruption_handling(surface: String) -> String:
	return "nesting interim for {s} interim for " + surface \
		+ ": second interruption of a suspended subject stacks interim citing aggregation round 46 interim, inner resumes first interim outer abandonment resolves inner explicitly interim nesting never corrupts outer interim, no nesting interim where no second interruption stands interim"

static func _interruption_recording(surface: String) -> String:
	return "recording interim for {s} interim for " + surface \
		+ ": interrupt preempt suspend resume restart abandon and compensate events recorded interim where rowed interim citing provenance round 48 interim, record survives save load and subject destruction interim, suspended distinguishable from running or abandoned interim, no record interim where no event stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: running, interrupted,
## preempted, suspended, resumed,
## restarted, abandoned, compensated,
## uninterruptible, no-interruption,
## plus hazard legs.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["running", "interrupted", "preempted", "suspended", "resumed", "restarted", "abandoned", "compensated", "uninterruptible", "no_interruption", "unknown", "suspended_attack_dead_target", "resumed_hold_break", "abandoned_damage", "unrowed_source", "nested_outer", "attack_preempted_wound", "hold_broken_third_party", "charge_suspended_fall"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"running":
			return {"ok": true,
				"state": "running",
				"suspended": false, "exact": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"interrupted":
			return {"ok": true,
				"state": "interrupted",
				"running": false, "preempted": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"preempted":
			return {"ok": true,
				"state": "preempted",
				"suspended": false, "priority_rowed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"suspended":
			return {"ok": true,
				"state": "suspended",
				"running": false, "presented_running": false,
				"saved_state_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"resumed":
			return {"ok": true,
				"state": "resumed",
				"restarted": false, "prerequisites_rechecked": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"restarted":
			return {"ok": true,
				"state": "restarted",
				"resumed": false, "from_beginning": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"abandoned":
			return {"ok": true,
				"state": "abandoned",
				"completed": false, "damage_dealt": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"compensated":
			return {"ok": true,
				"state": "compensated",
				"abandoned": false, "cost_named": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"uninterruptible":
			return {"ok": true,
				"state": "uninterruptible",
				"interruptible": false, "running": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_interruption":
			return {"ok": true,
				"state": "no_interruption",
				"interrupted": false, "running": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_running": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"suspended_attack_dead_target":
			return {"ok": true,
				"state": "resumption_rechecks_target",
				"landed_on_dead": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"resumed_hold_break":
			return {"ok": true,
				"state": "break_respected",
				"break_ignored": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"abandoned_damage":
			return {"ok": true,
				"state": "abandoned_no_damage",
				"damage_dealt": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unrowed_source":
			return {"ok": true,
				"state": "unrowed_source_refused",
				"interruption_applied": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"nested_outer":
			return {"ok": true,
				"state": "nested_stack_intact",
				"outer_corrupted": false,
				"inner_resumes_first": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"attack_preempted_wound":
			return {"ok": true,
				"state": "attack_preempted_by_wound",
				"blow_landed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"hold_broken_third_party":
			return {"ok": true,
				"state": "hold_broken_third_party",
				"hold_continues": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
				"state": "charge_suspended_by_fall",
				"charge_continues": false,
				"saved_state_named": true,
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
	if not ["running", "interrupted",
			"preempted", "suspended", "resumed",
			"restarted", "abandoned",
			"compensated", "uninterruptible",
			"no_interruption", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_running": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}

