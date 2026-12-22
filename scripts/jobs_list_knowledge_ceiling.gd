class_name JobsListKnowledgeCeiling
extends RefCounted

## Prompt 18.20 sole owner: jobs-list knowledge
## ceiling, job existence, location and designation
## probing of hidden space. Host Prompt 18 (jobs
## list shell) is cited, never restated. Neighbours
## 18.9 (cancellation specificity by reporter
## knowledge) and 12.39 (cancellation as
## communication) are cited only; the cancellation
## ceiling here must stay consistent with 18.9 and
## neither neighbour is re-audited. Knowledge fields
## cite the Prompt 70.34 template (subject fact and
## host, knower set with per-knower state, learning
## channel and revelation moment, display and action
## ceiling per surface, leakage verdict per side
## channel, propagation rule, persistence, decay and
## forgetting, correction channel and stale or false
## belief action, save, load and mode-transfer fate).
## No rival vocabulary is minted. Subordinate
## registers 140.20 and 444.17 are cited by label
## only.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): a revealed tile is any tile with a
## description when looked at; all above-ground tiles
## start revealed, subterranean tiles must be revealed
## by digging into them, and tiles adjacent to a
## revealed tile are also revealed. Underground
## features such as caverns and magma pools start
## hidden and must be discovered by miners; breaching
## one displays a discovery message and reveals a
## chunk of the feature. Designating ores and gems,
## and automining ore and gems, work only on revealed
## tiles. Tiles adjacent to magma are warm: revealed
## unmined tiles flash when digging designations are
## placed, and unrevealed mining-designated tiles
## cancel their designation with a warm stone warning
## once they are revealed; the damp stone form is the
## same for water, the cancellation pauses and zooms
## to the located stone, and the fluid may be beside,
## above or below that tile, which the player usually
## does not know. The job list shows current jobs and
## can zoom to the unit or the building, unworked jobs
## show as inactive, and a job cancellation is
## announced with a stated reason. Items and buildings
## the player hides stay usable and viewable in look
## mode, which is a display choice, not undiscovered
## space, and the 2 are never conflated here.
##
## PARTIAL: no staged genuine 0.47.05 record pins
## which jobs touching undiscovered items, areas,
## blockages, creatures, fluids or materials are
## listed, located or attributed, or how far repeated
## designation probing can map hidden space, so every
## row below is interim, project-chosen and
## non-classic behind the 1 open row
## VERIFY-40.28-18-20-knowledge, except the genuine
## damp and warm stone cancellation, which is kept as
## a faithful leak bounded to adjacency. Owner not yet
## wired into the live fortress loop. No FULL claim.

# Host and neighbours are cited by owner id only:
# preloading the jobs list shell drags in global
# class names an archive staging copy cannot resolve.
const PROMPT_OWNER := "18.20"
const HOST_OWNER := "18"
const TEMPLATE_OWNER := "70.34"
const REPORTER_OWNER := "18.9"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-40.28-18-20-knowledge"
const VRF_IDS: Array[String] = [VRF_ID]
const VAGUE_CANCELLATION := "cancels job: cannot reach target"
const PROBE_REFUSAL := "designation not accepted here"
const PROBE_ACCEPTED := "designation accepted"

const SURFACES: Array[String] = [
	"job_row", "worker", "location",
	"cancellation", "designation_response",
]
const HIDDEN_FACTS: Array[String] = [
	"undiscovered_item", "undiscovered_area",
	"hidden_blockage", "hidden_creature",
	"hidden_fluid", "hidden_material",
]
const HAZARDS := [
	{"hazard": "a job row, location or cancellation mapping hidden space or items",
		"ruling": "repaired",
		"rule": "a job touching an undiscovered fact is listed only in coarse form with no worker, no precise location and 1 vague cancellation wording shared by every hidden cause, so absent and undiscovered targets present identically"},
	{"hazard": "designation probing surveying hidden geometry through refusal patterns",
		"ruling": "repaired_with_faithful_leak",
		"rule": "acceptance and refusal over hidden space neither confirm nor deny, so repeated probing extracts nothing; the 1 genuine exception is the damp or warm stone cancellation on reveal, kept as a faithful leak bounded to fluid adjacency within 1 tile with direction unstated"},
	{"hazard": "worker assignment and job timing disclosing the hidden fact the row withholds",
		"ruling": "repaired",
		"rule": "no worker is sent toward an undiscovered fact and the wait before a vague cancellation is the same fixed delay for absent and undiscovered targets, so who is sent and when it cancels carry no signal"},
]

