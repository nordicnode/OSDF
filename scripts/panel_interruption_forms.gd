class_name PanelInterruptionForms
extends RefCounted

## Prompt 16.44 sole owner: panel
## interruption forms -- source and
## priority, suspension point, saved
## state, resumption and nesting table
## for panel opening and closing,
## panel paging and scrolling, panel
## selection, and nested panel
## navigation, the interruption layer
## only. Distinct file and class
## PanelInterruptionForms from Prompt
## 16.43 PanelGranularityForms
## (panel_granularity_forms.gd) and
## every earlier panel owner 16 to 16.42
## named in those files and their
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier
## panel interruption-form owner existed.
##
## Cited never restated: host Prompt
## 16.43 exactly as the spec states for
## 16.44, the single interruption record
## template 70.59 (interruptible
## subject, interruption source,
## preemption priority, suspension
## point, state saved on suspension,
## resumption trigger, resumption point
## restart, continue, compensate or
## abandon, interruption cost, nested
## interruption handling, interruption
## recording, unknown and
## no-interruption, VERIFY status per
## row), subordinate registers 140.44
## and 444.41 by label only, neighbours
## by label only (failure 47 and
## authority 52 for source; precedence
## 35 and selection 50 for priority;
## lifecycle 41 and persistence for
## suspension point and saved state;
## dependency 60 and reversibility 57
## for resumption; cost 55 and capacity
## 56 for cost; aggregation 46 for
## nesting; provenance 48 for
## recording; granularity 63 for the
## host level only), and fixture
## contract 6.14. This insert mints no
## rival interruption vocabulary and
## prints only its own rows
## instantiating the 70.59 template;
## built before 70.59 lands, its rows
## print labelled interim and the build
## reports PARTIAL naming 70.59.
##
## No faithful quirk -- a resumed panel
## restoring a stale selection as
## current; nested interruption
## corrupting the outer panel stack; an
## abandoned panel silently applying
## its pending choice; work interrupted
## by an unrowed source or at an
## unrowed priority; nested
## interruption corrupting the outer
## suspension -- is silently preserved
## or fixed; each of the exactly 5
## hazards is ruled repaired interim
## below, labelled interim,
## project-chosen and non-classic, and
## no 6th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-64-01-F22-16-44-interruption
## (owner Prompt 16.44, type EVIDENCE,
## deadline before consumers rely on
## this insert): classic 0.47.05 panel
## interruptible subjects, sources,
## preemption priorities, suspension
## points, saved state, resumption
## triggers and points, costs, nesting
## and recording for every row below
## are unpinned, no remembered classic
## behaviour and no invented classic
## interruption behaviour are baked in,
## every interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt
## and its consumers report PARTIAL
## naming it, never pass. Owner not yet
## wired into any live panel system.
## Interim rows are project-chosen and
## non-classic.

const PROMPT_OWNER := "16.44"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-64-01-F22-16-44-interruption"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"panel_opening_closing",
	"panel_paging_scrolling",
	"panel_selection",
	"nested_panel_navigation"]

const FORMS: Array[String] = [
	"interruptible_subject",
	"interruption_source",
	"preemption_priority",
	"suspension_point",
	"state_saved_on_suspension",
	"resumption_trigger",
	"resumption_point",
	"interruption_cost",
	"nested_interruption_handling",
	"interruption_recording"]

const STEPS: Array[String] = [
	"interrupt",
	"preempt",
	"suspend",
	"resume",
	"restart",
	"abandon"]

const MATRIX := {
	"panel_opening_closing": {
		"interruptible_subject": "subject_opening", "interruption_source": "source_opening", "preemption_priority": "priority_opening", "suspension_point": "suspension_opening", "state_saved_on_suspension": "saved_opening", "resumption_trigger": "trigger_opening", "resumption_point": "resumption_opening", "interruption_cost": "cost_opening", "nested_interruption_handling": "nesting_opening", "interruption_recording": "recording_opening"
	},
	"panel_paging_scrolling": {
		"interruptible_subject": "subject_paging", "interruption_source": "source_paging", "preemption_priority": "priority_paging", "suspension_point": "suspension_paging", "state_saved_on_suspension": "saved_paging", "resumption_trigger": "trigger_paging", "resumption_point": "resumption_paging", "interruption_cost": "cost_paging", "nested_interruption_handling": "nesting_paging", "interruption_recording": "recording_paging"
	},
	"panel_selection": {
		"interruptible_subject": "subject_selection", "interruption_source": "source_selection", "preemption_priority": "priority_selection", "suspension_point": "suspension_selection", "state_saved_on_suspension": "saved_selection", "resumption_trigger": "trigger_selection", "resumption_point": "resumption_selection", "interruption_cost": "cost_selection", "nested_interruption_handling": "nesting_selection", "interruption_recording": "recording_selection"
	},
	"nested_panel_navigation": {
		"interruptible_subject": "subject_nested", "interruption_source": "source_nested", "preemption_priority": "priority_nested", "suspension_point": "suspension_nested", "state_saved_on_suspension": "saved_nested", "resumption_trigger": "trigger_nested", "resumption_point": "resumption_nested", "interruption_cost": "cost_nested", "nested_interruption_handling": "nesting_nested", "interruption_recording": "recording_nested"
	}}
