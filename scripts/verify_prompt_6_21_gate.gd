extends SceneTree
## Prompt 6.21 gate PASS PARTIAL: census
## 4 classes x 9 states x 7 transitions,
## genuine growth pins, residue once.
const Owner := preload(
	"res://scripts/plant_lifecycle.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 252, "census 252")
	var lawful := 0
	for r in rows:
		for k in ["plant_class", "state",
				"transition", "host",
				"entity_state_census", "verdict",
				"successor", "entry_guard",
				"exit_guard", "reversibility",
				"interrupted_fate", "residue_ledger",
				"logs_fruit_seeds_stump_root",
				"interrupted_felling",
				"save_load_mode_fate", "surface",
				"verify", "label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
		if r["verdict"] == "lawful":
			lawful += 1
		# No whole-plant fruiting state, ever.
		if r["state"] == "fruiting":
			check(r["verdict"] == "impossible",
				"fruiting not a state")
		if r["state"] == "decayed":
			check(r["verdict"] == "impossible",
				"decayed absorbing")
	print("lawful rows=", lawful)
	check(Owner.GENUINE["plants"] == 224, "plants pin")
	check(Owner.GENUINE["growth"] == 407, "growth pin")
	check(Owner.GENUINE["growth_timing"] == 270,
		"timing pin")
	check(Owner.GENUINE["host_branches_twigs"] == 172,
		"host pin")
	check(Owner.GENUINE["drops_off_no_cloud"] == 58,
		"drops pin")
	check(Owner.GROWDUR_VALUES == [300, 500],
		"growdur pin")
	# Lifecycle paths and negative controls.
	check(Owner.transition("tree", "seed",
		"germinate")["state"] == "sapling", "germinate")
	check(Owner.transition("tree", "mature",
		"fruit")["state"] == "mature",
		"fruit is layer, stage unchanged")
	check(Owner.transition("tree", "mature",
		"fell")["state"] == "stump", "fell to stump")
	check(Owner.transition("tree", "stump",
		"regrow")["state"] == "sapling",
		"regrow early, never mature whole")
	check(Owner.transition("tree", "stump",
		"decay")["state"] == "decayed", "stump rots")
	check(not Owner.transition("grass", "mature",
		"fell")["ok"], "grass felling refused")
	check(not Owner.transition("tree", "decayed",
		"regrow")["ok"], "decayed reversal refused")
	check(not Owner.transition("tree", "seed",
		"fell")["ok"], "seed felling refused")
	check(not Owner.row("fungus", "seed",
		"germinate")["ok"], "unknown class refused")
	# Interrupted felling: no logs, no stump.
	var part = Owner.fell("tree", true)
	check(part["logs"] == 0 and not part["stump"],
		"interrupted felling residue none")
	check(Owner.fell("tree", false)["stump"],
		"completed felling leaves stump")
	check(not Owner.fell("crop", false)["ok"],
		"crop felling refused")
	# Genuine growth timing window form.
	check(Owner.growth_present(120000, 120000,
		300000)["present"], "growth window start")
	check(not Owner.growth_present(300001, 120000,
		300000)["present"], "growth window after")
	check(not Owner.growth_present(1, 5, 4)["ok"],
		"inverted window refused")
	check(Owner.hazards().size() == 4, "hazards 4")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_6_21_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=252")
	else:
		print("verify_prompt_6_21_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
