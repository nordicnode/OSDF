class_name LookPanelInterruptionForms
extends RefCounted
## Prompt 15.42 sole owner: look-panel interruption forms.
## Host Prompt 15.41 cited, none restated. Interruption
## template Prompt 70.59 cited (interruptible subject,
## interruption source, preemption priority, suspension
## point, state saved on suspension, resumption trigger,
## resumption point (restart/continue/compensate/abandon),
## interruption cost, nested interruption handling,
## interruption recording; neighbours failure 47 and
## authority 52 (source), precedence 35 and selection 50
## (priority), lifecycle 41 and persistence (suspension
## point, saved state), dependency 60 and reversibility
## 57 (resumption), cost 55 and capacity 56 (cost),
## aggregation 46 (nesting), provenance 48 (recording)
## and granularity 63 for the host level only, cited by
## label only, never restated; registers 140.44/444.41
## by label only). Built before 70.59 lands, rows are
## interim and report PARTIAL naming 70.59.
## PARTIAL naming VERIFY-64-01-F21-15-42-interruption: no
## staged genuine 0.47.05 observation pins any look-panel
## source, priority, suspension point, saved state,
## resumption, cost, nesting or recording ruling, and no
## remembered or invented classic interruption behaviour
## is baked in. Interim rows are project-chosen, non-
## classic: sources that may interrupt are danger or
## announcement, menu or order, cancellation, incapacity
## or destruction of the inspected subject, and save or
## load as rowed, covering inspection interrupted by an
## announcement, cursor movement preempted by a menu and
## look mode suspended by a save, and sources that must
## queue or be ignored are stated, never unrowed; a
## higher rowed priority preempts and an equal or lower
## rowed priority queues; suspension is only at a safe
## boundary between completed moves, renders, page
## changes or mode transitions, never mid-render, saving
## cursor position, inspected subject identity, panel
## page and look session state and discarding the partial
## render, inventing nothing; resumption fires when the
## interrupting surface closes, the player returns or the
## load completes, prerequisites are rechecked, and work
## continues from saved state where the subject is
## unchanged, restarts where it changed, compensates by
## re-listing or re-rendering where rowed, or is abandoned
## where the subject is destroyed or the session is
## cancelled, each path and its cost stated; nested
## interruptions stack with the inner suspension resuming
## first, and abandoning the outer subject abandons the
## inner one with it, never corrupting the outer
## suspension; rulings persist exactly across save,
## transform and transfer and are re-judged on load.
## Boundary outcomes: a suspended subject is never
## presented as running, an uninterruptible subject is
## never presented as interruptible, an abandoned
## inspection is never presented as still active or
## completed, and no-interruption is never presented as
## interrupted. Owner not yet wired into the live look
## panel.
const SURFACES := ["look_cursor_movement", "tile_unit_inspection", "look_panel_paging", "look_mode_entry_exit"]
const FORMS := ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"]
const TRANSITIONS := ["interrupt", "preempt", "suspend", "resume", "restart", "abandon"]
const VARIANTS := ["running", "interrupted", "preempted", "suspended", "resumed", "restarted", "abandoned", "compensated", "uninterruptible", "no_interruption"]
# Every surface/form crossing names a real interruption
# question, so all 40 crossings are rowed and none is
# impossible; uninterruptible and no-interruption are
# variants, not crossings, and print distinct from
# running or interrupted.
const ROWED := {
	"look_cursor_movement": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"],
	"tile_unit_inspection": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"],
	"look_panel_paging": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"],
	"look_mode_entry_exit": ["interruptible_subject", "interruption_source", "preemption_priority", "suspension_point", "state_saved_on_suspension", "resumption_trigger", "resumption_point", "interruption_cost", "nested_interruption_handling", "interruption_recording"],
}
const SUBJECT := {
	"look_cursor_movement": "interruptible subject at look cursor movement: interruptible subject is the look cursor position within the look session, and look session, cursor position, inspected subject and panel page carry separate interruption rows; a successor subject is a new interruptible subject and never inherits the prior subject suspension, saved state or resumption point silently; absence of an interruptible subject is stated in words as no subject, never left blank",
	"tile_unit_inspection": "interruptible subject at tile and unit inspection: interruptible subject is the inspected subject, tile, unit or item named in the panel, and look session, cursor position, inspected subject and panel page carry separate interruption rows; a successor subject is a new interruptible subject and never inherits the prior subject suspension, saved state or resumption point silently; absence of an interruptible subject is stated in words as no subject, never left blank",
	"look_panel_paging": "interruptible subject at look-panel paging: interruptible subject is the panel page and scroll position within the tile contents, and look session, cursor position, inspected subject and panel page carry separate interruption rows; a successor subject is a new interruptible subject and never inherits the prior subject suspension, saved state or resumption point silently; absence of an interruptible subject is stated in words as no subject, never left blank",
	"look_mode_entry_exit": "interruptible subject at look-mode entry and exit: interruptible subject is the look session itself, entered or exited as a whole, and look session, cursor position, inspected subject and panel page carry separate interruption rows; a successor subject is a new interruptible subject and never inherits the prior subject suspension, saved state or resumption point silently; absence of an interruptible subject is stated in words as no subject, never left blank",
}
const SOURCE := {
	"look_cursor_movement": "interruption source at look cursor movement: interruption source names each source that may interrupt, danger or announcement, menu or order, cancellation, incapacity or destruction of the inspected subject, and save or load, and each source that must queue or be ignored is stated in words, covering an announcement or danger notice interrupting cursor movement, and a menu preempting cursor movement; interruption by an unrowed source is unrowed, and absence of an interrupting source is stated as no source, never implied by a neighbouring row, citing failure 47 and authority 52 by label only",
	"tile_unit_inspection": "interruption source at tile and unit inspection: interruption source names each source that may interrupt, danger or announcement, menu or order, cancellation, incapacity or destruction of the inspected subject, and save or load, and each source that must queue or be ignored is stated in words, covering an announcement interrupting inspection, and destruction or departure of the inspected subject ending it; interruption by an unrowed source is unrowed, and absence of an interrupting source is stated as no source, never implied by a neighbouring row, citing failure 47 and authority 52 by label only",
	"look_panel_paging": "interruption source at look-panel paging: interruption source names each source that may interrupt, danger or announcement, menu or order, cancellation, incapacity or destruction of the inspected subject, and save or load, and each source that must queue or be ignored is stated in words, covering a menu preempting paging, and a save suspending paging; interruption by an unrowed source is unrowed, and absence of an interrupting source is stated as no source, never implied by a neighbouring row, citing failure 47 and authority 52 by label only",
	"look_mode_entry_exit": "interruption source at look-mode entry and exit: interruption source names each source that may interrupt, danger or announcement, menu or order, cancellation, incapacity or destruction of the inspected subject, and save or load, and each source that must queue or be ignored is stated in words, covering a save suspending look mode, and cancellation abandoning the look session; interruption by an unrowed source is unrowed, and absence of an interrupting source is stated as no source, never implied by a neighbouring row, citing failure 47 and authority 52 by label only",
}
const PRIORITY := {
	"look_cursor_movement": "preemption priority at look cursor movement: preemption priority states the priority comparison that decides preemption against queueing or ignoring, a higher rowed priority preempts, an equal or lower rowed priority queues, and a source stated ignored neither preempts nor queues; interruption at an unrowed priority is unrowed, preempted stays distinct from interrupted and suspended, and no priority is invented for an unrowed source, citing precedence 35 and selection 50 by label only",
	"tile_unit_inspection": "preemption priority at tile and unit inspection: preemption priority states the priority comparison that decides preemption against queueing or ignoring, a higher rowed priority preempts, an equal or lower rowed priority queues, and a source stated ignored neither preempts nor queues; interruption at an unrowed priority is unrowed, preempted stays distinct from interrupted and suspended, and no priority is invented for an unrowed source, citing precedence 35 and selection 50 by label only",
	"look_panel_paging": "preemption priority at look-panel paging: preemption priority states the priority comparison that decides preemption against queueing or ignoring, a higher rowed priority preempts, an equal or lower rowed priority queues, and a source stated ignored neither preempts nor queues; interruption at an unrowed priority is unrowed, preempted stays distinct from interrupted and suspended, and no priority is invented for an unrowed source, citing precedence 35 and selection 50 by label only",
	"look_mode_entry_exit": "preemption priority at look-mode entry and exit: preemption priority states the priority comparison that decides preemption against queueing or ignoring, a higher rowed priority preempts, an equal or lower rowed priority queues, and a source stated ignored neither preempts nor queues; interruption at an unrowed priority is unrowed, preempted stays distinct from interrupted and suspended, and no priority is invented for an unrowed source, citing precedence 35 and selection 50 by label only",
}
const SUSPENSION_POINT := {
	"look_cursor_movement": "suspension point at look cursor movement: suspension point states the exact point work may stop while moving the cursor onto a new tile, immediately, at a safe boundary or never as rowed, and interim project-chosen non-classic suspension is between one completed cursor move and the next, never mid-move; suspension at an unrowed point is unrowed, suspended stays distinct from running, preempted and abandoned, and absence of a suspension point is stated as no suspension point, citing lifecycle 41 and persistence by label only",
	"tile_unit_inspection": "suspension point at tile and unit inspection: suspension point states the exact point work may stop while opening or refreshing the inspection of a subject, immediately, at a safe boundary or never as rowed, and interim project-chosen non-classic suspension is between one completed inspection render and the next, never mid-render; suspension at an unrowed point is unrowed, suspended stays distinct from running, preempted and abandoned, and absence of a suspension point is stated as no suspension point, citing lifecycle 41 and persistence by label only",
	"look_panel_paging": "suspension point at look-panel paging: suspension point states the exact point work may stop while paging or scrolling through the contents list, immediately, at a safe boundary or never as rowed, and interim project-chosen non-classic suspension is between one completed page change and the next, never mid-page; suspension at an unrowed point is unrowed, suspended stays distinct from running, preempted and abandoned, and absence of a suspension point is stated as no suspension point, citing lifecycle 41 and persistence by label only",
	"look_mode_entry_exit": "suspension point at look-mode entry and exit: suspension point states the exact point work may stop while entering or leaving look mode, immediately, at a safe boundary or never as rowed, and interim project-chosen non-classic suspension is at the completed entry or exit boundary, never mid-transition; suspension at an unrowed point is unrowed, suspended stays distinct from running, preempted and abandoned, and absence of a suspension point is stated as no suspension point, citing lifecycle 41 and persistence by label only",
}
const SAVED_STATE := {
	"look_cursor_movement": "state saved on suspension at look cursor movement: state saved on suspension names what is saved, cursor position, look session and the tile under the cursor, and what is discarded, the partial render and any transient highlight, dropped and never presented as saved; suspension losing or inventing cursor position, inspected subject, panel page or partial output contrary to the row is unrowed, and saved state is stated per row, never inherited, citing lifecycle 41 and persistence by label only",
	"tile_unit_inspection": "state saved on suspension at tile and unit inspection: state saved on suspension names what is saved, inspected subject identity, cursor position and panel page, and what is discarded, the partial render and any transient highlight, dropped and never presented as saved; suspension losing or inventing cursor position, inspected subject, panel page or partial output contrary to the row is unrowed, and saved state is stated per row, never inherited, citing lifecycle 41 and persistence by label only",
	"look_panel_paging": "state saved on suspension at look-panel paging: state saved on suspension names what is saved, panel page, scroll position, cursor position and listed membership, and what is discarded, the partial render and any transient highlight, dropped and never presented as saved; suspension losing or inventing cursor position, inspected subject, panel page or partial output contrary to the row is unrowed, and saved state is stated per row, never inherited, citing lifecycle 41 and persistence by label only",
	"look_mode_entry_exit": "state saved on suspension at look-mode entry and exit: state saved on suspension names what is saved, look session state, cursor position, inspected subject and panel page, and what is discarded, the partial render and any transient highlight, dropped and never presented as saved; suspension losing or inventing cursor position, inspected subject, panel page or partial output contrary to the row is unrowed, and saved state is stated per row, never inherited, citing lifecycle 41 and persistence by label only",
}
const RESUMPTION_TRIGGER := {
	"look_cursor_movement": "resumption trigger at look cursor movement: resumption trigger names what resumes the subject, the interrupting announcement or menu closing and the player returning to look mode, who or what may resume it, and the prerequisites rechecked before resumption, subject still present and cursor tile still valid as rowed; resumption on an unrowed trigger, or without the rowed recheck, is unrowed, and absence of a resumption path is stated as no resumption path, citing dependency 60 and reversibility 57 by label only",
	"tile_unit_inspection": "resumption trigger at tile and unit inspection: resumption trigger names what resumes the subject, the interrupting announcement closing, with the inspected subject rechecked as still present, who or what may resume it, and the prerequisites rechecked before resumption, subject still present and cursor tile still valid as rowed; resumption on an unrowed trigger, or without the rowed recheck, is unrowed, and absence of a resumption path is stated as no resumption path, citing dependency 60 and reversibility 57 by label only",
	"look_panel_paging": "resumption trigger at look-panel paging: resumption trigger names what resumes the subject, the preempting menu closing or the load completing, with page membership rechecked, who or what may resume it, and the prerequisites rechecked before resumption, subject still present and cursor tile still valid as rowed; resumption on an unrowed trigger, or without the rowed recheck, is unrowed, and absence of a resumption path is stated as no resumption path, citing dependency 60 and reversibility 57 by label only",
	"look_mode_entry_exit": "resumption trigger at look-mode entry and exit: resumption trigger names what resumes the subject, the load completing or the player re-entering look mode, with session state rechecked, who or what may resume it, and the prerequisites rechecked before resumption, subject still present and cursor tile still valid as rowed; resumption on an unrowed trigger, or without the rowed recheck, is unrowed, and absence of a resumption path is stated as no resumption path, citing dependency 60 and reversibility 57 by label only",
}
const RESUMPTION_POINT := {
	"look_cursor_movement": "resumption point at look cursor movement: resumption point states whether work restarts, continues, compensates or abandons, and interim project-chosen non-classic resumption is that the cursor resumes at the saved tile inspecting the same tile as rowed; continuing where rows promise restart, or restarting where rows promise continue, is unrowed, resumed, restarted, compensated and abandoned stay distinct, and an abandoned subject never silently completes, citing dependency 60 and reversibility 57 by label only",
	"tile_unit_inspection": "resumption point at tile and unit inspection: resumption point states whether work restarts, continues, compensates or abandons, and interim project-chosen non-classic resumption is that inspection continues on the same subject, or restarts where the subject changed, as rowed; continuing where rows promise restart, or restarting where rows promise continue, is unrowed, resumed, restarted, compensated and abandoned stay distinct, and an abandoned subject never silently completes, citing dependency 60 and reversibility 57 by label only",
	"look_panel_paging": "resumption point at look-panel paging: resumption point states whether work restarts, continues, compensates or abandons, and interim project-chosen non-classic resumption is that paging resumes on the saved page with the same membership, or restarts at the first page where membership changed, as rowed; continuing where rows promise restart, or restarting where rows promise continue, is unrowed, resumed, restarted, compensated and abandoned stay distinct, and an abandoned subject never silently completes, citing dependency 60 and reversibility 57 by label only",
	"look_mode_entry_exit": "resumption point at look-mode entry and exit: resumption point states whether work restarts, continues, compensates or abandons, and interim project-chosen non-classic resumption is that the session resumes as saved, or is abandoned outright on cancellation, as rowed; continuing where rows promise restart, or restarting where rows promise continue, is unrowed, resumed, restarted, compensated and abandoned stay distinct, and an abandoned subject never silently completes, citing dependency 60 and reversibility 57 by label only",
}
const COST := {
	"look_cursor_movement": "interruption cost at look cursor movement: interruption cost states the cost of each path, continue, restart, compensate and abandon, in rowed terms such as re-inspection or re-render effort and no consumed inputs where none are rowed, with no invented classic cost figure; a cost charged or waived contrary to the row is unrowed, and absence of cost is stated as no cost, never left blank, citing cost 55 and capacity 56 by label only",
	"tile_unit_inspection": "interruption cost at tile and unit inspection: interruption cost states the cost of each path, continue, restart, compensate and abandon, in rowed terms such as re-inspection or re-render effort and no consumed inputs where none are rowed, with no invented classic cost figure; a cost charged or waived contrary to the row is unrowed, and absence of cost is stated as no cost, never left blank, citing cost 55 and capacity 56 by label only",
	"look_panel_paging": "interruption cost at look-panel paging: interruption cost states the cost of each path, continue, restart, compensate and abandon, in rowed terms such as re-inspection or re-render effort and no consumed inputs where none are rowed, with no invented classic cost figure; a cost charged or waived contrary to the row is unrowed, and absence of cost is stated as no cost, never left blank, citing cost 55 and capacity 56 by label only",
	"look_mode_entry_exit": "interruption cost at look-mode entry and exit: interruption cost states the cost of each path, continue, restart, compensate and abandon, in rowed terms such as re-inspection or re-render effort and no consumed inputs where none are rowed, with no invented classic cost figure; a cost charged or waived contrary to the row is unrowed, and absence of cost is stated as no cost, never left blank, citing cost 55 and capacity 56 by label only",
}
const NESTED := {
	"look_cursor_movement": "nested interruption handling at look cursor movement: nested interruption handling states how a second interruption of an already suspended subject stacks, interim project-chosen non-classic as a stack where the inner suspension resumes first and the outer suspension resumes after it, and abandoning the outer subject while the inner one is live abandons the inner one with it as stated; nested interruption corrupting the outer suspension is unrowed, and no nesting is stated as no nesting where none applies, citing aggregation 46 by label only",
	"tile_unit_inspection": "nested interruption handling at tile and unit inspection: nested interruption handling states how a second interruption of an already suspended subject stacks, interim project-chosen non-classic as a stack where the inner suspension resumes first and the outer suspension resumes after it, and abandoning the outer subject while the inner one is live abandons the inner one with it as stated; nested interruption corrupting the outer suspension is unrowed, and no nesting is stated as no nesting where none applies, citing aggregation 46 by label only",
	"look_panel_paging": "nested interruption handling at look-panel paging: nested interruption handling states how a second interruption of an already suspended subject stacks, interim project-chosen non-classic as a stack where the inner suspension resumes first and the outer suspension resumes after it, and abandoning the outer subject while the inner one is live abandons the inner one with it as stated; nested interruption corrupting the outer suspension is unrowed, and no nesting is stated as no nesting where none applies, citing aggregation 46 by label only",
	"look_mode_entry_exit": "nested interruption handling at look-mode entry and exit: nested interruption handling states how a second interruption of an already suspended subject stacks, interim project-chosen non-classic as a stack where the inner suspension resumes first and the outer suspension resumes after it, and abandoning the outer subject while the inner one is live abandons the inner one with it as stated; nested interruption corrupting the outer suspension is unrowed, and no nesting is stated as no nesting where none applies, citing aggregation 46 by label only",
}
const RECORDING := {
	"look_cursor_movement": "interruption recording at look cursor movement: interruption recording states whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no source, no priority, no suspension point, no saved state, no resumption trigger, no resumption point, no cost, no nesting or no recording, and a surviving record after subject destruction is a record only, never a still active subject; the record names surface, subject, source, priority, suspension point and resumption point",
	"tile_unit_inspection": "interruption recording at tile and unit inspection: interruption recording states whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no source, no priority, no suspension point, no saved state, no resumption trigger, no resumption point, no cost, no nesting or no recording, and a surviving record after subject destruction is a record only, never a still active subject; the record names surface, subject, source, priority, suspension point and resumption point",
	"look_panel_paging": "interruption recording at look-panel paging: interruption recording states whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no source, no priority, no suspension point, no saved state, no resumption trigger, no resumption point, no cost, no nesting or no recording, and a surviving record after subject destruction is a record only, never a still active subject; the record names surface, subject, source, priority, suspension point and resumption point",
	"look_mode_entry_exit": "interruption recording at look-mode entry and exit: interruption recording states whether each interrupt, preempt, suspend, resume, restart, abandon and compensate event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no source, no priority, no suspension point, no saved state, no resumption trigger, no resumption point, no cost, no nesting or no recording, and a surviving record after subject destruction is a record only, never a still active subject; the record names surface, subject, source, priority, suspension point and resumption point",
}
const PERSISTENCE := {
	"look_cursor_movement": "interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording rulings at look cursor movement persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and interruption state is re-judged on load from stored state; a boundary never presents suspended as running, uninterruptible as interruptible, abandoned as completed or still active, no-interruption as interrupted, or a resumed panel as inspecting a different subject than rowed, and never invents cursor state after suspension",
	"tile_unit_inspection": "interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording rulings at tile and unit inspection persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and interruption state is re-judged on load from stored state; a boundary never presents suspended as running, uninterruptible as interruptible, abandoned as completed or still active, no-interruption as interrupted, or a resumed panel as inspecting a different subject than rowed, and never invents cursor state after suspension",
	"look_panel_paging": "interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording rulings at look-panel paging persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and interruption state is re-judged on load from stored state; a boundary never presents suspended as running, uninterruptible as interruptible, abandoned as completed or still active, no-interruption as interrupted, or a resumed panel as inspecting a different subject than rowed, and never invents cursor state after suspension",
	"look_mode_entry_exit": "interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording rulings at look-mode entry and exit persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and interruption state is re-judged on load from stored state; a boundary never presents suspended as running, uninterruptible as interruptible, abandoned as completed or still active, no-interruption as interrupted, or a resumed panel as inspecting a different subject than rowed, and never invents cursor state after suspension",
}
const UNKNOWN := {
	"look_cursor_movement": "unknown interruption at look cursor movement is printed unknown in words and is never assumed running, interruptible, resumable or abandoned; no source, priority, suspension point, saved state or resumption ruling is invented for it",
	"tile_unit_inspection": "unknown interruption at tile and unit inspection is printed unknown in words and is never assumed running, interruptible, resumable or abandoned; no source, priority, suspension point, saved state or resumption ruling is invented for it",
	"look_panel_paging": "unknown interruption at look-panel paging is printed unknown in words and is never assumed running, interruptible, resumable or abandoned; no source, priority, suspension point, saved state or resumption ruling is invented for it",
	"look_mode_entry_exit": "unknown interruption at look-mode entry and exit is printed unknown in words and is never assumed running, interruptible, resumable or abandoned; no source, priority, suspension point, saved state or resumption ruling is invented for it",
}
const AUDIT := {
	"look_cursor_movement": "audit record: interruption at look cursor movement is decided at the interrupt, preempt, suspend, resume, restart, abandon, compensate, save or load it governs; the record that survives is surface, look session, cursor position, inspected subject, panel page, interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording",
	"tile_unit_inspection": "audit record: interruption at tile and unit inspection is decided at the interrupt, preempt, suspend, resume, restart, abandon, compensate, save or load it governs; the record that survives is surface, look session, cursor position, inspected subject, panel page, interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording",
	"look_panel_paging": "audit record: interruption at look-panel paging is decided at the interrupt, preempt, suspend, resume, restart, abandon, compensate, save or load it governs; the record that survives is surface, look session, cursor position, inspected subject, panel page, interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording",
	"look_mode_entry_exit": "audit record: interruption at look-mode entry and exit is decided at the interrupt, preempt, suspend, resume, restart, abandon, compensate, save or load it governs; the record that survives is surface, look session, cursor position, inspected subject, panel page, interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording",
}
const HAZARDS := [
	{"hazard": "a resumed look panel inspecting a different subject than rowed", "ruling": "repaired interim project-chosen non-classic: resumption rechecks the inspected subject and continues only on the same subject, restarting or abandoning as rowed where it changed, and resuming onto a different subject than rowed is unrowed; VERIFY-64-01-F21-15-42-interruption"},
	{"hazard": "cursor state invented after suspension", "ruling": "repaired interim project-chosen non-classic: suspension saves cursor position, inspected subject, panel page and session state exactly and discards the partial render, and inventing cursor state after suspension is unrowed; VERIFY-64-01-F21-15-42-interruption"},
	{"hazard": "an abandoned inspection presented as still active", "ruling": "repaired interim project-chosen non-classic: an abandoned subject is stated abandoned, never presented as still active or completed, and abandoned work silently completing is unrowed; VERIFY-64-01-F21-15-42-interruption"},
	{"hazard": "work interrupted by an unrowed source or at an unrowed priority", "ruling": "repaired interim project-chosen non-classic: only rowed sources interrupt, a higher rowed priority preempts and an equal or lower rowed priority queues, and interruption by an unrowed source or at an unrowed priority is unrowed; VERIFY-64-01-F21-15-42-interruption"},
	{"hazard": "nested interruption corrupting the outer suspension", "ruling": "repaired interim project-chosen non-classic: nested interruptions stack with the inner suspension resuming first, abandoning the outer subject abandons the inner one with it as stated, and corrupting the outer suspension is unrowed; VERIFY-64-01-F21-15-42-interruption"},
	{"hazard": "suspension losing saved state, resumption continuing where rows promise restart or restarting where rows promise continue, or suspended, uninterruptible or no-interruption presented as running, interruptible or interrupted", "ruling": "repaired interim project-chosen non-classic: saved state persists exactly, continue, restart, compensate and abandon paths stay distinct with costs stated, and all 10 variants stay distinct; VERIFY-64-01-F21-15-42-interruption"},
]

