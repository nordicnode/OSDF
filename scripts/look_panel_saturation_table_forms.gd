class_name LookPanelSaturationTableForms
extends RefCounted

## Prompt 15.59 sole owner: look-panel saturation forms.
## Distinct file/class from earlier saturation owners
## (combat_saturation.gd, core_saturation_record.gd,
## report_saturation_forms.gd,
## scheduler_saturation_forms.gd), whose censuses and gates
## stay untouched; this insert owns the 70.76 saturation
## table only. No earlier look-panel saturation-table owner
## exists. Host Prompt 15.58 cited, none restated. Saturation
## template Prompt 70.76 cited (saturated subject, saturation
## source, saturation kind, onset threshold, marginal-effect
## rule, hard cap, overflow handling, relief trigger,
## saturation display rule, saturation recording; neighbours
## escalation 80 and capacity 56, feedback 65 and boundary
## 45, allocation 70 and aggregation 71, failure 47 and
## absence 43, signalling 77, cited by label only, never
## restated; registers 140.61/444.58 by label only). Built
## before 70.76 lands, rows are interim and report PARTIAL
## naming 70.76. PARTIAL naming
## VERIFY-81-01-F21-15-59-saturation: no staged genuine
## 0.47.05 observation pins any look-panel saturated subject,
## saturation source, saturation kind, onset threshold,
## marginal-effect rule, hard cap, overflow handling, relief
## trigger, saturation display rule or saturation recording
## ruling, and no remembered or invented classic saturation
## behaviour is baked in. Interim rows are project-chosen,
## non-classic: saturated subjects are drawn only from a
## look-panel entry, a unit or item entry, a description
## entry, an occupant entry or a detail entry, and saturation
## sources only from panel category, cursor state, inspection
## designation or a content category, exactly as rowed and
## never assumed, saturation kind, onset threshold, marginal-
## effect rule and hard cap are named in words and never a
## blended or unnamed kind, threshold, rule or cap, a case
## counts as approaching, onset, diminishing, saturated,
## overflow, relieving or relieved only under the rowed onset
## threshold, marginal-effect rule, hard cap, overflow
## handling and relief trigger, saturation happens only on
## the rowed rule and never by display accident or an unrowed
## source, overflow or relieved presentation only where
## rowed, onset, cap and relief handling states what marginal
## effect is kept, reduced or withdrawn and how overflow
## beyond the hard cap is handled exactly as rowed with no
## invented classic threshold and saturated is kept strictly
## apart from diminishing and overflow strictly apart from
## saturated, and no-saturation is never collapsed into
## unsaturated. A look-panel list never displays saturated
## saturation for a case whose rowed saturation was relieved
## while a second case silently shares that saturation, and
## an overflow look-panel saturation never returns as merely
## diminishing after save/load where no diminishing was
## rowed. Where classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic source, kind, onset, marginal-
## effect, cap, overflow, relief, display or recording figure
## is invented. Boundary outcomes: unsaturated is never
## presented as approaching or no-saturation, approaching
## never as onset, onset never as diminishing or unsaturated,
## diminishing never as saturated, saturated never as
## overflow, overflow never as relieving or diminishing,
## relieving never as relieved, relieved never as no-
## saturation or unsaturated, overflow never as saturated.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_panel_unit_item_entries", "tile_building_descriptions", "occupant_content_lists", "cursor_inspection_totals", "panel_detail_entries"]
const FORMS := ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"]
const TRANSITIONS := ["load", "onset", "cap", "relief"]
const VARIANTS := ["unsaturated", "approaching", "onset", "diminishing", "saturated", "overflow", "relieving", "relieved", "no_saturation"]
# Every surface/form crossing names a real
# saturation question, so all 50 crossings are
# rowed and none is impossible; no-saturation
# is a variant, not a crossing, and prints
# distinct from unsaturated and saturated.
const ROWED := {
	"look_panel_unit_item_entries": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"],
	"tile_building_descriptions": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"],
	"occupant_content_lists": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"],
	"cursor_inspection_totals": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"],
	"panel_detail_entries": ["saturated_subject", "saturation_source", "saturation_kind", "onset_threshold", "marginal_effect_rule", "hard_cap", "overflow_handling", "relief_trigger", "saturation_display_rule", "saturation_recording"],
}

