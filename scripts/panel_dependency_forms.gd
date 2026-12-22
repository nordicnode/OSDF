class_name PanelDependencyForms
extends RefCounted

## Prompt 16.40 sole owner: panel
## dependency forms -- prerequisite and
## satisfaction, blocking and
## unblocking, cascade, cycle and
## waiver table for room, zone and
## assignment panels, the dependency
## layer only. Distinct file and class
## PanelDependencyForms from Prompt
## 16.39 PanelRepresentationForms
## (panel_representation_forms.gd),
## Prompt 15.38
## LookPanelDependencyForms
## (look_panel_dependency_forms.gd)
## and every earlier panel owner 16 to
## 16.38 named in those files and their
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier
## panel designated-area
## dependency-form owner existed.
##
## Cited never restated: host Prompt
## 16.39 exactly as the spec states for
## 16.40, the single dependency record
## template 70.55 (dependent subject,
## prerequisite and requirement,
## dependency kind hard, soft, partial
## or alternative, satisfaction state,
## blocking and waiting, unblocking
## trigger, cascade on prerequisite
## loss, dependency cycle, waiver and
## substitution of prerequisite,
## dependency recording, boundary
## persistence, unknown and unmapped
## dependency, VERIFY status per row),
## subordinate registers 140.40 and
## 444.37 by label only, neighbours by
## label only (precedence round 35,
## selection round 50, topology round
## 51, authority round 52, obligation
## round 53, causality round 42,
## capacity round 56, representation
## round 59), and fixture contract
## 6.14. This insert mints no rival
## dependency vocabulary and prints
## only its own rows instantiating the
## 70.55 template; built before 70.55
## lands, its rows print labelled
## interim and the build reports
## PARTIAL naming 70.55.
##
## No faithful quirk -- a room or
## assignment dependent proceeding
## before enclosure, furniture or owner
## prerequisites were satisfied, a
## dependent blocked on room value that
## is reached but never unblocks, owner
## death or furniture removal leaving
## assignment and value dependents
## stale with no cascade, two
## assignments each requiring the other
## into deadlock, or an eligibility
## waiver by an actor the row does not
## grant -- is silently preserved or
## fixed; each of the exactly 5 hazards
## is ruled repaired interim below,
## labelled interim, project-chosen and
## non-classic, and no 6th hazard is
## invented. PARTIAL naming the 1 open
## row VERIFY-60-01-F22-16-40-
## dependency (owner Prompt 16.40, type
## EVIDENCE, deadline before consumers
## rely on this insert): classic
## 0.47.05 panel prerequisites, kinds,
## satisfaction, blocking and
## unblocking, cascade, cycle, waiver
## and substitution and recording for
## every row below are unpinned, no
## remembered classic behaviour and no
## invented classic dependency
## behaviour are baked in, every
## interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt
## and its consumers report PARTIAL
## naming it, never pass. Owner not yet
## wired into any live panel system.

const PROMPT_OWNER := "16.40"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-60-01-F22-16-40-dependency"
const VRF_IDS: Array[String] = [VRF_ID]
const SURFACES: Array[String] = [
	"room_zone_panel_formation",
	"assignment_owner_panels",
	"value_quality_dependent_use",
	"panel_change_rejudgement",
	"panel_persistence_transfer"]
const FORMS: Array[String] = [
	"dependent_subject",
	"prerequisite_requirement",
	"dependency_kind",
	"satisfaction_state",
	"blocking_waiting",
	"unblocking_trigger",
	"cascade_prerequisite_loss",
	"dependency_cycle",
	"waiver_substitution",
	"dependency_recording"]
const STEPS: Array[String] = [
	"start", "continue",
	"complete"]
