extends RefCounted

## Prompt 1.21 sole owner: core reversibility forms.
## Host Prompt 1.20 cited, restated none. Template owner
## Prompt 70.52 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.52 and
## VERIFY-57-01-F15-1-21-reversibility. Registers
## 140.37/444.34 cited by label only. Subject citing
## identity/ownership, mode failure/causality, point of
## no return round 45 boundary/lifecycle, window
## time/round 45, reverser round 52 authority/round 53
## obligation, exactness persistence/determinism/
## provenance, retained effects causality/round 55
## cost/round 54 risk, partial reversal round 56
## capacity/failure, reversal-of-reversal
## causality/time, recording provenance/persistence,
## all cited, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names DESIGNATE_UNDO bound to x in
## interface.txt and TRAINING_FULL_REVERSION in
## announcements.txt, and no general creation, deletion,
## transition, amendment or save/load undo, rollback,
## restore, compensate, repair, recreate or redo rule,
## no general point of no return, default window,
## reverser, exactness, retained-effects, partial
## reversal or reversal-of-reversal rule. The
## designation bind is a named classic surface row of
## its own and is not generalised here; no invented
## classic undo behaviour and no v50/Steam behaviour
## is claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a surface
## silently inheriting a reversal mode no core row
## granted is refused (unrowed surfaces and unknown
## subjects never reverse by an invented default);
## recreation of an equivalent subject presented as
## exact identity restoration is refused (recreate
## yields a distinct equivalent subject, never the
## original identity); a default window applied where
## a surface row set a shorter one is refused (a
## surface override deadline must not exceed the core
## default deadline it overrides); amendment history
## erased when a record is restored is refused
## (history and citations are appended to, never
## cleared, in memory and on load).
## Reversible, irreversible, partially-reversible,
## compensated, restored, redo, expired-window and
## no-reversal never collapse; compensated is distinct
## from exactly restored; expired-window and
## irreversible are never reversed; no-reversal rows
## carry no mode, window or reverser; unmapped
## reversibility is never a general undo. No quirk
## preserved.

const VERIFY_ROW := "VERIFY-57-01-F15-1-21-reversibility"
const TEMPLATE_OWNER := "70.52"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entity_creation_deletion",
    "item_creation_deletion", "record_creation_deletion",
    "mode_state_transitions", "record_amendment",
    "save_load_transitions"]
const FORMS := ["reversible_subject_action",
    "reversal_mode", "point_of_no_return",
    "reversal_window_deadline", "reverser",
    "exactness", "retained_effects",
    "partial_reversal", "reversal_of_reversal",
    "reversal_recording"]
const VARIANTS := ["reversible", "irreversible",
    "partially_reversible", "compensated", "restored",
    "redo", "expired_window", "no_reversal"]
const MODES := ["undo", "rollback", "restore",
    "compensate", "repair", "recreate", "redo"]
const EXACT_MODES := ["undo", "rollback", "restore"]
const APPROXIMATE_MODES := ["compensate", "repair",
    "recreate"]
