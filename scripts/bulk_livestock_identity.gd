extends RefCounted
## Prompt 19.39 sole owner: bulk livestock order identity
## and continuity -- what a bulk order binds to when animals
## mature, rename, are adopted, are born into the category,
## or change class under the order. Host Prompt 19.3 owns
## the animals screen and is cited, never restated;
## arbitration cites 19.25, lifecycle exits cite 19.26,
## pet/livestock/wild classes cite 19.29. Identity records
## use the single template owned by Prompt 70.29 (entity
## class, identity key form, transition, heir/successor
## rule, reference class, fate, ID reuse/epoch, stale
## presentation, VERIFY row), cited never redefined;
## subordinate registers 140.17/444.14 cited by label only.
## Built before 70.29 lands: rows are candidate interim
## project-chosen non-classic behind VERIFY-37.2-identity,
## PARTIAL naming 70.29 and VERIFY-37.2-identity.
## Exact surface first: genuine interface.txt pins
## PET_BUTCHER, PET_GELD, ANIMAL_SELECT_TRAINER,
## ANIMAL_WAR_TRAINING, ANIMAL_HUNTING_TRAINING,
## UNITVIEW_SLAUGHTER/GELD, ORDERS_SLAUGHTER; ref46 animals
## screen shows per-animal S/G marks and owner labels, no
## category-order or newcomer-capture marker. No genuine
## staging pins whether classic bulk marks capture animals
## born/adopted after issuance, so none is claimed.
## Interim ruling: every bulk order binds an individual ID
## snapshot taken at issuance (snapshot plus explicit
## additions only). It is never a standing category query:
## newborns and later adoptees are not captured, renamed
## animals stay bound by ID exactly once, and class change
## to pet or wild drops the animal with notice (19.29 pet
## protection, 19.26 exits). Partly executed orders keep
## the same binding for the remainder.
## Hazard rulings (faithful-vs-repaired, interim labelled):
## animal captured by an order issued before its birth or
## adoption with no row permitting it = repaired (snapshot
## binding, newcomers never captured); renamed animal
## counted twice in one order = repaired (identity key is
## stable ID, name is presentation only); cancel acting on
## a merged row's wrong constituent order = repaired
## (merged screen rows never merge orders; cancel names
## the constituent order ID it kills).
const REGISTER_IDS := ["VERIFY-37.2-identity"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.29"
const ORDERS := ["slaughter", "geld", "train_war",
	"train_hunting", "pasture_assign", "assign_trainer",
	"adoption_availability"]
const EVENTS := ["maturation", "rename", "adoption",
	"birth_into_category", "reclass_pet",
	"reclass_livestock", "reclass_wild"]
const FATE_VOCAB := ["follow", "fork", "re-point",
	"tombstone", "drop with notice", "impossible"]
# Fate per event, same for every order except
# adoption_availability, whose adoption/reclass_pet event
# fulfils the order for that animal (tombstone) instead of
# dropping it. reclass_livestock is impossible as a first
# transition for a bound member: every order binds only
# livestock at issuance (19.29), so a member cannot change
# into the class it already holds; an animal that left as
# a pet and later returns via orphaning (19.29) re-enters
# only by explicit addition, never by the old snapshot.
const EVENT_FATES := {
	"maturation": "follow",
	"rename": "follow",
	"adoption": "drop with notice",
	"birth_into_category": "drop with notice",
	"reclass_pet": "drop with notice",
	"reclass_livestock": "impossible",
	"reclass_wild": "drop with notice",
}
const EVENT_MEMBERSHIP := {
	"maturation": "stays: same stable ID, juvenile and "
		+ "adult forms are one member, counted once",
	"rename": "stays: name is presentation only, the ID "
		+ "key neither escapes nor double-enters; a "
		+ "namesake with a different ID never enters",
	"adoption": "leaves: pet protection (19.29) drops "
		+ "the animal from the order with notice; the "
		+ "order never executes against a pet",
	"birth_into_category": "never enters: the snapshot "
		+ "predates the animal; capture would need an "
		+ "explicit addition or a new order",
	"reclass_pet": "leaves: class change to pet drops "
		+ "the animal with notice, same as adoption",
	"reclass_livestock": "impossible: bound members are "
		+ "livestock at issuance (19.29); return from pet "
		+ "status re-enters only by explicit addition",
	"reclass_wild": "leaves: wild animals are unlisted "
		+ "and unorderable (19.3/19.26); dropped with "
		+ "notice, never executed against",
}
static func _fate(order: String, event: String) -> String:
	if order == "adoption_availability" \
			and event in ["adoption", "reclass_pet"]:
		return "tombstone"
	return str(EVENT_FATES[event])
static func _membership(order: String, event: String) -> String:
	if order == "adoption_availability" \
			and event in ["adoption", "reclass_pet"]:
		return ("leaves fulfilled: adoption is what the "
			+ "availability order asked for; the member "
			+ "reference tombstones, never re-offered")
	return str(EVENT_MEMBERSHIP[event])
static func tuple_for(order: String, event: String) -> Dictionary:
	if not (order in ORDERS) or not (event in EVENTS):
		return {}
	var fate := _fate(order, event)
	return {
		"entity_class": "bulk livestock order member",
		"identity_key_form": "stable integer animal ID, "
			+ "never name, category row, position or index",
		"transition": event,
		"heir_rule": "no heir: no newborn, adoptee, "
			+ "namesake or same-slot replacement inherits "
			+ "membership; explicit addition or a new "
			+ "order is the only entry after issuance",
		"reference_class": order,
		"fate": fate,
		"binding_form": "individual ID snapshot plus "
			+ "explicit additions; never a category query "
			+ "re-evaluated per tick",
		"capture_moment": "issuance tick; additions capture "
			+ "at their own addition tick",
		"membership": _membership(order, event),
		"cancellation_identity": "cancel names one "
			+ "constituent order ID; merging category rows "
			+ "on screen never merges orders, and cancel "
			+ "kills only the named constituent",
		"id_reuse_epoch": "animal and order IDs never "
			+ "reused, no epoch; executed and dropped "
			+ "member references tombstone or drop with "
			+ "notice, never re-point to a lookalike",
		"stale_presentation": "dropped/tombstoned members "
			+ "present as dropped with their reason, "
			+ "never as live members, never resolved by "
			+ "name or position to a namesake",
		"verify_row": "VERIFY-37.2-identity",
		"impossible": fate == "impossible",
		"label": "candidate interim project-chosen non-classic",
		"template_owner": TEMPLATE_OWNER,
		"surface": "order visibly contains its snapshot "
			+ "members by ID with per-animal marks (19.3); "
			+ "newcomers refused by the snapshot are shown "
			+ "unmarked in their category row; a merged "
			+ "row lists its constituent order IDs so "
			+ "cancel can name exactly one",
	}
static func census() -> Array:
	var rows := []
	for o in ORDERS:
		for e in EVENTS:
			rows.append(tuple_for(o, e))
	return rows
# Mechanical issuance. animals: dictionaries with id, name,
# species, class (livestock/pet/wild), sex, gelded.
# Only livestock bind (19.29 title gate); geld additionally
# binds males not already gelded. Duplicate IDs in the
# candidate list bind once. Order is a plain record the
# caller stores; this owner never mutates its inputs.
static func issue(order: String, order_id: int,
		animals: Array, tick: int) -> Dictionary:
	if not (order in ORDERS) or order_id <= 0:
		return {"ok": false, "reason": "unknown_order"}
	var ids: Array = []
	var refused: Array = []
	for a in animals:
		var id := int(a.get("id", 0))
		if id <= 0 or id in ids:
			continue
		if str(a.get("class", "livestock")) != "livestock":
			refused.append({"id": id,
				"reason": "not_livestock"})
			continue
		if order == "geld" and (str(a.get("sex", "")) != "M"
				or bool(a.get("gelded", false))):
			refused.append({"id": id,
				"reason": "geld_ineligible"})
			continue
		ids.append(id)
	ids.sort()
	return {"ok": true, "order": order, "order_id": order_id,
		"issued_tick": tick, "member_ids": ids,
		"executed_ids": [], "dropped": [],
		"refused_at_issue": refused, "cancelled": false}
# Explicit addition: the only post-issuance entry. Returns
# a new record; the original snapshot is never widened
# silently and a dropped member is not resurrected by it.
static func add_member(record: Dictionary, animal: Dictionary,
		tick: int) -> Dictionary:
	var out := record.duplicate(true)
	var id := int(animal.get("id", 0))
	if bool(out.get("cancelled", false)) or id <= 0:
		return {"ok": false, "reason": "cancelled_or_bad_id",
			"record": out}
	if id in out["member_ids"] or id in out["executed_ids"]:
		return {"ok": false, "reason": "already_member",
			"record": out}
	for d in out["dropped"]:
		if int(d["id"]) == id:
			return {"ok": false, "reason": "dropped_member",
				"record": out}
	if str(animal.get("class", "livestock")) != "livestock":
		return {"ok": false, "reason": "not_livestock",
			"record": out}
	out["member_ids"].append(id)
	out["member_ids"].sort()
	out["last_addition_tick"] = tick
	return {"ok": true, "record": out}
# Apply one membership event to one animal. Returns a new
# record plus the membership verdict for that animal.
# Events on non-members (birth, namesake rename) change
# nothing and capture nobody.
static func apply_event(record: Dictionary, animal: Dictionary,
		event: String) -> Dictionary:
	var out := record.duplicate(true)
	var id := int(animal.get("id", 0))
	var order := str(out.get("order", ""))
	if not (event in EVENTS) or order == "":
		return {"ok": false, "reason": "unknown_event",
			"record": out}
	var fate := _fate(order, event)
	if fate == "impossible":
		return {"ok": false, "reason": "impossible_transition",
			"fate": fate, "record": out}
	if not (id in out["member_ids"]):
		return {"ok": true, "member": false, "fate": fate,
			"captured": false, "record": out}
	if fate == "follow":
		return {"ok": true, "member": true, "fate": fate,
			"captured": false, "record": out}
	# drop with notice / tombstone: member leaves exactly
	# once, reason printed, never resolved to a lookalike.
	out["member_ids"].erase(id)
	out["dropped"].append({"id": id, "event": event,
		"fate": fate,
		"presentation": "dropped_with_notice"})
	return {"ok": true, "member": false, "fate": fate,
		"captured": false, "record": out}
# Partial execution: executed members leave the live set,
# the remainder keeps the identical binding form and IDs.
static func execute_member(record: Dictionary,
		animal_id: int) -> Dictionary:
	var out := record.duplicate(true)
	if not (animal_id in out["member_ids"]):
		return {"ok": false, "reason": "not_member",
			"record": out}
	out["member_ids"].erase(animal_id)
	out["executed_ids"].append(animal_id)
	out["executed_ids"].sort()
	return {"ok": true, "record": out}
# Screen merge is presentation only: constituents stay
# separate orders, each cancellable by its own ID.
static func merge_rows(records: Array) -> Dictionary:
	var constituents: Array = []
	var members: Array = []
	for r in records:
		constituents.append(int(r["order_id"]))
		for id in r["member_ids"]:
			if not (int(id) in members):
				members.append(int(id))
	constituents.sort()
	members.sort()
	return {"constituent_order_ids": constituents,
		"member_ids": members}
static func cancel_constituent(records: Array,
		order_id: int) -> Dictionary:
	var out: Array = []
	var killed := false
	for r in records:
		var rec: Dictionary = r.duplicate(true)
		if int(rec["order_id"]) == order_id \
				and not bool(rec.get("cancelled", false)):
			rec["cancelled"] = true
			rec["member_ids"] = []
			killed = true
		out.append(rec)
	return {"ok": killed, "records": out,
		"killed_order_id": order_id if killed else 0}
# Membership query against the current herd: members are
# snapshot IDs still present, each counted once however
# many names/category rows match; category newcomers are
# reported not_captured, never silently included.
static func membership(record: Dictionary,
		animals_now: Array) -> Dictionary:
	var present := {}
	for a in animals_now:
		present[int(a.get("id", 0))] = true
	var members: Array = []
	var missing: Array = []
	for id in record["member_ids"]:
		if present.has(int(id)):
			members.append(int(id))
		else:
			missing.append(int(id))
	var not_captured: Array = []
	for a in animals_now:
		var id := int(a.get("id", 0))
		if str(a.get("class", "livestock")) == "livestock" \
				and not (id in record["member_ids"]) \
				and not (id in record["executed_ids"]):
			var dropped := false
			for d in record["dropped"]:
				if int(d["id"]) == id:
					dropped = true
			if not dropped and not (id in not_captured):
				not_captured.append(id)
	members.sort()
	missing.sort()
	not_captured.sort()
	return {"members": members, "missing": missing,
		"not_captured": not_captured,
		"dropped": record["dropped"].duplicate(true)}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS.duplicate(),
		"template_owner": TEMPLATE_OWNER}
static func validate() -> Array:
	var e := []
	if census().size() != ORDERS.size() * EVENTS.size():
		e.append("census")
	for row in census():
		for k in ["entity_class", "identity_key_form",
				"transition", "heir_rule", "reference_class",
				"fate", "binding_form", "capture_moment",
				"membership", "cancellation_identity",
				"id_reuse_epoch", "stale_presentation",
				"verify_row", "label", "template_owner",
				"surface"]:
			if str(row.get(k, "")) == "":
				e.append("tuple " + k)
		if str(row["fate"]) not in FATE_VOCAB:
			e.append("fate vocabulary " + str(row["fate"]))
		if str(row["verify_row"]) != "VERIFY-37.2-identity":
			e.append("verify row")
	for o in ORDERS:
		var seen := {}
		for ev in EVENTS:
			seen[ev] = int(seen.get(ev, 0)) + 1
		if seen.size() != EVENTS.size():
			e.append("events " + o)
	return e
