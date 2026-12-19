extends RefCounted

## Prompt 1.57 sole owner: core guarantee forms.
## Host Prompt 1.56 cited, restated none. Template
## Prompt 70.88 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.88 and VERIFY-93-01-F15-1-57-guarantee.
## Registers 140.73/444.70 cited by label only.
## Commitment (92), consent (91), reciprocity (90),
## reward (89), sanction (88), exemption (87),
## appeal (86), authority (52), obligation (53),
## identity (58), failure (47), absence (43),
## signalling (77), cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no guarantee, warranty or
## guarantor token in announcements, d_init, init,
## interface or world_gen text. It names no
## guaranteed subject, guarantor, guarantee
## trigger, guarantee scope, guarantee coverage,
## guarantee duration, claim rule, guarantee
## display rule or guarantee recording rule for
## core surfaces, so no classic guarantee rule is
## claimed. No invented classic guarantee
## behaviour and no v50/Steam behaviour claimed.
## Every ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a core
## list displaying honoured guarantee for a case
## whose rowed guarantee was void while a second
## case silently shares that guarantee is refused
## (offered, guaranteed, conditional, active,
## claimed or honoured display over a void or
## otherwise non-matching rowed guarantee, and one
## guarantee silently shared across differing cases
## unless merged handling is rowed); an expired
## core guarantee returning as merely unguaranteed
## after save/load where none was rowed is refused
## at definition, display and forged reload, and
## expired is never presented no-guarantee or
## unguaranteed whether or not such a state was
## rowed. A case guaranteed by an unrowed
## guarantor, claimed beyond unrowed scope or
## coverage, or given a guarantee outcome invented
## contrary to rows is refused. Unguaranteed,
## offered, guaranteed, conditional, active,
## claimed, honoured, expired, void and
## no-guarantee never collapse; void is never
## merely conditional and expired is never
## no-guarantee.

const VERIFY_ROW := "VERIFY-93-01-F15-1-57-guarantee"
const TEMPLATE_OWNER := "70.88"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_rows",
    "world_fortress_selection",
    "embark_reclaim_prompts",
    "pause_speed_controls",
    "save_quit_listings"]
const TRANSITIONS := ["unguaranteed", "guaranteed",
    "claim"]
const VARIANTS := ["unguaranteed", "offered",
    "guaranteed", "conditional", "active",
    "claimed", "honoured", "expired", "void",
    "no_guarantee"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "released", "left_unguaranteed", "none"]