const INITIAL_STATES := ["reversible",
    "partially_reversible", "irreversible",
    "no_reversal"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
    "transform", "transfer", "mode_transfer"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
    "save_load_transitions/partial_reversal":
        "a core save/load transition restores a whole saved state or refuses; partial reversal belongs to the subject surface row that was saved, not to the save/load transition itself, which rows no partial state of its own",
    "mode_state_transitions/reversal_of_reversal":
        "a mode transition itself redoes nothing; reversal-of-reversal belongs to the subject action row carried across the transition, and the transition rows only whether that row persists or invalidates at the printed point",
}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for form in FORMS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, form]
                var impossible: bool = IMPOSSIBLE.has(key)
                var mode_text := "rowed reversal mode, one of undo/rollback/restore/compensate/repair/recreate/redo, interim"
                var window_text := "rowed reversal window with printed deadline tick, core default only where no surface row overrides it, interim"
                var reverser_text := "named reverser citing round 52 authority and round 53 obligation, interim"
                var exact_text := "exact or approximate restoration stated in words; compensated is never exactly restored, interim"
                if variant == "no_reversal":
                    mode_text = "no mode invented: no-reversal rows carry no reversal mode"
                    window_text = "no window invented: no-reversal rows carry no reversal window"
                    reverser_text = "no reverser invented: no-reversal rows name no reverser"
                    exact_text = "no exactness claimed: nothing is restored"
                elif variant == "irreversible":
                    mode_text = "no reversal mode: point of no return passed, reversal refused"
                    exact_text = "no exactness claimed: prior state is not restored"
                elif variant == "expired_window":
                    exact_text = "no exactness claimed: window expired before reversal"
                elif variant == "compensated":
                    exact_text = "approximate compensated restoration, distinct from exactly restored; retained effects stay"
                elif variant == "restored":
                    exact_text = "exactly restored prior state and identity, history retained"
                elif variant == "redo":
                    mode_text = "redo: reversal-of-reversal re-applies the successor state where rowed"
                elif variant == "partially_reversible":
                    exact_text = "partial reversal only where rowed; remainder stays in successor state until completed or expired"
                rows.append({
                    "surface": surface,
                    "reversibility_form": form,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key,
                        "possible: rowed in full below, no field inherited from another row")),
                    "reversible_subject_action":
                        "named subject and action on %s with prior and successor state identities, citing identity/ownership, interim" % surface,
                    "reversal_mode": mode_text,
                    "point_of_no_return":
                        "named general point of no return citing round 45 boundary/lifecycle, or stated in words that none is rowed, interim",
                    "reversal_window_deadline": window_text,
                    "reverser": reverser_text,
                    "exactness": exact_text,
                    "retained_effects":
                        "side effects retained versus undone listed separately citing causality, round 55 cost and round 54 risk; retained effects are never silently undone, interim",
                    "partial_reversal":
                        "partial reversal admitted only where rowed citing round 56 capacity/failure, otherwise refused, interim",
                    "reversal_of_reversal":
                        "redo admitted only where rowed citing causality/time; double reversal without redo is refused, interim",
                    "reversal_recording":
                        "every reversal, refusal, expiry, compensation, restore and redo recorded citing provenance/persistence, interim",
                    "crossing_persistence":
                        "save/load/retire/transform/transfer preserve the tuple where rowed or print the invalidation point landing unknown/unmapped, never silently reconnected to a general undo",
                    "distinction":
                        "%s is distinct from every other variant; compensated distinct from restored, expired-window and irreversible never reversed, no-reversal carrying no mode/window/reverser" % variant,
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


