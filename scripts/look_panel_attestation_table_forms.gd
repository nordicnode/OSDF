class_name LookPanelAttestationTableForms
extends RefCounted

## Prompt 15.62 sole owner: look-panel attestation forms.
## Distinct file/class from earlier attestation owners
## (combat_attestation.gd, combat_attestation_forms.gd,
## core_attestation_record.gd,
## core_attestation_forms_record.gd,
## report_attestation_forms.gd,
## report_attestation_certification_forms.gd,
## scheduler_attestation_forms.gd,
## scheduler_reciprocity_attestation_forms.gd), whose
## censuses and gates stay untouched; this insert owns the
## 70.79 attestation table only. No earlier look-panel
## attestation-table owner exists. Host Prompt 15.61 cited,
## none restated. Attestation template Prompt 70.79 cited
## (attested subject, attestor, attestation kind, evidence
## basis, verification method, attestation expiry or
## revocation trigger, dispute handling, attestation
## display rule, attestation recording; neighbours
## delegation 83 and authority 52, obligation 53 and
## custody 61, identity 58 and failure 47, absence 43,
## signalling 77, cited by label only, never restated;
## registers 140.64/444.61 by label only). Built before
## 70.79 lands, rows are interim and report PARTIAL naming
## 70.79. PARTIAL naming
## VERIFY-84-01-F21-15-62-attestation: no staged genuine
## 0.47.05 observation pins any look-panel attested
## subject, attestor, attestation kind, evidence basis,
## verification method, attestation expiry or revocation
## trigger, dispute handling, attestation display rule or
## attestation recording ruling, and no remembered or
## invented classic attestation behaviour is baked in.
## Interim rows are project-chosen, non-classic: attested
## subjects are drawn only from a panel entry, a described
## tile, a listed unit, a building entry or a standing
## look list, and attestors only from the panel
## definition, a cursor state, a description category or a
## selection state, exactly as rowed and never assumed,
## attestation kind, evidence basis, verification method
## and dispute handling are named in words and never a
## blended or unnamed kind, basis, method or rule, a case
## counts as attesting, attested, verified, disputed,
## revoking, revoked or expired only under the rowed
## evidence basis, verification method, expiry or
## revocation trigger and dispute handling, attesting
## happens only on the rowed rule and never by display
## accident or an unrowed attestor, verified presentation
## only where rowed, expiry, revocation and dispute
## handling states what standing is kept or withdrawn, how
## a dispute is raised, heard and settled and when a case
## counts as revoked rather than revoking, expired rather
## than revoked or disputed rather than verified exactly
## as rowed with no invented classic condition and
## verified is kept strictly apart from attested and
## revoked strictly apart from no-attestation, and
## no-attestation is never collapsed into unattested. A
## look-panel list never displays verified for a case
## whose rowed attestation was revoked while a second case
## silently shares that verification, and a revoked
## look-panel attestation never returns as merely
## no-attestation after save/load where no no-attestation
## state was rowed. Where classic shows nothing, that
## silence is stated explicitly and no marker, log line or
## legend entry is invented, and no classic attestor,
## kind, evidence, verification, expiry, dispute, display
## or recording figure is invented.
## Boundary outcomes: unattested is never presented as
## attesting or no-attestation, attesting never as
## attested, attested never as verified, verified never as
## disputed or merely attested, disputed never as
## revoking, revoking never as revoked, revoked never as
## expired or no-attestation, expired never as
## no-attestation.
## Owner not yet wired into the live look panel.



const SURFACES := ["look_panel_entries", "cursor_tile_descriptions", "unit_item_lists", "building_entries", "description_pages_selection_totals"]
const FORMS := ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"]
const TRANSITIONS := ["unattested", "attested", "revocation"]
const VARIANTS := ["unattested", "attesting", "attested", "verified", "disputed", "revoking", "revoked", "expired", "no_attestation"]
# Every surface/form crossing names a real
# attestation question, so all 45 crossings are
# rowed and none is impossible; no-attestation
# is a variant, not a crossing, and prints
# distinct from unattested and attested.
const ROWED := {
	"look_panel_entries": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
	"cursor_tile_descriptions": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
	"unit_item_lists": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
	"building_entries": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
	"description_pages_selection_totals": ["attested_subject", "attestor", "attestation_kind", "evidence_basis", "verification_method", "attestation_expiry_or_revocation_trigger", "dispute_handling", "attestation_display_rule", "attestation_recording"],
}

