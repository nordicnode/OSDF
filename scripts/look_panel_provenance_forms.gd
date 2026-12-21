class_name LookPanelProvenanceForms
extends RefCounted
## Prompt 15.26 sole owner: look-panel provenance
## forms. Host Prompt 15.25 cited, none restated.
## Provenance template Prompt 70.43 (a-N36) cited
## (thing and provenance classes, origin event and
## originator/source attribution, derivation chain
## steps with per-step source, copied-versus-original
## status and copy generation, inherited-versus-
## acquired traits/state with inheritance source,
## provenance loss points and forgery forms with
## detection, lineage persistence across save/load/
## retire/transform/transfer/mode-transfer, unknown/
## unattributable provenance representation, VERIFY
## status per row), never redefined; registers
## 140.28/444.25 by label only. Built before 70.43
## lands, rows are interim and report PARTIAL naming
## 70.43.
## PARTIAL naming VERIFY-48.21-15-26-provenance: no
## staged genuine 0.47.05 observation pins where a
## displayed value came from, whether it is an
## original observation or a copied/stale summary, or
## what lineage survives save/transform/transfer, and
## no remembered classic behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## every listed entry derives from a named underlying
## object through a stated derivation chain with the
## knowledge source that entitles the display, a
## direct observation being original at copy
## generation zero and a copied summary copied at
## generation one or more, never the two collapsed;
## a stack summary names its member objects and the
## aggregation step, inherits member traits such as
## material and quality from its members and acquires
## totals and counts by aggregation, mixed-provenance
## stacks keeping every member derivation instead of
## one blended source, and identical displayed values
## never collapse distinct underlying objects, whose
## identities stay rowed separately; inspection
## attributes each displayed value to the inspected
## thing and its source record, derived values naming
## their derivation instead of posing as raw fact and
## cached or stale values labelled copied or stale,
## never current; refresh re-derives what it reads
## afresh as original and carries the rest as copies
## at the next copy generation, a carried copy whose
## contents version moved being detected and shown as
## a stale copy, never masquerading as current fact
## and never silently carrying provenance it did not
## re-derive; unknown or unattributable values print
## unknown with the missing source named, never
## backfilled from neighbouring entries; provenance
## that was recorded and is gone is loss, distinct
## from provenance never recorded, which is unknown,
## and a claimed source contradicting the derivation
## chain is forged attribution, distinct from genuine
## descent; lineage persists exactly as rowed across
## save, load, retire, transform, transfer and mode
## transfer, loss staying loss and unknown staying
## unknown, no boundary granting a new origin or
## resetting a copy to original. Copied, inherited,
## forged and lost stay distinct, never merged
## without a row.
const SURFACES := ["tile_contents_listing",
	"stack_summaries", "creature_item_inspection",
	"panel_refresh"]
