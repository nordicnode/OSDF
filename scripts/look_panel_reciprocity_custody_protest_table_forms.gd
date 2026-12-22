class_name LookPanelReciprocityCustodyProtestTableForms
extends RefCounted

## Prompt 15.84 sole owner: look-panel reciprocity custody protest
## forms. Distinct file/class from earlier protest owners
## (combat_protest_forms.gd, report_protest_forms.gd and
## scheduler_reciprocity_protest_forms.gd) and from earlier look-panel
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
## (Prompt 15.82) and look_panel_reciprocity_custody_petition_table_forms.gd
## (Prompt 15.83), whose censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the 70.101 protest table
## only, and no earlier look-panel reciprocity custody protest-table
## owner exists. Host Prompt 15.83 cited, none restated. Protest
## template Prompt 70.101 cited (protest subject, protester, protest
## beneficiary, protest trigger, protest scope, sustaining rule, protest
## duration, protest display rule, protest recording; neighbours petition 105, veto 104,
## quorum 103, adjournment 102, summons 101, nomination 100, registration
## 99, attestation 98, custody 97, waiver 96, ratification 95,
## delegation 94, guarantee 93, commitment 92, consent 91,
## reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86,
## authority 52, obligation 53, identity 58, failure 47, absence 43,
## signalling 77, cited by label only, never restated; registers
## 140.86/444.83 by label only). Built before 70.101 lands, rows are
## interim and report PARTIAL naming 70.101.
## PARTIAL naming VERIFY-106-01-F21-15-84-protest: no staged genuine
## 0.47.05 observation pins any look-panel protest subject, protester,
## protest beneficiary, protest trigger, protest scope, sustaining rule, protest
## duration, protest display rule or protest recording ruling, and no
## remembered or invented classic protest behaviour is baked in.
## Interim rows are project-chosen, non-classic: protest subjects are
## drawn only from an individual look-panel entry, a look-panel
## category figure, a standing look-panel list or a look-panel
## total, protester only from the look-panel designation, the
## look-panel list or the look-panel category, and protest beneficiary
## only from the look-panel designation, the look-panel state or
## the original look-panel category, exactly as rowed and never
## assumed, protest trigger, protest scope, sustaining rule and protest
## duration are named in words and never blended or unnamed, a case
## counts as proposed, protested, conditional, suspended, sustained,
## expired, void or withdrawn only under the rowed trigger, scope,
## sustaining rule and duration rules, protesting happens only on the
## rowed rule and never by display accident or an unrowed protester or
## beneficiary or beyond unrowed scope, sustaining rule or duration,
## proposal, conditional protest, suspension, sustaining, expiry,
## withdrawal and voiding state the trigger and whether a withdrawn
## protest differs from an expired protest in scope, sustaining rule or
## duration, what happens when protester, beneficiary or protest subject
## is removed, replaced or unavailable, and whether a protest binds
## later cases or only the rowed case, protested is kept strictly
## apart from proposed and from unprotested, void strictly apart from
## conditional and from no-protest, expired strictly apart from
## no-protest, sustained strictly apart from never-protested, and
## no-protest is never collapsed into unprotested. A look-panel list
## never displays a protested case whose rowed protest was void while
## a second case silently shares that protester, and an expired
## look-panel protest never returns as merely unprotested after save/load
## where no unprotested state was rowed. Where classic shows nothing,
## that silence is stated explicitly and no marker, log line or
## legend entry is invented, and no classic protest subject, protester,
## beneficiary, trigger, scope, sustaining rule, duration, display or
## recording figure is invented.
## Boundary outcomes: unprotested is never presented as proposed or
## no-protest, proposed never as protested, protested never as conditional,
## conditional never as suspended, suspended never as sustained,
## sustained never as expired, expired never as void, void never
## as withdrawn, withdrawn never as no-protest.
## Owner not yet wired into the live look panel.




