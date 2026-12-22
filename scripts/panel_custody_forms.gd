class_name PanelCustodyForms
extends RefCounted

## Prompt 16.41 sole owner: panel custody
## forms -- holder and custody kind,
## acquisition, transfer and handover,
## loss and seizure, contested claim and
## reclaim table for active panel,
## sidebar, menu panel, selection panel,
## modal panel and closed panel, the
## custody layer only. Distinct file and
## class PanelCustodyForms from Prompt
## 16.40 PanelDependencyForms
## (panel_dependency_forms.gd), Prompt
## 15.39 LookPanelCustodyForms
## (look_panel_custody_forms.gd) and
## every earlier panel owner 16 to 16.39
## named in those files and their
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier
## panel custody-form owner existed.
##
## Cited never restated: host Prompt
## 16.40 exactly as the spec states for
## 16.41, the single custody record
## template 70.56 (held subject, holder
## and custodian, custody kind owned,
## possessed, carried, worn, stored,
## claimed, held-in-trust, contested or
## abandoned, acquisition mode, transfer
## and handover trigger, loss, seizure
## and theft, contested-claim resolution,
## reclaim and return, custody recording,
## boundary persistence, unknown and
## unmapped custody, VERIFY status per
## row), subordinate registers 140.41
## and 444.38 by label only, neighbours
## by label only (identity rounds 37 and
## 58, aggregation round 46, precedence
## round 35, failure round 47, provenance
## round 48, equivalence round 49,
## selection round 50, topology round 51,
## authority round 52, obligation round
## 53, risk round 54, cost round 55,
## capacity round 56, reversibility round
## 57, representation round 59, dependency
## round 60), and fixture contract 6.14.
## This insert mints no rival custody
## vocabulary and prints only its own
## rows instantiating the 70.56 template;
## built before 70.56 lands, its rows
## print labelled interim and the build
## reports PARTIAL naming 70.56.
##
## No faithful quirk -- 1 keypress held
## by 2 panels, input held by none after
## a modal closes, or a closed panel
## reclaiming a later selection; transfer
## dropping, duplicating or silently
## reassigning subject or contents; loss,
## theft or seizure with no or excess
## consequence; contest resolved for an
## unfavoured claimant or never; reclaim
## with no rowed claim, or refused where
## rowed -- is silently preserved or
## fixed; each of the exactly 5 hazards
## is ruled repaired interim below,
## labelled interim, project-chosen and
## non-classic, and no 6th hazard is
## invented. PARTIAL naming the 1 open
## row VERIFY-61-01-F22-16-41-custody
## (owner Prompt 16.41, type EVIDENCE,
## deadline before consumers rely on
## this insert): classic 0.47.05 panel
## held subjects, holders, custody kinds,
## acquisition, transfer, loss, contested
## claims, reclaim and recording for
## every row below are unpinned, no
## remembered classic behaviour and no
## invented classic custody behaviour are
## baked in, every interim row is
## interim, project-chosen and
## non-classic, and while the row is open
## this prompt and its consumers report
## PARTIAL naming it, never pass. Owner
## not yet wired into any live panel
## system. Interim rows are
## project-chosen and non-classic.

const PROMPT_OWNER := "16.41"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-61-01-F22-16-41-custody"
const VRF_IDS: Array[String] = [VRF_ID]
const SURFACES: Array[String] = [
	"active_panel",
	"sidebar",
	"menu_panel",
	"selection_panel",
	"modal_panel",
	"closed_panel"]
const FORMS: Array[String] = [
	"held_subject",
	"holder_custodian",
	"custody_kind",
	"acquisition_mode",
	"transfer_handover",
	"loss_seizure_theft",
	"contested_claim_resolution",
	"reclaim_return",
	"custody_recording"]
const STEPS: Array[String] = [
	"acquire",
	"hold",
	"transfer",
	"lose",
	"seize",
	"contest",
	"reclaim"]
