class_name ReportProvenanceForms
extends RefCounted
## Prompt 13.31 sole owner: report provenance forms.
## Host Prompt 13.30 cited, restated none; cites 13.13
## report provenance, 13.15 speaker unread, 13.19 group
## counts, 70.43 provenance template, registers
## 140.28/444.25 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none; interface.txt
## :1099 D_REPORTS KEY:r, :2118/:2120 ANNOUNCE_ZOOM z/x
## announcement-log only; capture 17 flat listed rows,
## duplicates uncollapsed, Enter: View report; capture 16
## announcement repeat-collapse x395/x20 (announcements
## surface only). Zero provenance/attribution/lineage/
## forged/copied/original tokens in genuine announcements
## or interface text (grep verified, 0 hits in both; the
## single d_init hit is AUTOBACKUP save copying). No origin
## record, derivation chain, source attribution, copy
## distinction, inherited-versus-acquired split, forgery
## detection or lineage persistence is evidenced for
## reports. Interim rows candidate/project-chosen/
## non-classic, PARTIAL naming VERIFY-48.19-13-31-
## provenance, VERIFY-128-01-F18-13-31-provenance,
## template 70.43.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-128-01-F18-13-31-provenance"
const SPEC_VERIFY := "VERIFY-48.19-13-31-provenance"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_repeat_collapse_evidenced": true, "origin_record_evidenced": false, "derivation_chain_evidenced": false, "source_attribution_evidenced": false, "copy_distinction_evidenced": false, "inherited_acquired_evidenced": false, "forgery_detection_evidenced": false, "lineage_persistence_evidenced": false}
const SURFACES := ["announcement_generation", "report_coalescing", "combat_event_reports", "error_warning_surfacing"]
const FORMS := ["origin_derivation_chain", "source_attribution", "copied_vs_original", "inherited_vs_acquired", "provenance_loss_forgery", "lineage_persistence"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_generation": ["origin_derivation_chain", "source_attribution", "copied_vs_original", "provenance_loss_forgery", "lineage_persistence"],
	"report_coalescing": ["origin_derivation_chain", "source_attribution", "copied_vs_original", "inherited_vs_acquired", "provenance_loss_forgery", "lineage_persistence"],
	"combat_event_reports": ["origin_derivation_chain", "source_attribution", "copied_vs_original", "inherited_vs_acquired", "provenance_loss_forgery", "lineage_persistence"],
	"error_warning_surfacing": ["origin_derivation_chain", "source_attribution", "copied_vs_original", "provenance_loss_forgery", "lineage_persistence"],
}
const HAZARDS := {
	"coalesced_repeated_presented_new_original": "repaired interim",
	"identical_wording_collapsing_separate_lineage": "repaired interim",
	"forged_transplanted_accepted_genuine": "repaired interim",
	"attribution_lost_dismissal_save_export": "repaired interim",
	"provenance_loss_as_unknown": "repaired interim",
	"unattributed_original_displayed": "repaired interim",
}
## One census row interim: surface x provenance form, full
## 70.43 tuple fields cited. Impossible print impossible.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"origin_derivation_chain":
				behaviour = "every announcement and report derives from its underlying event interim with origin event, originator and per-step derivation sources printed, identical wording from different events keeps separate lineage, unknown source prints unknown"
			"source_attribution":
				behaviour = "source attribution names the producing system, tick and subject interim, a displayed message is never an unattributed original, warning surfacing attributes which system raised it from what detected condition"
			"copied_vs_original":
				behaviour = "coalesced or repeated report states copy of an earlier report, new original from a new event, or aggregate inheriting multiple derivations interim, copy generation and group membership printed rather than implied by identical text, dismissed or exported report becomes a copy"
			"inherited_vs_acquired":
				behaviour = "inherited traits and state carry their inheritance source interim, acquired traits name their acquiring event, aggregate inherits each member derivation, report provenance stays distinct from the wound, death or deed provenance it cites"
			"provenance_loss_forgery":
				behaviour = "provenance loss points named interim and represented as loss, never unknown or silent continuity, forged or transplanted reports detected by broken derivation chain and represented forged, never accepted genuine"
			"lineage_persistence":
				behaviour = "dismissal, save/load, retire, transform, transfer, mode-transfer and legends export preserve exactly the rowed lineage interim, attribution surviving each boundary stated, ungranted outcomes never invented at boundaries"
	return {"ok": true, "classic": false, "reachable": reachable, "thing_provenance_classes": surface + " thing and provenance classes interim, announcement, underlying-event, coalescing-group, report and export identities with report sequences and copy generations", "origin_originator": "origin event and originator/source attribution interim, no origin recorded stated in words where that is the ruling", "derivation_chain": "derivation chain steps with per-step source interim, no derivation chain stated in words where that is the ruling", "copied_vs_original": "copied-versus-original status and copy generation interim, copied distinct from original, no copy distinction stated in words where that is the ruling", "inherited_vs_acquired": "inherited-versus-acquired traits/state with inheritance source interim, inherited distinct from acquired, no inherited source stated in words where that is the ruling", "loss_forgery": "provenance loss points and forgery forms with detection interim, forged attribution distinct from genuine descent, provenance loss distinct from unknown provenance", "lineage_persistence": "lineage persistence across save/load/retire/transform/transfer/mode-transfer interim, no lineage persistence stated in words where that is the ruling", "unknown_representation": "unknown/unattributable provenance representation interim, unknown source prints unknown, unrowed provenance shows no invented attribution", "persistence": "rowed lineage survives dismissal, save/load and legends export interim exactly as rowed, lost never resurrected as genuine, copied never re-presented original", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Provenance assessment interim: coalesced-as-original,
## identical-wording lineage collapse, forged accepted,
## attribution lost, loss-as-unknown, unattributed flagged.
static func assess(coalesced_as_original: bool, wording_collapses_lineage: bool, forged_accepted: bool, attribution_lost: bool, loss_as_unknown: bool, unattributed: bool) -> Dictionary:
	var flags: Array = []
	if coalesced_as_original:
		flags.append("coalesced or repeated report presented as new original")
	if wording_collapses_lineage:
		flags.append("identical wording collapsing separate events into one lineage")
	if forged_accepted:
		flags.append("forged or transplanted report accepted as genuine")
	if attribution_lost:
		flags.append("attribution lost on dismissal, save/load or legends export")
	if loss_as_unknown:
		flags.append("provenance loss represented as unknown provenance")
	if unattributed:
		flags.append("displayed message unattributed original")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 3, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
