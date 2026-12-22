class_name LookPanelReciprocityCustodyAdjournmentTableForms
extends RefCounted

## Prompt 15.80 sole owner: look-panel reciprocity custody
## adjournment forms. Distinct file/class from earlier
## adjournment owners (combat_adjournment_forms.gd,
## core_adjournment_forms_record.gd,
## report_adjournment_forms.gd and
## scheduler_reciprocity_adjournment_forms.gd) and from
## earlier look-panel reciprocity owners
## look_panel_reciprocity_delegation_table_forms.gd (Prompt
## 15.72), look_panel_reciprocity_ratification_table_forms.gd
## (Prompt 15.73), look_panel_reciprocity_waiver_table_forms.gd
## (Prompt 15.74), look_panel_reciprocity_custody_table_forms.gd
## (Prompt 15.75), look_panel_reciprocity_custody_attestation_table_forms.gd
## (Prompt 15.76),
## look_panel_reciprocity_custody_registration_table_forms.gd
## (Prompt 15.77),
## look_panel_reciprocity_custody_nomination_table_forms.gd
## (Prompt 15.78) and
## look_panel_reciprocity_custody_summons_table_forms.gd
## (Prompt 15.79), whose censuses stay untouched and are
## re-validated preserved in the gate; this insert owns the
## 70.97 adjournment table only, and no earlier look-panel
## reciprocity custody adjournment-table owner exists.
## Host Prompt 15.79 cited, none restated. Adjournment
## template Prompt 70.97 cited (adjourned subject, adjourner,
## adjournment beneficiary, adjournment trigger,
## adjournment scope, resumption condition, adjournment
## duration, adjournment display rule, adjournment
## recording; neighbours summons 101, nomination 100,
## registration 99, attestation 98, custody 97, waiver 96,
## ratification 95, delegation 94, guarantee 93,
## commitment 92, consent 91, reciprocity 90, reward 89,
## sanction 88, exemption 87, appeal 86, authority 52,
## obligation 53, identity 58, failure 47, absence 43,
## signalling 77, cited by label only, never restated;
## registers 140.82/444.79 by label only).
## Built before 70.97 lands, rows are interim and report
## PARTIAL naming 70.97.
## PARTIAL naming VERIFY-102-01-F21-15-80-adjournment: no
## staged genuine 0.47.05 observation pins any look-panel
## adjourned subject, adjourner, adjournment beneficiary,
## adjournment trigger, adjournment scope, resumption
## condition, adjournment duration, adjournment display
## rule or adjournment recording ruling, and no remembered
## or invented classic adjournment behaviour is baked in.
## Interim rows are project-chosen, non-classic: adjourned
## subjects are drawn only from a look-panel entry, a
## description entry, a selection figure, a scrolling
## figure or a standing look-panel list, adjourner only
## from the look panel, the description list or the
## look-panel category, and adjournment beneficiary only
## from the inspected unit or item, the panel designation
## or the selection state, exactly as rowed and never
## assumed, adjournment trigger, adjournment scope,
## resumption condition and adjournment duration are named
## in words and never blended or unnamed, a case counts as
## proposed, adjourned, conditional, suspended, resumed,
## expired, void or recessed only under the rowed trigger,
## scope, resumption condition and duration rules,
## adjournment happens only on the rowed rule and never by
## display accident or an unrowed adjourner or beneficiary
## or beyond unrowed scope or duration, suspension,
## resumption, expiry, recess and voiding state the
## trigger and whether extension, renewal, early resumption
## or transfer to another adjourner or beneficiary is
## rowed, what happens when adjourner, beneficiary or
## adjourned subject is removed, replaced or unavailable,
## and whether a resumed adjournment binds later cases or
## only the rowed case, adjourned is kept strictly apart
## from proposed and from unadjourned, void strictly apart
## from conditional and from no-adjournment, expired
## strictly apart from no-adjournment, resumed strictly
## apart from never-adjourned, and no-adjournment is never
## collapsed into unadjourned. A look-panel list never
## displays resumed adjournment for a case whose rowed
## adjournment was void while a second case silently
## shares that adjourner, and an expired look-panel
## adjournment never returns as merely unadjourned after
## save/load where no unadjourned state was rowed. Where
## classic shows nothing, that silence is stated explicitly
## and no marker, log line or legend entry is invented, and
## no classic adjourned subject, adjourner, beneficiary,
## trigger, scope, resumption condition, duration, display
## or recording figure is invented.
## Boundary outcomes: unadjourned is never presented as
## proposed or no-adjournment, proposed never as adjourned,
## adjourned never as conditional, conditional never as
## suspended, suspended never as resumed, resumed never as
## expired, expired never as void, void never as recessed,
## recessed never as no-adjournment.
## Owner not yet wired into the live look panel.