# verdict: closed, neither_confirm_nor_deny,
# faithful_leak_bounded or impossible.
# form: coarse_row, no_worker, no_location,
# vague_wording, uniform_response, damp_warm_cancel
# or impossible.
const RULES := {
	"job_row": {
		"undiscovered_item": ["closed", "coarse_row",
			"the job is listed only as a coarse row naming the job family, never the undiscovered item, its kind or its count",
			"subterranean tiles and their contents are revealed only by digging into them"],
		"undiscovered_area": ["closed", "coarse_row",
			"the job is listed only as a coarse row; the undiscovered area it touches is not named, sized or outlined",
			"caverns and magma pools start hidden and must be discovered by miners"],
		"hidden_blockage": ["closed", "coarse_row",
			"the row shows the job as inactive or waiting in the same form as any unworked job; the blockage is not named",
			"unworked jobs show as inactive on the jobs list"],
		"hidden_creature": ["closed", "coarse_row",
			"the row never names or counts a creature nobody has seen; interruption is shown only in the coarse form",
			"no genuine record pins a hidden creature on the jobs list; interim only"],
		"hidden_fluid": ["faithful_leak_bounded", "coarse_row",
			"the row itself stays coarse; only the genuine damp or warm stone cancellation may signal fluid adjacency, bounded as rowed",
			"unrevealed mining designations cancel with a warm or damp stone warning once revealed"],
		"hidden_material": ["closed", "coarse_row",
			"the row never names an undiscovered ore, gem or stone; a struck-mineral announcement belongs to discovery, not to the row",
			"designating ores and gems works only on revealed tiles"],
	},
	"worker": {
		"undiscovered_item": ["closed", "no_worker",
			"no worker is assigned or shown travelling to an undiscovered item; the job waits workerless in the same form as an absent target",
			"no genuine record pins assignment toward undiscovered items; interim only"],
		"undiscovered_area": ["closed", "no_worker",
			"no worker is shown entering or pathing through an undiscovered area before it is breached and revealed",
			"breaching a hidden feature reveals a chunk of it at the discovery moment"],
		"hidden_blockage": ["closed", "no_worker",
			"the worker stops at the last entitled tile; where they stop does not trace the hidden blockage outline",
			"no genuine record pins worker stopping points at hidden blockages; interim only"],
		"hidden_creature": ["closed", "no_worker",
			"no worker is routed around, toward or away from a creature nobody has seen, so their path carries no signal",
			"no genuine record pins routing around hidden creatures; interim only"],
		"hidden_fluid": ["closed", "no_worker",
			"the miner is not routed by hidden fluid; only the damp or warm cancellation on reveal stops the dig, as rowed",
			"warm and damp tiles flash when digging designations are placed on revealed tiles"],
		"hidden_material": ["closed", "no_worker",
			"no worker is sent to gather, haul or work an undiscovered material before discovery entitles the fortress",
			"automining ore and gems can only be designated on revealed ores and gems"],
	},
	"location": {
		"undiscovered_item": ["closed", "no_location",
			"zoom and location are refused or land on the last entitled tile; the undiscovered item position is never shown",
			"the job list can zoom to the unit or building of a listed job"],
		"undiscovered_area": ["closed", "no_location",
			"no zoom, outline or extent is shown for an undiscovered area; location precision stops at entitled knowledge",
			"tiles adjacent to a revealed tile are revealed; deeper tiles are not"],
		"hidden_blockage": ["closed", "no_location",
			"the reported location is the worker or job origin, never the hidden blockage tile, so failures cannot triangulate it",
			"no genuine record pins blockage location reporting; interim only"],
		"hidden_creature": ["closed", "no_location",
			"no location is reported for a creature nobody has seen, in the row, the zoom or the cancellation",
			"no genuine record pins hidden creature locations on job surfaces; interim only"],
		"hidden_fluid": ["faithful_leak_bounded", "damp_warm_cancel",
			"the damp or warm cancellation zooms to the located stone only; the fluid may be beside, above or below it and that direction is not stated",
			"the damp or warm cancellation pauses and zooms to where the stone was located"],
		"hidden_material": ["closed", "no_location",
			"no vein, cluster or gem location is shown before the tile is revealed by digging",
			"a revealed tile is any tile that has a description when looked at"],
	},
	"cancellation": {
		"undiscovered_item": ["neither_confirm_nor_deny", "vague_wording",
			"1 vague cancellation wording, identical for an absent item and an undiscovered one, naming neither",
			"a job cancellation is announced with a stated reason; the ceiling on that reason cites Prompt 18.9"],
		"undiscovered_area": ["neither_confirm_nor_deny", "vague_wording",
			"the same vague wording as every hidden cause; the undiscovered area is neither confirmed nor denied",
			"the reporter knowledge ceiling is cited from Prompt 18.9, never restated"],
		"hidden_blockage": ["neither_confirm_nor_deny", "vague_wording",
			"path failure wording stays vague and identical whether the way is blocked, absent or undiscovered",
			"no genuine record pins path-failure wording against hidden blockages; interim only"],
		"hidden_creature": ["neither_confirm_nor_deny", "vague_wording",
			"interruption by an unseen creature uses the same vague wording; the creature is never named before it is seen",
			"dwarves spooked by hostile creatures cancel their jobs; naming follows sight, interim only"],
		"hidden_fluid": ["faithful_leak_bounded", "damp_warm_cancel",
			"the genuine damp or warm stone cancellation wording is kept exactly, bounded to adjacency within 1 tile, direction unstated",
			"digging designation cancelled: damp stone located, and the warm stone form for magma"],
		"hidden_material": ["neither_confirm_nor_deny", "vague_wording",
			"a job failing for want of an undiscovered material cancels in the same vague wording, naming no material",
			"no genuine record pins material-want wording against undiscovered materials; interim only"],
	},
	"designation_response": {
		"undiscovered_item": ["neither_confirm_nor_deny", "uniform_response",
			"designating over hidden space answers identically whether an undiscovered item is there or nothing is there",
			"bulk item designations mark objects the player can already see; hidden contents are interim only"],
		"undiscovered_area": ["neither_confirm_nor_deny", "uniform_response",
			"a digging designation over undiscovered stone is accepted or refused in 1 uniform form that maps no geometry",
			"exploratory mining digs to see; the designation itself reveals nothing before the dig"],
		"hidden_blockage": ["neither_confirm_nor_deny", "uniform_response",
			"acceptance and refusal do not differ between a hidden blockage, solid stone and open hidden space",
			"no genuine record pins designation responses against hidden blockages; interim only"],
		"hidden_creature": ["impossible", "impossible",
			"a designation response cannot be caused by a hidden creature; creatures interrupt workers, they do not answer designations",
			"hostile creatures spook dwarves into cancelling jobs, which is the cancellation surface, not this one"],
		"hidden_fluid": ["faithful_leak_bounded", "damp_warm_cancel",
			"placing a designation reveals nothing; on reveal, the damp or warm cancellation fires as the bounded faithful leak",
			"unrevealed mining-designated tiles cancel with a warm stone warning once they are revealed"],
		"hidden_material": ["neither_confirm_nor_deny", "uniform_response",
			"ore and gem designation modes answer only for revealed tiles, so probing them over hidden space maps no vein",
			"designating ores and gems only works on revealed tiles"],
	},
}

