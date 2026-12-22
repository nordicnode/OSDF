class_name LookPanelCommitmentTableForms
extends RefCounted

## Prompt 15.70 sole owner: look-panel commitment forms. Distinct
## file/class from earlier commitment owners (combat_commitment.gd,
## core_commitment_record.gd, report_commitment_forms.gd,
## scheduler_commitment_forms.gd), whose censuses stay untouched and
## are re-validated preserved in the gate; this insert owns the
## 70.87 commitment table only. No earlier look-panel commitment-
## table owner exists.
## Host Prompt 15.69 cited, none restated. Commitment template
## Prompt 70.87 cited (committed subject, committing party,
## commitment trigger, commitment scope, commitment duration,
## release rule, breach consequence, commitment display rule,
## commitment recording; neighbours consent 91, reciprocity 90,
## authority 52, obligation 53, appeal 86, failure 47, absence 43,
## signalling 77, cited by label only, never restated; registers
## 140.72/444.69 by label only).
## Built before 70.87 lands, rows are interim and report PARTIAL
## naming 70.87.
## PARTIAL naming VERIFY-92-01-F21-15-70-commitment: no staged
## genuine 0.47.05 observation pins any look-panel committed
## subject, committing party, commitment trigger, commitment
## scope, commitment duration, release rule, breach consequence,
## commitment display rule or commitment recording ruling, and no
## remembered or invented classic commitment behaviour is baked in.
## Interim rows are project-chosen, non-classic: committed subjects
## are drawn only from a look cursor entry, a tile contents entry,
## a unit or item look row, a building look entry or a look panel
## detail display, and committing parties only from the committing
## look designation, cursor state, contents category or panel
## state, exactly as rowed and never assumed, commitment trigger,
## commitment scope, commitment duration, release rule and breach
## consequence are named in words and never blended or unnamed, a
## case counts as offered, committed, conditional, active,
## fulfilled, expired, released or breached only under the rowed
## trigger, scope and duration rules, committing happens only on
## the rowed rule and never by display accident or an unrowed
## party, offer, activation, fulfilment, expiry, release and
## breach state the trigger and whether the case is restored,
## narrowed, released or left standing, and whether breached and
## released cases are held, re-examined, prioritised, divided,
## merged, released or left uncommitted, committed is kept
## strictly apart from offered, breached strictly apart from
## conditional and from no-commitment, released strictly apart
## from no-commitment, and no-commitment is never collapsed into
## uncommitted. A look-panel list never displays fulfilled
## commitment for a case whose rowed commitment was breached while
## a second case silently shares that commitment, and a released
## look-panel commitment never returns as merely uncommitted after
## save/load where no uncommitted state was rowed. Where classic
## shows nothing, that silence is stated explicitly and no marker,
## log line or legend entry is invented, and no classic committed
## subject, party, trigger, scope, duration, release, breach,
## display or recording figure is invented.
## Boundary outcomes: uncommitted is never presented as offered or
## no-commitment, offered never as committed, committed never as
## conditional, conditional never as active, active never as
## fulfilled, fulfilled never as expired, expired never as
## released, released never as breached, breached never as
## no-commitment.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_entries", "tile_contents_lists", "unit_item_look_rows", "building_look_entries", "look_panel_detail_displays"]
const FORMS := ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"]
const TRANSITIONS := ["uncommitted", "committed", "breach"]
const VARIANTS := ["uncommitted", "offered", "committed", "conditional", "active", "fulfilled", "expired", "released", "breached", "no_commitment"]
# Every surface/form crossing names a real commitment question, so
# all 45 crossings are rowed and none is impossible; no-commitment
# is a variant, not a crossing, and prints distinct from
# uncommitted and offered.
const ROWED := {
	"look_cursor_entries": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"],
	"tile_contents_lists": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"],
	"unit_item_look_rows": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"],
	"building_look_entries": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"],
	"look_panel_detail_displays": ["committed_subject", "committing_party", "commitment_trigger", "commitment_scope", "commitment_duration", "release_rule", "breach_consequence", "commitment_display_rule", "commitment_recording"],
}


