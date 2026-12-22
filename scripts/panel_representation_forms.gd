class_name PanelRepresentationForms
extends RefCounted

## Prompt 16.39 sole owner: panel
## representation forms -- room, zone
## and assignment panel notation, value
## and quality numbers, owner text and
## stored assignment record, the
## representation layer only. Distinct
## file and class
## PanelRepresentationForms from Prompt
## 16.38 PanelIdentityForms
## (panel_identity_forms.gd), Prompt
## 15.37 LookPanelRepresentationForms
## (look_panel_representation_forms.gd)
## and every earlier panel owner 16 to
## 16.37 named in those files and their
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier
## panel designated-area
## representation-form owner existed.
##
## Cited never restated: host Prompt
## 16.38 exactly as the spec states for
## 16.39, the single representation
## record template 70.54 (represented
## subject, representation medium and
## form, encoding scheme, notation and
## syntax, canonical form, fidelity,
## loss and ambiguity, parsing and
## decoding, display-versus-stored
## divergence, format versioning and
## migration, representation recording,
## boundary persistence, unknown and
## unmapped representation, VERIFY
## status per row), subordinate
## registers 140.39 and 444.36 by label
## only, neighbours by label only
## (identity round 58, knowledge round
## 40, glyph, palette and tileset
## Prompts 4.1-4.9, 5.1-5.7 and
## 24.3-24.24, measurement round 36,
## equivalence round 49, parser and
## syntax Prompts 1.3, 22.1, 27.2, 28.12,
## 31.6 and 52.2, provenance round 48,
## persistence and failure owners), and
## fixture contract 6.14. This insert
## mints no rival representation
## vocabulary and prints only its own
## rows instantiating the 70.54
## template; built before 70.54 lands,
## its rows print labelled interim and
## the build reports PARTIAL naming
## 70.54.
##
## No faithful quirk -- panel rounding
## presenting an approximate room value
## as the stored value, overlapping
## assignments rendered as a single
## assignment, owner text ambiguously
## matching several citizens, or a
## legacy assignment record parsed onto
## the wrong room or zone -- is silently
## preserved or fixed; each of the
## exactly 4 hazards is ruled repaired
## interim below, labelled interim,
## project-chosen and non-classic, and
## no 5th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-59-01-F22-16-39-representation
## (owner Prompt 16.39, type EVIDENCE,
## deadline before consumers rely on
## this insert): classic 0.47.05 panel
## notation, value and quality number
## forms, owner text,
## overlapping-assignment encoding,
## panel abbreviation and rounding
## versus stored state, and legacy
## assignment-record parsing rules for
## every row below are unpinned, no
## remembered classic behaviour and no
## invented classic representation
## behaviour are baked in, every interim
## row is interim, project-chosen and
## non-classic, and while the row is
## open this prompt and its consumers
## report PARTIAL naming it, never pass.
## Owner not yet wired into any live
## panel system.


const PROMPT_OWNER := "16.39"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-59-01-F22-16-39-representation"
const VRF_IDS: Array[String] = [VRF_ID]
const SURFACES: Array[String] = [
	"room_zone_creation_panel_display",
	"assignment_editing",
	"value_quality_display",
	"assignment_persistence_save_load"]
const FORMS: Array[String] = [
	"represented_subject",
	"representation_medium_form",
	"encoding_scheme",
	"notation_syntax",
	"canonical_form",
	"fidelity_loss_ambiguity",
	"parsing_decoding",
	"display_vs_stored_divergence",
	"format_versioning_migration",
	"representation_recording"]
const STEPS: Array[String] = [
	"standing", "on_change",
	"across_boundary"]
