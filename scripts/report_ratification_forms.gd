class_name ReportRatificationForms
extends RefCounted
## Prompt 13.78 sole owner: report ratification and
## confirmation forms (70.90 tuple).
## Host Prompt 13.77 cited, restated none; cites
## delegation 94, guarantee 93; commitment 92,
## consent 91; reciprocity 90, reward 89;
## sanction 88, exemption 87; appeal 86,
## authority 52; obligation 53, identity 58;
## failure 47, absence 43; signalling 77,
## 70.90 ratification template, registers
## 140.75/444.72 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report ratification rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero ratif/endors tokens
## in genuine announcements, interface and d_init
## text (grep verified, 0 hits in all three); the only
## confirm hits are interface A_ATTACK_CONFIRM and
## MENU_CONFIRM binds and d_init embark confirmation
## POST_PREPARE_EMBARK_CONFIRMATION, none a report
## ratification rule. No ratified subject, ratifier,
## original actor, ratification trigger, ratification
## scope, effective date, refusal rule, ratification
## display rule or ratification recording rule is
## evidenced for reports, and no classic report
## ratification behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-95-01-F19-13-78-ratification,
## VERIFY-175-01-F18-13-78-ratification, template 70.90.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-175-01-F18-13-78-ratification"
const SPEC_VERIFY := "VERIFY-95-01-F19-13-78-ratification"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "ratified_subject_evidenced": false, "ratifier_evidenced": false, "original_actor_evidenced": false, "ratification_trigger_evidenced": false, "ratification_scope_evidenced": false, "effective_date_evidenced": false, "refusal_rule_evidenced": false, "ratification_display_rule_evidenced": false, "ratification_recording_evidenced": false}
const SURFACES := ["report_lists", "announcement_entries", "combat_report_entries", "hunting_entries", "report_detail_panels"]
const FORMS := ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_lists": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"],
	"announcement_entries": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"],
	"combat_report_entries": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "refusal_rule", "ratification_display_rule", "ratification_recording"],
	"hunting_entries": ["ratified_subject", "ratifier", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"],
	"report_detail_panels": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule"],
}
const HAZARDS := {
	"active_ratification_displayed_void_second_shares_ratification": "repaired interim",
	"expired_ratification_returns_unratified_after_reload_none_rowed": "repaired interim",
	"ratified_unrowed_ratifier_or_original_actor": "repaired interim",
	"confirmed_beyond_unrowed_scope_or_effective_date": "repaired interim",
	"ratification_outcome_invented_contrary_to_rows": "repaired interim",
	"no_ratification_collapsed_unratified": "repaired interim",
}
## One census row interim: surface x ratification form,
## full 70.90 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"ratified_subject":
				behaviour = "the ratified subject, a report entry, an announcement record, a combat entry, a hunting figure, a standing report list or no ratified subject at all exactly as rowed and never assumed, is printed interim citing delegation (round 94) and guarantee (round 93), unratified distinct from offered, offered from ratified, ratified from conditional, conditional from active, active from refused, refused from expired, expired from revoked, revoked from void, void from no-ratification, ratified from unratified, absence of a ratified subject, a ratifier, an original actor, a ratification trigger, a ratification scope, an effective date, a refusal rule or a ratification display rule stated in words never left blank, a surface with no ratification at all printing its no-ratification row explicitly, a report list never displaying active ratification for a case whose rowed ratification was void while a second case silently shares that ratification"
			"ratifier":
				behaviour = "the ratifier, the confirming report designation, announcement or combat state, hunting category, detail category or no ratifier as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), ratification only by the rowed ratifier, never by display accident, a case never ratified by an unrowed ratifier for an unrowed original actor"
			"original_actor":
				behaviour = "the original actor whose earlier act is confirmed, drawn from the confirming report designation, announcement or combat state, hunting category, detail category or no original actor as rowed and never assumed, is printed interim citing authority (round 52) and identity (round 58), original actor only where rowed, active never presented for a void ratification"
			"ratification_trigger":
				behaviour = "the ratification trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as offered or ratified, a case never confirmed beyond unrowed scope or effective date"
			"ratification_scope":
				behaviour = "the ratification scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), offered, ratified and conditional presentation only where rowed, whether ratification confirms an earlier act retroactively or only from its effective date stated, void never presented as merely conditional"
			"effective_date":
				behaviour = "the effective date exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), ratification outcomes never invented contrary to rows, ratified kept strictly apart from offered, void strictly apart from no-ratification, whether re-ratification or transfer to another ratifier is rowed stated"
			"refusal_rule":
				behaviour = "the refusal rule, what happens on refusal, expiry, revocation and voiding, and when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or ratified rather than merely offered are printed interim citing failure (round 47) and absence (round 43), whether the ratified case is restored, narrowed, confirmed or left standing, and what happens when ratifier, original actor or ratified subject is removed, replaced or unavailable, stated"
			"ratification_display_rule":
				behaviour = "the ratification display rule is printed interim citing signalling (round 77), whether unratified, offered, ratified, conditional, active, refused, expired, revoked, void and no-ratification states are distinguishable, and whether ratifier, original actor, ratification trigger, ratification scope, effective date and refusal rule are shown or hidden, stated, no-ratification never collapsed into unratified, expired never shown as no-ratification"
			"ratification_recording":
				behaviour = "ratification recording is printed interim citing commitment (round 92), whether each offer, ratification, condition, activation, refusal, expiry, revocation and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-ratification never carrying a ratified subject, ratifier, original actor, ratification trigger, ratification scope, effective date or refusal rule"
	return {"ok": true, "classic": false, "reachable": reachable, "ratified_subject": "ratified subject interim (report entry/announcement record/combat entry/hunting figure/standing report list/no ratified subject as rowed), no ratified subject stated in words where that is the ruling, unratified distinct from offered, ratified from conditional, void from no-ratification", "ratifier": "ratifier interim (confirming report designation/announcement or combat state/hunting category/detail category/no ratifier as rowed), no ratifier stated in words where that is the ruling, case never ratified by an unrowed ratifier", "original_actor": "original actor interim (confirming report designation/announcement or combat state/hunting category/detail category/no original actor as rowed), no original actor stated in words where that is the ruling, case never ratified for an unrowed original actor", "ratification_trigger": "ratification trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never confirmed beyond unrowed scope or effective date", "ratification_scope": "ratification scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "effective_date": "effective date interim exactly as rowed, no effective date stated in words where that is the ruling, ratification outcomes never invented contrary to rows", "refusal_rule": "refusal rule interim, no refusal stated in words where that is the ruling, expired/revoked/void/refused/active/conditional/ratified/offered stated before counting", "ratification_display_rule": "ratification display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-ratification never collapsed into unratified, expired never shown as no-ratification", "ratification_recording": "ratification recording interim, no record stated in words where that is the ruling, no-ratification never carrying a ratified subject, ratifier, original actor, ratification trigger, ratification scope, effective date or refusal rule", "persistence": "persistence across save, load and transfer interim, ratified subject, ratifier, original actor, ratification trigger, ratification scope, effective date, refusal rule and ratification display state preserved or recomputation point printed, unratified/ratified/refused rowed transitions, a reload neither returning an expired ratification as merely unratified where none was rowed nor displaying active ratification for a void case, a contradicted row reopens its Check", "unknown_ratification": "unknown ratification interim, unknown represented unknown, never shown as unratified, offered, ratified, conditional, active, refused, expired, revoked, void or no-ratification, unrowed ratification gets no invented ratifier, original actor or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Ratification assessment interim: active for void,
## expired returning unratified, unrowed ratifier or
## original actor, beyond unrowed scope or effective
## date, invented outcome, no-ratification collapsed
## flagged.
static func assess(active_ratification_displayed_void_second_shares_ratification: bool, expired_ratification_returns_unratified_after_reload_none_rowed: bool, ratified_unrowed_ratifier_or_original_actor: bool, confirmed_beyond_unrowed_scope_or_effective_date: bool, ratification_outcome_invented_contrary_to_rows: bool, no_ratification_collapsed_unratified: bool) -> Dictionary:
	var flags: Array = []
	if active_ratification_displayed_void_second_shares_ratification:
		flags.append("a report list displaying active ratification for a case whose rowed ratification was void while a second case silently shares that ratification")
	if expired_ratification_returns_unratified_after_reload_none_rowed:
		flags.append("an expired report ratification returning as merely unratified after save and load where no unratified state was rowed")
	if ratified_unrowed_ratifier_or_original_actor:
		flags.append("a case ratified by an unrowed ratifier for an unrowed original actor")
	if confirmed_beyond_unrowed_scope_or_effective_date:
		flags.append("a case confirmed beyond unrowed scope or effective date")
	if ratification_outcome_invented_contrary_to_rows:
		flags.append("a ratification outcome invented contrary to rows")
	if no_ratification_collapsed_unratified:
		flags.append("no-ratification collapsed into unratified")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
