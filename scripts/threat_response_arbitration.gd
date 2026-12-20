class_name ThreatResponseArbitration
extends RefCounted
## Prompt 12.44 — Threat-response arbitration:
## who re-decides, who overrides whom.
## SOLE OWNER of threat-response arbitration for
## parents 1-70: agent class x trigger transition x
## decision owner x preemption verdict x observable
## surface. 12.24 keeps every transition and the
## siege-active predicate; timing/cadence/tie-break/
## deferral/order acceptance cite 14.29-14.33;
## agency/preemption cite 140.12 and 88.8; matrix
## 177.12; ladder/register 218.47 and 284.33;
## cadence register 286.14; intent/ladder 379.5 and
## 373.8; flight-cancellation agency/retry 12.46;
## hidden-order disclosure ceiling 16.11. All cited,
## never restated. Threat/military engines post-70.
## Genuine evidence first: announcements.txt:64-78
## AMBUSH_* A_D:D_D:P:R, :66 AMBUSH_HERO also BOX;
## :106 MEGABEAST_ARRIVAL and :159 UNDEAD_ATTACK
## A_D:D_D:BOX:P:R; :145/:146 NIGHT_ATTACK_STARTS/
## ENDS A_D:D_D:BOX only, no siege announcement
## class in the 339 types; d_init.txt:40
## [INVADERS:YES]; interface.txt burrow binds
## :1311-1332 incl D_BURROWS_WORKSHOP_LIMIT, alert
## binds :1129-1140, squad move/kill/alert binds
## :1221/:1223/:1233; captures 28-military-alerts
## (Shelter Alert [CIV] civilian alert bound to a
## burrow) and 32-burrows (SIEGE header). Per-class
## response and override order underneath that
## pinned surface are unevidenced.
## PARTIAL under VERIFY-31.1-threat-arbitration.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-31.1-threat-arbitration"
const CLASSES := ["civilian_job", "idle_civilian",
	"on_duty_military", "off_duty_military",
	"animal", "visitor", "child"]
const TRANSITIONS := ["arrival", "reinforcement",
	"threat_flight", "lifting", "departure"]
const INTENTS := ["player_alert_burrow",
	"player_military_order", "autonomous_fleeing",
	"military_engagement", "current_need",
	"current_job"]
