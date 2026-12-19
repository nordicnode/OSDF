extends SceneTree

## Prompt 1.35 gate: core aggregation forms.
## Self-test only, PARTIAL naming
## VERIFY-71-01-F15-1-35-aggregation and 70.66.

const Owner := preload(
    "res://scripts/core_aggregation_forms_record.gd")
const RULE := "sum included members interim basis in words"

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func members() -> Array:
    return [
        {"id": "a", "value": 40, "group": "food",
            "weight": 1.0, "included": true,
            "adult": true, "contained_in": ""},
        {"id": "b", "value": 35, "group": "food",
            "weight": 1.0, "included": true,
            "adult": true, "contained_in": ""},
        {"id": "c", "value": 20, "group": "drink",
            "weight": 1.0, "included": true,
            "adult": false, "contained_in": ""},
    ]


func make(owner, rid: String, surface: String,
        kind := "sum", mem: Array = [],
        inclusion := "all_members",
        weighting := "unweighted",
        bound := 0, over := "none",
        empty := "explicit_empty_marker",
        rounding_dir := "none",
        rounding_stage := "none",
        disagg := "restore_members",
        survive := true) -> Dictionary:
    if mem.is_empty():
        mem = members()
    return owner.create_record(rid, surface,
        "embark supply total", "point_total",
        "embark_items", mem, kind, RULE,
        "supply category", ["food", "drink", "tools"],
        inclusion, weighting,
        "rowed member weights interim basis in words" \
            if weighting == "rowed_weights" else "",
        empty, bound, over, 0, rounding_dir,
        rounding_stage, disagg, survive,
        "recorded in aggregation log, survives save/load",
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
        for field in ["aggregated_subject", "member_set",
                "aggregation_kind", "grouping_key",
                "inclusion_rule", "weighting",
                "empty_group_handling",
                "overflow_and_rounding_handling",
                "disaggregation_rule",
                "aggregation_recording"]:
            check(String(row[field]) != "",
                "tuple field " + field)
        check(row["verify_row"] == Owner.VERIFY_ROW,
            "verify row named")
        check(row["template_owner"] == "70.66",
            "template cited")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    var owner = Owner.new()
    # Undisturbed aggregated control on every surface.
    for i in Owner.SURFACES.size():
        var rid := "ctl%d" % i
        check(make(owner, rid,
            Owner.SURFACES[i])["ok"], "create " + rid)
        check(owner.variant_of(rid) == "unaggregated",
            "starts unaggregated")
        check(not owner.aggregate(rid, "whenever",
            ["a", "b", "c"])["ok"],
            "unrowed aggregation rule refused")
        check(not owner.aggregate(rid, RULE,
            ["a", "b"])["ok"],
            "total without rowed member set refused")
        var res: Dictionary = owner.aggregate(rid, RULE,
            ["a", "b", "c"])
        check(res["ok"] and res["variant"] == "aggregated"
            and float(res["value"]) == 95.0
            and int(res["included_count"]) == 3,
            "sum control exact")
        check(not owner.aggregate(rid, RULE,
            ["a", "b", "c"])["ok"],
            "second aggregate refused")

    # Hazard 1: container and contents both included.
    var hz1 := members()
    hz1.append({"id": "barrel", "value": 10,
        "group": "food", "weight": 1.0,
        "included": true, "adult": true,
        "contained_in": ""})
    hz1[0]["contained_in"] = "barrel"
    check(not make(owner, "hz1",
        "embark_point_and_supply_totals",
        "sum", hz1)["ok"],
        "container plus contents double-count refused")
    # Contents included, container excluded is fine.
    var ok1 := members()
    ok1.append({"id": "barrel", "value": 10,
        "group": "food", "weight": 1.0,
        "included": false, "adult": true,
        "contained_in": ""})
    ok1[0]["contained_in"] = "barrel"
    check(make(owner, "ok1",
        "embark_point_and_supply_totals",
        "sum", ok1, "included_flag_rowed")["ok"],
        "contents only, container excluded ok")

    # Hazard 2: adults-only average divides by the
    # included adults only, never every citizen.
    var citizens := [
        {"id": "d1", "value": 100, "group": "food",
            "weight": 1.0, "included": true,
            "adult": true, "contained_in": ""},
        {"id": "d2", "value": 50, "group": "food",
            "weight": 1.0, "included": true,
            "adult": true, "contained_in": ""},
        {"id": "kid", "value": 0, "group": "drink",
            "weight": 1.0, "included": false,
            "adult": false, "contained_in": ""},
    ]
    check(make(owner, "avg",
        "fortress_wealth_and_population_summaries",
        "average", citizens, "adults_only")["ok"],
        "adults-only average create")
    var avg: Dictionary = owner.aggregate("avg", RULE,
        ["d1", "d2"])
    check(avg["ok"] and float(avg["value"]) == 75.0
        and int(avg["included_count"]) == 2
        and int(avg["member_count"]) == 3,
        "average over included adults only, not all citizens")
    var bad_avg := citizens.duplicate(true)
    bad_avg[2]["included"] = true
    check(not make(owner, "badavg",
        "fortress_wealth_and_population_summaries",
        "average", bad_avg, "adults_only")["ok"],
        "child included contrary to adults-only refused")

    # Count, maximum, minimum, concatenation kinds.
    check(make(owner, "cnt", "stock_totals",
        "count")["ok"], "count create")
    check(float(owner.aggregate("cnt", RULE,
        ["a", "b", "c"])["value"]) == 3.0, "count exact")
    check(make(owner, "mx", "caravan_value_sums",
        "maximum")["ok"], "maximum create")
    check(float(owner.aggregate("mx", RULE,
        ["a", "b", "c"])["value"]) == 40.0,
        "maximum exact")
    check(make(owner, "mn", "caravan_value_sums",
        "minimum")["ok"], "minimum create")
    check(float(owner.aggregate("mn", RULE,
        ["a", "b", "c"])["value"]) == 20.0,
        "minimum exact")
    var lines := [
        {"id": "s1", "value": 0, "text": "Spring",
            "group": "food", "weight": 1.0,
            "included": true, "adult": true,
            "contained_in": ""},
        {"id": "s2", "value": 0, "text": "has arrived",
            "group": "food", "weight": 1.0,
            "included": true, "adult": true,
            "contained_in": ""},
    ]
    check(make(owner, "cat", "status_readouts",
        "concatenation", lines)["ok"],
        "concatenation create")
    var cat: Dictionary = owner.aggregate("cat", RULE,
        ["s1", "s2"])
    check(cat["ok"]
        and String(cat["text_value"]) == "Spring has arrived",
        "concatenation exact")

    # Grouped with an empty declared group, every
    # empty handling.
    for handling in ["zero", "blank", "omitted",
            "explicit_empty_marker"]:
        var rid: String = "grp_" + handling
        check(make(owner, rid, "stock_totals", "sum", [],
            "all_members", "unweighted", 0, "none",
            handling)["ok"], "group create " + handling)
        check(owner.aggregate(rid, RULE,
            ["a", "b", "c"])["ok"], "group aggregate")
        var g: Dictionary = owner.group(rid)
        check(g["ok"] and g["variant"] == "empty_group"
            and (g["empty_groups"] as Array) == ["tools"]
            and float(g["group_values"]["food"]) == 75.0
            and float(g["group_values"]["drink"]) == 20.0,
            "empty group distinct, groups exact " + handling)
        match handling:
            "zero":
                check(float(g["group_values"]["tools"]) == 0.0,
                    "empty prints zero")
            "blank":
                check(String(g["group_values"]["tools"]) == "",
                    "empty prints blank")
            "omitted":
                check(not g["group_values"].has("tools"),
                    "empty omitted")
            "explicit_empty_marker":
                check(String(g["group_values"]["tools"])
                    == "(empty)", "empty marker explicit")

    # Weighted only where rowed; invented refused.
    var weighted_members := members()
    weighted_members[0]["weight"] = 2.0
    check(not make(owner, "badw", "stock_totals", "sum",
        weighted_members)["ok"],
        "weight on unweighted row refused")
    check(make(owner, "wtd", "stock_totals", "sum",
        weighted_members, "all_members",
        "rowed_weights")["ok"], "weighted create")
    check(owner.aggregate("wtd", RULE,
        ["a", "b", "c"])["ok"], "weighted aggregate")
    check(not owner.apply_weighting("wtd",
        "whenever")["ok"],
        "weighting unrowed basis refused")
    var w: Dictionary = owner.apply_weighting("wtd",
        "rowed member weights interim basis in words")
    check(w["ok"] and w["variant"] == "weighted"
        and float(w["value"]) == 135.0,
        "weighted sum exact")
    check(not owner.apply_weighting("ctl0",
        "rowed member weights interim basis in words")["ok"],
        "invented weighting refused")

    # Overflow handlings, distinct from rounded.
    for handling in ["saturate", "wrap", "truncate",
            "refuse"]:
        var rid: String = "over_" + handling
        check(make(owner, rid, "caravan_value_sums",
            "sum", [], "all_members", "unweighted",
            50, handling)["ok"],
            "overflow create " + handling)
        var res: Dictionary = owner.aggregate(rid, RULE,
            ["a", "b", "c"])
        if handling == "refuse":
            check(not res["ok"]
                and owner.variant_of(rid) == "unaggregated",
                "overflow refused as rowed")
        else:
            check(res["ok"]
                and res["variant"] == "overflowed",
                "overflowed distinct " + handling)
            check(not owner.apply_rounding(rid)["ok"],
                "overflowed never rounded " + handling)
    var sat: Dictionary = owner.serialize()["records"]["over_saturate"]
    check(float(sat["value"]) == 50.0,
        "saturate clamps at bound")

    # Rounding at rowed direction/stage; invented
    # rounding refused.
    check(make(owner, "rnd", "status_readouts",
        "average", citizens, "adults_only",
        "unweighted", 0, "none",
        "explicit_empty_marker", "floor",
        "presentation_only")["ok"], "rounding create")
    check(owner.aggregate("rnd", RULE,
        ["d1", "d2"])["ok"], "rounding aggregate")
    var rnd: Dictionary = owner.apply_rounding("rnd")
    check(rnd["ok"] and rnd["variant"] == "rounded"
        and float(rnd["value"]) == 75.0
        and String(rnd["stage"]) == "presentation_only",
        "rounded at presentation stage")
    check(not owner.apply_rounding("ctl1")["ok"],
        "invented rounding refused")

    # Disaggregation restores members; lossy states
    # the loss.
    var dis: Dictionary = owner.disaggregate("ctl2")
    check(dis["ok"] and dis["variant"] == "disaggregated"
        and (dis["members"] as Array).size() == 3
        and String(dis["lost"]) == "",
        "disaggregate restores members")
    check(make(owner, "lossy", "stock_totals", "sum", [],
        "all_members", "unweighted", 0, "none",
        "explicit_empty_marker", "none", "none",
        "lossy_no_restore", false)["ok"],
        "lossy create")
    check(owner.aggregate("lossy", RULE,
        ["a", "b", "c"])["ok"], "lossy aggregate")
    var lossy: Dictionary = owner.disaggregate("lossy")
    check(lossy["ok"]
        and (lossy["members"] as Array).is_empty()
        and String(lossy["lost"]).length() > 20,
        "lossy disaggregation states loss")
    check(not owner.disaggregate("over_refuse")["ok"],
        "unaggregated cannot disaggregate")

    # No-aggregation explicit, never unaggregated.
    check(owner.create_record("none1", "status_readouts",
        "", "none", "none", [], "none", "", "", [],
        "none", "none", "", "none", 0, "none", 0,
        "none", "none", "none", false, "",
        ["simulation"], ["save"])["ok"],
        "no-aggregation create")
    check(owner.variant_of("none1") == "no_aggregation",
        "no-aggregation distinct")
    check(not owner.aggregate("none1", RULE, [])["ok"],
        "no-aggregation cannot aggregate")
    check(not make(owner, "ctl0", "stock_totals")["ok"],
        "duplicate refused")
    check(not make(owner, "bad2", "nowhere")["ok"],
        "unrowed surface refused")

    # Save/load roundtrip preserves variants.
    var saved: Dictionary = owner.serialize()
    var owner2 = Owner.new()
    check(owner2.deserialize(saved)["ok"], "roundtrip ok")
    check(owner2.variant_of("avg") == "aggregated",
        "aggregated preserved")
    check(owner2.variant_of("grp_zero") == "empty_group",
        "empty-group preserved")
    check(owner2.variant_of("over_saturate")
        == "overflowed", "overflowed preserved")
    check(owner2.variant_of("none1") == "no_aggregation",
        "no-aggregation preserved")

    # Forged saves refused.
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["grp_zero"]["empty_groups"] = []
    check(not Owner.new().deserialize(forged)["ok"],
        "forged empty-group without empty group refused")
    forged = saved.duplicate(true)
    forged["records"]["none1"]["variant"] = "unaggregated"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged no-aggregation as unaggregated refused")
    forged = saved.duplicate(true)
    forged["records"]["ctl3"]["variant"] = "weighted"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged weighted unweighted refused")
    forged = saved.duplicate(true)
    forged["records"]["over_saturate"]["variant"] = "rounded"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged overflowed as rounded refused")
    forged = saved.duplicate(true)
    forged["records"]["avg"]["variant"] = "unaggregated"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged aggregated as unaggregated refused")

    print("verify_prompt_1_35_gate ",
        "PASS PARTIAL" if fails == 0 else "FAIL",
        " fails=", fails,
        " census=", rows.size(),
        " impossible=", impossible,
        " verify=", Owner.VERIFY_ROW,
        " template=", Owner.TEMPLATE_OWNER)
    quit(1 if fails > 0 else 0)
