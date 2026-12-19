extends RefCounted

## Prompt 1.63 sole owner: core registration
## and enrolment forms. Host Prompt 1.62
## cited, restated none. Template Prompt
## 70.94 cited, never redefined; not landed,
## so rows are interim and report PARTIAL
## naming 70.94 and
## VERIFY-99-01-F15-1-63-registration.
## Registers 140.79/444.76 cited by label
## only. Attestation 98, custody 97, waiver 96,
## ratification
## 95, delegation 94, guarantee 93,
## commitment 92, consent 91, reciprocity
## 90, reward 89, sanction 88, exemption 87,
## appeal 86, authority 52, obligation 53,
## identity 58, failure 47, absence 43,
## signalling 77, cited by label, never
## restated.
## Genuine 0.47.05 init/interface text
## checked 2026-12-19 names no registration,
## enrolment, deregistration or identifier
## token at all, and no registered subject,
## registrar, beneficiary, trigger, scope,
## identifier, duration, deregistration
## rule, display
## rule or recording rule for core surfaces
## in announcements, d_init, init, interface
## or world_gen text, so no classic
## registration rule is claimed. No invented
## classic registration behaviour and no
## v50/Steam behaviour claimed. Every ruling
## below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a
## core list displaying active registration
## for a case whose rowed registration was
## void while a second case silently shares
## that registration is refused (offered,
## registered, conditional or active display
## over a void or otherwise non-matching
## rowed registration, and one registration
## silently shared across differing cases
## unless merged handling is rowed); an
## expired core registration returning as
## merely unregistered after save/load where
## none was rowed is refused at definition,
## display and forged reload, and expired is
## never presented no-registration or
## unregistered whether or not such a state
## was rowed. A case registered by an unrowed
## registrar, registered for an unrowed
## beneficiary, registered beyond unrowed
## scope or duration, or given an
## registration outcome invented contrary to
## rows is refused. Unregistered, offered,
## registered, conditional, active, refused,
## expired, deregistered, void and no-registration
## never collapse; void is never merely
## conditional, deregistered is never
## never-registered, expired is never deregistered
## or void, and expired is never
## no-registration.

const VERIFY_ROW := "VERIFY-99-01-F15-1-63-registration"
const TEMPLATE_OWNER := "70.94"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_entries",
    "world_selection_lists", "embark_entries",
    "save_lists", "core_mode_states"]
const TRANSITIONS := ["unattested",
    "attested", "refused"]
const VARIANTS := ["unregistered", "offered",
    "registered", "conditional", "active",
    "refused", "expired", "deregistered", "void",
    "no_registration"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["registered", "re_examined",
    "prioritised", "divided", "merged",
    "deregistered", "left_unregistered", "none"]
const IMPOSSIBLE := {
    "title_main_menu_entries/refused":
        "no refused-transition registration interim: title and main-menu entries stand unregistered, offered, registered or no-registration and no refused transition is rowed there",
    "core_mode_states/attested":
        "no attested-transition registration interim: core mode states stand unregistered or no-registration and no attested transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "registered subject stated (individual core entry, mode state, embark or caravan figure, announcement entry or standing core list as rowed); absence stated in words, interim"
                var registrar := "registrar stated (core menu, mode state or announcement surface as rowed), exactly as rowed and never assumed; a case registered by an unrowed registrar is refused; absence stated in words, interim"
                var beneficiary := "registration beneficiary stated (original core entry, mode state or surface category as rowed), exactly as rowed and never assumed; a case registered for an unrowed beneficiary is refused; absence stated in words, interim"
                var trigger := "registration trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "registration scope stated exactly as rowed; a case registered beyond unrowed scope is refused; absence stated in words, interim"
                var identifier := "registration identifier stated exactly as rowed; a case registered beyond unrowed identifier is refused; absence stated in words, interim"
                var duration := "registration duration named in words, never blended or unnamed; a case registered beyond unrowed duration is refused and registration binds only within its rowed duration, interim"
                var deregistration := "deregistration rule named in words, whether an registered, conditional or active case is expired, deregistered, registered, re-examined, prioritised, divided, merged or left unregistered; absence stated in words, interim"
                var display := "registration display rule stated exactly; active registration displayed for a case whose rowed registration was void is refused, interim"
                var recording := "registration recording stated: offer, registration, condition, activation, refusal, expiry, deregistration and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unregistered":
                    subject = "subject unregistered before any rowed offer, no registration standing and what proceeds without any enrolment stated; unregistered distinct from offered, registered and no-registration, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed registration trigger by the rowed registrar for the rowed beneficiary, registration not yet made; offered distinct from unregistered and registered, interim"
                elif variant == "registered":
                    scope = "case registered only where the rowed registrar registers for the rowed beneficiary within the rowed scope on an offered case at the rowed start; registered strictly apart from merely offered, conditional and active, interim"
                elif variant == "conditional":
                    scope = "case conditional only where registration is rowed conditional within scope, condition stated; conditional strictly apart from registered and void, interim"
                elif variant == "active":
                    duration = "case active only where an registered case is activated within its rowed duration; active strictly apart from registered and refused, interim"
                elif variant == "refused":
                    deregistration = "case refused only where an offered, conditional or registered case is refused by the rowed registrar under the rowed handling; refused strictly apart from active, expired and void, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration elapses on an registered, conditional or active case; expired strictly apart from deregistered, void and no-registration, never presented merely unregistered, interim"
                elif variant == "deregistered":
                    deregistration = "case deregistered only where an registered, conditional or active case is deregistered by the rowed registrar under the rowed deregistration rule; deregistered strictly apart from expired, void, refused and unregistered, never presented never-registered, interim"
                elif variant == "void":
                    deregistration = "case void only where an registered, conditional or active case is voided under the rowed handling, registered, re-examined, prioritised, divided, merged, deregistered or left unregistered as rowed; void never presented merely conditional, refused, deregistered, no-registration or unregistered, whether or not such a state was rowed, interim"
                elif variant == "no_registration":
                    subject = "no registered subject at all, stated in words; the surface prints its no-registration row explicitly and what proceeds without any enrolment is stated"
                    registrar = "no registrar, stated in words"
                    beneficiary = "no registration beneficiary, stated in words"
                    trigger = "no registration trigger, stated in words"
                    scope = "no registration scope, stated in words"
                    identifier = "no registration identifier, stated in words"
                    duration = "no registration duration, stated in words"
                    deregistration = "no deregistration rule, stated in words"
                    display = "no-registration displayed explicitly, never folded into unregistered, interim"
                    recording = "no-registration recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "registered_subject": subject,
                    "registrar": registrar,
                    "registration_beneficiary": beneficiary,
                    "registration_trigger": trigger,
                    "registration_scope": scope,
                    "registration_identifier": identifier,
                    "registration_duration": duration,
                    "deregistration_rule": deregistration,
                    "registration_display_rule": display,
                    "registration_recording": recording,
                    "label": LABEL,
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                })
    return rows


