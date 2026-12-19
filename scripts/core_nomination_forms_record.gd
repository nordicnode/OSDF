extends RefCounted

## Prompt 1.64 sole owner: core nomination
## and election forms. Host Prompt 1.63
## cited, restated none. Template Prompt
## 70.95 cited, never redefined; not landed,
## so rows are interim and report PARTIAL
## naming 70.95 and
## VERIFY-100-01-F15-1-64-nomination.
## Registers 140.80/444.77 cited by label
## only. Registration 99, attestation 98, custody 97, waiver 96,
## ratification
## 95, delegation 94, guarantee 93,
## commitment 92, consent 91, reciprocity
## 90, reward 89, sanction 88, exemption 87,
## appeal 86, authority 52, obligation 53,
## identity 58, failure 47, absence 43,
## signalling 77, cited by label, never
## restated.
## Genuine 0.47.05 init/interface text
## checked 2026-12-19 names only NOBLELIST_VIEW_CANDIDATE
## bind and ELECTION_RESULTS announcement
## token, and no nominated subject,
## nominator, nominee, beneficiary, trigger,
## scope, term, withdrawal
## rule, display
## rule or recording rule for core surfaces
## in announcements, d_init, init, interface
## or world_gen text, so no classic
## nomination rule is claimed. No invented
## classic nomination behaviour and no
## v50/Steam behaviour claimed. Every ruling
## below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a
## core list displaying confirmed nomination
## for a case whose rowed nomination was
## void while a second case silently shares
## that nomination is refused (proposed,
## nominated, conditional or confirmed display
## over a void or otherwise non-matching
## rowed nomination, and one nomination
## silently shared across differing cases
## unless merged handling is rowed); an
## expired core nomination returning as
## merely unnominated after save/load where
## none was rowed is refused at definition,
## display and forged reload, and expired is
## never presented no-nomination or
## unnominated whether or not such a state
## was rowed. A case nominated by an unrowed
## nominator, nominated for an unrowed
## beneficiary, nominated beyond unrowed
## scope or term, or given an
## nomination outcome invented contrary to
## rows is refused. Unnominated, proposed,
## nominated, conditional, confirmed, refused,
## expired, withdrawn, void and no-nomination
## never collapse; void is never merely
## conditional, withdrawn is never
## never-nominated, expired is never withdrawn
## or void, and expired is never
## no-nomination.

const VERIFY_ROW := "VERIFY-100-01-F15-1-64-nomination"
const TEMPLATE_OWNER := "70.95"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_fortress_mode_screens",
    "embark_world_entries",
    "main_menu_mode_choices",
    "fortress_adventurer_entries",
    "core_announcement_surfaces"]
const TRANSITIONS := ["unnominated",
    "nominated", "refused"]
