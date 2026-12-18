class_name AnnouncementRetention
extends RefCounted
## Prompt 12.18 sole owner. All interims candidate/project-chosen/non-classic, unpinned.
## Hash ruling (a-C18): retained log content/count EXCLUDED from world hash/deterministic
## state; display/lifecycle only, saved for continuity, excluded field cited for Prompt 32.
const HASH_EXCLUDED_FIELDS := ["announcement_log", "report_log", "retained_counts"]
const R := {"fortress": 100, "adventure": 100, "arena": 100} # VRF-12.18-retention-cap
const N := {"fortress": 3, "adventure": 3, "arena": 3} # VRF-12.18-bottom-line-count
const SPAN := 80
const EXPIRY_TICKS := 0 # displaced-only VRF-12.18-expiry-duplicate
const DUPLICATE_SUBCAP := 25 # VRF-12.18-retention-duplicates interim: identical text max 25 of R, distinct lines survive flood
const FOOD_CHECK_PERIOD := 1200 # VRF-12.18-food-warning-cadence, phase 0, citing 14.4
static func trim(entries: Array, mode := "fortress") -> Array:
	var out := entries.duplicate()
	# duplicate sub-cap first: drop oldest identical beyond subcap
	var counts := {}
	var kept_rev: Array = []
	for i in range(out.size() - 1, -1, -1):
		var key := str(out[i].get("text", out[i])) if out[i] is Dictionary else str(out[i])
		counts[key] = int(counts.get(key, 0)) + 1
		if int(counts[key]) <= DUPLICATE_SUBCAP: kept_rev.append(out[i])
	kept_rev.reverse(); out = kept_rev
	while out.size() > int(R[mode]): out.pop_front() # oldest-first, protected 0
	return out
static func bottom_lines(entries: Array, mode := "fortress") -> Array:
	var lines: Array = []
	for e in entries:
		var t := str(e.get("text", e)) if e is Dictionary else str(e)
		lines.append(t.substr(0, SPAN)) # truncate col80 no wrap, duplicates stack
	while lines.size() > int(N[mode]): lines.pop_front() # newest last, displaced-only
	return lines
## FOOD_WARNING VRF-12.18-food-warning-threshold + -food-scope + -cadence.
## F = edible food reachable by ADMT-move pathing (Prompt 2.4 owner, no private flood-fill)
## from citizen-accessible tile respecting forbidden; sealed/other-site/caravan excluded.
## Cost bound: O(1) per check given ADMT reachable count; evaluated tick%1200==0 only,
## transient wholly between checks fires nothing, catch-up once at first check after resume.
## Exactly 1 low-food label, 0 low-drink labels.
class FoodWarning:
	var armed := true
	var dwell := 0
	func check(tick: int, reachable_f: int, citizens: int) -> bool:
		if tick % AnnouncementRetention.FOOD_CHECK_PERIOD != 0: return false
		if citizens <= 0: return false
		if armed and reachable_f < 2 * citizens:
			armed = false; dwell = 0; return true
		if not armed:
			if reachable_f >= 4 * citizens:
				dwell += 1
				if dwell >= 1: armed = true # one full period above bound (this check) then re-arm
			else: dwell = 0
		return false
## Cancellation tiers VRF-12.18-cancellation-tier-counts, denominator 25.
static func tier(distinct_rows: int) -> String:
	if distinct_rows <= 0: return "none"
	if distinct_rows == 1: return "single"
	if distinct_rows <= 12: return "some"
	return "most" # 13..25
## Struck v50 rows: MOUNTAINHOME/geode absent live; both excluded from T already, k=0, T-k=T bounded (12.22).
const STRUCK_LABELS := ["MOUNTAINHOME", "GEODE"]
const STRUCK_K := 0
