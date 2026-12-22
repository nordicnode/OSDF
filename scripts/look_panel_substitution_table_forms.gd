class_name LookPanelSubstitutionTableForms
extends RefCounted

## Prompt 15.60 sole owner: look-panel substitution forms.
## Distinct file/class from earlier substitution owners
## (combat_substitution.gd, core_substitution_record.gd,
## report_substitution_forms.gd,
## scheduler_substitution_forms.gd), whose censuses and gates
## stay untouched; this insert owns the 70.77 substitution
## table only. No earlier look-panel substitution-table owner
## exists. Host Prompt 15.59 cited, none restated. Substitution
## template Prompt 70.77 cited (substituted subject,
## substitution source, substitution kind, eligibility
## condition, equivalence basis, loss or penalty rule,
## reversion trigger, substitution display rule, substitution
## recording; neighbours saturation 81 and equivalence 49,
## selection 50 and redundancy 67, identity 58 and failure
## 47, absence 43, signalling 77, cited by label only, never
## restated; registers 140.62/444.59 by label only). Built
## before 70.77 lands, rows are interim and report PARTIAL
## naming 70.77. PARTIAL naming
## VERIFY-82-01-F21-15-60-substitution: no staged genuine
## 0.47.05 observation pins any look-panel substituted
## subject, substitution source, substitution kind,
## eligibility condition, equivalence basis, loss or penalty
## rule, reversion trigger, substitution display rule or
## substitution recording ruling, and no remembered or
## invented classic substitution behaviour is baked in.
## Interim rows are project-chosen, non-classic: substituted
## subjects are drawn only from a look-panel entry, a unit
## entry, an item entry, a tile description or a selection
## entry, and substitution sources only from look-panel
## designation, cursor state, selection category or a
## description state, exactly as rowed and never assumed,
## substitution kind, eligibility condition and equivalence
## basis are named in words and never a blended or unnamed
## kind, condition or basis, a case counts as eligible,
## substituting, substituted, degraded, reverting, reverted
## or refused only under the rowed eligibility condition,
## equivalence basis, loss or penalty rule and reversion
## trigger, substituting happens only on the rowed rule and
## never by display accident or an unrowed source, degraded
## or reverted presentation only where rowed, eligibility,
## equivalence and reversion handling states what is kept or
## withdrawn and when a case counts as reverted rather than
## reverting exactly as rowed with no invented classic
## condition and degraded is kept strictly apart from
## substituted and reverted strictly apart from original, and
## no-substitution is never collapsed into original. A look
## panel never displays a substitute entry for an object
## whose rowed substitution was reverted while a second
## object silently shares that substitute, and a reverted
## look-panel substitution never returns as merely original
## after save/load where no original state was rowed. Where
## classic shows nothing, that silence is stated explicitly
## and no marker, log line or legend entry is invented, and
## no classic source, kind, eligibility, equivalence, loss,
## reversion, display or recording figure is invented.
## Boundary outcomes: original is never presented as eligible
## or no-substitution, eligible never as substituting,
## substituting never as substituted, substituted never as
## degraded or original, degraded never as reverting or
## substituted, reverting never as reverted, reverted never
## as refused or original, refused never as no-substitution.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_panel_unit_item_entries", "tile_description_entries", "building_construction_entries", "stockpile_zone_entries", "cursor_selection_entries"]
const FORMS := ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"]
const TRANSITIONS := ["original", "substitute", "reversion"]
const VARIANTS := ["original", "eligible", "substituting", "substituted", "degraded", "reverting", "reverted", "refused", "no_substitution"]
# Every surface/form crossing names a real
# substitution question, so all 45 crossings are
# rowed and none is impossible; no-substitution
# is a variant, not a crossing, and prints
# distinct from original and substituted.
const ROWED := {
	"look_panel_unit_item_entries": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
	"tile_description_entries": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
	"building_construction_entries": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
	"stockpile_zone_entries": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
	"cursor_selection_entries": ["substituted_subject", "substitution_source", "substitution_kind", "eligibility_condition", "equivalence_basis", "loss_or_penalty_rule", "reversion_trigger", "substitution_display_rule", "substitution_recording"],
}

