class_name LookPanelDependencyForms
extends RefCounted
## Prompt 15.38 sole owner: look-panel dependency
## forms. Host Prompt 15.37 cited, none restated.
## Dependency template Prompt 70.55 cited (dependent
## subject, prerequisite/requirement, dependency kind
## hard/soft/partial/alternative, satisfaction state,
## blocking/waiting, unblocking trigger, cascade on
## prerequisite loss, dependency cycle,
## waiver/substitution of prerequisite, dependency
## recording; neighbours precedence 35, selection 50,
## topology 51, authority 52, obligation 53, causality
## 42, capacity 56 and representation 59 cited by label
## only, never restated; registers 140.40/444.37 by
## label only). Built before 70.55 lands, rows are
## interim and report PARTIAL naming 70.55.
## PARTIAL naming VERIFY-60-01-F21-15-38-dependency: no
## staged genuine 0.47.05 observation pins any look-
## panel prerequisite, kind, satisfaction, blocking or
## unblocking, cascade, cycle, waiver or substitution,
## or recording, and no remembered or invented classic
## dependency behaviour is baked in.
## Interim rows are project-chosen, non-classic: a
## cursor tile and known contents are hard
## prerequisites before rows form, an empty tile
## satisfies opening with no rows or a stated blank
## row, and selection before detail with quantity and
## state currency partial, so a stale selection only
## partially satisfies detail and is stated stale; a
## satisfied selection never satisfies an action, whose
## target and applicability prerequisites are judged
## separately at action time; panel values are trusted
## only where stored state agrees, display text alone
## never satisfies a reader, and divergence blocks
## trust until refresh from stored state with no waiver
## actor granted by default; every block names its
## unblocking trigger, unblocks on that trigger after
## re-judging from stored state, and never unblocks
## without it; loss, revocation or destruction of a
## prerequisite cascades to exactly its rowed
## dependents, detail stating its subject gone and
## actions on a removed subject cancelled and stated,
## never pointing at nothing; selection and detail
## depending on each other is detected and stated
## cyclic, never deadlocking silently, and broken by
## rooting selection in the stored subject; hard
## prerequisites are never waived, soft waiver and
## named substitution belong to the player explicitly
## and are recorded, waived and substituted never
## presented as originally satisfied; satisfaction is
## re-judged on load, never restored unjudged; no-
## dependency invents no prerequisite; unknown
## dependency is printed unknown, never assumed
## satisfied; dependent, prerequisite, kind,
## satisfaction, blocking, trigger, cascade, cycle,
## waiver-substitution and recording rulings persist
## exactly across save, transform and transfer, or the
## recomputation point prints. Owner not yet wired into
## the live look panel.

const SURFACES := ["panel_opening_tile_contents", "row_selection_detail", "panel_actions_dependents", "panel_stored_divergence", "panel_persistence_save_load"]
const FORMS := [
	"dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"]
const TRANSITIONS := ["start",
	"continue", "complete"]
const VARIANTS := ["satisfied",
	"unsatisfied", "partially_satisfied",
	"blocked", "waived", "substituted",
	"cyclic", "broken", "no_dependency"]
