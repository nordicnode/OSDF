class_name JobNameCatalogue
extends RefCounted
## Prompt 18.3 sole owner: job-name catalogue denominator
## structure. Three separately counted lists, never blended:
## fixed job-type rows, reaction-derived names (verbatim raw
## [NAME:...], denominator cited from the reaction catalogue,
## no rows duplicated here), idle/status strings. Exact
## evidence ref 26-job-list (genuine 0.47.05) viewed decent:
## "Construct Building", "Plant Seeds", "Harvest Plants",
## composed "Pen/Pasture <animal> (Tm..." and "No Job" rows;
## only Construct Building + No Job of the eight spec leads are
## attested there, the rest ship interim candidate,
## project-chosen, non-classic. Genuine reaction raws carry
## lowercase [NAME:make wooden chair] style values, so reaction
## display is verbatim, never title-cased. 18.3 queue-jump
## deadline (before 18.1) missed/carried; PARTIAL while open.
const Cancellation = preload(
	"res://scripts/job_cancellation_catalogue.gd")
const FirstDays = preload(
	"res://scripts/job_names_first_days.gd")
const VRF_FIXED := "VRF-18.3-fixed-job-total"
const VRF_REACTION := "VRF-18.3-reaction-job-names"
const VRF_IDLE := "VRF-18.3-idle-status-total"
const VRF_UNKNOWN := "VRF-18.3-unknown-job-rule"
const UNKNOWN_JOB := "Unknown job"
const T_FIXED_BOUND := [3, 300]
const T_IDLE_BOUND := [5, 50]
## Three designation leads verbatim, unnormalised (spec 18.3).
const FIXED_LEADS: Array[Dictionary] = [
	{"name": "Store Item in Stockpile", "kind": "designation",
		"screens": ["j", "u"], "source": "spec-lead interim"},
	{"name": "Construct Building", "kind": "designation",
		"screens": ["j", "u"], "source": "ref26 attested"},
	{"name": "Dig Channel", "kind": "designation",
		"screens": ["j", "u"], "source": "spec-lead interim"},
]
const IDLE_LEADS: Array[String] = ["Sleep", "Eat", "Drink",
	"On Break", "No Job"]
const LEAD_TYPES := {
	"haul": "Store Item in Stockpile",
	"construct_building": "Construct Building",
	"build_furniture": "Construct Building",
	"channel": "Dig Channel",
	"channel_dig": "Dig Channel",
}
static var _logged: Dictionary = {}
static var error_log: Array[String] = []

static func fixed_rows() -> Array[Dictionary]:
	return FIXED_LEADS.duplicate(true)

static func idle_rows() -> Array[String]:
	return IDLE_LEADS.duplicate()

static func shares() -> Dictionary:
	# Interim transcribed shares only; W + H + D = transcribed,
	# and = T_fixed once fully transcribed.
	return {"workshop": 0, "hauling": 0, "designation": 3,
		"transcribed": 3}

static func print_lines() -> Array[String]:
	return [
		"fixed: 3 of T_fixed, T_fixed interim-bounded [3, 300]",
		"shares interim W = 0, H = 0, D = 3",
		"reaction: verbatim raw [NAME:...], denominator cited" +
			" from reaction catalogue, no rows duplicated here",
		"idle/status: 5 of T_idle, T_idle interim-bounded [5, 50]",
	]

## Runtime resolution. Reaction job: raw [NAME:...] verbatim,
## character for character. Idle/status: own list. Fixed lead:
## lead row. Other known fixed types delegate to the existing
## display table (12.5/18.1 cited). Anything else is
## report-and-skip: candidate "Unknown job", one error-log
## line per job instance, fort never hard-stops, never an
## invented/blank/neighbouring name.
static func resolve(job: Dictionary) -> String:
	if job.has("reaction") or job.has("reaction_name"):
		var rn := str(job.get("reaction_name", ""))
		if not rn.is_empty():
			return rn
		return _unknown(job, str(job.get("reaction", "")))
	var idle := str(job.get("idle_status", ""))
	if idle in IDLE_LEADS:
		return idle
	var jtype := str(job.get("type", "")).strip_edges().to_lower()
	# 18.4 first-days rows cited, never restated here.
	var fd: String = FirstDays.render(job, "j")
	if not fd.is_empty():
		return fd
	if LEAD_TYPES.has(jtype):
		return str(LEAD_TYPES[jtype])
	var delegated := Cancellation.get_job_display_name(job)
	if delegated.begins_with("UNKNOWN JOB"):
		return _unknown(job, jtype)
	return delegated

static func _unknown(job: Dictionary, token: String) -> String:
	var key := str(job.get("id", job.get("instance_id", token)))
	if not _logged.has(key):
		_logged[key] = true
		var line := "Unknown job: " + (
			token if not token.is_empty() else key)
		error_log.append(line)
		push_warning(line)
	return UNKNOWN_JOB

static func reset_error_log() -> void:
	_logged.clear()
	error_log.clear()

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if FIXED_LEADS.size() != 3: errs.append("fixed leads")
	if IDLE_LEADS.size() != 5: errs.append("idle leads")
	for r in FIXED_LEADS:
		if str(r["name"]) in IDLE_LEADS:
			errs.append("idle in fixed " + str(r["name"]))
	var s := shares()
	if int(s["workshop"]) + int(s["hauling"]) + \
			int(s["designation"]) != int(s["transcribed"]):
		errs.append("shares sum")
	if T_FIXED_BOUND != [3, 300]: errs.append("fixed bound")
	if T_IDLE_BOUND != [5, 50]: errs.append("idle bound")
	return errs