const FORMS := ["origin_derivation_chain",
	"source_attribution", "copied_vs_original",
	"inherited_vs_acquired", "provenance_loss_forgery",
	"lineage_persistence"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
# Rowed crossings; every other crossing is impossible
# because it would collapse a distinction the census
# exists to keep (a listing entry has no traits of
# its own to inherit or acquire, traits belong to the
# underlying object or the aggregate; refresh
# originates nothing and carries copies, it does not
# inherit traits).
const ROWED := {
	"tile_contents_listing": ["origin_derivation_chain",
		"source_attribution", "copied_vs_original",
		"provenance_loss_forgery",
		"lineage_persistence"],
	"stack_summaries": ["origin_derivation_chain",
		"source_attribution", "copied_vs_original",
		"inherited_vs_acquired",
		"provenance_loss_forgery",
		"lineage_persistence"],
	"creature_item_inspection": [
		"origin_derivation_chain", "source_attribution",
		"copied_vs_original", "inherited_vs_acquired",
		"provenance_loss_forgery",
		"lineage_persistence"],
	"panel_refresh": ["source_attribution",
		"copied_vs_original", "provenance_loss_forgery",
		"lineage_persistence"],
}
const THING_CLASS := {
	"tile_contents_listing": "thing is one displayed listing entry; provenance class is entry derivation from one underlying object on the tile",
	"stack_summaries": "thing is one displayed stack summary value; provenance class is aggregate derivation from the member objects through one aggregation step",
	"creature_item_inspection": "thing is one displayed inspection value; provenance class is value attribution to the inspected creature or item and its source record",
	"panel_refresh": "thing is one displayed value after refresh; provenance class is re-derived original versus carried copy of the prior display",
}
const ORIGIN := {
	"tile_contents_listing": "origin event is the observation of the underlying object on the tile; originator is that object, attributed by identity, never by neighbouring entries",
	"stack_summaries": "origin events are the member objects entering the stack; originators are the members, attributed individually even when the summary shows one value",
	"creature_item_inspection": "origin event is the state of the inspected thing in its source record; originator is the inspected creature or item itself",
	"panel_refresh": "no origin, stated in words: refresh originates nothing, it re-derives from the underlying objects or carries a copy; claiming a refresh origin would invent descent",
}
const DERIVATION := {
	"tile_contents_listing": "derivation chain is underlying object, then observation, then listing entry, each step with its source: the object identity, the knowledge source entitling the display, and the panel listing",
	"stack_summaries": "derivation chain is member objects, then the aggregation step, then the summary value, each step with its source: member identities, the aggregation rule, and the panel summary; mixed-provenance stacks keep one chain per member",
	"creature_item_inspection": "derivation chain is source record, then any derivation step, then the displayed value, each step with its source; a derived value names its derivation, a raw value names its record field",
	"panel_refresh": "derivation chain is prior display or fresh observation, then refresh, then the standing display, each step with its source: re-derived values chain to the underlying objects, carried values chain to the prior display",
}
const ATTRIBUTION := {
	"tile_contents_listing": "source attribution names the underlying object and the knowledge source that entitles showing it; an entry with no object or no knowledge source is unknown with the missing source named",
	"stack_summaries": "source attribution names every member object and the aggregation step; a summary value is attributed to its members and aggregation together, never to the stack alone as if raw",
	"creature_item_inspection": "source attribution names the inspected thing and its source record per displayed value; no value is attributed to a neighbouring creature or item",
	"panel_refresh": "source attribution names, per value, whether refresh re-derived it from the underlying objects or carried it from the prior display, with the refresh sequence",
}
const COPY_STATUS := {
	"tile_contents_listing": "a direct observation entry is original at copy generation zero; an entry taken from a copied summary is copied at generation one or more and labelled copied, never shown as direct observation",
	"stack_summaries": "member values are originals of their objects; the summary value is a derived copy of the members at generation one, labelled derived, never a raw member fact",
	"creature_item_inspection": "a value read from the source record is original; a cached value is copied at its generation and a stale value is a stale copy, each labelled, none presented as a fresh observation",
	"panel_refresh": "re-derived values are original at generation zero; carried values are copies at the prior generation plus one; a carried copy after the contents version moved is a stale copy, detected and labelled, never current fact",
}
const INHERITED := {
	"tile_contents_listing": "no inherited-versus-acquired row, stated in words: a listing entry has no traits of its own; traits belong to the underlying object under inspection or to the aggregate under stack summaries",
	"stack_summaries": "the summary inherits material, quality and kind from its members, with the members as inheritance source, and acquires total quantity and member count by aggregation; inherited and acquired fields are rowed separately",
	"creature_item_inspection": "displayed traits inherited from the thing itself, such as material or species, name the thing as inheritance source; values acquired or computed since, such as wear or a derived total, name their acquiring step",
	"panel_refresh": "no inherited-versus-acquired row, stated in words: refresh carries copies or re-derives originals; calling a carried copy inherited would collapse copy status into trait inheritance",
}
const LOSS_FORGERY := {
	"tile_contents_listing": "provenance loss point is an entry whose underlying object identity was recorded and is gone, shown as loss; forgery is an entry claiming an object its derivation chain does not reach, detected by chain-versus-claim mismatch; neither is unknown, which is provenance never recorded",
	"stack_summaries": "provenance loss point is a summary whose member list was recorded and is gone, shown as loss with the total unattributable; forgery is a total claiming members the aggregation never summed, detected by recomputing from the rowed members",
	"creature_item_inspection": "provenance loss point is a displayed value whose source record was recorded and is gone, shown as loss; forgery is a value claiming a source record its chain does not reach, detected by attribution-versus-chain mismatch",
	"panel_refresh": "provenance loss point is a carried value whose prior-display chain was recorded and is gone, shown as loss, never as re-derived; forgery is a carried copy claiming fresh re-derivation, detected by copy generation and refresh sequence",
}
const LINEAGE := {
	"tile_contents_listing": "lineage persists across save, load, retire, transform, transfer and mode transfer exactly as rowed: the entry still derives from its object, a copy stays a copy at its generation, loss stays loss and unknown stays unknown; no boundary grants a new origin",
	"stack_summaries": "lineage persists across save, load, retire, transform, transfer and mode transfer exactly as rowed: member derivations and the aggregation step survive, a transformed or transferred stack keeps its member chains, and rowed loss is represented as loss, never silent continuity",
	"creature_item_inspection": "lineage persists across save, load, retire, transform, transfer and mode transfer exactly as rowed: value attribution to the thing and its record survives, inherited stays inherited and acquired stays acquired, ungranted outcomes are not invented at boundaries",
	"panel_refresh": "lineage persists across save, load, retire, transform, transfer and mode transfer exactly as rowed: copy generations are not reset by a boundary, a stale copy does not become current by saving, and a reopened panel re-derives or labels its copies",
}
const UNKNOWN := {
	"tile_contents_listing": "unknown representation: the entry prints unknown with the missing source named, underlying object or knowledge source, never backfilled from neighbouring entries",
	"stack_summaries": "unknown representation: the summary prints unknown with the missing member or aggregation source named, never backfilled from a neighbouring stack",
	"creature_item_inspection": "unknown representation: the value prints unknown with its missing source record or derivation named, never backfilled from another field or another thing",
	"panel_refresh": "unknown representation: the value prints unknown with the missing re-derivation or prior-display source named, never silently carried as if attributed",
}
const HAZARDS := [
	{"hazard": "stale copied summaries masquerading as current observation", "ruling": "repaired interim project-chosen non-classic: copied entries carry copy generation and a copied label, and a carried copy after the contents version moved is detected and shown as a stale copy, never current fact; VERIFY-48.21-15-26-provenance"},
	{"hazard": "aggregated values presented as raw facts without derivation", "ruling": "repaired interim project-chosen non-classic: a stack summary names its member objects and aggregation step, inherits member traits and acquires totals by aggregation, the total labelled derived; VERIFY-48.21-15-26-provenance"},
	{"hazard": "identical displayed values collapsing distinct underlying objects", "ruling": "repaired interim project-chosen non-classic: underlying object identities stay rowed separately per entry and per stack member even when displayed values are identical; VERIFY-48.21-15-26-provenance"},
	{"hazard": "refresh silently carrying over provenance it did not re-derive", "ruling": "repaired interim project-chosen non-classic: refresh rows state per value what was re-derived as original and what was carried as a copy at the next generation, with refresh sequence; VERIFY-48.21-15-26-provenance"},
]
# One listing entry derived from its underlying object.
static func derive_entry(object_id: String,
		knowledge_source: String,
		kind: String) -> Dictionary:
	if object_id.is_empty() \
			or knowledge_source.is_empty():
		return {"verdict": "unknown",
			"missing_source": "underlying_object" \
				if object_id.is_empty() \
				else "knowledge_source",
			"backfilled": false,
			"presented_as_current": false}
	if kind == "direct_observation":
		return {"verdict": "derived",
			"status": "original", "copy_generation": 0,
			"object": object_id,
			"knowledge_source": knowledge_source,
			"chain": ["object:" + object_id,
				"observation:" + knowledge_source,
				"listing_entry"],
			"label_kind": "interim project-chosen non-classic"}
	if kind == "copied_summary":
		return {"verdict": "derived",
			"status": "copied", "copy_generation": 1,
			"object": object_id,
			"knowledge_source": knowledge_source,
			"chain": ["object:" + object_id,
				"summary_copy:" + knowledge_source,
				"listing_entry"],
			"presented_as_observation": false,
			"label_kind": "interim project-chosen non-classic"}
	return {"verdict": "unrowed"}
# Stack summary provenance: members, aggregation,
# inherited versus acquired, mixed provenance kept.
static func stack_provenance(members: Array,
		aggregation: String) -> Dictionary:
	if members.is_empty() or aggregation.is_empty():
		return {"verdict": "unknown",
			"missing_source": "member_objects" \
				if members.is_empty() \
				else "aggregation_step",
			"backfilled": false}
	var ids: Array = []
	var chains: Array = []
	var sources := {}
	var generations := {}
	var total := 0
	for m in members:
		var id := String(m.get("id", ""))
		if id.is_empty() \
				or int(m.get("qty", 0)) <= 0:
			return {"verdict": "unrowed"}
		ids.append(id)
		chains.append("member:" + id + " via " \
			+ String(m.get("source", "unknown")))
		sources[String(m.get("source", ""))] = true
		generations[int(m.get(
			"copy_generation", 0))] = true
		total += int(m["qty"])
	return {"verdict": "derived", "status": "copied",
		"copy_generation": 1,
		"member_ids": ids, "member_chains": chains,
		"aggregation": aggregation,
		"inherited_fields": ["material", "quality",
			"kind"],
		"inheritance_source": "member_objects",
		"acquired_fields": ["total_quantity",
			"member_count"],
		"total_quantity": total,
		"mixed_provenance": sources.size() > 1 \
			or generations.size() > 1,
		"distinct_objects_collapsed": 0,
		"presented_as_raw": false,
		"label_kind": "interim project-chosen non-classic"}
# One inspection value attributed to its source.
static func inspect_value(entity_id: String,
		field: String, kind: String,
		source_record: String,
		derivation: String) -> Dictionary:
	if entity_id.is_empty() or field.is_empty() \
			or source_record.is_empty():
		return {"verdict": "unknown",
			"missing_source": "source_record",
			"backfilled": false}
	match kind:
		"raw":
			return {"verdict": "attributed",
				"status": "original",
				"copy_generation": 0,
				"entity": entity_id, "field": field,
				"source_record": source_record,
				"presented_as_current": true}
		"derived":
			if derivation.is_empty():
				return {"verdict": "unknown",
					"missing_source": "derivation",
					"backfilled": false,
					"presented_as_raw": false}
			return {"verdict": "attributed",
				"status": "derived",
				"copy_generation": 1,
				"entity": entity_id, "field": field,
				"source_record": source_record,
				"derivation": derivation,
				"presented_as_raw": false}
		"cached":
			return {"verdict": "attributed",
				"status": "copied",
				"copy_generation": 1,
				"entity": entity_id, "field": field,
				"source_record": source_record,
				"presented_as_current": false}
		"stale":
			return {"verdict": "attributed",
				"status": "stale_copy",
				"copy_generation": 1,
				"entity": entity_id, "field": field,
				"source_record": source_record,
				"presented_as_current": false}
	return {"verdict": "unrowed"}
# Refresh: re-derived originals versus carried copies;
# a carried copy after the version moved is stale.
static func refresh_provenance(prior_version: int,
		current_version: int, rederived: Array,
		carried: Array) -> Dictionary:
	if prior_version < 0 or current_version < 0:
		return {"verdict": "unrowed"}
	var out: Array = []
	for id in rederived:
		out.append({"id": String(id),
			"status": "original",
			"copy_generation": 0,
			"presented_as_current": true})
	var stale_copies := 0
	for c in carried:
		var gen := int(c.get("copy_generation", 0)) + 1
		var stale := prior_version != current_version
		if stale:
			stale_copies += 1
		out.append({"id": String(c.get("id", "")),
			"status": "stale_copy" if stale \
				else "copied",
			"copy_generation": gen,
			"presented_as_current": not stale,
			"masquerades_as_current": false})
	return {"verdict": "refreshed", "values": out,
		"stale_copies": stale_copies,
		"silently_carried": 0,
		"label_kind": "interim project-chosen non-classic"}
# Genuine descent versus forged attribution, loss
# versus unknown: four distinct outcomes.
static func classify_provenance(
		recorded_before: bool, present: bool,
		claimed_source: String,
		chain_source: String) -> Dictionary:
	if present and not claimed_source.is_empty() \
			and not chain_source.is_empty() \
			and claimed_source != chain_source:
		return {"verdict": "forged_attribution",
			"genuine_descent": false,
			"detected_by": "claim_vs_chain_mismatch"}
	if present:
		return {"verdict": "genuine",
			"genuine_descent": true}
	if recorded_before:
		return {"verdict": "provenance_loss",
			"unknown": false,
			"silent_continuity": false}
	return {"verdict": "unknown",
		"provenance_loss": false,
		"backfilled": false}
# Lineage across a boundary, preserved exactly.
static func lineage_boundary(status: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not ["original", "copied", "stale_copy",
			"derived", "provenance_loss",
			"unknown"].has(status):
		return {"verdict": "unrowed"}
	return {"verdict": "preserved", "status": status,
		"boundary": boundary,
		"new_origin_granted": false,
		"copy_reset_to_original": false,
		"loss_as_unknown": false,
		"unknown_as_continuity": false}
# Full 70.43 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "%s is a rowed provenance form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed provenance forms of this surface into another form" % [form, surface],
		"thing_provenance_classes": THING_CLASS[surface],
		"origin_event_attribution": ORIGIN[surface],
		"derivation_chain_per_step_source": DERIVATION[surface],
		"source_attribution": ATTRIBUTION[surface],
		"copied_vs_original_generation": COPY_STATUS[surface],
		"inherited_vs_acquired_source": INHERITED[surface],
		"loss_points_forgery_detection": LOSS_FORGERY[surface],
		"lineage_persistence": LINEAGE[surface],
		"unknown_unattributable": UNKNOWN[surface],
		"boundary": boundary,
		"identities": "panel, tile, stack, displayed-value, underlying-object and knowledge-source identities carried per row with refresh sequences and copy generations",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under provenance form %s across boundary %s exactly as rowed: each displayed value's underlying objects, aggregation and knowledge source, original-observation-versus-copied-or-stale status, and what refresh re-derives; identical rows present identical surfaces; interim never presented as classic; unrowed provenance shows no invented attribution" % [surface, form, boundary],
		"verify": "VERIFY-48.21-15-26-provenance",
		"interim_label": "interim project-chosen non-classic; Prompt 70.43 not yet landed"}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["reason",
						"thing_provenance_classes",
						"origin_event_attribution",
						"derivation_chain_per_step_source",
						"source_attribution",
						"copied_vs_original_generation",
						"inherited_vs_acquired_source",
						"loss_points_forgery_detection",
						"lineage_persistence",
						"unknown_unattributable",
						"boundary", "identities",
						"surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 63 or impossible != 9:
		e.append("census 63/9 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "copied_vs_original")["verdict"] \
			!= "unrowed" \
			or resolve("panel_refresh", "bogus")["verdict"] \
			!= "unrowed" \
			or resolve("panel_refresh",
				"copied_vs_original",
				"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# Entry derivation: original versus copied, unknown
	# names its missing source, never backfilled.
	var orig := derive_entry("item-1", "tile_look",
		"direct_observation")
	var copy := derive_entry("item-1", "summary",
		"copied_summary")
	if orig["status"] != "original" \
			or orig["copy_generation"] != 0 \
			or copy["status"] != "copied" \
			or copy["copy_generation"] != 1 \
			or copy["presented_as_observation"]:
		e.append("entry original/copied")
	var unk := derive_entry("", "tile_look",
		"direct_observation")
	if unk["verdict"] != "unknown" \
			or unk["missing_source"] \
				!= "underlying_object" \
			or unk["backfilled"]:
		e.append("entry unknown")
	if derive_entry("item-1", "tile_look",
			"guessed")["verdict"] != "unrowed":
		e.append("entry unrowed")
	# Stack: identical values keep distinct objects,
	# mixed provenance kept, total derived not raw.
	var stack := stack_provenance([
		{"id": "a", "qty": 5, "source": "tile_look",
			"copy_generation": 0},
		{"id": "b", "qty": 5, "source": "summary",
			"copy_generation": 1}], "sum_quantity")
	if stack["member_ids"] != ["a", "b"] \
			or stack["total_quantity"] != 10 \
			or not stack["mixed_provenance"] \
			or stack["distinct_objects_collapsed"] != 0 \
			or stack["presented_as_raw"] \
			or stack["inherited_fields"].is_empty() \
			or stack["acquired_fields"].is_empty():
		e.append("stack provenance")
	var uniform := stack_provenance([
		{"id": "a", "qty": 5, "source": "tile_look",
			"copy_generation": 0}], "sum_quantity")
	if uniform["mixed_provenance"]:
		e.append("stack uniform control")
	if stack_provenance([], "sum_quantity")["verdict"] \
			!= "unknown":
		e.append("stack unknown")
	# Inspection: raw original, derived names its
	# derivation, cached/stale never current.
	if inspect_value("dwarf-1", "name", "raw",
			"unit_record", "")["status"] != "original" \
			or inspect_value("dwarf-1", "total",
				"derived", "unit_record",
				"sum_of_parts")["presented_as_raw"] \
			or inspect_value("dwarf-1", "total",
				"derived", "unit_record",
				"")["verdict"] != "unknown" \
			or inspect_value("dwarf-1", "name",
				"cached", "unit_record",
				"")["presented_as_current"] \
			or inspect_value("dwarf-1", "name",
				"stale", "unit_record",
				"")["status"] != "stale_copy" \
			or inspect_value("dwarf-1", "name",
				"guessed", "unit_record",
				"")["verdict"] != "unrowed":
		e.append("inspect provenance")
	# Refresh: re-derived original, carried copy at the
	# next generation, stale after the version moved.
	var ref := refresh_provenance(7, 8, ["a"],
		[{"id": "b", "copy_generation": 1}])
	if ref["values"][0]["status"] != "original" \
			or ref["values"][1]["status"] \
				!= "stale_copy" \
			or ref["values"][1]["copy_generation"] != 2 \
			or ref["values"][1]["presented_as_current"] \
			or ref["stale_copies"] != 1 \
			or ref["silently_carried"] != 0:
		e.append("refresh stale copy")
	var ref_same := refresh_provenance(7, 7, [],
		[{"id": "b", "copy_generation": 0}])
	if ref_same["values"][0]["status"] != "copied" \
			or ref_same["stale_copies"] != 0:
		e.append("refresh same-version control")
	# Forged, genuine, loss and unknown stay distinct.
	if classify_provenance(true, true, "claimed",
			"actual")["verdict"] \
				!= "forged_attribution" \
			or classify_provenance(true, true,
				"actual", "actual")["verdict"] \
				!= "genuine" \
			or classify_provenance(true, false, "",
				"")["verdict"] \
				!= "provenance_loss" \
			or classify_provenance(false, false, "",
				"")["verdict"] != "unknown":
		e.append("forged/genuine/loss/unknown")
	# Lineage: every boundary preserves status exactly,
	# loss stays loss, no new origin granted.
	for b in ["save_load", "retire", "transform",
			"transfer", "mode_transfer"]:
		var lb := lineage_boundary("provenance_loss", b)
		if lb["status"] != "provenance_loss" \
				or lb["new_origin_granted"] \
				or lb["loss_as_unknown"]:
			e.append("lineage " + b)
	if lineage_boundary("copied", "save_load")[
			"copy_reset_to_original"] \
			or lineage_boundary("copied",
				"sideways")["verdict"] != "unrowed":
		e.append("lineage copy/unrowed")
	# Determinism.
	if str(stack_provenance([
			{"id": "a", "qty": 5, "source": "tile_look",
				"copy_generation": 0}],
			"sum_quantity")) != str(uniform):
		e.append("determinism")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
