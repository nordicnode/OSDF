extends RefCounted

## Prompt 1.49 sole owner: core inheritance forms.
## Host Prompt 1.48 cited, restated none. Template
## Prompt 70.80 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.80 and VERIFY-85-01-F15-1-49-inheritance.
## Registers 140.65/444.62 cited by label only.
## Attestation (84) and custody (61), provenance
## (48) and delegation (83), identity (58) and
## failure (47), absence (43), signalling (77),
## cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only the
## FORT_POSITION_SUCCESSION announcement token
## and MOOD_BUILDING_CLAIMED, SETUP_RECLAIM,
## DESIGNATE_CLAIM and DESIGNATE_UNCLAIM binds.
## It names no inherited subject, predecessor,
## successor, inheritance kind, succession
## trigger, share or division rule, contest
## handling, succession display rule or
## succession recording rule for core surfaces,
## so no classic inheritance rule is claimed and
## those tokens are not generalised. No invented
## classic inheritance behaviour and no v50/Steam
## behaviour is claimed. Every ruling below is
## interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## menu list displaying a succeeded claim for a
## case whose rowed inheritance was revoked
## while a second case silently shares that
## succession is refused (succeeded, inherited
## or contested display over a revoked or
## otherwise non-matching rowed inheritance,
## and one succession silently shared across
## differing cases unless merged contest
## handling is rowed); a revoked core
## inheritance returning as merely no-succession
## after save/load where no no-succession state
## was rowed is refused at definition, display
## and forged reload, and revoked is never
## presented no-succession or unclaimed whether
## or not such a state was rowed. A case
## inherited by an unrowed successor, accepted
## beyond an unrowed share or division rule, or
## given a contest outcome invented contrary to
## rows is refused. Unclaimed, claiming,
## inherited, succeeded, contested, revoking,
## revoked, lapsed and no-succession never
## collapse.

const VERIFY_ROW := "VERIFY-85-01-F15-1-49-inheritance"
const TEMPLATE_OWNER := "70.80"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu",
    "mode_selection", "world_fortress_entry",
    "adventure_entry", "core_options_quit"]
const TRANSITIONS := ["unclaimed", "inherited",
    "revocation"]
const VARIANTS := ["unclaimed", "claiming",
    "inherited", "succeeded", "contested",
    "revoking", "revoked", "lapsed",
    "no_succession"]
const SUBJECT_KINDS := ["menu_entry",
    "mode_selection",
    "world_fortress_entry_point",
    "adventure_entry_point", "core_option",
    "none"]
const PREDECESSORS := ["previous_menu_state",
    "earlier_world_fortress_entry",
    "superseded_mode_selection",
    "prior_core_option", "none"]
const SUCCESSOR_KINDS := ["succeeding_menu_state",
    "replacement_entry_point",
    "later_mode_selection",
    "retained_core_option", "none"]
const KINDS := ["full", "divided", "shared",
    "conditional", "temporary", "none"]
