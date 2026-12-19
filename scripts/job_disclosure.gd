class_name JobDisclosure
extends RefCounted
## Prompt 18.5 sole owner: job visibility under ignorance.
## Exact evidence: ref 26-job-list viewed decent-sized (cyan job,
## grey Inactive, white target, olive worker, footer v/z/b/m/x/r/j/
## s/c); interface.txt [BIND:D_JOBLIST][KEY:j]. No genuine staged
## 0.47.05 capture exists for hidden/covert/unrevealed-target jobs,
## so listing, zoom and specificity rows are interim candidate
## project-chosen non-classic behind VRF-18.5-job-disclosure
## (verify-decision, knowledge-class, deadline before first
## post-70 job consumer). PARTIAL while open, never pass.
## Cited never restated: 18 names/columns/keys, 12.5 reason
## taxonomy by label, 12.13 cancellation behaviour, 12.31
## announcement entitlement, 63.14 knowledge predicates, 68.11
## aliases, 17.5 counts/ordering discipline, 18.6 stale-row
## actions (interim citation only, no private stale rule here).
## Schema per 12.17: entity, knower, surface, timing, grade,
## as_of, naming form.
const VRF := "VRF-18.5-job-disclosure"
const KNOWER := "player"
const SURFACES: Array[String] = ["j", "workshop_queue",
	"burrow", "workshop_profile", "manager_queue"]
## One row per job class. listed: always / discovered_only /
## exposed_only / never. naming target/worker: true/generic/
## unknown. zoom: job/worker/refused_until_discovered/
## last_known. flip: event that makes it appear.
const ROWS: Array[Dictionary] = [
	{"class": "fortress_work_manager", "listed": "always",
		"target": "true", "worker": "true", "zoom": "job",
		"flip": "creation"},
	{"class": "hauling", "listed": "discovered_only",
		"target": "true", "worker": "true",
		"zoom": "refused_until_discovered",
		"flip": "target discovered"},
	{"class": "construction", "listed": "discovered_only",
		"target": "true", "worker": "true",
		"zoom": "refused_until_discovered",
		"flip": "site revealed"},
	{"class": "digging_designation", "listed": "always",
		"target": "generic", "worker": "true", "zoom": "job",
		"flip": "designation (blind dig certifies nothing)"},
	{"class": "medical_recovery", "listed": "always",
		"target": "true", "worker": "true", "zoom": "worker",
		"flip": "creation"},
	{"class": "military_patrol", "listed": "always",
		"target": "generic", "worker": "true", "zoom": "worker",
		"flip": "order given"},
	{"class": "animal_handling", "listed": "discovered_only",
		"target": "true", "worker": "true",
		"zoom": "refused_until_discovered",
		"flip": "animal discovered"},
	{"class": "visitor_merchant_caravan",
		"listed": "discovered_only", "target": "generic",
		"worker": "generic",
		"zoom": "refused_until_discovered",
		"flip": "visitor announced/seen"},
	{"class": "invader_thief_snatcher",
		"listed": "exposed_only", "target": "unknown",
		"worker": "unknown",
		"zoom": "refused_until_discovered",
		"flip": "detected/announced"},
	{"class": "villain_agent_covert",
		"listed": "exposed_only", "target": "unknown",
		"worker": "unknown",
		"zoom": "refused_until_discovered",
		"flip": "agent exposed"},
	{"class": "mood_sealed_workshop", "listed": "always",
		"target": "generic", "worker": "true",
		"zoom": "last_known",
		"flip": "mood announced; sealed contents generic"},
	{"class": "unrevealed_target",
		"listed": "discovered_only", "target": "unknown",
		"worker": "true",
		"zoom": "refused_until_discovered",
		"flip": "target tile revealed"},
	{"class": "suspended_inactive_unreachable",
		"listed": "discovered_only", "target": "generic",
		"worker": "true",
		"zoom": "refused_until_discovered",
		"flip": "area revealed; presence certifies nothing sealed"},
]
## Specificity ladder per 12.5 reason label class. Known blocker:
## exact. Undiscovered: generic. Becomes known later: original
## rung retained, never retroactively upgraded (no discovery
## timestamp), repeated wording identical (no triangulation).
const SPECIFICITY: Array[Dictionary] = [
	{"reason": "INTERRUPTED_BY_CREATURE",
		"known": "exact blocker named",
		"undiscovered": "generic interrupted wording",
		"becomes_known": "original generic retained"},
	{"reason": "DANGEROUS_CREATURE",
		"known": "blocker class named",
		"undiscovered": "generic unreachable wording",
		"becomes_known": "original generic retained"},
	{"reason": "NO_PATH",
		"known": "generic unreachable wording",
		"undiscovered": "generic unreachable wording",
		"becomes_known": "identical wording"},
	{"reason": "ITEM_INACCESSIBLE",
		"known": "blocker class named",
		"undiscovered": "generic unreachable wording",
		"becomes_known": "original generic retained"},
	{"reason": "CREATURE_OCCUPYING_SITE",
		"known": "exact blocker named",
		"undiscovered": "generic interrupted wording",
		"becomes_known": "original generic retained"},
	{"reason": "DANGEROUS_TERRAIN",
		"known": "blocker class named",
		"undiscovered": "generic unreachable wording",
		"becomes_known": "original generic retained"},
]

