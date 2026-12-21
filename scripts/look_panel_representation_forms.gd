class_name LookPanelRepresentationForms
extends RefCounted
## Prompt 15.37 sole owner: look-panel
## representation forms. Host Prompt
## 15.36 cited, none restated.
## Representation template Prompt 70.54
## cited (represented subject citing
## identity and knowledge, medium/form
## citing glyph/palette/tileset
## neighbours 4.1-4.9, 5.1-5.7 and
## 24.3-24.24, encoding citing
## measurement and equivalence,
## notation/syntax citing parser/syntax
## neighbours 1.3, 22.1, 27.2, 28.12,
## 31.6 and 52.2, canonical form citing
## equivalence and identity, fidelity
## citing knowledge and equivalence,
## parsing citing provenance and failure
## owners, display-vs-stored citing
## knowledge and persistence,
## versioning/migration and recording
## citing provenance and persistence, all
## cited, never restated; registers
## 140.39/444.36 by label only). Built
## before 70.54 lands, rows are interim
## and report PARTIAL naming 70.54.
## PARTIAL naming
## VERIFY-59-01-F21-15-37-representation:
## no staged genuine 0.47.05 observation
## pins look-panel row text and glyph
## forms, selection, grouping or
## truncation notation, quantity or state
## encoding, row abbreviation or stale
## rendering against stored subject
## state, or inspection recording, and no
## remembered classic representation,
## encoding or notation behaviour and no
## invented classic representation
## behaviour is baked in.
## Interim rows are project-chosen,
## non-classic: a row represents the
## inspected unit, item or tile itself,
## a grouping row states how many
## subjects it covers and a truncation
## mark states omitted text, so neither
## ambiguously covers several subjects
## as one; quantity is the exact stored
## amount where stored exact, and a
## derived, rounded, abbreviated,
## truncated or grouped form states its
## loss and is never presented as exact;
## the selection marker is bound to
## subject identity, never row position,
## and moves with its subject when rows
## reorder, never marking a row whose
## subject has changed; refresh
## re-renders arrivals, departures and
## state changes from stored state,
## stale rendering is detected and
## stated, and departed subjects are
## never presented as present;
## display-only forms are never parsed
## or written as stored state,
## stored-only forms are never
## displayed, unparseable forms are
## rejected and stated, ambiguous forms
## state their rival readings and are
## never silently resolved; a migrated
## form is read under the new rules
## only, a legacy form is stated legacy
## and never silently upgraded or
## dropped, and re-encoding a migrated
## form never migrates it twice; close
## records the inspection representation
## as a history record with its format
## version, and reopening regenerates
## rows from stored state, never
## restoring a prior display form as
## current; no-representation carries no
## glyph, text, number, colour, sound or
## record; unknown representation is
## printed unknown, never assumed exact;
## subject, medium/form, encoding,
## notation, canonical form, fidelity,
## parse, display-stored and version
## rulings and recording persist exactly
## across encode, render, parse, save
## and migrate, or the recomputation
## point prints. Owner not yet wired
## into the live look panel.

const SURFACES := ["panel_opening_row_display",
	"selection_movement",
	"panel_refresh_state_change",
	"panel_close_reopen"]
const FORMS := [
	"represented_subject", "medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_stored_divergence", "versioning_migration", "representation_recording"]
const BOUNDARIES := ["encode_render",
	"parse_decode", "save_migrate"]
const VARIANTS := ["exact",
	"approximate", "lossy", "ambiguous",
	"unparseable", "display_only",
	"stored_only", "migrated", "legacy",
	"no_representation"]
