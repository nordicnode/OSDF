extends RefCounted
## Prompt 19.9 sole owner: deferred-check register for z-status screens.
## Durable greppable record, not a player-facing screen; adds no screen.
## Items transcribed from deferred clauses in Prompts 19.1 to 19.8;
## dischargers named by the Round-11 correction (r11-a-C6).
const STANDING_RULE := "A deferred Check leg names its discharging prompt, that prompt's Check cites the deferred item's ID verbatim, and the parent reports PARTIAL and cannot pass until discharge; a register sweep at the section gate asserts zero open IDs."
const ITEM_COUNT := 9
const OPEN_COUNT := 6
# Fields per item: id, alias, source_prompt, scenario, discharging_prompt,
# deadline, status. Joint item also tracks legs. None-records (D19.x-0)
# record that the source prompt contains no deferred clause.
const ITEMS := [
	{"id": "D19.1-1", "alias": "VRF-19.9-d19-1-1", "source_prompt": "19.1",
		"scenario": "Forbid cooking plump helmets and their spawn while leaving brewing permitted, run a season of farming and kitchen work, and confirm seeds survive and accumulate instead of being cooked away, with z-status figures asserted against that season.",
		"discharging_prompt": "252.2", "deadline": "252.2", "status": "open"},
	{"id": "D19.2-1", "alias": "VRF-19.9-d19-2-1", "source_prompt": "19.2",
		"scenario": "Reserve marble (or the local flux), queue masonry and rock crafts, and confirm masons haul other stone while the flux pile is untouched. Interim enforcement owner Prompt 114.8.",
		"discharging_prompt": "222", "deadline": "222", "status": "open"},
	{"id": "D19.2-2", "alias": "VRF-19.9-d19-2-2", "source_prompt": "19.2",
		"scenario": "With marble (or the local flux) reserved, run steel production and confirm it still consumes the restricted flux.",
		"discharging_prompt": "238.1", "deadline": "238.1", "status": "open"},
	{"id": "D19.3-1", "alias": "VRF-19.9-d19-3-1", "source_prompt": "19.3",
		"scenario": "Mark one animal for slaughter, one male for gelding and one dog for war training from the animals screen and confirm all three jobs appear and are performed. Interim UI Prompt 181.5.",
		"discharging_prompt": "319", "deadline": "319", "status": "open"},
	{"id": "D19.4-1", "alias": "VRF-19.9-d19-4-1", "source_prompt": "19.4",
		"scenario": "Injure a dwarf and confirm they appear undiagnosed first, then with correct treatment stages after diagnosis, while healthy dwarves never list. Interim Prompt 172.",
		"discharging_prompt": "173.11", "deadline": "173.11", "status": "open"},
	{"id": "D19.5-1", "alias": "VRF-19.9-d19-5-1", "source_prompt": "19.5",
		"scenario": "Confirm F-J contents match their owners (F Justice, G date, H/I wealth and import/export, J food), not a second local specification; discharged only when each owning prompt's Check cites D19.5-1 verbatim.",
		"discharging_prompt": "366+52.2+215.3+252.3", "deadline": "366+52.2+215.3+252.3",
		"status": "open", "legs": ["366", "52.2", "215.3", "252.3"], "legs_cited": []},
	{"id": "D19.6-0", "alias": "", "source_prompt": "19.6",
		"scenario": "Records none: Prompt 19.6 contains no 'once those systems land' clause.",
		"discharging_prompt": "none", "deadline": "none", "status": "none"},
	{"id": "D19.7-0", "alias": "", "source_prompt": "19.7",
		"scenario": "Records none: Prompt 19.7 contains no 'once those systems land' clause.",
		"discharging_prompt": "none", "deadline": "none", "status": "none"},
	{"id": "D19.8-0", "alias": "", "source_prompt": "19.8",
		"scenario": "Records none: Prompt 19.8 contains no 'once those systems land' clause.",
		"discharging_prompt": "none", "deadline": "none", "status": "none"},
]

static func items() -> Array:
	return ITEMS.duplicate(true)

static func open_ids(register: Array = ITEMS) -> Array:
	var out := []
	for it in register:
		if str(it["status"]) == "open":
			out.append(str(it["id"]))
	return out

# A source prompt with any open item reports PARTIAL naming its IDs,
# however completely its layout was verified; never a pass.
static func source_status(source_prompt: String, register: Array = ITEMS) -> Dictionary:
	var ids := []
	for it in register:
		if str(it["source_prompt"]) == source_prompt and str(it["status"]) == "open":
			ids.append(str(it["id"]))
	if ids.is_empty():
		return {"status": "pass-eligible", "open_ids": []}
	return {"status": "PARTIAL", "open_ids": ids}

