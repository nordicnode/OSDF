extends RefCounted

## Prompt 1.33 sole owner: core contention forms.
## Host Prompt 1.32 cited, restated none. Template
## Prompt 70.64 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.64 and VERIFY-69-01-F15-1-33-contention.
## Registers 140.49/444.46 cited by label only.
## Synchronisation (68) and dependency (60) for
## contenders/blocking, selection (50) and
## authority (52) for priority/arbitration,
## capacity (56) and obligation (53) for
## fairness/queueing, failure (47) and absence
## (43) for starvation/deadlock handling,
## provenance (48) for recording, cited by label,
## never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only process [PRIORITY:NORMAL]
## in init.txt, MOOD_BUILDING_CLAIMED in
## announcements.txt and DESIGNATE_CLAIM /
## D_MILITARY_EQUIP_PRIORITY binds in
## interface.txt; no contending subject, contested
## resource or claim, contention kind, claim
## strength, arbitration rule, winner/loser
## outcome, queueing/fairness rule, starvation or
## deadlock handling, or contention recording rule
## is named. Those tokens are not generalised
## into a classic core contention rule. No
## invented classic contention behaviour and no
## v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: the
## simulation step never seizes every tick so
## input and rendering starve with no rowed
## arbitration (queued contenders age, cross a
## rowed starvation bound into starved, and are
## promoted ahead of later claimants on release);
## pause and save never deadlock each waiting for
## the other (a rowed cycle is detected and the
## lowest-priority claim yields). A winner
## declared by an unrowed arbitration rule, a
## contender counted without its rowed claim
## strength, preemption invented contrary to
## rows, queued presented as lost, starved as
## deadlocked and no-contention collapsed into
## uncontested are all refused.
## Uncontested, contested, won, lost, queued,
## preempted, starved, deadlocked and
## no-contention never collapse.

const VERIFY_ROW := "VERIFY-69-01-F15-1-33-contention"
const TEMPLATE_OWNER := "70.64"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["main_loop_tick",
    "pause_and_unpause", "save_and_load_entry",
    "world_simulation_step", "input_polling",
    "rendering_frame", "shutdown"]
const TRANSITIONS := ["claim", "contest",
    "arbitrate", "preempt", "release"]
const VARIANTS := ["uncontested", "contested",
    "won", "lost", "queued", "preempted",
    "starved", "deadlocked", "no_contention"]
const KINDS := ["exclusive", "shared", "queued",
    "preemptive", "none"]
const SUBJECT_KINDS := ["simulation_step",
    "renderer", "input_handler", "autosave",
    "player_pause_command", "shutdown_request",
    "none"]
const ARBITRATION_RULES := ["highest_priority",
    "earliest_arrival", "round_robin",
    "ageing_priority", "none"]
const LOSER_OUTCOMES := ["queues", "retries",
    "abandons", "compensated"]
const FAIRNESS_RULES := ["fifo", "round_robin",
    "ageing", "starved_first"]