const MATRIX := {
	"room_zone_creation_panel_display": {
		"represented_subject": "subject_display", "representation_medium_form": "medium_display",
		"encoding_scheme": "encoding_display", "notation_syntax": "notation_display",
		"canonical_form": "canonical_display", "fidelity_loss_ambiguity": "fidelity_display",
		"parsing_decoding": "parsing_display", "display_vs_stored_divergence": "divergence_display",
		"format_versioning_migration": "versioning_display", "representation_recording": "recording_display"
	},
	"assignment_editing": {
		"represented_subject": "subject_editing", "representation_medium_form": "medium_editing",
		"encoding_scheme": "encoding_editing", "notation_syntax": "notation_editing",
		"canonical_form": "canonical_editing", "fidelity_loss_ambiguity": "fidelity_editing",
		"parsing_decoding": "parsing_editing", "display_vs_stored_divergence": "divergence_editing",
		"format_versioning_migration": "versioning_editing", "representation_recording": "recording_editing"
	},
	"value_quality_display": {
		"represented_subject": "subject_value", "representation_medium_form": "medium_value",
		"encoding_scheme": "encoding_value", "notation_syntax": "notation_value",
		"canonical_form": "canonical_value", "fidelity_loss_ambiguity": "fidelity_value",
		"parsing_decoding": "parsing_value", "display_vs_stored_divergence": "divergence_value",
		"format_versioning_migration": "versioning_value", "representation_recording": "recording_value"
	},
	"assignment_persistence_save_load": {
		"represented_subject": "subject_persistence", "representation_medium_form": "medium_persistence",
		"encoding_scheme": "encoding_persistence", "notation_syntax": "notation_persistence",
		"canonical_form": "canonical_persistence", "fidelity_loss_ambiguity": "fidelity_persistence",
		"parsing_decoding": "parsing_persistence", "display_vs_stored_divergence": "divergence_persistence",
		"format_versioning_migration": "versioning_persistence", "representation_recording": "recording_persistence"
	}}
