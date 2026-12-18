class_name SchedulerChecks
extends RefCounted

## Prompt 14.18 sole owner: scheduler Check classification, deferred-leg
## D-item register, Prompt 14.15 cadence-diff interim, fixture-forced
## labelling. Fixture state only under Prompt 6.14 contract (cited,
## never restated). EXACT-DF CHECK: no genuine 0.47.05 capture/file
## exposes scheduler internals or a deferred-check register; format is
## candidate interim, project-chosen, non-classic (Prompt 19.9 model).
## While any D-item/VRF row open, owning 14.x reports PARTIAL, never pass.
## Deferral per leg, never whole-Check; fixture-seeded evidence never
## discharges a D-item; discharger obliges re-run vs real producer.

const INTERIM := "candidate interim project-chosen non-classic"
const OPEN_IDS: Array[String] = [
	"VRF-14.18-deferred-register-format",
	"VRF-14.18-cadence-diff-interim",
	"VRF-14.18-fixture-forced-new-year",
]
const FIXTURE_FORCED_LABEL := "fixture-forced (Prompt 6.14), never reachable play, never a natural-occurrence claim"
const NEW_YEAR_SCENE := {
	"prompt": "14.11", "events": 5, "label": FIXTURE_FORCED_LABEL,
	"cleanup": "Prompt 6.14 teardown; normal roots asserted empty of fixture content afterwards",
}

# D-items: id, owning prompt, deferred leg (one line), discharging prompt.
const D_ITEMS: Array = [
	{"id": "D-14.1-save-load", "owner": "14.1", "leg": "save/load exactness legs", "discharger": "Prompt 20"},
	{"id": "D-14.1-mode-switch", "owner": "14.1", "leg": "fortress/adventure switch legs", "discharger": "section 13"},
	{"id": "D-14.16-macro-playback", "owner": "14.16", "leg": "macro playback legs", "discharger": "Prompt 26"},
	{"id": "D-14-retire-unretire", "owner": "14.x", "leg": "retire, adventure and unretire legs wherever 14.x Checks stage them", "discharger": "Prompts 32.2 and 62"},
	{"id": "D-14-histfig-culling", "owner": "14.x", "leg": "historical-figure culling legs", "discharger": "Prompts 32.2 and 62"},
	{"id": "D-14.2-scale-scene", "owner": "14.2", "leg": "200-citizen, 20,000-stack and fluid scale scene", "discharger": "fortress prompts producing citizens, stacks and fluids at that scale, named in implementation record when they land"},
	{"id": "D-14.6-siege-jobs", "owner": "14.6", "leg": "siege plus hundreds-of-jobs legs", "discharger": "siege and job producer prompts"},
	{"id": "D-14.9-caged-cavern", "owner": "14.9", "leg": "100 caged creatures plus sealed cavern year (incl. breach/uncaging cost leg)", "discharger": "creature, cage and cavern prompts"},
	{"id": "D-14.12-adventure-ticks", "owner": "14.12", "leg": "adventure-tick legs", "discharger": "section 13"},
	{"id": "D-14.14-adventure-ticks", "owner": "14.14", "leg": "adventure-tick legs", "discharger": "section 13"},
	{"id": "D-14.12-syndrome", "owner": "14.12", "leg": "syndrome legs", "discharger": "section 3 and later"},
	{"id": "D-14.12-frame-fight", "owner": "14.12", "leg": "frame-stepped fight legs", "discharger": "section 9"},
	{"id": "D-14.14-designation-menus", "owner": "14.14", "leg": "designation-menu legs", "discharger": "section 13"},
	# Prompt 14.15 10,000-tick staggered leg deferred per system (14);
	# tick count over fixture counters proves counter arithmetic only.
	{"id": "D-14.15-season-check", "owner": "14.15", "leg": "10,000-tick staggered leg: season check producer", "discharger": "season producer prompt"},
	{"id": "D-14.15-weather", "owner": "14.15", "leg": "10,000-tick staggered leg: weather producer", "discharger": "weather producer prompt"},
	{"id": "D-14.15-plot-checks", "owner": "14.15", "leg": "10,000-tick staggered leg: plot checks producer", "discharger": "plot/intrigue producer prompt"},
	{"id": "D-14.15-locations", "owner": "14.15", "leg": "10,000-tick staggered leg: locations producer", "discharger": "locations producer prompt"},
	{"id": "D-14.15-stockpiles", "owner": "14.15", "leg": "10,000-tick staggered leg: stockpiles producer", "discharger": "stockpile producer prompt"},
	{"id": "D-14.15-storage", "owner": "14.15", "leg": "10,000-tick staggered leg: storage producer", "discharger": "storage producer prompt"},
	{"id": "D-14.15-item-deletion", "owner": "14.15", "leg": "10,000-tick staggered leg: item deletion producer", "discharger": "item producer prompt"},
	{"id": "D-14.15-building-use", "owner": "14.15", "leg": "10,000-tick staggered leg: building use producer", "discharger": "building producer prompt"},
	{"id": "D-14.15-job-assignment", "owner": "14.15", "leg": "10,000-tick staggered leg: job assignment producer", "discharger": "job producer prompt"},
	{"id": "D-14.15-army-movement", "owner": "14.15", "leg": "10,000-tick staggered leg: army movement producer", "discharger": "army producer prompt"},
	{"id": "D-14.15-mood-checks", "owner": "14.15", "leg": "10,000-tick staggered leg: mood checks producer", "discharger": "mood producer prompt"},
	{"id": "D-14.15-applications", "owner": "14.15", "leg": "10,000-tick staggered leg: applications producer", "discharger": "visitor/application producer prompt"},
	{"id": "D-14.15-rotting", "owner": "14.15", "leg": "10,000-tick staggered leg: rotting producer", "discharger": "rot producer prompt"},
	{"id": "D-14.15-unit-deletion", "owner": "14.15", "leg": "10,000-tick staggered leg: unit deletion producer", "discharger": "unit producer prompt"},
]

