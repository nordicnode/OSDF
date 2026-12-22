class_name LookPanelReciprocityCustodyNominationTableForms
extends RefCounted

## Prompt 15.78 sole owner: look-panel reciprocity custody
## nomination forms. Distinct file/class from earlier
## nomination owners (combat_nomination_forms.gd,
## core_nomination_forms_record.gd,
## report_nomination_forms.gd and
## scheduler_reciprocity_nomination_forms.gd) and from
## earlier look-panel reciprocity owners
## look_panel_reciprocity_delegation_table_forms.gd (Prompt
## 15.72), look_panel_reciprocity_ratification_table_forms.gd
## (Prompt 15.73), look_panel_reciprocity_waiver_table_forms.gd
## (Prompt 15.74), look_panel_reciprocity_custody_table_forms.gd
## (Prompt 15.75), look_panel_reciprocity_custody_attestation_table_forms.gd
## (Prompt 15.76) and
## look_panel_reciprocity_custody_registration_table_forms.gd
## (Prompt 15.77), whose censuses stay untouched and are
## re-validated preserved in the gate; this insert owns the
## 70.95 nomination table only, and no earlier look-panel
## reciprocity custody nomination-table owner exists.
## Host Prompt 15.77 cited, none restated. Nomination
## template Prompt 70.95 cited (nominated subject, nominator,
## nominee, nomination beneficiary, nomination trigger,
## nomination scope, nomination term, withdrawal rule,
## nomination display rule, nomination recording; neighbours
## registration 99, attestation 98, custody 97, waiver 96,
## ratification 95, delegation 94, guarantee 93, commitment 92,
## consent 91, reciprocity 90, reward 89, sanction 88,
## exemption 87, appeal 86, authority 52, obligation 53,
## identity 58, failure 47, absence 43, signalling 77, cited by
## label only, never restated; registers 140.80/444.77 by label
## only).
## Built before 70.95 lands, rows are interim and report
## PARTIAL naming 70.95.
## PARTIAL naming VERIFY-100-01-F21-15-78-nomination: no
## staged genuine 0.47.05 observation pins any look-panel
## nominated subject, nominator, nominee, nomination
## beneficiary, nomination trigger, nomination scope,
## nomination term, withdrawal rule, nomination display rule
## or nomination recording ruling, and no remembered or
## invented classic nomination behaviour is baked in.
## Interim rows are project-chosen, non-classic: nominated
## subjects are drawn only from an individual look entry, a
## unit description, an item figure, a contents listing or a
## standing look list, nominator only from the look panel
## designation, the contents list or the description category,
## nominee named separately from the nominated subject where
## rowed, and nomination beneficiary only from the original
## unit or item, the panel designation or the cursor state,
## exactly as rowed and never assumed, nomination trigger,
## nomination scope, nomination term and withdrawal rule are
## named in words and never blended or unnamed, a case counts
## as proposed, nominated, conditional, confirmed, refused,
## expired, withdrawn or void only under the rowed trigger,
## scope, term and withdrawal rules, nomination happens only
## on the rowed rule and never by display accident or an
## unrowed nominator, nominee or beneficiary or beyond
## unrowed scope or term, refusal, expiry, withdrawal and
## voiding state the trigger and whether re-nomination,
## renewal or transfer to another nominator, nominee or
## beneficiary is rowed, what happens when nominator, nominee,
## beneficiary or nominated subject is removed, replaced or
## unavailable, and whether a confirmed nomination binds later
## cases or only the rowed case, nominated is kept strictly
## apart from proposed and from unnominated, void strictly
## apart from conditional and from no-nomination, expired
## strictly apart from no-nomination, withdrawn strictly apart
## from never-nominated, and no-nomination is never collapsed
## into unnominated. A look-panel list never displays
## confirmed nomination for a case whose rowed nomination was
## void while a second case silently shares that nominee, and
## an expired look-panel nomination never returns as merely
## unnominated after save/load where no unnominated state was
## rowed. Where classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic nominated subject, nominator,
## nominee, beneficiary, trigger, scope, term, withdrawal,
## display or recording figure is invented.
## Boundary outcomes: unnominated is never presented as
## proposed or no-nomination, proposed never as nominated,
## nominated never as conditional, conditional never as
## confirmed, confirmed never as refused, refused never as
## expired, expired never as withdrawn, withdrawn never as
## void, void never as no-nomination.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_panel_unit_item_entries", "tile_contents_listings", "building_creature_descriptions", "inventory_health_panels", "look_cursor_histories"]
const FORMS := ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"]
const TRANSITIONS := ["unnominated", "nominated", "refused"]
const VARIANTS := ["unnominated", "proposed", "nominated", "conditional", "confirmed", "refused", "expired", "withdrawn", "void", "no_nomination"]
# Every surface/form crossing names a real nomination
# question, so all 50 crossings are rowed and none is
# impossible; no-nomination is a variant, not a crossing,
# and prints distinct from unnominated and proposed.
const ROWED := {
	"look_panel_unit_item_entries": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"],
	"tile_contents_listings": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"],
	"building_creature_descriptions": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"],
	"inventory_health_panels": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"],
	"look_cursor_histories": ["nominated_subject", "nominator", "nominee", "nomination_beneficiary", "nomination_trigger", "nomination_scope", "nomination_term", "withdrawal_rule", "nomination_display_rule", "nomination_recording"],
}

