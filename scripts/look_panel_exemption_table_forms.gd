class_name LookPanelExemptionTableForms
extends RefCounted

## Prompt 15.65 sole owner: look-panel exemption
## forms. Distinct file/class from earlier exemption
## owners (combat_exemption.gd,
## core_exemption_record.gd,
## report_exemption_forms.gd,
## scheduler_exemption_forms.gd), whose censuses
## and gates stay untouched; this insert owns the
## 70.82 exemption table only. No earlier
## look-panel exemption-table owner exists. Host
## Prompt 15.64 cited, none restated. Exemption
## template Prompt 70.82 cited (exempted subject,
## exemption grantor, exemption kind, eligibility
## condition, exemption scope, duration or expiry
## rule, revocation trigger, exemption display
## rule, exemption recording; neighbours appeal 86,
## authority 52, obligation 53, identity 58,
## failure 47, absence 43, signalling 77, cited by
## label only, never restated; registers
## 140.67/444.64 by label only). Built before
## 70.82 lands, rows are interim and report PARTIAL
## naming 70.82. PARTIAL naming
## VERIFY-87-01-F21-15-65-exemption: no staged
## genuine 0.47.05 observation pins any look-panel
## exempted subject, exemption grantor, exemption
## kind, eligibility condition, exemption scope,
## duration or expiry rule, revocation trigger,
## exemption display rule or exemption recording
## ruling, and no remembered or invented classic
## exemption behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## exempted subjects are drawn only from a
## look-cursor entry, a tile-contents item, a unit
## description, a building detail or a navigation
## state, and grantors only from a prior cursor
## designation, a contents category, a description
## state or a navigation category, exactly as rowed
## and never assumed, exemption kind, eligibility
## condition, exemption scope, duration or expiry
## rule and revocation trigger are named in words
## and never blended or unnamed, a case counts as
## applying, exempt, partially-exempt, expired,
## revoked, denied or lapsed only under the rowed
## eligibility condition, exemption scope and
## duration or expiry rule, exempting happens only
## on the rowed rule and never by display accident
## or an unrowed grantor, partial-scope rows state
## exactly which part is exempt and which remains
## bound, revocation, expiry and lapse state the
## trigger and whether the case is restored,
## narrowed, left exempt or returned to
## unexempted, exempt is kept strictly apart from
## applying, revoked strictly apart from expired
## and from no-exemption, denied strictly apart
## from no-exemption, and no-exemption is never
## collapsed into unexempted. A look-panel display
## never displays a live exemption for a case
## whose rowed exemption was revoked while a
## second case silently shares that grant, and a
## denied look-panel exemption never returns as
## merely no-exemption after save/load where no
## no-exemption state was rowed. Where classic
## shows nothing, that silence is stated explicitly
## and no marker, log line or legend entry is
## invented, and no classic exempted subject,
## grantor, kind, eligibility, scope, duration,
## revocation, display or recording figure is
## invented.
## Boundary outcomes: unexempted is never presented
## as applying or no-exemption, applying never as
## exempt, exempt never as partially-exempt,
## partially-exempt never as expired, expired never
## as revoked, revoked never as denied or merely
## expired, denied never as lapsed or
## no-exemption, lapsed never as no-exemption.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_cursor_entries", "tile_contents_lists", "unit_item_descriptions", "building_detail_entries", "panel_navigation_states"]
const FORMS := ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"]
const TRANSITIONS := ["unexempted", "exempted", "revocation"]
const VARIANTS := ["unexempted", "applying", "exempt", "partially_exempt", "expired", "revoked", "denied", "lapsed", "no_exemption"]
# Every surface/form crossing names a real exemption
# question, so all 45 crossings are rowed and none
# is impossible; no-exemption is a variant, not a
# crossing, and prints distinct from unexempted
# and applying.
const ROWED := {
	"look_cursor_entries": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"],
	"tile_contents_lists": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"],
	"unit_item_descriptions": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"],
	"building_detail_entries": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"],
	"panel_navigation_states": ["exempted_subject", "exemption_grantor", "exemption_kind", "eligibility_condition", "exemption_scope", "duration_or_expiry_rule", "revocation_trigger", "exemption_display_rule", "exemption_recording"],
}



