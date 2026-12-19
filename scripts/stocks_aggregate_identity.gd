extends RefCounted
## Prompt 19.19 sole owner: stocks aggregate identity for named
## items, stacks and cited items. Classic form (genuine stocks
## capture crop-20/24, 19.7/19.11): grouped mode is the 91
## category counts only -- there is NO separate named/artifact
## grouped row, an artifact weapon folds into Weapons; Tab single
## mode replaces the list with individual item rows (19.11) where
## z/v zoom/view that item (19.5). So named/artifact exemption is
## single-mode only, printed per class below; inventing a grouped
## named row would make a veteran tell instantly. Aggregation key
## is category+kind+material+ID class citing 19.12/20.14, never
## display name: same-name distinct items stay distinct rows.
## Merge/split survivor, split inheritance and dangling form are
## interim, project-chosen, non-classic behind
## VRF-19.19-stocks-identity; consumers report PARTIAL.
const Agg19 = preload("res://scripts/stocks_aggregation.gd")
const REGISTER_IDS := ["VRF-19.19-stocks-identity"]
const OPEN_IDS := REGISTER_IDS
# class, grouped fate, single fate, find/zoom consequence
const CLASS_ROWS := [
	["artifact", "folded_into_category_count", "own_row_by_stable_id",
		"Tab single then z/v on its row"],
	["named", "folded_into_category_count", "own_row_by_stable_id",
		"Tab single then z/v on its row"],
	["renamed", "folded_into_category_count", "own_row_by_stable_id",
		"rename changes label only, never key or count"],
	["stack", "units_folded_into_category_count",
		"one_row_per_stack_id", "z/v lands on the stack item"],
	["ordinary", "folded_into_category_count", "own_row_by_stable_id",
		"Tab single then z/v on its row"],
]
# fate tuple per event: rename, merge, split, transform,
# death/destruction, culling. Keyed by stable ID (20.14 cited).
const FATE_ROWS := [
	["rename", "same_id_same_key_label_only"],
	["merge", "lower_stable_id_survives_other_tombstoned_merged_into"],
	["split", "original_keeps_id_product_fresh_id_no_inherited_flags"],
	["transform", "same_id_unless_consumed_then_tombstone"],
	["destroyed_consumed_melted_stolen_removed",
		"tombstone_dangles_refused_never_successor"],
	["culling", "tombstone_dangles_refused_never_successor"],
]
static func id_class(it: Dictionary) -> String:
	if bool(it.get("artifact", false)) \
			or str(it.get("artifact_name", "")) != "" \
			or str(it.get("kind", "")) == "artifact":
		return "artifact"
	if str(it.get("item_name", it.get("named_name", ""))) != "" \
			or bool(it.get("named", false)):
		return "named"
	if int(it.get("stack_count", it.get("count", 1))) > 1:
		return "stack"
	return "ordinary"
static func aggregation_key(it: Dictionary) -> String:
	# Never the display name: two "iron sword" rows, or a renamed
	# sword, cannot merge or split an aggregate by label.
	var kc := id_class(it)
	if kc == "named":
		kc = "ordinary"  # rename never splits/merges an aggregate
	return "%s|%s|%s|%s" % [Agg19.primary_category(it),
		str(it.get("kind", it.get("type", ""))).to_lower(),
		str(it.get("material", "")).to_lower(), kc]
static func display_label(it: Dictionary) -> String:
	var art := str(it.get("artifact_name", ""))
	if art != "":
		return art
	var nm := str(it.get("item_name", it.get("named_name", "")))
	if nm != "":
		return nm
	return str(it.get("name", it.get("kind", "item")))
static func composition(items: Array) -> Dictionary:
	# Assertable surface (6.14): category counts reconcile item
	# by item against underlying stable IDs; nothing lost/doubled.
	var agg: Dictionary = Agg19.aggregate(items)
	var by_id := {}
	var units := 0
	for it in items:
		by_id[int(it.get("id", 0))] = aggregation_key(it)
		units += maxi(1, int(it.get("stack_count",
			it.get("count", 1))))
	var listed := 0
	for r in agg["rows"]:
		listed += (r["item_ids"] as Array).size()
	return {"rows": agg["rows"], "grand_total": agg["grand_total"],
		"units": units, "keys_by_id": by_id,
		"listed_ids": listed,
		"unassigned_ids": agg["unassigned_ids"],
		"reconciles": int(agg["grand_total"]) == units
			and listed + (agg["unassigned_ids"] as Array).size()
				== items.size()}
