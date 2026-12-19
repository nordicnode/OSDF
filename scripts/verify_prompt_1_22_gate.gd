extends SceneTree

## Prompt 1.22 gate: core identity forms. PARTIAL
## naming VERIFY-58-01-F15-1-22-identity,
## template 70.53.

const Owner := preload("res://scripts/core_identity_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", msg)


func _create(reg, rid: String,
        surface: String = "entity_creation_deletion",
        kind: String = "dwarf",
        marks: Array = ["scar", "red beard"]):
    return reg.create_bearer(rid, surface, kind,
        "fortress", marks, "player",
        "fortress identity record", ["fortress"],
        ["save", "load", "transform", "transfer",
            "mode_transfer"],
        "referring-" + rid, "save-" + rid)


func _init() -> void:
    var rows := Owner.census()
    check(rows.size() == 432,
        "census 6x8x9=432 got %d" % rows.size())
    var impossible := 0
    var seen := {}
    for r in rows:
        var key := "%s/%s/%s" % [r["surface"],
            r["identity_form"], r["variant"]]
        check(not seen.has(key), "duplicate row " + key)
        seen[key] = true
        if r["impossible"]:
            impossible += 1
        for f in ["impossible_proof", "identity_bearer",
                "identifying_marks",
                "continuity_through_change",
                "duplicates_copies", "mistaken_identity",
                "recognition", "identity_loss_transfer",
                "identity_recording",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            check(String(r[f]) != "",
                "blank %s %s" % [key, f])
        if r["variant"] == "no_identity":
            check(String(r["identity_bearer"]).begins_with("no bearer"),
                "no-identity bearer absent " + key)
            check(String(r["identifying_marks"]).begins_with("no marks"),
                "no-identity marks absent " + key)
            check(String(r["recognition"]).begins_with("no recognition"),
                "no-identity recognition absent " + key)
    check(impossible == 18,
        "impossible printed %d" % impossible)

    # Undisturbed same control, every surface;
    # no row is unknown, never the same bearer.
    for surface in Owner.SURFACES:
        var reg = Owner.new()
        var st = _create(reg, "d", surface)
        check(st["ok"] and st["state"] == "same"
            and st["live"]
            and st["recognition_state"] == "unrecognised",
            "created same " + surface)
        check(reg.state_of("missing")["state"]
            == "unknown_unmapped",
            "no row unknown, never same " + surface)
        check(not reg.recognise("missing", "missing",
            "player", ["scar", "red beard"])["ok"],
            "unknown bearer recognised refused " + surface)
        check(not reg.transfer_identity("missing", "x",
            "player", "succession")["ok"],
            "unmapped identity freely transferred refused "
            + surface)

    # Definition refusals and named hazards.
    var reg = Owner.new()
    reg.register_unknown("mystery")
    check(not _create(reg, "b1", "nowhere")["ok"],
        "unrowed surface refused")
    check(not _create(reg, "mystery")["ok"],
        "unknown bearer minted refused")
    check(not _create(reg, "b2",
        "entity_creation_deletion", "dwarf", [])["ok"],
        "bearer with no marks refused")
    _create(reg, "orig")
    check(not _create(reg, "orig")["ok"],
        "bearer id reminted refused")
    check(not _create(reg, "lookalike",
        "entity_creation_deletion", "dwarf",
        ["red beard", "scar"])["ok"],
        "duplicate silently counted as same bearer refused")

    # Duplicate/copy distinct, never recognised as
    # the original; generation increments.
    var dup = reg.duplicate_bearer("orig", "dup1", "player")
    check(dup["ok"] and dup["state"] == "duplicate"
        and dup["source_bearer"] == "orig"
        and dup["bearer_id"] == "dup1",
        "duplicate distinct bearer")
    var copy = reg.copy_bearer("dup1", "copy1", "player")
    check(copy["ok"] and copy["state"] == "copy"
        and int(copy["generation"]) == 2,
        "copy of duplicate generation increments")
    var dup_rec = reg.recognise("dup1", "dup1", "player",
        ["scar", "red beard"])
    check(dup_rec["ok"] and dup_rec["state"] == "duplicate"
        and dup_rec["recognition_state"]
            == "recognised_distinct",
        "duplicate recognised as distinct, never original")
    check(reg.state_of("orig")["state"] == "same",
        "original unchanged by duplicate recognition")

    # Recognised / unrecognised / mistaken distinct;
    # mistaken never rebound.
    var r2 = Owner.new()
    _create(r2, "a")
    _create(r2, "b", "entity_creation_deletion", "dwarf",
        ["blue eyes"])
    var unrec = r2.recognise("a", "a", "player", [])
    check(not unrec["ok"]
        and unrec["state"] == "unrecognised",
        "insufficient marks unrecognised, not mistaken")
    var mistaken = r2.recognise("a", "b", "player",
        ["blue eyes"])
    check(not mistaken["ok"]
        and mistaken["state"] == "mistaken"
        and mistaken["marks"].has("scar"),
        "mistaken marked, claimed marks unchanged")
    check(r2.state_of("a")["bearer_id"] == "a"
        and r2.state_of("b")["state"] == "same",
        "mistaken reference never rebound to replacement")
    var rec_ok = r2.recognise("a", "a", "player",
        ["red beard", "scar"])
    check(rec_ok["ok"] and rec_ok["state"] == "recognised"
        and rec_ok["recogniser"] == "player",
        "recognised on stated marks")

    # Amendment keeps same bearer; colliding marks
    # and mistaken amendment refused/marked.
    var r3 = Owner.new()
    _create(r3, "a")
    _create(r3, "b", "record_amendment", "dwarf",
        ["blue eyes"])
    check(not r3.amend_marks("a", ["scar", "red beard"],
        ["blue eyes"], "player")["ok"],
        "amendment overwriting distinguishing marks refused")
    var bad_amend = r3.amend_marks("a", ["blue eyes"],
        ["green eyes"], "player")
    check(not bad_amend["ok"]
        and bad_amend["state"] == "mistaken"
        and bad_amend["marks"].has("scar"),
        "mistaken amendment of look-alike marked, unchanged")
    var amended = r3.amend_marks("a",
        ["scar", "red beard"], ["scar", "grey beard"],
        "player")
    check(amended["ok"] and amended["bearer_id"] == "a"
        and amended["marks"].has("grey beard")
        and amended["history"].size() >= 3,
        "amendment keeps same bearer, history appended")

    # Transformation/mode change same bearer, split
    # successors distinct, merge absorbed transferred.
    var r4 = Owner.new()
    _create(r4, "a")
    var transformed = r4.transform("a", "ghost",
        "adventure", "player")
    check(transformed["ok"]
        and transformed["bearer_id"] == "a"
        and transformed["kind"] == "ghost"
        and transformed["mode"] == "adventure"
        and transformed["history"].size() >= 2,
        "mode change keeps same bearer and history")
    var split_out = r4.split("a", ["a-branch"], "player")
    check(split_out["ok"]
        and split_out["state"] == "same"
        and r4.state_of("a-branch")["state"] == "duplicate",
        "split original continues, successor distinct")
    _create(r4, "c", "entity_creation_deletion", "dwarf",
        ["tall"])
    var merged = r4.merge("a", "c", "player")
    check(merged["ok"] and merged["bearer_id"] == "a"
        and r4.state_of("c")["state"] == "transferred"
        and not r4.state_of("c")["live"],
        "merge survivor same, absorbed transferred")

    # Transfer successor recognised, predecessor not
    # live; lost/deleted historical, distinct.
    var r5 = Owner.new()
    _create(r5, "old")
    var successor = r5.transfer_identity("old", "new",
        "player", "succession on appointment")
    check(successor["ok"]
        and successor["state"] == "recognised"
        and successor["predecessor_bearer"] == "old"
        and successor["history"].size() >= 2,
        "transfer successor carries identity and history")
    check(r5.state_of("old")["state"] == "transferred"
        and not r5.state_of("old")["live"],
        "transferred predecessor not live bearer")
    check(not r5.recognise("old", "old", "player",
        ["scar", "red beard"])["ok"],
        "transferred predecessor recognised as live refused")
    _create(r5, "gone", "entity_creation_deletion",
        "dwarf", ["one eye"])
    var lost = r5.delete_bearer("gone", "player")
    check(lost["ok"] and lost["state"] == "lost"
        and lost["historical"] and not lost["live"],
        "deletion leaves historical bearer, distinct from transferred")
    var hist = r5.recognise("gone", "gone", "player",
        ["one eye"])
    check(hist["ok"] and hist["state"] == "lost"
        and hist["recognition_state"]
            == "recognised_historical",
        "historical bearer recognisable, not live")
    check(not _create(r5, "gone",
        "entity_creation_deletion", "dwarf",
        ["one eye"])["ok"],
        "lost bearer id reminted refused")

    # No-identity carries nothing, never recognised
    # or transferred.
    var r6 = Owner.new()
    var none_rec = r6.create_no_identity("blank",
        "record_creation_deletion", "record", "player",
        "identity record", ["fortress"], ["save", "load"])
    check(none_rec["ok"]
        and none_rec["state"] == "no_identity"
        and none_rec["bearer_id"] == ""
        and none_rec["marks"].is_empty(),
        "no-identity row distinct")
    check(not r6.recognise("blank", "blank", "player",
        [])["ok"], "no-identity recognised refused")
    check(not r6.transfer_identity("blank", "x",
        "player", "succession")["ok"],
        "no-identity transferred refused")

    # Crossing persistence versus invalidation.
    var r7 = Owner.new()
    _create(r7, "a")
    check(r7.cross_point("a", "save", "player")["state"]
        == "same", "rowed crossing preserves tuple")
    var r8 = Owner.new()
    r8.create_bearer("a", "entity_creation_deletion",
        "dwarf", "fortress", ["scar"], "player",
        "identity record", ["fortress"], ["save"])
    var invalidated = r8.cross_point("a", "mode_transfer",
        "player")
    check(invalidated["state"] == "unknown_unmapped"
        and invalidated["invalidated_at"] == "mode_transfer",
        "unrowed crossing invalidates, never silently reconnected")

    # Save/load roundtrip with all variants present;
    # loaded bearers are the same bearers.
    var r9 = Owner.new()
    _create(r9, "orig")
    r9.duplicate_bearer("orig", "dup1", "player")
    r9.copy_bearer("orig", "copy1", "player")
    _create(r9, "rec1", "entity_creation_deletion",
        "dwarf", ["tall"])
    r9.recognise("rec1", "rec1", "player", ["tall"])
    _create(r9, "unrec1", "entity_creation_deletion",
        "dwarf", ["short"])
    _create(r9, "old", "entity_creation_deletion",
        "dwarf", ["old scar"])
    r9.transfer_identity("old", "new", "player",
        "succession")
    _create(r9, "gone", "entity_creation_deletion",
        "dwarf", ["one eye"])
    r9.lose_identity("gone", "player", "identity lost")
    r9.create_no_identity("blank",
        "record_creation_deletion", "record", "player",
        "identity record", ["fortress"], ["save", "load"])
    var saved = r9.serialize()
    var loaded = Owner.new()
    check(loaded.deserialize(saved)["ok"],
        "roundtrip deserialize")
    check(loaded.state_of("orig")["state"] == "same"
        and loaded.state_of("dup1")["state"] == "duplicate"
        and loaded.state_of("copy1")["state"] == "copy"
        and loaded.state_of("rec1")["state"] == "recognised"
        and loaded.state_of("old")["state"] == "transferred"
        and loaded.state_of("gone")["state"] == "lost"
        and loaded.state_of("blank")["state"]
            == "no_identity",
        "loaded variants preserved verbatim, same bearers")

    # Forged-save refusals.
    var forged = saved.duplicate(true)
    forged["records"]["dup1"]["state"] = "same"
    check(not Owner.new().deserialize(forged)["ok"],
        "duplicate presented as same in save refused")
    forged = saved.duplicate(true)
    forged["records"]["blank"]["marks"] = ["scar"]
    check(not Owner.new().deserialize(forged)["ok"],
        "no-identity carrying marks in save refused")
    forged = saved.duplicate(true)
    forged["records"]["old"]["live"] = true
    check(not Owner.new().deserialize(forged)["ok"],
        "transferred still live in save refused")
    forged = saved.duplicate(true)
    forged["records"]["gone"]["live"] = true
    check(not Owner.new().deserialize(forged)["ok"],
        "lost still live in save refused")
    forged = saved.duplicate(true)
    forged["records"]["rec1"]["recognition_state"] \
        = "mistaken"
    check(not Owner.new().deserialize(forged)["ok"],
        "mistaken presented as recognised in save refused")
    forged = saved.duplicate(true)
    forged["records"].erase("copy1")
    check(not Owner.new().deserialize(forged)["ok"],
        "truncated identity set in save refused")
    forged = saved.duplicate(true)
    forged["records"]["unrec1"]["marks"] \
        = ["scar", "red beard"]
    check(not Owner.new().deserialize(forged)["ok"],
        "distinguishing marks overwritten in save refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_22_gate census=432 impossible=18")
    else:
        print("FAIL verify_prompt_1_22_gate fails=", fails)
    quit(1 if fails > 0 else 0)
