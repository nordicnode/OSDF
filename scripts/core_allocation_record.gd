extends RefCounted

## Prompt 1.34 sole owner: core allocation forms.
## Host Prompt 1.33 cited, restated none. Template
## Prompt 70.65 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.65 and VERIFY-70-01-F15-1-34-allocation.
## Registers 140.50/444.47 cited by label only.
## Contention (69) and dependency (60) for rival
## claims/blocking, selection (50) and capacity
## (56) for share/quota, custody (61) and
## obligation (53) for holding/duty, failure (47)
## and absence (43) for remainder/over-allocation
## handling, provenance (48) for recording, cited
## by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names [EMBARK_POINTS:1504] in
## world_gen.txt, [QUOTA_FILLED:A_D:D_D] in
## announcements.txt and
## POST_PREPARE_EMBARK_CONFIRMATION
## IF_POINTS_REMAIN in d_init.txt; no general
## allocated subject, recipient pool, allocation
## kind, share/quota, allocation rule,
## reallocation trigger, remainder handling,
## over-allocation handling or allocation
## recording rule is named. Those tokens are not
## generalised into a classic core allocation
## rule. No invented classic allocation behaviour
## and no v50/Steam behaviour is claimed. Every
## ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: the whole
## embark provision is never allocated to the
## first recipient with the remainder stranded
## unrecorded (a first-recipient rule over a
## multi-recipient pool, and any remainder
## handling of stranded-unrecorded, are refused;
## every remainder is recorded with its handling);
## a seasonal share is never reallocated on an
## unrowed trigger while the old quota still
## counts against capacity (reallocation requires
## the rowed trigger and releases the old quota
## before the new one counts, atomically, so the
## allocated total never exceeds the bound during
## the move). A recipient declared by an unrowed
## allocation rule, a share counted without its
## rowed quota, rotation invented contrary to
## rows, remainder presented as unallocated,
## over-allocated presented as shared and
## no-allocation collapsed into unallocated are
## all refused.
## Unallocated, allocated, shared, rotated,
## reallocated, remainder, over-allocated,
## withdrawn and no-allocation never collapse.

const VERIFY_ROW := "VERIFY-70-01-F15-1-34-allocation"
const TEMPLATE_OWNER := "70.65"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["world_and_fortress_initialisation",
    "embark_provisioning",
    "seasonal_and_yearly_rollover", "save_and_load",
    "mode_entry_and_exit",
    "global_counter_and_calendar_advance"]
const TRANSITIONS := ["allocate", "share", "rotate",
    "reallocate", "withdraw"]
const VARIANTS := ["unallocated", "allocated",
    "shared", "rotated", "reallocated",
    "remainder", "over_allocated", "withdrawn",
    "no_allocation"]
const KINDS := ["exclusive", "shared", "rotating",
    "proportional", "none"]
const SUBJECT_KINDS := ["embark_provision",
    "seasonal_budget", "global_counter",
    "calendar_slot", "initialisation_resource",
    "none"]
const POOL_KINDS := ["embark_party", "fortress",
    "season", "game_mode", "global_pool", "none"]
const RULES := ["equal_share",
    "proportional_to_quota", "quota_exact",
    "rotating_turn", "exclusive_designated",
    "first_recipient_only", "none"]
const REMAINDER_HANDLINGS := ["held", "pooled",
    "discarded_recorded", "carried_forward",
    "left_stranded_recorded", "none"]
const OVER_HANDLINGS := ["refused", "queued",
    "scaled_back", "withdrawn_excess",
    "allowed_past_bound", "none"]
