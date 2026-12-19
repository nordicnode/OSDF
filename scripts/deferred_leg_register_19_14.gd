extends RefCounted
## Prompt 19.14 sole owner: deferred-leg register, parents 15 to 19.13.
## Extends Prompt 19.9's deferred-register model by citation, never
## redefined; 19.9's rows (19.1-19.8) are cited, never re-entered.
## Candidate interim format, project-chosen, non-classic. Fixture-seeded
## rows are never producer-verified; fixture content only under Prompt
## 6.14's contract, cited never restated. Adds no screen.
const MODEL_19_9 := "res://scripts/deferred_check_register_19.gd"
const SCOPE := "parents 15 to 19.13 only"
const SCOPE_LINE_28_11 := "Deferred behavioural legs are censused in their range registers (Prompt 19.14 for parents 15 to 19); Prompt 28.11 censuses quirk candidates only."
const SCOPE_LINE_56_91 := "Deferred behavioural legs are censused in their range registers (Prompt 19.14 for parents 15 to 19); Prompt 56.91 censuses VERIFY rows only."
# Fields: id, source_prompt, leg, discharger (prompt or named range),
# reachable (shell remainder run now), status.
const ITEMS := [
	{"id": "D-15.1-forbidden-worn-item", "source_prompt": "15.1", "leg": "forbidden worn item look leg", "discharger": "item/forbid producer prompts, sections 3-7", "reachable": "look layout/paging/ordering/empty states", "status": "open"},
	{"id": "D-15.1-rectangle-forbid", "source_prompt": "15.1", "leg": "rectangle-forbid leg", "discharger": "designation producer prompts, sections 3-7", "reachable": "look layout/paging/ordering/empty states", "status": "open"},
	{"id": "D-15.2-corpse-pile", "source_prompt": "15.2", "leg": "corpse pile leg", "discharger": "death/corpse producer prompts, sections 3-7", "reachable": "look panel layout/paging/empty states", "status": "open"},
	{"id": "D-15.2-fluid-3-of-7", "source_prompt": "15.2", "leg": "fluid 3/7 leg", "discharger": "fluid producer prompts, sections 3-7", "reachable": "look panel layout/paging/empty states", "status": "open"},
	{"id": "D-15.2-contaminant", "source_prompt": "15.2", "leg": "contaminant leg", "discharger": "contaminant producer prompts, sections 3-7", "reachable": "look panel layout/paging/empty states", "status": "open"},
	{"id": "D-15.2-engraving", "source_prompt": "15.2", "leg": "engraving leg", "discharger": "engraving producer prompts, sections 3-7", "reachable": "look panel layout/paging/empty states", "status": "open"},
	{"id": "D-16.3-contents-workshop", "source_prompt": "16.3", "leg": "workshop contents leg", "discharger": "building producer prompts, sections 3-7", "reachable": "contents layout/paging/ordering/empty states", "status": "open"},
	{"id": "D-16.3-contents-depot", "source_prompt": "16.3", "leg": "trade depot contents leg", "discharger": "trade producer prompts, sections 3-7", "reachable": "contents layout/paging/ordering/empty states", "status": "open"},
	{"id": "D-16.3-contents-cage", "source_prompt": "16.3", "leg": "cage contents leg", "discharger": "cage producer prompts, sections 3-7", "reachable": "contents layout/paging/ordering/empty states", "status": "open"},
	{"id": "D-16.3-contents-stockpile", "source_prompt": "16.3", "leg": "stockpile contents leg", "discharger": "stockpile producer prompts, sections 3-7", "reachable": "contents layout/paging/ordering/empty states", "status": "open"},
	{"id": "D-17.2-unit-classes-citizen", "source_prompt": "17.2", "leg": "staged citizen/migrant unit classes", "discharger": "unit-class producer prompts, sections 3-7", "reachable": "unit list tabs/geometry/footer/empty states", "status": "open"},
	{"id": "D-17.2-unit-classes-invader", "source_prompt": "17.2", "leg": "staged invader unit classes", "discharger": "unit-class producer prompts, sections 3-7", "reachable": "unit list tabs/geometry/footer/empty states", "status": "open"},
	{"id": "D-17.2-unit-classes-wildlife", "source_prompt": "17.2", "leg": "staged wildlife unit classes", "discharger": "unit-class producer prompts, sections 3-7", "reachable": "unit list tabs/geometry/footer/empty states", "status": "open"},
	{"id": "D-17.2-unit-classes-dead-missing", "source_prompt": "17.2", "leg": "staged dead/missing unit classes", "discharger": "unit-class producer prompts, sections 3-7", "reachable": "unit list tabs/geometry/footer/empty states", "status": "open"},
	{"id": "D-17.3-cascade-triage", "source_prompt": "17.3", "leg": "cascade-triage leg: mixed dead/missing/berserk/patient population via 6.14 cascade fixture a-C2 (a-C11)", "discharger": "6.14 cascade fixture a-C2 + 163.6 terminal forms", "reachable": "units categories/columns/footer geometry", "status": "open"},
	{"id": "D-18.1-job-states", "source_prompt": "18.1", "leg": "staged job states", "discharger": "job producer prompts, sections 3-7", "reachable": "jobs geometry/catalogue/footer/empty states", "status": "open"},
	{"id": "D-19.4-cascade-triage", "source_prompt": "19.4", "leg": "cascade-triage leg: mixed dead/missing/berserk/patient population via 6.14 cascade fixture a-C2 (a-C11)", "discharger": "6.14 cascade fixture a-C2 + 173.13 hospital behaviour", "reachable": "health layout/gate/empty states", "status": "open"},
	{"id": "D-19.7-item-mixture", "source_prompt": "19.7", "leg": "hand-counted item mixture provenance", "discharger": "item producer prompts, sections 3-7", "reachable": "hand-count arithmetic and precision table", "status": "open"},
	{"id": "D-19.8-item-mixture", "source_prompt": "19.8", "leg": "hand-counted item mixture provenance", "discharger": "item producer prompts, sections 3-7", "reachable": "hand-count arithmetic and food rows", "status": "open"},
	{"id": "D-19.10-subscreen-fixtures", "source_prompt": "19.10", "leg": "fixture-seeded sub-screen chrome legs", "discharger": "status producer prompts, sections 3-7", "reachable": "key precedence/frame descriptors/empty strings", "status": "open"},
	{"id": "D-19.11-stocks-fixtures", "source_prompt": "19.11", "leg": "fixture-seeded stocks/food furniture legs", "discharger": "item producer prompts, sections 3-7", "reachable": "fixed columns/footer/precision display", "status": "open"},
	{"id": "D-19.12-aggregation-fixtures", "source_prompt": "19.12", "leg": "fixture-seeded stocks aggregation legs", "discharger": "item producer prompts, sections 3-7", "reachable": "91-category aggregation arithmetic", "status": "open"},
	{"id": "D-19.13-barrel-stack-counts", "source_prompt": "19.13", "leg": "barrel and stack counts", "discharger": "container/stack producer prompts, sections 3-7", "reachable": "z main-screen line table arithmetic", "status": "open"},
	{"id": "D-19.13-broker-absence", "source_prompt": "19.13", "leg": "broker absence leg", "discharger": "noble/broker producer prompts, sections 3-7", "reachable": "broker message form and line table", "status": "open"},
]

