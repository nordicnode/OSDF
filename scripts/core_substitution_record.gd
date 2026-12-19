extends RefCounted

## Prompt 1.46 sole owner: core substitution forms.
## Host Prompt 1.45 cited, restated none. Template
## Prompt 70.77 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.77 and VERIFY-82-01-F15-1-46-substitution.
## Registers 140.62/444.59 cited by label only.
## Saturation (81) and equivalence (49), selection
## (50) and redundancy (67), identity (58) and
## failure (47), absence (43), signalling (77),
## cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names replace binds only:
## D_MILITARY_REPLACE_CLOTHING and
## NOBLELIST_REPLACE in interface.txt, and
## nickname replacement options REPLACE_FIRST,
## CENTRALIZE and REPLACE_ALL for
## NICKNAME_DWARF, NICKNAME_ADVENTURE and
## NICKNAME_LEGENDS in d_init.txt. It names no
## substituted subject, substitution source,
## substitution kind, eligibility condition,
## equivalence basis, loss or penalty rule,
## reversion trigger, substitution display rule
## or substitution recording rule for core
## surfaces, and no substitution, eligibility,
## equivalence, degraded or reversion token in
## the checked init/interface text. Those replace
## binds and nickname options are not generalised
## into a classic core substitution rule. No
## invented classic substitution behaviour and no
## v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying a substitute entry for a state
## whose rowed substitution was reverted while a
## second state silently shares that substitute
## is refused (substituted display over a
## reverted or otherwise non-substituted rowed
## substitution, and one substitute silently
## shared across differing cases unless merged
## degraded handling is rowed); a reverted core
## substitution returning as merely original
## after save/load where no original state was
## rowed is refused at definition, display and
## forged reload, and reverted is never presented
## original whether or not an original state was
## rowed. A case substituted from an unrowed
## source, accepted under an unrowed eligibility
## condition, or given a loss invented contrary
## to rows is refused. Original, eligible,
## substituting, substituted, degraded,
## reverting, reverted, refused and
## no-substitution never collapse.

const VERIFY_ROW := "VERIFY-82-01-F15-1-46-substitution"
const TEMPLATE_OWNER := "70.77"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_mode_state_entries",
    "title_menu_entries",
    "world_fortress_entries",
    "legends_adventure_entries",
    "exit_continue_entries"]
const TRANSITIONS := ["original", "substitute",
    "reversion"]
const VARIANTS := ["original", "eligible",
    "substituting", "substituted", "degraded",
    "reverting", "reverted", "refused",
    "no_substitution"]
const SUBJECT_KINDS := ["core_state_entry",
    "mode_entry", "menu_entry", "world_entry",
    "continue_entry", "none"]
const SOURCES := ["core_designation",
    "mode_definition", "menu_category",
    "world_state", "none"]
const KINDS := ["equivalent", "degraded",
    "temporary", "none"]
