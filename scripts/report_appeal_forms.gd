class_name ReportAppealForms
extends RefCounted
## Prompt 13.69 sole owner: report appeal forms.
## Host Prompt 13.68 cited, restated none; cites
## inheritance 85, attestation 84; authority 52,
## obligation 53; identity 58, failure 47; absence 43,
## signalling 77, 70.81 appeal template,
## registers 140.66/444.63 by label; none restated.
## No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report appeal rule); interface.txt :1099
## D_REPORTS KEY:r, :1113 D_PETITIONS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17
## flat listed rows, duplicates uncollapsed, Enter:
## View report; capture 16 announcement repeat-collapse
## x395/x20 (announcements surface only, exact count
## shown). Zero appeal/appellant/reviewer/overturn/
## remand/upheld tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits in
## all three); the only petition tokens are
## PETITION_IGNORED and D_PETITIONS above, none a
## report appeal rule. No appealed subject, appellant,
## reviewer, appeal kind, appeal grounds, review
## method, stay or suspension rule, appeal outcome,
## appeal display rule or appeal recording rule is
## evidenced for reports, and no classic report appeal
## behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-86-01-F19-13-69-appeal,
## VERIFY-166-01-F18-13-69-appeal, template 70.81.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-166-01-F18-13-69-appeal"
const SPEC_VERIFY := "VERIFY-86-01-F19-13-69-appeal"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "appealed_subject_evidenced": false, "appellant_evidenced": false, "reviewer_evidenced": false, "appeal_kind_evidenced": false, "appeal_grounds_evidenced": false, "review_method_evidenced": false, "stay_or_suspension_rule_evidenced": false, "appeal_outcome_evidenced": false, "appeal_display_rule_evidenced": false, "appeal_recording_evidenced": false}
const SURFACES := ["announcement_and_report_lists", "combat_and_conversation_reports", "report_detail_entries", "report_filter_and_search_results", "report_archive_entries"]
const FORMS := ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_lists": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
	"combat_and_conversation_reports": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
	"report_detail_entries": ["appealed_subject", "appellant", "reviewer", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
	"report_filter_and_search_results": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_outcome", "appeal_display_rule", "appeal_recording"],
	"report_archive_entries": ["appealed_subject", "appellant", "reviewer", "appeal_kind", "appeal_grounds", "review_method", "stay_or_suspension_rule", "appeal_display_rule", "appeal_recording"],
}
const HAZARDS := {
	"overturned_displayed_withdrawn_second_shares_review": "repaired interim",
	"withdrawn_returns_no_appeal_after_reload_no_no_appeal_rowed": "repaired interim",
	"appealed_unrowed_appellant": "repaired interim",
	"accepted_beyond_unrowed_grounds": "repaired interim",
	"stay_outcome_invented_contrary_to_rows": "repaired interim",
	"no_appeal_collapsed_unappealed": "repaired interim",
}
## One census row interim: surface x appeal form,
## full 70.81 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"appealed_subject":
				behaviour = "the appealed subject, a report entry, an announcement record, a detail entry, a filter result, an archive entry or no appealed subject at all exactly as rowed and never assumed, is printed interim citing inheritance (round 85) and attestation (round 84), unappealed distinct from appealing, appealing from under-review, under-review from upheld, upheld from overturned, overturned from remanded, remanded from withdrawn, withdrawn from lapsed, lapsed from no-appeal, under-review from unappealed, absence of an appealed subject, an appellant, a reviewer, an appeal kind, appeal grounds, a review method, a stay or suspension rule, an appeal outcome or an appeal display rule stated in words never left blank, a surface with no appeal at all printing its no-appeal row explicitly, a report list never displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review"
			"appellant":
				behaviour = "the appellant, the reporting entry, a report category, an announcement party, a filter request, an archive record or no appellant as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), appeal only from the rowed appellant, never by display accident, a case never appealed by an unrowed appellant"
			"reviewer":
				behaviour = "the reviewer, a reviewing report category, an announcement list, a detail surface, a filter entry, an archive record or no reviewer as rowed and never assumed, is printed interim citing authority (round 52) and identity (round 58), review only by the rowed reviewer, never by an unrowed reviewer"
			"appeal_kind":
				behaviour = "the appeal kind exactly as rowed and never a blended or unnamed kind is printed interim citing attestation (round 84) and identity (round 58), appealing and overturned presentation only where rowed, overturned never presented as merely under-review"
			"appeal_grounds":
				behaviour = "the appeal grounds exactly as rowed and never blended or unnamed grounds are printed interim citing obligation (round 53) and failure (round 47), grounds stated before a case counts as appealing, a case never accepted beyond unrowed grounds"
			"review_method":
				behaviour = "the review method, how a case is heard and decided, and when a case counts as under-review rather than merely appealing are printed interim citing attestation (round 84) and failure (round 47), whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed stated, overturned kept strictly apart from under-review, withdrawn strictly apart from no-appeal"
			"stay_or_suspension_rule":
				behaviour = "the stay or suspension rule, what stay is kept, lifted or withdrawn, and when a case counts as withdrawn rather than appealing, lapsed rather than withdrawn, or remanded rather than merely under-review are printed interim citing obligation (round 53) and absence (round 43), stay outcomes never invented contrary to rows"
			"appeal_outcome":
				behaviour = "the appeal outcome exactly as rowed and never a blended or unnamed outcome is printed interim citing inheritance (round 85) and signalling (round 77), upheld distinct from overturned, remanded from withdrawn, withdrawn never presented as never-appealed"
			"appeal_display_rule":
				behaviour = "the appeal display rule is printed interim citing signalling (round 77), whether unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal states are distinguishable, and whether appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome are shown or hidden, stated, no-appeal never collapsed into unappealed"
			"appeal_recording":
				behaviour = "appeal recording is printed interim citing attestation (round 84), whether each appeal, review, stay, upholding, overturning, remand, withdrawal and lapse event is recorded, where, and whether it survives save, load and destruction stated, no-appeal never carrying an appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule or appeal outcome"
	return {"ok": true, "classic": false, "reachable": reachable, "appealed_subject": "appealed subject interim (report entry/announcement record/detail entry/filter result/archive entry/no appealed subject as rowed), no appealed subject stated in words where that is the ruling, unappealed distinct from appealing, under-review from upheld, overturned from remanded, withdrawn from no-appeal", "appellant": "appellant interim (reporting entry/report category/announcement party/filter request/archive record/no appellant as rowed), no appellant stated in words where that is the ruling, case never appealed by an unrowed appellant", "reviewer": "reviewer interim (reviewing report category/announcement list/detail surface/filter entry/archive record/no reviewer as rowed), no reviewer stated in words where that is the ruling, review only by the rowed reviewer", "appeal_kind": "appeal kind interim exactly as rowed, no kind stated in words where that is the ruling, never a blended or unnamed kind, overturned distinct from under-review", "appeal_grounds": "appeal grounds interim exactly as rowed, no grounds stated in words where that is the ruling, case never accepted beyond unrowed grounds", "review_method": "review method interim, no method stated in words where that is the ruling, appealed cases held/stayed/re-heard/prioritised/merged/released/left unappealed as rowed", "stay_or_suspension_rule": "stay or suspension rule interim, no rule stated in words where that is the ruling, stay outcomes never invented contrary to rows, withdrawn/lapsed/remanded stated before counting", "appeal_outcome": "appeal outcome interim exactly as rowed, no outcome stated in words where that is the ruling, upheld distinct from overturned, withdrawn never presented as never-appealed", "appeal_display_rule": "appeal display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-appeal never collapsed into unappealed", "appeal_recording": "appeal recording interim, no record stated in words where that is the ruling, no-appeal never carrying an appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule or appeal outcome", "persistence": "persistence across save, load, transform and transfer interim, appealed subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome and appeal display state preserved or recomputation point printed, unappealed/appealed/withdrawal rowed transitions, a reload neither returning a withdrawn appeal as merely no-appeal where no no-appeal was rowed nor displaying overturned for a withdrawn case, a contradicted row reopens its Check", "unknown_appeal": "unknown appeal interim, unknown represented unknown, never shown as unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed or no-appeal, unrowed appeal gets no invented appellant, grounds or stay ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Appeal assessment interim: overturned for withdrawn,
## withdrawn returning no-appeal, unrowed appellant,
## beyond unrowed grounds, invented stay outcome,
## no-appeal collapsed flagged.
static func assess(overturned_displayed_withdrawn_second_shares_review: bool, withdrawn_returns_no_appeal_after_reload_no_no_appeal_rowed: bool, appealed_unrowed_appellant: bool, accepted_beyond_unrowed_grounds: bool, stay_outcome_invented_contrary_to_rows: bool, no_appeal_collapsed_unappealed: bool) -> Dictionary:
	var flags: Array = []
	if overturned_displayed_withdrawn_second_shares_review:
		flags.append("a report list displaying an overturned outcome for a case whose rowed appeal was withdrawn while a second case silently shares that review")
	if withdrawn_returns_no_appeal_after_reload_no_no_appeal_rowed:
		flags.append("a withdrawn report appeal returning as merely no-appeal after save and load where no no-appeal state was rowed")
	if appealed_unrowed_appellant:
		flags.append("a case appealed by an unrowed appellant")
	if accepted_beyond_unrowed_grounds:
		flags.append("a case accepted beyond unrowed grounds")
	if stay_outcome_invented_contrary_to_rows:
		flags.append("a stay outcome invented contrary to rows")
	if no_appeal_collapsed_unappealed:
		flags.append("no-appeal collapsed into unappealed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