const MATRIX := {
	"active_panel": {
		"held_subject": "subject_active", "holder_custodian": "holder_active",
		"custody_kind": "kind_active", "acquisition_mode": "acquisition_active",
		"transfer_handover": "transfer_active", "loss_seizure_theft": "loss_active",
		"contested_claim_resolution": "contest_active", "reclaim_return": "reclaim_active",
		"custody_recording": "recording_active"
	},
	"sidebar": {
		"held_subject": "subject_sidebar", "holder_custodian": "holder_sidebar",
		"custody_kind": "kind_sidebar", "acquisition_mode": "acquisition_sidebar",
		"transfer_handover": "transfer_sidebar", "loss_seizure_theft": "loss_sidebar",
		"contested_claim_resolution": "contest_sidebar", "reclaim_return": "reclaim_sidebar",
		"custody_recording": "recording_sidebar"
	},
	"menu_panel": {
		"held_subject": "subject_menu", "holder_custodian": "holder_menu",
		"custody_kind": "kind_menu", "acquisition_mode": "acquisition_menu",
		"transfer_handover": "transfer_menu", "loss_seizure_theft": "loss_menu",
		"contested_claim_resolution": "contest_menu", "reclaim_return": "reclaim_menu",
		"custody_recording": "recording_menu"
	},
	"selection_panel": {
		"held_subject": "subject_selection", "holder_custodian": "holder_selection",
		"custody_kind": "kind_selection", "acquisition_mode": "acquisition_selection",
		"transfer_handover": "transfer_selection", "loss_seizure_theft": "loss_selection",
		"contested_claim_resolution": "contest_selection", "reclaim_return": "reclaim_selection",
		"custody_recording": "recording_selection"
	},
	"modal_panel": {
		"held_subject": "subject_modal", "holder_custodian": "holder_modal",
		"custody_kind": "kind_modal", "acquisition_mode": "acquisition_modal",
		"transfer_handover": "transfer_modal", "loss_seizure_theft": "loss_modal",
		"contested_claim_resolution": "contest_modal", "reclaim_return": "reclaim_modal",
		"custody_recording": "recording_modal"
	},
	"closed_panel": {
		"held_subject": "subject_closed", "holder_custodian": "holder_closed",
		"custody_kind": "kind_closed", "acquisition_mode": "acquisition_closed",
		"transfer_handover": "transfer_closed", "loss_seizure_theft": "loss_closed",
		"contested_claim_resolution": "contest_closed", "reclaim_return": "reclaim_closed",
		"custody_recording": "recording_closed"
	}}