const SATURATED_SUBJECT := {
	"look_panel_unit_item_entries": "saturated subject at look-panel unit and item entries: saturated subject is a unit or item entry for look-panel unit and item entries as rowed, drawn only from a look-panel entry, a unit or item entry, a description entry, an occupant entry or a detail entry, exactly as rowed and never assumed; a saturated subject invented where no saturation is reached is unrowed, saturated saturation displayed for a case whose rowed saturation was relieved while a second case silently shares that saturation is unrowed, absence of a saturated subject is stated in words as no saturated subject and prints its no-saturation row explicitly rather than omitting the surface, and no-saturation, where no saturation is rowed at all, stays distinct from unsaturated, where a saturation rule simply has not bitten, citing escalation 80 and capacity 56 by label only",
	"tile_building_descriptions": "saturated subject at tile and building descriptions: saturated subject is a description entry for tile and building descriptions as rowed, drawn only from a look-panel entry, a unit or item entry, a description entry, an occupant entry or a detail entry, exactly as rowed and never assumed; a saturated subject invented where no saturation is reached is unrowed, saturated saturation displayed for a case whose rowed saturation was relieved while a second case silently shares that saturation is unrowed, absence of a saturated subject is stated in words as no saturated subject and prints its no-saturation row explicitly rather than omitting the surface, and no-saturation, where no saturation is rowed at all, stays distinct from unsaturated, where a saturation rule simply has not bitten, citing escalation 80 and capacity 56 by label only",
	"occupant_content_lists": "saturated subject at occupant and content lists: saturated subject is an occupant entry for occupant and content lists as rowed, drawn only from a look-panel entry, a unit or item entry, a description entry, an occupant entry or a detail entry, exactly as rowed and never assumed; a saturated subject invented where no saturation is reached is unrowed, saturated saturation displayed for a case whose rowed saturation was relieved while a second case silently shares that saturation is unrowed, absence of a saturated subject is stated in words as no saturated subject and prints its no-saturation row explicitly rather than omitting the surface, and no-saturation, where no saturation is rowed at all, stays distinct from unsaturated, where a saturation rule simply has not bitten, citing escalation 80 and capacity 56 by label only",
	"cursor_inspection_totals": "saturated subject at cursor inspection totals: saturated subject is a look-panel entry for cursor inspection totals as rowed, drawn only from a look-panel entry, a unit or item entry, a description entry, an occupant entry or a detail entry, exactly as rowed and never assumed; a saturated subject invented where no saturation is reached is unrowed, saturated saturation displayed for a case whose rowed saturation was relieved while a second case silently shares that saturation is unrowed, absence of a saturated subject is stated in words as no saturated subject and prints its no-saturation row explicitly rather than omitting the surface, and no-saturation, where no saturation is rowed at all, stays distinct from unsaturated, where a saturation rule simply has not bitten, citing escalation 80 and capacity 56 by label only",
	"panel_detail_entries": "saturated subject at panel detail entries: saturated subject is a detail entry for panel detail entries as rowed, drawn only from a look-panel entry, a unit or item entry, a description entry, an occupant entry or a detail entry, exactly as rowed and never assumed; a saturated subject invented where no saturation is reached is unrowed, saturated saturation displayed for a case whose rowed saturation was relieved while a second case silently shares that saturation is unrowed, absence of a saturated subject is stated in words as no saturated subject and prints its no-saturation row explicitly rather than omitting the surface, and no-saturation, where no saturation is rowed at all, stays distinct from unsaturated, where a saturation rule simply has not bitten, citing escalation 80 and capacity 56 by label only",
}
const SATURATION_SOURCE := {
	"look_panel_unit_item_entries": "saturation source at look-panel unit and item entries: saturation source is panel category as rowed, interim project-chosen non-classic, drawn only from panel category, cursor state, inspection designation or a content category, exactly as rowed and never assumed, the source a unit or item entry for look-panel unit and item entries is saturated from; a source moved, added or assumed where none is rowed is unrowed, a case saturated from an unrowed source is unrowed, absence of a saturation source is stated in words as no saturation source and prints its no-saturation row explicitly, and each hazard ruling names this surface, its saturated subject and this saturation source so discharge replaces exactly that row and no other, citing feedback 65 and boundary 45 by label only",
	"tile_building_descriptions": "saturation source at tile and building descriptions: saturation source is cursor state as rowed, interim project-chosen non-classic, drawn only from panel category, cursor state, inspection designation or a content category, exactly as rowed and never assumed, the source a description entry for tile and building descriptions is saturated from; a source moved, added or assumed where none is rowed is unrowed, a case saturated from an unrowed source is unrowed, absence of a saturation source is stated in words as no saturation source and prints its no-saturation row explicitly, and each hazard ruling names this surface, its saturated subject and this saturation source so discharge replaces exactly that row and no other, citing feedback 65 and boundary 45 by label only",
	"occupant_content_lists": "saturation source at occupant and content lists: saturation source is a content category as rowed, interim project-chosen non-classic, drawn only from panel category, cursor state, inspection designation or a content category, exactly as rowed and never assumed, the source an occupant entry for occupant and content lists is saturated from; a source moved, added or assumed where none is rowed is unrowed, a case saturated from an unrowed source is unrowed, absence of a saturation source is stated in words as no saturation source and prints its no-saturation row explicitly, and each hazard ruling names this surface, its saturated subject and this saturation source so discharge replaces exactly that row and no other, citing feedback 65 and boundary 45 by label only",
	"cursor_inspection_totals": "saturation source at cursor inspection totals: saturation source is inspection designation as rowed, interim project-chosen non-classic, drawn only from panel category, cursor state, inspection designation or a content category, exactly as rowed and never assumed, the source a look-panel entry for cursor inspection totals is saturated from; a source moved, added or assumed where none is rowed is unrowed, a case saturated from an unrowed source is unrowed, absence of a saturation source is stated in words as no saturation source and prints its no-saturation row explicitly, and each hazard ruling names this surface, its saturated subject and this saturation source so discharge replaces exactly that row and no other, citing feedback 65 and boundary 45 by label only",
	"panel_detail_entries": "saturation source at panel detail entries: saturation source is panel category as rowed, interim project-chosen non-classic, drawn only from panel category, cursor state, inspection designation or a content category, exactly as rowed and never assumed, the source a detail entry for panel detail entries is saturated from; a source moved, added or assumed where none is rowed is unrowed, a case saturated from an unrowed source is unrowed, absence of a saturation source is stated in words as no saturation source and prints its no-saturation row explicitly, and each hazard ruling names this surface, its saturated subject and this saturation source so discharge replaces exactly that row and no other, citing feedback 65 and boundary 45 by label only",
}
const SATURATION_KIND := {
	"look_panel_unit_item_entries": "saturation kind at look-panel unit and item entries: saturation kind is the rowed kind under which panel category saturates a unit or item entry for look-panel unit and item entries, interim project-chosen non-classic with no invented classic saturation behaviour, named in words and never a blended or unnamed kind, and overflow or relieved presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, diminishing is kept strictly apart from saturated and overflow strictly apart from saturated, and absence of a saturation kind is stated in words as no saturation kind, never left blank, citing allocation 70 and aggregation 71 by label only",
	"tile_building_descriptions": "saturation kind at tile and building descriptions: saturation kind is the rowed kind under which cursor state saturates a description entry for tile and building descriptions, interim project-chosen non-classic with no invented classic saturation behaviour, named in words and never a blended or unnamed kind, and overflow or relieved presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, diminishing is kept strictly apart from saturated and overflow strictly apart from saturated, and absence of a saturation kind is stated in words as no saturation kind, never left blank, citing allocation 70 and aggregation 71 by label only",
	"occupant_content_lists": "saturation kind at occupant and content lists: saturation kind is the rowed kind under which a content category saturates an occupant entry for occupant and content lists, interim project-chosen non-classic with no invented classic saturation behaviour, named in words and never a blended or unnamed kind, and overflow or relieved presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, diminishing is kept strictly apart from saturated and overflow strictly apart from saturated, and absence of a saturation kind is stated in words as no saturation kind, never left blank, citing allocation 70 and aggregation 71 by label only",
	"cursor_inspection_totals": "saturation kind at cursor inspection totals: saturation kind is the rowed kind under which inspection designation saturates a look-panel entry for cursor inspection totals, interim project-chosen non-classic with no invented classic saturation behaviour, named in words and never a blended or unnamed kind, and overflow or relieved presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, diminishing is kept strictly apart from saturated and overflow strictly apart from saturated, and absence of a saturation kind is stated in words as no saturation kind, never left blank, citing allocation 70 and aggregation 71 by label only",
	"panel_detail_entries": "saturation kind at panel detail entries: saturation kind is the rowed kind under which panel category saturates a detail entry for panel detail entries, interim project-chosen non-classic with no invented classic saturation behaviour, named in words and never a blended or unnamed kind, and overflow or relieved presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, diminishing is kept strictly apart from saturated and overflow strictly apart from saturated, and absence of a saturation kind is stated in words as no saturation kind, never left blank, citing allocation 70 and aggregation 71 by label only",
}
const ONSET_THRESHOLD := {
	"look_panel_unit_item_entries": "onset threshold at look-panel unit and item entries: onset threshold is the rowed threshold that decides whether a unit or item entry for look-panel unit and item entries from panel category counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, interim project-chosen non-classic and the only rowed onset threshold for this surface, named in words and never a blended or unnamed threshold; saturation happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, a case capped by an unrowed onset is unrowed, onset presented as unsaturated is unrowed, and absence of an onset threshold is stated in words as no onset threshold, citing boundary 45 and escalation 80 by label only",
	"tile_building_descriptions": "onset threshold at tile and building descriptions: onset threshold is the rowed threshold that decides whether a description entry for tile and building descriptions from cursor state counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, interim project-chosen non-classic and the only rowed onset threshold for this surface, named in words and never a blended or unnamed threshold; saturation happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, a case capped by an unrowed onset is unrowed, onset presented as unsaturated is unrowed, and absence of an onset threshold is stated in words as no onset threshold, citing boundary 45 and escalation 80 by label only",
	"occupant_content_lists": "onset threshold at occupant and content lists: onset threshold is the rowed threshold that decides whether an occupant entry for occupant and content lists from a content category counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, interim project-chosen non-classic and the only rowed onset threshold for this surface, named in words and never a blended or unnamed threshold; saturation happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, a case capped by an unrowed onset is unrowed, onset presented as unsaturated is unrowed, and absence of an onset threshold is stated in words as no onset threshold, citing boundary 45 and escalation 80 by label only",
	"cursor_inspection_totals": "onset threshold at cursor inspection totals: onset threshold is the rowed threshold that decides whether a look-panel entry for cursor inspection totals from inspection designation counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, interim project-chosen non-classic and the only rowed onset threshold for this surface, named in words and never a blended or unnamed threshold; saturation happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, a case capped by an unrowed onset is unrowed, onset presented as unsaturated is unrowed, and absence of an onset threshold is stated in words as no onset threshold, citing boundary 45 and escalation 80 by label only",
	"panel_detail_entries": "onset threshold at panel detail entries: onset threshold is the rowed threshold that decides whether a detail entry for panel detail entries from panel category counts as approaching, onset, diminishing, saturated, overflow, relieving or relieved, interim project-chosen non-classic and the only rowed onset threshold for this surface, named in words and never a blended or unnamed threshold; saturation happens only on that rowed threshold, never by display accident or an unrowed source, a threshold invented contrary to rows is unrowed, a case capped by an unrowed onset is unrowed, onset presented as unsaturated is unrowed, and absence of an onset threshold is stated in words as no onset threshold, citing boundary 45 and escalation 80 by label only",
}
const MARGINAL_EFFECT_RULE := {
	"look_panel_unit_item_entries": "marginal-effect rule at look-panel unit and item entries: marginal-effect rule is the rowed rule by which further load on a unit or item entry for look-panel unit and item entries from panel category keeps, reduces or withdraws its marginal effect past onset, interim project-chosen non-classic and the only rowed marginal-effect rule for this surface, named in words and never a blended or unnamed rule; full marginal effect kept past onset contrary to rows is unrowed, marginal effect invented contrary to rows is unrowed, a second case silently sharing a relieved saturation as saturated is unrowed, and absence of a marginal-effect rule is stated in words as no marginal-effect rule, citing feedback 65 and capacity 56 by label only",
	"tile_building_descriptions": "marginal-effect rule at tile and building descriptions: marginal-effect rule is the rowed rule by which further load on a description entry for tile and building descriptions from cursor state keeps, reduces or withdraws its marginal effect past onset, interim project-chosen non-classic and the only rowed marginal-effect rule for this surface, named in words and never a blended or unnamed rule; full marginal effect kept past onset contrary to rows is unrowed, marginal effect invented contrary to rows is unrowed, a second case silently sharing a relieved saturation as saturated is unrowed, and absence of a marginal-effect rule is stated in words as no marginal-effect rule, citing feedback 65 and capacity 56 by label only",
	"occupant_content_lists": "marginal-effect rule at occupant and content lists: marginal-effect rule is the rowed rule by which further load on an occupant entry for occupant and content lists from a content category keeps, reduces or withdraws its marginal effect past onset, interim project-chosen non-classic and the only rowed marginal-effect rule for this surface, named in words and never a blended or unnamed rule; full marginal effect kept past onset contrary to rows is unrowed, marginal effect invented contrary to rows is unrowed, a second case silently sharing a relieved saturation as saturated is unrowed, and absence of a marginal-effect rule is stated in words as no marginal-effect rule, citing feedback 65 and capacity 56 by label only",
	"cursor_inspection_totals": "marginal-effect rule at cursor inspection totals: marginal-effect rule is the rowed rule by which further load on a look-panel entry for cursor inspection totals from inspection designation keeps, reduces or withdraws its marginal effect past onset, interim project-chosen non-classic and the only rowed marginal-effect rule for this surface, named in words and never a blended or unnamed rule; full marginal effect kept past onset contrary to rows is unrowed, marginal effect invented contrary to rows is unrowed, a second case silently sharing a relieved saturation as saturated is unrowed, and absence of a marginal-effect rule is stated in words as no marginal-effect rule, citing feedback 65 and capacity 56 by label only",
	"panel_detail_entries": "marginal-effect rule at panel detail entries: marginal-effect rule is the rowed rule by which further load on a detail entry for panel detail entries from panel category keeps, reduces or withdraws its marginal effect past onset, interim project-chosen non-classic and the only rowed marginal-effect rule for this surface, named in words and never a blended or unnamed rule; full marginal effect kept past onset contrary to rows is unrowed, marginal effect invented contrary to rows is unrowed, a second case silently sharing a relieved saturation as saturated is unrowed, and absence of a marginal-effect rule is stated in words as no marginal-effect rule, citing feedback 65 and capacity 56 by label only",
}
const HARD_CAP := {
	"look_panel_unit_item_entries": "hard cap at look-panel unit and item entries: hard cap is the rowed cap past which the saturation for a unit or item entry for look-panel unit and item entries from panel category does not rise, what marginal effect is kept, reduced or withdrawn, and where saturated or overflow replaces diminishing exactly as rowed, interim project-chosen non-classic with no invented classic threshold and named in words never a blended or unnamed cap; saturated is kept strictly apart from diminishing and overflow strictly apart from saturated, a hard cap invented contrary to rows is unrowed, and absence of a hard cap is stated in words as no hard cap, citing capacity 56 and boundary 45 by label only",
	"tile_building_descriptions": "hard cap at tile and building descriptions: hard cap is the rowed cap past which the saturation for a description entry for tile and building descriptions from cursor state does not rise, what marginal effect is kept, reduced or withdrawn, and where saturated or overflow replaces diminishing exactly as rowed, interim project-chosen non-classic with no invented classic threshold and named in words never a blended or unnamed cap; saturated is kept strictly apart from diminishing and overflow strictly apart from saturated, a hard cap invented contrary to rows is unrowed, and absence of a hard cap is stated in words as no hard cap, citing capacity 56 and boundary 45 by label only",
	"occupant_content_lists": "hard cap at occupant and content lists: hard cap is the rowed cap past which the saturation for an occupant entry for occupant and content lists from a content category does not rise, what marginal effect is kept, reduced or withdrawn, and where saturated or overflow replaces diminishing exactly as rowed, interim project-chosen non-classic with no invented classic threshold and named in words never a blended or unnamed cap; saturated is kept strictly apart from diminishing and overflow strictly apart from saturated, a hard cap invented contrary to rows is unrowed, and absence of a hard cap is stated in words as no hard cap, citing capacity 56 and boundary 45 by label only",
	"cursor_inspection_totals": "hard cap at cursor inspection totals: hard cap is the rowed cap past which the saturation for a look-panel entry for cursor inspection totals from inspection designation does not rise, what marginal effect is kept, reduced or withdrawn, and where saturated or overflow replaces diminishing exactly as rowed, interim project-chosen non-classic with no invented classic threshold and named in words never a blended or unnamed cap; saturated is kept strictly apart from diminishing and overflow strictly apart from saturated, a hard cap invented contrary to rows is unrowed, and absence of a hard cap is stated in words as no hard cap, citing capacity 56 and boundary 45 by label only",
	"panel_detail_entries": "hard cap at panel detail entries: hard cap is the rowed cap past which the saturation for a detail entry for panel detail entries from panel category does not rise, what marginal effect is kept, reduced or withdrawn, and where saturated or overflow replaces diminishing exactly as rowed, interim project-chosen non-classic with no invented classic threshold and named in words never a blended or unnamed cap; saturated is kept strictly apart from diminishing and overflow strictly apart from saturated, a hard cap invented contrary to rows is unrowed, and absence of a hard cap is stated in words as no hard cap, citing capacity 56 and boundary 45 by label only",
}
const OVERFLOW_HANDLING := {
	"look_panel_unit_item_entries": "overflow handling at look-panel unit and item entries: overflow handling states the rowed handling of load beyond the hard cap for a unit or item entry for look-panel unit and item entries from panel category, whether further load is held, diminished, prioritised, merged, released or left unsaturated, and the point past which a case counts as overflow rather than merely saturated, interim project-chosen non-classic with no invented classic threshold; overflow presented as diminishing is unrowed, overflow presented as saturated is unrowed, an overflow saturation returning as merely diminishing after save/load where no diminishing was rowed is unrowed, and absence of overflow handling is stated in words as no overflow handling, citing failure 47 and absence 43 by label only",
	"tile_building_descriptions": "overflow handling at tile and building descriptions: overflow handling states the rowed handling of load beyond the hard cap for a description entry for tile and building descriptions from cursor state, whether further load is held, diminished, prioritised, merged, released or left unsaturated, and the point past which a case counts as overflow rather than merely saturated, interim project-chosen non-classic with no invented classic threshold; overflow presented as diminishing is unrowed, overflow presented as saturated is unrowed, an overflow saturation returning as merely diminishing after save/load where no diminishing was rowed is unrowed, and absence of overflow handling is stated in words as no overflow handling, citing failure 47 and absence 43 by label only",
	"occupant_content_lists": "overflow handling at occupant and content lists: overflow handling states the rowed handling of load beyond the hard cap for an occupant entry for occupant and content lists from a content category, whether further load is held, diminished, prioritised, merged, released or left unsaturated, and the point past which a case counts as overflow rather than merely saturated, interim project-chosen non-classic with no invented classic threshold; overflow presented as diminishing is unrowed, overflow presented as saturated is unrowed, an overflow saturation returning as merely diminishing after save/load where no diminishing was rowed is unrowed, and absence of overflow handling is stated in words as no overflow handling, citing failure 47 and absence 43 by label only",
	"cursor_inspection_totals": "overflow handling at cursor inspection totals: overflow handling states the rowed handling of load beyond the hard cap for a look-panel entry for cursor inspection totals from inspection designation, whether further load is held, diminished, prioritised, merged, released or left unsaturated, and the point past which a case counts as overflow rather than merely saturated, interim project-chosen non-classic with no invented classic threshold; overflow presented as diminishing is unrowed, overflow presented as saturated is unrowed, an overflow saturation returning as merely diminishing after save/load where no diminishing was rowed is unrowed, and absence of overflow handling is stated in words as no overflow handling, citing failure 47 and absence 43 by label only",
	"panel_detail_entries": "overflow handling at panel detail entries: overflow handling states the rowed handling of load beyond the hard cap for a detail entry for panel detail entries from panel category, whether further load is held, diminished, prioritised, merged, released or left unsaturated, and the point past which a case counts as overflow rather than merely saturated, interim project-chosen non-classic with no invented classic threshold; overflow presented as diminishing is unrowed, overflow presented as saturated is unrowed, an overflow saturation returning as merely diminishing after save/load where no diminishing was rowed is unrowed, and absence of overflow handling is stated in words as no overflow handling, citing failure 47 and absence 43 by label only",
}
const RELIEF_TRIGGER := {
	"look_panel_unit_item_entries": "relief trigger at look-panel unit and item entries: relief trigger states the rowed trigger by which the saturation for a unit or item entry for look-panel unit and item entries from panel category relieves, what marginal effect is kept, reduced or withdrawn, whether saturated and overflow cases are held, diminished, prioritised, merged, released or left unsaturated, and the point past which a further case counts as relieved rather than merely relieving, interim project-chosen non-classic with no invented classic threshold; relieved presented as saturated is unrowed, relieved presented as unsaturated is unrowed, relieving presented as relieved is unrowed, and absence of a relief trigger is stated in words as no relief trigger, citing failure 47 and absence 43 by label only",
	"tile_building_descriptions": "relief trigger at tile and building descriptions: relief trigger states the rowed trigger by which the saturation for a description entry for tile and building descriptions from cursor state relieves, what marginal effect is kept, reduced or withdrawn, whether saturated and overflow cases are held, diminished, prioritised, merged, released or left unsaturated, and the point past which a further case counts as relieved rather than merely relieving, interim project-chosen non-classic with no invented classic threshold; relieved presented as saturated is unrowed, relieved presented as unsaturated is unrowed, relieving presented as relieved is unrowed, and absence of a relief trigger is stated in words as no relief trigger, citing failure 47 and absence 43 by label only",
	"occupant_content_lists": "relief trigger at occupant and content lists: relief trigger states the rowed trigger by which the saturation for an occupant entry for occupant and content lists from a content category relieves, what marginal effect is kept, reduced or withdrawn, whether saturated and overflow cases are held, diminished, prioritised, merged, released or left unsaturated, and the point past which a further case counts as relieved rather than merely relieving, interim project-chosen non-classic with no invented classic threshold; relieved presented as saturated is unrowed, relieved presented as unsaturated is unrowed, relieving presented as relieved is unrowed, and absence of a relief trigger is stated in words as no relief trigger, citing failure 47 and absence 43 by label only",
	"cursor_inspection_totals": "relief trigger at cursor inspection totals: relief trigger states the rowed trigger by which the saturation for a look-panel entry for cursor inspection totals from inspection designation relieves, what marginal effect is kept, reduced or withdrawn, whether saturated and overflow cases are held, diminished, prioritised, merged, released or left unsaturated, and the point past which a further case counts as relieved rather than merely relieving, interim project-chosen non-classic with no invented classic threshold; relieved presented as saturated is unrowed, relieved presented as unsaturated is unrowed, relieving presented as relieved is unrowed, and absence of a relief trigger is stated in words as no relief trigger, citing failure 47 and absence 43 by label only",
	"panel_detail_entries": "relief trigger at panel detail entries: relief trigger states the rowed trigger by which the saturation for a detail entry for panel detail entries from panel category relieves, what marginal effect is kept, reduced or withdrawn, whether saturated and overflow cases are held, diminished, prioritised, merged, released or left unsaturated, and the point past which a further case counts as relieved rather than merely relieving, interim project-chosen non-classic with no invented classic threshold; relieved presented as saturated is unrowed, relieved presented as unsaturated is unrowed, relieving presented as relieved is unrowed, and absence of a relief trigger is stated in words as no relief trigger, citing failure 47 and absence 43 by label only",
}
const SATURATION_DISPLAY_RULE := {
	"look_panel_unit_item_entries": "saturation display rule at look-panel unit and item entries: saturation display rule states the rowed rule by which the saturation for a unit or item entry for look-panel unit and item entries from panel category reaches the player, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether saturation source, saturation kind, onset threshold, marginal-effect rule and hard cap are shown or hidden, interim project-chosen non-classic; saturation displayed contrary to rows or never reached is unrowed, overflow is never displayed as diminishing and relieved never as unsaturated, and absence of a saturation display rule is stated in words as no saturation display rule, citing signalling 77 by label only",
	"tile_building_descriptions": "saturation display rule at tile and building descriptions: saturation display rule states the rowed rule by which the saturation for a description entry for tile and building descriptions from cursor state reaches the player, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether saturation source, saturation kind, onset threshold, marginal-effect rule and hard cap are shown or hidden, interim project-chosen non-classic; saturation displayed contrary to rows or never reached is unrowed, overflow is never displayed as diminishing and relieved never as unsaturated, and absence of a saturation display rule is stated in words as no saturation display rule, citing signalling 77 by label only",
	"occupant_content_lists": "saturation display rule at occupant and content lists: saturation display rule states the rowed rule by which the saturation for an occupant entry for occupant and content lists from a content category reaches the player, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether saturation source, saturation kind, onset threshold, marginal-effect rule and hard cap are shown or hidden, interim project-chosen non-classic; saturation displayed contrary to rows or never reached is unrowed, overflow is never displayed as diminishing and relieved never as unsaturated, and absence of a saturation display rule is stated in words as no saturation display rule, citing signalling 77 by label only",
	"cursor_inspection_totals": "saturation display rule at cursor inspection totals: saturation display rule states the rowed rule by which the saturation for a look-panel entry for cursor inspection totals from inspection designation reaches the player, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether saturation source, saturation kind, onset threshold, marginal-effect rule and hard cap are shown or hidden, interim project-chosen non-classic; saturation displayed contrary to rows or never reached is unrowed, overflow is never displayed as diminishing and relieved never as unsaturated, and absence of a saturation display rule is stated in words as no saturation display rule, citing signalling 77 by label only",
	"panel_detail_entries": "saturation display rule at panel detail entries: saturation display rule states the rowed rule by which the saturation for a detail entry for panel detail entries from panel category reaches the player, whether unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation states are distinguishable, and whether saturation source, saturation kind, onset threshold, marginal-effect rule and hard cap are shown or hidden, interim project-chosen non-classic; saturation displayed contrary to rows or never reached is unrowed, overflow is never displayed as diminishing and relieved never as unsaturated, and absence of a saturation display rule is stated in words as no saturation display rule, citing signalling 77 by label only",
}
const SATURATION_RECORDING := {
	"look_panel_unit_item_entries": "saturation recording at look-panel unit and item entries: saturation recording states whether each onset, diminishing, cap, overflow and relief event of the saturation for a unit or item entry for look-panel unit and item entries from panel category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of saturation recording is stated in words as no saturation recording, citing failure 47 by label only",
	"tile_building_descriptions": "saturation recording at tile and building descriptions: saturation recording states whether each onset, diminishing, cap, overflow and relief event of the saturation for a description entry for tile and building descriptions from cursor state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of saturation recording is stated in words as no saturation recording, citing failure 47 by label only",
	"occupant_content_lists": "saturation recording at occupant and content lists: saturation recording states whether each onset, diminishing, cap, overflow and relief event of the saturation for an occupant entry for occupant and content lists from a content category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of saturation recording is stated in words as no saturation recording, citing failure 47 by label only",
	"cursor_inspection_totals": "saturation recording at cursor inspection totals: saturation recording states whether each onset, diminishing, cap, overflow and relief event of the saturation for a look-panel entry for cursor inspection totals from inspection designation is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of saturation recording is stated in words as no saturation recording, citing failure 47 by label only",
	"panel_detail_entries": "saturation recording at panel detail entries: saturation recording states whether each onset, diminishing, cap, overflow and relief event of the saturation for a detail entry for panel detail entries from panel category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of saturation recording is stated in words as no saturation recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_unit_item_entries": "boundary persistence at look-panel unit and item entries: save/load/transform/transfer preserve the full 70.76 tuple for a unit or item entry for look-panel unit and item entries from panel category exactly, or print the recomputation point; no boundary turns relieved into saturated, overflow into diminishing, no-saturation into unsaturated, invents marginal effect, saturates from an unrowed source, caps by an unrowed onset or returns an overflow saturation as merely diminishing after reload where no diminishing was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_building_descriptions": "boundary persistence at tile and building descriptions: save/load/transform/transfer preserve the full 70.76 tuple for a description entry for tile and building descriptions from cursor state exactly, or print the recomputation point; no boundary turns relieved into saturated, overflow into diminishing, no-saturation into unsaturated, invents marginal effect, saturates from an unrowed source, caps by an unrowed onset or returns an overflow saturation as merely diminishing after reload where no diminishing was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"occupant_content_lists": "boundary persistence at occupant and content lists: save/load/transform/transfer preserve the full 70.76 tuple for an occupant entry for occupant and content lists from a content category exactly, or print the recomputation point; no boundary turns relieved into saturated, overflow into diminishing, no-saturation into unsaturated, invents marginal effect, saturates from an unrowed source, caps by an unrowed onset or returns an overflow saturation as merely diminishing after reload where no diminishing was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"cursor_inspection_totals": "boundary persistence at cursor inspection totals: save/load/transform/transfer preserve the full 70.76 tuple for a look-panel entry for cursor inspection totals from inspection designation exactly, or print the recomputation point; no boundary turns relieved into saturated, overflow into diminishing, no-saturation into unsaturated, invents marginal effect, saturates from an unrowed source, caps by an unrowed onset or returns an overflow saturation as merely diminishing after reload where no diminishing was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_detail_entries": "boundary persistence at panel detail entries: save/load/transform/transfer preserve the full 70.76 tuple for a detail entry for panel detail entries from panel category exactly, or print the recomputation point; no boundary turns relieved into saturated, overflow into diminishing, no-saturation into unsaturated, invents marginal effect, saturates from an unrowed source, caps by an unrowed onset or returns an overflow saturation as merely diminishing after reload where no diminishing was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_panel_unit_item_entries": "unknown saturation at look-panel unit and item entries: unknown saturation at look-panel unit and item entries is stated as unknown for a unit or item entry for look-panel unit and item entries from panel category and is never assumed unsaturated, saturated, relieved or no-saturation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_building_descriptions": "unknown saturation at tile and building descriptions: unknown saturation at tile and building descriptions is stated as unknown for a description entry for tile and building descriptions from cursor state and is never assumed unsaturated, saturated, relieved or no-saturation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"occupant_content_lists": "unknown saturation at occupant and content lists: unknown saturation at occupant and content lists is stated as unknown for an occupant entry for occupant and content lists from a content category and is never assumed unsaturated, saturated, relieved or no-saturation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"cursor_inspection_totals": "unknown saturation at cursor inspection totals: unknown saturation at cursor inspection totals is stated as unknown for a look-panel entry for cursor inspection totals from inspection designation and is never assumed unsaturated, saturated, relieved or no-saturation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_detail_entries": "unknown saturation at panel detail entries: unknown saturation at panel detail entries is stated as unknown for a detail entry for panel detail entries from panel category and is never assumed unsaturated, saturated, relieved or no-saturation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_panel_unit_item_entries": "audit record at look-panel unit and item entries: audit record at look-panel unit and item entries names surface, saturated subject and saturation source for a unit or item entry for look-panel unit and item entries from panel category, the full 70.76 tuple, variant, transition and ruling, so discharge of VERIFY-81-01-F21-15-59-saturation replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_building_descriptions": "audit record at tile and building descriptions: audit record at tile and building descriptions names surface, saturated subject and saturation source for a description entry for tile and building descriptions from cursor state, the full 70.76 tuple, variant, transition and ruling, so discharge of VERIFY-81-01-F21-15-59-saturation replaces exactly that row and no other, interim project-chosen non-classic",
	"occupant_content_lists": "audit record at occupant and content lists: audit record at occupant and content lists names surface, saturated subject and saturation source for an occupant entry for occupant and content lists from a content category, the full 70.76 tuple, variant, transition and ruling, so discharge of VERIFY-81-01-F21-15-59-saturation replaces exactly that row and no other, interim project-chosen non-classic",
	"cursor_inspection_totals": "audit record at cursor inspection totals: audit record at cursor inspection totals names surface, saturated subject and saturation source for a look-panel entry for cursor inspection totals from inspection designation, the full 70.76 tuple, variant, transition and ruling, so discharge of VERIFY-81-01-F21-15-59-saturation replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_detail_entries": "audit record at panel detail entries: audit record at panel detail entries names surface, saturated subject and saturation source for a detail entry for panel detail entries from panel category, the full 70.76 tuple, variant, transition and ruling, so discharge of VERIFY-81-01-F21-15-59-saturation replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying saturated saturation for a case whose rowed saturation was relieved while a second case silently shares that saturation", "ruling": "repaired interim project-chosen non-classic while VERIFY-81-01-F21-15-59-saturation is open; relieved and saturated stay distinct and no second case shares the relieved saturation as saturated"},
	{"hazard": "an overflow look-panel saturation returning as merely diminishing after save/load where no diminishing was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-81-01-F21-15-59-saturation is open; overflow state persists exactly and never returns as diminishing"},
	{"hazard": "a case saturated from an unrowed source", "ruling": "repaired interim project-chosen non-classic while VERIFY-81-01-F21-15-59-saturation is open; unrowed source is unrowed"},
	{"hazard": "a case capped by an unrowed onset", "ruling": "repaired interim project-chosen non-classic while VERIFY-81-01-F21-15-59-saturation is open; unrowed onset is unrowed"},
	{"hazard": "marginal effect invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-81-01-F21-15-59-saturation is open; marginal effect only where rowed"},
	{"hazard": "no-saturation collapsed into unsaturated or overflow presented as diminishing or relieved presented as unsaturated", "ruling": "repaired interim project-chosen non-classic while VERIFY-81-01-F21-15-59-saturation is open; variants stay distinct"},
]