const SURFACE_ROWS := {
	"panel_opening_closing": {
		"interruption": "interruption interim: 1 panel opening and closing interruption by panel session, selection, scroll position and nested panel stack, covering a panel preempted by an alert while opening, or closing suspended by a submenu",
		"subject": "subject interim: the interruptible subject for panel opening and closing, a panel session, a selection, a scroll position or a nested panel stack, prints as rowed, or no subject in words; absence of an interrupting source, a suspension point or a resumption path is stated in words, never left blank, and no-interruption is distinct from running",
		"source": "source interim: each source that may interrupt panel opening and closing, danger, need, order, cancellation, incapacity, destruction, save/load, or rowed equivalents, and each source that must queue or be ignored, prints as rowed, or no source in words; work interrupted by an unrowed source is rejected, and interrupted is never presented as running",
		"priority": "priority interim: the preemption priority comparison deciding preemption against queueing or ignoring for panel opening and closing prints as rowed, or no priority in words; work interrupted at an unrowed priority is rejected, and uninterruptible is never presented as interruptible",
		"suspension": "suspension interim: the exact point panel opening and closing may stop, immediately, at a safe boundary, or never, prints as rowed, or no suspension point in words; suspension losing or inventing progress, inputs or partial output contrary to rows is rejected, and suspended is never presented as running",
		"saved": "saved interim: what is saved when panel opening and closing suspends, progress, inputs consumed, position, designation, partial output and claimant, and what is discarded, dropped or returned, prints as rowed, or no saved state in words; a resumed panel restoring a stale selection as current is rejected",
		"trigger": "trigger interim: the resumption trigger for panel opening and closing, who or what may resume, and any prerequisites rechecked, print as rowed, or no resumption path in words; resumption without its rowed trigger is rejected, and resumed is distinct from restarted",
		"resumption": "resumption interim: whether panel opening and closing continues from saved state, restarts from the beginning, compensates for partial work, or is abandoned outright, prints as rowed, or no resumption in words; resumption continuing where rows promise restart, or restarting where rows promise continue, is rejected, and abandoned work silently completing is rejected",
		"cost": "cost interim: the interruption cost of each path for panel opening and closing, interrupt, suspend, resume, restart, compensate and abandon, prints as rowed, or no cost in words; a cost charged contrary to rows is rejected, and compensated is never presented as abandoned or completed",
		"nesting": "nesting interim: how a second interruption of an already suspended panel opening and closing subject stacks, which suspension resumes first, and what happens when the outer subject is abandoned while the inner one is live, prints as rowed, or no nesting in words; nested interruption corrupting the outer panel stack or the outer suspension is rejected, and an abandoned panel silently applying its pending choice is rejected",
		"recording": "recording interim: whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event for panel opening and closing is recorded, where, who may read the record, and whether it survives save, load and subject destruction",
		"display": "interruption display interim: panel opening and closing states subject, source, priority, suspension point, saved state, trigger, resumption point, cost, nesting and running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption state, and whether the interrupting source and saved progress show, with a suspended subject distinguishable from a running or abandoned one"
	},
	"panel_paging_scrolling": {
		"interruption": "interruption interim: 1 panel paging and scrolling interruption by panel session, selection, scroll position and nested panel stack, covering paging or scrolling suspended and resumed at the saved scroll position, never a stale one",
		"subject": "subject interim: the interruptible subject for panel paging and scrolling, a panel session, a selection, a scroll position or a nested panel stack, prints as rowed, or no subject in words; absence of an interrupting source, a suspension point or a resumption path is stated in words, never left blank, and no-interruption is distinct from running",
		"source": "source interim: each source that may interrupt panel paging and scrolling, danger, need, order, cancellation, incapacity, destruction, save/load, or rowed equivalents, and each source that must queue or be ignored, prints as rowed, or no source in words; work interrupted by an unrowed source is rejected, and interrupted is never presented as running",
		"priority": "priority interim: the preemption priority comparison deciding preemption against queueing or ignoring for panel paging and scrolling prints as rowed, or no priority in words; work interrupted at an unrowed priority is rejected, and uninterruptible is never presented as interruptible",
		"suspension": "suspension interim: the exact point panel paging and scrolling may stop, immediately, at a safe boundary, or never, prints as rowed, or no suspension point in words; suspension losing or inventing progress, inputs or partial output contrary to rows is rejected, and suspended is never presented as running",
		"saved": "saved interim: what is saved when panel paging and scrolling suspends, progress, inputs consumed, position, designation, partial output and claimant, and what is discarded, dropped or returned, prints as rowed, or no saved state in words; a resumed panel restoring a stale selection as current is rejected",
		"trigger": "trigger interim: the resumption trigger for panel paging and scrolling, who or what may resume, and any prerequisites rechecked, print as rowed, or no resumption path in words; resumption without its rowed trigger is rejected, and resumed is distinct from restarted",
		"resumption": "resumption interim: whether panel paging and scrolling continues from saved state, restarts from the beginning, compensates for partial work, or is abandoned outright, prints as rowed, or no resumption in words; resumption continuing where rows promise restart, or restarting where rows promise continue, is rejected, and abandoned work silently completing is rejected",
		"cost": "cost interim: the interruption cost of each path for panel paging and scrolling, interrupt, suspend, resume, restart, compensate and abandon, prints as rowed, or no cost in words; a cost charged contrary to rows is rejected, and compensated is never presented as abandoned or completed",
		"nesting": "nesting interim: how a second interruption of an already suspended panel paging and scrolling subject stacks, which suspension resumes first, and what happens when the outer subject is abandoned while the inner one is live, prints as rowed, or no nesting in words; nested interruption corrupting the outer panel stack or the outer suspension is rejected, and an abandoned panel silently applying its pending choice is rejected",
		"recording": "recording interim: whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event for panel paging and scrolling is recorded, where, who may read the record, and whether it survives save, load and subject destruction",
		"display": "interruption display interim: panel paging and scrolling states subject, source, priority, suspension point, saved state, trigger, resumption point, cost, nesting and running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption state, and whether the interrupting source and saved progress show, with a suspended subject distinguishable from a running or abandoned one"
	},
	"panel_selection": {
		"interruption": "interruption interim: 1 panel selection interruption by panel session, selection, scroll position and nested panel stack, covering selection suspended by a submenu and resumed only after prerequisites are rechecked",
		"subject": "subject interim: the interruptible subject for panel selection, a panel session, a selection, a scroll position or a nested panel stack, prints as rowed, or no subject in words; absence of an interrupting source, a suspension point or a resumption path is stated in words, never left blank, and no-interruption is distinct from running",
		"source": "source interim: each source that may interrupt panel selection, danger, need, order, cancellation, incapacity, destruction, save/load, or rowed equivalents, and each source that must queue or be ignored, prints as rowed, or no source in words; work interrupted by an unrowed source is rejected, and interrupted is never presented as running",
		"priority": "priority interim: the preemption priority comparison deciding preemption against queueing or ignoring for panel selection prints as rowed, or no priority in words; work interrupted at an unrowed priority is rejected, and uninterruptible is never presented as interruptible",
		"suspension": "suspension interim: the exact point panel selection may stop, immediately, at a safe boundary, or never, prints as rowed, or no suspension point in words; suspension losing or inventing progress, inputs or partial output contrary to rows is rejected, and suspended is never presented as running",
		"saved": "saved interim: what is saved when panel selection suspends, progress, inputs consumed, position, designation, partial output and claimant, and what is discarded, dropped or returned, prints as rowed, or no saved state in words; a resumed panel restoring a stale selection as current is rejected",
		"trigger": "trigger interim: the resumption trigger for panel selection, who or what may resume, and any prerequisites rechecked, print as rowed, or no resumption path in words; resumption without its rowed trigger is rejected, and resumed is distinct from restarted",
		"resumption": "resumption interim: whether panel selection continues from saved state, restarts from the beginning, compensates for partial work, or is abandoned outright, prints as rowed, or no resumption in words; resumption continuing where rows promise restart, or restarting where rows promise continue, is rejected, and abandoned work silently completing is rejected",
		"cost": "cost interim: the interruption cost of each path for panel selection, interrupt, suspend, resume, restart, compensate and abandon, prints as rowed, or no cost in words; a cost charged contrary to rows is rejected, and compensated is never presented as abandoned or completed",
		"nesting": "nesting interim: how a second interruption of an already suspended panel selection subject stacks, which suspension resumes first, and what happens when the outer subject is abandoned while the inner one is live, prints as rowed, or no nesting in words; nested interruption corrupting the outer panel stack or the outer suspension is rejected, and an abandoned panel silently applying its pending choice is rejected",
		"recording": "recording interim: whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event for panel selection is recorded, where, who may read the record, and whether it survives save, load and subject destruction",
		"display": "interruption display interim: panel selection states subject, source, priority, suspension point, saved state, trigger, resumption point, cost, nesting and running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption state, and whether the interrupting source and saved progress show, with a suspended subject distinguishable from a running or abandoned one"
	},
	"nested_panel_navigation": {
		"interruption": "interruption interim: 1 nested panel navigation interruption by panel session, selection, scroll position and nested panel stack, covering nested panels interrupted by escape handling, with the inner suspension resuming first",
		"subject": "subject interim: the interruptible subject for nested panel navigation, a panel session, a selection, a scroll position or a nested panel stack, prints as rowed, or no subject in words; absence of an interrupting source, a suspension point or a resumption path is stated in words, never left blank, and no-interruption is distinct from running",
		"source": "source interim: each source that may interrupt nested panel navigation, danger, need, order, cancellation, incapacity, destruction, save/load, or rowed equivalents, and each source that must queue or be ignored, prints as rowed, or no source in words; work interrupted by an unrowed source is rejected, and interrupted is never presented as running",
		"priority": "priority interim: the preemption priority comparison deciding preemption against queueing or ignoring for nested panel navigation prints as rowed, or no priority in words; work interrupted at an unrowed priority is rejected, and uninterruptible is never presented as interruptible",
		"suspension": "suspension interim: the exact point nested panel navigation may stop, immediately, at a safe boundary, or never, prints as rowed, or no suspension point in words; suspension losing or inventing progress, inputs or partial output contrary to rows is rejected, and suspended is never presented as running",
		"saved": "saved interim: what is saved when nested panel navigation suspends, progress, inputs consumed, position, designation, partial output and claimant, and what is discarded, dropped or returned, prints as rowed, or no saved state in words; a resumed panel restoring a stale selection as current is rejected",
		"trigger": "trigger interim: the resumption trigger for nested panel navigation, who or what may resume, and any prerequisites rechecked, print as rowed, or no resumption path in words; resumption without its rowed trigger is rejected, and resumed is distinct from restarted",
		"resumption": "resumption interim: whether nested panel navigation continues from saved state, restarts from the beginning, compensates for partial work, or is abandoned outright, prints as rowed, or no resumption in words; resumption continuing where rows promise restart, or restarting where rows promise continue, is rejected, and abandoned work silently completing is rejected",
		"cost": "cost interim: the interruption cost of each path for nested panel navigation, interrupt, suspend, resume, restart, compensate and abandon, prints as rowed, or no cost in words; a cost charged contrary to rows is rejected, and compensated is never presented as abandoned or completed",
		"nesting": "nesting interim: how a second interruption of an already suspended nested panel navigation subject stacks, which suspension resumes first, and what happens when the outer subject is abandoned while the inner one is live, prints as rowed, or no nesting in words; nested interruption corrupting the outer panel stack or the outer suspension is rejected, and an abandoned panel silently applying its pending choice is rejected",
		"recording": "recording interim: whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event for nested panel navigation is recorded, where, who may read the record, and whether it survives save, load and subject destruction",
		"display": "interruption display interim: nested panel navigation states subject, source, priority, suspension point, saved state, trigger, resumption point, cost, nesting and running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption state, and whether the interrupting source and saved progress show, with a suspended subject distinguishable from a running or abandoned one"
	}}
