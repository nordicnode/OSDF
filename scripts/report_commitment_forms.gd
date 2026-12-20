class_name ReportCommitmentForms
extends RefCounted
## Prompt 13.75 sole owner: report commitment forms.
## Host Prompt 13.74 cited, restated none; cites
## consent 91, reciprocity 90; authority 52,
## obligation 53; appeal 86, failure 47;
## absence 43, signalling 77, 70.87 commitment
## template, registers 140.72/444.69 by label;
## none restated. No live consumers rewired,
## no screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D, :325 PETITION_IGNORED
## A_D:D_D (a visitor petition announcement exists; it
## is not a report commitment rule); interface.txt
## :1099 D_REPORTS KEY:r, :1113 D_PETITIONS,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface
## only, exact count shown). Zero commit/pledge/
## breach/fulfil/fulfill/obligat/promise tokens in
## genuine announcements, interface and d_init text
## (grep verified, 0 hits in all three). No committed
## subject, committing party, commitment trigger,
## commitment scope, commitment duration, release
## rule, breach consequence, commitment display rule
## or commitment recording rule is evidenced for
## reports, and no classic report commitment
## behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-92-01-F19-13-75-commitment,
## VERIFY-172-01-F18-13-75-commitment, template 70.87.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-172-01-F18-13-75-commitment"
const SPEC_VERIFY := "VERIFY-92-01-F19-13-75-commitment"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "petition_ignored_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "committed_subject_evidenced": false, "committing_party_evidenced": false, "commitment_trigger_evidenced": false, "commitment_scope_evidenced": false, "commitment_duration_evidenced": false, "release_rule_evidenced": false, "breach_consequence_evidenced": false, "commitment_display_rule_evidenced": false, "commitment_recording_evidenced": false}
const SURFACES := ["report_lists", "announcement_entries", "combat_and_hunting_report_rows", "report_filter_entries", "unread_and_cleared_report_rows"]
const FORMS := ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_lists": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"],
	"announcement_entries": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "commitment_display_rule", "commitment_recording"],
	"combat_and_hunting_report_rows": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "breach_consequence", "commitment_display_rule", "commitment_recording"],
	"report_filter_entries": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"],
	"unread_and_cleared_report_rows": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule"],
}
const HAZARDS := {
	"fulfilled_commitment_displayed_breached_second_shares_commitment": "repaired interim",
	"released_commitment_returns_uncommitted_after_reload_none_rowed": "repaired interim",
	"committed_unrowed_party": "repaired interim",
	"accepted_beyond_unrowed_scope": "repaired interim",
	"commitment_outcome_invented_contrary_to_rows": "repaired interim",
	"no_commitment_collapsed_uncommitted": "repaired interim",
}
## One census row interim: surface x commitment form,
## full 70.87 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"committed_subject":
				behaviour = "the committed subject, a report list entry, an announcement entry, a combat or hunting report row, a filter entry, an unread or cleared report row or no committed subject at all exactly as rowed and never assumed, is printed interim citing consent (round 91) and reciprocity (round 90), uncommitted distinct from offered, offered from committed, committed from conditional, conditional from active, active from fulfilled, fulfilled from expired, expired from released, released from breached, breached from no-commitment, committed from uncommitted, absence of a committed subject, a committing party, a commitment trigger, a commitment scope, a commitment duration, a release rule, a breach consequence or a commitment display rule stated in words never left blank, a surface with no commitment at all printing its no-commitment row explicitly, a report list never displaying fulfilled commitment for a case whose rowed commitment was breached while a second case silently shares that commitment"
			"committing_party":
				behaviour = "the committing party, the committing report designation, announcement state, filter category, read state or no committing party as rowed and never assumed, is printed interim citing authority (round 52) and obligation (round 53), commitment only from the rowed party, never by display accident, a case never committed by an unrowed party"
			"commitment_trigger":
				behaviour = "the commitment trigger exactly as rowed and never a blended or unnamed trigger is printed interim citing appeal (round 86) and authority (round 52), trigger stated before a case counts as offered or committed, a case never accepted beyond unrowed scope"
			"commitment_scope":
				behaviour = "the commitment scope exactly as rowed and never a blended or unnamed scope is printed interim citing obligation (round 53) and consent (round 91), offered, committed and conditional presentation only where rowed, breached never presented as merely conditional"
			"commitment_duration":
				behaviour = "the commitment duration exactly as rowed is printed interim citing obligation (round 53) and failure (round 47), commitment outcomes never invented contrary to rows, committed kept strictly apart from offered, breached strictly apart from no-commitment"
			"release_rule":
				behaviour = "the release rule, what happens on fulfilment, expiry and release, and when a case counts as expired rather than released, breached rather than conditional, fulfilled rather than merely active, or committed rather than merely offered are printed interim citing failure (round 47) and absence (round 43), whether the committed case is restored, narrowed, released or left standing stated"
			"breach_consequence":
				behaviour = "the breach consequence exactly as rowed is printed interim citing failure (round 47) and absence (round 43), breach only on the rowed consequence, whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted stated"
			"commitment_display_rule":
				behaviour = "the commitment display rule is printed interim citing signalling (round 77), whether uncommitted, offered, committed, conditional, active, fulfilled, expired, released, breached and no-commitment states are distinguishable, and whether committing party, commitment trigger, commitment scope, commitment duration, release rule and breach consequence are shown or hidden, stated, no-commitment never collapsed into uncommitted, released never shown as no-commitment"
			"commitment_recording":
				behaviour = "commitment recording is printed interim citing consent (round 91), whether each offer, commitment, condition, activation, fulfilment, expiry, release and breach event is recorded, where, and whether it survives save, load and transfer stated, no-commitment never carrying a committed subject, committing party, commitment trigger, commitment scope, commitment duration, release rule or breach consequence"
	return {"ok": true, "classic": false, "reachable": reachable, "committed_subject": "committed subject interim (report list entry/announcement entry/combat or hunting report row/filter entry/unread or cleared report row/no committed subject as rowed), no committed subject stated in words where that is the ruling, uncommitted distinct from offered, committed from conditional, breached from no-commitment", "committing_party": "committing party interim (report designation/announcement state/filter category/read state/no committing party as rowed), no committing party stated in words where that is the ruling, case never committed by an unrowed party", "commitment_trigger": "commitment trigger interim exactly as rowed, no trigger stated in words where that is the ruling, case never accepted beyond unrowed scope", "commitment_scope": "commitment scope interim exactly as rowed, no scope stated in words where that is the ruling, never a blended or unnamed scope, breached distinct from conditional", "commitment_duration": "commitment duration interim exactly as rowed, no duration stated in words where that is the ruling, commitment outcomes never invented contrary to rows", "release_rule": "release rule interim, no release stated in words where that is the ruling, expired/released/breached/conditional/fulfilled/active/committed/offered stated before counting", "breach_consequence": "breach consequence interim exactly as rowed, no consequence stated in words where that is the ruling, breach only on the rowed consequence", "commitment_display_rule": "commitment display rule interim, all ten variants distinguishable as rowed, shown or hidden stated, no-commitment never collapsed into uncommitted, released never shown as no-commitment", "commitment_recording": "commitment recording interim, no record stated in words where that is the ruling, no-commitment never carrying a committed subject, committing party, commitment trigger, commitment scope, commitment duration, release rule or breach consequence", "persistence": "persistence across save, load and transfer interim, committed subject, committing party, commitment trigger, commitment scope, commitment duration, release rule, breach consequence and commitment display state preserved or recomputation point printed, uncommitted/committed/breach rowed transitions, a reload neither returning a released commitment as merely uncommitted where none was rowed nor displaying fulfilled commitment for a breached case, a contradicted row reopens its Check", "unknown_commitment": "unknown commitment interim, unknown represented unknown, never shown as uncommitted, offered, committed, conditional, active, fulfilled, expired, released, breached or no-commitment, unrowed commitment gets no invented party, scope or duration ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Commitment assessment interim: fulfilled for
## breached, released returning uncommitted, unrowed
## party, beyond unrowed scope, invented outcome,
## no-commitment collapsed flagged.
static func assess(fulfilled_commitment_displayed_breached_second_shares_commitment: bool, released_commitment_returns_uncommitted_after_reload_none_rowed: bool, committed_unrowed_party: bool, accepted_beyond_unrowed_scope: bool, commitment_outcome_invented_contrary_to_rows: bool, no_commitment_collapsed_uncommitted: bool) -> Dictionary:
	var flags: Array = []
	if fulfilled_commitment_displayed_breached_second_shares_commitment:
		flags.append("a report list displaying fulfilled commitment for a case whose rowed commitment was breached while a second case silently shares that commitment")
	if released_commitment_returns_uncommitted_after_reload_none_rowed:
		flags.append("a released report commitment returning as merely uncommitted after save and load where no uncommitted state was rowed")
	if committed_unrowed_party:
		flags.append("a case committed by an unrowed party")
	if accepted_beyond_unrowed_scope:
		flags.append("a case accepted beyond unrowed scope")
	if commitment_outcome_invented_contrary_to_rows:
		flags.append("a commitment outcome invented contrary to rows")
	if no_commitment_collapsed_uncommitted:
		flags.append("no-commitment collapsed into uncommitted")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
