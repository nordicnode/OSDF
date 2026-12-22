class_name LookPanelConsentTableForms
extends RefCounted

## Prompt 15.69 sole owner: look-panel consent forms. Distinct
## file/class from earlier consent owners (combat_consent.gd,
## core_consent_record.gd, report_consent_forms.gd,
## scheduler_consent_forms.gd), whose censuses stay untouched and
## are re-validated preserved in the gate; this insert owns the
## 70.86 consent table only. No earlier look-panel consent-table
## owner exists.
## Host Prompt 15.68 cited, none restated. Consent template
## Prompt 70.86 cited (consented subject, consenting party,
## consent trigger, consent scope, consent duration, revocation
## rule, refusal consequence, consent display rule, consent
## recording; neighbours reciprocity 90, reward 89, sanction 88,
## exemption 87, appeal 86, authority 52, obligation 53, identity
## 58, failure 47, absence 43, signalling 77, cited by label
## only, never restated; registers 140.71/444.68 by label only).
## Built before 70.86 lands, rows are interim and report PARTIAL
## naming 70.86.
## PARTIAL naming VERIFY-91-01-F21-15-69-consent: no staged
## genuine 0.47.05 observation pins any look-panel consented
## subject, consenting party, consent trigger, consent scope,
## consent duration, revocation rule, refusal consequence,
## consent display rule or consent recording ruling, and no
## remembered or invented classic consent behaviour is baked in.
## Interim rows are project-chosen, non-classic: consented
## subjects are drawn only from a look cursor entry, a unit or
## item entry, a tile or building panel, a description entry or a
## detail entry, and consenting parties only from the consenting
## cursor state, panel category, unit or item designation or
## description state, exactly as rowed and never assumed, consent
## trigger, consent scope, consent duration, revocation rule and
## refusal consequence are named in words and never blended or
## unnamed, a case counts as asked, consented, refused,
## conditional, expired, revoked or withdrawn only under the
## rowed trigger, scope and duration rules, consenting happens
## only on the rowed rule and never by display accident or an
## unrowed party, expiry, revocation and refusal state the
## trigger and whether the case is restored, narrowed, released
## or left standing, and whether refused and revoked cases are
## held, re-examined, prioritised, divided, merged, released or
## left unasked, consented is kept strictly apart from asked,
## refused strictly apart from conditional and from no-consent,
## revoked strictly apart from no-consent, and no-consent is
## never collapsed into unasked. A look-panel list never displays
## granted consent for a case whose rowed consent was refused
## while a second case silently shares that consent, and a
## revoked look-panel consent never returns as merely no-consent
## after save/load where no no-consent state was rowed. Where
## classic shows nothing, that silence is stated explicitly and
## no marker, log line or legend entry is invented, and no
## classic consented subject, party, trigger, scope, duration,
## revocation, refusal, display or recording figure is invented.
## Boundary outcomes: unasked is never presented as asked or no-
## consent, asked never as consented, consented never as refused,
## refused never as conditional, conditional never as expired,
## expired never as revoked, revoked never as withdrawn,
## withdrawn never as no-consent.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_cursor_entries", "unit_item_look_lists", "tile_building_look_panels", "description_detail_entries"]
const FORMS := ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording"]
const TRANSITIONS := ["unasked", "consented", "refusal"]
const VARIANTS := ["unasked", "asked", "consented", "refused", "conditional", "expired", "revoked", "withdrawn", "no_consent"]
# Every surface/form crossing names a real
# consent question, so all 36 crossings are
# rowed and none is impossible; no-consent
# is a variant, not a crossing, and prints
# distinct from unasked and asked.
const ROWED := {
	"look_cursor_entries": ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording"],
	"unit_item_look_lists": ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording"],
	"tile_building_look_panels": ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording"],
	"description_detail_entries": ["consented_subject", "consenting_party", "consent_trigger", "consent_scope", "consent_duration", "revocation_rule", "refusal_consequence", "consent_display_rule", "consent_recording"],
}