func create_record(record_id: String, surface: String,
        subject_id: String, action: String,
        prior_state: String, successor_state: String,
        initial_state: String, mode: String,
        point_text: String, point_tick: int,
        deadline_tick: int, core_default_deadline: int,
        default_or_override: String, override_text: String,
        reverser: String, exactness: String,
        retained_effects: Array, undone_effects: Array,
        partial_allowed: bool, redo_allowed: bool,
        recording: String, observers: Array,
        persistence_points: Array,
        cited_by: Array = [],
        history: Array = []) -> Dictionary:
    if record_id == "" or _records.has(record_id):
        return {"ok": false,
            "reason": "empty or duplicate record id refused"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason":
            "unrowed surface refused: no surface silently inherits a reversal mode no core row granted"}
    if subject_id == "" or _unknown.has(subject_id):
        return {"ok": false, "reason":
            "unknown/unmapped subject refused, never shown reversible by a general undo"}
    if action == "" or prior_state == "" \
            or successor_state == "" \
            or prior_state == successor_state:
        return {"ok": false, "reason":
            "subject action with distinct prior and successor states required"}
    if not INITIAL_STATES.has(initial_state):
        return {"ok": false, "reason":
            "initial state must be reversible, partially_reversible, irreversible or no_reversal"}
    if recording == "" or not _has_letter(recording):
        return {"ok": false, "reason":
            "reversal recording in words required"}
    if observers.is_empty():
        return {"ok": false,
            "reason": "named observers required"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false, "reason":
                "unrowed persistence point refused: " + String(point)}
    for effect in retained_effects:
        if undone_effects.has(effect):
            return {"ok": false, "reason":
                "effect both retained and undone refused: " + String(effect)}
    if initial_state in ["irreversible", "no_reversal"]:
        if mode != "none" or reverser != "" \
                or deadline_tick != -1:
            return {"ok": false, "reason":
                "%s rows carry no mode, window or reverser invented" % initial_state}
        if partial_allowed or redo_allowed:
            return {"ok": false, "reason":
                "%s rows admit no partial reversal or redo" % initial_state}
    else:
        if not MODES.has(mode) or mode == "redo":
            return {"ok": false, "reason":
                "rowed reversal mode required; redo is reversal-of-reversal, not an initial mode"}
        if reverser == "" or _unknown.has(reverser):
            return {"ok": false, "reason":
                "named reverser required, unknown reverser never authorised"}
        if point_text == "" or not _has_letter(point_text):
            return {"ok": false, "reason":
                "point of no return stated in words required, never implied"}
        if deadline_tick < 0:
            return {"ok": false, "reason":
                "reversal window deadline tick required for a reversible row"}
        if point_tick > deadline_tick:
            return {"ok": false, "reason":
                "point of no return after the window deadline refused"}
        if default_or_override == "surface_override":
            if override_text == "" \
                    or not _has_letter(override_text):
                return {"ok": false, "reason":
                    "surface override must say so explicitly in words"}
            if core_default_deadline >= 0 \
                    and deadline_tick > core_default_deadline:
                return {"ok": false, "reason":
                    "default window applied where a surface row set a shorter one refused: override deadline exceeds core default"}
        elif default_or_override == "core_default":
            if core_default_deadline >= 0 \
                    and deadline_tick != core_default_deadline:
                return {"ok": false, "reason":
                    "core default row must carry the core default deadline, not a silent variant"}
        else:
            return {"ok": false, "reason":
                "default_or_override must name core_default or surface_override"}
        if mode in EXACT_MODES and exactness != "exact":
            return {"ok": false, "reason":
                "undo/rollback/restore rows state exact restoration or are rowed as a different mode"}
        if mode in APPROXIMATE_MODES \
                and exactness == "exact":
            return {"ok": false, "reason":
                "compensate/repair/recreate presented as exact identity restoration refused; compensated is distinct from exactly restored"}
        if exactness not in ["exact", "approximate"]:
            return {"ok": false, "reason":
                "exactness must state exact or approximate"}
        if partial_allowed \
                and initial_state != "partially_reversible":
            return {"ok": false, "reason":
                "partial reversal only on a partially_reversible row"}
    var rec := {
        "record_id": record_id, "surface": surface,
        "subject_id": subject_id, "action": action,
        "prior_state": prior_state,
        "successor_state": successor_state,
        "state": initial_state, "mode": mode,
        "point_text": point_text, "point_tick": point_tick,
        "deadline_tick": deadline_tick,
        "core_default_deadline": core_default_deadline,
        "default_or_override": default_or_override,
        "override_text": override_text,
        "reverser": reverser, "exactness": exactness,
        "retained_effects": retained_effects.duplicate(),
        "undone_effects": undone_effects.duplicate(),
        "partial_allowed": partial_allowed,
        "redo_allowed": redo_allowed,
        "partial_done": false, "redo_done": false,
        "identity_restored": false,
        "equivalent_subject_id": "",
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "cited_by": cited_by.duplicate(),
        "history": history.duplicate(true),
        "unknown_unmapped": false,
        "invalidation_point": "",
    }
    _records[record_id] = rec
    _event("created", record_id, reverser,
        "%s %s on %s" % [initial_state, action, surface])
    return state_of(record_id)


func state_of(record_id: String) -> Dictionary:
    if not _records.has(record_id):
        return {"ok": false, "state": "unknown_unmapped",
            "reason": "no row: unmapped reversibility is never a general undo"}
    var out: Dictionary = _records[record_id].duplicate(true)
    out["ok"] = true
    return out


func _live(record_id: String) -> Dictionary:
    if not _records.has(record_id):
        return {}
    var rec: Dictionary = _records[record_id]
    if bool(rec["unknown_unmapped"]):
        return {}
    return rec


func expire(record_id: String, now_tick: int,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "reason":
            "unknown/unmapped record never expires into reversibility"}
    if rec["state"] not in ["reversible",
            "partially_reversible"]:
        return {"ok": false, "reason":
            "only a reversible row can expire its window; %s is distinct" % rec["state"]}
    if now_tick <= int(rec["deadline_tick"]):
        return {"ok": false, "reason":
            "window not yet expired at tick %d" % now_tick}
    rec["state"] = "expired_window"
    rec["history"].append({"event": "expired_window",
        "tick": now_tick, "actor": actor})
    _event("expired_window", record_id, actor,
        "window expired, reversal no longer admitted")
    return state_of(record_id)


