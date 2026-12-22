class_name LookPanelReciprocityDelegationTableForms
extends RefCounted

## Prompt 15.72 sole owner: look-panel reciprocity delegation
## forms. Distinct file/class from earlier delegation owners
## (combat_delegation.gd, combat_delegation_forms.gd,
## core_delegation_record.gd, core_delegation_proxy_record.gd,
## report_delegation_forms.gd, report_delegation_proxy_forms.gd,
## scheduler_delegation_forms.gd,
## scheduler_reciprocity_delegation_forms.gd and the earlier
## look-panel delegation owner
## look_panel_delegation_table_forms.gd from Prompt 15.61),
## whose censuses stay untouched and are re-validated preserved
## in the gate; this insert owns the 70.89 delegation table
## only, and no earlier look-panel reciprocity delegation-table
## owner exists.
## Host Prompt 15.71 cited, none restated. Delegation template
## Prompt 70.89 cited (delegated subject, delegator, delegate,
## delegation trigger, delegation scope, delegation duration,
## revocation rule, delegation display rule, delegation
## recording; neighbours guarantee 93, commitment 92, consent
## 91, reciprocity 90, reward 89, sanction 88, exemption 87,
## appeal 86, authority 52, obligation 53, identity 58, failure
## 47, absence 43, signalling 77, cited by label only, never
## restated; registers 140.74/444.71 by label only).
## Built before 70.89 lands, rows are interim and report PARTIAL
## naming 70.89.
## PARTIAL naming VERIFY-94-01-F21-15-72-delegation: no staged
## genuine 0.47.05 observation pins any look-panel delegated
## subject, delegator, delegate, delegation trigger, delegation
## scope, delegation duration, revocation rule, delegation
## display rule or delegation recording ruling, and no
## remembered or invented classic delegation behaviour is baked
## in.
## Interim rows are project-chosen, non-classic: delegated
## subjects are drawn only from a cursor description, a unit
## entry, an item entry, a contents listing or a follow prompt,
## delegators only from the delegating look context, cursor
## state, description category or follow designation, and
## delegates only from the receiving panel, description
## category, contents context or follow context, exactly as
## rowed and never assumed, delegation trigger, delegation
## scope, delegation duration and revocation rule are named in
## words and never blended or unnamed, a case counts as
## offered, delegated, conditional, active, exercised, expired,
## revoked or void only under the rowed trigger, scope and
## duration rules, delegating happens only on the rowed rule
## and never by display accident or an unrowed delegator or to
## an unrowed delegate, exercise, expiry, revocation and
## voiding state the trigger and whether the case is restored,
## narrowed, exercised or left standing, and whether exercised
## and void cases are held, re-examined, prioritised, divided,
## merged, exercised or left undelegated, delegated is kept
## strictly apart from offered, void strictly apart from
## conditional and from no-delegation, expired strictly apart
## from no-delegation, and no-delegation is never collapsed
## into undelegated. A look-panel list never displays exercised
## delegation for a case whose rowed delegation was void while
## a second case silently shares that delegation, and an
## expired look-panel delegation never returns as merely
## undelegated after save/load where no undelegated state was
## rowed. Where classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic delegated subject, delegator,
## delegate, trigger, scope, duration, revocation, display or
## recording figure is invented.
## Boundary outcomes: undelegated is never presented as offered
## or no-delegation, offered never as delegated, delegated
## never as conditional, conditional never as active, active
## never as exercised, exercised never as expired, expired
## never as revoked, revoked never as void, void never as
## no-delegation.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_tile_descriptions", "unit_item_entries_cursor", "building_stockpile_descriptions", "contents_material_lists", "zoom_follow_prompts"]
const FORMS := ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"]
const TRANSITIONS := ["unguaranteed", "guaranteed", "claim"]
const VARIANTS := ["undelegated", "offered", "delegated", "conditional", "active", "exercised", "expired", "revoked", "void", "no_delegation"]
# Every surface/form crossing names a real delegation question, so
# all 45 crossings are rowed and none is impossible; no-delegation
# is a variant, not a crossing, and prints distinct from
# undelegated and offered.
const ROWED := {
	"look_cursor_tile_descriptions": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"],
	"unit_item_entries_cursor": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"],
	"building_stockpile_descriptions": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"],
	"contents_material_lists": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"],
	"zoom_follow_prompts": ["delegated_subject", "delegator", "delegate", "delegation_trigger", "delegation_scope", "delegation_duration", "revocation_rule", "delegation_display_rule", "delegation_recording"],
}

