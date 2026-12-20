class_name AnnouncementSideChannels
extends RefCounted
## Prompt 12.61 - Announcement
## behavioural side channels: pause,
## recentre, alert state and absence
## under withheld text. SOLE OWNER of
## knowledge layer host 12.31 leaves
## unruled; host cited, restated none.
## Neighbours 12.34, 12.10 cited, never
## re-ruled. Template 70.34 cited,
## never redefined. Registers
## 140.20/444.17 by label only.
## Genuine evidence first:
## announcements.txt header BOX pauses
## game, P pause, R recentre if
## possible, D_D dwarf log and bottom;
## 339 tokens, 26 BOX; :66 AMBUSH_HERO
## A_D:D_D:BOX:P:R, :98 STRANGE_MOOD
## A_D:D_D:P:R, :106 MEGABEAST_ARRIVAL
## A_D:D_D:BOX:P:R, :117 CANCEL_JOB
## A_D:D_D, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A; SIEGE header word and
## player-set civilian alert in
## captures 11/28 cited by spec.
## Withheld-text channel behaviour,
## absence inference, settings-flip
## timing and retroactive disclosure
## unevidenced; no in-game settings
## surface asserted, flags are file
## configuration only.
## PARTIAL VERIFY-40.23-12-61-knowledge.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-40.23-12-61-knowledge"
const GENUINE := {
	"box_pauses_header": true,
	"p_pause_header": true,
	"r_recentre_header": true,
	"d_d_log_and_bottom_header": true,
	"token_count_339": true,
	"box_count_26": true,
	"ambush_hero_box_token": true,
	"strange_mood_pause_recenter_token": true,
	"megabeast_arrival_box_token": true,
	"cancel_job_plain_token": true,
	"citizen_death_token": true,
	"siege_header_word_capture": true,
	"civilian_alert_player_set_capture": true,
	"flags_file_configuration": true,
	"withheld_channel_behaviour_evidenced": false,
	"absence_inference_evidenced": false,
	"settings_flip_timing_evidenced": false,
	"retroactive_disclosure_evidenced": false,
	"sound_flash_dwarf_mode_evidenced": false,
	"in_game_settings_surface_evidenced": false,
}
const CHANNELS := ["pause", "recentre",
	"siege_header", "sound_flash", "absence"]
const STATES := ["announced", "withheld",
	"absent", "settings_mid_event",
	"settings_after_event"]
const VERDICT := {
	"pause": "faithful leak interim, bound occurrence and tick timing only, never event identity or location beyond bound",
	"recentre": "faithful leak interim, bound occurrence and recentred tile only, never event identity beyond bound",
	"siege_header": "faithful leak interim, bound siege-active boolean only, never force size identity or location beyond bound",
	"sound_flash": "no-evidence/impossible for dwarf-mode announcements interim, no channel fires",
	"absence": "neither-confirm-nor-deny interim, expected-line absence presents identically for withheld and absent, confirms neither occurrence nor non-occurrence",
}
const SETTINGS := "interim settings rule: announcement flags are file configuration data/init/announcements.txt, no in-game settings surface asserted; flip mid-event takes effect from next event only, never current; flip after event discloses no past hidden event, no retroactive disclosure interim"
const ALERT := "interim alert state: civilian alert is player-set and is not an announcement side channel; withheld, absent and announced events never set, clear or alter it interim"
const HAZARDS := {
	"channel_betrays_withheld_beyond_row": "repaired interim: each channel fires only within its printed bound, never identity beyond it; faithful candidate unbounded classic leak VERIFY-flagged",
	"absence_confirms_non_occurrence": "repaired interim: absence is neither-confirm-nor-deny, identical withheld and absent; faithful candidate classic absence inference VERIFY-flagged",
	"settings_flip_discloses_past_hidden": "repaired interim: flip is next-event only, no retroactive disclosure; faithful candidate classic retroactive disclosure VERIFY-flagged",
}

static func row(channel: String, state: String) -> Dictionary:
	if not CHANNELS.has(channel) or not STATES.has(state):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var impossible := channel == "sound_flash"
	return {"ok": true, "key": channel + "__" + state,
		"channel": channel, "state": state,
		"impossible": impossible,
		"subject_fact_host": "announcement event occurrence location timing, host 12.31 cited restated none interim",
		"knower_set": "player per-knower state unknown believed-true believed-false known stale-as-of interim; dwarf fortress civilisation external reader no channel stated in words interim",
		"learning_channel": channel + " behavioural side channel interim; discovery moment is channel firing tick interim",
		"display_action_ceiling": "text ceiling per host 12.31 cited interim; channel ceiling is printed leakage bound only interim",
		"leakage_verdict": VERDICT[channel],
		"propagation": "no propagation stated in words interim; no rumour hops distortion delay carrier from side channel interim",
		"persistence_decay": "inference persists as player belief interim; no decay or forgetting stated in words interim",
		"correction_channel": "later entitled announcement or discovery corrects stale or false belief interim; until corrected stale action permitted interim",
		"save_load_fate": "belief and alert state survive save load as saved interim; no channel re-fires on load interim",
		"withheld_behaviour": _behaviour(channel, state),
		"inference_bound": VERDICT[channel],
		"retroactive_disclosure": SETTINGS,
		"alert_state": ALERT,
		"template": "70.34 cited, never redefined interim; host 12.31 cited; 12.34/12.10 neighbours; registers 140.20/444.17 by label",
		"label": LABEL, "verify": VERIFY}

static func _behaviour(channel: String, state: String) -> String:
	if channel == "sound_flash":
		return "impossible interim: no sound or flash channel for dwarf-mode announcements, nothing fires in any state"
	if state == "absent":
		return "no event interim: channel does not fire, absence identical to withheld absence, neither-confirm-nor-deny"
	if state == "settings_mid_event":
		return "flip applies next event only interim: current event keeps prior flags, no retroactive disclosure"
	if state == "settings_after_event":
		return "flip after event interim: past hidden event stays undisclosed, no retroactive disclosure"
	if state == "withheld":
		if channel == "absence":
			return "expected line absent interim: identical to absent state, confirms neither occurrence nor non-occurrence"
		return "text withheld interim: channel fires within printed bound only, labelled leak never entitled knowledge"
	return "announced interim: channel fires per announcements.txt flags, text entitled per host 12.31 cited"

static func census() -> Dictionary:
	return {"rows": CHANNELS.size() * STATES.size(),
		"impossible": STATES.size(),
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func observe(channel: String, state: String) -> Dictionary:
	var r := row(channel, state)
	if not r["ok"]:
		return r
	var fires := false
	if channel != "sound_flash" and channel != "absence" \
			and (state == "announced" or state == "withheld"):
		fires = true
	return {"ok": true, "channel": channel,
		"state": state, "fires": fires,
		"impossible": r["impossible"],
		"inference_bound": r["inference_bound"],
		"retroactive_disclosure": false,
		"alert_changed": false,
		"absence_identical": channel == "absence",
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
