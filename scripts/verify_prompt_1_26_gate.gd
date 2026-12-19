extends SceneTree

## Prompt 1.26 gate: core correspondence forms.
## PARTIAL naming
## VERIFY-62-01-F15-1-26-correspondence,
## template 70.57.

const Owner := preload(
    "res://scripts/core_correspondence_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", msg)


func _create(reg, rid: String, surface: String,
        source: String = "", target: String = "target-a",
        kind: String = "one_to_one",
        coverage: String = "total"):
    if source == "":
        source = "source-" + rid
    return reg.create_record(rid, surface, source,
        target, kind, "id", coverage,
        "earlier recorded claim wins",
        "inverse agrees with forward mapping",
        "repairer-a", "mapping record", ["observer"],
        ["save", "load", "transfer"])


func _init() -> void:
    var rows := Owner.census()
    check(rows.size() == 240,
        "census 6x4x10=240 got %d" % rows.size())
    var impossible := 0
    var seen := {}
    for r in rows:
        var key := "%s/%s/%s" % [r["surface"],
            r["transition"], r["variant"]]
        check(not seen.has(key), "duplicate row " + key)
        seen[key] = true
        if r["impossible"]:
            impossible += 1
        for f in ["impossible_proof", "mapped_pair",
                "mapping_kind", "mapping_key",
                "totality_coverage",
                "collision_ambiguity", "inverse_lookup",
                "drift_desync", "reconciliation_repair",
                "mapping_recording",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            check(String(r[f]) != "",
                "blank %s %s" % [key, f])
        if r["variant"] == "no_mapping":
            check(String(r["mapping_kind"]).begins_with(
                "no kind"), "no-mapping kind absent " + key)
            check(String(r["mapping_recording"]).begins_with(
                "no mapping record"),
                "no-mapping record absent " + key)
    check(impossible == 20,
        "impossible 20 got %d" % impossible)

    var reg = Owner.new()

    # Undisturbed mapped on every surface.
    for surface in Owner.SURFACES:
        var rid: String = "ok-" + String(surface)
        check(_create(reg, rid, String(surface),
            "", "target-" + String(surface))["ok"],
            "created " + String(surface))
        check(String(reg.state_of(rid)["state"])
            == "mapped", "mapped " + String(surface))

    # Definition refusals.
    check(not _create(reg, "bad1", "mode_entry_exit",
        "unknown")["ok"], "unknown source refused")
    check(not _create(reg, "bad2", "mode_entry_exit",
        "", "unknown")["ok"], "unknown target refused")
    check(not _create(reg, "bad3", "mode_entry_exit",
        "", "t", "partial", "total")["ok"],
        "partial presented total refused")
    check(not _create(reg, "bad4", "unrowed")["ok"],
        "unrowed surface refused")
    check(not _create(reg, "ok-mode_entry_exit",
        "mode_entry_exit")["ok"], "duplicate refused")

    # Unmapped where rowed vs partially-mapped.
    check(_create(reg, "unm", "mode_entry_exit",
        "mode-with-no-subject", "")["ok"],
        "mode with no active subject created")
    check(String(reg.state_of("unm")["state"])
        == "unmapped", "unmapped distinct")
    check(_create(reg, "part", "object_creation_destruction",
        "", "", "partial", "partial")["ok"],
        "partial created")
    check(String(reg.state_of("part")["state"])
        == "partially_mapped", "partially mapped distinct")

    # Collision: source to two targets contrary to rows.
    check(_create(reg, "col", "mode_entry_exit",
        "fortress-mode", "site-1")["ok"], "col created")
    var col = reg.add_target("col", "site-2")
    check(not col["ok"]
        and String(col["state"]) == "colliding",
        "two modes one site colliding")
    check(String(reg.state_of("col")["state"])
        == "colliding", "colliding never resolved")
    check(not reg.reconcile("col", "intruder",
        "fortress-mode")["ok"],
        "ungranted repair refused")
    check(not reg.reconcile("col", "repairer-a",
        "other-source")["ok"],
        "beyond-scope repair refused")
    check(reg.reconcile("col", "repairer-a",
        "fortress-mode")["ok"], "reconciled by repairer")
    check(String(reg.state_of("col")["state"])
        == "reconciled", "reconciled distinct")

    # One-to-many allowed; inverse ambiguity distinct.
    check(_create(reg, "otm", "object_creation_destruction",
        "obj-1", "ref-a", "one_to_many")["ok"],
        "one-to-many created")
    check(reg.add_target("otm", "ref-b")["ok"],
        "one-to-many second target")
    check(_create(reg, "amb1", "object_creation_destruction",
        "obj-2", "shared-ref", "many_to_one")["ok"],
        "amb1 created")
    check(_create(reg, "amb2", "object_creation_destruction",
        "obj-3", "shared-ref", "many_to_one")["ok"],
        "amb2 created")
    var inv = reg.inverse_lookup("shared-ref")
    check(not inv["ok"]
        and String(inv["state"]) == "ambiguous",
        "inverse ambiguous distinct from colliding")
    check(reg.inverse_lookup("ref-a")["ok"],
        "inverse agrees forward")
    check(not reg.inverse_lookup("no-such")["ok"],
        "inverse unmapped")

    # Drift vs desync; reconcile restores agreement.
    check(_create(reg, "drf", "tick_calendar_advance",
        "tick-403200", "1st Granite, year boundary")["ok"],
        "tick boundary mapped")
    check(not reg.unmap("drf", "test")["ok"],
        "tick and date never unmap")
    check(reg.drift("drf", "different_origin_recompute",
        true)["ok"], "desynced from different origins")
    check(String(reg.state_of("drf")["state"])
        == "desynced", "desynced distinct from drifted")
    check(reg.reconcile("drf", "repairer-a",
        "tick-403200")["ok"], "desync reconciled")
    check(_create(reg, "drf2", "object_creation_destruction",
        "obj-4", "name-a")["ok"], "drf2 created")
    check(not reg.drift("drf2", "unrowed")["ok"],
        "unrowed drift trigger refused")
    check(reg.drift("drf2", "rename")["ok"], "drifted")
    check(reg.reconcile("drf2", "repairer-a", "obj-4",
        "name-b")["ok"], "drift reconciled remapped")

    # Orphan distinct from unmapped.
    check(_create(reg, "orp", "object_creation_destruction",
        "obj-5", "obj-6")["ok"], "orp created")
    check(reg.orphan("orp", "target destroyed")["ok"],
        "orphaned")
    check(String(reg.state_of("orp")["state"])
        == "orphaned", "orphaned distinct")
    check(not reg.add_target("orp", "obj-7")["ok"],
        "orphan takes no target directly")

    # Identifier reuse eras: first hazard must not occur.
    check(_create(reg, "idr",
        "identifier_allocation_reuse",
        "id-first", "object-first")["ok"],
        "first identifier mapped")
    check(reg.resolve_era("idr", 1)["ok"],
        "era 1 resolves")
    check(reg.retire_and_reuse("idr",
        "object-successor")["ok"], "identifier reused")
    var stale = reg.resolve_era("idr", 1)
    check(not stale["ok"],
        "old-era reference never resolves to successor")
    check(reg.resolve_era("idr", 2)["ok"],
        "successor era resolves")
    check(String(reg.resolve_era("idr", 2)["target"])
        == "object-successor", "successor target")

    # Crossing persistence vs invalidation.
    check(_create(reg, "crs", "save_load_core",
        "core-state", "loaded-state")["ok"],
        "crossing created")
    check(bool(reg.crossing("crs", "load")["preserved"]),
        "load crossing preserved")
    var inv2 = reg.crossing("crs", "transform")
    check(not bool(inv2["preserved"])
        and String(inv2["state"]) == "unknown_unmapped",
        "unrowed crossing invalidates unknown")

    # Roundtrip and forged-save refusal.
    var data: Dictionary = reg.serialize()
    var reg2 = Owner.new()
    check(reg2.deserialize(data)["ok"], "roundtrip")
    check(String(reg2.state_of("idr")["state"])
        == "mapped", "roundtrip state kept")
    check(not reg2.resolve_era("idr", 1)["ok"],
        "roundtrip era kept")
    var forged: Dictionary = data.duplicate(true)
    forged["records"]["col"]["state"] = "colliding"
    forged["records"]["col"]["colliding_target"] = ""
    check(not Owner.new().deserialize(forged)["ok"],
        "colliding without second claim refused")
    forged = data.duplicate(true)
    forged["records"]["part"]["coverage"] = "total"
    check(not Owner.new().deserialize(forged)["ok"],
        "partial as total refused on load")
    forged = data.duplicate(true)
    forged["records"]["col"]["targets"] = ["a", "b"]
    check(not Owner.new().deserialize(forged)["ok"],
        "two targets contrary to rows refused on load")
    forged = data.duplicate(true)
    forged["records"]["drf"].erase("repairer")
    check(not Owner.new().deserialize(forged)["ok"],
        "truncated refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_26_gate census=240 impossible=20")
    else:
        print("FAIL verify_prompt_1_26_gate fails=%d" % fails)
    quit(1 if fails > 0 else 0)
