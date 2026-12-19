extends RefCounted
## Prompt 19.32 sole owner: stock-count spatial/temporal
## grain -- the scale layer Prompt 19.16 leaves unruled.
## 19.16 owns what is counted and count age, 19.18 the
## uncertainty form, 19.20 the knowledge channel, 19.7/19.28
## white/red inclusion: cited, never restated. Scale-tier
## fields cite the Prompt 70.26 template (grain, cadence
## tier, materialisation/dematerialisation trigger, loss
## ledger, count-versus-individual boundary, conservation
## equation); cadence-tier values cite Prompt 14.37 and no
## rate is re-derived here; no rival tier vocabulary.
## Classic surface pinned by 19.7/19.11 genuine captures:
## grouped 91 category white/red counts, Tab single item
## rows, no locus breakdown and no as-of stamp on screen.
## Interim ruling: the counted set is loaded-embark
## individuals only (caravan goods physically on the embark
## count red per 19.7/19.28, never white); transit, abstract
## site-pool and other-site holdings are excluded, printed
## here rather than silently dropped. Counts refresh by live
## recount at read (19.16), so no stale snapshot exists.
## Every grain cell is interim, candidate, project-chosen,
## non-classic behind VERIFY-34.13-scale; consumers report
## PARTIAL naming it.
const REGISTER_IDS := ["VERIFY-34.13-scale"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE := "Prompt 70.26 scale-tier template cited"
const CADENCE_CITE := "Prompt 14.37 cadence tier cited"
const CLASSES := ["loaded_embark", "in_transit",
	"caravan_goods", "abstract_site_pool", "other_site"]
const TRANSITIONS := ["entering_embark", "leaving_embark",
	"entering_transit", "arriving_from_transit",
	"pooling_into_abstract", "materialising_from_abstract"]
# Representation per class at rest. No class inherits
# another class's grain by default.
const REST_REPR := {
	"loaded_embark": "full_individual",
	"in_transit": "full_individual_off_embark",
	"caravan_goods": "full_individual_foreign_title",
	"abstract_site_pool": "abstract_record_count",
	"other_site": "abstract_record_count",
}
# Counted in the fortress stocks total, per class.
const COUNTED := {
	"loaded_embark": "white_or_red_19.7",
	"in_transit": "excluded",
	"caravan_goods": "red_only_when_on_embark_19.28",
	"abstract_site_pool": "excluded",
	"other_site": "excluded",
}
const HAZARDS := [
	["transit_goods_counted_at_both_ends", "repaired",
		"one representation in exactly one locus; excluded in transit, counted only after arrival materialises on the embark"],
	["pool_goods_silently_included_or_excluded", "repaired",
		"abstract pool and other-site holdings explicitly excluded in COUNTED and auditable by locus, never folded into the total"],
	["stale_count_presented_as_current", "repaired",
		"live recount at read per 19.16; no snapshot, no as-of stamp invented on the classic surface"],
]
# Actions per consumer class: never one blanket flag.
const ACTIONS := {
	"player": {"include": "refused", "exclude": "refused",
		"refresh": "granted_by_opening_screen",
		"stamp_as_of": "refused_no_classic_surface",
		"audit_against_itemised": "granted_single_mode_19.11"},
	"manager_conditions": {"include": "refused",
		"exclude": "refused",
		"refresh": "granted_live_recount",
		"stamp_as_of": "refused",
		"audit_against_itemised": "refused_reads_displayed_count_19.16"},
	"kitchen_trade": {"include": "refused",
		"exclude": "refused",
		"refresh": "granted_live_recount",
		"stamp_as_of": "refused",
		"audit_against_itemised": "granted_reads_true_stock_19.16"},
}

static func census() -> Array:
	# 5 classes x 6 transitions = 30 rows. Transitions that
	# cannot reach a class are printed as explicitly absent,
	# never silently omitted.
	var out: Array = []
	for cls in CLASSES:
		for tr in TRANSITIONS:
			out.append(row_for(cls, tr))
	return out

static func _reachable(cls: String, tr: String) -> bool:
	match tr:
		"entering_embark":
			return cls in ["in_transit", "caravan_goods",
				"abstract_site_pool"]
		"leaving_embark":
			return cls in ["loaded_embark", "caravan_goods"]
		"entering_transit":
			return cls in ["loaded_embark", "caravan_goods",
				"other_site"]
		"arriving_from_transit":
			return cls == "in_transit"
		"pooling_into_abstract":
			return cls in ["loaded_embark", "other_site"]
		"materialising_from_abstract":
			return cls in ["abstract_site_pool", "other_site"]
	return false

static func row_for(cls: String, tr: String) -> Dictionary:
	if not CLASSES.has(cls) or not TRANSITIONS.has(tr):
		return {}
	var reach := _reachable(cls, tr)
	var before: String = REST_REPR[cls]
	var after := "absent_transition_cannot_reach_class"
	var trigger := "none_no_change"
	var remainder := "none"
	var loss := "no_fields_change_representation_unchanged"
	if reach:
		match tr:
			"entering_embark":
				after = "full_individual"
				trigger = "arrival_commits_on_loaded_embark_tile"
				remainder = "unarrived_remainder_stays_in_source_locus_counted_nowhere"
				loss = "identity_material_quality_flags_carried_locus_field_rewritten"
			"leaving_embark":
				after = "full_individual_off_embark"
				trigger = "departure_commits_off_embark_edge"
				remainder = "none_individual_moves_whole"
				loss = "all_fields_carried_counted_set_membership_lost"
			"entering_transit":
				after = "full_individual_off_embark"
				trigger = "carrier_departure_commits"
				remainder = "unshipped_remainder_stays_at_source_locus"
				loss = "all_fields_carried_excluded_from_both_end_totals"
			"arriving_from_transit":
				after = "full_individual"
				trigger = "carrier_arrival_commits_on_embark"
				remainder = "short_shipment_remainder_stays_in_transit_never_minted"
				loss = "all_fields_carried_counted_set_membership_gained"
			"pooling_into_abstract":
				after = "abstract_record_count"
				trigger = "site_abstraction_commits_off_loaded_embark"
				remainder = "unpooled_remainder_stays_individual"
				loss = "quality_wear_named_contaminant_decoration_lost_kind_material_count_kept"
			"materialising_from_abstract":
				after = "full_individual"
				trigger = "materialisation_commits_on_loaded_embark"
				remainder = "unmaterialised_remainder_stays_abstract_count_owner_pool"
				loss = "kind_material_count_sampled_at_trigger_lost_fields_not_restored"
	return {
		"class": cls, "transition": tr,
		"reachable": reach,
		"representation_before": before,
		"representation_after": after,
		# Full Prompt 70.26 tuple, cited not redefined.
		"grain": "tile_embark" if cls in ["loaded_embark",
			"caravan_goods"] else "site_or_civilisation",
		"cadence_tier": CADENCE_CITE + ":live_recount_at_read",
		"materialisation_trigger": trigger,
		"dematerialisation_trigger":
			"pooling_into_abstract" if tr ==
			"pooling_into_abstract" else "none_this_row",
		"loss_ledger": loss,
		"count_vs_individual_boundary":
			"individual_on_loaded_embark_count_elsewhere",
		"conservation_equation":
			"units_before_all_loci == units_after_all_loci",
		"counted_in_stocks": COUNTED[cls],
		"sampling_moment": trigger,
		"carried_fields": "stable_id_kind_material_unless_loss_ledger_says_lost",
		"remainder_fate": remainder,
		"actions": ACTIONS,
		"observable_surface":
			"stocks_total_white_red_only_no_locus_breakdown_no_as_of_stamp_19.11",
		"template": TEMPLATE,
		"interim": "candidate_interim_project_chosen_non_classic",
		"open_id": "VERIFY-34.13-scale",
	}

# --- Mechanical model: marked individuals in loci. State is
# {locus: [item dicts]}, pool loci may hold count records
# {kind, material, pool_count}. One entity, one locus.
static func audit(state: Dictionary) -> Dictionary:
	var ids: Array = []
	var units := 0
	var per_locus := {}
	for locus in state:
		var n := 0
		for it in state[locus]:
			if it.has("pool_count"):
				n += int(it["pool_count"])
			else:
				n += maxi(1, int(it.get("stack_count", 1)))
				ids.append(int(it["id"]))
		per_locus[locus] = n
		units += n
	var dup := false
	var seen := {}
	for i in ids:
		if seen.has(i):
			dup = true
		seen[i] = true
	return {"units": units, "ids": ids, "per_locus": per_locus,
		"duplicated": dup}

static func counted_units(state: Dictionary) -> Dictionary:
	# Loaded embark white/red per 19.7 inclusion; caravan on
	# embark red; transit/pool/other-site excluded.
	var white := 0
	var red := 0
	for it in state.get("loaded_embark", []):
		var q := maxi(1, int(it.get("stack_count", 1)))
		if bool(it.get("forbidden", false)) or \
				bool(it.get("named", false)):
			red += q
		else:
			white += q
	for it in state.get("caravan_goods", []):
		if bool(it.get("on_embark", false)):
			red += maxi(1, int(it.get("stack_count", 1)))
	return {"white": white, "red": red, "total": white + red}

static func move(state: Dictionary, item_id: int,
		to_locus: String) -> Dictionary:
	# Move one marked individual between loci atomically:
	# removed from source and added to destination in the
	# same commit, so it is never observable in two loci.
	if not CLASSES.has(to_locus):
		return {"ok": false, "reason": "unknown_locus"}
	var before := audit(state)
	for locus in state:
		var arr: Array = state[locus]
		for i in arr.size():
			var it: Dictionary = arr[i]
			if not it.has("pool_count") and \
					int(it.get("id", -1)) == item_id:
				if locus == to_locus:
					return {"ok": false,
						"reason": "already_there"}
				arr.remove_at(i)
				if not state.has(to_locus):
					state[to_locus] = []
				state[to_locus].append(it)
				var after := audit(state)
				return {"ok": true, "from": locus,
					"to": to_locus,
					"conserved": before["units"] ==
						after["units"] and
						not after["duplicated"]}
	return {"ok": false, "reason": "not_found"}

static func materialise(state: Dictionary, kind: String,
		material: String, qty: int, first_id: int) -> Dictionary:
	# Pool count -> individuals; remainder stays pooled.
	# Refuses overshoot: never mints units.
	for locus in ["abstract_site_pool", "other_site"]:
		for rec in state.get(locus, []):
			if rec.has("pool_count") and \
					str(rec["kind"]) == kind and \
					str(rec["material"]) == material:
				if qty <= 0 or qty > int(rec["pool_count"]):
					return {"ok": false,
						"reason": "overshoot_refused"}
				var before := audit(state)
				rec["pool_count"] = int(rec["pool_count"]) - qty
				if not state.has("loaded_embark"):
					state["loaded_embark"] = []
				for k in qty:
					state["loaded_embark"].append(
						{"id": first_id + k, "kind": kind,
						"material": material})
				var after := audit(state)
				return {"ok": true,
					"remainder": int(rec["pool_count"]),
					"conserved": before["units"] ==
						after["units"]}
	return {"ok": false, "reason": "no_pool_record"}

static func pool(state: Dictionary, item_id: int) -> Dictionary:
	# Individual -> abstract count; lossy per loss ledger.
	var before := audit(state)
	for locus in ["loaded_embark", "other_site"]:
		var arr: Array = state.get(locus, [])
		for i in arr.size():
			var it: Dictionary = arr[i]
			if not it.has("pool_count") and \
					int(it.get("id", -1)) == item_id:
				arr.remove_at(i)
				if not state.has("abstract_site_pool"):
					state["abstract_site_pool"] = []
				var q := maxi(1, int(it.get("stack_count", 1)))
				var merged := false
				for rec in state["abstract_site_pool"]:
					if rec.has("pool_count") and \
							str(rec["kind"]) == str(it["kind"]) \
							and str(rec["material"]) == \
							str(it.get("material", "")):
						rec["pool_count"] = \
							int(rec["pool_count"]) + q
						merged = true
				if not merged:
					state["abstract_site_pool"].append(
						{"kind": it["kind"],
						"material": it.get("material", ""),
						"pool_count": q})
				var after := audit(state)
				return {"ok": true,
					"conserved": before["units"] ==
						after["units"],
					"identity_lost": true}
	return {"ok": false, "reason": "not_found"}

static func validate() -> Array:
	var bad: Array = []
	var rows := census()
	if rows.size() != 30:
		bad.append("census_size")
	for r in rows:
		for f in ["grain", "cadence_tier",
				"materialisation_trigger",
				"dematerialisation_trigger", "loss_ledger",
				"count_vs_individual_boundary",
				"conservation_equation", "counted_in_stocks",
				"remainder_fate", "observable_surface"]:
			if str(r.get(f, "")) == "":
				bad.append("empty_" + f)
		if r["actions"].size() != 3:
			bad.append("actions")
	if HAZARDS.size() != 3:
		bad.append("hazards")
	return bad
