extends RefCounted

## Prompt 1.65 sole owner: core summons
## and convocation forms. Host Prompt 1.64
## cited, restated none. Template Prompt
## 70.96 cited, never redefined; not landed,
## so rows are interim and report PARTIAL
## naming 70.96 and
## VERIFY-101-01-F15-1-65-summons.
## Registers 140.81/444.78 cited by label
## only. Nomination 100, registration 99, attestation 98, custody 97, waiver 96,
## ratification
## 95, delegation 94, guarantee 93,
## commitment 92, consent 91, reciprocity
## 90, reward 89, sanction 88, exemption 87,
## appeal 86, authority 52, obligation 53,
## identity 58, failure 47, absence 43,
## signalling 77, cited by label, never
## restated.
## Genuine 0.47.05 init/interface text
## checked 2026-12-19 names only
## ALLOW_NECROMANCER_SUMMONS in world_gen
## text, and no summoned subject,
## summoner, summoned party, beneficiary, trigger,
## scope, deadline, excuse
## rule, display
## rule or recording rule for core surfaces
## in announcements, d_init, init, interface
## or world_gen text, so no classic
## summons rule is claimed. No invented
## classic summons behaviour and no
## v50/Steam behaviour claimed. Every ruling
## below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a
## core list displaying acknowledged summons
## for a case whose rowed summons was
## void while a second case silently shares
## that summons is refused (issued,
## summoned, conditional or acknowledged display
## over a void or otherwise non-matching
## rowed summons, and one summons
## silently shared across differing cases
## unless merged handling is rowed); an
## expired core summons returning as
## merely unsummoned after save/load where
## none was rowed is refused at definition,
## display and forged reload, and expired is
## never presented no-summons or
## unsummoned whether or not such a state
## was rowed. A case summoned by an unrowed
## summoner, summoned for an unrowed
## beneficiary, summoned beyond unrowed
## scope or deadline, or given a
## summons outcome invented contrary to
## rows is refused. Unsummoned, issued,
## summoned, conditional, acknowledged, refused,
## expired, excused, void and no-summons
## never collapse; void is never merely
## conditional, excused is never
## never-summoned, expired is never excused
## or void, and expired is never
## no-summons.

const VERIFY_ROW := "VERIFY-101-01-F15-1-65-summons"
const TEMPLATE_OWNER := "70.96"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_entries",
    "embark_world_generation_lists",
    "fortress_adventure_mode_entries",
    "save_continue_lists",
    "legends_arena_entries"]
const TRANSITIONS := ["unsummoned",
    "summoned", "refused"]
