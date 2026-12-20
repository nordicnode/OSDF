class_name JobAuctionNeeds
extends RefCounted
## Discharge batch 10 owner: pinned genuine
## 0.47.05 job-assignment and needs constants
## from research R1 (2026-12-20), correcting
## interim owners 14.29/14.30/14.31/14.32.
## Sources: Bay 12 dev log 2014 (0.40.20
## postings/applications), Tarn Adams Q&A
## ~2019 (100-tick staggered checks),
## df-structures issue 387 2020-03-26 (heap
## 2000, highest value wins), DFHack 0.47.05
## Lua API (workshop cooldown exists),
## DF2014 wiki Food/Sleep/Alcohol/Designations
## (need thresholds, priority 1-7). Original
## wording, short factual values only.
## Still unknown, interim elsewhere: exact
## application value formula, stagger offsets,
## equal-value heap order, cooldown durations,
## sleep job-cancel point, quittable-job list,
## personality-need decay. PARTIAL.
const LABEL := "pinned genuine constants; formula interim PARTIAL"
const VERIFY := "VERIFY-195/196/197/198 discharge batch 10"
## Auction cadence pinned: assignment check
## and application handling each every 100
## ticks, staggered; offset unknown.
const ASSIGNMENT_PERIOD := 100
const APPLICATION_PERIOD := 100
const APPLICATION_HEAP_CAP := 2000
const DESIGNATION_PRIORITY_MIN := 1
const DESIGNATION_PRIORITY_MAX := 7
const DESIGNATION_PRIORITY_DEFAULT := 4
## Needs counters rise 1/tick; eat/drink
## subtracts 50000 floored at zero; sleep
## drains 19/tick to zero.
const NEED_RESET := 50000
const SLEEP_DRAIN := 19
const IDLE_CONSIDER_ROLL_DENOMINATOR := 120
const HUNGER := {"consider": 40000, "decide": 45000, "flashing": 50000, "cancel": 65000, "severe": 75000, "severe_thought": 85000, "fat_burn": 100000}
const THIRST := {"consider": 20000, "decide": 22000, "flashing": 25000, "cancel": 35000, "severe": 50000, "severe_thought": 60000, "death": 75000}
## Sleep cancel point undocumented: -1.
const DROWSINESS := {"consider": 50000, "decide": 54000, "flashing": 57600, "tired_thought": 65000, "cancel": -1, "severe": 150000, "severe_thought": 160000, "insane": 200000}
const PERSONALITY_NEED_TYPES := 30
const PERSONALITY_NEED_LEVELS := [1, 2, 5, 10]
const PERSONALITY_NEED_RESET := 400
const ALCOHOL_WITHDRAWAL_MONTHS := [3, 6, 9, 12]
static func thresholds(kind: String) -> Dictionary:
	match kind:
		"hunger": return HUNGER
		"thirst": return THIRST
		"drowsiness": return DROWSINESS
	return {}
## Busy dwarf: job cancelled outright at the
## cancel threshold (hunger/thirst pinned;
## sleep none documented, finish job first).
static func busy_job_cancelled(kind: String, counter: int) -> bool:
	var t := thresholds(kind)
	if t.is_empty() or int(t.get("cancel", -1)) < 0:
		return false
	return counter >= int(t["cancel"])
## Idle dwarf: probabilistic consider band
## 1/120 per tick, hard decide point.
static func idle_need_state(kind: String, counter: int) -> String:
	var t := thresholds(kind)
	if t.is_empty():
		return ""
	if counter >= int(t["decide"]):
		return "decide"
	if counter >= int(t["consider"]):
		return "consider_roll_1_in_120"
	return "none"
static func after_eat_or_drink(counter: int) -> int:
	return maxi(counter - NEED_RESET, 0)
static func sleep_ticks(counter: int) -> int:
	return int(ceil(float(maxi(counter, 0)) / float(SLEEP_DRAIN)))
## Hard filters before application value:
## labour enabled, burrow union (if assigned),
## workshop profile. Skill never unlocks.
static func eligible(labour_enabled: bool, burrow_assigned: bool, job_in_burrow: bool, profile_passes: bool) -> bool:
	if not labour_enabled or not profile_passes:
		return false
	if burrow_assigned and not job_in_burrow:
		return false
	return true
## Designation priority strict: lower number
## wins regardless of distance; marker mode
## (0 here) never undertaken.
static func designation_beats(a: int, b: int) -> bool:
	if a == 0:
		return false
	if b == 0:
		return true
	return a < b
## Highest application value wins; equal
## values resolve by heap mechanics, not a
## documented secondary key or fair draw.
static func winner_index(values: Array) -> int:
	var best := -1
	for i in values.size():
		if best < 0 or int(values[i]) > int(values[best]):
			best = i
	return best
static func heap_accepts(current_size: int) -> bool:
	return current_size < APPLICATION_HEAP_CAP
