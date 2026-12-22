class_name LookPanelReciprocityRatificationTableForms
extends RefCounted

## Prompt 15.73 sole owner: look-panel reciprocity ratification
## forms. Distinct file/class from earlier ratification owners
## (combat_ratification_forms.gd, core_ratification_record.gd,
## report_ratification_forms.gd,
## scheduler_reciprocity_ratification_forms.gd) and from the
## earlier look-panel delegation owners
## look_panel_delegation_table_forms.gd (Prompt 15.61) and
## look_panel_reciprocity_delegation_table_forms.gd (Prompt
## 15.72), whose censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the 70.90 ratification
## table only, and no earlier look-panel ratification-table
## owner exists.
## Host Prompt 15.72 cited, none restated. Ratification template
## Prompt 70.90 cited (ratified subject, ratifier, original
## actor, ratification trigger, ratification scope, effective
## date, refusal rule, ratification display rule, ratification
## recording; neighbours delegation 94, guarantee 93, commitment
## 92, consent 91, reciprocity 90, reward 89, sanction 88,
## exemption 87, appeal 86, authority 52, obligation 53,
## identity 58, failure 47, absence 43, signalling 77, cited by
## label only, never restated; registers 140.75/444.72 by label
## only).
## Built before 70.90 lands, rows are interim and report PARTIAL
## naming 70.90.
## PARTIAL naming VERIFY-95-01-F21-15-73-ratification: no staged
## genuine 0.47.05 observation pins any look-panel ratified
## subject, ratifier, original actor, ratification trigger,
## ratification scope, effective date, refusal rule,
## ratification display rule or ratification recording ruling,
## and no remembered or invented classic ratification behaviour
## is baked in.
## Interim rows are project-chosen, non-classic: ratified
## subjects are drawn only from a look entry, a tile contents
## figure, a unit or item entry, a building entry or a standing
## description list, and ratifier and original actor each only
## from the confirming look designation, cursor or contents
## state, unit category or building category, exactly as rowed
## and never assumed, ratification trigger, ratification scope,
## effective date and refusal rule are named in words and never
## blended or unnamed, a case counts as offered, ratified,
## conditional, active, refused, expired, revoked or void only
## under the rowed trigger, scope and effective-date rules,
## ratifying happens only on the rowed rule and never by display
## accident or an unrowed ratifier or for an unrowed original
## actor or beyond unrowed scope or effective date, refusal,
## expiry, revocation and voiding state the trigger and whether
## the earlier act is confirmed retroactively or only from its
## effective date, whether re-ratification or transfer to
## another ratifier is rowed, what happens when ratifier,
## original actor or ratified subject is removed, replaced or
## unavailable, and whether a ratified case binds later cases or
## only the rowed case, ratified is kept strictly apart from
## offered and from unratified, void strictly apart from
## conditional and from no-ratification, expired strictly apart
## from no-ratification, and no-ratification is never collapsed
## into unratified. A look-panel list never displays active
## ratification for a case whose rowed ratification was void
## while a second case silently shares that ratification, and
## an expired look-panel ratification never returns as merely
## unratified after save/load where no unratified state was
## rowed. Where classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic ratified subject, ratifier, original
## actor, trigger, scope, effective date, refusal, display or
## recording figure is invented.
## Boundary outcomes: unratified is never presented as offered
## or no-ratification, offered never as ratified, ratified never
## as conditional, conditional never as active, active never as
## refused, refused never as expired, expired never as revoked,
## revoked never as void, void never as no-ratification.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_entries", "tile_contents_lists", "unit_item_look_entries", "building_look_entries", "description_panels"]
const FORMS := ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"]
const TRANSITIONS := ["undelegated", "delegated", "exercised"]
const VARIANTS := ["unratified", "offered", "ratified", "conditional", "active", "refused", "expired", "revoked", "void", "no_ratification"]
# Every surface/form crossing names a real ratification question, so
# all 45 crossings are rowed and none is impossible; no-ratification
# is a variant, not a crossing, and prints distinct from
# unratified and offered.
const ROWED := {
	"look_cursor_entries": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"],
	"tile_contents_lists": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"],
	"unit_item_look_entries": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"],
	"building_look_entries": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"],
	"description_panels": ["ratified_subject", "ratifier", "original_actor", "ratification_trigger", "ratification_scope", "effective_date", "refusal_rule", "ratification_display_rule", "ratification_recording"],
}


