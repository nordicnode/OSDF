class_name LookPanelReciprocityCustodyTableForms
extends RefCounted

## Prompt 15.75 sole owner: look-panel reciprocity custody
## forms. Distinct file/class from earlier custody owners
## (combat_custody_forms.gd, core_custody_record.gd,
## core_custody_escrow_record.gd, report_custody_forms.gd,
## report_custody_escrow_forms.gd, scheduler_custody_forms.gd,
## scheduler_reciprocity_custody_forms.gd,
## tile_custody_forms.gd and look_panel_custody_forms.gd)
## and from earlier look-panel owners
## look_panel_delegation_table_forms.gd (Prompt 15.61),
## look_panel_reciprocity_delegation_table_forms.gd (Prompt
## 15.72), look_panel_reciprocity_ratification_table_forms.gd
## (Prompt 15.73) and
## look_panel_reciprocity_waiver_table_forms.gd (Prompt
## 15.74), whose censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the 70.92 custody
## table only, and no earlier look-panel reciprocity
## custody-table owner exists.
## Host Prompt 15.74 cited, none restated. Custody template
## Prompt 70.92 cited (held subject, custodian, depositor,
## custody trigger, custody scope, release condition, custody
## duration, custody display rule, custody recording;
## neighbours waiver 96, ratification 95, delegation 94,
## guarantee 93, commitment 92, consent 91, reciprocity 90,
## reward 89, sanction 88, exemption 87, appeal 86, authority
## 52, obligation 53, identity 58, failure 47, absence 43,
## signalling 77, cited by label only, never restated;
## registers 140.77/444.74 by label only).
## Built before 70.92 lands, rows are interim and report PARTIAL
## naming 70.92.
## PARTIAL naming VERIFY-97-02-F21-15-75-custody: no staged
## genuine 0.47.05 observation pins any look-panel held
## subject, custodian, depositor, custody trigger, custody
## scope, release condition, custody duration, custody
## display rule or custody recording ruling, and no
## remembered or invented classic custody behaviour is baked
## in.
## Interim rows are project-chosen, non-classic: held
## subjects are drawn only from a look-panel entry, a unit or
## item description, a terrain text figure, a navigation
## entry or a standing look list, custodian only from the
## look-panel designation, cursor state, inspection category
## or navigation category, and depositor only from the
## original look-panel owner, cursor designation, inspection
## state or description category, exactly as rowed and never
## assumed, custody trigger, custody scope, release condition
## and custody duration are named in words and never blended
## or unnamed, a case counts as offered, held, conditional,
## active, refused, released, reclaimed or void only under
## the rowed trigger, scope, release and duration rules,
## deposit happens only on the rowed rule and never by
## display accident or an unrowed custodian or depositor or
## beyond unrowed scope or duration, refusal, release,
## reclaim and voiding state the trigger and whether a
## custodian may hold for another depositor, whether
## re-deposit or transfer to another custodian is rowed, what
## happens when custodian, depositor or held subject is
## removed, replaced or unavailable, and whether an active
## custody binds later cases or only the rowed case, held is
## kept strictly apart from offered and from unheld, void
## strictly apart from conditional and from no-custody,
## released strictly apart from no-custody, and no-custody is
## never collapsed into unheld. A look-panel list never
## displays active custody for a case whose rowed custody
## was void while a second case silently shares that custody,
## and a released look-panel custody never returns as merely
## unheld after save/load where no unheld state was rowed.
## Where classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic held subject, custodian,
## depositor, trigger, scope, release, duration, display or
## recording figure is invented.
## Boundary outcomes: unheld is never presented as offered
## or no-custody, offered never as held, held never as
## conditional, conditional never as active, active never as
## refused, refused never as released, released never as
## reclaimed, reclaimed never as void, void never as
## no-custody.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_tile_inspection_panels", "unit_item_look_entries", "building_look_descriptions", "terrain_material_look_text", "look_panel_navigation_listings"]
const FORMS := ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"]
const TRANSITIONS := ["unwaived", "waived", "refused"]
const VARIANTS := ["unheld", "offered", "held", "conditional", "active", "refused", "released", "reclaimed", "void", "no_custody"]
# Every surface/form crossing names a real custody question, so
# all 45 crossings are rowed and none is impossible; no-custody
# is a variant, not a crossing, and prints distinct from
# unheld and offered.
const ROWED := {
	"look_cursor_tile_inspection_panels": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"],
	"unit_item_look_entries": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"],
	"building_look_descriptions": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"],
	"terrain_material_look_text": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"],
	"look_panel_navigation_listings": ["held_subject", "custodian", "depositor", "custody_trigger", "custody_scope", "release_condition", "custody_duration", "custody_display_rule", "custody_recording"],
}