const CONTEST_HANDLINGS := ["held", "divided",
    "prioritised", "merged", "released",
    "left_unclaimed", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "adventure_entry/revocation":
        "no revocation adventure-entry inheritance interim: adventure entry points stand unclaimed, claiming, inherited, succeeded, contested or lapsed and no revocation trigger is rowed there",
    "core_options_quit/inherited":
        "no inherited core-options/quit inheritance interim: core options and quit entries stand unclaimed or no-succession and no inherited transition is rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "inherited subject stated (menu entry, mode selection, world or fortress entry point, adventure entry point or core option as rowed); absence of an inherited subject stated in words, interim"
                var predecessor := "predecessor stated (previous menu state, earlier world or fortress entry, superseded mode selection or prior core option as rowed), exactly as rowed and never assumed; absence of a predecessor stated in words, interim"
                var successor := "successor stated (succeeding menu state, replacement entry point, later mode selection or retained core option as rowed), exactly as rowed and never assumed; a case inherited by an unrowed successor is refused; absence stated in words, interim"
                var kind := "inheritance kind named in words, never a blended or unnamed kind; absence of an inheritance kind stated in words, interim"
                var trigger := "succession trigger named in words, never a blended or unnamed trigger, and succeeded presentation only where rowed; absence stated in words, interim"
                var share := "share or division rule named in words, never a blended or unnamed rule; a case accepted beyond an unrowed share or division rule is refused; absence stated in words, interim"
                var contest := "contest handling stated exactly as rowed, whether inherited cases are held, divided, prioritised, merged, released or left unclaimed; a contest outcome invented contrary to rows is refused; absence stated in words, interim"
                var display := "succession display rule stated exactly; a succeeded claim displayed for a case whose rowed inheritance was revoked is refused, interim"
                var recording := "succession recording stated: claiming, inheritance, succession, contest, revocation and lapse recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unclaimed":
                    subject = "subject unclaimed before any rowed inheritance, no successor standing; unclaimed distinct from claiming, inherited and no-succession, interim"
                elif variant == "claiming":
                    successor = "case claiming only by the rowed successor on the rowed share or division rule, never by display accident or an unrowed successor, inheritance not yet complete; claiming distinct from unclaimed and inherited, interim"
                elif variant == "inherited":
                    successor = "case inherited only by the rowed successor from the rowed predecessor on the rowed share or division rule; inherited strictly apart from succeeded and unclaimed, interim"
                elif variant == "succeeded":
                    trigger = "case succeeded only where the rowed succession trigger has fired on an inherited case; succeeded strictly apart from merely inherited and from contested, interim"
                elif variant == "contested":
                    contest = "case contested only where a contest is raised as rowed against an inherited or succeeded case, held, divided, prioritised, merged, released or left unclaimed as rowed; contested distinct from succeeded and revoking, interim"
                elif variant == "revoking":
                    trigger = "case revoking only on the rowed revocation trigger while the inheritance still stands, share or standing withdrawn only as rowed; revoking distinct from contested and revoked, interim"
                elif variant == "revoked":
                    trigger = "case revoked only where the rowed revocation completes, inheritance withdrawn; revoked never presented no-succession or unclaimed, whether or not such a state was rowed, and distinct from lapsed, interim"
                elif variant == "lapsed":
                    trigger = "case lapsed only where the rowed lapse trigger fires on a temporary inheritance, succession lapsing without revocation; lapsed distinct from revoked and no-succession, interim"
                elif variant == "no_succession":
                    subject = "no inherited subject at all, stated in words; the surface prints its no-succession row explicitly"
                    predecessor = "no predecessor, stated in words"
                    successor = "no successor, stated in words"
                    kind = "no inheritance kind, stated in words"
                    trigger = "no succession trigger, stated in words"
                    share = "no share or division rule, stated in words"
                    contest = "no contest handling, stated in words"
                    display = "no succession display rule, stated in words"
                    recording = "no succession record: only the no-succession row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "inherited_subject": subject,
                    "predecessor": predecessor,
                    "successor": successor,
                    "inheritance_kind": kind,
                    "succession_trigger": trigger,
                    "share_or_division_rule": share,
                    "contest_handling": contest,
                    "succession_display_rule": display,
                    "succession_recording": recording,
                    "presentation": "unclaimed, claiming, inherited, succeeded, contested, revoking, revoked, lapsed and no-succession distinguishable where rowed, with predecessor, successor, inheritance kind, succession trigger, share or division rule and contest handling shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, predecessor, successor, inheritance kind, succession trigger, share or division rule, contest handling, display rule and recording verbatim or print the recomputation point; revoked never becomes no-succession and succeeded never becomes merely inherited across a crossing, interim",
                    "distinction": "unclaimed/claiming, claiming/inherited, inherited/succeeded, succeeded/contested, contested/revoking, revoking/revoked, revoked/lapsed, lapsed/no-succession and inherited/unclaimed distinct, interim",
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
        predecessor: String, successor: String,
        successor_kind: String, kind: String,
        succession_trigger: String,
        share_rule: String, share_percent: int,
        contest_handling: String,
        revocation_trigger: String,
        lapse_trigger: String,
        display_rule: String, recording: String,
        unclaimed_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not PREDECESSORS.has(predecessor):
        return {"ok": false,
            "reason": "unrowed predecessor"}
    if not SUCCESSOR_KINDS.has(successor_kind):
        return {"ok": false,
            "reason": "unrowed successor kind"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed inheritance kind"}
    if not CONTEST_HANDLINGS.has(contest_handling):
        return {"ok": false,
            "reason": "unrowed contest handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_succession := subject_kind == "none"
    if no_succession:
        if _named(subject) or predecessor != "none" \
                or _named(successor) \
                or successor_kind != "none" \
                or kind != "none" \
                or contest_handling != "none" \
                or unclaimed_rowed \
                or share_percent != 0 \
                or not entries.is_empty() \
                or _named(succession_trigger) \
                or _named(share_rule) \
                or _named(revocation_trigger) \
                or _named(lapse_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-succession row carrying subject, predecessor, successor, kind, unclaimed state, share, entries or rules refused: absence stated, never blank, never collapsed into unclaimed"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "inherited subject required"}
        if predecessor == "none":
            return {"ok": false,
                "reason": "predecessor required: succession from an unrowed predecessor refused"}
        if not _named(successor) \
                or successor_kind == "none":
            return {"ok": false,
                "reason": "successor required: a case inherited by an unrowed successor refused"}
        if kind == "none":
            return {"ok": false,
                "reason": "inheritance kind required"}
        if not _basis_ok(succession_trigger):
            return {"ok": false,
                "reason": "succession trigger with basis in words required: succeeded presented only where rowed"}
        if not _basis_ok(share_rule):
            return {"ok": false,
                "reason": "share or division rule with basis in words required: a case accepted beyond an unrowed share or division rule refused"}
        if contest_handling == "none":
            return {"ok": false,
                "reason": "contest handling required: contest outcome invented contrary to rows refused"}
        if kind == "full" and share_percent != 100:
            return {"ok": false,
                "reason": "full kind requires rowed share of one hundred percent: share invented contrary to rows refused"}
        if (kind == "divided" or kind == "shared") \
                and (share_percent < 1 \
                    or share_percent > 99):
            return {"ok": false,
                "reason": "divided or shared kind requires rowed share percent from one to ninety-nine"}
        if (kind == "conditional" \
                or kind == "temporary") \
                and (share_percent < 1 \
                    or share_percent > 100):
            return {"ok": false,
                "reason": "conditional or temporary kind requires rowed share percent from one to one hundred"}
        if surface == "adventure_entry" \
                and _named(revocation_trigger):
            return {"ok": false,
                "reason": "revocation adventure-entry inheritance refused interim: no revocation trigger rowed there"}
        if surface != "adventure_entry" \
                and not _basis_ok(revocation_trigger):
            return {"ok": false,
                "reason": "revocation trigger with basis in words required"}
        if kind == "temporary" \
                and not _basis_ok(lapse_trigger):
            return {"ok": false,
                "reason": "lapse trigger with basis in words required for temporary kind"}
        if kind != "temporary" \
                and _named(lapse_trigger):
            return {"ok": false,
                "reason": "lapse trigger on a non-temporary kind refused: lapsed apart from revoked"}
    var seen_succession := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var esucc := String(e.get(
            "succession_id", ""))
        var estate := String(e.get(
            "inheritance_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(esucc) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, succession, inheritance state, display state and case required"}
        if edisplay in ["inherited", "succeeded",
                "contested"] and estate != edisplay:
            return {"ok": false,
                "reason": "succeeded entry displayed for a case whose rowed inheritance was revoked or otherwise not in that state refused: revoked never presented inherited, succeeded or contested"}
        if edisplay in ["no_succession",
                "unclaimed"] and estate == "revoked":
            return {"ok": false,
                "reason": "revoked inheritance displayed as merely no-succession or unclaimed refused: revoked never presented no-succession"}
        if seen_succession.has(esucc) \
                and String(seen_succession[esucc]) \
                    != ecase \
                and contest_handling != "merged":
            return {"ok": false,
                "reason": "succession silently shared by a second differing case refused: row merged contest handling or resolve explicitly"}
        seen_succession[esucc] = ecase
    var initial_state := "unclaimed"
    if no_succession:
        initial_state = "no_succession"
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind,
        "predecessor": predecessor,
        "successor": successor,
        "successor_kind": successor_kind,
        "kind": kind,
        "succession_trigger": succession_trigger,
        "share_rule": share_rule,
        "share_percent": share_percent,
        "contest_handling": contest_handling,
        "revocation_trigger": revocation_trigger,
        "lapse_trigger": lapse_trigger,
        "display_rule": display_rule,
        "recording": recording,
        "unclaimed_rowed": unclaimed_rowed,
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


func share_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["share_percent"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"predecessor": String(r["predecessor"]),
        "successor": String(r["successor"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "share_percent": int(r["share_percent"])}


func begin_claim(rid: String, successor: String,
        share_rule: String, share_percent: int,
        contest_handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-succession row cannot claim"}
    if String(r["surface"]) \
            == "core_options_quit":
        return {"ok": false,
            "reason": "inherited core-options/quit inheritance refused interim: no inherited transition rowed there"}
    if String(r["state"]) != "unclaimed":
        return {"ok": false,
            "reason": "claiming begins only from unclaimed: claiming apart from inherited and revoked"}
    if successor != String(r["successor"]):
        return {"ok": false,
            "reason": "case inherited by an unrowed successor refused"}
    if share_rule != String(r["share_rule"]) \
            or share_percent \
                > int(r["share_percent"]):
        return {"ok": false,
            "reason": "case accepted beyond an unrowed share or division rule refused: share is the rowed rule"}
    if share_percent < 1:
        return {"ok": false,
            "reason": "claiming on no share refused: claiming apart from unclaimed"}
    if contest_handling \
            != String(r["contest_handling"]):
        return {"ok": false,
            "reason": "contest outcome invented contrary to rows refused: contest handling is the rowed handling"}
    r["state"] = "claiming"
    r["events"].append("claiming")
    return {"ok": true, "variant": present(rid),
        "share_percent": share_percent}


func complete_inheritance(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "claiming":
        return {"ok": false,
            "reason": "inheritance completes only from claiming: inherited apart from claiming and succeeded"}
    r["state"] = "inherited"
    r["events"].append("inherited")
    return {"ok": true, "variant": present(rid)}


func succeed(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "inherited":
        return {"ok": false,
            "reason": "succession only of an inherited case: succeeded strictly apart from merely inherited, and an unclaimed or revoked case is never presented succeeded"}
    if trigger_text \
            != String(r["succession_trigger"]):
        return {"ok": false,
            "reason": "case succeeded by an unrowed succession trigger refused: succeeded presentation only where rowed"}
    r["state"] = "succeeded"
    r["events"].append("succeeded")
    return {"ok": true, "variant": present(rid),
        "succession_trigger": trigger_text}


func contest_succession(rid: String,
        contest_handling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    var state := String(r["state"])
    if state not in ["inherited", "succeeded"]:
        return {"ok": false,
            "reason": "contest only against an inherited or succeeded case: contested apart from unclaimed and revoked"}
    if contest_handling \
            != String(r["contest_handling"]):
        return {"ok": false,
            "reason": "contest outcome invented contrary to rows refused: contest handling is the rowed handling"}
    r["state"] = "contested"
    r["events"].append("contested")
    return {"ok": true, "variant": present(rid),
        "outcome": contest_handling}


func settle_contest(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["state"]) != "contested":
        return {"ok": false,
            "reason": "contest settles only from contested: contested apart from succeeded and revoking"}
    var handling := String(r["contest_handling"])
    if handling == "left_unclaimed":
        r["state"] = "unclaimed"
    elif handling == "prioritised":
        if trigger_text \
                != String(r["succession_trigger"]):
            return {"ok": false,
                "reason": "contest prioritised by an unrowed succession trigger refused"}
        r["state"] = "succeeded"
    else:
        r["state"] = "inherited"
    r["events"].append("settled:" + String(r["state"]))
    return {"ok": true, "variant": present(rid),
        "outcome": handling}


func begin_revocation(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "adventure_entry":
        return {"ok": false,
            "reason": "revocation adventure-entry inheritance refused interim: no revocation trigger rowed there"}
    if trigger_text != String(r["revocation_trigger"]):
        return {"ok": false,
            "reason": "case revoked by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["inherited", "succeeded",
            "contested"]:
        return {"ok": false,
            "reason": "revocation only from inherited, succeeded or contested: revoked apart from unclaimed and lapsed"}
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
        "unclaimed_rowed": bool(r["unclaimed_rowed"])}


func lapse_succession(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) != "temporary":
        return {"ok": false,
            "reason": "lapse on a non-temporary kind refused: lapsed apart from revoked"}
    if trigger_text != String(r["lapse_trigger"]):
        return {"ok": false,
            "reason": "case lapsed by an unrowed trigger refused"}
    var state := String(r["state"])
    if state not in ["inherited", "succeeded"]:
        return {"ok": false,
            "reason": "lapse only from a live temporary inheritance: lapsed apart from unclaimed and contested"}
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
        var predecessor := String(r.get("predecessor", ""))
        var successor_kind := String(r.get(
            "successor_kind", ""))
        var kind := String(r.get("kind", ""))
        var state := String(r.get("state", ""))
        var variant := String(r.get("variant", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not PREDECESSORS.has(predecessor) \
                or not SUCCESSOR_KINDS.has(successor_kind) \
                or not KINDS.has(kind) \
                or not VARIANTS.has(state):
            return {"ok": false,
                "reason": "forged unrowed subject kind, predecessor, successor kind, kind or state refused"}
        if subject_kind == "none":
            if state != "no_succession" \
                    or variant == "unclaimed":
                return {"ok": false,
                    "reason": "forged no-succession carrying a state or presented unclaimed refused"}
        else:
            if state == "revoked" \
                    and variant in ["no_succession",
                        "unclaimed"]:
                return {"ok": false,
                    "reason": "forged revoked inheritance returning as merely no-succession or unclaimed after save/load refused: revoked never presented no-succession"}
            if state == "inherited" \
                    and variant == "succeeded":
                return {"ok": false,
                    "reason": "forged merely inherited case presented succeeded after save/load refused"}
            if state == "lapsed" \
                    and variant == "revoked":
                return {"ok": false,
                    "reason": "forged lapsed inheritance presented revoked after save/load refused"}
            if String(r.get("surface", "")) \
                    == "adventure_entry" \
                    and (state == "revoking" \
                        or state == "revoked"):
                return {"ok": false,
                    "reason": "forged revocation adventure-entry inheritance refused: no revocation trigger rowed there"}
            if String(r.get("surface", "")) \
                    == "core_options_quit" \
                    and state in ["claiming",
                        "inherited", "succeeded",
                        "contested", "revoking",
                        "revoked", "lapsed"]:
                return {"ok": false,
                    "reason": "forged inherited core-options/quit inheritance refused: no inherited transition rowed there"}
            if not _named(String(r.get(
                    "successor", ""))):
                return {"ok": false,
                    "reason": "forged unrowed successor refused"}
            if not _basis_ok(String(r.get(
                    "succession_trigger", ""))):
                return {"ok": false,
                    "reason": "forged unrowed succession trigger refused"}
            if not _basis_ok(String(r.get(
                    "share_rule", ""))):
                return {"ok": false,
                    "reason": "forged unrowed share or division rule refused"}
            if not CONTEST_HANDLINGS.has(String(r.get(
                    "contest_handling", ""))) \
                    or String(r.get(
                        "contest_handling", "")) \
                        == "none":
                return {"ok": false,
                    "reason": "forged contest outcome invented contrary to rows refused"}
            if kind == "full" \
                    and int(r.get(
                        "share_percent", 0)) != 100:
                return {"ok": false,
                    "reason": "forged full kind without full share refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var esucc := String(e.get(
                    "succession_id", ""))
                var estate := String(e.get(
                    "inheritance_state", ""))
                var edisplay := String(e.get(
                    "display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay in ["inherited",
                        "succeeded", "contested"] \
                        and estate != edisplay:
                    return {"ok": false,
                        "reason": "forged succeeded entry displayed over a revoked rowed inheritance refused"}
                if edisplay in ["no_succession",
                        "unclaimed"] \
                        and estate == "revoked":
                    return {"ok": false,
                        "reason": "forged revoked inheritance displayed as merely no-succession refused"}
                if seen.has(esucc) \
                        and String(seen[esucc]) != ecase \
                        and String(r.get(
                            "contest_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared succession hazard refused"}
                seen[esucc] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
