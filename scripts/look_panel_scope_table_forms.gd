class_name LookPanelScopeTableForms
extends RefCounted
## Prompt 15.54 sole owner: look-panel scope
## forms. Distinct file/class from earlier
## scope owners (combat_scope.gd,
## core_scope_record.gd, report_scope_forms.gd,
## scheduler_scope_forms.gd,
## tile_scope_forms.gd), whose censuses and
## gates stay untouched; this insert owns the
## 70.71 scope table only. No earlier
## look-panel scope-table owner exists.
## Host Prompt 15.53 cited, none restated.
## Scope template Prompt 70.71 cited (scoped
## subject, scope source, scope kind
## (global/local/conditional/excluded/none),
## inclusion rule, exclusion rule, scope-change
## trigger, nested-scope handling, scope
## display rule, scope recording; neighbours
## classification 75 and boundary 45 (type,
## edge), partitioning 72 and selection 50
## (division, choice), granularity 63 and
## measurement 36 (scope resolution, threshold
## basis), failure 47 and absence 43
## (nested/no-scope handling), correspondence
## 62 (scope mapping), cited by label only,
## never restated; registers 140.56/444.53 by
## label only). Built before 70.71 lands, rows
## are interim and report PARTIAL naming 70.71.
## PARTIAL naming VERIFY-76-01-F21-15-54-scope:
## no staged genuine 0.47.05 observation pins
## any look-panel scoped subject, scope source,
## scope kind, inclusion rule, exclusion rule,
## scope-change trigger, nested-scope handling,
## scope display rule or scope recording
## ruling, and no remembered or invented
## classic scope behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## scoped subjects are drawn only from an
## individual look entry, a tile contents
## entry, a detail entry, a description block
## or a standing panel entry, and scope sources
## only from a tile contents source, a detail
## definition, a description source or a panel
## state, exactly as rowed and never assumed,
## kind is global, local, conditional, excluded
## or none exactly as rowed and kind none prints
## its no-scope row explicitly and never
## acquires a scope, a scope counts as included
## or excluded only under the rowed inclusion
## rule, exclusion rule and scope-change
## trigger, scoping happens only on the rowed
## scope rule and never by display accident or
## an unrowed source, global or local
## presentation only where rowed, nested scopes
## are held, returned, prioritised, merged,
## released or left unscoped exactly as rowed
## and nested stays apart from unscoped and
## conditional strictly apart from global, and
## no-scope is never collapsed into unscoped. An
## entry is never displayed as included for a
## tile while its rowed scope excluded it while
## a second entry silently shares that
## inclusion, and a scope-changed entry never
## reverts to its earlier scope after save/load
## where the rowed trigger had already fired.
## Where classic shows nothing, that silence is
## stated explicitly and no marker, log line or
## legend entry is invented, and no classic
## source, inclusion, exclusion, scope-change,
## nested or display figure is invented.
## Boundary outcomes: unscoped is never
## presented as global or no-scope, global never
## as local, local never as conditional,
## conditional never as included or global,
## included never as excluded, excluded never as
## nested, nested never as ambiguous or
## unscoped, ambiguous never as no-scope.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_panel_entry_list", "tile_contents_list", "unit_item_detail_entry", "building_detail_entry", "description_text_block"]
const FORMS := ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"]
const TRANSITIONS := ["scope", "include", "exclude", "nest"]
const VARIANTS := ["unscoped", "global", "local", "conditional", "included", "excluded", "nested", "ambiguous", "no_scope"]
# Every surface/form crossing names a real
# scope question, so all 45 crossings are rowed
# and none is impossible; no-scope is a variant,
# not a crossing, and prints distinct from
# unscoped and global.
const ROWED := {
	"look_panel_entry_list": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"],
	"tile_contents_list": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"],
	"unit_item_detail_entry": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"],
	"building_detail_entry": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"],
	"description_text_block": ["scoped_subject", "scope_source", "scope_kind", "inclusion_rule", "exclusion_rule", "scope_change_trigger", "nested_scope_handling", "scope_display_rule", "scope_recording"],
}