const IMPOSSIBLE := {
    "title_main_menu_rows/claim":
        "no claim title/main-menu guarantee interim: title and main menu rows stand unguaranteed, offered, guaranteed or no-guarantee and no claim transition is rowed there",
    "pause_speed_controls/guaranteed":
        "no guaranteed pause/speed guarantee interim: pause and speed controls stand unguaranteed or no-guarantee and no guaranteed transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "guaranteed subject stated (menu entry, world selection, embark prompt, speed control or save listing as rowed); absence stated in words, interim"
                var guarantor := "guarantor stated (guaranteeing core owner, menu state, selection designation, embark assignment or save category as rowed), exactly as rowed and never assumed; a case guaranteed by an unrowed guarantor is refused; absence stated in words, interim"
                var trigger := "guarantee trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "guarantee scope stated exactly as rowed; a case claimed beyond unrowed scope is refused; absence stated in words, interim"
                var coverage := "guarantee coverage stated exactly as rowed; a case claimed beyond unrowed coverage is refused; absence stated in words, interim"
                var duration := "guarantee duration named in words, never blended or unnamed; absence stated in words, interim"
                var claim := "claim rule named in words, whether the guaranteed case is restored, narrowed, compensated, replaced or left standing; absence stated in words, interim"
                var display := "guarantee display rule stated exactly; honoured guarantee displayed for a case whose rowed guarantee was void is refused, interim"
                var recording := "guarantee recording stated: offer, guarantee, condition, activation, claim, honouring, expiry and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unguaranteed":
                    subject = "subject unguaranteed before any rowed offer, no guarantee standing; unguaranteed distinct from offered, guaranteed and no-guarantee, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed guarantee trigger by the rowed guarantor, guarantee not yet given; offered distinct from unguaranteed and guaranteed, interim"
                elif variant == "guaranteed":
                    scope = "case guaranteed only where the rowed guarantor guarantees within the rowed scope and coverage on an offered case; guaranteed strictly apart from merely offered, conditional and active, interim"
                elif variant == "conditional":
                    scope = "case conditional only where guarantee is rowed conditional within scope and coverage, condition stated; conditional strictly apart from guaranteed and void, interim"
                elif variant == "active":
                    trigger = "case active only where a guaranteed case is activated by the rowed guarantor; active strictly apart from guaranteed and claimed, interim"
                elif variant == "claimed":
                    claim = "case claimed only where an active case is claimed by the rowed claim rule within scope and coverage; claimed strictly apart from merely active, honoured and void, interim"
                elif variant == "honoured":
                    claim = "case honoured only where a claimed case is honoured by the rowed guarantor under the rowed handling; honoured strictly apart from merely claimed, expired and void, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration elapses on a guaranteed, conditional or active case; expired strictly apart from void and no-guarantee, never presented merely unguaranteed, interim"
                elif variant == "void":
                    claim = "case void only where a guaranteed, conditional, active or claimed case is voided under the rowed handling, held, re-examined, prioritised, divided, merged, released or left unguaranteed as rowed; void never presented merely conditional, no-guarantee or unguaranteed, whether or not such a state was rowed, interim"
                elif variant == "no_guarantee":
                    subject = "no guaranteed subject at all, stated in words; the surface prints its no-guarantee row explicitly"
                    guarantor = "no guarantor, stated in words"
                    trigger = "no guarantee trigger, stated in words"
                    scope = "no guarantee scope, stated in words"
                    coverage = "no guarantee coverage, stated in words"
                    duration = "no guarantee duration, stated in words"
                    claim = "no claim rule, stated in words"
                    display = "no-guarantee displayed explicitly, never folded into unguaranteed, interim"
                    recording = "no-guarantee recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "guaranteed_subject": subject,
                    "guarantor": guarantor,
                    "guarantee_trigger": trigger,
                    "guarantee_scope": scope,
                    "guarantee_coverage": coverage,
                    "guarantee_duration": duration,
                    "claim_rule": claim,
                    "guarantee_display_rule": display,
                    "guarantee_recording": recording,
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
        subject: String, guarantor: String,
        trigger: String, kind: String, scope: int,
        coverage: int, duration: int,
        claim_rule: String, display_rule: String,
        recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed guarantee kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or coverage != 0 or duration != 0:
            return _err("no-guarantee scope/coverage/duration invented refused")
    else:
        if subject == "" or guarantor == "" \
                or trigger == "" or claim_rule == "" \
                or display_rule == "" or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and (scope != 100 \
                or coverage != 100):
            return _err("full guarantee scope/coverage must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99 \
                or coverage < 1 or coverage > 99):
            return _err("limited/shared guarantee scope/coverage 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100 \
                or coverage < 1 or coverage > 100):
            return _err("conditional/temporary guarantee scope/coverage 1-100")
        if duration < 1:
            return _err("guarantee duration must be rowed positive")
    var state := "no_guarantee" if kind == "none" \
        else "unguaranteed"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "guarantor": guarantor,
        "trigger": trigger, "kind": kind,
        "scope": scope, "coverage": coverage,
        "duration": duration,
        "claim_rule": claim_rule,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "granted_scope": 0,
        "granted_coverage": 0,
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


func granted_coverage_of(id: String) -> int:
    if not _records.has(id):
        return -1
    return int(_records[id]["granted_coverage"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func offer(id: String, guarantor: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unguaranteed" \
            and r["state"] != "void":
        return _err("offer only from unguaranteed or void re-examination")
    if guarantor != r["guarantor"]:
        return _err("unrowed guarantor refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["granted_scope"] = 0
    r["granted_coverage"] = 0
    return _move(id, "offered")


func guarantee(id: String, guarantor: String,
        trigger: String, scope: int, coverage: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "pause_speed_controls":
        return _err("pause/speed guarantee refused")
    if r["state"] != "offered":
        return _err("guarantee only from offered")
    if guarantor != r["guarantor"]:
        return _err("unrowed guarantor refused")
    if trigger != r["trigger"]:
        return _err("accepted beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("accepted beyond unrowed scope refused")
    if coverage < 1 or coverage > int(r["coverage"]):
        return _err("accepted beyond unrowed coverage refused")
    r["granted_scope"] = scope
    r["granted_coverage"] = coverage
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "guaranteed")


func settle_condition(id: String,
        guarantor: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if guarantor != r["guarantor"]:
        return _err("unrowed guarantor refused")
    return _move(id, "guaranteed")


func activate(id: String, guarantor: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "guaranteed":
        return _err("activation only from guaranteed")
    if guarantor != r["guarantor"]:
        return _err("unrowed guarantor refused")
    return _move(id, "active")


func claim(id: String, claim_rule: String,
        scope: int, coverage: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "title_main_menu_rows":
        return _err("title/main-menu claim refused")
    if r["state"] != "active":
        return _err("claim only from active, never merely guaranteed")
    if claim_rule != r["claim_rule"]:
        return _err("unrowed claim rule refused")
    if scope < 1 or scope > int(r["granted_scope"]):
        return _err("claimed beyond unrowed scope refused")
    if coverage < 1 \
            or coverage > int(r["granted_coverage"]):
        return _err("claimed beyond unrowed coverage refused")
    return _move(id, "claimed")


func honour(id: String, guarantor: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "claimed":
        return _err("honouring only from claimed, never merely active")
    if guarantor != r["guarantor"]:
        return _err("unrowed guarantor refused")
    if r["handling"] == "none":
        return _err("honoured handling unrowed refused")
    return _move(id, "honoured")


func expire(id: String, elapsed: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["guaranteed", "conditional",
            "active"].has(r["state"]):
        return _err("expiry only from guaranteed, conditional or active")
    if elapsed < int(r["duration"]):
        return _err("guarantee outcome invented contrary to rows refused: duration not elapsed")
    return _move(id, "expired")


func void_case(id: String, guarantor: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["guaranteed", "conditional",
            "active", "claimed"].has(r["state"]):
        return _err("voiding only from a live guarantee")
    if guarantor != r["guarantor"]:
        return _err("unrowed guarantor refused")
    if r["handling"] == "none":
        return _err("void handling unrowed refused")
    r["granted_scope"] = 0
    r["granted_coverage"] = 0
    return _move(id, "void")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed guarantee refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared guarantee case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["granted_scope"] != r["granted_scope"] \
                or other["granted_coverage"] != r["granted_coverage"]:
            if r["handling"] != "merged":
                return _err("guarantee silently shared across differing cases refused")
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
        var granted_cov := int(r.get("granted_coverage", -1))
        var coverage := int(r.get("coverage", -1))
        if granted < 0 or granted > scope \
                or granted_cov < 0 \
                or granted_cov > coverage:
            return _err("forged save refused: guarantee scope/coverage invented contrary to rows")
        if state == "no_guarantee" and r["kind"] != "none":
            return _err("forged save refused: expired/void-as-no-guarantee")
        if r["kind"] == "none" and state != "no_guarantee":
            return _err("forged save refused: no-guarantee-as-live")
        if state in ["guaranteed", "conditional",
                "active", "claimed", "honoured",
                "expired"] \
                and (granted < 1 or granted_cov < 1):
            return _err("forged save refused: guarantee never given")
        if state == "void" and (granted != 0 \
                or granted_cov != 0):
            return _err("forged save refused: void-as-live")
        if state == "guaranteed" \
                and r["surface"] == "pause_speed_controls":
            return _err("forged save refused: pause/speed guarantee")
        if state == "claimed" \
                and r["surface"] == "title_main_menu_rows":
            return _err("forged save refused: title/main-menu claim")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["offered", "guaranteed",
                "conditional", "active", "claimed",
                "honoured", "expired", "void"] \
                and not history.has("offered"):
            return _err("forged save refused: guarantee never offered")
        if state in ["active", "claimed", "honoured"] \
                and not history.has("guaranteed"):
            return _err("forged save refused: guarantee never guaranteed")
        if state in ["claimed", "honoured"] \
                and not history.has("active"):
            return _err("forged save refused: claimed never active")
        if state == "honoured" \
                and not history.has("claimed"):
            return _err("forged save refused: honoured never claimed")
        if state in ["guaranteed", "conditional",
                "active", "claimed", "honoured"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("offered"):
            return _err("forged save refused: void-as-honoured/live")
        if state == "no_guarantee" \
                and (history.has("void") \
                or history.has("expired")):
            return _err("forged save refused: void/expired returning as no-guarantee")
        if state == "unguaranteed" \
                and (history.has("expired") \
                or history.has("void")):
            return _err("forged save refused: expired/void returning as merely unguaranteed")
    _records = incoming.duplicate(true)
    return _ok("loaded")
