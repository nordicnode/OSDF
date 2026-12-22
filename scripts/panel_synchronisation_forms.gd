class_name PanelSynchronisationForms
extends RefCounted

## Prompt 16.48 sole owner: panel
## synchronisation forms -- barrier and
## rendezvous, readiness, wait, release, skew
## and late/missing handling table for menu
## panel entry and exit, list selection and
## scrolling, designation panel modes, building
## placement panels, status and stocks panels
## and panel refresh on state change, the
## synchronisation and coordination layer only.
## Distinct file and class
## PanelSynchronisationForms from Prompt 16.47
## PanelRedundancyForms
## (panel_redundancy_forms.gd) and every
## earlier panel owner 16 to 16.46 named in
## those files and their predecessors, whose
## owners stay untouched and are re-validated
## preserved in the gate; no earlier panel
## synchronisation-form owner existed.
##
## Cited never restated: host Prompt 16.47
## exactly as the spec states for 16.48, the
## single synchronisation record template 70.63
## (coordinating subjects, synchronisation kind
## (barrier/rendezvous/simultaneous-
## start/simultaneous-finish/phase-lock/none),
## rendezvous/phase point, readiness condition,
## wait/hold rule, release trigger,
## skew/tolerance window, late/early/missing
## participant handling, synchronisation
## recording, unknown and no-synchronisation,
## VERIFY status per row), subordinate
## registers 140.48 and 444.45 by label only,
## neighbours by label only (redundancy 67 and
## dependency 60 for participants and
## readiness; interruption 64 and feedback 65
## for wait and release; granularity 63 and
## measurement 36 for skew and tolerance;
## failure 47 and absence 43 for late/missing
## handling; provenance 48 for recording), and
## fixture contract 6.14. This insert mints no
## rival synchronisation vocabulary and prints
## only its own rows instantiating the 70.63
## template; built before 70.63 lands, its rows
## print labelled interim and the build reports
## PARTIAL naming 70.63.
##
## No faithful quirk -- a panel refresh showing
## state ahead of the change it reports,
## selection released before the list settles,
## and a missing list entry treated as late;
## release from an unrowed trigger or a
## participant counted ready without its rowed
## readiness condition; and wait/hold invented
## contrary to rows -- is silently preserved or
## fixed; each of the exactly 3 hazards is
## ruled repaired interim below, labelled
## interim, project-chosen and non-classic, and
## no 4th hazard is invented. PARTIAL naming
## the 1 open row
## VERIFY-68-01-F22-16-48-synchronisation
## (owner Prompt 16.48, type EVIDENCE, deadline
## before consumers rely on this insert):
## classic 0.47.05 panel coordinating subjects,
## synchronisation kinds, rendezvous points,
## readiness, wait, release, skew,
## late/early/missing handling and recording
## for every row below are unpinned, no
## remembered classic behaviour and no invented
## classic synchronisation behaviour are baked
## in, every interim row is interim, project-
## chosen and non-classic, and while the row is
## open this prompt and its consumers report
## PARTIAL naming it, never pass. Owner not yet
## wired into any live panel system. Interim
## rows are project-chosen and non-classic.

const PROMPT_OWNER := "16.48"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-68-01-F22-16-48-synchronisation"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"menu_panel_entry_exit",
	"list_selection_scrolling",
	"designation_panel_modes",
	"building_placement_panels",
	"status_stocks_panels",
	"panel_refresh_state_change",
]

const FORMS: Array[String] = [
	"coordinating_subjects",
	"synchronisation_kind",
	"rendezvous_phase_point",
	"readiness_condition",
	"wait_hold_rule",
	"release_trigger",
	"skew_tolerance_window",
	"late_early_missing_handling",
	"synchronisation_recording",
]

const STEPS: Array[String] = [
	"wait",
	"release",
	"skew",
	"desynchronise",]

