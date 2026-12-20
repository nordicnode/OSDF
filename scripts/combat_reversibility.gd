class_name CombatReversibility
extends RefCounted
## Prompt 12.78 - Combat reversibility
## forms: attack-order undo window,
## wound/kill points of no return,
## retained reports/grudges and repair
## compensation. SOLE OWNER of
## reversibility layer host 12.77
## leaves unruled; host cited, restated
## none. Template 70.52 cited, never
## redefined. Registers 140.37/444.34
## by label only.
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
## :191 CITIZEN_TANTRUM A_D:D_D,
## :167 TRAINING_FULL_REVERSION
## A_D:D_D:P:R (training reversion,
## not combat undo);
## interface.txt :303 A_COMBAT_ATTACK,
## :305 A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :1117
## D_MILITARY, :1125
## D_MILITARY_CANCEL_ORDERS, :1219
## D_SQUADS, :1221 D_SQUADS_MOVE,
## :1223 D_SQUADS_KILL, :1231
## D_SQUADS_CANCEL_ORDER, :2365
## DESIGNATE_UNDO (designation undo,
## not combat undo); cancel-order
## binds prove orders can be cancelled,
## no attack-order undo window, wound
## or kill irreversibility point,
## repair compensation, retained
## report/grudge/trauma/legends,
## partial reversal, redo or exact
## restoration class evidenced in
## genuine init text; no remembered
## classic undo behaviour baked.
## PARTIAL naming 70.52 and
## VERIFY-57-01-F18-12-78-reversibility.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-57-01-F18-12-78-reversibility"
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
	"training_reversion_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"military_bind": true,
	"cancel_orders_bind": true,
	"squads_bind": true,
	"squads_move_bind": true,
	"squads_kill_bind": true,
	"squads_cancel_order_bind": true,
	"designate_undo_bind": true,
	"undo_window_evidenced": false,
	"wound_irreversibility_evidenced": false,
	"kill_irreversibility_evidenced": false,
	"repair_compensation_evidenced": false,
	"retained_grudge_evidenced": false,
	"partial_reversal_evidenced": false,
	"redo_evidenced": false,
	"exact_restoration_evidenced": false,
}
const SURFACES := ["attack_orders_engagement",
	"wounding_killing",
	"equipment_damage_loss",
	"squad_orders_stationing",
	"combat_reports"]
const FORMS := ["reversible_subject",
	"reversal_mode",
	"point_of_no_return",
	"reversal_window",
	"reverser",
	"exactness",
	"retained_effects",
	"partial_reversal",
	"reversal_of_reversal",
	"reversal_recording"]
