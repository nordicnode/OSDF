class_name AnnouncementFlood
extends RefCounted
## Prompt 12.25 — Announcement flood: bottom-line displacement table and
## alert-letter assignment. SOLE OWNER of displacement under flood, alert
## letters, and the priority table Prompt 11.5's alert field sorts by.
## Genuine evidence first: announcements.txt (339 types) pins per-type
## flags only — CANCEL_JOB D_D no pause; CITIZEN_TANTRUM D_D;
## BERSERK_CITIZEN D_D pause recenter; CITIZEN_DEATH / CITIZEN_MISSING
## D_D; SEASON_* D_D; arrival family D_D pause recenter; STRANGE_MOOD /
## MOOD_BUILDING_CLAIMED D_D pause recenter; AMBUSH family pause,
## AMBUSH_HERO BOX; no SIEGE, STARVATION, fire or flood announcement
## token exists. Capture 11 shows the word SIEGE beside *PAUSED*;
## capture 16 shows xN aggregation in the announcement log only.
## Displacement ranks, letter assignment, tie rule and overflow are
## unevidenced. Hosts 12.3/12.5/12.6 cited never restated; tantrum
## spiral 163.7, insanity forms 163.6, stress 160.15 cited; alert
## clearing 11.7 cited. PARTIAL under VRF-12.25-displacement-table.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VRF-12.25-displacement-table"
const GENUINE := {
	"cancel_job_no_pause": true, "tantrum_no_pause": true,
	"berserk_pause_recenter": true, "death_missing_display": true,
	"season_display": true, "arrival_pause_recenter": true,
	"mood_pause_recenter": true, "ambush_family_pause": true,
	"ambush_hero_box": true, "siege_token": false,
	"starvation_token": false, "fire_flood_token": false,
	"siege_word_capture": true, "log_xn_aggregation": true,
	"displacement_evidenced": false, "letters_evidenced": false,
}
# Interim displacement ranks, 1 = survives longest. Labelled interim:
# if classic proves trigger order, this table is struck, not kept.
const RANKS := {
	"siege": 1, "berserk": 2, "death": 3, "tantrum": 4,
	"mood_outcome": 5, "missing": 6, "arrival": 7, "season": 8,
	"cancellation": 9,
}
const CLASSES: Array[String] = ["siege", "berserk", "death", "tantrum",
	"mood_outcome", "missing", "arrival", "season", "cancellation"]
# Alert priority table (11.5 sorts by this). Letter "" = letterless,
# printed with the same force as an assigned row.
const ALERTS := [
	{"class": "siege", "letter": "SIEGE", "rank": 1},
	{"class": "ambush", "letter": "AMBUSH", "rank": 2},
	{"class": "berserk", "letter": "B", "rank": 3},
	{"class": "tantrum", "letter": "T", "rank": 4},
	{"class": "mandate", "letter": "M", "rank": 5},
	{"class": "weather", "letter": "W", "rank": 6},
	{"class": "starvation", "letter": "", "rank": 7},
	{"class": "fire", "letter": "", "rank": 8},
	{"class": "flood", "letter": "", "rank": 9},
]

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		rows.append({
			"ok": true, "class": c, "rank": RANKS[c], "label": LABEL,
			"verify": VERIFY,
			"can_displace": "displaces any visible line of worse rank; appends if a bottom line is free",
			"can_be_displaced_by": "any class of better rank; never by equal or worse rank",
			"max_lines": "no per-class cap interim; bounded only by bottom-line capacity",
			"tie_rule": "same tick: rank, then arrival sequence, then stable line ID; never list or hash order",
			"pause_box": "displacement never upgrades pause or BOX behaviour (12.3 cited)",
			"dedup": "no deduplication, no summary line invented (12.5 cited); log xN unchanged",
			"hazards": "repaired-interim: lethal line survival by printed rank, not builder helpfulness; hazard printed if classic lets it scroll unseen",
		})
	for a in ALERTS:
		rows.append({
			"ok": true, "class": "alert:" + a["class"], "rank": a["rank"],
			"label": LABEL, "verify": VERIFY,
			"letter": a["letter"] if a["letter"] != "" else "letterless interim, no invented letter",
			"appears": "when the owning state starts and is entitled (11.7 cited)",
			"clears": "tick the owning state ends (11.7 cited), never when the line scrolls away",
			"duplicates": "collapse per class, refcounted by stable cause ID (11.7 cited)",
			"overflow": "displaces only the lowest-priority visible letter interim",
			"hazards": "repaired-interim: letterless states stay letterless until staged evidence",
		})
	return rows

# lines: [{class, tick, seq, id}] -> survivors within capacity, shown
# chronologically. Retention by rank; ties rank/tick/seq/id.
static func visible(lines: Array, capacity: int) -> Dictionary:
	if capacity < 0:
		return {"ok": false, "error": "negative capacity"}
	for l in lines:
		if not RANKS.has(l.get("class", "")):
			return {"ok": false, "error": "unknown class"}
	var sorted := lines.duplicate()
	sorted.sort_custom(_by_rank)
	var keep := sorted.slice(0, mini(capacity, sorted.size()))
	keep.sort_custom(_by_time)
	return {"ok": true, "visible": keep,
		"displaced": sorted.size() - keep.size()}

static func alert_letter(alert_class: String) -> Dictionary:
	for a in ALERTS:
		if a["class"] == alert_class:
			return {"ok": true, "letter": a["letter"], "rank": a["rank"]}
	return {"ok": false, "error": "unknown alert class"}

# active: {alert_class: cause_count}; capacity in letters. Letterless
# classes never occupy a slot. Overflow drops lowest priority only.
static func visible_alerts(active: Dictionary, capacity: int) -> Dictionary:
	if capacity < 0:
		return {"ok": false, "error": "negative capacity"}
	var rows := []
	for a in ALERTS:
		if int(active.get(a["class"], 0)) > 0 and a["letter"] != "":
			rows.append(a)
	rows.sort_custom(_by_alert_rank)
	var keep := rows.slice(0, mini(capacity, rows.size()))
	var letters := []
	for a in keep:
		letters.append(a["letter"])
	return {"ok": true, "letters": letters,
		"dropped": rows.size() - keep.size()}

static func _by_rank(a: Dictionary, b: Dictionary) -> bool:
	if RANKS[a["class"]] != RANKS[b["class"]]:
		return RANKS[a["class"]] < RANKS[b["class"]]
	if int(a["tick"]) != int(b["tick"]):
		return int(a["tick"]) < int(b["tick"])
	if int(a["seq"]) != int(b["seq"]):
		return int(a["seq"]) < int(b["seq"])
	return str(a["id"]) < str(b["id"])

static func _by_time(a: Dictionary, b: Dictionary) -> bool:
	if int(a["tick"]) != int(b["tick"]):
		return int(a["tick"]) < int(b["tick"])
	return int(a["seq"]) < int(b["seq"])

static func _by_alert_rank(x: Dictionary, y: Dictionary) -> bool:
	return int(x["rank"]) < int(y["rank"])
