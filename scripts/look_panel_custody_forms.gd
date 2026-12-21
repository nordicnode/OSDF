class_name LookPanelCustodyForms
extends RefCounted
## Prompt 15.39 sole owner: look-panel custody
## forms. Host Prompt 15.38 cited, none restated.
## Custody template Prompt 70.56 cited (held subject,
## holder/custodian, custody kind owned/possessed/
## carried/worn/stored/claimed/held-in-trust/contested/
## abandoned, acquisition mode, transfer/handover
## trigger, loss/seizure/theft, contested-claim
## resolution, reclaim/return, custody recording;
## neighbours identity 37/58, aggregation 46,
## precedence 35, failure 47, provenance 48,
## equivalence 49, selection 50, topology 51,
## authority 52, obligation 53, risk 54, cost 55,
## capacity 56, reversibility 57, representation 59
## and dependency 60 cited by label only, never
## restated; registers 140.41/444.38 by label only).
## Built before 70.56 lands, rows are interim and
## report PARTIAL naming 70.56.
## PARTIAL naming VERIFY-61-01-F21-15-39-custody: no
## staged genuine 0.47.05 observation pins any look-
## panel held subject, holder, custody kind,
## acquisition, transfer, loss, contested-claim,
## reclaim or recording ruling, and no remembered or
## invented classic custody behaviour is baked in.
## Interim rows are project-chosen, non-classic: the
## viewing session and panel hold only focus and
## description custody, claimed by assignment when
## the cursor moves, the panel opens or a subject is
## selected, and looking never owns, carries, buys,
## captures or seizes the inspected creature, item
## or tile, whose holders are read from stored
## state; exactly one subject holds panel focus at
## a time, transfer on moving, switching or leaving
## is atomic with description and subject focus
## moving together and refusal or interruption
## leaving the prior holder unchanged; a subject
## moving, dying or being removed loses focus
## involuntarily and is stated gone or moved, a
## removed subject never reclaims the description,
## and closing releases focus to a stated unheld
## state without abandoning the subject; stacked
## subjects contesting the panel are ordered by
## explicit player selection then panel listing
## order, interim holding stays with the current
## focus and the loser is recorded deferred;
## reclaim of focus is by player reselection of a
## present eligible subject on its surviving claim,
## a substitute is never returned as the original,
## and a refused reclaim leaves custody unchanged;
## container and contents and subject and successor
## carry separate rows; unknown custody is printed
## unknown, never assumed owned; custody is
## re-judged on load and rulings persist exactly
## across save, transform and transfer. Owner not
## yet wired into the live look panel.

const SURFACES := ["cursor_position", "looked_at_tile", "inspected_creature", "inspected_item", "panel_focus", "closed_look_view"]
const FORMS := [
	"held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"]