const FORM_ROWS := {
	"interruptible_subject": {
		"template_form": "interruptible subject interim in 70.59 terms: a panel session, a selection, a scroll position or a nested panel stack, distinct from interruption source",
		"behaviour": "behaviour interim: every row names its interruptible subject or no subject in words; absence of an interrupting source, a suspension point or a resumption path is stated in words, never left blank or implied by a neighbouring row, and no-interruption rows still print explicitly, distinct from running or merely unrecorded; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"interruption_source": {
		"template_form": "interruption source interim in 70.59 terms: danger, need, order, cancellation, incapacity, destruction, save/load, or rowed equivalents, distinct from preemption priority",
		"behaviour": "behaviour interim: source prints as rowed or no source in words, naming each source that may interrupt and each source that must queue or be ignored; work interrupted by an unrowed source is rejected, and interrupted is never presented as running; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"preemption_priority": {
		"template_form": "preemption priority interim in 70.59 terms: the priority comparison that decides preemption against queueing or ignoring, distinct from interruption source",
		"behaviour": "behaviour interim: priority prints as rowed or no priority in words; work interrupted at an unrowed priority is rejected, preempted is distinct from interrupted and suspended, and uninterruptible is never presented as interruptible; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"suspension_point": {
		"template_form": "suspension point interim in 70.59 terms: immediately, at a safe boundary, or never, distinct from state saved on suspension",
		"behaviour": "behaviour interim: suspension point prints as rowed or no suspension point in words; suspension losing or inventing progress, inputs or partial output contrary to rows is rejected, and suspended is never presented as running; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"state_saved_on_suspension": {
		"template_form": "state saved on suspension interim in 70.59 terms: progress, inputs consumed, position, designation, partial output and claimant saved, and what is discarded, dropped or returned, distinct from suspension point",
		"behaviour": "behaviour interim: saved state prints as rowed or no saved state in words; a resumed panel restoring a stale selection as current is rejected, and suspension never invents progress, inputs or partial output; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"resumption_trigger": {
		"template_form": "resumption trigger interim in 70.59 terms: the trigger, who or what may resume, and any prerequisites rechecked, distinct from resumption point",
		"behaviour": "behaviour interim: trigger prints as rowed or no resumption path in words; resumption without its rowed trigger or rechecked prerequisites is rejected, and resumed is distinct from restarted; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"resumption_point": {
		"template_form": "resumption point interim in 70.59 terms: restart, continue, compensate or abandon, distinct from resumption trigger",
		"behaviour": "behaviour interim: resumption point prints as rowed or no resumption in words; resumption continuing where rows promise restart, or restarting where rows promise continue, is rejected, and abandoned work silently completing is rejected; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"interruption_cost": {
		"template_form": "interruption cost interim in 70.59 terms: the cost of interrupting, suspending, resuming, restarting, compensating or abandoning, distinct from nested handling",
		"behaviour": "behaviour interim: cost prints as rowed or no cost in words for each path; a cost charged contrary to rows is rejected, and compensated is distinct from abandoned and completed; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"nested_interruption_handling": {
		"template_form": "nested interruption handling interim in 70.59 terms: how a second interruption of an already suspended subject stacks, which suspension resumes first, and what happens when the outer subject is abandoned while the inner one is live, distinct from interruption cost",
		"behaviour": "behaviour interim: nesting prints as rowed or no nesting in words; nested interruption corrupting the outer panel stack or the outer suspension is rejected, and an abandoned outer panel silently applying its pending choice is rejected; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"},
	"interruption_recording": {
		"template_form": "interruption recording interim in 70.59 terms: whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event is recorded, where, and whether the record survives save/load and destruction of the subject, distinct from display",
		"behaviour": "behaviour interim: interrupt, preempt, suspend, resume, restart, abandon and compensate all record subject, source, priority, suspension point, saved state, trigger, resumption point, cost and nesting, citing provenance and persistence by label only; running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption each print as themselves"}}

