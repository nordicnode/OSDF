extends RefCounted
## Prompt 19.22 sole owner: economic-stone reservation verdict
## per consumer class, staged release on permission flip, and
## starvation feedback. 19.2 keeps stone screen/permissions,
## 12.43 keeps substitution verdicts, 18.9 cancellation
## specificity: cited, never restated. No rival register.
## Every row prints full tuple: input material/state, consumer,
## exactness/substitution verdict, retained facts, byproduct/
## waste fate, provenance carried forward.
## Genuine screen text (ref48, 19.2): restricted stones are
## reserved for use by the listed tasks. Consumer cells below
## are interim candidate/project-chosen/non-classic behind
## VERIFY-30.10-reservation-consumers; PARTIAL naming it.
## Hazard ruling (faithful-vs-repaired, VERIFY-flagged): a
## consumer nobody ruled eating reserved flux while the screen
## claims protection is REPAIRED here (new consumers inherit
## no verdict and are refused reserved stone), never silently
## preserved; if staged genuine DF shows a bypass, that row
## flips to faithful-preserved beside the register ID.
const StonePermissions = preload("res://scripts/stone_permissions.gd")
const REGISTER_IDS := ["VERIFY-30.10-reservation-consumers"]
const OPEN_IDS := REGISTER_IDS
# verdict: honours | bypasses | honours_exception
# exception: extra flag that converts honours -> allowed.
# flip: staged fate when permission flips to restricted
# mid-job (release = back to stock, claim cleared, job
# re-seeks; consume = as staged; hold = until job ends).
# feedback: starvation surface/reason/repeat (18.9 cited).
const ROWS := {
	"generic_stone_job": {"verdict": "honours", "exception": "",
		"flip": "release", "feedback": "Needs non-economic rock"},
	"construction": {"verdict": "honours_exception",
		"exception": "chosen_stone", "flip": "release",
		"feedback": "Needs non-economic rock"},
	"mechanisms": {"verdict": "honours", "exception": "",
		"flip": "release", "feedback": "Needs non-economic rock"},
	"crafts": {"verdict": "honours", "exception": "",
		"flip": "release", "feedback": "Needs non-economic rock"},
	"mood_demand": {"verdict": "honours_exception",
		"exception": "named_material", "flip": "release",
		"feedback": "Needs non-economic rock"},
	"mandate": {"verdict": "honours_exception",
		"exception": "named_material", "flip": "release",
		"feedback": "Needs non-economic rock"},
	"building_material_selection": {"verdict": "honours_exception",
		"exception": "chosen_stone", "flip": "release",
		"feedback": "Needs non-economic rock"},
	"listed_reaction": {"verdict": "bypasses", "exception": "",
		"flip": "consume", "feedback": ""},
}
const CONSUMERS := ["generic_stone_job", "construction",
	"mechanisms", "crafts", "mood_demand", "mandate",
	"building_material_selection", "listed_reaction"]
# Job type -> consumer class (19.2 generic/named lists cited).
static func consumer_for_job(jtype: String, extra: Dictionary) -> String:
	var named := str(extra.get("consumer_class", ""))
	if named != "":
		return named
	if jtype in StonePermissions.NAMED_JOBS:
		return "listed_reaction"
	if jtype in ["make_mechanism", "mechanisms"]:
		return "mechanisms"
	if jtype in ["make_rock_crafts", "rock_crafts"]:
		return "crafts"
	if jtype.begins_with("construct") or jtype.begins_with("build_"):
		return "construction"
	if jtype.begins_with("mood"):
		return "mood_demand"
	if jtype.begins_with("mandate"):
		return "mandate"
	if jtype in StonePermissions.GENERIC_JOBS:
		return "generic_stone_job"
	return ""
static func row(consumer: String) -> Dictionary:
	return (ROWS.get(consumer, {}) as Dictionary).duplicate(true)
static func tuple_for(consumer: String, stone_id: String,
		restricted: bool) -> Array:
	var r := row(consumer)
	if r.is_empty():
		return [stone_id + " restricted=" + str(restricted), consumer,
			"no verdict row: refused reserved stone (no analogy)",
			"material identity retained", "none; not consumed",
			"provenance unchanged in stock"]
	return [stone_id + " restricted=" + str(restricted), consumer,
		str(r["verdict"]) + ("" if str(r["exception"]) == "" else
			" except " + str(r["exception"])),
		"material identity retained if consumed; reservation state retained if refused",
		"none; refused stone stays in stock, consumed stone becomes the job output",
		"stone definition/provenance carried into output or stock unchanged"]
