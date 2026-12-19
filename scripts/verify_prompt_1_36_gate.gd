extends SceneTree

## Prompt 1.36 gate: core partitioning forms.
## Self-test only, PARTIAL naming
## VERIFY-72-01-F15-1-36-partitioning and 70.67.

const Owner := preload(
    "res://scripts/core_partitioning_record.gd")
const BOUNDARY := "rowed segment boundary interim basis in words"
const ASSIGN := "rowed segment assignment interim basis in words"
const MERGE := "rowed segment merge interim basis in words"
const SPLIT := "rowed segment split trigger interim basis in words"

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func segments() -> Array:
    return [
        {"id": "fortress", "capacity": 2, "parent": ""},
        {"id": "legends", "capacity": 0, "parent": ""},
    ]


func elements() -> Array:
    return [
        {"id": "e1", "segments": []},
        {"id": "e2", "segments": []},
        {"id": "e3", "segments": []},
    ]


func make(owner, rid: String, surface: String,
        kind := "disjoint", segs: Array = [],
        els: Array = [], merge_allowed := false,
        remainder := "held") -> Dictionary:
    if segs.is_empty():
        segs = segments()
    if els.is_empty():
        els = elements()
    return owner.create_record(rid, surface,
        "core state divisions", "world_state",
        "fortresses", segs, els, kind, BOUNDARY,
        ASSIGN, remainder, merge_allowed,
        MERGE if merge_allowed else "none", SPLIT,
        "recorded in partition log, survives save/load",
        ["simulation"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 225, "census 225 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["partitioned_subject",
                "partition_set", "partition_kind",
                "boundary_rule",
                "segment_assignment_rule",
                "remainder_segment_handling",
                "merge_rule", "split_trigger",
                "partition_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.67",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed disjoint control on every surface
    # that rows disjoint; partition only on the
    # rowed boundary rule.
    for i in Owner.SURFACES.size():
        var rid := "ctl%d" % i
        check(make(owner, rid,
            Owner.SURFACES[i])["ok"], "create " + rid)
        check(owner.variant_of(rid) == "unpartitioned",
            "starts unpartitioned")
        check(not owner.assign(rid, "e1", "fortress",
            ASSIGN)["ok"],
            "assign before partition refused")
        check(not owner.partition(rid, "whenever")["ok"],
            "unrowed boundary rule refused")
        var res: Dictionary = owner.partition(rid, BOUNDARY)
        check(res["ok"] and res["variant"] == "disjoint"
            and int(res["segment_count"]) == 2,
            "disjoint control exact")
        check(not owner.partition(rid, BOUNDARY)["ok"],
            "second partition refused")

    # Hazard 1: fortress and legends state kept
    # disjoint; merging them refused, non-disjoint
    # kind on that surface refused at definition.
    check(not owner.merge("ctl4", "fortress",
        "legends", MERGE)["ok"],
        "hazard: legends/fortress merge refused")
    check(owner.variant_of("ctl4") == "disjoint",
        "still disjoint after refused merge")
    check(not make(owner, "hz1",
        "legends_and_fortress_state_records",
        "overlapping")["ok"],
        "hazard: overlapping legends/fortress refused")
    check(not make(owner, "hz1b",
        "legends_and_fortress_state_records",
        "disjoint", [], [], true)["ok"],
        "hazard: merge rowed on disjoint surface refused")
    check(not make(owner, "hz1c", "mode_segments",
        "nested")["ok"],
        "mode segments nested refused")

    # Assignment: rowed rule and rowed partition
    # set only; disjoint element cannot enter a
    # second segment.
    check(not owner.assign("ctl1", "e1", "fortress",
        "whenever")["ok"],
        "unrowed assignment rule refused")
    check(not owner.assign("ctl1", "e1", "nowhere",
        ASSIGN)["ok"],
        "segment outside partition set refused")
    var a1: Dictionary = owner.assign("ctl1", "e1",
        "fortress", ASSIGN)
    check(a1["ok"] and a1["outcome"] == "assigned",
        "assign exact")
    check(not owner.assign("ctl1", "e1", "legends",
        ASSIGN)["ok"],
        "overlapping invented under disjoint refused")
    check(owner.assign("ctl1", "e2", "fortress",
        ASSIGN)["ok"], "second assign fills segment")

    # Hazard 2: past the rowed capacity the element
    # counts as labelled remainder, never presented
    # as unpartitioned.
    var rem: Dictionary = owner.assign("ctl1", "e3",
        "fortress", ASSIGN)
    check(rem["ok"] and rem["variant"] == "remainder"
        and rem["outcome"] == "remainder"
        and (rem["remainder_ids"] as Array) == ["e3"]
        and String(rem["handling"]) == "held",
        "capacity remainder labelled, held")
    check(owner.variant_of("ctl1") == "remainder",
        "remainder distinct from unpartitioned")

    # Collect remainder: unassigned elements held
    # as remainder; none left is its own outcome.
    check(owner.assign("ctl2", "e1", "legends",
        ASSIGN)["ok"], "collect setup assign")
    var col: Dictionary = owner.collect_remainder("ctl2")
    check(col["ok"] and col["variant"] == "remainder"
        and (col["remainder_ids"] as Array).size() == 2,
        "unassigned collected as remainder")
    check(owner.assign("ctl3", "e1", "legends",
        ASSIGN)["ok"], "no-remainder setup 1")
    check(owner.assign("ctl3", "e2", "legends",
        ASSIGN)["ok"], "no-remainder setup 2")
    check(owner.assign("ctl3", "e3", "legends",
        ASSIGN)["ok"], "no-remainder setup 3")
    var none_rem: Dictionary = owner.collect_remainder("ctl3")
    check(none_rem["ok"]
        and none_rem["outcome"] == "no_remainder"
        and owner.variant_of("ctl3") == "disjoint",
        "no remainder keeps disjoint variant")

    # Flat kind partitions as partitioned;
    # overlapping only where rowed; nested child
    # counts toward its parent.
    check(make(owner, "flat1", "session_segments",
        "flat")["ok"], "flat create")
    check(owner.partition("flat1", BOUNDARY)["variant"]
        == "partitioned", "flat partitioned distinct")
    check(make(owner, "over1",
        "world_and_fortress_state_divisions",
        "overlapping")["ok"], "overlapping create")
    check(owner.partition("over1", BOUNDARY)["variant"]
        == "overlapping", "overlapping distinct")
    check(owner.assign("over1", "e1", "fortress",
        ASSIGN)["ok"], "overlap assign 1")
    check(owner.assign("over1", "e1", "legends",
        ASSIGN)["ok"],
        "overlap second segment where rowed")
    var nested_segs := [
        {"id": "world", "capacity": 0, "parent": ""},
        {"id": "fortress", "capacity": 0,
            "parent": "world"},
    ]
    check(make(owner, "nest1",
        "world_and_fortress_state_divisions",
        "nested", nested_segs)["ok"], "nested create")
    check(owner.partition("nest1", BOUNDARY)["variant"]
        == "nested", "nested distinct")
    var na: Dictionary = owner.assign("nest1", "e1",
        "fortress", ASSIGN)
    check(na["ok"]
        and (na["containing"] as Array) == ["world"],
        "nested child counts toward parent")
    check(not make(owner, "badnest",
        "world_and_fortress_state_divisions",
        "disjoint", nested_segs)["ok"],
        "nesting invented under disjoint refused")
    var pre_over := [
        {"id": "e1", "segments": ["fortress", "legends"]},
    ]
    check(not make(owner, "preover",
        "world_and_fortress_state_divisions",
        "disjoint", [], pre_over)["ok"],
        "pre-assigned overlap under disjoint refused")
    var pre_out := [
        {"id": "e1", "segments": ["nowhere"]},
    ]
    check(not make(owner, "preout",
        "world_and_fortress_state_divisions",
        "disjoint", [], pre_out)["ok"],
        "pre-assigned outside partition set refused")

    # Merge only where rowed, on the rowed rule;
    # merged distinct from split. Split only past
    # the rowed trigger; splitting merged restores
    # constituents with elements labelled remainder.
    check(make(owner, "mrg1", "session_segments",
        "flat", [], [], true)["ok"], "merge create")
    check(owner.partition("mrg1", BOUNDARY)["ok"],
        "merge partition")
    check(owner.assign("mrg1", "e1", "fortress",
        ASSIGN)["ok"], "merge assign 1")
    check(owner.assign("mrg1", "e2", "legends",
        ASSIGN)["ok"], "merge assign 2")
    check(not owner.merge("mrg1", "fortress",
        "legends", "whenever")["ok"],
        "unrowed merge rule refused")
    var mg: Dictionary = owner.merge("mrg1",
        "fortress", "legends", MERGE)
    check(mg["ok"] and mg["variant"] == "merged"
        and String(mg["merged_segment"])
            == "fortress+legends",
        "merged exact")
    check(not owner.merge("mrg1", "fortress+legends",
        "fortress+legends", MERGE)["ok"],
        "second merge refused")
    check(not owner.split("mrg1", "fortress+legends",
        [], "whenever")["ok"],
        "unrowed split trigger refused")
    var sp: Dictionary = owner.split("mrg1",
        "fortress+legends", [], SPLIT)
    check(sp["ok"] and sp["variant"] == "split"
        and (sp["remainder_ids"] as Array).size() == 2,
        "split restores constituents, elements remainder")

    # Split an unmerged segment past the trigger,
    # keeping some elements behind.
    check(make(owner, "spl1", "update_phase_segments",
        "flat")["ok"], "split create")
    check(owner.partition("spl1", BOUNDARY)["ok"],
        "split partition")
    check(owner.assign("spl1", "e1", "legends",
        ASSIGN)["ok"], "split assign 1")
    check(owner.assign("spl1", "e2", "legends",
        ASSIGN)["ok"], "split assign 2")
    check(not owner.split("spl1", "legends",
        ["e1", "e2"], SPLIT)["ok"],
        "split moving everything refused")
    check(not owner.split("spl1", "legends",
        ["e3"], SPLIT)["ok"],
        "split moving outside element refused")
    var sp2: Dictionary = owner.split("spl1",
        "legends", ["e2"], SPLIT)
    check(sp2["ok"] and sp2["variant"] == "split",
        "split exact, merged distinct")

    # No-partition explicit, never unpartitioned.
    check(owner.create_record("none1",
        "session_segments", "", "none", "none", [],
        [], "none", "", "", "none", false, "none",
        "", "", ["simulation"], ["save"])["ok"],
        "no-partition create")
    check(owner.variant_of("none1") == "no_partition",
        "no-partition distinct")
    check(not owner.partition("none1", BOUNDARY)["ok"],
        "no-partition cannot partition")
    check(not make(owner, "ctl0", "session_segments")["ok"],
        "duplicate refused")
    check(not make(owner, "bad2", "nowhere")["ok"],
        "unrowed surface refused")

    # Save/load roundtrip preserves variants.
    var saved: Dictionary = owner.serialize()
    var owner2 = Owner.new()
    check(owner2.deserialize(saved)["ok"], "roundtrip ok")
    check(owner2.variant_of("ctl1") == "remainder",
        "remainder preserved")
    check(owner2.variant_of("over1") == "overlapping",
        "overlapping preserved")
    check(owner2.variant_of("nest1") == "nested",
        "nested preserved")
    check(owner2.variant_of("mrg1") == "split",
        "split preserved")
    check(owner2.variant_of("none1") == "no_partition",
        "no-partition preserved")

    # Forged saves refused.
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["ctl1"]["variant"] = "unpartitioned"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged remainder as unpartitioned refused")
    forged = saved.duplicate(true)
    forged["records"]["none1"]["variant"] = "unpartitioned"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged no-partition as unpartitioned refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl3"]["variant"] = "merged"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged merged without constituents refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl3"]["variant"] = "split"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged split without split segment refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl3"]["variant"] = "overlapping"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged overlapping on disjoint kind refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl3"]["elements"][0]["segments"] = \
        ["fortress", "legends"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged overlap invented contrary to rows refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl2"]["remainder_ids"] = []
    check(not Owner.new().deserialize(forged)["ok"],
        "forged remainder without remainder refused")

    print("verify_prompt_1_36_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails,
        " census=", rows.size(),
        " impossible=", impossible,
        " verify=", Owner.VERIFY_ROW,
        " template=", Owner.TEMPLATE_OWNER)
    quit(1 if fails > 0 else 0)
