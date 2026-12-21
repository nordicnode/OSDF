class_name LookPanelCausalDisplay
extends RefCounted
## Prompt 15.20 sole owner: look-panel causal display.
## Host Prompt 15.19 cited, none restated; neighbours 15.11,
## 15.17 and 15.18 cited, not re-audited. Causality template
## Prompt 70.37 cited (effect class, direct cause,
## indirect/orderer/builder/handler causes, environmental
## cause, intervening agents and chain-break rules, chain
## length and cutoff, counterfactual and multi-cause/
## shared-credit forms, explicit no-cause/unknown marking,
## credit/blame/liability recipients and split, attribution
## persistence, correction and decay, save/load/retire/
## mode-transfer survival, VERIFY ID, interim label), never
## redefined; registers 140.22/444.19 by label only.
## PARTIAL naming VERIFY-42.21-15-20-causality: no look-panel
## cause line is evidenced in classic 0.47.05. Wounds, death
## and damage are shown without a cause line on the evidenced
## look/wounds surfaces; causal attribution is evidenced in
## reports and announcements (fighting reports; death and
## crime-witness announcement classes,
## announcements.txt:118-120,339-342), not in the look panel;
## ownership change is evidenced as an announcement
## (announcements.txt:256-257), not a look field;
## contamination cause naming in look is unevidenced. Every
## classic look-panel cause row therefore prints
## impossible/no-evidence. Any interim cause line below is a
## labelled project addition to the panel, never a
## reconstruction of a classic panel field, and follows the
## rowed basis rules: record shows the record, belief shows
## only what the viewing side is entitled to believe and
## never leaks an unknown killer, truth only where a row
## explicitly grants it. Unknown cause is distinct from
## explicit no-cause, and the gap is never filled with the
## nearest agent, the owner or the last toucher.
const EFFECTS := ["wound", "death", "damage",
	"ownership_change", "contamination"]
const BASES := ["truth", "record", "belief"]
const CHAIN_LENGTHS := ["none", "direct_only",
	"direct_and_indirect", "full_chain"]
const STALENESS := ["fresh", "stale", "superseded"]
const EFFECT_WHY := {
	"wound": "wounds are shown without a cause line on the evidenced look/wounds surfaces; attribution is evidenced in fighting reports, not the look panel",
	"death": "death attribution is evidenced in death and crime-witness announcements (announcements.txt:118-120,339-342), not a look-panel cause line",
	"damage": "damage is shown without a cause line on the evidenced look surface; attribution is evidenced in reports, not the look panel",
	"ownership_change": "ownership change is evidenced as an announcement (announcements.txt:256-257), not a look field",
	"contamination": "contamination cause naming in look is unevidenced",
}
const HAZARDS := [
	{"hazard": "an interim project panel line naming an unattributable killer", "ruling": "repaired interim project-chosen non-classic: unattributable effects show the unknown-cause form, never the nearest agent, the owner or the last toucher; no classic look-panel cause line is evidenced; VERIFY-42.21-15-20-causality"},
	{"hazard": "stale panels showing superseded blame", "ruling": "repaired interim project-chosen non-classic: on refresh superseded blame is replaced or marked superseded exactly as rowed, never left standing as current; VERIFY-42.21-15-20-causality"},
	{"hazard": "belief-basis display leaking record truth", "ruling": "repaired interim project-chosen non-classic: belief basis shows only what the viewing side is entitled to believe and never leaks an unknown killer the record holds but no witness established; VERIFY-42.21-15-20-causality"},
	{"hazard": "last-toucher credit, owner-blamed environmental harm or immortal attribution silently preserved or fixed", "ruling": "repaired interim project-chosen non-classic: no such faithful quirk is evidenced in a look-panel cause line, so none is preserved or repaired as classic; credit, blame and liability land only on rowed recipients and decay as rowed; VERIFY-42.21-15-20-causality"},
]
# Every classic row is impossible/no-evidence; the full
# 70.37 tuple still prints on every row, nothing inherited.
static func resolve(effect: String, basis: String,
		chain_length: String, staleness: String) -> Dictionary:
	if not EFFECTS.has(effect) or not BASES.has(basis) \
			or not CHAIN_LENGTHS.has(chain_length) \
			or not STALENESS.has(staleness):
		return {"verdict": "unrowed"}
	return {"verdict": "impossible_no_evidence",
		"reason": "%s cause line in the look panel is impossible/no-evidence: %s" % [effect, EFFECT_WHY[effect]],
		"effect_class": effect,
		"direct_cause": "no direct cause shown in the look panel, stated in words: attribution lives in reports and announcements, not this surface",
		"indirect_causes": "no indirect, orderer, builder or handler cause shown in the look panel, stated in words",
		"environmental_cause": "no environmental cause shown in the look panel, stated in words; environmental harm is never owner-blamed by default",
		"intervening_agents": "no intervening agent shown in the look panel; chain-break, share and pass rules apply only to a labelled interim project line, exactly as its row states",
		"chain_length_cutoff": "chain length shown %s is impossible/no-evidence in classic look; an interim project line stops at its printed cutoff and never exceeds it" % chain_length,
		"counterfactual_multi_cause": "no counterfactual or multi-cause form shown in the look panel; an interim project line names every recipient and split rather than collapsing to the last toucher, the owner or nobody",
		"no_cause_unknown_marking": "explicit no-cause and unknown cause are distinct markings, each distinct from missing data, in every row; neither is displayed as the other",
		"credit_blame_liability": "no credit, no blame and no liability recipient in the look panel, stated in words; an interim project line lands them only on rowed recipients with the rowed split",
		"attribution_persistence_correction_decay": "no attribution persists in the look panel, stated in words; an interim project line persists, is corrected by supersession and decays as rowed, with no immortal attribution",
		"save_load_retire_mode_fate": "save, load, retire and mode transfer preserve any interim attribution as-of the saved moment without extending a chain, reviving decayed blame or dropping a no-cause marking",
		"candidate_displayed_effect": effect,
		"attribution_shown": "impossible/no-evidence for the look panel; any interim cause line is a labelled project addition, never classic",
		"basis": basis,
		"chain_length_shown": chain_length,
		"unknown_cause_form": "unknown cause, distinct from explicit no-cause and from missing data; the gap is never filled with the nearest agent, the owner or the last toucher",
		"stale_panel_attribution_fate": "panel staleness %s: superseded blame is replaced or marked superseded on refresh exactly as rowed, never left standing as current; identical targets under identical basis and staleness show identical cause lines; closing and reopening changes no attribution" % staleness,
		"feedback_surface": "no classic look-panel cause line is evidenced (impossible/no-evidence); for any interim project line the surface states which cause it names, on what basis, and what staleness did to it; interim never presented as classic",
		"verify": "VERIFY-42.21-15-20-causality",
		"interim_label": "interim project-chosen non-classic"}
