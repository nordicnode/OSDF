extends RefCounted
## Tantrum / insanity owner
## (d-dwarf-life scenario tantrum-insanity).
##
## Genuine 0.47.05 values measured live via the DFHack
## staged scenario tantrum-insanity (base save
## region2-00125-04-01, year 125, PASS 8 checks, tick
## delta 656): 7 citizens, base stress 286/239/273/0/
## 207/56/296, stress_boost 78300/79350/75900/77850/
## 52100/69750/80100, stress_drain 22650/24500/23500/
## 22300/20400/12450/21550, every citizen mood=-1/None,
## soldier_mood=-1, soldier_mood_countdown=0 and the
## pain/nausea/dizziness/winded/stunned/unconscious/
## suffocation/webbed counters all 0. The mood_type
## enum read exact: -1=None 0=Fey 1=Secretive
## 2=Possessed 3=Macabre 4=Fell 5=Melancholy 6=Raving
## 7=Berserk 8=Baby 9=Traumatized; df.insanity_type
## and df.soldier_mood_type are absent under those
## names in DFHack r8, personality stress keys are
## exactly stress_boost/stress_drain/stress_level,
## counters mood keys soldier_mood/
## soldier_mood_countdown, unit keys mood/mood_copy,
## and there is no counters.insanity/tantrum field.
## Staging citizen 1 stress_level=150000 exact read
## back 100000 after the advance in every run (delta
## exactly -50000; cap vs breakdown relief not
## separated), mood stayed -1/None and the citizen
## survived with 7 citizens held. The final run had
## 0 new announcements (base 4); 1 of 3 runs fired
## "...has slipped into depression..." with
## counters.soldier_mood -1 -> 3, so breakdown at
## staged stress is RNG, roughly 1 in 3 over about
## 656 ticks, not deterministic. Those recorded
## counts stay labelled recorded only below; OSDF
## never claims them as its own population.
##
## PARTIAL, named: OSDF citizens now hold the genuine
## field set (stress, stress_boost, stress_drain,
## mood_type, soldier_mood, soldier_mood_countdown)
## and tick live in step_tick: stress is clamped to
## the recorded 100000 readback cap every tick, a
## citizen at or above the interim breakdown stress
## rolls for a temporary breakdown (tantrum,
## depression or obliviousness, the 3 genuine-pinned
## breakdown kinds) every 100 ticks with a chance
## scaled so cap stress breaks down about 1 time in
## 3 over 600 ticks like the recorded runs, the
## breakdown cancels the current job and holds the
## citizen out of work/eat/drink/sleep until its
## countdown returns composure, depression sets
## soldier_mood=3 exact as recorded, and repeated
## breakdowns under still-extreme stress end in
## permanent insanity (melancholy, stark raving mad,
## berserk or catatonic, the 4 genuine-pinned forms;
## mood_type 5/6/7 exact, catatonic has no observed
## mood_type value and keeps -1). The breakdown
## threshold, roll cadence/chance shape, kind
## selection (genuine is personality-driven; OSDF
## uses a deterministic per-citizen rotation),
## duration, repeat count to insanity, tantrum
## throwing/attacking behaviour, oblivious wandering,
## melancholy death-seeking, raving item-stripping
## and stress_boost/drain personality generation are
## interim and unproven against genuine. Fresh OSDF
## citizens start stress 0, mood_type -1,
## soldier_mood -1; the genuine mature-fort stress
## values are recorded only.