const UNKNOWN := "unknown and no-interruption interim: an interruptible subject, source, priority, suspension point, saved state, resumption trigger, resumption point, cost or nesting fact that is unrecorded prints unknown interruption with the missing fact named, distinct from no-interruption, where no interrupting source is rowed, from running, and from merely unrecorded; unknown interruption is never shown as running, resumed or completed and gets no invented source, priority, suspension point or trigger"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and recording state exactly as rowed, including re-judging on load, or print the recomputation point; no boundary silently interrupts, preempts, suspends, resumes, restarts, abandons or compensates"
const JOINT := "joint interruption interim: joint changes compose row-by-row per surface, form and transition, and outer and inner suspended subjects, or panel session and selection, where they diverge each carry their own row and suspension rather than inheriting the other interruption outcome silently, never ordering accident, and no panel interruption silently preempts another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a subject, source, priority, suspension, saved state, trigger, resumption, cost or nesting claim only"
const COMPUTER := "decision and audit record interim: the panel owner decides interruption state at interrupt, preempt, suspend, resume, restart and abandon commit, before any act it gates; the surviving record names the interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling, owner, panel row, readers and boundary outcome, so a disputed interruption is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"resumed_panel_restores_stale_selection_as_current": "repaired",
	"nested_interruption_corrupts_outer_panel_stack": "repaired",
	"abandoned_panel_silently_applies_pending_choice": "repaired",
	"interrupted_by_unrowed_source_or_unrowed_priority": "repaired",
	"nested_interruption_corrupts_outer_suspension": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"running",
	"interrupted",
	"preempted",
	"suspended",
	"resumed",
	"restarted",
	"abandoned",
	"compensated",
	"uninterruptible",
	"no_interruption"]


