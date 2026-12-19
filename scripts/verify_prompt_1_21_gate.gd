extends SceneTree

## Prompt 1.21 gate: core reversibility forms. PARTIAL
## naming VERIFY-57-01-F15-1-21-reversibility,
## template 70.52.

const Owner := preload("res://scripts/core_reversibility_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", msg)


func _create(reg, rid: String, surface: String = "items",
        mode: String = "undo",
        initial: String = "reversible",
        deadline: int = 100, core_default: int = 100,
        kind: String = "core_default",
        override_text: String = "",
        exactness: String = "exact",
        partial: bool = false, redo: bool = true,
        point_tick: int = -1,
        cited: Array = [], history: Array = []):
    # Surface names in this helper use owner surfaces;
    # default maps to item creation/deletion.
    var surf := surface
    if surf == "items":
        surf = "item_creation_deletion"
    return reg.create_record(rid, surf, "subject-" + rid,
        "create subject", "absent", "present",
        initial, mode,
        "subject acted on by another system",
        point_tick, deadline, core_default, kind,
        override_text, "player", exactness,
        ["announcement retained"], ["creation undone"],
        partial, redo,
        "fortress reversibility record", ["fortress"],
        ["save", "load", "transform", "transfer",
            "mode_transfer"],
        cited, history)


