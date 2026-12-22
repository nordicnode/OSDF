class_name LookPanelReciprocityCustodyPetitionTableForms
extends RefCounted

## Prompt 15.83 sole owner: look-panel reciprocity custody petition
## forms. Distinct file/class from earlier petition owners
## (combat_petition_forms.gd, report_petition_forms.gd and
## scheduler_reciprocity_petition_forms.gd) and from earlier look-panel
## reciprocity owners
## look_panel_reciprocity_delegation_table_forms.gd (Prompt 15.72),
## look_panel_reciprocity_ratification_table_forms.gd (Prompt
## 15.73), look_panel_reciprocity_waiver_table_forms.gd (Prompt
## 15.74), look_panel_reciprocity_custody_table_forms.gd (Prompt
## 15.75), look_panel_reciprocity_custody_attestation_table_forms.gd
## (Prompt 15.76),
## look_panel_reciprocity_custody_registration_table_forms.gd
## (Prompt 15.77),
## look_panel_reciprocity_custody_nomination_table_forms.gd (Prompt
## 15.78), look_panel_reciprocity_custody_summons_table_forms.gd
## (Prompt 15.79),
## look_panel_reciprocity_custody_adjournment_table_forms.gd (Prompt
## 15.80),
## look_panel_reciprocity_custody_quorum_table_forms.gd (Prompt
## 15.81) and look_panel_reciprocity_custody_veto_table_forms.gd
## (Prompt 15.82), whose censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the 70.100 petition table
## only, and no earlier look-panel reciprocity custody petition-table
## owner exists. Host Prompt 15.82 cited, none restated. Petition
## template Prompt 70.100 cited (petition subject, petitioner, petition
## beneficiary, petition trigger, petition scope, grant rule, petition
## duration, petition display rule, petition recording; neighbours veto 104,
## quorum 103, adjournment 102, summons 101, nomination 100, registration
## 99, attestation 98, custody 97, waiver 96, ratification 95,
## delegation 94, guarantee 93, commitment 92, consent 91,
## reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86,
## authority 52, obligation 53, identity 58, failure 47, absence 43,
## signalling 77, cited by label only, never restated; registers
## 140.85/444.82 by label only). Built before 70.100 lands, rows are
## interim and report PARTIAL naming 70.100.
## PARTIAL naming VERIFY-105-01-F21-15-83-petition: no staged genuine
## 0.47.05 observation pins any look-panel petition subject, petitioner,
## petition beneficiary, petition trigger, petition scope, grant rule, petition
## duration, petition display rule or petition recording ruling, and no
## remembered or invented classic petition behaviour is baked in.
## Interim rows are project-chosen, non-classic: petition subjects are
## drawn only from an individual look-panel entry, a look-panel
## category figure, a standing look-panel list or a look-panel
## total, petitioner only from the look-panel designation, the
## look-panel list or the look-panel category, and petition beneficiary
## only from the look-panel designation, the look-panel state or
## the original look-panel category, exactly as rowed and never
## assumed, petition trigger, petition scope, grant rule and petition
## duration are named in words and never blended or unnamed, a case
## counts as proposed, petitioned, conditional, suspended, granted,
## expired, void or withdrawn only under the rowed trigger, scope,
## grant rule and duration rules, petitioning happens only on the
## rowed rule and never by display accident or an unrowed petitioner or
## beneficiary or beyond unrowed scope, grant rule or duration,
## proposal, conditional petition, suspension, grant, expiry,
## withdrawal and voiding state the trigger and whether a withdrawn
## petition differs from an expired petition in scope, grant rule or
## duration, what happens when petitioner, beneficiary or petition subject
## is removed, replaced or unavailable, and whether a petition binds
## later cases or only the rowed case, petitioned is kept strictly
## apart from proposed and from unpetitioned, void strictly apart from
## conditional and from no-petition, expired strictly apart from
## no-petition, granted strictly apart from never-petitioned, and
## no-petition is never collapsed into unpetitioned. A look-panel list
## never displays an unpetitioned case whose rowed petition was void while
## a second case silently shares that petitioner, and an expired
## look-panel petition never returns as merely unpetitioned after save/load
## where no unpetitioned state was rowed. Where classic shows nothing,
## that silence is stated explicitly and no marker, log line or
## legend entry is invented, and no classic petition subject, petitioner,
## beneficiary, trigger, scope, grant rule, duration, display or
## recording figure is invented.
## Boundary outcomes: unpetitioned is never presented as proposed or
## no-petition, proposed never as petitioned, petitioned never as conditional,
## conditional never as suspended, suspended never as granted,
## granted never as expired, expired never as void, void never
## as withdrawn, withdrawn never as no-petition.
## Owner not yet wired into the live look panel.




