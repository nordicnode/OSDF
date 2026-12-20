class_name ReportProtectionPrecedence
extends RefCounted
## Prompt 13.21 sole owner: precedence of unique-speech protection
## (13.14) against expiry, eviction, aggregation, read-marking,
## explicit deletion and world end. Cites 13.8 age expiry, 13.10
## flood eviction, 13.12/13.15 aggregation, 13.14 protection,
## 13.20 rank table, 70.27 precedence template, 14.5 tie-break;
## none restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt :171
## [REGULAR_CONVERSATION:A_D], :172 [CONFLICT_CONVERSATION:A_D:UCR_A]
## (conversation routes announcement log, conflict also appends to
## an active report, creates none); :98 STRANGE_MOOD A_D:D_D:P:R,
## :281 NEW_DEMAND A_D:D_D, :282 NEW_MANDATE A_D:D_D,
## :339-342 CRIME_WITNESS_* A_D:D_D:BOX:P:R. Zero protect/expir/
## evict/precedence/unread tokens in genuine announcements/
## interface/d_init text (grep verified). No unique-speech
## protection, report expiry/eviction, report aggregation or
## read-marking is evidenced; aggregation is an announcements
## surface (capture 16 xN), reports flat (capture 17). No
## protection rank, lapse, marker or evaluation order is classic.
## Interim rows candidate/project-chosen/non-classic, PARTIAL
## naming VERIFY-35.4-precedence,
## VERIFY-118-01-F18-13-21-protection-precedence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-118-01-F18-13-21-protection-precedence"
const SPEC_VERIFY := "VERIFY-35.4-precedence"
const GENUINE := {"regular_conversation_a_d": true, "conflict_conversation_a_d_ucr_a": true, "demand_mandate_announcements": true, "crime_witness_box": true, "unique_speech_protection_evidenced": false, "report_age_expiry_evidenced": false, "report_flood_eviction_evidenced": false, "report_aggregation_evidenced": false, "read_marking_evidenced": false, "protection_marker_evidenced": false, "evaluation_order_evidenced": false}
## Protected classes cited from 13.14, never re-minted here.
const CLASSES := ["demand", "mandate", "mood_utterance", "crime_witness_notice", "witness_report", "squad_raid_return"]
const RULES := ["age_expiry", "flood_eviction", "group_aggregation", "read_marking", "explicit_deletion", "world_end"]
## Protection overrides these interim; these override protection.
const PROTECTION_WINS := ["age_expiry", "flood_eviction", "group_aggregation", "read_marking"]
const RULE_WINS := ["explicit_deletion", "world_end"]
const STACKING_CEILING := 3
const HAZARDS := {
	"protected_expires_or_evicted_live": "repaired interim",
	"protected_disappears_into_group_count": "repaired interim",
	"protection_survives_past_lapse": "repaired interim",
	"exception_evaluated_last": "repaired interim",
}
## One census row interim: protected class x acting rule, full
## 70.27 tuple fields cited. Rank inside the 13.20 table is cited
## from there, never re-minted; no unlisted rule defeats a live
## protection by default.
static func row(cls: String, rule: String) -> Dictionary:
	if not CLASSES.has(cls) or not RULES.has(rule):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var wins := PROTECTION_WINS.has(rule)
	var verdict := "protection overrides interim" if wins else "rule overrides protection interim"
	var fate := "survives, findable interim" if wins else "removed, tombstone cited 13.14 interim"
	return {"ok": true, "classic": false, "claimant_class": cls, "rule": rule, "verdict": verdict, "rank_composition": "rank cited 13.20 table, never re-minted interim", "exemption_scope": "list row, group count, zoom target, unread total interim", "exemption_duration": "until obligation resolved or rowed lapse interim", "stacking_ceiling": STACKING_CEILING, "lawful_tie_break": "age then stable identifier, 14.5 cited interim", "loser_fate": fate, "evaluation_order": "protection check first, then expiry, eviction, aggregation-hiding, same tick interim", "feedback_surface": "marker while live, none after lapse; never ordinary while live interim", "aggregation_form": "may fold into count, never hides the row interim" if rule == "group_aggregation" else "not applicable interim", "label": LABEL, "verify": VERIFY}
## Same-tick evaluation interim, order fixed by this table alone,
## never subsystem call order. Protected at tick start but lapsed
## by tick end survives that tick; from the next tick the rule
## acts normally and the marker is gone. Explicit deletion and
## world end act regardless of protection.
static func evaluate(cls: String, rule: String, protection_live: bool, lapsed_this_tick: bool) -> Dictionary:
	if not CLASSES.has(cls) or not RULES.has(rule):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	if RULE_WINS.has(rule):
		return {"ok": true, "outcome": "removed", "marker": false, "findable": false, "label": LABEL, "verify": VERIFY}
	if protection_live or lapsed_this_tick:
		return {"ok": true, "outcome": "survives", "marker": protection_live, "findable": true, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "outcome": "rule_acts", "marker": false, "findable": rule == "group_aggregation", "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"classes": CLASSES.size(), "rules": RULES.size(), "rows": CLASSES.size() * RULES.size(), "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
