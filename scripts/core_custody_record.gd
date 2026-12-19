extends RefCounted

## Prompt 1.25 sole owner: core custody forms.
## Host Prompt 1.24 cited, restated none. Template
## Prompt 70.56 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.56 and VERIFY-61-01-F15-1-25-custody.
## Registers 140.41/444.38 cited by label only.
## Identity (37/58), aggregation (46), precedence
## (35), failure (47), provenance (48),
## equivalence (49), selection (50), topology (51),
## authority (52), obligation (53), risk (54),
## cost (55), capacity (56), reversibility (57),
## representation (59) and dependency (60) cited
## by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names custody only in the
## SETUP_RECLAIM embark bind, the
## AGREEMENT_ABANDONED announcement and
## POSSESSED_TANTRUM; no general holder, custody
## kind, acquisition, transfer/handover, loss,
## seizure, contested-claim, reclaim or recording
## rule for core state is named, and none of
## those three is generalised here. No invented
## classic custody behaviour and no v50/Steam
## behaviour is claimed. Every ruling below is
## interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: one world
## driven by two sessions is refused (a subject
## has exactly one holder; a second claimant
## makes the record contested with interim
## holding named, never two holders); state held
## by none after a failed load is explicit unheld
## with a surviving reclaim claim, never silently
## no-custody; an exited session reclaiming state
## it had abandoned is refused (abandonment
## extinguishes the former holder's reclaim
## right); transfer dropping, duplicating or
## silently reassigning subject or contents is
## refused (only the current holder releases, to
## a named receiver, subject identity unchanged,
## contents carry their own records); loss, theft
## and seizure each carry a named consequence and
## land in distinct kinds; a contest resolves
## only for the holder or the recorded claimant
## by the rowed rule, loser recorded; reclaim
## requires a surviving former-holder claim and
## returns the same subject, never a substitute.
## Owned, possessed, carried, worn, stored,
## claimed, held-in-trust, contested, seized,
## abandoned, unheld and no-custody never
## collapse; possessed/carried is never owned,
## claimed is never settled, contested is never
## resolved, seized is never voluntary, and
## abandoned, unheld and no-custody are never one
## another. Unknown/unmapped is never shown held
## or safe.

const VERIFY_ROW := "VERIFY-61-01-F15-1-25-custody"
const TEMPLATE_OWNER := "70.56"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["loaded_world", "running_session",
    "mode_state", "paused_simulation", "saved_state",
    "exiting_session"]
const TRANSITIONS := ["acquire", "hold", "transfer",
    "lose", "seize", "contest", "reclaim"]
const VARIANTS := ["owned", "possessed", "carried",
    "stored", "claimed", "contested", "seized",
    "abandoned", "unheld", "no_custody"]
const KINDS := ["owned", "possessed", "carried",
    "worn", "stored", "claimed", "held_in_trust",
    "contested", "seized", "abandoned", "unheld",
    "no_custody"]
