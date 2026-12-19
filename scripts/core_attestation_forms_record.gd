extends RefCounted

## Prompt 1.62 sole owner: core attestation
## and certification forms. Host Prompt 1.61
## cited, restated none. Template Prompt
## 70.93 cited, never redefined; not landed,
## so rows are interim and report PARTIAL
## naming 70.93 and
## VERIFY-98-01-F15-1-62-attestation.
## Registers 140.78/444.75 cited by label
## only. Custody 97, waiver 96, ratification
## 95, delegation 94, guarantee 93,
## commitment 92, consent 91, reciprocity
## 90, reward 89, sanction 88, exemption 87,
## appeal 86, authority 52, obligation 53,
## identity 58, failure 47, absence 43,
## signalling 77, cited by label, never
## restated.
## Genuine 0.47.05 init/interface text
## checked 2026-12-19 names no attestation,
## certification, revocation or validation
## token at all, and no attested subject,
## attester, beneficiary, trigger, scope,
## validity period, revocation rule, display
## rule or recording rule for core surfaces
## in announcements, d_init, init, interface
## or world_gen text, so no classic
## attestation rule is claimed. No invented
## classic attestation behaviour and no
## v50/Steam behaviour claimed. Every ruling
## below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a
## core list displaying active attestation
## for a case whose rowed attestation was
## void while a second case silently shares
## that attestation is refused (offered,
## attested, conditional or active display
## over a void or otherwise non-matching
## rowed attestation, and one attestation
## silently shared across differing cases
## unless merged handling is rowed); an
## expired core attestation returning as
## merely unattested after save/load where
## none was rowed is refused at definition,
## display and forged reload, and expired is
## never presented no-attestation or
## unattested whether or not such a state
## was rowed. A case attested by an unrowed
## attester, attested for an unrowed
## beneficiary, attested beyond unrowed
## scope or validity period, or given an
## attestation outcome invented contrary to
## rows is refused. Unattested, offered,
## attested, conditional, active, refused,
## expired, revoked, void and no-attestation
## never collapse; void is never merely
## conditional, revoked is never
## never-attested, expired is never revoked
## or void, and expired is never
## no-attestation.

const VERIFY_ROW := "VERIFY-98-01-F15-1-62-attestation"
const TEMPLATE_OWNER := "70.93"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_menus", "mode_states",
    "embark_caravan_surfaces",
    "announcement_surfaces",
    "input_display_states"]
const TRANSITIONS := ["unheld", "held",
    "refused"]
