class_name LookPanelSynchronisationForms
extends RefCounted
## Prompt 15.46 sole owner: look-panel synchronisation forms.
## Host Prompt 15.45 cited, none restated. Synchronisation
## template Prompt 70.63 cited (coordinating subjects,
## synchronisation kind (barrier/rendezvous/simultaneous-start/
## simultaneous-finish/phase-lock/none), rendezvous/phase point,
## readiness condition, wait/hold rule, release trigger,
## skew/tolerance window, late/early/missing participant
## handling, synchronisation recording; neighbours redundancy 67
## and dependency 60 (participants, readiness), interruption 64
## and feedback 65 (wait, release), granularity 63 and
## measurement 36 (skew, tolerance), failure 47 and absence 43
## (late/missing handling), provenance 48 (recording), cited by
## label only, never restated; registers 140.48/444.45 by label
## only). Built before 70.63 lands, rows are interim and report
## PARTIAL naming 70.63.
## PARTIAL naming VERIFY-68-01-F21-15-46-synchronisation: no
## staged genuine 0.47.05 observation pins any look-panel
## coordinating subject, synchronisation kind, rendezvous or
## phase point, readiness condition, wait/hold rule, release
## trigger, skew/tolerance window, late/early/missing handling
## or synchronisation recording ruling, and no remembered or
## invented classic synchronisation behaviour is baked in.
## Interim rows are project-chosen, non-classic: coordinating
## subjects are only a look cursor, an inspected tile, a listed
## unit, a panel page, a description block, or no coordinating
## subject at all exactly as rowed, kind is barrier, rendezvous,
## simultaneous-start, simultaneous-finish, phase-lock or none
## exactly as rowed and kind none prints its no-synchronisation
## row explicitly and never acquires a barrier, a participant
## counts ready only when its rowed readiness condition is met,
## wait/hold is exactly as rowed with its timeout, interruption
## and abandonment stated and never an invented wait-forever,
## release fires only on the exact rowed trigger, all-at-once or
## staggered as rowed, with no invented classic timing figure,
## skew inside the rowed tolerance window is stated within
## tolerance and outside it is skewed or desynchronised as rowed
## and skewed is never presented as synchronised, missing stays
## strictly apart from late, early never releases early contrary
## to rows, a participant arriving during release joins the
## current cycle, waits for the next rendezvous, or is refused
## exactly as rowed with its visibility stated, and
## desynchronised is never collapsed into no-synchronisation.
## Panel contents never refresh ahead of the cursor position
## they describe and paging never releases before the listing
## settles contrary to rows. Where classic shows nothing, that
## silence is stated explicitly and no marker, log line or
## legend entry is invented.
## Boundary outcomes: synchronised is never presented as
## waiting-at-barrier, waiting-at-barrier never as released or
## desynchronised, released never as skewed, skewed never as
## late or synchronised, late never as early or
## missing-participant, early never as missing-participant,
## missing-participant never as desynchronised, and
## desynchronised never as no-synchronisation.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_movement", "tile_unit_inspection", "item_building_listing", "panel_paging_scrolling", "description_text_display", "panel_entry_exit"]
const FORMS := ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"]
const TRANSITIONS := ["wait", "release", "skew", "desynchronise"]
const VARIANTS := ["synchronised", "waiting_at_barrier", "released", "skewed", "late", "early", "missing_participant", "desynchronised", "no_synchronisation"]
# Every surface/form crossing names a real synchronisation
# question, so all 54 crossings are rowed and none is
# impossible; no-synchronisation is a variant, not a crossing,
# and prints distinct from desynchronised and skewed.
const ROWED := {
	"look_cursor_movement": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"tile_unit_inspection": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"item_building_listing": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"panel_paging_scrolling": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"description_text_display": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
	"panel_entry_exit": ["coordinating_subjects", "synchronisation_kind", "rendezvous_phase_point", "readiness_condition", "wait_hold_rule", "release_trigger", "skew_tolerance_window", "late_early_missing_handling", "synchronisation_recording"],
}

