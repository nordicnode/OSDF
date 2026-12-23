extends RefCounted
## Needs / thoughts / stress owner
## (d-dwarf-life scenario needs-thoughts-stress).
##
## Genuine 0.47.05 values measured live via the DFHack
## staged scenario needs-thoughts-stress (base save
## region2-00125-04-01, year 125, PASS 8 checks, 5s
## wall-clock advance): 7 citizens holding 22/18/18/21/
## 22/22/21 personality needs (144 total) and 9/11/10/8/
## 10/14/9 emotions (71 total), base stress 286/239/273/
## 0/207/56/296, hunger timers 1551/1334/870/1742/1253/
## 1380/1510, thirst 20429/303/20092/19725/20365/19978/
## 20436, sleepiness 32912/33143/35738/32428/33842/
## 35890/32637. Staging citizen 1 exactly: needs[0]
## focus_level=-500, stress 286+50000=50286, 1 emotion
## inserted (type 0 ACCEPTANCE, thought 180
## NeedsUnfulfilled, strength 50, severity 50). After
## the advance: stress 50263 (delta -23), needs[0]
## Socialize focus -514 (delta -14), needs held 22,
## emotions held 10, citizens 7 -> 7. Focus floors read
## exact in the census: need_level 1 sits at -1207,
## 2 at -2414, 5 at -6035, 10 at -12070, i.e. a floor
## of -1207 per need_level; DrinkAlcohol (need_level
## 10 for all 7) read focus 101/396/107/118/109/100/
## 108, and fillneeds.lua sets focus +400 when a need
## is satisfied. Those recorded counts stay labelled
## recorded only below; OSDF never claims them.
##
## PARTIAL, named: OSDF citizens now hold real need
## records (id/focus_level/need_level) and emotion
## records (type/thought/strength/severity/tick/
## age_ticks) that tick live in step_tick: focus decays
## 1 per 50 ticks toward the -1207-per-level floor
## (interim rate -- the genuine advance is wall-clock
## seconds with no tick count recorded, so -14 focus
## and -23 stress over that window prove decay, not a
## per-tick rate), satisfying a need sets focus +400
## (eat/drink counter resets satisfy EatGoodMeal/
## DrinkAlcohol live), emotions age in ticks and are
## held, and stress keeps its existing measured decay
## (1 per 168 ticks, VERIFY-35.17). Need selection is
## deterministic per citizen from the 24 need types
## observed in the genuine census, 18-22 per citizen
## like genuine, with modal genuine levels (DrinkAlcohol
## 10, CraftObject 5, AdmireArt/PracticeSkill/
## StayOccupied 2, most others 1, PrayOrMeditate 5);
## facet/value-driven selection, initial focus
## distribution, thought generation from events, emotion
## expiry and focus penalties on work are NOT
## modelled; stress breakdown/tantrum/insanity tick
## live in tantrum_insanity.gd, interim thresholds.
## Fresh OSDF citizens start with 0 emotions
## and stress 0; the genuine mature-fort counts (71
## emotions, stress up to 296) are recorded only.

# Recorded genuine staged scene, labelled recorded only.
const GENUINE_CENSUS := {
	"citizens": 7,
	"needs_per_citizen": [22, 18, 18, 21, 22, 22, 21],
	"needs_total": 144,
	"emotions_per_citizen": [9, 11, 10, 8, 10, 14, 9],
	"emotions_total": 71,
	"stress": [286, 239, 273, 0, 207, 56, 296],
	"hunger": [1551, 1334, 870, 1742, 1253, 1380, 1510],
	"thirst": [20429, 303, 20092, 19725, 20365, 19978,
		20436],
	"sleepiness": [32912, 33143, 35738, 32428, 33842,
		35890, 32637],
	"staged_focus": -500,
	"staged_stress": 50286,
	"stress_after": 50263,
	"stress_delta": -23,
	"focus_after": -514,
	"focus_delta": -14,
	"needs_held": 22,
	"emotions_held": 10,
	"emotion_type": "ACCEPTANCE",
	"thought": "NeedsUnfulfilled",
	"thought_id": 180,
	"strength": 50,
	"severity": 50,
}
# The 24 need types observed across the 7 genuine
# citizens. The full genuine need_type enum is larger;
# only observed types are generated -- PARTIAL.
const NEED_TYPES: Array[String] = [
	"Socialize", "StayOccupied", "BeCreative",
	"Excitement", "AcquireObject", "DrinkAlcohol",
	"EatGoodMeal", "CauseTrouble", "Argue",
	"BeExtravagant", "LearnSomething", "HelpSomebody",
	"ThinkAbstractly", "MakeMerry", "AdmireArt",
	"CraftObject", "BeWithFamily", "BeWithFriends",
	"MartialTraining", "PracticeSkill", "TakeItEasy",
	"PrayOrMeditate", "Fight", "UpholdTradition",
]
# Held by all 7 genuine citizens.
const CORE_NEEDS: Array[String] = [
	"StayOccupied", "BeCreative", "AcquireObject",
	"DrinkAlcohol", "EatGoodMeal", "BeExtravagant",
	"AdmireArt", "CraftObject", "PracticeSkill",
	"TakeItEasy",
]
# Modal genuine need_level per type.
const NEED_LEVELS := {
	"DrinkAlcohol": 10, "CraftObject": 5,
	"PrayOrMeditate": 5, "AdmireArt": 2,
	"PracticeSkill": 2, "StayOccupied": 2,
	"BeWithFamily": 2, "BeWithFriends": 2,
}
const FOCUS_SATISFIED := 400 # fillneeds.lua
const FOCUS_FLOOR_PER_LEVEL := 1207
# Measured genuine 2026-12-23: DrinkAlcohol focus
# -86 over 6029 ticks on 6 citizens = 1 per 70 ticks.
const FOCUS_DECAY_TICKS := 70
const NEEDS_MIN := 18 # genuine observed range 18-22
const NEEDS_MAX := 22


