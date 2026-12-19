extends RefCounted

## Prompt 1.50 sole owner: core appeal forms.
## Host Prompt 1.49 cited, restated none. Template
## Prompt 70.81 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.81 and VERIFY-86-01-F15-1-50-appeal.
## Registers 140.66/444.63 cited by label only.
## Inheritance (85) and attestation (84),
## authority (52) and obligation (53), identity
## (58) and failure (47), absence (43),
## signalling (77), cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names no appeal, appellant,
## reviewer, review, upheld, overturned or
## remanded token in announcements, d_init, init,
## interface or world_gen text; d_init prose uses
## "stay" only for a visitor staying at the fort.
## It names no appealed subject, appellant,
## reviewer, appeal kind, appeal grounds, review
## method, stay or suspension rule, appeal
## outcome, appeal display rule or appeal
## recording rule for core surfaces, so no
## classic appeal rule is claimed and that prose
## is not generalised. No invented classic appeal
## behaviour and no v50/Steam behaviour is
## claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying an overturned outcome for a
## case whose rowed appeal was withdrawn while a
## second case silently shares that review is
## refused (appealing, under-review, upheld,
## overturned or remanded display over a withdrawn
## or otherwise non-matching rowed appeal, and
## one review silently shared across differing
## cases unless merged stay handling is rowed);
## a withdrawn core appeal returning as merely
## no-appeal after save/load where none was rowed
## is refused at definition, display and forged
## reload, and withdrawn is never presented
## no-appeal or unappealed whether or not such a
## state was rowed. A case appealed by an
## unrowed appellant, accepted beyond unrowed
## grounds, or given a stay outcome invented
## contrary to rows is refused. Unappealed,
## appealing, under-review, upheld, overturned,
## remanded, withdrawn, lapsed and no-appeal
## never collapse.

const VERIFY_ROW := "VERIFY-86-01-F15-1-50-appeal"
const TEMPLATE_OWNER := "70.81"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["core_game_state_entries",
    "mode_screen_transitions", "pause_step_states",
    "fortress_adventure_entries",
    "core_option_status_lists"]
const TRANSITIONS := ["unappealed", "appealed",
    "withdrawal"]
const VARIANTS := ["unappealed", "appealing",
    "under_review", "upheld", "overturned",
    "remanded", "withdrawn", "lapsed",
    "no_appeal"]
const SUBJECT_KINDS := ["game_state_entry",
    "mode_transition", "pause_state",
    "status_entry", "core_option", "none"]
const APPELLANT_KINDS := ["player_entry",
    "mode_category", "status_party",
    "transition_request", "option_entry", "none"]
const REVIEWER_KINDS := ["reviewing_mode_entry",
    "core_status_list", "transition_surface",
    "option_category", "game_state_record", "none"]
const KINDS := ["full", "limited", "shared",
    "conditional", "temporary", "none"]
