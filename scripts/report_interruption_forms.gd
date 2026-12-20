class_name ReportInterruptionForms
extends RefCounted
## Prompt 13.47 sole owner: report interruption forms.
## Host Prompt 13.46 cited, restated none; cites failure
## 47 and authority 52 (source), precedence 35 and
## selection 50 (priority), lifecycle 41 and persistence
## (suspension point, saved state), dependency 60 and
## reversibility 57 (resumption), cost 55 and capacity 56
## (cost), aggregation 46 (nesting), provenance 48
## (recording), granularity 63 host level only, 70.59
## interruption template, registers 140.44/444.41 by
## label; none restated. No live consumers rewired, no
## screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown). Zero
## report interruption/preemption/suspension/resumption/
## nesting tokens in genuine announcements, interface and
## d_init text (grep verified; interrupt hits are
## ADV_SLEEP_INTERRUPTED and COMBAT_EVENT_ATTACK_INTERRUPTED
## announcements, suspend hits CONSTRUCTION_SUSPENDED and
## LINKAGE_SUSPENDED announcements plus SUSPENDBUILDING and
## BUILDJOB_SUSPEND keybinds, nest hits nest-box and
## one-step keybinds, none a report interruption rule). No
## interruption source, priority, suspension point, saved
## state, resumption trigger/point, cost, nesting or
## recording rule is evidenced for reports, and no classic
## report interruption behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-64-01-F19-13-47-interruption,
## VERIFY-144-01-F18-13-47-interruption, template 70.59.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-144-01-F18-13-47-interruption"
const SPEC_VERIFY := "VERIFY-64-01-F19-13-47-interruption"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "interruptible_subject_evidenced": false, "interruption_source_evidenced": false, "preemption_priority_evidenced": false, "suspension_point_evidenced": false, "saved_state_evidenced": false, "resumption_trigger_evidenced": false, "resumption_point_evidenced": false, "interruption_cost_evidenced": false, "nested_interruption_evidenced": false, "interruption_recording_evidenced": false}
const SURFACES := ["announcement_generation", "combat_and_sparring_reports", "report_scrolling", "report_filtering", "report_dismissal"]
const FORMS := ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"announcement_generation": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "interruption_recording"],
	"combat_and_sparring_reports": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"],
	"report_scrolling": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "nested_interruption_handling", "interruption_recording"],
	"report_filtering": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"],
	"report_dismissal": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "interruption_cost", "nested_interruption_handling", "interruption_recording"],
}
const HAZARDS := {
	"reports_duplicated_or_dropped_across_suspension": "repaired interim",
	"resumed_report_view_stale_position_as_current": "repaired interim",
	"dismissed_reports_reappear_without_rowed_trigger": "repaired interim",
	"interrupted_by_unrowed_source_or_priority": "repaired interim",
	"nested_interruption_corrupts_outer_suspension": "repaired interim",
	"suspended_presented_running_or_abandoned_completed": "repaired interim",
}
## One census row interim: surface x interruption form,
## full 70.59 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"interruptible_subject":
				behaviour = "the interruptible subject, a report entry, a report list view or an announcement presentation, is printed interim citing granularity (round 63) for the host level only, running distinct from interrupted, interrupted from preempted, preempted from suspended, suspended from resumed, resumed from restarted, restarted from abandoned, abandoned from compensated, uninterruptible from running, no-interruption from running, absence of an interrupting source, a suspension point or a resumption path stated in words never left blank"
			"interruption_source":
				behaviour = "each source that may interrupt, danger, need, order, cancellation, incapacity, destruction, save/load or rowed equivalents, and each source that must queue or be ignored, are printed interim citing failure (round 47) and authority (round 52), work never interrupted by an unrowed source, a report list interrupted by a new announcement rowed explicitly"
			"preemption_priority":
				behaviour = "the priority comparison deciding preemption against queueing or ignoring is printed interim citing precedence (round 35) and selection (round 50), never interrupted at an unrowed priority, scrolling preempted by a pause screen rowed explicitly"
			"suspension_point":
				behaviour = "the exact point work may stop, immediately, at a safe boundary, or never, is printed interim citing lifecycle (round 41) and persistence, a suspended subject distinguishable from a running or abandoned one, never presented as running"
			"state_saved_on_suspension":
				behaviour = "what is saved on suspension, progress, inputs consumed, position, designation, partial output, claimant, and what is discarded, dropped or returned, are printed interim citing lifecycle (round 41) and persistence, suspension never losing or inventing progress, inputs or partial output contrary to rows, reports never duplicated or dropped across suspension"
			"resumption_trigger":
				behaviour = "the resumption trigger, who or what may resume, and any prerequisites rechecked, are printed interim citing dependency (round 60) and reversibility (round 57), dismissed reports never reappearing without a rowed trigger, report generation suspended by save and load rowed explicitly"
			"resumption_point":
				behaviour = "whether work continues from saved state, restarts from the beginning, compensates for partial work, or is abandoned outright, is printed interim citing dependency (round 60) and reversibility (round 57), resumption never continuing where rows promise restart or restarting where rows promise continue, abandoned work never silently completing, a resumed report view never showing a stale position as current"
			"interruption_cost":
				behaviour = "the interruption cost of each path, continue, restart, compensate or abandon, is printed interim citing cost (round 55) and capacity (round 56), no cost stated in words where that is the ruling"
			"nested_interruption_handling":
				behaviour = "how a second interruption of an already suspended subject stacks, which suspension resumes first, and what happens when the outer subject is abandoned while the inner one is live, are printed interim citing aggregation (round 46), nested interruption never corrupting the outer suspension"
			"interruption_recording":
				behaviour = "interruption recording is printed interim citing provenance (round 48), whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event is recorded, where, whether the interrupting source and saved progress show, and whether the record survives save, load and destruction of the subject stated, no-interruption never carrying a source, priority, suspension, resumption or nesting ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "interruptible_subject": "interruptible subject interim (report entry/report list view/announcement presentation), no subject stated in words where that is the ruling, running distinct from interrupted, uninterruptible from running", "interruption_source": "interruption source interim (danger/need/order/cancellation/incapacity/destruction/save-load as rowed, queue-or-ignore sources stated), no source stated in words where that is the ruling", "preemption_priority": "preemption priority interim, no priority stated in words where that is the ruling, preempted distinct from suspended", "suspension_point": "suspension point interim (immediately/safe boundary/never), no point stated in words where that is the ruling, suspended never presented as running", "state_saved_on_suspension": "state saved on suspension interim (progress/inputs/position/designation/partial output/claimant, discarded stated), no saved state stated in words where that is the ruling", "resumption_trigger": "resumption trigger interim, no trigger stated in words where that is the ruling, resumed distinct from restarted", "resumption_point": "resumption point interim (restart/continue/compensate/abandon), no resumption stated in words where that is the ruling, abandoned distinct from compensated, abandoned never presented as completed", "interruption_cost": "interruption cost interim, no cost stated in words where that is the ruling", "nested_interruption_handling": "nested interruption handling interim, no nesting stated in words where that is the ruling", "interruption_recording": "interruption recording interim, no record stated in words where that is the ruling, no-interruption never carrying a source, priority, suspension, resumption or nesting ruling", "persistence": "persistence across save, load, transform and transfer interim, subject, source, priority, suspension point, saved state, resumption trigger/point, cost, nesting and record preserved or recomputation point printed, interrupt, preempt, suspend, resume, restart and abandon rowed transitions with named sources and triggers, nested second interruption rowed", "unknown_interruption": "unknown interruption interim, unknown represented unknown, never shown as running, uninterruptible or no-interruption, unrowed interruption gets no invented source, priority or resumption ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Interruption assessment interim: reports duplicated or