static func focus_floor(need_level: int) -> int:
	return -FOCUS_FLOOR_PER_LEVEL * maxi(1, need_level)


static func _hash(seed_value: int) -> int:
	var h: int = (seed_value * 2654435761) & 0x7fffffff
	h = (h ^ (h >> 13)) & 0x7fffffff
	return h


## Deterministic need records for one citizen: core
## needs plus a hashed subset of the rest, 18-22 total
## like the genuine census. Selection is interim --
## genuine selection is personality-facet driven and
## facets are not modelled yet -- PARTIAL.
static func generate_needs(citizen_id: int) -> Array:
	var want: int = NEEDS_MIN + _hash(citizen_id * 31 + 7) \
		% (NEEDS_MAX - NEEDS_MIN + 1)
	var optional: Array[String] = []
	for t in NEED_TYPES:
		if t not in CORE_NEEDS:
			optional.append(t)
	# Deterministic shuffle of the optional types.
	for i in range(optional.size() - 1, 0, -1):
		var j: int = _hash(citizen_id * 131 + i * 17) \
			% (i + 1)
		var tmp: String = optional[i]
		optional[i] = optional[j]
		optional[j] = tmp
	var chosen: Array[String] = []
	chosen.append_array(CORE_NEEDS)
	for t in optional:
		if chosen.size() >= want:
			break
		chosen.append(t)
	# Keep genuine-census order (NEED_TYPES order).
	var out: Array = []
	for t in NEED_TYPES:
		if t not in chosen:
			continue
		var lvl: int = int(NEED_LEVELS.get(t, 1))
		var focus := 0
		if t == "DrinkAlcohol":
			# Genuine read 100-396 for all 7 citizens.
			focus = 100 + _hash(citizen_id * 57 + 3) % 297
		out.append({
			"id": t,
			"focus_level": focus,
			"need_level": lvl,
		})
	return out


## One emotion/thought record in the genuine staged
## shape (type/thought/strength/severity plus the
## tick it was recorded and its age in ticks).
static func make_emotion(emotion_type: String,
		thought: String, strength: int, severity: int,
		tick: int) -> Dictionary:
	return {
		"type": emotion_type,
		"thought": thought,
		"strength": strength,
		"severity": severity,
		"tick": tick,
		"age_ticks": 0,
	}


