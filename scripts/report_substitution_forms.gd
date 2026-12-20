class_name ReportSubstitutionForms
extends RefCounted
## Prompt 13.65 sole owner: report substitution forms.
## Host Prompt 13.64 cited, restated none; cites
## saturation 81, equivalence 49; selection 50,
## redundancy 67; identity 58, failure 47;
## absence 43, signalling 77, 70.77 substitution
## template, registers 140.62/444.59 by label;
## none restated. No live consumers rewired,
## no screen changed.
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
## Zero substitut/equivalen/eligib/revert/degraded/
## proxy tokens in genuine announcements, interface
## and d_init text (grep verified, 0 hits in all
## three). No substituted subject, substitution
## source, substitution kind, eligibility condition,
## equivalence basis, loss or penalty rule, reversion
## trigger, substitution display rule or substitution
## recording rule is evidenced for reports, and no
## classic report substitution behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-82-01-F19-13-65-substitution,
## VERIFY-162-01-F18-13-65-substitution, template 70.77.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-162-01-F18-13-65-substitution"
const SPEC_VERIFY := "VERIFY-82-01-F19-13-65-substitution"

const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "substituted_subject_evidenced": false, "substitution_source_evidenced": false, "substitution_kind_evidenced": false, "eligibility_condition_evidenced": false, "equivalence_basis_evidenced": false, "loss_or_penalty_rule_evidenced": false, "reversion_trigger_evidenced": false, "substitution_display_rule_evidenced": false, "substitution_recording_evidenced": false}
const SURFACES := ["announcement_and_report_entries", "combat_and_hunting_reports", "production_and_mandate_reports", "alert_and_warning_entries", "history_and_chronicle_entries"]
const FORMS := ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_and_report_entries": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
	"combat_and_hunting_reports": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
	"production_and_mandate_reports": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
	"alert_and_warning_entries": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
	"history_and_chronicle_entries": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "substitution_display_rule", "substitution_recording"],
}
const HAZARDS := {
	"substitute_displayed_reverted_second_shares_substitute": "repaired interim",
	"reverted_returns_original_after_reload_no_original_rowed": "repaired interim",
	"substituted_unrowed_source": "repaired interim",
	"accepted_unrowed_eligibility": "repaired interim",
	"loss_invented_contrary_to_rows": "repaired interim",
	"no_substitution_collapsed_original": "repaired interim",
}
## One census row interim: surface x substitution form,
## full 70.77 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"substituted_subject":
				behaviour = "the substituted subject, a report entry, an announcement entry, an alert entry, a mandate entry, a chronicle entry or no substituted subject at all exactly as rowed and never assumed, is printed interim citing saturation (round 81) and equivalence (round 49), original distinct from eligible, eligible from substituting, substituting from substituted, substituted from degraded, degraded from reverting, reverting from reverted, reverted from refused, refused from no-substitution, substituted from original, absence of a substituted subject, a substitution source, a substitution kind, an eligibility condition, an equivalence basis, a loss or penalty rule, a reversion trigger or a substitution display rule stated in words never left blank, a surface with no substitution at all printing its no-substitution row explicitly, a report list never displaying a substitute entry for a report whose rowed substitution was reverted while a second report silently shares that substitute"
			"substitution_source":
				behaviour = "the substitution source, report category, announcement designation, alert state, a history state or no substitution source as rowed and never assumed, is printed interim citing redundancy (round 67) and identity (round 58), substituting only on the rowed rule, never by display accident or an unrowed source, a case never substituted from an unrowed source"
			"substitution_kind":
				behaviour = "the substitution kind exactly as rowed and never a blended or unnamed kind is printed interim citing equivalence (round 49), substituted or degraded presentation only where rowed, at its rowed kind and with its rowed equivalence outcome, degraded never presented as substituted"
			"eligibility_condition":
				behaviour = "the eligibility condition exactly as rowed and never a blended or unnamed condition is printed interim citing selection (round 50) and failure (round 47), with no invented classic condition, eligibility stated before a case counts as eligible, eligible kept strictly apart from original and from substituting, a case never accepted under an unrowed eligibility condition"
			"equivalence_basis":
				behaviour = "the equivalence basis exactly as rowed and never a blended or unnamed basis is printed interim citing equivalence (round 49) and redundancy (round 67), what equivalence is kept, reduced or withdrawn stated, a degraded substitute never presented as equivalent contrary to rows, substituted kept strictly apart from degraded"
			"loss_or_penalty_rule":
				behaviour = "the loss or penalty rule deciding each case before it counts as eligible, substituting, substituted, degraded, reverting, reverted or refused is printed interim citing failure (round 47) and absence (round 43), loss never invented contrary to rows, whether substituted cases are held, degraded, prioritised, merged, released or left unsubstituted stated, degraded kept strictly apart from substituted"
			"reversion_trigger":
				behaviour = "the reversion trigger, what is kept or withdrawn, and when a case counts as reverted rather than reverting are printed interim citing absence (round 43) and identity (round 58), with no invented trigger, reverted never presented as original, a reverted substitution never returning as merely original after save and load where no original state was rowed"
			"substitution_display_rule":
				behaviour = "the substitution display rule is printed interim citing signalling (round 77), whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether substitution source, substitution kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden, stated, no-substitution never collapsed into original"
			"substitution_recording":
				behaviour = "substitution recording is printed interim citing redundancy (round 67), whether each eligibility, substitution, degradation, refusal and reversion event is recorded, where, and whether it survives save, load and destruction stated, no-substitution never carrying a substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule or reversion trigger"
	return {"ok": true, "classic": false, "reachable": reachable, "substituted_subject": "substituted subject interim (report entry/announcement entry/alert entry/mandate entry/chronicle entry/no substituted subject as rowed), no substituted subject stated in words where that is the ruling, original distinct from eligible, reverted from no-substitution, substituted from original", "substitution_source": "substitution source interim (report category/announcement designation/alert state/history state/no substitution source as rowed), no substitution source stated in words where that is the ruling, case never substituted from an unrowed source", "substitution_kind": "substitution kind interim exactly as rowed, no substitution kind stated in words where that is the ruling, never a blended or unnamed kind, degraded distinct from substituted", "eligibility_condition": "eligibility condition interim exactly as rowed, no condition stated in words where that is the ruling, no invented classic condition, eligible distinct from original, case never accepted under an unrowed eligibility condition", "equivalence_basis": "equivalence basis interim exactly as rowed, no basis stated in words where that is the ruling, kept/reduced/withdrawn stated, degraded substitute never presented as equivalent contrary to rows", "loss_or_penalty_rule": "loss or penalty rule interim, no rule stated in words where that is the ruling, loss never invented contrary to rows, substituted cases held/degraded/prioritised/merged/released/left unsubstituted as rowed", "reversion_trigger": "reversion trigger interim, what is kept or withdrawn stated, reverted distinct from reverting and from original", "substitution_display_rule": "substitution display rule interim, all nine variants distinguishable as rowed, shown or hidden stated, no-substitution never collapsed into original", "substitution_recording": "substitution recording interim, no record stated in words where that is the ruling, no-substitution never carrying a substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule or reversion trigger", "persistence": "persistence across save, load, transform and transfer interim, substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger and substitution display state preserved or recomputation point printed, original/substitute/reversion rowed transitions, a reload neither returning a reverted substitution as merely original where no original was rowed nor displaying a substitute for a reverted case, a contradicted row reopens its Check", "unknown_substitution": "unknown substitution interim, unknown represented unknown, never shown as original, eligible, substituting, substituted, degraded, reverting, reverted, refused or no-substitution, unrowed substitution gets no invented source, eligibility or equivalence ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Substitution assessment interim: substitute for
## reverted, reverted returning original, unrowed
## source, unrowed eligibility, invented loss,
## no-substitution collapsed flagged.
static func assess(substitute_displayed_reverted_second_shares_substitute: bool, reverted_returns_original_after_reload_no_original_rowed: bool, substituted_unrowed_source: bool, accepted_unrowed_eligibility: bool, loss_invented_contrary_to_rows: bool, no_substitution_collapsed_original: bool) -> Dictionary:
	var flags: Array = []
	if substitute_displayed_reverted_second_shares_substitute:
		flags.append("a report list displaying a substitute entry for a report whose rowed substitution was reverted while a second report silently shares that substitute")
	if reverted_returns_original_after_reload_no_original_rowed:
		flags.append("a reverted report substitution returning as merely original after save and load where no original state was rowed")
	if substituted_unrowed_source:
		flags.append("a case substituted from an unrowed source")
	if accepted_unrowed_eligibility:
		flags.append("a case accepted under an unrowed eligibility condition")
	if loss_invented_contrary_to_rows:
		flags.append("loss invented contrary to rows")
	if no_substitution_collapsed_original:
		flags.append("no-substitution collapsed into original")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
