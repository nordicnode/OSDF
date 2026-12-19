extends RefCounted

## Prompt 1.23 sole owner: core representation forms.
## Host Prompt 1.22 cited, restated none. Template
## Prompt 70.54 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.54 and VERIFY-59-01-F15-1-23-representation.
## Registers 140.39/444.36 cited by label only.
## Subject cites identity (round 58)/knowledge
## (round 40), medium/form glyph/palette/tileset
## neighbours 4.1-4.9/5.1-5.7/24.3-24.24, encoding
## measurement (round 36)/equivalence (round 49),
## notation parser neighbours 1.3/22.1/27.2/28.12/
## 31.6/52.2, canonical equivalence/identity,
## fidelity knowledge/equivalence, parsing
## provenance (round 48)/failure, display-stored
## knowledge/persistence, versioning provenance/
## persistence, recording provenance/persistence,
## all cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names font selection only
## ([FONT:curses_640x300.png],
## [FULLFONT:curses_800x600.png],
## [GRAPHICS_FONT:curses_square_16x16.png] and
## truetype sizing in init.txt), and no general
## represented-subject, medium, encoding, notation,
## canonical-form, fidelity, parsing, display-vs-
## stored, versioning/migration or recording rule
## for core state. Those font tokens are classic
## surface rows of their own, not generalised here;
## no invented classic representation behaviour and
## no v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a surface
## inheriting no default and inventing its own
## number/name/date notation is refused (defaults
## are rowed per surface, overrides only by a
## printed row); canonical form chosen differently
## by writer and reader is refused (one canonical
## form per record, duplicate record ids refused,
## reader parse must name the same canonical form);
## display rendering written back over stored core
## state is refused (display abbreviation never
## touches stored exactness, write-back refused);
## a legacy record migrated under defaults that
## change its meaning is refused (migration
## requires a meaning-preserved statement, legacy
## read only under legacy rules, never silently
## upgraded or dropped). Exact, approximate, lossy,
## ambiguous, unparseable, display-only, stored-
## only, migrated, legacy and no-representation
## never collapse; no-representation carries no
## glyph, text, number, colour, sound or record;
## unknown/unmapped is never shown exact or safe.

const VERIFY_ROW := "VERIFY-59-01-F15-1-23-representation"
const TEMPLATE_OWNER := "70.54"
const LABEL := "interim project-chosen non-classic"
const CURRENT_VERSION := 2
const SURFACES := ["tick_simulation_state",
    "rng_distribution_state",
    "core_entity_item_site_state",
    "save_load_core_state"]
const FORMS := ["represented_subject", "medium_form",
    "encoding_scheme", "notation_syntax",
    "canonical_form", "fidelity",
    "parsing_decoding", "display_stored_divergence",
    "versioning_migration",
    "representation_recording"]
const VARIANTS := ["exact", "approximate", "lossy",
    "ambiguous", "unparseable", "display_only",
    "stored_only", "migrated", "legacy",
    "no_representation"]
const MEDIUMS := ["glyph", "icon", "text", "number",
    "colour", "sound", "record"]
const PERSISTENCE_POINTS := ["encode", "render",
    "parse", "save", "load", "migrate"]
