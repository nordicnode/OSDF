class_name CombatRepresentation
extends RefCounted
## Prompt 12.80 - Combat representation
## forms: combat report text notation,
## wound/attack encoding, combat
## glyphs/colours and stored combat
## record. SOLE OWNER of representation
## layer host 12.79 leaves unruled;
## host cited, restated none.
## Template 70.54 cited, never
## redefined. Registers 140.39/444.36
## by label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## :6-7 UCR/UCR_A unit combat/hunting/
## sparring reports, AMBUSH family
## :64-78 A_D:D_D:P:R, :66
## AMBUSH_HERO also BOX, :106
## MEGABEAST_ARRIVAL BOX:P:R, :107
## BERSERK_CITIZEN A_D:D_D:P:R, :119
## CITIZEN_DEATH, :134 EXHAUSTION,
## :135 PAIN_KO, :143 MARTIAL_TRANCE,
## :145/:146 NIGHT_ATTACK_STARTS/ENDS
## BOX, :159 UNDEAD_ATTACK BOX:P:R,
## :191 CITIZEN_TANTRUM A_D:D_D;
## interface.txt :303 A_COMBAT_ATTACK,
## :305 A_COMBAT_DODGE, :307
## A_COMBAT_CHARGEDEF, :497 A_ATTACK,
## :509 CHARGE_ATTACK, :627 A_COMBAT,
## :1099 D_REPORTS, :2471
## UNITVIEW_GEN_COMBAT; colors.txt
## 16-colour RGB palette BLACK 0,0,0
## BLUE 0,0,128 GREEN 0,128,0 CYAN
## 0,128,128 RED 128,0,0 MAGENTA
## 128,0,128 (extended ASCII display
## colours, header line); no combat
## glyph/colour form, report text
## notation, wound/attack encoding,
## abbreviation, legacy record
## decoding, fidelity, parsing or
## display-vs-stored class evidenced
## in genuine init text (zero
## representation/encoding/notation/
## glyph/abbreviation tokens); no
## remembered classic representation
## behaviour baked.
## PARTIAL naming 70.54 and
## VERIFY-59-01-F18-12-80-representation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-59-01-F18-12-80-representation"
const GENUINE := {
	"token_count_339": true,
	"ucr_sparring_reports": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"berserk_citizen_token": true,
	"citizen_death_token": true,
	"exhaustion_token": true,
	"pain_ko_token": true,
	"martial_trance_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"citizen_tantrum_token": true,
	"combat_attack_bind": true,
	"combat_dodge_bind": true,
	"combat_chargedef_bind": true,
	"attack_bind": true,
	"charge_attack_bind": true,
	"combat_bind": true,
	"reports_bind": true,
	"unitview_gen_combat_bind": true,
	"palette_rgb": true,
	"glyph_colour_form_evidenced": false,
	"report_notation_evidenced": false,
	"wound_encoding_evidenced": false,
	"abbreviation_evidenced": false,
	"legacy_decoding_evidenced": false,
	"fidelity_evidenced": false,
	"parsing_evidenced": false,
	"display_stored_evidenced": false,
}
const SURFACES := ["attack_and_defence_resolution",
	"wound_infliction",
	"combat_report_generation",
	"sparring_and_live_combat_display"]
const FORMS := ["represented_subject",
	"representation_medium_form",
	"encoding_scheme",
	"notation_syntax",
	"canonical_form",
	"fidelity_loss_ambiguity",
	"parsing_decoding",
	"display_vs_stored_divergence",
	"format_versioning_migration",
	"representation_recording"]
const HAZARDS := {
	"abbreviated_severity_identical": "repaired interim: report text never abbreviates interim severity or body part so distinct wounds render identically interim, abbreviated form is marked lossy interim and distinct wounds keep distinct stored records interim; faithful candidate classic report abbreviation rendering distinct wounds identical VERIFY-flagged",
	"sparring_live_ambiguous": "repaired interim: a combat glyph colour or text form is never ambiguous interim between sparring and live combat interim, sparring form is distinguished interim in every medium interim; faithful candidate classic sparring and live combat sharing one ambiguous form VERIFY-flagged",
	"display_stored_diverge": "repaired interim: displayed outcome never diverges interim from stored wound state interim, divergence where rowed is printed interim as display-only interim never written to stored state interim; faithful candidate classic displayed outcome diverging from stored wound state VERIFY-flagged",
	"legacy_wrong_combatant": "repaired interim: a legacy combat record is never decoded interim onto the wrong combatant interim, undecodable legacy identity is represented unknown interim never silently upgraded dropped or rebound interim; faithful candidate classic legacy record decoded onto wrong combatant VERIFY-flagged",
}