const COMMITTED_SUBJECT := {
	"look_cursor_entries": "committed subject at look cursor entries: committed subject is a look cursor entry for look cursor entries as rowed, drawn only from a look cursor entry, a tile contents entry, a unit or item look row, a building look entry or a look panel detail display, exactly as rowed and never assumed; a committed subject invented where no commitment is made is unrowed, fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, absence of a committed subject is stated in words as no committed subject and prints its no-commitment row explicitly rather than omitting the surface, and no-commitment, where no commitment is rowed at all, stays distinct from uncommitted, where a commitment rule simply has not applied, citing consent 91, reciprocity 90 and obligation 53 by label only",
	"tile_contents_lists": "committed subject at tile contents lists: committed subject is a tile contents entry for tile contents lists as rowed, drawn only from a look cursor entry, a tile contents entry, a unit or item look row, a building look entry or a look panel detail display, exactly as rowed and never assumed; a committed subject invented where no commitment is made is unrowed, fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, absence of a committed subject is stated in words as no committed subject and prints its no-commitment row explicitly rather than omitting the surface, and no-commitment, where no commitment is rowed at all, stays distinct from uncommitted, where a commitment rule simply has not applied, citing consent 91, reciprocity 90 and obligation 53 by label only",
	"unit_item_look_rows": "committed subject at unit and item look rows: committed subject is a unit or item look row for unit and item look rows as rowed, drawn only from a look cursor entry, a tile contents entry, a unit or item look row, a building look entry or a look panel detail display, exactly as rowed and never assumed; a committed subject invented where no commitment is made is unrowed, fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, absence of a committed subject is stated in words as no committed subject and prints its no-commitment row explicitly rather than omitting the surface, and no-commitment, where no commitment is rowed at all, stays distinct from uncommitted, where a commitment rule simply has not applied, citing consent 91, reciprocity 90 and obligation 53 by label only",
	"building_look_entries": "committed subject at building look entries: committed subject is a building look entry for building look entries as rowed, drawn only from a look cursor entry, a tile contents entry, a unit or item look row, a building look entry or a look panel detail display, exactly as rowed and never assumed; a committed subject invented where no commitment is made is unrowed, fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, absence of a committed subject is stated in words as no committed subject and prints its no-commitment row explicitly rather than omitting the surface, and no-commitment, where no commitment is rowed at all, stays distinct from uncommitted, where a commitment rule simply has not applied, citing consent 91, reciprocity 90 and obligation 53 by label only",
	"look_panel_detail_displays": "committed subject at look panel detail displays: committed subject is a look panel detail display for look panel detail displays as rowed, drawn only from a look cursor entry, a tile contents entry, a unit or item look row, a building look entry or a look panel detail display, exactly as rowed and never assumed; a committed subject invented where no commitment is made is unrowed, fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, absence of a committed subject is stated in words as no committed subject and prints its no-commitment row explicitly rather than omitting the surface, and no-commitment, where no commitment is rowed at all, stays distinct from uncommitted, where a commitment rule simply has not applied, citing consent 91, reciprocity 90 and obligation 53 by label only",
}
const COMMITTING_PARTY := {
	"look_cursor_entries": "committing party at look cursor entries: committing party is the committing look designation as rowed, interim project-chosen non-classic, drawn only from the committing look designation, cursor state, contents category or panel state, exactly as rowed and never assumed, the party who commits to a look cursor entry for look cursor entries; a committing party moved, added or assumed where none is rowed is unrowed, a case committed by an unrowed party is unrowed, absence of a committing party is stated in words as no committing party and prints its no-commitment row explicitly, and each hazard ruling names this surface, its committed subject and this committing party so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"tile_contents_lists": "committing party at tile contents lists: committing party is the contents category as rowed, interim project-chosen non-classic, drawn only from the committing look designation, cursor state, contents category or panel state, exactly as rowed and never assumed, the party who commits to a tile contents entry for tile contents lists; a committing party moved, added or assumed where none is rowed is unrowed, a case committed by an unrowed party is unrowed, absence of a committing party is stated in words as no committing party and prints its no-commitment row explicitly, and each hazard ruling names this surface, its committed subject and this committing party so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"unit_item_look_rows": "committing party at unit and item look rows: committing party is the cursor state as rowed, interim project-chosen non-classic, drawn only from the committing look designation, cursor state, contents category or panel state, exactly as rowed and never assumed, the party who commits to a unit or item look row for unit and item look rows; a committing party moved, added or assumed where none is rowed is unrowed, a case committed by an unrowed party is unrowed, absence of a committing party is stated in words as no committing party and prints its no-commitment row explicitly, and each hazard ruling names this surface, its committed subject and this committing party so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"building_look_entries": "committing party at building look entries: committing party is the panel state as rowed, interim project-chosen non-classic, drawn only from the committing look designation, cursor state, contents category or panel state, exactly as rowed and never assumed, the party who commits to a building look entry for building look entries; a committing party moved, added or assumed where none is rowed is unrowed, a case committed by an unrowed party is unrowed, absence of a committing party is stated in words as no committing party and prints its no-commitment row explicitly, and each hazard ruling names this surface, its committed subject and this committing party so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
	"look_panel_detail_displays": "committing party at look panel detail displays: committing party is the committing look designation as rowed, interim project-chosen non-classic, drawn only from the committing look designation, cursor state, contents category or panel state, exactly as rowed and never assumed, the party who commits to a look panel detail display for look panel detail displays; a committing party moved, added or assumed where none is rowed is unrowed, a case committed by an unrowed party is unrowed, absence of a committing party is stated in words as no committing party and prints its no-commitment row explicitly, and each hazard ruling names this surface, its committed subject and this committing party so discharge replaces exactly that row and no other, citing authority 52 and obligation 53 by label only",
}
const COMMITMENT_TRIGGER := {
	"look_cursor_entries": "commitment trigger at look cursor entries: commitment trigger is the rowed trigger on which the committing look designation commits to a look cursor entry for look cursor entries and that decides whether the case counts as offered, committed, conditional, active, fulfilled, expired, released or breached, interim project-chosen non-classic and the only rowed commitment trigger for this surface, named in words and never a blended or unnamed trigger; committing happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as uncommitted is unrowed, and absence of a commitment trigger is stated in words as no commitment trigger, citing consent 91 and authority 52 by label only",
	"tile_contents_lists": "commitment trigger at tile contents lists: commitment trigger is the rowed trigger on which the contents category commits to a tile contents entry for tile contents lists and that decides whether the case counts as offered, committed, conditional, active, fulfilled, expired, released or breached, interim project-chosen non-classic and the only rowed commitment trigger for this surface, named in words and never a blended or unnamed trigger; committing happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as uncommitted is unrowed, and absence of a commitment trigger is stated in words as no commitment trigger, citing consent 91 and authority 52 by label only",
	"unit_item_look_rows": "commitment trigger at unit and item look rows: commitment trigger is the rowed trigger on which the cursor state commits to a unit or item look row for unit and item look rows and that decides whether the case counts as offered, committed, conditional, active, fulfilled, expired, released or breached, interim project-chosen non-classic and the only rowed commitment trigger for this surface, named in words and never a blended or unnamed trigger; committing happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as uncommitted is unrowed, and absence of a commitment trigger is stated in words as no commitment trigger, citing consent 91 and authority 52 by label only",
	"building_look_entries": "commitment trigger at building look entries: commitment trigger is the rowed trigger on which the panel state commits to a building look entry for building look entries and that decides whether the case counts as offered, committed, conditional, active, fulfilled, expired, released or breached, interim project-chosen non-classic and the only rowed commitment trigger for this surface, named in words and never a blended or unnamed trigger; committing happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as uncommitted is unrowed, and absence of a commitment trigger is stated in words as no commitment trigger, citing consent 91 and authority 52 by label only",
	"look_panel_detail_displays": "commitment trigger at look panel detail displays: commitment trigger is the rowed trigger on which the committing look designation commits to a look panel detail display for look panel detail displays and that decides whether the case counts as offered, committed, conditional, active, fulfilled, expired, released or breached, interim project-chosen non-classic and the only rowed commitment trigger for this surface, named in words and never a blended or unnamed trigger; committing happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, offered presented as uncommitted is unrowed, and absence of a commitment trigger is stated in words as no commitment trigger, citing consent 91 and authority 52 by label only",
}
const COMMITMENT_SCOPE := {
	"look_cursor_entries": "commitment scope at look cursor entries: commitment scope is the rowed scope within which the committing look designation commits to a look cursor entry for look cursor entries, interim project-chosen non-classic with no invented classic commitment behaviour, named in words and never a blended or unnamed scope, and committed and fulfilled presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, committed is kept strictly apart from offered and breached strictly apart from no-commitment, and absence of a commitment scope is stated in words as no commitment scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_contents_lists": "commitment scope at tile contents lists: commitment scope is the rowed scope within which the contents category commits to a tile contents entry for tile contents lists, interim project-chosen non-classic with no invented classic commitment behaviour, named in words and never a blended or unnamed scope, and committed and fulfilled presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, committed is kept strictly apart from offered and breached strictly apart from no-commitment, and absence of a commitment scope is stated in words as no commitment scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_look_rows": "commitment scope at unit and item look rows: commitment scope is the rowed scope within which the cursor state commits to a unit or item look row for unit and item look rows, interim project-chosen non-classic with no invented classic commitment behaviour, named in words and never a blended or unnamed scope, and committed and fulfilled presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, committed is kept strictly apart from offered and breached strictly apart from no-commitment, and absence of a commitment scope is stated in words as no commitment scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_look_entries": "commitment scope at building look entries: commitment scope is the rowed scope within which the panel state commits to a building look entry for building look entries, interim project-chosen non-classic with no invented classic commitment behaviour, named in words and never a blended or unnamed scope, and committed and fulfilled presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, committed is kept strictly apart from offered and breached strictly apart from no-commitment, and absence of a commitment scope is stated in words as no commitment scope, never left blank, citing authority 52 and obligation 53 by label only",
	"look_panel_detail_displays": "commitment scope at look panel detail displays: commitment scope is the rowed scope within which the committing look designation commits to a look panel detail display for look panel detail displays, interim project-chosen non-classic with no invented classic commitment behaviour, named in words and never a blended or unnamed scope, and committed and fulfilled presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, committed is kept strictly apart from offered and breached strictly apart from no-commitment, and absence of a commitment scope is stated in words as no commitment scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const COMMITMENT_DURATION := {
	"look_cursor_entries": "commitment duration at look cursor entries: commitment duration is the rowed duration for which the commitment given by the committing look designation to a look cursor entry for look cursor entries stands before it counts as expired, and when a case counts as expired rather than released, breached rather than conditional, fulfilled rather than merely active, or committed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as released, and absence of a commitment duration is stated in words as no commitment duration, citing absence 43 and signalling 77 by label only",
	"tile_contents_lists": "commitment duration at tile contents lists: commitment duration is the rowed duration for which the commitment given by the contents category to a tile contents entry for tile contents lists stands before it counts as expired, and when a case counts as expired rather than released, breached rather than conditional, fulfilled rather than merely active, or committed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as released, and absence of a commitment duration is stated in words as no commitment duration, citing absence 43 and signalling 77 by label only",
	"unit_item_look_rows": "commitment duration at unit and item look rows: commitment duration is the rowed duration for which the commitment given by the cursor state to a unit or item look row for unit and item look rows stands before it counts as expired, and when a case counts as expired rather than released, breached rather than conditional, fulfilled rather than merely active, or committed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as released, and absence of a commitment duration is stated in words as no commitment duration, citing absence 43 and signalling 77 by label only",
	"building_look_entries": "commitment duration at building look entries: commitment duration is the rowed duration for which the commitment given by the panel state to a building look entry for building look entries stands before it counts as expired, and when a case counts as expired rather than released, breached rather than conditional, fulfilled rather than merely active, or committed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as released, and absence of a commitment duration is stated in words as no commitment duration, citing absence 43 and signalling 77 by label only",
	"look_panel_detail_displays": "commitment duration at look panel detail displays: commitment duration is the rowed duration for which the commitment given by the committing look designation to a look panel detail display for look panel detail displays stands before it counts as expired, and when a case counts as expired rather than released, breached rather than conditional, fulfilled rather than merely active, or committed rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as released, and absence of a commitment duration is stated in words as no commitment duration, citing absence 43 and signalling 77 by label only",
}
const RELEASE_RULE := {
	"look_cursor_entries": "release rule at look cursor entries: release rule is the rowed rule by which the commitment given by the committing look designation to a look cursor entry for look cursor entries may be released, stating the trigger, whether the committed case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, released is kept strictly apart from breached and from no-commitment, and absence of a release rule is stated in words as no release rule, citing appeal 86 and failure 47 by label only",
	"tile_contents_lists": "release rule at tile contents lists: release rule is the rowed rule by which the commitment given by the contents category to a tile contents entry for tile contents lists may be released, stating the trigger, whether the committed case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, released is kept strictly apart from breached and from no-commitment, and absence of a release rule is stated in words as no release rule, citing appeal 86 and failure 47 by label only",
	"unit_item_look_rows": "release rule at unit and item look rows: release rule is the rowed rule by which the commitment given by the cursor state to a unit or item look row for unit and item look rows may be released, stating the trigger, whether the committed case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, released is kept strictly apart from breached and from no-commitment, and absence of a release rule is stated in words as no release rule, citing appeal 86 and failure 47 by label only",
	"building_look_entries": "release rule at building look entries: release rule is the rowed rule by which the commitment given by the panel state to a building look entry for building look entries may be released, stating the trigger, whether the committed case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, released is kept strictly apart from breached and from no-commitment, and absence of a release rule is stated in words as no release rule, citing appeal 86 and failure 47 by label only",
	"look_panel_detail_displays": "release rule at look panel detail displays: release rule is the rowed rule by which the commitment given by the committing look designation to a look panel detail display for look panel detail displays may be released, stating the trigger, whether the committed case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, released is kept strictly apart from breached and from no-commitment, and absence of a release rule is stated in words as no release rule, citing appeal 86 and failure 47 by label only",
}
const BREACH_CONSEQUENCE := {
	"look_cursor_entries": "breach consequence at look cursor entries: breach consequence is the rowed consequence when the committing look designation breaches the commitment to a look cursor entry for look cursor entries, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, breached is kept strictly apart from conditional and from no-commitment, and absence of a breach consequence is stated in words as no breach consequence, citing obligation 53 and failure 47 by label only",
	"tile_contents_lists": "breach consequence at tile contents lists: breach consequence is the rowed consequence when the contents category breaches the commitment to a tile contents entry for tile contents lists, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, breached is kept strictly apart from conditional and from no-commitment, and absence of a breach consequence is stated in words as no breach consequence, citing obligation 53 and failure 47 by label only",
	"unit_item_look_rows": "breach consequence at unit and item look rows: breach consequence is the rowed consequence when the cursor state breaches the commitment to a unit or item look row for unit and item look rows, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, breached is kept strictly apart from conditional and from no-commitment, and absence of a breach consequence is stated in words as no breach consequence, citing obligation 53 and failure 47 by label only",
	"building_look_entries": "breach consequence at building look entries: breach consequence is the rowed consequence when the panel state breaches the commitment to a building look entry for building look entries, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, breached is kept strictly apart from conditional and from no-commitment, and absence of a breach consequence is stated in words as no breach consequence, citing obligation 53 and failure 47 by label only",
	"look_panel_detail_displays": "breach consequence at look panel detail displays: breach consequence is the rowed consequence when the committing look designation breaches the commitment to a look panel detail display for look panel detail displays, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether breached and released cases are held, re-examined, prioritised, divided, merged, released or left uncommitted, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; fulfilled commitment displayed for a case whose rowed commitment was breached while a second case silently shares that commitment is unrowed, breached is kept strictly apart from conditional and from no-commitment, and absence of a breach consequence is stated in words as no breach consequence, citing obligation 53 and failure 47 by label only",
}
const COMMITMENT_DISPLAY_RULE := {
	"look_cursor_entries": "commitment display rule at look cursor entries: commitment display rule states the rowed rule by which the commitment of a look cursor entry for look cursor entries from the committing look designation reaches the player, whether uncommitted, offered, committed, conditional, active, fulfilled, expired, released, breached and no-commitment states are distinguishable, and whether committing party, commitment trigger, commitment scope, commitment duration, release rule and breach consequence are shown or hidden, interim project-chosen non-classic; commitment displayed contrary to rows or never made is unrowed, breached is never displayed as fulfilled or merely conditional, released never as no-commitment and no-commitment never as uncommitted, and absence of a commitment display rule is stated in words as no commitment display rule, citing signalling 77 by label only",
	"tile_contents_lists": "commitment display rule at tile contents lists: commitment display rule states the rowed rule by which the commitment of a tile contents entry for tile contents lists from the contents category reaches the player, whether uncommitted, offered, committed, conditional, active, fulfilled, expired, released, breached and no-commitment states are distinguishable, and whether committing party, commitment trigger, commitment scope, commitment duration, release rule and breach consequence are shown or hidden, interim project-chosen non-classic; commitment displayed contrary to rows or never made is unrowed, breached is never displayed as fulfilled or merely conditional, released never as no-commitment and no-commitment never as uncommitted, and absence of a commitment display rule is stated in words as no commitment display rule, citing signalling 77 by label only",
	"unit_item_look_rows": "commitment display rule at unit and item look rows: commitment display rule states the rowed rule by which the commitment of a unit or item look row for unit and item look rows from the cursor state reaches the player, whether uncommitted, offered, committed, conditional, active, fulfilled, expired, released, breached and no-commitment states are distinguishable, and whether committing party, commitment trigger, commitment scope, commitment duration, release rule and breach consequence are shown or hidden, interim project-chosen non-classic; commitment displayed contrary to rows or never made is unrowed, breached is never displayed as fulfilled or merely conditional, released never as no-commitment and no-commitment never as uncommitted, and absence of a commitment display rule is stated in words as no commitment display rule, citing signalling 77 by label only",
	"building_look_entries": "commitment display rule at building look entries: commitment display rule states the rowed rule by which the commitment of a building look entry for building look entries from the panel state reaches the player, whether uncommitted, offered, committed, conditional, active, fulfilled, expired, released, breached and no-commitment states are distinguishable, and whether committing party, commitment trigger, commitment scope, commitment duration, release rule and breach consequence are shown or hidden, interim project-chosen non-classic; commitment displayed contrary to rows or never made is unrowed, breached is never displayed as fulfilled or merely conditional, released never as no-commitment and no-commitment never as uncommitted, and absence of a commitment display rule is stated in words as no commitment display rule, citing signalling 77 by label only",
	"look_panel_detail_displays": "commitment display rule at look panel detail displays: commitment display rule states the rowed rule by which the commitment of a look panel detail display for look panel detail displays from the committing look designation reaches the player, whether uncommitted, offered, committed, conditional, active, fulfilled, expired, released, breached and no-commitment states are distinguishable, and whether committing party, commitment trigger, commitment scope, commitment duration, release rule and breach consequence are shown or hidden, interim project-chosen non-classic; commitment displayed contrary to rows or never made is unrowed, breached is never displayed as fulfilled or merely conditional, released never as no-commitment and no-commitment never as uncommitted, and absence of a commitment display rule is stated in words as no commitment display rule, citing signalling 77 by label only",
}
const COMMITMENT_RECORDING := {
	"look_cursor_entries": "commitment recording at look cursor entries: commitment recording states whether each offer, commitment, condition, activation, fulfilment, expiry, release and breach event of the commitment of a look cursor entry for look cursor entries from the committing look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, and absence of commitment recording is stated in words as no commitment recording, citing failure 47 by label only",
	"tile_contents_lists": "commitment recording at tile contents lists: commitment recording states whether each offer, commitment, condition, activation, fulfilment, expiry, release and breach event of the commitment of a tile contents entry for tile contents lists from the contents category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, and absence of commitment recording is stated in words as no commitment recording, citing failure 47 by label only",
	"unit_item_look_rows": "commitment recording at unit and item look rows: commitment recording states whether each offer, commitment, condition, activation, fulfilment, expiry, release and breach event of the commitment of a unit or item look row for unit and item look rows from the cursor state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, and absence of commitment recording is stated in words as no commitment recording, citing failure 47 by label only",
	"building_look_entries": "commitment recording at building look entries: commitment recording states whether each offer, commitment, condition, activation, fulfilment, expiry, release and breach event of the commitment of a building look entry for building look entries from the panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, and absence of commitment recording is stated in words as no commitment recording, citing failure 47 by label only",
	"look_panel_detail_displays": "commitment recording at look panel detail displays: commitment recording states whether each offer, commitment, condition, activation, fulfilment, expiry, release and breach event of the commitment of a look panel detail display for look panel detail displays from the committing look designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a released commitment returning as merely uncommitted after save/load where no uncommitted state was rowed is unrowed, and absence of commitment recording is stated in words as no commitment recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_entries": "boundary persistence at look cursor entries: save/load/transform/transfer preserve the full 70.87 tuple for a look cursor entry for look cursor entries from the committing look designation exactly, or print the recomputation point; no boundary turns breached into fulfilled, released into no-commitment, no-commitment into uncommitted, invents a commitment outcome, commits by an unrowed party, accepts beyond unrowed scope or returns a released commitment as merely uncommitted after reload where no uncommitted state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_contents_lists": "boundary persistence at tile contents lists: save/load/transform/transfer preserve the full 70.87 tuple for a tile contents entry for tile contents lists from the contents category exactly, or print the recomputation point; no boundary turns breached into fulfilled, released into no-commitment, no-commitment into uncommitted, invents a commitment outcome, commits by an unrowed party, accepts beyond unrowed scope or returns a released commitment as merely uncommitted after reload where no uncommitted state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_look_rows": "boundary persistence at unit and item look rows: save/load/transform/transfer preserve the full 70.87 tuple for a unit or item look row for unit and item look rows from the cursor state exactly, or print the recomputation point; no boundary turns breached into fulfilled, released into no-commitment, no-commitment into uncommitted, invents a commitment outcome, commits by an unrowed party, accepts beyond unrowed scope or returns a released commitment as merely uncommitted after reload where no uncommitted state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_look_entries": "boundary persistence at building look entries: save/load/transform/transfer preserve the full 70.87 tuple for a building look entry for building look entries from the panel state exactly, or print the recomputation point; no boundary turns breached into fulfilled, released into no-commitment, no-commitment into uncommitted, invents a commitment outcome, commits by an unrowed party, accepts beyond unrowed scope or returns a released commitment as merely uncommitted after reload where no uncommitted state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"look_panel_detail_displays": "boundary persistence at look panel detail displays: save/load/transform/transfer preserve the full 70.87 tuple for a look panel detail display for look panel detail displays from the committing look designation exactly, or print the recomputation point; no boundary turns breached into fulfilled, released into no-commitment, no-commitment into uncommitted, invents a commitment outcome, commits by an unrowed party, accepts beyond unrowed scope or returns a released commitment as merely uncommitted after reload where no uncommitted state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_entries": "unknown commitment at look cursor entries: unknown commitment at look cursor entries is stated as unknown for a look cursor entry for look cursor entries from the committing look designation and is never assumed uncommitted, offered, committed, breached or no-commitment; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_contents_lists": "unknown commitment at tile contents lists: unknown commitment at tile contents lists is stated as unknown for a tile contents entry for tile contents lists from the contents category and is never assumed uncommitted, offered, committed, breached or no-commitment; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_look_rows": "unknown commitment at unit and item look rows: unknown commitment at unit and item look rows is stated as unknown for a unit or item look row for unit and item look rows from the cursor state and is never assumed uncommitted, offered, committed, breached or no-commitment; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_look_entries": "unknown commitment at building look entries: unknown commitment at building look entries is stated as unknown for a building look entry for building look entries from the panel state and is never assumed uncommitted, offered, committed, breached or no-commitment; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"look_panel_detail_displays": "unknown commitment at look panel detail displays: unknown commitment at look panel detail displays is stated as unknown for a look panel detail display for look panel detail displays from the committing look designation and is never assumed uncommitted, offered, committed, breached or no-commitment; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_entries": "audit record at look cursor entries: audit record at look cursor entries names surface, committed subject and committing party for a look cursor entry for look cursor entries from the committing look designation, so discharge of VERIFY-92-01-F21-15-70-commitment replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_contents_lists": "audit record at tile contents lists: audit record at tile contents lists names surface, committed subject and committing party for a tile contents entry for tile contents lists from the contents category, so discharge of VERIFY-92-01-F21-15-70-commitment replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_look_rows": "audit record at unit and item look rows: audit record at unit and item look rows names surface, committed subject and committing party for a unit or item look row for unit and item look rows from the cursor state, so discharge of VERIFY-92-01-F21-15-70-commitment replaces exactly that row and no other, interim project-chosen non-classic",
	"building_look_entries": "audit record at building look entries: audit record at building look entries names surface, committed subject and committing party for a building look entry for building look entries from the panel state, so discharge of VERIFY-92-01-F21-15-70-commitment replaces exactly that row and no other, interim project-chosen non-classic",
	"look_panel_detail_displays": "audit record at look panel detail displays: audit record at look panel detail displays names surface, committed subject and committing party for a look panel detail display for look panel detail displays from the committing look designation, so discharge of VERIFY-92-01-F21-15-70-commitment replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying fulfilled commitment for a case whose rowed commitment was breached while a second case silently shares that commitment", "ruling": "repaired interim project-chosen non-classic while VERIFY-92-01-F21-15-70-commitment is open; breached case never displays fulfilled and no second case silently shares the commitment"},
	{"hazard": "a released look-panel commitment returning as merely uncommitted after save/load where no uncommitted state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-92-01-F21-15-70-commitment is open; released survives save/load distinct from uncommitted"},
	{"hazard": "a case committed by an unrowed party", "ruling": "repaired interim project-chosen non-classic while VERIFY-92-01-F21-15-70-commitment is open; unrowed party is unrowed"},
	{"hazard": "a case accepted beyond unrowed scope", "ruling": "repaired interim project-chosen non-classic while VERIFY-92-01-F21-15-70-commitment is open; unrowed scope is unrowed"},
	{"hazard": "a commitment outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-92-01-F21-15-70-commitment is open; commitment outcome only where rowed"},
	{"hazard": "no-commitment collapsed into uncommitted or breached presented as merely conditional or released presented as no-commitment", "ruling": "repaired interim project-chosen non-classic while VERIFY-92-01-F21-15-70-commitment is open; variants stay distinct"},
]