const VARIANTS := ["unnominated", "proposed",
    "nominated", "conditional", "confirmed",
    "refused", "expired", "withdrawn", "void",
    "no_nomination"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const HANDLINGS := ["nominated", "re_examined",
    "prioritised", "divided", "merged",
    "withdrawn", "left_unnominated", "none"]
const IMPOSSIBLE := {
    "main_menu_mode_choices/refused":
        "no refused-transition nomination interim: main menu and mode choices stand unnominated, proposed, nominated or no-nomination and no refused transition is rowed there",
    "core_announcement_surfaces/nominated":
        "no nominated-transition nomination interim: core announcement surfaces stand unnominated or no-nomination and no nominated transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "nominated subject stated (individual core entry, mode choice, fortress figure, embark listing or standing core list as rowed); absence stated in words, interim"
                var nominator := "nominator stated (core screen designation, mode choice list or embark category as rowed), nominee named separately from the nominated subject where rowed, exactly as rowed and never assumed; a case nominated by an unrowed nominator is refused; absence stated in words, interim"
                var beneficiary := "nomination beneficiary stated (original fortress or world, core designation or mode state as rowed), exactly as rowed and never assumed; a case nominated for an unrowed beneficiary is refused; absence stated in words, interim"
                var trigger := "nomination trigger named in words, never blended or unnamed; absence stated in words, interim"
                var scope := "nomination scope stated exactly as rowed; a case nominated beyond unrowed scope is refused; absence stated in words, interim"
                var nominee := "nomination nominee stated exactly as rowed; a case nominated beyond unrowed nominee is refused; absence stated in words, interim"
                var term := "nomination term named in words, never blended or unnamed; a case nominated beyond unrowed term is refused and nomination binds only within its rowed term, interim"
                var withdrawal := "withdrawal rule named in words, whether an nominated, conditional or confirmed case is expired, withdrawn, nominated, re-examined, prioritised, divided, merged or left unnominated; absence stated in words, interim"
                var display := "nomination display rule stated exactly; confirmed nomination displayed for a case whose rowed nomination was void is refused, interim"
                var recording := "nomination recording stated: propose, nomination, condition, confirmation, refusal, expiry, withdrawal and voiding recorded or nowhere, where, surviving save/load and transfer, interim"
                if variant == "unnominated":
                    subject = "subject unnominated before any rowed propose, no nomination standing and what proceeds without any election stated; unnominated distinct from proposed, nominated and no-nomination, interim"
                elif variant == "proposed":
                    trigger = "case proposed only on the rowed nomination trigger by the rowed nominator for the rowed beneficiary, nomination not yet made; proposed distinct from unnominated and nominated, interim"
                elif variant == "nominated":
                    scope = "case nominated only where the rowed nominator nominates for the rowed beneficiary within the rowed scope on an proposed case at the rowed start; nominated strictly apart from merely proposed, conditional and confirmed, interim"
                elif variant == "conditional":
                    scope = "case conditional only where nomination is rowed conditional within scope, condition stated; conditional strictly apart from nominated and void, interim"
                elif variant == "confirmed":
                    term = "case confirmed only where an nominated case is confirmd within its rowed term; confirmed strictly apart from nominated and refused, interim"
                elif variant == "refused":
                    withdrawal = "case refused only where an proposed, conditional or nominated case is refused by the rowed nominator under the rowed handling; refused strictly apart from confirmed, expired and void, interim"
                elif variant == "expired":
                    term = "case expired only where the rowed term elapses on an nominated, conditional or confirmed case; expired strictly apart from withdrawn, void and no-nomination, never presented merely unnominated, interim"
                elif variant == "withdrawn":
                    withdrawal = "case withdrawn only where an nominated, conditional or confirmed case is withdrawn by the rowed nominator under the rowed withdrawal rule; withdrawn strictly apart from expired, void, refused and unnominated, never presented never-nominated, interim"
                elif variant == "void":
                    withdrawal = "case void only where an nominated, conditional or confirmed case is voided under the rowed handling, nominated, re-examined, prioritised, divided, merged, withdrawn or left unnominated as rowed; void never presented merely conditional, refused, withdrawn, no-nomination or unnominated, whether or not such a state was rowed, interim"
                elif variant == "no_nomination":
                    subject = "no nominated subject at all, stated in words; the surface prints its no-nomination row explicitly and what proceeds without any election is stated"
                    nominator = "no nominator, stated in words"
                    beneficiary = "no nomination beneficiary, stated in words"
                    trigger = "no nomination trigger, stated in words"
                    scope = "no nomination scope, stated in words"
                    nominee = "no nomination nominee, stated in words"
                    term = "no nomination term, stated in words"
                    withdrawal = "no withdrawal rule, stated in words"
                    display = "no-nomination displayed explicitly, never folded into unnominated, interim"
                    recording = "no-nomination recorded explicitly or nowhere as rowed, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_reason": IMPOSSIBLE.get(key, ""),
                    "nominated_subject": subject,
                    "nominator": nominator,
                    "nomination_beneficiary": beneficiary,
                    "nomination_trigger": trigger,
                    "nomination_scope": scope,
                    "nomination_nominee": nominee,
                    "nomination_term": term,
                    "withdrawal_rule": withdrawal,
                    "nomination_display_rule": display,
                    "nomination_recording": recording,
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
        subject: String, nominator: String,
        beneficiary: String, trigger: String,
        kind: String, scope: int,
        nominee: String,
        start_date: int, term: int,
        withdrawal_rule: String,
        display_rule: String, recording: String,
        handling: String) -> Dictionary:
    if id == "" or _records.has(id):
        return _err("duplicate or empty id refused")
    if not SURFACES.has(surface):
        return _err("unrowed surface refused")
    if not KINDS.has(kind):
        return _err("unrowed nomination kind refused")
    if not HANDLINGS.has(handling):
        return _err("unrowed handling refused")
    if kind == "none":
        if scope != 0 or start_date != 0 \
                or term != 0:
            return _err("no-nomination scope/date invented refused")
    else:
        if subject == "" or nominator == "" \
                or beneficiary == "" \
                or trigger == "" \
                or withdrawal_rule == "" \
                or display_rule == "" \
                or recording == "":
            return _err("unrowed tuple field refused")
        if kind == "full" and scope != 100:
            return _err("full nomination scope must be exactly 100")
        if (kind == "limited" or kind == "shared") \
                and (scope < 1 or scope > 99):
            return _err("limited/shared nomination scope 1-99")
        if (kind == "conditional" \
                or kind == "temporary") \
                and (scope < 1 or scope > 100):
            return _err("conditional/temporary nomination scope 1-100")
        if start_date < 1:
            return _err("start date must be rowed positive")
        if term < 1:
            return _err("term must be rowed positive")
    var state := "no_nomination" if kind == "none" \
        else "unnominated"
    _records[id] = {
        "id": id, "surface": surface,
        "subject": subject, "nominator": nominator,
        "beneficiary": beneficiary,
        "trigger": trigger,
        "kind": kind, "scope": scope,
        "nominee": nominee,
        "start_date": start_date,
        "term": term,
        "withdrawal_rule": withdrawal_rule,
        "display_rule": display_rule,
        "recording": recording, "handling": handling,
        "state": state, "nominated_scope": 0,
        "history": [state],
    }
    return _ok(state)


func state_of(id: String) -> String:
    if not _records.has(id):
        return ""
    return String(_records[id]["state"])


func nominated_scope_of(id: String) -> int:
    if not _records.has(id):
        return -1
    return int(_records[id]["nominated_scope"])


func _move(id: String, state: String) -> Dictionary:
    _records[id]["state"] = state
    (_records[id]["history"] as Array).append(state)
    return _ok(state)


func propose(id: String, nominator: String,
        beneficiary: String,
        trigger: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "unnominated" \
            and r["state"] != "void" \
            and r["state"] != "expired" \
            and r["state"] != "withdrawn" \
            and r["state"] != "refused":
        return _err("propose only from unnominated or void/expired/withdrawn/refused re-examination")
    if nominator != r["nominator"]:
        return _err("unrowed nominator refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("unrowed trigger refused")
    r["nominated_scope"] = 0
    return _move(id, "proposed")


func nominate(id: String, nominator: String,
        beneficiary: String, trigger: String,
        scope: int, nominee: String,
        start_date: int,
        conditional: bool = false) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "core_announcement_surfaces":
        return _err("core-announcement nomination refused")
    if r["state"] != "proposed":
        return _err("nomination only from proposed")
    if nominator != r["nominator"]:
        return _err("unrowed nominator refused")
    if beneficiary != r["beneficiary"]:
        return _err("unrowed beneficiary refused")
    if trigger != r["trigger"]:
        return _err("nominated beyond unrowed trigger refused")
    if scope < 1 or scope > int(r["scope"]):
        return _err("nominated beyond unrowed scope refused")
    if nominee != r["nominee"]:
        return _err("nominated beyond unrowed nominee refused")
    if start_date != int(r["start_date"]):
        return _err("nominated beyond unrowed term refused")
    r["nominated_scope"] = scope
    if conditional or r["kind"] == "conditional":
        return _move(id, "conditional")
    return _move(id, "nominated")


func settle_condition(id: String,
        nominator: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["state"] != "conditional":
        return _err("condition settles only from conditional")
    if nominator != r["nominator"]:
        return _err("unrowed nominator refused")
    return _move(id, "nominated")


func confirm(id: String, nominator: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if r["surface"] == "main_menu_mode_choices":
        return _err("main-menu/mode-choice confirmation refused")
    if r["state"] != "nominated":
        return _err("confirmation only from nominated, never merely proposed")
    if nominator != r["nominator"]:
        return _err("unrowed nominator refused")
    if current_date < int(r["start_date"]):
        return _err("confirmation before start refused")
    if current_date >= int(r["start_date"]) \
            + int(r["term"]):
        return _err("nominated beyond unrowed term refused")
    return _move(id, "confirmed")


func refuse(id: String, nominator: String,
        withdrawal_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["proposed", "conditional",
            "nominated"].has(r["state"]):
        return _err("refusal only from proposed, conditional or nominated")
    if nominator != r["nominator"]:
        return _err("unrowed nominator refused")
    if withdrawal_rule != r["withdrawal_rule"]:
        return _err("unrowed withdrawal rule refused")
    if r["handling"] == "none":
        return _err("refused handling unrowed refused")
    r["nominated_scope"] = 0
    return _move(id, "refused")


func expire(id: String, nominator: String,
        withdrawal_rule: String,
        current_date: int) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["nominated", "conditional",
            "confirmed"].has(r["state"]):
        return _err("expiry only from nominated, conditional or confirmed")
    if nominator != r["nominator"]:
        return _err("unrowed nominator refused")
    if withdrawal_rule != r["withdrawal_rule"]:
        return _err("nomination outcome invented contrary to rows refused: unrowed withdrawal rule")
    if current_date < int(r["start_date"]) \
            + int(r["term"]):
        return _err("nomination outcome invented contrary to rows refused: term not elapsed")
    return _move(id, "expired")


func withdraw(id: String, nominator: String,
        withdrawal_rule: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["nominated", "conditional",
            "confirmed"].has(r["state"]):
        return _err("withdrawal only from nominated, conditional or confirmed")
    if nominator != r["nominator"]:
        return _err("unrowed nominator refused")
    if withdrawal_rule != r["withdrawal_rule"]:
        return _err("unrowed withdrawal rule refused")
    if r["handling"] == "none":
        return _err("withdraw handling unrowed refused")
    r["nominated_scope"] = 0
    return _move(id, "withdrawn")


func void_case(id: String,
        nominator: String) -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if not ["nominated", "conditional",
            "confirmed"].has(r["state"]):
        return _err("voiding only from a live nomination")
    if nominator != r["nominator"]:
        return _err("unrowed nominator refused")
    if r["handling"] == "none":
        return _err("void handling unrowed refused")
    r["nominated_scope"] = 0
    return _move(id, "void")


func display(id: String, claimed: String,
        shared_with: String = "") -> Dictionary:
    if not _records.has(id):
        return _err("unknown case refused")
    var r: Dictionary = _records[id]
    if claimed != r["state"]:
        return _err("display over non-matching rowed nomination refused: claimed %s, rowed %s" % [claimed, r["state"]])
    if shared_with != "":
        if not _records.has(shared_with):
            return _err("shared nomination case unknown refused")
        var other: Dictionary = _records[shared_with]
        if other["state"] != r["state"] \
                or other["nominated_scope"] \
                != r["nominated_scope"]:
            if r["handling"] != "merged":
                return _err("nomination silently shared across differing cases refused")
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
        var nominated := int(r.get("nominated_scope", -1))
        var scope := int(r.get("scope", -1))
        if nominated < 0 or nominated > scope:
            return _err("forged save refused: nomination scope invented contrary to rows")
        if r["kind"] != "none" \
                and String(r.get("nominee", "")) == "":
            return _err("forged save refused: nominee invented contrary to rows")
        if state == "no_nomination" \
                and r["kind"] != "none":
            return _err("forged save refused: expired/void-as-no-nomination")
        if r["kind"] == "none" \
                and state != "no_nomination":
            return _err("forged save refused: no-nomination-as-live")
        if state in ["nominated", "conditional",
                "confirmed", "expired"] \
                and nominated < 1:
            return _err("forged save refused: nomination never made")
        if state in ["void", "withdrawn",
                "refused"] and nominated != 0:
            return _err("forged save refused: void/withdrawn/refused-as-live")
        if state == "nominated" \
                and r["surface"] \
                == "core_announcement_surfaces":
            return _err("forged save refused: core-announcement nomination")
        if state == "confirmed" \
                and r["surface"] \
                == "main_menu_mode_choices":
            return _err("forged save refused: main-menu/mode-choice confirmation")
        var history: Array = r.get("history", [])
        if history.is_empty() \
                or String(history[-1]) != state:
            return _err("forged save refused: history mismatch")
        if state in ["proposed", "nominated",
                "conditional", "confirmed", "refused",
                "expired", "withdrawn", "void"] \
                and not history.has("proposed"):
            return _err("forged save refused: nomination never proposed")
        if state in ["confirmed"] \
                and not history.has("nominated"):
            return _err("forged save refused: confirmed never nominated")
        if state == "withdrawn" \
                and not (history.has("nominated") \
                or history.has("conditional") \
                or history.has("confirmed")):
            return _err("forged save refused: withdrawn never nominated")
        if state in ["nominated", "conditional",
                "confirmed"] \
                and history.has("void") \
                and history.rfind("void") \
                > history.rfind("proposed"):
            return _err("forged save refused: void-as-confirmed/live")
        if r["kind"] != "none" \
                and String(r.get("nominee", "")) == "":
            return _err("forged save refused: nominee invented contrary to rows")
        if state == "no_nomination" \
                and (history.has("void") \
                or history.has("expired") \
                or history.has("withdrawn") \
                or history.has("refused")):
            return _err("forged save refused: void/expired/withdrawn/refused returning as no-nomination")
        if state == "unnominated" \
                and (history.has("expired") \
                or history.has("void") \
                or history.has("withdrawn") \
                or history.has("refused")):
            return _err("forged save refused: expired/void/withdrawn/refused returning as merely unnominated")
    _records = incoming.duplicate(true)
    return _ok("loaded")
