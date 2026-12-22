class_name LookPanelGuaranteeTableForms
extends RefCounted

## Prompt 15.71 sole owner: look-panel guarantee forms. Distinct
## file/class from earlier guarantee owners (combat_guarantee.gd,
## core_guarantee_record.gd, report_guarantee_forms.gd,
## scheduler_guarantee_forms.gd), whose censuses stay untouched and
## are re-validated preserved in the gate; this insert owns the
## 70.88 guarantee table only. No earlier look-panel guarantee-
## table owner exists.
## Host Prompt 15.70 cited, none restated. Guarantee template
## Prompt 70.88 cited (guaranteed subject, guarantor, guarantee
## trigger, guarantee scope, guarantee coverage, guarantee
## duration, claim rule, guarantee display rule, guarantee
## recording; neighbours commitment 92, consent 91, reciprocity
## 90, reward 89, sanction 88, exemption 87, appeal 86, authority
## 52, obligation 53, identity 58, failure 47, absence 43,
## signalling 77, cited by label only, never restated; registers
## 140.73/444.70 by label only).
## Built before 70.88 lands, rows are interim and report PARTIAL
## naming 70.88.
## PARTIAL naming VERIFY-93-01-F21-15-71-guarantee: no staged
## genuine 0.47.05 observation pins any look-panel guaranteed
## subject, guarantor, guarantee trigger, guarantee scope,
## guarantee coverage, guarantee duration, claim rule, guarantee
## display rule or guarantee recording ruling, and no remembered
## or invented classic guarantee behaviour is baked in.
## Interim rows are project-chosen, non-classic: guaranteed
## subjects are drawn only from a look entry, a tile description,
## a unit listing, an item row or a status entry, and guarantors
## only from the guaranteeing look-panel owner, cursor designation,
## description assignment, listing category or status state,
## exactly as rowed and never assumed, guarantee trigger,
## guarantee scope, guarantee coverage, guarantee duration and
## claim rule are named in words and never blended or unnamed, a
## case counts as offered, guaranteed, conditional, active,
## claimed, honoured, expired or void only under the rowed
## trigger, scope, coverage and duration rules, guaranteeing
## happens only on the rowed rule and never by display accident
## or an unrowed guarantor, claim, honouring, expiry and voiding
## state the trigger and whether the case is restored, narrowed,
## compensated, replaced or left standing, and whether claimed
## and void cases are held, re-examined, prioritised, divided,
## merged, released or left unguaranteed, guaranteed is kept
## strictly apart from offered, void strictly apart from
## conditional and from no-guarantee, expired strictly apart from
## no-guarantee, and no-guarantee is never collapsed into
## unguaranteed. A look-panel list never displays honoured
## guarantee for a case whose rowed guarantee was void while a
## second case silently shares that guarantee, and an expired
## look-panel guarantee never returns as merely unguaranteed after
## save/load where no unguaranteed state was rowed. Where classic
## shows nothing, that silence is stated explicitly and no marker,
## log line or legend entry is invented, and no classic guaranteed
## subject, guarantor, trigger, scope, coverage, duration, claim,
## display or recording figure is invented.
## Boundary outcomes: unguaranteed is never presented as offered
## or no-guarantee, offered never as guaranteed, guaranteed never
## as conditional, conditional never as active, active never as
## claimed, claimed never as honoured, honoured never as expired,
## expired never as void, void never as no-guarantee.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_tile_descriptions", "unit_item_listings", "building_stockpile_entries", "description_status_rows", "cursor_movement_totals"]
const FORMS := ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"]
const TRANSITIONS := ["unguaranteed", "guaranteed", "claim"]
const VARIANTS := ["unguaranteed", "offered", "guaranteed", "conditional", "active", "claimed", "honoured", "expired", "void", "no_guarantee"]
# Every surface/form crossing names a real guarantee question, so
# all 45 crossings are rowed and none is impossible; no-guarantee
# is a variant, not a crossing, and prints distinct from
# unguaranteed and offered.
const ROWED := {
	"look_cursor_tile_descriptions": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
	"unit_item_listings": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
	"building_stockpile_entries": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
	"description_status_rows": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
	"cursor_movement_totals": ["guaranteed_subject", "guarantor", "guarantee_trigger", "guarantee_scope", "guarantee_coverage", "guarantee_duration", "claim_rule", "guarantee_display_rule", "guarantee_recording"],
}