# Recorded genuine staged scene, labelled recorded only.
const GENUINE_CENSUS := {
	"citizens": 7,
	"stress": [286, 239, 273, 0, 207, 56, 296],
	"stress_boost": [78300, 79350, 75900, 77850,
		52100, 69750, 80100],
	"stress_drain": [22650, 24500, 23500, 22300,
		20400, 12450, 21550],
	"staged_stress": 150000,
	"stress_after": 100000,
	"stress_delta": -50000,
	"tick_delta": 656,
	"announcements_base": 4,
	"announcements_new": 0,
	"breakdown_runs": 1,
	"breakdown_of_runs": 3,
	"depression_soldier_mood": 3,
	"mood_after": -1,
	"soldier_mood_after": -1,
}
# mood_type enum read exact in genuine (11 entries).
const MOOD_TYPES := {
	-1: "None", 0: "Fey", 1: "Secretive",
	2: "Possessed", 3: "Macabre", 4: "Fell",
	5: "Melancholy", 6: "Raving", 7: "Berserk",
	8: "Baby", 9: "Traumatized",
}
# Temporary breakdown kinds (genuine-pinned forms).
# soldier_mood 3 for depression is recorded exact;
# tantrum/oblivious codes were not observed, so
# soldier_mood stays -1 for them -- PARTIAL.
const BREAKDOWN_KINDS: Array[String] = [
	"tantrum", "depression", "oblivious",
]
const BREAKDOWN_STATES := {
	"tantrum": "tantrum",
	"depression": "depressed",
	"oblivious": "oblivious",
}
# Permanent insanity forms (genuine-pinned 4) with
# their mood_type values; catatonic unobserved, -1.
const INSANITY_KINDS: Array[String] = [
	"melancholy", "stark_raving_mad", "berserk",
	"catatonic",
]
const INSANITY_MOOD_TYPES := {
	"melancholy": 5, "stark_raving_mad": 6,
	"berserk": 7, "catatonic": -1,
}
const STRESS_CAP := 100000 # recorded readback cap
const DISTRESS_STRESS := 10000 # measured flashing
# Interim breakdown model, unproven (see header).
const BREAKDOWN_STRESS := 25000
const BREAKDOWN_ROLL_TICKS := 100
const BREAKDOWN_DURATION_TICKS := 1200
const INSANITY_BREAKDOWNS := 3
const INSANITY_STRESS := 75000
# Genuine observed personality ranges.
const BOOST_MIN := 52100
const BOOST_MAX := 80100
const DRAIN_MIN := 12450
const DRAIN_MAX := 24500


static func _hash(seed_value: int) -> int:
	var h: int = (seed_value * 2654435761) & 0x7fffffff
	h = (h ^ (h >> 13)) & 0x7fffffff
	return h


## Deterministic personality stress fields for one
## citizen inside the genuine observed ranges.
## Genuine generation is facet-driven -- PARTIAL.
static func generate_personality(citizen_id: int) \
		-> Dictionary:
	return {
		"stress_boost": BOOST_MIN + _hash(
			citizen_id * 41 + 3) \
			% (BOOST_MAX - BOOST_MIN + 1),
		"stress_drain": DRAIN_MIN + _hash(
			citizen_id * 53 + 9) \
			% (DRAIN_MAX - DRAIN_MIN + 1),
	}


## Breakdown roll chance in basis points per roll:
## 600bp (6%) at the 100000 cap, so about 31% over
## 6 rolls / 600 ticks, matching the recorded 1 of
## 3 runs over 656 ticks in shape only -- PARTIAL.
static func breakdown_chance_bp(stress: int) -> int:
	if stress < BREAKDOWN_STRESS:
		return 0
	return mini(600, stress * 6 / 1000)


## Breakdown kind for a citizen's nth breakdown:
## deterministic rotation, genuine selection is
## personality-driven -- PARTIAL.
static func breakdown_kind(citizen_id: int,
		breakdown_count: int) -> String:
	return BREAKDOWN_KINDS[
		(_hash(citizen_id * 29 + 5) + breakdown_count) \
			% BREAKDOWN_KINDS.size()]


static func insanity_kind(citizen_id: int) -> String:
	return INSANITY_KINDS[_hash(citizen_id * 37 + 11) \
		% INSANITY_KINDS.size()]