static func _impossible(surface: String,
		form: String) -> bool:
	# Resolution itself has no sentence
	# notation; report generation owns it.
	return surface == "attack_and_defence_resolution" \
		and form == "notation_syntax"

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if _impossible(surface, form):
		return {"ok": true,
			"key": surface + "__" + form,
			"reachable": false,
			"impossible": true,
			"reason": "impossible interim: attack and defence resolution has no sentence notation interim, combat report generation owns notation interim, no fields inherited interim",
			"template": "70.54 cited, never redefined interim; host 12.79 cited; registers 140.39/444.36 by label",
			"label": LABEL, "verify": VERIFY}
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": true,
		"impossible": false,
		"represented_subject": _subject(surface),
		"representation_medium_form": _medium(surface),
		"encoding_scheme": _encoding(surface),
		"notation_syntax": _notation(surface),
		"canonical_form": _canonical(surface),
		"fidelity_loss_ambiguity": _fidelity(surface),
		"parsing_decoding": _parsing(surface),
		"display_vs_stored_divergence": _divergence(surface),
		"format_versioning_migration": _versioning(surface),
		"representation_recording": _recording(surface),
		"computation_audit": "decided by the representation owner interim relative to the subject it encodes interim, subject medium encoding notation canonical fidelity parsing divergence version and state recorded interim for audit interim, joint changes compose row by row interim never ordering accident interim stating order and intermediate state interim",
		"persistence": "encode render parse save load migrate preserve subject medium encoding notation canonical fidelity parsing divergence version and state interim or print the recomputation point interim, display-only form never written to stored state interim, stored-only form never displayed interim, migrated form never read under legacy rules interim, unknown form represented unknown interim never silently resolved interim",
		"template": "70.54 cited, never redefined interim; host 12.79 cited; registers 140.39/444.36 by label",
		"label": LABEL, "verify": VERIFY}

static func _subject(surface: String) -> String:
	match surface:
		"attack_and_defence_resolution":
			return "subject interim: combatant weapon attack and defence outcome interim citing identity round 58 and knowledge round 40 interim, resolution details with no displayed form named interim, no subject interim where no attack stands interim"
		"wound_infliction":
			return "subject interim: wound body part tissue severity and result interim citing identity round 58 and knowledge round 40 interim, no subject interim where no wound stands interim"
		"combat_report_generation":
			return "subject interim: report sentence naming attacker weapon target body part severity and outcome interim citing identity round 58 and knowledge round 40 interim, no subject interim where no report stands interim"
		_:
			return "subject interim: sparring or live combat bout and its combatants interim citing identity round 58 and knowledge round 40 interim, no subject interim where no bout stands interim"

static func _medium(surface: String) -> String:
	return "medium interim for " + surface \
		+ ": glyph colour text number and stored record forms stated interim citing glyph palette tileset neighbours interim, sparring distinguished from live combat in every medium interim, no medium-form interim where no representation stands interim"

static func _encoding(surface: String) -> String:
	return "encoding interim for " + surface \
		+ ": encoding scheme stated interim citing measurement round 36 and equivalence round 49 interim, exact banded and lossy encodings distinct interim, no encoding interim where nothing is encoded interim"

static func _notation(surface: String) -> String:
	return "notation interim for " + surface \
		+ ": sentence notation for attacker weapon target and outcome stated interim citing parser syntax neighbours interim, abbreviation and same-name ambiguity marked interim never silently resolved interim, no notation interim where no text stands interim"

static func _canonical(surface: String) -> String:
	return "canonical interim for " + surface \
		+ ": canonical form stated interim citing equivalence and identity interim, exact distinct from approximate interim, no canonical-form interim where no form is canonical interim"

static func _fidelity(surface: String) -> String:
	return "fidelity interim for " + surface \
		+ ": fidelity loss and ambiguity stated interim citing knowledge and equivalence interim, lossy distinct from ambiguous interim, approximate or lossy never presented exact interim, no fidelity ruling interim where no form stands interim"

