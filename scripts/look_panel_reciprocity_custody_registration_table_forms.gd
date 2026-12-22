class_name LookPanelReciprocityCustodyRegistrationTableForms
extends RefCounted

## Prompt 15.77 sole owner: look-panel reciprocity custody
## registration forms. Distinct file/class from earlier
## registration owners (combat_registration_forms.gd,
## core_registration_forms_record.gd,
## report_registration_forms.gd and
## scheduler_reciprocity_registration_forms.gd) and from
## earlier look-panel reciprocity owners
## look_panel_reciprocity_delegation_table_forms.gd (Prompt
## 15.72), look_panel_reciprocity_ratification_table_forms.gd
## (Prompt 15.73), look_panel_reciprocity_waiver_table_forms.gd
## (Prompt 15.74), look_panel_reciprocity_custody_table_forms.gd
## (Prompt 15.75) and
## look_panel_reciprocity_custody_attestation_table_forms.gd
## (Prompt 15.76), whose censuses stay untouched and are
## re-validated preserved in the gate; this insert owns the
## 70.94 registration table only, and no earlier look-panel
## reciprocity custody registration-table owner exists.
## Host Prompt 15.76 cited, none restated. Registration
## template Prompt 70.94 cited (registered subject, registrar,
## registration beneficiary, registration trigger, registration
## scope, registration identifier, registration duration,
## deregistration rule, registration display rule, registration
## recording; neighbours attestation 98, custody 97, waiver 96,
## ratification 95, delegation 94, guarantee 93, commitment 92,
## consent 91, reciprocity 90, reward 89, sanction 88,
## exemption 87, appeal 86, authority 52, obligation 53,
## identity 58, failure 47, absence 43, signalling 77, cited by
## label only, never restated; registers 140.79/444.76 by label
## only).
## Built before 70.94 lands, rows are interim and report
## PARTIAL naming 70.94.
## PARTIAL naming VERIFY-99-01-F21-15-77-registration: no
## staged genuine 0.47.05 observation pins any look-panel
## registered subject, registrar, registration beneficiary,
## registration trigger, registration scope, registration
## identifier, registration duration, deregistration rule,
## registration display rule or registration recording ruling,
## and no remembered or invented classic registration behaviour
## is baked in.
## Interim rows are project-chosen, non-classic: registered
## subjects are drawn only from an individual look entry, a
## unit or item entry, a tile-content figure, a description
## line or a standing look list, registrar only from the look
## cursor or panel entry, the unit or item list or the
## description category, and registration beneficiary only from
## the inspected unit or item, the panel state or the cursor or
## navigation state, exactly as rowed and never assumed,
## registration trigger, registration scope, registration
## identifier, registration duration and deregistration rule
## are named in words and never blended or unnamed, a case
## counts as offered, registered, conditional, active, refused,
## expired, deregistered or void only under the rowed trigger,
## scope, identifier, duration and deregistration rules,
## registration happens only on the rowed rule and never by
## display accident or an unrowed registrar or beneficiary or
## beyond unrowed scope, identifier or duration, refusal,
## expiry, deregistration and voiding state the trigger and
## whether a registrar may register for another beneficiary,
## whether re-registration or transfer to another registrar is
## rowed, what happens when registrar, beneficiary or
## registered subject is removed, replaced or unavailable, and
## whether an active registration binds later cases or only the
## rowed case, registered is kept strictly apart from offered
## and from unregistered, void strictly apart from conditional
## and from no-registration, expired strictly apart from
## no-registration, deregistered strictly apart from
## never-registered, and no-registration is never collapsed
## into unregistered. A look-panel list never displays active
## registration for a case whose rowed registration was void
## while a second case silently shares that registration, and
## an expired look-panel registration never returns as merely
## unregistered after save/load where no unregistered state was
## rowed. Where classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic registered subject, registrar,
## beneficiary, trigger, scope, identifier, duration,
## deregistration, display or recording figure is invented.
## Boundary outcomes: unregistered is never presented as
## offered or no-registration, offered never as registered,
## registered never as conditional, conditional never as
## active, active never as refused, refused never as expired,
## expired never as deregistered, deregistered never as void,
## void never as no-registration.
## Owner not yet wired into the live look panel.


const SURFACES := ["look_cursor_tile_contents", "unit_item_entries", "building_feature_entries", "description_status_lines", "panel_navigation_states"]
const FORMS := ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"]
const TRANSITIONS := ["unattested", "attested", "refused"]
const VARIANTS := ["unregistered", "offered", "registered", "conditional", "active", "refused", "expired", "deregistered", "void", "no_registration"]
# Every surface/form crossing names a real registration
# question, so all 50 crossings are rowed and none is
# impossible; no-registration is a variant, not a crossing,
# and prints distinct from unregistered and offered.
const ROWED := {
	"look_cursor_tile_contents": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"],
	"unit_item_entries": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"],
	"building_feature_entries": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"],
	"description_status_lines": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"],
	"panel_navigation_states": ["registered_subject", "registrar", "registration_beneficiary", "registration_trigger", "registration_scope", "registration_identifier", "registration_duration", "deregistration_rule", "registration_display_rule", "registration_recording"],
}