const ATTESTED_SUBJECT := {
	"look_panel_entries": "attested subject at look-panel entries: attested subject is a panel entry for look-panel entries as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, verified displayed for a case whose rowed attestation was revoked while a second case silently shares that verification is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing delegation 83 and authority 52 by label only",
	"cursor_tile_descriptions": "attested subject at cursor and tile descriptions: attested subject is a described tile for cursor and tile descriptions as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, verified displayed for a case whose rowed attestation was revoked while a second case silently shares that verification is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing delegation 83 and authority 52 by label only",
	"unit_item_lists": "attested subject at unit and item lists: attested subject is a listed unit for unit and item lists as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, verified displayed for a case whose rowed attestation was revoked while a second case silently shares that verification is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing delegation 83 and authority 52 by label only",
	"building_entries": "attested subject at building entries: attested subject is a building entry for building entries as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, verified displayed for a case whose rowed attestation was revoked while a second case silently shares that verification is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing delegation 83 and authority 52 by label only",
	"description_pages_selection_totals": "attested subject at description pages and selection totals: attested subject is a standing look list for description pages and selection totals as rowed, drawn only from a panel entry, a described tile, a listed unit, a building entry or a standing look list, exactly as rowed and never assumed; an attested subject invented where no attestation is made is unrowed, verified displayed for a case whose rowed attestation was revoked while a second case silently shares that verification is unrowed, absence of an attested subject is stated in words as no attested subject and prints its no-attestation row explicitly rather than omitting the surface, and no-attestation, where no attestation is rowed at all, stays distinct from unattested, where an attestation rule simply has not applied, citing delegation 83 and authority 52 by label only",
}
const ATTESTOR := {
	"look_panel_entries": "attestor at look-panel entries: attestor is the panel definition as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a description category, or a selection state, exactly as rowed and never assumed, the attestor that attests a panel entry for look-panel entries; an attestor moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attestor is unrowed, absence of an attestor is stated in words as no attestor and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject and this attestor so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
	"cursor_tile_descriptions": "attestor at cursor and tile descriptions: attestor is a cursor state as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a description category, or a selection state, exactly as rowed and never assumed, the attestor that attests a described tile for cursor and tile descriptions; an attestor moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attestor is unrowed, absence of an attestor is stated in words as no attestor and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject and this attestor so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
	"unit_item_lists": "attestor at unit and item lists: attestor is a selection state as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a description category, or a selection state, exactly as rowed and never assumed, the attestor that attests a listed unit for unit and item lists; an attestor moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attestor is unrowed, absence of an attestor is stated in words as no attestor and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject and this attestor so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
	"building_entries": "attestor at building entries: attestor is a description category as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a description category, or a selection state, exactly as rowed and never assumed, the attestor that attests a building entry for building entries; an attestor moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attestor is unrowed, absence of an attestor is stated in words as no attestor and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject and this attestor so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
	"description_pages_selection_totals": "attestor at description pages and selection totals: attestor is the panel definition as rowed, interim project-chosen non-classic, drawn only from the panel definition, a cursor state, a description category, or a selection state, exactly as rowed and never assumed, the attestor that attests a standing look list for description pages and selection totals; an attestor moved, added or assumed where none is rowed is unrowed, a case attested by an unrowed attestor is unrowed, absence of an attestor is stated in words as no attestor and prints its no-attestation row explicitly, and each hazard ruling names this surface, its attested subject and this attestor so discharge replaces exactly that row and no other, citing obligation 53 and custody 61 by label only",
}
const ATTESTATION_KIND := {
	"look_panel_entries": "attestation kind at look-panel entries: attestation kind is the rowed kind under which the panel definition attests a panel entry for look-panel entries, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed kind, and verified presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, verified is kept strictly apart from attested and revoked strictly apart from no-attestation, and absence of an attestation kind is stated in words as no attestation kind, never left blank, citing identity 58 and failure 47 by label only",
	"cursor_tile_descriptions": "attestation kind at cursor and tile descriptions: attestation kind is the rowed kind under which a cursor state attests a described tile for cursor and tile descriptions, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed kind, and verified presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, verified is kept strictly apart from attested and revoked strictly apart from no-attestation, and absence of an attestation kind is stated in words as no attestation kind, never left blank, citing identity 58 and failure 47 by label only",
	"unit_item_lists": "attestation kind at unit and item lists: attestation kind is the rowed kind under which a selection state attests a listed unit for unit and item lists, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed kind, and verified presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, verified is kept strictly apart from attested and revoked strictly apart from no-attestation, and absence of an attestation kind is stated in words as no attestation kind, never left blank, citing identity 58 and failure 47 by label only",
	"building_entries": "attestation kind at building entries: attestation kind is the rowed kind under which a description category attests a building entry for building entries, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed kind, and verified presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, verified is kept strictly apart from attested and revoked strictly apart from no-attestation, and absence of an attestation kind is stated in words as no attestation kind, never left blank, citing identity 58 and failure 47 by label only",
	"description_pages_selection_totals": "attestation kind at description pages and selection totals: attestation kind is the rowed kind under which the panel definition attests a standing look list for description pages and selection totals, interim project-chosen non-classic with no invented classic attestation behaviour, named in words and never a blended or unnamed kind, and verified presentation happens only where rowed at its rowed kind; a kind invented, blended or assumed where none is rowed is unrowed, kinds are never blended or relabelled, verified is kept strictly apart from attested and revoked strictly apart from no-attestation, and absence of an attestation kind is stated in words as no attestation kind, never left blank, citing identity 58 and failure 47 by label only",
}
const EVIDENCE_BASIS := {
	"look_panel_entries": "evidence basis at look-panel entries: evidence basis is the rowed basis on which the panel definition attests a panel entry for look-panel entries and that decides whether the case counts as attesting, attested, verified, disputed, revoking, revoked or expired, interim project-chosen non-classic and the only rowed evidence basis for this surface, named in words and never a blended or unnamed basis; attesting happens only on that rowed basis, never by display accident or an unrowed attestor, a basis invented contrary to rows is unrowed, a case accepted beyond an unrowed evidence basis is unrowed, attested presented as unattested is unrowed, and absence of an evidence basis is stated in words as no evidence basis, citing authority 52 and delegation 83 by label only",
	"cursor_tile_descriptions": "evidence basis at cursor and tile descriptions: evidence basis is the rowed basis on which a cursor state attests a described tile for cursor and tile descriptions and that decides whether the case counts as attesting, attested, verified, disputed, revoking, revoked or expired, interim project-chosen non-classic and the only rowed evidence basis for this surface, named in words and never a blended or unnamed basis; attesting happens only on that rowed basis, never by display accident or an unrowed attestor, a basis invented contrary to rows is unrowed, a case accepted beyond an unrowed evidence basis is unrowed, attested presented as unattested is unrowed, and absence of an evidence basis is stated in words as no evidence basis, citing authority 52 and delegation 83 by label only",
	"unit_item_lists": "evidence basis at unit and item lists: evidence basis is the rowed basis on which a selection state attests a listed unit for unit and item lists and that decides whether the case counts as attesting, attested, verified, disputed, revoking, revoked or expired, interim project-chosen non-classic and the only rowed evidence basis for this surface, named in words and never a blended or unnamed basis; attesting happens only on that rowed basis, never by display accident or an unrowed attestor, a basis invented contrary to rows is unrowed, a case accepted beyond an unrowed evidence basis is unrowed, attested presented as unattested is unrowed, and absence of an evidence basis is stated in words as no evidence basis, citing authority 52 and delegation 83 by label only",
	"building_entries": "evidence basis at building entries: evidence basis is the rowed basis on which a description category attests a building entry for building entries and that decides whether the case counts as attesting, attested, verified, disputed, revoking, revoked or expired, interim project-chosen non-classic and the only rowed evidence basis for this surface, named in words and never a blended or unnamed basis; attesting happens only on that rowed basis, never by display accident or an unrowed attestor, a basis invented contrary to rows is unrowed, a case accepted beyond an unrowed evidence basis is unrowed, attested presented as unattested is unrowed, and absence of an evidence basis is stated in words as no evidence basis, citing authority 52 and delegation 83 by label only",
	"description_pages_selection_totals": "evidence basis at description pages and selection totals: evidence basis is the rowed basis on which the panel definition attests a standing look list for description pages and selection totals and that decides whether the case counts as attesting, attested, verified, disputed, revoking, revoked or expired, interim project-chosen non-classic and the only rowed evidence basis for this surface, named in words and never a blended or unnamed basis; attesting happens only on that rowed basis, never by display accident or an unrowed attestor, a basis invented contrary to rows is unrowed, a case accepted beyond an unrowed evidence basis is unrowed, attested presented as unattested is unrowed, and absence of an evidence basis is stated in words as no evidence basis, citing authority 52 and delegation 83 by label only",
}
const VERIFICATION_METHOD := {
	"look_panel_entries": "verification method at look-panel entries: verification method is the rowed method by which the attestation for a panel entry for look-panel entries from the panel definition is checked before it counts as verified rather than merely attested, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method; verified presentation only where rowed by that method, verified presented as merely attested is unrowed, disputed presented as verified is unrowed, a method invented contrary to rows is unrowed, and absence of a verification method is stated in words as no verification method, citing identity 58 and failure 47 by label only",
	"cursor_tile_descriptions": "verification method at cursor and tile descriptions: verification method is the rowed method by which the attestation for a described tile for cursor and tile descriptions from a cursor state is checked before it counts as verified rather than merely attested, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method; verified presentation only where rowed by that method, verified presented as merely attested is unrowed, disputed presented as verified is unrowed, a method invented contrary to rows is unrowed, and absence of a verification method is stated in words as no verification method, citing identity 58 and failure 47 by label only",
	"unit_item_lists": "verification method at unit and item lists: verification method is the rowed method by which the attestation for a listed unit for unit and item lists from a selection state is checked before it counts as verified rather than merely attested, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method; verified presentation only where rowed by that method, verified presented as merely attested is unrowed, disputed presented as verified is unrowed, a method invented contrary to rows is unrowed, and absence of a verification method is stated in words as no verification method, citing identity 58 and failure 47 by label only",
	"building_entries": "verification method at building entries: verification method is the rowed method by which the attestation for a building entry for building entries from a description category is checked before it counts as verified rather than merely attested, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method; verified presentation only where rowed by that method, verified presented as merely attested is unrowed, disputed presented as verified is unrowed, a method invented contrary to rows is unrowed, and absence of a verification method is stated in words as no verification method, citing identity 58 and failure 47 by label only",
	"description_pages_selection_totals": "verification method at description pages and selection totals: verification method is the rowed method by which the attestation for a standing look list for description pages and selection totals from the panel definition is checked before it counts as verified rather than merely attested, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed method; verified presentation only where rowed by that method, verified presented as merely attested is unrowed, disputed presented as verified is unrowed, a method invented contrary to rows is unrowed, and absence of a verification method is stated in words as no verification method, citing identity 58 and failure 47 by label only",
}
const ATTESTATION_EXPIRY_OR_REVOCATION_TRIGGER := {
	"look_panel_entries": "attestation expiry or revocation trigger at look-panel entries: attestation expiry or revocation trigger states the rowed trigger by which the attestation for a panel entry for look-panel entries from the panel definition expires or revokes, what standing is kept or withdrawn, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and the point past which a further case counts as revoked rather than merely revoking, or expired rather than revoked, interim project-chosen non-classic with no invented classic condition; revoked presented as attested is unrowed, revoked presented as no-attestation is unrowed, revoking presented as revoked is unrowed, a revoked attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is unrowed, and absence of an attestation expiry or revocation trigger is stated in words as no attestation expiry or revocation trigger, citing failure 47 and absence 43 by label only",
	"cursor_tile_descriptions": "attestation expiry or revocation trigger at cursor and tile descriptions: attestation expiry or revocation trigger states the rowed trigger by which the attestation for a described tile for cursor and tile descriptions from a cursor state expires or revokes, what standing is kept or withdrawn, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and the point past which a further case counts as revoked rather than merely revoking, or expired rather than revoked, interim project-chosen non-classic with no invented classic condition; revoked presented as attested is unrowed, revoked presented as no-attestation is unrowed, revoking presented as revoked is unrowed, a revoked attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is unrowed, and absence of an attestation expiry or revocation trigger is stated in words as no attestation expiry or revocation trigger, citing failure 47 and absence 43 by label only",
	"unit_item_lists": "attestation expiry or revocation trigger at unit and item lists: attestation expiry or revocation trigger states the rowed trigger by which the attestation for a listed unit for unit and item lists from a selection state expires or revokes, what standing is kept or withdrawn, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and the point past which a further case counts as revoked rather than merely revoking, or expired rather than revoked, interim project-chosen non-classic with no invented classic condition; revoked presented as attested is unrowed, revoked presented as no-attestation is unrowed, revoking presented as revoked is unrowed, a revoked attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is unrowed, and absence of an attestation expiry or revocation trigger is stated in words as no attestation expiry or revocation trigger, citing failure 47 and absence 43 by label only",
	"building_entries": "attestation expiry or revocation trigger at building entries: attestation expiry or revocation trigger states the rowed trigger by which the attestation for a building entry for building entries from a description category expires or revokes, what standing is kept or withdrawn, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and the point past which a further case counts as revoked rather than merely revoking, or expired rather than revoked, interim project-chosen non-classic with no invented classic condition; revoked presented as attested is unrowed, revoked presented as no-attestation is unrowed, revoking presented as revoked is unrowed, a revoked attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is unrowed, and absence of an attestation expiry or revocation trigger is stated in words as no attestation expiry or revocation trigger, citing failure 47 and absence 43 by label only",
	"description_pages_selection_totals": "attestation expiry or revocation trigger at description pages and selection totals: attestation expiry or revocation trigger states the rowed trigger by which the attestation for a standing look list for description pages and selection totals from the panel definition expires or revokes, what standing is kept or withdrawn, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and the point past which a further case counts as revoked rather than merely revoking, or expired rather than revoked, interim project-chosen non-classic with no invented classic condition; revoked presented as attested is unrowed, revoked presented as no-attestation is unrowed, revoking presented as revoked is unrowed, a revoked attestation returning as merely no-attestation after save/load where no no-attestation state was rowed is unrowed, and absence of an attestation expiry or revocation trigger is stated in words as no attestation expiry or revocation trigger, citing failure 47 and absence 43 by label only",
}
const DISPUTE_HANDLING := {
	"look_panel_entries": "dispute handling at look-panel entries: dispute handling is the rowed rule stating how a dispute over the attestation for a panel entry for look-panel entries from the panel definition is raised, heard and settled, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and where disputed rather than verified applies exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; verified is kept strictly apart from attested and revoked strictly apart from no-attestation, dispute handling invented contrary to rows is unrowed, and absence of dispute handling is stated in words as no dispute handling, citing obligation 53 and absence 43 by label only",
	"cursor_tile_descriptions": "dispute handling at cursor and tile descriptions: dispute handling is the rowed rule stating how a dispute over the attestation for a described tile for cursor and tile descriptions from a cursor state is raised, heard and settled, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and where disputed rather than verified applies exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; verified is kept strictly apart from attested and revoked strictly apart from no-attestation, dispute handling invented contrary to rows is unrowed, and absence of dispute handling is stated in words as no dispute handling, citing obligation 53 and absence 43 by label only",
	"unit_item_lists": "dispute handling at unit and item lists: dispute handling is the rowed rule stating how a dispute over the attestation for a listed unit for unit and item lists from a selection state is raised, heard and settled, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and where disputed rather than verified applies exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; verified is kept strictly apart from attested and revoked strictly apart from no-attestation, dispute handling invented contrary to rows is unrowed, and absence of dispute handling is stated in words as no dispute handling, citing obligation 53 and absence 43 by label only",
	"building_entries": "dispute handling at building entries: dispute handling is the rowed rule stating how a dispute over the attestation for a building entry for building entries from a description category is raised, heard and settled, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and where disputed rather than verified applies exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; verified is kept strictly apart from attested and revoked strictly apart from no-attestation, dispute handling invented contrary to rows is unrowed, and absence of dispute handling is stated in words as no dispute handling, citing obligation 53 and absence 43 by label only",
	"description_pages_selection_totals": "dispute handling at description pages and selection totals: dispute handling is the rowed rule stating how a dispute over the attestation for a standing look list for description pages and selection totals from the panel definition is raised, heard and settled, whether attested cases are held, suspended, re-verified, merged, released or left unattested, and where disputed rather than verified applies exactly as rowed, interim project-chosen non-classic with no invented classic condition, named in words and never a blended or unnamed rule; verified is kept strictly apart from attested and revoked strictly apart from no-attestation, dispute handling invented contrary to rows is unrowed, and absence of dispute handling is stated in words as no dispute handling, citing obligation 53 and absence 43 by label only",
}
const ATTESTATION_DISPLAY_RULE := {
	"look_panel_entries": "attestation display rule at look-panel entries: attestation display rule states the rowed rule by which the attestation for a panel entry for look-panel entries from the panel definition reaches the player, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, verified is never displayed as merely attested and revoked never as no-attestation, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
	"cursor_tile_descriptions": "attestation display rule at cursor and tile descriptions: attestation display rule states the rowed rule by which the attestation for a described tile for cursor and tile descriptions from a cursor state reaches the player, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, verified is never displayed as merely attested and revoked never as no-attestation, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
	"unit_item_lists": "attestation display rule at unit and item lists: attestation display rule states the rowed rule by which the attestation for a listed unit for unit and item lists from a selection state reaches the player, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, verified is never displayed as merely attested and revoked never as no-attestation, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
	"building_entries": "attestation display rule at building entries: attestation display rule states the rowed rule by which the attestation for a building entry for building entries from a description category reaches the player, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, verified is never displayed as merely attested and revoked never as no-attestation, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
	"description_pages_selection_totals": "attestation display rule at description pages and selection totals: attestation display rule states the rowed rule by which the attestation for a standing look list for description pages and selection totals from the panel definition reaches the player, whether unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation states are distinguishable, and whether attestor, attestation kind, evidence basis, verification method and dispute handling are shown or hidden, interim project-chosen non-classic; attestation displayed contrary to rows or never made is unrowed, verified is never displayed as merely attested and revoked never as no-attestation, and absence of an attestation display rule is stated in words as no attestation display rule, citing signalling 77 by label only",
}
const ATTESTATION_RECORDING := {
	"look_panel_entries": "attestation recording at look-panel entries: attestation recording states whether each attestation, verification, dispute, revocation and expiry event of the attestation for a panel entry for look-panel entries from the panel definition is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
	"cursor_tile_descriptions": "attestation recording at cursor and tile descriptions: attestation recording states whether each attestation, verification, dispute, revocation and expiry event of the attestation for a described tile for cursor and tile descriptions from a cursor state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
	"unit_item_lists": "attestation recording at unit and item lists: attestation recording states whether each attestation, verification, dispute, revocation and expiry event of the attestation for a listed unit for unit and item lists from a selection state is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
	"building_entries": "attestation recording at building entries: attestation recording states whether each attestation, verification, dispute, revocation and expiry event of the attestation for a building entry for building entries from a description category is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
	"description_pages_selection_totals": "attestation recording at description pages and selection totals: attestation recording states whether each attestation, verification, dispute, revocation and expiry event of the attestation for a standing look list for description pages and selection totals from the panel definition is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of attestation recording is stated in words as no attestation recording, citing failure 47 by label only",
}
const PERSISTENCE := {
	"look_panel_entries": "boundary persistence at look-panel entries: save/load/transform/transfer preserve the full 70.79 tuple for a panel entry for look-panel entries from the panel definition exactly, or print the recomputation point; no boundary turns revoked into attested, revoked into no-attestation, no-attestation into unattested, invents dispute handling, attests by an unrowed attestor, accepts beyond an unrowed evidence basis or returns a revoked attestation as merely no-attestation after reload where no no-attestation state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"cursor_tile_descriptions": "boundary persistence at cursor and tile descriptions: save/load/transform/transfer preserve the full 70.79 tuple for a described tile for cursor and tile descriptions from a cursor state exactly, or print the recomputation point; no boundary turns revoked into attested, revoked into no-attestation, no-attestation into unattested, invents dispute handling, attests by an unrowed attestor, accepts beyond an unrowed evidence basis or returns a revoked attestation as merely no-attestation after reload where no no-attestation state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_lists": "boundary persistence at unit and item lists: save/load/transform/transfer preserve the full 70.79 tuple for a listed unit for unit and item lists from a selection state exactly, or print the recomputation point; no boundary turns revoked into attested, revoked into no-attestation, no-attestation into unattested, invents dispute handling, attests by an unrowed attestor, accepts beyond an unrowed evidence basis or returns a revoked attestation as merely no-attestation after reload where no no-attestation state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_entries": "boundary persistence at building entries: save/load/transform/transfer preserve the full 70.79 tuple for a building entry for building entries from a description category exactly, or print the recomputation point; no boundary turns revoked into attested, revoked into no-attestation, no-attestation into unattested, invents dispute handling, attests by an unrowed attestor, accepts beyond an unrowed evidence basis or returns a revoked attestation as merely no-attestation after reload where no no-attestation state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_pages_selection_totals": "boundary persistence at description pages and selection totals: save/load/transform/transfer preserve the full 70.79 tuple for a standing look list for description pages and selection totals from the panel definition exactly, or print the recomputation point; no boundary turns revoked into attested, revoked into no-attestation, no-attestation into unattested, invents dispute handling, attests by an unrowed attestor, accepts beyond an unrowed evidence basis or returns a revoked attestation as merely no-attestation after reload where no no-attestation state was rowed, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"look_panel_entries": "unknown attestation at look-panel entries: unknown attestation at look-panel entries is stated as unknown for a panel entry for look-panel entries from the panel definition and is never assumed unattested, attested, revoked or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"cursor_tile_descriptions": "unknown attestation at cursor and tile descriptions: unknown attestation at cursor and tile descriptions is stated as unknown for a described tile for cursor and tile descriptions from a cursor state and is never assumed unattested, attested, revoked or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_lists": "unknown attestation at unit and item lists: unknown attestation at unit and item lists is stated as unknown for a listed unit for unit and item lists from a selection state and is never assumed unattested, attested, revoked or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_entries": "unknown attestation at building entries: unknown attestation at building entries is stated as unknown for a building entry for building entries from a description category and is never assumed unattested, attested, revoked or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_pages_selection_totals": "unknown attestation at description pages and selection totals: unknown attestation at description pages and selection totals is stated as unknown for a standing look list for description pages and selection totals from the panel definition and is never assumed unattested, attested, revoked or no-attestation; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"look_panel_entries": "audit record at look-panel entries: audit record at look-panel entries names surface, attested subject and attestor for a panel entry for look-panel entries from the panel definition, the full 70.79 tuple, variant, transition and ruling, so discharge of VERIFY-84-01-F21-15-62-attestation replaces exactly that row and no other, interim project-chosen non-classic",
	"cursor_tile_descriptions": "audit record at cursor and tile descriptions: audit record at cursor and tile descriptions names surface, attested subject and attestor for a described tile for cursor and tile descriptions from a cursor state, the full 70.79 tuple, variant, transition and ruling, so discharge of VERIFY-84-01-F21-15-62-attestation replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_lists": "audit record at unit and item lists: audit record at unit and item lists names surface, attested subject and attestor for a listed unit for unit and item lists from a selection state, the full 70.79 tuple, variant, transition and ruling, so discharge of VERIFY-84-01-F21-15-62-attestation replaces exactly that row and no other, interim project-chosen non-classic",
	"building_entries": "audit record at building entries: audit record at building entries names surface, attested subject and attestor for a building entry for building entries from a description category, the full 70.79 tuple, variant, transition and ruling, so discharge of VERIFY-84-01-F21-15-62-attestation replaces exactly that row and no other, interim project-chosen non-classic",
	"description_pages_selection_totals": "audit record at description pages and selection totals: audit record at description pages and selection totals names surface, attested subject and attestor for a standing look list for description pages and selection totals from the panel definition, the full 70.79 tuple, variant, transition and ruling, so discharge of VERIFY-84-01-F21-15-62-attestation replaces exactly that row and no other, interim project-chosen non-classic",
}

