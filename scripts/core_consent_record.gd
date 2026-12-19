extends RefCounted

## Prompt 1.55 sole owner: core consent forms.
## Host Prompt 1.54 cited, restated none. Template
## Prompt 70.86 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.86 and VERIFY-91-01-F15-1-55-consent.
## Registers 140.71/444.68 cited by label only.
## Reciprocity (90), reward (89), sanction (88),
## exemption (87), appeal (86), authority (52),
## obligation (53), identity (58), failure (47),
## absence (43), signalling (77), cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no consent, assent, revocation
## or withdrawal token in announcements, d_init,
## init, interface or world_gen text; interface
## names only ORDERS_REFUSE / STOCKPILE_REFUSE
## binds, not generalised. It names no consented
## subject, consenting party, consent trigger,
## consent scope, consent duration, revocation
## rule, refusal consequence, consent display rule
## or consent recording rule for core surfaces, so
## no classic consent rule is claimed. No invented
## classic consent behaviour and no v50/Steam
## behaviour is claimed. Every ruling below is
## interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying granted consent for a case
## whose rowed consent was refused while a second
## case silently shares that consent is refused
## (asked, consented or conditional display over a
## refused or otherwise non-matching rowed
## consent, and one consent silently shared across
## differing cases unless merged handling is
## rowed); a revoked core consent returning as
## merely no-consent after save/load where none was
## rowed is refused at definition, display and
## forged reload, and revoked is never presented
## no-consent or unasked whether or not such a
## state was rowed. A case consented by an
## unrowed party, accepted beyond unrowed scope,
## or given a consent outcome invented contrary to
## rows is refused. Unasked, asked, consented,
## refused, conditional, expired, revoked,
## withdrawn and no-consent never collapse;
## refused is never merely conditional and revoked
## is never no-consent.

const VERIFY_ROW := "VERIFY-91-01-F15-1-55-consent"
const TEMPLATE_OWNER := "70.86"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["main_menu_mode_entries",
    "embark_world_entries",
    "pause_step_controls",
    "quit_abandon_confirmations"]
const TRANSITIONS := ["unasked", "consented",
    "refusal"]
const VARIANTS := ["unasked", "asked",
    "consented", "refused", "conditional",
    "expired", "revoked", "withdrawn",
    "no_consent"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "released", "left_unasked", "none"]
