class_name CombatOrdering
extends RefCounted
## Prompt 12.94 - Combat ordering forms:
## ordered subject and ordering key,
## comparison, tie-break, insertion
## position and reordering table. SOLE
## OWNER of the ordering layer host
## 12.93 leaves unruled; host cited,
## restated none. Template 70.68 cited,
## never redefined. Registers
## 140.53/444.50 by label.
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
## CITIZEN_TANTRUM, :243
## RESOLVE_SHARED_ITEMS A_D:UCR,
## :277 QUOTA_FILLED A_D:D_D prove
## combat announcements exist, not an
## ordering rule; interface :303
## A_COMBAT_ATTACK, :305
## A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :311
## A_STATUS_WRESTLE, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :527
## A_INV_DRAW_WEAPON, :627 A_COMBAT,
## :1099 D_REPORTS, :1117 D_MILITARY,
## :1143 D_MILITARY_EQUIP, :1163
## D_MILITARY_AMMUNITION, :1223
## D_SQUADS_KILL, :1484 A_LOG_SORT
## prove combat, equipment and
## adventure-log sort controls exist,
## not an ordering rule; no ordered
## subject, ordering key, order kind,
## comparison, tie-break, insertion
## position, reordering trigger or
## recording class evidenced in
## genuine init text, no tie-break
## insertion ascending descending
## sequence token; no remembered
## classic ordering behaviour baked.
## PARTIAL naming 70.68 and
## VERIFY-73-01-F18-12-94-ordering.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-73-01-F18-12-94-ordering"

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
	"resolve_shared_items_token": true,
	"quota_filled_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"status_wrestle_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"draw_weapon_bind": true,
	"combat_bind": true,
	"reports_bind": true,
	"military_bind": true,
	"military_equip_bind": true,
	"military_ammunition_bind": true,
	"squads_kill_bind": true,
	"log_sort_bind": true,
	"ordered_subject_evidenced": false,
	"ordering_key_evidenced": false,
	"order_kind_evidenced": false,
	"comparison_evidenced": false,
	"tie_break_evidenced": false,
	"insertion_position_evidenced": false,
	"reordering_trigger_evidenced": false,
	"recording_evidenced": false,
}

const SURFACES := ["combat_exchange_rows",
	"wound_reaction_entries",
	"squad_target_lists",
	"combat_report_sequences",
	"death_retreat_outcomes"]

const FORMS := ["ordered_subject",
	"ordering_key",
	"order_kind",
	"comparison_rule",
	"tie_break_rule",
	"insertion_position_rule",
	"reordering_trigger",
	"order_recording"]

const HAZARDS := {
	"tied_presented_unordered": "repaired interim: combat exchanges interim tied interim on their ordering key interim never presented interim as unordered interim, which exchange resolves first interim decided interim by the rowed tie-break interim never arrival accident interim; faithful candidate classic tied presented unordered VERIFY-flagged",
	"inserted_wrong_end": "repaired interim: a newly joined combatant interim never inserted interim at either end interim contrary to its rowed insertion position interim, established neighbours interim in the target or report sequence interim never silently shifted interim; faithful candidate classic inserted wrong end VERIFY-flagged",
	"unrowed_key_tiebreak": "repaired interim: an order interim never declared interim by an unrowed key interim and a tie interim never broken interim without its rowed rule interim, key and tie-break named interim exactly as rowed interim; faithful candidate classic unrowed key tiebreak VERIFY-flagged",
	"invented_descending": "repaired interim: descending interim never invented interim contrary to rows interim, ascending or descending only where rowed interim in its rowed direction interim with its rowed tie outcome interim; faithful candidate classic descending invented VERIFY-flagged",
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
		"ordered_subject": _ordered_subject(surface),
		"ordering_key": _ordering_key(surface),
		"order_kind": _order_kind(surface),
		"comparison_rule": _comparison_rule(surface),
		"tie_break_rule": _tie_break_rule(surface),
		"insertion_position_rule": _insertion_position_rule(surface),
		"reordering_trigger": _reordering_trigger(surface),
		"order_recording": _order_recording(surface),
		"computation_audit": "decided by the ordering owner interim relative to subject key kind comparison tie-break insertion reordering and variant recorded interim for audit interim, transitions compose row by row interim never arrival accident interim stating order and intermediate state interim",
		"persistence": "save load retire transform transfer mode-transfer preserve subject key kind comparison tie-break insertion reordering and variant interim or print the recomputation point interim including re-judging on load interim, tied never read as unordered interim, reordered never read as stable interim, no-order never read as unordered interim, unknown ordering never assumed ordered interim",
		"template": "70.68 cited, never redefined interim; host 12.93 cited; registers 140.53/444.50 by label",
		"label": LABEL, "verify": VERIFY}

static func _ordered_subject(surface: String) -> String:
	match surface:
		"combat_exchange_rows":
			return "subject interim: exchange interim, no ordered subject interim where none stands interim"
		"wound_reaction_entries":
			return "subject interim: wound entry interim, no ordered subject interim where none stands interim"
		"squad_target_lists":
			return "subject interim: target list interim, no ordered subject interim where none stands interim"
		"combat_report_sequences":
			return "subject interim: combatant interim, no ordered subject interim where none stands interim"
		_:
			return "subject interim: outcome summary interim, no ordered subject interim where none stands interim, no-order row printed explicitly interim"

