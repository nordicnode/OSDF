extends RefCounted
## Prompt 11.11 sole owner: chrome indicator sources — population,
## wealth and alert displays computed from knowledge or truth.
## Host Prompt 11 cited, never restated; neighbours 8.17/19.37 cited.
## Template 70.34 cited, never redefined (70.34 not landed);
## registers 140.20/444.17 by label only. No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-40.22-11-11-knowledge"]
const GENUINE := {
	"pop_wealth_date_on_status_not_chrome": true,
	"wealth_withheld_without_appraisal_broker": true,
	"food_stores_rounded_with_question_mark": true,
	"population_exact_integer_on_status": true,
	"pause_alert_idler_chrome_top": true,
	"unwitnessed_movement_evidenced": false,
	"update_timing_evidenced": false,
	"announcement_consistency_evidenced": false,
}
## Genuine pins: capture 11 fortress screen shows "*PAUSED* SIEGE",
## "Idlers: 17", z-level, no population/wealth/date; capture 45
## Status shows date, "Created Wealth: / You need a broker with the
## appraisal skill.", "Food Stores: 1000? ...", "Population: 26".
## Whether figures move on unwitnessed events is unevidenced.
const INDICATORS := ["population", "created_wealth", "food_stores",
	"date", "alert_state", "idler_count"]
const CHANGES := ["unwitnessed_arrival", "unwitnessed_death",
	"unwitnessed_birth", "hidden_wealth_change"]
const SURFACE := {
	"population": "status screen, exact integer, interim entitled",
	"created_wealth": "status screen, withheld without broker " \
		+ "with appraisal skill (genuine), interim entitled",
	"food_stores": "status screen, rounded with '?' (genuine), " \
		+ "interim entitled bound",
	"date": "status/announcement header, calendar, no hidden input",
	"alert_state": "fortress chrome top-left, interim entitled",
	"idler_count": "fortress chrome, interim entitled citizens",
}
## Interim ruling, labelled non-classic: every indicator is
## player-known, none is a faithful leak. An unwitnessed change
## moves nothing until its discovery/report/accounting moment;
## identical entitled knowledge presents identical surfaces, and
## chrome never contradicts the announcement record.
static func census() -> Array:
	var rows := []
	for ind in INDICATORS:
		for ch in CHANGES:
			rows.append(table_row(ind, ch))
	return rows

static func table_row(indicator: String, change: String) -> Dictionary:
	if indicator not in INDICATORS or change not in CHANGES:
		return {"ok": false, "reason": "unknown indicator or change"}
	var impossible := indicator == "date" \
		or (indicator == "created_wealth" \
			and change != "hidden_wealth_change") \
		or (indicator == "food_stores" \
			and change != "hidden_wealth_change")
	return {
		"ok": true, "indicator": indicator, "change": change,
		"label": LABEL, "verify": VERIFY_ROWS[0],
		"tuple": "70.34 subject fact+host/knower set+per-knower " \
			+ "state/learning channel+discovery moment/display+action " \
			+ "ceiling/leakage verdict/propagation/persistence+decay+" \
			+ "forgetting/correction channel/save-load-mode fate/" \
			+ "VERIFY row+interim label",
		"source": "player-known, interim; no faithful leak rowed",
		"surface": SURFACE[indicator],
		"impossible": impossible,
		"response": "impossible combination, printed" if impossible \
			else "no movement until entitled discovery/report/" \
			+ "accounting moment, interim",
		"precision": "exact entitled integer" \
			if indicator in ["population", "idler_count"] \
			else "rounded '?' bound, never exact hidden count" \
			if indicator == "food_stores" \
			else "appraisal-gated, withheld form genuine" \
			if indicator == "created_wealth" \
			else "calendar/word form, no numeric inference",
		"announcement_consistency": "never contradicts the " \
			+ "announcement record, interim",
		"hazards": "repaired-interim: indicator moving for an " \
			+ "unwitnessed event, chrome disagreeing with " \
			+ "announcements, rounding permitting exact hidden counts",
		"host": "11 cited never restated; 8.17/19.37 cited",
	}

## Surface from entitled knowledge only. Truth is accepted and
## provably ignored; wealth needs appraisal entitlement.
static func surface(indicator: String, entitled: Dictionary,
		truth: Dictionary) -> Dictionary:
	if indicator not in INDICATORS:
		return {"ok": false, "reason": "unknown indicator"}
	match indicator:
		"population":
			return {"ok": true, "text": "Population: %d" \
				% int(entitled.get("population", 0))}
		"created_wealth":
			if not entitled.get("appraisal", false):
				return {"ok": true, "text": "Created Wealth: " \
					+ "You need a broker with the appraisal skill."}
			return {"ok": true, "text": "Created Wealth: %d" \
				% int(entitled.get("wealth", 0))}
		"food_stores":
			return {"ok": true, "text": "Food Stores: %d?" \
				% round_bound(int(entitled.get("food", 0)))}
		"date":
			return {"ok": true, "text": str(entitled.get("date", ""))}
		"alert_state":
			return {"ok": true, "text": str(entitled.get("alert", ""))}
		"idler_count":
			return {"ok": true, "text": "Idlers: %d" \
				% int(entitled.get("idlers", 0))}
	return {"ok": false, "reason": "unreachable"}

## Food rounding bound: nearest 10 below 100, 100 above, interim;
## the '?' form never sharpens to an exact hidden count.
static func round_bound(n: int) -> int:
	if n < 100:
		return int(round(float(n) / 10.0)) * 10
	return int(round(float(n) / 100.0)) * 100