const MATRIX := {
	"room_zone_panel_formation": {
		"dependent_subject": "subject_formation", "prerequisite_requirement": "prerequisite_formation",
		"dependency_kind": "kind_formation", "satisfaction_state": "satisfaction_formation",
		"blocking_waiting": "blocking_formation", "unblocking_trigger": "trigger_formation",
		"cascade_prerequisite_loss": "cascade_formation", "dependency_cycle": "cycle_formation",
		"waiver_substitution": "waiver_formation", "dependency_recording": "recording_formation"
	},
	"assignment_owner_panels": {
		"dependent_subject": "subject_assignment", "prerequisite_requirement": "prerequisite_assignment",
		"dependency_kind": "kind_assignment", "satisfaction_state": "satisfaction_assignment",
		"blocking_waiting": "blocking_assignment", "unblocking_trigger": "trigger_assignment",
		"cascade_prerequisite_loss": "cascade_assignment", "dependency_cycle": "cycle_assignment",
		"waiver_substitution": "waiver_assignment", "dependency_recording": "recording_assignment"
	},
	"value_quality_dependent_use": {
		"dependent_subject": "subject_value", "prerequisite_requirement": "prerequisite_value",
		"dependency_kind": "kind_value", "satisfaction_state": "satisfaction_value",
		"blocking_waiting": "blocking_value", "unblocking_trigger": "trigger_value",
		"cascade_prerequisite_loss": "cascade_value", "dependency_cycle": "cycle_value",
		"waiver_substitution": "waiver_value", "dependency_recording": "recording_value"
	},
	"panel_change_rejudgement": {
		"dependent_subject": "subject_change", "prerequisite_requirement": "prerequisite_change",
		"dependency_kind": "kind_change", "satisfaction_state": "satisfaction_change",
		"blocking_waiting": "blocking_change", "unblocking_trigger": "trigger_change",
		"cascade_prerequisite_loss": "cascade_change", "dependency_cycle": "cycle_change",
		"waiver_substitution": "waiver_change", "dependency_recording": "recording_change"
	},
	"panel_persistence_transfer": {
		"dependent_subject": "subject_persistence", "prerequisite_requirement": "prerequisite_persistence",
		"dependency_kind": "kind_persistence", "satisfaction_state": "satisfaction_persistence",
		"blocking_waiting": "blocking_persistence", "unblocking_trigger": "trigger_persistence",
		"cascade_prerequisite_loss": "cascade_persistence", "dependency_cycle": "cycle_persistence",
		"waiver_substitution": "waiver_persistence", "dependency_recording": "recording_persistence"
	}}