static func validate() -> Array:
	var errors: Array = []
	var needs_sum := 0
	for n in GENUINE_CENSUS["needs_per_citizen"]:
		needs_sum += int(n)
	if needs_sum != 144 \
			or int(GENUINE_CENSUS["needs_total"]) != 144:
		errors.append("needs_total")
	var emo_sum := 0
	for n in GENUINE_CENSUS["emotions_per_citizen"]:
		emo_sum += int(n)
	if emo_sum != 71 \
			or int(GENUINE_CENSUS["emotions_total"]) != 71:
		errors.append("emotions_total")
	if int(GENUINE_CENSUS["citizens"]) != 7 \
			or (GENUINE_CENSUS["stress"] as Array).size() != 7 \
			or (GENUINE_CENSUS["hunger"] as Array).size() != 7 \
			or (GENUINE_CENSUS["thirst"] as Array).size() != 7 \
			or (GENUINE_CENSUS["sleepiness"] as Array).size() \
				!= 7:
		errors.append("citizen_rows")
	if int(GENUINE_CENSUS["staged_stress"]) != 286 + 50000 \
			or int(GENUINE_CENSUS["stress_after"]) \
				- int(GENUINE_CENSUS["staged_stress"]) != -23 \
			or int(GENUINE_CENSUS["focus_after"]) \
				- int(GENUINE_CENSUS["staged_focus"]) != -14:
		errors.append("staged_deltas")
	if NEED_TYPES.size() != 24 or CORE_NEEDS.size() != 10:
		errors.append("need_types")
	for t in CORE_NEEDS:
		if t not in NEED_TYPES:
			errors.append("core:" + t)
	if focus_floor(1) != -1207 or focus_floor(2) != -2414 \
			or focus_floor(5) != -6035 \
			or focus_floor(10) != -12070:
		errors.append("focus_floors")
	if FOCUS_SATISFIED != 400 or FOCUS_DECAY_TICKS != 70:
		errors.append("focus_constants")
	for cid in range(1, 64):
		var needs := generate_needs(cid)
		if needs.size() < NEEDS_MIN \
				or needs.size() > NEEDS_MAX:
			errors.append("generate_count:%d" % cid)
			break
		var seen := {}
		for rec_v in needs:
			var rec: Dictionary = rec_v
			if seen.has(str(rec["id"])):
				errors.append("generate_dup:%d" % cid)
			seen[str(rec["id"])] = true
			if int(rec["focus_level"]) \
					< focus_floor(int(rec["need_level"])) \
					or int(rec["focus_level"]) \
						> FOCUS_SATISFIED:
				errors.append("generate_focus:%d" % cid)
		for t in CORE_NEEDS:
			if not seen.has(t):
				errors.append("generate_core:%d" % cid)
	return errors


## Held census only: live OSDF citizens and the need/
## emotion records actually held on them, never the
## recorded genuine population. Bad = a need record
## outside its focus floor/satisfied bounds, an unknown
## need type, or an emotion missing its shape.
static func held_census(creatures: Array) -> Dictionary:
	var citizens := 0
	var needs_total := 0
	var needs_min := 0
	var needs_max := 0
	var emotions_total := 0
	var unmet := 0
	var focus_min := 0
	var focus_max := 0
	var stress_min := 0
	var stress_max := 0
	var bad := 0
	for c_v in creatures:
		var c: Dictionary = c_v
		if str(c.get("faction", "")) != "fortress" \
				or str(c.get("species", "")) != "dwarf" \
				or not bool(c.get("alive", true)):
			continue
		citizens += 1
		var needs: Array = c.get("needs", [])
		needs_total += needs.size()
		if citizens == 1 or needs.size() < needs_min:
			needs_min = needs.size()
		if needs.size() > needs_max:
			needs_max = needs.size()
		for rec_v in needs:
			if not (rec_v is Dictionary):
				bad += 1
				continue
			var rec: Dictionary = rec_v
			var focus: int = int(rec.get("focus_level", 0))
			if str(rec.get("id", "")) not in NEED_TYPES \
					or focus < focus_floor(
						int(rec.get("need_level", 1))) \
					or focus > FOCUS_SATISFIED:
				bad += 1
			if focus < 0:
				unmet += 1
			if focus < focus_min:
				focus_min = focus
			if focus > focus_max:
				focus_max = focus
		var emotions: Array = c.get("emotions", [])
		emotions_total += emotions.size()
		for emo_v in emotions:
			if not (emo_v is Dictionary):
				bad += 1
				continue
			var emo: Dictionary = emo_v
			if str(emo.get("type", "")).is_empty() \
					or str(emo.get("thought", "")).is_empty() \
					or int(emo.get("age_ticks", -1)) < 0:
				bad += 1
		var stress: int = int(c.get("stress", 0))
		if citizens == 1 or stress < stress_min:
			stress_min = stress
		if stress > stress_max:
			stress_max = stress
	return {
		"citizens": citizens,
		"needs_total": needs_total,
		"needs_min": needs_min,
		"needs_max": needs_max,
		"emotions_total": emotions_total,
		"unmet": unmet,
		"focus_min": focus_min,
		"focus_max": focus_max,
		"stress_min": stress_min,
		"stress_max": stress_max,
		"bad": bad,
	}
