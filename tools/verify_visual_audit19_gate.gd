extends SceneTree
const TitleRenderer = preload("res://scripts/title_renderer.gd")
const WorldGen = preload("res://scripts/world_generation.gd")
const SiteSel = preload("res://scripts/site_selection.gd")
## Visual audit #19 gate (650 implemented, PARTIAL): 47 OSDF screens
## fresh 1600x900 vs genuine audit4 panels same grid/window/scale,
## 41 paired sheets viewed element-by-element + census/diff vs
## genuine and audit18 (diff.json). Most screens byte-identical to
## audit18; changed: title subtitle sample, look, civ map, rooms,
## hotkeys, air +1..+6 (staged canopy recalibration), welcome,
## embark site. Exact zero-diff genuine panes unchanged (locations
## right, units right, *PAUSED*, dividers, title pane).
## Fixed at root: civ/world map seeded scene rendered an invented
## straight ocean/land split (cyan 4.42 / green 9.08, no sites);
## now generates real Step 2 fields for the seed and renders
## fields+sites. PARTIAL named: flora greener/denser than genuine
## scene (green 5.97 vs 2.20, yellow 0.12 vs 1.29, biome/season
## confounded, no blind retune), air teal bg 50.7 vs 18.35 at +2
## (flat seeded surface vs genuine relief), canopy colours sparse
## vs genuine red/purple autumn mix, seeded content/date/names,
## look names, welcome wrap. No PASS over visible diff.
func _init() -> void:
	call_deferred("_run")
func _run() -> void:
	var fails: Array[String] = []
	if TitleRenderer.SUBTITLE_FIRST.size() != 5: fails.append("subtitle first pool")
	if TitleRenderer.SUBTITLE_SECOND.size() != 10: fails.append("subtitle second pool 5x10")
	var src := FileAccess.get_file_as_string("res://scripts/fortress_renderer.gd")
	for needle in ["WorldGenMap.generate(",
			"WorldGenMap.basic_params({\"size_idx\": 2})",
			"_seeded_world_section = WorldGenMap.record_section(gen_state)"]:
		if not src.contains(needle): fails.append("missing: " + needle)
	if src.contains("mx > mw / 3"): fails.append("invented ocean/land split remains")
	# Generated seeded world must be a real varied field, not a split.
	var state: Dictionary = WorldGen.generate(
		WorldGen.basic_params({"size_idx": 2}), 1337)
	var section: Dictionary = WorldGen.record_section(state)
	if not SiteSel.has_fields(section): fails.append("seeded world fields")
	var tallies: Dictionary = section.get("tallies", {})
	var kinds := 0
	for k in tallies:
		if k not in ["land_tiles", "ocean_tiles"] and int(tallies[k]) > 0:
			kinds += 1
	if kinds < 4: fails.append("seeded world biome kinds %d" % kinds)
	if int(tallies.get("ocean_tiles", 0)) <= 0: fails.append("no ocean")
	if int(tallies.get("land_tiles", 0)) <= 0: fails.append("no land")
	print("AUDIT19 seeded_world_kinds=", kinds, " tallies=", tallies)
	if fails.is_empty():
		print("verify_visual_audit19_gate PASS PARTIAL")
	else:
		for f in fails: print("FAIL ", f)
		print("verify_visual_audit19_gate FAIL")
	quit(0 if fails.is_empty() else 1)
