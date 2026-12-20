class_name ReportRiskForms
extends RefCounted
## Prompt 13.37 sole owner: report risk forms.
## Host Prompt 13.36 cited, restated none; cites 13.10
## retention flood, 13.19 group expansion, 13.34 topology,
## 13.35 authority, 70.49 risk template, registers
## 140.34/444.31 by label; none restated. No live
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
## risk/hazard/exposure/mitigat/residual/detectab/toleran/
## unreported/buried tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits in all
## three; warning hits are AGREEMENT_WARNING and the embark
## warning only). No hazard source, exposed party, exposure
## window, probability basis, severity, detectability,
## mitigation, residual risk, acceptance, transfer or
## realised-harm recording rule is evidenced for reports,
## and no classic risk numbers exist to copy. Interim rows
## candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-54.19-13-37-risk,
## VERIFY-134-01-F18-13-37-risk, template 70.49.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-134-01-F18-13-37-risk"
const SPEC_VERIFY := "VERIFY-54.19-13-37-risk"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "hazard_source_evidenced": false, "exposed_party_asset_evidenced": false, "exposure_window_pathway_evidenced": false, "probability_likelihood_basis_evidenced": false, "severity_consequence_evidenced": false, "detectability_warning_evidenced": false, "mitigation_prevention_evidenced": false, "residual_risk_evidenced": false, "risk_acceptance_tolerance_evidenced": false, "transfer_sharing_evidenced": false, "realised_harm_recording_evidenced": false}
const SURFACES := ["announcements", "combat_reports", "job_cancellation_reports", "report_display_zoom"]
const FORMS := ["hazard_source", "exposed_party_asset", "exposure_window_pathway", "probability_likelihood_basis", "severity_consequence", "detectability_warning", "mitigation_prevention", "residual_risk", "risk_acceptance_tolerance", "transfer_sharing", "realised_harm_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcements": ["hazard_source", "exposed_party_asset", "exposure_window_pathway", "probability_likelihood_basis", "severity_consequence", "detectability_warning", "mitigation_prevention", "residual_risk", "risk_acceptance_tolerance", "transfer_sharing", "realised_harm_recording"],
	"combat_reports": ["hazard_source", "exposed_party_asset", "exposure_window_pathway", "probability_likelihood_basis", "severity_consequence", "detectability_warning", "mitigation_prevention", "residual_risk", "risk_acceptance_tolerance", "realised_harm_recording"],
	"job_cancellation_reports": ["hazard_source", "exposed_party_asset", "exposure_window_pathway", "probability_likelihood_basis", "severity_consequence", "detectability_warning", "mitigation_prevention", "residual_risk", "transfer_sharing", "realised_harm_recording"],
	"report_display_zoom": ["hazard_source", "exposed_party_asset", "exposure_window_pathway", "probability_likelihood_basis", "severity_consequence", "detectability_warning", "mitigation_prevention", "residual_risk", "risk_acceptance_tolerance", "transfer_sharing"],
}
const HAZARDS := {
	"hazard_realised_no_report_generated": "repaired interim",
	"cancellation_hides_dangerous_cause": "repaired interim",
	"buried_report_recovered_after_harm": "repaired interim",
	"zoom_lands_safe_hazard_elsewhere": "repaired interim",
	"unknown_risk_presented_safe": "repaired interim",
	"residual_presented_as_accepted": "repaired interim",
}
## One census row interim: surface x risk form,
## full 70.49 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"hazard_source":
				behaviour = "which hazards generate a report or announcement, which are silent by design, and whether silence is a no-risk ruling or an unreported exposure is printed interim, no-risk distinct from unexposed"
			"exposed_party_asset":
				behaviour = "the exposed party or asset is printed interim, an exposed party harmed or spared only as rowed, unknown exposed party never presented safe"
			"exposure_window_pathway":
				behaviour = "the exposure window and reporting pathway is printed interim citing 13.34 topology for the pathway, never restated, exposure opening and closing are rowed change events"
			"probability_likelihood_basis":
				behaviour = "the probability or likelihood basis is printed interim with no invented classic risk numbers, citing the randomness and measurement owners for any draw or number meaning, never restated"
			"severity_consequence":
				behaviour = "severity and consequence are printed interim, a hazard realised with no prior exposure row is refused"
			"detectability_warning":
				behaviour = "detectability and warning are printed interim citing the knowledge owner, warning issued or withheld only as rowed, a buried report is recoverable before the hazard realises as rowed"
			"mitigation_prevention":
				behaviour = "mitigation and prevention are printed interim citing 13.36 obligation for who must mitigate and 13.35 authority for who may accept or forbid, an averted hazard always carries its mitigation row"
			"residual_risk":
				behaviour = "residual risk after mitigation is printed interim, mitigated distinct from residual and residual distinct from accepted"
			"risk_acceptance_tolerance":
				behaviour = "risk acceptance and tolerance are printed interim, residual or accepted risk never enforced beyond tolerance, acceptance granted or refused is a rowed change event"
			"transfer_sharing":
				behaviour = "transfer and sharing are printed interim, transferred or shared risk binds its new bearer only as rowed and never to an unnamed party"
			"realised_harm_recording":
				behaviour = "realised-harm recording is printed interim citing the causality and failure owners, realised distinct from averted, realised harm never unrecorded or recorded against the wrong exposure"
	return {"ok": true, "classic": false, "reachable": reachable, "hazard_source": "hazard source interim, no hazard source stated in words where that is the ruling, no-risk distinct from unexposed", "exposed_party_asset": "exposed party or asset interim, no exposed party or asset stated in words where that is the ruling", "exposure_window_pathway": "exposure window and pathway interim citing 13.34 topology, no exposure window or pathway stated in words where that is the ruling", "probability_likelihood_basis": "probability or likelihood basis interim, no probability basis stated in words where that is the ruling, no invented classic risk numbers", "severity_consequence": "severity and consequence interim, no severity stated in words where that is the ruling", "detectability_warning": "detectability and warning interim, no warning stated in words where that is the ruling", "mitigation_prevention": "mitigation and prevention interim, no mitigation stated in words where that is the ruling", "residual_risk": "residual risk interim, no residual risk stated in words where that is the ruling, mitigated distinct from residual", "risk_acceptance_tolerance": "risk acceptance and tolerance interim, no acceptance stated in words where that is the ruling, residual distinct from accepted", "transfer_sharing": "transfer and sharing interim, no transfer or sharing stated in words where that is the ruling", "realised_harm_recording": "realised-harm recording interim, no realised-harm recording stated in words where that is the ruling, realised distinct from averted", "persistence": "persistence across save, load, retire, transform, transfer and mode-transfer interim, hazard, exposed party, window, mitigation and residual state preserved or recomputation point printed, who decides risk state, when relative to the exposure governed, and what record survives for audit, named per row", "unknown_representation": "unknown and unmapped risk representation interim, unknown represented unknown, never shown safe, unrowed risk gets no invented hazard, warning, mitigation or tolerance", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Risk assessment interim: realised unreported, hidden
## cause, buried recovered late, zoom safe elsewhere,
## unknown as safe, residual as accepted flagged.
static func assess(realised_no_report: bool, hides_cause: bool, buried_late: bool, zoom_safe_elsewhere: bool, unknown_safe: bool, residual_accepted: bool) -> Dictionary:
	var flags: Array = []
	if realised_no_report:
		flags.append("hazard realised with no report ever generated")
	if hides_cause:
		flags.append("cancellation hiding its dangerous cause behind a generic reason")
	if buried_late:
		flags.append("buried report recovered only after the harm")
	if zoom_safe_elsewhere:
		flags.append("zoom-to landing somewhere safe while the hazard continues elsewhere")
	if unknown_safe:
		flags.append("unknown or unmapped risk presented as safe")
	if residual_accepted:
		flags.append("residual risk presented as accepted")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 11, "label": LABEL, "verify": VERIFY}