func _err(msg: String) -> Dictionary:
    return {"ok": false, "error": msg}


func _ok(state: String) -> Dictionary:
    return {"ok": true, "state": state}


func define_record(id: String, surface: String,
        subject: String, registrar: String,
        beneficiary: String, trigger: String,
        kind: String, scope: int,
        identifier: String,
        start_date: int, duration: int,
        deregistration_rule: String,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed registration kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or start_date != 0 \
                or duration != 0:
            return _err("no-registration scope/date invented refused")
    else:
        if subject == "" or registrar == "" \
                or beneficiary == "" \
                or trigger == "" \
                or deregistration_rule == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full registration scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared registration scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary registration scope 1-100")
        if start_date < 1:
            return _err("start date must be rowed positive")
        if duration < 1:
            return _err("duration must be rowed positive")
    var state := "no_registration" if kind == "none" \
        else "unregistered"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "registrar": registrar,
        "beneficiary": beneficiary,
        "trigger": trigger,
        "kind": kind, "scope": scope,
        "identifier": identifier,
        "start_date": start_date,
        "duration": duration,
        "deregistration_rule": deregistration_rule,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "registered_scope": 0,
        "history": [state],
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func registered_scope_of(id: String) -> int:
    if not _records.has(id):
        return -1
    return int(_records[id]["registered_scope"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func offer(id: String, registrar: String,
        beneficiary: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unregistered" \
            and r["state"] != "void" \
            and r["state"] != "expired" \
            and r["state"] != "deregistered" \
            and r["state"] != "refused":
        return _err("offer only from unregistered or void/expired/deregistered/refused re-examination")
    if registrar != r["registrar"]:
        return _err("unrowed registrar refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["registered_scope"] = 0
    return _move(id, "offered")


func register(id: String, registrar: String,
        beneficiary: String, trigger: String,
        scope: int, identifier: String,
        start_date: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "core_mode_states":
        return _err("core-mode registration refused")
    if r["state"] != "offered":
        return _err("registration only from offered")
    if registrar != r["registrar"]:
        return _err("unrowed registrar refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("registered beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("registered beyond unrowed scope refused")
    if identifier != r["identifier"]:
        return _err("registered beyond unrowed identifier refused")
    if start_date != int(r["start_date"]):
        return _err("registered beyond unrowed duration refused")
    r["registered_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "registered")


func settle_condition(id: String,
        registrar: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if registrar != r["registrar"]:
        return _err("unrowed registrar refused")
    return _move(id, "registered")


func activate(id: String, registrar: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "title_main_menu_entries":
        return _err("title/main-menu activation refused")
    if r["state"] != "registered":
        return _err("activation only from registered, never merely offered")
    if registrar != r["registrar"]:
        return _err("unrowed registrar refused")
    if current_date < int(r["start_date"]):
        return _err("activation before start refused")
    if current_date >= int(r["start_date"]) \
            + int(r["duration"]):
        return _err("registered beyond unrowed duration refused")
    return _move(id, "active")


func refuse(id: String, registrar: String,
        deregistration_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["offered", "conditional",
            "registered"].has(r["state"]):
        return _err("refusal only from offered, conditional or registered")
    if registrar != r["registrar"]:
        return _err("unrowed registrar refused")
    if deregistration_rule != r["deregistration_rule"]:
        return _err("unrowed deregistration rule refused")
    if r["handling"] == "none":
        return _err("refused handling unrowed refused")
    r["registered_scope"] = 0
    return _move(id, "refused")


func expire(id: String, registrar: String,
        deregistration_rule: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["registered", "conditional",
            "active"].has(r["state"]):
        return _err("expiry only from registered, conditional or active")
    if registrar != r["registrar"]:
        return _err("unrowed registrar refused")
    if deregistration_rule != r["deregistration_rule"]:
        return _err("registration outcome invented contrary to rows refused: unrowed deregistration rule")
    if current_date < int(r["start_date"]) \
            + int(r["duration"]):
        return _err("registration outcome invented contrary to rows refused: duration not elapsed")
    return _move(id, "expired")


func deregister(id: String, registrar: String,
        deregistration_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["registered", "conditional",
            "active"].has(r["state"]):
        return _err("deregistration only from registered, conditional or active")
    if registrar != r["registrar"]:
        return _err("unrowed registrar refused")
    if deregistration_rule != r["deregistration_rule"]:
        return _err("unrowed deregistration rule refused")
    if r["handling"] == "none":
        return _err("deregister handling unrowed refused")
    r["registered_scope"] = 0
    return _move(id, "deregistered")


func void_case(id: String,
        registrar: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["registered", "conditional",
            "active"].has(r["state"]):
        return _err("voiding only from a live registration")
    if registrar != r["registrar"]:
        return _err("unrowed registrar refused")
    if r["handling"] == "none":
        return _err("void handling unrowed refused")
    r["registered_scope"] = 0
    return _move(id, "void")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed registration refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared registration case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["registered_scope"] \
                != r["registered_scope"]:
            if r["handling"] != "merged":
                return _err("registration silently shared across differing cases refused")
    return _ok(claimed)


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true),
        "verify_row": VERIFY_ROW,
        "template_owner": TEMPLATE_OWNER}


func deserialize(data: Dictionary) -> Dictionary:
    if not data.has("records"):
        return _err("forged save refused: no records")
    var incoming: Dictionary = data["records"]
    for id in incoming:
        var r: Dictionary = incoming[id]
        var state := String(r.get("state", ""))
        if not VARIANTS.has(state):
            return _err("forged save refused: variant")
        if not SURFACES.has(String(r.get("surface", ""))):
            return _err("forged save refused: surface")
        if not KINDS.has(String(r.get("kind", ""))):
            return _err("forged save refused: kind")
        var registered := int(r.get("registered_scope", -1))
        var scope := int(r.get("scope", -1))
        if registered < 0 or registered > scope:
            return _err("forged save refused: registration scope invented contrary to rows")
        if r["kind"] != "none" \
                and String(r.get("identifier", "")) == "":
            return _err("forged save refused: identifier invented contrary to rows")
        if state == "no_registration" \
                and r["kind"] != "none":
            return _err("forged save refused: expired/void-as-no-registration")
        if r["kind"] == "none" \
                and state != "no_registration":
            return _err("forged save refused: no-registration-as-live")
        if state in ["registered", "conditional",
                "active", "expired"] \
                and registered < 1:
            return _err("forged save refused: registration never made")
        if state in ["void", "deregistered",
                "refused"] and registered != 0:
            return _err("forged save refused: void/deregistered/refused-as-live")
        if state == "registered" \
                and r["surface"] \
                == "core_mode_states":
            return _err("forged save refused: core-mode registration")
        if state == "active" \
                and r["surface"] \
                == "title_main_menu_entries":
            return _err("forged save refused: title/main-menu activation")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["offered", "registered",
                "conditional", "active", "refused",
                "expired", "deregistered", "void"] \
                and not history.has("offered"):
            return _err("forged save refused: registration never offered")
        if state in ["active"] \
                and not history.has("registered"):
            return _err("forged save refused: active never registered")
        if state == "deregistered" \
                and not (history.has("registered") \
                or history.has("conditional") \
                or history.has("active")):
            return _err("forged save refused: deregistered never registered")
        if state in ["registered", "conditional",
                "active"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("offered"):
            return _err("forged save refused: void-as-active/live")
        if r["kind"] != "none" \
                and String(r.get("identifier", "")) == "":
            return _err("forged save refused: identifier invented contrary to rows")
        if state == "no_registration" \
                and (history.has("void") \
                or history.has("expired") \
                or history.has("deregistered") \
                or history.has("refused")):
            return _err("forged save refused: void/expired/deregistered/refused returning as no-registration")
        if state == "unregistered" \
                and (history.has("expired") \
                or history.has("void") \
                or history.has("deregistered") \
                or history.has("refused")):
            return _err("forged save refused: expired/void/deregistered/refused returning as merely unregistered")
    _records = incoming.duplicate(true)
    return _ok("loaded")
