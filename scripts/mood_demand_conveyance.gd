class_name MoodDemandConveyance
extends RefCounted
## Prompt 12.36 — Mood-demand communication: conveyance
## form and who can relay it. SOLE OWNER of the conveyance
## act by which a strange mood's demand reaches an eligible
## perceiver. 12.26 demand surface/clock/outcomes, 12.33
## channel/range/perceiver rows and 54.6 language
## competence cited, never restated.
## Genuine evidence first: announcements.txt:98
## STRANGE_MOOD:A_D:D_D:P:R, :99 MADE_ARTIFACT BOX:P:R,
## :100 NAMED_ARTIFACT BOX:P:R, :104
## MOOD_BUILDING_CLAIMED P:R, :105 ARTIFACT_BEGUN P:R pin
## labels/flags only. No conveyance form, presence rule,
## exactness ceiling, relay rule, repeat cadence or demand
## wording evidenced; remembered phrasing never baked.
## Every row prints the full tuple: speaker/source,
## channel, range/occlusion (12.33 cited), eligible
## audience, delay, comprehension/failure form. PARTIAL
## under VERIFY-29.4-mood-utterance.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-29.4-mood-utterance"
const REPEAT_TICKS := 1200
const RELAY_DELAY_TICKS := 50
const GENUINE := {
	"strange_mood_pause_recenter": true,
	"made_artifact_box_pause_recenter": true,
	"named_artifact_box_pause_recenter": true,
	"mood_building_claimed_pause_recenter": true,
	"artifact_begun_pause_recenter": true,
	"conveyance_form_evidenced": false,
	"presence_rule_evidenced": false,
	"exactness_ceiling_evidenced": false,
	"relay_rule_evidenced": false,
	"repeat_cadence_evidenced": false,
	"demand_wording_evidenced": false,
}
# Interim per-mood form + exactness ceiling, never classic.
# ceiling: exact material identity a language-sharing
# perceiver can receive; category = vague class only.
const MOODS := {
	"fey": {"form": "muttering material names interim", "ceiling": "exact", "channel": "sound 12.33 cited"},
	"secretive": {"form": "sketching and gesturing interim", "ceiling": "category", "channel": "sight 12.33 cited"},
	"possessed": {"form": "gesturing at workshop interim", "ceiling": "category", "channel": "sight 12.33 cited"},
	"macabre": {"form": "muttering material names interim", "ceiling": "exact", "channel": "sound 12.33 cited"},
	"fell": {"form": "spoken demand interim", "ceiling": "exact", "channel": "sound 12.33 cited"},
}
# Perceiver kinds interim: language-sharing citizen,
# non-speaking observer, foreign visitor (54.6 cited),
# child, pet. Pet perceives behaviour, relays nothing.
const PERCEIVERS := ["citizen", "non_speaking", "visitor", "child", "pet"]

static func row(mood: String) -> Dictionary:
	if mood not in MOODS:
		return {"ok": false, "reason": "unknown mood type"}
	return {"ok": true, "mood": mood,
		"source": "moody dwarf interim",
		"channel": MOODS[mood]["channel"],
		"range": "12.33 cited, not redefined",
		"occlusion": "12.33 cited, not redefined",
		"eligible": "perceiver in channel range interim; pet behaviour only",
		"delay": "none on conveyance interim; relay %d ticks interim" % RELAY_DELAY_TICKS,
		"form": MOODS[mood]["form"],
		"ceiling": MOODS[mood]["ceiling"],
		"repeat": "re-conveyed every %d ticks interim; secretive exactness grows to exact for language-sharing perceiver after 3 repeats interim, urgency and clock knowledge unchanged interim" % REPEAT_TICKS,
		"player": "demand surface precision beyond perceiver ceiling labelled player-omniscient ruling interim, never classic fact",
		"failure": "no eligible perceiver: demand uncommunicated in-world interim; exact knowledge with no conveyance act is a defect",
		"label": LABEL, "verify": VERIFY}

# What one perceiver receives. repeats = conveyances seen.
static func convey(mood: String, perceiver: String, repeats: int = 1) -> Dictionary:
	if mood not in MOODS:
		return {"ok": false, "reason": "unknown mood type"}
	if perceiver not in PERCEIVERS:
		return {"ok": false, "reason": "unknown perceiver kind"}
	if repeats < 0:
		return {"ok": false, "reason": "negative repeats refused"}
	var ceiling: String = MOODS[mood]["ceiling"]
	if mood == "secretive" and repeats >= 3 and perceiver == "citizen":
		ceiling = "exact"
	var got := "none"
	match perceiver:
		"citizen":
			got = ceiling
		"non_speaking", "visitor", "child":
			got = "category"
		"pet":
			got = "behaviour_only"
	return {"ok": true, "mood": mood, "perceiver": perceiver,
		"received": got, "form": MOODS[mood]["form"],
		"channel": MOODS[mood]["channel"],
		"label": LABEL, "verify": VERIFY}

# Relay onward: citizen preserves what they received,
# non-speaking/visitor/child degrade exact to category,
# pet relays nothing. Never perfect by default.
static func relay(received: String, perceiver: String) -> Dictionary:
	if perceiver not in PERCEIVERS:
		return {"ok": false, "reason": "unknown perceiver kind"}
	if received not in ["exact", "category", "behaviour_only", "none"]:
		return {"ok": false, "reason": "unknown received form"}
	var out := "none"
	match perceiver:
		"citizen":
			out = received if received in ["exact", "category"] else "none"
		"non_speaking", "visitor", "child":
			out = "category" if received in ["exact", "category"] else "none"
		"pet":
			out = "none"
	return {"ok": true, "relayed": out,
		"delay_ticks": RELAY_DELAY_TICKS,
		"label": LABEL, "verify": VERIFY}

# Isolated dwarf: no perceiver, nothing communicated
# in-world; player surface is a labelled omniscient
# ruling interim, never smuggled as classic.
static func isolated(mood: String) -> Dictionary:
	if mood not in MOODS:
		return {"ok": false, "reason": "unknown mood type"}
	return {"ok": true, "mood": mood, "communicated": false,
		"player": "player-omniscient ruling interim",
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for mood in MOODS:
		rows.append({"ok": true, "mood": mood,
			"form": MOODS[mood]["form"],
			"ceiling": MOODS[mood]["ceiling"],
			"label": LABEL, "verify": VERIFY})
	for p in PERCEIVERS:
		rows.append({"ok": true, "perceiver": p,
			"label": LABEL, "verify": VERIFY})
	return rows
