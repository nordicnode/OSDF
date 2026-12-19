extends RefCounted

## Prompt 1.31 sole owner: core redundancy forms.
## Host Prompt 1.30 cited, restated none. Template
## Prompt 70.62 cited, never redefined; not landed,
## so rows are interim and report PARTIAL naming
## 70.62 and VERIFY-67-01-F15-1-31-redundancy.
## Registers 140.47/444.44 cited by label only.
## Failure (47) and dependency (60) for activation,
## equivalence (49) and custody (61) for equivalence,
## cost (55) and interruption (64) for switchover,
## capacity (56) and granularity (63) for
## degradation, lifecycle (41) and reversibility
## (57) for restoration, provenance (48) for
## recording, propagation (66) for host succession,
## cited by label, never restated.
## Genuine 0.47.05 init/interface text checked
## 2026-12-19 names AUTOBACKUP in d_init.txt (the
## updated save copied to another folder, several
## copies at different times) and no general
## primary/backup, equivalence, activation trigger,
## switchover rule or cost, degraded capability,
## restoration or redundancy recording rule; that
## save-copy token is not generalised into a classic
## core redundancy rule. No invented classic
## redundancy behaviour and no v50/Steam behaviour
## is claimed. Every ruling below is interim,
## project-chosen, non-classic.
## Hazards repaired, labelled interim: a fallback
## never overwrites the player's primary settings
## (primary settings are snapshotted at definition,
## backup settings live apart, restoration returns
## the primary settings verbatim, and a forged
## record whose primary settings differ from the
## snapshot is refused); a degraded start is never
## presented as full capability (degraded capability
## is rowed below full, stated in words, and a
## forged degraded record at full capability is
## refused). Backup activated from an unrowed
## trigger, an ineligible substitute, switchover
## cost invented contrary to rows, restoration
## collapsed into switchover (primary recovery alone
## never restores; restoration is its own rowed
## transition), and a contested substitute presented
## as settled are all refused. Primary-active,
## backup-active, substituted, degraded, failed-over,
## restored, no-backup, backup-unavailable and
## contested-substitute never collapse. Unknown is
## never shown safe, settled or full capability.

const VERIFY_ROW := "VERIFY-67-01-F15-1-31-redundancy"
const TEMPLATE_OWNER := "70.62"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["startup_title_flow",
    "save_loading", "embark_reclaim_entry",
    "pause_tick_advance", "configuration_loading",
    "display_initialisation", "shutdown"]
const TRANSITIONS := ["primary", "backup_activation",
    "switchover", "restoration"]
const VARIANTS := ["primary_active", "backup_active",
    "substituted", "degraded", "failed_over",
    "restored", "no_backup", "backup_unavailable",
    "contested_substitute"]
const KINDS := ["duplicate", "standby", "substitute",
    "degraded_mode", "none"]
const SUBJECT_KINDS := ["primary_core_path",
    "fallback_configuration",
    "standby_save_or_entry_route",
    "degraded_display_mode",
    "substitute_input_path"]
const PERSISTENCE_POINTS := ["save", "load",
    "transform", "transfer"]
const IMPOSSIBLE := {
    "shutdown/backup_activation":
        "no backup is activated during shutdown interim: shutdown ends the run, and any later start is a new primary-active row, never a backup activation",
    "shutdown/restoration":
        "no restoration happens during shutdown interim: return to primary is its own transition inside a run, never collapsed into shutdown or the next start",
}

var _records := {}