# Classification per 14.x prompt: reachable legs run now; deferred ids
# above. No row defers a whole Check (reachable non-empty everywhere).
const CLASSIFICATION: Array = [
	{"prompt": "14", "reachable": "cadence/pause/step arithmetic, ordering tables", "deferred": ["D-14-retire-unretire"]},
	{"prompt": "14.1", "reachable": "calendar/counter arithmetic, state-transition tables", "deferred": ["D-14.1-save-load", "D-14.1-mode-switch"]},
	{"prompt": "14.2", "reachable": "budget arithmetic, counter legs", "deferred": ["D-14.2-scale-scene"]},
	{"prompt": "14.3", "reachable": "hazard/ordering tables", "deferred": []},
	{"prompt": "14.4", "reachable": "cadence table periods/offsets/collisions arithmetic", "deferred": []},
	{"prompt": "14.5", "reachable": "stream/iteration/tie-break tables, counter legs", "deferred": ["D-14-histfig-culling"]},
	{"prompt": "14.6", "reachable": "deferral/aging arithmetic, ordering tables", "deferred": ["D-14.6-siege-jobs"]},
	{"prompt": "14.7", "reachable": "FPS/GFPS measurement arithmetic", "deferred": []},
	{"prompt": "14.8", "reachable": "input quantisation/queue-bound arithmetic", "deferred": []},
	{"prompt": "14.9", "reachable": "exempt-tier tables, reactivation ordering", "deferred": ["D-14.9-caged-cavern"]},
	{"prompt": "14.10", "reachable": "overflow arithmetic, fixture-forced aged counters labelled", "deferred": []},
	{"prompt": "14.11", "reachable": "boundary ordering/exactly-once tables; five-event scene fixture-forced labelled", "deferred": []},
	{"prompt": "14.12", "reachable": "cross-mode conversion arithmetic", "deferred": ["D-14.12-adventure-ticks", "D-14.12-syndrome", "D-14.12-frame-fight"]},
	{"prompt": "14.13", "reachable": "budget/counter arithmetic on reference profile", "deferred": []},
	{"prompt": "14.14", "reachable": "pause/step/indicator tables fortress legs", "deferred": ["D-14.14-adventure-ticks", "D-14.14-designation-menus"]},
	{"prompt": "14.15", "reachable": "cadence-table diff vs printed table, counter arithmetic", "deferred": ["D-14.15-season-check", "D-14.15-weather", "D-14.15-plot-checks", "D-14.15-locations", "D-14.15-stockpiles", "D-14.15-storage", "D-14.15-item-deletion", "D-14.15-building-use", "D-14.15-job-assignment", "D-14.15-army-movement", "D-14.15-mood-checks", "D-14.15-applications", "D-14.15-rotting", "D-14.15-unit-deletion"]},
	{"prompt": "14.16", "reachable": "RNG/input/allocator tables, counter legs", "deferred": ["D-14.16-macro-playback"]},
	{"prompt": "14.17", "reachable": "base/cost/cap/census arithmetic", "deferred": []},
]

