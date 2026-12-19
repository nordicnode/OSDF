extends RefCounted

## Prompt 1.42 sole owner: core retention forms.
## Host Prompt 1.41 cited, restated none. Template
## Prompt 70.73 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.73 and VERIFY-78-01-F15-1-42-retention.
## Registers 140.58/444.55 cited by label only.
## Signalling (77) and information (40) for
## transmission and knowledge, provenance (48) and
## absence (43) for lineage and absence,
## reversibility (57) and synchronisation (68) for
## restoration and timing, failure (47) and scope
## (76) for loss handling and applicability,
## classification (75) for retention typing, cited
## by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names only a military retain bind
## (D_MILITARY_ALERTS_SET_RETAIN) in interface.txt
## and AUTOSAVE NONE/SEASONAL/YEARLY, AUTOBACKUP,
## AUTOSAVE_PAUSE, INITIAL_SAVE and PAUSE_ON_LOAD
## in d_init.txt, but no retained subject,
## retention source, retention kind, duration rule,
## refresh trigger, forgetting trigger, stale
## handling, retention display rule or retention
## recording rule for core surfaces. Those tokens
## are not generalised into a classic core
## retention rule. No invented classic retention
## behaviour and no v50/Steam behaviour is claimed.
## Every ruling below is interim, project-chosen,
## non-classic.
## Hazards repaired, labelled interim: a fortress
## list displaying a current record for a site
## whose rowed record was expired while a second
## site silently shares that refreshed record is
## refused (current display over an expired record,
## and one record silently shared across differing
## sites unless merged stale handling is rowed);
## a stale core record arriving as archived after
## save/load where no archive was rowed is refused
## at archiving and on forged reload. A record
## retained from an unrowed source, refreshed by an
## unrowed trigger, or expired invented contrary to
## rows is refused. Unretained, retained, refreshed,
## stale, decaying, forgotten, expired, archived
## and no-retention never collapse.

const VERIFY_ROW := "VERIFY-78-01-F15-1-42-retention"
const TEMPLATE_OWNER := "70.73"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["embark_world_records",
    "fortress_site_lists",
    "calendar_season_displays",
    "save_load_menus",
    "core_option_init_settings"]
const TRANSITIONS := ["retain", "refresh",
    "forget", "expire"]
const VARIANTS := ["unretained", "retained",
    "refreshed", "stale", "decaying", "forgotten",
    "expired", "archived", "no_retention"]
const SUBJECT_KINDS := ["fortress_record",
    "world_entry", "calendar_figure",
    "option_entry", "standing_core_list", "none"]
const SOURCES := ["world_generation",
    "embark_state", "calendar_advancement",
    "init_setting", "none"]
const KINDS := ["permanent", "session",
    "seasonal", "archival", "none"]
