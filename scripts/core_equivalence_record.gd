extends RefCounted

## Prompt 1.13 sole owner: core equivalence record.
## Host Prompt 1.12 cited, restated none. Template owner
## Prompt 70.44 cited, never redefined; not landed, so
## rows are interim and report PARTIAL naming 70.44 and
## VERIFY-49.15-1-13-equivalence. Registers 140.29/444.26
## cited by label only. Genuine 0.47.05 init/interface
## text checked 2026-12-19 names no equivalence,
## fungibility, substitution, interchangeability or
## counts-as rule (the word equivalence occurs only as a
## language word in the raws), so no classic equivalence
## rule is claimed; every ruling below is interim,
## project-chosen and non-classic.
## Hazards repaired, labelled interim: near-equivalence
## is never silently promoted to exact equivalence,
## fungible units are never conflated with individual
## things, substitution is never accepted at no stated
## cost, and equivalence never persists after a breaking
## event or across a mode transition without a row.
## No quirk is silently preserved or fixed.

const VERIFY_ROW := "VERIFY-49.15-1-13-equivalence"
const TEMPLATE_OWNER := "70.44"
const LABEL := "interim project-chosen non-classic"
const SURFACES := ["entities", "items", "records_settings",
	"save_load", "mode_transitions",
	"transformation_transfer"]
const FORMS := ["equivalence_class_fungibility",
	"counts_as", "substitution_cost_loss",
	"near_vs_exact", "equivalence_breaking",
	"equivalence_persistence"]
const VARIANTS := ["exact", "fungible", "near_equivalent",
	"non_equivalent", "broken"]
const BREAKING_EVENTS := ["transformation", "transfer",
	"damage", "expiry", "context_change",
	"mode_transition"]
const PERSISTENCE_POINTS := ["save", "load", "retire",
	"transform", "transfer", "mode_transfer"]
# Impossible surface/form pairs at every variant,
# printed with reasons, never omitted or merged.
const IMPOSSIBLE := {
	"save_load/substitution_cost_loss":
		"save/load never substitutes one thing for another; it persists, re-derives or breaks rowed equivalence, so no substitution cost is incurred there",
	"mode_transitions/counts_as":
		"a mode transition itself mints no counts-as rule; the thing carries its rowed scope across or the equivalence breaks, never a new purpose equivalence by crossing",
}


static func census() -> Array:
	var rows: Array = []
	for surface in SURFACES:
		for form in FORMS:
			for variant in VARIANTS:
				var key := "%s/%s" % [surface, form]
				var impossible: bool = IMPOSSIBLE.has(key)
				rows.append({
					"surface": surface,
					"equivalence_form": form,
					"variant": variant,
					"impossible": impossible,
					"impossible_proof": String(IMPOSSIBLE.get(key,
						"reachable: surface, form and variant all named")),
					"thing_and_classes": "thing identity and equivalence classes named on " + surface + ", or no equivalence class recorded in words",
					"counts_as_rule": "counts-as rule with scope and purpose named, or no counts-as rule in words; X counts as Y only for the named use in the named context",
					"fungible_vs_individual": "fungible unit-for-unit with no identity loss, or individual thing never fungible merely for shared type, quality or value; boundary printed, or no fungibility distinction in words",
					"exact_vs_near": "exact equivalence with no differing fields, or near-equivalence naming its differing fields explicitly, or no near-equivalence differing fields in words",
					"substitution_terms": "substitution rule with per-substitution cost and loss stated together and refusal point named, or no substitution cost/loss in words",
					"symmetry_transitivity": "symmetry and transitivity of the relation stated per row citing round 44; one direction or an intermediate never extends to a further thing or purpose without its own row",
					"breaking_events": "equivalence-breaking events and their detection named, or no equivalence-breaking surface in words; broken equivalence distinct from persisting equivalence",
					"persistence": "equivalence outcome after save/load/retire/transform/transfer/mode-transfer stated per row, or no equivalence persistence in words",
					"non_unknown_representation": "non-equivalence explicit and distinct from interchangeable; unknown equivalence explicit unknown, never backfilled from resemblance",
					"distinction": "exact/near-equivalent, fungible/individual, non-equivalent/interchangeable and broken/persisting never merge without a row",
					"verify_row": VERIFY_ROW,
					"template_owner": TEMPLATE_OWNER,
					"label": LABEL,
				})
	return rows


var _things := {} # thing_id -> thing record
var _rules := {} # rule_id -> equivalence rule