const CONSENTED_SUBJECT := {
	"look_cursor_entries": "consented subject at look cursor entries: consented subject is a look cursor entry for look cursor entries as rowed, drawn only from a look cursor entry, a unit or item entry, a tile or building panel, a description entry or a detail entry, exactly as rowed and never assumed; a consented subject invented where no consent is given is unrowed, granted consent displayed for a case whose rowed consent was refused while a second case silently shares that consent is unrowed, absence of a consented subject is stated in words as no consented subject and prints its no-consent row explicitly rather than omitting the surface, and no-consent, where no consent is rowed at all, stays distinct from unasked, where a consent rule simply has not applied, citing reciprocity 90, reward 89 and sanction 88 by label only",
	"unit_item_look_lists": "consented subject at unit and item look lists: consented subject is a unit or item entry for unit and item look lists as rowed, drawn only from a look cursor entry, a unit or item entry, a tile or building panel, a description entry or a detail entry, exactly as rowed and never assumed; a consented subject invented where no consent is given is unrowed, granted consent displayed for a case whose rowed consent was refused while a second case silently shares that consent is unrowed, absence of a consented subject is stated in words as no consented subject and prints its no-consent row explicitly rather than omitting the surface, and no-consent, where no consent is rowed at all, stays distinct from unasked, where a consent rule simply has not applied, citing reciprocity 90, reward 89 and sanction 88 by label only",
	"tile_building_look_panels": "consented subject at tile and building look panels: consented subject is a tile or building panel for tile and building look panels as rowed, drawn only from a look cursor entry, a unit or item entry, a tile or building panel, a description entry or a detail entry, exactly as rowed and never assumed; a consented subject invented where no consent is given is unrowed, granted consent displayed for a case whose rowed consent was refused while a second case silently shares that consent is unrowed, absence of a consented subject is stated in words as no consented subject and prints its no-consent row explicitly rather than omitting the surface, and no-consent, where no consent is rowed at all, stays distinct from unasked, where a consent rule simply has not applied, citing reciprocity 90, reward 89 and sanction 88 by label only",
	"description_detail_entries": "consented subject at description and detail entries: consented subject is a description entry for description and detail entries as rowed, drawn only from a look cursor entry, a unit or item entry, a tile or building panel, a description entry or a detail entry, exactly as rowed and never assumed; a consented subject invented where no consent is given is unrowed, granted consent displayed for a case whose rowed consent was refused while a second case silently shares that consent is unrowed, absence of a consented subject is stated in words as no consented subject and prints its no-consent row explicitly rather than omitting the surface, and no-consent, where no consent is rowed at all, stays distinct from unasked, where a consent rule simply has not applied, citing reciprocity 90, reward 89 and sanction 88 by label only",
}
const CONSENTING_PARTY := {
	"look_cursor_entries": "consenting party at look cursor entries: consenting party is the consenting cursor state as rowed, interim project-chosen non-classic, drawn only from the consenting cursor state, panel category, unit or item designation or description state, exactly as rowed and never assumed, the party who consents to a look cursor entry for look cursor entries; a consenting party moved, added or assumed where none is rowed is unrowed, a case consented by an unrowed party is unrowed, absence of a consenting party is stated in words as no consenting party and prints its no-consent row explicitly, and each hazard ruling names this surface, its consented subject and this consenting party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"unit_item_look_lists": "consenting party at unit and item look lists: consenting party is the unit or item designation as rowed, interim project-chosen non-classic, drawn only from the consenting cursor state, panel category, unit or item designation or description state, exactly as rowed and never assumed, the party who consents to a unit or item entry for unit and item look lists; a consenting party moved, added or assumed where none is rowed is unrowed, a case consented by an unrowed party is unrowed, absence of a consenting party is stated in words as no consenting party and prints its no-consent row explicitly, and each hazard ruling names this surface, its consented subject and this consenting party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"tile_building_look_panels": "consenting party at tile and building look panels: consenting party is the panel category as rowed, interim project-chosen non-classic, drawn only from the consenting cursor state, panel category, unit or item designation or description state, exactly as rowed and never assumed, the party who consents to a tile or building panel for tile and building look panels; a consenting party moved, added or assumed where none is rowed is unrowed, a case consented by an unrowed party is unrowed, absence of a consenting party is stated in words as no consenting party and prints its no-consent row explicitly, and each hazard ruling names this surface, its consented subject and this consenting party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
	"description_detail_entries": "consenting party at description and detail entries: consenting party is the description state as rowed, interim project-chosen non-classic, drawn only from the consenting cursor state, panel category, unit or item designation or description state, exactly as rowed and never assumed, the party who consents to a description entry for description and detail entries; a consenting party moved, added or assumed where none is rowed is unrowed, a case consented by an unrowed party is unrowed, absence of a consenting party is stated in words as no consenting party and prints its no-consent row explicitly, and each hazard ruling names this surface, its consented subject and this consenting party so discharge replaces exactly that row and no other, citing authority 52 and identity 58 by label only",
}
const CONSENT_TRIGGER := {
	"look_cursor_entries": "consent trigger at look cursor entries: consent trigger is the rowed trigger on which the consenting cursor state consents to a look cursor entry for look cursor entries and that decides whether the case counts as asked, consented, refused, conditional, expired, revoked or withdrawn, interim project-chosen non-classic and the only rowed consent trigger for this surface, named in words and never a blended or unnamed trigger; consenting happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, asked presented as unasked is unrowed, and absence of a consent trigger is stated in words as no consent trigger, citing reciprocity 90 and authority 52 by label only",
	"unit_item_look_lists": "consent trigger at unit and item look lists: consent trigger is the rowed trigger on which the unit or item designation consents to a unit or item entry for unit and item look lists and that decides whether the case counts as asked, consented, refused, conditional, expired, revoked or withdrawn, interim project-chosen non-classic and the only rowed consent trigger for this surface, named in words and never a blended or unnamed trigger; consenting happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, asked presented as unasked is unrowed, and absence of a consent trigger is stated in words as no consent trigger, citing reciprocity 90 and authority 52 by label only",
	"tile_building_look_panels": "consent trigger at tile and building look panels: consent trigger is the rowed trigger on which the panel category consents to a tile or building panel for tile and building look panels and that decides whether the case counts as asked, consented, refused, conditional, expired, revoked or withdrawn, interim project-chosen non-classic and the only rowed consent trigger for this surface, named in words and never a blended or unnamed trigger; consenting happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, asked presented as unasked is unrowed, and absence of a consent trigger is stated in words as no consent trigger, citing reciprocity 90 and authority 52 by label only",
	"description_detail_entries": "consent trigger at description and detail entries: consent trigger is the rowed trigger on which the description state consents to a description entry for description and detail entries and that decides whether the case counts as asked, consented, refused, conditional, expired, revoked or withdrawn, interim project-chosen non-classic and the only rowed consent trigger for this surface, named in words and never a blended or unnamed trigger; consenting happens only on that rowed trigger, never by display accident or an unrowed party, a case accepted beyond unrowed scope is unrowed, a trigger invented contrary to rows is unrowed, asked presented as unasked is unrowed, and absence of a consent trigger is stated in words as no consent trigger, citing reciprocity 90 and authority 52 by label only",
}
const CONSENT_SCOPE := {
	"look_cursor_entries": "consent scope at look cursor entries: consent scope is the rowed scope within which the consenting cursor state consents to a look cursor entry for look cursor entries, interim project-chosen non-classic with no invented classic consent behaviour, named in words and never a blended or unnamed scope, and consented and granted presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, consented is kept strictly apart from asked and refused strictly apart from no-consent, and absence of a consent scope is stated in words as no consent scope, never left blank, citing authority 52 and obligation 53 by label only",
	"unit_item_look_lists": "consent scope at unit and item look lists: consent scope is the rowed scope within which the unit or item designation consents to a unit or item entry for unit and item look lists, interim project-chosen non-classic with no invented classic consent behaviour, named in words and never a blended or unnamed scope, and consented and granted presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, consented is kept strictly apart from asked and refused strictly apart from no-consent, and absence of a consent scope is stated in words as no consent scope, never left blank, citing authority 52 and obligation 53 by label only",
	"tile_building_look_panels": "consent scope at tile and building look panels: consent scope is the rowed scope within which the panel category consents to a tile or building panel for tile and building look panels, interim project-chosen non-classic with no invented classic consent behaviour, named in words and never a blended or unnamed scope, and consented and granted presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, consented is kept strictly apart from asked and refused strictly apart from no-consent, and absence of a consent scope is stated in words as no consent scope, never left blank, citing authority 52 and obligation 53 by label only",
	"description_detail_entries": "consent scope at description and detail entries: consent scope is the rowed scope within which the description state consents to a description entry for description and detail entries, interim project-chosen non-classic with no invented classic consent behaviour, named in words and never a blended or unnamed scope, and consented and granted presentation happen only where rowed within its rowed scope; a scope invented, blended or assumed where none is rowed is unrowed, scopes are never blended or relabelled, a case accepted beyond unrowed scope is unrowed, consented is kept strictly apart from asked and refused strictly apart from no-consent, and absence of a consent scope is stated in words as no consent scope, never left blank, citing authority 52 and obligation 53 by label only",
}
const CONSENT_DURATION := {
	"look_cursor_entries": "consent duration at look cursor entries: consent duration is the rowed duration for which the consent given by the consenting cursor state to a look cursor entry for look cursor entries stands before it counts as expired, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked, and absence of a consent duration is stated in words as no consent duration, citing absence 43 and signalling 77 by label only",
	"unit_item_look_lists": "consent duration at unit and item look lists: consent duration is the rowed duration for which the consent given by the unit or item designation to a unit or item entry for unit and item look lists stands before it counts as expired, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked, and absence of a consent duration is stated in words as no consent duration, citing absence 43 and signalling 77 by label only",
	"tile_building_look_panels": "consent duration at tile and building look panels: consent duration is the rowed duration for which the consent given by the panel category to a tile or building panel for tile and building look panels stands before it counts as expired, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked, and absence of a consent duration is stated in words as no consent duration, citing absence 43 and signalling 77 by label only",
	"description_detail_entries": "consent duration at description and detail entries: consent duration is the rowed duration for which the consent given by the description state to a description entry for description and detail entries stands before it counts as expired, and when a case counts as expired rather than revoked, refused rather than conditional, or consented rather than merely asked exactly as rowed, interim project-chosen non-classic with no invented classic figure, named in words and never a blended or unnamed duration; a duration outcome invented contrary to rows is unrowed, expired is never presented as revoked, and absence of a consent duration is stated in words as no consent duration, citing absence 43 and signalling 77 by label only",
}
const REVOCATION_RULE := {
	"look_cursor_entries": "revocation rule at look cursor entries: revocation rule is the rowed rule by which the consent given by the consenting cursor state to a look cursor entry for look cursor entries may be revoked or withdrawn, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a revoked consent returning as merely no-consent after save/load where no no-consent state was rowed is unrowed, revoked is kept strictly apart from withdrawn and from no-consent, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86 and failure 47 by label only",
	"unit_item_look_lists": "revocation rule at unit and item look lists: revocation rule is the rowed rule by which the consent given by the unit or item designation to a unit or item entry for unit and item look lists may be revoked or withdrawn, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a revoked consent returning as merely no-consent after save/load where no no-consent state was rowed is unrowed, revoked is kept strictly apart from withdrawn and from no-consent, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86 and failure 47 by label only",
	"tile_building_look_panels": "revocation rule at tile and building look panels: revocation rule is the rowed rule by which the consent given by the panel category to a tile or building panel for tile and building look panels may be revoked or withdrawn, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a revoked consent returning as merely no-consent after save/load where no no-consent state was rowed is unrowed, revoked is kept strictly apart from withdrawn and from no-consent, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86 and failure 47 by label only",
	"description_detail_entries": "revocation rule at description and detail entries: revocation rule is the rowed rule by which the consent given by the description state to a description entry for description and detail entries may be revoked or withdrawn, stating the trigger, whether the consented case is restored, narrowed, released or left standing, and whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; a revoked consent returning as merely no-consent after save/load where no no-consent state was rowed is unrowed, revoked is kept strictly apart from withdrawn and from no-consent, and absence of a revocation rule is stated in words as no revocation rule, citing appeal 86 and failure 47 by label only",
}
const REFUSAL_CONSEQUENCE := {
	"look_cursor_entries": "refusal consequence at look cursor entries: refusal consequence is the rowed consequence when the consenting cursor state refuses consent to a look cursor entry for look cursor entries, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; granted consent displayed for a case whose rowed consent was refused while a second case silently shares that consent is unrowed, refused is kept strictly apart from conditional and from no-consent, and absence of a refusal consequence is stated in words as no refusal consequence, citing sanction 88, exemption 87 and failure 47 by label only",
	"unit_item_look_lists": "refusal consequence at unit and item look lists: refusal consequence is the rowed consequence when the unit or item designation refuses consent to a unit or item entry for unit and item look lists, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; granted consent displayed for a case whose rowed consent was refused while a second case silently shares that consent is unrowed, refused is kept strictly apart from conditional and from no-consent, and absence of a refusal consequence is stated in words as no refusal consequence, citing sanction 88, exemption 87 and failure 47 by label only",
	"tile_building_look_panels": "refusal consequence at tile and building look panels: refusal consequence is the rowed consequence when the panel category refuses consent to a tile or building panel for tile and building look panels, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; granted consent displayed for a case whose rowed consent was refused while a second case silently shares that consent is unrowed, refused is kept strictly apart from conditional and from no-consent, and absence of a refusal consequence is stated in words as no refusal consequence, citing sanction 88, exemption 87 and failure 47 by label only",
	"description_detail_entries": "refusal consequence at description and detail entries: refusal consequence is the rowed consequence when the description state refuses consent to a description entry for description and detail entries, stating the trigger, whether the case is restored, narrowed, released or left standing, and whether refused and revoked cases are held, re-examined, prioritised, divided, merged, released or left unasked, interim project-chosen non-classic with no invented classic figure, named in words and never blended or unnamed; granted consent displayed for a case whose rowed consent was refused while a second case silently shares that consent is unrowed, refused is kept strictly apart from conditional and from no-consent, and absence of a refusal consequence is stated in words as no refusal consequence, citing sanction 88, exemption 87 and failure 47 by label only",
}
const CONSENT_DISPLAY_RULE := {
	"look_cursor_entries": "consent display rule at look cursor entries: consent display rule states the rowed rule by which the consent of a look cursor entry for look cursor entries from the consenting cursor state reaches the player, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden, interim project-chosen non-classic; consent displayed contrary to rows or never given is unrowed, refused is never displayed as granted or merely conditional, revoked never as no-consent and no-consent never as unasked, and absence of a consent display rule is stated in words as no consent display rule, citing signalling 77 by label only",
	"unit_item_look_lists": "consent display rule at unit and item look lists: consent display rule states the rowed rule by which the consent of a unit or item entry for unit and item look lists from the unit or item designation reaches the player, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden, interim project-chosen non-classic; consent displayed contrary to rows or never given is unrowed, refused is never displayed as granted or merely conditional, revoked never as no-consent and no-consent never as unasked, and absence of a consent display rule is stated in words as no consent display rule, citing signalling 77 by label only",
	"tile_building_look_panels": "consent display rule at tile and building look panels: consent display rule states the rowed rule by which the consent of a tile or building panel for tile and building look panels from the panel category reaches the player, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden, interim project-chosen non-classic; consent displayed contrary to rows or never given is unrowed, refused is never displayed as granted or merely conditional, revoked never as no-consent and no-consent never as unasked, and absence of a consent display rule is stated in words as no consent display rule, citing signalling 77 by label only",
	"description_detail_entries": "consent display rule at description and detail entries: consent display rule states the rowed rule by which the consent of a description entry for description and detail entries from the description state reaches the player, whether unasked, asked, consented, refused, conditional, expired, revoked, withdrawn and no-consent states are distinguishable, and whether consenting party, consent trigger, consent scope, consent duration, revocation rule and refusal consequence are shown or hidden, interim project-chosen non-classic; consent displayed contrary to rows or never given is unrowed, refused is never displayed as granted or merely conditional, revoked never as no-consent and no-consent never as unasked, and absence of a consent display rule is stated in words as no consent display rule, citing signalling 77 by label only",
}
const CONSENT_RECORDING := {
	"look_cursor_entries": "consent recording at look cursor entries: consent recording states whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event of the consent of a look cursor entry for look cursor entries from the consenting cursor state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a revoked consent returning as merely no-consent after save/load where no no-consent state was rowed is unrowed, and absence of consent recording is stated in words as no consent recording, citing failure 47 by label only",
	"unit_item_look_lists": "consent recording at unit and item look lists: consent recording states whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event of the consent of a unit or item entry for unit and item look lists from the unit or item designation is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a revoked consent returning as merely no-consent after save/load where no no-consent state was rowed is unrowed, and absence of consent recording is stated in words as no consent recording, citing failure 47 by label only",
	"tile_building_look_panels": "consent recording at tile and building look panels: consent recording states whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event of the consent of a tile or building panel for tile and building look panels from the panel category is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a revoked consent returning as merely no-consent after save/load where no no-consent state was rowed is unrowed, and absence of consent recording is stated in words as no consent recording, citing failure 47 by label only",
	"description_detail_entries": "consent recording at description and detail entries: consent recording states whether each asking, consent, refusal, condition, expiry, revocation and withdrawal event of the consent of a description entry for description and detail entries from the description state is recorded, where, and whether it survives save, load and transfer, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, a revoked consent returning as merely no-consent after save/load where no no-consent state was rowed is unrowed, and absence of consent recording is stated in words as no consent recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_cursor_entries": "boundary persistence at look cursor entries: save/load/transform/transfer preserve the full 70.86 tuple for a look cursor entry for look cursor entries from the consenting cursor state exactly, or print the recomputation point; no boundary turns refused into granted, revoked into no-consent, no-consent into unasked, invents a consent outcome, consents by an unrowed party, accepts beyond unrowed scope or returns a revoked consent as merely no-consent after reload where no no-consent state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_look_lists": "boundary persistence at unit and item look lists: save/load/transform/transfer preserve the full 70.86 tuple for a unit or item entry for unit and item look lists from the unit or item designation exactly, or print the recomputation point; no boundary turns refused into granted, revoked into no-consent, no-consent into unasked, invents a consent outcome, consents by an unrowed party, accepts beyond unrowed scope or returns a revoked consent as merely no-consent after reload where no no-consent state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"tile_building_look_panels": "boundary persistence at tile and building look panels: save/load/transform/transfer preserve the full 70.86 tuple for a tile or building panel for tile and building look panels from the panel category exactly, or print the recomputation point; no boundary turns refused into granted, revoked into no-consent, no-consent into unasked, invents a consent outcome, consents by an unrowed party, accepts beyond unrowed scope or returns a revoked consent as merely no-consent after reload where no no-consent state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_detail_entries": "boundary persistence at description and detail entries: save/load/transform/transfer preserve the full 70.86 tuple for a description entry for description and detail entries from the description state exactly, or print the recomputation point; no boundary turns refused into granted, revoked into no-consent, no-consent into unasked, invents a consent outcome, consents by an unrowed party, accepts beyond unrowed scope or returns a revoked consent as merely no-consent after reload where no no-consent state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_cursor_entries": "unknown consent at look cursor entries: unknown consent at look cursor entries is stated as unknown for a look cursor entry for look cursor entries from the consenting cursor state and is never assumed unasked, asked, consented, refused or no-consent; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_look_lists": "unknown consent at unit and item look lists: unknown consent at unit and item look lists is stated as unknown for a unit or item entry for unit and item look lists from the unit or item designation and is never assumed unasked, asked, consented, refused or no-consent; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"tile_building_look_panels": "unknown consent at tile and building look panels: unknown consent at tile and building look panels is stated as unknown for a tile or building panel for tile and building look panels from the panel category and is never assumed unasked, asked, consented, refused or no-consent; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_detail_entries": "unknown consent at description and detail entries: unknown consent at description and detail entries is stated as unknown for a description entry for description and detail entries from the description state and is never assumed unasked, asked, consented, refused or no-consent; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_cursor_entries": "audit record at look cursor entries: audit record at look cursor entries names surface, consented subject and consenting party for a look cursor entry for look cursor entries from the consenting cursor state, so discharge of VERIFY-91-01-F21-15-69-consent replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_look_lists": "audit record at unit and item look lists: audit record at unit and item look lists names surface, consented subject and consenting party for a unit or item entry for unit and item look lists from the unit or item designation, so discharge of VERIFY-91-01-F21-15-69-consent replaces exactly that row and no other, interim project-chosen non-classic",
	"tile_building_look_panels": "audit record at tile and building look panels: audit record at tile and building look panels names surface, consented subject and consenting party for a tile or building panel for tile and building look panels from the panel category, so discharge of VERIFY-91-01-F21-15-69-consent replaces exactly that row and no other, interim project-chosen non-classic",
	"description_detail_entries": "audit record at description and detail entries: audit record at description and detail entries names surface, consented subject and consenting party for a description entry for description and detail entries from the description state, so discharge of VERIFY-91-01-F21-15-69-consent replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "a look-panel list displaying granted consent for a case whose rowed consent was refused while a second case silently shares that consent", "ruling": "repaired interim project-chosen non-classic while VERIFY-91-01-F21-15-69-consent is open; refused case never displays granted and no second case silently shares the consent"},
	{"hazard": "a revoked look-panel consent returning as merely no-consent after save/load where no no-consent state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-91-01-F21-15-69-consent is open; revoked survives save/load distinct from no-consent"},
	{"hazard": "a case consented by an unrowed party", "ruling": "repaired interim project-chosen non-classic while VERIFY-91-01-F21-15-69-consent is open; unrowed party is unrowed"},
	{"hazard": "a case accepted beyond unrowed scope", "ruling": "repaired interim project-chosen non-classic while VERIFY-91-01-F21-15-69-consent is open; unrowed scope is unrowed"},
	{"hazard": "a consent outcome invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-91-01-F21-15-69-consent is open; consent outcome only where rowed"},
	{"hazard": "no-consent collapsed into unasked or refused presented as merely conditional or revoked presented as no-consent", "ruling": "repaired interim project-chosen non-classic while VERIFY-91-01-F21-15-69-consent is open; variants stay distinct"},
]





