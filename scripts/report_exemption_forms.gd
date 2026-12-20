class_name ReportExemptionForms
extends RefCounted
## Prompt 13.70 sole owner: report exemption forms.
## Host Prompt 13.69 cited, restated none; cites
## appeal 86, authority 52; obligation 53,
## identity 58; failure 47, absence 43;
## signalling 77, 70.82 exemption template,
## registers 140.67/444.64 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report exemption rule); interface.txt :1099
## D_REPORTS KEY:r, :1113 D_PETITIONS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17
## flat listed rows, duplicates uncollapsed, Enter:
## View report; capture 16 announcement repeat-collapse
## x395/x20 (announcements surface only, exact count
## shown). Zero exempt/waiver/eligib/grantor/revok
## tokens in genuine announcements, interface and
## d_init text (grep verified, 0 hits in all three).
## No exempted subject, exemption grantor, exemption
## kind, eligibility condition, exemption scope,
## duration or expiry rule, revocation trigger,
## exemption display rule or exemption recording rule
## is evidenced for reports, and no classic report
## exemption behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-87-01-F19-13-70-exemption,
## VERIFY-167-01-F18-13-70-exemption, template 70.82.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-167-01-F18-13-70-exemption"
const SPEC_VERIFY := "VERIFY-87-01-F19-13-70-exemption"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "exempted_subject_evidenced": false, "exemption_grantor_evidenced": false, "exemption_kind_evidenced": false, "eligibility_condition_evidenced": false, "exemption_scope_evidenced": false, "duration_or_expiry_rule_evidenced": false, "revocation_trigger_evidenced": false, "exemption_display_rule_evidenced": false, "exemption_recording_evidenced": false}
const SURFACES := ["announcement_entries", "report_categories", "combat_reports", "job_cancellation_reports", "report_filter_states"]
const FORMS := ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_entries": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"],
	"report_categories": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"],
	"combat_reports": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "exemption_display_rule", "exemption_recording"],
	"job_cancellation_reports": ["exempted_subject", "exemption_grantor", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"],
	"report_filter_states": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule"],
}
const HAZARDS := {
	"live_exemption_displayed_revoked_second_shares_grant": "repaired interim",
	"denied_returns_no_exemption_after_reload_none_rowed": "repaired interim",
	"exempted_unrowed_grantor": "repaired interim",
	"accepted_beyond_unrowed_eligibility": "repaired interim",
	"scope_outcome_invented_contrary_to_rows": "repaired interim",
	"no_exemption_collapsed_unexempted": "repaired interim",
}
## One census row interim: surface x exemption form,
## full 70.82 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"exempted_subject":
				behaviour = "the exempted subject, an announcement entry, a report category, a combat report, a cancellation report, a filter state or no exempted subject at all exactly as rowed and never assumed, is printed interim citing appeal (round 86) and authority (round 52), unexempted distinct from applying, applying from exempt, exempt from partially-exempt, partially-exempt from expired, expired from revoked, revoked from denied, denied from lapsed, lapsed from no-exemption, exempt from unexempted, absence of an exempted subject, an exemption grantor, an exemption kind, an eligibility condition, an exemption scope, a duration or expiry rule, a revocation trigger or an exemption display rule stated in words never left blank, a surface with no exemption at all printing its no-exemption row explicitly, a report list never displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant"
			"exemption_grantor":
				behaviour = "the exemption grantor, a prior report category, an announcement type, a filter designation, a report state or no grantor as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), exemption only from the rowed grantor, never by display accident, a case never exempted by an unrowed grantor"
			"exemption_kind":
				behaviour = "the exemption kind exactly as rowed and never a blended or unnamed kind is printed interim citing appeal (round 86) and identity (round 58), exempt and partially-exempt presentation only where rowed, revoked never presented as merely expired"
			"eligibility_condition":
				behaviour = "the eligibility condition exactly as rowed and never a blended or unnamed condition is printed interim citing obligation (round 53) and failure (round 47), eligibility stated before a case counts as applying or exempt, a case never accepted beyond unrowed eligibility"
			"exemption_scope":
				behaviour = "the exemption scope, exactly which part is exempt and which part remains bound, is printed interim citing authority (round 52) and identity (round 58), a partial waiver never read as a full one, scope outcomes never invented contrary to rows, exempt kept strictly apart from applying, revoked strictly apart from no-exemption"
			"duration_or_expiry_rule":
				behaviour = "the duration or expiry rule, what happens on expiry, and when a case counts as expired rather than revoked, lapsed rather than denied, or partially-exempt rather than merely applying are printed interim citing obligation (round 53) and absence (round 43), whether the exempted case is restored, narrowed, left exempt or returned to unexempted stated"
			"revocation_trigger":
				behaviour = "the revocation trigger exactly as rowed is printed interim citing failure (round 47) and absence (round 43), revocation only on the rowed trigger, whether denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted stated"
			"exemption_display_rule":
				behaviour = "the exemption display rule is printed interim citing signalling (round 77), whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden, stated, no-exemption never collapsed into unexempted"
			"exemption_recording":
				behaviour = "exemption recording is printed interim citing appeal (round 86), whether each application, grant, partial grant, expiry, revocation, denial and lapse event is recorded, where, and whether it survives save, load and transfer stated, no-exemption never carrying an exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule or revocation trigger"
	return {"ok": true, "classic": false, "reachable": reachable, "exempted_subject": "exempted subject interim (announcement entry/report category/combat report/cancellation report/filter state/no exempted subject as rowed), no exempted subject stated in words where that is the ruling, unexempted distinct from applying, exempt from partially-exempt, expired from revoked, denied from no-exemption", "exemption_grantor": "exemption grantor interim (prior report category/announcement type/filter designation/report state/no grantor as rowed), no grantor stated in words where that is the ruling, case never exempted by an unrowed grantor", "exemption_kind": "exemption kind interim exactly as rowed, no kind stated in words where that is the ruling, never a blended or unnamed kind, revoked distinct from expired", "eligibility_condition": "eligibility condition interim exactly as rowed, no condition stated in words where that is the ruling, case never accepted beyond unrowed eligibility", "exemption_scope": "exemption scope interim, no scope stated in words where that is the ruling, partial waiver never read as full, scope outcomes never invented contrary to rows", "duration_or_expiry_rule": "duration or expiry rule interim, no rule stated in words where that is the ruling, expired/revoked/lapsed/denied stated before counting", "revocation_trigger": "revocation trigger interim exactly as rowed, no trigger stated in words where that is the ruling, revocation only on the rowed trigger", "exemption_display_rule": "exemption display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-exemption never collapsed into unexempted", "exemption_recording": "exemption recording interim, no record stated in words where that is the ruling, no-exemption never carrying an exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule or revocation trigger", "persistence": "persistence across save, load and transfer interim, exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger and exemption display state preserved or recomputation point printed, unexempted/exempted/revocation rowed transitions, a reload neither returning a denied exemption as merely no-exemption where none was rowed nor displaying a live exemption for a revoked case, a contradicted row reopens its Check", "unknown_exemption": "unknown exemption interim, unknown represented unknown, never shown as unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed or no-exemption, unrowed exemption gets no invented grantor, eligibility or scope ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Exemption assessment interim: live for revoked,
## denied returning no-exemption, unrowed grantor,
## beyond unrowed eligibility, invented scope outcome,
## no-exemption collapsed flagged.
static func assess(live_exemption_displayed_revoked_second_shares_grant: bool, denied_returns_no_exemption_after_reload_none_rowed: bool, exempted_unrowed_grantor: bool, accepted_beyond_unrowed_eligibility: bool, scope_outcome_invented_contrary_to_rows: bool, no_exemption_collapsed_unexempted: bool) -> Dictionary:
	var flags: Array = []
	if live_exemption_displayed_revoked_second_shares_grant:
		flags.append("a report list displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant")
	if denied_returns_no_exemption_after_reload_none_rowed:
		flags.append("a denied report exemption returning as merely no-exemption after save and load where no no-exemption state was rowed")
	if exempted_unrowed_grantor:
		flags.append("a case exempted by an unrowed grantor")
	if accepted_beyond_unrowed_eligibility:
		flags.append("a case accepted beyond unrowed eligibility")
	if scope_outcome_invented_contrary_to_rows:
		flags.append("a scope outcome invented contrary to rows")
	if no_exemption_collapsed_unexempted:
		flags.append("no-exemption collapsed into unexempted")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
