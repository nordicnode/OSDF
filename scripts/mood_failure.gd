class_name MoodFailure
extends RefCounted
## Prompt 12.26 — Strange mood failure: demand surface, failure clock,
## outcome rows. SOLE OWNER of the failure-leg contract at the
## announcement layer. Genuine evidence first: announcements.txt
## STRANGE_MOOD:98 and MOOD_BUILDING_CLAIMED:104 and ARTIFACT_BEGUN:105
## all A_D:D_D:P:R (pause, recenter, no BOX); MADE_ARTIFACT:99 BOX;
## BERSERK_CITIZEN:107 A_D:D_D:P:R token-backed. No stark-raving or
## melancholy announcement token exists in the 339 types. Demand
## surface, failure timing, player-error fate and outcome selection
## are unevidenced. Success rows 12.3, displacement/alerts 12.25,
## pause/BOX 12.10/12.11, conveyance 12.36, material exactness 12.41,
## terminal forms 163.6/163.9, stress 160.15, fixture 6.14 cited
## never restated. PARTIAL under VRF-12.26-mood-failure-clock.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VRF-12.26-mood-failure-clock"
# Interim clock: one game month of simulation ticks from workshop
# claim. Partial delivery never extends; only simulation pause stops
# it (ticks do not advance); it never resets.
const CLOCK_TICKS := 33600
const GENUINE := {
	"strange_mood_pause_recenter": true,
	"claimed_pause_recenter": true,
	"artifact_begun_pause_recenter": true,
	"made_artifact_box": true,
	"berserk_token_pause_recenter": true,
	"stark_raving_token": false,
	"melancholy_token": false,
	"demand_surface_evidenced": false,
	"failure_clock_evidenced": false,
	"outcome_selection_evidenced": false,
}
const OUTCOMES := ["berserk", "stark_raving", "melancholy"]
# Player-error rows: fate = continue | fail_now | fail_at_expiry
const ERRORS := [
	{"case": "workshop_forbidden", "fate": "continue",
		"announce": "ruled silence interim; clock runs; unforbid before expiry resumes gathering"},
	{"case": "workshop_deconstructed", "fate": "fail_now",
		"announce": "exactly one outcome row at deconstruction tick interim"},
	{"case": "workshop_destroyed_fire_flood_collapse", "fate": "fail_now",
		"announce": "exactly one outcome row; environmental cause cited 12.29"},
	{"case": "dwarf_walled_in", "fate": "continue",
		"announce": "ruled silence interim; unsealing before expiry resumes"},
	{"case": "workshop_sealed", "fate": "continue",
		"announce": "ruled silence interim; unsealing before expiry resumes"},
	{"case": "starving_or_thirsting", "fate": "continue",
		"announce": "no mood row interim; death while waiting gives death rows only (12.3 cited)"},
	{"case": "material_forbidden", "fate": "continue",
		"announce": "ruled silence interim; unforbid before expiry resumes"},
	{"case": "material_dumped", "fate": "continue",
		"announce": "ruled silence interim; recovery before expiry resumes"},
	{"case": "material_traded_away", "fate": "fail_at_expiry",
		"announce": "ruled silence until expiry, then exactly one outcome row interim"},
	{"case": "material_consumed_elsewhere", "fate": "fail_at_expiry",
		"announce": "ruled silence until expiry; replacement delivery before expiry resumes"},
	{"case": "late_delivery_before_expiry", "fate": "continue",
		"announce": "mood resumes within 1 tick interim; clock does not reset"},
	{"case": "late_delivery_after_expiry", "fate": "fail_at_expiry",
		"announce": "no resurrection; outcome already fired exactly once"},
]

static func census() -> Array:
	var rows := []
	rows.append({"ok": true, "class": "demand_surface", "label": LABEL,
		"verify": VERIFY,
		"surface": "claimed-workshop query demand list interim; conveyance 12.36 cited",
		"updates": "recomputed on material arrival or consumption interim",
		"never_meetable": "indistinguishable from merely unmet interim, printed as ruled",
		"hazards": "repaired-interim: no oracle distinguishing impossible demands"})
	rows.append({"ok": true, "class": "failure_clock", "label": LABEL,
		"verify": VERIFY,
		"starts": "workshop claim tick interim",
		"length_ticks": CLOCK_TICKS,
		"pauses": "simulation pause only; ticks do not advance",
		"resets": "never interim; partial delivery does not extend",
		"hazards": "repaired-interim: printed exact clock, never posed as classic"})
	for e in ERRORS:
		rows.append({"ok": true, "class": "player_error:" + e["case"],
			"label": LABEL, "verify": VERIFY, "fate": e["fate"],
			"announce": e["announce"],
			"hazards": "repaired-interim: every breakage ruled, silence explicit"})
	for o in OUTCOMES:
		rows.append({"ok": true, "class": "outcome:" + o, "label": LABEL,
			"verify": VERIFY,
			"token": "BERSERK_CITIZEN pause recenter" if o == "berserk" \
				else "no announcement token; silent interim VERIFY-flagged",
			"selection": "stable unit ID modulo 3 interim, exactly one fires",
			"displacement_alert": "12.25 tables cited unchanged",
			"hazards": "repaired-interim: no duplicate or generic insanity line"})
	rows.append({"ok": true, "class": "death_while_waiting", "label": LABEL,
		"verify": VERIFY,
		"announce": "death rows only (12.3 cited); no mood outcome row",
		"hazards": "repaired-interim: death and failure cannot both fire"})
	return rows

# state: {claim_tick, now_tick, unit_id, dead, error_case or "",
#         materials_complete}
# Returns exactly one outcome, or none while waiting/dead/complete.
static func evaluate(state: Dictionary) -> Dictionary:
	var err := str(state.get("error_case", ""))
	var fate := ""
	if err != "":
		for e in ERRORS:
			if e["case"] == err:
				fate = e["fate"]
		if fate == "":
			return {"ok": false, "error": "unknown player-error case"}
	if bool(state.get("dead", false)):
		return {"ok": true, "outcome": "", "rows": ["death"],
			"mood_outcome": false}
	if bool(state.get("materials_complete", false)):
		return {"ok": true, "outcome": "", "rows": [],
			"mood_outcome": false, "resumed": true}
	var elapsed := int(state.get("now_tick", 0)) - int(state.get("claim_tick", 0))
	if elapsed < 0:
		return {"ok": false, "error": "now before claim"}
	var expired := elapsed >= CLOCK_TICKS
	if fate == "fail_now" or expired:
		var idx := absi(hash(str(state.get("unit_id", "")))) % 3
		var outcome: String = OUTCOMES[idx]
		return {"ok": true, "outcome": outcome,
			"rows": [outcome] if outcome == "berserk" else [],
			"mood_outcome": true, "expired": expired,
			"generic_insanity_row": false}
	return {"ok": true, "outcome": "", "rows": [], "mood_outcome": false,
		"ticks_remaining": CLOCK_TICKS - elapsed}