const DEADLOCK_MODES := ["detect_cycle_yield_lowest",
    "avoidance_ordering", "timeout_yield"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "shutdown/preempt":
        "no preempting shutdown interim: a shutdown request is terminal on its surface and is never preempted by a later claimant; contention there is claim/contest/arbitrate/release only",
    "shutdown/arbitrate":
        "no arbitrated shutdown interim: shutdown has no rival winner to declare, so arbitration on that surface is refused rather than inventing a winning claimant over shutdown",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subjects := "contending subjects stated (simulation step, renderer, input handler, autosave, player pause command or shutdown request as rowed); absence of a contender stated in words, interim"
                var resource := "contested resource or claim stated in words; absence of a contested claim stated in words, interim"
                var kind := "contention kind stated (exclusive, shared, queued, preemptive or none as rowed), never blended or unnamed, interim"
                var strength := "claim strength or priority each contender carries before it counts as a contender, stated per contender; counted without it is refused, interim"
                var arbitration := "arbitration rule stated exactly; rival claims decided only by the rowed rule, never by arrival order alone unless that is the rowed rule, interim"
                var outcome := "winner/loser outcome stated: what the winner gets, what the loser retains, and whether the loser queues, retries, abandons or is compensated; queued strictly apart from lost, interim"
                var fairness := "queueing and fairness rule stated: ordering, ageing or priority change while waiting, and the starvation bound past which a contender is starved rather than merely queued, interim"
                var handling := "starvation or deadlock handling stated: how a cycle is detected or avoided and which claim yields; starved strictly apart from deadlocked, interim"
                var recording := "contention recording stated: claim, arbitration, preemption, starvation and deadlock recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "uncontested":
                    outcome = "a single claimant holds with no rival; uncontested is distinct from won-after-contest and from no-contention, interim"
                elif variant == "contested":
                    arbitration = "rival claims stand undecided until the rowed arbitration rule decides; contested is distinct from won and from queued, interim"
                elif variant == "won":
                    outcome = "the winner holds the contested claim by the rowed arbitration rule only; a winner by an unrowed rule is refused, interim"
                elif variant == "lost":
                    outcome = "the loser does not hold and does not queue: it retries, abandons or is compensated as rowed; lost is distinct from queued, interim"
                elif variant == "queued":
                    fairness = "the contender waits in the rowed queue order, ageing as rowed, below its starvation bound; queued is distinct from lost and from starved, interim"
                elif variant == "preempted":
                    outcome = "a holder was displaced only where preemption is rowed, at the rowed cost and with the rowed restoration; preempted is distinct from queued and from lost, interim"
                elif variant == "starved":
                    handling = "a queued contender waited past its rowed starvation bound; starved is distinct from queued and from deadlocked, and is promoted ahead of later claimants, interim"
                elif variant == "deadlocked":
                    handling = "a cycle of claims each waiting for another is detected as rowed and the yielding claim is named; deadlocked is distinct from starved, interim"
                elif variant == "no_contention":
                    subjects = "no contending subject at all, stated in words; the surface prints its no-contention row explicitly"
                    resource = "no contested resource or claim, stated in words"
                    kind = "contention kind none, stated in words"
                    strength = "no claim strength or priority because nothing contends, stated in words"
                    arbitration = "no arbitration rule because there is no rival claim, stated in words"
                    outcome = "no winner and no loser, stated in words"
                    fairness = "no queueing or fairness rule and no starvation bound, stated in words"
                    handling = "no starvation or deadlock handling because nothing waits, stated in words"
                    recording = "no contention record: only the no-contention row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "contending_subjects": subjects,
                    "contested_resource_or_claim": resource,
                    "contention_kind": kind,
                    "claim_strength_or_priority": strength,
                    "arbitration_rule": arbitration,
                    "winner_loser_outcome": outcome,
                    "queueing_and_fairness_rule": fairness,
                    "starvation_or_deadlock_handling": handling,
                    "contention_recording": recording,
                    "presentation": "uncontested, contested, won, lost, queued, preempted, starved, deadlocked and no-contention distinguishable where rowed, with claim strength, arbitration rule and fairness rule shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subjects, resource, kind, strengths, arbitration rule, winner/loser outcome, queue order and waits, starvation bound, deadlock cycle and recording verbatim or print the recomputation point; queued never becomes lost and starved never becomes deadlocked across a crossing, interim",
                    "distinction": "uncontested/contested, contested/won, won/lost, lost/queued, queued/preempted, preempted/starved, starved/deadlocked, deadlocked/no-contention and queued/starved distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none"


static func _basis_ok(text: String) -> bool:
    return _named(text) and not text.strip_edges() \
        .to_lower().contains("invented")


func create_record(rid: String, surface: String,
        subjects: Array, subject_kind: String,
        resource: String, kind: String,
        strengths: Dictionary,
        arbitration_rule: String,
        loser_outcome: String, fairness_rule: String,
        starvation_bound: int,
        starvation_basis: String,
        ageing_per_wait: int,
        deadlock_mode: String, deadlock_words: String,
        preemption_allowed: bool,
        preemption_cost: String,
        restoration: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed contention kind"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if not subjects.is_empty() \
                or subject_kind != "none" \
                or arbitration_rule != "none" \
                or starvation_bound != 0 \
                or preemption_allowed:
            return {"ok": false,
                "reason": "no-contention row carrying subjects, arbitration, bound or preemption refused: absence stated, never blank, never collapsed into uncontested"}
    else:
        if subjects.is_empty():
            return {"ok": false,
                "reason": "contending subjects required, or kind none stated"}
        var seen := {}
        for s in subjects:
            if not _named(String(s)) or seen.has(String(s)):
                return {"ok": false,
                    "reason": "unnamed or duplicate contender refused"}
            seen[String(s)] = true
            if not strengths.has(String(s)):
                return {"ok": false,
                    "reason": "contender without its rowed claim strength refused"}
        if subject_kind == "none":
            return {"ok": false,
                "reason": "contending subject kind required"}
        if not _named(resource):
            return {"ok": false,
                "reason": "contested resource or claim in words required"}
        if not ARBITRATION_RULES.has(arbitration_rule) \
                or arbitration_rule == "none":
            return {"ok": false,
                "reason": "arbitration rule required: a winner by an unrowed rule refused"}
        if not LOSER_OUTCOMES.has(loser_outcome):
            return {"ok": false,
                "reason": "loser outcome queues/retries/abandons/compensated required"}
        if not FAIRNESS_RULES.has(fairness_rule):
            return {"ok": false,
                "reason": "queueing and fairness rule required"}
        if starvation_bound < 1 \
                or not _basis_ok(starvation_basis):
            return {"ok": false,
                "reason": "starvation bound with basis in words required: no invented classic bound"}
        if ageing_per_wait < 0:
            return {"ok": false,
                "reason": "ageing per wait cannot be negative"}
        if not DEADLOCK_MODES.has(deadlock_mode) \
                or not _named(deadlock_words):
            return {"ok": false,
                "reason": "deadlock detection/avoidance and yielding claim in words required"}
        if kind == "preemptive" and not preemption_allowed:
            return {"ok": false,
                "reason": "preemptive kind without rowed preemption refused"}
        if preemption_allowed and kind != "preemptive":
            return {"ok": false,
                "reason": "preemption invented contrary to rows refused"}
        if preemption_allowed and (not _named(preemption_cost)
                or not _named(restoration)):
            return {"ok": false,
                "reason": "preemption cost and restoration in words required"}
    var contenders := {}
    for s in subjects:
        contenders[String(s)] = {
            "state": "idle",
            "strength": int(strengths.get(String(s), 0)),
            "waits": 0, "arrival": -1}
    _records[rid] = {
        "surface": surface, "subjects": subjects.duplicate(),
        "subject_kind": subject_kind,
        "resource": resource, "kind": kind,
        "strengths": strengths.duplicate(),
        "arbitration_rule": arbitration_rule,
        "loser_outcome": loser_outcome,
        "fairness_rule": fairness_rule,
        "starvation_bound": starvation_bound,
        "starvation_basis": starvation_basis,
        "ageing_per_wait": ageing_per_wait,
        "deadlock_mode": deadlock_mode,
        "deadlock_words": deadlock_words,
        "preemption_allowed": preemption_allowed,
        "preemption_cost": preemption_cost,
        "restoration": restoration,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "contenders": contenders,
        "holder": "", "queue": [], "cycle": [],
        "preempted_holder": "", "last_winner": "",
        "arrival_counter": 0, "ever_contested": false,
        "variant": "no_contention" if kind == "none" \
            else "uncontested",
        "events": [],
    }
    return {"ok": true, "variant": _records[rid]["variant"]}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func variant_of(rid: String) -> String:
    return String(_rec(rid).get("variant", "unknown"))


func contender_state(rid: String,
        contender: String) -> String:
    var r := _rec(rid)
    if r.is_empty() \
            or not r["contenders"].has(contender):
        return "unknown"
    return String(r["contenders"][contender]["state"])


func _effective(r: Dictionary, name: String) -> int:
    var c: Dictionary = r["contenders"][name]
    return int(c["strength"]) + int(r["ageing_per_wait"]) \
        * int(c["waits"])


func _lose(r: Dictionary, name: String) -> String:
    var c: Dictionary = r["contenders"][name]
    if String(r["loser_outcome"]) == "queues":
        c["state"] = "queued"
        if not r["queue"].has(name):
            r["queue"].append(name)
        return "queued"
    c["state"] = "lost"
    return "lost"


func _win(r: Dictionary, name: String) -> void:
    var c: Dictionary = r["contenders"][name]
    c["state"] = "won"
    c["waits"] = 0
    r["holder"] = name
    r["last_winner"] = name
    r["queue"].erase(name)


func _challenger_wins(r: Dictionary,
        challenger: String) -> bool:
    var holder := String(r["holder"])
    match String(r["arbitration_rule"]):
        "highest_priority", "ageing_priority":
            return _effective(r, challenger) \
                > _effective(r, holder)
        "earliest_arrival":
            return int(r["contenders"][challenger]["arrival"]) \
                < int(r["contenders"][holder]["arrival"])
        "round_robin":
            return challenger != String(r["last_winner"])
    return false


func claim(rid: String, contender: String,
        strength: int) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if r["kind"] == "none":
        return {"ok": false,
            "reason": "no-contention row has no contenders: never collapsed into uncontested"}
    if not r["contenders"].has(contender):
        return {"ok": false, "reason": "unrowed contender"}
    var c: Dictionary = r["contenders"][contender]
    if strength != int(c["strength"]):
        return {"ok": false,
            "reason": "contender counted without its rowed claim strength refused"}
    if c["arrival"] < 0:
        c["arrival"] = int(r["arrival_counter"])
        r["arrival_counter"] = int(r["arrival_counter"]) + 1
    var holder := String(r["holder"])
    if holder == "" or holder == contender:
        _win(r, contender)
        r["variant"] = "won" if bool(r["ever_contested"]) \
            else "uncontested"
        r["events"].append("claimed:" + contender)
        return {"ok": true, "variant": String(r["variant"]),
            "contender_state": "won"}
    if r["kind"] == "shared":
        c["state"] = "won"
        r["ever_contested"] = true
        r["variant"] = "contested"
        r["events"].append("shared_claim:" + contender)
        return {"ok": true, "variant": "contested",
            "contender_state": "won"}
    r["ever_contested"] = true
    if _challenger_wins(r, contender):
        var displaced := _lose(r, holder)
        _win(r, contender)
        r["variant"] = "won"
        r["events"].append("arbitrated:" + contender
            + " over " + holder)
        return {"ok": true, "variant": "won",
            "contender_state": "won",
            "displaced_state": displaced}
    var outcome := _lose(r, contender)
    r["variant"] = outcome
    r["events"].append("arbitrated:" + holder
        + " over " + contender)
    return {"ok": true, "variant": outcome,
        "contender_state": outcome}


func arbitrate(rid: String, rule: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if r["kind"] == "none":
        return {"ok": false,
            "reason": "no-contention row has no arbitration"}
    if rule != String(r["arbitration_rule"]):
        return {"ok": false,
            "reason": "winner declared by an unrowed arbitration rule refused"}
    var holder := String(r["holder"])
    var best := holder
    for name in r["queue"]:
        if holder == "" or _challenger_wins(r, String(name)):
            if best == holder:
                best = String(name)
            elif _effective(r, String(name)) \
                    > _effective(r, best):
                best = String(name)
    if best != "" and best != holder:
        if holder != "":
            _lose(r, holder)
        _win(r, best)
        r["variant"] = "won"
    r["events"].append("arbitrated_by:" + rule)
    return {"ok": true, "variant": String(r["variant"]),
        "winner": String(r["holder"])}


func preempt(rid: String, contender: String,
        cost_paid: bool) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not bool(r["preemption_allowed"]) \
            or r["kind"] != "preemptive":
        return {"ok": false,
            "reason": "preemption invented contrary to rows refused"}
    if not r["contenders"].has(contender):
        return {"ok": false, "reason": "unrowed contender"}
    if not cost_paid:
        return {"ok": false,
            "reason": "preemption without its rowed cost refused"}
    var holder := String(r["holder"])
    if holder == "" or holder == contender:
        return {"ok": false,
            "reason": "no rival holder to preempt"}
    r["contenders"][holder]["state"] = "preempted"
    r["preempted_holder"] = holder
    _win(r, contender)
    r["variant"] = "preempted"
    r["events"].append("preempted:" + holder
        + " by " + contender)
    return {"ok": true, "variant": "preempted",
        "preempted": holder,
        "restoration": String(r["restoration"])}


func release(rid: String, contender: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["holder"]) != contender:
        return {"ok": false,
            "reason": "only the holder releases the claim"}
    r["contenders"][contender]["state"] = "idle"
    r["holder"] = ""
    var restored := String(r["preempted_holder"])
    if restored != "":
        r["preempted_holder"] = ""
        _win(r, restored)
        r["variant"] = "won"
        r["events"].append("restored:" + restored)
        return {"ok": true, "variant": "won",
            "winner": restored, "restored": true}
    var next := _next_queued(r)
    if next != "":
        _win(r, next)
        r["variant"] = "won"
        r["events"].append("promoted:" + next)
        return {"ok": true, "variant": "won",
            "winner": next}
    r["variant"] = "uncontested"
    r["events"].append("released:" + contender)
    return {"ok": true, "variant": "uncontested",
        "winner": ""}


func _next_queued(r: Dictionary) -> String:
    var queue: Array = r["queue"]
    if queue.is_empty():
        return ""
    var best := String(queue[0])
    for name in queue:
        var n := String(name)
        var starved: bool = r["contenders"][n]["state"] \
            == "starved"
        var best_starved: bool = \
            r["contenders"][best]["state"] == "starved"
        if starved and not best_starved:
            best = n
        elif starved == best_starved:
            match String(r["fairness_rule"]):
                "ageing":
                    if _effective(r, n) \
                            > _effective(r, best):
                        best = n
                "round_robin":
                    if n != String(r["last_winner"]) \
                            and best == String(
                                r["last_winner"]):
                        best = n
                _:
                    pass
    return best


func wait_tick(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    var starved: Array = []
    for name in r["queue"]:
        var c: Dictionary = r["contenders"][String(name)]
        c["waits"] = int(c["waits"]) + 1
        if int(c["waits"]) > int(r["starvation_bound"]):
            c["state"] = "starved"
            starved.append(String(name))
    if not starved.is_empty():
        r["variant"] = "starved"
        r["events"].append("starved:" + ",".join(starved))
    return {"ok": true, "variant": String(r["variant"]),
        "starved": starved}


func declare_deadlock(rid: String,
        cycle: Array) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if r["kind"] == "none":
        return {"ok": false,
            "reason": "no-contention row cannot deadlock"}
    if cycle.size() < 2:
        return {"ok": false,
            "reason": "deadlock cycle needs at least two claims"}
    var seen := {}
    for name in cycle:
        if not r["contenders"].has(String(name)) \
                or seen.has(String(name)):
            return {"ok": false,
                "reason": "deadlock cycle member unrowed or repeated"}
        seen[String(name)] = true
    r["cycle"] = cycle.duplicate()
    for name in cycle:
        r["contenders"][String(name)]["state"] = "deadlocked"
    r["variant"] = "deadlocked"
    r["events"].append("deadlocked:" + ",".join(cycle))
    return {"ok": true, "variant": "deadlocked"}


func resolve_deadlock(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty() or r["cycle"].is_empty():
        return {"ok": false,
            "reason": "no deadlock cycle to resolve"}
    var yielding := String(r["cycle"][0])
    for name in r["cycle"]:
        if _effective(r, String(name)) \
                < _effective(r, yielding):
            yielding = String(name)
    var outcome := _lose(r, yielding)
    for name in r["cycle"]:
        if String(name) != yielding:
            r["contenders"][String(name)]["state"] = "won"
            r["holder"] = String(name)
    r["cycle"] = []
    r["variant"] = "won"
    r["events"].append("deadlock_yielded:" + yielding)
    return {"ok": true, "variant": "won",
        "yielding": yielding,
        "yielding_state": outcome,
        "winner": String(r["holder"])}


func serialize(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {}
    return r.duplicate(true)


func deserialize(data: Dictionary) -> Dictionary:
    var rid := String(data.get("record_id", ""))
    if rid == "" or _records.has(rid):
        return {"ok": false, "reason": "bad or duplicate id"}
    var kind := String(data.get("kind", ""))
    var variant := String(data.get("variant", ""))
    if not KINDS.has(kind) or not VARIANTS.has(variant):
        return {"ok": false, "reason": "unrowed kind/variant"}
    if kind == "none" and variant != "no_contention":
        return {"ok": false,
            "reason": "contention collapsed into no-contention refused"}
    if kind != "none" and variant == "no_contention":
        return {"ok": false,
            "reason": "no-contention collapsed into a contended row refused"}
    if kind == "none" \
            and not (data.get("subjects", []) as Array).is_empty():
        return {"ok": false,
            "reason": "no-contention row carrying contenders refused"}
    var contenders: Dictionary = data.get("contenders", {})
    var queue: Array = data.get("queue", [])
    for name in contenders:
        var c: Dictionary = contenders[name]
        var state := String(c.get("state", ""))
        if state == "lost" and queue.has(name):
            return {"ok": false,
                "reason": "queued presented as lost refused"}
        if state == "queued" and not queue.has(name):
            return {"ok": false,
                "reason": "queued contender absent from queue refused"}
        if state == "starved" and int(c.get("waits", 0)) \
                <= int(data.get("starvation_bound", 0)):
            return {"ok": false,
                "reason": "starved before its rowed bound refused"}
        if state == "preempted" and kind != "preemptive":
            return {"ok": false,
                "reason": "preemption invented contrary to rows refused"}
        if state == "deadlocked" \
                and (data.get("cycle", []) as Array).is_empty():
            return {"ok": false,
                "reason": "starved presented as deadlocked refused: no cycle"}
    if variant == "deadlocked" \
            and (data.get("cycle", []) as Array).is_empty():
        return {"ok": false,
            "reason": "deadlocked without a cycle refused"}
    if variant == "won" and not _named(String(
            data.get("arbitration_rule", ""))):
        return {"ok": false,
            "reason": "winner without a rowed arbitration rule refused"}
    var holder := String(data.get("holder", ""))
    if holder != "" and not contenders.has(holder):
        return {"ok": false,
            "reason": "holder is not a rowed contender refused"}
    var copy := data.duplicate(true)
    copy.erase("record_id")
    _records[rid] = copy
    return {"ok": true, "variant": variant}