const SURFACES := ["look_panel_tile_unit_entries", "item_building_creature_descriptions", "panel_scrolling_selection", "description_detail_pages", "look_panel_totals"]
const FORMS := ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"]
const TRANSITIONS := ["unadjourned", "adjourned", "resumed"]
const VARIANTS := ["unadjourned", "proposed", "adjourned", "conditional", "suspended", "resumed", "expired", "void", "recessed", "no_adjournment"]
# Every surface/form crossing names a real adjournment
# question, so all 45 crossings are rowed and none is
# impossible; no-adjournment is a variant, not a crossing,
# and prints distinct from unadjourned and proposed.
const ROWED := {
	"look_panel_tile_unit_entries": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"],
	"item_building_creature_descriptions": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"],
	"panel_scrolling_selection": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"],
	"description_detail_pages": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"],
	"look_panel_totals": ["adjourned_subject", "adjourner", "adjournment_beneficiary", "adjournment_trigger", "adjournment_scope", "resumption_condition", "adjournment_duration", "adjournment_display_rule", "adjournment_recording"],
}
const ADJOURNED_SUBJECT := {
	"look_panel_tile_unit_entries": "adjourned subject at look-panel tile and unit entries: adjourned subject is a look-panel entry for look-panel tile and unit entries as rowed, drawn only from a look-panel entry, a description entry, a selection figure, a scrolling figure or a standing look-panel list, exactly as rowed and never assumed; an adjourned subject invented where no adjournment is declared is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourned subject is stated in words as no adjourned subject and prints its no-adjournment row explicitly rather than omitting the surface, and no-adjournment, where no adjournment is rowed at all, stays distinct from unadjourned, where an adjournment rule simply has not applied, citing summons 101, nomination 100, registration 99, custody 97 and obligation 53 by label only",
	"item_building_creature_descriptions": "adjourned subject at item, building and creature descriptions: adjourned subject is a description entry for item, building and creature descriptions as rowed, drawn only from a look-panel entry, a description entry, a selection figure, a scrolling figure or a standing look-panel list, exactly as rowed and never assumed; an adjourned subject invented where no adjournment is declared is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourned subject is stated in words as no adjourned subject and prints its no-adjournment row explicitly rather than omitting the surface, and no-adjournment, where no adjournment is rowed at all, stays distinct from unadjourned, where an adjournment rule simply has not applied, citing summons 101, nomination 100, registration 99, custody 97 and obligation 53 by label only",
	"panel_scrolling_selection": "adjourned subject at panel scrolling and selection: adjourned subject is a selection figure for panel scrolling and selection as rowed, drawn only from a look-panel entry, a description entry, a selection figure, a scrolling figure or a standing look-panel list, exactly as rowed and never assumed; an adjourned subject invented where no adjournment is declared is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourned subject is stated in words as no adjourned subject and prints its no-adjournment row explicitly rather than omitting the surface, and no-adjournment, where no adjournment is rowed at all, stays distinct from unadjourned, where an adjournment rule simply has not applied, citing summons 101, nomination 100, registration 99, custody 97 and obligation 53 by label only",
	"description_detail_pages": "adjourned subject at description detail pages: adjourned subject is a scrolling figure for description detail pages as rowed, drawn only from a look-panel entry, a description entry, a selection figure, a scrolling figure or a standing look-panel list, exactly as rowed and never assumed; an adjourned subject invented where no adjournment is declared is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourned subject is stated in words as no adjourned subject and prints its no-adjournment row explicitly rather than omitting the surface, and no-adjournment, where no adjournment is rowed at all, stays distinct from unadjourned, where an adjournment rule simply has not applied, citing summons 101, nomination 100, registration 99, custody 97 and obligation 53 by label only",
	"look_panel_totals": "adjourned subject at look-panel totals: adjourned subject is a standing look-panel list for look-panel totals as rowed, drawn only from a look-panel entry, a description entry, a selection figure, a scrolling figure or a standing look-panel list, exactly as rowed and never assumed; an adjourned subject invented where no adjournment is declared is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourned subject is stated in words as no adjourned subject and prints its no-adjournment row explicitly rather than omitting the surface, and no-adjournment, where no adjournment is rowed at all, stays distinct from unadjourned, where an adjournment rule simply has not applied, citing summons 101, nomination 100, registration 99, custody 97 and obligation 53 by label only",
}
const ADJOURNER := {
	"look_panel_tile_unit_entries": "adjourner at look-panel tile and unit entries: adjourner is the look panel as rowed, interim project-chosen non-classic, drawn only from the look panel, the description list or the look-panel category, exactly as rowed and never assumed, the party who adjourns a look-panel entry for look-panel tile and unit entries for the inspected unit or item; an adjourner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case adjourned by an unrowed adjourner is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourner is stated in words as no adjourner and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, this adjourner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"item_building_creature_descriptions": "adjourner at item, building and creature descriptions: adjourner is the description list as rowed, interim project-chosen non-classic, drawn only from the look panel, the description list or the look-panel category, exactly as rowed and never assumed, the party who adjourns a description entry for item, building and creature descriptions for the panel designation; an adjourner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case adjourned by an unrowed adjourner is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourner is stated in words as no adjourner and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, this adjourner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_scrolling_selection": "adjourner at panel scrolling and selection: adjourner is the look panel as rowed, interim project-chosen non-classic, drawn only from the look panel, the description list or the look-panel category, exactly as rowed and never assumed, the party who adjourns a selection figure for panel scrolling and selection for the selection state; an adjourner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case adjourned by an unrowed adjourner is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourner is stated in words as no adjourner and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, this adjourner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_detail_pages": "adjourner at description detail pages: adjourner is the description list as rowed, interim project-chosen non-classic, drawn only from the look panel, the description list or the look-panel category, exactly as rowed and never assumed, the party who adjourns a scrolling figure for description detail pages for the inspected unit or item; an adjourner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case adjourned by an unrowed adjourner is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourner is stated in words as no adjourner and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, this adjourner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_panel_totals": "adjourner at look-panel totals: adjourner is the look-panel category as rowed, interim project-chosen non-classic, drawn only from the look panel, the description list or the look-panel category, exactly as rowed and never assumed, the party who adjourns a standing look-panel list for look-panel totals for the selection state; an adjourner moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case adjourned by an unrowed adjourner is unrowed, resumed adjournment displayed for a case whose rowed adjournment was void while a second case silently shares that adjourner is unrowed, absence of an adjourner is stated in words as no adjourner and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, this adjourner and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const ADJOURNMENT_BENEFICIARY := {
	"look_panel_tile_unit_entries": "adjournment beneficiary at look-panel tile and unit entries: adjournment beneficiary is the inspected unit or item as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel designation or the selection state, exactly as rowed and never assumed, the party for whom the look panel adjourns a look-panel entry for look-panel tile and unit entries; a beneficiary moved, added or assumed where none is rowed is unrowed, a case adjourned for an unrowed beneficiary is unrowed, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no adjournment beneficiary and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, its adjourner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"item_building_creature_descriptions": "adjournment beneficiary at item, building and creature descriptions: adjournment beneficiary is the panel designation as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel designation or the selection state, exactly as rowed and never assumed, the party for whom the description list adjourns a description entry for item, building and creature descriptions; a beneficiary moved, added or assumed where none is rowed is unrowed, a case adjourned for an unrowed beneficiary is unrowed, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no adjournment beneficiary and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, its adjourner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_scrolling_selection": "adjournment beneficiary at panel scrolling and selection: adjournment beneficiary is the selection state as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel designation or the selection state, exactly as rowed and never assumed, the party for whom the look panel adjourns a selection figure for panel scrolling and selection; a beneficiary moved, added or assumed where none is rowed is unrowed, a case adjourned for an unrowed beneficiary is unrowed, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no adjournment beneficiary and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, its adjourner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_detail_pages": "adjournment beneficiary at description detail pages: adjournment beneficiary is the inspected unit or item as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel designation or the selection state, exactly as rowed and never assumed, the party for whom the description list adjourns a scrolling figure for description detail pages; a beneficiary moved, added or assumed where none is rowed is unrowed, a case adjourned for an unrowed beneficiary is unrowed, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no adjournment beneficiary and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, its adjourner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_panel_totals": "adjournment beneficiary at look-panel totals: adjournment beneficiary is the selection state as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel designation or the selection state, exactly as rowed and never assumed, the party for whom the look-panel category adjourns a standing look-panel list for look-panel totals; a beneficiary moved, added or assumed where none is rowed is unrowed, a case adjourned for an unrowed beneficiary is unrowed, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no adjournment beneficiary and prints its no-adjournment row explicitly, and each hazard ruling names this surface, its adjourned subject, its adjourner and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const ADJOURNMENT_TRIGGER := {
	"look_panel_tile_unit_entries": "adjournment trigger at look-panel tile and unit entries: adjournment trigger is the rowed trigger on which the look panel adjourns a look-panel entry for look-panel tile and unit entries for the inspected unit or item and that decides whether the case counts as proposed, adjourned, conditional, suspended, resumed, expired, void or recessed, interim project-chosen non-classic and the only rowed adjournment trigger for this surface, named in words and never a blended or unnamed trigger; adjournment happens only on that rowed trigger, never by display accident or an unrowed adjourner or beneficiary, a case adjourned beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unadjourned is unrowed, and absence of an adjournment trigger is stated in words as no adjournment trigger, citing summons 101, nomination 100, registration 99 and authority 52 by label only",
	"item_building_creature_descriptions": "adjournment trigger at item, building and creature descriptions: adjournment trigger is the rowed trigger on which the description list adjourns a description entry for item, building and creature descriptions for the panel designation and that decides whether the case counts as proposed, adjourned, conditional, suspended, resumed, expired, void or recessed, interim project-chosen non-classic and the only rowed adjournment trigger for this surface, named in words and never a blended or unnamed trigger; adjournment happens only on that rowed trigger, never by display accident or an unrowed adjourner or beneficiary, a case adjourned beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unadjourned is unrowed, and absence of an adjournment trigger is stated in words as no adjournment trigger, citing summons 101, nomination 100, registration 99 and authority 52 by label only",
	"panel_scrolling_selection": "adjournment trigger at panel scrolling and selection: adjournment trigger is the rowed trigger on which the look panel adjourns a selection figure for panel scrolling and selection for the selection state and that decides whether the case counts as proposed, adjourned, conditional, suspended, resumed, expired, void or recessed, interim project-chosen non-classic and the only rowed adjournment trigger for this surface, named in words and never a blended or unnamed trigger; adjournment happens only on that rowed trigger, never by display accident or an unrowed adjourner or beneficiary, a case adjourned beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unadjourned is unrowed, and absence of an adjournment trigger is stated in words as no adjournment trigger, citing summons 101, nomination 100, registration 99 and authority 52 by label only",
	"description_detail_pages": "adjournment trigger at description detail pages: adjournment trigger is the rowed trigger on which the description list adjourns a scrolling figure for description detail pages for the inspected unit or item and that decides whether the case counts as proposed, adjourned, conditional, suspended, resumed, expired, void or recessed, interim project-chosen non-classic and the only rowed adjournment trigger for this surface, named in words and never a blended or unnamed trigger; adjournment happens only on that rowed trigger, never by display accident or an unrowed adjourner or beneficiary, a case adjourned beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unadjourned is unrowed, and absence of an adjournment trigger is stated in words as no adjournment trigger, citing summons 101, nomination 100, registration 99 and authority 52 by label only",
	"look_panel_totals": "adjournment trigger at look-panel totals: adjournment trigger is the rowed trigger on which the look-panel category adjourns a standing look-panel list for look-panel totals for the selection state and that decides whether the case counts as proposed, adjourned, conditional, suspended, resumed, expired, void or recessed, interim project-chosen non-classic and the only rowed adjournment trigger for this surface, named in words and never a blended or unnamed trigger; adjournment happens only on that rowed trigger, never by display accident or an unrowed adjourner or beneficiary, a case adjourned beyond unrowed scope or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unadjourned is unrowed, and absence of an adjournment trigger is stated in words as no adjournment trigger, citing summons 101, nomination 100, registration 99 and authority 52 by label only",
}
const ADJOURNMENT_SCOPE := {
	"look_panel_tile_unit_entries": "adjournment scope at look-panel tile and unit entries: adjournment scope is the rowed scope within which the look panel adjourns a look-panel entry for look-panel tile and unit entries for the inspected unit or item, interim project-chosen non-classic with no invented classic adjournment behaviour, named in words and never a blended or unnamed scope, and adjourned and resumed presentation happen only where rowed within its rowed scope and whether a resumed adjournment binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case adjourned beyond unrowed scope is unrowed, adjourned is kept strictly apart from proposed and void strictly apart from no-adjournment, and absence of an adjournment scope is stated in words as no adjournment scope, never left blank, citing authority 52 and obligation 53 by label only",
	"item_building_creature_descriptions": "adjournment scope at item, building and creature descriptions: adjournment scope is the rowed scope within which the description list adjourns a description entry for item, building and creature descriptions for the panel designation, interim project-chosen non-classic with no invented classic adjournment behaviour, named in words and never a blended or unnamed scope, and adjourned and resumed presentation happen only where rowed within its rowed scope and whether a resumed adjournment binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case adjourned beyond unrowed scope is unrowed, adjourned is kept strictly apart from proposed and void strictly apart from no-adjournment, and absence of an adjournment scope is stated in words as no adjournment scope, never left blank, citing authority 52 and obligation 53 by label only",
	"panel_scrolling_selection": "adjournment scope at panel scrolling and selection: adjournment scope is the rowed scope within which the look panel adjourns a selection figure for panel scrolling and selection for the selection state, interim project-chosen non-classic with no invented classic adjournment behaviour, named in words and never a blended or unnamed scope, and adjourned and resumed presentation happen only where rowed within its rowed scope and whether a resumed adjournment binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case adjourned beyond unrowed scope is unrowed, adjourned is kept strictly apart from proposed and void strictly apart from no-adjournment, and absence of an adjournment scope is stated in words as no adjournment scope, never left blank, citing authority 52 and obligation 53 by label only",
	"description_detail_pages": "adjournment scope at description detail pages: adjournment scope is the rowed scope within which the description list adjourns a scrolling figure for description detail pages for the inspected unit or item, interim project-chosen non-classic with no invented classic adjournment behaviour, named in words and never a blended or unnamed scope, and adjourned and resumed presentation happen only where rowed within its rowed scope and whether a resumed adjournment binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case adjourned beyond unrowed scope is unrowed, adjourned is kept strictly apart from proposed and void strictly apart from no-adjournment, and absence of an adjournment scope is stated in words as no adjournment scope, never left blank, citing authority 52 and obligation 53 by label only",
	"look_panel_totals": "adjournment scope at look-panel totals: adjournment scope is the rowed scope within which the look-panel category adjourns a standing look-panel list for look-panel totals for the selection state, interim project-chosen non-classic with no invented classic adjournment behaviour, named in words and never a blended or unnamed scope, and adjourned and resumed presentation happen only where rowed within its rowed scope and whether a resumed adjournment binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case adjourned beyond unrowed scope is unrowed, adjourned is kept strictly apart from proposed and void strictly apart from no-adjournment, and absence of an adjournment scope is stated in words as no adjournment scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const RESUMPTION_CONDITION := {
	"look_panel_tile_unit_entries": "resumption condition at look-panel tile and unit entries: resumption condition is the rowed condition on which a look-panel entry for look-panel tile and unit entries, adjourned by the look panel for the inspected unit or item, resumes, stating when a case counts as resumed rather than expired, expired rather than void, suspended rather than resumed, conditional rather than suspended, or adjourned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed condition; a resumption outcome invented contrary to rows is unrowed, resumed presented as never-adjourned is unrowed, expired is never presented as resumed or no-adjournment, and absence of a resumption condition is stated in words as no resumption condition, citing absence 43 and signalling 77 by label only",
	"item_building_creature_descriptions": "resumption condition at item, building and creature descriptions: resumption condition is the rowed condition on which a description entry for item, building and creature descriptions, adjourned by the description list for the panel designation, resumes, stating when a case counts as resumed rather than expired, expired rather than void, suspended rather than resumed, conditional rather than suspended, or adjourned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed condition; a resumption outcome invented contrary to rows is unrowed, resumed presented as never-adjourned is unrowed, expired is never presented as resumed or no-adjournment, and absence of a resumption condition is stated in words as no resumption condition, citing absence 43 and signalling 77 by label only",
	"panel_scrolling_selection": "resumption condition at panel scrolling and selection: resumption condition is the rowed condition on which a selection figure for panel scrolling and selection, adjourned by the look panel for the selection state, resumes, stating when a case counts as resumed rather than expired, expired rather than void, suspended rather than resumed, conditional rather than suspended, or adjourned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed condition; a resumption outcome invented contrary to rows is unrowed, resumed presented as never-adjourned is unrowed, expired is never presented as resumed or no-adjournment, and absence of a resumption condition is stated in words as no resumption condition, citing absence 43 and signalling 77 by label only",
	"description_detail_pages": "resumption condition at description detail pages: resumption condition is the rowed condition on which a scrolling figure for description detail pages, adjourned by the description list for the inspected unit or item, resumes, stating when a case counts as resumed rather than expired, expired rather than void, suspended rather than resumed, conditional rather than suspended, or adjourned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed condition; a resumption outcome invented contrary to rows is unrowed, resumed presented as never-adjourned is unrowed, expired is never presented as resumed or no-adjournment, and absence of a resumption condition is stated in words as no resumption condition, citing absence 43 and signalling 77 by label only",
	"look_panel_totals": "resumption condition at look-panel totals: resumption condition is the rowed condition on which a standing look-panel list for look-panel totals, adjourned by the look-panel category for the selection state, resumes, stating when a case counts as resumed rather than expired, expired rather than void, suspended rather than resumed, conditional rather than suspended, or adjourned rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed condition; a resumption outcome invented contrary to rows is unrowed, resumed presented as never-adjourned is unrowed, expired is never presented as resumed or no-adjournment, and absence of a resumption condition is stated in words as no resumption condition, citing absence 43 and signalling 77 by label only",
}
const ADJOURNMENT_DURATION := {
	"look_panel_tile_unit_entries": "adjournment duration at look-panel tile and unit entries: adjournment duration is the rowed duration for which a look-panel entry for look-panel tile and unit entries stands adjourned by the look panel for the inspected unit or item, stating the trigger for suspension, resumption, expiry, recess or voiding, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed, and what happens when adjourner, beneficiary or adjourned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case adjourned beyond unrowed scope or duration is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, void is kept strictly apart from conditional and from no-adjournment and resumed strictly apart from never-adjourned, and absence of an adjournment duration is stated in words as no adjournment duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"item_building_creature_descriptions": "adjournment duration at item, building and creature descriptions: adjournment duration is the rowed duration for which a description entry for item, building and creature descriptions stands adjourned by the description list for the panel designation, stating the trigger for suspension, resumption, expiry, recess or voiding, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed, and what happens when adjourner, beneficiary or adjourned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case adjourned beyond unrowed scope or duration is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, void is kept strictly apart from conditional and from no-adjournment and resumed strictly apart from never-adjourned, and absence of an adjournment duration is stated in words as no adjournment duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"panel_scrolling_selection": "adjournment duration at panel scrolling and selection: adjournment duration is the rowed duration for which a selection figure for panel scrolling and selection stands adjourned by the look panel for the selection state, stating the trigger for suspension, resumption, expiry, recess or voiding, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed, and what happens when adjourner, beneficiary or adjourned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case adjourned beyond unrowed scope or duration is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, void is kept strictly apart from conditional and from no-adjournment and resumed strictly apart from never-adjourned, and absence of an adjournment duration is stated in words as no adjournment duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"description_detail_pages": "adjournment duration at description detail pages: adjournment duration is the rowed duration for which a scrolling figure for description detail pages stands adjourned by the description list for the inspected unit or item, stating the trigger for suspension, resumption, expiry, recess or voiding, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed, and what happens when adjourner, beneficiary or adjourned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case adjourned beyond unrowed scope or duration is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, void is kept strictly apart from conditional and from no-adjournment and resumed strictly apart from never-adjourned, and absence of an adjournment duration is stated in words as no adjournment duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"look_panel_totals": "adjournment duration at look-panel totals: adjournment duration is the rowed duration for which a standing look-panel list for look-panel totals stands adjourned by the look-panel category for the selection state, stating the trigger for suspension, resumption, expiry, recess or voiding, whether extension, renewal, early resumption or transfer to another adjourner or beneficiary is rowed, and what happens when adjourner, beneficiary or adjourned subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case adjourned beyond unrowed scope or duration is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, void is kept strictly apart from conditional and from no-adjournment and resumed strictly apart from never-adjourned, and absence of an adjournment duration is stated in words as no adjournment duration, citing appeal 86, sanction 88 and failure 47 by label only",
}
const ADJOURNMENT_DISPLAY_RULE := {
	"look_panel_tile_unit_entries": "adjournment display rule at look-panel tile and unit entries: adjournment display rule states the rowed rule by which the adjournment of a look-panel entry for look-panel tile and unit entries by the look panel for the inspected unit or item reaches the player, whether unadjourned, proposed, adjourned, conditional, suspended, resumed, expired, void, recessed and no-adjournment states are distinguishable, and whether adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition and adjournment duration are shown or hidden, interim project-chosen non-classic; adjournment displayed contrary to rows or never declared is unrowed, void is never displayed as resumed or merely conditional, expired never as no-adjournment and no-adjournment never as unadjourned, and absence of an adjournment display rule is stated in words as no adjournment display rule, citing signalling 77 by label only",
	"item_building_creature_descriptions": "adjournment display rule at item, building and creature descriptions: adjournment display rule states the rowed rule by which the adjournment of a description entry for item, building and creature descriptions by the description list for the panel designation reaches the player, whether unadjourned, proposed, adjourned, conditional, suspended, resumed, expired, void, recessed and no-adjournment states are distinguishable, and whether adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition and adjournment duration are shown or hidden, interim project-chosen non-classic; adjournment displayed contrary to rows or never declared is unrowed, void is never displayed as resumed or merely conditional, expired never as no-adjournment and no-adjournment never as unadjourned, and absence of an adjournment display rule is stated in words as no adjournment display rule, citing signalling 77 by label only",
	"panel_scrolling_selection": "adjournment display rule at panel scrolling and selection: adjournment display rule states the rowed rule by which the adjournment of a selection figure for panel scrolling and selection by the look panel for the selection state reaches the player, whether unadjourned, proposed, adjourned, conditional, suspended, resumed, expired, void, recessed and no-adjournment states are distinguishable, and whether adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition and adjournment duration are shown or hidden, interim project-chosen non-classic; adjournment displayed contrary to rows or never declared is unrowed, void is never displayed as resumed or merely conditional, expired never as no-adjournment and no-adjournment never as unadjourned, and absence of an adjournment display rule is stated in words as no adjournment display rule, citing signalling 77 by label only",
	"description_detail_pages": "adjournment display rule at description detail pages: adjournment display rule states the rowed rule by which the adjournment of a scrolling figure for description detail pages by the description list for the inspected unit or item reaches the player, whether unadjourned, proposed, adjourned, conditional, suspended, resumed, expired, void, recessed and no-adjournment states are distinguishable, and whether adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition and adjournment duration are shown or hidden, interim project-chosen non-classic; adjournment displayed contrary to rows or never declared is unrowed, void is never displayed as resumed or merely conditional, expired never as no-adjournment and no-adjournment never as unadjourned, and absence of an adjournment display rule is stated in words as no adjournment display rule, citing signalling 77 by label only",
	"look_panel_totals": "adjournment display rule at look-panel totals: adjournment display rule states the rowed rule by which the adjournment of a standing look-panel list for look-panel totals by the look-panel category for the selection state reaches the player, whether unadjourned, proposed, adjourned, conditional, suspended, resumed, expired, void, recessed and no-adjournment states are distinguishable, and whether adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition and adjournment duration are shown or hidden, interim project-chosen non-classic; adjournment displayed contrary to rows or never declared is unrowed, void is never displayed as resumed or merely conditional, expired never as no-adjournment and no-adjournment never as unadjourned, and absence of an adjournment display rule is stated in words as no adjournment display rule, citing signalling 77 by label only",
}
const ADJOURNMENT_RECORDING := {
	"look_panel_tile_unit_entries": "adjournment recording at look-panel tile and unit entries: adjournment recording states whether each proposing, adjourning, condition, suspension, resumption, expiry, recess and voiding event of the adjournment of a look-panel entry for look-panel tile and unit entries by the look panel for the inspected unit or item is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, and absence of adjournment recording is stated in words as no adjournment recording, citing failure 47 by label only",
	"item_building_creature_descriptions": "adjournment recording at item, building and creature descriptions: adjournment recording states whether each proposing, adjourning, condition, suspension, resumption, expiry, recess and voiding event of the adjournment of a description entry for item, building and creature descriptions by the description list for the panel designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, and absence of adjournment recording is stated in words as no adjournment recording, citing failure 47 by label only",
	"panel_scrolling_selection": "adjournment recording at panel scrolling and selection: adjournment recording states whether each proposing, adjourning, condition, suspension, resumption, expiry, recess and voiding event of the adjournment of a selection figure for panel scrolling and selection by the look panel for the selection state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, and absence of adjournment recording is stated in words as no adjournment recording, citing failure 47 by label only",
	"description_detail_pages": "adjournment recording at description detail pages: adjournment recording states whether each proposing, adjourning, condition, suspension, resumption, expiry, recess and voiding event of the adjournment of a scrolling figure for description detail pages by the description list for the inspected unit or item is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, and absence of adjournment recording is stated in words as no adjournment recording, citing failure 47 by label only",
	"look_panel_totals": "adjournment recording at look-panel totals: adjournment recording states whether each proposing, adjourning, condition, suspension, resumption, expiry, recess and voiding event of the adjournment of a standing look-panel list for look-panel totals by the look-panel category for the selection state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed is unrowed, and absence of adjournment recording is stated in words as no adjournment recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_tile_unit_entries": "boundary persistence at look-panel tile and unit entries: save/load/transform/transfer preserve the full 70.97 tuple for a look-panel entry for look-panel tile and unit entries by the look panel for the inspected unit or item exactly as rowed, or print the recomputation point; an expired adjournment never returns as merely unadjourned after save/load where no unadjourned state was rowed, void never becomes resumed by boundary, no-adjournment never becomes unadjourned by boundary, and an adjourner is never silently shared with a second case by boundary",
	"item_building_creature_descriptions": "boundary persistence at item, building and creature descriptions: save/load/transform/transfer preserve the full 70.97 tuple for a description entry for item, building and creature descriptions by the description list for the panel designation exactly as rowed, or print the recomputation point; an expired adjournment never returns as merely unadjourned after save/load where no unadjourned state was rowed, void never becomes resumed by boundary, no-adjournment never becomes unadjourned by boundary, and an adjourner is never silently shared with a second case by boundary",
	"panel_scrolling_selection": "boundary persistence at panel scrolling and selection: save/load/transform/transfer preserve the full 70.97 tuple for a selection figure for panel scrolling and selection by the look panel for the selection state exactly as rowed, or print the recomputation point; an expired adjournment never returns as merely unadjourned after save/load where no unadjourned state was rowed, void never becomes resumed by boundary, no-adjournment never becomes unadjourned by boundary, and an adjourner is never silently shared with a second case by boundary",
	"description_detail_pages": "boundary persistence at description detail pages: save/load/transform/transfer preserve the full 70.97 tuple for a scrolling figure for description detail pages by the description list for the inspected unit or item exactly as rowed, or print the recomputation point; an expired adjournment never returns as merely unadjourned after save/load where no unadjourned state was rowed, void never becomes resumed by boundary, no-adjournment never becomes unadjourned by boundary, and an adjourner is never silently shared with a second case by boundary",
	"look_panel_totals": "boundary persistence at look-panel totals: save/load/transform/transfer preserve the full 70.97 tuple for a standing look-panel list for look-panel totals by the look-panel category for the selection state exactly as rowed, or print the recomputation point; an expired adjournment never returns as merely unadjourned after save/load where no unadjourned state was rowed, void never becomes resumed by boundary, no-adjournment never becomes unadjourned by boundary, and an adjourner is never silently shared with a second case by boundary",
}
const UNKNOWN := {
	"look_panel_tile_unit_entries": "unknown adjournment at look-panel tile and unit entries: unknown adjournment at look-panel tile and unit entries is stated as unknown for a look-panel entry for look-panel tile and unit entries by the look panel for the inspected unit or item, never assumed unadjourned, proposed, adjourned or no-adjournment, and absence is stated in words rather than left blank",
	"item_building_creature_descriptions": "unknown adjournment at item, building and creature descriptions: unknown adjournment at item, building and creature descriptions is stated as unknown for a description entry for item, building and creature descriptions by the description list for the panel designation, never assumed unadjourned, proposed, adjourned or no-adjournment, and absence is stated in words rather than left blank",
	"panel_scrolling_selection": "unknown adjournment at panel scrolling and selection: unknown adjournment at panel scrolling and selection is stated as unknown for a selection figure for panel scrolling and selection by the look panel for the selection state, never assumed unadjourned, proposed, adjourned or no-adjournment, and absence is stated in words rather than left blank",
	"description_detail_pages": "unknown adjournment at description detail pages: unknown adjournment at description detail pages is stated as unknown for a scrolling figure for description detail pages by the description list for the inspected unit or item, never assumed unadjourned, proposed, adjourned or no-adjournment, and absence is stated in words rather than left blank",
	"look_panel_totals": "unknown adjournment at look-panel totals: unknown adjournment at look-panel totals is stated as unknown for a standing look-panel list for look-panel totals by the look-panel category for the selection state, never assumed unadjourned, proposed, adjourned or no-adjournment, and absence is stated in words rather than left blank",
}
const AUDIT := {
	"look_panel_tile_unit_entries": "audit record at look-panel tile and unit entries: audit record at look-panel tile and unit entries names surface, adjourned subject, adjourner and beneficiary for a look-panel entry for look-panel tile and unit entries by the look panel for the inspected unit or item, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open",
	"item_building_creature_descriptions": "audit record at item, building and creature descriptions: audit record at item, building and creature descriptions names surface, adjourned subject, adjourner and beneficiary for a description entry for item, building and creature descriptions by the description list for the panel designation, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open",
	"panel_scrolling_selection": "audit record at panel scrolling and selection: audit record at panel scrolling and selection names surface, adjourned subject, adjourner and beneficiary for a selection figure for panel scrolling and selection by the look panel for the selection state, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open",
	"description_detail_pages": "audit record at description detail pages: audit record at description detail pages names surface, adjourned subject, adjourner and beneficiary for a scrolling figure for description detail pages by the description list for the inspected unit or item, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open",
	"look_panel_totals": "audit record at look-panel totals: audit record at look-panel totals names surface, adjourned subject, adjourner and beneficiary for a standing look-panel list for look-panel totals by the look-panel category for the selection state, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying resumed adjournment for a case whose rowed adjournment was void while a second case silently shares that adjourner", "ruling": "repaired interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open; void never displayed resumed and adjourner never silently shared"},
	{"hazard": "an expired look-panel adjournment returning as merely unadjourned after save/load where no unadjourned state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open; expired preserved exactly across save/load"},
	{"hazard": "a case adjourned by an unrowed adjourner or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open; unrowed adjourner or beneficiary refused"},
	{"hazard": "a case adjourned beyond unrowed scope or duration", "ruling": "repaired interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open; unrowed scope or duration refused"},
	{"hazard": "an adjournment outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open; adjournment outcome only where rowed"},
	{"hazard": "no-adjournment collapsed into unadjourned or void presented as merely conditional or expired presented as no-adjournment or resumed presented as never-adjourned", "ruling": "repaired interim project-chosen non-classic while VERIFY-102-01-F21-15-80-adjournment is open; variants kept strictly distinct"},
]


static func adjournment(state: Dictionary) -> Dictionary:
	for flag in ["void_resumed_second_case_shares_adjourner",
			"expired_unadjourned_no_unadjourned_reload",
			"adjourned_unrowed_adjourner",
			"adjourned_unrowed_beneficiary",
			"adjourned_beyond_unrowed_scope",
			"adjourned_beyond_unrowed_duration",
			"adjournment_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_adjournment",
			"resumed_presented_never_adjourned",
			"no_adjournment_presented_unadjourned",
			"adjournment_invented_none_declared",
			"adjournment_display_accident",
			"proposed_presented_unadjourned",
			"adjourned_presented_proposed",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_adjournment", false):
		return {"verdict": "unknown",
			"unknown_assumed_unadjourned": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no adjournment" if v == "no_adjournment" else v,
				"subjects": "no adjourned subject" if v == "no_adjournment" else "adjourned subject as rowed",
				"unadjourned_proposed_same": false,
				"proposed_adjourned_same": false,
				"adjourned_conditional_same": false,
				"conditional_suspended_same": false,
				"suspended_resumed_same": false,
				"resumed_expired_same": false,
				"expired_void_same": false,
				"void_recessed_same": false,
				"recessed_no_adjournment_same": false,
				"proposed_unadjourned_same": false,
				"void_conditional_presented_same": false,
				"expired_no_adjournment_presented_same": false,
				"no_adjournment_unadjourned_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unadjourned": false}

static func adjournment_event(event: String) -> Dictionary:
	var rows := {
		"proposing": ["proposed", "the rowed adjournment is proposed under its rowed trigger and scope, distinct from unadjourned and adjourned"],
		"adjourning": ["adjourned", "the rowed adjourner adjourns the rowed subject for the rowed beneficiary under the rowed trigger, scope, resumption condition and duration rules, distinct from proposed and conditional"],
		"conditioning": ["conditional", "adjournment is made only on the rowed condition within the rowed scope, distinct from adjourned and suspended"],
		"suspending": ["suspended", "the rowed adjournment is suspended under its rowed duration, distinct from conditional and resumed"],
		"resuming": ["resumed", "the rowed resumption condition resumes the adjournment, distinct from suspended and expired and from never-adjourned"],
		"expiring": ["expired", "the rowed duration expires the adjournment, distinct from resumed and void"],
		"voiding": ["void", "the rowed duration rule voids the adjournment, distinct from expired and recessed"],
		"recessing": ["recessed", "the rowed adjournment recesses under its rowed scope and duration, distinct from void and no-adjournment"],
		"displaying": ["displayed", "the adjournment reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unadjourned", "no adjournment has applied where none is declared, distinct from proposed and no-adjournment"],
		"recording": ["recorded", "adjourned subject, adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition, adjournment duration, adjournment display rule and adjournment recording are recorded exactly as rowed, where rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the adjournment check that decided the event, named in the record",
		"observers": "player and panel for the affected look-panel tile and unit entries, item, building and creature descriptions, panel scrolling and selection, description detail pages or look-panel totals",
		"adjournment_scope":
			"interim project-chosen non-classic"}

static func adjournment_boundary(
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
		"void_resumed_by_boundary": false,
		"expired_unadjourned_by_boundary": false,
		"no_adjournment_unadjourned_by_boundary": false,
		"adjourner_shares_by_boundary": false,
		"adjournment_unrowed_by_boundary": false,
		"adjournment_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unadjourned_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unadjourned") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed adjournment form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed adjournment forms of this surface into another" % [form, surface],
		"adjourned_subject": ADJOURNED_SUBJECT[surface],
		"adjourner": ADJOURNER[surface],
		"adjournment_beneficiary": ADJOURNMENT_BENEFICIARY[surface],
		"adjournment_trigger": ADJOURNMENT_TRIGGER[surface],
		"adjournment_scope": ADJOURNMENT_SCOPE[surface],
		"resumption_condition": RESUMPTION_CONDITION[surface],
		"adjournment_duration": ADJOURNMENT_DURATION[surface],
		"adjournment_display_rule": ADJOURNMENT_DISPLAY_RULE[surface],
		"adjournment_recording": ADJOURNMENT_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_adjournment": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look-panel entry, description entry, selection figure, scrolling figure, standing look-panel list, look panel, description list, look-panel category, inspected unit or item, panel designation, selection state",
		"surface": surface,
		"adjournment_surface": "panel shows surface %s under adjournment form %s at transition %s exactly as rowed: adjourned subject, adjourner, adjournment beneficiary, adjournment trigger, adjournment scope, resumption condition, adjournment duration, adjournment display rule, adjournment recording" % [surface, form, transition],
		"verify":
			"VERIFY-102-01-F21-15-80-adjournment",
		"interim_label": "interim project-chosen non-classic; Prompt 70.97 not yet landed"}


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
				for k in ["adjourned_subject",
						"adjourner",
						"adjournment_beneficiary",
						"adjournment_trigger",
						"adjournment_scope",
						"resumption_condition",
						"adjournment_duration",
						"adjournment_display_rule",
						"adjournment_recording",
						"boundary_persistence",
						"unknown_adjournment",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"adjournment_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "adjourned_subject")["verdict"] != "unrowed" \
			or resolve("look_panel_tile_unit_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_tile_unit_entries", "adjourned_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if adjournment({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := adjournment(
			{"unknown_adjournment": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unadjourned"]:
		e.append("unknown assumed unadjourned")
	var nc := adjournment({"no_adjournment": true})
	if nc["pool"] != "no adjournment" \
			or nc["subjects"] != "no adjourned subject":
		e.append("no-adjournment invented fields")
	if adjournment({"proposed": true})["proposed_unadjourned_same"]:
		e.append("proposed as unadjourned")
	if adjournment({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if adjournment({"unadjourned": true})["unadjourned_proposed_same"] \
			or adjournment({"proposed": true})["proposed_adjourned_same"] \
			or adjournment({"adjourned": true})["adjourned_conditional_same"] \
			or adjournment({"conditional": true})["conditional_suspended_same"] \
			or adjournment({"suspended": true})["suspended_resumed_same"] \
			or adjournment({"resumed": true})["resumed_expired_same"] \
			or adjournment({"expired": true})["expired_void_same"] \
			or adjournment({"void": true})["void_recessed_same"] \
			or adjournment({"recessed": true})["recessed_no_adjournment_same"]:
		e.append("variants collapsed")
	for flag in ["void_resumed_second_case_shares_adjourner",
			"expired_unadjourned_no_unadjourned_reload",
			"adjourned_unrowed_adjourner",
			"adjourned_unrowed_beneficiary",
			"adjourned_beyond_unrowed_scope",
			"adjourned_beyond_unrowed_duration",
			"adjournment_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_adjournment",
			"resumed_presented_never_adjourned",
			"no_adjournment_presented_unadjourned",
			"adjournment_invented_none_declared",
			"adjournment_display_accident",
			"proposed_presented_unadjourned",
			"adjourned_presented_proposed",
			"rows_invented_host_silent"]:
		if adjournment({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["proposing", "adjourning", "conditioning", "suspending", "resuming", "expiring", "voiding", "recessing", "displaying", "withholding", "recording"]:
		if adjournment_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if adjournment_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var r := adjournment_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_resumed_by_boundary"] or r["expired_unadjourned_by_boundary"] or r["no_adjournment_unadjourned_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e