## dropped across suspension, resumed view stale position
## as current, dismissed reports reappearing without a
## rowed trigger, interruption by an unrowed source or at
## an unrowed priority, nested interruption corrupting the
## outer suspension, suspended presented as running or
## abandoned as completed flagged.
static func assess(reports_duplicated_or_dropped_across_suspension: bool, resumed_report_view_stale_position_as_current: bool, dismissed_reports_reappear_without_rowed_trigger: bool, interrupted_by_unrowed_source_or_priority: bool, nested_interruption_corrupts_outer_suspension: bool, suspended_presented_running_or_abandoned_completed: bool) -> Dictionary:
	var flags: Array = []
	if reports_duplicated_or_dropped_across_suspension:
		flags.append("reports duplicated or dropped across suspension")
	if resumed_report_view_stale_position_as_current:
		flags.append("resumed report view showing a stale position as current")
	if dismissed_reports_reappear_without_rowed_trigger:
		flags.append("dismissed reports reappearing without a rowed trigger")
	if interrupted_by_unrowed_source_or_priority:
		flags.append("work interrupted by an unrowed source or at an unrowed priority")
	if nested_interruption_corrupts_outer_suspension:
		flags.append("nested interruption corrupting the outer suspension")
	if suspended_presented_running_or_abandoned_completed:
		flags.append("suspended subject presented as running, or abandoned work as completed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
