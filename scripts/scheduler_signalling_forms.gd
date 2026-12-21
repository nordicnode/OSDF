class_name SchedulerSignallingForms
extends RefCounted
## Prompt 14.83 sole owner: interim
## scheduler signalling forms,
## signalled subject and sender,
## channel, encoding, receiver,
## reception, distortion/loss,
## acknowledgement and display.
## Cites host 14.82, neighbours
## 14.46/14.47, template 70.72,
## registers 140.57/444.54 by
## label; none restated. No live
## consumers rewired, no screen
## changed, so no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_STOCKPILES, D_HAULING,
## BUILDJOB_NOW and
## MANAGER_NEW_ORDER, so job,
## hauling and order surfaces are
## evidenced in outline;
## announcements pin CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D.
## Research R1 pins the job auction
## checked every 100 ticks staggered
## with heap cap 2000 and highest
## value winning, designation
## priority 1-7 strict; R11 pins
## manager quantity 0 perpetual
## with no 30-job cap.
## Zero signalling, signalling-
## channel, acknowledgement or
## distortion vocabulary in genuine
## interface, d_init, init and
## announcements text (grep
## verified 2026-12-20).
## No classic scheduler signalled
## subject, sender, channel,
## encoding, receiver, reception
## rule, distortion/loss handling,
## acknowledgement rule, display
## rule or recording evidenced,
## and no invented classic
## behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-256-01-F18-14-83-signalling,
## spec VERIFY-77-01-F20-14-83-signalling,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-256-01-F18-14-83-signalling"
const SPEC_VERIFY := "VERIFY-77-01-F20-14-83-signalling"
const GENUINE := {"joblist_bind_evidenced": true, "stockpiles_bind_evidenced": true, "hauling_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "manager_binds_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "signalled_subject_evidenced": false, "sender_evidenced": false, "channel_medium_evidenced": false, "signal_encoding_evidenced": false, "intended_receiver_evidenced": false, "reception_rule_evidenced": false, "distortion_loss_handling_evidenced": false, "acknowledgement_rule_evidenced": false, "display_rule_evidenced": false, "signal_recording_evidenced": false}
const SURFACES := ["job_scheduling_assignment", "workshop_order_queue", "manager_order_list", "hauling_labour_allocation", "scheduled_cancelled_tasks"]
const SIGNAL_FORMS := ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"]
const FORMS := ["signal_census", "signal_tuple", "send_receive_rule", "distortion_ack_boundary", "hazard_labelling", "signal_surface"]
const VARIANTS := ["unsignalled", "sent", "received", "misread", "lost", "delayed", "acknowledged", "ambiguous", "no_signal"]
static func reachable(surface: String, signal_form: String) -> bool:
	if not SURFACES.has(surface) or not SIGNAL_FORMS.has(signal_form):
		return false
	if surface == "manager_order_list" and signal_form == "distortion_loss_handling":
		return false
	if surface == "hauling_labour_allocation" and signal_form == "acknowledgement_rule":
		return false
	return true
const HAZARDS := {
	"ack_displayed_misread_second_receives": "repaired interim",
	"delayed_after_cancel_received_live_reload": "repaired interim",
	"sent_over_unrowed_channel": "repaired interim",
	"received_by_unrowed_receiver": "repaired interim",
	"acknowledgement_invented_contrary_rows": "repaired interim",
	"lost_presented_as_received": "repaired interim",
	"no_signal_collapsed_into_unsignalled": "repaired interim",
}
## Interim sending: a signal is
## sent only on the rowed channel
## with the rowed encoding to the
## rowed intended receiver;
## unrowed channel, encoding or
## receiver refused with nothing
## sent, never by display accident.
static func send(channel_rowed: bool, encoding_rowed: bool, receiver_rowed: bool) -> String:
	if not channel_rowed:
		return "send_refused_no_rowed_channel_nothing_sent_stated"
	if not encoding_rowed:
		return "send_refused_no_rowed_encoding_nothing_sent_stated"
	if not receiver_rowed:
		return "send_refused_no_rowed_receiver_nothing_sent_stated"
	return "sent_rowed_channel_encoding_receiver_stated_never_received"
