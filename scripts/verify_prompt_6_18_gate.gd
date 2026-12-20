extends SceneTree
## Prompt 6.18 gate PASS PARTIAL: census
## 3 classes x 5 transitions full tuple,
## genuine species material rule exact,
## designation follows organism never occupant,
## products inherit material only.
const Owner := preload(
	"res://scripts/plant_identity.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 15, "census 15")
	for r in rows:
		for k in ["entity_class",
				"identity_key_form",
				"identity_form", "parts",
				"transition", "applicable",
				"heir_rule", "reference_fates",
				"id_reuse", "stale_presentation",
				"feedback", "verify", "label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
		for ref in Owner.REFERENCES:
			check(r["reference_fates"].has(ref),
				"fate row " + ref)
			check(r["reference_fates"][ref] in
				["follow", "tombstone",
				"drop_with_notice"],
				"fate vocabulary")
	# Genuine species material census exact.
	check(Owner.WOOD_SPECIES == 70,
		"70 wood species")
	check(Owner.NO_WOOD_SPECIES == 2,
		"2 no-wood species")
	check(Owner.GRASS_SPECIES == 40,
		"40 grass species")
	# Identity form: tree one entity with parts,
	# never one-and-many mixture.
	var tree_growth: Dictionary = Owner.row(
		"tree", "growth")
	check(tree_growth["ok"]
		and tree_growth["identity_form"]
		== "single entity with parts",
		"tree single entity")
	check(tree_growth["reference_fates"]
		["designation"] == "follow",
		"designation follows growth")
	check(not Owner.row("grass", "felling")
		["applicable"], "grass felling n/a")
	check(not Owner.row("tree", "harvest")
		["applicable"], "tree harvest n/a")
	check(Owner.row("shrub_crop", "harvest")
		["applicable"], "shrub harvest applies")
	check(not Owner.row("fungus", "growth")["ok"],
		"unknown class refused")
	check(not Owner.row("tree", "exploding")["ok"],
		"unknown transition refused")
	# Products: material only, never references.
	var log_wood: Dictionary = Owner.product(
		"log", true)
	check(log_wood["yielded"]
		and log_wood["inherits"]
		== ["species_material"],
		"log inherits material only")
	for ref in Owner.REFERENCES:
		check(ref in log_wood["never_inherits"],
			"log never inherits " + ref)
	var log_none: Dictionary = Owner.product(
		"log", false)
	check(not log_none["yielded"],
		"no-wood species yields no logs")
	check(Owner.product("seed", false)["yielded"],
		"seed still yielded")
	check(not Owner.product("plank", true)["ok"],
		"unknown product refused")
	# Designation binds organism, negative
	# control neighbouring same-species tree.
	check(Owner.designation_target(7, 7, "canopy")
		["executes_on"] == 7,
		"designation executes on organism")
	var neighbour: Dictionary = \
		Owner.designation_target(7, 8, "canopy")
	check(not neighbour["ok"]
		and neighbour["executes_on"] == -1,
		"neighbour never executed on")
	check(not Owner.designation_target(
		0, 7, "trunk")["ok"], "no organism refused")
	check(not Owner.designation_target(
		7, 7, "leaf")["ok"], "unknown part refused")
	# Burning/withering leave no designation.
	for t in ["burning", "withering", "felling"]:
		check(Owner.row("tree", t)
			["reference_fates"]["designation"]
			!= "follow",
			"no designation survives " + t)
	# Continuity composed, totals conserved.
	var cont: Dictionary = Owner.continuity(
		5, 2, true)
	check(cont["ok"] and cont["logs"] == 5
		and cont["seeds"] == 2
		and not cont["log_designated"]
		and not cont["log_named"]
		and cont["conserved"], "continuity")
	check(not Owner.continuity(1, 0, false)["ok"],
		"no-wood log yield refused")
	check(Owner.continuity(0, 2, false)["ok"],
		"no-wood zero logs ok")
	check(not Owner.continuity(-1, 0, true)["ok"],
		"negative yield refused")
	check(Owner.hazards().size() == 6,
		"hazards 6")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_6_18_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=15")
	else:
		print("verify_prompt_6_18_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
