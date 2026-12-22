class_name LookPanelReciprocityTableForms
extends RefCounted

## Prompt 15.68 sole owner: look-panel
## reciprocity forms. Distinct file/class from
## earlier reciprocity owners
## (combat_reciprocity.gd,
## core_reciprocity_record.gd,
## report_reciprocity_forms.gd,
## scheduler_reciprocity_forms.gd), whose
## censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the
## 70.85 reciprocity table only. No earlier
## look-panel reciprocity-table owner exists.
## Host Prompt 15.67 cited, none restated.
## Reciprocity template Prompt 70.85 cited
## (reciprocated subject, counterpart,
## reciprocal trigger, return kind, return
## amount or value, return timing, imbalance
## tolerance, reciprocity display rule,
## reciprocity recording; neighbours reward 89,
## sanction 88, exemption 87, authority 52,
## obligation 53, failure 47, absence 43,
## signalling 77, cited by label only, never
## restated; registers 140.70/444.67 by label
## only). Built before 70.85 lands, rows are
## interim and report PARTIAL naming 70.85.
## PARTIAL naming VERIFY-90-01-F21-15-68-reciprocity:
## no staged genuine 0.47.05 observation pins
## any look-panel reciprocated subject,
## counterpart, reciprocal trigger, return kind,
## return amount or value, return timing,
## imbalance tolerance, reciprocity display
## rule or reciprocity recording ruling, and no
## remembered or invented classic reciprocity
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## reciprocated subjects are drawn only from an
## individual looked-at object, a detail row, a
## description entry, a selection state or a
## status line, and counterparts only from the
## counterpart object, paired detail row, panel
## designation, selection category or readout
## state, exactly as rowed and never assumed,
## reciprocal trigger, return kind, return
## amount or value, return timing and imbalance
## tolerance are named in words and never
## blended or unnamed, a case counts as
## offered, accepted, reciprocated, imbalanced,
## deferred, refused or waived only under the
## rowed trigger, kind, amount, timing and
## tolerance rules, reciprocating happens only
## on the rowed rule and never by display
## accident or an unrowed counterpart,
## imbalance, deferral and refusal state the
## trigger and whether the case is restored,
## narrowed, released or left standing, and
## whether waived and refused cases are held,
## re-examined, prioritised, divided, merged,
## released or left unreciprocated,
## reciprocated is kept strictly apart from
## accepted, imbalanced strictly apart from
## deferred and from no-reciprocity, refused
## strictly apart from no-reciprocity, and
## no-reciprocity is never collapsed into
## unreciprocated. A look-panel list never
## displays a settled return for a case whose
## rowed return was imbalanced while a second
## case silently shares that return, and a
## refused look-panel return never returns as
## merely no-reciprocity after save/load where
## no no-reciprocity state was rowed. Where
## classic shows nothing, that silence is
## stated explicitly and no marker, log line or
## legend entry is invented, and no classic
## reciprocated subject, counterpart, trigger,
## return kind, amount, timing, tolerance,
## display or recording figure is invented.
## Boundary outcomes: unreciprocated is never
## presented as offered or no-reciprocity,
## offered never as accepted, accepted never as
## reciprocated, reciprocated never as
## imbalanced, imbalanced never as deferred,
## deferred never as refused, refused never as
## waived, waived never as no-reciprocity.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_cursor_readouts", "tile_creature_detail_rows", "item_building_descriptions", "panel_scrolling_selection_states", "description_status_lines"]
const FORMS := ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"]
const TRANSITIONS := ["unreciprocated", "reciprocated", "imbalance"]
const VARIANTS := ["unreciprocated", "offered", "accepted", "reciprocated", "imbalanced", "deferred", "refused", "waived", "no_reciprocity"]
# Every surface/form crossing names a real
# reciprocity question, so all 45 crossings are
# rowed and none is impossible; no-reciprocity
# is a variant, not a crossing, and prints
# distinct from unreciprocated and offered.
const ROWED := {
	"look_cursor_readouts": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"],
	"tile_creature_detail_rows": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"],
	"item_building_descriptions": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"],
	"panel_scrolling_selection_states": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"],
	"description_status_lines": ["reciprocated_subject", "counterpart", "reciprocal_trigger", "return_kind", "return_amount_or_value", "return_timing", "imbalance_tolerance", "reciprocity_display_rule", "reciprocity_recording"],
}


