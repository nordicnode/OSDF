extends RefCounted

## Prompt 1.60 sole owner: core waiver forms.
## Host Prompt 1.59 cited, restated none. Template
## Prompt 70.91 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.91 and VERIFY-96-01-F15-1-60-waiver.
## Registers 140.76/444.73 cited by label only.
## Ratification 95, delegation 94, guarantee 93,
## commitment 92, consent 91, reciprocity 90,
## reward 89, sanction 88, exemption 87,
## appeal 86, authority 52, obligation 53,
## identity 58, failure 47, absence 43,
## signalling 77, cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only A_YIELD,
## CIV_MISSION_DEMAND_SURRENDER and
## LOCATION_RETIRE binds and YOU_YIELDED,
## YOU_UNYIELDED, DEMAND_FORGOTTEN and
## AGREEMENT_ABANDONED announcement tokens, and
## no waived subject, waiving party, waiver
## trigger, scope, duration, reinstatement rule,
## consequence, display rule or recording rule
## for core surfaces in announcements, d_init,
## init, interface or world_gen text, so no
## classic waiver rule is claimed and those
## tokens are not generalised. No invented
## classic waiver behaviour and no v50/Steam
## behaviour claimed. Every ruling below is
## interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying active waiver for a case
## whose rowed waiver was void while a second
## case silently shares that waiver is refused
## (offered, waived, conditional or active
## display over a void or otherwise
## non-matching rowed waiver, and one waiver
## silently shared across differing cases
## unless merged handling is rowed); an expired
## core waiver returning as merely unwaived
## after save/load where none was rowed is
## refused at definition, display and forged
## reload, and expired is never presented
## no-waiver or unwaived whether or not such a
## state was rowed. A case waived by an
## unrowed waiving party, held waived beyond
## unrowed scope or duration, or given a
## waiver outcome invented contrary to rows is
## refused. Unwaived, offered, waived,
## conditional, active, refused, expired,
## reinstated, void and no-waiver never
## collapse; void is never merely conditional,
## refused is never void, reinstated is never
## expired or void, and expired is never
## no-waiver.

const VERIFY_ROW := "VERIFY-96-01-F15-1-60-waiver"
const TEMPLATE_OWNER := "70.91"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["main_menu_entries",
    "mode_selection_lists",
    "world_creation_entries",
    "start_playing_lists",
    "core_option_entries"]
const TRANSITIONS := ["unratified", "ratified",
    "refused"]
const VARIANTS := ["unwaived", "offered",
    "waived", "conditional", "active",
    "refused", "expired", "reinstated", "void",
    "no_waiver"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "reinstated", "left_unwaived", "none"]
