extends SceneTree

## Prompt 1.54 gate: core reciprocity forms.
## Self-test only, PARTIAL naming
## VERIFY-90-01-F15-1-54-reciprocity and 70.85.

const Owner := preload(
    "res://scripts/core_reciprocity_record.gd")
const PART := "rowed counterpart"
const TRIG := "rowed reciprocal trigger interim basis in words"
const TIMING := "rowed return timing interim basis in words"
const SURFACES := ["title_main_menu_rows",
    "embark_site_selection_lists",
    "mode_selection_prompts", "save_load_lists",
    "quit_abandon_confirmations"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL ", label)


func make(owner, id: String, surface: String,
        kind: String = "full", amount: int = 100,
        tolerance: int = 0,
        handling: String = "held") -> Dictionary:
    return owner.define_record(id, surface,
        "rowed subject", PART, TRIG, kind, amount,
        TIMING, tolerance, "rowed display rule",
        "rowed recording", handling)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 135, "census 135")
    var impossible := 0
    for row in rows:
        if row["impossible"]:
            impossible += 1
            check(String(row["impossible_reason"]) != "",
                "impossible reason printed")
        for field in ["reciprocated_subject",
                "counterpart", "reciprocal_trigger",
                "return_kind", "return_amount_or_value",
                "return_timing", "imbalance_tolerance",
                "reciprocity_display_rule",
                "reciprocity_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
    check(impossible == 18, "18 impossible")
    print("census rows=135 impossible=18")

    # Unreciprocated control + full flow every surface.
    for surface in SURFACES:
        var o = Owner.new()
        check(make(o, "a", surface)["ok"],
            "define " + surface)
        check(o.state_of("a") == "unreciprocated",
            "unreciprocated control " + surface)
        check(o.offer("a", PART, TRIG)["ok"],
            "offer " + surface)
        check(o.state_of("a") == "offered",
            "offered distinct " + surface)
        check(o.accept("a", PART, TRIG)["ok"],
            "accept " + surface)
        check(o.state_of("a") == "accepted",
            "accepted apart from reciprocated")
        var g: Dictionary = o.return_case(
            "a", PART, TRIG, 100)
        if surface == "quit_abandon_confirmations":
            check(not g["ok"],
                "quit/abandon reciprocity refused")
        else:
            check(g["ok"], "return full " + surface)
            check(o.state_of("a") == "reciprocated",
                "reciprocated apart from accepted")
            check(o.shortfall_of("a") == 0,
                "shortfall zero")

    # Unrowed counterpart/trigger/amount refusals.
    var o2 = Owner.new()
    make(o2, "b", "mode_selection_prompts",
        "full", 100, 10)
    check(not o2.offer("b", "invented", TRIG)["ok"],
        "unrowed counterpart offer refused")
    check(not o2.offer("b", PART, "invented")["ok"],
        "unrowed trigger offer refused")
    o2.offer("b", PART, TRIG)
    check(not o2.accept("b", "invented", TRIG)["ok"],
        "unrowed counterpart accept refused")
    check(not o2.accept("b", PART, "invented")["ok"],
        "beyond unrowed trigger accept refused")
    o2.accept("b", PART, TRIG)
    check(not o2.return_case("b", "invented", TRIG,
        100)["ok"], "unrowed counterpart return refused")
    check(not o2.return_case("b", PART, "invented",
        100)["ok"], "beyond unrowed trigger return refused")
    check(not o2.return_case("b", PART, TRIG, 101)["ok"],
        "return amount invented contrary refused")
    check(not o2.return_case("b", PART, TRIG, 0)["ok"],
        "zero return refused")

    # Imbalanced, shortfall, hazard 1, then settle.
    check(o2.return_case("b", PART, TRIG, 60)["ok"],
        "partial return exact")
    check(o2.state_of("b") == "imbalanced",
        "imbalanced apart from deferred/reciprocated")
    check(o2.shortfall_of("b") == 40,
        "imbalanced shortfall stated")
    check(not o2.display("b", "reciprocated")["ok"],
        "settled return over imbalanced refused")
    check(not o2.display("b", "deferred")["ok"],
        "imbalanced as merely deferred refused")
    check(not o2.display("b", "accepted")["ok"],
        "accepted over imbalanced refused")
    check(o2.display("b", "imbalanced")["ok"],
        "imbalanced display exact")
    make(o2, "c", "mode_selection_prompts")
    o2.offer("c", PART, TRIG)
    o2.accept("c", PART, TRIG)
    o2.return_case("c", PART, TRIG, 100)
    check(not o2.display("c", "reciprocated", "b")["ok"],
        "silently shared return refused")
    check(o2.return_case("b", PART, TRIG, 30)["ok"],
        "top-up within tolerance")
    check(o2.state_of("b") == "reciprocated",
        "settled within rowed tolerance")
    check(o2.shortfall_of("b") == 10,
        "tolerated shortfall stated")
    var o3 = Owner.new()
    make(o3, "m1", "save_load_lists", "shared", 50, 0,
        "merged")
    make(o3, "m2", "save_load_lists", "shared", 50, 0,
        "merged")
    o3.offer("m1", PART, TRIG)
    o3.accept("m1", PART, TRIG)
    o3.return_case("m1", PART, TRIG, 50)
    check(o3.display("m1", "reciprocated", "m2")["ok"],
        "merged shared acceptance exact")

    # Deferred distinct; return from deferred.
    var od = Owner.new()
    make(od, "d", "embark_site_selection_lists")
    od.offer("d", PART, TRIG)
    od.accept("d", PART, TRIG)
    check(not od.defer("d", "invented")["ok"],
        "unrowed timing defer refused")
    check(od.defer("d", TIMING)["ok"], "defer")
    check(od.state_of("d") == "deferred",
        "deferred apart from imbalanced")
    check(not od.display("d", "imbalanced")["ok"],
        "deferred as imbalanced refused")
    check(od.return_case("d", PART, TRIG, 100)["ok"],
        "return from deferred")
    check(od.state_of("d") == "reciprocated",
        "deferred settled exact")

    # Refused, re-examination, hazard 2 display.
    var o4 = Owner.new()
    make(o4, "r", "embark_site_selection_lists")
    o4.offer("r", PART, TRIG)
    check(o4.refuse("r", PART)["ok"], "refuse")
    check(o4.state_of("r") == "refused",
        "refused apart from no-reciprocity")
    check(not o4.display("r", "no_reciprocity")["ok"],
        "refused as no-reciprocity refused")
    check(not o4.display("r", "unreciprocated")["ok"],
        "refused as never-offered refused")
    check(o4.offer("r", PART, TRIG)["ok"],
        "refused re-examined")

    # Waived + all seven handlings at refusal/waiver.
    for handling in ["held", "re_examined",
            "prioritised", "divided", "merged",
            "released", "left_unreciprocated"]:
        var oh = Owner.new()
        make(oh, "h", "save_load_lists",
            "scaled", 40, 0, handling)
        oh.offer("h", PART, TRIG)
        oh.accept("h", PART, TRIG)
        check(oh.waive("h", PART)["ok"],
            "waive handling " + handling)
        check(oh.state_of("h") == "waived",
            "waived apart from refused/no-reciprocity")
        var oh2 = Owner.new()
        make(oh2, "h", "save_load_lists",
            "scaled", 40, 0, handling)
        oh2.offer("h", PART, TRIG)
        check(oh2.refuse("h", PART)["ok"],
            "refuse handling " + handling)

    # Kind amount / tolerance bounds.
    var o5 = Owner.new()
    check(not make(o5, "k1", "mode_selection_prompts",
        "full", 99)["ok"], "full 99 refused")
    check(not make(o5, "k2", "mode_selection_prompts",
        "scaled", 100)["ok"], "scaled 100 refused")
    check(make(o5, "k3", "mode_selection_prompts",
        "conditional", 100)["ok"], "conditional 100")
    check(not make(o5, "k4", "mode_selection_prompts",
        "invented", 10)["ok"], "invented kind refused")
    check(not make(o5, "k5", "invented_surface")["ok"],
        "unrowed surface refused")
    check(not make(o5, "k3", "mode_selection_prompts")["ok"],
        "duplicate refused")
    check(not make(o5, "k6", "mode_selection_prompts",
        "scaled", 40, 40)["ok"],
        "tolerance covering amount refused")
    check(not make(o5, "k7", "mode_selection_prompts",
        "scaled", 40, -1)["ok"],
        "negative tolerance refused")

    # Title imbalance refused; no-reciprocity explicit.
    var o6 = Owner.new()
    make(o6, "t", "title_main_menu_rows")
    o6.offer("t", PART, TRIG)
    o6.accept("t", PART, TRIG)
    check(not o6.return_case("t", PART, TRIG, 60)["ok"],
        "title imbalance refused")
    check(o6.state_of("t") == "accepted",
        "title partial return rolled back")
    check(o6.return_case("t", PART, TRIG, 100)["ok"],
        "title full return exact")
    check(o6.define_record("n", "save_load_lists",
        "", "", "", "none", 0, "", 0, "", "",
        "none")["ok"], "no-reciprocity define")
    check(o6.state_of("n") == "no_reciprocity",
        "no-reciprocity explicit, not unreciprocated")
    check(not o6.display("n", "unreciprocated")["ok"],
        "no-reciprocity collapsed refused")

    # Roundtrip + forged saves.
    var o7src = Owner.new()
    make(o7src, "b", "mode_selection_prompts",
        "full", 100, 10)
    o7src.offer("b", PART, TRIG)
    o7src.accept("b", PART, TRIG)
    o7src.return_case("b", PART, TRIG, 60)
    var saved: Dictionary = o7src.serialize()
    var o7 = Owner.new()
    check(o7.deserialize(saved)["ok"], "roundtrip")
    check(o7.state_of("b") == "imbalanced",
        "roundtrip preserves imbalanced")
    var forged: Dictionary = saved.duplicate(true)
    forged["records"]["b"]["state"] = "reciprocated"
    forged["records"]["b"]["history"] = [
        "unreciprocated", "offered", "accepted",
        "reciprocated"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged imbalanced-as-settled refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["state"] = "deferred"
    forged["records"]["b"]["history"] = ["deferred"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged imbalanced-as-deferred refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["returned"] = 500
    check(not Owner.new().deserialize(forged)["ok"],
        "forged invented return amount refused")
    var o8 = Owner.new()
    make(o8, "r", "mode_selection_prompts")
    o8.offer("r", PART, TRIG)
    o8.refuse("r", PART)
    forged = o8.serialize()
    forged["records"]["r"]["state"] = "no_reciprocity"
    forged["records"]["r"]["kind"] = "none"
    forged["records"]["r"]["amount"] = 0
    forged["records"]["r"]["history"] = [
        "unreciprocated", "offered", "refused",
        "no_reciprocity"]
    check(not Owner.new().deserialize(forged)["ok"],
        "forged refused-as-no-reciprocity refused")
    forged = saved.duplicate(true)
    forged["records"]["b"]["surface"] = \
        "title_main_menu_rows"
    check(not Owner.new().deserialize(forged)["ok"],
        "forged title imbalance refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_54_gate fails=0")
    else:
        print("FAIL verify_prompt_1_54_gate fails=", fails)
    quit(1 if fails > 0 else 0)