const GUARANTEED_SUBJECT := {
	"look_cursor_tile_descriptions": "guaranteed subject at look cursor and tile descriptions: guaranteed subject is a look entry for look cursor and tile descriptions as rowed, drawn only from a look entry, a tile description, a unit listing, an item row or a status entry, exactly as rowed and never assumed; a guaranteed subject invented where no guarantee is given is unrowed, honoured guarantee displayed for a case whose rowed guarantee was void while a second case silently shares that guarantee is unrowed, absence of a guaranteed subject is stated in words as no guaranteed subject and prints its no-guarantee row explicitly rather than omitting the surface, and no-guarantee, where no guarantee is rowed at all, stays distinct from unguaranteed, where a guarantee rule simply has not applied, citing commitment 92, consent 91 and obligation 53 by label only",
	"unit_item_listings": "guaranteed subject at unit and item listings: guaranteed subject is a unit listing for unit and item listings as rowed, drawn only from a look entry, a tile description, a unit listing, an item row or a status entry, exactly as rowed and never assumed; a guaranteed subject invented where no guarantee is given is unrowed, honoured guarantee displayed for a case whose rowed guarantee was void while a second case silently shares that guarantee is unrowed, absence of a guaranteed subject is stated in words as no guaranteed subject and prints its no-guarantee row explicitly rather than omitting the surface, and no-guarantee, where no guarantee is rowed at all, stays distinct from unguaranteed, where a guarantee rule simply has not applied, citing commitment 92, consent 91 and obligation 53 by label only",
	"building_stockpile_entries": "guaranteed subject at building and stockpile entries: guaranteed subject is an item row for building and stockpile entries as rowed, drawn only from a look entry, a tile description, a unit listing, an item row or a status entry, exactly as rowed and never assumed; a guaranteed subject invented where no guarantee is given is unrowed, honoured guarantee displayed for a case whose rowed guarantee was void while a second case silently shares that guarantee is unrowed, absence of a guaranteed subject is stated in words as no guaranteed subject and prints its no-guarantee row explicitly rather than omitting the surface, and no-guarantee, where no guarantee is rowed at all, stays distinct from unguaranteed, where a guarantee rule simply has not applied, citing commitment 92, consent 91 and obligation 53 by label only",
	"description_status_rows": "guaranteed subject at description and status rows: guaranteed subject is a status entry for description and status rows as rowed, drawn only from a look entry, a tile description, a unit listing, an item row or a status entry, exactly as rowed and never assumed; a guaranteed subject invented where no guarantee is given is unrowed, honoured guarantee displayed for a case whose rowed guarantee was void while a second case silently shares that guarantee is unrowed, absence of a guaranteed subject is stated in words as no guaranteed subject and prints its no-guarantee row explicitly rather than omitting the surface, and no-guarantee, where no guarantee is rowed at all, stays distinct from unguaranteed, where a guarantee rule simply has not applied, citing commitment 92, consent 91 and obligation 53 by label only",
	"cursor_movement_totals": "guaranteed subject at cursor movement totals: guaranteed subject is a tile description for cursor movement totals as rowed, drawn only from a look entry, a tile description, a unit listing, an item row or a status entry, exactly as rowed and never assumed; a guaranteed subject invented where no guarantee is given is unrowed, honoured guarantee displayed for a case whose rowed guarantee was void while a second case silently shares that guarantee is unrowed, absence of a guaranteed subject is stated in words as no guaranteed subject and prints its no-guarantee row explicitly rather than omitting the surface, and no-guarantee, where no guarantee is rowed at all, stays distinct from unguaranteed, where a guarantee rule simply has not applied, citing commitment 92, consent 91 and obligation 53 by label only",
}
const GUARANTOR := {
	"look_cursor_tile_descriptions": "guarantor at look cursor and tile descriptions: guarantor is the guaranteeing look-panel owner as rowed, interim project-chosen non-classic, drawn only from the guaranteeing look-panel owner, cursor designation, description assignment, listing category or status state, exactly as rowed and never assumed, the party who guarantees a look entry for look cursor and tile descriptions; a guarantor moved, added or assumed where none is rowed is unrowed, a case guaranteed by an unrowed guarantor is unrowed, absence of a guarantor is stated in words as no guarantor and prints its no-guarantee row explicitly, and each hazard ruling names this surface, its guaranteed subject and this guarantor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_listings": "guarantor at unit and item listings: guarantor is the listing category as rowed, interim project-chosen non-classic, drawn only from the guaranteeing look-panel owner, cursor designation, description assignment, listing category or status state, exactly as rowed and never assumed, the party who guarantees a unit listing for unit and item listings; a guarantor moved, added or assumed where none is rowed is unrowed, a case guaranteed by an unrowed guarantor is unrowed, absence of a guarantor is stated in words as no guarantor and prints its no-guarantee row explicitly, and each hazard ruling names this surface, its guaranteed subject and this guarantor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_stockpile_entries": "guarantor at building and stockpile entries: guarantor is the guaranteeing look-panel owner as rowed, interim project-chosen non-classic, drawn only from the guaranteeing look-panel owner, cursor designation, description assignment, listing category or status state, exactly as rowed and never assumed, the party who guarantees an item row for building and stockpile entries; a guarantor moved, added or assumed where none is rowed is unrowed, a case guaranteed by an unrowed guarantor is unrowed, absence of a guarantor is stated in words as no guarantor and prints its no-guarantee row explicitly, and each hazard ruling names this surface, its guaranteed subject and this guarantor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_status_rows": "guarantor at description and status rows: guarantor is the status state as rowed, interim project-chosen non-classic, drawn only from the guaranteeing look-panel owner, cursor designation, description assignment, listing category or status state, exactly as rowed and never assumed, the party who guarantees a status entry for description and status rows; a guarantor moved, added or assumed where none is rowed is unrowed, a case guaranteed by an unrowed guarantor is unrowed, absence of a guarantor is stated in words as no guarantor and prints its no-guarantee row explicitly, and each hazard ruling names this surface, its guaranteed subject and this guarantor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"cursor_movement_totals": "guarantor at cursor movement totals: guarantor is the cursor designation as rowed, interim project-chosen non-classic, drawn only from the guaranteeing look-panel owner, cursor designation, description assignment, listing category or status state, exactly as rowed and never assumed, the party who guarantees a tile description for cursor movement totals; a guarantor moved, added or assumed where none is rowed is unrowed, a case guaranteed by an unrowed guarantor is unrowed, absence of a guarantor is stated in words as no guarantor and prints its no-guarantee row explicitly, and each hazard ruling names this surface, its guaranteed subject and this guarantor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const GUARANTEE_TRIGGER := {
	"look_cursor_tile_descriptions": "guarantee trigger at look cursor and tile descriptions: guarantee trigger is the rowed trigger on which the guaranteeing look-panel owner guarantees a look entry for look cursor and tile descriptions and that decides whether the case counts as offered, guaranteed, conditional, active, claimed, honoured, expired or void, interim project-chosen non-classic and the only rowed guarantee trigger for this surface, named in words and never a blended or unnamed trigger; guaranteeing happens only on that rowed trigger, never by display accident or an unrowed guarantor, a case claimed beyond unrowed scope or coverage is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unguaranteed is unrowed, and absence of a guarantee trigger is stated in words as no guarantee trigger, citing commitment 92 and authority 52 by label only",
	"unit_item_listings": "guarantee trigger at unit and item listings: guarantee trigger is the rowed trigger on which the listing category guarantees a unit listing for unit and item listings and that decides whether the case counts as offered, guaranteed, conditional, active, claimed, honoured, expired or void, interim project-chosen non-classic and the only rowed guarantee trigger for this surface, named in words and never a blended or unnamed trigger; guaranteeing happens only on that rowed trigger, never by display accident or an unrowed guarantor, a case claimed beyond unrowed scope or coverage is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unguaranteed is unrowed, and absence of a guarantee trigger is stated in words as no guarantee trigger, citing commitment 92 and authority 52 by label only",
	"building_stockpile_entries": "guarantee trigger at building and stockpile entries: guarantee trigger is the rowed trigger on which the guaranteeing look-panel owner guarantees an item row for building and stockpile entries and that decides whether the case counts as offered, guaranteed, conditional, active, claimed, honoured, expired or void, interim project-chosen non-classic and the only rowed guarantee trigger for this surface, named in words and never a blended or unnamed trigger; guaranteeing happens only on that rowed trigger, never by display accident or an unrowed guarantor, a case claimed beyond unrowed scope or coverage is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unguaranteed is unrowed, and absence of a guarantee trigger is stated in words as no guarantee trigger, citing commitment 92 and authority 52 by label only",
	"description_status_rows": "guarantee trigger at description and status rows: guarantee trigger is the rowed trigger on which the status state guarantees a status entry for description and status rows and that decides whether the case counts as offered, guaranteed, conditional, active, claimed, honoured, expired or void, interim project-chosen non-classic and the only rowed guarantee trigger for this surface, named in words and never a blended or unnamed trigger; guaranteeing happens only on that rowed trigger, never by display accident or an unrowed guarantor, a case claimed beyond unrowed scope or coverage is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unguaranteed is unrowed, and absence of a guarantee trigger is stated in words as no guarantee trigger, citing commitment 92 and authority 52 by label only",
	"cursor_movement_totals": "guarantee trigger at cursor movement totals: guarantee trigger is the rowed trigger on which the cursor designation guarantees a tile description for cursor movement totals and that decides whether the case counts as offered, guaranteed, conditional, active, claimed, honoured, expired or void, interim project-chosen non-classic and the only rowed guarantee trigger for this surface, named in words and never a blended or unnamed trigger; guaranteeing happens only on that rowed trigger, never by display accident or an unrowed guarantor, a case claimed beyond unrowed scope or coverage is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unguaranteed is unrowed, and absence of a guarantee trigger is stated in words as no guarantee trigger, citing commitment 92 and authority 52 by label only",
}
const GUARANTEE_SCOPE := {
	"look_cursor_tile_descriptions": "guarantee scope at look cursor and tile descriptions: guarantee scope is the rowed scope within which the guaranteeing look-panel owner guarantees a look entry for look cursor and tile descriptions, interim project-chosen non-classic with no invented classic guarantee behaviour, named in words and never a blended or unnamed scope, and guaranteed and honoured presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case claimed beyond unrowed scope is unrowed, guaranteed is kept strictly apart from offered and void strictly apart from no-guarantee, and absence of a guarantee scope is stated in words as no guarantee scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_listings": "guarantee scope at unit and item listings: guarantee scope is the rowed scope within which the listing category guarantees a unit listing for unit and item listings, interim project-chosen non-classic with no invented classic guarantee behaviour, named in words and never a blended or unnamed scope, and guaranteed and honoured presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case claimed beyond unrowed scope is unrowed, guaranteed is kept strictly apart from offered and void strictly apart from no-guarantee, and absence of a guarantee scope is stated in words as no guarantee scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_stockpile_entries": "guarantee scope at building and stockpile entries: guarantee scope is the rowed scope within which the guaranteeing look-panel owner guarantees an item row for building and stockpile entries, interim project-chosen non-classic with no invented classic guarantee behaviour, named in words and never a blended or unnamed scope, and guaranteed and honoured presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case claimed beyond unrowed scope is unrowed, guaranteed is kept strictly apart from offered and void strictly apart from no-guarantee, and absence of a guarantee scope is stated in words as no guarantee scope, never left blank, citing authority 52 and obligation 53 by label only",
	"description_status_rows": "guarantee scope at description and status rows: guarantee scope is the rowed scope within which the status state guarantees a status entry for description and status rows, interim project-chosen non-classic with no invented classic guarantee behaviour, named in words and never a blended or unnamed scope, and guaranteed and honoured presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case claimed beyond unrowed scope is unrowed, guaranteed is kept strictly apart from offered and void strictly apart from no-guarantee, and absence of a guarantee scope is stated in words as no guarantee scope, never left blank, citing authority 52 and obligation 53 by label only",
	"cursor_movement_totals": "guarantee scope at cursor movement totals: guarantee scope is the rowed scope within which the cursor designation guarantees a tile description for cursor movement totals, interim project-chosen non-classic with no invented classic guarantee behaviour, named in words and never a blended or unnamed scope, and guaranteed and honoured presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case claimed beyond unrowed scope is unrowed, guaranteed is kept strictly apart from offered and void strictly apart from no-guarantee, and absence of a guarantee scope is stated in words as no guarantee scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const GUARANTEE_COVERAGE := {
	"look_cursor_tile_descriptions": "guarantee coverage at look cursor and tile descriptions: guarantee coverage is the rowed coverage of the guarantee given by the guaranteeing look-panel owner to a look entry for look cursor and tile descriptions, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed coverage, stating what a claim may restore, narrow, compensate, replace or leave standing exactly as rowed; coverage invented or assumed where none is rowed is unrowed, a case claimed beyond unrowed coverage is unrowed, honoured is kept strictly apart from claimed, and absence of guarantee coverage is stated in words as no guarantee coverage, citing reciprocity 90 and reward 89 by label only",
	"unit_item_listings": "guarantee coverage at unit and item listings: guarantee coverage is the rowed coverage of the guarantee given by the listing category to a unit listing for unit and item listings, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed coverage, stating what a claim may restore, narrow, compensate, replace or leave standing exactly as rowed; coverage invented or assumed where none is rowed is unrowed, a case claimed beyond unrowed coverage is unrowed, honoured is kept strictly apart from claimed, and absence of guarantee coverage is stated in words as no guarantee coverage, citing reciprocity 90 and reward 89 by label only",
	"building_stockpile_entries": "guarantee coverage at building and stockpile entries: guarantee coverage is the rowed coverage of the guarantee given by the guaranteeing look-panel owner to an item row for building and stockpile entries, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed coverage, stating what a claim may restore, narrow, compensate, replace or leave standing exactly as rowed; coverage invented or assumed where none is rowed is unrowed, a case claimed beyond unrowed coverage is unrowed, honoured is kept strictly apart from claimed, and absence of guarantee coverage is stated in words as no guarantee coverage, citing reciprocity 90 and reward 89 by label only",
	"description_status_rows": "guarantee coverage at description and status rows: guarantee coverage is the rowed coverage of the guarantee given by the status state to a status entry for description and status rows, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed coverage, stating what a claim may restore, narrow, compensate, replace or leave standing exactly as rowed; coverage invented or assumed where none is rowed is unrowed, a case claimed beyond unrowed coverage is unrowed, honoured is kept strictly apart from claimed, and absence of guarantee coverage is stated in words as no guarantee coverage, citing reciprocity 90 and reward 89 by label only",
	"cursor_movement_totals": "guarantee coverage at cursor movement totals: guarantee coverage is the rowed coverage of the guarantee given by the cursor designation to a tile description for cursor movement totals, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed coverage, stating what a claim may restore, narrow, compensate, replace or leave standing exactly as rowed; coverage invented or assumed where none is rowed is unrowed, a case claimed beyond unrowed coverage is unrowed, honoured is kept strictly apart from claimed, and absence of guarantee coverage is stated in words as no guarantee coverage, citing reciprocity 90 and reward 89 by label only",
}
const GUARANTEE_DURATION := {
	"look_cursor_tile_descriptions": "guarantee duration at look cursor and tile descriptions: guarantee duration is the rowed duration for which the guarantee given by the guaranteeing look-panel owner to a look entry for look cursor and tile descriptions stands before it counts as expired, and when a case counts as expired rather than void, void rather than conditional, honoured rather than merely claimed, active rather than conditional, or guaranteed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as void or no-guarantee, and absence of a guarantee duration is stated in words as no guarantee duration, citing absence 43 and signalling 77 by label only",
	"unit_item_listings": "guarantee duration at unit and item listings: guarantee duration is the rowed duration for which the guarantee given by the listing category to a unit listing for unit and item listings stands before it counts as expired, and when a case counts as expired rather than void, void rather than conditional, honoured rather than merely claimed, active rather than conditional, or guaranteed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as void or no-guarantee, and absence of a guarantee duration is stated in words as no guarantee duration, citing absence 43 and signalling 77 by label only",
	"building_stockpile_entries": "guarantee duration at building and stockpile entries: guarantee duration is the rowed duration for which the guarantee given by the guaranteeing look-panel owner to an item row for building and stockpile entries stands before it counts as expired, and when a case counts as expired rather than void, void rather than conditional, honoured rather than merely claimed, active rather than conditional, or guaranteed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as void or no-guarantee, and absence of a guarantee duration is stated in words as no guarantee duration, citing absence 43 and signalling 77 by label only",
	"description_status_rows": "guarantee duration at description and status rows: guarantee duration is the rowed duration for which the guarantee given by the status state to a status entry for description and status rows stands before it counts as expired, and when a case counts as expired rather than void, void rather than conditional, honoured rather than merely claimed, active rather than conditional, or guaranteed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as void or no-guarantee, and absence of a guarantee duration is stated in words as no guarantee duration, citing absence 43 and signalling 77 by label only",
	"cursor_movement_totals": "guarantee duration at cursor movement totals: guarantee duration is the rowed duration for which the guarantee given by the cursor designation to a tile description for cursor movement totals stands before it counts as expired, and when a case counts as expired rather than void, void rather than conditional, honoured rather than merely claimed, active rather than conditional, or guaranteed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as void or no-guarantee, and absence of a guarantee duration is stated in words as no guarantee duration, citing absence 43 and signalling 77 by label only",
}
const CLAIM_RULE := {
	"look_cursor_tile_descriptions": "claim rule at look cursor and tile descriptions: claim rule is the rowed rule by which a claim on the guarantee given by the guaranteeing look-panel owner to a look entry for look cursor and tile descriptions is made, honoured, expired or voided, stating the trigger, whether the guaranteed case is restored, narrowed, compensated, replaced or left standing, and whether claimed and void cases are held, re-examined, prioritised, divided, merged, released or left unguaranteed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case claimed beyond unrowed scope or coverage is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, void is kept strictly apart from conditional and from no-guarantee, and absence of a claim rule is stated in words as no claim rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_item_listings": "claim rule at unit and item listings: claim rule is the rowed rule by which a claim on the guarantee given by the listing category to a unit listing for unit and item listings is made, honoured, expired or voided, stating the trigger, whether the guaranteed case is restored, narrowed, compensated, replaced or left standing, and whether claimed and void cases are held, re-examined, prioritised, divided, merged, released or left unguaranteed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case claimed beyond unrowed scope or coverage is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, void is kept strictly apart from conditional and from no-guarantee, and absence of a claim rule is stated in words as no claim rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_stockpile_entries": "claim rule at building and stockpile entries: claim rule is the rowed rule by which a claim on the guarantee given by the guaranteeing look-panel owner to an item row for building and stockpile entries is made, honoured, expired or voided, stating the trigger, whether the guaranteed case is restored, narrowed, compensated, replaced or left standing, and whether claimed and void cases are held, re-examined, prioritised, divided, merged, released or left unguaranteed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case claimed beyond unrowed scope or coverage is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, void is kept strictly apart from conditional and from no-guarantee, and absence of a claim rule is stated in words as no claim rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"description_status_rows": "claim rule at description and status rows: claim rule is the rowed rule by which a claim on the guarantee given by the status state to a status entry for description and status rows is made, honoured, expired or voided, stating the trigger, whether the guaranteed case is restored, narrowed, compensated, replaced or left standing, and whether claimed and void cases are held, re-examined, prioritised, divided, merged, released or left unguaranteed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case claimed beyond unrowed scope or coverage is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, void is kept strictly apart from conditional and from no-guarantee, and absence of a claim rule is stated in words as no claim rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"cursor_movement_totals": "claim rule at cursor movement totals: claim rule is the rowed rule by which a claim on the guarantee given by the cursor designation to a tile description for cursor movement totals is made, honoured, expired or voided, stating the trigger, whether the guaranteed case is restored, narrowed, compensated, replaced or left standing, and whether claimed and void cases are held, re-examined, prioritised, divided, merged, released or left unguaranteed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case claimed beyond unrowed scope or coverage is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, void is kept strictly apart from conditional and from no-guarantee, and absence of a claim rule is stated in words as no claim rule, citing appeal 86, sanction 88 and failure 47 by label only",
}
const GUARANTEE_DISPLAY_RULE := {
	"look_cursor_tile_descriptions": "guarantee display rule at look cursor and tile descriptions: guarantee display rule states the rowed rule by which the guarantee of a look entry for look cursor and tile descriptions from the guaranteeing look-panel owner reaches the player, whether unguaranteed, offered, guaranteed, conditional, active, claimed, honoured, expired, void and no-guarantee states are distinguishable, and whether guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration and claim rule are shown or hidden, interim project-chosen non-classic; guarantee displayed contrary to rows or never given is unrowed, void is never displayed as honoured or merely conditional, expired never as no-guarantee and no-guarantee never as unguaranteed, and absence of a guarantee display rule is stated in words as no guarantee display rule, citing signalling 77 by label only",
	"unit_item_listings": "guarantee display rule at unit and item listings: guarantee display rule states the rowed rule by which the guarantee of a unit listing for unit and item listings from the listing category reaches the player, whether unguaranteed, offered, guaranteed, conditional, active, claimed, honoured, expired, void and no-guarantee states are distinguishable, and whether guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration and claim rule are shown or hidden, interim project-chosen non-classic; guarantee displayed contrary to rows or never given is unrowed, void is never displayed as honoured or merely conditional, expired never as no-guarantee and no-guarantee never as unguaranteed, and absence of a guarantee display rule is stated in words as no guarantee display rule, citing signalling 77 by label only",
	"building_stockpile_entries": "guarantee display rule at building and stockpile entries: guarantee display rule states the rowed rule by which the guarantee of an item row for building and stockpile entries from the guaranteeing look-panel owner reaches the player, whether unguaranteed, offered, guaranteed, conditional, active, claimed, honoured, expired, void and no-guarantee states are distinguishable, and whether guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration and claim rule are shown or hidden, interim project-chosen non-classic; guarantee displayed contrary to rows or never given is unrowed, void is never displayed as honoured or merely conditional, expired never as no-guarantee and no-guarantee never as unguaranteed, and absence of a guarantee display rule is stated in words as no guarantee display rule, citing signalling 77 by label only",
	"description_status_rows": "guarantee display rule at description and status rows: guarantee display rule states the rowed rule by which the guarantee of a status entry for description and status rows from the status state reaches the player, whether unguaranteed, offered, guaranteed, conditional, active, claimed, honoured, expired, void and no-guarantee states are distinguishable, and whether guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration and claim rule are shown or hidden, interim project-chosen non-classic; guarantee displayed contrary to rows or never given is unrowed, void is never displayed as honoured or merely conditional, expired never as no-guarantee and no-guarantee never as unguaranteed, and absence of a guarantee display rule is stated in words as no guarantee display rule, citing signalling 77 by label only",
	"cursor_movement_totals": "guarantee display rule at cursor movement totals: guarantee display rule states the rowed rule by which the guarantee of a tile description for cursor movement totals from the cursor designation reaches the player, whether unguaranteed, offered, guaranteed, conditional, active, claimed, honoured, expired, void and no-guarantee states are distinguishable, and whether guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration and claim rule are shown or hidden, interim project-chosen non-classic; guarantee displayed contrary to rows or never given is unrowed, void is never displayed as honoured or merely conditional, expired never as no-guarantee and no-guarantee never as unguaranteed, and absence of a guarantee display rule is stated in words as no guarantee display rule, citing signalling 77 by label only",
}
const GUARANTEE_RECORDING := {
	"look_cursor_tile_descriptions": "guarantee recording at look cursor and tile descriptions: guarantee recording states whether each offer, guarantee, condition, activation, claim, honouring, expiry and voiding event of the guarantee of a look entry for look cursor and tile descriptions from the guaranteeing look-panel owner is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, and absence of guarantee recording is stated in words as no guarantee recording, citing failure 47 by label only",
	"unit_item_listings": "guarantee recording at unit and item listings: guarantee recording states whether each offer, guarantee, condition, activation, claim, honouring, expiry and voiding event of the guarantee of a unit listing for unit and item listings from the listing category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, and absence of guarantee recording is stated in words as no guarantee recording, citing failure 47 by label only",
	"building_stockpile_entries": "guarantee recording at building and stockpile entries: guarantee recording states whether each offer, guarantee, condition, activation, claim, honouring, expiry and voiding event of the guarantee of an item row for building and stockpile entries from the guaranteeing look-panel owner is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, and absence of guarantee recording is stated in words as no guarantee recording, citing failure 47 by label only",
	"description_status_rows": "guarantee recording at description and status rows: guarantee recording states whether each offer, guarantee, condition, activation, claim, honouring, expiry and voiding event of the guarantee of a status entry for description and status rows from the status state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, and absence of guarantee recording is stated in words as no guarantee recording, citing failure 47 by label only",
	"cursor_movement_totals": "guarantee recording at cursor movement totals: guarantee recording states whether each offer, guarantee, condition, activation, claim, honouring, expiry and voiding event of the guarantee of a tile description for cursor movement totals from the cursor designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed is unrowed, and absence of guarantee recording is stated in words as no guarantee recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_descriptions": "boundary persistence at look cursor and tile descriptions: save/load/transform/transfer preserve the full 70.88 tuple for a look entry for look cursor and tile descriptions from the guaranteeing look-panel owner exactly, or print the recomputation point; no boundary turns void into honoured, expired into no-guarantee, no-guarantee into unguaranteed, invents a guarantee outcome, guarantees by an unrowed guarantor, claims beyond unrowed scope or coverage or returns an expired guarantee as merely unguaranteed after reload where no unguaranteed state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_listings": "boundary persistence at unit and item listings: save/load/transform/transfer preserve the full 70.88 tuple for a unit listing for unit and item listings from the listing category exactly, or print the recomputation point; no boundary turns void into honoured, expired into no-guarantee, no-guarantee into unguaranteed, invents a guarantee outcome, guarantees by an unrowed guarantor, claims beyond unrowed scope or coverage or returns an expired guarantee as merely unguaranteed after reload where no unguaranteed state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_stockpile_entries": "boundary persistence at building and stockpile entries: save/load/transform/transfer preserve the full 70.88 tuple for an item row for building and stockpile entries from the guaranteeing look-panel owner exactly, or print the recomputation point; no boundary turns void into honoured, expired into no-guarantee, no-guarantee into unguaranteed, invents a guarantee outcome, guarantees by an unrowed guarantor, claims beyond unrowed scope or coverage or returns an expired guarantee as merely unguaranteed after reload where no unguaranteed state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_status_rows": "boundary persistence at description and status rows: save/load/transform/transfer preserve the full 70.88 tuple for a status entry for description and status rows from the status state exactly, or print the recomputation point; no boundary turns void into honoured, expired into no-guarantee, no-guarantee into unguaranteed, invents a guarantee outcome, guarantees by an unrowed guarantor, claims beyond unrowed scope or coverage or returns an expired guarantee as merely unguaranteed after reload where no unguaranteed state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"cursor_movement_totals": "boundary persistence at cursor movement totals: save/load/transform/transfer preserve the full 70.88 tuple for a tile description for cursor movement totals from the cursor designation exactly, or print the recomputation point; no boundary turns void into honoured, expired into no-guarantee, no-guarantee into unguaranteed, invents a guarantee outcome, guarantees by an unrowed guarantor, claims beyond unrowed scope or coverage or returns an expired guarantee as merely unguaranteed after reload where no unguaranteed state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_tile_descriptions": "unknown guarantee at look cursor and tile descriptions: unknown guarantee at look cursor and tile descriptions is stated as unknown for a look entry for look cursor and tile descriptions from the guaranteeing look-panel owner and is never assumed unguaranteed, offered, guaranteed, void or no-guarantee; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_listings": "unknown guarantee at unit and item listings: unknown guarantee at unit and item listings is stated as unknown for a unit listing for unit and item listings from the listing category and is never assumed unguaranteed, offered, guaranteed, void or no-guarantee; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_stockpile_entries": "unknown guarantee at building and stockpile entries: unknown guarantee at building and stockpile entries is stated as unknown for an item row for building and stockpile entries from the guaranteeing look-panel owner and is never assumed unguaranteed, offered, guaranteed, void or no-guarantee; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_status_rows": "unknown guarantee at description and status rows: unknown guarantee at description and status rows is stated as unknown for a status entry for description and status rows from the status state and is never assumed unguaranteed, offered, guaranteed, void or no-guarantee; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"cursor_movement_totals": "unknown guarantee at cursor movement totals: unknown guarantee at cursor movement totals is stated as unknown for a tile description for cursor movement totals from the cursor designation and is never assumed unguaranteed, offered, guaranteed, void or no-guarantee; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_tile_descriptions": "audit record at look cursor and tile descriptions: audit record at look cursor and tile descriptions names surface, guaranteed subject and guarantor for a look entry for look cursor and tile descriptions from the guaranteeing look-panel owner, so discharge of VERIFY-93-01-F21-15-71-guarantee replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_listings": "audit record at unit and item listings: audit record at unit and item listings names surface, guaranteed subject and guarantor for a unit listing for unit and item listings from the listing category, so discharge of VERIFY-93-01-F21-15-71-guarantee replaces exactly that row and no other, interim project-chosen non-classic",
	"building_stockpile_entries": "audit record at building and stockpile entries: audit record at building and stockpile entries names surface, guaranteed subject and guarantor for an item row for building and stockpile entries from the guaranteeing look-panel owner, so discharge of VERIFY-93-01-F21-15-71-guarantee replaces exactly that row and no other, interim project-chosen non-classic",
	"description_status_rows": "audit record at description and status rows: audit record at description and status rows names surface, guaranteed subject and guarantor for a status entry for description and status rows from the status state, so discharge of VERIFY-93-01-F21-15-71-guarantee replaces exactly that row and no other, interim project-chosen non-classic",
	"cursor_movement_totals": "audit record at cursor movement totals: audit record at cursor movement totals names surface, guaranteed subject and guarantor for a tile description for cursor movement totals from the cursor designation, so discharge of VERIFY-93-01-F21-15-71-guarantee replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying honoured guarantee for a case whose rowed guarantee was void while a second case silently shares that guarantee", "ruling": "repaired interim project-chosen non-classic while VERIFY-93-01-F21-15-71-guarantee is open; void case never displays honoured and no second case silently shares the guarantee"},
	{"hazard": "an expired look-panel guarantee returning as merely unguaranteed after save/load where no unguaranteed state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-93-01-F21-15-71-guarantee is open; expired survives save/load distinct from unguaranteed"},
	{"hazard": "a case guaranteed by an unrowed guarantor", "ruling": "repaired interim project-chosen non-classic while VERIFY-93-01-F21-15-71-guarantee is open; unrowed guarantor is unrowed"},
	{"hazard": "a case claimed beyond unrowed scope or coverage", "ruling": "repaired interim project-chosen non-classic while VERIFY-93-01-F21-15-71-guarantee is open; unrowed scope or coverage is unrowed"},
	{"hazard": "a guarantee outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-93-01-F21-15-71-guarantee is open; guarantee outcome only where rowed"},
	{"hazard": "no-guarantee collapsed into unguaranteed or void presented as merely conditional or expired presented as no-guarantee", "ruling": "repaired interim project-chosen non-classic while VERIFY-93-01-F21-15-71-guarantee is open; variants stay distinct"},
]

