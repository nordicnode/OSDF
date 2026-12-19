extends RefCounted

## Prompt 1.48 sole owner: core attestation forms.
## Host Prompt 1.47 cited, restated none. Template
## Prompt 70.79 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.79 and VERIFY-84-01-F15-1-48-attestation.
## Registers 140.64/444.61 cited by label only.
## Delegation (83) and authority (52),
## obligation (53) and custody (61), identity
## (58) and failure (47), absence (43),
## signalling (77), cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no attestation, verification,
## evidence or dispute token at all in
## announcements, d_init, init, interface or
## world_gen text. It names no attested subject,
## attestor, attestation kind, evidence basis,
## verification method, attestation expiry or
## revocation trigger, dispute handling,
## attestation display rule or attestation
## recording rule for core surfaces, so no
## classic attestation rule is claimed. No
## invented classic attestation behaviour and no
## v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying verified for a case whose
## rowed attestation was revoked while a second
## case silently shares that verification is
## refused (verified, attested or disputed
## display over a revoked or otherwise
## non-matching rowed attestation, and one
## verification silently shared across differing
## cases unless merged dispute handling is
## rowed); a revoked core attestation returning
## as merely no-attestation after save/load
## where no no-attestation state was rowed is
## refused at definition, display and forged
## reload, and revoked is never presented
## no-attestation or unattested whether or not
## such a state was rowed. A case attested by
## an unrowed attestor, accepted beyond an
## unrowed evidence basis, or given dispute
## handling invented contrary to rows is
## refused. Unattested, attesting, attested,
## verified, disputed, revoking, revoked,
## expired and no-attestation never collapse.

const VERIFY_ROW := "VERIFY-84-01-F15-1-48-attestation"
const TEMPLATE_OWNER := "70.79"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_state_lists",
    "mode_transitions",
    "entity_item_totals",
    "calendar_season_totals",
    "pause_speed_states",
    "save_totals"]
const TRANSITIONS := ["unattested", "attested",
    "revocation"]
const VARIANTS := ["unattested", "attesting",
    "attested", "verified", "disputed",
    "revoking", "revoked", "expired",
    "no_attestation"]
const SUBJECT_KINDS := ["core_state_entry",
    "mode_action", "entity_entry",
    "calendar_entry", "standing_core_list",
    "none"]
const ATTESTORS := ["core_definition",
    "mode_state", "calendar_state",
    "save_category", "none"]
const KINDS := ["certified", "partial",
    "witnessed", "corroborated", "temporary",
    "none"]