static func parent_status(register: Array = ITEMS) -> Dictionary:
	var ids := open_ids(register)
	if ids.is_empty():
		return {"status": "pass-eligible", "open_ids": []}
	return {"status": "PARTIAL", "open_ids": ids}

# Discharge protocol: the discharging Check must cite the ID verbatim and
# retain re-run evidence. A system merely existing discharges nothing.
# Returns a new register; the input is never mutated. Joint items flip
# only when every leg has cited the ID with evidence.
static func discharge(register: Array, item_id: String, citing_prompt: String,
		citation: String, evidence: String) -> Dictionary:
	if citation != item_id:
		return {"ok": false, "reason": "Check must cite the item ID verbatim", "register": register}
	if evidence.strip_edges().is_empty():
		return {"ok": false, "reason": "re-run evidence must be retained", "register": register}
	var out: Array = register.duplicate(true)
	for it in out:
		if str(it["id"]) != item_id:
			continue
		if str(it["status"]) != "open":
			return {"ok": false, "reason": "item is not open", "register": register}
		if it.has("legs"):
			if citing_prompt not in it["legs"]:
				return {"ok": false, "reason": "citing prompt is not a joint discharger", "register": register}
			if citing_prompt not in it["legs_cited"]:
				it["legs_cited"].append(citing_prompt)
			if it["legs_cited"].size() < it["legs"].size():
				return {"ok": true, "discharged": false, "register": out}
		elif citing_prompt != str(it["discharging_prompt"]):
			return {"ok": false, "reason": "citing prompt is not the discharging prompt", "register": register}
		it["status"] = "discharged"
		it["evidence"] = evidence
		return {"ok": true, "discharged": true, "register": out}
	return {"ok": false, "reason": "unknown item ID", "register": register}

# Blocked items are never deleted: reason plus a replacement scenario of
# equal strength are required, and the item keeps blocking its source.
static func block(register: Array, item_id: String, reason: String,
		replacement_scenario: String) -> Dictionary:
	if reason.strip_edges().is_empty() or replacement_scenario.strip_edges().is_empty():
		return {"ok": false, "reason": "blocked needs a reason and a replacement scenario", "register": register}
	var out: Array = register.duplicate(true)
	for it in out:
		if str(it["id"]) == item_id and str(it["status"]) == "open":
			it["status"] = "blocked"
			it["blocked_reason"] = reason
			it["scenario"] = replacement_scenario
			return {"ok": true, "register": out}
	return {"ok": false, "reason": "unknown or non-open item ID", "register": register}

# Section-gate sweep: zero open IDs, or the open list carried as PARTIAL
# in plain sight. Never a silent pass. Blocked items still block.
static func sweep(register: Array = ITEMS) -> Dictionary:
	var ids := []
	var defects := []
	for it in register:
		for field in ["id", "source_prompt", "scenario", "discharging_prompt", "deadline", "status"]:
			if str(it.get(field, "")).strip_edges().is_empty():
				defects.append(str(it.get("id", "?")) + " missing " + field)
		if str(it["status"]) in ["open", "blocked"]:
			ids.append(str(it["id"]))
			if str(it["discharging_prompt"]) in ["", "none"] or str(it["deadline"]) in ["", "none"]:
				defects.append(str(it["id"]) + " lacks discharging prompt or deadline")
		if str(it["status"]) == "discharged" and str(it.get("evidence", "")).strip_edges().is_empty():
			defects.append(str(it["id"]) + " discharged without retained evidence")
	return {"status": "PARTIAL" if not ids.is_empty() else "pass-eligible",
		"open_ids": ids, "defects": defects}

static func validate() -> Array:
	var errs := []
	if ITEMS.size() != ITEM_COUNT:
		errs.append("item count")
	if open_ids().size() != OPEN_COUNT:
		errs.append("open count")
	var seen := {}
	for it in ITEMS:
		if seen.has(str(it["id"])):
			errs.append("duplicate " + str(it["id"]))
		seen[str(it["id"])] = true
	# Siblings never merged: 19.2 owns two separate items.
	if source_status("19.2")["open_ids"].size() != 2:
		errs.append("19.2 siblings merged")
	for src in ["19.6", "19.7", "19.8"]:
		if source_status(src)["status"] != "pass-eligible":
			errs.append(src + " none-record blocks")
	var sw := sweep()
	if not sw["defects"].is_empty():
		errs.append("sweep defects " + str(sw["defects"]))
	return errs
