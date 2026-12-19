extends RefCounted

## Prompt 1.53 sole owner: core reward forms.
## Host Prompt 1.52 cited, restated none. Template
## Prompt 70.84 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.84 and VERIFY-89-01-F15-1-53-reward.
## Registers 140.69/444.66 cited by label only.
## Sanction (88), exemption (87), appeal (86),
## authority (52), obligation (53), identity (58),
## failure (47), absence (43), signalling (77),
## cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no reward, incentive,
## forfeiture, nomination or decline token in
## announcements, d_init, init, interface or
## world_gen text; REWARD appears only as a
## language word in raw language files, not
## generalised. It names no rewarded subject,
## rewarding authority, reward trigger, reward
## kind, amount or value, reward timing,
## forfeiture rule, reward display rule or reward
## recording rule for core surfaces, so no classic
## reward rule is claimed. No invented classic
## reward behaviour and no v50/Steam behaviour is
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying a live reward for a case whose
## rowed reward was forfeited while a second case
## silently shares that payment is refused
## (nominated, rewarded, paid or deferred display
## over a forfeited or otherwise non-matching
## rowed reward, and one payment silently shared
## across differing cases unless merged handling
## is rowed); a declined core reward returning as
## merely no-reward after save/load where none was
## rowed is refused at definition, display and
## forged reload, and declined is never presented
## no-reward or unrewarded whether or not such a
## state was rowed. A case rewarded by an unrowed
## authority, accepted beyond an unrowed trigger,
## or given an amount outcome invented contrary to
## rows is refused. Unrewarded, nominated,
## rewarded, paid, deferred, forfeited, revoked,
## declined and no-reward never collapse;
## forfeited is never merely deferred and declined
## is never no-reward.

const VERIFY_ROW := "VERIFY-89-01-F15-1-53-reward"
const TEMPLATE_OWNER := "70.84"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_entries",
    "embark_worldgen_choices", "fortress_mode_entry",
    "adventure_legends_mode_entries",
    "core_settings_confirmation_prompts"]
const TRANSITIONS := ["unrewarded", "rewarded",
    "forfeiture"]
const VARIANTS := ["unrewarded", "nominated",
    "rewarded", "paid", "deferred", "forfeited",
    "revoked", "declined", "no_reward"]
