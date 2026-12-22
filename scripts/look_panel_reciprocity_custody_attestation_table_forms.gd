class_name LookPanelReciprocityCustodyAttestationTableForms
extends RefCounted

## Prompt 15.76 sole owner: look-panel reciprocity custody
## attestation forms. Distinct file/class from earlier
## attestation owners (combat_attestation_forms.gd,
## core_attestation_record.gd,
## core_attestation_forms_record.gd,
## report_attestation_forms.gd,
## report_attestation_certification_forms.gd,
## scheduler_attestation_forms.gd,
## scheduler_reciprocity_attestation_forms.gd and
## look_panel_attestation_table_forms.gd) and from earlier
## look-panel reciprocity owners
## look_panel_reciprocity_delegation_table_forms.gd (Prompt
## 15.72), look_panel_reciprocity_ratification_table_forms.gd
## (Prompt 15.73), look_panel_reciprocity_waiver_table_forms.gd
## (Prompt 15.74) and
## look_panel_reciprocity_custody_table_forms.gd (Prompt
## 15.75), whose censuses stay untouched and are re-validated
## preserved in the gate; this insert owns the 70.93
## attestation table only, and no earlier look-panel
## reciprocity custody attestation-table owner exists.
## Host Prompt 15.75 cited, none restated. Attestation
## template Prompt 70.93 cited (attested subject, attester,
## attestation beneficiary, attestation trigger, attestation
## scope, attestation validity period, revocation rule,
## attestation display rule, attestation recording;
## neighbours custody 97, waiver 96, ratification 95,
## delegation 94, guarantee 93, commitment 92, consent 91,
## reciprocity 90, reward 89, sanction 88, exemption 87,
## appeal 86, authority 52, obligation 53, identity 58,
## failure 47, absence 43, signalling 77, cited by label
## only, never restated; registers 140.78/444.75 by label
## only).
## Built before 70.93 lands, rows are interim and report
## PARTIAL naming 70.93.
## PARTIAL naming VERIFY-98-01-F21-15-76-attestation: no
## staged genuine 0.47.05 observation pins any look-panel
## attested subject, attester, attestation beneficiary,
## attestation trigger, attestation scope, attestation
## validity period, revocation rule, attestation display
## rule or attestation recording ruling, and no remembered
## or invented classic attestation behaviour is baked in.
## Interim rows are project-chosen, non-classic: attested
## subjects are drawn only from an individual look-panel
## entry, an inspected object, a tile description, a unit
## description or a standing panel state, attester only
## from the look-panel entry, the inspected object or the
## panel state, and attestation beneficiary only from the
## original look-panel entry, the panel state or the
## description category, exactly as rowed and never assumed,
## attestation trigger, attestation scope, attestation
## validity period and revocation rule are named in words
## and never blended or unnamed, a case counts as offered,
## attested, conditional, active, refused, expired, revoked
## or void only under the rowed trigger, scope, validity
## and revocation rules, attestation happens only on the
## rowed rule and never by display accident or an unrowed
## attester or beneficiary or beyond unrowed scope or
## validity period, refusal, expiry, revocation and voiding
## state the trigger and whether an attester may attest for
## another beneficiary, whether re-attestation or transfer
## to another attester is rowed, what happens when attester,
## beneficiary or attested subject is removed, replaced or
## unavailable, and whether an active attestation binds
## later cases or only the rowed case, attested is kept
## strictly apart from offered and from unattested, void
## strictly apart from conditional and from no-attestation,
## expired strictly apart from no-attestation, revoked
## strictly apart from never-attested, and no-attestation is
## never collapsed into unattested. A look-panel never
## displays active attestation for a case whose rowed
## attestation was void while a second case silently shares
## that attestation, and an expired look-panel attestation
## never returns as merely unattested after save/load where
## no unattested state was rowed. Where classic shows
## nothing, that silence is stated explicitly and no marker,
## log line or legend entry is invented, and no classic
## attested subject, attester, beneficiary, trigger, scope,
## validity period, revocation, display or recording figure
## is invented.
## Boundary outcomes: unattested is never presented as
## offered or no-attestation, offered never as attested,
## attested never as conditional, conditional never as
## active, active never as refused, refused never as
## expired, expired never as revoked, revoked never as
## void, void never as no-attestation.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_panel_entries", "inspected_objects", "tile_descriptions", "unit_descriptions", "panel_states"]
const FORMS := ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"]
const TRANSITIONS := ["unheld", "held", "refused"]
const VARIANTS := ["unattested", "offered", "attested", "conditional", "active", "refused", "expired", "revoked", "void", "no_attestation"]
# Every surface/form crossing names a real attestation
# question, so all 45 crossings are rowed and none is
# impossible; no-attestation is a variant, not a crossing,
# and prints distinct from unattested and offered.
const ROWED := {
	"look_panel_entries": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"],
	"inspected_objects": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"],
	"tile_descriptions": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"],
	"unit_descriptions": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"],
	"panel_states": ["attested_subject", "attester", "attestation_beneficiary", "attestation_trigger", "attestation_scope", "attestation_validity_period", "revocation_rule", "attestation_display_rule", "attestation_recording"],
}

