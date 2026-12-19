extends RefCounted
## Prompt 18.9 sole owner: cancellation reason specificity as a
## function of reporter knowledge, and its zoom gating.
## Exact evidence: attested cancellation strings pinned by 12.23;
## no staged genuine 0.47.05 capture exists for a cancellation
## naming an unseen item, hidden creature or undiscovered feature,
## so every row below is candidate interim, project-chosen,
## non-classic behind VERIFY-29.16-cancellation-specificity.
## PARTIAL while open, never pass.
## Cited never restated: 18.5 jobs under ignorance, 12.39
## cancellation as communication/shared learning, 12.33
## announcement channels, 12.23 reason strings, 17.9
## identification channels. No rival knowledge register.
const VRF := "VERIFY-29.16-cancellation-specificity"
const Reasons = preload("res://scripts/cancellation_reasons.gd")
## Knowledge states, strongest first.
const STATES: Array[String] = ["seen", "heard", "inferred", "unknown"]
## Reason classes subject to the undiscovered-fact ceiling.
const CLASSES: Array[String] = ["unseen_item", "hidden_creature",
	"undiscovered_feature", "goods_fate_unknown", "sealed_hazard",
	"known_blocker"]
## One vague form for every hidden cause: wording must not encode
## which hidden cause applies, and repeated vague cancellations
## must not triangulate a hidden position. Candidate interim.
const VAGUE_FORM := "Could not complete job"
## Class-level forms for heard knowledge: class named, never the
## individual, its count, or its location.
const CLASS_FORMS := {
	"unseen_item": "Job item lost or destroyed",
	"hidden_creature": "Interrupted",
	"undiscovered_feature": "Could not find path",
	"goods_fate_unknown": "Job item lost or destroyed",
	"sealed_hazard": "Dangerous terrain",
	"known_blocker": "Could not find path",
}
## Faithful-versus-repaired ruling: omniscient zoom confirming a
## hidden blocker is refused in the interim (repaired), labelled
## a ruling, VERIFY-flagged while classic behaviour is unevidenced.
const ZOOM_RULING := "repaired interim: vague cancellation grants no precise zoom"
const ZOOM_REFUSAL := "zoom_refused_undisclosed"

## Effective knowledge: personal knowledge counts unless a shared
## fortress record row is met (12.39 cited), in which case the
## stronger of personal and record knowledge counts. Knowledge
## never spreads silently.
static func effective_state(personal: String, record: String,
		shared: bool) -> String:
	if not STATES.has(personal):
		personal = "unknown"
	if not shared or not STATES.has(record):
		return personal
	return personal if STATES.find(personal) <= STATES.find(record) else record

## Mint a cancellation report. ctx may carry name/count/location
## of the blocker; they are emitted only as knowledge entitles.
## Returns text, specificity rung, zoom target ({} if refused),
## zoom form, and the full communication tuple.
static func report(reason_id: String, reason_class: String,
		personal: String, ctx: Dictionary = {}) -> Dictionary:
	var shared := bool(ctx.get("shared_record", false))
	var state := effective_state(personal,
		str(ctx.get("record_state", "unknown")), shared)
	var cls := reason_class if CLASSES.has(reason_class) else "known_blocker"
	var text := VAGUE_FORM
	var rung := "vague"
	match state:
		"seen":
			rung = "named"
			text = Reasons.format_reason(reason_id, ctx)
			if text.is_empty():
				text = str(CLASS_FORMS[cls])
				rung = "class"
		"heard":
			rung = "class"
			text = str(CLASS_FORMS[cls])
		_:
			# inferred and unknown share the one vague form; an
			# inference is never printed as fact.
			rung = "vague"
			text = VAGUE_FORM
	var zoom: Dictionary = {}
	var zoom_form := ZOOM_REFUSAL
	if state == "seen" and ctx.has("location"):
		var loc: Array = ctx["location"]
		if loc.size() == 3:
			zoom = {"x": int(loc[0]), "y": int(loc[1]),
				"z": int(loc[2]), "kind": "blocker"}
			zoom_form = "precise"
	elif state == "heard" and ctx.has("last_known"):
		var lk: Array = ctx["last_known"]
		if lk.size() == 3:
			zoom = {"x": int(lk[0]), "y": int(lk[1]),
				"z": int(lk[2]), "kind": "last_known"}
			zoom_form = "last_known"
	return {
		"text": text, "specificity": rung, "state": state,
		"class": cls, "zoom": zoom, "zoom_form": zoom_form,
		"mint_state": state,
		"tuple": {
			"speaker": str(ctx.get("reporter", "reporter")),
			"channel": "cancellation announcement (12.33 cited)",
			"range_occlusion": "reporter knowledge state " + state,
			"audience": "player",
			"delay": "at cancellation",
			"failure_form": VAGUE_FORM,
		},
	}

## Historical text keeps mint-time specificity: later discovery
## never upgrades an issued cancellation.
static func historical(minted: Dictionary) -> Dictionary:
	return minted.duplicate(true)

static func validate() -> Array[String]:
	var e: Array[String] = []
	if STATES.size() != 4: e.append("states")
	if CLASSES.size() != 6: e.append("classes")
	for c in CLASSES:
		if not CLASS_FORMS.has(c): e.append("class form " + c)
		# Every hidden cause, unknown reporter: identical vague
		# text, no zoom, no name/count/location leak.
		var r := report("NO_PATH", c, "unknown",
			{"name": "Hidden Thing", "count": 7,
			"location": [1, 2, 3], "item": "hidden thing",
			"creature": "Hidden Thing"})
		if r["text"] != VAGUE_FORM: e.append("vague differs " + c)
		if not (r["zoom"] as Dictionary).is_empty():
			e.append("vague zoom " + c)
		if str(r["text"]).contains("Hidden"):
			e.append("name leak " + c)
	# Inferred never prints as fact and matches unknown wording.
	var inf := report("NO_PATH", "undiscovered_feature", "inferred",
		{"location": [4, 5, 6]})
	if inf["text"] != VAGUE_FORM or not (inf["zoom"] as Dictionary).is_empty():
		e.append("inferred leak")
	# Heard names class only; seen may name and zoom precisely.
	var heard := report("INTERRUPTED_BY_CREATURE", "hidden_creature",
		"heard", {"creature": "Hidden Thing"})
	if str(heard["text"]).contains("Hidden"): e.append("heard name leak")
	var seen := report("INTERRUPTED_BY_CREATURE", "hidden_creature",
		"seen", {"creature": "Goblin", "location": [8, 9, 10]})
	if seen["text"] != "Interrupted by Goblin": e.append("seen text")
	if (seen["zoom"] as Dictionary).get("kind", "") != "blocker":
		e.append("seen zoom")
	# Shared record only counts when the sharing row is met.
	if effective_state("unknown", "seen", false) != "unknown":
		e.append("silent spread")
	if effective_state("unknown", "seen", true) != "seen":
		e.append("shared record")
	return e