const IMPOSSIBLE := {
    "main_menu_mode_entries/refusal":
        "no refusal main-menu/mode consent interim: main menu and mode entries stand unasked, asked, consented or no-consent and no refusal transition is rowed there",
    "pause_step_controls/consented":
        "no consented pause/step consent interim: pause and step controls stand unasked or no-consent and no consented transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "consented subject stated (menu entry, mode selection, embark entry, pause control or quit confirmation as rowed); absence stated in words, interim"
                var party := "consenting party stated (consenting mode designation, world state, interface category or confirmation state as rowed), exactly as rowed and never assumed; a case consented by an unrowed party is refused; absence stated in words, interim"
                var trigger := "consent trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "consent scope stated exactly as rowed; a case accepted beyond unrowed scope is refused; absence stated in words, interim"
                var duration := "consent duration named in words, never blended or unnamed; absence stated in words, interim"
                var revocation := "revocation rule named in words, whether the consented case is restored, narrowed, released or left standing; absence stated in words, interim"
                var consequence := "refusal consequence named in words; a consent outcome invented contrary to rows is refused; absence stated in words, interim"
                var display := "consent display rule stated exactly; granted consent displayed for a case whose rowed consent was refused is refused, interim"
                var recording := "consent recording stated: asking, consent, refusal, condition, expiry, revocation and withdrawal recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unasked":
                    subject = "subject unasked before any rowed asking, no consent standing; unasked distinct from asked, consented and no-consent, interim"
                elif variant == "asked":
                    trigger = "case asked only on the rowed consent trigger by the rowed consenting party, consent not yet granted; asked distinct from unasked and consented, interim"
                elif variant == "consented":
                    scope = "case consented only where the rowed party grants within the rowed scope on an asked case; consented strictly apart from merely asked, refused and conditional, interim"
                elif variant == "refused":
                    consequence = "case refused only where the rowed party refuses an asked or conditional case under the rowed handling, held, re-examined, prioritised, divided, merged, released or left unasked as rowed; refused never presented merely conditional, no-consent or unasked, whether or not such a state was rowed, interim"
                elif variant == "conditional":
                    scope = "case conditional only where grant is rowed conditional within scope, condition stated; conditional strictly apart from consented and refused, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration elapses on a consented or conditional case; expired strictly apart from revoked and withdrawn, interim"
                elif variant == "revoked":
                    revocation = "case revoked only where the rowed party revokes a consented or conditional case by the rowed revocation rule under the rowed handling; revoked never presented no-consent or unasked, interim"
                elif variant == "withdrawn":
                    subject = "case withdrawn only where the consented subject withdraws an asked, consented or conditional case; withdrawn strictly apart from revoked and no-consent, interim"
                elif variant == "no_consent":
                    subject = "no consented subject at all, stated in words; the surface prints its no-consent row explicitly"
                    party = "no consenting party, stated in words"
                    trigger = "no consent trigger, stated in words"
                    scope = "no consent scope, stated in words"
                    duration = "no consent duration, stated in words"
                    revocation = "no revocation rule, stated in words"
                    consequence = "no refusal consequence, stated in words"
                    display = "no-consent displayed explicitly, never folded into unasked, interim"
                    recording = "no-consent recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "consented_subject": subject,
                    "consenting_party": party,
                    "consent_trigger": trigger,
                    "consent_scope": scope,
                    "consent_duration": duration,
                    "revocation_rule": revocation,
                    "refusal_consequence": consequence,
                    "consent_display_rule": display,
                    "consent_recording": recording,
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
        trigger: String, kind: String, scope: int,
        duration: int, revocation: String,
        consequence: String, display_rule: String,
        recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed consent kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or duration != 0:
            return _err("no-consent scope/duration invented refused")
    else:
        if subject == "" or party == "" \
                or trigger == "" or revocation == "" \
                or consequence == "" \
                or display_rule == "" or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full consent scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared consent scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary consent scope 1-100")
        if duration < 1:
            return _err("consent duration must be rowed positive")
    var state := "no_consent" if kind == "none" \
        else "unasked"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "party": party,
        "trigger": trigger, "kind": kind,
        "scope": scope, "duration": duration,
        "revocation": revocation,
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


func ask(id: String, party: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unasked" \
            and r["state"] != "refused":
        return _err("asking only from unasked or refused re-examination")
    if party != r["party"]:
        return _err("unrowed party refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    return _move(id, "asked")


func grant(id: String, party: String,
        trigger: String, scope: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "pause_step_controls":
        return _err("pause/step consent refused")
    if r["state"] != "asked":
        return _err("grant only from asked")
    if party != r["party"]:
        return _err("unrowed party refused")
    if trigger != r["trigger"]:
        return _err("accepted beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("accepted beyond unrowed scope refused")
    r["granted_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "consented")


func settle_condition(id: String,
        party: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if party != r["party"]:
        return _err("unrowed party refused")
    return _move(id, "consented")


func refuse(id: String, party: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "main_menu_mode_entries":
        return _err("main-menu/mode refusal refused")
    if r["state"] != "asked" \
            and r["state"] != "conditional":
        return _err("refusal only from asked or conditional")
    if party != r["party"]:
        return _err("unrowed party refused")
    if r["handling"] == "none":
        return _err("refusal handling unrowed refused")
    r["granted_scope"] = 0
    return _move(id, "refused")


func expire(id: String, elapsed: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "consented" \
            and r["state"] != "conditional":
        return _err("expiry only from consented or conditional")
    if elapsed < int(r["duration"]):
        return _err("consent outcome invented contrary to rows refused: duration not elapsed")
    return _move(id, "expired")


func revoke(id: String, party: String,
        revocation: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "consented" \
            and r["state"] != "conditional":
        return _err("revocation only from consented or conditional")
    if party != r["party"]:
        return _err("unrowed party refused")
    if revocation != r["revocation"]:
        return _err("unrowed revocation rule refused")
    if r["handling"] == "none":
        return _err("revoked handling unrowed refused")
    return _move(id, "revoked")


func withdraw(id: String, subject: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["asked", "consented",
            "conditional"].has(r["state"]):
        return _err("withdrawal only from a live consent")
    if subject != r["subject"]:
        return _err("unrowed subject refused")
    return _move(id, "withdrawn")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed consent refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared consent case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["granted_scope"] != r["granted_scope"]:
            if r["handling"] != "merged":
                return _err("consent silently shared across differing cases refused")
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
            return _err("forged save refused: consent scope invented contrary to rows")
        if state == "no_consent" and r["kind"] != "none":
            return _err("forged save refused: revoked-as-no-consent")
        if r["kind"] == "none" and state != "no_consent":
            return _err("forged save refused: no-consent-as-live")
        if state in ["consented", "conditional"] \
                and granted < 1:
            return _err("forged save refused: granted consent never granted")
        if state == "refused" and granted != 0:
            return _err("forged save refused: refused-as-granted")
        if state == "consented" \
                and r["surface"] == "pause_step_controls":
            return _err("forged save refused: pause/step consent")
        if state == "refused" \
                and r["surface"] == "main_menu_mode_entries":
            return _err("forged save refused: main-menu refusal")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["asked", "consented", "refused",
                "conditional", "expired", "revoked",
                "withdrawn"] \
                and not history.has("asked"):
            return _err("forged save refused: consent never asked")
        if state in ["expired", "revoked"] \
                and not (history.has("consented") \
                or history.has("conditional")):
            return _err("forged save refused: consent never granted")
        if state in ["consented", "conditional"] \
                and history.has("refused") \
                and history.rfind("refused") \
                > history.rfind("asked"):
            return _err("forged save refused: refused-as-conditional/consented")
        if state == "no_consent" \
                and (history.has("refused") \
                or history.has("revoked")):
            return _err("forged save refused: refused/revoked returning as no-consent")
    _records = incoming.duplicate(true)
    return _ok("loaded")