const DEFAULTS := {
    "tick_simulation_state":
        "tick count and date in stored exact integer/record form, display date notation rowed by the calendar owner, interim",
    "rng_distribution_state":
        "seed and generator state in stored exact record form distinct from derived random values, interim",
    "core_entity_item_site_state":
        "subject name and number in stored exact form, display abbreviation only where rowed, interim",
    "save_load_core_state":
        "version-stamped stored record form with migration and recording rowed, interim",
}
const IMPOSSIBLE := {
    "save_load_core_state/medium_form":
        "saving/loading itself displays no glyph, icon, colour or sound; medium belongs to the subject representation row carried through the transition, which rows only whether that medium persists or invalidates at the printed point",
    "tick_simulation_state/versioning_migration":
        "a tick itself migrates no format; versioning belongs to the save/load core-state row, and the tick row states only the notation/encoding of tick, date and state values",
}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for form in FORMS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, form]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "core subject stated in words (tick/date/state, seed/generator, entity/item/site, number/name/stored record) citing identity/knowledge, interim"
                var medium := "medium/form glyph/icon/text/number/colour/sound/record stated, interim"
                var encoding := "encoding scheme stated in words citing measurement/equivalence, interim"
                var notation := "notation/syntax stated, surface default inherited or override printed as its own row, interim"
                var canonical := "one canonical form shared by writer and reader where several encodings exist, interim"
                var fidelity := "fidelity/loss/ambiguity stated, exact distinct from approximate and lossy distinct from ambiguous, interim"
                var parsing := "parsing/decoding ruling stated citing provenance/failure, unparseable detected never defaulted, interim"
                var divergence := "display-vs-stored divergence stated, display abbreviation never written back over stored exactness, interim"
                var versioning := "format version stamp and migration ruling stated, legacy distinct from migrated, interim"
                var recording := "encoding/rendering/abbreviating/rounding/parsing/decoding/migrating/upgrading/downgrading/recording rowed with named actors/readers, interim"
                if variant == "no_representation":
                    subject = "no subject: no-representation rows represent nothing"
                    medium = "no medium: carries no glyph, text, number, colour, sound or record"
                    encoding = "no encoding: nothing is encoded"
                    notation = "no notation: nothing is notated"
                    canonical = "no canonical form: nothing to canonicalise"
                    fidelity = "no fidelity ruling: nothing is exact or lossy"
                    parsing = "no parse ruling: nothing parses"
                    divergence = "no display-stored ruling: neither form exists"
                    versioning = "no version ruling: no format to migrate"
                    recording = "no record: only the absence row itself is printed"
                elif variant == "exact":
                    fidelity = "exact: parses back to the same subject with no loss or ambiguity"
                elif variant == "approximate":
                    fidelity = "approximate: stated approximation, never presented as exact"
                elif variant == "lossy":
                    fidelity = "lossy: stated loss, distinct from ambiguous, never presented as exact"
                elif variant == "ambiguous":
                    fidelity = "ambiguous: multiple readings marked, never silently resolved to one"
                    parsing = "parse returns the marked readings, never one silent reading"
                elif variant == "unparseable":
                    parsing = "unparseable: detected and refused, never defaulted into plausible state"
                elif variant == "display_only":
                    divergence = "display-only: rendered form exists, no stored form; parsing it as stored state refused"
                elif variant == "stored_only":
                    divergence = "stored-only: stored form exists, no display form; rendering it refused"
                elif variant == "migrated":
                    versioning = "migrated: read under current rules only after meaning-preserved migration, distinct from legacy"
                elif variant == "legacy":
                    versioning = "legacy: read only under legacy rules, never silently upgraded or dropped, distinct from migrated"
                rows.append({
                    "surface": surface,
                    "representation_form": form,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key,
                        "possible: rowed in full below, no field inherited from another row")),
                    "represented_subject": subject,
                    "medium_form": medium,
                    "encoding_scheme": encoding,
                    "notation_syntax": notation,
                    "canonical_form": canonical,
                    "fidelity": fidelity,
                    "parsing_decoding": parsing,
                    "display_stored_divergence": divergence,
                    "versioning_migration": versioning,
                    "representation_recording": recording,
                    "surface_default": String(DEFAULTS[surface]),
                    "crossing_persistence":
                        "encode/render/parse/save/load/migrate preserve the tuple where rowed or print the recomputation/invalidation point landing unknown/unmapped, never silently exact",
                    "distinction":
                        "%s is distinct from every other variant; exact distinct from approximate, lossy distinct from ambiguous, display-only distinct from stored-only, migrated distinct from legacy" % variant,
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


var _records := {}
var _unknown := {}
var _events: Array = []
var _seq := 0


func register_unknown(subject_id: String) -> Dictionary:
    if subject_id == "":
        return {"ok": false, "reason": "empty subject"}
    _unknown[subject_id] = true
    return {"ok": true, "state": "unknown_unmapped"}


func _event(kind: String, record_id: String,
        actor: String, detail: String) -> void:
    _seq += 1
    _events.append({"seq": _seq, "kind": kind,
        "record": record_id, "actor": actor,
        "detail": detail})


func events() -> Array:
    return _events.duplicate(true)


static func _has_letter(text: String) -> bool:
    for i in text.length():
        var c := text.substr(i, 1)
        if (c >= "a" and c <= "z") or (c >= "A" and c <= "Z"):
            return true
    return false


static func surface_default(surface: String) -> Dictionary:
    if not DEFAULTS.has(surface):
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "unrowed surface has no default; inventing a notation is refused"}
    return {"ok": true, "surface": surface,
        "default": String(DEFAULTS[surface]),
        "label": LABEL}


func claim_notation(surface: String,
        notation: String) -> Dictionary:
    var d := surface_default(surface)
    if not d["ok"]:
        return d
    if notation != String(DEFAULTS[surface]):
        return {"ok": false,
            "reason": "surface inventing its own number/name/date notation refused; override only by printing its own row"}
    return {"ok": true, "surface": surface,
        "notation": notation}