const SURFACE_ROWS := {
	"room_zone_panel_formation": {
		"dependency": "dependency interim: 1 room and zone panel formation by panel, room, zone, designated area, furniture, enclosure, assignment, owner, value, quality and stored assignment record",
		"subject": "subject interim: the dependent room or zone panel and its value dependents print as rowed, or no subject in words; a room or assignment dependent proceeding before enclosure, furniture or owner prerequisites were satisfied is rejected",
		"prerequisite": "prerequisite interim: designated area, furniture and enclosure prerequisites print as rowed, or no prerequisite in words; proceeding before enclosure, furniture or owner prerequisites were satisfied is rejected",
		"kind": "kind interim: whether designated area, furniture and enclosure prerequisites are hard, soft, partial or alternative prints as rowed, or no kind in words; a hard prerequisite is never treated as soft",
		"satisfaction": "satisfaction interim: whether a partial room satisfies value dependents, and who judges it, prints as rowed, or no satisfaction in words; partially-satisfied is never presented as satisfied",
		"blocking": "blocking interim: what blocks formation when a required furniture item is removed prints as rowed, or no blocking in words; blocked is never presented as satisfied",
		"trigger": "trigger interim: the unblocking trigger restoring designated area, furniture or enclosure prints as rowed, or no trigger in words; a blocked dependent never unblocks without its trigger and always unblocks on it",
		"cascade": "cascade interim: furniture removal or enclosure loss cascading to assignment and value dependents prints as rowed, or no cascade in words; owner death or furniture removal leaving assignment and value dependents stale with no cascade is rejected",
		"cycle": "cycle interim: any cycle between room, zone and assignment prerequisites prints as rowed, or no cycle in words; an undetected cycle deadlocking silently is rejected",
		"waiver": "waiver interim: who may waive or substitute a designated area, furniture or enclosure prerequisite prints as rowed, or no waiver-substitution in words; waiver or substitution by an actor the row does not grant is rejected",
		"recording": "recording interim: forming, blocking, unblocking, cascading, cycling and waiving room and zone panels record with dependent, prerequisite, kind and satisfaction state",
		"display": "dependency display interim: the panel states the room or zone, its owner and assignment state, value and quality dependent and satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency state"
	},
	"assignment_owner_panels": {
		"dependency": "dependency interim: 1 assignment and owner panel by panel, room, zone, assignment, owner, assignee, vacancy, authority, value, quality and stored assignment record",
		"subject": "subject interim: the dependent assignment and owner panel print as rowed, or no subject in words; an assignment dependent proceeding before owner prerequisites were satisfied is rejected",
		"prerequisite": "prerequisite interim: eligible assignee, vacancy and authority prerequisites print separately as rowed, or no prerequisite in words; eligibility, vacancy and authority are never collapsed into 1 prerequisite",
		"kind": "kind interim: whether eligible assignee, vacancy and authority prerequisites are hard, soft, partial or alternative prints as rowed, or no kind in words; an alternative assignee never satisfies a hard named-owner prerequisite unless rowed",
		"satisfaction": "satisfaction interim: whether a substitute assignee satisfies the panel, and who judges eligibility, prints as rowed, or no satisfaction in words; substituted is never presented as originally satisfied",
		"blocking": "blocking interim: what blocks assignment when no eligible assignee, vacancy or authority stands prints as rowed, or no blocking in words; blocked is never presented as merely unsatisfied",
		"trigger": "trigger interim: the unblocking trigger of an eligible assignee, vacancy or authority arriving prints as rowed, or no trigger in words; a blocked assignment never unblocks without its trigger and always unblocks on it",
		"cascade": "cascade interim: what cascades when the owner dies, leaves or is reassigned prints as rowed, or no cascade in words; owner death or furniture removal leaving assignment and value dependents stale with no cascade is rejected",
		"cycle": "cycle interim: any cycle between assignment and owner prerequisites prints as rowed, or no cycle in words; two assignments each requiring the other into deadlock is rejected as a silent state and prints cyclic",
		"waiver": "waiver interim: who may waive eligibility or substitute an assignee prints as rowed, or no waiver-substitution in words; an eligibility waiver by an actor the row does not grant is rejected",
		"recording": "recording interim: assigning, blocking, unblocking, cascading, cycling, waiving and substituting owners record with dependent, prerequisite, kind and satisfaction state",
		"display": "dependency display interim: the panel states the assignment, its owner and assignee state, value and quality dependent and satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency state"
	},
	"value_quality_dependent_use": {
		"dependency": "dependency interim: 1 value, quality and dependent use by panel, room, zone, assignment, owner, contents, furniture, value, quality and stored assignment record",
		"subject": "subject interim: the dependent use of the room or zone and its value and quality dependents print as rowed, or no subject in words; dependent use proceeding before value prerequisites were satisfied is rejected",
		"prerequisite": "prerequisite interim: which contents, quality and appraisal prerequisites gate dependent use of a room or zone prints as rowed, or no prerequisite in words; contents, quality and appraisal are never collapsed into 1 prerequisite",
		"kind": "kind interim: whether contents, quality and appraisal prerequisites are hard, soft, partial or alternative prints as rowed, or no kind in words; a partial value prerequisite is never treated as a hard threshold met",
		"satisfaction": "satisfaction interim: whether partial value partially satisfies, and who judges the threshold, prints as rowed, or no satisfaction in words; partially-satisfied is never presented as satisfied",
		"blocking": "blocking interim: what blocks dependent use below the rowed value or quality threshold prints as rowed, or no blocking in words; blocked on room value is never presented as satisfied",
		"trigger": "trigger interim: the unblocking trigger of room value or quality reaching the rowed threshold prints as rowed, or no trigger in words; a dependent blocked on room value that is reached but never unblocks is rejected",
		"cascade": "cascade interim: value or quality loss cascading to dependent use prints as rowed, or no cascade in words; furniture removal leaving value dependents stale with no cascade is rejected",
		"cycle": "cycle interim: any cycle between value, quality and dependent use prerequisites prints as rowed, or no cycle in words; an undetected cycle deadlocking silently is rejected",
		"waiver": "waiver interim: who may waive a value or quality threshold or substitute contents prints as rowed, or no waiver-substitution in words; waiver or substitution by an actor the row does not grant is rejected",
		"recording": "recording interim: appraising, blocking, unblocking, cascading, cycling, waiving and substituting value dependents record with dependent, prerequisite, kind and satisfaction state",
		"display": "dependency display interim: the panel states the room or zone, its owner and assignment state, value and quality dependent and satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency state"
	},
	"panel_change_rejudgement": {
		"dependency": "dependency interim: 1 panel change and re-judgement by panel, room, zone, assignment, owner, contents, designation, value, quality and stored assignment record",
		"subject": "subject interim: the dependent panel under change and re-judgement prints as rowed, or no subject in words; a dependent proceeding on a stale judgement after contents, owner or designation change is rejected",
		"prerequisite": "prerequisite interim: which contents, owner and designation prerequisites are re-judged on change prints as rowed, or no prerequisite in words; assumed satisfaction is never carried across a rowed change unjudged",
		"kind": "kind interim: whether re-judged prerequisites are hard, soft, partial or alternative prints as rowed, or no kind in words; a hard prerequisite becoming unsatisfied is never treated as soft",
		"satisfaction": "satisfaction interim: what triggers re-judgement when contents, owner or designation change, and who judges it, prints as rowed, or no satisfaction in words; satisfaction after blocking and withdrawal after satisfaction are both rowed",
		"blocking": "blocking interim: whether dependents re-block automatically on change prints as rowed, or no blocking in words; re-blocked is never presented as still satisfied",
		"trigger": "trigger interim: the unblocking trigger after re-judgement prints as rowed, or no trigger in words; a re-blocked dependent never unblocks without its trigger and always unblocks on it",
		"cascade": "cascade interim: what breaks and cascades when the panel and stored assignment disagree prints as rowed, or no cascade in words; disagreement leaving dependents stale with no cascade is rejected",
		"cycle": "cycle interim: any cycle formed by contents, owner or designation change prints as rowed, or no cycle in words; cycle formation and breaking are rowed change events, never silent deadlock",
		"waiver": "waiver interim: who may waive re-judgement or substitute a changed prerequisite prints as rowed, or no waiver-substitution in words; waiver or substitution by an actor the row does not grant is rejected",
		"recording": "recording interim: changing, re-judging, re-blocking, unblocking, cascading, cycling and waiving panels record with dependent, prerequisite, kind and satisfaction state",
		"display": "dependency display interim: the panel states the room or zone, its owner and assignment state, value and quality dependent and satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency state"
	},
	"panel_persistence_transfer": {
		"dependency": "dependency interim: 1 panel persistence and transfer by panel, room, zone, assignment, owner, owner-key, value, quality and stored assignment record",
		"subject": "subject interim: the dependent stored assignment after load or transfer prints as rowed, or no subject in words; a dependent proceeding before stored record prerequisites were satisfied is rejected",
		"prerequisite": "prerequisite interim: stored assignment, owner-key and value prerequisites after load or transfer print as rowed, or no prerequisite in words; a missing stored record is never assumed satisfied",
		"kind": "kind interim: whether stored assignment, owner-key and value prerequisites are hard, soft, partial or alternative prints as rowed, or no kind in words; a hard owner-key prerequisite is never treated as soft after transfer",
		"satisfaction": "satisfaction interim: re-judging satisfaction on load or transfer, and who judges it, prints as rowed, or no satisfaction in words; loaded satisfaction is never assumed from the stored record alone unless rowed",
		"blocking": "blocking interim: what blocks dependents when a stored assignment, owner-key or value prerequisite is missing after load prints as rowed, or no blocking in words; broken is never presented as merely waiting",
		"trigger": "trigger interim: the unblocking trigger restoring the stored assignment, owner-key or value prerequisite prints as rowed, or no trigger in words; a blocked dependent never unblocks without its trigger and always unblocks on it",
		"cascade": "cascade interim: stored record loss or owner-key revocation cascading to assignment and value dependents prints as rowed, or no cascade in words; loss leaving dependents stale with no cascade is rejected",
		"cycle": "cycle interim: what cycle forms when two assignments each require the other prints as rowed, or no cycle in words; two assignments each requiring the other into deadlock is rejected as a silent state and prints cyclic",
		"waiver": "waiver interim: who may waive a stored assignment or owner-key prerequisite or substitute a record prints as rowed, or no waiver-substitution in words; waiver or substitution by an actor the row does not grant is rejected",
		"recording": "recording interim: saving, loading, transferring, re-judging, blocking, unblocking, cascading, cycling and waiving stored assignments record with dependent, prerequisite, kind and satisfaction state",
		"display": "dependency display interim: the panel states the assignment, its owner and stored record state, value and quality dependent and satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency state"
	}}
