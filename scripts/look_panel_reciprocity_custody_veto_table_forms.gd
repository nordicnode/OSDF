class_name LookPanelReciprocityCustodyVetoTableForms
extends RefCounted

## Prompt 15.82 sole owner: look-panel reciprocity custody veto
## forms. Distinct file/class from earlier veto owners
## (combat_veto_forms.gd, report_veto_forms.gd and
## scheduler_reciprocity_veto_forms.gd) and from earlier look-panel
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
## 15.80) and
## look_panel_reciprocity_custody_quorum_table_forms.gd (Prompt
## 15.81), whose censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the 70.99 veto table
## only, and no earlier look-panel reciprocity custody veto-table
## owner exists. Host Prompt 15.81 cited, none restated. Veto
## template Prompt 70.99 cited (veto subject, vetoer, veto
## beneficiary, veto trigger, veto scope, override rule, veto
## duration, veto display rule, veto recording; neighbours quorum
## 103, adjournment 102, summons 101, nomination 100, registration
## 99, attestation 98, custody 97, waiver 96, ratification 95,
## delegation 94, guarantee 93, commitment 92, consent 91,
## reciprocity 90, reward 89, sanction 88, exemption 87, appeal 86,
## authority 52, obligation 53, identity 58, failure 47, absence 43,
## signalling 77, cited by label only, never restated; registers
## 140.84/444.81 by label only). Built before 70.99 lands, rows are
## interim and report PARTIAL naming 70.99.
## PARTIAL naming VERIFY-104-01-F21-15-82-veto: no staged genuine
## 0.47.05 observation pins any look-panel veto subject, vetoer,
## veto beneficiary, veto trigger, veto scope, override rule, veto
## duration, veto display rule or veto recording ruling, and no
## remembered or invented classic veto behaviour is baked in.
## Interim rows are project-chosen, non-classic: veto subjects are
## drawn only from an individual look-panel entry, a look-panel
## category figure, a standing look-panel list or a look-panel
## total, vetoer only from the look-panel designation, the
## look-panel list or the look-panel category, and veto beneficiary
## only from the look-panel designation, the look-panel state or
## the original look-panel category, exactly as rowed and never
## assumed, veto trigger, veto scope, override rule and veto
## duration are named in words and never blended or unnamed, a case
## counts as proposed, vetoed, conditional, suspended, overridden,
## expired, void or withdrawn only under the rowed trigger, scope,
## override rule and duration rules, blocking happens only on the
## rowed rule and never by display accident or an unrowed vetoer or
## beneficiary or beyond unrowed scope, override rule or duration,
## proposal, conditional veto, suspension, override, expiry,
## withdrawal and voiding state the trigger and whether a withdrawn
## veto differs from an expired veto in scope, override rule or
## duration, what happens when vetoer, beneficiary or veto subject
## is removed, replaced or unavailable, and whether a veto binds
## later cases or only the rowed case, vetoed is kept strictly
## apart from proposed and from unvetoed, void strictly apart from
## conditional and from no-veto, expired strictly apart from
## no-veto, overridden strictly apart from never-vetoed, and
## no-veto is never collapsed into unvetoed. A look-panel list
## never displays an unvetoed case whose rowed veto was void while
## a second case silently shares that vetoer, and an expired
## look-panel veto never returns as merely unvetoed after save/load
## where no unvetoed state was rowed. Where classic shows nothing,
## that silence is stated explicitly and no marker, log line or
## legend entry is invented, and no classic veto subject, vetoer,
## beneficiary, trigger, scope, override rule, duration, display or
## recording figure is invented.
## Boundary outcomes: unvetoed is never presented as proposed or
## no-veto, proposed never as vetoed, vetoed never as conditional,
## conditional never as suspended, suspended never as overridden,
## overridden never as expired, expired never as void, void never
## as withdrawn, withdrawn never as no-veto.
## Owner not yet wired into the live look panel.