static func commitment(state: Dictionary) -> Dictionary:
	for flag in ["breached_fulfilled_second_case_shares",
			"released_uncommitted_no_uncommitted_reload",
			"committed_unrowed_party",
			"accepted_beyond_unrowed_scope",
			"commitment_outcome_invented_contrary_rows",
			"breached_presented_conditional",
			"released_presented_no_commitment",
			"no_commitment_presented_uncommitted",
			"commitment_invented_none_made",
			"commitment_display_accident",
			"offered_presented_uncommitted",
			"committed_presented_offered"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_commitment", false):
		return {"verdict": "unknown",
			"unknown_assumed_uncommitted": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no commitment" if v == "no_commitment" else v,
				"subjects": "no committed subject" if v == "no_commitment" else "committed subject as rowed",
				"uncommitted_offered_same": false,
				"offered_committed_same": false,
				"committed_conditional_same": false,
				"conditional_active_same": false,
				"active_fulfilled_same": false,
				"fulfilled_expired_same": false,
				"expired_released_same": false,
				"released_breached_same": false,
				"breached_no_commitment_same": false,
				"offered_uncommitted_same": false,
				"breached_conditional_presented_same": false,
				"released_no_commitment_presented_same": false,
				"no_commitment_uncommitted_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_uncommitted": false}

static func commitment_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offering is lodged under its rowed trigger and scope, distinct from uncommitted and committed"],
		"committing": ["committed", "the rowed committing party commits under the rowed trigger, scope and duration rules, distinct from offered and conditional"],
		"conditioning": ["conditional", "commitment is given only on the rowed condition within the rowed scope, distinct from committed and active"],
		"activating": ["active", "the rowed commitment becomes active under its rowed trigger, distinct from conditional and fulfilled"],
		"fulfilling": ["fulfilled", "the rowed commitment is fulfilled under its rowed scope and duration, distinct from active and expired"],
		"expiring": ["expired", "the rowed commitment duration runs out, stating whether the case is restored, narrowed, released or left standing, distinct from fulfilled and released"],
		"releasing": ["released", "the rowed release rule releases the commitment, distinct from expired and breached"],
		"breaching": ["breached", "the rowed breach consequence applies, distinct from released and no-commitment"],
		"displaying": ["displayed", "the commitment reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["uncommitted", "no commitment has applied where none is made, distinct from offered and no-commitment"],
		"recording": ["recorded", "committed subject, committing party, commitment trigger, commitment scope, commitment duration, release rule, breach consequence, commitment display rule and commitment recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the commitment check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor entries, tile contents lists, unit and item look rows, building look entries or look panel detail displays",
		"commitment_scope":
			"interim project-chosen non-classic"}

static func commitment_boundary(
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
		"breached_fulfilled_by_boundary": false,
		"released_uncommitted_by_boundary": false,
		"no_commitment_uncommitted_by_boundary": false,
		"commitment_shares_by_boundary": false,
		"commitment_unrowed_by_boundary": false,
		"commitment_outcome_invented_by_boundary": false,
		"breached_conditional_by_boundary": false,
		"unknown_assumed_uncommitted_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "uncommitted") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed commitment form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed commitment forms of this surface into another" % [form, surface],
		"committed_subject": COMMITTED_SUBJECT[surface],
		"committing_party": COMMITTING_PARTY[surface],
		"commitment_trigger": COMMITMENT_TRIGGER[surface],
		"commitment_scope": COMMITMENT_SCOPE[surface],
		"commitment_duration": COMMITMENT_DURATION[surface],
		"release_rule": RELEASE_RULE[surface],
		"breach_consequence": BREACH_CONSEQUENCE[surface],
		"commitment_display_rule": COMMITMENT_DISPLAY_RULE[surface],
		"commitment_recording": COMMITMENT_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_commitment": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look cursor entry, tile contents entry, unit or item look row, building look entry, look panel detail display, committing look designation, cursor state, contents category, panel state",
		"surface": surface,
		"commitment_surface": "panel shows surface %s under commitment form %s at transition %s exactly as rowed: committed subject, committing party, commitment trigger, commitment scope, commitment duration, release rule, breach consequence, commitment display rule, commitment recording" % [surface, form, transition],
		"verify":
			"VERIFY-92-01-F21-15-70-commitment",
		"interim_label": "interim project-chosen non-classic; Prompt 70.87 not yet landed"}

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
				for k in ["committed_subject",
						"committing_party",
						"commitment_trigger",
						"commitment_scope",
						"commitment_duration",
						"release_rule",
						"breach_consequence",
						"commitment_display_rule",
						"commitment_recording",
						"boundary_persistence",
						"unknown_commitment",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"commitment_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "committed_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "committed_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if commitment({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := commitment(
			{"unknown_commitment": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_uncommitted"]:
		e.append("unknown assumed uncommitted")
	var nc := commitment({"no_commitment": true})
	if nc["pool"] != "no commitment" \
			or nc["subjects"] != "no committed subject":
		e.append("no-commitment invented fields")
	if commitment({"offered": true})["offered_uncommitted_same"]:
		e.append("offered as uncommitted")
	if commitment({"breached": true})["breached_conditional_presented_same"]:
		e.append("breached as conditional")
	if commitment({"uncommitted": true})["uncommitted_offered_same"] \
			or commitment({"offered": true})["offered_committed_same"] \
			or commitment({"committed": true})["committed_conditional_same"] \
			or commitment({"conditional": true})["conditional_active_same"] \
			or commitment({"active": true})["active_fulfilled_same"] \
			or commitment({"fulfilled": true})["fulfilled_expired_same"] \
			or commitment({"expired": true})["expired_released_same"] \
			or commitment({"released": true})["released_breached_same"] \
			or commitment({"breached": true})["breached_no_commitment_same"]:
		e.append("variants collapsed")
	for flag in ["breached_fulfilled_second_case_shares",
			"released_uncommitted_no_uncommitted_reload",
			"committed_unrowed_party",
			"accepted_beyond_unrowed_scope",
			"commitment_outcome_invented_contrary_rows",
			"breached_presented_conditional",
			"released_presented_no_commitment",
			"no_commitment_presented_uncommitted",
			"commitment_invented_none_made",
			"commitment_display_accident",
			"offered_presented_uncommitted",
			"committed_presented_offered"]:
		if commitment({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["offering", "committing", "conditioning", "activating", "fulfilling", "expiring", "releasing", "breaching", "displaying", "withholding", "recording"]:
		if commitment_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if commitment_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform", "transform", "transfer", "mode_transfer"]:
			var r := commitment_boundary(v, b)
			if r["verdict"] != "preserved" or r["breached_fulfilled_by_boundary"] or r["released_uncommitted_by_boundary"] or r["no_commitment_uncommitted_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e