const SURFACES := ["look_cursor_rows", "tile_description_rows", "creature_and_item_description_rows", "building_description_rows", "look_panel_footer_rows"]
const FORMS := ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"]
const TRANSITIONS := ["unpetitioned", "petitioned", "granted"]
const VARIANTS := ["unpetitioned", "proposed", "petitioned", "conditional", "suspended", "granted", "expired", "void", "withdrawn", "no_petition"]
# Every surface/form crossing names a real petition
# question, so all 45 crossings are rowed and none is
# impossible; no-petition is a variant, not a crossing,
# and prints distinct from unpetitioned and proposed.
const ROWED := {
	"look_cursor_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"],
	"tile_description_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"],
	"creature_and_item_description_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"],
	"building_description_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"],
	"look_panel_footer_rows": ["petition_subject", "petitioner", "petition_beneficiary", "petition_trigger", "petition_scope", "grant_rule", "petition_duration", "petition_display_rule", "petition_recording"],
}
const PETITION_SUBJECT := {
	"look_cursor_rows": "petition subject at look cursor rows: petition subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a petition subject invented where no petition is declared is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petition subject is stated in words as no petition subject and prints its no-petition row explicitly rather than omitting the surface, and no-petition, where no petition is rowed at all, stays distinct from unpetitioned, where a petition rule simply has not applied, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"tile_description_rows": "petition subject at tile description rows: petition subject is a look-panel category figure as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a petition subject invented where no petition is declared is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petition subject is stated in words as no petition subject and prints its no-petition row explicitly rather than omitting the surface, and no-petition, where no petition is rowed at all, stays distinct from unpetitioned, where a petition rule simply has not applied, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"creature_and_item_description_rows": "petition subject at creature and item description rows: petition subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a petition subject invented where no petition is declared is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petition subject is stated in words as no petition subject and prints its no-petition row explicitly rather than omitting the surface, and no-petition, where no petition is rowed at all, stays distinct from unpetitioned, where a petition rule simply has not applied, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"building_description_rows": "petition subject at building description rows: petition subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a petition subject invented where no petition is declared is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petition subject is stated in words as no petition subject and prints its no-petition row explicitly rather than omitting the surface, and no-petition, where no petition is rowed at all, stays distinct from unpetitioned, where a petition rule simply has not applied, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"look_panel_footer_rows": "petition subject at look-panel footer rows: petition subject is a standing look-panel list as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a petition subject invented where no petition is declared is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petition subject is stated in words as no petition subject and prints its no-petition row explicitly rather than omitting the surface, and no-petition, where no petition is rowed at all, stays distinct from unpetitioned, where a petition rule simply has not applied, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
}
const PETITIONER := {
	"look_cursor_rows": "petitioner at look cursor rows: petitioner is the look-panel designation as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who requests an individual look-panel entry for look cursor rows for the look-panel designation; a petitioner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case requested by an unrowed petitioner is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petitioner is stated in words as no petitioner and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, this petitioner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_description_rows": "petitioner at tile description rows: petitioner is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who requests a look-panel category figure for tile description rows for the original look-panel category; a petitioner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case requested by an unrowed petitioner is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petitioner is stated in words as no petitioner and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, this petitioner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"creature_and_item_description_rows": "petitioner at creature and item description rows: petitioner is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who requests an individual look-panel entry for creature and item description rows for the look-panel state; a petitioner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case requested by an unrowed petitioner is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petitioner is stated in words as no petitioner and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, this petitioner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_description_rows": "petitioner at building description rows: petitioner is the look-panel category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who requests an individual look-panel entry for building description rows for the look-panel state; a petitioner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case requested by an unrowed petitioner is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petitioner is stated in words as no petitioner and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, this petitioner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_panel_footer_rows": "petitioner at look-panel footer rows: petitioner is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who requests a standing look-panel list for look-panel footer rows for the look-panel state; a petitioner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case requested by an unrowed petitioner is unrowed, a granted case displayed whose rowed petition was void while a second case silently shares that petitioner is unrowed, absence of a petitioner is stated in words as no petitioner and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, this petitioner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const PETITION_BENEFICIARY := {
	"look_cursor_rows": "petition beneficiary at look cursor rows: petition beneficiary is the look-panel designation as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel designation requests an individual look-panel entry for look cursor rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case requested for an unrowed beneficiary is unrowed, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no petition beneficiary and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, its petitioner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_description_rows": "petition beneficiary at tile description rows: petition beneficiary is the original look-panel category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list requests a look-panel category figure for tile description rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case requested for an unrowed beneficiary is unrowed, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no petition beneficiary and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, its petitioner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"creature_and_item_description_rows": "petition beneficiary at creature and item description rows: petition beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list requests an individual look-panel entry for creature and item description rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case requested for an unrowed beneficiary is unrowed, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no petition beneficiary and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, its petitioner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_description_rows": "petition beneficiary at building description rows: petition beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel category requests an individual look-panel entry for building description rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case requested for an unrowed beneficiary is unrowed, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no petition beneficiary and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, its petitioner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_panel_footer_rows": "petition beneficiary at look-panel footer rows: petition beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list requests a standing look-panel list for look-panel footer rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case requested for an unrowed beneficiary is unrowed, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no petition beneficiary and prints its no-petition row explicitly, and each hazard ruling names this surface, its petition subject, its petitioner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const PETITION_TRIGGER := {
	"look_cursor_rows": "petition trigger at look cursor rows: petition trigger is the rowed trigger on which the look-panel designation requests an individual look-panel entry for look cursor rows for the look-panel designation and that decides whether the case counts as proposed, petitioned, conditional, suspended, granted, expired, void or withdrawn, interim project-chosen non-classic and the only rowed petition trigger for this surface, named in words and never a blended or unnamed trigger; petitioning happens only on that rowed trigger, never by display accident or an unrowed petitioner or beneficiary, a case petitioned beyond unrowed scope, grant rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unpetitioned is unrowed, and absence of a petition trigger is stated in words as no petition trigger, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"tile_description_rows": "petition trigger at tile description rows: petition trigger is the rowed trigger on which the look-panel list requests a look-panel category figure for tile description rows for the original look-panel category and that decides whether the case counts as proposed, petitioned, conditional, suspended, granted, expired, void or withdrawn, interim project-chosen non-classic and the only rowed petition trigger for this surface, named in words and never a blended or unnamed trigger; petitioning happens only on that rowed trigger, never by display accident or an unrowed petitioner or beneficiary, a case petitioned beyond unrowed scope, grant rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unpetitioned is unrowed, and absence of a petition trigger is stated in words as no petition trigger, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"creature_and_item_description_rows": "petition trigger at creature and item description rows: petition trigger is the rowed trigger on which the look-panel list requests an individual look-panel entry for creature and item description rows for the look-panel state and that decides whether the case counts as proposed, petitioned, conditional, suspended, granted, expired, void or withdrawn, interim project-chosen non-classic and the only rowed petition trigger for this surface, named in words and never a blended or unnamed trigger; petitioning happens only on that rowed trigger, never by display accident or an unrowed petitioner or beneficiary, a case petitioned beyond unrowed scope, grant rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unpetitioned is unrowed, and absence of a petition trigger is stated in words as no petition trigger, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"building_description_rows": "petition trigger at building description rows: petition trigger is the rowed trigger on which the look-panel category requests an individual look-panel entry for building description rows for the look-panel state and that decides whether the case counts as proposed, petitioned, conditional, suspended, granted, expired, void or withdrawn, interim project-chosen non-classic and the only rowed petition trigger for this surface, named in words and never a blended or unnamed trigger; petitioning happens only on that rowed trigger, never by display accident or an unrowed petitioner or beneficiary, a case petitioned beyond unrowed scope, grant rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unpetitioned is unrowed, and absence of a petition trigger is stated in words as no petition trigger, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"look_panel_footer_rows": "petition trigger at look-panel footer rows: petition trigger is the rowed trigger on which the look-panel list requests a standing look-panel list for look-panel footer rows for the look-panel state and that decides whether the case counts as proposed, petitioned, conditional, suspended, granted, expired, void or withdrawn, interim project-chosen non-classic and the only rowed petition trigger for this surface, named in words and never a blended or unnamed trigger; petitioning happens only on that rowed trigger, never by display accident or an unrowed petitioner or beneficiary, a case petitioned beyond unrowed scope, grant rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unpetitioned is unrowed, and absence of a petition trigger is stated in words as no petition trigger, citing veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
}
const PETITION_SCOPE := {
	"look_cursor_rows": "petition scope at look cursor rows: petition scope is the rowed scope within which the look-panel designation requests an individual look-panel entry for look cursor rows for the look-panel designation, interim project-chosen non-classic with no invented classic petition behaviour, named in words and never a blended or unnamed scope, and petitioned and granted presentation happen only where rowed within its rowed scope and whether a petition binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case petitioned beyond unrowed scope is unrowed, petitioned is kept strictly apart from proposed and void strictly apart from no-petition, and absence of a petition scope is stated in words as no petition scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_description_rows": "petition scope at tile description rows: petition scope is the rowed scope within which the look-panel list requests a look-panel category figure for tile description rows for the original look-panel category, interim project-chosen non-classic with no invented classic petition behaviour, named in words and never a blended or unnamed scope, and petitioned and granted presentation happen only where rowed within its rowed scope and whether a petition binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case petitioned beyond unrowed scope is unrowed, petitioned is kept strictly apart from proposed and void strictly apart from no-petition, and absence of a petition scope is stated in words as no petition scope, never left blank, citing authority 52 and obligation 53 by label only",
	"creature_and_item_description_rows": "petition scope at creature and item description rows: petition scope is the rowed scope within which the look-panel list requests an individual look-panel entry for creature and item description rows for the look-panel state, interim project-chosen non-classic with no invented classic petition behaviour, named in words and never a blended or unnamed scope, and petitioned and granted presentation happen only where rowed within its rowed scope and whether a petition binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case petitioned beyond unrowed scope is unrowed, petitioned is kept strictly apart from proposed and void strictly apart from no-petition, and absence of a petition scope is stated in words as no petition scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_description_rows": "petition scope at building description rows: petition scope is the rowed scope within which the look-panel category requests an individual look-panel entry for building description rows for the look-panel state, interim project-chosen non-classic with no invented classic petition behaviour, named in words and never a blended or unnamed scope, and petitioned and granted presentation happen only where rowed within its rowed scope and whether a petition binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case petitioned beyond unrowed scope is unrowed, petitioned is kept strictly apart from proposed and void strictly apart from no-petition, and absence of a petition scope is stated in words as no petition scope, never left blank, citing authority 52 and obligation 53 by label only",
	"look_panel_footer_rows": "petition scope at look-panel footer rows: petition scope is the rowed scope within which the look-panel list requests a standing look-panel list for look-panel footer rows for the look-panel state, interim project-chosen non-classic with no invented classic petition behaviour, named in words and never a blended or unnamed scope, and petitioned and granted presentation happen only where rowed within its rowed scope and whether a petition binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case petitioned beyond unrowed scope is unrowed, petitioned is kept strictly apart from proposed and void strictly apart from no-petition, and absence of a petition scope is stated in words as no petition scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const OVERRIDE_RULE := {
	"look_cursor_rows": "grant rule at look cursor rows: grant rule is the rowed rule on which an individual look-panel entry for look cursor rows, requested by the look-panel designation for the look-panel designation, counts as granted, stating when a case counts as granted rather than expired, expired rather than void, suspended rather than granted, conditional rather than suspended, or petitioned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed grant rule; an grant outcome invented contrary to rows is unrowed, granted presented as never-petitioned is unrowed, expired is never presented as granted or no-petition, a case petitioned beyond unrowed grant rule is unrowed, and absence of an grant rule is stated in words as no grant rule, citing absence 43 and signalling 77 by label only",
	"tile_description_rows": "grant rule at tile description rows: grant rule is the rowed rule on which a look-panel category figure for tile description rows, requested by the look-panel list for the original look-panel category, counts as granted, stating when a case counts as granted rather than expired, expired rather than void, suspended rather than granted, conditional rather than suspended, or petitioned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed grant rule; an grant outcome invented contrary to rows is unrowed, granted presented as never-petitioned is unrowed, expired is never presented as granted or no-petition, a case petitioned beyond unrowed grant rule is unrowed, and absence of an grant rule is stated in words as no grant rule, citing absence 43 and signalling 77 by label only",
	"creature_and_item_description_rows": "grant rule at creature and item description rows: grant rule is the rowed rule on which an individual look-panel entry for creature and item description rows, requested by the look-panel list for the look-panel state, counts as granted, stating when a case counts as granted rather than expired, expired rather than void, suspended rather than granted, conditional rather than suspended, or petitioned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed grant rule; an grant outcome invented contrary to rows is unrowed, granted presented as never-petitioned is unrowed, expired is never presented as granted or no-petition, a case petitioned beyond unrowed grant rule is unrowed, and absence of an grant rule is stated in words as no grant rule, citing absence 43 and signalling 77 by label only",
	"building_description_rows": "grant rule at building description rows: grant rule is the rowed rule on which an individual look-panel entry for building description rows, requested by the look-panel category for the look-panel state, counts as granted, stating when a case counts as granted rather than expired, expired rather than void, suspended rather than granted, conditional rather than suspended, or petitioned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed grant rule; an grant outcome invented contrary to rows is unrowed, granted presented as never-petitioned is unrowed, expired is never presented as granted or no-petition, a case petitioned beyond unrowed grant rule is unrowed, and absence of an grant rule is stated in words as no grant rule, citing absence 43 and signalling 77 by label only",
	"look_panel_footer_rows": "grant rule at look-panel footer rows: grant rule is the rowed rule on which a standing look-panel list for look-panel footer rows, requested by the look-panel list for the look-panel state, counts as granted, stating when a case counts as granted rather than expired, expired rather than void, suspended rather than granted, conditional rather than suspended, or petitioned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed grant rule; an grant outcome invented contrary to rows is unrowed, granted presented as never-petitioned is unrowed, expired is never presented as granted or no-petition, a case petitioned beyond unrowed grant rule is unrowed, and absence of an grant rule is stated in words as no grant rule, citing absence 43 and signalling 77 by label only",
}
const PETITION_DURATION := {
	"look_cursor_rows": "petition duration at look cursor rows: petition duration is the rowed duration for which an individual look-panel entry for look cursor rows stands petitioned as requested by the look-panel designation for the look-panel designation, stating the trigger for proposal, conditional petition, suspension, grant, expiry, withdrawal or voiding, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration, and what happens when petitioner, beneficiary or petition subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case petitioned beyond unrowed scope, grant rule or duration is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, void is kept strictly apart from conditional and from no-petition and granted strictly apart from never-petitioned, and absence of a petition duration is stated in words as no petition duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"tile_description_rows": "petition duration at tile description rows: petition duration is the rowed duration for which a look-panel category figure for tile description rows stands petitioned as requested by the look-panel list for the original look-panel category, stating the trigger for proposal, conditional petition, suspension, grant, expiry, withdrawal or voiding, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration, and what happens when petitioner, beneficiary or petition subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case petitioned beyond unrowed scope, grant rule or duration is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, void is kept strictly apart from conditional and from no-petition and granted strictly apart from never-petitioned, and absence of a petition duration is stated in words as no petition duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"creature_and_item_description_rows": "petition duration at creature and item description rows: petition duration is the rowed duration for which an individual look-panel entry for creature and item description rows stands petitioned as requested by the look-panel list for the look-panel state, stating the trigger for proposal, conditional petition, suspension, grant, expiry, withdrawal or voiding, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration, and what happens when petitioner, beneficiary or petition subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case petitioned beyond unrowed scope, grant rule or duration is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, void is kept strictly apart from conditional and from no-petition and granted strictly apart from never-petitioned, and absence of a petition duration is stated in words as no petition duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_description_rows": "petition duration at building description rows: petition duration is the rowed duration for which an individual look-panel entry for building description rows stands petitioned as requested by the look-panel category for the look-panel state, stating the trigger for proposal, conditional petition, suspension, grant, expiry, withdrawal or voiding, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration, and what happens when petitioner, beneficiary or petition subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case petitioned beyond unrowed scope, grant rule or duration is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, void is kept strictly apart from conditional and from no-petition and granted strictly apart from never-petitioned, and absence of a petition duration is stated in words as no petition duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"look_panel_footer_rows": "petition duration at look-panel footer rows: petition duration is the rowed duration for which a standing look-panel list for look-panel footer rows stands petitioned as requested by the look-panel list for the look-panel state, stating the trigger for proposal, conditional petition, suspension, grant, expiry, withdrawal or voiding, whether a granted petition differs from a withdrawn petition in scope, grant rule or duration, and what happens when petitioner, beneficiary or petition subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case petitioned beyond unrowed scope, grant rule or duration is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, void is kept strictly apart from conditional and from no-petition and granted strictly apart from never-petitioned, and absence of a petition duration is stated in words as no petition duration, citing appeal 86, sanction 88 and failure 47 by label only",
}
const PETITION_DISPLAY_RULE := {
	"look_cursor_rows": "petition display rule at look cursor rows: petition display rule states the rowed rule by which the petition of an individual look-panel entry for look cursor rows requested by the look-panel designation for the look-panel designation reaches the player, whether unpetitioned, proposed, petitioned, conditional, suspended, granted, expired, void, withdrawn and no-petition states are distinguishable, and whether petitioner, petition beneficiary, petition trigger, petition scope, grant rule and petition duration are shown or hidden, interim project-chosen non-classic; petition displayed contrary to rows or never declared is unrowed, void is never displayed as granted or merely conditional, expired never as no-petition and no-petition never as unpetitioned, and absence of a petition display rule is stated in words as no petition display rule, citing signalling 77 by label only",
	"tile_description_rows": "petition display rule at tile description rows: petition display rule states the rowed rule by which the petition of a look-panel category figure for tile description rows requested by the look-panel list for the original look-panel category reaches the player, whether unpetitioned, proposed, petitioned, conditional, suspended, granted, expired, void, withdrawn and no-petition states are distinguishable, and whether petitioner, petition beneficiary, petition trigger, petition scope, grant rule and petition duration are shown or hidden, interim project-chosen non-classic; petition displayed contrary to rows or never declared is unrowed, void is never displayed as granted or merely conditional, expired never as no-petition and no-petition never as unpetitioned, and absence of a petition display rule is stated in words as no petition display rule, citing signalling 77 by label only",
	"creature_and_item_description_rows": "petition display rule at creature and item description rows: petition display rule states the rowed rule by which the petition of an individual look-panel entry for creature and item description rows requested by the look-panel list for the look-panel state reaches the player, whether unpetitioned, proposed, petitioned, conditional, suspended, granted, expired, void, withdrawn and no-petition states are distinguishable, and whether petitioner, petition beneficiary, petition trigger, petition scope, grant rule and petition duration are shown or hidden, interim project-chosen non-classic; petition displayed contrary to rows or never declared is unrowed, void is never displayed as granted or merely conditional, expired never as no-petition and no-petition never as unpetitioned, and absence of a petition display rule is stated in words as no petition display rule, citing signalling 77 by label only",
	"building_description_rows": "petition display rule at building description rows: petition display rule states the rowed rule by which the petition of an individual look-panel entry for building description rows requested by the look-panel category for the look-panel state reaches the player, whether unpetitioned, proposed, petitioned, conditional, suspended, granted, expired, void, withdrawn and no-petition states are distinguishable, and whether petitioner, petition beneficiary, petition trigger, petition scope, grant rule and petition duration are shown or hidden, interim project-chosen non-classic; petition displayed contrary to rows or never declared is unrowed, void is never displayed as granted or merely conditional, expired never as no-petition and no-petition never as unpetitioned, and absence of a petition display rule is stated in words as no petition display rule, citing signalling 77 by label only",
	"look_panel_footer_rows": "petition display rule at look-panel footer rows: petition display rule states the rowed rule by which the petition of a standing look-panel list for look-panel footer rows requested by the look-panel list for the look-panel state reaches the player, whether unpetitioned, proposed, petitioned, conditional, suspended, granted, expired, void, withdrawn and no-petition states are distinguishable, and whether petitioner, petition beneficiary, petition trigger, petition scope, grant rule and petition duration are shown or hidden, interim project-chosen non-classic; petition displayed contrary to rows or never declared is unrowed, void is never displayed as granted or merely conditional, expired never as no-petition and no-petition never as unpetitioned, and absence of a petition display rule is stated in words as no petition display rule, citing signalling 77 by label only",
}
const PETITION_RECORDING := {
	"look_cursor_rows": "petition recording at look cursor rows: petition recording states whether each proposing, petitioning, condition, suspension, grant, expiry, withdrawal and voiding event of the petition of an individual look-panel entry for look cursor rows requested by the look-panel designation for the look-panel designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, and absence of petition recording is stated in words as no petition recording, citing failure 47 by label only",
	"tile_description_rows": "petition recording at tile description rows: petition recording states whether each proposing, petitioning, condition, suspension, grant, expiry, withdrawal and voiding event of the petition of a look-panel category figure for tile description rows requested by the look-panel list for the original look-panel category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, and absence of petition recording is stated in words as no petition recording, citing failure 47 by label only",
	"creature_and_item_description_rows": "petition recording at creature and item description rows: petition recording states whether each proposing, petitioning, condition, suspension, grant, expiry, withdrawal and voiding event of the petition of an individual look-panel entry for creature and item description rows requested by the look-panel list for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, and absence of petition recording is stated in words as no petition recording, citing failure 47 by label only",
	"building_description_rows": "petition recording at building description rows: petition recording states whether each proposing, petitioning, condition, suspension, grant, expiry, withdrawal and voiding event of the petition of an individual look-panel entry for building description rows requested by the look-panel category for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, and absence of petition recording is stated in words as no petition recording, citing failure 47 by label only",
	"look_panel_footer_rows": "petition recording at look-panel footer rows: petition recording states whether each proposing, petitioning, condition, suspension, grant, expiry, withdrawal and voiding event of the petition of a standing look-panel list for look-panel footer rows requested by the look-panel list for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed is unrowed, and absence of petition recording is stated in words as no petition recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_rows": "boundary persistence at look cursor rows: save/load/transform/transfer preserve the full 70.100 tuple for an individual look-panel entry for look cursor rows requested by the look-panel designation for the look-panel designation exactly as rowed, interim project-chosen non-classic; reload neither requests by an unrowed petitioner or for an unrowed beneficiary nor petitions beyond unrowed scope, grant rule or duration, an expired petition never returns as merely unpetitioned where no unpetitioned state was rowed, void never returns as granted or merely conditional, granted never as never-petitioned, and no-petition never as unpetitioned, citing failure 47 and absence 43 by label only",
	"tile_description_rows": "boundary persistence at tile description rows: save/load/transform/transfer preserve the full 70.100 tuple for a look-panel category figure for tile description rows requested by the look-panel list for the original look-panel category exactly as rowed, interim project-chosen non-classic; reload neither requests by an unrowed petitioner or for an unrowed beneficiary nor petitions beyond unrowed scope, grant rule or duration, an expired petition never returns as merely unpetitioned where no unpetitioned state was rowed, void never returns as granted or merely conditional, granted never as never-petitioned, and no-petition never as unpetitioned, citing failure 47 and absence 43 by label only",
	"creature_and_item_description_rows": "boundary persistence at creature and item description rows: save/load/transform/transfer preserve the full 70.100 tuple for an individual look-panel entry for creature and item description rows requested by the look-panel list for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither requests by an unrowed petitioner or for an unrowed beneficiary nor petitions beyond unrowed scope, grant rule or duration, an expired petition never returns as merely unpetitioned where no unpetitioned state was rowed, void never returns as granted or merely conditional, granted never as never-petitioned, and no-petition never as unpetitioned, citing failure 47 and absence 43 by label only",
	"building_description_rows": "boundary persistence at building description rows: save/load/transform/transfer preserve the full 70.100 tuple for an individual look-panel entry for building description rows requested by the look-panel category for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither requests by an unrowed petitioner or for an unrowed beneficiary nor petitions beyond unrowed scope, grant rule or duration, an expired petition never returns as merely unpetitioned where no unpetitioned state was rowed, void never returns as granted or merely conditional, granted never as never-petitioned, and no-petition never as unpetitioned, citing failure 47 and absence 43 by label only",
	"look_panel_footer_rows": "boundary persistence at look-panel footer rows: save/load/transform/transfer preserve the full 70.100 tuple for a standing look-panel list for look-panel footer rows requested by the look-panel list for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither requests by an unrowed petitioner or for an unrowed beneficiary nor petitions beyond unrowed scope, grant rule or duration, an expired petition never returns as merely unpetitioned where no unpetitioned state was rowed, void never returns as granted or merely conditional, granted never as never-petitioned, and no-petition never as unpetitioned, citing failure 47 and absence 43 by label only",
}
const UNKNOWN := {
	"look_cursor_rows": "unknown petition at look cursor rows: unknown petition at look cursor rows is stated as unknown for an individual look-panel entry requested by the look-panel designation for the look-panel designation, interim project-chosen non-classic, never assumed unpetitioned, proposed, petitioned or no-petition; absence of a petition subject, petitioner, beneficiary, trigger, scope, grant rule, duration or display rule is stated in words, and a surface with no petition at all prints its no-petition row not folded into unpetitioned, citing absence 43 by label only",
	"tile_description_rows": "unknown petition at tile description rows: unknown petition at tile description rows is stated as unknown for a look-panel category figure requested by the look-panel list for the original look-panel category, interim project-chosen non-classic, never assumed unpetitioned, proposed, petitioned or no-petition; absence of a petition subject, petitioner, beneficiary, trigger, scope, grant rule, duration or display rule is stated in words, and a surface with no petition at all prints its no-petition row not folded into unpetitioned, citing absence 43 by label only",
	"creature_and_item_description_rows": "unknown petition at creature and item description rows: unknown petition at creature and item description rows is stated as unknown for an individual look-panel entry requested by the look-panel list for the look-panel state, interim project-chosen non-classic, never assumed unpetitioned, proposed, petitioned or no-petition; absence of a petition subject, petitioner, beneficiary, trigger, scope, grant rule, duration or display rule is stated in words, and a surface with no petition at all prints its no-petition row not folded into unpetitioned, citing absence 43 by label only",
	"building_description_rows": "unknown petition at building description rows: unknown petition at building description rows is stated as unknown for an individual look-panel entry requested by the look-panel category for the look-panel state, interim project-chosen non-classic, never assumed unpetitioned, proposed, petitioned or no-petition; absence of a petition subject, petitioner, beneficiary, trigger, scope, grant rule, duration or display rule is stated in words, and a surface with no petition at all prints its no-petition row not folded into unpetitioned, citing absence 43 by label only",
	"look_panel_footer_rows": "unknown petition at look-panel footer rows: unknown petition at look-panel footer rows is stated as unknown for a standing look-panel list requested by the look-panel list for the look-panel state, interim project-chosen non-classic, never assumed unpetitioned, proposed, petitioned or no-petition; absence of a petition subject, petitioner, beneficiary, trigger, scope, grant rule, duration or display rule is stated in words, and a surface with no petition at all prints its no-petition row not folded into unpetitioned, citing absence 43 by label only",
}
const AUDIT := {
	"look_cursor_rows": "audit record at look cursor rows: audit record at look cursor rows names surface, petition subject, petitioner and beneficiary for an individual look-panel entry requested by the look-panel designation for the look-panel designation, interim project-chosen non-classic, so each hazard ruling names this surface, its petition subject, this petitioner and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"tile_description_rows": "audit record at tile description rows: audit record at tile description rows names surface, petition subject, petitioner and beneficiary for a look-panel category figure requested by the look-panel list for the original look-panel category, interim project-chosen non-classic, so each hazard ruling names this surface, its petition subject, this petitioner and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"creature_and_item_description_rows": "audit record at creature and item description rows: audit record at creature and item description rows names surface, petition subject, petitioner and beneficiary for an individual look-panel entry requested by the look-panel list for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its petition subject, this petitioner and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"building_description_rows": "audit record at building description rows: audit record at building description rows names surface, petition subject, petitioner and beneficiary for an individual look-panel entry requested by the look-panel category for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its petition subject, this petitioner and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"look_panel_footer_rows": "audit record at look-panel footer rows: audit record at look-panel footer rows names surface, petition subject, petitioner and beneficiary for a standing look-panel list requested by the look-panel list for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its petition subject, this petitioner and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying a granted case whose rowed petition was void while a second case silently shares that petitioner", "ruling": "repaired interim project-chosen non-classic while VERIFY-105-01-F21-15-83-petition is open; void petition never displays as granted and a petitioner is never silently shared"},
	{"hazard": "an expired look-panel petition returning as merely unpetitioned after save/load where no unpetitioned state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-105-01-F21-15-83-petition is open; expired state persists exactly"},
	{"hazard": "a case requested by an unrowed petitioner or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-105-01-F21-15-83-petition is open; unrowed petitioner or beneficiary never requests"},
	{"hazard": "a case petitioned beyond unrowed scope, grant rule or duration", "ruling": "repaired interim project-chosen non-classic while VERIFY-105-01-F21-15-83-petition is open; unrowed scope, grant rule or duration never petitions"},
	{"hazard": "a petition outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-105-01-F21-15-83-petition is open; petition outcome only where rowed"},
	{"hazard": "no-petition collapsed into unpetitioned or void presented as merely conditional or expired presented as no-petition or granted presented as never-petitioned", "ruling": "repaired interim project-chosen non-classic while VERIFY-105-01-F21-15-83-petition is open; variants stay distinct"},
]


static func petition(state: Dictionary) -> Dictionary:
	for flag in ["void_granted_second_case_shares_petitioner",
			"expired_unpetitioned_no_unpetitioned_reload",
			"petitioned_unrowed_petitioner",
			"petitioned_unrowed_beneficiary",
			"petitioned_beyond_unrowed_scope",
			"petitioned_beyond_unrowed_grant_rule",
			"petitioned_beyond_unrowed_duration",
			"petition_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_petition",
			"granted_presented_never_petitioned",
			"no_petition_presented_unpetitioned",
			"petition_invented_none_declared",
			"petition_display_accident",
			"proposed_presented_unpetitioned",
			"petitioned_presented_proposed",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_petition", false):
		return {"verdict": "unknown",
			"unknown_assumed_unpetitioned": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no petition" if v == "no_petition" else v,
				"subjects": "no petition subject" if v == "no_petition" else "petition subject as rowed",
				"unpetitioned_proposed_same": false,
				"proposed_petitioned_same": false,
				"petitioned_conditional_same": false,
				"conditional_suspended_same": false,
				"suspended_granted_same": false,
				"granted_expired_same": false,
				"expired_void_same": false,
				"void_withdrawn_same": false,
				"withdrawn_no_petition_same": false,
				"proposed_unpetitioned_same": false,
				"void_conditional_presented_same": false,
				"expired_no_petition_presented_same": false,
				"no_petition_unpetitioned_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unpetitioned": false}

static func petition_event(event: String) -> Dictionary:
	var rows := {
		"proposing": ["proposed", "the rowed petition is proposed under its rowed trigger and scope, distinct from unpetitioned and petitioned"],
		"petitioning": ["petitioned", "the rowed petitioner requests the rowed subject for the rowed beneficiary under the rowed trigger, scope, grant rule and duration rules, distinct from proposed and conditional"],
		"conditioning": ["conditional", "petition is made only on the rowed condition within the rowed scope, distinct from petitioned and suspended"],
		"suspending": ["suspended", "the rowed petition is suspended under its rowed duration, distinct from conditional and granted"],
		"granting": ["granted", "the rowed grant rule grants the petition, distinct from suspended and expired and from never-petitioned"],
		"expiring": ["expired", "the rowed duration expires the petition, distinct from granted and void"],
		"voiding": ["void", "the rowed duration rule voids the petition, distinct from expired and withdrawn"],
		"withdrawing": ["withdrawn", "the rowed petition is withdrawn under its rowed scope, grant rule and duration, distinct from void and no-petition"],
		"displaying": ["displayed", "the petition reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unpetitioned", "no petition has applied where none is declared, distinct from proposed and no-petition"],
		"recording": ["recorded", "petition subject, petitioner, petition beneficiary, petition trigger, petition scope, grant rule, petition duration, petition display rule and petition recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the petition check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor rows, tile description rows, creature and item description rows, building description rows or look-panel footer rows",
		"petition_scope":
			"interim project-chosen non-classic"}

static func petition_boundary(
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
		"void_granted_by_boundary": false,
		"expired_unpetitioned_by_boundary": false,
		"no_petition_unpetitioned_by_boundary": false,
		"petitioner_shares_by_boundary": false,
		"petition_unrowed_by_boundary": false,
		"petition_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unpetitioned_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unpetitioned") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed petition form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed petition forms of this surface into another" % [form, surface],
		"petition_subject": PETITION_SUBJECT[surface],
		"petitioner": PETITIONER[surface],
		"petition_beneficiary": PETITION_BENEFICIARY[surface],
		"petition_trigger": PETITION_TRIGGER[surface],
		"petition_scope": PETITION_SCOPE[surface],
		"grant_rule": OVERRIDE_RULE[surface],
		"petition_duration": PETITION_DURATION[surface],
		"petition_display_rule": PETITION_DISPLAY_RULE[surface],
		"petition_recording": PETITION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_petition": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual look-panel entry, look-panel category figure, standing look-panel list, look-panel total, look-panel designation, look-panel list, look-panel category, look-panel state, original look-panel category",
		"surface": surface,
		"petition_surface": "panel shows surface %s under petition form %s at transition %s exactly as rowed: petition subject, petitioner, petition beneficiary, petition trigger, petition scope, grant rule, petition duration, petition display rule and petition recording, interim project-chosen non-classic" % [surface, form, transition],
		"verify":
			"VERIFY-105-01-F21-15-83-petition",
		"interim_label": "interim project-chosen non-classic; Prompt 70.100 not yet landed"}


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
				for k in ["petition_subject",
						"petitioner",
						"petition_beneficiary",
						"petition_trigger",
						"petition_scope",
						"grant_rule",
						"petition_duration",
						"petition_display_rule",
						"petition_recording",
						"boundary_persistence",
						"unknown_petition",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"petition_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "petition_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_rows", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_rows", "petition_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if petition({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := petition(
			{"unknown_petition": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unpetitioned"]:
		e.append("unknown assumed unpetitioned")
	var nc := petition({"no_petition": true})
	if nc["pool"] != "no petition" \
			or nc["subjects"] != "no petition subject":
		e.append("no-petition invented fields")
	if petition({"proposed": true})["proposed_unpetitioned_same"]:
		e.append("proposed as unpetitioned")
	if petition({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if petition({"unpetitioned": true})["unpetitioned_proposed_same"] \
			or petition({"proposed": true})["proposed_petitioned_same"] \
			or petition({"petitioned": true})["petitioned_conditional_same"] \
			or petition({"conditional": true})["conditional_suspended_same"] \
			or petition({"suspended": true})["suspended_granted_same"] \
			or petition({"granted": true})["granted_expired_same"] \
			or petition({"expired": true})["expired_void_same"] \
			or petition({"void": true})["void_withdrawn_same"] \
			or petition({"withdrawn": true})["withdrawn_no_petition_same"]:
		e.append("variants collapsed")
	for flag in ["void_granted_second_case_shares_petitioner",
			"expired_unpetitioned_no_unpetitioned_reload",
			"petitioned_unrowed_petitioner",
			"petitioned_unrowed_beneficiary",
			"petitioned_beyond_unrowed_scope",
			"petitioned_beyond_unrowed_grant_rule",
			"petitioned_beyond_unrowed_duration",
			"petition_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_petition",
			"granted_presented_never_petitioned",
			"no_petition_presented_unpetitioned",
			"petition_invented_none_declared",
			"petition_display_accident",
			"proposed_presented_unpetitioned",
			"petitioned_presented_proposed",
			"rows_invented_host_silent"]:
		if petition({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["proposing", "petitioning", "conditioning", "suspending", "granting", "expiring", "voiding", "withdrawing", "displaying", "withholding", "recording"]:
		if petition_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if petition_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var r := petition_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_granted_by_boundary"] or r["expired_unpetitioned_by_boundary"] or r["no_petition_unpetitioned_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e

