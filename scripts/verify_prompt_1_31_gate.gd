extends SceneTree

## Prompt 1.31 gate: core redundancy forms.
## Self-test only, PARTIAL naming
## VERIFY-67-01-F15-1-31-redundancy and 70.62.

const Owner := preload("res://scripts/core_redundancy_record.gd")

var _fails := 0


func _check(cond: bool, label: String) -> void:
    if cond:
        print("PASS ", label)
    else:
        _fails += 1
        print("FAIL ", label)


func _make(o, rid: String, surface: String,
        kind: String = "standby",
        capability: float = 1.0,
        available: bool = true,
        matching: Array = ["settings", "route"],
        competing: Array = [],
        resolution: String = "") -> Dictionary:
    return o.create_record(rid, surface,
        "primary-" + rid, "primary_core_path",
        "backup-" + rid, kind,
        ["settings", "route"], matching,
        "rowed primary failure trigger",
        "rowed switchover rule stated", 3.0,
        "cost rowed in ticks, basis stated",
        capability,
        "reduced capability stated precisely" \
            if capability < 1.0 else "",
        "rowed restoration rule stated",
        "rowed primary recovery trigger",
        "activation switchover degradation restoration recorded in record, surviving save/load",
        available, competing, resolution,
        {"volume": 200, "font": "primary"},
        {"volume": 100, "font": "fallback"},
        ["observer"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    _check(rows.size() == 252,
        "census 252 rows (7 surfaces x 4 transitions x 9 variants)")
    var impossible := 0
    var tuple_ok := true
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["primary_subject",
                "backup_substitute_subject",
                "redundancy_kind",
                "equivalence_requirement",
                "activation_trigger",
                "switchover_rule_cost",
                "degraded_capability",
                "restoration_rule",
                "redundancy_recording", "presentation",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            if String(row.get(field, "")) == "":
                tuple_ok = false
    _check(impossible == 18,
        "18 impossible rows printed (2 combos x 9 variants)")
    _check(tuple_ok, "full 70.62 tuple on every row")
    _check(variants.size() == 9,
        "all nine variants distinct rows")

    var o = Owner.new()
    # Undisturbed primary-active control every surface.
    for surface in Owner.SURFACES:
        var res: Dictionary = _make(o, "s-" + surface, surface)
        _check(res.get("ok", false)
            and o.state_of("s-" + surface) \
                == "primary_active"
            and o.capability_of("s-" + surface) == 1.0,
            "undisturbed primary-active control " + surface)

    # Definition refusals.
    _check(not _make(o, "s-save_loading",
        "save_loading").get("ok", true),
        "duplicate record refused")
    _check(not _make(o, "bad1", "nowhere").get("ok", true),
        "unrowed surface refused")
    _check(not _make(o, "bad2", "save_loading",
        "magic").get("ok", true),
        "unrowed redundancy kind refused")
    _check(not o.create_record("bad3", "save_loading",
        "p", "primary_core_path", "b", "standby",
        ["settings"], ["settings"], "trigger stated",
        "rule stated", 3.0, "invented cost", 1.0, "",
        "restoration stated", "recovery stated",
        "recording stated", true, [], "", {}, {},
        ["observer"], ["save"]).get("ok", true),
        "invented switchover cost refused")
    _check(not _make(o, "bad4", "display_initialisation",
        "degraded_mode", 1.0).get("ok", true),
        "degraded-mode at full capability refused")
    _check(not o.create_record("bad5", "save_loading",
        "p", "primary_core_path", "b", "none",
        [], [], "", "", 0.0, "", 1.0, "", "", "",
        "", true, [], "", {}, {}, ["observer"],
        ["save"]).get("ok", true),
        "no-backup carrying a backup subject refused")

    # Planned backup-active, settings apart (hazard 1).
    _make(o, "bak1", "configuration_loading", "duplicate")
    _check(not o.activate("bak1",
        "some unrowed trigger").get("ok", true),
        "backup from unrowed trigger refused")
    var bak: Dictionary = o.activate("bak1",
        "rowed primary failure trigger")
    _check(bak.get("state", "") == "backup_active"
        and bak.get("switchover_cost", 0.0) == 3.0
        and o.active_settings("bak1").get("font", "") \
            == "fallback"
        and o.primary_settings_of("bak1") \
            .get("font", "") == "primary"
        and o.primary_settings_of("bak1") \
            .get("volume", 0) == 200,
        "hazard: fallback active, primary settings never overwritten")
    _check(not o.set_switchover_cost("bak1", 9.0) \
        .get("ok", true),
        "switchover cost mutation contrary to rows refused")

    # Restoration is its own transition, never collapsed.
    _check(not o.restore("bak1").get("ok", true),
        "restoration before primary recovery refused")
    var rec: Dictionary = o.primary_recovered("bak1",
        "rowed primary recovery trigger")
    _check(rec.get("ok", false)
        and not rec.get("restored", true)
        and o.state_of("bak1") == "backup_active",
        "primary recovery alone never restores")
    var rst: Dictionary = o.restore("bak1")
    _check(rst.get("state", "") == "restored"
        and o.active_settings("bak1").get("font", "") \
            == "primary"
        and o.active_settings("bak1").get("volume", 0) \
            == 200,
        "restoration returns primary settings verbatim")

    # Failed-over distinct from planned backup-active.
    _make(o, "fail1", "save_loading", "standby")
    var fo: Dictionary = o.activate("fail1",
        "rowed primary failure trigger", false)
    _check(fo.get("state", "") == "failed_over",
        "failed-over on primary failure, distinct from backup-active")

    # Substituted only when equivalence met.
    _make(o, "sub1", "embark_reclaim_entry", "substitute")
    _check(o.activate("sub1",
        "rowed primary failure trigger") \
        .get("state", "") == "substituted",
        "eligible substitute substituted")
    _make(o, "sub2", "embark_reclaim_entry", "substitute",
        1.0, true, ["settings"])
    _check(not o.activate("sub2",
        "rowed primary failure trigger").get("ok", true)
        and o.state_of("sub2") == "primary_active",
        "ineligible substitute refused")

    # Degraded never full capability (hazard 2).
    _make(o, "deg1", "display_initialisation",
        "degraded_mode", 0.5)
    var deg: Dictionary = o.activate("deg1",
        "rowed primary failure trigger")
    _check(deg.get("state", "") == "degraded"
        and o.capability_of("deg1") == 0.5
        and o.presentation("deg1") \
            .contains("not full capability"),
        "hazard: degraded presented degraded, never full capability")

    # No-backup distinct from backup-unavailable.
    var nof: Dictionary = o.create_record("nof1",
        "pause_tick_advance", "p", "primary_core_path",
        "", "none", [], [], "", "", 0.0, "", 1.0,
        "", "", "", "", true, [], "",
        {"volume": 200}, {}, ["observer"], ["save"])
    _check(nof.get("state", "") == "no_backup"
        and not o.activate("nof1",
            "rowed primary failure trigger") \
            .get("ok", true)
        and o.presentation("nof1") == "no backup exists",
        "no-backup distinct, activation refused")
    _make(o, "unav1", "save_loading", "standby",
        1.0, false)
    _check(o.state_of("unav1") == "backup_unavailable"
        and not o.activate("unav1",
            "rowed primary failure trigger") \
            .get("ok", true)
        and o.presentation("unav1") \
            .contains("unavailable"),
        "backup-unavailable distinct from no-backup")

    # Contested substitute never settled.
    _make(o, "con1", "startup_title_flow", "substitute",
        1.0, true, ["settings", "route"],
        ["sub-a", "sub-b"])
    _check(o.state_of("con1") == "contested_substitute"
        and not o.activate("con1",
            "rowed primary failure trigger") \
            .get("ok", true)
        and o.presentation("con1").contains("not settled"),
        "contested substitute refused, never settled")
    _check(not o.resolve_contest("con1", "") \
        .get("ok", true)
        and o.resolve_contest("con1",
            "rowed resolution stated").get("ok", false)
        and o.state_of("con1") == "primary_active",
        "contest resolved only by rowed resolution in words")

    # Roundtrip and forged-save refusal.
    var o2 = Owner.new()
    _check(o2.deserialize(o.serialize()).get("ok", false),
        "save/load roundtrip preserves records")
    _check(o2.state_of("deg1") == "degraded"
        and o2.capability_of("deg1") == 0.5
        and o2.state_of("nof1") == "no_backup"
        and o2.state_of("unav1") == "backup_unavailable"
        and o2.primary_settings_of("bak1") \
            .get("font", "") == "primary",
        "roundtrip variants and primary settings preserved")
    var forged: Dictionary = o.serialize()
    forged["records"]["bak1"]["primary_settings"] \
        ["font"] = "fallback"
    _check(not Owner.new().deserialize(forged) \
        .get("ok", true),
        "forged fallback overwriting primary settings refused")
    var forged2: Dictionary = o.serialize()
    forged2["records"]["deg1"]["backup_capability"] = 1.0
    _check(not Owner.new().deserialize(forged2) \
        .get("ok", true),
        "forged degraded at full capability refused")
    var forged3: Dictionary = o.serialize()
    forged3["records"]["unav1"]["state"] = "no_backup"
    _check(not Owner.new().deserialize(forged3) \
        .get("ok", true),
        "forged backup-unavailable as no-backup refused")
    var forged4: Dictionary = o.serialize()
    forged4["records"]["sub2"]["state"] = "substituted"
    _check(not Owner.new().deserialize(forged4) \
        .get("ok", true),
        "forged ineligible substitute active refused")
    var forged5: Dictionary = o.serialize()
    forged5["records"]["con1"]["state"] = \
        "contested_substitute"
    _check(not Owner.new().deserialize(forged5) \
        .get("ok", true),
        "forged contested presented settled refused")
    var forged6: Dictionary = o.serialize()
    forged6["records"]["fail1"]["state"] = "restored"
    _check(not Owner.new().deserialize(forged6) \
        .get("ok", true),
        "forged restored without restoration transition refused")

    if _fails == 0:
        print("PASS PARTIAL verify_prompt_1_31_gate fails=0")
    else:
        print("FAIL verify_prompt_1_31_gate fails=", _fails)
    quit(1 if _fails > 0 else 0)