# Register a thing with a named equivalence class and a
# printed fungible-versus-individual boundary.
func register_thing(thing_id: String, surface: String,
		class_id: String, fungibility: String) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if thing_id == "" or _things.has(thing_id):
		return {"ok": false, "reason": "duplicate or blank thing id"}
	if class_id == "":
		return {"ok": false,
			"reason": "equivalence class required"}
	if fungibility != "fungible" and fungibility != "individual":
		return {"ok": false,
			"reason": "fungible or individual status required"}
	_things[thing_id] = {
		"thing_id": thing_id, "surface": surface,
		"status": "known", "class_id": class_id,
		"fungibility": fungibility,
	}
	return {"ok": true, "thing_id": thing_id}


# Unknown equivalence: no class recorded. Distinct from
# non-equivalence, and never backfilled from resemblance.
func register_unknown(thing_id: String,
		surface: String) -> Dictionary:
	if not SURFACES.has(surface):
		return {"ok": false, "reason": "unrowed surface"}
	if thing_id == "" or _things.has(thing_id):
		return {"ok": false, "reason": "duplicate or blank thing id"}
	_things[thing_id] = {
		"thing_id": thing_id, "surface": surface,
		"status": "unknown", "class_id": "",
		"fungibility": "unknown",
	}
	return {"ok": true, "thing_id": thing_id}


# Define one scoped counts-as rule. Exact equivalence
# names no differing fields; near-equivalence must name
# them; substitution rule, cost and loss are stated
# together, never accepted at no stated cost.
func define_equivalence(rule_id: String, thing_id: String,
		counts_as: String, purpose: String, context: String,
		exactness: String, differing_fields: Array,
		substitution_rule: String, cost: String,
		loss: String, symmetric: bool, transitive: bool,
		persists_across: Array) -> Dictionary:
	var thing: Dictionary = _things.get(thing_id, {})
	if thing.is_empty():
		return {"ok": false, "reason": "unrowed thing"}
	if String(thing["status"]) != "known":
		return {"ok": false,
			"reason": "unknown equivalence is never backfilled from resemblance"}
	if rule_id == "" or _rules.has(rule_id):
		return {"ok": false, "reason": "duplicate or blank rule id"}
	if counts_as == "" or purpose == "" or context == "":
		return {"ok": false,
			"reason": "counts-as target, purpose and context required"}
	if exactness != "exact" and exactness != "near" \
			and exactness != "non_equivalent":
		return {"ok": false, "reason": "exactness form required"}
	if exactness == "exact" and not differing_fields.is_empty():
		return {"ok": false,
			"reason": "exact equivalence names no differing fields"}
	if exactness != "exact" and differing_fields.is_empty():
		return {"ok": false,
			"reason": "near or non-equivalence must name differing fields"}
	if substitution_rule == "" or cost == "" or loss == "":
		return {"ok": false,
			"reason": "substitution rule, cost and loss stated together"}
	if exactness == "near" and (cost == "none" or loss == "none"):
		return {"ok": false,
			"reason": "near-equivalent substitution names its cost and loss, never none"}
	for point in persists_across:
		if not PERSISTENCE_POINTS.has(String(point)):
			return {"ok": false,
				"reason": "unrowed persistence point"}
	_rules[rule_id] = {
		"rule_id": rule_id, "thing_id": thing_id,
		"counts_as": counts_as, "purpose": purpose,
		"context": context, "exactness": exactness,
		"differing_fields": differing_fields.duplicate(),
		"substitution_rule": substitution_rule,
		"cost": cost, "loss": loss,
		"symmetric": symmetric, "transitive": transitive,
		"persists_across": persists_across.duplicate(),
		"status": "active", "break_event": "",
		"break_detection": "",
	}
	return {"ok": true, "rule_id": rule_id}


# Scoped query: a rule answers only its named purpose in
# its named context. Known thing with no rule for the
# scope is non-equivalent there; unknown stays unknown.
func query(thing_id: String, purpose: String,
		context: String) -> Dictionary:
	var thing: Dictionary = _things.get(thing_id, {})
	if thing.is_empty():
		return {"ok": false,
			"reason": "unrowed equivalence shows no invented counts-as claim"}
	if String(thing["status"]) != "known":
		return {"ok": true, "result": "unknown"}
	for id in _rules:
		var rule: Dictionary = _rules[id]
		if String(rule["thing_id"]) == thing_id \
				and String(rule["purpose"]) == purpose \
				and String(rule["context"]) == context:
			if String(rule["status"]) == "broken":
				return {"ok": true, "result": "broken",
					"rule_id": id,
					"break_event": rule["break_event"]}
			return {"ok": true, "result": rule["exactness"],
				"rule_id": id,
				"counts_as": rule["counts_as"],
				"differing_fields":
					rule["differing_fields"].duplicate()}
	return {"ok": true, "result": "non_equivalent"}


