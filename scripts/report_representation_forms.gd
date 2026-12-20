class_name ReportRepresentationForms
extends RefCounted
## Prompt 13.42 sole owner: report representation forms.
## Host Prompt 13.41 cited, restated none; cites identity
## (round 58)/knowledge (round 40), glyph/palette/tileset
## neighbours 4.1-4.9, 5.1-5.7, 24.3-24.24, measurement
## (round 36)/equivalence (round 49), parser/syntax
## neighbours 1.3, 22.1, 27.2, 28.12, 31.6, 52.2,
## provenance (round 48)/failure, persistence, 70.54
## representation template, registers 140.39/444.36 by
## label; none restated. No live consumers rewired, no
## screen changed.
## Genuine evidence first: announcements.txt header :6 UCR
## unit combat/hunting/sparring reports, :7 UCR_A associated
## to any active report and creates none, header BOX/P/R
## flags pause and recenter the game, :117 CANCEL_JOB
## A_D:D_D; interface.txt :1099 D_REPORTS, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only; capture 17 flat
## listed rows, duplicates uncollapsed, Enter: View report;
## capture 16 announcement repeat-collapse x395/x20
## (announcements surface only, exact count shown). Zero
## representation/notation/encoding/abbreviat/canonical/
## legacy/migrat/severity tokens in genuine announcements,
## interface and d_init text (grep verified, 0 hits in all
## three). No report text notation, subject naming, date or
## quantity encoding, severity/category notation, same-name
## or abbreviation ambiguity, displayed-versus-stored, or
## legacy parsing/migration/pruning rule is evidenced for
## reports, and no classic report representation behaviour
## exists to copy.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-59-01-F19-13-42-representation,
## VERIFY-139-01-F18-13-42-representation, template 70.54.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-139-01-F18-13-42-representation"
const SPEC_VERIFY := "VERIFY-59-01-F19-13-42-representation"
const GENUINE := {"ucr_association_evidenced": true, "ucr_a_no_create_evidenced": true, "announcement_box_pause_recenter_evidenced": true, "cancel_job_announcement_evidenced": true, "announcement_repeat_collapse_evidenced": true, "represented_subject_evidenced": false, "representation_medium_form_evidenced": false, "encoding_scheme_evidenced": false, "notation_syntax_evidenced": false, "canonical_form_evidenced": false, "fidelity_loss_ambiguity_evidenced": false, "parsing_decoding_evidenced": false, "display_vs_stored_divergence_evidenced": false, "format_versioning_migration_evidenced": false, "representation_recording_evidenced": false}
const SURFACES := ["report_announcement_generation", "report_list_display", "report_subject_linking", "report_persistence_pruning"]
const FORMS := ["represented_subject", "representation_medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_vs_stored_divergence", "format_versioning_migration", "representation_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"report_announcement_generation": ["represented_subject", "representation_medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_vs_stored_divergence", "representation_recording"],
	"report_list_display": ["represented_subject", "representation_medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_vs_stored_divergence", "representation_recording"],
	"report_subject_linking": ["represented_subject", "representation_medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_vs_stored_divergence", "representation_recording"],
	"report_persistence_pruning": ["represented_subject", "representation_medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_vs_stored_divergence", "format_versioning_migration", "representation_recording"],
}
const HAZARDS := {
	"same_name_wrong_subject": "repaired interim",
	"severity_colour_identical": "repaired interim",
	"displayed_diverges_stored_after_pruning": "repaired interim",
	"legacy_date_quantity_shifted": "repaired interim",
	"approximate_lossy_as_exact": "repaired interim",
	"display_only_as_stored": "repaired interim",
}
## One census row interim: surface x representation form,
## full 70.54 tuple fields cited. Impossible print so.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"represented_subject":
				behaviour = "what subject, event, date, quantity, severity and category a report represents is printed interim citing identity (round 58) and knowledge (round 40), no-representation rows printing no subject invented"
			"representation_medium_form":
				behaviour = "the glyph, icon, text, number, colour, sound or record medium is printed interim citing glyph/palette/tileset neighbours 4.1-4.9, 5.1-5.7, 24.3-24.24, severity or category colour never rendered identically across distinct classes without that being stated"
			"encoding_scheme":
				behaviour = "how subject, date and quantities are encoded is printed interim citing measurement (round 36) and equivalence (round 49), a legacy report never parsed with date or quantity shifted without that being stated"
			"notation_syntax":
				behaviour = "report and announcement text notation, subject naming and abbreviation syntax are printed interim citing parser/syntax neighbours 1.3, 22.1, 27.2, 28.12, 31.6, 52.2, abbreviated or same-name subject text never making a report denote the wrong subject"
			"canonical_form":
				behaviour = "the canonical form of a report row and stored record is printed interim citing equivalence and identity, exact distinct from approximate, a displayed row never diverging from the record it opens without that being stated"
			"fidelity_loss_ambiguity":
				behaviour = "fidelity, loss and ambiguity of abbreviation, truncation and grouping notation are printed interim citing knowledge and equivalence, lossy distinct from ambiguous, an approximate or lossy form never presented as exact, an ambiguous form never silently resolved to one reading"
			"parsing_decoding":
				behaviour = "how legacy and stored reports parse and decode is printed interim citing provenance (round 48) and failure owners, unparseable never accepted, exact never rejected, a display-only form never parsed as stored state"
			"display_vs_stored_divergence":
				behaviour = "where displayed text diverges from the stored record, including after pruning, is printed interim citing knowledge and persistence, display-only distinct from stored-only, displayed text never diverging from the stored record after pruning without that being stated, a stored-only form never displayed as if shown"
			"format_versioning_migration":
				behaviour = "the stored report encoding, version stamp, legacy migration and post-pruning remainder are printed interim citing provenance and persistence, migrated distinct from legacy, migrated never still read under legacy rules, legacy never silently upgraded or dropped, re-encoding an already migrated form ruled explicitly"
			"representation_recording":
				behaviour = "representation recording is printed interim citing provenance and persistence, subject, medium, encoding, notation, canonical form, fidelity, parse, display-stored and version rulings recorded in rowed form or stated unrecorded in words, no-representation never carrying a glyph, text, number, colour, sound or record"
	return {"ok": true, "classic": false, "reachable": reachable, "represented_subject": "represented subject interim, no subject stated in words where that is the ruling", "representation_medium_form": "representation medium/form interim, no medium/form stated in words where that is the ruling", "encoding_scheme": "encoding scheme interim, no encoding stated in words where that is the ruling", "notation_syntax": "notation/syntax interim, no notation stated in words where that is the ruling", "canonical_form": "canonical form interim, no canonical form stated in words where that is the ruling, exact distinct from approximate", "fidelity_loss_ambiguity": "fidelity/loss/ambiguity interim, no fidelity ruling stated in words where that is the ruling, lossy distinct from ambiguous, approximate/lossy never presented as exact, ambiguous never silently resolved", "parsing_decoding": "parsing/decoding interim, no parse ruling stated in words where that is the ruling, unparseable never accepted, exact never rejected", "display_vs_stored_divergence": "display-vs-stored divergence interim, no display-stored ruling stated in words where that is the ruling, display-only distinct from stored-only, display-only never written to stored state, stored-only never displayed", "format_versioning_migration": "format versioning/migration interim, no version ruling stated in words where that is the ruling, migrated distinct from legacy, legacy never silently upgraded or dropped", "representation_recording": "representation recording interim, no record stated in words where that is the ruling, no-representation never carrying a glyph, text, number, colour, sound or record", "persistence": "persistence across encode, render, parse, save and migrate interim, subject, medium, encoding, notation, canonical form, fidelity, parse, display-stored, version and record preserved or recomputation point printed, joint changes composing row-by-row, encoding, rendering, abbreviating, rounding, parsing, decoding, migrating, upgrading, downgrading and recording rowed change events with named actors/readers", "unknown_representation": "unknown and unmapped representation interim, unknown represented unknown, never shown as exact or silently resolved, unrowed representation gets no invented notation, encoding or canonical form", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Representation assessment interim: same-name wrong
## subject, severity colour identical, displayed diverging
## from stored after pruning, legacy date/quantity shifted,
## approximate/lossy as exact, display-only as stored
## flagged.
static func assess(same_name_wrong: bool, severity_identical: bool, displayed_diverges: bool, legacy_shifted: bool, lossy_as_exact: bool, display_only_stored: bool) -> Dictionary:
	var flags: Array = []
	if same_name_wrong:
		flags.append("abbreviated or same-name subject text making a report denote the wrong subject")
	if severity_identical:
		flags.append("severity or category colour rendered identically across distinct classes")
	if displayed_diverges:
		flags.append("displayed report text diverging from the stored record after pruning")
	if legacy_shifted:
		flags.append("legacy report parsed with date or quantity shifted")
	if lossy_as_exact:
		flags.append("approximate or lossy form presented as exact")
	if display_only_stored:
		flags.append("display-only form written to stored state")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 10, "label": LABEL, "verify": VERIFY}