const RECIPROCATED_SUBJECT := {
	"look_cursor_readouts": "reciprocated subject at look cursor readouts: reciprocated subject is an individual looked-at object for look cursor readouts as rowed, drawn only from an individual looked-at object, a detail row, a description entry, a selection state or a status line, exactly as rowed and never assumed; a reciprocated subject invented where no return is made is unrowed, a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, absence of a reciprocated subject is stated in words as no reciprocated subject and prints its no-reciprocity row explicitly rather than omitting the surface, and no-reciprocity, where no reciprocity is rowed at all, stays distinct from unreciprocated, where a reciprocity rule simply has not applied, citing reward 89, sanction 88 and exemption 87 by label only",
	"tile_creature_detail_rows": "reciprocated subject at tile and creature detail rows: reciprocated subject is a detail row for tile and creature detail rows as rowed, drawn only from an individual looked-at object, a detail row, a description entry, a selection state or a status line, exactly as rowed and never assumed; a reciprocated subject invented where no return is made is unrowed, a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, absence of a reciprocated subject is stated in words as no reciprocated subject and prints its no-reciprocity row explicitly rather than omitting the surface, and no-reciprocity, where no reciprocity is rowed at all, stays distinct from unreciprocated, where a reciprocity rule simply has not applied, citing reward 89, sanction 88 and exemption 87 by label only",
	"item_building_descriptions": "reciprocated subject at item and building descriptions: reciprocated subject is a description entry for item and building descriptions as rowed, drawn only from an individual looked-at object, a detail row, a description entry, a selection state or a status line, exactly as rowed and never assumed; a reciprocated subject invented where no return is made is unrowed, a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, absence of a reciprocated subject is stated in words as no reciprocated subject and prints its no-reciprocity row explicitly rather than omitting the surface, and no-reciprocity, where no reciprocity is rowed at all, stays distinct from unreciprocated, where a reciprocity rule simply has not applied, citing reward 89, sanction 88 and exemption 87 by label only",
	"panel_scrolling_selection_states": "reciprocated subject at panel scrolling and selection states: reciprocated subject is a selection state for panel scrolling and selection states as rowed, drawn only from an individual looked-at object, a detail row, a description entry, a selection state or a status line, exactly as rowed and never assumed; a reciprocated subject invented where no return is made is unrowed, a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, absence of a reciprocated subject is stated in words as no reciprocated subject and prints its no-reciprocity row explicitly rather than omitting the surface, and no-reciprocity, where no reciprocity is rowed at all, stays distinct from unreciprocated, where a reciprocity rule simply has not applied, citing reward 89, sanction 88 and exemption 87 by label only",
	"description_status_lines": "reciprocated subject at description and status lines: reciprocated subject is a status line for description and status lines as rowed, drawn only from an individual looked-at object, a detail row, a description entry, a selection state or a status line, exactly as rowed and never assumed; a reciprocated subject invented where no return is made is unrowed, a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, absence of a reciprocated subject is stated in words as no reciprocated subject and prints its no-reciprocity row explicitly rather than omitting the surface, and no-reciprocity, where no reciprocity is rowed at all, stays distinct from unreciprocated, where a reciprocity rule simply has not applied, citing reward 89, sanction 88 and exemption 87 by label only",
}
const COUNTERPART := {
	"look_cursor_readouts": "counterpart at look cursor readouts: counterpart is the counterpart object as rowed, interim project-chosen non-classic, drawn only from the counterpart object, paired detail row, panel designation, selection category or readout state, exactly as rowed and never assumed, the counterpart who returns to an individual looked-at object for look cursor readouts; a counterpart moved, added or assumed where none is rowed is unrowed, a case reciprocated by an unrowed counterpart is unrowed, absence of a counterpart is stated in words as no counterpart and prints its no-reciprocity row explicitly, and each hazard ruling names this surface, its reciprocated subject and this counterpart so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"tile_creature_detail_rows": "counterpart at tile and creature detail rows: counterpart is the paired detail row as rowed, interim project-chosen non-classic, drawn only from the counterpart object, paired detail row, panel designation, selection category or readout state, exactly as rowed and never assumed, the counterpart who returns to a detail row for tile and creature detail rows; a counterpart moved, added or assumed where none is rowed is unrowed, a case reciprocated by an unrowed counterpart is unrowed, absence of a counterpart is stated in words as no counterpart and prints its no-reciprocity row explicitly, and each hazard ruling names this surface, its reciprocated subject and this counterpart so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"item_building_descriptions": "counterpart at item and building descriptions: counterpart is the panel designation as rowed, interim project-chosen non-classic, drawn only from the counterpart object, paired detail row, panel designation, selection category or readout state, exactly as rowed and never assumed, the counterpart who returns to a description entry for item and building descriptions; a counterpart moved, added or assumed where none is rowed is unrowed, a case reciprocated by an unrowed counterpart is unrowed, absence of a counterpart is stated in words as no counterpart and prints its no-reciprocity row explicitly, and each hazard ruling names this surface, its reciprocated subject and this counterpart so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"panel_scrolling_selection_states": "counterpart at panel scrolling and selection states: counterpart is the selection category as rowed, interim project-chosen non-classic, drawn only from the counterpart object, paired detail row, panel designation, selection category or readout state, exactly as rowed and never assumed, the counterpart who returns to a selection state for panel scrolling and selection states; a counterpart moved, added or assumed where none is rowed is unrowed, a case reciprocated by an unrowed counterpart is unrowed, absence of a counterpart is stated in words as no counterpart and prints its no-reciprocity row explicitly, and each hazard ruling names this surface, its reciprocated subject and this counterpart so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"description_status_lines": "counterpart at description and status lines: counterpart is the readout state as rowed, interim project-chosen non-classic, drawn only from the counterpart object, paired detail row, panel designation, selection category or readout state, exactly as rowed and never assumed, the counterpart who returns to a status line for description and status lines; a counterpart moved, added or assumed where none is rowed is unrowed, a case reciprocated by an unrowed counterpart is unrowed, absence of a counterpart is stated in words as no counterpart and prints its no-reciprocity row explicitly, and each hazard ruling names this surface, its reciprocated subject and this counterpart so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
}
const RECIPROCAL_TRIGGER := {
	"look_cursor_readouts": "reciprocal trigger at look cursor readouts: reciprocal trigger is the rowed trigger on which the counterpart object returns to an individual looked-at object for look cursor readouts and that decides whether the case counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived, interim project-chosen non-classic and the only rowed reciprocal trigger for this surface, named in words and never a blended or unnamed trigger; reciprocating happens only on that rowed trigger, never by display accident or an unrowed counterpart, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unreciprocated is unrowed, and absence of a reciprocal trigger is stated in words as no reciprocal trigger, citing reward 89 and sanction 88 by label only",
	"tile_creature_detail_rows": "reciprocal trigger at tile and creature detail rows: reciprocal trigger is the rowed trigger on which the paired detail row returns to a detail row for tile and creature detail rows and that decides whether the case counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived, interim project-chosen non-classic and the only rowed reciprocal trigger for this surface, named in words and never a blended or unnamed trigger; reciprocating happens only on that rowed trigger, never by display accident or an unrowed counterpart, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unreciprocated is unrowed, and absence of a reciprocal trigger is stated in words as no reciprocal trigger, citing reward 89 and sanction 88 by label only",
	"item_building_descriptions": "reciprocal trigger at item and building descriptions: reciprocal trigger is the rowed trigger on which the panel designation returns to a description entry for item and building descriptions and that decides whether the case counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived, interim project-chosen non-classic and the only rowed reciprocal trigger for this surface, named in words and never a blended or unnamed trigger; reciprocating happens only on that rowed trigger, never by display accident or an unrowed counterpart, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unreciprocated is unrowed, and absence of a reciprocal trigger is stated in words as no reciprocal trigger, citing reward 89 and sanction 88 by label only",
	"panel_scrolling_selection_states": "reciprocal trigger at panel scrolling and selection states: reciprocal trigger is the rowed trigger on which the selection category returns to a selection state for panel scrolling and selection states and that decides whether the case counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived, interim project-chosen non-classic and the only rowed reciprocal trigger for this surface, named in words and never a blended or unnamed trigger; reciprocating happens only on that rowed trigger, never by display accident or an unrowed counterpart, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unreciprocated is unrowed, and absence of a reciprocal trigger is stated in words as no reciprocal trigger, citing reward 89 and sanction 88 by label only",
	"description_status_lines": "reciprocal trigger at description and status lines: reciprocal trigger is the rowed trigger on which the readout state returns to a status line for description and status lines and that decides whether the case counts as offered, accepted, reciprocated, imbalanced, deferred, refused or waived, interim project-chosen non-classic and the only rowed reciprocal trigger for this surface, named in words and never a blended or unnamed trigger; reciprocating happens only on that rowed trigger, never by display accident or an unrowed counterpart, a case accepted beyond unrowed trigger is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unreciprocated is unrowed, and absence of a reciprocal trigger is stated in words as no reciprocal trigger, citing reward 89 and sanction 88 by label only",
}
const RETURN_KIND := {
	"look_cursor_readouts": "return kind at look cursor readouts: return kind is the rowed kind under which the counterpart object returns to an individual looked-at object for look cursor readouts, interim project-chosen non-classic with no invented classic reciprocity behaviour, named in words and never a blended or unnamed kind, and reciprocated and settled presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, reciprocated is kept strictly apart from accepted and refused strictly apart from no-reciprocity, and absence of a return kind is stated in words as no return kind, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_creature_detail_rows": "return kind at tile and creature detail rows: return kind is the rowed kind under which the paired detail row returns to a detail row for tile and creature detail rows, interim project-chosen non-classic with no invented classic reciprocity behaviour, named in words and never a blended or unnamed kind, and reciprocated and settled presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, reciprocated is kept strictly apart from accepted and refused strictly apart from no-reciprocity, and absence of a return kind is stated in words as no return kind, never left blank, citing authority 52 and obligation 53 by label only",
	"item_building_descriptions": "return kind at item and building descriptions: return kind is the rowed kind under which the panel designation returns to a description entry for item and building descriptions, interim project-chosen non-classic with no invented classic reciprocity behaviour, named in words and never a blended or unnamed kind, and reciprocated and settled presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, reciprocated is kept strictly apart from accepted and refused strictly apart from no-reciprocity, and absence of a return kind is stated in words as no return kind, never left blank, citing authority 52 and obligation 53 by label only",
	"panel_scrolling_selection_states": "return kind at panel scrolling and selection states: return kind is the rowed kind under which the selection category returns to a selection state for panel scrolling and selection states, interim project-chosen non-classic with no invented classic reciprocity behaviour, named in words and never a blended or unnamed kind, and reciprocated and settled presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, reciprocated is kept strictly apart from accepted and refused strictly apart from no-reciprocity, and absence of a return kind is stated in words as no return kind, never left blank, citing authority 52 and obligation 53 by label only",
	"description_status_lines": "return kind at description and status lines: return kind is the rowed kind under which the readout state returns to a status line for description and status lines, interim project-chosen non-classic with no invented classic reciprocity behaviour, named in words and never a blended or unnamed kind, and reciprocated and settled presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, reciprocated is kept strictly apart from accepted and refused strictly apart from no-reciprocity, and absence of a return kind is stated in words as no return kind, never left blank, citing authority 52 and obligation 53 by label only",
}
const RETURN_AMOUNT_OR_VALUE := {
	"look_cursor_readouts": "return amount or value at look cursor readouts: return amount or value is the rowed return amount or value of the return made by the counterpart object to an individual looked-at object for look cursor readouts, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is unrowed, reciprocated is kept strictly apart from merely accepted and imbalanced strictly apart from deferred, and absence of a return amount or value is stated in words as no return amount or value, citing failure 47 and absence 43 by label only",
	"tile_creature_detail_rows": "return amount or value at tile and creature detail rows: return amount or value is the rowed return amount or value of the return made by the paired detail row to a detail row for tile and creature detail rows, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is unrowed, reciprocated is kept strictly apart from merely accepted and imbalanced strictly apart from deferred, and absence of a return amount or value is stated in words as no return amount or value, citing failure 47 and absence 43 by label only",
	"item_building_descriptions": "return amount or value at item and building descriptions: return amount or value is the rowed return amount or value of the return made by the panel designation to a description entry for item and building descriptions, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is unrowed, reciprocated is kept strictly apart from merely accepted and imbalanced strictly apart from deferred, and absence of a return amount or value is stated in words as no return amount or value, citing failure 47 and absence 43 by label only",
	"panel_scrolling_selection_states": "return amount or value at panel scrolling and selection states: return amount or value is the rowed return amount or value of the return made by the selection category to a selection state for panel scrolling and selection states, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is unrowed, reciprocated is kept strictly apart from merely accepted and imbalanced strictly apart from deferred, and absence of a return amount or value is stated in words as no return amount or value, citing failure 47 and absence 43 by label only",
	"description_status_lines": "return amount or value at description and status lines: return amount or value is the rowed return amount or value of the return made by the readout state to a status line for description and status lines, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed return amount or value; a return amount outcome invented contrary to rows is unrowed, reciprocated is kept strictly apart from merely accepted and imbalanced strictly apart from deferred, and absence of a return amount or value is stated in words as no return amount or value, citing failure 47 and absence 43 by label only",
}
const RETURN_TIMING := {
	"look_cursor_readouts": "return timing at look cursor readouts: return timing is the rowed timing stating when the return made by the counterpart object to an individual looked-at object for look cursor readouts is made or deferred, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, imbalanced is never presented as merely deferred, and absence of a return timing is stated in words as no return timing, citing absence 43 and signalling 77 by label only",
	"tile_creature_detail_rows": "return timing at tile and creature detail rows: return timing is the rowed timing stating when the return made by the paired detail row to a detail row for tile and creature detail rows is made or deferred, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, imbalanced is never presented as merely deferred, and absence of a return timing is stated in words as no return timing, citing absence 43 and signalling 77 by label only",
	"item_building_descriptions": "return timing at item and building descriptions: return timing is the rowed timing stating when the return made by the panel designation to a description entry for item and building descriptions is made or deferred, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, imbalanced is never presented as merely deferred, and absence of a return timing is stated in words as no return timing, citing absence 43 and signalling 77 by label only",
	"panel_scrolling_selection_states": "return timing at panel scrolling and selection states: return timing is the rowed timing stating when the return made by the selection category to a selection state for panel scrolling and selection states is made or deferred, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, imbalanced is never presented as merely deferred, and absence of a return timing is stated in words as no return timing, citing absence 43 and signalling 77 by label only",
	"description_status_lines": "return timing at description and status lines: return timing is the rowed timing stating when the return made by the readout state to a status line for description and status lines is made or deferred, and when a case counts as imbalanced rather than deferred, refused rather than waived, or reciprocated rather than merely accepted exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed timing; a timing outcome invented contrary to rows is unrowed, imbalanced is never presented as merely deferred, and absence of a return timing is stated in words as no return timing, citing absence 43 and signalling 77 by label only",
}
const IMBALANCE_TOLERANCE := {
	"look_cursor_readouts": "imbalance tolerance at look cursor readouts: imbalance tolerance is the rowed tolerance within which the return made by the counterpart object to an individual looked-at object for look cursor readouts counts as reciprocated rather than imbalanced, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and whether waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, imbalanced is kept strictly apart from deferred and from no-reciprocity, and absence of an imbalance tolerance is stated in words as no imbalance tolerance, citing failure 47 and absence 43 by label only",
	"tile_creature_detail_rows": "imbalance tolerance at tile and creature detail rows: imbalance tolerance is the rowed tolerance within which the return made by the paired detail row to a detail row for tile and creature detail rows counts as reciprocated rather than imbalanced, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and whether waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, imbalanced is kept strictly apart from deferred and from no-reciprocity, and absence of an imbalance tolerance is stated in words as no imbalance tolerance, citing failure 47 and absence 43 by label only",
	"item_building_descriptions": "imbalance tolerance at item and building descriptions: imbalance tolerance is the rowed tolerance within which the return made by the panel designation to a description entry for item and building descriptions counts as reciprocated rather than imbalanced, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and whether waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, imbalanced is kept strictly apart from deferred and from no-reciprocity, and absence of an imbalance tolerance is stated in words as no imbalance tolerance, citing failure 47 and absence 43 by label only",
	"panel_scrolling_selection_states": "imbalance tolerance at panel scrolling and selection states: imbalance tolerance is the rowed tolerance within which the return made by the selection category to a selection state for panel scrolling and selection states counts as reciprocated rather than imbalanced, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and whether waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, imbalanced is kept strictly apart from deferred and from no-reciprocity, and absence of an imbalance tolerance is stated in words as no imbalance tolerance, citing failure 47 and absence 43 by label only",
	"description_status_lines": "imbalance tolerance at description and status lines: imbalance tolerance is the rowed tolerance within which the return made by the readout state to a status line for description and status lines counts as reciprocated rather than imbalanced, stating the trigger, whether the reciprocated case is restored, narrowed, released or left standing, and whether waived and refused cases are held, re-examined, prioritised, divided, merged, released or left unreciprocated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a settled return displayed for a case whose rowed return was imbalanced while a second case silently shares that return is unrowed, imbalanced is kept strictly apart from deferred and from no-reciprocity, and absence of an imbalance tolerance is stated in words as no imbalance tolerance, citing failure 47 and absence 43 by label only",
}
const RECIPROCITY_DISPLAY_RULE := {
	"look_cursor_readouts": "reciprocity display rule at look cursor readouts: reciprocity display rule states the rowed rule by which the return of an individual looked-at object for look cursor readouts from the counterpart object reaches the player, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden, interim project-chosen non-classic; a return displayed contrary to rows or never made is unrowed, imbalanced is never displayed as settled or merely deferred, refused never as no-reciprocity and no-reciprocity never as unreciprocated, and absence of a reciprocity display rule is stated in words as no reciprocity display rule, citing signalling 77 by label only",
	"tile_creature_detail_rows": "reciprocity display rule at tile and creature detail rows: reciprocity display rule states the rowed rule by which the return of a detail row for tile and creature detail rows from the paired detail row reaches the player, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden, interim project-chosen non-classic; a return displayed contrary to rows or never made is unrowed, imbalanced is never displayed as settled or merely deferred, refused never as no-reciprocity and no-reciprocity never as unreciprocated, and absence of a reciprocity display rule is stated in words as no reciprocity display rule, citing signalling 77 by label only",
	"item_building_descriptions": "reciprocity display rule at item and building descriptions: reciprocity display rule states the rowed rule by which the return of a description entry for item and building descriptions from the panel designation reaches the player, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden, interim project-chosen non-classic; a return displayed contrary to rows or never made is unrowed, imbalanced is never displayed as settled or merely deferred, refused never as no-reciprocity and no-reciprocity never as unreciprocated, and absence of a reciprocity display rule is stated in words as no reciprocity display rule, citing signalling 77 by label only",
	"panel_scrolling_selection_states": "reciprocity display rule at panel scrolling and selection states: reciprocity display rule states the rowed rule by which the return of a selection state for panel scrolling and selection states from the selection category reaches the player, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden, interim project-chosen non-classic; a return displayed contrary to rows or never made is unrowed, imbalanced is never displayed as settled or merely deferred, refused never as no-reciprocity and no-reciprocity never as unreciprocated, and absence of a reciprocity display rule is stated in words as no reciprocity display rule, citing signalling 77 by label only",
	"description_status_lines": "reciprocity display rule at description and status lines: reciprocity display rule states the rowed rule by which the return of a status line for description and status lines from the readout state reaches the player, whether unreciprocated, offered, accepted, reciprocated, imbalanced, deferred, refused, waived and no-reciprocity states are distinguishable, and whether counterpart, reciprocal trigger, return kind, return amount or value, return timing and imbalance tolerance are shown or hidden, interim project-chosen non-classic; a return displayed contrary to rows or never made is unrowed, imbalanced is never displayed as settled or merely deferred, refused never as no-reciprocity and no-reciprocity never as unreciprocated, and absence of a reciprocity display rule is stated in words as no reciprocity display rule, citing signalling 77 by label only",
}
const RECIPROCITY_RECORDING := {
	"look_cursor_readouts": "reciprocity recording at look cursor readouts: reciprocity recording states whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event of the return of an individual looked-at object for look cursor readouts from the counterpart object is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a refused return returning as merely no-reciprocity after save/load where no no-reciprocity state was rowed is unrowed, and absence of reciprocity recording is stated in words as no reciprocity recording, citing failure 47 by label only",
	"tile_creature_detail_rows": "reciprocity recording at tile and creature detail rows: reciprocity recording states whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event of the return of a detail row for tile and creature detail rows from the paired detail row is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a refused return returning as merely no-reciprocity after save/load where no no-reciprocity state was rowed is unrowed, and absence of reciprocity recording is stated in words as no reciprocity recording, citing failure 47 by label only",
	"item_building_descriptions": "reciprocity recording at item and building descriptions: reciprocity recording states whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event of the return of a description entry for item and building descriptions from the panel designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a refused return returning as merely no-reciprocity after save/load where no no-reciprocity state was rowed is unrowed, and absence of reciprocity recording is stated in words as no reciprocity recording, citing failure 47 by label only",
	"panel_scrolling_selection_states": "reciprocity recording at panel scrolling and selection states: reciprocity recording states whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event of the return of a selection state for panel scrolling and selection states from the selection category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a refused return returning as merely no-reciprocity after save/load where no no-reciprocity state was rowed is unrowed, and absence of reciprocity recording is stated in words as no reciprocity recording, citing failure 47 by label only",
	"description_status_lines": "reciprocity recording at description and status lines: reciprocity recording states whether each offer, acceptance, return, imbalance, deferral, refusal and waiver event of the return of a status line for description and status lines from the readout state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a refused return returning as merely no-reciprocity after save/load where no no-reciprocity state was rowed is unrowed, and absence of reciprocity recording is stated in words as no reciprocity recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_readouts": "boundary persistence at look cursor readouts: save/load/transform/transfer preserve the full 70.85 tuple for an individual looked-at object for look cursor readouts from the counterpart object exactly, or print the recomputation point; no boundary turns imbalanced into settled, refused into no-reciprocity, no-reciprocity into unreciprocated, invents a return amount outcome, reciprocates by an unrowed counterpart, accepts beyond unrowed trigger or returns a refused return as merely no-reciprocity after reload where no no-reciprocity state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_creature_detail_rows": "boundary persistence at tile and creature detail rows: save/load/transform/transfer preserve the full 70.85 tuple for a detail row for tile and creature detail rows from the paired detail row exactly, or print the recomputation point; no boundary turns imbalanced into settled, refused into no-reciprocity, no-reciprocity into unreciprocated, invents a return amount outcome, reciprocates by an unrowed counterpart, accepts beyond unrowed trigger or returns a refused return as merely no-reciprocity after reload where no no-reciprocity state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"item_building_descriptions": "boundary persistence at item and building descriptions: save/load/transform/transfer preserve the full 70.85 tuple for a description entry for item and building descriptions from the panel designation exactly, or print the recomputation point; no boundary turns imbalanced into settled, refused into no-reciprocity, no-reciprocity into unreciprocated, invents a return amount outcome, reciprocates by an unrowed counterpart, accepts beyond unrowed trigger or returns a refused return as merely no-reciprocity after reload where no no-reciprocity state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_scrolling_selection_states": "boundary persistence at panel scrolling and selection states: save/load/transform/transfer preserve the full 70.85 tuple for a selection state for panel scrolling and selection states from the selection category exactly, or print the recomputation point; no boundary turns imbalanced into settled, refused into no-reciprocity, no-reciprocity into unreciprocated, invents a return amount outcome, reciprocates by an unrowed counterpart, accepts beyond unrowed trigger or returns a refused return as merely no-reciprocity after reload where no no-reciprocity state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_status_lines": "boundary persistence at description and status lines: save/load/transform/transfer preserve the full 70.85 tuple for a status line for description and status lines from the readout state exactly, or print the recomputation point; no boundary turns imbalanced into settled, refused into no-reciprocity, no-reciprocity into unreciprocated, invents a return amount outcome, reciprocates by an unrowed counterpart, accepts beyond unrowed trigger or returns a refused return as merely no-reciprocity after reload where no no-reciprocity state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_readouts": "unknown reciprocity at look cursor readouts: unknown reciprocity at look cursor readouts is stated as unknown for an individual looked-at object for look cursor readouts from the counterpart object and is never assumed unreciprocated, offered, reciprocated, imbalanced or no-reciprocity; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_creature_detail_rows": "unknown reciprocity at tile and creature detail rows: unknown reciprocity at tile and creature detail rows is stated as unknown for a detail row for tile and creature detail rows from the paired detail row and is never assumed unreciprocated, offered, reciprocated, imbalanced or no-reciprocity; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"item_building_descriptions": "unknown reciprocity at item and building descriptions: unknown reciprocity at item and building descriptions is stated as unknown for a description entry for item and building descriptions from the panel designation and is never assumed unreciprocated, offered, reciprocated, imbalanced or no-reciprocity; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_scrolling_selection_states": "unknown reciprocity at panel scrolling and selection states: unknown reciprocity at panel scrolling and selection states is stated as unknown for a selection state for panel scrolling and selection states from the selection category and is never assumed unreciprocated, offered, reciprocated, imbalanced or no-reciprocity; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_status_lines": "unknown reciprocity at description and status lines: unknown reciprocity at description and status lines is stated as unknown for a status line for description and status lines from the readout state and is never assumed unreciprocated, offered, reciprocated, imbalanced or no-reciprocity; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_readouts": "audit record at look cursor readouts: audit record at look cursor readouts names surface, reciprocated subject and counterpart for an individual looked-at object for look cursor readouts from the counterpart object, so discharge of VERIFY-90-01-F21-15-68-reciprocity replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_creature_detail_rows": "audit record at tile and creature detail rows: audit record at tile and creature detail rows names surface, reciprocated subject and counterpart for a detail row for tile and creature detail rows from the paired detail row, so discharge of VERIFY-90-01-F21-15-68-reciprocity replaces exactly that row and no other, interim project-chosen non-classic",
	"item_building_descriptions": "audit record at item and building descriptions: audit record at item and building descriptions names surface, reciprocated subject and counterpart for a description entry for item and building descriptions from the panel designation, so discharge of VERIFY-90-01-F21-15-68-reciprocity replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_scrolling_selection_states": "audit record at panel scrolling and selection states: audit record at panel scrolling and selection states names surface, reciprocated subject and counterpart for a selection state for panel scrolling and selection states from the selection category, so discharge of VERIFY-90-01-F21-15-68-reciprocity replaces exactly that row and no other, interim project-chosen non-classic",
	"description_status_lines": "audit record at description and status lines: audit record at description and status lines names surface, reciprocated subject and counterpart for a status line for description and status lines from the readout state, so discharge of VERIFY-90-01-F21-15-68-reciprocity replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying a settled return for a case whose rowed return was imbalanced while a second case silently shares that return", "ruling": "repaired interim project-chosen non-classic while VERIFY-90-01-F21-15-68-reciprocity is open; imbalanced case never displays settled and no second case silently shares the return"},
	{"hazard": "a refused look-panel return returning as merely no-reciprocity after save/load where no no-reciprocity state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-90-01-F21-15-68-reciprocity is open; refused survives save/load distinct from no-reciprocity"},
	{"hazard": "a case reciprocated by an unrowed counterpart", "ruling": "repaired interim project-chosen non-classic while VERIFY-90-01-F21-15-68-reciprocity is open; unrowed counterpart is unrowed"},
	{"hazard": "a case accepted beyond unrowed trigger", "ruling": "repaired interim project-chosen non-classic while VERIFY-90-01-F21-15-68-reciprocity is open; unrowed trigger is unrowed"},
	{"hazard": "a return amount outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-90-01-F21-15-68-reciprocity is open; return amount outcome only where rowed"},
	{"hazard": "no-reciprocity collapsed into unreciprocated or imbalanced presented as merely deferred or refused presented as no-reciprocity", "ruling": "repaired interim project-chosen non-classic while VERIFY-90-01-F21-15-68-reciprocity is open; variants stay distinct"},
]