const SURFACE_ROWS := {
	"active_panel": {
		"custody": "custody interim: 1 active panel custody by panel, menu, selection, focus, input context and viewing session",
		"subject": "subject interim: the held subject, input context and selection held by the active panel, prints as rowed, or no subject in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected, and 1 keypress held by 2 panels is rejected",
		"holder": "holder interim: the holder and custodian of the active panel prints as rowed, or no holder in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected; holder death or removal, and where custody then rests, prints in words, never silently reassigned",
		"kind": "kind interim: whether active panel custody is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned prints as rowed, or no kind in words; possessed and carried are never presented as owned, claimed never as settled, contested never as resolved, and seized never as voluntary",
		"acquisition": "acquisition interim: opening or focusing the active panel acquires custody of input and selection as rowed, and the prior panel displaced or retained beneath prints in words; the mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and exact change moment print as rowed, or no acquisition in words",
		"transfer": "transfer interim: closing, switching, confirming or cancelling hands custody back or onward as rowed, with selection and scroll state moving only where rowed; trigger, releaser, receiver, any neither or both interval, and where refusal or interruption leaves custody print as rowed, or no transfer in words; transfer dropping, duplicating or silently reassigning subject or contents is rejected",
		"loss": "loss interim: the active panel closing over a changed subject, its holder view ending, or selection abandoned without a successor prints abandonment, involuntary loss or seizure separately; consequences for subject, container and contents print separately where they differ, or no loss in words; loss, theft or seizure with no or excess consequence is rejected",
		"contest": "contest interim: how 2 panels claiming 1 input context or selection through the active panel are ordered, and whether a buried panel may reclaim focus on uncovering, prints as rowed, or no contest in words; detection, deciding ordering or eligibility, interim holding and the loser recorded outcome print, and a contest resolved for an unfavoured claimant or never is rejected",
		"reclaim": "reclaim interim: who may reclaim active panel custody, on what surviving claim and conditions, whether a substitute may be returned, and what refusal leaves unchanged print as rowed, or no reclaim in words; reclaim with no rowed claim, or refused where rowed, is rejected",
		"recording": "recording interim: acquiring, holding, transferring, losing, seizing, contesting and reclaiming active panel custody record subject, holder, kind, acquisition, pending transfer, contest and reclaim right, who may read the record, and whether it survives save, load, abandonment and reclaim",
		"display": "custody display interim: the active panel states subject, holder, kind, acquisition, pending transfer, contest and reclaim right and owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody state"
	},
	"sidebar": {
		"custody": "custody interim: 1 sidebar custody by panel, menu, selection, focus, input context and viewing session",
		"subject": "subject interim: the held subject, sidebar focus, selection and viewing session, prints as rowed, or no subject in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected, and 1 keypress held by 2 panels is rejected",
		"holder": "holder interim: the holder and custodian of the sidebar prints as rowed, or no holder in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected; holder death or removal, and where custody then rests, prints in words, never silently reassigned",
		"kind": "kind interim: whether sidebar custody is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned prints as rowed, or no kind in words; possessed and carried are never presented as owned, claimed never as settled, contested never as resolved, and seized never as voluntary",
		"acquisition": "acquisition interim: focusing the sidebar acquires custody of its input context as rowed, and the panel retained beneath prints in words; the mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and exact change moment print as rowed, or no acquisition in words",
		"transfer": "transfer interim: leaving, switching or confirming in the sidebar hands custody back or onward as rowed, with selection and scroll state moving only where rowed; trigger, releaser, receiver, any neither or both interval, and where refusal or interruption leaves custody print as rowed, or no transfer in words; transfer dropping, duplicating or silently reassigning subject or contents is rejected",
		"loss": "loss interim: the sidebar holder view ending or its selection abandoned without a successor prints abandonment, involuntary loss or seizure separately; consequences for subject, container and contents print separately where they differ, or no loss in words; loss, theft or seizure with no or excess consequence is rejected",
		"contest": "contest interim: how 2 panels claiming 1 input context or selection through the sidebar are ordered, and whether a buried panel may reclaim focus on uncovering, prints as rowed, or no contest in words; detection, deciding ordering or eligibility, interim holding and the loser recorded outcome print, and a contest resolved for an unfavoured claimant or never is rejected",
		"reclaim": "reclaim interim: who may reclaim sidebar custody, on what surviving claim and conditions, whether a substitute may be returned, and what refusal leaves unchanged print as rowed, or no reclaim in words; reclaim with no rowed claim, or refused where rowed, is rejected",
		"recording": "recording interim: acquiring, holding, transferring, losing, seizing, contesting and reclaiming sidebar custody record subject, holder, kind, acquisition, pending transfer, contest and reclaim right, who may read the record, and whether it survives save, load, abandonment and reclaim",
		"display": "custody display interim: the sidebar states subject, holder, kind, acquisition, pending transfer, contest and reclaim right and owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody state"
	},
	"menu_panel": {
		"custody": "custody interim: 1 menu panel custody by panel, menu, selection, focus, input context and viewing session",
		"subject": "subject interim: the held subject, menu selection, focus and input context, prints as rowed, or no subject in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected, and 1 keypress held by 2 panels is rejected",
		"holder": "holder interim: the holder and custodian of the menu panel prints as rowed, or no holder in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected; holder death or removal, and where custody then rests, prints in words, never silently reassigned",
		"kind": "kind interim: whether menu panel custody is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned prints as rowed, or no kind in words; possessed and carried are never presented as owned, claimed never as settled, contested never as resolved, and seized never as voluntary",
		"acquisition": "acquisition interim: opening the menu panel acquires custody of menu input and selection as rowed, and the prior panel displaced or retained beneath prints in words; the mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and exact change moment print as rowed, or no acquisition in words",
		"transfer": "transfer interim: confirming or cancelling the menu hands custody back or onward as rowed, with selection and scroll state moving only where rowed; trigger, releaser, receiver, any neither or both interval, and where refusal or interruption leaves custody print as rowed, or no transfer in words; transfer dropping, duplicating or silently reassigning subject or contents is rejected",
		"loss": "loss interim: the menu panel closing over a changed subject or selection abandoned without a successor prints abandonment, involuntary loss or seizure separately; consequences for subject, container and contents print separately where they differ, or no loss in words; loss, theft or seizure with no or excess consequence is rejected",
		"contest": "contest interim: how 2 panels claiming 1 input context or selection through the menu panel are ordered, and whether a buried panel may reclaim focus on uncovering, prints as rowed, or no contest in words; detection, deciding ordering or eligibility, interim holding and the loser recorded outcome print, and a contest resolved for an unfavoured claimant or never is rejected",
		"reclaim": "reclaim interim: who may reclaim menu panel custody, on what surviving claim and conditions, whether a substitute may be returned, and what refusal leaves unchanged print as rowed, or no reclaim in words; reclaim with no rowed claim, or refused where rowed, is rejected",
		"recording": "recording interim: acquiring, holding, transferring, losing, seizing, contesting and reclaiming menu panel custody record subject, holder, kind, acquisition, pending transfer, contest and reclaim right, who may read the record, and whether it survives save, load, abandonment and reclaim",
		"display": "custody display interim: the menu panel states subject, holder, kind, acquisition, pending transfer, contest and reclaim right and owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody state"
	},
	"selection_panel": {
		"custody": "custody interim: 1 selection panel custody by panel, menu, selection, focus, input context and viewing session",
		"subject": "subject interim: the held subject, selection, focus and input context, prints as rowed, or no subject in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected, and 1 keypress held by 2 panels is rejected",
		"holder": "holder interim: the holder and custodian of the selection panel prints as rowed, or no holder in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected; holder death or removal, and where custody then rests, prints in words, never silently reassigned",
		"kind": "kind interim: whether selection panel custody is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned prints as rowed, or no kind in words; possessed and carried are never presented as owned, claimed never as settled, contested never as resolved, and seized never as voluntary",
		"acquisition": "acquisition interim: opening or stacking the selection panel acquires custody of selection as rowed, and the prior panel displaced or retained beneath prints in words; the mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and exact change moment print as rowed, or no acquisition in words",
		"transfer": "transfer interim: confirming, cancelling or switching selection hands custody back or onward as rowed, with selection and scroll state moving only where rowed; trigger, releaser, receiver, any neither or both interval, and where refusal or interruption leaves custody print as rowed, or no transfer in words; transfer dropping, duplicating or silently reassigning subject or contents is rejected",
		"loss": "loss interim: the selection panel closing over a changed subject or selection abandoned without a successor prints abandonment, involuntary loss or seizure separately; consequences for subject, container and contents print separately where they differ, or no loss in words; loss, theft or seizure with no or excess consequence is rejected",
		"contest": "contest interim: how 2 panels claiming 1 input context or selection through the selection panel are ordered, and whether a buried panel may reclaim focus on uncovering, prints as rowed, or no contest in words; detection, deciding ordering or eligibility, interim holding and the loser recorded outcome print, and a contest resolved for an unfavoured claimant or never is rejected",
		"reclaim": "reclaim interim: who may reclaim selection panel custody, on what surviving claim and conditions, whether a substitute may be returned, and what refusal leaves unchanged print as rowed, or no reclaim in words; reclaim with no rowed claim, or refused where rowed, is rejected",
		"recording": "recording interim: acquiring, holding, transferring, losing, seizing, contesting and reclaiming selection panel custody record subject, holder, kind, acquisition, pending transfer, contest and reclaim right, who may read the record, and whether it survives save, load, abandonment and reclaim",
		"display": "custody display interim: the selection panel states subject, holder, kind, acquisition, pending transfer, contest and reclaim right and owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody state"
	},
	"modal_panel": {
		"custody": "custody interim: 1 modal panel custody by panel, menu, selection, focus, input context and viewing session",
		"subject": "subject interim: the held subject, modal input context, focus and selection, prints as rowed, or no subject in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected, and 1 keypress held by 2 panels is rejected",
		"holder": "holder interim: the holder and custodian of the modal panel prints as rowed, or no holder in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected; holder death or removal, and where custody then rests, prints in words, never silently reassigned",
		"kind": "kind interim: whether modal panel custody is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned prints as rowed, or no kind in words; possessed and carried are never presented as owned, claimed never as settled, contested never as resolved, and seized never as voluntary",
		"acquisition": "acquisition interim: opening or stacking the modal panel acquires custody of input as rowed, and the buried panel retained beneath prints in words; the mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and exact change moment print as rowed, or no acquisition in words",
		"transfer": "transfer interim: closing, confirming or cancelling the modal hands custody back to the buried panel or onward as rowed, with selection and scroll state moving only where rowed; trigger, releaser, receiver, any neither or both interval, and where refusal or interruption leaves custody print as rowed, or no transfer in words; transfer dropping, duplicating or silently reassigning subject or contents is rejected",
		"loss": "loss interim: the modal panel closing with input held by none, its holder view ending, or selection abandoned without a successor prints abandonment, involuntary loss or seizure separately; consequences for subject, container and contents print separately where they differ, or no loss in words; loss, theft or seizure with no or excess consequence is rejected",
		"contest": "contest interim: how 2 panels claiming 1 input context or selection through the modal panel are ordered, and whether a buried panel may reclaim focus on uncovering, prints as rowed, or no contest in words; detection, deciding ordering or eligibility, interim holding and the loser recorded outcome print, and a contest resolved for an unfavoured claimant or never is rejected",
		"reclaim": "reclaim interim: who may reclaim modal panel custody, on what surviving claim and conditions, whether a substitute may be returned, and what refusal leaves unchanged print as rowed, or no reclaim in words; reclaim with no rowed claim, or refused where rowed, is rejected",
		"recording": "recording interim: acquiring, holding, transferring, losing, seizing, contesting and reclaiming modal panel custody record subject, holder, kind, acquisition, pending transfer, contest and reclaim right, who may read the record, and whether it survives save, load, abandonment and reclaim",
		"display": "custody display interim: the modal panel states subject, holder, kind, acquisition, pending transfer, contest and reclaim right and owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody state"
	},
	"closed_panel": {
		"custody": "custody interim: 1 closed panel custody by panel, menu, selection, focus, input context and viewing session",
		"subject": "subject interim: the held subject, former selection, focus and input context of a closed panel, prints as rowed, or no subject in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected, and 1 keypress held by 2 panels is rejected",
		"holder": "holder interim: the holder and custodian of the closed panel prints as rowed, or no holder in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected; holder death or removal, and where custody then rests, prints in words, never silently reassigned",
		"kind": "kind interim: whether closed panel custody is owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned prints as rowed, or no kind in words; possessed and carried are never presented as owned, claimed never as settled, contested never as resolved, and seized never as voluntary",
		"acquisition": "acquisition interim: a closed panel acquires no custody unless a rowed reopening acquires it, and any prior holder prints in words; the mode, assignment, purchase, capture, inheritance, finding, seizure, production or none, and exact change moment print as rowed, or no acquisition in words",
		"transfer": "transfer interim: a closed panel hands nothing onward unless a rowed reopening or successor transfer prints releaser and receiver in words; trigger, releaser, receiver, any neither or both interval, and where refusal or interruption leaves custody print as rowed, or no transfer in words; transfer dropping, duplicating or silently reassigning subject or contents is rejected",
		"loss": "loss interim: a closed panel reclaiming a later selection, or its former subject abandoned without a successor, prints abandonment, involuntary loss or seizure separately; consequences for subject, container and contents print separately where they differ, or no loss in words; loss, theft or seizure with no or excess consequence is rejected",
		"contest": "contest interim: how 2 panels claiming 1 input context or selection through the closed panel are ordered, and whether a buried panel may reclaim focus on uncovering, prints as rowed, or no contest in words; detection, deciding ordering or eligibility, interim holding and the loser recorded outcome print, and a contest resolved for an unfavoured claimant or never is rejected",
		"reclaim": "reclaim interim: who may reclaim closed panel custody, on what surviving claim and conditions, whether a substitute may be returned, and what refusal leaves unchanged print as rowed, or no reclaim in words; reclaim with no rowed claim, or refused where rowed, is rejected",
		"recording": "recording interim: acquiring, holding, transferring, losing, seizing, contesting and reclaiming closed panel custody record subject, holder, kind, acquisition, pending transfer, contest and reclaim right, who may read the record, and whether it survives save, load, abandonment and reclaim",
		"display": "custody display interim: the closed panel states subject, holder, kind, acquisition, pending transfer, contest and reclaim right and owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody state"
	}}