const DISPUTE_HANDLINGS := ["held", "suspended",
    "re_verified", "merged", "released",
    "left_unattested", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "calendar_season_totals/revocation":
        "no revocation calendar/season attestation interim: calendar and season totals stand unattested, attesting, attested, verified, disputed or expired and no revocation trigger is rowed there",
    "pause_speed_states/attested":
        "no attested pause/speed attestation interim: pause and speed states stand unattested or no-attestation and no attested transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "attested subject stated (core state entry, mode action, entity entry, calendar entry or standing core list as rowed); absence of an attested subject stated in words, interim"
                var attestor := "attestor stated (core state definition, mode state, calendar state or save category as rowed), exactly as rowed and never assumed; absence of an attestor stated in words, interim"
                var kind := "attestation kind named in words, never a blended or unnamed kind; absence of an attestation kind stated in words, interim"
                var evidence := "evidence basis named in words, never a blended or unnamed basis; a case accepted beyond an unrowed evidence basis is refused; absence stated in words, interim"
                var verification := "verification method named in words, never a blended or unnamed method, and verified presentation only where rowed; absence stated in words, interim"
                var trigger := "attestation expiry or revocation trigger stated exactly as rowed, and when a case counts as revoked rather than revoking or expired rather than revoked; absence stated in words, interim"
                var dispute := "dispute handling stated exactly as rowed, how a dispute is raised, heard and settled; dispute handling invented contrary to rows is refused; absence stated in words, interim"
                var display := "attestation display rule stated exactly; verified displayed for a case whose rowed attestation was revoked is refused, interim"
                var recording := "attestation recording stated: attestation, verification, dispute, revocation and expiry recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unattested":
                    subject = "subject unattested before any rowed attestation, no attestor standing; unattested distinct from attesting, attested and no-attestation, interim"
                elif variant == "attesting":
                    attestor = "case attesting only by the rowed attestor on the rowed rule, evidence basis and verification method already rowed, attestation not yet complete; attesting distinct from unattested and attested, interim"
                elif variant == "attested":
                    attestor = "case attested only by the rowed attestor on the rowed evidence basis, never by display accident or an unrowed attestor; attested strictly apart from verified and unattested, interim"
                elif variant == "verified":
                    verification = "case verified only where the rowed verification method has been applied to an attested case; verified strictly apart from merely attested and from disputed, interim"
                elif variant == "disputed":
                    dispute = "case disputed only where a dispute is raised as rowed against an attested or verified case, held, suspended, re-verified, merged, released or left unattested as rowed; disputed distinct from verified and revoking, interim"
                elif variant == "revoking":
                    trigger = "case revoking only on the rowed revocation trigger while the attestation still stands, standing withdrawn only as rowed; revoking distinct from disputed and revoked, interim"
                elif variant == "revoked":
                    trigger = "case revoked only where the rowed revocation completes, attestation withdrawn; revoked never presented no-attestation or unattested, whether or not such a state was rowed, and distinct from expired, interim"
                elif variant == "expired":
                    trigger = "case expired only where the rowed expiry trigger fires on a temporary attestation, attestation lapsing without revocation; expired distinct from revoked and no-attestation, interim"
                elif variant == "no_attestation":
                    subject = "no attested subject at all, stated in words; the surface prints its no-attestation row explicitly"
                    attestor = "no attestor, stated in words"
                    kind = "no attestation kind, stated in words"
                    evidence = "no evidence basis, stated in words"
                    verification = "no verification method, stated in words"
                    trigger = "no expiry or revocation trigger, stated in words"
                    dispute = "no dispute handling, stated in words"
                    display = "no attestation display rule, stated in words"
                    recording = "no attestation record: only the no-attestation row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "attested_subject": subject,
                    "attestor": attestor,
                    "attestation_kind": kind,
                    "evidence_basis": evidence,
                    "verification_method": verification,
                    "expiry_or_revocation_trigger": trigger,
                    "dispute_handling": dispute,
                    "attestation_display_rule": display,
                    "attestation_recording": recording,
                    "presentation": "unattested, attesting, attested, verified, disputed, revoking, revoked, expired and no-attestation distinguishable where rowed, with attestor, kind, evidence basis, verification method and dispute handling shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, attestor, kind, evidence basis, verification method, expiry or revocation trigger, dispute handling, display rule and recording verbatim or print the recomputation point; revoked never becomes no-attestation and verified never becomes merely attested across a crossing, interim",
                    "distinction": "unattested/attesting, attesting/attested, attested/verified, verified/disputed, disputed/revoking, revoking/revoked, revoked/expired, expired/no-attestation and attested/unattested distinct, interim",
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
        attestor: String, kind: String,
        evidence_rule: String,
        evidence_percent: int,
        verification_method: String,
        dispute_handling: String,
        revocation_trigger: String,
        expiry_trigger: String,
        display_rule: String, recording: String,
        unattested_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not ATTESTORS.has(attestor):
        return {"ok": false,
            "reason": "unrowed attestor"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed attestation kind"}
    if not DISPUTE_HANDLINGS.has(dispute_handling):
        return {"ok": false,
            "reason": "unrowed dispute handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_attestation := subject_kind == "none"
    if no_attestation:
        if _named(subject) or attestor != "none" \
                or kind != "none" \
                or dispute_handling != "none" \
                or unattested_rowed \
                or evidence_percent != 0 \
                or not entries.is_empty() \
                or _named(evidence_rule) \
                or _named(verification_method) \
                or _named(revocation_trigger) \
                or _named(expiry_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-attestation row carrying subject, attestor, kind, unattested state, evidence, entries or rules refused: absence stated, never blank, never collapsed into unattested"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "attested subject required"}
        if attestor == "none":
            return {"ok": false,
                "reason": "attestor required: a case attested by an unrowed attestor refused"}
        if kind == "none":
            return {"ok": false,
                "reason": "attestation kind required"}
        if not _basis_ok(evidence_rule):
            return {"ok": false,
                "reason": "evidence basis with basis in words required: a case accepted beyond an unrowed evidence basis refused"}
        if not _basis_ok(verification_method):
            return {"ok": false,
                "reason": "verification method with basis in words required: verified presented only where rowed"}
        if dispute_handling == "none":
            return {"ok": false,
                "reason": "dispute handling required: dispute handling invented contrary to rows refused"}
        if kind == "certified" \
                and evidence_percent != 100:
            return {"ok": false,
                "reason": "certified kind requires rowed evidence of one hundred percent: evidence invented contrary to rows refused"}
        if (kind == "partial" \
                or kind == "corroborated") \
                and (evidence_percent < 1 \
                    or evidence_percent > 99):
            return {"ok": false,
                "reason": "partial or corroborated kind requires rowed evidence percent from one to ninety-nine"}
        if (kind == "witnessed" \
                or kind == "temporary") \
                and (evidence_percent < 1 \
                    or evidence_percent > 100):
            return {"ok": false,
                "reason": "witnessed or temporary kind requires rowed evidence percent from one to one hundred"}
        if surface == "calendar_season_totals" \
                and _named(revocation_trigger):
            return {"ok": false,
                "reason": "revocation calendar/season attestation refused interim: no revocation trigger rowed there"}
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
    var seen_verification := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var ever := String(e.get(
            "verification_id", ""))
        var estate := String(e.get(
            "attestation_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(ever) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, verification, attestation state, display state and case required"}
        if edisplay in ["attested", "verified",
                "disputed"] and estate != edisplay:
            return {"ok": false,
                "reason": "verified entry displayed for a case whose rowed attestation was revoked or otherwise not in that state refused: revoked never presented attested, verified or disputed"}
        if edisplay in ["no_attestation",
                "unattested"] and estate == "revoked":
            return {"ok": false,
                "reason": "revoked attestation displayed as merely no-attestation or unattested refused: revoked never presented no-attestation"}
        if seen_verification.has(ever) \
                and String(seen_verification[ever]) \
                    != ecase \
                and dispute_handling != "merged":
            return {"ok": false,
                "reason": "verification silently shared by a second differing case refused: row merged dispute handling or resolve explicitly"}
        seen_verification[ever] = ecase
    var initial_state := "unattested"
    if no_attestation:
        initial_state = "no_attestation"
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind,
        "attestor": attestor, "kind": kind,
        "evidence_rule": evidence_rule,
        "evidence_percent": evidence_percent,
        "verification_method": verification_method,
        "dispute_handling": dispute_handling,
        "revocation_trigger": revocation_trigger,
        "expiry_trigger": expiry_trigger,
        "display_rule": display_rule,
        "recording": recording,
        "unattested_rowed": unattested_rowed,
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


func evidence_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["evidence_percent"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"attestor": String(r["attestor"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "evidence_percent": int(r["evidence_percent"])}


func begin_attestation(rid: String,
        attestor: String, evidence_rule: String,
        evidence_percent: int,
        dispute_handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-attestation row cannot attest"}
    if String(r["surface"]) \
            == "pause_speed_states":
        return {"ok": false,
            "reason": "attested pause/speed attestation refused interim: no attested transition rowed there"}
    if String(r["state"]) != "unattested":
        return {"ok": false,
            "reason": "attestation begins only from unattested: attesting apart from attested and revoked"}
    if attestor != String(r["attestor"]):
        return {"ok": false,
            "reason": "case attested by an unrowed attestor refused"}
    if evidence_rule != String(r["evidence_rule"]) \
            or evidence_percent \
                > int(r["evidence_percent"]):
        return {"ok": false,
            "reason": "case accepted beyond an unrowed evidence basis refused: evidence is the rowed basis"}
    if evidence_percent < 1:
        return {"ok": false,
            "reason": "attestation on no evidence refused: attesting apart from unattested"}
    if dispute_handling \
            != String(r["dispute_handling"]):
        return {"ok": false,
            "reason": "dispute handling invented contrary to rows refused: dispute handling is the rowed handling"}
    r["state"] = "attesting"
    r["events"].append("attesting")
    return {"ok": true, "variant": present(rid),
        "evidence_percent": evidence_percent}


func complete_attestation(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "attesting":
        return {"ok": false,
            "reason": "attestation completes only from attesting: attested apart from attesting and verified"}
    r["state"] = "attested"
    r["events"].append("attested")
    return {"ok": true, "variant": present(rid)}


func verify_attestation(rid: String,
        verification_method: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "attested":
        return {"ok": false,
            "reason": "verification only of an attested case: verified strictly apart from merely attested, and an unattested or revoked case is never presented verified"}
    if verification_method \
            != String(r["verification_method"]):
        return {"ok": false,
            "reason": "case verified by an unrowed verification method refused: verified presentation only where rowed"}
    r["state"] = "verified"
    r["events"].append("verified")
    return {"ok": true, "variant": present(rid),
        "verification_method": verification_method}


func dispute_attestation(rid: String,
        dispute_handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    var state := String(r["state"])
    if state not in ["attested", "verified"]:
        return {"ok": false,
            "reason": "dispute only against an attested or verified case: disputed apart from unattested and revoked"}
    if dispute_handling \
            != String(r["dispute_handling"]):
        return {"ok": false,
            "reason": "dispute handling invented contrary to rows refused: dispute handling is the rowed handling"}
    r["state"] = "disputed"
    r["events"].append("disputed")
    return {"ok": true, "variant": present(rid),
        "outcome": dispute_handling}


func settle_dispute(rid: String,
        verification_method: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "disputed":
        return {"ok": false,
            "reason": "dispute settles only from disputed: disputed apart from verified and revoking"}
    var handling := String(r["dispute_handling"])
    if handling == "left_unattested":
        r["state"] = "unattested"
    elif handling == "re_verified":
        if verification_method \
                != String(r["verification_method"]):
            return {"ok": false,
                "reason": "dispute re-verified by an unrowed verification method refused"}
        r["state"] = "verified"
    else:
        r["state"] = "attested"
    r["events"].append("settled:" + String(r["state"]))
    return {"ok": true, "variant": present(rid),
        "outcome": handling}


func begin_revocation(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "calendar_season_totals":
        return {"ok": false,
            "reason": "revocation calendar/season attestation refused interim: no revocation trigger rowed there"}
    if trigger_text != String(r["revocation_trigger"]):
        return {"ok": false,
            "reason": "case revoked by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["attested", "verified",
            "disputed"]:
        return {"ok": false,
            "reason": "revocation only from attested, verified or disputed: revoked apart from unattested and expired"}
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
        "unattested_rowed": bool(r["unattested_rowed"])}


func expire_attestation(rid: String,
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
    if state not in ["attested", "verified"]:
        return {"ok": false,
            "reason": "expiry only from a live temporary attestation: expired apart from unattested and disputed"}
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
        var attestor := String(r.get("attestor", ""))
        var kind := String(r.get("kind", ""))
        var state := String(r.get("state", ""))
        var variant := String(r.get("variant", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not ATTESTORS.has(attestor) \
                or not KINDS.has(kind) \
                or not VARIANTS.has(state):
            return {"ok": false,
                "reason": "forged unrowed subject kind, attestor, kind or state refused"}
        if subject_kind == "none":
            if state != "no_attestation" \
                    or variant == "unattested":
                return {"ok": false,
                    "reason": "forged no-attestation carrying a state or presented unattested refused"}
        else:
            if state == "revoked" \
                    and variant in ["no_attestation",
                        "unattested"]:
                return {"ok": false,
                    "reason": "forged revoked attestation returning as merely no-attestation or unattested after save/load refused: revoked never presented no-attestation"}
            if state == "attested" \
                    and variant == "verified":
                return {"ok": false,
                    "reason": "forged merely attested case presented verified after save/load refused"}
            if state == "expired" \
                    and variant == "revoked":
                return {"ok": false,
                    "reason": "forged expired attestation presented revoked after save/load refused"}
            if String(r.get("surface", "")) \
                    == "calendar_season_totals" \
                    and (state == "revoking" \
                        or state == "revoked"):
                return {"ok": false,
                    "reason": "forged revocation calendar/season attestation refused: no revocation trigger rowed there"}
            if String(r.get("surface", "")) \
                    == "pause_speed_states" \
                    and state in ["attesting",
                        "attested", "verified",
                        "disputed", "revoking",
                        "revoked", "expired"]:
                return {"ok": false,
                    "reason": "forged attested pause/speed attestation refused: no attested transition rowed there"}
            if not _basis_ok(String(r.get(
                    "evidence_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed evidence basis refused"}
            if not _basis_ok(String(r.get(
                    "verification_method", ""))):
                return {"ok": false,
                    "reason": "forged unrowed verification method refused"}
            if not DISPUTE_HANDLINGS.has(String(r.get(
                    "dispute_handling", ""))) \
                    or String(r.get(
                        "dispute_handling", "")) \
                        == "none":
                return {"ok": false,
                    "reason": "forged dispute handling invented contrary to rows refused"}
            if kind == "certified" \
                    and int(r.get(
                        "evidence_percent", 0)) != 100:
                return {"ok": false,
                    "reason": "forged certified kind without full evidence refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var ever := String(e.get(
                    "verification_id", ""))
                var estate := String(e.get(
                    "attestation_state", ""))
                var edisplay := String(e.get(
                    "display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay in ["attested",
                        "verified", "disputed"] \
                        and estate != edisplay:
                    return {"ok": false,
                        "reason": "forged verified entry displayed over a revoked rowed attestation refused"}
                if edisplay in ["no_attestation",
                        "unattested"] \
                        and estate == "revoked":
                    return {"ok": false,
                        "reason": "forged revoked attestation displayed as merely no-attestation refused"}
                if seen.has(ever) \
                        and String(seen[ever]) != ecase \
                        and String(r.get(
                            "dispute_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared verification hazard refused"}
                seen[ever] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
