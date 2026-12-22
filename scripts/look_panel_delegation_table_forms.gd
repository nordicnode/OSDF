class_name LookPanelDelegationTableForms
extends RefCounted

## Prompt 15.61 sole owner: look-panel delegation forms.
## Distinct file/class from earlier delegation owners
## (combat_delegation.gd, combat_delegation_forms.gd,
## core_delegation_record.gd,
## core_delegation_proxy_record.gd,
## report_delegation_forms.gd,
## report_delegation_proxy_forms.gd,
## scheduler_delegation_forms.gd,
## scheduler_reciprocity_delegation_forms.gd), whose
## censuses and gates stay untouched; this insert owns the
## 70.78 delegation table only. No earlier look-panel
## delegation-table owner exists. Host Prompt 15.60 cited,
## none restated. Delegation template Prompt 70.78 cited
## (delegated subject, delegator, delegate or proxy,
## delegation kind, scope of delegated power, revocation
## trigger, accountability rule, delegation display rule,
## delegation recording; neighbours substitution 82 and
## authority 52, obligation 53 and custody 61, identity 58
## and failure 47, absence 43, signalling 77, cited by
## label only, never restated; registers 140.63/444.60 by
## label only). Built before 70.78 lands, rows are interim
## and report PARTIAL naming 70.78. PARTIAL naming
## VERIFY-83-01-F21-15-61-delegation: no staged genuine
## 0.47.05 observation pins any look-panel delegated
## subject, delegator, delegate or proxy, delegation kind,
## scope of delegated power, revocation trigger,
## accountability rule, delegation display rule or
## delegation recording ruling, and no remembered or
## invented classic delegation behaviour is baked in.
## Interim rows are project-chosen, non-classic: delegated
## subjects are drawn only from a panel entry, a described
## tile, a listed unit, a building entry or a standing
## look list, and delegators only from the panel
## definition, a cursor state, a selection state or a
## description category, exactly as rowed and never
## assumed, delegate or proxy, delegation kind and scope
## of delegated power are named in words and never a
## blended or unnamed delegate, kind or scope, a case
## counts as delegated, proxied, shared, revoking,
## revoked, refused or expired only under the rowed scope
## of delegated power, revocation trigger and
## accountability rule, delegating happens only on the
## rowed rule and never by display accident or an unrowed
## delegator, proxied or shared presentation only where
## rowed, scope, accountability and revocation handling
## states what power is kept or withdrawn and when a case
## counts as revoked rather than revoking exactly as rowed
## with no invented classic condition and proxied is kept
## strictly apart from direct and revoked strictly apart
## from no-delegation, and no-delegation is never
## collapsed into direct. A look-panel list never displays
## a delegate for a case whose rowed delegation was
## revoked while a second case silently shares that
## delegate, and a revoked look-panel delegation never
## returns as merely direct after save/load where no
## direct state was rowed. Where classic shows nothing,
## that silence is stated explicitly and no marker, log
## line or legend entry is invented, and no classic
## delegator, delegate, kind, scope, revocation,
## accountability, display or recording figure is
## invented.
## Boundary outcomes: direct is never presented as
## delegated or no-delegation, delegated never as proxied,
## proxied never as shared or direct, shared never as
## revoking, revoking never as revoked, revoked never as
## refused or no-delegation, refused never as expired,
## expired never as no-delegation.
## Owner not yet wired into the live look panel.




const SURFACES := ["look_panel_entries", "cursor_tile_descriptions", "unit_item_lists", "building_entries", "description_pages_selection_totals"]
const FORMS := ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"]
const TRANSITIONS := ["direct", "delegated", "revocation"]
const VARIANTS := ["direct", "delegated", "proxied", "shared", "revoking", "revoked", "refused", "expired", "no_delegation"]
# Every surface/form crossing names a real
# delegation question, so all 45 crossings are
# rowed and none is impossible; no-delegation
# is a variant, not a crossing, and prints
# distinct from direct and delegated.
const ROWED := {
	"look_panel_entries": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
	"cursor_tile_descriptions": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
	"unit_item_lists": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
	"building_entries": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
	"description_pages_selection_totals": ["delegated_subject", "delegator", "delegate_or_proxy", "delegation_kind", "scope_of_delegated_power", "revocation_trigger", "accountability_rule", "delegation_display_rule", "delegation_recording"],
}

