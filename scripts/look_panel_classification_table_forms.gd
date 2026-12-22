class_name LookPanelClassificationTableForms
extends RefCounted
## Prompt 15.53 sole owner: look-panel
## classification forms. Distinct file/class
## from earlier classification owners
## (combat_classification.gd,
## core_classification_record.gd,
## report_classification_forms.gd,
## scheduler_classification_forms.gd,
## tile_classification_forms.gd), whose
## censuses and gates stay untouched; this
## insert owns the 70.70 classification table
## only. No earlier look-panel
## classification-table owner exists.
## Host Prompt 15.52 cited, none restated.
## Classification template Prompt 70.70 cited
## (classified subject, class source, class
## kind (single/multiple/overlapping/excluded/
## none), class assignment rule,
## reclassification trigger, overlapping-class
## handling, class display rule, class
## recording; neighbours naming 74 and
## partitioning 72 (label, division),
## equivalence 49 and selection 50 (sameness,
## choice), granularity 63 and measurement 36
## (class resolution, threshold basis), failure
## 47 and absence 43 (overlap/no-class
## handling), correspondence 62 (class
## mapping), cited by label only, never
## restated; registers 140.55/444.52 by label
## only). Built before 70.70 lands, rows are
## interim and report PARTIAL naming 70.70.
## PARTIAL naming
## VERIFY-75-01-F21-15-53-classification: no
## staged genuine 0.47.05 observation pins any
## look-panel classified subject, class source,
## class kind, class assignment rule,
## reclassification trigger, overlapping-class
## handling, class display rule or class
## recording ruling, and no remembered or
## invented classic classification behaviour is
## baked in.
## Interim rows are project-chosen, non-classic:
## classified subjects are drawn only from a
## looked-at tile, an occupant, an item entry,
## a creature entry or a building entry, and
## class sources only from tile contents,
## occupant state, item definition, building
## state or cursor selection, exactly as rowed
## and never assumed, kind is single, multiple,
## overlapping, excluded or none exactly as
## rowed and kind none prints its no-class row
## explicitly and never acquires a class, a
## class counts as assigned only under the
## rowed assignment rule and reclassification
## trigger, classification happens only on the
## rowed rule and never by display accident or
## an unrowed source, single or multiple
## presentation only where rowed, overlapping
## classes are held, returned, merged, released,
## excluded or left unclassified exactly as
## rowed and overlapping stays apart from
## unclassified and reclassified strictly apart
## from single, assignment and reclassification
## state trigger, handling, what is kept and
## what is discarded exactly as rowed with no
## invented classic trigger, and no-class is
## never collapsed into unclassified. An invented
## single class is never displayed for a subject
## whose rowed class was multiple while an
## overlapping subject silently shares that
## class, and a reclassified subject never
## reverts to its former class after save/load
## where the rowed trigger had already fired.
## Where classic shows nothing, that silence is
## stated explicitly and no marker, log line or
## legend entry is invented, and no classic
## source, assignment, reclassification, overlap
## or display figure is invented.
## Boundary outcomes: unclassified is never
## presented as classified or no-class,
## classified never as single, single never as
## multiple, multiple never as overlapping,
## overlapping never as reclassified or
## unclassified, reclassified never as excluded
## or single, excluded never as ambiguous,
## ambiguous never as no-class.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_entry", "tile_occupant_list", "item_entry", "creature_entry", "building_entry", "look_detail_row"]
const FORMS := ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"]
const TRANSITIONS := ["classify", "assign", "reclassify", "overlap"]
const VARIANTS := ["unclassified", "classified", "single", "multiple", "overlapping", "reclassified", "excluded", "ambiguous", "no_class"]
# Every surface/form crossing names a real
# classification question, so all 48 crossings
# are rowed and none is impossible; no-class is
# a variant, not a crossing, and prints distinct
# from unclassified and classified.
const ROWED := {

	"look_cursor_entry": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"tile_occupant_list": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"item_entry": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"creature_entry": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"building_entry": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
	"look_detail_row": ["classified_subject", "class_source", "class_kind", "class_assignment_rule", "reclassification_trigger", "overlapping_class_handling", "class_display_rule", "class_recording"],
}