func _check_common(record_id: String, surface: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    if record_id == "" or _records.has(record_id):
        return {"ok": false,
            "reason": "empty or duplicate representation record refused; writer and reader share one canonical record"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason":
            "unrowed surface refused: no surface silently inherits a representation rule no core row granted"}
    if recording == "" or not _has_letter(recording):
        return {"ok": false, "reason":
            "representation recording in words required"}
    if observers.is_empty():
        return {"ok": false,
            "reason": "named observers/readers required"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false, "reason":
                "unrowed persistence point refused: " + String(point)}
    return {"ok": true}


func _store(rec: Dictionary, actor: String,
        detail: String) -> Dictionary:
    _records[String(rec["record_id"])] = rec
    _event(String(rec["state"]), String(rec["record_id"]),
        actor, detail)
    return state_of(String(rec["record_id"]))


func create_representation(record_id: String,
        surface: String, subject: String,
        medium: String, encoding: String,
        notation: String, canonical: String,
        variant: String, stored_form: String,
        display_form: String, version: int,
        loss_or_readings: String, actor: String,
        recording: String, observers: Array,
        persistence_points: Array,
        from_version: int = 0,
        meaning_preserved: String = "") -> Dictionary:
    var common := _check_common(record_id, surface,
        recording, observers, persistence_points)
    if not common["ok"]:
        return common
    if variant == "no_representation":
        return {"ok": false, "reason":
            "no-representation is created only as an absence row carrying no subject/medium/form"}
    if not VARIANTS.has(variant):
        return {"ok": false, "reason": "unrowed variant refused"}
    if subject == "" or _unknown.has(subject):
        return {"ok": false, "reason":
            "named known represented subject required; unknown/unmapped never shown exact"}
    if not MEDIUMS.has(medium):
        return {"ok": false, "reason":
            "medium/form must be glyph/icon/text/number/colour/sound/record"}
    for words in [encoding, notation, canonical]:
        if words == "" or not _has_letter(words):
            return {"ok": false, "reason":
                "encoding, notation/syntax and canonical form in words required"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason":
            "named known actor required"}
    if variant in ["approximate", "lossy", "ambiguous"] \
            and (loss_or_readings == "" \
            or not _has_letter(loss_or_readings)):
        return {"ok": false, "reason":
            "approximate/lossy must state loss, ambiguous must state readings, never none"}
    if variant == "exact" and loss_or_readings != "":
        return {"ok": false, "reason":
            "exact carrying loss/readings refused"}
    if variant == "display_only" and stored_form != "":
        return {"ok": false, "reason":
            "display-only carrying a stored form refused"}
    if variant == "display_only" and display_form == "":
        return {"ok": false, "reason":
            "display-only requires a display form"}
    if variant == "stored_only" and display_form != "":
        return {"ok": false, "reason":
            "stored-only carrying a display form refused"}
    if variant == "stored_only" and stored_form == "":
        return {"ok": false, "reason":
            "stored-only requires a stored form"}
    if variant not in ["display_only"] and stored_form == "" \
            and variant != "unparseable":
        return {"ok": false, "reason":
            "stored form required except display-only/unparseable rows"}
    if variant == "legacy" and version >= CURRENT_VERSION:
        return {"ok": false, "reason":
            "legacy at current version refused; legacy is never silently upgraded"}
    if variant == "migrated" and (from_version <= 0 \
            or from_version >= CURRENT_VERSION \
            or version != CURRENT_VERSION \
            or meaning_preserved == "" \
            or not _has_letter(meaning_preserved)):
        return {"ok": false, "reason":
            "migrated requires legacy from-version, current version and meaning-preserved statement"}
    if variant not in ["legacy", "migrated"] \
            and version != CURRENT_VERSION:
        return {"ok": false, "reason":
            "non-legacy representation carries the current version stamp"}
    var rec := {
        "record_id": record_id, "surface": surface,
        "subject": subject, "medium": medium,
        "encoding": encoding, "notation": notation,
        "canonical": canonical, "state": variant,
        "stored_form": stored_form,
        "display_form": display_form,
        "version": version,
        "from_version": from_version,
        "loss_or_readings": loss_or_readings,
        "meaning_preserved": meaning_preserved,
        "actor": actor, "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "history": [{"event": "encoded", "actor": actor,
            "surface": surface, "variant": variant}],
        "unknown_unmapped": false,
        "invalidation_point": "",
    }
    return _store(rec, actor,
        variant + " representation on " + surface)