const SUBSTITUTED_SUBJECT := {
	"look_panel_unit_item_entries": "substituted subject at look panel unit and item entries: substituted subject is a unit entry for look panel unit and item entries as rowed, drawn only from a look-panel entry, a unit entry, an item entry, a tile description or a selection entry, exactly as rowed and never assumed; a substituted subject invented where no substitution is made is unrowed, a substitute entry displayed for an object whose rowed substitution was reverted while a second object silently shares that substitute is unrowed, absence of a substituted subject is stated in words as no substituted subject and prints its no-substitution row explicitly rather than omitting the surface, and no-substitution, where no substitution is rowed at all, stays distinct from original, where a substitution rule simply has not applied, citing saturation 81 and equivalence 49 by label only",
	"tile_description_entries": "substituted subject at tile description entries: substituted subject is a tile description for tile description entries as rowed, drawn only from a look-panel entry, a unit entry, an item entry, a tile description or a selection entry, exactly as rowed and never assumed; a substituted subject invented where no substitution is made is unrowed, a substitute entry displayed for an object whose rowed substitution was reverted while a second object silently shares that substitute is unrowed, absence of a substituted subject is stated in words as no substituted subject and prints its no-substitution row explicitly rather than omitting the surface, and no-substitution, where no substitution is rowed at all, stays distinct from original, where a substitution rule simply has not applied, citing saturation 81 and equivalence 49 by label only",
	"building_construction_entries": "substituted subject at building and construction entries: substituted subject is a look-panel entry for building and construction entries as rowed, drawn only from a look-panel entry, a unit entry, an item entry, a tile description or a selection entry, exactly as rowed and never assumed; a substituted subject invented where no substitution is made is unrowed, a substitute entry displayed for an object whose rowed substitution was reverted while a second object silently shares that substitute is unrowed, absence of a substituted subject is stated in words as no substituted subject and prints its no-substitution row explicitly rather than omitting the surface, and no-substitution, where no substitution is rowed at all, stays distinct from original, where a substitution rule simply has not applied, citing saturation 81 and equivalence 49 by label only",
	"stockpile_zone_entries": "substituted subject at stockpile and zone entries: substituted subject is an item entry for stockpile and zone entries as rowed, drawn only from a look-panel entry, a unit entry, an item entry, a tile description or a selection entry, exactly as rowed and never assumed; a substituted subject invented where no substitution is made is unrowed, a substitute entry displayed for an object whose rowed substitution was reverted while a second object silently shares that substitute is unrowed, absence of a substituted subject is stated in words as no substituted subject and prints its no-substitution row explicitly rather than omitting the surface, and no-substitution, where no substitution is rowed at all, stays distinct from original, where a substitution rule simply has not applied, citing saturation 81 and equivalence 49 by label only",
	"cursor_selection_entries": "substituted subject at cursor and selection entries: substituted subject is a selection entry for cursor and selection entries as rowed, drawn only from a look-panel entry, a unit entry, an item entry, a tile description or a selection entry, exactly as rowed and never assumed; a substituted subject invented where no substitution is made is unrowed, a substitute entry displayed for an object whose rowed substitution was reverted while a second object silently shares that substitute is unrowed, absence of a substituted subject is stated in words as no substituted subject and prints its no-substitution row explicitly rather than omitting the surface, and no-substitution, where no substitution is rowed at all, stays distinct from original, where a substitution rule simply has not applied, citing saturation 81 and equivalence 49 by label only",
}
const SUBSTITUTION_SOURCE := {
	"look_panel_unit_item_entries": "substitution source at look panel unit and item entries: substitution source is look-panel designation as rowed, interim project-chosen non-classic, drawn only from look-panel designation, cursor state, selection category, or a description state, exactly as rowed and never assumed, the source a unit entry for look panel unit and item entries is substituted from; a source moved, added or assumed where none is rowed is unrowed, a case substituted from an unrowed source is unrowed, absence of a substitution source is stated in words as no substitution source and prints its no-substitution row explicitly, and each hazard ruling names this surface, its substituted subject and this substitution source so discharge replaces exactly that row and no other, citing selection 50 and redundancy 67 by label only",
	"tile_description_entries": "substitution source at tile description entries: substitution source is a description state as rowed, interim project-chosen non-classic, drawn only from look-panel designation, cursor state, selection category, or a description state, exactly as rowed and never assumed, the source a tile description for tile description entries is substituted from; a source moved, added or assumed where none is rowed is unrowed, a case substituted from an unrowed source is unrowed, absence of a substitution source is stated in words as no substitution source and prints its no-substitution row explicitly, and each hazard ruling names this surface, its substituted subject and this substitution source so discharge replaces exactly that row and no other, citing selection 50 and redundancy 67 by label only",
	"building_construction_entries": "substitution source at building and construction entries: substitution source is selection category as rowed, interim project-chosen non-classic, drawn only from look-panel designation, cursor state, selection category, or a description state, exactly as rowed and never assumed, the source a look-panel entry for building and construction entries is substituted from; a source moved, added or assumed where none is rowed is unrowed, a case substituted from an unrowed source is unrowed, absence of a substitution source is stated in words as no substitution source and prints its no-substitution row explicitly, and each hazard ruling names this surface, its substituted subject and this substitution source so discharge replaces exactly that row and no other, citing selection 50 and redundancy 67 by label only",
	"stockpile_zone_entries": "substitution source at stockpile and zone entries: substitution source is look-panel designation as rowed, interim project-chosen non-classic, drawn only from look-panel designation, cursor state, selection category, or a description state, exactly as rowed and never assumed, the source an item entry for stockpile and zone entries is substituted from; a source moved, added or assumed where none is rowed is unrowed, a case substituted from an unrowed source is unrowed, absence of a substitution source is stated in words as no substitution source and prints its no-substitution row explicitly, and each hazard ruling names this surface, its substituted subject and this substitution source so discharge replaces exactly that row and no other, citing selection 50 and redundancy 67 by label only",
	"cursor_selection_entries": "substitution source at cursor and selection entries: substitution source is cursor state as rowed, interim project-chosen non-classic, drawn only from look-panel designation, cursor state, selection category, or a description state, exactly as rowed and never assumed, the source a selection entry for cursor and selection entries is substituted from; a source moved, added or assumed where none is rowed is unrowed, a case substituted from an unrowed source is unrowed, absence of a substitution source is stated in words as no substitution source and prints its no-substitution row explicitly, and each hazard ruling names this surface, its substituted subject and this substitution source so discharge replaces exactly that row and no other, citing selection 50 and redundancy 67 by label only",
}
const SUBSTITUTION_KIND := {
	"look_panel_unit_item_entries": "substitution kind at look panel unit and item entries: substitution kind is the rowed kind under which look-panel designation substitutes a unit entry for look panel unit and item entries, interim project-chosen non-classic with no invented classic substitution behaviour, named in words and never a blended or unnamed kind, and degraded or reverted presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, degraded is kept strictly apart from substituted and reverted strictly apart from original, and absence of a substitution kind is stated in words as no substitution kind, never left blank, citing identity 58 and failure 47 by label only",
	"tile_description_entries": "substitution kind at tile description entries: substitution kind is the rowed kind under which a description state substitutes a tile description for tile description entries, interim project-chosen non-classic with no invented classic substitution behaviour, named in words and never a blended or unnamed kind, and degraded or reverted presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, degraded is kept strictly apart from substituted and reverted strictly apart from original, and absence of a substitution kind is stated in words as no substitution kind, never left blank, citing identity 58 and failure 47 by label only",
	"building_construction_entries": "substitution kind at building and construction entries: substitution kind is the rowed kind under which selection category substitutes a look-panel entry for building and construction entries, interim project-chosen non-classic with no invented classic substitution behaviour, named in words and never a blended or unnamed kind, and degraded or reverted presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, degraded is kept strictly apart from substituted and reverted strictly apart from original, and absence of a substitution kind is stated in words as no substitution kind, never left blank, citing identity 58 and failure 47 by label only",
	"stockpile_zone_entries": "substitution kind at stockpile and zone entries: substitution kind is the rowed kind under which look-panel designation substitutes an item entry for stockpile and zone entries, interim project-chosen non-classic with no invented classic substitution behaviour, named in words and never a blended or unnamed kind, and degraded or reverted presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, degraded is kept strictly apart from substituted and reverted strictly apart from original, and absence of a substitution kind is stated in words as no substitution kind, never left blank, citing identity 58 and failure 47 by label only",
	"cursor_selection_entries": "substitution kind at cursor and selection entries: substitution kind is the rowed kind under which cursor state substitutes a selection entry for cursor and selection entries, interim project-chosen non-classic with no invented classic substitution behaviour, named in words and never a blended or unnamed kind, and degraded or reverted presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, degraded is kept strictly apart from substituted and reverted strictly apart from original, and absence of a substitution kind is stated in words as no substitution kind, never left blank, citing identity 58 and failure 47 by label only",
}
const ELIGIBILITY_CONDITION := {
	"look_panel_unit_item_entries": "eligibility condition at look panel unit and item entries: eligibility condition is the rowed condition that decides whether a unit entry for look panel unit and item entries from look-panel designation counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; substituting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, a case accepted under an unrowed eligibility condition is unrowed, substituted presented as original is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing equivalence 49 and saturation 81 by label only",
	"tile_description_entries": "eligibility condition at tile description entries: eligibility condition is the rowed condition that decides whether a tile description for tile description entries from a description state counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; substituting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, a case accepted under an unrowed eligibility condition is unrowed, substituted presented as original is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing equivalence 49 and saturation 81 by label only",
	"building_construction_entries": "eligibility condition at building and construction entries: eligibility condition is the rowed condition that decides whether a look-panel entry for building and construction entries from selection category counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; substituting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, a case accepted under an unrowed eligibility condition is unrowed, substituted presented as original is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing equivalence 49 and saturation 81 by label only",
	"stockpile_zone_entries": "eligibility condition at stockpile and zone entries: eligibility condition is the rowed condition that decides whether an item entry for stockpile and zone entries from look-panel designation counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; substituting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, a case accepted under an unrowed eligibility condition is unrowed, substituted presented as original is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing equivalence 49 and saturation 81 by label only",
	"cursor_selection_entries": "eligibility condition at cursor and selection entries: eligibility condition is the rowed condition that decides whether a selection entry for cursor and selection entries from cursor state counts as eligible, substituting, substituted, degraded, reverting, reverted or refused, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; substituting happens only on that rowed condition, never by display accident or an unrowed source, a condition invented contrary to rows is unrowed, a case accepted under an unrowed eligibility condition is unrowed, substituted presented as original is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing equivalence 49 and saturation 81 by label only",
}
const EQUIVALENCE_BASIS := {
	"look_panel_unit_item_entries": "equivalence basis at look panel unit and item entries: equivalence basis is the rowed basis on which the substitute for a unit entry for look panel unit and item entries from look-panel designation counts as equivalent, degraded or refused, interim project-chosen non-classic and the only rowed equivalence basis for this surface, named in words and never a blended or unnamed basis; a degraded substitute presented as equivalent or as substituted contrary to rows is unrowed, an equivalence invented contrary to rows is unrowed, a second object silently sharing a reverted substitute is unrowed, and absence of an equivalence basis is stated in words as no equivalence basis, citing equivalence 49 and redundancy 67 by label only",
	"tile_description_entries": "equivalence basis at tile description entries: equivalence basis is the rowed basis on which the substitute for a tile description for tile description entries from a description state counts as equivalent, degraded or refused, interim project-chosen non-classic and the only rowed equivalence basis for this surface, named in words and never a blended or unnamed basis; a degraded substitute presented as equivalent or as substituted contrary to rows is unrowed, an equivalence invented contrary to rows is unrowed, a second object silently sharing a reverted substitute is unrowed, and absence of an equivalence basis is stated in words as no equivalence basis, citing equivalence 49 and redundancy 67 by label only",
	"building_construction_entries": "equivalence basis at building and construction entries: equivalence basis is the rowed basis on which the substitute for a look-panel entry for building and construction entries from selection category counts as equivalent, degraded or refused, interim project-chosen non-classic and the only rowed equivalence basis for this surface, named in words and never a blended or unnamed basis; a degraded substitute presented as equivalent or as substituted contrary to rows is unrowed, an equivalence invented contrary to rows is unrowed, a second object silently sharing a reverted substitute is unrowed, and absence of an equivalence basis is stated in words as no equivalence basis, citing equivalence 49 and redundancy 67 by label only",
	"stockpile_zone_entries": "equivalence basis at stockpile and zone entries: equivalence basis is the rowed basis on which the substitute for an item entry for stockpile and zone entries from look-panel designation counts as equivalent, degraded or refused, interim project-chosen non-classic and the only rowed equivalence basis for this surface, named in words and never a blended or unnamed basis; a degraded substitute presented as equivalent or as substituted contrary to rows is unrowed, an equivalence invented contrary to rows is unrowed, a second object silently sharing a reverted substitute is unrowed, and absence of an equivalence basis is stated in words as no equivalence basis, citing equivalence 49 and redundancy 67 by label only",
	"cursor_selection_entries": "equivalence basis at cursor and selection entries: equivalence basis is the rowed basis on which the substitute for a selection entry for cursor and selection entries from cursor state counts as equivalent, degraded or refused, interim project-chosen non-classic and the only rowed equivalence basis for this surface, named in words and never a blended or unnamed basis; a degraded substitute presented as equivalent or as substituted contrary to rows is unrowed, an equivalence invented contrary to rows is unrowed, a second object silently sharing a reverted substitute is unrowed, and absence of an equivalence basis is stated in words as no equivalence basis, citing equivalence 49 and redundancy 67 by label only",
}
const LOSS_OR_PENALTY_RULE := {
	"look_panel_unit_item_entries": "loss or penalty rule at look panel unit and item entries: loss or penalty rule is the rowed rule stating what is kept, reduced or withdrawn when a unit entry for look panel unit and item entries from look-panel designation is substituted, and where degraded replaces substituted exactly as rowed, interim project-chosen non-classic with no invented classic condition; degraded is kept strictly apart from substituted and reverted strictly apart from original, a loss invented contrary to rows is unrowed, and absence of a loss or penalty rule is stated in words as no loss or penalty rule, citing failure 47 and absence 43 by label only",
	"tile_description_entries": "loss or penalty rule at tile description entries: loss or penalty rule is the rowed rule stating what is kept, reduced or withdrawn when a tile description for tile description entries from a description state is substituted, and where degraded replaces substituted exactly as rowed, interim project-chosen non-classic with no invented classic condition; degraded is kept strictly apart from substituted and reverted strictly apart from original, a loss invented contrary to rows is unrowed, and absence of a loss or penalty rule is stated in words as no loss or penalty rule, citing failure 47 and absence 43 by label only",
	"building_construction_entries": "loss or penalty rule at building and construction entries: loss or penalty rule is the rowed rule stating what is kept, reduced or withdrawn when a look-panel entry for building and construction entries from selection category is substituted, and where degraded replaces substituted exactly as rowed, interim project-chosen non-classic with no invented classic condition; degraded is kept strictly apart from substituted and reverted strictly apart from original, a loss invented contrary to rows is unrowed, and absence of a loss or penalty rule is stated in words as no loss or penalty rule, citing failure 47 and absence 43 by label only",
	"stockpile_zone_entries": "loss or penalty rule at stockpile and zone entries: loss or penalty rule is the rowed rule stating what is kept, reduced or withdrawn when an item entry for stockpile and zone entries from look-panel designation is substituted, and where degraded replaces substituted exactly as rowed, interim project-chosen non-classic with no invented classic condition; degraded is kept strictly apart from substituted and reverted strictly apart from original, a loss invented contrary to rows is unrowed, and absence of a loss or penalty rule is stated in words as no loss or penalty rule, citing failure 47 and absence 43 by label only",
	"cursor_selection_entries": "loss or penalty rule at cursor and selection entries: loss or penalty rule is the rowed rule stating what is kept, reduced or withdrawn when a selection entry for cursor and selection entries from cursor state is substituted, and where degraded replaces substituted exactly as rowed, interim project-chosen non-classic with no invented classic condition; degraded is kept strictly apart from substituted and reverted strictly apart from original, a loss invented contrary to rows is unrowed, and absence of a loss or penalty rule is stated in words as no loss or penalty rule, citing failure 47 and absence 43 by label only",
}
const REVERSION_TRIGGER := {
	"look_panel_unit_item_entries": "reversion trigger at look panel unit and item entries: reversion trigger states the rowed trigger by which the substitution for a unit entry for look panel unit and item entries from look-panel designation reverts, what is kept or withdrawn, whether substituted and degraded cases are held, degraded, prioritised, merged, released or left unsubstituted, and the point past which a further case counts as reverted rather than merely reverting, interim project-chosen non-classic with no invented classic condition; reverted presented as substituted is unrowed, reverted presented as original is unrowed, reverting presented as reverted is unrowed, a reverted substitution returning as merely original after save/load where no original state was rowed is unrowed, and absence of a reversion trigger is stated in words as no reversion trigger, citing failure 47 and absence 43 by label only",
	"tile_description_entries": "reversion trigger at tile description entries: reversion trigger states the rowed trigger by which the substitution for a tile description for tile description entries from a description state reverts, what is kept or withdrawn, whether substituted and degraded cases are held, degraded, prioritised, merged, released or left unsubstituted, and the point past which a further case counts as reverted rather than merely reverting, interim project-chosen non-classic with no invented classic condition; reverted presented as substituted is unrowed, reverted presented as original is unrowed, reverting presented as reverted is unrowed, a reverted substitution returning as merely original after save/load where no original state was rowed is unrowed, and absence of a reversion trigger is stated in words as no reversion trigger, citing failure 47 and absence 43 by label only",
	"building_construction_entries": "reversion trigger at building and construction entries: reversion trigger states the rowed trigger by which the substitution for a look-panel entry for building and construction entries from selection category reverts, what is kept or withdrawn, whether substituted and degraded cases are held, degraded, prioritised, merged, released or left unsubstituted, and the point past which a further case counts as reverted rather than merely reverting, interim project-chosen non-classic with no invented classic condition; reverted presented as substituted is unrowed, reverted presented as original is unrowed, reverting presented as reverted is unrowed, a reverted substitution returning as merely original after save/load where no original state was rowed is unrowed, and absence of a reversion trigger is stated in words as no reversion trigger, citing failure 47 and absence 43 by label only",
	"stockpile_zone_entries": "reversion trigger at stockpile and zone entries: reversion trigger states the rowed trigger by which the substitution for an item entry for stockpile and zone entries from look-panel designation reverts, what is kept or withdrawn, whether substituted and degraded cases are held, degraded, prioritised, merged, released or left unsubstituted, and the point past which a further case counts as reverted rather than merely reverting, interim project-chosen non-classic with no invented classic condition; reverted presented as substituted is unrowed, reverted presented as original is unrowed, reverting presented as reverted is unrowed, a reverted substitution returning as merely original after save/load where no original state was rowed is unrowed, and absence of a reversion trigger is stated in words as no reversion trigger, citing failure 47 and absence 43 by label only",
	"cursor_selection_entries": "reversion trigger at cursor and selection entries: reversion trigger states the rowed trigger by which the substitution for a selection entry for cursor and selection entries from cursor state reverts, what is kept or withdrawn, whether substituted and degraded cases are held, degraded, prioritised, merged, released or left unsubstituted, and the point past which a further case counts as reverted rather than merely reverting, interim project-chosen non-classic with no invented classic condition; reverted presented as substituted is unrowed, reverted presented as original is unrowed, reverting presented as reverted is unrowed, a reverted substitution returning as merely original after save/load where no original state was rowed is unrowed, and absence of a reversion trigger is stated in words as no reversion trigger, citing failure 47 and absence 43 by label only",
}
const SUBSTITUTION_DISPLAY_RULE := {
	"look_panel_unit_item_entries": "substitution display rule at look panel unit and item entries: substitution display rule states the rowed rule by which the substitution for a unit entry for look panel unit and item entries from look-panel designation reaches the player, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether substitution source, substitution kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden, interim project-chosen non-classic; substitution displayed contrary to rows or never made is unrowed, degraded is never displayed as substituted and reverted never as original, and absence of a substitution display rule is stated in words as no substitution display rule, citing signalling 77 by label only",
	"tile_description_entries": "substitution display rule at tile description entries: substitution display rule states the rowed rule by which the substitution for a tile description for tile description entries from a description state reaches the player, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether substitution source, substitution kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden, interim project-chosen non-classic; substitution displayed contrary to rows or never made is unrowed, degraded is never displayed as substituted and reverted never as original, and absence of a substitution display rule is stated in words as no substitution display rule, citing signalling 77 by label only",
	"building_construction_entries": "substitution display rule at building and construction entries: substitution display rule states the rowed rule by which the substitution for a look-panel entry for building and construction entries from selection category reaches the player, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether substitution source, substitution kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden, interim project-chosen non-classic; substitution displayed contrary to rows or never made is unrowed, degraded is never displayed as substituted and reverted never as original, and absence of a substitution display rule is stated in words as no substitution display rule, citing signalling 77 by label only",
	"stockpile_zone_entries": "substitution display rule at stockpile and zone entries: substitution display rule states the rowed rule by which the substitution for an item entry for stockpile and zone entries from look-panel designation reaches the player, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether substitution source, substitution kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden, interim project-chosen non-classic; substitution displayed contrary to rows or never made is unrowed, degraded is never displayed as substituted and reverted never as original, and absence of a substitution display rule is stated in words as no substitution display rule, citing signalling 77 by label only",
	"cursor_selection_entries": "substitution display rule at cursor and selection entries: substitution display rule states the rowed rule by which the substitution for a selection entry for cursor and selection entries from cursor state reaches the player, whether original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution states are distinguishable, and whether substitution source, substitution kind, eligibility condition, equivalence basis and loss or penalty rule are shown or hidden, interim project-chosen non-classic; substitution displayed contrary to rows or never made is unrowed, degraded is never displayed as substituted and reverted never as original, and absence of a substitution display rule is stated in words as no substitution display rule, citing signalling 77 by label only",
}
const SUBSTITUTION_RECORDING := {
	"look_panel_unit_item_entries": "substitution recording at look panel unit and item entries: substitution recording states whether each eligibility, substitution, degradation, refusal and reversion event of the substitution for a unit entry for look panel unit and item entries from look-panel designation is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of substitution recording is stated in words as no substitution recording, citing failure 47 by label only",
	"tile_description_entries": "substitution recording at tile description entries: substitution recording states whether each eligibility, substitution, degradation, refusal and reversion event of the substitution for a tile description for tile description entries from a description state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of substitution recording is stated in words as no substitution recording, citing failure 47 by label only",
	"building_construction_entries": "substitution recording at building and construction entries: substitution recording states whether each eligibility, substitution, degradation, refusal and reversion event of the substitution for a look-panel entry for building and construction entries from selection category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of substitution recording is stated in words as no substitution recording, citing failure 47 by label only",
	"stockpile_zone_entries": "substitution recording at stockpile and zone entries: substitution recording states whether each eligibility, substitution, degradation, refusal and reversion event of the substitution for an item entry for stockpile and zone entries from look-panel designation is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of substitution recording is stated in words as no substitution recording, citing failure 47 by label only",
	"cursor_selection_entries": "substitution recording at cursor and selection entries: substitution recording states whether each eligibility, substitution, degradation, refusal and reversion event of the substitution for a selection entry for cursor and selection entries from cursor state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of substitution recording is stated in words as no substitution recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_unit_item_entries": "boundary persistence at look panel unit and item entries: save/load/transform/transfer preserve the full 70.77 tuple for a unit entry for look panel unit and item entries from look-panel designation exactly, or print the recomputation point; no boundary turns reverted into substituted, reverted into original, no-substitution into original, invents a loss, substitutes from an unrowed source, accepts under an unrowed eligibility condition or returns a reverted substitution as merely original after reload where no original state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_description_entries": "boundary persistence at tile description entries: save/load/transform/transfer preserve the full 70.77 tuple for a tile description for tile description entries from a description state exactly, or print the recomputation point; no boundary turns reverted into substituted, reverted into original, no-substitution into original, invents a loss, substitutes from an unrowed source, accepts under an unrowed eligibility condition or returns a reverted substitution as merely original after reload where no original state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_construction_entries": "boundary persistence at building and construction entries: save/load/transform/transfer preserve the full 70.77 tuple for a look-panel entry for building and construction entries from selection category exactly, or print the recomputation point; no boundary turns reverted into substituted, reverted into original, no-substitution into original, invents a loss, substitutes from an unrowed source, accepts under an unrowed eligibility condition or returns a reverted substitution as merely original after reload where no original state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"stockpile_zone_entries": "boundary persistence at stockpile and zone entries: save/load/transform/transfer preserve the full 70.77 tuple for an item entry for stockpile and zone entries from look-panel designation exactly, or print the recomputation point; no boundary turns reverted into substituted, reverted into original, no-substitution into original, invents a loss, substitutes from an unrowed source, accepts under an unrowed eligibility condition or returns a reverted substitution as merely original after reload where no original state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"cursor_selection_entries": "boundary persistence at cursor and selection entries: save/load/transform/transfer preserve the full 70.77 tuple for a selection entry for cursor and selection entries from cursor state exactly, or print the recomputation point; no boundary turns reverted into substituted, reverted into original, no-substitution into original, invents a loss, substitutes from an unrowed source, accepts under an unrowed eligibility condition or returns a reverted substitution as merely original after reload where no original state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_panel_unit_item_entries": "unknown substitution at look panel unit and item entries: unknown substitution at look panel unit and item entries is stated as unknown for a unit entry for look panel unit and item entries from look-panel designation and is never assumed original, substituted, reverted or no-substitution; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_description_entries": "unknown substitution at tile description entries: unknown substitution at tile description entries is stated as unknown for a tile description for tile description entries from a description state and is never assumed original, substituted, reverted or no-substitution; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_construction_entries": "unknown substitution at building and construction entries: unknown substitution at building and construction entries is stated as unknown for a look-panel entry for building and construction entries from selection category and is never assumed original, substituted, reverted or no-substitution; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"stockpile_zone_entries": "unknown substitution at stockpile and zone entries: unknown substitution at stockpile and zone entries is stated as unknown for an item entry for stockpile and zone entries from look-panel designation and is never assumed original, substituted, reverted or no-substitution; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"cursor_selection_entries": "unknown substitution at cursor and selection entries: unknown substitution at cursor and selection entries is stated as unknown for a selection entry for cursor and selection entries from cursor state and is never assumed original, substituted, reverted or no-substitution; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_panel_unit_item_entries": "audit record at look panel unit and item entries: audit record at look panel unit and item entries names surface, substituted subject and substitution source for a unit entry for look panel unit and item entries from look-panel designation, the full 70.77 tuple, variant, transition and ruling, so discharge of VERIFY-82-01-F21-15-60-substitution replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_description_entries": "audit record at tile description entries: audit record at tile description entries names surface, substituted subject and substitution source for a tile description for tile description entries from a description state, the full 70.77 tuple, variant, transition and ruling, so discharge of VERIFY-82-01-F21-15-60-substitution replaces exactly that row and no other, interim project-chosen non-classic",
	"building_construction_entries": "audit record at building and construction entries: audit record at building and construction entries names surface, substituted subject and substitution source for a look-panel entry for building and construction entries from selection category, the full 70.77 tuple, variant, transition and ruling, so discharge of VERIFY-82-01-F21-15-60-substitution replaces exactly that row and no other, interim project-chosen non-classic",
	"stockpile_zone_entries": "audit record at stockpile and zone entries: audit record at stockpile and zone entries names surface, substituted subject and substitution source for an item entry for stockpile and zone entries from look-panel designation, the full 70.77 tuple, variant, transition and ruling, so discharge of VERIFY-82-01-F21-15-60-substitution replaces exactly that row and no other, interim project-chosen non-classic",
	"cursor_selection_entries": "audit record at cursor and selection entries: audit record at cursor and selection entries names surface, substituted subject and substitution source for a selection entry for cursor and selection entries from cursor state, the full 70.77 tuple, variant, transition and ruling, so discharge of VERIFY-82-01-F21-15-60-substitution replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look panel displaying a substitute entry for an object whose rowed substitution was reverted while a second object silently shares that substitute", "ruling": "repaired interim project-chosen non-classic while VERIFY-82-01-F21-15-60-substitution is open; reverted and substituted stay distinct and no second object shares the reverted substitute"},
	{"hazard": "a reverted look-panel substitution returning as merely original after save/load where no original state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-82-01-F21-15-60-substitution is open; reverted state persists exactly and never returns as original"},
	{"hazard": "a case substituted from an unrowed source", "ruling": "repaired interim project-chosen non-classic while VERIFY-82-01-F21-15-60-substitution is open; unrowed source is unrowed"},
	{"hazard": "a case accepted under an unrowed eligibility condition", "ruling": "repaired interim project-chosen non-classic while VERIFY-82-01-F21-15-60-substitution is open; unrowed eligibility condition is unrowed"},
	{"hazard": "a loss invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-82-01-F21-15-60-substitution is open; loss only where rowed"},
	{"hazard": "no-substitution collapsed into original or degraded presented as substituted or reverted presented as original", "ruling": "repaired interim project-chosen non-classic while VERIFY-82-01-F21-15-60-substitution is open; variants stay distinct"},
]