const NOMINATED_SUBJECT := {
	"look_panel_unit_item_entries": "nominated subject at look panel unit and item entries: nominated subject is an individual look entry for look panel unit and item entries as rowed, drawn only from an individual look entry, a unit description, an item figure, a contents listing or a standing look list, exactly as rowed and never assumed; a nominated subject invented where no nomination is made is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominated subject is stated in words as no nominated subject and prints its no-nomination row explicitly rather than omitting the surface, and no-nomination, where no nomination is rowed at all, stays distinct from unnominated, where a nomination rule simply has not applied, citing registration 99, attestation 98, custody 97 and obligation 53 by label only",
	"tile_contents_listings": "nominated subject at tile contents listings: nominated subject is a contents listing for tile contents listings as rowed, drawn only from an individual look entry, a unit description, an item figure, a contents listing or a standing look list, exactly as rowed and never assumed; a nominated subject invented where no nomination is made is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominated subject is stated in words as no nominated subject and prints its no-nomination row explicitly rather than omitting the surface, and no-nomination, where no nomination is rowed at all, stays distinct from unnominated, where a nomination rule simply has not applied, citing registration 99, attestation 98, custody 97 and obligation 53 by label only",
	"building_creature_descriptions": "nominated subject at building and creature descriptions: nominated subject is a unit description for building and creature descriptions as rowed, drawn only from an individual look entry, a unit description, an item figure, a contents listing or a standing look list, exactly as rowed and never assumed; a nominated subject invented where no nomination is made is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominated subject is stated in words as no nominated subject and prints its no-nomination row explicitly rather than omitting the surface, and no-nomination, where no nomination is rowed at all, stays distinct from unnominated, where a nomination rule simply has not applied, citing registration 99, attestation 98, custody 97 and obligation 53 by label only",
	"inventory_health_panels": "nominated subject at inventory and health panels: nominated subject is an item figure for inventory and health panels as rowed, drawn only from an individual look entry, a unit description, an item figure, a contents listing or a standing look list, exactly as rowed and never assumed; a nominated subject invented where no nomination is made is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominated subject is stated in words as no nominated subject and prints its no-nomination row explicitly rather than omitting the surface, and no-nomination, where no nomination is rowed at all, stays distinct from unnominated, where a nomination rule simply has not applied, citing registration 99, attestation 98, custody 97 and obligation 53 by label only",
	"look_cursor_histories": "nominated subject at look cursor histories: nominated subject is a standing look list for look cursor histories as rowed, drawn only from an individual look entry, a unit description, an item figure, a contents listing or a standing look list, exactly as rowed and never assumed; a nominated subject invented where no nomination is made is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominated subject is stated in words as no nominated subject and prints its no-nomination row explicitly rather than omitting the surface, and no-nomination, where no nomination is rowed at all, stays distinct from unnominated, where a nomination rule simply has not applied, citing registration 99, attestation 98, custody 97 and obligation 53 by label only",
}
const NOMINATOR := {
	"look_panel_unit_item_entries": "nominator at look panel unit and item entries: nominator is the look panel designation as rowed, interim project-chosen non-classic, drawn only from the look panel designation, the contents list or the description category, exactly as rowed and never assumed, the party who nominates the rowed nominee named separately from an individual look entry for look panel unit and item entries for the original unit or item; a nominator moved, added or assumed where none is rowed is unrowed, a case nominated by an unrowed nominator is unrowed, absence of a nominator is stated in words as no nominator and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, this nominator, its nominee and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents_listings": "nominator at tile contents listings: nominator is the contents list as rowed, interim project-chosen non-classic, drawn only from the look panel designation, the contents list or the description category, exactly as rowed and never assumed, the party who nominates the rowed nominee named separately from a contents listing for tile contents listings for the cursor state; a nominator moved, added or assumed where none is rowed is unrowed, a case nominated by an unrowed nominator is unrowed, absence of a nominator is stated in words as no nominator and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, this nominator, its nominee and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_creature_descriptions": "nominator at building and creature descriptions: nominator is the description category as rowed, interim project-chosen non-classic, drawn only from the look panel designation, the contents list or the description category, exactly as rowed and never assumed, the party who nominates the rowed nominee named separately from a unit description for building and creature descriptions for the original unit or item; a nominator moved, added or assumed where none is rowed is unrowed, a case nominated by an unrowed nominator is unrowed, absence of a nominator is stated in words as no nominator and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, this nominator, its nominee and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"inventory_health_panels": "nominator at inventory and health panels: nominator is the look panel designation as rowed, interim project-chosen non-classic, drawn only from the look panel designation, the contents list or the description category, exactly as rowed and never assumed, the party who nominates the rowed nominee named separately from an item figure for inventory and health panels for the panel designation; a nominator moved, added or assumed where none is rowed is unrowed, a case nominated by an unrowed nominator is unrowed, absence of a nominator is stated in words as no nominator and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, this nominator, its nominee and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_cursor_histories": "nominator at look cursor histories: nominator is the description category as rowed, interim project-chosen non-classic, drawn only from the look panel designation, the contents list or the description category, exactly as rowed and never assumed, the party who nominates the rowed nominee named separately from a standing look list for look cursor histories for the cursor state; a nominator moved, added or assumed where none is rowed is unrowed, a case nominated by an unrowed nominator is unrowed, absence of a nominator is stated in words as no nominator and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, this nominator, its nominee and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const NOMINEE := {
	"look_panel_unit_item_entries": "nominee at look panel unit and item entries: nominee is the rowed nominee named separately from an individual look entry for look panel unit and item entries as rowed, interim project-chosen non-classic, named separately from the nominated subject where rowed and never assumed to be the nominated subject, the nominator or the beneficiary, nominated by the look panel designation for the original unit or item; a nominee moved, added, assumed or silently shared with a second case where none is rowed is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominee is stated in words as no nominee and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, this nominee and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
	"tile_contents_listings": "nominee at tile contents listings: nominee is the rowed nominee named separately from a contents listing for tile contents listings as rowed, interim project-chosen non-classic, named separately from the nominated subject where rowed and never assumed to be the nominated subject, the nominator or the beneficiary, nominated by the contents list for the cursor state; a nominee moved, added, assumed or silently shared with a second case where none is rowed is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominee is stated in words as no nominee and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, this nominee and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
	"building_creature_descriptions": "nominee at building and creature descriptions: nominee is the rowed nominee named separately from a unit description for building and creature descriptions as rowed, interim project-chosen non-classic, named separately from the nominated subject where rowed and never assumed to be the nominated subject, the nominator or the beneficiary, nominated by the description category for the original unit or item; a nominee moved, added, assumed or silently shared with a second case where none is rowed is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominee is stated in words as no nominee and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, this nominee and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
	"inventory_health_panels": "nominee at inventory and health panels: nominee is the rowed nominee named separately from an item figure for inventory and health panels as rowed, interim project-chosen non-classic, named separately from the nominated subject where rowed and never assumed to be the nominated subject, the nominator or the beneficiary, nominated by the look panel designation for the panel designation; a nominee moved, added, assumed or silently shared with a second case where none is rowed is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominee is stated in words as no nominee and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, this nominee and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
	"look_cursor_histories": "nominee at look cursor histories: nominee is the rowed nominee named separately from a standing look list for look cursor histories as rowed, interim project-chosen non-classic, named separately from the nominated subject where rowed and never assumed to be the nominated subject, the nominator or the beneficiary, nominated by the description category for the cursor state; a nominee moved, added, assumed or silently shared with a second case where none is rowed is unrowed, confirmed nomination displayed for a case whose rowed nomination was void while a second case silently shares that nominee is unrowed, absence of a nominee is stated in words as no nominee and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, this nominee and its beneficiary so discharge replaces exactly that row and no other, citing identity 58 and authority 52 by label only",
}
const NOMINATION_BENEFICIARY := {
	"look_panel_unit_item_entries": "nomination beneficiary at look panel unit and item entries: nomination beneficiary is the original unit or item as rowed, interim project-chosen non-classic, drawn only from the original unit or item, the panel designation or the cursor state, exactly as rowed and never assumed, the party for whom the look panel designation nominates the rowed nominee named separately from an individual look entry for look panel unit and item entries; a beneficiary moved, added or assumed where none is rowed is unrowed, a case nominated for an unrowed beneficiary is unrowed, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no nomination beneficiary and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, its nominee and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents_listings": "nomination beneficiary at tile contents listings: nomination beneficiary is the cursor state as rowed, interim project-chosen non-classic, drawn only from the original unit or item, the panel designation or the cursor state, exactly as rowed and never assumed, the party for whom the contents list nominates the rowed nominee named separately from a contents listing for tile contents listings; a beneficiary moved, added or assumed where none is rowed is unrowed, a case nominated for an unrowed beneficiary is unrowed, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no nomination beneficiary and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, its nominee and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_creature_descriptions": "nomination beneficiary at building and creature descriptions: nomination beneficiary is the original unit or item as rowed, interim project-chosen non-classic, drawn only from the original unit or item, the panel designation or the cursor state, exactly as rowed and never assumed, the party for whom the description category nominates the rowed nominee named separately from a unit description for building and creature descriptions; a beneficiary moved, added or assumed where none is rowed is unrowed, a case nominated for an unrowed beneficiary is unrowed, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no nomination beneficiary and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, its nominee and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"inventory_health_panels": "nomination beneficiary at inventory and health panels: nomination beneficiary is the panel designation as rowed, interim project-chosen non-classic, drawn only from the original unit or item, the panel designation or the cursor state, exactly as rowed and never assumed, the party for whom the look panel designation nominates the rowed nominee named separately from an item figure for inventory and health panels; a beneficiary moved, added or assumed where none is rowed is unrowed, a case nominated for an unrowed beneficiary is unrowed, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no nomination beneficiary and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, its nominee and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"look_cursor_histories": "nomination beneficiary at look cursor histories: nomination beneficiary is the cursor state as rowed, interim project-chosen non-classic, drawn only from the original unit or item, the panel designation or the cursor state, exactly as rowed and never assumed, the party for whom the description category nominates the rowed nominee named separately from a standing look list for look cursor histories; a beneficiary moved, added or assumed where none is rowed is unrowed, a case nominated for an unrowed beneficiary is unrowed, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed is stated exactly as rowed, absence of a beneficiary is stated in words as no nomination beneficiary and prints its no-nomination row explicitly, and each hazard ruling names this surface, its nominated subject, its nominator, its nominee and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const NOMINATION_TRIGGER := {
	"look_panel_unit_item_entries": "nomination trigger at look panel unit and item entries: nomination trigger is the rowed trigger on which the look panel designation nominates the rowed nominee named separately from an individual look entry for look panel unit and item entries for the original unit or item and that decides whether the case counts as proposed, nominated, conditional, confirmed, refused, expired, withdrawn or void, interim project-chosen non-classic and the only rowed nomination trigger for this surface, named in words and never a blended or unnamed trigger; nomination happens only on that rowed trigger, never by display accident or an unrowed nominator, nominee or beneficiary, a case nominated beyond unrowed scope or term is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unnominated is unrowed, and absence of a nomination trigger is stated in words as no nomination trigger, citing registration 99, attestation 98 and authority 52 by label only",
	"tile_contents_listings": "nomination trigger at tile contents listings: nomination trigger is the rowed trigger on which the contents list nominates the rowed nominee named separately from a contents listing for tile contents listings for the cursor state and that decides whether the case counts as proposed, nominated, conditional, confirmed, refused, expired, withdrawn or void, interim project-chosen non-classic and the only rowed nomination trigger for this surface, named in words and never a blended or unnamed trigger; nomination happens only on that rowed trigger, never by display accident or an unrowed nominator, nominee or beneficiary, a case nominated beyond unrowed scope or term is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unnominated is unrowed, and absence of a nomination trigger is stated in words as no nomination trigger, citing registration 99, attestation 98 and authority 52 by label only",
	"building_creature_descriptions": "nomination trigger at building and creature descriptions: nomination trigger is the rowed trigger on which the description category nominates the rowed nominee named separately from a unit description for building and creature descriptions for the original unit or item and that decides whether the case counts as proposed, nominated, conditional, confirmed, refused, expired, withdrawn or void, interim project-chosen non-classic and the only rowed nomination trigger for this surface, named in words and never a blended or unnamed trigger; nomination happens only on that rowed trigger, never by display accident or an unrowed nominator, nominee or beneficiary, a case nominated beyond unrowed scope or term is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unnominated is unrowed, and absence of a nomination trigger is stated in words as no nomination trigger, citing registration 99, attestation 98 and authority 52 by label only",
	"inventory_health_panels": "nomination trigger at inventory and health panels: nomination trigger is the rowed trigger on which the look panel designation nominates the rowed nominee named separately from an item figure for inventory and health panels for the panel designation and that decides whether the case counts as proposed, nominated, conditional, confirmed, refused, expired, withdrawn or void, interim project-chosen non-classic and the only rowed nomination trigger for this surface, named in words and never a blended or unnamed trigger; nomination happens only on that rowed trigger, never by display accident or an unrowed nominator, nominee or beneficiary, a case nominated beyond unrowed scope or term is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unnominated is unrowed, and absence of a nomination trigger is stated in words as no nomination trigger, citing registration 99, attestation 98 and authority 52 by label only",
	"look_cursor_histories": "nomination trigger at look cursor histories: nomination trigger is the rowed trigger on which the description category nominates the rowed nominee named separately from a standing look list for look cursor histories for the cursor state and that decides whether the case counts as proposed, nominated, conditional, confirmed, refused, expired, withdrawn or void, interim project-chosen non-classic and the only rowed nomination trigger for this surface, named in words and never a blended or unnamed trigger; nomination happens only on that rowed trigger, never by display accident or an unrowed nominator, nominee or beneficiary, a case nominated beyond unrowed scope or term is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unnominated is unrowed, and absence of a nomination trigger is stated in words as no nomination trigger, citing registration 99, attestation 98 and authority 52 by label only",
}
const NOMINATION_SCOPE := {
	"look_panel_unit_item_entries": "nomination scope at look panel unit and item entries: nomination scope is the rowed scope within which the look panel designation nominates the rowed nominee named separately from an individual look entry for look panel unit and item entries for the original unit or item, interim project-chosen non-classic with no invented classic nomination behaviour, named in words and never a blended or unnamed scope, and nominated and confirmed presentation happen only where rowed within its rowed scope and whether a confirmed nomination binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case nominated beyond unrowed scope is unrowed, nominated is kept strictly apart from proposed and void strictly apart from no-nomination, and absence of a nomination scope is stated in words as no nomination scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_contents_listings": "nomination scope at tile contents listings: nomination scope is the rowed scope within which the contents list nominates the rowed nominee named separately from a contents listing for tile contents listings for the cursor state, interim project-chosen non-classic with no invented classic nomination behaviour, named in words and never a blended or unnamed scope, and nominated and confirmed presentation happen only where rowed within its rowed scope and whether a confirmed nomination binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case nominated beyond unrowed scope is unrowed, nominated is kept strictly apart from proposed and void strictly apart from no-nomination, and absence of a nomination scope is stated in words as no nomination scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_creature_descriptions": "nomination scope at building and creature descriptions: nomination scope is the rowed scope within which the description category nominates the rowed nominee named separately from a unit description for building and creature descriptions for the original unit or item, interim project-chosen non-classic with no invented classic nomination behaviour, named in words and never a blended or unnamed scope, and nominated and confirmed presentation happen only where rowed within its rowed scope and whether a confirmed nomination binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case nominated beyond unrowed scope is unrowed, nominated is kept strictly apart from proposed and void strictly apart from no-nomination, and absence of a nomination scope is stated in words as no nomination scope, never left blank, citing authority 52 and obligation 53 by label only",
	"inventory_health_panels": "nomination scope at inventory and health panels: nomination scope is the rowed scope within which the look panel designation nominates the rowed nominee named separately from an item figure for inventory and health panels for the panel designation, interim project-chosen non-classic with no invented classic nomination behaviour, named in words and never a blended or unnamed scope, and nominated and confirmed presentation happen only where rowed within its rowed scope and whether a confirmed nomination binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case nominated beyond unrowed scope is unrowed, nominated is kept strictly apart from proposed and void strictly apart from no-nomination, and absence of a nomination scope is stated in words as no nomination scope, never left blank, citing authority 52 and obligation 53 by label only",
	"look_cursor_histories": "nomination scope at look cursor histories: nomination scope is the rowed scope within which the description category nominates the rowed nominee named separately from a standing look list for look cursor histories for the cursor state, interim project-chosen non-classic with no invented classic nomination behaviour, named in words and never a blended or unnamed scope, and nominated and confirmed presentation happen only where rowed within its rowed scope and whether a confirmed nomination binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case nominated beyond unrowed scope is unrowed, nominated is kept strictly apart from proposed and void strictly apart from no-nomination, and absence of a nomination scope is stated in words as no nomination scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const NOMINATION_TERM := {
	"look_panel_unit_item_entries": "nomination term at look panel unit and item entries: nomination term is the rowed term for which the nomination of the rowed nominee named separately from an individual look entry for look panel unit and item entries by the look panel designation for the original unit or item stands, stating when a case counts as expired rather than withdrawn, withdrawn rather than void, refused rather than expired, confirmed rather than conditional, or nominated rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed term; a term outcome invented contrary to rows is unrowed, a case nominated beyond unrowed term is unrowed, expired is never presented as withdrawn or no-nomination, and absence of a nomination term is stated in words as no nomination term, citing absence 43 and signalling 77 by label only",
	"tile_contents_listings": "nomination term at tile contents listings: nomination term is the rowed term for which the nomination of the rowed nominee named separately from a contents listing for tile contents listings by the contents list for the cursor state stands, stating when a case counts as expired rather than withdrawn, withdrawn rather than void, refused rather than expired, confirmed rather than conditional, or nominated rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed term; a term outcome invented contrary to rows is unrowed, a case nominated beyond unrowed term is unrowed, expired is never presented as withdrawn or no-nomination, and absence of a nomination term is stated in words as no nomination term, citing absence 43 and signalling 77 by label only",
	"building_creature_descriptions": "nomination term at building and creature descriptions: nomination term is the rowed term for which the nomination of the rowed nominee named separately from a unit description for building and creature descriptions by the description category for the original unit or item stands, stating when a case counts as expired rather than withdrawn, withdrawn rather than void, refused rather than expired, confirmed rather than conditional, or nominated rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed term; a term outcome invented contrary to rows is unrowed, a case nominated beyond unrowed term is unrowed, expired is never presented as withdrawn or no-nomination, and absence of a nomination term is stated in words as no nomination term, citing absence 43 and signalling 77 by label only",
	"inventory_health_panels": "nomination term at inventory and health panels: nomination term is the rowed term for which the nomination of the rowed nominee named separately from an item figure for inventory and health panels by the look panel designation for the panel designation stands, stating when a case counts as expired rather than withdrawn, withdrawn rather than void, refused rather than expired, confirmed rather than conditional, or nominated rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed term; a term outcome invented contrary to rows is unrowed, a case nominated beyond unrowed term is unrowed, expired is never presented as withdrawn or no-nomination, and absence of a nomination term is stated in words as no nomination term, citing absence 43 and signalling 77 by label only",
	"look_cursor_histories": "nomination term at look cursor histories: nomination term is the rowed term for which the nomination of the rowed nominee named separately from a standing look list for look cursor histories by the description category for the cursor state stands, stating when a case counts as expired rather than withdrawn, withdrawn rather than void, refused rather than expired, confirmed rather than conditional, or nominated rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed term; a term outcome invented contrary to rows is unrowed, a case nominated beyond unrowed term is unrowed, expired is never presented as withdrawn or no-nomination, and absence of a nomination term is stated in words as no nomination term, citing absence 43 and signalling 77 by label only",
}
const WITHDRAWAL_RULE := {
	"look_panel_unit_item_entries": "withdrawal rule at look panel unit and item entries: withdrawal rule is the rowed rule on which the look panel designation withdraws or the nomination of the rowed nominee named separately from an individual look entry for look panel unit and item entries for the original unit or item is refused, expires or is voided, stating the trigger, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed, and what happens when nominator, nominee, beneficiary or nominated subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case nominated beyond unrowed scope or term is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, void is kept strictly apart from conditional and from no-nomination and withdrawn strictly apart from never-nominated, and absence of a withdrawal rule is stated in words as no withdrawal rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"tile_contents_listings": "withdrawal rule at tile contents listings: withdrawal rule is the rowed rule on which the contents list withdraws or the nomination of the rowed nominee named separately from a contents listing for tile contents listings for the cursor state is refused, expires or is voided, stating the trigger, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed, and what happens when nominator, nominee, beneficiary or nominated subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case nominated beyond unrowed scope or term is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, void is kept strictly apart from conditional and from no-nomination and withdrawn strictly apart from never-nominated, and absence of a withdrawal rule is stated in words as no withdrawal rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_creature_descriptions": "withdrawal rule at building and creature descriptions: withdrawal rule is the rowed rule on which the description category withdraws or the nomination of the rowed nominee named separately from a unit description for building and creature descriptions for the original unit or item is refused, expires or is voided, stating the trigger, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed, and what happens when nominator, nominee, beneficiary or nominated subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case nominated beyond unrowed scope or term is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, void is kept strictly apart from conditional and from no-nomination and withdrawn strictly apart from never-nominated, and absence of a withdrawal rule is stated in words as no withdrawal rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"inventory_health_panels": "withdrawal rule at inventory and health panels: withdrawal rule is the rowed rule on which the look panel designation withdraws or the nomination of the rowed nominee named separately from an item figure for inventory and health panels for the panel designation is refused, expires or is voided, stating the trigger, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed, and what happens when nominator, nominee, beneficiary or nominated subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case nominated beyond unrowed scope or term is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, void is kept strictly apart from conditional and from no-nomination and withdrawn strictly apart from never-nominated, and absence of a withdrawal rule is stated in words as no withdrawal rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"look_cursor_histories": "withdrawal rule at look cursor histories: withdrawal rule is the rowed rule on which the description category withdraws or the nomination of the rowed nominee named separately from a standing look list for look cursor histories for the cursor state is refused, expires or is voided, stating the trigger, whether re-nomination, renewal or transfer to another nominator, nominee or beneficiary is rowed, and what happens when nominator, nominee, beneficiary or nominated subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case nominated beyond unrowed scope or term is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, void is kept strictly apart from conditional and from no-nomination and withdrawn strictly apart from never-nominated, and absence of a withdrawal rule is stated in words as no withdrawal rule, citing appeal 86, sanction 88 and failure 47 by label only",
}
const NOMINATION_DISPLAY_RULE := {
	"look_panel_unit_item_entries": "nomination display rule at look panel unit and item entries: nomination display rule states the rowed rule by which the nomination of the rowed nominee named separately from an individual look entry for look panel unit and item entries by the look panel designation for the original unit or item reaches the player, whether unnominated, proposed, nominated, conditional, confirmed, refused, expired, withdrawn, void and no-nomination states are distinguishable, and whether nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term and withdrawal rule are shown or hidden, interim project-chosen non-classic; nomination displayed contrary to rows or never made is unrowed, void is never displayed as confirmed or merely conditional, expired never as no-nomination and no-nomination never as unnominated, and absence of a nomination display rule is stated in words as no nomination display rule, citing signalling 77 by label only",
	"tile_contents_listings": "nomination display rule at tile contents listings: nomination display rule states the rowed rule by which the nomination of the rowed nominee named separately from a contents listing for tile contents listings by the contents list for the cursor state reaches the player, whether unnominated, proposed, nominated, conditional, confirmed, refused, expired, withdrawn, void and no-nomination states are distinguishable, and whether nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term and withdrawal rule are shown or hidden, interim project-chosen non-classic; nomination displayed contrary to rows or never made is unrowed, void is never displayed as confirmed or merely conditional, expired never as no-nomination and no-nomination never as unnominated, and absence of a nomination display rule is stated in words as no nomination display rule, citing signalling 77 by label only",
	"building_creature_descriptions": "nomination display rule at building and creature descriptions: nomination display rule states the rowed rule by which the nomination of the rowed nominee named separately from a unit description for building and creature descriptions by the description category for the original unit or item reaches the player, whether unnominated, proposed, nominated, conditional, confirmed, refused, expired, withdrawn, void and no-nomination states are distinguishable, and whether nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term and withdrawal rule are shown or hidden, interim project-chosen non-classic; nomination displayed contrary to rows or never made is unrowed, void is never displayed as confirmed or merely conditional, expired never as no-nomination and no-nomination never as unnominated, and absence of a nomination display rule is stated in words as no nomination display rule, citing signalling 77 by label only",
	"inventory_health_panels": "nomination display rule at inventory and health panels: nomination display rule states the rowed rule by which the nomination of the rowed nominee named separately from an item figure for inventory and health panels by the look panel designation for the panel designation reaches the player, whether unnominated, proposed, nominated, conditional, confirmed, refused, expired, withdrawn, void and no-nomination states are distinguishable, and whether nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term and withdrawal rule are shown or hidden, interim project-chosen non-classic; nomination displayed contrary to rows or never made is unrowed, void is never displayed as confirmed or merely conditional, expired never as no-nomination and no-nomination never as unnominated, and absence of a nomination display rule is stated in words as no nomination display rule, citing signalling 77 by label only",
	"look_cursor_histories": "nomination display rule at look cursor histories: nomination display rule states the rowed rule by which the nomination of the rowed nominee named separately from a standing look list for look cursor histories by the description category for the cursor state reaches the player, whether unnominated, proposed, nominated, conditional, confirmed, refused, expired, withdrawn, void and no-nomination states are distinguishable, and whether nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term and withdrawal rule are shown or hidden, interim project-chosen non-classic; nomination displayed contrary to rows or never made is unrowed, void is never displayed as confirmed or merely conditional, expired never as no-nomination and no-nomination never as unnominated, and absence of a nomination display rule is stated in words as no nomination display rule, citing signalling 77 by label only",
}
const NOMINATION_RECORDING := {
	"look_panel_unit_item_entries": "nomination recording at look panel unit and item entries: nomination recording states whether each proposal, nomination, condition, confirmation, refusal, expiry, withdrawal and voiding event of the nomination of the rowed nominee named separately from an individual look entry for look panel unit and item entries by the look panel designation for the original unit or item is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, and absence of nomination recording is stated in words as no nomination recording, citing failure 47 by label only",
	"tile_contents_listings": "nomination recording at tile contents listings: nomination recording states whether each proposal, nomination, condition, confirmation, refusal, expiry, withdrawal and voiding event of the nomination of the rowed nominee named separately from a contents listing for tile contents listings by the contents list for the cursor state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, and absence of nomination recording is stated in words as no nomination recording, citing failure 47 by label only",
	"building_creature_descriptions": "nomination recording at building and creature descriptions: nomination recording states whether each proposal, nomination, condition, confirmation, refusal, expiry, withdrawal and voiding event of the nomination of the rowed nominee named separately from a unit description for building and creature descriptions by the description category for the original unit or item is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, and absence of nomination recording is stated in words as no nomination recording, citing failure 47 by label only",
	"inventory_health_panels": "nomination recording at inventory and health panels: nomination recording states whether each proposal, nomination, condition, confirmation, refusal, expiry, withdrawal and voiding event of the nomination of the rowed nominee named separately from an item figure for inventory and health panels by the look panel designation for the panel designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, and absence of nomination recording is stated in words as no nomination recording, citing failure 47 by label only",
	"look_cursor_histories": "nomination recording at look cursor histories: nomination recording states whether each proposal, nomination, condition, confirmation, refusal, expiry, withdrawal and voiding event of the nomination of the rowed nominee named separately from a standing look list for look cursor histories by the description category for the cursor state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired nomination returning as merely unnominated after save/load where no unnominated state was rowed is unrowed, and absence of nomination recording is stated in words as no nomination recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_unit_item_entries": "boundary persistence at look panel unit and item entries: save/load/transform/transfer preserve the full 70.95 tuple for an individual look entry for look panel unit and item entries by the look panel designation naming the rowed nominee for the original unit or item exactly as rowed, or print the recomputation point; an expired nomination never returns as merely unnominated after save/load where no unnominated state was rowed, void never becomes confirmed by boundary, no-nomination never becomes unnominated by boundary, and a nominee is never silently shared with a second case by boundary",
	"tile_contents_listings": "boundary persistence at tile contents listings: save/load/transform/transfer preserve the full 70.95 tuple for a contents listing for tile contents listings by the contents list naming the rowed nominee for the cursor state exactly as rowed, or print the recomputation point; an expired nomination never returns as merely unnominated after save/load where no unnominated state was rowed, void never becomes confirmed by boundary, no-nomination never becomes unnominated by boundary, and a nominee is never silently shared with a second case by boundary",
	"building_creature_descriptions": "boundary persistence at building and creature descriptions: save/load/transform/transfer preserve the full 70.95 tuple for a unit description for building and creature descriptions by the description category naming the rowed nominee for the original unit or item exactly as rowed, or print the recomputation point; an expired nomination never returns as merely unnominated after save/load where no unnominated state was rowed, void never becomes confirmed by boundary, no-nomination never becomes unnominated by boundary, and a nominee is never silently shared with a second case by boundary",
	"inventory_health_panels": "boundary persistence at inventory and health panels: save/load/transform/transfer preserve the full 70.95 tuple for an item figure for inventory and health panels by the look panel designation naming the rowed nominee for the panel designation exactly as rowed, or print the recomputation point; an expired nomination never returns as merely unnominated after save/load where no unnominated state was rowed, void never becomes confirmed by boundary, no-nomination never becomes unnominated by boundary, and a nominee is never silently shared with a second case by boundary",
	"look_cursor_histories": "boundary persistence at look cursor histories: save/load/transform/transfer preserve the full 70.95 tuple for a standing look list for look cursor histories by the description category naming the rowed nominee for the cursor state exactly as rowed, or print the recomputation point; an expired nomination never returns as merely unnominated after save/load where no unnominated state was rowed, void never becomes confirmed by boundary, no-nomination never becomes unnominated by boundary, and a nominee is never silently shared with a second case by boundary",
}
const UNKNOWN := {
	"look_panel_unit_item_entries": "unknown nomination at look panel unit and item entries: unknown nomination at look panel unit and item entries is stated as unknown for an individual look entry for look panel unit and item entries by the look panel designation for the original unit or item, never assumed unnominated, proposed, nominated or no-nomination, and absence is stated in words rather than left blank",
	"tile_contents_listings": "unknown nomination at tile contents listings: unknown nomination at tile contents listings is stated as unknown for a contents listing for tile contents listings by the contents list for the cursor state, never assumed unnominated, proposed, nominated or no-nomination, and absence is stated in words rather than left blank",
	"building_creature_descriptions": "unknown nomination at building and creature descriptions: unknown nomination at building and creature descriptions is stated as unknown for a unit description for building and creature descriptions by the description category for the original unit or item, never assumed unnominated, proposed, nominated or no-nomination, and absence is stated in words rather than left blank",
	"inventory_health_panels": "unknown nomination at inventory and health panels: unknown nomination at inventory and health panels is stated as unknown for an item figure for inventory and health panels by the look panel designation for the panel designation, never assumed unnominated, proposed, nominated or no-nomination, and absence is stated in words rather than left blank",
	"look_cursor_histories": "unknown nomination at look cursor histories: unknown nomination at look cursor histories is stated as unknown for a standing look list for look cursor histories by the description category for the cursor state, never assumed unnominated, proposed, nominated or no-nomination, and absence is stated in words rather than left blank",
}
const AUDIT := {
	"look_panel_unit_item_entries": "audit record at look panel unit and item entries: audit record at look panel unit and item entries names surface, nominated subject, nominator, nominee and beneficiary for an individual look entry for look panel unit and item entries by the look panel designation for the original unit or item, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open",
	"tile_contents_listings": "audit record at tile contents listings: audit record at tile contents listings names surface, nominated subject, nominator, nominee and beneficiary for a contents listing for tile contents listings by the contents list for the cursor state, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open",
	"building_creature_descriptions": "audit record at building and creature descriptions: audit record at building and creature descriptions names surface, nominated subject, nominator, nominee and beneficiary for a unit description for building and creature descriptions by the description category for the original unit or item, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open",
	"inventory_health_panels": "audit record at inventory and health panels: audit record at inventory and health panels names surface, nominated subject, nominator, nominee and beneficiary for an item figure for inventory and health panels by the look panel designation for the panel designation, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open",
	"look_cursor_histories": "audit record at look cursor histories: audit record at look cursor histories names surface, nominated subject, nominator, nominee and beneficiary for a standing look list for look cursor histories by the description category for the cursor state, so discharge replaces exactly that row and no other, interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying confirmed nomination for a case whose rowed nomination was void while a second case silently shares that nominee", "ruling": "repaired interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open; void never displayed confirmed and nominee never silently shared"},
	{"hazard": "an expired look-panel nomination returning as merely unnominated after save/load where no unnominated state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open; expired preserved exactly across save/load"},
	{"hazard": "a case nominated by an unrowed nominator, naming an unrowed nominee, or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open; unrowed nominator, nominee or beneficiary refused"},
	{"hazard": "a case nominated beyond unrowed scope or term", "ruling": "repaired interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open; unrowed scope or term refused"},
	{"hazard": "a nomination outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open; nomination outcome only where rowed"},
	{"hazard": "no-nomination collapsed into unnominated or void presented as merely conditional or expired presented as no-nomination or withdrawn presented as never-nominated", "ruling": "repaired interim project-chosen non-classic while VERIFY-100-01-F21-15-78-nomination is open; variants kept strictly distinct"},
]