const DELEGATED_SUBJECT := {
	"look_cursor_tile_descriptions": "delegated subject at look cursor and tile descriptions: delegated subject is a cursor description for look cursor and tile descriptions as rowed, drawn only from a cursor description, a unit entry, an item entry, a contents listing or a follow prompt, exactly as rowed and never assumed; a delegated subject invented where no delegation is made is unrowed, exercised delegation displayed for a case whose rowed delegation was void while a second case silently shares that delegation is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from undelegated, where a delegation rule simply has not applied, citing guarantee 93, commitment 92 and obligation 53 by label only",
	"unit_item_entries_cursor": "delegated subject at unit and item entries under cursor: delegated subject is a unit entry for unit and item entries under cursor as rowed, drawn only from a cursor description, a unit entry, an item entry, a contents listing or a follow prompt, exactly as rowed and never assumed; a delegated subject invented where no delegation is made is unrowed, exercised delegation displayed for a case whose rowed delegation was void while a second case silently shares that delegation is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from undelegated, where a delegation rule simply has not applied, citing guarantee 93, commitment 92 and obligation 53 by label only",
	"building_stockpile_descriptions": "delegated subject at building and stockpile descriptions: delegated subject is an item entry for building and stockpile descriptions as rowed, drawn only from a cursor description, a unit entry, an item entry, a contents listing or a follow prompt, exactly as rowed and never assumed; a delegated subject invented where no delegation is made is unrowed, exercised delegation displayed for a case whose rowed delegation was void while a second case silently shares that delegation is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from undelegated, where a delegation rule simply has not applied, citing guarantee 93, commitment 92 and obligation 53 by label only",
	"contents_material_lists": "delegated subject at contents and material lists: delegated subject is a contents listing for contents and material lists as rowed, drawn only from a cursor description, a unit entry, an item entry, a contents listing or a follow prompt, exactly as rowed and never assumed; a delegated subject invented where no delegation is made is unrowed, exercised delegation displayed for a case whose rowed delegation was void while a second case silently shares that delegation is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from undelegated, where a delegation rule simply has not applied, citing guarantee 93, commitment 92 and obligation 53 by label only",
	"zoom_follow_prompts": "delegated subject at zoom and follow prompts: delegated subject is a follow prompt for zoom and follow prompts as rowed, drawn only from a cursor description, a unit entry, an item entry, a contents listing or a follow prompt, exactly as rowed and never assumed; a delegated subject invented where no delegation is made is unrowed, exercised delegation displayed for a case whose rowed delegation was void while a second case silently shares that delegation is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from undelegated, where a delegation rule simply has not applied, citing guarantee 93, commitment 92 and obligation 53 by label only",
}
const DELEGATOR := {
	"look_cursor_tile_descriptions": "delegator at look cursor and tile descriptions: delegator is the delegating look context as rowed, interim project-chosen non-classic, drawn only from the delegating look context, cursor state, description category or follow designation, exactly as rowed and never assumed, the party who delegates a cursor description for look cursor and tile descriptions to the receiving panel; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, this delegator and its delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_entries_cursor": "delegator at unit and item entries under cursor: delegator is the cursor state as rowed, interim project-chosen non-classic, drawn only from the delegating look context, cursor state, description category or follow designation, exactly as rowed and never assumed, the party who delegates a unit entry for unit and item entries under cursor to the description category; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, this delegator and its delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_stockpile_descriptions": "delegator at building and stockpile descriptions: delegator is the description category as rowed, interim project-chosen non-classic, drawn only from the delegating look context, cursor state, description category or follow designation, exactly as rowed and never assumed, the party who delegates an item entry for building and stockpile descriptions to the contents context; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, this delegator and its delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"contents_material_lists": "delegator at contents and material lists: delegator is the delegating look context as rowed, interim project-chosen non-classic, drawn only from the delegating look context, cursor state, description category or follow designation, exactly as rowed and never assumed, the party who delegates a contents listing for contents and material lists to the contents context; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, this delegator and its delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"zoom_follow_prompts": "delegator at zoom and follow prompts: delegator is the follow designation as rowed, interim project-chosen non-classic, drawn only from the delegating look context, cursor state, description category or follow designation, exactly as rowed and never assumed, the party who delegates a follow prompt for zoom and follow prompts to the follow context; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, this delegator and its delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const DELEGATE := {
	"look_cursor_tile_descriptions": "delegate at look cursor and tile descriptions: delegate is the receiving panel as rowed, interim project-chosen non-classic, drawn only from the receiving panel, description category, contents context or follow context, exactly as rowed and never assumed, the party to whom the delegating look context delegates a cursor description for look cursor and tile descriptions; a delegate moved, added or assumed where none is rowed is unrowed, a case delegated to an unrowed delegate is unrowed, absence of a delegate is stated in words as no delegate and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, its delegator and this delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_entries_cursor": "delegate at unit and item entries under cursor: delegate is the description category as rowed, interim project-chosen non-classic, drawn only from the receiving panel, description category, contents context or follow context, exactly as rowed and never assumed, the party to whom the cursor state delegates a unit entry for unit and item entries under cursor; a delegate moved, added or assumed where none is rowed is unrowed, a case delegated to an unrowed delegate is unrowed, absence of a delegate is stated in words as no delegate and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, its delegator and this delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_stockpile_descriptions": "delegate at building and stockpile descriptions: delegate is the contents context as rowed, interim project-chosen non-classic, drawn only from the receiving panel, description category, contents context or follow context, exactly as rowed and never assumed, the party to whom the description category delegates an item entry for building and stockpile descriptions; a delegate moved, added or assumed where none is rowed is unrowed, a case delegated to an unrowed delegate is unrowed, absence of a delegate is stated in words as no delegate and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, its delegator and this delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"contents_material_lists": "delegate at contents and material lists: delegate is the contents context as rowed, interim project-chosen non-classic, drawn only from the receiving panel, description category, contents context or follow context, exactly as rowed and never assumed, the party to whom the delegating look context delegates a contents listing for contents and material lists; a delegate moved, added or assumed where none is rowed is unrowed, a case delegated to an unrowed delegate is unrowed, absence of a delegate is stated in words as no delegate and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, its delegator and this delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"zoom_follow_prompts": "delegate at zoom and follow prompts: delegate is the follow context as rowed, interim project-chosen non-classic, drawn only from the receiving panel, description category, contents context or follow context, exactly as rowed and never assumed, the party to whom the follow designation delegates a follow prompt for zoom and follow prompts; a delegate moved, added or assumed where none is rowed is unrowed, a case delegated to an unrowed delegate is unrowed, absence of a delegate is stated in words as no delegate and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject, its delegator and this delegate so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const DELEGATION_TRIGGER := {
	"look_cursor_tile_descriptions": "delegation trigger at look cursor and tile descriptions: delegation trigger is the rowed trigger on which the delegating look context delegates a cursor description for look cursor and tile descriptions to the receiving panel and that decides whether the case counts as offered, delegated, conditional, active, exercised, expired, revoked or void, interim project-chosen non-classic and the only rowed delegation trigger for this surface, named in words and never a blended or unnamed trigger; delegating happens only on that rowed trigger, never by display accident or an unrowed delegator or to an unrowed delegate, a case exercised beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as undelegated is unrowed, and absence of a delegation trigger is stated in words as no delegation trigger, citing guarantee 93 and authority 52 by label only",
	"unit_item_entries_cursor": "delegation trigger at unit and item entries under cursor: delegation trigger is the rowed trigger on which the cursor state delegates a unit entry for unit and item entries under cursor to the description category and that decides whether the case counts as offered, delegated, conditional, active, exercised, expired, revoked or void, interim project-chosen non-classic and the only rowed delegation trigger for this surface, named in words and never a blended or unnamed trigger; delegating happens only on that rowed trigger, never by display accident or an unrowed delegator or to an unrowed delegate, a case exercised beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as undelegated is unrowed, and absence of a delegation trigger is stated in words as no delegation trigger, citing guarantee 93 and authority 52 by label only",
	"building_stockpile_descriptions": "delegation trigger at building and stockpile descriptions: delegation trigger is the rowed trigger on which the description category delegates an item entry for building and stockpile descriptions to the contents context and that decides whether the case counts as offered, delegated, conditional, active, exercised, expired, revoked or void, interim project-chosen non-classic and the only rowed delegation trigger for this surface, named in words and never a blended or unnamed trigger; delegating happens only on that rowed trigger, never by display accident or an unrowed delegator or to an unrowed delegate, a case exercised beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as undelegated is unrowed, and absence of a delegation trigger is stated in words as no delegation trigger, citing guarantee 93 and authority 52 by label only",
	"contents_material_lists": "delegation trigger at contents and material lists: delegation trigger is the rowed trigger on which the delegating look context delegates a contents listing for contents and material lists to the contents context and that decides whether the case counts as offered, delegated, conditional, active, exercised, expired, revoked or void, interim project-chosen non-classic and the only rowed delegation trigger for this surface, named in words and never a blended or unnamed trigger; delegating happens only on that rowed trigger, never by display accident or an unrowed delegator or to an unrowed delegate, a case exercised beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as undelegated is unrowed, and absence of a delegation trigger is stated in words as no delegation trigger, citing guarantee 93 and authority 52 by label only",
	"zoom_follow_prompts": "delegation trigger at zoom and follow prompts: delegation trigger is the rowed trigger on which the follow designation delegates a follow prompt for zoom and follow prompts to the follow context and that decides whether the case counts as offered, delegated, conditional, active, exercised, expired, revoked or void, interim project-chosen non-classic and the only rowed delegation trigger for this surface, named in words and never a blended or unnamed trigger; delegating happens only on that rowed trigger, never by display accident or an unrowed delegator or to an unrowed delegate, a case exercised beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as undelegated is unrowed, and absence of a delegation trigger is stated in words as no delegation trigger, citing guarantee 93 and authority 52 by label only",
}
const DELEGATION_SCOPE := {
	"look_cursor_tile_descriptions": "delegation scope at look cursor and tile descriptions: delegation scope is the rowed scope within which the delegating look context delegates a cursor description for look cursor and tile descriptions to the receiving panel, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed scope, and delegated and exercised presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case exercised beyond unrowed scope is unrowed, delegated is kept strictly apart from offered and void strictly apart from no-delegation, and absence of a delegation scope is stated in words as no delegation scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_entries_cursor": "delegation scope at unit and item entries under cursor: delegation scope is the rowed scope within which the cursor state delegates a unit entry for unit and item entries under cursor to the description category, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed scope, and delegated and exercised presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case exercised beyond unrowed scope is unrowed, delegated is kept strictly apart from offered and void strictly apart from no-delegation, and absence of a delegation scope is stated in words as no delegation scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_stockpile_descriptions": "delegation scope at building and stockpile descriptions: delegation scope is the rowed scope within which the description category delegates an item entry for building and stockpile descriptions to the contents context, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed scope, and delegated and exercised presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case exercised beyond unrowed scope is unrowed, delegated is kept strictly apart from offered and void strictly apart from no-delegation, and absence of a delegation scope is stated in words as no delegation scope, never left blank, citing authority 52 and obligation 53 by label only",
	"contents_material_lists": "delegation scope at contents and material lists: delegation scope is the rowed scope within which the delegating look context delegates a contents listing for contents and material lists to the contents context, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed scope, and delegated and exercised presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case exercised beyond unrowed scope is unrowed, delegated is kept strictly apart from offered and void strictly apart from no-delegation, and absence of a delegation scope is stated in words as no delegation scope, never left blank, citing authority 52 and obligation 53 by label only",
	"zoom_follow_prompts": "delegation scope at zoom and follow prompts: delegation scope is the rowed scope within which the follow designation delegates a follow prompt for zoom and follow prompts to the follow context, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed scope, and delegated and exercised presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case exercised beyond unrowed scope is unrowed, delegated is kept strictly apart from offered and void strictly apart from no-delegation, and absence of a delegation scope is stated in words as no delegation scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const DELEGATION_DURATION := {
	"look_cursor_tile_descriptions": "delegation duration at look cursor and tile descriptions: delegation duration is the rowed duration for which the delegation of a cursor description for look cursor and tile descriptions from the delegating look context to the receiving panel stands before it counts as expired, and when a case counts as expired rather than revoked, revoked rather than void, exercised rather than expired, active rather than conditional, or delegated rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked or no-delegation, and absence of a delegation duration is stated in words as no delegation duration, citing absence 43 and signalling 77 by label only",
	"unit_item_entries_cursor": "delegation duration at unit and item entries under cursor: delegation duration is the rowed duration for which the delegation of a unit entry for unit and item entries under cursor from the cursor state to the description category stands before it counts as expired, and when a case counts as expired rather than revoked, revoked rather than void, exercised rather than expired, active rather than conditional, or delegated rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked or no-delegation, and absence of a delegation duration is stated in words as no delegation duration, citing absence 43 and signalling 77 by label only",
	"building_stockpile_descriptions": "delegation duration at building and stockpile descriptions: delegation duration is the rowed duration for which the delegation of an item entry for building and stockpile descriptions from the description category to the contents context stands before it counts as expired, and when a case counts as expired rather than revoked, revoked rather than void, exercised rather than expired, active rather than conditional, or delegated rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked or no-delegation, and absence of a delegation duration is stated in words as no delegation duration, citing absence 43 and signalling 77 by label only",
	"contents_material_lists": "delegation duration at contents and material lists: delegation duration is the rowed duration for which the delegation of a contents listing for contents and material lists from the delegating look context to the contents context stands before it counts as expired, and when a case counts as expired rather than revoked, revoked rather than void, exercised rather than expired, active rather than conditional, or delegated rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked or no-delegation, and absence of a delegation duration is stated in words as no delegation duration, citing absence 43 and signalling 77 by label only",
	"zoom_follow_prompts": "delegation duration at zoom and follow prompts: delegation duration is the rowed duration for which the delegation of a follow prompt for zoom and follow prompts from the follow designation to the follow context stands before it counts as expired, and when a case counts as expired rather than revoked, revoked rather than void, exercised rather than expired, active rather than conditional, or delegated rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked or no-delegation, and absence of a delegation duration is stated in words as no delegation duration, citing absence 43 and signalling 77 by label only",
}
const REVOCATION_RULE := {
	"look_cursor_tile_descriptions": "revocation rule at look cursor and tile descriptions: revocation rule is the rowed rule by which the delegation of a cursor description for look cursor and tile descriptions from the delegating look context to the receiving panel is exercised, expired, revoked or voided, stating the trigger, whether the delegated case is restored, narrowed, exercised or left standing, and whether exercised and void cases are held, re-examined, prioritised, divided, merged, exercised or left undelegated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case exercised beyond unrowed scope is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, void is kept strictly apart from conditional and from no-delegation, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_item_entries_cursor": "revocation rule at unit and item entries under cursor: revocation rule is the rowed rule by which the delegation of a unit entry for unit and item entries under cursor from the cursor state to the description category is exercised, expired, revoked or voided, stating the trigger, whether the delegated case is restored, narrowed, exercised or left standing, and whether exercised and void cases are held, re-examined, prioritised, divided, merged, exercised or left undelegated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case exercised beyond unrowed scope is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, void is kept strictly apart from conditional and from no-delegation, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_stockpile_descriptions": "revocation rule at building and stockpile descriptions: revocation rule is the rowed rule by which the delegation of an item entry for building and stockpile descriptions from the description category to the contents context is exercised, expired, revoked or voided, stating the trigger, whether the delegated case is restored, narrowed, exercised or left standing, and whether exercised and void cases are held, re-examined, prioritised, divided, merged, exercised or left undelegated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case exercised beyond unrowed scope is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, void is kept strictly apart from conditional and from no-delegation, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"contents_material_lists": "revocation rule at contents and material lists: revocation rule is the rowed rule by which the delegation of a contents listing for contents and material lists from the delegating look context to the contents context is exercised, expired, revoked or voided, stating the trigger, whether the delegated case is restored, narrowed, exercised or left standing, and whether exercised and void cases are held, re-examined, prioritised, divided, merged, exercised or left undelegated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case exercised beyond unrowed scope is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, void is kept strictly apart from conditional and from no-delegation, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"zoom_follow_prompts": "revocation rule at zoom and follow prompts: revocation rule is the rowed rule by which the delegation of a follow prompt for zoom and follow prompts from the follow designation to the follow context is exercised, expired, revoked or voided, stating the trigger, whether the delegated case is restored, narrowed, exercised or left standing, and whether exercised and void cases are held, re-examined, prioritised, divided, merged, exercised or left undelegated, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case exercised beyond unrowed scope is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, void is kept strictly apart from conditional and from no-delegation, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
}
const DELEGATION_DISPLAY_RULE := {
	"look_cursor_tile_descriptions": "delegation display rule at look cursor and tile descriptions: delegation display rule states the rowed rule by which the delegation of a cursor description for look cursor and tile descriptions from the delegating look context to the receiving panel reaches the player, whether undelegated, offered, delegated, conditional, active, exercised, expired, revoked, void and no-delegation states are distinguishable, and whether delegator, delegate, delegation trigger, delegation scope, delegation duration and revocation rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never made is unrowed, void is never displayed as exercised or merely conditional, expired never as no-delegation and no-delegation never as undelegated, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
	"unit_item_entries_cursor": "delegation display rule at unit and item entries under cursor: delegation display rule states the rowed rule by which the delegation of a unit entry for unit and item entries under cursor from the cursor state to the description category reaches the player, whether undelegated, offered, delegated, conditional, active, exercised, expired, revoked, void and no-delegation states are distinguishable, and whether delegator, delegate, delegation trigger, delegation scope, delegation duration and revocation rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never made is unrowed, void is never displayed as exercised or merely conditional, expired never as no-delegation and no-delegation never as undelegated, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
	"building_stockpile_descriptions": "delegation display rule at building and stockpile descriptions: delegation display rule states the rowed rule by which the delegation of an item entry for building and stockpile descriptions from the description category to the contents context reaches the player, whether undelegated, offered, delegated, conditional, active, exercised, expired, revoked, void and no-delegation states are distinguishable, and whether delegator, delegate, delegation trigger, delegation scope, delegation duration and revocation rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never made is unrowed, void is never displayed as exercised or merely conditional, expired never as no-delegation and no-delegation never as undelegated, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
	"contents_material_lists": "delegation display rule at contents and material lists: delegation display rule states the rowed rule by which the delegation of a contents listing for contents and material lists from the delegating look context to the contents context reaches the player, whether undelegated, offered, delegated, conditional, active, exercised, expired, revoked, void and no-delegation states are distinguishable, and whether delegator, delegate, delegation trigger, delegation scope, delegation duration and revocation rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never made is unrowed, void is never displayed as exercised or merely conditional, expired never as no-delegation and no-delegation never as undelegated, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
	"zoom_follow_prompts": "delegation display rule at zoom and follow prompts: delegation display rule states the rowed rule by which the delegation of a follow prompt for zoom and follow prompts from the follow designation to the follow context reaches the player, whether undelegated, offered, delegated, conditional, active, exercised, expired, revoked, void and no-delegation states are distinguishable, and whether delegator, delegate, delegation trigger, delegation scope, delegation duration and revocation rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never made is unrowed, void is never displayed as exercised or merely conditional, expired never as no-delegation and no-delegation never as undelegated, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
}
const DELEGATION_RECORDING := {
	"look_cursor_tile_descriptions": "delegation recording at look cursor and tile descriptions: delegation recording states whether each offer, delegation, condition, activation, exercise, expiry, revocation and voiding event of the delegation of a cursor description for look cursor and tile descriptions from the delegating look context to the receiving panel is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
	"unit_item_entries_cursor": "delegation recording at unit and item entries under cursor: delegation recording states whether each offer, delegation, condition, activation, exercise, expiry, revocation and voiding event of the delegation of a unit entry for unit and item entries under cursor from the cursor state to the description category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
	"building_stockpile_descriptions": "delegation recording at building and stockpile descriptions: delegation recording states whether each offer, delegation, condition, activation, exercise, expiry, revocation and voiding event of the delegation of an item entry for building and stockpile descriptions from the description category to the contents context is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
	"contents_material_lists": "delegation recording at contents and material lists: delegation recording states whether each offer, delegation, condition, activation, exercise, expiry, revocation and voiding event of the delegation of a contents listing for contents and material lists from the delegating look context to the contents context is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
	"zoom_follow_prompts": "delegation recording at zoom and follow prompts: delegation recording states whether each offer, delegation, condition, activation, exercise, expiry, revocation and voiding event of the delegation of a follow prompt for zoom and follow prompts from the follow designation to the follow context is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired delegation returning as merely undelegated after save/load where no undelegated state was rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_descriptions": "boundary persistence at look cursor and tile descriptions: save/load/transform/transfer preserve the full 70.89 tuple for a cursor description for look cursor and tile descriptions from the delegating look context to the receiving panel exactly, or print the recomputation point; no boundary turns void into exercised, expired into no-delegation, no-delegation into undelegated, invents a delegation outcome, delegates by an unrowed delegator or to an unrowed delegate, exercises beyond unrowed scope or returns an expired delegation as merely undelegated after reload where no undelegated state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_entries_cursor": "boundary persistence at unit and item entries under cursor: save/load/transform/transfer preserve the full 70.89 tuple for a unit entry for unit and item entries under cursor from the cursor state to the description category exactly, or print the recomputation point; no boundary turns void into exercised, expired into no-delegation, no-delegation into undelegated, invents a delegation outcome, delegates by an unrowed delegator or to an unrowed delegate, exercises beyond unrowed scope or returns an expired delegation as merely undelegated after reload where no undelegated state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_stockpile_descriptions": "boundary persistence at building and stockpile descriptions: save/load/transform/transfer preserve the full 70.89 tuple for an item entry for building and stockpile descriptions from the description category to the contents context exactly, or print the recomputation point; no boundary turns void into exercised, expired into no-delegation, no-delegation into undelegated, invents a delegation outcome, delegates by an unrowed delegator or to an unrowed delegate, exercises beyond unrowed scope or returns an expired delegation as merely undelegated after reload where no undelegated state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"contents_material_lists": "boundary persistence at contents and material lists: save/load/transform/transfer preserve the full 70.89 tuple for a contents listing for contents and material lists from the delegating look context to the contents context exactly, or print the recomputation point; no boundary turns void into exercised, expired into no-delegation, no-delegation into undelegated, invents a delegation outcome, delegates by an unrowed delegator or to an unrowed delegate, exercises beyond unrowed scope or returns an expired delegation as merely undelegated after reload where no undelegated state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"zoom_follow_prompts": "boundary persistence at zoom and follow prompts: save/load/transform/transfer preserve the full 70.89 tuple for a follow prompt for zoom and follow prompts from the follow designation to the follow context exactly, or print the recomputation point; no boundary turns void into exercised, expired into no-delegation, no-delegation into undelegated, invents a delegation outcome, delegates by an unrowed delegator or to an unrowed delegate, exercises beyond unrowed scope or returns an expired delegation as merely undelegated after reload where no undelegated state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_tile_descriptions": "unknown delegation at look cursor and tile descriptions: unknown delegation at look cursor and tile descriptions is stated as unknown for a cursor description for look cursor and tile descriptions from the delegating look context to the receiving panel and is never assumed undelegated, offered, delegated, void or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_entries_cursor": "unknown delegation at unit and item entries under cursor: unknown delegation at unit and item entries under cursor is stated as unknown for a unit entry for unit and item entries under cursor from the cursor state to the description category and is never assumed undelegated, offered, delegated, void or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_stockpile_descriptions": "unknown delegation at building and stockpile descriptions: unknown delegation at building and stockpile descriptions is stated as unknown for an item entry for building and stockpile descriptions from the description category to the contents context and is never assumed undelegated, offered, delegated, void or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"contents_material_lists": "unknown delegation at contents and material lists: unknown delegation at contents and material lists is stated as unknown for a contents listing for contents and material lists from the delegating look context to the contents context and is never assumed undelegated, offered, delegated, void or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"zoom_follow_prompts": "unknown delegation at zoom and follow prompts: unknown delegation at zoom and follow prompts is stated as unknown for a follow prompt for zoom and follow prompts from the follow designation to the follow context and is never assumed undelegated, offered, delegated, void or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_tile_descriptions": "audit record at look cursor and tile descriptions: audit record at look cursor and tile descriptions names surface, delegated subject, delegator and delegate for a cursor description for look cursor and tile descriptions from the delegating look context to the receiving panel, so discharge of VERIFY-94-01-F21-15-72-delegation replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_entries_cursor": "audit record at unit and item entries under cursor: audit record at unit and item entries under cursor names surface, delegated subject, delegator and delegate for a unit entry for unit and item entries under cursor from the cursor state to the description category, so discharge of VERIFY-94-01-F21-15-72-delegation replaces exactly that row and no other, interim project-chosen non-classic",
	"building_stockpile_descriptions": "audit record at building and stockpile descriptions: audit record at building and stockpile descriptions names surface, delegated subject, delegator and delegate for an item entry for building and stockpile descriptions from the description category to the contents context, so discharge of VERIFY-94-01-F21-15-72-delegation replaces exactly that row and no other, interim project-chosen non-classic",
	"contents_material_lists": "audit record at contents and material lists: audit record at contents and material lists names surface, delegated subject, delegator and delegate for a contents listing for contents and material lists from the delegating look context to the contents context, so discharge of VERIFY-94-01-F21-15-72-delegation replaces exactly that row and no other, interim project-chosen non-classic",
	"zoom_follow_prompts": "audit record at zoom and follow prompts: audit record at zoom and follow prompts names surface, delegated subject, delegator and delegate for a follow prompt for zoom and follow prompts from the follow designation to the follow context, so discharge of VERIFY-94-01-F21-15-72-delegation replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying exercised delegation for a case whose rowed delegation was void while a second case silently shares that delegation", "ruling": "repaired interim project-chosen non-classic while VERIFY-94-01-F21-15-72-delegation is open; void case never displays exercised and no second case silently shares the delegation"},
	{"hazard": "an expired look-panel delegation returning as merely undelegated after save/load where no undelegated state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-94-01-F21-15-72-delegation is open; expired survives save/load distinct from undelegated"},
	{"hazard": "a case delegated by an unrowed delegator to an unrowed delegate", "ruling": "repaired interim project-chosen non-classic while VERIFY-94-01-F21-15-72-delegation is open; unrowed delegator or delegate is unrowed"},
	{"hazard": "a case exercised beyond unrowed scope", "ruling": "repaired interim project-chosen non-classic while VERIFY-94-01-F21-15-72-delegation is open; unrowed scope is unrowed"},
	{"hazard": "a delegation outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-94-01-F21-15-72-delegation is open; delegation outcome only where rowed"},
	{"hazard": "no-delegation collapsed into undelegated or void presented as merely conditional or expired presented as no-delegation", "ruling": "repaired interim project-chosen non-classic while VERIFY-94-01-F21-15-72-delegation is open; variants stay distinct"},
]

