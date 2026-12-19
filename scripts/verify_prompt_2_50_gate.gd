extends SceneTree
## Prompt 2.50 gate: tile retention forms.
## Self-test plus staged in-memory unretained/
## retained/refreshed/stale/decaying/forgotten/
## expired/archived/no-retention legs, PARTIAL
## naming VERIFY-78-01-F16-2-50-retention and
## Prompt 70.73. No fixture files, no save.
const Owner := preload(
	"res://scripts/tile_retention_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func def(s: Dictionary, pid: String,
		surface: String, kind: String,
		source: String, contents: String,
		handling: String) -> Dictionary:
	return Owner.define(s, pid, surface, kind,
		source, pid + " subject",
		"individual_tile", contents,
		"fixed_ticks", 100, "revisited",
		"forgotten_by_rule", handling,
		"record_only")
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 180, "180 rows")
	check(int(v["impossible"]) == 35,
		"35 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var s = Owner.new_state()
	# Every surface: unretained, retained.
	var kinds := ["explored", "explored",
		"designation", "overlay", "explored"]
	var sources := ["tile_definition",
		"exploration_state", "designation_state",
		"designation_state", "viewport_setting"]
	for i in Owner.SURFACES.size():
		var surface: String = Owner.SURFACES[i]
		var pid: String = "surf_" + surface
		check(def(s, pid, surface, kinds[i],
			sources[i], "contents " + surface,
			"released")["ok"],
			"define " + surface)
		check(s["records"][pid]["variant"]
			== "unretained",
			"unretained " + surface)
		var r = Owner.retain(s, pid,
			"record " + surface, sources[i])
		check(r["ok"]
			and r["outcome"] == "retained",
			"retained " + surface)
	# Hazards: unrowed source, unrowed
	# refresh trigger, invented expiry.
	def(s, "hz1", "tile_detail_look_readouts",
		"designation", "designation_state",
		"look tile", "released")
	check(not Owner.retain(s, "hz1", "look",
		"exploration_state")["ok"],
		"unrowed source refused")
	Owner.retain(s, "hz1", "look",
		"designation_state")
	check(not Owner.refresh(s, "hz1",
		"whenever")["ok"],
		"unrowed refresh trigger refused")
	check(not Owner.expire(s, "hz1")["ok"],
		"expiry invented refused")
	check(Owner.refresh(s, "hz1",
		"revisited")["outcome"] == "refreshed",
		"refreshed exact")
	check(not Owner.present_as(s, "hz1",
		"retained")["ok"],
		"refreshed as retained refused")
	# Ageing: stale past duration, decaying
	# past twice, stale never current.
	check(Owner.age(s, "hz1", 101)["outcome"]
		== "stale", "stale exact")
	var sdisp = Owner.display(s, "hz1")
	check(sdisp["outcome"] == "stale"
		and sdisp["text"].begins_with("stale:"),
		"stale displayed stale")
	check(not Owner.present_as(s, "hz1",
		"refreshed")["ok"],
		"stale as current refused")
	check(Owner.age(s, "hz1", 101)["outcome"]
		== "decaying", "decaying exact")
	check(Owner.refresh(s, "hz1",
		"revisited")["outcome"] == "refreshed",
		"decaying refreshed exact")
	check(s["records"]["hz1"]["age"] == 0,
		"refresh resets age")
	# Expire only past rowed duration.
	Owner.age(s, "hz1", 150)
	check(Owner.expire(s, "hz1")["outcome"]
		== "expired", "expired exact")
	check(not Owner.present_as(s, "hz1",
		"refreshed")["ok"],
		"expired as refreshed refused")
	check(not Owner.archive(s, "hz1")["ok"],
		"archived invented refused")
	# Forget only on rowed trigger; forgotten
	# apart from archived.
	def(s, "fg1", "explored_hidden_tile_states",
		"explored", "exploration_state",
		"cavern tile", "released")
	Owner.retain(s, "fg1", "cavern",
		"exploration_state")
	check(not Owner.forget(s, "fg1",
		"whenever")["ok"],
		"unrowed forgetting trigger refused")
	Owner.age(s, "fg1", 150)
	check(Owner.forget(s, "fg1",
		"forgotten_by_rule")["outcome"]
		== "forgotten", "forgotten exact")
	check(not Owner.present_as(s, "fg1",
		"archived")["ok"],
		"forgotten as archived refused")
	# Held stale handling refuses forgetting.
	def(s, "held1", "explored_hidden_tile_states",
		"explored", "exploration_state",
		"deep tile", "held")
	Owner.retain(s, "held1", "deep",
		"exploration_state")
	Owner.age(s, "held1", 150)
	check(not Owner.forget(s, "held1",
		"forgotten_by_rule")["ok"],
		"held stale forget refused")
	check(s["records"]["held1"]["variant"]
		== "stale", "held stays stale")
	# Archived only where rowed.
	def(s, "arc1", "minimap_viewport_memory",
		"archived", "viewport_setting",
		"old viewport", "released")
	Owner.retain(s, "arc1", "viewport",
		"viewport_setting")
	Owner.age(s, "arc1", 150)
	check(Owner.archive(s, "arc1")["outcome"]
		== "archived", "archived exact")
	check(not Owner.present_as(s, "arc1",
		"no_retention")["ok"],
		"archived as no-retention refused")
	# Hazard 1: neighbouring tile silently
	# sharing a refreshed record, held stale,
	# distinguished display.
	def(s, "sh_a", "stockpile_zone_tile_overlays",
		"overlay", "designation_state",
		"workshop", "held")
	def(s, "sh_b", "stockpile_zone_tile_overlays",
		"overlay", "designation_state",
		"stockpile", "held")
	Owner.retain(s, "sh_a", "overlay",
		"designation_state")
	Owner.refresh(s, "sh_a", "revisited")
	var ro = Owner.retain(s, "sh_b", "overlay",
		"designation_state")
	check(ro["ok"] and ro["outcome"] == "stale"
		and ro["shared_with"] == "sh_a",
		"held shared record stale")
	var disp = Owner.display(s, "sh_b")
	check(disp["text"] != "overlay"
		and disp["text"].contains("sh_b"),
		"shared record distinguished")
	check(not Owner.present_as(s, "sh_b",
		"refreshed")["ok"],
		"shared stale as current refused")
	# Sharing handlings: prioritised, merged,
	# returned, left-unretained.
	def(s, "pr_b", "stockpile_zone_tile_overlays",
		"overlay", "designation_state",
		"annex", "prioritised")
	var rp = Owner.retain(s, "pr_b", "overlay",
		"designation_state")
	check(rp["ok"]
		and rp["outcome"] == "retained"
		and s["records"]["pr_b"]["shared_with"]
			== "sh_a",
		"prioritised shared exact")
	check(Owner.display(s, "pr_b")["text"]
		.contains("pr_b"),
		"prioritised distinguished")
	def(s, "mg_b", "stockpile_zone_tile_overlays",
		"overlay", "designation_state",
		"shed", "merged")
	var rm = Owner.retain(s, "mg_b", "overlay",
		"designation_state")
	check(rm["ok"]
		and rm["outcome"] == "retained"
		and s["records"]["mg_b"]["merged_into"]
			== "sh_a", "merged shared exact")
	def(s, "ret_b", "stockpile_zone_tile_overlays",
		"overlay", "designation_state",
		"yard", "returned")
	check(not Owner.retain(s, "ret_b",
		"overlay", "designation_state")["ok"],
		"shared returned refused")
	check(s["records"]["ret_b"]["variant"]
		== "unretained",
		"returned stays unretained")
	def(s, "left_b",
		"stockpile_zone_tile_overlays",
		"overlay", "designation_state",
		"pen", "left_unretained")
	var rl = Owner.retain(s, "left_b", "overlay",
		"designation_state")
	check(rl["ok"]
		and rl["outcome"] == "forgotten"
		and s["records"]["left_b"]["record_name"]
			== "",
		"left unretained shared exact")
	# No-retention explicit, distinct
	# unretained.
	check(Owner.define_no_retention(s, "none1",
		"map_designation_displays")["ok"],
		"no-retention define")
	check(not Owner.retain(s, "none1", "all",
		"tile_definition")["ok"],
		"no-retention retain refused")
	check(not Owner.present_as(s, "none1",
		"unretained")["ok"],
		"no-retention as unretained refused")
	# Definition refusals.
	check(not def(s, "bad1", "nowhere",
		"explored", "tile_definition", "x",
		"held")["ok"], "unrowed surface refused")
	check(not def(s, "bad2",
		"map_designation_displays", "blended",
		"tile_definition", "x", "held")["ok"],
		"unrowed kind refused")
	check(not Owner.define(s, "bad3",
		"map_designation_displays", "explored",
		"invented_source", "x subject",
		"individual_tile", "x", "fixed_ticks",
		100, "revisited", "forgotten_by_rule",
		"held", "record_only")["ok"],
		"unrowed source define refused")
	check(not Owner.define(s, "bad4",
		"map_designation_displays", "explored",
		"tile_definition", "x subject",
		"individual_tile", "x", "fixed_ticks",
		0, "revisited", "forgotten_by_rule",
		"held", "record_only")["ok"],
		"non-positive duration refused")
	# Roundtrip verbatim, stale, archived,
	# expired and forgotten kept.
	var loaded = Owner.load_state(
		Owner.save_state(s))
	check(loaded["ok"]
		and loaded["state"]["records"]["sh_b"] \
			["variant"] == "stale"
		and loaded["state"]["records"]["arc1"] \
			["variant"] == "archived"
		and loaded["state"]["records"]["hz1"] \
			["variant"] == "expired"
		and loaded["state"]["records"]["fg1"] \
			["variant"] == "forgotten",
		"roundtrip preserving variants")
	# Forged saves refused.
	var forged = Owner.save_state(s)
	forged["records"]["none1"]["record_name"] \
		= "all"
	check(not Owner.load_state(forged)["ok"],
		"forged no-retention carrying refused")
	forged = Owner.save_state(s)
	forged["records"]["sh_b"] \
		["display_variant"] = "refreshed"
	check(not Owner.load_state(forged)["ok"],
		"forged stale displayed current")
	forged = Owner.save_state(s)
	forged["records"]["held1"]["variant"] \
		= "archived"
	forged["records"]["held1"] \
		["display_variant"] = "archived"
	check(not Owner.load_state(forged)["ok"],
		"forged stale as archived refused")
	forged = Owner.save_state(s)
	forged["records"]["fg1"]["record_name"] \
		= "cavern"
	check(not Owner.load_state(forged)["ok"],
		"forged forgotten carrying refused")
	forged = Owner.save_state(s)
	forged["records"]["hz1"]["age"] = 50
	check(not Owner.load_state(forged)["ok"],
		"forged expired within duration")
	forged = Owner.save_state(s)
	forged["records"]["ret_b"]["record_name"] \
		= "overlay"
	check(not Owner.load_state(forged)["ok"],
		"forged unretained carrying refused")
	# Register row exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count(
		"ID: VERIFY-78-01-F16-2-50-retention")
		== 1, "register row exactly once")
	if fails == 0:
		print("verify_prompt_2_50_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_50_gate FAIL ",
			fails)
	quit(1 if fails > 0 else 0)