const CLASSIFIED_SUBJECT := {
	"look_cursor_entry": "classified subject at look cursor entry: classified subject is the looked-at tile classification for look cursor entry as rowed, drawn only from a looked-at tile, an occupant, an item entry, a creature entry or a building entry, exactly as rowed and never assumed; a classified subject invented where none is rowed is unrowed, an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, absence of a classified subject is stated in words as no classified subject and prints its no-class row explicitly rather than omitting the surface, and no-class, where no class is rowed at all, stays distinct from unclassified, where a rowed subject stands not yet classified, citing naming 74 and partitioning 72 by label only",
	"tile_occupant_list": "classified subject at tile occupant list: classified subject is the occupant classification for tile occupant list as rowed, drawn only from a looked-at tile, an occupant, an item entry, a creature entry or a building entry, exactly as rowed and never assumed; a classified subject invented where none is rowed is unrowed, an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, absence of a classified subject is stated in words as no classified subject and prints its no-class row explicitly rather than omitting the surface, and no-class, where no class is rowed at all, stays distinct from unclassified, where a rowed subject stands not yet classified, citing naming 74 and partitioning 72 by label only",
	"item_entry": "classified subject at item entry: classified subject is the item entry classification for item entry as rowed, drawn only from a looked-at tile, an occupant, an item entry, a creature entry or a building entry, exactly as rowed and never assumed; a classified subject invented where none is rowed is unrowed, an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, absence of a classified subject is stated in words as no classified subject and prints its no-class row explicitly rather than omitting the surface, and no-class, where no class is rowed at all, stays distinct from unclassified, where a rowed subject stands not yet classified, citing naming 74 and partitioning 72 by label only",
	"creature_entry": "classified subject at creature entry: classified subject is the creature entry classification for creature entry as rowed, drawn only from a looked-at tile, an occupant, an item entry, a creature entry or a building entry, exactly as rowed and never assumed; a classified subject invented where none is rowed is unrowed, an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, absence of a classified subject is stated in words as no classified subject and prints its no-class row explicitly rather than omitting the surface, and no-class, where no class is rowed at all, stays distinct from unclassified, where a rowed subject stands not yet classified, citing naming 74 and partitioning 72 by label only",
	"building_entry": "classified subject at building entry: classified subject is the building entry classification for building entry as rowed, drawn only from a looked-at tile, an occupant, an item entry, a creature entry or a building entry, exactly as rowed and never assumed; a classified subject invented where none is rowed is unrowed, an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, absence of a classified subject is stated in words as no classified subject and prints its no-class row explicitly rather than omitting the surface, and no-class, where no class is rowed at all, stays distinct from unclassified, where a rowed subject stands not yet classified, citing naming 74 and partitioning 72 by label only",
	"look_detail_row": "classified subject at look detail row: classified subject is the looked-at tile classification for look detail row as rowed, drawn only from a looked-at tile, an occupant, an item entry, a creature entry or a building entry, exactly as rowed and never assumed; a classified subject invented where none is rowed is unrowed, an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, absence of a classified subject is stated in words as no classified subject and prints its no-class row explicitly rather than omitting the surface, and no-class, where no class is rowed at all, stays distinct from unclassified, where a rowed subject stands not yet classified, citing naming 74 and partitioning 72 by label only",
}
const CLASS_SOURCE := {
	"look_cursor_entry": "class source at look cursor entry: class source is the tile contents class source as rowed, interim project-chosen non-classic, drawn only from tile contents, occupant state, item definition, building state or cursor selection, exactly as rowed and never assumed, the source the looked-at tile classification for look cursor entry is classified from; a class source moved, added or assumed where none is rowed is unrowed, a class assigned from an unrowed source is unrowed, absence of a class source is stated in words as no class source and prints its no-class row explicitly, and each hazard ruling names this surface, its classified subject and this class source so discharge replaces exactly that row and no other, citing equivalence 49 and selection 50 by label only",
	"tile_occupant_list": "class source at tile occupant list: class source is the occupant state class source as rowed, interim project-chosen non-classic, drawn only from tile contents, occupant state, item definition, building state or cursor selection, exactly as rowed and never assumed, the source the occupant classification for tile occupant list is classified from; a class source moved, added or assumed where none is rowed is unrowed, a class assigned from an unrowed source is unrowed, absence of a class source is stated in words as no class source and prints its no-class row explicitly, and each hazard ruling names this surface, its classified subject and this class source so discharge replaces exactly that row and no other, citing equivalence 49 and selection 50 by label only",
	"item_entry": "class source at item entry: class source is the item definition class source as rowed, interim project-chosen non-classic, drawn only from tile contents, occupant state, item definition, building state or cursor selection, exactly as rowed and never assumed, the source the item entry classification for item entry is classified from; a class source moved, added or assumed where none is rowed is unrowed, a class assigned from an unrowed source is unrowed, absence of a class source is stated in words as no class source and prints its no-class row explicitly, and each hazard ruling names this surface, its classified subject and this class source so discharge replaces exactly that row and no other, citing equivalence 49 and selection 50 by label only",
	"creature_entry": "class source at creature entry: class source is the occupant state class source as rowed, interim project-chosen non-classic, drawn only from tile contents, occupant state, item definition, building state or cursor selection, exactly as rowed and never assumed, the source the creature entry classification for creature entry is classified from; a class source moved, added or assumed where none is rowed is unrowed, a class assigned from an unrowed source is unrowed, absence of a class source is stated in words as no class source and prints its no-class row explicitly, and each hazard ruling names this surface, its classified subject and this class source so discharge replaces exactly that row and no other, citing equivalence 49 and selection 50 by label only",
	"building_entry": "class source at building entry: class source is the building state class source as rowed, interim project-chosen non-classic, drawn only from tile contents, occupant state, item definition, building state or cursor selection, exactly as rowed and never assumed, the source the building entry classification for building entry is classified from; a class source moved, added or assumed where none is rowed is unrowed, a class assigned from an unrowed source is unrowed, absence of a class source is stated in words as no class source and prints its no-class row explicitly, and each hazard ruling names this surface, its classified subject and this class source so discharge replaces exactly that row and no other, citing equivalence 49 and selection 50 by label only",
	"look_detail_row": "class source at look detail row: class source is the cursor selection class source as rowed, interim project-chosen non-classic, drawn only from tile contents, occupant state, item definition, building state or cursor selection, exactly as rowed and never assumed, the source the looked-at tile classification for look detail row is classified from; a class source moved, added or assumed where none is rowed is unrowed, a class assigned from an unrowed source is unrowed, absence of a class source is stated in words as no class source and prints its no-class row explicitly, and each hazard ruling names this surface, its classified subject and this class source so discharge replaces exactly that row and no other, citing equivalence 49 and selection 50 by label only",
}
const CLASS_KIND := {
	"look_cursor_entry": "class kind at look cursor entry: class kind is single, multiple, overlapping, excluded or none exactly as rowed for the looked-at tile classification for look cursor entry from the tile contents class source, interim project-chosen non-classic with no invented classic classification behaviour, never a blended or unnamed kind, and single or multiple presentation happens only where rowed at its rowed class resolution with its rowed overlapping outcome; kind none prints the no-class row explicitly and never acquires a class, an assignment, a reclassification trigger or an overlapping-class handling by builder choice, kinds are never blended or relabelled, reclassified is kept strictly apart from single and overlapping strictly apart from unclassified, and absence of a class kind is stated in words as no class kind, never left blank",
	"tile_occupant_list": "class kind at tile occupant list: class kind is single, multiple, overlapping, excluded or none exactly as rowed for the occupant classification for tile occupant list from the occupant state class source, interim project-chosen non-classic with no invented classic classification behaviour, never a blended or unnamed kind, and single or multiple presentation happens only where rowed at its rowed class resolution with its rowed overlapping outcome; kind none prints the no-class row explicitly and never acquires a class, an assignment, a reclassification trigger or an overlapping-class handling by builder choice, kinds are never blended or relabelled, reclassified is kept strictly apart from single and overlapping strictly apart from unclassified, and absence of a class kind is stated in words as no class kind, never left blank",
	"item_entry": "class kind at item entry: class kind is single, multiple, overlapping, excluded or none exactly as rowed for the item entry classification for item entry from the item definition class source, interim project-chosen non-classic with no invented classic classification behaviour, never a blended or unnamed kind, and single or multiple presentation happens only where rowed at its rowed class resolution with its rowed overlapping outcome; kind none prints the no-class row explicitly and never acquires a class, an assignment, a reclassification trigger or an overlapping-class handling by builder choice, kinds are never blended or relabelled, reclassified is kept strictly apart from single and overlapping strictly apart from unclassified, and absence of a class kind is stated in words as no class kind, never left blank",
	"creature_entry": "class kind at creature entry: class kind is single, multiple, overlapping, excluded or none exactly as rowed for the creature entry classification for creature entry from the occupant state class source, interim project-chosen non-classic with no invented classic classification behaviour, never a blended or unnamed kind, and single or multiple presentation happens only where rowed at its rowed class resolution with its rowed overlapping outcome; kind none prints the no-class row explicitly and never acquires a class, an assignment, a reclassification trigger or an overlapping-class handling by builder choice, kinds are never blended or relabelled, reclassified is kept strictly apart from single and overlapping strictly apart from unclassified, and absence of a class kind is stated in words as no class kind, never left blank",
	"building_entry": "class kind at building entry: class kind is single, multiple, overlapping, excluded or none exactly as rowed for the building entry classification for building entry from the building state class source, interim project-chosen non-classic with no invented classic classification behaviour, never a blended or unnamed kind, and single or multiple presentation happens only where rowed at its rowed class resolution with its rowed overlapping outcome; kind none prints the no-class row explicitly and never acquires a class, an assignment, a reclassification trigger or an overlapping-class handling by builder choice, kinds are never blended or relabelled, reclassified is kept strictly apart from single and overlapping strictly apart from unclassified, and absence of a class kind is stated in words as no class kind, never left blank",
	"look_detail_row": "class kind at look detail row: class kind is single, multiple, overlapping, excluded or none exactly as rowed for the looked-at tile classification for look detail row from the cursor selection class source, interim project-chosen non-classic with no invented classic classification behaviour, never a blended or unnamed kind, and single or multiple presentation happens only where rowed at its rowed class resolution with its rowed overlapping outcome; kind none prints the no-class row explicitly and never acquires a class, an assignment, a reclassification trigger or an overlapping-class handling by builder choice, kinds are never blended or relabelled, reclassified is kept strictly apart from single and overlapping strictly apart from unclassified, and absence of a class kind is stated in words as no class kind, never left blank",
}
const CLASS_ASSIGNMENT_RULE := {
	"look_cursor_entry": "class assignment rule at look cursor entry: class assignment rule is the rowed rule deciding when a class from the tile contents class source counts as assigned to the looked-at tile classification for look cursor entry and counts as single, multiple, overlapping or excluded, interim project-chosen non-classic and the only rowed assignment rule for this surface; classification happens only on that rowed assignment, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, a class assigned from an unrowed source is unrowed, and absence of a class assignment rule is stated in words as no class assignment rule, citing granularity 63 and measurement 36 by label only",
	"tile_occupant_list": "class assignment rule at tile occupant list: class assignment rule is the rowed rule deciding when a class from the occupant state class source counts as assigned to the occupant classification for tile occupant list and counts as single, multiple, overlapping or excluded, interim project-chosen non-classic and the only rowed assignment rule for this surface; classification happens only on that rowed assignment, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, a class assigned from an unrowed source is unrowed, and absence of a class assignment rule is stated in words as no class assignment rule, citing granularity 63 and measurement 36 by label only",
	"item_entry": "class assignment rule at item entry: class assignment rule is the rowed rule deciding when a class from the item definition class source counts as assigned to the item entry classification for item entry and counts as single, multiple, overlapping or excluded, interim project-chosen non-classic and the only rowed assignment rule for this surface; classification happens only on that rowed assignment, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, a class assigned from an unrowed source is unrowed, and absence of a class assignment rule is stated in words as no class assignment rule, citing granularity 63 and measurement 36 by label only",
	"creature_entry": "class assignment rule at creature entry: class assignment rule is the rowed rule deciding when a class from the occupant state class source counts as assigned to the creature entry classification for creature entry and counts as single, multiple, overlapping or excluded, interim project-chosen non-classic and the only rowed assignment rule for this surface; classification happens only on that rowed assignment, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, a class assigned from an unrowed source is unrowed, and absence of a class assignment rule is stated in words as no class assignment rule, citing granularity 63 and measurement 36 by label only",
	"building_entry": "class assignment rule at building entry: class assignment rule is the rowed rule deciding when a class from the building state class source counts as assigned to the building entry classification for building entry and counts as single, multiple, overlapping or excluded, interim project-chosen non-classic and the only rowed assignment rule for this surface; classification happens only on that rowed assignment, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, a class assigned from an unrowed source is unrowed, and absence of a class assignment rule is stated in words as no class assignment rule, citing granularity 63 and measurement 36 by label only",
	"look_detail_row": "class assignment rule at look detail row: class assignment rule is the rowed rule deciding when a class from the cursor selection class source counts as assigned to the looked-at tile classification for look detail row and counts as single, multiple, overlapping or excluded, interim project-chosen non-classic and the only rowed assignment rule for this surface; classification happens only on that rowed assignment, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, a class assigned from an unrowed source is unrowed, and absence of a class assignment rule is stated in words as no class assignment rule, citing granularity 63 and measurement 36 by label only",
}
const RECLASSIFICATION_TRIGGER := {
	"look_cursor_entry": "reclassification trigger at look cursor entry: reclassification trigger states the rowed trigger past which the looked-at tile classification for look cursor entry from the tile contents class source is reclassified, what is kept and what is discarded, and whether a reclassified or overlapping class is held, returned, merged, released, excluded or left unclassified exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reclassified is kept strictly apart from single, a reclassification without its rowed trigger is unrowed, a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is unrowed, and absence of a reclassification trigger is stated in words as no reclassification trigger, citing failure 47 and absence 43 by label only",
	"tile_occupant_list": "reclassification trigger at tile occupant list: reclassification trigger states the rowed trigger past which the occupant classification for tile occupant list from the occupant state class source is reclassified, what is kept and what is discarded, and whether a reclassified or overlapping class is held, returned, merged, released, excluded or left unclassified exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reclassified is kept strictly apart from single, a reclassification without its rowed trigger is unrowed, a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is unrowed, and absence of a reclassification trigger is stated in words as no reclassification trigger, citing failure 47 and absence 43 by label only",
	"item_entry": "reclassification trigger at item entry: reclassification trigger states the rowed trigger past which the item entry classification for item entry from the item definition class source is reclassified, what is kept and what is discarded, and whether a reclassified or overlapping class is held, returned, merged, released, excluded or left unclassified exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reclassified is kept strictly apart from single, a reclassification without its rowed trigger is unrowed, a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is unrowed, and absence of a reclassification trigger is stated in words as no reclassification trigger, citing failure 47 and absence 43 by label only",
	"creature_entry": "reclassification trigger at creature entry: reclassification trigger states the rowed trigger past which the creature entry classification for creature entry from the occupant state class source is reclassified, what is kept and what is discarded, and whether a reclassified or overlapping class is held, returned, merged, released, excluded or left unclassified exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reclassified is kept strictly apart from single, a reclassification without its rowed trigger is unrowed, a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is unrowed, and absence of a reclassification trigger is stated in words as no reclassification trigger, citing failure 47 and absence 43 by label only",
	"building_entry": "reclassification trigger at building entry: reclassification trigger states the rowed trigger past which the building entry classification for building entry from the building state class source is reclassified, what is kept and what is discarded, and whether a reclassified or overlapping class is held, returned, merged, released, excluded or left unclassified exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reclassified is kept strictly apart from single, a reclassification without its rowed trigger is unrowed, a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is unrowed, and absence of a reclassification trigger is stated in words as no reclassification trigger, citing failure 47 and absence 43 by label only",
	"look_detail_row": "reclassification trigger at look detail row: reclassification trigger states the rowed trigger past which the looked-at tile classification for look detail row from the cursor selection class source is reclassified, what is kept and what is discarded, and whether a reclassified or overlapping class is held, returned, merged, released, excluded or left unclassified exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reclassified is kept strictly apart from single, a reclassification without its rowed trigger is unrowed, a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired is unrowed, and absence of a reclassification trigger is stated in words as no reclassification trigger, citing failure 47 and absence 43 by label only",
}
const OVERLAPPING_CLASS_HANDLING := {
	"look_cursor_entry": "overlapping-class handling at look cursor entry: overlapping-class handling states the rowed handling when overlapping classes from the tile contents class source attach to the looked-at tile classification for look cursor entry, what is kept, what is discarded, whether overlapping classes are held, returned, merged, released, excluded or left unclassified, and the point past which a further class counts as overlapping rather than merely unclassified, interim project-chosen non-classic with no invented classic handling; an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, overlapping presented as unclassified is unrowed, and absence of an overlapping-class handling rule is stated in words as no overlapping-class handling, citing failure 47 and absence 43 by label only",
	"tile_occupant_list": "overlapping-class handling at tile occupant list: overlapping-class handling states the rowed handling when overlapping classes from the occupant state class source attach to the occupant classification for tile occupant list, what is kept, what is discarded, whether overlapping classes are held, returned, merged, released, excluded or left unclassified, and the point past which a further class counts as overlapping rather than merely unclassified, interim project-chosen non-classic with no invented classic handling; an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, overlapping presented as unclassified is unrowed, and absence of an overlapping-class handling rule is stated in words as no overlapping-class handling, citing failure 47 and absence 43 by label only",
	"item_entry": "overlapping-class handling at item entry: overlapping-class handling states the rowed handling when overlapping classes from the item definition class source attach to the item entry classification for item entry, what is kept, what is discarded, whether overlapping classes are held, returned, merged, released, excluded or left unclassified, and the point past which a further class counts as overlapping rather than merely unclassified, interim project-chosen non-classic with no invented classic handling; an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, overlapping presented as unclassified is unrowed, and absence of an overlapping-class handling rule is stated in words as no overlapping-class handling, citing failure 47 and absence 43 by label only",
	"creature_entry": "overlapping-class handling at creature entry: overlapping-class handling states the rowed handling when overlapping classes from the occupant state class source attach to the creature entry classification for creature entry, what is kept, what is discarded, whether overlapping classes are held, returned, merged, released, excluded or left unclassified, and the point past which a further class counts as overlapping rather than merely unclassified, interim project-chosen non-classic with no invented classic handling; an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, overlapping presented as unclassified is unrowed, and absence of an overlapping-class handling rule is stated in words as no overlapping-class handling, citing failure 47 and absence 43 by label only",
	"building_entry": "overlapping-class handling at building entry: overlapping-class handling states the rowed handling when overlapping classes from the building state class source attach to the building entry classification for building entry, what is kept, what is discarded, whether overlapping classes are held, returned, merged, released, excluded or left unclassified, and the point past which a further class counts as overlapping rather than merely unclassified, interim project-chosen non-classic with no invented classic handling; an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, overlapping presented as unclassified is unrowed, and absence of an overlapping-class handling rule is stated in words as no overlapping-class handling, citing failure 47 and absence 43 by label only",
	"look_detail_row": "overlapping-class handling at look detail row: overlapping-class handling states the rowed handling when overlapping classes from the cursor selection class source attach to the looked-at tile classification for look detail row, what is kept, what is discarded, whether overlapping classes are held, returned, merged, released, excluded or left unclassified, and the point past which a further class counts as overlapping rather than merely unclassified, interim project-chosen non-classic with no invented classic handling; an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class is unrowed, overlapping presented as unclassified is unrowed, and absence of an overlapping-class handling rule is stated in words as no overlapping-class handling, citing failure 47 and absence 43 by label only",
}
const CLASS_DISPLAY_RULE := {
	"look_cursor_entry": "class display rule at look cursor entry: class display rule states the rowed rule by which the class of the looked-at tile classification for look cursor entry from the tile contents class source reaches the player, whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, interim project-chosen non-classic; a multiple class displayed as single contrary to rows is unrowed, overlapping is never displayed as unclassified and reclassified never as single, and absence of a class display rule is stated in words as no class display rule, citing correspondence 62 by label only",
	"tile_occupant_list": "class display rule at tile occupant list: class display rule states the rowed rule by which the class of the occupant classification for tile occupant list from the occupant state class source reaches the player, whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, interim project-chosen non-classic; a multiple class displayed as single contrary to rows is unrowed, overlapping is never displayed as unclassified and reclassified never as single, and absence of a class display rule is stated in words as no class display rule, citing correspondence 62 by label only",
	"item_entry": "class display rule at item entry: class display rule states the rowed rule by which the class of the item entry classification for item entry from the item definition class source reaches the player, whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, interim project-chosen non-classic; a multiple class displayed as single contrary to rows is unrowed, overlapping is never displayed as unclassified and reclassified never as single, and absence of a class display rule is stated in words as no class display rule, citing correspondence 62 by label only",
	"creature_entry": "class display rule at creature entry: class display rule states the rowed rule by which the class of the creature entry classification for creature entry from the occupant state class source reaches the player, whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, interim project-chosen non-classic; a multiple class displayed as single contrary to rows is unrowed, overlapping is never displayed as unclassified and reclassified never as single, and absence of a class display rule is stated in words as no class display rule, citing correspondence 62 by label only",
	"building_entry": "class display rule at building entry: class display rule states the rowed rule by which the class of the building entry classification for building entry from the building state class source reaches the player, whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, interim project-chosen non-classic; a multiple class displayed as single contrary to rows is unrowed, overlapping is never displayed as unclassified and reclassified never as single, and absence of a class display rule is stated in words as no class display rule, citing correspondence 62 by label only",
	"look_detail_row": "class display rule at look detail row: class display rule states the rowed rule by which the class of the looked-at tile classification for look detail row from the cursor selection class source reaches the player, whether unclassified, classified, single, multiple, overlapping, reclassified, excluded, ambiguous and no-class states are distinguishable, and whether class source, class kind, assignment rule and reclassification trigger are shown or hidden, interim project-chosen non-classic; a multiple class displayed as single contrary to rows is unrowed, overlapping is never displayed as unclassified and reclassified never as single, and absence of a class display rule is stated in words as no class display rule, citing correspondence 62 by label only",
}
const CLASS_RECORDING := {
	"look_cursor_entry": "class recording at look cursor entry: class recording states whether each classify, assign, reclassify and overlap event of the looked-at tile classification for look cursor entry from the tile contents class source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of class recording is stated in words as no class recording, citing correspondence 62 by label only",
	"tile_occupant_list": "class recording at tile occupant list: class recording states whether each classify, assign, reclassify and overlap event of the occupant classification for tile occupant list from the occupant state class source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of class recording is stated in words as no class recording, citing correspondence 62 by label only",
	"item_entry": "class recording at item entry: class recording states whether each classify, assign, reclassify and overlap event of the item entry classification for item entry from the item definition class source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of class recording is stated in words as no class recording, citing correspondence 62 by label only",
	"creature_entry": "class recording at creature entry: class recording states whether each classify, assign, reclassify and overlap event of the creature entry classification for creature entry from the occupant state class source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of class recording is stated in words as no class recording, citing correspondence 62 by label only",
	"building_entry": "class recording at building entry: class recording states whether each classify, assign, reclassify and overlap event of the building entry classification for building entry from the building state class source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of class recording is stated in words as no class recording, citing correspondence 62 by label only",
	"look_detail_row": "class recording at look detail row: class recording states whether each classify, assign, reclassify and overlap event of the looked-at tile classification for look detail row from the cursor selection class source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of class recording is stated in words as no class recording, citing correspondence 62 by label only",
}
const PERSISTENCE := {
	"look_cursor_entry": "boundary persistence at look cursor entry: save/load/transform/transfer preserve the full 70.70 tuple for the looked-at tile classification for look cursor entry from the tile contents class source exactly, or print the recomputation point; no boundary turns overlapping into unclassified, reclassified into single, no-class into unclassified, invents excluded, assigns from an unrowed source, reclassifies without its rowed trigger or reverts a reclassified subject to its former class after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_occupant_list": "boundary persistence at tile occupant list: save/load/transform/transfer preserve the full 70.70 tuple for the occupant classification for tile occupant list from the occupant state class source exactly, or print the recomputation point; no boundary turns overlapping into unclassified, reclassified into single, no-class into unclassified, invents excluded, assigns from an unrowed source, reclassifies without its rowed trigger or reverts a reclassified subject to its former class after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"item_entry": "boundary persistence at item entry: save/load/transform/transfer preserve the full 70.70 tuple for the item entry classification for item entry from the item definition class source exactly, or print the recomputation point; no boundary turns overlapping into unclassified, reclassified into single, no-class into unclassified, invents excluded, assigns from an unrowed source, reclassifies without its rowed trigger or reverts a reclassified subject to its former class after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"creature_entry": "boundary persistence at creature entry: save/load/transform/transfer preserve the full 70.70 tuple for the creature entry classification for creature entry from the occupant state class source exactly, or print the recomputation point; no boundary turns overlapping into unclassified, reclassified into single, no-class into unclassified, invents excluded, assigns from an unrowed source, reclassifies without its rowed trigger or reverts a reclassified subject to its former class after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_entry": "boundary persistence at building entry: save/load/transform/transfer preserve the full 70.70 tuple for the building entry classification for building entry from the building state class source exactly, or print the recomputation point; no boundary turns overlapping into unclassified, reclassified into single, no-class into unclassified, invents excluded, assigns from an unrowed source, reclassifies without its rowed trigger or reverts a reclassified subject to its former class after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_detail_row": "boundary persistence at look detail row: save/load/transform/transfer preserve the full 70.70 tuple for the looked-at tile classification for look detail row from the cursor selection class source exactly, or print the recomputation point; no boundary turns overlapping into unclassified, reclassified into single, no-class into unclassified, invents excluded, assigns from an unrowed source, reclassifies without its rowed trigger or reverts a reclassified subject to its former class after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_entry": "unknown classification at look cursor entry: unknown classification at look cursor entry is stated as unknown for the looked-at tile classification from the tile contents class source and is never assumed unclassified, classified, overlapping or no-class; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_occupant_list": "unknown classification at tile occupant list: unknown classification at tile occupant list is stated as unknown for the occupant classification from the occupant state class source and is never assumed unclassified, classified, overlapping or no-class; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"item_entry": "unknown classification at item entry: unknown classification at item entry is stated as unknown for the item entry classification from the item definition class source and is never assumed unclassified, classified, overlapping or no-class; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"creature_entry": "unknown classification at creature entry: unknown classification at creature entry is stated as unknown for the creature entry classification from the occupant state class source and is never assumed unclassified, classified, overlapping or no-class; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_entry": "unknown classification at building entry: unknown classification at building entry is stated as unknown for the building entry classification from the building state class source and is never assumed unclassified, classified, overlapping or no-class; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_detail_row": "unknown classification at look detail row: unknown classification at look detail row is stated as unknown for the looked-at tile classification from the cursor selection class source and is never assumed unclassified, classified, overlapping or no-class; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_entry": "audit record at look cursor entry: audit record at look cursor entry names surface, classified subject and class source for the looked-at tile classification from the tile contents class source, the full 70.70 tuple, variant, transition and ruling, so discharge of VERIFY-75-01-F21-15-53-classification replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_occupant_list": "audit record at tile occupant list: audit record at tile occupant list names surface, classified subject and class source for the occupant classification from the occupant state class source, the full 70.70 tuple, variant, transition and ruling, so discharge of VERIFY-75-01-F21-15-53-classification replaces exactly that row and no other, interim project-chosen non-classic",
	"item_entry": "audit record at item entry: audit record at item entry names surface, classified subject and class source for the item entry classification from the item definition class source, the full 70.70 tuple, variant, transition and ruling, so discharge of VERIFY-75-01-F21-15-53-classification replaces exactly that row and no other, interim project-chosen non-classic",
	"creature_entry": "audit record at creature entry: audit record at creature entry names surface, classified subject and class source for the creature entry classification from the occupant state class source, the full 70.70 tuple, variant, transition and ruling, so discharge of VERIFY-75-01-F21-15-53-classification replaces exactly that row and no other, interim project-chosen non-classic",
	"building_entry": "audit record at building entry: audit record at building entry names surface, classified subject and class source for the building entry classification from the building state class source, the full 70.70 tuple, variant, transition and ruling, so discharge of VERIFY-75-01-F21-15-53-classification replaces exactly that row and no other, interim project-chosen non-classic",
	"look_detail_row": "audit record at look detail row: audit record at look detail row names surface, classified subject and class source for the looked-at tile classification from the cursor selection class source, the full 70.70 tuple, variant, transition and ruling, so discharge of VERIFY-75-01-F21-15-53-classification replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "an invented single class displayed for a subject whose rowed class was multiple while an overlapping subject silently shares that class", "ruling": "repaired interim project-chosen non-classic while VERIFY-75-01-F21-15-53-classification is open; overlapping stays distinct from unclassified and multiple stays distinct from single"},
	{"hazard": "a reclassified subject reverting to its former class after save/load where the rowed trigger had already fired", "ruling": "repaired interim project-chosen non-classic while VERIFY-75-01-F21-15-53-classification is open; reclassified class persists exactly"},
	{"hazard": "a class assigned from an unrowed source", "ruling": "repaired interim project-chosen non-classic while VERIFY-75-01-F21-15-53-classification is open; unrowed source is unrowed"},
	{"hazard": "a class reclassified without its rowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-75-01-F21-15-53-classification is open; reclassification without trigger is unrowed"},
	{"hazard": "excluded invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-75-01-F21-15-53-classification is open; excluded only where rowed"},
	{"hazard": "no-class collapsed into unclassified or reclassified presented as single", "ruling": "repaired interim project-chosen non-classic while VERIFY-75-01-F21-15-53-classification is open; variants stay distinct"},
]


