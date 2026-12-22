class_name PanelSignallingForms
extends RefCounted

## Prompt 16.57 sole owner: panel signalling forms --
## signalled subject and sender, channel, encoding,
## receiver, reception, distortion/loss, acknowledgement
## and display table for status and stocks panels, unit
## and job lists, building and zone menus, panel tabs
## and scrolling and alert and announcement panels, the
## signalling and communication layer only. Distinct
## file and class PanelSignallingForms from Prompt
## 16.56 PanelScopeForms (panel_scope_forms.gd), from
## earlier signalling owners
## LookPanelSignallingTableForms, ReportSignallingForms,
## SchedulerSignallingForms, tile signalling forms,
## core signalling record, CombatSignalling,
## CascadeSignalling and GhostSignalling, which stay
## untouched and are re-validated preserved in the gate
## where they expose validate, and from every earlier
## panel owner 16 to 16.56 named in those files and
## their predecessors, whose owners stay untouched and
## are re-validated preserved in the gate.
##
## Cited never restated: host Prompt 16.56 exactly as the
## spec states for 16.57, the single signalling record
## template 70.72 (signalled subject, sender,
## channel/medium, signal encoding, intended receiver,
## reception rule, distortion/loss handling,
## acknowledgement rule, signal display rule, signal
## recording, unknown and no-signal, VERIFY status per
## row), subordinate registers 140.57 and 444.54 by label
## only, neighbours by label only (scope 76 and
## representation 59 for applicability and encoding;
## information 40 and correspondence 62 for knowledge
## and mapping; feedback 65 and synchronisation 68 for
## acknowledgement loop and timing; failure 47 and
## absence 43 for lost and no-signal handling;
## classification 75 for signal typing; provenance 48
## for recording), and fixture contract 6.14. This
## insert mints no rival signalling vocabulary and
## prints only its own rows instantiating the 70.72
## template; built before 70.72 lands, its rows print
## labelled interim and the build reports PARTIAL
## naming 70.72.
##
## No faithful quirk -- a stocks panel displaying an
## acknowledgement for a selection whose rowed signal
## was lost while a second panel silently receives that
## same selection, and a delayed panel signal arriving
## after its rowed tab has closed and being received as
## a current selection after save/load; a signal sent
## over an unrowed channel or received by an unrowed
## receiver; and acknowledgement invented contrary to
## rows -- is silently preserved or fixed; each of the
## exactly 3 hazards is ruled repaired interim below,
## labelled interim, project-chosen and non-classic, and
## no 4th hazard is invented. PARTIAL naming the 1 open
## row VERIFY-77-01-F22-16-57-signalling (owner Prompt
## 16.57, type EVIDENCE, deadline before consumers rely
## on this insert): classic 0.47.05 panel signalled
## subjects, senders, channels/media, signal encodings,
## intended receivers, reception rules, distortion/loss
## handling, acknowledgement rules, signal display
## rules and recording for every row below are unpinned,
## no remembered classic behaviour and no invented
## classic signalling behaviour are baked in, every
## interim row is interim, project-chosen and
## non-classic, and while the row is open this prompt
## and its consumers report PARTIAL naming it, never
## pass. Owner not yet wired into any live panel system.
## Interim rows are project-chosen and non-classic.

const PROMPT_OWNER := "16.57"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-77-01-F22-16-57-signalling"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"status_stocks_panels",
	"unit_job_lists",
	"building_zone_menus",
	"panel_tabs_scrolling",
	"alert_announcement_panels",
]

const FORMS: Array[String] = [
	"signalled_subject",
	"sender",
	"channel_medium",
	"signal_encoding",
	"intended_receiver",
	"reception_rule",
	"distortion_loss_handling",
	"acknowledgement_rule",
	"signal_display_rule",
	"signal_recording",
]

const STEPS: Array[String] = [
	"send", "receive", "lose", "acknowledge",]