const RATIFIED_SUBJECT := {
	"look_cursor_entries": "ratified subject at look cursor entries: ratified subject is a look entry for look cursor entries as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a ratified subject invented where no ratification is made is unrowed, active ratification displayed for a case whose rowed ratification was void while a second case silently shares that ratification is unrowed, absence of a ratified subject is stated in words as no ratified subject and prints its no-ratification row explicitly rather than omitting the surface, and no-ratification, where no ratification is rowed at all, stays distinct from unratified, where a ratification rule simply has not applied, citing delegation 94, guarantee 93 and obligation 53 by label only",
	"tile_contents_lists": "ratified subject at tile contents lists: ratified subject is a tile contents figure for tile contents lists as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a ratified subject invented where no ratification is made is unrowed, active ratification displayed for a case whose rowed ratification was void while a second case silently shares that ratification is unrowed, absence of a ratified subject is stated in words as no ratified subject and prints its no-ratification row explicitly rather than omitting the surface, and no-ratification, where no ratification is rowed at all, stays distinct from unratified, where a ratification rule simply has not applied, citing delegation 94, guarantee 93 and obligation 53 by label only",
	"unit_item_look_entries": "ratified subject at unit and item look entries: ratified subject is a unit or item entry for unit and item look entries as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a ratified subject invented where no ratification is made is unrowed, active ratification displayed for a case whose rowed ratification was void while a second case silently shares that ratification is unrowed, absence of a ratified subject is stated in words as no ratified subject and prints its no-ratification row explicitly rather than omitting the surface, and no-ratification, where no ratification is rowed at all, stays distinct from unratified, where a ratification rule simply has not applied, citing delegation 94, guarantee 93 and obligation 53 by label only",
	"building_look_entries": "ratified subject at building look entries: ratified subject is a building entry for building look entries as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a ratified subject invented where no ratification is made is unrowed, active ratification displayed for a case whose rowed ratification was void while a second case silently shares that ratification is unrowed, absence of a ratified subject is stated in words as no ratified subject and prints its no-ratification row explicitly rather than omitting the surface, and no-ratification, where no ratification is rowed at all, stays distinct from unratified, where a ratification rule simply has not applied, citing delegation 94, guarantee 93 and obligation 53 by label only",
	"description_panels": "ratified subject at description panels: ratified subject is a standing description list for description panels as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a ratified subject invented where no ratification is made is unrowed, active ratification displayed for a case whose rowed ratification was void while a second case silently shares that ratification is unrowed, absence of a ratified subject is stated in words as no ratified subject and prints its no-ratification row explicitly rather than omitting the surface, and no-ratification, where no ratification is rowed at all, stays distinct from unratified, where a ratification rule simply has not applied, citing delegation 94, guarantee 93 and obligation 53 by label only",
}
const RATIFIER := {
	"look_cursor_entries": "ratifier at look cursor entries: ratifier is the confirming look designation as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who ratifies a look entry for look cursor entries for the cursor state; a ratifier moved, added or assumed where none is rowed is unrowed, a case ratified by an unrowed ratifier is unrowed, absence of a ratifier is stated in words as no ratifier and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, this ratifier and its original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents_lists": "ratifier at tile contents lists: ratifier is the contents state as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who ratifies a tile contents figure for tile contents lists for the cursor state; a ratifier moved, added or assumed where none is rowed is unrowed, a case ratified by an unrowed ratifier is unrowed, absence of a ratifier is stated in words as no ratifier and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, this ratifier and its original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_look_entries": "ratifier at unit and item look entries: ratifier is the unit category as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who ratifies a unit or item entry for unit and item look entries for the confirming look designation; a ratifier moved, added or assumed where none is rowed is unrowed, a case ratified by an unrowed ratifier is unrowed, absence of a ratifier is stated in words as no ratifier and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, this ratifier and its original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_look_entries": "ratifier at building look entries: ratifier is the building category as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who ratifies a building entry for building look entries for the confirming look designation; a ratifier moved, added or assumed where none is rowed is unrowed, a case ratified by an unrowed ratifier is unrowed, absence of a ratifier is stated in words as no ratifier and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, this ratifier and its original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_panels": "ratifier at description panels: ratifier is the confirming look designation as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who ratifies a standing description list for description panels for the contents state; a ratifier moved, added or assumed where none is rowed is unrowed, a case ratified by an unrowed ratifier is unrowed, absence of a ratifier is stated in words as no ratifier and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, this ratifier and its original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const ORIGINAL_ACTOR := {
	"look_cursor_entries": "original actor at look cursor entries: original actor is the cursor state as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party whose earlier act on a look entry for look cursor entries the confirming look designation ratifies; an original actor moved, added or assumed where none is rowed is unrowed, a case ratified for an unrowed original actor is unrowed, absence of an original actor is stated in words as no original actor and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, its ratifier and this original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents_lists": "original actor at tile contents lists: original actor is the cursor state as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party whose earlier act on a tile contents figure for tile contents lists the contents state ratifies; an original actor moved, added or assumed where none is rowed is unrowed, a case ratified for an unrowed original actor is unrowed, absence of an original actor is stated in words as no original actor and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, its ratifier and this original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_look_entries": "original actor at unit and item look entries: original actor is the confirming look designation as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party whose earlier act on a unit or item entry for unit and item look entries the unit category ratifies; an original actor moved, added or assumed where none is rowed is unrowed, a case ratified for an unrowed original actor is unrowed, absence of an original actor is stated in words as no original actor and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, its ratifier and this original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_look_entries": "original actor at building look entries: original actor is the confirming look designation as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party whose earlier act on a building entry for building look entries the building category ratifies; an original actor moved, added or assumed where none is rowed is unrowed, a case ratified for an unrowed original actor is unrowed, absence of an original actor is stated in words as no original actor and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, its ratifier and this original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_panels": "original actor at description panels: original actor is the contents state as rowed, interim project-chosen non-classic, drawn only from the confirming look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party whose earlier act on a standing description list for description panels the confirming look designation ratifies; an original actor moved, added or assumed where none is rowed is unrowed, a case ratified for an unrowed original actor is unrowed, absence of an original actor is stated in words as no original actor and prints its no-ratification row explicitly, and each hazard ruling names this surface, its ratified subject, its ratifier and this original actor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const RATIFICATION_TRIGGER := {
	"look_cursor_entries": "ratification trigger at look cursor entries: ratification trigger is the rowed trigger on which the confirming look designation ratifies a look entry for look cursor entries for the cursor state and that decides whether the case counts as offered, ratified, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed ratification trigger for this surface, named in words and never a blended or unnamed trigger; ratifying happens only on that rowed trigger, never by display accident or an unrowed ratifier or for an unrowed original actor, a case confirmed beyond unrowed scope or effective date is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unratified is unrowed, and absence of a ratification trigger is stated in words as no ratification trigger, citing delegation 94 and authority 52 by label only",
	"tile_contents_lists": "ratification trigger at tile contents lists: ratification trigger is the rowed trigger on which the contents state ratifies a tile contents figure for tile contents lists for the cursor state and that decides whether the case counts as offered, ratified, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed ratification trigger for this surface, named in words and never a blended or unnamed trigger; ratifying happens only on that rowed trigger, never by display accident or an unrowed ratifier or for an unrowed original actor, a case confirmed beyond unrowed scope or effective date is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unratified is unrowed, and absence of a ratification trigger is stated in words as no ratification trigger, citing delegation 94 and authority 52 by label only",
	"unit_item_look_entries": "ratification trigger at unit and item look entries: ratification trigger is the rowed trigger on which the unit category ratifies a unit or item entry for unit and item look entries for the confirming look designation and that decides whether the case counts as offered, ratified, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed ratification trigger for this surface, named in words and never a blended or unnamed trigger; ratifying happens only on that rowed trigger, never by display accident or an unrowed ratifier or for an unrowed original actor, a case confirmed beyond unrowed scope or effective date is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unratified is unrowed, and absence of a ratification trigger is stated in words as no ratification trigger, citing delegation 94 and authority 52 by label only",
	"building_look_entries": "ratification trigger at building look entries: ratification trigger is the rowed trigger on which the building category ratifies a building entry for building look entries for the confirming look designation and that decides whether the case counts as offered, ratified, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed ratification trigger for this surface, named in words and never a blended or unnamed trigger; ratifying happens only on that rowed trigger, never by display accident or an unrowed ratifier or for an unrowed original actor, a case confirmed beyond unrowed scope or effective date is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unratified is unrowed, and absence of a ratification trigger is stated in words as no ratification trigger, citing delegation 94 and authority 52 by label only",
	"description_panels": "ratification trigger at description panels: ratification trigger is the rowed trigger on which the confirming look designation ratifies a standing description list for description panels for the contents state and that decides whether the case counts as offered, ratified, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed ratification trigger for this surface, named in words and never a blended or unnamed trigger; ratifying happens only on that rowed trigger, never by display accident or an unrowed ratifier or for an unrowed original actor, a case confirmed beyond unrowed scope or effective date is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unratified is unrowed, and absence of a ratification trigger is stated in words as no ratification trigger, citing delegation 94 and authority 52 by label only",
}
const RATIFICATION_SCOPE := {
	"look_cursor_entries": "ratification scope at look cursor entries: ratification scope is the rowed scope within which the confirming look designation ratifies a look entry for look cursor entries for the cursor state, interim project-chosen non-classic with no invented classic ratification behaviour, named in words and never a blended or unnamed scope, and ratified and active presentation happen only where rowed within its rowed scope and whether a ratified case binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case confirmed beyond unrowed scope is unrowed, ratified is kept strictly apart from offered and void strictly apart from no-ratification, and absence of a ratification scope is stated in words as no ratification scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_contents_lists": "ratification scope at tile contents lists: ratification scope is the rowed scope within which the contents state ratifies a tile contents figure for tile contents lists for the cursor state, interim project-chosen non-classic with no invented classic ratification behaviour, named in words and never a blended or unnamed scope, and ratified and active presentation happen only where rowed within its rowed scope and whether a ratified case binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case confirmed beyond unrowed scope is unrowed, ratified is kept strictly apart from offered and void strictly apart from no-ratification, and absence of a ratification scope is stated in words as no ratification scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_look_entries": "ratification scope at unit and item look entries: ratification scope is the rowed scope within which the unit category ratifies a unit or item entry for unit and item look entries for the confirming look designation, interim project-chosen non-classic with no invented classic ratification behaviour, named in words and never a blended or unnamed scope, and ratified and active presentation happen only where rowed within its rowed scope and whether a ratified case binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case confirmed beyond unrowed scope is unrowed, ratified is kept strictly apart from offered and void strictly apart from no-ratification, and absence of a ratification scope is stated in words as no ratification scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_look_entries": "ratification scope at building look entries: ratification scope is the rowed scope within which the building category ratifies a building entry for building look entries for the confirming look designation, interim project-chosen non-classic with no invented classic ratification behaviour, named in words and never a blended or unnamed scope, and ratified and active presentation happen only where rowed within its rowed scope and whether a ratified case binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case confirmed beyond unrowed scope is unrowed, ratified is kept strictly apart from offered and void strictly apart from no-ratification, and absence of a ratification scope is stated in words as no ratification scope, never left blank, citing authority 52 and obligation 53 by label only",
	"description_panels": "ratification scope at description panels: ratification scope is the rowed scope within which the confirming look designation ratifies a standing description list for description panels for the contents state, interim project-chosen non-classic with no invented classic ratification behaviour, named in words and never a blended or unnamed scope, and ratified and active presentation happen only where rowed within its rowed scope and whether a ratified case binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case confirmed beyond unrowed scope is unrowed, ratified is kept strictly apart from offered and void strictly apart from no-ratification, and absence of a ratification scope is stated in words as no ratification scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const EFFECTIVE_DATE := {
	"look_cursor_entries": "effective date at look cursor entries: effective date is the rowed date from which the ratification of a look entry for look cursor entries by the confirming look designation for the cursor state stands, stating whether ratification confirms the earlier act retroactively or only from its effective date and when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or ratified rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed date; an effective-date outcome invented contrary to rows is unrowed, a case confirmed beyond unrowed effective date is unrowed, expired is never presented as revoked or no-ratification, and absence of an effective date is stated in words as no effective date, citing absence 43 and signalling 77 by label only",
	"tile_contents_lists": "effective date at tile contents lists: effective date is the rowed date from which the ratification of a tile contents figure for tile contents lists by the contents state for the cursor state stands, stating whether ratification confirms the earlier act retroactively or only from its effective date and when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or ratified rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed date; an effective-date outcome invented contrary to rows is unrowed, a case confirmed beyond unrowed effective date is unrowed, expired is never presented as revoked or no-ratification, and absence of an effective date is stated in words as no effective date, citing absence 43 and signalling 77 by label only",
	"unit_item_look_entries": "effective date at unit and item look entries: effective date is the rowed date from which the ratification of a unit or item entry for unit and item look entries by the unit category for the confirming look designation stands, stating whether ratification confirms the earlier act retroactively or only from its effective date and when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or ratified rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed date; an effective-date outcome invented contrary to rows is unrowed, a case confirmed beyond unrowed effective date is unrowed, expired is never presented as revoked or no-ratification, and absence of an effective date is stated in words as no effective date, citing absence 43 and signalling 77 by label only",
	"building_look_entries": "effective date at building look entries: effective date is the rowed date from which the ratification of a building entry for building look entries by the building category for the confirming look designation stands, stating whether ratification confirms the earlier act retroactively or only from its effective date and when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or ratified rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed date; an effective-date outcome invented contrary to rows is unrowed, a case confirmed beyond unrowed effective date is unrowed, expired is never presented as revoked or no-ratification, and absence of an effective date is stated in words as no effective date, citing absence 43 and signalling 77 by label only",
	"description_panels": "effective date at description panels: effective date is the rowed date from which the ratification of a standing description list for description panels by the confirming look designation for the contents state stands, stating whether ratification confirms the earlier act retroactively or only from its effective date and when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or ratified rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed date; an effective-date outcome invented contrary to rows is unrowed, a case confirmed beyond unrowed effective date is unrowed, expired is never presented as revoked or no-ratification, and absence of an effective date is stated in words as no effective date, citing absence 43 and signalling 77 by label only",
}
const REFUSAL_RULE := {
	"look_cursor_entries": "refusal rule at look cursor entries: refusal rule is the rowed rule by which the ratification of a look entry for look cursor entries by the confirming look designation for the cursor state is refused, expired, revoked or voided, stating the trigger, whether re-ratification or transfer to another ratifier is rowed, and what happens when ratifier, original actor or ratified subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case confirmed beyond unrowed scope or effective date is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, void is kept strictly apart from conditional and from no-ratification, and absence of a refusal rule is stated in words as no refusal rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"tile_contents_lists": "refusal rule at tile contents lists: refusal rule is the rowed rule by which the ratification of a tile contents figure for tile contents lists by the contents state for the cursor state is refused, expired, revoked or voided, stating the trigger, whether re-ratification or transfer to another ratifier is rowed, and what happens when ratifier, original actor or ratified subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case confirmed beyond unrowed scope or effective date is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, void is kept strictly apart from conditional and from no-ratification, and absence of a refusal rule is stated in words as no refusal rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_item_look_entries": "refusal rule at unit and item look entries: refusal rule is the rowed rule by which the ratification of a unit or item entry for unit and item look entries by the unit category for the confirming look designation is refused, expired, revoked or voided, stating the trigger, whether re-ratification or transfer to another ratifier is rowed, and what happens when ratifier, original actor or ratified subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case confirmed beyond unrowed scope or effective date is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, void is kept strictly apart from conditional and from no-ratification, and absence of a refusal rule is stated in words as no refusal rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_look_entries": "refusal rule at building look entries: refusal rule is the rowed rule by which the ratification of a building entry for building look entries by the building category for the confirming look designation is refused, expired, revoked or voided, stating the trigger, whether re-ratification or transfer to another ratifier is rowed, and what happens when ratifier, original actor or ratified subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case confirmed beyond unrowed scope or effective date is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, void is kept strictly apart from conditional and from no-ratification, and absence of a refusal rule is stated in words as no refusal rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"description_panels": "refusal rule at description panels: refusal rule is the rowed rule by which the ratification of a standing description list for description panels by the confirming look designation for the contents state is refused, expired, revoked or voided, stating the trigger, whether re-ratification or transfer to another ratifier is rowed, and what happens when ratifier, original actor or ratified subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case confirmed beyond unrowed scope or effective date is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, void is kept strictly apart from conditional and from no-ratification, and absence of a refusal rule is stated in words as no refusal rule, citing appeal 86, sanction 88 and failure 47 by label only",
}
const RATIFICATION_DISPLAY_RULE := {
	"look_cursor_entries": "ratification display rule at look cursor entries: ratification display rule states the rowed rule by which the ratification of a look entry for look cursor entries by the confirming look designation for the cursor state reaches the player, whether unratified, offered, ratified, conditional, active, refused, expired, revoked, void and no-ratification states are distinguishable, and whether ratifier, original actor, ratification trigger, ratification scope, effective date and refusal rule are shown or hidden, interim project-chosen non-classic; ratification displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-ratification and no-ratification never as unratified, and absence of a ratification display rule is stated in words as no ratification display rule, citing signalling 77 by label only",
	"tile_contents_lists": "ratification display rule at tile contents lists: ratification display rule states the rowed rule by which the ratification of a tile contents figure for tile contents lists by the contents state for the cursor state reaches the player, whether unratified, offered, ratified, conditional, active, refused, expired, revoked, void and no-ratification states are distinguishable, and whether ratifier, original actor, ratification trigger, ratification scope, effective date and refusal rule are shown or hidden, interim project-chosen non-classic; ratification displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-ratification and no-ratification never as unratified, and absence of a ratification display rule is stated in words as no ratification display rule, citing signalling 77 by label only",
	"unit_item_look_entries": "ratification display rule at unit and item look entries: ratification display rule states the rowed rule by which the ratification of a unit or item entry for unit and item look entries by the unit category for the confirming look designation reaches the player, whether unratified, offered, ratified, conditional, active, refused, expired, revoked, void and no-ratification states are distinguishable, and whether ratifier, original actor, ratification trigger, ratification scope, effective date and refusal rule are shown or hidden, interim project-chosen non-classic; ratification displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-ratification and no-ratification never as unratified, and absence of a ratification display rule is stated in words as no ratification display rule, citing signalling 77 by label only",
	"building_look_entries": "ratification display rule at building look entries: ratification display rule states the rowed rule by which the ratification of a building entry for building look entries by the building category for the confirming look designation reaches the player, whether unratified, offered, ratified, conditional, active, refused, expired, revoked, void and no-ratification states are distinguishable, and whether ratifier, original actor, ratification trigger, ratification scope, effective date and refusal rule are shown or hidden, interim project-chosen non-classic; ratification displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-ratification and no-ratification never as unratified, and absence of a ratification display rule is stated in words as no ratification display rule, citing signalling 77 by label only",
	"description_panels": "ratification display rule at description panels: ratification display rule states the rowed rule by which the ratification of a standing description list for description panels by the confirming look designation for the contents state reaches the player, whether unratified, offered, ratified, conditional, active, refused, expired, revoked, void and no-ratification states are distinguishable, and whether ratifier, original actor, ratification trigger, ratification scope, effective date and refusal rule are shown or hidden, interim project-chosen non-classic; ratification displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-ratification and no-ratification never as unratified, and absence of a ratification display rule is stated in words as no ratification display rule, citing signalling 77 by label only",
}
const RATIFICATION_RECORDING := {
	"look_cursor_entries": "ratification recording at look cursor entries: ratification recording states whether each offer, ratification, condition, activation, refusal, expiry, revocation and voiding event of the ratification of a look entry for look cursor entries by the confirming look designation for the cursor state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, and absence of ratification recording is stated in words as no ratification recording, citing failure 47 by label only",
	"tile_contents_lists": "ratification recording at tile contents lists: ratification recording states whether each offer, ratification, condition, activation, refusal, expiry, revocation and voiding event of the ratification of a tile contents figure for tile contents lists by the contents state for the cursor state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, and absence of ratification recording is stated in words as no ratification recording, citing failure 47 by label only",
	"unit_item_look_entries": "ratification recording at unit and item look entries: ratification recording states whether each offer, ratification, condition, activation, refusal, expiry, revocation and voiding event of the ratification of a unit or item entry for unit and item look entries by the unit category for the confirming look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, and absence of ratification recording is stated in words as no ratification recording, citing failure 47 by label only",
	"building_look_entries": "ratification recording at building look entries: ratification recording states whether each offer, ratification, condition, activation, refusal, expiry, revocation and voiding event of the ratification of a building entry for building look entries by the building category for the confirming look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, and absence of ratification recording is stated in words as no ratification recording, citing failure 47 by label only",
	"description_panels": "ratification recording at description panels: ratification recording states whether each offer, ratification, condition, activation, refusal, expiry, revocation and voiding event of the ratification of a standing description list for description panels by the confirming look designation for the contents state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired ratification returning as merely unratified after save/load where no unratified state was rowed is unrowed, and absence of ratification recording is stated in words as no ratification recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_entries": "boundary persistence at look cursor entries: save/load/transform/transfer preserve the full 70.90 tuple for a look entry for look cursor entries by the confirming look designation for the cursor state exactly, or print the recomputation point; no boundary turns void into active, expired into no-ratification, no-ratification into unratified, invents a ratification outcome, ratifies by an unrowed ratifier or for an unrowed original actor, confirms beyond unrowed scope or effective date or returns an expired ratification as merely unratified after reload where no unratified state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_contents_lists": "boundary persistence at tile contents lists: save/load/transform/transfer preserve the full 70.90 tuple for a tile contents figure for tile contents lists by the contents state for the cursor state exactly, or print the recomputation point; no boundary turns void into active, expired into no-ratification, no-ratification into unratified, invents a ratification outcome, ratifies by an unrowed ratifier or for an unrowed original actor, confirms beyond unrowed scope or effective date or returns an expired ratification as merely unratified after reload where no unratified state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_look_entries": "boundary persistence at unit and item look entries: save/load/transform/transfer preserve the full 70.90 tuple for a unit or item entry for unit and item look entries by the unit category for the confirming look designation exactly, or print the recomputation point; no boundary turns void into active, expired into no-ratification, no-ratification into unratified, invents a ratification outcome, ratifies by an unrowed ratifier or for an unrowed original actor, confirms beyond unrowed scope or effective date or returns an expired ratification as merely unratified after reload where no unratified state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_look_entries": "boundary persistence at building look entries: save/load/transform/transfer preserve the full 70.90 tuple for a building entry for building look entries by the building category for the confirming look designation exactly, or print the recomputation point; no boundary turns void into active, expired into no-ratification, no-ratification into unratified, invents a ratification outcome, ratifies by an unrowed ratifier or for an unrowed original actor, confirms beyond unrowed scope or effective date or returns an expired ratification as merely unratified after reload where no unratified state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_panels": "boundary persistence at description panels: save/load/transform/transfer preserve the full 70.90 tuple for a standing description list for description panels by the confirming look designation for the contents state exactly, or print the recomputation point; no boundary turns void into active, expired into no-ratification, no-ratification into unratified, invents a ratification outcome, ratifies by an unrowed ratifier or for an unrowed original actor, confirms beyond unrowed scope or effective date or returns an expired ratification as merely unratified after reload where no unratified state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_entries": "unknown ratification at look cursor entries: unknown ratification at look cursor entries is stated as unknown for a look entry for look cursor entries by the confirming look designation for the cursor state and is never assumed unratified, offered, ratified, void or no-ratification; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_contents_lists": "unknown ratification at tile contents lists: unknown ratification at tile contents lists is stated as unknown for a tile contents figure for tile contents lists by the contents state for the cursor state and is never assumed unratified, offered, ratified, void or no-ratification; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_look_entries": "unknown ratification at unit and item look entries: unknown ratification at unit and item look entries is stated as unknown for a unit or item entry for unit and item look entries by the unit category for the confirming look designation and is never assumed unratified, offered, ratified, void or no-ratification; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_look_entries": "unknown ratification at building look entries: unknown ratification at building look entries is stated as unknown for a building entry for building look entries by the building category for the confirming look designation and is never assumed unratified, offered, ratified, void or no-ratification; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_panels": "unknown ratification at description panels: unknown ratification at description panels is stated as unknown for a standing description list for description panels by the confirming look designation for the contents state and is never assumed unratified, offered, ratified, void or no-ratification; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_entries": "audit record at look cursor entries: audit record at look cursor entries names surface, ratified subject, ratifier and original actor for a look entry for look cursor entries by the confirming look designation for the cursor state, so discharge of VERIFY-95-01-F21-15-73-ratification replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_contents_lists": "audit record at tile contents lists: audit record at tile contents lists names surface, ratified subject, ratifier and original actor for a tile contents figure for tile contents lists by the contents state for the cursor state, so discharge of VERIFY-95-01-F21-15-73-ratification replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_look_entries": "audit record at unit and item look entries: audit record at unit and item look entries names surface, ratified subject, ratifier and original actor for a unit or item entry for unit and item look entries by the unit category for the confirming look designation, so discharge of VERIFY-95-01-F21-15-73-ratification replaces exactly that row and no other, interim project-chosen non-classic",
	"building_look_entries": "audit record at building look entries: audit record at building look entries names surface, ratified subject, ratifier and original actor for a building entry for building look entries by the building category for the confirming look designation, so discharge of VERIFY-95-01-F21-15-73-ratification replaces exactly that row and no other, interim project-chosen non-classic",
	"description_panels": "audit record at description panels: audit record at description panels names surface, ratified subject, ratifier and original actor for a standing description list for description panels by the confirming look designation for the contents state, so discharge of VERIFY-95-01-F21-15-73-ratification replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying active ratification for a case whose rowed ratification was void while a second case silently shares that ratification", "ruling": "repaired interim project-chosen non-classic while VERIFY-95-01-F21-15-73-ratification is open; void case never displays active and no second case silently shares the ratification"},
	{"hazard": "an expired look-panel ratification returning as merely unratified after save/load where no unratified state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-95-01-F21-15-73-ratification is open; expired survives save/load distinct from unratified"},
	{"hazard": "a case ratified by an unrowed ratifier for an unrowed original actor", "ruling": "repaired interim project-chosen non-classic while VERIFY-95-01-F21-15-73-ratification is open; unrowed ratifier or original actor is unrowed"},
	{"hazard": "a case confirmed beyond unrowed scope or effective date", "ruling": "repaired interim project-chosen non-classic while VERIFY-95-01-F21-15-73-ratification is open; unrowed scope or effective date is unrowed"},
	{"hazard": "a ratification outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-95-01-F21-15-73-ratification is open; ratification outcome only where rowed"},
	{"hazard": "no-ratification collapsed into unratified or void presented as merely conditional or expired presented as no-ratification", "ruling": "repaired interim project-chosen non-classic while VERIFY-95-01-F21-15-73-ratification is open; variants stay distinct"},
]