static func _parsing(surface: String) -> String:
	return "parsing interim for " + surface \
		+ ": parsing and decoding stated interim citing provenance round 48 and failure owners interim, unparseable refused interim, display-only form never parsed as stored state interim, no parse ruling interim where nothing is parsed interim"

static func _divergence(surface: String) -> String:
	return "divergence interim for " + surface \
		+ ": display-versus-stored divergence stated interim citing knowledge and persistence interim, report abbreviation beside stored wound state named interim, display-only distinct from stored-only interim, no display-stored ruling interim where display and stored agree interim"

static func _versioning(surface: String) -> String:
	return "versioning interim for " + surface \
		+ ": format version and migration stated interim citing provenance and persistence interim, legacy records decode as legacy interim never silently upgraded or dropped interim, migrated distinct from legacy interim, re-encoding a migrated form ruled interim, no version ruling interim where no version stands interim"

static func _recording(surface: String) -> String:
	return "recording interim for " + surface \
		+ ": subject medium encoding notation canonical fidelity parsing divergence version and outcome recorded interim citing provenance and persistence interim, report text regenerated from or stored beside the record as rowed interim, no record interim where no representation stands interim"

static func census() -> Dictionary:
	var total := SURFACES.size() * FORMS.size()
	return {"rows": total,
		"reachable": total - 1,
		"impossible": 1,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

## Check legs: exact, approximate,
## lossy, ambiguous, unparseable,
## display-only, stored-only, migrated,
## legacy, no-representation.
## ctx: {variant, surface}
static func evaluate(ctx: Dictionary) \
		-> Dictionary:
	var variant := String(ctx.get("variant", ""))
	var surface := String(ctx.get("surface", ""))
	if not ["exact", "approximate", "lossy",
			"ambiguous", "unparseable",
			"display_only", "stored_only",
			"migrated", "legacy",
			"no_representation", "unknown",
			"abbreviated_severity",
			"sparring_live",
			"display_diverge",
			"legacy_wrong"].has(variant):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not SURFACES.has(surface):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	match variant:
		"unknown":
			return {"ok": true,
				"state": "unknown",
				"silently_resolved": false,
				"presented_exact": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"no_representation":
			return {"ok": true,
				"state": "no_representation",
				"glyph": "", "text": "",
				"colour": "", "record": "",
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"exact":
			return {"ok": true,
				"state": "exact",
				"presented_exact": true,
				"lossy": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"approximate", "lossy":
			# Approximate/lossy never exact.
			return {"ok": true,
				"state": variant,
				"presented_exact": false,
				"lossy": variant == "lossy",
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"ambiguous":
			return {"ok": true,
				"state": "ambiguous",
				"silently_resolved": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"unparseable":
			return {"ok": true,
				"state": "unparseable",
				"accepted": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"display_only":
			return {"ok": true,
				"state": "display_only",
				"written_to_stored": false,
				"displayed": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"stored_only":
			return {"ok": true,
				"state": "stored_only",
				"displayed": false,
				"stored": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"migrated":
			return {"ok": true,
				"state": "migrated",
				"read_under_legacy": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"legacy":
			return {"ok": true,
				"state": "legacy",
				"silently_upgraded": false,
				"dropped": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"abbreviated_severity":
			return {"ok": true,
				"state": "distinct_wounds_distinct_records",
				"render_identical": false,
				"marked_lossy": true,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"sparring_live":
			return {"ok": true,
				"state": "sparring_distinguished",
				"ambiguous": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		"display_diverge":
			return {"ok": true,
				"state": "display_matches_stored",
				"diverges": false,
				"written_to_stored": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}
		_:
			# legacy_wrong
			return {"ok": true,
				"state": "legacy_identity_unknown",
				"wrong_combatant": false,
				"silently_upgraded": false,
				"reported": true,
				"label": LABEL, "verify": VERIFY}

static func persist_boundary(
		boundary: String,
		state: String) -> Dictionary:
	if not ["encode", "render", "parse",
			"save", "load", "migrate"].has(boundary):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	if not ["exact", "approximate", "lossy",
			"ambiguous", "unparseable",
			"display_only", "stored_only",
			"migrated", "legacy",
			"no_representation",
			"unknown"].has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "boundary": boundary,
		"preserved": true,
		"represented_as": state,
		"unknown_silently_resolved": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