func create_no_representation(record_id: String,
        surface: String, actor: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    var common := _check_common(record_id, surface,
        recording, observers, persistence_points)
    if not common["ok"]:
        return common
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason": "named actor required"}
    var rec := {
        "record_id": record_id, "surface": surface,
        "subject": "", "medium": "", "encoding": "",
        "notation": "", "canonical": "",
        "state": "no_representation",
        "stored_form": "", "display_form": "",
        "version": 0, "from_version": 0,
        "loss_or_readings": "",
        "meaning_preserved": "", "actor": actor,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "history": [{"event": "no_representation",
            "actor": actor, "surface": surface}],
        "unknown_unmapped": false,
        "invalidation_point": "",
    }
    return _store(rec, actor,
        "no-representation row on " + surface)


func state_of(record_id: String) -> Dictionary:
    if not _records.has(record_id):
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "no row: unmapped representation is never exact and never safe"}
    var out: Dictionary = _records[record_id].duplicate(true)
    out["ok"] = true
    if bool(out["unknown_unmapped"]):
        out["state"] = "unknown_unmapped"
    return out


func _live(record_id: String) -> Dictionary:
    if not _records.has(record_id):
        return {}
    var rec: Dictionary = _records[record_id]
    if bool(rec["unknown_unmapped"]):
        return {}
    return rec


func parse(record_id: String, reader: String,
        reader_canonical: String,
        as_stored: bool = true,
        legacy_rules: bool = false) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "unknown/unmapped representation never parses as exact"}
    if reader == "" or _unknown.has(reader):
        return {"ok": false, "reason": "named known reader required"}
    if reader_canonical != String(rec["canonical"]):
        return {"ok": false, "reason":
            "canonical form chosen differently by writer and reader refused"}
    var state := String(rec["state"])
    if state == "no_representation":
        return {"ok": false, "state": state,
            "reason": "nothing to parse"}
    if state == "unparseable":
        return {"ok": false, "state": state,
            "reason": "unparseable detected and refused, never defaulted into plausible state"}
    if state == "display_only" and as_stored:
        return {"ok": false, "state": state,
            "reason": "parsing a display-only form as stored state refused"}
    if state == "legacy" and not legacy_rules:
        return {"ok": false, "state": state,
            "reason": "legacy read only under legacy rules, never under current rules"}
    if state == "ambiguous":
        return {"ok": true, "state": state,
            "readings": String(rec["loss_or_readings"]),
            "resolved": false,
            "reason": "ambiguous readings marked, never silently resolved"}
    return {"ok": true, "state": state,
        "subject": String(rec["subject"]),
        "stored_form": String(rec["stored_form"]),
        "exact": state == "exact" or state == "migrated",
        "loss_or_readings": String(rec["loss_or_readings"])}


