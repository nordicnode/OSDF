class_name CombatFailure
extends RefCounted
## Prompt 12.68 - Combat failure
## forms: partial attack
## resolution, equipment breakage
## and death cleanup. SOLE OWNER
## of the failure layer host 12.67
## leaves unruled; host cited,
## restated none. Template 70.42
## cited, never redefined.
## Registers 140.27/444.24 by
## label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :119 CITIZEN_DEATH A_D:D_D:UCR_A,
## :134 EXHAUSTION A_D:UCR_A,
## :135 PAIN_KO A_D:UCR_A,
## :143 MARTIAL_TRANCE A_D:D_D,
## :145/:146 NIGHT_ATTACK_STARTS/
## ENDS BOX, :159 UNDEAD_ATTACK
## BOX:P:R; interface.txt :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :509
## CHARGE_ATTACK, :1117 D_MILITARY,
## :1125 D_MILITARY_CANCEL_ORDERS.
## No partial-attack, atomicity,
## rollback, retry idempotence,
## degraded-operation, corruption
## detection, silent-swallow or
## death-recovery class evidenced
## in genuine init text; failure
## point outcomes, persisted versus
## undone sub-effects and recovery
## invariants unevidenced; no
## remembered classic failure
## behaviour baked.
## PARTIAL naming 70.42 and
## VERIFY-47.18-12-68-failure.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-47.18-12-68-failure"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"chargedef_bind": true,
	"charge_attack_bind": true,
	"military_bind": true,
	"cancel_orders_bind": true,
	"partial_attack_form_evidenced": false,
	"atomicity_unit_evidenced": false,
	"rollback_forward_repair_evidenced": false,
	"retry_idempotence_evidenced": false,
	"degraded_operation_evidenced": false,
	"corruption_detection_evidenced": false,
	"silent_swallow_evidenced": false,
	"death_recovery_evidenced": false,
	"failure_persistence_evidenced": false,
}
const SURFACES := ["attack_resolution",
	"wound_application",
	"equipment_breakage",
	"death_corpse_creation",
	"squad_orders"]
const FORMS := ["partial_failure",
	"atomicity_unit",
	"rollback_forward_repair",
	"retry_idempotence",
	"degraded_operation",
	"corruption_detection",
	"error_surfacing",
	"recovery_invariant"]
const REACHABLE := {
	"attack_resolution": ["partial_failure",
		"atomicity_unit",
		"rollback_forward_repair",
		"retry_idempotence",
		"degraded_operation",
		"corruption_detection",
		"error_surfacing",
		"recovery_invariant"],
	"wound_application": ["partial_failure",
		"atomicity_unit",
		"rollback_forward_repair",
		"retry_idempotence",
		"corruption_detection",
		"error_surfacing",
		"recovery_invariant"],
	"equipment_breakage": ["partial_failure",
		"atomicity_unit",
		"rollback_forward_repair",
		"degraded_operation",
		"corruption_detection",
		"error_surfacing",
		"recovery_invariant"],
	"death_corpse_creation": [
		"partial_failure", "atomicity_unit",
		"rollback_forward_repair",
		"corruption_detection",
		"error_surfacing",
		"recovery_invariant"],
	"squad_orders": ["partial_failure",
		"atomicity_unit",
		"rollback_forward_repair",
		"retry_idempotence",
		"degraded_operation",
		"error_surfacing",
		"recovery_invariant"],
}
const HAZARDS := {
	"wound_applied_twice_on_retry": "repaired interim: wound application carries idempotence key attack identity plus target part interim, re-resolution of the same key applies nothing twice interim, retry bound three with loop detection interim; faithful candidate classic double wound on retry VERIFY-flagged",
	"half_resolved_death_duplicates": "repaired interim: half-resolved death forward-repairs to exactly one corpse interim, inventory dropped once interim, memberships and orders cleaned once interim, credit assigned once interim, never alive for orders and dead for cleanup interim; faithful candidate classic duplicate corpse or live orders VERIFY-flagged",
	"breakage_cancels_committed_strike": "repaired interim: equipment breakage after the strike commits lets the committed strike complete interim, breakage before commit cancels with no wound interim, broken item and contents drop named interim, never silent interim; faithful candidate classic breakage silently cancelling committed strike VERIFY-flagged",
	"credit_assigned_more_than_once": "repaired interim: kill credit carries the death identity as idempotence key interim, recovery and retry assign credit once interim, second assignment refused and surfaced interim; faithful candidate classic credit assigned more than once VERIFY-flagged",
}
const SUB_EFFECTS := ["wound", "bleeding",
	"pain", "item_drop", "position_change",
	"kill_credit"]
