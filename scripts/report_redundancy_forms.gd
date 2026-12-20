class_name ReportRedundancyForms
extends RefCounted
## Prompt 13.50 sole owner: report redundancy forms.
## Host Prompt 13.49 cited, restated none; cites
## failure 47 and dependency 60 (activation),
## equivalence 49 and custody 61 (equivalence),
## cost 55 and interruption 64 (switchover),
## capacity 56 and granularity 63 (degradation),
## lifecycle 41 and reversibility 57 (restoration),
## provenance 48 (recording), propagation 66 (host
## succession), 70.62 redundancy template, registers
## 140.47/444.44 by label; none restated. No live
## consumers rewired, no screen changed.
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
## Zero redundan/backup/standby/substitute/failover/
## switchover/degraded tokens in genuine announcements
## and interface text (grep verified, 0 hits in both;
## d_init hits are AUTOBACKUP save copying only, not a
## report redundancy rule). No primary subject, backup
## or substitute, redundancy kind, equivalence
## requirement, activation trigger, switchover rule or
## cost, degraded capability, restoration rule or
## redundancy recording rule is evidenced for reports,
## and no classic report redundancy behaviour exists
## to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-67-01-F19-13-50-redundancy,
## VERIFY-147-01-F18-13-50-redundancy, template 70.62.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-147-01-F18-13-50-redundancy"
const SPEC_VERIFY := "VERIFY-67-01-F19-13-50-redundancy"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "primary_subject_evidenced": false, "backup_substitute_subject_evidenced": false, "redundancy_kind_evidenced": false, "equivalence_requirement_evidenced": false, "activation_trigger_evidenced": false, "switchover_rule_cost_evidenced": false, "degraded_capability_evidenced": false, "restoration_rule_evidenced": false, "redundancy_recording_evidenced": false}
const SURFACES := ["announcement_reports", "combat_reports", "job_cancellation_reports", "stock_and_wealth_reports", "noble_and_justice_reports", "report_filtering_and_dismissal"]
const FORMS := ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_reports": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
	"combat_reports": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
	"job_cancellation_reports": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "restoration_rule", "redundancy_recording"],
	"stock_and_wealth_reports": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
	"noble_and_justice_reports": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "redundancy_recording"],
	"report_filtering_and_dismissal": ["primary_subject", "backup_substitute_subject", "redundancy_kind", "equivalence_requirement", "activation_trigger", "switchover_rule_cost", "degraded_capability", "restoration_rule", "redundancy_recording"],
}
const HAZARDS := {
	"one_event_announced_twice_as_two_events": "repaired interim",
	"degraded_summary_presented_complete_primary": "repaired interim",
	"backup_unrowed_trigger_or_ineligible_substitute": "repaired interim",
	"switchover_cost_silently_invented": "repaired interim",
	"restoration_collapsed_into_switchover": "repaired interim",
	"contested_substitute_settled_or_no_backup_unavailable": "repaired interim",
}
## One census row interim: surface x redundancy form,
## full 70.62 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"primary_subject":
				behaviour = "the primary subject, a primary report channel as rowed, is printed interim, primary-active distinct from backup-active, backup-active from substituted, substituted from degraded, degraded from failed-over, failed-over from restored, restored from no-backup, no-backup from backup-unavailable, backup-unavailable from contested-substitute, degraded from primary-active, absence of a backup, an equivalence path or a restoration path stated in words never left blank, a surface with no backup printing its no-backup row explicitly, one event never announced twice as two events"
			"backup_substitute_subject":
				behaviour = "the backup or substitute subject, drawn from a duplicate announcement, a substitute summary, a degraded abbreviated report or a standby log entry as rowed and never assumed, is printed interim, an ineligible substitute refused, contested substitutes resolved only as rowed or left contested and never presented as settled"
			"redundancy_kind":
				behaviour = "the redundancy kind, duplicate, standby, substitute, degraded-mode or none as rowed, is printed interim, no-backup never presented as backup-unavailable, degraded never presented as full primary capability"
			"equivalence_requirement":
				behaviour = "the equivalence requirement, what a substitute must match, is printed interim citing equivalence (round 49) and custody (round 61), an ineligible substitute refused rather than accepted"
			"activation_trigger":
				behaviour = "the activation trigger is printed interim citing failure (round 47) and dependency (round 60), activation refusing any unrowed trigger, a primary report channel being filtered while a rowed duplicate still records the event only where rowed"
			"switchover_rule_cost":
				behaviour = "the switchover rule and cost are printed interim citing cost (round 55) and interruption (round 64), switchover cost never silently invented contrary to rows and no invented classic cost presented"
			"degraded_capability":
				behaviour = "degraded capability while on backup, precisely what capability is reduced, is printed interim citing capacity (round 56) and granularity (round 63), a substitute summary carrying reduced detail only where rowed, a degraded summary never presented as the complete primary report"
			"restoration_rule":
				behaviour = "the restoration or return-to-primary rule, how and when return to primary happens, is printed interim citing lifecycle (round 41) and reversibility (round 57), restoration its own transition never collapsed into switchover so return never happens instantly and free, full reporting resuming only under its restoration row"
			"redundancy_recording":
				behaviour = "redundancy recording is printed interim citing provenance (round 48), whether each activation, switchover, degradation and restoration event is recorded, where, and whether it survives save, load and destruction stated, no-backup never carrying a backup, trigger, switchover, degradation or restoration ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "primary_subject": "primary subject interim (primary report channel as rowed), no primary stated in words where that is the ruling, primary-active distinct from backup-active, degraded from primary-active, no-backup from backup-unavailable", "backup_substitute_subject": "backup/substitute subject interim (duplicate announcement/substitute summary/degraded abbreviated report/standby log entry as rowed), no backup stated in words where that is the ruling, contested-substitute distinct from backup-unavailable", "redundancy_kind": "redundancy kind interim (duplicate/standby/substitute/degraded-mode/none as rowed), none stated in words where that is the ruling", "equivalence_requirement": "equivalence requirement interim, what a substitute must match, no equivalence path stated in words where that is the ruling", "activation_trigger": "activation trigger interim, no trigger stated in words where that is the ruling, unrowed triggers refused", "switchover_rule_cost": "switchover rule and cost interim, no switchover stated in words where that is the ruling, cost never invented", "degraded_capability": "degraded capability while on backup interim, reduced capability stated precisely, degraded distinct from substituted and from failed-over", "restoration_rule": "restoration/return-to-primary rule interim, no restoration path stated in words where that is the ruling, restored distinct from failed-over", "redundancy_recording": "redundancy recording interim, no record stated in words where that is the ruling, no-backup never carrying a backup, trigger, switchover, degradation or restoration ruling", "persistence": "persistence across save, load, transform and transfer interim, primary and backup identity, active side, degraded state and contested state preserved or recomputation point printed, primary/backup/switchover/restore rowed transitions, a reload neither reactivating a backup from an unrowed trigger nor restoring primary without its restoration row, a contradicted row reopens its Check", "unknown_redundancy": "unknown redundancy interim, unknown represented unknown, never shown as primary-active, backup-active, degraded, no-backup or backup-unavailable, unrowed redundancy gets no invented backup, trigger, cost or restoration ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Redundancy assessment interim: one event announced