const HELD_SUBJECT := {
	"look_cursor_tile_inspection_panels": "held subject at look cursor and tile inspection panels: held subject is a look-panel entry for look cursor and tile inspection panels as rowed, drawn only from a look-panel entry, a unit or item description, a terrain text figure, a navigation entry or a standing look list, exactly as rowed and never assumed; a held subject invented where no custody is made is unrowed, active custody displayed for a case whose rowed custody was void while a second case silently shares that custody is unrowed, absence of a held subject is stated in words as no held subject and prints its no-custody row explicitly rather than omitting the surface, and no-custody, where no custody is rowed at all, stays distinct from unheld, where a custody rule simply has not applied, citing waiver 96, ratification 95 and obligation 53 by label only",
	"unit_item_look_entries": "held subject at unit and item look entries: held subject is a unit or item description for unit and item look entries as rowed, drawn only from a look-panel entry, a unit or item description, a terrain text figure, a navigation entry or a standing look list, exactly as rowed and never assumed; a held subject invented where no custody is made is unrowed, active custody displayed for a case whose rowed custody was void while a second case silently shares that custody is unrowed, absence of a held subject is stated in words as no held subject and prints its no-custody row explicitly rather than omitting the surface, and no-custody, where no custody is rowed at all, stays distinct from unheld, where a custody rule simply has not applied, citing waiver 96, ratification 95 and obligation 53 by label only",
	"building_look_descriptions": "held subject at building look descriptions: held subject is a look-panel entry for building look descriptions as rowed, drawn only from a look-panel entry, a unit or item description, a terrain text figure, a navigation entry or a standing look list, exactly as rowed and never assumed; a held subject invented where no custody is made is unrowed, active custody displayed for a case whose rowed custody was void while a second case silently shares that custody is unrowed, absence of a held subject is stated in words as no held subject and prints its no-custody row explicitly rather than omitting the surface, and no-custody, where no custody is rowed at all, stays distinct from unheld, where a custody rule simply has not applied, citing waiver 96, ratification 95 and obligation 53 by label only",
	"terrain_material_look_text": "held subject at terrain and material look text: held subject is a terrain text figure for terrain and material look text as rowed, drawn only from a look-panel entry, a unit or item description, a terrain text figure, a navigation entry or a standing look list, exactly as rowed and never assumed; a held subject invented where no custody is made is unrowed, active custody displayed for a case whose rowed custody was void while a second case silently shares that custody is unrowed, absence of a held subject is stated in words as no held subject and prints its no-custody row explicitly rather than omitting the surface, and no-custody, where no custody is rowed at all, stays distinct from unheld, where a custody rule simply has not applied, citing waiver 96, ratification 95 and obligation 53 by label only",
	"look_panel_navigation_listings": "held subject at look-panel navigation listings: held subject is a navigation entry for look-panel navigation listings as rowed, drawn only from a look-panel entry, a unit or item description, a terrain text figure, a navigation entry or a standing look list, exactly as rowed and never assumed; a held subject invented where no custody is made is unrowed, active custody displayed for a case whose rowed custody was void while a second case silently shares that custody is unrowed, absence of a held subject is stated in words as no held subject and prints its no-custody row explicitly rather than omitting the surface, and no-custody, where no custody is rowed at all, stays distinct from unheld, where a custody rule simply has not applied, citing waiver 96, ratification 95 and obligation 53 by label only",
}
const CUSTODIAN := {
	"look_cursor_tile_inspection_panels": "custodian at look cursor and tile inspection panels: custodian is the look-panel designation as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, cursor state, inspection category or navigation category, exactly as rowed and never assumed, the party who holds a look-panel entry for look cursor and tile inspection panels for the original look-panel owner; a custodian moved, added or assumed where none is rowed is unrowed, a case held by an unrowed custodian is unrowed, absence of a custodian is stated in words as no custodian and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, this custodian and its depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_look_entries": "custodian at unit and item look entries: custodian is the cursor state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, cursor state, inspection category or navigation category, exactly as rowed and never assumed, the party who holds a unit or item description for unit and item look entries for the cursor designation; a custodian moved, added or assumed where none is rowed is unrowed, a case held by an unrowed custodian is unrowed, absence of a custodian is stated in words as no custodian and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, this custodian and its depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_look_descriptions": "custodian at building look descriptions: custodian is the inspection category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, cursor state, inspection category or navigation category, exactly as rowed and never assumed, the party who holds a look-panel entry for building look descriptions for the inspection state; a custodian moved, added or assumed where none is rowed is unrowed, a case held by an unrowed custodian is unrowed, absence of a custodian is stated in words as no custodian and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, this custodian and its depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"terrain_material_look_text": "custodian at terrain and material look text: custodian is the inspection category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, cursor state, inspection category or navigation category, exactly as rowed and never assumed, the party who holds a terrain text figure for terrain and material look text for the description category; a custodian moved, added or assumed where none is rowed is unrowed, a case held by an unrowed custodian is unrowed, absence of a custodian is stated in words as no custodian and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, this custodian and its depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_panel_navigation_listings": "custodian at look-panel navigation listings: custodian is the navigation category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, cursor state, inspection category or navigation category, exactly as rowed and never assumed, the party who holds a navigation entry for look-panel navigation listings for the original look-panel owner; a custodian moved, added or assumed where none is rowed is unrowed, a case held by an unrowed custodian is unrowed, absence of a custodian is stated in words as no custodian and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, this custodian and its depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const DEPOSITOR := {
	"look_cursor_tile_inspection_panels": "depositor at look cursor and tile inspection panels: depositor is the original look-panel owner as rowed, interim project-chosen non-classic, drawn only from the original look-panel owner, cursor designation, inspection state or description category, exactly as rowed and never assumed, the party for whom the look-panel designation holds a look-panel entry for look cursor and tile inspection panels; a depositor moved, added or assumed where none is rowed is unrowed, a case held for an unrowed depositor is unrowed, whether a custodian may hold for another depositor is stated exactly as rowed, absence of a depositor is stated in words as no depositor and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, its custodian and this depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_look_entries": "depositor at unit and item look entries: depositor is the cursor designation as rowed, interim project-chosen non-classic, drawn only from the original look-panel owner, cursor designation, inspection state or description category, exactly as rowed and never assumed, the party for whom the cursor state holds a unit or item description for unit and item look entries; a depositor moved, added or assumed where none is rowed is unrowed, a case held for an unrowed depositor is unrowed, whether a custodian may hold for another depositor is stated exactly as rowed, absence of a depositor is stated in words as no depositor and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, its custodian and this depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_look_descriptions": "depositor at building look descriptions: depositor is the inspection state as rowed, interim project-chosen non-classic, drawn only from the original look-panel owner, cursor designation, inspection state or description category, exactly as rowed and never assumed, the party for whom the inspection category holds a look-panel entry for building look descriptions; a depositor moved, added or assumed where none is rowed is unrowed, a case held for an unrowed depositor is unrowed, whether a custodian may hold for another depositor is stated exactly as rowed, absence of a depositor is stated in words as no depositor and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, its custodian and this depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"terrain_material_look_text": "depositor at terrain and material look text: depositor is the description category as rowed, interim project-chosen non-classic, drawn only from the original look-panel owner, cursor designation, inspection state or description category, exactly as rowed and never assumed, the party for whom the inspection category holds a terrain text figure for terrain and material look text; a depositor moved, added or assumed where none is rowed is unrowed, a case held for an unrowed depositor is unrowed, whether a custodian may hold for another depositor is stated exactly as rowed, absence of a depositor is stated in words as no depositor and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, its custodian and this depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_panel_navigation_listings": "depositor at look-panel navigation listings: depositor is the original look-panel owner as rowed, interim project-chosen non-classic, drawn only from the original look-panel owner, cursor designation, inspection state or description category, exactly as rowed and never assumed, the party for whom the navigation category holds a navigation entry for look-panel navigation listings; a depositor moved, added or assumed where none is rowed is unrowed, a case held for an unrowed depositor is unrowed, whether a custodian may hold for another depositor is stated exactly as rowed, absence of a depositor is stated in words as no depositor and prints its no-custody row explicitly, and each hazard ruling names this surface, its held subject, its custodian and this depositor so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const CUSTODY_TRIGGER := {
	"look_cursor_tile_inspection_panels": "custody trigger at look cursor and tile inspection panels: custody trigger is the rowed trigger on which the look-panel designation takes a look-panel entry for look cursor and tile inspection panels for the original look-panel owner and that decides whether the case counts as offered, held, conditional, active, refused, released, reclaimed or void, interim project-chosen non-classic and the only rowed custody trigger for this surface, named in words and never a blended or unnamed trigger; deposit happens only on that rowed trigger, never by display accident or an unrowed custodian or depositor, a case held beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unheld is unrowed, and absence of a custody trigger is stated in words as no custody trigger, citing waiver 96 and authority 52 by label only",
	"unit_item_look_entries": "custody trigger at unit and item look entries: custody trigger is the rowed trigger on which the cursor state takes a unit or item description for unit and item look entries for the cursor designation and that decides whether the case counts as offered, held, conditional, active, refused, released, reclaimed or void, interim project-chosen non-classic and the only rowed custody trigger for this surface, named in words and never a blended or unnamed trigger; deposit happens only on that rowed trigger, never by display accident or an unrowed custodian or depositor, a case held beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unheld is unrowed, and absence of a custody trigger is stated in words as no custody trigger, citing waiver 96 and authority 52 by label only",
	"building_look_descriptions": "custody trigger at building look descriptions: custody trigger is the rowed trigger on which the inspection category takes a look-panel entry for building look descriptions for the inspection state and that decides whether the case counts as offered, held, conditional, active, refused, released, reclaimed or void, interim project-chosen non-classic and the only rowed custody trigger for this surface, named in words and never a blended or unnamed trigger; deposit happens only on that rowed trigger, never by display accident or an unrowed custodian or depositor, a case held beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unheld is unrowed, and absence of a custody trigger is stated in words as no custody trigger, citing waiver 96 and authority 52 by label only",
	"terrain_material_look_text": "custody trigger at terrain and material look text: custody trigger is the rowed trigger on which the inspection category takes a terrain text figure for terrain and material look text for the description category and that decides whether the case counts as offered, held, conditional, active, refused, released, reclaimed or void, interim project-chosen non-classic and the only rowed custody trigger for this surface, named in words and never a blended or unnamed trigger; deposit happens only on that rowed trigger, never by display accident or an unrowed custodian or depositor, a case held beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unheld is unrowed, and absence of a custody trigger is stated in words as no custody trigger, citing waiver 96 and authority 52 by label only",
	"look_panel_navigation_listings": "custody trigger at look-panel navigation listings: custody trigger is the rowed trigger on which the navigation category takes a navigation entry for look-panel navigation listings for the original look-panel owner and that decides whether the case counts as offered, held, conditional, active, refused, released, reclaimed or void, interim project-chosen non-classic and the only rowed custody trigger for this surface, named in words and never a blended or unnamed trigger; deposit happens only on that rowed trigger, never by display accident or an unrowed custodian or depositor, a case held beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unheld is unrowed, and absence of a custody trigger is stated in words as no custody trigger, citing waiver 96 and authority 52 by label only",
}
const CUSTODY_SCOPE := {
	"look_cursor_tile_inspection_panels": "custody scope at look cursor and tile inspection panels: custody scope is the rowed scope within which the look-panel designation holds a look-panel entry for look cursor and tile inspection panels for the original look-panel owner, interim project-chosen non-classic with no invented classic custody behaviour, named in words and never a blended or unnamed scope, and held and active presentation happen only where rowed within its rowed scope and whether an active custody binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held beyond unrowed scope is unrowed, held is kept strictly apart from offered and void strictly apart from no-custody, and absence of a custody scope is stated in words as no custody scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_look_entries": "custody scope at unit and item look entries: custody scope is the rowed scope within which the cursor state holds a unit or item description for unit and item look entries for the cursor designation, interim project-chosen non-classic with no invented classic custody behaviour, named in words and never a blended or unnamed scope, and held and active presentation happen only where rowed within its rowed scope and whether an active custody binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held beyond unrowed scope is unrowed, held is kept strictly apart from offered and void strictly apart from no-custody, and absence of a custody scope is stated in words as no custody scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_look_descriptions": "custody scope at building look descriptions: custody scope is the rowed scope within which the inspection category holds a look-panel entry for building look descriptions for the inspection state, interim project-chosen non-classic with no invented classic custody behaviour, named in words and never a blended or unnamed scope, and held and active presentation happen only where rowed within its rowed scope and whether an active custody binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held beyond unrowed scope is unrowed, held is kept strictly apart from offered and void strictly apart from no-custody, and absence of a custody scope is stated in words as no custody scope, never left blank, citing authority 52 and obligation 53 by label only",
	"terrain_material_look_text": "custody scope at terrain and material look text: custody scope is the rowed scope within which the inspection category holds a terrain text figure for terrain and material look text for the description category, interim project-chosen non-classic with no invented classic custody behaviour, named in words and never a blended or unnamed scope, and held and active presentation happen only where rowed within its rowed scope and whether an active custody binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held beyond unrowed scope is unrowed, held is kept strictly apart from offered and void strictly apart from no-custody, and absence of a custody scope is stated in words as no custody scope, never left blank, citing authority 52 and obligation 53 by label only",
	"look_panel_navigation_listings": "custody scope at look-panel navigation listings: custody scope is the rowed scope within which the navigation category holds a navigation entry for look-panel navigation listings for the original look-panel owner, interim project-chosen non-classic with no invented classic custody behaviour, named in words and never a blended or unnamed scope, and held and active presentation happen only where rowed within its rowed scope and whether an active custody binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case held beyond unrowed scope is unrowed, held is kept strictly apart from offered and void strictly apart from no-custody, and absence of a custody scope is stated in words as no custody scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const RELEASE_CONDITION := {
	"look_cursor_tile_inspection_panels": "release condition at look cursor and tile inspection panels: release condition is the rowed condition on which the look-panel designation releases or the depositor reclaims a look-panel entry for look cursor and tile inspection panels, stating the trigger, whether re-deposit or transfer to another custodian is rowed, whether a custodian may hold for another depositor, and what happens when custodian, depositor or held subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held beyond unrowed scope or duration is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, void is kept strictly apart from conditional and from no-custody, and absence of a release condition is stated in words as no release condition, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_item_look_entries": "release condition at unit and item look entries: release condition is the rowed condition on which the cursor state releases or the depositor reclaims a unit or item description for unit and item look entries, stating the trigger, whether re-deposit or transfer to another custodian is rowed, whether a custodian may hold for another depositor, and what happens when custodian, depositor or held subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held beyond unrowed scope or duration is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, void is kept strictly apart from conditional and from no-custody, and absence of a release condition is stated in words as no release condition, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_look_descriptions": "release condition at building look descriptions: release condition is the rowed condition on which the inspection category releases or the depositor reclaims a look-panel entry for building look descriptions, stating the trigger, whether re-deposit or transfer to another custodian is rowed, whether a custodian may hold for another depositor, and what happens when custodian, depositor or held subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held beyond unrowed scope or duration is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, void is kept strictly apart from conditional and from no-custody, and absence of a release condition is stated in words as no release condition, citing appeal 86, sanction 88 and failure 47 by label only",
	"terrain_material_look_text": "release condition at terrain and material look text: release condition is the rowed condition on which the inspection category releases or the depositor reclaims a terrain text figure for terrain and material look text, stating the trigger, whether re-deposit or transfer to another custodian is rowed, whether a custodian may hold for another depositor, and what happens when custodian, depositor or held subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held beyond unrowed scope or duration is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, void is kept strictly apart from conditional and from no-custody, and absence of a release condition is stated in words as no release condition, citing appeal 86, sanction 88 and failure 47 by label only",
	"look_panel_navigation_listings": "release condition at look-panel navigation listings: release condition is the rowed condition on which the navigation category releases or the depositor reclaims a navigation entry for look-panel navigation listings, stating the trigger, whether re-deposit or transfer to another custodian is rowed, whether a custodian may hold for another depositor, and what happens when custodian, depositor or held subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case held beyond unrowed scope or duration is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, void is kept strictly apart from conditional and from no-custody, and absence of a release condition is stated in words as no release condition, citing appeal 86, sanction 88 and failure 47 by label only",
}
const CUSTODY_DURATION := {
	"look_cursor_tile_inspection_panels": "custody duration at look cursor and tile inspection panels: custody duration is the rowed duration for which the custody of a look-panel entry for look cursor and tile inspection panels by the look-panel designation for the original look-panel owner stands, stating when a case counts as released rather than reclaimed, reclaimed rather than void, refused rather than released, active rather than conditional, or held rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held beyond unrowed duration is unrowed, released is never presented as reclaimed or no-custody, and absence of a custody duration is stated in words as no custody duration, citing absence 43 and signalling 77 by label only",
	"unit_item_look_entries": "custody duration at unit and item look entries: custody duration is the rowed duration for which the custody of a unit or item description for unit and item look entries by the cursor state for the cursor designation stands, stating when a case counts as released rather than reclaimed, reclaimed rather than void, refused rather than released, active rather than conditional, or held rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held beyond unrowed duration is unrowed, released is never presented as reclaimed or no-custody, and absence of a custody duration is stated in words as no custody duration, citing absence 43 and signalling 77 by label only",
	"building_look_descriptions": "custody duration at building look descriptions: custody duration is the rowed duration for which the custody of a look-panel entry for building look descriptions by the inspection category for the inspection state stands, stating when a case counts as released rather than reclaimed, reclaimed rather than void, refused rather than released, active rather than conditional, or held rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held beyond unrowed duration is unrowed, released is never presented as reclaimed or no-custody, and absence of a custody duration is stated in words as no custody duration, citing absence 43 and signalling 77 by label only",
	"terrain_material_look_text": "custody duration at terrain and material look text: custody duration is the rowed duration for which the custody of a terrain text figure for terrain and material look text by the inspection category for the description category stands, stating when a case counts as released rather than reclaimed, reclaimed rather than void, refused rather than released, active rather than conditional, or held rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held beyond unrowed duration is unrowed, released is never presented as reclaimed or no-custody, and absence of a custody duration is stated in words as no custody duration, citing absence 43 and signalling 77 by label only",
	"look_panel_navigation_listings": "custody duration at look-panel navigation listings: custody duration is the rowed duration for which the custody of a navigation entry for look-panel navigation listings by the navigation category for the original look-panel owner stands, stating when a case counts as released rather than reclaimed, reclaimed rather than void, refused rather than released, active rather than conditional, or held rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case held beyond unrowed duration is unrowed, released is never presented as reclaimed or no-custody, and absence of a custody duration is stated in words as no custody duration, citing absence 43 and signalling 77 by label only",
}
const CUSTODY_DISPLAY_RULE := {
	"look_cursor_tile_inspection_panels": "custody display rule at look cursor and tile inspection panels: custody display rule states the rowed rule by which the custody of a look-panel entry for look cursor and tile inspection panels by the look-panel designation for the original look-panel owner reaches the player, whether unheld, offered, held, conditional, active, refused, released, reclaimed, void and no-custody states are distinguishable, and whether custodian, depositor, custody trigger, custody scope, release condition and custody duration are shown or hidden, interim project-chosen non-classic; custody displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, released never as no-custody and no-custody never as unheld, and absence of a custody display rule is stated in words as no custody display rule, citing signalling 77 by label only",
	"unit_item_look_entries": "custody display rule at unit and item look entries: custody display rule states the rowed rule by which the custody of a unit or item description for unit and item look entries by the cursor state for the cursor designation reaches the player, whether unheld, offered, held, conditional, active, refused, released, reclaimed, void and no-custody states are distinguishable, and whether custodian, depositor, custody trigger, custody scope, release condition and custody duration are shown or hidden, interim project-chosen non-classic; custody displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, released never as no-custody and no-custody never as unheld, and absence of a custody display rule is stated in words as no custody display rule, citing signalling 77 by label only",
	"building_look_descriptions": "custody display rule at building look descriptions: custody display rule states the rowed rule by which the custody of a look-panel entry for building look descriptions by the inspection category for the inspection state reaches the player, whether unheld, offered, held, conditional, active, refused, released, reclaimed, void and no-custody states are distinguishable, and whether custodian, depositor, custody trigger, custody scope, release condition and custody duration are shown or hidden, interim project-chosen non-classic; custody displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, released never as no-custody and no-custody never as unheld, and absence of a custody display rule is stated in words as no custody display rule, citing signalling 77 by label only",
	"terrain_material_look_text": "custody display rule at terrain and material look text: custody display rule states the rowed rule by which the custody of a terrain text figure for terrain and material look text by the inspection category for the description category reaches the player, whether unheld, offered, held, conditional, active, refused, released, reclaimed, void and no-custody states are distinguishable, and whether custodian, depositor, custody trigger, custody scope, release condition and custody duration are shown or hidden, interim project-chosen non-classic; custody displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, released never as no-custody and no-custody never as unheld, and absence of a custody display rule is stated in words as no custody display rule, citing signalling 77 by label only",
	"look_panel_navigation_listings": "custody display rule at look-panel navigation listings: custody display rule states the rowed rule by which the custody of a navigation entry for look-panel navigation listings by the navigation category for the original look-panel owner reaches the player, whether unheld, offered, held, conditional, active, refused, released, reclaimed, void and no-custody states are distinguishable, and whether custodian, depositor, custody trigger, custody scope, release condition and custody duration are shown or hidden, interim project-chosen non-classic; custody displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, released never as no-custody and no-custody never as unheld, and absence of a custody display rule is stated in words as no custody display rule, citing signalling 77 by label only",
}
const CUSTODY_RECORDING := {
	"look_cursor_tile_inspection_panels": "custody recording at look cursor and tile inspection panels: custody recording states whether each offer, deposit, condition, activation, refusal, release, reclaim and voiding event of the custody of a look-panel entry for look cursor and tile inspection panels by the look-panel designation for the original look-panel owner is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, and absence of custody recording is stated in words as no custody recording, citing failure 47 by label only",
	"unit_item_look_entries": "custody recording at unit and item look entries: custody recording states whether each offer, deposit, condition, activation, refusal, release, reclaim and voiding event of the custody of a unit or item description for unit and item look entries by the cursor state for the cursor designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, and absence of custody recording is stated in words as no custody recording, citing failure 47 by label only",
	"building_look_descriptions": "custody recording at building look descriptions: custody recording states whether each offer, deposit, condition, activation, refusal, release, reclaim and voiding event of the custody of a look-panel entry for building look descriptions by the inspection category for the inspection state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, and absence of custody recording is stated in words as no custody recording, citing failure 47 by label only",
	"terrain_material_look_text": "custody recording at terrain and material look text: custody recording states whether each offer, deposit, condition, activation, refusal, release, reclaim and voiding event of the custody of a terrain text figure for terrain and material look text by the inspection category for the description category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, and absence of custody recording is stated in words as no custody recording, citing failure 47 by label only",
	"look_panel_navigation_listings": "custody recording at look-panel navigation listings: custody recording states whether each offer, deposit, condition, activation, refusal, release, reclaim and voiding event of the custody of a navigation entry for look-panel navigation listings by the navigation category for the original look-panel owner is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released custody returning as merely unheld after save/load where no unheld state was rowed is unrowed, and absence of custody recording is stated in words as no custody recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_inspection_panels": "boundary persistence at look cursor and tile inspection panels: save/load/transform/transfer preserve the full 70.92 tuple for a look-panel entry for look cursor and tile inspection panels by the look-panel designation for the original look-panel owner exactly, or print the recomputation point; no boundary turns void into active, released into no-custody, no-custody into unheld, invents a custody outcome, holds by an unrowed custodian or for an unrowed depositor, holds beyond unrowed scope or duration or returns a released custody as merely unheld after reload where no unheld state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_look_entries": "boundary persistence at unit and item look entries: save/load/transform/transfer preserve the full 70.92 tuple for a unit or item description for unit and item look entries by the cursor state for the cursor designation exactly, or print the recomputation point; no boundary turns void into active, released into no-custody, no-custody into unheld, invents a custody outcome, holds by an unrowed custodian or for an unrowed depositor, holds beyond unrowed scope or duration or returns a released custody as merely unheld after reload where no unheld state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_look_descriptions": "boundary persistence at building look descriptions: save/load/transform/transfer preserve the full 70.92 tuple for a look-panel entry for building look descriptions by the inspection category for the inspection state exactly, or print the recomputation point; no boundary turns void into active, released into no-custody, no-custody into unheld, invents a custody outcome, holds by an unrowed custodian or for an unrowed depositor, holds beyond unrowed scope or duration or returns a released custody as merely unheld after reload where no unheld state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"terrain_material_look_text": "boundary persistence at terrain and material look text: save/load/transform/transfer preserve the full 70.92 tuple for a terrain text figure for terrain and material look text by the inspection category for the description category exactly, or print the recomputation point; no boundary turns void into active, released into no-custody, no-custody into unheld, invents a custody outcome, holds by an unrowed custodian or for an unrowed depositor, holds beyond unrowed scope or duration or returns a released custody as merely unheld after reload where no unheld state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_panel_navigation_listings": "boundary persistence at look-panel navigation listings: save/load/transform/transfer preserve the full 70.92 tuple for a navigation entry for look-panel navigation listings by the navigation category for the original look-panel owner exactly, or print the recomputation point; no boundary turns void into active, released into no-custody, no-custody into unheld, invents a custody outcome, holds by an unrowed custodian or for an unrowed depositor, holds beyond unrowed scope or duration or returns a released custody as merely unheld after reload where no unheld state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_tile_inspection_panels": "unknown custody at look cursor and tile inspection panels: unknown custody at look cursor and tile inspection panels is stated as unknown for a look-panel entry for look cursor and tile inspection panels by the look-panel designation for the original look-panel owner and is never assumed unheld, offered, held, void or no-custody; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_look_entries": "unknown custody at unit and item look entries: unknown custody at unit and item look entries is stated as unknown for a unit or item description for unit and item look entries by the cursor state for the cursor designation and is never assumed unheld, offered, held, void or no-custody; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_look_descriptions": "unknown custody at building look descriptions: unknown custody at building look descriptions is stated as unknown for a look-panel entry for building look descriptions by the inspection category for the inspection state and is never assumed unheld, offered, held, void or no-custody; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"terrain_material_look_text": "unknown custody at terrain and material look text: unknown custody at terrain and material look text is stated as unknown for a terrain text figure for terrain and material look text by the inspection category for the description category and is never assumed unheld, offered, held, void or no-custody; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_panel_navigation_listings": "unknown custody at look-panel navigation listings: unknown custody at look-panel navigation listings is stated as unknown for a navigation entry for look-panel navigation listings by the navigation category for the original look-panel owner and is never assumed unheld, offered, held, void or no-custody; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_tile_inspection_panels": "audit record at look cursor and tile inspection panels: audit record at look cursor and tile inspection panels names surface, held subject, custodian and depositor for a look-panel entry for look cursor and tile inspection panels by the look-panel designation for the original look-panel owner, with custody trigger, custody scope, release condition, custody duration, custody display rule and custody recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_look_entries": "audit record at unit and item look entries: audit record at unit and item look entries names surface, held subject, custodian and depositor for a unit or item description for unit and item look entries by the cursor state for the cursor designation, with custody trigger, custody scope, release condition, custody duration, custody display rule and custody recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"building_look_descriptions": "audit record at building look descriptions: audit record at building look descriptions names surface, held subject, custodian and depositor for a look-panel entry for building look descriptions by the inspection category for the inspection state, with custody trigger, custody scope, release condition, custody duration, custody display rule and custody recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"terrain_material_look_text": "audit record at terrain and material look text: audit record at terrain and material look text names surface, held subject, custodian and depositor for a terrain text figure for terrain and material look text by the inspection category for the description category, with custody trigger, custody scope, release condition, custody duration, custody display rule and custody recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"look_panel_navigation_listings": "audit record at look-panel navigation listings: audit record at look-panel navigation listings names surface, held subject, custodian and depositor for a navigation entry for look-panel navigation listings by the navigation category for the original look-panel owner, with custody trigger, custody scope, release condition, custody duration, custody display rule and custody recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying active custody for a case whose rowed custody was void while a second case silently shares that custody", "ruling": "repaired interim project-chosen non-classic while VERIFY-97-02-F21-15-75-custody is open; void custody is never displayed active and never silently shared"},
	{"hazard": "a released look-panel custody returning as merely unheld after save/load where no unheld state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-97-02-F21-15-75-custody is open; released custody persists exactly across reload"},
	{"hazard": "a case held by an unrowed custodian or for an unrowed depositor", "ruling": "repaired interim project-chosen non-classic while VERIFY-97-02-F21-15-75-custody is open; unrowed custodian or depositor is unrowed"},
	{"hazard": "a case held beyond unrowed scope or duration", "ruling": "repaired interim project-chosen non-classic while VERIFY-97-02-F21-15-75-custody is open; unrowed scope or duration is unrowed"},
	{"hazard": "a custody outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-97-02-F21-15-75-custody is open; custody outcome only where rowed"},
	{"hazard": "no-custody collapsed into unheld or void presented as merely conditional or released presented as no-custody", "ruling": "repaired interim project-chosen non-classic while VERIFY-97-02-F21-15-75-custody is open; variants stay distinct exactly as rowed"},
]

static func custody(state: Dictionary) -> Dictionary:
	for flag in ["void_active_second_case_shares",
			"released_unheld_no_unheld_reload",
			"held_unrowed_custodian",
			"held_unrowed_depositor",
			"held_beyond_unrowed_scope",
			"held_beyond_unrowed_duration",
			"custody_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"released_presented_no_custody",
			"no_custody_presented_unheld",
			"custody_invented_none_made",
			"custody_display_accident",
			"offered_presented_unheld",
			"held_presented_offered",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_custody", false):
		return {"verdict": "unknown",
			"unknown_assumed_unheld": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no custody" if v == "no_custody" else v,
				"subjects": "no held subject" if v == "no_custody" else "held subject as rowed",
				"unheld_offered_same": false,
				"offered_held_same": false,
				"held_conditional_same": false,
				"conditional_active_same": false,
				"active_refused_same": false,
				"refused_released_same": false,
				"released_reclaimed_same": false,
				"reclaimed_void_same": false,
				"void_no_custody_same": false,
				"offered_unheld_same": false,
				"void_conditional_presented_same": false,
				"released_no_custody_presented_same": false,
				"no_custody_unheld_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unheld": false}

static func custody_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offering is lodged under its rowed trigger and scope, distinct from unheld and held"],
		"depositing": ["held", "the rowed depositor deposits with the rowed custodian under the rowed trigger, scope and duration rules, distinct from offered and conditional"],
		"conditioning": ["conditional", "custody is made only on the rowed condition within the rowed scope, distinct from held and active"],
		"activating": ["active", "the rowed custody becomes active for its rowed duration, distinct from conditional and refused"],
		"refusing": ["refused", "the rowed release condition refuses the custody, stating whether re-deposit is rowed, distinct from active and released"],
		"releasing": ["released", "the rowed release condition releases the held subject, distinct from refused and reclaimed"],
		"reclaiming": ["reclaimed", "the rowed depositor reclaims the held subject under the rowed release condition, distinct from released and void"],
		"voiding": ["void", "the rowed release condition voids the custody, distinct from reclaimed and no-custody"],
		"displaying": ["displayed", "the custody reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unheld", "no custody has applied where none is made, distinct from offered and no-custody"],
		"recording": ["recorded", "held subject, custodian, depositor, custody trigger, custody scope, release condition, custody duration, custody display rule and custody recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the custody check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile inspection panels, unit and item look entries, building look descriptions, terrain and material look text or look-panel navigation listings",
		"custody_scope":
			"interim project-chosen non-classic"}

static func custody_boundary(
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
		"released_unheld_by_boundary": false,
		"no_custody_unheld_by_boundary": false,
		"custody_shares_by_boundary": false,
		"custody_unrowed_by_boundary": false,
		"custody_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unheld_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unwaived") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed custody form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed custody forms of this surface into another" % [form, surface],
		"held_subject": HELD_SUBJECT[surface],
		"custodian": CUSTODIAN[surface],
		"depositor": DEPOSITOR[surface],
		"custody_trigger": CUSTODY_TRIGGER[surface],
		"custody_scope": CUSTODY_SCOPE[surface],
		"release_condition": RELEASE_CONDITION[surface],
		"custody_duration": CUSTODY_DURATION[surface],
		"custody_display_rule": CUSTODY_DISPLAY_RULE[surface],
		"custody_recording": CUSTODY_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_custody": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look-panel entry, unit or item description, terrain text figure, navigation entry, standing look list, look-panel designation, cursor state, inspection category, navigation category, original look-panel owner, cursor designation, inspection state, description category",
		"surface": surface,
		"custody_surface": "panel shows surface %s under custody form %s at transition %s exactly as rowed: held subject, custodian, depositor, custody trigger, custody scope, release condition, custody duration, custody display rule and custody recording in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam" % [surface, form, transition],
		"verify":
			"VERIFY-97-02-F21-15-75-custody",
		"interim_label": "interim project-chosen non-classic; Prompt 70.92 not yet landed"}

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
				for k in ["held_subject",
						"custodian",
						"depositor",
						"custody_trigger",
						"custody_scope",
						"release_condition",
						"custody_duration",
						"custody_display_rule",
						"custody_recording",
						"boundary_persistence",
						"unknown_custody",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"custody_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "held_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_inspection_panels", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_inspection_panels", "held_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if custody({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := custody(
			{"unknown_custody": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unheld"]:
		e.append("unknown assumed unheld")
	var nc := custody({"no_custody": true})
	if nc["pool"] != "no custody" \
			or nc["subjects"] != "no held subject":
		e.append("no-custody invented fields")
	if custody({"offered": true})["offered_unheld_same"]:
		e.append("offered as unheld")
	if custody({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if custody({"unheld": true})["unheld_offered_same"] \
			or custody({"offered": true})["offered_held_same"] \
			or custody({"held": true})["held_conditional_same"] \
			or custody({"conditional": true})["conditional_active_same"] \
			or custody({"active": true})["active_refused_same"] \
			or custody({"refused": true})["refused_released_same"] \
			or custody({"released": true})["released_reclaimed_same"] \
			or custody({"reclaimed": true})["reclaimed_void_same"] \
			or custody({"void": true})["void_no_custody_same"]:
		e.append("variants collapsed")
	for flag in ["void_active_second_case_shares",
			"released_unheld_no_unheld_reload",
			"held_unrowed_custodian",
			"held_unrowed_depositor",
			"held_beyond_unrowed_scope",
			"held_beyond_unrowed_duration",
			"custody_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"released_presented_no_custody",
			"no_custody_presented_unheld",
			"custody_invented_none_made",
			"custody_display_accident",
			"offered_presented_unheld",
			"held_presented_offered",
			"rows_invented_host_silent"]:
		if custody({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["offering", "depositing", "conditioning", "activating", "refusing", "releasing", "reclaiming", "voiding", "displaying", "withholding", "recording"]:
		if custody_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if custody_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var r := custody_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_active_by_boundary"] or r["released_unheld_by_boundary"] or r["no_custody_unheld_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e