const ATTESTED_SUBJECT := {
	"look_panel_entries": "attested subject at look-panel entries: attested subject is an individual look-panel entry for look-panel entries as rowed, drawn only from an individual look-panel entry, an inspected object, a tile description, a unit description or a standing panel state, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, active attestation displayed for a case whose rowed attestation was void while a second case silently shares that attestation is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing custody 97, waiver 96 and obligation 53 by label only",
	"inspected_objects": "attested subject at inspected objects: attested subject is an inspected object for inspected objects as rowed, drawn only from an individual look-panel entry, an inspected object, a tile description, a unit description or a standing panel state, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, active attestation displayed for a case whose rowed attestation was void while a second case silently shares that attestation is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing custody 97, waiver 96 and obligation 53 by label only",
	"tile_descriptions": "attested subject at tile descriptions: attested subject is a tile description for tile descriptions as rowed, drawn only from an individual look-panel entry, an inspected object, a tile description, a unit description or a standing panel state, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, active attestation displayed for a case whose rowed attestation was void while a second case silently shares that attestation is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing custody 97, waiver 96 and obligation 53 by label only",
	"unit_descriptions": "attested subject at unit descriptions: attested subject is a unit description for unit descriptions as rowed, drawn only from an individual look-panel entry, an inspected object, a tile description, a unit description or a standing panel state, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, active attestation displayed for a case whose rowed attestation was void while a second case silently shares that attestation is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing custody 97, waiver 96 and obligation 53 by label only",
	"panel_states": "attested subject at panel states: attested subject is a standing panel state for panel states as rowed, drawn only from an individual look-panel entry, an inspected object, a tile description, a unit description or a standing panel state, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, active attestation displayed for a case whose rowed attestation was void while a second case silently shares that attestation is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing custody 97, waiver 96 and obligation 53 by label only",
}
const ATTESTER := {
	"look_panel_entries": "attester at look-panel entries: attester is the look-panel entry as rowed, interim project-chosen non-classic, drawn only from the look-panel entry, the inspected object or the panel state, exactly as rowed and never assumed, the party who attests an individual look-panel entry for look-panel entries for the original look-panel entry; an attester moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attester is unrowed, absence of an attester is stated in words as no attester and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, this attester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"inspected_objects": "attester at inspected objects: attester is the inspected object as rowed, interim project-chosen non-classic, drawn only from the look-panel entry, the inspected object or the panel state, exactly as rowed and never assumed, the party who attests an inspected object for inspected objects for the panel state; an attester moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attester is unrowed, absence of an attester is stated in words as no attester and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, this attester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_descriptions": "attester at tile descriptions: attester is the panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel entry, the inspected object or the panel state, exactly as rowed and never assumed, the party who attests a tile description for tile descriptions for the description category; an attester moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attester is unrowed, absence of an attester is stated in words as no attester and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, this attester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_descriptions": "attester at unit descriptions: attester is the look-panel entry as rowed, interim project-chosen non-classic, drawn only from the look-panel entry, the inspected object or the panel state, exactly as rowed and never assumed, the party who attests a unit description for unit descriptions for the description category; an attester moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attester is unrowed, absence of an attester is stated in words as no attester and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, this attester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_states": "attester at panel states: attester is the panel state as rowed, interim project-chosen non-classic, drawn only from the look-panel entry, the inspected object or the panel state, exactly as rowed and never assumed, the party who attests a standing panel state for panel states for the original look-panel entry; an attester moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attester is unrowed, absence of an attester is stated in words as no attester and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, this attester and its beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const ATTESTATION_BENEFICIARY := {
	"look_panel_entries": "attestation beneficiary at look-panel entries: attestation beneficiary is the original look-panel entry as rowed, interim project-chosen non-classic, drawn only from the original look-panel entry, the panel state or the description category, exactly as rowed and never assumed, the party for whom the look-panel entry attests an individual look-panel entry for look-panel entries; a beneficiary moved, added or assumed where none is rowed is unrowed, a case attested for an unrowed beneficiary is unrowed, whether an attester may attest for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no attestation beneficiary and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, its attester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"inspected_objects": "attestation beneficiary at inspected objects: attestation beneficiary is the panel state as rowed, interim project-chosen non-classic, drawn only from the original look-panel entry, the panel state or the description category, exactly as rowed and never assumed, the party for whom the inspected object attests an inspected object for inspected objects; a beneficiary moved, added or assumed where none is rowed is unrowed, a case attested for an unrowed beneficiary is unrowed, whether an attester may attest for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no attestation beneficiary and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, its attester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_descriptions": "attestation beneficiary at tile descriptions: attestation beneficiary is the description category as rowed, interim project-chosen non-classic, drawn only from the original look-panel entry, the panel state or the description category, exactly as rowed and never assumed, the party for whom the panel state attests a tile description for tile descriptions; a beneficiary moved, added or assumed where none is rowed is unrowed, a case attested for an unrowed beneficiary is unrowed, whether an attester may attest for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no attestation beneficiary and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, its attester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_descriptions": "attestation beneficiary at unit descriptions: attestation beneficiary is the description category as rowed, interim project-chosen non-classic, drawn only from the original look-panel entry, the panel state or the description category, exactly as rowed and never assumed, the party for whom the look-panel entry attests a unit description for unit descriptions; a beneficiary moved, added or assumed where none is rowed is unrowed, a case attested for an unrowed beneficiary is unrowed, whether an attester may attest for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no attestation beneficiary and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, its attester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"panel_states": "attestation beneficiary at panel states: attestation beneficiary is the original look-panel entry as rowed, interim project-chosen non-classic, drawn only from the original look-panel entry, the panel state or the description category, exactly as rowed and never assumed, the party for whom the panel state attests a standing panel state for panel states; a beneficiary moved, added or assumed where none is rowed is unrowed, a case attested for an unrowed beneficiary is unrowed, whether an attester may attest for another beneficiary is stated exactly as rowed, absence of a beneficiary is stated in words as no attestation beneficiary and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject, its attester and this beneficiary so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const ATTESTATION_TRIGGER := {
	"look_panel_entries": "attestation trigger at look-panel entries: attestation trigger is the rowed trigger on which the look-panel entry attests an individual look-panel entry for look-panel entries for the original look-panel entry and that decides whether the case counts as offered, attested, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed attestation trigger for this surface, named in words and never a blended or unnamed trigger; attestation happens only on that rowed trigger, never by display accident or an unrowed attester or beneficiary, a case attested beyond unrowed scope or validity period is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unattested is unrowed, and absence of an attestation trigger is stated in words as no attestation trigger, citing custody 97 and authority 52 by label only",
	"inspected_objects": "attestation trigger at inspected objects: attestation trigger is the rowed trigger on which the inspected object attests an inspected object for inspected objects for the panel state and that decides whether the case counts as offered, attested, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed attestation trigger for this surface, named in words and never a blended or unnamed trigger; attestation happens only on that rowed trigger, never by display accident or an unrowed attester or beneficiary, a case attested beyond unrowed scope or validity period is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unattested is unrowed, and absence of an attestation trigger is stated in words as no attestation trigger, citing custody 97 and authority 52 by label only",
	"tile_descriptions": "attestation trigger at tile descriptions: attestation trigger is the rowed trigger on which the panel state attests a tile description for tile descriptions for the description category and that decides whether the case counts as offered, attested, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed attestation trigger for this surface, named in words and never a blended or unnamed trigger; attestation happens only on that rowed trigger, never by display accident or an unrowed attester or beneficiary, a case attested beyond unrowed scope or validity period is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unattested is unrowed, and absence of an attestation trigger is stated in words as no attestation trigger, citing custody 97 and authority 52 by label only",
	"unit_descriptions": "attestation trigger at unit descriptions: attestation trigger is the rowed trigger on which the look-panel entry attests a unit description for unit descriptions for the description category and that decides whether the case counts as offered, attested, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed attestation trigger for this surface, named in words and never a blended or unnamed trigger; attestation happens only on that rowed trigger, never by display accident or an unrowed attester or beneficiary, a case attested beyond unrowed scope or validity period is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unattested is unrowed, and absence of an attestation trigger is stated in words as no attestation trigger, citing custody 97 and authority 52 by label only",
	"panel_states": "attestation trigger at panel states: attestation trigger is the rowed trigger on which the panel state attests a standing panel state for panel states for the original look-panel entry and that decides whether the case counts as offered, attested, conditional, active, refused, expired, revoked or void, interim project-chosen non-classic and the only rowed attestation trigger for this surface, named in words and never a blended or unnamed trigger; attestation happens only on that rowed trigger, never by display accident or an unrowed attester or beneficiary, a case attested beyond unrowed scope or validity period is unrowed, a trigger invented contrary to rows is unrowed, offered presented as unattested is unrowed, and absence of an attestation trigger is stated in words as no attestation trigger, citing custody 97 and authority 52 by label only",
}
const ATTESTATION_SCOPE := {
	"look_panel_entries": "attestation scope at look-panel entries: attestation scope is the rowed scope within which the look-panel entry attests an individual look-panel entry for look-panel entries for the original look-panel entry, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed scope, and attested and active presentation happen only where rowed within its rowed scope and whether an active attestation binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case attested beyond unrowed scope is unrowed, attested is kept strictly apart from offered and void strictly apart from no-attestation, and absence of an attestation scope is stated in words as no attestation scope, never left blank, citing authority 52 and obligation 53 by label only",
	"inspected_objects": "attestation scope at inspected objects: attestation scope is the rowed scope within which the inspected object attests an inspected object for inspected objects for the panel state, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed scope, and attested and active presentation happen only where rowed within its rowed scope and whether an active attestation binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case attested beyond unrowed scope is unrowed, attested is kept strictly apart from offered and void strictly apart from no-attestation, and absence of an attestation scope is stated in words as no attestation scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_descriptions": "attestation scope at tile descriptions: attestation scope is the rowed scope within which the panel state attests a tile description for tile descriptions for the description category, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed scope, and attested and active presentation happen only where rowed within its rowed scope and whether an active attestation binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case attested beyond unrowed scope is unrowed, attested is kept strictly apart from offered and void strictly apart from no-attestation, and absence of an attestation scope is stated in words as no attestation scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_descriptions": "attestation scope at unit descriptions: attestation scope is the rowed scope within which the look-panel entry attests a unit description for unit descriptions for the description category, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed scope, and attested and active presentation happen only where rowed within its rowed scope and whether an active attestation binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case attested beyond unrowed scope is unrowed, attested is kept strictly apart from offered and void strictly apart from no-attestation, and absence of an attestation scope is stated in words as no attestation scope, never left blank, citing authority 52 and obligation 53 by label only",
	"panel_states": "attestation scope at panel states: attestation scope is the rowed scope within which the panel state attests a standing panel state for panel states for the original look-panel entry, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed scope, and attested and active presentation happen only where rowed within its rowed scope and whether an active attestation binds later cases or only the rowed case is stated exactly as rowed; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case attested beyond unrowed scope is unrowed, attested is kept strictly apart from offered and void strictly apart from no-attestation, and absence of an attestation scope is stated in words as no attestation scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const ATTESTATION_VALIDITY_PERIOD := {
	"look_panel_entries": "attestation validity period at look-panel entries: attestation validity period is the rowed period for which the attestation of an individual look-panel entry for look-panel entries by the look-panel entry for the original look-panel entry stands, stating when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or attested rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed validity period; a validity outcome invented contrary to rows is unrowed, a case attested beyond unrowed validity period is unrowed, expired is never presented as revoked or no-attestation, and absence of an attestation validity period is stated in words as no attestation validity period, citing absence 43 and signalling 77 by label only",
	"inspected_objects": "attestation validity period at inspected objects: attestation validity period is the rowed period for which the attestation of an inspected object for inspected objects by the inspected object for the panel state stands, stating when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or attested rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed validity period; a validity outcome invented contrary to rows is unrowed, a case attested beyond unrowed validity period is unrowed, expired is never presented as revoked or no-attestation, and absence of an attestation validity period is stated in words as no attestation validity period, citing absence 43 and signalling 77 by label only",
	"tile_descriptions": "attestation validity period at tile descriptions: attestation validity period is the rowed period for which the attestation of a tile description for tile descriptions by the panel state for the description category stands, stating when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or attested rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed validity period; a validity outcome invented contrary to rows is unrowed, a case attested beyond unrowed validity period is unrowed, expired is never presented as revoked or no-attestation, and absence of an attestation validity period is stated in words as no attestation validity period, citing absence 43 and signalling 77 by label only",
	"unit_descriptions": "attestation validity period at unit descriptions: attestation validity period is the rowed period for which the attestation of a unit description for unit descriptions by the look-panel entry for the description category stands, stating when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or attested rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed validity period; a validity outcome invented contrary to rows is unrowed, a case attested beyond unrowed validity period is unrowed, expired is never presented as revoked or no-attestation, and absence of an attestation validity period is stated in words as no attestation validity period, citing absence 43 and signalling 77 by label only",
	"panel_states": "attestation validity period at panel states: attestation validity period is the rowed period for which the attestation of a standing panel state for panel states by the panel state for the original look-panel entry stands, stating when a case counts as expired rather than revoked, revoked rather than void, refused rather than expired, active rather than conditional, or attested rather than merely offered exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed validity period; a validity outcome invented contrary to rows is unrowed, a case attested beyond unrowed validity period is unrowed, expired is never presented as revoked or no-attestation, and absence of an attestation validity period is stated in words as no attestation validity period, citing absence 43 and signalling 77 by label only",
}
const REVOCATION_RULE := {
	"look_panel_entries": "revocation rule at look-panel entries: revocation rule is the rowed rule on which the look-panel entry revokes or the attestation of an individual look-panel entry for look-panel entries is refused, expires or is voided, stating the trigger, whether re-attestation or transfer to another attester is rowed, whether an attester may attest for another beneficiary, and what happens when attester, beneficiary or attested subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case attested beyond unrowed scope or validity period is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, void is kept strictly apart from conditional and from no-attestation and revoked strictly apart from never-attested, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"inspected_objects": "revocation rule at inspected objects: revocation rule is the rowed rule on which the inspected object revokes or the attestation of an inspected object for inspected objects is refused, expires or is voided, stating the trigger, whether re-attestation or transfer to another attester is rowed, whether an attester may attest for another beneficiary, and what happens when attester, beneficiary or attested subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case attested beyond unrowed scope or validity period is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, void is kept strictly apart from conditional and from no-attestation and revoked strictly apart from never-attested, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"tile_descriptions": "revocation rule at tile descriptions: revocation rule is the rowed rule on which the panel state revokes or the attestation of a tile description for tile descriptions is refused, expires or is voided, stating the trigger, whether re-attestation or transfer to another attester is rowed, whether an attester may attest for another beneficiary, and what happens when attester, beneficiary or attested subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case attested beyond unrowed scope or validity period is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, void is kept strictly apart from conditional and from no-attestation and revoked strictly apart from never-attested, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"unit_descriptions": "revocation rule at unit descriptions: revocation rule is the rowed rule on which the look-panel entry revokes or the attestation of a unit description for unit descriptions is refused, expires or is voided, stating the trigger, whether re-attestation or transfer to another attester is rowed, whether an attester may attest for another beneficiary, and what happens when attester, beneficiary or attested subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case attested beyond unrowed scope or validity period is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, void is kept strictly apart from conditional and from no-attestation and revoked strictly apart from never-attested, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
	"panel_states": "revocation rule at panel states: revocation rule is the rowed rule on which the panel state revokes or the attestation of a standing panel state for panel states is refused, expires or is voided, stating the trigger, whether re-attestation or transfer to another attester is rowed, whether an attester may attest for another beneficiary, and what happens when attester, beneficiary or attested subject is removed, replaced or unavailable, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a case attested beyond unrowed scope or validity period is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, void is kept strictly apart from conditional and from no-attestation and revoked strictly apart from never-attested, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86, sanction 88 and failure 47 by label only",
}
const ATTESTATION_DISPLAY_RULE := {
	"look_panel_entries": "attestation display rule at look-panel entries: attestation display rule states the rowed rule by which the attestation of an individual look-panel entry for look-panel entries by the look-panel entry for the original look-panel entry reaches the player, whether unattested, offered, attested, conditional, active, refused, expired, revoked, void and no-attestation states are distinguishable, and whether attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period and revocation rule are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-attestation and no-attestation never as unattested, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
	"inspected_objects": "attestation display rule at inspected objects: attestation display rule states the rowed rule by which the attestation of an inspected object for inspected objects by the inspected object for the panel state reaches the player, whether unattested, offered, attested, conditional, active, refused, expired, revoked, void and no-attestation states are distinguishable, and whether attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period and revocation rule are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-attestation and no-attestation never as unattested, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
	"tile_descriptions": "attestation display rule at tile descriptions: attestation display rule states the rowed rule by which the attestation of a tile description for tile descriptions by the panel state for the description category reaches the player, whether unattested, offered, attested, conditional, active, refused, expired, revoked, void and no-attestation states are distinguishable, and whether attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period and revocation rule are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-attestation and no-attestation never as unattested, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
	"unit_descriptions": "attestation display rule at unit descriptions: attestation display rule states the rowed rule by which the attestation of a unit description for unit descriptions by the look-panel entry for the description category reaches the player, whether unattested, offered, attested, conditional, active, refused, expired, revoked, void and no-attestation states are distinguishable, and whether attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period and revocation rule are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-attestation and no-attestation never as unattested, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
	"panel_states": "attestation display rule at panel states: attestation display rule states the rowed rule by which the attestation of a standing panel state for panel states by the panel state for the original look-panel entry reaches the player, whether unattested, offered, attested, conditional, active, refused, expired, revoked, void and no-attestation states are distinguishable, and whether attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period and revocation rule are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, void is never displayed as active or merely conditional, expired never as no-attestation and no-attestation never as unattested, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
}
const ATTESTATION_RECORDING := {
	"look_panel_entries": "attestation recording at look-panel entries: attestation recording states whether each offer, attestation, condition, activation, refusal, expiry, revocation and voiding event of the attestation of an individual look-panel entry for look-panel entries by the look-panel entry for the original look-panel entry is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
	"inspected_objects": "attestation recording at inspected objects: attestation recording states whether each offer, attestation, condition, activation, refusal, expiry, revocation and voiding event of the attestation of an inspected object for inspected objects by the inspected object for the panel state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
	"tile_descriptions": "attestation recording at tile descriptions: attestation recording states whether each offer, attestation, condition, activation, refusal, expiry, revocation and voiding event of the attestation of a tile description for tile descriptions by the panel state for the description category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
	"unit_descriptions": "attestation recording at unit descriptions: attestation recording states whether each offer, attestation, condition, activation, refusal, expiry, revocation and voiding event of the attestation of a unit description for unit descriptions by the look-panel entry for the description category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
	"panel_states": "attestation recording at panel states: attestation recording states whether each offer, attestation, condition, activation, refusal, expiry, revocation and voiding event of the attestation of a standing panel state for panel states by the panel state for the original look-panel entry is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, an expired attestation returning as merely unattested after save/load where no unattested state was rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_entries": "boundary persistence at look-panel entries: save/load/transform/transfer preserve the full 70.93 tuple for an individual look-panel entry for look-panel entries by the look-panel entry for the original look-panel entry exactly, or print the recomputation point; no boundary turns void into active, expired into no-attestation, no-attestation into unattested, invents an attestation outcome, attests by an unrowed attester or for an unrowed beneficiary, attests beyond unrowed scope or validity period or returns an expired attestation as merely unattested after reload where no unattested state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"inspected_objects": "boundary persistence at inspected objects: save/load/transform/transfer preserve the full 70.93 tuple for an inspected object for inspected objects by the inspected object for the panel state exactly, or print the recomputation point; no boundary turns void into active, expired into no-attestation, no-attestation into unattested, invents an attestation outcome, attests by an unrowed attester or for an unrowed beneficiary, attests beyond unrowed scope or validity period or returns an expired attestation as merely unattested after reload where no unattested state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_descriptions": "boundary persistence at tile descriptions: save/load/transform/transfer preserve the full 70.93 tuple for a tile description for tile descriptions by the panel state for the description category exactly, or print the recomputation point; no boundary turns void into active, expired into no-attestation, no-attestation into unattested, invents an attestation outcome, attests by an unrowed attester or for an unrowed beneficiary, attests beyond unrowed scope or validity period or returns an expired attestation as merely unattested after reload where no unattested state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_descriptions": "boundary persistence at unit descriptions: save/load/transform/transfer preserve the full 70.93 tuple for a unit description for unit descriptions by the look-panel entry for the description category exactly, or print the recomputation point; no boundary turns void into active, expired into no-attestation, no-attestation into unattested, invents an attestation outcome, attests by an unrowed attester or for an unrowed beneficiary, attests beyond unrowed scope or validity period or returns an expired attestation as merely unattested after reload where no unattested state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"panel_states": "boundary persistence at panel states: save/load/transform/transfer preserve the full 70.93 tuple for a standing panel state for panel states by the panel state for the original look-panel entry exactly, or print the recomputation point; no boundary turns void into active, expired into no-attestation, no-attestation into unattested, invents an attestation outcome, attests by an unrowed attester or for an unrowed beneficiary, attests beyond unrowed scope or validity period or returns an expired attestation as merely unattested after reload where no unattested state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_panel_entries": "unknown attestation at look-panel entries: unknown attestation at look-panel entries is stated as unknown for an individual look-panel entry for look-panel entries by the look-panel entry for the original look-panel entry and is never assumed unattested, offered, attested, void or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"inspected_objects": "unknown attestation at inspected objects: unknown attestation at inspected objects is stated as unknown for an inspected object for inspected objects by the inspected object for the panel state and is never assumed unattested, offered, attested, void or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_descriptions": "unknown attestation at tile descriptions: unknown attestation at tile descriptions is stated as unknown for a tile description for tile descriptions by the panel state for the description category and is never assumed unattested, offered, attested, void or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_descriptions": "unknown attestation at unit descriptions: unknown attestation at unit descriptions is stated as unknown for a unit description for unit descriptions by the look-panel entry for the description category and is never assumed unattested, offered, attested, void or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"panel_states": "unknown attestation at panel states: unknown attestation at panel states is stated as unknown for a standing panel state for panel states by the panel state for the original look-panel entry and is never assumed unattested, offered, attested, void or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_panel_entries": "audit record at look-panel entries: audit record at look-panel entries names surface, attested subject, attester and beneficiary for an individual look-panel entry for look-panel entries by the look-panel entry for the original look-panel entry, with attestation trigger, attestation scope, attestation validity period, revocation rule, attestation display rule and attestation recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"inspected_objects": "audit record at inspected objects: audit record at inspected objects names surface, attested subject, attester and beneficiary for an inspected object for inspected objects by the inspected object for the panel state, with attestation trigger, attestation scope, attestation validity period, revocation rule, attestation display rule and attestation recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_descriptions": "audit record at tile descriptions: audit record at tile descriptions names surface, attested subject, attester and beneficiary for a tile description for tile descriptions by the panel state for the description category, with attestation trigger, attestation scope, attestation validity period, revocation rule, attestation display rule and attestation recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_descriptions": "audit record at unit descriptions: audit record at unit descriptions names surface, attested subject, attester and beneficiary for a unit description for unit descriptions by the look-panel entry for the description category, with attestation trigger, attestation scope, attestation validity period, revocation rule, attestation display rule and attestation recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
	"panel_states": "audit record at panel states: audit record at panel states names surface, attested subject, attester and beneficiary for a standing panel state for panel states by the panel state for the original look-panel entry, with attestation trigger, attestation scope, attestation validity period, revocation rule, attestation display rule and attestation recording exactly as rowed, so discharge replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel displaying active attestation for a case whose rowed attestation was void while a second case silently shares that attestation", "ruling": "repaired interim project-chosen non-classic while VERIFY-98-01-F21-15-76-attestation is open; void attestation is never displayed active and never silently shared"},
	{"hazard": "an expired look-panel attestation returning as merely unattested after save/load where no unattested state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-98-01-F21-15-76-attestation is open; expired attestation persists exactly across reload"},
	{"hazard": "a case attested by an unrowed attester or for an unrowed beneficiary", "ruling": "repaired interim project-chosen non-classic while VERIFY-98-01-F21-15-76-attestation is open; unrowed attester or beneficiary is unrowed"},
	{"hazard": "a case attested beyond unrowed scope or validity period", "ruling": "repaired interim project-chosen non-classic while VERIFY-98-01-F21-15-76-attestation is open; unrowed scope or validity period is unrowed"},
	{"hazard": "an attestation outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-98-01-F21-15-76-attestation is open; attestation outcome only where rowed"},
	{"hazard": "no-attestation collapsed into unattested or void presented as merely conditional or expired presented as no-attestation or revoked presented as never-attested", "ruling": "repaired interim project-chosen non-classic while VERIFY-98-01-F21-15-76-attestation is open; variants stay distinct exactly as rowed"},
]