const STALE_HANDLINGS := ["held", "returned",
    "prioritised", "merged", "released",
    "left_unretained", "none"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "calendar_season_displays/forget":
        "no forgotten calendar/season figure interim: calendar advancement supersedes the figure, it is not forgotten by a forgetting trigger",
    "core_option_init_settings/expire":
        "no expired core option/init setting interim: settings stand until changed, expiry there is invented contrary to rows",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var subject := "retained subject stated (individual fortress record, world entry, calendar figure, option entry or standing core list as rowed); absence of a retained subject stated in words, interim"
                var source := "retention source stated (world generation, embark state, calendar advancement or init setting as rowed), exactly as rowed and never assumed; absence of a retention source stated in words, interim"
                var kind := "retention kind stated exactly as rowed, never a blended or unnamed kind; absence of a retention kind stated in words, interim"
                var duration := "retention duration rule stated exactly as rowed, never a blended or unnamed duration, with no invented classic duration, interim"
                var refresh := "refresh trigger stated exactly as rowed, never a blended or unnamed trigger; refresh by an unrowed trigger is refused, interim"
                var forgetting := "forgetting trigger stated exactly as rowed; absence of a forgetting trigger stated in words, interim"
                var stale := "stale handling stated exactly (held, returned, prioritised, merged, released or left unretained as rowed), what is kept and what is discarded, with the point past which a further record counts as stale rather than merely unretained, interim"
                var display := "retention display rule stated exactly; a current record displayed over an expired rowed record is refused, interim"
                var recording := "retention recording stated: retain, refresh, forget and expire recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "unretained":
                    subject = "subject stands unretained before any retain; unretained is distinct from retained, stale and no-retention, interim"
                elif variant == "retained":
                    source = "record retained only from the rowed retention source under the rowed retention rule, never by display accident; retained distinct from refreshed, interim"
                elif variant == "refreshed":
                    refresh = "record refreshed only by the rowed refresh trigger at its rowed kind and duration outcome; refreshed distinct from stale and expired, interim"
                elif variant == "stale":
                    stale = "record stale past the rowed point under the rowed stale handling, what is kept and discarded stated; stale presented as current is refused, stale distinct from decaying and unretained, interim"
                elif variant == "decaying":
                    stale = "record decaying under the rowed stale handling toward forgetting or expiry, what is kept and discarded stated; decaying distinct from forgotten, interim"
                elif variant == "forgotten":
                    forgetting = "record forgotten only by the rowed forgetting trigger, stale records held, returned, prioritised, merged, released or left unretained as rowed; forgotten strictly apart from archived and expired, interim"
                elif variant == "expired":
                    duration = "record expired only under the rowed duration rule, stale records held, returned, prioritised, merged, released or left unretained as rowed; expiry invented contrary to rows is refused, expired strictly apart from refreshed and archived, interim"
                elif variant == "archived":
                    kind = "record archived only where an archive is rowed, at its rowed kind and duration outcome; a stale record arriving as archived where no archive was rowed is refused, archived distinct from no-retention and forgotten, interim"
                elif variant == "no_retention":
                    subject = "no retained subject at all, stated in words; the surface prints its no-retention row explicitly"
                    source = "no retention source, stated in words"
                    kind = "no retention kind, stated in words"
                    duration = "no retention duration rule, stated in words"
                    refresh = "no refresh trigger, stated in words"
                    forgetting = "no forgetting trigger, stated in words"
                    stale = "no stale handling rule, stated in words"
                    display = "no retention display rule, stated in words"
                    recording = "no retention record: only the no-retention row itself is printed"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "retained_subject": subject,
                    "retention_source": source,
                    "retention_kind": kind,
                    "retention_duration_rule": duration,
                    "refresh_trigger": refresh,
                    "forgetting_trigger": forgetting,
                    "stale_handling": stale,
                    "retention_display_rule": display,
                    "retention_recording": recording,
                    "presentation": "unretained, retained, refreshed, stale, decaying, forgotten, expired, archived and no-retention distinguishable where rowed, with retention source, kind, duration rule, refresh trigger and forgetting trigger shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve subject, source, kind, duration rule, refresh trigger, forgetting trigger, stale handling, display rule and recording verbatim or print the recomputation point; stale never becomes current or archived-without-archive and expired never becomes refreshed across a crossing, interim",
                    "distinction": "unretained/retained, retained/refreshed, refreshed/stale, stale/decaying, decaying/forgotten, forgotten/expired, expired/archived, archived/no-retention and stale/unretained distinct, interim",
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
        duration_rule: String,
        refresh_trigger: String,
        forgetting_trigger: String,
        stale_handling: String,
        display_rule: String, recording: String,
        archive_rowed: bool,
        observers: Array, persistence_points: Array,
        entries: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not SUBJECT_KINDS.has(subject_kind):
        return {"ok": false, "reason": "unrowed subject kind"}
    if not SOURCES.has(source):
        return {"ok": false, "reason": "unrowed retention source"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed retention kind"}
    if not STALE_HANDLINGS.has(stale_handling):
        return {"ok": false,
            "reason": "unrowed stale handling"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    var no_retention := subject_kind == "none"
    if no_retention:
        if _named(subject) or source != "none" \
                or kind != "none" \
                or stale_handling != "none" \
                or archive_rowed \
                or not entries.is_empty() \
                or _named(duration_rule) \
                or _named(refresh_trigger) \
                or _named(forgetting_trigger) \
                or _named(display_rule):
            return {"ok": false,
                "reason": "no-retention row carrying subject, source, kind, archive, entries or rules refused: absence stated, never blank, never collapsed into unretained"}
    else:
        if not _named(subject):
            return {"ok": false,
                "reason": "retained subject required"}
        if source == "none":
            return {"ok": false,
                "reason": "retention source required"}
        if kind == "none":
            return {"ok": false,
                "reason": "retention kind required"}
        if not _basis_ok(duration_rule):
            return {"ok": false,
                "reason": "retention duration rule with basis in words required"}
        if not _basis_ok(refresh_trigger):
            return {"ok": false,
                "reason": "refresh trigger with basis in words required"}
        if surface == "calendar_season_displays" \
                and _named(forgetting_trigger):
            return {"ok": false,
                "reason": "forgotten calendar/season figure refused interim: calendar advancement supersedes, no forgetting trigger rowed there"}
        if surface != "calendar_season_displays" \
                and not _basis_ok(forgetting_trigger):
            return {"ok": false,
                "reason": "forgetting trigger with basis in words required"}
        if stale_handling == "none":
            return {"ok": false,
                "reason": "stale handling required"}
        if not _basis_ok(display_rule):
            return {"ok": false,
                "reason": "retention display rule with basis in words required"}
        if kind == "archival" and not archive_rowed:
            return {"ok": false,
                "reason": "archival kind without a rowed archive refused: stale arriving as archived where no archive was rowed is the named hazard"}
    var seen_record := {}
    for entry in entries:
        var e: Dictionary = entry
        var esubject := String(e.get("subject", ""))
        var erecord := String(e.get("record_id", ""))
        var estate := String(e.get("record_state", ""))
        var edisplay := String(e.get("display_state", ""))
        var esite := String(e.get("site", ""))
        if not _named(esubject) or not _named(erecord) \
                or not VARIANTS.has(estate) \
                or not VARIANTS.has(edisplay) \
                or not _named(esite):
            return {"ok": false,
                "reason": "entry subject, record, record state, display state and site required"}
        if (edisplay == "retained" \
                or edisplay == "refreshed") \
                and estate != "retained" \
                and estate != "refreshed":
            return {"ok": false,
                "reason": "current record displayed for a site whose rowed record was expired, stale, forgotten or otherwise not current refused: fortress-list hazard, stale never presented current"}
        if edisplay == "archived" and not archive_rowed:
            return {"ok": false,
                "reason": "archived display where no archive was rowed refused"}
        if seen_record.has(erecord) \
                and String(seen_record[erecord]) != esite \
                and stale_handling != "merged":
            return {"ok": false,
                "reason": "record silently shared by a second differing site refused: row merged stale handling or resolve explicitly"}
        seen_record[erecord] = esite
    _records[rid] = {
        "surface": surface, "subject": subject,
        "subject_kind": subject_kind, "source": source,
        "kind": kind, "duration_rule": duration_rule,
        "refresh_trigger": refresh_trigger,
        "forgetting_trigger": forgetting_trigger,
        "stale_handling": stale_handling,
        "display_rule": display_rule,
        "recording": recording,
        "archive_rowed": archive_rowed,
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "entries": entries.duplicate(true),
        "retained": false, "refreshed": false,
        "stale": false, "decaying": false,
        "forgotten": false, "expired": false,
        "archived": false,
        "events": [],
    }
    return {"ok": true, "variant": present(rid)}


func present(rid: String) -> String:
    if not _records.has(rid):
        return "unknown"
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return "no_retention"
    if bool(r["archived"]):
        return "archived"
    if bool(r["forgotten"]):
        return "forgotten"
    if bool(r["expired"]):
        return "expired"
    if bool(r["decaying"]):
        return "decaying"
    if bool(r["stale"]):
        return "stale"
    if bool(r["refreshed"]):
        return "refreshed"
    if bool(r["retained"]):
        return "retained"
    return "unretained"


func is_retained(rid: String) -> bool:
    if not _records.has(rid):
        return false
    return bool(_records[rid]["retained"])


func record_of(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {}
    var r: Dictionary = _records[rid]
    return {"source": String(r["source"]),
        "kind": String(r["kind"]),
        "variant": present(rid)}


func retain(rid: String, source: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["subject_kind"]) == "none":
        return {"ok": false,
            "reason": "no-retention row cannot retain"}
    if source != String(r["source"]):
        return {"ok": false,
            "reason": "record retained from an unrowed source refused"}
    if bool(r["retained"]) or bool(r["forgotten"]) \
            or bool(r["expired"]) or bool(r["archived"]):
        return {"ok": false,
            "reason": "record already retained, forgotten, expired or archived refused"}
    r["retained"] = true
    r["events"].append("retain:" + source)
    return {"ok": true, "variant": present(rid)}


func refresh(rid: String, trigger: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if trigger != String(r["refresh_trigger"]):
        return {"ok": false,
            "reason": "record refreshed by an unrowed trigger refused"}
    if not bool(r["retained"]) or bool(r["forgotten"]) \
            or bool(r["expired"]) or bool(r["archived"]):
        return {"ok": false,
            "reason": "unretained, forgotten, expired or archived record cannot be refreshed: expired strictly apart from refreshed"}
    r["refreshed"] = true
    r["stale"] = false
    r["decaying"] = false
    r["events"].append("refresh")
    return {"ok": true, "variant": present(rid)}


func become_stale(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if not bool(r["retained"]) or bool(r["forgotten"]) \
            or bool(r["expired"]) or bool(r["archived"]) \
            or bool(r["stale"]):
        return {"ok": false,
            "reason": "only a retained or refreshed record can become stale: stale is not merely unretained"}
    r["stale"] = true
    r["refreshed"] = false
    r["events"].append("stale:" \
        + String(r["stale_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["stale_handling"])}


func decay(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if not bool(r["stale"]) or bool(r["decaying"]) \
            or bool(r["forgotten"]) \
            or bool(r["expired"]) or bool(r["archived"]):
        return {"ok": false,
            "reason": "only a stale record can decay: decaying distinct from forgotten"}
    r["decaying"] = true
    r["events"].append("decay")
    return {"ok": true, "variant": present(rid)}


func forget(rid: String, trigger: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "calendar_season_displays":
        return {"ok": false,
            "reason": "forgotten calendar/season figure refused interim: calendar advancement supersedes it"}
    if trigger != String(r["forgetting_trigger"]):
        return {"ok": false,
            "reason": "record forgotten by an unrowed trigger refused"}
    if not bool(r["retained"]) or bool(r["forgotten"]) \
            or bool(r["expired"]) or bool(r["archived"]):
        return {"ok": false,
            "reason": "unretained, expired or archived record cannot be forgotten: forgotten strictly apart from archived and expired"}
    r["forgotten"] = true
    r["stale"] = false
    r["decaying"] = false
    r["refreshed"] = false
    r["events"].append("forget:" \
        + String(r["stale_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["stale_handling"])}


func expire(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if String(r["surface"]) \
            == "core_option_init_settings":
        return {"ok": false,
            "reason": "expired core option/init setting refused interim: settings stand until changed, expiry invented contrary to rows"}
    if String(r["kind"]) == "permanent":
        return {"ok": false,
            "reason": "expiry invented contrary to rows refused: permanent retention kind does not expire"}
    if not bool(r["retained"]) or bool(r["forgotten"]) \
            or bool(r["expired"]) or bool(r["archived"]):
        return {"ok": false,
            "reason": "unretained, forgotten or archived record cannot expire: expired strictly apart from refreshed and archived"}
    r["expired"] = true
    r["stale"] = false
    r["decaying"] = false
    r["refreshed"] = false
    r["events"].append("expire:" \
        + String(r["stale_handling"]))
    return {"ok": true, "variant": present(rid),
        "outcome": String(r["stale_handling"])}


func archive(rid: String) -> Dictionary:
    if not _records.has(rid):
        return {"ok": false, "reason": "unknown record"}
    var r: Dictionary = _records[rid]
    if not bool(r["archive_rowed"]):
        return {"ok": false,
            "reason": "stale record arriving as archived where no archive was rowed refused"}
    if not bool(r["stale"]) and not bool(r["expired"]) \
            and not bool(r["decaying"]):
        return {"ok": false,
            "reason": "only a stale, decaying or expired record can be archived where rowed: forgotten strictly apart from archived"}
    if bool(r["forgotten"]) or bool(r["archived"]):
        return {"ok": false,
            "reason": "forgotten or already archived record cannot be archived"}
    r["archived"] = true
    r["events"].append("archive")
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
        var source := String(r.get("source", ""))
        var kind := String(r.get("kind", ""))
        if not SUBJECT_KINDS.has(subject_kind) \
                or not SOURCES.has(source) \
                or not KINDS.has(kind):
            return {"ok": false,
                "reason": "forged unrowed subject kind, source or kind refused"}
        if subject_kind == "none":
            if bool(r.get("retained", false)) \
                    or String(r.get("variant", "")) \
                        == "unretained":
                return {"ok": false,
                    "reason": "forged no-retention carrying a record or presented unretained refused"}
        else:
            if bool(r.get("archived", false)) \
                    and not bool(r.get("archive_rowed", false)):
                return {"ok": false,
                    "reason": "forged stale record arriving as archived after save/load where no archive was rowed refused"}
            if String(r.get("variant", "")) == "archived" \
                    and not bool(r.get("archive_rowed", false)):
                return {"ok": false,
                    "reason": "forged archived presentation without a rowed archive refused"}
            if bool(r.get("forgotten", false)) \
                    and (bool(r.get("archived", false)) \
                        or String(r.get("variant", "")) \
                            == "archived"):
                return {"ok": false,
                    "reason": "forged forgotten presented archived refused"}
            if bool(r.get("expired", false)) \
                    and (bool(r.get("refreshed", false)) \
                        or String(r.get("variant", "")) \
                            == "refreshed"):
                return {"ok": false,
                    "reason": "forged expired presented refreshed refused: current display over an expired record hazard"}
            if bool(r.get("stale", false)) \
                    and String(r.get("variant", "")) \
                        in ["retained", "refreshed"]:
                return {"ok": false,
                    "reason": "forged stale presented current refused"}
            if String(r.get("surface", "")) \
                    == "core_option_init_settings" \
                    and bool(r.get("expired", false)):
                return {"ok": false,
                    "reason": "forged expired core option/init setting refused: expiry invented contrary to rows"}
            if String(r.get("kind", "")) == "permanent" \
                    and bool(r.get("expired", false)):
                return {"ok": false,
                    "reason": "forged expiry invented contrary to permanent rows refused"}
            var seen := {}
            for entry in r.get("entries", []):
                var e: Dictionary = entry
                var erecord := String(e.get("record_id", ""))
                var estate := String(e.get("record_state", ""))
                var edisplay := String(e.get("display_state", ""))
                var esite := String(e.get("site", ""))
                if (edisplay == "retained" \
                        or edisplay == "refreshed") \
                        and estate != "retained" \
                        and estate != "refreshed":
                    return {"ok": false,
                        "reason": "forged current record displayed over an expired rowed record refused"}
                if edisplay == "archived" \
                        and not bool(r.get("archive_rowed", false)):
                    return {"ok": false,
                        "reason": "forged archived display where no archive was rowed refused"}
                if seen.has(erecord) \
                        and String(seen[erecord]) != esite \
                        and String(r.get("stale_handling", "")) \
                            != "merged":
                    return {"ok": false,
                        "reason": "forged silently shared refreshed record hazard refused"}
                seen[erecord] = esite
        var clean: Dictionary = r.duplicate(true)
        clean.erase("variant")
        loaded[rid] = clean
    _records = loaded
    return {"ok": true, "count": loaded.size()}