static func items() -> Array:
	return ITEMS.duplicate(true)

static func open_ids(register: Array = ITEMS) -> Array:
	var out := []
	for it in register:
		if str(it["status"]) in ["open", "blocked"]:
			out.append(str(it["id"]))
	return out

static func source_status(source_prompt: String, register: Array = ITEMS) -> Dictionary:
	var ids := []
	for it in register:
		if str(it["source_prompt"]) == source_prompt and str(it["status"]) in ["open", "blocked"]:
			ids.append(str(it["id"]))
	if ids.is_empty():
		return {"status": "pass-eligible", "open_ids": []}
	return {"status": "PARTIAL", "open_ids": ids}

static func parent_status(register: Array = ITEMS) -> Dictionary:
	var ids := open_ids(register)
	if ids.is_empty():
		return {"status": "pass-eligible", "open_ids": []}
	return {"status": "PARTIAL", "open_ids": ids}

# Discharge per 19.9 model: verbatim ID citation plus retained re-run
# evidence against the real producer; a range discharger is narrowed to
# the exact citing prompt in the record. Existing system discharges nil.
static func discharge(register: Array, item_id: String, citing_prompt: String,
		citation: String, evidence: String) -> Dictionary:
	if citation != item_id:
		return {"ok": false, "reason": "Check must cite the item ID verbatim", "register": register}
	if evidence.strip_edges().is_empty():
		return {"ok": false, "reason": "producer re-run evidence must be retained", "register": register}
	if citing_prompt.strip_edges().is_empty() or citing_prompt == "later":
		return {"ok": false, "reason": "discharger must be a named prompt", "register": register}
	var out: Array = register.duplicate(true)
	for it in out:
		if str(it["id"]) != item_id:
			continue
		if str(it["status"]) != "open":
			return {"ok": false, "reason": "item is not open", "register": register}
		it["status"] = "discharged"
		it["discharged_by"] = citing_prompt
		it["evidence"] = evidence
		return {"ok": true, "discharged": true, "register": out}
	return {"ok": false, "reason": "unknown item ID", "register": register}

static func sweep(register: Array = ITEMS) -> Dictionary:
	var defects := []
	var seen := {}
	for it in register:
		for field in ["id", "source_prompt", "leg", "discharger", "reachable", "status"]:
			if str(it.get(field, "")).strip_edges().is_empty():
				defects.append(str(it.get("id", "?")) + " missing " + field)
		if seen.has(str(it["id"])):
			defects.append("duplicate " + str(it["id"]))
		seen[str(it["id"])] = true
		if str(it["discharger"]) in ["", "later", "none"]:
			defects.append(str(it["id"]) + " unnamed discharger")
		if str(it["status"]) == "discharged" and str(it.get("evidence", "")).strip_edges().is_empty():
			defects.append(str(it["id"]) + " discharged without evidence")
	var ids := open_ids(register)
	return {"status": "PARTIAL" if not ids.is_empty() else "pass-eligible",
		"open_ids": ids, "defects": defects, "scope": SCOPE}

static func validate() -> Array:
	var errs := []
	var sw := sweep()
	if not sw["defects"].is_empty():
		errs.append("sweep defects " + str(sw["defects"]))
	# 19.10-19.13 must not escape registration.
	for src in ["19.10", "19.11", "19.12", "19.13"]:
		if source_status(src)["status"] != "PARTIAL":
			errs.append(src + " unregistered")
	# Cascade-triage legs present exactly once (a-C11).
	for cid in ["D-17.3-cascade-triage", "D-19.4-cascade-triage"]:
		var n := 0
		for it in ITEMS:
			if str(it["id"]) == cid:
				n += 1
		if n != 1:
			errs.append(cid + " count " + str(n))
	return errs
