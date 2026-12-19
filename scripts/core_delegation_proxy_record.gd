extends RefCounted

## Prompt 1.58 sole owner: core delegation forms.
## Host Prompt 1.57 cited, restated none. Template
## Prompt 70.89 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.89 and VERIFY-94-01-F15-1-58-delegation.
## Registers 140.74/444.71 cited by label only.
## Guarantee 93, commitment 92, consent 91,
## reciprocity 90, reward 89, sanction 88,
## exemption 87, appeal 86, authority 52,
## obligation 53, identity 58, failure 47,
## absence 43, signalling 77, cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no delegation, proxy or
## delegate token in announcements, d_init, init,
## interface or world_gen text, and no delegated
## subject, delegator, delegate, delegation
## trigger, scope, duration, revocation rule,
## display rule or recording rule for core
## surfaces, so no classic delegation rule is
## claimed. No invented classic delegation
## behaviour and no v50/Steam behaviour claimed.
## Every ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a core
## list displaying exercised delegation for a case
## whose rowed delegation was void while a second
## case silently shares that delegation is refused
## (offered, delegated, conditional, active or
## exercised display over a void or otherwise
## non-matching rowed delegation, and one
## delegation silently shared across differing
## cases unless merged handling is rowed); an
## expired core delegation returning as merely
## undelegated after save/load where none was
## rowed is refused at definition, display and
## forged reload, and expired is never presented
## no-delegation or undelegated whether or not
## such a state was rowed. A case delegated by an
## unrowed delegator to an unrowed delegate,
## exercised beyond unrowed scope, or given a
## delegation outcome invented contrary to rows is
## refused. Undelegated, offered, delegated,
## conditional, active, exercised, expired,
## revoked, void and no-delegation never
## collapse; void is never merely conditional,
## revoked is never void, and expired is never
## no-delegation.

const VERIFY_ROW := "VERIFY-94-01-F15-1-58-delegation"
const TEMPLATE_OWNER := "70.89"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_entries",
    "mode_selection_lists",
    "world_fortress_entries",
    "options_settings_entries",
    "quit_continue_prompts"]
const TRANSITIONS := ["unguaranteed", "guaranteed",
    "claim"]
const VARIANTS := ["undelegated", "offered",
    "delegated", "conditional", "active",
    "exercised", "expired", "revoked", "void",
    "no_delegation"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "exercised", "left_undelegated", "none"]
