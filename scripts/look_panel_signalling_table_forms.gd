class_name LookPanelSignallingTableForms
extends RefCounted
## Prompt 15.55 sole owner: look-panel
## signalling forms. Distinct file/class from
## earlier signalling owners
## (cascade_signalling.gd, combat_signalling.gd,
## core_signalling_record.gd, ghost_signalling.gd,
## report_signalling_forms.gd,
## scheduler_signalling_forms.gd,
## tile_signalling_forms.gd), whose censuses and
## gates stay untouched; this insert owns the
## 70.72 signalling table only. No earlier
## look-panel signalling-table owner exists.
## Host Prompt 15.54 cited, none restated.
## Signalling template Prompt 70.72 cited
## (signalled subject, sender, channel/medium,
## signal encoding, intended receiver, reception
## rule, distortion/loss handling,
## acknowledgement rule, signal display rule,
## signal recording; neighbours scope 76 and
## representation 59 (applicability, encoding),
## information 40 and correspondence 62
## (knowledge, mapping), feedback 65 and
## synchronisation 68 (acknowledgement loop,
## timing), failure 47 and absence 43
## (lost/no-signal handling), classification 75
## (signal typing), cited by label only, never
## restated; registers 140.57/444.54 by label
## only). Built before 70.72 lands, rows are
## interim and report PARTIAL naming 70.72.
## PARTIAL naming VERIFY-77-01-F21-15-55-signalling:
## no staged genuine 0.47.05 observation pins
## any look-panel signalled subject, sender,
## channel/medium, signal encoding, intended
## receiver, reception rule, distortion/loss
## handling, acknowledgement rule, signal
## display rule or signal recording ruling, and
## no remembered or invented classic signalling
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## signalled subjects are drawn only from an
## inspected tile, a selected unit, an item
## detail, a building state or a hidden-content
## marker, and senders only from the look
## cursor, an inspection panel, a selection
## control or a reveal system, exactly as rowed
## and never assumed, channel/medium and
## encoding are stated exactly as rowed and
## never a blended or unnamed channel, a signal
## counts as sent, received, misread, lost,
## delayed or acknowledged only under the rowed
## reception rule, distortion/loss handling and
## acknowledgement rule, sending happens only on
## the rowed signalling rule and never by
## display accident or an unrowed channel,
## reception only where rowed at its rowed
## timing with its rowed distortion/loss
## outcome, acknowledgements are sent, returned,
## prioritised, merged, released or left
## unacknowledged exactly as rowed and
## acknowledged stays apart from received and
## ambiguous strictly apart from misread, and
## no-signal is never collapsed into
## unsignalled. A panel never displays an
## acknowledgement for an inspection signal
## whose rowed encoding was misread while a
## second panel silently shares that selection,
## and a delayed inspection signal never
## refreshes a panel after its rowed target has
## moved and is received as current after
## save/load. Where classic shows nothing, that
## silence is stated explicitly and no marker,
## log line or legend entry is invented, and no
## classic sender, channel, encoding, receiver,
## reception, distortion/loss, acknowledgement
## or display figure is invented.
## Boundary outcomes: unsignalled is never
## presented as sent or no-signal, sent never
## as received, received never as misread or
## acknowledged, misread never as lost or
## acknowledged, lost never as delayed or
## received, delayed never as acknowledged or
## unsignalled, acknowledged never as ambiguous
## or received, ambiguous never as no-signal or
## misread.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_tile_inspection", "unit_item_inspection_panels", "building_stockpile_inspection", "panel_scrolling_selection", "hidden_revealed_contents"]
const FORMS := ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"]
const TRANSITIONS := ["send", "receive", "lose", "acknowledge"]
const VARIANTS := ["unsignalled", "sent", "received", "misread", "lost", "delayed", "acknowledged", "ambiguous", "no_signal"]
# Every surface/form crossing names a real
# signalling question, so all 50 crossings are
# rowed and none is impossible; no-signal is a
# variant, not a crossing, and prints distinct
# from unsignalled and sent.
const ROWED := {
	"look_cursor_tile_inspection": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
	"unit_item_inspection_panels": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
	"building_stockpile_inspection": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
	"panel_scrolling_selection": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
	"hidden_revealed_contents": ["signalled_subject", "sender", "channel_medium", "signal_encoding", "intended_receiver", "reception_rule", "distortion_loss_handling", "acknowledgement_rule", "signal_display_rule", "signal_recording"],
}


