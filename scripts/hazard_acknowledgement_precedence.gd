class_name HazardAcknowledgementPrecedence
extends RefCounted
## Prompt 12.57 — Hazard-warning
## acknowledgement exemption scope,
## duration and stacking. SOLE OWNER
## of the precedence layer Prompt
## 12.32 leaves unruled; host 12.32
## cited, restated none of it.
## Template 70.27 cited, never
## redefined; tie-break 14.5 cited;
## warning matrix 12.28 and
## provenance 12.37 cited neighbours,
## never re-ruled. Registers
## 140.15/444.12 cited by label only.
## Genuine evidence first:
## announcements.txt:62
## [DIG_CANCEL_WARM:A_D:D_D:P:R] and
## :63 [DIG_CANCEL_DAMP:A_D:D_D:P:R]
## pause+recenter, no BOX, are the
## whole evidenced hazard surface:
## dig cancellation on warm/damp
## stone. 339 tokens; no aquifer
## cancel token, no magma warning,
## no acknowledgement, exemption
## scope/duration, escalation
## override or stacking rule
## evidenced anywhere in 0.47.05
## init text. Acknowledgement rows
## print absent as classic surface,
## interim below, never an unbounded
## exemption to bound.
## PARTIAL VERIFY-35.2-precedence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-35.2-precedence"
const GENUINE := {
	"dig_cancel_warm_token": true,
	"dig_cancel_damp_token": true,
	"dig_cancel_pause_recenter": true,
	"dig_cancel_box": false,
	"aquifer_cancel_token": false,
	"magma_warning_token": false,
	"acknowledgement_evidenced": false,
	"exemption_scope_evidenced": false,
	"exemption_duration_evidenced": false,
	"escalation_override_evidenced": false,
	"stacking_rule_evidenced": false,
	"exemption_marker_evidenced": false,
}
const CLASSES := ["damp", "warm",
	"aquifer", "magma_warning"]
const SITUATIONS := ["first_warning",
	"acknowledgement",
	"same_hazard_recurring",
	"different_hazard_same_tile",
	"escalation_same_hazard",
	"designation_removal",
	"redesignation"]