## Interim reception: reception
## only where rowed, at its rowed
## timing; distortion, loss and
## delay keep their stated outcome,
## lost never received, misread
## never acknowledged, delayed
## never unsignalled.
static func receive(outcome: String, reception_rowed: bool) -> String:
	if not ["received", "misread", "lost", "delayed", "ambiguous"].has(outcome):
		return "refused"
	if not reception_rowed:
		return "reception_refused_no_rowed_rule_signal_held_stated_never_received"
	return outcome + "_rowed_reception_stated_never_" + ("lost" if outcome == "received" else "received")
## Interim acknowledgement: an
## acknowledgement is sent only
## where rowed and only for a
## received signal, never invented
## and never for a misread, lost
## or delayed signal; acknowledged
## stays apart from received.
static func acknowledge(state: String, ack_rowed: bool) -> String:
	if not VARIANTS.has(state):
		return "refused"
	if not ack_rowed:
		return "acknowledgement_refused_no_rowed_rule_left_unacknowledged_stated"
	if state != "received":
		return "acknowledgement_refused_state_" + state + "_stated_never_acknowledged"
	return "acknowledged_received_signal_stated_never_merely_received"
## Interim boundary rows: absence
## of a subject, a sender, a
## channel, a receiver, a
## reception rule or an
## acknowledgement rule is stated
## in words, never blank, and a
## surface with no signal prints
## its no-signal row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_signalled_subject_absence_stated_never_blank"
		"no_sender":
			return "no_sender_absence_stated_nothing_sent"
		"no_channel":
			return "no_channel_absence_stated_nothing_sent"
		"no_receiver":
			return "no_intended_receiver_absence_stated_nothing_received"
		"no_reception_rule":
			return "no_reception_rule_absence_stated_signal_held"
		"no_acknowledgement_rule":
			return "no_acknowledgement_rule_absence_stated_unacknowledged"
		"no_signal":
			return "no_signal_surface_row_stated_never_unsignalled"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unsignalled":
			return "unsignalled_stated_never_sent"
		"sent":
			return "sent_stated_never_received"
		"received":
			return "received_stated_never_misread"
		"misread":
			return "misread_stated_never_lost"
		"lost":
			return "lost_stated_never_delayed"
		"delayed":
			return "delayed_stated_never_acknowledged"
		"acknowledged":
			return "acknowledged_stated_never_ambiguous"
		"ambiguous":
			return "ambiguous_stated_never_no_signal"
		"no_signal":
			return "no_signal_stated_never_unsignalled"
	return "refused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"signal_census":
			behaviour = "every surface job scheduling and assignment workshop order queues manager orders hauling and labour allocation and scheduled and cancelled tasks crossed with every signalling form in the 70.72 tuple interim, fifty combinations forty-eight reachable two impossible printed impossible, manager order entries print no distortion or loss handling of their own and hauling and labour entries print no acknowledgement rule, unsignalled sent received misread lost delayed acknowledged ambiguous and no-signal variants kept distinct, no row inherits another fields and absence of a signalled subject a sender a channel an intended receiver a reception rule or an acknowledgement rule is stated never blank, a surface with no signal prints its no-signal row explicitly"
		"signal_tuple":
			behaviour = "the full 70.72 signalling tuple prints per row interim citing the template and restating none, signalled subject sender channel or medium signal encoding intended receiver reception rule distortion or loss handling acknowledgement rule signal display rule and signal recording, signalled subjects a job assignment a manager order a queue position a cancellation or a completion notice and senders the job scheduler a manager order system a workshop queue or a labour allocator exactly as rowed, channel and encoding stated exactly as rowed never blended or unnamed, neighbours scope representation information correspondence feedback synchronisation failure absence and classification cited by label, absent fields stated in words, unsignalled distinct from sent sent from received received from misread misread from lost lost from delayed delayed from acknowledged acknowledged from ambiguous ambiguous from no-signal delayed from unsignalled"
		"send_receive_rule":
			behaviour = "sending and reception rows state interim what subject is signalled by which sender over which channel with which encoding and what intended receiver and reception rule decide the signal before it counts as sent received misread lost delayed or acknowledged, sending only on the rowed rule never by display accident or an unrowed channel, reception only where rowed at its rowed timing with its rowed distortion or loss outcome, genuine job-list stockpile hauling do-it-now and manager binds and the heap-capped auction with strict designation priority printed with these rows"
		"distortion_ack_boundary":
			behaviour = "distortion loss delay and acknowledgement rows state interim the handling rule what is kept what is discarded and the point past which a further signal counts as delayed rather than merely unsignalled with no invented classic trigger, acknowledgements are sent returned prioritised merged released or left unacknowledged exactly as stated keeping acknowledged strictly apart from received and ambiguous strictly apart from misread, boundary rows state no subject no sender no channel no receiver no reception rule no acknowledgement rule and no signal in words never blank, save load and transfer preserve subject sender channel encoding receiver reception distortion acknowledgement display and recording or print the recomputation point so a delayed signal never arrives as a live assignment after its job was cancelled"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, a workshop queue displaying an acknowledgement for an order whose rowed signal was misread while a second workshop silently receives that same order and a delayed scheduling signal arriving after its rowed job was cancelled and being received as a live assignment after save load and a signal sent over an unrowed channel or received by an unrowed receiver and acknowledgement invented contrary to rows and lost presented as received and no-signal collapsed into unsignalled are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel construction-suspended and quota-filled announcements printed with these rows and not ruled away, no signalling form collapsed and no quirk silently preserved fixed or presented as classic"
		"signal_surface":
			behaviour = "each row states the subject sender channel encoding receiver reception rule distortion handling acknowledgement rule display rule or recording flag the full 70.72 tuple and unsignalled sent received misread lost delayed acknowledged ambiguous or no-signal state interim where the row grants a surface, lost is distinguishable from received misread from acknowledged and no-signal from unsignalled, unrowed signal shows no invented signal, unsignalled shows unsignalled sent shows sent received shows received misread shows misread lost shows lost delayed shows delayed acknowledged shows acknowledged ambiguous shows ambiguous no-signal shows no-signal unknown shows unknown, no surface presents interim as classic lost as received misread as acknowledged or no-signal as unsignalled, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "signal_census": "signal census interim as rowed, five surfaces ten signalling forms forty-eight reachable two impossible, none classic", "signal_tuple": "signal tuple interim as rowed, citing 70.72, none classic", "send_receive_rule": "send and receive interim as rowed, rowed channel only, none classic", "distortion_ack_boundary": "distortion acknowledgement and boundary interim as rowed, lost never received, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "signal_surface": "signal surface interim as rowed, unknown never signalled, none classic", "persistence": "persistence interim, subject sender channel encoding receiver reception distortion acknowledgement display and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed channel, unrowed receiver, invented acknowledgement, delayed after cancel received live, lost as received, misread as acknowledged, or no-signal as unsignalled", "unknown_surface": "unknown surface interim, unknown signal represented unknown, never shown as signalled unsignalled or classic, unrowed signal gets no invented signal", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(ack_misread_second: bool, delayed_cancel_live: bool, unrowed_channel: bool, unrowed_receiver: bool, ack_invented: bool, lost_received: bool, no_signal_unsignalled: bool) -> Dictionary:
	var flags: Array = []
	if ack_misread_second:
		flags.append("acknowledgement displayed misread second receives")
	if delayed_cancel_live:
		flags.append("delayed after cancel received live after reload")
	if unrowed_channel:
		flags.append("sent over unrowed channel")
	if unrowed_receiver:
		flags.append("received by unrowed receiver")
	if ack_invented:
		flags.append("acknowledgement invented contrary to rows")
	if lost_received:
		flags.append("lost presented as received")
	if no_signal_unsignalled:
		flags.append("no-signal collapsed into unsignalled")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in SIGNAL_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "signal_forms": SIGNAL_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * SIGNAL_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * SIGNAL_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 8, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