# Reverse direction answers only where the row states
# symmetry, citing round 44.
func query_reverse(rule_id: String) -> Dictionary:
	var rule: Dictionary = _rules.get(rule_id, {})
	if rule.is_empty():
		return {"ok": false, "reason": "unrowed rule"}
	if String(rule["status"]) == "broken":
		return {"ok": true, "result": "broken"}
	if not bool(rule["symmetric"]):
		return {"ok": true, "result": "non_equivalent",
			"reason": "one-way equivalence never renders mutual"}
	return {"ok": true, "result": rule["exactness"]}


# Through an intermediate only where both rows state
# transitivity and purpose and context match exactly;
# never extended to a further purpose without its row.
func query_chain(first_rule: String,
		second_rule: String) -> Dictionary:
	var a: Dictionary = _rules.get(first_rule, {})
	var b: Dictionary = _rules.get(second_rule, {})
	if a.is_empty() or b.is_empty():
		return {"ok": false, "reason": "unrowed rule"}
	if String(a["status"]) == "broken" \
			or String(b["status"]) == "broken":
		return {"ok": true, "result": "broken"}
	if not bool(a["transitive"]) or not bool(b["transitive"]):
		return {"ok": true, "result": "non_equivalent",
			"reason": "transitivity not rowed on both rules"}
	if String(a["purpose"]) != String(b["purpose"]) \
			or String(a["context"]) != String(b["context"]):
		return {"ok": true, "result": "non_equivalent",
			"reason": "chain never extends to a further purpose or context"}
	if String(a["counts_as"]) != String(b["thing_id"]):
		return {"ok": true, "result": "non_equivalent",
			"reason": "no shared intermediate"}
	var result := "exact"
	if String(a["exactness"]) != "exact" \
			or String(b["exactness"]) != "exact":
		result = "near"
	if String(a["exactness"]) == "non_equivalent" \
			or String(b["exactness"]) == "non_equivalent":
		result = "non_equivalent"
	return {"ok": true, "result": result}


# Apply a substitution under its row. Fungible units
# interchange unit-for-unit with no identity loss;
# an individual thing is never replaced by another
# individual as exact, only as a near-equivalent
# substitute at the stated cost and loss, and the
# substitute is never presented as the original.
func substitute(rule_id: String,
		substitute_id: String) -> Dictionary:
	var rule: Dictionary = _rules.get(rule_id, {})
	var sub: Dictionary = _things.get(substitute_id, {})
	if rule.is_empty() or sub.is_empty():
		return {"ok": false, "reason": "unrowed rule or substitute"}
	if String(rule["status"]) == "broken":
		return {"ok": false,
			"reason": "broken equivalence refuses substitution"}
	if String(rule["exactness"]) == "non_equivalent":
		return {"ok": false,
			"reason": "non-equivalent substitution refused outright"}
	if String(sub["status"]) != "known":
		return {"ok": false,
			"reason": "unknown equivalence is not established interchangeability"}
	var thing: Dictionary = _things[rule["thing_id"]]
	if substitute_id == String(rule["thing_id"]):
		return {"ok": true, "identity_loss": "none",
			"cost": "none", "loss": "none",
			"substitute_is_original": true}
	if String(thing["fungibility"]) == "fungible" \
			and String(sub["fungibility"]) == "fungible" \
			and String(thing["class_id"]) == String(sub["class_id"]) \
			and String(rule["exactness"]) == "exact":
		return {"ok": true, "identity_loss": "none",
			"cost": rule["cost"], "loss": rule["loss"],
			"substitute_is_original": false}
	if String(rule["exactness"]) == "near":
		return {"ok": true,
			"identity_loss": "substitute is not the original",
			"cost": rule["cost"], "loss": rule["loss"],
			"differing_fields":
				rule["differing_fields"].duplicate(),
			"substitute_is_original": false}
	return {"ok": false,
		"reason": "individual things are never fungible merely for shared type, quality or value"}


# Breaking: named event, named detection, and the
# representation that replaces the equivalence is
# explicit broken, distinct from persisting and from
# never-equivalent.
func break_equivalence(rule_id: String, event: String,
		detection: String) -> Dictionary:
	var rule: Dictionary = _rules.get(rule_id, {})
	if rule.is_empty():
		return {"ok": false, "reason": "unrowed rule"}
	if not BREAKING_EVENTS.has(event) or detection == "":
		return {"ok": false,
			"reason": "breaking event and detection required"}
	if String(rule["status"]) == "broken":
		return {"ok": false, "reason": "already broken"}
	rule["status"] = "broken"
	rule["break_event"] = event
	rule["break_detection"] = detection
	return {"ok": true, "result": "broken"}


