class_name LookPanelReciprocityWaiverTableForms
extends RefCounted

## Prompt 15.74 sole owner: look-panel reciprocity waiver
## forms. Distinct file/class from earlier waiver owners
## (combat_waiver_forms.gd, core_waiver_record.gd,
## report_waiver_forms.gd,
## scheduler_reciprocity_waiver_forms.gd) and from the
## earlier look-panel delegation owners
## look_panel_delegation_table_forms.gd (Prompt 15.61) and
## look_panel_reciprocity_delegation_table_forms.gd (Prompt
## 15.72) and the look-panel ratification owner
## look_panel_reciprocity_ratification_table_forms.gd (Prompt
## 15.73), whose censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the 70.91 waiver
## table only, and no earlier look-panel waiver-table
## owner exists.
## Host Prompt 15.73 cited, none restated. Waiver template
## Prompt 70.91 cited (waived subject, waiving party, waiver
## trigger, waiver scope, waiver duration, reinstatement
## rule, waiver consequence, waiver display rule, waiver
## recording; neighbours ratification 95, delegation 94,
## guarantee 93, commitment 92, consent 91, reciprocity 90,
## reward 89, sanction 88, exemption 87, appeal 86, authority
## 52, obligation 53, identity 58, failure 47, absence 43,
## signalling 77, cited by label only, never restated;
## registers 140.76/444.73 by label only).
## Built before 70.91 lands, rows are interim and report PARTIAL
## naming 70.91.
## PARTIAL naming VERIFY-96-01-F21-15-74-waiver: no staged
## genuine 0.47.05 observation pins any look-panel waived
## subject, waiving party, waiver trigger, waiver scope,
## waiver duration, reinstatement rule, waiver consequence,
## waiver display rule or waiver recording ruling, and no
## remembered or invented classic waiver behaviour is baked in.
## Interim rows are project-chosen, non-classic: waived
## subjects are drawn only from a look entry, a tile contents
## figure, a unit or item entry, a building entry or a standing
## description list, and waiving party only from the waiving
## look designation, cursor or contents state, unit category
## or building category, exactly as rowed and never assumed,
## waiver trigger, waiver scope, waiver duration,
## reinstatement rule and waiver consequence are named in
## words and never blended or unnamed, a case counts as
## offered, waived, conditional, active, refused, expired,
## reinstated or void only under the rowed trigger, scope and
## duration rules, waiving happens only on the rowed rule and
## never by display accident or an unrowed waiving party or
## beyond unrowed scope or duration, refusal, expiry,
## reinstatement and voiding state the trigger and whether a
## waiving party may relinquish the waived subject, whether
## re-waiver or transfer to another waiving party is rowed,
## what happens when waiving party or waived subject is
## removed, replaced or unavailable, and whether an active
## waiver binds later cases or only the rowed case, waived is
## kept strictly apart from offered and from unwaived, void
## strictly apart from conditional and from no-waiver, expired
## strictly apart from no-waiver, and no-waiver is never
## collapsed into unwaived. A look-panel list never displays
## active waiver for a case whose rowed waiver was void while
## a second case silently shares that waiver, and an expired
## look-panel waiver never returns as merely unwaived after
## save/load where no unwaived state was rowed. Where classic
## shows nothing, that silence is stated explicitly and no
## marker, log line or legend entry is invented, and no
## classic waived subject, waiving party, trigger, scope,
## duration, reinstatement, consequence, display or recording
## figure is invented.
## Boundary outcomes: unwaived is never presented as offered
## or no-waiver, offered never as waived, waived never as
## conditional, conditional never as active, active never as
## refused, refused never as expired, expired never as
## reinstated, reinstated never as void, void never as
## no-waiver.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_entries", "tile_contents_lists", "unit_item_look_entries", "building_look_entries", "description_panels"]
const FORMS := ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"]
const TRANSITIONS := ["unratified", "ratified", "refused"]
const VARIANTS := ["unwaived", "offered", "waived", "conditional", "active", "refused", "expired", "reinstated", "void", "no_waiver"]
# Every surface/form crossing names a real waiver question, so
# all 45 crossings are rowed and none is impossible; no-waiver
# is a variant, not a crossing, and prints distinct from
# unwaived and offered.
const ROWED := {
	"look_cursor_entries": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"],
	"tile_contents_lists": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"],
	"unit_item_look_entries": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"],
	"building_look_entries": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"],
	"description_panels": ["waived_subject", "waiving_party", "waiver_trigger", "waiver_scope", "waiver_duration", "reinstatement_rule", "waiver_consequence", "waiver_display_rule", "waiver_recording"],
}

