extends RefCounted

## Prompt 1.47 sole owner: core delegation forms.
## Host Prompt 1.46 cited, restated none. Template
## Prompt 70.78 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.78 and VERIFY-83-01-F15-1-47-delegation.
## Registers 140.63/444.60 cited by label only.
## Substitution (82) and authority (52),
## obligation (53) and custody (61), identity
## (58) and failure (47), absence (43),
## signalling (77), cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no delegation, proxy or
## accountability token at all in announcements,
## d_init, init, interface or world_gen text.
## It names no delegated subject, delegator,
## delegate or proxy, delegation kind, scope of
## delegated power, revocation trigger,
## accountability rule, delegation display rule
## or delegation recording rule for core
## surfaces, so no classic delegation rule is
## claimed. No invented classic delegation
## behaviour and no v50/Steam behaviour is
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying a delegate for a case whose
## rowed delegation was revoked while a second
## case silently shares that delegate is refused
## (delegated, proxied or shared display over a
## revoked or otherwise non-matching rowed
## delegation, and one delegate silently shared
## across differing cases unless merged shared
## handling is rowed); a revoked core delegation
## returning as merely direct after save/load
## where no direct state was rowed is refused at
## definition, display and forged reload, and
## revoked is never presented direct whether or
## not a direct state was rowed. A case
## delegated by an unrowed delegator, accepted
## beyond an unrowed scope of delegated power,
## or given accountability invented contrary to
## rows is refused. Direct, delegated, proxied,
## shared, revoking, revoked, refused, expired
## and no-delegation never collapse.

const VERIFY_ROW := "VERIFY-83-01-F15-1-47-delegation"
const TEMPLATE_OWNER := "70.78"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_state_lists",
    "mode_transitions",
    "entity_item_totals",
    "calendar_season_totals",
    "pause_speed_states",
    "save_totals"]
const TRANSITIONS := ["direct", "delegated",
    "revocation"]
const VARIANTS := ["direct", "delegated",
    "proxied", "shared", "revoking", "revoked",
    "refused", "expired", "no_delegation"]
const SUBJECT_KINDS := ["core_state_entry",
    "mode_action", "entity_entry",
    "calendar_entry", "standing_core_list",
    "none"]
const DELEGATORS := ["core_definition",
    "mode_state", "calendar_state",
    "save_category", "none"]
const KINDS := ["full", "limited", "proxy",
    "shared", "temporary", "none"]
