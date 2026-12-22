extends SceneTree
## Skill Phase 1 gate, 12 checks, PARTIAL.
## Live (Tier A ungated record/table/save-shape only): skill
## table embark 19 + 4 job IDs = 23, creature skills/skill_xp
## Dictionary normalization, unknown keys preserved, no skill
## invented, Array legacy shape, missing/corrupt defaults,
## save/reload round-trip and idempotence, old-save defaults,
## death record safety, record-entries truth data.
## BLOCKED, not faked: genuine evidence S1-S4 absent at
## execution (supplier nordicnode009@gmail.com, 0 of 4
## discharged), so XP award/rates/classes (S1), cancel/
## interrupt/retry (S2), skill screen strings/sort/empty/
## child/threshold and fabricated renderer lines (S3),
## level-up presentation (S4), rust/decay/thresholds/labour
## effects and captures 01-08+09 are not implemented or
## claimed here. gain_skill_xp keeps 0 live callers; jobs
## award no XP in this slice. Renderer not edited.

const SkillTableOwner = preload("res://scripts/skill_table.gd")
const EmbarkOwner = preload("res://scripts/embark_loadout.gd")

var checks: int = 0
var fails: Array = []

func check(name: String, ok: bool, detail: String = "") -> void:
	checks += 1
	if ok:
		print("PASS ", name, " ", detail)
	else:
		fails.append(name)
		print("FAIL ", name, " ", detail)

func citizens(sim) -> Array:
	var out: Array = []
	for c in sim.creatures:
		if str(c.get("faction", "")) in ["citizen", "fortress"]:
			out.append(c)
	return out

func skill_state(sim) -> String:
	var rows: Array = []
	for c in sim.creatures:
		rows.append([int(c.get("id", 0)), c.get("skills", null), c.get("skill_xp", null)])
	return JSON.stringify(rows)

