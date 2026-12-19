extends RefCounted

## Prompt 1.56 sole owner: core commitment forms.
## Host Prompt 1.55 cited, restated none. Template
## Prompt 70.87 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.87 and VERIFY-92-01-F15-1-56-commitment.
## Registers 140.72/444.69 cited by label only.
## Consent (91), reciprocity (90), authority (52),
## obligation (53), appeal (86), failure (47),
## absence (43), signalling (77), cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no commitment, pledge, promise
## or oath token in announcements, d_init, init,
## interface or world_gen text. It names no
## committed subject, committing party, commitment
## trigger, commitment scope, commitment duration,
## release rule, breach consequence, commitment
## display rule or commitment recording rule for
## core surfaces, so no classic commitment rule is
## claimed. No invented classic commitment
## behaviour and no v50/Steam behaviour claimed.
## Every ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a core
## list displaying fulfilled commitment for a case
## whose rowed commitment was breached while a
## second case silently shares that commitment is
## refused (offered, committed, conditional, active
## or fulfilled display over a breached or otherwise
## non-matching rowed commitment, and one commitment
## silently shared across differing cases unless
## merged handling is rowed); a released core
## commitment returning as merely uncommitted after
## save/load where none was rowed is refused at
## definition, display and forged reload, and
## released is never presented no-commitment or
## uncommitted whether or not such a state was
## rowed. A case committed by an unrowed party,
## accepted beyond unrowed scope, or given a
## commitment outcome invented contrary to rows is
## refused. Uncommitted, offered, committed,
## conditional, active, fulfilled, expired,
## released, breached and no-commitment never
## collapse; breached is never merely conditional
## and released is never no-commitment.

const VERIFY_ROW := "VERIFY-92-01-F15-1-56-commitment"
const TEMPLATE_OWNER := "70.87"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_entries",
    "mode_selection_lists",
    "world_fortress_entries",
    "start_continue_choices",
    "core_status_displays"]
const TRANSITIONS := ["uncommitted", "committed",
    "breach"]
const VARIANTS := ["uncommitted", "offered",
    "committed", "conditional", "active",
    "fulfilled", "expired", "released",
    "breached", "no_commitment"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "released", "left_uncommitted", "none"]
