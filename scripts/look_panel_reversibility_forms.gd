class_name LookPanelReversibilityForms
extends RefCounted
## Prompt 15.35 sole owner: look-panel
## reversibility forms. Host Prompt 15.34
## cited, none restated. Reversibility
## template Prompt 70.52 cited (reversible
## subject/action citing identity/ownership,
## reversal mode undo/rollback/restore/
## compensate/repair/recreate/redo citing
## failure/causality, point of no return
## citing round 45 boundary/lifecycle,
## reversal window/deadline citing time and
## round 45, who/what may reverse citing
## round 52 authority and round 53
## obligation, exact-vs-approximate state
## restoration citing persistence,
## determinism and provenance, side effects
## retained vs undone citing causality,
## round 55 cost and round 54 risk, partial
## reversal citing round 56 capacity and
## failure, reversal-of-reversal citing
## causality/time, reversal recording citing
## provenance/persistence, all cited, never
## restated; registers 140.37/444.34 by
## label only). Built before 70.52 lands,
## rows are interim and report PARTIAL
## naming 70.52.
## PARTIAL naming
## VERIFY-57-01-F21-15-35-reversibility: no
## staged genuine 0.47.05 observation pins
## selection or paging undo, panel-close
## discard, filter or sort restore, or
## retained revealed information, and no
## remembered classic reversibility
## behaviour and no invented classic undo
## behaviour is baked in.
## Interim rows are project-chosen,
## non-classic: selection and page undo to
## the prior tile, unit and page exactly
## while the panel stays open and the
## subject is unchanged, and a moved, dead
## or gone subject makes the restore
## approximate or compensated, printed as
## approximate with the substitute named,
## never silently substituted and never
## presented as exact; panel close or mode
## change discards live inspection state
## and history as the point of no return,
## the reversal window is the open panel
## session with no invented classic
## deadline, and discarded history never
## restores afterwards; revealed
## information and inspection records are
## retained side effects and stay revealed
## after any undo, never treated as
## un-revealed; stale inspected values
## restore marked stale with refresh
## offered, never presented as current;
## filter and sort reverse setting by
## setting, restoring a filter recomputes
## its result set against current contents
## and states that it recomputed, and
## re-applying a reversed filter or sort is
## redo; partial restoration names every
## setting, field or history entry it could
## not recover; the player alone may
## reverse, refresh never auto-undoes;
## reversible, irreversible,
## partially-reversible, compensated,
## restored, redo, expired-window and
## no-reversal stay distinct, compensated
## distinct from exactly restored, and
## no-reversal carries no mode, window or
## reverser; unknown reversibility is
## printed unknown, never a general undo;
## subject, mode, point of no return,
## window, reverser, exactness, retained
## effects, partial outcome, redo outcome
## and recording persist exactly across
## save, load, retire, transform, transfer
## and mode transfer, or the recomputation
## point prints, and no boundary
## un-reveals, substitutes silently, makes
## stale current or restores discarded
## history. Owner not yet wired into the
## live look panel.
const SURFACES := ["selection_paging",
	"tile_unit_inspection",
	"filter_sort_settings",
	"inspection_history"]
