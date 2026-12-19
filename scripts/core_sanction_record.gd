extends RefCounted

## Prompt 1.52 sole owner: core sanction forms.
## Host Prompt 1.51 cited, restated none. Template
## Prompt 70.83 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.83 and VERIFY-88-01-F15-1-52-sanction.
## Registers 140.68/444.65 cited by label only.
## Exemption (87), appeal (86), authority (52),
## obligation (53), failure (47), absence (43),
## signalling (77), cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no sanction, penalty,
## punishment, remission or remitted token in
## announcements, d_init, init, interface or
## world_gen text; interface names only a combat
## charge-defence bind, not generalised. It names
## no sanctioned subject, sanctioning authority,
## sanction trigger, sanction kind, severity or
## amount, sanction duration, remission rule,
## sanction display rule or sanction recording
## rule for core surfaces, so no classic sanction
## rule is claimed. No invented classic sanction
## behaviour and no v50/Steam behaviour is
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying a live sanction for a case
## whose rowed sanction was remitted while a
## second case silently shares that sanction is
## refused (charged, sanctioned, serving or
## escalated display over a remitted or otherwise
## non-matching rowed sanction, and one sanction
## silently shared across differing cases unless
## merged handling is rowed); a dismissed core
## sanction returning as merely no-sanction after
## save/load where none was rowed is refused at
## definition, display and forged reload, and
## dismissed is never presented no-sanction or
## unsanctioned whether or not such a state was
## rowed. A case sanctioned by an unrowed
## authority, accepted beyond an unrowed trigger,
## or given a severity outcome invented contrary
## to rows is refused. Unsanctioned, charged,
## sanctioned, serving, remitted, expired,
## escalated, dismissed and no-sanction never
## collapse; remitted is never merely expired
## and dismissed is never no-sanction.

const VERIFY_ROW := "VERIFY-88-01-F15-1-52-sanction"
const TEMPLATE_OWNER := "70.83"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_game_states",
    "mode_entries", "title_menu_surfaces",
    "world_fortress_states",
    "core_transition_prompts"]
const TRANSITIONS := ["unsanctioned", "sanctioned",
    "remission"]
const VARIANTS := ["unsanctioned", "charged",
    "sanctioned", "serving", "remitted", "expired",
    "escalated", "dismissed", "no_sanction"]
const SUBJECT_KINDS := ["core_state_entry",
    "mode_entry", "menu_surface", "world_state",
    "transition_prompt", "none"]
const AUTHORITY_KINDS := ["core_designation",
    "mode_category", "menu_designation",
    "world_state", "transition_state", "none"]
