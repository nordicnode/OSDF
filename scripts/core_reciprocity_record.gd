extends RefCounted

## Prompt 1.54 sole owner: core reciprocity forms.
## Host Prompt 1.53 cited, restated none. Template
## Prompt 70.85 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.85 and VERIFY-90-01-F15-1-54-reciprocity.
## Registers 140.70/444.67 cited by label only.
## Reward (89), sanction (88), exemption (87),
## authority (52), obligation (53), failure (47),
## absence (43), signalling (77), cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no reciprocity, mutuality,
## counterpart, imbalance or waiver token in
## announcements, d_init, init, interface or
## world_gen text; CAN_BE_MUTUAL appears only as
## a creature-interaction raw token, not
## generalised. It names no reciprocated subject,
## counterpart, reciprocal trigger, return kind,
## return amount or value, return timing,
## imbalance tolerance, reciprocity display rule
## or reciprocity recording rule for core
## surfaces, so no classic reciprocity rule is
## claimed. No invented classic reciprocity
## behaviour and no v50/Steam behaviour is
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying a settled return for a case
## whose rowed return was imbalanced while a
## second case silently shares that return is
## refused (offered, accepted, reciprocated or
## deferred display over an imbalanced or
## otherwise non-matching rowed return, and one
## return silently shared across differing cases
## unless merged handling is rowed); a refused
## core return returning as merely no-reciprocity
## after save/load where none was rowed is
## refused at definition, display and forged
## reload, and refused is never presented
## no-reciprocity or unreciprocated whether or
## not such a state was rowed. A case
## reciprocated by an unrowed counterpart,
## accepted beyond an unrowed trigger, or given
## a return amount outcome invented contrary to
## rows is refused. Unreciprocated, offered,
## accepted, reciprocated, imbalanced, deferred,
## refused, waived and no-reciprocity never
## collapse; imbalanced is never merely deferred
## and refused is never no-reciprocity.

const VERIFY_ROW := "VERIFY-90-01-F15-1-54-reciprocity"
const TEMPLATE_OWNER := "70.85"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_rows",
    "embark_site_selection_lists",
    "mode_selection_prompts", "save_load_lists",
    "quit_abandon_confirmations"]
const TRANSITIONS := ["unreciprocated",
    "reciprocated", "imbalance"]
const VARIANTS := ["unreciprocated", "offered",
    "accepted", "reciprocated", "imbalanced",
    "deferred", "refused", "waived",
    "no_reciprocity"]
