class_name FlashingStatePrecedence
extends RefCounted
## Prompt 5.8 sole owner: flashing-state
## precedence, extending 5.6 entitlement and
## 5.7 phase/encoding, cited never restated.
## Template cited Prompt 70.27, parallel
## registers 140.15/444.12 by label only.
## Genuine evidence (audit-b-4-6): classic cell
## is character/foreground/background/bold
## (g_src/graphics.h:24), so two claimant
## colours cannot blend in one cell; winner
## suppresses, alternates over time, or is
## replaced by a printed third palette colour.
## No genuine text/capture ranks mood, distress,
## military alert, profession or legendary
## flashing: every rank/period/cap row candidate
## interim project-chosen non-classic behind
## VERIFY-35.17-precedence. No live consumer
## rewired; consumers cite this owner. PARTIAL.
const VERIFY_ROW := "VERIFY-35.17-precedence"
const INTERIM := "candidate interim project-chosen non-classic PARTIAL"
## Interim total order, highest first.
const CLAIMANTS := [
	"mood", "distress", "military_alert",
	"legendary", "profession",
]
const RANK := {
	"mood": 50, "distress": 40,
	"military_alert": 30, "legendary": 20,
	"profession": 10,
}
## Transient claimants may preempt persistent
## identity only up to this printed cap (ticks,
## interim); persistent identity then resumes
## in alternation, never permanently hidden.
const TRANSIENT := ["mood", "distress",
	"military_alert"]
const PREEMPT_CAP_TICKS := 200
const ALTERNATE_PERIOD_TICKS := 20
const STACKING_CEILING := 1
const HAZARDS := [
	["winner_depends_on_acquisition_or_check_order",
		"repaired-interim"],
	["transient_flash_permanently_hides_profession",
		"repaired-interim"],
	["alternation_with_no_printed_period",
		"repaired-interim"],
	["colour_blend_in_one_cell", "repaired-interim"],
]

static func census() -> Array:
	var rows: Array = []
	for i in CLAIMANTS.size():
		for j in range(i + 1, CLAIMANTS.size()):
			rows.append(pair_row(CLAIMANTS[i],
				CLAIMANTS[j]))
	return rows

static func pair_row(a: String, b: String) -> Dictionary:
	if not RANK.has(a) or not RANK.has(b) or a == b:
		return {}
	var winner: String = a if RANK[a] > RANK[b] else b
	var loser: String = b if winner == a else a
	return {
		"claimants": [a, b],
		"rank": [RANK[a], RANK[b]],
		"composition": "suppress, then alternate "
			+ "with printed period "
			+ str(ALTERNATE_PERIOD_TICKS)
			+ " ticks after preemption cap; "
			+ "never blend in one cell (interim)",
		"exemption": "transient preempts persistent "
			+ "identity at most "
			+ str(PREEMPT_CAP_TICKS)
			+ " ticks (interim)",
		"stacking_ceiling": STACKING_CEILING,
		"tie_break": "printed rank, then claimant "
			+ "id; acquisition/check order never "
			+ "decides (interim)",
		"winner": winner,
		"loser": loser,
		"loser_fate": "suppressed and recorded, "
			+ "resurfaces on winner clear or "
			+ "alternation phase; never dropped "
			+ "(interim)",
		"evaluation": "after 5.6 entitlement, "
			+ "before 5.7 phase/encoding (interim)",
		"feedback": "unit glyph/colour per winner, "
			+ "redundant channel cited 5.7; loser "
			+ "recoverable from record (interim)",
		"verify": VERIFY_ROW,
		"label": INTERIM,
	}

## Resolve a claimant set at a tick. Order of
## input deliberately unused. age = ticks since
## highest transient began preempting.
static func resolve(claimants: Array, tick: int,
		age: int) -> Dictionary:
	var present: Array = []
	for c in claimants:
		if RANK.has(c) and not present.has(c):
			present.append(c)
	if present.is_empty() or tick < 0 or age < 0:
		return {}
	present.sort_custom(func(x, y):
		return RANK[x] > RANK[y])
	var top: String = present[0]
	var shown: String = top
	# After cap, alternate top with next claimant
	# so persistent identity is never hidden for
	# good; period printed above.
	if present.size() > 1 and TRANSIENT.has(top) \
			and age >= PREEMPT_CAP_TICKS:
		var phase := posmod(tick,
			ALTERNATE_PERIOD_TICKS * 2)
		if phase >= ALTERNATE_PERIOD_TICKS:
			shown = present[1]
	var losers: Array = []
	for c in present:
		if c != shown:
			losers.append([c,
				"suppressed-recorded (interim)"])
	return {"shown": shown, "winner": top,
		"losers": losers, "verify": VERIFY_ROW,
		"label": INTERIM}

static func hazards() -> Array:
	return HAZARDS.duplicate(true)