func _init() -> void:
	var sim := Simulation.new(1337)
	var cits: Array = citizens(sim)
	# 01 table exact
	var embark_ok: bool = SkillTableOwner.EMBARK_SKILLS.size() == 19 and EmbarkOwner.SKILL_NAMES.size() == 19
	if embark_ok:
		for i in range(19):
			if SkillTableOwner.EMBARK_SKILLS[i] != EmbarkOwner.SKILL_NAMES[i]:
				embark_ok = false
	check("01-table-embark19-plus-jobs4", embark_ok and SkillTableOwner.JOB_IDS == ["mine", "chop", "smooth", "engrave"] and SkillTableOwner.entry_count() == 23 and SkillTableOwner.entries().size() == 23 and not SkillTableOwner.is_known("Observer"), "embark=19 jobs=4 entries=23 no138=1")
	# 02 founders normalized, bought entries preserved
	var before_entries: int = 0
	for c in cits:
		if c.get("skills") is Dictionary:
			before_entries += (c["skills"] as Dictionary).size()
	sim.normalize_skill_records()
	var dicts_ok: bool = cits.size() >= 7
	var after_entries: int = 0
	for c in cits:
		if not (c.get("skills") is Dictionary) or not (c.get("skill_xp") is Dictionary):
			dicts_ok = false
		else:
			after_entries += (c["skills"] as Dictionary).size()
	check("02-founders-normalized", dicts_ok and after_entries == before_entries and before_entries > 0, "citizens=%d entries=%d->%d" % [cits.size(), before_entries, after_entries])
	# 03 unknown preserved, none invented
	var c0: Dictionary = cits[0]
	c0["skills"] = {"Miner": 2, "UnknownSkillXYZ": 7}
	c0["skill_xp"] = {"Miner": 500, "UnknownSkillXYZ": 42}
	sim.normalize_skill_records()
	check("03-unknown-preserved", (c0["skills"] as Dictionary) == {"Miner": 2, "UnknownSkillXYZ": 7} and (c0["skill_xp"] as Dictionary) == {"Miner": 500, "UnknownSkillXYZ": 42}, "skills=2 xp=2 unknown=1")
	# 04 array legacy
	var c1: Dictionary = cits[1]
	c1["skills"] = ["Miner", {"name": "Engraver", "level": 3}, {"skill": "Mason", "level": 1}]
	c1.erase("skill_xp")
	sim.normalize_skill_records()
	check("04-array-legacy", (c1["skills"] as Dictionary) == {"Miner": 0, "Engraver": 3, "Mason": 1} and (c1["skill_xp"] as Dictionary).is_empty(), "entries=3 dict_levels_exact=2 string_provisional0=1 xp_default_empty=1")
	# 05 missing skill_xp only
	var c2: Dictionary = cits[2]
	c2["skills"] = {"Carpenter": 4}
	c2.erase("skill_xp")
	sim.normalize_skill_records()
	check("05-missing-skill-xp", (c2["skills"] as Dictionary) == {"Carpenter": 4} and (c2["skill_xp"] as Dictionary).is_empty(), "skills_preserved=1 xp_empty=1 invented=0")
	# 06 corrupt shapes
	var c3: Dictionary = cits[3]
	c3["skills"] = "junk"
	c3["skill_xp"] = {"Miner": "junk", "Mason": 12.0, "Engraver": 30}
	var c4: Dictionary = cits[4]
	c4["skills"] = 17
	c4["skill_xp"] = [1, 2]
	sim.normalize_skill_records()
	check("06-corrupt-normalized", (c3["skills"] as Dictionary).is_empty() and (c3["skill_xp"] as Dictionary) == {"Mason": 12, "Engraver": 30} and (c4["skills"] as Dictionary).is_empty() and (c4["skill_xp"] as Dictionary).is_empty(), "wrong_type_empty=3 nonnumeric_xp_dropped=1 float_xp_int=1")
	# 07 save/reload round-trip
	var state1: String = skill_state(sim)
	var data: Dictionary = sim.serialize(true)
	var sim2 := Simulation.deserialize(data)
	check("07-save-reload", skill_state(sim2) == state1 and sim2.creatures.size() == sim.creatures.size(), "creatures=%d state_equal=1" % sim.creatures.size())
	# 08 second cycle idempotent
	var sim2b := Simulation.deserialize(sim2.serialize(true))
	check("08-second-cycle-idempotent", skill_state(sim2b) == state1, "state_equal=1 growth=0")
	# 09 old save no skill fields
	var old: Dictionary = sim.serialize(true)
	for c in old["creatures"]:
		(c as Dictionary).erase("skills")
		(c as Dictionary).erase("skill_xp")
	var sim3 := Simulation.deserialize(old)
	var invented: int = 0
	var all_dicts: bool = true
	for c in sim3.creatures:
		if not (c.get("skills") is Dictionary) or not (c.get("skill_xp") is Dictionary):
			all_dicts = false
		else:
			invented += (c["skills"] as Dictionary).size() + (c["skill_xp"] as Dictionary).size()
	check("09-old-save-defaults", all_dicts and invented == 0 and sim3.creatures.size() == sim.creatures.size(), "creatures=%d invented=%d" % [sim3.creatures.size(), invented])
	# 10 missing-fields live normalize, no invented
	var c5: Dictionary = cits[5]
	c5.erase("skills")
	c5.erase("skill_xp")
	sim.normalize_skill_records()
	check("10-missing-both-defaults", (c5["skills"] as Dictionary).is_empty() and (c5["skill_xp"] as Dictionary).is_empty(), "empty_dicts=2 invented=0")
	# 11 death record safety, others byte-equal
	var others_before: Dictionary = {}
	for c in sim.creatures:
		if int(c.get("id", 0)) != int(c0.get("id", 0)):
			others_before[int(c.get("id", 0))] = JSON.stringify([c.get("skills", null), c.get("skill_xp", null)])
	var killed: bool = sim.kill_creature(int(c0.get("id", 0)), "gate")
	var others_ok: bool = killed
	for c in sim.creatures:
		var cid: int = int(c.get("id", 0))
		if others_before.has(cid) and others_before[cid] != JSON.stringify([c.get("skills", null), c.get("skill_xp", null)]):
			others_ok = false
	check("11-death-record-safety", others_ok, "killed=1 others=%d unchanged=1 job_record_fate=BLOCKED" % others_before.size())
	# 12 record entries truth data, sorted, fabricated 0
	var probe: Dictionary = {"skills": {"Mason": 1, "Miner": 5, "Engraver": 5}, "skill_xp": {"Miner": 900, "Engraver": 800}}
	var entries: Array = Simulation.skill_record_entries(probe)
	var entries_ok: bool = entries.size() == 3 and str(entries[0]["skill"]) == "Engraver" and str(entries[1]["skill"]) == "Miner" and str(entries[2]["skill"]) == "Mason" and int(entries[1]["xp"]) == 900 and int(entries[2]["xp"]) == 0
	check("12-record-entries-truth", entries_ok, "entries=3 sorted_level_desc_name=1 fabricated=0 screen=BLOCKED-S3")
	print("BLOCKED S1-xp-rates S2-cancel S3-screen-fabricated S4-levelup rust decay thresholds labour captures=0/8+9 evidence=0/4")
	if fails.is_empty() and checks == 12:
		print("verify_skill_phase1_gate PASS PARTIAL checks=12")
		quit(0)
	else:
		print("verify_skill_phase1_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