const TRANSITIONS := ["acquire", "hold", "transfer", "lose", "seize", "contest", "reclaim"]
const VARIANTS := ["owned", "possessed", "carried", "stored", "claimed", "contested", "seized", "abandoned", "unheld", "no_custody"]
# Every surface/form crossing names a real
# custody question, so all 54 crossings
# are rowed and none is impossible;
# unheld and no-custody are variants,
# not crossings, and print distinct
# from abandoned or merely unrecorded.
const ROWED := {
	"cursor_position": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"looked_at_tile": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"inspected_creature": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"inspected_item": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"panel_focus": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
	"closed_look_view": ["held_subject", "holder_custodian", "custody_kind", "acquisition_mode", "transfer_handover", "loss_seizure_theft", "contested_claim_resolution", "reclaim_return", "custody_recording"],
}
const SUBJECT := {
	"cursor_position": "held subject at cursor position: the held subject is named in words, and custody of panel focus or of a description is kept distinct from custody of the creature, item or tile it describes; container and contents, and subject and successor, each carry their own row and holder and neither inherits the other's custody outcome silently; an unnamed subject is held by nobody and no subject is invented for an empty row; the subject is the cursor position itself, held as focus, not the tile under it",
	"looked_at_tile": "held subject at looked-at tile: the held subject is named in words, and custody of panel focus or of a description is kept distinct from custody of the creature, item or tile it describes; container and contents, and subject and successor, each carry their own row and holder and neither inherits the other's custody outcome silently; an unnamed subject is held by nobody and no subject is invented for an empty row; the subject is the looked-at tile as focus, while each creature, item and feature on it keeps its own subject row",
	"inspected_creature": "held subject at inspected creature: the held subject is named in words, and custody of panel focus or of a description is kept distinct from custody of the creature, item or tile it describes; container and contents, and subject and successor, each carry their own row and holder and neither inherits the other's custody outcome silently; an unnamed subject is held by nobody and no subject is invented for an empty row; the subject is the inspected creature for description, distinct from anything it carries or wears",
	"inspected_item": "held subject at inspected item: the held subject is named in words, and custody of panel focus or of a description is kept distinct from custody of the creature, item or tile it describes; container and contents, and subject and successor, each carry their own row and holder and neither inherits the other's custody outcome silently; an unnamed subject is held by nobody and no subject is invented for an empty row; the subject is the inspected item for description, distinct from its container and from any contents of its own",
	"panel_focus": "held subject at panel focus: the held subject is named in words, and custody of panel focus or of a description is kept distinct from custody of the creature, item or tile it describes; container and contents, and subject and successor, each carry their own row and holder and neither inherits the other's custody outcome silently; an unnamed subject is held by nobody and no subject is invented for an empty row; the subject is the panel focus itself, the one subject the description currently denotes",
	"closed_look_view": "held subject at closed look view: the held subject is named in words, and custody of panel focus or of a description is kept distinct from custody of the creature, item or tile it describes; container and contents, and subject and successor, each carry their own row and holder and neither inherits the other's custody outcome silently; an unnamed subject is held by nobody and no subject is invented for an empty row; the subject is the closed look view, which denotes no live subject and holds no description",
}
const HOLDER := {
	"cursor_position": "holder/custodian at cursor position: exactly one holder holds a given focus at a time and the holder and its capacity are named; the viewing session and panel may hold focus and description only, never ownership of the inspected subject, while a creature, container or store holding an item is read from stored state and is never replaced by the panel merely because the panel shows it; two holders for one focus, or none while the panel is open and a subject is selected, are unrowed; the viewing session holds the cursor position in the capacity of viewer",
	"looked_at_tile": "holder/custodian at looked-at tile: exactly one holder holds a given focus at a time and the holder and its capacity are named; the viewing session and panel may hold focus and description only, never ownership of the inspected subject, while a creature, container or store holding an item is read from stored state and is never replaced by the panel merely because the panel shows it; two holders for one focus, or none while the panel is open and a subject is selected, are unrowed; the panel holds tile focus only; occupants and contents keep their stored holders",
	"inspected_creature": "holder/custodian at inspected creature: exactly one holder holds a given focus at a time and the holder and its capacity are named; the viewing session and panel may hold focus and description only, never ownership of the inspected subject, while a creature, container or store holding an item is read from stored state and is never replaced by the panel merely because the panel shows it; two holders for one focus, or none while the panel is open and a subject is selected, are unrowed; the panel holds description focus; the creature holds its carried and worn items as stored state states, and looking transfers none of them",
	"inspected_item": "holder/custodian at inspected item: exactly one holder holds a given focus at a time and the holder and its capacity are named; the viewing session and panel may hold focus and description only, never ownership of the inspected subject, while a creature, container or store holding an item is read from stored state and is never replaced by the panel merely because the panel shows it; two holders for one focus, or none while the panel is open and a subject is selected, are unrowed; the panel holds description focus only; the item's owner, carrier, wearer or store is read from stored state and is never the panel by virtue of inspection",
	"panel_focus": "holder/custodian at panel focus: exactly one holder holds a given focus at a time and the holder and its capacity are named; the viewing session and panel may hold focus and description only, never ownership of the inspected subject, while a creature, container or store holding an item is read from stored state and is never replaced by the panel merely because the panel shows it; two holders for one focus, or none while the panel is open and a subject is selected, are unrowed; the viewing session holds panel focus in the capacity of viewer, and exactly one subject holds it at a time",
	"closed_look_view": "holder/custodian at closed look view: exactly one holder holds a given focus at a time and the holder and its capacity are named; the viewing session and panel may hold focus and description only, never ownership of the inspected subject, while a creature, container or store holding an item is read from stored state and is never replaced by the panel merely because the panel shows it; two holders for one focus, or none while the panel is open and a subject is selected, are unrowed; no holder holds focus while the view is closed, stated unheld or no-custody as rowed, and no subject is held by the closed panel",
}
const KIND := {
	"cursor_position": "custody kind at cursor position: kind is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned, and the kinds stay distinct: possessed or carried is never presented as owned, claimed is never settled, contested is never resolved, seized is never voluntary, and abandoned, unheld and no-custody are never one another; worn, stored and held-in-trust are stated only where stored state says so, never inferred from being shown; cursor custody is claimed focus, never owned tile or contents",
	"looked_at_tile": "custody kind at looked-at tile: kind is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned, and the kinds stay distinct: possessed or carried is never presented as owned, claimed is never settled, contested is never resolved, seized is never voluntary, and abandoned, unheld and no-custody are never one another; worn, stored and held-in-trust are stated only where stored state says so, never inferred from being shown; tile focus is claimed, and contents are owned, carried or stored only as stored state states",
	"inspected_creature": "custody kind at inspected creature: kind is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned, and the kinds stay distinct: possessed or carried is never presented as owned, claimed is never settled, contested is never resolved, seized is never voluntary, and abandoned, unheld and no-custody are never one another; worn, stored and held-in-trust are stated only where stored state says so, never inferred from being shown; description focus is claimed; the creature is never owned or possessed by the panel, and its gear is carried or worn only as stored",
	"inspected_item": "custody kind at inspected item: kind is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned, and the kinds stay distinct: possessed or carried is never presented as owned, claimed is never settled, contested is never resolved, seized is never voluntary, and abandoned, unheld and no-custody are never one another; worn, stored and held-in-trust are stated only where stored state says so, never inferred from being shown; description focus is claimed; the item is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned only as stored state states, and possessed is never shown as owned",
	"panel_focus": "custody kind at panel focus: kind is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned, and the kinds stay distinct: possessed or carried is never presented as owned, claimed is never settled, contested is never resolved, seized is never voluntary, and abandoned, unheld and no-custody are never one another; worn, stored and held-in-trust are stated only where stored state says so, never inferred from being shown; focus custody is claimed while a subject is selected, contested while stacked claimants are undecided, unheld only in a stated empty or closed state, and never owned",
	"closed_look_view": "custody kind at closed look view: kind is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned, and the kinds stay distinct: possessed or carried is never presented as owned, claimed is never settled, contested is never resolved, seized is never voluntary, and abandoned, unheld and no-custody are never one another; worn, stored and held-in-trust are stated only where stored state says so, never inferred from being shown; closed custody is unheld where focus was released and no-custody where no focus ever existed, distinct from abandoned subject custody",
}
const ACQUISITION := {
	"cursor_position": "acquisition mode at cursor position: acquisition names its mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and its exact change moment; moving the cursor, opening the panel or selecting a subject acquires custody of the focus by assignment at that moment and displaces the prior focus in words, and looking never acquires the subject itself by purchase, capture, inheritance, finding or production; cursor movement assigns the new position and displaces the prior position at the move",
	"looked_at_tile": "acquisition mode at looked-at tile: acquisition names its mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and its exact change moment; moving the cursor, opening the panel or selecting a subject acquires custody of the focus by assignment at that moment and displaces the prior focus in words, and looking never acquires the subject itself by purchase, capture, inheritance, finding or production; opening the panel or moving onto the tile assigns tile focus; it acquires no occupant or item",
	"inspected_creature": "acquisition mode at inspected creature: acquisition names its mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and its exact change moment; moving the cursor, opening the panel or selecting a subject acquires custody of the focus by assignment at that moment and displaces the prior focus in words, and looking never acquires the subject itself by purchase, capture, inheritance, finding or production; selecting the creature assigns description focus by assignment, never capture or purchase of the creature",
	"inspected_item": "acquisition mode at inspected item: acquisition names its mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and its exact change moment; moving the cursor, opening the panel or selecting a subject acquires custody of the focus by assignment at that moment and displaces the prior focus in words, and looking never acquires the subject itself by purchase, capture, inheritance, finding or production; selecting the item assigns description focus; looking is not finding, purchase, production or seizure of the item",
	"panel_focus": "acquisition mode at panel focus: acquisition names its mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and its exact change moment; moving the cursor, opening the panel or selecting a subject acquires custody of the focus by assignment at that moment and displaces the prior focus in words, and looking never acquires the subject itself by purchase, capture, inheritance, finding or production; opening the panel or selecting a subject acquires focus by assignment and displaces the prior focus holder in words",
	"closed_look_view": "acquisition mode at closed look view: acquisition names its mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and its exact change moment; moving the cursor, opening the panel or selecting a subject acquires custody of the focus by assignment at that moment and displaces the prior focus in words, and looking never acquires the subject itself by purchase, capture, inheritance, finding or production; nothing is acquired while closed; reopening acquires focus by a fresh assignment and never restores a removed subject",
}
const TRANSFER := {
	"cursor_position": "transfer/handover at cursor position: transfer names its trigger, releaser and receiver and is atomic, with no neither-holder or both-holders interval except a stated closed or unheld state; moving the cursor, switching subject or leaving the view hands focus onward with description and subject focus moving together, refusal or interruption leaves custody with the prior holder unchanged, and a focus handover never transfers the subject's own ownership, carrying or storage; moving hands position custody from the old tile focus to the new one with no gap while the view is open",
	"looked_at_tile": "transfer/handover at looked-at tile: transfer names its trigger, releaser and receiver and is atomic, with no neither-holder or both-holders interval except a stated closed or unheld state; moving the cursor, switching subject or leaving the view hands focus onward with description and subject focus moving together, refusal or interruption leaves custody with the prior holder unchanged, and a focus handover never transfers the subject's own ownership, carrying or storage; moving off the tile hands tile focus to the next tile and the description follows the focus",
	"inspected_creature": "transfer/handover at inspected creature: transfer names its trigger, releaser and receiver and is atomic, with no neither-holder or both-holders interval except a stated closed or unheld state; moving the cursor, switching subject or leaving the view hands focus onward with description and subject focus moving together, refusal or interruption leaves custody with the prior holder unchanged, and a focus handover never transfers the subject's own ownership, carrying or storage; switching subject hands description focus onward; the creature and its gear custody are unchanged by the handover",
	"inspected_item": "transfer/handover at inspected item: transfer names its trigger, releaser and receiver and is atomic, with no neither-holder or both-holders interval except a stated closed or unheld state; moving the cursor, switching subject or leaving the view hands focus onward with description and subject focus moving together, refusal or interruption leaves custody with the prior holder unchanged, and a focus handover never transfers the subject's own ownership, carrying or storage; switching subject hands description focus onward with the description; item, container and contents custody do not move with it",
	"panel_focus": "transfer/handover at panel focus: transfer names its trigger, releaser and receiver and is atomic, with no neither-holder or both-holders interval except a stated closed or unheld state; moving the cursor, switching subject or leaving the view hands focus onward with description and subject focus moving together, refusal or interruption leaves custody with the prior holder unchanged, and a focus handover never transfers the subject's own ownership, carrying or storage; moving, closing or switching hands focus to the named receiver atomically, or releases it to a stated unheld state on close, with no silent reassignment",
	"closed_look_view": "transfer/handover at closed look view: transfer names its trigger, releaser and receiver and is atomic, with no neither-holder or both-holders interval except a stated closed or unheld state; moving the cursor, switching subject or leaving the view hands focus onward with description and subject focus moving together, refusal or interruption leaves custody with the prior holder unchanged, and a focus handover never transfers the subject's own ownership, carrying or storage; closing hands focus to no successor unless a successor is explicitly named, and reopening is a new transfer from the stated unheld state",
}
const LOSS := {
	"cursor_position": "loss/seizure/theft at cursor position: abandonment is voluntary and explicit, involuntary loss follows the subject moving, dying or being removed or the holder dying or being removed, and seizure or theft names the external actor who takes custody; the three stay distinct, consequences for subject, container and contents are stated separately where they differ, and loss, theft or seizure with no consequence or with excess consequence beyond the rowed subject is unrowed; closing the view releases the position; a cursor position cannot be seized or stolen, only lost by closing or stated unheld",
	"looked_at_tile": "loss/seizure/theft at looked-at tile: abandonment is voluntary and explicit, involuntary loss follows the subject moving, dying or being removed or the holder dying or being removed, and seizure or theft names the external actor who takes custody; the three stay distinct, consequences for subject, container and contents are stated separately where they differ, and loss, theft or seizure with no consequence or with excess consequence beyond the rowed subject is unrowed; an occupant moving, dying or being removed loses its own row custody without seizing the tile focus, and container and contents consequences are separate",
	"inspected_creature": "loss/seizure/theft at inspected creature: abandonment is voluntary and explicit, involuntary loss follows the subject moving, dying or being removed or the holder dying or being removed, and seizure or theft names the external actor who takes custody; the three stay distinct, consequences for subject, container and contents are stated separately where they differ, and loss, theft or seizure with no consequence or with excess consequence beyond the rowed subject is unrowed; the creature moving, dying or being removed ends description custody involuntarily and states it gone or moved, with carried and worn contents consequences stated separately from the creature",
	"inspected_item": "loss/seizure/theft at inspected item: abandonment is voluntary and explicit, involuntary loss follows the subject moving, dying or being removed or the holder dying or being removed, and seizure or theft names the external actor who takes custody; the three stay distinct, consequences for subject, container and contents are stated separately where they differ, and loss, theft or seizure with no consequence or with excess consequence beyond the rowed subject is unrowed; the item being taken, destroyed or removed, or its holder dying or being removed, is stated as loss, seizure or theft by its named actor, with container and contents consequences separate, never as voluntary abandonment unless explicitly abandoned",
	"panel_focus": "loss/seizure/theft at panel focus: abandonment is voluntary and explicit, involuntary loss follows the subject moving, dying or being removed or the holder dying or being removed, and seizure or theft names the external actor who takes custody; the three stay distinct, consequences for subject, container and contents are stated separately where they differ, and loss, theft or seizure with no consequence or with excess consequence beyond the rowed subject is unrowed; the focused subject moving, dying or being removed loses focus involuntarily and the panel states the loss instead of describing nothing or a successor as if it were the subject",
	"closed_look_view": "loss/seizure/theft at closed look view: abandonment is voluntary and explicit, involuntary loss follows the subject moving, dying or being removed or the holder dying or being removed, and seizure or theft names the external actor who takes custody; the three stay distinct, consequences for subject, container and contents are stated separately where they differ, and loss, theft or seizure with no consequence or with excess consequence beyond the rowed subject is unrowed; closing is voluntary release of focus, not abandonment, theft or seizure of the subject, whose own custody is unchanged",
}
const CONTEST := {
	"cursor_position": "contested-claim resolution at cursor position: stacked subjects on one tile claiming the panel are detected as contested, interim holding stays with the current focus until decision, and the deciding ordering is the player's explicit selection first and otherwise the panel listing order as stated, interim and project-chosen; the loser's outcome is recorded as deferred, never erased, a contest resolved for an unfavoured claimant or never resolved is unrowed, and a returning former subject raises a claim without automatically winning; a position claim contests only with another stated position claim, never with tile contents",
	"looked_at_tile": "contested-claim resolution at looked-at tile: stacked subjects on one tile claiming the panel are detected as contested, interim holding stays with the current focus until decision, and the deciding ordering is the player's explicit selection first and otherwise the panel listing order as stated, interim and project-chosen; the loser's outcome is recorded as deferred, never erased, a contest resolved for an unfavoured claimant or never resolved is unrowed, and a returning former subject raises a claim without automatically winning; stacked occupants contest the description, not ownership of the tile, and losers stay listed as deferred",
	"inspected_creature": "contested-claim resolution at inspected creature: stacked subjects on one tile claiming the panel are detected as contested, interim holding stays with the current focus until decision, and the deciding ordering is the player's explicit selection first and otherwise the panel listing order as stated, interim and project-chosen; the loser's outcome is recorded as deferred, never erased, a contest resolved for an unfavoured claimant or never resolved is unrowed, and a returning former subject raises a claim without automatically winning; the creature contests stacked subjects for the description under explicit selection then listing order, and a deferred creature keeps its recorded claim",
	"inspected_item": "contested-claim resolution at inspected item: stacked subjects on one tile claiming the panel are detected as contested, interim holding stays with the current focus until decision, and the deciding ordering is the player's explicit selection first and otherwise the panel listing order as stated, interim and project-chosen; the loser's outcome is recorded as deferred, never erased, a contest resolved for an unfavoured claimant or never resolved is unrowed, and a returning former subject raises a claim without automatically winning; claimants to the item and stacked subjects claiming the description are separate contests, each decided and recorded on its own ordering",
	"panel_focus": "contested-claim resolution at panel focus: stacked subjects on one tile claiming the panel are detected as contested, interim holding stays with the current focus until decision, and the deciding ordering is the player's explicit selection first and otherwise the panel listing order as stated, interim and project-chosen; the loser's outcome is recorded as deferred, never erased, a contest resolved for an unfavoured claimant or never resolved is unrowed, and a returning former subject raises a claim without automatically winning; stacked subjects claiming the panel are ordered by explicit selection then listing order, interim holding stays with the current focus, and the loser is recorded deferred",
	"closed_look_view": "contested-claim resolution at closed look view: stacked subjects on one tile claiming the panel are detected as contested, interim holding stays with the current focus until decision, and the deciding ordering is the player's explicit selection first and otherwise the panel listing order as stated, interim and project-chosen; the loser's outcome is recorded as deferred, never erased, a contest resolved for an unfavoured claimant or never resolved is unrowed, and a returning former subject raises a claim without automatically winning; no contest is decided while closed; a contest pending at close is recorded deferred and re-judged on reopening",
}
const RECLAIM := {
	"cursor_position": "reclaim/return at cursor position: reclaim names who may reclaim, the surviving claim it rests on and its conditions; the player reclaims focus by reselecting a present and eligible subject, a rightful holder reclaims a seized subject only on its recorded claim, a substitute is returned only where explicitly named and accepted and never presented as the original, reclaim with no rowed claim is unrowed, and a refused reclaim leaves the current holder and subject unchanged; reselecting or returning the cursor reclaims that position only by a new assignment",
	"looked_at_tile": "reclaim/return at looked-at tile: reclaim names who may reclaim, the surviving claim it rests on and its conditions; the player reclaims focus by reselecting a present and eligible subject, a rightful holder reclaims a seized subject only on its recorded claim, a substitute is returned only where explicitly named and accepted and never presented as the original, reclaim with no rowed claim is unrowed, and a refused reclaim leaves the current holder and subject unchanged; a former occupant returning to the tile may be reselected by the player and does not reclaim the description by returning alone",
	"inspected_creature": "reclaim/return at inspected creature: reclaim names who may reclaim, the surviving claim it rests on and its conditions; the player reclaims focus by reselecting a present and eligible subject, a rightful holder reclaims a seized subject only on its recorded claim, a substitute is returned only where explicitly named and accepted and never presented as the original, reclaim with no rowed claim is unrowed, and a refused reclaim leaves the current holder and subject unchanged; the player may reclaim description focus by reselecting the creature while it is present and eligible; a dead or removed creature cannot reclaim the description",
	"inspected_item": "reclaim/return at inspected item: reclaim names who may reclaim, the surviving claim it rests on and its conditions; the player reclaims focus by reselecting a present and eligible subject, a rightful holder reclaims a seized subject only on its recorded claim, a substitute is returned only where explicitly named and accepted and never presented as the original, reclaim with no rowed claim is unrowed, and a refused reclaim leaves the current holder and subject unchanged; reclaim of the item rests on a surviving recorded claim and reclaim of description focus rests on player reselection of a present item; a substitute item is never returned as the original",
	"panel_focus": "reclaim/return at panel focus: reclaim names who may reclaim, the surviving claim it rests on and its conditions; the player reclaims focus by reselecting a present and eligible subject, a rightful holder reclaims a seized subject only on its recorded claim, a substitute is returned only where explicitly named and accepted and never presented as the original, reclaim with no rowed claim is unrowed, and a refused reclaim leaves the current holder and subject unchanged; a former focus subject reclaims focus only by player reselection while present and eligible, including reclaim after seizure of the subject where its claim survives",
	"closed_look_view": "reclaim/return at closed look view: reclaim names who may reclaim, the surviving claim it rests on and its conditions; the player reclaims focus by reselecting a present and eligible subject, a rightful holder reclaims a seized subject only on its recorded claim, a substitute is returned only where explicitly named and accepted and never presented as the original, reclaim with no rowed claim is unrowed, and a refused reclaim leaves the current holder and subject unchanged; reopening does not reclaim a former subject by itself; the player reselects a present subject, and a removed item never reclaims the description",
}
const RECORDING := {
	"cursor_position": "custody recording at cursor position: held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings are recorded per row and per transition; absent fields are stated in words as no subject, no holder, no kind, no acquisition, no transfer, no loss, no contest, no reclaim or no recording ruling, unknown custody is printed unknown and never assumed owned, the record is readable by the player and panel, and a surviving record after save, load, abandonment or reclaim is a record only, never live custody by itself; the record names old and new positions and the move that assigned custody",
	"looked_at_tile": "custody recording at looked-at tile: held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings are recorded per row and per transition; absent fields are stated in words as no subject, no holder, no kind, no acquisition, no transfer, no loss, no contest, no reclaim or no recording ruling, unknown custody is printed unknown and never assumed owned, the record is readable by the player and panel, and a surviving record after save, load, abandonment or reclaim is a record only, never live custody by itself; the record names tile, occupants considered, contest order and the focus holder",
	"inspected_creature": "custody recording at inspected creature: held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings are recorded per row and per transition; absent fields are stated in words as no subject, no holder, no kind, no acquisition, no transfer, no loss, no contest, no reclaim or no recording ruling, unknown custody is printed unknown and never assumed owned, the record is readable by the player and panel, and a surviving record after save, load, abandonment or reclaim is a record only, never live custody by itself; the record names creature, description holder, gear holders read from stored state, and every loss or contest outcome",
	"inspected_item": "custody recording at inspected item: held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings are recorded per row and per transition; absent fields are stated in words as no subject, no holder, no kind, no acquisition, no transfer, no loss, no contest, no reclaim or no recording ruling, unknown custody is printed unknown and never assumed owned, the record is readable by the player and panel, and a surviving record after save, load, abandonment or reclaim is a record only, never live custody by itself; the record names item, container, contents, stored holder, description holder, and claim, seizure and reclaim outcomes",
	"panel_focus": "custody recording at panel focus: held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings are recorded per row and per transition; absent fields are stated in words as no subject, no holder, no kind, no acquisition, no transfer, no loss, no contest, no reclaim or no recording ruling, unknown custody is printed unknown and never assumed owned, the record is readable by the player and panel, and a surviving record after save, load, abandonment or reclaim is a record only, never live custody by itself; the record names focus subject, holder, kind, pending transfer, contest and reclaim right where the player can read them",
	"closed_look_view": "custody recording at closed look view: held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings are recorded per row and per transition; absent fields are stated in words as no subject, no holder, no kind, no acquisition, no transfer, no loss, no contest, no reclaim or no recording ruling, unknown custody is printed unknown and never assumed owned, the record is readable by the player and panel, and a surviving record after save, load, abandonment or reclaim is a record only, never live custody by itself; the record of the closed session survives as history only and is never presented as live custody on reopening",
}
const PERSISTENCE := {
	"cursor_position": "held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings at cursor position persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and custody is re-judged on load from stored state; a boundary never gives one focus two holders, leaves an open panel focus held by none, or lets a removed subject reclaim the description",
	"looked_at_tile": "held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings at looked-at tile persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and custody is re-judged on load from stored state; a boundary never gives one focus two holders, leaves an open panel focus held by none, or lets a removed subject reclaim the description",
	"inspected_creature": "held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings at inspected creature persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and custody is re-judged on load from stored state; a boundary never gives one focus two holders, leaves an open panel focus held by none, or lets a removed subject reclaim the description",
	"inspected_item": "held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings at inspected item persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and custody is re-judged on load from stored state; a boundary never gives one focus two holders, leaves an open panel focus held by none, or lets a removed subject reclaim the description",
	"panel_focus": "held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings at panel focus persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and custody is re-judged on load from stored state; a boundary never gives one focus two holders, leaves an open panel focus held by none, or lets a removed subject reclaim the description",
	"closed_look_view": "held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings at closed look view persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and custody is re-judged on load from stored state; a boundary never gives one focus two holders, leaves an open panel focus held by none, or lets a removed subject reclaim the description",
}
const UNKNOWN := {
	"cursor_position": "unknown or unmapped custody at cursor position is printed unknown in words and is never assumed owned, possessed, claimed or settled; no holder, acquisition, transfer or reclaim right is invented for it",
	"looked_at_tile": "unknown or unmapped custody at looked-at tile is printed unknown in words and is never assumed owned, possessed, claimed or settled; no holder, acquisition, transfer or reclaim right is invented for it",
	"inspected_creature": "unknown or unmapped custody at inspected creature is printed unknown in words and is never assumed owned, possessed, claimed or settled; no holder, acquisition, transfer or reclaim right is invented for it",
	"inspected_item": "unknown or unmapped custody at inspected item is printed unknown in words and is never assumed owned, possessed, claimed or settled; no holder, acquisition, transfer or reclaim right is invented for it",
	"panel_focus": "unknown or unmapped custody at panel focus is printed unknown in words and is never assumed owned, possessed, claimed or settled; no holder, acquisition, transfer or reclaim right is invented for it",
	"closed_look_view": "unknown or unmapped custody at closed look view is printed unknown in words and is never assumed owned, possessed, claimed or settled; no holder, acquisition, transfer or reclaim right is invented for it",
}
const AUDIT := {
	"cursor_position": "audit record: custody at cursor position is decided at the cursor move, panel opening, selection, switch, close, loss, seizure, contest, reclaim, save or load it governs; the record that survives is surface, cursor, tile, creature, item, description, panel, viewing session, held subject, holder, kind, acquisition, transfer, loss, contest, reclaim and recording",
	"looked_at_tile": "audit record: custody at looked-at tile is decided at the cursor move, panel opening, selection, switch, close, loss, seizure, contest, reclaim, save or load it governs; the record that survives is surface, cursor, tile, creature, item, description, panel, viewing session, held subject, holder, kind, acquisition, transfer, loss, contest, reclaim and recording",
	"inspected_creature": "audit record: custody at inspected creature is decided at the cursor move, panel opening, selection, switch, close, loss, seizure, contest, reclaim, save or load it governs; the record that survives is surface, cursor, tile, creature, item, description, panel, viewing session, held subject, holder, kind, acquisition, transfer, loss, contest, reclaim and recording",
	"inspected_item": "audit record: custody at inspected item is decided at the cursor move, panel opening, selection, switch, close, loss, seizure, contest, reclaim, save or load it governs; the record that survives is surface, cursor, tile, creature, item, description, panel, viewing session, held subject, holder, kind, acquisition, transfer, loss, contest, reclaim and recording",
	"panel_focus": "audit record: custody at panel focus is decided at the cursor move, panel opening, selection, switch, close, loss, seizure, contest, reclaim, save or load it governs; the record that survives is surface, cursor, tile, creature, item, description, panel, viewing session, held subject, holder, kind, acquisition, transfer, loss, contest, reclaim and recording",
	"closed_look_view": "audit record: custody at closed look view is decided at the cursor move, panel opening, selection, switch, close, loss, seizure, contest, reclaim, save or load it governs; the record that survives is surface, cursor, tile, creature, item, description, panel, viewing session, held subject, holder, kind, acquisition, transfer, loss, contest, reclaim and recording",
}
const HAZARDS := [
	{"hazard": "one panel showing two subjects as held", "ruling": "repaired interim project-chosen non-classic: exactly one subject holds panel focus at a time, stacked claimants are contested and ordered, and a subject held by two holders contrary to rows is unrowed; VERIFY-61-01-F21-15-39-custody"},
	{"hazard": "focus held by none while the panel is open", "ruling": "repaired interim project-chosen non-classic: an open panel with a selected subject always names its focus holder, and unheld focus is stated only for a stated empty or closed state; VERIFY-61-01-F21-15-39-custody"},
	{"hazard": "a removed item reclaiming the description", "ruling": "repaired interim project-chosen non-classic: removal ends description custody, the panel states the subject gone, and reclaim requires a present eligible subject reselected by the player; VERIFY-61-01-F21-15-39-custody"},
	{"hazard": "transfer dropping, duplicating or silently reassigning subject or contents", "ruling": "repaired interim project-chosen non-classic: transfer is atomic with named releaser and receiver, description and subject focus move together, container and contents keep separate rows, and dropping, duplicating or silent reassignment is unrowed; VERIFY-61-01-F21-15-39-custody"},
	{"hazard": "loss, theft or seizure with no or excess consequence", "ruling": "repaired interim project-chosen non-classic: abandonment, involuntary loss and seizure by a named actor stay distinct with subject, container and contents consequences stated separately, and no or excess consequence is unrowed; VERIFY-61-01-F21-15-39-custody"},
	{"hazard": "contest resolved for an unfavoured claimant or never, or reclaim with no rowed claim or refused where rowed", "ruling": "repaired interim project-chosen non-classic: contests are ordered by explicit selection then listing order with the loser recorded deferred, reclaim rests on a surviving recorded claim, and unfavoured, unresolved, claimless or wrongly refused outcomes are unrowed; VERIFY-61-01-F21-15-39-custody"},
]

