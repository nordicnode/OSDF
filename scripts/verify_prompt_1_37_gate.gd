extends SceneTree

## Prompt 1.37 gate: core ordering forms.
## Self-test only, PARTIAL naming
## VERIFY-73-01-F15-1-37-ordering and 70.68.

const Owner := preload(
    "res://scripts/core_ordering_record.gd")
const COMPARE := "rowed key comparison interim basis in words"
const TIEBREAK := "rowed insertion sequence tie-break interim basis in words"
const REORDER := "rowed reordering trigger interim basis in words"

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func elements() -> Array:
    return [
        {"id": "e1", "key": 30, "seq": 1},
        {"id": "e2", "key": 10, "seq": 2},
        {"id": "e3", "key": 20, "seq": 3},
    ]


func make(owner, rid: String, surface: String,
        kind := "total", direction := "ascending",
        els: Array = [], tiebreak := TIEBREAK,
        insertion := "by_key",
        reorder := REORDER) -> Dictionary:
    if els.is_empty():
        els = elements()
    return owner.create_record(rid, surface,
        "core steps", "tick_step", "tick_count",
        direction, kind, COMPARE, tiebreak,
        insertion, reorder,
        "recorded in order log, survives save/load",
        ["simulation"], ["save", "load", "transfer"],
        els)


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
        for field in ["ordered_subject",
                "ordering_key", "order_kind",
                "comparison_rule", "tie_break_rule",
                "insertion_position_rule",
                "reordering_trigger", "order_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.68",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed ascending control on every
    # surface; order only on the rowed key and
    # rowed direction.
    for i in Owner.SURFACES.size():
        var rid := "ctl%d" % i
        var reorder := REORDER
        if Owner.SURFACES[i] == \
                "embark_and_seasonal_sequences":
            reorder = "none"
        check(make(owner, rid, Owner.SURFACES[i],
            "total", "ascending", [], TIEBREAK,
            "by_key", reorder)["ok"], "create " + rid)
        check(owner.variant_of(rid) == "unordered",
            "starts unordered")
        check(not owner.order(rid, "menu_position",
            "ascending")["ok"],
            "unrowed key refused")
        check(not owner.order(rid, "tick_count",
            "descending")["ok"],
            "descending invented contrary refused")
        var res: Dictionary = owner.order(rid,
            "tick_count", "ascending")
        check(res["ok"] and res["variant"] == "ascending"
            and (res["order"] as Array) == ["e2", "e3", "e1"],
            "ascending control exact")

    # Descending only where rowed.
    check(make(owner, "desc1",
        "menu_and_prompt_rows", "total",
        "descending")["ok"], "descending create")
    var dres: Dictionary = owner.order("desc1",
        "tick_count", "descending")
    check(dres["ok"] and dres["variant"] == "descending"
        and (dres["order"] as Array) == ["e1", "e3", "e2"],
        "descending where rowed exact")
    check(not owner.order("desc1", "tick_count",
        "ascending")["ok"],
        "ascending invented contrary refused")

    # Hazard 1: same-tick steps tied on their key
    # with no rowed tie-break are labelled tied,
    # never unordered, never broken by arrival.
    var tied_els := [
        {"id": "a", "key": 10, "seq": 1},
        {"id": "b", "key": 10, "seq": 2},
        {"id": "c", "key": 5, "seq": 3},
    ]
    check(make(owner, "hz1",
        "tick_and_frame_sequencing", "partial",
        "ascending", tied_els, "none")["ok"],
        "hazard tie create")
    var hz: Dictionary = owner.order("hz1",
        "tick_count", "ascending")
    check(not hz["ok"] and hz["variant"] == "tied"
        and owner.variant_of("hz1") == "tied",
        "hazard: tie without rowed rule labelled tied")
    check(owner.order_of("hz1") == ["a", "b", "c"],
        "hazard: tie not broken by arrival accident")
    check(not make(owner, "hz1b",
        "tick_and_frame_sequencing", "total",
        "ascending", tied_els, "none")["ok"],
        "total without tie-break refused at definition")
    check(not owner.tie("ctl0")["ok"],
        "tied mode transition refused")
    check(not owner.tie("ctl1")["ok"],
        "tie with no tied elements refused")

    # Partial order with a rowed tie-break still
    # labels the tie; stable keeps insertion
    # sequence, unstable reverses it, stated.
    check(make(owner, "part1",
        "tick_and_frame_sequencing", "partial",
        "ascending", tied_els)["ok"], "partial create")
    var pres: Dictionary = owner.order("part1",
        "tick_count", "ascending")
    check(pres["ok"] and pres["variant"] == "tied"
        and (pres["order"] as Array) == ["c", "a", "b"],
        "partial tied labelled, ordered by key")
    check(make(owner, "stab1",
        "input_dispatch_and_display_refresh_order",
        "stable", "ascending", tied_els)["ok"],
        "stable create")
    var sres: Dictionary = owner.order("stab1",
        "tick_count", "ascending")
    check(sres["ok"] and sres["variant"] == "stable"
        and (sres["order"] as Array) == ["c", "a", "b"],
        "stable keeps insertion sequence")
    check(make(owner, "unst1",
        "input_dispatch_and_display_refresh_order",
        "unstable", "ascending", tied_els)["ok"],
        "unstable create")
    var ures: Dictionary = owner.order("unst1",
        "tick_count", "ascending")
    check(ures["ok"] and ures["variant"] == "unstable"
        and (ures["order"] as Array) == ["c", "b", "a"],
        "unstable tie place changes, stated")

    # Hazard 2: insertion only at the rowed
    # position, never at either end contrary.
    check(not owner.insert("ctl3",
        {"id": "e0", "key": 15, "seq": 9},
        "at_end", 3)["ok"],
        "unrowed insertion rule refused")
    var bad_ins: Dictionary = owner.insert("ctl3",
        {"id": "e0", "key": 15, "seq": 9},
        "by_key", 3)
    check(not bad_ins["ok"]
        and int(bad_ins["expected_position"]) == 1,
        "hazard: inserted at end contrary refused")
    check(not owner.insert("ctl3",
        {"id": "e0", "key": 15, "seq": 9},
        "by_key", 0)["ok"],
        "hazard: inserted at start contrary refused")
    var ins: Dictionary = owner.insert("ctl3",
        {"id": "e0", "key": 15, "seq": 9},
        "by_key", 1)
    check(ins["ok"]
        and (ins["order"] as Array)
            == ["e2", "e0", "e3", "e1"],
        "insertion at rowed position exact")
    check(not owner.insert("ctl3",
        {"id": "e0", "key": 1, "seq": 10},
        "by_key", 0)["ok"], "duplicate insert refused")
    # at_start / at_end / before_tied / after_tied
    # where rowed.
    check(make(owner, "ins1", "menu_and_prompt_rows",
        "total", "ascending", [], TIEBREAK,
        "at_start")["ok"], "at_start create")
    check(owner.order("ins1", "tick_count",
        "ascending")["ok"], "at_start order")
    check(owner.insert("ins1",
        {"id": "x", "key": 99, "seq": 9},
        "at_start", 0)["ok"], "at_start where rowed")
    check(make(owner, "ins2", "menu_and_prompt_rows",
        "total", "ascending", [], TIEBREAK,
        "after_tied")["ok"], "after_tied create")
    check(owner.order("ins2", "tick_count",
        "ascending")["ok"], "after_tied order")
    var at: Dictionary = owner.insert("ins2",
        {"id": "x", "key": 20, "seq": 9},
        "after_tied", 2)
    check(at["ok"]
        and (at["order"] as Array)
            == ["e2", "e3", "x", "e1"],
        "after tied exact")
    check(make(owner, "ins3", "menu_and_prompt_rows",
        "total", "ascending", [], TIEBREAK,
        "before_tied")["ok"], "before_tied create")
    check(owner.order("ins3", "tick_count",
        "ascending")["ok"], "before_tied order")
    var bt: Dictionary = owner.insert("ins3",
        {"id": "x", "key": 20, "seq": 9},
        "before_tied", 1)
    check(bt["ok"]
        and (bt["order"] as Array)
            == ["e2", "x", "e3", "e1"],
        "before tied exact")

    # Reorder only past the rowed trigger, in the
    # rowed direction; embark/seasonal refused.
    check(owner.set_key("ctl1", "e2", 40)["ok"],
        "key change unordered")
    check(owner.variant_of("ctl1") == "unordered",
        "unordered after key change")
    check(not owner.reorder("ctl1", "whenever",
        "ascending")["ok"],
        "unrowed reorder trigger refused")
    check(not owner.reorder("ctl1", REORDER,
        "descending")["ok"],
        "reorder descending invented refused")
    var rres: Dictionary = owner.reorder("ctl1",
        REORDER, "ascending")
    check(rres["ok"] and rres["variant"] == "reordered"
        and (rres["order"] as Array) == ["e3", "e1", "e2"],
        "reordered exact, stable distinct")
    check(not owner.reorder("ctl3", REORDER,
        "ascending")["ok"],
        "hazard: embark/seasonal reorder refused")
    check(not make(owner, "hz2",
        "embark_and_seasonal_sequences", "total",
        "ascending", [], TIEBREAK, "by_key",
        REORDER)["ok"],
        "hazard: reorder rowed on seasonal refused")

    # No-order explicit, never unordered.
    check(owner.create_record("none1",
        "menu_and_prompt_rows", "", "none", "none",
        "none", "none", "", "none", "none", "none",
        "", ["simulation"], ["save"], [])["ok"],
        "no-order create")
    check(owner.variant_of("none1") == "no_order",
        "no-order distinct")
    check(not owner.order("none1", "tick_count",
        "ascending")["ok"], "no-order cannot order")
    check(not make(owner, "ctl0",
        "menu_and_prompt_rows")["ok"],
        "duplicate refused")
    check(not make(owner, "bad2", "nowhere")["ok"],
        "unrowed surface refused")

    # Save/load roundtrip preserves variants.
    var saved: Dictionary = owner.serialize()
    var owner2 = Owner.new()
    check(owner2.deserialize(saved)["ok"], "roundtrip ok")
    check(owner2.variant_of("hz1") == "tied",
        "tied preserved")
    check(owner2.variant_of("stab1") == "stable",
        "stable preserved")
    check(owner2.variant_of("unst1") == "unstable",
        "unstable preserved")
    check(owner2.variant_of("ctl1") == "reordered",
        "reordered preserved")
    check(owner2.variant_of("desc1") == "descending",
        "descending preserved")
    check(owner2.variant_of("none1") == "no_order",
        "no-order preserved")

    # Forged saves refused.
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["hz1"]["variant"] = "unordered"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged tied as unordered refused")
    forged = saved.duplicate(true)
    forged["records"]["none1"]["variant"] = "unordered"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged no-order as unordered refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl2"]["variant"] = "descending"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged descending contrary refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl1"]["variant"] = "stable"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged reordered as stable refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl2"]["variant"] = "reordered"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged reordered without event refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl2"]["variant"] = "tied"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged tied without tie refused")

    print("verify_prompt_1_37_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails,
        " census=", rows.size(),
        " impossible=", impossible,
        " verify=", Owner.VERIFY_ROW,
        " template=", Owner.TEMPLATE_OWNER)
    quit(1 if fails > 0 else 0)
