class_name CombatDependency
extends RefCounted
## Prompt 12.81 - Combat dependency
## forms: prerequisite and
## satisfaction, blocking/unblocking,
## cascade, cycle and waiver table.
## SOLE OWNER of dependency layer
## host 12.80 leaves unruled; host
## cited, restated none. Template
## 70.55 cited, never redefined.
## Registers 140.40/444.37 by label.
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
## :305 A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :627 A_COMBAT,
## :1099 D_REPORTS, :1117 D_MILITARY,
## :1223 D_SQUADS_KILL; no
## prerequisite, dependency-kind,
## satisfaction, blocking/unblocking,
## cascade, cycle, waiver/substitution
## or dependency-recording class
## evidenced in genuine init text
## (zero prerequisite/dependency/
## waiver/cascade/deadlock tokens);
## no remembered classic dependency
## behaviour baked.
## PARTIAL naming 70.55 and
## VERIFY-60-01-F18-12-81-dependency.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-60-01-F18-12-81-dependency"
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
	"status_wrestle_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"combat_bind": true,
	"reports_bind": true,
	"military_bind": true,
	"squads_kill_bind": true,
	"prerequisite_evidenced": false,
	"dependency_kind_evidenced": false,
	"satisfaction_evidenced": false,
	"blocking_evidenced": false,
	"cascade_evidenced": false,
	"cycle_evidenced": false,
	"waiver_evidenced": false,
	"recording_evidenced": false,
}
const SURFACES := ["attack_initiation",
	"strike_resolution_and_wounding",
	"follow_up_grapple_incapacitation",
	"combat_report_record_dependents",
	"combat_persistence_and_transfer"]
const FORMS := ["dependent_subject",
	"prerequisite_requirement",
	"dependency_kind",
	"satisfaction_state",
	"blocking_waiting",
	"unblocking_trigger",
	"cascade_on_prerequisite_loss",
	"dependency_cycle",
	"waiver_substitution",
	"dependency_recording"]