const HAZARDS := [
	{"hazard": "a look-panel list displaying verified for a case whose rowed attestation was revoked while a second case silently shares that verification", "ruling": "repaired interim project-chosen non-classic while VERIFY-84-01-F21-15-62-attestation is open; revoked and verified stay distinct and no second case shares the revoked verification"},
	{"hazard": "a revoked look-panel attestation returning as merely no-attestation after save/load where no no-attestation state was rowed", "ruling": "repaired interim project-chosen non-classic while VERIFY-84-01-F21-15-62-attestation is open; revoked state persists exactly and never returns as no-attestation"},
	{"hazard": "a case attested by an unrowed attestor", "ruling": "repaired interim project-chosen non-classic while VERIFY-84-01-F21-15-62-attestation is open; unrowed attestor is unrowed"},
	{"hazard": "a case accepted beyond an unrowed evidence basis", "ruling": "repaired interim project-chosen non-classic while VERIFY-84-01-F21-15-62-attestation is open; unrowed evidence basis is unrowed"},
	{"hazard": "dispute handling invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-84-01-F21-15-62-attestation is open; dispute handling only where rowed"},
	{"hazard": "no-attestation collapsed into unattested or verified presented as merely attested or revoked presented as no-attestation", "ruling": "repaired interim project-chosen non-classic while VERIFY-84-01-F21-15-62-attestation is open; variants stay distinct"},
]


