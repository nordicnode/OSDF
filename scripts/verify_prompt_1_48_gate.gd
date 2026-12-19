extends SceneTree

## Prompt 1.48 gate: core attestation forms.
## Self-test only, PARTIAL naming
## VERIFY-84-01-F15-1-48-attestation and 70.79.

const Owner := preload(
    "res://scripts/core_attestation_record.gd")
const EVIDENCE := "rowed evidence basis interim basis in words"
const VERIFICATION := "rowed verification method interim basis in words"
const REVOCATION := "rowed revocation trigger interim basis in words"
const EXPIRY := "rowed expiry trigger interim basis in words"
const DISPLAY := "rowed display rule interim basis in words"
const SUBJECT_KINDS := {
    "core_state_lists": "core_state_entry",
    "mode_transitions": "mode_action",
    "entity_item_totals": "entity_entry",
    "calendar_season_totals": "calendar_entry",
    "pause_speed_states": "standing_core_list",
    "save_totals": "standing_core_list",
}
const ATTESTORS := {
    "core_state_lists": "core_definition",
    "mode_transitions": "mode_state",
    "entity_item_totals": "core_definition",
    "calendar_season_totals": "calendar_state",
    "pause_speed_states": "core_definition",
    "save_totals": "save_category",
}
const SURFACES := ["core_state_lists",
    "mode_transitions", "entity_item_totals",
    "calendar_season_totals",
    "pause_speed_states", "save_totals"]

var fails := 0


