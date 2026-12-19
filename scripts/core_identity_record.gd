extends RefCounted

## Prompt 1.22 sole owner: core identity forms.
## Host Prompt 1.21 cited, restated none. Template owner
## Prompt 70.53 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.53 and
## VERIFY-58-01-F15-1-22-identity. Prompt 70.29 cited
## by label only. Registers 140.38/444.35 cited by
## label only. Bearer citing reversibility (round 57)/
## lifecycle, marks provenance/equivalence, continuity
## lifecycle/persistence/causality, duplicates/copies
## provenance/equivalence/capacity (round 56)/cost
## (round 55), mistaken identity causality/risk
## (round 54)/authority (round 52), recognition
## authority (round 52)/obligation (round 53),
## loss/transfer persistence/authority (round 52)/
## obligation (round 53), recording provenance/
## persistence, all cited, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names adventure assume-identity binds
## (A_ASSUME_IDENTITY_NEW/NONE/NAME/ORIGIN/PROFESSION/
## WORSHIP in interface.txt) and
## LOCATION_RECOGNIZE_PRIESTHOOD, and no general
## entity/item/record identity bearer, identifying
## marks, continuity through transformation, merge,
## split, copying, mode change or save/load,
## duplicate/copy sameness, mistaken-identity marking,
## recognition, identity loss/transfer or identity
## recording rule. Those named binds are classic
## surface rows of their own and are not generalised
## here; no invented classic identity behaviour and
## no v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a duplicate
## silently counted as the same bearer is refused
## (duplicate/copy mint a distinct bearer with named
## source, never the same); a mistaken reference
## rebound to a same-kind replacement is refused
## (mistaken identity is marked, the claimed reference
## and its marks are never silently rebound); a mode
## change minting a new bearer losing prior history
## is refused (transformation and mode change keep
## the same bearer and append history); a record
## amendment overwriting the very marks that
## distinguished two bearers is refused (amended
## marks colliding with another same-kind live bearer
## are refused, amendment keeps the same bearer).
## Same, duplicate, copy, mistaken, recognised,
## unrecognised, transferred, lost and no-identity
## never collapse; duplicate/copy distinct from same,
## mistaken distinct from recognised, lost distinct
## from transferred; no-identity carries no bearer,
## marks, recognition or transfer; unmapped identity
## is never freely transferable. No quirk preserved.

const VERIFY_ROW := "VERIFY-58-01-F15-1-22-identity"
const TEMPLATE_OWNER := "70.53"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entity_creation_deletion",
    "item_creation_deletion", "record_creation_deletion",
    "mode_state_transitions", "record_amendment",
    "save_load_transitions"]
const FORMS := ["identity_bearer",
    "identifying_marks", "continuity_through_change",
    "duplicates_copies", "mistaken_identity",
    "recognition", "identity_loss_transfer",
    "identity_recording"]