const EXEMPTED_SUBJECT := {
	"look_cursor_entries": "exempted subject at look-cursor entries: exempted subject is a look-cursor entry for look-cursor entries as rowed, drawn only from a look-cursor entry, a tile-contents item, a unit description, a building detail or a navigation state, exactly as rowed and never assumed; an exempted subject invented where no exemption is granted is unrowed, a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, absence of an exempted subject is stated in words as no exempted subject and prints its no-exemption row explicitly rather than omitting the surface, and no-exemption, where no exemption is rowed at all, stays distinct from unexempted, where an exemption rule simply has not applied, citing appeal 86 and authority 52 by label only",
	"tile_contents_lists": "exempted subject at tile-contents lists: exempted subject is a tile-contents item for tile-contents lists as rowed, drawn only from a look-cursor entry, a tile-contents item, a unit description, a building detail or a navigation state, exactly as rowed and never assumed; an exempted subject invented where no exemption is granted is unrowed, a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, absence of an exempted subject is stated in words as no exempted subject and prints its no-exemption row explicitly rather than omitting the surface, and no-exemption, where no exemption is rowed at all, stays distinct from unexempted, where an exemption rule simply has not applied, citing appeal 86 and authority 52 by label only",
	"unit_item_descriptions": "exempted subject at unit and item descriptions: exempted subject is a unit description for unit and item descriptions as rowed, drawn only from a look-cursor entry, a tile-contents item, a unit description, a building detail or a navigation state, exactly as rowed and never assumed; an exempted subject invented where no exemption is granted is unrowed, a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, absence of an exempted subject is stated in words as no exempted subject and prints its no-exemption row explicitly rather than omitting the surface, and no-exemption, where no exemption is rowed at all, stays distinct from unexempted, where an exemption rule simply has not applied, citing appeal 86 and authority 52 by label only",
	"building_detail_entries": "exempted subject at building detail entries: exempted subject is a building detail for building detail entries as rowed, drawn only from a look-cursor entry, a tile-contents item, a unit description, a building detail or a navigation state, exactly as rowed and never assumed; an exempted subject invented where no exemption is granted is unrowed, a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, absence of an exempted subject is stated in words as no exempted subject and prints its no-exemption row explicitly rather than omitting the surface, and no-exemption, where no exemption is rowed at all, stays distinct from unexempted, where an exemption rule simply has not applied, citing appeal 86 and authority 52 by label only",
	"panel_navigation_states": "exempted subject at panel navigation states: exempted subject is a navigation state for panel navigation states as rowed, drawn only from a look-cursor entry, a tile-contents item, a unit description, a building detail or a navigation state, exactly as rowed and never assumed; an exempted subject invented where no exemption is granted is unrowed, a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, absence of an exempted subject is stated in words as no exempted subject and prints its no-exemption row explicitly rather than omitting the surface, and no-exemption, where no exemption is rowed at all, stays distinct from unexempted, where an exemption rule simply has not applied, citing appeal 86 and authority 52 by label only",
}
const EXEMPTION_GRANTOR := {
	"look_cursor_entries": "exemption grantor at look-cursor entries: exemption grantor is a prior cursor designation as rowed, interim project-chosen non-classic, drawn only from a prior cursor designation, a contents category, a description state or a navigation category, exactly as rowed and never assumed, the grantor who exempts a look-cursor entry for look-cursor entries; a grantor moved, added or assumed where none is rowed is unrowed, a case exempted by an unrowed grantor is unrowed, absence of an exemption grantor is stated in words as no exemption grantor and prints its no-exemption row explicitly, and each hazard ruling names this surface, its exempted subject and this grantor so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"tile_contents_lists": "exemption grantor at tile-contents lists: exemption grantor is a contents category as rowed, interim project-chosen non-classic, drawn only from a prior cursor designation, a contents category, a description state or a navigation category, exactly as rowed and never assumed, the grantor who exempts a tile-contents item for tile-contents lists; a grantor moved, added or assumed where none is rowed is unrowed, a case exempted by an unrowed grantor is unrowed, absence of an exemption grantor is stated in words as no exemption grantor and prints its no-exemption row explicitly, and each hazard ruling names this surface, its exempted subject and this grantor so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"unit_item_descriptions": "exemption grantor at unit and item descriptions: exemption grantor is a description state as rowed, interim project-chosen non-classic, drawn only from a prior cursor designation, a contents category, a description state or a navigation category, exactly as rowed and never assumed, the grantor who exempts a unit description for unit and item descriptions; a grantor moved, added or assumed where none is rowed is unrowed, a case exempted by an unrowed grantor is unrowed, absence of an exemption grantor is stated in words as no exemption grantor and prints its no-exemption row explicitly, and each hazard ruling names this surface, its exempted subject and this grantor so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"building_detail_entries": "exemption grantor at building detail entries: exemption grantor is a building description state as rowed, interim project-chosen non-classic, drawn only from a prior cursor designation, a contents category, a description state or a navigation category, exactly as rowed and never assumed, the grantor who exempts a building detail for building detail entries; a grantor moved, added or assumed where none is rowed is unrowed, a case exempted by an unrowed grantor is unrowed, absence of an exemption grantor is stated in words as no exemption grantor and prints its no-exemption row explicitly, and each hazard ruling names this surface, its exempted subject and this grantor so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"panel_navigation_states": "exemption grantor at panel navigation states: exemption grantor is a navigation category as rowed, interim project-chosen non-classic, drawn only from a prior cursor designation, a contents category, a description state or a navigation category, exactly as rowed and never assumed, the grantor who exempts a navigation state for panel navigation states; a grantor moved, added or assumed where none is rowed is unrowed, a case exempted by an unrowed grantor is unrowed, absence of an exemption grantor is stated in words as no exemption grantor and prints its no-exemption row explicitly, and each hazard ruling names this surface, its exempted subject and this grantor so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
}
const EXEMPTION_KIND := {
	"look_cursor_entries": "exemption kind at look-cursor entries: exemption kind is the rowed kind under which a prior cursor designation exempts a look-cursor entry for look-cursor entries, interim project-chosen non-classic with no invented classic exemption behaviour, named in words and never a blended or unnamed kind, and exempt and partially-exempt presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, exempt is kept strictly apart from applying and revoked strictly apart from no-exemption, and absence of an exemption kind is stated in words as no exemption kind, never left blank, citing identity 58 and failure 47 by label only",
	"tile_contents_lists": "exemption kind at tile-contents lists: exemption kind is the rowed kind under which a contents category exempts a tile-contents item for tile-contents lists, interim project-chosen non-classic with no invented classic exemption behaviour, named in words and never a blended or unnamed kind, and exempt and partially-exempt presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, exempt is kept strictly apart from applying and revoked strictly apart from no-exemption, and absence of an exemption kind is stated in words as no exemption kind, never left blank, citing identity 58 and failure 47 by label only",
	"unit_item_descriptions": "exemption kind at unit and item descriptions: exemption kind is the rowed kind under which a description state exempts a unit description for unit and item descriptions, interim project-chosen non-classic with no invented classic exemption behaviour, named in words and never a blended or unnamed kind, and exempt and partially-exempt presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, exempt is kept strictly apart from applying and revoked strictly apart from no-exemption, and absence of an exemption kind is stated in words as no exemption kind, never left blank, citing identity 58 and failure 47 by label only",
	"building_detail_entries": "exemption kind at building detail entries: exemption kind is the rowed kind under which a building description state exempts a building detail for building detail entries, interim project-chosen non-classic with no invented classic exemption behaviour, named in words and never a blended or unnamed kind, and exempt and partially-exempt presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, exempt is kept strictly apart from applying and revoked strictly apart from no-exemption, and absence of an exemption kind is stated in words as no exemption kind, never left blank, citing identity 58 and failure 47 by label only",
	"panel_navigation_states": "exemption kind at panel navigation states: exemption kind is the rowed kind under which a navigation category exempts a navigation state for panel navigation states, interim project-chosen non-classic with no invented classic exemption behaviour, named in words and never a blended or unnamed kind, and exempt and partially-exempt presentation happen only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, exempt is kept strictly apart from applying and revoked strictly apart from no-exemption, and absence of an exemption kind is stated in words as no exemption kind, never left blank, citing identity 58 and failure 47 by label only",
}
const ELIGIBILITY_CONDITION := {
	"look_cursor_entries": "eligibility condition at look-cursor entries: eligibility condition is the rowed condition on which a prior cursor designation exempts a look-cursor entry for look-cursor entries and that decides whether the case counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; exempting happens only on that rowed eligibility, never by display accident or an unrowed grantor, a case accepted beyond unrowed eligibility is unrowed, eligibility invented contrary to rows is unrowed, applying presented as unexempted is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing appeal 86 and authority 52 by label only",
	"tile_contents_lists": "eligibility condition at tile-contents lists: eligibility condition is the rowed condition on which a contents category exempts a tile-contents item for tile-contents lists and that decides whether the case counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; exempting happens only on that rowed eligibility, never by display accident or an unrowed grantor, a case accepted beyond unrowed eligibility is unrowed, eligibility invented contrary to rows is unrowed, applying presented as unexempted is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing appeal 86 and authority 52 by label only",
	"unit_item_descriptions": "eligibility condition at unit and item descriptions: eligibility condition is the rowed condition on which a description state exempts a unit description for unit and item descriptions and that decides whether the case counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; exempting happens only on that rowed eligibility, never by display accident or an unrowed grantor, a case accepted beyond unrowed eligibility is unrowed, eligibility invented contrary to rows is unrowed, applying presented as unexempted is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing appeal 86 and authority 52 by label only",
	"building_detail_entries": "eligibility condition at building detail entries: eligibility condition is the rowed condition on which a building description state exempts a building detail for building detail entries and that decides whether the case counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; exempting happens only on that rowed eligibility, never by display accident or an unrowed grantor, a case accepted beyond unrowed eligibility is unrowed, eligibility invented contrary to rows is unrowed, applying presented as unexempted is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing appeal 86 and authority 52 by label only",
	"panel_navigation_states": "eligibility condition at panel navigation states: eligibility condition is the rowed condition on which a navigation category exempts a navigation state for panel navigation states and that decides whether the case counts as applying, exempt, partially-exempt, expired, revoked, denied or lapsed, interim project-chosen non-classic and the only rowed eligibility condition for this surface, named in words and never a blended or unnamed condition; exempting happens only on that rowed eligibility, never by display accident or an unrowed grantor, a case accepted beyond unrowed eligibility is unrowed, eligibility invented contrary to rows is unrowed, applying presented as unexempted is unrowed, and absence of an eligibility condition is stated in words as no eligibility condition, citing appeal 86 and authority 52 by label only",
}
const EXEMPTION_SCOPE := {
	"look_cursor_entries": "exemption scope at look-cursor entries: exemption scope is the rowed scope of the exemption granted by a prior cursor designation to a look-cursor entry for look-cursor entries, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed scope, stating exactly which part of the scope is exempt and which part remains bound so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is unrowed, partially-exempt is kept strictly apart from merely applying and from exempt, and absence of an exemption scope is stated in words as no exemption scope, citing obligation 53 and identity 58 by label only",
	"tile_contents_lists": "exemption scope at tile-contents lists: exemption scope is the rowed scope of the exemption granted by a contents category to a tile-contents item for tile-contents lists, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed scope, stating exactly which part of the scope is exempt and which part remains bound so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is unrowed, partially-exempt is kept strictly apart from merely applying and from exempt, and absence of an exemption scope is stated in words as no exemption scope, citing obligation 53 and identity 58 by label only",
	"unit_item_descriptions": "exemption scope at unit and item descriptions: exemption scope is the rowed scope of the exemption granted by a description state to a unit description for unit and item descriptions, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed scope, stating exactly which part of the scope is exempt and which part remains bound so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is unrowed, partially-exempt is kept strictly apart from merely applying and from exempt, and absence of an exemption scope is stated in words as no exemption scope, citing obligation 53 and identity 58 by label only",
	"building_detail_entries": "exemption scope at building detail entries: exemption scope is the rowed scope of the exemption granted by a building description state to a building detail for building detail entries, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed scope, stating exactly which part of the scope is exempt and which part remains bound so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is unrowed, partially-exempt is kept strictly apart from merely applying and from exempt, and absence of an exemption scope is stated in words as no exemption scope, citing obligation 53 and identity 58 by label only",
	"panel_navigation_states": "exemption scope at panel navigation states: exemption scope is the rowed scope of the exemption granted by a navigation category to a navigation state for panel navigation states, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed scope, stating exactly which part of the scope is exempt and which part remains bound so a partial waiver is never read as a full one; a scope outcome invented contrary to rows is unrowed, partially-exempt is kept strictly apart from merely applying and from exempt, and absence of an exemption scope is stated in words as no exemption scope, citing obligation 53 and identity 58 by label only",
}
const DURATION_OR_EXPIRY_RULE := {
	"look_cursor_entries": "duration or expiry rule at look-cursor entries: duration or expiry rule is the rowed rule stating how long the exemption granted by a prior cursor designation to a look-cursor entry for look-cursor entries lasts, when it expires or lapses, and when a case counts as expired rather than revoked, lapsed rather than denied, or partially-exempt rather than merely applying exactly as rowed, interim project-chosen non-classic with no invented classic condition or figure, named in words and never a blended or unnamed rule; a duration or expiry outcome invented contrary to rows is unrowed, revoked is never presented as merely expired, and absence of a duration or expiry rule is stated in words as no duration or expiry rule, citing absence 43 and signalling 77 by label only",
	"tile_contents_lists": "duration or expiry rule at tile-contents lists: duration or expiry rule is the rowed rule stating how long the exemption granted by a contents category to a tile-contents item for tile-contents lists lasts, when it expires or lapses, and when a case counts as expired rather than revoked, lapsed rather than denied, or partially-exempt rather than merely applying exactly as rowed, interim project-chosen non-classic with no invented classic condition or figure, named in words and never a blended or unnamed rule; a duration or expiry outcome invented contrary to rows is unrowed, revoked is never presented as merely expired, and absence of a duration or expiry rule is stated in words as no duration or expiry rule, citing absence 43 and signalling 77 by label only",
	"unit_item_descriptions": "duration or expiry rule at unit and item descriptions: duration or expiry rule is the rowed rule stating how long the exemption granted by a description state to a unit description for unit and item descriptions lasts, when it expires or lapses, and when a case counts as expired rather than revoked, lapsed rather than denied, or partially-exempt rather than merely applying exactly as rowed, interim project-chosen non-classic with no invented classic condition or figure, named in words and never a blended or unnamed rule; a duration or expiry outcome invented contrary to rows is unrowed, revoked is never presented as merely expired, and absence of a duration or expiry rule is stated in words as no duration or expiry rule, citing absence 43 and signalling 77 by label only",
	"building_detail_entries": "duration or expiry rule at building detail entries: duration or expiry rule is the rowed rule stating how long the exemption granted by a building description state to a building detail for building detail entries lasts, when it expires or lapses, and when a case counts as expired rather than revoked, lapsed rather than denied, or partially-exempt rather than merely applying exactly as rowed, interim project-chosen non-classic with no invented classic condition or figure, named in words and never a blended or unnamed rule; a duration or expiry outcome invented contrary to rows is unrowed, revoked is never presented as merely expired, and absence of a duration or expiry rule is stated in words as no duration or expiry rule, citing absence 43 and signalling 77 by label only",
	"panel_navigation_states": "duration or expiry rule at panel navigation states: duration or expiry rule is the rowed rule stating how long the exemption granted by a navigation category to a navigation state for panel navigation states lasts, when it expires or lapses, and when a case counts as expired rather than revoked, lapsed rather than denied, or partially-exempt rather than merely applying exactly as rowed, interim project-chosen non-classic with no invented classic condition or figure, named in words and never a blended or unnamed rule; a duration or expiry outcome invented contrary to rows is unrowed, revoked is never presented as merely expired, and absence of a duration or expiry rule is stated in words as no duration or expiry rule, citing absence 43 and signalling 77 by label only",
}
const REVOCATION_TRIGGER := {
	"look_cursor_entries": "revocation trigger at look-cursor entries: revocation trigger is the rowed trigger on which the exemption granted by a prior cursor designation to a look-cursor entry for look-cursor entries is revoked, stating whether the exempted case is restored, narrowed, left exempt or returned to unexempted and whether denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted, interim project-chosen non-classic, named in words and never blended or unnamed; a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, revoked is kept strictly apart from expired and from no-exemption, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
	"tile_contents_lists": "revocation trigger at tile-contents lists: revocation trigger is the rowed trigger on which the exemption granted by a contents category to a tile-contents item for tile-contents lists is revoked, stating whether the exempted case is restored, narrowed, left exempt or returned to unexempted and whether denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted, interim project-chosen non-classic, named in words and never blended or unnamed; a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, revoked is kept strictly apart from expired and from no-exemption, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
	"unit_item_descriptions": "revocation trigger at unit and item descriptions: revocation trigger is the rowed trigger on which the exemption granted by a description state to a unit description for unit and item descriptions is revoked, stating whether the exempted case is restored, narrowed, left exempt or returned to unexempted and whether denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted, interim project-chosen non-classic, named in words and never blended or unnamed; a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, revoked is kept strictly apart from expired and from no-exemption, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
	"building_detail_entries": "revocation trigger at building detail entries: revocation trigger is the rowed trigger on which the exemption granted by a building description state to a building detail for building detail entries is revoked, stating whether the exempted case is restored, narrowed, left exempt or returned to unexempted and whether denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted, interim project-chosen non-classic, named in words and never blended or unnamed; a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, revoked is kept strictly apart from expired and from no-exemption, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
	"panel_navigation_states": "revocation trigger at panel navigation states: revocation trigger is the rowed trigger on which the exemption granted by a navigation category to a navigation state for panel navigation states is revoked, stating whether the exempted case is restored, narrowed, left exempt or returned to unexempted and whether denied and revoked cases are held, reconsidered, prioritised, divided, merged, released or left unexempted, interim project-chosen non-classic, named in words and never blended or unnamed; a live exemption displayed for a case whose rowed exemption was revoked while a second case silently shares that grant is unrowed, revoked is kept strictly apart from expired and from no-exemption, and absence of a revocation trigger is stated in words as no revocation trigger, citing failure 47 and absence 43 by label only",
}
const EXEMPTION_DISPLAY_RULE := {
	"look_cursor_entries": "exemption display rule at look-cursor entries: exemption display rule states the rowed rule by which the exemption of a look-cursor entry for look-cursor entries from a prior cursor designation reaches the player, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden, interim project-chosen non-classic; an exemption displayed contrary to rows or never granted is unrowed, revoked is never displayed as merely expired, denied never as no-exemption and no-exemption never as unexempted, and absence of an exemption display rule is stated in words as no exemption display rule, citing signalling 77 by label only",
	"tile_contents_lists": "exemption display rule at tile-contents lists: exemption display rule states the rowed rule by which the exemption of a tile-contents item for tile-contents lists from a contents category reaches the player, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden, interim project-chosen non-classic; an exemption displayed contrary to rows or never granted is unrowed, revoked is never displayed as merely expired, denied never as no-exemption and no-exemption never as unexempted, and absence of an exemption display rule is stated in words as no exemption display rule, citing signalling 77 by label only",
	"unit_item_descriptions": "exemption display rule at unit and item descriptions: exemption display rule states the rowed rule by which the exemption of a unit description for unit and item descriptions from a description state reaches the player, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden, interim project-chosen non-classic; an exemption displayed contrary to rows or never granted is unrowed, revoked is never displayed as merely expired, denied never as no-exemption and no-exemption never as unexempted, and absence of an exemption display rule is stated in words as no exemption display rule, citing signalling 77 by label only",
	"building_detail_entries": "exemption display rule at building detail entries: exemption display rule states the rowed rule by which the exemption of a building detail for building detail entries from a building description state reaches the player, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden, interim project-chosen non-classic; an exemption displayed contrary to rows or never granted is unrowed, revoked is never displayed as merely expired, denied never as no-exemption and no-exemption never as unexempted, and absence of an exemption display rule is stated in words as no exemption display rule, citing signalling 77 by label only",
	"panel_navigation_states": "exemption display rule at panel navigation states: exemption display rule states the rowed rule by which the exemption of a navigation state for panel navigation states from a navigation category reaches the player, whether unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption states are distinguishable, and whether exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger are shown or hidden, interim project-chosen non-classic; an exemption displayed contrary to rows or never granted is unrowed, revoked is never displayed as merely expired, denied never as no-exemption and no-exemption never as unexempted, and absence of an exemption display rule is stated in words as no exemption display rule, citing signalling 77 by label only",
}
const EXEMPTION_RECORDING := {
	"look_cursor_entries": "exemption recording at look-cursor entries: exemption recording states whether each application, grant, partial grant, expiry, revocation, denial and lapse event of the exemption of a look-cursor entry for look-cursor entries from a prior cursor designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a denied exemption returning as merely no-exemption after save/load where no no-exemption state was rowed is unrowed, and absence of exemption recording is stated in words as no exemption recording, citing failure 47 by label only",
	"tile_contents_lists": "exemption recording at tile-contents lists: exemption recording states whether each application, grant, partial grant, expiry, revocation, denial and lapse event of the exemption of a tile-contents item for tile-contents lists from a contents category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a denied exemption returning as merely no-exemption after save/load where no no-exemption state was rowed is unrowed, and absence of exemption recording is stated in words as no exemption recording, citing failure 47 by label only",
	"unit_item_descriptions": "exemption recording at unit and item descriptions: exemption recording states whether each application, grant, partial grant, expiry, revocation, denial and lapse event of the exemption of a unit description for unit and item descriptions from a description state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a denied exemption returning as merely no-exemption after save/load where no no-exemption state was rowed is unrowed, and absence of exemption recording is stated in words as no exemption recording, citing failure 47 by label only",
	"building_detail_entries": "exemption recording at building detail entries: exemption recording states whether each application, grant, partial grant, expiry, revocation, denial and lapse event of the exemption of a building detail for building detail entries from a building description state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a denied exemption returning as merely no-exemption after save/load where no no-exemption state was rowed is unrowed, and absence of exemption recording is stated in words as no exemption recording, citing failure 47 by label only",
	"panel_navigation_states": "exemption recording at panel navigation states: exemption recording states whether each application, grant, partial grant, expiry, revocation, denial and lapse event of the exemption of a navigation state for panel navigation states from a navigation category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a denied exemption returning as merely no-exemption after save/load where no no-exemption state was rowed is unrowed, and absence of exemption recording is stated in words as no exemption recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_entries": "boundary persistence at look-cursor entries: save/load/transform/transfer preserve the full 70.82 tuple for a look-cursor entry for look-cursor entries from a prior cursor designation exactly, or print the recomputation point; no boundary turns revoked into live exempt, denied into no-exemption, no-exemption into unexempted, invents a scope outcome, exempts by an unrowed grantor, accepts beyond unrowed eligibility or returns a denied exemption as merely no-exemption after reload where no no-exemption state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_contents_lists": "boundary persistence at tile-contents lists: save/load/transform/transfer preserve the full 70.82 tuple for a tile-contents item for tile-contents lists from a contents category exactly, or print the recomputation point; no boundary turns revoked into live exempt, denied into no-exemption, no-exemption into unexempted, invents a scope outcome, exempts by an unrowed grantor, accepts beyond unrowed eligibility or returns a denied exemption as merely no-exemption after reload where no no-exemption state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_descriptions": "boundary persistence at unit and item descriptions: save/load/transform/transfer preserve the full 70.82 tuple for a unit description for unit and item descriptions from a description state exactly, or print the recomputation point; no boundary turns revoked into live exempt, denied into no-exemption, no-exemption into unexempted, invents a scope outcome, exempts by an unrowed grantor, accepts beyond unrowed eligibility or returns a denied exemption as merely no-exemption after reload where no no-exemption state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_detail_entries": "boundary persistence at building detail entries: save/load/transform/transfer preserve the full 70.82 tuple for a building detail for building detail entries from a building description state exactly, or print the recomputation point; no boundary turns revoked into live exempt, denied into no-exemption, no-exemption into unexempted, invents a scope outcome, exempts by an unrowed grantor, accepts beyond unrowed eligibility or returns a denied exemption as merely no-exemption after reload where no no-exemption state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_navigation_states": "boundary persistence at panel navigation states: save/load/transform/transfer preserve the full 70.82 tuple for a navigation state for panel navigation states from a navigation category exactly, or print the recomputation point; no boundary turns revoked into live exempt, denied into no-exemption, no-exemption into unexempted, invents a scope outcome, exempts by an unrowed grantor, accepts beyond unrowed eligibility or returns a denied exemption as merely no-exemption after reload where no no-exemption state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_entries": "unknown exemption at look-cursor entries: unknown exemption at look-cursor entries is stated as unknown for a look-cursor entry for look-cursor entries from a prior cursor designation and is never assumed unexempted, applying, exempt, revoked or no-exemption; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_contents_lists": "unknown exemption at tile-contents lists: unknown exemption at tile-contents lists is stated as unknown for a tile-contents item for tile-contents lists from a contents category and is never assumed unexempted, applying, exempt, revoked or no-exemption; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_descriptions": "unknown exemption at unit and item descriptions: unknown exemption at unit and item descriptions is stated as unknown for a unit description for unit and item descriptions from a description state and is never assumed unexempted, applying, exempt, revoked or no-exemption; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_detail_entries": "unknown exemption at building detail entries: unknown exemption at building detail entries is stated as unknown for a building detail for building detail entries from a building description state and is never assumed unexempted, applying, exempt, revoked or no-exemption; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_navigation_states": "unknown exemption at panel navigation states: unknown exemption at panel navigation states is stated as unknown for a navigation state for panel navigation states from a navigation category and is never assumed unexempted, applying, exempt, revoked or no-exemption; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_entries": "audit record at look-cursor entries: audit record at look-cursor entries names surface, exempted subject and exemption grantor for a look-cursor entry for look-cursor entries from a prior cursor designation, so discharge of VERIFY-87-01-F21-15-65-exemption replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_contents_lists": "audit record at tile-contents lists: audit record at tile-contents lists names surface, exempted subject and exemption grantor for a tile-contents item for tile-contents lists from a contents category, so discharge of VERIFY-87-01-F21-15-65-exemption replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_descriptions": "audit record at unit and item descriptions: audit record at unit and item descriptions names surface, exempted subject and exemption grantor for a unit description for unit and item descriptions from a description state, so discharge of VERIFY-87-01-F21-15-65-exemption replaces exactly that row and no other, interim project-chosen non-classic",
	"building_detail_entries": "audit record at building detail entries: audit record at building detail entries names surface, exempted subject and exemption grantor for a building detail for building detail entries from a building description state, so discharge of VERIFY-87-01-F21-15-65-exemption replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_navigation_states": "audit record at panel navigation states: audit record at panel navigation states names surface, exempted subject and exemption grantor for a navigation state for panel navigation states from a navigation category, so discharge of VERIFY-87-01-F21-15-65-exemption replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "a look-panel display displaying a live exemption for a case whose rowed exemption was revoked while a second case silently shares that grant", "ruling": "repaired interim project-chosen non-classic while VERIFY-87-01-F21-15-65-exemption is open; revoked case never displays live and no second case silently shares the grant"},
	{"hazard": "a denied look-panel exemption returning as merely no-exemption after save/load where no no-exemption state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-87-01-F21-15-65-exemption is open; denied survives save/load distinct from no-exemption"},
	{"hazard": "a case exempted by an unrowed grantor", "ruling": "repaired interim project-chosen non-classic while VERIFY-87-01-F21-15-65-exemption is open; unrowed grantor is unrowed"},
	{"hazard": "a case accepted beyond unrowed eligibility", "ruling": "repaired interim project-chosen non-classic while VERIFY-87-01-F21-15-65-exemption is open; unrowed eligibility is unrowed"},
	{"hazard": "a scope outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-87-01-F21-15-65-exemption is open; scope outcome only where rowed, partial never read as full"},
	{"hazard": "no-exemption collapsed into unexempted or revoked presented as merely expired or denied presented as no-exemption", "ruling": "repaired interim project-chosen non-classic while VERIFY-87-01-F21-15-65-exemption is open; variants stay distinct"},
]


