extends RefCounted

## Prompt 1.43 sole owner: core exception forms.
## Host Prompt 1.42 cited, restated none. Template
## Prompt 70.74 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.74 and VERIFY-79-01-F15-1-43-exception.
## Registers 140.59/444.56 cited by label only.
## Retention (78) and scope (76) for persistence
## and applicability, classification (75) and
## authority (52) for typing and permission,
## obligation (53) and boundary (45) for duty and
## thresholds, failure (47) and absence (43) for
## loss handling and absence, signalling (77) for
## exception display transmission, cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names ORDERS_EXCEPTIONS bound to x
## in interface.txt and d_init.txt prose that more
## restrictive world parameter settings override
## feature settings, but no excepted subject,
## exception source, exception kind, applicability
## condition, precedence over the general rule,
## expiry or revocation trigger, conflict handling,
## exception display rule or exception recording
## rule for core surfaces. That bind and prose are
## not generalised into a classic core exception
## rule. No invented classic exception behaviour
## and no v50/Steam behaviour is claimed. Every
## ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a core
## surface presenting a live exemption for a case
## whose rowed exception was expired while a
## second case shares that exception is refused
## (live display over an expired exception, and
## one exception silently shared across differing
## cases unless merged conflict handling is rowed);
## a revoked core exception returning as suspended
## after save/load where no suspension was rowed
## is refused at suspension and on forged reload.
## A case excepted from an unrowed source,
## overridden by an unrowed trigger, or given
## precedence invented contrary to rows is refused.
## General, excepted, exempt, conditional,
## overridden, suspended, expired, revoked and
## no-exception never collapse.

const VERIFY_ROW := "VERIFY-79-01-F15-1-43-exception"
const TEMPLATE_OWNER := "70.74"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["embark_world_records",
    "fortress_site_lists",
    "calendar_season_displays",
    "save_load_menus",
    "core_option_init_settings"]
const TRANSITIONS := ["grant", "apply",
    "expire", "revoke"]
const VARIANTS := ["general", "excepted",
    "exempt", "conditional", "overridden",
    "suspended", "expired", "revoked",
    "no_exception"]
const SUBJECT_KINDS := ["core_rule_case",
    "mode_entry", "global_setting_case",
    "session_case", "none"]
const SOURCES := ["rowed_core_definition",
    "rowed_mode_category", "rowed_global_state",
    "rowed_session_category", "none"]
const KINDS := ["exempting", "conditional",
    "overriding", "suspending", "none"]