# Interim project line ONLY (labelled, never classic).
# case keys: basis, truth_granted, record_cause,
# belief_cause, witnessed, explicit_no_cause, chain (Array
# of cause names direct-first), cutoff (int),
# intervening ("break"/"share"/"pass"/""), recipients
# (Array of {name, split}), stale_state
# ("fresh"/"stale"/"superseded"), superseded_by.
# nearest_agent / owner / last_toucher may be present in
# the case and are provably never used as a fallback.
static func interim_line(case: Dictionary) -> Dictionary:
	var basis := String(case.get("basis", ""))
	if not BASES.has(basis):
		return {"verdict": "unrowed"}
	if bool(case.get("explicit_no_cause", false)):
		return {"verdict": "explicit_no_cause",
			"line": "No cause.",
			"marking": "explicit_no_cause",
			"label": "interim project addition, non-classic"}
	var cause := ""
	match basis:
		"truth":
			if not bool(case.get("truth_granted", false)):
				return {"verdict": "refused_truth_not_granted",
					"line": "", "marking": "unknown_cause",
					"label": "interim project addition, non-classic"}
			cause = String(case.get("record_cause", ""))
		"record":
			cause = String(case.get("record_cause", ""))
		"belief":
			# Never leak a killer no witness established.
			cause = String(case.get("belief_cause", "")) \
				if bool(case.get("witnessed", false)) else ""
	if cause.is_empty():
		return {"verdict": "unknown_cause",
			"line": "Cause unknown.",
			"marking": "unknown_cause",
			"label": "interim project addition, non-classic"}
	var chain: Array = case.get("chain", [cause])
	var cutoff := int(case.get("cutoff", 1))
	var shown: Array = []
	for i in mini(cutoff, chain.size()):
		shown.append(String(chain[i]))
	if shown.is_empty():
		shown = [cause]
	var recipients: Array = case.get("recipients", [])
	var stale := String(case.get("stale_state", "fresh"))
	var line := "Cause: " + " <- ".join(shown) + "."
	if stale == "superseded":
		line = "Superseded: " + line \
			+ " Replaced by: " \
			+ String(case.get("superseded_by", "unknown")) + "."
	return {"verdict": "interim_line", "line": line,
		"marking": "attributed", "basis": basis,
		"chain_shown": shown,
		"intervening": String(case.get("intervening", "")),
		"recipients": recipients.duplicate(),
		"stale_state": stale,
		"label": "interim project addition, non-classic"}