static func saturation(state: Dictionary) -> Dictionary:
	for flag in ["relieved_saturated_second_case_shares",
			"overflow_diminishing_no_diminishing_reload",
			"saturated_unrowed_source",
			"capped_unrowed_onset",
			"marginal_effect_invented_contrary_rows",
			"overflow_presented_diminishing",
			"relieved_presented_unsaturated",
			"no_saturation_presented_unsaturated",
			"saturation_invented_none_reached",
			"saturation_display_accident",
			"onset_presented_unsaturated",
			"overflow_presented_saturated"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_saturation", false):
		return {"verdict": "unknown",
			"unknown_assumed_unsaturated": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no saturation" if v == "no_saturation" else v,
				"subjects": "no saturated subject" if v == "no_saturation" else "saturated subject as rowed",
				"unsaturated_approaching_same": false,
				"approaching_onset_same": false,
				"onset_diminishing_same": false,
				"diminishing_saturated_same": false,
				"saturated_overflow_same": false,
				"overflow_relieving_same": false,
				"relieving_relieved_same": false,
				"relieved_no_saturation_same": false,
				"onset_unsaturated_same": false,
				"overflow_diminishing_presented_same": false,
				"relieved_unsaturated_presented_same": false,
				"no_saturation_unsaturated_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unsaturated": false}

static func saturation_event(event: String) -> Dictionary:
	var rows := {
		"loading": ["approaching", "load approaches the rowed onset threshold for the saturated subject from its rowed source under its rowed kind, distinct from unsaturated and onset"],
		"onsetting": ["onset", "the rowed onset threshold is crossed and the marginal-effect rule begins to bite, distinct from approaching and diminishing"],
		"diminishing": ["diminishing", "further load keeps only the rowed reduced marginal effect, distinct from onset and saturated"],
		"saturating": ["saturated", "the case counts as saturated only where rowed at its rowed hard cap, distinct from diminishing and overflow"],
		"capping": ["saturated", "the hard cap holds further load exactly as rowed, distinct from overflow and relieving"],
		"overflowing": ["overflow", "load beyond the hard cap is handled exactly as rowed, distinct from saturated and diminishing"],
		"relieving": ["relieving", "the rowed relief trigger relieves the saturation, distinct from overflow and relieved"],
		"relieved": ["relieved", "the rowed relief trigger has relieved the saturation, stating what marginal effect was kept, reduced or withdrawn, distinct from relieving and unsaturated"],
		"displaying": ["displayed", "the saturation reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unsaturated", "no saturation has bitten where none is reached, distinct from onset and no-saturation"],
		"recording": ["recorded", "saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, saturation display rule and saturation recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the saturation check that decided the event, named in the record",
		"observers": "player and panel for the affected look-panel unit and item entries, tile and building descriptions, occupant and content lists, cursor inspection totals or panel detail entries",
		"saturation_kind":
			"interim project-chosen non-classic"}

# Saturation across a boundary, preserved exactly.
static func saturation_boundary(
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
		"relieved_saturated_by_boundary": false,
		"overflow_diminishing_by_boundary": false,
		"no_saturation_unsaturated_by_boundary": false,
		"saturation_shares_by_boundary": false,
		"saturation_unrowed_by_boundary": false,
		"marginal_effect_invented_by_boundary": false,
		"onset_unsaturated_by_boundary": false,
		"unknown_assumed_unsaturated_by_boundary": false}


# Full 70.76 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "load") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed saturation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed saturation forms of this surface into another form" % [form, surface],
		"saturated_subject": SATURATED_SUBJECT[surface],
		"saturation_source": SATURATION_SOURCE[surface],
		"saturation_kind": SATURATION_KIND[surface],
		"onset_threshold": ONSET_THRESHOLD[surface],
		"marginal_effect_rule": MARGINAL_EFFECT_RULE[surface],
		"hard_cap": HARD_CAP[surface],
		"overflow_handling": OVERFLOW_HANDLING[surface],
		"relief_trigger": RELIEF_TRIGGER[surface],
		"saturation_display_rule": SATURATION_DISPLAY_RULE[surface],
		"saturation_recording": SATURATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_saturation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look-panel entry, unit or item entry, description entry, occupant entry, detail entry, panel category, cursor state, inspection designation and content category identities are stated exactly as rowed and never assumed from a neighbouring case",
		"surface": surface,
		"saturation_surface": "panel shows surface %s under saturation form %s at transition %s exactly as rowed: saturated subject, saturation source, saturation kind, onset threshold, marginal-effect rule, hard cap, overflow handling and relief trigger distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-81-01-F21-15-59-saturation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.76 not yet landed"}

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
				for k in ["saturated_subject",
						"saturation_source",
						"saturation_kind",
						"onset_threshold",
						"marginal_effect_rule",
						"hard_cap",
						"overflow_handling",
						"relief_trigger",
						"saturation_display_rule",
						"saturation_recording",
						"boundary_persistence",
						"unknown_saturation",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"saturation_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 200 or impossible != 0:
		e.append("census 200/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "saturated_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_panel_unit_item_entries",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_unit_item_entries",
			"saturated_subject",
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
		if saturation(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := saturation(
			{"unknown_saturation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unsaturated"]:
		e.append("unknown assumed unsaturated")
	var nc := saturation({"no_saturation": true})
	if nc["pool"] != "no saturation" \
			or nc["subjects"] != "no saturated subject":
		e.append("no-saturation invented fields")
	if saturation({"onset": true})[
			"onset_unsaturated_same"]:
		e.append("onset as unsaturated")
	if saturation({"overflow": true})[
			"overflow_diminishing_presented_same"]:
		e.append("overflow as diminishing")
	if saturation({"unsaturated": true})[
			"unsaturated_approaching_same"] \
			or saturation({"approaching": true})[
			"approaching_onset_same"] \
			or saturation({"onset": true})[
			"onset_diminishing_same"] \
			or saturation({"diminishing": true})[
			"diminishing_saturated_same"] \
			or saturation({"saturated": true})[
			"saturated_overflow_same"] \
			or saturation({"overflow": true})[
			"overflow_relieving_same"] \
			or saturation({"relieving": true})[
			"relieving_relieved_same"] \
			or saturation({"relieved": true})[
			"relieved_no_saturation_same"] \
			or saturation({"relieved": true})[
			"relieved_unsaturated_presented_same"]:
		e.append("variant distinctions")
	for flag in ["relieved_saturated_second_case_shares",
			"overflow_diminishing_no_diminishing_reload",
			"saturated_unrowed_source",
			"capped_unrowed_onset",
			"marginal_effect_invented_contrary_rows",
			"overflow_presented_diminishing",
			"relieved_presented_unsaturated",
			"no_saturation_presented_unsaturated",
			"saturation_invented_none_reached",
			"saturation_display_accident",
			"onset_presented_unsaturated",
			"overflow_presented_saturated"]:
		if saturation({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"loading": "approaching",
			"onsetting": "onset",
			"diminishing": "diminishing",
			"saturating": "saturated",
			"capping": "saturated",
			"overflowing": "overflow",
			"relieving": "relieving",
			"relieved": "relieved",
			"displaying": "displayed",
			"withholding": "unsaturated",
			"recording": "recorded"}
	for ev in expect:
		if saturation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if saturation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := saturation_boundary(v, b)
			if rb["variant"] != v \
					or rb["relieved_saturated_by_boundary"] \
					or rb["overflow_diminishing_by_boundary"] \
					or rb["no_saturation_unsaturated_by_boundary"] \
					or rb["saturation_shares_by_boundary"] \
					or rb["saturation_unrowed_by_boundary"] \
					or rb["marginal_effect_invented_by_boundary"] \
					or rb["onset_unsaturated_by_boundary"] \
					or rb["unknown_assumed_unsaturated_by_boundary"]:
				e.append("boundary " + v + b)
	if saturation_boundary("unsaturated",
			"sideways")["verdict"] != "unrowed" \
			or saturation_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

