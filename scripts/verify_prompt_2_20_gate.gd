extends SceneTree

## Prompt 2.20 gate: tile provenance forms. Self-test
## plus staged in-memory original, copied, inherited,
## acquired, forged and provenance-lost legs per
## surface, PARTIAL naming
## VERIFY-48.16-2-20-provenance and Prompt 70.43.
## No fixture files written, no player save touched.

const Owner := preload("res://scripts/tile_provenance_forms.gd")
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
	check(int(v["rows"]) == 216, "216 census rows")
	check(int(v["impossible"]) == 6, "6 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")

	# Natural original: layer and vein attribution.
	var nat := Owner.make_record("tile-1", "natural",
		"granite", "layer-3", "vein-7", "worldgen")
	check(nat["ok"]
		and nat["record"]["copy_status"] == "original"
		and nat["record"]["copy_generation"] == 0
		and Owner.claim_origin(nat["record"],
			"natural")["ok"],
		"natural original claims natural origin")
	check(not Owner.make_record("", "natural",
		"granite", "", "", "x")["ok"]
		and not Owner.make_record("t", "invented",
			"granite", "", "", "x")["ok"],
		"unrowed origin refused")

	# Digging: dug material keeps layer and vein.
	var dug := Owner.derive(nat["record"], "digging",
		"stone-1", "miner-a")
	check(dug["ok"]
		and dug["record"]["origin_kind"] == "dug"
		and dug["record"]["layer"] == "layer-3"
		and dug["record"]["vein"] == "vein-7"
		and dug["record"]["chain"].size() == 2
		and dug["record"]["inherited"].has("vein")
		and dug["record"]["acquired"].has("dug"),
		"dug material keeps layer and vein attribution")
	check(not Owner.claim_origin(dug["record"],
		"natural")["ok"],
		"dug stone is not natural tile origin")

	# Construction: built origin distinct from natural
	# even where material matches; forgery detected.
	var built := Owner.derive(dug["record"],
		"construction", "wall-1", "mason-a")
	check(built["ok"]
		and built["record"]["origin_kind"] == "constructed"
		and built["record"]["material"] == "granite"
		and built["record"]["chain"].size() == 3,
		"constructed tile attributed to material and builder")
	var forged_claim := Owner.claim_origin(
		built["record"], "natural")
	check(not forged_claim["ok"]
		and bool(forged_claim.get("forged", false)),
		"rebuilt tile forging natural origin detected")

	# Deconstruction: recovered material is not a fresh
	# original; construction lineage retained.
	var rec := Owner.derive(built["record"],
		"deconstruction", "stone-2", "mason-a")
	check(rec["ok"]
		and rec["record"]["origin_kind"] == "deconstructed"
		and rec["record"]["chain"].size() == 4
		and not Owner.claim_origin(rec["record"],
			"natural")["ok"],
		"deconstructed material never fresh original")

	# Collapse: rubble derives from structure, inherited
	# material distinct from acquired collapse state.
	var rubble := Owner.derive(built["record"],
		"collapse", "rubble-1", "support-removal")
	check(rubble["ok"]
		and rubble["record"]["origin_kind"] == "collapsed"
		and rubble["record"]["layer"] == "layer-3"
		and rubble["record"]["acquired"].has("collapsed")
		and rubble["record"]["inherited"].has("material"),
		"rubble inherits material, acquires collapse state")

	# Fluid occupation and contents: separate lineage,
	# never merged into the tile record.
	var fluid := Owner.make_record("fluid-1", "fluid",
		"water", "", "", "river-source")
	var item := Owner.make_record("item-1", "contents",
		"iron", "layer-5", "vein-9", "smelter")
	var attached := Owner.attach_contents(
		nat["record"], [fluid["record"], item["record"]])
	check(attached["ok"] and not attached["merged"]
		and attached["contents"][0]["source"] \
			== "river-source"
		and attached["contents"][1]["vein"] == "vein-9"
		and attached["tile"]["vein"] == "vein-7",
		"contents and fluid provenance separate from tile")
	check(not Owner.attach_contents(nat["record"],
		[nat["record"]])["ok"],
		"contents lineage merging into tile refused")

	# Copied versus original: generation increments,
	# copy never presented original.
	var copy1 := Owner.copy_record(built["record"],
		"wall-copy")
	check(copy1["ok"]
		and copy1["record"]["copy_status"] == "copied"
		and copy1["record"]["copy_generation"] == 1,
		"copy carries generation 1")
	var copy2 := Owner.copy_record(copy1["record"],
		"wall-copy-2")
	check(copy2["record"]["copy_generation"] == 2,
		"copy of copy generation 2")

	# Lost versus unknown: distinct representations.
	var lost := Owner.lose_provenance(built["record"],
		"records destroyed")
	check(lost["ok"]
		and lost["record"]["lineage_status"] == "lost"
		and lost["record"]["loss_reason"] \
			== "records destroyed"
		and lost["record"]["chain"].is_empty(),
		"provenance loss explicit marker")
	var unknown := Owner.unknown_record("tile-x", "granite")
	check(unknown["record"]["lineage_status"] == "unknown"
		and unknown["record"]["origin_kind"] == "unknown"
		and not unknown["record"].has("loss_reason"),
		"unknown provenance distinct from lost")
	check(not Owner.derive(lost["record"], "digging",
		"s", "miner")["ok"]
		and not Owner.copy_record(unknown["record"],
			"s")["ok"]
		and not Owner.claim_origin(lost["record"],
			"natural")["ok"],
		"no genuine lineage from lost or unknown")

	# Hazards refused, rowed forms accepted.
	for hazard in ["rebuilt_tile_natural_origin",
			"constructed_tile_natural_origin",
			"dug_material_unattributed",
			"deconstructed_fresh_original",
			"contents_lineage_merged_into_tile",
			"fluid_lineage_merged_into_tile",
			"copied_presented_original",
			"lost_presented_unknown",
			"unknown_presented_lost",
			"inherited_collapsed_with_acquired",
			"invented_provenance"]:
		check(not Owner.resolve_claim(hazard)["ok"],
			"hazard refused " + hazard)
	check(Owner.resolve_claim("derived_with_chain")["ok"]
		and Owner.resolve_claim(
			"separate_contents_provenance")["ok"],
		"rowed forms accepted")

	# Roundtrip verbatim; forged saves refused.
	var back := Owner.deserialize(
		Owner.serialize(built["record"]))
	check(back["ok"]
		and back["record"]["chain"].size() == 3
		and back["record"]["vein"] == "vein-7",
		"roundtrip preserves lineage verbatim")
	var lost_back := Owner.deserialize(
		Owner.serialize(lost["record"]))
	check(lost_back["ok"]
		and lost_back["record"]["lineage_status"] == "lost",
		"rowed loss persists as loss, never unknown")
	var forged_save := Owner.serialize(built["record"])
	forged_save["origin_kind"] = "natural"
	check(not Owner.deserialize(forged_save)["ok"],
		"forged natural origin in save refused")
	forged_save = Owner.serialize(copy1["record"])
	forged_save["copy_generation"] = 0
	check(not Owner.deserialize(forged_save)["ok"],
		"copied with generation zero refused")
	forged_save = Owner.serialize(lost["record"])
	forged_save["source"] = "mason-a"
	check(not Owner.deserialize(forged_save)["ok"],
		"lost carrying attribution refused")
	forged_save = Owner.serialize(unknown["record"])
	forged_save["origin_kind"] = "natural"
	check(not Owner.deserialize(forged_save)["ok"],
		"unknown carrying origin refused")
	check(not Owner.deserialize({"thing_id": "x"})["ok"],
		"missing fields refused")

	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("VERIFY-48.16-2-20-provenance") >= 1,
		"register row present")

	if fails == 0:
		print("verify_prompt_2_20_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_20_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