const GENUINE := {
	"ambush_family_pause_recenter": true,
	"ambush_hero_also_box": true,
	"megabeast_undead_box_pause_recenter": true,
	"night_attack_box_only": true,
	"siege_announcement_class": false,
	"invaders_toggle": true,
	"burrow_binds": true,
	"burrow_workshop_limit_bind": true,
	"military_alert_binds": true,
	"squad_move_kill_alert_binds": true,
	"civilian_alert_burrow_capture28": true,
	"siege_header_capture32": true,
	"per_class_response_evidenced": false,
	"override_order_evidenced": false,
	"flight_nature_evidenced": false,
}
# Interim agent-class table. Every cell prints the
# full tuple: verdict (re-decides / keeps intent /
# imposed state), decision owner, interrupted job
# and need fate, observable surface. No class
# inherits another row; no global flee flag.
# verdict codes: R re-decides, K keeps intent,
# I imposed state. owner: P player order,
# A autonomous decision, S imposed state.
const CELLS := {
	"civilian_job": {
		"arrival": ["R", "A", "job cancelled, reason to 12.46 interim; need deferred interim"],
		"reinforcement": ["R", "A", "flight re-decided interim; job stays cancelled interim"],
		"threat_flight": ["R", "A", "may resume deferred need interim; job re-taken only by new decision interim"],
		"lifting": ["R", "A", "flight clears interim; deferred need resumes interim"],
		"departure": ["R", "A", "normal decision resumes interim; cancelled job not silently restored interim"],
	},
	"idle_civilian": {
		"arrival": ["R", "A", "no job to cancel interim; need deferred interim"],
		"reinforcement": ["R", "A", "flight re-decided interim"],
		"threat_flight": ["R", "A", "may stop fleeing interim; need resumes interim"],
		"lifting": ["R", "A", "flight clears interim"],
		"departure": ["R", "A", "normal decision resumes interim"],
	},
	"on_duty_military": {
		"arrival": ["K", "P", "player order kept interim; autonomous fleeing refused, refusal surfaced interim"],
		"reinforcement": ["K", "P", "player order kept interim; no autonomous re-decision interim"],
		"threat_flight": ["K", "P", "order kept until player changes it interim"],
		"lifting": ["K", "P", "order kept interim; alert state is player-owned interim"],
		"departure": ["K", "P", "order kept interim; no silent stand-down interim"],
	},
	"off_duty_military": {
		"arrival": ["R", "A", "re-decides as civilian interim unless player alert/order applies interim; job cancelled reason to 12.46 interim"],
		"reinforcement": ["R", "A", "flight re-decided interim"],
		"threat_flight": ["R", "A", "may resume deferred need interim"],
		"lifting": ["R", "A", "flight clears interim"],
		"departure": ["R", "A", "normal decision resumes interim"],
	},
	"animal": {
		"arrival": ["I", "S", "imposed flight/panic interim; no job or need arbitration interim"],
		"reinforcement": ["I", "S", "imposed state persists interim"],
		"threat_flight": ["I", "S", "imposed state persists until clearing condition interim"],
		"lifting": ["I", "S", "imposed state clears interim"],
		"departure": ["I", "S", "imposed state cleared interim; normal behaviour resumes interim"],
	},
	"visitor": {
		"arrival": ["R", "A", "own decision flee or leave interim; orders never leaked beyond 16.11 interim"],
		"reinforcement": ["R", "A", "re-decides interim"],
		"threat_flight": ["R", "A", "may resume own intent interim"],
		"lifting": ["R", "A", "own decision resumes interim"],
		"departure": ["R", "A", "own decision resumes interim"],
	},
	"child": {
		"arrival": ["I", "S", "imposed flight interim; job/play cancelled interim; need deferred interim"],
		"reinforcement": ["I", "S", "imposed state persists interim"],
		"threat_flight": ["I", "S", "imposed state persists until clearing condition interim"],
		"lifting": ["I", "S", "imposed state clears interim; deferred need resumes interim"],
		"departure": ["I", "S", "imposed state cleared interim"],
	},
}
const VERDICTS := {"R": "re-decides interim",
	"K": "keeps current intent untouched interim",
	"I": "state imposed interim"}
const OWNERS := {"P": "player order interim",
	"A": "autonomous decision interim",
	"S": "imposed state interim"}