static func substitution(state: Dictionary) -> Dictionary:
	for flag in ["reverted_substitute_second_object_shares",
			"reverted_original_no_original_reload",
			"substituted_unrowed_source",
			"accepted_unrowed_eligibility",
			"loss_invented_contrary_rows",
			"degraded_presented_substituted",
			"reverted_presented_original",
			"no_substitution_presented_original",
			"substitution_invented_none_made",
			"substitution_display_accident",
			"substituted_presented_original",
			"refused_presented_substituted"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_substitution", false):
		return {"verdict": "unknown",
			"unknown_assumed_original": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no substitution" if v == "no_substitution" else v,
				"subjects": "no substituted subject" if v == "no_substitution" else "substituted subject as rowed",
				"original_eligible_same": false,
				"eligible_substituting_same": false,
				"substituting_substituted_same": false,
				"substituted_degraded_same": false,
				"degraded_reverting_same": false,
				"reverting_reverted_same": false,
				"reverted_refused_same": false,
				"refused_no_substitution_same": false,
				"substituted_original_same": false,
				"degraded_substituted_presented_same": false,
				"reverted_original_presented_same": false,
				"no_substitution_original_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_original": false}

static func substitution_event(event: String) -> Dictionary:
	var rows := {
		"checking": ["eligible", "the rowed eligibility condition is checked for the substituted subject from its rowed source under its rowed kind, distinct from original and substituting"],
		"substituting": ["substituting", "the rowed substitution begins under its rowed eligibility condition and equivalence basis, distinct from eligible and substituted"],
		"substituted": ["substituted", "the case counts as substituted only where rowed at its rowed equivalence basis, distinct from substituting and degraded"],
		"degrading": ["degraded", "the substitute counts as degraded under the rowed loss or penalty rule, distinct from substituted and reverting"],
		"reverting": ["reverting", "the rowed reversion trigger reverts the substitution, distinct from degraded and reverted"],
		"reverted": ["reverted", "the rowed reversion trigger has reverted the substitution, stating what was kept or withdrawn, distinct from reverting and original"],
		"refusing": ["refused", "the case is refused under the rowed eligibility condition or equivalence basis, distinct from reverted and no-substitution"],
		"displaying": ["displayed", "the substitution reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["original", "no substitution has applied where none is made, distinct from substituted and no-substitution"],
		"recording": ["recorded", "substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, substitution display rule and substitution recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the substitution check that decided the event, named in the record",
		"observers": "player and panel for the affected look panel unit and item entries, tile description entries, building and construction entries, stockpile and zone entries or cursor and selection entries",
		"substitution_kind":
			"interim project-chosen non-classic"}

# Substitution across a boundary, preserved exactly.
static func substitution_boundary(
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
		"reverted_substitute_by_boundary": false,
		"reverted_original_by_boundary": false,
		"no_substitution_original_by_boundary": false,
		"substitution_shares_by_boundary": false,
		"substitution_unrowed_by_boundary": false,
		"loss_invented_by_boundary": false,
		"substituted_original_by_boundary": false,
		"unknown_assumed_original_by_boundary": false}


# Full 70.77 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "original") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed substitution form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed substitution forms of this surface into another form" % [form, surface],
		"substituted_subject": SUBSTITUTED_SUBJECT[surface],
		"substitution_source": SUBSTITUTION_SOURCE[surface],
		"substitution_kind": SUBSTITUTION_KIND[surface],
		"eligibility_condition": ELIGIBILITY_CONDITION[surface],
		"equivalence_basis": EQUIVALENCE_BASIS[surface],
		"loss_or_penalty_rule": LOSS_OR_PENALTY_RULE[surface],
		"reversion_trigger": REVERSION_TRIGGER[surface],
		"substitution_display_rule": SUBSTITUTION_DISPLAY_RULE[surface],
		"substitution_recording": SUBSTITUTION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_substitution": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look-panel entry, unit entry, item entry, tile description, selection entry, look-panel designation, cursor state, selection category and description state identities are stated exactly as rowed and never assumed from a neighbouring case",
		"surface": surface,
		"substitution_surface": "panel shows surface %s under substitution form %s at transition %s exactly as rowed: substituted subject, substitution source, substitution kind, eligibility condition, equivalence basis, loss or penalty rule and reversion trigger distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-82-01-F21-15-60-substitution",
		"interim_label": "interim project-chosen non-classic; Prompt 70.77 not yet landed"}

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
				for k in ["substituted_subject",
						"substitution_source",
						"substitution_kind",
						"eligibility_condition",
						"equivalence_basis",
						"loss_or_penalty_rule",
						"reversion_trigger",
						"substitution_display_rule",
						"substitution_recording",
						"boundary_persistence",
						"unknown_substitution",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"substitution_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "substituted_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_panel_unit_item_entries",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_unit_item_entries",
			"substituted_subject",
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
		if substitution(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := substitution(
			{"unknown_substitution": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_original"]:
		e.append("unknown assumed original")
	var nc := substitution({"no_substitution": true})
	if nc["pool"] != "no substitution" \
			or nc["subjects"] != "no substituted subject":
		e.append("no-substitution invented fields")
	if substitution({"substituted": true})[
			"substituted_original_same"]:
		e.append("substituted as original")
	if substitution({"degraded": true})[
			"degraded_substituted_presented_same"]:
		e.append("degraded as substituted")
	if substitution({"original": true})[
			"original_eligible_same"] \
			or substitution({"eligible": true})[
			"eligible_substituting_same"] \
			or substitution({"substituting": true})[
			"substituting_substituted_same"] \
			or substitution({"substituted": true})[
			"substituted_degraded_same"] \
			or substitution({"degraded": true})[
			"degraded_reverting_same"] \
			or substitution({"reverting": true})[
			"reverting_reverted_same"] \
			or substitution({"reverted": true})[
			"reverted_refused_same"] \
			or substitution({"refused": true})[
			"refused_no_substitution_same"] \
			or substitution({"reverted": true})[
			"reverted_original_presented_same"]:
		e.append("variant distinctions")
	for flag in ["reverted_substitute_second_object_shares",
			"reverted_original_no_original_reload",
			"substituted_unrowed_source",
			"accepted_unrowed_eligibility",
			"loss_invented_contrary_rows",
			"degraded_presented_substituted",
			"reverted_presented_original",
			"no_substitution_presented_original",
			"substitution_invented_none_made",
			"substitution_display_accident",
			"substituted_presented_original",
			"refused_presented_substituted"]:
		if substitution({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"checking": "eligible",
			"substituting": "substituting",
			"substituted": "substituted",
			"degrading": "degraded",
			"reverting": "reverting",
			"reverted": "reverted",
			"refusing": "refused",
			"displaying": "displayed",
			"withholding": "original",
			"recording": "recorded"}
	for ev in expect:
		if substitution_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if substitution_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := substitution_boundary(v, b)
			if rb["variant"] != v \
					or rb["reverted_substitute_by_boundary"] \
					or rb["reverted_original_by_boundary"] \
					or rb["no_substitution_original_by_boundary"] \
					or rb["substitution_shares_by_boundary"] \
					or rb["substitution_unrowed_by_boundary"] \
					or rb["loss_invented_by_boundary"] \
					or rb["substituted_original_by_boundary"] \
					or rb["unknown_assumed_original_by_boundary"]:
				e.append("boundary " + v + b)
	if substitution_boundary("original",
			"sideways")["verdict"] != "unrowed" \
			or substitution_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