const ABSENT := ["magma_warning"]
const SCOPE := {
	"damp": "interim scope connected region + hazard class, keying 12.32 cited never re-ruled; acknowledgement silences this class in this connected body only interim, never a different class, body or tile outside scope interim; who may acknowledge for whom provenance 12.37 cited interim",
	"warm": "interim scope connected region + hazard class, keying 12.32 cited never re-ruled; acknowledgement silences warm in this connected body only interim, never damp or aquifer on the same tile interim; who may acknowledge for whom provenance 12.37 cited interim",
	"aquifer": "interim scope connected region + hazard class, keying 12.32 cited never re-ruled; aquifer keys as its own class though cancel announce damp-mediated 12.28 cited interim; acknowledging damp never silences aquifer interim",
	"magma_warning": "absent interim: no magma warning token evidenced, absence printed, no scope inherited",
}
const DURATION := "interim duration until state change: exemption lives until the hazard body changes state, designation is removed, or an override fires interim; never permanent for any class interim, no class printed permanent, never a tick count interim; expiry independent of acknowledgement recording order interim"
const OVERRIDE := "interim escalation override: a different hazard class on the same tile breaks a live exemption for that class interim; escalation of the same hazard to a worse severity breaks its own milder exemption interim; acknowledgement issued in the tick a hazard escalates does not cover the escalated form interim; same class same severity inside scope stays silent interim"
const STACKING := "interim stacking ceiling one live exemption per hazard class per connected body; overlapping acknowledgements compose per class, never extend scope or duration interim; stacking past ceiling has no effect and is a defect interim; when one overlapping exemption expires the other remains live for its own class interim, surviving scope and expiry are each row's own interim"
const TIE := "interim tie-break cited 14.5, never redefined: severity, then age, then stable identifier, consulted in that order interim; recording and iteration order never decide interim"
const LOSER := "interim loser fate printed per warning: shown, silenced inside a live exemption with log record retained, or re-shown on override or expiry interim; silenced hazard never presented as absent interim; loser never vanishes without printed fate interim; display suppression never changes underlying hazard state interim"
const EVAL := "interim evaluation order same tick: designation change first, then hazard state change and fluid movement, then digging interim; re-warning fires exactly when scope or duration expires or an override row fires, at no other time interim; acknowledgement evaluated against post-escalation state interim"
const FEEDBACK := "interim feedback surface: DIG_CANCEL_WARM/DAMP line shown, silenced or re-shown per row interim; exemption marker absent, absence printed interim; acknowledged hazard told from never-fired by retained log record interim; override breaking an exemption re-shows the warning line interim; no surface implies a silenced hazard is absent interim"
const SITUATION_ROWS := {
	"first_warning": "warn interim: no live exemption exists, DIG_CANCEL line fires pause+recenter per genuine flags interim; matrix verdicts 12.28 cited interim",
	"acknowledgement": "absent classic surface interim: acknowledgement act itself unevidenced, absence printed; interim exemption begins for this class and connected body only interim",
	"same_hazard_recurring": "silent interim inside live exemption scope and duration; re-warns exactly on expiry or state change interim, never inside a live exemption interim",
	"different_hazard_same_tile": "warn interim: acknowledgement never silences a different hazard class; new class fires its own line interim",
	"escalation_same_hazard": "warn interim: escalated severity breaks the milder exemption, never stays exempt under it interim; same-tick acknowledgement does not cover escalated form interim",
	"designation_removal": "exemption ends interim: removal expires the exemption for that designation interim; hazard state itself unchanged interim",
	"redesignation": "warn interim unless a live exemption for same class and body still covers it interim; redesignation fate 12.28 cited, never re-ruled interim",
}
const HAZARDS := {
	"ack_silences_different_class": "repaired interim: acknowledgement silences its own class and connected body only, different class warns; faithful candidate acknowledgement silences every hazard VERIFY-flagged",
	"escalated_stays_exempt": "repaired interim: escalation breaks the milder exemption and re-warns; faithful candidate escalated hazard stays exempt VERIFY-flagged",
	"rewarn_inside_live_exemption": "repaired interim: re-warning fires only on expiry or override, never inside a live exemption; faithful candidate re-warning every tick VERIFY-flagged",
}

static func row(claimant_class: String,
		situation: String) -> Dictionary:
	if not CLASSES.has(claimant_class) \
			or not SITUATIONS.has(situation):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var absent := ABSENT.has(claimant_class)
	var scope: String = SCOPE[claimant_class]
	var sit: String = SITUATION_ROWS[situation]
	if absent:
		scope = "impossible interim: " \
			+ claimant_class + " absent claimant class, absence printed, row not omitted, no exemption inherited"
		sit = "impossible interim, class absent"
	return {"ok": true,
		"key": claimant_class + "_" + situation,
		"claimant_class": claimant_class,
		"situation": situation,
		"impossible": absent,
		"claimant_classes": claimant_class,
		"rank_composition": scope,
		"exemption_scope_duration": scope \
			+ "; " + DURATION,
		"stacking_ceiling": STACKING,
		"lawful_tie_break": TIE,
		"loser_fate": LOSER,
		"evaluation_order": EVAL,
		"feedback_surface": FEEDBACK,
		"override_rule": OVERRIDE,
		"situation_rule": sit,
		"template": "70.27 cited, never redefined interim; host 12.32 cited, restated none of it; 12.28/12.37 cited neighbours; registers 140.15/444.12 by label",
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	return {"rows": CLASSES.size() \
			* SITUATIONS.size(),
		"impossible": ABSENT.size() \
			* SITUATIONS.size(),
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func resolve(claimant_class: String,
		situation: String) -> Dictionary:
	var r := row(claimant_class, situation)
	if not r["ok"]:
		return r
	var warn := false
	if not r["impossible"]:
		warn = situation in ["first_warning",
			"different_hazard_same_tile",
			"escalation_same_hazard",
			"redesignation"]
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"warns": warn,
		"ack_silences_different_class": false,
		"escalated_stays_exempt": false,
		"rewarn_inside_live_exemption": false,
		"permanent_exemption": false,
		"silenced_presented_absent": false,
		"iteration_order_decides": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