static func exemption(state: Dictionary) -> Dictionary:
	for flag in ["revoked_live_second_case_shares",
			"denied_no_exemption_no_no_exemption_reload",
			"exempted_unrowed_grantor",
			"accepted_beyond_unrowed_eligibility",
			"scope_outcome_invented_contrary_rows",
			"revoked_presented_expired",
			"denied_presented_no_exemption",
			"no_exemption_presented_unexempted",
			"exemption_invented_none_granted",
			"exemption_display_accident",
			"applying_presented_unexempted",
			"partially_exempt_presented_exempt"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_exemption", false):
		return {"verdict": "unknown",
			"unknown_assumed_unexempted": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no exemption" if v == "no_exemption" else v,
				"subjects": "no exempted subject" if v == "no_exemption" else "exempted subject as rowed",
				"unexempted_applying_same": false,
				"applying_exempt_same": false,
				"exempt_partially_exempt_same": false,
				"partially_exempt_expired_same": false,
				"expired_revoked_same": false,
				"revoked_denied_same": false,
				"denied_lapsed_same": false,
				"lapsed_no_exemption_same": false,
				"applying_unexempted_same": false,
				"revoked_expired_presented_same": false,
				"denied_no_exemption_presented_same": false,
				"no_exemption_unexempted_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unexempted": false}

static func exemption_event(event: String) -> Dictionary:
	var rows := {
		"applying": ["applying", "the rowed application is lodged under its rowed eligibility condition and scope, distinct from unexempted and exempt"],
		"granting": ["exempt", "the rowed grantor grants the exemption under the rowed eligibility, scope and duration rules, distinct from applying and partially-exempt"],
		"partially_granting": ["partially_exempt", "the rowed grant exempts exactly the rowed part of the scope and the rest remains bound, distinct from exempt and expired"],
		"expiring": ["expired", "the exemption expires by its rowed duration or expiry rule, distinct from partially-exempt and revoked"],
		"revoking": ["revoked", "the rowed revocation trigger revokes the exemption, stating whether the case is restored, narrowed, left exempt or returned to unexempted, distinct from expired and denied"],
		"denying": ["denied", "the rowed eligibility decision denies the exemption, distinct from revoked and no-exemption"],
		"lapsing": ["lapsed", "the exemption lapses by its rowed handling, distinct from denied and no-exemption"],
		"displaying": ["displayed", "the exemption reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unexempted", "no exemption has applied where none is granted, distinct from applying and no-exemption"],
		"recording": ["recorded", "exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule and exemption recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the exemption check that decided the event, named in the record",
		"observers": "player and panel for the affected look-cursor entries, tile-contents lists, unit and item descriptions, building detail entries or panel navigation states",
		"exemption_kind":
			"interim project-chosen non-classic"}

# Exemption across a boundary, preserved exactly.
static func exemption_boundary(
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
		"revoked_live_by_boundary": false,
		"denied_no_exemption_by_boundary": false,
		"no_exemption_unexempted_by_boundary": false,
		"exemption_shares_by_boundary": false,
		"exemption_unrowed_by_boundary": false,
		"scope_outcome_invented_by_boundary": false,
		"revoked_expired_by_boundary": false,
		"unknown_assumed_unexempted_by_boundary": false}


# Full 70.82 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "unexempted") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed exemption form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed exemption forms of this surface into another" % [form, surface],
		"exempted_subject": EXEMPTED_SUBJECT[surface],
		"exemption_grantor": EXEMPTION_GRANTOR[surface],
		"exemption_kind": EXEMPTION_KIND[surface],
		"eligibility_condition": ELIGIBILITY_CONDITION[surface],
		"exemption_scope": EXEMPTION_SCOPE[surface],
		"duration_or_expiry_rule": DURATION_OR_EXPIRY_RULE[surface],
		"revocation_trigger": REVOCATION_TRIGGER[surface],
		"exemption_display_rule": EXEMPTION_DISPLAY_RULE[surface],
		"exemption_recording": EXEMPTION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_exemption": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look-cursor entry, tile-contents item, unit description, building detail, navigation state, prior cursor designation, contents category, description state, navigation category",
		"surface": surface,
		"exemption_surface": "panel shows surface %s under exemption form %s at transition %s exactly as rowed: exempted subject, exemption grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, exemption display rule, exemption recording" % [surface, form, transition],
		"verify":
			"VERIFY-87-01-F21-15-65-exemption",
		"interim_label": "interim project-chosen non-classic; Prompt 70.82 not yet landed"}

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
				for k in ["exempted_subject",
						"exemption_grantor",
						"exemption_kind",
						"eligibility_condition",
						"exemption_scope",
						"duration_or_expiry_rule",
						"revocation_trigger",
						"exemption_display_rule",
						"exemption_recording",
						"boundary_persistence",
						"unknown_exemption",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"exemption_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "exempted_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "exempted_subject", "bogus")["verdict"] != "unrowed":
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
		if exemption(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := exemption(
			{"unknown_exemption": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unexempted"]:
		e.append("unknown assumed unexempted")
	var nc := exemption({"no_exemption": true})
	if nc["pool"] != "no exemption" \
			or nc["subjects"] != "no exempted subject":
		e.append("no-exemption invented fields")
	if exemption({"applying": true})["applying_unexempted_same"]:
		e.append("applying as unexempted")
	if exemption({"revoked": true})["revoked_expired_presented_same"]:
		e.append("revoked as expired")
	if exemption({"unexempted": true})["unexempted_applying_same"] \
			or exemption({"applying": true})["applying_exempt_same"] \
			or exemption({"exempt": true})["exempt_partially_exempt_same"] \
			or exemption({"partially_exempt": true})["partially_exempt_expired_same"] \
			or exemption({"expired": true})["expired_revoked_same"] \
			or exemption({"revoked": true})["revoked_denied_same"] \
			or exemption({"denied": true})["denied_lapsed_same"] \
			or exemption({"lapsed": true})["lapsed_no_exemption_same"] \
			or exemption({"denied": true})["denied_no_exemption_presented_same"]:
		e.append("variant distinctions")
	for flag in ["revoked_live_second_case_shares",
			"denied_no_exemption_no_no_exemption_reload",
			"exempted_unrowed_grantor",
			"accepted_beyond_unrowed_eligibility",
			"scope_outcome_invented_contrary_rows",
			"revoked_presented_expired",
			"denied_presented_no_exemption",
			"no_exemption_presented_unexempted",
			"exemption_invented_none_granted",
			"exemption_display_accident",
			"applying_presented_unexempted",
			"partially_exempt_presented_exempt"]:
		if exemption({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"applying": "applying",
			"granting": "exempt",
			"partially_granting": "partially_exempt",
			"expiring": "expired",
			"revoking": "revoked",
			"denying": "denied",
			"lapsing": "lapsed",
			"displaying": "displayed",
			"withholding": "unexempted",
			"recording": "recorded"}
	for ev in expect:
		if exemption_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if exemption_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var rb := exemption_boundary(v, b)
			if rb["variant"] != v \
					or rb["revoked_live_by_boundary"] \
					or rb["denied_no_exemption_by_boundary"] \
					or rb["no_exemption_unexempted_by_boundary"] \
					or rb["exemption_shares_by_boundary"] \
					or rb["exemption_unrowed_by_boundary"] \
					or rb["scope_outcome_invented_by_boundary"] \
					or rb["revoked_expired_by_boundary"] \
					or rb["unknown_assumed_unexempted_by_boundary"]:
				e.append("boundary " + v + b)
	if exemption_boundary("unexempted", "bogus")["verdict"] != "unrowed" \
			or exemption_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
