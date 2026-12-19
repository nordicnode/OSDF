extends RefCounted

## Prompt 1.59 sole owner: core ratification forms.
## Host Prompt 1.58 cited, restated none. Template
## Prompt 70.90 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.90 and VERIFY-95-01-F15-1-59-ratification.
## Registers 140.75/444.72 cited by label only.
## Delegation 94, guarantee 93, commitment 92,
## consent 91, reciprocity 90, reward 89,
## sanction 88, exemption 87, appeal 86,
## authority 52, obligation 53, identity 58,
## failure 47, absence 43, signalling 77, cited
## by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only MENU_CONFIRM and
## A_ATTACK_CONFIRM binds, the embark warning
## window described as confirming your choice and
## POST_PREPARE_EMBARK_CONFIRMATION in d_init,
## and no ratified subject, ratifier, original
## actor, ratification trigger, scope, effective
## date, refusal rule, display rule or recording
## rule for core surfaces in announcements,
## d_init, init, interface or world_gen text, so
## no classic ratification rule is claimed and
## those tokens are not generalised. No invented
## classic ratification behaviour and no
## v50/Steam behaviour claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying active ratification for a case
## whose rowed ratification was void while a
## second case silently shares that ratification
## is refused (offered, ratified, conditional or
## active display over a void or otherwise
## non-matching rowed ratification, and one
## ratification silently shared across differing
## cases unless merged handling is rowed); an
## expired core ratification returning as merely
## unratified after save/load where none was
## rowed is refused at definition, display and
## forged reload, and expired is never presented
## no-ratification or unratified whether or not
## such a state was rowed. A case ratified by an
## unrowed ratifier for an unrowed original
## actor, confirmed beyond unrowed scope or
## effective date, or given a ratification
## outcome invented contrary to rows is refused.
## Unratified, offered, ratified, conditional,
## active, refused, expired, revoked, void and
## no-ratification never collapse; void is never
## merely conditional, refused is never void,
## revoked is never void, and expired is never
## no-ratification.

const VERIFY_ROW := "VERIFY-95-01-F15-1-59-ratification"
const TEMPLATE_OWNER := "70.90"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["main_menu_entries",
    "mode_selection_lists",
    "world_creation_entries",
    "start_playing_lists",
    "core_option_entries"]
const TRANSITIONS := ["undelegated", "delegated",
    "exercised"]
const VARIANTS := ["unratified", "offered",
    "ratified", "conditional", "active",
    "refused", "expired", "revoked", "void",
    "no_ratification"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "confirmed", "left_unratified", "none"]
