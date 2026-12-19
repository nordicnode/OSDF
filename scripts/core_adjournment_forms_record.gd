extends RefCounted

## Prompt 1.66 sole owner: core adjournment
## and recess forms. Host Prompt 1.65 cited,
## restated none. Template Prompt 70.97 cited,
## never redefined; not landed, so rows are
## interim and report PARTIAL naming 70.97 and
## VERIFY-102-01-F15-1-66-adjournment.
## Registers 140.82/444.79 cited by label
## only. Summons 101, nomination 100,
## registration 99, attestation 98, custody 97,
## waiver 96, ratification 95, delegation 94,
## guarantee 93, commitment 92, consent 91,
## reciprocity 90, reward 89, sanction 88,
## exemption 87, appeal 86, authority 52,
## obligation 53, identity 58, failure 47,
## absence 43, signalling 77, cited by label,
## never restated.
## Genuine 0.47.05 init/interface text
## checked 2026-12-19 names no adjournment
## or recess token at all in announcements,
## d_init, init, interface or world_gen text,
## and no adjourned subject, adjourner,
## beneficiary, trigger, scope, resumption
## condition, duration, display rule or
## recording rule for core surfaces; pause
## binds and suspended-construction
## announcements are not generalised, so no
## classic adjournment rule is claimed. No
## invented classic adjournment behaviour and
## no v50/Steam behaviour claimed. Every
## ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a
## core list displaying resumed adjournment
## for a case whose rowed adjournment was
## void while a second case silently shares
## that adjourner is refused (proposed,
## adjourned, conditional, suspended, recessed
## or resumed display over a void or
## otherwise non-matching rowed adjournment,
## and one adjournment silently shared
## across differing cases unless merged
## handling is rowed); an expired core
## adjournment returning as merely
## unadjourned after save/load where none was
## rowed is refused at definition, display
## and forged reload, and expired is never
## presented no-adjournment or unadjourned
## whether or not such a state was rowed. A
## case adjourned by an unrowed adjourner,
## adjourned for an unrowed beneficiary,
## adjourned beyond unrowed scope or
## duration, or given an adjournment outcome
## invented contrary to rows is refused.
## Unadjourned, proposed, adjourned,
## conditional, suspended, resumed, expired,
## void, recessed and no-adjournment never
## collapse; void is never merely conditional
## or resumed, resumed is never
## never-adjourned, expired is never void or
## recessed, and expired is never
## no-adjournment.

const VERIFY_ROW := "VERIFY-102-01-F15-1-66-adjournment"
const TEMPLATE_OWNER := "70.97"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_game_mode_title_surfaces",
    "embark_continue_flows",
    "pause_speed_states",
    "fortress_adventure_entry_points",
    "core_session_totals"]
const TRANSITIONS := ["unadjourned",
    "adjourned", "resumed"]