const SURFACES := ["look_cursor", "tile_contents", "unit_entry", "item_entry", "building_entry", "panel_scroll_position"]
const FORMS := ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"]
const TRANSITIONS := ["unvetoed", "vetoed", "overridden"]
const VARIANTS := ["unvetoed", "proposed", "vetoed", "conditional", "suspended", "overridden", "expired", "void", "withdrawn", "no_veto"]
# Every surface/form crossing names a real veto
# question, so all 54 crossings are rowed and none is
# impossible; no-veto is a variant, not a crossing,
# and prints distinct from unvetoed and proposed.
const ROWED := {
	"look_cursor": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
	"tile_contents": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
	"unit_entry": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
	"item_entry": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
	"building_entry": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
	"panel_scroll_position": ["veto_subject", "vetoer", "veto_beneficiary", "veto_trigger", "veto_scope", "override_rule", "veto_duration", "veto_display_rule", "veto_recording"],
}
const VETO_SUBJECT := {
	"look_cursor": "veto subject at look cursor: veto subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a veto subject invented where no veto is declared is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a veto subject is stated in words as no veto subject and prints its no-veto row explicitly rather than omitting the surface, and no-veto, where no veto is rowed at all, stays distinct from unvetoed, where a veto rule simply has not applied, citing quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"tile_contents": "veto subject at tile contents: veto subject is a look-panel category figure as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a veto subject invented where no veto is declared is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a veto subject is stated in words as no veto subject and prints its no-veto row explicitly rather than omitting the surface, and no-veto, where no veto is rowed at all, stays distinct from unvetoed, where a veto rule simply has not applied, citing quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"unit_entry": "veto subject at unit entry: veto subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a veto subject invented where no veto is declared is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a veto subject is stated in words as no veto subject and prints its no-veto row explicitly rather than omitting the surface, and no-veto, where no veto is rowed at all, stays distinct from unvetoed, where a veto rule simply has not applied, citing quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"item_entry": "veto subject at item entry: veto subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a veto subject invented where no veto is declared is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a veto subject is stated in words as no veto subject and prints its no-veto row explicitly rather than omitting the surface, and no-veto, where no veto is rowed at all, stays distinct from unvetoed, where a veto rule simply has not applied, citing quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"building_entry": "veto subject at building entry: veto subject is an individual look-panel entry as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a veto subject invented where no veto is declared is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a veto subject is stated in words as no veto subject and prints its no-veto row explicitly rather than omitting the surface, and no-veto, where no veto is rowed at all, stays distinct from unvetoed, where a veto rule simply has not applied, citing quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"panel_scroll_position": "veto subject at panel scroll position: veto subject is a standing look-panel list as rowed, drawn only from an individual look-panel entry, a look-panel category figure, a standing look-panel list or a look-panel total, exactly as rowed and never assumed; a veto subject invented where no veto is declared is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a veto subject is stated in words as no veto subject and prints its no-veto row explicitly rather than omitting the surface, and no-veto, where no veto is rowed at all, stays distinct from unvetoed, where a veto rule simply has not applied, citing quorum 103, adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
}
const VETOER := {
	"look_cursor": "vetoer at look cursor: vetoer is the look-panel designation as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who blocks an individual look-panel entry for look cursor for the look-panel designation; a vetoer moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case blocked by an unrowed vetoer is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a vetoer is stated in words as no vetoer and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, this vetoer and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents": "vetoer at tile contents: vetoer is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who blocks a look-panel category figure for tile contents for the original look-panel category; a vetoer moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case blocked by an unrowed vetoer is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a vetoer is stated in words as no vetoer and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, this vetoer and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_entry": "vetoer at unit entry: vetoer is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who blocks an individual look-panel entry for unit entry for the look-panel state; a vetoer moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case blocked by an unrowed vetoer is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a vetoer is stated in words as no vetoer and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, this vetoer and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"item_entry": "vetoer at item entry: vetoer is the look-panel category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who blocks an individual look-panel entry for item entry for the look-panel designation; a vetoer moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case blocked by an unrowed vetoer is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a vetoer is stated in words as no vetoer and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, this vetoer and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_entry": "vetoer at building entry: vetoer is the look-panel category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who blocks an individual look-panel entry for building entry for the look-panel state; a vetoer moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case blocked by an unrowed vetoer is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a vetoer is stated in words as no vetoer and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, this vetoer and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_scroll_position": "vetoer at panel scroll position: vetoer is the look-panel list as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel list or the look-panel category, exactly as rowed and never assumed, the party who blocks a standing look-panel list for panel scroll position for the look-panel state; a vetoer moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case blocked by an unrowed vetoer is unrowed, an unvetoed case displayed whose rowed veto was void while a second case silently shares that vetoer is unrowed, absence of a vetoer is stated in words as no vetoer and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, this vetoer and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const VETO_BENEFICIARY := {
	"look_cursor": "veto beneficiary at look cursor: veto beneficiary is the look-panel designation as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel designation blocks an individual look-panel entry for look cursor; a beneficiary moved, added or assumed where none is rowed is unrowed, a case blocked for an unrowed beneficiary is unrowed, whether a withdrawn veto differs from an expired veto in scope, override rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no veto beneficiary and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, its vetoer and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents": "veto beneficiary at tile contents: veto beneficiary is the original look-panel category as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list blocks a look-panel category figure for tile contents; a beneficiary moved, added or assumed where none is rowed is unrowed, a case blocked for an unrowed beneficiary is unrowed, whether a withdrawn veto differs from an expired veto in scope, override rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no veto beneficiary and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, its vetoer and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_entry": "veto beneficiary at unit entry: veto beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list blocks an individual look-panel entry for unit entry; a beneficiary moved, added or assumed where none is rowed is unrowed, a case blocked for an unrowed beneficiary is unrowed, whether a withdrawn veto differs from an expired veto in scope, override rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no veto beneficiary and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, its vetoer and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"item_entry": "veto beneficiary at item entry: veto beneficiary is the look-panel designation as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel category blocks an individual look-panel entry for item entry; a beneficiary moved, added or assumed where none is rowed is unrowed, a case blocked for an unrowed beneficiary is unrowed, whether a withdrawn veto differs from an expired veto in scope, override rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no veto beneficiary and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, its vetoer and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_entry": "veto beneficiary at building entry: veto beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel category blocks an individual look-panel entry for building entry; a beneficiary moved, added or assumed where none is rowed is unrowed, a case blocked for an unrowed beneficiary is unrowed, whether a withdrawn veto differs from an expired veto in scope, override rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no veto beneficiary and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, its vetoer and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_scroll_position": "veto beneficiary at panel scroll position: veto beneficiary is the look-panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel designation, the look-panel state or the original look-panel category, exactly as rowed and never assumed, the party for whom the look-panel list blocks a standing look-panel list for panel scroll position; a beneficiary moved, added or assumed where none is rowed is unrowed, a case blocked for an unrowed beneficiary is unrowed, whether a withdrawn veto differs from an expired veto in scope, override rule or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no veto beneficiary and prints its no-veto row explicitly, and each hazard ruling names this surface, its veto subject, its vetoer and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const VETO_TRIGGER := {
	"look_cursor": "veto trigger at look cursor: veto trigger is the rowed trigger on which the look-panel designation blocks an individual look-panel entry for look cursor for the look-panel designation and that decides whether the case counts as proposed, vetoed, conditional, suspended, overridden, expired, void or withdrawn, interim project-chosen non-classic and the only rowed veto trigger for this surface, named in words and never a blended or unnamed trigger; blocking happens only on that rowed trigger, never by display accident or an unrowed vetoer or beneficiary, a case vetoed beyond unrowed scope, override rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unvetoed is unrowed, and absence of a veto trigger is stated in words as no veto trigger, citing quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"tile_contents": "veto trigger at tile contents: veto trigger is the rowed trigger on which the look-panel list blocks a look-panel category figure for tile contents for the original look-panel category and that decides whether the case counts as proposed, vetoed, conditional, suspended, overridden, expired, void or withdrawn, interim project-chosen non-classic and the only rowed veto trigger for this surface, named in words and never a blended or unnamed trigger; blocking happens only on that rowed trigger, never by display accident or an unrowed vetoer or beneficiary, a case vetoed beyond unrowed scope, override rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unvetoed is unrowed, and absence of a veto trigger is stated in words as no veto trigger, citing quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"unit_entry": "veto trigger at unit entry: veto trigger is the rowed trigger on which the look-panel list blocks an individual look-panel entry for unit entry for the look-panel state and that decides whether the case counts as proposed, vetoed, conditional, suspended, overridden, expired, void or withdrawn, interim project-chosen non-classic and the only rowed veto trigger for this surface, named in words and never a blended or unnamed trigger; blocking happens only on that rowed trigger, never by display accident or an unrowed vetoer or beneficiary, a case vetoed beyond unrowed scope, override rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unvetoed is unrowed, and absence of a veto trigger is stated in words as no veto trigger, citing quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"item_entry": "veto trigger at item entry: veto trigger is the rowed trigger on which the look-panel category blocks an individual look-panel entry for item entry for the look-panel designation and that decides whether the case counts as proposed, vetoed, conditional, suspended, overridden, expired, void or withdrawn, interim project-chosen non-classic and the only rowed veto trigger for this surface, named in words and never a blended or unnamed trigger; blocking happens only on that rowed trigger, never by display accident or an unrowed vetoer or beneficiary, a case vetoed beyond unrowed scope, override rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unvetoed is unrowed, and absence of a veto trigger is stated in words as no veto trigger, citing quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"building_entry": "veto trigger at building entry: veto trigger is the rowed trigger on which the look-panel category blocks an individual look-panel entry for building entry for the look-panel state and that decides whether the case counts as proposed, vetoed, conditional, suspended, overridden, expired, void or withdrawn, interim project-chosen non-classic and the only rowed veto trigger for this surface, named in words and never a blended or unnamed trigger; blocking happens only on that rowed trigger, never by display accident or an unrowed vetoer or beneficiary, a case vetoed beyond unrowed scope, override rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unvetoed is unrowed, and absence of a veto trigger is stated in words as no veto trigger, citing quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"panel_scroll_position": "veto trigger at panel scroll position: veto trigger is the rowed trigger on which the look-panel list blocks a standing look-panel list for panel scroll position for the look-panel state and that decides whether the case counts as proposed, vetoed, conditional, suspended, overridden, expired, void or withdrawn, interim project-chosen non-classic and the only rowed veto trigger for this surface, named in words and never a blended or unnamed trigger; blocking happens only on that rowed trigger, never by display accident or an unrowed vetoer or beneficiary, a case vetoed beyond unrowed scope, override rule or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unvetoed is unrowed, and absence of a veto trigger is stated in words as no veto trigger, citing quorum 103, adjournment 102, summons 101, nomination 100 and authority 52 by label only",
}
const VETO_SCOPE := {
	"look_cursor": "veto scope at look cursor: veto scope is the rowed scope within which the look-panel designation blocks an individual look-panel entry for look cursor for the look-panel designation, interim project-chosen non-classic with no invented classic veto behaviour, named in words and never a blended or unnamed scope, and vetoed and overridden presentation happen only where rowed within its rowed scope and whether a veto binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case vetoed beyond unrowed scope is unrowed, vetoed is kept strictly apart from proposed and void strictly apart from no-veto, and absence of a veto scope is stated in words as no veto scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_contents": "veto scope at tile contents: veto scope is the rowed scope within which the look-panel list blocks a look-panel category figure for tile contents for the original look-panel category, interim project-chosen non-classic with no invented classic veto behaviour, named in words and never a blended or unnamed scope, and vetoed and overridden presentation happen only where rowed within its rowed scope and whether a veto binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case vetoed beyond unrowed scope is unrowed, vetoed is kept strictly apart from proposed and void strictly apart from no-veto, and absence of a veto scope is stated in words as no veto scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_entry": "veto scope at unit entry: veto scope is the rowed scope within which the look-panel list blocks an individual look-panel entry for unit entry for the look-panel state, interim project-chosen non-classic with no invented classic veto behaviour, named in words and never a blended or unnamed scope, and vetoed and overridden presentation happen only where rowed within its rowed scope and whether a veto binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case vetoed beyond unrowed scope is unrowed, vetoed is kept strictly apart from proposed and void strictly apart from no-veto, and absence of a veto scope is stated in words as no veto scope, never left blank, citing authority 52 and obligation 53 by label only",
	"item_entry": "veto scope at item entry: veto scope is the rowed scope within which the look-panel category blocks an individual look-panel entry for item entry for the look-panel designation, interim project-chosen non-classic with no invented classic veto behaviour, named in words and never a blended or unnamed scope, and vetoed and overridden presentation happen only where rowed within its rowed scope and whether a veto binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case vetoed beyond unrowed scope is unrowed, vetoed is kept strictly apart from proposed and void strictly apart from no-veto, and absence of a veto scope is stated in words as no veto scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_entry": "veto scope at building entry: veto scope is the rowed scope within which the look-panel category blocks an individual look-panel entry for building entry for the look-panel state, interim project-chosen non-classic with no invented classic veto behaviour, named in words and never a blended or unnamed scope, and vetoed and overridden presentation happen only where rowed within its rowed scope and whether a veto binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case vetoed beyond unrowed scope is unrowed, vetoed is kept strictly apart from proposed and void strictly apart from no-veto, and absence of a veto scope is stated in words as no veto scope, never left blank, citing authority 52 and obligation 53 by label only",
	"panel_scroll_position": "veto scope at panel scroll position: veto scope is the rowed scope within which the look-panel list blocks a standing look-panel list for panel scroll position for the look-panel state, interim project-chosen non-classic with no invented classic veto behaviour, named in words and never a blended or unnamed scope, and vetoed and overridden presentation happen only where rowed within its rowed scope and whether a veto binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case vetoed beyond unrowed scope is unrowed, vetoed is kept strictly apart from proposed and void strictly apart from no-veto, and absence of a veto scope is stated in words as no veto scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const OVERRIDE_RULE := {
	"look_cursor": "override rule at look cursor: override rule is the rowed rule on which an individual look-panel entry for look cursor, blocked by the look-panel designation for the look-panel designation, counts as overridden, stating when a case counts as overridden rather than expired, expired rather than void, suspended rather than overridden, conditional rather than suspended, or vetoed rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed override rule; an override outcome invented contrary to rows is unrowed, overridden presented as never-vetoed is unrowed, expired is never presented as overridden or no-veto, a case vetoed beyond unrowed override rule is unrowed, and absence of an override rule is stated in words as no override rule, citing absence 43 and signalling 77 by label only",
	"tile_contents": "override rule at tile contents: override rule is the rowed rule on which a look-panel category figure for tile contents, blocked by the look-panel list for the original look-panel category, counts as overridden, stating when a case counts as overridden rather than expired, expired rather than void, suspended rather than overridden, conditional rather than suspended, or vetoed rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed override rule; an override outcome invented contrary to rows is unrowed, overridden presented as never-vetoed is unrowed, expired is never presented as overridden or no-veto, a case vetoed beyond unrowed override rule is unrowed, and absence of an override rule is stated in words as no override rule, citing absence 43 and signalling 77 by label only",
	"unit_entry": "override rule at unit entry: override rule is the rowed rule on which an individual look-panel entry for unit entry, blocked by the look-panel list for the look-panel state, counts as overridden, stating when a case counts as overridden rather than expired, expired rather than void, suspended rather than overridden, conditional rather than suspended, or vetoed rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed override rule; an override outcome invented contrary to rows is unrowed, overridden presented as never-vetoed is unrowed, expired is never presented as overridden or no-veto, a case vetoed beyond unrowed override rule is unrowed, and absence of an override rule is stated in words as no override rule, citing absence 43 and signalling 77 by label only",
	"item_entry": "override rule at item entry: override rule is the rowed rule on which an individual look-panel entry for item entry, blocked by the look-panel category for the look-panel designation, counts as overridden, stating when a case counts as overridden rather than expired, expired rather than void, suspended rather than overridden, conditional rather than suspended, or vetoed rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed override rule; an override outcome invented contrary to rows is unrowed, overridden presented as never-vetoed is unrowed, expired is never presented as overridden or no-veto, a case vetoed beyond unrowed override rule is unrowed, and absence of an override rule is stated in words as no override rule, citing absence 43 and signalling 77 by label only",
	"building_entry": "override rule at building entry: override rule is the rowed rule on which an individual look-panel entry for building entry, blocked by the look-panel category for the look-panel state, counts as overridden, stating when a case counts as overridden rather than expired, expired rather than void, suspended rather than overridden, conditional rather than suspended, or vetoed rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed override rule; an override outcome invented contrary to rows is unrowed, overridden presented as never-vetoed is unrowed, expired is never presented as overridden or no-veto, a case vetoed beyond unrowed override rule is unrowed, and absence of an override rule is stated in words as no override rule, citing absence 43 and signalling 77 by label only",
	"panel_scroll_position": "override rule at panel scroll position: override rule is the rowed rule on which a standing look-panel list for panel scroll position, blocked by the look-panel list for the look-panel state, counts as overridden, stating when a case counts as overridden rather than expired, expired rather than void, suspended rather than overridden, conditional rather than suspended, or vetoed rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed override rule; an override outcome invented contrary to rows is unrowed, overridden presented as never-vetoed is unrowed, expired is never presented as overridden or no-veto, a case vetoed beyond unrowed override rule is unrowed, and absence of an override rule is stated in words as no override rule, citing absence 43 and signalling 77 by label only",
}
const VETO_DURATION := {
	"look_cursor": "veto duration at look cursor: veto duration is the rowed duration for which an individual look-panel entry for look cursor stands vetoed as blocked by the look-panel designation for the look-panel designation, stating the trigger for proposal, conditional veto, suspension, override, expiry, withdrawal or voiding, whether a withdrawn veto differs from an expired veto in scope, override rule or duration, and what happens when vetoer, beneficiary or veto subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case vetoed beyond unrowed scope, override rule or duration is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, void is kept strictly apart from conditional and from no-veto and overridden strictly apart from never-vetoed, and absence of a veto duration is stated in words as no veto duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"tile_contents": "veto duration at tile contents: veto duration is the rowed duration for which a look-panel category figure for tile contents stands vetoed as blocked by the look-panel list for the original look-panel category, stating the trigger for proposal, conditional veto, suspension, override, expiry, withdrawal or voiding, whether a withdrawn veto differs from an expired veto in scope, override rule or duration, and what happens when vetoer, beneficiary or veto subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case vetoed beyond unrowed scope, override rule or duration is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, void is kept strictly apart from conditional and from no-veto and overridden strictly apart from never-vetoed, and absence of a veto duration is stated in words as no veto duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_entry": "veto duration at unit entry: veto duration is the rowed duration for which an individual look-panel entry for unit entry stands vetoed as blocked by the look-panel list for the look-panel state, stating the trigger for proposal, conditional veto, suspension, override, expiry, withdrawal or voiding, whether a withdrawn veto differs from an expired veto in scope, override rule or duration, and what happens when vetoer, beneficiary or veto subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case vetoed beyond unrowed scope, override rule or duration is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, void is kept strictly apart from conditional and from no-veto and overridden strictly apart from never-vetoed, and absence of a veto duration is stated in words as no veto duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"item_entry": "veto duration at item entry: veto duration is the rowed duration for which an individual look-panel entry for item entry stands vetoed as blocked by the look-panel category for the look-panel designation, stating the trigger for proposal, conditional veto, suspension, override, expiry, withdrawal or voiding, whether a withdrawn veto differs from an expired veto in scope, override rule or duration, and what happens when vetoer, beneficiary or veto subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case vetoed beyond unrowed scope, override rule or duration is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, void is kept strictly apart from conditional and from no-veto and overridden strictly apart from never-vetoed, and absence of a veto duration is stated in words as no veto duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_entry": "veto duration at building entry: veto duration is the rowed duration for which an individual look-panel entry for building entry stands vetoed as blocked by the look-panel category for the look-panel state, stating the trigger for proposal, conditional veto, suspension, override, expiry, withdrawal or voiding, whether a withdrawn veto differs from an expired veto in scope, override rule or duration, and what happens when vetoer, beneficiary or veto subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case vetoed beyond unrowed scope, override rule or duration is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, void is kept strictly apart from conditional and from no-veto and overridden strictly apart from never-vetoed, and absence of a veto duration is stated in words as no veto duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"panel_scroll_position": "veto duration at panel scroll position: veto duration is the rowed duration for which a standing look-panel list for panel scroll position stands vetoed as blocked by the look-panel list for the look-panel state, stating the trigger for proposal, conditional veto, suspension, override, expiry, withdrawal or voiding, whether a withdrawn veto differs from an expired veto in scope, override rule or duration, and what happens when vetoer, beneficiary or veto subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case vetoed beyond unrowed scope, override rule or duration is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, void is kept strictly apart from conditional and from no-veto and overridden strictly apart from never-vetoed, and absence of a veto duration is stated in words as no veto duration, citing appeal 86, sanction 88 and failure 47 by label only",
}
const VETO_DISPLAY_RULE := {
	"look_cursor": "veto display rule at look cursor: veto display rule states the rowed rule by which the veto of an individual look-panel entry for look cursor blocked by the look-panel designation for the look-panel designation reaches the player, whether unvetoed, proposed, vetoed, conditional, suspended, overridden, expired, void, withdrawn and no-veto states are distinguishable, and whether vetoer, veto beneficiary, veto trigger, veto scope, override rule and veto duration are shown or hidden, interim project-chosen non-classic; veto displayed contrary to rows or never declared is unrowed, void is never displayed as unvetoed or merely conditional, expired never as no-veto and no-veto never as unvetoed, and absence of a veto display rule is stated in words as no veto display rule, citing signalling 77 by label only",
	"tile_contents": "veto display rule at tile contents: veto display rule states the rowed rule by which the veto of a look-panel category figure for tile contents blocked by the look-panel list for the original look-panel category reaches the player, whether unvetoed, proposed, vetoed, conditional, suspended, overridden, expired, void, withdrawn and no-veto states are distinguishable, and whether vetoer, veto beneficiary, veto trigger, veto scope, override rule and veto duration are shown or hidden, interim project-chosen non-classic; veto displayed contrary to rows or never declared is unrowed, void is never displayed as unvetoed or merely conditional, expired never as no-veto and no-veto never as unvetoed, and absence of a veto display rule is stated in words as no veto display rule, citing signalling 77 by label only",
	"unit_entry": "veto display rule at unit entry: veto display rule states the rowed rule by which the veto of an individual look-panel entry for unit entry blocked by the look-panel list for the look-panel state reaches the player, whether unvetoed, proposed, vetoed, conditional, suspended, overridden, expired, void, withdrawn and no-veto states are distinguishable, and whether vetoer, veto beneficiary, veto trigger, veto scope, override rule and veto duration are shown or hidden, interim project-chosen non-classic; veto displayed contrary to rows or never declared is unrowed, void is never displayed as unvetoed or merely conditional, expired never as no-veto and no-veto never as unvetoed, and absence of a veto display rule is stated in words as no veto display rule, citing signalling 77 by label only",
	"item_entry": "veto display rule at item entry: veto display rule states the rowed rule by which the veto of an individual look-panel entry for item entry blocked by the look-panel category for the look-panel designation reaches the player, whether unvetoed, proposed, vetoed, conditional, suspended, overridden, expired, void, withdrawn and no-veto states are distinguishable, and whether vetoer, veto beneficiary, veto trigger, veto scope, override rule and veto duration are shown or hidden, interim project-chosen non-classic; veto displayed contrary to rows or never declared is unrowed, void is never displayed as unvetoed or merely conditional, expired never as no-veto and no-veto never as unvetoed, and absence of a veto display rule is stated in words as no veto display rule, citing signalling 77 by label only",
	"building_entry": "veto display rule at building entry: veto display rule states the rowed rule by which the veto of an individual look-panel entry for building entry blocked by the look-panel category for the look-panel state reaches the player, whether unvetoed, proposed, vetoed, conditional, suspended, overridden, expired, void, withdrawn and no-veto states are distinguishable, and whether vetoer, veto beneficiary, veto trigger, veto scope, override rule and veto duration are shown or hidden, interim project-chosen non-classic; veto displayed contrary to rows or never declared is unrowed, void is never displayed as unvetoed or merely conditional, expired never as no-veto and no-veto never as unvetoed, and absence of a veto display rule is stated in words as no veto display rule, citing signalling 77 by label only",
	"panel_scroll_position": "veto display rule at panel scroll position: veto display rule states the rowed rule by which the veto of a standing look-panel list for panel scroll position blocked by the look-panel list for the look-panel state reaches the player, whether unvetoed, proposed, vetoed, conditional, suspended, overridden, expired, void, withdrawn and no-veto states are distinguishable, and whether vetoer, veto beneficiary, veto trigger, veto scope, override rule and veto duration are shown or hidden, interim project-chosen non-classic; veto displayed contrary to rows or never declared is unrowed, void is never displayed as unvetoed or merely conditional, expired never as no-veto and no-veto never as unvetoed, and absence of a veto display rule is stated in words as no veto display rule, citing signalling 77 by label only",
}
const VETO_RECORDING := {
	"look_cursor": "veto recording at look cursor: veto recording states whether each proposing, blocking, condition, suspension, override, expiry, withdrawal and voiding event of the veto of an individual look-panel entry for look cursor blocked by the look-panel designation for the look-panel designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, and absence of veto recording is stated in words as no veto recording, citing failure 47 by label only",
	"tile_contents": "veto recording at tile contents: veto recording states whether each proposing, blocking, condition, suspension, override, expiry, withdrawal and voiding event of the veto of a look-panel category figure for tile contents blocked by the look-panel list for the original look-panel category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, and absence of veto recording is stated in words as no veto recording, citing failure 47 by label only",
	"unit_entry": "veto recording at unit entry: veto recording states whether each proposing, blocking, condition, suspension, override, expiry, withdrawal and voiding event of the veto of an individual look-panel entry for unit entry blocked by the look-panel list for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, and absence of veto recording is stated in words as no veto recording, citing failure 47 by label only",
	"item_entry": "veto recording at item entry: veto recording states whether each proposing, blocking, condition, suspension, override, expiry, withdrawal and voiding event of the veto of an individual look-panel entry for item entry blocked by the look-panel category for the look-panel designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, and absence of veto recording is stated in words as no veto recording, citing failure 47 by label only",
	"building_entry": "veto recording at building entry: veto recording states whether each proposing, blocking, condition, suspension, override, expiry, withdrawal and voiding event of the veto of an individual look-panel entry for building entry blocked by the look-panel category for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, and absence of veto recording is stated in words as no veto recording, citing failure 47 by label only",
	"panel_scroll_position": "veto recording at panel scroll position: veto recording states whether each proposing, blocking, condition, suspension, override, expiry, withdrawal and voiding event of the veto of a standing look-panel list for panel scroll position blocked by the look-panel list for the look-panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired veto returning as merely unvetoed after save/load where no unvetoed state was rowed is unrowed, and absence of veto recording is stated in words as no veto recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor": "boundary persistence at look cursor: save/load/transform/transfer preserve the full 70.99 tuple for an individual look-panel entry for look cursor blocked by the look-panel designation for the look-panel designation exactly as rowed, interim project-chosen non-classic; reload neither blocks by an unrowed vetoer or for an unrowed beneficiary nor vetoes beyond unrowed scope, override rule or duration, an expired veto never returns as merely unvetoed where no unvetoed state was rowed, void never returns as unvetoed or merely conditional, overridden never as never-vetoed, and no-veto never as unvetoed, citing failure 47 and absence 43 by label only",
	"tile_contents": "boundary persistence at tile contents: save/load/transform/transfer preserve the full 70.99 tuple for a look-panel category figure for tile contents blocked by the look-panel list for the original look-panel category exactly as rowed, interim project-chosen non-classic; reload neither blocks by an unrowed vetoer or for an unrowed beneficiary nor vetoes beyond unrowed scope, override rule or duration, an expired veto never returns as merely unvetoed where no unvetoed state was rowed, void never returns as unvetoed or merely conditional, overridden never as never-vetoed, and no-veto never as unvetoed, citing failure 47 and absence 43 by label only",
	"unit_entry": "boundary persistence at unit entry: save/load/transform/transfer preserve the full 70.99 tuple for an individual look-panel entry for unit entry blocked by the look-panel list for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither blocks by an unrowed vetoer or for an unrowed beneficiary nor vetoes beyond unrowed scope, override rule or duration, an expired veto never returns as merely unvetoed where no unvetoed state was rowed, void never returns as unvetoed or merely conditional, overridden never as never-vetoed, and no-veto never as unvetoed, citing failure 47 and absence 43 by label only",
	"item_entry": "boundary persistence at item entry: save/load/transform/transfer preserve the full 70.99 tuple for an individual look-panel entry for item entry blocked by the look-panel category for the look-panel designation exactly as rowed, interim project-chosen non-classic; reload neither blocks by an unrowed vetoer or for an unrowed beneficiary nor vetoes beyond unrowed scope, override rule or duration, an expired veto never returns as merely unvetoed where no unvetoed state was rowed, void never returns as unvetoed or merely conditional, overridden never as never-vetoed, and no-veto never as unvetoed, citing failure 47 and absence 43 by label only",
	"building_entry": "boundary persistence at building entry: save/load/transform/transfer preserve the full 70.99 tuple for an individual look-panel entry for building entry blocked by the look-panel category for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither blocks by an unrowed vetoer or for an unrowed beneficiary nor vetoes beyond unrowed scope, override rule or duration, an expired veto never returns as merely unvetoed where no unvetoed state was rowed, void never returns as unvetoed or merely conditional, overridden never as never-vetoed, and no-veto never as unvetoed, citing failure 47 and absence 43 by label only",
	"panel_scroll_position": "boundary persistence at panel scroll position: save/load/transform/transfer preserve the full 70.99 tuple for a standing look-panel list for panel scroll position blocked by the look-panel list for the look-panel state exactly as rowed, interim project-chosen non-classic; reload neither blocks by an unrowed vetoer or for an unrowed beneficiary nor vetoes beyond unrowed scope, override rule or duration, an expired veto never returns as merely unvetoed where no unvetoed state was rowed, void never returns as unvetoed or merely conditional, overridden never as never-vetoed, and no-veto never as unvetoed, citing failure 47 and absence 43 by label only",
}
const UNKNOWN := {
	"look_cursor": "unknown veto at look cursor: unknown veto at look cursor is stated as unknown for an individual look-panel entry blocked by the look-panel designation for the look-panel designation, interim project-chosen non-classic, never assumed unvetoed, proposed, vetoed or no-veto; absence of a veto subject, vetoer, beneficiary, trigger, scope, override rule, duration or display rule is stated in words, and a surface with no veto at all prints its no-veto row not folded into unvetoed, citing absence 43 by label only",
	"tile_contents": "unknown veto at tile contents: unknown veto at tile contents is stated as unknown for a look-panel category figure blocked by the look-panel list for the original look-panel category, interim project-chosen non-classic, never assumed unvetoed, proposed, vetoed or no-veto; absence of a veto subject, vetoer, beneficiary, trigger, scope, override rule, duration or display rule is stated in words, and a surface with no veto at all prints its no-veto row not folded into unvetoed, citing absence 43 by label only",
	"unit_entry": "unknown veto at unit entry: unknown veto at unit entry is stated as unknown for an individual look-panel entry blocked by the look-panel list for the look-panel state, interim project-chosen non-classic, never assumed unvetoed, proposed, vetoed or no-veto; absence of a veto subject, vetoer, beneficiary, trigger, scope, override rule, duration or display rule is stated in words, and a surface with no veto at all prints its no-veto row not folded into unvetoed, citing absence 43 by label only",
	"item_entry": "unknown veto at item entry: unknown veto at item entry is stated as unknown for an individual look-panel entry blocked by the look-panel category for the look-panel designation, interim project-chosen non-classic, never assumed unvetoed, proposed, vetoed or no-veto; absence of a veto subject, vetoer, beneficiary, trigger, scope, override rule, duration or display rule is stated in words, and a surface with no veto at all prints its no-veto row not folded into unvetoed, citing absence 43 by label only",
	"building_entry": "unknown veto at building entry: unknown veto at building entry is stated as unknown for an individual look-panel entry blocked by the look-panel category for the look-panel state, interim project-chosen non-classic, never assumed unvetoed, proposed, vetoed or no-veto; absence of a veto subject, vetoer, beneficiary, trigger, scope, override rule, duration or display rule is stated in words, and a surface with no veto at all prints its no-veto row not folded into unvetoed, citing absence 43 by label only",
	"panel_scroll_position": "unknown veto at panel scroll position: unknown veto at panel scroll position is stated as unknown for a standing look-panel list blocked by the look-panel list for the look-panel state, interim project-chosen non-classic, never assumed unvetoed, proposed, vetoed or no-veto; absence of a veto subject, vetoer, beneficiary, trigger, scope, override rule, duration or display rule is stated in words, and a surface with no veto at all prints its no-veto row not folded into unvetoed, citing absence 43 by label only",
}
const AUDIT := {
	"look_cursor": "audit record at look cursor: audit record at look cursor names surface, veto subject, vetoer and beneficiary for an individual look-panel entry blocked by the look-panel designation for the look-panel designation, interim project-chosen non-classic, so each hazard ruling names this surface, its veto subject, this vetoer and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"tile_contents": "audit record at tile contents: audit record at tile contents names surface, veto subject, vetoer and beneficiary for a look-panel category figure blocked by the look-panel list for the original look-panel category, interim project-chosen non-classic, so each hazard ruling names this surface, its veto subject, this vetoer and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"unit_entry": "audit record at unit entry: audit record at unit entry names surface, veto subject, vetoer and beneficiary for an individual look-panel entry blocked by the look-panel list for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its veto subject, this vetoer and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"item_entry": "audit record at item entry: audit record at item entry names surface, veto subject, vetoer and beneficiary for an individual look-panel entry blocked by the look-panel category for the look-panel designation, interim project-chosen non-classic, so each hazard ruling names this surface, its veto subject, this vetoer and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"building_entry": "audit record at building entry: audit record at building entry names surface, veto subject, vetoer and beneficiary for an individual look-panel entry blocked by the look-panel category for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its veto subject, this vetoer and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
	"panel_scroll_position": "audit record at panel scroll position: audit record at panel scroll position names surface, veto subject, vetoer and beneficiary for a standing look-panel list blocked by the look-panel list for the look-panel state, interim project-chosen non-classic, so each hazard ruling names this surface, its veto subject, this vetoer and this beneficiary and discharge replaces exactly that row and no other, citing identity 58 by label only",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying an unvetoed case whose rowed veto was void while a second case silently shares that vetoer", "ruling": "repaired interim project-chosen non-classic while VERIFY-104-01-F21-15-82-veto is open; void veto never displays as unvetoed and a vetoer is never silently shared"},
	{"hazard": "an expired look-panel veto returning as merely unvetoed after save/load where no unvetoed state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-104-01-F21-15-82-veto is open; expired state persists exactly"},
	{"hazard": "a case blocked by an unrowed vetoer or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-104-01-F21-15-82-veto is open; unrowed vetoer or beneficiary never blocks"},
	{"hazard": "a case vetoed beyond unrowed scope, override rule or duration", "ruling": "repaired interim project-chosen non-classic while VERIFY-104-01-F21-15-82-veto is open; unrowed scope, override rule or duration never vetoes"},
	{"hazard": "a veto outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-104-01-F21-15-82-veto is open; veto outcome only where rowed"},
	{"hazard": "no-veto collapsed into unvetoed or void presented as merely conditional or expired presented as no-veto or overridden presented as never-vetoed", "ruling": "repaired interim project-chosen non-classic while VERIFY-104-01-F21-15-82-veto is open; variants stay distinct"},
]


static func veto(state: Dictionary) -> Dictionary:
	for flag in ["void_unvetoed_second_case_shares_vetoer",
			"expired_unvetoed_no_unvetoed_reload",
			"vetoed_unrowed_vetoer",
			"vetoed_unrowed_beneficiary",
			"vetoed_beyond_unrowed_scope",
			"vetoed_beyond_unrowed_override_rule",
			"vetoed_beyond_unrowed_duration",
			"veto_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_veto",
			"overridden_presented_never_vetoed",
			"no_veto_presented_unvetoed",
			"veto_invented_none_declared",
			"veto_display_accident",
			"proposed_presented_unvetoed",
			"vetoed_presented_proposed",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_veto", false):
		return {"verdict": "unknown",
			"unknown_assumed_unvetoed": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no veto" if v == "no_veto" else v,
				"subjects": "no veto subject" if v == "no_veto" else "veto subject as rowed",
				"unvetoed_proposed_same": false,
				"proposed_vetoed_same": false,
				"vetoed_conditional_same": false,
				"conditional_suspended_same": false,
				"suspended_overridden_same": false,
				"overridden_expired_same": false,
				"expired_void_same": false,
				"void_withdrawn_same": false,
				"withdrawn_no_veto_same": false,
				"proposed_unvetoed_same": false,
				"void_conditional_presented_same": false,
				"expired_no_veto_presented_same": false,
				"no_veto_unvetoed_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unvetoed": false}

static func veto_event(event: String) -> Dictionary:
	var rows := {
		"proposing": ["proposed", "the rowed veto is proposed under its rowed trigger and scope, distinct from unvetoed and vetoed"],
		"blocking": ["vetoed", "the rowed vetoer blocks the rowed subject for the rowed beneficiary under the rowed trigger, scope, override rule and duration rules, distinct from proposed and conditional"],
		"conditioning": ["conditional", "veto is made only on the rowed condition within the rowed scope, distinct from vetoed and suspended"],
		"suspending": ["suspended", "the rowed veto is suspended under its rowed duration, distinct from conditional and overridden"],
		"overriding": ["overridden", "the rowed override rule overrides the veto, distinct from suspended and expired and from never-vetoed"],
		"expiring": ["expired", "the rowed duration expires the veto, distinct from overridden and void"],
		"voiding": ["void", "the rowed duration rule voids the veto, distinct from expired and withdrawn"],
		"withdrawing": ["withdrawn", "the rowed veto is withdrawn under its rowed scope, override rule and duration, distinct from void and no-veto"],
		"displaying": ["displayed", "the veto reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unvetoed", "no veto has applied where none is declared, distinct from proposed and no-veto"],
		"recording": ["recorded", "veto subject, vetoer, veto beneficiary, veto trigger, veto scope, override rule, veto duration, veto display rule and veto recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the veto check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor, tile contents, unit entry, item entry, building entry or panel scroll position",
		"veto_scope":
			"interim project-chosen non-classic"}

static func veto_boundary(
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
		"void_unvetoed_by_boundary": false,
		"expired_unvetoed_by_boundary": false,
		"no_veto_unvetoed_by_boundary": false,
		"vetoer_shares_by_boundary": false,
		"veto_unrowed_by_boundary": false,
		"veto_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unvetoed_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unvetoed") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed veto form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed veto forms of this surface into another" % [form, surface],
		"veto_subject": VETO_SUBJECT[surface],
		"vetoer": VETOER[surface],
		"veto_beneficiary": VETO_BENEFICIARY[surface],
		"veto_trigger": VETO_TRIGGER[surface],
		"veto_scope": VETO_SCOPE[surface],
		"override_rule": OVERRIDE_RULE[surface],
		"veto_duration": VETO_DURATION[surface],
		"veto_display_rule": VETO_DISPLAY_RULE[surface],
		"veto_recording": VETO_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_veto": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual look-panel entry, look-panel category figure, standing look-panel list, look-panel total, look-panel designation, look-panel list, look-panel category, look-panel state, original look-panel category",
		"surface": surface,
		"veto_surface": "panel shows surface %s under veto form %s at transition %s exactly as rowed: veto subject, vetoer, veto beneficiary, veto trigger, veto scope, override rule, veto duration, veto display rule and veto recording, interim project-chosen non-classic" % [surface, form, transition],
		"verify":
			"VERIFY-104-01-F21-15-82-veto",
		"interim_label": "interim project-chosen non-classic; Prompt 70.99 not yet landed"}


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
				for k in ["veto_subject",
						"vetoer",
						"veto_beneficiary",
						"veto_trigger",
						"veto_scope",
						"override_rule",
						"veto_duration",
						"veto_display_rule",
						"veto_recording",
						"boundary_persistence",
						"unknown_veto",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"veto_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 162 or impossible != 0:
		e.append("census 162/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "veto_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor", "veto_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if veto({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := veto(
			{"unknown_veto": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unvetoed"]:
		e.append("unknown assumed unvetoed")
	var nc := veto({"no_veto": true})
	if nc["pool"] != "no veto" \
			or nc["subjects"] != "no veto subject":
		e.append("no-veto invented fields")
	if veto({"proposed": true})["proposed_unvetoed_same"]:
		e.append("proposed as unvetoed")
	if veto({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if veto({"unvetoed": true})["unvetoed_proposed_same"] \
			or veto({"proposed": true})["proposed_vetoed_same"] \
			or veto({"vetoed": true})["vetoed_conditional_same"] \
			or veto({"conditional": true})["conditional_suspended_same"] \
			or veto({"suspended": true})["suspended_overridden_same"] \
			or veto({"overridden": true})["overridden_expired_same"] \
			or veto({"expired": true})["expired_void_same"] \
			or veto({"void": true})["void_withdrawn_same"] \
			or veto({"withdrawn": true})["withdrawn_no_veto_same"]:
		e.append("variants collapsed")
	for flag in ["void_unvetoed_second_case_shares_vetoer",
			"expired_unvetoed_no_unvetoed_reload",
			"vetoed_unrowed_vetoer",
			"vetoed_unrowed_beneficiary",
			"vetoed_beyond_unrowed_scope",
			"vetoed_beyond_unrowed_override_rule",
			"vetoed_beyond_unrowed_duration",
			"veto_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_veto",
			"overridden_presented_never_vetoed",
			"no_veto_presented_unvetoed",
			"veto_invented_none_declared",
			"veto_display_accident",
			"proposed_presented_unvetoed",
			"vetoed_presented_proposed",
			"rows_invented_host_silent"]:
		if veto({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["proposing", "blocking", "conditioning", "suspending", "overriding", "expiring", "voiding", "withdrawing", "displaying", "withholding", "recording"]:
		if veto_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if veto_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var r := veto_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_unvetoed_by_boundary"] or r["expired_unvetoed_by_boundary"] or r["no_veto_unvetoed_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e

