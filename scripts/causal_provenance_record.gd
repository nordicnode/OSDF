class_name CausalProvenanceRecord
extends RefCounted

## Prompt 1.6 sole owner: core causal provenance record -
## direct, indirect/ordered, environmental, intervening-agent,
## counterfactual and explicit no-cause forms. Host Prompt 1.5
## cited, not restated; neighbours 1.4, 20.19 and 70.36 cited,
## not re-audited. Causality records use the single template
## owned by Prompt 70.37 (a-N36), cited, never redefined; not
## landed, so rows are labelled interim and report PARTIAL
## naming 70.37. Registers 140.22/444.19 cited by label only.
## VERIFY-42.15-1-6-causality carried un-baked: no classic
## causal form, chain cutoff, credit/blame recipient, liability
## or attribution persistence/decay rule is claimed; genuine
## init/interface text names no credit/blame rule (checked
## 2026-12-19), so every ruling below is interim,
## project-chosen and non-classic while that row is open.
##
## Rulings (interim, hazards REPAIRED, labelled non-classic):
## every effect receives exactly one rowed causal form; a blank
## or missing cause is refused at record time, never filled by
## guesswork later. Explicit no-cause is a positive record,
## distinguishable in every consumer from missing/unrecorded
## data (unknown id). Chain length counts agents; the interim
## cutoff is 4 agents - causes beyond it are beyond-cutoff
## context only, never credit/blame/liability recipients.
## Intervening agents share attribution equally with direct and
## ordering agents (multi-cause split sums to exactly 1);
## environmental effects name the environmental cause and give
## no agent credit, blame or liability (owner-blamed
## environmental harm is repaired, not preserved);
## counterfactual effects credit the preventer for what was
## prevented and assign no blame. Last-toucher-only credit is
## repaired, not preserved. Correction supersedes by a named
## successor, preserving that an earlier attribution stood.
## Decay retires recipients but never drops the record or a
## no-cause marking; immortal attribution is repaired.
## Save/load/retire/mode transfer preserve the record as-of
## the saved moment: no chain extension, no revived decayed
## blame, no dropped no-cause marking. Identical causal shapes
## attribute identically in combat, industry, justice and
## legends because attribution is a pure function of shape.

const TEMPLATE_OWNER := "Prompt 70.37"
const VERIFY_ROW := "VERIFY-42.15-1-6-causality"
const LABEL := "interim project-chosen non-classic"
const EFFECT_CLASSES := ["combat", "industry", "justice", "legends", "health", "construction"]
const FORMS := ["direct", "indirect_ordered", "environmental", "multi_agent", "counterfactual", "explicit_no_cause"]
const CHAIN_LENGTHS := [0, 1, 2, 3, 4, 5]
const CUTOFF := 4  # interim agents; beyond = context only


static func _impossible(form: String, chain: int) -> bool:
	match form:
		"direct":
			return chain != 1
		"indirect_ordered":
			return chain != 2
		"environmental":
			return chain != 0
		"multi_agent":
			return chain < 3
		"counterfactual":
			return chain < 1
		"explicit_no_cause":
			return chain != 0
	return true