const VARIANTS := ["unadjourned", "proposed",
    "adjourned", "conditional", "suspended",
    "resumed", "expired", "void", "recessed",
    "no_adjournment"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["resumed", "re_examined",
    "prioritised", "divided", "merged",
    "recessed", "left_unadjourned", "none"]
const IMPOSSIBLE := {
    "fortress_adventure_entry_points/resumed":
        "no resumed-transition adjournment interim: fortress and adventure entry points stand unadjourned, proposed, adjourned or no-adjournment and no resumed transition is rowed there",
    "core_session_totals/adjourned":
        "no adjourned-transition adjournment interim: core session totals stand unadjourned or no-adjournment and no adjourned transition is rowed there",
}
const LIVE := ["proposed", "adjourned",
    "conditional", "suspended", "recessed"]

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "adjourned subject stated (core session entry, game-mode entry, pause-state figure, speed figure or standing core list as rowed); absence stated in words, interim"
                var adjourner := "adjourner stated (core session list, game-mode selection or core category as rowed), exactly as rowed and never assumed; a case adjourned by an unrowed adjourner is refused; absence stated in words, interim"
                var beneficiary := "adjournment beneficiary stated (active fortress or adventure, core designation or session state as rowed), exactly as rowed and never assumed; a case adjourned for an unrowed beneficiary is refused; absence stated in words, interim"
                var trigger := "adjournment trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "adjournment scope stated exactly as rowed; a case adjourned beyond unrowed scope is refused; absence stated in words, interim"
                var resumption := "resumption condition named in words, never blended or unnamed; resumption only where the rowed condition is met, interim"
                var duration := "adjournment duration named in words, never blended or unnamed; a case adjourned beyond unrowed duration is refused and adjournment binds only within its rowed duration, interim"
                var display := "adjournment display rule stated exactly; resumed adjournment displayed for a case whose rowed adjournment was void is refused, interim"
                var recording := "adjournment recording stated: proposal, adjournment, condition, suspension, recess, resumption, expiry and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unadjourned":
                    subject = "subject unadjourned before any rowed proposal, no adjournment standing and what proceeds unadjourned stated; unadjourned distinct from proposed, adjourned and no-adjournment, interim"
                elif variant == "proposed":
                    trigger = "case proposed only on the rowed adjournment trigger by the rowed adjourner for the rowed beneficiary, adjournment not yet made; proposed distinct from unadjourned and adjourned, interim"
                elif variant == "adjourned":
                    scope = "case adjourned only where the rowed adjourner adjourns for the rowed beneficiary within the rowed scope on a proposed case within the rowed duration; adjourned strictly apart from merely proposed, conditional and suspended, interim"
                elif variant == "conditional":
                    scope = "case conditional only where adjournment is rowed conditional within scope, condition stated; conditional strictly apart from adjourned and void, interim"
                elif variant == "suspended":
                    duration = "case suspended only where an adjourned or conditional case is suspended within its rowed duration; suspended strictly apart from adjourned, recessed and resumed, interim"
                elif variant == "resumed":
                    resumption = "case resumed only where the rowed resumption condition is met on an adjourned, conditional, suspended or recessed case within its rowed duration; resumed strictly apart from adjourned and never presented never-adjourned, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration elapses on a proposed, adjourned, conditional, suspended or recessed case; expired strictly apart from void, recessed and no-adjournment, never presented merely unadjourned, interim"
                elif variant == "void":
                    resumption = "case void only where a live adjournment is voided under the rowed handling, resumed, re-examined, prioritised, divided, merged, recessed or left unadjourned as rowed; void never presented merely conditional, resumed, expired, no-adjournment or unadjourned, whether or not such a state was rowed, interim"
                elif variant == "recessed":
                    duration = "case recessed only where an adjourned or suspended case is recessed within its rowed duration under the rowed handling; recessed strictly apart from suspended, expired, void and no-adjournment, interim"
                elif variant == "no_adjournment":
                    subject = "no adjourned subject at all, stated in words; the surface prints its no-adjournment row explicitly and what proceeds without any adjournment is stated"
                    adjourner = "no adjourner, stated in words"
                    beneficiary = "no adjournment beneficiary, stated in words"
                    trigger = "no adjournment trigger, stated in words"
                    scope = "no adjournment scope, stated in words"
                    resumption = "no resumption condition, stated in words"
                    duration = "no adjournment duration, stated in words"
                    display = "no-adjournment displayed explicitly, never folded into unadjourned, interim"
                    recording = "no-adjournment recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "adjourned_subject": subject,
                    "adjourner": adjourner,
                    "adjournment_beneficiary": beneficiary,
                    "adjournment_trigger": trigger,
                    "adjournment_scope": scope,
                    "resumption_condition": resumption,
                    "adjournment_duration": duration,
                    "adjournment_display_rule": display,
                    "adjournment_recording": recording,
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
        subject: String, adjourner: String,
        beneficiary: String, trigger: String,
        kind: String, scope: int,
        resumption_condition: String,
        duration: int, display_rule: String,
        recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed adjournment kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or duration != 0:
            return _err("no-adjournment scope/duration invented refused")
        if subject != "" or adjourner != "" \
                or beneficiary != "" or trigger != "" \
                or resumption_condition != "":
            return _err("no-adjournment tuple invented refused")
    else:
        if subject == "" or adjourner == "" \
                or beneficiary == "" \
                or trigger == "" \
                or resumption_condition == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full adjournment scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared adjournment scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary adjournment scope 1-100")
        if duration < 1:
            return _err("duration must be rowed positive")
    var state := "no_adjournment" if kind == "none" \
        else "unadjourned"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "adjourner": adjourner,
        "beneficiary": beneficiary,
        "trigger": trigger,
        "kind": kind, "scope": scope,
        "resumption_condition": resumption_condition,
        "duration": duration,
        "display_rule": display_rule,
        "recording": recording,
        "handling": handling,
        "state": state,
        "ever_adjourned": false,
        "shared_with": [],
        "label": LABEL,
        "verify_row": VERIFY_ROW,
        "template_owner": TEMPLATE_OWNER,
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func _rec(id: String) -> Dictionary:
    return _records.get(id, {})


func propose(id: String, adjourner: String,
        beneficiary: String,
        trigger: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty():
        return _err("unknown case refused")
    if r["state"] != "unadjourned":
        return _err("proposal only from unadjourned refused otherwise")
    if adjourner != r["adjourner"]:
        return _err("unrowed adjourner refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["state"] = "proposed"
    return _ok("proposed")


func adjourn(id: String, adjourner: String,
        beneficiary: String, scope_used: int,
        elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty():
        return _err("unknown case refused")
    if r["state"] != "proposed":
        return _err("adjournment only from proposed refused otherwise")
    if adjourner != r["adjourner"]:
        return _err("unrowed adjourner refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if scope_used < 1 or scope_used > int(r["scope"]):
        return _err("beyond rowed scope refused")
    if elapsed < 0 or elapsed > int(r["duration"]):
        return _err("beyond rowed duration refused")
    r["state"] = "conditional" \
        if r["kind"] == "conditional" else "adjourned"
    r["ever_adjourned"] = true
    return _ok(String(r["state"]))


func settle_conditional(id: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or r["state"] != "conditional":
        return _err("settle only from conditional refused otherwise")
    r["state"] = "adjourned"
    return _ok("adjourned")


func suspend(id: String, elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not ["adjourned", "conditional"].has(r["state"]):
        return _err("suspension only from adjourned/conditional refused otherwise")
    if elapsed < 0 or elapsed > int(r["duration"]):
        return _err("beyond rowed duration refused")
    r["state"] = "suspended"
    return _ok("suspended")


func recess(id: String, elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not ["adjourned", "suspended"].has(r["state"]):
        return _err("recess only from adjourned/suspended refused otherwise")
    if elapsed < 0 or elapsed > int(r["duration"]):
        return _err("beyond rowed duration refused")
    r["state"] = "recessed"
    return _ok("recessed")


func resume(id: String, condition: String,
        elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not ["adjourned", "conditional",
            "suspended", "recessed"].has(r["state"]):
        return _err("resumption only from adjourned/conditional/suspended/recessed refused otherwise")
    if condition != r["resumption_condition"]:
        return _err("unrowed resumption condition refused")
    if elapsed < 0 or elapsed > int(r["duration"]):
        return _err("beyond rowed duration refused")
    r["state"] = "resumed"
    return _ok("resumed")


func expire(id: String, elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not LIVE.has(r["state"]):
        return _err("expiry only from a live adjournment refused otherwise")
    if elapsed < int(r["duration"]):
        return _err("early expiry invented contrary to rows refused")
    r["state"] = "expired"
    return _ok("expired")


func void_adjournment(id: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not LIVE.has(r["state"]):
        return _err("voiding only from a live adjournment refused otherwise")
    r["state"] = "void"
    return _ok("void")


func display_as(id: String, shown: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty():
        return _err("unknown case refused")
    if not VARIANTS.has(shown):
        return _err("unrowed display variant refused")
    if shown != r["state"]:
        return _err("display over non-matching rowed adjournment refused: %s shown over %s" % [shown, r["state"]])
    return _ok(shown)


func share_with(id: String,
        other_id: String) -> Dictionary:
    var r := _rec(id)
    var o := _rec(other_id)
    if r.is_empty() or o.is_empty() or id == other_id:
        return _err("unknown or same case refused")
    if r["handling"] != "merged" \
            and o["handling"] != "merged":
        return _err("silently shared adjournment refused unless merged handling is rowed")
    if r["adjourner"] != o["adjourner"]:
        return _err("shared adjournment across differing adjourners refused")
    var shared: Array = r["shared_with"]
    if not shared.has(other_id):
        shared.append(other_id)
    return _ok(String(r["state"]))


func save_record(id: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty():
        return {}
    return r.duplicate(true)


func load_record(saved: Dictionary) -> Dictionary:
    var id := String(saved.get("id", ""))
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(String(saved.get("surface", ""))):
        return _err("unrowed surface refused")
    if not KINDS.has(String(saved.get("kind", ""))):
        return _err("unrowed adjournment kind refused")
    if not HANDLINGS.has(String(saved.get("handling", ""))):
        return _err("unrowed handling refused")
    var state := String(saved.get("state", ""))
    if not VARIANTS.has(state):
        return _err("unrowed variant refused")
    if String(saved.get("verify_row", "")) != VERIFY_ROW:
        return _err("verify row mismatch refused")
    if String(saved.get("template_owner", "")) != TEMPLATE_OWNER:
        return _err("template owner mismatch refused")
    var kind := String(saved["kind"])
    if kind == "none":
        if state != "no_adjournment":
            return _err("no-adjournment carrying a state refused")
        if int(saved.get("scope", -1)) != 0 \
                or int(saved.get("duration", -1)) != 0 \
                or String(saved.get("subject", "")) != "" \
                or String(saved.get("adjourner", "")) != "":
            return _err("no-adjournment carrying tuple refused")
    else:
        if state == "no_adjournment":
            return _err("rowed adjournment as no-adjournment refused")
        if String(saved.get("subject", "")) == "" \
                or String(saved.get("adjourner", "")) == "" \
                or String(saved.get("beneficiary", "")) == "" \
                or String(saved.get("trigger", "")) == "" \
                or String(saved.get("resumption_condition", "")) == "":
            return _err("unrowed tuple field refused")
        if int(saved.get("scope", 0)) < 1 \
                or int(saved.get("scope", 0)) > 100 \
                or int(saved.get("duration", 0)) < 1:
            return _err("invented scope/duration refused")
    if state == "unadjourned" \
            and bool(saved.get("ever_adjourned", false)):
        return _err("expired/resumed adjournment as merely unadjourned refused")
    if state in ["adjourned", "conditional",
            "suspended", "resumed", "recessed"] \
            and not bool(saved.get("ever_adjourned", false)):
        return _err("adjourned state never adjourned refused")
    _records[id] = saved.duplicate(true)
    return _ok(state)