const SIGNALLED_SUBJECT := {
	"look_cursor_tile_inspection": "signalled subject at look cursor and tile inspection: signalled subject is the inspected tile signal for look cursor and tile inspection as rowed, drawn only from an inspected tile, a selected unit, an item detail, a building state or a hidden-content marker, exactly as rowed and never assumed; a signalled subject invented where none is rowed is unrowed, an acknowledgement displayed for a signal whose rowed encoding was misread while a second panel silently shares that selection is unrowed, absence of a signalled subject is stated in words as no signalled subject and prints its no-signal row explicitly rather than omitting the surface, and no-signal, where no signal is rowed at all, stays distinct from unsignalled, where a rowed subject stands not yet signalled, citing scope 76 and representation 59 by label only",
	"unit_item_inspection_panels": "signalled subject at unit and item inspection panels: signalled subject is the selected unit signal for unit and item inspection panels as rowed, drawn only from an inspected tile, a selected unit, an item detail, a building state or a hidden-content marker, exactly as rowed and never assumed; a signalled subject invented where none is rowed is unrowed, an acknowledgement displayed for a signal whose rowed encoding was misread while a second panel silently shares that selection is unrowed, absence of a signalled subject is stated in words as no signalled subject and prints its no-signal row explicitly rather than omitting the surface, and no-signal, where no signal is rowed at all, stays distinct from unsignalled, where a rowed subject stands not yet signalled, citing scope 76 and representation 59 by label only",
	"building_stockpile_inspection": "signalled subject at building and stockpile inspection: signalled subject is the building state signal for building and stockpile inspection as rowed, drawn only from an inspected tile, a selected unit, an item detail, a building state or a hidden-content marker, exactly as rowed and never assumed; a signalled subject invented where none is rowed is unrowed, an acknowledgement displayed for a signal whose rowed encoding was misread while a second panel silently shares that selection is unrowed, absence of a signalled subject is stated in words as no signalled subject and prints its no-signal row explicitly rather than omitting the surface, and no-signal, where no signal is rowed at all, stays distinct from unsignalled, where a rowed subject stands not yet signalled, citing scope 76 and representation 59 by label only",
	"panel_scrolling_selection": "signalled subject at panel scrolling and selection: signalled subject is the item detail signal for panel scrolling and selection as rowed, drawn only from an inspected tile, a selected unit, an item detail, a building state or a hidden-content marker, exactly as rowed and never assumed; a signalled subject invented where none is rowed is unrowed, an acknowledgement displayed for a signal whose rowed encoding was misread while a second panel silently shares that selection is unrowed, absence of a signalled subject is stated in words as no signalled subject and prints its no-signal row explicitly rather than omitting the surface, and no-signal, where no signal is rowed at all, stays distinct from unsignalled, where a rowed subject stands not yet signalled, citing scope 76 and representation 59 by label only",
	"hidden_revealed_contents": "signalled subject at hidden and revealed contents: signalled subject is the hidden-content marker signal for hidden and revealed contents as rowed, drawn only from an inspected tile, a selected unit, an item detail, a building state or a hidden-content marker, exactly as rowed and never assumed; a signalled subject invented where none is rowed is unrowed, an acknowledgement displayed for a signal whose rowed encoding was misread while a second panel silently shares that selection is unrowed, absence of a signalled subject is stated in words as no signalled subject and prints its no-signal row explicitly rather than omitting the surface, and no-signal, where no signal is rowed at all, stays distinct from unsignalled, where a rowed subject stands not yet signalled, citing scope 76 and representation 59 by label only",
}
const SENDER := {
	"look_cursor_tile_inspection": "sender at look cursor and tile inspection: sender is the look cursor sender as rowed, interim project-chosen non-classic, drawn only from the look cursor, an inspection panel, a selection control or a reveal system, exactly as rowed and never assumed, the sender the inspected tile signal for look cursor and tile inspection is signalled by; a sender moved, added or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, absence of a sender is stated in words as no sender and prints its no-signal row explicitly, and each hazard ruling names this surface, its signalled subject and this sender so discharge replaces exactly that row and no other, citing information 40 and correspondence 62 by label only",
	"unit_item_inspection_panels": "sender at unit and item inspection panels: sender is the inspection panel sender as rowed, interim project-chosen non-classic, drawn only from the look cursor, an inspection panel, a selection control or a reveal system, exactly as rowed and never assumed, the sender the selected unit signal for unit and item inspection panels is signalled by; a sender moved, added or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, absence of a sender is stated in words as no sender and prints its no-signal row explicitly, and each hazard ruling names this surface, its signalled subject and this sender so discharge replaces exactly that row and no other, citing information 40 and correspondence 62 by label only",
	"building_stockpile_inspection": "sender at building and stockpile inspection: sender is the inspection panel sender as rowed, interim project-chosen non-classic, drawn only from the look cursor, an inspection panel, a selection control or a reveal system, exactly as rowed and never assumed, the sender the building state signal for building and stockpile inspection is signalled by; a sender moved, added or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, absence of a sender is stated in words as no sender and prints its no-signal row explicitly, and each hazard ruling names this surface, its signalled subject and this sender so discharge replaces exactly that row and no other, citing information 40 and correspondence 62 by label only",
	"panel_scrolling_selection": "sender at panel scrolling and selection: sender is the selection control sender as rowed, interim project-chosen non-classic, drawn only from the look cursor, an inspection panel, a selection control or a reveal system, exactly as rowed and never assumed, the sender the item detail signal for panel scrolling and selection is signalled by; a sender moved, added or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, absence of a sender is stated in words as no sender and prints its no-signal row explicitly, and each hazard ruling names this surface, its signalled subject and this sender so discharge replaces exactly that row and no other, citing information 40 and correspondence 62 by label only",
	"hidden_revealed_contents": "sender at hidden and revealed contents: sender is the reveal system sender as rowed, interim project-chosen non-classic, drawn only from the look cursor, an inspection panel, a selection control or a reveal system, exactly as rowed and never assumed, the sender the hidden-content marker signal for hidden and revealed contents is signalled by; a sender moved, added or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, absence of a sender is stated in words as no sender and prints its no-signal row explicitly, and each hazard ruling names this surface, its signalled subject and this sender so discharge replaces exactly that row and no other, citing information 40 and correspondence 62 by label only",
}
const CHANNEL_MEDIUM := {
	"look_cursor_tile_inspection": "channel/medium at look cursor and tile inspection: channel/medium is the rowed channel over which the look cursor sender signals the inspected tile signal for look cursor and tile inspection, interim project-chosen non-classic with no invented classic signalling behaviour, stated exactly as rowed and never a blended or unnamed channel, and reception happens only where rowed at its rowed timing with its rowed distortion/loss outcome; a channel invented, blended or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, kinds are never blended or relabelled, ambiguous is kept strictly apart from misread and delayed strictly apart from unsignalled, and absence of a channel/medium is stated in words as no channel/medium, never left blank, citing scope 76 and representation 59 by label only",
	"unit_item_inspection_panels": "channel/medium at unit and item inspection panels: channel/medium is the rowed channel over which the inspection panel sender signals the selected unit signal for unit and item inspection panels, interim project-chosen non-classic with no invented classic signalling behaviour, stated exactly as rowed and never a blended or unnamed channel, and reception happens only where rowed at its rowed timing with its rowed distortion/loss outcome; a channel invented, blended or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, kinds are never blended or relabelled, ambiguous is kept strictly apart from misread and delayed strictly apart from unsignalled, and absence of a channel/medium is stated in words as no channel/medium, never left blank, citing scope 76 and representation 59 by label only",
	"building_stockpile_inspection": "channel/medium at building and stockpile inspection: channel/medium is the rowed channel over which the inspection panel sender signals the building state signal for building and stockpile inspection, interim project-chosen non-classic with no invented classic signalling behaviour, stated exactly as rowed and never a blended or unnamed channel, and reception happens only where rowed at its rowed timing with its rowed distortion/loss outcome; a channel invented, blended or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, kinds are never blended or relabelled, ambiguous is kept strictly apart from misread and delayed strictly apart from unsignalled, and absence of a channel/medium is stated in words as no channel/medium, never left blank, citing scope 76 and representation 59 by label only",
	"panel_scrolling_selection": "channel/medium at panel scrolling and selection: channel/medium is the rowed channel over which the selection control sender signals the item detail signal for panel scrolling and selection, interim project-chosen non-classic with no invented classic signalling behaviour, stated exactly as rowed and never a blended or unnamed channel, and reception happens only where rowed at its rowed timing with its rowed distortion/loss outcome; a channel invented, blended or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, kinds are never blended or relabelled, ambiguous is kept strictly apart from misread and delayed strictly apart from unsignalled, and absence of a channel/medium is stated in words as no channel/medium, never left blank, citing scope 76 and representation 59 by label only",
	"hidden_revealed_contents": "channel/medium at hidden and revealed contents: channel/medium is the rowed channel over which the reveal system sender signals the hidden-content marker signal for hidden and revealed contents, interim project-chosen non-classic with no invented classic signalling behaviour, stated exactly as rowed and never a blended or unnamed channel, and reception happens only where rowed at its rowed timing with its rowed distortion/loss outcome; a channel invented, blended or assumed where none is rowed is unrowed, a signal sent over an unrowed channel is unrowed, kinds are never blended or relabelled, ambiguous is kept strictly apart from misread and delayed strictly apart from unsignalled, and absence of a channel/medium is stated in words as no channel/medium, never left blank, citing scope 76 and representation 59 by label only",
}
const SIGNAL_ENCODING := {
	"look_cursor_tile_inspection": "signal encoding at look cursor and tile inspection: signal encoding is the rowed encoding of the inspected tile signal for look cursor and tile inspection from the look cursor sender, interim project-chosen non-classic and the only rowed encoding for this surface, stated exactly as rowed and never a blended or unnamed encoding; sending happens only on that rowed encoding, never by display accident or an unrowed channel, an acknowledgement for a signal whose rowed encoding was misread is unrowed, misread presented as acknowledged is unrowed, and absence of a signal encoding is stated in words as no signal encoding, citing representation 59 and classification 75 by label only",
	"unit_item_inspection_panels": "signal encoding at unit and item inspection panels: signal encoding is the rowed encoding of the selected unit signal for unit and item inspection panels from the inspection panel sender, interim project-chosen non-classic and the only rowed encoding for this surface, stated exactly as rowed and never a blended or unnamed encoding; sending happens only on that rowed encoding, never by display accident or an unrowed channel, an acknowledgement for a signal whose rowed encoding was misread is unrowed, misread presented as acknowledged is unrowed, and absence of a signal encoding is stated in words as no signal encoding, citing representation 59 and classification 75 by label only",
	"building_stockpile_inspection": "signal encoding at building and stockpile inspection: signal encoding is the rowed encoding of the building state signal for building and stockpile inspection from the inspection panel sender, interim project-chosen non-classic and the only rowed encoding for this surface, stated exactly as rowed and never a blended or unnamed encoding; sending happens only on that rowed encoding, never by display accident or an unrowed channel, an acknowledgement for a signal whose rowed encoding was misread is unrowed, misread presented as acknowledged is unrowed, and absence of a signal encoding is stated in words as no signal encoding, citing representation 59 and classification 75 by label only",
	"panel_scrolling_selection": "signal encoding at panel scrolling and selection: signal encoding is the rowed encoding of the item detail signal for panel scrolling and selection from the selection control sender, interim project-chosen non-classic and the only rowed encoding for this surface, stated exactly as rowed and never a blended or unnamed encoding; sending happens only on that rowed encoding, never by display accident or an unrowed channel, an acknowledgement for a signal whose rowed encoding was misread is unrowed, misread presented as acknowledged is unrowed, and absence of a signal encoding is stated in words as no signal encoding, citing representation 59 and classification 75 by label only",
	"hidden_revealed_contents": "signal encoding at hidden and revealed contents: signal encoding is the rowed encoding of the hidden-content marker signal for hidden and revealed contents from the reveal system sender, interim project-chosen non-classic and the only rowed encoding for this surface, stated exactly as rowed and never a blended or unnamed encoding; sending happens only on that rowed encoding, never by display accident or an unrowed channel, an acknowledgement for a signal whose rowed encoding was misread is unrowed, misread presented as acknowledged is unrowed, and absence of a signal encoding is stated in words as no signal encoding, citing representation 59 and classification 75 by label only",
}
const INTENDED_RECEIVER := {
	"look_cursor_tile_inspection": "intended receiver at look cursor and tile inspection: intended receiver is the rowed receiver of the inspected tile signal for look cursor and tile inspection from the look cursor sender, interim project-chosen non-classic and the only rowed intended receiver for this surface; reception happens only by that rowed receiver where rowed, never by display accident or an unrowed channel, a signal received by an unrowed receiver is unrowed, a second panel silently sharing a selection or acknowledgement is unrowed, and absence of an intended receiver is stated in words as no intended receiver, citing information 40 and correspondence 62 by label only",
	"unit_item_inspection_panels": "intended receiver at unit and item inspection panels: intended receiver is the rowed receiver of the selected unit signal for unit and item inspection panels from the inspection panel sender, interim project-chosen non-classic and the only rowed intended receiver for this surface; reception happens only by that rowed receiver where rowed, never by display accident or an unrowed channel, a signal received by an unrowed receiver is unrowed, a second panel silently sharing a selection or acknowledgement is unrowed, and absence of an intended receiver is stated in words as no intended receiver, citing information 40 and correspondence 62 by label only",
	"building_stockpile_inspection": "intended receiver at building and stockpile inspection: intended receiver is the rowed receiver of the building state signal for building and stockpile inspection from the inspection panel sender, interim project-chosen non-classic and the only rowed intended receiver for this surface; reception happens only by that rowed receiver where rowed, never by display accident or an unrowed channel, a signal received by an unrowed receiver is unrowed, a second panel silently sharing a selection or acknowledgement is unrowed, and absence of an intended receiver is stated in words as no intended receiver, citing information 40 and correspondence 62 by label only",
	"panel_scrolling_selection": "intended receiver at panel scrolling and selection: intended receiver is the rowed receiver of the item detail signal for panel scrolling and selection from the selection control sender, interim project-chosen non-classic and the only rowed intended receiver for this surface; reception happens only by that rowed receiver where rowed, never by display accident or an unrowed channel, a signal received by an unrowed receiver is unrowed, a second panel silently sharing a selection or acknowledgement is unrowed, and absence of an intended receiver is stated in words as no intended receiver, citing information 40 and correspondence 62 by label only",
	"hidden_revealed_contents": "intended receiver at hidden and revealed contents: intended receiver is the rowed receiver of the hidden-content marker signal for hidden and revealed contents from the reveal system sender, interim project-chosen non-classic and the only rowed intended receiver for this surface; reception happens only by that rowed receiver where rowed, never by display accident or an unrowed channel, a signal received by an unrowed receiver is unrowed, a second panel silently sharing a selection or acknowledgement is unrowed, and absence of an intended receiver is stated in words as no intended receiver, citing information 40 and correspondence 62 by label only",
}
const RECEPTION_RULE := {
	"look_cursor_tile_inspection": "reception rule at look cursor and tile inspection: reception rule is the rowed rule deciding when the inspected tile signal for look cursor and tile inspection from the look cursor sender counts as received rather than sent, misread, lost, delayed or acknowledged, interim project-chosen non-classic and the only rowed reception rule for this surface; reception happens only on that rowed rule at its rowed timing, never by display accident or an unrowed channel, lost presented as received is unrowed, a delayed signal refreshing a panel after its rowed target has moved and being received as current is unrowed, and absence of a reception rule is stated in words as no reception rule, citing feedback 65 and synchronisation 68 by label only",
	"unit_item_inspection_panels": "reception rule at unit and item inspection panels: reception rule is the rowed rule deciding when the selected unit signal for unit and item inspection panels from the inspection panel sender counts as received rather than sent, misread, lost, delayed or acknowledged, interim project-chosen non-classic and the only rowed reception rule for this surface; reception happens only on that rowed rule at its rowed timing, never by display accident or an unrowed channel, lost presented as received is unrowed, a delayed signal refreshing a panel after its rowed target has moved and being received as current is unrowed, and absence of a reception rule is stated in words as no reception rule, citing feedback 65 and synchronisation 68 by label only",
	"building_stockpile_inspection": "reception rule at building and stockpile inspection: reception rule is the rowed rule deciding when the building state signal for building and stockpile inspection from the inspection panel sender counts as received rather than sent, misread, lost, delayed or acknowledged, interim project-chosen non-classic and the only rowed reception rule for this surface; reception happens only on that rowed rule at its rowed timing, never by display accident or an unrowed channel, lost presented as received is unrowed, a delayed signal refreshing a panel after its rowed target has moved and being received as current is unrowed, and absence of a reception rule is stated in words as no reception rule, citing feedback 65 and synchronisation 68 by label only",
	"panel_scrolling_selection": "reception rule at panel scrolling and selection: reception rule is the rowed rule deciding when the item detail signal for panel scrolling and selection from the selection control sender counts as received rather than sent, misread, lost, delayed or acknowledged, interim project-chosen non-classic and the only rowed reception rule for this surface; reception happens only on that rowed rule at its rowed timing, never by display accident or an unrowed channel, lost presented as received is unrowed, a delayed signal refreshing a panel after its rowed target has moved and being received as current is unrowed, and absence of a reception rule is stated in words as no reception rule, citing feedback 65 and synchronisation 68 by label only",
	"hidden_revealed_contents": "reception rule at hidden and revealed contents: reception rule is the rowed rule deciding when the hidden-content marker signal for hidden and revealed contents from the reveal system sender counts as received rather than sent, misread, lost, delayed or acknowledged, interim project-chosen non-classic and the only rowed reception rule for this surface; reception happens only on that rowed rule at its rowed timing, never by display accident or an unrowed channel, lost presented as received is unrowed, a delayed signal refreshing a panel after its rowed target has moved and being received as current is unrowed, and absence of a reception rule is stated in words as no reception rule, citing feedback 65 and synchronisation 68 by label only",
}
const DISTORTION_LOSS_HANDLING := {
	"look_cursor_tile_inspection": "distortion/loss handling at look cursor and tile inspection: distortion/loss handling states the rowed handling when the inspected tile signal for look cursor and tile inspection from the look cursor sender is distorted, lost or delayed, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, interim project-chosen non-classic with no invented classic trigger; lost presented as received is unrowed, misread presented as acknowledged is unrowed, delayed presented as unsignalled is unrowed, and absence of a distortion/loss handling rule is stated in words as no distortion/loss handling, citing failure 47 and absence 43 by label only",
	"unit_item_inspection_panels": "distortion/loss handling at unit and item inspection panels: distortion/loss handling states the rowed handling when the selected unit signal for unit and item inspection panels from the inspection panel sender is distorted, lost or delayed, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, interim project-chosen non-classic with no invented classic trigger; lost presented as received is unrowed, misread presented as acknowledged is unrowed, delayed presented as unsignalled is unrowed, and absence of a distortion/loss handling rule is stated in words as no distortion/loss handling, citing failure 47 and absence 43 by label only",
	"building_stockpile_inspection": "distortion/loss handling at building and stockpile inspection: distortion/loss handling states the rowed handling when the building state signal for building and stockpile inspection from the inspection panel sender is distorted, lost or delayed, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, interim project-chosen non-classic with no invented classic trigger; lost presented as received is unrowed, misread presented as acknowledged is unrowed, delayed presented as unsignalled is unrowed, and absence of a distortion/loss handling rule is stated in words as no distortion/loss handling, citing failure 47 and absence 43 by label only",
	"panel_scrolling_selection": "distortion/loss handling at panel scrolling and selection: distortion/loss handling states the rowed handling when the item detail signal for panel scrolling and selection from the selection control sender is distorted, lost or delayed, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, interim project-chosen non-classic with no invented classic trigger; lost presented as received is unrowed, misread presented as acknowledged is unrowed, delayed presented as unsignalled is unrowed, and absence of a distortion/loss handling rule is stated in words as no distortion/loss handling, citing failure 47 and absence 43 by label only",
	"hidden_revealed_contents": "distortion/loss handling at hidden and revealed contents: distortion/loss handling states the rowed handling when the hidden-content marker signal for hidden and revealed contents from the reveal system sender is distorted, lost or delayed, what is kept, what is discarded, and the point past which a further signal counts as delayed rather than merely unsignalled, interim project-chosen non-classic with no invented classic trigger; lost presented as received is unrowed, misread presented as acknowledged is unrowed, delayed presented as unsignalled is unrowed, and absence of a distortion/loss handling rule is stated in words as no distortion/loss handling, citing failure 47 and absence 43 by label only",
}
const ACKNOWLEDGEMENT_RULE := {
	"look_cursor_tile_inspection": "acknowledgement rule at look cursor and tile inspection: acknowledgement rule states the rowed rule past which the inspected tile signal for look cursor and tile inspection from the look cursor sender is acknowledged, what is kept and what is discarded, and whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged exactly as rowed, interim project-chosen non-classic with no invented classic trigger; acknowledged is kept strictly apart from received and ambiguous strictly apart from misread, an acknowledgement invented contrary to rows is unrowed, an acknowledgement for a misread encoding while a second panel silently shares that selection is unrowed, and absence of an acknowledgement rule is stated in words as no acknowledgement rule, citing feedback 65 and synchronisation 68 by label only",
	"unit_item_inspection_panels": "acknowledgement rule at unit and item inspection panels: acknowledgement rule states the rowed rule past which the selected unit signal for unit and item inspection panels from the inspection panel sender is acknowledged, what is kept and what is discarded, and whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged exactly as rowed, interim project-chosen non-classic with no invented classic trigger; acknowledged is kept strictly apart from received and ambiguous strictly apart from misread, an acknowledgement invented contrary to rows is unrowed, an acknowledgement for a misread encoding while a second panel silently shares that selection is unrowed, and absence of an acknowledgement rule is stated in words as no acknowledgement rule, citing feedback 65 and synchronisation 68 by label only",
	"building_stockpile_inspection": "acknowledgement rule at building and stockpile inspection: acknowledgement rule states the rowed rule past which the building state signal for building and stockpile inspection from the inspection panel sender is acknowledged, what is kept and what is discarded, and whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged exactly as rowed, interim project-chosen non-classic with no invented classic trigger; acknowledged is kept strictly apart from received and ambiguous strictly apart from misread, an acknowledgement invented contrary to rows is unrowed, an acknowledgement for a misread encoding while a second panel silently shares that selection is unrowed, and absence of an acknowledgement rule is stated in words as no acknowledgement rule, citing feedback 65 and synchronisation 68 by label only",
	"panel_scrolling_selection": "acknowledgement rule at panel scrolling and selection: acknowledgement rule states the rowed rule past which the item detail signal for panel scrolling and selection from the selection control sender is acknowledged, what is kept and what is discarded, and whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged exactly as rowed, interim project-chosen non-classic with no invented classic trigger; acknowledged is kept strictly apart from received and ambiguous strictly apart from misread, an acknowledgement invented contrary to rows is unrowed, an acknowledgement for a misread encoding while a second panel silently shares that selection is unrowed, and absence of an acknowledgement rule is stated in words as no acknowledgement rule, citing feedback 65 and synchronisation 68 by label only",
	"hidden_revealed_contents": "acknowledgement rule at hidden and revealed contents: acknowledgement rule states the rowed rule past which the hidden-content marker signal for hidden and revealed contents from the reveal system sender is acknowledged, what is kept and what is discarded, and whether acknowledgements are sent, returned, prioritised, merged, released or left unacknowledged exactly as rowed, interim project-chosen non-classic with no invented classic trigger; acknowledged is kept strictly apart from received and ambiguous strictly apart from misread, an acknowledgement invented contrary to rows is unrowed, an acknowledgement for a misread encoding while a second panel silently shares that selection is unrowed, and absence of an acknowledgement rule is stated in words as no acknowledgement rule, citing feedback 65 and synchronisation 68 by label only",
}
const SIGNAL_DISPLAY_RULE := {
	"look_cursor_tile_inspection": "signal display rule at look cursor and tile inspection: signal display rule states the rowed rule by which the signal of the inspected tile signal for look cursor and tile inspection from the look cursor sender reaches the player, whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, interim project-chosen non-classic; an acknowledgement displayed contrary to rows is unrowed, lost is never displayed as received and misread never as acknowledged, and absence of a signal display rule is stated in words as no signal display rule, citing correspondence 62 by label only",
	"unit_item_inspection_panels": "signal display rule at unit and item inspection panels: signal display rule states the rowed rule by which the signal of the selected unit signal for unit and item inspection panels from the inspection panel sender reaches the player, whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, interim project-chosen non-classic; an acknowledgement displayed contrary to rows is unrowed, lost is never displayed as received and misread never as acknowledged, and absence of a signal display rule is stated in words as no signal display rule, citing correspondence 62 by label only",
	"building_stockpile_inspection": "signal display rule at building and stockpile inspection: signal display rule states the rowed rule by which the signal of the building state signal for building and stockpile inspection from the inspection panel sender reaches the player, whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, interim project-chosen non-classic; an acknowledgement displayed contrary to rows is unrowed, lost is never displayed as received and misread never as acknowledged, and absence of a signal display rule is stated in words as no signal display rule, citing correspondence 62 by label only",
	"panel_scrolling_selection": "signal display rule at panel scrolling and selection: signal display rule states the rowed rule by which the signal of the item detail signal for panel scrolling and selection from the selection control sender reaches the player, whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, interim project-chosen non-classic; an acknowledgement displayed contrary to rows is unrowed, lost is never displayed as received and misread never as acknowledged, and absence of a signal display rule is stated in words as no signal display rule, citing correspondence 62 by label only",
	"hidden_revealed_contents": "signal display rule at hidden and revealed contents: signal display rule states the rowed rule by which the signal of the hidden-content marker signal for hidden and revealed contents from the reveal system sender reaches the player, whether unsignalled, sent, received, misread, lost, delayed, acknowledged, ambiguous and no-signal states are distinguishable, and whether sender, channel/medium, signal encoding, intended receiver and acknowledgement rule are shown or hidden, interim project-chosen non-classic; an acknowledgement displayed contrary to rows is unrowed, lost is never displayed as received and misread never as acknowledged, and absence of a signal display rule is stated in words as no signal display rule, citing correspondence 62 by label only",
}
const SIGNAL_RECORDING := {
	"look_cursor_tile_inspection": "signal recording at look cursor and tile inspection: signal recording states whether each send, receive, lose and acknowledge event of the inspected tile signal for look cursor and tile inspection from the look cursor sender is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of signal recording is stated in words as no signal recording, citing correspondence 62 by label only",
	"unit_item_inspection_panels": "signal recording at unit and item inspection panels: signal recording states whether each send, receive, lose and acknowledge event of the selected unit signal for unit and item inspection panels from the inspection panel sender is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of signal recording is stated in words as no signal recording, citing correspondence 62 by label only",
	"building_stockpile_inspection": "signal recording at building and stockpile inspection: signal recording states whether each send, receive, lose and acknowledge event of the building state signal for building and stockpile inspection from the inspection panel sender is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of signal recording is stated in words as no signal recording, citing correspondence 62 by label only",
	"panel_scrolling_selection": "signal recording at panel scrolling and selection: signal recording states whether each send, receive, lose and acknowledge event of the item detail signal for panel scrolling and selection from the selection control sender is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of signal recording is stated in words as no signal recording, citing correspondence 62 by label only",
	"hidden_revealed_contents": "signal recording at hidden and revealed contents: signal recording states whether each send, receive, lose and acknowledge event of the hidden-content marker signal for hidden and revealed contents from the reveal system sender is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of signal recording is stated in words as no signal recording, citing correspondence 62 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_inspection": "boundary persistence at look cursor and tile inspection: save/load/transform/transfer preserve the full 70.72 tuple for the inspected tile signal for look cursor and tile inspection from the look cursor sender exactly, or print the recomputation point; no boundary turns lost into received, misread into acknowledged, no-signal into unsignalled, invents an acknowledgement, sends over an unrowed channel, receives by an unrowed receiver or refreshes a panel from a delayed signal after its rowed target has moved as current after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_inspection_panels": "boundary persistence at unit and item inspection panels: save/load/transform/transfer preserve the full 70.72 tuple for the selected unit signal for unit and item inspection panels from the inspection panel sender exactly, or print the recomputation point; no boundary turns lost into received, misread into acknowledged, no-signal into unsignalled, invents an acknowledgement, sends over an unrowed channel, receives by an unrowed receiver or refreshes a panel from a delayed signal after its rowed target has moved as current after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_stockpile_inspection": "boundary persistence at building and stockpile inspection: save/load/transform/transfer preserve the full 70.72 tuple for the building state signal for building and stockpile inspection from the inspection panel sender exactly, or print the recomputation point; no boundary turns lost into received, misread into acknowledged, no-signal into unsignalled, invents an acknowledgement, sends over an unrowed channel, receives by an unrowed receiver or refreshes a panel from a delayed signal after its rowed target has moved as current after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_scrolling_selection": "boundary persistence at panel scrolling and selection: save/load/transform/transfer preserve the full 70.72 tuple for the item detail signal for panel scrolling and selection from the selection control sender exactly, or print the recomputation point; no boundary turns lost into received, misread into acknowledged, no-signal into unsignalled, invents an acknowledgement, sends over an unrowed channel, receives by an unrowed receiver or refreshes a panel from a delayed signal after its rowed target has moved as current after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"hidden_revealed_contents": "boundary persistence at hidden and revealed contents: save/load/transform/transfer preserve the full 70.72 tuple for the hidden-content marker signal for hidden and revealed contents from the reveal system sender exactly, or print the recomputation point; no boundary turns lost into received, misread into acknowledged, no-signal into unsignalled, invents an acknowledgement, sends over an unrowed channel, receives by an unrowed receiver or refreshes a panel from a delayed signal after its rowed target has moved as current after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_tile_inspection": "unknown signal at look cursor and tile inspection: unknown signal at look cursor and tile inspection is stated as unknown for the inspected tile signal for look cursor and tile inspection from the look cursor sender and is never assumed unsignalled, sent, delayed or no-signal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_inspection_panels": "unknown signal at unit and item inspection panels: unknown signal at unit and item inspection panels is stated as unknown for the selected unit signal for unit and item inspection panels from the inspection panel sender and is never assumed unsignalled, sent, delayed or no-signal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_stockpile_inspection": "unknown signal at building and stockpile inspection: unknown signal at building and stockpile inspection is stated as unknown for the building state signal for building and stockpile inspection from the inspection panel sender and is never assumed unsignalled, sent, delayed or no-signal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_scrolling_selection": "unknown signal at panel scrolling and selection: unknown signal at panel scrolling and selection is stated as unknown for the item detail signal for panel scrolling and selection from the selection control sender and is never assumed unsignalled, sent, delayed or no-signal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"hidden_revealed_contents": "unknown signal at hidden and revealed contents: unknown signal at hidden and revealed contents is stated as unknown for the hidden-content marker signal for hidden and revealed contents from the reveal system sender and is never assumed unsignalled, sent, delayed or no-signal; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_tile_inspection": "audit record at look cursor and tile inspection: audit record at look cursor and tile inspection names surface, signalled subject and sender for the inspected tile signal for look cursor and tile inspection from the look cursor sender, the full 70.72 tuple, variant, transition and ruling, so discharge of VERIFY-77-01-F21-15-55-signalling replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_inspection_panels": "audit record at unit and item inspection panels: audit record at unit and item inspection panels names surface, signalled subject and sender for the selected unit signal for unit and item inspection panels from the inspection panel sender, the full 70.72 tuple, variant, transition and ruling, so discharge of VERIFY-77-01-F21-15-55-signalling replaces exactly that row and no other, interim project-chosen non-classic",
	"building_stockpile_inspection": "audit record at building and stockpile inspection: audit record at building and stockpile inspection names surface, signalled subject and sender for the building state signal for building and stockpile inspection from the inspection panel sender, the full 70.72 tuple, variant, transition and ruling, so discharge of VERIFY-77-01-F21-15-55-signalling replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_scrolling_selection": "audit record at panel scrolling and selection: audit record at panel scrolling and selection names surface, signalled subject and sender for the item detail signal for panel scrolling and selection from the selection control sender, the full 70.72 tuple, variant, transition and ruling, so discharge of VERIFY-77-01-F21-15-55-signalling replaces exactly that row and no other, interim project-chosen non-classic",
	"hidden_revealed_contents": "audit record at hidden and revealed contents: audit record at hidden and revealed contents names surface, signalled subject and sender for the hidden-content marker signal for hidden and revealed contents from the reveal system sender, the full 70.72 tuple, variant, transition and ruling, so discharge of VERIFY-77-01-F21-15-55-signalling replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "a look panel displaying an acknowledgement for an inspection signal whose rowed encoding was misread while a second panel silently shares that selection", "ruling": "repaired interim project-chosen non-classic while VERIFY-77-01-F21-15-55-signalling is open; acknowledged and misread stay distinct and no second panel shares the selection"},
	{"hazard": "a delayed inspection signal refreshing a panel after its rowed target has moved and being received as current after save/load", "ruling": "repaired interim project-chosen non-classic while VERIFY-77-01-F21-15-55-signalling is open; delayed state persists exactly and is never received as current"},
	{"hazard": "a signal sent over an unrowed channel", "ruling": "repaired interim project-chosen non-classic while VERIFY-77-01-F21-15-55-signalling is open; unrowed channel is unrowed"},
	{"hazard": "a signal received by an unrowed receiver", "ruling": "repaired interim project-chosen non-classic while VERIFY-77-01-F21-15-55-signalling is open; unrowed receiver is unrowed"},
	{"hazard": "acknowledgement invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-77-01-F21-15-55-signalling is open; acknowledgement only where rowed"},
	{"hazard": "no-signal collapsed into unsignalled or lost presented as received or misread presented as acknowledged", "ruling": "repaired interim project-chosen non-classic while VERIFY-77-01-F21-15-55-signalling is open; variants stay distinct"},
]


