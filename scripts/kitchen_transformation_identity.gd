extends RefCounted
## Prompt 19.38 sole owner: kitchen transformation identity
## and continuity -- which predecessor references a product
## or serving inherits when claimed, forbidden, assigned or
## reserved ingredients merge into one meal/drink and split
## into servings. Host Prompt 19.21 owns retained properties
## and is cited, never restated; seed fate cites 19.24,
## tombstones cite 20.21. Identity records use the single
## template owned by Prompt 70.29 (entity class, identity
## key form, transition, heir/successor rule, reference
## class, fate, ID reuse/epoch, stale presentation, VERIFY
## row), cited never redefined; subordinate registers
## 140.17/444.14 cited by label only. Built before 70.29
## lands: rows are candidate interim project-chosen
## non-classic behind VERIFY-37.1-identity, PARTIAL naming
## 70.29 and VERIFY-37.1-identity.
## Exact surface first: genuine interface.txt pins ITEM_FORBID,
## D_BITEM_FORBID, STORES_FORBID, KITCHEN_COOK/BREW and no
## designation-inheritance marker; ref47 kitchen shows
## categories/permissions only. 19.21 already refuses a
## forbidden input, so forbid blocks transformation here --
## no product is minted for a designation to land on.
## Hazard rulings (faithful-vs-repaired, interim labelled):
## designation/claim landing on a product or serving no row
## names as heir = repaired (blocking classes block, retiring
## classes retire, none follow); servings sharing one ID
## while separately designated = repaired (child IDs with
## parent pointer, batch ID tombstoned at split); consumed
## ingredient reference resolving to a same-name stack =
## repaired (tombstone by stable ID only, never name,
## position or index).
const REGISTER_IDS := ["VERIFY-37.1-identity"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.29"
const TRANSFORMS := ["cook", "brew", "mill", "press", "render"]
const REFERENCE_CLASSES := ["claim", "forbid", "dump", "trade",
	"stockpile_assignment", "job_reservation",
	"seed_return_obligation"]
# Fate per reference class, same for every transformation
# except seed_return_obligation, which only brew/mill can
# carry (19.24: cook destroys seed, press/render return
# none, so the obligation cannot arise there: impossible).
const FATES := {
	"claim": "block_transformation",
	"forbid": "block_transformation",
	"dump": "block_transformation",
	"trade": "block_transformation",
	"stockpile_assignment": "retire_tombstone",
	"job_reservation": "retire_tombstone",
	"seed_return_obligation": "follow_to_seed_heir",
}
const HEIR_RULES := {
	"claim": "no heir: a foreign job claim blocks; the "
		+ "transforming job's own claim retires at commit",
	"forbid": "no heir: forbidden input blocks (19.21); "
		+ "designation stays on the ingredient",
	"dump": "no heir: dump designation blocks; it stays on "
		+ "the ingredient for its haul job",
	"trade": "no heir: trade designation blocks; it stays "
		+ "on the ingredient for the depot haul",
	"stockpile_assignment": "no heir: assignment retires "
		+ "with the consumed ingredient; product is born "
		+ "unassigned and stored by its own settings",
	"job_reservation": "no heir: the transforming job's "
		+ "reservation retires at commit; another job's "
		+ "reservation is a claim and blocks",
	"seed_return_obligation": "heir is the returned seed "
		+ "entity (child ID, species per 19.24), never the "
		+ "product or any serving",
}
static func _impossible(transform: String, ref: String) -> bool:
	return ref == "seed_return_obligation" \
		and not (transform in ["brew", "mill"])
static func tuple_for(transform: String, ref: String) -> Dictionary:
	if not (transform in TRANSFORMS) \
			or not (ref in REFERENCE_CLASSES):
		return {}
	var imp := _impossible(transform, ref)
	return {
		"entity_class": "ingredient->product->serving",
		"identity_key_form": "stable integer ID, never name/"
			+ "position/index; product fresh ID with "
			+ "predecessor parent pointers; servings child "
			+ "IDs with parent pointer to batch",
		"transition": transform,
		"heir_rule": "impossible: no seed is returned by "
			+ transform + " (19.24), obligation cannot arise"
			if imp else str(HEIR_RULES[ref]),
		"reference_class": ref,
		"fate": "impossible" if imp else str(FATES[ref]),
		"id_reuse_epoch": "IDs never reused, no epoch; "
			+ "predecessor and split batch IDs tombstoned "
			+ "(20.21)",
		"stale_presentation": "tombstone record naming the "
			+ "consumed predecessor and product heir ID for "
			+ "provenance only, dropped with notice, never "
			+ "presented live, never resolved to a same-name "
			+ "stack",
		"verify_row": "VERIFY-37.1-identity",
		"impossible": imp,
		"label": "candidate interim project-chosen non-classic",
		"template_owner": TEMPLATE_OWNER,
		"surface": "product/serving visibly carries only "
			+ "designations placed directly on it; no "
			+ "inherited-designation marker exists or is "
			+ "invented",
	}
static func census() -> Array:
	var rows := []
	for t in TRANSFORMS:
		for r in REFERENCE_CLASSES:
			rows.append(tuple_for(t, r))
	return rows
# Mechanical transform. inputs: dictionaries with id, name,
# forbidden/dump/trade bools, claim_by/reserved_by job ids
# ("" = none), stockpile ("" = unassigned), seed_bearing,
# species. job_id is the transforming job. Combined outcome
# is order-independent: any blocking predecessor blocks the
# whole transformation (no first/last ingredient wins);
# retiring references all retire; seed obligations fork to
# one returned seed heir per seed-bearing predecessor.
static func transform_identity(inputs: Array, transform: String,
		job_id: String, next_id: int) -> Dictionary:
	if not (transform in TRANSFORMS) or inputs.is_empty():
		return {"ok": false, "reason": "unknown_transform"}
	var blocked := []
	for it in inputs:
		if not (it is Dictionary) or int(it.get("id", 0)) <= 0:
			return {"ok": false, "reason": "unstable_identity"}
		var id := int(it["id"])
		if bool(it.get("forbidden", false)):
			blocked.append({"id": id, "reference_class": "forbid"})
		if bool(it.get("dump", false)):
			blocked.append({"id": id, "reference_class": "dump"})
		if bool(it.get("trade", false)):
			blocked.append({"id": id, "reference_class": "trade"})
		var claim := str(it.get("claim_by", ""))
		if claim != "" and claim != job_id:
			blocked.append({"id": id, "reference_class": "claim"})
		var res := str(it.get("reserved_by", ""))
		if res != "" and res != job_id:
			blocked.append({"id": id,
				"reference_class": "job_reservation"})
	if not blocked.is_empty():
		# Order-independent combined outcome: sort by id then
		# reference class, never by processing order.
		for i in blocked.size():
			for j in range(i + 1, blocked.size()):
				var ka := "%012d|%s" % [int(blocked[i]["id"]),
					str(blocked[i]["reference_class"])]
				var kb := "%012d|%s" % [int(blocked[j]["id"]),
					str(blocked[j]["reference_class"])]
				if kb < ka:
					var tmp = blocked[i]
					blocked[i] = blocked[j]
					blocked[j] = tmp
		return {"ok": false, "reason": "blocked_designation",
			"blocked_by": blocked, "product": {},
			"notices": ["transformation blocked; every "
				+ "designation stays on its ingredient"]}
	var nid := next_id
	var product := {"id": nid, "kind": "product",
		"transform": transform, "parent_ids": [],
		"designations": [], "stockpile": ""}
	nid += 1
	var tombstones := []
	var retired := []
	var seed_heirs := []
	for it in inputs:
		var id := int(it["id"])
		(product["parent_ids"] as Array).append(id)
		tombstones.append({"id": id, "name": str(it.get("name", "")),
			"fate": "tombstone", "heir_id": int(product["id"]),
			"presentation": "dropped_with_notice"})
		if str(it.get("stockpile", "")) != "":
			retired.append({"id": id,
				"reference_class": "stockpile_assignment",
				"fate": "retire_tombstone"})
		if str(it.get("reserved_by", "")) == job_id \
				or str(it.get("claim_by", "")) == job_id:
			retired.append({"id": id,
				"reference_class": "job_reservation",
				"fate": "retire_tombstone"})
		if bool(it.get("seed_bearing", false)) \
				and transform in ["brew", "mill"]:
			seed_heirs.append({"id": nid, "kind": "seed",
				"species": str(it.get("species", "")),
				"parent_id": id,
				"obligation": "seed_return_obligation"})
			nid += 1
	(product["parent_ids"] as Array).sort()
	return {"ok": true, "product": product,
		"tombstones": tombstones, "retired": retired,
		"seed_heirs": seed_heirs, "next_id": nid,
		"notices": ["predecessors tombstoned; product carries "
			+ "no inherited designation"]}
# Split a batch product into servings: child IDs with parent
# pointer, batch ID tombstoned, designations thereafter
# independent per serving (designating one never designates
# siblings; no coupling row exists).
static func split_servings(product: Dictionary, count: int,
		next_id: int) -> Dictionary:
	if product.is_empty() or count <= 0 \
			or int(product.get("id", 0)) <= 0:
		return {"ok": false, "reason": "no_batch"}
	var servings := []
	var nid := next_id
	for i in count:
		servings.append({"id": nid, "kind": "serving",
			"parent_id": int(product["id"]),
			"designations": (product.get("designations", [])
				as Array).duplicate()})
		nid += 1
	return {"ok": true, "servings": servings, "next_id": nid,
		"batch_tombstone": {"id": int(product["id"]),
			"fate": "tombstone",
			"presentation": "dropped_with_notice"}}
static func designate(entity: Dictionary, kind: String) -> Dictionary:
	# Direct designation only; returns a copy so siblings and
	# the batch record are never mutated through one serving.
	var out := entity.duplicate(true)
	var d: Array = out.get("designations", [])
	if not (kind in d):
		d.append(kind)
	out["designations"] = d
	return out
# Stale-reference resolution by stable ID alone. registry:
# id -> record with fate live/tombstone. A same-name live
# stack is never returned for a tombstoned ID.
static func resolve_reference(ref_id: int,
		registry: Dictionary) -> Dictionary:
	if not registry.has(ref_id):
		return {"ok": false, "reason": "unknown_id",
			"presentation": "dropped_with_notice"}
	var rec: Dictionary = registry[ref_id]
	if str(rec.get("fate", "live")) == "tombstone":
		return {"ok": false, "reason": "tombstoned",
			"id": ref_id, "heir_id": int(rec.get("heir_id", 0)),
			"presentation": "dropped_with_notice"}
	return {"ok": true, "id": ref_id, "record": rec.duplicate(true)}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS.duplicate(),
		"template_owner": TEMPLATE_OWNER}
static func validate() -> Array:
	var e := []
	if census().size() != 35:
		e.append("census")
	for row in census():
		for k in ["entity_class", "identity_key_form",
				"transition", "heir_rule", "reference_class",
				"fate", "id_reuse_epoch",
				"stale_presentation", "verify_row", "label",
				"template_owner", "surface"]:
			if str(row.get(k, "")) == "":
				e.append("tuple " + k)
		if str(row["fate"]) not in ["block_transformation",
				"retire_tombstone", "follow_to_seed_heir",
				"impossible"]:
			e.append("fate vocabulary " + str(row["fate"]))
	# Strandable classes exactly once per transformation.
	for t in TRANSFORMS:
		var seen := {}
		for r in REFERENCE_CLASSES:
			seen[r] = int(seen.get(r, 0)) + 1
		if seen.size() != REFERENCE_CLASSES.size():
			e.append("classes " + t)
	return e
