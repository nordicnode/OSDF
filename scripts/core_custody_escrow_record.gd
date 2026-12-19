extends RefCounted

## Prompt 1.61 sole owner: core custody and
## escrow forms. Host Prompt 1.60 cited,
## restated none. Template Prompt 70.92 cited,
## never redefined; not landed, so rows are
## interim and report PARTIAL naming 70.92 and
## VERIFY-97-02-F15-1-61-custody. Registers
## 140.77/444.74 cited by label only. Waiver
## 96, ratification 95, delegation 94,
## guarantee 93, commitment 92, consent 91,
## reciprocity 90, reward 89, sanction 88,
## exemption 87, appeal 86, authority 52,
## obligation 53, identity 58, failure 47,
## absence 43, signalling 77, cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only SETUP_RECLAIM and
## CIV_MISSION_RELEASE_OTHERS binds and
## COMBAT_WRESTLE_RELEASE_LOCK,
## COMBAT_WRESTLE_RELEASE_CHOKE,
## COMBAT_WRESTLE_RELEASE_GRIP and
## COMBAT_WRESTLE_RELEASE_LATCH announcement
## tokens, and no held subject, custodian,
## depositor, custody trigger, scope, release
## condition, duration, display rule or
## recording rule for core surfaces in
## announcements, d_init, init, interface or
## world_gen text, so no classic custody or
## escrow rule is claimed and those tokens are
## not generalised. No invented classic
## custody behaviour and no v50/Steam
## behaviour claimed. Every ruling below is
## interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying active custody for a case
## whose rowed custody was void while a second
## case silently shares that custody is refused
## (offered, held, conditional or active display
## over a void or otherwise non-matching rowed
## custody, and one custody silently shared
## across differing cases unless merged
## handling is rowed); a released core custody
## returning as merely unheld after save/load
## where none was rowed is refused at
## definition, display and forged reload, and
## released is never presented no-custody or
## unheld whether or not such a state was
## rowed. A case held by an unrowed custodian,
## held for an unrowed depositor, held beyond
## unrowed scope or duration, or given a
## custody outcome invented contrary to rows is
## refused. Unheld, offered, held, conditional,
## active, refused, released, reclaimed, void
## and no-custody never collapse; void is
## never merely conditional, refused is never
## void, reclaimed is never released or void,
## and released is never no-custody.

const VERIFY_ROW := "VERIFY-97-02-F15-1-61-custody"
const TEMPLATE_OWNER := "70.92"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_entries",
    "world_generation_embark_screens",
    "fortress_adventure_entry_points",
    "options_init_settings",
    "core_status_version_displays"]
const TRANSITIONS := ["unwaived", "waived",
    "refused"]
const VARIANTS := ["unheld", "offered",
    "held", "conditional", "active",
    "refused", "released", "reclaimed", "void",
    "no_custody"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "reclaimed", "left_unheld", "none"]