# One interruption case. Context flags name the
# 10 variants plus unknown interruption and the
# hazard controls. Variants stay distinct.
static func interruption(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subject":
			"look session, cursor position, inspected subject or panel page as rowed",
		"saved_state":
			"cursor position, inspected subject, panel page and session state as rowed",
		"running_interrupted_same": false,
		"interrupted_preempted_same": false,
		"preempted_suspended_same": false,
		"suspended_resumed_same": false,
		"resumed_restarted_same": false,
		"restarted_abandoned_same": false,
		"abandoned_compensated_same": false,
		"uninterruptible_running_same": false,
		"no_interruption_running_same": false,
		"suspended_presented_running": false,
		"abandoned_presented_active": false,
		"unknown_assumed_running": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_interruption", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown interruption printed unknown in words, never assumed running, interruptible, resumable or abandoned; no source, priority, suspension point, saved state or resumption ruling is invented"
		return base
	for flag in ["resumed_different_subject",
			"cursor_state_invented",
			"abandoned_presented_active",
			"abandoned_silently_completes",
			"unrowed_source",
			"unrowed_priority",
			"nested_corrupts_outer",
			"suspension_loses_saved_state",
			"suspension_invents_state",
			"continues_where_restart_promised",
			"restarts_where_continue_promised",
			"suspended_presented_running",
			"uninterruptible_presented_interruptible"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: resumption rechecks and continues only on the same subject, saved cursor, subject, page and session state persist exactly and nothing is invented, abandoned work is stated abandoned and never completes silently, only rowed sources at rowed priorities interrupt, nested interruptions stack without corrupting the outer suspension, and continue, restart, compensate and abandon stay distinct"
			return base
	var rows := {
		"running": "running: the look session, cursor, inspection or page is actively running undisturbed; running is distinct from interrupted, uninterruptible and no-interruption",
		"interrupted": "interrupted: a rowed source has interrupted the subject and its suspension or resumption ruling applies; interrupted is distinct from running and from preempted",
		"preempted": "preempted: a higher rowed priority source has preempted the subject, as a menu preempts cursor movement; preempted is distinct from interrupted and from suspended",
		"suspended": "suspended: the subject is suspended at a rowed safe boundary with cursor, subject, page and session state saved; suspended is distinct from preempted, resumed and running and never presented as running",
		"resumed": "resumed: the subject has resumed on a rowed trigger after prerequisites were rechecked, continuing from saved state as rowed; resumed is distinct from suspended and from restarted",
		"restarted": "restarted: resumption restarted the inspection, paging or session from the beginning as rowed where the subject changed; restarted is distinct from resumed and from abandoned",
		"abandoned": "abandoned: the subject is abandoned outright as rowed, as on cancellation or destruction of the inspected subject; abandoned is distinct from restarted and compensated and never presented as still active or completed",
		"compensated": "compensated: partial work is compensated as rowed, by re-listing or re-rendering, with the cost stated; compensated is distinct from abandoned and from resumed",
		"uninterruptible": "uninterruptible: no rowed source may interrupt this subject, stated in words; uninterruptible is distinct from running and never presented as interruptible",
		"no_interruption": "no-interruption: no interruption applies to this subject or view, stated in words; no-interruption is distinct from running and from interrupted",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_interruption":
				base["source"] = "no source"
				base["priority"] = "no priority"
				base["suspension_point"] = "no suspension point"
				return base
			if v == "uninterruptible":
				base["source"] = "no interrupting source"
				base["resumption_trigger"] = "no resumption path"
				return base
			return base
	base["verdict"] = "running"
	base["reason"] = rows["running"]
	return base
# Interruption change events, each distinct.
static func interruption_event(event: String) \
		-> Dictionary:
	var rows := {
		"interrupting": ["interrupted", "a rowed source interrupts the subject at its rowed priority, preempting, queueing or being ignored as rowed"],
		"preempting": ["preempted", "a higher rowed priority source preempts the subject, as a menu preempts cursor movement or paging"],
		"suspending": ["suspended", "the subject suspends at a rowed safe boundary, saving cursor position, inspected subject, panel page and session state and discarding the partial render"],
		"resuming": ["resumed", "the subject resumes on a rowed trigger after prerequisites are rechecked, continuing from saved state as rowed"],
		"restarting": ["restarted", "resumption restarts the inspection, paging or session from the beginning as rowed where the subject changed"],
		"abandoning": ["abandoned", "the subject is abandoned outright as rowed, never presented as still active and never silently completing"],
		"compensating": ["compensated", "partial work is compensated as rowed by re-listing or re-rendering, with the cost stated"],
		"nesting": ["nested", "a second interruption of an already suspended subject stacks, the inner suspension resuming first and the outer after it"],
		"recording": ["recorded", "interruptible subject, source, priority, suspension point, saved state, resumption trigger, resumption point, cost, nesting and recording rulings are written to the audit record; an unrecorded interruption change is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, interrupting surface or stored-state change per event",
		"reporter": "the interruption check that decided the event, named in the record",
		"observers": "player and panel for the affected look session, cursor, inspected subject or page",
		"label_kind":
			"interim project-chosen non-classic"}
# Interruption across a boundary, preserved exactly.
static func interruption_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "save_transform",
		"transform", "transfer",
		"mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"suspended_running_by_boundary": false,
		"abandoned_active_by_boundary": false,
		"different_subject_by_boundary": false,
		"cursor_invented_by_boundary": false,
		"saved_state_lost_by_boundary": false,
		"unrowed_source_by_boundary": false,
		"unknown_assumed_running_by_boundary": false}


# Full 70.59 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "interrupt") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed interruption form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed interruption forms of this surface into another form" % [form, surface],
		"interruptible_subject": SUBJECT[surface],
		"interruption_source": SOURCE[surface],
		"preemption_priority": PRIORITY[surface],
		"suspension_point": SUSPENSION_POINT[surface],
		"state_saved_on_suspension": SAVED_STATE[surface],
		"resumption_trigger": RESUMPTION_TRIGGER[surface],
		"resumption_point": RESUMPTION_POINT[surface],
		"interruption_cost": COST[surface],
		"nested_interruption_handling": NESTED[surface],
		"interruption_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_interruption": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look session, cursor position, inspected subject, tile, unit, item and panel page identities, interruptible subject, interruption source, preemption priority, suspension point, state saved on suspension, resumption trigger, resumption point, interruption cost, nested interruption handling and interruption recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under interruption form %s at transition %s exactly as rowed: subject, source, priority, suspension point, saved state, resumption point, full 70.59 tuple and variant in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first; interim never presented as classic, suspended never as running, uninterruptible never as interruptible, abandoned never as completed or still active, no-interruption never as interrupted" % [surface, form, transition],
		"verify":
			"VERIFY-64-01-F21-15-42-interruption",
		"interim_label": "interim project-chosen non-classic; Prompt 70.59 not yet landed"}

static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for t in TRANSITIONS:
				var r := resolve(s, f, t)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + t)
					continue
				for k in ["interruptible_subject",
						"interruption_source",
						"preemption_priority",
						"suspension_point",
						"state_saved_on_suspension",
						"resumption_trigger",
						"resumption_point",
						"interruption_cost",
						"nested_interruption_handling",
						"interruption_recording",
						"boundary_persistence",
						"unknown_interruption",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"feedback_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 240 or impossible != 0:
		e.append("census 240/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "interruptible_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
				"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
				"interruptible_subject",
				"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 10 variants, each reachable and
	# distinct, plus unknown never assumed running.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if interruption(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := interruption(
		{"unknown_interruption": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_running"]:
		e.append("unknown assumed running")
	var ni := interruption({"no_interruption": true})
	if ni["source"] != "no source" \
			or ni["priority"] != "no priority" \
			or ni["suspension_point"] \
				!= "no suspension point":
		e.append("no-interruption invented fields")
	var ui := interruption({"uninterruptible": true})
	if ui["source"] != "no interrupting source" \
			or ui["resumption_trigger"] \
				!= "no resumption path":
		e.append("uninterruptible invented fields")
	if interruption({"running": true})[
			"running_interrupted_same"] \
			or interruption({"interrupted": true})[
			"interrupted_preempted_same"] \
			or interruption({"preempted": true})[
			"preempted_suspended_same"] \
			or interruption({"suspended": true})[
			"suspended_resumed_same"] \
			or interruption({"suspended": true})[
			"suspended_presented_running"] \
			or interruption({"resumed": true})[
			"resumed_restarted_same"] \
			or interruption({"restarted": true})[
			"restarted_abandoned_same"] \
			or interruption({"abandoned": true})[
			"abandoned_compensated_same"] \
			or interruption({"abandoned": true})[
			"abandoned_presented_active"] \
			or interruption({"uninterruptible": true})[
			"uninterruptible_running_same"] \
			or interruption({"no_interruption": true})[
			"no_interruption_running_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# resumed-different-subject hazard first.
	for flag in ["resumed_different_subject",
			"cursor_state_invented",
			"abandoned_presented_active",
			"abandoned_silently_completes",
			"unrowed_source",
			"unrowed_priority",
			"nested_corrupts_outer",
			"suspension_loses_saved_state",
			"suspension_invents_state",
			"continues_where_restart_promised",
			"restarts_where_continue_promised",
			"suspended_presented_running",
			"uninterruptible_presented_interruptible"]:
		if interruption({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"interrupting": "interrupted",
		"preempting": "preempted",
		"suspending": "suspended",
		"resuming": "resumed",
		"restarting": "restarted",
		"abandoning": "abandoned",
		"compensating": "compensated",
		"nesting": "nested",
		"recording": "recorded"}
	for ev in expect:
		if interruption_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if interruption_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
			"transform", "transfer",
			"mode_transfer"]:
			var rb := interruption_boundary(v, b)
			if rb["variant"] != v \
					or rb["suspended_running_by_boundary"] \
					or rb["abandoned_active_by_boundary"] \
					or rb["different_subject_by_boundary"] \
					or rb["cursor_invented_by_boundary"] \
					or rb["saved_state_lost_by_boundary"] \
					or rb["unrowed_source_by_boundary"] \
					or rb["unknown_assumed_running_by_boundary"]:
				e.append("boundary " + v + b)
	if interruption_boundary("running",
			"sideways")["verdict"] != "unrowed" \
			or interruption_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

