class_name ReportSignallingForms
extends RefCounted
## Prompt 13.60 sole owner: report signalling forms.
## Host Prompt 13.59 cited, restated none; cites
## scope 76, representation 59 (applicability,
## encoding), information 40, correspondence 62
## (knowledge, mapping), feedback 65,
## synchronisation 68 (acknowledgement loop,
## timing), failure 47, absence 43 (lost/no-signal
## handling), classification 75 (signal typing),
## provenance 48 (recording), 70.72 signalling
## template, registers 140.57/444.54 by label;
## none restated. No live consumers rewired, no
## screen changed.
## Genuine evidence first: announcements.txt header :6
## UCR unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none,
## header BOX/P/R flags pause and recenter the game,
## :117 CANCEL_JOB A_D:D_D; interface.txt :1099
## D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture
## 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown).
## Zero signal/sender/receiver/acknowledg/distort/
## misread/encoding tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits
## in all three; the only channel token is
## interface :2341 DESIGNATE_CHANNEL, a digging
## designation bind, not a signalling channel).
## No signalled subject, sender, channel/medium,
## signal encoding, intended receiver, reception
## rule, distortion/loss handling, acknowledgement
## rule, signal display rule or signal recording
## rule is evidenced for reports, and no classic
## report signalling behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-77-01-F19-13-60-signalling,
## VERIFY-157-01-F18-13-60-signalling, template 70.72.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-157-01-F18-13-60-signalling"
const SPEC_VERIFY := "VERIFY-77-01-F19-13-60-signalling"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "signalled_subject_evidenced": false, "sender_evidenced": false, "channel_medium_evidenced": false, "signal_encoding_evidenced": false, "intended_receiver_evidenced": false, "reception_rule_evidenced": false, "distortion_loss_handling_evidenced": false, "acknowledgement_rule_evidenced": false, "signal_display_rule_evidenced": false, "signal_recording_evidenced": false}
const SURFACES := ["announcement_reports", "combat_and_sparring_reports", "report_list_and_detail_views", "unread_and_read_report_states", "report_dismissal"]
const FORMS := ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_reports": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
	"combat_and_sparring_reports": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
	"report_list_and_detail_views": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
	"unread_and_read_report_states": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
	"report_dismissal": ["signalled_subject", "sender", "channel_medium", "intended_receiver", "reception_rule", "distortion_loss_handling", "signal_display_rule", "signal_recording"],
}
const HAZARDS := {
	"acknowledgement_displayed_signal_lost_second_category_shares": "repaired interim",
	"delayed_signal_resurfaces_after_dismissal_received_unread_after_reload": "repaired interim",
	"signal_sent_unrowed_channel": "repaired interim",
	"signal_received_unrowed_receiver": "repaired interim",
	"acknowledgement_invented_contrary_to_rows": "repaired interim",
	"no_signal_collapsed_unsignalled": "repaired interim",
}
## One census row interim: surface x signalling form,
## full 70.72 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"signalled_subject":
				behaviour = "the signalled subject, an announcement, a combat report entry, an unread marker, a dismissal, a report category change or no signalled subject at all exactly as rowed and never assumed, is printed interim citing scope (round 76) and classification (round 75), unsignalled distinct from sent, sent from received, received from misread, misread from lost, lost from delayed, delayed from acknowledged, acknowledged from ambiguous, ambiguous from no-signal, delayed from unsignalled, absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule stated in words never left blank, a surface with no signal at all printing its no-signal row explicitly, a report list never displaying an acknowledgement for a report whose rowed signal was lost while a second category silently shares that report"
			"sender":
				behaviour = "the sender, an announcing system, a combat reporter, a report list, a dismissal control or no sender as rowed and never assumed, is printed interim citing information (round 40) and correspondence (round 62), no signal sent by an unrowed sender"
			"channel_medium":
				behaviour = "the channel/medium exactly as rowed and never a blended or unnamed channel is printed interim citing representation (round 59), sending only on the rowed signalling rule, never by display accident or an unrowed channel, a signal never sent over an unrowed channel"
			"signal_encoding":
				behaviour = "the signal encoding exactly as rowed is printed interim citing representation (round 59), misread kept strictly apart from acknowledged and ambiguous strictly apart from misread, a misread signal never presented as acknowledged"
			"intended_receiver":
				behaviour = "the intended receiver exactly as rowed and never assumed is printed interim citing information (round 40) and correspondence (round 62), reception only where rowed, a signal never received by an unrowed receiver"
			"reception_rule":
				behaviour = "the reception rule deciding each signal before it counts as sent, received, misread, lost, delayed or acknowledged is printed interim citing feedback (round 65) and synchronisation (round 68), reception at its rowed timing and with its rowed distortion/loss outcome, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden stated"
			"distortion_loss_handling":
				behaviour = "the distortion/loss handling, what is kept, what is discarded and the point past which a further signal counts as delayed rather than merely unsignalled are printed interim citing failure (round 47) and absence (round 43), with no invented classic trigger, lost never presented as received, a delayed report signal never resurfacing after its rowed dismissal and being received as unread after save and load"
			"acknowledgement_rule":
				behaviour = "the acknowledgement rule, whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged, is printed interim citing feedback (round 65) and synchronisation (round 68), acknowledged kept strictly apart from received, acknowledgement never invented contrary to rows"
			"signal_display_rule":
				behaviour = "the signal display rule is printed interim citing classification (round 75), whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable stated, no-signal never collapsed into unsignalled"
			"signal_recording":
				behaviour = "signal recording is printed interim citing provenance (round 48), whether each send, receive, lose and acknowledge event is recorded, where, and whether it survives save, load and destruction stated, no-signal never carrying a signalled subject, sender, channel/medium, intended receiver, reception rule or acknowledgement rule"
	return {"ok": true, "classic": false, "reachable": reachable, "signalled_subject": "signalled subject interim (announcement/combat report entry/unread marker/dismissal/report category change/no signalled subject as rowed), no signalled subject stated in words where that is the ruling, unsignalled distinct from sent, ambiguous from no-signal, delayed from unsignalled", "sender": "sender interim (announcing system/combat reporter/report list/dismissal control/no sender as rowed), no sender stated in words where that is the ruling, signal never sent by an unrowed sender", "channel_medium": "channel/medium interim exactly as rowed, no channel stated in words where that is the ruling, never a blended or unnamed channel, signal never sent over an unrowed channel", "signal_encoding": "signal encoding interim exactly as rowed, no encoding stated in words where that is the ruling, misread distinct from acknowledged", "intended_receiver": "intended receiver interim exactly as rowed, no receiver stated in words where that is the ruling, signal never received by an unrowed receiver", "reception_rule": "reception rule interim, no reception rule stated in words where that is the ruling, shown or hidden stated, reception only where rowed at its rowed timing", "distortion_loss_handling": "distortion/loss handling interim, what is kept and discarded and the delayed point stated, lost distinct from received, delayed distinct from unsignalled", "acknowledgement_rule": "acknowledgement rule interim, acknowledgements sent/returned/prioritised/merged/released/left unacknowledged as rowed, acknowledged distinct from received, never invented contrary to rows", "signal_display_rule": "signal display rule interim, all nine variants distinguishable as rowed, no-signal never collapsed into unsignalled", "signal_recording": "signal recording interim, no record stated in words where that is the ruling, no-signal never carrying a signalled subject, sender, channel/medium, intended receiver, reception rule or acknowledgement rule", "persistence": "persistence across save, load, transform and transfer interim, signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling, acknowledgement rule and signal display state preserved or recomputation point printed, send/receive/lose/acknowledge rowed transitions, a reload neither resurfacing a delayed signal after its rowed dismissal as unread nor displaying an acknowledgement for a lost signal, a contradicted row reopens its Check", "unknown_signal": "unknown signal interim, unknown represented unknown, never shown as unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous or no-signal, unrowed signal gets no invented sender, channel or acknowledgement ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Signalling assessment interim: acknowledgement for
## lost signal, delayed resurfacing after dismissal,
## unrowed channel, unrowed receiver, invented
## acknowledgement, no-signal collapsed flagged.
static func assess(acknowledgement_displayed_signal_lost_second_category_shares: bool, delayed_signal_resurfaces_after_dismissal_received_unread_after_reload: bool, signal_sent_unrowed_channel: bool, signal_received_unrowed_receiver: bool, acknowledgement_invented_contrary_to_rows: bool, no_signal_collapsed_unsignalled: bool) -> Dictionary:
	var flags: Array = []
	if acknowledgement_displayed_signal_lost_second_category_shares:
		flags.append("a report list displaying an acknowledgement for a report whose rowed signal was lost while a second category silently shares that report")
	if delayed_signal_resurfaces_after_dismissal_received_unread_after_reload:
		flags.append("a delayed report signal resurfacing after its rowed dismissal and being received as unread after save and load")
	if signal_sent_unrowed_channel:
		flags.append("a signal sent over an unrowed channel")
	if signal_received_unrowed_receiver:
		flags.append("a signal received by an unrowed receiver")
	if acknowledgement_invented_contrary_to_rows:
		flags.append("acknowledgement invented contrary to rows")
	if no_signal_collapsed_unsignalled:
		flags.append("no-signal collapsed into unsignalled")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
