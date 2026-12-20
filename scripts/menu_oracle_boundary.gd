extends RefCounted
## Prompt 8.17 sole owner: menu oracle boundary — availability, greying,
## order and counts computed from player knowledge or live truth.
## Host Prompt 8 cited, never restated; neighbours 11.11/27.15 cited.
## Template 70.34 cited, never redefined (70.34 not landed);
## registers 140.20/444.17 by label only. No live consumers rewired.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY_ROWS := ["VERIFY-40.19-8-17-knowledge"]
const GENUINE := {
	"main_menu_unavailable_dark_grey": true,
	"start_playing_absent_without_world": true,
	"stocks_counts_exact_for_known_items": true,
	"menu_source_per_entry_evidenced": false,
	"greying_reason_wording_evidenced": false,
}
const ENTRIES := ["build_material", "workshop_job", "stock_count",
	"noble_position", "unit_list", "trade_goods", "military_squad",
	"designation"]
const CHANGES := ["undiscovered_material", "undiscovered_creature",
	"undiscovered_noble", "undiscovered_event", "hidden_stock_change"]

static func census() -> Array:
	var rows := []
	for e in ENTRIES:
		for c in CHANGES:
			rows.append(table_row(e, c))
	return rows

static func table_row(entry: String, change: String) -> Dictionary:
	if entry not in ENTRIES or change not in CHANGES:
		return {"ok": false, "reason": "unknown entry or change"}
	return {
		"ok": true, "entry": entry, "change": change,
		"tuple": "70.34 subject/host/knower-set/per-knower-state/" +
			"learning-channel/discovery-moment/display-action-ceiling/" +
			"leakage-verdict/propagation/persistence-decay-forgetting/" +
			"correction/stale-false-belief/save-load-mode-fate/" +
			"VERIFY/label cited not landed; registers 140.20/444.17 " +
			"by label only",
		"source": "player-known entitled set alone, interim; no entry " +
			"class rowed live-truth, so no faithful leak is assigned " +
			"and none may be introduced without a row change",
		"inference_bound": "zero: hidden change moves no appearance, " +
			"greying, order or count; menu diff across a hidden " +
			"change is empty",
		"timing": "entry appears, greys, reorders or recounts only " +
			"at its discovery or report moment, never at the hidden " +
			"change itself, interim",
		"count_precision": "exact over entitled items only; " +
			"undiscovered items contribute nothing, interim",
		"greying_reason": "never names an undiscovered cause; " +
			"generic unavailable presentation only, interim",
		"consistency": "same fact on two surfaces uses this same " +
			"source row; surfaces cannot disagree in a way that " +
			"reveals a truth-fed surface; identical entitled " +
			"knowledge presents identical surfaces",
		"belief": "stale or false belief persists until its rowed " +
			"correction channel (discovery or report) fires; no " +
			"silent correction from live truth",
		"feedback": "discovery visibly unlocks at the discovery " +
			"moment; no leak label needed as no leak is assigned; " +
			"interim rule never presented as classic",
		"hazards": "repaired-interim: menu change betraying " +
			"undiscovered state, inconsistent cross-surface " +
			"computation, and greying reason naming an undiscovered " +
			"cause are all repaired, labelled interim",
		"label": LABEL, "verify": VERIFY_ROWS,
	}

## Pure surface computation. entitled/truth: {entry_id: {available:bool,
## count:int, order:int}}. Returns the entitled view only; truth is
## accepted to prove it is ignored, never read into the result.
static func surface(entitled: Dictionary, _truth: Dictionary) -> Dictionary:
	var out := {}
	for id in entitled:
		var e: Dictionary = entitled[id]
		out[id] = {"available": bool(e.get("available", false)),
			"count": int(e.get("count", 0)),
			"order": int(e.get("order", 0)),
			"greyed": not bool(e.get("available", false)),
			"reason": "" if bool(e.get("available", false))
				else "unavailable"}
	return {"ok": true, "surface": out}