const HAZARDS := {
	"landed_blow_undone_by_cancel": "repaired interim: a landed blow is never undone interim by cancelling the order that caused it interim, cancellation stops future engagement interim and wound kill report and grudge consequences are retained interim; faithful candidate classic landed blow undone by order cancellation VERIFY-flagged",
	"replacement_as_exact_restoration": "repaired interim: replacement equipment is never presented interim as exact restoration of a destroyed item interim, replacement is compensation or recreation interim with new identity interim and lost wear and history named interim; faithful candidate classic replacement presented as exact restoration VERIFY-flagged",
	"reports_grudges_erased_on_recall": "repaired interim: reports grudges trauma and legends entries are never erased interim when a squad is recalled interim, recall reverses stationing interim only and retained effects stay recorded interim; faithful candidate classic reports and grudges erased on recall VERIFY-flagged",
	"compensated_kill_reported_reversed": "repaired interim: a compensated kill is never reported interim as reversed interim, compensation is recorded interim beside the retained death interim and the kill stays irreversible interim; faithful candidate classic compensated kill reported as reversed VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# A report records a reversal; it
	# is not itself reversed by redoing
	# the order it describes.
	return surface == "combat_reports" \
		and form == "reversal_of_reversal"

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
			"reason": "impossible interim: a combat report records reversal interim, re-issuing an order is a fresh order interim never a reversal of the report interim, no fields inherited interim",
			"template": "70.52 cited, never redefined interim; host 12.77 cited; registers 140.37/444.34 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"reversible_subject": _subject(surface),
		"reversal_mode": _mode(surface),
		"point_of_no_return": _point(surface),
		"reversal_window": _window(surface),
		"reverser": _reverser(surface),
		"exactness": _exactness(surface),
		"retained_effects": _retained(surface),
		"partial_reversal": _partial(surface),
		"reversal_of_reversal": _redo(surface),
		"reversal_recording": _recording(surface),
		"computation_audit": "decided by the reversibility owner interim relative to the subject it governs interim, subject mode point window reverser exactness retained effects and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject mode point window reverser exactness retained effects and state interim or print the recomputation point interim, transferred reversal binds only as rowed interim, unknown unmapped reversibility represented unknown interim never general undo interim, no invented mode window or reverser interim",
		"template": "70.52 cited, never redefined interim; host 12.77 cited; registers 140.37/444.34 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"attack_orders_engagement":
			return "subject interim: the attack order and engagement interim, attacker target squad and order named interim, no reversible subject interim where no order stands interim"
		"wounding_killing":
			return "subject interim: the wound or kill interim, attacker target wound and grudge named interim, no reversible subject interim where no wound or kill stands interim"
		"equipment_damage_loss":
			return "subject interim: the damaged or destroyed equipment interim, item wear and history named interim, no reversible subject interim where no damage stands interim"
		"squad_orders_stationing":
			return "subject interim: the squad order and stationing interim, squad members and prior station named interim, no reversible subject interim where no order stands interim"
		_:
			return "subject interim: the combat report interim, report grudge trauma and legends entry named interim, no reversible subject interim where no report stands interim"

static func _mode(surface: String) -> String:
	return "mode interim for " + surface \
		+ ": undo rollback restore compensate repair recreate or redo stated interim citing failure and causality interim, compensated distinct from exactly restored interim, irreversible distinct from expired-window interim, no mode interim where no reversal stands interim"

static func _point(surface: String) -> String:
	return "point interim for " + surface \
		+ ": point of no return stated interim citing round 45 boundary and lifecycle interim, first landed blow interim for consequences interim distinct from order cancellation interim, no point interim where nothing was acted on interim"

static func _window(surface: String) -> String:
	return "window interim for " + surface \
		+ ": reversal window and deadline stated interim citing time and round 45 interim, expired-window distinct from reversible interim, no window interim where reversal never opened interim"

static func _reverser(surface: String) -> String:
	return "reverser interim for " + surface \
		+ ": who or what may reverse stated interim citing round 52 authority and round 53 obligation interim, unauthorised reversal refused interim, no reverser interim where no reversal stands interim"

static func _exactness(surface: String) -> String:
	return "exactness interim for " + surface \
		+ ": exact versus approximate restoration stated interim citing persistence determinism and provenance interim, repair retains wear and history interim, replacement is new identity interim never exact interim, no exactness interim where nothing is restored interim"

static func _retained(surface: String) -> String:
	return "retained interim for " + surface \
		+ ": side effects retained versus undone stated interim citing causality round 55 cost and round 54 risk interim, reports grudges trauma legends movement fatigue and exposure retained interim, no retained effects interim where no consequence stands interim"

static func _partial(surface: String) -> String:
	return "partial interim for " + surface \
		+ ": partial reversal combatant by combatant stated interim citing round 56 capacity and failure interim, partially-reversible distinct from reversible and irreversible interim, no partial reversal interim where reversal is whole or none interim"

static func _redo(surface: String) -> String:
	return "redo interim for " + surface \
		+ ": reversal of reversal stated interim citing causality and time interim, re-issuing a cancelled order is a fresh order interim never redo interim, double reversal refused interim, no redo interim where no reversal stands interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface \
		+ ": subject mode point window reverser exactness retained effects and outcome recorded interim citing provenance and persistence interim, unrecorded reversal never presented as undo interim, no reversal record interim where no reversal stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 1,
		"impossible": 1,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: reversible, irreversible,
## partially-reversible, compensated,
## restored, redo, expired-window,
## no-reversal. ctx: {variant, surface,
## stage, authorised, hazard_case}
## stage: ordered/moving/engaged/
## blow_landed/killed/destroyed
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["reversible", "irreversible",
			"partially_reversible",
			"compensated", "restored",
			"redo", "expired_window",
			"no_reversal", "unknown",
			"cancel_order", "recall",
			"repair", "double_reversal"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var stage := String(ctx.get("stage", "ordered"))
	if not ["ordered", "moving", "engaged",
			"blow_landed", "killed",
			"destroyed"].has(stage):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var acted := stage in ["blow_landed",
		"killed", "destroyed"]
	match variant:
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"general_undo": false,
				"reversed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_reversal":
			return {"ok": true,
				"state": "no_reversal",
				"mode": "",
				"window": "",
				"reverser": "",
				"reversed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"reversible":
			if acted:
				return {"ok": true,
					"state": "irreversible",
					"reversed": false,
					"retained": true,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "reversible",
				"reversed": true,
				"retained": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"irreversible":
			return {"ok": true,
				"state": "irreversible",
				"reversed": false,
				"retained": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"partially_reversible":
			return {"ok": true,
				"state": "partially_reversible",
				"reversed": true,
				"retained": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"compensated":
			# Compensation never exact,
			# never reported reversed.
			return {"ok": true,
				"state": "compensated",
				"reversed": false,
				"exact": false,
				"retained": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"restored":
			if stage == "destroyed" \
					or stage == "killed":
				return {"ok": true,
					"state": "compensated",
					"reversed": false,
					"exact": false,
					"new_identity": true,
					"retained": true,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "restored",
				"reversed": true,
				"exact": true,
				"retained": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"redo":
			# Re-issue is a fresh order.
			return {"ok": true,
				"state": "fresh_order",
				"redo": false,
				"reversed": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"expired_window":
			return {"ok": true,
				"state": "expired_window",
				"reversed": false,
				"retained": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"cancel_order":
			if not bool(ctx.get("authorised", true)):
				return {"ok": true,
					"state": "refused",
					"reversed": false,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			if acted:
				# Order stops, consequences
				# retained, blow not undone.
				return {"ok": true,
					"state": "order_cancelled_consequences_retained",
					"reversed": true,
					"blow_undone": false,
					"retained": true,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "order_cancelled",
				"reversed": true,
				"blow_undone": false,
				"retained": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"recall":
			return {"ok": true,
				"state": "recalled",
				"reversed": true,
				"reports_retained": true,
				"grudges_retained": true,
				"retained": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"repair":
			if stage == "destroyed":
				return {"ok": true,
					"state": "replaced_compensation",
					"exact": false,
					"new_identity": true,
					"retained": true,
					"reported": true,
					"label": LABEL, "verify": VERIFY}
			return {"ok": true,
				"state": "repaired",
				"exact": false,
				"same_item": true,
				"wear_retained": true,
				"retained": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			# double_reversal refused.
			return {"ok": true,
				"state": "double_reversal_refused",
				"reversed": false,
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
	if not ["reversible", "irreversible",
			"partially_reversible",
			"compensated", "restored",
			"expired_window", "no_reversal",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_general_undo": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