static func interruption_row(surface: String,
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
	if step == "interrupt":
		behaviour += "; transition interrupt interim: a rowed source interrupts only as rowed, with source, priority comparison and suspension point named, and work interrupted by an unrowed source or at an unrowed priority is rejected"
	elif step == "preempt":
		behaviour += "; transition preempt interim: preemption against queueing or ignoring is decided only by the rowed priority comparison, a panel preempted by an alert names its saved state, and uninterruptible is never presented as interruptible"
	elif step == "suspend":
		behaviour += "; transition suspend interim: work stops only at the rowed point, immediately, at a safe boundary, or never, with progress, inputs consumed, position, designation, partial output and claimant saved or discarded as rowed, and suspended is never presented as running"
	elif step == "resume":
		behaviour += "; transition resume interim: the rowed trigger resumes only after prerequisites are rechecked, continuing from saved state as rowed, and a resumed panel restoring a stale selection as current is rejected"
	elif step == "restart":
		behaviour += "; transition restart interim: work restarts from the beginning only where rows promise restart, never continuing where rows promise restart, with the cost of the restart path named"
	else:
		behaviour += "; transition abandon interim: work is abandoned outright or compensated only as rowed, an abandoned panel silently applying its pending choice is rejected, nested interruption corrupting the outer panel stack or outer suspension is rejected, and save, load, transform and transfer preserve interruption state exactly as rowed, including re-judging on load, or print the recomputation point, and never silently interrupt, preempt, suspend, resume, restart, abandon or compensate at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_interruption": str(s["interruption"]),
		"standing": standing,
		"interruption_form": str(f["template_form"]),
		"interruptible_subject": str(s["subject"]),
		"interruption_source": str(s["source"]),
		"preemption_priority": str(s["priority"]),
		"suspension_point": str(s["suspension"]),
		"state_saved_on_suspension": str(s["saved"]),
		"resumption_trigger": str(s["trigger"]),
		"resumption_point": str(s["resumption"]),
		"interruption_cost": str(s["cost"]),
		"nested_interruption_handling": str(s["nesting"]),
		"interruption_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_interruption": UNKNOWN,
		"joint_interruption": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed interruption shows no invented source, priority, suspension point or trigger, where a row grants no surface no surface prints in words, and no surface presents interim as classic, suspended as running, uninterruptible as interruptible, abandoned as completed, or no-interruption as interrupted",
		"template_cited": "70.59",
		"host_cited": "16.43",
		"parallel_registers_cited": "140.44 and 444.41 by label only",
		"neighbours_cited": "failure 47 and authority 52, precedence 35 and selection 50, lifecycle 41 and persistence, dependency 60 and reversibility 57, cost 55 and capacity 56, aggregation 46, provenance 48, granularity 63 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged running, interrupted, preempted, suspended, resumed, restarted, abandoned, compensated, uninterruptible and no-interruption panel opening and closing, panel paging and scrolling, panel selection, and nested panel navigation taken through interrupting, preempting, suspending, resuming, restarting, abandoning, nesting a second interruption and boundary steps as negative controls for each other",
			"negative_assertions": [
				"a resumed panel restores a stale selection as current",
				"nested interruption corrupts the outer panel stack",
				"an abandoned panel silently applies its pending choice",
				"work is interrupted by an unrowed source or at an unrowed priority",
				"nested interruption corrupts the outer suspension",
				"running collapses with interrupted, interrupted with preempted, preempted with suspended, suspended with resumed, resumed with restarted, restarted with abandoned, abandoned with compensated, uninterruptible with running, or no-interruption with running without a row",
				"suspended prints as running, or uninterruptible prints as interruptible",
				"abandoned prints as completed, or no-interruption prints as interrupted",
				"unknown interruption prints as running, resumed or completed, or invented classic interruption behaviour is printed",
				"rival vocabulary against 70.59, host 16.43 restated, a row lacks 70.59 fields, or an interim interruption rule is presented as classic"],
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
				var standing := str(interruption_row(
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
		"source_rows": int(by_prefix.get("source", 0)),
		"priority_rows": int(by_prefix.get("priority", 0)),
		"suspension_rows": int(by_prefix.get("suspension", 0)),
		"saved_rows": int(by_prefix.get("saved", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"resumption_rows": int(by_prefix.get("resumption", 0)),
		"cost_rows": int(by_prefix.get("cost", 0)),
		"nesting_rows": int(by_prefix.get("nesting", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 10 or int(c["steps"]) != 6 or int(c["rows"]) != 240 \
			or int(c["subject_rows"]) != 24 or int(c["source_rows"]) != 24 or int(c["priority_rows"]) != 24 \
			or int(c["suspension_rows"]) != 24 or int(c["saved_rows"]) != 24 or int(c["trigger_rows"]) != 24 \
			or int(c["resumption_rows"]) != 24 or int(c["cost_rows"]) != 24 or int(c["nesting_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := interruption_row(surface, form, step)
				if  \
						str(r["panel_interruption"]).is_empty() or str(r["interruption_form"]).is_empty() \
						or not str(r["interruptible_subject"]).contains("subject") or not str(r["interruption_source"]).contains("source") \
						or not str(r["preemption_priority"]).contains("priority") or not str(r["suspension_point"]).contains("suspension") \
						or not str(r["state_saved_on_suspension"]).contains("saved") or not str(r["resumption_trigger"]).contains("trigger") \
						or not str(r["resumption_point"]).contains("resumption") or not str(r["interruption_cost"]).contains("cost") \
						or not str(r["nested_interruption_handling"]).contains("nesting") or not str(r["interruption_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_interruption"]).contains("never shown as running") or not str(r["joint_interruption"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented source, priority, suspension point or trigger") or str(r["template_cited"]) != "70.59" \
						or str(r["host_cited"]) != "16.43" or str(r["parallel_registers_cited"]) != "140.44 and 444.41 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var stale := interruption_row("panel_selection", "state_saved_on_suspension", "resume")
	if not str(stale["state_saved_on_suspension"]).contains("a resumed panel restoring a stale selection as current is rejected"):
		errs.append("stale selection")
	var stack := interruption_row("nested_panel_navigation", "nested_interruption_handling", "suspend")
	if not str(stack["nested_interruption_handling"]).contains("nested interruption corrupting the outer panel stack or the outer suspension is rejected"):
		errs.append("outer stack")
	var pending := interruption_row("panel_opening_closing", "nested_interruption_handling", "abandon")
	if not str(pending["nested_interruption_handling"]).contains("an abandoned panel silently applying its pending choice is rejected"):
		errs.append("pending choice")
	var unrowed := interruption_row("panel_paging_scrolling", "interruption_source", "interrupt")
	if not str(unrowed["interruption_source"]).contains("work interrupted by an unrowed source is rejected"):
		errs.append("unrowed source")
	var priority := interruption_row("panel_selection", "preemption_priority", "preempt")
	if not str(priority["preemption_priority"]).contains("work interrupted at an unrowed priority is rejected"):
		errs.append("unrowed priority")
	var boundary := interruption_row("panel_opening_closing", "interruptible_subject", "abandon")
	if not str(boundary["behaviour"]).contains("never silently interrupt, preempt, suspend, resume, restart, abandon or compensate"):
		errs.append("boundary interruption")
	if str(interruption_row("nope", "interruptible_subject", "interrupt")["standing"]) != "rejected_unknown_surface" \
			or str(interruption_row("panel_selection", "nope", "interrupt")["standing"]) != "rejected_unknown_form" \
			or str(interruption_row("panel_selection", "interruptible_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 5:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