const VARIANTS := ["same", "duplicate", "copy",
    "mistaken", "recognised", "unrecognised",
    "transferred", "lost", "no_identity"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
    "transform", "transfer", "mode_transfer"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
    "mode_state_transitions/mistaken_identity":
        "a mode transition itself mistakes nothing; mistaken-identity marking belongs to the referring record or recogniser row carried across the transition, which rows only whether that marking persists or invalidates at the printed point",
    "save_load_transitions/recognition":
        "loading itself recognises nobody; recognition belongs to the named recogniser row, and the save/load transition rows only whether loaded bearers are the same bearers, unrecognised or dangling",
}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for form in FORMS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, form]
                var impossible: bool = IMPOSSIBLE.has(key)
                var bearer_text := "named identity bearer minted by default on %s, with entity/item/record, kind, mode, predecessor and successor bearer, referring record and save identities stated, interim" % surface
                var marks_text := "identifying marks distinguishing same-kind bearers stated in words citing provenance/equivalence, interim"
                var continuity_text := "continuity through transformation, merge, split, copying, mode change and save/load rowed in words; transformation and mode change keep the same bearer, interim"
                var duplicate_text := "duplicate/copy is a distinct bearer with named source, never the same bearer, interim"
                var mistaken_text := "mistaken identity marked with claimed and actual bearer, never silently rebound to a same-kind replacement, interim"
                var recognition_text := "named recogniser recognising on stated marks citing round 52 authority and round 53 obligation, interim"
                var loss_text := "identity loss or transfer rowed with named actor and successor where transferred; lost distinct from transferred, interim"
                if variant == "no_identity":
                    bearer_text = "no bearer: no-identity rows carry no identity bearer"
                    marks_text = "no marks: no-identity rows carry no identifying marks"
                    continuity_text = "no continuity claimed: nothing continues"
                    duplicate_text = "no duplicate ruling: nothing is duplicated or copied"
                    mistaken_text = "no mistaken marking: nothing is mistaken for a bearer"
                    recognition_text = "no recognition: no-identity rows are never recognised"
                    loss_text = "no loss ruling: no identity is lost or transferred"
                elif variant == "duplicate":
                    bearer_text = "distinct duplicate bearer with named source bearer, never counted as the same bearer"
                elif variant == "copy":
                    bearer_text = "distinct copy bearer with named source bearer and generation, never presented as the original"
                elif variant == "mistaken":
                    recognition_text = "mistaken, never recognised: claimed reference marked, marks and bearer unchanged"
                elif variant == "recognised":
                    recognition_text = "recognised by the named recogniser on the stated marks"
                elif variant == "unrecognised":
                    recognition_text = "unrecognised: bearer exists, marks not yet presented or insufficient, distinct from mistaken and from no-identity"
                elif variant == "transferred":
                    bearer_text = "predecessor bearer no longer live; successor bearer named, identity transferred to it"
                    loss_text = "transferred, distinct from lost: successor bearer carries the identity"
                elif variant == "lost":
                    bearer_text = "historical bearer only: identity lost or deleted, no live bearer denotes it"
                    loss_text = "lost, distinct from transferred: no successor bearer carries the identity"
                elif variant == "same":
                    bearer_text = "the same bearer through the rowed change, history appended, never silently reminted"
                rows.append({
                    "surface": surface,
                    "identity_form": form,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key,
                        "possible: rowed in full below, no field inherited from another row")),
                    "identity_bearer": bearer_text,
                    "identifying_marks": marks_text,
                    "continuity_through_change": continuity_text,
                    "duplicates_copies": duplicate_text,
                    "mistaken_identity": mistaken_text,
                    "recognition": recognition_text,
                    "identity_loss_transfer": loss_text,
                    "identity_recording":
                        "minting, continuing, splitting, merging, duplicating, copying, mistaking, recognising, losing, transferring and recording rowed with named actors/recognisers citing provenance/persistence, interim",
                    "crossing_persistence":
                        "save/load/retire/transform/transfer preserve the tuple where rowed or print the invalidation point landing unknown/unmapped, never silently reconnected or freely transferable",
                    "distinction":
                        "%s is distinct from every other variant; duplicate/copy distinct from same, mistaken distinct from recognised, lost distinct from transferred, no-identity carrying no bearer/marks/recognition/transfer" % variant,
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


var _records := {}
var _unknown := {}
var _events: Array = []
var _seq := 0


func register_unknown(bearer_id: String) -> Dictionary:
    if bearer_id == "":
        return {"ok": false, "reason": "empty bearer"}
    _unknown[bearer_id] = true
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


static func _marks_equal(a: Array, b: Array) -> bool:
    if a.size() != b.size():
        return false
    var sa: Array = a.duplicate()
    var sb: Array = b.duplicate()
    sa.sort()
    sb.sort()
    for i in sa.size():
        if String(sa[i]) != String(sb[i]):
            return false
    return true


func _marks_collision(kind: String, marks: Array,
        except_id: String) -> String:
    for other_id in _records:
        if String(other_id) == except_id:
            continue
        var other: Dictionary = _records[other_id]
        if bool(other["live"]) \
                and String(other["kind"]) == kind \
                and String(other["state"]) in ["same",
                    "recognised", "unrecognised"] \
                and _marks_equal(other["marks"], marks):
            return String(other_id)
    return ""


