extends RefCounted

## Prompt 1.45 sole owner: core saturation forms.
## Host Prompt 1.44 cited, restated none. Template
## Prompt 70.76 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.76 and VERIFY-81-01-F15-1-45-saturation.
## Registers 140.61/444.58 cited by label only.
## Escalation (80) and capacity (56), feedback
## (65) and boundary (45), allocation (70) and
## aggregation (71), failure (47) and absence
## (43), signalling (77), cited by label, never
## restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names specific caps only:
## FPS_CAP:100 and G_FPS_CAP:50 in init.txt;
## POPULATION_CAP:200, STRICT_POPULATION_CAP:220,
## BABY_CHILD_CAP:100:1000, VISITOR_CAP:100,
## INVASION_SOLDIER_CAP:120,
## INVASION_MONSTER_CAP:40,
## SPECIFIC_SEED_CAP:200 and
## FORTRESS_SEED_CAP:3000 in d_init.txt; and
## MEGABEAST_CAP, SEMIMEGABEAST_CAP and SITE_CAP
## values in world_gen.txt. It names no saturated
## subject, saturation source, saturation kind,
## onset threshold, marginal-effect rule, hard
## cap, overflow handling, relief trigger,
## saturation display rule or saturation
## recording rule for core surfaces, and no
## saturation, diminishing, marginal, overflow
## or relief token in the checked init/interface
## text. Those specific caps are not generalised
## into a classic core saturation rule. No
## invented classic saturation behaviour and no
## v50/Steam behaviour is claimed. Every ruling
## below is interim, project-chosen, non-classic.
## Hazards repaired, labelled interim: a core
## list displaying saturated saturation for a
## case whose rowed saturation was relieved
## while a second case silently shares that
## saturation is refused (saturated display over
## a relieved rowed saturation, and one
## saturation silently shared across differing
## cases unless merged overflow handling is
## rowed); an overflow core saturation returning
## as merely diminishing after save/load where no
## diminishing was rowed is refused at
## definition, display and forged reload. A case
## saturated from an unrowed source, capped by
## an unrowed onset, or given marginal effect
## invented contrary to rows is refused.
## Unsaturated, approaching, onset, diminishing,
## saturated, overflow, relieving, relieved and
## no-saturation never collapse.

const VERIFY_ROW := "VERIFY-81-01-F15-1-45-saturation"
const TEMPLATE_OWNER := "70.76"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_entries",
    "world_fortress_lists",
    "mode_selection_entries",
    "embark_continue_lists",
    "core_option_totals"]
const TRANSITIONS := ["load", "onset", "cap",
    "relief"]
const VARIANTS := ["unsaturated", "approaching",
    "onset", "diminishing", "saturated",
    "overflow", "relieving", "relieved",
    "no_saturation"]
const SUBJECT_KINDS := ["menu_entry",
    "world_fortress_entry", "mode_entry",
    "embark_entry", "core_option", "none"]
const SOURCES := ["menu_category", "world_state",
    "mode_designation", "core_setting", "none"]
const KINDS := ["diminishing", "hard_capped",
    "spilling", "none"]
