extends SceneTree

## Prompt 1.27 gate: core granularity forms.
## Self-test only, PARTIAL naming
## VERIFY-63-01-F15-1-27-granularity and 70.58.

const Owner := preload("res://scripts/core_granularity_record.gd")

var _fails := 0


func _check(cond: bool, label: String) -> void:
    if cond:
        print("PASS ", label)
    else:
        _fails += 1
        print("FAIL ", label)


func _make(o, rid: String, surface: String) -> Dictionary:
    return o.create_record(rid, surface, "subject-" + rid,
        "site", "site", "one_site", 1.0, "floor",
        "carried", 3, true, ["inspection", "embark"],
        ["departure", "abandonment"],
        "detail surrendered stated, recoverable only where retained",
        "seeded stable detail, never contradicting coarse",
        "recorded in record, surviving save/load",
        ["observer"], ["save", "load", "transfer"])


func _init() -> void:
    var rows: Array = Owner.census()
    _check(rows.size() == 300,
        "census 300 rows (6 surfaces x 5 transitions x 10 variants)")
    var impossible := 0
    var tuple_ok := true
    for row in rows:
        if row["impossible"]:
            impossible += 1
        for field in ["granular_subject",
                "granularity_level", "unit_of_account",
                "quantisation_rounding",
                "aggregation_threshold",
                "promotion_demotion_trigger",
                "detail_loss", "detail_invention",
                "cross_scale_consistency",
                "granularity_recording",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            if String(row.get(field, "")) == "":
                tuple_ok = false
    _check(impossible == 30,
        "30 impossible rows printed (3 combos x 10 variants)")
    _check(tuple_ok, "full 70.58 tuple on every row")

    var o = Owner.new()
    for surface in Owner.SURFACES:
        var res: Dictionary = _make(o, "r-" + surface, surface)
        _check(res.get("ok", false),
            "undisturbed fine control " + surface)
    _check(not _make(o, "r-main_menu_mode_selection",
        "main_menu_mode_selection").get("ok", true),
        "duplicate id refused")
    _check(not o.create_record("bad1", "unrowed", "s",
        "site", "site", "one_site", 1.0, "floor",
        "carried", 3, true, [], [], "loss", "inv",
        "rec", ["o"], ["save"]).get("ok", true),
        "unrowed surface refused")
    _check(not o.create_record("bad2",
        "world_site_selection_lists", "unknown",
        "site", "site", "one_site", 1.0, "floor",
        "carried", 3, true, [], [], "loss", "inv",
        "rec", ["o"], ["save"]).get("ok", true),
        "unknown subject refused, never shown exact")
    _check(not o.create_record("bad3",
        "world_site_selection_lists", "s", "site",
        "site", "one_site", 0.0, "floor", "carried",
        3, true, [], [], "loss", "inv", "rec",
        ["o"], ["save"]).get("ok", true),
        "non-positive quantum refused")
    _check(not o.create_record("bad4",
        "world_site_selection_lists", "s", "site",
        "site", "one_site", 1.0, "bankers", "carried",
        3, true, [], [], "loss", "inv", "rec",
        ["o"], ["save"]).get("ok", true),
        "unrowed rounding refused")
    _check(not o.create_record("bad5",
        "world_site_selection_lists", "s", "site",
        "site", "one_site", 1.0, "floor", "carried",
        0, true, [], [], "loss", "inv", "rec",
        ["o"], ["save"]).get("ok", true),
        "threshold below one refused")
    _check(not o.create_record("bad6",
        "world_site_selection_lists", "s", "site",
        "site", "one_site", 1.0, "floor", "carried",
        3, true, ["whim"], [], "loss", "inv", "rec",
        ["o"], ["save"]).get("ok", true),
        "unrowed promotion trigger at definition refused")

    var q: Dictionary = o.quantise(
        "r-speed_frame_rate_settings", 2.7)
    _check(q.get("ok", false)
        and is_equal_approx(float(q["value"]), 2.0)
        and is_equal_approx(float(q["remainder"]), 0.7)
        and not q["exact"],
        "quantise floor with carried remainder, not exact")
    _check(o.single_step(
        "r-pause_single_step_controls", 1).get("ok", false),
        "single-step one tick allowed")
    _check(not o.single_step(
        "r-pause_single_step_controls", 5).get("ok", true),
        "hazard: single-step over one tick refused as one step")

    var rid := "r-world_site_selection_lists"
    _check(not o.collapse(rid, ["a", "b"]).get("ok", true),
        "below threshold stays fine")
    _check(o.collapse(rid, ["a", "b", "c"]).get("ok", false)
        and o.state_of(rid) == "coarse",
        "threshold collapse to coarse")
    _check(not o.split_back(rid, 2).get("ok", true),
        "hazard: contained count disagreeing with world row refused")
    var split: Dictionary = o.split_back(rid, 3)
    _check(split.get("ok", false)
        and (split["members"] as Array).size() == 3
        and o.state_of(rid) == "fine",
        "split-back restores fine members")

    _check(not o.promote(rid, "whim", "detail",
        true).get("ok", true),
        "promotion on unrowed trigger refused")
    _check(o.promote(rid, "inspection", "stable-detail",
        true).get("ok", false)
        and o.state_of(rid) == "promoted",
        "rowed promotion with stable detail")
    _check(not o.promote(rid, "embark", "rerolled",
        true).get("ok", true),
        "re-rolled detail contradicting coarse refused")
    _check(not o.demote(rid, "whim", true,
        true).get("ok", true),
        "demotion on unrowed trigger refused")
    var dem: Dictionary = o.demote(rid, "departure",
        true, false)
    _check(dem.get("ok", false)
        and String(dem["state"]) == "lossy"
        and not dem["lossless"],
        "recoverable promised but lost is lossy, never lossless")

    var o2 = Owner.new()
    _check(o2.deserialize(o.serialize()).get("ok", false),
        "save/load roundtrip")
    _check(o2.state_of(rid) == "lossy",
        "roundtrip preserves state")
    var forged: Dictionary = o.serialize()
    forged["records"][rid]["state"] = "coarse"
    forged["records"][rid]["coarse_count"] = 99
    forged["records"][rid]["members"] = ["a"]
    _check(not Owner.new().deserialize(forged).get("ok", true),
        "forged coarse count refused on load")
    var forged2: Dictionary = o.serialize()
    forged2["records"][rid]["quantum"] = 0.0
    _check(not Owner.new().deserialize(forged2).get("ok", true),
        "forged non-positive quantum refused on load")

    print("verify_prompt_1_27_gate %s fails=%d PARTIAL %s template %s" % [
        "PASS" if _fails == 0 else "FAIL", _fails,
        Owner.VERIFY_ROW, Owner.TEMPLATE_OWNER])
    quit(1 if _fails > 0 else 0)