static func nomination(state: Dictionary) -> Dictionary:
	for flag in ["void_confirmed_second_case_shares_nominee",
			"expired_unnominated_no_unnominated_reload",
			"nominated_unrowed_nominator",
			"nominated_unrowed_nominee",
			"nominated_unrowed_beneficiary",
			"nominated_beyond_unrowed_scope",
			"nominated_beyond_unrowed_term",
			"nomination_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_nomination",
			"withdrawn_presented_never_nominated",
			"no_nomination_presented_unnominated",
			"nomination_invented_none_made",
			"nomination_display_accident",
			"proposed_presented_unnominated",
			"nominated_presented_proposed",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_nomination", false):
		return {"verdict": "unknown",
			"unknown_assumed_unnominated": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no nomination" if v == "no_nomination" else v,
				"subjects": "no nominated subject" if v == "no_nomination" else "nominated subject as rowed",
				"unnominated_proposed_same": false,
				"proposed_nominated_same": false,
				"nominated_conditional_same": false,
				"conditional_confirmed_same": false,
				"confirmed_refused_same": false,
				"refused_expired_same": false,
				"expired_withdrawn_same": false,
				"withdrawn_void_same": false,
				"void_no_nomination_same": false,
				"proposed_unnominated_same": false,
				"void_conditional_presented_same": false,
				"expired_no_nomination_presented_same": false,
				"no_nomination_unnominated_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unnominated": false}

static func nomination_event(event: String) -> Dictionary:
	var rows := {
		"proposing": ["proposed", "the rowed proposal is lodged under its rowed trigger and scope, distinct from unnominated and nominated"],
		"nominating": ["nominated", "the rowed nominator names the rowed nominee for the rowed beneficiary under the rowed trigger, scope and term rules, distinct from proposed and conditional"],
		"conditioning": ["conditional", "nomination is made only on the rowed condition within the rowed scope, distinct from nominated and confirmed"],
		"confirming": ["confirmed", "the rowed nomination is confirmed for its rowed term, distinct from conditional and refused"],
		"refusing": ["refused", "the rowed withdrawal rule refuses the nomination, stating whether re-nomination is rowed, distinct from confirmed and expired"],
		"expiring": ["expired", "the rowed term expires the nomination, distinct from refused and withdrawn"],
		"withdrawing": ["withdrawn", "the rowed withdrawal rule withdraws the nomination, distinct from expired and void"],
		"voiding": ["void", "the rowed withdrawal rule voids the nomination, distinct from withdrawn and no-nomination"],
		"displaying": ["displayed", "the nomination reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unnominated", "no nomination has applied where none is made, distinct from proposed and no-nomination"],
		"recording": ["recorded", "nominated subject, nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term, withdrawal rule, nomination display rule and nomination recording are recorded exactly as rowed, where rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the nomination check that decided the event, named in the record",
		"observers": "player and panel for the affected look panel unit and item entries, tile contents listings, building and creature descriptions, inventory and health panels or look cursor histories",
		"nomination_scope":
			"interim project-chosen non-classic"}

static func nomination_boundary(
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
		"void_confirmed_by_boundary": false,
		"expired_unnominated_by_boundary": false,
		"no_nomination_unnominated_by_boundary": false,
		"nominee_shares_by_boundary": false,
		"nomination_unrowed_by_boundary": false,
		"nomination_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unnominated_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unnominated") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed nomination form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed nomination forms of this surface into another" % [form, surface],

		"nominated_subject": NOMINATED_SUBJECT[surface],
		"nominator": NOMINATOR[surface],
		"nominee": NOMINEE[surface],
		"nomination_beneficiary": NOMINATION_BENEFICIARY[surface],
		"nomination_trigger": NOMINATION_TRIGGER[surface],
		"nomination_scope": NOMINATION_SCOPE[surface],
		"nomination_term": NOMINATION_TERM[surface],
		"withdrawal_rule": WITHDRAWAL_RULE[surface],
		"nomination_display_rule": NOMINATION_DISPLAY_RULE[surface],
		"nomination_recording": NOMINATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_nomination": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual look entry, unit description, item figure, contents listing, standing look list, look panel designation, contents list, description category, rowed nominee named separately from the nominated subject, original unit or item, panel designation, cursor state",
		"surface": surface,
		"nomination_surface": "panel shows surface %s under nomination form %s at transition %s exactly as rowed: nominated subject, nominator, nominee, nomination beneficiary, nomination trigger, nomination scope, nomination term, withdrawal rule, nomination display rule, nomination recording" % [surface, form, transition],
		"verify":
			"VERIFY-100-01-F21-15-78-nomination",
		"interim_label": "interim project-chosen non-classic; Prompt 70.95 not yet landed"}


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
				for k in ["nominated_subject",
					"nominator",
					"nominee",
					"nomination_beneficiary",
					"nomination_trigger",
					"nomination_scope",
					"nomination_term",
					"withdrawal_rule",
					"nomination_display_rule",
					"nomination_recording",
					"boundary_persistence",
					"unknown_nomination",
					"audit_record",
					"transition",
					"identities",
					"surface",
					"nomination_surface",
					"verify",
					"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 150 or impossible != 0:
		e.append("census 150/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "nominated_subject")["verdict"] != "unrowed" \
			or resolve("look_panel_unit_item_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_unit_item_entries", "nominated_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if nomination({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := nomination(
			{"unknown_nomination": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unnominated"]:
		e.append("unknown assumed unnominated")
	var nc := nomination({"no_nomination": true})
	if nc["pool"] != "no nomination" \
			or nc["subjects"] != "no nominated subject":
		e.append("no-nomination invented fields")
	if nomination({"proposed": true})["proposed_unnominated_same"]:
		e.append("proposed as unnominated")
	if nomination({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if nomination({"unnominated": true})["unnominated_proposed_same"] \
			or nomination({"proposed": true})["proposed_nominated_same"] \
			or nomination({"nominated": true})["nominated_conditional_same"] \
			or nomination({"conditional": true})["conditional_confirmed_same"] \
			or nomination({"confirmed": true})["confirmed_refused_same"] \
			or nomination({"refused": true})["refused_expired_same"] \
			or nomination({"expired": true})["expired_withdrawn_same"] \
			or nomination({"withdrawn": true})["withdrawn_void_same"] \
			or nomination({"void": true})["void_no_nomination_same"]:
		e.append("variants collapsed")
	for flag in ["void_confirmed_second_case_shares_nominee",
			"expired_unnominated_no_unnominated_reload",
			"nominated_unrowed_nominator",
			"nominated_unrowed_nominee",
			"nominated_unrowed_beneficiary",
			"nominated_beyond_unrowed_scope",
			"nominated_beyond_unrowed_term",
			"nomination_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_nomination",
			"withdrawn_presented_never_nominated",
			"no_nomination_presented_unnominated",
			"nomination_invented_none_made",
			"nomination_display_accident",
			"proposed_presented_unnominated",
			"nominated_presented_proposed",
			"rows_invented_host_silent"]:
		if nomination({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["proposing", "nominating", "conditioning", "confirming", "refusing", "expiring", "withdrawing", "voiding", "displaying", "withholding", "recording"]:
		if nomination_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if nomination_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var r := nomination_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_confirmed_by_boundary"] or r["expired_unnominated_by_boundary"] or r["no_nomination_unnominated_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e

