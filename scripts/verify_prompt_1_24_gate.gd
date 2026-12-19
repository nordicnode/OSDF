extends SceneTree

## Prompt 1.24 gate: core dependency forms.
## PARTIAL naming
## VERIFY-60-01-F15-1-24-dependency,
## template 70.55.

const Owner := preload("res://scripts/core_dependency_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", msg)


func _create(reg, rid: String, dependent: String,
        prereqs: Array, kind: String = "hard",
        surface: String = "default_subject_medium_encoding",
        transition: String = "start"):
    return reg.create_dependency(rid, surface,
        transition, dependent, prereqs, kind,
        "judge", "waiver-authority", "creator",
        "dependency record", ["observer"],
        ["save", "load", "transfer"])


func _init() -> void:
    var rows := Owner.census()
    check(rows.size() == 1350,
        "census 5x3x10x9=1350 got %d" % rows.size())
    var impossible := 0
    var seen := {}
    for r in rows:
        var key := "%s/%s/%s/%s" % [r["surface"],
            r["transition"], r["dependency_form"],
            r["variant"]]
        check(not seen.has(key), "duplicate row " + key)
        seen[key] = true
        if r["impossible"]:
            impossible += 1
        for f in ["impossible_proof",
                "dependent_subject",
                "prerequisite_requirement",
                "dependency_kind", "satisfaction_state",
                "blocking_waiting", "unblocking_trigger",
                "cascade_on_loss", "dependency_cycle",
                "waiver_substitution",
                "dependency_recording",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            check(String(r[f]) != "",
                "blank %s %s" % [key, f])
        if r["variant"] == "no_dependency":
            check(String(r["prerequisite_requirement"]).begins_with("no prerequisite"),
                "no-dependency prerequisite absent " + key)
            check(String(r["dependency_kind"]).begins_with("no kind"),
                "no-dependency kind absent " + key)
            check(String(r["dependency_recording"]).begins_with("no dependency record"),
                "no-dependency record absent " + key)
    check(impossible == 27,
        "impossible 27 got %d" % impossible)

    var reg = Owner.new()

    # Undisturbed satisfied on every surface.
    for surface in Owner.SURFACES:
        var rid: String = "ok-" + String(surface)
        var dep: String = "dependent-" + String(surface)
        var pre: String = "prerequisite-" + String(surface)
        check(_create(reg, rid, dep, [pre],
            "hard", String(surface))["ok"],
            "created " + String(surface))
        check(String(reg.state_of(rid)["state"])
            == "unsatisfied",
            "starts unsatisfied " + String(surface))
        check(reg.satisfy(rid, pre, "judge")["ok"],
            "judge satisfies " + String(surface))
        check(String(reg.state_of(rid)["state"])
            == "satisfied", "satisfied " + String(surface))
        check(reg.attempt(rid, "actor")["ok"],
            "satisfied proceeds " + String(surface))

    # Hazard 1: subsystem starting before its hard
    # initialisation prerequisite holds is blocked,
    # and initialisation cannot be waived/substituted
    # even by the waiver authority.
    check(_create(reg, "init1", "subsystem-a",
        ["core-defaults", "core-invariants"],
        "hard", "core_state_initialisation")["ok"],
        "init dependency created")
    var blocked_attempt = reg.attempt("init1", "actor")
    check(not blocked_attempt["ok"]
        and String(blocked_attempt["state"]) == "blocked",
        "start before hard prerequisite blocked (hazard 1)")
    check(blocked_attempt["blocked_on"].size() == 2,
        "blocked names missing prerequisites")
    check(not reg.waive("init1", "waiver-authority",
        "skip it")["ok"],
        "initialisation waiver refused")
    check(not reg.substitute("init1",
        "waiver-authority", "other-defaults")["ok"],
        "initialisation substitution refused")

    # Satisfaction judged by the named judge only;
    # partially-satisfied distinct from blocked.
    check(not reg.satisfy("init1", "core-defaults",
        "someone-else")["ok"],
        "ungranted satisfaction judge refused")
    check(reg.satisfy("init1", "core-defaults",
        "judge")["ok"], "judge satisfies one")
    check(String(reg.state_of("init1")["state"])
        == "blocked",
        "still blocked on remaining prerequisite")
    check(not reg.attempt("init1", "actor")["ok"],
        "partial hard prerequisites do not proceed")

    # Hazard 2: blocked dependent supplied its last
    # prerequisite unblocks in the same call.
    var unblock = reg.satisfy("init1",
        "core-invariants", "judge")
    check(unblock["ok"] and bool(unblock.get(
        "unblocked", false)),
        "supplying prerequisite unblocks (hazard 2)")
    check(String(reg.state_of("init1")["state"])
        == "satisfied", "unblocked to satisfied")
    check(reg.attempt("init1", "actor")["ok"],
        "unblocked dependent proceeds")

    # Partial kind: partially-satisfied proceeds
    # partially, never as satisfied.
    check(_create(reg, "part1", "record-class-a",
        ["default-subject", "default-medium"],
        "partial")["ok"], "partial created")
    check(not reg.attempt("part1", "actor")["ok"],
        "partial with none satisfied blocked")
    check(reg.satisfy("part1", "default-subject",
        "judge")["ok"], "partial one satisfied")
    check(String(reg.state_of("part1")["state"])
        == "blocked",
        "blocked until re-attempted or completed")
    var part_attempt = reg.attempt("part1", "actor")
    check(part_attempt["ok"]
        and bool(part_attempt.get("partial", false)),
        "partially-satisfied proceeds partially")
    check(String(reg.state_of("part1")["state"])
        != "satisfied",
        "partially-satisfied never satisfied")
    check(_create(reg, "part2", "record-class-b",
        ["default-subject", "default-medium"],
        "partial")["ok"], "partial2 created")
    reg.satisfy("part2", "default-medium", "judge")
    check(String(reg.state_of("part2")["state"])
        == "partially_satisfied",
        "partially-satisfied state distinct")

    # Alternative kind: any one satisfies.
    check(_create(reg, "alt1", "dependent-alt",
        ["ruling-a", "ruling-b"], "alternative",
        "canonical_fidelity_parse_defaults")["ok"],
        "alternative created")
    check(not reg.attempt("alt1", "actor")["ok"],
        "alternative with none blocked")
    var alt_unblock = reg.satisfy("alt1", "ruling-b",
        "judge")
    check(alt_unblock["ok"]
        and bool(alt_unblock.get("unblocked", false)),
        "one alternative unblocks")
    check(reg.attempt("alt1", "actor")["ok"],
        "alternative satisfied proceeds")

    # Soft kind proceeds with warning, stays
    # unsatisfied.
    check(_create(reg, "soft1", "dependent-soft",
        ["display-default"], "soft",
        "display_stored_version_defaults")["ok"],
        "soft created")
    var soft_attempt = reg.attempt("soft1", "actor")
    check(soft_attempt["ok"]
        and bool(soft_attempt.get("soft_warning",
        false)), "soft proceeds with warning")
    check(String(reg.state_of("soft1")["state"])
        == "unsatisfied",
        "soft proceeding never satisfied")

    # Waiver/substitution only by granted authority,
    # distinct from satisfied (hazard 5).
    check(_create(reg, "waive1", "dependent-waive",
        ["recording-default"], "hard",
        "core_recording_defaults")["ok"],
        "waive target created")
    check(not reg.waive("waive1", "actor",
        "please")["ok"],
        "waiver by ungranted actor refused")
    check(reg.waive("waive1", "waiver-authority",
        "unrecorded dependent waived by row")["ok"],
        "granted waiver accepted")
    check(String(reg.state_of("waive1")["state"])
        == "waived", "waived distinct from satisfied")
    check(reg.attempt("waive1", "actor")["ok"],
        "waived proceeds as waived")
    check(_create(reg, "sub1", "dependent-sub",
        ["encoding-default"], "hard")["ok"],
        "substitute target created")
    check(not reg.substitute("sub1", "actor",
        "local-override")["ok"],
        "substitution by ungranted actor refused")
    check(reg.substitute("sub1", "waiver-authority",
        "local-override")["ok"],
        "granted substitution accepted")
    check(String(reg.state_of("sub1")["state"])
        == "substituted",
        "substituted distinct from satisfied")
    check(reg.attempt("sub1", "actor")["ok"],
        "substituted proceeds as substituted")

    # Hazard 3: withdrawing/changing a core default
    # cascades to live dependents; proceeding
    # dependents break, satisfied dependents block,
    # unrowed dependents untouched.
    check(_create(reg, "chain-a", "live-subsystem",
        ["core-default-v1"], "hard",
        "core_state_initialisation")["ok"],
        "chain-a created")
    reg.satisfy("chain-a", "core-default-v1", "judge")
    check(reg.attempt("chain-a", "actor")["ok"],
        "chain-a proceeding")
    check(_create(reg, "chain-b", "live-records",
        ["live-subsystem"], "hard")["ok"],
        "chain-b created")
    reg.satisfy("chain-b", "live-subsystem", "judge")
    check(reg.attempt("chain-b", "actor")["ok"],
        "chain-b proceeding")
    check(_create(reg, "chain-c", "live-reader",
        ["live-records"], "hard",
        "display_stored_version_defaults")["ok"],
        "chain-c created")
    reg.satisfy("chain-c", "live-records", "judge")
    check(_create(reg, "unrelated", "other-dependent",
        ["other-default"], "hard")["ok"],
        "unrelated created")
    reg.satisfy("unrelated", "other-default", "judge")
    var withdrawn = reg.withdraw("chain-a",
        "core-default-v1", "actor")
    check(withdrawn["ok"], "withdrawal accepted")
    check(String(reg.state_of("chain-a")["state"])
        == "broken",
        "proceeding dependent breaks on loss")
    check(String(reg.state_of("chain-b")["state"])
        == "broken",
        "cascade breaks proceeding dependent")
    check(String(reg.state_of("chain-c")["state"])
        == "blocked",
        "cascade blocks satisfied dependent")
    check(withdrawn["cascaded"].has("chain-b")
        and withdrawn["cascaded"].has("chain-c"),
        "cascade names rowed dependents")
    check(String(reg.state_of("unrelated")["state"])
        == "satisfied",
        "cascade never beyond rowed dependents")
    check(not reg.attempt("chain-a", "actor")["ok"],
        "broken does not proceed")

    # Destroying a prerequisite cascades likewise.
    check(_create(reg, "dest1", "dependent-dest",
        ["version-agreement"], "hard",
        "display_stored_version_defaults")["ok"],
        "destroy target created")
    reg.satisfy("dest1", "version-agreement", "judge")
    var destroyed = reg.destroy_prerequisite(
        "version-agreement", "actor")
    check(destroyed["ok"]
        and destroyed["cascaded"].has("dest1"),
        "destruction cascades")
    check(String(reg.state_of("dest1")["state"])
        == "blocked",
        "destroyed prerequisite blocks dependent")

    # Hazard 4: core defaults depending on a
    # subsystem they initialise form a detected
    # cycle, never silent deadlock; breaking needs
    # the waiver authority.
    check(_create(reg, "cyc-a", "core-defaults-x",
        ["subsystem-x", "registry-x"], "hard",
        "core_recording_defaults")["ok"],
        "cycle side A created")
    var cyc = _create(reg, "cyc-b", "subsystem-x",
        ["core-defaults-x"], "hard",
        "core_state_initialisation")
    check(cyc["ok"]
        and String(cyc["state"]) == "cyclic",
        "cycle detected at formation (hazard 4)")
    check(String(reg.state_of("cyc-a")["state"])
        == "cyclic", "both cycle records cyclic")
    check(not reg.state_of("cyc-b")["cycle_path"].is_empty(),
        "cycle path recorded")
    var cyc_attempt = reg.attempt("cyc-b", "actor")
    check(not cyc_attempt["ok"]
        and String(cyc_attempt["state"]) == "cyclic",
        "cyclic attempt refuses naming cycle")
    check(not reg.break_cycle("cyc-a", "subsystem-x",
        "actor")["ok"],
        "cycle break by ungranted actor refused")
    check(reg.break_cycle("cyc-a", "subsystem-x",
        "waiver-authority")["ok"],
        "granted cycle break accepted")
    check(String(reg.state_of("cyc-a")["state"])
        == "unsatisfied", "broken cycle re-judged")
    check(String(reg.state_of("cyc-b")["state"])
        == "unsatisfied",
        "former cycle partner re-judged")

    # No-dependency and unknown distinctions.
    check(reg.create_no_dependency("none1",
        "core_recording_defaults", "complete",
        "independent-dependent", "creator",
        "no-dependency record", ["observer"],
        ["save", "load"])["ok"],
        "no-dependency created")
    check(reg.attempt("none1", "actor")["ok"],
        "no-dependency proceeds")
    check(not _create(reg, "none1", "x-dependent",
        ["x-prerequisite"])["ok"],
        "duplicate record id refused")
    reg.register_unknown("ghost-dependent")
    check(not _create(reg, "ghost1",
        "ghost-dependent", ["some-default"])["ok"],
        "unknown dependent refused")
    check(not _create(reg, "ghost2", "known-dependent",
        ["ghost-dependent"])["ok"],
        "unknown prerequisite refused")
    check(not _create(reg, "self1", "self-dependent",
        ["self-dependent"])["ok"],
        "self-dependency refused")
    check(not _create(reg, "badkind", "kind-dependent",
        ["a-default", "b-default"], "maybe")["ok"],
        "unrowed kind refused")
    check(String(reg.state_of("missing")["state"])
        == "unknown_unmapped", "missing is unknown")
    check(not reg.attempt("missing", "actor")["ok"],
        "unknown never proceeds")

    # Crossing persistence vs invalidation.
    check(reg.cross("ok-core_recording_defaults",
        "save", "actor")["ok"], "rowed crossing keeps")
    var inv = reg.cross("ok-core_recording_defaults",
        "transform", "actor")
    check(String(inv["state"]) == "unknown_unmapped",
        "unrowed crossing invalidates to unknown")

    # Save/load roundtrip, re-judged, forged refusals.
    var saved = reg.serialize()
    var reg2 = Owner.new()
    check(reg2.deserialize(saved)["ok"],
        "roundtrip loads")
    check(String(reg2.state_of("waive1")["state"])
        == "waived", "waived survives roundtrip")
    check(String(reg2.state_of("chain-a")["state"])
        == "broken", "broken survives roundtrip")
    check(String(reg2.state_of("none1")["state"])
        == "no_dependency",
        "no-dependency survives roundtrip")
    var forged = saved.duplicate(true)
    forged["records"]["ok-tick"] = \
        forged["records"]["init1"].duplicate(true)
    forged["records"]["ok-tick"]["record_id"] = "ok-tick"
    forged["records"]["ok-tick"]["satisfied_prerequisites"] = []
    forged["record_count"] = \
        int(forged["record_count"]) + 1
    check(not Owner.new().deserialize(forged)["ok"],
        "satisfied without prerequisites in save refused")
    forged = saved.duplicate(true)
    forged["records"]["waive1"]["waiver_actor"] = "actor"
    check(not Owner.new().deserialize(forged)["ok"],
        "waived by ungranted actor in save refused")
    forged = saved.duplicate(true)
    forged["records"]["sub1"]["substitute"] = ""
    check(not Owner.new().deserialize(forged)["ok"],
        "substituted without substitute in save refused")
    forged = saved.duplicate(true)
    forged["records"]["none1"]["prerequisites"] = \
        ["sneaky-default"]
    check(not Owner.new().deserialize(forged)["ok"],
        "no-dependency carrying prerequisite in save refused")
    forged = saved.duplicate(true)
    forged["records"]["chain-a"]["cascade_from"] = ""
    check(not Owner.new().deserialize(forged)["ok"],
        "broken without cascade in save refused")
    forged = saved.duplicate(true)
    forged["records"]["init1"]["state"] = "waived"
    forged["records"]["init1"]["waiver_actor"] = \
        "waiver-authority"
    forged["records"]["init1"]["waiver_reason"] = \
        "skip initialisation"
    check(not Owner.new().deserialize(forged)["ok"],
        "waived initialisation in save refused")
    forged = saved.duplicate(true)
    forged["records"].erase("alt1")
    check(not Owner.new().deserialize(forged)["ok"],
        "truncated set in save refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_24_gate census=1350 impossible=27")
    else:
        print("FAIL verify_prompt_1_24_gate fails=", fails)
    quit(1 if fails > 0 else 0)
