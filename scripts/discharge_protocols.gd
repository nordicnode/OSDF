class_name DischargeProtocols
extends RefCounted
## Prompt 12.21 sole owner: discharge protocols for internal constants due
## before Prompt 14. Owners cited, never restated rival: 2.2 path cost,
## 12.18 retention/FOOD_WARNING, 13.8 report retention, 12.14/12.17 register.
## Every interim candidate/project-chosen/non-classic. Wiki/v50/paraphrase
## never discharges. Open row => PARTIAL naming ID, never pass.
const COLUMNS: Array[String] = ["vrf_id","owner","interim","staging","readout","pass_value","recording","inconclusive_fate"]
const PROTOCOL: Array = [
 {"vrf_id":"VRF-2.2-diagonal-multiplier","owner":"2.2","interim":"diagonal multiplier 1.0, vertical surcharge 0 points (candidate/project-chosen/non-classic)",
  "staging":"Genuine 0.47.05 fort: two equal-length routes same start/goal, one orthogonal one diagonal, identical traffic designation, plus stair/ramp route of known entered-tile count; screenshot both routes + designation values",
  "readout":"Route cost or unit arrival tick over counted distance, exact screen/log recorded",
  "pass_value":"Diagonal cost = orthogonal cost (1.0); vertical = entered-tile sum + 0; any other ratio recorded to 3 decimal places",
  "recording":"Register vs VRF ID: source genuine 0.47.05 version quoted, staging counts, readout verbatim/screenshot, measured value, date, verdict replicate/waive/still-open",
  "inconclusive_fate":"Interim stands, row open, consumers PARTIAL naming ID, attempt/blocker recorded, deadline does not move"},
 {"vrf_id":"VRF-12.18-retention-cap","owner":"12.18","interim":"announcement retention R=100 entries per mode fortress/adventure/arena (candidate/project-chosen/non-classic)",
  "staging":"Generate >=150 announcements in one mode in known numbered order; repeat count 1 per mode, 3 modes; unstaged mode stays open not assumed equal",
  "readout":"Announcement list oldest surviving staging number",
  "pass_value":"Exactly 100 survivors, entries 51-150, oldest-first eviction",
  "recording":"Register vs VRF ID: source/version quoted, staging counts, readout verbatim/screenshot, measured, date, verdict",
  "inconclusive_fate":"Interim stands, row open, PARTIAL naming ID, attempt/blocker recorded"},
 {"vrf_id":"VRF-12.18-food-warning-threshold","owner":"12.18","interim":"FOOD_WARNING fires F<2C, re-arms F>=4C, F edible food, C living citizens (candidate/project-chosen/non-classic)",
  "staging":"C fixed recorded (staging C=10): F=19,20,39,40, one full fortress day 1200 ticks each level, then drop to 19",
  "readout":"Announcement list after 1200 ticks at each level",
  "pass_value":"Fire once at 19, no fire 20, no re-arm 39, re-arm 40 proven by subsequent drop to 19 firing again (three legs fire/no-repeat/re-arm)",
  "recording":"Register vs VRF ID: source/version, C/F counts, readout verbatim/screenshot, measured, date, verdict",
  "inconclusive_fate":"Interim stands, row open, PARTIAL naming ID, attempt/blocker recorded"},
 {"vrf_id":"VRF-13.5-retention-list-cap","owner":"13.8","interim":"report list cap 220 entries (candidate/project-chosen/non-classic)",
  "staging":"Stage >=250 reports in genuine 0.47.05",
  "readout":"Report list count and oldest survivor",
  "pass_value":"220 retained, oldest-first eviction",
  "recording":"Register vs VRF ID: source/version, staging count, readout verbatim/screenshot, measured, date, verdict",
  "inconclusive_fate":"Interim stands, row open, PARTIAL naming ID, attempt/blocker recorded"},
 {"vrf_id":"VRF-13.5-retention-detail-horizon","owner":"13.8","interim":"report detail horizon 403200 ticks (candidate/project-chosen/non-classic)",
  "staging":"Age one report past 403200 ticks from last line by fast-forward or save editing staging copy only",
  "readout":"Detail availability at ages 403200 and 403201 ticks",
  "pass_value":"Available at 403200 inclusive, unavailable 403201, entry still listed",
  "recording":"Register vs VRF ID: source/version, ages, readout verbatim/screenshot, measured, date, verdict",
  "inconclusive_fate":"Interim stands, row open, PARTIAL naming ID, attempt/blocker recorded"},
 {"vrf_id":"VRF-13.5-retention-inactivity-window","owner":"13.8","interim":"combat-report inactivity window 100 ticks (candidate/project-chosen/non-classic)",
  "staging":"Start combat report, stop all combat lines, count ticks to closure; separate line at tick 99",
  "readout":"Report closure tick / reset behaviour",
  "pass_value":"Closure after exactly 100 ticks no new line; line at tick 99 resets count",
  "recording":"Register vs VRF ID: source/version, tick counts, readout verbatim/screenshot, measured, date, verdict",
  "inconclusive_fate":"Interim stands, row open, PARTIAL naming ID, attempt/blocker recorded"},
]
## Cascade timers (a-C6): four named, zero ownerless. Unpinned at 12.21 =>
## PARTIAL carried into 14.4; 14.4 may not freeze period/offset assuming one.
const CASCADE_TIMERS: Array = [
 {"timer":"CITIZEN_MISSING missing-week","owner":"12.3 cited","interim":"1 classic week = 1680 ticks (candidate/project-chosen/non-classic)","vrf_id":"VRF-12.21-cascade-citizen-missing-week","deadline":"before Prompt 14 / carried 14.4"},
 {"timer":"mood-failure window","owner":"12.3 cited","interim":"unpinned window interim as implemented 12.3 (candidate/project-chosen/non-classic)","vrf_id":"VRF-12.21-cascade-mood-failure-window","deadline":"before Prompt 14 / carried 14.4"},
 {"timer":"FOOD_WARNING re-arm","owner":"12.18/a-C5","interim":"re-arm F>=4C, three-leg fire/no-repeat/re-arm (candidate/project-chosen/non-classic)","vrf_id":"VRF-12.21-cascade-food-warning-rearm","deadline":"before Prompt 14 / carried 14.4"},
 {"timer":"cancellation retry backoff","owner":"12.5 / 12.30 cited","interim":"15-tick recheck/backoff interim (candidate/project-chosen/non-classic)","vrf_id":"VRF-12.21-cascade-cancellation-retry-backoff","deadline":"before Prompt 14 / carried 14.4"},
]
## Diagonal corner tuple (a-C20, ADMT-move 2.4 owner cited): lawful only if
## BOTH orthogonal neighbours passable for that creature (interim; one-passable
## VERIFY alternative VRF-12.21-diagonal-corner). Door corner counts by door
## tile passability for that creature. Ramp/stair diagonal: destination z-tile
## passable AND orthogonal tile at destination z passable. No creature-size
## exception. Lawful diagonal cost = entered-tile cost x 1.0 unchanged.
static func diagonal_lawful(orth_a_passable: bool, orth_b_passable: bool, dest_passable: bool = true) -> bool:
	return dest_passable and orth_a_passable and orth_b_passable
static func diagonal_z_lawful(dest_z_passable: bool, orth_dest_z_passable: bool) -> bool:
	return dest_z_passable and orth_dest_z_passable
static func diagonal_cost(entered_tile_cost: int) -> int:
	return int(round(float(entered_tile_cost) * 1.0))
static func open_ids() -> Array:
	var out: Array = []
	for r in PROTOCOL: out.append(r["vrf_id"])
	out.append("VRF-12.21-diagonal-corner")
	for t in CASCADE_TIMERS: out.append(t["vrf_id"])
	return out
static func verdict(measured_equals_interim: bool, evidence_kind: String) -> String:
	# Discharge forbidden from wiki/paraphrase/memory/v50/arithmetic.
	if evidence_kind in ["wiki","paraphrase","memory","v50","arithmetic"]: return "still-open"
	return "replicate" if measured_equals_interim else "waive-requires-28.10-row"