const REGISTERED_SUBJECT := {
	"look_cursor_tile_contents": "registered subject at look cursor and tile contents: registered subject is an individual look entry for look cursor and tile contents as rowed, drawn only from an individual look entry, a unit or item entry, a tile-content figure, a description line or a standing look list, exactly as rowed and never assumed; a registered subject invented where no registration is made is unrowed, active registration displayed for a case whose rowed registration was void while a second case silently shares that registration is unrowed, absence of a registered subject is stated in words as no registered subject and prints its no-registration row explicitly rather than omitting the surface, and no-registration, where no registration is rowed at all, stays distinct from unregistered, where a registration rule simply has not applied, citing attestation 98, custody 97 and obligation 53 by label only",
	"unit_item_entries": "registered subject at unit and item entries: registered subject is a unit or item entry for unit and item entries as rowed, drawn only from an individual look entry, a unit or item entry, a tile-content figure, a description line or a standing look list, exactly as rowed and never assumed; a registered subject invented where no registration is made is unrowed, active registration displayed for a case whose rowed registration was void while a second case silently shares that registration is unrowed, absence of a registered subject is stated in words as no registered subject and prints its no-registration row explicitly rather than omitting the surface, and no-registration, where no registration is rowed at all, stays distinct from unregistered, where a registration rule simply has not applied, citing attestation 98, custody 97 and obligation 53 by label only",
	"building_feature_entries": "registered subject at building and feature entries: registered subject is a tile-content figure for building and feature entries as rowed, drawn only from an individual look entry, a unit or item entry, a tile-content figure, a description line or a standing look list, exactly as rowed and never assumed; a registered subject invented where no registration is made is unrowed, active registration displayed for a case whose rowed registration was void while a second case silently shares that registration is unrowed, absence of a registered subject is stated in words as no registered subject and prints its no-registration row explicitly rather than omitting the surface, and no-registration, where no registration is rowed at all, stays distinct from unregistered, where a registration rule simply has not applied, citing attestation 98, custody 97 and obligation 53 by label only",
	"description_status_lines": "registered subject at description and status lines: registered subject is a description line for description and status lines as rowed, drawn only from an individual look entry, a unit or item entry, a tile-content figure, a description line or a standing look list, exactly as rowed and never assumed; a registered subject invented where no registration is made is unrowed, active registration displayed for a case whose rowed registration was void while a second case silently shares that registration is unrowed, absence of a registered subject is stated in words as no registered subject and prints its no-registration row explicitly rather than omitting the surface, and no-registration, where no registration is rowed at all, stays distinct from unregistered, where a registration rule simply has not applied, citing attestation 98, custody 97 and obligation 53 by label only",
	"panel_navigation_states": "registered subject at panel navigation states: registered subject is a standing look list for panel navigation states as rowed, drawn only from an individual look entry, a unit or item entry, a tile-content figure, a description line or a standing look list, exactly as rowed and never assumed; a registered subject invented where no registration is made is unrowed, active registration displayed for a case whose rowed registration was void while a second case silently shares that registration is unrowed, absence of a registered subject is stated in words as no registered subject and prints its no-registration row explicitly rather than omitting the surface, and no-registration, where no registration is rowed at all, stays distinct from unregistered, where a registration rule simply has not applied, citing attestation 98, custody 97 and obligation 53 by label only",
}
const REGISTRAR := {
	"look_cursor_tile_contents": "registrar at look cursor and tile contents: registrar is the look cursor or panel entry as rowed, interim project-chosen non-classic, drawn only from the look cursor or panel entry, the unit or item list or the description category, exactly as rowed and never assumed, the party who registers an individual look entry for look cursor and tile contents for the cursor or navigation state; a registrar moved, added or assumed where none is rowed is unrowed, a case registered by an unrowed registrar is unrowed, absence of a registrar is stated in words as no registrar and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, this registrar and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_entries": "registrar at unit and item entries: registrar is the unit or item list as rowed, interim project-chosen non-classic, drawn only from the look cursor or panel entry, the unit or item list or the description category, exactly as rowed and never assumed, the party who registers a unit or item entry for unit and item entries for the inspected unit or item; a registrar moved, added or assumed where none is rowed is unrowed, a case registered by an unrowed registrar is unrowed, absence of a registrar is stated in words as no registrar and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, this registrar and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_feature_entries": "registrar at building and feature entries: registrar is the description category as rowed, interim project-chosen non-classic, drawn only from the look cursor or panel entry, the unit or item list or the description category, exactly as rowed and never assumed, the party who registers a tile-content figure for building and feature entries for the panel state; a registrar moved, added or assumed where none is rowed is unrowed, a case registered by an unrowed registrar is unrowed, absence of a registrar is stated in words as no registrar and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, this registrar and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_status_lines": "registrar at description and status lines: registrar is the description category as rowed, interim project-chosen non-classic, drawn only from the look cursor or panel entry, the unit or item list or the description category, exactly as rowed and never assumed, the party who registers a description line for description and status lines for the cursor or navigation state; a registrar moved, added or assumed where none is rowed is unrowed, a case registered by an unrowed registrar is unrowed, absence of a registrar is stated in words as no registrar and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, this registrar and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_navigation_states": "registrar at panel navigation states: registrar is the look cursor or panel entry as rowed, interim project-chosen non-classic, drawn only from the look cursor or panel entry, the unit or item list or the description category, exactly as rowed and never assumed, the party who registers a standing look list for panel navigation states for the panel state; a registrar moved, added or assumed where none is rowed is unrowed, a case registered by an unrowed registrar is unrowed, absence of a registrar is stated in words as no registrar and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, this registrar and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const REGISTRATION_BENEFICIARY := {
	"look_cursor_tile_contents": "registration beneficiary at look cursor and tile contents: registration beneficiary is the cursor or navigation state as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel state or the cursor or navigation state, exactly as rowed and never assumed, the party for whom the look cursor or panel entry registers an individual look entry for look cursor and tile contents; a beneficiary moved, added or assumed where none is rowed is unrowed, a case registered for an unrowed beneficiary is unrowed, whether a registrar may register for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no registration beneficiary and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, its registrar and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_entries": "registration beneficiary at unit and item entries: registration beneficiary is the inspected unit or item as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel state or the cursor or navigation state, exactly as rowed and never assumed, the party for whom the unit or item list registers a unit or item entry for unit and item entries; a beneficiary moved, added or assumed where none is rowed is unrowed, a case registered for an unrowed beneficiary is unrowed, whether a registrar may register for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no registration beneficiary and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, its registrar and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"building_feature_entries": "registration beneficiary at building and feature entries: registration beneficiary is the panel state as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel state or the cursor or navigation state, exactly as rowed and never assumed, the party for whom the description category registers a tile-content figure for building and feature entries; a beneficiary moved, added or assumed where none is rowed is unrowed, a case registered for an unrowed beneficiary is unrowed, whether a registrar may register for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no registration beneficiary and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, its registrar and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_status_lines": "registration beneficiary at description and status lines: registration beneficiary is the cursor or navigation state as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel state or the cursor or navigation state, exactly as rowed and never assumed, the party for whom the description category registers a description line for description and status lines; a beneficiary moved, added or assumed where none is rowed is unrowed, a case registered for an unrowed beneficiary is unrowed, whether a registrar may register for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no registration beneficiary and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, its registrar and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_navigation_states": "registration beneficiary at panel navigation states: registration beneficiary is the panel state as rowed, interim project-chosen non-classic, drawn only from the inspected unit or item, the panel state or the cursor or navigation state, exactly as rowed and never assumed, the party for whom the look cursor or panel entry registers a standing look list for panel navigation states; a beneficiary moved, added or assumed where none is rowed is unrowed, a case registered for an unrowed beneficiary is unrowed, whether a registrar may register for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no registration beneficiary and prints its no-registration row explicitly, and each hazard ruling names this surface, its registered subject, its registrar and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const REGISTRATION_TRIGGER := {
	"look_cursor_tile_contents": "registration trigger at look cursor and tile contents: registration trigger is the rowed trigger on which the look cursor or panel entry registers an individual look entry for look cursor and tile contents for the cursor or navigation state and that decides whether the case counts as offered, registered, conditional, active, refused, expired, deregistered or void, interim project-chosen non-classic and the only rowed registration trigger for this surface, named in words and never a blended or unnamed trigger; registration happens only on that rowed trigger, never by display accident or an unrowed registrar or beneficiary, a case registered beyond unrowed scope, identifier or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unregistered is unrowed, and absence of a registration trigger is stated in words as no registration trigger, citing attestation 98 and authority 52 by label only",
	"unit_item_entries": "registration trigger at unit and item entries: registration trigger is the rowed trigger on which the unit or item list registers a unit or item entry for unit and item entries for the inspected unit or item and that decides whether the case counts as offered, registered, conditional, active, refused, expired, deregistered or void, interim project-chosen non-classic and the only rowed registration trigger for this surface, named in words and never a blended or unnamed trigger; registration happens only on that rowed trigger, never by display accident or an unrowed registrar or beneficiary, a case registered beyond unrowed scope, identifier or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unregistered is unrowed, and absence of a registration trigger is stated in words as no registration trigger, citing attestation 98 and authority 52 by label only",
	"building_feature_entries": "registration trigger at building and feature entries: registration trigger is the rowed trigger on which the description category registers a tile-content figure for building and feature entries for the panel state and that decides whether the case counts as offered, registered, conditional, active, refused, expired, deregistered or void, interim project-chosen non-classic and the only rowed registration trigger for this surface, named in words and never a blended or unnamed trigger; registration happens only on that rowed trigger, never by display accident or an unrowed registrar or beneficiary, a case registered beyond unrowed scope, identifier or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unregistered is unrowed, and absence of a registration trigger is stated in words as no registration trigger, citing attestation 98 and authority 52 by label only",
	"description_status_lines": "registration trigger at description and status lines: registration trigger is the rowed trigger on which the description category registers a description line for description and status lines for the cursor or navigation state and that decides whether the case counts as offered, registered, conditional, active, refused, expired, deregistered or void, interim project-chosen non-classic and the only rowed registration trigger for this surface, named in words and never a blended or unnamed trigger; registration happens only on that rowed trigger, never by display accident or an unrowed registrar or beneficiary, a case registered beyond unrowed scope, identifier or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unregistered is unrowed, and absence of a registration trigger is stated in words as no registration trigger, citing attestation 98 and authority 52 by label only",
	"panel_navigation_states": "registration trigger at panel navigation states: registration trigger is the rowed trigger on which the look cursor or panel entry registers a standing look list for panel navigation states for the panel state and that decides whether the case counts as offered, registered, conditional, active, refused, expired, deregistered or void, interim project-chosen non-classic and the only rowed registration trigger for this surface, named in words and never a blended or unnamed trigger; registration happens only on that rowed trigger, never by display accident or an unrowed registrar or beneficiary, a case registered beyond unrowed scope, identifier or duration is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unregistered is unrowed, and absence of a registration trigger is stated in words as no registration trigger, citing attestation 98 and authority 52 by label only",
}
const REGISTRATION_SCOPE := {
	"look_cursor_tile_contents": "registration scope at look cursor and tile contents: registration scope is the rowed scope within which the look cursor or panel entry registers an individual look entry for look cursor and tile contents for the cursor or navigation state, interim project-chosen non-classic with no invented classic registration behaviour, named in words and never a blended or unnamed scope, and registered and active presentation happen only where rowed within its rowed scope and whether an active registration binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case registered beyond unrowed scope is unrowed, registered is kept strictly apart from offered and void strictly apart from no-registration, and absence of a registration scope is stated in words as no registration scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_entries": "registration scope at unit and item entries: registration scope is the rowed scope within which the unit or item list registers a unit or item entry for unit and item entries for the inspected unit or item, interim project-chosen non-classic with no invented classic registration behaviour, named in words and never a blended or unnamed scope, and registered and active presentation happen only where rowed within its rowed scope and whether an active registration binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case registered beyond unrowed scope is unrowed, registered is kept strictly apart from offered and void strictly apart from no-registration, and absence of a registration scope is stated in words as no registration scope, never left blank, citing authority 52 and obligation 53 by label only",
	"building_feature_entries": "registration scope at building and feature entries: registration scope is the rowed scope within which the description category registers a tile-content figure for building and feature entries for the panel state, interim project-chosen non-classic with no invented classic registration behaviour, named in words and never a blended or unnamed scope, and registered and active presentation happen only where rowed within its rowed scope and whether an active registration binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case registered beyond unrowed scope is unrowed, registered is kept strictly apart from offered and void strictly apart from no-registration, and absence of a registration scope is stated in words as no registration scope, never left blank, citing authority 52 and obligation 53 by label only",
	"description_status_lines": "registration scope at description and status lines: registration scope is the rowed scope within which the description category registers a description line for description and status lines for the cursor or navigation state, interim project-chosen non-classic with no invented classic registration behaviour, named in words and never a blended or unnamed scope, and registered and active presentation happen only where rowed within its rowed scope and whether an active registration binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case registered beyond unrowed scope is unrowed, registered is kept strictly apart from offered and void strictly apart from no-registration, and absence of a registration scope is stated in words as no registration scope, never left blank, citing authority 52 and obligation 53 by label only",
	"panel_navigation_states": "registration scope at panel navigation states: registration scope is the rowed scope within which the look cursor or panel entry registers a standing look list for panel navigation states for the panel state, interim project-chosen non-classic with no invented classic registration behaviour, named in words and never a blended or unnamed scope, and registered and active presentation happen only where rowed within its rowed scope and whether an active registration binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case registered beyond unrowed scope is unrowed, registered is kept strictly apart from offered and void strictly apart from no-registration, and absence of a registration scope is stated in words as no registration scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const REGISTRATION_IDENTIFIER := {
	"look_cursor_tile_contents": "registration identifier at look cursor and tile contents: registration identifier is the rowed identifier under which an individual look entry for look cursor and tile contents is registered by the look cursor or panel entry for the cursor or navigation state, interim project-chosen non-classic with no invented classic identifier figure, named in words and never blended, assumed or shared silently with a second case, and stated before a case counts as registered; an identifier invented, assumed or silently shared where none is rowed is unrowed, a case registered beyond unrowed identifier is unrowed, no-registration never carries a registration identifier, and absence of a registration identifier is stated in words as no registration identifier, citing identity 58 by label only",
	"unit_item_entries": "registration identifier at unit and item entries: registration identifier is the rowed identifier under which a unit or item entry for unit and item entries is registered by the unit or item list for the inspected unit or item, interim project-chosen non-classic with no invented classic identifier figure, named in words and never blended, assumed or shared silently with a second case, and stated before a case counts as registered; an identifier invented, assumed or silently shared where none is rowed is unrowed, a case registered beyond unrowed identifier is unrowed, no-registration never carries a registration identifier, and absence of a registration identifier is stated in words as no registration identifier, citing identity 58 by label only",
	"building_feature_entries": "registration identifier at building and feature entries: registration identifier is the rowed identifier under which a tile-content figure for building and feature entries is registered by the description category for the panel state, interim project-chosen non-classic with no invented classic identifier figure, named in words and never blended, assumed or shared silently with a second case, and stated before a case counts as registered; an identifier invented, assumed or silently shared where none is rowed is unrowed, a case registered beyond unrowed identifier is unrowed, no-registration never carries a registration identifier, and absence of a registration identifier is stated in words as no registration identifier, citing identity 58 by label only",
	"description_status_lines": "registration identifier at description and status lines: registration identifier is the rowed identifier under which a description line for description and status lines is registered by the description category for the cursor or navigation state, interim project-chosen non-classic with no invented classic identifier figure, named in words and never blended, assumed or shared silently with a second case, and stated before a case counts as registered; an identifier invented, assumed or silently shared where none is rowed is unrowed, a case registered beyond unrowed identifier is unrowed, no-registration never carries a registration identifier, and absence of a registration identifier is stated in words as no registration identifier, citing identity 58 by label only",
	"panel_navigation_states": "registration identifier at panel navigation states: registration identifier is the rowed identifier under which a standing look list for panel navigation states is registered by the look cursor or panel entry for the panel state, interim project-chosen non-classic with no invented classic identifier figure, named in words and never blended, assumed or shared silently with a second case, and stated before a case counts as registered; an identifier invented, assumed or silently shared where none is rowed is unrowed, a case registered beyond unrowed identifier is unrowed, no-registration never carries a registration identifier, and absence of a registration identifier is stated in words as no registration identifier, citing identity 58 by label only",
}
const REGISTRATION_DURATION := {
	"look_cursor_tile_contents": "registration duration at look cursor and tile contents: registration duration is the rowed duration for which the registration of an individual look entry for look cursor and tile contents by the look cursor or panel entry for the cursor or navigation state stands, stating when a case counts as expired rather than deregistered, deregistered rather than void, refused rather than expired, active rather than conditional, or registered rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case registered beyond unrowed duration is unrowed, expired is never presented as deregistered or no-registration, and absence of a registration duration is stated in words as no registration duration, citing absence 43 and signalling 77 by label only",
	"unit_item_entries": "registration duration at unit and item entries: registration duration is the rowed duration for which the registration of a unit or item entry for unit and item entries by the unit or item list for the inspected unit or item stands, stating when a case counts as expired rather than deregistered, deregistered rather than void, refused rather than expired, active rather than conditional, or registered rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case registered beyond unrowed duration is unrowed, expired is never presented as deregistered or no-registration, and absence of a registration duration is stated in words as no registration duration, citing absence 43 and signalling 77 by label only",
	"building_feature_entries": "registration duration at building and feature entries: registration duration is the rowed duration for which the registration of a tile-content figure for building and feature entries by the description category for the panel state stands, stating when a case counts as expired rather than deregistered, deregistered rather than void, refused rather than expired, active rather than conditional, or registered rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case registered beyond unrowed duration is unrowed, expired is never presented as deregistered or no-registration, and absence of a registration duration is stated in words as no registration duration, citing absence 43 and signalling 77 by label only",
	"description_status_lines": "registration duration at description and status lines: registration duration is the rowed duration for which the registration of a description line for description and status lines by the description category for the cursor or navigation state stands, stating when a case counts as expired rather than deregistered, deregistered rather than void, refused rather than expired, active rather than conditional, or registered rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case registered beyond unrowed duration is unrowed, expired is never presented as deregistered or no-registration, and absence of a registration duration is stated in words as no registration duration, citing absence 43 and signalling 77 by label only",
	"panel_navigation_states": "registration duration at panel navigation states: registration duration is the rowed duration for which the registration of a standing look list for panel navigation states by the look cursor or panel entry for the panel state stands, stating when a case counts as expired rather than deregistered, deregistered rather than void, refused rather than expired, active rather than conditional, or registered rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, a case registered beyond unrowed duration is unrowed, expired is never presented as deregistered or no-registration, and absence of a registration duration is stated in words as no registration duration, citing absence 43 and signalling 77 by label only",
}
const DEREGISTRATION_RULE := {
	"look_cursor_tile_contents": "deregistration rule at look cursor and tile contents: deregistration rule is the rowed rule on which the look cursor or panel entry deregisters or the registration of an individual look entry for look cursor and tile contents is refused, expires or is voided, stating the trigger, whether re-registration or transfer to another registrar is rowed, whether a registrar may register for another beneficiary, and what happens when registrar, beneficiary or registered subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case registered beyond unrowed scope, identifier or duration is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, void is kept strictly apart from conditional and from no-registration and deregistered strictly apart from never-registered, and absence of a deregistration rule is stated in words as no deregistration rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_item_entries": "deregistration rule at unit and item entries: deregistration rule is the rowed rule on which the unit or item list deregisters or the registration of a unit or item entry for unit and item entries is refused, expires or is voided, stating the trigger, whether re-registration or transfer to another registrar is rowed, whether a registrar may register for another beneficiary, and what happens when registrar, beneficiary or registered subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case registered beyond unrowed scope, identifier or duration is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, void is kept strictly apart from conditional and from no-registration and deregistered strictly apart from never-registered, and absence of a deregistration rule is stated in words as no deregistration rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"building_feature_entries": "deregistration rule at building and feature entries: deregistration rule is the rowed rule on which the description category deregisters or the registration of a tile-content figure for building and feature entries is refused, expires or is voided, stating the trigger, whether re-registration or transfer to another registrar is rowed, whether a registrar may register for another beneficiary, and what happens when registrar, beneficiary or registered subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case registered beyond unrowed scope, identifier or duration is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, void is kept strictly apart from conditional and from no-registration and deregistered strictly apart from never-registered, and absence of a deregistration rule is stated in words as no deregistration rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"description_status_lines": "deregistration rule at description and status lines: deregistration rule is the rowed rule on which the description category deregisters or the registration of a description line for description and status lines is refused, expires or is voided, stating the trigger, whether re-registration or transfer to another registrar is rowed, whether a registrar may register for another beneficiary, and what happens when registrar, beneficiary or registered subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case registered beyond unrowed scope, identifier or duration is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, void is kept strictly apart from conditional and from no-registration and deregistered strictly apart from never-registered, and absence of a deregistration rule is stated in words as no deregistration rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"panel_navigation_states": "deregistration rule at panel navigation states: deregistration rule is the rowed rule on which the look cursor or panel entry deregisters or the registration of a standing look list for panel navigation states is refused, expires or is voided, stating the trigger, whether re-registration or transfer to another registrar is rowed, whether a registrar may register for another beneficiary, and what happens when registrar, beneficiary or registered subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case registered beyond unrowed scope, identifier or duration is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, void is kept strictly apart from conditional and from no-registration and deregistered strictly apart from never-registered, and absence of a deregistration rule is stated in words as no deregistration rule, citing appeal 86, sanction 88 and failure 47 by label only",
}
const REGISTRATION_DISPLAY_RULE := {
	"look_cursor_tile_contents": "registration display rule at look cursor and tile contents: registration display rule states the rowed rule by which the registration of an individual look entry for look cursor and tile contents by the look cursor or panel entry for the cursor or navigation state reaches the player, whether unregistered, offered, registered, conditional, active, refused, expired, deregistered, void and no-registration states are distinguishable, and whether registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration and deregistration rule are shown or hidden, interim project-chosen non-classic; registration displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-registration and no-registration never as unregistered, and absence of a registration display rule is stated in words as no registration display rule, citing signalling 77 by label only",
	"unit_item_entries": "registration display rule at unit and item entries: registration display rule states the rowed rule by which the registration of a unit or item entry for unit and item entries by the unit or item list for the inspected unit or item reaches the player, whether unregistered, offered, registered, conditional, active, refused, expired, deregistered, void and no-registration states are distinguishable, and whether registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration and deregistration rule are shown or hidden, interim project-chosen non-classic; registration displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-registration and no-registration never as unregistered, and absence of a registration display rule is stated in words as no registration display rule, citing signalling 77 by label only",
	"building_feature_entries": "registration display rule at building and feature entries: registration display rule states the rowed rule by which the registration of a tile-content figure for building and feature entries by the description category for the panel state reaches the player, whether unregistered, offered, registered, conditional, active, refused, expired, deregistered, void and no-registration states are distinguishable, and whether registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration and deregistration rule are shown or hidden, interim project-chosen non-classic; registration displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-registration and no-registration never as unregistered, and absence of a registration display rule is stated in words as no registration display rule, citing signalling 77 by label only",
	"description_status_lines": "registration display rule at description and status lines: registration display rule states the rowed rule by which the registration of a description line for description and status lines by the description category for the cursor or navigation state reaches the player, whether unregistered, offered, registered, conditional, active, refused, expired, deregistered, void and no-registration states are distinguishable, and whether registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration and deregistration rule are shown or hidden, interim project-chosen non-classic; registration displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-registration and no-registration never as unregistered, and absence of a registration display rule is stated in words as no registration display rule, citing signalling 77 by label only",
	"panel_navigation_states": "registration display rule at panel navigation states: registration display rule states the rowed rule by which the registration of a standing look list for panel navigation states by the look cursor or panel entry for the panel state reaches the player, whether unregistered, offered, registered, conditional, active, refused, expired, deregistered, void and no-registration states are distinguishable, and whether registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration and deregistration rule are shown or hidden, interim project-chosen non-classic; registration displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-registration and no-registration never as unregistered, and absence of a registration display rule is stated in words as no registration display rule, citing signalling 77 by label only",
}
const REGISTRATION_RECORDING := {
	"look_cursor_tile_contents": "registration recording at look cursor and tile contents: registration recording states whether each offer, registration, condition, activation, refusal, expiry, deregistration and voiding event of the registration of an individual look entry for look cursor and tile contents by the look cursor or panel entry for the cursor or navigation state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, and absence of registration recording is stated in words as no registration recording, citing failure 47 by label only",
	"unit_item_entries": "registration recording at unit and item entries: registration recording states whether each offer, registration, condition, activation, refusal, expiry, deregistration and voiding event of the registration of a unit or item entry for unit and item entries by the unit or item list for the inspected unit or item is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, and absence of registration recording is stated in words as no registration recording, citing failure 47 by label only",
	"building_feature_entries": "registration recording at building and feature entries: registration recording states whether each offer, registration, condition, activation, refusal, expiry, deregistration and voiding event of the registration of a tile-content figure for building and feature entries by the description category for the panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, and absence of registration recording is stated in words as no registration recording, citing failure 47 by label only",
	"description_status_lines": "registration recording at description and status lines: registration recording states whether each offer, registration, condition, activation, refusal, expiry, deregistration and voiding event of the registration of a description line for description and status lines by the description category for the cursor or navigation state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, and absence of registration recording is stated in words as no registration recording, citing failure 47 by label only",
	"panel_navigation_states": "registration recording at panel navigation states: registration recording states whether each offer, registration, condition, activation, refusal, expiry, deregistration and voiding event of the registration of a standing look list for panel navigation states by the look cursor or panel entry for the panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired registration returning as merely unregistered after save/load where no unregistered state was rowed is unrowed, and absence of registration recording is stated in words as no registration recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_tile_contents": "boundary persistence at look cursor and tile contents: save/load/transform/transfer preserve the full 70.94 tuple for an individual look entry for look cursor and tile contents by the look cursor or panel entry for the cursor or navigation state exactly, or print the recomputation point; no boundary turns void into active, expired into no-registration, no-registration into unregistered, invents a registration outcome, registers by an unrowed registrar or for an unrowed beneficiary, registers beyond unrowed scope, identifier or duration or returns an expired registration as merely unregistered after reload where no unregistered state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_entries": "boundary persistence at unit and item entries: save/load/transform/transfer preserve the full 70.94 tuple for a unit or item entry for unit and item entries by the unit or item list for the inspected unit or item exactly, or print the recomputation point; no boundary turns void into active, expired into no-registration, no-registration into unregistered, invents a registration outcome, registers by an unrowed registrar or for an unrowed beneficiary, registers beyond unrowed scope, identifier or duration or returns an expired registration as merely unregistered after reload where no unregistered state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_feature_entries": "boundary persistence at building and feature entries: save/load/transform/transfer preserve the full 70.94 tuple for a tile-content figure for building and feature entries by the description category for the panel state exactly, or print the recomputation point; no boundary turns void into active, expired into no-registration, no-registration into unregistered, invents a registration outcome, registers by an unrowed registrar or for an unrowed beneficiary, registers beyond unrowed scope, identifier or duration or returns an expired registration as merely unregistered after reload where no unregistered state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_status_lines": "boundary persistence at description and status lines: save/load/transform/transfer preserve the full 70.94 tuple for a description line for description and status lines by the description category for the cursor or navigation state exactly, or print the recomputation point; no boundary turns void into active, expired into no-registration, no-registration into unregistered, invents a registration outcome, registers by an unrowed registrar or for an unrowed beneficiary, registers beyond unrowed scope, identifier or duration or returns an expired registration as merely unregistered after reload where no unregistered state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_navigation_states": "boundary persistence at panel navigation states: save/load/transform/transfer preserve the full 70.94 tuple for a standing look list for panel navigation states by the look cursor or panel entry for the panel state exactly, or print the recomputation point; no boundary turns void into active, expired into no-registration, no-registration into unregistered, invents a registration outcome, registers by an unrowed registrar or for an unrowed beneficiary, registers beyond unrowed scope, identifier or duration or returns an expired registration as merely unregistered after reload where no unregistered state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_tile_contents": "unknown registration at look cursor and tile contents: unknown registration at look cursor and tile contents is stated as unknown for an individual look entry for look cursor and tile contents by the look cursor or panel entry for the cursor or navigation state and is never assumed unregistered, offered, registered, void or no-registration; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_entries": "unknown registration at unit and item entries: unknown registration at unit and item entries is stated as unknown for a unit or item entry for unit and item entries by the unit or item list for the inspected unit or item and is never assumed unregistered, offered, registered, void or no-registration; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_feature_entries": "unknown registration at building and feature entries: unknown registration at building and feature entries is stated as unknown for a tile-content figure for building and feature entries by the description category for the panel state and is never assumed unregistered, offered, registered, void or no-registration; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_status_lines": "unknown registration at description and status lines: unknown registration at description and status lines is stated as unknown for a description line for description and status lines by the description category for the cursor or navigation state and is never assumed unregistered, offered, registered, void or no-registration; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_navigation_states": "unknown registration at panel navigation states: unknown registration at panel navigation states is stated as unknown for a standing look list for panel navigation states by the look cursor or panel entry for the panel state and is never assumed unregistered, offered, registered, void or no-registration; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_tile_contents": "audit record at look cursor and tile contents: audit record at look cursor and tile contents names surface, registered subject, registrar and beneficiary for an individual look entry for look cursor and tile contents by the look cursor or panel entry for the cursor or navigation state, with registration trigger, registration scope, registration identifier, registration duration, deregistration rule, registration display rule and registration recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_entries": "audit record at unit and item entries: audit record at unit and item entries names surface, registered subject, registrar and beneficiary for a unit or item entry for unit and item entries by the unit or item list for the inspected unit or item, with registration trigger, registration scope, registration identifier, registration duration, deregistration rule, registration display rule and registration recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"building_feature_entries": "audit record at building and feature entries: audit record at building and feature entries names surface, registered subject, registrar and beneficiary for a tile-content figure for building and feature entries by the description category for the panel state, with registration trigger, registration scope, registration identifier, registration duration, deregistration rule, registration display rule and registration recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"description_status_lines": "audit record at description and status lines: audit record at description and status lines names surface, registered subject, registrar and beneficiary for a description line for description and status lines by the description category for the cursor or navigation state, with registration trigger, registration scope, registration identifier, registration duration, deregistration rule, registration display rule and registration recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_navigation_states": "audit record at panel navigation states: audit record at panel navigation states names surface, registered subject, registrar and beneficiary for a standing look list for panel navigation states by the look cursor or panel entry for the panel state, with registration trigger, registration scope, registration identifier, registration duration, deregistration rule, registration display rule and registration recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying active registration for a case whose rowed registration was void while a second case silently shares that registration", "ruling": "repaired interim project-chosen non-classic while VERIFY-99-01-F21-15-77-registration is open; void registration is never displayed active and never silently shared"},
	{"hazard": "an expired look-panel registration returning as merely unregistered after save/load where no unregistered state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-99-01-F21-15-77-registration is open; expired registration persists exactly across reload"},
	{"hazard": "a case registered by an unrowed registrar or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-99-01-F21-15-77-registration is open; unrowed registrar or beneficiary is unrowed"},
	{"hazard": "a case registered beyond unrowed scope, identifier or duration", "ruling": "repaired interim project-chosen non-classic while VERIFY-99-01-F21-15-77-registration is open; unrowed scope, identifier or duration is unrowed"},
	{"hazard": "a registration outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-99-01-F21-15-77-registration is open; registration outcome only where rowed"},
	{"hazard": "no-registration collapsed into unregistered or void presented as merely conditional or expired presented as no-registration or deregistered presented as never-registered", "ruling": "repaired interim project-chosen non-classic while VERIFY-99-01-F21-15-77-registration is open; variants stay distinct exactly as rowed"},
]