const FORM_ROWS := {
	"dependent_subject": {
		"template_form": "dependent subject interim in 70.55 terms: the room, zone, assignment, owner panel or value dependent that depends, distinct from prerequisite",
		"behaviour": "behaviour interim: every row names its dependent subject or no subject in words; no-dependency carries no prerequisite, kind, blocking, trigger, cascade, cycle or waiver; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"prerequisite_requirement": {
		"template_form": "prerequisite and requirement interim in 70.55 terms: designated area, furniture, enclosure, eligible assignee, vacancy, authority, contents, quality, appraisal, owner-key or stored record required, distinct from dependent",
		"behaviour": "behaviour interim: prerequisite prints as rowed or no prerequisite in words; a room or assignment dependent proceeding before enclosure, furniture or owner prerequisites were satisfied is rejected; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"dependency_kind": {
		"template_form": "dependency kind interim in 70.55 terms: hard, soft, partial or alternative, distinct from satisfaction state",
		"behaviour": "behaviour interim: kind prints as rowed or no kind in words; a dependent proceeding on an unsatisfied hard prerequisite is rejected and hard, soft, partial and alternative are never collapsed; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"satisfaction_state": {
		"template_form": "satisfaction state interim in 70.55 terms: how satisfaction is judged and by whom, distinct from kind",
		"behaviour": "behaviour interim: satisfaction prints as rowed or no satisfaction in words; satisfied is distinct from waived and substituted, partially-satisfied distinct from blocked, and assumed satisfaction is never presented as judged satisfaction; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"blocking_waiting": {
		"template_form": "blocking and waiting interim in 70.55 terms: what blocks or waits and on what, distinct from unblocking trigger",
		"behaviour": "behaviour interim: blocking prints as rowed or no blocking in words; blocked and partially-satisfied are never presented as satisfied and cyclic and broken are never presented as merely waiting; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"unblocking_trigger": {
		"template_form": "unblocking trigger interim in 70.55 terms: the named event that unblocks, distinct from blocking",
		"behaviour": "behaviour interim: trigger prints as rowed or no trigger in words; a dependent blocked on room value that is reached but never unblocks is rejected, and no dependent unblocks without its trigger; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"cascade_prerequisite_loss": {
		"template_form": "cascade on prerequisite loss interim in 70.55 terms: loss, revocation or destruction mid-course reaching rowed dependents, distinct from cycle",
		"behaviour": "behaviour interim: cascade prints as rowed or no cascade in words; owner death or furniture removal leaving assignment and value dependents stale with no cascade is rejected, and cascade never reaches beyond rowed dependents; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"dependency_cycle": {
		"template_form": "dependency cycle interim in 70.55 terms: cycle formation, detection and breaking, distinct from cascade",
		"behaviour": "behaviour interim: cycle prints as rowed or no cycle in words; two assignments each requiring the other into deadlock is rejected as a silent state, an undetected cycle deadlocking silently is rejected, and cyclic is distinct from broken; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"waiver_substitution": {
		"template_form": "waiver and substitution of prerequisite interim in 70.55 terms: waiver and substitution authority, distinct from satisfaction",
		"behaviour": "behaviour interim: waiver and substitution print as rowed or no waiver-substitution in words; an eligibility waiver by an actor the row does not grant is rejected and waived and substituted are never presented as originally satisfied; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"},
	"dependency_recording": {
		"template_form": "dependency recording interim in 70.55 terms: the surviving record of dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver, distinct from display",
		"behaviour": "behaviour interim: satisfying, withdrawing, substituting, blocking, unblocking, cascading, cycling, breaking and waiving all record dependent, prerequisite, kind and satisfaction state; satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency each print as themselves"}
}