const KINDS := ["full", "scaled", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "released", "left_unreciprocated", "none"]
const IMPOSSIBLE := {
    "title_main_menu_rows/imbalance":
        "no imbalance title/main-menu reciprocity interim: title and main-menu rows stand unreciprocated, offered, accepted, reciprocated, deferred, refused or waived and no imbalance trigger is rowed there",
    "quit_abandon_confirmations/reciprocated":
        "no reciprocated quit/abandon reciprocity interim: quit and abandon confirmations stand unreciprocated or no-reciprocity and no reciprocated transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "reciprocated subject stated (individual menu entry, embark party, selected site, save entry or mode state as rowed); absence stated in words, interim"
                var counterpart := "counterpart stated (counterpart entry, paired selection, site designation, save designation or mode category as rowed), exactly as rowed and never assumed; a case reciprocated by an unrowed counterpart is refused; absence stated in words, interim"
                var trigger := "reciprocal trigger named in words, never blended or unnamed; a case accepted beyond an unrowed trigger is refused; absence stated in words, interim"
                var kind := "return kind named in words, never a blended or unnamed kind; absence stated in words, interim"
                var amount := "return amount or value stated exactly as rowed; a return amount outcome invented contrary to rows is refused; absence stated in words, interim"
                var timing := "return timing named in words, never blended or unnamed, and settled presentation only where rowed; absence stated in words, interim"
                var tolerance := "imbalance tolerance stated exactly as rowed, whether the reciprocated case is restored, narrowed, released or left standing; absence stated in words, interim"
                var display := "reciprocity display rule stated exactly; a settled return displayed for a case whose rowed return was imbalanced is refused, interim"
                var recording := "reciprocity recording stated: offer, acceptance, return, imbalance, deferral, refusal and waiver recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unreciprocated":
                    subject = "subject unreciprocated before any rowed offer, no return standing; unreciprocated distinct from offered, reciprocated and no-reciprocity, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed reciprocal trigger by the rowed counterpart, return not yet accepted; offered distinct from unreciprocated and accepted, interim"
                elif variant == "accepted":
                    amount = "case accepted only where the rowed counterpart accepts the rowed return amount or value on an offered case; accepted strictly apart from offered, reciprocated and unreciprocated, interim"
                elif variant == "reciprocated":
                    timing = "case reciprocated only where the rowed timing returns within the rowed imbalance tolerance in full; reciprocated strictly apart from merely accepted and imbalanced, interim"
                elif variant == "imbalanced":
                    tolerance = "case imbalanced only where a return falls short beyond the rowed imbalance tolerance, shortfall stated; imbalanced strictly apart from deferred and reciprocated, never presented merely deferred, interim"
                elif variant == "deferred":
                    timing = "case deferred only where the rowed timing defers return of an accepted case, remainder stated; deferred strictly apart from reciprocated and imbalanced, interim"
                elif variant == "refused":
                    trigger = "case refused only where the rowed counterpart refuses an offered or accepted case under the rowed handling, held, re-examined, prioritised, divided, merged, released or left unreciprocated as rowed; refused never presented no-reciprocity, unreciprocated or never-offered, whether or not such a state was rowed, interim"
                elif variant == "waived":
                    tolerance = "case waived only where the rowed counterpart waives the return under the rowed handling; waived strictly apart from refused and no-reciprocity, interim"
                elif variant == "no_reciprocity":
                    subject = "no reciprocated subject at all, stated in words; the surface prints its no-reciprocity row explicitly"
                    counterpart = "no counterpart, stated in words"
                    trigger = "no reciprocal trigger, stated in words"
                    kind = "no return kind, stated in words"
                    amount = "no return amount or value, stated in words"
                    timing = "no return timing, stated in words"
                    tolerance = "no imbalance tolerance, stated in words"
                    display = "no-reciprocity displayed explicitly, never folded into unreciprocated, interim"
                    recording = "no-reciprocity recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "reciprocated_subject": subject,
                    "counterpart": counterpart,
                    "reciprocal_trigger": trigger,
                    "return_kind": kind,
                    "return_amount_or_value": amount,
                    "return_timing": timing,
                    "imbalance_tolerance": tolerance,
                    "reciprocity_display_rule": display,
                    "reciprocity_recording": recording,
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
        subject: String, counterpart: String,
        trigger: String, kind: String, amount: int,
        timing: String, tolerance: int,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed return kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if amount != 0 or tolerance != 0:
            return _err("no-reciprocity amount/tolerance invented refused")
    else:
        if subject == "" or counterpart == "" \
                or trigger == "" or timing == "" \
                or display_rule == "" or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and amount != 100:
            return _err("full return amount must be exactly 100")
        if (kind == "scaled" or kind == "shared") \
                and (amount < 1 or amount > 99):
            return _err("scaled/shared return amount 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (amount < 1 or amount > 100):
            return _err("conditional/temporary return amount 1-100")
        if tolerance < 0 or tolerance >= amount:
            return _err("imbalance tolerance must be 0 to amount-1")
    var state := "no_reciprocity" if kind == "none" \
        else "unreciprocated"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "counterpart": counterpart,
        "trigger": trigger, "kind": kind,
        "amount": amount, "timing": timing,
        "tolerance": tolerance,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "returned": 0,
        "history": [state],
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func shortfall_of(id: String) -> int:
    if not _records.has(id):
        return -1
    var r: Dictionary = _records[id]
    return int(r["amount"]) - int(r["returned"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func offer(id: String, counterpart: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unreciprocated" \
            and r["state"] != "refused":
        return _err("offer only from unreciprocated or refused re-examination")
    if counterpart != r["counterpart"]:
        return _err("unrowed counterpart refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    return _move(id, "offered")


func accept(id: String, counterpart: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "offered":
        return _err("acceptance only from offered")
    if counterpart != r["counterpart"]:
        return _err("unrowed counterpart refused")
    if trigger != r["trigger"]:
        return _err("accepted beyond unrowed trigger refused")
    return _move(id, "accepted")


func return_case(id: String, counterpart: String,
        trigger: String, amount: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "quit_abandon_confirmations":
        return _err("quit/abandon reciprocity refused")
    if not ["accepted", "deferred",
            "imbalanced"].has(r["state"]):
        return _err("return only from accepted, deferred or imbalanced")
    if counterpart != r["counterpart"]:
        return _err("unrowed counterpart refused")
    if trigger != r["trigger"]:
        return _err("accepted beyond unrowed trigger refused")
    if amount < 1 or int(r["returned"]) + amount \
            > int(r["amount"]):
        return _err("return amount invented contrary to rows refused")
    r["returned"] = int(r["returned"]) + amount
    if shortfall_of(id) <= int(r["tolerance"]):
        return _move(id, "reciprocated")
    if r["surface"] == "title_main_menu_rows":
        r["returned"] = int(r["returned"]) - amount
        return _err("title/main-menu imbalance refused")
    return _move(id, "imbalanced")


func defer(id: String, timing: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "accepted":
        return _err("deferral only from accepted")
    if timing != r["timing"]:
        return _err("unrowed timing refused")
    return _move(id, "deferred")


func refuse(id: String, counterpart: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "offered" \
            and r["state"] != "accepted":
        return _err("refusal only from offered or accepted")
    if counterpart != r["counterpart"]:
        return _err("unrowed counterpart refused")
    if r["handling"] == "none":
        return _err("refusal handling unrowed refused")
    return _move(id, "refused")


func waive(id: String, counterpart: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["offered", "accepted", "deferred",
            "imbalanced"].has(r["state"]):
        return _err("waiver only from a live return")
    if counterpart != r["counterpart"]:
        return _err("unrowed counterpart refused")
    if r["handling"] == "none":
        return _err("waiver handling unrowed refused")
    return _move(id, "waived")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed return refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared return case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["returned"] != r["returned"]:
            if r["handling"] != "merged":
                return _err("return silently shared across differing cases refused")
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
        var returned := int(r.get("returned", -1))
        var amount := int(r.get("amount", -1))
        var tolerance := int(r.get("tolerance", -1))
        if returned < 0 or returned > amount \
                or tolerance < 0:
            return _err("forged save refused: return amount invented contrary to rows")
        if state == "no_reciprocity" and r["kind"] != "none":
            return _err("forged save refused: refused-as-no-reciprocity")
        if r["kind"] == "none" and state != "no_reciprocity":
            return _err("forged save refused: no-reciprocity-as-live")
        if state == "reciprocated" \
                and amount - returned > tolerance:
            return _err("forged save refused: imbalanced-as-settled")
        if state == "imbalanced" \
                and amount - returned <= tolerance:
            return _err("forged save refused: settled-as-imbalanced")
        if state in ["offered", "accepted"] \
                and returned != 0:
            return _err("forged save refused: returned-as-merely-accepted")
        if state == "imbalanced" \
                and r["surface"] == "title_main_menu_rows":
            return _err("forged save refused: title imbalance")
        if state == "reciprocated" \
                and r["surface"] == "quit_abandon_confirmations":
            return _err("forged save refused: quit reciprocity")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["accepted", "reciprocated",
                "imbalanced", "deferred", "refused",
                "waived"] and not history.has("offered"):
            return _err("forged save refused: return never offered")
        if state in ["reciprocated", "imbalanced",
                "deferred"] \
                and not history.has("accepted"):
            return _err("forged save refused: return never accepted")
        if state == "no_reciprocity" \
                and history.has("refused"):
            return _err("forged save refused: refused returning as no-reciprocity")
    _records = incoming.duplicate(true)
    return _ok("loaded")