static func single_rows(items: Array, category_label: String) -> Array:
	# One row per stable ID in the category, same-name items as
	# separate identical rows; stack row carries its unit qty.
	var out := []
	var ordered := items.duplicate()
	ordered.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return int(a.get("id", 0)) < int(b.get("id", 0)))
	for it in ordered:
		if Agg19.primary_category(it) != category_label:
			continue
		out.append({"id": int(it.get("id", 0)),
			"label": display_label(it),
			"key": aggregation_key(it), "id_class": id_class(it),
			"qty": maxi(1, int(it.get("stack_count",
				it.get("count", 1)))),
			"forbidden": bool(it.get("forbidden", false)),
			"dump": bool(it.get("dump", false)),
			"melt": bool(it.get("melt", false)),
			"hide": bool(it.get("hide", false))})
	return out
static func rename(it: Dictionary, new_name: String) -> Dictionary:
	var out := it.duplicate()
	out["item_name"] = new_name
	out["named"] = true
	return {"item": out, "id": int(it.get("id", 0)),
		"key_before": aggregation_key(it),
		"key_after": aggregation_key(out),
		"category": Agg19.primary_category(out)}
static func merge_stacks(a: Dictionary, b: Dictionary) -> Dictionary:
	# Named/artifact/decorated identity never merges away; unlike
	# kind/material/quality/flags refuse rather than launder.
	for it in [a, b]:
		if id_class(it) in ["artifact", "named"] \
				or str(it.get("decoration", "")) != "":
			return {"ok": false, "reason": "identity_exempt"}
	if str(a.get("kind", "")) != str(b.get("kind", "")) \
			or str(a.get("material", "")) != str(b.get("material", "")) \
			or int(a.get("quality", 0)) != int(b.get("quality", 0)):
		return {"ok": false, "reason": "unlike_stack"}
	for f in ["forbidden", "dump", "melt", "hide"]:
		if bool(a.get(f, false)) != bool(b.get(f, false)):
			return {"ok": false, "reason": "unlike_flags"}
	var keep: Dictionary = a if int(a.get("id", 0)) \
		<= int(b.get("id", 0)) else b
	var gone: Dictionary = b if keep == a else a
	var merged := keep.duplicate()
	merged["stack_count"] = maxi(1, int(a.get("stack_count",
		a.get("count", 1)))) + maxi(1, int(b.get("stack_count",
		b.get("count", 1))))
	return {"ok": true, "item": merged,
		"survivor_id": int(keep.get("id", 0)),
		"tombstone": {"id": int(gone.get("id", 0)),
			"fate": "merged_into",
			"into": int(keep.get("id", 0))}}
static func split_stack(it: Dictionary, qty: int,
		new_id: int) -> Dictionary:
	var total := maxi(1, int(it.get("stack_count",
		it.get("count", 1))))
	if qty <= 0 or qty >= total or new_id <= 0 \
			or new_id == int(it.get("id", 0)):
		return {"ok": false, "reason": "bad_split"}
	if id_class(it) in ["artifact", "named"]:
		return {"ok": false, "reason": "identity_exempt"}
	var keep := it.duplicate()
	keep["stack_count"] = total - qty
	var product := it.duplicate()
	product["id"] = new_id
	product["stack_count"] = qty
	# Product inherits no references, forbids or claims of the
	# whole stack; only kind/material/quality identity carries.
	for f in ["forbidden", "dump", "melt", "hide", "claimed_by",
			"job_id", "owner"]:
		product.erase(f)
	return {"ok": true, "kept": keep, "product": product,
		"kept_id": int(it.get("id", 0)), "product_id": new_id}
static func resolve_reference(cited_id: int, items: Array,
		tombstones: Array, entitled: bool = false) -> Dictionary:
	# Zoom/reference keyed by stable ID only. A destroyed cited
	# item dangles and refuses; it never lands on a same-name or
	# same-type successor, and last-known location is disclosed
	# only when entitled.
	for it in items:
		if int(it.get("id", 0)) == cited_id:
			return {"ok": true, "zoom_id": cited_id,
				"form": "live_item",
				"pos": [int(it.get("x", 0)), int(it.get("y", 0)),
					int(it.get("z", 0))]}
	for t in tombstones:
		if int(t.get("id", 0)) == cited_id:
			var out := {"ok": false, "zoom_id": 0,
				"successor_id": 0, "form": "refused_dangling",
				"fate": str(t.get("fate", "destroyed"))}
			if entitled and t.has("last_pos"):
				out["last_known_pos"] = t["last_pos"]
			return out
	return {"ok": false, "zoom_id": 0, "successor_id": 0,
		"form": "refused_dangling", "fate": "unknown"}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS}
static func validate() -> Array:
	var e := []
	if CLASS_ROWS.size() != 5:
		e.append("classes5")
	if FATE_ROWS.size() != 6:
		e.append("fates6")
	for r in CLASS_ROWS:
		if "own_row" not in str(r[2]) \
				and "one_row" not in str(r[2]):
			e.append("single exemption missing " + str(r[0]))
	if Agg19.table().size() != 91:
		e.append("categories cited 19.12")
	return e
