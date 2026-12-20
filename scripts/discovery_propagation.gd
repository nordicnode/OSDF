class_name DiscoveryPropagation
extends RefCounted
## Prompt 12.34 — Discovery propagation: who learns from
## the spotter, and when. SOLE OWNER of propagation from the
## revealing observer to fortress and player knowledge.
## Genuine evidence first: announcements.txt:64-78 AMBUSH_*
## family A_D:D_D:P:R (AMBUSH_HERO :66 BOX:P:R) and :154
## [CREATURE_STEALS_OBJECT:A_D:D_D] pin labels/flags only;
## no shout, runner, alarm, delay or who-learns rule is
## evidenced in 0.47.05 files. 12.24 discovery predicate
## and 12.33 channels/ranges cited, never restated; ranges
## are NOT redefined here. Every row prints the full tuple:
## source, channel, range/occlusion (12.33 cited), eligible
## audience, delay, comprehension/failure form. PARTIAL
## under VERIFY-29.2-discovery-propagation.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-29.2-discovery-propagation"
const GENUINE := {
	"ambush_family_pause_recenter": true,
	"ambush_hero_box": true,
	"creature_steals_object_display_only": true,
	"propagation_act_evidenced": false,
	"who_learns_evidenced": false,
	"delay_evidenced": false,
	"survivor_requirement_evidenced": false,
	"alert_consequence_evidenced": false,
}
# Interim delays in ticks, tied to VERIFY row, never classic
# constants. Knowledge spreads only along these rows.
const OBSERVERS := {
	"citizen": {"initial": "spotter_and_nearby_citizens",
		"act": "shout", "channel": "sound (12.33 cited)",
		"fortress_delay": 50, "player": "announcement_immediate",
		"survivor": "must_survive_to_shout_or_citizen_in_range"},
	"merchant": {"initial": "merchant_only",
		"act": "shout_or_report_at_depot",
		"channel": "sound/survivor_report (12.33 cited)",
		"fortress_delay": 50, "player": "only_after_citizen_learns",
		"survivor": "must_survive_and_report"},
	"pet": {"initial": "pet_only",
		"act": "behaviour_relay_observed_by_citizen",
		"channel": "pet_behaviour (12.33 cited)",
		"fortress_delay": 50, "player": "only_after_citizen_learns",
		"survivor": "pet_cannot_report"},
	"trap": {"initial": "nobody",
		"act": "citizen_perceives_firing_or_result",
		"channel": "sight/sound (12.33 cited)",
		"fortress_delay": 50, "player": "only_after_citizen_learns",
		"survivor": "trap_is_source_not_witness"},
	"ambusher_death": {"initial": "nobody",
		"act": "citizen_discovers_corpse",
		"channel": "sight (12.33 cited)",
		"fortress_delay": 50, "player": "only_after_citizen_learns",
		"survivor": "corpse_must_be_found"},
}

static func row(observer: String) -> Dictionary:
	if observer not in OBSERVERS:
		return {"ok": false, "reason": "unknown observer class"}
	var o: Dictionary = OBSERVERS[observer]
	return {"ok": true, "source": observer, "channel": o["channel"],
		"range": "12.33 cited, not redefined",
		"occlusion": "12.33 cited, not redefined",
		"eligible": o["initial"], "act": o["act"],
		"delay": o["fortress_delay"],
		"player": o["player"], "survivor": o["survivor"],
		"failure": "row unsatisfied: fortress and player learn nothing, no telepathy interim",
		"label": LABEL, "verify": VERIFY}

# citizen_in_range: an eligible citizen perceives the spotter's
# shout/behaviour/firing/corpse under 12.33. spotter_survives:
# spotter alive and conscious long enough to perform its act.
# report_reaches: merchant reaches citizens/depot and reports.
# Returns who knows now, fortress-knowledge tick offset (-1
# never), announcement form, and whether alert responses
# (military alert, burrow, civilian flight) may trigger:
# they require fortress knowledge interim; player-only
# knowledge moving dwarves would be an omniscient ruling,
# labelled, never silently allowed. Player manually setting
# an alert is player-set state, not propagation.
static func propagate(observer: String, citizen_in_range: bool,
		spotter_survives: bool, report_reaches: bool) -> Dictionary:
	if observer not in OBSERVERS:
		return {"ok": false, "reason": "unknown observer class"}
	var o: Dictionary = OBSERVERS[observer]
	var citizen_learns := false
	var note := ""
	match observer:
		"citizen":
			citizen_learns = spotter_survives or citizen_in_range
			note = "citizen spotter shouts; nearby citizens and player learn, fortress after delay interim" if citizen_learns else "spotter killed before shout, nobody in range: silent interim"
		"merchant":
			citizen_learns = citizen_in_range or (spotter_survives and report_reaches)
			note = "merchant reveals to citizens by shout or depot report interim" if citizen_learns else "merchant-only reveal, no citizen learns: fortress and player silent, no alert interim"
		"pet":
			citizen_learns = citizen_in_range
			note = "citizen observes pet behaviour relay interim" if citizen_learns else "pet perceives but cannot report: silent interim"
		"trap":
			citizen_learns = citizen_in_range
			note = "citizen perceives trap firing/result interim" if citizen_learns else "trap fires unwatched: nobody learns, no alert interim"
		"ambusher_death":
			citizen_learns = citizen_in_range
			note = "citizen discovers ambusher corpse interim" if citizen_learns else "ambusher dies undiscovered: no line interim (12.24 cited)"
	if not citizen_learns:
		return {"ok": true, "who_knows": o["initial"],
			"fortress_tick": -1, "player_announcement": "none",
			"alert_allowed": false,
			"alert_note": "alert/burrow/flight require fortress knowledge interim; unreported sighting triggers nothing",
			"note": note, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "who_knows": "citizens_then_fortress",
		"fortress_tick": o["fortress_delay"],
		"player_announcement": "on_citizen_learning",
		"alert_allowed": true,
		"alert_note": "alert responses allowed only from fortress-knowledge tick interim; earlier trigger is omniscient ruling, labelled",
		"note": note, "label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for obs in OBSERVERS:
		for combo in [[true, true, true], [false, true, false],
				[false, false, false], [false, true, true]]:
			var r := propagate(obs, combo[0], combo[1], combo[2])
			rows.append({"ok": true,
				"class": "%s:citizen=%s,survives=%s,report=%s" % [obs, combo[0], combo[1], combo[2]],
				"verdict": r["who_knows"],
				"announce": r["player_announcement"],
				"alert": r["alert_allowed"],
				"label": LABEL, "verify": VERIFY})
	return rows