func _check_common(record_id: String, surface: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    if record_id == "" or _records.has(record_id):
        return {"ok": false,
            "reason": "empty or duplicate bearer id refused; a bearer id is never reminted"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason":
            "unrowed surface refused: no surface silently inherits an identity rule no core row granted"}
    if recording == "" or not _has_letter(recording):
        return {"ok": false, "reason":
            "identity recording in words required"}
    if observers.is_empty():
        return {"ok": false,
            "reason": "named observers required"}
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


func create_bearer(bearer_id: String, surface: String,
        kind: String, mode: String, marks: Array,
        actor: String, recording: String,
        observers: Array, persistence_points: Array,
        referring_record: String = "",
        save_identity: String = "") -> Dictionary:
    var common := _check_common(bearer_id, surface,
        recording, observers, persistence_points)
    if not common["ok"]:
        return common
    if _unknown.has(bearer_id):
        return {"ok": false, "reason":
            "unknown/unmapped bearer refused, never shown as the same bearer"}
    if kind == "" or actor == "" or _unknown.has(actor):
        return {"ok": false, "reason":
            "named kind and named minting actor required, unknown actor never authorised"}
    if marks.is_empty():
        return {"ok": false, "reason":
            "identifying marks required; a bearer with no marks is no-identity, stated as such"}
    var clash := _marks_collision(kind, marks, bearer_id)
    if clash != "":
        return {"ok": false, "reason":
            "marks already distinguish live same-kind bearer " + clash + "; a duplicate is minted as a distinct duplicate, never counted as the same bearer"}
    var rec := {
        "record_id": bearer_id, "bearer_id": bearer_id,
        "surface": surface, "kind": kind, "mode": mode,
        "marks": marks.duplicate(), "state": "same",
        "live": true, "historical": false,
        "source_bearer": "", "predecessor_bearer": "",
        "successor_bearer": "",
        "referring_record": referring_record,
        "save_identity": save_identity, "actor": actor,
        "recogniser": "", "recognition_state": "unrecognised",
        "mistaken_claim": "", "generation": 0,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "history": [{"event": "minted", "actor": actor,
            "surface": surface, "kind": kind}],
        "unknown_unmapped": false, "invalidation_point": "",
    }
    return _store(rec, actor,
        "same bearer minted on " + surface)


func create_no_identity(record_id: String,
        surface: String, kind: String, actor: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    var common := _check_common(record_id, surface,
        recording, observers, persistence_points)
    if not common["ok"]:
        return common
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason":
            "named actor required"}
    var rec := {
        "record_id": record_id, "bearer_id": "",
        "surface": surface, "kind": kind, "mode": "",
        "marks": [], "state": "no_identity",
        "live": false, "historical": false,
        "source_bearer": "", "predecessor_bearer": "",
        "successor_bearer": "", "referring_record": "",
        "save_identity": "", "actor": actor,
        "recogniser": "", "recognition_state": "none",
        "mistaken_claim": "", "generation": 0,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "history": [{"event": "no_identity",
            "actor": actor, "surface": surface}],
        "unknown_unmapped": false, "invalidation_point": "",
    }
    return _store(rec, actor,
        "no-identity row on " + surface)


func state_of(record_id: String) -> Dictionary:
    if not _records.has(record_id):
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "no row: unmapped identity is never the same bearer and never freely transferable"}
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


func _derive(source_id: String, new_id: String,
        actor: String, derived_state: String) -> Dictionary:
    var src := _live(source_id)
    if src.is_empty() or not bool(src["live"]):
        return {"ok": false, "reason":
            "unknown, lost, transferred or no-identity source never duplicated or copied"}
    if new_id == "" or _records.has(new_id) \
            or _unknown.has(new_id):
        return {"ok": false, "reason":
            "distinct new bearer id required; duplicate/copy is never the same bearer"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason":
            "named actor required"}
    var rec: Dictionary = src.duplicate(true)
    rec["record_id"] = new_id
    rec["bearer_id"] = new_id
    rec["state"] = derived_state
    rec["live"] = true
    rec["historical"] = false
    rec["source_bearer"] = source_id
    rec["predecessor_bearer"] = source_id
    rec["successor_bearer"] = ""
    rec["actor"] = actor
    rec["recogniser"] = ""
    rec["recognition_state"] = "unrecognised"
    rec["mistaken_claim"] = ""
    rec["generation"] = int(src["generation"]) + 1
    rec["history"] = [{"event": derived_state,
        "actor": actor, "source_bearer": source_id,
        "generation": rec["generation"]}]
    return _store(rec, actor,
        "%s of %s, distinct bearer" % [derived_state, source_id])