const IMPOSSIBLE := {
    "title_main_menu_entries/breach":
        "no breach title/main-menu commitment interim: title and main menu entries stand uncommitted, offered, committed or no-commitment and no breach transition is rowed there",
    "core_status_displays/committed":
        "no committed core-status commitment interim: core status displays stand uncommitted or no-commitment and no committed transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "committed subject stated (main menu entry, mode selection entry, world or fortress entry, start or continue choice or core status display as rowed); absence stated in words, interim"
                var party := "committing party stated (committing menu designation, mode state, world category or core status state as rowed), exactly as rowed and never assumed; a case committed by an unrowed party is refused; absence stated in words, interim"
                var trigger := "commitment trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "commitment scope stated exactly as rowed; a case accepted beyond unrowed scope is refused; absence stated in words, interim"
                var duration := "commitment duration named in words, never blended or unnamed; absence stated in words, interim"
                var release := "release rule named in words, whether the committed case is restored, narrowed, released or left standing; absence stated in words, interim"
                var consequence := "breach consequence named in words; a commitment outcome invented contrary to rows is refused; absence stated in words, interim"
                var display := "commitment display rule stated exactly; fulfilled commitment displayed for a case whose rowed commitment was breached is refused, interim"
                var recording := "commitment recording stated: offer, commitment, condition, activation, fulfilment, expiry, release and breach recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "uncommitted":
                    subject = "subject uncommitted before any rowed offer, no commitment standing; uncommitted distinct from offered, committed and no-commitment, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed commitment trigger by the rowed committing party, commitment not yet made; offered distinct from uncommitted and committed, interim"
                elif variant == "committed":
                    scope = "case committed only where the rowed party commits within the rowed scope on an offered case; committed strictly apart from merely offered, conditional and active, interim"
                elif variant == "conditional":
                    scope = "case conditional only where commitment is rowed conditional within scope, condition stated; conditional strictly apart from committed and breached, interim"
                elif variant == "active":
                    trigger = "case active only where a committed case is activated by the rowed party; active strictly apart from committed and fulfilled, interim"
                elif variant == "fulfilled":
                    consequence = "case fulfilled only where an active case is fulfilled by the rowed party within scope; fulfilled strictly apart from merely active, expired and breached, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration elapses on a committed, conditional or active case; expired strictly apart from released and breached, interim"
                elif variant == "released":
                    release = "case released only where the rowed party releases a committed, conditional or active case by the rowed release rule under the rowed handling; released never presented no-commitment or uncommitted, interim"
                elif variant == "breached":
                    consequence = "case breached only where a committed, conditional or active case breaches under the rowed handling, held, re-examined, prioritised, divided, merged, released or left uncommitted as rowed; breached never presented merely conditional, no-commitment or uncommitted, whether or not such a state was rowed, interim"
                elif variant == "no_commitment":
                    subject = "no committed subject at all, stated in words; the surface prints its no-commitment row explicitly"
                    party = "no committing party, stated in words"
                    trigger = "no commitment trigger, stated in words"
                    scope = "no commitment scope, stated in words"
                    duration = "no commitment duration, stated in words"
                    release = "no release rule, stated in words"
                    consequence = "no breach consequence, stated in words"
                    display = "no-commitment displayed explicitly, never folded into uncommitted, interim"
                    recording = "no-commitment recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "committed_subject": subject,
                    "committing_party": party,
                    "commitment_trigger": trigger,
                    "commitment_scope": scope,
                    "commitment_duration": duration,
                    "release_rule": release,
                    "breach_consequence": consequence,
                    "commitment_display_rule": display,
                    "commitment_recording": recording,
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
        duration: int, release: String,
        consequence: String, display_rule: String,
        recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed commitment kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or duration != 0:
            return _err("no-commitment scope/duration invented refused")
    else:
        if subject == "" or party == "" \
                or trigger == "" or release == "" \
                or consequence == "" \
                or display_rule == "" or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full commitment scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared commitment scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary commitment scope 1-100")
        if duration < 1:
            return _err("commitment duration must be rowed positive")
    var state := "no_commitment" if kind == "none" \
        else "uncommitted"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "party": party,
        "trigger": trigger, "kind": kind,
        "scope": scope, "duration": duration,
        "release": release,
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
    if r["state"] != "uncommitted" \
            and r["state"] != "breached":
        return _err("offer only from uncommitted or breached re-examination")
    if party != r["party"]:
        return _err("unrowed party refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["granted_scope"] = 0
    return _move(id, "offered")


func commit(id: String, party: String,
        trigger: String, scope: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "core_status_displays":
        return _err("core-status commitment refused")
    if r["state"] != "offered":
        return _err("commit only from offered")
    if party != r["party"]:
        return _err("unrowed party refused")
    if trigger != r["trigger"]:
        return _err("accepted beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("accepted beyond unrowed scope refused")
    r["granted_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "committed")


func settle_condition(id: String,
        party: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if party != r["party"]:
        return _err("unrowed party refused")
    return _move(id, "committed")


func activate(id: String, party: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "committed":
        return _err("activation only from committed")
    if party != r["party"]:
        return _err("unrowed party refused")
    return _move(id, "active")


func fulfil(id: String, party: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "active":
        return _err("fulfilment only from active, never merely committed")
    if party != r["party"]:
        return _err("unrowed party refused")
    return _move(id, "fulfilled")


func expire(id: String, elapsed: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["committed", "conditional",
            "active"].has(r["state"]):
        return _err("expiry only from committed, conditional or active")
    if elapsed < int(r["duration"]):
        return _err("commitment outcome invented contrary to rows refused: duration not elapsed")
    return _move(id, "expired")


func release_case(id: String, party: String,
        release: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["committed", "conditional",
            "active"].has(r["state"]):
        return _err("release only from a live commitment")
    if party != r["party"]:
        return _err("unrowed party refused")
    if release != r["release"]:
        return _err("unrowed release rule refused")
    if r["handling"] == "none":
        return _err("released handling unrowed refused")
    return _move(id, "released")


func breach(id: String, party: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "title_main_menu_entries":
        return _err("title/main-menu breach refused")
    if not ["committed", "conditional",
            "active"].has(r["state"]):
        return _err("breach only from a live commitment")
    if party != r["party"]:
        return _err("unrowed party refused")
    if r["handling"] == "none":
        return _err("breached handling unrowed refused")
    r["granted_scope"] = 0
    return _move(id, "breached")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed commitment refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared commitment case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["granted_scope"] != r["granted_scope"]:
            if r["handling"] != "merged":
                return _err("commitment silently shared across differing cases refused")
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
            return _err("forged save refused: commitment scope invented contrary to rows")
        if state == "no_commitment" and r["kind"] != "none":
            return _err("forged save refused: released-as-no-commitment")
        if r["kind"] == "none" and state != "no_commitment":
            return _err("forged save refused: no-commitment-as-live")
        if state in ["committed", "conditional",
                "active", "fulfilled", "released"] \
                and granted < 1:
            return _err("forged save refused: commitment never committed")
        if state == "breached" and granted != 0:
            return _err("forged save refused: breached-as-live")
        if state == "committed" \
                and r["surface"] == "core_status_displays":
            return _err("forged save refused: core-status commitment")
        if state == "breached" \
                and r["surface"] == "title_main_menu_entries":
            return _err("forged save refused: title/main-menu breach")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["offered", "committed",
                "conditional", "active", "fulfilled",
                "expired", "released", "breached"] \
                and not history.has("offered"):
            return _err("forged save refused: commitment never offered")
        if state in ["active", "fulfilled"] \
                and not history.has("committed"):
            return _err("forged save refused: commitment never committed")
        if state == "fulfilled" \
                and not history.has("active"):
            return _err("forged save refused: fulfilled never active")
        if state in ["committed", "conditional",
                "active", "fulfilled"] \
                and history.has("breached") \
                and history.rfind("breached") \
                > history.rfind("offered"):
            return _err("forged save refused: breached-as-fulfilled/live")
        if state == "no_commitment" \
                and (history.has("breached") \
                or history.has("released")):
            return _err("forged save refused: breached/released returning as no-commitment")
        if state == "uncommitted" \
                and (history.has("released") \
                or history.has("breached")):
            return _err("forged save refused: released/breached returning as merely uncommitted")
    _records = incoming.duplicate(true)
    return _ok("loaded")