const ROUNDINGS := ["floor_remainder_held",
    "largest_fractional_remainder",
    "floor_remainder_pooled", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "save_and_load/rotate":
        "no rotation at save/load interim: loading preserves the allocation tuple verbatim and never advances a rotating turn; rotation happens only on its rowed trigger on a live surface",
    "save_and_load/reallocate":
        "no reallocation at save/load interim: a load that moved shares would change the saved state it claims to restore, so reallocation there is refused rather than invented",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "allocated subject stated (embark provision, seasonal budget, global counter, calendar slot or initialisation resource as rowed); absence of an allocated subject stated in words, interim"
                var pool := "recipient pool stated (embark party, fortress, season, game mode or global pool as rowed); absence of a recipient pool stated in words, interim"
                var kind := "allocation kind stated (exclusive, shared, rotating, proportional or none as rowed), never blended or unnamed, interim"
                var share := "share or quota each recipient carries before it counts as a recipient, stated per recipient; a share counted without its rowed quota is refused, interim"
                var rule := "allocation rule stated exactly; distribution only on the rowed rule, never by arrival accident or an unrowed tiebreak, interim"
                var trigger := "reallocation trigger stated, with what share moves, from which pool to which, and whether the old quota is released before the new one counts; absence of a trigger stated in words, interim"
                var remainder := "unallocated remainder handling stated (held, pooled, discarded, carried forward or left stranded, always recorded); remainder strictly apart from unallocated, interim"
                var over := "over-allocation handling stated (excess refused, queued, scaled back, withdrawn or allowed past the bound as rowed); over-allocated strictly apart from shared, interim"
                var recording := "allocation recording stated: allocate, share, rotate, reallocate, withdraw, remainder and over-allocation recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unallocated":
                    share = "nothing allocated yet: the whole subject stands unallocated before any distribution; unallocated is distinct from remainder (which exists only after an allocation) and from no-allocation, interim"
                elif variant == "allocated":
                    rule = "the subject is distributed on the rowed allocation rule only; a recipient declared by an unrowed rule is refused, interim"
                elif variant == "shared":
                    kind = "allocation kind shared: two or more recipients hold rowed shares at once within the bound; shared is distinct from over-allocated, interim"
                elif variant == "rotated":
                    kind = "allocation kind rotating: one recipient holds in its rowed turn at the rowed period; rotation invented contrary to rows is refused, interim"
                elif variant == "reallocated":
                    trigger = "a share moved only on the rowed reallocation trigger, old quota released before the new one counts; reallocation on an unrowed trigger is refused, interim"
                elif variant == "remainder":
                    remainder = "the part left after distribution is the remainder, handled as rowed and always recorded; remainder presented as unallocated is refused, interim"
                elif variant == "over_allocated":
                    over = "shares exceed the rowed bound and the excess is handled exactly as rowed; over-allocated presented as shared is refused, interim"
                elif variant == "withdrawn":
                    share = "a recipient withdrew: who withdraws, what is released and where the released share goes are stated; withdrawn is distinct from unallocated and from remainder, interim"
                elif variant == "no_allocation":
                    subject = "no allocated subject at all, stated in words; the surface prints its no-allocation row explicitly"
                    pool = "no recipient pool, stated in words"
                    kind = "allocation kind none, stated in words"
                    share = "no share or quota because nothing is allocated, stated in words"
                    rule = "no allocation rule because there is no distribution, stated in words"
                    trigger = "no reallocation trigger, stated in words"
                    remainder = "no remainder handling because there is no remainder, stated in words"
                    over = "no over-allocation handling because nothing can exceed a bound, stated in words"
                    recording = "no allocation record: only the no-allocation row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "allocated_subject": subject,
                    "recipient_pool": pool,
                    "allocation_kind": kind,
                    "share_or_quota": share,
                    "allocation_rule": rule,
                    "reallocation_trigger": trigger,
                    "unallocated_remainder_handling": remainder,
                    "over_allocation_handling": over,
                    "allocation_recording": recording,
                    "presentation": "unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn and no-allocation distinguishable where rowed, with share/quota, allocation rule, reallocation trigger and remainder shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, pool, kind, quotas, rule, trigger, shares, remainder, over-allocation excess, withdrawn recipients and recording verbatim or print the recomputation point; remainder never becomes unallocated and over-allocated never becomes shared across a crossing, interim",
                    "distinction": "unallocated/allocated, allocated/shared, shared/rotated, rotated/reallocated, reallocated/remainder, remainder/over-allocated, over-allocated/withdrawn, withdrawn/no-allocation and remainder/unallocated distinct, interim",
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
        subject: String, subject_kind: String,
        pool_kind: String, recipients: Array,
        kind: String, total: int,
        quotas: Dictionary, rule: String,
        designated_recipient: String,
        rotation_period: int,
        rotation_trigger: String,
        rounding: String,
        reallocation_trigger: String,
        remainder_handling: String,
        over_handling: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not POOL_KINDS.has(pool_kind):
        return {"ok": false, "reason": "unrowed recipient pool"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed allocation kind"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if _named(subject) or subject_kind != "none" \
                or pool_kind != "none" \
                or not recipients.is_empty() \
                or total != 0 or rule != "none" \
                or remainder_handling != "none" \
                or over_handling != "none":
            return {"ok": false,
                "reason": "no-allocation row carrying subject, pool, recipients, total, rule or handling refused: absence stated, never blank, never collapsed into unallocated"}
    else:
        if not _named(subject) or subject_kind == "none":
            return {"ok": false,
                "reason": "allocated subject in words required, or kind none stated"}
        if pool_kind == "none":
            return {"ok": false,
                "reason": "recipient pool required"}
        if recipients.is_empty():
            return {"ok": false,
                "reason": "recipient pool members required"}
        var seen := {}
        for r in recipients:
            if not _named(String(r)) or seen.has(String(r)):
                return {"ok": false,
                    "reason": "unnamed or duplicate recipient refused"}
            seen[String(r)] = true
            if not quotas.has(String(r)):
                return {"ok": false,
                    "reason": "recipient without its rowed quota refused: a share counted without its rowed quota"}
            if int(quotas[String(r)]) < 0:
                return {"ok": false,
                    "reason": "negative quota refused"}
        if total < 1:
            return {"ok": false,
                "reason": "allocated total below one refused"}
        if not RULES.has(rule) or rule == "none":
            return {"ok": false,
                "reason": "allocation rule required: a recipient declared by an unrowed allocation rule refused"}
        if rule == "first_recipient_only" \
                and recipients.size() > 1:
            return {"ok": false,
                "reason": "hazard refused: whole provision to the first recipient over a multi-recipient pool with the rest stranded"}
        if kind == "exclusive":
            if rule != "exclusive_designated" \
                    or not recipients.has(designated_recipient):
                return {"ok": false,
                    "reason": "exclusive allocation requires the rowed designated recipient"}
        if kind == "shared" and recipients.size() < 2:
            return {"ok": false,
                "reason": "shared allocation requires two or more recipients"}
        if kind == "rotating":
            if rule != "rotating_turn" \
                    or rotation_period < 1 \
                    or not _basis_ok(rotation_trigger):
                return {"ok": false,
                    "reason": "rotating allocation requires rowed turn rule, period and trigger in words: rotation invented contrary to rows refused"}
        elif rotation_period != 0:
            return {"ok": false,
                "reason": "rotation period on a non-rotating kind refused: rotation invented contrary to rows"}
        if kind == "proportional":
            if rule != "proportional_to_quota" \
                    or not ROUNDINGS.has(rounding) \
                    or rounding == "none":
                return {"ok": false,
                    "reason": "proportional allocation requires rowed proportion and rounding"}
            var weight_sum := 0
            for r in recipients:
                weight_sum += int(quotas[String(r)])
            if weight_sum < 1:
                return {"ok": false,
                    "reason": "proportional weights sum below one refused"}
        if not _basis_ok(reallocation_trigger):
            return {"ok": false,
                "reason": "reallocation trigger in words required"}
        if not REMAINDER_HANDLINGS.has(remainder_handling) \
                or remainder_handling == "none":
            return {"ok": false,
                "reason": "remainder handling required and always recorded: remainder stranded unrecorded refused"}
        if not OVER_HANDLINGS.has(over_handling) \
                or over_handling == "none":
            return {"ok": false,
                "reason": "over-allocation handling required"}
        if not _named(recording):
            return {"ok": false,
                "reason": "allocation recording in words required"}
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "subject_kind": subject_kind,
        "pool_kind": pool_kind,
        "recipients": recipients.duplicate(),
        "kind": kind, "total": total,
        "quotas": quotas.duplicate(),
        "rule": rule,
        "designated_recipient": designated_recipient,
        "rotation_period": rotation_period,
        "rotation_trigger": rotation_trigger,
        "rounding": rounding,
        "reallocation_trigger": reallocation_trigger,
        "remainder_handling": remainder_handling,
        "over_handling": over_handling,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "variant": "no_allocation" if kind == "none" \
            else "unallocated",
        "shares": {}, "remainder": 0, "excess": 0,
        "queued_excess": 0,
        "active_recipient": "",
        "withdrawn": {}, "events": [],
    }
    return {"ok": true, "variant": _records[rid]["variant"]}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func _allocated_sum(rec: Dictionary) -> int:
    var s := 0
    for r in rec["shares"]:
        s += int(rec["shares"][r])
    return s


func allocate(rid: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if rec["kind"] == "none":
        return {"ok": false,
            "reason": "no-allocation cannot allocate: never collapsed into unallocated"}
    if rec["variant"] != "unallocated":
        return {"ok": false,
            "reason": "already allocated: reallocation is its own transition"}
    var shares := {}
    var total: int = rec["total"]
    match String(rec["kind"]):
        "exclusive":
            for r in rec["recipients"]:
                shares[String(r)] = total \
                    if String(r) == String(rec["designated_recipient"]) else 0
        "rotating":
            rec["active_recipient"] = String(rec["recipients"][0])
            for r in rec["recipients"]:
                shares[String(r)] = total \
                    if String(r) == String(rec["active_recipient"]) else 0
        "proportional":
            var weight_sum := 0
            for r in rec["recipients"]:
                weight_sum += int(rec["quotas"][String(r)])
            var assigned := 0
            var fractions: Array = []
            for r in rec["recipients"]:
                var exact := float(total) \
                    * float(int(rec["quotas"][String(r)])) \
                    / float(weight_sum)
                shares[String(r)] = int(floor(exact))
                assigned += int(shares[String(r)])
                fractions.append([exact - floor(exact),
                    String(r)])
            var left := total - assigned
            if String(rec["rounding"]) \
                    == "largest_fractional_remainder":
                fractions.sort_custom(
                    func(a, b): return a[0] > b[0])
                var i := 0
                while left > 0 and i < fractions.size():
                    shares[fractions[i][1]] = \
                        int(shares[fractions[i][1]]) + 1
                    left -= 1
                    i += 1
            rec["remainder"] = left
        _:
            # shared: quota_exact or equal_share
            if String(rec["rule"]) == "equal_share":
                var each: int = total / rec["recipients"].size()
                for r in rec["recipients"]:
                    shares[String(r)] = each
                rec["remainder"] = total \
                    - each * rec["recipients"].size()
            else:
                var s := 0
                for r in rec["recipients"]:
                    shares[String(r)] = \
                        int(rec["quotas"][String(r)])
                    s += int(shares[String(r)])
                if s > total:
                    return _over_allocate(rec, shares, s)
                rec["remainder"] = total - s
    rec["shares"] = shares
    if String(rec["kind"]) == "shared":
        rec["variant"] = "shared"
    elif int(rec["remainder"]) > 0:
        rec["variant"] = "remainder"
    else:
        rec["variant"] = "allocated"
    rec["events"].append("allocate:" + String(rec["variant"]))
    return {"ok": true, "variant": rec["variant"],
        "shares": shares.duplicate(),
        "remainder": rec["remainder"]}


func _over_allocate(rec: Dictionary, shares: Dictionary,
        requested: int) -> Dictionary:
    var total: int = rec["total"]
    var excess := requested - total
    match String(rec["over_handling"]):
        "refused":
            return {"ok": false,
                "reason": "over-allocation refused as rowed: shares exceed the bound"}
        "queued":
            var scaled := {}
            var remaining := total
            for r in rec["recipients"]:
                var give: int = mini(
                    int(shares[String(r)]), remaining)
                scaled[String(r)] = give
                remaining -= give
            rec["shares"] = scaled
            rec["queued_excess"] = excess
            rec["remainder"] = 0
            rec["variant"] = "over_allocated"
        "scaled_back":
            var scaled := {}
            var assigned := 0
            for r in rec["recipients"]:
                scaled[String(r)] = int(floor(
                    float(total)
                    * float(int(shares[String(r)]))
                    / float(requested)))
                assigned += int(scaled[String(r)])
            rec["shares"] = scaled
            rec["remainder"] = total - assigned
            rec["excess"] = excess
            rec["variant"] = "over_allocated"
        "withdrawn_excess":
            var scaled := {}
            var remaining := total
            for r in rec["recipients"]:
                var give: int = mini(
                    int(shares[String(r)]), remaining)
                scaled[String(r)] = give
                remaining -= give
            rec["shares"] = scaled
            rec["excess"] = excess
            rec["remainder"] = 0
            rec["variant"] = "over_allocated"
        "allowed_past_bound":
            rec["shares"] = shares
            rec["excess"] = excess
            rec["remainder"] = 0
            rec["variant"] = "over_allocated"
    rec["events"].append("over_allocate:"
        + String(rec["over_handling"]))
    return {"ok": true, "variant": rec["variant"],
        "shares": rec["shares"].duplicate(),
        "excess": excess,
        "queued_excess": rec["queued_excess"]}


func request_share(rid: String, recipient: String,
        amount: int) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not rec["quotas"].has(recipient):
        return {"ok": false,
            "reason": "share counted without its rowed quota refused"}
    if amount < 0 or amount > int(rec["quotas"][recipient]) \
            and String(rec["kind"]) != "proportional":
        return {"ok": false,
            "reason": "share beyond its rowed quota refused"}
    return {"ok": true, "quota": rec["quotas"][recipient]}


func rotate(rid: String, trigger: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(rec["kind"]) != "rotating":
        return {"ok": false,
            "reason": "rotation invented contrary to rows refused"}
    if trigger != String(rec["rotation_trigger"]):
        return {"ok": false,
            "reason": "rotation on an unrowed trigger refused"}
    if rec["variant"] == "unallocated":
        return {"ok": false,
            "reason": "cannot rotate before allocation"}
    var idx: int = rec["recipients"].find(
        String(rec["active_recipient"]))
    idx = (idx + 1) % rec["recipients"].size()
    rec["active_recipient"] = String(rec["recipients"][idx])
    for r in rec["recipients"]:
        rec["shares"][String(r)] = int(rec["total"]) \
            if String(r) == String(rec["active_recipient"]) else 0
    rec["variant"] = "rotated"
    rec["events"].append("rotate:"
        + String(rec["active_recipient"]))
    return {"ok": true, "variant": "rotated",
        "active_recipient": rec["active_recipient"]}


func reallocate(rid: String, from_recipient: String,
        to_recipient: String, amount: int,
        trigger: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if trigger != String(rec["reallocation_trigger"]):
        return {"ok": false,
            "reason": "hazard refused: reallocation on an unrowed trigger"}
    if not rec["shares"].has(from_recipient) \
            or not rec["shares"].has(to_recipient):
        return {"ok": false,
            "reason": "reallocation recipient without a rowed share refused"}
    if amount < 1 \
            or amount > int(rec["shares"][from_recipient]):
        return {"ok": false,
            "reason": "reallocation amount beyond the held share refused"}
    var before := _allocated_sum(rec)
    # Old quota released before the new one counts:
    # release first, then count the new share, so
    # the total never exceeds the bound mid-move.
    rec["shares"][from_recipient] = \
        int(rec["shares"][from_recipient]) - amount
    var mid := _allocated_sum(rec)
    rec["shares"][to_recipient] = \
        int(rec["shares"][to_recipient]) + amount
    var after := _allocated_sum(rec)
    if mid > before or after != before:
        return {"ok": false,
            "reason": "reallocation conservation broken"}
    rec["variant"] = "reallocated"
    rec["events"].append("reallocate:%s>%s:%d" % [
        from_recipient, to_recipient, amount])
    return {"ok": true, "variant": "reallocated",
        "allocated_before": before,
        "allocated_mid_release": mid,
        "allocated_after": after}


func withdraw(rid: String, recipient: String,
        who: String, destination: String) -> Dictionary:
    var rec := _rec(rid)
    if rec.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if not rec["shares"].has(recipient):
        return {"ok": false,
            "reason": "withdrawal by a recipient without a rowed share refused"}
    if not _named(who) or not _named(destination):
        return {"ok": false,
            "reason": "withdrawal requires who withdraws and where the released share goes, in words"}
    var released: int = int(rec["shares"][recipient])
    rec["shares"][recipient] = 0
    rec["withdrawn"][recipient] = {
        "who": who, "destination": destination,
        "released": released}
    if destination == "remainder_pool":
        rec["remainder"] = int(rec["remainder"]) + released
    rec["variant"] = "withdrawn"
    rec["events"].append("withdraw:" + recipient)
    return {"ok": true, "variant": "withdrawn",
        "released": released,
        "remainder": rec["remainder"]}


func variant_of(rid: String) -> String:
    var rec := _rec(rid)
    return String(rec.get("variant", "unknown"))


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true)}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var rec: Dictionary = incoming[rid]
        var variant := String(rec.get("variant", ""))
        if not VARIANTS.has(variant):
            return {"ok": false,
                "reason": "forged variant refused"}
        if String(rec.get("kind", "")) == "none":
            if variant != "no_allocation" \
                    or not (rec.get("recipients", []) as Array).is_empty() \
                    or int(rec.get("total", 0)) != 0:
                return {"ok": false,
                    "reason": "forged no-allocation carrying recipients/total or presented unallocated refused"}
            continue
        var shares: Dictionary = rec.get("shares", {})
        var s := 0
        for r in shares:
            s += int(shares[r])
        var total := int(rec.get("total", 0))
        var remainder := int(rec.get("remainder", 0))
        if variant == "unallocated" and (s != 0 or remainder != 0):
            return {"ok": false,
                "reason": "forged unallocated carrying shares/remainder refused: remainder never unallocated"}
        if variant == "remainder" and remainder < 1:
            return {"ok": false,
                "reason": "forged remainder without a remainder refused"}
        if variant == "shared" and s > total:
            return {"ok": false,
                "reason": "forged over-allocated presented as shared refused"}
        if variant == "over_allocated" \
                and String(rec.get("over_handling", "")) == "allowed_past_bound" \
                and s <= total:
            return {"ok": false,
                "reason": "forged over-allocated within bound refused"}
        if variant in ["allocated", "shared", "rotated",
                "reallocated", "remainder"] \
                and s + remainder != total \
                and String(rec.get("over_handling", "")) != "scaled_back":
            return {"ok": false,
                "reason": "forged shares plus remainder not conserving the total refused"}
        for r in rec.get("withdrawn", {}):
            if int(shares.get(r, 0)) != 0:
                return {"ok": false,
                    "reason": "forged withdrawn recipient still holding a share refused"}
        if String(rec.get("kind", "")) != "rotating" \
                and variant == "rotated":
            return {"ok": false,
                "reason": "forged rotated on a non-rotating kind refused"}
    _records = incoming.duplicate(true)
    return {"ok": true, "records": _records.size()}
