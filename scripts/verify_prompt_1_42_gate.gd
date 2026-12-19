extends SceneTree

## Prompt 1.42 gate: core retention forms.
## Self-test only, PARTIAL naming
## VERIFY-78-01-F15-1-42-retention and 70.73.

const Owner := preload(
    "res://scripts/core_retention_record.gd")
const DURATION := "rowed duration rule interim basis in words"
const REFRESH := "rowed refresh trigger interim basis in words"
const FORGET := "rowed forgetting trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "embark_world_records": "world_entry",
    "fortress_site_lists": "fortress_record",
    "calendar_season_displays": "calendar_figure",
    "save_load_menus": "standing_core_list",
    "core_option_init_settings": "option_entry",
}
const SOURCES := {
    "embark_world_records": "world_generation",
    "fortress_site_lists": "embark_state",
    "calendar_season_displays": "calendar_advancement",
    "save_load_menus": "embark_state",
    "core_option_init_settings": "init_setting",
}

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "held", kind := "seasonal",
        archive_rowed := false,
        entries: Array = []) -> Dictionary:
    var forget_trigger := FORGET
    if surface == "calendar_season_displays":
        forget_trigger = "none"
    return owner.create_record(rid, surface,
        "core record",
        String(SUBJECT_KINDS.get(surface,
            "fortress_record")),
        String(SOURCES.get(surface, "embark_state")),
        kind, DURATION, REFRESH, forget_trigger,
        handling, DISPLAY,
        "recorded in retention log, survives save/load",
        archive_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 180, "census 180 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["retained_subject",
                "retention_source", "retention_kind",
                "retention_duration_rule",
                "refresh_trigger", "forgetting_trigger",
                "stale_handling",
                "retention_display_rule",
                "retention_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.73",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed retained control on every surface.
    for i in Owner.SURFACES.size():
        var surface: String = Owner.SURFACES[i]
        var rid := "ctl%d" % i
        var made: Dictionary = make(owner, rid, surface)
        check(made["ok"], "control created " + surface)
        check(owner.present(rid) == "unretained"
            and not owner.is_retained(rid),
            "control unretained first " + surface)
        check(owner.retain(rid,
            String(SOURCES[surface]))["ok"]
            and owner.present(rid) == "retained",
            "control retained " + surface)
    check(not make(owner, "ctl0",
        "embark_world_records")["ok"],
        "duplicate refused")
    check(not make(owner, "bad-surface",
        "unrowed_surface")["ok"],
        "unrowed surface refused")

    # Hazard 1: current record displayed for a site
    # whose rowed record expired while a second site
    # silently shares that refreshed record.
    var hazard: Dictionary = make(owner, "hazard1",
        "fortress_site_lists", "held", "seasonal",
        false, [
            {"subject": "site-a",
                "record_id": "site-record",
                "record_state": "expired",
                "display_state": "refreshed",
                "site": "fortress-a"},
            {"subject": "site-b",
                "record_id": "site-record",
                "record_state": "refreshed",
                "display_state": "refreshed",
                "site": "fortress-b"},
        ])
    check(not hazard["ok"],
        "current over expired plus silent second site hazard refused")
    var shared: Dictionary = make(owner, "hazard1b",
        "fortress_site_lists", "held", "seasonal",
        false, [
            {"subject": "site-a",
                "record_id": "site-record",
                "record_state": "refreshed",
                "display_state": "refreshed",
                "site": "fortress-a"},
            {"subject": "site-b",
                "record_id": "site-record",
                "record_state": "refreshed",
                "display_state": "refreshed",
                "site": "fortress-b"},
        ])
    check(not shared["ok"],
        "silently shared refreshed record refused")
    var merged: Dictionary = make(owner, "merged-ok",
        "fortress_site_lists", "merged", "seasonal",
        false, [
            {"subject": "site-a",
                "record_id": "site-record",
                "record_state": "refreshed",
                "display_state": "refreshed",
                "site": "fortress-a"},
            {"subject": "site-b",
                "record_id": "site-record",
                "record_state": "refreshed",
                "display_state": "refreshed",
                "site": "fortress-b"},
        ])
    check(merged["ok"],
        "merged stale handling entries rowed accepted")

    # Unrowed source/trigger refused; refreshed exact.
    check(make(owner, "ref1",
        "embark_world_records")["ok"],
        "refresh record created")
    check(not owner.retain("ref1",
        "init_setting")["ok"],
        "unrowed retention source refused")
    check(owner.retain("ref1",
        "world_generation")["ok"]
        and owner.present("ref1") == "retained",
        "retained exact, distinct from refreshed")
    check(not owner.refresh("ref1",
        "unrowed refresh trigger")["ok"],
        "unrowed refresh trigger refused")
    check(owner.refresh("ref1", REFRESH)["ok"]
        and owner.present("ref1") == "refreshed",
        "refreshed exact, distinct from stale")

    # Stale and decaying exact, never current;
    # refresh restores from stale where rowed.
    check(owner.become_stale("ref1")["ok"]
        and owner.present("ref1") == "stale",
        "stale exact, distinct from unretained")
    check(owner.decay("ref1")["ok"]
        and owner.present("ref1") == "decaying",
        "decaying exact, distinct from forgotten")
    check(owner.refresh("ref1", REFRESH)["ok"]
        and owner.present("ref1") == "refreshed",
        "decaying refreshed by rowed trigger exact")

    # All stale handlings exact on becoming stale.
    for handling in ["held", "returned",
            "prioritised", "merged", "released",
            "left_unretained"]:
        var rid: String = "stale-" + handling
        check(make(owner, rid,
            "fortress_site_lists", handling)["ok"],
            "stale record " + handling)
        owner.retain(rid, "embark_state")
        var hit: Dictionary = owner.become_stale(rid)
        check(hit["ok"]
            and owner.present(rid) == "stale"
            and hit["outcome"] == handling,
            "stale handling " + handling)

    # Forgotten exact, apart from archived/expired;
    # calendar forgetting refused.
    check(make(owner, "forget1",
        "save_load_menus")["ok"],
        "forget record created")
    owner.retain("forget1", "embark_state")
    owner.become_stale("forget1")
    check(not owner.forget("forget1",
        "unrowed forgetting trigger")["ok"],
        "unrowed forgetting trigger refused")
    check(owner.forget("forget1", FORGET)["ok"]
        and owner.present("forget1") == "forgotten",
        "forgotten exact, distinct from expired")
    check(not owner.refresh("forget1", REFRESH)["ok"],
        "forgotten refreshed refused")
    check(not owner.archive("forget1")["ok"],
        "forgotten as archived refused")
    check(not owner.forget("ctl2", FORGET)["ok"],
        "forgotten calendar figure refused")

    # Expired exact, apart from refreshed; expiry
    # invented contrary refused for permanent kind
    # and core option/init settings.
    check(make(owner, "expire1",
        "fortress_site_lists")["ok"],
        "expire record created")
    owner.retain("expire1", "embark_state")
    owner.become_stale("expire1")
    owner.decay("expire1")
    check(owner.expire("expire1")["ok"]
        and owner.present("expire1") == "expired",
        "expired exact, distinct from archived")
    check(not owner.refresh("expire1", REFRESH)["ok"],
        "expired as refreshed refused")
    check(not owner.forget("expire1", FORGET)["ok"],
        "expired as forgotten refused")
    check(make(owner, "perm1",
        "fortress_site_lists", "held",
        "permanent")["ok"], "permanent created")
    owner.retain("perm1", "embark_state")
    check(not owner.expire("perm1")["ok"]
        and owner.present("perm1") == "retained",
        "expiry invented contrary to permanent refused")
    check(not owner.expire("ctl4")["ok"],
        "expired option/init setting refused")

    # Archived only where rowed; hazard 2 refused
    # where no archive was rowed.
    check(make(owner, "arch1",
        "save_load_menus", "held", "archival",
        true)["ok"], "archival record created")
    owner.retain("arch1", "embark_state")
    owner.become_stale("arch1")
    check(owner.archive("arch1")["ok"]
        and owner.present("arch1") == "archived",
        "archived where rowed exact")
    check(make(owner, "arch2",
        "save_load_menus")["ok"],
        "no-archive record created")
    owner.retain("arch2", "embark_state")
    owner.become_stale("arch2")
    check(not owner.archive("arch2")["ok"]
        and owner.present("arch2") == "stale",
        "hazard 2 stale as archived without rowed archive refused")
    check(not make(owner, "arch3",
        "save_load_menus", "held", "archival",
        false)["ok"],
        "archival kind without rowed archive refused")

    # No-retention explicit, never unretained.
    var noret: Dictionary = owner.create_record(
        "noret", "core_option_init_settings", "",
        "none", "none", "none", "none", "none",
        "none", "none", "none",
        "no retention record", false, ["player"],
        ["save", "load"], [])
    check(noret["ok"]
        and owner.present("noret") == "no_retention",
        "no-retention explicit")
    check(not owner.retain("noret", "none")["ok"],
        "no-retention cannot retain")

    # Save/load roundtrip preserves retained,
    # refreshed, stale, decaying, forgotten,
    # expired, archived, no-retention; forged
    # saves refused.
    check(make(owner, "decay1",
        "embark_world_records")["ok"],
        "decaying reload record created")
    owner.retain("decay1", "world_generation")
    owner.become_stale("decay1")
    owner.decay("decay1")
    var saved: Dictionary = owner.save_records()
    var owner2 = Owner.new()
    check(owner2.load_records(saved)["ok"],
        "roundtrip load")
    check(owner2.present("ctl0") == "retained",
        "retained survives reload")
    check(owner2.present("ref1") == "refreshed",
        "refreshed survives reload")
    check(owner2.present("arch2") == "stale",
        "stale survives reload, not current")
    check(owner2.present("decay1") == "decaying",
        "decaying survives reload")
    check(owner2.present("forget1") == "forgotten",
        "forgotten survives reload")
    check(owner2.present("expire1") == "expired",
        "expired survives reload")
    check(owner2.present("arch1") == "archived",
        "archived survives reload")
    check(owner2.present("noret") == "no_retention",
        "no-retention survives reload")

    var forged: Dictionary = saved.duplicate(true)
    forged["arch2"]["archived"] = true
    forged["arch2"]["variant"] = "archived"
    check(not Owner.new().load_records(forged)["ok"],
        "hazard 2 forged stale as archived after reload refused")
    forged = saved.duplicate(true)
    forged["expire1"]["variant"] = "refreshed"
    check(not Owner.new().load_records(forged)["ok"],
        "forged expired as refreshed refused")
    forged = saved.duplicate(true)
    forged["forget1"]["variant"] = "archived"
    check(not Owner.new().load_records(forged)["ok"],
        "forged forgotten as archived refused")
    forged = saved.duplicate(true)
    forged["noret"]["variant"] = "unretained"
    check(not Owner.new().load_records(forged)["ok"],
        "forged no-retention as unretained refused")
    forged = saved.duplicate(true)
    forged["arch2"]["variant"] = "refreshed"
    check(not Owner.new().load_records(forged)["ok"],
        "forged stale as current refused")
    forged = saved.duplicate(true)
    forged["perm1"]["expired"] = true
    forged["perm1"]["variant"] = "expired"
    check(not Owner.new().load_records(forged)["ok"],
        "forged expiry invented contrary refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.42 retention gate fails=0")
    else:
        print("FAIL prompt 1.42 retention gate fails=",
            fails)
    quit(1 if fails > 0 else 0)
