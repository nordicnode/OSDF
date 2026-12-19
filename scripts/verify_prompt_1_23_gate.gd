extends SceneTree

## Prompt 1.23 gate: core representation forms.
## PARTIAL naming
## VERIFY-59-01-F15-1-23-representation,
## template 70.54.

const Owner := preload("res://scripts/core_representation_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
    if not cond:
        fails += 1
        print("FAIL: ", msg)


func _create(reg, rid: String, variant: String = "exact",
        surface: String = "core_entity_item_site_state",
        stored: String = "stored-exact-1",
        display: String = "shown-1",
        loss: String = "", version: int = 2,
        from_version: int = 0, meaning: String = "",
        subject: String = "entity-1"):
    return reg.create_representation(rid, surface,
        subject, "record", "exact record encoding",
        "rowed notation", "canonical record form",
        variant, stored, display, version, loss,
        "writer", "representation record",
        ["reader"],
        ["encode", "render", "parse", "save", "load"],
        from_version, meaning)


func _init() -> void:
    var rows := Owner.census()
    check(rows.size() == 400,
        "census 4x10x10=400 got %d" % rows.size())
    var impossible := 0
    var seen := {}
    for r in rows:
        var key := "%s/%s/%s" % [r["surface"],
            r["representation_form"], r["variant"]]
        check(not seen.has(key), "duplicate row " + key)
        seen[key] = true
        if r["impossible"]:
            impossible += 1
        for f in ["impossible_proof",
                "represented_subject", "medium_form",
                "encoding_scheme", "notation_syntax",
                "canonical_form", "fidelity",
                "parsing_decoding",
                "display_stored_divergence",
                "versioning_migration",
                "representation_recording",
                "surface_default",
                "crossing_persistence", "distinction",
                "verify_row", "template_owner", "label"]:
            check(String(r[f]) != "",
                "blank %s %s" % [key, f])
        if r["variant"] == "no_representation":
            check(String(r["represented_subject"]).begins_with("no subject"),
                "no-representation subject absent " + key)
            check(String(r["medium_form"]).begins_with("no medium"),
                "no-representation medium absent " + key)
            check(String(r["representation_recording"]).begins_with("no record"),
                "no-representation record absent " + key)
    check(impossible == 20,
        "impossible 20 got %d" % impossible)

    # Defaults: rowed default accepted, invented
    # notation and unrowed surface refused.
    var reg = Owner.new()
    var d = Owner.surface_default("tick_simulation_state")
    check(d["ok"], "tick default rowed")
    check(reg.claim_notation("tick_simulation_state",
        String(d["default"]))["ok"],
        "rowed default notation accepted")
    check(not reg.claim_notation("tick_simulation_state",
        "my own date format")["ok"],
        "invented notation refused (hazard 1)")
    check(not Owner.surface_default("nowhere")["ok"],
        "unrowed surface no default")

    # Undisturbed exact on every surface.
    for surface in Owner.SURFACES:
        var r = _create(reg, "exact-" + surface,
            "exact", surface)
        check(r["ok"], "exact created " + surface)
        var p = reg.parse("exact-" + surface, "reader",
            "canonical record form")
        check(p["ok"] and p["exact"],
            "exact parses exact " + surface)
        check(reg.render("exact-" + surface,
            "reader")["ok"], "exact renders " + surface)

    # Canonical mismatch writer/reader refused.
    check(not reg.parse("exact-tick_simulation_state",
        "reader", "some other canonical")["ok"],
        "canonical mismatch refused (hazard 2)")
    check(not _create(reg, "exact-tick_simulation_state")["ok"],
        "duplicate record id refused")

    # Approximate/lossy/ambiguous distinctions.
    check(not _create(reg, "approx-bad", "approximate")["ok"],
        "approximate without loss refused")
    check(_create(reg, "approx1", "approximate",
        "core_entity_item_site_state", "stored-approx",
        "shown-approx", "rounded to nearest ten")["ok"],
        "approximate with loss created")
    var pa = reg.parse("approx1", "reader",
        "canonical record form")
    check(pa["ok"] and not pa["exact"],
        "approximate never exact")
    check(_create(reg, "lossy1", "lossy",
        "core_entity_item_site_state", "stored-lossy",
        "shown-lossy", "quality dropped")["ok"],
        "lossy created")
    check(not reg.parse("lossy1", "reader",
        "canonical record form")["exact"],
        "lossy never exact")
    check(_create(reg, "amb1", "ambiguous",
        "core_entity_item_site_state", "stored-amb",
        "shown-amb", "reading A or reading B")["ok"],
        "ambiguous created")
    var pm = reg.parse("amb1", "reader",
        "canonical record form")
    check(pm["ok"] and not pm["resolved"],
        "ambiguous never silently resolved")
    check(not _create(reg, "exact-loss", "exact",
        "core_entity_item_site_state", "s", "d",
        "some loss")["ok"], "exact carrying loss refused")

    # Unparseable / display-only / stored-only.
    check(_create(reg, "unp1", "unparseable",
        "save_load_core_state", "", "",
        "", 2)["ok"], "unparseable row created")
    check(not reg.parse("unp1", "reader",
        "canonical record form")["ok"],
        "unparseable refused, not defaulted")
    check(not reg.render("unp1", "reader")["ok"],
        "unparseable not rendered")
    check(_create(reg, "disp1", "display_only",
        "core_entity_item_site_state", "",
        "shown-only")["ok"], "display-only created")
    check(not reg.parse("disp1", "reader",
        "canonical record form", true)["ok"],
        "display-only parsed as stored refused")
    check(reg.render("disp1", "reader")["ok"],
        "display-only renders")
    check(not _create(reg, "disp-bad", "display_only",
        "core_entity_item_site_state", "stored-x",
        "shown-x")["ok"],
        "display-only carrying stored refused")
    check(_create(reg, "stor1", "stored_only",
        "rng_distribution_state", "seed-state-1",
        "")["ok"], "stored-only created")
    check(not reg.render("stor1", "reader")["ok"],
        "stored-only rendering refused")
    check(reg.parse("stor1", "reader",
        "canonical record form")["ok"],
        "stored-only parses")

    # Abbreviation never touches stored; write-back
    # refused (hazard 3).
    var before = reg.state_of(
        "exact-core_entity_item_site_state")
    check(reg.abbreviate(
        "exact-core_entity_item_site_state", "writer",
        "abbr")["ok"], "abbreviate display")
    var after = reg.state_of(
        "exact-core_entity_item_site_state")
    check(String(after["stored_form"])
        == String(before["stored_form"]),
        "stored exactness untouched by abbreviation")
    check(not reg.write_display_back(
        "exact-core_entity_item_site_state",
        "writer")["ok"], "display write-back refused")

    # Legacy/migrated (hazard 4).
    check(_create(reg, "leg1", "legacy",
        "save_load_core_state", "legacy-stored",
        "legacy-shown", "", 1)["ok"], "legacy created")
    check(not reg.parse("leg1", "reader",
        "canonical record form", true, false)["ok"],
        "legacy under current rules refused")
    check(reg.parse("leg1", "reader",
        "canonical record form", true, true)["ok"],
        "legacy under legacy rules parses")
    check(not reg.migrate("leg1", "writer", "")["ok"],
        "migration without meaning statement refused")
    check(reg.migrate("leg1", "writer",
        "fields mapped one to one, meaning preserved")["ok"],
        "legacy migrates with meaning statement")
    check(String(reg.state_of("leg1")["state"])
        == "migrated", "migrated state")
    check(not reg.migrate("leg1", "writer",
        "again")["ok"], "re-migrating migrated refused")
    check(not _create(reg, "leg-bad", "legacy",
        "save_load_core_state", "s", "d", "", 2)["ok"],
        "legacy at current version refused")
    check(_create(reg, "mig1", "migrated",
        "save_load_core_state", "mig-stored",
        "mig-shown", "", 2, 1,
        "meaning preserved in words")["ok"],
        "migrated row created")

    # No-representation and unknown.
    check(reg.create_no_representation("none1",
        "tick_simulation_state", "writer",
        "absence record", ["reader"],
        ["save", "load"])["ok"], "no-representation created")
    check(not reg.render("none1", "reader")["ok"],
        "no-representation renders nothing")
    check(not reg.parse("none1", "reader",
        "canonical record form")["ok"],
        "no-representation parses nothing")
    reg.register_unknown("ghost-subject")
    check(not _create(reg, "ghost1", "exact",
        "core_entity_item_site_state", "s", "d", "",
        2, 0, "", "ghost-subject")["ok"],
        "unknown subject refused")
    check(String(reg.state_of("missing")["state"])
        == "unknown_unmapped", "missing is unknown")

    # Crossing persistence vs invalidation.
    check(reg.cross("exact-rng_distribution_state",
        "save", "writer")["ok"], "rowed crossing keeps")
    var inv = reg.cross("exact-rng_distribution_state",
        "migrate", "writer")
    check(String(inv["state"]) == "unknown_unmapped",
        "unrowed crossing invalidates to unknown")

    # Save/load roundtrip and forged refusals.
    var saved = reg.serialize()
    var reg2 = Owner.new()
    check(reg2.deserialize(saved)["ok"], "roundtrip loads")
    check(String(reg2.state_of("leg1")["state"])
        == "migrated", "migrated survives roundtrip")
    var forged = saved.duplicate(true)
    forged["records"]["disp1"]["stored_form"] = "sneaky"
    check(not Owner.new().deserialize(forged)["ok"],
        "display-only stored in save refused")
    forged = saved.duplicate(true)
    forged["records"]["stor1"]["display_form"] = "sneaky"
    check(not Owner.new().deserialize(forged)["ok"],
        "stored-only displayed in save refused")
    forged = saved.duplicate(true)
    forged["records"]["none1"]["medium"] = "glyph"
    check(not Owner.new().deserialize(forged)["ok"],
        "no-representation carrying glyph in save refused")
    forged = saved.duplicate(true)
    forged["records"]["mig1"]["meaning_preserved"] = ""
    check(not Owner.new().deserialize(forged)["ok"],
        "migrated without meaning in save refused")
    forged = saved.duplicate(true)
    forged["records"].erase("amb1")
    check(not Owner.new().deserialize(forged)["ok"],
        "truncated set in save refused")

    if fails == 0:
        print("PASS PARTIAL verify_prompt_1_23_gate census=400 impossible=20")
    else:
        print("FAIL verify_prompt_1_23_gate fails=", fails)
    quit(1 if fails > 0 else 0)