const SURFACE_ROWS := {
	"room_zone_creation_panel_display": {
		"representation": "representation interim: 1 room or zone creation and panel display by room, zone, type, size, overlap, owner, value, quality, panel row and stored assignment record",
		"subject": "subject interim: the represented room or zone, its type, size and overlapping assignments print as rowed, or no subject in words; overlapping assignments rendered as a single assignment is rejected",
		"medium": "medium interim: panel text, numbers and colours represent the room or zone as rowed, or no medium-form in words; no invented classic glyph, colour or notation is printed",
		"encoding": "encoding interim: the scheme encoding type, size and overlap prints as rowed, or no encoding in words; overlapping assignments keep separate encodings, never 1 merged form",
		"notation": "notation interim: panel notation for type, size and overlap prints as rowed, or no notation in words; abbreviation of stored geometry is marked abbreviated, never exact",
		"canonical": "canonical interim: the canonical panel form of the room or zone prints as rowed, or no canonical-form in words; a display abbreviation never replaces the canonical stored form",
		"fidelity": "fidelity interim: fidelity, loss and ambiguity of the panel form print as rowed, or no fidelity ruling in words; panel rounding presenting an approximate room value as the stored value is rejected",
		"parsing": "parsing interim: how the panel form parses back to room, zone, type, size and overlap prints as rowed, or no parse ruling in words; an ambiguous form is never silently resolved to 1 reading",
		"divergence": "divergence interim: where panel abbreviation and rounding diverge from stored geometry prints as rowed, or no display-stored ruling in words; display-only forms are never written to stored state",
		"versioning": "versioning interim: the format version of the panel form prints as rowed, or no version ruling in words; migrated forms are never still read under legacy rules",
		"recording": "recording interim: encoding, rendering, abbreviating, rounding and parsing the room or zone record with subject, medium, notation, fidelity and overlap state",
		"display": "representation display interim: the panel states the room or zone, its panel text, number and owner form and stored record and exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation state"
	},
	"assignment_editing": {
		"representation": "representation interim: 1 assignment editing by room, zone, assignment, owner, overlapping assignment, panel row and stored assignment record",
		"subject": "subject interim: the represented assignment and owner print as rowed, or no subject in words; owner text ambiguously matching several citizens is rejected as a silent resolution",
		"medium": "medium interim: owner and assignment changes are notated in panel text during editing as rowed, or no medium-form in words; no invented classic owner notation is printed",
		"encoding": "encoding interim: the scheme encoding owner and assignment during editing prints as rowed, or no encoding in words; overlapping assignments keep separate encodings while editing",
		"notation": "notation interim: editing notation for owner and assignment changes prints as rowed, or no notation in words; abbreviated owner text is marked abbreviated, never exact",
		"canonical": "canonical interim: the canonical text an assignment takes prints as rowed, or no canonical-form in words; edited display text never silently becomes the canonical stored text",
		"fidelity": "fidelity interim: fidelity, loss and ambiguity of owner text print as rowed, or no fidelity ruling in words; owner text ambiguously matching several citizens stays ambiguous, never resolved to 1 citizen",
		"parsing": "parsing interim: how edited owner text parses to 1 citizen prints as rowed, or no parse ruling in words; unparseable owner text is rejected, never accepted as an assignment",
		"divergence": "divergence interim: whether displayed owner can diverge from stored assignment prints as rowed, or no display-stored ruling in words; display-only owner text is never written to stored state",
		"versioning": "versioning interim: the format version of the edited assignment form prints as rowed, or no version ruling in words; legacy owner text is never silently upgraded or dropped",
		"recording": "recording interim: encoding, rendering, abbreviating, parsing and recording assignment edits record with assignment, owner, panel row and stored record",
		"display": "representation display interim: the panel states the assignment, its panel text and owner form and stored record and exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation state"
	},
	"value_quality_display": {
		"representation": "representation interim: 1 value or quality display by room, zone, assignment, owner, value, quality, panel row and stored assignment record",
		"subject": "subject interim: the represented value and quality of the room, zone or assignment print as rowed, or no subject in words; derived figures never print as the stored subject value",
		"medium": "medium interim: value and quality numbers represent the room or zone as rowed, or no medium-form in words; no invented classic number form is printed",
		"encoding": "encoding interim: how value and quality numbers are encoded prints as rowed, or no encoding in words; exact stored values and derived figures keep distinct encodings",
		"notation": "notation interim: value and quality notation, including rounding marks, prints as rowed, or no notation in words; a rounded figure is notated approximate, never exact",
		"canonical": "canonical interim: the canonical value and quality form prints as rowed, or no canonical-form in words; display rounding never replaces the canonical stored number",
		"fidelity": "fidelity interim: which figures are exact stored values and which are derived, and how the distinction is marked, prints as rowed, or no fidelity ruling in words; panel rounding presenting an approximate room value as the stored value is rejected",
		"parsing": "parsing interim: how displayed value and quality parse back to stored numbers prints as rowed, or no parse ruling in words; an approximate figure never parses as the exact stored value",
		"divergence": "divergence interim: where rounded display diverges from stored value and quality prints as rowed, or no display-stored ruling in words; display-only figures are never written to stored state",
		"versioning": "versioning interim: the format version of the value and quality form prints as rowed, or no version ruling in words; migrated number forms are never still read under legacy rules",
		"recording": "recording interim: encoding, rendering, rounding, parsing and recording value and quality record with exact and derived figures distinguished",
		"display": "representation display interim: the panel states the room, zone or assignment, its panel number form and stored record and exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation state"
	},
	"assignment_persistence_save_load": {
		"representation": "representation interim: 1 assignment persistence across save and load by room, zone, assignment, owner, value, quality, overlapping assignment and stored assignment record",
		"subject": "subject interim: the represented stored assignment, room or zone and owner print as rowed, or no subject in words; a legacy assignment record parsed onto the wrong room or zone is rejected",
		"medium": "medium interim: the stored assignment record represents the assignment as rowed, or no medium-form in words; stored-only forms are never displayed as panel forms",
		"encoding": "encoding interim: the stored assignment encoding prints as rowed, or no encoding in words; overlapping assignments keep separate stored encodings, never 1 merged record",
		"notation": "notation interim: stored assignment notation and syntax print as rowed, or no notation in words; panel forms regenerate from stored state only as rowed",
		"canonical": "canonical interim: the canonical stored assignment form prints as rowed, or no canonical-form in words; a legacy form never silently becomes canonical without migration",
		"fidelity": "fidelity interim: fidelity, loss and ambiguity across save, load and migration print as rowed, or no fidelity ruling in words; lossy migration is marked lossy, never exact",
		"parsing": "parsing interim: how legacy assignment records parse prints as rowed, or no parse ruling in words; a legacy assignment record parsed onto the wrong room or zone is rejected and unparseable records are never accepted",
		"divergence": "divergence interim: how panel forms regenerate from stored state and where they diverge prints as rowed, or no display-stored ruling in words; parsing a display-only form as stored state is rejected",
		"versioning": "versioning interim: the stored version stamp and migration of legacy assignment records print as rowed, or no version ruling in words; re-encoding an already migrated form and rendering a stored-only form are ruled explicitly, migrated distinct from legacy",
		"recording": "recording interim: encoding, parsing, decoding, migrating, upgrading, downgrading and recording stored assignments record with version, subject, owner and fidelity state",
		"display": "representation display interim: the panel states the assignment, its stored record and regenerated panel form and exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation state"
	}}
