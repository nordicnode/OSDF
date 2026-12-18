extends SceneTree

## Prompt 8.9 headless gate: name forms, charset, composite clip, rename
## timing, regeneration inertness, load identity, field geometry.
## Run: godot --headless --path . --script tests/test_prompt_8_9.gd

var failures: Array[String] = []
var passed: int = 0


func check(cond: bool, label: String) -> void:
	if cond:
		passed += 1
		print("PASS ", label)
	else:
		failures.append(label)
		print("FAIL ", label)


func _init() -> void:
	# --- Name-form table ---
	var citizen := {"unit_class": "adult_citizen", "first_name": "Urist", "surname": "Ironpick", "profession": "Miner"}
	check(NameForms.render(citizen, "announcement") == "Urist Ironpick, Miner", "citizen announcement comma form")
	check(NameForms.render(citizen, "units") == "Urist Ironpick", "citizen [u] bare")
	check(NameForms.render(citizen, "legends") == "Urist Ironpick", "citizen legends bare")
	var nick := citizen.duplicate()
	nick["nickname"] = "Pick"
	nick["custom_profession"] = "Metalcrafter"
	check(NameForms.render(nick, "cancellation") == "Pick Ironpick, Metalcrafter", "nickname+custom composite")
	check(NameForms.render(nick, "legends") == "Urist Ironpick", "nickname/custom never legends")
	var child := {"unit_class": "child", "first_name": "Ablel", "surname": "Ironpick", "profession": "Miner", "nickname": "Pup"}
	check(NameForms.render(child, "announcement") == "Pup Ironpick", "child bare name, never profession")
	check(NameForms.render({"unit_class": "baby", "first_name": "Ablel", "surname": "Ironpick", "nickname": "Pup"}, "look") == "Ablel Ironpick", "baby never nickname/profession")
	check(NameForms.render({"unit_class": "pet", "first_name": "Mistem", "species": "cat"}, "look") == "Mistem, cat", "pet look species")
	check(NameForms.render({"unit_class": "wild_animal", "species": "badger"}, "announcement") == "the badger", "wild animal article")
	check(NameForms.render({"unit_class": "named_wild_animal", "first_name": "Rith", "species": "badger"}, "look") == "Rith", "named wild bare")
	check(NameForms.render({"unit_class": "corpse", "first_name": "Urist", "surname": "Ironpick", "named_citizen": true}, "look") == "Urist Ironpick's corpse", "named corpse")
	check(NameForms.render({"unit_class": "corpse", "species": "badger"}, "reports") == "badger corpse", "species corpse")
	var noble := {"unit_class": "noble", "first_name": "Doren", "surname": "Stonebeard", "profession": "Miner", "title": "Baron"}
	check(NameForms.render(noble, "announcement") == "Doren Stonebeard, Baron", "noble title beats profession")
	check(NameForms.render({"unit_class": "adult_citizen", "first_name": "Urist", "surname": "Ironpick", "profession": ""}, "announcement") == "Urist Ironpick", "no profession no comma/Peasant")
	check(NameForms.render({"unit_class": "ghost", "first_name": "", "profession": "Cheesemaker"}, "announcement") == "Ghostly Cheesemaker", "unnamed ghost prefix")
	check(NameForms.render({"unit_class": "visitor", "first_name": "Human", "surname": "Spearman", "profession": "Spearman", "species": "Human", "species_prefix": true}, "announcement") == "Human Spearman, Human Spearman", "visitor species prefix row only")
	check(NameForms.render(citizen, "bogus_surface") == "", "untabled surface defect empty")

	# --- Composite clip exact strings (narrowest surface 32, and 48) ---
	var a32 := "A".repeat(32)
	var b32 := "B".repeat(32)
	var c32 := "C".repeat(32)
	check(NameForms.render_narrow_composite(a32, b32, c32, 32) == a32, "max composite width32 exact: nickname survives")
	check(NameForms.render_narrow_composite(a32, b32, c32, 48) == a32 + " " + "B".repeat(15), "max composite width48 exact: custom clipped first, surname second")
	check(NameForms.render_narrow_title("N".repeat(20), "T".repeat(32), 32) == "N".repeat(20) + ", " + "T".repeat(10), "max title width32 exact: title clips first")
	check(NameForms.render_year(125) == "125" and NameForms.render_year(10000, 4) == "1000", "year bare integer + column hard cut")

	# --- Charset / entry failure ---
	check(bool(NameForms.validate_entry("nickname", "Pick-2 O'Brien", "")["ok"]), "charset accepts hyphen apostrophe digit")
	check(not bool(NameForms.validate_entry("nickname", "Pïck", "old")["ok"]), "diacritic refused visibly")
	check(not bool(NameForms.validate_entry("nickname", "Pick!", "old")["ok"]), "punctuation refused")
	check(bool(NameForms.validate_entry("macro_name", "dig_stairs-2", "")["ok"]), "macro underscore accepted")
	check(not bool(NameForms.validate_entry("macro_name", ".hidden", "old")["ok"]), "macro leading dot refused")
	check(not bool(NameForms.validate_entry("macro_name", "a/b", "old")["ok"]), "macro slash refused")
	var flood := NameForms.validate_entry("nickname", "A".repeat(100), "old")
	check(not bool(flood["ok"]) and str(flood["value"]) == "old", "paste flood refused whole, previous kept")
	var ctrl := NameForms.validate_entry("nickname", "Pi\u0007ck", "old")
	check(not bool(ctrl["ok"]) and str(ctrl["value"]) == "old", "control byte refused, never stored")
	check(str(NameForms.validate_entry("nickname", "", "Pick")["value"]) == "", "empty nickname clears")
	check(not bool(NameForms.validate_entry("fortress_name", "", "Cragwatch")["ok"]), "empty fortress refused keep previous")
	var twin := NameForms.validate_entry("nickname", "pick", "", ["Pick"])
	check(bool(twin["ok"]) and str(twin["display"]) == "pick (2)", "normalisation twin shown disambiguator")
	check(str(NameForms.validate_entry("nickname", "  Pick  ", "")["value"]) == "Pick", "edges trimmed")
	check(str(NameForms.validate_entry("nickname", "Pi  ck", "")["value"]) == "Pi  ck", "internal double space preserved")

	# --- TextEntry integration: maxima + charset ---
	check(TextEntry.get_max_len("dwarf_nickname") == 32, "TextEntry nickname max 32")
	check(TextEntry.get_max_len("macro_name") == 32, "TextEntry macro max 32")
	check(TextEntry.has_field("movie_name") and TextEntry.get_max_len("movie_name") == 32, "TextEntry movie field 32")
	check(TextEntry.is_char_allowed("-", "name_text") and not TextEntry.is_char_allowed("ä", "name_text"), "TextEntry name charset")
	check(TextEntry.is_char_allowed("_", "filename_text") and not TextEntry.is_char_allowed("/", "filename_text"), "TextEntry filename charset")

	# --- Rename timing both orders ---
	var s1 = NameForms.RenameSession.new("Urist")
	s1.open_field()
	check(s1.sim_paused_by_field, "field holds sim paused")
	s1.confirm_rename("Pick", 10)
	check(s1.mint_announcement(10) == "Urist", "mint same tick before boundary keeps old")
	check(s1.mint_announcement(11) == "Pick", "mint at boundary carries new")
	var s2 = NameForms.RenameSession.new("Urist")
	check(s2.mint_announcement(10) == "Urist", "mint before rename old")
	s2.confirm_rename("Pick", 10)
	check(s2.mint_announcement(11) == "Pick", "rename then boundary new")

	# --- Regeneration inert: 100 regen + cancel, world hash identical ---
	var world_rng := SeededRng.new(4242, 1)
	var world_before := [world_rng.s0, world_rng.s1, world_rng.s2, world_rng.s3, world_rng.calls]
	var nonsim := SeededRng.new(99, 7)
	var nonsim_before := [nonsim.s0, nonsim.s1, nonsim.s2, nonsim.s3, nonsim.calls]
	var regen = NameForms.RegenSession.new("Cragwatch")
	regen.open_field(nonsim)
	for i in range(100):
		regen.regenerate(nonsim)
	check(regen.cancel(nonsim) == "Cragwatch", "cancel restores prior name")
	check([nonsim.s0, nonsim.s1, nonsim.s2, nonsim.s3, nonsim.calls] == nonsim_before, "cancel restores stream position")
	check([world_rng.s0, world_rng.s1, world_rng.s2, world_rng.s3, world_rng.calls] == world_before, "world hash identical after 100 regen+cancel")

	# --- Load identity: over-long + inadmissible fixture ---
	var stored := {"kind": "custom", "bytes": PackedByteArray([80, 105, 0x84, 99, 107, 33, 65, 66, 67, 68]), "length": 10}
	var loaded := NameForms.load_display(stored, "nickname", 4)
	check((loaded["stored_bytes"] as PackedByteArray) == stored["bytes"], "load stored bytes unchanged")
	check(str(loaded["display"]) == "Pi?c", "load pinned substitution + display truncation")
	check(str(loaded["edit_value"]).length() == 10, "edit starts from preserved value, round-trip identity")
	var dis := NameForms.disambiguate_displays(["Pi?ck", "Pi?ck"])
	check(dis[0] == "Pi?ck" and dis[1] == "Pi?ck (2)", "collision disambiguator, never merge")

	# --- Field geometry window/cursor ---
	var text32 := "ABCDEFGHIJKLMNOPQRSTUVWXYZ012345"
	var w1 := NameForms.field_window(text32, 32, 10, 0)
	check(str(w1["visible"]) == "XYZ012345 " and int(w1["cursor_col"]) == 9, "window end cursor visible")
	var w2 := NameForms.field_window(text32, 0, 10, int(w1["offset"]))
	check(str(w2["visible"]) == "ABCDEFGHIJ" and int(w2["cursor_col"]) == 0, "window start minimum offset")
	var w3 := NameForms.field_window(text32, 15, 10, 0)
	check(int(w3["offset"]) == 6 and int(w3["cursor_col"]) == 9, "window middle minimum scroll no recentre")

	print("=== Prompt 8.9 gate: %d passed, %d failed ===" % [passed, failures.size()])
	print("PARTIAL: discharged 0, carried 205 (191 prior + 14 VRF-8.9 rows)")
	quit(1 if failures.size() > 0 else 0)