func pass_point_of_no_return(record_id: String,
        now_tick: int, actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false,
            "reason": "unknown/unmapped record refused"}
    if rec["state"] not in ["reversible",
            "partially_reversible"]:
        return {"ok": false, "reason":
            "point of no return applies only to a reversible row"}
    if int(rec["point_tick"]) < 0 \
            or now_tick < int(rec["point_tick"]):
        return {"ok": false, "reason":
            "point of no return not reached"}
    rec["state"] = "irreversible"
    rec["history"].append({"event": "point_of_no_return",
        "tick": now_tick, "actor": actor,
        "point": rec["point_text"]})
    _event("irreversible", record_id, actor,
        String(rec["point_text"]))
    return state_of(record_id)


func reverse(record_id: String, actor: String,
        now_tick: int, partial: bool = false) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false, "reason":
            "unknown/unmapped record never reversed by an invented default"}
    if rec["state"] in ["irreversible", "no_reversal",
            "expired_window"]:
        return {"ok": false, "reason":
            "%s variant reversed refused" % rec["state"]}
    if rec["state"] in ["restored", "compensated"] \
            and not bool(rec["redo_done"]):
        return {"ok": false, "reason":
            "double reversal refused; reversal-of-reversal is redo where rowed"}
    if actor != String(rec["reverser"]):
        return {"ok": false, "reason":
            "only the named reverser may reverse; cited amendments reverse only by that reverser"}
    if int(rec["point_tick"]) >= 0 \
            and now_tick >= int(rec["point_tick"]):
        rec["state"] = "irreversible"
        rec["history"].append({
            "event": "point_of_no_return",
            "tick": now_tick, "actor": actor})
        _event("irreversible", record_id, actor,
            "reversal attempted at/after point of no return")
        return {"ok": false, "reason":
            "point of no return passed; row is now irreversible, distinct from expired-window"}
    if now_tick > int(rec["deadline_tick"]):
        rec["state"] = "expired_window"
        rec["history"].append({"event": "expired_window",
            "tick": now_tick, "actor": actor})
        _event("expired_window", record_id, actor,
            "reversal attempted after window deadline")
        return {"ok": false, "reason":
            "reversal window expired; expired-window is not reversible"}
    if partial:
        if not bool(rec["partial_allowed"]) \
                or rec["state"] != "partially_reversible":
            return {"ok": false, "reason":
                "partial reversal refused where not rowed"}
        if bool(rec["partial_done"]):
            # Second partial completes the reversal.
            pass
        else:
            rec["partial_done"] = true
            rec["history"].append({
                "event": "partially_reversed",
                "tick": now_tick, "actor": actor,
                "retained_effects":
                    rec["retained_effects"].duplicate()})
            _event("partially_reversed", record_id, actor,
                "remainder stays in successor state")
            var out := state_of(record_id)
            out["partial"] = true
            return out
    elif rec["state"] == "partially_reversible" \
            and not bool(rec["partial_done"]):
        return {"ok": false, "reason":
            "partially_reversible row reverses in rowed partial steps, not in one silent whole"}
    var mode := String(rec["mode"])
    if mode in APPROXIMATE_MODES:
        rec["state"] = "compensated"
        rec["identity_restored"] = false
        if mode == "recreate":
            rec["equivalent_subject_id"] = \
                String(rec["subject_id"]) + "-recreated"
    else:
        rec["state"] = "restored"
        rec["identity_restored"] = true
        rec["equivalent_subject_id"] = ""
    rec["redo_done"] = false
    rec["history"].append({"event": rec["state"],
        "tick": now_tick, "actor": actor, "mode": mode,
        "exactness": rec["exactness"],
        "retained_effects":
            rec["retained_effects"].duplicate(),
        "undone_effects":
            rec["undone_effects"].duplicate(),
        "cited_by": rec["cited_by"].duplicate()})
    _event(String(rec["state"]), record_id, actor,
        "%s by %s, retained effects stay" % [mode, actor])
    return state_of(record_id)


func redo(record_id: String, actor: String,
        now_tick: int) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false,
            "reason": "unknown/unmapped record refused"}
    if rec["state"] not in ["restored", "compensated"]:
        return {"ok": false, "reason":
            "redo is reversal-of-reversal and requires a prior reversal"}
    if not bool(rec["redo_allowed"]):
        return {"ok": false, "reason":
            "reversal-of-reversal refused where not rowed"}
    if actor != String(rec["reverser"]):
        return {"ok": false, "reason":
            "only the named reverser may redo"}
    rec["state"] = "redo"
    rec["redo_done"] = true
    rec["identity_restored"] = false
    rec["history"].append({"event": "redo",
        "tick": now_tick, "actor": actor})
    _event("redo", record_id, actor,
        "successor state re-applied")
    return state_of(record_id)