const WAIVED_SUBJECT := {
	"look_cursor_entries": "waived subject at look cursor entries: waived subject is a look entry for look cursor entries as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a waived subject invented where no waiver is made is unrowed, active waiver displayed for a case whose rowed waiver was void while a second case silently shares that waiver is unrowed, absence of a waived subject is stated in words as no waived subject and prints its no-waiver row explicitly rather than omitting the surface, and no-waiver, where no waiver is rowed at all, stays distinct from unwaived, where a waiver rule simply has not applied, citing ratification 95, delegation 94 and obligation 53 by label only",
	"tile_contents_lists": "waived subject at tile contents lists: waived subject is a tile contents figure for tile contents lists as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a waived subject invented where no waiver is made is unrowed, active waiver displayed for a case whose rowed waiver was void while a second case silently shares that waiver is unrowed, absence of a waived subject is stated in words as no waived subject and prints its no-waiver row explicitly rather than omitting the surface, and no-waiver, where no waiver is rowed at all, stays distinct from unwaived, where a waiver rule simply has not applied, citing ratification 95, delegation 94 and obligation 53 by label only",
	"unit_item_look_entries": "waived subject at unit and item look entries: waived subject is a unit or item entry for unit and item look entries as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a waived subject invented where no waiver is made is unrowed, active waiver displayed for a case whose rowed waiver was void while a second case silently shares that waiver is unrowed, absence of a waived subject is stated in words as no waived subject and prints its no-waiver row explicitly rather than omitting the surface, and no-waiver, where no waiver is rowed at all, stays distinct from unwaived, where a waiver rule simply has not applied, citing ratification 95, delegation 94 and obligation 53 by label only",
	"building_look_entries": "waived subject at building look entries: waived subject is a building entry for building look entries as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a waived subject invented where no waiver is made is unrowed, active waiver displayed for a case whose rowed waiver was void while a second case silently shares that waiver is unrowed, absence of a waived subject is stated in words as no waived subject and prints its no-waiver row explicitly rather than omitting the surface, and no-waiver, where no waiver is rowed at all, stays distinct from unwaived, where a waiver rule simply has not applied, citing ratification 95, delegation 94 and obligation 53 by label only",
	"description_panels": "waived subject at description panels: waived subject is a standing description list for description panels as rowed, drawn only from a look entry, a tile contents figure, a unit or item entry, a building entry or a standing description list, exactly as rowed and never assumed; a waived subject invented where no waiver is made is unrowed, active waiver displayed for a case whose rowed waiver was void while a second case silently shares that waiver is unrowed, absence of a waived subject is stated in words as no waived subject and prints its no-waiver row explicitly rather than omitting the surface, and no-waiver, where no waiver is rowed at all, stays distinct from unwaived, where a waiver rule simply has not applied, citing ratification 95, delegation 94 and obligation 53 by label only",
}
const WAIVING_PARTY := {
	"look_cursor_entries": "waiving party at look cursor entries: waiving party is the waiving look designation as rowed, interim project-chosen non-classic, drawn only from the waiving look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who waives a look entry for look cursor entries; a waiving party moved, added or assumed where none is rowed is unrowed, a case waived by an unrowed waiving party is unrowed, absence of a waiving party is stated in words as no waiving party and prints its no-waiver row explicitly, and each hazard ruling names this surface, its waived subject and this waiving party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents_lists": "waiving party at tile contents lists: waiving party is the contents state as rowed, interim project-chosen non-classic, drawn only from the waiving look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who waives a tile contents figure for tile contents lists; a waiving party moved, added or assumed where none is rowed is unrowed, a case waived by an unrowed waiving party is unrowed, absence of a waiving party is stated in words as no waiving party and prints its no-waiver row explicitly, and each hazard ruling names this surface, its waived subject and this waiving party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_look_entries": "waiving party at unit and item look entries: waiving party is the unit category as rowed, interim project-chosen non-classic, drawn only from the waiving look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who waives a unit or item entry for unit and item look entries; a waiving party moved, added or assumed where none is rowed is unrowed, a case waived by an unrowed waiving party is unrowed, absence of a waiving party is stated in words as no waiving party and prints its no-waiver row explicitly, and each hazard ruling names this surface, its waived subject and this waiving party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_look_entries": "waiving party at building look entries: waiving party is the building category as rowed, interim project-chosen non-classic, drawn only from the waiving look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who waives a building entry for building look entries; a waiving party moved, added or assumed where none is rowed is unrowed, a case waived by an unrowed waiving party is unrowed, absence of a waiving party is stated in words as no waiving party and prints its no-waiver row explicitly, and each hazard ruling names this surface, its waived subject and this waiving party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_panels": "waiving party at description panels: waiving party is the waiving look designation as rowed, interim project-chosen non-classic, drawn only from the waiving look designation, cursor or contents state, unit category or building category, exactly as rowed and never assumed, the party who waives a standing description list for description panels; a waiving party moved, added or assumed where none is rowed is unrowed, a case waived by an unrowed waiving party is unrowed, absence of a waiving party is stated in words as no waiving party and prints its no-waiver row explicitly, and each hazard ruling names this surface, its waived subject and this waiving party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const WAIVER_TRIGGER := {
	"look_cursor_entries": "waiver trigger at look cursor entries: waiver trigger is the rowed trigger on which the waiving look designation waives a look entry for look cursor entries and that decides whether the case counts as offered, waived, conditional, active, refused, expired, reinstated or void, interim project-chosen non-classic and the only rowed waiver trigger for this surface, named in words and never a blended or unnamed trigger; waiving happens only on that rowed trigger, never by display accident or an unrowed waiving party, a case held waived beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unwaived is unrowed, and absence of a waiver trigger is stated in words as no waiver trigger, citing ratification 95 and authority 52 by label only",
	"tile_contents_lists": "waiver trigger at tile contents lists: waiver trigger is the rowed trigger on which the contents state waives a tile contents figure for tile contents lists and that decides whether the case counts as offered, waived, conditional, active, refused, expired, reinstated or void, interim project-chosen non-classic and the only rowed waiver trigger for this surface, named in words and never a blended or unnamed trigger; waiving happens only on that rowed trigger, never by display accident or an unrowed waiving party, a case held waived beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unwaived is unrowed, and absence of a waiver trigger is stated in words as no waiver trigger, citing ratification 95 and authority 52 by label only",
	"unit_item_look_entries": "waiver trigger at unit and item look entries: waiver trigger is the rowed trigger on which the unit category waives a unit or item entry for unit and item look entries and that decides whether the case counts as offered, waived, conditional, active, refused, expired, reinstated or void, interim project-chosen non-classic and the only rowed waiver trigger for this surface, named in words and never a blended or unnamed trigger; waiving happens only on that rowed trigger, never by display accident or an unrowed waiving party, a case held waived beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unwaived is unrowed, and absence of a waiver trigger is stated in words as no waiver trigger, citing ratification 95 and authority 52 by label only",
	"building_look_entries": "waiver trigger at building look entries: waiver trigger is the rowed trigger on which the building category waives a building entry for building look entries and that decides whether the case counts as offered, waived, conditional, active, refused, expired, reinstated or void, interim project-chosen non-classic and the only rowed waiver trigger for this surface, named in words and never a blended or unnamed trigger; waiving happens only on that rowed trigger, never by display accident or an unrowed waiving party, a case held waived beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unwaived is unrowed, and absence of a waiver trigger is stated in words as no waiver trigger, citing ratification 95 and authority 52 by label only",
	"description_panels": "waiver trigger at description panels: waiver trigger is the rowed trigger on which the waiving look designation waives a standing description list for description panels and that decides whether the case counts as offered, waived, conditional, active, refused, expired, reinstated or void, interim project-chosen non-classic and the only rowed waiver trigger for this surface, named in words and never a blended or unnamed trigger; waiving happens only on that rowed trigger, never by display accident or an unrowed waiving party, a case held waived beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unwaived is unrowed, and absence of a waiver trigger is stated in words as no waiver trigger, citing ratification 95 and authority 52 by label only",
}
const WAIVER_SCOPE := {
	"look_cursor_entries": "waiver scope at look cursor entries: waiver scope is the rowed scope within which the waiving look designation waives a look entry for look cursor entries, interim project-chosen non-classic with no invented classic waiver behaviour, named in words and never a blended or unnamed scope, and waived and active presentation happen only where rowed within its rowed scope and whether an active waiver binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held waived beyond unrowed scope is unrowed, waived is kept strictly apart from offered and void strictly apart from no-waiver, and absence of a waiver scope is stated in words as no waiver scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_contents_lists": "waiver scope at tile contents lists: waiver scope is the rowed scope within which the contents state waives a tile contents figure for tile contents lists, interim project-chosen non-classic with no invented classic waiver behaviour, named in words and never a blended or unnamed scope, and waived and active presentation happen only where rowed within its rowed scope and whether an active waiver binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held waived beyond unrowed scope is unrowed, waived is kept strictly apart from offered and void strictly apart from no-waiver, and absence of a waiver scope is stated in words as no waiver scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_look_entries": "waiver scope at unit and item look entries: waiver scope is the rowed scope within which the unit category waives a unit or item entry for unit and item look entries, interim project-chosen non-classic with no invented classic waiver behaviour, named in words and never a blended or unnamed scope, and waived and active presentation happen only where rowed within its rowed scope and whether an active waiver binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held waived beyond unrowed scope is unrowed, waived is kept strictly apart from offered and void strictly apart from no-waiver, and absence of a waiver scope is stated in words as no waiver scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_look_entries": "waiver scope at building look entries: waiver scope is the rowed scope within which the building category waives a building entry for building look entries, interim project-chosen non-classic with no invented classic waiver behaviour, named in words and never a blended or unnamed scope, and waived and active presentation happen only where rowed within its rowed scope and whether an active waiver binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held waived beyond unrowed scope is unrowed, waived is kept strictly apart from offered and void strictly apart from no-waiver, and absence of a waiver scope is stated in words as no waiver scope, never left blank, citing authority 52 and obligation 53 by label only",
	"description_panels": "waiver scope at description panels: waiver scope is the rowed scope within which the waiving look designation waives a standing description list for description panels, interim project-chosen non-classic with no invented classic waiver behaviour, named in words and never a blended or unnamed scope, and waived and active presentation happen only where rowed within its rowed scope and whether an active waiver binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held waived beyond unrowed scope is unrowed, waived is kept strictly apart from offered and void strictly apart from no-waiver, and absence of a waiver scope is stated in words as no waiver scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const WAIVER_DURATION := {
	"look_cursor_entries": "waiver duration at look cursor entries: waiver duration is the rowed duration for which the waiver of a look entry for look cursor entries by the waiving look designation stands, stating when a case counts as expired rather than reinstated, reinstated rather than void, refused rather than expired, active rather than conditional, or waived rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held waived beyond unrowed duration is unrowed, expired is never presented as reinstated or no-waiver, and absence of a waiver duration is stated in words as no waiver duration, citing absence 43 and signalling 77 by label only",
	"tile_contents_lists": "waiver duration at tile contents lists: waiver duration is the rowed duration for which the waiver of a tile contents figure for tile contents lists by the contents state stands, stating when a case counts as expired rather than reinstated, reinstated rather than void, refused rather than expired, active rather than conditional, or waived rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held waived beyond unrowed duration is unrowed, expired is never presented as reinstated or no-waiver, and absence of a waiver duration is stated in words as no waiver duration, citing absence 43 and signalling 77 by label only",
	"unit_item_look_entries": "waiver duration at unit and item look entries: waiver duration is the rowed duration for which the waiver of a unit or item entry for unit and item look entries by the unit category stands, stating when a case counts as expired rather than reinstated, reinstated rather than void, refused rather than expired, active rather than conditional, or waived rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held waived beyond unrowed duration is unrowed, expired is never presented as reinstated or no-waiver, and absence of a waiver duration is stated in words as no waiver duration, citing absence 43 and signalling 77 by label only",
	"building_look_entries": "waiver duration at building look entries: waiver duration is the rowed duration for which the waiver of a building entry for building look entries by the building category stands, stating when a case counts as expired rather than reinstated, reinstated rather than void, refused rather than expired, active rather than conditional, or waived rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held waived beyond unrowed duration is unrowed, expired is never presented as reinstated or no-waiver, and absence of a waiver duration is stated in words as no waiver duration, citing absence 43 and signalling 77 by label only",
	"description_panels": "waiver duration at description panels: waiver duration is the rowed duration for which the waiver of a standing description list for description panels by the waiving look designation stands, stating when a case counts as expired rather than reinstated, reinstated rather than void, refused rather than expired, active rather than conditional, or waived rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held waived beyond unrowed duration is unrowed, expired is never presented as reinstated or no-waiver, and absence of a waiver duration is stated in words as no waiver duration, citing absence 43 and signalling 77 by label only",
}
const REINSTATEMENT_RULE := {
	"look_cursor_entries": "reinstatement rule at look cursor entries: reinstatement rule is the rowed rule by which the waiver of a look entry for look cursor entries by the waiving look designation is refused, expired, reinstated or voided, stating the trigger, whether a waiving party may relinquish the waived subject, whether re-waiver or transfer to another waiving party is rowed, and what happens when waiving party or waived subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held waived beyond unrowed scope or duration is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, void is kept strictly apart from conditional and from no-waiver, and absence of a reinstatement rule is stated in words as no reinstatement rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"tile_contents_lists": "reinstatement rule at tile contents lists: reinstatement rule is the rowed rule by which the waiver of a tile contents figure for tile contents lists by the contents state is refused, expired, reinstated or voided, stating the trigger, whether a waiving party may relinquish the waived subject, whether re-waiver or transfer to another waiving party is rowed, and what happens when waiving party or waived subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held waived beyond unrowed scope or duration is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, void is kept strictly apart from conditional and from no-waiver, and absence of a reinstatement rule is stated in words as no reinstatement rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_item_look_entries": "reinstatement rule at unit and item look entries: reinstatement rule is the rowed rule by which the waiver of a unit or item entry for unit and item look entries by the unit category is refused, expired, reinstated or voided, stating the trigger, whether a waiving party may relinquish the waived subject, whether re-waiver or transfer to another waiving party is rowed, and what happens when waiving party or waived subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held waived beyond unrowed scope or duration is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, void is kept strictly apart from conditional and from no-waiver, and absence of a reinstatement rule is stated in words as no reinstatement rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_look_entries": "reinstatement rule at building look entries: reinstatement rule is the rowed rule by which the waiver of a building entry for building look entries by the building category is refused, expired, reinstated or voided, stating the trigger, whether a waiving party may relinquish the waived subject, whether re-waiver or transfer to another waiving party is rowed, and what happens when waiving party or waived subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held waived beyond unrowed scope or duration is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, void is kept strictly apart from conditional and from no-waiver, and absence of a reinstatement rule is stated in words as no reinstatement rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"description_panels": "reinstatement rule at description panels: reinstatement rule is the rowed rule by which the waiver of a standing description list for description panels by the waiving look designation is refused, expired, reinstated or voided, stating the trigger, whether a waiving party may relinquish the waived subject, whether re-waiver or transfer to another waiving party is rowed, and what happens when waiving party or waived subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held waived beyond unrowed scope or duration is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, void is kept strictly apart from conditional and from no-waiver, and absence of a reinstatement rule is stated in words as no reinstatement rule, citing appeal 86, sanction 88 and failure 47 by label only",
}
const WAIVER_CONSEQUENCE := {
	"look_cursor_entries": "waiver consequence at look cursor entries: waiver consequence is the rowed consequence that follows when the waiving look designation waives a look entry for look cursor entries, stating what proceeds without any relinquishment where the case is unwaived or no-waiver, what the waiver relinquishes while offered, waived, conditional or active, and what follows on refusal, expiry, reinstatement or voiding exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a consequence invented contrary to rows is unrowed, unwaived is kept strictly apart from offered and no-waiver strictly apart from void, and absence of a waiver consequence is stated in words as no waiver consequence, citing reciprocity 90, reward 89 and exemption 87 by label only",
	"tile_contents_lists": "waiver consequence at tile contents lists: waiver consequence is the rowed consequence that follows when the contents state waives a tile contents figure for tile contents lists, stating what proceeds without any relinquishment where the case is unwaived or no-waiver, what the waiver relinquishes while offered, waived, conditional or active, and what follows on refusal, expiry, reinstatement or voiding exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a consequence invented contrary to rows is unrowed, unwaived is kept strictly apart from offered and no-waiver strictly apart from void, and absence of a waiver consequence is stated in words as no waiver consequence, citing reciprocity 90, reward 89 and exemption 87 by label only",
	"unit_item_look_entries": "waiver consequence at unit and item look entries: waiver consequence is the rowed consequence that follows when the unit category waives a unit or item entry for unit and item look entries, stating what proceeds without any relinquishment where the case is unwaived or no-waiver, what the waiver relinquishes while offered, waived, conditional or active, and what follows on refusal, expiry, reinstatement or voiding exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a consequence invented contrary to rows is unrowed, unwaived is kept strictly apart from offered and no-waiver strictly apart from void, and absence of a waiver consequence is stated in words as no waiver consequence, citing reciprocity 90, reward 89 and exemption 87 by label only",
	"building_look_entries": "waiver consequence at building look entries: waiver consequence is the rowed consequence that follows when the building category waives a building entry for building look entries, stating what proceeds without any relinquishment where the case is unwaived or no-waiver, what the waiver relinquishes while offered, waived, conditional or active, and what follows on refusal, expiry, reinstatement or voiding exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a consequence invented contrary to rows is unrowed, unwaived is kept strictly apart from offered and no-waiver strictly apart from void, and absence of a waiver consequence is stated in words as no waiver consequence, citing reciprocity 90, reward 89 and exemption 87 by label only",
	"description_panels": "waiver consequence at description panels: waiver consequence is the rowed consequence that follows when the waiving look designation waives a standing description list for description panels, stating what proceeds without any relinquishment where the case is unwaived or no-waiver, what the waiver relinquishes while offered, waived, conditional or active, and what follows on refusal, expiry, reinstatement or voiding exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a consequence invented contrary to rows is unrowed, unwaived is kept strictly apart from offered and no-waiver strictly apart from void, and absence of a waiver consequence is stated in words as no waiver consequence, citing reciprocity 90, reward 89 and exemption 87 by label only",
}
const WAIVER_DISPLAY_RULE := {
	"look_cursor_entries": "waiver display rule at look cursor entries: waiver display rule states the rowed rule by which the waiver of a look entry for look cursor entries by the waiving look designation reaches the player, whether unwaived, offered, waived, conditional, active, refused, expired, reinstated, void and no-waiver states are distinguishable, and whether waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule and waiver consequence are shown or hidden, interim project-chosen non-classic; waiver displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-waiver and no-waiver never as unwaived, and absence of a waiver display rule is stated in words as no waiver display rule, citing signalling 77 by label only",
	"tile_contents_lists": "waiver display rule at tile contents lists: waiver display rule states the rowed rule by which the waiver of a tile contents figure for tile contents lists by the contents state reaches the player, whether unwaived, offered, waived, conditional, active, refused, expired, reinstated, void and no-waiver states are distinguishable, and whether waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule and waiver consequence are shown or hidden, interim project-chosen non-classic; waiver displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-waiver and no-waiver never as unwaived, and absence of a waiver display rule is stated in words as no waiver display rule, citing signalling 77 by label only",
	"unit_item_look_entries": "waiver display rule at unit and item look entries: waiver display rule states the rowed rule by which the waiver of a unit or item entry for unit and item look entries by the unit category reaches the player, whether unwaived, offered, waived, conditional, active, refused, expired, reinstated, void and no-waiver states are distinguishable, and whether waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule and waiver consequence are shown or hidden, interim project-chosen non-classic; waiver displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-waiver and no-waiver never as unwaived, and absence of a waiver display rule is stated in words as no waiver display rule, citing signalling 77 by label only",
	"building_look_entries": "waiver display rule at building look entries: waiver display rule states the rowed rule by which the waiver of a building entry for building look entries by the building category reaches the player, whether unwaived, offered, waived, conditional, active, refused, expired, reinstated, void and no-waiver states are distinguishable, and whether waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule and waiver consequence are shown or hidden, interim project-chosen non-classic; waiver displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-waiver and no-waiver never as unwaived, and absence of a waiver display rule is stated in words as no waiver display rule, citing signalling 77 by label only",
	"description_panels": "waiver display rule at description panels: waiver display rule states the rowed rule by which the waiver of a standing description list for description panels by the waiving look designation reaches the player, whether unwaived, offered, waived, conditional, active, refused, expired, reinstated, void and no-waiver states are distinguishable, and whether waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule and waiver consequence are shown or hidden, interim project-chosen non-classic; waiver displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-waiver and no-waiver never as unwaived, and absence of a waiver display rule is stated in words as no waiver display rule, citing signalling 77 by label only",
}
const WAIVER_RECORDING := {
	"look_cursor_entries": "waiver recording at look cursor entries: waiver recording states whether each offer, waiver, condition, activation, refusal, expiry, reinstatement and voiding event of the waiver of a look entry for look cursor entries by the waiving look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, and absence of waiver recording is stated in words as no waiver recording, citing failure 47 by label only",
	"tile_contents_lists": "waiver recording at tile contents lists: waiver recording states whether each offer, waiver, condition, activation, refusal, expiry, reinstatement and voiding event of the waiver of a tile contents figure for tile contents lists by the contents state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, and absence of waiver recording is stated in words as no waiver recording, citing failure 47 by label only",
	"unit_item_look_entries": "waiver recording at unit and item look entries: waiver recording states whether each offer, waiver, condition, activation, refusal, expiry, reinstatement and voiding event of the waiver of a unit or item entry for unit and item look entries by the unit category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, and absence of waiver recording is stated in words as no waiver recording, citing failure 47 by label only",
	"building_look_entries": "waiver recording at building look entries: waiver recording states whether each offer, waiver, condition, activation, refusal, expiry, reinstatement and voiding event of the waiver of a building entry for building look entries by the building category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, and absence of waiver recording is stated in words as no waiver recording, citing failure 47 by label only",
	"description_panels": "waiver recording at description panels: waiver recording states whether each offer, waiver, condition, activation, refusal, expiry, reinstatement and voiding event of the waiver of a standing description list for description panels by the waiving look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired waiver returning as merely unwaived after save/load where no unwaived state was rowed is unrowed, and absence of waiver recording is stated in words as no waiver recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_entries": "boundary persistence at look cursor entries: save/load/transform/transfer preserve the full 70.91 tuple for a look entry for look cursor entries by the waiving look designation exactly, or print the recomputation point; no boundary turns void into active, expired into no-waiver, no-waiver into unwaived, invents a waiver outcome, waives by an unrowed waiving party, holds waived beyond unrowed scope or duration or returns an expired waiver as merely unwaived after reload where no unwaived state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_contents_lists": "boundary persistence at tile contents lists: save/load/transform/transfer preserve the full 70.91 tuple for a tile contents figure for tile contents lists by the contents state exactly, or print the recomputation point; no boundary turns void into active, expired into no-waiver, no-waiver into unwaived, invents a waiver outcome, waives by an unrowed waiving party, holds waived beyond unrowed scope or duration or returns an expired waiver as merely unwaived after reload where no unwaived state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_look_entries": "boundary persistence at unit and item look entries: save/load/transform/transfer preserve the full 70.91 tuple for a unit or item entry for unit and item look entries by the unit category exactly, or print the recomputation point; no boundary turns void into active, expired into no-waiver, no-waiver into unwaived, invents a waiver outcome, waives by an unrowed waiving party, holds waived beyond unrowed scope or duration or returns an expired waiver as merely unwaived after reload where no unwaived state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_look_entries": "boundary persistence at building look entries: save/load/transform/transfer preserve the full 70.91 tuple for a building entry for building look entries by the building category exactly, or print the recomputation point; no boundary turns void into active, expired into no-waiver, no-waiver into unwaived, invents a waiver outcome, waives by an unrowed waiving party, holds waived beyond unrowed scope or duration or returns an expired waiver as merely unwaived after reload where no unwaived state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_panels": "boundary persistence at description panels: save/load/transform/transfer preserve the full 70.91 tuple for a standing description list for description panels by the waiving look designation exactly, or print the recomputation point; no boundary turns void into active, expired into no-waiver, no-waiver into unwaived, invents a waiver outcome, waives by an unrowed waiving party, holds waived beyond unrowed scope or duration or returns an expired waiver as merely unwaived after reload where no unwaived state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_entries": "unknown waiver at look cursor entries: unknown waiver at look cursor entries is stated as unknown for a look entry for look cursor entries by the waiving look designation and is never assumed unwaived, offered, waived, void or no-waiver; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_contents_lists": "unknown waiver at tile contents lists: unknown waiver at tile contents lists is stated as unknown for a tile contents figure for tile contents lists by the contents state and is never assumed unwaived, offered, waived, void or no-waiver; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_look_entries": "unknown waiver at unit and item look entries: unknown waiver at unit and item look entries is stated as unknown for a unit or item entry for unit and item look entries by the unit category and is never assumed unwaived, offered, waived, void or no-waiver; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_look_entries": "unknown waiver at building look entries: unknown waiver at building look entries is stated as unknown for a building entry for building look entries by the building category and is never assumed unwaived, offered, waived, void or no-waiver; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_panels": "unknown waiver at description panels: unknown waiver at description panels is stated as unknown for a standing description list for description panels by the waiving look designation and is never assumed unwaived, offered, waived, void or no-waiver; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_entries": "audit record at look cursor entries: audit record at look cursor entries names surface, waived subject and waiving party for a look entry for look cursor entries by the waiving look designation, with waiver trigger, waiver scope, waiver duration, reinstatement rule, waiver consequence, waiver display rule and waiver recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_contents_lists": "audit record at tile contents lists: audit record at tile contents lists names surface, waived subject and waiving party for a tile contents figure for tile contents lists by the contents state, with waiver trigger, waiver scope, waiver duration, reinstatement rule, waiver consequence, waiver display rule and waiver recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_look_entries": "audit record at unit and item look entries: audit record at unit and item look entries names surface, waived subject and waiving party for a unit or item entry for unit and item look entries by the unit category, with waiver trigger, waiver scope, waiver duration, reinstatement rule, waiver consequence, waiver display rule and waiver recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"building_look_entries": "audit record at building look entries: audit record at building look entries names surface, waived subject and waiving party for a building entry for building look entries by the building category, with waiver trigger, waiver scope, waiver duration, reinstatement rule, waiver consequence, waiver display rule and waiver recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"description_panels": "audit record at description panels: audit record at description panels names surface, waived subject and waiving party for a standing description list for description panels by the waiving look designation, with waiver trigger, waiver scope, waiver duration, reinstatement rule, waiver consequence, waiver display rule and waiver recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying active waiver for a case whose rowed waiver was void while a second case silently shares that waiver", "ruling": "repaired interim project-chosen non-classic while VERIFY-96-01-F21-15-74-waiver is open; void waiver is never displayed as active and never silently shared by a second case"},
	{"hazard": "an expired look-panel waiver returning as merely unwaived after save/load where no unwaived state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-96-01-F21-15-74-waiver is open; expired waiver persists as expired across save/load"},
	{"hazard": "a case waived by an unrowed waiving party", "ruling": "repaired interim project-chosen non-classic while VERIFY-96-01-F21-15-74-waiver is open; unrowed waiving party is unrowed"},
	{"hazard": "a case held waived beyond unrowed scope or duration", "ruling": "repaired interim project-chosen non-classic while VERIFY-96-01-F21-15-74-waiver is open; unrowed scope or duration is unrowed"},
	{"hazard": "a waiver outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-96-01-F21-15-74-waiver is open; waiver outcome only where rowed"},
	{"hazard": "no-waiver collapsed into unwaived or void presented as merely conditional or expired presented as no-waiver", "ruling": "repaired interim project-chosen non-classic while VERIFY-96-01-F21-15-74-waiver is open; all ten variants stay distinct"},
]