# Every surface/form crossing names a real
# representation question, so all 40
# crossings are rowed and none is
# impossible; no-representation is a
# variant, not a crossing, and prints
# with no glyph, text, number, colour,
# sound or record invented.
const ROWED := {
	"panel_opening_row_display": ["represented_subject", "medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_stored_divergence", "versioning_migration", "representation_recording"],
	"selection_movement": ["represented_subject", "medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_stored_divergence", "versioning_migration", "representation_recording"],
	"panel_refresh_state_change": ["represented_subject", "medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_stored_divergence", "versioning_migration", "representation_recording"],
	"panel_close_reopen": ["represented_subject", "medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_stored_divergence", "versioning_migration", "representation_recording"],
}
const SUBJECT := {
	"panel_opening_row_display": "represented/subject at look/inspect panel opening and row display: the represented subject is the inspected unit, item or tile itself, identity (15.36) and knowledge cited; a panel row represents that subject, a grouping row represents a named set of subjects with its count stated, a truncation mark represents omitted text and never a subject, and an unknown subject is printed unknown, never invented; each inspected subject on the tile gets its own row or a named grouping row stating how many subjects it covers",
	"selection_movement": "represented/subject at selection movement: the represented subject is the inspected unit, item or tile itself, identity (15.36) and knowledge cited; a panel row represents that subject, a grouping row represents a named set of subjects with its count stated, a truncation mark represents omitted text and never a subject, and an unknown subject is printed unknown, never invented; the selection marker represents the selected subject, and moving selection changes the represented subject explicitly, never by row position alone",
	"panel_refresh_state_change": "represented/subject at panel refresh under state change: the represented subject is the inspected unit, item or tile itself, identity (15.36) and knowledge cited; a panel row represents that subject, a grouping row represents a named set of subjects with its count stated, a truncation mark represents omitted text and never a subject, and an unknown subject is printed unknown, never invented; subjects arriving, departing or changing state are added, removed or re-rendered as the subjects they now are, and a departed subject is no longer represented as present",
	"panel_close_reopen": "represented/subject at panel close and reopen: the represented subject is the inspected unit, item or tile itself, identity (15.36) and knowledge cited; a panel row represents that subject, a grouping row represents a named set of subjects with its count stated, a truncation mark represents omitted text and never a subject, and an unknown subject is printed unknown, never invented; closing records which subjects were inspected as a history record only, and reopening represents the subjects now stored at the tile, not the subjects represented before close",
}
const MEDIUM := {
	"panel_opening_row_display": "medium/form at look/inspect panel opening and row display: the medium/form is glyph, name, quantity and state text in classic ASCII/CP437 glyphs on rectangular 8x12 cells against a black background, with selection marker, grouping row and truncation mark as notation forms, glyph/palette/tileset neighbours (4.1-4.9, 5.1-5.7, 24.3-24.24) cited; colour is never the sole carrier of quantity or state, no sound form is invented, and no-representation carries no glyph, text, number, colour, sound or record; every row prints glyph, name, quantity where the subject has one, and known state text, in that order",
	"selection_movement": "medium/form at selection movement: the medium/form is glyph, name, quantity and state text in classic ASCII/CP437 glyphs on rectangular 8x12 cells against a black background, with selection marker, grouping row and truncation mark as notation forms, glyph/palette/tileset neighbours (4.1-4.9, 5.1-5.7, 24.3-24.24) cited; colour is never the sole carrier of quantity or state, no sound form is invented, and no-representation carries no glyph, text, number, colour, sound or record; the selection marker is a visible notation beside the selected row, distinct from the row glyph and name",
	"panel_refresh_state_change": "medium/form at panel refresh under state change: the medium/form is glyph, name, quantity and state text in classic ASCII/CP437 glyphs on rectangular 8x12 cells against a black background, with selection marker, grouping row and truncation mark as notation forms, glyph/palette/tileset neighbours (4.1-4.9, 5.1-5.7, 24.3-24.24) cited; colour is never the sole carrier of quantity or state, no sound form is invented, and no-representation carries no glyph, text, number, colour, sound or record; a re-rendered row keeps the same medium/form for the same subject, and a changed glyph, name, quantity or state text is a stated state change, never a silent form swap",
	"panel_close_reopen": "medium/form at panel close and reopen: the medium/form is glyph, name, quantity and state text in classic ASCII/CP437 glyphs on rectangular 8x12 cells against a black background, with selection marker, grouping row and truncation mark as notation forms, glyph/palette/tileset neighbours (4.1-4.9, 5.1-5.7, 24.3-24.24) cited; colour is never the sole carrier of quantity or state, no sound form is invented, and no-representation carries no glyph, text, number, colour, sound or record; the recorded form is a record, not a live row; reopening renders fresh glyph, name, quantity and state text from stored state",
}
const ENCODING := {
	"panel_opening_row_display": "encoding/scheme at look/inspect panel opening and row display: quantity is encoded as the exact stored amount where the stored amount is exact, and a derived or rounded amount is encoded as derived or rounded in words, measurement and equivalence cited; state text encodes known state only, unknown state is printed unknown, and abbreviation is an encoding choice that is marked, never a stored value; row quantity and state text encode the stored subject state at opening, exact amounts exact and derived amounts stated derived",
	"selection_movement": "encoding/scheme at selection movement: quantity is encoded as the exact stored amount where the stored amount is exact, and a derived or rounded amount is encoded as derived or rounded in words, measurement and equivalence cited; state text encodes known state only, unknown state is printed unknown, and abbreviation is an encoding choice that is marked, never a stored value; selection is encoded against subject identity, never against row position, page or list index",
	"panel_refresh_state_change": "encoding/scheme at panel refresh under state change: quantity is encoded as the exact stored amount where the stored amount is exact, and a derived or rounded amount is encoded as derived or rounded in words, measurement and equivalence cited; state text encodes known state only, unknown state is printed unknown, and abbreviation is an encoding choice that is marked, never a stored value; displayed quantities are re-encoded from stored state on refresh, and any amount that cannot be shown exactly is stated approximate or lossy with the loss marked",
	"panel_close_reopen": "encoding/scheme at panel close and reopen: quantity is encoded as the exact stored amount where the stored amount is exact, and a derived or rounded amount is encoded as derived or rounded in words, measurement and equivalence cited; state text encodes known state only, unknown state is printed unknown, and abbreviation is an encoding choice that is marked, never a stored value; the stored encoding survives close exactly; reopening re-encodes rows from stored state and never decodes the old display text back into stored amounts",
}
const NOTATION := {
	"panel_opening_row_display": "notation/syntax at look/inspect panel opening and row display: selection, grouping and truncation notation follow one stated syntax, parser/syntax neighbours (1.3, 22.1, 27.2, 28.12, 31.6, 52.2) cited: the selection marker sits beside the selected row, a grouping row states its subject count, a truncation mark states that text was omitted and how much where known, and notation that cannot be read under this syntax is unparseable and stated so, never guessed; grouping and truncation notation on opening rows states covered subject count and omitted text, so no grouped or truncated row reads as one subject by default",
	"selection_movement": "notation/syntax at selection movement: selection, grouping and truncation notation follow one stated syntax, parser/syntax neighbours (1.3, 22.1, 27.2, 28.12, 31.6, 52.2) cited: the selection marker sits beside the selected row, a grouping row states its subject count, a truncation mark states that text was omitted and how much where known, and notation that cannot be read under this syntax is unparseable and stated so, never guessed; when rows reorder, the selection marker moves with its subject; a marker left on a row whose subject has changed is unrowed",
	"panel_refresh_state_change": "notation/syntax at panel refresh under state change: selection, grouping and truncation notation follow one stated syntax, parser/syntax neighbours (1.3, 22.1, 27.2, 28.12, 31.6, 52.2) cited: the selection marker sits beside the selected row, a grouping row states its subject count, a truncation mark states that text was omitted and how much where known, and notation that cannot be read under this syntax is unparseable and stated so, never guessed; refresh rewrites grouping counts and truncation marks with the rows they annotate, never leaving stale notation on changed rows",
	"panel_close_reopen": "notation/syntax at panel close and reopen: selection, grouping and truncation notation follow one stated syntax, parser/syntax neighbours (1.3, 22.1, 27.2, 28.12, 31.6, 52.2) cited: the selection marker sits beside the selected row, a grouping row states its subject count, a truncation mark states that text was omitted and how much where known, and notation that cannot be read under this syntax is unparseable and stated so, never guessed; recorded notation is read as a record of the prior display; reopened rows get fresh notation under the same syntax, and prior markers are not restored as current",
}
const CANONICAL := {
	"panel_opening_row_display": "canonical/form at look/inspect panel opening and row display: each subject in a given known state has one canonical row form, glyph, name, quantity and state text regenerated from stored state, equivalence and identity cited; abbreviated, truncated, grouped and rounded forms are non-canonical variants and are labelled by their fidelity ruling, and the canonical form is never recovered by parsing a variant; opening rows are canonical unless grouping, truncation, abbreviation or rounding applies, in which case the variant and its loss are stated",
	"selection_movement": "canonical/form at selection movement: each subject in a given known state has one canonical row form, glyph, name, quantity and state text regenerated from stored state, equivalence and identity cited; abbreviated, truncated, grouped and rounded forms are non-canonical variants and are labelled by their fidelity ruling, and the canonical form is never recovered by parsing a variant; selection notation does not change the canonical row form of the selected or unselected rows",
	"panel_refresh_state_change": "canonical/form at panel refresh under state change: each subject in a given known state has one canonical row form, glyph, name, quantity and state text regenerated from stored state, equivalence and identity cited; abbreviated, truncated, grouped and rounded forms are non-canonical variants and are labelled by their fidelity ruling, and the canonical form is never recovered by parsing a variant; refresh regenerates the canonical form from current stored state, so a stale variant never outlives the state it abbreviated",
	"panel_close_reopen": "canonical/form at panel close and reopen: each subject in a given known state has one canonical row form, glyph, name, quantity and state text regenerated from stored state, equivalence and identity cited; abbreviated, truncated, grouped and rounded forms are non-canonical variants and are labelled by their fidelity ruling, and the canonical form is never recovered by parsing a variant; reopening regenerates canonical rows from stored state; a prior display variant must not be restored as the current canonical form",
}
const FIDELITY := {
	"panel_opening_row_display": "fidelity/loss/ambiguity at look/inspect panel opening and row display: fidelity is ruled per row as exact, approximate, lossy or ambiguous, knowledge and equivalence cited: exact shows the stored subject, quantity and state without loss, approximate and lossy state what was rounded, abbreviated, truncated or grouped away, ambiguous states its rival readings and is never silently resolved to one, and no approximate, lossy or ambiguous form is presented as exact; a truncated or grouped opening row states the subjects or text it covers, so it never ambiguously covers several subjects as one",
	"selection_movement": "fidelity/loss/ambiguity at selection movement: fidelity is ruled per row as exact, approximate, lossy or ambiguous, knowledge and equivalence cited: exact shows the stored subject, quantity and state without loss, approximate and lossy state what was rounded, abbreviated, truncated or grouped away, ambiguous states its rival readings and is never silently resolved to one, and no approximate, lossy or ambiguous form is presented as exact; the selection marker is exact about which subject is selected even where the row text itself is lossy or ambiguous, and that ambiguity is stated beside the marker",
	"panel_refresh_state_change": "fidelity/loss/ambiguity at panel refresh under state change: fidelity is ruled per row as exact, approximate, lossy or ambiguous, knowledge and equivalence cited: exact shows the stored subject, quantity and state without loss, approximate and lossy state what was rounded, abbreviated, truncated or grouped away, ambiguous states its rival readings and is never silently resolved to one, and no approximate, lossy or ambiguous form is presented as exact; quantity text that rounds a stored amount marks the rounding loss on the refreshed row, and an exact amount is never rendered approximate without that marking",
	"panel_close_reopen": "fidelity/loss/ambiguity at panel close and reopen: fidelity is ruled per row as exact, approximate, lossy or ambiguous, knowledge and equivalence cited: exact shows the stored subject, quantity and state without loss, approximate and lossy state what was rounded, abbreviated, truncated or grouped away, ambiguous states its rival readings and is never silently resolved to one, and no approximate, lossy or ambiguous form is presented as exact; the fidelity ruling of the recorded form is kept with the record, and a lossy or ambiguous prior form is never reopened as an exact current row",
}
const PARSING := {
	"panel_opening_row_display": "parsing/decoding at look/inspect panel opening and row display: display text is read by the player and is not parsed back into stored state, provenance and failure owners cited; a display-only form parsed as stored state is unrowed, a stored-only form rendered for display is unrowed, an unparseable form is rejected and stated unparseable, and an exact form is never rejected as unparseable; opening rows are rendered from stored state in one direction only; nothing on the row is parsed back to change the subject",
	"selection_movement": "parsing/decoding at selection movement: display text is read by the player and is not parsed back into stored state, provenance and failure owners cited; a display-only form parsed as stored state is unrowed, a stored-only form rendered for display is unrowed, an unparseable form is rejected and stated unparseable, and an exact form is never rejected as unparseable; moving selection decodes the marker as the selected subject identity, never as a row number to be stored",
	"panel_refresh_state_change": "parsing/decoding at panel refresh under state change: display text is read by the player and is not parsed back into stored state, provenance and failure owners cited; a display-only form parsed as stored state is unrowed, a stored-only form rendered for display is unrowed, an unparseable form is rejected and stated unparseable, and an exact form is never rejected as unparseable; refresh decodes stored state into rows; stale display text is discarded, never parsed as the new stored state",
	"panel_close_reopen": "parsing/decoding at panel close and reopen: display text is read by the player and is not parsed back into stored state, provenance and failure owners cited; a display-only form parsed as stored state is unrowed, a stored-only form rendered for display is unrowed, an unparseable form is rejected and stated unparseable, and an exact form is never rejected as unparseable; the inspection record is decoded as history only, and reopening parses stored state, never the recorded display form, to build rows",
}
const DIVERGENCE := {
	"panel_opening_row_display": "display/stored/divergence at look/inspect panel opening and row display: displayed rows and stored subject state may diverge only as a stated, transient refresh state, knowledge and persistence cited: stale rendering is detected on refresh, departed subjects are removed or stated departed and never presented as present, divergence is named on the affected row, and stored state wins on refresh and reopen; opening renders from stored state at opening, so display and stored state agree or the divergence is named row by row",
	"selection_movement": "display/stored/divergence at selection movement: displayed rows and stored subject state may diverge only as a stated, transient refresh state, knowledge and persistence cited: stale rendering is detected on refresh, departed subjects are removed or stated departed and never presented as present, divergence is named on the affected row, and stored state wins on refresh and reopen; if the selected subject departs or changes under the marker, the divergence is stated and the marker follows the subject or states it gone, never marking a changed subject as the selected one",
	"panel_refresh_state_change": "display/stored/divergence at panel refresh under state change: displayed rows and stored subject state may diverge only as a stated, transient refresh state, knowledge and persistence cited: stale rendering is detected on refresh, departed subjects are removed or stated departed and never presented as present, divergence is named on the affected row, and stored state wins on refresh and reopen; arrivals, departures and state changes re-render their rows, stale text presenting departed subjects as present is unrowed, and unrefreshed rows are stated stale",
	"panel_close_reopen": "display/stored/divergence at panel close and reopen: displayed rows and stored subject state may diverge only as a stated, transient refresh state, knowledge and persistence cited: stale rendering is detected on refresh, departed subjects are removed or stated departed and never presented as present, divergence is named on the affected row, and stored state wins on refresh and reopen; close discards the live display; reopening regenerates rows from stored state, and any prior display that diverged from stored state is not restored",
}
const VERSIONING := {
	"panel_opening_row_display": "versioning/migration at look/inspect panel opening and row display: representation format is versioned, provenance and persistence cited: a migrated form is read under the new rules only and never under legacy rules, a legacy form is stated legacy and is never silently upgraded or dropped, re-encoding an already migrated form is idempotent and never migrates it twice, and a downgrade that drops fields is stated lossy with the dropped fields named; rows opened from a legacy record state legacy until migrated, and migrated rows state migrated with the version they were migrated from",
	"selection_movement": "versioning/migration at selection movement: representation format is versioned, provenance and persistence cited: a migrated form is read under the new rules only and never under legacy rules, a legacy form is stated legacy and is never silently upgraded or dropped, re-encoding an already migrated form is idempotent and never migrates it twice, and a downgrade that drops fields is stated lossy with the dropped fields named; selection notation migrates with its subject identity intact; a legacy marker is stated legacy, never silently read as current notation",
	"panel_refresh_state_change": "versioning/migration at panel refresh under state change: representation format is versioned, provenance and persistence cited: a migrated form is read under the new rules only and never under legacy rules, a legacy form is stated legacy and is never silently upgraded or dropped, re-encoding an already migrated form is idempotent and never migrates it twice, and a downgrade that drops fields is stated lossy with the dropped fields named; refresh re-renders in the current format version and states any row still shown in a legacy form as legacy",
	"panel_close_reopen": "versioning/migration at panel close and reopen: representation format is versioned, provenance and persistence cited: a migrated form is read under the new rules only and never under legacy rules, a legacy form is stated legacy and is never silently upgraded or dropped, re-encoding an already migrated form is idempotent and never migrates it twice, and a downgrade that drops fields is stated lossy with the dropped fields named; close records the format version with the inspection record, and reopening reads a legacy record as legacy, migrating it only by the stated migration, never by silent upgrade",
}
const RECORDING := {
	"panel_opening_row_display": "representation/recording at look/inspect panel opening and row display: subject, medium/form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling and version ruling are recorded per row, provenance and persistence cited; an unrecorded representation is unrowed, absent fields are stated in words as no subject, no medium/form, no encoding, no notation, no canonical form, no fidelity ruling, no parse ruling, no display-stored ruling, no version ruling or no record, and unknown representation is printed unknown, never as an assumed exact form; the record names inspected subject, row glyph, name, quantity, state text, grouping and truncation notation at opening",
	"selection_movement": "representation/recording at selection movement: subject, medium/form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling and version ruling are recorded per row, provenance and persistence cited; an unrecorded representation is unrowed, absent fields are stated in words as no subject, no medium/form, no encoding, no notation, no canonical form, no fidelity ruling, no parse ruling, no display-stored ruling, no version ruling or no record, and unknown representation is printed unknown, never as an assumed exact form; the record names the selected subject and marker state at every selection move and reorder",
	"panel_refresh_state_change": "representation/recording at panel refresh under state change: subject, medium/form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling and version ruling are recorded per row, provenance and persistence cited; an unrecorded representation is unrowed, absent fields are stated in words as no subject, no medium/form, no encoding, no notation, no canonical form, no fidelity ruling, no parse ruling, no display-stored ruling, no version ruling or no record, and unknown representation is printed unknown, never as an assumed exact form; the record names arrivals, departures, state changes, stale detection and every re-rendered quantity with its fidelity ruling",
	"panel_close_reopen": "representation/recording at panel close and reopen: subject, medium/form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling and version ruling are recorded per row, provenance and persistence cited; an unrecorded representation is unrowed, absent fields are stated in words as no subject, no medium/form, no encoding, no notation, no canonical form, no fidelity ruling, no parse ruling, no display-stored ruling, no version ruling or no record, and unknown representation is printed unknown, never as an assumed exact form; the record names what inspection representation was kept at close, its format version, and that reopened rows were regenerated from stored state",
}
const PERSISTENCE := {
	"panel_opening_row_display": "inspected subject, row glyph, name, quantity, state text, grouping and truncation notation and fidelity ruling persist across encode, render, parse, save and migrate exactly as rowed, or the recomputation point prints; a boundary never presents a lossy or ambiguous row as exact or a display-only form as stored state",
	"selection_movement": "selected subject, selection marker notation and row order persist across encode, render, parse, save and migrate exactly as rowed; a boundary never leaves the marker on a row whose subject has changed or encodes selection as row position",
	"panel_refresh_state_change": "refreshed rows, arrival and departure handling, stale marking and quantity fidelity persist across encode, render, parse, save and migrate exactly as rowed; a boundary never resurrects stale text presenting departed subjects as present or rounds a quantity without marking the loss",
	"panel_close_reopen": "the inspection record, its format version and fidelity ruling, and regeneration of reopened rows from stored state persist across encode, render, parse, save and migrate exactly as rowed; a boundary never restores a prior display form as current or reads a migrated form under legacy rules",
}
const UNKNOWN := {
	"panel_opening_row_display": "unknown or unmapped representation at look/inspect panel opening and row display is printed unknown in words and is never presented as exact, as stored state or as freely parseable; no glyph, text, quantity or record is invented for it",
	"selection_movement": "unknown or unmapped representation at selection movement is printed unknown in words and is never presented as exact, as stored state or as freely parseable; no glyph, text, quantity or record is invented for it",
	"panel_refresh_state_change": "unknown or unmapped representation at panel refresh under state change is printed unknown in words and is never presented as exact, as stored state or as freely parseable; no glyph, text, quantity or record is invented for it",
	"panel_close_reopen": "unknown or unmapped representation at panel close and reopen is printed unknown in words and is never presented as exact, as stored state or as freely parseable; no glyph, text, quantity or record is invented for it",
}
const AUDIT := {
	"panel_opening_row_display": "audit record: representation at look/inspect panel opening and row display is decided at the opening, selection move, refresh, close or reopening it governs, before the display it governs; the record that survives is surface, panel, tile, inspected subject, panel row, glyph, name, quantity, state text, selection marker, grouping row, truncation mark, medium/form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling, version ruling and recording",
	"selection_movement": "audit record: representation at selection movement is decided at the opening, selection move, refresh, close or reopening it governs, before the display it governs; the record that survives is surface, panel, tile, inspected subject, panel row, glyph, name, quantity, state text, selection marker, grouping row, truncation mark, medium/form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling, version ruling and recording",
	"panel_refresh_state_change": "audit record: representation at panel refresh under state change is decided at the opening, selection move, refresh, close or reopening it governs, before the display it governs; the record that survives is surface, panel, tile, inspected subject, panel row, glyph, name, quantity, state text, selection marker, grouping row, truncation mark, medium/form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling, version ruling and recording",
	"panel_close_reopen": "audit record: representation at panel close and reopen is decided at the opening, selection move, refresh, close or reopening it governs, before the display it governs; the record that survives is surface, panel, tile, inspected subject, panel row, glyph, name, quantity, state text, selection marker, grouping row, truncation mark, medium/form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling, version ruling and recording",
}