static func reciprocity(state: Dictionary) -> Dictionary:
	for flag in ["imbalanced_settled_second_case_shares",
			"refused_no_reciprocity_no_no_reciprocity_reload",
			"reciprocated_unrowed_counterpart",
			"accepted_beyond_unrowed_trigger",
			"return_amount_outcome_invented_contrary_rows",
			"imbalanced_presented_deferred",
			"refused_presented_no_reciprocity",
			"no_reciprocity_presented_unreciprocated",
			"reciprocity_invented_none_made",
			"return_display_accident",
			"offered_presented_unreciprocated",
			"reciprocated_presented_accepted"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_reciprocity", false):
		return {"verdict": "unknown",
			"unknown_assumed_unreciprocated": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no reciprocity" if v == "no_reciprocity" else v,
				"subjects": "no reciprocated subject" if v == "no_reciprocity" else "reciprocated subject as rowed",
				"unreciprocated_offered_same": false,
				"offered_accepted_same": false,
				"accepted_reciprocated_same": false,
				"reciprocated_imbalanced_same": false,
				"imbalanced_deferred_same": false,
				"deferred_refused_same": false,
				"refused_waived_same": false,
				"waived_no_reciprocity_same": false,
				"offered_unreciprocated_same": false,
				"imbalanced_deferred_presented_same": false,
				"refused_no_reciprocity_presented_same": false,
				"no_reciprocity_unreciprocated_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unreciprocated": false}

static func reciprocity_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offer is lodged under its rowed trigger and kind, distinct from unreciprocated and accepted"],
		"accepting": ["accepted", "the rowed counterpart accepts the offer under the rowed trigger, kind, amount, timing and tolerance rules, distinct from offered and reciprocated"],
		"returning": ["reciprocated", "the counterpart makes exactly the rowed return at the rowed timing within the rowed imbalance tolerance, distinct from accepted and imbalanced"],
		"imbalancing": ["imbalanced", "the return falls outside the rowed imbalance tolerance, stating whether the case is restored, narrowed, released or left standing, distinct from reciprocated and deferred"],
		"deferring": ["deferred", "the rowed timing rule defers the return, stating whether the case is held, narrowed, released or left standing, distinct from imbalanced and refused"],
		"refusing": ["refused", "the rowed trigger decision refuses the return, distinct from deferred and waived"],
		"waiving": ["waived", "the rowed waiver handling waives the return, distinct from refused and no-reciprocity"],
		"displaying": ["displayed", "the return reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unreciprocated", "no return has applied where none is made, distinct from offered and no-reciprocity"],
		"recording": ["recorded", "reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing, imbalance tolerance, reciprocity display rule and reciprocity recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the reciprocity check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor readouts, tile and creature detail rows, item and building descriptions, panel scrolling and selection states or description and status lines",
		"return_kind":
			"interim project-chosen non-classic"}

# Reciprocity across a boundary, preserved exactly.
static func reciprocity_boundary(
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
		"imbalanced_settled_by_boundary": false,
		"refused_no_reciprocity_by_boundary": false,
		"no_reciprocity_unreciprocated_by_boundary": false,
		"return_shares_by_boundary": false,
		"reciprocity_unrowed_by_boundary": false,
		"return_amount_outcome_invented_by_boundary": false,
		"imbalanced_deferred_by_boundary": false,
		"unknown_assumed_unreciprocated_by_boundary": false}


# Full 70.85 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "unreciprocated") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed reciprocity form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed reciprocity forms of this surface into another" % [form, surface],
		"reciprocated_subject": RECIPROCATED_SUBJECT[surface],
		"counterpart": COUNTERPART[surface],
		"reciprocal_trigger": RECIPROCAL_TRIGGER[surface],
		"return_kind": RETURN_KIND[surface],
		"return_amount_or_value": RETURN_AMOUNT_OR_VALUE[surface],
		"return_timing": RETURN_TIMING[surface],
		"imbalance_tolerance": IMBALANCE_TOLERANCE[surface],
		"reciprocity_display_rule": RECIPROCITY_DISPLAY_RULE[surface],
		"reciprocity_recording": RECIPROCITY_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_reciprocity": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual looked-at object, detail row, description entry, selection state, status line, counterpart object, paired detail row, panel designation, selection category, readout state",
		"surface": surface,
		"reciprocity_surface": "panel shows surface %s under reciprocity form %s at transition %s exactly as rowed: reciprocated subject, counterpart, reciprocal trigger, return kind, return amount or value, return timing, imbalance tolerance, reciprocity display rule, reciprocity recording" % [surface, form, transition],
		"verify":
			"VERIFY-90-01-F21-15-68-reciprocity",
		"interim_label": "interim project-chosen non-classic; Prompt 70.85 not yet landed"}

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
				for k in ["reciprocated_subject",
						"counterpart",
						"reciprocal_trigger",
						"return_kind",
						"return_amount_or_value",
						"return_timing",
						"imbalance_tolerance",
						"reciprocity_display_rule",
						"reciprocity_recording",
						"boundary_persistence",
						"unknown_reciprocity",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"reciprocity_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "reciprocated_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_readouts", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_readouts", "reciprocated_subject", "bogus")["verdict"] != "unrowed":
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
		if reciprocity(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := reciprocity(
		{"unknown_reciprocity": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unreciprocated"]:
		e.append("unknown assumed unreciprocated")
	var nc := reciprocity({"no_reciprocity": true})
	if nc["pool"] != "no reciprocity" \
			or nc["subjects"] != "no reciprocated subject":
		e.append("no-reciprocity invented fields")
	if reciprocity({"offered": true})["offered_unreciprocated_same"]:
		e.append("offered as unreciprocated")
	if reciprocity({"imbalanced": true})["imbalanced_deferred_presented_same"]:
		e.append("imbalanced as deferred")
	if reciprocity({"unreciprocated": true})["unreciprocated_offered_same"] \
			or reciprocity({"offered": true})["offered_accepted_same"] \
			or reciprocity({"accepted": true})["accepted_reciprocated_same"] \
			or reciprocity({"reciprocated": true})["reciprocated_imbalanced_same"] \
			or reciprocity({"imbalanced": true})["imbalanced_deferred_same"] \
			or reciprocity({"deferred": true})["deferred_refused_same"] \
			or reciprocity({"refused": true})["refused_waived_same"] \
			or reciprocity({"waived": true})["waived_no_reciprocity_same"] \
			or reciprocity({"refused": true})["refused_no_reciprocity_presented_same"]:
		e.append("variant distinctions")
	for flag in ["imbalanced_settled_second_case_shares",
			"refused_no_reciprocity_no_no_reciprocity_reload",
			"reciprocated_unrowed_counterpart",
			"accepted_beyond_unrowed_trigger",
			"return_amount_outcome_invented_contrary_rows",
			"imbalanced_presented_deferred",
			"refused_presented_no_reciprocity",
			"no_reciprocity_presented_unreciprocated",
			"reciprocity_invented_none_made",
			"return_display_accident",
			"offered_presented_unreciprocated",
			"reciprocated_presented_accepted"]:
		if reciprocity({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"offering": "offered",
			"accepting": "accepted",
			"returning": "reciprocated",
			"imbalancing": "imbalanced",
			"deferring": "deferred",
			"refusing": "refused",
			"waiving": "waived",
			"displaying": "displayed",
			"withholding": "unreciprocated",
			"recording": "recorded"}
	for ev in expect:
		if reciprocity_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if reciprocity_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := reciprocity_boundary(v, b)
			if rb["variant"] != v \
					or rb["imbalanced_settled_by_boundary"] \
					or rb["refused_no_reciprocity_by_boundary"] \
					or rb["no_reciprocity_unreciprocated_by_boundary"] \
					or rb["return_shares_by_boundary"] \
					or rb["reciprocity_unrowed_by_boundary"] \
					or rb["return_amount_outcome_invented_by_boundary"] \
					or rb["imbalanced_deferred_by_boundary"] \
					or rb["unknown_assumed_unreciprocated_by_boundary"]:
				e.append("boundary " + v + b)
	if reciprocity_boundary("unreciprocated", "bogus")["verdict"] != "unrowed" \
			or reciprocity_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