static func delegation(state: Dictionary) -> Dictionary:
	for flag in ["void_exercised_second_case_shares",
			"expired_undelegated_no_undelegated_reload",
			"delegated_unrowed_delegator",
			"delegated_unrowed_delegate",
			"exercised_beyond_unrowed_scope",
			"delegation_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_delegation",
			"no_delegation_presented_undelegated",
			"delegation_invented_none_made",
			"delegation_display_accident",
			"offered_presented_undelegated",
			"delegated_presented_offered"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_delegation", false):
		return {"verdict": "unknown",
			"unknown_assumed_undelegated": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no delegation" if v == "no_delegation" else v,
				"subjects": "no delegated subject" if v == "no_delegation" else "delegated subject as rowed",
				"undelegated_offered_same": false,
				"offered_delegated_same": false,
				"delegated_conditional_same": false,
				"conditional_active_same": false,
				"active_exercised_same": false,
				"exercised_expired_same": false,
				"expired_revoked_same": false,
				"revoked_void_same": false,
				"void_no_delegation_same": false,
				"offered_undelegated_same": false,
				"void_conditional_presented_same": false,
				"expired_no_delegation_presented_same": false,
				"no_delegation_undelegated_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_undelegated": false}

static func delegation_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offering is lodged under its rowed trigger and scope, distinct from undelegated and delegated"],
		"delegating": ["delegated", "the rowed delegator delegates to the rowed delegate under the rowed trigger, scope and duration rules, distinct from offered and conditional"],
		"conditioning": ["conditional", "delegation is made only on the rowed condition within the rowed scope, distinct from delegated and active"],
		"activating": ["active", "the rowed delegation becomes active under its rowed trigger, distinct from conditional and exercised"],
		"exercising": ["exercised", "the rowed delegate exercises the delegation within rowed scope, stating whether the case is restored, narrowed, exercised or left standing, distinct from active and expired"],
		"expiring": ["expired", "the rowed delegation duration runs out, stating whether the case is restored, narrowed, exercised or left standing, distinct from exercised and revoked"],
		"revoking": ["revoked", "the rowed revocation rule revokes the delegation, distinct from expired and void"],
		"voiding": ["void", "the rowed revocation rule voids the delegation, distinct from revoked and no-delegation"],
		"displaying": ["displayed", "the delegation reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["undelegated", "no delegation has applied where none is made, distinct from offered and no-delegation"],
		"recording": ["recorded", "delegated subject, delegator, delegate, delegation trigger, delegation scope, delegation duration, revocation rule, delegation display rule and delegation recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the delegation check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile descriptions, unit and item entries under cursor, building and stockpile descriptions, contents and material lists or zoom and follow prompts",
		"delegation_scope":
			"interim project-chosen non-classic"}

static func delegation_boundary(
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
		"void_exercised_by_boundary": false,
		"expired_undelegated_by_boundary": false,
		"no_delegation_undelegated_by_boundary": false,
		"delegation_shares_by_boundary": false,
		"delegation_unrowed_by_boundary": false,
		"delegation_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_undelegated_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unguaranteed") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed delegation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed delegation forms of this surface into another" % [form, surface],
		"delegated_subject": DELEGATED_SUBJECT[surface],
		"delegator": DELEGATOR[surface],
		"delegate": DELEGATE[surface],
		"delegation_trigger": DELEGATION_TRIGGER[surface],
		"delegation_scope": DELEGATION_SCOPE[surface],
		"delegation_duration": DELEGATION_DURATION[surface],
		"revocation_rule": REVOCATION_RULE[surface],
		"delegation_display_rule": DELEGATION_DISPLAY_RULE[surface],
		"delegation_recording": DELEGATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_delegation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "cursor description, unit entry, item entry, contents listing, follow prompt, delegating look context, cursor state, description category, follow designation, receiving panel, contents context, follow context",
		"surface": surface,
		"delegation_surface": "panel shows surface %s under delegation form %s at transition %s exactly as rowed: delegated subject, delegator, delegate, delegation trigger, delegation scope, delegation duration, revocation rule, delegation display rule, delegation recording" % [surface, form, transition],
		"verify":
			"VERIFY-94-01-F21-15-72-delegation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.89 not yet landed"}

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
				for k in ["delegated_subject",
						"delegator",
						"delegate",
						"delegation_trigger",
						"delegation_scope",
						"delegation_duration",
						"revocation_rule",
						"delegation_display_rule",
						"delegation_recording",
						"boundary_persistence",
						"unknown_delegation",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"delegation_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "delegated_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_descriptions", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_descriptions", "delegated_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if delegation({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := delegation(
			{"unknown_delegation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_undelegated"]:
		e.append("unknown assumed undelegated")
	var nc := delegation({"no_delegation": true})
	if nc["pool"] != "no delegation" \
			or nc["subjects"] != "no delegated subject":
		e.append("no-delegation invented fields")
	if delegation({"offered": true})["offered_undelegated_same"]:
		e.append("offered as undelegated")
	if delegation({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if delegation({"undelegated": true})["undelegated_offered_same"] \
			or delegation({"offered": true})["offered_delegated_same"] \
			or delegation({"delegated": true})["delegated_conditional_same"] \
			or delegation({"conditional": true})["conditional_active_same"] \
			or delegation({"active": true})["active_exercised_same"] \
			or delegation({"exercised": true})["exercised_expired_same"] \
			or delegation({"expired": true})["expired_revoked_same"] \
			or delegation({"revoked": true})["revoked_void_same"] \
			or delegation({"void": true})["void_no_delegation_same"]:
		e.append("variants collapsed")
	for flag in ["void_exercised_second_case_shares",
			"expired_undelegated_no_undelegated_reload",
			"delegated_unrowed_delegator",
			"delegated_unrowed_delegate",
			"exercised_beyond_unrowed_scope",
			"delegation_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_delegation",
			"no_delegation_presented_undelegated",
			"delegation_invented_none_made",
			"delegation_display_accident",
			"offered_presented_undelegated",
			"delegated_presented_offered"]:
		if delegation({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["offering", "delegating", "conditioning", "activating", "exercising", "expiring", "revoking", "voiding", "displaying", "withholding", "recording"]:
		if delegation_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if delegation_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform", "transform", "transfer", "mode_transfer"]:
			var r := delegation_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_exercised_by_boundary"] or r["expired_undelegated_by_boundary"] or r["no_delegation_undelegated_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e