func check(cond: bool, label: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", label)


func make(owner, rid: String, surface: String,
        handling := "held",
        kind := "certified",
        evidence_percent := 100,
        unattested_rowed := true,
        entries: Array = []) -> Dictionary:
    var revocation := REVOCATION
    if surface == "calendar_season_totals":
        revocation = "none"
    var expiry := "none"
    if kind == "temporary":
        expiry = EXPIRY
    return owner.create_record(rid, surface,
        "core case",
        String(SUBJECT_KINDS.get(surface,
            "core_state_entry")),
        String(ATTESTORS.get(surface,
            "core_definition")),
        kind, EVIDENCE, evidence_percent,
        VERIFICATION, handling, revocation,
        expiry, DISPLAY,
        "recorded in attestation log, survives save/load",
        unattested_rowed, ["player"],
        ["save", "load", "transfer"], entries)


func attest_ok(owner, rid: String,
        attestor: String,
        evidence_percent := 100,
        handling := "held") -> Dictionary:
    var begun: Dictionary = owner.begin_attestation(
        rid, attestor, EVIDENCE,
        evidence_percent, handling)
    if not begun["ok"]:
        return begun
    return owner.complete_attestation(rid)


func _init() -> void:
    var rows: Array = Owner.census()
    check(rows.size() == 162, "census 162 rows")
    var impossible := 0
    var variants := {}
    for row in rows:
        if row["impossible"]:
            impossible += 1
        variants[row["variant"]] = true
        for field in ["attested_subject", "attestor",
                "attestation_kind", "evidence_basis",
                "verification_method",
                "expiry_or_revocation_trigger",
                "dispute_handling",
                "attestation_display_rule",
                "attestation_recording"]:
            check(String(row[field]) != "",
                "tuple field stated " + field)
        check(row["verify_row"]
            == "VERIFY-84-01-F15-1-48-attestation",
            "verify row named")
        check(row["template_owner"] == "70.79",
            "template named")
    check(impossible == 18, "18 impossible rows")
    check(variants.size() == 9, "nine variants distinct")

    # Unattested control and full attestation on
    # every surface; pause/speed attestation
    # refused.
    for surface in SURFACES:
        var o = Owner.new()
        var made: Dictionary = make(o, "c", surface)
        check(made["ok"]
            and o.present("c") == "unattested",
            "unattested control " + surface)
        var attestor := String(ATTESTORS[surface])
        if surface == "pause_speed_states":
            check(not attest_ok(o, "c",
                attestor)["ok"],
                "attested pause/speed refused")
            check(o.present("c") == "unattested",
                "pause/speed stays unattested")
        else:
            check(attest_ok(o, "c", attestor)["ok"]
                and o.present("c") == "attested",
                "attested exact " + surface)
            check(o.verify_attestation("c",
                VERIFICATION)["ok"]
                and o.present("c") == "verified",
                "verified exact " + surface)

    # Unrowed attestor, evidence beyond rowed
    # basis, invented dispute handling refused.
    var o1 = Owner.new()
    make(o1, "a", "core_state_lists")
    check(not o1.begin_attestation("a",
        "mode_state", EVIDENCE, 100,
        "held")["ok"],
        "unrowed attestor refused")
    check(not o1.begin_attestation("a",
        "core_definition", EVIDENCE, 101,
        "held")["ok"],
        "evidence beyond rowed basis refused")
    check(not o1.begin_attestation("a",
        "core_definition",
        "invented evidence basis", 100,
        "held")["ok"],
        "unrowed evidence basis refused")
    check(not o1.begin_attestation("a",
        "core_definition", EVIDENCE, 100,
        "released")["ok"],
        "dispute handling invented contrary refused")
    check(o1.present("a") == "unattested",
        "refusals leave case unattested")

    # Verified strictly apart from merely attested;
    # unrowed verification method refused.
    var o2 = Owner.new()
    make(o2, "v", "core_state_lists")
    check(not o2.verify_attestation("v",
        VERIFICATION)["ok"],
        "unattested never presented verified")
    check(o2.begin_attestation("v",
        "core_definition", EVIDENCE, 100,
        "held")["ok"]
        and o2.present("v") == "attesting",
        "attesting exact")
    check(not o2.verify_attestation("v",
        VERIFICATION)["ok"],
        "attesting never presented verified")
    check(o2.complete_attestation("v")["ok"]
        and o2.present("v") == "attested",
        "attested apart from verified")
    check(not o2.verify_attestation("v",
        "invented verification method")["ok"],
        "unrowed verification method refused")
    check(o2.verify_attestation("v",
        VERIFICATION)["ok"]
        and o2.present("v") == "verified",
        "verified exact")

    # All six dispute handlings; settle outcomes.
    for handling in ["held", "suspended",
            "re_verified", "merged", "released",
            "left_unattested"]:
        var o = Owner.new()
        make(o, "d", "core_state_lists", handling)
        attest_ok(o, "d", "core_definition",
            100, handling)
        o.verify_attestation("d", VERIFICATION)
        check(not o.dispute_attestation("d",
            "held" if handling != "held"
            else "released")["ok"],
            "dispute handling invented refused "
            + handling)
        var disputed: Dictionary = \
            o.dispute_attestation("d", handling)
        check(disputed["ok"]
            and o.present("d") == "disputed"
            and disputed["outcome"] == handling,
            "disputed exact " + handling)
        var settled: Dictionary = o.settle_dispute(
            "d", VERIFICATION)
        var expected := "attested"
        if handling == "left_unattested":
            expected = "unattested"
        elif handling == "re_verified":
            expected = "verified"
        check(settled["ok"]
            and o.present("d") == expected,
            "dispute settled " + handling)

    # Partial/corroborated/witnessed kinds and
    # evidence bounds.
    var o3 = Owner.new()
    check(make(o3, "p", "core_state_lists",
        "held", "partial", 50)["ok"],
        "partial kind exact")
    check(attest_ok(o3, "p", "core_definition",
        50)["ok"], "partial attested")
    check(not make(Owner.new(), "x",
        "core_state_lists", "held",
        "certified", 99)["ok"],
        "certified without full evidence refused")
    check(not make(Owner.new(), "x",
        "core_state_lists", "held",
        "partial", 100)["ok"],
        "partial at full evidence refused")
    check(not make(Owner.new(), "x",
        "core_state_lists", "none")["ok"],
        "no dispute handling refused")

    # Temporary expiry apart from revoked.
    var o4 = Owner.new()
    make(o4, "t", "core_state_lists", "held",
        "temporary", 80)
    attest_ok(o4, "t", "core_definition", 80)
    check(not o4.expire_attestation("t",
        "invented expiry trigger")["ok"],
        "unrowed expiry trigger refused")
    check(o4.expire_attestation("t", EXPIRY)["ok"]
        and o4.present("t") == "expired",
        "expired exact")
    check(not o4.begin_revocation("t",
        REVOCATION)["ok"],
        "expired never revoking")

    # Revocation through revoking to revoked,
    # with and without a rowed unattested state;
    # calendar revocation refused.
    for rowed in [true, false]:
        var o = Owner.new()
        make(o, "r", "core_state_lists", "held",
            "certified", 100, rowed)
        attest_ok(o, "r", "core_definition")
        o.verify_attestation("r", VERIFICATION)
        check(not o.begin_revocation("r",
            "invented revocation trigger")["ok"],
            "unrowed revocation trigger refused")
        check(o.begin_revocation("r",
            REVOCATION)["ok"]
            and o.present("r") == "revoking",
            "revoking exact")
        check(not o.verify_attestation("r",
            VERIFICATION)["ok"],
            "revoking never verified")
        check(o.complete_revocation("r")["ok"]
            and o.present("r") == "revoked",
            "revoked exact, never no-attestation")
    var o5 = Owner.new()
    make(o5, "cal", "calendar_season_totals")
    attest_ok(o5, "cal", "calendar_state")
    check(not o5.begin_revocation("cal",
        REVOCATION)["ok"],
        "calendar revocation refused")

    # Hazard 1: verified displayed over revoked,
    # silently shared verification; merged
    # dispute handling acceptance.
    var hazard_entries := [
        {"subject": "case one",
            "verification_id": "ver-1",
            "attestation_state": "revoked",
            "display_state": "verified",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "core_state_lists", "held", "certified",
        100, true, hazard_entries)["ok"],
        "verified over revoked hazard refused")
    var shared_entries := [
        {"subject": "case one",
            "verification_id": "ver-1",
            "attestation_state": "verified",
            "display_state": "verified",
            "case": "first"},
        {"subject": "case two",
            "verification_id": "ver-1",
            "attestation_state": "verified",
            "display_state": "verified",
            "case": "second"},
    ]
    check(not make(Owner.new(), "h",
        "core_state_lists", "held", "certified",
        100, true, shared_entries)["ok"],
        "silently shared verification refused")
    check(make(Owner.new(), "h",
        "core_state_lists", "merged",
        "certified", 100, true,
        shared_entries)["ok"],
        "merged dispute handling acceptance exact")
    var revoked_display := [
        {"subject": "case one",
            "verification_id": "ver-1",
            "attestation_state": "revoked",
            "display_state": "no_attestation",
            "case": "first"},
    ]
    check(not make(Owner.new(), "h",
        "core_state_lists", "held", "certified",
        100, true, revoked_display)["ok"],
        "revoked displayed no-attestation refused")

    # No-attestation explicit, never unattested.
    var o6 = Owner.new()
    var none_made: Dictionary = o6.create_record(
        "na", "core_state_lists", "none", "none",
        "none", "none", "none", 0, "none", "none",
        "none", "none", "none",
        "no attestation record", false,
        ["player"], ["save", "load"], [])
    check(none_made["ok"]
        and o6.present("na") == "no_attestation",
        "no-attestation explicit")
    check(not o6.begin_attestation("na",
        "core_definition", EVIDENCE, 100,
        "held")["ok"],
        "no-attestation row cannot attest")
    check(not make(Owner.new(), "dup",
        "core_state_lists")["ok"] == false,
        "control creation ok")
    var o7 = Owner.new()
    make(o7, "dup", "core_state_lists")
    check(not make(o7, "dup",
        "core_state_lists")["ok"],
        "duplicate record refused")
    check(not make(Owner.new(), "x",
        "unrowed_surface")["ok"],
        "unrowed surface refused")

    # Save/load roundtrip and forged saves.
    var o8 = Owner.new()
    make(o8, "v", "core_state_lists")
    attest_ok(o8, "v", "core_definition")
    o8.verify_attestation("v", VERIFICATION)
    var saved: Dictionary = o8.save_records()
    var o9 = Owner.new()
    check(o9.load_records(saved)["ok"]
        and o9.present("v") == "verified",
        "roundtrip preserves verified")
    var forged1: Dictionary = saved.duplicate(true)
    forged1["v"]["state"] = "attested"
    forged1["v"]["variant"] = "verified"
    check(not Owner.new().load_records(forged1)["ok"],
        "forged attested-as-verified refused")
    var forged2: Dictionary = saved.duplicate(true)
    forged2["v"]["evidence_rule"] = \
        "invented evidence basis"
    check(not Owner.new().load_records(forged2)["ok"],
        "forged unrowed evidence basis refused")
    var forged3: Dictionary = saved.duplicate(true)
    forged3["v"]["dispute_handling"] = "none"
    check(not Owner.new().load_records(forged3)["ok"],
        "forged invented dispute handling refused")

    var o10 = Owner.new()
    make(o10, "r", "core_state_lists", "held",
        "certified", 100, false)
    attest_ok(o10, "r", "core_definition")
    o10.begin_revocation("r", REVOCATION)
    o10.complete_revocation("r")
    var saved_revoked: Dictionary = \
        o10.save_records()
    var o11 = Owner.new()
    check(o11.load_records(saved_revoked)["ok"]
        and o11.present("r") == "revoked",
        "roundtrip preserves revoked")
    var forged4: Dictionary = \
        saved_revoked.duplicate(true)
    forged4["r"]["variant"] = "no_attestation"
    check(not Owner.new().load_records(forged4)["ok"],
        "forged revoked-as-no-attestation refused")
    var forged5: Dictionary = \
        saved_revoked.duplicate(true)
    forged5["r"]["variant"] = "unattested"
    check(not Owner.new().load_records(forged5)["ok"],
        "forged revoked-as-unattested refused")

    var saved_cal: Dictionary = o5.save_records()
    var forged6: Dictionary = \
        saved_cal.duplicate(true)
    forged6["cal"]["state"] = "revoked"
    forged6["cal"]["variant"] = "revoked"
    check(not Owner.new().load_records(forged6)["ok"],
        "forged calendar revocation refused")

    var saved_exp: Dictionary = o4.save_records()
    var o12 = Owner.new()
    check(o12.load_records(saved_exp)["ok"]
        and o12.present("t") == "expired",
        "roundtrip preserves expired")
    var forged7: Dictionary = \
        saved_exp.duplicate(true)
    forged7["t"]["variant"] = "revoked"
    check(not Owner.new().load_records(forged7)["ok"],
        "forged expired-as-revoked refused")

    var saved_na: Dictionary = o6.save_records()
    var o13 = Owner.new()
    check(o13.load_records(saved_na)["ok"]
        and o13.present("na") == "no_attestation",
        "roundtrip preserves no-attestation")
    var forged8: Dictionary = saved_na.duplicate(true)
    forged8["na"]["variant"] = "unattested"
    check(not Owner.new().load_records(forged8)["ok"],
        "forged no-attestation-as-unattested refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_48_gate fails=0")
    else:
        print("FAIL verify_prompt_1_48_gate fails=", fails)
    quit(1 if fails > 0 else 0)