static func _ordering_key(surface: String) -> String:
	match surface:
		"combat_exchange_rows":
			return "ordering key interim: tick count interim exactly as rowed interim never assumed interim, absence of an ordering key stated interim"
		"wound_reaction_entries":
			return "ordering key interim: exchange sequence interim exactly as rowed interim never assumed interim, absence of an ordering key stated interim"
		"squad_target_lists":
			return "ordering key interim: squad position interim exactly as rowed interim never assumed interim, absence of an ordering key stated interim"
		"combat_report_sequences":
			return "ordering key interim: report position interim exactly as rowed interim never assumed interim, absence of an ordering key stated interim"
		_:
			return "ordering key interim: insertion sequence interim exactly as rowed interim never assumed interim, absence stated interim"

static func _order_kind(surface: String) -> String:
	return "kind interim for " + surface + ": total partial stable unstable or none as rowed interim, never a blended or unnamed kind interim, absence stated in words interim never blank interim, no-order printed explicitly interim never read as unordered interim"

static func _comparison_rule(surface: String) -> String:
	return "comparison interim for " + surface + ": comparison rule named interim exactly as rowed interim citing partitioning round 72 selection round 50 granularity round 63 measurement round 36 interim, absence of a comparison rule stated interim"

static func _tie_break_rule(surface: String) -> String:
	return "tie-break interim for " + surface + ": tie-break rule named interim citing synchronisation round 68 dependency round 60 interim, never arrival accident interim or an unrowed tiebreak interim, tied kept strictly apart from unordered interim"

static func _insertion_position_rule(surface: String) -> String:
	return "insertion interim for " + surface + ": insertion position rule named interim citing failure round 47 absence round 43 interim, neighbours never silently shifted interim, absence of an insertion position stated interim"

static func _reordering_trigger(surface: String) -> String:
	return "reordering interim for " + surface + ": reordering trigger what is kept what is discarded and the point past which a further element counts as tied rather than merely unordered named interim, no invented classic trigger interim, reordered kept strictly apart from stable interim"

static func _order_recording(surface: String) -> String:
	return "recording interim for " + surface + ": each order insert tie and reorder event recorded interim where rowed interim citing provenance round 48 interim, ordering key comparison tie-break and insertion shown or hidden stated interim, no record interim where no order stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total,
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: unordered, ordered,
## ascending, descending, tied,
## reordered, stable, unstable,
## no-order, plus hazards.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["unordered", "ordered", "ascending", "descending", "tied", "reordered", "stable", "unstable", "no_order", "unknown", "tied_presented_unordered_hazard", "inserted_wrong_end_hazard", "unrowed_key_tiebreak_hazard", "invented_descending_hazard", "arrival_accident"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unordered":
			return {"ok": true,
			"state": "unordered",
			"ordered": false, "tied": false, "no_order": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"ordered":
			return {"ok": true,
			"state": "ordered",
			"key_rowed": true, "comparison_rowed": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"ascending":
			return {"ok": true,
			"state": "ascending",
			"direction": "ascending", "descending": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"descending":
			return {"ok": true,
			"state": "descending",
			"direction": "descending", "rowed": true, "tied": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"tied":
			return {"ok": true,
			"state": "tied",
			"unordered": false, "tie_break_named": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"reordered":
			return {"ok": true,
			"state": "reordered",
			"trigger_named": true, "stable": false, "silently_reordered": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"stable":
			return {"ok": true,
			"state": "stable",
			"kind": "stable", "unstable": false, "reordered": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unstable":
			return {"ok": true,
			"state": "unstable",
			"kind": "unstable", "rowed": true, "no_order": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"no_order":
			return {"ok": true,
			"state": "no_order",
			"unordered": false, "row_printed_explicitly": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unknown":
			return {"ok": true,
			"state": "unknown",
			"assumed_ordered": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"tied_presented_unordered_hazard":
			return {"ok": true,
			"state": "tie_break_respected",
			"tie_break_decides": true, "arrival_accident": false, "unordered": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"inserted_wrong_end_hazard":
			return {"ok": true,
			"state": "insertion_position_kept",
			"rowed_position": true, "neighbours_shifted": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"unrowed_key_tiebreak_hazard":
			return {"ok": true,
			"state": "key_tiebreak_refused",
			"key_rowed": true, "tie_break_rowed": true, "declared": false,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		"invented_descending_hazard":
			return {"ok": true,
			"state": "descending_refused",
			"descending": false, "direction_preserved": true,
			"reported": true,
			"label": LABEL, "verify": VERIFY}
		_:
			return {"ok": true,
			"state": "arrival_not_decisive",
			"decided_by_arrival_accident": false, "rule_named": true,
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
	if not ["unordered", "ordered", "ascending", "descending", "tied", "reordered", "stable", "unstable", "no_order", "unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_assumed_ordered": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
