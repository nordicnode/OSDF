class_name ReportRetentionFlood
extends RefCounted
## Prompt 13.10 sole owner: retention under flood. Successor to 13.8 (retention
## arithmetic/constants cited unchanged, list_cap 220 interim) and 13.9 (chrome
## cited); group aggregation 13.12 and report entitlement 13.11 cited, not restated.
## Genuine evidence first: announcements.txt header :6 UCR associated to unit
## combat/hunting/sparring reports, :7 UCR_A appends to any active report and
## creates none, 339 tokens, :17-59 COMBAT_* A_D:UCR family, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A, :120 PET_DEATH A_D:D_D:UCR_A (death is announcement, not a
## report class); interface.txt :1099 D_REPORTS bind. Zero retention/flood/trim/
## evict/survivor/unread tokens in genuine announcements/interface/d_init text
## (flood only FLOODGATE building binds): no classic trimming rule, survivor set,
## unread fate, eviction signal, dedup key or death retrievability evidenced.
## Interim rules below candidate/project-chosen/non-classic, PARTIAL naming
## VRF-13.10-retention-flood, VRF-13.10-report-identity-flood,
## VRF-13.10-eviction-signal, VERIFY-107-01-F18-13-10-retention-flood.
const Retention = preload("res://scripts/report_retention.gd")
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-107-01-F18-13-10-retention-flood"
const GENUINE := {"token_count_339": true, "ucr_header": true, "ucr_a_header": true, "citizen_death_ucr_a": true, "pet_death_ucr_a": true, "reports_bind": true, "trimming_rule_evidenced": false, "survivor_set_evidenced": false, "unread_fate_evidenced": false, "eviction_signal_evidenced": false, "dedup_key_evidenced": false, "death_retrievability_evidenced": false, "shared_pool_evidenced": false}
## Interim tuple: per-surface pools (UCR report rows trim here; D_D announcement
## log trims under its owner, shared pool unevidenced); oldest-first by
## (tick, seq) within 13.8 scope key via Retention.trim; duplicate-label rows
## distinct by stable report ID + per-row subject ID, no coalescing on reports
## surface (xN is announcement-log behaviour); unique-subject gets no priority
## interim (faithful-loss candidate: first death may be lost first, hazard
## printed, never silently pinned); evicted unread leave counted trace only,
## unread indicator counts survivors only; eviction signal interim head marker
## with evicted total + unread split, persists save/load; dangling citation
## renders evicted form, never a live/different report; death retrievability
## interim: retrievable while its UCR_A host report survives, lost after
## eviction (legends route cited, not claimed).
const RULE := {"pool": "per-surface interim; shared pool unevidenced", "order": "oldest-first (tick, seq) within scope, 13.8 constants unchanged", "identity": "stable report ID + per-row subject ID; duplicate labels distinct, no coalescing", "unique_priority": "none interim; first-death loss faithful candidate hazard", "unread": "survivors keep flags; evicted unread counted trace; indicator survivors only", "signal": "interim head marker evicted total + unread split, persists", "citation": "evicted form interim, never live/different report", "death": "retrievable via surviving UCR_A host interim, lost after eviction interim"}
static func flood(reports: Array, cap: int = 220) -> Dictionary:
	var survivors: Array = Retention.trim(reports, cap)
	var surv_ids := {}
	for r in survivors: surv_ids[int(r.get("id", -1))] = true
	var evicted: Array = []
	var evicted_unread := 0
	for r in reports:
		if not surv_ids.has(int(r.get("id", -1))):
			evicted.append(r)
			if bool(r.get("unread", false)): evicted_unread += 1
	var survivor_ids: Array = []
	var unread_survivors := 0
	for r in survivors:
		survivor_ids.append(int(r.get("id", -1)))
		if bool(r.get("unread", false)): unread_survivors += 1
	var evicted_ids: Array = []
	for r in evicted: evicted_ids.append(int(r.get("id", -1)))
	return {"ok": true, "survivors": survivors, "survivor_ids": survivor_ids, "evicted_ids": evicted_ids, "evicted_count": evicted.size(), "evicted_unread": evicted_unread, "unread_indicator": unread_survivors, "signal": signal_text(evicted.size(), evicted_unread), "label": LABEL, "verify": VERIFY}
static func signal_text(evicted_count: int, evicted_unread: int) -> String:
	if evicted_count <= 0: return ""
	return "(%d earlier reports lost, %d unread) interim" % [evicted_count, evicted_unread]
static func citation(report_id: int, result: Dictionary) -> Dictionary:
	if result.get("survivor_ids", []).has(report_id):
		return {"ok": true, "form": "live", "report_id": report_id, "label": LABEL, "verify": VERIFY}
	if result.get("evicted_ids", []).has(report_id):
		return {"ok": true, "form": "evicted interim", "report_id": report_id, "renders_as_live": false, "label": LABEL, "verify": VERIFY}
	return {"ok": false, "label": LABEL, "verify": VERIFY}
static func death_retrievability(host_report_id: int, result: Dictionary) -> Dictionary:
	# CITIZEN_DEATH/PET_DEATH are UCR_A: append to active report, create none.
	if host_report_id < 0:
		return {"ok": true, "ruling": "no host report created interim", "retrievable": false, "label": LABEL, "verify": VERIFY}
	if result.get("survivor_ids", []).has(host_report_id):
		return {"ok": true, "ruling": "retrievable via surviving host interim", "retrievable": true, "label": LABEL, "verify": VERIFY}
	return {"ok": true, "ruling": "lost after eviction interim; faithful hazard candidate", "retrievable": false, "label": LABEL, "verify": VERIFY}
static func persist(result: Dictionary) -> Dictionary:
	return {"survivor_ids": result.get("survivor_ids", []).duplicate(), "evicted_ids": result.get("evicted_ids", []).duplicate(), "evicted_count": int(result.get("evicted_count", 0)), "evicted_unread": int(result.get("evicted_unread", 0)), "unread_indicator": int(result.get("unread_indicator", 0)), "signal": String(result.get("signal", "")), "label": LABEL, "verify": VERIFY}
static func restore(saved: Dictionary, reports: Array) -> Dictionary:
	# Reload never resurrects trimmed reports or re-marks read ones unread:
	# survivor set is exactly the saved IDs still present, flags from reports.
	var want := {}
	for i in saved.get("survivor_ids", []): want[int(i)] = true
	var survivors: Array = []
	for r in reports:
		if want.has(int(r.get("id", -1))): survivors.append(r)
	var unread := 0
	for r in survivors:
		if bool(r.get("unread", false)): unread += 1
	return {"ok": true, "survivors": survivors, "survivor_ids": saved.get("survivor_ids", []).duplicate(), "evicted_ids": saved.get("evicted_ids", []).duplicate(), "evicted_count": int(saved.get("evicted_count", 0)), "evicted_unread": int(saved.get("evicted_unread", 0)), "unread_indicator": unread, "signal": String(saved.get("signal", "")), "resurrected": false, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"rules": RULE.size(), "genuine_pins": 6, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