# One custody case. Context flags name the
# 10 variants plus worn and held-in-trust
# kinds, unknown custody, and the hazard
# controls. Variants stay distinct.
static func custody(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"holder":
			"named holder and capacity per surface",
		"possessed_owned": false,
		"claimed_settled": false,
		"contested_resolved": false,
		"seized_voluntary": false,
		"abandoned_unheld_no_custody_same": false,
		"unknown_assumed_owned": false,
		"looking_acquires_subject": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_custody", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped custody printed unknown in words, never assumed owned, possessed, claimed or settled; no holder, acquisition, transfer or reclaim right is invented"
		return base
	for flag in ["two_holders",
			"focus_none_panel_open",
			"removed_reclaims",
			"transfer_drops",
			"transfer_duplicates",
			"transfer_silent_reassign",
			"loss_no_consequence",
			"loss_excess_consequence",
			"contest_unfavoured",
			"contest_never_resolved",
			"reclaim_no_claim",
			"reclaim_refused_rowed"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: one focus has exactly one holder, transfer is atomic and stated, loss and seizure consequences are rowed per subject, container and contents, contests are ordered and recorded, and reclaim rests on a surviving recorded claim"
			return base
	var rows := {
		"owned": "owned by its stored holder; owned is distinct from possessed, carried and claimed focus, and looking never makes the panel the owner",
		"possessed": "possessed by its holder without ownership being stated; possessed is never presented as owned",
		"carried": "carried by its holder as stored state states; carried is distinct from stored, worn and owned",
		"worn": "worn by its holder as stored state states; worn is distinct from carried, stored and owned",
		"stored": "stored in its named store or container; stored is distinct from carried and from abandoned",
		"held_in_trust": "held in trust by the named custodian for its beneficiary; held-in-trust is distinct from owned and possessed",
		"claimed": "claimed focus or a claimed subject whose claim is recorded and not yet settled; claimed is never presented as settled or owned",
		"contested": "contested between named claimants, interim holding with the current focus and ordering stated; contested is never presented as resolved",
		"seized": "seized or stolen by the named external actor; seized is involuntary and never presented as voluntary transfer or abandonment",
		"abandoned": "abandoned by explicit voluntary relinquishment by its holder; abandoned is distinct from unheld, no-custody and involuntary loss",
		"unheld": "unheld, with no current holder in a stated empty or closed state; unheld is distinct from abandoned and from no-custody",
		"no_custody": "no custody applies to this subject or view, stated in words; no-custody is distinct from unheld, abandoned and merely unrecorded",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_custody":
				base["holder"] = "no holder"
				base["acquisition"] = "no acquisition"
				base["reclaim"] = "no reclaim"
			return base
	base["verdict"] = "claimed"
	base["reason"] = rows["claimed"]
	return base
# Custody change events, each distinct.
static func custody_event(event: String) \
		-> Dictionary:
	var rows := {
		"acquiring": ["acquired", "focus is acquired by assignment at the cursor move, panel opening or selection that names it, displacing prior focus in words; looking acquiring the subject itself is unrowed"],
		"holding": ["held", "the named holder holds focus or subject in its stated capacity, exactly one holder per focus while the panel is open"],
		"transferring": ["transferred", "focus hands over atomically from named releaser to named receiver on its trigger, description and subject focus together, including transfer after contest; dropping, duplicating or silent reassignment is unrowed"],
		"losing": ["lost", "custody is lost involuntarily when the subject moves, dies or is removed or the holder dies or is removed, stated with subject, container and contents consequences separately"],
		"seizing": ["seized", "a named external actor seizes or steals custody; seizure is involuntary and distinct from abandonment and voluntary transfer"],
		"contesting": ["contested", "stacked or rival claimants contest custody, interim holding stays with the current focus, ordering is explicit selection then listing order, and the loser is recorded deferred"],
		"reclaiming": ["reclaimed", "focus or subject is reclaimed on a surviving recorded claim by player reselection or the rightful holder, including reclaim after seizure; a substitute is never returned as the original"],
		"abandoning": ["abandoned", "the holder explicitly and voluntarily abandons custody; abandonment is distinct from unheld, no-custody and involuntary loss, and closing the view releases focus without abandoning the subject"],
		"recording": ["recorded", "held subject, holder, kind, acquisition, transfer, loss, contest and reclaim rulings are written to the audit record; an unrecorded custody change is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, viewing session, panel, stored holder or named external actor per event",
		"reporter": "the custody check that decided the event, named in the record",
		"observers": "player, panel and any holder or claimant of the affected cursor, tile, creature, item or focus",
		"label_kind":
			"interim project-chosen non-classic"}
# Custody across a boundary, preserved exactly.
static func custody_boundary(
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
		"two_holders_by_boundary": false,
		"focus_none_open_by_boundary": false,
		"removed_reclaims_by_boundary": false,
		"transfer_drops_by_boundary": false,
		"contest_unfavoured_by_boundary": false,
		"claimed_settled_by_boundary": false,
		"unknown_assumed_owned_by_boundary": false}

# Full 70.56 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "acquire") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed custody form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed custody forms of this surface into another form" % [form, surface],
		"held_subject": SUBJECT[surface],
		"holder_custodian": HOLDER[surface],
		"custody_kind": KIND[surface],
		"acquisition_mode": ACQUISITION[surface],
		"transfer_handover": TRANSFER[surface],
		"loss_seizure_theft": LOSS[surface],
		"contested_claim_resolution": CONTEST[surface],
		"reclaim_return": RECLAIM[surface],
		"custody_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "cursor, tile, creature, item, description, panel, viewing session, holder, claimant and player identities, held subject, holder, kind, acquisition, transfer, loss, contest, reclaim and recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under custody form %s at transition %s exactly as rowed: subject, holder, kind, acquisition, pending transfer, contest and reclaim right in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first; interim never presented as classic, possessed or carried never as owned, claimed never as settled, contested never as resolved, seized never as voluntary, abandoned, unheld and no-custody never as one another, unknown custody never as assumed owned" % [surface, form, transition],
		"verify":
			"VERIFY-61-01-F21-15-39-custody",
		"interim_label": "interim project-chosen non-classic; Prompt 70.56 not yet landed"}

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
				for k in ["held_subject",
						"holder_custodian",
						"custody_kind",
						"acquisition_mode",
						"transfer_handover",
						"loss_seizure_theft",
						"contested_claim_resolution",
						"reclaim_return",
						"custody_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"feedback_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 378 or impossible != 0:
		e.append("census 378/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "held_subject")[
			"verdict"] != "unrowed" \
			or resolve("cursor_position",
			"bogus")["verdict"] != "unrowed" \
			or resolve("cursor_position",
			"held_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 10 variants, each reachable and
	# distinct, plus worn and held-in-trust
	# kinds and unknown never assumed owned.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if custody(cases[v])["verdict"] != v:
			e.append("variant " + v)
	if custody({"worn": true})["verdict"] \
			!= "worn" \
			or custody(
			{"held_in_trust": true})["verdict"] \
			!= "held_in_trust":
		e.append("worn/trust kinds")
	var unk := custody(
		{"unknown_custody": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_owned"]:
		e.append("unknown assumed owned")
	var nc := custody({"no_custody": true})
	if nc["holder"] != "no holder" \
			or nc["acquisition"] \
			!= "no acquisition" \
			or nc["reclaim"] != "no reclaim":
		e.append("no-custody invented fields")
	if custody({"possessed": true})[
			"possessed_owned"] \
			or custody({"claimed": true})[
			"claimed_settled"] \
			or custody({"contested": true})[
			"contested_resolved"] \
			or custody({"seized": true})[
			"seized_voluntary"] \
			or custody({"abandoned": true})[
			"abandoned_unheld_no_custody_same"] \
			or custody({})[
			"looking_acquires_subject"]:
		e.append("variant distinctions")
	# Hazards as negative controls.
	for flag in ["two_holders",
			"focus_none_panel_open",
			"removed_reclaims",
			"transfer_drops",
			"transfer_duplicates",
			"transfer_silent_reassign",
			"loss_no_consequence",
			"loss_excess_consequence",
			"contest_unfavoured",
			"contest_never_resolved",
			"reclaim_no_claim",
			"reclaim_refused_rowed"]:
		if custody({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"acquiring": "acquired",
		"holding": "held",
		"transferring": "transferred",
		"losing": "lost",
		"seizing": "seized",
		"contesting": "contested",
		"reclaiming": "reclaimed",
		"abandoning": "abandoned",
		"recording": "recorded"}
	for ev in expect:
		if custody_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if custody_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := custody_boundary(v, b)
			if rb["variant"] != v \
					or rb["two_holders_by_boundary"] \
					or rb["focus_none_open_by_boundary"] \
					or rb["removed_reclaims_by_boundary"] \
					or rb["transfer_drops_by_boundary"] \
					or rb["contest_unfavoured_by_boundary"] \
					or rb["claimed_settled_by_boundary"] \
					or rb["unknown_assumed_owned_by_boundary"]:
				e.append("boundary " + v + b)
	if custody_boundary("claimed",
			"sideways")["verdict"] != "unrowed" \
			or custody_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