# Prompt 14.15 printed cadence table (system, period, offset), transcribed
# from spec print, NOT builder-produced: diff target until Prompt 14.4
# lands, then re-run vs 14.4 table both directions, both results kept.
const PRINTED_CADENCE: Array = [
	["creature immediate actions", 1, 0], ["projectiles", 1, 0],
	["fluids", 1, 0], ["temperature", 1, 0], ["powered buildings", 1, 0],
	["vermin", 1, 0], ["fire", 1, 0], ["activities", 1, 0],
	["vegetation", 1, 0], ["buildings", 1, 0], ["minecarts", 1, 0],
	["hauling", 1, 0], ["camera-follow", 1, 0],
	["season check", 10, 0], ["weather", 10, 3], ["plot checks", 10, 6],
	["locations", 50, 0], ["stockpiles", 50, 10], ["storage", 50, 20],
	["item deletion", 50, 30], ["building use", 50, 40],
	["job assignment", 100, 0], ["army movement", 100, 12],
	["mood checks", 100, 25], ["applications", 100, 50],
	["rotting", 100, 75], ["unit deletion", 1000, 500],
]

static func d_item(id: String) -> Dictionary:
	for r in D_ITEMS:
		if str(r["id"]) == id:
			return r
	return {}

static func diff_d_items(expected_ids: Array) -> Dictionary:
	var mine := {}
	for r in D_ITEMS:
		mine[str(r["id"])] = true
	var missing: Array = []
	var orphan: Array = []
	for id in expected_ids:
		if not mine.has(str(id)):
			missing.append(str(id))
	for id in mine:
		if not expected_ids.has(id):
			orphan.append(id)
	return {"missing": missing, "orphan": orphan}

static func cadence_diff(shipped: Array) -> Dictionary:
	# Both directions vs printed table; every printed row reachable or
	# named unreachable with reason (none unreachable: all shipped).
	var printed := {}
	for r in PRINTED_CADENCE:
		printed[str(r[0])] = r
	var have := {}
	for r in shipped:
		have[str(r.get("system", ""))] = r
	var missing: Array = []
	var extra: Array = []
	var disagree: Array = []
	for k in printed:
		if not have.has(k):
			missing.append(k)
		elif int(have[k].get("period", -1)) != int(printed[k][1]) \
				or int(have[k].get("offset", -1)) != int(printed[k][2]):
			disagree.append(k)
	for k in have:
		if not printed.has(k):
			extra.append(k)
	return {"missing": missing, "extra": extra, "disagree": disagree,
		"unreachable": []}

static func validate() -> Array:
	var errs: Array = []
	var seen := {}
	for r in D_ITEMS:
		if seen.has(str(r["id"])):
			errs.append("duplicate " + str(r["id"]))
		seen[str(r["id"])] = true
		if str(r["owner"]).is_empty() or str(r["leg"]).is_empty() \
				or str(r["discharger"]).is_empty():
			errs.append("incomplete " + str(r["id"]))
	for c in CLASSIFICATION:
		if str(c["reachable"]).is_empty():
			errs.append("whole Check deferred " + str(c["prompt"]))
		for id in c["deferred"]:
			if d_item(str(id)).is_empty():
				errs.append("unregistered deferred " + str(id))
	# Every D-item classified under some prompt (no orphan).
	var classified := {}
	for c in CLASSIFICATION:
		for id in c["deferred"]:
			classified[str(id)] = true
	for r in D_ITEMS:
		if not classified.has(str(r["id"])):
			errs.append("orphan D-item " + str(r["id"]))
	if PRINTED_CADENCE.size() != 27:
		errs.append("printed cadence rows %d" % PRINTED_CADENCE.size())
	return errs