const SHARED_HANDLINGS := ["held", "shared",
    "prioritised", "merged", "released",
    "left_direct", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "calendar_season_totals/revocation":
        "no revocation calendar/season delegation interim: calendar and season totals stand direct, delegated, proxied, shared, refused or expired and no revocation trigger is rowed there",
    "pause_speed_states/delegated":
        "no delegated pause/speed delegation interim: pause and speed states stand direct, refused or no-delegation and no delegated transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "delegated subject stated (core state entry, mode action, entity entry, calendar entry or standing core list as rowed); absence of a delegated subject stated in words, interim"
                var delegator := "delegator stated (core definition, mode state, calendar state or save category as rowed), exactly as rowed and never assumed; absence of a delegator stated in words, interim"
                var delegate := "delegate or proxy named in words, never a blended or unnamed delegate; absence of a delegate or proxy stated in words, interim"
                var kind := "delegation kind named in words, never a blended or unnamed kind; absence of a delegation kind stated in words, interim"
                var scope := "scope of delegated power named in words, what power is kept or withdrawn; a case accepted beyond an unrowed scope is refused; absence stated in words, interim"
                var revocation := "revocation trigger stated exactly as rowed, and when a case counts as revoked rather than revoking; absence stated in words, interim"
                var accountability := "accountability rule stated exactly as rowed, who answers for a delegate or proxy act; accountability invented contrary to rows is refused; absence stated in words, interim"
                var display := "delegation display rule stated exactly; a delegate displayed for a case whose rowed delegation was revoked is refused, interim"
                var recording := "delegation recording stated: delegation, proxy act, sharing, refusal, revocation and expiry recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "direct":
                    subject = "subject direct before any rowed delegation, delegator acting in person; direct distinct from delegated, revoked and no-delegation, interim"
                elif variant == "delegated":
                    delegate = "case delegated only by the rowed delegator to the rowed delegate on the rowed rule, scope and accountability already rowed; delegated distinct from direct and proxied, interim"
                elif variant == "proxied":
                    delegate = "case proxied only where the rowed kind rows a proxy act for the delegator, never presented as a direct act; proxied strictly apart from direct and shared, interim"
                elif variant == "shared":
                    scope = "case shared only where the rowed scope rows power held by more than one delegate, held, shared, prioritised, merged, released or left direct as rowed; shared distinct from proxied and revoking, interim"
                elif variant == "revoking":
                    revocation = "case revoking only on the rowed revocation trigger while the delegate still stands, power withdrawn only as rowed; revoking distinct from shared and revoked, interim"
                elif variant == "revoked":
                    revocation = "case revoked only where the rowed revocation completes, delegate withdrawn; revoked never presented direct or no-delegation, whether or not a direct state was rowed, and distinct from refused and expired, interim"
                elif variant == "refused":
                    delegator = "case refused only where the rowed delegator assesses the delegation and does not grant it, no delegate standing; refused distinct from revoked and no-delegation, interim"
                elif variant == "expired":
                    revocation = "case expired only where the rowed expiry trigger fires on a temporary delegation, delegate lapsing without revocation; expired distinct from revoked and no-delegation, interim"
                elif variant == "no_delegation":
                    subject = "no delegated subject at all, stated in words; the surface prints its no-delegation row explicitly"
                    delegator = "no delegator, stated in words"
                    delegate = "no delegate or proxy, stated in words"
                    kind = "no delegation kind, stated in words"
                    scope = "no scope of delegated power, stated in words"
                    revocation = "no revocation trigger, stated in words"
                    accountability = "no accountability rule, stated in words"
                    display = "no delegation display rule, stated in words"
                    recording = "no delegation record: only the no-delegation row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "delegated_subject": subject,
                    "delegator": delegator,
                    "delegate_or_proxy": delegate,
                    "delegation_kind": kind,
                    "scope_of_delegated_power": scope,
                    "revocation_trigger": revocation,
                    "accountability_rule": accountability,
                    "delegation_display_rule": display,
                    "delegation_recording": recording,
                    "presentation": "direct, delegated, proxied, shared, revoking, revoked, refused, expired and no-delegation distinguishable where rowed, with delegator, delegate or proxy, kind, scope and accountability rule shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, delegator, delegate or proxy, kind, scope, revocation trigger, accountability rule, display rule and recording verbatim or print the recomputation point; revoked never becomes direct and proxied never becomes direct across a crossing, interim",
                    "distinction": "direct/delegated, delegated/proxied, proxied/shared, shared/revoking, revoking/revoked, revoked/refused, refused/expired, expired/no-delegation and delegated/direct distinct, interim",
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
        delegator: String, delegate: String,
        kind: String, scope_rule: String,
        scope_percent: int, shared_handling: String,
        revocation_trigger: String,
        expiry_trigger: String,
        accountability_rule: String,
        display_rule: String, recording: String,
        direct_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not DELEGATORS.has(delegator):
        return {"ok": false,
            "reason": "unrowed delegator"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed delegation kind"}
    if not SHARED_HANDLINGS.has(shared_handling):
        return {"ok": false,
            "reason": "unrowed shared handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_delegation := subject_kind == "none"
    if no_delegation:
        if _named(subject) or delegator != "none" \
                or _named(delegate) \
                or kind != "none" \
                or shared_handling != "none" \
                or direct_rowed \
                or scope_percent != 0 \
                or not entries.is_empty() \
                or _named(scope_rule) \
                or _named(revocation_trigger) \
                or _named(expiry_trigger) \
                or _named(accountability_rule) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-delegation row carrying subject, delegator, delegate, kind, direct state, scope, entries or rules refused: absence stated, never blank, never collapsed into direct"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "delegated subject required"}
        if delegator == "none":
            return {"ok": false,
                "reason": "delegator required: a case delegated by an unrowed delegator refused"}
        if not _named(delegate):
            return {"ok": false,
                "reason": "delegate or proxy named in words required"}
        if kind == "none":
            return {"ok": false,
                "reason": "delegation kind required"}
        if not _basis_ok(scope_rule):
            return {"ok": false,
                "reason": "scope of delegated power with basis in words required: a case accepted beyond an unrowed scope refused"}
        if not _basis_ok(accountability_rule):
            return {"ok": false,
                "reason": "accountability rule with basis in words required: accountability invented contrary to rows refused"}
        if kind == "full" and scope_percent != 100:
            return {"ok": false,
                "reason": "full kind requires rowed scope of one hundred percent: scope invented contrary to rows refused"}
        if (kind == "limited" or kind == "shared") \
                and (scope_percent < 1 \
                    or scope_percent > 99):
            return {"ok": false,
                "reason": "limited or shared kind requires rowed scope percent from one to ninety-nine"}
        if (kind == "proxy" or kind == "temporary") \
                and (scope_percent < 1 \
                    or scope_percent > 100):
            return {"ok": false,
                "reason": "proxy or temporary kind requires rowed scope percent from one to one hundred"}
        if kind == "shared" \
                and shared_handling == "none":
            return {"ok": false,
                "reason": "shared handling required where shared kind is rowed: shared apart from proxied"}
        if surface == "calendar_season_totals" \
                and _named(revocation_trigger):
            return {"ok": false,
                "reason": "revocation calendar/season delegation refused interim: no revocation trigger rowed there"}
        if surface != "calendar_season_totals" \
                and not _basis_ok(revocation_trigger):
            return {"ok": false,
                "reason": "revocation trigger with basis in words required"}
        if kind == "temporary" \
                and not _basis_ok(expiry_trigger):
            return {"ok": false,
                "reason": "expiry trigger with basis in words required for temporary kind"}
        if kind != "temporary" \
                and _named(expiry_trigger):
            return {"ok": false,
                "reason": "expiry trigger on a non-temporary kind refused: expired apart from revoked"}
    var seen_delegate := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var edel := String(e.get("delegation_id", ""))
        var estate := String(e.get(
            "delegation_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(edel) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, delegation, delegation state, display state and case required"}
        if edisplay in ["delegated", "proxied",
                "shared"] and estate != edisplay:
            return {"ok": false,
                "reason": "delegate entry displayed for a case whose rowed delegation was revoked or otherwise not in that state refused: revoked never presented delegated, proxied or shared"}
        if edisplay == "direct" \
                and estate == "revoked":
            return {"ok": false,
                "reason": "revoked delegation displayed as merely direct refused: revoked never presented direct"}
        if seen_delegate.has(edel) \
                and String(seen_delegate[edel]) != ecase \
                and shared_handling != "merged":
            return {"ok": false,
                "reason": "delegate silently shared by a second differing case refused: row merged shared handling or resolve explicitly"}
        seen_delegate[edel] = ecase
    var initial_state := "direct"
    if no_delegation:
        initial_state = "no_delegation"
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind,
        "delegator": delegator,
        "delegate": delegate, "kind": kind,
        "scope_rule": scope_rule,
        "scope_percent": scope_percent,
        "shared_handling": shared_handling,
        "revocation_trigger": revocation_trigger,
        "expiry_trigger": expiry_trigger,
        "accountability_rule": accountability_rule,
        "display_rule": display_rule,
        "recording": recording,
        "direct_rowed": direct_rowed,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "state": initial_state,
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    return String(_records[rid]["state"])


func scope_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["scope_percent"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"delegator": String(r["delegator"]),
        "delegate": String(r["delegate"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "scope_percent": int(r["scope_percent"])}


func refuse_delegation(rid: String,
        delegator: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-delegation row cannot refuse delegation"}
    if delegator != String(r["delegator"]):
        return {"ok": false,
            "reason": "case refused by an unrowed delegator refused"}
    if String(r["state"]) != "direct":
        return {"ok": false,
            "reason": "delegation refused only from direct: refused apart from revoked and expired"}
    r["state"] = "refused"
    r["events"].append("refused")
    return {"ok": true, "variant": present(rid)}


func grant_delegation(rid: String,
        delegator: String, delegate: String,
        scope_rule: String, scope_percent: int,
        accountability_rule: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-delegation row cannot delegate"}
    if String(r["surface"]) \
            == "pause_speed_states":
        return {"ok": false,
            "reason": "delegated pause/speed delegation refused interim: no delegated transition rowed there"}
    var state := String(r["state"])
    if state != "direct" and state != "refused":
        return {"ok": false,
            "reason": "delegation granted only from direct or refused: delegated apart from revoking and revoked"}
    if delegator != String(r["delegator"]):
        return {"ok": false,
            "reason": "case delegated by an unrowed delegator refused"}
    if delegate != String(r["delegate"]):
        return {"ok": false,
            "reason": "case delegated to an unrowed delegate or proxy refused"}
    if scope_rule != String(r["scope_rule"]) \
            or scope_percent > int(r["scope_percent"]):
        return {"ok": false,
            "reason": "case accepted beyond an unrowed scope of delegated power refused: scope is the rowed scope"}
    if scope_percent < 1:
        return {"ok": false,
            "reason": "delegation with no scope of delegated power refused: delegated apart from direct"}
    if accountability_rule \
            != String(r["accountability_rule"]):
        return {"ok": false,
            "reason": "accountability invented contrary to rows refused: accountability is the rowed rule"}
    var kind := String(r["kind"])
    if kind == "proxy":
        r["state"] = "proxied"
    elif kind == "shared":
        r["state"] = "shared"
    else:
        r["state"] = "delegated"
    r["events"].append(String(r["state"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["shared_handling"]) \
            if kind == "shared" else present(rid),
        "scope_percent": scope_percent}


func proxy_act(rid: String, delegate: String,
        accountability_rule: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    var state := String(r["state"])
    if state not in ["delegated", "proxied",
            "shared"]:
        return {"ok": false,
            "reason": "proxy act only under a live delegation: a direct act is never presented as a proxy act, and a revoked delegation never acts"}
    if delegate != String(r["delegate"]):
        return {"ok": false,
            "reason": "proxy act by an unrowed delegate or proxy refused"}
    if accountability_rule \
            != String(r["accountability_rule"]):
        return {"ok": false,
            "reason": "accountability invented contrary to rows refused"}
    r["events"].append("proxy_act:" + state)
    return {"ok": true, "variant": present(rid),
        "accountability_rule": accountability_rule}


func begin_revocation(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "calendar_season_totals":
        return {"ok": false,
            "reason": "revocation calendar/season delegation refused interim: no revocation trigger rowed there"}
    if trigger_text != String(r["revocation_trigger"]):
        return {"ok": false,
            "reason": "case revoked by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["delegated", "proxied",
            "shared"]:
        return {"ok": false,
            "reason": "revocation only from delegated, proxied or shared: revoked apart from direct and refused"}
    r["state"] = "revoking"
    r["events"].append("revoking")
    return {"ok": true, "variant": present(rid)}


func complete_revocation(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "revoking":
        return {"ok": false,
            "reason": "revocation completes only from revoking: revoked apart from revoking"}
    r["state"] = "revoked"
    r["events"].append("revoked")
    return {"ok": true, "variant": present(rid),
        "direct_rowed": bool(r["direct_rowed"])}


func expire_delegation(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) != "temporary":
        return {"ok": false,
            "reason": "expiry on a non-temporary kind refused: expired apart from revoked"}
    if trigger_text != String(r["expiry_trigger"]):
        return {"ok": false,
            "reason": "case expired by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["delegated", "proxied",
            "shared"]:
        return {"ok": false,
            "reason": "expiry only from a live temporary delegation: expired apart from direct and refused"}
    r["state"] = "expired"
    r["events"].append("expired")
    return {"ok": true, "variant": present(rid)}


func save_records() -> Dictionary:
    var out := {}
    for rid in _records:
        var r: Dictionary = _records[rid].duplicate(true)
        r["variant"] = present(String(rid))
        out[rid] = r
    return out


func load_records(data: Dictionary) -> Dictionary:
    var loaded := {}
    for rid in data:
        var r: Dictionary = data[rid]
        var subject_kind := String(r.get("subject_kind", ""))
        var delegator := String(r.get("delegator", ""))
        var kind := String(r.get("kind", ""))
        var state := String(r.get("state", ""))
        var variant := String(r.get("variant", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not DELEGATORS.has(delegator) \
                or not KINDS.has(kind) \
                or not VARIANTS.has(state):
            return {"ok": false,
                "reason": "forged unrowed subject kind, delegator, kind or state refused"}
        if subject_kind == "none":
            if state != "no_delegation" \
                    or variant == "direct":
                return {"ok": false,
                    "reason": "forged no-delegation carrying a state or presented direct refused"}
        else:
            if state == "revoked" \
                    and variant == "direct":
                return {"ok": false,
                    "reason": "forged revoked delegation returning as merely direct after save/load refused: revoked never presented direct"}
            if state == "proxied" \
                    and variant == "direct":
                return {"ok": false,
                    "reason": "forged proxied delegation presented as a direct act after save/load refused"}
            if state == "expired" \
                    and variant == "revoked":
                return {"ok": false,
                    "reason": "forged expired delegation presented revoked after save/load refused"}
            if String(r.get("surface", "")) \
                    == "calendar_season_totals" \
                    and (state == "revoking" \
                        or state == "revoked"):
                return {"ok": false,
                    "reason": "forged revocation calendar/season delegation refused: no revocation trigger rowed there"}
            if String(r.get("surface", "")) \
                    == "pause_speed_states" \
                    and state in ["delegated",
                        "proxied", "shared",
                        "revoking", "revoked",
                        "expired"]:
                return {"ok": false,
                    "reason": "forged delegated pause/speed delegation refused: no delegated transition rowed there"}
            if not _basis_ok(String(r.get(
                    "scope_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed scope of delegated power refused"}
            if not _basis_ok(String(r.get(
                    "accountability_rule", ""))):
                return {"ok": false,
                    "reason": "forged accountability invented contrary to rows refused"}
            if kind == "full" \
                    and int(r.get("scope_percent", 0)) != 100:
                return {"ok": false,
                    "reason": "forged full kind without full scope refused"}
            if kind == "shared" \
                    and String(r.get(
                        "shared_handling", "")) == "none":
                return {"ok": false,
                    "reason": "forged shared kind without shared handling refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var edel := String(e.get(
                    "delegation_id", ""))
                var estate := String(e.get(
                    "delegation_state", ""))
                var edisplay := String(e.get(
                    "display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay in ["delegated",
                        "proxied", "shared"] \
                        and estate != edisplay:
                    return {"ok": false,
                        "reason": "forged delegate entry displayed over a revoked rowed delegation refused"}
                if edisplay == "direct" \
                        and estate == "revoked":
                    return {"ok": false,
                        "reason": "forged revoked delegation displayed as merely direct refused"}
                if seen.has(edel) \
                        and String(seen[edel]) != ecase \
                        and String(r.get(
                            "shared_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared delegate hazard refused"}
                seen[edel] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
