class_name ReportGuaranteeForms
extends RefCounted
## Prompt 13.76 sole owner: report guarantee forms.
## Host Prompt 13.75 cited, restated none; cites
## commitment 92, consent 91; reciprocity 90,
## reward 89; sanction 88, exemption 87;
## appeal 86, authority 52; obligation 53,
## identity 58; failure 47, absence 43;
## signalling 77, 70.88 guarantee template,
## registers 140.73/444.70 by label;
## none restated. No live consumers rewired,
## no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report guarantee rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero guarantee/guarantor/
## warrant/coverage/honoured/honored/void tokens in
## genuine announcements, interface and d_init text
## (grep verified, 0 hits in all three); the only claim
## hits are announcements :104 MOOD_BUILDING_CLAIMED
## and interface DESIGNATE_CLAIM/UNCLAIM and
## SETUP_RECLAIM binds, none a report guarantee rule.
## No guaranteed subject, guarantor, guarantee trigger,
## guarantee scope, guarantee coverage, guarantee
## duration, claim rule, guarantee display rule or
## guarantee recording rule is evidenced for reports,
## and no classic report guarantee behaviour exists
## to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-93-01-F19-13-76-guarantee,
## VERIFY-173-01-F18-13-76-guarantee, template 70.88.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-173-01-F18-13-76-guarantee"
const SPEC_VERIFY := "VERIFY-93-01-F19-13-76-guarantee"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "guaranteed_subject_evidenced": false, "guarantor_evidenced": false, "guarantee_trigger_evidenced": false, "guarantee_scope_evidenced": false, "guarantee_coverage_evidenced": false, "guarantee_duration_evidenced": false, "claim_rule_evidenced": false, "guarantee_display_rule_evidenced": false, "guarantee_recording_evidenced": false}
const SURFACES := ["announcement_and_report_listings", "combat_and_hunting_reports", "artifact_and_mood_entries", "timestamp_and_category_rows", "unread_and_archived_totals"]
const FORMS := ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_listings": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
	"combat_and_hunting_reports": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
	"artifact_and_mood_entries": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
	"timestamp_and_category_rows": ["guaranteed_subject", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
	"unread_and_archived_totals": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule"],
}
const HAZARDS := {
	"honoured_guarantee_displayed_void_second_shares_guarantee": "repaired interim",
	"expired_guarantee_returns_unguaranteed_after_reload_none_rowed": "repaired interim",
	"guaranteed_unrowed_guarantor": "repaired interim",
	"claimed_beyond_unrowed_scope_or_coverage": "repaired interim",
	"guarantee_outcome_invented_contrary_to_rows": "repaired interim",
	"no_guarantee_collapsed_unguaranteed": "repaired interim",
}
## One census row interim: surface x guarantee form,
## full 70.88 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"guaranteed_subject":
				behaviour = "the guaranteed subject, a report entry, an announcement row, a category listing, a timestamp marker, an archived total or no guaranteed subject at all exactly as rowed and never assumed, is printed interim citing commitment (round 92) and consent (round 91), unguaranteed distinct from offered, offered from guaranteed, guaranteed from conditional, conditional from active, active from claimed, claimed from honoured, honoured from expired, expired from void, void from no-guarantee, guaranteed from unguaranteed, absence of a guaranteed subject, a guarantor, a guarantee trigger, a guarantee scope, a guarantee coverage, a guarantee duration, a claim rule or a guarantee display rule stated in words never left blank, a surface with no guarantee at all printing its no-guarantee row explicitly, a report list never displaying honoured guarantee for a case whose rowed guarantee was void while a second case silently shares that guarantee"
			"guarantor":
				behaviour = "the guarantor, the guaranteeing report owner, category designation, archive assignment, report state, listing category or no guarantor as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), guarantee only from the rowed guarantor, never by display accident, a case never guaranteed by an unrowed guarantor"
			"guarantee_trigger":
				behaviour = "the guarantee trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as offered or guaranteed, a case never claimed beyond unrowed scope or coverage"
			"guarantee_scope":
				behaviour = "the guarantee scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), offered, guaranteed and conditional presentation only where rowed, void never presented as merely conditional"
			"guarantee_coverage":
				behaviour = "the guarantee coverage exactly as rowed and never a blended or unnamed coverage is printed interim citing reciprocity (round 90) and reward (round 89), coverage stated before a claim counts, expired never presented as never-guaranteed"
			"guarantee_duration":
				behaviour = "the guarantee duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), guarantee outcomes never invented contrary to rows, guaranteed kept strictly apart from offered, void strictly apart from no-guarantee"
			"claim_rule":
				behaviour = "the claim rule, what happens on claim, honouring, expiry and voiding, and when a case counts as expired rather than void, void rather than conditional, honoured rather than merely claimed, active rather than conditional, or guaranteed rather than merely offered are printed interim citing failure (round 47) and absence (round 43), whether the guaranteed case is restored, narrowed, compensated, replaced or left standing, and whether claimed and void cases are held, re-examined, prioritised, divided, merged, released or left unguaranteed, stated"
			"guarantee_display_rule":
				behaviour = "the guarantee display rule is printed interim citing signalling (round 77), whether unguaranteed, offered, guaranteed, conditional, active, claimed, honoured, expired, void and no-guarantee states are distinguishable, and whether guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration and claim rule are shown or hidden, stated, no-guarantee never collapsed into unguaranteed, expired never shown as no-guarantee"
			"guarantee_recording":
				behaviour = "guarantee recording is printed interim citing commitment (round 92), whether each offer, guarantee, condition, activation, claim, honouring, expiry and voiding event is recorded, where, and whether it survives save, load and transfer stated, no-guarantee never carrying a guaranteed subject, guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration or claim rule"
	return {"ok": true, "classic": false, "reachable": reachable, "guaranteed_subject": "guaranteed subject interim (report entry/announcement row/category listing/timestamp marker/archived total/no guaranteed subject as rowed), no guaranteed subject stated in words where that is the ruling, unguaranteed distinct from offered, guaranteed from conditional, void from no-guarantee", "guarantor": "guarantor interim (report owner/category designation/archive assignment/report state/listing category/no guarantor as rowed), no guarantor stated in words where that is the ruling, case never guaranteed by an unrowed guarantor", "guarantee_trigger": "guarantee trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never claimed beyond unrowed scope or coverage", "guarantee_scope": "guarantee scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, void distinct from conditional", "guarantee_coverage": "guarantee coverage interim exactly as rowed, no coverage stated in words where that is the ruling, never a blended or unnamed coverage, expired distinct from never-guaranteed", "guarantee_duration": "guarantee duration interim exactly as rowed, no duration stated in words where that is the ruling, guarantee outcomes never invented contrary to rows", "claim_rule": "claim rule interim, no claim stated in words where that is the ruling, expired/void/conditional/honoured/claimed/active/guaranteed/offered stated before counting", "guarantee_display_rule": "guarantee display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-guarantee never collapsed into unguaranteed, expired never shown as no-guarantee", "guarantee_recording": "guarantee recording interim, no record stated in words where that is the ruling, no-guarantee never carrying a guaranteed subject, guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration or claim rule", "persistence": "persistence across save, load and transfer interim, guaranteed subject, guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration, claim rule and guarantee display state preserved or recomputation point printed, unguaranteed/guaranteed/claim rowed transitions, a reload neither returning an expired guarantee as merely unguaranteed where none was rowed nor displaying honoured guarantee for a void case, a contradicted row reopens its Check", "unknown_guarantee": "unknown guarantee interim, unknown represented unknown, never shown as unguaranteed, offered, guaranteed, conditional, active, claimed, honoured, expired, void or no-guarantee, unrowed guarantee gets no invented guarantor, scope or coverage ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Guarantee assessment interim: honoured for void,
## expired returning unguaranteed, unrowed guarantor,
## beyond unrowed scope/coverage, invented outcome,
## no-guarantee collapsed flagged.
static func assess(honoured_guarantee_displayed_void_second_shares_guarantee: bool, expired_guarantee_returns_unguaranteed_after_reload_none_rowed: bool, guaranteed_unrowed_guarantor: bool, claimed_beyond_unrowed_scope_or_coverage: bool, guarantee_outcome_invented_contrary_to_rows: bool, no_guarantee_collapsed_unguaranteed: bool) -> Dictionary:
	var flags: Array = []
	if honoured_guarantee_displayed_void_second_shares_guarantee:
		flags.append("a report list displaying honoured guarantee for a case whose rowed guarantee was void while a second case silently shares that guarantee")
	if expired_guarantee_returns_unguaranteed_after_reload_none_rowed:
		flags.append("an expired report guarantee returning as merely unguaranteed after save and load where no unguaranteed state was rowed")
	if guaranteed_unrowed_guarantor:
		flags.append("a case guaranteed by an unrowed guarantor")
	if claimed_beyond_unrowed_scope_or_coverage:
		flags.append("a case claimed beyond unrowed scope or coverage")
	if guarantee_outcome_invented_contrary_to_rows:
		flags.append("a guarantee outcome invented contrary to rows")
	if no_guarantee_collapsed_unguaranteed:
		flags.append("no-guarantee collapsed into unguaranteed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