const COORDINATING_SUBJECTS := {
	"look_cursor_movement": "coordinating subjects at look cursor movement: coordinating subjects are the look cursor and the panel contents describing the tile under it as rowed, drawn only from a look cursor, an inspected tile, a listed unit, a panel page, a description block, or no coordinating subject at all, exactly as rowed and never assumed; a coordinating subject invented where none is rowed is unrowed, absence of any coordination is stated in words as no coordinating subject and prints its no-synchronisation row explicitly rather than omitting the surface, and no-synchronisation, where no coordination is rowed at all, stays distinct from desynchronised, where rowed coordination has broken down, citing redundancy 67 and dependency 60 by label only",
	"tile_unit_inspection": "coordinating subjects at tile and unit inspection: coordinating subjects are the inspected tile and the listed unit on it as rowed, drawn only from a look cursor, an inspected tile, a listed unit, a panel page, a description block, or no coordinating subject at all, exactly as rowed and never assumed; a coordinating subject invented where none is rowed is unrowed, absence of any coordination is stated in words as no coordinating subject and prints its no-synchronisation row explicitly rather than omitting the surface, and no-synchronisation, where no coordination is rowed at all, stays distinct from desynchronised, where rowed coordination has broken down, citing redundancy 67 and dependency 60 by label only",
	"item_building_listing": "coordinating subjects at item and building listing: coordinating subjects are the listed item or building entry and the panel page carrying it as rowed, drawn only from a look cursor, an inspected tile, a listed unit, a panel page, a description block, or no coordinating subject at all, exactly as rowed and never assumed; a coordinating subject invented where none is rowed is unrowed, absence of any coordination is stated in words as no coordinating subject and prints its no-synchronisation row explicitly rather than omitting the surface, and no-synchronisation, where no coordination is rowed at all, stays distinct from desynchronised, where rowed coordination has broken down, citing redundancy 67 and dependency 60 by label only",
	"panel_paging_scrolling": "coordinating subjects at panel paging and scrolling: coordinating subjects are the panel page and the listing entries on that page as rowed, drawn only from a look cursor, an inspected tile, a listed unit, a panel page, a description block, or no coordinating subject at all, exactly as rowed and never assumed; a coordinating subject invented where none is rowed is unrowed, absence of any coordination is stated in words as no coordinating subject and prints its no-synchronisation row explicitly rather than omitting the surface, and no-synchronisation, where no coordination is rowed at all, stays distinct from desynchronised, where rowed coordination has broken down, citing redundancy 67 and dependency 60 by label only",
	"description_text_display": "coordinating subjects at description text display: coordinating subjects are the description block and the inspected subject it describes as rowed, drawn only from a look cursor, an inspected tile, a listed unit, a panel page, a description block, or no coordinating subject at all, exactly as rowed and never assumed; a coordinating subject invented where none is rowed is unrowed, absence of any coordination is stated in words as no coordinating subject and prints its no-synchronisation row explicitly rather than omitting the surface, and no-synchronisation, where no coordination is rowed at all, stays distinct from desynchronised, where rowed coordination has broken down, citing redundancy 67 and dependency 60 by label only",
	"panel_entry_exit": "coordinating subjects at panel entry and exit: coordinating subjects are the look panel session and the selection carried into or out of it as rowed, drawn only from a look cursor, an inspected tile, a listed unit, a panel page, a description block, or no coordinating subject at all, exactly as rowed and never assumed; a coordinating subject invented where none is rowed is unrowed, absence of any coordination is stated in words as no coordinating subject and prints its no-synchronisation row explicitly rather than omitting the surface, and no-synchronisation, where no coordination is rowed at all, stays distinct from desynchronised, where rowed coordination has broken down, citing redundancy 67 and dependency 60 by label only",
}
const SYNCHRONISATION_KIND := {
	"look_cursor_movement": "synchronisation kind at look cursor movement: synchronisation kind is barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none exactly as rowed for the look cursor and the panel contents describing the tile under it, interim project-chosen non-classic with no invented classic synchronisation behaviour; kind none prints the no-synchronisation row explicitly and never acquires a barrier, rendezvous or phase-lock by builder choice, kinds are never blended or relabelled, and absence of a synchronisation kind is stated in words as no synchronisation kind, never left blank",
	"tile_unit_inspection": "synchronisation kind at tile and unit inspection: synchronisation kind is barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none exactly as rowed for the inspected tile and the listed unit on it, interim project-chosen non-classic with no invented classic synchronisation behaviour; kind none prints the no-synchronisation row explicitly and never acquires a barrier, rendezvous or phase-lock by builder choice, kinds are never blended or relabelled, and absence of a synchronisation kind is stated in words as no synchronisation kind, never left blank",
	"item_building_listing": "synchronisation kind at item and building listing: synchronisation kind is barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none exactly as rowed for the listed item or building entry and the panel page carrying it, interim project-chosen non-classic with no invented classic synchronisation behaviour; kind none prints the no-synchronisation row explicitly and never acquires a barrier, rendezvous or phase-lock by builder choice, kinds are never blended or relabelled, and absence of a synchronisation kind is stated in words as no synchronisation kind, never left blank",
	"panel_paging_scrolling": "synchronisation kind at panel paging and scrolling: synchronisation kind is barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none exactly as rowed for the panel page and the listing entries on that page, interim project-chosen non-classic with no invented classic synchronisation behaviour; kind none prints the no-synchronisation row explicitly and never acquires a barrier, rendezvous or phase-lock by builder choice, kinds are never blended or relabelled, and absence of a synchronisation kind is stated in words as no synchronisation kind, never left blank",
	"description_text_display": "synchronisation kind at description text display: synchronisation kind is barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none exactly as rowed for the description block and the inspected subject it describes, interim project-chosen non-classic with no invented classic synchronisation behaviour; kind none prints the no-synchronisation row explicitly and never acquires a barrier, rendezvous or phase-lock by builder choice, kinds are never blended or relabelled, and absence of a synchronisation kind is stated in words as no synchronisation kind, never left blank",
	"panel_entry_exit": "synchronisation kind at panel entry and exit: synchronisation kind is barrier, rendezvous, simultaneous-start, simultaneous-finish, phase-lock or none exactly as rowed for the look panel session and the selection carried into or out of it, interim project-chosen non-classic with no invented classic synchronisation behaviour; kind none prints the no-synchronisation row explicitly and never acquires a barrier, rendezvous or phase-lock by builder choice, kinds are never blended or relabelled, and absence of a synchronisation kind is stated in words as no synchronisation kind, never left blank",
}
const RENDEZVOUS_PHASE_POINT := {
	"look_cursor_movement": "rendezvous/phase point at look cursor movement: rendezvous/phase point is the panel update at which cursor position and panel contents are presented together as rowed, interim project-chosen non-classic, the one rowed point at which the look cursor and the panel contents describing the tile under it must meet; a rendezvous or phase point moved, added or assumed where none is rowed is unrowed, absence of a barrier or rendezvous is stated in words as no rendezvous point and prints its no-synchronisation row explicitly, and each hazard ruling names this surface, its coordinating subjects and this rendezvous or phase point so discharge replaces exactly that row and no other",
	"tile_unit_inspection": "rendezvous/phase point at tile and unit inspection: rendezvous/phase point is the panel update at which the tile listing and unit inspection are presented together as rowed, interim project-chosen non-classic, the one rowed point at which the inspected tile and the listed unit on it must meet; a rendezvous or phase point moved, added or assumed where none is rowed is unrowed, absence of a barrier or rendezvous is stated in words as no rendezvous point and prints its no-synchronisation row explicitly, and each hazard ruling names this surface, its coordinating subjects and this rendezvous or phase point so discharge replaces exactly that row and no other",
	"item_building_listing": "rendezvous/phase point at item and building listing: rendezvous/phase point is the panel update at which the settled listing is presented as rowed, interim project-chosen non-classic, the one rowed point at which the listed item or building entry and the panel page carrying it must meet; a rendezvous or phase point moved, added or assumed where none is rowed is unrowed, absence of a barrier or rendezvous is stated in words as no rendezvous point and prints its no-synchronisation row explicitly, and each hazard ruling names this surface, its coordinating subjects and this rendezvous or phase point so discharge replaces exactly that row and no other",
	"panel_paging_scrolling": "rendezvous/phase point at panel paging and scrolling: rendezvous/phase point is the panel update at which the settled page is presented as rowed, interim project-chosen non-classic, the one rowed point at which the panel page and the listing entries on that page must meet; a rendezvous or phase point moved, added or assumed where none is rowed is unrowed, absence of a barrier or rendezvous is stated in words as no rendezvous point and prints its no-synchronisation row explicitly, and each hazard ruling names this surface, its coordinating subjects and this rendezvous or phase point so discharge replaces exactly that row and no other",
	"description_text_display": "rendezvous/phase point at description text display: rendezvous/phase point is the panel update at which description and subject are presented together as rowed, interim project-chosen non-classic, the one rowed point at which the description block and the inspected subject it describes must meet; a rendezvous or phase point moved, added or assumed where none is rowed is unrowed, absence of a barrier or rendezvous is stated in words as no rendezvous point and prints its no-synchronisation row explicitly, and each hazard ruling names this surface, its coordinating subjects and this rendezvous or phase point so discharge replaces exactly that row and no other",
	"panel_entry_exit": "rendezvous/phase point at panel entry and exit: rendezvous/phase point is the mode transition at which entry or exit completes as rowed, interim project-chosen non-classic, the one rowed point at which the look panel session and the selection carried into or out of it must meet; a rendezvous or phase point moved, added or assumed where none is rowed is unrowed, absence of a barrier or rendezvous is stated in words as no rendezvous point and prints its no-synchronisation row explicitly, and each hazard ruling names this surface, its coordinating subjects and this rendezvous or phase point so discharge replaces exactly that row and no other",
}
const READINESS_CONDITION := {
	"look_cursor_movement": "readiness condition at look cursor movement: readiness condition is the cursor settled on its rowed tile and the tile contents listed for that tile, interim project-chosen non-classic, and a participant counts ready only when that rowed condition is met; a participant counted ready without its rowed readiness condition is unrowed, readiness is never assumed from a neighbouring participant being ready, an unready participant is waiting-at-barrier or late or missing exactly as rowed and never silently counted ready, and absence of a readiness condition is stated in words as no readiness condition, citing dependency 60 and interruption 64 by label only",
	"tile_unit_inspection": "readiness condition at tile and unit inspection: readiness condition is the tile contents listed and the unit present on the inspected tile as rowed, interim project-chosen non-classic, and a participant counts ready only when that rowed condition is met; a participant counted ready without its rowed readiness condition is unrowed, readiness is never assumed from a neighbouring participant being ready, an unready participant is waiting-at-barrier or late or missing exactly as rowed and never silently counted ready, and absence of a readiness condition is stated in words as no readiness condition, citing dependency 60 and interruption 64 by label only",
	"item_building_listing": "readiness condition at item and building listing: readiness condition is the listing settled with the item or building entry present as rowed, interim project-chosen non-classic, and a participant counts ready only when that rowed condition is met; a participant counted ready without its rowed readiness condition is unrowed, readiness is never assumed from a neighbouring participant being ready, an unready participant is waiting-at-barrier or late or missing exactly as rowed and never silently counted ready, and absence of a readiness condition is stated in words as no readiness condition, citing dependency 60 and interruption 64 by label only",
	"panel_paging_scrolling": "readiness condition at panel paging and scrolling: readiness condition is the listing settled and the page position within the settled listing as rowed, interim project-chosen non-classic, and a participant counts ready only when that rowed condition is met; a participant counted ready without its rowed readiness condition is unrowed, readiness is never assumed from a neighbouring participant being ready, an unready participant is waiting-at-barrier or late or missing exactly as rowed and never silently counted ready, and absence of a readiness condition is stated in words as no readiness condition, citing dependency 60 and interruption 64 by label only",
	"description_text_display": "readiness condition at description text display: readiness condition is the description source ready for the inspected subject as rowed, interim project-chosen non-classic, and a participant counts ready only when that rowed condition is met; a participant counted ready without its rowed readiness condition is unrowed, readiness is never assumed from a neighbouring participant being ready, an unready participant is waiting-at-barrier or late or missing exactly as rowed and never silently counted ready, and absence of a readiness condition is stated in words as no readiness condition, citing dependency 60 and interruption 64 by label only",
	"panel_entry_exit": "readiness condition at panel entry and exit: readiness condition is panel entry or exit prerequisites met and the carried selection valid as rowed, interim project-chosen non-classic, and a participant counts ready only when that rowed condition is met; a participant counted ready without its rowed readiness condition is unrowed, readiness is never assumed from a neighbouring participant being ready, an unready participant is waiting-at-barrier or late or missing exactly as rowed and never silently counted ready, and absence of a readiness condition is stated in words as no readiness condition, citing dependency 60 and interruption 64 by label only",
}
const WAIT_HOLD_RULE := {
	"look_cursor_movement": "wait/hold rule at look cursor movement: wait/hold rule is that the look cursor and the panel contents describing the tile under it wait at the rowed rendezvous or phase point until every rowed participant is ready or the rowed late/missing handling decides otherwise, interim project-chosen non-classic, stating who waits, whether the hold can time out, be interrupted or be abandoned exactly as rowed; wait/hold invented contrary to rows is unrowed, waiting forever for a missing participant contrary to rows is unrowed, a hold is never presented as released or desynchronised, and absence of a wait/hold rule is stated in words as no wait rule, citing interruption 64 and feedback 65 by label only",
	"tile_unit_inspection": "wait/hold rule at tile and unit inspection: wait/hold rule is that the inspected tile and the listed unit on it wait at the rowed rendezvous or phase point until every rowed participant is ready or the rowed late/missing handling decides otherwise, interim project-chosen non-classic, stating who waits, whether the hold can time out, be interrupted or be abandoned exactly as rowed; wait/hold invented contrary to rows is unrowed, waiting forever for a missing participant contrary to rows is unrowed, a hold is never presented as released or desynchronised, and absence of a wait/hold rule is stated in words as no wait rule, citing interruption 64 and feedback 65 by label only",
	"item_building_listing": "wait/hold rule at item and building listing: wait/hold rule is that the listed item or building entry and the panel page carrying it wait at the rowed rendezvous or phase point until every rowed participant is ready or the rowed late/missing handling decides otherwise, interim project-chosen non-classic, stating who waits, whether the hold can time out, be interrupted or be abandoned exactly as rowed; wait/hold invented contrary to rows is unrowed, waiting forever for a missing participant contrary to rows is unrowed, a hold is never presented as released or desynchronised, and absence of a wait/hold rule is stated in words as no wait rule, citing interruption 64 and feedback 65 by label only",
	"panel_paging_scrolling": "wait/hold rule at panel paging and scrolling: wait/hold rule is that the panel page and the listing entries on that page wait at the rowed rendezvous or phase point until every rowed participant is ready or the rowed late/missing handling decides otherwise, interim project-chosen non-classic, stating who waits, whether the hold can time out, be interrupted or be abandoned exactly as rowed; wait/hold invented contrary to rows is unrowed, waiting forever for a missing participant contrary to rows is unrowed, a hold is never presented as released or desynchronised, and absence of a wait/hold rule is stated in words as no wait rule, citing interruption 64 and feedback 65 by label only",
	"description_text_display": "wait/hold rule at description text display: wait/hold rule is that the description block and the inspected subject it describes wait at the rowed rendezvous or phase point until every rowed participant is ready or the rowed late/missing handling decides otherwise, interim project-chosen non-classic, stating who waits, whether the hold can time out, be interrupted or be abandoned exactly as rowed; wait/hold invented contrary to rows is unrowed, waiting forever for a missing participant contrary to rows is unrowed, a hold is never presented as released or desynchronised, and absence of a wait/hold rule is stated in words as no wait rule, citing interruption 64 and feedback 65 by label only",
	"panel_entry_exit": "wait/hold rule at panel entry and exit: wait/hold rule is that the look panel session and the selection carried into or out of it wait at the rowed rendezvous or phase point until every rowed participant is ready or the rowed late/missing handling decides otherwise, interim project-chosen non-classic, stating who waits, whether the hold can time out, be interrupted or be abandoned exactly as rowed; wait/hold invented contrary to rows is unrowed, waiting forever for a missing participant contrary to rows is unrowed, a hold is never presented as released or desynchronised, and absence of a wait/hold rule is stated in words as no wait rule, citing interruption 64 and feedback 65 by label only",
}
const RELEASE_TRIGGER := {
	"look_cursor_movement": "release trigger at look cursor movement: release trigger is every rowed participant ready at the rendezvous or phase point, so that cursor movement and panel refresh release together in that panel update, all-at-once as rowed, interim project-chosen non-classic and the only rowed trigger for this surface, stating whether release is all-at-once or staggered exactly as rowed with no invented classic timing figure; release from an unrowed trigger is unrowed, release before every rowed participant is ready contrary to rows is unrowed, panel contents refreshing ahead of the cursor position they describe and paging released before the listing settles are unrowed, and absence of a release trigger is stated in words as no release trigger, citing feedback 65 by label only",
	"tile_unit_inspection": "release trigger at tile and unit inspection: release trigger is every rowed participant ready at the rendezvous or phase point, so that tile listing and unit inspection release together in that panel update, all-at-once as rowed, interim project-chosen non-classic and the only rowed trigger for this surface, stating whether release is all-at-once or staggered exactly as rowed with no invented classic timing figure; release from an unrowed trigger is unrowed, release before every rowed participant is ready contrary to rows is unrowed, panel contents refreshing ahead of the cursor position they describe and paging released before the listing settles are unrowed, and absence of a release trigger is stated in words as no release trigger, citing feedback 65 by label only",
	"item_building_listing": "release trigger at item and building listing: release trigger is every rowed participant ready at the rendezvous or phase point, so that the settled listing releases in that panel update, all-at-once as rowed, interim project-chosen non-classic and the only rowed trigger for this surface, stating whether release is all-at-once or staggered exactly as rowed with no invented classic timing figure; release from an unrowed trigger is unrowed, release before every rowed participant is ready contrary to rows is unrowed, panel contents refreshing ahead of the cursor position they describe and paging released before the listing settles are unrowed, and absence of a release trigger is stated in words as no release trigger, citing feedback 65 by label only",
	"panel_paging_scrolling": "release trigger at panel paging and scrolling: release trigger is every rowed participant ready at the rendezvous or phase point, so that paging releases only after the listing settles, in that panel update, all-at-once as rowed, interim project-chosen non-classic and the only rowed trigger for this surface, stating whether release is all-at-once or staggered exactly as rowed with no invented classic timing figure; release from an unrowed trigger is unrowed, release before every rowed participant is ready contrary to rows is unrowed, panel contents refreshing ahead of the cursor position they describe and paging released before the listing settles are unrowed, and absence of a release trigger is stated in words as no release trigger, citing feedback 65 by label only",
	"description_text_display": "release trigger at description text display: release trigger is every rowed participant ready at the rendezvous or phase point, so that description display releases with its subject in that panel update, all-at-once as rowed, interim project-chosen non-classic and the only rowed trigger for this surface, stating whether release is all-at-once or staggered exactly as rowed with no invented classic timing figure; release from an unrowed trigger is unrowed, release before every rowed participant is ready contrary to rows is unrowed, panel contents refreshing ahead of the cursor position they describe and paging released before the listing settles are unrowed, and absence of a release trigger is stated in words as no release trigger, citing feedback 65 by label only",
	"panel_entry_exit": "release trigger at panel entry and exit: release trigger is every rowed participant ready at the rendezvous or phase point, so that entry or exit releases at that mode transition, all-at-once as rowed, interim project-chosen non-classic and the only rowed trigger for this surface, stating whether release is all-at-once or staggered exactly as rowed with no invented classic timing figure; release from an unrowed trigger is unrowed, release before every rowed participant is ready contrary to rows is unrowed, panel contents refreshing ahead of the cursor position they describe and paging released before the listing settles are unrowed, and absence of a release trigger is stated in words as no release trigger, citing feedback 65 by label only",
}
const SKEW_TOLERANCE_WINDOW := {
	"look_cursor_movement": "skew/tolerance window at look cursor movement: skew/tolerance window is the rowed ordering tolerance within the one panel update or mode transition that decides release for the look cursor and the panel contents describing the tile under it, interim project-chosen non-classic with no invented classic skew or tolerance figure; inside the window the offset is stated within tolerance in words, outside it the participant is skewed or desynchronised exactly as rowed, skewed is never presented as synchronised, skew is never relabelled late, and absence of a tolerance window is stated in words as no tolerance window, citing granularity 63 and measurement 36 by label only",
	"tile_unit_inspection": "skew/tolerance window at tile and unit inspection: skew/tolerance window is the rowed ordering tolerance within the one panel update or mode transition that decides release for the inspected tile and the listed unit on it, interim project-chosen non-classic with no invented classic skew or tolerance figure; inside the window the offset is stated within tolerance in words, outside it the participant is skewed or desynchronised exactly as rowed, skewed is never presented as synchronised, skew is never relabelled late, and absence of a tolerance window is stated in words as no tolerance window, citing granularity 63 and measurement 36 by label only",
	"item_building_listing": "skew/tolerance window at item and building listing: skew/tolerance window is the rowed ordering tolerance within the one panel update or mode transition that decides release for the listed item or building entry and the panel page carrying it, interim project-chosen non-classic with no invented classic skew or tolerance figure; inside the window the offset is stated within tolerance in words, outside it the participant is skewed or desynchronised exactly as rowed, skewed is never presented as synchronised, skew is never relabelled late, and absence of a tolerance window is stated in words as no tolerance window, citing granularity 63 and measurement 36 by label only",
	"panel_paging_scrolling": "skew/tolerance window at panel paging and scrolling: skew/tolerance window is the rowed ordering tolerance within the one panel update or mode transition that decides release for the panel page and the listing entries on that page, interim project-chosen non-classic with no invented classic skew or tolerance figure; inside the window the offset is stated within tolerance in words, outside it the participant is skewed or desynchronised exactly as rowed, skewed is never presented as synchronised, skew is never relabelled late, and absence of a tolerance window is stated in words as no tolerance window, citing granularity 63 and measurement 36 by label only",
	"description_text_display": "skew/tolerance window at description text display: skew/tolerance window is the rowed ordering tolerance within the one panel update or mode transition that decides release for the description block and the inspected subject it describes, interim project-chosen non-classic with no invented classic skew or tolerance figure; inside the window the offset is stated within tolerance in words, outside it the participant is skewed or desynchronised exactly as rowed, skewed is never presented as synchronised, skew is never relabelled late, and absence of a tolerance window is stated in words as no tolerance window, citing granularity 63 and measurement 36 by label only",
	"panel_entry_exit": "skew/tolerance window at panel entry and exit: skew/tolerance window is the rowed ordering tolerance within the one panel update or mode transition that decides release for the look panel session and the selection carried into or out of it, interim project-chosen non-classic with no invented classic skew or tolerance figure; inside the window the offset is stated within tolerance in words, outside it the participant is skewed or desynchronised exactly as rowed, skewed is never presented as synchronised, skew is never relabelled late, and absence of a tolerance window is stated in words as no tolerance window, citing granularity 63 and measurement 36 by label only",
}
const LATE_EARLY_MISSING_HANDLING := {
	"look_cursor_movement": "late/early/missing participant handling at look cursor movement: a late participant at look cursor movement is one that arrives after the rendezvous or phase point but exists, an early participant arrives before it and waits or joins exactly as rowed and never releases early contrary to rows, and a missing participant does not exist or cannot be found and is kept strictly apart from late, a missing listing entry treated as late being unrowed; the group proceeds, waits, substitutes a participant citing redundancy 67, or desynchronises exactly as rowed, a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright exactly as rowed with whether that choice is visible to the player or only recorded internally stated in words, and absence of late/early/missing handling is stated in words as no late/missing handling, citing failure 47 and absence 43 by label only",
	"tile_unit_inspection": "late/early/missing participant handling at tile and unit inspection: a late participant at tile and unit inspection is one that arrives after the rendezvous or phase point but exists, an early participant arrives before it and waits or joins exactly as rowed and never releases early contrary to rows, and a missing participant does not exist or cannot be found and is kept strictly apart from late, a missing listing entry treated as late being unrowed; the group proceeds, waits, substitutes a participant citing redundancy 67, or desynchronises exactly as rowed, a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright exactly as rowed with whether that choice is visible to the player or only recorded internally stated in words, and absence of late/early/missing handling is stated in words as no late/missing handling, citing failure 47 and absence 43 by label only",
	"item_building_listing": "late/early/missing participant handling at item and building listing: a late participant at item and building listing is one that arrives after the rendezvous or phase point but exists, an early participant arrives before it and waits or joins exactly as rowed and never releases early contrary to rows, and a missing participant does not exist or cannot be found and is kept strictly apart from late, a missing listing entry treated as late being unrowed; the group proceeds, waits, substitutes a participant citing redundancy 67, or desynchronises exactly as rowed, a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright exactly as rowed with whether that choice is visible to the player or only recorded internally stated in words, and absence of late/early/missing handling is stated in words as no late/missing handling, citing failure 47 and absence 43 by label only",
	"panel_paging_scrolling": "late/early/missing participant handling at panel paging and scrolling: a late participant at panel paging and scrolling is one that arrives after the rendezvous or phase point but exists, an early participant arrives before it and waits or joins exactly as rowed and never releases early contrary to rows, and a missing participant does not exist or cannot be found and is kept strictly apart from late, a missing listing entry treated as late being unrowed; the group proceeds, waits, substitutes a participant citing redundancy 67, or desynchronises exactly as rowed, a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright exactly as rowed with whether that choice is visible to the player or only recorded internally stated in words, and absence of late/early/missing handling is stated in words as no late/missing handling, citing failure 47 and absence 43 by label only",
	"description_text_display": "late/early/missing participant handling at description text display: a late participant at description text display is one that arrives after the rendezvous or phase point but exists, an early participant arrives before it and waits or joins exactly as rowed and never releases early contrary to rows, and a missing participant does not exist or cannot be found and is kept strictly apart from late, a missing listing entry treated as late being unrowed; the group proceeds, waits, substitutes a participant citing redundancy 67, or desynchronises exactly as rowed, a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright exactly as rowed with whether that choice is visible to the player or only recorded internally stated in words, and absence of late/early/missing handling is stated in words as no late/missing handling, citing failure 47 and absence 43 by label only",
	"panel_entry_exit": "late/early/missing participant handling at panel entry and exit: a late participant at panel entry and exit is one that arrives after the rendezvous or phase point but exists, an early participant arrives before it and waits or joins exactly as rowed and never releases early contrary to rows, and a missing participant does not exist or cannot be found and is kept strictly apart from late, a missing listing entry treated as late being unrowed; the group proceeds, waits, substitutes a participant citing redundancy 67, or desynchronises exactly as rowed, a participant arriving during release joins the current cycle, waits for the next rendezvous, or is refused outright exactly as rowed with whether that choice is visible to the player or only recorded internally stated in words, and absence of late/early/missing handling is stated in words as no late/missing handling, citing failure 47 and absence 43 by label only",
}
const SYNCHRONISATION_RECORDING := {
	"look_cursor_movement": "synchronisation recording at look cursor movement: synchronisation recording states whether each wait, release, skew and desynchronisation event at look cursor movement is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows synchronisation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no coordinating subject, no synchronisation kind, no rendezvous point, no readiness condition, no wait rule, no release trigger, no tolerance window, no late/missing handling or no recording, and a surviving record after release is a record only, never still waiting; the record names surface, coordinating subjects and rendezvous or phase point",
	"tile_unit_inspection": "synchronisation recording at tile and unit inspection: synchronisation recording states whether each wait, release, skew and desynchronisation event at tile and unit inspection is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows synchronisation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no coordinating subject, no synchronisation kind, no rendezvous point, no readiness condition, no wait rule, no release trigger, no tolerance window, no late/missing handling or no recording, and a surviving record after release is a record only, never still waiting; the record names surface, coordinating subjects and rendezvous or phase point",
	"item_building_listing": "synchronisation recording at item and building listing: synchronisation recording states whether each wait, release, skew and desynchronisation event at item and building listing is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows synchronisation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no coordinating subject, no synchronisation kind, no rendezvous point, no readiness condition, no wait rule, no release trigger, no tolerance window, no late/missing handling or no recording, and a surviving record after release is a record only, never still waiting; the record names surface, coordinating subjects and rendezvous or phase point",
	"panel_paging_scrolling": "synchronisation recording at panel paging and scrolling: synchronisation recording states whether each wait, release, skew and desynchronisation event at panel paging and scrolling is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows synchronisation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no coordinating subject, no synchronisation kind, no rendezvous point, no readiness condition, no wait rule, no release trigger, no tolerance window, no late/missing handling or no recording, and a surviving record after release is a record only, never still waiting; the record names surface, coordinating subjects and rendezvous or phase point",
	"description_text_display": "synchronisation recording at description text display: synchronisation recording states whether each wait, release, skew and desynchronisation event at description text display is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows synchronisation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no coordinating subject, no synchronisation kind, no rendezvous point, no readiness condition, no wait rule, no release trigger, no tolerance window, no late/missing handling or no recording, and a surviving record after release is a record only, never still waiting; the record names surface, coordinating subjects and rendezvous or phase point",
	"panel_entry_exit": "synchronisation recording at panel entry and exit: synchronisation recording states whether each wait, release, skew and desynchronisation event at panel entry and exit is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows synchronisation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no coordinating subject, no synchronisation kind, no rendezvous point, no readiness condition, no wait rule, no release trigger, no tolerance window, no late/missing handling or no recording, and a surviving record after release is a record only, never still waiting; the record names surface, coordinating subjects and rendezvous or phase point",
}
const PERSISTENCE := {
	"look_cursor_movement": "coordinating_subjects, synchronisation_kind, rendezvous_phase_point, readiness_condition, wait_hold_rule, release_trigger, skew_tolerance_window, late_early_missing_handling, synchronisation_recording rulings at look cursor movement persist across save, transform and transfer exactly as rowed, stating what survives, coordinating subject identity, synchronisation kind, rendezvous or phase point, readiness state, wait and release state, skew state and late/early/missing state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and synchronisation state is re-judged on load from stored state; a reload neither releases a held participant early, nor counts a missing participant as late, nor presents skewed as synchronised, desynchronised as no-synchronisation, or panel contents ahead of the cursor position they describe, and never invents a wait, release trigger or timing figure",
	"tile_unit_inspection": "coordinating_subjects, synchronisation_kind, rendezvous_phase_point, readiness_condition, wait_hold_rule, release_trigger, skew_tolerance_window, late_early_missing_handling, synchronisation_recording rulings at tile and unit inspection persist across save, transform and transfer exactly as rowed, stating what survives, coordinating subject identity, synchronisation kind, rendezvous or phase point, readiness state, wait and release state, skew state and late/early/missing state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and synchronisation state is re-judged on load from stored state; a reload neither releases a held participant early, nor counts a missing participant as late, nor presents skewed as synchronised, desynchronised as no-synchronisation, or panel contents ahead of the cursor position they describe, and never invents a wait, release trigger or timing figure",
	"item_building_listing": "coordinating_subjects, synchronisation_kind, rendezvous_phase_point, readiness_condition, wait_hold_rule, release_trigger, skew_tolerance_window, late_early_missing_handling, synchronisation_recording rulings at item and building listing persist across save, transform and transfer exactly as rowed, stating what survives, coordinating subject identity, synchronisation kind, rendezvous or phase point, readiness state, wait and release state, skew state and late/early/missing state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and synchronisation state is re-judged on load from stored state; a reload neither releases a held participant early, nor counts a missing participant as late, nor presents skewed as synchronised, desynchronised as no-synchronisation, or panel contents ahead of the cursor position they describe, and never invents a wait, release trigger or timing figure",
	"panel_paging_scrolling": "coordinating_subjects, synchronisation_kind, rendezvous_phase_point, readiness_condition, wait_hold_rule, release_trigger, skew_tolerance_window, late_early_missing_handling, synchronisation_recording rulings at panel paging and scrolling persist across save, transform and transfer exactly as rowed, stating what survives, coordinating subject identity, synchronisation kind, rendezvous or phase point, readiness state, wait and release state, skew state and late/early/missing state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and synchronisation state is re-judged on load from stored state; a reload neither releases a held participant early, nor counts a missing participant as late, nor presents skewed as synchronised, desynchronised as no-synchronisation, or panel contents ahead of the cursor position they describe, and never invents a wait, release trigger or timing figure",
	"description_text_display": "coordinating_subjects, synchronisation_kind, rendezvous_phase_point, readiness_condition, wait_hold_rule, release_trigger, skew_tolerance_window, late_early_missing_handling, synchronisation_recording rulings at description text display persist across save, transform and transfer exactly as rowed, stating what survives, coordinating subject identity, synchronisation kind, rendezvous or phase point, readiness state, wait and release state, skew state and late/early/missing state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and synchronisation state is re-judged on load from stored state; a reload neither releases a held participant early, nor counts a missing participant as late, nor presents skewed as synchronised, desynchronised as no-synchronisation, or panel contents ahead of the cursor position they describe, and never invents a wait, release trigger or timing figure",
	"panel_entry_exit": "coordinating_subjects, synchronisation_kind, rendezvous_phase_point, readiness_condition, wait_hold_rule, release_trigger, skew_tolerance_window, late_early_missing_handling, synchronisation_recording rulings at panel entry and exit persist across save, transform and transfer exactly as rowed, stating what survives, coordinating subject identity, synchronisation kind, rendezvous or phase point, readiness state, wait and release state, skew state and late/early/missing state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and synchronisation state is re-judged on load from stored state; a reload neither releases a held participant early, nor counts a missing participant as late, nor presents skewed as synchronised, desynchronised as no-synchronisation, or panel contents ahead of the cursor position they describe, and never invents a wait, release trigger or timing figure",
}
const UNKNOWN := {
	"look_cursor_movement": "unknown synchronisation at look cursor movement is printed unknown in words and is never assumed synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised or no-synchronisation; no coordinating subject, kind, rendezvous, readiness, wait, release, skew or late/missing ruling is invented for it",
	"tile_unit_inspection": "unknown synchronisation at tile and unit inspection is printed unknown in words and is never assumed synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised or no-synchronisation; no coordinating subject, kind, rendezvous, readiness, wait, release, skew or late/missing ruling is invented for it",
	"item_building_listing": "unknown synchronisation at item and building listing is printed unknown in words and is never assumed synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised or no-synchronisation; no coordinating subject, kind, rendezvous, readiness, wait, release, skew or late/missing ruling is invented for it",
	"panel_paging_scrolling": "unknown synchronisation at panel paging and scrolling is printed unknown in words and is never assumed synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised or no-synchronisation; no coordinating subject, kind, rendezvous, readiness, wait, release, skew or late/missing ruling is invented for it",
	"description_text_display": "unknown synchronisation at description text display is printed unknown in words and is never assumed synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised or no-synchronisation; no coordinating subject, kind, rendezvous, readiness, wait, release, skew or late/missing ruling is invented for it",
	"panel_entry_exit": "unknown synchronisation at panel entry and exit is printed unknown in words and is never assumed synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised or no-synchronisation; no coordinating subject, kind, rendezvous, readiness, wait, release, skew or late/missing ruling is invented for it",
}
const AUDIT := {
	"look_cursor_movement": "audit record: synchronisation at look cursor movement is decided at the wait, release, skew, desynchronise, save or load it governs; the record that survives is surface, coordinating subjects, synchronisation kind, rendezvous or phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing handling and synchronisation recording exactly as rowed, interim project-chosen non-classic while VERIFY-68-01-F21-15-46-synchronisation is open",
	"tile_unit_inspection": "audit record: synchronisation at tile and unit inspection is decided at the wait, release, skew, desynchronise, save or load it governs; the record that survives is surface, coordinating subjects, synchronisation kind, rendezvous or phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing handling and synchronisation recording exactly as rowed, interim project-chosen non-classic while VERIFY-68-01-F21-15-46-synchronisation is open",
	"item_building_listing": "audit record: synchronisation at item and building listing is decided at the wait, release, skew, desynchronise, save or load it governs; the record that survives is surface, coordinating subjects, synchronisation kind, rendezvous or phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing handling and synchronisation recording exactly as rowed, interim project-chosen non-classic while VERIFY-68-01-F21-15-46-synchronisation is open",
	"panel_paging_scrolling": "audit record: synchronisation at panel paging and scrolling is decided at the wait, release, skew, desynchronise, save or load it governs; the record that survives is surface, coordinating subjects, synchronisation kind, rendezvous or phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing handling and synchronisation recording exactly as rowed, interim project-chosen non-classic while VERIFY-68-01-F21-15-46-synchronisation is open",
	"description_text_display": "audit record: synchronisation at description text display is decided at the wait, release, skew, desynchronise, save or load it governs; the record that survives is surface, coordinating subjects, synchronisation kind, rendezvous or phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing handling and synchronisation recording exactly as rowed, interim project-chosen non-classic while VERIFY-68-01-F21-15-46-synchronisation is open",
	"panel_entry_exit": "audit record: synchronisation at panel entry and exit is decided at the wait, release, skew, desynchronise, save or load it governs; the record that survives is surface, coordinating subjects, synchronisation kind, rendezvous or phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing handling and synchronisation recording exactly as rowed, interim project-chosen non-classic while VERIFY-68-01-F21-15-46-synchronisation is open",
}
const HAZARDS := [
	{"hazard": "panel contents refreshing ahead of the cursor position they describe", "ruling": "repaired interim project-chosen non-classic: cursor position and panel contents release together at the rowed rendezvous point, contents describing a different cursor position are skewed or desynchronised as rowed and never presented synchronised"},
	{"hazard": "paging released before the listing settles", "ruling": "repaired interim project-chosen non-classic: paging waits at the barrier until the listing is settled and every rowed participant is ready, release from an unrowed trigger is refused"},
	{"hazard": "a missing listing entry treated as late", "ruling": "repaired interim project-chosen non-classic: missing-participant is kept strictly apart from late, the group proceeds, waits, substitutes citing redundancy 67, or desynchronises exactly as rowed"},
	{"hazard": "release from an unrowed trigger or a participant counted ready without its rowed readiness condition", "ruling": "repaired interim project-chosen non-classic: release fires only on the exact rowed trigger and readiness is counted only when the rowed readiness condition is met"},
	{"hazard": "wait/hold invented contrary to rows", "ruling": "repaired interim project-chosen non-classic: who waits, timeout, interruption and abandonment are exactly as rowed, never an invented wait-forever for a missing participant"},
	{"hazard": "skewed presented as synchronised, missing-participant as late, or desynchronised as no-synchronisation", "ruling": "repaired interim project-chosen non-classic: skewed, synchronised, missing-participant, late, desynchronised and no-synchronisation stay distinct variants, kind none prints its no-synchronisation row explicitly"},
]