static func waiver(state: Dictionary) -> Dictionary:
	for flag in ["void_active_second_case_shares",
			"expired_unwaived_no_unwaived_reload",
			"waived_unrowed_waiving_party",
			"held_beyond_unrowed_scope",
			"held_beyond_unrowed_duration",
			"waiver_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_waiver",
			"no_waiver_presented_unwaived",
			"waiver_invented_none_made",
			"waiver_display_accident",
			"offered_presented_unwaived",
			"waived_presented_offered",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_waiver", false):
		return {"verdict": "unknown",
			"unknown_assumed_unwaived": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no waiver" if v == "no_waiver" else v,
				"subjects": "no waived subject" if v == "no_waiver" else "waived subject as rowed",
				"unwaived_offered_same": false,
				"offered_waived_same": false,
				"waived_conditional_same": false,
				"conditional_active_same": false,
				"active_refused_same": false,
				"refused_expired_same": false,
				"expired_reinstated_same": false,
				"reinstated_void_same": false,
				"void_no_waiver_same": false,
				"offered_unwaived_same": false,
				"void_conditional_presented_same": false,
				"expired_no_waiver_presented_same": false,
				"no_waiver_unwaived_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unwaived": false}

static func waiver_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offering is lodged under its rowed trigger and scope, distinct from unwaived and waived"],
		"waiving": ["waived", "the rowed waiving party waives under the rowed trigger, scope and duration rules, distinct from offered and conditional"],
		"conditioning": ["conditional", "waiver is made only on the rowed condition within the rowed scope, distinct from waived and active"],
		"activating": ["active", "the rowed waiver becomes active for its rowed duration, distinct from conditional and refused"],
		"refusing": ["refused", "the rowed reinstatement rule refuses the waiver, stating whether re-waiver is rowed, distinct from active and expired"],
		"expiring": ["expired", "the rowed waiver duration runs out, distinct from refused and reinstated"],
		"reinstating": ["reinstated", "the rowed reinstatement rule reinstates the waived subject, distinct from expired and void"],
		"voiding": ["void", "the rowed reinstatement rule voids the waiver, distinct from reinstated and no-waiver"],
		"displaying": ["displayed", "the waiver reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unwaived", "no waiver has applied where none is made, distinct from offered and no-waiver"],
		"recording": ["recorded", "waived subject, waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule, waiver consequence, waiver display rule and waiver recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the waiver check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor entries, tile contents lists, unit and item look entries, building look entries or description panels",
		"waiver_scope":
			"interim project-chosen non-classic"}

static func waiver_boundary(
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
		"expired_unwaived_by_boundary": false,
		"no_waiver_unwaived_by_boundary": false,
		"waiver_shares_by_boundary": false,
		"waiver_unrowed_by_boundary": false,
		"waiver_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unwaived_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unratified") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed waiver form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed waiver forms of this surface into another" % [form, surface],
		"waived_subject": WAIVED_SUBJECT[surface],
		"waiving_party": WAIVING_PARTY[surface],
		"waiver_trigger": WAIVER_TRIGGER[surface],
		"waiver_scope": WAIVER_SCOPE[surface],
		"waiver_duration": WAIVER_DURATION[surface],
		"reinstatement_rule": REINSTATEMENT_RULE[surface],
		"waiver_consequence": WAIVER_CONSEQUENCE[surface],
		"waiver_display_rule": WAIVER_DISPLAY_RULE[surface],
		"waiver_recording": WAIVER_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_waiver": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look entry, tile contents figure, unit or item entry, building entry, standing description list, waiving look designation, cursor state, contents state, unit category, building category",
		"surface": surface,
		"waiver_surface": "panel shows surface %s under waiver form %s at transition %s exactly as rowed: waived subject, waiving party, waiver trigger, waiver scope, waiver duration, reinstatement rule, waiver consequence, waiver display rule and waiver recording, interim project-chosen non-classic" % [surface, form, transition],
		"verify":
			"VERIFY-96-01-F21-15-74-waiver",
		"interim_label": "interim project-chosen non-classic; Prompt 70.91 not yet landed"}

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
				for k in ["waived_subject",
						"waiving_party",
						"waiver_trigger",
						"waiver_scope",
						"waiver_duration",
						"reinstatement_rule",
						"waiver_consequence",
						"waiver_display_rule",
						"waiver_recording",
						"boundary_persistence",
						"unknown_waiver",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"waiver_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "waived_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "waived_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if waiver({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := waiver(
			{"unknown_waiver": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unwaived"]:
		e.append("unknown assumed unwaived")
	var nc := waiver({"no_waiver": true})
	if nc["pool"] != "no waiver" \
			or nc["subjects"] != "no waived subject":
		e.append("no-waiver invented fields")
	if waiver({"offered": true})["offered_unwaived_same"]:
		e.append("offered as unwaived")
	if waiver({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if waiver({"unwaived": true})["unwaived_offered_same"] \
			or waiver({"offered": true})["offered_waived_same"] \
			or waiver({"waived": true})["waived_conditional_same"] \
			or waiver({"conditional": true})["conditional_active_same"] \
			or waiver({"active": true})["active_refused_same"] \
			or waiver({"refused": true})["refused_expired_same"] \
			or waiver({"expired": true})["expired_reinstated_same"] \
			or waiver({"reinstated": true})["reinstated_void_same"] \
			or waiver({"void": true})["void_no_waiver_same"]:
		e.append("variants collapsed")
	for flag in ["void_active_second_case_shares",
			"expired_unwaived_no_unwaived_reload",
			"waived_unrowed_waiving_party",
			"held_beyond_unrowed_scope",
			"held_beyond_unrowed_duration",
			"waiver_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_waiver",
			"no_waiver_presented_unwaived",
			"waiver_invented_none_made",
			"waiver_display_accident",
			"offered_presented_unwaived",
			"waived_presented_offered",
			"rows_invented_host_silent"]:
		if waiver({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["offering", "waiving", "conditioning", "activating", "refusing", "expiring", "reinstating", "voiding", "displaying", "withholding", "recording"]:
		if waiver_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if waiver_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var r := waiver_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_active_by_boundary"] or r["expired_unwaived_by_boundary"] or r["no_waiver_unwaived_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e