const RETRY_BOUND := 3

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var reach: bool = REACHABLE[surface].has(form)
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": reach,
		"impossible": not reach,
		"operation_failure_classes": _classes(surface, reach),
		"atomicity_observable_intermediates": _atomicity(surface, reach),
		"persisted_versus_undone": _persisted(surface, reach),
		"rollback_forward_repair": _rollback(surface, reach),
		"retry_idempotence_bound": _retry(surface, form, reach),
		"degraded_mode_bounds": _degraded(surface, form, reach),
		"corruption_detection": _corruption(surface, reach),
		"error_surfacing_swallow": _surfacing(surface, reach),
		"recovery_invariants": _recovery(surface, reach),
		"persistence": "failure and recovery state persist across save load retire mode transfer as of the saved moment interim, a half-resolved death saved mid-cleanup recovers forward on load interim, idempotence keys survive save interim, no failure state invented at load interim",
		"template": "70.42 cited, never redefined interim; host 12.67 cited; registers 140.27/444.24 by label",
		"label": LABEL, "verify": VERIFY}

static func _classes(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no operation or failure class inherited interim"
	match surface:
		"attack_resolution":
			return "operation attack resolution interim, identities attacker defender weapon interim, failure classes interruption by death unconsciousness breakage interim, failure points before during after the atomicity unit interim"
		"wound_application":
			return "operation wound application interim, identities attack target part wound interim, failure classes interrupted application and re-resolution interim"
		"equipment_breakage":
			return "operation equipment damage and breakage interim, identities item contents wielder interim, failure classes breakage before during after commit interim"
		"death_corpse_creation":
			return "operation death and corpse creation interim, identities creature corpse killer interim, failure classes half-resolved death interim"
		_:
			return "operation squad orders interim, identities squad order target interim, failure classes target death unreachable target incapacitated squad interim"

static func _atomicity(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no atomicity unit inherited interim"
	match surface:
		"attack_resolution":
			return "atomicity unit the committed strike interim, swing before commit observable and cancellable interim, wound bleeding pain after commit observable intermediates interim, whole exchange never atomic interim"
		"wound_application":
			return "atomicity unit one wound on one target part interim, partial wound never observable interim"
		"equipment_breakage":
			return "atomicity unit the breakage transition interim, damaged-but-whole and broken are the only observable states interim"
		"death_corpse_creation":
			return "atomicity unit the death transition interim, alive and dead-with-corpse are the only stable states interim, half-resolved death is a recovery state never a stable observable interim"
		_:
			return "atomicity unit one order issuance interim, an order is issued whole or not at all interim"

static func _persisted(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no persisted or undone sub-effect inherited interim"
	match surface:
		"attack_resolution":
			return "interrupted before commit interim: wound bleeding pain item drop position change kill credit all undone interim; interrupted during after commit interim: wound bleeding pain persisted interim, item drop position change kill credit undone interim; after the unit interim: all persisted interim, each sub-effect named never inferred interim"
		"wound_application":
			return "wound and its bleeding and pain persist together interim or none persist interim, no wound without its rowed bleeding interim"
		"equipment_breakage":
			return "breakage persists interim, the committed strike wound persists interim, uncommitted strike wound undone interim, broken item and contents drop persisted interim"
		"death_corpse_creation":
			return "corpse inventory drop membership cleanup order cleanup and credit each persist exactly once interim, none duplicated interim, none silently dropped interim"
		_:
			return "issued order persists interim, cancelled or retargeted order state persists interim, member actions already taken persist interim"

static func _rollback(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no rollback or forward-repair rule inherited interim"
	match surface:
		"attack_resolution":
			return "before commit rollback interim with nothing to undo interim, after commit forward-repair interim, a persisted wound never rolled back interim"
		"death_corpse_creation":
			return "forward-repair only interim, death never rolled back to alive interim, cleanup completed forward interim"
		"squad_orders":
			return "order cancels or retargets forward interim, member actions already taken never rolled back interim"
		_:
			return "forward-repair interim, persisted sub-effects stand interim, missing sub-effects completed or named absent interim"

static func _retry(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: no retry rule inherited interim, retry never merged with rollback or degraded operation interim"
	if form != "retry_idempotence":
		return "retry interim: idempotence key named per surface interim, retry bound three interim, loop detection on repeated key interim"
	match surface:
		"wound_application":
			return "retry interim: idempotence key attack identity plus target part interim, re-applying the same key changes nothing interim, retry bound three interim, fourth attempt detected as loop and refused interim"
		"attack_resolution":
			return "retry interim: a cancelled uncommitted attack may be re-attempted as a new attack identity interim, a committed strike never re-resolved under the same identity interim"
		_:
			return "retry interim: order re-issuance carries order identity interim, duplicate issuance refused interim, retry bound three interim"

static func _degraded(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: no degraded mode inherited interim, degraded operation never merged with partial failure or silent swallow interim"
	if form != "degraded_operation":
		return "degraded interim: bounded lesser operation named per surface interim or no degraded mode stated in words interim"
	match surface:
		"attack_resolution":
			return "degraded interim: attacker incapacitated mid-exchange ends the exchange interim, committed sub-effects stand interim, no new swings interim"
		"equipment_breakage":
			return "degraded interim: breakage before commit cancels the strike interim, breakage after commit lets the committed strike complete at its committed effect interim, no lesser invented effect interim"
		_:
			return "degraded interim: target dead cancels the order interim, target unreachable persists the order bounded interim, squad incapacitated suspends the order interim, each surfaced interim, no silent retarget to an unrowed target interim"

static func _corruption(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no corruption detection inherited interim"
	match surface:
		"death_corpse_creation":
			return "corruption detection interim: alive-for-orders and dead-for-cleanup together, two corpses for one death, or credit without death detected at cleanup and at load interim, forward-repaired and surfaced interim, never silently swallowed interim"
		"wound_application":
			return "corruption detection interim: wound without attack identity or duplicated idempotence key detected at application interim, duplicate refused and surfaced interim"
		_:
			return "corruption detection interim: impossible combat state detected at resolution and at load interim, surfaced in its rowed channel interim, no silent swallow interim"

static func _surfacing(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no error surfacing inherited interim"
	return "error surfacing interim: persisted sub-effects, breakage, credit and cleanup completion surface in the rowed combat channel interim, deliberate non-surfacing stated in words with justification interim, the only silent swallow is a refused duplicate idempotence key after the first refusal interim, justified as loop noise interim, interim never presented as classic interim"

static func _recovery(surface: String,
		reach: bool) -> String:
	if not reach:
		return "impossible interim: no recovery invariant inherited interim"
	match surface:
		"death_corpse_creation":
			return "recovery invariants interim: exactly one corpse or rowed remains interim, inventory dropped once interim, memberships and orders cleaned once interim, credit assigned once interim, never alive for orders and dead for cleanup interim, already-recovered state unchanged by recovery interim"
		"wound_application":
			return "recovery invariants interim: each idempotence key applied at most once interim, wound bleeding pain consistent interim"
		"squad_orders":
			return "recovery invariants interim: every live order has a live reachable target or a rowed degraded state interim, no order targets the dead silently interim"
		_:
			return "recovery invariants interim: persisted sub-effects exactly the rowed set for the failure point interim, no duplicated sub-effect interim"

static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		reach += REACHABLE[s].size()
	return {"rows": SURFACES.size() \
			* FORMS.size(),
		"reachable": reach,
		"impossible": SURFACES.size() \
			* FORMS.size() - reach,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: interruption before,
## during and after the unit;
## idempotent wound retry; breakage
## before/after commit; half-resolved
## death recovery; degraded orders;
## corruption detection.
static func interrupt_attack(
		point: String) -> Dictionary:
	var persisted: Array = []
	match point:
		"before":
			persisted = []
		"during":
			persisted = ["wound", "bleeding",
				"pain"]
		"after":
			persisted = SUB_EFFECTS.duplicate()
		_:
			return {"ok": false, "label": LABEL,
				"verify": VERIFY}
	var undone: Array = []
	for e in SUB_EFFECTS:
		if not persisted.has(e):
			undone.append(e)
	return {"ok": true, "point": point,
		"persisted": persisted,
		"undone": undone,
		"label": LABEL, "verify": VERIFY}

static func apply_wound(ledger: Dictionary,
		attack_id: String, part: String,
		amount: int) -> Dictionary:
	if amount < 0 or attack_id.is_empty() \
			or part.is_empty():
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var key := attack_id + "__" + part
	var attempts := int(ledger.get(
		"attempts__" + key, 0)) + 1
	ledger["attempts__" + key] = attempts
	if attempts > RETRY_BOUND:
		return {"ok": false, "loop_detected": true,
			"applied": false, "key": key,
			"label": LABEL, "verify": VERIFY}
	if ledger.has(key):
		return {"ok": true, "applied": false,
			"duplicate_refused": true,
			"total": int(ledger[key]),
			"key": key, "label": LABEL,
			"verify": VERIFY}
	ledger[key] = amount
	return {"ok": true, "applied": true,
		"duplicate_refused": false,
		"total": amount, "key": key,
		"label": LABEL, "verify": VERIFY}

static func breakage_mid_attack(
		committed: bool) -> Dictionary:
	if committed:
		return {"ok": true,
			"strike_completes": true,
			"strike_cancelled": false,
			"item_dropped": true,
			"contents_dropped": true,
			"silent": false,
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"strike_completes": false,
		"strike_cancelled": true,
		"item_dropped": true,
		"contents_dropped": true,
		"silent": false,
		"label": LABEL, "verify": VERIFY}

static func recover_death(
		state: Dictionary) -> Dictionary:
	# state keys: corpses, inventory_drops,
	# cleanups, credits, alive_for_orders,
	# dead_for_cleanup. Forward-repair to
	# exactly-once invariants; an already
	# recovered state is unchanged.
	var corrupt: bool = bool(state.get(
		"alive_for_orders", false)) and bool(
		state.get("dead_for_cleanup", false))
	var out := {
		"ok": true,
		"corruption_detected": corrupt,
		"corpses": maxi(1,
			mini(1, int(state.get("corpses", 0)))),
		"inventory_drops": 1,
		"cleanups": 1,
		"credits": 1,
		"alive_for_orders": false,
		"dead_for_cleanup": true,
		"recovered": true,
		"label": LABEL, "verify": VERIFY}
	if int(state.get("corpses", 0)) > 1 \
			or int(state.get("credits", 0)) > 1:
		out["corruption_detected"] = true
	return out

static func degraded_order(
		target_alive: bool,
		target_reachable: bool,
		squad_able: bool) -> Dictionary:
	if not target_alive:
		return {"ok": true, "mode": "cancelled",
			"retargeted": false, "surfaced": true,
			"label": LABEL, "verify": VERIFY}
	if not squad_able:
		return {"ok": true, "mode": "suspended",
			"retargeted": false, "surfaced": true,
			"label": LABEL, "verify": VERIFY}
	if not target_reachable:
		return {"ok": true,
			"mode": "persists_bounded",
			"retargeted": false, "surfaced": true,
			"label": LABEL, "verify": VERIFY}
	return {"ok": true, "mode": "normal",
		"retargeted": false, "surfaced": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