const IMPOSSIBLE := {
    "title_main_menu_entries/claim":
        "no claim-transition delegation interim: title and main menu entries stand undelegated, offered, delegated or no-delegation and no claim transition is rowed there",
    "options_settings_entries/guaranteed":
        "no guaranteed-transition delegation interim: options and settings entries stand undelegated or no-delegation and no guaranteed transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "delegated subject stated (menu action, mode selection, world entry, settings entry or continue prompt as rowed); absence stated in words, interim"
                var delegator := "delegator stated (delegating menu context, mode designation, world state or settings category as rowed), exactly as rowed and never assumed; a case delegated by an unrowed delegator is refused; absence stated in words, interim"
                var delegate := "delegate stated (receiving menu, mode, world entry or settings context as rowed), exactly as rowed; a case delegated to an unrowed delegate is refused; absence stated in words, interim"
                var trigger := "delegation trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "delegation scope stated exactly as rowed; a case exercised beyond unrowed scope is refused; absence stated in words, interim"
                var duration := "delegation duration named in words, never blended or unnamed; absence stated in words, interim"
                var revocation := "revocation rule named in words, whether the delegated case is restored, narrowed, exercised or left standing; absence stated in words, interim"
                var display := "delegation display rule stated exactly; exercised delegation displayed for a case whose rowed delegation was void is refused, interim"
                var recording := "delegation recording stated: offer, delegation, condition, activation, exercise, expiry, revocation and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "undelegated":
                    subject = "subject undelegated before any rowed offer, no delegation standing; undelegated distinct from offered, delegated and no-delegation, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed delegation trigger by the rowed delegator to the rowed delegate, delegation not yet given; offered distinct from undelegated and delegated, interim"
                elif variant == "delegated":
                    scope = "case delegated only where the rowed delegator delegates to the rowed delegate within the rowed scope on an offered case; delegated strictly apart from merely offered, conditional and active, interim"
                elif variant == "conditional":
                    scope = "case conditional only where delegation is rowed conditional within scope, condition stated; conditional strictly apart from delegated and void, interim"
                elif variant == "active":
                    trigger = "case active only where a delegated case is activated for the rowed delegate; active strictly apart from delegated and exercised, interim"
                elif variant == "exercised":
                    revocation = "case exercised only where an active case is exercised by the rowed delegate within scope under the rowed handling, held, re-examined, prioritised, divided, merged, exercised or left undelegated as rowed; exercised strictly apart from merely active, expired and void, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration elapses on a delegated, conditional or active case; expired strictly apart from revoked, void and no-delegation, never presented merely undelegated, interim"
                elif variant == "revoked":
                    revocation = "case revoked only where a delegated, conditional, active or exercised case is revoked by the rowed delegator under the rowed revocation rule; revoked strictly apart from expired, void and no-delegation, interim"
                elif variant == "void":
                    revocation = "case void only where a delegated, conditional, active or exercised case is voided under the rowed handling, held, re-examined, prioritised, divided, merged, exercised or left undelegated as rowed; void never presented merely conditional, revoked, no-delegation or undelegated, whether or not such a state was rowed, interim"
                elif variant == "no_delegation":
                    subject = "no delegated subject at all, stated in words; the surface prints its no-delegation row explicitly"
                    delegator = "no delegator, stated in words"
                    delegate = "no delegate, stated in words"
                    trigger = "no delegation trigger, stated in words"
                    scope = "no delegation scope, stated in words"
                    duration = "no delegation duration, stated in words"
                    revocation = "no revocation rule, stated in words"
                    display = "no-delegation displayed explicitly, never folded into undelegated, interim"
                    recording = "no-delegation recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "delegated_subject": subject,
                    "delegator": delegator,
                    "delegate": delegate,
                    "delegation_trigger": trigger,
                    "delegation_scope": scope,
                    "delegation_duration": duration,
                    "revocation_rule": revocation,
                    "delegation_display_rule": display,
                    "delegation_recording": recording,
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
        subject: String, delegator: String,
        delegate: String, trigger: String,
        kind: String, scope: int, duration: int,
        revocation_rule: String,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed delegation kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or duration != 0:
            return _err("no-delegation scope/duration invented refused")
    else:
        if subject == "" or delegator == "" \
                or delegate == "" or trigger == "" \
                or revocation_rule == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full delegation scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared delegation scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary delegation scope 1-100")
        if duration < 1:
            return _err("delegation duration must be rowed positive")
    var state := "no_delegation" if kind == "none" \
        else "undelegated"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "delegator": delegator,
        "delegate": delegate, "trigger": trigger,
        "kind": kind, "scope": scope,
        "duration": duration,
        "revocation_rule": revocation_rule,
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


func offer(id: String, delegator: String,
        delegate: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "undelegated" \
            and r["state"] != "void" \
            and r["state"] != "revoked":
        return _err("offer only from undelegated or void/revoked re-examination")
    if delegator != r["delegator"]:
        return _err("unrowed delegator refused")
    if delegate != r["delegate"]:
        return _err("unrowed delegate refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["granted_scope"] = 0
    return _move(id, "offered")


func delegate_case(id: String, delegator: String,
        delegate: String, trigger: String,
        scope: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "options_settings_entries":
        return _err("options/settings delegation refused")
    if r["state"] != "offered":
        return _err("delegation only from offered")
    if delegator != r["delegator"]:
        return _err("unrowed delegator refused")
    if delegate != r["delegate"]:
        return _err("unrowed delegate refused")
    if trigger != r["trigger"]:
        return _err("accepted beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("accepted beyond unrowed scope refused")
    r["granted_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "delegated")


func settle_condition(id: String,
        delegator: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if delegator != r["delegator"]:
        return _err("unrowed delegator refused")
    return _move(id, "delegated")


func activate(id: String,
        delegate: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "delegated":
        return _err("activation only from delegated")
    if delegate != r["delegate"]:
        return _err("unrowed delegate refused")
    return _move(id, "active")


func exercise(id: String, delegate: String,
        scope: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "title_main_menu_entries":
        return _err("title/main-menu exercise refused")
    if r["state"] != "active":
        return _err("exercise only from active, never merely delegated")
    if delegate != r["delegate"]:
        return _err("unrowed delegate refused")
    if scope < 1 or scope > int(r["granted_scope"]):
        return _err("exercised beyond unrowed scope refused")
    if r["handling"] == "none":
        return _err("exercised handling unrowed refused")
    return _move(id, "exercised")


func expire(id: String, elapsed: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["delegated", "conditional",
            "active"].has(r["state"]):
        return _err("expiry only from delegated, conditional or active")
    if elapsed < int(r["duration"]):
        return _err("delegation outcome invented contrary to rows refused: duration not elapsed")
    return _move(id, "expired")


func revoke(id: String, delegator: String,
        revocation_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["delegated", "conditional",
            "active", "exercised"].has(r["state"]):
        return _err("revocation only from a live delegation")
    if delegator != r["delegator"]:
        return _err("unrowed delegator refused")
    if revocation_rule != r["revocation_rule"]:
        return _err("unrowed revocation rule refused")
    r["granted_scope"] = 0
    return _move(id, "revoked")


func void_case(id: String,
        delegator: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["delegated", "conditional",
            "active", "exercised"].has(r["state"]):
        return _err("voiding only from a live delegation")
    if delegator != r["delegator"]:
        return _err("unrowed delegator refused")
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
        return _err("display over non-matching rowed delegation refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared delegation case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["granted_scope"] \
                != r["granted_scope"]:
            if r["handling"] != "merged":
                return _err("delegation silently shared across differing cases refused")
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
            return _err("forged save refused: delegation scope invented contrary to rows")
        if state == "no_delegation" \
                and r["kind"] != "none":
            return _err("forged save refused: expired/void-as-no-delegation")
        if r["kind"] == "none" \
                and state != "no_delegation":
            return _err("forged save refused: no-delegation-as-live")
        if state in ["delegated", "conditional",
                "active", "exercised", "expired"] \
                and granted < 1:
            return _err("forged save refused: delegation never given")
        if state in ["void", "revoked"] \
                and granted != 0:
            return _err("forged save refused: void/revoked-as-live")
        if state == "delegated" \
                and r["surface"] \
                == "options_settings_entries":
            return _err("forged save refused: options/settings delegation")
        if state == "exercised" \
                and r["surface"] \
                == "title_main_menu_entries":
            return _err("forged save refused: title/main-menu exercise")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["offered", "delegated",
                "conditional", "active", "exercised",
                "expired", "revoked", "void"] \
                and not history.has("offered"):
            return _err("forged save refused: delegation never offered")
        if state in ["active", "exercised"] \
                and not history.has("delegated"):
            return _err("forged save refused: delegation never delegated")
        if state == "exercised" \
                and not history.has("active"):
            return _err("forged save refused: exercised never active")
        if state in ["delegated", "conditional",
                "active", "exercised"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("offered"):
            return _err("forged save refused: void-as-exercised/live")
        if state == "no_delegation" \
                and (history.has("void") \
                or history.has("expired") \
                or history.has("revoked")):
            return _err("forged save refused: void/expired/revoked returning as no-delegation")
        if state == "undelegated" \
                and (history.has("expired") \
                or history.has("void") \
                or history.has("revoked")):
            return _err("forged save refused: expired/void/revoked returning as merely undelegated")
    _records = incoming.duplicate(true)
    return _ok("loaded")