const VARIANTS := ["unsummoned", "issued",
    "summoned", "conditional", "acknowledged",
    "refused", "expired", "excused", "void",
    "no_summons"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["summoned", "re_examined",
    "prioritised", "divided", "merged",
    "excused", "left_unsummoned", "none"]
const IMPOSSIBLE := {
    "fortress_adventure_mode_entries/refused":
        "no refused-transition summons interim: fortress and adventure mode entries stand unsummoned, issued, summoned or no-summons and no refused transition is rowed there",
    "legends_arena_entries/summoned":
        "no summoned-transition summons interim: legends and arena entries stand unsummoned or no-summons and no summoned transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "summoned subject stated (individual core entry, mode choice, fortress figure, embark listing or standing core list as rowed); absence stated in words, interim"
                var summoner := "summoner stated (core screen designation, mode choice list or embark category as rowed), summoned party named separately from the summoned subject where rowed, exactly as rowed and never assumed; a case summoned by an unrowed summoner is refused; absence stated in words, interim"
                var beneficiary := "summons beneficiary stated (original fortress or world, core designation or mode state as rowed), exactly as rowed and never assumed; a case summoned for an unrowed beneficiary is refused; absence stated in words, interim"
                var trigger := "summons trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "summons scope stated exactly as rowed; a case summoned beyond unrowed scope is refused; absence stated in words, interim"
                var summoned_party := "summons summoned party stated exactly as rowed; a case summoned beyond unrowed summoned party is refused; absence stated in words, interim"
                var deadline := "summons deadline named in words, never blended or unnamed; a case summoned beyond unrowed deadline is refused and summons binds only within its rowed deadline, interim"
                var excuse := "excuse rule named in words, whether a summoned, conditional or acknowledged case is expired, excused, summoned, re-examined, prioritised, divided, merged or left unsummoned; absence stated in words, interim"
                var display := "summons display rule stated exactly; acknowledged summons displayed for a case whose rowed summons was void is refused, interim"
                var recording := "summons recording stated: issue, summons, condition, acknowledgement, refusal, expiry, excuse and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unsummoned":
                    subject = "subject unsummoned before any rowed issue, no summons standing and what proceeds without any convocation stated; unsummoned distinct from issued, summoned and no-summons, interim"
                elif variant == "issued":
                    trigger = "case issued only on the rowed summons trigger by the rowed summoner for the rowed beneficiary, summons not yet made; issued distinct from unsummoned and summoned, interim"
                elif variant == "summoned":
                    scope = "case summoned only where the rowed summoner summons for the rowed beneficiary within the rowed scope on an issued case at the rowed start; summoned strictly apart from merely issued, conditional and acknowledged, interim"
                elif variant == "conditional":
                    scope = "case conditional only where summons is rowed conditional within scope, condition stated; conditional strictly apart from summoned and void, interim"
                elif variant == "acknowledged":
                    deadline = "case acknowledged only where a summoned case is acknowledged within its rowed deadline; acknowledged strictly apart from summoned and refused, interim"
                elif variant == "refused":
                    excuse = "case refused only where an issued, conditional or summoned case is refused by the rowed summoner under the rowed handling; refused strictly apart from acknowledged, expired and void, interim"
                elif variant == "expired":
                    deadline = "case expired only where the rowed deadline elapses on a summoned, conditional or acknowledged case; expired strictly apart from excused, void and no-summons, never presented merely unsummoned, interim"
                elif variant == "excused":
                    excuse = "case excused only where a summoned, conditional or acknowledged case is excused by the rowed summoner under the rowed excuse rule; excused strictly apart from expired, void, refused and unsummoned, never presented never-summoned, interim"
                elif variant == "void":
                    excuse = "case void only where a summoned, conditional or acknowledged case is voided under the rowed handling, summoned, re-examined, prioritised, divided, merged, excused or left unsummoned as rowed; void never presented merely conditional, refused, excused, no-summons or unsummoned, whether or not such a state was rowed, interim"
                elif variant == "no_summons":
                    subject = "no summoned subject at all, stated in words; the surface prints its no-summons row explicitly and what proceeds without any convocation is stated"
                    summoner = "no summoner, stated in words"
                    beneficiary = "no summons beneficiary, stated in words"
                    trigger = "no summons trigger, stated in words"
                    scope = "no summons scope, stated in words"
                    summoned_party = "no summons summoned party, stated in words"
                    deadline = "no summons deadline, stated in words"
                    excuse = "no excuse rule, stated in words"
                    display = "no-summons displayed explicitly, never folded into unsummoned, interim"
                    recording = "no-summons recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "summoned_subject": subject,
                    "summoner": summoner,
                    "summons_beneficiary": beneficiary,
                    "summons_trigger": trigger,
                    "summons_scope": scope,
                    "summons_summoned_party": summoned_party,
                    "summons_deadline": deadline,
                    "excuse_rule": excuse,
                    "summons_display_rule": display,
                    "summons_recording": recording,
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
        subject: String, summoner: String,
        beneficiary: String, trigger: String,
        kind: String, scope: int,
        summoned_party: String,
        start_date: int, deadline: int,
        excuse_rule: String,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed summons kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or start_date != 0 \
                or deadline != 0:
            return _err("no-summons scope/date invented refused")
    else:
        if subject == "" or summoner == "" \
                or beneficiary == "" \
                or trigger == "" \
                or excuse_rule == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full summons scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared summons scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary summons scope 1-100")
        if start_date < 1:
            return _err("start date must be rowed positive")
        if deadline < 1:
            return _err("deadline must be rowed positive")
    var state := "no_summons" if kind == "none" \
        else "unsummoned"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "summoner": summoner,
        "beneficiary": beneficiary,
        "trigger": trigger,
        "kind": kind, "scope": scope,
        "summoned_party": summoned_party,
        "start_date": start_date,
        "deadline": deadline,
        "excuse_rule": excuse_rule,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "summoned_scope": 0,
        "history": [state],
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func summoned_scope_of(id: String) -> int:
    if not _records.has(id):
        return -1
    return int(_records[id]["summoned_scope"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func issue(id: String, summoner: String,
        beneficiary: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unsummoned" \
            and r["state"] != "void" \
            and r["state"] != "expired" \
            and r["state"] != "excused" \
            and r["state"] != "refused":
        return _err("issue only from unsummoned or void/expired/excused/refused re-examination")
    if summoner != r["summoner"]:
        return _err("unrowed summoner refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["summoned_scope"] = 0
    return _move(id, "issued")


func summon(id: String, summoner: String,
        beneficiary: String, trigger: String,
        scope: int, summoned_party: String,
        start_date: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "legends_arena_entries":
        return _err("core-announcement summons refused")
    if r["state"] != "issued":
        return _err("summons only from issued")
    if summoner != r["summoner"]:
        return _err("unrowed summoner refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("summoned beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("summoned beyond unrowed scope refused")
    if summoned_party != r["summoned_party"]:
        return _err("summoned beyond unrowed summoned party refused")
    if start_date != int(r["start_date"]):
        return _err("summoned beyond unrowed deadline refused")
    r["summoned_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "summoned")


func settle_condition(id: String,
        summoner: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if summoner != r["summoner"]:
        return _err("unrowed summoner refused")
    return _move(id, "summoned")


func acknowledge(id: String, summoner: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "fortress_adventure_mode_entries":
        return _err("main-menu/mode-choice acknowledgement refused")
    if r["state"] != "summoned":
        return _err("acknowledgement only from summoned, never merely issued")
    if summoner != r["summoner"]:
        return _err("unrowed summoner refused")
    if current_date < int(r["start_date"]):
        return _err("acknowledgement before start refused")
    if current_date >= int(r["start_date"]) \
            + int(r["deadline"]):
        return _err("summoned beyond unrowed deadline refused")
    return _move(id, "acknowledged")


func refuse(id: String, summoner: String,
        excuse_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["issued", "conditional",
            "summoned"].has(r["state"]):
        return _err("refusal only from issued, conditional or summoned")
    if summoner != r["summoner"]:
        return _err("unrowed summoner refused")
    if excuse_rule != r["excuse_rule"]:
        return _err("unrowed excuse rule refused")
    if r["handling"] == "none":
        return _err("refused handling unrowed refused")
    r["summoned_scope"] = 0
    return _move(id, "refused")


func expire(id: String, summoner: String,
        excuse_rule: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["summoned", "conditional",
            "acknowledged"].has(r["state"]):
        return _err("expiry only from summoned, conditional or acknowledged")
    if summoner != r["summoner"]:
        return _err("unrowed summoner refused")
    if excuse_rule != r["excuse_rule"]:
        return _err("summons outcome invented contrary to rows refused: unrowed excuse rule")
    if current_date < int(r["start_date"]) \
            + int(r["deadline"]):
        return _err("summons outcome invented contrary to rows refused: deadline not elapsed")
    return _move(id, "expired")


func excuse(id: String, summoner: String,
        excuse_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["summoned", "conditional",
            "acknowledged"].has(r["state"]):
        return _err("excuse only from summoned, conditional or acknowledged")
    if summoner != r["summoner"]:
        return _err("unrowed summoner refused")
    if excuse_rule != r["excuse_rule"]:
        return _err("unrowed excuse rule refused")
    if r["handling"] == "none":
        return _err("excuse handling unrowed refused")
    r["summoned_scope"] = 0
    return _move(id, "excused")


func void_case(id: String,
        summoner: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["summoned", "conditional",
            "acknowledged"].has(r["state"]):
        return _err("voiding only from a live summons")
    if summoner != r["summoner"]:
        return _err("unrowed summoner refused")
    if r["handling"] == "none":
        return _err("void handling unrowed refused")
    r["summoned_scope"] = 0
    return _move(id, "void")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed summons refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared summons case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["summoned_scope"] \
                != r["summoned_scope"]:
            if r["handling"] != "merged":
                return _err("summons silently shared across differing cases refused")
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
        var summoned := int(r.get("summoned_scope", -1))
        var scope := int(r.get("scope", -1))
        if summoned < 0 or summoned > scope:
            return _err("forged save refused: summons scope invented contrary to rows")
        if r["kind"] != "none" \
                and String(r.get("summoned_party", "")) == "":
            return _err("forged save refused: summoned party invented contrary to rows")
        if state == "no_summons" \
                and r["kind"] != "none":
            return _err("forged save refused: expired/void-as-no-summons")
        if r["kind"] == "none" \
                and state != "no_summons":
            return _err("forged save refused: no-summons-as-live")
        if state in ["summoned", "conditional",
                "acknowledged", "expired"] \
                and summoned < 1:
            return _err("forged save refused: summons never made")
        if state in ["void", "excused",
                "refused"] and summoned != 0:
            return _err("forged save refused: void/excused/refused-as-live")
        if state == "summoned" \
                and r["surface"] \
                == "legends_arena_entries":
            return _err("forged save refused: core-announcement summons")
        if state == "acknowledged" \
                and r["surface"] \
                == "fortress_adventure_mode_entries":
            return _err("forged save refused: main-menu/mode-choice acknowledgement")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["issued", "summoned",
                "conditional", "acknowledged", "refused",
                "expired", "excused", "void"] \
                and not history.has("issued"):
            return _err("forged save refused: summons never issued")
        if state in ["acknowledged"] \
                and not history.has("summoned"):
            return _err("forged save refused: acknowledged never summoned")
        if state == "excused" \
                and not (history.has("summoned") \
                or history.has("conditional") \
                or history.has("acknowledged")):
            return _err("forged save refused: excused never summoned")
        if state in ["summoned", "conditional",
                "acknowledged"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("issued"):
            return _err("forged save refused: void-as-acknowledged/live")
        if r["kind"] != "none" \
                and String(r.get("summoned_party", "")) == "":
            return _err("forged save refused: summoned party invented contrary to rows")
        if state == "no_summons" \
                and (history.has("void") \
                or history.has("expired") \
                or history.has("excused") \
                or history.has("refused")):
            return _err("forged save refused: void/expired/excused/refused returning as no-summons")
        if state == "unsummoned" \
                and (history.has("expired") \
                or history.has("void") \
                or history.has("excused") \
                or history.has("refused")):
            return _err("forged save refused: expired/void/excused/refused returning as merely unsummoned")
    _records = incoming.duplicate(true)
    return _ok("loaded")
