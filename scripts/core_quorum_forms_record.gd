extends RefCounted

## Prompt 1.67 sole owner: core quorum and
## attendance-threshold forms. Host Prompt
## 1.66 cited, restated none. Template Prompt
## 70.98 cited, never redefined; not landed,
## so rows are interim and report PARTIAL
## naming 70.98 and
## VERIFY-103-01-F15-1-67-quorum.
## Registers 140.83/444.80 cited by label
## only. Adjournment 102, summons 101,
## nomination 100, registration 99,
## attestation 98, custody 97, waiver 96,
## ratification 95, delegation 94,
## guarantee 93, commitment 92, consent 91,
## reciprocity 90, reward 89, sanction 88,
## exemption 87, appeal 86, authority 52,
## obligation 53, identity 58, failure 47,
## absence 43, signalling 77, cited by label,
## never restated.
## Genuine 0.47.05 init/interface text
## checked 2026-12-19 names no quorum,
## attendance, majority or threshold token at
## all in announcements, d_init, init,
## interface or world_gen text, and no quorum
## subject, quorum counter, beneficiary,
## trigger, scope, threshold, duration,
## display rule or recording rule for core
## surfaces, so no classic quorum rule is
## claimed. No invented classic quorum
## behaviour and no v50/Steam behaviour
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a
## core list displaying a quorate case whose
## rowed quorum was void while a second case
## silently shares that quorum counter is
## refused (proposed, quorate, conditional,
## suspended, lapsed or recessed display over
## a void or otherwise non-matching rowed
## quorum, and one quorum silently shared
## across differing cases unless merged
## handling is rowed); an expired core quorum
## returning as merely unquorate after
## save/load where none was rowed is refused
## at definition, display and forged reload,
## and expired is never presented no-quorum
## or unquorate whether or not such a state
## was rowed. A case counted quorate by an
## unrowed quorum counter, counted for an
## unrowed beneficiary, counted below its
## rowed threshold, quorate beyond unrowed
## scope, threshold or duration, or given a
## quorum outcome invented contrary to rows
## is refused.
## Unquorate, proposed, quorate, conditional,
## suspended, lapsed, expired, void,
## recessed and no-quorum never collapse;
## void is never merely conditional, lapsed
## is never never-quorate, expired is never
## void or recessed, and no-quorum is never
## unquorate.

const VERIFY_ROW := "VERIFY-103-01-F15-1-67-quorum"
const TEMPLATE_OWNER := "70.98"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu",
    "mode_selection", "embark_setup",
    "save_list", "core_option_startup_state"]
const TRANSITIONS := ["unquorate",
    "quorate", "lapsed"]