static func census() -> Array:
	var rows := []
	for cls in EFFECT_CLASSES:
		for form in FORMS:
			for chain in CHAIN_LENGTHS:
				var impossible := _impossible(form, chain)
				rows.append({
					"effect_class": cls, "causal_form": form,
					"chain_length": chain, "chain_cutoff": CUTOFF,
					"impossible": impossible,
					"direct_cause": _direct(form),
					"indirect_cause": _indirect(form),
					"environmental_cause": _environmental(form),
					"intervening_agents": _intervening(form),
					"chain_break_rule": _break_rule(form, chain),
					"counterfactual_form": _counterfactual(form),
					"no_cause_marking": _no_cause(form),
					"credit_recipients": _recipients(form, "credit"),
					"blame_recipients": _recipients(form, "blame"),
					"liability_recipients": _recipients(form, "liability"),
					"split_rule": _split(form),
					"persistence_decay": "persists until explicit decay; decay retires recipients, record and no-cause marking retained; correction by named supersession",
					"save_load_retire_mode": "preserved as-of saved moment; no chain extension, no revived decayed blame, no dropped no-cause marking",
					"visible_surface": "none: impossible combination" if impossible else _surface(form),
					"verify_row": VERIFY_ROW, "template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


static func _direct(form: String) -> String:
	match form:
		"direct", "indirect_ordered", "multi_agent":
			return "named direct actor required"
		"counterfactual":
			return "named preventer required"
		"environmental":
			return "none: no direct actor, stated in words"
		"explicit_no_cause":
			return "none: explicit no-cause, stated in words"
	return ""


static func _indirect(form: String) -> String:
	match form:
		"indirect_ordered":
			return "named ordering agent required"
		"multi_agent":
			return "ordering/builder/handler named where present, else none stated"
	return "none: no indirect cause, stated in words"


static func _environmental(form: String) -> String:
	if form == "environmental":
		return "named environmental cause required, no agent"
	return "none: no environmental cause, stated in words"


static func _intervening(form: String) -> String:
	if form == "multi_agent":
		return "each intervening agent named in order"
	return "none: no intervening agents, stated in words"


static func _break_rule(form: String, chain: int) -> String:
	if chain > CUTOFF:
		return "beyond cutoff: context only, never a recipient"
	match form:
		"multi_agent":
			return "intervening agents share attribution equally"
		"indirect_ordered":
			return "ordering agent shares with direct actor; neither breaks the chain"
		"environmental", "explicit_no_cause":
			return "no agent chain to break"
	return "attribution passes to the named actor"


static func _counterfactual(form: String) -> String:
	if form == "counterfactual":
		return "credited for the named prevented effect; no blame assigned"
	return "none: not counterfactual, stated in words"


static func _no_cause(form: String) -> String:
	if form == "explicit_no_cause":
		return "explicit no-cause positive record, distinct from missing data"
	return "not no-cause: cause recorded, never blank"


static func _recipients(form: String, kind: String) -> String:
	match form:
		"environmental", "explicit_no_cause":
			return "none: no " + kind + " recipient, stated in words"
		"counterfactual":
			return "preventer" if kind == "credit" else "none: no " + kind + " for prevented effect, stated in words"
		"indirect_ordered":
			return "direct actor and ordering agent, shared"
		"multi_agent":
			return "direct, ordering and intervening agents within cutoff, shared"
	return "direct actor"


static func _split(form: String) -> String:
	match form:
		"environmental", "explicit_no_cause":
			return "no split: no recipients"
		"direct", "counterfactual":
			return "whole attribution to the single named actor"
	return "equal shares over recipients within cutoff, summing to exactly 1"


static func _surface(form: String) -> String:
	match form:
		"explicit_no_cause":
			return "shown as explicit no-cause, never as unknown/missing"
		"environmental":
			return "environmental cause shown; no agent blamed"
	return "causal form and recipients shown as recorded; interim never presented as classic"


# --- enforcing registry (instance state) ---

var _records := {}  # effect_id -> record Dictionary


static func _agents_of(rec: Dictionary) -> Array:
	var agents := []
	if int(rec.get("direct", -1)) >= 0:
		agents.append(int(rec["direct"]))
	if int(rec.get("indirect", -1)) >= 0:
		agents.append(int(rec["indirect"]))
	for a in rec.get("intervening", []):
		agents.append(int(a))
	return agents


static func attribute(rec: Dictionary) -> Dictionary:
	## Pure function of causal shape: identical shapes attribute
	## identically in every consumer.
	var form: String = rec.get("form", "")
	var agents := _agents_of(rec)
	var within: Array = agents.slice(0, CUTOFF)
	var beyond: Array = agents.slice(CUTOFF)
	var credit := {}
	var blame := {}
	var liability := {}
	if form in ["direct", "indirect_ordered", "multi_agent"] and not within.is_empty():
		var share := 1.0 / float(within.size())
		for a in within:
			credit[a] = share
			blame[a] = share
			liability[a] = share
	elif form == "counterfactual" and not within.is_empty():
		credit[within[0]] = 1.0
	return {"credit": credit, "blame": blame, "liability": liability,
		"beyond_cutoff_context": beyond}


func record_effect(effect_id: int, cls: String, form: String,
		direct: int = -1, indirect: int = -1,
		environmental: String = "", intervening: Array = [],
		prevented: String = "") -> Dictionary:
	if cls not in EFFECT_CLASSES:
		return {"error": "unknown effect class: " + cls}
	if form not in FORMS:
		return {"error": "no causal form: blank/missing cause refused, never guessed"}
	if _records.has(effect_id):
		return {"error": "effect already recorded; use correction supersession"}
	var rec := {"effect_class": cls, "form": form, "direct": direct,
		"indirect": indirect, "environmental": environmental,
		"intervening": intervening.duplicate(), "prevented": prevented,
		"decayed": false, "superseded_by": "", "history": []}
	var err := _validate(rec)
	if err != "":
		return {"error": err}
	rec["attribution"] = attribute(rec)
	_records[effect_id] = rec
	return {"ok": true, "record": rec.duplicate(true)}


static func _validate(rec: Dictionary) -> String:
	var form: String = rec["form"]
	var agents := _agents_of(rec)
	if _impossible(form, agents.size()):
		return "chain length %d impossible for form %s" % [agents.size(), form]
	match form:
		"environmental":
			if str(rec["environmental"]) == "":
				return "environmental form requires a named environmental cause"
		"counterfactual":
			if str(rec["prevented"]) == "":
				return "counterfactual form requires the named prevented effect"
		"explicit_no_cause":
			if str(rec["environmental"]) != "" or str(rec["prevented"]) != "":
				return "explicit no-cause carries no cause fields"
	return ""


func query(effect_id: int) -> Dictionary:
	if not _records.has(effect_id):
		return {"found": false, "marking": "missing_data",
			"reason": "unrecorded effect; distinct from explicit no-cause"}
	var rec: Dictionary = _records[effect_id]
	return {"found": true,
		"marking": "explicit_no_cause" if rec["form"] == "explicit_no_cause" else "caused",
		"record": rec.duplicate(true)}


func correct(effect_id: int, successor_form: String, direct: int = -1,
		indirect: int = -1, environmental: String = "",
		intervening: Array = [], prevented: String = "") -> Dictionary:
	if not _records.has(effect_id):
		return {"error": "cannot correct missing data; record the effect first"}
	var old: Dictionary = _records[effect_id]
	var rec := {"effect_class": old["effect_class"], "form": successor_form,
		"direct": direct, "indirect": indirect,
		"environmental": environmental, "intervening": intervening.duplicate(),
		"prevented": prevented, "decayed": false, "superseded_by": "",
		"history": old["history"] + [{"form": old["form"],
			"attribution": old["attribution"], "decayed": old["decayed"]}]}
	var err := _validate(rec)
	if err != "":
		return {"error": err}
	rec["attribution"] = attribute(rec)
	_records[effect_id] = rec
	return {"ok": true, "record": rec.duplicate(true)}


func decay(effect_id: int) -> Dictionary:
	if not _records.has(effect_id):
		return {"error": "cannot decay missing data"}
	var rec: Dictionary = _records[effect_id]
	if rec["decayed"]:
		return {"error": "already decayed; decay is not repeated"}
	rec["decayed"] = true
	rec["attribution"] = {"credit": {}, "blame": {}, "liability": {},
		"beyond_cutoff_context": rec["attribution"]["beyond_cutoff_context"]}
	return {"ok": true, "marking": "explicit_no_cause" if rec["form"] == "explicit_no_cause" else "caused"}


func snapshot() -> Dictionary:
	return {"records": _records.duplicate(true)}


func restore(snap: Dictionary) -> Dictionary:
	if not snap.has("records"):
		return {"error": "malformed provenance snapshot"}
	for id in snap["records"]:
		var rec: Dictionary = snap["records"][id]
		if rec.get("effect_class", "") not in EFFECT_CLASSES \
				or rec.get("form", "") not in FORMS:
			return {"error": "forged causal form refused"}
		if _validate(rec) != "":
			return {"error": "forged provenance record refused: " + _validate(rec)}
		# Attribution must be the pure function of shape (or decayed
		# empty); a forged recipient beyond cutoff is refused.
		var expect: Dictionary = attribute(rec)
		if rec.get("decayed", false):
			expect = {"credit": {}, "blame": {}, "liability": {},
				"beyond_cutoff_context": expect["beyond_cutoff_context"]}
		if rec.get("attribution", {}) != expect:
			return {"error": "forged attribution refused; recipients are shape-derived"}
	_records = snap["records"].duplicate(true)
	return {"ok": true}
