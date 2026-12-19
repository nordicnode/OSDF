class_name RedundantStateEncoding
extends RefCounted
## Prompt 5.7 sole owner: redundant state encoding
## and flashing phase, extending 5.6 entitlement.
## Palette/colours-file cited 5.1, tilesets 24.1,
## entitlement 5.6, fixture 6.14, register 12.17,
## cited never restated. Genuine evidence
## (audit-b-4-6): classic cell is character,
## foreground, background, bold only
## (g_src/graphics.h:24) -- no underline channel;
## colors.txt is user-editable RGB so remapping two
## state colours to one value or to background is
## genuinely possible; macro REC/PLAY flashing is
## global wall clock (graphics.cpp:543/549), unit
## state flash period/phase unpinned. Per-state
## redundant cues, monochrome collapses and
## colour-edit warning surface unevidenced: every
## row candidate interim project-chosen non-classic
## behind VRF-5.7-state-encoding. No live consumer
## rewired; consumers cite this owner. PARTIAL.
const VERIFY_ROW := "VRF-5.7-state-encoding"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
## State set cited from 5.6, restated as ids only.
const STATES := [
	"mood_fey", "mood_secretive", "mood_macabre",
	"mood_fell", "insanity_melancholy",
	"insanity_stark_raving", "berserk", "vampire",
	"werebeast_human_form", "werebeast_beast_form",
	"necromancer", "secret_bearing_profession",
	"visitor", "invader", "thief_undiscovered",
	"snatcher_undiscovered", "possessed",
	"unconscious", "dead", "missing",
	"accused_innocent", "visitor_under_alias",
	"default_no_state",
]
## Interim non-colour channels per state, classic
## cell channels only: glyph_case, background,
## bold, flashing. Empty means colour-only verdict.
const CUES := {
	"mood_fey": ["flashing", "bold"],
	"mood_secretive": ["flashing", "bold"],
	"mood_macabre": ["flashing", "bold"],
	"mood_fell": ["flashing", "bold", "background"],
	"insanity_melancholy": ["bold"],
	"insanity_stark_raving": ["flashing", "bold"],
	"berserk": ["flashing", "background"],
	"vampire": [],
	"werebeast_human_form": [],
	"werebeast_beast_form": ["glyph_case"],
	"necromancer": [],
	"secret_bearing_profession": [],
	"visitor": [],
	"invader": ["background"],
	"thief_undiscovered": [],
	"snatcher_undiscovered": [],
	"possessed": ["flashing", "bold"],
	"unconscious": ["glyph_case"],
	"dead": ["glyph_case", "background"],
	"missing": [],
	"accused_innocent": [],
	"visitor_under_alias": [],
	"default_no_state": [],
}
const HAZARDS := [
	["colour_only_by_omission", "repaired-interim"],
	["phase_encodes_entry_tick", "repaired-interim"],
	["colour_edit_silently_merges_states",
		"repaired-interim"],
	["underline_cue_invented", "repaired-interim"],
	["synchrony_groups_unentitled_units",
		"repaired-interim"],
]

static func census() -> Array:
	var rows: Array = []
	for s in STATES:
		rows.append(row(s))
	return rows

static func row(state: String) -> Dictionary:
	if not STATES.has(state):
		return {}
	var cues: Array = CUES[state]
	var colour_only: bool = cues.is_empty()
	return {
		"state": state,
		"colour_cue": "state/profession colour cited "
			+ "5.3/5.6, entitlement cited 5.6 "
			+ "(interim)",
		"flashing_cue": "flashing entitled states "
			+ "only, surfaces cited 5.6 (interim)"
			if cues.has("flashing") else
			"no flashing cue (interim)",
		"redundant_cue": "none: colour-only verdict, "
			+ "faithful hazard labelled (interim)"
			if colour_only else
			"non-colour channels " + str(cues)
			+ " in classic cell char/fg/bg/bold, "
			+ "no underline (interim)",
		"colour_only": colour_only,
		"monochrome_key": monochrome_key(state),
		"phase_rule": "global clock interim: all "
			+ "entitled flashing units share phase; "
			+ "genuine REC/PLAY global wall clock "
			+ "pinned, unit phase unpinned (interim)",
		"colour_edit_rule": "remap merge detected at "
			+ "colours-file load / tileset swap, "
			+ "collapse pairs warned on that surface; "
			+ "redundant cue carries distinction or "
			+ "printed colour-only verdict accepts "
			+ "loss, never silent (interim)",
		"verify": VERIFY_ROW,
		"label": INTERIM,
	}

## Monochrome signature: colour removed, only
## non-colour channels remain.
static func monochrome_key(state: String) -> String:
	if not STATES.has(state):
		return ""
	var cues: Array = CUES[state].duplicate()
	cues.sort()
	return ",".join(cues) if not cues.is_empty() \
		else "colour_only"

## Every pair indistinguishable monochrome.
static func collapse_pairs() -> Array:
	var pairs: Array = []
	for i in STATES.size():
		for j in range(i + 1, STATES.size()):
			if monochrome_key(STATES[i]) \
					== monochrome_key(STATES[j]):
				pairs.append([STATES[i], STATES[j],
					monochrome_key(STATES[i])])
	return pairs

## Global-clock phase. Entry tick and unit identity
## deliberately unused: phase encodes neither.
static func flash_phase(tick: int, period: int,
		_entry_tick: int, _unit_id: int) -> int:
	if period <= 0:
		return -1
	return posmod(tick, period)

static func flash_on(tick: int, period: int,
		entry_tick: int, unit_id: int) -> bool:
	var p := flash_phase(tick, period, entry_tick,
		unit_id)
	return p >= 0 and p * 2 < period

## Colour-edit verdict: states remapped to the same
## RGB (or background) are reported, never merged
## silently. Input state -> rgb string.
static func colour_edit_collapses(
		remap: Dictionary) -> Array:
	var out: Array = []
	var keys: Array = remap.keys()
	keys.sort()
	for i in keys.size():
		for j in range(i + 1, keys.size()):
			if str(remap[keys[i]]) \
					== str(remap[keys[j]]):
				out.append([keys[i], keys[j],
					str(remap[keys[i]]),
					"warned at load surface, "
					+ "redundant cue or colour-only "
					+ "verdict applies (interim)"])
	return out

static func hazards() -> Array:
	return HAZARDS.duplicate(true)