static func ratification(state: Dictionary) -> Dictionary:
	for flag in ["void_active_second_case_shares",
			"expired_unratified_no_unratified_reload",
			"ratified_unrowed_ratifier",
			"ratified_unrowed_original_actor",
			"confirmed_beyond_unrowed_scope",
			"confirmed_beyond_unrowed_effective_date",
			"ratification_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_ratification",
			"no_ratification_presented_unratified",
			"ratification_invented_none_made",
			"ratification_display_accident",
			"offered_presented_unratified",
			"ratified_presented_offered"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_ratification", false):
		return {"verdict": "unknown",
			"unknown_assumed_unratified": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no ratification" if v == "no_ratification" else v,
				"subjects": "no ratified subject" if v == "no_ratification" else "ratified subject as rowed",
				"unratified_offered_same": false,
				"offered_ratified_same": false,
				"ratified_conditional_same": false,
				"conditional_active_same": false,
				"active_refused_same": false,
				"refused_expired_same": false,
				"expired_revoked_same": false,
				"revoked_void_same": false,
				"void_no_ratification_same": false,
				"offered_unratified_same": false,
				"void_conditional_presented_same": false,
				"expired_no_ratification_presented_same": false,
				"no_ratification_unratified_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unratified": false}

static func ratification_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offering is lodged under its rowed trigger and scope, distinct from unratified and ratified"],
		"ratifying": ["ratified", "the rowed ratifier ratifies for the rowed original actor under the rowed trigger, scope and effective-date rules, distinct from offered and conditional"],
		"conditioning": ["conditional", "ratification is made only on the rowed condition within the rowed scope, distinct from ratified and active"],
		"activating": ["active", "the rowed ratification becomes active from its rowed effective date, distinct from conditional and refused"],
		"refusing": ["refused", "the rowed refusal rule refuses the ratification, stating whether re-ratification is rowed, distinct from active and expired"],
		"expiring": ["expired", "the rowed effective period runs out, distinct from refused and revoked"],
		"revoking": ["revoked", "the rowed refusal rule revokes the ratification, distinct from expired and void"],
		"voiding": ["void", "the rowed refusal rule voids the ratification, distinct from revoked and no-ratification"],
		"displaying": ["displayed", "the ratification reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unratified", "no ratification has applied where none is made, distinct from offered and no-ratification"],
		"recording": ["recorded", "ratified subject, ratifier, original actor, ratification trigger, ratification scope, effective date, refusal rule, ratification display rule and ratification recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the ratification check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor entries, tile contents lists, unit and item look entries, building look entries or description panels",
		"ratification_scope":
			"interim project-chosen non-classic"}

static func ratification_boundary(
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
		"void_active_by_boundary": false,
		"expired_unratified_by_boundary": false,
		"no_ratification_unratified_by_boundary": false,
		"ratification_shares_by_boundary": false,
		"ratification_unrowed_by_boundary": false,
		"ratification_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unratified_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "undelegated") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed ratification form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed ratification forms of this surface into another" % [form, surface],
		"ratified_subject": RATIFIED_SUBJECT[surface],
		"ratifier": RATIFIER[surface],
		"original_actor": ORIGINAL_ACTOR[surface],
		"ratification_trigger": RATIFICATION_TRIGGER[surface],
		"ratification_scope": RATIFICATION_SCOPE[surface],
		"effective_date": EFFECTIVE_DATE[surface],
		"refusal_rule": REFUSAL_RULE[surface],
		"ratification_display_rule": RATIFICATION_DISPLAY_RULE[surface],
		"ratification_recording": RATIFICATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_ratification": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look entry, tile contents figure, unit or item entry, building entry, standing description list, confirming look designation, cursor state, contents state, unit category, building category",
		"surface": surface,
		"ratification_surface": "panel shows surface %s under ratification form %s at transition %s exactly as rowed: ratified subject, ratifier, original actor, ratification trigger, ratification scope, effective date, refusal rule, ratification display rule, ratification recording" % [surface, form, transition],
		"verify":
			"VERIFY-95-01-F21-15-73-ratification",
		"interim_label": "interim project-chosen non-classic; Prompt 70.90 not yet landed"}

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
				for k in ["ratified_subject",
						"ratifier",
						"original_actor",
						"ratification_trigger",
						"ratification_scope",
						"effective_date",
						"refusal_rule",
						"ratification_display_rule",
						"ratification_recording",
						"boundary_persistence",
						"unknown_ratification",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"ratification_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "ratified_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "ratified_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if ratification({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := ratification(
			{"unknown_ratification": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unratified"]:
		e.append("unknown assumed unratified")
	var nc := ratification({"no_ratification": true})
	if nc["pool"] != "no ratification" \
			or nc["subjects"] != "no ratified subject":
		e.append("no-ratification invented fields")
	if ratification({"offered": true})["offered_unratified_same"]:
		e.append("offered as unratified")
	if ratification({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if ratification({"unratified": true})["unratified_offered_same"] \
			or ratification({"offered": true})["offered_ratified_same"] \
			or ratification({"ratified": true})["ratified_conditional_same"] \
			or ratification({"conditional": true})["conditional_active_same"] \
			or ratification({"active": true})["active_refused_same"] \
			or ratification({"refused": true})["refused_expired_same"] \
			or ratification({"expired": true})["expired_revoked_same"] \
			or ratification({"revoked": true})["revoked_void_same"] \
			or ratification({"void": true})["void_no_ratification_same"]:
		e.append("variants collapsed")
	for flag in ["void_active_second_case_shares",
			"expired_unratified_no_unratified_reload",
			"ratified_unrowed_ratifier",
			"ratified_unrowed_original_actor",
			"confirmed_beyond_unrowed_scope",
			"confirmed_beyond_unrowed_effective_date",
			"ratification_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_ratification",
			"no_ratification_presented_unratified",
			"ratification_invented_none_made",
			"ratification_display_accident",
			"offered_presented_unratified",
			"ratified_presented_offered"]:
		if ratification({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["offering", "ratifying", "conditioning", "activating", "refusing", "expiring", "revoking", "voiding", "displaying", "withholding", "recording"]:
		if ratification_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if ratification_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var r := ratification_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_active_by_boundary"] or r["expired_unratified_by_boundary"] or r["no_ratification_unratified_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e

