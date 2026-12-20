class_name ReportCustodyForms
extends RefCounted
## Prompt 13.44 sole owner: report custody forms.
## Host Prompt 13.43 cited, restated none; cites identity
## 37/58, aggregation 46, precedence 35, failure 47,
## provenance 48, equivalence 49, selection 50, topology
## 51, authority 52, obligation 53, risk 54, cost 55,
## capacity 56, reversibility 57, representation 59,
## dependency 60, 70.56 custody template, registers
## 140.41/444.38 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown). Zero
## custody/holder/handover/seizure/seized/contested tokens
## in genuine announcements, interface and d_init text
## (grep verified; abandon hit is :337 AGREEMENT_ABANDONED
## announcement and reclaim hit is interface :237
## SETUP_RECLAIM embark keybind, neither a report custody
## rule). No report holder, custody kind, acquisition,
## transfer, loss, contested-claim, reclaim or recording
## rule is evidenced for reports, and no classic report
## custody behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-61-01-F19-13-44-custody,
## VERIFY-141-01-F18-13-44-custody, template 70.56.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-141-01-F18-13-44-custody"
const SPEC_VERIFY := "VERIFY-61-01-F19-13-44-custody"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "held_subject_evidenced": false, "holder_custodian_evidenced": false, "custody_kind_evidenced": false, "acquisition_mode_evidenced": false, "transfer_handover_trigger_evidenced": false, "loss_seizure_theft_evidenced": false, "contested_claim_resolution_evidenced": false, "reclaim_return_evidenced": false, "custody_recording_evidenced": false}
const SURFACES := ["new_report", "unread_report", "opened_report", "retained_report_list", "dismissed_report", "exported_report"]
const FORMS := ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover_trigger", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"new_report": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover_trigger", "loss_seizure_theft", "custody_recording"],
	"unread_report": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover_trigger", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"opened_report": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover_trigger", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"retained_report_list": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover_trigger", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"dismissed_report": ["held_subject", "holder_custodian", "custody_kind", "transfer_handover_trigger", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"exported_report": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover_trigger", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
}
const HAZARDS := {
	"event_held_by_two_lists": "repaired interim",
	"unread_vanishes_on_dismissal_of_another": "repaired interim",
	"cleared_report_reclaims_entry": "repaired interim",
	"transfer_drops_duplicates_reassigns": "repaired interim",
	"loss_seizure_no_or_excess_consequence": "repaired interim",
	"contest_unfavoured_or_never_resolved": "repaired interim",
	"reclaim_without_claim_or_refused_where_rowed": "repaired interim",
}
## One census row interim: surface x custody form,
## full 70.56 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"held_subject":
				behaviour = "the held subject, report, entry, subject creature or event, is printed interim citing identity (rounds 37/58) and aggregation (round 46), unheld and no-custody rows still printing distinct from abandoned or merely unrecorded, container and contents carrying separate rows where they diverge"
			"holder_custodian":
				behaviour = "the holder or custodian, event subject, reader, list or retaining session, and capacity at each stage are printed interim citing authority (round 52) and capacity (round 56), one event never reported as held by two lists contrary to rows, nor by none where rowed"
			"custody_kind":
				behaviour = "owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned kind is printed interim citing representation (round 59) and dependency (round 60), owned distinct from possessed, carried from stored, claimed from contested, seized from abandoned, unheld from no-custody, possessed or carried never presented as owned, claimed never as settled, contested never as resolved"
			"acquisition_mode":
				behaviour = "whether generating, opening or retaining a report acquires custody, the mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and the exact change moment are printed interim citing provenance (round 48) and obligation (round 53)"
			"transfer_handover_trigger":
				behaviour = "whether dismissing, exporting, saving or passing a report to another view moves custody, whether entries and read state move together, trigger, releaser, receiver, any neither or both interval, and where refusal or interruption leaves custody are printed interim citing precedence (round 35) and selection (round 50), transfer never dropping, duplicating or silently reassigning subject or contents, an unread report never vanishing on dismissal of another"
			"loss_seizure_theft":
				behaviour = "what follows when a report is cleared, its subject dies or leaves, or the retaining session ends without a successor is printed interim citing failure (round 47) and risk (round 54), abandonment, involuntary loss and seizure separated with consequences for subject, container and contents stated separately where they differ, loss, theft or seizure never with no or excess consequence, seized never presented as voluntary"
			"contested_claim_resolution":
				behaviour = "how duplicate reports claiming one event, or two views claiming one report, are resolved, detection, deciding ordering or eligibility, interim holding and the loser's recorded outcome are printed interim citing equivalence (round 49) and topology (round 51), a contest never resolved for an unfavoured claimant or never resolved"
			"reclaim_return":
				behaviour = "whether a dismissed report can be reclaimed, who may reclaim, on what surviving claim and conditions, whether a substitute may be returned and what refusal leaves unchanged are printed interim citing reversibility (round 57) and authority, a cleared report never reclaiming its entry contrary to rows, reclaim never with no rowed claim nor refused where rowed"
			"custody_recording":
				behaviour = "custody recording is printed interim citing provenance and persistence, subject, holder, kind, acquisition, pending transfer, contest and reclaim right shown or recorded in rowed form or stated unrecorded in words, whether each transition leaves a record, who may read it and whether it survives save, load, abandonment and reclaim stated, no-custody never carrying a holder, kind, acquisition, transfer, loss, contest or reclaim ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "held_subject": "held subject interim, no subject stated in words where that is the ruling, unheld/no-custody distinct from abandoned or merely unrecorded", "holder_custodian": "holder/custodian interim, no holder stated in words where that is the ruling", "custody_kind": "custody kind interim (owned/possessed/carried/worn/stored/claimed/held-in-trust/contested/abandoned), no kind stated in words where that is the ruling, owned distinct from possessed, carried from stored, claimed from contested, seized from abandoned, unheld from no-custody", "acquisition_mode": "acquisition mode interim, no acquisition stated in words where that is the ruling", "transfer_handover_trigger": "transfer/handover trigger interim, no transfer stated in words where that is the ruling", "loss_seizure_theft": "loss/seizure/theft interim, no loss stated in words where that is the ruling, seized never presented as voluntary", "contested_claim_resolution": "contested-claim resolution interim, no contest stated in words where that is the ruling, contested never presented as resolved", "reclaim_return": "reclaim/return interim, no reclaim stated in words where that is the ruling", "custody_recording": "custody recording interim, no record stated in words where that is the ruling, no-custody never carrying a holder, kind, acquisition, transfer, loss, contest or reclaim ruling", "persistence": "persistence across save, load, transform and transfer interim, subject, holder, kind, acquisition, transfer, loss, contest, reclaim and record preserved or recomputation point printed including re-judging on load, acquire, hold, transfer, lose, seize, contest and reclaim rowed change events with named actors and triggers, including transfer after contest and reclaim after seizure, holder death or removal rowed", "unknown_custody": "unknown and unmapped custody interim, unknown represented unknown, never shown as owned, settled or freely transferable, unrowed custody gets no invented holder, kind or reclaim ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Custody assessment interim: event held by two lists,