const FORM_ROWS := {
	"held_subject": {
		"template_form": "held subject interim in 70.56 terms: the panel, menu, selection, focus, input context or viewing session held, distinct from holder",
		"behaviour": "behaviour interim: every row names its held subject or no subject in words; unheld and no-custody rows still print, distinct from abandoned or merely unrecorded, and no-custody carries no holder, kind, acquisition, transfer, loss, contest or reclaim; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"},
	"holder_custodian": {
		"template_form": "holder and custodian interim in 70.56 terms: the panel or viewing session holding custody, distinct from held subject",
		"behaviour": "behaviour interim: holder prints as rowed or no holder in words; a subject held by 2 holders contrary to rows, or by none where rowed, is rejected, and 1 keypress held by 2 panels is rejected; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"},
	"custody_kind": {
		"template_form": "custody kind interim in 70.56 terms: owned, possessed, carried, worn, stored, claimed, held-in-trust, contested or abandoned, distinct from acquisition mode",
		"behaviour": "behaviour interim: kind prints as rowed or no kind in words; owned and possessed, carried and stored, claimed and contested, seized and abandoned, and unheld and no-custody are never collapsed; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"},
	"acquisition_mode": {
		"template_form": "acquisition mode interim in 70.56 terms: assignment, purchase, capture, inheritance, finding, seizure, production or none, with exact change moment, distinct from custody kind",
		"behaviour": "behaviour interim: acquisition prints as rowed or no acquisition in words; opening, focusing or stacking a panel acquires custody of input and selection only as rowed, with displaced or retained prior panel named; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"},
	"transfer_handover": {
		"template_form": "transfer and handover trigger interim in 70.56 terms: trigger, releaser, receiver, any neither or both interval, and where refusal or interruption leaves custody, distinct from loss",
		"behaviour": "behaviour interim: transfer prints as rowed or no transfer in words; closing, switching, confirming or cancelling hands custody back or onward only as rowed, and transfer dropping, duplicating or silently reassigning subject or contents is rejected; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"},
	"loss_seizure_theft": {
		"template_form": "loss, seizure and theft interim in 70.56 terms: abandonment, involuntary loss and seizure separated, with consequences for subject, container and contents separately where they differ, distinct from transfer",
		"behaviour": "behaviour interim: loss prints as rowed or no loss in words; abandonment, involuntary loss and seizure stay separate, input held by none after a modal closes contrary to rows is rejected, and loss, theft or seizure with no or excess consequence is rejected; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"},
	"contested_claim_resolution": {
		"template_form": "contested-claim resolution interim in 70.56 terms: detection, deciding ordering or eligibility, interim holding and the loser recorded outcome, distinct from reclaim",
		"behaviour": "behaviour interim: contest prints as rowed or no contest in words; 2 panels claiming 1 input context or selection are ordered as rowed, transfer after contest is a rowed change event, and a contest resolved for an unfavoured claimant or never is rejected; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"},
	"reclaim_return": {
		"template_form": "reclaim and return interim in 70.56 terms: who may reclaim, on what surviving claim and conditions, whether a substitute may be returned, and what refusal leaves unchanged, distinct from contest",
		"behaviour": "behaviour interim: reclaim prints as rowed or no reclaim in words; a closed panel reclaiming a later selection contrary to rows is rejected, reclaim after seizure is a rowed change event, and reclaim with no rowed claim, or refused where rowed, is rejected; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"},
	"custody_recording": {
		"template_form": "custody recording interim in 70.56 terms: the surviving record of subject, holder, kind, acquisition, pending transfer, contest and reclaim right, distinct from display",
		"behaviour": "behaviour interim: acquiring, holding, transferring, losing, seizing, contesting and reclaiming all record subject, holder, kind, acquisition, pending transfer, contest and reclaim right, citing provenance and persistence by label only; owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody each print as themselves"}
}

