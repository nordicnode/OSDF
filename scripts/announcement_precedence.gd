class_name AnnouncementPrecedence
extends RefCounted
## Prompt 12.56 — Announcement flood
## displacement precedence for modal
## and safety lines. SOLE OWNER of
## the precedence layer Prompt 12.25
## leaves unruled; host 12.25 cited,
## restated none of it. Template
## 70.27 cited, never redefined;
## tie-break 14.5 cited; coalescing
## 12.35 and entitlement 12.31 cited
## neighbours, never re-ruled.
## Genuine evidence first:
## announcements.txt header: BOX or
## DO_MEGA appears in a box and
## pauses; P pause, R recenter,
## D_D dwarf log and bottom.
## 339 tokens, 26 BOX, 207 D_D
## without BOX. :62/:63 DIG_CANCEL
## D_D:P:R, :66 AMBUSH_HERO
## D_D:BOX:P:R, :98 STRANGE_MOOD
## D_D:P:R, :99/:100 MADE/NAMED
## ARTIFACT D_D:BOX:P:R, :106
## MEGABEAST_ARRIVAL D_D:BOX:P:R,
## :107 BERSERK_CITIZEN D_D:P:R,
## :117 CANCEL_JOB D_D, :119
## CITIZEN_DEATH D_D:UCR_A. No siege
## token; siege is a banner state.
## Flags user-configurable; death,
## cancellation, mood-demand are
## ordinary D_D lines in shipped
## config. No rank, exemption,
## stacking, tie-break, loser fate,
## alert letter or ticker evidenced.
## PARTIAL VERIFY-35.1-precedence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-35.1-precedence"
const GENUINE := {
	"tokens_339": true,
	"box_tokens_26": true,
	"dd_without_box_207": true,
	"box_pauses_header": true,
	"dd_bottom_header": true,
	"dig_cancel_pause_recenter": true,
	"ambush_hero_box": true,
	"strange_mood_pause_recenter": true,
	"made_artifact_box": true,
	"megabeast_arrival_box": true,
	"berserk_pause_recenter": true,
	"cancel_job_plain_dd": true,
	"citizen_death_plain_dd": true,
	"siege_token": false,
	"rank_table_evidenced": false,
	"exemption_evidenced": false,
	"alert_letter_evidenced": false,
	"ticker_evidenced": false,
	"loser_fate_evidenced": false,
}
const CLASSES := ["box_modal",
	"pause_recenter_dd", "plain_dd",
	"no_dd_token", "siege_line"]
const TRANSITIONS := ["same_tick_flood",
	"acknowledge", "expire", "displace",
	"alert_letter"]
const ABSENT := ["no_dd_token", "siege_line"]
const RANK := {
	"box_modal": "exempt interim: modal box, pauses game, does not compete for bottom lines interim; exemption display-only, never extends to retention interim",
	"pause_recenter_dd": "rank 1 interim among D_D claimants, exempt from displacement until acknowledged interim; exemption ends at the acknowledgement event itself, not next flood interim",
	"plain_dd": "rank 2 interim among D_D claimants, no exemption interim; routine line never displaces an exempt class interim",
	"no_dd_token": "absent interim: token without D_D never claims bottom lines, absence printed, no rank inherited",
	"siege_line": "absent interim: no siege announcement token, siege is a banner state, absence printed, no rank inherited",
}
const TIE := "interim tie-break cited 14.5, never redefined: severity, then age, then stable identifier, consulted in that order interim; same-tick lines collected and ranked before any shown, displaced or dropped, arrival and insertion order never decide interim"
const CEILING := "interim stacking ceiling: one exemption per line, stacking past ceiling has no effect and is a defect interim; no exemption unbounded, none printed permanent interim"
const LOSER := "interim loser fate printed per line: log-only retained in dwarf log, coalesced per 12.35 cited, or dropped-with-count; never ticker-only, ticker absent interim; loser never vanishes without printed fate interim; display suppression never changes underlying state interim"
const EVAL := "interim evaluation order: collect same-tick claimants, evaluate acknowledgement and expiry before ranking new arrivals interim, rank, show winners, record loser fate same tick interim; win-display-lose-retention and reverse print both outcomes interim"
const FEEDBACK := "interim feedback surface: bottom lines for winners, dwarf log retains every loser interim; alert letter absent, ticker absent, both printed absent interim; no surface implies a displaced line was never generated interim"
const TRANSITION_ROWS := {
	"same_tick_flood": "all same-tick claimants collected and ranked before display interim; survivors identical under shuffled insertion interim",
	"acknowledge": "exemption stops at the acknowledgement event itself interim; acknowledged line then competes at its rank interim",
	"expire": "expiry evaluated before ranking new arrivals interim; expired exemption never shields against same-tick flood interim",
	"displace": "may-displace interim: higher rank displaces lower, exempt class never displaced by routine line interim; loser fate printed interim",
	"alert_letter": "absent interim: no alert letter or ticker evidenced, absence printed; no private letter ordering minted interim",
}
const HAZARDS := {
	"routine_buries_modal_safety": "repaired interim: routine plain D_D line never displaces box modal or unacknowledged pause-recenter line; faithful candidate routine buries safety VERIFY-flagged",
	"exempt_deletes_loser_log": "repaired interim: exemption is display-only, loser log record always retained; faithful candidate exempt line deletes loser record VERIFY-flagged",
	"insertion_order_survivors": "repaired interim: same-tick survivors identical under shuffled insertion, severity age stable-id tie-break; faithful candidate insertion-order survivors VERIFY-flagged",
}

static func row(claimant_class: String,
		transition: String) -> Dictionary:
	if not CLASSES.has(claimant_class) \
			or not TRANSITIONS.has(transition):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var absent := ABSENT.has(claimant_class)
	var rank: String = RANK[claimant_class]
	var trans: String = TRANSITION_ROWS[transition]
	if absent:
		rank = "impossible interim: " \
			+ claimant_class + " absent claimant class, absence printed, row not omitted, no rank inherited"
		trans = "impossible interim, class absent"
	return {"ok": true,
		"key": claimant_class + "_" + transition,
		"claimant_class": claimant_class,
		"transition": transition,
		"impossible": absent,
		"claimant_classes": claimant_class,
		"rank_composition": rank,
		"exemption_scope_duration": rank,
		"stacking_ceiling": CEILING,
		"lawful_tie_break": TIE,
		"loser_fate": LOSER,
		"evaluation_order": EVAL,
		"feedback_surface": FEEDBACK,
		"transition_rule": trans,
		"template": "70.27 cited, never redefined interim; host 12.25 cited, restated none of it; 12.35/12.31 cited neighbours",
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	return {"rows": CLASSES.size() \
			* TRANSITIONS.size(),
		"impossible": ABSENT.size() \
			* TRANSITIONS.size(),
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func resolve(claimant_class: String,
		transition: String) -> Dictionary:
	var r := row(claimant_class, transition)
	if not r["ok"]:
		return r
	return {"ok": true, "key": r["key"],
		"impossible": r["impossible"],
		"routine_displaces_exempt": false,
		"loser_vanishes": false,
		"insertion_order_decides": false,
		"private_letter_ordering": false,
		"display_suppression_changes_state": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