# Every surface/form crossing names a real
# dependency question, so all 50
# crossings are rowed and none is
# impossible; no-dependency is a
# variant, not a crossing, and prints
# with no prerequisite invented.
const ROWED := {
	"panel_opening_tile_contents": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"],
	"row_selection_detail": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"],
	"panel_actions_dependents": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"],
	"panel_stored_divergence": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"],
	"panel_persistence_save_load": ["dependent_subject", "prerequisite_requirement", "dependency_kind", "satisfaction_state", "blocking_waiting", "unblocking_trigger", "cascade_prerequisite_loss", "dependency_cycle", "waiver_substitution", "dependency_recording"],
}
const DEPENDENT := {
	"panel_opening_tile_contents": "dependent/subject at panel opening and tile contents: the dependent is the look panel, its row, its detail or its action that needs a prerequisite before it may start, continue or complete, neighbours precedence, selection, topology, authority, obligation, causality, capacity and representation cited by label only; a dependent with no prerequisite is stated no-dependency and none is invented, and an unknown dependent is printed unknown, never assumed ready; the panel itself is the dependent at opening and depends on a cursor tile and its contents before rows form",
	"row_selection_detail": "dependent/subject at row selection and detail: the dependent is the look panel, its row, its detail or its action that needs a prerequisite before it may start, continue or complete, neighbours precedence, selection, topology, authority, obligation, causality, capacity and representation cited by label only; a dependent with no prerequisite is stated no-dependency and none is invented, and an unknown dependent is printed unknown, never assumed ready; row detail is the dependent and depends on a selection before detail is shown",
	"panel_actions_dependents": "dependent/subject at panel actions and dependents: the dependent is the look panel, its row, its detail or its action that needs a prerequisite before it may start, continue or complete, neighbours precedence, selection, topology, authority, obligation, causality, capacity and representation cited by label only; a dependent with no prerequisite is stated no-dependency and none is invented, and an unknown dependent is printed unknown, never assumed ready; each panel action is its own dependent, separate from the selection it acts on",
	"panel_stored_divergence": "dependent/subject at panel-versus-stored divergence: the dependent is the look panel, its row, its detail or its action that needs a prerequisite before it may start, continue or complete, neighbours precedence, selection, topology, authority, obligation, causality, capacity and representation cited by label only; a dependent with no prerequisite is stated no-dependency and none is invented, and an unknown dependent is printed unknown, never assumed ready; any reader trusting panel values is the dependent and depends on stored state before panel values are trusted",
	"panel_persistence_save_load": "dependent/subject at panel persistence across save and load: the dependent is the look panel, its row, its detail or its action that needs a prerequisite before it may start, continue or complete, neighbours precedence, selection, topology, authority, obligation, causality, capacity and representation cited by label only; a dependent with no prerequisite is stated no-dependency and none is invented, and an unknown dependent is printed unknown, never assumed ready; the restored panel, cursor and selection are the dependents after load and are re-judged before use",
}
const PREREQUISITE := {
	"panel_opening_tile_contents": "prerequisite/requirement at panel opening and tile contents: each prerequisite is named in words with the stored fact that satisfies it: cursor tile present, tile contents known, selected subject present, quantity and state values current, action target present, and stored record agreeing with the display; a prerequisite is never satisfied by display text alone, by row position, or by a look-alike subject, and an unnamed prerequisite gates nothing; cursor, tile and contents are the prerequisites; an empty tile satisfies opening with no rows or a stated blank row, and an unseen tile satisfies only the contents actually known, never invented contents",
	"row_selection_detail": "prerequisite/requirement at row selection and detail: each prerequisite is named in words with the stored fact that satisfies it: cursor tile present, tile contents known, selected subject present, quantity and state values current, action target present, and stored record agreeing with the display; a prerequisite is never satisfied by display text alone, by row position, or by a look-alike subject, and an unnamed prerequisite gates nothing; the selected row subject, its quantity and its state values gate detail display; a stale selection is named stale and only partially satisfies detail",
	"panel_actions_dependents": "prerequisite/requirement at panel actions and dependents: each prerequisite is named in words with the stored fact that satisfies it: cursor tile present, tile contents known, selected subject present, quantity and state values current, action target present, and stored record agreeing with the display; a prerequisite is never satisfied by display text alone, by row position, or by a look-alike subject, and an unnamed prerequisite gates nothing; selection is one prerequisite and the action has its own: target present, target still the selected subject, and the action still applicable; a satisfied selection never satisfies the action by itself",
	"panel_stored_divergence": "prerequisite/requirement at panel-versus-stored divergence: each prerequisite is named in words with the stored fact that satisfies it: cursor tile present, tile contents known, selected subject present, quantity and state values current, action target present, and stored record agreeing with the display; a prerequisite is never satisfied by display text alone, by row position, or by a look-alike subject, and an unnamed prerequisite gates nothing; the stored facts behind quantity, state and subject presence are the prerequisites; where display and stored state disagree the stored record, not the panel, is what a dependent reader may rely on, and neither satisfies the reader until the divergence is stated and refreshed",
	"panel_persistence_save_load": "prerequisite/requirement at panel persistence across save and load: each prerequisite is named in words with the stored fact that satisfies it: cursor tile present, tile contents known, selected subject present, quantity and state values current, action target present, and stored record agreeing with the display; a prerequisite is never satisfied by display text alone, by row position, or by a look-alike subject, and an unnamed prerequisite gates nothing; cursor, selection and tile prerequisites are re-named after load from stored state; a prerequisite remembered only in the prior display gates nothing after load",
}
const KIND := {
	"panel_opening_tile_contents": "dependency/kind at panel opening and tile contents: kind is hard, soft, partial or alternative and the kinds stay distinct: a hard prerequisite blocks start, continuation or completion until satisfied, a soft prerequisite warns in words and may be waived only as rowed, a partial prerequisite lets only the satisfied part proceed with the unsatisfied part stated, and an alternative prerequisite is satisfied by any one of its named alternatives with the one used stated; no kind is silently read as another; cursor tile is hard, known contents are partial where only some contents are known, and a blank row is the named alternative for an empty tile",
	"row_selection_detail": "dependency/kind at row selection and detail: kind is hard, soft, partial or alternative and the kinds stay distinct: a hard prerequisite blocks start, continuation or completion until satisfied, a soft prerequisite warns in words and may be waived only as rowed, a partial prerequisite lets only the satisfied part proceed with the unsatisfied part stated, and an alternative prerequisite is satisfied by any one of its named alternatives with the one used stated; no kind is silently read as another; selected subject presence is hard for detail, current quantity and state are partial, and a stated stale detail is the soft alternative never presented as current",
	"panel_actions_dependents": "dependency/kind at panel actions and dependents: kind is hard, soft, partial or alternative and the kinds stay distinct: a hard prerequisite blocks start, continuation or completion until satisfied, a soft prerequisite warns in words and may be waived only as rowed, a partial prerequisite lets only the satisfied part proceed with the unsatisfied part stated, and an alternative prerequisite is satisfied by any one of its named alternatives with the one used stated; no kind is silently read as another; target presence is hard for an action, selection alone is never the alternative that satisfies it, and applicability is partial where only part of the action can proceed",
	"panel_stored_divergence": "dependency/kind at panel-versus-stored divergence: kind is hard, soft, partial or alternative and the kinds stay distinct: a hard prerequisite blocks start, continuation or completion until satisfied, a soft prerequisite warns in words and may be waived only as rowed, a partial prerequisite lets only the satisfied part proceed with the unsatisfied part stated, and an alternative prerequisite is satisfied by any one of its named alternatives with the one used stated; no kind is silently read as another; stored-state agreement is hard before panel values are trusted, and refresh from stored state is the named alternative to trusting a diverged display",
	"panel_persistence_save_load": "dependency/kind at panel persistence across save and load: kind is hard, soft, partial or alternative and the kinds stay distinct: a hard prerequisite blocks start, continuation or completion until satisfied, a soft prerequisite warns in words and may be waived only as rowed, a partial prerequisite lets only the satisfied part proceed with the unsatisfied part stated, and an alternative prerequisite is satisfied by any one of its named alternatives with the one used stated; no kind is silently read as another; re-judging after load is hard before restored detail or actions proceed, and reselecting from stored contents is the alternative where the restored selection no longer satisfies",
}
const SATISFACTION := {
	"panel_opening_tile_contents": "satisfaction/state at panel opening and tile contents: satisfaction is judged from stored state at the moment the dependent would start, continue or complete, by the named judge for that surface, and is stated satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken or no-dependency; satisfaction after blocking and withdrawal after satisfaction are both rowed, a withdrawn prerequisite returns the dependent to unsatisfied or blocked in words, and blocked or partially-satisfied is never presented as satisfied; the panel opening check judges cursor, tile and contents from stored tile state and states who judged what the panel may show",
	"row_selection_detail": "satisfaction/state at row selection and detail: satisfaction is judged from stored state at the moment the dependent would start, continue or complete, by the named judge for that surface, and is stated satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken or no-dependency; satisfaction after blocking and withdrawal after satisfaction are both rowed, a withdrawn prerequisite returns the dependent to unsatisfied or blocked in words, and blocked or partially-satisfied is never presented as satisfied; the selection check judges row, quantity and state currency; contents arriving or changing under the cursor trigger re-judging and unblock detail only when the new contents satisfy",
	"panel_actions_dependents": "satisfaction/state at panel actions and dependents: satisfaction is judged from stored state at the moment the dependent would start, continue or complete, by the named judge for that surface, and is stated satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken or no-dependency; satisfaction after blocking and withdrawal after satisfaction are both rowed, a withdrawn prerequisite returns the dependent to unsatisfied or blocked in words, and blocked or partially-satisfied is never presented as satisfied; the action check judges its own prerequisites at action time, so a selection satisfied earlier can still leave the action unsatisfied or blocked",
	"panel_stored_divergence": "satisfaction/state at panel-versus-stored divergence: satisfaction is judged from stored state at the moment the dependent would start, continue or complete, by the named judge for that surface, and is stated satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken or no-dependency; satisfaction after blocking and withdrawal after satisfaction are both rowed, a withdrawn prerequisite returns the dependent to unsatisfied or blocked in words, and blocked or partially-satisfied is never presented as satisfied; the divergence check judges display against stored record; agreement satisfies, disagreement leaves trust unsatisfied until refresh, and the judge is named in the record",
	"panel_persistence_save_load": "satisfaction/state at panel persistence across save and load: satisfaction is judged from stored state at the moment the dependent would start, continue or complete, by the named judge for that surface, and is stated satisfied, unsatisfied, partially-satisfied, blocked, waived, substituted, cyclic, broken or no-dependency; satisfaction after blocking and withdrawal after satisfaction are both rowed, a withdrawn prerequisite returns the dependent to unsatisfied or blocked in words, and blocked or partially-satisfied is never presented as satisfied; the load check re-judges cursor, selection and tile satisfaction on load; satisfaction carried in the save is a claim to re-judge, never trusted as-is",
}
const BLOCKING := {
	"panel_opening_tile_contents": "blocking/waiting at panel opening and tile contents: an unsatisfied hard prerequisite blocks its dependent and the block states what is waited for and the unblocking trigger; blocked is distinct from merely unsatisfied, from partially-satisfied and from broken, a blocked dependent never proceeds as if satisfied, and waiting never silently expires into satisfaction; opening with no cursor tile blocks rows and states the cursor trigger; an empty tile does not block, it satisfies with no rows",
	"row_selection_detail": "blocking/waiting at row selection and detail: an unsatisfied hard prerequisite blocks its dependent and the block states what is waited for and the unblocking trigger; blocked is distinct from merely unsatisfied, from partially-satisfied and from broken, a blocked dependent never proceeds as if satisfied, and waiting never silently expires into satisfaction; detail blocked on contents that have not arrived states the arrival or refresh trigger it waits for",
	"panel_actions_dependents": "blocking/waiting at panel actions and dependents: an unsatisfied hard prerequisite blocks its dependent and the block states what is waited for and the unblocking trigger; blocked is distinct from merely unsatisfied, from partially-satisfied and from broken, a blocked dependent never proceeds as if satisfied, and waiting never silently expires into satisfaction; an action whose target or applicability prerequisite is unsatisfied blocks at the action even where selection is satisfied, and states its own trigger",
	"panel_stored_divergence": "blocking/waiting at panel-versus-stored divergence: an unsatisfied hard prerequisite blocks its dependent and the block states what is waited for and the unblocking trigger; blocked is distinct from merely unsatisfied, from partially-satisfied and from broken, a blocked dependent never proceeds as if satisfied, and waiting never silently expires into satisfaction; trust in diverged panel values blocks until refresh from stored state, and the block names the diverged values",
	"panel_persistence_save_load": "blocking/waiting at panel persistence across save and load: an unsatisfied hard prerequisite blocks its dependent and the block states what is waited for and the unblocking trigger; blocked is distinct from merely unsatisfied, from partially-satisfied and from broken, a blocked dependent never proceeds as if satisfied, and waiting never silently expires into satisfaction; restored detail and actions block after load until re-judging satisfies them, and the block states the re-judging trigger",
}
const TRIGGER := {
	"panel_opening_tile_contents": "unblocking/trigger at panel opening and tile contents: every block names its unblocking trigger and unblocks when that trigger fires and re-judging satisfies the prerequisite; unblocking without the trigger is unrowed, a trigger that fires without unblocking a now-satisfied dependent is unrowed, and unblocking re-judges from stored state rather than assuming the trigger satisfied everything; cursor arriving on a tile, or contents becoming known, unblocks opening rows after re-judging",
	"row_selection_detail": "unblocking/trigger at row selection and detail: every block names its unblocking trigger and unblocks when that trigger fires and re-judging satisfies the prerequisite; unblocking without the trigger is unrowed, a trigger that fires without unblocking a now-satisfied dependent is unrowed, and unblocking re-judges from stored state rather than assuming the trigger satisfied everything; contents arriving under the cursor, selection refresh, or reselection unblocks detail; detail blocked on arriving contents must unblock once they satisfy",
	"panel_actions_dependents": "unblocking/trigger at panel actions and dependents: every block names its unblocking trigger and unblocks when that trigger fires and re-judging satisfies the prerequisite; unblocking without the trigger is unrowed, a trigger that fires without unblocking a now-satisfied dependent is unrowed, and unblocking re-judges from stored state rather than assuming the trigger satisfied everything; target returning, applicability returning, or explicit reselection unblocks an action after its own re-judging",
	"panel_stored_divergence": "unblocking/trigger at panel-versus-stored divergence: every block names its unblocking trigger and unblocks when that trigger fires and re-judging satisfies the prerequisite; unblocking without the trigger is unrowed, a trigger that fires without unblocking a now-satisfied dependent is unrowed, and unblocking re-judges from stored state rather than assuming the trigger satisfied everything; refresh regenerating panel values from stored state unblocks trust; no other event unblocks a diverged display",
	"panel_persistence_save_load": "unblocking/trigger at panel persistence across save and load: every block names its unblocking trigger and unblocks when that trigger fires and re-judging satisfies the prerequisite; unblocking without the trigger is unrowed, a trigger that fires without unblocking a now-satisfied dependent is unrowed, and unblocking re-judges from stored state rather than assuming the trigger satisfied everything; completed re-judging on load, or reselection from stored contents, unblocks the restored panel",
}
const CASCADE := {
	"panel_opening_tile_contents": "cascade/prerequisite-loss at panel opening and tile contents: loss, revocation or destruction of a prerequisite mid-course cascades to exactly its rowed dependents, each stated in words: detail closes or states its subject gone, actions on a removed subject are cancelled and stated, and trust in values derived from the lost prerequisite is withdrawn; cascade absent where rowed, cascade beyond rowed dependents, and dependents left pointing at nothing are all unrowed; losing the cursor tile or its contents cascades to rows, detail and actions built on them, each stated",
	"row_selection_detail": "cascade/prerequisite-loss at row selection and detail: loss, revocation or destruction of a prerequisite mid-course cascades to exactly its rowed dependents, each stated in words: detail closes or states its subject gone, actions on a removed subject are cancelled and stated, and trust in values derived from the lost prerequisite is withdrawn; cascade absent where rowed, cascade beyond rowed dependents, and dependents left pointing at nothing are all unrowed; removal of the selected subject cascades to its detail, which states the subject gone rather than showing detail for nothing",
	"panel_actions_dependents": "cascade/prerequisite-loss at panel actions and dependents: loss, revocation or destruction of a prerequisite mid-course cascades to exactly its rowed dependents, each stated in words: detail closes or states its subject gone, actions on a removed subject are cancelled and stated, and trust in values derived from the lost prerequisite is withdrawn; cascade absent where rowed, cascade beyond rowed dependents, and dependents left pointing at nothing are all unrowed; removal of the selected subject cascades to every panel action pointing at it; those actions are cancelled and stated, never left pointing at nothing with no cascade",
	"panel_stored_divergence": "cascade/prerequisite-loss at panel-versus-stored divergence: loss, revocation or destruction of a prerequisite mid-course cascades to exactly its rowed dependents, each stated in words: detail closes or states its subject gone, actions on a removed subject are cancelled and stated, and trust in values derived from the lost prerequisite is withdrawn; cascade absent where rowed, cascade beyond rowed dependents, and dependents left pointing at nothing are all unrowed; loss or revocation of the stored facts behind panel values cascades to every reader trusting them and withdraws that trust in words",
	"panel_persistence_save_load": "cascade/prerequisite-loss at panel persistence across save and load: loss, revocation or destruction of a prerequisite mid-course cascades to exactly its rowed dependents, each stated in words: detail closes or states its subject gone, actions on a removed subject are cancelled and stated, and trust in values derived from the lost prerequisite is withdrawn; cascade absent where rowed, cascade beyond rowed dependents, and dependents left pointing at nothing are all unrowed; a prerequisite lost across save and load cascades on load to restored detail and actions before either proceeds",
}
const CYCLE := {
	"panel_opening_tile_contents": "dependency/cycle at panel opening and tile contents: a cycle, where dependents each wait on the other, is detected and stated cyclic, never left deadlocking silently and never presented as merely waiting; the cycle is broken at a stated point by rooting one side in stored state, cyclic is distinct from broken, and forming or breaking a cycle are rowed events with named actors; rows depending on a selection that depends on those rows is detected and broken by rooting rows in stored tile contents",
	"row_selection_detail": "dependency/cycle at row selection and detail: a cycle, where dependents each wait on the other, is detected and stated cyclic, never left deadlocking silently and never presented as merely waiting; the cycle is broken at a stated point by rooting one side in stored state, cyclic is distinct from broken, and forming or breaking a cycle are rowed events with named actors; selection and detail each depending on the other is the named cycle here; it is broken by rooting selection in the stored subject, never by assuming detail",
	"panel_actions_dependents": "dependency/cycle at panel actions and dependents: a cycle, where dependents each wait on the other, is detected and stated cyclic, never left deadlocking silently and never presented as merely waiting; the cycle is broken at a stated point by rooting one side in stored state, cyclic is distinct from broken, and forming or breaking a cycle are rowed events with named actors; an action depending on detail that depends on the action outcome is detected, stated cyclic and broken before either proceeds",
	"panel_stored_divergence": "dependency/cycle at panel-versus-stored divergence: a cycle, where dependents each wait on the other, is detected and stated cyclic, never left deadlocking silently and never presented as merely waiting; the cycle is broken at a stated point by rooting one side in stored state, cyclic is distinct from broken, and forming or breaking a cycle are rowed events with named actors; panel values depending on a reader judgement that depends on panel values is detected and broken by rooting judgement in the stored record",
	"panel_persistence_save_load": "dependency/cycle at panel persistence across save and load: a cycle, where dependents each wait on the other, is detected and stated cyclic, never left deadlocking silently and never presented as merely waiting; the cycle is broken at a stated point by rooting one side in stored state, cyclic is distinct from broken, and forming or breaking a cycle are rowed events with named actors; panel detail depending on a selection that depends on the detail after load is detected on load, stated cyclic and broken at the stored subject",
}
const WAIVER := {
	"panel_opening_tile_contents": "waiver/substitution at panel opening and tile contents: waiver and substitution are granted only to the actor the row names: the player may explicitly waive a soft prerequisite or accept a named substitute, a hard prerequisite is never waived and is met only by satisfaction or a named alternative substitute, and waiver or substitution by an ungranted actor is unrowed; waived and substituted are stated as such and never presented as originally satisfied; a blank row substitutes for contents on an empty tile and is stated substituted; cursor tile itself is hard and unwaivable",
	"row_selection_detail": "waiver/substitution at row selection and detail: waiver and substitution are granted only to the actor the row names: the player may explicitly waive a soft prerequisite or accept a named substitute, a hard prerequisite is never waived and is met only by satisfaction or a named alternative substitute, and waiver or substitution by an ungranted actor is unrowed; waived and substituted are stated as such and never presented as originally satisfied; stated stale detail substitutes for current detail only where the player explicitly accepts it, and is never presented as current satisfaction",
	"panel_actions_dependents": "waiver/substitution at panel actions and dependents: waiver and substitution are granted only to the actor the row names: the player may explicitly waive a soft prerequisite or accept a named substitute, a hard prerequisite is never waived and is met only by satisfaction or a named alternative substitute, and waiver or substitution by an ungranted actor is unrowed; waived and substituted are stated as such and never presented as originally satisfied; no waiver lets an action proceed on a removed or inapplicable target; reselection of a present subject is the substitute and is recorded",
	"panel_stored_divergence": "waiver/substitution at panel-versus-stored divergence: waiver and substitution are granted only to the actor the row names: the player may explicitly waive a soft prerequisite or accept a named substitute, a hard prerequisite is never waived and is met only by satisfaction or a named alternative substitute, and waiver or substitution by an ungranted actor is unrowed; waived and substituted are stated as such and never presented as originally satisfied; a divergence waiver is granted to no actor by default: neither panel nor reader may waive stored-state agreement, and an ungranted divergence waiver is unrowed",
	"panel_persistence_save_load": "waiver/substitution at panel persistence across save and load: waiver and substitution are granted only to the actor the row names: the player may explicitly waive a soft prerequisite or accept a named substitute, a hard prerequisite is never waived and is met only by satisfaction or a named alternative substitute, and waiver or substitution by an ungranted actor is unrowed; waived and substituted are stated as such and never presented as originally satisfied; restored satisfaction is never waived on load; reselection from stored contents substitutes for a selection that no longer satisfies",
}
const RECORDING := {
	"panel_opening_tile_contents": "dependency/recording at panel opening and tile contents: dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver or substitution rulings are recorded per row; an unrecorded dependency is unrowed, absent fields are stated in words as no subject, no prerequisite, no kind, no satisfaction, no blocking, no trigger, no cascade, no cycle, no waiver-substitution or no recording ruling, and unknown dependency is printed unknown, never assumed satisfied; the record names cursor, tile, contents, kind and judge at opening",
	"row_selection_detail": "dependency/recording at row selection and detail: dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver or substitution rulings are recorded per row; an unrecorded dependency is unrowed, absent fields are stated in words as no subject, no prerequisite, no kind, no satisfaction, no blocking, no trigger, no cascade, no cycle, no waiver-substitution or no recording ruling, and unknown dependency is printed unknown, never assumed satisfied; the record names selected subject, quantity and state currency, stale or current, at every detail decision",
	"panel_actions_dependents": "dependency/recording at panel actions and dependents: dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver or substitution rulings are recorded per row; an unrecorded dependency is unrowed, absent fields are stated in words as no subject, no prerequisite, no kind, no satisfaction, no blocking, no trigger, no cascade, no cycle, no waiver-substitution or no recording ruling, and unknown dependency is printed unknown, never assumed satisfied; the record names selection satisfaction separately from each action satisfaction and every cascade on removal",
	"panel_stored_divergence": "dependency/recording at panel-versus-stored divergence: dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver or substitution rulings are recorded per row; an unrecorded dependency is unrowed, absent fields are stated in words as no subject, no prerequisite, no kind, no satisfaction, no blocking, no trigger, no cascade, no cycle, no waiver-substitution or no recording ruling, and unknown dependency is printed unknown, never assumed satisfied; the record names diverged values, the stored facts they diverged from, and the refresh that resolved them",
	"panel_persistence_save_load": "dependency/recording at panel persistence across save and load: dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver or substitution rulings are recorded per row; an unrecorded dependency is unrowed, absent fields are stated in words as no subject, no prerequisite, no kind, no satisfaction, no blocking, no trigger, no cascade, no cycle, no waiver-substitution or no recording ruling, and unknown dependency is printed unknown, never assumed satisfied; the record names re-judging on load, every cycle detected and broken, and every reselection substitute",
}
const PERSISTENCE := {
	"panel_opening_tile_contents": "cursor, tile and contents prerequisites, their kinds and the opening judge persist across save, transform and transfer exactly as rowed, or the recomputation point prints; a boundary never opens rows from an unsatisfied cursor or tile prerequisite",
	"row_selection_detail": "selection, quantity and state prerequisites and stale or current satisfaction persist across save, transform and transfer exactly as rowed; a boundary never presents stale detail as current or leaves satisfied detail blocked",
	"panel_actions_dependents": "selection satisfaction, each action prerequisite and cascade on removal persist across save, transform and transfer exactly as rowed; a boundary never lets a satisfied selection satisfy an action or leaves actions pointing at a removed subject",
	"panel_stored_divergence": "stored facts, divergence state and refresh resolution persist across save, transform and transfer exactly as rowed; a boundary never lets display text satisfy a reader or an ungranted actor waive divergence",
	"panel_persistence_save_load": "cursor, selection and tile re-judging, cycle detection and reselection substitutes persist across save, transform and transfer exactly as rowed; a boundary never restores satisfaction unjudged or deadlocks selection and detail silently",
}
const UNKNOWN := {
	"panel_opening_tile_contents": "unknown or unmapped dependency at panel opening and tile contents is printed unknown in words and is never assumed satisfied, waived or substituted; no prerequisite, trigger or record is invented for it",
	"row_selection_detail": "unknown or unmapped dependency at row selection and detail is printed unknown in words and is never assumed satisfied, waived or substituted; no prerequisite, trigger or record is invented for it",
	"panel_actions_dependents": "unknown or unmapped dependency at panel actions and dependents is printed unknown in words and is never assumed satisfied, waived or substituted; no prerequisite, trigger or record is invented for it",
	"panel_stored_divergence": "unknown or unmapped dependency at panel-versus-stored divergence is printed unknown in words and is never assumed satisfied, waived or substituted; no prerequisite, trigger or record is invented for it",
	"panel_persistence_save_load": "unknown or unmapped dependency at panel persistence across save and load is printed unknown in words and is never assumed satisfied, waived or substituted; no prerequisite, trigger or record is invented for it",
}
const AUDIT := {
	"panel_opening_tile_contents": "audit record: dependency at panel opening and tile contents is decided at the opening, selection, action, refresh, save or load it governs, before the dependent proceeds; the record that survives is surface, panel, cursor, tile, row, selection, quantity, state value, subject, stored record, dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle, waiver-substitution and recording",
	"row_selection_detail": "audit record: dependency at row selection and detail is decided at the opening, selection, action, refresh, save or load it governs, before the dependent proceeds; the record that survives is surface, panel, cursor, tile, row, selection, quantity, state value, subject, stored record, dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle, waiver-substitution and recording",
	"panel_actions_dependents": "audit record: dependency at panel actions and dependents is decided at the opening, selection, action, refresh, save or load it governs, before the dependent proceeds; the record that survives is surface, panel, cursor, tile, row, selection, quantity, state value, subject, stored record, dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle, waiver-substitution and recording",
	"panel_stored_divergence": "audit record: dependency at panel-versus-stored divergence is decided at the opening, selection, action, refresh, save or load it governs, before the dependent proceeds; the record that survives is surface, panel, cursor, tile, row, selection, quantity, state value, subject, stored record, dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle, waiver-substitution and recording",
	"panel_persistence_save_load": "audit record: dependency at panel persistence across save and load is decided at the opening, selection, action, refresh, save or load it governs, before the dependent proceeds; the record that survives is surface, panel, cursor, tile, row, selection, quantity, state value, subject, stored record, dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle, waiver-substitution and recording",
}