const UNKNOWN := "unknown and unmapped interim: a dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle or waiver fact that is unmapped prints unknown dependency with the missing fact named, distinct from no-dependency, where no dependency is rowed, and from unsatisfied; unknown dependency is never shown as satisfied or silently waived and gets no invented prerequisite, trigger or cascade"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve dependent subject, prerequisite, kind, satisfaction state, blocking, unblocking trigger, cascade, cycle, waiver and substitution and recording state exactly as rowed, including re-judging on load, or print the recomputation point; no boundary silently satisfies, waives, substitutes, blocks, unblocks, cascades, cycles, breaks or invents a dependency"
const JOINT := "joint dependency interim: joint changes compose row-by-row per surface, form and transition, and overlapping rooms, zones and assignments each print their own dependent, prerequisite, kind, satisfaction and cascade ruling, never ordering accident, and no assignment dependency silently satisfies, blocks or cascades into another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle or waiver claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides dependency state at start, continue and complete commit, before any act it gates; the surviving record names the dependent subject, prerequisite, kind, satisfaction state, blocking, unblocking trigger, cascade, cycle, waiver and substitution, owner, panel row, stored record, readers and boundary outcome, so a disputed dependency is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"dependent_proceeding_before_prerequisites": "repaired",
	"blocked_value_reached_never_unblocks": "repaired",
	"owner_death_furniture_removal_stale_no_cascade": "repaired",
	"two_assignments_each_requiring_other_deadlock": "repaired",
	"eligibility_waiver_ungranted_actor": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"satisfied", "unsatisfied",
	"partially_satisfied", "blocked",
	"waived", "substituted",
	"cyclic", "broken",
	"no_dependency"]


