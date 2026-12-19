extends RefCounted

## Prompt 1.44 sole owner: core escalation forms.
## Host Prompt 1.43 cited, restated none. Template
## Prompt 70.75 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.75 and VERIFY-80-01-F15-1-44-escalation.
## Registers 140.60/444.57 cited by label only.
## Exception (79) and boundary (45) for carve-outs
## and thresholds, feedback (65) and propagation
## (66) for regulation and spread, risk (54) and
## contention (69) for hazard and arbitration,
## failure (47) and absence (43) for loss handling
## and absence, signalling (77) for display
## transmission, cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names PEAK_NUMBER_MIN worldgen
## mountain-peak counts in world_gen.txt,
## REACHED_PEAK in announcements.txt and
## D_PAUSE/D_ONESTEP binds in interface.txt, but
## no escalated subject, escalation source,
## escalation kind, trigger threshold, escalation
## step, ceiling or cap, de-escalation trigger,
## escalation display rule or escalation recording
## rule for core surfaces. Those tokens are not
## generalised into a classic core escalation
## rule. No invented classic escalation behaviour
## and no v50/Steam behaviour is claimed. Every
## ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a core list
## displaying a peak escalation for a menu entry
## whose rowed escalation was resolved while a
## second case silently shares that escalation is
## refused (peak display over a resolved rowed
## escalation, and one escalation silently shared
## across differing cases unless merged peak
## handling is rowed); a suppressed core
## escalation returning as merely dormant after
## save/load where no dormancy was rowed is
## refused at suppression and on forged reload.
## A case escalated from an unrowed source,
## stepped by an unrowed trigger, or given a
## ceiling invented contrary to rows is refused.
## Dormant, watching, triggered, escalating, peak,
## de-escalating, resolved, suppressed and
## no-escalation never collapse.

const VERIFY_ROW := "VERIFY-80-01-F15-1-44-escalation"
const TEMPLATE_OWNER := "70.75"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["title_main_menu_entries",
    "world_creation_embark_entries",
    "fortress_adventure_mode_entries",
    "pause_step_controls",
    "quit_continue_entries"]
const TRANSITIONS := ["trigger", "step",
    "peak", "de_escalate"]
const VARIANTS := ["dormant", "watching",
    "triggered", "escalating", "peak",
    "de_escalating", "resolved", "suppressed",
    "no_escalation"]
const SUBJECT_KINDS := ["menu_entry",
    "mode_entry", "world_entry", "pause_state",
    "continue_entry", "none"]
const SOURCES := ["menu_designation",
    "mode_state", "world_state",
    "control_category", "none"]
const KINDS := ["stepped", "capped",
    "suppressing", "none"]