## Core verdict. Unrestricted stone: allowed for all.
## Restricted: bypasses allowed; honours refused; exception
## allowed only when its named flag is set. Unknown consumer
## refused reserved stone (inherits no verdict by analogy).
static func can_consume(perms: Dictionary, consumer: String,
		stone_id: String, extra: Dictionary = {},
		present_layers: Array = []) -> Dictionary:
	var restricted := StonePermissions.is_restricted(
		perms, stone_id, present_layers)
	var r := row(consumer)
	var allowed := false
	var why := ""
	if not restricted:
		allowed = true; why = "unrestricted"
	elif r.is_empty():
		why = "no_verdict_row"
	elif str(r["verdict"]) == "bypasses":
		allowed = true; why = "listed_task_bypass"
	elif str(r["verdict"]) == "honours_exception" \
			and bool(extra.get(str(r["exception"]), false)):
		allowed = true; why = "exception:" + str(r["exception"])
	else:
		why = "reservation_honoured"
	return {"allowed": allowed, "restricted": restricted,
		"consumer": consumer, "stone_definition_id": stone_id,
		"why": why, "tuple": tuple_for(consumer, stone_id, restricted),
		"feedback": "" if allowed else starvation_feedback(consumer, stone_id),
		"substitution": "reserved stone is a protected class (12.43 cited); no substitution path reaches it where this row forbids direct use"}
## Substitution interaction (12.43 cited, not restated): a
## starved job may substitute only to unrestricted stone.
static func substitute_candidates(perms: Dictionary,
		consumer: String, candidate_ids: Array,
		extra: Dictionary = {}, present_layers: Array = []) -> Array:
	var out: Array = []
	for id in candidate_ids:
		if bool(can_consume(perms, consumer, str(id), extra,
				present_layers)["allowed"]):
			out.append(str(id))
	return out
## Staged release on flip. staged: {consumer, stone_id,
## item_id, extra}. Flip to restricted: per-row flip fate.
## Flip to unrestricted: consume as staged, never stranded.
## A flip never retroactively authorises consumption the row
## forbade when staging occurred: such staging releases.
static func flip_staged(staged: Dictionary,
		now_restricted: bool) -> Dictionary:
	var consumer := str(staged.get("consumer", ""))
	var r := row(consumer)
	var fate := "release"
	if not now_restricted:
		fate = "consume"
	elif not r.is_empty():
		fate = str(r["flip"])
		# Exception consumers staged without their flag were
		# never authorised: release, do not grandfather.
		if str(r["verdict"]) == "honours_exception" \
				and not bool((staged.get("extra", {}) as Dictionary)
					.get(str(r["exception"]), false)):
			fate = "release"
		elif str(r["verdict"]) == "honours_exception":
			fate = "consume"
	return {"fate": fate, "consumer": consumer,
		"item_id": int(staged.get("item_id", 0)),
		"stranded": false,
		"tuple": tuple_for(consumer,
			str(staged.get("stone_id", "")), now_restricted)}
## Starvation feedback: material-specific reservation reason,
## never generic shortage. Classic cancellation string cited
## from 12.23 catalogue row NEEDS_NON_ECONOMIC_ITEM.
static func starvation_feedback(consumer: String,
		stone_id: String) -> String:
	var r := row(consumer)
	var base := str(r.get("feedback", "Needs non-economic rock"))
	if base == "":
		base = "Needs non-economic rock"
	return base + " (" + stone_id + " reserved; " + consumer + ")"
## Once per state change: caller keeps seen dict; same
## consumer+stone+restricted state does not repeat, a flip
## re-arms. (18.9 specificity cited.)
static func feedback_once(seen: Dictionary, consumer: String,
		stone_id: String, restricted: bool) -> String:
	var key := consumer + "|" + stone_id + "|" + str(restricted)
	if seen.has(key):
		return ""
	seen[key] = true
	return starvation_feedback(consumer, stone_id)
static func validate() -> Array:
	var errs: Array = []
	for c in CONSUMERS:
		var r := row(c)
		if r.is_empty():
			errs.append("missing row " + c)
			continue
		if str(r["verdict"]) not in ["honours", "bypasses",
				"honours_exception"]:
			errs.append("bad verdict " + c)
		if str(r["verdict"]) == "honours_exception" \
				and str(r["exception"]) == "":
			errs.append("exception unnamed " + c)
		if str(r["flip"]) not in ["release", "consume", "hold"]:
			errs.append("bad flip " + c)
		if tuple_for(c, "marble", true).size() != 6:
			errs.append("tuple incomplete " + c)
	return errs