static func dependency_row(surface: String,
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
	if step == "start":
		behaviour += "; transition start interim: dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver state prints as rowed before the dependent starts, and no dependent starts on an unsatisfied hard prerequisite"
	elif step == "continue":
		behaviour += "; transition continue interim: satisfying, withdrawing and substituting prerequisites, blocking and unblocking, cascade on loss, cycle formation and breaking and waiver are rowed change events with named actors and triggers, including satisfaction after blocking and withdrawal after satisfaction, decided before any act they gate"
	else:
		behaviour += "; transition complete interim: save, load, transform and transfer preserve dependency state exactly as rowed, including re-judging on load, or print the recomputation point, and never silently satisfy, waive, substitute, block, unblock, cascade, cycle, break or invent a dependency at completion or the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_dependency": str(s["dependency"]),
		"standing": standing,
		"dependency_form": str(f["template_form"]),
		"dependent_subject": str(s["subject"]),
		"prerequisite_requirement": str(s["prerequisite"]),
		"dependency_kind": str(s["kind"]),
		"satisfaction_state": str(s["satisfaction"]),
		"blocking_waiting": str(s["blocking"]),
		"unblocking_trigger": str(s["trigger"]),
		"cascade_prerequisite_loss": str(s["cascade"]),
		"dependency_cycle": str(s["cycle"]),
		"waiver_substitution": str(s["waiver"]),
		"dependency_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_dependency": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed dependency shows no invented prerequisite, trigger or cascade, where a row grants no surface no surface prints in words, and no surface presents interim as classic, blocked or partially-satisfied as satisfied, waived or substituted as originally satisfied, or cyclic or broken as merely waiting",
		"template_cited": "70.55",
		"host_cited": "16.39",
		"parallel_registers_cited": "140.40 and 444.37 by label only",
		"neighbours_cited": "precedence round 35, selection round 50, topology round 51, authority round 52, obligation round 53, causality round 42, capacity round 56, representation round 59 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken and no-dependency room and zone panel formations, assignment and owner panels, value and quality dependent uses, panel changes and stored assignments taken through satisfying, withdrawing, substituting, blocking, unblocking, cascading, cycle forming and breaking, waiving and boundary steps as negative controls for each other",
			"negative_assertions": [
				"a room or assignment dependent proceeds before enclosure, furniture or owner prerequisites were satisfied",
				"a dependent blocked on room value that is reached never unblocks",
				"owner death or furniture removal leaves assignment and value dependents stale with no cascade",
				"two assignments each require the other into deadlock",
				"an eligibility waiver is granted by an actor the row does not grant",
				"satisfied collapses with waived or substituted, partially-satisfied with blocked, cyclic with broken, or no-dependency with unsatisfied without a row",
				"a dependent proceeds on an unsatisfied hard prerequisite, or hard, soft, partial and alternative collapse",
				"a blocked dependent unblocks without its trigger, or cascade reaches beyond rowed dependents",
				"unknown dependency prints as satisfied or silently waived, or invented classic dependency behaviour is printed",
				"rival vocabulary against 70.55, host 16.39 restated, a row lacks 70.55 fields, or an interim dependency rule is presented as classic"],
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
				var standing := str(dependency_row(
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
		"prerequisite_rows": int(by_prefix.get("prerequisite", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"satisfaction_rows": int(by_prefix.get("satisfaction", 0)),
		"blocking_rows": int(by_prefix.get("blocking", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"cascade_rows": int(by_prefix.get("cascade", 0)),
		"cycle_rows": int(by_prefix.get("cycle", 0)),
		"waiver_rows": int(by_prefix.get("waiver", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 10 or int(c["steps"]) != 3 or int(c["rows"]) != 150 \
			or int(c["subject_rows"]) != 15 or int(c["prerequisite_rows"]) != 15 or int(c["kind_rows"]) != 15 \
			or int(c["satisfaction_rows"]) != 15 or int(c["blocking_rows"]) != 15 or int(c["trigger_rows"]) != 15 \
			or int(c["cascade_rows"]) != 15 or int(c["cycle_rows"]) != 15 or int(c["waiver_rows"]) != 15 \
			or int(c["recording_rows"]) != 15 or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := dependency_row(surface, form, step)
				if  \
						str(r["designated_area_dependency"]).is_empty() or str(r["dependency_form"]).is_empty() \
						or not str(r["dependent_subject"]).contains("subject") or not str(r["prerequisite_requirement"]).contains("prerequisite") \
						or not str(r["dependency_kind"]).contains("kind") or not str(r["satisfaction_state"]).contains("satisfaction") \
						or not str(r["blocking_waiting"]).contains("blocking") or not str(r["unblocking_trigger"]).contains("trigger") \
						or not str(r["cascade_prerequisite_loss"]).contains("cascade") or not str(r["dependency_cycle"]).contains("cycle") \
						or not str(r["waiver_substitution"]).contains("waiver") or not str(r["dependency_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as satisfied") or not str(r["joint_dependency"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented prerequisite, trigger or cascade") or str(r["template_cited"]) != "70.55" \
						or str(r["host_cited"]) != "16.39" or str(r["parallel_registers_cited"]) != "140.40 and 444.37 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var early := dependency_row("room_zone_panel_formation", "prerequisite_requirement", "start")
	if not str(early["prerequisite_requirement"]).contains("proceeding before enclosure, furniture or owner prerequisites were satisfied is rejected"):
		errs.append("proceeding before prerequisites")
	var value := dependency_row("value_quality_dependent_use", "unblocking_trigger", "continue")
	if not str(value["unblocking_trigger"]).contains("a dependent blocked on room value that is reached but never unblocks is rejected"):
		errs.append("blocked value never unblocks")
	var stale := dependency_row("assignment_owner_panels", "cascade_prerequisite_loss", "continue")
	if not str(stale["cascade_prerequisite_loss"]).contains("owner death or furniture removal leaving assignment and value dependents stale with no cascade is rejected"):
		errs.append("stale no cascade")
	var cycle := dependency_row("panel_persistence_transfer", "dependency_cycle", "complete")
	if not str(cycle["dependency_cycle"]).contains("two assignments each requiring the other into deadlock is rejected"):
		errs.append("cycle deadlock")
	var waiver := dependency_row("assignment_owner_panels", "waiver_substitution", "start")
	if not str(waiver["waiver_substitution"]).contains("an eligibility waiver by an actor the row does not grant is rejected"):
		errs.append("waiver ungranted actor")
	var boundary := dependency_row("room_zone_panel_formation", "dependent_subject", "complete")
	if not str(boundary["behaviour"]).contains("never silently satisfy, waive, substitute, block, unblock, cascade, cycle, break or invent"):
		errs.append("boundary dependency")
	if str(dependency_row("nope", "dependent_subject", "start")["standing"]) != "rejected_unknown_surface" \
			or str(dependency_row("room_zone_panel_formation", "nope", "start")["standing"]) != "rejected_unknown_form" \
			or str(dependency_row("room_zone_panel_formation", "dependent_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 5:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