const HAZARDS := {
	"strike_before_prerequisites": "repaired interim: a strike never lands interim before reach weapon or stance prerequisites are satisfied interim, unsatisfied hard prerequisite blocks initiation interim and is reported interim; faithful candidate classic strike landing before reach weapon or stance prerequisites satisfied VERIFY-flagged",
	"blocked_never_unblocks": "repaired interim: a combatant blocked interim by grapple or incapacitation unblocks interim on its rowed clearing trigger interim, never stuck blocked interim and never unblocking without the trigger interim; faithful candidate classic blocked combatant never unblocking after clearing VERIFY-flagged",
	"death_mid_exchange_no_cascade": "repaired interim: a participant dying interim mid-exchange cascades interim to follow-up report and medical dependents interim, each dependent broken or re-judged interim with cascade recorded interim; faithful candidate classic death mid-exchange leaving dependents broken with no cascade VERIFY-flagged",
	"mutual_wait_deadlock": "repaired interim: two combatants each waiting interim on the other form a detected cycle interim, broken interim by rowed ordering interim and reported interim, never silent deadlock interim; faithful candidate classic mutual wait deadlocking silently VERIFY-flagged",
	"waiver_ungranted_actor": "repaired interim: an attack waiver interim by an actor the row does not grant is refused interim and reported interim, prerequisite stands interim; faithful candidate classic waiver accepted from ungranted actor VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# Report depends on record; record
	# never waits on report, no cycle.
	return surface == "combat_report_record_dependents" \
		and form == "dependency_cycle"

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
			"reason": "impossible interim: report and record dependents wait on strike and wound facts interim, those facts never wait on the report interim, no cycle forms interim, no fields inherited interim",
			"template": "70.55 cited, never redefined interim; host 12.80 cited; registers 140.40/444.37 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"dependent_subject": _subject(surface),
		"prerequisite_requirement": _prereq(surface),
		"dependency_kind": _kind(surface),
		"satisfaction_state": _satisfaction(surface),
		"blocking_waiting": _blocking(surface),
		"unblocking_trigger": _unblocking(surface),
		"cascade_on_prerequisite_loss": _cascade(surface),
		"dependency_cycle": _cycle(surface),
		"waiver_substitution": _waiver(surface),
		"dependency_recording": _recording(surface),
		"computation_audit": "decided by the dependency owner interim relative to the dependent it gates interim, dependent prerequisite kind satisfaction blocking trigger cascade cycle waiver and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve dependent prerequisite kind satisfaction blocking trigger cascade cycle waiver and state interim or print the recomputation point interim including re-judging on load interim, satisfied never read as waived interim, blocked never read as partially-satisfied interim, cyclic never read as merely waiting interim, unknown dependency never assumed satisfied interim",
		"template": "70.55 cited, never redefined interim; host 12.80 cited; registers 140.40/444.37 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"attack_initiation":
			return "subject interim: attack initiation by attacker on target interim citing selection round 50 and topology round 51 interim, no subject interim where no attack stands interim"
		"strike_resolution_and_wounding":
			return "subject interim: strike resolution and wounding of body part interim citing selection round 50 and capacity round 56 interim, no subject interim where no strike stands interim"
		"follow_up_grapple_incapacitation":
			return "subject interim: follow-up action grapple and incapacitation interim citing obligation round 53 and causality round 42 interim, no subject interim where no exchange stands interim"
		"combat_report_record_dependents":
			return "subject interim: combat report legends and medical dependents interim citing representation round 59 interim, no subject interim where no record stands interim"
		_:
			return "subject interim: stored combat state after load and transfer interim citing representation round 59 interim, no subject interim where no stored combat stands interim"

static func _prereq(surface: String) -> String:
	return "prerequisite interim for " + surface \
		+ ": attacker target reach weapon or natural attack stance hit penetration body part material wound consciousness grip strike and wound facts as rowed interim citing precedence round 35 interim, no prerequisite interim where no dependency stands interim"

static func _kind(surface: String) -> String:
	return "kind interim for " + surface \
		+ ": hard soft partial and alternative prerequisites distinct interim, hard never waived by soft satisfaction interim, alternative satisfied by any rowed option interim, no kind interim where no dependency stands interim"

static func _satisfaction(surface: String) -> String:
	return "satisfaction interim for " + surface \
		+ ": satisfied unsatisfied and partially-satisfied distinct interim citing authority round 52 interim, partial penetration partially satisfies wound dependents interim, satisfaction judged by dependency owner interim, no satisfaction ruling interim where no prerequisite stands interim"

static func _blocking(surface: String) -> String:
	return "blocking interim for " + surface \
		+ ": blocked and waiting distinct from partially-satisfied interim, out-of-reach or incapacitated attacker blocks interim, dependent never proceeds on unsatisfied hard prerequisite interim, no blocking ruling interim where nothing waits interim"

static func _unblocking(surface: String) -> String:
	return "unblocking interim for " + surface \
		+ ": named trigger interim, grapple breaking unblocks interim, satisfaction after blocking unblocks interim, never unblocking without its trigger interim, no trigger interim where nothing is blocked interim"

static func _cascade(surface: String) -> String:
	return "cascade interim for " + surface \
		+ ": prerequisite loss withdrawal revocation or destruction cascades interim to rowed dependents only interim citing causality round 42 interim, armour shield or dodge intervening cascades interim, participant death cascades interim, no cascade ruling interim where no prerequisite is lost interim"

static func _cycle(surface: String) -> String:
	return "cycle interim for " + surface \
		+ ": two combatants each waiting on the other is a detected cycle interim distinct from broken interim, broken interim by rowed ordering interim and reported interim, never silent deadlock interim, no cycle ruling interim where no cycle forms interim"

static func _waiver(surface: String) -> String:
	return "waiver interim for " + surface \
		+ ": waived and substituted distinct from originally satisfied interim citing authority round 52 interim, substitution of another attack or weapon rowed interim, waiver by ungranted actor refused interim, no waiver-substitution ruling interim where none is granted interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface \
		+ ": dependent prerequisite kind satisfaction blocking trigger cascade cycle waiver and outcome recorded interim, broken distinct from cyclic interim, no-dependency distinct from unsatisfied interim, no record interim where no dependency stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 1,
		"impossible": 1,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: satisfied, unsatisfied,
## partially-satisfied, blocked, waived,
## substituted, cyclic, broken,
## no-dependency, plus hazard legs.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["satisfied", "unsatisfied",
			"partially_satisfied", "blocked",
			"waived", "substituted",
			"cyclic", "broken",
			"no_dependency", "unknown",
			"strike_early", "blocked_clears",
			"death_mid_exchange",
			"mutual_wait",
			"waiver_ungranted"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"assumed_satisfied": false,
				"proceeds": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_dependency":
			return {"ok": true,
				"state": "no_dependency",
				"prerequisite": "",
				"blocked": false,
				"proceeds": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"satisfied":
			return {"ok": true,
				"state": "satisfied",
				"proceeds": true,
				"waived": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unsatisfied":
			return {"ok": true,
				"state": "unsatisfied",
				"proceeds": false,
				"blocked": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"partially_satisfied":
			return {"ok": true,
				"state": "partially_satisfied",
				"proceeds": false,
				"presented_satisfied": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"blocked":
			return {"ok": true,
				"state": "blocked",
				"proceeds": false,
				"merely_waiting": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"waived", "substituted":
			return {"ok": true,
				"state": variant,
				"proceeds": true,
				"originally_satisfied": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"cyclic":
			return {"ok": true,
				"state": "cyclic",
				"proceeds": false,
				"merely_waiting": false,
				"detected": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"broken":
			return {"ok": true,
				"state": "broken",
				"proceeds": false,
				"merely_waiting": false,
				"cascade_recorded": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"strike_early":
			return {"ok": true,
				"state": "blocked_unsatisfied_hard",
				"strike_lands": false,
				"proceeds": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"blocked_clears":
			return {"ok": true,
				"state": "unblocked_on_trigger",
				"proceeds": true,
				"unblocked_without_trigger": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"death_mid_exchange":
			return {"ok": true,
				"state": "cascade_to_dependents",
				"cascade": true,
				"dependents_broken_silently": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"mutual_wait":
			return {"ok": true,
				"state": "cycle_detected_broken",
				"silent_deadlock": false,
				"detected": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			# waiver_ungranted
			return {"ok": true,
				"state": "waiver_refused",
				"waiver_accepted": false,
				"prerequisite_stands": true,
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
	if not ["satisfied", "unsatisfied",
			"partially_satisfied", "blocked",
			"waived", "substituted",
			"cyclic", "broken",
			"no_dependency",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_satisfied": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