const VARIANTS := ["unattested", "offered",
    "attested", "conditional", "active",
    "refused", "expired", "revoked", "void",
    "no_attestation"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["attested", "re_examined",
    "prioritised", "divided", "merged",
    "revoked", "left_unattested", "none"]
const IMPOSSIBLE := {
    "core_menus/refused":
        "no refused-transition attestation interim: core menus stand unattested, offered, attested or no-attestation and no refused transition is rowed there",
    "input_display_states/held":
        "no held-transition attestation interim: input and display states stand unattested or no-attestation and no held transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "attested subject stated (individual core entry, mode state, embark or caravan figure, announcement entry or standing core list as rowed); absence stated in words, interim"
                var attester := "attester stated (core menu, mode state or announcement surface as rowed), exactly as rowed and never assumed; a case attested by an unrowed attester is refused; absence stated in words, interim"
                var beneficiary := "attestation beneficiary stated (original core entry, mode state or surface category as rowed), exactly as rowed and never assumed; a case attested for an unrowed beneficiary is refused; absence stated in words, interim"
                var trigger := "attestation trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "attestation scope stated exactly as rowed; a case attested beyond unrowed scope is refused; absence stated in words, interim"
                var validity := "attestation validity period named in words, never blended or unnamed; a case attested beyond unrowed validity period is refused and attestation binds only within its rowed validity, interim"
                var revocation := "revocation rule named in words, whether an attested, conditional or active case is expired, revoked, attested, re-examined, prioritised, divided, merged or left unattested; absence stated in words, interim"
                var display := "attestation display rule stated exactly; active attestation displayed for a case whose rowed attestation was void is refused, interim"
                var recording := "attestation recording stated: offer, attestation, condition, activation, refusal, expiry, revocation and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unattested":
                    subject = "subject unattested before any rowed offer, no attestation standing and what proceeds without any certification stated; unattested distinct from offered, attested and no-attestation, interim"
                elif variant == "offered":
                    trigger = "case offered only on the rowed attestation trigger by the rowed attester for the rowed beneficiary, attestation not yet made; offered distinct from unattested and attested, interim"
                elif variant == "attested":
                    scope = "case attested only where the rowed attester attests for the rowed beneficiary within the rowed scope on an offered case at the rowed start; attested strictly apart from merely offered, conditional and active, interim"
                elif variant == "conditional":
                    scope = "case conditional only where attestation is rowed conditional within scope, condition stated; conditional strictly apart from attested and void, interim"
                elif variant == "active":
                    validity = "case active only where an attested case is activated within its rowed validity period; active strictly apart from attested and refused, interim"
                elif variant == "refused":
                    revocation = "case refused only where an offered, conditional or attested case is refused by the rowed attester under the rowed handling; refused strictly apart from active, expired and void, interim"
                elif variant == "expired":
                    validity = "case expired only where the rowed validity period elapses on an attested, conditional or active case; expired strictly apart from revoked, void and no-attestation, never presented merely unattested, interim"
                elif variant == "revoked":
                    revocation = "case revoked only where an attested, conditional or active case is revoked by the rowed attester under the rowed revocation rule; revoked strictly apart from expired, void, refused and unattested, never presented never-attested, interim"
                elif variant == "void":
                    revocation = "case void only where an attested, conditional or active case is voided under the rowed handling, attested, re-examined, prioritised, divided, merged, revoked or left unattested as rowed; void never presented merely conditional, refused, revoked, no-attestation or unattested, whether or not such a state was rowed, interim"
                elif variant == "no_attestation":
                    subject = "no attested subject at all, stated in words; the surface prints its no-attestation row explicitly and what proceeds without any certification is stated"
                    attester = "no attester, stated in words"
                    beneficiary = "no attestation beneficiary, stated in words"
                    trigger = "no attestation trigger, stated in words"
                    scope = "no attestation scope, stated in words"
                    validity = "no attestation validity period, stated in words"
                    revocation = "no revocation rule, stated in words"
                    display = "no-attestation displayed explicitly, never folded into unattested, interim"
                    recording = "no-attestation recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "attested_subject": subject,
                    "attester": attester,
                    "attestation_beneficiary": beneficiary,
                    "attestation_trigger": trigger,
                    "attestation_scope": scope,
                    "attestation_validity_period": validity,
                    "revocation_rule": revocation,
                    "attestation_display_rule": display,
                    "attestation_recording": recording,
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
        subject: String, attester: String,
        beneficiary: String, trigger: String,
        kind: String, scope: int,
        start_date: int, validity: int,
        revocation_rule: String,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed attestation kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or start_date != 0 \
                or validity != 0:
            return _err("no-attestation scope/date invented refused")
    else:
        if subject == "" or attester == "" \
                or beneficiary == "" \
                or trigger == "" \
                or revocation_rule == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full attestation scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared attestation scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary attestation scope 1-100")
        if start_date < 1:
            return _err("start date must be rowed positive")
        if validity < 1:
            return _err("validity period must be rowed positive")
    var state := "no_attestation" if kind == "none" \
        else "unattested"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "attester": attester,
        "beneficiary": beneficiary,
        "trigger": trigger,
        "kind": kind, "scope": scope,
        "start_date": start_date,
        "validity": validity,
        "revocation_rule": revocation_rule,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "attested_scope": 0,
        "history": [state],
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func attested_scope_of(id: String) -> int:
    if not _records.has(id):
        return -1
    return int(_records[id]["attested_scope"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func offer(id: String, attester: String,
        beneficiary: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unattested" \
            and r["state"] != "void" \
            and r["state"] != "expired" \
            and r["state"] != "revoked" \
            and r["state"] != "refused":
        return _err("offer only from unattested or void/expired/revoked/refused re-examination")
    if attester != r["attester"]:
        return _err("unrowed attester refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["attested_scope"] = 0
    return _move(id, "offered")


func attest(id: String, attester: String,
        beneficiary: String, trigger: String,
        scope: int, start_date: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "input_display_states":
        return _err("input/display attestation refused")
    if r["state"] != "offered":
        return _err("attestation only from offered")
    if attester != r["attester"]:
        return _err("unrowed attester refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("attested beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("attested beyond unrowed scope refused")
    if start_date != int(r["start_date"]):
        return _err("attested beyond unrowed validity period refused")
    r["attested_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "attested")


func settle_condition(id: String,
        attester: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if attester != r["attester"]:
        return _err("unrowed attester refused")
    return _move(id, "attested")


func activate(id: String, attester: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "core_menus":
        return _err("core-menu activation refused")
    if r["state"] != "attested":
        return _err("activation only from attested, never merely offered")
    if attester != r["attester"]:
        return _err("unrowed attester refused")
    if current_date < int(r["start_date"]):
        return _err("activation before start refused")
    if current_date >= int(r["start_date"]) \
            + int(r["validity"]):
        return _err("attested beyond unrowed validity period refused")
    return _move(id, "active")


func refuse(id: String, attester: String,
        revocation_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["offered", "conditional",
            "attested"].has(r["state"]):
        return _err("refusal only from offered, conditional or attested")
    if attester != r["attester"]:
        return _err("unrowed attester refused")
    if revocation_rule != r["revocation_rule"]:
        return _err("unrowed revocation rule refused")
    if r["handling"] == "none":
        return _err("refused handling unrowed refused")
    r["attested_scope"] = 0
    return _move(id, "refused")


func expire(id: String, attester: String,
        revocation_rule: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["attested", "conditional",
            "active"].has(r["state"]):
        return _err("expiry only from attested, conditional or active")
    if attester != r["attester"]:
        return _err("unrowed attester refused")
    if revocation_rule != r["revocation_rule"]:
        return _err("attestation outcome invented contrary to rows refused: unrowed revocation rule")
    if current_date < int(r["start_date"]) \
            + int(r["validity"]):
        return _err("attestation outcome invented contrary to rows refused: validity period not elapsed")
    return _move(id, "expired")


func revoke(id: String, attester: String,
        revocation_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["attested", "conditional",
            "active"].has(r["state"]):
        return _err("revocation only from attested, conditional or active")
    if attester != r["attester"]:
        return _err("unrowed attester refused")
    if revocation_rule != r["revocation_rule"]:
        return _err("unrowed revocation rule refused")
    if r["handling"] == "none":
        return _err("revoke handling unrowed refused")
    r["attested_scope"] = 0
    return _move(id, "revoked")


func void_case(id: String,
        attester: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["attested", "conditional",
            "active"].has(r["state"]):
        return _err("voiding only from a live attestation")
    if attester != r["attester"]:
        return _err("unrowed attester refused")
    if r["handling"] == "none":
        return _err("void handling unrowed refused")
    r["attested_scope"] = 0
    return _move(id, "void")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed attestation refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared attestation case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["attested_scope"] \
                != r["attested_scope"]:
            if r["handling"] != "merged":
                return _err("attestation silently shared across differing cases refused")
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
        var attested := int(r.get("attested_scope", -1))
        var scope := int(r.get("scope", -1))
        if attested < 0 or attested > scope:
            return _err("forged save refused: attestation scope invented contrary to rows")
        if state == "no_attestation" \
                and r["kind"] != "none":
            return _err("forged save refused: expired/void-as-no-attestation")
        if r["kind"] == "none" \
                and state != "no_attestation":
            return _err("forged save refused: no-attestation-as-live")
        if state in ["attested", "conditional",
                "active", "expired"] \
                and attested < 1:
            return _err("forged save refused: attestation never made")
        if state in ["void", "revoked",
                "refused"] and attested != 0:
            return _err("forged save refused: void/revoked/refused-as-live")
        if state == "attested" \
                and r["surface"] \
                == "input_display_states":
            return _err("forged save refused: input/display attestation")
        if state == "active" \
                and r["surface"] \
                == "core_menus":
            return _err("forged save refused: core-menu activation")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["offered", "attested",
                "conditional", "active", "refused",
                "expired", "revoked", "void"] \
                and not history.has("offered"):
            return _err("forged save refused: attestation never offered")
        if state in ["active"] \
                and not history.has("attested"):
            return _err("forged save refused: active never attested")
        if state == "revoked" \
                and not (history.has("attested") \
                or history.has("conditional") \
                or history.has("active")):
            return _err("forged save refused: revoked never attested")
        if state in ["attested", "conditional",
                "active"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("offered"):
            return _err("forged save refused: void-as-active/live")
        if state == "no_attestation" \
                and (history.has("void") \
                or history.has("expired") \
                or history.has("revoked") \
                or history.has("refused")):
            return _err("forged save refused: void/expired/revoked/refused returning as no-attestation")
        if state == "unattested" \
                and (history.has("expired") \
                or history.has("void") \
                or history.has("revoked") \
                or history.has("refused")):
            return _err("forged save refused: expired/void/revoked/refused returning as merely unattested")
    _records = incoming.duplicate(true)
    return _ok("loaded")