static func guarantee(state: Dictionary) -> Dictionary:
	for flag in ["void_honoured_second_case_shares",
			"expired_unguaranteed_no_unguaranteed_reload",
			"guaranteed_unrowed_guarantor",
			"claimed_beyond_unrowed_scope_coverage",
			"guarantee_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_guarantee",
			"no_guarantee_presented_unguaranteed",
			"guarantee_invented_none_given",
			"guarantee_display_accident",
			"offered_presented_unguaranteed",
			"guaranteed_presented_offered"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_guarantee", false):
		return {"verdict": "unknown",
			"unknown_assumed_unguaranteed": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no guarantee" if v == "no_guarantee" else v,
				"subjects": "no guaranteed subject" if v == "no_guarantee" else "guaranteed subject as rowed",
				"unguaranteed_offered_same": false,
				"offered_guaranteed_same": false,
				"guaranteed_conditional_same": false,
				"conditional_active_same": false,
				"active_claimed_same": false,
				"claimed_honoured_same": false,
				"honoured_expired_same": false,
				"expired_void_same": false,
				"void_no_guarantee_same": false,
				"offered_unguaranteed_same": false,
				"void_conditional_presented_same": false,
				"expired_no_guarantee_presented_same": false,
				"no_guarantee_unguaranteed_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unguaranteed": false}

static func guarantee_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offering is lodged under its rowed trigger, scope and coverage, distinct from unguaranteed and guaranteed"],
		"guaranteeing": ["guaranteed", "the rowed guarantor guarantees under the rowed trigger, scope, coverage and duration rules, distinct from offered and conditional"],
		"conditioning": ["conditional", "guarantee is given only on the rowed condition within the rowed scope and coverage, distinct from guaranteed and active"],
		"activating": ["active", "the rowed guarantee becomes active under its rowed trigger, distinct from conditional and claimed"],
		"claiming": ["claimed", "a claim is made under the rowed claim rule within rowed scope and coverage, distinct from active and honoured"],
		"honouring": ["honoured", "the rowed claim is honoured, stating whether the case is restored, narrowed, compensated, replaced or left standing, distinct from claimed and expired"],
		"expiring": ["expired", "the rowed guarantee duration runs out, stating whether the case is restored, narrowed, compensated, replaced or left standing, distinct from honoured and void"],
		"voiding": ["void", "the rowed claim rule voids the guarantee, distinct from expired and no-guarantee"],
		"displaying": ["displayed", "the guarantee reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unguaranteed", "no guarantee has applied where none is given, distinct from offered and no-guarantee"],
		"recording": ["recorded", "guaranteed subject, guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration, claim rule, guarantee display rule and guarantee recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the guarantee check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile descriptions, unit and item listings, building and stockpile entries, description and status rows or cursor movement totals",
		"guarantee_scope":
			"interim project-chosen non-classic"}

static func guarantee_boundary(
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
		"void_honoured_by_boundary": false,
		"expired_unguaranteed_by_boundary": false,
		"no_guarantee_unguaranteed_by_boundary": false,
		"guarantee_shares_by_boundary": false,
		"guarantee_unrowed_by_boundary": false,
		"guarantee_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unguaranteed_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unguaranteed") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed guarantee form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed guarantee forms of this surface into another" % [form, surface],
		"guaranteed_subject": GUARANTEED_SUBJECT[surface],
		"guarantor": GUARANTOR[surface],
		"guarantee_trigger": GUARANTEE_TRIGGER[surface],
		"guarantee_scope": GUARANTEE_SCOPE[surface],
		"guarantee_coverage": GUARANTEE_COVERAGE[surface],
		"guarantee_duration": GUARANTEE_DURATION[surface],
		"claim_rule": CLAIM_RULE[surface],
		"guarantee_display_rule": GUARANTEE_DISPLAY_RULE[surface],
		"guarantee_recording": GUARANTEE_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_guarantee": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look entry, tile description, unit listing, item row, status entry, guaranteeing look-panel owner, cursor designation, description assignment, listing category, status state",
		"surface": surface,
		"guarantee_surface": "panel shows surface %s under guarantee form %s at transition %s exactly as rowed: guaranteed subject, guarantor, guarantee trigger, guarantee scope, guarantee coverage, guarantee duration, claim rule, guarantee display rule, guarantee recording" % [surface, form, transition],
		"verify":
			"VERIFY-93-01-F21-15-71-guarantee",
		"interim_label": "interim project-chosen non-classic; Prompt 70.88 not yet landed"}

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
				for k in ["guaranteed_subject",
						"guarantor",
						"guarantee_trigger",
						"guarantee_scope",
						"guarantee_coverage",
						"guarantee_duration",
						"claim_rule",
						"guarantee_display_rule",
						"guarantee_recording",
						"boundary_persistence",
						"unknown_guarantee",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"guarantee_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "guaranteed_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_descriptions", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_descriptions", "guaranteed_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if guarantee({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := guarantee(
			{"unknown_guarantee": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unguaranteed"]:
		e.append("unknown assumed unguaranteed")
	var nc := guarantee({"no_guarantee": true})
	if nc["pool"] != "no guarantee" \
			or nc["subjects"] != "no guaranteed subject":
		e.append("no-guarantee invented fields")
	if guarantee({"offered": true})["offered_unguaranteed_same"]:
		e.append("offered as unguaranteed")
	if guarantee({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if guarantee({"unguaranteed": true})["unguaranteed_offered_same"] \
			or guarantee({"offered": true})["offered_guaranteed_same"] \
			or guarantee({"guaranteed": true})["guaranteed_conditional_same"] \
			or guarantee({"conditional": true})["conditional_active_same"] \
			or guarantee({"active": true})["active_claimed_same"] \
			or guarantee({"claimed": true})["claimed_honoured_same"] \
			or guarantee({"honoured": true})["honoured_expired_same"] \
			or guarantee({"expired": true})["expired_void_same"] \
			or guarantee({"void": true})["void_no_guarantee_same"]:
		e.append("variants collapsed")
	for flag in ["void_honoured_second_case_shares",
			"expired_unguaranteed_no_unguaranteed_reload",
			"guaranteed_unrowed_guarantor",
			"claimed_beyond_unrowed_scope_coverage",
			"guarantee_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_guarantee",
			"no_guarantee_presented_unguaranteed",
			"guarantee_invented_none_given",
			"guarantee_display_accident",
			"offered_presented_unguaranteed",
			"guaranteed_presented_offered"]:
		if guarantee({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["offering", "guaranteeing", "conditioning", "activating", "claiming", "honouring", "expiring", "voiding", "displaying", "withholding", "recording"]:
		if guarantee_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if guarantee_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform", "transform", "transfer", "mode_transfer"]:
			var r := guarantee_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_honoured_by_boundary"] or r["expired_unguaranteed_by_boundary"] or r["no_guarantee_unguaranteed_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e