const FORM_ROWS := {
	"represented_subject": {
		"template_form": "represented subject interim in 70.54 terms: the room, zone, assignment, owner, value or quality represented, distinct from medium",
		"behaviour": "behaviour interim: every row names its represented subject or no subject in words; no-representation carries no glyph, text, number, colour, sound or record; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"representation_medium_form": {
		"template_form": "representation medium and form interim in 70.54 terms: glyph, icon, text, number, colour, sound or record, distinct from subject",
		"behaviour": "behaviour interim: medium and form print as rowed or no medium-form in words; no-representation carries no glyph, text, number, colour, sound or record; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"encoding_scheme": {
		"template_form": "encoding scheme interim in 70.54 terms: how subject becomes panel or stored form, distinct from notation",
		"behaviour": "behaviour interim: encoding prints as rowed or no encoding in words; overlapping assignments rendered as a single assignment is rejected; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"notation_syntax": {
		"template_form": "notation and syntax interim in 70.54 terms: panel notation, abbreviation and stored syntax, distinct from encoding",
		"behaviour": "behaviour interim: notation prints as rowed or no notation in words; abbreviated and rounded forms are marked, never exact; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"canonical_form": {
		"template_form": "canonical form interim in 70.54 terms: the 1 canonical panel or stored form, distinct from display abbreviation",
		"behaviour": "behaviour interim: canonical form prints as rowed or no canonical-form in words; display forms never silently replace the canonical stored form; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"fidelity_loss_ambiguity": {
		"template_form": "fidelity, loss and ambiguity interim in 70.54 terms: exact against approximate, lossy and ambiguous, distinct from parsing",
		"behaviour": "behaviour interim: fidelity prints as rowed or no fidelity ruling in words; panel rounding presenting an approximate room value as the stored value is rejected and approximate or lossy is never presented as exact; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"parsing_decoding": {
		"template_form": "parsing and decoding interim in 70.54 terms: reading panel, owner and legacy forms back to subjects, distinct from fidelity",
		"behaviour": "behaviour interim: parsing prints as rowed or no parse ruling in words; owner text ambiguously matching several citizens is never silently resolved, unparseable is never accepted and exact is never rejected; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"display_vs_stored_divergence": {
		"template_form": "display-versus-stored divergence interim in 70.54 terms: panel abbreviation and rounding against stored state, distinct from versioning",
		"behaviour": "behaviour interim: divergence prints as rowed or no display-stored ruling in words; display-only is never written to stored state and stored-only is never displayed; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"format_versioning_migration": {
		"template_form": "format versioning and migration interim in 70.54 terms: version stamps, legacy parsing and migration, distinct from divergence",
		"behaviour": "behaviour interim: versioning prints as rowed or no version ruling in words; a legacy assignment record parsed onto the wrong room or zone is rejected, migrated is never still read under legacy rules and legacy is never silently upgraded or dropped; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"},
	"representation_recording": {
		"template_form": "representation recording interim in 70.54 terms: the surviving record of subject, medium, encoding, notation, fidelity, parsing and version, distinct from display",
		"behaviour": "behaviour interim: encoding, rendering, abbreviating, rounding, parsing, decoding, migrating, upgrading, downgrading and recording all record subject, medium and fidelity state; exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation each print as themselves"}}

