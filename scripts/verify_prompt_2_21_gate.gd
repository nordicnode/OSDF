extends SceneTree

## Prompt 2.21 gate: tile equivalence forms. Self-test
## plus staged in-memory natural, dug, constructed,
## near-equivalent-material, flooded, frozen,
## collapsed and deconstructed legs, PARTIAL naming
## VERIFY-49.16-2-21-equivalence and Prompt 70.44.
## No fixture files written, no player save touched.

const Owner := preload("res://scripts/tile_equivalence_forms.gd")
var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 180, "180 census rows")
	check(int(v["impossible"]) == 7, "7 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")

	# Natural exact; dug near, purpose-scoped.
	var nat := Owner.make_tile("tile-1", "natural",
		"floor", "granite", 100, 50, 10)
	check(nat["ok"]
		and Owner.counts_as(nat["record"],
			"movement")["form"] == "exact"
		and Owner.counts_as(nat["record"],
			"value")["counts_as"],
		"natural tile exact for every purpose")
	check(not Owner.make_tile("", "natural", "floor",
			"granite", 1, 1, 1)["ok"]
		and not Owner.make_tile("t", "invented",
			"floor", "granite", 1, 1, 1)["ok"]
		and not Owner.make_tile("t", "natural",
			"invented", "granite", 1, 1, 1)["ok"],
		"unrowed kind or shape refused")
	var dug := Owner.make_tile("tile-2", "dug",
		"floor", "granite", 100, 50, 10)
	check(Owner.counts_as(dug["record"],
			"movement")["counts_as"]
		and Owner.counts_as(dug["record"],
			"building")["counts_as"]
		and not Owner.counts_as(dug["record"],
			"value")["counts_as"],
		"dug counts as natural movement/building, never value")
	var dug_wall := Owner.make_tile("tile-3", "dug",
		"wall", "granite", 100, 50, 10)
	check(Owner.counts_as(dug_wall["record"],
			"support")["counts_as"]
		and not Owner.counts_as(dug_wall["record"],
			"value")["counts_as"],
		"dug wall support counts-as, value fails")

	# Constructed: near, never natural value/support
	# identity; exact only field-for-field.
	var built := Owner.make_tile("wall-1",
		"constructed", "wall", "granite", 90, 40, 8)
	var bc := Owner.counts_as(built["record"], "support")
	check(bc["counts_as"] and bc["form"] == "near_equivalent"
		and int(bc["support"]) == 90
		and not Owner.counts_as(built["record"],
			"value")["counts_as"],
		"constructed support near at own strength, never natural value")
	var twin := Owner.make_tile("wall-2",
		"constructed", "wall", "granite", 90, 40, 8)
	var eq := Owner.equivalence_between(
		built["record"], twin["record"], "support")
	check(eq["form"] == "exact" and eq["equivalent"]
		and not eq["fungible"],
		"field-identical tiles exact, still individual not fungible")
	var eq_rev := Owner.equivalence_between(
		twin["record"], built["record"], "support")
	check(eq_rev["form"] == "exact",
		"exact equivalence symmetric within purpose")
	var near := Owner.equivalence_between(
		nat["record"], dug["record"], "movement")
	check(near["form"] == "near_equivalent"
		and not near["equivalent"]
		and near["differing_fields"].has("kind"),
		"natural vs dug near, differing fields listed")
	var non := Owner.equivalence_between(
		nat["record"], dug_wall["record"], "movement")
	check(non["form"] == "non_equivalent",
		"floor vs wall non-equivalent")
	check(not Owner.extend_equivalence(nat["record"],
			dug["record"], built["record"],
			"value")["ok"],
		"transitive/purpose extension without row refused")

	# Substitution at stated loss; no-loss and
	# beyond-bound refused.
	var sub := Owner.substitute(built["record"],
		"sandstone", 60, 25, 5, false)
	check(sub["ok"] and sub["form"] == "near_equivalent"
		and int(sub["loss"]["strength"]) == 30
		and int(sub["loss"]["value"]) == 15
		and int(sub["record"]["support"]) == 60,
		"near material accepted at stated loss")
	check(not Owner.substitute(built["record"],
			"sandstone", 60, 25, 5, true)["ok"],
		"near material no-loss claim refused")
	check(not Owner.substitute(built["record"],
			"mud", 30, 5, 1, false)["ok"],
		"strength loss beyond bound refused")
	var same := Owner.substitute(built["record"],
		"granite", 90, 40, 8, true)
	check(same["ok"] and same["form"] == "exact",
		"identical substitution exact, no loss honest")

	# Flooded and frozen break movement equivalence.
	var wet := Owner.occupy_fluid(dug["record"], 2,
		"liquid")
	check(wet["ok"]
		and Owner.counts_as(wet["record"],
			"movement")["form"] == "near_equivalent",
		"wading depth degrades movement to near")
	var deep := Owner.occupy_fluid(dug["record"], 5,
		"liquid")
	check(deep["ok"]
		and not Owner.counts_as(deep["record"],
			"movement")["counts_as"],
		"flooded tile not passable-equivalent")
	var ice := Owner.occupy_fluid(dug["record"], 3,
		"frozen")
	check(ice["ok"]
		and not Owner.counts_as(ice["record"],
			"movement")["counts_as"]
		and Owner.counts_as(ice["record"],
			"support")["counts_as"],
		"frozen movement broken, support unchanged")
	check(not Owner.occupy_fluid(dug["record"], 8,
			"liquid")["ok"]
		and not Owner.occupy_fluid(dug["record"], 0,
			"liquid")["ok"],
		"out-of-range or dry-wet fluid refused")

	# Collapse and deconstruction break equivalence.
	var collapsed := Owner.break_equivalence(
		built["record"], "collapse")
	check(collapsed["ok"]
		and collapsed["record"]["status"] == "broken"
		and collapsed["record"]["former_class"]
			== "constructed wall"
		and not Owner.counts_as(
			collapsed["record"], "movement")["counts_as"]
		and not Owner.counts_as(
			collapsed["record"], "support")["counts_as"],
		"collapsed retains no former equivalence")
	var decon := Owner.break_equivalence(
		built["record"], "deconstruction")
	check(decon["ok"]
		and decon["successor_class"]
			== "deconstructed floor"
		and not Owner.counts_as(decon["record"],
			"support")["counts_as"],
		"deconstructed successor named, support equivalence gone")
	var decon_tile := Owner.make_tile("floor-9",
		"deconstructed", "floor", "granite", 10, 5, 2)
	check(Owner.counts_as(decon_tile["record"],
			"movement")["counts_as"]
		and not Owner.counts_as(decon_tile["record"],
			"value")["counts_as"]
		and not Owner.counts_as(decon_tile["record"],
			"support")["counts_as"],
		"deconstructed floor movement near only")
	var rubble := Owner.make_tile("rubble-1",
		"collapsed", "floor", "granite", 10, 5, 0)
	for purpose in Owner.PURPOSES:
		check(not Owner.counts_as(rubble["record"],
				purpose)["counts_as"],
			"rubble counts as former for no purpose: "
				+ purpose)
	check(not Owner.break_equivalence(
			collapsed["record"], "damage")["ok"]
		and not Owner.break_equivalence(
			built["record"], "invented")["ok"],
		"re-breaking or unrowed event refused")

	# Contents separate; equivalent tiles with
	# non-equivalent contents never merge.
	var with_item := Owner.attach_contents(
		twin["record"], [{"item": "iron bar"}])
	check(with_item["ok"]
		and with_item["tile_form_unchanged"]
		and Owner.equivalence_between(
			with_item["record"], built["record"],
			"support")["form"] == "exact",
		"contents confer no tile equivalence change")
	check(not Owner.merge_tiles(with_item["record"],
			built["record"])["ok"],
		"equivalent tiles, non-equivalent contents, no merge")
	var twin2 := Owner.attach_contents(
		twin["record"], [{"item": "iron bar"}])
	check(Owner.merge_tiles(with_item["record"],
			twin2["record"])["ok"],
		"exact tiles identical contents may merge")

	# Unknown distinct from broken and non-equivalent.
	var unknown := Owner.unknown_record("tile-x")
	check(unknown["record"]["status"] == "unknown"
		and not Owner.counts_as(unknown["record"],
			"movement")["counts_as"]
		and Owner.equivalence_between(
			unknown["record"], nat["record"],
			"movement")["form"] == "broken",
		"unknown equivalence counts as nothing")

	# Hazards refused, rowed forms accepted.
	for hazard in ["constructed_silently_natural_support",
			"constructed_silently_natural_value",
			"near_material_no_loss",
			"flooded_passable_equivalent",
			"frozen_passable_equivalent",
			"collapsed_retains_equivalence",
			"deconstructed_retains_equivalence",
			"near_presented_exact",
			"tiles_fungible",
			"contents_confer_tile_equivalence",
			"transitive_extension_unrowed",
			"unknown_backfilled_from_resemblance",
			"invented_equivalence"]:
		check(not Owner.resolve_claim(hazard)["ok"],
			"hazard refused " + hazard)
	check(Owner.resolve_claim(
			"purpose_scoped_counts_as")["ok"]
		and Owner.resolve_claim(
			"substitution_at_stated_loss")["ok"],
		"rowed forms accepted")

	# Roundtrip verbatim; forged saves refused.
	var back := Owner.deserialize(
		Owner.serialize(sub["record"]))
	check(back["ok"]
		and back["record"]["material"] == "sandstone"
		and int(back["record"]["support"]) == 60,
		"roundtrip preserves substitution terms verbatim")
	var broken_back := Owner.deserialize(
		Owner.serialize(collapsed["record"]))
	check(broken_back["ok"]
		and broken_back["record"]["status"] == "broken",
		"broken equivalence persists as broken")
	var forged := Owner.serialize(collapsed["record"])
	forged["status"] = "persisting"
	check(not Owner.deserialize(forged)["ok"],
		"broken recorded persisting refused")
	forged = Owner.serialize(built["record"])
	forged["fungible"] = true
	check(not Owner.deserialize(forged)["ok"],
		"tile recorded fungible refused")
	forged = Owner.serialize(unknown["record"])
	forged["material"] = "granite"
	check(not Owner.deserialize(forged)["ok"],
		"unknown carrying a class refused")
	forged = Owner.serialize(sub["record"])
	forged["substituted_from"] = "granite"
	forged["substitution_loss"] = 0
	check(not Owner.deserialize(forged)["ok"],
		"near substitution no loss in save refused")
	check(not Owner.deserialize({"tile_id": "x"})["ok"],
		"missing fields refused")

	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("VERIFY-49.16-2-21-equivalence") >= 1,
		"register row present")

	if fails == 0:
		print("verify_prompt_2_21_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_21_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