const HAZARDS := [
	{"hazard": "panel detail or an action proceeding from a selection whose tile or contents prerequisite was never satisfied", "ruling": "repaired interim project-chosen non-classic: cursor tile and known contents are hard prerequisites judged from stored state before rows, detail or actions proceed, and proceeding on an unsatisfied hard prerequisite is unrowed; VERIFY-60-01-F21-15-38-dependency"},
	{"hazard": "detail blocked on contents that arrive under the cursor but never unblocks", "ruling": "repaired interim project-chosen non-classic: every block names its unblocking trigger, contents arriving under the cursor trigger re-judging, and a now-satisfied dependent that stays blocked is unrowed; VERIFY-60-01-F21-15-38-dependency"},
	{"hazard": "removal of the selected subject leaving panel actions pointing at nothing with no cascade", "ruling": "repaired interim project-chosen non-classic: prerequisite loss cascades to exactly its rowed dependents, detail states the subject gone and actions on it are cancelled and stated, and pointing at nothing with no cascade is unrowed; VERIFY-60-01-F21-15-38-dependency"},
	{"hazard": "selection and detail each depending on the other", "ruling": "repaired interim project-chosen non-classic: the selection-detail cycle is detected and stated cyclic, never deadlocking silently or presented as merely waiting, and is broken by rooting selection in the stored subject; VERIFY-60-01-F21-15-38-dependency"},
	{"hazard": "a divergence waiver by an actor the row does not grant", "ruling": "repaired interim project-chosen non-classic: stored-state agreement is hard and granted to no waiver actor by default, refresh from stored state is the named alternative, and waiver or substitution by an ungranted actor is unrowed; VERIFY-60-01-F21-15-38-dependency"},
]
# One dependency case. Context fields:
# unknown_dependency,
# proceed_unsatisfied_hard,
# blocked_never_unblocks,
# unblock_without_trigger,
# cascade_absent, cascade_beyond_rowed,
# cycle_undetected, ungranted_waiver,
# no_dependency, broken, cyclic,
# substituted, waived, blocked,
# partially_satisfied, unsatisfied.
# The 9 variants stay distinct.
static func dependency(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"judge":
			"stored state at decision time, named per surface",
		"blocked_satisfied": false,
		"partial_satisfied": false,
		"waived_originally_satisfied": false,
		"substituted_originally_satisfied": false,
		"cyclic_merely_waiting": false,
		"unknown_assumed_satisfied": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_dependency", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped dependency printed unknown in words, never assumed satisfied, waived or substituted; no prerequisite, trigger or record is invented"
		return base
	if bool(ctx.get("proceed_unsatisfied_hard", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "panel detail or an action proceeding from a selection whose tile or contents prerequisite was never satisfied is unrowed; hard prerequisites are judged from stored state before the dependent proceeds"
		return base
	if bool(ctx.get("blocked_never_unblocks", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "detail blocked on contents that arrive under the cursor but never unblocking is unrowed; the named trigger fires, re-judging satisfies, and the dependent unblocks"
		return base
	if bool(ctx.get("unblock_without_trigger", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "unblocking without the named trigger is unrowed; waiting never silently expires into satisfaction"
		return base
	if bool(ctx.get("cascade_absent", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "removal of the selected subject leaving panel actions pointing at nothing with no cascade is unrowed; loss cascades to exactly its rowed dependents, each stated"
		return base
	if bool(ctx.get("cascade_beyond_rowed", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "cascade beyond rowed dependents is unrowed; only dependents rowed against the lost prerequisite cascade, each stated in words"
		return base
	if bool(ctx.get("cycle_undetected", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "selection and detail each depending on the other, undetected and deadlocking silently, is unrowed; cycles are detected, stated cyclic and broken at a stated point"
		return base
	if bool(ctx.get("ungranted_waiver", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "waiver or substitution by an actor the row does not grant, including a divergence waiver, is unrowed; hard prerequisites are never waived"
		return base
	if bool(ctx.get("no_dependency", false)):
		base["verdict"] = "no_dependency"
		base["reason"] = "no dependency is rowed for this dependent, stated in words; no-dependency is distinct from unsatisfied and no prerequisite, trigger or waiver is invented"
		base["prerequisite"] = "no prerequisite"
		base["trigger"] = "no trigger"
		base["waiver"] = "no waiver-substitution"
		return base
	if bool(ctx.get("broken", false)):
		base["verdict"] = "broken"
		base["reason"] = "the prerequisite was destroyed or revoked and the dependency is broken, stated broken with its cascade; broken is distinct from cyclic and from blocked waiting"
		return base
	if bool(ctx.get("cyclic", false)):
		base["verdict"] = "cyclic"
		base["reason"] = "dependents each wait on the other, detected and stated cyclic and broken by rooting one side in stored state; cyclic is distinct from broken and never presented as merely waiting"
		return base
	if bool(ctx.get("substituted", false)):
		base["verdict"] = "substituted"
		base["reason"] = "a named substitute or alternative prerequisite satisfies in place of the original, stated substituted with the substitute named; substituted is distinct from satisfied and waived"
		return base
	if bool(ctx.get("waived", false)):
		base["verdict"] = "waived"
		base["reason"] = "a soft prerequisite explicitly waived by the granted actor, the player, and recorded; waived is distinct from satisfied and substituted and never presented as originally satisfied"
		return base
	if bool(ctx.get("blocked", false)):
		base["verdict"] = "blocked"
		base["reason"] = "an unsatisfied hard prerequisite blocks the dependent, stating what is waited for and the unblocking trigger; blocked is distinct from partially-satisfied and broken"
		return base
	if bool(ctx.get("partially_satisfied", false)):
		base["verdict"] = "partially_satisfied"
		base["reason"] = "only the satisfied part proceeds, as with a stale selection or partly known contents, with the unsatisfied part stated; partially-satisfied is distinct from blocked and satisfied"
		return base
	if bool(ctx.get("unsatisfied", false)):
		base["verdict"] = "unsatisfied"
		base["reason"] = "the prerequisite is not met from stored state and the dependent does not proceed on it; unsatisfied is distinct from no-dependency and from blocked waiting on a named trigger"
		return base
	base["verdict"] = "satisfied"
	base["reason"] = "the prerequisite is met from stored state at decision time, judged by the named judge; satisfied is distinct from waived, substituted and partially-satisfied"
	return base
# Dependency change events, each distinct.
static func dependency_event(event: String) \
		-> Dictionary:
	var rows := {
		"satisfying": ["satisfied", "a prerequisite becomes met from stored state and is judged satisfied by the named judge, including satisfaction after blocking; display text alone satisfying is unrowed"],
		"withdrawing": ["withdrawn", "a satisfied prerequisite is withdrawn or revoked, including withdrawal after satisfaction, and the dependent returns to unsatisfied or blocked in words with its cascade"],
		"substituting": ["substituted", "a named substitute or alternative prerequisite takes the original place and is recorded as substituted, never as originally satisfied"],
		"blocking": ["blocked", "an unsatisfied hard prerequisite blocks its dependent, stating what is waited for and the unblocking trigger"],
		"unblocking": ["unblocked", "the named trigger fires, re-judging from stored state satisfies, and the dependent unblocks; unblocking without the trigger or staying blocked after it are unrowed"],
		"cascading": ["cascaded", "prerequisite loss, revocation or destruction cascades to exactly its rowed dependents, each stated; absent or over-wide cascade is unrowed"],
		"cycle_forming": ["cycle_formed", "dependents come to wait on each other, as selection and detail do; the cycle is detected and stated cyclic, never deadlocking silently"],
		"cycle_breaking": ["cycle_broken", "a stated cycle is broken at a stated point by rooting one side in stored state, and both sides are re-judged"],
		"waiving": ["waived", "the granted actor, the player, explicitly waives a soft prerequisite and the waiver is recorded; waiving a hard prerequisite or waiver by an ungranted actor is unrowed"],
		"recording": ["recorded", "dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle and waiver-substitution rulings are written to the audit record; an unrecorded dependency is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel opening, selection, action, refresh, save, load or named judge per event",
		"reporter": "the dependency check that decided the event, named in the record",
		"observers": "player, panel and any dependent reader of the affected tile, row, detail or action",
		"label_kind":
			"interim project-chosen non-classic"}
# Dependency across a boundary, preserved exactly.
static func dependency_boundary(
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
		"proceed_unsatisfied_hard_by_boundary": false,
		"blocked_never_unblocks_by_boundary": false,
		"cascade_absent_by_boundary": false,
		"cycle_deadlock_by_boundary": false,
		"ungranted_waiver_by_boundary": false,
		"waived_presented_satisfied_by_boundary": false,
		"unknown_assumed_satisfied_by_boundary": false}

# Full 70.55 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "start") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed dependency form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed dependency forms of this surface into another form" % [form, surface],
		"dependent_subject": DEPENDENT[surface],
		"prerequisite_requirement": PREREQUISITE[surface],
		"dependency_kind": KIND[surface],
		"satisfaction_state": SATISFACTION[surface],
		"blocking_waiting": BLOCKING[surface],
		"unblocking_trigger": TRIGGER[surface],
		"cascade_prerequisite_loss": CASCADE[surface],
		"dependency_cycle": CYCLE[surface],
		"waiver_substitution": WAIVER[surface],
		"dependency_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "panel, cursor, tile, row, selection, quantity, state value, subject, stored record and player identities, dependent, prerequisite, kind, satisfaction, blocking, trigger, cascade, cycle, waiver-substitution and recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under dependency form %s at transition %s exactly as rowed: panel, cursor tile and selection, row quantity and state, action dependent, and satisfied/unsatisfied/partially-satisfied/blocked/waived/substituted/cyclic/broken/no-dependency state in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first; interim never presented as classic, blocked or partially-satisfied never as satisfied, waived or substituted never as originally satisfied, cyclic or broken never as merely waiting, unknown dependency never as assumed satisfied" % [surface, form, transition],
		"verify":
			"VERIFY-60-01-F21-15-38-dependency",
		"interim_label": "interim project-chosen non-classic; Prompt 70.55 not yet landed"}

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
				for k in ["dependent_subject",
						"prerequisite_requirement",
						"dependency_kind",
						"satisfaction_state",
						"blocking_waiting",
						"unblocking_trigger",
						"cascade_prerequisite_loss",
						"dependency_cycle",
						"waiver_substitution",
						"dependency_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"feedback_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 150 or impossible != 0:
		e.append("census 150/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "dependent_subject")[
			"verdict"] != "unrowed" \
			or resolve("panel_opening_tile_contents",
			"bogus")["verdict"] != "unrowed" \
			or resolve("panel_opening_tile_contents",
			"dependent_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 9 variants, each reachable and
	# distinct, plus unknown never assumed
	# satisfied and no-dependency carrying
	# no prerequisite, trigger or waiver.
	var cases := {
		"satisfied": {},
		"unsatisfied": {"unsatisfied": true},
		"partially_satisfied": {"partially_satisfied": true},
		"blocked": {"blocked": true},
		"waived": {"waived": true},
		"substituted": {"substituted": true},
		"cyclic": {"cyclic": true},
		"broken": {"broken": true},
		"no_dependency": {"no_dependency": true},
	}
	for v in cases:
		if dependency(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := dependency(
		{"unknown_dependency": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_satisfied"]:
		e.append("unknown assumed satisfied")
	var nd := dependency(
		{"no_dependency": true})
	if nd["prerequisite"] != "no prerequisite" \
			or nd["trigger"] != "no trigger" \
			or nd["waiver"] != "no waiver-substitution":
		e.append("no-dependency invented fields")
	if dependency({"blocked": true})[
			"blocked_satisfied"] \
			or dependency({"partially_satisfied": true})["partial_satisfied"] \
			or dependency({"waived": true})[
			"waived_originally_satisfied"] \
			or dependency({"cyclic": true})[
			"cyclic_merely_waiting"]:
		e.append("blocked/partial/waived/cyclic distinct")
	# Hazards as negative controls: proceeding
	# on an unsatisfied hard prerequisite,
	# blocked never unblocking, unblocking
	# without trigger, absent or over-wide
	# cascade, undetected cycle and
	# ungranted waiver are all unrowed.
	for flag in ["proceed_unsatisfied_hard",
			"blocked_never_unblocks",
			"unblock_without_trigger",
			"cascade_absent",
			"cascade_beyond_rowed",
			"cycle_undetected",
			"ungranted_waiver"]:
		if dependency({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"satisfying": "satisfied",
		"withdrawing": "withdrawn",
		"substituting": "substituted",
		"blocking": "blocked",
		"unblocking": "unblocked",
		"cascading": "cascaded",
		"cycle_forming": "cycle_formed",
		"cycle_breaking": "cycle_broken",
		"waiving": "waived",
		"recording": "recorded"}
	for ev in expect:
		if dependency_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if dependency_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := dependency_boundary(v, b)
			if rb["variant"] != v \
					or rb["proceed_unsatisfied_hard_by_boundary"] \
					or rb["blocked_never_unblocks_by_boundary"] \
					or rb["cascade_absent_by_boundary"] \
					or rb["cycle_deadlock_by_boundary"] \
					or rb["ungranted_waiver_by_boundary"] \
					or rb["waived_presented_satisfied_by_boundary"] \
					or rb["unknown_assumed_satisfied_by_boundary"]:
				e.append("boundary " + v + b)
	if dependency_boundary("satisfied",
			"sideways")["verdict"] != "unrowed" \
			or dependency_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 5:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