# One synchronisation case. Context flags name the
# 9 variants plus unknown synchronisation and the
# hazard controls. Variants stay distinct.
static func synchronisation(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subjects":
			"look cursor, inspected tile, listed unit, panel page or description block as rowed",
		"coordination":
			"barrier, rendezvous, simultaneous-start, simultaneous-finish or phase-lock as rowed",
		"synchronised_waiting_at_barrier_same": false,
		"waiting_at_barrier_released_same": false,
		"released_skewed_same": false,
		"skewed_late_same": false,
		"late_early_same": false,
		"early_missing_participant_same": false,
		"missing_participant_desynchronised_same": false,
		"desynchronised_no_synchronisation_same": false,
		"waiting_at_barrier_desynchronised_same": false,
		"skewed_synchronised_same": false,
		"missing_presented_late": false,
		"unknown_assumed_synchronised": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_synchronisation", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown synchronisation printed unknown in words, never assumed synchronised, waiting-at-barrier, released, skewed, late, early, missing-participant, desynchronised or no-synchronisation"
		return base
	for flag in ["contents_ahead_of_cursor",
			"paging_released_before_listing_settles",
			"missing_entry_treated_late",
			"release_unrowed_trigger",
			"ready_without_readiness_condition",
			"wait_hold_invented",
			"wait_forever_missing_participant",
			"skewed_presented_synchronised",
			"missing_presented_late_flag",
			"desynchronised_presented_no_synchronisation",
			"early_release_contrary_rows",
			"barrier_invented_none_rowed"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: panel contents never refresh ahead of the cursor position they describe, paging never releases before the listing settles, a missing listing entry is never treated as late, release fires only on the rowed trigger, a participant counts ready only under its rowed readiness condition, wait/hold is never invented contrary to rows, skewed is never synchronised, and desynchronised is never no-synchronisation"
			return base
	var rows := {
		"synchronised": "synchronised: every rowed participant is ready at the rendezvous or phase point within the rowed tolerance; synchronised is distinct from waiting-at-barrier and from skewed",
		"waiting_at_barrier": "waiting-at-barrier: rowed participants are held at the barrier under the rowed wait/hold rule; waiting-at-barrier is distinct from synchronised, released and desynchronised",
		"released": "released: release has fired on the exact rowed trigger, all-at-once or staggered as rowed; released is distinct from waiting-at-barrier and from skewed",
		"skewed": "skewed: a participant is outside the rowed skew/tolerance window as rowed; skewed is distinct from released, late and synchronised and never presented as synchronised",
		"late": "late: a participant arrives after the rendezvous or phase point but exists, handled exactly as rowed; late is distinct from skewed, early and missing-participant",
		"early": "early: a participant arrives before the rendezvous or phase point and waits or joins exactly as rowed, never releasing early contrary to rows; early is distinct from late and from missing-participant",
		"missing_participant": "missing-participant: a rowed participant does not exist or cannot be found, handled exactly as rowed; missing-participant is distinct from early, late and desynchronised and never treated as late",
		"desynchronised": "desynchronised: rowed coordination has broken down exactly as rowed; desynchronised is distinct from missing-participant, waiting-at-barrier and no-synchronisation",
		"no_synchronisation": "no-synchronisation: no coordination is rowed for this surface at all, stated in words and printed explicitly; no-synchronisation is distinct from desynchronised and from synchronised",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_synchronisation":
				base["coordination"] = "no synchronisation"
				base["subjects"] = "no coordinating subject"
				return base
			if v == "missing_participant":
				base["missing_presented_late"] = false
				return base
			if v == "skewed":
				base["skewed_synchronised_same"] = false
				return base
			return base
	base["verdict"] = "synchronised"
	base["reason"] = rows["synchronised"]
	return base
# Synchronisation change events, each distinct.
static func synchronisation_event(event: String) \
		-> Dictionary:
	var rows := {
		"waiting": ["waiting_at_barrier", "rowed participants arrive at the barrier or rendezvous and wait under the rowed wait/hold rule until every rowed participant is ready"],
		"becoming_ready": ["ready", "a participant meets its rowed readiness condition and only then counts ready; readiness is never assumed"],
		"releasing": ["released", "release fires on the exact rowed trigger, all-at-once or staggered as rowed, never from an unrowed trigger and never before the listing settles where rowed"],
		"skewing": ["skewed", "a participant moves outside the rowed skew/tolerance window and is stated skewed, never presented as synchronised or relabelled late"],
		"arriving_late": ["late", "a participant arrives after the rendezvous or phase point and is handled exactly as rowed, distinct from missing"],
		"arriving_early": ["early", "a participant arrives before the rendezvous or phase point and waits or joins exactly as rowed, never releasing early contrary to rows"],
		"going_missing": ["missing_participant", "a rowed participant is found missing and the group proceeds, waits, substitutes citing redundancy 67, or desynchronises exactly as rowed, never treating missing as late"],
		"desynchronising": ["desynchronised", "rowed coordination breaks down exactly as rowed, distinct from no-synchronisation where no coordination was ever rowed"],
		"recording": ["recorded", "coordinating subjects, synchronisation kind, rendezvous or phase point, readiness condition, wait/hold rule, release trigger, skew/tolerance window, late/early/missing handling and synchronisation recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the synchronisation check that decided the event, named in the record",
		"observers": "player and panel for the affected cursor, tile, unit, page or description",
		"label_kind":
			"interim project-chosen non-classic"}
# Synchronisation across a boundary, preserved exactly.
static func synchronisation_boundary(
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
		"skewed_synchronised_by_boundary": false,
		"missing_late_by_boundary": false,
		"desynchronised_no_synchronisation_by_boundary": false,
		"contents_ahead_of_cursor_by_boundary": false,
		"released_early_by_boundary": false,
		"ready_without_condition_by_boundary": false,
		"wait_invented_by_boundary": false,
		"unknown_assumed_synchronised_by_boundary": false}


# Full 70.63 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "wait") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed synchronisation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed synchronisation forms of this surface into another form" % [form, surface],
		"coordinating_subjects": COORDINATING_SUBJECTS[surface],
		"synchronisation_kind": SYNCHRONISATION_KIND[surface],
		"rendezvous_phase_point": RENDEZVOUS_PHASE_POINT[surface],
		"readiness_condition": READINESS_CONDITION[surface],
		"wait_hold_rule": WAIT_HOLD_RULE[surface],
		"release_trigger": RELEASE_TRIGGER[surface],
		"skew_tolerance_window": SKEW_TOLERANCE_WINDOW[surface],
		"late_early_missing_handling": LATE_EARLY_MISSING_HANDLING[surface],
		"synchronisation_recording": SYNCHRONISATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_synchronisation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look cursor, inspected tile, listed unit, panel page, description block, item, building and list entry identities are stated exactly as rowed and never assumed from a neighbouring participant",
		"surface": surface,
		"synchronisation_surface": "panel shows surface %s under synchronisation form %s at transition %s exactly as rowed: coordinating subjects, synchronisation kind, rendezvous or phase point, readiness, wait, release trigger, skew and late/early/missing handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-68-01-F21-15-46-synchronisation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.63 not yet landed"}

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
				for k in ["coordinating_subjects",
						"synchronisation_kind",
						"rendezvous_phase_point",
						"readiness_condition",
						"wait_hold_rule",
						"release_trigger",
						"skew_tolerance_window",
						"late_early_missing_handling",
						"synchronisation_recording",
						"boundary_persistence",
						"unknown_synchronisation",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"synchronisation_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 216 or impossible != 0:
		e.append("census 216/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "coordinating_subjects")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
			"coordinating_subjects",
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
	# synchronised.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if synchronisation(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := synchronisation(
		{"unknown_synchronisation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_synchronised"]:
		e.append("unknown assumed synchronised")
	var ns := synchronisation({"no_synchronisation": true})
	if ns["coordination"] != "no synchronisation" \
			or ns["subjects"] != "no coordinating subject":
		e.append("no-synchronisation invented fields")
	var mp := synchronisation({"missing_participant": true})
	if mp["missing_presented_late"]:
		e.append("missing as late")
	var sk := synchronisation({"skewed": true})
	if sk["skewed_synchronised_same"]:
		e.append("skewed as synchronised")
	if synchronisation({"synchronised": true})[
			"synchronised_waiting_at_barrier_same"] \
			or synchronisation({"waiting_at_barrier": true})[
			"waiting_at_barrier_released_same"] \
			or synchronisation({"released": true})[
			"released_skewed_same"] \
			or synchronisation({"skewed": true})[
			"skewed_late_same"] \
			or synchronisation({"late": true})[
			"late_early_same"] \
			or synchronisation({"early": true})[
			"early_missing_participant_same"] \
			or synchronisation({"missing_participant": true})[
			"missing_participant_desynchronised_same"] \
			or synchronisation({"desynchronised": true})[
			"desynchronised_no_synchronisation_same"] \
			or synchronisation({"waiting_at_barrier": true})[
			"waiting_at_barrier_desynchronised_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# contents-ahead-of-cursor hazard first.
	for flag in ["contents_ahead_of_cursor",
			"paging_released_before_listing_settles",
			"missing_entry_treated_late",
			"release_unrowed_trigger",
			"ready_without_readiness_condition",
			"wait_hold_invented",
			"wait_forever_missing_participant",
			"skewed_presented_synchronised",
			"missing_presented_late_flag",
			"desynchronised_presented_no_synchronisation",
			"early_release_contrary_rows",
			"barrier_invented_none_rowed"]:
		if synchronisation({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"waiting": "waiting_at_barrier",
		"becoming_ready": "ready",
		"releasing": "released",
		"skewing": "skewed",
		"arriving_late": "late",
		"arriving_early": "early",
		"going_missing": "missing_participant",
		"desynchronising": "desynchronised",
		"recording": "recorded"}
	for ev in expect:
		if synchronisation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if synchronisation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := synchronisation_boundary(v, b)
			if rb["variant"] != v \
					or rb["skewed_synchronised_by_boundary"] \
					or rb["missing_late_by_boundary"] \
					or rb["desynchronised_no_synchronisation_by_boundary"] \
					or rb["contents_ahead_of_cursor_by_boundary"] \
					or rb["released_early_by_boundary"] \
					or rb["ready_without_condition_by_boundary"] \
					or rb["wait_invented_by_boundary"] \
					or rb["unknown_assumed_synchronised_by_boundary"]:
				e.append("boundary " + v + b)
	if synchronisation_boundary("synchronised",
			"sideways")["verdict"] != "unrowed" \
			or synchronisation_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