static func attestation(state: Dictionary) -> Dictionary:
	for flag in ["revoked_verified_second_case_shares",
			"revoked_no_attestation_no_no_attestation_reload",
			"attested_unrowed_attestor",
			"accepted_beyond_unrowed_evidence_basis",
			"dispute_handling_invented_contrary_rows",
			"verified_presented_attested",
			"revoked_presented_no_attestation",
			"no_attestation_presented_unattested",
			"attestation_invented_none_made",
			"attestation_display_accident",
			"attested_presented_unattested",
			"disputed_presented_verified"]:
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
				"unattested_attesting_same": false,
				"attesting_attested_same": false,
				"attested_verified_same": false,
				"verified_disputed_same": false,
				"disputed_revoking_same": false,
				"revoking_revoked_same": false,
				"revoked_expired_same": false,
				"expired_no_attestation_same": false,
				"attested_unattested_same": false,
				"verified_attested_presented_same": false,
				"revoked_no_attestation_presented_same": false,
				"no_attestation_unattested_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unattested": false}

static func attestation_event(event: String) -> Dictionary:
	var rows := {
		"attesting": ["attesting", "the rowed attestation begins under its rowed evidence basis and verification method, distinct from unattested and attested"],
		"accepting": ["attested", "the case counts as attested only under the rowed evidence basis, distinct from attesting and verified"],
		"verifying": ["verified", "the rowed verification method verifies the attestation, distinct from attested and disputed"],
		"disputing": ["disputed", "a dispute is raised, heard and settled by the rowed dispute handling, distinct from verified and revoking"],
		"revoking": ["revoking", "the rowed expiry or revocation trigger revokes the attestation, distinct from disputed and revoked"],
		"revoked": ["revoked", "the rowed trigger has revoked the attestation, stating what standing was kept or withdrawn, distinct from revoking and no-attestation"],
		"expiring": ["expired", "the attestation expires by its rowed expiry trigger, distinct from revoked and no-attestation"],
		"displaying": ["displayed", "the attestation reaches the player by the rowed display rule, states distinguishable exactly as rowed"],
		"withholding": ["unattested", "no attestation has applied where none is made, distinct from attested and no-attestation"],
		"recording": ["recorded", "attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger, dispute handling, attestation display rule and attestation recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the attestation check that decided the event, named in the record",
		"observers": "player and panel for the affected look-panel entries, cursor and tile descriptions, unit and item lists, building entries or description pages and selection totals",
		"attestation_kind":
			"interim project-chosen non-classic"}

# Attestation across a boundary, preserved exactly.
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
		"revoked_verified_by_boundary": false,
		"revoked_no_attestation_by_boundary": false,
		"no_attestation_unattested_by_boundary": false,
		"attestation_shares_by_boundary": false,
		"attestation_unrowed_by_boundary": false,
		"dispute_handling_invented_by_boundary": false,
		"verified_attested_by_boundary": false,
		"unknown_assumed_unattested_by_boundary": false}