const IMPOSSIBLE := {
    "title_main_menu_entries/refused":
        "no refused-transition custody interim: title and main-menu entries stand unheld, offered, held or no-custody and no refused transition is rowed there",
    "options_init_settings/waived":
        "no waived-transition custody interim: options and init settings stand unheld or no-custody and no waived transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "held subject stated (menu entry, world or embark entry, mode entry point, options figure or standing core list as rowed); absence stated in words, interim"
                var custodian := "custodian stated (core designation, mode state, world-generation category or options category as rowed), exactly as rowed and never assumed; a case held by an unrowed custodian is refused; absence stated in words, interim"
                var depositor := "depositor stated (original core owner, mode designation, embark state or settings category as rowed), exactly as rowed and never assumed; a case held for an unrowed depositor is refused; absence stated in words, interim"
                var trigger := "custody trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "custody scope stated exactly as rowed; a case held beyond unrowed scope is refused; absence stated in words, interim"
                var release := "release condition named in words, whether a held, conditional or active case is released, reclaimed, held, re-examined, prioritised, divided, merged or left unheld; absence stated in words, interim"
                var duration := "custody duration named in words, never blended or unnamed; a case held beyond unrowed duration is refused and custody binds only within its rowed duration, interim"
                var display := "custody display rule stated exactly; active custody displayed for a case whose rowed custody was void is refused, interim"
                var recording := "custody recording stated: offer, deposit, condition, activation, refusal, release, reclaim and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unheld":
                    subject = "subject unheld before any rowed offer, no custody standing and what proceeds without any escrow stated; unheld distinct from offered, held and no-custody, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed custody trigger by the rowed custodian for the rowed depositor, deposit not yet made; offered distinct from unheld and held, interim"
                elif variant == "held":
                    scope = "case held only where the rowed custodian holds for the rowed depositor within the rowed scope on an offered case at the rowed start; held strictly apart from merely offered, conditional and active, interim"
                elif variant == "conditional":
                    scope = "case conditional only where custody is rowed conditional within scope, condition stated; conditional strictly apart from held and void, interim"
                elif variant == "active":
                    duration = "case active only where a held case is activated within its rowed duration; active strictly apart from held and refused, interim"
                elif variant == "refused":
                    release = "case refused only where an offered, conditional or held case is refused by the rowed custodian under the rowed handling; refused strictly apart from active, released and void, interim"
                elif variant == "released":
                    release = "case released only where the rowed release condition is met and the rowed duration elapses on a held, conditional or active case; released strictly apart from reclaimed, void and no-custody, never presented merely unheld, interim"
                elif variant == "reclaimed":
                    release = "case reclaimed only where a released, void or refused case is reclaimed by the rowed depositor under the rowed release condition; reclaimed strictly apart from released, void, refused and unheld, interim"
                elif variant == "void":
                    release = "case void only where a held, conditional or active case is voided under the rowed handling, held, re-examined, prioritised, divided, merged, reclaimed or left unheld as rowed; void never presented merely conditional, refused, reclaimed, no-custody or unheld, whether or not such a state was rowed, interim"
                elif variant == "no_custody":
                    subject = "no held subject at all, stated in words; the surface prints its no-custody row explicitly and what proceeds without any escrow is stated"
                    custodian = "no custodian, stated in words"
                    depositor = "no depositor, stated in words"
                    trigger = "no custody trigger, stated in words"
                    scope = "no custody scope, stated in words"
                    release = "no release condition, stated in words"
                    duration = "no custody duration, stated in words"
                    display = "no-custody displayed explicitly, never folded into unheld, interim"
                    recording = "no-custody recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "held_subject": subject,
                    "custodian": custodian,
                    "depositor": depositor,
                    "custody_trigger": trigger,
                    "custody_scope": scope,
                    "release_condition": release,
                    "custody_duration": duration,
                    "custody_display_rule": display,
                    "custody_recording": recording,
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
        subject: String, custodian: String,
        depositor: String, trigger: String,
        kind: String, scope: int,
        start_date: int, duration: int,
        release_condition: String,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed custody kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or start_date != 0 \
                or duration != 0:
            return _err("no-custody scope/date invented refused")
    else:
        if subject == "" or custodian == "" \
                or depositor == "" \
                or trigger == "" \
                or release_condition == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full custody scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared custody scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary custody scope 1-100")
        if start_date < 1:
            return _err("start date must be rowed positive")
        if duration < 1:
            return _err("custody duration must be rowed positive")
    var state := "no_custody" if kind == "none" \
        else "unheld"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "custodian": custodian,
        "depositor": depositor, "trigger": trigger,
        "kind": kind, "scope": scope,
        "start_date": start_date,
        "duration": duration,
        "release_condition": release_condition,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "held_scope": 0,
        "history": [state],
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func held_scope_of(id: String) -> int:
    if not _records.has(id):
        return -1
    return int(_records[id]["held_scope"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func offer(id: String, custodian: String,
        depositor: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unheld" \
            and r["state"] != "void" \
            and r["state"] != "released" \
            and r["state"] != "reclaimed" \
            and r["state"] != "refused":
        return _err("offer only from unheld or void/released/reclaimed/refused re-examination")
    if custodian != r["custodian"]:
        return _err("unrowed custodian refused")
    if depositor != r["depositor"]:
        return _err("unrowed depositor refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["held_scope"] = 0
    return _move(id, "offered")


func deposit(id: String, custodian: String,
        depositor: String, trigger: String,
        scope: int, start_date: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "options_init_settings":
        return _err("options custody deposit refused")
    if r["state"] != "offered":
        return _err("deposit only from offered")
    if custodian != r["custodian"]:
        return _err("unrowed custodian refused")
    if depositor != r["depositor"]:
        return _err("unrowed depositor refused")
    if trigger != r["trigger"]:
        return _err("held beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("held beyond unrowed scope refused")
    if start_date != int(r["start_date"]):
        return _err("held beyond unrowed duration refused")
    r["held_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "held")


func settle_condition(id: String,
        custodian: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if custodian != r["custodian"]:
        return _err("unrowed custodian refused")
    return _move(id, "held")


func activate(id: String, custodian: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "title_main_menu_entries":
        return _err("title activation refused")
    if r["state"] != "held":
        return _err("activation only from held, never merely offered")
    if custodian != r["custodian"]:
        return _err("unrowed custodian refused")
    if current_date < int(r["start_date"]):
        return _err("activation before start refused")
    if current_date >= int(r["start_date"]) \
            + int(r["duration"]):
        return _err("held beyond unrowed duration refused")
    return _move(id, "active")


func refuse(id: String, custodian: String,
        release_condition: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["offered", "conditional",
            "held"].has(r["state"]):
        return _err("refusal only from offered, conditional or held")
    if custodian != r["custodian"]:
        return _err("unrowed custodian refused")
    if release_condition != r["release_condition"]:
        return _err("unrowed release condition refused")
    if r["handling"] == "none":
        return _err("refused handling unrowed refused")
    r["held_scope"] = 0
    return _move(id, "refused")


func release(id: String, custodian: String,
        release_condition: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["held", "conditional",
            "active"].has(r["state"]):
        return _err("release only from held, conditional or active")
    if custodian != r["custodian"]:
        return _err("unrowed custodian refused")
    if release_condition != r["release_condition"]:
        return _err("custody outcome invented contrary to rows refused: unrowed release condition")
    if current_date < int(r["start_date"]) \
            + int(r["duration"]):
        return _err("custody outcome invented contrary to rows refused: duration not elapsed")
    return _move(id, "released")


func reclaim(id: String, depositor: String,
        release_condition: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["released", "void",
            "refused"].has(r["state"]):
        return _err("reclaim only from released, void or refused")
    if depositor != r["depositor"]:
        return _err("unrowed depositor refused")
    if release_condition != r["release_condition"]:
        return _err("unrowed release condition refused")
    if r["handling"] == "none":
        return _err("reclaim handling unrowed refused")
    r["held_scope"] = 0
    return _move(id, "reclaimed")


func void_case(id: String,
        custodian: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["held", "conditional",
            "active"].has(r["state"]):
        return _err("voiding only from a live custody")
    if custodian != r["custodian"]:
        return _err("unrowed custodian refused")
    if r["handling"] == "none":
        return _err("void handling unrowed refused")
    r["held_scope"] = 0
    return _move(id, "void")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed custody refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared custody case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["held_scope"] \
                != r["held_scope"]:
            if r["handling"] != "merged":
                return _err("custody silently shared across differing cases refused")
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
        var held := int(r.get("held_scope", -1))
        var scope := int(r.get("scope", -1))
        if held < 0 or held > scope:
            return _err("forged save refused: custody scope invented contrary to rows")
        if state == "no_custody" \
                and r["kind"] != "none":
            return _err("forged save refused: released/void-as-no-custody")
        if r["kind"] == "none" \
                and state != "no_custody":
            return _err("forged save refused: no-custody-as-live")
        if state in ["held", "conditional",
                "active", "released"] \
                and held < 1:
            return _err("forged save refused: custody never deposited")
        if state in ["void", "reclaimed",
                "refused"] and held != 0:
            return _err("forged save refused: void/reclaimed/refused-as-live")
        if state == "held" \
                and r["surface"] \
                == "options_init_settings":
            return _err("forged save refused: options custody deposit")
        if state == "active" \
                and r["surface"] \
                == "title_main_menu_entries":
            return _err("forged save refused: title activation")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["offered", "held",
                "conditional", "active", "refused",
                "released", "reclaimed", "void"] \
                and not history.has("offered"):
            return _err("forged save refused: custody never offered")
        if state in ["active"] \
                and not history.has("held"):
            return _err("forged save refused: active never held")
        if state == "reclaimed" \
                and not (history.has("released") \
                or history.has("void") \
                or history.has("refused")):
            return _err("forged save refused: reclaimed never released/void/refused")
        if state in ["held", "conditional",
                "active"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("offered"):
            return _err("forged save refused: void-as-active/live")
        if state == "no_custody" \
                and (history.has("void") \
                or history.has("released") \
                or history.has("reclaimed") \
                or history.has("refused")):
            return _err("forged save refused: void/released/reclaimed/refused returning as no-custody")
        if state == "unheld" \
                and (history.has("released") \
                or history.has("void") \
                or history.has("reclaimed") \
                or history.has("refused")):
            return _err("forged save refused: released/void/reclaimed/refused returning as merely unheld")
    _records = incoming.duplicate(true)
    return _ok("loaded")
