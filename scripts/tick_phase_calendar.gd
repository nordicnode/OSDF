class_name TickPhaseCalendar
extends RefCounted

## Prompt 14.15 sole owner: tick phase order, cadence/offset table, latency
## and season-window verdicts, month names and date grammar. Prompt 14.1 and
## date consumers cite this owner, never restate rival tables/formats.
## Implementation order: Prompt 14 -> 14.15 -> 14.16 -> 14.1.
##
## EXACT-DF EVIDENCE (standing rule): genuine 0.47.05 captures viewed
## 2026-12-18: ref 16 announcements top bar + footer "4th Hematite, 1053"
## and "Date: 4th Hematite, 1053"; ref 17 reports "4th Hematite, 1053" and
## "Last Report Date: 4th Hematite, 1053"; ref 45 status
## "4th Hematite, 1053, Early Summer". Therefore NO "of" in the date:
## the spec lead "14th of Granite, 250" is contradicted and does not ship.
## Phase order/offsets/latency have no quoted 0.47.05 source: interim
## candidate/project-chosen/non-classic behind VRF-14.15-* rows, PARTIAL.

const IMPLEMENTATION_ORDER: Array[String] = ["14", "14.15", "14.16", "14.1"]
const INTERIM := "candidate project-chosen non-classic"

# Calendar constants restated exact: fortress day 1200 ticks.
const TICKS_PER_HOUR := 50
const HOURS_PER_DAY := 24
const TICKS_PER_DAY := 1200
const TICKS_PER_WEEK := 8400
const DAYS_PER_MONTH := 28
const TICKS_PER_MONTH := 33600
const TICKS_PER_SEASON := 100800
const TICKS_PER_YEAR := 403200
const TICKS_PER_ADVENTURE_DAY := 172800

const MONTHS: Array[String] = [
	"Granite", "Slate", "Felsite", "Hematite",
	"Malachite", "Galena", "Limestone", "Sandstone",
	"Timber", "Moonstone", "Opal", "Obsidian",
]
const SEASON_MONTH_LABELS: Array[String] = [
	"Early Spring", "Mid Spring", "Late Spring",
	"Early Summer", "Mid Summer", "Late Summer",
	"Early Autumn", "Mid Autumn", "Late Autumn",
	"Early Winter", "Mid Winter", "Late Winter",
]

