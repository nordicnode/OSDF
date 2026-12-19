extends SceneTree

## Prompt 1.34 gate: core allocation forms.
## Self-test only, PARTIAL naming
## VERIFY-70-01-F15-1-34-allocation and 70.65.

const Owner := preload(
    "res://scripts/core_allocation_record.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        kind := "shared", rule := "quota_exact",
        total := 100,
        quotas := {"a": 40, "b": 35, "c": 20},
        over := "refused",
        remainder := "held") -> Dictionary:
    return owner.create_record(rid, surface,
        "embark provision points", "embark_provision",
        "embark_party", ["a", "b", "c"], kind, total,
        quotas, rule,
        "a" if kind == "exclusive" else "",
        1 if kind == "rotating" else 0,
        "season turns interim basis in words" \
            if kind == "rotating" else "",
        "largest_fractional_remainder" \
            if kind == "proportional" else "none",
        "seasonal rollover interim basis in words",
        remainder, over,
        "recorded in allocation log, survives save/load",
        ["simulation"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 270, "census 270 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_proof"]).length() > 20,
                "impossible proof printed")
        variants[row["variant"]] = true
        for field in ["allocated_subject",
                "recipient_pool", "allocation_kind",
                "share_or_quota", "allocation_rule",
                "reallocation_trigger",
                "unallocated_remainder_handling",
                "over_allocation_handling",
                "allocation_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.65",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed allocated control on every surface:
    # shared quota_exact, remainder recorded.
    for i in Owner.SURFACES.size():
        var rid := "ctl%d" % i
        check(make(owner, rid,
            Owner.SURFACES[i])["ok"], "create " + rid)
        check(owner.variant_of(rid) == "unallocated",
            "starts unallocated")
        var res: Dictionary = owner.allocate(rid)
        check(res["ok"] and res["variant"] == "shared",
            "shared control")
        check(int(res["shares"]["a"]) == 40
            and int(res["shares"]["b"]) == 35
            and int(res["shares"]["c"]) == 20,
            "quota shares exact")
        check(int(res["remainder"]) == 5,
            "remainder recorded, not stranded")
        check(not owner.allocate(rid)["ok"],
            "second allocate refused")

    # Hazard 1: whole provision to first recipient
    # over a multi-recipient pool refused; remainder
    # handling none (stranded unrecorded) refused.
    check(not make(owner, "hz1", "embark_provisioning",
        "shared", "first_recipient_only")["ok"],
        "first-recipient hazard refused")
    check(not make(owner, "hz2", "embark_provisioning",
        "shared", "quota_exact", 100,
        {"a": 40, "b": 35, "c": 20},
        "refused", "none")["ok"],
        "stranded-unrecorded remainder refused")
    # Unrowed rule, missing quota, duplicate,
    # unrowed surface refused.
    check(not make(owner, "bad1", "embark_provisioning",
        "shared", "arrival_accident")["ok"],
        "unrowed allocation rule refused")
    check(not make(owner, "bad2", "embark_provisioning",
        "shared", "quota_exact", 100,
        {"a": 40, "b": 35})["ok"],
        "recipient without rowed quota refused")
    check(not make(owner, "ctl0",
        "embark_provisioning")["ok"], "duplicate refused")
    check(not make(owner, "bad3", "nowhere")["ok"],
        "unrowed surface refused")
    check(not owner.request_share("ctl0", "stranger", 1)["ok"],
        "share without rowed quota refused")
    check(owner.request_share("ctl0", "a", 40)["ok"],
        "share within quota ok")
    check(not owner.request_share("ctl0", "a", 41)["ok"],
        "share beyond quota refused")

    # Exclusive designated.
    check(make(owner, "exc", "embark_provisioning",
        "exclusive", "exclusive_designated")["ok"],
        "exclusive create")
    var exc: Dictionary = owner.allocate("exc")
    check(exc["ok"] and int(exc["shares"]["a"]) == 100
        and int(exc["shares"]["b"]) == 0,
        "exclusive designated holds all, recorded")

    # Proportional with largest fractional remainder:
    # weights 1/1/1 of 100 -> 34/33/33, remainder 0.
    check(make(owner, "prop", "seasonal_and_yearly_rollover",
        "proportional", "proportional_to_quota", 100,
        {"a": 1, "b": 1, "c": 1})["ok"],
        "proportional create")
    var prop: Dictionary = owner.allocate("prop")
    check(prop["ok"] and int(prop["shares"]["a"]) == 34
        and int(prop["shares"]["b"]) == 33
        and int(prop["shares"]["c"]) == 33
        and int(prop["remainder"]) == 0,
        "proportional rounding conserves total")

    # Equal share remainder variant.
    check(make(owner, "eq", "global_counter_and_calendar_advance",
        "shared", "equal_share", 100,
        {"a": 0, "b": 0, "c": 0})["ok"], "equal create")
    var eq: Dictionary = owner.allocate("eq")
    check(eq["ok"] and int(eq["shares"]["a"]) == 33
        and int(eq["remainder"]) == 1,
        "equal share remainder recorded")

    # Rotating: turn advances only on rowed trigger;
    # invented rotation on shared refused.
    check(make(owner, "rot", "seasonal_and_yearly_rollover",
        "rotating", "rotating_turn")["ok"],
        "rotating create")
    check(owner.allocate("rot")["ok"], "rotating allocate")
    check(not owner.rotate("rot", "whenever")["ok"],
        "rotation unrowed trigger refused")
    var rot: Dictionary = owner.rotate("rot",
        "season turns interim basis in words")
    check(rot["ok"] and rot["variant"] == "rotated"
        and rot["active_recipient"] == "b",
        "rotated to next recipient")
    check(not owner.rotate("ctl0",
        "season turns interim basis in words")["ok"],
        "invented rotation refused")

    # Hazard 2: reallocation unrowed trigger refused;
    # rowed trigger releases old before new counts.
    check(not owner.reallocate("ctl0", "a", "b", 10,
        "whenever")["ok"],
        "reallocation unrowed trigger refused")
    var re: Dictionary = owner.reallocate("ctl0",
        "a", "b", 10,
        "seasonal rollover interim basis in words")
    check(re["ok"] and re["variant"] == "reallocated"
        and int(re["allocated_before"]) == 95
        and int(re["allocated_mid_release"]) == 85
        and int(re["allocated_after"]) == 95,
        "old quota released before new counts, conserved")
    check(not owner.reallocate("ctl0", "a", "b", 999,
        "seasonal rollover interim basis in words")["ok"],
        "reallocation beyond held share refused")

    # Over-allocation handlings.
    check(make(owner, "over_ref",
        "embark_provisioning", "shared", "quota_exact",
        50, {"a": 40, "b": 35, "c": 20},
        "refused")["ok"], "over refused create")
    check(not owner.allocate("over_ref")["ok"],
        "over-allocation refused as rowed")
    check(owner.variant_of("over_ref") == "unallocated",
        "refused over-allocation stays unallocated")
    for handling in ["queued", "scaled_back",
            "withdrawn_excess", "allowed_past_bound"]:
        var rid: String = "over_" + handling
        check(make(owner, rid, "embark_provisioning",
            "shared", "quota_exact", 50,
            {"a": 40, "b": 35, "c": 20},
            handling)["ok"], "over create " + handling)
        var res: Dictionary = owner.allocate(rid)
        check(res["ok"]
            and res["variant"] == "over_allocated"
            and int(res["excess"]) == 45,
            "over-allocated distinct from shared " + handling)
    var queued: Dictionary = owner.serialize()["records"]["over_queued"]
    check(int(queued["queued_excess"]) == 45,
        "queued excess recorded")

    # Withdrawn: released to remainder pool.
    var wd: Dictionary = owner.withdraw("ctl1", "c",
        "recipient c", "remainder_pool")
    check(wd["ok"] and wd["variant"] == "withdrawn"
        and int(wd["released"]) == 20
        and int(wd["remainder"]) == 25,
        "withdrawn releases to remainder pool")
    check(not owner.withdraw("ctl1", "stranger",
        "x", "remainder_pool")["ok"],
        "withdrawal without share refused")
    check(not owner.withdraw("ctl1", "b", "", "")["ok"],
        "withdrawal without who/destination refused")

    # No-allocation explicit, never unallocated.
    check(owner.create_record("none1", "save_and_load",
        "", "none", "none", [], "none", 0, {},
        "none", "", 0, "", "none", "", "none",
        "none", "", ["simulation"], ["save"])["ok"],
        "no-allocation create")
    check(owner.variant_of("none1") == "no_allocation",
        "no-allocation distinct")
    check(not owner.allocate("none1")["ok"],
        "no-allocation cannot allocate")
    check(not owner.create_record("none2", "save_and_load",
        "subject", "embark_provision", "embark_party",
        ["a"], "none", 0, {}, "none", "", 0, "",
        "none", "", "none", "none", "",
        ["simulation"], ["save"])["ok"],
        "no-allocation carrying subject refused")

    # Save/load roundtrip preserves variants.
    var saved: Dictionary = owner.serialize()
    var owner2 = Owner.new()
    check(owner2.deserialize(saved)["ok"], "roundtrip ok")
    check(owner2.variant_of("ctl0") == "reallocated",
        "reallocated preserved")
    check(owner2.variant_of("none1") == "no_allocation",
        "no-allocation preserved")
    check(owner2.variant_of("over_queued")
        == "over_allocated", "over-allocated preserved")

    # Forged saves refused.
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["ctl2"]["variant"] = "unallocated"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged remainder as unallocated refused")
    forged = saved.duplicate(true)
    forged["records"]["over_allowed_past_bound"]["variant"] \
        = "shared"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged over-allocated as shared refused")
    forged = saved.duplicate(true)
    forged["records"]["none1"]["variant"] = "unallocated"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged no-allocation as unallocated refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl1"]["shares"]["c"] = 20
    check(not Owner.new().deserialize(forged)["ok"],
        "forged withdrawn still holding refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl2"]["variant"] = "rotated"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged rotated non-rotating refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl2"]["remainder"] = 99
    check(not Owner.new().deserialize(forged)["ok"],
        "forged non-conserving remainder refused")

    print("verify_prompt_1_34_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails,
        " census=", rows.size(),
        " impossible=", impossible,
        " verify=", Owner.VERIFY_ROW,
        " template=", Owner.TEMPLATE_OWNER)
    quit(1 if fails > 0 else 0)