func duplicate_bearer(source_id: String, new_id: String,
        actor: String) -> Dictionary:
    return _derive(source_id, new_id, actor, "duplicate")


func copy_bearer(source_id: String, new_id: String,
        actor: String) -> Dictionary:
    return _derive(source_id, new_id, actor, "copy")


func recognise(claimed_id: String, actual_id: String,
        recogniser: String,
        presented_marks: Array) -> Dictionary:
    var rec := _live(claimed_id)
    if rec.is_empty():
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "unknown/unmapped claimed bearer never recognised"}
    if recogniser == "" or _unknown.has(recogniser):
        return {"ok": false, "reason":
            "named recogniser required, unknown recogniser never authorised"}
    if String(rec["state"]) == "no_identity":
        return {"ok": false, "state": "no_identity",
            "reason": "no-identity row carries no bearer or recognition"}
    if actual_id != claimed_id:
        rec["mistaken_claim"] = actual_id
        rec["recognition_state"] = "mistaken"
        rec["history"].append({"event": "mistaken",
            "recogniser": recogniser,
            "claimed_bearer": claimed_id,
            "actual_bearer": actual_id})
        _event("mistaken", claimed_id, recogniser,
            "mistaken reference marked, never rebound to " + actual_id)
        var out := state_of(claimed_id)
        out["ok"] = false
        out["state"] = "mistaken"
        out["reason"] = "mistaken identity marked; claimed reference and marks unchanged, never silently rebound to a same-kind replacement"
        return out
    if presented_marks.is_empty() \
            or not _marks_equal(presented_marks, rec["marks"]):
        if String(rec["state"]) in ["same", "recognised"]:
            rec["state"] = "unrecognised"
        rec["recognition_state"] = "unrecognised"
        rec["history"].append({"event": "unrecognised",
            "recogniser": recogniser})
        _event("unrecognised", claimed_id, recogniser,
            "marks insufficient, distinct from mistaken")
        var out2 := state_of(claimed_id)
        out2["ok"] = false
        out2["reason"] = "unrecognised on presented marks, distinct from mistaken and from no-identity"
        return out2
    rec["recogniser"] = recogniser
    rec["mistaken_claim"] = ""
    if String(rec["state"]) in ["duplicate", "copy"]:
        rec["recognition_state"] = "recognised_distinct"
        rec["history"].append({"event": "recognised_distinct",
            "recogniser": recogniser,
            "source_bearer": rec["source_bearer"]})
        _event("recognised_distinct", claimed_id, recogniser,
            "recognised as distinct %s, never as the original" % rec["state"])
        return state_of(claimed_id)
    if String(rec["state"]) == "lost":
        rec["recognition_state"] = "recognised_historical"
        rec["history"].append(
            {"event": "recognised_historical",
            "recogniser": recogniser})
        _event("recognised_historical", claimed_id,
            recogniser, "historical bearer recognised, not live")
        return state_of(claimed_id)
    if not bool(rec["live"]):
        return {"ok": false, "state": String(rec["state"]),
            "reason": "transferred predecessor is not the live bearer; successor must be recognised"}
    rec["state"] = "recognised"
    rec["recognition_state"] = "recognised"
    rec["history"].append({"event": "recognised",
        "recogniser": recogniser})
    _event("recognised", claimed_id, recogniser,
        "recognised on stated marks")
    return state_of(claimed_id)


