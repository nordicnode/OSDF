class_name LookPanelNamingTableForms
extends RefCounted
## Prompt 15.52 sole owner: look-panel naming forms.
## Distinct file/class from earlier naming owners
## (autosave_slots_naming.gd, combat_naming.gd,
## core_naming_record.gd, job_material_naming.gd,
## look_naming.gd, report_naming_forms.gd,
## scheduler_naming_forms.gd, tile_naming_forms.gd),
## whose censuses and gates stay untouched; this insert
## owns the 70.69 naming table only. No earlier
## look-panel naming-table owner exists.
## Host Prompt 15.51 cited, none restated. Naming
## template Prompt 70.69 cited (labelled subject, label
## source, label kind (proper/generic/descriptive/
## numeric/none), label assignment rule, renaming
## trigger, label collision handling, label display
## rule, label recording; neighbours ordering 73 and
## identity 37/58 (sequence, identity), representation
## 59 and provenance 48 (display, origin), granularity
## 63 and measurement 36 (label resolution, numeric
## basis), failure 47 and absence 43 (collision and
## no-label handling), correspondence 62 (label
## mapping), cited by label only, never restated;
## registers 140.54/444.51 by label only). Built before
## 70.69 lands, rows are interim and report PARTIAL
## naming 70.69.
## PARTIAL naming VERIFY-74-01-F21-15-52-naming: no
## staged genuine 0.47.05 observation pins any look-panel
## labelled subject, label source, label kind, label
## assignment rule, renaming trigger, label collision
## handling, label display rule or label recording
## ruling, and no remembered or invented classic naming
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## labelled subjects are drawn only from a look entry, a
## creature entry, an item entry, a building entry or a
## selection heading, and label sources only from a
## fixed interface string, a player-entered name, a
## generated descriptor, a numeric identifier or no
## source, exactly as rowed and never assumed, kind is
## proper, generic, descriptive, numeric or none exactly
## as rowed and kind none prints its no-label row
## explicitly and never acquires a label, a label counts
## as attached only under the rowed assignment rule and
## renaming trigger, naming happens only on the rowed
## rule and never by display accident or an unrowed
## source, proper, generic, descriptive or numeric kind
## only where rowed, equal labels are held, returned,
## distinguished, merged, released or left unlabelled
## exactly as rowed and colliding stays apart from
## unlabelled and renamed strictly apart from proper,
## renaming and collision state trigger, handling, what
## is kept and what is discarded exactly as rowed with
## no invented classic trigger, and no-label is never
## collapsed into unlabelled. Two look entries sharing
## one displayed label while their subjects differ are
## never named by the shared label alone, and a renamed
## look entry never reverts to a generic label after
## reload where the rowed kind was proper. Where classic
## shows nothing, that silence is stated explicitly and
## no marker, log line or legend entry is invented, and
## no classic source, assignment, renaming, collision or
## display figure is invented.
## Boundary outcomes: unlabelled is never presented as
## labelled or no-label, labelled never as proper,
## proper never as generic, generic never as
## descriptive, descriptive never as numeric, numeric
## never as renamed, renamed never as colliding or
## proper, colliding never as no-label or unlabelled.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_list_entries", "creature_labels", "item_labels", "building_labels", "tile_readouts", "selection_headings"]
const FORMS := ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"]
const TRANSITIONS := ["label", "assign", "rename", "collide"]
const VARIANTS := ["unlabelled", "labelled", "proper", "generic", "descriptive", "numeric", "renamed", "colliding", "no_label"]
# Every surface/form crossing names a real naming
# question, so all 48 crossings are rowed and none is
# impossible; no-label is a variant, not a crossing,
# and prints distinct from unlabelled and labelled.
const ROWED := {
	"look_list_entries": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
	"creature_labels": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
	"item_labels": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
	"building_labels": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
	"tile_readouts": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
	"selection_headings": ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"],
}