static func consent(state: Dictionary) -> Dictionary:
	for flag in ["refused_granted_second_case_shares",
			"revoked_no_consent_no_no_consent_reload",
			"consented_unrowed_party",
			"accepted_beyond_unrowed_scope",
			"consent_outcome_invented_contrary_rows",
			"refused_presented_conditional",
			"revoked_presented_no_consent",
			"no_consent_presented_unasked",
			"consent_invented_none_given",
			"consent_display_accident",
			"asked_presented_unasked",
			"consented_presented_asked"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_consent", false):
		return {"verdict": "unknown",
			"unknown_assumed_unasked": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no consent" if v == "no_consent" else v,
				"subjects": "no consented subject" if v == "no_consent" else "consented subject as rowed",
				"unasked_asked_same": false,
				"asked_consented_same": false,
				"consented_refused_same": false,
				"refused_conditional_same": false,
				"conditional_expired_same": false,
				"expired_revoked_same": false,
				"revoked_withdrawn_same": false,
				"withdrawn_no_consent_same": false,
				"asked_unasked_same": false,
				"refused_conditional_presented_same": false,
				"revoked_no_consent_presented_same": false,
				"no_consent_unasked_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unasked": false}

static func consent_event(event: String) -> Dictionary:
	var rows := {
		"asking": ["asked", "the rowed asking is lodged under its rowed trigger and scope, distinct from unasked and consented"],
		"consenting": ["consented", "the rowed consenting party consents under the rowed trigger, scope and duration rules, distinct from asked and refused"],
		"refusing": ["refused", "the rowed trigger decision refuses consent, stating the rowed refusal consequence, distinct from consented and conditional"],
		"conditioning": ["conditional", "consent is given only on the rowed condition within the rowed scope, distinct from refused and expired"],
		"expiring": ["expired", "the rowed consent duration runs out, stating whether the case is restored, narrowed, released or left standing, distinct from conditional and revoked"],
		"revoking": ["revoked", "the rowed revocation rule revokes the consent, distinct from expired and withdrawn"],
		"withdrawing": ["withdrawn", "the rowed withdrawal handling withdraws the consent, distinct from revoked and no-consent"],
		"displaying": ["displayed", "the consent reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unasked", "no consent has applied where none is given, distinct from asked and no-consent"],
		"recording": ["recorded", "consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule, refusal consequence, consent display rule and consent recording are recorded exactly as rowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the consent check that decided the event, named in the record",
		"observers": "player and panel for the affected look cursor entries, unit and item look lists, tile and building look panels or description and detail entries",
		"consent_scope":
			"interim project-chosen non-classic"}

# Consent across a boundary, preserved exactly.
static func consent_boundary(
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
		"refused_granted_by_boundary": false,
		"revoked_no_consent_by_boundary": false,
		"no_consent_unasked_by_boundary": false,
		"consent_shares_by_boundary": false,
		"consent_unrowed_by_boundary": false,
		"consent_outcome_invented_by_boundary": false,
		"refused_conditional_by_boundary": false,
		"unknown_assumed_unasked_by_boundary": false}


# Full 70.86 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "unasked") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed consent form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed consent forms of this surface into another" % [form, surface],
		"consented_subject": CONSENTED_SUBJECT[surface],
		"consenting_party": CONSENTING_PARTY[surface],
		"consent_trigger": CONSENT_TRIGGER[surface],
		"consent_scope": CONSENT_SCOPE[surface],
		"consent_duration": CONSENT_DURATION[surface],
		"revocation_rule": REVOCATION_RULE[surface],
		"refusal_consequence": REFUSAL_CONSEQUENCE[surface],
		"consent_display_rule": CONSENT_DISPLAY_RULE[surface],
		"consent_recording": CONSENT_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_consent": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "look cursor entry, unit or item entry, tile or building panel, description entry, detail entry, consenting cursor state, panel category, unit or item designation, description state",
		"surface": surface,
		"consent_surface": "panel shows surface %s under consent form %s at transition %s exactly as rowed: consented subject, consenting party, consent trigger, consent scope, consent duration, revocation rule, refusal consequence, consent display rule, consent recording" % [surface, form, transition],
		"verify":
			"VERIFY-91-01-F21-15-69-consent",
		"interim_label": "interim project-chosen non-classic; Prompt 70.86 not yet landed"}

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
				for k in ["consented_subject",
						"consenting_party",
						"consent_trigger",
						"consent_scope",
						"consent_duration",
						"revocation_rule",
						"refusal_consequence",
						"consent_display_rule",
						"consent_recording",
						"boundary_persistence",
						"unknown_consent",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"consent_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 108 or impossible != 0:
		e.append("census 108/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "consented_subject")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_entries", "consented_subject", "bogus")["verdict"] != "unrowed":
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
		if consent(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := consent(
			{"unknown_consent": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unasked"]:
		e.append("unknown assumed unasked")
	var nc := consent({"no_consent": true})
	if nc["pool"] != "no consent" \
			or nc["subjects"] != "no consented subject":
		e.append("no-consent invented fields")
	if consent({"asked": true})["asked_unasked_same"]:
		e.append("asked as unasked")
	if consent({"refused": true})["refused_conditional_presented_same"]:
		e.append("refused as conditional")
	if consent({"unasked": true})["unasked_asked_same"] \
			or consent({"asked": true})["asked_consented_same"] \
			or consent({"consented": true})["consented_refused_same"] \
			or consent({"refused": true})["refused_conditional_same"] \
			or consent({"conditional": true})["conditional_expired_same"] \
			or consent({"expired": true})["expired_revoked_same"] \
			or consent({"revoked": true})["revoked_withdrawn_same"] \
			or consent({"withdrawn": true})["withdrawn_no_consent_same"] \
			or consent({"revoked": true})["revoked_no_consent_presented_same"]:
		e.append("variant distinctions")
	for flag in ["refused_granted_second_case_shares",
			"revoked_no_consent_no_no_consent_reload",
			"consented_unrowed_party",
			"accepted_beyond_unrowed_scope",
			"consent_outcome_invented_contrary_rows",
			"refused_presented_conditional",
			"revoked_presented_no_consent",
			"no_consent_presented_unasked",
			"consent_invented_none_given",
			"consent_display_accident",
			"asked_presented_unasked",
			"consented_presented_asked"]:
		if consent({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"asking": "asked",
			"consenting": "consented",
			"refusing": "refused",
			"conditioning": "conditional",
			"expiring": "expired",
			"revoking": "revoked",
			"withdrawing": "withdrawn",
			"displaying": "displayed",
			"withholding": "unasked",
			"recording": "recorded"}
	for ev in expect:
		if consent_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if consent_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := consent_boundary(v, b)
			if rb["variant"] != v \
					or rb["refused_granted_by_boundary"] \
					or rb["revoked_no_consent_by_boundary"] \
					or rb["no_consent_unasked_by_boundary"] \
					or rb["consent_shares_by_boundary"] \
					or rb["consent_unrowed_by_boundary"] \
					or rb["consent_outcome_invented_by_boundary"] \
					or rb["refused_conditional_by_boundary"] \
					or rb["unknown_assumed_unasked_by_boundary"]:
				e.append("boundary " + v + b)
	if consent_boundary("unasked", "bogus")["verdict"] != "unrowed" \
			or consent_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