# Transform, transfer, retire and mode-transfer: rules
# rowed to persist across the point persist; every
# other active rule for the thing breaks there, never
# persisting without a row.
func cross_point(thing_id: String, point: String) -> Dictionary:
	if not _things.has(thing_id):
		return {"ok": false, "reason": "unrowed thing"}
	if point != "transform" and point != "transfer" \
			and point != "retire" and point != "mode_transfer":
		return {"ok": false, "reason": "unrowed crossing point"}
	var event := "transformation"
	if point == "transfer":
		event = "transfer"
	elif point == "mode_transfer":
		event = "mode_transition"
	elif point == "retire":
		event = "context_change"
	var persisted := 0
	var broken := 0
	for id in _rules:
		var rule: Dictionary = _rules[id]
		if String(rule["thing_id"]) != thing_id \
				or String(rule["status"]) != "active":
			continue
		if rule["persists_across"].has(point):
			persisted += 1
		else:
			rule["status"] = "broken"
			rule["break_event"] = event
			rule["break_detection"] = "crossing point check"
			broken += 1
	return {"ok": true, "persisted": persisted,
		"broken": broken}


func display(thing_id: String) -> Dictionary:
	var thing: Dictionary = _things.get(thing_id, {})
	if thing.is_empty():
		return {"ok": false,
			"reason": "unrowed equivalence shows no invented counts-as claim"}
	var rules: Array = []
	for id in _rules:
		var rule: Dictionary = _rules[id]
		if String(rule["thing_id"]) == thing_id:
			rules.append(rule.duplicate(true))
	return {"ok": true, "thing_id": thing_id,
		"status": thing["status"],
		"class_id": thing["class_id"],
		"fungibility": thing["fungibility"],
		"rules": rules, "label": LABEL}


func serialize() -> Dictionary:
	return {
		"things": _things.duplicate(true),
		"rules": _rules.duplicate(true),
		"thing_count": _things.size(),
		"rule_count": _rules.size(),
	}


# Load refuses forged records: near promoted to exact
# by dropping differing fields, exact carrying differing
# fields, substitution at no stated cost, broken with
# no breaking event, unknown backfilled with a class,
# and silently truncated thing or rule sets.
func deserialize(data: Dictionary) -> Dictionary:
	var things: Dictionary = data.get("things", {})
	var rules: Dictionary = data.get("rules", {})
	if things.size() != int(data.get("thing_count", -1)) \
			or rules.size() != int(data.get("rule_count", -1)):
		return {"ok": false,
			"reason": "silently truncated equivalence record refused"}
	for id in things:
		var thing: Dictionary = things[id]
		if not SURFACES.has(String(thing.get("surface", ""))):
			return {"ok": false, "reason": "unrowed surface in save"}
		if String(thing.get("status", "")) == "unknown" \
				and String(thing.get("class_id", "")) != "":
			return {"ok": false,
				"reason": "unknown equivalence backfilled refused"}
		if String(thing.get("status", "")) == "known" \
				and String(thing.get("class_id", "")) == "":
			return {"ok": false,
				"reason": "known equivalence without class refused"}
	for id in rules:
		var rule: Dictionary = rules[id]
		if not things.has(String(rule.get("thing_id", ""))):
			return {"ok": false, "reason": "rule for unrowed thing"}
		if String(rule.get("purpose", "")) == "" \
				or String(rule.get("context", "")) == "" \
				or String(rule.get("counts_as", "")) == "":
			return {"ok": false,
				"reason": "unscoped counts-as rule refused"}
		if String(rule.get("cost", "")) == "" \
				or String(rule.get("loss", "")) == "" \
				or String(rule.get("substitution_rule", "")) == "":
			return {"ok": false,
				"reason": "substitution at no stated cost refused"}
		var exactness := String(rule.get("exactness", ""))
		var differing: Array = rule.get("differing_fields", [])
		if exactness == "exact" and not differing.is_empty():
			return {"ok": false,
				"reason": "exact equivalence with differing fields refused"}
		if exactness != "exact" and differing.is_empty():
			return {"ok": false,
				"reason": "near-equivalence promoted to exact refused"}
		if exactness == "near" \
				and (String(rule.get("cost", "")) == "none" \
				or String(rule.get("loss", "")) == "none"):
			return {"ok": false,
				"reason": "near substitution at no stated cost refused"}
		if String(rule.get("status", "")) == "broken" \
				and not BREAKING_EVENTS.has(
					String(rule.get("break_event", ""))):
			return {"ok": false,
				"reason": "broken equivalence without breaking event refused"}
	_things = things.duplicate(true)
	_rules = rules.duplicate(true)
	return {"ok": true, "things": _things.size(),
		"rules": _rules.size()}