func amend_marks(record_id: String,
        expected_marks: Array, new_marks: Array,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty() or not bool(rec["live"]) \
            or String(rec["state"]) == "no_identity":
        return {"ok": false, "reason":
            "unknown, lost, transferred or no-identity bearer never amended"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason":
            "named actor required"}
    if not _marks_equal(expected_marks, rec["marks"]):
        rec["mistaken_claim"] = "amendment"
        rec["recognition_state"] = "mistaken"
        rec["history"].append({"event": "mistaken_amendment",
            "actor": actor})
        _event("mistaken", record_id, actor,
            "mistaken amendment of a look-alike marked, marks unchanged")
        var out := state_of(record_id)
        out["ok"] = false
        out["state"] = "mistaken"
        out["reason"] = "mistaken amendment marked; marks unchanged, never overwritten on a look-alike"
        return out
    if new_marks.is_empty():
        return {"ok": false, "reason":
            "amended marks required; removing all marks is identity loss, rowed as such"}
    var clash := _marks_collision(String(rec["kind"]),
        new_marks, record_id)
    if clash != "":
        return {"ok": false, "reason":
            "amendment would overwrite the marks distinguishing this bearer from " + clash + " refused"}
    rec["history"].append({"event": "marks_amended",
        "actor": actor,
        "prior_marks": rec["marks"].duplicate(),
        "new_marks": new_marks.duplicate()})
    rec["marks"] = new_marks.duplicate()
    rec["mistaken_claim"] = ""
    _event("marks_amended", record_id, actor,
        "same bearer, marks amended, history appended")
    return state_of(record_id)


func transform(record_id: String, new_kind: String,
        new_mode: String, actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty() or not bool(rec["live"]) \
            or String(rec["state"]) == "no_identity":
        return {"ok": false, "reason":
            "unknown, lost, transferred or no-identity bearer never transformed"}
    if actor == "" or _unknown.has(actor) \
            or new_kind == "":
        return {"ok": false, "reason":
            "named actor and successor kind required"}
    rec["history"].append({"event": "transformed",
        "actor": actor, "prior_kind": rec["kind"],
        "new_kind": new_kind, "prior_mode": rec["mode"],
        "new_mode": new_mode})
    rec["kind"] = new_kind
    rec["mode"] = new_mode
    _event("transformed", record_id, actor,
        "same bearer through transformation/mode change, history kept")
    return state_of(record_id)


func split(record_id: String, new_ids: Array,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty() or not bool(rec["live"]):
        return {"ok": false, "reason":
            "unknown or non-live bearer never split"}
    if new_ids.is_empty():
        return {"ok": false, "reason":
            "split successor bearers required"}
    var made: Array = []
    for new_id in new_ids:
        var branch = _derive(record_id, String(new_id),
            actor, "duplicate")
        if not branch["ok"]:
            return branch
        made.append(String(new_id))
    rec["history"].append({"event": "split",
        "actor": actor, "successors": made.duplicate()})
    _event("split", record_id, actor,
        "original continues; successors distinct")
    var out := state_of(record_id)
    out["successors"] = made
    return out


func merge(survivor_id: String, absorbed_id: String,
        actor: String) -> Dictionary:
    var survivor := _live(survivor_id)
    var absorbed := _live(absorbed_id)
    if survivor.is_empty() or absorbed.is_empty() \
            or not bool(survivor["live"]) \
            or not bool(absorbed["live"]) \
            or survivor_id == absorbed_id:
        return {"ok": false, "reason":
            "merge requires two distinct live bearers"}
    if actor == "" or _unknown.has(actor):
        return {"ok": false, "reason":
            "named actor required"}
    absorbed["state"] = "transferred"
    absorbed["live"] = false
    absorbed["successor_bearer"] = survivor_id
    absorbed["recognition_state"] = "none"
    absorbed["history"].append({"event": "merged",
        "actor": actor, "successor_bearer": survivor_id})
    survivor["history"].append({"event": "merge_survivor",
        "actor": actor, "absorbed_bearer": absorbed_id})
    _event("merged", absorbed_id, actor,
        "absorbed into survivor " + survivor_id)
    return state_of(survivor_id)


func transfer_identity(from_id: String, to_id: String,
        actor: String, reason: String) -> Dictionary:
    var src := _live(from_id)
    if src.is_empty() or not bool(src["live"]) \
            or String(src["state"]) == "no_identity":
        return {"ok": false, "reason":
            "unknown, lost, transferred or no-identity bearer never transferred; unmapped identity is not freely transferable"}
    if to_id == "" or _records.has(to_id) \
            or _unknown.has(to_id):
        return {"ok": false, "reason":
            "distinct successor bearer id required"}
    if actor == "" or _unknown.has(actor) \
            or reason == "" or not _has_letter(reason):
        return {"ok": false, "reason":
            "named actor and transfer reason in words required"}
    var rec: Dictionary = src.duplicate(true)
    rec["record_id"] = to_id
    rec["bearer_id"] = to_id
    rec["state"] = "recognised"
    rec["live"] = true
    rec["historical"] = false
    rec["source_bearer"] = ""
    rec["predecessor_bearer"] = from_id
    rec["successor_bearer"] = ""
    rec["actor"] = actor
    rec["recogniser"] = actor
    rec["recognition_state"] = "recognised"
    rec["mistaken_claim"] = ""
    rec["history"] = src["history"].duplicate(true)
    rec["history"].append({"event": "transfer_in",
        "actor": actor, "predecessor_bearer": from_id,
        "reason": reason})
    src["state"] = "transferred"
    src["live"] = false
    src["successor_bearer"] = to_id
    src["recognition_state"] = "none"
    src["history"].append({"event": "transferred",
        "actor": actor, "successor_bearer": to_id,
        "reason": reason})
    _event("transferred", from_id, actor,
        "identity transferred to successor " + to_id)
    return _store(rec, actor,
        "successor bearer carrying transferred identity")


func lose_identity(record_id: String, actor: String,
        reason: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty() or not bool(rec["live"]) \
            or String(rec["state"]) == "no_identity":
        return {"ok": false, "reason":
            "unknown, transferred, lost or no-identity bearer never lost again"}
    if actor == "" or _unknown.has(actor) \
            or reason == "" or not _has_letter(reason):
        return {"ok": false, "reason":
            "named actor and loss reason in words required"}
    rec["state"] = "lost"
    rec["live"] = false
    rec["historical"] = true
    rec["successor_bearer"] = ""
    rec["recognition_state"] = "none"
    rec["history"].append({"event": "lost",
        "actor": actor, "reason": reason})
    _event("lost", record_id, actor,
        "identity lost, historical bearer remains recognisable")
    return state_of(record_id)


func delete_bearer(record_id: String,
        actor: String) -> Dictionary:
    var out := lose_identity(record_id, actor,
        "bearer deleted; historical bearer remains")
    if out["ok"]:
        _records[record_id]["history"].append(
            {"event": "deleted", "actor": actor})
    return out


func cross_point(record_id: String, point: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "reason":
            "unknown/unmapped bearer refused"}
    if not PERSISTENCE_POINTS.has(point):
        return {"ok": false, "reason":
            "unrowed crossing point refused"}
    if rec["persistence_points"].has(point):
        rec["history"].append({"event": "crossed",
            "point": point, "actor": actor,
            "state": rec["state"]})
        _event("crossed", record_id, actor,
            "tuple preserved across " + point)
        return state_of(record_id)
    rec["unknown_unmapped"] = true
    rec["invalidation_point"] = point
    rec["history"].append({"event": "invalidated",
        "point": point, "actor": actor})
    _event("invalidated", record_id, actor,
        "unrowed crossing invalidates at " + point)
    var out := state_of(record_id)
    out["invalidated_at"] = point
    return out


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true),
        "record_count": _records.size(),
        "unknown": _unknown.keys(),
        "events": _events.duplicate(true), "seq": _seq}


func deserialize(data: Dictionary) -> Dictionary:
    for field in ["records", "record_count", "unknown",
            "events", "seq"]:
        if not data.has(field):
            return {"ok": false, "reason":
                "truncated identity save refused: missing " + field}
    var records: Dictionary = data["records"]
    if int(data["record_count"]) != records.size():
        return {"ok": false, "reason":
            "truncated identity set in save refused: record_count mismatch"}
    var unknown := {}
    for bearer in data["unknown"]:
        unknown[String(bearer)] = true
    for record_id in records:
        var rec: Dictionary = records[record_id]
        for field in ["record_id", "bearer_id", "surface",
                "kind", "mode", "marks", "state", "live",
                "historical", "source_bearer",
                "predecessor_bearer", "successor_bearer",
                "referring_record", "save_identity",
                "actor", "recogniser", "recognition_state",
                "mistaken_claim", "generation", "recording",
                "observers", "persistence_points",
                "history", "unknown_unmapped",
                "invalidation_point"]:
            if not rec.has(field):
                return {"ok": false, "reason":
                    "truncated record in save refused: missing " + field}
        if not SURFACES.has(String(rec["surface"])):
            return {"ok": false, "reason":
                "unrowed surface in save refused"}
        if not VARIANTS.has(String(rec["state"])):
            return {"ok": false, "reason":
                "unrowed variant in save refused"}
        if unknown.has(String(rec["bearer_id"])) \
                and String(rec["state"]) != "no_identity":
            return {"ok": false, "reason":
                "unknown bearer bound in save refused"}
        if String(rec["state"]) == "no_identity" \
                and (String(rec["bearer_id"]) != "" \
                or not rec["marks"].is_empty() \
                or bool(rec["live"]) \
                or String(rec["recognition_state"]) != "none" \
                or String(rec["successor_bearer"]) != ""):
            return {"ok": false, "reason":
                "no-identity carrying bearer/marks/recognition/transfer in save refused"}
        if String(rec["state"]) != "no_identity" \
                and rec["marks"].is_empty():
            return {"ok": false, "reason":
                "bearer with no identifying marks in save refused"}
        if String(rec["state"]) in ["duplicate", "copy"] \
                and String(rec["source_bearer"]) == "":
            return {"ok": false, "reason":
                "%s without source bearer in save refused" % rec["state"]}
        if String(rec["state"]) in ["same", "recognised",
                "unrecognised"] \
                and String(rec["source_bearer"]) != "":
            return {"ok": false, "reason":
                "duplicate/copy presented as the same bearer in save refused"}
        if String(rec["recognition_state"]) == "mistaken" \
                and String(rec["mistaken_claim"]) == "":
            return {"ok": false, "reason":
                "mistaken marking without claimed bearer in save refused"}
        if String(rec["state"]) == "recognised" \
                and String(rec["recognition_state"]) \
                    != "recognised":
            return {"ok": false, "reason":
                "mistaken/unrecognised presented as recognised in save refused"}
        if String(rec["state"]) == "transferred" \
                and (bool(rec["live"]) \
                or String(rec["successor_bearer"]) == ""):
            return {"ok": false, "reason":
                "transferred still bound to the prior live bearer in save refused"}
        if String(rec["state"]) == "lost" \
                and bool(rec["live"]):
            return {"ok": false, "reason":
                "lost still denoting a live bearer in save refused"}
        if String(rec["state"]) in ["duplicate", "copy",
                "transferred", "lost", "recognised"] \
                and rec["history"].is_empty():
            return {"ok": false, "reason":
                "identity history erased in save refused"}
        if bool(rec["unknown_unmapped"]) \
                and String(rec["invalidation_point"]) == "":
            return {"ok": false, "reason":
                "unknown/unmapped without invalidation point in save refused"}
    # Same-kind live bearers distinguished by marks:
    # a save collapsing two into one marks set refused.
    var seen_marks := {}
    for record_id in records:
        var rec2: Dictionary = records[record_id]
        if bool(rec2["live"]) and String(rec2["state"]) \
                in ["same", "recognised", "unrecognised"]:
            var marks_key: Array = rec2["marks"].duplicate()
            marks_key.sort()
            var key := String(rec2["kind"]) + "|" \
                + ",".join(marks_key)
            if seen_marks.has(key):
                return {"ok": false, "reason":
                    "amendment overwriting distinguishing marks in save refused"}
            seen_marks[key] = true
    _records = records.duplicate(true)
    _unknown = unknown
    _events = data["events"].duplicate(true)
    _seq = int(data["seq"])
    return {"ok": true, "records": _records.size()}