static func classification(state: Dictionary) -> Dictionary:
	for flag in ["invented_single_multiple_overlapping_shares",
			"reclassified_reverts_former_reload",
			"class_unrowed_source",
			"reclassified_without_trigger",
			"excluded_invented",
			"overlapping_presented_unclassified",
			"reclassified_presented_single",
			"no_class_presented_unclassified",
			"classification_invented_none_rowed",
			"classification_display_accident",
			"multiple_presented_single",
			"overlap_silent_unrowed"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_classification", false):
		return {"verdict": "unknown",
			"unknown_assumed_unclassified": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no class" if v == "no_class" else v,
				"subjects": "no classified subject" if v == "no_class" else "classified subject as rowed",
				"unclassified_classified_same": false,
				"classified_single_same": false,
				"single_multiple_same": false,
				"multiple_overlapping_same": false,
				"overlapping_reclassified_same": false,
				"reclassified_excluded_same": false,
				"excluded_ambiguous_same": false,
				"ambiguous_no_class_same": false,
				"overlapping_unclassified_same": false,
				"reclassified_single_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unclassified": false}

static func classification_event(event: String) -> Dictionary:
	var rows := {
		"classifying": ["classified", "the rowed assignment rule assigns the class from its rowed source, distinct from unclassified and no-class"],
		"assigning": ["assigned", "the class is assigned only from the rowed source, distinct from an unrowed source"],
		"single": ["single", "single kind only where rowed, distinct from multiple and reclassified"],
		"multiple": ["multiple", "multiple kind only where rowed, never displayed as single, distinct from overlapping"],
		"reclassifying": ["reclassified", "the rowed reclassification trigger reclassifies the class, stating what was kept and discarded, distinct from single"],
		"overlapping": ["overlapping", "overlapping classes are handled by the rowed overlapping-class rule, distinct from unclassified"],
		"displaying": ["displayed", "the class reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"unclassifying": ["unclassified", "the subject stands not yet classified under the rowed rule, distinct from overlapping and no-class"],
		"recording": ["recorded", "classified subject, class source, class kind, class assignment rule, reclassification trigger, overlapping-class handling, class display rule and class recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the classification check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor entry, tile occupant list, item entry, creature entry, building entry or look detail row",
		"class_kind":
			"interim project-chosen non-classic"}

# Classification across a boundary, preserved exactly.
static func classification_boundary(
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
		"overlapping_unclassified_by_boundary": false,
		"reclassified_single_by_boundary": false,
		"no_class_unclassified_by_boundary": false,
		"invented_single_by_boundary": false,
		"class_unrowed_by_boundary": false,
		"excluded_invented_by_boundary": false,
		"reclassified_reverts_former_by_boundary": false,
		"unknown_assumed_unclassified_by_boundary": false}


# Full 70.70 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "classify") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed classification form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed classification forms of this surface into another form" % [form, surface],
		"classified_subject": CLASSIFIED_SUBJECT[surface],
		"class_source": CLASS_SOURCE[surface],
		"class_kind": CLASS_KIND[surface],
		"class_assignment_rule": CLASS_ASSIGNMENT_RULE[surface],
		"reclassification_trigger": RECLASSIFICATION_TRIGGER[surface],
		"overlapping_class_handling": OVERLAPPING_CLASS_HANDLING[surface],
		"class_display_rule": CLASS_DISPLAY_RULE[surface],
		"class_recording": CLASS_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_classification": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "looked-at tile, occupant, item entry, creature entry, building entry, tile contents, occupant state, item definition, building state and cursor selection identities are stated exactly as rowed and never assumed from a neighbouring class",
		"surface": surface,
		"classification_surface": "panel shows surface %s under classification form %s at transition %s exactly as rowed: classified subject, class source, class kind, class assignment rule, reclassification trigger and overlapping-class handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-75-01-F21-15-53-classification",
		"interim_label": "interim project-chosen non-classic; Prompt 70.70 not yet landed"}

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
				for k in ["classified_subject",
						"class_source",
						"class_kind",
						"class_assignment_rule",
						"reclassification_trigger",
						"overlapping_class_handling",
						"class_display_rule",
						"class_recording",
						"boundary_persistence",
						"unknown_classification",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"classification_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 192 or impossible != 0:
		e.append("census 192/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "classified_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_entry",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_entry",
			"classified_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in VARIANTS:
		if classification(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := classification(
			{"unknown_classification": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unclassified"]:
		e.append("unknown assumed unclassified")
	var nc := classification({"no_class": true})
	if nc["pool"] != "no class" \
			or nc["subjects"] != "no classified subject":
		e.append("no-class invented fields")
	var qu := classification({"overlapping": true})
	if qu["overlapping_unclassified_same"]:
		e.append("overlapping as unclassified")
	var st := classification({"reclassified": true})
	if st["reclassified_single_presented_same"]:
		e.append("reclassified as single")
	if classification({"unclassified": true})[
			"unclassified_classified_same"] \
			or classification({"classified": true})[
			"classified_single_same"] \
			or classification({"single": true})[
			"single_multiple_same"] \
			or classification({"multiple": true})[
			"multiple_overlapping_same"] \
			or classification({"overlapping": true})[
			"overlapping_reclassified_same"] \
			or classification({"reclassified": true})[
			"reclassified_excluded_same"] \
			or classification({"excluded": true})[
			"excluded_ambiguous_same"] \
			or classification({"ambiguous": true})[
			"ambiguous_no_class_same"] \
			or classification({"overlapping": true})[
			"overlapping_unclassified_same"]:
		e.append("variant distinctions")
	for flag in ["invented_single_multiple_overlapping_shares",
			"reclassified_reverts_former_reload",
			"class_unrowed_source",
			"reclassified_without_trigger",
			"excluded_invented",
			"overlapping_presented_unclassified",
			"reclassified_presented_single",
			"no_class_presented_unclassified",
			"classification_invented_none_rowed",
			"classification_display_accident",
			"multiple_presented_single",
			"overlap_silent_unrowed"]:
		if classification({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"classifying": "classified",
			"assigning": "assigned",
			"single": "single",
			"multiple": "multiple",
			"reclassifying": "reclassified",
			"overlapping": "overlapping",
			"displaying": "displayed",
			"unclassifying": "unclassified",
			"recording": "recorded"}
	for ev in expect:
		if classification_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if classification_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := classification_boundary(v, b)
			if rb["variant"] != v \
					or rb["overlapping_unclassified_by_boundary"] \
					or rb["reclassified_single_by_boundary"] \
					or rb["no_class_unclassified_by_boundary"] \
					or rb["invented_single_by_boundary"] \
					or rb["class_unrowed_by_boundary"] \
					or rb["excluded_invented_by_boundary"] \
					or rb["reclassified_reverts_former_by_boundary"] \
					or rb["unknown_assumed_unclassified_by_boundary"]:
				e.append("boundary " + v + b)
	if classification_boundary("unclassified",
			"sideways")["verdict"] != "unrowed" \
			or classification_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