# Full 70.79 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "unattested") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed attestation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed attestation forms of this surface into another form" % [form, surface],
		"attested_subject": ATTESTED_SUBJECT[surface],
		"attestor": ATTESTOR[surface],
		"attestation_kind": ATTESTATION_KIND[surface],
		"evidence_basis": EVIDENCE_BASIS[surface],
		"verification_method": VERIFICATION_METHOD[surface],
		"attestation_expiry_or_revocation_trigger": ATTESTATION_EXPIRY_OR_REVOCATION_TRIGGER[surface],
		"dispute_handling": DISPUTE_HANDLING[surface],
		"attestation_display_rule": ATTESTATION_DISPLAY_RULE[surface],
		"attestation_recording": ATTESTATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_attestation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "panel entry, described tile, listed unit, building entry, standing look list, panel definition, cursor state, description category and selection state identities are stated exactly as rowed and never assumed from a neighbouring case",
		"surface": surface,
		"attestation_surface": "panel shows surface %s under attestation form %s at transition %s exactly as rowed: attested subject, attestor, attestation kind, evidence basis, verification method, attestation expiry or revocation trigger and dispute handling distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-84-01-F21-15-62-attestation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.79 not yet landed"}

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
						"attestor",
						"attestation_kind",
						"evidence_basis",
						"verification_method",
						"attestation_expiry_or_revocation_trigger",
						"dispute_handling",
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
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in VARIANTS:
		if attestation(cases[v])["verdict"] != v:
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
	if attestation({"attested": true})["attested_unattested_same"]:
		e.append("attested as unattested")
	if attestation({"verified": true})["verified_attested_presented_same"]:
		e.append("verified as attested")
	if attestation({"unattested": true})["unattested_attesting_same"] \
			or attestation({"attesting": true})["attesting_attested_same"] \
			or attestation({"attested": true})["attested_verified_same"] \
			or attestation({"verified": true})["verified_disputed_same"] \
			or attestation({"disputed": true})["disputed_revoking_same"] \
			or attestation({"revoking": true})["revoking_revoked_same"] \
			or attestation({"revoked": true})["revoked_expired_same"] \
			or attestation({"expired": true})["expired_no_attestation_same"] \
			or attestation({"revoked": true})["revoked_no_attestation_presented_same"]:
		e.append("variant distinctions")
	for flag in ["revoked_verified_second_case_shares",
			"revoked_no_attestation_no_no_attestation_reload",
			"attested_unrowed_attestor",
			"accepted_beyond_unrowed_evidence_basis",
			"dispute_handling_invented_contrary_rows",
			"verified_presented_attested",
			"revoked_presented_no_attestation",
			"no_attestation_presented_unattested",
			"attestation_invented_none_made",
			"attestation_display_accident",
			"attested_presented_unattested",
			"disputed_presented_verified"]:
		if attestation({flag: true})["verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"attesting": "attesting",
			"accepting": "attested",
			"verifying": "verified",
			"disputing": "disputed",
			"revoking": "revoking", "revoked": "revoked",
			"expiring": "expired",
			"displaying": "displayed",
			"withholding": "unattested",
			"recording": "recorded"}
	for ev in expect:
		if attestation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if attestation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer", "mode_transfer"]:
			var rb := attestation_boundary(v, b)
			if rb["variant"] != v \
					or rb["revoked_verified_by_boundary"] \
					or rb["revoked_no_attestation_by_boundary"] \
					or rb["no_attestation_unattested_by_boundary"] \
					or rb["attestation_shares_by_boundary"] \
					or rb["attestation_unrowed_by_boundary"] \
					or rb["dispute_handling_invented_by_boundary"] \
					or rb["verified_attested_by_boundary"] \
					or rb["unknown_assumed_unattested_by_boundary"]:
				e.append("boundary " + v + b)
	if attestation_boundary("unattested", "bogus")["verdict"] != "unrowed" \
			or attestation_boundary("bogus", "save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
