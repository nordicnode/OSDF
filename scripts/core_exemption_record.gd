extends RefCounted

## Prompt 1.51 sole owner: core exemption forms.
## Host Prompt 1.50 cited, restated none. Template
## Prompt 70.82 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.82 and VERIFY-87-01-F15-1-51-exemption.
## Registers 140.67/444.64 cited by label only.
## Appeal (86), authority (52), obligation (53),
## identity (58), failure (47), absence (43),
## signalling (77), cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no exempt, waiver,
## eligibility or grantor token in announcements,
## d_init, init, interface or world_gen text. It
## names no exempted subject, exemption grantor,
## exemption kind, eligibility condition,
## exemption scope, duration or expiry rule,
## revocation trigger, exemption display rule or
## exemption recording rule for core surfaces, so
## no classic exemption rule is claimed. No
## invented classic exemption behaviour and no
## v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## display displaying a live exemption for a case
## whose rowed exemption was revoked while a
## second case silently shares that grant is
## refused (applying, exempt or partially-exempt
## display over a revoked or otherwise
## non-matching rowed exemption, and one grant
## silently shared across differing cases unless
## merged handling is rowed); a denied core
## exemption returning as merely no-exemption
## after save/load where none was rowed is
## refused at definition, display and forged
## reload, and denied is never presented
## no-exemption or unexempted whether or not such
## a state was rowed. A case exempted by an
## unrowed grantor, accepted beyond unrowed
## eligibility, or given a scope outcome invented
## contrary to rows is refused. Unexempted,
## applying, exempt, partially-exempt, expired,
## revoked, denied, lapsed and no-exemption never
## collapse; revoked is never merely expired and
## a partial waiver is never a full one.

const VERIFY_ROW := "VERIFY-87-01-F15-1-51-exemption"
const TEMPLATE_OWNER := "70.82"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["main_menu_entry",
    "embark_mode_transitions", "save_load_handling",
    "world_fortress_mode_entry",
    "core_settings_lists"]
const TRANSITIONS := ["unexempted", "exempted",
    "revocation"]
const VARIANTS := ["unexempted", "applying",
    "exempt", "partially_exempt", "expired",
    "revoked", "denied", "lapsed", "no_exemption"]
const SUBJECT_KINDS := ["mode_entry", "embark_step",
    "save_load_case", "mode_transition",
    "core_setting", "none"]
const GRANTOR_KINDS := ["prior_mode_state",
    "embark_designation", "save_category",
    "core_setting_state", "mode_category", "none"]