const PEAK_HANDLINGS := ["held", "stepped",
    "capped", "released", "resolved",
    "left_dormant", "merged", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "title_main_menu_entries/peak":
        "no peak title/main-menu escalation interim: no escalating case is rowed on the title surface, it stands dormant or watching and never peaks",
    "quit_continue_entries/de_escalate":
        "no de-escalating quit/continue escalation interim: quit and continue are binary entries with no de-escalation trigger rowed there",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "escalated subject stated (menu entry, mode entry, world entry, pause state or continue entry as rowed); absence of an escalated subject stated in words, interim"
                var source := "escalation source stated (menu designation, mode state, world state or control category as rowed), exactly as rowed and never assumed; absence of an escalation source stated in words, interim"
                var kind := "escalation kind stated exactly as rowed, never a blended or unnamed kind; absence of an escalation kind stated in words, interim"
                var threshold := "trigger threshold stated exactly as rowed, never a blended or unnamed threshold; absence of a trigger threshold stated in words, interim"
                var step := "escalation step stated exactly as rowed, never a blended or unnamed step; absence of an escalation step stated in words, interim"
                var ceiling := "ceiling or cap stated exactly as rowed; ceiling invented contrary to rows is refused; absence of a ceiling or cap stated in words, interim"
                var deesc := "de-escalation trigger stated exactly as rowed, what is kept or withdrawn, and when a case counts as resolved rather than de-escalating; absence stated in words, interim"
                var display := "escalation display rule stated exactly; a peak escalation displayed over a resolved rowed escalation is refused, interim"
                var recording := "escalation recording stated: trigger, step, peak and de-escalate recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "dormant":
                    subject = "subject dormant only where dormancy is rowed, before any watching or trigger; dormant distinct from watching, suppressed and no-escalation, interim"
                elif variant == "watching":
                    source = "case watching only from the rowed escalation source under the rowed threshold; watching distinct from dormant and triggered, interim"
                elif variant == "triggered":
                    threshold = "case triggered only where the rowed trigger threshold is crossed by the rowed rule, never by display accident; triggered distinct from watching and escalating, interim"
                elif variant == "escalating":
                    step = "case escalating only by the rowed escalation step from the rowed source, levels never jumped arbitrarily; escalating distinct from triggered and peak, interim"
                elif variant == "peak":
                    ceiling = "case at peak only where the rowed ceiling or cap is reached, peak held, stepped, capped, released, resolved or left dormant as rowed; peak strictly apart from escalating and resolved, interim"
                elif variant == "de_escalating":
                    deesc = "case de-escalating only on the rowed de-escalation trigger, what is kept or withdrawn stated; de-escalating distinct from peak and resolved, interim"
                elif variant == "resolved":
                    deesc = "case resolved only where the rowed de-escalation completes, never presented as peak; resolved distinct from de-escalating and suppressed, interim"
                elif variant == "suppressed":
                    kind = "case suppressed only where a suppressing kind is rowed, never presented as dormant or resolved; suppressed apart from resolved, interim"
                elif variant == "no_escalation":
                    subject = "no escalated subject at all, stated in words; the surface prints its no-escalation row explicitly"
                    source = "no escalation source, stated in words"
                    kind = "no escalation kind, stated in words"
                    threshold = "no trigger threshold, stated in words"
                    step = "no escalation step, stated in words"
                    ceiling = "no ceiling or cap, stated in words"
                    deesc = "no de-escalation trigger, stated in words"
                    display = "no escalation display rule, stated in words"
                    recording = "no escalation record: only the no-escalation row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "escalated_subject": subject,
                    "escalation_source": source,
                    "escalation_kind": kind,
                    "trigger_threshold": threshold,
                    "escalation_step": step,
                    "ceiling_or_cap": ceiling,
                    "de_escalation_trigger": deesc,
                    "escalation_display_rule": display,
                    "escalation_recording": recording,
                    "presentation": "dormant, watching, triggered, escalating, peak, de-escalating, resolved, suppressed and no-escalation distinguishable where rowed, with source, kind, trigger threshold, escalation step and ceiling or cap shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, source, kind, threshold, step, ceiling, de-escalation trigger, display rule and recording verbatim or print the recomputation point; resolved never becomes peak and suppressed never becomes dormant across a crossing, interim",
                    "distinction": "dormant/watching, watching/triggered, triggered/escalating, escalating/peak, peak/de-escalating, de-escalating/resolved, resolved/suppressed, suppressed/no-escalation and triggered/dormant distinct, interim",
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
        trigger_threshold: String, step_rule: String,
        ceiling: String, ceiling_level: int,
        de_escalation_trigger: String,
        peak_handling: String,
        display_rule: String, recording: String,
        dormancy_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not SOURCES.has(source):
        return {"ok": false, "reason": "unrowed escalation source"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed escalation kind"}
    if not PEAK_HANDLINGS.has(peak_handling):
        return {"ok": false,
            "reason": "unrowed peak handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_escalation := subject_kind == "none"
    if no_escalation:
        if _named(subject) or source != "none" \
                or kind != "none" \
                or peak_handling != "none" \
                or dormancy_rowed \
                or ceiling_level != 0 \
                or not entries.is_empty() \
                or _named(trigger_threshold) \
                or _named(step_rule) \
                or _named(ceiling) \
                or _named(de_escalation_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-escalation row carrying subject, source, kind, dormancy, ceiling, entries or rules refused: absence stated, never blank, never collapsed into dormant"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "escalated subject required"}
        if source == "none":
            return {"ok": false,
                "reason": "escalation source required"}
        if kind == "none":
            return {"ok": false,
                "reason": "escalation kind required"}
        if not _basis_ok(trigger_threshold):
            return {"ok": false,
                "reason": "trigger threshold with basis in words required"}
        if not _basis_ok(step_rule):
            return {"ok": false,
                "reason": "escalation step with basis in words required"}
        if not _basis_ok(ceiling) or ceiling_level < 1:
            return {"ok": false,
                "reason": "ceiling or cap with basis in words and a rowed level required: ceiling invented contrary to rows refused"}
        if surface == "quit_continue_entries" \
                and _named(de_escalation_trigger):
            return {"ok": false,
                "reason": "de-escalating quit/continue escalation refused interim: no de-escalation trigger rowed there"}
        if surface != "quit_continue_entries" \
                and not _basis_ok(de_escalation_trigger):
            return {"ok": false,
                "reason": "de-escalation trigger with basis in words required"}
        if peak_handling == "none":
            return {"ok": false,
                "reason": "peak handling required"}
        if peak_handling == "left_dormant" \
                and not dormancy_rowed:
            return {"ok": false,
                "reason": "left-dormant peak handling where no dormancy was rowed refused: suppressed never returns as merely dormant"}
    var seen_escalation := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var eesc := String(e.get("escalation_id", ""))
        var estate := String(e.get("escalation_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var ecase := String(e.get("case", ""))
        if not _named(esubject) or not _named(eesc) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(ecase):
            return {"ok": false,
                "reason": "entry subject, escalation, escalation state, display state and case required"}
        if edisplay == "peak" and estate != "peak":
            return {"ok": false,
                "reason": "peak escalation displayed for a menu entry whose rowed escalation was resolved or otherwise not peak refused: resolved never presented peak"}
        if edisplay == "dormant" \
                and not dormancy_rowed:
            return {"ok": false,
                "reason": "dormant display where no dormancy was rowed refused: suppressed never presented dormant"}
        if seen_escalation.has(eesc) \
                and String(seen_escalation[eesc]) != ecase \
                and peak_handling != "merged":
            return {"ok": false,
                "reason": "escalation silently shared by a second differing case refused: row merged peak handling or resolve explicitly"}
        seen_escalation[eesc] = ecase
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "source": source,
        "kind": kind,
        "trigger_threshold": trigger_threshold,
        "step_rule": step_rule, "ceiling": ceiling,
        "ceiling_level": ceiling_level,
        "de_escalation_trigger": de_escalation_trigger,
        "peak_handling": peak_handling,
        "display_rule": display_rule,
        "recording": recording,
        "dormancy_rowed": dormancy_rowed,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "watching": false, "triggered": false,
        "level": 0, "peak": false,
        "de_escalating": false, "resolved": false,
        "suppressed": false,
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return "no_escalation"
    if bool(r["resolved"]):
        return "resolved"
    if bool(r["suppressed"]):
        return "suppressed"
    if bool(r["peak"]):
        return "peak"
    if bool(r["de_escalating"]):
        return "de_escalating"
    if int(r["level"]) > 0:
        return "escalating"
    if bool(r["triggered"]):
        return "triggered"
    if bool(r["watching"]):
        return "watching"
    return "dormant"


func level_of(rid: String) -> int:
    if not _records.has(rid):
        return -1
    return int(_records[rid]["level"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"source": String(r["source"]),
        "kind": String(r["kind"]),
        "variant": present(rid),
        "level": int(r["level"])}


func watch(rid: String, source: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-escalation row cannot watch"}
    if source != String(r["source"]):
        return {"ok": false,
            "reason": "case escalated from an unrowed source refused"}
    if bool(r["watching"]) or bool(r["resolved"]) \
            or bool(r["suppressed"]):
        return {"ok": false,
            "reason": "already watching, resolved or suppressed case cannot watch: dormant apart from watching"}
    r["watching"] = true
    r["events"].append("watch:" + source)
    return {"ok": true, "variant": present(rid)}


func trigger(rid: String,
        threshold: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if threshold != String(r["trigger_threshold"]):
        return {"ok": false,
            "reason": "case stepped by an unrowed trigger refused: trigger threshold is the rowed trigger"}
    if not bool(r["watching"]) \
            or bool(r["triggered"]) \
            or bool(r["resolved"]) \
            or bool(r["suppressed"]):
        return {"ok": false,
            "reason": "dormant, already triggered, resolved or suppressed case cannot trigger: triggered apart from dormant"}
    r["triggered"] = true
    r["events"].append("trigger")
    return {"ok": true, "variant": present(rid)}


func step(rid: String, trigger_text: String,
        step_rule: String,
        ceiling: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if trigger_text != String(r["trigger_threshold"]):
        return {"ok": false,
            "reason": "case stepped by an unrowed trigger refused"}
    if step_rule != String(r["step_rule"]):
        return {"ok": false,
            "reason": "escalation step invented contrary to rows refused: levels never jumped arbitrarily"}
    if ceiling != String(r["ceiling"]):
        return {"ok": false,
            "reason": "ceiling invented contrary to rows refused"}
    if not bool(r["triggered"]) \
            or bool(r["resolved"]) \
            or bool(r["suppressed"]):
        return {"ok": false,
            "reason": "untriggered, resolved or suppressed case cannot step: escalating apart from triggered"}
    if bool(r["peak"]):
        return {"ok": false,
            "reason": "peak case cannot step further: peak strictly apart from escalating, ceiling or cap holds"}
    if String(r["surface"]) == "title_main_menu_entries" \
            and int(r["level"]) + 1 \
                >= int(r["ceiling_level"]):
        return {"ok": false,
            "reason": "peak title/main-menu escalation refused interim: no escalating case rowed on the title surface"}
    r["level"] = int(r["level"]) + 1
    r["de_escalating"] = false
    if int(r["level"]) >= int(r["ceiling_level"]):
        r["level"] = int(r["ceiling_level"])
        r["peak"] = true
        r["events"].append("peak:"
            + String(r["peak_handling"]))
        return {"ok": true, "variant": present(rid),
            "outcome": String(r["peak_handling"]),
            "level": int(r["level"])}
    r["events"].append("step")
    return {"ok": true, "variant": present(rid),
        "level": int(r["level"])}


func de_escalate(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) == "quit_continue_entries":
        return {"ok": false,
            "reason": "de-escalating quit/continue escalation refused interim: no de-escalation trigger rowed there"}
    if trigger_text != String(r["de_escalation_trigger"]):
        return {"ok": false,
            "reason": "case de-escalated by an unrowed trigger refused"}
    if not bool(r["triggered"]) \
            or bool(r["resolved"]) \
            or bool(r["suppressed"]):
        return {"ok": false,
            "reason": "untriggered, resolved or suppressed case cannot de-escalate: de-escalating apart from resolved"}
    r["peak"] = false
    if int(r["level"]) > 0:
        r["level"] = int(r["level"]) - 1
    if int(r["level"]) == 0:
        r["resolved"] = true
        r["de_escalating"] = false
        r["events"].append("resolved")
        return {"ok": true, "variant": present(rid),
            "level": 0}
    r["de_escalating"] = true
    r["events"].append("de-escalate")
    return {"ok": true, "variant": present(rid),
        "level": int(r["level"])}


func suppress(rid: String,
        trigger_text: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["kind"]) != "suppressing":
        return {"ok": false,
            "reason": "suppressed presentation where no suppressing kind was rowed refused"}
    if trigger_text != String(r["trigger_threshold"]):
        return {"ok": false,
            "reason": "case suppressed by an unrowed trigger refused"}
    if not bool(r["triggered"]) \
            or bool(r["resolved"]) \
            or bool(r["suppressed"]):
        return {"ok": false,
            "reason": "untriggered, resolved or already suppressed case cannot suppress: suppressed apart from resolved and dormant"}
    r["suppressed"] = true
    r["peak"] = false
    r["events"].append("suppress:"
        + String(r["peak_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["peak_handling"])}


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
            if bool(r.get("triggered", false)) \
                    or String(r.get("variant", "")) \
                        == "dormant":
                return {"ok": false,
                    "reason": "forged no-escalation carrying a trigger or presented dormant refused"}
        else:
            if bool(r.get("suppressed", false)) \
                    and String(r.get("variant", "")) \
                        == "dormant":
                return {"ok": false,
                    "reason": "forged suppressed escalation returning as merely dormant after save/load refused"}
            if String(r.get("variant", "")) == "dormant" \
                    and not bool(r.get("dormancy_rowed", false)):
                return {"ok": false,
                    "reason": "forged dormant presentation where no dormancy was rowed refused"}
            if bool(r.get("resolved", false)) \
                    and (bool(r.get("peak", false)) \
                        or String(r.get("variant", "")) \
                            == "peak"):
                return {"ok": false,
                    "reason": "forged resolved presented peak refused"}
            if int(r.get("level", 0)) \
                    > int(r.get("ceiling_level", 0)):
                return {"ok": false,
                    "reason": "forged level beyond the rowed ceiling or cap refused"}
            if String(r.get("surface", "")) \
                    == "title_main_menu_entries" \
                    and bool(r.get("peak", false)):
                return {"ok": false,
                    "reason": "forged peak title/main-menu escalation refused: no escalating case rowed there"}
            if String(r.get("surface", "")) \
                    == "quit_continue_entries" \
                    and bool(r.get("de_escalating", false)):
                return {"ok": false,
                    "reason": "forged de-escalating quit/continue escalation refused: no de-escalation trigger rowed there"}
            if not _basis_ok(String(r.get("ceiling", ""))):
                return {"ok": false,
                    "reason": "forged ceiling invented contrary to rows refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var eesc := String(e.get("escalation_id", ""))
                var estate := String(e.get("escalation_state", ""))
                var edisplay := String(e.get("display_state", ""))
                var ecase := String(e.get("case", ""))
                if edisplay == "peak" and estate != "peak":
                    return {"ok": false,
                        "reason": "forged peak escalation displayed over a resolved rowed escalation refused"}
                if edisplay == "dormant" \
                        and not bool(r.get("dormancy_rowed", false)):
                    return {"ok": false,
                        "reason": "forged dormant display where no dormancy was rowed refused"}
                if seen.has(eesc) \
                        and String(seen[eesc]) != ecase \
                        and String(r.get("peak_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared escalation hazard refused"}
                seen[eesc] = ecase
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
