extends SceneTree
## Prompt 2.48 gate: tile scope forms.
## Self-test plus staged in-memory unscoped/
## global/local/conditional/included/excluded/
## nested/ambiguous/no-scope legs, PARTIAL
## naming VERIFY-76-01-F16-2-48-scope and
## Prompt 70.71. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_scope_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func def(s: Dictionary, pid: String,
		surface: String, kind: String,
		source: String, contents: String,
		handling: String) -> Dictionary:
	var inc := "tile_inclusion"
	var exc := "tile_exclusion"
	match source:
		"designation_state":
			inc = "designation_inclusion"
			exc = "designation_exclusion"
		"footprint_definition":
			inc = "footprint_inclusion"
			exc = "footprint_exclusion"
		"visibility_state":
			inc = "visibility_inclusion"
			exc = "visibility_exclusion"
	return Owner.define(s, pid, surface, kind,
		source, pid + " subject",
		"individual_tile", contents, inc, exc,
		"scope_changed", handling, "scope_only")
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 180, "180 rows")
	check(int(v["impossible"]) == 30,
		"30 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: unscoped, included, then
	# its rowed kind presented.
	var kinds := ["global", "local",
		"conditional", "local", "global"]
	var sources := ["tile_definition",
		"tile_definition", "designation_state",
		"footprint_definition",
		"visibility_state"]
	var incs := ["tile_inclusion",
		"tile_inclusion", "designation_inclusion",
		"footprint_inclusion",
		"visibility_inclusion"]
	for i in Owner.SURFACES.size():
		var surface: String = Owner.SURFACES[i]
		var pid: String = "surf_" + surface
		check(def(s, pid, surface, kinds[i],
			sources[i], "contents " + surface,
			"held")["ok"], "define " + surface)
		check(s["scopes"][pid]["variant"]
			== "unscoped", "unscoped " + surface)
		var r = Owner.scope(s, pid,
			"scope " + surface, sources[i],
			incs[i])
		check(r["ok"]
			and r["outcome"] == "included",
			"included " + surface)
		check(Owner.present_kind(s, pid,
			kinds[i])["outcome"] == kinds[i],
			kinds[i] + " " + surface)
	# Conditional never global.
	check(not Owner.present_as(s,
		"surf_designation_overlay",
		"global")["ok"],
		"conditional as global refused")
	# Hazards: unrowed source, unrowed
	# inclusion rule, invented kind.
	def(s, "hz1", "cursor_tile", "local",
		"tile_definition", "cursor", "held")
	check(not Owner.scope(s, "hz1", "near",
		"designation_state",
		"tile_inclusion")["ok"],
		"unrowed source refused")
	check(not Owner.scope(s, "hz1", "near",
		"tile_definition",
		"designation_inclusion")["ok"],
		"unrowed inclusion rule refused")
	Owner.scope(s, "hz1", "near",
		"tile_definition", "tile_inclusion")
	check(not Owner.present_kind(s, "hz1",
		"excluded")["ok"],
		"excluded invented refused")
	check(Owner.present_kind(s, "hz1",
		"local")["outcome"] == "local",
		"local exact")
	# Excluded kind only where rowed; excluded
	# never displayed included (hazard 1).
	def(s, "excl1", "designation_overlay",
		"excluded", "designation_state",
		"dig site", "held")
	var re = Owner.scope(s, "excl1", "mining",
		"designation_state",
		"designation_inclusion")
	check(re["ok"] and re["outcome"] == "excluded",
		"excluded kind exact")
	var edisp = Owner.display(s, "excl1")
	check(edisp["outcome"] == "excluded"
		and edisp["text"].begins_with("excluded:"),
		"excluded displayed excluded")
	check(not Owner.present_as(s, "excl1",
		"included")["ok"],
		"excluded as included refused")
	# Exclude/include cycle only on rowed rules
	# and trigger.
	check(not Owner.exclude(s, "hz1",
		"designation_exclusion",
		"scope_changed")["ok"],
		"excluded contrary to rows refused")
	check(not Owner.exclude(s, "hz1",
		"tile_exclusion", "whenever")["ok"],
		"unrowed change trigger refused")
	check(Owner.exclude(s, "hz1",
		"tile_exclusion",
		"scope_changed")["outcome"]
		== "excluded", "exclude exact")
	check(Owner.display(s, "hz1")["outcome"]
		== "excluded",
		"excluded tile not displayed included")
	check(not Owner.include(s, "hz1",
		"tile_inclusion", "whenever")["ok"],
		"include without trigger refused")
	check(Owner.include(s, "hz1",
		"tile_inclusion",
		"scope_changed")["outcome"]
		== "included", "include exact")
	# Change scope only on rowed trigger;
	# previous scope kept.
	check(not Owner.change_scope(s, "hz1",
		"far", "whenever",
		"tile_definition")["ok"],
		"change without trigger refused")
	var rc = Owner.change_scope(s, "hz1",
		"far", "scope_changed",
		"tile_definition")
	check(rc["ok"]
		and rc["outcome"] == "included"
		and rc["previous_scope"] == "near",
		"scope changed exact")
	# Hazard 1: neighbouring tile silently
	# sharing an inclusion, held ambiguous,
	# distinguished display.
	def(s, "sh_a", "footprint_tiles", "local",
		"footprint_definition", "workshop",
		"held")
	def(s, "sh_b", "footprint_tiles", "local",
		"footprint_definition", "stockpile",
		"held")
	Owner.scope(s, "sh_a", "footprint",
		"footprint_definition",
		"footprint_inclusion")
	Owner.present_kind(s, "sh_a", "local")
	var ro = Owner.scope(s, "sh_b", "footprint",
		"footprint_definition",
		"footprint_inclusion")
	check(ro["ok"]
		and ro["outcome"] == "ambiguous"
		and ro["nested_with"] == "sh_a",
		"held shared inclusion ambiguous")
	var disp = Owner.display(s, "sh_b")
	check(disp["text"] != "footprint"
		and disp["text"].contains("sh_b"),
		"shared inclusion distinguished")
	check(not Owner.present_as(s, "sh_b",
		"unscoped")["ok"],
		"ambiguous as unscoped refused")
	# Nest handlings: prioritised, merged,
	# returned, left-unscoped.
	def(s, "pr_b", "footprint_tiles", "local",
		"footprint_definition", "annex",
		"prioritised")
	Owner.scope(s, "pr_b", "annex scope",
		"footprint_definition",
		"footprint_inclusion")
	var rp = Owner.nest(s, "pr_b", "footprint",
		"footprint_definition")
	check(rp["ok"] and rp["outcome"] == "nested"
		and s["scopes"]["pr_b"]["nested_with"]
			== "sh_a",
		"prioritised nested exact")
	check(not Owner.present_as(s, "pr_b",
		"unscoped")["ok"],
		"nested as unscoped refused")
	def(s, "mg_b", "footprint_tiles", "local",
		"footprint_definition", "shed", "merged")
	Owner.scope(s, "mg_b", "shed scope",
		"footprint_definition",
		"footprint_inclusion")
	var rm = Owner.nest(s, "mg_b", "footprint",
		"footprint_definition")
	check(rm["ok"] and rm["outcome"] == "nested"
		and s["scopes"]["mg_b"]["merged_into"]
			== "sh_a", "merged nested exact")
	def(s, "ret_b", "footprint_tiles", "local",
		"footprint_definition", "yard",
		"returned")
	Owner.scope(s, "ret_b", "yard scope",
		"footprint_definition",
		"footprint_inclusion")
	check(not Owner.nest(s, "ret_b", "footprint",
		"footprint_definition")["ok"],
		"nested returned refused")
	check(s["scopes"]["ret_b"]["variant"]
		== "included",
		"returned stays included")
	def(s, "left_b", "footprint_tiles", "local",
		"footprint_definition", "pen",
		"left_unscoped")
	Owner.scope(s, "left_b", "pen scope",
		"footprint_definition",
		"footprint_inclusion")
	var rl = Owner.nest(s, "left_b", "footprint",
		"footprint_definition")
	check(rl["ok"] and rl["outcome"] == "nested"
		and s["scopes"]["left_b"]["scope_name"]
			== "",
		"left unscoped nested exact")
	check(Owner.display(s, "left_b")["outcome"]
		== "nested",
		"left unscoped displayed nested")
	# Nest without a parent holder refused.
	check(not Owner.nest(s, "ret_b", "nowhere",
		"footprint_definition")["ok"],
		"parentless nest refused")
	# No-scope explicit, distinct unscoped.
	check(Owner.define_no_scope(s, "none1",
		"map_tile_display")["ok"],
		"no-scope define")
	check(not Owner.scope(s, "none1", "all",
		"tile_definition",
		"tile_inclusion")["ok"],
		"no-scope scope refused")
	check(not Owner.present_as(s, "none1",
		"unscoped")["ok"],
		"no-scope as unscoped refused")
	# Definition refusals.
	check(not def(s, "bad1", "nowhere", "local",
		"tile_definition", "x", "held")["ok"],
		"unrowed surface refused")
	check(not def(s, "bad2", "cursor_tile",
		"blended", "tile_definition", "x",
		"held")["ok"], "unrowed kind refused")
	check(not Owner.define(s, "bad3",
		"cursor_tile", "local",
		"invented_source", "x subject",
		"individual_tile", "x", "tile_inclusion",
		"tile_exclusion", "scope_changed",
		"held", "scope_only")["ok"],
		"unrowed source define refused")
	# Roundtrip verbatim, conditional, nested
	# and changed scope kept.
	var loaded = Owner.load_state(
		Owner.save_state(s))
	check(loaded["ok"]
		and loaded["state"]["scopes"] \
			["surf_designation_overlay"] \
			["variant"] == "conditional"
		and loaded["state"]["scopes"]["mg_b"] \
			["variant"] == "nested"
		and loaded["state"]["scopes"]["hz1"] \
			["scope_name"] == "far"
		and loaded["state"]["scopes"]["excl1"] \
			["variant"] == "excluded",
		"roundtrip preserving variants")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["scopes"]["none1"]["scope_name"] = "all"
	check(not Owner.load_state(forged)["ok"],
		"forged no-scope carrying refused")
	forged = Owner.save_state(s)
	forged["scopes"]["surf_designation_overlay"] \
		["variant"] = "global"
	check(not Owner.load_state(forged)["ok"],
		"forged conditional as global refused")
	forged = Owner.save_state(s)
	forged["scopes"]["surf_designation_overlay"] \
		["display_kind"] = "global"
	check(not Owner.load_state(forged)["ok"],
		"forged conditional displayed global")
	forged = Owner.save_state(s)
	forged["scopes"]["hz1"]["scope_name"] = "near"
	check(not Owner.load_state(forged)["ok"],
		"forged scope reverting refused")
	forged = Owner.save_state(s)
	forged["scopes"]["mg_b"]["nested_with"] = ""
	check(not Owner.load_state(forged)["ok"],
		"forged nested dropped refused")
	forged = Owner.save_state(s)
	forged["scopes"]["hz1"]["variant"] = "excluded"
	check(not Owner.load_state(forged)["ok"],
		"forged excluded invented refused")
	forged = Owner.save_state(s)
	forged["scopes"]["excl1"]["variant"] \
		= "included"
	check(not Owner.load_state(forged)["ok"],
		"forged excluded as included refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-76-01-F16-2-48-scope")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_48_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_48_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
