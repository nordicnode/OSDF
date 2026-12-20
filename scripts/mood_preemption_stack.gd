class_name MoodPreemptionStack
extends RefCounted
## Prompt 12.45 — Mood preemption stack: job,
## need, military and workshop-claim arbitration.
## SOLE OWNER of the mood preemption stack for
## parents 1-70. 12.26 keeps demand surface,
## failure clock and outcomes; 12.36 conveyance;
## 12.41 eligibility/exactness; timing/cadence/
## tie-break/deferral/order acceptance cite
## 14.29-14.33; agency/preemption 140.12 and
## 88.8; matrix 177.12; ladder/register 218.47
## and 284.33; cadence register 286.14; intent/
## ladder 379.5 and 373.8; observable surface
## 16.11 and 17.10. All cited, never restated.
## Genuine evidence first: announcements.txt:98
## STRANGE_MOOD A_D:D_D:P:R, :99 MADE_ARTIFACT
## and :100 NAMED_ARTIFACT A_D:D_D:BOX:P:R, :104
## MOOD_BUILDING_CLAIMED and :105 ARTIFACT_BEGUN
## A_D:D_D:P:R pin labels/flags only;
## creature_standard.txt:16 [STRANGE_MOODS] is
## the only mood raw tag (DWARF only vanilla);
## interface.txt:295 ITEM_FORBID, squad binds
## :1219-1237. Mood-versus-need and mood-versus-
## military priority, preemption cadence, claim
## arbitration and refusal routes unevidenced.
## PARTIAL under VERIFY-31.2-mood-preemption.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-31.2-mood-preemption"
const INTENTS := ["current_job", "hunger",
	"thirst", "sleep", "other_need",
	"military_order", "burrow_alert",
	"player_forbid_material",
	"player_forbid_workshop",
	"rival_mood_claim", "queued_job_claim"]
const GENUINE := {
	"strange_mood_pause_recenter": true,
	"made_named_artifact_box": true,
	"claimed_begun_pause_recenter": true,
	"strange_moods_raw_tag_dwarf": true,
	"item_forbid_bind": true,
	"squad_binds": true,
	"mood_need_priority_evidenced": false,
	"mood_military_priority_evidenced": false,
	"claim_arbitration_evidenced": false,
	"refusal_route_evidenced": false,
	"deferral_surface_evidenced": false,
}
# Interim competing-intent table. Every row
# prints the full tuple: what the mood does to
# the intent, what the intent may do to the
# mood, cadence, failure-clock behaviour cited
# from 12.26 (clock runs, never silently
# paused), observable surface. Needs are
# separate rows, never collapsed.
const ROWS := {
	"current_job": ["preempt", "defer",
		"immediately on mood onset interim; job cancelled, not resumed directly interim"],
	"hunger": ["defer", "refuse",
		"need suppressed until mood ends interim; never interrupts gathering interim"],
	"thirst": ["defer", "refuse",
		"need suppressed until mood ends interim; never interrupts gathering interim"],
	"sleep": ["defer", "refuse",
		"need suppressed until mood ends interim; never interrupts gathering interim"],
	"other_need": ["defer", "refuse",
		"each further need class suppressed until mood ends interim; never interrupts interim"],
	"military_order": ["preempt", "defer",
		"order deferred until mood ends interim; squad assignment cannot cancel the mood interim"],
	"burrow_alert": ["defer", "defer",
		"claim seeks a workshop inside the burrow interim; if none, mood waits, not refused interim"],
	"player_forbid_material": ["defer", "defer",
		"mood waits for unforbidden material interim per 12.26 cited; forbidding never cancels interim"],
	"player_forbid_workshop": ["defer", "defer",
		"claim waits or seeks another shop interim; forbidding never cancels interim"],
	"rival_mood_claim": ["preempt", "defer",
		"earlier claim wins interim; loser seeks another shop, else waits at the shop interim"],
	"queued_job_claim": ["preempt", "defer",
		"queued job deferred interim; claim once taken is never stolen interim"],
}
const SURFACE := "STRANGE_MOOD/MOOD_BUILDING_CLAIMED/ARTIFACT_BEGUN P:R, MADE_ARTIFACT/NAMED_ARTIFACT BOX:P:R; no genuine deferral, refusal or claim-waiting surface evidenced, absence printed"
const CLOCK := "failure clock runs exactly as 12.26 rules, cited never restated; needs never silently pause it interim"
# Player refusal routes interim: none cancels
# the mood; each waits or defers with the clock
# running per 12.26 cited.
const REFUSALS := {
	"forbid_all_materials": "mood waits interim; clock runs per 12.26 cited; unforbidding resumes gathering interim",
	"suspend_workshop_jobs": "claimed shop unaffected interim; mood continues interim",
	"restrict_workshop_profile": "claim persists interim; profile never evicts a mood interim",
	"forbid_workshop_items": "mood waits or seeks another shop interim; never cancelled interim",
	"assign_to_squad": "military intent deferred until mood ends interim; assignment never cancels interim",
	"burrow_away": "mood waits interim; clock runs per 12.26 cited; lifting the burrow resumes interim",
	"ordinary_job_assignment": "refused interim; an ordinary job assignment can never cancel a mood interim",
}
# Intent restoration per ending class interim.
const RESTORATION := {
	"success": "returns to the job pool interim; preempted job not resumed directly interim; unmet need is next intent interim",
	"failure": "returns to the job pool interim; unmet need is next intent interim",
	"death": "no restoration interim; death rows per 12.26 cited",
	"refusal": "no refusal ending exists interim; no player route cancels the mood interim",
}
# Faithful-versus-repaired hazard rows interim,
# labelled project-chosen non-classic while the
# VERIFY row is open; neither silently
# preserved nor silently fixed.
const HAZARDS := {
	"mood_starved_by_needs": "faithful-preserved candidate interim: needs suppressed until failure, clock runs per 12.26 cited; repaired candidate needs interrupting gathering VERIFY-flagged",
	"mood_overrides_military_siege": "faithful-preserved candidate interim: military order deferred even during a siege; repaired candidate player order preempting the mood VERIFY-flagged",
}