var knowledge: Dictionary = {}
var beliefs: Dictionary = {}
var probe_answers: Dictionary = {}


static func census() -> Dictionary:
	var impossible := 0
	var leaks := 0
	for s in SURFACES:
		for f in HIDDEN_FACTS:
			var verdict := str(RULES[s][f][0])
			if verdict == "impossible":
				impossible += 1
			elif verdict == "faithful_leak_bounded":
				leaks += 1
	return {
		"surfaces": SURFACES.size(),
		"hidden_facts": HIDDEN_FACTS.size(),
		"rows": SURFACES.size() * HIDDEN_FACTS.size(),
		"impossible_rows": impossible,
		"faithful_leak_rows": leaks,
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"generic_form": false,
	}


static func row(surface: String,
		hidden_fact: String) -> Dictionary:
	if surface not in SURFACES \
			or hidden_fact not in HIDDEN_FACTS:
		return {}
	var r: Array = RULES[surface][hidden_fact]
	return {
		"surface": surface,
		"hidden_fact": hidden_fact,
		"subject_fact_and_host": hidden_fact + " touched by a job under host Prompt 18, cited never restated",
		"knower_set": "player, the individual worker, the fortress and any external reader share 1 ceiling here; no knower is entitled past discovery",
		"per_knower_state": "unknown before discovery, known from the discovery moment, stale-as-of only where a belief row below says so",
		"learning_channel": "digging into the tile, breaching the feature, or seeing the creature or item; revelation sharpens every surface at that moment and not before",
		"display_action_ceiling": str(r[2]),
		"leakage_verdict": str(r[0]),
		"surface_form": str(r[1]),
		"inference_bound": "nothing beyond the printed form: absent and undiscovered targets present identically, and repeated probing returns the same answer set",
		"propagation": "no propagation: no rumour, report or list refresh carries the hidden fact to any knower before discovery; the reporter ceiling cites Prompt 18.9",
		"persistence_decay_forgetting": "the ceiling persists across list refreshes and menu paths; entitled knowledge does not decay or get forgotten in this layer",
		"correction_channel": "discovery itself corrects the ceiling; a stale belief persists only until the tile, item or creature is next seen, then sharpens or clears",
		"stale_false_action": "acting on a stale job belief is permitted only in the coarse form; no precise location, worker or wording is computed from live truth against the ceiling",
		"save_load_mode_fate": "knowledge state, beliefs and probe answers survive save, load and mode transfer unchanged; reloading never sharpens a surface early",
		"genuine_anchor": str(r[3]),
		"host_cited": HOST_OWNER,
		"template_cited": TEMPLATE_OWNER,
		"reporter_cited": REPORTER_OWNER,
		"interim": true,
		"label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}


static func hazard_rows() -> Array:
	var out: Array = []
	for h in HAZARDS:
		var r: Dictionary = (h as Dictionary).duplicate()
		r["interim"] = true
		r["label"] = INTERIM_LABEL
		r["verify"] = VRF_IDS.duplicate()
		out.append(r)
	return out


static func fixture_legs() -> Array:
	var legs: Array = []
	for s in SURFACES:
		legs.append({
			"leg": s + "_hidden_space_probing_staged",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"absent and undiscovered targets never present differently",
				"a coarse row never names the hidden fact",
				"no worker is ever sent toward an undiscovered fact",
				"location is never more precise than entitled knowledge",
				"cancellation wording never distinguishes hidden causes",
				"repeated probing never maps hidden geometry or contents",
				"discovery never sharpens a surface before its moment",
				"a stale belief never survives its correction channel",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if SURFACES.size() != 5 or HIDDEN_FACTS.size() != 6:
		errs.append("census size")
	var impossible := 0
	var leaks := 0
	for s in SURFACES:
		for f in HIDDEN_FACTS:
			var pair := row(s, f)
			if pair.is_empty():
				errs.append("missing row " + s + "/" + f)
				continue
			if str(pair["leakage_verdict"]) == "impossible":
				impossible += 1
			elif str(pair["leakage_verdict"]) \
					== "faithful_leak_bounded":
				leaks += 1
			for field in ["subject_fact_and_host", "knower_set",
					"per_knower_state", "learning_channel",
					"display_action_ceiling", "inference_bound",
					"propagation", "persistence_decay_forgetting",
					"correction_channel", "stale_false_action",
					"save_load_mode_fate", "genuine_anchor"]:
				if str(pair.get(field, "")).is_empty():
					errs.append("empty " + field + " " + s + "/" + f)
			if not bool(pair["interim"]):
				errs.append("unlabelled " + s + "/" + f)
	if impossible != 1:
		errs.append("impossible count %d" % impossible)
	if leaks != 4:
		errs.append("faithful leak count %d" % leaks)
	if str(row("designation_response", "hidden_creature")["leakage_verdict"]) != "impossible" \
			or str(row("cancellation", "hidden_fluid")["leakage_verdict"]) != "faithful_leak_bounded" \
			or str(row("job_row", "undiscovered_item")["surface_form"]) != "coarse_row" \
			or str(row("worker", "undiscovered_area")["surface_form"]) != "no_worker" \
			or str(row("location", "hidden_blockage")["surface_form"]) != "no_location" \
			or str(row("designation_response", "hidden_material")["leakage_verdict"]) != "neither_confirm_nor_deny":
		errs.append("pinned rows")
	if not row("unknown", "undiscovered_item").is_empty() \
			or not row("job_row", "unknown").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 3:
		errs.append("hazards")
	return errs


# Engine: entitled-knowledge presentation. Live truth
# is an input the ceiling filters, never a surface
# source: before discovery, absent and undiscovered
# targets present identically on every surface.
func discover(fact_id: String) -> void:
	knowledge[fact_id] = "known"
	beliefs.erase(fact_id)


func is_entitled(fact_id: String) -> bool:
	return str(knowledge.get(fact_id, "unknown")) == "known"


func present_job(job: Dictionary) -> Dictionary:
	# job: family, fact_id, fact_class, worker, location,
	# target_present (live truth, filtered by ceiling).
	var fact_id := str(job.get("fact_id", ""))
	if is_entitled(fact_id):
		return {"standing": "sharp_row",
			"row": str(job.get("family", "")),
			"worker": str(job.get("worker", "")),
			"location": job.get("location", []),
			"location_precision": "exact"}
	return {"standing": "coarse_row",
		"row": str(job.get("family", "")) + " (waiting)",
		"worker": "",
		"location": [],
		"location_precision": "none"}


func cancel_job(job: Dictionary) -> Dictionary:
	var fact_id := str(job.get("fact_id", ""))
	var fact_class := str(job.get("fact_class", ""))
	if fact_class == "hidden_fluid" \
			and bool(job.get("revealed", false)):
		# Genuine faithful leak, bounded: adjacency
		# within 1 tile, direction unstated.
		return {"standing": "damp_warm_cancel",
			"text": "digging designation cancelled: "
				+ str(job.get("fluid_word", "damp"))
				+ " stone located",
			"zoom": job.get("location", []),
			"inference_bound": "fluid adjacent within 1 tile, direction unstated"}
	if is_entitled(fact_id):
		return {"standing": "named_cancel",
			"text": "cancels job: "
				+ str(job.get("reason", "target unavailable")),
			"zoom": job.get("location", [])}
	# 1 vague form, fixed delay: wording and timing
	# are identical for absent and undiscovered.
	return {"standing": "vague_cancel",
		"text": VAGUE_CANCELLATION, "zoom": [],
		"delay_ticks": 10}


func probe_designation(cell: String,
		truth: String) -> Dictionary:
	# truth: absent, undiscovered_item, undiscovered_area,
	# hidden_blockage, hidden_material or revealed.
	# The answer is a function of entitled knowledge
	# only, so probing cannot map hidden space.
	var answer := PROBE_REFUSAL
	if truth == "revealed":
		answer = PROBE_ACCEPTED
	probe_answers[cell] = answer
	return {"standing": "probe_answered", "cell": cell,
		"answer": answer}


func probe_sweep(cells: Dictionary) -> Dictionary:
	var answers: Dictionary = {}
	for cell in cells:
		var r := probe_designation(str(cell),
			str(cells[cell]))
		answers[str(r["answer"])] = true
	return {"distinct_answers": answers.size(),
		"answers": answers.keys()}


func set_belief(fact_id: String, belief: String) -> void:
	beliefs[fact_id] = belief


func present_belief(fact_id: String) -> Dictionary:
	if is_entitled(fact_id):
		return {"standing": "known", "belief": ""}
	if beliefs.has(fact_id):
		return {"standing": "stale_belief",
			"belief": str(beliefs[fact_id]),
			"correction": "next sighting or discovery"}
	return {"standing": "unknown", "belief": ""}


func correct_belief(fact_id: String) -> Dictionary:
	beliefs.erase(fact_id)
	return present_belief(fact_id)


func save_state() -> Dictionary:
	return {"knowledge": knowledge.duplicate(true),
		"beliefs": beliefs.duplicate(true),
		"probe_answers": probe_answers.duplicate(true)}


func load_state(state: Dictionary) -> void:
	knowledge = (state.get("knowledge", {}) as Dictionary).duplicate(true)
	beliefs = (state.get("beliefs", {}) as Dictionary).duplicate(true)
	probe_answers = (state.get(
		"probe_answers", {}) as Dictionary).duplicate(true)