static func validate() -> Array:
	var errors: Array = []
	if int(GENUINE_CENSUS["citizens"]) != 7 \
			or (GENUINE_CENSUS["stress"] as Array) \
				.size() != 7 \
			or (GENUINE_CENSUS["stress_boost"] \
				as Array).size() != 7 \
			or (GENUINE_CENSUS["stress_drain"] \
				as Array).size() != 7:
		errors.append("citizen_rows")
	if int(GENUINE_CENSUS["stress_after"]) \
			- int(GENUINE_CENSUS["staged_stress"]) \
			!= -50000 \
			or int(GENUINE_CENSUS["stress_after"]) \
				!= STRESS_CAP \
			or int(GENUINE_CENSUS["tick_delta"]) != 656 \
			or int(GENUINE_CENSUS[
				"depression_soldier_mood"]) != 3:
		errors.append("staged_values")
	if MOOD_TYPES.size() != 11 \
			or str(MOOD_TYPES[-1]) != "None" \
			or str(MOOD_TYPES[5]) != "Melancholy" \
			or str(MOOD_TYPES[6]) != "Raving" \
			or str(MOOD_TYPES[7]) != "Berserk" \
			or str(MOOD_TYPES[9]) != "Traumatized":
		errors.append("mood_types")
	if BREAKDOWN_KINDS.size() != 3 \
			or INSANITY_KINDS.size() != 4 \
			or int(INSANITY_MOOD_TYPES["melancholy"]) \
				!= 5 \
			or int(INSANITY_MOOD_TYPES[
				"stark_raving_mad"]) != 6 \
			or int(INSANITY_MOOD_TYPES["berserk"]) \
				!= 7:
		errors.append("kinds")
	if breakdown_chance_bp(0) != 0 \
			or breakdown_chance_bp(
				BREAKDOWN_STRESS - 1) != 0 \
			or breakdown_chance_bp(25000) != 150 \
			or breakdown_chance_bp(50000) != 300 \
			or breakdown_chance_bp(100000) != 600 \
			or breakdown_chance_bp(150000) != 600:
		errors.append("chance")
	for cid in range(1, 64):
		var p := generate_personality(cid)
		if int(p["stress_boost"]) < BOOST_MIN \
				or int(p["stress_boost"]) > BOOST_MAX \
				or int(p["stress_drain"]) < DRAIN_MIN \
				or int(p["stress_drain"]) > DRAIN_MAX:
			errors.append("personality:%d" % cid)
			break
		if breakdown_kind(cid, 0) not in BREAKDOWN_KINDS \
				or insanity_kind(cid) \
					not in INSANITY_KINDS:
			errors.append("kind_pick:%d" % cid)
			break
	return errors


## Held census only: live OSDF citizens and the
## stress/breakdown fields actually held on them,
## never the recorded genuine population. Bad = a
## stress outside 0..cap, an unknown mood_type, a
## breakdown/insanity kind outside the pinned sets,
## or personality fields outside genuine ranges.
static func held_census(creatures: Array) -> Dictionary:
	var citizens := 0
	var stress_min := 0
	var stress_max := 0
	var distressed := 0
	var breakdowns := 0
	var in_breakdown := 0
	var insane := 0
	var bad := 0
	for c_v in creatures:
		var c: Dictionary = c_v
		if str(c.get("faction", "")) != "fortress" \
				or str(c.get("species", "")) != "dwarf" \
				or not bool(c.get("alive", true)):
			continue
		citizens += 1
		var stress: int = int(c.get("stress", 0))
		if citizens == 1 or stress < stress_min:
			stress_min = stress
		if stress > stress_max:
			stress_max = stress
		if stress >= DISTRESS_STRESS:
			distressed += 1
		breakdowns += int(c.get("breakdown_count", 0))
		if int(c.get("soldier_mood_countdown", 0)) > 0:
			in_breakdown += 1
		if str(c.get("insanity_kind", "")) != "":
			insane += 1
		if stress < 0 or stress > STRESS_CAP \
				or not MOOD_TYPES.has(
					int(c.get("mood_type", -1))) \
				or str(c.get("breakdown_kind", "")) \
					not in ["", "tantrum",
						"depression", "oblivious"] \
				or str(c.get("insanity_kind", "")) \
					not in ["", "melancholy",
						"stark_raving_mad",
						"berserk", "catatonic"] \
				or int(c.get("stress_boost", 0)) \
					< BOOST_MIN \
				or int(c.get("stress_boost", 0)) \
					> BOOST_MAX \
				or int(c.get("stress_drain", 0)) \
					< DRAIN_MIN \
				or int(c.get("stress_drain", 0)) \
					> DRAIN_MAX:
			bad += 1
	return {
		"citizens": citizens,
		"stress_min": stress_min,
		"stress_max": stress_max,
		"distressed": distressed,
		"breakdowns": breakdowns,
		"in_breakdown": in_breakdown,
		"insane": insane,
		"bad": bad,
	}