func _init() -> void:
    var rows := Owner.census()
    check(rows.size() == 480,
        "census 6x10x8=480 got %d" % rows.size())
    var impossible := 0
    var seen := {}
    for r in rows:
        var key := "%s/%s/%s" % [r["surface"],
            r["reversibility_form"], r["variant"]]
        check(not seen.has(key), "duplicate row " + key)
        seen[key] = true
        if r["impossible"]:
            impossible += 1
        for f in ["impossible_proof",
                "reversible_subject_action",
                "reversal_mode", "point_of_no_return",
                "reversal_window_deadline", "reverser",
                "exactness", "retained_effects",
                "partial_reversal",
                "reversal_of_reversal",
                "reversal_recording",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            check(String(r[f]) != "",
                "blank %s %s" % [key, f])
        if r["variant"] == "no_reversal":
            check(String(r["reversal_mode"]).begins_with("no mode"),
                "no-reversal mode absent " + key)
            check(String(r["reversal_window_deadline"]).begins_with("no window"),
                "no-reversal window absent " + key)
            check(String(r["reverser"]).begins_with("no reverser"),
                "no-reversal reverser absent " + key)
    check(impossible == 16,
        "impossible printed %d" % impossible)

    # Undisturbed reversible control, every surface;
    # no row is unknown, never a general undo.
    for surface in Owner.SURFACES:
        var reg = Owner.new()
        var st = _create(reg, "d", surface)
        check(st["ok"] and st["state"] == "reversible"
            and st["mode"] == "undo"
            and st["exactness"] == "exact",
            "created reversible " + surface)
        check(reg.state_of("missing")["state"]
            == "unknown_unmapped",
            "no row unknown, never general undo " + surface)
        check(not reg.reverse("missing", "player", 1)["ok"],
            "unrowed surface/subject invented default refused "
            + surface)

    # Definition refusals and the four named hazards.
    var reg = Owner.new()
    reg.register_unknown("mystery")
    check(not _create(reg, "b1", "nowhere")["ok"],
        "unrowed surface silently inheriting mode refused")
    check(not reg.create_record("b2",
        "item_creation_deletion", "mystery", "create",
        "absent", "present", "reversible", "undo",
        "acted on", -1, 100, 100, "core_default", "",
        "player", "exact", [], [], false, true,
        "record", ["fortress"], [])["ok"],
        "unknown subject refused")
    check(not _create(reg, "b3", "items", "recreate",
        "reversible", 100, 100, "core_default", "",
        "exact")["ok"],
        "recreation as exact identity restoration refused")
    check(not _create(reg, "b4", "items", "compensate",
        "reversible", 100, 100, "core_default", "",
        "exact")["ok"],
        "compensated as exactly restored refused")
    check(not _create(reg, "b5", "items", "undo",
        "reversible", 200, 100, "surface_override",
        "surface rows a shorter window")["ok"],
        "default window over shorter surface row refused")
    check(_create(reg, "short", "items", "undo",
        "reversible", 50, 100, "surface_override",
        "surface rows a shorter window of 50 ticks")["ok"],
        "explicit shorter surface override admitted")
    check(not _create(reg, "b6", "items", "undo",
        "reversible", 90, 100, "core_default")["ok"],
        "silent variant of core default refused")
    check(not _create(reg, "b7", "items", "redo")["ok"],
        "redo as initial mode refused")
    _create(reg, "dup")
    check(not _create(reg, "dup")["ok"],
        "duplicate record refused")

    # Irreversible and no-reversal distinct, carrying
    # no mode/window/reverser, never reversed.
    for initial in ["irreversible", "no_reversal"]:
        var r2 = Owner.new()
        var made = r2.create_record("x",
            "entity_creation_deletion", "dwarf-1",
            "delete entity", "present", "absent",
            initial, "none", "", -1, -1, -1,
            "core_default", "", "", "approximate",
            ["corpse retained"], [], false, false,
            "record", ["fortress"], ["save", "load"])
        check(made["ok"] and made["state"] == initial
            and made["mode"] == "none",
            initial + " recorded distinct")
        check(not r2.reverse("x", "player", 1)["ok"],
            initial + " reversed refused")
        var bad = Owner.new()
        check(not bad.create_record("y",
            "entity_creation_deletion", "dwarf-2",
            "delete entity", "present", "absent",
            initial, "undo", "acted on", -1, 100, 100,
            "core_default", "", "player", "exact",
            [], [], false, false, "record",
            ["fortress"], [])["ok"],
            initial + " carrying invented mode refused")

    # Exact restore: identity restored, retained
    # effects stay, history appended, double reversal
    # refused, redo re-applies, reverse again works.
    var r3 = Owner.new()
    _create(r3, "a")
    check(not r3.reverse("a", "stranger", 10)["ok"],
        "wrong reverser refused")
    var restored = r3.reverse("a", "player", 10)
    check(restored["ok"]
        and restored["state"] == "restored"
        and restored["identity_restored"]
        and restored["retained_effects"].has(
            "announcement retained"),
        "exact restore keeps retained effects")
    check(not r3.reverse("a", "player", 11)["ok"],
        "double reversal refused")
    var redone = r3.redo("a", "player", 12)
    check(redone["ok"] and redone["state"] == "redo",
        "reversal-of-reversal redo admitted where rowed")
    check(r3.reverse("a", "player", 13)["state"]
        == "restored", "reverse after redo works")
    var r3b = Owner.new()
    _create(r3b, "nr", "items", "undo", "reversible",
        100, 100, "core_default", "", "exact",
        false, false)
    r3b.reverse("nr", "player", 10)
    check(not r3b.redo("nr", "player", 11)["ok"],
        "redo refused where not rowed")

    # Compensated and recreate: approximate, distinct
    # from restored, equivalent subject never original.
    var r4 = Owner.new()
    _create(r4, "c", "items", "compensate",
        "reversible", 100, 100, "core_default", "",
        "approximate")
    var comp = r4.reverse("c", "player", 10)
    check(comp["state"] == "compensated"
        and not comp["identity_restored"]
        and comp["exactness"] == "approximate",
        "compensated distinct from exactly restored")
    _create(r4, "rc", "items", "recreate",
        "reversible", 100, 100, "core_default", "",
        "approximate")
    var rec = r4.reverse("rc", "player", 10)
    check(rec["state"] == "compensated"
        and rec["equivalent_subject_id"]
            == "subject-rc-recreated"
        and rec["equivalent_subject_id"]
            != rec["subject_id"]
        and not rec["identity_restored"],
        "recreation is equivalent subject, not same identity")

    # Partial reversal in rowed steps only.
    var r5 = Owner.new()
    _create(r5, "p", "items", "rollback",
        "partially_reversible", 100, 100,
        "core_default", "", "exact", true)
    check(not r5.reverse("p", "player", 10)["ok"],
        "partial row whole reversal refused")
    var part = r5.reverse("p", "player", 10, true)
    check(part["ok"] and part["partial"]
        and part["state"] == "partially_reversible",
        "first partial step recorded, remainder stays")
    check(r5.reverse("p", "player", 11, true)["state"]
        == "restored", "second partial completes")
    var r5b = Owner.new()
    _create(r5b, "np")
    check(not r5b.reverse("np", "player", 10, true)["ok"],
        "partial reversal refused where not rowed")

    # Expired window distinct from point of no return.
    var r6 = Owner.new()
    _create(r6, "e", "items", "undo", "reversible",
        50, 50)
    check(not r6.expire("e", 50, "player")["ok"],
        "window not expired at deadline tick")
    check(r6.expire("e", 51, "player")["state"]
        == "expired_window", "window expires after deadline")
    check(not r6.reverse("e", "player", 52)["ok"],
        "expired-window reversed refused")
    _create(r6, "late", "items", "undo", "reversible",
        50, 50)
    check(not r6.reverse("late", "player", 51)["ok"]
        and r6.state_of("late")["state"]
            == "expired_window",
        "late reversal lands expired-window, recorded")
    _create(r6, "ponr", "items", "undo", "reversible",
        100, 100, "core_default", "", "exact",
        false, true, 40)
    check(not r6.pass_point_of_no_return(
        "ponr", 39, "player")["ok"],
        "point of no return not reached early")
    check(r6.pass_point_of_no_return(
        "ponr", 40, "player")["state"] == "irreversible",
        "point of no return lands irreversible")
    _create(r6, "ponr2", "items", "undo", "reversible",
        100, 100, "core_default", "", "exact",
        false, true, 40)
    check(not r6.reverse("ponr2", "player", 40)["ok"]
        and r6.state_of("ponr2")["state"]
            == "irreversible",
        "reversal at point of no return refused irreversible")

    # Record amendment: cited amendment reverses only
    # by named reverser, prior text restored exactly,
    # history and citations retained, never erased.
    var r7 = Owner.new()
    _create(r7, "amend", "record_amendment", "restore",
        "reversible", 100, 100, "core_default", "",
        "exact", false, true, -1,
        ["manager-screen"],
        [{"event": "amended", "actor": "scribe",
            "prior_text": "old", "new_text": "new"}])
    check(not r7.reverse("amend", "scribe", 10)["ok"],
        "cited amendment author is not reverser refused")
    var amend = r7.reverse("amend", "player", 10)
    check(amend["state"] == "restored"
        and amend["history"].size() == 2
        and amend["history"][0]["event"] == "amended"
        and amend["cited_by"].has("manager-screen"),
        "amendment restored with history/citation retained")

    # Crossing persistence rowed versus invalidation.
    var r8 = Owner.new()
    _create(r8, "keep")
    check(r8.cross_point("keep", "mode_transfer",
        "player")["state"] == "reversible",
        "rowed crossing preserves tuple")
    check(r8.cross_point("keep", "retire",
        "player")["state"] == "unknown_unmapped",
        "unrowed crossing invalidates unknown, never undo")
    check(not r8.reverse("keep", "player", 10)["ok"],
        "invalidated record never reversed")

    # Save/load roundtrip and forged-save refusal.
    var r9 = Owner.new()
    _create(r9, "s1")
    r9.reverse("s1", "player", 10)
    _create(r9, "s2", "items", "compensate",
        "reversible", 100, 100, "core_default", "",
        "approximate")
    var saved: Dictionary = r9.serialize()
    var r10 = Owner.new()
    var loaded = r10.deserialize(saved.duplicate(true))
    check(loaded["ok"] and loaded["records"] == 2
        and r10.state_of("s1")["state"] == "restored"
        and r10.state_of("s1")["history"].size() == 1,
        "roundtrip preserves state and history")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["s2"]["state"] = "compensated"
    forged["records"]["s2"]["exactness"] = "exact"
    forged["records"]["s2"]["history"] = [
        {"event": "compensated"}]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged compensated-as-exact refused")
    forged = saved.duplicate(true)
    forged["records"]["s1"]["history"] = []
    check(not Owner.new().deserialize(forged)["ok"],
        "forged erased history refused")
    forged = saved.duplicate(true)
    forged["records"]["s2"]["state"] = "no_reversal"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged no-reversal carrying mode refused")
    forged = saved.duplicate(true)
    forged["records"]["s2"]["default_or_override"] = \
        "surface_override"
    forged["records"]["s2"]["deadline_tick"] = 200
    check(not Owner.new().deserialize(forged)["ok"],
        "forged default-over-shorter window refused")
    forged = saved.duplicate(true)
    forged.erase("events")
    check(not Owner.new().deserialize(forged)["ok"],
        "truncated save refused")

    if fails == 0:
        print("PASS PARTIAL prompt 1.21 census=480 impossible=16 verify=",
            Owner.VERIFY_ROW, " template=", Owner.TEMPLATE_OWNER)
    else:
        print("FAIL prompt 1.21 fails=", fails)
    quit(1 if fails > 0 else 0)