const UNKNOWN := "unknown and unmapped interim: a subject, medium, encoding, notation, canonical-form, fidelity, parse, display-stored or version fact that is unmapped prints unknown representation with the missing fact named, distinct from no-representation, where no representation is rowed, and from unparseable; unknown representation is never shown as exact or silently resolved and gets no invented glyph, text, number, colour, sound or record"
const BOUNDARY := "boundary persistence interim: encode, render, parse, save, load and migrate preserve subject, medium and form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling, version ruling and recording state exactly as rowed, or print the recomputation point; no boundary silently approximates, loses, ambiguates, upgrades, downgrades or invents a representation"
const JOINT := "joint representation interim: joint changes compose row-by-row per surface, form and step, and overlapping rooms, zones and assignments each print their own subject, encoding, fidelity and parse ruling, never ordering accident, and no assignment representation silently merges, rounds or rebinds another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a subject, encoding, notation, fidelity, parse or version claim only"
const COMPUTER := "decision and audit record interim: the designated-area owner decides representation state at creation, display, editing, rounding, parsing, saving, loading and migrating commit, before any act it gates; the surviving record names the subject, medium and form, encoding, notation, canonical form, fidelity ruling, parse ruling, display-stored ruling, version ruling, owner, panel row, stored record, readers and boundary outcome, so a disputed panel form is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"panel_rounding_approximate_value_as_stored": "repaired",
	"overlapping_assignments_rendered_single": "repaired",
	"owner_text_ambiguous_several_citizens": "repaired",
	"legacy_record_parsed_wrong_room_zone": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"exact", "approximate", "lossy",
	"ambiguous", "unparseable",
	"display_only", "stored_only",
	"migrated", "legacy",
	"no_representation"]


