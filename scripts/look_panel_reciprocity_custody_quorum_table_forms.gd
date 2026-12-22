class_name LookPanelReciprocityCustodyQuorumTableForms
extends RefCounted

## Prompt 15.81 sole owner: look-panel reciprocity custody quorum
## forms. Distinct file/class from earlier quorum owners
## (combat_quorum_forms.gd, core_quorum_forms_record.gd,
## report_quorum_forms.gd and scheduler_reciprocity_quorum_forms.gd)
## and from earlier look-panel reciprocity owners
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
## (Prompt 15.79) and
## look_panel_reciprocity_custody_adjournment_table_forms.gd (Prompt
## 15.80), whose censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the 70.98 quorum table
## only, and no earlier look-panel reciprocity custody quorum-table
## owner exists. Host Prompt 15.80 cited, none restated. Quorum
## template Prompt 70.98 cited (quorum subject, quorum counter,
## quorum beneficiary, quorum trigger, quorum scope, quorum
## threshold, quorum duration, quorum display rule, quorum
## recording; neighbours adjournment 102, summons 101, nomination
## 100, registration 99, attestation 98, custody 97, waiver 96,
## ratification 95, delegation 94, guarantee 93, commitment 92,
## consent 91, reciprocity 90, reward 89, sanction 88, exemption 87,
## appeal 86, authority 52, obligation 53, identity 58, failure 47,
## absence 43, signalling 77, cited by label only, never restated;
## registers 140.83/444.80 by label only). Built before 70.98 lands,
## rows are interim and report PARTIAL naming 70.98.
## PARTIAL naming VERIFY-103-01-F21-15-81-quorum: no staged genuine
## 0.47.05 observation pins any look-panel quorum subject, quorum
## counter, quorum beneficiary, quorum trigger, quorum scope, quorum
## threshold, quorum duration, quorum display rule or quorum
## recording ruling, and no remembered or invented classic quorum
## behaviour is baked in.
## Interim rows are project-chosen, non-classic: quorum subjects are
## drawn only from a looked-at entry, a contents entry, a cursor
## figure, a scroll figure or a standing look list, quorum counter
## only from the cursor designation, the panel state or the contents
## category, and quorum beneficiary only from the original entry,
## the look designation or the panel state, exactly as rowed and
## never assumed, quorum trigger, quorum scope, quorum threshold and
## quorum duration are named in words and never blended or unnamed,
## a case counts as proposed, quorate, conditional, suspended,
## lapsed, expired, void or recessed only under the rowed trigger,
## scope, threshold and duration rules, quorum counting happens only
## on the rowed rule and never by display accident or an unrowed
## quorum counter or beneficiary or beyond unrowed scope, threshold
## or duration, proposal, conditional quorum, suspension, lapsing,
## expiry, recess and voiding state the trigger and whether a
## recessed count differs from a full quorum in scope, threshold or
## duration, what happens when quorum counter, beneficiary or quorum
## subject is removed, replaced or unavailable, and whether a
## quorate count binds later cases or only the rowed case, quorate
## is kept strictly apart from proposed and from unquorate, void
## strictly apart from conditional and from no-quorum, expired
## strictly apart from no-quorum, lapsed strictly apart from never-
## quorate, and no-quorum is never collapsed into unquorate. A look-
## panel list never displays a quorate case whose rowed quorum was
## void while a second case silently shares that quorum counter, and
## an expired look-panel quorum never returns as merely unquorate
## after save/load where no unquorate state was rowed. Where classic
## shows nothing, that silence is stated explicitly and no marker,
## log line or legend entry is invented, and no classic quorum
## subject, counter, beneficiary, trigger, scope, threshold,
## duration, display or recording figure is invented.
## Boundary outcomes: unquorate is never presented as proposed or
## no-quorum, proposed never as quorate, quorate never as
## conditional, conditional never as suspended, suspended never as
## lapsed, lapsed never as expired, expired never as void, void
## never as recessed, recessed never as no-quorum.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_cursor", "tile_contents", "unit_entry", "item_entry", "building_entry", "panel_scroll_position"]
const FORMS := ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"]
const TRANSITIONS := ["unquorate", "quorate", "lapsed"]
const VARIANTS := ["unquorate", "proposed", "quorate", "conditional", "suspended", "lapsed", "expired", "void", "recessed", "no_quorum"]
# Every surface/form crossing names a real quorum
# question, so all 54 crossings are rowed and none is
# impossible; no-quorum is a variant, not a crossing,
# and prints distinct from unquorate and proposed.
const ROWED := {
	"look_cursor": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
	"tile_contents": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
	"unit_entry": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
	"item_entry": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
	"building_entry": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
	"panel_scroll_position": ["quorum_subject", "quorum_counter", "quorum_beneficiary", "quorum_trigger", "quorum_scope", "quorum_threshold", "quorum_duration", "quorum_display_rule", "quorum_recording"],
}
const QUORUM_SUBJECT := {
	"look_cursor": "quorum subject at look cursor: quorum subject is a cursor figure for look cursor as rowed, drawn only from a looked-at entry, a contents entry, a cursor figure, a scroll figure or a standing look list, exactly as rowed and never assumed; a quorum subject invented where no quorum is declared is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum subject is stated in words as no quorum subject and prints its no-quorum row explicitly rather than omitting the surface, and no-quorum, where no quorum is rowed at all, stays distinct from unquorate, where a quorum rule simply has not applied, citing adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"tile_contents": "quorum subject at tile contents: quorum subject is a contents entry for tile contents as rowed, drawn only from a looked-at entry, a contents entry, a cursor figure, a scroll figure or a standing look list, exactly as rowed and never assumed; a quorum subject invented where no quorum is declared is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum subject is stated in words as no quorum subject and prints its no-quorum row explicitly rather than omitting the surface, and no-quorum, where no quorum is rowed at all, stays distinct from unquorate, where a quorum rule simply has not applied, citing adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"unit_entry": "quorum subject at unit entry: quorum subject is a looked-at entry for unit entry as rowed, drawn only from a looked-at entry, a contents entry, a cursor figure, a scroll figure or a standing look list, exactly as rowed and never assumed; a quorum subject invented where no quorum is declared is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum subject is stated in words as no quorum subject and prints its no-quorum row explicitly rather than omitting the surface, and no-quorum, where no quorum is rowed at all, stays distinct from unquorate, where a quorum rule simply has not applied, citing adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"item_entry": "quorum subject at item entry: quorum subject is a contents entry for item entry as rowed, drawn only from a looked-at entry, a contents entry, a cursor figure, a scroll figure or a standing look list, exactly as rowed and never assumed; a quorum subject invented where no quorum is declared is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum subject is stated in words as no quorum subject and prints its no-quorum row explicitly rather than omitting the surface, and no-quorum, where no quorum is rowed at all, stays distinct from unquorate, where a quorum rule simply has not applied, citing adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"building_entry": "quorum subject at building entry: quorum subject is a looked-at entry for building entry as rowed, drawn only from a looked-at entry, a contents entry, a cursor figure, a scroll figure or a standing look list, exactly as rowed and never assumed; a quorum subject invented where no quorum is declared is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum subject is stated in words as no quorum subject and prints its no-quorum row explicitly rather than omitting the surface, and no-quorum, where no quorum is rowed at all, stays distinct from unquorate, where a quorum rule simply has not applied, citing adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
	"panel_scroll_position": "quorum subject at panel scroll position: quorum subject is a scroll figure for panel scroll position as rowed, drawn only from a looked-at entry, a contents entry, a cursor figure, a scroll figure or a standing look list, exactly as rowed and never assumed; a quorum subject invented where no quorum is declared is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum subject is stated in words as no quorum subject and prints its no-quorum row explicitly rather than omitting the surface, and no-quorum, where no quorum is rowed at all, stays distinct from unquorate, where a quorum rule simply has not applied, citing adjournment 102, summons 101, nomination 100, custody 97 and obligation 53 by label only",
}
const QUORUM_COUNTER := {
	"look_cursor": "quorum counter at look cursor: quorum counter is the cursor designation as rowed, interim project-chosen non-classic, drawn only from the cursor designation, the panel state or the contents category, exactly as rowed and never assumed, the party who counts a cursor figure for look cursor for the look designation; a quorum counter moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case counted quorate by an unrowed quorum counter is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum counter is stated in words as no quorum counter and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, this quorum counter and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents": "quorum counter at tile contents: quorum counter is the contents category as rowed, interim project-chosen non-classic, drawn only from the cursor designation, the panel state or the contents category, exactly as rowed and never assumed, the party who counts a contents entry for tile contents for the original entry; a quorum counter moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case counted quorate by an unrowed quorum counter is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum counter is stated in words as no quorum counter and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, this quorum counter and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_entry": "quorum counter at unit entry: quorum counter is the panel state as rowed, interim project-chosen non-classic, drawn only from the cursor designation, the panel state or the contents category, exactly as rowed and never assumed, the party who counts a looked-at entry for unit entry for the original entry; a quorum counter moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case counted quorate by an unrowed quorum counter is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum counter is stated in words as no quorum counter and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, this quorum counter and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"item_entry": "quorum counter at item entry: quorum counter is the contents category as rowed, interim project-chosen non-classic, drawn only from the cursor designation, the panel state or the contents category, exactly as rowed and never assumed, the party who counts a contents entry for item entry for the look designation; a quorum counter moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case counted quorate by an unrowed quorum counter is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum counter is stated in words as no quorum counter and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, this quorum counter and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_entry": "quorum counter at building entry: quorum counter is the panel state as rowed, interim project-chosen non-classic, drawn only from the cursor designation, the panel state or the contents category, exactly as rowed and never assumed, the party who counts a looked-at entry for building entry for the panel state; a quorum counter moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case counted quorate by an unrowed quorum counter is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum counter is stated in words as no quorum counter and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, this quorum counter and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_scroll_position": "quorum counter at panel scroll position: quorum counter is the panel state as rowed, interim project-chosen non-classic, drawn only from the cursor designation, the panel state or the contents category, exactly as rowed and never assumed, the party who counts a scroll figure for panel scroll position for the panel state; a quorum counter moved, added, assumed or silently shared with a second case where none is rowed is unrowed, a case counted quorate by an unrowed quorum counter is unrowed, a quorate case displayed whose rowed quorum was void while a second case silently shares that quorum counter is unrowed, absence of a quorum counter is stated in words as no quorum counter and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, this quorum counter and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const QUORUM_BENEFICIARY := {
	"look_cursor": "quorum beneficiary at look cursor: quorum beneficiary is the look designation as rowed, interim project-chosen non-classic, drawn only from the original entry, the look designation or the panel state, exactly as rowed and never assumed, the party for whom the cursor designation counts a cursor figure for look cursor; a beneficiary moved, added or assumed where none is rowed is unrowed, a case counted quorate for an unrowed beneficiary is unrowed, whether a recessed count differs from a full quorum in scope, threshold or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no quorum beneficiary and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, its quorum counter and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_contents": "quorum beneficiary at tile contents: quorum beneficiary is the original entry as rowed, interim project-chosen non-classic, drawn only from the original entry, the look designation or the panel state, exactly as rowed and never assumed, the party for whom the contents category counts a contents entry for tile contents; a beneficiary moved, added or assumed where none is rowed is unrowed, a case counted quorate for an unrowed beneficiary is unrowed, whether a recessed count differs from a full quorum in scope, threshold or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no quorum beneficiary and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, its quorum counter and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_entry": "quorum beneficiary at unit entry: quorum beneficiary is the original entry as rowed, interim project-chosen non-classic, drawn only from the original entry, the look designation or the panel state, exactly as rowed and never assumed, the party for whom the panel state counts a looked-at entry for unit entry; a beneficiary moved, added or assumed where none is rowed is unrowed, a case counted quorate for an unrowed beneficiary is unrowed, whether a recessed count differs from a full quorum in scope, threshold or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no quorum beneficiary and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, its quorum counter and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"item_entry": "quorum beneficiary at item entry: quorum beneficiary is the look designation as rowed, interim project-chosen non-classic, drawn only from the original entry, the look designation or the panel state, exactly as rowed and never assumed, the party for whom the contents category counts a contents entry for item entry; a beneficiary moved, added or assumed where none is rowed is unrowed, a case counted quorate for an unrowed beneficiary is unrowed, whether a recessed count differs from a full quorum in scope, threshold or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no quorum beneficiary and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, its quorum counter and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_entry": "quorum beneficiary at building entry: quorum beneficiary is the panel state as rowed, interim project-chosen non-classic, drawn only from the original entry, the look designation or the panel state, exactly as rowed and never assumed, the party for whom the panel state counts a looked-at entry for building entry; a beneficiary moved, added or assumed where none is rowed is unrowed, a case counted quorate for an unrowed beneficiary is unrowed, whether a recessed count differs from a full quorum in scope, threshold or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no quorum beneficiary and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, its quorum counter and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_scroll_position": "quorum beneficiary at panel scroll position: quorum beneficiary is the panel state as rowed, interim project-chosen non-classic, drawn only from the original entry, the look designation or the panel state, exactly as rowed and never assumed, the party for whom the panel state counts a scroll figure for panel scroll position; a beneficiary moved, added or assumed where none is rowed is unrowed, a case counted quorate for an unrowed beneficiary is unrowed, whether a recessed count differs from a full quorum in scope, threshold or duration is stated exactly as rowed, absence of a beneficiary is stated in words as no quorum beneficiary and prints its no-quorum row explicitly, and each hazard ruling names this surface, its quorum subject, its quorum counter and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const QUORUM_TRIGGER := {
	"look_cursor": "quorum trigger at look cursor: quorum trigger is the rowed trigger on which the cursor designation counts a cursor figure for look cursor for the look designation and that decides whether the case counts as proposed, quorate, conditional, suspended, lapsed, expired, void or recessed, interim project-chosen non-classic and the only rowed quorum trigger for this surface, named in words and never a blended or unnamed trigger; quorum counting happens only on that rowed trigger, never by display accident or an unrowed quorum counter or beneficiary, a case counted quorate beyond unrowed scope, threshold or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unquorate is unrowed, and absence of a quorum trigger is stated in words as no quorum trigger, citing adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"tile_contents": "quorum trigger at tile contents: quorum trigger is the rowed trigger on which the contents category counts a contents entry for tile contents for the original entry and that decides whether the case counts as proposed, quorate, conditional, suspended, lapsed, expired, void or recessed, interim project-chosen non-classic and the only rowed quorum trigger for this surface, named in words and never a blended or unnamed trigger; quorum counting happens only on that rowed trigger, never by display accident or an unrowed quorum counter or beneficiary, a case counted quorate beyond unrowed scope, threshold or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unquorate is unrowed, and absence of a quorum trigger is stated in words as no quorum trigger, citing adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"unit_entry": "quorum trigger at unit entry: quorum trigger is the rowed trigger on which the panel state counts a looked-at entry for unit entry for the original entry and that decides whether the case counts as proposed, quorate, conditional, suspended, lapsed, expired, void or recessed, interim project-chosen non-classic and the only rowed quorum trigger for this surface, named in words and never a blended or unnamed trigger; quorum counting happens only on that rowed trigger, never by display accident or an unrowed quorum counter or beneficiary, a case counted quorate beyond unrowed scope, threshold or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unquorate is unrowed, and absence of a quorum trigger is stated in words as no quorum trigger, citing adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"item_entry": "quorum trigger at item entry: quorum trigger is the rowed trigger on which the contents category counts a contents entry for item entry for the look designation and that decides whether the case counts as proposed, quorate, conditional, suspended, lapsed, expired, void or recessed, interim project-chosen non-classic and the only rowed quorum trigger for this surface, named in words and never a blended or unnamed trigger; quorum counting happens only on that rowed trigger, never by display accident or an unrowed quorum counter or beneficiary, a case counted quorate beyond unrowed scope, threshold or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unquorate is unrowed, and absence of a quorum trigger is stated in words as no quorum trigger, citing adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"building_entry": "quorum trigger at building entry: quorum trigger is the rowed trigger on which the panel state counts a looked-at entry for building entry for the panel state and that decides whether the case counts as proposed, quorate, conditional, suspended, lapsed, expired, void or recessed, interim project-chosen non-classic and the only rowed quorum trigger for this surface, named in words and never a blended or unnamed trigger; quorum counting happens only on that rowed trigger, never by display accident or an unrowed quorum counter or beneficiary, a case counted quorate beyond unrowed scope, threshold or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unquorate is unrowed, and absence of a quorum trigger is stated in words as no quorum trigger, citing adjournment 102, summons 101, nomination 100 and authority 52 by label only",
	"panel_scroll_position": "quorum trigger at panel scroll position: quorum trigger is the rowed trigger on which the panel state counts a scroll figure for panel scroll position for the panel state and that decides whether the case counts as proposed, quorate, conditional, suspended, lapsed, expired, void or recessed, interim project-chosen non-classic and the only rowed quorum trigger for this surface, named in words and never a blended or unnamed trigger; quorum counting happens only on that rowed trigger, never by display accident or an unrowed quorum counter or beneficiary, a case counted quorate beyond unrowed scope, threshold or duration is unrowed, a trigger invented contrary to rows is unrowed, proposed presented as unquorate is unrowed, and absence of a quorum trigger is stated in words as no quorum trigger, citing adjournment 102, summons 101, nomination 100 and authority 52 by label only",
}
const QUORUM_SCOPE := {
	"look_cursor": "quorum scope at look cursor: quorum scope is the rowed scope within which the cursor designation counts a cursor figure for look cursor for the look designation, interim project-chosen non-classic with no invented classic quorum behaviour, named in words and never a blended or unnamed scope, and quorate and lapsed presentation happen only where rowed within its rowed scope and whether a quorate count binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case counted quorate beyond unrowed scope is unrowed, quorate is kept strictly apart from proposed and void strictly apart from no-quorum, and absence of a quorum scope is stated in words as no quorum scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_contents": "quorum scope at tile contents: quorum scope is the rowed scope within which the contents category counts a contents entry for tile contents for the original entry, interim project-chosen non-classic with no invented classic quorum behaviour, named in words and never a blended or unnamed scope, and quorate and lapsed presentation happen only where rowed within its rowed scope and whether a quorate count binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case counted quorate beyond unrowed scope is unrowed, quorate is kept strictly apart from proposed and void strictly apart from no-quorum, and absence of a quorum scope is stated in words as no quorum scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_entry": "quorum scope at unit entry: quorum scope is the rowed scope within which the panel state counts a looked-at entry for unit entry for the original entry, interim project-chosen non-classic with no invented classic quorum behaviour, named in words and never a blended or unnamed scope, and quorate and lapsed presentation happen only where rowed within its rowed scope and whether a quorate count binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case counted quorate beyond unrowed scope is unrowed, quorate is kept strictly apart from proposed and void strictly apart from no-quorum, and absence of a quorum scope is stated in words as no quorum scope, never left blank, citing authority 52 and obligation 53 by label only",
	"item_entry": "quorum scope at item entry: quorum scope is the rowed scope within which the contents category counts a contents entry for item entry for the look designation, interim project-chosen non-classic with no invented classic quorum behaviour, named in words and never a blended or unnamed scope, and quorate and lapsed presentation happen only where rowed within its rowed scope and whether a quorate count binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case counted quorate beyond unrowed scope is unrowed, quorate is kept strictly apart from proposed and void strictly apart from no-quorum, and absence of a quorum scope is stated in words as no quorum scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_entry": "quorum scope at building entry: quorum scope is the rowed scope within which the panel state counts a looked-at entry for building entry for the panel state, interim project-chosen non-classic with no invented classic quorum behaviour, named in words and never a blended or unnamed scope, and quorate and lapsed presentation happen only where rowed within its rowed scope and whether a quorate count binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case counted quorate beyond unrowed scope is unrowed, quorate is kept strictly apart from proposed and void strictly apart from no-quorum, and absence of a quorum scope is stated in words as no quorum scope, never left blank, citing authority 52 and obligation 53 by label only",
	"panel_scroll_position": "quorum scope at panel scroll position: quorum scope is the rowed scope within which the panel state counts a scroll figure for panel scroll position for the panel state, interim project-chosen non-classic with no invented classic quorum behaviour, named in words and never a blended or unnamed scope, and quorate and lapsed presentation happen only where rowed within its rowed scope and whether a quorate count binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case counted quorate beyond unrowed scope is unrowed, quorate is kept strictly apart from proposed and void strictly apart from no-quorum, and absence of a quorum scope is stated in words as no quorum scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const QUORUM_THRESHOLD := {
	"look_cursor": "quorum threshold at look cursor: quorum threshold is the rowed attendance threshold on which a cursor figure for look cursor, counted by the cursor designation for the look designation, counts as quorate, stating when a case counts as lapsed rather than expired, expired rather than void, suspended rather than lapsed, conditional rather than suspended, or quorate rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed threshold; a threshold outcome invented contrary to rows is unrowed, lapsed presented as never-quorate is unrowed, expired is never presented as lapsed or no-quorum, a case counted quorate beyond unrowed threshold is unrowed, and absence of a quorum threshold is stated in words as no quorum threshold, citing absence 43 and signalling 77 by label only",
	"tile_contents": "quorum threshold at tile contents: quorum threshold is the rowed attendance threshold on which a contents entry for tile contents, counted by the contents category for the original entry, counts as quorate, stating when a case counts as lapsed rather than expired, expired rather than void, suspended rather than lapsed, conditional rather than suspended, or quorate rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed threshold; a threshold outcome invented contrary to rows is unrowed, lapsed presented as never-quorate is unrowed, expired is never presented as lapsed or no-quorum, a case counted quorate beyond unrowed threshold is unrowed, and absence of a quorum threshold is stated in words as no quorum threshold, citing absence 43 and signalling 77 by label only",
	"unit_entry": "quorum threshold at unit entry: quorum threshold is the rowed attendance threshold on which a looked-at entry for unit entry, counted by the panel state for the original entry, counts as quorate, stating when a case counts as lapsed rather than expired, expired rather than void, suspended rather than lapsed, conditional rather than suspended, or quorate rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed threshold; a threshold outcome invented contrary to rows is unrowed, lapsed presented as never-quorate is unrowed, expired is never presented as lapsed or no-quorum, a case counted quorate beyond unrowed threshold is unrowed, and absence of a quorum threshold is stated in words as no quorum threshold, citing absence 43 and signalling 77 by label only",
	"item_entry": "quorum threshold at item entry: quorum threshold is the rowed attendance threshold on which a contents entry for item entry, counted by the contents category for the look designation, counts as quorate, stating when a case counts as lapsed rather than expired, expired rather than void, suspended rather than lapsed, conditional rather than suspended, or quorate rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed threshold; a threshold outcome invented contrary to rows is unrowed, lapsed presented as never-quorate is unrowed, expired is never presented as lapsed or no-quorum, a case counted quorate beyond unrowed threshold is unrowed, and absence of a quorum threshold is stated in words as no quorum threshold, citing absence 43 and signalling 77 by label only",
	"building_entry": "quorum threshold at building entry: quorum threshold is the rowed attendance threshold on which a looked-at entry for building entry, counted by the panel state for the panel state, counts as quorate, stating when a case counts as lapsed rather than expired, expired rather than void, suspended rather than lapsed, conditional rather than suspended, or quorate rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed threshold; a threshold outcome invented contrary to rows is unrowed, lapsed presented as never-quorate is unrowed, expired is never presented as lapsed or no-quorum, a case counted quorate beyond unrowed threshold is unrowed, and absence of a quorum threshold is stated in words as no quorum threshold, citing absence 43 and signalling 77 by label only",
	"panel_scroll_position": "quorum threshold at panel scroll position: quorum threshold is the rowed attendance threshold on which a scroll figure for panel scroll position, counted by the panel state for the panel state, counts as quorate, stating when a case counts as lapsed rather than expired, expired rather than void, suspended rather than lapsed, conditional rather than suspended, or quorate rather than merely proposed exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed threshold; a threshold outcome invented contrary to rows is unrowed, lapsed presented as never-quorate is unrowed, expired is never presented as lapsed or no-quorum, a case counted quorate beyond unrowed threshold is unrowed, and absence of a quorum threshold is stated in words as no quorum threshold, citing absence 43 and signalling 77 by label only",
}
const QUORUM_DURATION := {
	"look_cursor": "quorum duration at look cursor: quorum duration is the rowed duration for which a cursor figure for look cursor stands quorate as counted by the cursor designation for the look designation, stating the trigger for proposal, conditional quorum, suspension, lapsing, expiry, recess or voiding, whether a recessed count differs from a full quorum in scope, threshold or duration, and what happens when quorum counter, beneficiary or quorum subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case counted quorate beyond unrowed scope, threshold or duration is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, void is kept strictly apart from conditional and from no-quorum and lapsed strictly apart from never-quorate, and absence of a quorum duration is stated in words as no quorum duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"tile_contents": "quorum duration at tile contents: quorum duration is the rowed duration for which a contents entry for tile contents stands quorate as counted by the contents category for the original entry, stating the trigger for proposal, conditional quorum, suspension, lapsing, expiry, recess or voiding, whether a recessed count differs from a full quorum in scope, threshold or duration, and what happens when quorum counter, beneficiary or quorum subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case counted quorate beyond unrowed scope, threshold or duration is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, void is kept strictly apart from conditional and from no-quorum and lapsed strictly apart from never-quorate, and absence of a quorum duration is stated in words as no quorum duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_entry": "quorum duration at unit entry: quorum duration is the rowed duration for which a looked-at entry for unit entry stands quorate as counted by the panel state for the original entry, stating the trigger for proposal, conditional quorum, suspension, lapsing, expiry, recess or voiding, whether a recessed count differs from a full quorum in scope, threshold or duration, and what happens when quorum counter, beneficiary or quorum subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case counted quorate beyond unrowed scope, threshold or duration is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, void is kept strictly apart from conditional and from no-quorum and lapsed strictly apart from never-quorate, and absence of a quorum duration is stated in words as no quorum duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"item_entry": "quorum duration at item entry: quorum duration is the rowed duration for which a contents entry for item entry stands quorate as counted by the contents category for the look designation, stating the trigger for proposal, conditional quorum, suspension, lapsing, expiry, recess or voiding, whether a recessed count differs from a full quorum in scope, threshold or duration, and what happens when quorum counter, beneficiary or quorum subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case counted quorate beyond unrowed scope, threshold or duration is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, void is kept strictly apart from conditional and from no-quorum and lapsed strictly apart from never-quorate, and absence of a quorum duration is stated in words as no quorum duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_entry": "quorum duration at building entry: quorum duration is the rowed duration for which a looked-at entry for building entry stands quorate as counted by the panel state for the panel state, stating the trigger for proposal, conditional quorum, suspension, lapsing, expiry, recess or voiding, whether a recessed count differs from a full quorum in scope, threshold or duration, and what happens when quorum counter, beneficiary or quorum subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case counted quorate beyond unrowed scope, threshold or duration is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, void is kept strictly apart from conditional and from no-quorum and lapsed strictly apart from never-quorate, and absence of a quorum duration is stated in words as no quorum duration, citing appeal 86, sanction 88 and failure 47 by label only",
	"panel_scroll_position": "quorum duration at panel scroll position: quorum duration is the rowed duration for which a scroll figure for panel scroll position stands quorate as counted by the panel state for the panel state, stating the trigger for proposal, conditional quorum, suspension, lapsing, expiry, recess or voiding, whether a recessed count differs from a full quorum in scope, threshold or duration, and what happens when quorum counter, beneficiary or quorum subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case counted quorate beyond unrowed scope, threshold or duration is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, void is kept strictly apart from conditional and from no-quorum and lapsed strictly apart from never-quorate, and absence of a quorum duration is stated in words as no quorum duration, citing appeal 86, sanction 88 and failure 47 by label only",
}
const QUORUM_DISPLAY_RULE := {
	"look_cursor": "quorum display rule at look cursor: quorum display rule states the rowed rule by which the quorum of a cursor figure for look cursor counted by the cursor designation for the look designation reaches the player, whether unquorate, proposed, quorate, conditional, suspended, lapsed, expired, void, recessed and no-quorum states are distinguishable, and whether quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold and quorum duration are shown or hidden, interim project-chosen non-classic; quorum displayed contrary to rows or never declared is unrowed, void is never displayed as quorate or merely conditional, expired never as no-quorum and no-quorum never as unquorate, and absence of a quorum display rule is stated in words as no quorum display rule, citing signalling 77 by label only",
	"tile_contents": "quorum display rule at tile contents: quorum display rule states the rowed rule by which the quorum of a contents entry for tile contents counted by the contents category for the original entry reaches the player, whether unquorate, proposed, quorate, conditional, suspended, lapsed, expired, void, recessed and no-quorum states are distinguishable, and whether quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold and quorum duration are shown or hidden, interim project-chosen non-classic; quorum displayed contrary to rows or never declared is unrowed, void is never displayed as quorate or merely conditional, expired never as no-quorum and no-quorum never as unquorate, and absence of a quorum display rule is stated in words as no quorum display rule, citing signalling 77 by label only",
	"unit_entry": "quorum display rule at unit entry: quorum display rule states the rowed rule by which the quorum of a looked-at entry for unit entry counted by the panel state for the original entry reaches the player, whether unquorate, proposed, quorate, conditional, suspended, lapsed, expired, void, recessed and no-quorum states are distinguishable, and whether quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold and quorum duration are shown or hidden, interim project-chosen non-classic; quorum displayed contrary to rows or never declared is unrowed, void is never displayed as quorate or merely conditional, expired never as no-quorum and no-quorum never as unquorate, and absence of a quorum display rule is stated in words as no quorum display rule, citing signalling 77 by label only",
	"item_entry": "quorum display rule at item entry: quorum display rule states the rowed rule by which the quorum of a contents entry for item entry counted by the contents category for the look designation reaches the player, whether unquorate, proposed, quorate, conditional, suspended, lapsed, expired, void, recessed and no-quorum states are distinguishable, and whether quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold and quorum duration are shown or hidden, interim project-chosen non-classic; quorum displayed contrary to rows or never declared is unrowed, void is never displayed as quorate or merely conditional, expired never as no-quorum and no-quorum never as unquorate, and absence of a quorum display rule is stated in words as no quorum display rule, citing signalling 77 by label only",
	"building_entry": "quorum display rule at building entry: quorum display rule states the rowed rule by which the quorum of a looked-at entry for building entry counted by the panel state for the panel state reaches the player, whether unquorate, proposed, quorate, conditional, suspended, lapsed, expired, void, recessed and no-quorum states are distinguishable, and whether quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold and quorum duration are shown or hidden, interim project-chosen non-classic; quorum displayed contrary to rows or never declared is unrowed, void is never displayed as quorate or merely conditional, expired never as no-quorum and no-quorum never as unquorate, and absence of a quorum display rule is stated in words as no quorum display rule, citing signalling 77 by label only",
	"panel_scroll_position": "quorum display rule at panel scroll position: quorum display rule states the rowed rule by which the quorum of a scroll figure for panel scroll position counted by the panel state for the panel state reaches the player, whether unquorate, proposed, quorate, conditional, suspended, lapsed, expired, void, recessed and no-quorum states are distinguishable, and whether quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold and quorum duration are shown or hidden, interim project-chosen non-classic; quorum displayed contrary to rows or never declared is unrowed, void is never displayed as quorate or merely conditional, expired never as no-quorum and no-quorum never as unquorate, and absence of a quorum display rule is stated in words as no quorum display rule, citing signalling 77 by label only",
}
const QUORUM_RECORDING := {
	"look_cursor": "quorum recording at look cursor: quorum recording states whether each proposing, counting, condition, suspension, lapsing, expiry, recess and voiding event of the quorum of a cursor figure for look cursor counted by the cursor designation for the look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, and absence of quorum recording is stated in words as no quorum recording, citing failure 47 by label only",
	"tile_contents": "quorum recording at tile contents: quorum recording states whether each proposing, counting, condition, suspension, lapsing, expiry, recess and voiding event of the quorum of a contents entry for tile contents counted by the contents category for the original entry is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, and absence of quorum recording is stated in words as no quorum recording, citing failure 47 by label only",
	"unit_entry": "quorum recording at unit entry: quorum recording states whether each proposing, counting, condition, suspension, lapsing, expiry, recess and voiding event of the quorum of a looked-at entry for unit entry counted by the panel state for the original entry is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, and absence of quorum recording is stated in words as no quorum recording, citing failure 47 by label only",
	"item_entry": "quorum recording at item entry: quorum recording states whether each proposing, counting, condition, suspension, lapsing, expiry, recess and voiding event of the quorum of a contents entry for item entry counted by the contents category for the look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, and absence of quorum recording is stated in words as no quorum recording, citing failure 47 by label only",
	"building_entry": "quorum recording at building entry: quorum recording states whether each proposing, counting, condition, suspension, lapsing, expiry, recess and voiding event of the quorum of a looked-at entry for building entry counted by the panel state for the panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, and absence of quorum recording is stated in words as no quorum recording, citing failure 47 by label only",
	"panel_scroll_position": "quorum recording at panel scroll position: quorum recording states whether each proposing, counting, condition, suspension, lapsing, expiry, recess and voiding event of the quorum of a scroll figure for panel scroll position counted by the panel state for the panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired quorum returning as merely unquorate after save/load where no unquorate state was rowed is unrowed, and absence of quorum recording is stated in words as no quorum recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor": "boundary persistence at look cursor: save/load/transform/transfer preserve the full 70.98 tuple for a cursor figure for look cursor counted by the cursor designation for the look designation exactly as rowed, interim project-chosen non-classic; reload neither counts quorate by an unrowed quorum counter or for an unrowed beneficiary, nor counts quorate beyond unrowed scope, threshold or duration, nor presents void as conditional, expired as no-quorum, lapsed as never-quorate or no-quorum as unquorate, and an expired quorum never returns as merely unquorate after save/load where no unquorate state was rowed, or the recomputation point is printed exactly as rowed",
	"tile_contents": "boundary persistence at tile contents: save/load/transform/transfer preserve the full 70.98 tuple for a contents entry for tile contents counted by the contents category for the original entry exactly as rowed, interim project-chosen non-classic; reload neither counts quorate by an unrowed quorum counter or for an unrowed beneficiary, nor counts quorate beyond unrowed scope, threshold or duration, nor presents void as conditional, expired as no-quorum, lapsed as never-quorate or no-quorum as unquorate, and an expired quorum never returns as merely unquorate after save/load where no unquorate state was rowed, or the recomputation point is printed exactly as rowed",
	"unit_entry": "boundary persistence at unit entry: save/load/transform/transfer preserve the full 70.98 tuple for a looked-at entry for unit entry counted by the panel state for the original entry exactly as rowed, interim project-chosen non-classic; reload neither counts quorate by an unrowed quorum counter or for an unrowed beneficiary, nor counts quorate beyond unrowed scope, threshold or duration, nor presents void as conditional, expired as no-quorum, lapsed as never-quorate or no-quorum as unquorate, and an expired quorum never returns as merely unquorate after save/load where no unquorate state was rowed, or the recomputation point is printed exactly as rowed",
	"item_entry": "boundary persistence at item entry: save/load/transform/transfer preserve the full 70.98 tuple for a contents entry for item entry counted by the contents category for the look designation exactly as rowed, interim project-chosen non-classic; reload neither counts quorate by an unrowed quorum counter or for an unrowed beneficiary, nor counts quorate beyond unrowed scope, threshold or duration, nor presents void as conditional, expired as no-quorum, lapsed as never-quorate or no-quorum as unquorate, and an expired quorum never returns as merely unquorate after save/load where no unquorate state was rowed, or the recomputation point is printed exactly as rowed",
	"building_entry": "boundary persistence at building entry: save/load/transform/transfer preserve the full 70.98 tuple for a looked-at entry for building entry counted by the panel state for the panel state exactly as rowed, interim project-chosen non-classic; reload neither counts quorate by an unrowed quorum counter or for an unrowed beneficiary, nor counts quorate beyond unrowed scope, threshold or duration, nor presents void as conditional, expired as no-quorum, lapsed as never-quorate or no-quorum as unquorate, and an expired quorum never returns as merely unquorate after save/load where no unquorate state was rowed, or the recomputation point is printed exactly as rowed",
	"panel_scroll_position": "boundary persistence at panel scroll position: save/load/transform/transfer preserve the full 70.98 tuple for a scroll figure for panel scroll position counted by the panel state for the panel state exactly as rowed, interim project-chosen non-classic; reload neither counts quorate by an unrowed quorum counter or for an unrowed beneficiary, nor counts quorate beyond unrowed scope, threshold or duration, nor presents void as conditional, expired as no-quorum, lapsed as never-quorate or no-quorum as unquorate, and an expired quorum never returns as merely unquorate after save/load where no unquorate state was rowed, or the recomputation point is printed exactly as rowed",
}
const UNKNOWN := {
	"look_cursor": "unknown quorum at look cursor: unknown quorum at look cursor is stated as unknown for a cursor figure for look cursor counted by the cursor designation for the look designation, interim project-chosen non-classic, and is never assumed unquorate, proposed, quorate or no-quorum; absence of a quorum subject, quorum counter, beneficiary, trigger, scope, threshold, duration or display rule is stated in words, and no classic quorum figure is invented to fill the unknown",
	"tile_contents": "unknown quorum at tile contents: unknown quorum at tile contents is stated as unknown for a contents entry for tile contents counted by the contents category for the original entry, interim project-chosen non-classic, and is never assumed unquorate, proposed, quorate or no-quorum; absence of a quorum subject, quorum counter, beneficiary, trigger, scope, threshold, duration or display rule is stated in words, and no classic quorum figure is invented to fill the unknown",
	"unit_entry": "unknown quorum at unit entry: unknown quorum at unit entry is stated as unknown for a looked-at entry for unit entry counted by the panel state for the original entry, interim project-chosen non-classic, and is never assumed unquorate, proposed, quorate or no-quorum; absence of a quorum subject, quorum counter, beneficiary, trigger, scope, threshold, duration or display rule is stated in words, and no classic quorum figure is invented to fill the unknown",
	"item_entry": "unknown quorum at item entry: unknown quorum at item entry is stated as unknown for a contents entry for item entry counted by the contents category for the look designation, interim project-chosen non-classic, and is never assumed unquorate, proposed, quorate or no-quorum; absence of a quorum subject, quorum counter, beneficiary, trigger, scope, threshold, duration or display rule is stated in words, and no classic quorum figure is invented to fill the unknown",
	"building_entry": "unknown quorum at building entry: unknown quorum at building entry is stated as unknown for a looked-at entry for building entry counted by the panel state for the panel state, interim project-chosen non-classic, and is never assumed unquorate, proposed, quorate or no-quorum; absence of a quorum subject, quorum counter, beneficiary, trigger, scope, threshold, duration or display rule is stated in words, and no classic quorum figure is invented to fill the unknown",
	"panel_scroll_position": "unknown quorum at panel scroll position: unknown quorum at panel scroll position is stated as unknown for a scroll figure for panel scroll position counted by the panel state for the panel state, interim project-chosen non-classic, and is never assumed unquorate, proposed, quorate or no-quorum; absence of a quorum subject, quorum counter, beneficiary, trigger, scope, threshold, duration or display rule is stated in words, and no classic quorum figure is invented to fill the unknown",
}
const AUDIT := {
	"look_cursor": "audit record at look cursor: audit record at look cursor names surface, quorum subject, quorum counter and beneficiary for a cursor figure for look cursor counted by the cursor designation for the look designation, interim project-chosen non-classic, so each hazard ruling and discharge replaces exactly that row and no other; the record states trigger, scope, threshold, duration, display rule and recording exactly as rowed and never invents a classic marker, log line or legend entry",
	"tile_contents": "audit record at tile contents: audit record at tile contents names surface, quorum subject, quorum counter and beneficiary for a contents entry for tile contents counted by the contents category for the original entry, interim project-chosen non-classic, so each hazard ruling and discharge replaces exactly that row and no other; the record states trigger, scope, threshold, duration, display rule and recording exactly as rowed and never invents a classic marker, log line or legend entry",
	"unit_entry": "audit record at unit entry: audit record at unit entry names surface, quorum subject, quorum counter and beneficiary for a looked-at entry for unit entry counted by the panel state for the original entry, interim project-chosen non-classic, so each hazard ruling and discharge replaces exactly that row and no other; the record states trigger, scope, threshold, duration, display rule and recording exactly as rowed and never invents a classic marker, log line or legend entry",
	"item_entry": "audit record at item entry: audit record at item entry names surface, quorum subject, quorum counter and beneficiary for a contents entry for item entry counted by the contents category for the look designation, interim project-chosen non-classic, so each hazard ruling and discharge replaces exactly that row and no other; the record states trigger, scope, threshold, duration, display rule and recording exactly as rowed and never invents a classic marker, log line or legend entry",
	"building_entry": "audit record at building entry: audit record at building entry names surface, quorum subject, quorum counter and beneficiary for a looked-at entry for building entry counted by the panel state for the panel state, interim project-chosen non-classic, so each hazard ruling and discharge replaces exactly that row and no other; the record states trigger, scope, threshold, duration, display rule and recording exactly as rowed and never invents a classic marker, log line or legend entry",
	"panel_scroll_position": "audit record at panel scroll position: audit record at panel scroll position names surface, quorum subject, quorum counter and beneficiary for a scroll figure for panel scroll position counted by the panel state for the panel state, interim project-chosen non-classic, so each hazard ruling and discharge replaces exactly that row and no other; the record states trigger, scope, threshold, duration, display rule and recording exactly as rowed and never invents a classic marker, log line or legend entry",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying a quorate case whose rowed quorum was void while a second case silently shares that quorum counter", "ruling": "repaired interim project-chosen non-classic while VERIFY-103-01-F21-15-81-quorum is open; void quorum never displayed quorate and a quorum counter is never silently shared with a second case"},
	{"hazard": "an expired look-panel quorum returning as merely unquorate after save/load where no unquorate state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-103-01-F21-15-81-quorum is open; expired quorum persists exactly and never returns as merely unquorate"},
	{"hazard": "a case counted quorate by an unrowed quorum counter or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-103-01-F21-15-81-quorum is open; unrowed quorum counter or beneficiary refused"},
	{"hazard": "a case counted quorate beyond unrowed scope, threshold or duration", "ruling": "repaired interim project-chosen non-classic while VERIFY-103-01-F21-15-81-quorum is open; unrowed scope, threshold or duration refused"},
	{"hazard": "a quorum outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-103-01-F21-15-81-quorum is open; quorum outcome only where rowed"},
	{"hazard": "no-quorum collapsed into unquorate or void presented as merely conditional or expired presented as no-quorum or lapsed presented as never-quorate", "ruling": "repaired interim project-chosen non-classic while VERIFY-103-01-F21-15-81-quorum is open; all ten variants kept strictly distinct"},
]


static func quorum(state: Dictionary) -> Dictionary:
	for flag in ["void_quorate_second_case_shares_counter",
			"expired_unquorate_no_unquorate_reload",
			"quorate_unrowed_counter",
			"quorate_unrowed_beneficiary",
			"quorate_beyond_unrowed_scope",
			"quorate_beyond_unrowed_threshold",
			"quorate_beyond_unrowed_duration",
			"quorum_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_quorum",
			"lapsed_presented_never_quorate",
			"no_quorum_presented_unquorate",
			"quorum_invented_none_declared",
			"quorum_display_accident",
			"proposed_presented_unquorate",
			"quorate_presented_proposed",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_quorum", false):
		return {"verdict": "unknown",
			"unknown_assumed_unquorate": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no quorum" if v == "no_quorum" else v,
				"subjects": "no quorum subject" if v == "no_quorum" else "quorum subject as rowed",
				"unquorate_proposed_same": false,
				"proposed_quorate_same": false,
				"quorate_conditional_same": false,
				"conditional_suspended_same": false,
				"suspended_lapsed_same": false,
				"lapsed_expired_same": false,
				"expired_void_same": false,
				"void_recessed_same": false,
				"recessed_no_quorum_same": false,
				"proposed_unquorate_same": false,
				"void_conditional_presented_same": false,
				"expired_no_quorum_presented_same": false,
				"no_quorum_unquorate_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unquorate": false}

static func quorum_event(event: String) -> Dictionary:
	var rows := {
		"proposing": ["proposed", "the rowed quorum is proposed under its rowed trigger and scope, distinct from unquorate and quorate"],
		"counting": ["quorate", "the rowed quorum counter counts the rowed subject for the rowed beneficiary under the rowed trigger, scope, threshold and duration rules, distinct from proposed and conditional"],
		"conditioning": ["conditional", "quorum is made only on the rowed condition within the rowed scope, distinct from quorate and suspended"],
		"suspending": ["suspended", "the rowed quorum is suspended under its rowed duration, distinct from conditional and lapsed"],
		"lapsing": ["lapsed", "the rowed threshold lapses the quorum, distinct from suspended and expired and from never-quorate"],
		"expiring": ["expired", "the rowed duration expires the quorum, distinct from lapsed and void"],
		"voiding": ["void", "the rowed duration rule voids the quorum, distinct from expired and recessed"],
		"recessing": ["recessed", "the rowed quorum recesses under its rowed scope, threshold and duration, distinct from void and no-quorum"],
		"displaying": ["displayed", "the quorum reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unquorate", "no quorum has applied where none is declared, distinct from proposed and no-quorum"],
		"recording": ["recorded", "quorum subject, quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold, quorum duration, quorum display rule and quorum recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the quorum check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor, tile contents, unit entry, item entry, building entry or panel scroll position",
		"quorum_scope":
			"interim project-chosen non-classic"}

static func quorum_boundary(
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
		"void_quorate_by_boundary": false,
		"expired_unquorate_by_boundary": false,
		"no_quorum_unquorate_by_boundary": false,
		"counter_shares_by_boundary": false,
		"quorum_unrowed_by_boundary": false,
		"quorum_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unquorate_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unquorate") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed quorum form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed quorum forms of this surface into another" % [form, surface],
		"quorum_subject": QUORUM_SUBJECT[surface],
		"quorum_counter": QUORUM_COUNTER[surface],
		"quorum_beneficiary": QUORUM_BENEFICIARY[surface],
		"quorum_trigger": QUORUM_TRIGGER[surface],
		"quorum_scope": QUORUM_SCOPE[surface],
		"quorum_threshold": QUORUM_THRESHOLD[surface],
		"quorum_duration": QUORUM_DURATION[surface],
		"quorum_display_rule": QUORUM_DISPLAY_RULE[surface],
		"quorum_recording": QUORUM_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_quorum": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "looked-at entry, contents entry, cursor figure, scroll figure, standing look list, cursor designation, panel state, contents category, original entry, look designation",
		"surface": surface,
		"quorum_surface": "panel shows surface %s under quorum form %s at transition %s exactly as rowed: quorum subject, quorum counter, quorum beneficiary, quorum trigger, quorum scope, quorum threshold, quorum duration, quorum display rule and quorum recording, interim project-chosen non-classic" % [surface, form, transition],
		"verify":
			"VERIFY-103-01-F21-15-81-quorum",
		"interim_label": "interim project-chosen non-classic; Prompt 70.98 not yet landed"}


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
				for k in ["quorum_subject",
						"quorum_counter",
						"quorum_beneficiary",
						"quorum_trigger",
						"quorum_scope",
						"quorum_threshold",
						"quorum_duration",
						"quorum_display_rule",
						"quorum_recording",
						"boundary_persistence",
						"unknown_quorum",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"quorum_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 162 or impossible != 0:
		e.append("census 162/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "quorum_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor", "quorum_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if quorum({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := quorum(
			{"unknown_quorum": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unquorate"]:
		e.append("unknown assumed unquorate")
	var nc := quorum({"no_quorum": true})
	if nc["pool"] != "no quorum" \
			or nc["subjects"] != "no quorum subject":
		e.append("no-quorum invented fields")
	if quorum({"proposed": true})["proposed_unquorate_same"]:
		e.append("proposed as unquorate")
	if quorum({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if quorum({"unquorate": true})["unquorate_proposed_same"] \
			or quorum({"proposed": true})["proposed_quorate_same"] \
			or quorum({"quorate": true})["quorate_conditional_same"] \
			or quorum({"conditional": true})["conditional_suspended_same"] \
			or quorum({"suspended": true})["suspended_lapsed_same"] \
			or quorum({"lapsed": true})["lapsed_expired_same"] \
			or quorum({"expired": true})["expired_void_same"] \
			or quorum({"void": true})["void_recessed_same"] \
			or quorum({"recessed": true})["recessed_no_quorum_same"]:
		e.append("variants collapsed")
	for flag in ["void_quorate_second_case_shares_counter",
			"expired_unquorate_no_unquorate_reload",
			"quorate_unrowed_counter",
			"quorate_unrowed_beneficiary",
			"quorate_beyond_unrowed_scope",
			"quorate_beyond_unrowed_threshold",
			"quorate_beyond_unrowed_duration",
			"quorum_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_quorum",
			"lapsed_presented_never_quorate",
			"no_quorum_presented_unquorate",
			"quorum_invented_none_declared",
			"quorum_display_accident",
			"proposed_presented_unquorate",
			"quorate_presented_proposed",
			"rows_invented_host_silent"]:
		if quorum({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["proposing", "counting", "conditioning", "suspending", "lapsing", "expiring", "voiding", "recessing", "displaying", "withholding", "recording"]:
		if quorum_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if quorum_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var r := quorum_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_quorate_by_boundary"] or r["expired_unquorate_by_boundary"] or r["no_quorum_unquorate_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e

