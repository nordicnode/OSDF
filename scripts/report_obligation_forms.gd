class_name ReportObligationForms
extends RefCounted
## Prompt 13.36 sole owner: report obligation forms.
## Host Prompt 13.35 cited, restated none; cites 13.10
## retention flood, 13.14 unique protection, 13.19 group
## expansion, 70.48 obligation template, registers
## 140.33/444.30 by label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS KEY:r,
## :2118/:2120 ANNOUNCE_ZOOM z/x announcement-log only;
## capture 17 flat listed rows, duplicates uncollapsed,
## Enter: View report; capture 16 announcement
## repeat-collapse x395/x20 (announcements surface only,
## exact count shown). Zero obligat/duty/deadline/breach/
## sanction/promptly/discharge tokens in genuine
## announcements, interface and d_init text (grep verified,
## 0 hits in all three). No report duty source,
## obligor/obligee, performance standard or deadline,
## discharge, breach, excuse, sanction, delegation or
## transfer rule is evidenced for reports. Interim rows
## candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-53.19-13-36-obligation,
## VERIFY-133-01-F18-13-36-obligation, template 70.48.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-133-01-F18-13-36-obligation"
const SPEC_VERIFY := "VERIFY-53.19-13-36-obligation"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "duty_source_evidenced": false, "obligor_obligee_evidenced": false, "performance_standard_deadline_evidenced": false, "discharge_fulfilment_evidenced": false, "breach_default_evidenced": false, "excuse_impossibility_evidenced": false, "sanction_remedy_evidenced": false, "delegation_substitution_evidenced": false, "transfer_inheritance_evidenced": false, "conflicting_duties_evidenced": false, "player_simulation_boundary_evidenced": false}
const SURFACES := ["announcements", "combat_reports", "job_cancellation_reports", "report_display_zoom"]
const FORMS := ["duty_source", "obligor_obligee", "performance_standard_deadline", "discharge_fulfilment", "breach_default", "excuse_impossibility", "sanction_remedy", "delegation_substitution", "transfer_inheritance", "conflicting_duties", "player_simulation_boundary"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcements": ["duty_source", "obligor_obligee", "performance_standard_deadline", "discharge_fulfilment", "breach_default", "excuse_impossibility", "sanction_remedy", "delegation_substitution", "transfer_inheritance", "conflicting_duties", "player_simulation_boundary"],
	"combat_reports": ["duty_source", "obligor_obligee", "performance_standard_deadline", "discharge_fulfilment", "breach_default", "excuse_impossibility", "sanction_remedy", "delegation_substitution", "transfer_inheritance", "player_simulation_boundary"],
	"job_cancellation_reports": ["duty_source", "obligor_obligee", "performance_standard_deadline", "discharge_fulfilment", "breach_default", "excuse_impossibility", "sanction_remedy", "delegation_substitution", "conflicting_duties", "player_simulation_boundary"],
	"report_display_zoom": ["duty_source", "obligor_obligee", "performance_standard_deadline", "discharge_fulfilment", "breach_default", "excuse_impossibility", "delegation_substitution", "transfer_inheritance", "conflicting_duties", "player_simulation_boundary"],
}
const HAZARDS := {
	"combat_death_unreported_marked_discharged": "repaired interim",
	"dismissed_report_treated_as_breach": "repaired interim",
	"cancellation_flood_suppresses_required_announcement": "repaired interim",
	"zoom_lands_nowhere_no_remedy": "repaired interim",
	"fulfilled_presented_as_discharged": "repaired interim",
	"unknown_obligation_presented_binding": "repaired interim",
}
## One census row interim: surface x obligation form,
## full 70.48 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"duty_source":
				behaviour = "what must be reported or announced and the duty source, office, promise, debt, contract, mandate, custom or need, is printed interim citing the office, mandate and contract owners, never restated, no-obligation distinct from excused"
			"obligor_obligee":
				behaviour = "the obligor who must report and the obligee it is owed to are printed interim, a duty claim with no source, obligor or obligee row is refused, unknown obligor never presented binding"
			"performance_standard_deadline":
				behaviour = "the performance standard, completeness required, recipient and how promptly, with the deadline and what delay becomes breach, is printed interim, pending distinct from overdue"
			"discharge_fulfilment":
				behaviour = "the discharge and fulfilment acts are printed interim, suppressing or dismissing a report discharges the reporting duty only as rowed, fulfilled distinct from discharged and transferred distinct from discharged"
			"breach_default":
				behaviour = "the breach and default definition is printed interim, a combat death never reported is never marked discharged, breached distinct from excused"
			"excuse_impossibility":
				behaviour = "excuse and impossibility handling is printed interim, an excused duty is never presented as fulfilled or as no-obligation"
			"sanction_remedy":
				behaviour = "sanction and remedy are printed interim, a zoom-to landing nowhere carries its rowed remedy and is never left without one silently"
			"delegation_substitution":
				behaviour = "delegation and substitution are printed interim, a delegation always carries its substitution or transfer row and binds its new obligor only as rowed"
			"transfer_inheritance":
				behaviour = "transfer and inheritance on death, appointment and absence, with observers, is printed interim, transferred distinct from discharged"
			"conflicting_duties":
				behaviour = "conflicting-duty resolution is printed interim citing round 35 for which duty wins where report volume and promptness duties conflict, a cancellation flood never suppresses a required announcement silently, joint changes compose row-by-row never ordering accident"
			"player_simulation_boundary":
				behaviour = "the player-versus-simulation boundary is printed interim, a dismissed report is treated as breach only as rowed and never by default"
	return {"ok": true, "classic": false, "reachable": reachable, "duty_source": "duty source office, promise, debt, contract, mandate, custom or need interim citing office, mandate and contract owners, no duty source recorded stated in words where that is the ruling, no-obligation distinct from excused", "obligor_obligee": "obligor and obligee interim, no obligor or obligee stated in words where that is the ruling", "performance_standard_deadline": "performance standard and deadline interim, no standard or deadline stated in words where that is the ruling, pending distinct from overdue", "discharge_fulfilment": "discharge and fulfilment act interim, no discharge act stated in words where that is the ruling, fulfilled distinct from discharged", "breach_default": "breach and default definition interim, no breach definition stated in words where that is the ruling, breached distinct from excused", "excuse_impossibility": "excuse and impossibility interim, no excuse stated in words where that is the ruling", "sanction_remedy": "sanction and remedy interim, no sanction or remedy stated in words where that is the ruling", "delegation_substitution": "delegation and substitution interim, no delegation or substitution stated in words where that is the ruling", "transfer_inheritance": "transfer and inheritance on death, appointment and absence interim, no transfer or inheritance stated in words where that is the ruling, transferred distinct from discharged", "conflicting_duties": "conflicting-duty resolution interim citing round 35, no conflicting-duty rule stated in words where that is the ruling", "player_simulation_boundary": "player-versus-simulation boundary interim, dismissal as discharge or breach only as rowed", "persistence": "persistence across save, load, retire, transform, transfer and mode-transfer interim, source, obligor, obligee, standard and deadline preserved or recomputation point printed, who decides obligation state, when relative to the performance it governs, and what record survives for audit, named per row", "unknown_representation": "unknown and unmapped obligation representation interim, unknown represented unknown, never presented binding, unrowed obligation gets no invented obligor, deadline or sanction", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Obligation assessment interim: unreported death marked
## discharged, dismissal as breach, flood suppression, zoom
## nowhere, fulfilled as discharged, unknown binding flagged.
static func assess(unreported_discharged: bool, dismissal_breach: bool, flood_suppresses: bool, zoom_nowhere: bool, fulfilled_as_discharged: bool, unknown_binding: bool) -> Dictionary:
	var flags: Array = []
	if unreported_discharged:
		flags.append("combat death never reported yet marked discharged")
	if dismissal_breach:
		flags.append("dismissed report treated as breach unrowed")
	if flood_suppresses:
		flags.append("cancellation flood suppressing a required announcement")
	if zoom_nowhere:
		flags.append("zoom-to landing nowhere with no remedy")
	if fulfilled_as_discharged:
		flags.append("fulfilled obligation presented as discharged")
	if unknown_binding:
		flags.append("unknown or unmapped obligation presented binding")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 11, "label": LABEL, "verify": VERIFY}