## twice as two events, degraded summary presented as
## the complete primary report, backup activated from
## an unrowed trigger or an ineligible substitute
## accepted, switchover cost silently invented,
## restoration collapsed into switchover, contested
## substitute presented as settled or no-backup as
## backup-unavailable flagged.
static func assess(one_event_announced_twice_as_two_events: bool, degraded_summary_presented_complete_primary: bool, backup_unrowed_trigger_or_ineligible_substitute: bool, switchover_cost_silently_invented: bool, restoration_collapsed_into_switchover: bool, contested_substitute_settled_or_no_backup_unavailable: bool) -> Dictionary:
	var flags: Array = []
	if one_event_announced_twice_as_two_events:
		flags.append("one event announced twice as two events")
	if degraded_summary_presented_complete_primary:
		flags.append("a degraded summary presented as the complete primary report")
	if backup_unrowed_trigger_or_ineligible_substitute:
		flags.append("backup activated from an unrowed trigger or an ineligible substitute accepted")
	if switchover_cost_silently_invented:
		flags.append("switchover cost silently invented contrary to rows")
	if restoration_collapsed_into_switchover:
		flags.append("restoration collapsed into switchover so return to primary happens instantly and free")
	if contested_substitute_settled_or_no_backup_unavailable:
		flags.append("contested substitute presented as settled, or no-backup presented as backup-unavailable")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
