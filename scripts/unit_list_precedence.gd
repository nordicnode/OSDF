class_name UnitListPrecedence
extends RefCounted
## Prompt 17.10 sole owner: unit-list indicator precedence + idle
## definition. Exact evidence (17.2/17.3 captures, genuine 0.47.05
## ref53 + unitlist-capture 03-06): NO mood glyph on any [u] tab;
## the only state column is current job/status text ("No Job"
## yellow, cascade Berserk/Melancholy/Catatonic, Tame/Undead/
## Deceased/Missing). So no glyph arbitrates mood vs need vs idle
## in classic; precedence below governs status-text selection and
## every idle count/filter, interim candidate project-chosen
## non-classic while VERIFY-31.10-list-precedence is open.
## Intent fields cited from 16.11, never a second intent model;
## categories/membership cited 17.3/17.5, restated none.
const VRF := "VERIFY-31.10-list-precedence"
## Printed total order, highest first. Never render/check order.
const ORDER: Array[String] = ["threat_response", "strange_mood",
	"distress", "military_duty", "blocked_intent", "unmet_need",
	"idle", "working"]
## Category applicability: states that cannot hold drop out.
const CATEGORY_STATES := {
	0: ["threat_response", "strange_mood", "distress",
		"military_duty", "blocked_intent", "unmet_need", "idle",
		"working"],
	1: ["threat_response", "distress", "blocked_intent", "idle",
		"working"],
	2: ["threat_response", "distress", "working"],
	3: [],
}
const UPDATE_LAG_TICKS := 0 # read live records each opening/frame

static func states_of(c: Dictionary) -> Array[String]:
	var out: Array[String] = []
	if bool(c.get("threat_response", false)) or bool(c.get("fleeing", false)):
		out.append("threat_response")
	if not str(c.get("strange_mood", "")).is_empty():
		out.append("strange_mood")
	if bool(c.get("berserk", false)) or bool(c.get("melancholy", false)) \
			or bool(c.get("catatonic", false)) \
			or bool(c.get("distressed", false)) \
			or int(c.get("stress", 0)) >= 100000:
		out.append("distress")
	if bool(c.get("military_duty", false)) \
			or int(c.get("squad_id", 0)) > 0 and bool(c.get("on_duty", false)):
		out.append("military_duty")
	if bool(c.get("intent_blocked", false)) or bool(c.get("blocked", false)):
		out.append("blocked_intent")
	if bool(c.get("unmet_need", false)):
		out.append("unmet_need")
	if is_idle(c):
		out.append("idle")
	elif int(c.get("job_id", 0)) > 0 or not str(c.get("state", "")).is_empty() \
			and str(c.get("state", "")) != "Idle":
		out.append("working")
	return out

## Highest-precedence state only; suppressed states reachable via
## the 16.11 panel intent fields. Purely presentational: it does
## not mirror mood preemption (12.45) or threat response (12.44)
## stacks, and that divergence is printed here, never silent.
static func displayed_state(c: Dictionary, tab: int = 0) -> String:
	var held := states_of(c)
	var allowed: Array = CATEGORY_STATES.get(tab, [])
	for s in ORDER:
		if s in held and s in allowed:
			return s
	return ""

## Captured exact: no indicator glyph on any tab, any state.
static func indicator_glyph(_c: Dictionary, _tab: int) -> String:
	return ""

## Idle, measured genuine (batch 28 slice C staged scene): adult
## citizen, no job
## assigned, no intent held, not blocked, not on military duty,
## not in mood/distress/threat. Blocked and stationed units get
## their own states above, never folded into idle. Every idler
## count/footer/filter cites this function.
static func is_idle(c: Dictionary) -> bool:
	if bool(c.get("child", false)) or bool(c.get("baby", false)) \
			or bool(c.get("deceased", false)):
		return false
	if int(c.get("job_id", 0)) > 0:
		return false
	if not str(c.get("intent", "")).is_empty() \
			or bool(c.get("intent_blocked", false)) \
			or bool(c.get("blocked", false)):
		return false
	if bool(c.get("military_duty", false)) or bool(c.get("on_duty", false)):
		return false
	if not str(c.get("strange_mood", "")).is_empty() \
			or bool(c.get("berserk", false)) \
			or bool(c.get("melancholy", false)) \
			or bool(c.get("catatonic", false)) \
			or bool(c.get("fleeing", false)):
		return false
	var state := str(c.get("state", ""))
	return state.is_empty() or state == "Idle"

## Genuine Idlers count: adult citizens with No Job, any sapient
## species (human citizens count); children, babies, visitors and
## animals never count (batch 28 slice C measured).
const CITIZEN_SPECIES := ["dwarf", "human", "elf", "goblin", "kobold"]
static func idle_count(creatures: Array) -> int:
	var n := 0
	for c in creatures:
		var citizen: bool = bool(c.get("citizen", false)) \
				or (str(c.get("faction", "")) == "fortress" \
				and str(c.get("species", "")) in CITIZEN_SPECIES)
		if citizen and is_idle(c):
			n += 1
	return n

## List/panel agreement: displayed mood requires panel decision
## owner mood (16.11 fields); counted idle requires empty intent.
static func panel_agrees(c: Dictionary, panel: Dictionary) -> bool:
	if displayed_state(c) == "strange_mood" \
			and str(panel.get("decision_owner", "")) != "mood":
		return false
	if is_idle(c) and not str(panel.get("intent", "")).is_empty():
		return false
	return true

## Sorting/filtering by indicator uses this precedence order.
static func sort_key(c: Dictionary, tab: int = 0) -> int:
	var s := displayed_state(c, tab)
	return ORDER.find(s) if not s.is_empty() else ORDER.size()

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if ORDER.size() != 8:
		errs.append("order size")
	for tab in CATEGORY_STATES:
		for s in CATEGORY_STATES[tab]:
			if s not in ORDER:
				errs.append("category state " + str(s))
	if displayed_state({"strange_mood": "fey", "unmet_need": true}) != "strange_mood":
		errs.append("mood over need")
	if displayed_state({"distressed": true, "blocked": true}) != "distress":
		errs.append("distress over blocked")
	if is_idle({"blocked": true, "state": "Idle"}):
		errs.append("blocked not idle")
	if not is_idle({"state": "Idle", "job_id": 0}):
		errs.append("plain idle")
	return errs