static func census() -> Array:
    var rows: Array = []
    for surface in SURFACES:
        for transition in TRANSITIONS:
            for variant in VARIANTS:
                var key := "%s/%s" % [surface, transition]
                var impossible: bool = IMPOSSIBLE.has(key)
                var primary := "primary subject stated (primary core path, configuration, save or entry route, display mode or input path as rowed), interim"
                var backup := "backup/substitute subject stated (duplicate, standby save or entry route, fallback configuration, degraded display mode or substitute input path as rowed); absence of a backup stated in words, interim"
                var kind := "redundancy kind stated (duplicate, standby, substitute, degraded-mode or none as rowed), interim"
                var equivalence := "equivalence requirement stated: what a substitute must match to be eligible; an ineligible substitute is refused, interim"
                var trigger := "activation trigger stated in words; activation from an unrowed trigger is refused, interim"
                var switchover := "switchover rule and cost stated with cost basis in words, no invented classic cost, interim"
                var degraded := "degraded capability while on backup stated precisely; absence of degradation stated in words, interim"
                var restoration := "restoration/return-to-primary rule stated as its own transition, never collapsed into switchover; absence of a restoration path stated in words, interim"
                var recording := "redundancy recording stated: activation, switchover, degradation and restoration recorded or nowhere, where, surviving save/load and destruction, interim"
                if variant == "primary_active":
                    trigger = "no activation has occurred: the primary runs undisturbed, distinct from restored, interim"
                elif variant == "backup_active":
                    kind = "duplicate or standby backup is active after its rowed trigger; distinct from substituted and failed-over, interim"
                elif variant == "substituted":
                    equivalence = "the substitute met every rowed equivalence field before substitution; a substitute missing any field is refused, interim"
                elif variant == "degraded":
                    degraded = "capability on backup is reduced below full primary capability and stated precisely; degraded is never presented as full capability, interim"
                elif variant == "failed_over":
                    trigger = "the primary failed and the rowed standby took over under the rowed switchover rule and cost; distinct from a planned backup activation, interim"
                elif variant == "restored":
                    restoration = "return to primary happened under its own rowed restoration rule after primary recovery; recovery alone never restores, interim"
                elif variant == "no_backup":
                    backup = "no backup or substitute exists for this row, stated in words; the surface prints its no-backup row explicitly"
                    kind = "redundancy kind none, stated in words"
                    equivalence = "no equivalence path because no substitute exists, stated in words"
                    trigger = "no activation trigger because no backup exists, stated in words"
                    switchover = "no switchover and no switchover cost, stated in words"
                    degraded = "no degraded capability because no backup exists, stated in words"
                    restoration = "no restoration path because no backup exists, stated in words"
                    recording = "no redundancy record: only the no-backup row itself is printed"
                elif variant == "backup_unavailable":
                    backup = "a backup subject is rowed but presently unavailable; backup-unavailable is never presented as no-backup, interim"
                    trigger = "the rowed trigger may occur but activation is refused while the backup is unavailable, interim"
                elif variant == "contested_substitute":
                    equivalence = "competing substitutes are unresolved under the rowed rule and left contested, never presented as settled, interim"
                    trigger = "activation is refused while the substitute is contested, interim"
                rows.append({
                    "surface": surface,
                    "transition": transition,
                    "variant": variant,
                    "impossible": impossible,
                    "impossible_proof": String(IMPOSSIBLE.get(key, "possible row, interim")),
                    "primary_subject": primary,
                    "backup_substitute_subject": backup,
                    "redundancy_kind": kind,
                    "equivalence_requirement": equivalence,
                    "activation_trigger": trigger,
                    "switchover_rule_cost": switchover,
                    "degraded_capability": degraded,
                    "restoration_rule": restoration,
                    "redundancy_recording": recording,
                    "presentation": "primary-active, backup-active, substituted, degraded, failed-over, restored, no-backup, backup-unavailable and contested-substitute distinguishable where rowed, with equivalence, trigger, cost and degradation shown or hidden as rowed; no invented marker, interim",
                    "crossing_persistence": "save/load/transform/transfer preserve primary and backup subjects, kind, equivalence, trigger, switchover cost, degraded capability, restoration rule and primary settings verbatim or print the recomputation point; a fallback never overwrites primary settings across a crossing, interim",
                    "distinction": "primary-active/backup-active, backup-active/substituted, substituted/degraded, degraded/failed-over, failed-over/restored, restored/no-backup, no-backup/backup-unavailable, backup-unavailable/contested-substitute and degraded/primary-active distinct, interim",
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
        primary_subject: String, primary_kind: String,
        backup_subject: String, kind: String,
        equivalence_fields: Array,
        backup_matching_fields: Array,
        activation_trigger: String,
        switchover_rule: String,
        switchover_cost: float, cost_basis: String,
        backup_capability: float,
        degraded_capability: String,
        restoration_rule: String,
        restoration_trigger: String,
        recording: String,
        backup_available: bool,
        competing_substitutes: Array,
        contest_resolution: String,
        primary_settings: Dictionary,
        backup_settings: Dictionary,
        observers: Array,
        persistence_points: Array) -> Dictionary:
    if _records.has(rid):
        return {"ok": false, "reason": "duplicate record id"}
    if not SURFACES.has(surface):
        return {"ok": false, "reason": "unrowed surface"}
    if not _named(primary_subject):
        return {"ok": false, "reason": "unnamed primary subject"}
    if not SUBJECT_KINDS.has(primary_kind):
        return {"ok": false, "reason": "unrowed primary kind"}
    if not KINDS.has(kind):
        return {"ok": false, "reason": "unrowed redundancy kind"}
    if observers.is_empty():
        return {"ok": false, "reason": "no observers"}
    for point in persistence_points:
        if not PERSISTENCE_POINTS.has(String(point)):
            return {"ok": false,
                "reason": "unrowed persistence point"}
    if kind == "none":
        if _named(backup_subject) \
                or not equivalence_fields.is_empty() \
                or switchover_cost != 0.0:
            return {"ok": false,
                "reason": "no-backup row carrying a backup, equivalence path or switchover cost refused"}
    else:
        if not _named(backup_subject):
            return {"ok": false,
                "reason": "unnamed backup subject: absence is kind none, stated never blank"}
        if equivalence_fields.is_empty():
            return {"ok": false,
                "reason": "equivalence requirement in words required"}
        if not _named(activation_trigger):
            return {"ok": false,
                "reason": "activation trigger in words required"}
        if not _named(switchover_rule) \
                or switchover_cost < 0.0 \
                or not _basis_ok(cost_basis):
            return {"ok": false,
                "reason": "switchover cost invented contrary to rows refused: rule and cost basis in words required"}
        if backup_capability <= 0.0 \
                or backup_capability > 1.0:
            return {"ok": false,
                "reason": "backup capability must be rowed in (0, 1]"}
        if kind == "degraded_mode" \
                and backup_capability >= 1.0:
            return {"ok": false,
                "reason": "degraded-mode at full capability refused: degraded is never full capability"}
        if backup_capability < 1.0 \
                and not _named(degraded_capability):
            return {"ok": false,
                "reason": "degraded capability stated precisely in words required"}
        if not _named(restoration_rule) \
                or not _named(restoration_trigger):
            return {"ok": false,
                "reason": "restoration rule and trigger in words required, absence stated never blank"}
        if not _named(recording):
            return {"ok": false,
                "reason": "redundancy recording in words required"}
    var contested: bool = competing_substitutes.size() > 1 \
        and not _named(contest_resolution)
    var state := "primary_active"
    if kind == "none":
        state = "no_backup"
    elif contested:
        state = "contested_substitute"
    elif not backup_available:
        state = "backup_unavailable"
    _records[rid] = {
        "id": rid, "surface": surface,
        "primary_subject": primary_subject,
        "primary_kind": primary_kind,
        "backup_subject": backup_subject, "kind": kind,
        "equivalence_fields": equivalence_fields.duplicate(),
        "backup_matching_fields":
            backup_matching_fields.duplicate(),
        "activation_trigger": activation_trigger,
        "switchover_rule": switchover_rule,
        "switchover_cost": switchover_cost,
        "cost_basis": cost_basis,
        "backup_capability": backup_capability,
        "degraded_capability": degraded_capability,
        "restoration_rule": restoration_rule,
        "restoration_trigger": restoration_trigger,
        "recording": recording,
        "backup_available": backup_available,
        "competing_substitutes":
            competing_substitutes.duplicate(),
        "contest_resolution": contest_resolution,
        "primary_settings": primary_settings.duplicate(true),
        "primary_settings_snapshot":
            primary_settings.duplicate(true),
        "backup_settings": backup_settings.duplicate(true),
        "observers": observers.duplicate(),
        "persistence_points": persistence_points.duplicate(),
        "state": state, "primary_recovered": false,
        "events": [],
    }
    return {"ok": true, "state": state}


func _rec(rid: String) -> Dictionary:
    return _records.get(rid, {})


func _eligible(r: Dictionary) -> bool:
    for field in r["equivalence_fields"]:
        if not (r["backup_matching_fields"] as Array) \
                .has(field):
            return false
    return true


func set_switchover_cost(rid: String,
        _cost: float) -> Dictionary:
    if _rec(rid).is_empty():
        return {"ok": false, "reason": "unknown record"}
    return {"ok": false,
        "reason": "switchover cost is rowed at definition, never mutated contrary to rows"}


func activate(rid: String, trigger: String,
        planned: bool = true) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    var state := String(r["state"])
    if state == "no_backup":
        return {"ok": false, "outcome": "no_backup",
            "reason": "no backup exists, stated never backup-unavailable"}
    if state == "contested_substitute":
        return {"ok": false,
            "outcome": "contested_substitute",
            "reason": "contested substitute is never presented as settled"}
    if state == "backup_unavailable" \
            or not bool(r["backup_available"]):
        r["state"] = "backup_unavailable"
        return {"ok": false,
            "outcome": "backup_unavailable",
            "reason": "rowed backup presently unavailable, distinct from no-backup"}
    if state != "primary_active" and state != "restored":
        return {"ok": false,
            "reason": "backup already active under its row"}
    if trigger != String(r["activation_trigger"]):
        return {"ok": false,
            "reason": "backup activated from an unrowed trigger refused"}
    if not _eligible(r):
        return {"ok": false,
            "reason": "ineligible substitute refused: equivalence fields unmatched"}
    var kind := String(r["kind"])
    if kind == "degraded_mode":
        r["state"] = "degraded"
    elif kind == "substitute":
        r["state"] = "substituted"
    elif not planned:
        r["state"] = "failed_over"
    else:
        r["state"] = "backup_active"
    r["primary_recovered"] = false
    r["events"].append("activated:" + String(r["state"]))
    return {"ok": true, "state": r["state"],
        "switchover_cost": r["switchover_cost"],
        "capability": r["backup_capability"]}


func primary_recovered(rid: String,
        trigger: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if trigger != String(r["restoration_trigger"]):
        return {"ok": false,
            "reason": "restoration from an unrowed trigger refused"}
    # Restoration never collapses into switchover or
    # recovery: recovery alone changes no state.
    r["primary_recovered"] = true
    r["events"].append("primary_recovered")
    return {"ok": true, "state": r["state"],
        "restored": false}


func restore(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    var state := String(r["state"])
    if not ["backup_active", "substituted", "degraded",
            "failed_over"].has(state):
        return {"ok": false,
            "reason": "restoration only from an active backup state, its own transition"}
    if not bool(r["primary_recovered"]):
        return {"ok": false,
            "reason": "restoration before rowed primary recovery refused: never instant and free"}
    # Hazard 1 repaired: primary settings return
    # verbatim from the snapshot, never overwritten
    # by fallback settings.
    r["primary_settings"] = \
        (r["primary_settings_snapshot"] as Dictionary) \
            .duplicate(true)
    r["state"] = "restored"
    r["events"].append("restored")
    return {"ok": true, "state": "restored",
        "primary_settings":
            (r["primary_settings"] as Dictionary) \
                .duplicate(true)}


func resolve_contest(rid: String,
        resolution: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {"ok": false, "reason": "unknown record"}
    if String(r["state"]) != "contested_substitute":
        return {"ok": false, "reason": "no contest to resolve"}
    if not _named(resolution):
        return {"ok": false,
            "reason": "contest resolution in words required, never settled silently"}
    r["contest_resolution"] = resolution
    r["state"] = "primary_active" \
        if bool(r["backup_available"]) \
        else "backup_unavailable"
    r["events"].append("contest_resolved")
    return {"ok": true, "state": r["state"]}


func state_of(rid: String) -> String:
    var r := _rec(rid)
    return String(r.get("state", "unknown"))


func active_settings(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {}
    if ["backup_active", "substituted", "degraded",
            "failed_over"].has(String(r["state"])):
        return (r["backup_settings"] as Dictionary) \
            .duplicate(true)
    return (r["primary_settings"] as Dictionary) \
        .duplicate(true)


func primary_settings_of(rid: String) -> Dictionary:
    var r := _rec(rid)
    if r.is_empty():
        return {}
    return (r["primary_settings"] as Dictionary) \
        .duplicate(true)


func capability_of(rid: String) -> float:
    var r := _rec(rid)
    if r.is_empty():
        return 0.0
    if ["backup_active", "substituted", "degraded",
            "failed_over"].has(String(r["state"])):
        return float(r["backup_capability"])
    return 1.0


func presentation(rid: String) -> String:
    var r := _rec(rid)
    if r.is_empty():
        return "unknown"
    var state := String(r["state"])
    if state == "degraded":
        return "degraded: %s (capability %s of full, not full capability)" % [
            String(r["degraded_capability"]),
            str(r["backup_capability"])]
    if state == "no_backup":
        return "no backup exists"
    if state == "backup_unavailable":
        return "backup rowed but unavailable"
    if state == "contested_substitute":
        return "substitute contested, not settled"
    return state.replace("_", "-")


func serialize() -> Dictionary:
    return {"records": _records.duplicate(true)}


func deserialize(data: Dictionary) -> Dictionary:
    var incoming: Dictionary = data.get("records", {})
    for rid in incoming:
        var r: Dictionary = incoming[rid]
        if not SURFACES.has(String(r.get("surface", ""))):
            return {"ok": false,
                "reason": "forged unrowed surface refused"}
        if not KINDS.has(String(r.get("kind", ""))):
            return {"ok": false,
                "reason": "forged unrowed redundancy kind refused"}
        if not VARIANTS.has(String(r.get("state", ""))):
            return {"ok": false,
                "reason": "forged unrowed variant refused"}
        var kind := String(r.get("kind", ""))
        var state := String(r.get("state", ""))
        if (r.get("primary_settings", {}) as Dictionary) \
                != (r.get("primary_settings_snapshot", {}) \
                    as Dictionary):
            return {"ok": false,
                "reason": "forged fallback overwriting primary settings refused"}
        if kind == "none" and state != "no_backup":
            return {"ok": false,
                "reason": "forged no-backup presented as another variant refused"}
        if state == "no_backup" and kind != "none":
            return {"ok": false,
                "reason": "forged backup-unavailable presented as no-backup refused"}
        if kind != "none":
            for field in ["primary_subject",
                    "backup_subject", "activation_trigger",
                    "switchover_rule", "cost_basis",
                    "restoration_rule",
                    "restoration_trigger", "recording"]:
                if not _named(String(r.get(field, ""))):
                    return {"ok": false,
                        "reason": "forged truncated tuple refused: " + field}
            if String(r.get("cost_basis", "")) \
                    .to_lower().contains("invented"):
                return {"ok": false,
                    "reason": "forged invented switchover cost refused"}
        if state == "degraded" \
                and float(r.get("backup_capability", 1.0)) \
                    >= 1.0:
            return {"ok": false,
                "reason": "forged degraded presented as full capability refused"}
        if kind == "degraded_mode" \
                and float(r.get("backup_capability", 1.0)) \
                    >= 1.0:
            return {"ok": false,
                "reason": "forged degraded-mode at full capability refused"}
        if ["backup_active", "substituted", "degraded",
                "failed_over"].has(state) \
                and not _eligible(r):
            return {"ok": false,
                "reason": "forged ineligible substitute active refused"}
        if state == "contested_substitute" \
                and _named(String(
                    r.get("contest_resolution", ""))):
            return {"ok": false,
                "reason": "forged contested substitute presented settled refused"}
        if state == "restored" \
                and not (r.get("events", []) as Array) \
                    .has("restored"):
            return {"ok": false,
                "reason": "forged restored without its restoration transition refused"}
        if state == "backup_unavailable" \
                and bool(r.get("backup_available", true)):
            return {"ok": false,
                "reason": "forged backup-unavailable with available backup refused"}
    _records = incoming.duplicate(true)
    return {"ok": true, "count": _records.size()}