const UNKNOWN := "unknown and unmapped interim: a held subject, holder, kind, acquisition, transfer, loss, contest or reclaim fact that is unmapped prints unknown custody with the missing fact named, distinct from no-custody, where no custody is rowed, from unheld, and from abandoned or merely unrecorded; unknown custody is never shown as owned, settled or resolved and gets no invented holder, trigger or reclaim right"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve held subject, holder, custody kind, acquisition mode, transfer and handover trigger, loss, seizure and theft, contested-claim resolution, reclaim and return and recording state exactly as rowed, including re-judging on load, or print the recomputation point; no boundary silently acquires, transfers, loses, seizes, contests, reclaims or invents custody"
const JOINT := "joint custody interim: joint changes compose row-by-row per surface, form and transition, and container and contents, or subject and successor, where they diverge each carry their own row and holder rather than inheriting the other custody outcome silently, never ordering accident, and no panel custody silently acquires, transfers or reclaims into another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a held subject, holder, kind, acquisition, transfer, loss, contest or reclaim claim only"
const COMPUTER := "decision and audit record interim: the panel owner decides custody state at acquire, hold, transfer, lose, seize, contest and reclaim commit, before any act it gates; the surviving record names the held subject, holder, custody kind, acquisition mode, transfer and handover trigger, loss, seizure and theft, contested-claim resolution, reclaim and return, owner, panel row, readers and boundary outcome, so a disputed custody is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"keypress_two_panels_none_after_modal_closed_reclaim": "repaired",
	"transfer_dropping_duplicating_silently_reassigning": "repaired",
	"loss_theft_seizure_no_or_excess_consequence": "repaired",
	"contest_unfavoured_claimant_or_never": "repaired",
	"reclaim_no_rowed_claim_or_refused_where_rowed": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"owned",
	"possessed",
	"carried",
	"stored",
	"claimed",
	"contested",
	"seized",
	"abandoned",
	"unheld",
	"no_custody"]