const VARIANTS := ["unquorate", "proposed",
    "quorate", "conditional", "suspended",
    "lapsed", "expired", "void", "recessed",
    "no_quorum"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["counted", "re_examined",
    "prioritised", "divided", "merged",
    "recessed", "left_unquorate", "none"]
const IMPOSSIBLE := {
    "save_list/lapsed":
        "no lapsed-transition quorum interim: the save list stands unquorate, proposed, quorate or no-quorum and no lapsed transition is rowed there",
    "core_option_startup_state/quorate":
        "no quorate-transition quorum interim: core option and startup state stand unquorate or no-quorum and no quorate transition is rowed there",
}
const LIVE := ["proposed", "quorate",
    "conditional", "suspended", "lapsed",
    "recessed"]

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "quorum subject stated (menu entry, mode entry, embark figure, save figure or standing core list as rowed); absence stated in words, interim"
                var counter := "quorum counter stated (menu designation, mode state or save category as rowed), exactly as rowed and never assumed; a case counted by an unrowed quorum counter is refused; absence stated in words, interim"
                var beneficiary := "quorum beneficiary stated (original entry, core designation or mode state as rowed), exactly as rowed and never assumed; a case counted for an unrowed beneficiary is refused; absence stated in words, interim"
                var trigger := "quorum trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "quorum scope stated exactly as rowed; a case quorate beyond unrowed scope is refused and a quorate count binds only the rowed case within its rowed scope, interim"
                var threshold := "quorum threshold named in words, never blended or unnamed; a case counted below its rowed threshold or beyond unrowed threshold is refused, interim"
                var duration := "quorum duration named in words, never blended or unnamed; a case quorate beyond unrowed duration is refused and quorum binds only within its rowed duration, interim"
                var display := "quorum display rule stated exactly; a quorate case displayed whose rowed quorum was void is refused, interim"
                var recording := "quorum recording stated: proposal, count, condition, suspension, lapse, recess, expiry and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unquorate":
                    subject = "subject unquorate before any rowed proposal, no quorum standing and what proceeds without a quorum stated; unquorate distinct from proposed, quorate and no-quorum, interim"
                elif variant == "proposed":
                    trigger = "case proposed only on the rowed quorum trigger by the rowed quorum counter for the rowed beneficiary, count not yet made; proposed distinct from unquorate and quorate, interim"
                elif variant == "quorate":
                    threshold = "case quorate only where the rowed quorum counter counts at or above the rowed threshold for the rowed beneficiary within the rowed scope and duration on a proposed case; quorate strictly apart from merely proposed, conditional and unquorate, interim"
                elif variant == "conditional":
                    scope = "case conditional only where quorum is rowed conditional within scope, condition stated; conditional strictly apart from quorate and void, interim"
                elif variant == "suspended":
                    duration = "case suspended only where a quorate or conditional case is suspended within its rowed duration; suspended strictly apart from quorate, recessed and lapsed, interim"
                elif variant == "lapsed":
                    threshold = "case lapsed only where attendance falls below the rowed threshold on a quorate, conditional, suspended or recessed case within its rowed duration; lapsed strictly apart from suspended, expired and void, never presented never-quorate, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration elapses on a proposed, quorate, conditional, suspended, lapsed or recessed case; expired strictly apart from void, recessed and no-quorum, never presented merely unquorate, interim"
                elif variant == "void":
                    threshold = "case void only where a live quorum is voided under the rowed handling, counted, re-examined, prioritised, divided, merged, recessed or left unquorate as rowed; void never presented merely conditional, quorate, expired, no-quorum or unquorate, whether or not such a state was rowed, interim"
                elif variant == "recessed":
                    duration = "case recessed only where a quorate or suspended case is recessed within its rowed duration under the rowed handling, its count differing from a full quorum only as rowed in scope, threshold or duration; recessed strictly apart from suspended, expired, void and no-quorum, interim"
                elif variant == "no_quorum":
                    subject = "no quorum subject at all, stated in words; the surface prints its no-quorum row explicitly and what proceeds without any quorum is stated"
                    counter = "no quorum counter, stated in words"
                    beneficiary = "no quorum beneficiary, stated in words"
                    trigger = "no quorum trigger, stated in words"
                    scope = "no quorum scope, stated in words"
                    threshold = "no quorum threshold, stated in words"
                    duration = "no quorum duration, stated in words"
                    display = "no-quorum displayed explicitly, never folded into unquorate, interim"
                    recording = "no-quorum recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "quorum_subject": subject,
                    "quorum_counter": counter,
                    "quorum_beneficiary": beneficiary,
                    "quorum_trigger": trigger,
                    "quorum_scope": scope,
                    "quorum_threshold": threshold,
                    "quorum_duration": duration,
                    "quorum_display_rule": display,
                    "quorum_recording": recording,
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
        subject: String, counter: String,
        beneficiary: String, trigger: String,
        kind: String, scope: int,
        threshold: int, duration: int,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed quorum kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or threshold != 0 \
                or duration != 0:
            return _err("no-quorum scope/threshold/duration invented refused")
        if subject != "" or counter != "" \
                or beneficiary != "" or trigger != "":
            return _err("no-quorum tuple invented refused")
    else:
        if subject == "" or counter == "" \
                or beneficiary == "" \
                or trigger == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full quorum scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared quorum scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary quorum scope 1-100")
        if threshold < 1 or threshold > 1000:
            return _err("threshold must be rowed 1-1000")
        if duration < 1:
            return _err("duration must be rowed positive")
    var state := "no_quorum" if kind == "none" \
        else "unquorate"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "counter": counter,
        "beneficiary": beneficiary,
        "trigger": trigger,
        "kind": kind, "scope": scope,
        "threshold": threshold,
        "duration": duration,
        "display_rule": display_rule,
        "recording": recording,
        "handling": handling,
        "state": state,
        "ever_quorate": false,
        "present": 0,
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


func propose(id: String, counter: String,
        beneficiary: String,
        trigger: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty():
        return _err("unknown case refused")
    if r["state"] != "unquorate":
        return _err("proposal only from unquorate refused otherwise")
    if counter != r["counter"]:
        return _err("unrowed quorum counter refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["state"] = "proposed"
    return _ok("proposed")


func count_quorum(id: String, counter: String,
        beneficiary: String, present: int,
        scope_used: int,
        elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty():
        return _err("unknown case refused")
    if r["state"] != "proposed":
        return _err("count only from proposed refused otherwise")
    if counter != r["counter"]:
        return _err("unrowed quorum counter refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if present < int(r["threshold"]):
        return _err("below rowed threshold refused")
    if scope_used < 1 or scope_used > int(r["scope"]):
        return _err("beyond rowed scope refused")
    if elapsed < 0 or elapsed > int(r["duration"]):
        return _err("beyond rowed duration refused")
    r["state"] = "conditional" \
        if r["kind"] == "conditional" else "quorate"
    r["ever_quorate"] = true
    r["present"] = present
    return _ok(String(r["state"]))


func settle_conditional(id: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or r["state"] != "conditional":
        return _err("settle only from conditional refused otherwise")
    r["state"] = "quorate"
    return _ok("quorate")


func suspend(id: String, elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not ["quorate", "conditional"].has(r["state"]):
        return _err("suspension only from quorate/conditional refused otherwise")
    if elapsed < 0 or elapsed > int(r["duration"]):
        return _err("beyond rowed duration refused")
    r["state"] = "suspended"
    return _ok("suspended")


func recess(id: String, elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not ["quorate", "suspended"].has(r["state"]):
        return _err("recess only from quorate/suspended refused otherwise")
    if elapsed < 0 or elapsed > int(r["duration"]):
        return _err("beyond rowed duration refused")
    r["state"] = "recessed"
    return _ok("recessed")


func lapse(id: String, present: int,
        elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not ["quorate", "conditional",
            "suspended", "recessed"].has(r["state"]):
        return _err("lapsing only from quorate/conditional/suspended/recessed refused otherwise")
    if present >= int(r["threshold"]):
        return _err("lapse at or above rowed threshold invented contrary to rows refused")
    if elapsed < 0 or elapsed > int(r["duration"]):
        return _err("beyond rowed duration refused")
    r["state"] = "lapsed"
    r["present"] = present
    return _ok("lapsed")


func expire(id: String, elapsed: int) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not LIVE.has(r["state"]):
        return _err("expiry only from a live quorum refused otherwise")
    if elapsed < int(r["duration"]):
        return _err("early expiry invented contrary to rows refused")
    r["state"] = "expired"
    return _ok("expired")


func void_quorum(id: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty() or not LIVE.has(r["state"]):
        return _err("voiding only from a live quorum refused otherwise")
    r["state"] = "void"
    return _ok("void")


func display_as(id: String, shown: String) -> Dictionary:
    var r := _rec(id)
    if r.is_empty():
        return _err("unknown case refused")
    if not VARIANTS.has(shown):
        return _err("unrowed display variant refused")
    if shown != r["state"]:
        return _err("display over non-matching rowed quorum refused: %s shown over %s" % [shown, r["state"]])
    return _ok(shown)


func share_with(id: String,
        other_id: String) -> Dictionary:
    var r := _rec(id)
    var o := _rec(other_id)
    if r.is_empty() or o.is_empty() or id == other_id:
        return _err("unknown or same case refused")
    if r["handling"] != "merged" \
            and o["handling"] != "merged":
        return _err("silently shared quorum refused unless merged handling is rowed")
    if r["counter"] != o["counter"]:
        return _err("shared quorum across differing counters refused")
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
        return _err("unrowed quorum kind refused")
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
        if state != "no_quorum":
            return _err("no-quorum carrying a state refused")
        if int(saved.get("scope", -1)) != 0 \
                or int(saved.get("threshold", -1)) != 0 \
                or int(saved.get("duration", -1)) != 0 \
                or String(saved.get("subject", "")) != "" \
                or String(saved.get("counter", "")) != "":
            return _err("no-quorum carrying tuple refused")
    else:
        if state == "no_quorum":
            return _err("rowed quorum as no-quorum refused")
        if String(saved.get("subject", "")) == "" \
                or String(saved.get("counter", "")) == "" \
                or String(saved.get("beneficiary", "")) == "" \
                or String(saved.get("trigger", "")) == "":
            return _err("unrowed tuple field refused")
        if int(saved.get("scope", 0)) < 1 \
                or int(saved.get("scope", 0)) > 100 \
                or int(saved.get("threshold", 0)) < 1 \
                or int(saved.get("threshold", 0)) > 1000 \
                or int(saved.get("duration", 0)) < 1:
            return _err("invented scope/threshold/duration refused")
    if state == "unquorate" \
            and bool(saved.get("ever_quorate", false)):
        return _err("expired/lapsed quorum as merely unquorate refused")
    if state in ["quorate", "conditional",
            "suspended", "lapsed", "recessed"] \
            and not bool(saved.get("ever_quorate", false)):
        return _err("quorate state never counted refused")
    _records[id] = saved.duplicate(true)
    return _ok(state)