# Interim override stack, rank order printed in
# INTENTS: player alert/burrow, player military
# order, autonomous fleeing, military engagement,
# current need, current job. Every pair exactly
# one winner; loser verdict stated. A player order
# never silently loses to autonomous flight;
# autonomous flight never silently loses to a
# routine job. Cross-stack conflicts resolve by
# the row owning the preempting intent, then
# 14.31 if still tied, cited never restated.
const LOSER := {
	"player_alert_burrow": "deferred until alert ends interim",
	"player_military_order": "deferred until order ends interim",
	"autonomous_fleeing": "refused, refusal surfaced interim",
	"military_engagement": "preempted and discarded interim",
	"current_need": "deferred until winner ends interim",
	"current_job": "preempted and discarded, cancellation reason to 12.46 interim",
}
# Flight nature per class interim: decision
# revisable at next decision point (14.29/14.30
# cited), imposed state until named clearing
# condition, or job cancellation with reason
# handed to 12.46. Never varies by code path.
const FLIGHT := {
	"civilian_job": ["cancellation", "job cancelled with reason to 12.46 interim; need deferred interim; re-decides mid-flight on new information interim; ends on lifting/departure re-decision interim"],
	"idle_civilian": ["decision", "no job interim; need deferred interim; revisable at next decision point interim; ends when re-decided interim"],
	"on_duty_military": ["decision", "flight decision refused against player order, refusal surfaced interim; job/need under order interim; ends never by autonomous choice while order stands interim"],
	"off_duty_military": ["decision", "job cancelled reason to 12.46 if fleeing interim; need deferred interim; revisable interim; ends when re-decided interim"],
	"animal": ["imposed_state", "no job/need arbitration interim; no mid-flight re-decision interim; clears on lifting/departure interim"],
	"visitor": ["decision", "own intent deferred interim; revisable interim; ends when re-decided interim"],
	"child": ["imposed_state", "job/play cancelled interim; need deferred interim; no mid-flight re-decision interim; clears on lifting/departure interim"],
}
# Faithful-versus-repaired hazard rows interim,
# labelled project-chosen non-classic while the
# VERIFY row is open; neither silently preserved
# nor silently fixed.
const HAZARDS := {
	"civilian_finishes_haul_through_siege": "repaired interim: arrival re-decision cancels the haul, reason to 12.46; faithful candidate civilians calmly finishing hauls through a siege VERIFY-flagged",
	"soldier_flees_player_kill_order": "repaired interim: player military order outranks autonomous fleeing, refusal surfaced; faithful candidate soldiers abandoning a player kill order to flee VERIFY-flagged",
}
const SURFACE := {
	"arrival": "AMBUSH_* A_D:D_D:P:R (AMBUSH_HERO also BOX), MEGABEAST_ARRIVAL/UNDEAD_ATTACK BOX:P:R, NIGHT_ATTACK_STARTS BOX only, SIEGE header, no siege announcement class",
	"reinforcement": "same announcement classes as arrival; SIEGE header persists; no reinforcement announcement class evidenced",
	"threat_flight": "no flight announcement class evidenced; SIEGE header per 12.24 predicate cited",
	"lifting": "NIGHT_ATTACK_ENDS BOX only where applicable; no lifting announcement class evidenced; SIEGE header per 12.24 cited",
	"departure": "no departure announcement class evidenced; SIEGE header clears per 12.24 cited",
}

static func cell(agent_class: String,
		transition: String) -> Dictionary:
	if not CELLS.has(agent_class) \
			or not TRANSITIONS.has(transition):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var c: Array = CELLS[agent_class][transition]
	return {"ok": true, "agent_class": agent_class,
		"transition": transition,
		"verdict": VERDICTS[c[0]],
		"decision_owner": OWNERS[c[1]],
		"job_need_fate": c[2],
		"surface": SURFACE[transition],
		"flight_nature": FLIGHT[agent_class][0],
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var out: Array = []
	for agent_class in CLASSES:
		for transition in TRANSITIONS:
			out.append(cell(agent_class, transition))
	return out

static func override(a: String, b: String) -> Dictionary:
	if not INTENTS.has(a) or not INTENTS.has(b) \
			or a == b:
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var winner := a if INTENTS.find(a) < INTENTS.find(b) else b
	var loser := b if winner == a else a
	return {"ok": true, "winner": winner,
		"loser": loser,
		"loser_verdict": LOSER[loser],
		"silent": false,
		"cross_stack": "row owning preempting intent, then 14.31 if tied, cited interim",
		"label": LABEL, "verify": VERIFY}

static func flight(agent_class: String) -> Dictionary:
	if not FLIGHT.has(agent_class):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "agent_class": agent_class,
		"nature": FLIGHT[agent_class][0],
		"detail": FLIGHT[agent_class][1],
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}

# Observable distinction interim: refusal,
# deferral and imposed flight must be tellable
# apart for citizens; visitor/invader orders
# never leak beyond 16.11.
static func distinguish(verdict: String) -> Dictionary:
	var rows := {
		"refusal": "refusal surfaced interim; unit keeps player order interim",
		"deferral": "intent deferred until winner ends interim; resumes after interim",
		"imposed_flight": "imposed state interim; clears only on named condition interim",
	}
	if not rows.has(verdict):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "verdict": verdict,
		"surface": rows[verdict],
		"label": LABEL, "verify": VERIFY}
