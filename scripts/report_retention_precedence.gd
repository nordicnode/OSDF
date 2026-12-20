class_name ReportRetentionPrecedence
extends RefCounted
## Prompt 13.20 sole owner: protection-class precedence when report
## retention claims compete under flood. Cites 13.10 retention flood,
## 13.14 unique-speech protection, 13.16 dangling references, 70.27
## precedence template, 14.5 tie-break; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt 339 tokens, header :6
## UCR associated to unit combat/hunting/sparring reports, :7 UCR_A
## associated to any active report and creates none; listed rows
## the <unit> is fighting!, Enter: View report, Last Report Date
## (capture 17). interface.txt :1099 D_REPORTS KEY:r, :2118/:2120
## ANNOUNCE_ZOOM z/x announcement-log only. A_LOG_PIN :1486 KEY:t is
## adventure-log pin only, not a fortress report pin. Zero retention/
## evict/precedence/protect/expir tokens in genuine announcements/
## interface/d_init text (grep verified). Whether any retention cap
## exists in classic is unpinned; no cap, rank, stacking, tie-break
## or loser fate is asserted classic.
## Interim rows candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-35.3-precedence, VERIFY-117-01-F18-13-20-precedence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-117-01-F18-13-20-precedence"
const SPEC_VERIFY := "VERIFY-35.3-precedence"
const GENUINE := {"ucr_association": true, "ucr_a_no_create": true, "reports_bind_r": true, "announce_zoom_binds": true, "adventure_log_pin_only": true, "fortress_report_pin_evidenced": false, "zoom_protection_evidenced": false, "recency_protection_evidenced": false, "unread_protection_evidenced": false, "retention_cap_evidenced": false, "precedence_rank_evidenced": false, "stacking_evidenced": false}
## Evidenced association classes only, interim ranks.
const CLASSES := ["ucr_associated", "ucr_a_associated", "unassociated"]
const RANKS := {"ucr_associated": 3, "ucr_a_associated": 2, "unassociated": 1}
const STACKING_CEILING := 3
const PRESSURES := ["cap_reached", "flood_burst", "ageing", "explicit_deletion", "world_end"]
## Invented protection classes, refused as classic.
const NON_CLASSIC := ["fortress_pin", "zoom_protection", "recency_protection", "unread_protection", "unique_speech_reranked_here"]
const HAZARDS := {
	"eviction_by_insertion_order": "repaired interim",
	"stacked_unprinted_immunity": "repaired interim",
	"higher_rank_evicted_lower_survives": "repaired interim",
	"display_suppression_changes_state": "repaired interim",
}
## One census row interim: evidenced class x retention pressure,
## full 70.27 tuple fields cited. Explicit deletion and world end
## override every interim rank; no other pressure is classic.
static func row(cls: String, pressure: String) -> Dictionary:
	if NON_CLASSIC.has(cls):
		return {"ok": false, "classic": false, "label": LABEL, "verify": VERIFY}
	if not CLASSES.has(cls) or not PRESSURES.has(pressure):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var overrides := pressure == "explicit_deletion" or pressure == "world_end"
	var fate := "evicted only after every lower rank interim" if not overrides else "removed, overriding row interim"
	return {"ok": true, "classic": true, "claimant_class": cls, "pressure": pressure, "rank": RANKS[cls], "rank_composition": "maximum-rank wins, never additive interim", "exemption_scope": "retention only, never display interim", "exemption_duration": "until reference dies interim" if cls != "unassociated" else "none interim", "stacking_ceiling": STACKING_CEILING, "lawful_tie_break": "age then stable identifier, 14.5 cited interim", "loser_fate": fate, "evaluation_order": "protections before eviction, same tick interim", "feedback_surface": "listed rows only; evicted never counted unread interim", "dangling_reference": "cited 13.16, never a live row interim", "label": LABEL, "verify": VERIFY}
## Deterministic survivor set interim, derivable from the table
## alone: rank desc, younger first (oldest evicted first at equal
## rank), stable id tie-break. Insertion order never consulted.
## Reports: {id, classes:[...], age}. Stacking is max-rank only,
## capped at the ceiling; past-ceiling claims have no effect.
static func survivors(reports: Array, cap: int) -> Dictionary:
	if cap < 0:
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var scored: Array = []
	for r in reports:
		var rank := 0
		for c in r.get("classes", []):
			if NON_CLASSIC.has(String(c)):
				return {"ok": false, "classic": false, "label": LABEL, "verify": VERIFY}
			if not CLASSES.has(String(c)):
				return {"ok": false, "label": LABEL, "verify": VERIFY}
			rank = maxi(rank, int(RANKS[String(c)]))
		if rank == 0 or String(r.get("id", "")) == "":
			return {"ok": false, "label": LABEL, "verify": VERIFY}
		scored.append({"id": String(r["id"]), "rank": mini(rank, STACKING_CEILING), "age": int(r.get("age", 0))})
	scored.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		if a["rank"] != b["rank"]: return a["rank"] > b["rank"]
		if a["age"] != b["age"]: return a["age"] < b["age"]
		return String(a["id"]) < String(b["id"]))
	var keep: Array = []
	var lose: Array = []
	for i in scored.size():
		if i < cap: keep.append(scored[i]["id"])
		else: lose.append(scored[i]["id"])
	return {"ok": true, "classic": true, "survivors": keep, "losers": lose, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"classes": CLASSES.size(), "pressures": PRESSURES.size(), "rows": CLASSES.size() * PRESSURES.size(), "non_classic": NON_CLASSIC.size(), "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