const OVERFLOW_HANDLINGS := ["held", "diminished",
    "prioritised", "merged", "released",
    "left_unsaturated", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "title_main_menu_entries/cap":
        "no cap title/main-menu saturation interim: no saturated case is rowed on the title surface, it stands unsaturated, approaching, onset or diminishing and never caps",
    "core_option_totals/relief":
        "no relief core-option-total saturation interim: core option totals have no relief trigger rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "saturated subject stated (menu entry, world or fortress entry, mode entry, embark entry or core option as rowed); absence of a saturated subject stated in words, interim"
                var source := "saturation source stated (menu category, world state, mode designation or core setting as rowed), exactly as rowed and never assumed; absence of a saturation source stated in words, interim"
                var kind := "saturation kind stated exactly as rowed, never a blended or unnamed kind; absence of a saturation kind stated in words, interim"
                var onset := "onset threshold stated exactly as rowed, never a blended or unnamed threshold; absence of an onset threshold stated in words, interim"
                var marginal := "marginal-effect rule stated exactly as rowed, what effect is kept, reduced or withdrawn past onset; marginal effect invented contrary to rows is refused; absence stated in words, interim"
                var cap := "hard cap stated exactly as rowed, never a blended or unnamed cap; absence of a hard cap stated in words, interim"
                var overflow := "overflow handling stated exactly as rowed: further load held, diminished, prioritised, merged, released or left unsaturated; overflow strictly apart from saturated and diminishing, interim"
                var relief := "relief trigger stated exactly as rowed, and when a case counts as relieved rather than relieving; absence stated in words, interim"
                var display := "saturation display rule stated exactly; saturated saturation displayed over a relieved rowed saturation is refused, interim"
                var recording := "saturation recording stated: onset, diminishing, cap, overflow and relief recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unsaturated":
                    subject = "subject unsaturated below the rowed onset, full marginal effect kept; unsaturated distinct from approaching, relieved and no-saturation, interim"
                elif variant == "approaching":
                    onset = "case approaching only immediately below the rowed onset threshold by the rowed rule; approaching distinct from unsaturated and onset, interim"
                elif variant == "onset":
                    onset = "case at onset only where the rowed onset threshold is crossed by the rowed rule, never by display accident or an unrowed source; onset distinct from approaching, diminishing and unsaturated, interim"
                elif variant == "diminishing":
                    marginal = "case diminishing only past onset and below the hard cap where diminishing is rowed, marginal effect reduced exactly as rowed; diminishing distinct from onset and saturated, interim"
                elif variant == "saturated":
                    cap = "case saturated only where the rowed hard cap is reached, further load held, diminished, prioritised, merged, released or left unsaturated as rowed; saturated strictly apart from diminishing, overflow and relieved, interim"
                elif variant == "overflow":
                    overflow = "case in overflow only past the rowed hard cap where overflow presentation is rowed, handled exactly as rowed; overflow never presented as diminishing or saturated, interim"
                elif variant == "relieving":
                    relief = "case relieving only on the rowed relief trigger while load remains at or past onset, marginal effect restored only as rowed; relieving distinct from overflow and relieved, interim"
                elif variant == "relieved":
                    relief = "case relieved only where the rowed relief brings load below onset, never presented as unsaturated or saturated; relieved distinct from relieving and no-saturation, interim"
                elif variant == "no_saturation":
                    subject = "no saturated subject at all, stated in words; the surface prints its no-saturation row explicitly"
                    source = "no saturation source, stated in words"
                    kind = "no saturation kind, stated in words"
                    onset = "no onset threshold, stated in words"
                    marginal = "no marginal-effect rule, stated in words"
                    cap = "no hard cap, stated in words"
                    overflow = "no overflow handling, stated in words"
                    relief = "no relief trigger, stated in words"
                    display = "no saturation display rule, stated in words"
                    recording = "no saturation record: only the no-saturation row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "saturated_subject": subject,
                    "saturation_source": source,
                    "saturation_kind": kind,
                    "onset_threshold": onset,
                    "marginal_effect_rule": marginal,
                    "hard_cap": cap,
                    "overflow_handling": overflow,
                    "relief_trigger": relief,
                    "saturation_display_rule": display,
                    "saturation_recording": recording,
                    "presentation": "unsaturated, approaching, onset, diminishing, saturated, overflow, relieving, relieved and no-saturation distinguishable where rowed, with source, kind, onset threshold, marginal-effect rule and hard cap shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, source, kind, onset threshold, marginal-effect rule, hard cap, overflow handling, relief trigger, display rule and recording verbatim or print the recomputation point; relieved never becomes saturated and overflow never becomes diminishing across a crossing, interim",
                    "distinction": "unsaturated/approaching, approaching/onset, onset/diminishing, diminishing/saturated, saturated/overflow, overflow/relieving, relieving/relieved, relieved/no-saturation and onset/unsaturated distinct, interim",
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
        onset_threshold: String, onset_level: int,
        marginal_rule: String, marginal_percent: int,
        hard_cap: String, cap_level: int,
        overflow_handling: String,
        relief_trigger: String,
        display_rule: String, recording: String,
        diminishing_rowed: bool,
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
            "reason": "unrowed saturation source"}
    if not KINDS.has(kind):
        return {"ok": false,
            "reason": "unrowed saturation kind"}
    if not OVERFLOW_HANDLINGS.has(overflow_handling):
        return {"ok": false,
            "reason": "unrowed overflow handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_saturation := subject_kind == "none"
    if no_saturation:
        if _named(subject) or source != "none" \
                or kind != "none" \
                or overflow_handling != "none" \
                or diminishing_rowed \
                or onset_level != 0 or cap_level != 0 \
                or marginal_percent != 0 \
                or not entries.is_empty() \
                or _named(onset_threshold) \
                or _named(marginal_rule) \
                or _named(hard_cap) \
                or _named(relief_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-saturation row carrying subject, source, kind, diminishing, onset, cap, marginal effect, entries or rules refused: absence stated, never blank, never collapsed into unsaturated"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "saturated subject required"}
        if source == "none":
            return {"ok": false,
                "reason": "saturation source required"}
        if kind == "none":
            return {"ok": false,
                "reason": "saturation kind required"}
        if not _basis_ok(onset_threshold) \
                or onset_level < 2:
            return {"ok": false,
                "reason": "onset threshold with basis in words and a rowed level at least two required: capped by an unrowed onset refused"}
        if not _basis_ok(hard_cap) \
                or cap_level <= onset_level:
            return {"ok": false,
                "reason": "hard cap with basis in words and a rowed level past onset required"}
        if not _basis_ok(marginal_rule):
            return {"ok": false,
                "reason": "marginal-effect rule with basis in words required: marginal effect invented contrary to rows refused"}
        if kind == "hard_capped" \
                and marginal_percent != 0:
            return {"ok": false,
                "reason": "hard-capped kind with nonzero marginal effect past onset refused: marginal effect invented contrary to rows"}
        if kind != "hard_capped" \
                and (marginal_percent < 1 \
                    or marginal_percent > 99):
            return {"ok": false,
                "reason": "diminishing or spilling kind requires rowed marginal percent from one to ninety-nine: full marginal effect past onset refused"}
        if cap_level > onset_level + 1 \
                and not diminishing_rowed:
            return {"ok": false,
                "reason": "diminishing interval between onset and hard cap where no diminishing was rowed refused: overflow never returns as merely diminishing"}
        if overflow_handling == "diminished" \
                and not diminishing_rowed:
            return {"ok": false,
                "reason": "diminished overflow handling where no diminishing was rowed refused"}
        if overflow_handling == "none":
            return {"ok": false,
                "reason": "overflow handling required"}
        if surface == "core_option_totals" \
                and _named(relief_trigger):
            return {"ok": false,
                "reason": "relief core-option-total saturation refused interim: no relief trigger rowed there"}
        if surface != "core_option_totals" \
                and not _basis_ok(relief_trigger):
            return {"ok": false,
                "reason": "relief trigger with basis in words required"}
    var seen_saturation := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var esat := String(e.get("saturation_id", ""))
        var estate := String(e.get("saturation_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(esat) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, saturation, saturation state, display state and case required"}
        if edisplay == "saturated" \
                and estate != "saturated":
            return {"ok": false,
                "reason": "saturated saturation displayed for a case whose rowed saturation was relieved or otherwise not saturated refused: relieved never presented saturated"}
        if edisplay == "diminishing" \
                and not diminishing_rowed:
            return {"ok": false,
                "reason": "diminishing display where no diminishing was rowed refused: overflow never presented merely diminishing"}
        if seen_saturation.has(esat) \
                and String(seen_saturation[esat]) != ecase \
                and overflow_handling != "merged":
            return {"ok": false,
                "reason": "saturation silently shared by a second differing case refused: row merged overflow handling or resolve explicitly"}
        seen_saturation[esat] = ecase
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "source": source,
        "kind": kind,
        "onset_threshold": onset_threshold,
        "onset_level": onset_level,
        "marginal_rule": marginal_rule,
        "marginal_percent": marginal_percent,
        "hard_cap": hard_cap, "cap_level": cap_level,
        "overflow_handling": overflow_handling,
        "relief_trigger": relief_trigger,
        "display_rule": display_rule,
        "recording": recording,
        "diminishing_rowed": diminishing_rowed,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "load_level": 0, "effect_points": 0,
        "relieving": false, "relieved": false,
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return "no_saturation"
    if bool(r["relieved"]):
        return "relieved"
    if bool(r["relieving"]):
        return "relieving"
    var load_level := int(r["load_level"])
    if load_level > int(r["cap_level"]):
        return "overflow"
    if load_level == int(r["cap_level"]):
        return "saturated"
    if load_level > int(r["onset_level"]):
        return "diminishing"
    if load_level == int(r["onset_level"]):
        return "onset"
    if load_level > 0 \
            and load_level == int(r["onset_level"]) - 1:
        return "approaching"
    return "unsaturated"


func load_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["load_level"])


func effect_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["effect_points"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"source": String(r["source"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "load_level": int(r["load_level"]),
        "effect_points": int(r["effect_points"])}


func _effect_for(r: Dictionary, load_level: int) -> int:
    var onset_level := int(r["onset_level"])
    var cap_level := int(r["cap_level"])
    var marginal := int(r["marginal_percent"])
    var full_units := mini(load_level, onset_level - 1)
    var diminished_units := maxi(0,
        mini(load_level, cap_level) - onset_level + 1)
    var overflow_units := maxi(0, load_level - cap_level)
    var overflow_marginal := 0
    match String(r["overflow_handling"]):
        "diminished":
            overflow_marginal = marginal / 2
        "prioritised", "merged":
            overflow_marginal = marginal
    return full_units * 100 \
        + diminished_units * marginal \
        + overflow_units * overflow_marginal


func load_case(rid: String, source: String,
        onset_threshold: String, marginal_rule: String,
        marginal_percent: int,
        hard_cap: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-saturation row cannot load"}
    if source != String(r["source"]):
        return {"ok": false,
            "reason": "case saturated from an unrowed source refused"}
    if onset_threshold != String(r["onset_threshold"]):
        return {"ok": false,
            "reason": "case capped by an unrowed onset refused: onset threshold is the rowed onset"}
    if marginal_rule != String(r["marginal_rule"]) \
            or marginal_percent \
                != int(r["marginal_percent"]):
        return {"ok": false,
            "reason": "marginal effect invented contrary to rows refused: full marginal effect past onset never kept unrowed"}
    if hard_cap != String(r["hard_cap"]):
        return {"ok": false,
            "reason": "hard cap invented contrary to rows refused"}
    var load_level := int(r["load_level"])
    var cap_level := int(r["cap_level"])
    if load_level >= cap_level:
        var handling := String(r["overflow_handling"])
        if handling in ["diminished", "prioritised",
                "merged"]:
            r["load_level"] = load_level + 1
            r["effect_points"] = _effect_for(r,
                int(r["load_level"]))
            r["relieving"] = false
            r["relieved"] = false
            r["events"].append("overflow:" + handling)
            return {"ok": true, "variant": present(rid),
                "outcome": handling,
                "load_level": int(r["load_level"]),
                "effect_points": int(r["effect_points"])}
        r["events"].append("further-load:" + handling)
        return {"ok": true, "variant": present(rid),
            "outcome": handling,
            "load_level": load_level,
            "effect_points": int(r["effect_points"])}
    if String(r["surface"]) \
            == "title_main_menu_entries" \
            and load_level + 1 >= cap_level:
        return {"ok": false,
            "reason": "cap title/main-menu saturation refused interim: no saturated case rowed on the title surface"}
    r["load_level"] = load_level + 1
    r["effect_points"] = _effect_for(r,
        int(r["load_level"]))
    r["relieving"] = false
    r["relieved"] = false
    r["events"].append("load:" + present(rid))
    return {"ok": true, "variant": present(rid),
        "load_level": int(r["load_level"]),
        "effect_points": int(r["effect_points"])}


func cap_case(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "title_main_menu_entries":
        return {"ok": false,
            "reason": "cap title/main-menu saturation refused interim: no saturated case rowed on the title surface"}
    if int(r["load_level"]) < int(r["cap_level"]):
        return {"ok": false,
            "reason": "hard cap not reached: saturated apart from diminishing"}
    r["events"].append("cap:"
        + String(r["overflow_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["overflow_handling"])}


func relieve(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) == "core_option_totals":
        return {"ok": false,
            "reason": "relief core-option-total saturation refused interim: no relief trigger rowed there"}
    if trigger_text != String(r["relief_trigger"]):
        return {"ok": false,
            "reason": "case relieved by an unrowed trigger refused"}
    if int(r["load_level"]) < int(r["onset_level"]) \
            or bool(r["relieved"]):
        return {"ok": false,
            "reason": "unsaturated, approaching or already relieved case cannot relieve: relieved apart from unsaturated"}
    r["load_level"] = int(r["load_level"]) - 1
    r["effect_points"] = _effect_for(r,
        int(r["load_level"]))
    if int(r["load_level"]) < int(r["onset_level"]):
        r["relieved"] = true
        r["relieving"] = false
        r["events"].append("relieved")
    else:
        r["relieving"] = true
        r["relieved"] = false
        r["events"].append("relieving")
    return {"ok": true, "variant": present(rid),
        "load_level": int(r["load_level"]),
        "effect_points": int(r["effect_points"])}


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
        if not SUBJECT_KINDS.has(subject_kind) \
                or not SOURCES.has(source) \
                or not KINDS.has(kind):
            return {"ok": false,
                "reason": "forged unrowed subject kind, source or kind refused"}
        if subject_kind == "none":
            if int(r.get("load_level", 0)) != 0 \
                    or String(r.get("variant", "")) \
                        == "unsaturated":
                return {"ok": false,
                    "reason": "forged no-saturation carrying load or presented unsaturated refused"}
        else:
            var variant := String(r.get("variant", ""))
            var load_level := int(r.get("load_level", 0))
            var onset_level := int(r.get("onset_level", 0))
            var cap_level := int(r.get("cap_level", 0))
            if bool(r.get("relieved", false)) \
                    and variant == "saturated":
                return {"ok": false,
                    "reason": "forged relieved presented saturated refused"}
            if load_level > cap_level \
                    and variant == "diminishing":
                return {"ok": false,
                    "reason": "forged overflow saturation returning as merely diminishing after save/load refused: overflow never presented diminishing"}
            if variant == "diminishing" \
                    and not bool(r.get(
                        "diminishing_rowed", false)):
                return {"ok": false,
                    "reason": "forged diminishing presentation where no diminishing was rowed refused"}
            if String(r.get("surface", "")) \
                    == "title_main_menu_entries" \
                    and load_level >= cap_level:
                return {"ok": false,
                    "reason": "forged cap title/main-menu saturation refused: no saturated case rowed there"}
            if String(r.get("surface", "")) \
                    == "core_option_totals" \
                    and (bool(r.get("relieving", false)) \
                        or bool(r.get("relieved", false))):
                return {"ok": false,
                    "reason": "forged relief core-option-total saturation refused: no relief trigger rowed there"}
            if not _basis_ok(String(r.get(
                    "onset_threshold", ""))) \
                    or onset_level < 2 \
                    or cap_level <= onset_level:
                return {"ok": false,
                    "reason": "forged unrowed onset or hard cap refused"}
            if not _basis_ok(String(r.get(
                    "marginal_rule", ""))):
                return {"ok": false,
                    "reason": "forged marginal effect invented contrary to rows refused"}
            if not _basis_ok(String(r.get(
                    "hard_cap", ""))):
                return {"ok": false,
                    "reason": "forged hard cap invented contrary to rows refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var esat := String(e.get(
                    "saturation_id", ""))
                var estate := String(e.get(
                    "saturation_state", ""))
                var edisplay := String(e.get(
                    "display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay == "saturated" \
                        and estate != "saturated":
                    return {"ok": false,
                        "reason": "forged saturated saturation displayed over a relieved rowed saturation refused"}
                if edisplay == "diminishing" \
                        and not bool(r.get(
                            "diminishing_rowed", false)):
                    return {"ok": false,
                        "reason": "forged diminishing display where no diminishing was rowed refused"}
                if seen.has(esat) \
                        and String(seen[esat]) != ecase \
                        and String(r.get(
                            "overflow_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared saturation hazard refused"}
                seen[esat] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