static func custody_row(surface: String,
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
	if step == "acquire":
		behaviour += "; transition acquire interim: opening, focusing or stacking a panel acquires custody of input and selection only as rowed, with mode and exact change moment named and prior panel displaced or retained beneath printed"
	elif step == "hold":
		behaviour += "; transition hold interim: holder and capacity at each stage print as rowed, and no subject is held by 2 holders contrary to rows or by none where rowed"
	elif step == "transfer":
		behaviour += "; transition transfer interim: closing, switching, confirming or cancelling hands custody back or onward only as rowed, with trigger, releaser, receiver, any neither or both interval, and refusal or interruption outcome printed, including transfer after contest"
	elif step == "lose":
		behaviour += "; transition lose interim: a panel closing over a changed subject, its holder view ending, holder death or removal, or selection abandoned without a successor prints abandonment or involuntary loss as rowed, never silently reassigned"
	elif step == "seize":
		behaviour += "; transition seize interim: seizure and theft print as rowed with consequences for subject, container and contents separately where they differ, and seized is never presented as voluntary"
	elif step == "contest":
		behaviour += "; transition contest interim: 2 panels claiming 1 input context or selection are ordered as rowed, with detection, deciding ordering or eligibility, interim holding and the loser recorded outcome printed"
	else:
		behaviour += "; transition reclaim interim: who may reclaim, on what surviving claim and conditions, whether a substitute may be returned, and what refusal leaves unchanged print as rowed, including reclaim after seizure; save, load, transform and transfer preserve custody state exactly as rowed, including re-judging on load, or print the recomputation point, and never silently acquire, transfer, lose, seize, contest, reclaim or invent custody at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_custody": str(s["custody"]),
		"standing": standing,
		"custody_form": str(f["template_form"]),
		"held_subject": str(s["subject"]),
		"holder_custodian": str(s["holder"]),
		"custody_kind": str(s["kind"]),
		"acquisition_mode": str(s["acquisition"]),
		"transfer_handover": str(s["transfer"]),
		"loss_seizure_theft": str(s["loss"]),
		"contested_claim_resolution": str(s["contest"]),
		"reclaim_return": str(s["reclaim"]),
		"custody_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_custody": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed custody shows no invented holder, trigger or reclaim right, where a row grants no surface no surface prints in words, and no surface presents interim as classic, possessed or carried as owned, claimed as settled, contested as resolved, seized as voluntary, or abandoned, unheld and no-custody as one another",
		"template_cited": "70.56",
		"host_cited": "16.40",
		"parallel_registers_cited": "140.41 and 444.38 by label only",
		"neighbours_cited": "identity rounds 37 and 58, aggregation round 46, precedence round 35, failure round 47, provenance round 48, equivalence round 49, selection round 50, topology round 51, authority round 52, obligation round 53, risk round 54, cost round 55, capacity round 56, reversibility round 57, representation round 59, dependency round 60 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged owned, possessed, carried, stored, claimed, contested, seized, abandoned, unheld and no-custody active panels, sidebars, menu panels, selection panels, modal panels and closed panels taken through acquiring, holding, transferring, losing, seizing, contesting, reclaiming, holder death or removal and boundary steps as negative controls for each other",
			"negative_assertions": [
				"1 keypress is held by 2 panels, input is held by none after a modal closes contrary to rows, or a closed panel reclaims a later selection",
				"transfer drops, duplicates or silently reassigns subject or contents",
				"loss, theft or seizure carries no or excess consequence",
				"a contest is resolved for an unfavoured claimant or never",
				"reclaim proceeds with no rowed claim, or is refused where rowed",
				"owned collapses with possessed, carried with stored, claimed with contested, seized with abandoned, or unheld with no-custody without a row",
				"a subject is held by 2 holders contrary to rows, or by none where rowed",
				"possessed or carried prints as owned, claimed as settled, contested as resolved, or seized as voluntary",
				"unknown custody prints as owned, settled or resolved, or invented classic custody behaviour is printed",
				"rival vocabulary against 70.56, host 16.40 restated, a row lacks 70.56 fields, or an interim custody rule is presented as classic"],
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
				var standing := str(custody_row(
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
		"holder_rows": int(by_prefix.get("holder", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"acquisition_rows": int(by_prefix.get("acquisition", 0)),
		"transfer_rows": int(by_prefix.get("transfer", 0)),
		"loss_rows": int(by_prefix.get("loss", 0)),
		"contest_rows": int(by_prefix.get("contest", 0)),
		"reclaim_rows": int(by_prefix.get("reclaim", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 9 or int(c["steps"]) != 7 or int(c["rows"]) != 378 \
			or int(c["subject_rows"]) != 42 or int(c["holder_rows"]) != 42 or int(c["kind_rows"]) != 42 \
			or int(c["acquisition_rows"]) != 42 or int(c["transfer_rows"]) != 42 or int(c["loss_rows"]) != 42 \
			or int(c["contest_rows"]) != 42 or int(c["reclaim_rows"]) != 42 or int(c["recording_rows"]) != 42 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := custody_row(surface, form, step)
				if  \
						str(r["panel_custody"]).is_empty() or str(r["custody_form"]).is_empty() \
						or not str(r["held_subject"]).contains("subject") or not str(r["holder_custodian"]).contains("holder") \
						or not str(r["custody_kind"]).contains("kind") or not str(r["acquisition_mode"]).contains("acquisition") \
						or not str(r["transfer_handover"]).contains("transfer") or not str(r["loss_seizure_theft"]).contains("loss") \
						or not str(r["contested_claim_resolution"]).contains("contest") or not str(r["reclaim_return"]).contains("reclaim") \
						or not str(r["custody_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as owned") or not str(r["joint_custody"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented holder, trigger or reclaim right") or str(r["template_cited"]) != "70.56" \
						or str(r["host_cited"]) != "16.40" or str(r["parallel_registers_cited"]) != "140.41 and 444.38 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var keypress := custody_row("active_panel", "holder_custodian", "hold")
	if not str(keypress["holder_custodian"]).contains("held by 2 holders contrary to rows"):
		errs.append("keypress two holders")
	var modal := custody_row("modal_panel", "loss_seizure_theft", "lose")
	if not str(modal["loss_seizure_theft"]).contains("input held by none"):
		errs.append("modal none")
	var closed := custody_row("closed_panel", "reclaim_return", "reclaim")
	if not str(closed["reclaim_return"]).contains("reclaim with no rowed claim, or refused where rowed, is rejected"):
		errs.append("closed reclaim")
	var transfer := custody_row("menu_panel", "transfer_handover", "transfer")
	if not str(transfer["transfer_handover"]).contains("transfer dropping, duplicating or silently reassigning subject or contents is rejected"):
		errs.append("transfer drop duplicate")
	var contest := custody_row("selection_panel", "contested_claim_resolution", "contest")
	if not str(contest["contested_claim_resolution"]).contains("a contest resolved for an unfavoured claimant or never is rejected"):
		errs.append("contest unfavoured")
	var boundary := custody_row("active_panel", "held_subject", "reclaim")
	if not str(boundary["behaviour"]).contains("never silently acquire, transfer, lose, seize, contest, reclaim or invent"):
		errs.append("boundary custody")
	if str(custody_row("nope", "held_subject", "acquire")["standing"]) != "rejected_unknown_surface" \
			or str(custody_row("active_panel", "nope", "acquire")["standing"]) != "rejected_unknown_form" \
			or str(custody_row("active_panel", "held_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 5:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