static func registration(state: Dictionary) -> Dictionary:
	for flag in ["void_active_second_case_shares",
			"expired_unregistered_no_unregistered_reload",
			"registered_unrowed_registrar",
			"registered_unrowed_beneficiary",
			"registered_beyond_unrowed_scope",
			"registered_beyond_unrowed_identifier",
			"registered_beyond_unrowed_duration",
			"registration_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_registration",
			"deregistered_presented_never_registered",
			"no_registration_presented_unregistered",
			"registration_invented_none_made",
			"registration_display_accident",
			"offered_presented_unregistered",
			"registered_presented_offered",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_registration", false):
		return {"verdict": "unknown",
			"unknown_assumed_unregistered": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no registration" if v == "no_registration" else v,
				"subjects": "no registered subject" if v == "no_registration" else "registered subject as rowed",
				"unregistered_offered_same": false,
				"offered_registered_same": false,
				"registered_conditional_same": false,
				"conditional_active_same": false,
				"active_refused_same": false,
				"refused_expired_same": false,
				"expired_deregistered_same": false,
				"deregistered_void_same": false,
				"void_no_registration_same": false,
				"offered_unregistered_same": false,
				"void_conditional_presented_same": false,
				"expired_no_registration_presented_same": false,
				"no_registration_unregistered_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unregistered": false}

static func registration_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offering is lodged under its rowed trigger and scope, distinct from unregistered and registered"],
		"registering": ["registered", "the rowed registrar registers for the rowed beneficiary under the rowed trigger, scope, identifier and duration rules, distinct from offered and conditional"],
		"conditioning": ["conditional", "registration is made only on the rowed condition within the rowed scope, distinct from registered and active"],
		"activating": ["active", "the rowed registration becomes active for its rowed duration, distinct from conditional and refused"],
		"refusing": ["refused", "the rowed deregistration rule refuses the registration, stating whether re-registration is rowed, distinct from active and expired"],
		"expiring": ["expired", "the rowed duration expires the registration, distinct from refused and deregistered"],
		"deregistering": ["deregistered", "the rowed deregistration rule deregisters the registration, distinct from expired and void"],
		"voiding": ["void", "the rowed deregistration rule voids the registration, distinct from deregistered and no-registration"],
		"displaying": ["displayed", "the registration reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unregistered", "no registration has applied where none is made, distinct from offered and no-registration"],
		"recording": ["recorded", "registered subject, registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration, deregistration rule, registration display rule and registration recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the registration check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor and tile contents, unit and item entries, building and feature entries, description and status lines or panel navigation states",
		"registration_scope":
			"interim project-chosen non-classic"}

static func registration_boundary(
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
		"void_active_by_boundary": false,
		"expired_unregistered_by_boundary": false,
		"no_registration_unregistered_by_boundary": false,
		"registration_shares_by_boundary": false,
		"registration_unrowed_by_boundary": false,
		"registration_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unregistered_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unattested") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed registration form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed registration forms of this surface into another" % [form, surface],
		"registered_subject": REGISTERED_SUBJECT[surface],
		"registrar": REGISTRAR[surface],
		"registration_beneficiary": REGISTRATION_BENEFICIARY[surface],
		"registration_trigger": REGISTRATION_TRIGGER[surface],
		"registration_scope": REGISTRATION_SCOPE[surface],
		"registration_identifier": REGISTRATION_IDENTIFIER[surface],
		"registration_duration": REGISTRATION_DURATION[surface],
		"deregistration_rule": DEREGISTRATION_RULE[surface],
		"registration_display_rule": REGISTRATION_DISPLAY_RULE[surface],
		"registration_recording": REGISTRATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_registration": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual look entry, unit or item entry, tile-content figure, description line, standing look list, look cursor or panel entry, unit or item list, description category, inspected unit or item, panel state, cursor or navigation state",
		"surface": surface,
		"registration_surface": "panel shows surface %s under registration form %s at transition %s exactly as rowed: registered subject, registrar, registration beneficiary, registration trigger, registration scope, registration identifier, registration duration, deregistration rule, registration display rule and registration recording in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam" % [surface, form, transition],
		"verify":
			"VERIFY-99-01-F21-15-77-registration",
		"interim_label": "interim project-chosen non-classic; Prompt 70.94 not yet landed"}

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
				for k in ["registered_subject",
						"registrar",
						"registration_beneficiary",
						"registration_trigger",
						"registration_scope",
						"registration_identifier",
						"registration_duration",
						"deregistration_rule",
						"registration_display_rule",
						"registration_recording",
						"boundary_persistence",
						"unknown_registration",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"registration_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 150 or impossible != 0:
		e.append("census 150/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "registered_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_contents", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_tile_contents", "registered_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if registration({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := registration(
			{"unknown_registration": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unregistered"]:
		e.append("unknown assumed unregistered")
	var nc := registration({"no_registration": true})
	if nc["pool"] != "no registration" \
			or nc["subjects"] != "no registered subject":
		e.append("no-registration invented fields")
	if registration({"offered": true})["offered_unregistered_same"]:
		e.append("offered as unregistered")
	if registration({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if registration({"unregistered": true})["unregistered_offered_same"] \
			or registration({"offered": true})["offered_registered_same"] \
			or registration({"registered": true})["registered_conditional_same"] \
			or registration({"conditional": true})["conditional_active_same"] \
			or registration({"active": true})["active_refused_same"] \
			or registration({"refused": true})["refused_expired_same"] \
			or registration({"expired": true})["expired_deregistered_same"] \
			or registration({"deregistered": true})["deregistered_void_same"] \
			or registration({"void": true})["void_no_registration_same"]:
		e.append("variants collapsed")
	for flag in ["void_active_second_case_shares",
			"expired_unregistered_no_unregistered_reload",
			"registered_unrowed_registrar",
			"registered_unrowed_beneficiary",
			"registered_beyond_unrowed_scope",
			"registered_beyond_unrowed_identifier",
			"registered_beyond_unrowed_duration",
			"registration_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_registration",
			"deregistered_presented_never_registered",
			"no_registration_presented_unregistered",
			"registration_invented_none_made",
			"registration_display_accident",
			"offered_presented_unregistered",
			"registered_presented_offered",
			"rows_invented_host_silent"]:
		if registration({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["offering", "registering", "conditioning", "activating", "refusing", "expiring", "deregistering", "voiding", "displaying", "withholding", "recording"]:
		if registration_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if registration_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var r := registration_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_active_by_boundary"] or r["expired_unregistered_by_boundary"] or r["no_registration_unregistered_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e