static func row_for(job: Dictionary) -> Dictionary:
	var cls := str(job.get("job_class", ""))
	if cls == "":
		if bool(job.get("covert", false)):
			cls = "villain_agent_covert"
		elif bool(job.get("hostile", false)):
			cls = "invader_thief_snatcher"
		elif not bool(job.get("target_discovered", true)):
			cls = "unrevealed_target"
		else:
			cls = "fortress_work_manager"
	for r in ROWS:
		if str(r["class"]) == cls:
			return r
	return ROWS[ROWS.size() - 2]

static func is_listed(job: Dictionary,
		knowledge: Dictionary = {}) -> bool:
	var row := row_for(job)
	var discovered := bool(knowledge.get("discovered",
		job.get("target_discovered", true)))
	var exposed := bool(knowledge.get("exposed",
		job.get("exposed", false)))
	match str(row["listed"]):
		"always":
			return true
		"discovered_only":
			return discovered
		"exposed_only":
			return exposed
		_:
			return false

## Same filter every surface in the family: a job hidden in [j]
## is hidden in workshop/burrow/profile/manager surfaces too.
static func surface_visible(job: Dictionary, surface: String,
		knowledge: Dictionary = {}) -> bool:
	if surface not in SURFACES:
		return false
	return is_listed(job, knowledge)

static func visible_jobs(jobs: Array,
		knowledge: Dictionary = {}) -> Array:
	var out: Array = []
	for j in jobs:
		var k: Dictionary = knowledge.get(
			str(j.get("id", "")), {})
		if is_listed(j, k):
			out.append(j)
	return out

## Counts/page totals/sort/search see visible jobs only (17.5).
static func visible_count(jobs: Array,
		knowledge: Dictionary = {}) -> int:
	return visible_jobs(jobs, knowledge).size()

static func naming(job: Dictionary,
		knowledge: Dictionary = {}) -> Dictionary:
	if not is_listed(job, knowledge):
		return {"target": "unknown", "worker": "unknown"}
	var row := row_for(job)
	return {"target": str(row["target"]),
		"worker": str(row["worker"])}

## Zoom ruling; {} target means refused. Sealed-but-revealed
## uses last_known; hidden/off-map worker refused via row.
static func zoom_target(job: Dictionary,
		knowledge: Dictionary = {}) -> Dictionary:
	if not is_listed(job, knowledge):
		return {}
	var row := row_for(job)
	match str(row["zoom"]):
		"job":
			return {"x": int(job.get("x", 0)),
				"y": int(job.get("y", 0)),
				"z": int(job.get("z", 0)), "kind": "job"}
		"worker":
			return {"x": int(job.get("worker_x",
				job.get("x", 0))),
				"y": int(job.get("worker_y",
				job.get("y", 0))),
				"z": int(job.get("worker_z",
				job.get("z", 0))), "kind": "worker"}
		"last_known":
			return {"x": int(job.get("last_known_x",
				job.get("x", 0))),
				"y": int(job.get("last_known_y",
				job.get("y", 0))),
				"z": int(job.get("last_known_z",
				job.get("z", 0))), "kind": "last_known"}
		"refused_until_discovered":
			if bool(knowledge.get("discovered",
					job.get("target_discovered", true))):
				return {"x": int(job.get("x", 0)),
					"y": int(job.get("y", 0)),
					"z": int(job.get("z", 0)),
					"kind": "job"}
			return {}
		_:
			return {}

## Specificity rung. was_known_at_cancel pins the rung;
## later discovery never upgrades an issued reason.
static func specificity(reason: String, blocker_known: bool,
		was_known_at_cancel: bool = true) -> String:
	for r in SPECIFICITY:
		if str(r["reason"]) == reason:
			if blocker_known and was_known_at_cancel:
				return str(r["known"])
			if blocker_known and not was_known_at_cancel:
				return str(r["becomes_known"])
			return str(r["undiscovered"])
	return "generic unreachable wording"

static func validate() -> Array[String]:
	var e: Array[String] = []
	if ROWS.size() != 13: e.append("rows")
	if SURFACES.size() != 5: e.append("surfaces")
	if SPECIFICITY.size() != 6: e.append("specificity")
	var seen: Dictionary = {}
	for r in ROWS:
		var c := str(r["class"])
		if seen.has(c): e.append("dup " + c)
		seen[c] = true
		for k in ["listed", "target", "worker", "zoom",
				"flip"]:
			if str(r.get(k, "")) == "":
				e.append(c + " missing " + k)
	var covert := {"job_class": "villain_agent_covert",
		"target_discovered": false}
	if is_listed(covert): e.append("covert listed")
	if not zoom_target(covert).is_empty():
		e.append("covert zoom")
	var haul := {"job_class": "hauling",
		"target_discovered": false, "x": 9, "y": 9, "z": 1}
	if is_listed(haul): e.append("hidden haul listed")
	haul["target_discovered"] = true
	if not is_listed(haul): e.append("discovered haul unlisted")
	if specificity("INTERRUPTED_BY_CREATURE", false) \
			.contains("exact"):
		e.append("hidden blocker named")
	return e
