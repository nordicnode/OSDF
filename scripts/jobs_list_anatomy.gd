class_name JobsListAnatomy
extends RefCounted
const JobNameCatalogueOwner = preload("res://scripts/job_name_catalogue.gd")
## Prompt 18.1 sole owner: [j] jobs-list anatomy + job-name
## catalogue. Exact evidence ref 26-job-list (genuine 0.47.05)
## viewed decent-sized: cyan job name, worker column "Inactive"
## grey when unworked (spec blank-worker claim struck by ref),
## olive "Name, Profession" when worked/No Job, white target,
## No Job grey rows after queue rows, selected black on light
## grey bar, footer v/z/b/m/x + r/j/s/c exact (17.1 cited for
## liveness, never restated). Ordering: queue order then idle
## No Job rows (ref 26); display-only, selection tie-breaks by
## lowest stable ID per 16.2 cited. 18.3 queue-jump deadline
## missed/carried; catalogue denominator interim PARTIAL.
const VRF_ORDERING := "VRF-18.1-ordering-rule"
const VRF_MARKERS := "VRF-18.1-state-markers"
const VRF_CATALOGUE := "VRF-18.1-job-name-catalogue"
const VRF_KEYS := "VRF-18.1-key-liveness"
const FOOTER := ["v: View Unit", "z: Go to Unit", "b: Go to Bld",
	"m: Manager", "x: Remove Worker", "r: Set Job Repeat",
	"j: View Job", "s: Suspend Job", "c: Cancel Job"]
const IDLE_STATUS := ["Sleep", "Eat", "Drink", "On Break", "No Job"]
## Attested ref26 names; spec leads stay VERIFY-tagged rows.
const ATTESTED := ["Construct Building", "Plant Seeds",
	"Harvest Plants", "No Job"]
const SPEC_LEADS := ["Store Item in Stockpile", "Dig Channel",
	"Sleep", "Eat", "Drink", "On Break"]

static func catalogue() -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	var seen := {}
	for t in JobCancellationCatalogue.JOB_DISPLAY_NAMES:
		var name := str(JobCancellationCatalogue.JOB_DISPLAY_NAMES[t])
		if seen.has(name): continue
		seen[name] = true
		out.append({"type": t, "name": name, "kind": kind_of(t),
			"source": "ref26" if name in ATTESTED else
				"spec-lead" if name in SPEC_LEADS else "interim"})
	for extra in [["harvest_plants", "Harvest Plants", "designation"],
			["channel_dig", "Dig Channel", "designation"]]:
		if not seen.has(extra[1]):
			seen[extra[1]] = true
			out.append({"type": extra[0], "name": extra[1],
				"kind": extra[2], "source": "ref26" if
				extra[1] in ATTESTED else "spec-lead"})
	for s in IDLE_STATUS:
		if not seen.has(s):
			seen[s] = true
			out.append({"type": "idle_" + s.to_lower().replace(" ", "_"),
				"name": s, "kind": "idle-status",
				"source": "ref26" if s in ATTESTED else "spec-lead"})
	return out

static func kind_of(t: String) -> String:
	if t.begins_with("haul") or t.begins_with("store"): return "hauling"
	if t in ["mine", "dig", "dig_up_stair", "dig_down_stair", "dig_ud_stair", "dig_up_ramp", "remove_stairs", "channel", "chop",
			"gather_plants", "smooth", "engrave", "fortify",
			"remove_construction", "plant_seeds", "fish"]:
		return "designation"
	return "workshop"

static func shares() -> Dictionary:
	var s := {"workshop": 0, "hauling": 0, "designation": 0,
		"idle-status": 0}
	for r in catalogue(): s[r["kind"]] += 1
	s["total"] = catalogue().size()
	return s

## One catalogue, every consumer: unknown type is an error form
## naming the missing row, never a composed/generic name.
static func name_for(job: Dictionary) -> String:
	return JobNameCatalogueOwner.resolve(job)

static func worker_cell(row: Dictionary) -> String:
	if not bool(row.get("is_job", false)):
		var u: Dictionary = row.get("unit", {})
		return "%s, %s" % [CreatureTable.format_creature_name(u),
			str(u.get("profession", "Peasant"))]
	if int(row.get("worker_id", 0)) <= 0: return "Inactive"
	var u2: Dictionary = row.get("unit", {})
	if u2.is_empty(): return "Inactive"
	return "%s, %s" % [CreatureTable.format_creature_name(u2),
		str(u2.get("profession", "Peasant"))]

static func validate() -> Array[String]:
	var errs: Array[String] = []
	var s := shares()
	if int(s["workshop"]) + int(s["hauling"]) + \
			int(s["designation"]) + int(s["idle-status"]) != \
			int(s["total"]): errs.append("shares")
	for n in ATTESTED + SPEC_LEADS:
		var found := false
		for r in catalogue():
			if r["name"] == n: found = true
		if not found: errs.append("missing " + n)
	if FOOTER.size() != 9: errs.append("footer")
	if worker_cell({"is_job": true, "worker_id": 0}) != "Inactive":
		errs.append("inactive")
	return errs