const IMPOSSIBLE := {
    "main_menu_entries/exercised":
        "no exercised-transition ratification interim: main menu entries stand unratified, offered, ratified or no-ratification and no exercised transition is rowed there",
    "core_option_entries/delegated":
        "no delegated-transition ratification interim: core option entries stand unratified or no-ratification and no delegated transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "ratified subject stated (menu entry, mode selection, world creation entry, start-list figure or standing option entry as rowed); absence stated in words, interim"
                var ratifier := "ratifier stated (confirming core designation, mode or world state, menu category or option category as rowed), exactly as rowed and never assumed; a case ratified by an unrowed ratifier is refused; absence stated in words, interim"
                var actor := "original actor stated (confirming core designation, mode or world state, menu category or option category as rowed), exactly as rowed; a case ratified for an unrowed original actor is refused; absence stated in words, interim"
                var trigger := "ratification trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "ratification scope stated exactly as rowed; a case confirmed beyond unrowed scope is refused; absence stated in words, interim"
                var effective := "effective date named in words, never blended or unnamed; confirmation before or beyond the rowed effective date is refused and ratification binds only from its effective date, never retroactively beyond it, interim"
                var refusal := "refusal rule named in words, whether the refused case is held, re-examined, prioritised, divided, merged, confirmed or left unratified; absence stated in words, interim"
                var display := "ratification display rule stated exactly; active ratification displayed for a case whose rowed ratification was void is refused, interim"
                var recording := "ratification recording stated: offer, ratification, condition, activation, refusal, expiry, revocation and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unratified":
                    subject = "subject unratified before any rowed offer, no ratification standing and what proceeds without confirmation stated; unratified distinct from offered, ratified and no-ratification, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed ratification trigger by the rowed ratifier for the rowed original actor, ratification not yet given; offered distinct from unratified and ratified, interim"
                elif variant == "ratified":
                    scope = "case ratified only where the rowed ratifier ratifies for the rowed original actor within the rowed scope on an offered case at the rowed effective date; ratified strictly apart from merely offered, conditional and active, interim"
                elif variant == "conditional":
                    scope = "case conditional only where ratification is rowed conditional within scope, condition stated; conditional strictly apart from ratified and void, interim"
                elif variant == "active":
                    effective = "case active only where a ratified case is activated on or after its rowed effective date; active strictly apart from ratified and refused, interim"
                elif variant == "refused":
                    refusal = "case refused only where an offered, conditional or ratified case is refused by the rowed ratifier under the rowed refusal rule and rowed handling; refused strictly apart from active, expired and void, interim"
                elif variant == "expired":
                    effective = "case expired only where the rowed window past the effective date elapses on a ratified, conditional or active case; expired strictly apart from revoked, void and no-ratification, never presented merely unratified, interim"
                elif variant == "revoked":
                    refusal = "case revoked only where a ratified, conditional or active case is revoked by the rowed ratifier; revoked strictly apart from refused, expired, void and no-ratification, interim"
                elif variant == "void":
                    refusal = "case void only where a ratified, conditional or active case is voided under the rowed handling, held, re-examined, prioritised, divided, merged, confirmed or left unratified as rowed; void never presented merely conditional, refused, revoked, no-ratification or unratified, whether or not such a state was rowed, interim"
                elif variant == "no_ratification":
                    subject = "no ratified subject at all, stated in words; the surface prints its no-ratification row explicitly and what proceeds without any confirmation is stated"
                    ratifier = "no ratifier, stated in words"
                    actor = "no original actor, stated in words"
                    trigger = "no ratification trigger, stated in words"
                    scope = "no ratification scope, stated in words"
                    effective = "no effective date, stated in words"
                    refusal = "no refusal rule, stated in words"
                    display = "no-ratification displayed explicitly, never folded into unratified, interim"
                    recording = "no-ratification recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "ratified_subject": subject,
                    "ratifier": ratifier,
                    "original_actor": actor,
                    "ratification_trigger": trigger,
                    "ratification_scope": scope,
                    "effective_date": effective,
                    "refusal_rule": refusal,
                    "ratification_display_rule": display,
                    "ratification_recording": recording,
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
        subject: String, ratifier: String,
        original_actor: String, trigger: String,
        kind: String, scope: int,
        effective_date: int, duration: int,
        refusal_rule: String,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed ratification kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or effective_date != 0 \
                or duration != 0:
            return _err("no-ratification scope/date invented refused")
    else:
        if subject == "" or ratifier == "" \
                or original_actor == "" \
                or trigger == "" \
                or refusal_rule == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full ratification scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared ratification scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary ratification scope 1-100")
        if effective_date < 1:
            return _err("effective date must be rowed positive")
        if duration < 1:
            return _err("ratification window must be rowed positive")
    var state := "no_ratification" if kind == "none" \
        else "unratified"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "ratifier": ratifier,
        "original_actor": original_actor,
        "trigger": trigger,
        "kind": kind, "scope": scope,
        "effective_date": effective_date,
        "duration": duration,
        "refusal_rule": refusal_rule,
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


func offer(id: String, ratifier: String,
        original_actor: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unratified" \
            and r["state"] != "void" \
            and r["state"] != "revoked" \
            and r["state"] != "refused":
        return _err("offer only from unratified or void/revoked/refused re-examination")
    if ratifier != r["ratifier"]:
        return _err("unrowed ratifier refused")
    if original_actor != r["original_actor"]:
        return _err("unrowed original actor refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["granted_scope"] = 0
    return _move(id, "offered")


func ratify(id: String, ratifier: String,
        original_actor: String, trigger: String,
        scope: int, effective_date: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "core_option_entries":
        return _err("core-option ratification refused")
    if r["state"] != "offered":
        return _err("ratification only from offered")
    if ratifier != r["ratifier"]:
        return _err("unrowed ratifier refused")
    if original_actor != r["original_actor"]:
        return _err("unrowed original actor refused")
    if trigger != r["trigger"]:
        return _err("confirmed beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("confirmed beyond unrowed scope refused")
    if effective_date != int(r["effective_date"]):
        return _err("confirmed beyond unrowed effective date refused")
    r["granted_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "ratified")


func settle_condition(id: String,
        ratifier: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if ratifier != r["ratifier"]:
        return _err("unrowed ratifier refused")
    return _move(id, "ratified")


func activate(id: String, ratifier: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "main_menu_entries":
        return _err("main-menu activation refused")
    if r["state"] != "ratified":
        return _err("activation only from ratified, never merely offered")
    if ratifier != r["ratifier"]:
        return _err("unrowed ratifier refused")
    if current_date < int(r["effective_date"]):
        return _err("activation before effective date refused")
    if current_date >= int(r["effective_date"]) \
            + int(r["duration"]):
        return _err("activation after ratification window refused")
    return _move(id, "active")


func refuse(id: String, ratifier: String,
        refusal_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["offered", "conditional",
            "ratified"].has(r["state"]):
        return _err("refusal only from offered, conditional or ratified")
    if ratifier != r["ratifier"]:
        return _err("unrowed ratifier refused")
    if refusal_rule != r["refusal_rule"]:
        return _err("unrowed refusal rule refused")
    if r["handling"] == "none":
        return _err("refused handling unrowed refused")
    r["granted_scope"] = 0
    return _move(id, "refused")


func expire(id: String, current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["ratified", "conditional",
            "active"].has(r["state"]):
        return _err("expiry only from ratified, conditional or active")
    if current_date < int(r["effective_date"]) \
            + int(r["duration"]):
        return _err("ratification outcome invented contrary to rows refused: window not elapsed")
    return _move(id, "expired")


func revoke(id: String,
        ratifier: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["ratified", "conditional",
            "active"].has(r["state"]):
        return _err("revocation only from a live ratification")
    if ratifier != r["ratifier"]:
        return _err("unrowed ratifier refused")
    r["granted_scope"] = 0
    return _move(id, "revoked")


func void_case(id: String,
        ratifier: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["ratified", "conditional",
            "active"].has(r["state"]):
        return _err("voiding only from a live ratification")
    if ratifier != r["ratifier"]:
        return _err("unrowed ratifier refused")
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
        return _err("display over non-matching rowed ratification refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared ratification case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["granted_scope"] \
                != r["granted_scope"]:
            if r["handling"] != "merged":
                return _err("ratification silently shared across differing cases refused")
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
            return _err("forged save refused: ratification scope invented contrary to rows")
        if state == "no_ratification" \
                and r["kind"] != "none":
            return _err("forged save refused: expired/void-as-no-ratification")
        if r["kind"] == "none" \
                and state != "no_ratification":
            return _err("forged save refused: no-ratification-as-live")
        if state in ["ratified", "conditional",
                "active", "expired"] \
                and granted < 1:
            return _err("forged save refused: ratification never given")
        if state in ["void", "revoked", "refused"] \
                and granted != 0:
            return _err("forged save refused: void/revoked/refused-as-live")
        if state == "ratified" \
                and r["surface"] \
                == "core_option_entries":
            return _err("forged save refused: core-option ratification")
        if state == "active" \
                and r["surface"] \
                == "main_menu_entries":
            return _err("forged save refused: main-menu activation")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["offered", "ratified",
                "conditional", "active", "refused",
                "expired", "revoked", "void"] \
                and not history.has("offered"):
            return _err("forged save refused: ratification never offered")
        if state in ["active"] \
                and not history.has("ratified"):
            return _err("forged save refused: active never ratified")
        if state in ["ratified", "conditional",
                "active"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("offered"):
            return _err("forged save refused: void-as-active/live")
        if state == "no_ratification" \
                and (history.has("void") \
                or history.has("expired") \
                or history.has("revoked") \
                or history.has("refused")):
            return _err("forged save refused: void/expired/revoked/refused returning as no-ratification")
        if state == "unratified" \
                and (history.has("expired") \
                or history.has("void") \
                or history.has("revoked") \
                or history.has("refused")):
            return _err("forged save refused: expired/void/revoked/refused returning as merely unratified")
    _records = incoming.duplicate(true)
    return _ok("loaded")
