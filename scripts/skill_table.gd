class_name SkillTable
extends RefCounted

## Skill Phase 1 Tier A table only. Genuine evidence S1-S4 was
## absent at execution (supplier nordicnode009@gmail.com, 0 of 4
## discharged), so this table asserts record identity only: the
## 19 embark skill names already in embark_loadout.gd
## (SKILL_NAMES, exact, same order) plus the 4 wired job IDs
## (mine, chop, smooth, engrave) as stable string IDs. Total
## 23 entries. No 138-skill genuine table entry is invented;
## mapping to the genuine 138 table is a Phase 2 follow-up.
## Credited skill per job, XP amounts/classes, thresholds,
## rust/decay and labour effects are Tier B BLOCKED on S1-S4
## and are deliberately not recorded here.

const EMBARK_SKILLS: Array[String] = [
	"Miner", "Wood Cutter", "Carpenter", "Mason", "Engraver",
	"Building Designer", "Weaponsmith", "Bowyer", "Armorsmith", "Metalsmith",
	"Furnace Operator", "Wood Burner", "Metal Crafter", "Stone Crafter", "Wood Crafter",
	"Bone Carver", "Gem Cutter", "Gem Setter", "Potter",
]
const JOB_IDS: Array[String] = ["mine", "chop", "smooth", "engrave"]

static func entries() -> Array:
	var out: Array = []
	for s in EMBARK_SKILLS:
		out.append({"id": s, "kind": "embark"})
	for j in JOB_IDS:
		out.append({"id": j, "kind": "job"})
	return out

static func entry_count() -> int:
	return EMBARK_SKILLS.size() + JOB_IDS.size()

static func is_known(id: String) -> bool:
	return EMBARK_SKILLS.has(id) or JOB_IDS.has(id)