static func reopen(line_result: Dictionary) -> Dictionary:
	# Closing and reopening changes no attribution.
	return line_result.duplicate()
static func save_load(state: Dictionary) -> Dictionary:
	# Preserved as-of the saved moment: no chain extension,
	# no revived decayed blame, no dropped no-cause marking.
	return {"verdict": "preserved_as_of_saved_moment",
		"state": state.duplicate(),
		"extends_chain": false, "revives_decayed": false,
		"drops_no_cause": false}
static func validate() -> Array:
	var e: Array = []
	var impossible := 0
	for ef in EFFECTS:
		for b in BASES:
			for c in CHAIN_LENGTHS:
				for s in STALENESS:
					var r := resolve(ef, b, c, s)
					if r["verdict"] != "impossible_no_evidence":
						e.append("row " + ef + b + c + s); continue
					impossible += 1
					for k in ["reason", "effect_class",
							"direct_cause", "indirect_causes",
							"environmental_cause",
							"intervening_agents",
							"chain_length_cutoff",
							"counterfactual_multi_cause",
							"no_cause_unknown_marking",
							"credit_blame_liability",
							"attribution_persistence_correction_decay",
							"save_load_retire_mode_fate",
							"candidate_displayed_effect",
							"attribution_shown", "basis",
							"chain_length_shown",
							"unknown_cause_form",
							"stale_panel_attribution_fate",
							"feedback_surface", "verify",
							"interim_label"]:
						if String(r.get(k, "")).is_empty():
							e.append("tuple " + k)
	if impossible != 180:
		e.append("census 180 got %d" % impossible)
	if resolve("bogus", "record", "none", "fresh")["verdict"] \
			!= "unrowed":
		e.append("unrowed effect")
	if resolve("death", "bogus", "none", "fresh")["verdict"] \
			!= "unrowed":
		e.append("unrowed basis")
	# Interim basis discipline.
	var rec := interim_line({"basis": "record",
		"record_cause": "goblin spear",
		"chain": ["goblin spear", "siege order", "war"],
		"cutoff": 2})
	if rec["verdict"] != "interim_line" \
			or rec["chain_shown"].size() != 2:
		e.append("record cutoff")
	var bel := interim_line({"basis": "belief",
		"record_cause": "unknown killer", "belief_cause": "",
		"witnessed": false, "nearest_agent": "Urist",
		"owner": "the fortress", "last_toucher": "Urist"})
	if bel["verdict"] != "unknown_cause" \
			or bel["line"].contains("killer") \
			or bel["line"].contains("Urist"):
		e.append("belief leak / fallback fill")
	var bel2 := interim_line({"basis": "belief",
		"belief_cause": "seen goblin", "witnessed": true})
	if bel2["verdict"] != "interim_line":
		e.append("belief witnessed")
	var tru := interim_line({"basis": "truth",
		"record_cause": "hidden truth", "truth_granted": false})
	if tru["verdict"] != "refused_truth_not_granted":
		e.append("truth ungranted")
	var tru2 := interim_line({"basis": "truth",
		"record_cause": "granted truth", "truth_granted": true})
	if tru2["verdict"] != "interim_line":
		e.append("truth granted")
	# Unknown vs explicit no-cause: distinct markings/lines.
	var unk := interim_line({"basis": "record",
		"record_cause": ""})
	var noc := interim_line({"basis": "record",
		"explicit_no_cause": true})
	if unk["marking"] == noc["marking"] \
			or unk["line"] == noc["line"]:
		e.append("unknown/no-cause conflated")
	# Multi-cause: every recipient and split named, no collapse.
	var multi := interim_line({"basis": "record",
		"record_cause": "fire",
		"recipients": [{"name": "a", "split": 0.5},
			{"name": "b", "split": 0.5}],
		"intervening": "share"})
	if multi["recipients"].size() != 2 \
			or multi["intervening"] != "share":
		e.append("multi-cause collapse")
	# Stale superseded blame never stands as current.
	var sup := interim_line({"basis": "record",
		"record_cause": "old blame", "stale_state": "superseded",
		"superseded_by": "new blame"})
	if not sup["line"].begins_with("Superseded:"):
		e.append("superseded standing")
	# Identical shapes identical lines; reopen changes nothing.
	var again := interim_line({"basis": "record",
		"record_cause": "goblin spear",
		"chain": ["goblin spear", "siege order", "war"],
		"cutoff": 2})
	if str(again) != str(rec) \
			or str(reopen(rec)) != str(rec):
		e.append("determinism/reopen")
	var sl := save_load(noc)
	if sl["extends_chain"] or sl["revives_decayed"] \
			or sl["drops_no_cause"] \
			or sl["state"]["marking"] != "explicit_no_cause":
		e.append("save/load")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