const CONFLICT_HANDLINGS := ["held", "returned",
    "prioritised", "merged", "released",
    "left_general", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "embark_world_records/revoke":
        "no revoked embark/world-record exception interim: a world-generation exception is not revoked after generation, it stands or expires by its rowed trigger",
    "calendar_season_displays/revoke":
        "no revoked calendar/season exception interim: a seasonal exception ends by its rowed expiry or supersession, no revocation trigger is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "excepted subject stated (core rule case, mode entry, global setting case or session case as rowed); absence of an excepted subject stated in words, interim"
                var source := "exception source stated (rowed core definition, rowed mode category, rowed global state or rowed session category as rowed), exactly as rowed and never assumed; absence of an exception source stated in words, interim"
                var kind := "exception kind stated exactly as rowed, never a blended or unnamed kind; absence of an exception kind stated in words, interim"
                var condition := "applicability condition stated exactly as rowed, never a blended or unnamed condition; absence of an applicability condition stated in words, interim"
                var precedence := "precedence over the general rule stated exactly as rowed, never blended or unnamed; precedence invented contrary to rows is refused, interim"
                var expiry := "expiry or revocation trigger stated exactly as rowed; absence of an expiry or revocation trigger stated in words, interim"
                var conflict := "conflict handling stated exactly (held, returned, prioritised, merged, released or left general as rowed), what is kept and what is withdrawn, interim"
                var display := "exception display rule stated exactly; a live exemption displayed over an expired rowed exception is refused, interim"
                var recording := "exception recording stated: grant, apply, expire and revoke recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "general":
                    subject = "subject stands under the general rule before any grant; general is distinct from excepted, conditional and no-exception, interim"
                elif variant == "excepted":
                    source = "case excepted only from the rowed exception source under the rowed condition and precedence, never by display accident; excepted distinct from exempt, interim"
                elif variant == "exempt":
                    kind = "case exempt only where an exempting kind is rowed and its condition holds; exempt distinct from conditional and expired, interim"
                elif variant == "conditional":
                    condition = "case conditional only where rowed, condition failure stated with conflict handling and what is kept or withdrawn; conditional distinct from general and overridden, interim"
                elif variant == "overridden":
                    precedence = "general rule overridden only by the rowed precedence and rowed trigger, conflict held, returned, prioritised, merged, released or left general as rowed; overridden apart from conditional, interim"
                elif variant == "suspended":
                    expiry = "exception suspended only where suspension is rowed, conflict held, returned, prioritised, merged, released or left general as rowed; suspended apart from revoked, interim"
                elif variant == "expired":
                    expiry = "exception expired only by the rowed expiry trigger, replacing conditional where rowed, conflict held, returned, prioritised, merged, released or left general as rowed; expired never presented live, interim"
                elif variant == "revoked":
                    expiry = "exception revoked only by the rowed revocation trigger, conflict held, returned, prioritised, merged, released or left general as rowed; revoked never presented suspended, interim"
                elif variant == "no_exception":
                    subject = "no excepted subject at all, stated in words; the surface prints its no-exception row explicitly"
                    source = "no exception source, stated in words"
                    kind = "no exception kind, stated in words"
                    condition = "no applicability condition, stated in words"
                    precedence = "no precedence over the general rule, stated in words"
                    expiry = "no expiry or revocation trigger, stated in words"
                    conflict = "no conflict-handling rule, stated in words"
                    display = "no exception display rule, stated in words"
                    recording = "no exception record: only the no-exception row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "excepted_subject": subject,
                    "exception_source": source,
                    "exception_kind": kind,
                    "applicability_condition": condition,
                    "precedence_over_general_rule": precedence,
                    "expiry_or_revocation_trigger": expiry,
                    "conflict_handling": conflict,
                    "exception_display_rule": display,
                    "exception_recording": recording,
                    "presentation": "general, excepted, exempt, conditional, overridden, suspended, expired, revoked and no-exception distinguishable where rowed, with exception source, kind, applicability condition, precedence and expiry or revocation trigger shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, source, kind, condition, precedence, expiry or revocation trigger, conflict handling, display rule and recording verbatim or print the recomputation point; expired never becomes live and revoked never becomes suspended across a crossing, interim",
                    "distinction": "general/excepted, excepted/exempt, exempt/conditional, conditional/overridden, overridden/suspended, suspended/expired, expired/revoked, revoked/no-exception and conditional/general distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none"


static func _basis_ok(text: String) -> bool:
    return _named(text) and not text.strip_edges() \
        .to_lower().contains("invented")


func create_record(rid: String, surface: String,
        subject: String, subject_kind: String,
        source: String, kind: String,
        condition: String, precedence: String,
        expiry_trigger: String,
        revocation_trigger: String,
        conflict_handling: String,
        display_rule: String, recording: String,
        suspension_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not SOURCES.has(source):
        return {"ok": false, "reason": "unrowed exception source"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed exception kind"}
    if not CONFLICT_HANDLINGS.has(conflict_handling):
        return {"ok": false,
            "reason": "unrowed conflict handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_exception := subject_kind == "none"
    if no_exception:
        if _named(subject) or source != "none" \
                or kind != "none" \
                or conflict_handling != "none" \
                or suspension_rowed \
                or not entries.is_empty() \
                or _named(condition) \
                or _named(precedence) \
                or _named(expiry_trigger) \
                or _named(revocation_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-exception row carrying subject, source, kind, suspension, entries or rules refused: absence stated, never blank, never collapsed into general"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "excepted subject required"}
        if source == "none":
            return {"ok": false,
                "reason": "exception source required"}
        if kind == "none":
            return {"ok": false,
                "reason": "exception kind required"}
        if not _basis_ok(condition):
            return {"ok": false,
                "reason": "applicability condition with basis in words required"}
        if not _basis_ok(precedence):
            return {"ok": false,
                "reason": "precedence over the general rule with basis in words required: precedence invented contrary to rows refused"}
        if not _basis_ok(expiry_trigger):
            return {"ok": false,
                "reason": "expiry trigger with basis in words required"}
        if surface in ["embark_world_records",
                "calendar_season_displays"] \
                and _named(revocation_trigger):
            return {"ok": false,
                "reason": "revoked embark/world or calendar/season exception refused interim: no revocation trigger rowed there"}
        if surface not in ["embark_world_records",
                "calendar_season_displays"] \
                and not _basis_ok(revocation_trigger):
            return {"ok": false,
                "reason": "revocation trigger with basis in words required"}
        if conflict_handling == "none":
            return {"ok": false,
                "reason": "conflict handling required"}
        if not _basis_ok(display_rule):
            return {"ok": false,
                "reason": "exception display rule with basis in words required"}
        if kind == "suspending" and not suspension_rowed:
            return {"ok": false,
                "reason": "suspending kind without rowed suspension refused: revoked returning as suspended where no suspension was rowed is the named hazard"}
    var seen_exception := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var eexception := String(e.get("exception_id", ""))
        var estate := String(e.get("exception_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(eexception) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, exception, exception state, display state and case required"}
        if edisplay in ["excepted", "exempt",
                "conditional", "overridden"] \
                and estate not in ["excepted", "exempt",
                    "conditional", "overridden"]:
            return {"ok": false,
                "reason": "live exemption displayed for a case whose rowed exception was expired, revoked, suspended, general or otherwise not live refused: expired never presented live"}
        if edisplay == "suspended" \
                and not suspension_rowed:
            return {"ok": false,
                "reason": "suspended display where no suspension was rowed refused"}
        if seen_exception.has(eexception) \
                and String(seen_exception[eexception]) != ecase \
                and conflict_handling != "merged":
            return {"ok": false,
                "reason": "exception silently shared by a second differing case refused: row merged conflict handling or resolve explicitly"}
        seen_exception[eexception] = ecase
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "source": source,
        "kind": kind, "condition": condition,
        "precedence": precedence,
        "expiry_trigger": expiry_trigger,
        "revocation_trigger": revocation_trigger,
        "conflict_handling": conflict_handling,
        "display_rule": display_rule,
        "recording": recording,
        "suspension_rowed": suspension_rowed,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "granted": false, "applied": false,
        "conditional": false, "overridden": false,
        "suspended": false, "expired": false,
        "revoked": false,
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return "no_exception"
    if bool(r["revoked"]):
        return "revoked"
    if bool(r["expired"]):
        return "expired"
    if bool(r["suspended"]):
        return "suspended"
    if bool(r["overridden"]):
        return "overridden"
    if bool(r["conditional"]):
        return "conditional"
    if bool(r["applied"]) \
            and String(r["kind"]) == "exempting":
        return "exempt"
    if bool(r["granted"]):
        return "excepted"
    return "general"


func is_excepted(rid: String) -> bool:
    if not _records.has(rid):
        return false
    return bool(_records[rid]["granted"]) \
        and not bool(_records[rid]["expired"]) \
        and not bool(_records[rid]["revoked"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"source": String(r["source"]),
        "kind": String(r["kind"]),
        "variant": present(rid)}


func grant(rid: String, source: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-exception row cannot grant"}
    if source != String(r["source"]):
        return {"ok": false,
            "reason": "case excepted from an unrowed source refused"}
    if bool(r["granted"]) or bool(r["expired"]) \
            or bool(r["revoked"]):
        return {"ok": false,
            "reason": "exception already granted, expired or revoked refused"}
    r["granted"] = true
    r["events"].append("grant:" + source)
    return {"ok": true, "variant": present(rid)}


func apply_exception(rid: String, trigger: String,
        precedence: String,
        condition_met: bool) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if trigger != String(r["condition"]):
        return {"ok": false,
            "reason": "case overridden by an unrowed trigger refused: applicability condition is the rowed trigger"}
    if precedence != String(r["precedence"]):
        return {"ok": false,
            "reason": "precedence invented contrary to rows refused"}
    if not bool(r["granted"]) or bool(r["expired"]) \
            or bool(r["revoked"]):
        return {"ok": false,
            "reason": "general, expired or revoked case cannot apply an exception: expired never presented live"}
    if not condition_met:
        r["conditional"] = true
        r["applied"] = false
        r["overridden"] = false
        r["suspended"] = false
        r["events"].append("condition-failed:"
            + String(r["conflict_handling"]))
        return {"ok": true, "variant": present(rid),
            "outcome": String(r["conflict_handling"])}
    r["conditional"] = String(r["kind"]) == "conditional"
    r["overridden"] = String(r["kind"]) == "overriding"
    r["suspended"] = String(r["kind"]) == "suspending"
    if r["suspended"] and not bool(r["suspension_rowed"]):
        return {"ok": false,
            "reason": "suspended presentation where no suspension was rowed refused"}
    r["applied"] = true
    r["events"].append("apply")
    return {"ok": true, "variant": present(rid)}


func suspend(rid: String, trigger: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if not bool(r["suspension_rowed"]):
        return {"ok": false,
            "reason": "suspension where no suspension was rowed refused: revoked never returns as suspended"}
    if trigger != String(r["condition"]):
        return {"ok": false,
            "reason": "case suspended by an unrowed trigger refused"}
    if not bool(r["granted"]) or bool(r["expired"]) \
            or bool(r["revoked"]) or bool(r["suspended"]):
        return {"ok": false,
            "reason": "general, expired, revoked or already suspended case cannot suspend: suspended apart from revoked"}
    r["suspended"] = true
    r["events"].append("suspend:"
        + String(r["conflict_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["conflict_handling"])}


func expire(rid: String, trigger: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if trigger != String(r["expiry_trigger"]):
        return {"ok": false,
            "reason": "exception expired by an unrowed trigger refused"}
    if not bool(r["granted"]) or bool(r["expired"]) \
            or bool(r["revoked"]):
        return {"ok": false,
            "reason": "general, already expired or revoked case cannot expire: expired apart from revoked"}
    r["expired"] = true
    r["conditional"] = false
    r["overridden"] = false
    r["suspended"] = false
    r["applied"] = false
    r["events"].append("expire:"
        + String(r["conflict_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["conflict_handling"])}


func revoke(rid: String, trigger: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) in ["embark_world_records",
            "calendar_season_displays"]:
        return {"ok": false,
            "reason": "revoked embark/world or calendar/season exception refused interim: no revocation trigger rowed there"}
    if trigger != String(r["revocation_trigger"]):
        return {"ok": false,
            "reason": "exception revoked by an unrowed trigger refused"}
    if not bool(r["granted"]) or bool(r["expired"]) \
            or bool(r["revoked"]):
        return {"ok": false,
            "reason": "general, expired or already revoked case cannot revoke: revoked apart from expired and suspended"}
    r["revoked"] = true
    r["conditional"] = false
    r["overridden"] = false
    r["suspended"] = false
    r["applied"] = false
    r["events"].append("revoke:"
        + String(r["conflict_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["conflict_handling"])}


func save_records() -> Dictionary:
    var out := {}
    for rid in _records:
        var r: Dictionary = _records[rid].duplicate(true)
        r["variant"] = present(String(rid))
        out[rid] = r
    return out


func load_records(data: Dictionary) -> Dictionary:
    var loaded := {}
    for rid in data:
        var r: Dictionary = data[rid]
        var subject_kind := String(r.get("subject_kind", ""))
        var source := String(r.get("source", ""))
        var kind := String(r.get("kind", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not SOURCES.has(source) \
                or not KINDS.has(kind):
            return {"ok": false,
                "reason": "forged unrowed subject kind, source or kind refused"}
        if subject_kind == "none":
            if bool(r.get("granted", false)) \
                    or String(r.get("variant", "")) \
                        == "general":
                return {"ok": false,
                    "reason": "forged no-exception carrying a grant or presented general refused"}
        else:
            if bool(r.get("suspended", false)) \
                    and not bool(r.get("suspension_rowed", false)):
                return {"ok": false,
                    "reason": "forged revoked exception returning as suspended after save/load where no suspension was rowed refused"}
            if String(r.get("variant", "")) == "suspended" \
                    and not bool(r.get("suspension_rowed", false)):
                return {"ok": false,
                    "reason": "forged suspended presentation without rowed suspension refused"}
            if bool(r.get("revoked", false)) \
                    and (bool(r.get("suspended", false)) \
                        or String(r.get("variant", "")) \
                            == "suspended"):
                return {"ok": false,
                    "reason": "forged revoked presented suspended refused"}
            if bool(r.get("expired", false)) \
                    and String(r.get("variant", "")) \
                        in ["excepted", "exempt",
                            "conditional", "overridden"]:
                return {"ok": false,
                    "reason": "forged expired presented live refused: live exemption over an expired exception hazard"}
            if String(r.get("surface", "")) in [
                    "embark_world_records",
                    "calendar_season_displays"] \
                    and bool(r.get("revoked", false)):
                return {"ok": false,
                    "reason": "forged revoked embark/world or calendar/season exception refused: no revocation trigger rowed there"}
            if not _basis_ok(String(r.get("precedence", ""))):
                return {"ok": false,
                    "reason": "forged precedence invented contrary to rows refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var eexception := String(e.get("exception_id", ""))
                var estate := String(e.get("exception_state", ""))
                var edisplay := String(e.get("display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay in ["excepted", "exempt",
                        "conditional", "overridden"] \
                        and estate not in ["excepted",
                            "exempt", "conditional",
                            "overridden"]:
                    return {"ok": false,
                        "reason": "forged live exemption displayed over an expired rowed exception refused"}
                if edisplay == "suspended" \
                        and not bool(r.get("suspension_rowed", false)):
                    return {"ok": false,
                        "reason": "forged suspended display where no suspension was rowed refused"}
                if seen.has(eexception) \
                        and String(seen[eexception]) != ecase \
                        and String(r.get("conflict_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared exception hazard refused"}
                seen[eexception] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