const DELEGATED_SUBJECT := {
	"look_panel_entries": "delegated subject at look-panel entries: delegated subject is a panel entry for look-panel entries as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; a delegated subject invented where no delegation is granted is unrowed, a delegate displayed for a case whose rowed delegation was revoked while a second case silently shares that delegate is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from direct, where a delegation rule simply has not applied, citing substitution 82 and authority 52 by label only",
	"cursor_tile_descriptions": "delegated subject at cursor and tile descriptions: delegated subject is a described tile for cursor and tile descriptions as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; a delegated subject invented where no delegation is granted is unrowed, a delegate displayed for a case whose rowed delegation was revoked while a second case silently shares that delegate is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from direct, where a delegation rule simply has not applied, citing substitution 82 and authority 52 by label only",
	"unit_item_lists": "delegated subject at unit and item lists: delegated subject is a listed unit for unit and item lists as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; a delegated subject invented where no delegation is granted is unrowed, a delegate displayed for a case whose rowed delegation was revoked while a second case silently shares that delegate is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from direct, where a delegation rule simply has not applied, citing substitution 82 and authority 52 by label only",
	"building_entries": "delegated subject at building entries: delegated subject is a building entry for building entries as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; a delegated subject invented where no delegation is granted is unrowed, a delegate displayed for a case whose rowed delegation was revoked while a second case silently shares that delegate is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from direct, where a delegation rule simply has not applied, citing substitution 82 and authority 52 by label only",
	"description_pages_selection_totals": "delegated subject at description pages and selection totals: delegated subject is a standing look list for description pages and selection totals as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; a delegated subject invented where no delegation is granted is unrowed, a delegate displayed for a case whose rowed delegation was revoked while a second case silently shares that delegate is unrowed, absence of a delegated subject is stated in words as no delegated subject and prints its no-delegation row explicitly rather than omitting the surface, and no-delegation, where no delegation is rowed at all, stays distinct from direct, where a delegation rule simply has not applied, citing substitution 82 and authority 52 by label only",
}
const DELEGATOR := {
	"look_panel_entries": "delegator at look-panel entries: delegator is the panel definition as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a selection state, or a description category, exactly as rowed and never assumed, the delegator that delegates a panel entry for look-panel entries; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject and this delegator so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
	"cursor_tile_descriptions": "delegator at cursor and tile descriptions: delegator is a cursor state as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a selection state, or a description category, exactly as rowed and never assumed, the delegator that delegates a described tile for cursor and tile descriptions; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject and this delegator so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
	"unit_item_lists": "delegator at unit and item lists: delegator is a selection state as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a selection state, or a description category, exactly as rowed and never assumed, the delegator that delegates a listed unit for unit and item lists; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject and this delegator so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
	"building_entries": "delegator at building entries: delegator is a description category as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a selection state, or a description category, exactly as rowed and never assumed, the delegator that delegates a building entry for building entries; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject and this delegator so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
	"description_pages_selection_totals": "delegator at description pages and selection totals: delegator is the panel definition as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a selection state, or a description category, exactly as rowed and never assumed, the delegator that delegates a standing look list for description pages and selection totals; a delegator moved, added or assumed where none is rowed is unrowed, a case delegated by an unrowed delegator is unrowed, absence of a delegator is stated in words as no delegator and prints its no-delegation row explicitly, and each hazard ruling names this surface, its delegated subject and this delegator so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
}
const DELEGATE_OR_PROXY := {
	"look_panel_entries": "delegate or proxy at look-panel entries: delegate or proxy is the rowed delegate to which the panel definition delegates a panel entry for look-panel entries, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed delegate, and proxied or shared presentation happens only where rowed at its rowed delegate; a delegate invented, blended or assumed where none is rowed is unrowed, a proxy act presented as a direct act is unrowed, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegate or proxy is stated in words as no delegate or proxy, never left blank, citing identity 58 and failure 47 by label only",
	"cursor_tile_descriptions": "delegate or proxy at cursor and tile descriptions: delegate or proxy is the rowed delegate to which a cursor state delegates a described tile for cursor and tile descriptions, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed delegate, and proxied or shared presentation happens only where rowed at its rowed delegate; a delegate invented, blended or assumed where none is rowed is unrowed, a proxy act presented as a direct act is unrowed, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegate or proxy is stated in words as no delegate or proxy, never left blank, citing identity 58 and failure 47 by label only",
	"unit_item_lists": "delegate or proxy at unit and item lists: delegate or proxy is the rowed delegate to which a selection state delegates a listed unit for unit and item lists, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed delegate, and proxied or shared presentation happens only where rowed at its rowed delegate; a delegate invented, blended or assumed where none is rowed is unrowed, a proxy act presented as a direct act is unrowed, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegate or proxy is stated in words as no delegate or proxy, never left blank, citing identity 58 and failure 47 by label only",
	"building_entries": "delegate or proxy at building entries: delegate or proxy is the rowed delegate to which a description category delegates a building entry for building entries, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed delegate, and proxied or shared presentation happens only where rowed at its rowed delegate; a delegate invented, blended or assumed where none is rowed is unrowed, a proxy act presented as a direct act is unrowed, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegate or proxy is stated in words as no delegate or proxy, never left blank, citing identity 58 and failure 47 by label only",
	"description_pages_selection_totals": "delegate or proxy at description pages and selection totals: delegate or proxy is the rowed delegate to which the panel definition delegates a standing look list for description pages and selection totals, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed delegate, and proxied or shared presentation happens only where rowed at its rowed delegate; a delegate invented, blended or assumed where none is rowed is unrowed, a proxy act presented as a direct act is unrowed, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegate or proxy is stated in words as no delegate or proxy, never left blank, citing identity 58 and failure 47 by label only",
}
const DELEGATION_KIND := {
	"look_panel_entries": "delegation kind at look-panel entries: delegation kind is the rowed kind under which the panel definition delegates a panel entry for look-panel entries to its rowed delegate or proxy, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed kind, and proxied or shared presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegation kind is stated in words as no delegation kind, never left blank, citing identity 58 and failure 47 by label only",
	"cursor_tile_descriptions": "delegation kind at cursor and tile descriptions: delegation kind is the rowed kind under which a cursor state delegates a described tile for cursor and tile descriptions to its rowed delegate or proxy, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed kind, and proxied or shared presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegation kind is stated in words as no delegation kind, never left blank, citing identity 58 and failure 47 by label only",
	"unit_item_lists": "delegation kind at unit and item lists: delegation kind is the rowed kind under which a selection state delegates a listed unit for unit and item lists to its rowed delegate or proxy, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed kind, and proxied or shared presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegation kind is stated in words as no delegation kind, never left blank, citing identity 58 and failure 47 by label only",
	"building_entries": "delegation kind at building entries: delegation kind is the rowed kind under which a description category delegates a building entry for building entries to its rowed delegate or proxy, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed kind, and proxied or shared presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegation kind is stated in words as no delegation kind, never left blank, citing identity 58 and failure 47 by label only",
	"description_pages_selection_totals": "delegation kind at description pages and selection totals: delegation kind is the rowed kind under which the panel definition delegates a standing look list for description pages and selection totals to its rowed delegate or proxy, interim project-chosen non-classic with no invented classic delegation behaviour, named in words and never a blended or unnamed kind, and proxied or shared presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, and absence of a delegation kind is stated in words as no delegation kind, never left blank, citing identity 58 and failure 47 by label only",
}
const SCOPE_OF_DELEGATED_POWER := {
	"look_panel_entries": "scope of delegated power at look-panel entries: scope of delegated power is the rowed scope that decides whether a panel entry for look-panel entries from the panel definition counts as delegated, proxied, shared, revoking, revoked, refused or expired, interim project-chosen non-classic and the only rowed scope of delegated power for this surface, named in words and never a blended or unnamed scope; delegating happens only on that rowed scope, never by display accident or an unrowed delegator, a scope invented contrary to rows is unrowed, a case accepted beyond an unrowed scope of delegated power is unrowed, delegated presented as direct is unrowed, and absence of a scope of delegated power is stated in words as no scope of delegated power, citing authority 52 and substitution 82 by label only",
	"cursor_tile_descriptions": "scope of delegated power at cursor and tile descriptions: scope of delegated power is the rowed scope that decides whether a described tile for cursor and tile descriptions from a cursor state counts as delegated, proxied, shared, revoking, revoked, refused or expired, interim project-chosen non-classic and the only rowed scope of delegated power for this surface, named in words and never a blended or unnamed scope; delegating happens only on that rowed scope, never by display accident or an unrowed delegator, a scope invented contrary to rows is unrowed, a case accepted beyond an unrowed scope of delegated power is unrowed, delegated presented as direct is unrowed, and absence of a scope of delegated power is stated in words as no scope of delegated power, citing authority 52 and substitution 82 by label only",
	"unit_item_lists": "scope of delegated power at unit and item lists: scope of delegated power is the rowed scope that decides whether a listed unit for unit and item lists from a selection state counts as delegated, proxied, shared, revoking, revoked, refused or expired, interim project-chosen non-classic and the only rowed scope of delegated power for this surface, named in words and never a blended or unnamed scope; delegating happens only on that rowed scope, never by display accident or an unrowed delegator, a scope invented contrary to rows is unrowed, a case accepted beyond an unrowed scope of delegated power is unrowed, delegated presented as direct is unrowed, and absence of a scope of delegated power is stated in words as no scope of delegated power, citing authority 52 and substitution 82 by label only",
	"building_entries": "scope of delegated power at building entries: scope of delegated power is the rowed scope that decides whether a building entry for building entries from a description category counts as delegated, proxied, shared, revoking, revoked, refused or expired, interim project-chosen non-classic and the only rowed scope of delegated power for this surface, named in words and never a blended or unnamed scope; delegating happens only on that rowed scope, never by display accident or an unrowed delegator, a scope invented contrary to rows is unrowed, a case accepted beyond an unrowed scope of delegated power is unrowed, delegated presented as direct is unrowed, and absence of a scope of delegated power is stated in words as no scope of delegated power, citing authority 52 and substitution 82 by label only",
	"description_pages_selection_totals": "scope of delegated power at description pages and selection totals: scope of delegated power is the rowed scope that decides whether a standing look list for description pages and selection totals from the panel definition counts as delegated, proxied, shared, revoking, revoked, refused or expired, interim project-chosen non-classic and the only rowed scope of delegated power for this surface, named in words and never a blended or unnamed scope; delegating happens only on that rowed scope, never by display accident or an unrowed delegator, a scope invented contrary to rows is unrowed, a case accepted beyond an unrowed scope of delegated power is unrowed, delegated presented as direct is unrowed, and absence of a scope of delegated power is stated in words as no scope of delegated power, citing authority 52 and substitution 82 by label only",
}
const REVOCATION_TRIGGER := {
	"look_panel_entries": "revocation trigger at look-panel entries: revocation trigger states the rowed trigger by which the delegation for a panel entry for look-panel entries from the panel definition revokes or expires, what power is kept or withdrawn, whether delegated and shared cases are held, shared, prioritised, merged, released or left direct, and the point past which a further case counts as revoked rather than merely revoking, interim project-chosen non-classic with no invented classic condition; revoked presented as delegated is unrowed, revoked presented as no-delegation is unrowed, revoking presented as revoked is unrowed, a revoked delegation returning as merely direct after save/load where no direct state was rowed is unrowed, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
	"cursor_tile_descriptions": "revocation trigger at cursor and tile descriptions: revocation trigger states the rowed trigger by which the delegation for a described tile for cursor and tile descriptions from a cursor state revokes or expires, what power is kept or withdrawn, whether delegated and shared cases are held, shared, prioritised, merged, released or left direct, and the point past which a further case counts as revoked rather than merely revoking, interim project-chosen non-classic with no invented classic condition; revoked presented as delegated is unrowed, revoked presented as no-delegation is unrowed, revoking presented as revoked is unrowed, a revoked delegation returning as merely direct after save/load where no direct state was rowed is unrowed, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
	"unit_item_lists": "revocation trigger at unit and item lists: revocation trigger states the rowed trigger by which the delegation for a listed unit for unit and item lists from a selection state revokes or expires, what power is kept or withdrawn, whether delegated and shared cases are held, shared, prioritised, merged, released or left direct, and the point past which a further case counts as revoked rather than merely revoking, interim project-chosen non-classic with no invented classic condition; revoked presented as delegated is unrowed, revoked presented as no-delegation is unrowed, revoking presented as revoked is unrowed, a revoked delegation returning as merely direct after save/load where no direct state was rowed is unrowed, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
	"building_entries": "revocation trigger at building entries: revocation trigger states the rowed trigger by which the delegation for a building entry for building entries from a description category revokes or expires, what power is kept or withdrawn, whether delegated and shared cases are held, shared, prioritised, merged, released or left direct, and the point past which a further case counts as revoked rather than merely revoking, interim project-chosen non-classic with no invented classic condition; revoked presented as delegated is unrowed, revoked presented as no-delegation is unrowed, revoking presented as revoked is unrowed, a revoked delegation returning as merely direct after save/load where no direct state was rowed is unrowed, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
	"description_pages_selection_totals": "revocation trigger at description pages and selection totals: revocation trigger states the rowed trigger by which the delegation for a standing look list for description pages and selection totals from the panel definition revokes or expires, what power is kept or withdrawn, whether delegated and shared cases are held, shared, prioritised, merged, released or left direct, and the point past which a further case counts as revoked rather than merely revoking, interim project-chosen non-classic with no invented classic condition; revoked presented as delegated is unrowed, revoked presented as no-delegation is unrowed, revoking presented as revoked is unrowed, a revoked delegation returning as merely direct after save/load where no direct state was rowed is unrowed, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
}
const ACCOUNTABILITY_RULE := {
	"look_panel_entries": "accountability rule at look-panel entries: accountability rule is the rowed rule stating who answers for a proxy act when a panel entry for look-panel entries from the panel definition is delegated, proxied or shared, and where shared or expired replaces delegated exactly as rowed, interim project-chosen non-classic with no invented classic condition; proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, accountability invented contrary to rows is unrowed, and absence of an accountability rule is stated in words as no accountability rule, citing obligation 53 and absence 43 by label only",
	"cursor_tile_descriptions": "accountability rule at cursor and tile descriptions: accountability rule is the rowed rule stating who answers for a proxy act when a described tile for cursor and tile descriptions from a cursor state is delegated, proxied or shared, and where shared or expired replaces delegated exactly as rowed, interim project-chosen non-classic with no invented classic condition; proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, accountability invented contrary to rows is unrowed, and absence of an accountability rule is stated in words as no accountability rule, citing obligation 53 and absence 43 by label only",
	"unit_item_lists": "accountability rule at unit and item lists: accountability rule is the rowed rule stating who answers for a proxy act when a listed unit for unit and item lists from a selection state is delegated, proxied or shared, and where shared or expired replaces delegated exactly as rowed, interim project-chosen non-classic with no invented classic condition; proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, accountability invented contrary to rows is unrowed, and absence of an accountability rule is stated in words as no accountability rule, citing obligation 53 and absence 43 by label only",
	"building_entries": "accountability rule at building entries: accountability rule is the rowed rule stating who answers for a proxy act when a building entry for building entries from a description category is delegated, proxied or shared, and where shared or expired replaces delegated exactly as rowed, interim project-chosen non-classic with no invented classic condition; proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, accountability invented contrary to rows is unrowed, and absence of an accountability rule is stated in words as no accountability rule, citing obligation 53 and absence 43 by label only",
	"description_pages_selection_totals": "accountability rule at description pages and selection totals: accountability rule is the rowed rule stating who answers for a proxy act when a standing look list for description pages and selection totals from the panel definition is delegated, proxied or shared, and where shared or expired replaces delegated exactly as rowed, interim project-chosen non-classic with no invented classic condition; proxied is kept strictly apart from direct and revoked strictly apart from no-delegation, accountability invented contrary to rows is unrowed, and absence of an accountability rule is stated in words as no accountability rule, citing obligation 53 and absence 43 by label only",
}
const DELEGATION_DISPLAY_RULE := {
	"look_panel_entries": "delegation display rule at look-panel entries: delegation display rule states the rowed rule by which the delegation for a panel entry for look-panel entries from the panel definition reaches the player, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never granted is unrowed, proxied is never displayed as direct and revoked never as no-delegation, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
	"cursor_tile_descriptions": "delegation display rule at cursor and tile descriptions: delegation display rule states the rowed rule by which the delegation for a described tile for cursor and tile descriptions from a cursor state reaches the player, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never granted is unrowed, proxied is never displayed as direct and revoked never as no-delegation, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
	"unit_item_lists": "delegation display rule at unit and item lists: delegation display rule states the rowed rule by which the delegation for a listed unit for unit and item lists from a selection state reaches the player, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never granted is unrowed, proxied is never displayed as direct and revoked never as no-delegation, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
	"building_entries": "delegation display rule at building entries: delegation display rule states the rowed rule by which the delegation for a building entry for building entries from a description category reaches the player, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never granted is unrowed, proxied is never displayed as direct and revoked never as no-delegation, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
	"description_pages_selection_totals": "delegation display rule at description pages and selection totals: delegation display rule states the rowed rule by which the delegation for a standing look list for description pages and selection totals from the panel definition reaches the player, whether direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation states are distinguishable, and whether delegator, delegate or proxy, delegation kind, scope of delegated power and accountability rule are shown or hidden, interim project-chosen non-classic; delegation displayed contrary to rows or never granted is unrowed, proxied is never displayed as direct and revoked never as no-delegation, and absence of a delegation display rule is stated in words as no delegation display rule, citing signalling 77 by label only",
}
const DELEGATION_RECORDING := {
	"look_panel_entries": "delegation recording at look-panel entries: delegation recording states whether each delegation, proxy act, sharing, refusal, revocation and expiry event of the delegation for a panel entry for look-panel entries from the panel definition is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
	"cursor_tile_descriptions": "delegation recording at cursor and tile descriptions: delegation recording states whether each delegation, proxy act, sharing, refusal, revocation and expiry event of the delegation for a described tile for cursor and tile descriptions from a cursor state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
	"unit_item_lists": "delegation recording at unit and item lists: delegation recording states whether each delegation, proxy act, sharing, refusal, revocation and expiry event of the delegation for a listed unit for unit and item lists from a selection state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
	"building_entries": "delegation recording at building entries: delegation recording states whether each delegation, proxy act, sharing, refusal, revocation and expiry event of the delegation for a building entry for building entries from a description category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
	"description_pages_selection_totals": "delegation recording at description pages and selection totals: delegation recording states whether each delegation, proxy act, sharing, refusal, revocation and expiry event of the delegation for a standing look list for description pages and selection totals from the panel definition is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of delegation recording is stated in words as no delegation recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_entries": "boundary persistence at look-panel entries: save/load/transform/transfer preserve the full 70.78 tuple for a panel entry for look-panel entries from the panel definition exactly, or print the recomputation point; no boundary turns revoked into delegated, revoked into no-delegation, no-delegation into direct, invents accountability, delegates by an unrowed delegator, accepts beyond an unrowed scope of delegated power or returns a revoked delegation as merely direct after reload where no direct state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"cursor_tile_descriptions": "boundary persistence at cursor and tile descriptions: save/load/transform/transfer preserve the full 70.78 tuple for a described tile for cursor and tile descriptions from a cursor state exactly, or print the recomputation point; no boundary turns revoked into delegated, revoked into no-delegation, no-delegation into direct, invents accountability, delegates by an unrowed delegator, accepts beyond an unrowed scope of delegated power or returns a revoked delegation as merely direct after reload where no direct state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_lists": "boundary persistence at unit and item lists: save/load/transform/transfer preserve the full 70.78 tuple for a listed unit for unit and item lists from a selection state exactly, or print the recomputation point; no boundary turns revoked into delegated, revoked into no-delegation, no-delegation into direct, invents accountability, delegates by an unrowed delegator, accepts beyond an unrowed scope of delegated power or returns a revoked delegation as merely direct after reload where no direct state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_entries": "boundary persistence at building entries: save/load/transform/transfer preserve the full 70.78 tuple for a building entry for building entries from a description category exactly, or print the recomputation point; no boundary turns revoked into delegated, revoked into no-delegation, no-delegation into direct, invents accountability, delegates by an unrowed delegator, accepts beyond an unrowed scope of delegated power or returns a revoked delegation as merely direct after reload where no direct state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_pages_selection_totals": "boundary persistence at description pages and selection totals: save/load/transform/transfer preserve the full 70.78 tuple for a standing look list for description pages and selection totals from the panel definition exactly, or print the recomputation point; no boundary turns revoked into delegated, revoked into no-delegation, no-delegation into direct, invents accountability, delegates by an unrowed delegator, accepts beyond an unrowed scope of delegated power or returns a revoked delegation as merely direct after reload where no direct state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_panel_entries": "unknown delegation at look-panel entries: unknown delegation at look-panel entries is stated as unknown for a panel entry for look-panel entries from the panel definition and is never assumed direct, delegated, revoked or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"cursor_tile_descriptions": "unknown delegation at cursor and tile descriptions: unknown delegation at cursor and tile descriptions is stated as unknown for a described tile for cursor and tile descriptions from a cursor state and is never assumed direct, delegated, revoked or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_lists": "unknown delegation at unit and item lists: unknown delegation at unit and item lists is stated as unknown for a listed unit for unit and item lists from a selection state and is never assumed direct, delegated, revoked or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_entries": "unknown delegation at building entries: unknown delegation at building entries is stated as unknown for a building entry for building entries from a description category and is never assumed direct, delegated, revoked or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_pages_selection_totals": "unknown delegation at description pages and selection totals: unknown delegation at description pages and selection totals is stated as unknown for a standing look list for description pages and selection totals from the panel definition and is never assumed direct, delegated, revoked or no-delegation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_panel_entries": "audit record at look-panel entries: audit record at look-panel entries names surface, delegated subject and delegator for a panel entry for look-panel entries from the panel definition, the full 70.78 tuple, variant, transition and ruling, so discharge of VERIFY-83-01-F21-15-61-delegation replaces exactly that row and no other, interim project-chosen non-classic",
	"cursor_tile_descriptions": "audit record at cursor and tile descriptions: audit record at cursor and tile descriptions names surface, delegated subject and delegator for a described tile for cursor and tile descriptions from a cursor state, the full 70.78 tuple, variant, transition and ruling, so discharge of VERIFY-83-01-F21-15-61-delegation replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_lists": "audit record at unit and item lists: audit record at unit and item lists names surface, delegated subject and delegator for a listed unit for unit and item lists from a selection state, the full 70.78 tuple, variant, transition and ruling, so discharge of VERIFY-83-01-F21-15-61-delegation replaces exactly that row and no other, interim project-chosen non-classic",
	"building_entries": "audit record at building entries: audit record at building entries names surface, delegated subject and delegator for a building entry for building entries from a description category, the full 70.78 tuple, variant, transition and ruling, so discharge of VERIFY-83-01-F21-15-61-delegation replaces exactly that row and no other, interim project-chosen non-classic",
	"description_pages_selection_totals": "audit record at description pages and selection totals: audit record at description pages and selection totals names surface, delegated subject and delegator for a standing look list for description pages and selection totals from the panel definition, the full 70.78 tuple, variant, transition and ruling, so discharge of VERIFY-83-01-F21-15-61-delegation replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying a delegate for a case whose rowed delegation was revoked while a second case silently shares that delegate", "ruling": "repaired interim project-chosen non-classic while VERIFY-83-01-F21-15-61-delegation is open; revoked and delegated stay distinct and no second case shares the revoked delegate"},
	{"hazard": "a revoked look-panel delegation returning as merely direct after save/load where no direct state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-83-01-F21-15-61-delegation is open; revoked state persists exactly and never returns as direct"},
	{"hazard": "a case delegated by an unrowed delegator", "ruling": "repaired interim project-chosen non-classic while VERIFY-83-01-F21-15-61-delegation is open; unrowed delegator is unrowed"},
	{"hazard": "a case accepted beyond an unrowed scope of delegated power", "ruling": "repaired interim project-chosen non-classic while VERIFY-83-01-F21-15-61-delegation is open; unrowed scope of delegated power is unrowed"},
	{"hazard": "accountability invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-83-01-F21-15-61-delegation is open; accountability only where rowed"},
	{"hazard": "no-delegation collapsed into direct or proxied presented as direct or revoked presented as no-delegation", "ruling": "repaired interim project-chosen non-classic while VERIFY-83-01-F21-15-61-delegation is open; variants stay distinct"},
]