func render(record_id: String, actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "unknown/unmapped representation never renders as exact"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason": "named known actor required"}
    var state := String(rec["state"])
    if state == "stored_only":
        return {"ok": false, "state": state,
            "reason": "rendering a stored-only form refused"}
    if state == "no_representation":
        return {"ok": false, "state": state,
            "reason": "no-representation carries no glyph/text/number/colour/sound to render"}
    if state == "unparseable":
        return {"ok": false, "state": state,
            "reason": "unparseable form is not rendered as plausible state"}
    var shown := String(rec["display_form"])
    if shown == "":
        shown = String(rec["stored_form"])
    return {"ok": true, "state": state,
        "display_form": shown,
        "exact": state == "exact" or state == "migrated",
        "loss_or_readings": String(rec["loss_or_readings"])}


func abbreviate(record_id: String, actor: String,
        display_form: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    if actor == "" or display_form == "":
        return {"ok": false, "reason":
            "named actor and display abbreviation required"}
    if String(rec["state"]) in ["stored_only",
            "no_representation", "unparseable"]:
        return {"ok": false, "reason":
            "stored-only/no-representation/unparseable forms are not abbreviated for display"}
    rec["display_form"] = display_form
    rec["history"].append({"event": "abbreviated",
        "actor": actor, "display_form": display_form,
        "stored_form_unchanged": String(rec["stored_form"])})
    _event("abbreviated", record_id, actor, display_form)
    return state_of(record_id)


func write_display_back(record_id: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    return {"ok": false, "state": String(rec["state"]),
        "reason": "display rendering written back over stored core state refused"}


func migrate(record_id: String, actor: String,
        meaning_preserved: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason": "named known actor required"}
    if String(rec["state"]) == "migrated":
        return {"ok": false, "reason":
            "re-encoding an already migrated form refused"}
    if String(rec["state"]) != "legacy":
        return {"ok": false, "reason":
            "only legacy representations migrate"}
    if meaning_preserved == "" \
            or not _has_letter(meaning_preserved):
        return {"ok": false, "reason":
            "legacy migrated under defaults that may change meaning refused; meaning-preserved statement required"}
    rec["from_version"] = int(rec["version"])
    rec["version"] = CURRENT_VERSION
    rec["state"] = "migrated"
    rec["meaning_preserved"] = meaning_preserved
    rec["history"].append({"event": "migrated",
        "actor": actor,
        "from_version": int(rec["from_version"]),
        "meaning_preserved": meaning_preserved})
    _event("migrated", record_id, actor, meaning_preserved)
    return state_of(record_id)


func cross(record_id: String, point: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason": "named known actor required"}
    if not PERSISTENCE_POINTS.has(point):
        return {"ok": false, "reason": "unrowed crossing point refused"}
    if rec["persistence_points"].has(point):
        rec["history"].append({"event": "crossed",
            "actor": actor, "point": point,
            "state": String(rec["state"])})
        _event("crossed", record_id, actor, point)
        return state_of(record_id)
    rec["unknown_unmapped"] = true
    rec["invalidation_point"] = point
    rec["history"].append({"event": "invalidated",
        "actor": actor, "point": point})
    _event("invalidated", record_id, actor, point)
    var out := state_of(record_id)
    out["ok"] = true
    out["invalidated_at"] = point
    return out


func serialize() -> Dictionary:
    return {"format": "core_representation_record",
        "version": CURRENT_VERSION,
        "records": _records.duplicate(true),
        "unknown": _unknown.duplicate(true),
        "events": _events.duplicate(true),
        "record_count": _records.size()}


func deserialize(data: Dictionary) -> Dictionary:
    if String(data.get("format", "")) \
            != "core_representation_record":
        return {"ok": false, "reason": "wrong format refused"}
    if not data.has("records") \
            or not data.has("record_count"):
        return {"ok": false, "reason": "truncated representation set refused"}
    var records: Dictionary = data["records"]
    if records.size() != int(data["record_count"]):
        return {"ok": false, "reason": "truncated representation set refused"}
    var unknown: Dictionary = data.get("unknown", {})
    for rid in records:
        var rec: Dictionary = records[rid]
        var state := String(rec.get("state", ""))
        if not VARIANTS.has(state):
            return {"ok": false, "reason": "unrowed variant in save refused"}
        if not SURFACES.has(String(rec.get("surface", ""))):
            return {"ok": false, "reason": "unrowed surface in save refused"}
        if state == "no_representation":
            if String(rec.get("subject", "")) != "" \
                    or String(rec.get("medium", "")) != "" \
                    or String(rec.get("stored_form", "")) != "" \
                    or String(rec.get("display_form", "")) != "":
                return {"ok": false, "reason":
                    "no-representation carrying subject/medium/form in save refused"}
            continue
        if String(rec.get("subject", "")) == "" \
                or unknown.has(String(rec.get("subject", ""))):
            return {"ok": false, "reason":
                "unknown/unmapped subject bound in save refused"}
        if not MEDIUMS.has(String(rec.get("medium", ""))):
            return {"ok": false, "reason": "unrowed medium in save refused"}
        if state == "exact" \
                and String(rec.get("loss_or_readings", "")) != "":
            return {"ok": false, "reason":
                "exact carrying loss/readings in save refused"}
        if state in ["approximate", "lossy", "ambiguous"] \
                and String(rec.get("loss_or_readings", "")) == "":
            return {"ok": false, "reason":
                "approximate/lossy/ambiguous without loss/readings in save refused"}
        if state == "display_only" \
                and String(rec.get("stored_form", "")) != "":
            return {"ok": false, "reason":
                "display-only written to stored state in save refused"}
        if state == "stored_only" \
                and String(rec.get("display_form", "")) != "":
            return {"ok": false, "reason":
                "stored-only displayed in save refused"}
        if state == "legacy" \
                and int(rec.get("version", 0)) >= CURRENT_VERSION:
            return {"ok": false, "reason":
                "legacy silently upgraded in save refused"}
        if state == "migrated" and (int(rec.get("from_version", 0)) <= 0 \
                or String(rec.get("meaning_preserved", "")) == ""):
            return {"ok": false, "reason":
                "migrated without from-version/meaning in save refused"}
    _records = records.duplicate(true)
    _unknown = unknown.duplicate(true)
    _events = data.get("events", []).duplicate(true)
    _seq = _events.size()
    return {"ok": true, "record_count": _records.size()}