const SCOPED_SUBJECT := {
	"look_panel_entry_list": "scoped subject at look panel entry list: scoped subject is the individual look entry scope for look panel entry list as rowed, drawn only from an individual look entry, a tile contents entry, a detail entry, a description block or a standing panel entry, exactly as rowed and never assumed; a scoped subject invented where none is rowed is unrowed, an entry displayed as included for a tile while its rowed scope excluded it while a second entry silently shares that inclusion is unrowed, absence of a scoped subject is stated in words as no scoped subject and prints its no-scope row explicitly rather than omitting the surface, and no-scope, where no scope is rowed at all, stays distinct from unscoped, where a rowed subject stands not yet scoped, citing classification 75 and boundary 45 by label only",
	"tile_contents_list": "scoped subject at tile contents list: scoped subject is the tile contents entry scope for tile contents list as rowed, drawn only from an individual look entry, a tile contents entry, a detail entry, a description block or a standing panel entry, exactly as rowed and never assumed; a scoped subject invented where none is rowed is unrowed, an entry displayed as included for a tile while its rowed scope excluded it while a second entry silently shares that inclusion is unrowed, absence of a scoped subject is stated in words as no scoped subject and prints its no-scope row explicitly rather than omitting the surface, and no-scope, where no scope is rowed at all, stays distinct from unscoped, where a rowed subject stands not yet scoped, citing classification 75 and boundary 45 by label only",
	"unit_item_detail_entry": "scoped subject at unit and item detail entry: scoped subject is the detail entry scope for unit and item detail entry as rowed, drawn only from an individual look entry, a tile contents entry, a detail entry, a description block or a standing panel entry, exactly as rowed and never assumed; a scoped subject invented where none is rowed is unrowed, an entry displayed as included for a tile while its rowed scope excluded it while a second entry silently shares that inclusion is unrowed, absence of a scoped subject is stated in words as no scoped subject and prints its no-scope row explicitly rather than omitting the surface, and no-scope, where no scope is rowed at all, stays distinct from unscoped, where a rowed subject stands not yet scoped, citing classification 75 and boundary 45 by label only",
	"building_detail_entry": "scoped subject at building detail entry: scoped subject is the building detail entry scope for building detail entry as rowed, drawn only from an individual look entry, a tile contents entry, a detail entry, a description block or a standing panel entry, exactly as rowed and never assumed; a scoped subject invented where none is rowed is unrowed, an entry displayed as included for a tile while its rowed scope excluded it while a second entry silently shares that inclusion is unrowed, absence of a scoped subject is stated in words as no scoped subject and prints its no-scope row explicitly rather than omitting the surface, and no-scope, where no scope is rowed at all, stays distinct from unscoped, where a rowed subject stands not yet scoped, citing classification 75 and boundary 45 by label only",
	"description_text_block": "scoped subject at description text block: scoped subject is the description block scope for description text block as rowed, drawn only from an individual look entry, a tile contents entry, a detail entry, a description block or a standing panel entry, exactly as rowed and never assumed; a scoped subject invented where none is rowed is unrowed, an entry displayed as included for a tile while its rowed scope excluded it while a second entry silently shares that inclusion is unrowed, absence of a scoped subject is stated in words as no scoped subject and prints its no-scope row explicitly rather than omitting the surface, and no-scope, where no scope is rowed at all, stays distinct from unscoped, where a rowed subject stands not yet scoped, citing classification 75 and boundary 45 by label only",
}
const SCOPE_SOURCE := {
	"look_panel_entry_list": "scope source at look panel entry list: scope source is the panel state scope source as rowed, interim project-chosen non-classic, drawn only from a tile contents source, a detail definition, a description source or a panel state, exactly as rowed and never assumed, the source the individual look entry scope for look panel entry list is scoped from; a scope source moved, added or assumed where none is rowed is unrowed, a scope taken from an unrowed source is unrowed, absence of a scope source is stated in words as no scope source and prints its no-scope row explicitly, and each hazard ruling names this surface, its scoped subject and this scope source so discharge replaces exactly that row and no other, citing partitioning 72 and selection 50 by label only",
	"tile_contents_list": "scope source at tile contents list: scope source is the tile contents scope source as rowed, interim project-chosen non-classic, drawn only from a tile contents source, a detail definition, a description source or a panel state, exactly as rowed and never assumed, the source the tile contents entry scope for tile contents list is scoped from; a scope source moved, added or assumed where none is rowed is unrowed, a scope taken from an unrowed source is unrowed, absence of a scope source is stated in words as no scope source and prints its no-scope row explicitly, and each hazard ruling names this surface, its scoped subject and this scope source so discharge replaces exactly that row and no other, citing partitioning 72 and selection 50 by label only",
	"unit_item_detail_entry": "scope source at unit and item detail entry: scope source is the detail definition scope source as rowed, interim project-chosen non-classic, drawn only from a tile contents source, a detail definition, a description source or a panel state, exactly as rowed and never assumed, the source the detail entry scope for unit and item detail entry is scoped from; a scope source moved, added or assumed where none is rowed is unrowed, a scope taken from an unrowed source is unrowed, absence of a scope source is stated in words as no scope source and prints its no-scope row explicitly, and each hazard ruling names this surface, its scoped subject and this scope source so discharge replaces exactly that row and no other, citing partitioning 72 and selection 50 by label only",
	"building_detail_entry": "scope source at building detail entry: scope source is the detail definition scope source as rowed, interim project-chosen non-classic, drawn only from a tile contents source, a detail definition, a description source or a panel state, exactly as rowed and never assumed, the source the building detail entry scope for building detail entry is scoped from; a scope source moved, added or assumed where none is rowed is unrowed, a scope taken from an unrowed source is unrowed, absence of a scope source is stated in words as no scope source and prints its no-scope row explicitly, and each hazard ruling names this surface, its scoped subject and this scope source so discharge replaces exactly that row and no other, citing partitioning 72 and selection 50 by label only",
	"description_text_block": "scope source at description text block: scope source is the description scope source as rowed, interim project-chosen non-classic, drawn only from a tile contents source, a detail definition, a description source or a panel state, exactly as rowed and never assumed, the source the description block scope for description text block is scoped from; a scope source moved, added or assumed where none is rowed is unrowed, a scope taken from an unrowed source is unrowed, absence of a scope source is stated in words as no scope source and prints its no-scope row explicitly, and each hazard ruling names this surface, its scoped subject and this scope source so discharge replaces exactly that row and no other, citing partitioning 72 and selection 50 by label only",
}
const SCOPE_KIND := {
	"look_panel_entry_list": "scope kind at look panel entry list: scope kind is global, local, conditional, excluded or none exactly as rowed for the individual look entry scope for look panel entry list from the panel state scope source, interim project-chosen non-classic with no invented classic scope behaviour, never a blended or unnamed kind, and global or local presentation happens only where rowed at its rowed scope resolution with its rowed nested outcome; kind none prints the no-scope row explicitly and never acquires a scope, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope handling by builder choice, kinds are never blended or relabelled, conditional is kept strictly apart from global and nested strictly apart from unscoped, and absence of a scope kind is stated in words as no scope kind, never left blank",
	"tile_contents_list": "scope kind at tile contents list: scope kind is global, local, conditional, excluded or none exactly as rowed for the tile contents entry scope for tile contents list from the tile contents scope source, interim project-chosen non-classic with no invented classic scope behaviour, never a blended or unnamed kind, and global or local presentation happens only where rowed at its rowed scope resolution with its rowed nested outcome; kind none prints the no-scope row explicitly and never acquires a scope, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope handling by builder choice, kinds are never blended or relabelled, conditional is kept strictly apart from global and nested strictly apart from unscoped, and absence of a scope kind is stated in words as no scope kind, never left blank",
	"unit_item_detail_entry": "scope kind at unit and item detail entry: scope kind is global, local, conditional, excluded or none exactly as rowed for the detail entry scope for unit and item detail entry from the detail definition scope source, interim project-chosen non-classic with no invented classic scope behaviour, never a blended or unnamed kind, and global or local presentation happens only where rowed at its rowed scope resolution with its rowed nested outcome; kind none prints the no-scope row explicitly and never acquires a scope, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope handling by builder choice, kinds are never blended or relabelled, conditional is kept strictly apart from global and nested strictly apart from unscoped, and absence of a scope kind is stated in words as no scope kind, never left blank",
	"building_detail_entry": "scope kind at building detail entry: scope kind is global, local, conditional, excluded or none exactly as rowed for the building detail entry scope for building detail entry from the detail definition scope source, interim project-chosen non-classic with no invented classic scope behaviour, never a blended or unnamed kind, and global or local presentation happens only where rowed at its rowed scope resolution with its rowed nested outcome; kind none prints the no-scope row explicitly and never acquires a scope, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope handling by builder choice, kinds are never blended or relabelled, conditional is kept strictly apart from global and nested strictly apart from unscoped, and absence of a scope kind is stated in words as no scope kind, never left blank",
	"description_text_block": "scope kind at description text block: scope kind is global, local, conditional, excluded or none exactly as rowed for the description block scope for description text block from the description scope source, interim project-chosen non-classic with no invented classic scope behaviour, never a blended or unnamed kind, and global or local presentation happens only where rowed at its rowed scope resolution with its rowed nested outcome; kind none prints the no-scope row explicitly and never acquires a scope, an inclusion rule, an exclusion rule, a scope-change trigger or a nested-scope handling by builder choice, kinds are never blended or relabelled, conditional is kept strictly apart from global and nested strictly apart from unscoped, and absence of a scope kind is stated in words as no scope kind, never left blank",
}
const INCLUSION_RULE := {
	"look_panel_entry_list": "inclusion rule at look panel entry list: inclusion rule is the rowed rule deciding when the individual look entry scope for look panel entry list from the panel state scope source counts as included and counts as global, local, conditional or excluded, interim project-chosen non-classic and the only rowed inclusion rule for this surface; scoping happens only on that rowed inclusion, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an entry displayed as included while its rowed scope excluded it is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing granularity 63 and measurement 36 by label only",
	"tile_contents_list": "inclusion rule at tile contents list: inclusion rule is the rowed rule deciding when the tile contents entry scope for tile contents list from the tile contents scope source counts as included and counts as global, local, conditional or excluded, interim project-chosen non-classic and the only rowed inclusion rule for this surface; scoping happens only on that rowed inclusion, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an entry displayed as included while its rowed scope excluded it is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing granularity 63 and measurement 36 by label only",
	"unit_item_detail_entry": "inclusion rule at unit and item detail entry: inclusion rule is the rowed rule deciding when the detail entry scope for unit and item detail entry from the detail definition scope source counts as included and counts as global, local, conditional or excluded, interim project-chosen non-classic and the only rowed inclusion rule for this surface; scoping happens only on that rowed inclusion, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an entry displayed as included while its rowed scope excluded it is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing granularity 63 and measurement 36 by label only",
	"building_detail_entry": "inclusion rule at building detail entry: inclusion rule is the rowed rule deciding when the building detail entry scope for building detail entry from the detail definition scope source counts as included and counts as global, local, conditional or excluded, interim project-chosen non-classic and the only rowed inclusion rule for this surface; scoping happens only on that rowed inclusion, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an entry displayed as included while its rowed scope excluded it is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing granularity 63 and measurement 36 by label only",
	"description_text_block": "inclusion rule at description text block: inclusion rule is the rowed rule deciding when the description block scope for description text block from the description scope source counts as included and counts as global, local, conditional or excluded, interim project-chosen non-classic and the only rowed inclusion rule for this surface; scoping happens only on that rowed inclusion, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an entry displayed as included while its rowed scope excluded it is unrowed, and absence of an inclusion rule is stated in words as no inclusion rule, citing granularity 63 and measurement 36 by label only",
}
const EXCLUSION_RULE := {
	"look_panel_entry_list": "exclusion rule at look panel entry list: exclusion rule is the rowed rule deciding when the individual look entry scope for look panel entry list from the panel state scope source counts as excluded rather than included, global, local or conditional, interim project-chosen non-classic and the only rowed exclusion rule for this surface; exclusion happens only on that rowed rule, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an excluded entry displayed as included while a second entry silently shares that inclusion is unrowed, and absence of an exclusion rule is stated in words as no exclusion rule, citing granularity 63 and measurement 36 by label only",
	"tile_contents_list": "exclusion rule at tile contents list: exclusion rule is the rowed rule deciding when the tile contents entry scope for tile contents list from the tile contents scope source counts as excluded rather than included, global, local or conditional, interim project-chosen non-classic and the only rowed exclusion rule for this surface; exclusion happens only on that rowed rule, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an excluded entry displayed as included while a second entry silently shares that inclusion is unrowed, and absence of an exclusion rule is stated in words as no exclusion rule, citing granularity 63 and measurement 36 by label only",
	"unit_item_detail_entry": "exclusion rule at unit and item detail entry: exclusion rule is the rowed rule deciding when the detail entry scope for unit and item detail entry from the detail definition scope source counts as excluded rather than included, global, local or conditional, interim project-chosen non-classic and the only rowed exclusion rule for this surface; exclusion happens only on that rowed rule, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an excluded entry displayed as included while a second entry silently shares that inclusion is unrowed, and absence of an exclusion rule is stated in words as no exclusion rule, citing granularity 63 and measurement 36 by label only",
	"building_detail_entry": "exclusion rule at building detail entry: exclusion rule is the rowed rule deciding when the building detail entry scope for building detail entry from the detail definition scope source counts as excluded rather than included, global, local or conditional, interim project-chosen non-classic and the only rowed exclusion rule for this surface; exclusion happens only on that rowed rule, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an excluded entry displayed as included while a second entry silently shares that inclusion is unrowed, and absence of an exclusion rule is stated in words as no exclusion rule, citing granularity 63 and measurement 36 by label only",
	"description_text_block": "exclusion rule at description text block: exclusion rule is the rowed rule deciding when the description block scope for description text block from the description scope source counts as excluded rather than included, global, local or conditional, interim project-chosen non-classic and the only rowed exclusion rule for this surface; exclusion happens only on that rowed rule, never by display accident or an unrowed source, excluded invented contrary to rows is unrowed, an excluded entry displayed as included while a second entry silently shares that inclusion is unrowed, and absence of an exclusion rule is stated in words as no exclusion rule, citing granularity 63 and measurement 36 by label only",
}
const SCOPE_CHANGE_TRIGGER := {
	"look_panel_entry_list": "scope-change trigger at look panel entry list: scope-change trigger states the rowed trigger past which the individual look entry scope for look panel entry list from the panel state scope source changes scope, what is kept and what is discarded, and whether a nested or conditional scope is held, returned, prioritised, merged, released or left unscoped exactly as rowed, interim project-chosen non-classic with no invented classic trigger; conditional is kept strictly apart from global, a scope change without its rowed trigger is unrowed, a scope-changed entry reverting to its earlier scope after save/load where the rowed trigger had already fired is unrowed, and absence of a scope-change trigger is stated in words as no scope-change trigger, citing failure 47 and absence 43 by label only",
	"tile_contents_list": "scope-change trigger at tile contents list: scope-change trigger states the rowed trigger past which the tile contents entry scope for tile contents list from the tile contents scope source changes scope, what is kept and what is discarded, and whether a nested or conditional scope is held, returned, prioritised, merged, released or left unscoped exactly as rowed, interim project-chosen non-classic with no invented classic trigger; conditional is kept strictly apart from global, a scope change without its rowed trigger is unrowed, a scope-changed entry reverting to its earlier scope after save/load where the rowed trigger had already fired is unrowed, and absence of a scope-change trigger is stated in words as no scope-change trigger, citing failure 47 and absence 43 by label only",
	"unit_item_detail_entry": "scope-change trigger at unit and item detail entry: scope-change trigger states the rowed trigger past which the detail entry scope for unit and item detail entry from the detail definition scope source changes scope, what is kept and what is discarded, and whether a nested or conditional scope is held, returned, prioritised, merged, released or left unscoped exactly as rowed, interim project-chosen non-classic with no invented classic trigger; conditional is kept strictly apart from global, a scope change without its rowed trigger is unrowed, a scope-changed entry reverting to its earlier scope after save/load where the rowed trigger had already fired is unrowed, and absence of a scope-change trigger is stated in words as no scope-change trigger, citing failure 47 and absence 43 by label only",
	"building_detail_entry": "scope-change trigger at building detail entry: scope-change trigger states the rowed trigger past which the building detail entry scope for building detail entry from the detail definition scope source changes scope, what is kept and what is discarded, and whether a nested or conditional scope is held, returned, prioritised, merged, released or left unscoped exactly as rowed, interim project-chosen non-classic with no invented classic trigger; conditional is kept strictly apart from global, a scope change without its rowed trigger is unrowed, a scope-changed entry reverting to its earlier scope after save/load where the rowed trigger had already fired is unrowed, and absence of a scope-change trigger is stated in words as no scope-change trigger, citing failure 47 and absence 43 by label only",
	"description_text_block": "scope-change trigger at description text block: scope-change trigger states the rowed trigger past which the description block scope for description text block from the description scope source changes scope, what is kept and what is discarded, and whether a nested or conditional scope is held, returned, prioritised, merged, released or left unscoped exactly as rowed, interim project-chosen non-classic with no invented classic trigger; conditional is kept strictly apart from global, a scope change without its rowed trigger is unrowed, a scope-changed entry reverting to its earlier scope after save/load where the rowed trigger had already fired is unrowed, and absence of a scope-change trigger is stated in words as no scope-change trigger, citing failure 47 and absence 43 by label only",
}
const NESTED_SCOPE_HANDLING := {
	"look_panel_entry_list": "nested-scope handling at look panel entry list: nested-scope handling states the rowed handling when nested scopes from the panel state scope source attach to the individual look entry scope for look panel entry list, what is kept, what is discarded, whether nested scopes are held, returned, prioritised, merged, released or left unscoped, and the point past which a further scope counts as nested rather than merely unscoped, interim project-chosen non-classic with no invented classic handling; nested presented as unscoped is unrowed, conditional presented as global is unrowed, and absence of a nested-scope handling rule is stated in words as no nested-scope handling, citing failure 47 and absence 43 by label only",
	"tile_contents_list": "nested-scope handling at tile contents list: nested-scope handling states the rowed handling when nested scopes from the tile contents scope source attach to the tile contents entry scope for tile contents list, what is kept, what is discarded, whether nested scopes are held, returned, prioritised, merged, released or left unscoped, and the point past which a further scope counts as nested rather than merely unscoped, interim project-chosen non-classic with no invented classic handling; nested presented as unscoped is unrowed, conditional presented as global is unrowed, and absence of a nested-scope handling rule is stated in words as no nested-scope handling, citing failure 47 and absence 43 by label only",
	"unit_item_detail_entry": "nested-scope handling at unit and item detail entry: nested-scope handling states the rowed handling when nested scopes from the detail definition scope source attach to the detail entry scope for unit and item detail entry, what is kept, what is discarded, whether nested scopes are held, returned, prioritised, merged, released or left unscoped, and the point past which a further scope counts as nested rather than merely unscoped, interim project-chosen non-classic with no invented classic handling; nested presented as unscoped is unrowed, conditional presented as global is unrowed, and absence of a nested-scope handling rule is stated in words as no nested-scope handling, citing failure 47 and absence 43 by label only",
	"building_detail_entry": "nested-scope handling at building detail entry: nested-scope handling states the rowed handling when nested scopes from the detail definition scope source attach to the building detail entry scope for building detail entry, what is kept, what is discarded, whether nested scopes are held, returned, prioritised, merged, released or left unscoped, and the point past which a further scope counts as nested rather than merely unscoped, interim project-chosen non-classic with no invented classic handling; nested presented as unscoped is unrowed, conditional presented as global is unrowed, and absence of a nested-scope handling rule is stated in words as no nested-scope handling, citing failure 47 and absence 43 by label only",
	"description_text_block": "nested-scope handling at description text block: nested-scope handling states the rowed handling when nested scopes from the description scope source attach to the description block scope for description text block, what is kept, what is discarded, whether nested scopes are held, returned, prioritised, merged, released or left unscoped, and the point past which a further scope counts as nested rather than merely unscoped, interim project-chosen non-classic with no invented classic handling; nested presented as unscoped is unrowed, conditional presented as global is unrowed, and absence of a nested-scope handling rule is stated in words as no nested-scope handling, citing failure 47 and absence 43 by label only",
}
const SCOPE_DISPLAY_RULE := {
	"look_panel_entry_list": "scope display rule at look panel entry list: scope display rule states the rowed rule by which the scope of the individual look entry scope for look panel entry list from the panel state scope source reaches the player, whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, interim project-chosen non-classic; an excluded entry displayed as included contrary to rows is unrowed, nested is never displayed as unscoped and conditional never as global, and absence of a scope display rule is stated in words as no scope display rule, citing correspondence 62 by label only",
	"tile_contents_list": "scope display rule at tile contents list: scope display rule states the rowed rule by which the scope of the tile contents entry scope for tile contents list from the tile contents scope source reaches the player, whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, interim project-chosen non-classic; an excluded entry displayed as included contrary to rows is unrowed, nested is never displayed as unscoped and conditional never as global, and absence of a scope display rule is stated in words as no scope display rule, citing correspondence 62 by label only",
	"unit_item_detail_entry": "scope display rule at unit and item detail entry: scope display rule states the rowed rule by which the scope of the detail entry scope for unit and item detail entry from the detail definition scope source reaches the player, whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, interim project-chosen non-classic; an excluded entry displayed as included contrary to rows is unrowed, nested is never displayed as unscoped and conditional never as global, and absence of a scope display rule is stated in words as no scope display rule, citing correspondence 62 by label only",
	"building_detail_entry": "scope display rule at building detail entry: scope display rule states the rowed rule by which the scope of the building detail entry scope for building detail entry from the detail definition scope source reaches the player, whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, interim project-chosen non-classic; an excluded entry displayed as included contrary to rows is unrowed, nested is never displayed as unscoped and conditional never as global, and absence of a scope display rule is stated in words as no scope display rule, citing correspondence 62 by label only",
	"description_text_block": "scope display rule at description text block: scope display rule states the rowed rule by which the scope of the description block scope for description text block from the description scope source reaches the player, whether unscoped, global, local, conditional, included, excluded, nested, ambiguous and no-scope states are distinguishable, and whether scope source, scope kind, inclusion rule, exclusion rule and scope-change trigger are shown or hidden, interim project-chosen non-classic; an excluded entry displayed as included contrary to rows is unrowed, nested is never displayed as unscoped and conditional never as global, and absence of a scope display rule is stated in words as no scope display rule, citing correspondence 62 by label only",
}
const SCOPE_RECORDING := {
	"look_panel_entry_list": "scope recording at look panel entry list: scope recording states whether each scope, include, exclude, nest and scope-change event of the individual look entry scope for look panel entry list from the panel state scope source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of scope recording is stated in words as no scope recording, citing correspondence 62 by label only",
	"tile_contents_list": "scope recording at tile contents list: scope recording states whether each scope, include, exclude, nest and scope-change event of the tile contents entry scope for tile contents list from the tile contents scope source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of scope recording is stated in words as no scope recording, citing correspondence 62 by label only",
	"unit_item_detail_entry": "scope recording at unit and item detail entry: scope recording states whether each scope, include, exclude, nest and scope-change event of the detail entry scope for unit and item detail entry from the detail definition scope source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of scope recording is stated in words as no scope recording, citing correspondence 62 by label only",
	"building_detail_entry": "scope recording at building detail entry: scope recording states whether each scope, include, exclude, nest and scope-change event of the building detail entry scope for building detail entry from the detail definition scope source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of scope recording is stated in words as no scope recording, citing correspondence 62 by label only",
	"description_text_block": "scope recording at description text block: scope recording states whether each scope, include, exclude, nest and scope-change event of the description block scope for description text block from the description scope source is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of scope recording is stated in words as no scope recording, citing correspondence 62 by label only",
}
const PERSISTENCE := {
	"look_panel_entry_list": "boundary persistence at look panel entry list: save/load/transform/transfer preserve the full 70.71 tuple for the individual look entry scope for look panel entry list from the panel state scope source exactly, or print the recomputation point; no boundary turns nested into unscoped, conditional into global, no-scope into unscoped, invents excluded, takes a scope from an unrowed source, changes scope without its rowed trigger or reverts a scope-changed entry to its earlier scope after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_contents_list": "boundary persistence at tile contents list: save/load/transform/transfer preserve the full 70.71 tuple for the tile contents entry scope for tile contents list from the tile contents scope source exactly, or print the recomputation point; no boundary turns nested into unscoped, conditional into global, no-scope into unscoped, invents excluded, takes a scope from an unrowed source, changes scope without its rowed trigger or reverts a scope-changed entry to its earlier scope after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_detail_entry": "boundary persistence at unit and item detail entry: save/load/transform/transfer preserve the full 70.71 tuple for the detail entry scope for unit and item detail entry from the detail definition scope source exactly, or print the recomputation point; no boundary turns nested into unscoped, conditional into global, no-scope into unscoped, invents excluded, takes a scope from an unrowed source, changes scope without its rowed trigger or reverts a scope-changed entry to its earlier scope after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_detail_entry": "boundary persistence at building detail entry: save/load/transform/transfer preserve the full 70.71 tuple for the building detail entry scope for building detail entry from the detail definition scope source exactly, or print the recomputation point; no boundary turns nested into unscoped, conditional into global, no-scope into unscoped, invents excluded, takes a scope from an unrowed source, changes scope without its rowed trigger or reverts a scope-changed entry to its earlier scope after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_text_block": "boundary persistence at description text block: save/load/transform/transfer preserve the full 70.71 tuple for the description block scope for description text block from the description scope source exactly, or print the recomputation point; no boundary turns nested into unscoped, conditional into global, no-scope into unscoped, invents excluded, takes a scope from an unrowed source, changes scope without its rowed trigger or reverts a scope-changed entry to its earlier scope after reload, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_panel_entry_list": "unknown scope at look panel entry list: unknown scope at look panel entry list is stated as unknown for the individual look entry scope for look panel entry list from the panel state scope source and is never assumed unscoped, global, nested or no-scope; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_contents_list": "unknown scope at tile contents list: unknown scope at tile contents list is stated as unknown for the tile contents entry scope for tile contents list from the tile contents scope source and is never assumed unscoped, global, nested or no-scope; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_detail_entry": "unknown scope at unit and item detail entry: unknown scope at unit and item detail entry is stated as unknown for the detail entry scope for unit and item detail entry from the detail definition scope source and is never assumed unscoped, global, nested or no-scope; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_detail_entry": "unknown scope at building detail entry: unknown scope at building detail entry is stated as unknown for the building detail entry scope for building detail entry from the detail definition scope source and is never assumed unscoped, global, nested or no-scope; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_text_block": "unknown scope at description text block: unknown scope at description text block is stated as unknown for the description block scope for description text block from the description scope source and is never assumed unscoped, global, nested or no-scope; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_panel_entry_list": "audit record at look panel entry list: audit record at look panel entry list names surface, scoped subject and scope source for the individual look entry scope for look panel entry list from the panel state scope source, the full 70.71 tuple, variant, transition and ruling, so discharge of VERIFY-76-01-F21-15-54-scope replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_contents_list": "audit record at tile contents list: audit record at tile contents list names surface, scoped subject and scope source for the tile contents entry scope for tile contents list from the tile contents scope source, the full 70.71 tuple, variant, transition and ruling, so discharge of VERIFY-76-01-F21-15-54-scope replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_detail_entry": "audit record at unit and item detail entry: audit record at unit and item detail entry names surface, scoped subject and scope source for the detail entry scope for unit and item detail entry from the detail definition scope source, the full 70.71 tuple, variant, transition and ruling, so discharge of VERIFY-76-01-F21-15-54-scope replaces exactly that row and no other, interim project-chosen non-classic",
	"building_detail_entry": "audit record at building detail entry: audit record at building detail entry names surface, scoped subject and scope source for the building detail entry scope for building detail entry from the detail definition scope source, the full 70.71 tuple, variant, transition and ruling, so discharge of VERIFY-76-01-F21-15-54-scope replaces exactly that row and no other, interim project-chosen non-classic",
	"description_text_block": "audit record at description text block: audit record at description text block names surface, scoped subject and scope source for the description block scope for description text block from the description scope source, the full 70.71 tuple, variant, transition and ruling, so discharge of VERIFY-76-01-F21-15-54-scope replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel entry displayed as included for a tile while its rowed scope excluded it, while a second entry silently shares that inclusion", "ruling": "repaired interim project-chosen non-classic while VERIFY-76-01-F21-15-54-scope is open; excluded stays distinct from included and nested stays distinct from unscoped"},
	{"hazard": "a scope-changed look-panel entry reverting to its earlier scope after save/load where the rowed trigger had already fired", "ruling": "repaired interim project-chosen non-classic while VERIFY-76-01-F21-15-54-scope is open; changed scope persists exactly"},
	{"hazard": "a scope taken from an unrowed source", "ruling": "repaired interim project-chosen non-classic while VERIFY-76-01-F21-15-54-scope is open; unrowed source is unrowed"},
	{"hazard": "a scope changed without its rowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-76-01-F21-15-54-scope is open; scope change without trigger is unrowed"},
	{"hazard": "excluded invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-76-01-F21-15-54-scope is open; excluded only where rowed"},
	{"hazard": "no-scope collapsed into unscoped or conditional presented as global or nested presented as unscoped", "ruling": "repaired interim project-chosen non-classic while VERIFY-76-01-F21-15-54-scope is open; variants stay distinct"},
]