const IMPOSSIBLE := {
    "main_menu_entries/refused":
        "no refused-transition waiver interim: main menu entries stand unwaived, offered, waived or no-waiver and no refused transition is rowed there",
    "core_option_entries/ratified":
        "no ratified-transition waiver interim: core option entries stand unwaived or no-waiver and no ratified transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "waived subject stated (menu entry, mode selection, world creation entry, start-list figure or standing option entry as rowed); absence stated in words, interim"
                var party := "waiving party stated (waiving core designation, mode or world state, menu category or option category as rowed), exactly as rowed and never assumed; a case waived by an unrowed waiving party is refused; absence stated in words, interim"
                var trigger := "waiver trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "waiver scope stated exactly as rowed; a case held waived beyond unrowed scope is refused; absence stated in words, interim"
                var duration := "waiver duration named in words, never blended or unnamed; a case held waived beyond unrowed duration is refused and waiver binds only within its rowed duration, interim"
                var reinstate := "reinstatement rule named in words, whether an expired, void or refused case is reinstated, held, re-examined, prioritised, divided, merged or left unwaived; absence stated in words, interim"
                var consequence := "waiver consequence named in words, what the waived subject relinquishes and whether an active waiver binds later cases or only the rowed case; absence stated in words, interim"
                var display := "waiver display rule stated exactly; active waiver displayed for a case whose rowed waiver was void is refused, interim"
                var recording := "waiver recording stated: offer, waiver, condition, activation, refusal, expiry, reinstatement and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unwaived":
                    subject = "subject unwaived before any rowed offer, no waiver standing and what proceeds without any relinquishment stated; unwaived distinct from offered, waived and no-waiver, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed waiver trigger by the rowed waiving party, waiver not yet given; offered distinct from unwaived and waived, interim"
                elif variant == "waived":
                    scope = "case waived only where the rowed waiving party waives within the rowed scope on an offered case at the rowed start; waived strictly apart from merely offered, conditional and active, interim"
                elif variant == "conditional":
                    scope = "case conditional only where waiver is rowed conditional within scope, condition stated; conditional strictly apart from waived and void, interim"
                elif variant == "active":
                    duration = "case active only where a waived case is activated within its rowed duration; active strictly apart from waived and refused, interim"
                elif variant == "refused":
                    reinstate = "case refused only where an offered, conditional or waived case is refused by the rowed waiving party under the rowed handling; refused strictly apart from active, expired and void, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration elapses on a waived, conditional or active case; expired strictly apart from reinstated, void and no-waiver, never presented merely unwaived, interim"
                elif variant == "reinstated":
                    reinstate = "case reinstated only where an expired, void or refused case is reinstated by the rowed waiving party under the rowed reinstatement rule; reinstated strictly apart from expired, void, refused and unwaived, interim"
                elif variant == "void":
                    reinstate = "case void only where a waived, conditional or active case is voided under the rowed handling, held, re-examined, prioritised, divided, merged, reinstated or left unwaived as rowed; void never presented merely conditional, refused, reinstated, no-waiver or unwaived, whether or not such a state was rowed, interim"
                elif variant == "no_waiver":
                    subject = "no waived subject at all, stated in words; the surface prints its no-waiver row explicitly and what proceeds without any relinquishment is stated"
                    party = "no waiving party, stated in words"
                    trigger = "no waiver trigger, stated in words"
                    scope = "no waiver scope, stated in words"
                    duration = "no waiver duration, stated in words"
                    reinstate = "no reinstatement rule, stated in words"
                    consequence = "no waiver consequence, stated in words"
                    display = "no-waiver displayed explicitly, never folded into unwaived, interim"
                    recording = "no-waiver recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "waived_subject": subject,
                    "waiving_party": party,
                    "waiver_trigger": trigger,
                    "waiver_scope": scope,
                    "waiver_duration": duration,
                    "reinstatement_rule": reinstate,
                    "waiver_consequence": consequence,
                    "waiver_display_rule": display,
                    "waiver_recording": recording,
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
        subject: String, party: String,
        trigger: String, kind: String,
        scope: int, start_date: int,
        duration: int, reinstatement_rule: String,
        consequence: String, display_rule: String,
        recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed waiver kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or start_date != 0 \
                or duration != 0:
            return _err("no-waiver scope/date invented refused")
    else:
        if subject == "" or party == "" \
                or trigger == "" \
                or reinstatement_rule == "" \
                or consequence == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full waiver scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared waiver scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary waiver scope 1-100")
        if start_date < 1:
            return _err("start date must be rowed positive")
        if duration < 1:
            return _err("waiver duration must be rowed positive")
    var state := "no_waiver" if kind == "none" \
        else "unwaived"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "party": party,
        "trigger": trigger, "kind": kind,
        "scope": scope, "start_date": start_date,
        "duration": duration,
        "reinstatement_rule": reinstatement_rule,
        "consequence": consequence,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "granted_scope": 0,
        "history": [state],
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func granted_scope_of(id: String) -> int:
    if not _records.has(id):
        return -1
    return int(_records[id]["granted_scope"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func offer(id: String, party: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unwaived" \
            and r["state"] != "void" \
            and r["state"] != "reinstated" \
            and r["state"] != "refused":
        return _err("offer only from unwaived or void/reinstated/refused re-examination")
    if party != r["party"]:
        return _err("unrowed waiving party refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["granted_scope"] = 0
    return _move(id, "offered")


func waive(id: String, party: String,
        trigger: String, scope: int,
        start_date: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "core_option_entries":
        return _err("core-option waiver refused")
    if r["state"] != "offered":
        return _err("waiver only from offered")
    if party != r["party"]:
        return _err("unrowed waiving party refused")
    if trigger != r["trigger"]:
        return _err("held waived beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("held waived beyond unrowed scope refused")
    if start_date != int(r["start_date"]):
        return _err("held waived beyond unrowed duration refused")
    r["granted_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "waived")


func settle_condition(id: String,
        party: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if party != r["party"]:
        return _err("unrowed waiving party refused")
    return _move(id, "waived")


func activate(id: String, party: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "main_menu_entries":
        return _err("main-menu activation refused")
    if r["state"] != "waived":
        return _err("activation only from waived, never merely offered")
    if party != r["party"]:
        return _err("unrowed waiving party refused")
    if current_date < int(r["start_date"]):
        return _err("activation before start refused")
    if current_date >= int(r["start_date"]) \
            + int(r["duration"]):
        return _err("held waived beyond unrowed duration refused")
    return _move(id, "active")


func refuse(id: String, party: String,
        reinstatement_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["offered", "conditional",
            "waived"].has(r["state"]):
        return _err("refusal only from offered, conditional or waived")
    if party != r["party"]:
        return _err("unrowed waiving party refused")
    if reinstatement_rule != r["reinstatement_rule"]:
        return _err("unrowed reinstatement rule refused")
    if r["handling"] == "none":
        return _err("refused handling unrowed refused")
    r["granted_scope"] = 0
    return _move(id, "refused")


func expire(id: String, current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["waived", "conditional",
            "active"].has(r["state"]):
        return _err("expiry only from waived, conditional or active")
    if current_date < int(r["start_date"]) \
            + int(r["duration"]):
        return _err("waiver outcome invented contrary to rows refused: duration not elapsed")
    return _move(id, "expired")


func reinstate(id: String, party: String,
        reinstatement_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["expired", "void",
            "refused"].has(r["state"]):
        return _err("reinstatement only from expired, void or refused")
    if party != r["party"]:
        return _err("unrowed waiving party refused")
    if reinstatement_rule != r["reinstatement_rule"]:
        return _err("unrowed reinstatement rule refused")
    if r["handling"] == "none":
        return _err("reinstatement handling unrowed refused")
    r["granted_scope"] = 0
    return _move(id, "reinstated")


func void_case(id: String,
        party: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["waived", "conditional",
            "active"].has(r["state"]):
        return _err("voiding only from a live waiver")
    if party != r["party"]:
        return _err("unrowed waiving party refused")
    if r["handling"] == "none":
        return _err("void handling unrowed refused")
    r["granted_scope"] = 0
    return _move(id, "void")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed waiver refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared waiver case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["granted_scope"] \
                != r["granted_scope"]:
            if r["handling"] != "merged":
                return _err("waiver silently shared across differing cases refused")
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
        var granted := int(r.get("granted_scope", -1))
        var scope := int(r.get("scope", -1))
        if granted < 0 or granted > scope:
            return _err("forged save refused: waiver scope invented contrary to rows")
        if state == "no_waiver" \
                and r["kind"] != "none":
            return _err("forged save refused: expired/void-as-no-waiver")
        if r["kind"] == "none" \
                and state != "no_waiver":
            return _err("forged save refused: no-waiver-as-live")
        if state in ["waived", "conditional",
                "active", "expired"] \
                and granted < 1:
            return _err("forged save refused: waiver never given")
        if state in ["void", "reinstated",
                "refused"] and granted != 0:
            return _err("forged save refused: void/reinstated/refused-as-live")
        if state == "waived" \
                and r["surface"] \
                == "core_option_entries":
            return _err("forged save refused: core-option waiver")
        if state == "active" \
                and r["surface"] \
                == "main_menu_entries":
            return _err("forged save refused: main-menu activation")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["offered", "waived",
                "conditional", "active", "refused",
                "expired", "reinstated", "void"] \
                and not history.has("offered"):
            return _err("forged save refused: waiver never offered")
        if state in ["active"] \
                and not history.has("waived"):
            return _err("forged save refused: active never waived")
        if state == "reinstated" \
                and not (history.has("expired") \
                or history.has("void") \
                or history.has("refused")):
            return _err("forged save refused: reinstated never expired/void/refused")
        if state in ["waived", "conditional",
                "active"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("offered"):
            return _err("forged save refused: void-as-active/live")
        if state == "no_waiver" \
                and (history.has("void") \
                or history.has("expired") \
                or history.has("reinstated") \
                or history.has("refused")):
            return _err("forged save refused: void/expired/reinstated/refused returning as no-waiver")
        if state == "unwaived" \
                and (history.has("expired") \
                or history.has("void") \
                or history.has("reinstated") \
                or history.has("refused")):
            return _err("forged save refused: expired/void/reinstated/refused returning as merely unwaived")
    _records = incoming.duplicate(true)
    return _ok("loaded")
