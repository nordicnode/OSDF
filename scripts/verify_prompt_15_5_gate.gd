extends SceneTree
## Prompt 15.5 gate PARTIAL: disclosure rows complete, negative
## assertions (hidden name, sealed contents, exact temperature must
## not appear), mouse parity, no knowledge change, register once.
## VRF-15.5-look-disclosure open: PARTIAL, never pass.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var D = load("res://scripts/look_disclosure.gd")
	if not D.validate().is_empty(): fails += 1; lines.append("validate " + str(D.validate()))
	# Staged engraving naming hidden figure: name must not appear.
	var eng: String = D.image_text("engraving", "Zuglar the Hidden burns HiddenSite", ["Zuglar the Hidden", "HiddenSite"])
	lines.append("engraving=" + eng)
	if eng.contains("Zuglar") or eng.contains("HiddenSite"): fails += 1; lines.append("engraving leak")
	# Sealed container secret-bearing item must not appear.
	if not D.container_contents(false, ["The Secret Tome"]).is_empty(): fails += 1; lines.append("sealed leak")
	if D.container_contents(true, ["rope", "bucket"]).size() != 2: fails += 1; lines.append("open list")
	# Fluid precision: depth exact cites 15.4, temperature not exact.
	var N = load("res://scripts/look_naming.gd")
	if not N.tile_line("granite", "floor", 5, "magma", "", false, "").contains("5/7 magma"): fails += 1; lines.append("fluid depth")
	if D.temperature_text(12000).contains("12000"): fails += 1; lines.append("temp leak")
	# Mouse parity: hover teaches no more than loo[k].
	if D.hover_text("statue", "Zuglar stands", ["Zuglar"]) != D.image_text("statue", "Zuglar stands", ["Zuglar"]): fails += 1; lines.append("hover parity")
	# Viewing teaches nothing interim; repeat viewing same.
	if D.knowledge_change_on_view("engraving") != "none": fails += 1; lines.append("knowledge")
	# Live entries still work, no fixture leak into play world.
	CP437.init_palette(); InitConfig.init_config()
	var sim = Simulation.new(15515)
	var renderer = FortressRenderer.new()
	var ents: Array = LookMode.entries(sim, renderer, sim.world.camp_x, sim.world.camp_y, sim.world.surface_z)
	lines.append("entries=%d" % ents.size())
	if ents.is_empty(): fails += 1; lines.append("no entries")
	var reg: String = FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	if reg.count("ID: VRF-15.5-look-disclosure") != 1: fails += 1; lines.append("register")
	print("verify_prompt_15_5_gate %s fails=%d" % ["PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines: print("  " + l)
	quit(1 if fails > 0 else 0)