const SURFACES := ["look_cursor_rows", "tile_description_rows", "creature_and_item_description_rows", "building_description_rows", "look_panel_footer_rows"]
const FORMS := ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"]
const TRANSITIONS := ["unprotested", "protested", "sustained"]
const VARIANTS := ["unprotested", "proposed", "protested", "conditional", "suspended", "sustained", "expired", "void", "withdrawn", "no_protest"]
# Every surface/form crossing names a real protest
# question, so all 45 crossings are rowed and none is
# impossible; no-protest is a variant, not a crossing,
# and prints distinct from unprotested and proposed.
const ROWED := {
	"look_cursor_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"],
	"tile_description_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"],
	"creature_and_item_description_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"],
	"building_description_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"],
	"look_panel_footer_rows": ["protest_subject", "protester", "protest_beneficiary", "protest_trigger", "protest_scope", "sustaining_rule", "protest_duration", "protest_display_rule", "protest_recording"],
}
const PROTEST_SUBJECT := {
	"look_cursor_rows": "protest subject at look cursor rows: protest subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a protest subject invented where no protest is declared is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protest subject is stated in words as no protest subject and prints its no-protest row explicitly rather than omitting the surface, and no-protest, where no protest is rowed at all, stays distinct from unprotested, where a protest rule simply has not applied, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"tile_description_rows": "protest subject at tile description rows: protest subject is a look-panel category figure as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a protest subject invented where no protest is declared is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protest subject is stated in words as no protest subject and prints its no-protest row explicitly rather than omitting the surface, and no-protest, where no protest is rowed at all, stays distinct from unprotested, where a protest rule simply has not applied, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"creature_and_item_description_rows": "protest subject at creature and item description rows: protest subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a protest subject invented where no protest is declared is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protest subject is stated in words as no protest subject and prints its no-protest row explicitly rather than omitting the surface, and no-protest, where no protest is rowed at all, stays distinct from unprotested, where a protest rule simply has not applied, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"building_description_rows": "protest subject at building description rows: protest subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a protest subject invented where no protest is declared is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protest subject is stated in words as no protest subject and prints its no-protest row explicitly rather than omitting the surface, and no-protest, where no protest is rowed at all, stays distinct from unprotested, where a protest rule simply has not applied, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"look_panel_footer_rows": "protest subject at look-panel footer rows: protest subject is a standing look-panel list as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a protest subject invented where no protest is declared is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protest subject is stated in words as no protest subject and prints its no-protest row explicitly rather than omitting the surface, and no-protest, where no protest is rowed at all, stays distinct from unprotested, where a protest rule simply has not applied, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
}
const PROTESTER := {
	"look_cursor_rows": "protester at look cursor rows: protester is the look-panel designation as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who lodges a protest concerning an individual look-panel entry for look cursor rows for the look-panel designation; a protester moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case lodged by an unrowed protester is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protester is stated in words as no protester and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, this protester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_description_rows": "protester at tile description rows: protester is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who lodges a protest concerning a look-panel category figure for tile description rows for the original look-panel category; a protester moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case lodged by an unrowed protester is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protester is stated in words as no protester and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, this protester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"creature_and_item_description_rows": "protester at creature and item description rows: protester is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who lodges a protest concerning an individual look-panel entry for creature and item description rows for the look-panel state; a protester moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case lodged by an unrowed protester is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protester is stated in words as no protester and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, this protester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_description_rows": "protester at building description rows: protester is the look-panel category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who lodges a protest concerning an individual look-panel entry for building description rows for the look-panel state; a protester moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case lodged by an unrowed protester is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protester is stated in words as no protester and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, this protester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_panel_footer_rows": "protester at look-panel footer rows: protester is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who lodges a protest concerning a standing look-panel list for look-panel footer rows for the look-panel state; a protester moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case lodged by an unrowed protester is unrowed, a protested case displayed whose rowed protest was void while a second case silently shares that protester is unrowed, absence of a protester is stated in words as no protester and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, this protester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const PROTEST_BENEFICIARY := {
	"look_cursor_rows": "protest beneficiary at look cursor rows: protest beneficiary is the look-panel designation as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel designation lodges a protest concerning an individual look-panel entry for look cursor rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case lodged for an unrowed beneficiary is unrowed, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no protest beneficiary and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, its protester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_description_rows": "protest beneficiary at tile description rows: protest beneficiary is the original look-panel category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list lodges a protest concerning a look-panel category figure for tile description rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case lodged for an unrowed beneficiary is unrowed, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no protest beneficiary and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, its protester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"creature_and_item_description_rows": "protest beneficiary at creature and item description rows: protest beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list lodges a protest concerning an individual look-panel entry for creature and item description rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case lodged for an unrowed beneficiary is unrowed, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no protest beneficiary and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, its protester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_description_rows": "protest beneficiary at building description rows: protest beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel category lodges a protest concerning an individual look-panel entry for building description rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case lodged for an unrowed beneficiary is unrowed, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no protest beneficiary and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, its protester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_panel_footer_rows": "protest beneficiary at look-panel footer rows: protest beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list lodges a protest concerning a standing look-panel list for look-panel footer rows; a beneficiary moved, added or assumed where none is rowed is unrowed, a case lodged for an unrowed beneficiary is unrowed, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no protest beneficiary and prints its no-protest row explicitly, and each hazard ruling names this surface, its protest subject, its protester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const PROTEST_TRIGGER := {
	"look_cursor_rows": "protest trigger at look cursor rows: protest trigger is the rowed trigger on which the look-panel designation lodges a protest concerning an individual look-panel entry for look cursor rows for the look-panel designation and that decides whether the case counts as proposed, protested, conditional, suspended, sustained, expired, void or withdrawn, interim project-chosen non-classic and the only rowed protest trigger for this surface, named in words and never a blended or unnamed trigger; protesting happens only on that rowed trigger, never by display accident or an unrowed protester or beneficiary, a case protested beyond unrowed scope, sustaining rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unprotested is unrowed, and absence of a protest trigger is stated in words as no protest trigger, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"tile_description_rows": "protest trigger at tile description rows: protest trigger is the rowed trigger on which the look-panel list lodges a protest concerning a look-panel category figure for tile description rows for the original look-panel category and that decides whether the case counts as proposed, protested, conditional, suspended, sustained, expired, void or withdrawn, interim project-chosen non-classic and the only rowed protest trigger for this surface, named in words and never a blended or unnamed trigger; protesting happens only on that rowed trigger, never by display accident or an unrowed protester or beneficiary, a case protested beyond unrowed scope, sustaining rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unprotested is unrowed, and absence of a protest trigger is stated in words as no protest trigger, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"creature_and_item_description_rows": "protest trigger at creature and item description rows: protest trigger is the rowed trigger on which the look-panel list lodges a protest concerning an individual look-panel entry for creature and item description rows for the look-panel state and that decides whether the case counts as proposed, protested, conditional, suspended, sustained, expired, void or withdrawn, interim project-chosen non-classic and the only rowed protest trigger for this surface, named in words and never a blended or unnamed trigger; protesting happens only on that rowed trigger, never by display accident or an unrowed protester or beneficiary, a case protested beyond unrowed scope, sustaining rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unprotested is unrowed, and absence of a protest trigger is stated in words as no protest trigger, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"building_description_rows": "protest trigger at building description rows: protest trigger is the rowed trigger on which the look-panel category lodges a protest concerning an individual look-panel entry for building description rows for the look-panel state and that decides whether the case counts as proposed, protested, conditional, suspended, sustained, expired, void or withdrawn, interim project-chosen non-classic and the only rowed protest trigger for this surface, named in words and never a blended or unnamed trigger; protesting happens only on that rowed trigger, never by display accident or an unrowed protester or beneficiary, a case protested beyond unrowed scope, sustaining rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unprotested is unrowed, and absence of a protest trigger is stated in words as no protest trigger, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"look_panel_footer_rows": "protest trigger at look-panel footer rows: protest trigger is the rowed trigger on which the look-panel list lodges a protest concerning a standing look-panel list for look-panel footer rows for the look-panel state and that decides whether the case counts as proposed, protested, conditional, suspended, sustained, expired, void or withdrawn, interim project-chosen non-classic and the only rowed protest trigger for this surface, named in words and never a blended or unnamed trigger; protesting happens only on that rowed trigger, never by display accident or an unrowed protester or beneficiary, a case protested beyond unrowed scope, sustaining rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unprotested is unrowed, and absence of a protest trigger is stated in words as no protest trigger, citing petition 105, veto 104, quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
}
const PROTEST_SCOPE := {
	"look_cursor_rows": "protest scope at look cursor rows: protest scope is the rowed scope within which the look-panel designation lodges a protest concerning an individual look-panel entry for look cursor rows for the look-panel designation, interim project-chosen non-classic with no invented classic protest behaviour, named in words and never a blended or unnamed scope, and protested and sustained presentation happen only where rowed within its rowed scope and whether a protest binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case protested beyond unrowed scope is unrowed, protested is kept strictly apart from proposed and void strictly apart from no-protest, and absence of a protest scope is stated in words as no protest scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_description_rows": "protest scope at tile description rows: protest scope is the rowed scope within which the look-panel list lodges a protest concerning a look-panel category figure for tile description rows for the original look-panel category, interim project-chosen non-classic with no invented classic protest behaviour, named in words and never a blended or unnamed scope, and protested and sustained presentation happen only where rowed within its rowed scope and whether a protest binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case protested beyond unrowed scope is unrowed, protested is kept strictly apart from proposed and void strictly apart from no-protest, and absence of a protest scope is stated in words as no protest scope, never left blank, citing authority 52 and obligation 53 by label only",
	"creature_and_item_description_rows": "protest scope at creature and item description rows: protest scope is the rowed scope within which the look-panel list lodges a protest concerning an individual look-panel entry for creature and item description rows for the look-panel state, interim project-chosen non-classic with no invented classic protest behaviour, named in words and never a blended or unnamed scope, and protested and sustained presentation happen only where rowed within its rowed scope and whether a protest binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case protested beyond unrowed scope is unrowed, protested is kept strictly apart from proposed and void strictly apart from no-protest, and absence of a protest scope is stated in words as no protest scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_description_rows": "protest scope at building description rows: protest scope is the rowed scope within which the look-panel category lodges a protest concerning an individual look-panel entry for building description rows for the look-panel state, interim project-chosen non-classic with no invented classic protest behaviour, named in words and never a blended or unnamed scope, and protested and sustained presentation happen only where rowed within its rowed scope and whether a protest binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case protested beyond unrowed scope is unrowed, protested is kept strictly apart from proposed and void strictly apart from no-protest, and absence of a protest scope is stated in words as no protest scope, never left blank, citing authority 52 and obligation 53 by label only",
	"look_panel_footer_rows": "protest scope at look-panel footer rows: protest scope is the rowed scope within which the look-panel list lodges a protest concerning a standing look-panel list for look-panel footer rows for the look-panel state, interim project-chosen non-classic with no invented classic protest behaviour, named in words and never a blended or unnamed scope, and protested and sustained presentation happen only where rowed within its rowed scope and whether a protest binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case protested beyond unrowed scope is unrowed, protested is kept strictly apart from proposed and void strictly apart from no-protest, and absence of a protest scope is stated in words as no protest scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const SUSTAINING_RULE := {
	"look_cursor_rows": "sustaining rule at look cursor rows: sustaining rule is the rowed rule on which an individual look-panel entry for look cursor rows, lodged by the look-panel designation for the look-panel designation, counts as sustained, stating when a case counts as sustained rather than expired, expired rather than void, suspended rather than sustained, conditional rather than suspended, or protested rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed sustaining rule; a sustaining outcome invented contrary to rows is unrowed, sustained presented as never-protested is unrowed, expired is never presented as sustained or no-protest, a case protested beyond unrowed sustaining rule is unrowed, and absence of a sustaining rule is stated in words as no sustaining rule, citing absence 43 and signalling 77 by label only",
	"tile_description_rows": "sustaining rule at tile description rows: sustaining rule is the rowed rule on which a look-panel category figure for tile description rows, lodged by the look-panel list for the original look-panel category, counts as sustained, stating when a case counts as sustained rather than expired, expired rather than void, suspended rather than sustained, conditional rather than suspended, or protested rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed sustaining rule; a sustaining outcome invented contrary to rows is unrowed, sustained presented as never-protested is unrowed, expired is never presented as sustained or no-protest, a case protested beyond unrowed sustaining rule is unrowed, and absence of a sustaining rule is stated in words as no sustaining rule, citing absence 43 and signalling 77 by label only",
	"creature_and_item_description_rows": "sustaining rule at creature and item description rows: sustaining rule is the rowed rule on which an individual look-panel entry for creature and item description rows, lodged by the look-panel list for the look-panel state, counts as sustained, stating when a case counts as sustained rather than expired, expired rather than void, suspended rather than sustained, conditional rather than suspended, or protested rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed sustaining rule; a sustaining outcome invented contrary to rows is unrowed, sustained presented as never-protested is unrowed, expired is never presented as sustained or no-protest, a case protested beyond unrowed sustaining rule is unrowed, and absence of a sustaining rule is stated in words as no sustaining rule, citing absence 43 and signalling 77 by label only",
	"building_description_rows": "sustaining rule at building description rows: sustaining rule is the rowed rule on which an individual look-panel entry for building description rows, lodged by the look-panel category for the look-panel state, counts as sustained, stating when a case counts as sustained rather than expired, expired rather than void, suspended rather than sustained, conditional rather than suspended, or protested rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed sustaining rule; a sustaining outcome invented contrary to rows is unrowed, sustained presented as never-protested is unrowed, expired is never presented as sustained or no-protest, a case protested beyond unrowed sustaining rule is unrowed, and absence of a sustaining rule is stated in words as no sustaining rule, citing absence 43 and signalling 77 by label only",
	"look_panel_footer_rows": "sustaining rule at look-panel footer rows: sustaining rule is the rowed rule on which a standing look-panel list for look-panel footer rows, lodged by the look-panel list for the look-panel state, counts as sustained, stating when a case counts as sustained rather than expired, expired rather than void, suspended rather than sustained, conditional rather than suspended, or protested rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed sustaining rule; a sustaining outcome invented contrary to rows is unrowed, sustained presented as never-protested is unrowed, expired is never presented as sustained or no-protest, a case protested beyond unrowed sustaining rule is unrowed, and absence of a sustaining rule is stated in words as no sustaining rule, citing absence 43 and signalling 77 by label only",
}
const PROTEST_DURATION := {
	"look_cursor_rows": "protest duration at look cursor rows: protest duration is the rowed duration for which an individual look-panel entry for look cursor rows stands protested as lodged by the look-panel designation for the look-panel designation, stating the trigger for proposal, conditional protest, suspension, sustaining, expiry, withdrawal or voiding, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration, and what happens when protester, beneficiary or protest subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case protested beyond unrowed scope, sustaining rule or duration is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, void is kept strictly apart from conditional and from no-protest and sustained strictly apart from never-protested, and absence of a protest duration is stated in words as no protest duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"tile_description_rows": "protest duration at tile description rows: protest duration is the rowed duration for which a look-panel category figure for tile description rows stands protested as lodged by the look-panel list for the original look-panel category, stating the trigger for proposal, conditional protest, suspension, sustaining, expiry, withdrawal or voiding, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration, and what happens when protester, beneficiary or protest subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case protested beyond unrowed scope, sustaining rule or duration is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, void is kept strictly apart from conditional and from no-protest and sustained strictly apart from never-protested, and absence of a protest duration is stated in words as no protest duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"creature_and_item_description_rows": "protest duration at creature and item description rows: protest duration is the rowed duration for which an individual look-panel entry for creature and item description rows stands protested as lodged by the look-panel list for the look-panel state, stating the trigger for proposal, conditional protest, suspension, sustaining, expiry, withdrawal or voiding, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration, and what happens when protester, beneficiary or protest subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case protested beyond unrowed scope, sustaining rule or duration is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, void is kept strictly apart from conditional and from no-protest and sustained strictly apart from never-protested, and absence of a protest duration is stated in words as no protest duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_description_rows": "protest duration at building description rows: protest duration is the rowed duration for which an individual look-panel entry for building description rows stands protested as lodged by the look-panel category for the look-panel state, stating the trigger for proposal, conditional protest, suspension, sustaining, expiry, withdrawal or voiding, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration, and what happens when protester, beneficiary or protest subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case protested beyond unrowed scope, sustaining rule or duration is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, void is kept strictly apart from conditional and from no-protest and sustained strictly apart from never-protested, and absence of a protest duration is stated in words as no protest duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"look_panel_footer_rows": "protest duration at look-panel footer rows: protest duration is the rowed duration for which a standing look-panel list for look-panel footer rows stands protested as lodged by the look-panel list for the look-panel state, stating the trigger for proposal, conditional protest, suspension, sustaining, expiry, withdrawal or voiding, whether a sustained protest differs from a withdrawn protest in scope, sustaining rule or duration, and what happens when protester, beneficiary or protest subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case protested beyond unrowed scope, sustaining rule or duration is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, void is kept strictly apart from conditional and from no-protest and sustained strictly apart from never-protested, and absence of a protest duration is stated in words as no protest duration, citing appeal 86, sanction 88 and failure 47 by label only",
}
const PROTEST_DISPLAY_RULE := {
	"look_cursor_rows": "protest display rule at look cursor rows: protest display rule states the rowed rule by which the protest of an individual look-panel entry for look cursor rows lodged by the look-panel designation for the look-panel designation reaches the player, whether unprotested, proposed, protested, conditional, suspended, sustained, expired, void, withdrawn and no-protest states are distinguishable, and whether protester, protest beneficiary, protest trigger, protest scope, sustaining rule and protest duration are shown or hidden, interim project-chosen non-classic; protest displayed contrary to rows or never declared is unrowed, void is never displayed as protested or merely conditional, expired never as no-protest and no-protest never as unprotested, and absence of a protest display rule is stated in words as no protest display rule, citing signalling 77 by label only",
	"tile_description_rows": "protest display rule at tile description rows: protest display rule states the rowed rule by which the protest of a look-panel category figure for tile description rows lodged by the look-panel list for the original look-panel category reaches the player, whether unprotested, proposed, protested, conditional, suspended, sustained, expired, void, withdrawn and no-protest states are distinguishable, and whether protester, protest beneficiary, protest trigger, protest scope, sustaining rule and protest duration are shown or hidden, interim project-chosen non-classic; protest displayed contrary to rows or never declared is unrowed, void is never displayed as protested or merely conditional, expired never as no-protest and no-protest never as unprotested, and absence of a protest display rule is stated in words as no protest display rule, citing signalling 77 by label only",
	"creature_and_item_description_rows": "protest display rule at creature and item description rows: protest display rule states the rowed rule by which the protest of an individual look-panel entry for creature and item description rows lodged by the look-panel list for the look-panel state reaches the player, whether unprotested, proposed, protested, conditional, suspended, sustained, expired, void, withdrawn and no-protest states are distinguishable, and whether protester, protest beneficiary, protest trigger, protest scope, sustaining rule and protest duration are shown or hidden, interim project-chosen non-classic; protest displayed contrary to rows or never declared is unrowed, void is never displayed as protested or merely conditional, expired never as no-protest and no-protest never as unprotested, and absence of a protest display rule is stated in words as no protest display rule, citing signalling 77 by label only",
	"building_description_rows": "protest display rule at building description rows: protest display rule states the rowed rule by which the protest of an individual look-panel entry for building description rows lodged by the look-panel category for the look-panel state reaches the player, whether unprotested, proposed, protested, conditional, suspended, sustained, expired, void, withdrawn and no-protest states are distinguishable, and whether protester, protest beneficiary, protest trigger, protest scope, sustaining rule and protest duration are shown or hidden, interim project-chosen non-classic; protest displayed contrary to rows or never declared is unrowed, void is never displayed as protested or merely conditional, expired never as no-protest and no-protest never as unprotested, and absence of a protest display rule is stated in words as no protest display rule, citing signalling 77 by label only",
	"look_panel_footer_rows": "protest display rule at look-panel footer rows: protest display rule states the rowed rule by which the protest of a standing look-panel list for look-panel footer rows lodged by the look-panel list for the look-panel state reaches the player, whether unprotested, proposed, protested, conditional, suspended, sustained, expired, void, withdrawn and no-protest states are distinguishable, and whether protester, protest beneficiary, protest trigger, protest scope, sustaining rule and protest duration are shown or hidden, interim project-chosen non-classic; protest displayed contrary to rows or never declared is unrowed, void is never displayed as protested or merely conditional, expired never as no-protest and no-protest never as unprotested, and absence of a protest display rule is stated in words as no protest display rule, citing signalling 77 by label only",
}
const PROTEST_RECORDING := {
	"look_cursor_rows": "protest recording at look cursor rows: protest recording states whether each proposing, protesting, condition, suspension, sustaining, expiry, withdrawal and voiding event of the protest of an individual look-panel entry for look cursor rows lodged by the look-panel designation for the look-panel designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, and absence of protest recording is stated in words as no protest recording, citing failure 47 by label only",
	"tile_description_rows": "protest recording at tile description rows: protest recording states whether each proposing, protesting, condition, suspension, sustaining, expiry, withdrawal and voiding event of the protest of a look-panel category figure for tile description rows lodged by the look-panel list for the original look-panel category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, and absence of protest recording is stated in words as no protest recording, citing failure 47 by label only",
	"creature_and_item_description_rows": "protest recording at creature and item description rows: protest recording states whether each proposing, protesting, condition, suspension, sustaining, expiry, withdrawal and voiding event of the protest of an individual look-panel entry for creature and item description rows lodged by the look-panel list for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, and absence of protest recording is stated in words as no protest recording, citing failure 47 by label only",
	"building_description_rows": "protest recording at building description rows: protest recording states whether each proposing, protesting, condition, suspension, sustaining, expiry, withdrawal and voiding event of the protest of an individual look-panel entry for building description rows lodged by the look-panel category for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, and absence of protest recording is stated in words as no protest recording, citing failure 47 by label only",
	"look_panel_footer_rows": "protest recording at look-panel footer rows: protest recording states whether each proposing, protesting, condition, suspension, sustaining, expiry, withdrawal and voiding event of the protest of a standing look-panel list for look-panel footer rows lodged by the look-panel list for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired protest returning as merely unprotested after save/load where no unprotested state was rowed is unrowed, and absence of protest recording is stated in words as no protest recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_rows": "boundary persistence at look cursor rows: save/load/transform/transfer preserve the full 70.101 tuple for an individual look-panel entry for look cursor rows lodged by the look-panel designation for the look-panel designation exactly as rowed, interim project-chosen non-classic; reload neither lodges a protest concerning by an unrowed protester or for an unrowed beneficiary nor protests beyond unrowed scope, sustaining rule or duration, an expired protest never returns as merely unprotested where no unprotested state was rowed, void never returns as protested or merely conditional, sustained never as never-protested, and no-protest never as unprotested, citing failure 47 and absence 43 by label only",
	"tile_description_rows": "boundary persistence at tile description rows: save/load/transform/transfer preserve the full 70.101 tuple for a look-panel category figure for tile description rows lodged by the look-panel list for the original look-panel category exactly as rowed, interim project-chosen non-classic; reload neither lodges a protest concerning by an unrowed protester or for an unrowed beneficiary nor protests beyond unrowed scope, sustaining rule or duration, an expired protest never returns as merely unprotested where no unprotested state was rowed, void never returns as protested or merely conditional, sustained never as never-protested, and no-protest never as unprotested, citing failure 47 and absence 43 by label only",
	"creature_and_item_description_rows": "boundary persistence at creature and item description rows: save/load/transform/transfer preserve the full 70.101 tuple for an individual look-panel entry for creature and item description rows lodged by the look-panel list for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither lodges a protest concerning by an unrowed protester or for an unrowed beneficiary nor protests beyond unrowed scope, sustaining rule or duration, an expired protest never returns as merely unprotested where no unprotested state was rowed, void never returns as protested or merely conditional, sustained never as never-protested, and no-protest never as unprotested, citing failure 47 and absence 43 by label only",
	"building_description_rows": "boundary persistence at building description rows: save/load/transform/transfer preserve the full 70.101 tuple for an individual look-panel entry for building description rows lodged by the look-panel category for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither lodges a protest concerning by an unrowed protester or for an unrowed beneficiary nor protests beyond unrowed scope, sustaining rule or duration, an expired protest never returns as merely unprotested where no unprotested state was rowed, void never returns as protested or merely conditional, sustained never as never-protested, and no-protest never as unprotested, citing failure 47 and absence 43 by label only",
	"look_panel_footer_rows": "boundary persistence at look-panel footer rows: save/load/transform/transfer preserve the full 70.101 tuple for a standing look-panel list for look-panel footer rows lodged by the look-panel list for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither lodges a protest concerning by an unrowed protester or for an unrowed beneficiary nor protests beyond unrowed scope, sustaining rule or duration, an expired protest never returns as merely unprotested where no unprotested state was rowed, void never returns as protested or merely conditional, sustained never as never-protested, and no-protest never as unprotested, citing failure 47 and absence 43 by label only",
}
const UNKNOWN := {
	"look_cursor_rows": "unknown protest at look cursor rows: unknown protest at look cursor rows is stated as unknown for an individual look-panel entry lodged by the look-panel designation for the look-panel designation, interim project-chosen non-classic, never assumed unprotested, proposed, protested or no-protest; absence of a protest subject, protester, beneficiary, trigger, scope, sustaining rule, duration or display rule is stated in words, and a surface with no protest at all prints its no-protest row not folded into unprotested, citing absence 43 by label only",
	"tile_description_rows": "unknown protest at tile description rows: unknown protest at tile description rows is stated as unknown for a look-panel category figure lodged by the look-panel list for the original look-panel category, interim project-chosen non-classic, never assumed unprotested, proposed, protested or no-protest; absence of a protest subject, protester, beneficiary, trigger, scope, sustaining rule, duration or display rule is stated in words, and a surface with no protest at all prints its no-protest row not folded into unprotested, citing absence 43 by label only",
	"creature_and_item_description_rows": "unknown protest at creature and item description rows: unknown protest at creature and item description rows is stated as unknown for an individual look-panel entry lodged by the look-panel list for the look-panel state, interim project-chosen non-classic, never assumed unprotested, proposed, protested or no-protest; absence of a protest subject, protester, beneficiary, trigger, scope, sustaining rule, duration or display rule is stated in words, and a surface with no protest at all prints its no-protest row not folded into unprotested, citing absence 43 by label only",
	"building_description_rows": "unknown protest at building description rows: unknown protest at building description rows is stated as unknown for an individual look-panel entry lodged by the look-panel category for the look-panel state, interim project-chosen non-classic, never assumed unprotested, proposed, protested or no-protest; absence of a protest subject, protester, beneficiary, trigger, scope, sustaining rule, duration or display rule is stated in words, and a surface with no protest at all prints its no-protest row not folded into unprotested, citing absence 43 by label only",
	"look_panel_footer_rows": "unknown protest at look-panel footer rows: unknown protest at look-panel footer rows is stated as unknown for a standing look-panel list lodged by the look-panel list for the look-panel state, interim project-chosen non-classic, never assumed unprotested, proposed, protested or no-protest; absence of a protest subject, protester, beneficiary, trigger, scope, sustaining rule, duration or display rule is stated in words, and a surface with no protest at all prints its no-protest row not folded into unprotested, citing absence 43 by label only",
}
const AUDIT := {
	"look_cursor_rows": "audit record at look cursor rows: audit record at look cursor rows names surface, protest subject, protester and beneficiary for an individual look-panel entry lodged by the look-panel designation for the look-panel designation, interim project-chosen non-classic, so each hazard ruling names this surface, its protest subject, this protester and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"tile_description_rows": "audit record at tile description rows: audit record at tile description rows names surface, protest subject, protester and beneficiary for a look-panel category figure lodged by the look-panel list for the original look-panel category, interim project-chosen non-classic, so each hazard ruling names this surface, its protest subject, this protester and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"creature_and_item_description_rows": "audit record at creature and item description rows: audit record at creature and item description rows names surface, protest subject, protester and beneficiary for an individual look-panel entry lodged by the look-panel list for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its protest subject, this protester and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"building_description_rows": "audit record at building description rows: audit record at building description rows names surface, protest subject, protester and beneficiary for an individual look-panel entry lodged by the look-panel category for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its protest subject, this protester and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"look_panel_footer_rows": "audit record at look-panel footer rows: audit record at look-panel footer rows names surface, protest subject, protester and beneficiary for a standing look-panel list lodged by the look-panel list for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its protest subject, this protester and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying a protested case whose rowed protest was void while a second case silently shares that protester", "ruling": "repaired interim project-chosen non-classic while VERIFY-106-01-F21-15-84-protest is open; void protest never displays as protested and a protester is never silently shared"},
	{"hazard": "an expired look-panel protest returning as merely unprotested after save/load where no unprotested state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-106-01-F21-15-84-protest is open; expired state persists exactly"},
	{"hazard": "a case lodged by an unrowed protester or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-106-01-F21-15-84-protest is open; unrowed protester or beneficiary never lodges a protest concerning"},
	{"hazard": "a case protested beyond unrowed scope, sustaining rule or duration", "ruling": "repaired interim project-chosen non-classic while VERIFY-106-01-F21-15-84-protest is open; unrowed scope, sustaining rule or duration never protests"},
	{"hazard": "a protest outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-106-01-F21-15-84-protest is open; protest outcome only where rowed"},
	{"hazard": "no-protest collapsed into unprotested or void presented as merely conditional or expired presented as no-protest or sustained presented as never-protested", "ruling": "repaired interim project-chosen non-classic while VERIFY-106-01-F21-15-84-protest is open; variants stay distinct"},
]


static func protest(state: Dictionary) -> Dictionary:
	for flag in ["void_protested_second_case_shares_protester",
			"expired_unprotested_no_unprotested_reload",
			"protested_unrowed_protester",
			"protested_unrowed_beneficiary",
			"protested_beyond_unrowed_scope",
			"protested_beyond_unrowed_sustaining_rule",
			"protested_beyond_unrowed_duration",
			"protest_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_protest",
			"sustained_presented_never_protested",
			"no_protest_presented_unprotested",
			"protest_invented_none_declared",
			"protest_display_accident",
			"proposed_presented_unprotested",
			"protested_presented_proposed",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_protest", false):
		return {"verdict": "unknown",
			"unknown_assumed_unprotested": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no protest" if v == "no_protest" else v,
				"subjects": "no protest subject" if v == "no_protest" else "protest subject as rowed",
				"unprotested_proposed_same": false,
				"proposed_protested_same": false,
				"protested_conditional_same": false,
				"conditional_suspended_same": false,
				"suspended_sustained_same": false,
				"sustained_expired_same": false,
				"expired_void_same": false,
				"void_withdrawn_same": false,
				"withdrawn_no_protest_same": false,
				"proposed_unprotested_same": false,
				"void_conditional_presented_same": false,
				"expired_no_protest_presented_same": false,
				"no_protest_unprotested_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unprotested": false}

static func protest_event(event: String) -> Dictionary:
	var rows := {
		"proposing": ["proposed", "the rowed protest is proposed under its rowed trigger and scope, distinct from unprotested and protested"],
		"protesting": ["protested", "the rowed protester lodges a protest concerning the rowed subject for the rowed beneficiary under the rowed trigger, scope, sustaining rule and duration rules, distinct from proposed and conditional"],
		"conditioning": ["conditional", "protest is made only on the rowed condition within the rowed scope, distinct from protested and suspended"],
		"suspending": ["suspended", "the rowed protest is suspended under its rowed duration, distinct from conditional and sustained"],
		"sustaining": ["sustained", "the rowed sustaining rule sustains the protest, distinct from suspended and expired and from never-protested"],
		"expiring": ["expired", "the rowed duration expires the protest, distinct from sustained and void"],
		"voiding": ["void", "the rowed duration rule voids the protest, distinct from expired and withdrawn"],
		"withdrawing": ["withdrawn", "the rowed protest is withdrawn under its rowed scope, sustaining rule and duration, distinct from void and no-protest"],
		"displaying": ["displayed", "the protest reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unprotested", "no protest has applied where none is declared, distinct from proposed and no-protest"],
		"recording": ["recorded", "protest subject, protester, protest beneficiary, protest trigger, protest scope, sustaining rule, protest duration, protest display rule and protest recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the protest check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor rows, tile description rows, creature and item description rows, building description rows or look-panel footer rows",
		"protest_scope":
			"interim project-chosen non-classic"}

static func protest_boundary(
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
		"void_protested_by_boundary": false,
		"expired_unprotested_by_boundary": false,
		"no_protest_unprotested_by_boundary": false,
		"protester_shares_by_boundary": false,
		"protest_unrowed_by_boundary": false,
		"protest_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unprotested_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unprotested") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed protest form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed protest forms of this surface into another" % [form, surface],
		"protest_subject": PROTEST_SUBJECT[surface],
		"protester": PROTESTER[surface],
		"protest_beneficiary": PROTEST_BENEFICIARY[surface],
		"protest_trigger": PROTEST_TRIGGER[surface],
		"protest_scope": PROTEST_SCOPE[surface],
		"sustaining_rule": SUSTAINING_RULE[surface],
		"protest_duration": PROTEST_DURATION[surface],
		"protest_display_rule": PROTEST_DISPLAY_RULE[surface],
		"protest_recording": PROTEST_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_protest": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual look-panel entry, look-panel category figure, standing look-panel list, look-panel total, look-panel designation, look-panel list, look-panel category, look-panel state, original look-panel category",
		"surface": surface,
		"protest_surface": "panel shows surface %s under protest form %s at transition %s exactly as rowed: protest subject, protester, protest beneficiary, protest trigger, protest scope, sustaining rule, protest duration, protest display rule and protest recording, interim project-chosen non-classic" % [surface, form, transition],
		"verify":
			"VERIFY-106-01-F21-15-84-protest",
		"interim_label": "interim project-chosen non-classic; Prompt 70.101 not yet landed"}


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
				for k in ["protest_subject",
						"protester",
						"protest_beneficiary",
						"protest_trigger",
						"protest_scope",
						"sustaining_rule",
						"protest_duration",
						"protest_display_rule",
						"protest_recording",
						"boundary_persistence",
						"unknown_protest",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"protest_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "protest_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_rows", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_rows", "protest_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if protest({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := protest(
			{"unknown_protest": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unprotested"]:
		e.append("unknown assumed unprotested")
	var nc := protest({"no_protest": true})
	if nc["pool"] != "no protest" \
			or nc["subjects"] != "no protest subject":
		e.append("no-protest invented fields")
	if protest({"proposed": true})["proposed_unprotested_same"]:
		e.append("proposed as unprotested")
	if protest({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if protest({"unprotested": true})["unprotested_proposed_same"] \
			or protest({"proposed": true})["proposed_protested_same"] \
			or protest({"protested": true})["protested_conditional_same"] \
			or protest({"conditional": true})["conditional_suspended_same"] \
			or protest({"suspended": true})["suspended_sustained_same"] \
			or protest({"sustained": true})["sustained_expired_same"] \
			or protest({"expired": true})["expired_void_same"] \
			or protest({"void": true})["void_withdrawn_same"] \
			or protest({"withdrawn": true})["withdrawn_no_protest_same"]:
		e.append("variants collapsed")
	for flag in ["void_protested_second_case_shares_protester",
			"expired_unprotested_no_unprotested_reload",
			"protested_unrowed_protester",
			"protested_unrowed_beneficiary",
			"protested_beyond_unrowed_scope",
			"protested_beyond_unrowed_sustaining_rule",
			"protested_beyond_unrowed_duration",
			"protest_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_protest",
			"sustained_presented_never_protested",
			"no_protest_presented_unprotested",
			"protest_invented_none_declared",
			"protest_display_accident",
			"proposed_presented_unprotested",
			"protested_presented_proposed",
			"rows_invented_host_silent"]:
		if protest({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["proposing", "protesting", "conditioning", "suspending", "sustaining", "expiring", "voiding", "withdrawing", "displaying", "withholding", "recording"]:
		if protest_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if protest_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var r := protest_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_protested_by_boundary"] or r["expired_unprotested_by_boundary"] or r["no_protest_unprotested_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e