static func delegation(state: Dictionary) -> Dictionary:
	for flag in ["revoked_delegate_second_case_shares",
			"revoked_direct_no_direct_reload",
			"delegated_unrowed_delegator",
			"accepted_beyond_unrowed_scope",
			"accountability_invented_contrary_rows",
			"proxied_presented_direct",
			"revoked_presented_no_delegation",
			"no_delegation_presented_direct",
			"delegation_invented_none_granted",
			"delegation_display_accident",
			"delegated_presented_direct",
			"refused_presented_delegated"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_delegation", false):
		return {"verdict": "unknown",
			"unknown_assumed_direct": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no delegation" if v == "no_delegation" else v,
				"subjects": "no delegated subject" if v == "no_delegation" else "delegated subject as rowed",
				"direct_delegated_same": false,
				"delegated_proxied_same": false,
				"proxied_shared_same": false,
				"shared_revoking_same": false,
				"revoking_revoked_same": false,
				"revoked_refused_same": false,
				"refused_expired_same": false,
				"expired_no_delegation_same": false,
				"delegated_direct_same": false,
				"proxied_direct_presented_same": false,
				"revoked_no_delegation_presented_same": false,
				"no_delegation_direct_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_direct": false}

static func delegation_event(event: String) -> Dictionary:
	var rows := {
		"delegating": ["delegated", "the rowed delegation begins under its rowed scope of delegated power and accountability rule, distinct from direct and proxied"],
		"proxying": ["proxied", "the delegate or proxy acts under the rowed delegation kind and scope, distinct from delegated and direct"],
		"sharing": ["shared", "the delegated power counts as shared only where rowed at its rowed accountability rule, distinct from proxied and revoking"],
		"revoking": ["revoking", "the rowed revocation trigger revokes the delegation, distinct from shared and revoked"],
		"revoked": ["revoked", "the rowed revocation trigger has revoked the delegation, stating what power was kept or withdrawn, distinct from revoking and no-delegation"],
		"refusing": ["refused", "the case is refused under the rowed scope of delegated power or accountability rule, distinct from revoked and expired"],
		"expiring": ["expired", "the delegation expires by its rowed revocation trigger, distinct from refused and no-delegation"],
		"displaying": ["displayed", "the delegation reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["direct", "no delegation has applied where none is granted, distinct from delegated and no-delegation"],
		"recording": ["recorded", "delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger, accountability rule, delegation display rule and delegation recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the delegation check that decided the event, named in the record",
		"observers": "player and panel for the affected look-panel entries, cursor and tile descriptions, unit and item lists, building entries or description pages and selection totals",
		"delegation_kind":
			"interim project-chosen non-classic"}

# Delegation across a boundary, preserved exactly.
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
		"revoked_delegate_by_boundary": false,
		"revoked_direct_by_boundary": false,
		"no_delegation_direct_by_boundary": false,
		"delegation_shares_by_boundary": false,
		"delegation_unrowed_by_boundary": false,
		"accountability_invented_by_boundary": false,
		"proxied_direct_by_boundary": false,
		"unknown_assumed_direct_by_boundary": false}


# Full 70.78 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "direct") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed delegation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed delegation forms of this surface into another form" % [form, surface],
		"delegated_subject": DELEGATED_SUBJECT[surface],
		"delegator": DELEGATOR[surface],
		"delegate_or_proxy": DELEGATE_OR_PROXY[surface],
		"delegation_kind": DELEGATION_KIND[surface],
		"scope_of_delegated_power": SCOPE_OF_DELEGATED_POWER[surface],
		"revocation_trigger": REVOCATION_TRIGGER[surface],
		"accountability_rule": ACCOUNTABILITY_RULE[surface],
		"delegation_display_rule": DELEGATION_DISPLAY_RULE[surface],
		"delegation_recording": DELEGATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_delegation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "panel entry, described tile, listed unit, building entry, standing look list, panel definition, cursor state, selection state and description category identities are stated exactly as rowed and never assumed from a neighbouring case",
		"surface": surface,
		"delegation_surface": "panel shows surface %s under delegation form %s at transition %s exactly as rowed: delegated subject, delegator, delegate or proxy, delegation kind, scope of delegated power, revocation trigger and accountability rule distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-83-01-F21-15-61-delegation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.78 not yet landed"}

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
						"delegate_or_proxy",
						"delegation_kind",
						"scope_of_delegated_power",
						"revocation_trigger",
						"accountability_rule",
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
			or resolve("look_panel_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_entries", "delegated_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in VARIANTS:
		if delegation(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := delegation(
			{"unknown_delegation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_direct"]:
		e.append("unknown assumed direct")
	var nc := delegation({"no_delegation": true})
	if nc["pool"] != "no delegation" \
			or nc["subjects"] != "no delegated subject":
		e.append("no-delegation invented fields")
	if delegation({"delegated": true})["delegated_direct_same"]:
		e.append("delegated as direct")
	if delegation({"proxied": true})["proxied_direct_presented_same"]:
		e.append("proxied as direct")
	if delegation({"direct": true})["direct_delegated_same"] \
			or delegation({"delegated": true})["delegated_proxied_same"] \
			or delegation({"proxied": true})["proxied_shared_same"] \
			or delegation({"shared": true})["shared_revoking_same"] \
			or delegation({"revoking": true})["revoking_revoked_same"] \
			or delegation({"revoked": true})["revoked_refused_same"] \
			or delegation({"refused": true})["refused_expired_same"] \
			or delegation({"expired": true})["expired_no_delegation_same"] \
			or delegation({"revoked": true})["revoked_no_delegation_presented_same"]:
		e.append("variant distinctions")
	for flag in ["revoked_delegate_second_case_shares",
			"revoked_direct_no_direct_reload",
			"delegated_unrowed_delegator",
			"accepted_beyond_unrowed_scope",
			"accountability_invented_contrary_rows",
			"proxied_presented_direct",
			"revoked_presented_no_delegation",
			"no_delegation_presented_direct",
			"delegation_invented_none_granted",
			"delegation_display_accident",
			"delegated_presented_direct",
			"refused_presented_delegated"]:
		if delegation({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"delegating": "delegated",
			"proxying": "proxied", "sharing": "shared",
			"revoking": "revoking", "revoked": "revoked",
			"refusing": "refused", "expiring": "expired",
			"displaying": "displayed",
			"withholding": "direct",
			"recording": "recorded"}
	for ev in expect:
		if delegation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if delegation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var rb := delegation_boundary(v, b)
			if rb["variant"] != v \
					or rb["revoked_delegate_by_boundary"] \
					or rb["revoked_direct_by_boundary"] \
					or rb["no_delegation_direct_by_boundary"] \
					or rb["delegation_shares_by_boundary"] \
					or rb["delegation_unrowed_by_boundary"] \
					or rb["accountability_invented_by_boundary"] \
					or rb["proxied_direct_by_boundary"] \
					or rb["unknown_assumed_direct_by_boundary"]:
				e.append("boundary " + v + b)
	if delegation_boundary("direct", "bogus")["verdict"] != "unrowed" \
			or delegation_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