const STAY_HANDLINGS := ["held", "stayed",
    "re_heard", "prioritised", "merged",
    "released", "left_unappealed", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "pause_step_states/withdrawal":
        "no withdrawal pause/step appeal interim: pause and step states stand unappealed, appealing, under-review, upheld, overturned, remanded or lapsed and no withdrawal trigger is rowed there",
    "core_option_status_lists/appealed":
        "no appealed core-option/status-list appeal interim: core option and status lists stand unappealed or no-appeal and no appealed transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "appealed subject stated (game-state entry, mode transition, pause state, status entry or core option as rowed); absence of an appealed subject stated in words, interim"
                var appellant := "appellant stated (player entry, mode category, status party, transition request or option entry as rowed), exactly as rowed and never assumed; a case appealed by an unrowed appellant is refused; absence stated in words, interim"
                var reviewer := "reviewer stated (reviewing mode entry, core status list, transition surface, option category or game-state record as rowed), exactly as rowed and never assumed; absence stated in words, interim"
                var kind := "appeal kind named in words, never a blended or unnamed kind; absence of an appeal kind stated in words, interim"
                var grounds := "appeal grounds named in words, never blended or unnamed; a case accepted beyond unrowed grounds is refused; absence stated in words, interim"
                var review := "review method named in words, never a blended or unnamed method, and appealing and overturned presentation only where rowed; absence stated in words, interim"
                var stay := "stay or suspension rule stated exactly as rowed, whether appealed cases are held, stayed, re-heard, prioritised, merged, released or left unappealed; a stay outcome invented contrary to rows is refused; absence stated in words, interim"
                var outcome := "appeal outcome named in words, never blended or unnamed; overturned strictly apart from under-review and withdrawn strictly apart from no-appeal; absence stated in words, interim"
                var display := "appeal display rule stated exactly; an overturned outcome displayed for a case whose rowed appeal was withdrawn is refused, interim"
                var recording := "appeal recording stated: appeal, review, stay, upholding, overturning, remand, withdrawal and lapse recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unappealed":
                    subject = "subject unappealed before any rowed appeal, no appellant standing; unappealed distinct from appealing, under-review and no-appeal, interim"
                elif variant == "appealing":
                    appellant = "case appealing only by the rowed appellant on the rowed grounds, never by display accident or an unrowed appellant, review not yet begun; appealing distinct from unappealed and under-review, interim"
                elif variant == "under_review":
                    review = "case under review only where the rowed reviewer reviews by the rowed review method on an appealing or remanded case; under-review strictly apart from upheld, overturned and unappealed, interim"
                elif variant == "upheld":
                    outcome = "case upheld only where the rowed review upholds the appealed act under the rowed stay rule; upheld strictly apart from overturned and remanded, interim"
                elif variant == "overturned":
                    outcome = "case overturned only where the rowed review overturns the appealed act under the rowed stay rule; overturned strictly apart from merely under-review and from remanded, interim"
                elif variant == "remanded":
                    outcome = "case remanded only where the rowed review remands for re-hearing as rowed, stay kept, lifted or withdrawn as rowed; remanded distinct from merely under-review and withdrawn, interim"
                elif variant == "withdrawn":
                    outcome = "case withdrawn only where the rowed withdrawal trigger fires on a live appeal, stay withdrawn as rowed; withdrawn never presented no-appeal or unappealed, whether or not such a state was rowed, and distinct from lapsed, interim"
                elif variant == "lapsed":
                    outcome = "case lapsed only where the rowed lapse trigger fires on a temporary appeal, appeal lapsing without withdrawal; lapsed distinct from withdrawn and no-appeal, interim"
                elif variant == "no_appeal":
                    subject = "no appealed subject at all, stated in words; the surface prints its no-appeal row explicitly"
                    appellant = "no appellant, stated in words"
                    reviewer = "no reviewer, stated in words"
                    kind = "no appeal kind, stated in words"
                    grounds = "no appeal grounds, stated in words"
                    review = "no review method, stated in words"
                    stay = "no stay or suspension rule, stated in words"
                    outcome = "no appeal outcome, stated in words"
                    display = "no appeal display rule, stated in words"
                    recording = "no appeal record: only the no-appeal row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "appealed_subject": subject,
                    "appellant": appellant,
                    "reviewer": reviewer,
                    "appeal_kind": kind,
                    "appeal_grounds": grounds,
                    "review_method": review,
                    "stay_or_suspension_rule": stay,
                    "appeal_outcome": outcome,
                    "appeal_display_rule": display,
                    "appeal_recording": recording,
                    "presentation": "unappealed, appealing, under-review, upheld, overturned, remanded, withdrawn, lapsed and no-appeal distinguishable where rowed, with appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule and appeal outcome shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, appellant, reviewer, appeal kind, appeal grounds, review method, stay or suspension rule, appeal outcome, display rule and recording verbatim or print the recomputation point; withdrawn never becomes no-appeal and overturned never becomes merely under-review across a crossing, interim",
                    "distinction": "unappealed/appealing, appealing/under-review, under-review/upheld, upheld/overturned, overturned/remanded, remanded/withdrawn, withdrawn/lapsed, lapsed/no-appeal and under-review/unappealed distinct, interim",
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
        appellant: String, appellant_kind: String,
        reviewer: String, reviewer_kind: String,
        kind: String, grounds_rule: String,
        grounds_percent: int, review_method: String,
        stay_handling: String,
        withdrawal_trigger: String,
        lapse_trigger: String,
        display_rule: String, recording: String,
        unappealed_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not APPELLANT_KINDS.has(appellant_kind):
        return {"ok": false,
            "reason": "unrowed appellant kind"}
    if not REVIEWER_KINDS.has(reviewer_kind):
        return {"ok": false,
            "reason": "unrowed reviewer kind"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed appeal kind"}
    if not STAY_HANDLINGS.has(stay_handling):
        return {"ok": false,
            "reason": "unrowed stay handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_appeal := subject_kind == "none"
    if no_appeal:
        if _named(subject) or _named(appellant) \
                or appellant_kind != "none" \
                or _named(reviewer) \
                or reviewer_kind != "none" \
                or kind != "none" \
                or stay_handling != "none" \
                or unappealed_rowed \
                or grounds_percent != 0 \
                or not entries.is_empty() \
                or _named(grounds_rule) \
                or _named(review_method) \
                or _named(withdrawal_trigger) \
                or _named(lapse_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-appeal row carrying subject, appellant, reviewer, kind, unappealed state, grounds, entries or rules refused: absence stated, never blank, never collapsed into unappealed"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "appealed subject required"}
        if not _named(appellant) \
                or appellant_kind == "none":
            return {"ok": false,
                "reason": "appellant required: a case appealed by an unrowed appellant refused"}
        if not _named(reviewer) \
                or reviewer_kind == "none":
            return {"ok": false,
                "reason": "reviewer required: review by an unrowed reviewer refused"}
        if kind == "none":
            return {"ok": false,
                "reason": "appeal kind required"}
        if not _basis_ok(grounds_rule):
            return {"ok": false,
                "reason": "appeal grounds with basis in words required: a case accepted beyond unrowed grounds refused"}
        if not _basis_ok(review_method):
            return {"ok": false,
                "reason": "review method with basis in words required: overturned presented only where rowed"}
        if stay_handling == "none":
            return {"ok": false,
                "reason": "stay handling required: stay outcome invented contrary to rows refused"}
        if kind == "full" and grounds_percent != 100:
            return {"ok": false,
                "reason": "full kind requires rowed grounds of one hundred percent: grounds invented contrary to rows refused"}
        if (kind == "limited" or kind == "shared") \
                and (grounds_percent < 1 \
                    or grounds_percent > 99):
            return {"ok": false,
                "reason": "limited or shared kind requires rowed grounds percent from one to ninety-nine"}
        if (kind == "conditional" \
                or kind == "temporary") \
                and (grounds_percent < 1 \
                    or grounds_percent > 100):
            return {"ok": false,
                "reason": "conditional or temporary kind requires rowed grounds percent from one to one hundred"}
        if surface == "pause_step_states" \
                and _named(withdrawal_trigger):
            return {"ok": false,
                "reason": "withdrawal pause/step appeal refused interim: no withdrawal trigger rowed there"}
        if surface != "pause_step_states" \
                and not _basis_ok(withdrawal_trigger):
            return {"ok": false,
                "reason": "withdrawal trigger with basis in words required"}
        if kind == "temporary" \
                and not _basis_ok(lapse_trigger):
            return {"ok": false,
                "reason": "lapse trigger with basis in words required for temporary kind"}
        if kind != "temporary" \
                and _named(lapse_trigger):
            return {"ok": false,
                "reason": "lapse trigger on a non-temporary kind refused: lapsed apart from withdrawn"}
    var seen_review := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var ereview := String(e.get(
            "review_id", ""))
        var estate := String(e.get(
            "appeal_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(ereview) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, review, appeal state, display state and case required"}
        if edisplay in ["appealing", "under_review",
                "upheld", "overturned", "remanded"] \
                and estate != edisplay:
            return {"ok": false,
                "reason": "overturned entry displayed for a case whose rowed appeal was withdrawn or otherwise not in that state refused: withdrawn never presented appealing, under-review, upheld, overturned or remanded"}
        if edisplay in ["no_appeal",
                "unappealed"] and estate == "withdrawn":
            return {"ok": false,
                "reason": "withdrawn appeal displayed as merely no-appeal or unappealed refused: withdrawn never presented no-appeal"}
        if seen_review.has(ereview) \
                and String(seen_review[ereview]) \
                    != ecase \
                and stay_handling != "merged":
            return {"ok": false,
                "reason": "review silently shared by a second differing case refused: row merged stay handling or resolve explicitly"}
        seen_review[ereview] = ecase
    var initial_state := "unappealed"
    if no_appeal:
        initial_state = "no_appeal"
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind,
        "appellant": appellant,
        "appellant_kind": appellant_kind,
        "reviewer": reviewer,
        "reviewer_kind": reviewer_kind,
        "kind": kind,
        "grounds_rule": grounds_rule,
        "grounds_percent": grounds_percent,
        "review_method": review_method,
        "stay_handling": stay_handling,
        "withdrawal_trigger": withdrawal_trigger,
        "lapse_trigger": lapse_trigger,
        "display_rule": display_rule,
        "recording": recording,
        "unappealed_rowed": unappealed_rowed,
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


func grounds_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["grounds_percent"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"appellant": String(r["appellant"]),
        "reviewer": String(r["reviewer"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "grounds_percent": int(r["grounds_percent"])}


func begin_appeal(rid: String, appellant: String,
        grounds_rule: String, grounds_percent: int,
        stay_handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-appeal row cannot appeal"}
    if String(r["surface"]) \
            == "core_option_status_lists":
        return {"ok": false,
            "reason": "appealed core-option/status-list appeal refused interim: no appealed transition rowed there"}
    if String(r["state"]) != "unappealed":
        return {"ok": false,
            "reason": "appealing begins only from unappealed: appealing apart from under-review and withdrawn"}
    if appellant != String(r["appellant"]):
        return {"ok": false,
            "reason": "case appealed by an unrowed appellant refused"}
    if grounds_rule != String(r["grounds_rule"]) \
            or grounds_percent \
                > int(r["grounds_percent"]):
        return {"ok": false,
            "reason": "case accepted beyond unrowed grounds refused: grounds are the rowed grounds"}
    if grounds_percent < 1:
        return {"ok": false,
            "reason": "appealing on no grounds refused: appealing apart from unappealed"}
    if stay_handling \
            != String(r["stay_handling"]):
        return {"ok": false,
            "reason": "stay outcome invented contrary to rows refused: stay handling is the rowed handling"}
    r["state"] = "appealing"
    r["events"].append("appealing")
    return {"ok": true, "variant": present(rid),
        "grounds_percent": grounds_percent}


func begin_review(rid: String, reviewer: String,
        review_method: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) not in ["appealing",
            "remanded"]:
        return {"ok": false,
            "reason": "review begins only from appealing or remanded: under-review apart from unappealed, upheld and overturned"}
    if reviewer != String(r["reviewer"]):
        return {"ok": false,
            "reason": "case reviewed by an unrowed reviewer refused"}
    if review_method != String(r["review_method"]):
        return {"ok": false,
            "reason": "case reviewed by an unrowed review method refused: overturned presentation only where rowed"}
    r["state"] = "under_review"
    r["events"].append("under_review")
    return {"ok": true, "variant": present(rid)}


func _decide(rid: String, outcome: String,
        stay_handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "under_review":
        return {"ok": false,
            "reason": "appeal decided only from under-review: upheld, overturned and remanded strictly apart from merely appealing and from unappealed"}
    if stay_handling \
            != String(r["stay_handling"]):
        return {"ok": false,
            "reason": "stay outcome invented contrary to rows refused: stay handling is the rowed handling"}
    r["state"] = outcome
    r["events"].append(outcome)
    return {"ok": true, "variant": present(rid),
        "outcome": stay_handling}


func uphold_appeal(rid: String,
        stay_handling: String) -> Dictionary:
    return _decide(rid, "upheld", stay_handling)


func overturn_appeal(rid: String,
        stay_handling: String) -> Dictionary:
    return _decide(rid, "overturned", stay_handling)


func remand_appeal(rid: String,
        stay_handling: String) -> Dictionary:
    return _decide(rid, "remanded", stay_handling)


func withdraw_appeal(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "pause_step_states":
        return {"ok": false,
            "reason": "withdrawal pause/step appeal refused interim: no withdrawal trigger rowed there"}
    if trigger_text != String(r["withdrawal_trigger"]):
        return {"ok": false,
            "reason": "case withdrawn by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["appealing", "under_review",
            "remanded"]:
        return {"ok": false,
            "reason": "withdrawal only from a live appeal: withdrawn apart from unappealed, upheld, overturned and lapsed"}
    r["state"] = "withdrawn"
    r["events"].append("withdrawn")
    return {"ok": true, "variant": present(rid),
        "unappealed_rowed": bool(r["unappealed_rowed"])}


func lapse_appeal(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) != "temporary":
        return {"ok": false,
            "reason": "lapse on a non-temporary kind refused: lapsed apart from withdrawn"}
    if trigger_text != String(r["lapse_trigger"]):
        return {"ok": false,
            "reason": "case lapsed by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["appealing", "under_review",
            "remanded"]:
        return {"ok": false,
            "reason": "lapse only from a live temporary appeal: lapsed apart from unappealed and overturned"}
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
        var appellant_kind := String(r.get(
            "appellant_kind", ""))
        var reviewer_kind := String(r.get(
            "reviewer_kind", ""))
        var kind := String(r.get("kind", ""))
        var state := String(r.get("state", ""))
        var variant := String(r.get("variant", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not APPELLANT_KINDS.has(appellant_kind) \
                or not REVIEWER_KINDS.has(reviewer_kind) \
                or not KINDS.has(kind) \
                or not VARIANTS.has(state):
            return {"ok": false,
                "reason": "forged unrowed subject kind, appellant kind, reviewer kind, kind or state refused"}
        if subject_kind == "none":
            if state != "no_appeal" \
                    or variant == "unappealed":
                return {"ok": false,
                    "reason": "forged no-appeal carrying a state or presented unappealed refused"}
        else:
            if state == "withdrawn" \
                    and variant in ["no_appeal",
                        "unappealed"]:
                return {"ok": false,
                    "reason": "forged withdrawn appeal returning as merely no-appeal or unappealed after save/load refused: withdrawn never presented no-appeal"}
            if state == "under_review" \
                    and variant == "overturned":
                return {"ok": false,
                    "reason": "forged merely under-review case presented overturned after save/load refused"}
            if state == "lapsed" \
                    and variant == "withdrawn":
                return {"ok": false,
                    "reason": "forged lapsed appeal presented withdrawn after save/load refused"}
            if variant != "" and variant != state:
                return {"ok": false,
                    "reason": "forged appeal variant contradicting its rowed state after save/load refused"}
            if String(r.get("surface", "")) \
                    == "pause_step_states" \
                    and state == "withdrawn":
                return {"ok": false,
                    "reason": "forged withdrawal pause/step appeal refused: no withdrawal trigger rowed there"}
            if String(r.get("surface", "")) \
                    == "core_option_status_lists" \
                    and state in ["appealing",
                        "under_review", "upheld",
                        "overturned", "remanded",
                        "withdrawn", "lapsed"]:
                return {"ok": false,
                    "reason": "forged appealed core-option/status-list appeal refused: no appealed transition rowed there"}
            if not _named(String(r.get(
                    "appellant", ""))):
                return {"ok": false,
                    "reason": "forged unrowed appellant refused"}
            if not _named(String(r.get(
                    "reviewer", ""))):
                return {"ok": false,
                    "reason": "forged unrowed reviewer refused"}
            if not _basis_ok(String(r.get(
                    "grounds_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed appeal grounds refused"}
            if not _basis_ok(String(r.get(
                    "review_method", ""))):
                return {"ok": false,
                    "reason": "forged unrowed review method refused"}
            if not STAY_HANDLINGS.has(String(r.get(
                    "stay_handling", ""))) \
                    or String(r.get(
                        "stay_handling", "")) \
                        == "none":
                return {"ok": false,
                    "reason": "forged stay outcome invented contrary to rows refused"}
            if kind == "full" \
                    and int(r.get(
                        "grounds_percent", 0)) != 100:
                return {"ok": false,
                    "reason": "forged full kind without full grounds refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var ereview := String(e.get(
                    "review_id", ""))
                var estate := String(e.get(
                    "appeal_state", ""))
                var edisplay := String(e.get(
                    "display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay in ["appealing",
                        "under_review", "upheld",
                        "overturned", "remanded"] \
                        and estate != edisplay:
                    return {"ok": false,
                        "reason": "forged overturned entry displayed over a withdrawn rowed appeal refused"}
                if edisplay in ["no_appeal",
                        "unappealed"] \
                        and estate == "withdrawn":
                    return {"ok": false,
                        "reason": "forged withdrawn appeal displayed as merely no-appeal refused"}
                if seen.has(ereview) \
                        and String(seen[ereview]) != ecase \
                        and String(r.get(
                            "stay_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared review hazard refused"}
                seen[ereview] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