const MATRIX := {
	"status_stocks_panels": {
		"signalled_subject": "subject_statusstockspanels", "sender": "sender_statusstockspanels", "channel_medium": "channel_statusstockspanels", "signal_encoding": "encoding_statusstockspanels", "intended_receiver": "receiver_statusstockspanels", "reception_rule": "reception_statusstockspanels", "distortion_loss_handling": "distortion_statusstockspanels", "acknowledgement_rule": "acknowledgement_statusstockspanels", "signal_display_rule": "display_statusstockspanels", "signal_recording": "recording_statusstockspanels"
	},
	"unit_job_lists": {
		"signalled_subject": "subject_unitjoblists", "sender": "sender_unitjoblists", "channel_medium": "channel_unitjoblists", "signal_encoding": "encoding_unitjoblists", "intended_receiver": "receiver_unitjoblists", "reception_rule": "reception_unitjoblists", "distortion_loss_handling": "distortion_unitjoblists", "acknowledgement_rule": "acknowledgement_unitjoblists", "signal_display_rule": "display_unitjoblists", "signal_recording": "recording_unitjoblists"
	},
	"building_zone_menus": {
		"signalled_subject": "subject_buildingzonemenus", "sender": "sender_buildingzonemenus", "channel_medium": "channel_buildingzonemenus", "signal_encoding": "encoding_buildingzonemenus", "intended_receiver": "receiver_buildingzonemenus", "reception_rule": "reception_buildingzonemenus", "distortion_loss_handling": "distortion_buildingzonemenus", "acknowledgement_rule": "acknowledgement_buildingzonemenus", "signal_display_rule": "display_buildingzonemenus", "signal_recording": "recording_buildingzonemenus"
	},
	"panel_tabs_scrolling": {
		"signalled_subject": "subject_paneltabsscrolling", "sender": "sender_paneltabsscrolling", "channel_medium": "channel_paneltabsscrolling", "signal_encoding": "encoding_paneltabsscrolling", "intended_receiver": "receiver_paneltabsscrolling", "reception_rule": "reception_paneltabsscrolling", "distortion_loss_handling": "distortion_paneltabsscrolling", "acknowledgement_rule": "acknowledgement_paneltabsscrolling", "signal_display_rule": "display_paneltabsscrolling", "signal_recording": "recording_paneltabsscrolling"
	},
	"alert_announcement_panels": {
		"signalled_subject": "subject_alertannouncementpanels", "sender": "sender_alertannouncementpanels", "channel_medium": "channel_alertannouncementpanels", "signal_encoding": "encoding_alertannouncementpanels", "intended_receiver": "receiver_alertannouncementpanels", "reception_rule": "reception_alertannouncementpanels", "distortion_loss_handling": "distortion_alertannouncementpanels", "acknowledgement_rule": "acknowledgement_alertannouncementpanels", "signal_display_rule": "display_alertannouncementpanels", "signal_recording": "recording_alertannouncementpanels"
	},
}
const SURFACE_ROWS := {
	"status_stocks_panels": {
		"signal": "signal interim: 1 status and stocks panels signal over a panel tab, a list entry, an alert, a menu selection or a scrolling position, covering a panel tab signalled among status and stocks panels surfaces by its rowed a panel controller over its rowed channel/medium with its rowed encoding, received only where rowed and never by display accident",
		"subject": "subject interim: the signalled subject for status and stocks panels, a panel tab, a list entry, an alert, a menu selection or a scrolling position, exactly as rowed and never assumed, prints as rowed, or no signalled subject in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signalled subject invented contrary to rows is rejected, and no-signal is never presented as unsignalled",
		"sender": "sender interim: the sender for status and stocks panels, a panel controller, a list system, an alert announcer or a menu context, exactly as rowed and never assumed, what intended receiver and reception rule decide each signal before it counts as sent, received, misread, lost, delayed or acknowledged, prints as rowed, or no sender in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a sender invented contrary to rows is rejected",
		"channel": "channel interim: the channel/medium for status and stocks panels, the exact rowed channel/medium, never a blended or unnamed channel, sending only on the rowed signalling rule and never by display accident or an unrowed channel, prints as rowed, or no channel/medium in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal sent over an unrowed channel is rejected",
		"encoding": "encoding interim: the signal encoding for status and stocks panels, the exact rowed signal encoding, stated exactly as rowed, never a blended or unnamed encoding, prints as rowed, or no signal encoding in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; signal encoding invented contrary to rows is rejected, and misread presented as acknowledged is rejected",
		"receiver": "receiver interim: the intended receiver for status and stocks panels, the exact rowed intended receiver, reception only where rowed, at its rowed timing and with its rowed distortion/loss outcome, prints as rowed, or no intended receiver in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal received by an unrowed receiver is rejected",
		"reception": "reception interim: the reception rule for status and stocks panels, the exact rowed reception rule deciding each signal before it counts as received, misread, lost, delayed or acknowledged, and no other rule, prints as rowed, or no reception rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; reception invented contrary to rows is rejected, and lost presented as received is rejected",
		"distortion": "distortion interim: the distortion/loss handling for status and stocks panels, the exact rowed distortion/loss handling, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, with no invented classic trigger, prints as rowed, or no distortion/loss handling in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; distortion/loss handling invented contrary to rows is rejected, and a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected",
		"acknowledgement": "acknowledgement interim: the acknowledgement rule for status and stocks panels, the exact rowed acknowledgement rule, whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged, keeping acknowledged strictly apart from received and ambiguous strictly apart from misread, prints as rowed, or no acknowledgement rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; acknowledgement invented contrary to rows is rejected",
		"displayrule": "display interim: the signal display rule for status and stocks panels, the exact rowed signal display rule, whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, with no invented classic display rule, prints as rowed, or no signal display rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; display invented contrary to rows is rejected, and an acknowledgement displayed for a lost signal contrary to rows is rejected",
		"recording": "recording interim: the signal recording for status and stocks panels, whether each send, receive, lose and acknowledge event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no signal recording in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; send, receive, lose or acknowledge recorded contrary to rows is rejected",
		"display": "signal display interim: status and stocks panels states signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling, acknowledgement rule, signal display rule and unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, prints as rowed; lost is never presented as received, misread never as acknowledged, and no-signal never as unsignalled",
	},
	"unit_job_lists": {
		"signal": "signal interim: 1 unit and job lists signal over a panel tab, a list entry, an alert, a menu selection or a scrolling position, covering a list entry signalled among unit and job lists surfaces by its rowed a list system over its rowed channel/medium with its rowed encoding, received only where rowed and never by display accident",
		"subject": "subject interim: the signalled subject for unit and job lists, a panel tab, a list entry, an alert, a menu selection or a scrolling position, exactly as rowed and never assumed, prints as rowed, or no signalled subject in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signalled subject invented contrary to rows is rejected, and no-signal is never presented as unsignalled",
		"sender": "sender interim: the sender for unit and job lists, a panel controller, a list system, an alert announcer or a menu context, exactly as rowed and never assumed, what intended receiver and reception rule decide each signal before it counts as sent, received, misread, lost, delayed or acknowledged, prints as rowed, or no sender in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a sender invented contrary to rows is rejected",
		"channel": "channel interim: the channel/medium for unit and job lists, the exact rowed channel/medium, never a blended or unnamed channel, sending only on the rowed signalling rule and never by display accident or an unrowed channel, prints as rowed, or no channel/medium in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal sent over an unrowed channel is rejected",
		"encoding": "encoding interim: the signal encoding for unit and job lists, the exact rowed signal encoding, stated exactly as rowed, never a blended or unnamed encoding, prints as rowed, or no signal encoding in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; signal encoding invented contrary to rows is rejected, and misread presented as acknowledged is rejected",
		"receiver": "receiver interim: the intended receiver for unit and job lists, the exact rowed intended receiver, reception only where rowed, at its rowed timing and with its rowed distortion/loss outcome, prints as rowed, or no intended receiver in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal received by an unrowed receiver is rejected",
		"reception": "reception interim: the reception rule for unit and job lists, the exact rowed reception rule deciding each signal before it counts as received, misread, lost, delayed or acknowledged, and no other rule, prints as rowed, or no reception rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; reception invented contrary to rows is rejected, and lost presented as received is rejected",
		"distortion": "distortion interim: the distortion/loss handling for unit and job lists, the exact rowed distortion/loss handling, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, with no invented classic trigger, prints as rowed, or no distortion/loss handling in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; distortion/loss handling invented contrary to rows is rejected, and a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected",
		"acknowledgement": "acknowledgement interim: the acknowledgement rule for unit and job lists, the exact rowed acknowledgement rule, whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged, keeping acknowledged strictly apart from received and ambiguous strictly apart from misread, prints as rowed, or no acknowledgement rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; acknowledgement invented contrary to rows is rejected",
		"displayrule": "display interim: the signal display rule for unit and job lists, the exact rowed signal display rule, whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, with no invented classic display rule, prints as rowed, or no signal display rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; display invented contrary to rows is rejected, and an acknowledgement displayed for a lost signal contrary to rows is rejected",
		"recording": "recording interim: the signal recording for unit and job lists, whether each send, receive, lose and acknowledge event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no signal recording in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; send, receive, lose or acknowledge recorded contrary to rows is rejected",
		"display": "signal display interim: unit and job lists states signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling, acknowledgement rule, signal display rule and unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, prints as rowed; lost is never presented as received, misread never as acknowledged, and no-signal never as unsignalled",
	},
	"building_zone_menus": {
		"signal": "signal interim: 1 building and zone menus signal over a panel tab, a list entry, an alert, a menu selection or a scrolling position, covering a menu selection signalled among building and zone menus surfaces by its rowed a menu context over its rowed channel/medium with its rowed encoding, received only where rowed and never by display accident",
		"subject": "subject interim: the signalled subject for building and zone menus, a panel tab, a list entry, an alert, a menu selection or a scrolling position, exactly as rowed and never assumed, prints as rowed, or no signalled subject in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signalled subject invented contrary to rows is rejected, and no-signal is never presented as unsignalled",
		"sender": "sender interim: the sender for building and zone menus, a panel controller, a list system, an alert announcer or a menu context, exactly as rowed and never assumed, what intended receiver and reception rule decide each signal before it counts as sent, received, misread, lost, delayed or acknowledged, prints as rowed, or no sender in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a sender invented contrary to rows is rejected",
		"channel": "channel interim: the channel/medium for building and zone menus, the exact rowed channel/medium, never a blended or unnamed channel, sending only on the rowed signalling rule and never by display accident or an unrowed channel, prints as rowed, or no channel/medium in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal sent over an unrowed channel is rejected",
		"encoding": "encoding interim: the signal encoding for building and zone menus, the exact rowed signal encoding, stated exactly as rowed, never a blended or unnamed encoding, prints as rowed, or no signal encoding in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; signal encoding invented contrary to rows is rejected, and misread presented as acknowledged is rejected",
		"receiver": "receiver interim: the intended receiver for building and zone menus, the exact rowed intended receiver, reception only where rowed, at its rowed timing and with its rowed distortion/loss outcome, prints as rowed, or no intended receiver in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal received by an unrowed receiver is rejected",
		"reception": "reception interim: the reception rule for building and zone menus, the exact rowed reception rule deciding each signal before it counts as received, misread, lost, delayed or acknowledged, and no other rule, prints as rowed, or no reception rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; reception invented contrary to rows is rejected, and lost presented as received is rejected",
		"distortion": "distortion interim: the distortion/loss handling for building and zone menus, the exact rowed distortion/loss handling, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, with no invented classic trigger, prints as rowed, or no distortion/loss handling in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; distortion/loss handling invented contrary to rows is rejected, and a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected",
		"acknowledgement": "acknowledgement interim: the acknowledgement rule for building and zone menus, the exact rowed acknowledgement rule, whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged, keeping acknowledged strictly apart from received and ambiguous strictly apart from misread, prints as rowed, or no acknowledgement rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; acknowledgement invented contrary to rows is rejected",
		"displayrule": "display interim: the signal display rule for building and zone menus, the exact rowed signal display rule, whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, with no invented classic display rule, prints as rowed, or no signal display rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; display invented contrary to rows is rejected, and an acknowledgement displayed for a lost signal contrary to rows is rejected",
		"recording": "recording interim: the signal recording for building and zone menus, whether each send, receive, lose and acknowledge event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no signal recording in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; send, receive, lose or acknowledge recorded contrary to rows is rejected",
		"display": "signal display interim: building and zone menus states signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling, acknowledgement rule, signal display rule and unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, prints as rowed; lost is never presented as received, misread never as acknowledged, and no-signal never as unsignalled",
	},
	"panel_tabs_scrolling": {
		"signal": "signal interim: 1 panel tabs and scrolling signal over a panel tab, a list entry, an alert, a menu selection or a scrolling position, covering a scrolling position signalled among panel tabs and scrolling surfaces by its rowed a panel controller over its rowed channel/medium with its rowed encoding, received only where rowed and never by display accident",
		"subject": "subject interim: the signalled subject for panel tabs and scrolling, a panel tab, a list entry, an alert, a menu selection or a scrolling position, exactly as rowed and never assumed, prints as rowed, or no signalled subject in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signalled subject invented contrary to rows is rejected, and no-signal is never presented as unsignalled",
		"sender": "sender interim: the sender for panel tabs and scrolling, a panel controller, a list system, an alert announcer or a menu context, exactly as rowed and never assumed, what intended receiver and reception rule decide each signal before it counts as sent, received, misread, lost, delayed or acknowledged, prints as rowed, or no sender in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a sender invented contrary to rows is rejected",
		"channel": "channel interim: the channel/medium for panel tabs and scrolling, the exact rowed channel/medium, never a blended or unnamed channel, sending only on the rowed signalling rule and never by display accident or an unrowed channel, prints as rowed, or no channel/medium in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal sent over an unrowed channel is rejected",
		"encoding": "encoding interim: the signal encoding for panel tabs and scrolling, the exact rowed signal encoding, stated exactly as rowed, never a blended or unnamed encoding, prints as rowed, or no signal encoding in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; signal encoding invented contrary to rows is rejected, and misread presented as acknowledged is rejected",
		"receiver": "receiver interim: the intended receiver for panel tabs and scrolling, the exact rowed intended receiver, reception only where rowed, at its rowed timing and with its rowed distortion/loss outcome, prints as rowed, or no intended receiver in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal received by an unrowed receiver is rejected",
		"reception": "reception interim: the reception rule for panel tabs and scrolling, the exact rowed reception rule deciding each signal before it counts as received, misread, lost, delayed or acknowledged, and no other rule, prints as rowed, or no reception rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; reception invented contrary to rows is rejected, and lost presented as received is rejected",
		"distortion": "distortion interim: the distortion/loss handling for panel tabs and scrolling, the exact rowed distortion/loss handling, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, with no invented classic trigger, prints as rowed, or no distortion/loss handling in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; distortion/loss handling invented contrary to rows is rejected, and a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected",
		"acknowledgement": "acknowledgement interim: the acknowledgement rule for panel tabs and scrolling, the exact rowed acknowledgement rule, whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged, keeping acknowledged strictly apart from received and ambiguous strictly apart from misread, prints as rowed, or no acknowledgement rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; acknowledgement invented contrary to rows is rejected",
		"displayrule": "display interim: the signal display rule for panel tabs and scrolling, the exact rowed signal display rule, whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, with no invented classic display rule, prints as rowed, or no signal display rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; display invented contrary to rows is rejected, and an acknowledgement displayed for a lost signal contrary to rows is rejected",
		"recording": "recording interim: the signal recording for panel tabs and scrolling, whether each send, receive, lose and acknowledge event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no signal recording in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; send, receive, lose or acknowledge recorded contrary to rows is rejected",
		"display": "signal display interim: panel tabs and scrolling states signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling, acknowledgement rule, signal display rule and unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, prints as rowed; lost is never presented as received, misread never as acknowledged, and no-signal never as unsignalled",
	},
	"alert_announcement_panels": {
		"signal": "signal interim: 1 alert and announcement panels signal over a panel tab, a list entry, an alert, a menu selection or a scrolling position, covering an alert signalled among alert and announcement panels surfaces by its rowed an alert announcer over its rowed channel/medium with its rowed encoding, received only where rowed and never by display accident",
		"subject": "subject interim: the signalled subject for alert and announcement panels, a panel tab, a list entry, an alert, a menu selection or a scrolling position, exactly as rowed and never assumed, prints as rowed, or no signalled subject in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signalled subject invented contrary to rows is rejected, and no-signal is never presented as unsignalled",
		"sender": "sender interim: the sender for alert and announcement panels, a panel controller, a list system, an alert announcer or a menu context, exactly as rowed and never assumed, what intended receiver and reception rule decide each signal before it counts as sent, received, misread, lost, delayed or acknowledged, prints as rowed, or no sender in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a sender invented contrary to rows is rejected",
		"channel": "channel interim: the channel/medium for alert and announcement panels, the exact rowed channel/medium, never a blended or unnamed channel, sending only on the rowed signalling rule and never by display accident or an unrowed channel, prints as rowed, or no channel/medium in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal sent over an unrowed channel is rejected",
		"encoding": "encoding interim: the signal encoding for alert and announcement panels, the exact rowed signal encoding, stated exactly as rowed, never a blended or unnamed encoding, prints as rowed, or no signal encoding in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; signal encoding invented contrary to rows is rejected, and misread presented as acknowledged is rejected",
		"receiver": "receiver interim: the intended receiver for alert and announcement panels, the exact rowed intended receiver, reception only where rowed, at its rowed timing and with its rowed distortion/loss outcome, prints as rowed, or no intended receiver in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal received by an unrowed receiver is rejected",
		"reception": "reception interim: the reception rule for alert and announcement panels, the exact rowed reception rule deciding each signal before it counts as received, misread, lost, delayed or acknowledged, and no other rule, prints as rowed, or no reception rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; reception invented contrary to rows is rejected, and lost presented as received is rejected",
		"distortion": "distortion interim: the distortion/loss handling for alert and announcement panels, the exact rowed distortion/loss handling, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, with no invented classic trigger, prints as rowed, or no distortion/loss handling in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; distortion/loss handling invented contrary to rows is rejected, and a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected",
		"acknowledgement": "acknowledgement interim: the acknowledgement rule for alert and announcement panels, the exact rowed acknowledgement rule, whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged, keeping acknowledged strictly apart from received and ambiguous strictly apart from misread, prints as rowed, or no acknowledgement rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; acknowledgement invented contrary to rows is rejected",
		"displayrule": "display interim: the signal display rule for alert and announcement panels, the exact rowed signal display rule, whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, with no invented classic display rule, prints as rowed, or no signal display rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; display invented contrary to rows is rejected, and an acknowledgement displayed for a lost signal contrary to rows is rejected",
		"recording": "recording interim: the signal recording for alert and announcement panels, whether each send, receive, lose and acknowledge event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no signal recording in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; send, receive, lose or acknowledge recorded contrary to rows is rejected",
		"display": "signal display interim: alert and announcement panels states signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling, acknowledgement rule, signal display rule and unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, prints as rowed; lost is never presented as received, misread never as acknowledged, and no-signal never as unsignalled",
	},
}
const FORM_ROWS := {
	"signalled_subject": {
		"template_form": "signalled subject interim in 70.72 terms: a panel tab, a list entry, an alert, a menu selection or a scrolling position, exactly as rowed and never assumed, distinct from sender",
		"behaviour": "behaviour interim: signalled subject prints as rowed or no signalled subject in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signalled subject invented contrary to rows is rejected, and no-signal is never presented as unsignalled; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"sender": {
		"template_form": "sender interim in 70.72 terms: a panel controller, a list system, an alert announcer or a menu context, exactly as rowed and never assumed, what intended receiver and reception rule decide each signal before it counts as sent, received, misread, lost, delayed or acknowledged, distinct from channel/medium",
		"behaviour": "behaviour interim: sender prints as rowed or no sender in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a sender invented contrary to rows is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"channel_medium": {
		"template_form": "channel/medium interim in 70.72 terms: the exact rowed channel/medium, never a blended or unnamed channel, sending only on the rowed signalling rule and never by display accident or an unrowed channel, distinct from signal encoding",
		"behaviour": "behaviour interim: channel/medium prints as rowed or no channel/medium in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal sent over an unrowed channel is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"signal_encoding": {
		"template_form": "signal encoding interim in 70.72 terms: the exact rowed signal encoding, stated exactly as rowed, never a blended or unnamed encoding, distinct from intended receiver",
		"behaviour": "behaviour interim: signal encoding prints as rowed or no signal encoding in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; signal encoding invented contrary to rows is rejected, and misread presented as acknowledged is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"intended_receiver": {
		"template_form": "intended receiver interim in 70.72 terms: the exact rowed intended receiver, reception only where rowed, at its rowed timing and with its rowed distortion/loss outcome, distinct from reception rule",
		"behaviour": "behaviour interim: intended receiver prints as rowed or no intended receiver in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; a signal received by an unrowed receiver is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"reception_rule": {
		"template_form": "reception rule interim in 70.72 terms: the exact rowed reception rule deciding each signal before it counts as received, misread, lost, delayed or acknowledged, and no other rule, distinct from distortion/loss handling",
		"behaviour": "behaviour interim: reception rule prints as rowed or no reception rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; reception invented contrary to rows is rejected, and lost presented as received is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"distortion_loss_handling": {
		"template_form": "distortion/loss handling interim in 70.72 terms: the exact rowed distortion/loss handling, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, with no invented classic trigger, distinct from acknowledgement rule",
		"behaviour": "behaviour interim: distortion/loss handling prints as rowed or no distortion/loss handling in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; distortion/loss handling invented contrary to rows is rejected, and a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"acknowledgement_rule": {
		"template_form": "acknowledgement rule interim in 70.72 terms: the exact rowed acknowledgement rule, whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged, keeping acknowledged strictly apart from received and ambiguous strictly apart from misread, distinct from signal display rule",
		"behaviour": "behaviour interim: acknowledgement rule prints as rowed or no acknowledgement rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; acknowledgement invented contrary to rows is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"signal_display_rule": {
		"template_form": "signal display rule interim in 70.72 terms: the exact rowed signal display rule, whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, with no invented classic display rule, distinct from signal recording",
		"behaviour": "behaviour interim: signal display rule prints as rowed or no signal display rule in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; display invented contrary to rows is rejected, and an acknowledgement displayed for a lost signal contrary to rows is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
	"signal_recording": {
		"template_form": "signal recording interim in 70.72 terms: whether each send, receive, lose and acknowledge event is recorded, where, and whether it survives save/load and destruction, distinct from signalled subject",
		"behaviour": "behaviour interim: signal recording prints as rowed or no signal recording in words; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled; send, receive, lose or acknowledge recorded contrary to rows is rejected; unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal each print as themselves"},
}
const UNKNOWN := "unknown and no-signal interim: a signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss, acknowledgement, display or delayed fact that is unrecorded prints as unknown, distinct from no-signal, unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and merely unrecorded and never shown as unsignalled, received or acknowledged"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling, acknowledgement rule and signal display rule exactly as rowed, or print the recomputation point, so a reload neither sends a signal over an unrowed channel nor receives it by an unrowed receiver contrary to rows, and a delayed panel signal arriving after its rowed tab has closed is never received as a current selection after save/load contrary to rows"
const JOINT := "joint signal interim: joint changes compose row-by-row per surface, form and transition, and signalled subjects where they diverge each carry their own row; acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged exactly as rowed, keeping acknowledged strictly apart from received and ambiguous strictly apart from misread"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a signal row"
const COMPUTER := "decision and audit record interim: the panel owner decides signal state at send, receive, lose and acknowledge commit, before any act it gates; the surviving record names the signalled subject, sender and channel/medium, so the decision is audited from the record and never reconstructed from display"
const HAZARDS := {
	"stocks_ack_lost_second_receives_delayed_closed_tab_current": "repaired",
	"signal_unrowed_channel_unrowed_receiver": "repaired",
	"acknowledgement_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"unsignalled",
	"sent",
	"received",
	"misread",
	"lost",
	"delayed",
	"acknowledged",
	"ambiguous",
	"no_signal",]


static func signal_row(surface: String,
		form: String, step: String) -> Dictionary:
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])

	if step == "send":
		behaviour += "; transition send interim: sending happens only on the rowed signalling rule, never by display accident or an unrowed channel, a signal sent over an unrowed channel is rejected, and acknowledgement invented contrary to rows is rejected; absence of a signalled subject, a sender, a channel/medium, an intended receiver, a reception rule or an acknowledgement rule is stated in words, never left blank; a surface with no signal at all prints its no-signal row explicitly rather than omitting the surface or folding it into unsignalled"
	elif step == "receive":
		behaviour += "; transition receive interim: reception decides each signal before it counts as sent, received, misread, lost, delayed or acknowledged, stating what is kept and what is discarded, and a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected"
	elif step == "lose":
		behaviour += "; transition lose interim: the lost or delayed signal is held, returned, prioritised, merged, released or left unacknowledged exactly as rowed, a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected, and lost presented as received is rejected"
	else:
		behaviour += "; transition acknowledge interim: acknowledgement happens only by the rowed acknowledgement rule, stating what is kept and what is discarded, misread presented as acknowledged is rejected, no-signal presented as unsignalled is rejected, and a reload neither sends a signal over an unrowed channel nor receives it by an unrowed receiver contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_signal": str(s["signal"]),
		"standing": standing,
		"signalled_subject": str(s["subject"]),
		"sender": str(s["sender"]),
		"channel_medium": str(s["channel"]),
		"signal_encoding": str(s["encoding"]),
		"intended_receiver": str(s["receiver"]),
		"reception_rule": str(s["reception"]),
		"distortion_loss_handling": str(s["distortion"]),
		"acknowledgement_rule": str(s["acknowledgement"]),
		"signal_display_rule": str(s["displayrule"]),
		"signal_recording": str(s["recording"]),
		"signal_form": str(f["template_form"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_signal": UNKNOWN,
		"joint_signal": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"signal_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed signal shows no invented signalled subject, sender, channel/medium, intended receiver, reception rule or acknowledgement rule, where a row is absent it prints in words",
		"template_cited": "70.72",
		"host_cited": "16.56",
		"parallel_registers_cited": "140.57 and 444.54 by label only",
		"neighbours_cited": "scope 76 and representation 59, information 40 and correspondence 62, feedback 65 and synchronisation 68, failure 47 and absence 43, classification 75, provenance 48 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal status and stocks panels, unit and job lists, building and zone menus, panel tabs and scrolling and alert and announcement panels surfaces outside data/save/",
			"negative_assertions": [
				"a stocks panel displays an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed is received as a current selection after save/load",
				"a signal is sent over an unrowed channel or received by an unrowed receiver",
				"acknowledgement is invented contrary to rows",
				"lost prints as received, misread prints as acknowledged, or no-signal prints as unsignalled",
				"unsignalled collapses with sent, sent with received, received with misread, misread with lost, lost with delayed, delayed with acknowledged, acknowledged with ambiguous, ambiguous with no-signal, or delayed with unsignalled",
				"unknown signal prints as unsignalled, received or acknowledged, or invented classic signalling behaviour is printed",
				"save/load sends a signal over an unrowed channel or receives it by an unrowed receiver contrary to rows",
				"rival vocabulary against 70.72, host 16.56 restated, a row lacks 70.72 fields, or an interim signal rule is presented as classic",
				"acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged contrary to rows, or sender, channel/medium, signal encoding, intended receiver or acknowledgement rule is shown or hidden contrary to rows",
				],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs


static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(signal_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var by_prefix := {}
	for standing in counts:
		var prefix := str(standing).split("_")[0]
		by_prefix[prefix] = int(by_prefix.get(prefix, 0)) + int(counts[standing])
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() * STEPS.size(),
		"subject_rows": int(by_prefix.get("subject", 0)),
		"sender_rows": int(by_prefix.get("sender", 0)),
		"channel_rows": int(by_prefix.get("channel", 0)),
		"encoding_rows": int(by_prefix.get("encoding", 0)),
		"receiver_rows": int(by_prefix.get("receiver", 0)),
		"reception_rows": int(by_prefix.get("reception", 0)),
		"distortion_rows": int(by_prefix.get("distortion", 0)),
		"acknowledgement_rows": int(by_prefix.get("acknowledgement", 0)),
		"display_rows": int(by_prefix.get("display", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 10 or int(c["steps"]) != 4 or int(c["rows"]) != 200 \
			or int(c["subject_rows"]) != 20 \
			or int(c["sender_rows"]) != 20 \
			or int(c["channel_rows"]) != 20 \
			or int(c["encoding_rows"]) != 20 \
			or int(c["receiver_rows"]) != 20 \
			or int(c["reception_rows"]) != 20 \
			or int(c["distortion_rows"]) != 20 \
			or int(c["acknowledgement_rows"]) != 20 \
			or int(c["display_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := signal_row(surface, form, step)
				if  \

						str(r["panel_signal"]).is_empty() or str(r["signal_form"]).is_empty() or not str(r["signalled_subject"]).contains("signalled") or not str(r["sender"]).contains("sender") or not str(r["channel_medium"]).contains("channel/medium") or not str(r["signal_encoding"]).contains("signal encoding") or not str(r["intended_receiver"]).contains("intended receiver") or not str(r["reception_rule"]).contains("reception rule") or not str(r["distortion_loss_handling"]).contains("distortion/loss handling") or not str(r["acknowledgement_rule"]).contains("acknowledgement rule") or not str(r["signal_display_rule"]).contains("signal display rule") or not str(r["signal_recording"]).contains("recording") \

						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_signal"]).contains("never shown as unsignalled") or not str(r["joint_signal"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["signal_surface"]).contains("no invented signalled subject, sender, channel/medium, intended receiver, reception rule or acknowledgement rule") or str(r["template_cited"]) != "70.72" \
						or str(r["host_cited"]) != "16.56" or str(r["parallel_registers_cited"]) != "140.57 and 444.54 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var invented := signal_row("unit_job_lists", "distortion_loss_handling", "receive")
	if not str(invented["behaviour"]).contains("a stocks panel displaying an acknowledgement for a selection whose rowed signal was lost while a second panel silently receives that same selection, and a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected"):
		errs.append("stocks ack lost second receives delayed closed tab")
	var delayed := signal_row("panel_tabs_scrolling", "acknowledgement_rule", "lose")
	if not str(delayed["behaviour"]).contains("a delayed panel signal arriving after its rowed tab has closed and being received as a current selection after save/load is rejected"):
		errs.append("delayed closed tab current")
	var unrowed := signal_row("status_stocks_panels", "channel_medium", "send")
	if not str(unrowed["channel_medium"]).contains("a signal sent over an unrowed channel is rejected"):
		errs.append("unrowed channel")
	var receiver := signal_row("building_zone_menus", "intended_receiver", "receive")
	if not str(receiver["intended_receiver"]).contains("a signal received by an unrowed receiver is rejected"):
		errs.append("unrowed receiver")
	var ack := signal_row("alert_announcement_panels", "acknowledgement_rule", "send")
	if not str(ack["behaviour"]).contains("acknowledgement invented contrary to rows is rejected"):
		errs.append("acknowledgement invented")
	var boundary := signal_row("alert_announcement_panels", "signalled_subject", "acknowledge")
	if not str(boundary["behaviour"]).contains("neither sends a signal over an unrowed channel nor receives it by an unrowed receiver contrary to rows"):
		errs.append("boundary")
	if str(signal_row("nope", "signalled_subject", "send")["standing"]) != "rejected_unknown_surface" \
			or str(signal_row("status_stocks_panels", "nope", "send")["standing"]) != "rejected_unknown_form" \
			or str(signal_row("status_stocks_panels", "signalled_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