static func representation_row(surface: String,
		form: String, step: String) -> Dictionary:
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])
	if step == "standing":
		behaviour += "; step standing interim: subject, medium, encoding, notation, canonical form, fidelity, parse, display-stored and version state prints as rowed"
	elif step == "on_change":
		behaviour += "; step on change interim: encoding, rendering, abbreviating, rounding, parsing, decoding, migrating, upgrading, downgrading and recording are rowed change events with named actors and readers, decided before any act they gate; re-encoding an already migrated form, parsing a display-only form as stored state and rendering a stored-only form are ruled explicitly"
	else:
		behaviour += "; step across boundary interim: encode, render, parse, save, load and migrate preserve representation state exactly as rowed or print the recomputation point, and never silently approximate, lose, ambiguate, upgrade, downgrade or invent a representation at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"designated_area_representation": str(s["representation"]),
		"standing": standing,
		"representation_form": str(f["template_form"]),
		"represented_subject": str(s["subject"]),
		"representation_medium_form": str(s["medium"]),
		"encoding_scheme": str(s["encoding"]),
		"notation_syntax": str(s["notation"]),
		"canonical_form": str(s["canonical"]),
		"fidelity_loss_ambiguity": str(s["fidelity"]),
		"parsing_decoding": str(s["parsing"]),
		"display_vs_stored_divergence": str(s["divergence"]),
		"format_versioning_migration": str(s["versioning"]),
		"representation_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_representation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed representation shows no invented glyph, text, number, colour, sound or record, where a row grants no surface no surface prints in words, and no surface presents interim as classic, an approximate or lossy form as exact, an ambiguous form as silently resolved, or a display-only form as stored state",
		"template_cited": "70.54",
		"host_cited": "16.38",
		"parallel_registers_cited": "140.39 and 444.36 by label only",
		"neighbours_cited": "identity round 58, knowledge round 40, glyph palette tileset 4.1-4.9 5.1-5.7 24.3-24.24, measurement round 36, equivalence round 49, parser syntax 1.3 22.1 27.2 28.12 31.6 52.2, provenance round 48, persistence and failure owners by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged exact, approximate, lossy, ambiguous, unparseable, display-only, stored-only, migrated, legacy and no-representation panel displays, assignment edits, value and quality displays and stored records taken through encoding, rendering, abbreviating, rounding, parsing, decoding, migrating and boundary steps as negative controls for each other",
			"negative_assertions": [
				"panel rounding presents an approximate room value as the stored value",
				"overlapping assignments render as a single assignment",
				"owner text ambiguously matching several citizens resolves silently to 1 citizen",
				"a legacy assignment record parses onto the wrong room or zone",
				"exact collapses with approximate or lossy, lossy with ambiguous, display-only with stored-only, or migrated with legacy without a row",
				"exact renders approximate or lossy, or approximate or lossy presents as exact",
				"a no-representation row carries a glyph, text, number, colour, sound or record",
				"display-only writes to stored state, stored-only displays, migrated reads under legacy rules, or legacy silently upgrades or drops",
				"unknown representation prints as exact or silently resolved, or invented classic representation behaviour is printed",
				"rival vocabulary against 70.54, host 16.38 restated, a row lacks 70.54 fields, or an interim representation rule is presented as classic"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs

static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(representation_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var by_prefix := {}
	for standing in counts:
		var prefix := str(standing).split("_")[0]
		by_prefix[prefix] = int(by_prefix.get(prefix, 0)) + int(counts[standing])
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() * STEPS.size(),
		"subject_rows": int(by_prefix.get("subject", 0)),
		"medium_rows": int(by_prefix.get("medium", 0)),
		"encoding_rows": int(by_prefix.get("encoding", 0)),
		"notation_rows": int(by_prefix.get("notation", 0)),
		"canonical_rows": int(by_prefix.get("canonical", 0)),
		"fidelity_rows": int(by_prefix.get("fidelity", 0)),
		"parsing_rows": int(by_prefix.get("parsing", 0)),
		"divergence_rows": int(by_prefix.get("divergence", 0)),
		"versioning_rows": int(by_prefix.get("versioning", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 4 or int(c["forms"]) != 10 or int(c["steps"]) != 3 or int(c["rows"]) != 120 \
			or int(c["subject_rows"]) != 12 or int(c["medium_rows"]) != 12 or int(c["encoding_rows"]) != 12 \
			or int(c["notation_rows"]) != 12 or int(c["canonical_rows"]) != 12 or int(c["fidelity_rows"]) != 12 \
			or int(c["parsing_rows"]) != 12 or int(c["divergence_rows"]) != 12 or int(c["versioning_rows"]) != 12 \
			or int(c["recording_rows"]) != 12 or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := representation_row(surface, form, step)
				if  \
						str(r["designated_area_representation"]).is_empty()or str(r["representation_form"]).is_empty() \
						or not str(r["represented_subject"]).contains("subject") or not str(r["representation_medium_form"]).contains("medium") \
						or not str(r["encoding_scheme"]).contains("encoding") or not str(r["notation_syntax"]).contains("notation") \
						or not str(r["canonical_form"]).contains("canonical") or not str(r["fidelity_loss_ambiguity"]).contains("fidelity") \
						or not str(r["parsing_decoding"]).contains("parsing") or not str(r["display_vs_stored_divergence"]).contains("divergence") \
						or not str(r["format_versioning_migration"]).contains("versioning") or not str(r["representation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as exact") or not str(r["joint_representation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented glyph, text, number, colour, sound or record") or str(r["template_cited"]) != "70.54" \
						or str(r["host_cited"]) != "16.38" or str(r["parallel_registers_cited"]) != "140.39 and 444.36 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var value := representation_row("value_quality_display", "fidelity_loss_ambiguity", "standing")
	if not str(value["fidelity_loss_ambiguity"]).contains("panel rounding presenting an approximate room value as the stored value is rejected"):
		errs.append("rounding stored value")
	var overlap := representation_row("room_zone_creation_panel_display", "encoding_scheme", "standing")
	if not str(overlap["represented_subject"]).contains("overlapping assignments rendered as a single assignment is rejected"):
		errs.append("overlap single")
	var owner := representation_row("assignment_editing", "parsing_decoding", "standing")
	if not str(owner["fidelity_loss_ambiguity"]).contains("owner text ambiguously matching several citizens stays ambiguous"):
		errs.append("owner ambiguous")
	var legacy := representation_row("assignment_persistence_save_load", "format_versioning_migration", "standing")
	if not str(legacy["parsing_decoding"]).contains("a legacy assignment record parsed onto the wrong room or zone is rejected"):
		errs.append("legacy wrong room")
	var boundary := representation_row("room_zone_creation_panel_display", "represented_subject", "across_boundary")
	if not str(boundary["behaviour"]).contains("never silently approximate, lose, ambiguate, upgrade, downgrade or invent"):
		errs.append("boundary representation")
	if str(representation_row("nope", "represented_subject", "standing")["standing"]) != "rejected_unknown_surface" \
			or str(representation_row("room_zone_creation_panel_display", "nope", "standing")["standing"]) != "rejected_unknown_form" \
			or str(representation_row("room_zone_creation_panel_display", "represented_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 4:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