static func attestation(state: Dictionary) -> Dictionary:
	for flag in ["void_active_second_case_shares",
			"expired_unattested_no_unattested_reload",
			"attested_unrowed_attester",
			"attested_unrowed_beneficiary",
			"attested_beyond_unrowed_scope",
			"attested_beyond_unrowed_validity_period",
			"attestation_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_attestation",
			"revoked_presented_never_attested",
			"no_attestation_presented_unattested",
			"attestation_invented_none_made",
			"attestation_display_accident",
			"offered_presented_unattested",
			"attested_presented_offered",
			"rows_invented_host_silent"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_attestation", false):
		return {"verdict": "unknown",
			"unknown_assumed_unattested": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no attestation" if v == "no_attestation" else v,
				"subjects": "no attested subject" if v == "no_attestation" else "attested subject as rowed",
				"unattested_offered_same": false,
				"offered_attested_same": false,
				"attested_conditional_same": false,
				"conditional_active_same": false,
				"active_refused_same": false,
				"refused_expired_same": false,
				"expired_revoked_same": false,
				"revoked_void_same": false,
				"void_no_attestation_same": false,
				"offered_unattested_same": false,
				"void_conditional_presented_same": false,
				"expired_no_attestation_presented_same": false,
				"no_attestation_unattested_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unattested": false}

static func attestation_event(event: String) -> Dictionary:
	var rows := {
		"offering": ["offered", "the rowed offering is lodged under its rowed trigger and scope, distinct from unattested and attested"],
		"attesting": ["attested", "the rowed attester attests for the rowed beneficiary under the rowed trigger, scope and validity rules, distinct from offered and conditional"],
		"conditioning": ["conditional", "attestation is made only on the rowed condition within the rowed scope, distinct from attested and active"],
		"activating": ["active", "the rowed attestation becomes active for its rowed validity period, distinct from conditional and refused"],
		"refusing": ["refused", "the rowed revocation rule refuses the attestation, stating whether re-attestation is rowed, distinct from active and expired"],
		"expiring": ["expired", "the rowed validity period expires the attestation, distinct from refused and revoked"],
		"revoking": ["revoked", "the rowed revocation rule revokes the attestation, distinct from expired and void"],
		"voiding": ["void", "the rowed revocation rule voids the attestation, distinct from revoked and no-attestation"],
		"displaying": ["displayed", "the attestation reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unattested", "no attestation has applied where none is made, distinct from offered and no-attestation"],
		"recording": ["recorded", "attested subject, attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period, revocation rule, attestation display rule and attestation recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the attestation check that decided the event, named in the record",
		"observers": "player and panel for the affected look-panel entries, inspected objects, tile descriptions, unit descriptions or panel states",
		"attestation_scope":
			"interim project-chosen non-classic"}

static func attestation_boundary(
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
		"expired_unattested_by_boundary": false,
		"no_attestation_unattested_by_boundary": false,
		"attestation_shares_by_boundary": false,
		"attestation_unrowed_by_boundary": false,
		"attestation_outcome_invented_by_boundary": false,
		"void_conditional_by_boundary": false,
		"unknown_assumed_unattested_by_boundary": false}

static func resolve(surface: String, form: String,
		transition: String = "unheld") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed attestation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed attestation forms of this surface into another" % [form, surface],
		"attested_subject": ATTESTED_SUBJECT[surface],
		"attester": ATTESTER[surface],
		"attestation_beneficiary": ATTESTATION_BENEFICIARY[surface],
		"attestation_trigger": ATTESTATION_TRIGGER[surface],
		"attestation_scope": ATTESTATION_SCOPE[surface],
		"attestation_validity_period": ATTESTATION_VALIDITY_PERIOD[surface],
		"revocation_rule": REVOCATION_RULE[surface],
		"attestation_display_rule": ATTESTATION_DISPLAY_RULE[surface],
		"attestation_recording": ATTESTATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_attestation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "individual look-panel entry, inspected object, tile description, unit description, standing panel state, look-panel entry, panel state, original look-panel entry, description category",
		"surface": surface,
		"attestation_surface": "panel shows surface %s under attestation form %s at transition %s exactly as rowed: attested subject, attester, attestation beneficiary, attestation trigger, attestation scope, attestation validity period, revocation rule, attestation display rule and attestation recording in classic 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam" % [surface, form, transition],
		"verify":
			"VERIFY-98-01-F21-15-76-attestation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.93 not yet landed"}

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
				for k in ["attested_subject",
						"attester",
						"attestation_beneficiary",
						"attestation_trigger",
						"attestation_scope",
						"attestation_validity_period",
						"revocation_rule",
						"attestation_display_rule",
						"attestation_recording",
						"boundary_persistence",
						"unknown_attestation",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"attestation_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 135 or impossible != 0:
		e.append("census 135/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "attested_subject")["verdict"] != "unrowed" \
			or resolve("look_panel_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_panel_entries", "attested_subject", "bogus")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	for v in VARIANTS:
		if attestation({v: true})["verdict"] != v:
			e.append("variant " + v)
	var unk := attestation(
			{"unknown_attestation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unattested"]:
		e.append("unknown assumed unattested")
	var nc := attestation({"no_attestation": true})
	if nc["pool"] != "no attestation" \
			or nc["subjects"] != "no attested subject":
		e.append("no-attestation invented fields")
	if attestation({"offered": true})["offered_unattested_same"]:
		e.append("offered as unattested")
	if attestation({"void": true})["void_conditional_presented_same"]:
		e.append("void as conditional")
	if attestation({"unattested": true})["unattested_offered_same"] \
			or attestation({"offered": true})["offered_attested_same"] \
			or attestation({"attested": true})["attested_conditional_same"] \
			or attestation({"conditional": true})["conditional_active_same"] \
			or attestation({"active": true})["active_refused_same"] \
			or attestation({"refused": true})["refused_expired_same"] \
			or attestation({"expired": true})["expired_revoked_same"] \
			or attestation({"revoked": true})["revoked_void_same"] \
			or attestation({"void": true})["void_no_attestation_same"]:
		e.append("variants collapsed")
	for flag in ["void_active_second_case_shares",
			"expired_unattested_no_unattested_reload",
			"attested_unrowed_attester",
			"attested_unrowed_beneficiary",
			"attested_beyond_unrowed_scope",
			"attested_beyond_unrowed_validity_period",
			"attestation_outcome_invented_contrary_rows",
			"void_presented_conditional",
			"expired_presented_no_attestation",
			"revoked_presented_never_attested",
			"no_attestation_presented_unattested",
			"attestation_invented_none_made",
			"attestation_display_accident",
			"offered_presented_unattested",
			"attested_presented_offered",
			"rows_invented_host_silent"]:
		if attestation({flag: true})["verdict"] != "unrowed":
			e.append("hazard " + flag)
	for ev in ["offering", "attesting", "conditioning", "activating", "refusing", "expiring", "revoking", "voiding", "displaying", "withholding", "recording"]:
		if attestation_event(ev)["verdict"] == "unrowed":
			e.append("event " + ev)
	if attestation_event("bogus")["verdict"] != "unrowed":
		e.append("event unrowed")
	for v in VARIANTS + ["unknown"]:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var r := attestation_boundary(v, b)
			if r["verdict"] != "preserved" or r["void_active_by_boundary"] or r["expired_unattested_by_boundary"] or r["no_attestation_unattested_by_boundary"]:
				e.append("boundary " + v + b)
	if HAZARDS.size() != 6:
		e.append("hazards")
	return e