func cross_point(record_id: String, point: String,
        actor: String) -> Dictionary:
    var rec := _live(record_id)
    if rec.is_empty():
        return {"ok": false,
            "reason": "unknown/unmapped record refused"}
    if not PERSISTENCE_POINTS.has(point):
        return {"ok": false,
            "reason": "unrowed crossing point refused"}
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
    out["state"] = "unknown_unmapped"
    out["invalidated_at"] = point
    return out


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true),
        "unknown": _unknown.keys(),
        "events": _events.duplicate(true), "seq": _seq}


func deserialize(data: Dictionary) -> Dictionary:
    for field in ["records", "unknown", "events", "seq"]:
        if not data.has(field):
            return {"ok": false, "reason":
                "truncated reversibility save refused: missing " + field}
    var records: Dictionary = data["records"]
    var unknown := {}
    for subject in data["unknown"]:
        unknown[String(subject)] = true
    for record_id in records:
        var rec: Dictionary = records[record_id]
        for field in ["surface", "subject_id", "action",
                "prior_state", "successor_state", "state",
                "mode", "point_text", "point_tick",
                "deadline_tick", "core_default_deadline",
                "default_or_override", "override_text",
                "reverser", "exactness",
                "retained_effects", "undone_effects",
                "partial_allowed", "redo_allowed",
                "partial_done", "redo_done",
                "identity_restored",
                "equivalent_subject_id", "recording",
                "observers", "persistence_points",
                "cited_by", "history",
                "unknown_unmapped", "invalidation_point"]:
            if not rec.has(field):
                return {"ok": false, "reason":
                    "truncated record in save refused: missing " + field}
        if not SURFACES.has(String(rec["surface"])):
            return {"ok": false, "reason":
                "unrowed surface in save refused"}
        if not VARIANTS.has(String(rec["state"])):
            return {"ok": false, "reason":
                "unrowed variant in save refused"}
        if unknown.has(String(rec["subject_id"])):
            return {"ok": false, "reason":
                "unknown subject bound in save refused"}
        if rec["state"] in ["irreversible", "no_reversal"] \
                and (String(rec["mode"]) != "none" \
                or String(rec["reverser"]) != "" \
                or int(rec["deadline_tick"]) != -1):
            return {"ok": false, "reason":
                "%s carrying mode/window/reverser in save refused" % rec["state"]}
        if rec["state"] == "compensated" \
                and String(rec["exactness"]) == "exact":
            return {"ok": false, "reason":
                "compensated treated as exactly restored in save refused"}
        if String(rec["mode"]) == "recreate" \
                and bool(rec["identity_restored"]):
            return {"ok": false, "reason":
                "recreation claimed as the same subject in save refused"}
        if String(rec["default_or_override"]) \
                == "surface_override" \
                and int(rec["core_default_deadline"]) >= 0 \
                and int(rec["deadline_tick"]) \
                > int(rec["core_default_deadline"]):
            return {"ok": false, "reason":
                "default window over a shorter surface row in save refused"}
        for effect in rec["retained_effects"]:
            if rec["undone_effects"].has(effect):
                return {"ok": false, "reason":
                    "effect both retained and undone in save refused"}
        if rec["state"] in ["restored", "compensated",
                "redo", "expired_window"] \
                and rec["history"].is_empty():
            return {"ok": false, "reason":
                "amendment/reversal history erased in save refused"}
        if String(rec["surface"]) == "record_amendment" \
                and rec["state"] == "restored" \
                and rec["history"].is_empty():
            return {"ok": false, "reason":
                "amendment history erased when record restored in save refused"}
        if bool(rec["unknown_unmapped"]) \
                and String(rec["invalidation_point"]) == "":
            return {"ok": false, "reason":
                "unknown/unmapped without invalidation point in save refused"}
    _records = records.duplicate(true)
    _unknown = unknown
    _events = data["events"].duplicate(true)
    _seq = int(data["seq"])
    return {"ok": true, "records": _records.size()}