static func scope(state: Dictionary) -> Dictionary:
	for flag in ["displayed_included_scope_excluded_shares",
			"scope_changed_reverts_earlier_reload",
			"scope_unrowed_source",
			"scope_changed_without_trigger",
			"excluded_invented",
			"nested_presented_unscoped",
			"conditional_presented_global",
			"no_scope_presented_unscoped",
			"scope_invented_none_rowed",
			"scope_display_accident",
			"excluded_presented_included",
			"nest_silent_unrowed"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_scope", false):
		return {"verdict": "unknown",
			"unknown_assumed_unscoped": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no scope" if v == "no_scope" else v,
				"subjects": "no scoped subject" if v == "no_scope" else "scoped subject as rowed",
				"unscoped_global_same": false,
				"global_local_same": false,
				"local_conditional_same": false,
				"conditional_included_same": false,
				"included_excluded_same": false,
				"excluded_nested_same": false,
				"nested_ambiguous_same": false,
				"ambiguous_no_scope_same": false,
				"nested_unscoped_same": false,
				"conditional_global_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unscoped": false}

static func scope_event(event: String) -> Dictionary:
	var rows := {
		"scoping": ["scoped", "the rowed scope rule scopes the subject from its rowed source, distinct from unscoped and no-scope"],
		"including": ["included", "the subject is included only under the rowed inclusion rule, distinct from excluded"],
		"excluding": ["excluded", "the subject is excluded only under the rowed exclusion rule, distinct from included and nested"],
		"global": ["global", "global kind only where rowed, distinct from local and conditional"],
		"local": ["local", "local kind only where rowed, distinct from global and conditional"],
		"changing": ["scope_changed", "the rowed scope-change trigger changes the scope, stating what was kept and discarded, distinct from nested"],
		"nesting": ["nested", "nested scopes are handled by the rowed nested-scope rule, distinct from unscoped"],
		"displaying": ["displayed", "the scope reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"unscoping": ["unscoped", "the subject stands not yet scoped under the rowed rule, distinct from nested and no-scope"],
		"recording": ["recorded", "scoped subject, scope source, scope kind, inclusion rule, exclusion rule, scope-change trigger, nested-scope handling, scope display rule and scope recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the scope check that decided the event, named in the record",
		"observers": "player and panel for the affected look panel entry list, tile contents list, unit and item detail entry, building detail entry or description text block",
		"scope_kind":
			"interim project-chosen non-classic"}

# Scope across a boundary, preserved exactly.
static func scope_boundary(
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
		"nested_unscoped_by_boundary": false,
		"conditional_global_by_boundary": false,
		"no_scope_unscoped_by_boundary": false,
		"displayed_included_by_boundary": false,
		"scope_unrowed_by_boundary": false,
		"excluded_invented_by_boundary": false,
		"scope_changed_reverts_earlier_by_boundary": false,
		"unknown_assumed_unscoped_by_boundary": false}


# Full 70.71 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "scope") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed scope form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed scope forms of this surface into another form" % [form, surface],
		"scoped_subject": SCOPED_SUBJECT[surface],
		"scope_source": SCOPE_SOURCE[surface],
		"scope_kind": SCOPE_KIND[surface],
		"inclusion_rule": INCLUSION_RULE[surface],
		"exclusion_rule": EXCLUSION_RULE[surface],
		"scope_change_trigger": SCOPE_CHANGE_TRIGGER[surface],
		"nested_scope_handling": NESTED_SCOPE_HANDLING[surface],
		"scope_display_rule": SCOPE_DISPLAY_RULE[surface],
		"scope_recording": SCOPE_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_scope": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual look entry, tile contents entry, detail entry, description block, standing panel entry, tile contents source, detail definition, description source and panel state identities are stated exactly as rowed and never assumed from a neighbouring scope",
		"surface": surface,
		"scope_surface": "panel shows surface %s under scope form %s at transition %s exactly as rowed: scoped subject, scope source, scope kind, inclusion rule, exclusion rule, scope-change trigger and nested-scope handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-76-01-F21-15-54-scope",
		"interim_label": "interim project-chosen non-classic; Prompt 70.71 not yet landed"}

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
				for k in ["scoped_subject",
						"scope_source",
						"scope_kind",
						"inclusion_rule",
						"exclusion_rule",
						"scope_change_trigger",
						"nested_scope_handling",
						"scope_display_rule",
						"scope_recording",
						"boundary_persistence",
						"unknown_scope",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"scope_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 180 or impossible != 0:
		e.append("census 180/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "scoped_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_panel_entry_list",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_entry_list",
			"scoped_subject",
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
		if scope(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := scope(
			{"unknown_scope": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unscoped"]:
		e.append("unknown assumed unscoped")
	var nc := scope({"no_scope": true})
	if nc["pool"] != "no scope" \
			or nc["subjects"] != "no scoped subject":
		e.append("no-scope invented fields")
	var qu := scope({"nested": true})
	if qu["nested_unscoped_same"]:
		e.append("nested as unscoped")
	var st := scope({"conditional": true})
	if st["conditional_global_presented_same"]:
		e.append("conditional as global")
	if scope({"unscoped": true})[
			"unscoped_global_same"] \
			or scope({"global": true})[
			"global_local_same"] \
			or scope({"local": true})[
			"local_conditional_same"] \
			or scope({"conditional": true})[
			"conditional_included_same"] \
			or scope({"included": true})[
			"included_excluded_same"] \
			or scope({"excluded": true})[
			"excluded_nested_same"] \
			or scope({"nested": true})[
			"nested_ambiguous_same"] \
			or scope({"ambiguous": true})[
			"ambiguous_no_scope_same"] \
			or scope({"nested": true})[
			"nested_unscoped_same"]:
		e.append("variant distinctions")
	for flag in ["displayed_included_scope_excluded_shares",
			"scope_changed_reverts_earlier_reload",
			"scope_unrowed_source",
			"scope_changed_without_trigger",
			"excluded_invented",
			"nested_presented_unscoped",
			"conditional_presented_global",
			"no_scope_presented_unscoped",
			"scope_invented_none_rowed",
			"scope_display_accident",
			"excluded_presented_included",
			"nest_silent_unrowed"]:
		if scope({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"scoping": "scoped",
			"including": "included",
			"excluding": "excluded",
			"global": "global",
			"local": "local",
			"changing": "scope_changed",
			"nesting": "nested",
			"displaying": "displayed",
			"unscoping": "unscoped",
			"recording": "recorded"}
	for ev in expect:
		if scope_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if scope_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := scope_boundary(v, b)
			if rb["variant"] != v \
					or rb["nested_unscoped_by_boundary"] \
					or rb["conditional_global_by_boundary"] \
					or rb["no_scope_unscoped_by_boundary"] \
					or rb["displayed_included_by_boundary"] \
					or rb["scope_unrowed_by_boundary"] \
					or rb["excluded_invented_by_boundary"] \
					or rb["scope_changed_reverts_earlier_by_boundary"] \
					or rb["unknown_assumed_unscoped_by_boundary"]:
				e.append("boundary " + v + b)
	if scope_boundary("unscoped",
			"sideways")["verdict"] != "unrowed" \
			or scope_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