const ACQUISITIONS := ["assignment", "purchase",
    "capture", "inheritance", "finding", "seizure",
    "production", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "exiting_session/acquire":
        "an exiting session cannot acquire custody interim: acquisition by a holder that is leaving is the exited-session hazard; it must hand over, abandon or lose the subject instead",
    "saved_state/contest":
        "saved state has no live claimant interim: a contest needs two live sessions or modes claiming the same state, so contest is rowed on live surfaces only and a loaded contest is re-judged on load",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "held subject stated in words (world, session, mode, simulation state, save, controlling process; container and contents rowed separately), interim"
                var holder := "exactly one holder/custodian named, interim"
                var kind := "custody kind owned/possessed/carried/worn/stored/claimed/held-in-trust/contested/abandoned stated, interim"
                var acquisition := "acquisition mode assignment/purchase/capture/inheritance/finding/seizure/production/none with exact change moment and displaced prior holder stated, interim"
                var transfer := "transfer/handover trigger, releaser and receiver named; no neither/both interval; refusal or interruption leaves custody with the releaser, interim"
                var loss := "loss/seizure/theft stated with named consequence for subject, container and contents separately; abandonment, involuntary loss and seizure distinct, interim"
                var contest := "contested-claim detection, deciding ordering/eligibility, interim holding and loser outcome stated, interim"
                var reclaim := "reclaim/return stated: surviving former-holder claim only, same subject never a substitute, refusal leaves custody unchanged, interim"
                var recording := "custody recording stated with named observers; transitions recorded and surviving save/load, interim"
                if variant == "unheld":
                    holder = "no holder: unheld after loss or holder removal, former holder and reclaim claim recorded"
                    kind = "unheld: distinct from abandoned and from no-custody"
                    acquisition = "no acquisition yet: a finder or successor acquires by a named mode"
                elif variant == "no_custody":
                    subject = "subject stated; it is under no custody ruling"
                    holder = "no holder: no-custody rows have none"
                    kind = "no kind: nothing is owned, possessed, carried, stored, claimed or contested"
                    acquisition = "no acquisition: nothing was acquired"
                    transfer = "no transfer: nothing is handed over"
                    loss = "no loss/seizure: nothing can be lost or seized"
                    contest = "no contest: no claim exists"
                    reclaim = "no reclaim: no claim survives"
                    recording = "no custody record: only the no-custody row itself is printed"
                elif variant == "abandoned":
                    holder = "no holder: abandoned by its former holder, whose reclaim right is extinguished"
                    reclaim = "no reclaim by the abandoner: abandonment extinguishes the claim; a finder acquires anew"
                elif variant == "contested":
                    holder = "interim holder named while contested; never two holders"
                    contest = "contested: claimant and basis recorded, resolution by the rowed rule only, loser recorded"
                elif variant == "seized":
                    loss = "seized involuntarily by a named seizer with named consequence; never voluntary, former holder reclaim claim survives"
                elif variant == "claimed":
                    kind = "claimed: a claim is recorded but not settled; never presented as owned"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "held_subject": subject,
                    "holder_custodian": holder,
                    "custody_kind": kind,
                    "acquisition_mode": acquisition,
                    "transfer_handover": transfer,
                    "loss_seizure_theft": loss,
                    "contested_claim": contest,
                    "reclaim_return": reclaim,
                    "custody_recording": recording,
                    "crossing_persistence": "save/load/transform/transfer preserve the tuple or print the recomputation point, re-judged on load, interim",
                    "distinction": "owned/possessed, carried/stored, claimed/contested, seized/abandoned and unheld/no-custody distinct, interim",
                    "verify_row": VERIFY_ROW,
                    "template_owner": TEMPLATE_OWNER,
                    "label": LABEL,
                })
    return rows


static func _named(text: String) -> bool:
    var t := text.strip_edges().to_lower()
    return t != "" and t != "unknown" and t != "none" \
        and t != "unmapped"