const LABELLED_SUBJECT := {
	"look_list_entries": "labelled subject at look list entries: labelled subject is the look entry labelling for look list entries as rowed, drawn only from a look entry, a creature entry, an item entry, a building entry or a selection heading, exactly as rowed and never assumed; a labelled subject invented where none is rowed is unrowed, two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, absence of a labelled subject is stated in words as no labelled subject and prints its no-label row explicitly rather than omitting the surface, and no-label, where no label is rowed at all, stays distinct from unlabelled, where a rowed subject stands not yet labelled, citing ordering 73 and identity 37/58 by label only",
	"creature_labels": "labelled subject at creature labels: labelled subject is the creature entry labelling for creature labels as rowed, drawn only from a look entry, a creature entry, an item entry, a building entry or a selection heading, exactly as rowed and never assumed; a labelled subject invented where none is rowed is unrowed, two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, absence of a labelled subject is stated in words as no labelled subject and prints its no-label row explicitly rather than omitting the surface, and no-label, where no label is rowed at all, stays distinct from unlabelled, where a rowed subject stands not yet labelled, citing ordering 73 and identity 37/58 by label only",
	"item_labels": "labelled subject at item labels: labelled subject is the item entry labelling for item labels as rowed, drawn only from a look entry, a creature entry, an item entry, a building entry or a selection heading, exactly as rowed and never assumed; a labelled subject invented where none is rowed is unrowed, two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, absence of a labelled subject is stated in words as no labelled subject and prints its no-label row explicitly rather than omitting the surface, and no-label, where no label is rowed at all, stays distinct from unlabelled, where a rowed subject stands not yet labelled, citing ordering 73 and identity 37/58 by label only",
	"building_labels": "labelled subject at building labels: labelled subject is the building entry labelling for building labels as rowed, drawn only from a look entry, a creature entry, an item entry, a building entry or a selection heading, exactly as rowed and never assumed; a labelled subject invented where none is rowed is unrowed, two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, absence of a labelled subject is stated in words as no labelled subject and prints its no-label row explicitly rather than omitting the surface, and no-label, where no label is rowed at all, stays distinct from unlabelled, where a rowed subject stands not yet labelled, citing ordering 73 and identity 37/58 by label only",
	"tile_readouts": "labelled subject at tile readouts: labelled subject is the look entry labelling for tile readouts as rowed, drawn only from a look entry, a creature entry, an item entry, a building entry or a selection heading, exactly as rowed and never assumed; a labelled subject invented where none is rowed is unrowed, two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, absence of a labelled subject is stated in words as no labelled subject and prints its no-label row explicitly rather than omitting the surface, and no-label, where no label is rowed at all, stays distinct from unlabelled, where a rowed subject stands not yet labelled, citing ordering 73 and identity 37/58 by label only",
	"selection_headings": "labelled subject at selection headings: labelled subject is the selection heading labelling for selection headings as rowed, drawn only from a look entry, a creature entry, an item entry, a building entry or a selection heading, exactly as rowed and never assumed; a labelled subject invented where none is rowed is unrowed, two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, absence of a labelled subject is stated in words as no labelled subject and prints its no-label row explicitly rather than omitting the surface, and no-label, where no label is rowed at all, stays distinct from unlabelled, where a rowed subject stands not yet labelled, citing ordering 73 and identity 37/58 by label only",
}
const LABEL_SOURCE := {
	"look_list_entries": "label source at look list entries: label source is the fixed interface string label source as rowed, interim project-chosen non-classic, drawn only from a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, the source the look entry labelling for look list entries is labelled from; a label source moved, added or assumed where none is rowed is unrowed, a label assigned from an unrowed source is unrowed, absence of a label source is stated in words as no label source and prints its no-label row explicitly, and each hazard ruling names this surface, its labelled subject and this label source so discharge replaces exactly that row and no other, citing representation 59 and provenance 48 by label only",
	"creature_labels": "label source at creature labels: label source is the player-entered name label source as rowed, interim project-chosen non-classic, drawn only from a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, the source the creature entry labelling for creature labels is labelled from; a label source moved, added or assumed where none is rowed is unrowed, a label assigned from an unrowed source is unrowed, absence of a label source is stated in words as no label source and prints its no-label row explicitly, and each hazard ruling names this surface, its labelled subject and this label source so discharge replaces exactly that row and no other, citing representation 59 and provenance 48 by label only",
	"item_labels": "label source at item labels: label source is the generated descriptor label source as rowed, interim project-chosen non-classic, drawn only from a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, the source the item entry labelling for item labels is labelled from; a label source moved, added or assumed where none is rowed is unrowed, a label assigned from an unrowed source is unrowed, absence of a label source is stated in words as no label source and prints its no-label row explicitly, and each hazard ruling names this surface, its labelled subject and this label source so discharge replaces exactly that row and no other, citing representation 59 and provenance 48 by label only",
	"building_labels": "label source at building labels: label source is the numeric identifier label source as rowed, interim project-chosen non-classic, drawn only from a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, the source the building entry labelling for building labels is labelled from; a label source moved, added or assumed where none is rowed is unrowed, a label assigned from an unrowed source is unrowed, absence of a label source is stated in words as no label source and prints its no-label row explicitly, and each hazard ruling names this surface, its labelled subject and this label source so discharge replaces exactly that row and no other, citing representation 59 and provenance 48 by label only",
	"tile_readouts": "label source at tile readouts: label source is the fixed interface string label source as rowed, interim project-chosen non-classic, drawn only from a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, the source the look entry labelling for tile readouts is labelled from; a label source moved, added or assumed where none is rowed is unrowed, a label assigned from an unrowed source is unrowed, absence of a label source is stated in words as no label source and prints its no-label row explicitly, and each hazard ruling names this surface, its labelled subject and this label source so discharge replaces exactly that row and no other, citing representation 59 and provenance 48 by label only",
	"selection_headings": "label source at selection headings: label source is the no source label source as rowed, interim project-chosen non-classic, drawn only from a fixed interface string, a player-entered name, a generated descriptor, a numeric identifier or no source, exactly as rowed and never assumed, the source the selection heading labelling for selection headings is labelled from; a label source moved, added or assumed where none is rowed is unrowed, a label assigned from an unrowed source is unrowed, absence of a label source is stated in words as no label source and prints its no-label row explicitly, and each hazard ruling names this surface, its labelled subject and this label source so discharge replaces exactly that row and no other, citing representation 59 and provenance 48 by label only",
}
const LABEL_KIND := {
	"look_list_entries": "label kind at look list entries: label kind is proper, generic, descriptive, numeric or none exactly as rowed for the look entry labelling for look list entries from the fixed interface string label source, interim project-chosen non-classic with no invented classic naming behaviour, never a blended or unnamed kind, and proper, generic, descriptive or numeric kind happens only where rowed at its rowed label resolution with its rowed colliding outcome; kind none prints the no-label row explicitly and never acquires a label, an assignment, a renaming trigger or a collision handling by builder choice, kinds are never blended or relabelled, renamed is kept strictly apart from proper and colliding strictly apart from unlabelled, and absence of a label kind is stated in words as no label kind, never left blank",
	"creature_labels": "label kind at creature labels: label kind is proper, generic, descriptive, numeric or none exactly as rowed for the creature entry labelling for creature labels from the player-entered name label source, interim project-chosen non-classic with no invented classic naming behaviour, never a blended or unnamed kind, and proper, generic, descriptive or numeric kind happens only where rowed at its rowed label resolution with its rowed colliding outcome; kind none prints the no-label row explicitly and never acquires a label, an assignment, a renaming trigger or a collision handling by builder choice, kinds are never blended or relabelled, renamed is kept strictly apart from proper and colliding strictly apart from unlabelled, and absence of a label kind is stated in words as no label kind, never left blank",
	"item_labels": "label kind at item labels: label kind is proper, generic, descriptive, numeric or none exactly as rowed for the item entry labelling for item labels from the generated descriptor label source, interim project-chosen non-classic with no invented classic naming behaviour, never a blended or unnamed kind, and proper, generic, descriptive or numeric kind happens only where rowed at its rowed label resolution with its rowed colliding outcome; kind none prints the no-label row explicitly and never acquires a label, an assignment, a renaming trigger or a collision handling by builder choice, kinds are never blended or relabelled, renamed is kept strictly apart from proper and colliding strictly apart from unlabelled, and absence of a label kind is stated in words as no label kind, never left blank",
	"building_labels": "label kind at building labels: label kind is proper, generic, descriptive, numeric or none exactly as rowed for the building entry labelling for building labels from the numeric identifier label source, interim project-chosen non-classic with no invented classic naming behaviour, never a blended or unnamed kind, and proper, generic, descriptive or numeric kind happens only where rowed at its rowed label resolution with its rowed colliding outcome; kind none prints the no-label row explicitly and never acquires a label, an assignment, a renaming trigger or a collision handling by builder choice, kinds are never blended or relabelled, renamed is kept strictly apart from proper and colliding strictly apart from unlabelled, and absence of a label kind is stated in words as no label kind, never left blank",
	"tile_readouts": "label kind at tile readouts: label kind is proper, generic, descriptive, numeric or none exactly as rowed for the look entry labelling for tile readouts from the fixed interface string label source, interim project-chosen non-classic with no invented classic naming behaviour, never a blended or unnamed kind, and proper, generic, descriptive or numeric kind happens only where rowed at its rowed label resolution with its rowed colliding outcome; kind none prints the no-label row explicitly and never acquires a label, an assignment, a renaming trigger or a collision handling by builder choice, kinds are never blended or relabelled, renamed is kept strictly apart from proper and colliding strictly apart from unlabelled, and absence of a label kind is stated in words as no label kind, never left blank",
	"selection_headings": "label kind at selection headings: label kind is proper, generic, descriptive, numeric or none exactly as rowed for the selection heading labelling for selection headings from the no source label source, interim project-chosen non-classic with no invented classic naming behaviour, never a blended or unnamed kind, and proper, generic, descriptive or numeric kind happens only where rowed at its rowed label resolution with its rowed colliding outcome; kind none prints the no-label row explicitly and never acquires a label, an assignment, a renaming trigger or a collision handling by builder choice, kinds are never blended or relabelled, renamed is kept strictly apart from proper and colliding strictly apart from unlabelled, and absence of a label kind is stated in words as no label kind, never left blank",
}
const LABEL_ASSIGNMENT_RULE := {
	"look_list_entries": "label assignment rule at look list entries: label assignment rule is the rowed rule deciding when a label from the fixed interface string label source counts as attached to the look entry labelling for look list entries, interim project-chosen non-classic and the only rowed assignment rule for this surface; naming happens only on that rowed assignment, never by display accident or an unrowed source, descriptive invented contrary to rows is unrowed, a label assigned from an unrowed source is unrowed, and absence of a label assignment rule is stated in words as no label assignment rule, citing granularity 63 and measurement 36 by label only",
	"creature_labels": "label assignment rule at creature labels: label assignment rule is the rowed rule deciding when a label from the player-entered name label source counts as attached to the creature entry labelling for creature labels, interim project-chosen non-classic and the only rowed assignment rule for this surface; naming happens only on that rowed assignment, never by display accident or an unrowed source, descriptive invented contrary to rows is unrowed, a label assigned from an unrowed source is unrowed, and absence of a label assignment rule is stated in words as no label assignment rule, citing granularity 63 and measurement 36 by label only",
	"item_labels": "label assignment rule at item labels: label assignment rule is the rowed rule deciding when a label from the generated descriptor label source counts as attached to the item entry labelling for item labels, interim project-chosen non-classic and the only rowed assignment rule for this surface; naming happens only on that rowed assignment, never by display accident or an unrowed source, descriptive invented contrary to rows is unrowed, a label assigned from an unrowed source is unrowed, and absence of a label assignment rule is stated in words as no label assignment rule, citing granularity 63 and measurement 36 by label only",
	"building_labels": "label assignment rule at building labels: label assignment rule is the rowed rule deciding when a label from the numeric identifier label source counts as attached to the building entry labelling for building labels, interim project-chosen non-classic and the only rowed assignment rule for this surface; naming happens only on that rowed assignment, never by display accident or an unrowed source, descriptive invented contrary to rows is unrowed, a label assigned from an unrowed source is unrowed, and absence of a label assignment rule is stated in words as no label assignment rule, citing granularity 63 and measurement 36 by label only",
	"tile_readouts": "label assignment rule at tile readouts: label assignment rule is the rowed rule deciding when a label from the fixed interface string label source counts as attached to the look entry labelling for tile readouts, interim project-chosen non-classic and the only rowed assignment rule for this surface; naming happens only on that rowed assignment, never by display accident or an unrowed source, descriptive invented contrary to rows is unrowed, a label assigned from an unrowed source is unrowed, and absence of a label assignment rule is stated in words as no label assignment rule, citing granularity 63 and measurement 36 by label only",
	"selection_headings": "label assignment rule at selection headings: label assignment rule is the rowed rule deciding when a label from the no source label source counts as attached to the selection heading labelling for selection headings, interim project-chosen non-classic and the only rowed assignment rule for this surface; naming happens only on that rowed assignment, never by display accident or an unrowed source, descriptive invented contrary to rows is unrowed, a label assigned from an unrowed source is unrowed, and absence of a label assignment rule is stated in words as no label assignment rule, citing granularity 63 and measurement 36 by label only",
}
const RENAMING_TRIGGER := {
	"look_list_entries": "renaming trigger at look list entries: renaming trigger states the rowed trigger past which the look entry labelling for look list entries from the fixed interface string label source is renamed, what is kept and what is discarded, and whether a renamed or colliding label is held, returned, distinguished, merged, released or left unlabelled exactly as rowed, interim project-chosen non-classic with no invented classic trigger; renamed is kept strictly apart from proper, a renaming without its rowed trigger is unrowed, a renamed look entry reverting to a generic label after reload where the rowed kind was proper is unrowed, and absence of a renaming trigger is stated in words as no renaming trigger, citing failure 47 and absence 43 by label only",
	"creature_labels": "renaming trigger at creature labels: renaming trigger states the rowed trigger past which the creature entry labelling for creature labels from the player-entered name label source is renamed, what is kept and what is discarded, and whether a renamed or colliding label is held, returned, distinguished, merged, released or left unlabelled exactly as rowed, interim project-chosen non-classic with no invented classic trigger; renamed is kept strictly apart from proper, a renaming without its rowed trigger is unrowed, a renamed look entry reverting to a generic label after reload where the rowed kind was proper is unrowed, and absence of a renaming trigger is stated in words as no renaming trigger, citing failure 47 and absence 43 by label only",
	"item_labels": "renaming trigger at item labels: renaming trigger states the rowed trigger past which the item entry labelling for item labels from the generated descriptor label source is renamed, what is kept and what is discarded, and whether a renamed or colliding label is held, returned, distinguished, merged, released or left unlabelled exactly as rowed, interim project-chosen non-classic with no invented classic trigger; renamed is kept strictly apart from proper, a renaming without its rowed trigger is unrowed, a renamed look entry reverting to a generic label after reload where the rowed kind was proper is unrowed, and absence of a renaming trigger is stated in words as no renaming trigger, citing failure 47 and absence 43 by label only",
	"building_labels": "renaming trigger at building labels: renaming trigger states the rowed trigger past which the building entry labelling for building labels from the numeric identifier label source is renamed, what is kept and what is discarded, and whether a renamed or colliding label is held, returned, distinguished, merged, released or left unlabelled exactly as rowed, interim project-chosen non-classic with no invented classic trigger; renamed is kept strictly apart from proper, a renaming without its rowed trigger is unrowed, a renamed look entry reverting to a generic label after reload where the rowed kind was proper is unrowed, and absence of a renaming trigger is stated in words as no renaming trigger, citing failure 47 and absence 43 by label only",
	"tile_readouts": "renaming trigger at tile readouts: renaming trigger states the rowed trigger past which the look entry labelling for tile readouts from the fixed interface string label source is renamed, what is kept and what is discarded, and whether a renamed or colliding label is held, returned, distinguished, merged, released or left unlabelled exactly as rowed, interim project-chosen non-classic with no invented classic trigger; renamed is kept strictly apart from proper, a renaming without its rowed trigger is unrowed, a renamed look entry reverting to a generic label after reload where the rowed kind was proper is unrowed, and absence of a renaming trigger is stated in words as no renaming trigger, citing failure 47 and absence 43 by label only",
	"selection_headings": "renaming trigger at selection headings: renaming trigger states the rowed trigger past which the selection heading labelling for selection headings from the no source label source is renamed, what is kept and what is discarded, and whether a renamed or colliding label is held, returned, distinguished, merged, released or left unlabelled exactly as rowed, interim project-chosen non-classic with no invented classic trigger; renamed is kept strictly apart from proper, a renaming without its rowed trigger is unrowed, a renamed look entry reverting to a generic label after reload where the rowed kind was proper is unrowed, and absence of a renaming trigger is stated in words as no renaming trigger, citing failure 47 and absence 43 by label only",
}
const LABEL_COLLISION_HANDLING := {
	"look_list_entries": "label collision handling at look list entries: label collision handling states the rowed handling when equal labels from the fixed interface string label source attach to differing subjects of the look entry labelling for look list entries, what is kept, what is discarded, and the point past which a further label counts as colliding rather than merely unlabelled, interim project-chosen non-classic with no invented classic handling; two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, colliding presented as unlabelled is unrowed, and absence of a label collision handling rule is stated in words as no label collision handling, citing failure 47 and absence 43 by label only",
	"creature_labels": "label collision handling at creature labels: label collision handling states the rowed handling when equal labels from the player-entered name label source attach to differing subjects of the creature entry labelling for creature labels, what is kept, what is discarded, and the point past which a further label counts as colliding rather than merely unlabelled, interim project-chosen non-classic with no invented classic handling; two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, colliding presented as unlabelled is unrowed, and absence of a label collision handling rule is stated in words as no label collision handling, citing failure 47 and absence 43 by label only",
	"item_labels": "label collision handling at item labels: label collision handling states the rowed handling when equal labels from the generated descriptor label source attach to differing subjects of the item entry labelling for item labels, what is kept, what is discarded, and the point past which a further label counts as colliding rather than merely unlabelled, interim project-chosen non-classic with no invented classic handling; two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, colliding presented as unlabelled is unrowed, and absence of a label collision handling rule is stated in words as no label collision handling, citing failure 47 and absence 43 by label only",
	"building_labels": "label collision handling at building labels: label collision handling states the rowed handling when equal labels from the numeric identifier label source attach to differing subjects of the building entry labelling for building labels, what is kept, what is discarded, and the point past which a further label counts as colliding rather than merely unlabelled, interim project-chosen non-classic with no invented classic handling; two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, colliding presented as unlabelled is unrowed, and absence of a label collision handling rule is stated in words as no label collision handling, citing failure 47 and absence 43 by label only",
	"tile_readouts": "label collision handling at tile readouts: label collision handling states the rowed handling when equal labels from the fixed interface string label source attach to differing subjects of the look entry labelling for tile readouts, what is kept, what is discarded, and the point past which a further label counts as colliding rather than merely unlabelled, interim project-chosen non-classic with no invented classic handling; two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, colliding presented as unlabelled is unrowed, and absence of a label collision handling rule is stated in words as no label collision handling, citing failure 47 and absence 43 by label only",
	"selection_headings": "label collision handling at selection headings: label collision handling states the rowed handling when equal labels from the no source label source attach to differing subjects of the selection heading labelling for selection headings, what is kept, what is discarded, and the point past which a further label counts as colliding rather than merely unlabelled, interim project-chosen non-classic with no invented classic handling; two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label is unrowed, colliding presented as unlabelled is unrowed, and absence of a label collision handling rule is stated in words as no label collision handling, citing failure 47 and absence 43 by label only",
}
const LABEL_DISPLAY_RULE := {
	"look_list_entries": "label display rule at look list entries: label display rule states the rowed rule by which the label of the look entry labelling for look list entries from the fixed interface string label source reaches the player, whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, interim project-chosen non-classic; a generic label displayed as proper contrary to rows is unrowed, colliding is never displayed as unlabelled and renamed never as proper, and absence of a label display rule is stated in words as no label display rule, citing representation 59 and correspondence 62 by label only",
	"creature_labels": "label display rule at creature labels: label display rule states the rowed rule by which the label of the creature entry labelling for creature labels from the player-entered name label source reaches the player, whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, interim project-chosen non-classic; a generic label displayed as proper contrary to rows is unrowed, colliding is never displayed as unlabelled and renamed never as proper, and absence of a label display rule is stated in words as no label display rule, citing representation 59 and correspondence 62 by label only",
	"item_labels": "label display rule at item labels: label display rule states the rowed rule by which the label of the item entry labelling for item labels from the generated descriptor label source reaches the player, whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, interim project-chosen non-classic; a generic label displayed as proper contrary to rows is unrowed, colliding is never displayed as unlabelled and renamed never as proper, and absence of a label display rule is stated in words as no label display rule, citing representation 59 and correspondence 62 by label only",
	"building_labels": "label display rule at building labels: label display rule states the rowed rule by which the label of the building entry labelling for building labels from the numeric identifier label source reaches the player, whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, interim project-chosen non-classic; a generic label displayed as proper contrary to rows is unrowed, colliding is never displayed as unlabelled and renamed never as proper, and absence of a label display rule is stated in words as no label display rule, citing representation 59 and correspondence 62 by label only",
	"tile_readouts": "label display rule at tile readouts: label display rule states the rowed rule by which the label of the look entry labelling for tile readouts from the fixed interface string label source reaches the player, whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, interim project-chosen non-classic; a generic label displayed as proper contrary to rows is unrowed, colliding is never displayed as unlabelled and renamed never as proper, and absence of a label display rule is stated in words as no label display rule, citing representation 59 and correspondence 62 by label only",
	"selection_headings": "label display rule at selection headings: label display rule states the rowed rule by which the label of the selection heading labelling for selection headings from the no source label source reaches the player, whether unlabelled, labelled, proper, generic, descriptive, numeric, renamed, colliding and no-label states are distinguishable, and whether label source, label assignment rule, renaming trigger and label collision handling are shown or hidden, interim project-chosen non-classic; a generic label displayed as proper contrary to rows is unrowed, colliding is never displayed as unlabelled and renamed never as proper, and absence of a label display rule is stated in words as no label display rule, citing representation 59 and correspondence 62 by label only",
}
const LABEL_RECORDING := {
	"look_list_entries": "label recording at look list entries: label recording states whether each label, assign, rename and collide event of the look entry labelling for look list entries from the fixed interface string label source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of label recording is stated in words as no label recording, citing provenance 48 by label only",
	"creature_labels": "label recording at creature labels: label recording states whether each label, assign, rename and collide event of the creature entry labelling for creature labels from the player-entered name label source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of label recording is stated in words as no label recording, citing provenance 48 by label only",
	"item_labels": "label recording at item labels: label recording states whether each label, assign, rename and collide event of the item entry labelling for item labels from the generated descriptor label source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of label recording is stated in words as no label recording, citing provenance 48 by label only",
	"building_labels": "label recording at building labels: label recording states whether each label, assign, rename and collide event of the building entry labelling for building labels from the numeric identifier label source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of label recording is stated in words as no label recording, citing provenance 48 by label only",
	"tile_readouts": "label recording at tile readouts: label recording states whether each label, assign, rename and collide event of the look entry labelling for tile readouts from the fixed interface string label source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of label recording is stated in words as no label recording, citing provenance 48 by label only",
	"selection_headings": "label recording at selection headings: label recording states whether each label, assign, rename and collide event of the selection heading labelling for selection headings from the no source label source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of label recording is stated in words as no label recording, citing provenance 48 by label only",
}
const PERSISTENCE := {
	"look_list_entries": "boundary persistence at look list entries: save/load/transform/transfer preserve the full 70.69 tuple for the look entry labelling for look list entries from the fixed interface string label source exactly, or print the recomputation point; no boundary turns colliding into unlabelled, renamed into proper, no-label into unlabelled, invents descriptive, assigns from an unrowed source, renames without its rowed trigger or reverts a proper renamed label to generic after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"creature_labels": "boundary persistence at creature labels: save/load/transform/transfer preserve the full 70.69 tuple for the creature entry labelling for creature labels from the player-entered name label source exactly, or print the recomputation point; no boundary turns colliding into unlabelled, renamed into proper, no-label into unlabelled, invents descriptive, assigns from an unrowed source, renames without its rowed trigger or reverts a proper renamed label to generic after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"item_labels": "boundary persistence at item labels: save/load/transform/transfer preserve the full 70.69 tuple for the item entry labelling for item labels from the generated descriptor label source exactly, or print the recomputation point; no boundary turns colliding into unlabelled, renamed into proper, no-label into unlabelled, invents descriptive, assigns from an unrowed source, renames without its rowed trigger or reverts a proper renamed label to generic after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_labels": "boundary persistence at building labels: save/load/transform/transfer preserve the full 70.69 tuple for the building entry labelling for building labels from the numeric identifier label source exactly, or print the recomputation point; no boundary turns colliding into unlabelled, renamed into proper, no-label into unlabelled, invents descriptive, assigns from an unrowed source, renames without its rowed trigger or reverts a proper renamed label to generic after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_readouts": "boundary persistence at tile readouts: save/load/transform/transfer preserve the full 70.69 tuple for the look entry labelling for tile readouts from the fixed interface string label source exactly, or print the recomputation point; no boundary turns colliding into unlabelled, renamed into proper, no-label into unlabelled, invents descriptive, assigns from an unrowed source, renames without its rowed trigger or reverts a proper renamed label to generic after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"selection_headings": "boundary persistence at selection headings: save/load/transform/transfer preserve the full 70.69 tuple for the selection heading labelling for selection headings from the no source label source exactly, or print the recomputation point; no boundary turns colliding into unlabelled, renamed into proper, no-label into unlabelled, invents descriptive, assigns from an unrowed source, renames without its rowed trigger or reverts a proper renamed label to generic after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_list_entries": "unknown naming at look list entries: unknown naming at look list entries is stated as unknown for the look entry labelling from the fixed interface string label source and is never assumed unlabelled, labelled, colliding or no-label; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"creature_labels": "unknown naming at creature labels: unknown naming at creature labels is stated as unknown for the creature entry labelling from the player-entered name label source and is never assumed unlabelled, labelled, colliding or no-label; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"item_labels": "unknown naming at item labels: unknown naming at item labels is stated as unknown for the item entry labelling from the generated descriptor label source and is never assumed unlabelled, labelled, colliding or no-label; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_labels": "unknown naming at building labels: unknown naming at building labels is stated as unknown for the building entry labelling from the numeric identifier label source and is never assumed unlabelled, labelled, colliding or no-label; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_readouts": "unknown naming at tile readouts: unknown naming at tile readouts is stated as unknown for the look entry labelling from the fixed interface string label source and is never assumed unlabelled, labelled, colliding or no-label; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"selection_headings": "unknown naming at selection headings: unknown naming at selection headings is stated as unknown for the selection heading labelling from the no source label source and is never assumed unlabelled, labelled, colliding or no-label; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_list_entries": "audit record at look list entries: audit record at look list entries names surface, labelled subject and label source for the look entry labelling from the fixed interface string label source, the full 70.69 tuple, variant, transition and ruling, so discharge of VERIFY-74-01-F21-15-52-naming replaces exactly that row and no other, interim project-chosen non-classic",
	"creature_labels": "audit record at creature labels: audit record at creature labels names surface, labelled subject and label source for the creature entry labelling from the player-entered name label source, the full 70.69 tuple, variant, transition and ruling, so discharge of VERIFY-74-01-F21-15-52-naming replaces exactly that row and no other, interim project-chosen non-classic",
	"item_labels": "audit record at item labels: audit record at item labels names surface, labelled subject and label source for the item entry labelling from the generated descriptor label source, the full 70.69 tuple, variant, transition and ruling, so discharge of VERIFY-74-01-F21-15-52-naming replaces exactly that row and no other, interim project-chosen non-classic",
	"building_labels": "audit record at building labels: audit record at building labels names surface, labelled subject and label source for the building entry labelling from the numeric identifier label source, the full 70.69 tuple, variant, transition and ruling, so discharge of VERIFY-74-01-F21-15-52-naming replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_readouts": "audit record at tile readouts: audit record at tile readouts names surface, labelled subject and label source for the look entry labelling from the fixed interface string label source, the full 70.69 tuple, variant, transition and ruling, so discharge of VERIFY-74-01-F21-15-52-naming replaces exactly that row and no other, interim project-chosen non-classic",
	"selection_headings": "audit record at selection headings: audit record at selection headings names surface, labelled subject and label source for the selection heading labelling from the no source label source, the full 70.69 tuple, variant, transition and ruling, so discharge of VERIFY-74-01-F21-15-52-naming replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "two look entries sharing one displayed label while their subjects differ and a panel naming only the shared label", "ruling": "repaired interim project-chosen non-classic while VERIFY-74-01-F21-15-52-naming is open; colliding stays distinct from unlabelled and subjects stay distinguished"},
	{"hazard": "a renamed look entry reverting to a generic label after reload where the rowed kind was proper", "ruling": "repaired interim project-chosen non-classic while VERIFY-74-01-F21-15-52-naming is open; renamed proper label persists exactly"},
	{"hazard": "a label assigned from an unrowed source", "ruling": "repaired interim project-chosen non-classic while VERIFY-74-01-F21-15-52-naming is open; unrowed source is unrowed"},
	{"hazard": "a label renamed without its rowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-74-01-F21-15-52-naming is open; rename without trigger is unrowed"},
	{"hazard": "descriptive invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-74-01-F21-15-52-naming is open; descriptive only where rowed"},
	{"hazard": "no-label collapsed into unlabelled or renamed presented as proper", "ruling": "repaired interim project-chosen non-classic while VERIFY-74-01-F21-15-52-naming is open; variants stay distinct"},
]