const KINDS := ["fixed", "scaled", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "re_examined",
    "prioritised", "divided", "merged",
    "released", "left_unsanctioned", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "title_menu_surfaces/remission":
        "no remission title/menu sanction interim: title and menu surfaces stand unsanctioned, charged, sanctioned, serving, expired, escalated or dismissed and no remission trigger is rowed there",
    "core_transition_prompts/sanctioned":
        "no sanctioned core-transition sanction interim: core transition prompts stand unsanctioned or no-sanction and no sanctioned transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "sanctioned subject stated (core state entry, mode entry, menu surface, world state or transition prompt as rowed); absence of a sanctioned subject stated in words, interim"
                var authority := "sanctioning authority stated (sanctioning core designation, mode category, world state or transition state as rowed), exactly as rowed and never assumed; a case sanctioned by an unrowed authority is refused; absence stated in words, interim"
                var trigger := "sanction trigger named in words, never blended or unnamed; a case accepted beyond an unrowed trigger is refused; absence stated in words, interim"
                var kind := "sanction kind named in words, never a blended or unnamed kind; absence of a sanction kind stated in words, interim"
                var severity := "severity or amount stated exactly as rowed; a severity outcome invented contrary to rows is refused; absence stated in words, interim"
                var duration := "sanction duration named in words, never blended or unnamed, and serving presentation only where rowed; absence stated in words, interim"
                var remission := "remission rule stated exactly as rowed, whether the sanctioned case is restored, narrowed, released or left standing; absence stated in words, interim"
                var display := "sanction display rule stated exactly; a live sanction displayed for a case whose rowed sanction was remitted is refused, interim"
                var recording := "sanction recording stated: charge, sanction, serving, remission, expiry, escalation and dismissal recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unsanctioned":
                    subject = "subject unsanctioned before any rowed charge, no sanction standing; unsanctioned distinct from charged, sanctioned and no-sanction, interim"
                elif variant == "charged":
                    trigger = "case charged only on the rowed sanction trigger by the rowed authority, sanction not yet imposed; charged distinct from unsanctioned and sanctioned, interim"
                elif variant == "sanctioned":
                    severity = "case sanctioned only where the rowed authority imposes the rowed severity or amount on a charged case; sanctioned strictly apart from charged, serving and unsanctioned, interim"
                elif variant == "serving":
                    duration = "case serving only where the rowed duration is being served under a live sanction; serving strictly apart from merely sanctioned and remitted, interim"
                elif variant == "remitted":
                    remission = "case remitted only where the rowed remission rule fires on a live sanction, case restored, narrowed, released or left standing as rowed; remitted never presented merely expired, dismissed or no-sanction, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed sanction duration runs out on a live sanction; expired strictly apart from remitted and escalated, interim"
                elif variant == "escalated":
                    severity = "case escalated only where the rowed escalation trigger fires, sanctioned cases held, re-examined, prioritised, divided, merged, released or left unsanctioned as rowed; escalated strictly apart from expired and dismissed, interim"
                elif variant == "dismissed":
                    trigger = "case dismissed only where the rowed authority dismisses a charged or escalated case under the rowed handling; dismissed never presented no-sanction or unsanctioned, whether or not such a state was rowed, and distinct from escalated, interim"
                elif variant == "no_sanction":
                    subject = "no sanctioned subject at all, stated in words; the surface prints its no-sanction row explicitly"
                    authority = "no sanctioning authority, stated in words"
                    trigger = "no sanction trigger, stated in words"
                    kind = "no sanction kind, stated in words"
                    severity = "no severity or amount, stated in words"
                    duration = "no sanction duration, stated in words"
                    remission = "no remission rule, stated in words"
                    display = "no sanction display rule, stated in words"
                    recording = "no sanction record: only the no-sanction row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "sanctioned_subject": subject,
                    "sanctioning_authority": authority,
                    "sanction_trigger": trigger,
                    "sanction_kind": kind,
                    "severity_or_amount": severity,
                    "sanction_duration": duration,
                    "remission_rule": remission,
                    "sanction_display_rule": display,
                    "sanction_recording": recording,
                    "presentation": "unsanctioned, charged, sanctioned, serving, remitted, expired, escalated, dismissed and no-sanction distinguishable where rowed, with sanctioning authority, sanction trigger, sanction kind, severity or amount, sanction duration and remission rule shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, authority, sanction trigger, sanction kind, severity or amount, sanction duration, remission rule, display rule and recording verbatim or print the recomputation point; dismissed never becomes no-sanction and remitted never becomes merely expired across a crossing, interim",
                    "distinction": "unsanctioned/charged, charged/sanctioned, sanctioned/serving, serving/remitted, remitted/expired, expired/escalated, escalated/dismissed, dismissed/no-sanction and sanctioned/unsanctioned distinct, interim",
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
        authority: String, authority_kind: String,
        kind: String, trigger_rule: String,
        severity_percent: int, duration_rule: String,
        remission_trigger: String,
        expiry_trigger: String,
        escalation_trigger: String,
        handling: String,
        display_rule: String, recording: String,
        unsanctioned_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not AUTHORITY_KINDS.has(authority_kind):
        return {"ok": false,
            "reason": "unrowed authority kind"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed sanction kind"}
    if not HANDLINGS.has(handling):
        return {"ok": false,
            "reason": "unrowed dismissed/escalated handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_sanction := subject_kind == "none"
    if no_sanction:
        if _named(subject) or _named(authority) \
                or authority_kind != "none" \
                or kind != "none" \
                or handling != "none" \
                or unsanctioned_rowed \
                or severity_percent != 0 \
                or not entries.is_empty() \
                or _named(trigger_rule) \
                or _named(duration_rule) \
                or _named(remission_trigger) \
                or _named(expiry_trigger) \
                or _named(escalation_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-sanction row carrying subject, authority, kind, unsanctioned state, severity, entries or rules refused: absence stated, never blank, never collapsed into unsanctioned"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "sanctioned subject required"}
        if not _named(authority) \
                or authority_kind == "none":
            return {"ok": false,
                "reason": "sanctioning authority required: a case sanctioned by an unrowed authority refused"}
        if kind == "none":
            return {"ok": false,
                "reason": "sanction kind required"}
        if not _basis_ok(trigger_rule):
            return {"ok": false,
                "reason": "sanction trigger with basis in words required: a case accepted beyond an unrowed trigger refused"}
        if not _basis_ok(duration_rule):
            return {"ok": false,
                "reason": "sanction duration with basis in words required: serving presented only where rowed"}
        if handling == "none":
            return {"ok": false,
                "reason": "dismissed/escalated handling required: severity outcome invented contrary to rows refused"}
        if kind == "fixed" and severity_percent != 100:
            return {"ok": false,
                "reason": "fixed kind requires rowed severity of one hundred percent: severity outcome invented contrary to rows refused"}
        if (kind == "scaled" or kind == "shared") \
                and (severity_percent < 1 \
                    or severity_percent > 99):
            return {"ok": false,
                "reason": "scaled or shared kind requires rowed severity percent from one to ninety-nine"}
        if (kind == "conditional" \
                or kind == "temporary") \
                and (severity_percent < 1 \
                    or severity_percent > 100):
            return {"ok": false,
                "reason": "conditional or temporary kind requires rowed severity percent from one to one hundred"}
        if surface == "title_menu_surfaces" \
                and _named(remission_trigger):
            return {"ok": false,
                "reason": "remission title/menu sanction refused interim: no remission trigger rowed there"}
        if surface != "title_menu_surfaces" \
                and not _basis_ok(remission_trigger):
            return {"ok": false,
                "reason": "remission trigger with basis in words required"}
        if not _basis_ok(escalation_trigger):
            return {"ok": false,
                "reason": "escalation trigger with basis in words required"}
        if (kind == "temporary" \
                or kind == "conditional") \
                and not _basis_ok(expiry_trigger):
            return {"ok": false,
                "reason": "expiry trigger with basis in words required for temporary or conditional kind"}
        if kind != "temporary" \
                and kind != "conditional" \
                and _named(expiry_trigger):
            return {"ok": false,
                "reason": "expiry trigger on a non-expiring kind refused: expired apart from remitted"}
    var seen_sanction := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var esanction := String(e.get("sanction_id", ""))
        var estate := String(e.get(
            "sanction_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(esanction) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, sanction, sanction state, display state and case required"}
        if edisplay in ["charged", "sanctioned",
                "serving", "escalated"] \
                and estate != edisplay:
            return {"ok": false,
                "reason": "live sanction entry displayed for a case whose rowed sanction was remitted or otherwise not in that state refused: remitted never presented charged, sanctioned, serving or escalated"}
        if edisplay in ["no_sanction",
                "unsanctioned"] and estate == "dismissed":
            return {"ok": false,
                "reason": "dismissed sanction displayed as merely no-sanction or unsanctioned refused: dismissed never presented no-sanction"}
        if edisplay == "expired" \
                and estate == "remitted":
            return {"ok": false,
                "reason": "remitted sanction displayed as merely expired refused: remitted strictly apart from expired"}
        if seen_sanction.has(esanction) \
                and String(seen_sanction[esanction]) \
                    != ecase \
                and handling != "merged":
            return {"ok": false,
                "reason": "sanction silently shared by a second differing case refused: row merged handling or resolve explicitly"}
        seen_sanction[esanction] = ecase
    var initial_state := "unsanctioned"
    if no_sanction:
        initial_state = "no_sanction"
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind,
        "authority": authority,
        "authority_kind": authority_kind,
        "kind": kind,
        "trigger_rule": trigger_rule,
        "severity_percent": severity_percent,
        "duration_rule": duration_rule,
        "remission_trigger": remission_trigger,
        "expiry_trigger": expiry_trigger,
        "escalation_trigger": escalation_trigger,
        "handling": handling,
        "display_rule": display_rule,
        "recording": recording,
        "unsanctioned_rowed": unsanctioned_rowed,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "state": initial_state,
        "imposed_percent": 0,
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    return String(_records[rid]["state"])


func severity_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["severity_percent"])


func imposed_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["imposed_percent"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"authority": String(r["authority"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "severity_percent": int(r["severity_percent"]),
        "imposed_percent": int(r["imposed_percent"])}


func charge_case(rid: String, authority: String,
        trigger_rule: String,
        severity_percent: int,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-sanction row cannot be charged"}
    if String(r["surface"]) \
            == "core_transition_prompts":
        return {"ok": false,
            "reason": "sanctioned core-transition sanction refused interim: no sanctioned transition rowed there"}
    if String(r["state"]) not in ["unsanctioned",
            "dismissed"]:
        return {"ok": false,
            "reason": "charging begins only from unsanctioned or dismissed re-examination: charged apart from sanctioned and remitted"}
    if authority != String(r["authority"]):
        return {"ok": false,
            "reason": "case sanctioned by an unrowed authority refused"}
    if trigger_rule != String(r["trigger_rule"]) \
            or severity_percent \
                > int(r["severity_percent"]):
        return {"ok": false,
            "reason": "case accepted beyond an unrowed trigger refused: trigger and severity are the rowed ones"}
    if severity_percent < 1:
        return {"ok": false,
            "reason": "charging at no severity refused: charged apart from unsanctioned"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "severity outcome invented contrary to rows refused: handling is the rowed handling"}
    r["state"] = "charged"
    r["events"].append("charged")
    return {"ok": true, "variant": present(rid),
        "severity_percent": severity_percent}


func impose_sanction(rid: String, authority: String,
        imposed_percent: int,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "charged":
        return {"ok": false,
            "reason": "sanction imposed only from charged: sanctioned strictly apart from merely unsanctioned, dismissed and serving"}
    if authority != String(r["authority"]):
        return {"ok": false,
            "reason": "case sanctioned by an unrowed authority refused"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "severity outcome invented contrary to rows refused: handling is the rowed handling"}
    if imposed_percent < 1 \
            or imposed_percent \
                > int(r["severity_percent"]):
        return {"ok": false,
            "reason": "severity outcome invented contrary to rows refused: imposed severity never beyond the rowed severity"}
    r["imposed_percent"] = imposed_percent
    r["state"] = "sanctioned"
    r["events"].append("sanctioned")
    return {"ok": true, "variant": present(rid),
        "imposed_percent": imposed_percent,
        "remainder_percent": 100 - imposed_percent}


func begin_serving(rid: String,
        authority: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "sanctioned":
        return {"ok": false,
            "reason": "serving begins only from sanctioned: serving strictly apart from merely charged, remitted and expired"}
    if authority != String(r["authority"]):
        return {"ok": false,
            "reason": "case serving under an unrowed authority refused"}
    r["state"] = "serving"
    r["events"].append("serving")
    return {"ok": true, "variant": present(rid)}


func dismiss_case(rid: String, authority: String,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) not in ["charged",
            "escalated"]:
        return {"ok": false,
            "reason": "dismissal only from charged or escalated: dismissed apart from unsanctioned, serving and no-sanction"}
    if authority != String(r["authority"]):
        return {"ok": false,
            "reason": "case dismissed by an unrowed authority refused"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "severity outcome invented contrary to rows refused: handling is the rowed handling"}
    r["state"] = "dismissed"
    r["events"].append("dismissed")
    return {"ok": true, "variant": present(rid),
        "outcome": handling,
        "unsanctioned_rowed": bool(r["unsanctioned_rowed"])}


func escalate_sanction(rid: String,
        trigger_text: String,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if trigger_text \
            != String(r["escalation_trigger"]):
        return {"ok": false,
            "reason": "case escalated by an unrowed trigger refused"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "severity outcome invented contrary to rows refused: handling is the rowed handling"}
    var state := String(r["state"])
    if state not in ["charged", "sanctioned",
            "serving"]:
        return {"ok": false,
            "reason": "escalation only from a live charge or sanction: escalated apart from unsanctioned, remitted, expired and dismissed"}
    r["state"] = "escalated"
    r["events"].append("escalated")
    return {"ok": true, "variant": present(rid),
        "outcome": handling}


func remit_sanction(rid: String,
        trigger_text: String,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "title_menu_surfaces":
        return {"ok": false,
            "reason": "remission title/menu sanction refused interim: no remission trigger rowed there"}
    if trigger_text \
            != String(r["remission_trigger"]):
        return {"ok": false,
            "reason": "case remitted by an unrowed trigger refused"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "severity outcome invented contrary to rows refused: handling is the rowed handling"}
    var state := String(r["state"])
    if state not in ["sanctioned", "serving"]:
        return {"ok": false,
            "reason": "remission only from a live sanction: remitted apart from unsanctioned, charged, expired, escalated and dismissed"}
    r["state"] = "remitted"
    r["events"].append("remitted")
    return {"ok": true, "variant": present(rid),
        "outcome": handling}


func expire_sanction(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) not in ["temporary",
            "conditional"]:
        return {"ok": false,
            "reason": "expiry on a non-expiring kind refused: expired apart from remitted"}
    if trigger_text != String(r["expiry_trigger"]):
        return {"ok": false,
            "reason": "case expired by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["sanctioned", "serving"]:
        return {"ok": false,
            "reason": "expiry only from a live sanction: expired apart from unsanctioned, charged and dismissed"}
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
        var authority_kind := String(r.get(
            "authority_kind", ""))
        var kind := String(r.get("kind", ""))
        var state := String(r.get("state", ""))
        var variant := String(r.get("variant", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not AUTHORITY_KINDS.has(authority_kind) \
                or not KINDS.has(kind) \
                or not VARIANTS.has(state):
            return {"ok": false,
                "reason": "forged unrowed subject kind, authority kind, kind or state refused"}
        if subject_kind == "none":
            if state != "no_sanction" \
                    or variant == "unsanctioned":
                return {"ok": false,
                    "reason": "forged no-sanction carrying a state or presented unsanctioned refused"}
        else:
            if state == "dismissed" \
                    and variant in ["no_sanction",
                        "unsanctioned"]:
                return {"ok": false,
                    "reason": "forged dismissed sanction returning as merely no-sanction or unsanctioned after save/load refused: dismissed never presented no-sanction"}
            if state == "remitted" \
                    and variant == "expired":
                return {"ok": false,
                    "reason": "forged remitted sanction presented merely expired after save/load refused"}
            if state == "sanctioned" \
                    and variant == "serving":
                return {"ok": false,
                    "reason": "forged merely sanctioned case presented serving after save/load refused"}
            if state == "charged" \
                    and variant == "sanctioned":
                return {"ok": false,
                    "reason": "forged merely charged case presented sanctioned after save/load refused"}
            if variant != "" and variant != state:
                return {"ok": false,
                    "reason": "forged sanction variant contradicting its rowed state after save/load refused"}
            if String(r.get("surface", "")) \
                    == "title_menu_surfaces" \
                    and state == "remitted":
                return {"ok": false,
                    "reason": "forged remission title/menu sanction refused: no remission trigger rowed there"}
            if String(r.get("surface", "")) \
                    == "core_transition_prompts" \
                    and state in ["charged",
                        "sanctioned", "serving",
                        "remitted", "expired",
                        "escalated", "dismissed"]:
                return {"ok": false,
                    "reason": "forged sanctioned core-transition sanction refused: no sanctioned transition rowed there"}
            if not _named(String(r.get(
                    "authority", ""))):
                return {"ok": false,
                    "reason": "forged unrowed authority refused"}
            if not _basis_ok(String(r.get(
                    "trigger_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed trigger refused"}
            if not _basis_ok(String(r.get(
                    "duration_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed sanction duration refused"}
            if not HANDLINGS.has(String(r.get(
                    "handling", ""))) \
                    or String(r.get(
                        "handling", "")) == "none":
                return {"ok": false,
                    "reason": "forged severity outcome invented contrary to rows refused"}
            if kind == "fixed" \
                    and int(r.get(
                        "severity_percent", 0)) != 100:
                return {"ok": false,
                    "reason": "forged fixed kind without fixed severity refused"}
            if int(r.get("imposed_percent", 0)) \
                    > int(r.get("severity_percent", 0)):
                return {"ok": false,
                    "reason": "forged imposed severity beyond the rowed severity refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var esanction := String(e.get(
                    "sanction_id", ""))
                var estate := String(e.get(
                    "sanction_state", ""))
                var edisplay := String(e.get(
                    "display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay in ["charged",
                        "sanctioned", "serving",
                        "escalated"] \
                        and estate != edisplay:
                    return {"ok": false,
                        "reason": "forged live sanction entry displayed over a remitted rowed sanction refused"}
                if edisplay in ["no_sanction",
                        "unsanctioned"] \
                        and estate == "dismissed":
                    return {"ok": false,
                        "reason": "forged dismissed sanction displayed as merely no-sanction refused"}
                if edisplay == "expired" \
                        and estate == "remitted":
                    return {"ok": false,
                        "reason": "forged remitted sanction displayed as merely expired refused"}
                if seen.has(esanction) \
                        and String(seen[esanction]) != ecase \
                        and String(r.get(
                            "handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared sanction hazard refused"}
                seen[esanction] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