static func row(intent: String) -> Dictionary:
	if not ROWS.has(intent):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = ROWS[intent]
	return {"ok": true, "intent": intent,
		"mood_does": r[0], "intent_may": r[1],
		"cadence": r[2], "clock": CLOCK,
		"surface": SURFACE,
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var out: Array = []
	for intent in INTENTS:
		out.append(row(intent))
	return out

# Workshop-claim arbitration interim: earlier
# claim wins; equal claims break only under
# 14.31 cited, here by stable claimant id so
# the result is deterministic and never
# container iteration order. A taken claim is
# never stolen by a later mood or player order.
static func claim(a_id: int, a_tick: int,
		b_id: int, b_tick: int) -> Dictionary:
	if a_id == b_id:
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var winner := a_id
	if b_tick < a_tick or (b_tick == a_tick
			and b_id < a_id):
		winner = b_id
	var loser := b_id if winner == a_id else a_id
	return {"ok": true, "winner": winner,
		"loser": loser,
		"loser_verdict": "seeks another shop, else waits at the shop interim",
		"tie_break": "14.31 cited interim; equal claims by stable claimant id interim",
		"stealable": false,
		"surface": SURFACE,
		"label": LABEL, "verify": VERIFY}

static func refusal(route: String) -> Dictionary:
	if not REFUSALS.has(route):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "route": route,
		"verdict": REFUSALS[route],
		"cancels_mood": false,
		"label": LABEL, "verify": VERIFY}

static func restoration(ending: String) -> Dictionary:
	if not RESTORATION.has(ending):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "ending": ending,
		"verdict": RESTORATION[ending],
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}

# Observable distinction interim: deferral,
# refusal and claim-waiting rows are distinct
# in the owner even though no genuine surface
# distinguishes them; absence printed.
static func distinguish(verdict: String) -> Dictionary:
	var rows := {
		"deferral": "intent deferred until mood ends interim; no genuine surface evidenced",
		"refusal": "intent refused against the mood interim; no genuine surface evidenced",
		"claim_waiting": "loser waits at the shop interim; no genuine surface evidenced",
	}
	if not rows.has(verdict):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "verdict": verdict,
		"surface": rows[verdict],
		"label": LABEL, "verify": VERIFY}