const MATRIX := {
	"menu_panel_entry_exit": {
		"coordinating_subjects": "subjects_menuentryexit", "synchronisation_kind": "kind_menuentryexit", "rendezvous_phase_point": "rendezvous_menuentryexit", "readiness_condition": "readiness_menuentryexit", "wait_hold_rule": "wait_menuentryexit", "release_trigger": "release_menuentryexit", "skew_tolerance_window": "skew_menuentryexit", "late_early_missing_handling": "handling_menuentryexit", "synchronisation_recording": "recording_menuentryexit"
	},
	"list_selection_scrolling": {
		"coordinating_subjects": "subjects_listselectionscrolling", "synchronisation_kind": "kind_listselectionscrolling", "rendezvous_phase_point": "rendezvous_listselectionscrolling", "readiness_condition": "readiness_listselectionscrolling", "wait_hold_rule": "wait_listselectionscrolling", "release_trigger": "release_listselectionscrolling", "skew_tolerance_window": "skew_listselectionscrolling", "late_early_missing_handling": "handling_listselectionscrolling", "synchronisation_recording": "recording_listselectionscrolling"
	},
	"designation_panel_modes": {
		"coordinating_subjects": "subjects_designationmodes", "synchronisation_kind": "kind_designationmodes", "rendezvous_phase_point": "rendezvous_designationmodes", "readiness_condition": "readiness_designationmodes", "wait_hold_rule": "wait_designationmodes", "release_trigger": "release_designationmodes", "skew_tolerance_window": "skew_designationmodes", "late_early_missing_handling": "handling_designationmodes", "synchronisation_recording": "recording_designationmodes"
	},
	"building_placement_panels": {
		"coordinating_subjects": "subjects_buildingplacement", "synchronisation_kind": "kind_buildingplacement", "rendezvous_phase_point": "rendezvous_buildingplacement", "readiness_condition": "readiness_buildingplacement", "wait_hold_rule": "wait_buildingplacement", "release_trigger": "release_buildingplacement", "skew_tolerance_window": "skew_buildingplacement", "late_early_missing_handling": "handling_buildingplacement", "synchronisation_recording": "recording_buildingplacement"
	},
	"status_stocks_panels": {
		"coordinating_subjects": "subjects_statusstocks", "synchronisation_kind": "kind_statusstocks", "rendezvous_phase_point": "rendezvous_statusstocks", "readiness_condition": "readiness_statusstocks", "wait_hold_rule": "wait_statusstocks", "release_trigger": "release_statusstocks", "skew_tolerance_window": "skew_statusstocks", "late_early_missing_handling": "handling_statusstocks", "synchronisation_recording": "recording_statusstocks"
	},
	"panel_refresh_state_change": {
		"coordinating_subjects": "subjects_panelrefresh", "synchronisation_kind": "kind_panelrefresh", "rendezvous_phase_point": "rendezvous_panelrefresh", "readiness_condition": "readiness_panelrefresh", "wait_hold_rule": "wait_panelrefresh", "release_trigger": "release_panelrefresh", "skew_tolerance_window": "skew_panelrefresh", "late_early_missing_handling": "handling_panelrefresh", "synchronisation_recording": "recording_panelrefresh"
	},
}
const SURFACE_ROWS := {
	"menu_panel_entry_exit": {
		"synchronisation": "synchronisation interim: 1 menu panel entry and exit synchronisation over a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, covering a menu panel and its entry and exit participants coordinating at a rowed rendezvous, never releasing before every rowed participant is ready",
		"subjects": "subjects interim: the coordinating subjects for menu panel entry and exit, a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, exactly as rowed and never assumed, prints as rowed, or no coordinating subjects in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a coordinating subject invented contrary to rows is rejected, and no synchronisation is never presented as desynchronised",
		"kind": "kind interim: the synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) for menu panel entry and exit, barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none, exactly as rowed, prints as rowed, or no synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a synchronisation kind invented contrary to rows is rejected, and desynchronisation is never collapsed into no-synchronisation",
		"rendezvous": "rendezvous interim: the rendezvous/phase point for menu panel entry and exit, the rowed rendezvous or phase point at which participants coordinate, exactly as rowed, prints as rowed, or no rendezvous/phase point in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a rendezvous or phase point invented contrary to rows is rejected",
		"readiness": "readiness interim: the readiness condition for menu panel entry and exit, what each participant must meet before it counts as ready, exactly as rowed, prints as rowed, or no readiness condition in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a participant counted ready without its rowed readiness condition is rejected",
		"wait": "wait interim: the wait/hold rule for menu panel entry and exit, who waits, under what hold rule, and whether the hold can time out, be interrupted or be abandoned, exactly as rowed, prints as rowed, or no wait/hold rule in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait/hold invented contrary to rows is rejected, and waiting forever for a missing participant contrary to rows is rejected",
		"release": "release interim: the release trigger for menu panel entry and exit, the exact rowed release trigger, and whether release is all-at-once or staggered, and no other trigger, prints as rowed, or no release trigger in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; release from an unrowed trigger is rejected, and selection released before the list settles is rejected",
		"skew": "skew interim: the skew/tolerance window for menu panel entry and exit, the rowed tolerance window, what happens inside it, and what happens outside it, prints as rowed, or no skew/tolerance window in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; skewed presented as synchronised is rejected, and a tolerance window invented contrary to rows is rejected",
		"handling": "handling interim: the late/early/missing participant handling for menu panel entry and exit, whether the group proceeds, waits, substitutes a participant, or desynchronises for a late, early or missing participant, keeping missing strictly apart from late, and whether a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright, visible to the player or only recorded internally, exactly as rowed, prints as rowed, or no late/early/missing participant handling in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a missing list entry treated as late is rejected, and missing-participant presented as late is rejected",
		"recording": "recording interim: the synchronisation recording for menu panel entry and exit, whether each wait, release, skew and desynchronisation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no synchronisation recording in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait, release, skew or desynchronisation recorded contrary to rows is rejected",
		"display": "synchronisation display interim: menu panel entry and exit states coordinating subjects, synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none), rendezvous/phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing participant handling and synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation states are distinguishable, and whether readiness, wait, release trigger and skew are shown or hidden, prints as rowed; skewed is never presented as synchronised, missing-participant never as late, and desynchronised never as no-synchronisation"
	},
	"list_selection_scrolling": {
		"synchronisation": "synchronisation interim: 1 list selection and scrolling synchronisation over a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, covering a selection cursor and a list entry coordinating so selection is never released before the list settles, and a missing list entry is never treated as late",
		"subjects": "subjects interim: the coordinating subjects for list selection and scrolling, a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, exactly as rowed and never assumed, prints as rowed, or no coordinating subjects in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a coordinating subject invented contrary to rows is rejected, and no synchronisation is never presented as desynchronised",
		"kind": "kind interim: the synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) for list selection and scrolling, barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none, exactly as rowed, prints as rowed, or no synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a synchronisation kind invented contrary to rows is rejected, and desynchronisation is never collapsed into no-synchronisation",
		"rendezvous": "rendezvous interim: the rendezvous/phase point for list selection and scrolling, the rowed rendezvous or phase point at which participants coordinate, exactly as rowed, prints as rowed, or no rendezvous/phase point in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a rendezvous or phase point invented contrary to rows is rejected",
		"readiness": "readiness interim: the readiness condition for list selection and scrolling, what each participant must meet before it counts as ready, exactly as rowed, prints as rowed, or no readiness condition in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a participant counted ready without its rowed readiness condition is rejected",
		"wait": "wait interim: the wait/hold rule for list selection and scrolling, who waits, under what hold rule, and whether the hold can time out, be interrupted or be abandoned, exactly as rowed, prints as rowed, or no wait/hold rule in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait/hold invented contrary to rows is rejected, and waiting forever for a missing participant contrary to rows is rejected",
		"release": "release interim: the release trigger for list selection and scrolling, the exact rowed release trigger, and whether release is all-at-once or staggered, and no other trigger, prints as rowed, or no release trigger in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; release from an unrowed trigger is rejected, and selection released before the list settles is rejected",
		"skew": "skew interim: the skew/tolerance window for list selection and scrolling, the rowed tolerance window, what happens inside it, and what happens outside it, prints as rowed, or no skew/tolerance window in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; skewed presented as synchronised is rejected, and a tolerance window invented contrary to rows is rejected",
		"handling": "handling interim: the late/early/missing participant handling for list selection and scrolling, whether the group proceeds, waits, substitutes a participant, or desynchronises for a late, early or missing participant, keeping missing strictly apart from late, and whether a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright, visible to the player or only recorded internally, exactly as rowed, prints as rowed, or no late/early/missing participant handling in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a missing list entry treated as late is rejected, and missing-participant presented as late is rejected",
		"recording": "recording interim: the synchronisation recording for list selection and scrolling, whether each wait, release, skew and desynchronisation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no synchronisation recording in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait, release, skew or desynchronisation recorded contrary to rows is rejected",
		"display": "synchronisation display interim: list selection and scrolling states coordinating subjects, synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none), rendezvous/phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing participant handling and synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation states are distinguishable, and whether readiness, wait, release trigger and skew are shown or hidden, prints as rowed; skewed is never presented as synchronised, missing-participant never as late, and desynchronised never as no-synchronisation"
	},
	"designation_panel_modes": {
		"synchronisation": "synchronisation interim: 1 designation panel modes synchronisation over a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, covering a designation mode and its panel coordinating at a rowed phase point, with a participant arriving during release joining, waiting or refused exactly as rowed",
		"subjects": "subjects interim: the coordinating subjects for designation panel modes, a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, exactly as rowed and never assumed, prints as rowed, or no coordinating subjects in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a coordinating subject invented contrary to rows is rejected, and no synchronisation is never presented as desynchronised",
		"kind": "kind interim: the synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) for designation panel modes, barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none, exactly as rowed, prints as rowed, or no synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a synchronisation kind invented contrary to rows is rejected, and desynchronisation is never collapsed into no-synchronisation",
		"rendezvous": "rendezvous interim: the rendezvous/phase point for designation panel modes, the rowed rendezvous or phase point at which participants coordinate, exactly as rowed, prints as rowed, or no rendezvous/phase point in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a rendezvous or phase point invented contrary to rows is rejected",
		"readiness": "readiness interim: the readiness condition for designation panel modes, what each participant must meet before it counts as ready, exactly as rowed, prints as rowed, or no readiness condition in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a participant counted ready without its rowed readiness condition is rejected",
		"wait": "wait interim: the wait/hold rule for designation panel modes, who waits, under what hold rule, and whether the hold can time out, be interrupted or be abandoned, exactly as rowed, prints as rowed, or no wait/hold rule in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait/hold invented contrary to rows is rejected, and waiting forever for a missing participant contrary to rows is rejected",
		"release": "release interim: the release trigger for designation panel modes, the exact rowed release trigger, and whether release is all-at-once or staggered, and no other trigger, prints as rowed, or no release trigger in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; release from an unrowed trigger is rejected, and selection released before the list settles is rejected",
		"skew": "skew interim: the skew/tolerance window for designation panel modes, the rowed tolerance window, what happens inside it, and what happens outside it, prints as rowed, or no skew/tolerance window in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; skewed presented as synchronised is rejected, and a tolerance window invented contrary to rows is rejected",
		"handling": "handling interim: the late/early/missing participant handling for designation panel modes, whether the group proceeds, waits, substitutes a participant, or desynchronises for a late, early or missing participant, keeping missing strictly apart from late, and whether a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright, visible to the player or only recorded internally, exactly as rowed, prints as rowed, or no late/early/missing participant handling in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a missing list entry treated as late is rejected, and missing-participant presented as late is rejected",
		"recording": "recording interim: the synchronisation recording for designation panel modes, whether each wait, release, skew and desynchronisation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no synchronisation recording in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait, release, skew or desynchronisation recorded contrary to rows is rejected",
		"display": "synchronisation display interim: designation panel modes states coordinating subjects, synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none), rendezvous/phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing participant handling and synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation states are distinguishable, and whether readiness, wait, release trigger and skew are shown or hidden, prints as rowed; skewed is never presented as synchronised, missing-participant never as late, and desynchronised never as no-synchronisation"
	},
	"building_placement_panels": {
		"synchronisation": "synchronisation interim: 1 building placement panels synchronisation over a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, covering a building placement panel and its placement cursor coordinating under a rowed barrier, never counted ready without the rowed readiness condition",
		"subjects": "subjects interim: the coordinating subjects for building placement panels, a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, exactly as rowed and never assumed, prints as rowed, or no coordinating subjects in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a coordinating subject invented contrary to rows is rejected, and no synchronisation is never presented as desynchronised",
		"kind": "kind interim: the synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) for building placement panels, barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none, exactly as rowed, prints as rowed, or no synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a synchronisation kind invented contrary to rows is rejected, and desynchronisation is never collapsed into no-synchronisation",
		"rendezvous": "rendezvous interim: the rendezvous/phase point for building placement panels, the rowed rendezvous or phase point at which participants coordinate, exactly as rowed, prints as rowed, or no rendezvous/phase point in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a rendezvous or phase point invented contrary to rows is rejected",
		"readiness": "readiness interim: the readiness condition for building placement panels, what each participant must meet before it counts as ready, exactly as rowed, prints as rowed, or no readiness condition in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a participant counted ready without its rowed readiness condition is rejected",
		"wait": "wait interim: the wait/hold rule for building placement panels, who waits, under what hold rule, and whether the hold can time out, be interrupted or be abandoned, exactly as rowed, prints as rowed, or no wait/hold rule in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait/hold invented contrary to rows is rejected, and waiting forever for a missing participant contrary to rows is rejected",
		"release": "release interim: the release trigger for building placement panels, the exact rowed release trigger, and whether release is all-at-once or staggered, and no other trigger, prints as rowed, or no release trigger in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; release from an unrowed trigger is rejected, and selection released before the list settles is rejected",
		"skew": "skew interim: the skew/tolerance window for building placement panels, the rowed tolerance window, what happens inside it, and what happens outside it, prints as rowed, or no skew/tolerance window in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; skewed presented as synchronised is rejected, and a tolerance window invented contrary to rows is rejected",
		"handling": "handling interim: the late/early/missing participant handling for building placement panels, whether the group proceeds, waits, substitutes a participant, or desynchronises for a late, early or missing participant, keeping missing strictly apart from late, and whether a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright, visible to the player or only recorded internally, exactly as rowed, prints as rowed, or no late/early/missing participant handling in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a missing list entry treated as late is rejected, and missing-participant presented as late is rejected",
		"recording": "recording interim: the synchronisation recording for building placement panels, whether each wait, release, skew and desynchronisation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no synchronisation recording in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait, release, skew or desynchronisation recorded contrary to rows is rejected",
		"display": "synchronisation display interim: building placement panels states coordinating subjects, synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none), rendezvous/phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing participant handling and synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation states are distinguishable, and whether readiness, wait, release trigger and skew are shown or hidden, prints as rowed; skewed is never presented as synchronised, missing-participant never as late, and desynchronised never as no-synchronisation"
	},
	"status_stocks_panels": {
		"synchronisation": "synchronisation interim: 1 status and stocks panels synchronisation over a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, covering status and stocks panels coordinating their refresh, skewed inside tolerance only as rowed and desynchronised outside it, never skewed presented as synchronised",
		"subjects": "subjects interim: the coordinating subjects for status and stocks panels, a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, exactly as rowed and never assumed, prints as rowed, or no coordinating subjects in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a coordinating subject invented contrary to rows is rejected, and no synchronisation is never presented as desynchronised",
		"kind": "kind interim: the synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) for status and stocks panels, barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none, exactly as rowed, prints as rowed, or no synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a synchronisation kind invented contrary to rows is rejected, and desynchronisation is never collapsed into no-synchronisation",
		"rendezvous": "rendezvous interim: the rendezvous/phase point for status and stocks panels, the rowed rendezvous or phase point at which participants coordinate, exactly as rowed, prints as rowed, or no rendezvous/phase point in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a rendezvous or phase point invented contrary to rows is rejected",
		"readiness": "readiness interim: the readiness condition for status and stocks panels, what each participant must meet before it counts as ready, exactly as rowed, prints as rowed, or no readiness condition in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a participant counted ready without its rowed readiness condition is rejected",
		"wait": "wait interim: the wait/hold rule for status and stocks panels, who waits, under what hold rule, and whether the hold can time out, be interrupted or be abandoned, exactly as rowed, prints as rowed, or no wait/hold rule in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait/hold invented contrary to rows is rejected, and waiting forever for a missing participant contrary to rows is rejected",
		"release": "release interim: the release trigger for status and stocks panels, the exact rowed release trigger, and whether release is all-at-once or staggered, and no other trigger, prints as rowed, or no release trigger in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; release from an unrowed trigger is rejected, and selection released before the list settles is rejected",
		"skew": "skew interim: the skew/tolerance window for status and stocks panels, the rowed tolerance window, what happens inside it, and what happens outside it, prints as rowed, or no skew/tolerance window in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; skewed presented as synchronised is rejected, and a tolerance window invented contrary to rows is rejected",
		"handling": "handling interim: the late/early/missing participant handling for status and stocks panels, whether the group proceeds, waits, substitutes a participant, or desynchronises for a late, early or missing participant, keeping missing strictly apart from late, and whether a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright, visible to the player or only recorded internally, exactly as rowed, prints as rowed, or no late/early/missing participant handling in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a missing list entry treated as late is rejected, and missing-participant presented as late is rejected",
		"recording": "recording interim: the synchronisation recording for status and stocks panels, whether each wait, release, skew and desynchronisation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no synchronisation recording in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait, release, skew or desynchronisation recorded contrary to rows is rejected",
		"display": "synchronisation display interim: status and stocks panels states coordinating subjects, synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none), rendezvous/phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing participant handling and synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation states are distinguishable, and whether readiness, wait, release trigger and skew are shown or hidden, prints as rowed; skewed is never presented as synchronised, missing-participant never as late, and desynchronised never as no-synchronisation"
	},
	"panel_refresh_state_change": {
		"synchronisation": "synchronisation interim: 1 panel refresh on state change synchronisation over a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, covering a refresh event and its panel coordinating so a panel refresh never shows state ahead of the change it reports",
		"subjects": "subjects interim: the coordinating subjects for panel refresh on state change, a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, exactly as rowed and never assumed, prints as rowed, or no coordinating subjects in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a coordinating subject invented contrary to rows is rejected, and no synchronisation is never presented as desynchronised",
		"kind": "kind interim: the synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) for panel refresh on state change, barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none, exactly as rowed, prints as rowed, or no synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a synchronisation kind invented contrary to rows is rejected, and desynchronisation is never collapsed into no-synchronisation",
		"rendezvous": "rendezvous interim: the rendezvous/phase point for panel refresh on state change, the rowed rendezvous or phase point at which participants coordinate, exactly as rowed, prints as rowed, or no rendezvous/phase point in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a rendezvous or phase point invented contrary to rows is rejected",
		"readiness": "readiness interim: the readiness condition for panel refresh on state change, what each participant must meet before it counts as ready, exactly as rowed, prints as rowed, or no readiness condition in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a participant counted ready without its rowed readiness condition is rejected",
		"wait": "wait interim: the wait/hold rule for panel refresh on state change, who waits, under what hold rule, and whether the hold can time out, be interrupted or be abandoned, exactly as rowed, prints as rowed, or no wait/hold rule in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait/hold invented contrary to rows is rejected, and waiting forever for a missing participant contrary to rows is rejected",
		"release": "release interim: the release trigger for panel refresh on state change, the exact rowed release trigger, and whether release is all-at-once or staggered, and no other trigger, prints as rowed, or no release trigger in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; release from an unrowed trigger is rejected, and selection released before the list settles is rejected",
		"skew": "skew interim: the skew/tolerance window for panel refresh on state change, the rowed tolerance window, what happens inside it, and what happens outside it, prints as rowed, or no skew/tolerance window in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; skewed presented as synchronised is rejected, and a tolerance window invented contrary to rows is rejected",
		"handling": "handling interim: the late/early/missing participant handling for panel refresh on state change, whether the group proceeds, waits, substitutes a participant, or desynchronises for a late, early or missing participant, keeping missing strictly apart from late, and whether a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright, visible to the player or only recorded internally, exactly as rowed, prints as rowed, or no late/early/missing participant handling in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a missing list entry treated as late is rejected, and missing-participant presented as late is rejected",
		"recording": "recording interim: the synchronisation recording for panel refresh on state change, whether each wait, release, skew and desynchronisation event is recorded, where, and whether it survives save/load and destruction, prints as rowed, or no synchronisation recording in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait, release, skew or desynchronisation recorded contrary to rows is rejected",
		"display": "synchronisation display interim: panel refresh on state change states coordinating subjects, synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none), rendezvous/phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing participant handling and synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; whether synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation states are distinguishable, and whether readiness, wait, release trigger and skew are shown or hidden, prints as rowed; skewed is never presented as synchronised, missing-participant never as late, and desynchronised never as no-synchronisation"
	},
}
const FORM_ROWS := {
	"coordinating_subjects": {
		"template_form": "coordinating subjects interim in 70.63 terms: a panel, a selection cursor, a list entry, a designation mode, a refresh event, or no coordinating subject at all, exactly as rowed and never assumed, distinct from synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none)",
		"behaviour": "behaviour interim: coordinating subjects prints as rowed or no coordinating subjects in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a coordinating subject invented contrary to rows is rejected, and no synchronisation is never presented as desynchronised; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
	"synchronisation_kind": {
		"template_form": "synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) interim in 70.63 terms: barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none, exactly as rowed, distinct from rendezvous/phase point",
		"behaviour": "behaviour interim: synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) prints as rowed or no synchronisation kind (barrier/rendezvous/simultaneous-start/simultaneous-finish/phase-lock/none) in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a synchronisation kind invented contrary to rows is rejected, and desynchronisation is never collapsed into no-synchronisation; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
	"rendezvous_phase_point": {
		"template_form": "rendezvous/phase point interim in 70.63 terms: the rowed rendezvous or phase point at which participants coordinate, exactly as rowed, distinct from readiness condition",
		"behaviour": "behaviour interim: rendezvous/phase point prints as rowed or no rendezvous/phase point in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a rendezvous or phase point invented contrary to rows is rejected; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
	"readiness_condition": {
		"template_form": "readiness condition interim in 70.63 terms: what each participant must meet before it counts as ready, exactly as rowed, distinct from wait/hold rule",
		"behaviour": "behaviour interim: readiness condition prints as rowed or no readiness condition in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a participant counted ready without its rowed readiness condition is rejected; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
	"wait_hold_rule": {
		"template_form": "wait/hold rule interim in 70.63 terms: who waits, under what hold rule, and whether the hold can time out, be interrupted or be abandoned, exactly as rowed, distinct from release trigger",
		"behaviour": "behaviour interim: wait/hold rule prints as rowed or no wait/hold rule in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait/hold invented contrary to rows is rejected, and waiting forever for a missing participant contrary to rows is rejected; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
	"release_trigger": {
		"template_form": "release trigger interim in 70.63 terms: the exact rowed release trigger, and whether release is all-at-once or staggered, and no other trigger, distinct from skew/tolerance window",
		"behaviour": "behaviour interim: release trigger prints as rowed or no release trigger in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; release from an unrowed trigger is rejected, and selection released before the list settles is rejected; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
	"skew_tolerance_window": {
		"template_form": "skew/tolerance window interim in 70.63 terms: the rowed tolerance window, what happens inside it, and what happens outside it, distinct from late/early/missing participant handling",
		"behaviour": "behaviour interim: skew/tolerance window prints as rowed or no skew/tolerance window in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; skewed presented as synchronised is rejected, and a tolerance window invented contrary to rows is rejected; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
	"late_early_missing_handling": {
		"template_form": "late/early/missing participant handling interim in 70.63 terms: whether the group proceeds, waits, substitutes a participant, or desynchronises for a late, early or missing participant, keeping missing strictly apart from late, and whether a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright, visible to the player or only recorded internally, exactly as rowed, distinct from synchronisation recording",
		"behaviour": "behaviour interim: late/early/missing participant handling prints as rowed or no late/early/missing participant handling in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; a missing list entry treated as late is rejected, and missing-participant presented as late is rejected; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
	"synchronisation_recording": {
		"template_form": "synchronisation recording interim in 70.63 terms: whether each wait, release, skew and desynchronisation event is recorded, where, and whether it survives save/load and destruction, distinct from coordinating subjects",
		"behaviour": "behaviour interim: synchronisation recording prints as rowed or no synchronisation recording in words; absence of a barrier, a rendezvous or any coordination at all is stated in words, never left blank; a surface with no synchronisation prints its no-synchronisation row explicitly rather than omitting the surface; wait, release, skew or desynchronisation recorded contrary to rows is rejected; synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation each print as themselves"},
}
const UNKNOWN := "unknown and no-synchronisation interim: a coordinating subject, synchronisation kind, rendezvous point, readiness, wait, release, skew or late/early/missing fact that is unrecorded prints unknown in words, distinct from no-synchronisation, missing-participant, skewed, desynchronised, waiting-at-barrier and merely unrecorded, and unknown synchronisation is never shown as synchronised, released or waiting-at-barrier"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve coordinating subjects, synchronisation kind, rendezvous/phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window and late/early/missing participant handling exactly as rowed, or print the recomputation point, what is discarded or reseeded, so a reload neither releases from an unrowed trigger nor counts a participant ready without its rowed readiness condition contrary to rows"
const JOINT := "joint synchronisation interim: joint changes compose row-by-row per surface, form and transition, and coordinating participants where they diverge each carry their own row; a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright exactly as rowed, and no ruling for 1 surface is read across to another surface by analogy"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a coordinating pair"
const COMPUTER := "decision and audit record interim: the panel owner decides synchronisation state at wait, release, skew and desynchronise commit, before any act it gates; the surviving record names the coordinating subjects, synchronisation kind, rendezvous point, readiness, wait, release trigger, skew and late/early/missing handling, so the decision can be audited from the record"
const HAZARDS := {
	"refresh_ahead_of_change_selection_released_before_list_settles_missing_treated_late": "repaired",
	"release_unrowed_trigger_participant_ready_without_readiness_condition": "repaired",
	"wait_hold_invented_contrary_rows": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"synchronised",
	"waiting_at_barrier",
	"released",
	"skewed",
	"late",
	"early",
	"missing_participant",
	"desynchronised",
	"no_synchronisation",]


static func synchronisation_row(surface: String,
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
	if step == "wait":
		behaviour += "; transition wait interim: participants wait at the rowed barrier or rendezvous under the rowed wait/hold rule until each meets its rowed readiness condition, wait/hold invented contrary to rows is rejected, and a participant counted ready without its rowed readiness condition is rejected"
	elif step == "release":
		behaviour += "; transition release interim: release happens only on the exact rowed release trigger, all-at-once or staggered as rowed, release from an unrowed trigger is rejected, and selection released before the list settles is rejected"
	elif step == "skew":
		behaviour += "; transition skew interim: skew inside the rowed tolerance window prints as rowed and skew outside it prints skewed or desynchronised as rowed, skewed presented as synchronised is rejected, and a panel refresh showing state ahead of the change it reports is rejected"
	else:
		behaviour += "; transition desynchronise interim: late, early and missing participants proceed, wait, substitute or desynchronise exactly as rowed, a missing list entry treated as late is rejected, desynchronisation collapsed into no-synchronisation is rejected, and save/load neither releases from an unrowed trigger nor counts a participant ready without its rowed readiness condition contrary to rows"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_synchronisation": str(s["synchronisation"]),
		"standing": standing,
		"synchronisation_form": str(f["template_form"]),
		"coordinating_subjects": str(s["subjects"]),
		"synchronisation_kind": str(s["kind"]),
		"rendezvous_phase_point": str(s["rendezvous"]),
		"readiness_condition": str(s["readiness"]),
		"wait_hold_rule": str(s["wait"]),
		"release_trigger": str(s["release"]),
		"skew_tolerance_window": str(s["skew"]),
		"late_early_missing_handling": str(s["handling"]),
		"synchronisation_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_synchronisation": UNKNOWN,
		"joint_synchronisation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"synchronisation_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed synchronisation shows no invented barrier, rendezvous, readiness, wait, release trigger or tolerance, where a row grants no surface no surface prints in words, and no surface presents interim synchronisation as classic",
		"template_cited": "70.63",
		"host_cited": "16.47",
		"parallel_registers_cited": "140.48 and 444.45 by label only",
		"neighbours_cited": "redundancy 67 and dependency 60, interruption 64 and feedback 65, granularity 63 and measurement 36, failure 47 and absence 43, provenance 48 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised and no-synchronisation menu panel entry and exit, list selection and scrolling, designation panel modes, building placement panels, status and stocks panels and panel refresh on state change cases; hold participants at the barrier where rowed, release on the rowed trigger, skew 1 participant inside and outside tolerance, remove 1 participant where rowed, and save, load and transfer where rowed",
			"negative_assertions": [
				"a panel refresh shows state ahead of the change it reports, selection is released before the list settles, or a missing list entry is treated as late",
				"release happens from an unrowed trigger or a participant is counted ready without its rowed readiness condition",
				"wait/hold is invented contrary to rows",
				"skewed prints as synchronised, missing-participant prints as late, or desynchronised prints as no-synchronisation",
				"synchronised collapses with waiting-at-barrier, waiting-at-barrier with released, released with skewed, skewed with late, late with early, early with missing-participant, missing-participant with desynchronised, desynchronised with no-synchronisation, or waiting-at-barrier with desynchronised",
				"unknown synchronisation prints as synchronised, released or waiting-at-barrier, or invented classic synchronisation behaviour is printed",
				"save/load releases from an unrowed trigger or counts a participant ready without its rowed readiness condition contrary to rows",
				"rival vocabulary against 70.63, host 16.47 restated, a row lacks 70.63 fields, or an interim synchronisation rule is presented as classic",
				"a participant arriving during release joins, waits or is refused contrary to rows, or that choice is shown or hidden contrary to rows",
				],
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
				var standing := str(synchronisation_row(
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
		"subjects_rows": int(by_prefix.get("subjects", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"rendezvous_rows": int(by_prefix.get("rendezvous", 0)),
		"readiness_rows": int(by_prefix.get("readiness", 0)),
		"wait_rows": int(by_prefix.get("wait", 0)),
		"release_rows": int(by_prefix.get("release", 0)),
		"skew_rows": int(by_prefix.get("skew", 0)),
		"handling_rows": int(by_prefix.get("handling", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 216 \
			or int(c["subjects_rows"]) != 24 \
			or int(c["kind_rows"]) != 24 \
			or int(c["rendezvous_rows"]) != 24 \
			or int(c["readiness_rows"]) != 24 \
			or int(c["wait_rows"]) != 24 \
			or int(c["release_rows"]) != 24 \
			or int(c["skew_rows"]) != 24 \
			or int(c["handling_rows"]) != 24 \
			or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 3 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 9:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := synchronisation_row(surface, form, step)
				if  \
						str(r["panel_synchronisation"]).is_empty() or str(r["synchronisation_form"]).is_empty() \
					or not str(r["coordinating_subjects"]).contains("coordinating") \
					or not str(r["synchronisation_kind"]).contains("kind") \
					or not str(r["rendezvous_phase_point"]).contains("rendezvous") \
					or not str(r["readiness_condition"]).contains("readiness") \
					or not str(r["wait_hold_rule"]).contains("wait") \
					or not str(r["release_trigger"]).contains("release") \
					or not str(r["skew_tolerance_window"]).contains("skew") \
					or not str(r["late_early_missing_handling"]).contains("missing") \
					or not str(r["synchronisation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_synchronisation"]).contains("never shown as synchronised") or not str(r["joint_synchronisation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["synchronisation_surface"]).contains("no invented barrier, rendezvous, readiness, wait, release trigger or tolerance") or str(r["template_cited"]) != "70.63" \
						or str(r["host_cited"]) != "16.47" or str(r["parallel_registers_cited"]) != "140.48 and 444.45 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var refresh := synchronisation_row("panel_refresh_state_change", "skew_tolerance_window", "skew")
	if not str(refresh["behaviour"]).contains("a panel refresh showing state ahead of the change it reports is rejected"):
		errs.append("refresh ahead")
	var selection := synchronisation_row("list_selection_scrolling", "release_trigger", "release")
	if not str(selection["release_trigger"]).contains("selection released before the list settles is rejected"):
		errs.append("selection released early")
	var missing := synchronisation_row("list_selection_scrolling", "late_early_missing_handling", "desynchronise")
	if not str(missing["late_early_missing_handling"]).contains("a missing list entry treated as late is rejected"):
		errs.append("missing as late")
	var unrowed := synchronisation_row("menu_panel_entry_exit", "release_trigger", "release")
	if not str(unrowed["release_trigger"]).contains("release from an unrowed trigger is rejected"):
		errs.append("unrowed trigger")
	var readiness := synchronisation_row("building_placement_panels", "readiness_condition", "wait")
	if not str(readiness["readiness_condition"]).contains("a participant counted ready without its rowed readiness condition is rejected"):
		errs.append("readiness condition")
	var wait := synchronisation_row("designation_panel_modes", "wait_hold_rule", "wait")
	if not str(wait["wait_hold_rule"]).contains("wait/hold invented contrary to rows is rejected"):
		errs.append("invented wait")
	var boundary := synchronisation_row("status_stocks_panels", "coordinating_subjects", "desynchronise")
	if not str(boundary["behaviour"]).contains("neither releases from an unrowed trigger nor counts a participant ready without its rowed readiness condition contrary to rows"):
		errs.append("boundary synchronisation")
	if str(synchronisation_row("nope", "coordinating_subjects", "wait")["standing"]) != "rejected_unknown_surface" \
			or str(synchronisation_row("menu_panel_entry_exit", "nope", "wait")["standing"]) != "rejected_unknown_form" \
			or str(synchronisation_row("menu_panel_entry_exit", "coordinating_subjects", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 3:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