const FORMS := [
	"reversible_subject_action",
	"reversal_mode", "point_of_no_return",
	"reversal_window_deadline",
	"who_may_reverse",
	"exact_approx_restoration",
	"side_effects_retained_undone",
	"partial_reversal",
	"reversal_of_reversal",
	"reversal_recording"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
const VARIANTS := ["reversible",
	"irreversible", "partially_reversible",
	"compensated", "restored", "redo",
	"expired_window", "no_reversal"]
# Every surface/form crossing names a real
# reversibility question, so all 40 cross-
# ings are rowed and none is impossible;
# no-reversal is a variant, not a crossing,
# and prints with no mode, window or
# reverser invented.
const ROWED := {
	"selection_paging": ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_approx_restoration", "side_effects_retained_undone", "partial_reversal", "reversal_of_reversal", "reversal_recording"],
	"tile_unit_inspection": ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_approx_restoration", "side_effects_retained_undone", "partial_reversal", "reversal_of_reversal", "reversal_recording"],
	"filter_sort_settings": ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_approx_restoration", "side_effects_retained_undone", "partial_reversal", "reversal_of_reversal", "reversal_recording"],
	"inspection_history": ["reversible_subject_action", "reversal_mode", "point_of_no_return", "reversal_window_deadline", "who_may_reverse", "exact_approx_restoration", "side_effects_retained_undone", "partial_reversal", "reversal_of_reversal", "reversal_recording"],
}
const SUBJECT := {
	"selection_paging": "reversible subject/action at look-panel selection and paging: the subject is the named panel state change, selection, page, inspected tile or unit, filter, sort or history entry, with its prior state recorded before the change, identity and ownership cited; a change with no recorded prior state is no-reversal, stated in words, and no subject is invented for it; the subject names prior tile, unit and page exactly",
	"tile_unit_inspection": "reversible subject/action at tile/unit inspection state: the subject is the named panel state change, selection, page, inspected tile or unit, filter, sort or history entry, with its prior state recorded before the change, identity and ownership cited; a change with no recorded prior state is no-reversal, stated in words, and no subject is invented for it; the subject names the inspected tile or unit and the fields opened",
	"filter_sort_settings": "reversible subject/action at panel filter and sort settings: the subject is the named panel state change, selection, page, inspected tile or unit, filter, sort or history entry, with its prior state recorded before the change, identity and ownership cited; a change with no recorded prior state is no-reversal, stated in words, and no subject is invented for it; the subject names each filter and sort setting and its prior value separately",
	"inspection_history": "reversible subject/action at inspection history: the subject is the named panel state change, selection, page, inspected tile or unit, filter, sort or history entry, with its prior state recorded before the change, identity and ownership cited; a change with no recorded prior state is no-reversal, stated in words, and no subject is invented for it; the subject names each history entry and its recorded panel state",
}
const MODE := {
	"selection_paging": "reversal mode at look-panel selection and paging: the mode is named per change from undo, rollback, restore, compensate, repair, recreate or redo, failure and causality cited; selection, page, filter and sort changes undo, a discarded panel state is never recreated as if retained, and compensated is distinct from exactly restored; selection and page undo together as one recorded step",
	"tile_unit_inspection": "reversal mode at tile/unit inspection state: the mode is named per change from undo, rollback, restore, compensate, repair, recreate or redo, failure and causality cited; selection, page, filter and sort changes undo, a discarded panel state is never recreated as if retained, and compensated is distinct from exactly restored; inspection state restores to the prior inspected subject, never recreates a gone unit",
	"filter_sort_settings": "reversal mode at panel filter and sort settings: the mode is named per change from undo, rollback, restore, compensate, repair, recreate or redo, failure and causality cited; selection, page, filter and sort changes undo, a discarded panel state is never recreated as if retained, and compensated is distinct from exactly restored; each setting undoes independently and re-applying a reversed setting is redo",
	"inspection_history": "reversal mode at inspection history: the mode is named per change from undo, rollback, restore, compensate, repair, recreate or redo, failure and causality cited; selection, page, filter and sort changes undo, a discarded panel state is never recreated as if retained, and compensated is distinct from exactly restored; history walks back by restore within the open panel and is never recreated after discard",
}
const PONR := {
	"selection_paging": "point of no return at look-panel selection and paging: panel close or mode change discards the live inspection state and history and is the point of no return, round 45 boundary and lifecycle cited; after it a restore is refused in words, never silently rebuilt, and the discard itself is recorded; closing the panel discards the selection and page history",
	"tile_unit_inspection": "point of no return at tile/unit inspection state: panel close or mode change discards the live inspection state and history and is the point of no return, round 45 boundary and lifecycle cited; after it a restore is refused in words, never silently rebuilt, and the discard itself is recorded; closing inspection discards the live inspected state",
	"filter_sort_settings": "point of no return at panel filter and sort settings: panel close or mode change discards the live inspection state and history and is the point of no return, round 45 boundary and lifecycle cited; after it a restore is refused in words, never silently rebuilt, and the discard itself is recorded; panel close discards live filter and sort state with the panel",
	"inspection_history": "point of no return at inspection history: panel close or mode change discards the live inspection state and history and is the point of no return, round 45 boundary and lifecycle cited; after it a restore is refused in words, never silently rebuilt, and the discard itself is recorded; panel close or mode change discards history as the point of no return and discarded history never restores afterwards",
}
const WINDOW := {
	"selection_paging": "reversal window/deadline at look-panel selection and paging: the window is while the panel stays open in the same inspection session, time and round 45 cited, with no invented classic deadline or tick count; once the panel closes the window is expired, and expired-window is distinct from reversible; paging back within the open panel stays inside the window",
	"tile_unit_inspection": "reversal window/deadline at tile/unit inspection state: the window is while the panel stays open in the same inspection session, time and round 45 cited, with no invented classic deadline or tick count; once the panel closes the window is expired, and expired-window is distinct from reversible; re-inspection within the open panel stays inside the window",
	"filter_sort_settings": "reversal window/deadline at panel filter and sort settings: the window is while the panel stays open in the same inspection session, time and round 45 cited, with no invented classic deadline or tick count; once the panel closes the window is expired, and expired-window is distinct from reversible; settings reverse while the panel stays open, with no invented classic deadline",
	"inspection_history": "reversal window/deadline at inspection history: the window is while the panel stays open in the same inspection session, time and round 45 cited, with no invented classic deadline or tick count; once the panel closes the window is expired, and expired-window is distinct from reversible; history is walkable only while the panel stays open in the same session",
}
const REVERSER := {
	"selection_paging": "who/what may reverse at look-panel selection and paging: the player alone may reverse a panel change, rounds 52 authority and 53 obligation cited; panel refresh, paging under change and the system never auto-undo the player's selection, filter or sort, and no other reverser is invented; refresh under change never moves the player's selection back by itself",
	"tile_unit_inspection": "who/what may reverse at tile/unit inspection state: the player alone may reverse a panel change, rounds 52 authority and 53 obligation cited; panel refresh, paging under change and the system never auto-undo the player's selection, filter or sort, and no other reverser is invented; the system never reopens a prior inspection unasked",
	"filter_sort_settings": "who/what may reverse at panel filter and sort settings: the player alone may reverse a panel change, rounds 52 authority and 53 obligation cited; panel refresh, paging under change and the system never auto-undo the player's selection, filter or sort, and no other reverser is invented; refresh never reverses the player's filter or sort by itself",
	"inspection_history": "who/what may reverse at inspection history: the player alone may reverse a panel change, rounds 52 authority and 53 obligation cited; panel refresh, paging under change and the system never auto-undo the player's selection, filter or sort, and no other reverser is invented; only the player walks history back, refresh never rewinds it",
}
const EXACTNESS := {
	"selection_paging": "exact-vs-approximate state restoration at look-panel selection and paging: restoration is exact only where tile, unit, page, filter, sort and history entry all return as recorded, persistence, determinism and provenance cited; a moved, dead or gone subject makes the restore approximate or compensated and it prints as approximate, never as exact, and a substitute is never silent; selection and page return to the prior tile, unit and page exactly while that subject is unchanged, and a moved or dead subject prints the substitute as approximate, tile-only where the unit is gone",
	"tile_unit_inspection": "exact-vs-approximate state restoration at tile/unit inspection state: restoration is exact only where tile, unit, page, filter, sort and history entry all return as recorded, persistence, determinism and provenance cited; a moved, dead or gone subject makes the restore approximate or compensated and it prints as approximate, never as exact, and a substitute is never silent; a restore reopens the inspected fields as seen, stale inspected values restore marked stale with refresh offered and are never presented as current, and refreshed values state that they refreshed",
	"filter_sort_settings": "exact-vs-approximate state restoration at panel filter and sort settings: restoration is exact only where tile, unit, page, filter, sort and history entry all return as recorded, persistence, determinism and provenance cited; a moved, dead or gone subject makes the restore approximate or compensated and it prints as approximate, never as exact, and a substitute is never silent; restoring a filter recomputes its result set against current contents and states that it recomputed, never presenting the old frozen result set as current",
	"inspection_history": "exact-vs-approximate state restoration at inspection history: restoration is exact only where tile, unit, page, filter, sort and history entry all return as recorded, persistence, determinism and provenance cited; a moved, dead or gone subject makes the restore approximate or compensated and it prints as approximate, never as exact, and a substitute is never silent; a history restore is exact only where every entry state returns as recorded, and entries that cannot be recovered are named",
}
const RETAINED := {
	"selection_paging": "side effects retained vs undone at look-panel selection and paging: revealed information stays revealed after any undo and inspection records are retained, causality, round 55 cost and round 54 risk cited where touched; undoing a selection, filter or page never un-reveals what inspection showed, and retained effects are named per row; tiles and contents revealed while paging stay revealed after selection undo",
	"tile_unit_inspection": "side effects retained vs undone at tile/unit inspection state: revealed information stays revealed after any undo and inspection records are retained, causality, round 55 cost and round 54 risk cited where touched; undoing a selection, filter or page never un-reveals what inspection showed, and retained effects are named per row; what inspection revealed stays revealed after any undo, and the inspection record is retained",
	"filter_sort_settings": "side effects retained vs undone at panel filter and sort settings: revealed information stays revealed after any undo and inspection records are retained, causality, round 55 cost and round 54 risk cited where touched; undoing a selection, filter or page never un-reveals what inspection showed, and retained effects are named per row; contents revealed under a filter stay revealed after the filter is reversed",
	"inspection_history": "side effects retained vs undone at inspection history: revealed information stays revealed after any undo and inspection records are retained, causality, round 55 cost and round 54 risk cited where touched; undoing a selection, filter or page never un-reveals what inspection showed, and retained effects are named per row; revealed information and inspection records from walked-back entries stay retained",
}
const PARTIAL := {
	"selection_paging": "partial reversal at look-panel selection and paging: state may restore setting by setting where the row grants it, round 56 capacity and failure cited; a partial restore names every setting, entry or field it could not recover, and partially-reversible is distinct from restored and from irreversible; selection and page restore together, and where the unit is gone the tile-only restore is partial and names the missing unit",
	"tile_unit_inspection": "partial reversal at tile/unit inspection state: state may restore setting by setting where the row grants it, round 56 capacity and failure cited; a partial restore names every setting, entry or field it could not recover, and partially-reversible is distinct from restored and from irreversible; fields that cannot reopen name themselves instead of vanishing from the restored inspection",
	"filter_sort_settings": "partial reversal at panel filter and sort settings: state may restore setting by setting where the row grants it, round 56 capacity and failure cited; a partial restore names every setting, entry or field it could not recover, and partially-reversible is distinct from restored and from irreversible; filter and sort reverse setting by setting, and a partial restore names the settings it did not restore",
	"inspection_history": "partial reversal at inspection history: state may restore setting by setting where the row grants it, round 56 capacity and failure cited; a partial restore names every setting, entry or field it could not recover, and partially-reversible is distinct from restored and from irreversible; partial history restoration names the entries it could not recover instead of presenting a shortened history as whole",
}
const REDO := {
	"selection_paging": "reversal-of-reversal at look-panel selection and paging: reversing a reversal is redo where the subject is unchanged, causality and time cited, and re-applying a reversed filter or sort is redo, not a fresh change; double reversal after the subject moved or died is approximate and prints as approximate, and redo is distinct from restored; undoing a selection undo redoes the later selection where the subject is unchanged",
	"tile_unit_inspection": "reversal-of-reversal at tile/unit inspection state: reversing a reversal is redo where the subject is unchanged, causality and time cited, and re-applying a reversed filter or sort is redo, not a fresh change; double reversal after the subject moved or died is approximate and prints as approximate, and redo is distinct from restored; redo reopens the later inspected subject where it is unchanged, approximate where it moved or died",
	"filter_sort_settings": "reversal-of-reversal at panel filter and sort settings: reversing a reversal is redo where the subject is unchanged, causality and time cited, and re-applying a reversed filter or sort is redo, not a fresh change; double reversal after the subject moved or died is approximate and prints as approximate, and redo is distinct from restored; re-applying a reversed filter or sort is redo of that setting, recomputed against current contents",
	"inspection_history": "reversal-of-reversal at inspection history: reversing a reversal is redo where the subject is unchanged, causality and time cited, and re-applying a reversed filter or sort is redo, not a fresh change; double reversal after the subject moved or died is approximate and prints as approximate, and redo is distinct from restored; walking forward again after walking back is redo where subjects are unchanged",
}
const RECORDING := {
	"selection_paging": "reversal recording at look-panel selection and paging: subject, mode, point of no return, window, reverser, exactness, retained effects, partial outcome and redo outcome are recorded per change, provenance and persistence cited; an unrecorded reversal is unrowed, and unknown or unmapped reversibility is printed unknown, never as a general undo; the record names prior and restored tile, unit and page",
	"tile_unit_inspection": "reversal recording at tile/unit inspection state: subject, mode, point of no return, window, reverser, exactness, retained effects, partial outcome and redo outcome are recorded per change, provenance and persistence cited; an unrecorded reversal is unrowed, and unknown or unmapped reversibility is printed unknown, never as a general undo; the record names inspected subject, fields, staleness and retained revelations",
	"filter_sort_settings": "reversal recording at panel filter and sort settings: subject, mode, point of no return, window, reverser, exactness, retained effects, partial outcome and redo outcome are recorded per change, provenance and persistence cited; an unrecorded reversal is unrowed, and unknown or unmapped reversibility is printed unknown, never as a general undo; the record names each setting, prior value, restored value and recomputation",
	"inspection_history": "reversal recording at inspection history: subject, mode, point of no return, window, reverser, exactness, retained effects, partial outcome and redo outcome are recorded per change, provenance and persistence cited; an unrecorded reversal is unrowed, and unknown or unmapped reversibility is printed unknown, never as a general undo; the record names history depth, entries restored and entries unrecoverable",
}
const PERSISTENCE := {
	"selection_paging": "selection, page, prior tile and unit, mode, window and exactness persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the recomputation point prints; a boundary never un-reveals revealed information, silently substitutes a moved or dead subject, or restores discarded history",
	"tile_unit_inspection": "inspected subject, opened fields, staleness marking, retained revelations and inspection record persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never presents stale inspected values as current or un-reveals what inspection showed",
	"filter_sort_settings": "each filter and sort setting, its prior value, partial outcome and recomputation state persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never freezes an old result set as current or reverses a setting unasked",
	"inspection_history": "history entries, depth, discard state and unrecoverable-entry names persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never restores history discarded at panel close or presents a partial history as whole",
}
const UNKNOWN := {
	"selection_paging": "unknown or unmapped reversibility at look-panel selection and paging is printed unknown in words and is never presented as a general undo, as reversible or as restored; no mode, window or reverser is invented for it",
	"tile_unit_inspection": "unknown or unmapped reversibility at tile/unit inspection state is printed unknown in words and is never presented as a general undo, as reversible or as restored; no mode, window or reverser is invented for it",
	"filter_sort_settings": "unknown or unmapped reversibility at panel filter and sort settings is printed unknown in words and is never presented as a general undo, as reversible or as restored; no mode, window or reverser is invented for it",
	"inspection_history": "unknown or unmapped reversibility at inspection history is printed unknown in words and is never presented as a general undo, as reversible or as restored; no mode, window or reverser is invented for it",
}
const AUDIT := {
	"selection_paging": "audit record: reversibility at look-panel selection and paging is decided at the panel change, undo, redo, expiry or discard it governs, before the presentation it governs; the record that survives is surface, panel, tile, unit, selection, page, filter, sort, history entry, subject, mode, point of no return, window, reverser, exactness, retained effects, partial outcome and redo outcome",
	"tile_unit_inspection": "audit record: reversibility at tile/unit inspection state is decided at the panel change, undo, redo, expiry or discard it governs, before the presentation it governs; the record that survives is surface, panel, tile, unit, selection, page, filter, sort, history entry, subject, mode, point of no return, window, reverser, exactness, retained effects, partial outcome and redo outcome",
	"filter_sort_settings": "audit record: reversibility at panel filter and sort settings is decided at the panel change, undo, redo, expiry or discard it governs, before the presentation it governs; the record that survives is surface, panel, tile, unit, selection, page, filter, sort, history entry, subject, mode, point of no return, window, reverser, exactness, retained effects, partial outcome and redo outcome",
	"inspection_history": "audit record: reversibility at inspection history is decided at the panel change, undo, redo, expiry or discard it governs, before the presentation it governs; the record that survives is surface, panel, tile, unit, selection, page, filter, sort, history entry, subject, mode, point of no return, window, reverser, exactness, retained effects, partial outcome and redo outcome",
}
const HAZARDS := [
	{"hazard": "revealed information treated as un-revealed by a panel undo", "ruling": "repaired interim project-chosen non-classic: revealed information and inspection records are retained side effects on every surface, undo reverses panel state only, and un-revealing by undo is unrowed; VERIFY-57-01-F21-15-35-reversibility"},
	{"hazard": "a moved or dead subject silently substituted in a restored selection", "ruling": "repaired interim project-chosen non-classic: a moved, dead or gone subject makes the restore approximate or compensated, the substitute is named and printed as approximate, and silent substitution is unrowed; VERIFY-57-01-F21-15-35-reversibility"},
	{"hazard": "stale inspected values presented as current after restore", "ruling": "repaired interim project-chosen non-classic: stale inspected values restore marked stale with refresh offered, refreshed values state that they refreshed, and stale-as-current is unrowed; VERIFY-57-01-F21-15-35-reversibility"},
	{"hazard": "panel-close discard ignored and history restored anyway", "ruling": "repaired interim project-chosen non-classic: panel close or mode change discards live state and history as the point of no return, restore afterwards is refused in words, and restoring discarded history is unrowed; VERIFY-57-01-F21-15-35-reversibility"},
]
# One reversibility case. Context fields:
# unknown_reversibility, revealed_unrevealed,
# silent_substitute, stale_as_current,
# discarded_history_restored, no_reversal,
# expired_window, irreversible, compensated,
# partially_reversible, redo, restored. The
# 8 variants stay distinct.
static func reversibility(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"window":
			"while the panel stays open in the same inspection session, no invented classic deadline",
		"compensated_exact": false,
		"unknown_general_undo": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_reversibility",
			false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped reversibility printed unknown in words, never presented as a general undo, as reversible or as restored; no mode, window or reverser is invented"
		return base
	if bool(ctx.get("revealed_unrevealed", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "revealed information treated as un-revealed by a panel undo is unrowed; revealed information and inspection records are retained side effects"
		return base
	if bool(ctx.get("silent_substitute", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a moved or dead subject silently substituted in a restored selection is unrowed; the substitute is named and the restore prints as approximate"
		return base
	if bool(ctx.get("stale_as_current", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "stale inspected values presented as current after restore is unrowed; stale values restore marked stale with refresh offered"
		return base
	if bool(ctx.get("discarded_history_restored",
			false)):
		base["verdict"] = "unrowed"
		base["reason"] = "panel-close discard ignored and history restored anyway is unrowed; panel close or mode change is the point of no return and restore afterwards is refused"
		return base
	if bool(ctx.get("no_reversal", false)):
		base["verdict"] = "no_reversal"
		base["reason"] = "no recorded prior state exists for this change, stated in words; no-reversal carries no mode, window or reverser and none is invented"
		base["mode"] = "no mode"
		base["window"] = "no window"
		base["reverser"] = "no reverser"
		return base
	if bool(ctx.get("expired_window", false)):
		base["verdict"] = "expired_window"
		base["reason"] = "the panel closed or the mode changed and the reversal window expired at the point of no return; expired-window is distinct from reversible and restore is refused in words"
		return base
	if bool(ctx.get("irreversible", false)):
		base["verdict"] = "irreversible"
		base["reason"] = "the change cannot be reversed and its retained effects stand, stated in words; irreversible is distinct from expired-window, where a window existed and closed"
		return base
	if bool(ctx.get("compensated", false)):
		base["verdict"] = "compensated"
		base["reason"] = "the subject moved, died or is gone and the restore compensates, tile-only or nearest named substitute, printed as approximate; compensated is distinct from exactly restored"
		return base
	if bool(ctx.get("partially_reversible",
			false)):
		base["verdict"] = "partially_reversible"
		base["reason"] = "state restores setting by setting, field by field or entry by entry, naming every setting, field or history entry it could not recover; partially-reversible is distinct from restored"
		return base
	if bool(ctx.get("redo", false)):
		base["verdict"] = "redo"
		base["reason"] = "a reversal is itself reversed, re-applying a reversed filter, sort or selection where the subject is unchanged, recomputed against current contents where rowed; redo is distinct from restored"
		return base
	if bool(ctx.get("restored", false)):
		base["verdict"] = "restored"
		base["reason"] = "tile, unit, page, filter, sort and history entry returned exactly as recorded while the subject was unchanged; restored is distinct from reversible, where reversal is still available, and from compensated"
		return base
	base["verdict"] = "reversible"
	base["reason"] = "the recorded prior panel state can still be restored exactly by the player while the panel stays open and the subject is unchanged; reversible is distinct from restored, compensated and expired-window"
	return base
# Reversibility change events, each distinct.
static func reversibility_event(event: String) \
		-> Dictionary:
	var rows := {
		"reversing": ["reversed", "the player reverses a recorded panel change by its rowed mode within the open-panel window; reversing never un-reveals revealed information"],
		"refusing": ["refused", "a reversal is refused for a stated reason, expired window, discarded history or gone subject, and recorded; refused is distinct from irreversible"],
		"expiring": ["expired_window", "panel close or mode change expires the window and discards live state and history at the point of no return; expiring is distinct from refusing one reversal"],
		"partially_reversing": ["partially_reversible", "state restores setting by setting, naming what could not be recovered; a partial restore presented as whole is unrowed"],
		"compensating": ["compensated", "a moved, dead or gone subject is compensated by a named approximate substitute; compensating is distinct from exactly restoring"],
		"restoring": ["restored", "the recorded prior state returns exactly, stale values marked stale and retained revelations named; restoring discarded history is unrowed"],
		"redoing": ["redo", "a reversal is reversed, re-applying a reversed filter, sort or selection, recomputed where rowed; redoing after the subject changed prints approximate"],
		"recording": ["recorded", "subject, mode, point of no return, window, reverser, exactness, retained effects, partial and redo outcomes are written to the audit record; an unrecorded reversal is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel close, mode change or named subject per event",
		"reporter": "the reversibility check that decided the event, named in the record",
		"observers": "player, panel and any open inspection of the affected tile or unit",
		"label_kind":
			"interim project-chosen non-classic"}
# Reversibility across a boundary, preserved exactly.
static func reversibility_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(
			boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"revealed_unrevealed_by_boundary": false,
		"substitute_silent_by_boundary": false,
		"stale_made_current_by_boundary": false,
		"discarded_history_restored_by_boundary":
			false,
		"unknown_made_general_undo": false}
# Full 70.52 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed reversibility form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed reversibility forms of this surface into another form" % [form, surface],
		"reversible_subject_action":
			SUBJECT[surface],
		"reversal_mode": MODE[surface],
		"point_of_no_return": PONR[surface],
		"reversal_window_deadline":
			WINDOW[surface],
		"who_may_reverse": REVERSER[surface],
		"exact_approx_restoration":
			EXACTNESS[surface],
		"side_effects_retained_undone":
			RETAINED[surface],
		"partial_reversal": PARTIAL[surface],
		"reversal_of_reversal": REDO[surface],
		"reversal_recording":
			RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "panel, tile, unit, selection, page, filter, sort, history entry and player identities, subject, mode, point of no return, window, reverser, exactness, retained effects, partial reversal, redo and recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under reversibility form %s across boundary %s exactly as rowed: selection, page, filter, sort, history depth, mode, exactness and retained revelations, and reversible/irreversible/partially-reversible/compensated/restored/redo/expired-window/no-reversal state in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background, keyboard-first; interim never presented as classic, compensated never as exactly restored, expired-window never as reversible, partially-reversible never as restored, no-reversal never carrying a mode, window or reverser, unknown reversibility never as a general undo" % [surface, form, boundary],
		"verify":
			"VERIFY-57-01-F21-15-35-reversibility",
		"interim_label": "interim project-chosen non-classic; Prompt 70.52 not yet landed"}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["reason",
						"reversible_subject_action",
						"reversal_mode",
						"point_of_no_return",
						"reversal_window_deadline",
						"who_may_reverse",
						"exact_approx_restoration",
						"side_effects_retained_undone",
						"partial_reversal",
						"reversal_of_reversal",
						"reversal_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record", "boundary",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 120 or impossible != 0:
		e.append("census 120/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "reversal_mode")[
			"verdict"] != "unrowed" \
			or resolve("selection_paging",
			"bogus")["verdict"] != "unrowed" \
			or resolve("selection_paging",
			"reversal_mode",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 8 variants, each reachable and
	# distinct, plus unknown never a general
	# undo and no-reversal carrying no mode,
	# window or reverser.
	var cases := {
		"reversible": {},
		"irreversible": {"irreversible": true},
		"partially_reversible":
			{"partially_reversible": true},
		"compensated": {"compensated": true},
		"restored": {"restored": true},
		"redo": {"redo": true},
		"expired_window": {"expired_window": true},
		"no_reversal": {"no_reversal": true},
	}
	for v in cases:
		if reversibility(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := reversibility(
		{"unknown_reversibility": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_general_undo"]:
		e.append("unknown general undo")
	var nr := reversibility({"no_reversal": true})
	if nr["mode"] != "no mode" \
			or nr["window"] != "no window" \
			or nr["reverser"] != "no reverser":
		e.append("no-reversal invented fields")
	if reversibility({"compensated": true})[
			"compensated_exact"]:
		e.append("compensated exact")
	# Hazards as negative controls: revealed
	# un-revealed, silent substitute, stale as
	# current and discarded history restored
	# are all unrowed.
	if reversibility({"revealed_unrevealed": true})[
			"verdict"] != "unrowed" \
			or reversibility(
			{"silent_substitute": true})[
			"verdict"] != "unrowed" \
			or reversibility(
			{"stale_as_current": true})[
			"verdict"] != "unrowed" \
			or reversibility(
			{"discarded_history_restored": true})[
			"verdict"] != "unrowed":
		e.append("hazard controls")
	# Change events distinct, parties named.
	var expect := {"reversing": "reversed",
		"refusing": "refused",
		"expiring": "expired_window",
		"partially_reversing":
			"partially_reversible",
		"compensating": "compensated",
		"restoring": "restored",
		"redoing": "redo",
		"recording": "recorded"}
	for ev in expect:
		if reversibility_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if reversibility_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "retire",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := reversibility_boundary(v, b)
			if rb["variant"] != v \
					or rb["revealed_unrevealed_by_boundary"] \
					or rb["substitute_silent_by_boundary"] \
					or rb["stale_made_current_by_boundary"] \
					or rb["discarded_history_restored_by_boundary"] \
					or rb["unknown_made_general_undo"]:
				e.append("boundary " + v + b)
	if reversibility_boundary("restored",
			"sideways")["verdict"] != "unrowed" \
			or reversibility_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