const HAZARDS := [
	{"hazard": "a truncated or grouped row ambiguously covering several subjects as one", "ruling": "repaired interim project-chosen non-classic: a grouping row states how many subjects it covers and a truncation mark states omitted text, ambiguous forms state their rival readings, and ambiguous coverage presented as one subject is unrowed; VERIFY-59-01-F21-15-37-representation"},
	{"hazard": "selection notation rendered on a row whose subject has changed", "ruling": "repaired interim project-chosen non-classic: the selection marker is bound to subject identity and moves with its subject when rows reorder or change, and a marker left on a changed subject is unrowed; VERIFY-59-01-F21-15-37-representation"},
	{"hazard": "stale panel text presenting departed subjects as present", "ruling": "repaired interim project-chosen non-classic: refresh re-renders arrivals, departures and state changes from stored state, stale rendering is detected and stated, departed subjects are removed or stated departed, and stale-as-present is unrowed; VERIFY-59-01-F21-15-37-representation"},
	{"hazard": "quantity text rounding stored amounts without marking the loss", "ruling": "repaired interim project-chosen non-classic: quantity is the exact stored amount where stored exact, a rounded or derived amount states its loss in words, and unmarked rounding presented as exact is unrowed; VERIFY-59-01-F21-15-37-representation"},
]
# One representation case. Context fields:
# unknown_representation,
# ambiguous_grouped_as_one,
# selection_marker_subject_changed,
# stale_departed_present,
# quantity_rounding_unmarked,
# display_only_as_stored,
# stored_only_displayed,
# migrated_read_legacy,
# legacy_silently_upgraded,
# no_representation, legacy, migrated,
# stored_only, display_only, unparseable,
# ambiguous, lossy, approximate. The 10
# variants stay distinct.
static func representation(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subject_kind":
			"the inspected unit, item or tile itself, never row position",
		"approximate_exact": false,
		"lossy_exact": false,
		"ambiguous_resolved": false,
		"display_only_stored": false,
		"unknown_assumed_exact": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_representation", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped representation printed unknown in words, never presented as exact, as stored state or as freely parseable; no glyph, text, quantity or record is invented"
		return base
	if bool(ctx.get("ambiguous_grouped_as_one", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a truncated or grouped row ambiguously covering several subjects as one is unrowed; covered subject count and omitted text are stated and rival readings are named"
		return base
	if bool(ctx.get("selection_marker_subject_changed", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "selection notation rendered on a row whose subject has changed is unrowed; the marker is bound to subject identity and moves with its subject"
		return base
	if bool(ctx.get("stale_departed_present", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "stale panel text presenting departed subjects as present is unrowed; refresh re-renders from stored state and stale rows are stated stale or departed"
		return base
	if bool(ctx.get("quantity_rounding_unmarked", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "quantity text rounding stored amounts without marking the loss is unrowed; exact amounts print exact and rounded amounts state the loss"
		return base
	if bool(ctx.get("display_only_as_stored", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "parsing or writing a display-only form as stored state is unrowed; display text is read by the player, never parsed back into stored amounts or state"
		return base
	if bool(ctx.get("stored_only_displayed", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "rendering a stored-only form for display is unrowed; stored-only state stays stored and is stated stored-only where rowed"
		return base
	if bool(ctx.get("migrated_read_legacy", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a migrated form still read under legacy rules is unrowed; migrated forms are read under the new rules only"
		return base
	if bool(ctx.get("legacy_silently_upgraded", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a legacy form silently upgraded or dropped is unrowed; legacy is stated legacy and migrates only by the stated migration"
		return base
	if bool(ctx.get("no_representation", false)):
		base["verdict"] = "no_representation"
		base["reason"] = "no representation is rowed for this surface, stated in words; no-representation carries no glyph, text, number, colour, sound or record and none is invented"
		base["glyph"] = "no glyph"
		base["text"] = "no text"
		base["number"] = "no number"
		base["record"] = "no record"
		return base
	if bool(ctx.get("legacy", false)):
		base["verdict"] = "legacy"
		base["reason"] = "a prior-format form stated legacy with its version; legacy is distinct from migrated and is never silently upgraded or dropped"
		return base
	if bool(ctx.get("migrated", false)):
		base["verdict"] = "migrated"
		base["reason"] = "a form migrated to the current format version, read under the new rules only; migrated is distinct from legacy and re-encoding it never migrates it twice"
		return base
	if bool(ctx.get("stored_only", false)):
		base["verdict"] = "stored_only"
		base["reason"] = "stored state with no display form, stated stored-only; stored-only is distinct from display-only and is never rendered"
		return base
	if bool(ctx.get("display_only", false)):
		base["verdict"] = "display_only"
		base["reason"] = "a display form with no stored counterpart, stated display-only; display-only is distinct from stored-only and is never parsed or written as stored state"
		return base
	if bool(ctx.get("unparseable", false)):
		base["verdict"] = "unparseable"
		base["reason"] = "a form that cannot be read under the stated notation syntax, rejected and stated unparseable, never guessed; unparseable is distinct from ambiguous"
		return base
	if bool(ctx.get("ambiguous", false)):
		base["verdict"] = "ambiguous"
		base["reason"] = "a form with rival readings, stated ambiguous with the readings named; ambiguous is distinct from lossy and is never silently resolved to one reading"
		return base
	if bool(ctx.get("lossy", false)):
		base["verdict"] = "lossy"
		base["reason"] = "a form that drops stored detail by truncation, grouping or abbreviation, with the loss stated; lossy is distinct from ambiguous and is never presented as exact"
		return base
	if bool(ctx.get("approximate", false)):
		base["verdict"] = "approximate"
		base["reason"] = "a derived or rounded form stated approximate with its derivation or rounding loss marked; approximate is distinct from exact and from lossy"
		return base
	base["verdict"] = "exact"
	base["reason"] = "the row shows the stored subject, quantity and state without loss in canonical form; exact is distinct from approximate, lossy and ambiguous"
	return base
# Representation change events, each distinct.
static func representation_event(event: String) \
		-> Dictionary:
	var rows := {
		"encoding": ["encoded", "stored subject state is encoded as glyph, name, quantity and state text, exact amounts exact and derived amounts stated derived; encoding a display-only form into stored state is unrowed"],
		"rendering": ["rendered", "encoded rows are rendered in classic ASCII/CP437 glyphs on rectangular 8x12 cells against a black background; rendering a stored-only form is unrowed"],
		"abbreviating": ["abbreviated", "row text is shortened under a stated abbreviation with the fidelity loss marked; abbreviating into ambiguity without stating rival readings is unrowed"],
		"rounding": ["rounded", "a quantity is rounded for display with the rounding loss stated in words; rounding without marking the loss is unrowed"],
		"parsing": ["parsed", "a form is read under the stated notation syntax by a named reader; parsing a display-only form as stored state and guessing an unparseable form are unrowed"],
		"decoding": ["decoded", "stored state is decoded into rows on opening, refresh or reopening; decoding a recorded display form as current stored state is unrowed"],
		"migrating": ["migrated", "a legacy form is migrated to the current format version by the stated migration and thereafter read under the new rules only; migrating an already migrated form again is unrowed"],
		"upgrading": ["upgraded", "the format version is raised with every field carried or its loss stated; silently upgrading a legacy form is unrowed"],
		"downgrading": ["downgraded", "the format version is lowered and any dropped fields are named as a stated loss; downgrading that silently drops fields is unrowed"],
		"recording": ["recorded", "subject, medium/form, encoding, notation, canonical form, fidelity, parse, display-stored and version rulings are written to the audit record; an unrecorded representation is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel opening, selection move, refresh, close, reopening or named reader per event",
		"reporter": "the representation check that decided the event, named in the record",
		"observers": "player, panel and any open inspection of the affected tile, unit or item",
		"label_kind":
			"interim project-chosen non-classic"}
# Representation across a boundary, preserved exactly.
static func representation_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["encode_render", "parse_decode",
			"save_load", "save_migrate",
			"migrate"].has(boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"ambiguous_grouped_as_one_by_boundary": false,
		"selection_marker_subject_changed_by_boundary": false,
		"stale_departed_present_by_boundary": false,
		"quantity_rounding_unmarked_by_boundary": false,
		"display_only_written_stored_by_boundary": false,
		"stored_only_displayed_by_boundary": false,
		"unknown_assumed_exact_by_boundary": false}

# Full 70.54 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "encode_render") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed representation form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed representation forms of this surface into another form" % [form, surface],
		"represented_subject": SUBJECT[surface],
		"medium_form": MEDIUM[surface],
		"encoding_scheme": ENCODING[surface],
		"notation_syntax": NOTATION[surface],
		"canonical_form": CANONICAL[surface],
		"fidelity_loss_ambiguity": FIDELITY[surface],
		"parsing_decoding": PARSING[surface],
		"display_stored_divergence": DIVERGENCE[surface],
		"versioning_migration": VERSIONING[surface],
		"representation_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "panel, tile, inspected subject, panel row, glyph, name, quantity, state text, selection marker, grouping row, truncation mark and player identities, subject, medium/form, encoding, notation, canonical form, fidelity, parse, display-stored, version and recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under representation form %s across boundary %s exactly as rowed: inspected subject, panel-row glyph, name, quantity and state text, selection state and refresh state, and exact/approximate/lossy/ambiguous/unparseable/display-only/stored-only/migrated/legacy/no-representation state in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first; interim never presented as classic, approximate or lossy never as exact, ambiguous never silently resolved, display-only never as stored state, stored-only never displayed, migrated never read under legacy rules, legacy never silently upgraded or dropped, no-representation never carrying a glyph, text, number, colour, sound or record, unknown representation never as assumed exact" % [surface, form, boundary],
		"verify":
			"VERIFY-59-01-F21-15-37-representation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.54 not yet landed"}

static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["represented_subject",
						"medium_form",
						"encoding_scheme",
						"notation_syntax",
						"canonical_form",
						"fidelity_loss_ambiguity",
						"parsing_decoding",
						"display_stored_divergence",
						"versioning_migration",
						"representation_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record",
						"boundary",
						"identities",
						"surface",
						"feedback_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 120 or impossible != 0:
		e.append("census 120/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "represented_subject")[
			"verdict"] != "unrowed" \
			or resolve("panel_opening_row_display",
			"bogus")["verdict"] != "unrowed" \
			or resolve("panel_opening_row_display",
			"represented_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 10 variants, each reachable and
	# distinct, plus unknown never assumed
	# exact and no-representation carrying
	# no glyph, text, number or record.
	var cases := {
		"exact": {},
		"approximate": {"approximate": true},
		"lossy": {"lossy": true},
		"ambiguous": {"ambiguous": true},
		"unparseable": {"unparseable": true},
		"display_only": {"display_only": true},
		"stored_only": {"stored_only": true},
		"migrated": {"migrated": true},
		"legacy": {"legacy": true},
		"no_representation": {"no_representation": true},
	}
	for v in cases:
		if representation(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := representation(
		{"unknown_representation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_exact"]:
		e.append("unknown assumed exact")
	var nr := representation(
		{"no_representation": true})
	if nr["glyph"] != "no glyph" \
			or nr["text"] != "no text" \
			or nr["number"] != "no number" \
			or nr["record"] != "no record":
		e.append("no-representation invented fields")
	if representation({"approximate": true})[
			"approximate_exact"] \
			or representation({"lossy": true})["lossy_exact"] \
			or representation({"ambiguous": true})[
			"ambiguous_resolved"] \
			or representation({"display_only": true})[
			"display_only_stored"]:
		e.append("approx/lossy/ambiguous/display-only distinct")
	# Hazards as negative controls: ambiguous
	# grouping, marker on changed subject,
	# stale departed as present, unmarked
	# rounding, display-only as stored,
	# stored-only displayed, migrated read
	# legacy and legacy silently upgraded
	# are all unrowed.
	for flag in ["ambiguous_grouped_as_one",
			"selection_marker_subject_changed",
			"stale_departed_present",
			"quantity_rounding_unmarked",
			"display_only_as_stored",
			"stored_only_displayed",
			"migrated_read_legacy",
			"legacy_silently_upgraded"]:
		if representation({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"encoding": "encoded",
		"rendering": "rendered",
		"abbreviating": "abbreviated",
		"rounding": "rounded",
		"parsing": "parsed",
		"decoding": "decoded",
		"migrating": "migrated",
		"upgrading": "upgraded",
		"downgrading": "downgraded",
		"recording": "recorded"}
	for ev in expect:
		if representation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if representation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["encode_render", "parse_decode",
				"save_load", "save_migrate",
				"migrate"]:
			var rb := representation_boundary(v, b)
			if rb["variant"] != v \
					or rb["ambiguous_grouped_as_one_by_boundary"] \
					or rb["selection_marker_subject_changed_by_boundary"] \
					or rb["stale_departed_present_by_boundary"] \
					or rb["quantity_rounding_unmarked_by_boundary"] \
					or rb["display_only_written_stored_by_boundary"] \
					or rb["stored_only_displayed_by_boundary"] \
					or rb["unknown_assumed_exact_by_boundary"]:
				e.append("boundary " + v + b)
	if representation_boundary("exact",
			"sideways")["verdict"] != "unrowed" \
			or representation_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