const KINDS := ["fixed", "scaled", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "released", "left_unrewarded", "none"]
const IMPOSSIBLE := {
    "title_main_menu_entries/forfeiture":
        "no forfeiture title/main-menu reward interim: title and main-menu entries stand unrewarded, nominated, rewarded, paid, deferred, revoked or declined and no forfeiture trigger is rowed there",
    "core_settings_confirmation_prompts/rewarded":
        "no rewarded core-settings/confirmation reward interim: core settings and confirmation prompts stand unrewarded or no-reward and no rewarded transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "rewarded subject stated (mode entry, menu choice, world entry, confirmation prompt or core setting as rowed); absence stated in words, interim"
                var authority := "rewarding authority stated (rewarding mode designation, menu category, world state or confirmation state as rowed), exactly as rowed and never assumed; a case rewarded by an unrowed authority is refused; absence stated in words, interim"
                var trigger := "reward trigger named in words, never blended or unnamed; a case accepted beyond an unrowed trigger is refused; absence stated in words, interim"
                var kind := "reward kind named in words, never a blended or unnamed kind; absence stated in words, interim"
                var amount := "amount or value stated exactly as rowed; an amount outcome invented contrary to rows is refused; absence stated in words, interim"
                var timing := "reward timing named in words, never blended or unnamed, and paid presentation only where rowed; absence stated in words, interim"
                var forfeiture := "forfeiture rule stated exactly as rowed, whether the rewarded case is paid in full, paid in part, held, narrowed, released or left standing; absence stated in words, interim"
                var display := "reward display rule stated exactly; a live reward displayed for a case whose rowed reward was forfeited is refused, interim"
                var recording := "reward recording stated: nomination, grant, payment, deferral, forfeiture, revocation and decline recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unrewarded":
                    subject = "subject unrewarded before any rowed nomination, no reward standing; unrewarded distinct from nominated, rewarded and no-reward, interim"
                elif variant == "nominated":
                    trigger = "case nominated only on the rowed reward trigger by the rowed authority, reward not yet granted; nominated distinct from unrewarded and rewarded, interim"
                elif variant == "rewarded":
                    amount = "case rewarded only where the rowed authority grants the rowed amount or value on a nominated case; rewarded strictly apart from nominated, paid and unrewarded, interim"
                elif variant == "paid":
                    timing = "case paid only where the rowed timing pays the granted amount in full; paid strictly apart from merely rewarded and deferred, interim"
                elif variant == "deferred":
                    timing = "case deferred only where the rowed timing defers payment of a rewarded case, remainder stated; deferred strictly apart from paid and forfeited, interim"
                elif variant == "forfeited":
                    forfeiture = "case forfeited only where the rowed forfeiture rule fires on a rewarded or deferred case; forfeited never presented merely deferred, revoked or no-reward, interim"
                elif variant == "revoked":
                    forfeiture = "case revoked only where the rowed authority revokes a nominated, rewarded or deferred case under the rowed handling, held, re-examined, prioritised, divided, merged, released or left unrewarded as rowed; revoked strictly apart from forfeited and declined, interim"
                elif variant == "declined":
                    trigger = "case declined only where the rowed authority declines a nominated case under the rowed handling; declined never presented no-reward or unrewarded, whether or not such a state was rowed, interim"
                elif variant == "no_reward":
                    subject = "no rewarded subject at all, stated in words; the surface prints its no-reward row explicitly"
                    authority = "no rewarding authority, stated in words"
                    trigger = "no reward trigger, stated in words"
                    kind = "no reward kind, stated in words"
                    amount = "no amount or value, stated in words"
                    timing = "no reward timing, stated in words"
                    forfeiture = "no forfeiture rule, stated in words"
                    display = "no-reward displayed explicitly, never folded into unrewarded, interim"
                    recording = "no-reward recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "rewarded_subject": subject,
                    "rewarding_authority": authority,
                    "reward_trigger": trigger,
                    "reward_kind": kind,
                    "amount_or_value": amount,
                    "reward_timing": timing,
                    "forfeiture_rule": forfeiture,
                    "reward_display_rule": display,
                    "reward_recording": recording,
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
        subject: String, authority: String,
        trigger: String, kind: String, amount: int,
        timing: String, forfeiture_rule: String,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed reward kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if amount != 0:
            return _err("no-reward amount invented refused")
    else:
        if subject == "" or authority == "" \
                or trigger == "" or timing == "" \
                or forfeiture_rule == "" \
                or display_rule == "" or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "fixed" and amount != 100:
            return _err("fixed amount must be exactly 100")
        if (kind == "scaled" or kind == "shared") \
                and (amount < 1 or amount > 99):
            return _err("scaled/shared amount 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (amount < 1 or amount > 100):
            return _err("conditional/temporary amount 1-100")
    var state := "no_reward" if kind == "none" \
        else "unrewarded"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "authority": authority,
        "trigger": trigger, "kind": kind,
        "amount": amount, "timing": timing,
        "forfeiture_rule": forfeiture_rule,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "granted": 0, "paid_amount": 0,
        "history": [state],
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func remainder_of(id: String) -> int:
    if not _records.has(id):
        return -1
    var r: Dictionary = _records[id]
    return int(r["granted"]) - int(r["paid_amount"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func nominate(id: String, authority: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unrewarded" \
            and r["state"] != "declined":
        return _err("nomination only from unrewarded or declined re-examination")
    if authority != r["authority"]:
        return _err("unrowed authority refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    return _move(id, "nominated")


func grant(id: String, authority: String,
        trigger: String, amount: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "core_settings_confirmation_prompts":
        return _err("core-settings/confirmation reward refused")
    if r["state"] != "nominated":
        return _err("grant only from nominated")
    if authority != r["authority"]:
        return _err("unrowed authority refused")
    if trigger != r["trigger"]:
        return _err("accepted beyond unrowed trigger refused")
    if amount < 1 or amount > int(r["amount"]):
        return _err("amount invented contrary to rows refused")
    r["granted"] = amount
    return _move(id, "rewarded")


func pay(id: String, amount: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "rewarded" \
            and r["state"] != "deferred":
        return _err("payment only from rewarded or deferred")
    if amount < 1 or int(r["paid_amount"]) + amount \
            > int(r["granted"]):
        return _err("payment beyond granted amount refused")
    r["paid_amount"] = int(r["paid_amount"]) + amount
    if int(r["paid_amount"]) == int(r["granted"]):
        return _move(id, "paid")
    return _move(id, "deferred")


func defer(id: String, timing: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "rewarded":
        return _err("deferral only from rewarded")
    if timing != r["timing"]:
        return _err("unrowed timing refused")
    return _move(id, "deferred")


func forfeit(id: String, rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "title_main_menu_entries":
        return _err("title/main-menu forfeiture refused")
    if r["state"] != "rewarded" \
            and r["state"] != "deferred":
        return _err("forfeiture only from rewarded or deferred")
    if rule != r["forfeiture_rule"]:
        return _err("unrowed forfeiture rule refused")
    return _move(id, "forfeited")


func revoke(id: String, authority: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["nominated", "rewarded", "deferred"].has(r["state"]):
        return _err("revocation only from a live reward")
    if authority != r["authority"]:
        return _err("unrowed authority refused")
    if r["handling"] == "none":
        return _err("revocation handling unrowed refused")
    return _move(id, "revoked")


func decline(id: String, authority: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "nominated":
        return _err("decline only from nominated")
    if authority != r["authority"]:
        return _err("unrowed authority refused")
    if r["handling"] == "none":
        return _err("decline handling unrowed refused")
    return _move(id, "declined")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed reward refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared payment case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["granted"] != r["granted"]:
            if r["handling"] != "merged":
                return _err("payment silently shared across differing cases refused")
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
        var granted := int(r.get("granted", -1))
        var paid_amount := int(r.get("paid_amount", -1))
        var amount := int(r.get("amount", -1))
        if granted < 0 or paid_amount < 0 \
                or paid_amount > granted \
                or granted > amount:
            return _err("forged save refused: amount invented contrary to rows")
        if state == "no_reward" and r["kind"] != "none":
            return _err("forged save refused: declined-as-no-reward")
        if r["kind"] == "none" and state != "no_reward":
            return _err("forged save refused: no-reward-as-live")
        if state in ["rewarded", "paid", "deferred",
                "forfeited"] and granted < 1:
            return _err("forged save refused: live reward never granted")
        if state == "paid" and paid_amount != granted:
            return _err("forged save refused: deferred-as-paid")
        if state == "deferred" \
                and paid_amount == granted and granted > 0:
            return _err("forged save refused: paid-as-deferred")
        if state == "nominated" and granted != 0:
            return _err("forged save refused: rewarded-as-nominated")
        if state == "forfeited" \
                and r["surface"] == "title_main_menu_entries":
            return _err("forged save refused: title forfeiture")
        if state in ["rewarded", "paid", "deferred"] \
                and r["surface"] == "core_settings_confirmation_prompts":
            return _err("forged save refused: core-settings reward")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["rewarded", "paid", "deferred",
                "forfeited", "revoked"] \
                and not history.has("nominated"):
            return _err("forged save refused: reward never nominated")
        if state in ["paid", "deferred", "forfeited"] \
                and not history.has("rewarded"):
            return _err("forged save refused: payment/forfeiture never rewarded")
        if state == "declined" \
                and not history.has("nominated"):
            return _err("forged save refused: decline never nominated")
        if state == "no_reward" \
                and history.has("declined"):
            return _err("forged save refused: declined returning as no-reward")
    _records = incoming.duplicate(true)
    return _ok("loaded")