## unread vanishing on dismissal of another, cleared report
## reclaiming its entry, transfer dropping, duplicating or
## reassigning, loss or seizure with no or excess
## consequence, contest resolved unfavoured or never,
## reclaim without claim or refused where rowed flagged.
static func assess(event_held_by_two_lists: bool, unread_vanishes_on_dismissal_of_another: bool, cleared_report_reclaims_entry: bool, transfer_drops_duplicates_reassigns: bool, loss_seizure_no_or_excess_consequence: bool, contest_unfavoured_or_never_resolved: bool, reclaim_without_claim_or_refused_where_rowed: bool) -> Dictionary:
	var flags: Array = []
	if event_held_by_two_lists:
		flags.append("one event reported as held by two lists contrary to rows")
	if unread_vanishes_on_dismissal_of_another:
		flags.append("unread report vanishing on dismissal of another report")
	if cleared_report_reclaims_entry:
		flags.append("cleared report reclaiming its entry contrary to rows")
	if transfer_drops_duplicates_reassigns:
		flags.append("transfer dropping, duplicating or silently reassigning subject or contents")
	if loss_seizure_no_or_excess_consequence:
		flags.append("loss, theft or seizure with no or excess consequence")
	if contest_unfavoured_or_never_resolved:
		flags.append("contested claim resolved for an unfavoured claimant or never resolved")
	if reclaim_without_claim_or_refused_where_rowed:
		flags.append("reclaim with no rowed claim, or refused where rowed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