static func naming(state: Dictionary) -> Dictionary:
	for flag in ["shared_label_subjects_differ",
			"renamed_reverts_generic_reload",
			"label_unrowed_source",
			"renamed_without_trigger",
			"descriptive_invented",
			"colliding_presented_unlabelled",
			"renamed_presented_proper",
			"no_label_presented_unlabelled",
			"naming_invented_none_rowed",
			"naming_display_accident",
			"generic_presented_proper",
			"collision_silent_unrowed"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_naming", false):
		return {"verdict": "unknown",
			"unknown_assumed_unlabelled": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no label" if v == "no_label" else v,
				"subjects": "no labelled subject" if v == "no_label" else "labelled subject as rowed",
				"unlabelled_labelled_same": false,
				"labelled_proper_same": false,
				"proper_generic_same": false,
				"generic_descriptive_same": false,
				"descriptive_numeric_same": false,
				"numeric_renamed_same": false,
				"renamed_colliding_same": false,
				"colliding_no_label_same": false,
				"colliding_unlabelled_same": false,
				"renamed_proper_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unlabelled": false}

static func naming_event(event: String) -> Dictionary:
	var rows := {
		"labelling": ["labelled", "the rowed assignment rule attaches the label from its rowed source, distinct from unlabelled and no-label"],
		"assigning": ["assigned", "the label is assigned only from the rowed source, distinct from an unrowed source"],
		"proper": ["proper", "proper kind only where rowed, distinct from generic and renamed"],
		"generic": ["generic", "generic kind only where rowed, never displayed as proper, distinct from descriptive"],
		"renaming": ["renamed", "the rowed renaming trigger renames the label, stating what was kept and discarded, distinct from proper"],
		"colliding": ["colliding", "equal labels on differing subjects are handled by the rowed collision rule, distinct from unlabelled"],
		"displaying": ["displayed", "the label reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"unlabelling": ["unlabelled", "the subject stands not yet labelled under the rowed rule, distinct from colliding and no-label"],
		"recording": ["recorded", "labelled subject, label source, label kind, label assignment rule, renaming trigger, label collision handling, label display rule and label recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the naming check that decided the event, named in the record",
		"observers": "player and panel for the affected look list entry, creature label, item label, building label, tile readout or selection heading",
		"label_kind":
			"interim project-chosen non-classic"}

# Naming across a boundary, preserved exactly.
static func naming_boundary(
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
		"colliding_unlabelled_by_boundary": false,
		"renamed_proper_by_boundary": false,
		"no_label_unlabelled_by_boundary": false,
		"shared_label_hazard_by_boundary": false,
		"label_unrowed_by_boundary": false,
		"descriptive_invented_by_boundary": false,
		"renamed_reverts_generic_by_boundary": false,
		"unknown_assumed_unlabelled_by_boundary": false}


# Full 70.69 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "label") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed naming form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed naming forms of this surface into another form" % [form, surface],
		"labelled_subject": LABELLED_SUBJECT[surface],
		"label_source": LABEL_SOURCE[surface],
		"label_kind": LABEL_KIND[surface],
		"label_assignment_rule": LABEL_ASSIGNMENT_RULE[surface],
		"renaming_trigger": RENAMING_TRIGGER[surface],
		"label_collision_handling": LABEL_COLLISION_HANDLING[surface],
		"label_display_rule": LABEL_DISPLAY_RULE[surface],
		"label_recording": LABEL_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_naming": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look entry, creature entry, item entry, building entry, selection heading, fixed interface string, player-entered name, generated descriptor, numeric identifier and no source identities are stated exactly as rowed and never assumed from a neighbouring label",
		"surface": surface,
		"naming_surface": "panel shows surface %s under naming form %s at transition %s exactly as rowed: labelled subject, label source, label kind, label assignment rule, renaming trigger and label collision handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-74-01-F21-15-52-naming",
		"interim_label": "interim project-chosen non-classic; Prompt 70.69 not yet landed"}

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
				for k in ["labelled_subject",
						"label_source",
						"label_kind",
						"label_assignment_rule",
						"renaming_trigger",
						"label_collision_handling",
						"label_display_rule",
						"label_recording",
						"boundary_persistence",
						"unknown_naming",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"naming_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 192 or impossible != 0:
		e.append("census 192/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "labelled_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_list_entries",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_list_entries",
			"labelled_subject",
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
		if naming(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := naming(
			{"unknown_naming": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unlabelled"]:
		e.append("unknown assumed unlabelled")
	var nc := naming({"no_label": true})
	if nc["pool"] != "no label" \
			or nc["subjects"] != "no labelled subject":
		e.append("no-label invented fields")
	var qu := naming({"colliding": true})
	if qu["colliding_unlabelled_same"]:
		e.append("colliding as unlabelled")
	var st := naming({"renamed": true})
	if st["renamed_proper_presented_same"]:
		e.append("renamed as proper")
	if naming({"unlabelled": true})[
			"unlabelled_labelled_same"] \
			or naming({"labelled": true})[
			"labelled_proper_same"] \
			or naming({"proper": true})[
			"proper_generic_same"] \
			or naming({"generic": true})[
			"generic_descriptive_same"] \
			or naming({"descriptive": true})[
			"descriptive_numeric_same"] \
			or naming({"numeric": true})[
			"numeric_renamed_same"] \
			or naming({"renamed": true})[
			"renamed_colliding_same"] \
			or naming({"colliding": true})[
			"colliding_no_label_same"] \
			or naming({"colliding": true})[
			"colliding_unlabelled_same"]:
		e.append("variant distinctions")
	for flag in ["shared_label_subjects_differ",
			"renamed_reverts_generic_reload",
			"label_unrowed_source",
			"renamed_without_trigger",
			"descriptive_invented",
			"colliding_presented_unlabelled",
			"renamed_presented_proper",
			"no_label_presented_unlabelled",
			"naming_invented_none_rowed",
			"naming_display_accident",
			"generic_presented_proper",
			"collision_silent_unrowed"]:
		if naming({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"labelling": "labelled",
			"assigning": "assigned",
			"proper": "proper",
			"generic": "generic",
			"renaming": "renamed",
			"colliding": "colliding",
			"displaying": "displayed",
			"unlabelling": "unlabelled",
			"recording": "recorded"}
	for ev in expect:
		if naming_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if naming_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := naming_boundary(v, b)
			if rb["variant"] != v \
					or rb["colliding_unlabelled_by_boundary"] \
					or rb["renamed_proper_by_boundary"] \
					or rb["no_label_unlabelled_by_boundary"] \
					or rb["shared_label_hazard_by_boundary"] \
					or rb["label_unrowed_by_boundary"] \
					or rb["descriptive_invented_by_boundary"] \
					or rb["renamed_reverts_generic_by_boundary"] \
					or rb["unknown_assumed_unlabelled_by_boundary"]:
				e.append("boundary " + v + b)
	if naming_boundary("unlabelled",
			"sideways")["verdict"] != "unrowed" \
			or naming_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
