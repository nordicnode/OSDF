class_name ReportDependencyForms
extends RefCounted
## Prompt 13.43 sole owner: report dependency forms.
## Host Prompt 13.42 cited, restated none; cites
## precedence 35, selection 50, topology 51, authority 52,
## obligation 53, causality 42, capacity 56,
## representation 59, 70.55 dependency template, registers
## 140.40/444.37 by label; none restated. No live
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
## depend/prerequisite/waiv/cascade/cycle/unblock tokens in
## genuine announcements, interface and d_init text (grep
## verified; block hits are COMBAT_BLOCK, BLOCK_FIRE and
## blocks-stockpile keybinds only). No report prerequisite,
## dependency kind, satisfaction, blocking/unblocking,
## cascade, cycle, waiver/substitution or recording rule is
## evidenced for reports, and no classic report dependency
## behaviour exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-60-01-F19-13-43-dependency,
## VERIFY-140-01-F18-13-43-dependency, template 70.55.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-140-01-F18-13-43-dependency"
const SPEC_VERIFY := "VERIFY-60-01-F19-13-43-dependency"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "dependent_subject_evidenced": false, "prerequisite_requirement_evidenced": false, "dependency_kind_evidenced": false, "satisfaction_state_evidenced": false, "blocking_waiting_evidenced": false, "unblocking_trigger_evidenced": false, "cascade_on_prerequisite_loss_evidenced": false, "dependency_cycle_evidenced": false, "waiver_substitution_evidenced": false, "dependency_recording_evidenced": false}
const SURFACES := ["report_creation", "announcement_and_display", "report_reading_acknowledgement", "legends_history_dependents", "report_persistence_migration"]
const FORMS := ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_on_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_creation": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_on_prerequisite_loss", "waiver_substitution", "dependency_recording"],
	"announcement_and_display": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_on_prerequisite_loss", "waiver_substitution", "dependency_recording"],
	"report_reading_acknowledgement": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_on_prerequisite_loss", "waiver_substitution", "dependency_recording"],
	"legends_history_dependents": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_on_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"],
	"report_persistence_migration": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_on_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"],
}
const HAZARDS := {
	"unsatisfied_subject_date_announced": "repaired interim",
	"acknowledgement_never_unblocks": "repaired interim",
	"subject_deletion_dangling_no_cascade": "repaired interim",
	"report_legends_cycle_undetected": "repaired interim",
	"waiver_ungranted_actor": "repaired interim",
	"blocked_shown_satisfied": "repaired interim",
}
## One census row interim: surface x dependency form,
## full 70.55 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"dependent_subject":
				behaviour = "what depends on what to start, continue or complete is printed interim citing precedence (round 35) and topology (round 51), no-dependency rows printing no dependent invented"
			"prerequisite_requirement":
				behaviour = "the event, named subject, date, number, audience, acknowledgement or stored-record prerequisite is printed interim citing representation (round 59) and obligation (round 53), a report never announcing an event whose subject or date prerequisite was never satisfied"
			"dependency_kind":
				behaviour = "hard, soft, partial or alternative kind is printed interim citing authority (round 52) and capacity (round 56), a dependent never proceeding on an unsatisfied hard prerequisite"
			"satisfaction_state":
				behaviour = "satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken or no-dependency state and who judges it are printed interim citing selection (round 50) and causality (round 42), satisfied distinct from waived or substituted, partially-satisfied distinct from blocked, cyclic distinct from broken, no-dependency distinct from unsatisfied, blocked or partially-satisfied never presented as satisfied"
			"blocking_waiting":
				behaviour = "what blocks or waits, including a queued announcement blocking later reports and dependents waiting on player attention, is printed interim citing precedence and capacity, a blocked dependent never unblocking without its trigger"
			"unblocking_trigger":
				behaviour = "the trigger that unblocks, including acknowledgement given, is printed interim citing authority and obligation, a dependent blocked awaiting acknowledgement that is given always unblocking as rowed, never staying blocked"
			"cascade_on_prerequisite_loss":
				behaviour = "cascade on prerequisite loss, revocation or destruction mid-course, including subject deletion and dismissal unread, is printed interim citing topology and failure owners, deletion of a report subject never leaving announcement and legends dependents dangling with no cascade, cascade never absent or beyond rowed dependents"
			"dependency_cycle":
				behaviour = "cycle formation, detection and breaking, including a report depending on a legends entry that depends on the report, are printed interim citing topology, an undetected cycle never deadlocking silently, cyclic never presented as merely waiting"
			"waiver_substitution":
				behaviour = "waiver or substitution of a prerequisite, including a generic subject for a subjectless report, and the actor granted it are printed interim citing authority and obligation, waiver or substitution never by an actor the row does not grant, waived or substituted never presented as originally satisfied"
			"dependency_recording":
				behaviour = "dependency recording is printed interim citing provenance and persistence, dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver rulings recorded in rowed form or stated unrecorded in words, no-dependency never carrying a prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle or waiver ruling"
	return {"ok": true, "classic": false, "reachable": reachable, "dependent_subject": "dependent subject interim, no subject stated in words where that is the ruling", "prerequisite_requirement": "prerequisite/requirement interim, no prerequisite stated in words where that is the ruling", "dependency_kind": "dependency kind interim (hard/soft/partial/alternative), no kind stated in words where that is the ruling", "satisfaction_state": "satisfaction state interim, no satisfaction stated in words where that is the ruling, satisfied distinct from waived/substituted, partially-satisfied distinct from blocked, cyclic distinct from broken, no-dependency distinct from unsatisfied", "blocking_waiting": "blocking/waiting interim, no blocking stated in words where that is the ruling", "unblocking_trigger": "unblocking trigger interim, no trigger stated in words where that is the ruling", "cascade_on_prerequisite_loss": "cascade on prerequisite loss interim, no cascade stated in words where that is the ruling", "dependency_cycle": "dependency cycle interim, no cycle stated in words where that is the ruling, cyclic never presented as merely waiting", "waiver_substitution": "waiver/substitution of prerequisite interim, no waiver/substitution stated in words where that is the ruling, waived/substituted never presented as originally satisfied", "dependency_recording": "dependency recording interim, no record stated in words where that is the ruling, no-dependency never carrying a prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle or waiver ruling", "persistence": "persistence across save, load, transform and transfer interim, dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle, waiver and record preserved or recomputation point printed including re-judging on load, satisfying, withdrawing and substituting prerequisites, blocking, unblocking, cascade on loss, cycle formation and breaking and waiver rowed change events with named actors and triggers, including satisfaction after blocking and withdrawal after satisfaction", "unknown_dependency": "unknown and unmapped dependency interim, unknown represented unknown, never shown as satisfied or silently waived, unrowed dependency gets no invented prerequisite, kind or satisfaction ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Dependency assessment interim: unsatisfied subject/date
## announced, acknowledgement never unblocking, subject
## deletion dangling with no cascade, undetected
## report-legends cycle, waiver by ungranted actor, blocked
## shown satisfied flagged.
static func assess(unsatisfied_subject_date_announced: bool, acknowledgement_never_unblocks: bool, subject_deletion_dangling_no_cascade: bool, report_legends_cycle_undetected: bool, waiver_ungranted_actor: bool, blocked_shown_satisfied: bool) -> Dictionary:
	var flags: Array = []
	if unsatisfied_subject_date_announced:
		flags.append("report announcing an event whose subject or date prerequisite was never satisfied")
	if acknowledgement_never_unblocks:
		flags.append("dependent blocked awaiting acknowledgement that is given but never unblocks")
	if subject_deletion_dangling_no_cascade:
		flags.append("deletion of a report subject leaving announcement and legends dependents dangling with no cascade")
	if report_legends_cycle_undetected:
		flags.append("report and legends entry each depending on the other with the cycle undetected")
	if waiver_ungranted_actor:
		flags.append("completeness waiver by an actor the row does not grant")
	if blocked_shown_satisfied:
		flags.append("blocked or partially-satisfied dependency presented as satisfied")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