const DEGRADED_HANDLINGS := ["held", "degraded",
    "prioritised", "merged", "released",
    "left_unsubstituted", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "legends_adventure_entries/reversion":
        "no reversion legends/adventure substitution interim: a legends or adventure record stands substituted or degraded and no reversion trigger is rowed there",
    "exit_continue_entries/substitute":
        "no substitute exit/continue substitution interim: exit and continue entries stand original, eligible, refused or no-substitution and no substitute transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "substituted subject stated (core state entry, mode entry, menu entry, world entry or continue entry as rowed); absence of a substituted subject stated in words, interim"
                var source := "substitution source stated (core designation, mode definition, menu category or world state as rowed), exactly as rowed and never assumed; absence of a substitution source stated in words, interim"
                var kind := "substitution kind stated exactly as rowed, never a blended or unnamed kind; absence of a substitution kind stated in words, interim"
                var eligibility := "eligibility condition stated exactly as rowed, never a blended or unnamed condition; a case accepted under an unrowed eligibility condition is refused; absence stated in words, interim"
                var equivalence := "equivalence basis stated exactly as rowed, never a blended or unnamed basis; a degraded substitute is never presented equivalent; absence stated in words, interim"
                var loss := "loss or penalty rule stated exactly as rowed, what is kept, reduced or withdrawn on substitution; a loss invented contrary to rows is refused; absence stated in words, interim"
                var reversion := "reversion trigger stated exactly as rowed, and when a case counts as reverted rather than reverting; absence stated in words, interim"
                var display := "substitution display rule stated exactly; a substitute displayed for a state whose rowed substitution was reverted is refused, interim"
                var recording := "substitution recording stated: eligibility, substitution, degradation, refusal and reversion recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "original":
                    subject = "subject original before any rowed substitution, no substitute standing in its place; original distinct from eligible, reverted and no-substitution, interim"
                elif variant == "eligible":
                    eligibility = "case eligible only where the rowed eligibility condition is met by the rowed rule, never by display accident or an unrowed condition; eligible distinct from original and substituting, interim"
                elif variant == "substituting":
                    source = "case substituting only from the rowed substitution source on the rowed rule, eligibility and equivalence already rowed; substituting distinct from eligible and substituted, interim"
                elif variant == "substituted":
                    equivalence = "case substituted only where the rowed equivalence basis holds with no loss rowed, substitute standing in place of the original; substituted strictly apart from degraded, reverted and original, interim"
                elif variant == "degraded":
                    loss = "case degraded only where the rowed loss or penalty rule leaves the substitute below the original, held, degraded, prioritised, merged, released or left unsubstituted as rowed; degraded never presented substituted or equivalent, interim"
                elif variant == "reverting":
                    reversion = "case reverting only on the rowed reversion trigger while the substitute still stands, original restored only as rowed; reverting distinct from degraded and reverted, interim"
                elif variant == "reverted":
                    reversion = "case reverted only where the rowed reversion completes, substitute withdrawn; reverted never presented original, whether or not an original state was rowed, and distinct from refused and no-substitution, interim"
                elif variant == "refused":
                    eligibility = "case refused only where the rowed eligibility condition is assessed and not met, no substitute standing; refused distinct from reverted and no-substitution, interim"
                elif variant == "no_substitution":
                    subject = "no substituted subject at all, stated in words; the surface prints its no-substitution row explicitly"
                    source = "no substitution source, stated in words"
                    kind = "no substitution kind, stated in words"
                    eligibility = "no eligibility condition, stated in words"
                    equivalence = "no equivalence basis, stated in words"
                    loss = "no loss or penalty rule, stated in words"
                    reversion = "no reversion trigger, stated in words"
                    display = "no substitution display rule, stated in words"
                    recording = "no substitution record: only the no-substitution row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "substituted_subject": subject,
                    "substitution_source": source,
                    "substitution_kind": kind,
                    "eligibility_condition": eligibility,
                    "equivalence_basis": equivalence,
                    "loss_or_penalty_rule": loss,
                    "reversion_trigger": reversion,
                    "substitution_display_rule": display,
                    "substitution_recording": recording,
                    "presentation": "original, eligible, substituting, substituted, degraded, reverting, reverted, refused and no-substitution distinguishable where rowed, with source, kind, eligibility condition, equivalence basis and loss or penalty rule shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, source, kind, eligibility condition, equivalence basis, loss or penalty rule, reversion trigger, display rule and recording verbatim or print the recomputation point; reverted never becomes original and degraded never becomes substituted across a crossing, interim",
                    "distinction": "original/eligible, eligible/substituting, substituting/substituted, substituted/degraded, degraded/reverting, reverting/reverted, reverted/refused, refused/no-substitution and substituted/original distinct, interim",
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
        source: String, kind: String,
        eligibility_condition: String,
        equivalence_basis: String,
        loss_rule: String, loss_percent: int,
        degraded_handling: String,
        reversion_trigger: String,
        display_rule: String, recording: String,
        original_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not SOURCES.has(source):
        return {"ok": false,
            "reason": "unrowed substitution source"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed substitution kind"}
    if not DEGRADED_HANDLINGS.has(degraded_handling):
        return {"ok": false,
            "reason": "unrowed degraded handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_substitution := subject_kind == "none"
    if no_substitution:
        if _named(subject) or source != "none" \
                or kind != "none" \
                or degraded_handling != "none" \
                or original_rowed \
                or loss_percent != 0 \
                or not entries.is_empty() \
                or _named(eligibility_condition) \
                or _named(equivalence_basis) \
                or _named(loss_rule) \
                or _named(reversion_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-substitution row carrying subject, source, kind, original state, loss, entries or rules refused: absence stated, never blank, never collapsed into original"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "substituted subject required"}
        if source == "none":
            return {"ok": false,
                "reason": "substitution source required"}
        if kind == "none":
            return {"ok": false,
                "reason": "substitution kind required"}
        if not _basis_ok(eligibility_condition):
            return {"ok": false,
                "reason": "eligibility condition with basis in words required: a case accepted under an unrowed eligibility condition refused"}
        if not _basis_ok(equivalence_basis):
            return {"ok": false,
                "reason": "equivalence basis with basis in words required: a degraded substitute is never presented equivalent unrowed"}
        if not _basis_ok(loss_rule):
            return {"ok": false,
                "reason": "loss or penalty rule with basis in words required: a loss invented contrary to rows refused"}
        if kind == "equivalent" and loss_percent != 0:
            return {"ok": false,
                "reason": "equivalent kind with nonzero loss refused: a degraded substitute is never presented equivalent"}
        if kind == "degraded" \
                and (loss_percent < 1 \
                    or loss_percent > 99):
            return {"ok": false,
                "reason": "degraded kind requires rowed loss percent from one to ninety-nine: loss invented contrary to rows refused"}
        if kind == "temporary" \
                and (loss_percent < 0 \
                    or loss_percent > 99):
            return {"ok": false,
                "reason": "temporary kind requires rowed loss percent from zero to ninety-nine"}
        if loss_percent > 0 \
                and degraded_handling == "none":
            return {"ok": false,
                "reason": "degraded handling required where loss is rowed: degraded apart from substituted"}
        if surface == "legends_adventure_entries" \
                and _named(reversion_trigger):
            return {"ok": false,
                "reason": "reversion legends/adventure substitution refused interim: no reversion trigger rowed there"}
        if surface != "legends_adventure_entries" \
                and not _basis_ok(reversion_trigger):
            return {"ok": false,
                "reason": "reversion trigger with basis in words required"}
    var seen_substitute := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var esub := String(e.get("substitution_id", ""))
        var estate := String(e.get(
            "substitution_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(esub) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, substitution, substitution state, display state and case required"}
        if edisplay == "substituted" \
                and estate != "substituted":
            return {"ok": false,
                "reason": "substitute entry displayed for a state whose rowed substitution was reverted or otherwise not substituted refused: reverted and degraded never presented substituted"}
        if edisplay == "original" \
                and estate == "reverted":
            return {"ok": false,
                "reason": "reverted substitution displayed as merely original refused: reverted never presented original"}
        if seen_substitute.has(esub) \
                and String(seen_substitute[esub]) != ecase \
                and degraded_handling != "merged":
            return {"ok": false,
                "reason": "substitute silently shared by a second differing case refused: row merged degraded handling or resolve explicitly"}
        seen_substitute[esub] = ecase
    var initial_state := "original"
    if no_substitution:
        initial_state = "no_substitution"
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "source": source,
        "kind": kind,
        "eligibility_condition": eligibility_condition,
        "equivalence_basis": equivalence_basis,
        "loss_rule": loss_rule,
        "loss_percent": loss_percent,
        "degraded_handling": degraded_handling,
        "reversion_trigger": reversion_trigger,
        "display_rule": display_rule,
        "recording": recording,
        "original_rowed": original_rowed,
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


func loss_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["loss_percent"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"source": String(r["source"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "loss_percent": int(r["loss_percent"])}


func assess_eligibility(rid: String,
        condition_text: String,
        eligible: bool) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-substitution row cannot assess eligibility"}
    if condition_text \
            != String(r["eligibility_condition"]):
        return {"ok": false,
            "reason": "case accepted under an unrowed eligibility condition refused: eligibility is the rowed condition"}
    var state := String(r["state"])
    if state != "original" and state != "refused":
        return {"ok": false,
            "reason": "eligibility assessed only from original or refused: eligible apart from substituting"}
    if eligible:
        r["state"] = "eligible"
        r["events"].append("eligible")
    else:
        r["state"] = "refused"
        r["events"].append("refused")
    return {"ok": true, "variant": present(rid)}


func begin_substitute(rid: String, source: String,
        eligibility_condition: String,
        equivalence_basis: String,
        loss_rule: String,
        loss_percent: int) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-substitution row cannot substitute"}
    if String(r["surface"]) \
            == "exit_continue_entries":
        return {"ok": false,
            "reason": "substitute exit/continue substitution refused interim: no substitute transition rowed there"}
    if String(r["state"]) != "eligible":
        return {"ok": false,
            "reason": "substitution only from eligible: original, refused and substituted cases never substitute unassessed"}
    if source != String(r["source"]):
        return {"ok": false,
            "reason": "case substituted from an unrowed source refused"}
    if eligibility_condition \
            != String(r["eligibility_condition"]):
        return {"ok": false,
            "reason": "case accepted under an unrowed eligibility condition refused"}
    if equivalence_basis \
            != String(r["equivalence_basis"]):
        return {"ok": false,
            "reason": "equivalence basis invented contrary to rows refused: a degraded substitute is never presented equivalent"}
    if loss_rule != String(r["loss_rule"]) \
            or loss_percent != int(r["loss_percent"]):
        return {"ok": false,
            "reason": "loss invented contrary to rows refused: loss is the rowed loss or penalty rule"}
    r["state"] = "substituting"
    r["events"].append("substituting")
    return {"ok": true, "variant": present(rid)}


func complete_substitute(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "substituting":
        return {"ok": false,
            "reason": "substitution completes only from substituting: substituted apart from eligible"}
    if int(r["loss_percent"]) > 0:
        r["state"] = "degraded"
        r["events"].append("degraded:"
            + String(r["degraded_handling"]))
        return {"ok": true, "variant": present(rid),
            "outcome": String(r["degraded_handling"]),
            "loss_percent": int(r["loss_percent"])}
    r["state"] = "substituted"
    r["events"].append("substituted")
    return {"ok": true, "variant": present(rid),
        "outcome": "substituted",
        "loss_percent": 0}


func begin_reversion(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "legends_adventure_entries":
        return {"ok": false,
            "reason": "reversion legends/adventure substitution refused interim: no reversion trigger rowed there"}
    if trigger_text != String(r["reversion_trigger"]):
        return {"ok": false,
            "reason": "case reverted by an unrowed trigger refused"}
    var state := String(r["state"])
    if state != "substituted" and state != "degraded":
        return {"ok": false,
            "reason": "reversion only from substituted or degraded: reverted apart from original and refused"}
    r["state"] = "reverting"
    r["events"].append("reverting")
    return {"ok": true, "variant": present(rid)}


func complete_reversion(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "reverting":
        return {"ok": false,
            "reason": "reversion completes only from reverting: reverted apart from reverting"}
    r["state"] = "reverted"
    r["events"].append("reverted")
    return {"ok": true, "variant": present(rid),
        "original_rowed": bool(r["original_rowed"])}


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
        var source := String(r.get("source", ""))
        var kind := String(r.get("kind", ""))
        var state := String(r.get("state", ""))
        var variant := String(r.get("variant", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not SOURCES.has(source) \
                or not KINDS.has(kind) \
                or not VARIANTS.has(state):
            return {"ok": false,
                "reason": "forged unrowed subject kind, source, kind or state refused"}
        if subject_kind == "none":
            if state != "no_substitution" \
                    or variant == "original":
                return {"ok": false,
                    "reason": "forged no-substitution carrying a state or presented original refused"}
        else:
            if state == "reverted" \
                    and variant == "original":
                return {"ok": false,
                    "reason": "forged reverted substitution returning as merely original after save/load refused: reverted never presented original"}
            if state == "degraded" \
                    and variant == "substituted":
                return {"ok": false,
                    "reason": "forged degraded substitute presented substituted after save/load refused"}
            if int(r.get("loss_percent", 0)) > 0 \
                    and variant == "substituted":
                return {"ok": false,
                    "reason": "forged lossy substitution presented substituted and equivalent refused: loss invented contrary to rows"}
            if String(r.get("surface", "")) \
                    == "legends_adventure_entries" \
                    and (state == "reverting" \
                        or state == "reverted"):
                return {"ok": false,
                    "reason": "forged reversion legends/adventure substitution refused: no reversion trigger rowed there"}
            if String(r.get("surface", "")) \
                    == "exit_continue_entries" \
                    and state in ["substituting",
                        "substituted", "degraded",
                        "reverting", "reverted"]:
                return {"ok": false,
                    "reason": "forged substitute exit/continue substitution refused: no substitute transition rowed there"}
            if not _basis_ok(String(r.get(
                    "eligibility_condition", ""))):
                return {"ok": false,
                    "reason": "forged unrowed eligibility condition refused"}
            if not _basis_ok(String(r.get(
                    "equivalence_basis", ""))):
                return {"ok": false,
                    "reason": "forged equivalence basis invented contrary to rows refused"}
            if not _basis_ok(String(r.get(
                    "loss_rule", ""))):
                return {"ok": false,
                    "reason": "forged loss invented contrary to rows refused"}
            if kind == "equivalent" \
                    and int(r.get("loss_percent", 0)) != 0:
                return {"ok": false,
                    "reason": "forged equivalent kind carrying loss refused: degraded never presented equivalent"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var esub := String(e.get(
                    "substitution_id", ""))
                var estate := String(e.get(
                    "substitution_state", ""))
                var edisplay := String(e.get(
                    "display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay == "substituted" \
                        and estate != "substituted":
                    return {"ok": false,
                        "reason": "forged substitute entry displayed over a reverted rowed substitution refused"}
                if edisplay == "original" \
                        and estate == "reverted":
                    return {"ok": false,
                        "reason": "forged reverted substitution displayed as merely original refused"}
                if seen.has(esub) \
                        and String(seen[esub]) != ecase \
                        and String(r.get(
                            "degraded_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared substitute hazard refused"}
                seen[esub] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