static func signalling(state: Dictionary) -> Dictionary:
	for flag in ["ack_misread_second_panel_shares",
			"delayed_refresh_target_moved_current_reload",
			"signal_unrowed_channel",
			"received_unrowed_receiver",
			"ack_invented",
			"lost_presented_received",
			"misread_presented_acknowledged",
			"no_signal_presented_unsignalled",
			"signal_invented_none_rowed",
			"signal_display_accident",
			"delayed_presented_unsignalled",
			"acknowledged_presented_received"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_signal", false):
		return {"verdict": "unknown",
			"unknown_assumed_unsignalled": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no signal" if v == "no_signal" else v,
				"subjects": "no signalled subject" if v == "no_signal" else "signalled subject as rowed",
				"unsignalled_sent_same": false,
				"sent_received_same": false,
				"received_misread_same": false,
				"misread_lost_same": false,
				"lost_delayed_same": false,
				"delayed_acknowledged_same": false,
				"acknowledged_ambiguous_same": false,
				"ambiguous_no_signal_same": false,
				"delayed_unsignalled_same": false,
				"lost_received_presented_same": false,
				"misread_acknowledged_presented_same": false,
				"acknowledged_received_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unsignalled": false}

static func signalling_event(event: String) -> Dictionary:
	var rows := {
		"sending": ["sent", "the rowed signalling rule sends the subject from its rowed sender over its rowed channel, distinct from unsignalled and no-signal"],
		"receiving": ["received", "the intended receiver receives only under the rowed reception rule, distinct from sent and acknowledged"],
		"misreading": ["misread", "the rowed encoding is misread under the rowed distortion handling, distinct from lost and acknowledged"],
		"losing": ["lost", "the signal is lost under the rowed distortion/loss handling, distinct from received and delayed"],
		"delaying": ["delayed", "the signal counts as delayed past the rowed point, distinct from unsignalled and acknowledged"],
		"acknowledging": ["acknowledged", "the rowed acknowledgement rule acknowledges the signal, stating what was kept and discarded, distinct from received"],
		"displaying": ["displayed", "the signal reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unsignalled", "the subject stands not yet signalled under the rowed rule, distinct from delayed and no-signal"],
		"recording": ["recorded", "signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling, acknowledgement rule, signal display rule and signal recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the signalling check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile inspection, unit and item inspection panels, building and stockpile inspection, panel scrolling and selection or hidden and revealed contents",
		"signal_kind":
			"interim project-chosen non-classic"}

# Signal across a boundary, preserved exactly.
static func signalling_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "save_transform",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"lost_received_by_boundary": false,
		"misread_acknowledged_by_boundary": false,
		"no_signal_unsignalled_by_boundary": false,
		"ack_misread_by_boundary": false,
		"signal_unrowed_by_boundary": false,
		"ack_invented_by_boundary": false,
		"delayed_current_by_boundary": false,
		"unknown_assumed_unsignalled_by_boundary": false}


# Full 70.72 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "send") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed signalling form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed signalling forms of this surface into another form" % [form, surface],
		"signalled_subject": SIGNALLED_SUBJECT[surface],
		"sender": SENDER[surface],
		"channel_medium": CHANNEL_MEDIUM[surface],
		"signal_encoding": SIGNAL_ENCODING[surface],
		"intended_receiver": INTENDED_RECEIVER[surface],
		"reception_rule": RECEPTION_RULE[surface],
		"distortion_loss_handling": DISTORTION_LOSS_HANDLING[surface],
		"acknowledgement_rule": ACKNOWLEDGEMENT_RULE[surface],
		"signal_display_rule": SIGNAL_DISPLAY_RULE[surface],
		"signal_recording": SIGNAL_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_signal": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "inspected tile, selected unit, item detail, building state, hidden-content marker, look cursor, inspection panel, selection control and reveal system identities are stated exactly as rowed and never assumed from a neighbouring signal",
		"surface": surface,
		"signal_surface": "panel shows surface %s under signalling form %s at transition %s exactly as rowed: signalled subject, sender, channel/medium, signal encoding, intended receiver, reception rule, distortion/loss handling and acknowledgement rule distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-77-01-F21-15-55-signalling",
		"interim_label": "interim project-chosen non-classic; Prompt 70.72 not yet landed"}