const KINDS := ["full", "partial", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["held", "reconsidered",
    "prioritised", "divided", "merged",
    "released", "left_unexempted", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "main_menu_entry/revocation":
        "no revocation main-menu exemption interim: main-menu entries stand unexempted, applying, exempt, partially-exempt, expired, denied or lapsed and no revocation trigger is rowed there",
    "core_settings_lists/exempted":
        "no exempted core-settings exemption interim: core settings lists stand unexempted or no-exemption and no exempted transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "exempted subject stated (mode entry, embark step, save or load case, mode transition or core setting as rowed); absence of an exempted subject stated in words, interim"
                var grantor := "exemption grantor stated (prior mode state, embark designation, save category or core setting state as rowed), exactly as rowed and never assumed; a case exempted by an unrowed grantor is refused; absence stated in words, interim"
                var kind := "exemption kind named in words, never a blended or unnamed kind; absence of an exemption kind stated in words, interim"
                var eligibility := "eligibility condition named in words, never blended or unnamed; a case accepted beyond unrowed eligibility is refused; absence stated in words, interim"
                var scope := "exemption scope stated exactly as rowed, which part is exempt and which part remains bound; a scope outcome invented contrary to rows is refused and a partial waiver is never read as a full one; absence stated in words, interim"
                var duration := "duration or expiry rule named in words, never blended or unnamed, and exempt presentation only where rowed; absence stated in words, interim"
                var revocation := "revocation trigger stated exactly as rowed, whether the exempted case is restored, narrowed, left exempt or returned to unexempted; absence stated in words, interim"
                var display := "exemption display rule stated exactly; a live exemption displayed for a case whose rowed exemption was revoked is refused, interim"
                var recording := "exemption recording stated: application, grant, partial grant, expiry, revocation, denial and lapse recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unexempted":
                    subject = "subject unexempted before any rowed exemption, no grantor standing; unexempted distinct from applying, exempt and no-exemption, interim"
                elif variant == "applying":
                    eligibility = "case applying only under the rowed eligibility condition to the rowed grantor, never by display accident or an unrowed grantor, grant not yet made; applying distinct from unexempted and exempt, interim"
                elif variant == "exempt":
                    scope = "case exempt only where the rowed grantor grants the full rowed scope under the rowed eligibility condition; exempt strictly apart from applying, partially-exempt and unexempted, interim"
                elif variant == "partially_exempt":
                    scope = "case partially-exempt only where the rowed grant covers part of the scope, the exempt part and the part still bound both stated; partially-exempt strictly apart from exempt and merely applying, interim"
                elif variant == "expired":
                    duration = "case expired only where the rowed duration or expiry rule runs out on a live exemption; expired strictly apart from revoked and lapsed, interim"
                elif variant == "revoked":
                    revocation = "case revoked only where the rowed revocation trigger fires on a live exemption, grant withdrawn as rowed; revoked never presented merely expired, no-exemption or unexempted, whether or not such a state was rowed, and distinct from denied, interim"
                elif variant == "denied":
                    eligibility = "case denied only where the rowed grantor refuses an applying case under the rowed eligibility condition; denied never presented no-exemption or unexempted, whether or not such a state was rowed, and distinct from lapsed, interim"
                elif variant == "lapsed":
                    duration = "case lapsed only where the rowed lapse trigger fires on a temporary exemption, exemption lapsing without revocation or denial; lapsed distinct from revoked, denied and no-exemption, interim"
                elif variant == "no_exemption":
                    subject = "no exempted subject at all, stated in words; the surface prints its no-exemption row explicitly"
                    grantor = "no exemption grantor, stated in words"
                    kind = "no exemption kind, stated in words"
                    eligibility = "no eligibility condition, stated in words"
                    scope = "no exemption scope, stated in words"
                    duration = "no duration or expiry rule, stated in words"
                    revocation = "no revocation trigger, stated in words"
                    display = "no exemption display rule, stated in words"
                    recording = "no exemption record: only the no-exemption row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "exempted_subject": subject,
                    "exemption_grantor": grantor,
                    "exemption_kind": kind,
                    "eligibility_condition": eligibility,
                    "exemption_scope": scope,
                    "duration_or_expiry_rule": duration,
                    "revocation_trigger": revocation,
                    "exemption_display_rule": display,
                    "exemption_recording": recording,
                    "presentation": "unexempted, applying, exempt, partially-exempt, expired, revoked, denied, lapsed and no-exemption distinguishable where rowed, with grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule and revocation trigger shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, grantor, exemption kind, eligibility condition, exemption scope, duration or expiry rule, revocation trigger, display rule and recording verbatim or print the recomputation point; denied never becomes no-exemption and revoked never becomes merely expired across a crossing, interim",
                    "distinction": "unexempted/applying, applying/exempt, exempt/partially-exempt, partially-exempt/expired, expired/revoked, revoked/denied, denied/lapsed, lapsed/no-exemption and exempt/unexempted distinct, interim",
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
        grantor: String, grantor_kind: String,
        kind: String, eligibility_rule: String,
        scope_percent: int, duration_rule: String,
        expiry_trigger: String,
        revocation_trigger: String,
        lapse_trigger: String,
        handling: String,
        display_rule: String, recording: String,
        unexempted_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not GRANTOR_KINDS.has(grantor_kind):
        return {"ok": false,
            "reason": "unrowed grantor kind"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed exemption kind"}
    if not HANDLINGS.has(handling):
        return {"ok": false,
            "reason": "unrowed denied/revoked handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_exemption := subject_kind == "none"
    if no_exemption:
        if _named(subject) or _named(grantor) \
                or grantor_kind != "none" \
                or kind != "none" \
                or handling != "none" \
                or unexempted_rowed \
                or scope_percent != 0 \
                or not entries.is_empty() \
                or _named(eligibility_rule) \
                or _named(duration_rule) \
                or _named(expiry_trigger) \
                or _named(revocation_trigger) \
                or _named(lapse_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-exemption row carrying subject, grantor, kind, unexempted state, scope, entries or rules refused: absence stated, never blank, never collapsed into unexempted"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "exempted subject required"}
        if not _named(grantor) \
                or grantor_kind == "none":
            return {"ok": false,
                "reason": "exemption grantor required: a case exempted by an unrowed grantor refused"}
        if kind == "none":
            return {"ok": false,
                "reason": "exemption kind required"}
        if not _basis_ok(eligibility_rule):
            return {"ok": false,
                "reason": "eligibility condition with basis in words required: a case accepted beyond unrowed eligibility refused"}
        if not _basis_ok(duration_rule):
            return {"ok": false,
                "reason": "duration or expiry rule with basis in words required: exempt presented only where rowed"}
        if handling == "none":
            return {"ok": false,
                "reason": "denied/revoked handling required: scope outcome invented contrary to rows refused"}
        if kind == "full" and scope_percent != 100:
            return {"ok": false,
                "reason": "full kind requires rowed scope of one hundred percent: scope outcome invented contrary to rows refused"}
        if (kind == "partial" or kind == "shared") \
                and (scope_percent < 1 \
                    or scope_percent > 99):
            return {"ok": false,
                "reason": "partial or shared kind requires rowed scope percent from one to ninety-nine: a partial waiver is never a full one"}
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope_percent < 1 \
                    or scope_percent > 100):
            return {"ok": false,
                "reason": "conditional or temporary kind requires rowed scope percent from one to one hundred"}
        if surface == "main_menu_entry" \
                and _named(revocation_trigger):
            return {"ok": false,
                "reason": "revocation main-menu exemption refused interim: no revocation trigger rowed there"}
        if surface != "main_menu_entry" \
                and not _basis_ok(revocation_trigger):
            return {"ok": false,
                "reason": "revocation trigger with basis in words required"}
        if (kind == "temporary" \
                or kind == "conditional") \
                and not _basis_ok(expiry_trigger):
            return {"ok": false,
                "reason": "expiry trigger with basis in words required for temporary or conditional kind"}
        if kind != "temporary" \
                and kind != "conditional" \
                and _named(expiry_trigger):
            return {"ok": false,
                "reason": "expiry trigger on a non-expiring kind refused: expired apart from revoked"}
        if kind == "temporary" \
                and not _basis_ok(lapse_trigger):
            return {"ok": false,
                "reason": "lapse trigger with basis in words required for temporary kind"}
        if kind != "temporary" \
                and _named(lapse_trigger):
            return {"ok": false,
                "reason": "lapse trigger on a non-temporary kind refused: lapsed apart from denied"}
    var seen_grant := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var egrant := String(e.get("grant_id", ""))
        var estate := String(e.get(
            "exemption_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(egrant) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, grant, exemption state, display state and case required"}
        if edisplay in ["applying", "exempt",
                "partially_exempt"] \
                and estate != edisplay:
            return {"ok": false,
                "reason": "live exemption entry displayed for a case whose rowed exemption was revoked or otherwise not in that state refused: revoked never presented applying, exempt or partially-exempt"}
        if edisplay in ["no_exemption",
                "unexempted"] and estate == "denied":
            return {"ok": false,
                "reason": "denied exemption displayed as merely no-exemption or unexempted refused: denied never presented no-exemption"}
        if edisplay == "expired" \
                and estate == "revoked":
            return {"ok": false,
                "reason": "revoked exemption displayed as merely expired refused: revoked strictly apart from expired"}
        if seen_grant.has(egrant) \
                and String(seen_grant[egrant]) \
                    != ecase \
                and handling != "merged":
            return {"ok": false,
                "reason": "grant silently shared by a second differing case refused: row merged handling or resolve explicitly"}
        seen_grant[egrant] = ecase
    var initial_state := "unexempted"
    if no_exemption:
        initial_state = "no_exemption"
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind,
        "grantor": grantor,
        "grantor_kind": grantor_kind,
        "kind": kind,
        "eligibility_rule": eligibility_rule,
        "scope_percent": scope_percent,
        "duration_rule": duration_rule,
        "expiry_trigger": expiry_trigger,
        "revocation_trigger": revocation_trigger,
        "lapse_trigger": lapse_trigger,
        "handling": handling,
        "display_rule": display_rule,
        "recording": recording,
        "unexempted_rowed": unexempted_rowed,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "state": initial_state,
        "granted_percent": 0,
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


func granted_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["granted_percent"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"grantor": String(r["grantor"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "scope_percent": int(r["scope_percent"]),
        "granted_percent": int(r["granted_percent"])}


func begin_application(rid: String, grantor: String,
        eligibility_rule: String,
        scope_percent: int,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-exemption row cannot apply"}
    if String(r["surface"]) \
            == "core_settings_lists":
        return {"ok": false,
            "reason": "exempted core-settings exemption refused interim: no exempted transition rowed there"}
    if String(r["state"]) not in ["unexempted",
            "denied"]:
        return {"ok": false,
            "reason": "applying begins only from unexempted or denied reconsideration: applying apart from exempt and revoked"}
    if grantor != String(r["grantor"]):
        return {"ok": false,
            "reason": "case exempted by an unrowed grantor refused"}
    if eligibility_rule \
            != String(r["eligibility_rule"]) \
            or scope_percent \
                > int(r["scope_percent"]):
        return {"ok": false,
            "reason": "case accepted beyond unrowed eligibility refused: eligibility and scope are the rowed ones"}
    if scope_percent < 1:
        return {"ok": false,
            "reason": "applying for no scope refused: applying apart from unexempted"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "scope outcome invented contrary to rows refused: handling is the rowed handling"}
    r["state"] = "applying"
    r["events"].append("applying")
    return {"ok": true, "variant": present(rid),
        "scope_percent": scope_percent}


func grant_exemption(rid: String, grantor: String,
        granted_percent: int,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "applying":
        return {"ok": false,
            "reason": "exemption granted only from applying: exempt and partially-exempt strictly apart from merely unexempted and from denied"}
    if grantor != String(r["grantor"]):
        return {"ok": false,
            "reason": "case exempted by an unrowed grantor refused"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "scope outcome invented contrary to rows refused: handling is the rowed handling"}
    if granted_percent < 1 \
            or granted_percent \
                > int(r["scope_percent"]):
        return {"ok": false,
            "reason": "scope outcome invented contrary to rows refused: granted scope never beyond the rowed scope"}
    r["granted_percent"] = granted_percent
    if String(r["kind"]) in ["partial", "shared"] \
            or granted_percent \
                < int(r["scope_percent"]):
        r["state"] = "partially_exempt"
    else:
        r["state"] = "exempt"
    r["events"].append(String(r["state"]))
    return {"ok": true, "variant": present(rid),
        "granted_percent": granted_percent,
        "bound_percent": 100 - granted_percent}


func deny_exemption(rid: String, grantor: String,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "applying":
        return {"ok": false,
            "reason": "exemption denied only from applying: denied apart from unexempted, exempt and revoked"}
    if grantor != String(r["grantor"]):
        return {"ok": false,
            "reason": "case denied by an unrowed grantor refused"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "scope outcome invented contrary to rows refused: handling is the rowed handling"}
    r["state"] = "denied"
    r["events"].append("denied")
    return {"ok": true, "variant": present(rid),
        "outcome": handling,
        "unexempted_rowed": bool(r["unexempted_rowed"])}


func revoke_exemption(rid: String,
        trigger_text: String,
        handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) == "main_menu_entry":
        return {"ok": false,
            "reason": "revocation main-menu exemption refused interim: no revocation trigger rowed there"}
    if trigger_text \
            != String(r["revocation_trigger"]):
        return {"ok": false,
            "reason": "case revoked by an unrowed trigger refused"}
    if handling != String(r["handling"]):
        return {"ok": false,
            "reason": "scope outcome invented contrary to rows refused: handling is the rowed handling"}
    var state := String(r["state"])
    if state not in ["exempt", "partially_exempt"]:
        return {"ok": false,
            "reason": "revocation only from a live exemption: revoked apart from unexempted, applying, expired, denied and lapsed"}
    r["state"] = "revoked"
    r["events"].append("revoked")
    return {"ok": true, "variant": present(rid),
        "outcome": handling}


func expire_exemption(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) not in ["temporary",
            "conditional"]:
        return {"ok": false,
            "reason": "expiry on a non-expiring kind refused: expired apart from revoked"}
    if trigger_text != String(r["expiry_trigger"]):
        return {"ok": false,
            "reason": "case expired by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["exempt", "partially_exempt"]:
        return {"ok": false,
            "reason": "expiry only from a live exemption: expired apart from unexempted, applying and denied"}
    r["state"] = "expired"
    r["events"].append("expired")
    return {"ok": true, "variant": present(rid)}


func lapse_exemption(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false,
            "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) != "temporary":
        return {"ok": false,
            "reason": "lapse on a non-temporary kind refused: lapsed apart from denied"}
    if trigger_text != String(r["lapse_trigger"]):
        return {"ok": false,
            "reason": "case lapsed by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["applying", "exempt",
            "partially_exempt"]:
        return {"ok": false,
            "reason": "lapse only from a live temporary exemption: lapsed apart from unexempted and revoked"}
    r["state"] = "lapsed"
    r["events"].append("lapsed")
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
        var grantor_kind := String(r.get(
            "grantor_kind", ""))
        var kind := String(r.get("kind", ""))
        var state := String(r.get("state", ""))
        var variant := String(r.get("variant", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not GRANTOR_KINDS.has(grantor_kind) \
                or not KINDS.has(kind) \
                or not VARIANTS.has(state):
            return {"ok": false,
                "reason": "forged unrowed subject kind, grantor kind, kind or state refused"}
        if subject_kind == "none":
            if state != "no_exemption" \
                    or variant == "unexempted":
                return {"ok": false,
                    "reason": "forged no-exemption carrying a state or presented unexempted refused"}
        else:
            if state == "denied" \
                    and variant in ["no_exemption",
                        "unexempted"]:
                return {"ok": false,
                    "reason": "forged denied exemption returning as merely no-exemption or unexempted after save/load refused: denied never presented no-exemption"}
            if state == "revoked" \
                    and variant == "expired":
                return {"ok": false,
                    "reason": "forged revoked exemption presented merely expired after save/load refused"}
            if state == "partially_exempt" \
                    and variant == "exempt":
                return {"ok": false,
                    "reason": "forged partial waiver presented as a full one after save/load refused"}
            if variant != "" and variant != state:
                return {"ok": false,
                    "reason": "forged exemption variant contradicting its rowed state after save/load refused"}
            if String(r.get("surface", "")) \
                    == "main_menu_entry" \
                    and state == "revoked":
                return {"ok": false,
                    "reason": "forged revocation main-menu exemption refused: no revocation trigger rowed there"}
            if String(r.get("surface", "")) \
                    == "core_settings_lists" \
                    and state in ["applying", "exempt",
                        "partially_exempt", "expired",
                        "revoked", "denied", "lapsed"]:
                return {"ok": false,
                    "reason": "forged exempted core-settings exemption refused: no exempted transition rowed there"}
            if not _named(String(r.get(
                    "grantor", ""))):
                return {"ok": false,
                    "reason": "forged unrowed grantor refused"}
            if not _basis_ok(String(r.get(
                    "eligibility_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed eligibility refused"}
            if not _basis_ok(String(r.get(
                    "duration_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed duration or expiry rule refused"}
            if not HANDLINGS.has(String(r.get(
                    "handling", ""))) \
                    or String(r.get(
                        "handling", "")) == "none":
                return {"ok": false,
                    "reason": "forged scope outcome invented contrary to rows refused"}
            if kind == "full" \
                    and int(r.get(
                        "scope_percent", 0)) != 100:
                return {"ok": false,
                    "reason": "forged full kind without full scope refused"}
            if int(r.get("granted_percent", 0)) \
                    > int(r.get("scope_percent", 0)):
                return {"ok": false,
                    "reason": "forged granted scope beyond the rowed scope refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var egrant := String(e.get(
                    "grant_id", ""))
                var estate := String(e.get(
                    "exemption_state", ""))
                var edisplay := String(e.get(
                    "display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay in ["applying", "exempt",
                        "partially_exempt"] \
                        and estate != edisplay:
                    return {"ok": false,
                        "reason": "forged live exemption entry displayed over a revoked rowed exemption refused"}
                if edisplay in ["no_exemption",
                        "unexempted"] \
                        and estate == "denied":
                    return {"ok": false,
                        "reason": "forged denied exemption displayed as merely no-exemption refused"}
                if edisplay == "expired" \
                        and estate == "revoked":
                    return {"ok": false,
                        "reason": "forged revoked exemption displayed as merely expired refused"}
                if seen.has(egrant) \
                        and String(seen[egrant]) != ecase \
                        and String(r.get(
                            "handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared grant hazard refused"}
                seen[egrant] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