# Thirteen printed phases, execution order. Source per row: none quoted;
# VRF-14.15-phase-order open, interim exactly as printed in Prompt 14.15.
const PHASES: Array = [
	{"position": 1, "system": "input and orders", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 2, "system": "job assignment", "mode": "fortress", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 3, "system": "creature actions", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 4, "system": "combat", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 5, "system": "movement and pathing", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 6, "system": "fluids", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 7, "system": "temperature and fire", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 8, "system": "items and stockpiles", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 9, "system": "buildings and mechanisms", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 10, "system": "designations", "mode": "fortress", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 11, "system": "vegetation and weather", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 12, "system": "announcements", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
	{"position": 13, "system": "rendering", "mode": "both", "source": "VERIFY VRF-14.15-phase-order"},
]

# Printed cadence/offset rows. Firing rule: tick mod period == offset.
# Adventure interim: same tick counts unscaled in adventure ticks
# (VRF-14.15-adventure-cadence-conversion). No offset re-chosen for load.
const CADENCE: Array = [
	{"system": "creature immediate actions", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "projectiles", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "fluids", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "temperature", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "powered buildings", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "vermin", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "fire", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "activities", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "vegetation", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "buildings", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "minecarts", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "hauling", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order"},
	{"system": "camera-follow", "period": 1, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-phase-order", "note": "last every tick"},
	{"system": "season check", "period": 10, "offset": 0, "mode": "both", "vrf_id": "VRF-14.15-offsets-10"},
	{"system": "weather", "period": 10, "offset": 3, "mode": "both", "vrf_id": "VRF-14.15-offsets-10"},
	{"system": "plot checks", "period": 10, "offset": 6, "mode": "both", "vrf_id": "VRF-14.15-offsets-10"},
	{"system": "locations", "period": 50, "offset": 0, "mode": "fortress", "vrf_id": "VRF-14.15-offsets-50"},
	{"system": "stockpiles", "period": 50, "offset": 10, "mode": "fortress", "vrf_id": "VRF-14.15-offsets-50"},
	{"system": "storage", "period": 50, "offset": 20, "mode": "fortress", "vrf_id": "VRF-14.15-offsets-50"},
	{"system": "item deletion", "period": 50, "offset": 30, "mode": "both", "vrf_id": "VRF-14.15-offsets-50"},
	{"system": "building use", "period": 50, "offset": 40, "mode": "fortress", "vrf_id": "VRF-14.15-offsets-50"},
	{"system": "job assignment", "period": 100, "offset": 0, "mode": "fortress", "vrf_id": "VRF-14.15-offsets-100"},
	{"system": "army movement", "period": 100, "offset": 12, "mode": "both", "vrf_id": "VRF-14.15-army-movement"},
	{"system": "mood checks", "period": 100, "offset": 25, "mode": "fortress", "vrf_id": "VRF-14.15-offsets-100"},
	{"system": "applications", "period": 100, "offset": 50, "mode": "fortress", "vrf_id": "VRF-14.15-offsets-100"},
	{"system": "rotting", "period": 100, "offset": 75, "mode": "both", "vrf_id": "VRF-14.15-offsets-100"},
	{"system": "unit deletion", "period": 1000, "offset": 500, "mode": "both", "vrf_id": "VRF-14.15-offsets-1000"},
]

# Latency / season-window verdicts: neither pinned; safe defaults shipped
# behind register IDs, affected Check legs PARTIAL, never classic fact.
const VERDICTS: Array = [
	{"constant": "announcement latency", "claimed": "one tick (Prompt 14.1 baked)",
		"evidence": "none quoted from 0.47.05", "verdict": "VERIFY",
		"vrf_id": "VRF-14.15-announcement-latency",
		"safe_default": "generated on tick N, committed end of tick N, visible on tick N exactly once (never both, never neither)"},
	{"constant": "season-change observation window", "claimed": "ten ticks (Prompt 14.1 baked)",
		"evidence": "none quoted from 0.47.05", "verdict": "VERIFY",
		"vrf_id": "VRF-14.15-season-window",
		"safe_default": "season line fires exactly once on boundary tick B; observation window B..B+9 inclusive, line present from B, no re-fire inside window"},
]

# Date-format table, one row per consuming surface. Exact rows discharged
# on quoted captures; legends unevidenced stays VERIFY, never borrows lead.
const DATE_SURFACES: Array = [
	{"surface": "announcements list (a) top bar and footer Date:",
		"format": "<day><ordinal> <Month>, <year>",
		"example": "4th Hematite, 1053",
		"source": "genuine 0.47.05 ref 16-announcements.png viewed",
		"verdict": "pinned", "vrf_id": "VRF-14.15-date-announcements"},
	{"surface": "reports list (r) top bar and Last Report Date:",
		"format": "<day><ordinal> <Month>, <year>",
		"example": "4th Hematite, 1053",
		"source": "genuine 0.47.05 ref 17-reports.png viewed",
		"verdict": "pinned", "vrf_id": "VRF-14.15-date-reports"},
	{"surface": "status (z) header",
		"format": "<day><ordinal> <Month>, <year>, <Early|Mid|Late> <Season>",
		"example": "4th Hematite, 1053, Early Summer",
		"source": "genuine 0.47.05 ref 45-status.png viewed",
		"verdict": "pinned", "vrf_id": "VRF-14.15-date-status"},
	{"surface": "legends/report historical date",
		"format": "VERIFY - no date on ref 72-legends-main.png",
		"example": "",
		"source": "none quoted from 0.47.05",
		"verdict": "VERIFY", "vrf_id": "VRF-14.15-date-legends"},
]

const OPEN_IDS: Array[String] = [
	"VRF-14.15-phase-order", "VRF-14.15-offsets-10", "VRF-14.15-offsets-50",
	"VRF-14.15-offsets-100", "VRF-14.15-offsets-1000",
	"VRF-14.15-army-movement", "VRF-14.15-adventure-cadence-conversion",
	"VRF-14.15-announcement-latency", "VRF-14.15-season-window",
	"VRF-14.15-date-legends",
]
const DISCHARGED_IDS: Array[String] = [
	"VRF-14.15-date-announcements", "VRF-14.15-date-reports",
	"VRF-14.15-date-status",
]

static func ordinal_suffix(day: int) -> String:
	if day % 100 >= 11 and day % 100 <= 13:
		return "th"
	match day % 10:
		1: return "st"
		2: return "nd"
		3: return "rd"
		_: return "th"

static func format_date(day: int, month: String, year: int) -> String:
	# Exact captured form: no "of". "4th Hematite, 1053".
	return "%d%s %s, %d" % [day, ordinal_suffix(day), month, year]

static func date_dict_for_tick(p_tick: int, start_year: int) -> Dictionary:
	var t: int = maxi(0, p_tick)
	var total_days: int = t / TICKS_PER_DAY
	var day: int = (total_days % DAYS_PER_MONTH) + 1
	var total_months: int = total_days / DAYS_PER_MONTH
	var month_idx: int = total_months % MONTHS.size()
	return {
		"year": start_year + (total_months / MONTHS.size()),
		"month_idx": month_idx,
		"month": MONTHS[month_idx],
		"day": day,
		"hour": (t % TICKS_PER_DAY) / TICKS_PER_HOUR,
		"tick_of_day": t % TICKS_PER_DAY,
	}

static func format_date_dict(d: Dictionary) -> String:
	return format_date(int(d.get("day", 1)), str(d.get("month", "Granite")), int(d.get("year", 1)))

static func format_date_for_tick(p_tick: int, start_year: int) -> String:
	return format_date_dict(date_dict_for_tick(p_tick, start_year))

static func season_month_label(month_idx: int) -> String:
	return SEASON_MONTH_LABELS[clampi(month_idx, 0, SEASON_MONTH_LABELS.size() - 1)]

static func format_status_date_dict(d: Dictionary) -> String:
	return "%s, %s" % [format_date_dict(d), season_month_label(int(d.get("month_idx", 0)))]

static func cadence_row(system: String) -> Dictionary:
	for r in CADENCE:
		if str(r["system"]) == system:
			return r
	return {}

static func fires_at(system: String, p_tick: int) -> bool:
	var r: Dictionary = cadence_row(system)
	if r.is_empty():
		return false
	return p_tick % int(r["period"]) == int(r["offset"])

static func count_firings(system: String, from_tick: int, to_tick_exclusive: int) -> int:
	var n: int = 0
	for t in range(from_tick, to_tick_exclusive):
		if fires_at(system, t):
			n += 1
	return n

## Both-direction diff vs another cadence table (Prompt 14.4 when it lands;
## until then diffed against this printed table). Zero unexplained rows.
static func diff_cadence(other: Array) -> Dictionary:
	var mine := {}
	for r in CADENCE:
		mine[str(r["system"])] = r
	var theirs := {}
	for r in other:
		theirs[str(r.get("system", ""))] = r
	var missing: Array = []
	var extra: Array = []
	var disagree: Array = []
	for k in mine:
		if not theirs.has(k):
			missing.append(k)
		elif int(theirs[k].get("period", -1)) != int(mine[k]["period"]) \
				or int(theirs[k].get("offset", -1)) != int(mine[k]["offset"]):
			disagree.append(k)
	for k in theirs:
		if not mine.has(k):
			extra.append(k)
	return {"missing": missing, "extra": extra, "disagree": disagree}

static func validate() -> Array:
	var errs: Array = []
	if PHASES.size() != 13:
		errs.append("phases!=13")
	for i in PHASES.size():
		if int(PHASES[i]["position"]) != i + 1:
			errs.append("phase position %d" % i)
	var seen_systems := {}
	var seen_offsets := {}
	for r in CADENCE:
		var sys_name: String = str(r["system"])
		if seen_systems.has(sys_name):
			errs.append("duplicate system " + sys_name)
		seen_systems[sys_name] = true
		var period: int = int(r["period"])
		var offset: int = int(r["offset"])
		if offset < 0 or offset >= period:
			errs.append("offset out of range " + sys_name)
		if period > 1:
			var key: String = "%d:%d" % [period, offset]
			if seen_offsets.has(key):
				errs.append("offset collision " + key)
			seen_offsets[key] = sys_name
	if TICKS_PER_DAY * 7 != TICKS_PER_WEEK or TICKS_PER_MONTH * 12 != TICKS_PER_YEAR \
			or TICKS_PER_SEASON * 4 != TICKS_PER_YEAR or DAYS_PER_MONTH != 28:
		errs.append("calendar arithmetic")
	return errs

# Safe-default latency/window behaviour behind VERIFY IDs above.
static func announcement_visible_tick(generated_tick: int) -> int:
	return generated_tick # VRF-14.15-announcement-latency interim

static func season_window(boundary_tick: int) -> Array:
	return [boundary_tick, boundary_tick + 9] # VRF-14.15-season-window interim