func create_record(rid: String, surface: String,
        subject: String, holder: String, kind: String,
        acquisition: String, contest_rule: String,
        recording: String, observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not _named(subject):
        return {"ok": false, "reason": "unnamed subject"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed custody kind"}
    if not ACQUISITIONS.has(acquisition):
        return {"ok": false, "reason": "unrowed acquisition mode"}
    if kind in ["unheld", "no_custody", "abandoned"]:
        if holder.strip_edges() != "":
            return {"ok": false,
                "reason": "holderless kind carrying a holder"}
    elif not _named(holder):
        return {"ok": false,
            "reason": "unknown holder never holds"}
    if kind == "no_custody" and acquisition != "none":
        return {"ok": false,
            "reason": "no-custody carrying an acquisition"}
    if kind == "contested":
        return {"ok": false,
            "reason": "contested only by a recorded contest"}
    if not _named(contest_rule) or not _named(recording):
        return {"ok": false,
            "reason": "contest rule and recording in words"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    _records[rid] = {
        "id": rid, "surface": surface,
        "subject": subject, "holder": holder,
        "kind": kind, "acquisition": acquisition,
        "contest_rule": contest_rule,
        "recording": recording,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "former_holder": "", "claimant": "",
        "prior_kind": "", "loser": "",
        "reclaim_right": false, "history": ["acquired"],
    }
    return {"ok": true, "state": kind}


func state_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "state": "unknown_unmapped"}
    var r: Dictionary = _records[rid]
    return {"ok": true, "state": r["kind"],
        "holder": r["holder"], "subject": r["subject"],
        "former_holder": r["former_holder"],
        "claimant": r["claimant"], "loser": r["loser"],
        "reclaim_right": r["reclaim_right"]}


func transfer(rid: String, releaser: String,
        receiver: String, trigger: String,
        new_kind: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["kind"] in ["contested", "seized", "abandoned",
            "unheld", "no_custody"]:
        return {"ok": false,
            "reason": "kind cannot voluntarily transfer"}
    if releaser != String(r["holder"]):
        return {"ok": false,
            "reason": "only the current holder releases"}
    if not _named(receiver) or receiver == releaser:
        return {"ok": false,
            "reason": "named distinct receiver required"}
    if not _named(trigger):
        return {"ok": false, "reason": "unnamed trigger"}
    if not KINDS.has(new_kind) or new_kind in [
            "contested", "seized", "abandoned",
            "unheld", "no_custody"]:
        return {"ok": false, "reason": "unrowed receiving kind"}
    r["former_holder"] = releaser
    r["holder"] = receiver
    r["kind"] = new_kind
    r["history"].append("transferred:" + trigger)
    return {"ok": true, "state": new_kind,
        "holder": receiver}


func lose(rid: String, actor: String, mode: String,
        consequence: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["kind"] in ["unheld", "no_custody", "abandoned"]:
        return {"ok": false, "reason": "nothing held to lose"}
    if not _named(consequence):
        return {"ok": false,
            "reason": "loss with no consequence refused"}
    var holder := String(r["holder"])
    if mode == "abandonment":
        if actor != holder:
            return {"ok": false,
                "reason": "only the holder abandons"}
        r["former_holder"] = holder
        r["holder"] = ""
        r["kind"] = "abandoned"
        r["reclaim_right"] = false
    elif mode == "loss":
        if actor != holder:
            return {"ok": false,
                "reason": "involuntary loss by the holder"}
        r["former_holder"] = holder
        r["holder"] = ""
        r["kind"] = "unheld"
        r["reclaim_right"] = true
    elif mode == "theft":
        if not _named(actor) or actor == holder:
            return {"ok": false, "reason": "named thief required"}
        r["former_holder"] = holder
        r["holder"] = actor
        r["kind"] = "possessed"
        r["acquisition"] = "capture"
        r["reclaim_right"] = true
    elif mode == "seizure":
        if not _named(actor) or actor == holder:
            return {"ok": false, "reason": "named seizer required"}
        r["former_holder"] = holder
        r["holder"] = actor
        r["kind"] = "seized"
        r["acquisition"] = "seizure"
        r["reclaim_right"] = true
    elif mode == "holder_removal":
        r["former_holder"] = holder
        r["holder"] = ""
        r["kind"] = "unheld"
        r["reclaim_right"] = true
    else:
        return {"ok": false, "reason": "unrowed loss mode"}
    r["history"].append(mode + ":" + consequence)
    return {"ok": true, "state": r["kind"],
        "holder": r["holder"]}


func contest(rid: String, claimant: String,
        basis: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["kind"] in ["unheld", "no_custody", "abandoned",
            "contested"]:
        return {"ok": false,
            "reason": "no live holding to contest"}
    if not _named(claimant) \
            or claimant == String(r["holder"]):
        return {"ok": false,
            "reason": "named distinct claimant required"}
    if not _named(basis):
        return {"ok": false, "reason": "unnamed claim basis"}
    r["prior_kind"] = r["kind"]
    r["claimant"] = claimant
    r["kind"] = "contested"
    r["history"].append("contested:" + basis)
    return {"ok": true, "state": "contested",
        "holder": r["holder"], "claimant": claimant}


func resolve_contest(rid: String, winner: String,
        decider: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["kind"] != "contested":
        return {"ok": false, "reason": "not contested"}
    if not _named(decider):
        return {"ok": false, "reason": "unnamed decider"}
    if winner == String(r["holder"]):
        r["loser"] = r["claimant"]
        r["kind"] = r["prior_kind"]
    elif winner == String(r["claimant"]):
        r["loser"] = r["holder"]
        r["former_holder"] = r["holder"]
        r["holder"] = winner
        r["kind"] = "claimed"
        r["reclaim_right"] = false
    else:
        return {"ok": false,
            "reason": "contest resolved for an unfavoured claimant refused"}
    r["claimant"] = ""
    r["history"].append("contest_resolved:" + decider)
    return {"ok": true, "state": r["kind"],
        "holder": r["holder"], "loser": r["loser"]}


func reclaim(rid: String, claimant: String,
        basis: String, substitute: String = "") -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if substitute.strip_edges() != "":
        return {"ok": false,
            "reason": "substitute never returned"}
    if not bool(r["reclaim_right"]) \
            or claimant != String(r["former_holder"]):
        return {"ok": false,
            "reason": "no surviving reclaim claim"}
    if not _named(basis):
        return {"ok": false, "reason": "unnamed reclaim basis"}
    r["holder"] = claimant
    r["kind"] = "owned"
    r["reclaim_right"] = false
    r["history"].append("reclaimed:" + basis)
    return {"ok": true, "state": "owned",
        "holder": claimant, "subject": r["subject"]}


func acquire_unheld(rid: String, finder: String,
        mode: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if r["kind"] not in ["unheld", "abandoned"]:
        return {"ok": false, "reason": "not unheld or abandoned"}
    if not _named(finder):
        return {"ok": false, "reason": "unknown finder"}
    if mode not in ["finding", "inheritance",
            "assignment", "capture"]:
        return {"ok": false, "reason": "unrowed acquisition"}
    r["holder"] = finder
    r["kind"] = "possessed"
    r["acquisition"] = mode
    r["reclaim_right"] = false
    r["history"].append("acquired:" + mode)
    return {"ok": true, "state": "possessed",
        "holder": finder}


func crossing(rid: String, point: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "state": "unknown_unmapped"}
    var r: Dictionary = _records[rid]
    if r["persistence_points"].has(point):
        return {"ok": true, "state": r["kind"],
            "holder": r["holder"], "preserved": true}
    r["kind"] = "unknown_unmapped"
    r["holder"] = ""
    return {"ok": true, "state": "unknown_unmapped",
        "preserved": false,
        "invalidation_point": point}


func serialize() -> Dictionary:
    var out := {}
    for rid in _records:
        out[rid] = (_records[rid] as Dictionary).duplicate(true)
    return {"records": out, "verify_row": VERIFY_ROW,
        "template_owner": TEMPLATE_OWNER, "label": LABEL}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var r: Dictionary = incoming[rid]
        for f in ["surface", "subject", "holder", "kind",
                "acquisition", "contest_rule", "recording",
                "observers", "persistence_points",
                "former_holder", "claimant", "loser",
                "reclaim_right", "history"]:
            if not r.has(f):
                return {"ok": false,
                    "reason": "truncated record " + String(rid)}
        if r["holder"] is Array:
            return {"ok": false,
                "reason": "subject held by two holders"}
        if not SURFACES.has(String(r["surface"])) \
                or (not KINDS.has(String(r["kind"]))
                and String(r["kind"]) != "unknown_unmapped"):
            return {"ok": false, "reason": "unrowed surface or kind"}
        var kind := String(r["kind"])
        var holder := String(r["holder"])
        if kind in ["unheld", "no_custody", "abandoned",
                "unknown_unmapped"] and holder != "":
            return {"ok": false,
                "reason": "holderless kind carrying a holder"}
        if kind not in ["unheld", "no_custody", "abandoned",
                "unknown_unmapped"] and not _named(holder):
            return {"ok": false,
                "reason": "held kind without a named holder"}
        if kind == "contested" \
                and not _named(String(r["claimant"])):
            return {"ok": false,
                "reason": "contested without a claimant"}
        if kind == "seized" \
                and not _named(String(r["former_holder"])):
            return {"ok": false,
                "reason": "seized without a former holder"}
        if kind == "no_custody" \
                and String(r["acquisition"]) != "none":
            return {"ok": false,
                "reason": "no-custody carrying an acquisition"}
        if bool(r["reclaim_right"]) \
                and not _named(String(r["former_holder"])):
            return {"ok": false,
                "reason": "reclaim right without a former holder"}
        if kind == "abandoned" and bool(r["reclaim_right"]):
            return {"ok": false,
                "reason": "abandoned carrying a reclaim right"}
    _records = incoming.duplicate(true)
    return {"ok": true, "count": _records.size()}