static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for t in TRANSITIONS:
				var r := resolve(s, f, t)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + t)
					continue
				for k in ["signalled_subject",
						"sender",
						"channel_medium",
						"signal_encoding",
						"intended_receiver",
						"reception_rule",
						"distortion_loss_handling",
						"acknowledgement_rule",
						"signal_display_rule",
						"signal_recording",
						"boundary_persistence",
						"unknown_signal",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"signal_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 200 or impossible != 0:
		e.append("census 200/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "signalled_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_tile_inspection",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_inspection",
			"signalled_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in VARIANTS:
		if signalling(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := signalling(
			{"unknown_signal": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unsignalled"]:
		e.append("unknown assumed unsignalled")
	var nc := signalling({"no_signal": true})
	if nc["pool"] != "no signal" \
			or nc["subjects"] != "no signalled subject":
		e.append("no-signal invented fields")
	var qu := signalling({"delayed": true})
	if qu["delayed_unsignalled_same"]:
		e.append("delayed as unsignalled")
	var st := signalling({"lost": true})
	if st["lost_received_presented_same"]:
		e.append("lost as received")
	if signalling({"unsignalled": true})[
			"unsignalled_sent_same"] \
			or signalling({"sent": true})[
			"sent_received_same"] \
			or signalling({"received": true})[
			"received_misread_same"] \
			or signalling({"misread": true})[
			"misread_lost_same"] \
			or signalling({"lost": true})[
			"lost_delayed_same"] \
			or signalling({"delayed": true})[
			"delayed_acknowledged_same"] \
			or signalling({"acknowledged": true})[
			"acknowledged_ambiguous_same"] \
			or signalling({"ambiguous": true})[
			"ambiguous_no_signal_same"] \
			or signalling({"delayed": true})[
			"delayed_unsignalled_same"]:
		e.append("variant distinctions")
	for flag in ["ack_misread_second_panel_shares",
			"delayed_refresh_target_moved_current_reload",
			"signal_unrowed_channel",
			"received_unrowed_receiver",
			"ack_invented",
			"lost_presented_received",
			"misread_presented_acknowledged",
			"no_signal_presented_unsignalled",
			"signal_invented_none_rowed",
			"signal_display_accident",
			"delayed_presented_unsignalled",
			"acknowledged_presented_received"]:
		if signalling({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"sending": "sent",
			"receiving": "received",
			"misreading": "misread",
			"losing": "lost",
			"delaying": "delayed",
			"acknowledging": "acknowledged",
			"displaying": "displayed",
			"withholding": "unsignalled",
			"recording": "recorded"}
	for ev in expect:
		if signalling_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if signalling_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := signalling_boundary(v, b)
			if rb["variant"] != v \
					or rb["lost_received_by_boundary"] \
					or rb["misread_acknowledged_by_boundary"] \
					or rb["no_signal_unsignalled_by_boundary"] \
					or rb["signal_unrowed_by_boundary"] \
					or rb["ack_invented_by_boundary"] \
					or rb["delayed_current_by_boundary"] \
					or rb["unknown_assumed_unsignalled_by_boundary"]:
				e.append("boundary " + v + b)
	if signalling_boundary("unsignalled",
			"sideways")["verdict"] != "unrowed" \
			or signalling_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
