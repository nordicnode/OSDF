class_name LookPanelEquivalenceForms
extends RefCounted
## Prompt 15.27 sole owner: look-panel equivalence
## forms. Host Prompt 15.26 cited, none restated.
## Equivalence template Prompt 70.44 (a-N36) cited
## (thing and equivalence classes, counts-as rule
## with its scope and purpose, fungible-versus-
## individual status, exact-versus-near-equivalence
## with the differing fields, substitution rules
## with per-substitution cost/loss, symmetry and
## transitivity of each equivalence relation citing
## round 44, equivalence-breaking events and their
## detection, equivalence persistence across save/
## load/retire/transform/transfer/mode-transfer,
## non-equivalence and unknown-equivalence
## representation, VERIFY status per row), never
## redefined; registers 140.29/444.26 by label only.
## Built before 70.44 lands, rows are interim and
## report PARTIAL naming 70.44.
## PARTIAL naming VERIFY-49.21-15-27-equivalence: no
## staged genuine 0.47.05 observation pins whether
## items or creatures shown as one stack or summary
## line count as equivalent, when a summary
## substitutes for individual inspection, or what
## quality, wear, ownership or state distinction a
## near-equivalent grouping loses, and no remembered
## classic behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## items share one listing line only when kind,
## quality, wear, ownership, forbidden state and
## contents all match exactly, that grouping being
## exact equivalence and fungibility for the listing
## purpose only; creatures are individuals and never
## share a line or count as fungible; same-kind
## things differing in quality, wear, ownership,
## forbidden state or contents are near-equivalent,
## the differing fields named, never interchangeable
## and never collapsed into exact; different kinds
## are non-equivalent; a stack summary substitutes
## for individual entries only with its distinction
## loss named, a worn, owned or forbidden member
## flagged in the summary and never hidden among
## equivalents, and the individual view recoverable
## by inspecting the members; inspecting a summary
## counts as inspecting a member only for fields
## identical across every member, never certifying
## every member's differing state; display
## equivalence is purpose-scoped to listing and
## summary display, granting nothing for hauling,
## use, ownership or value without its own row;
## exact equivalence is symmetric and transitive
## within its purpose, near-equivalence symmetric
## but not transitive, citing round 44; a member
## changing state, leaving, being taken or being
## forbidden breaks the grouping at refresh, which
## must re-form under these rows rather than persist
## by inertia; unknown equivalence stays unknown,
## never back-filled from resemblance; equivalence
## classes, counts-as scope and substitution terms
## persist exactly as rowed across save, load,
## retire, transform, transfer and mode transfer,
## broken staying broken and near never upgraded to
## exact by a boundary. Exact, near-equivalent,
## fungible, individual, non-equivalent and broken
## stay distinct, never merged without a row.
const SURFACES := ["tile_contents_listing",
	"stack_summaries", "creature_item_inspection",
	"panel_refresh"]
const FORMS := ["equivalence_class_fungibility",
	"counts_as_rule", "substitution_cost_loss",
	"near_vs_exact_equivalence",
	"equivalence_breaking_event",
	"equivalence_persistence"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
# Rowed crossings; every other crossing is impossible
# because it would collapse a distinction the census
# exists to keep (a listing line groups, it does not
# substitute a count for individual entries, that is
# the stack summary; inspection is of an individual
# thing or a summary, the equivalence class itself
# is formed at listing and summary; refresh breaks
# and re-forms groupings, it grants no substitution).
const ROWED := {
	"tile_contents_listing": [
		"equivalence_class_fungibility",
		"counts_as_rule", "near_vs_exact_equivalence",
		"equivalence_breaking_event",
		"equivalence_persistence"],
	"stack_summaries": [
		"equivalence_class_fungibility",
		"counts_as_rule", "substitution_cost_loss",
		"near_vs_exact_equivalence",
		"equivalence_breaking_event",
		"equivalence_persistence"],
	"creature_item_inspection": ["counts_as_rule",
		"substitution_cost_loss",
		"near_vs_exact_equivalence",
		"equivalence_breaking_event",
		"equivalence_persistence"],
	"panel_refresh": [
		"equivalence_class_fungibility",
		"counts_as_rule", "near_vs_exact_equivalence",
		"equivalence_breaking_event",
		"equivalence_persistence"],
}
const GROUPING_FIELDS := ["kind", "quality", "wear",
	"ownership", "forbidden", "contents"]
const CLASSES := {
	"tile_contents_listing": "thing is one displayed listing line; equivalence class is the set of items sharing that line because kind, quality, wear, ownership, forbidden state and contents all match exactly; creatures are individuals, each its own line, never a class",
	"stack_summaries": "thing is one displayed stack summary line; equivalence class is the member set the summary counts together, exact when every grouping field matches and near-equivalent when same-kind members differ in a named field",
	"creature_item_inspection": "no equivalence class row, stated in words: inspection is of one individual creature or item, or of a summary formed at listing or stack summary; forming a class at inspection would collapse the individual being inspected into its group",
	"panel_refresh": "thing is one standing grouping after refresh; equivalence class is the re-formed member set under the listing and summary rows, never the prior class carried by inertia",
}
const COUNTS_AS := {
	"tile_contents_listing": "counts-as rule: an item counts as a member of a listing line only for the listing purpose and only while every grouping field matches the line exactly; the scope is display on this tile, granting nothing for hauling, use, ownership or value",
	"stack_summaries": "counts-as rule: the summary count counts as the members for summary display only, within the named class and purpose; it does not count as the members for hauling, use, ownership or value unless a row grants that further purpose, and no row here does",
	"creature_item_inspection": "counts-as rule: inspecting the summary counts as inspecting a member only for fields identical across every member; for any differing field it does not count, and the member must be inspected individually",
	"panel_refresh": "counts-as rule re-evaluated at refresh: a member counts as grouped only if it still matches the class exactly, or as near-equivalent with its differing fields named; a member that changed state no longer counts as grouped under the old class",
}
const FUNGIBLE := {
	"tile_contents_listing": "exact-matched items are fungible for the listing purpose only, any one standing for the line; creatures and near-equivalent items are individual things, never fungible units",
	"stack_summaries": "exact members are fungible units within the summary count for display; near-equivalent members stay individual things summarised at a named loss, never fungible",
	"creature_item_inspection": "the inspected creature or item is an individual thing; summary fungibility, where rowed, never makes the inspected individual interchangeable with a member",
	"panel_refresh": "fungibility is re-derived with the re-formed class; a member whose state changed is an individual again until it exactly matches a class, never fungible by inertia",
}
const NEAR_EXACT := {
	"tile_contents_listing": "exact equivalence needs kind, quality, wear, ownership, forbidden state and contents all matching; same kind with any of those differing is near-equivalence with the differing fields named and a separate line; different kind is non-equivalence",
	"stack_summaries": "an exact summary loses no member distinction; a near-equivalent summary names every differing field it loses, quality, wear, ownership, forbidden state or contents, and flags worn, owned or forbidden members instead of hiding them",
	"creature_item_inspection": "inspection of an exact summary certifies only the identical fields; near-equivalence means the differing fields are exactly what summary inspection cannot certify per member",
	"panel_refresh": "a re-formed grouping is classified exact or near-equivalent afresh from current member fields, differing fields named; a grouping that was exact does not stay exact after a member changed",
}
const SUBSTITUTION := {
	"tile_contents_listing": "no substitution row, stated in words: a listing line groups exact matches, it does not substitute a count or summary for individual entries; substitution with cost and loss belongs to stack summaries and summary inspection",
	"stack_summaries": "substitution rule: the summary substitutes for individual entries for display, cost is the extra step to recover the individual view by inspecting members, loss is the named differing fields of a near-equivalent class, none for an exact class beyond member identity, which stays recoverable",
	"creature_item_inspection": "substitution rule: summary inspection substitutes for member inspection only on identical fields, cost is individual inspection for every differing field, loss if substituted anyway would be the differing quality, wear, ownership or state, which is therefore never substituted",
	"panel_refresh": "no substitution row, stated in words: refresh breaks and re-forms groupings, it substitutes nothing for individual entries; granting substitution at refresh would let a stale grouping stand in for changed members",
}
const SYMMETRY := {
	"tile_contents_listing": "exact listing equivalence is symmetric and transitive within the listing purpose, citing round 44; near-equivalence is symmetric but not transitive, differing fields accumulating through an intermediate, and neither extends to a further thing or purpose without its own row",
	"stack_summaries": "exact summary equivalence is symmetric and transitive within summary display, citing round 44; near-equivalent summarisation is symmetric but not transitive, and summary equivalence in one direction never makes members interchangeable for use or hauling",
	"creature_item_inspection": "summary-counts-as-member is not symmetric: inspecting the summary can count for identical member fields, inspecting one member never counts as inspecting the summary or the other members, citing round 44",
	"panel_refresh": "a re-formed exact class is symmetric and transitive within its purpose from the refresh onward, citing round 44; equivalence through the broken prior grouping does not chain across the breaking event",
}
const BREAKING := {
	"tile_contents_listing": "breaking events are a member changing quality, wear, ownership, forbidden state or contents, leaving the tile or being taken; detection is field comparison at listing, after which the member leaves the line for its own or a re-formed line",
	"stack_summaries": "breaking events are a member changing state, leaving the stack, being taken or being forbidden between summaries; detection is member-set and field comparison, after which the summary re-forms or splits, never summarising a departed member",
	"creature_item_inspection": "breaking event is a member changing state after summary inspection, so the summary no longer certifies even the formerly identical fields; detection is state comparison, and re-inspection is required",
	"panel_refresh": "breaking events named at refresh: a member changing state, leaving, being taken or being forbidden between refreshes; the former grouping is broken and must re-form under these rows rather than persist by inertia, a stale grouping never standing",
}
const PERSISTENCE := {
	"tile_contents_listing": "equivalence class, counts-as scope and fungibility persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a transformed or transferred item re-matches its class by its fields, near stays near and unknown stays unknown",
	"stack_summaries": "summary class, substitution cost and named distinction loss persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the breaking point prints; no boundary upgrades near-equivalence to exact",
	"creature_item_inspection": "which fields summary inspection counts for persists across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary grants no new certification of differing member fields",
	"panel_refresh": "a broken grouping stays broken across save, load, retire, transform, transfer and mode transfer until re-formed under these rows; saving does not heal a stale grouping into a current one",
}
const UNKNOWN := {
	"tile_contents_listing": "non-equivalence prints as separate lines; unknown equivalence, a grouping field missing, prints unknown with the missing field named, never back-filled from resemblance to a neighbouring line",
	"stack_summaries": "non-equivalent members print as separate summaries; unknown equivalence prints unknown with the missing field named and no summary substitution, never established interchangeability from resemblance",
	"creature_item_inspection": "unknown equivalence means summary inspection certifies nothing per member until the missing field is known; non-equivalent members are inspected individually",
	"panel_refresh": "unknown member state at refresh prints unknown equivalence and the grouping does not persist by inertia; broken equivalence prints broken, distinct from persisting and from unknown",
}
const HAZARDS := [
	{"hazard": "a summary line hiding a worn, owned or forbidden member among equivalents", "ruling": "repaired interim project-chosen non-classic: near-equivalent summaries name every differing field and flag worn, owned or forbidden members in the summary, never hiding them among equivalents; VERIFY-49.21-15-27-equivalence"},
	{"hazard": "grouped items treated as interchangeable for use or hauling", "ruling": "repaired interim project-chosen non-classic: display equivalence is purpose-scoped to listing and summary display, granting nothing for hauling, use, ownership or value without its own row; VERIFY-49.21-15-27-equivalence"},
	{"hazard": "inspection of a summary presented as inspection of every member", "ruling": "repaired interim project-chosen non-classic: summary inspection counts as member inspection only for fields identical across every member, differing fields requiring individual inspection; VERIFY-49.21-15-27-equivalence"},
	{"hazard": "a stale grouping persisting after a member changed state", "ruling": "repaired interim project-chosen non-classic: a member changing state, leaving, being taken or being forbidden breaks the grouping at refresh, which re-forms under these rows and never persists by inertia; VERIFY-49.21-15-27-equivalence"},
]
# Classify a pair: exact, near with differing fields,
# non-equivalent, individual creature, or unknown.
static func classify_pair(a: Dictionary,
		b: Dictionary) -> Dictionary:
	for m in [a, b]:
		if String(m.get("id", "")).is_empty():
			return {"verdict": "unknown_equivalence",
				"missing_field": "id",
				"backfilled": false,
				"interchangeable": false}
		for f in GROUPING_FIELDS:
			if not m.has(f):
				return {"verdict":
					"unknown_equivalence",
					"missing_field": f,
					"backfilled": false,
					"interchangeable": false}
	if String(a["id"]) == String(b["id"]):
		return {"verdict": "same_thing",
			"equivalence": "exact",
			"fungible": false, "individual": true}
	if bool(a.get("creature", false)) \
			or bool(b.get("creature", false)):
		return {"verdict": "non_equivalent",
			"reason": "creatures are individuals, never fungible or grouped",
			"fungible": false, "individual": true,
			"interchangeable": false}
	if String(a["kind"]) != String(b["kind"]):
		return {"verdict": "non_equivalent",
			"differing_fields": ["kind"],
			"fungible": false,
			"interchangeable": false}
	var differing: Array = []
	for f in GROUPING_FIELDS:
		if f != "kind" and a[f] != b[f]:
			differing.append(f)
	if differing.is_empty():
		return {"verdict": "exact_equivalent",
			"differing_fields": [],
			"fungible": true,
			"fungible_scope": "listing_display_only",
			"interchangeable_for_use": false,
			"interchangeable_for_hauling": false,
			"label_kind":
				"interim project-chosen non-classic"}
	return {"verdict": "near_equivalent",
		"differing_fields": differing,
		"fungible": false, "interchangeable": false,
		"separate_listing_line": true,
		"label_kind": "interim project-chosen non-classic"}
# Listing lines: exact items share, everyone else own.
static func listing_lines(members: Array) -> Dictionary:
	if members.is_empty():
		return {"verdict": "unrowed"}
	var lines: Array = []
	for m in members:
		var placed := false
		for line in lines:
			var first: Dictionary = line["members"][0]
			if classify_pair(first, m)["verdict"] \
					== "exact_equivalent":
				line["members"].append(m)
				placed = true
				break
		if not placed:
			lines.append({"members": [m]})
	var out: Array = []
	for line in lines:
		var ids: Array = []
		for m in line["members"]:
			ids.append(String(m.get("id", "")))
		out.append({"member_ids": ids,
			"count": ids.size(),
			"exact_group": ids.size() > 1})
	return {"verdict": "listed", "lines": out,
		"line_count": out.size(),
		"label_kind": "interim project-chosen non-classic"}
# Stack summary substitution with named loss; worn,
# owned or forbidden members flagged, never hidden.
static func stack_summary(members: Array,
		purpose: String) -> Dictionary:
	if members.is_empty():
		return {"verdict": "unrowed"}
	if purpose != "display":
		return {"verdict": "non_equivalent",
			"purpose": purpose,
			"substitution_granted": false,
			"reason": "display equivalence grants nothing for " + purpose + " without its own row"}
	var kinds := {}
	var differing := {}
	var flagged: Array = []
	for m in members:
		for f in GROUPING_FIELDS:
			if not m.has(f) \
					or String(m.get("id", "")).is_empty():
				return {"verdict":
					"unknown_equivalence",
					"missing_field": f,
					"substitution_granted": false,
					"backfilled": false}
		kinds[String(m["kind"])] = true
		if String(m["wear"]) != "none" \
				or String(m["ownership"]) != "none" \
				or bool(m["forbidden"]):
			flagged.append(String(m["id"]))
	if kinds.size() > 1:
		return {"verdict": "non_equivalent",
			"substitution_granted": false,
			"reason": "different kinds never share a summary"}
	for f in GROUPING_FIELDS:
		if f == "kind":
			continue
		var seen := {}
		for m in members:
			seen[str(m[f])] = true
		if seen.size() > 1:
			differing[f] = true
	var loss: Array = differing.keys()
	loss.sort()
	return {"verdict": "summarised",
		"equivalence": "exact" if loss.is_empty() \
			else "near_equivalent",
		"member_count": members.size(),
		"distinction_loss": loss,
		"flagged_members": flagged,
		"hidden_flagged_members": 0,
		"substitution_granted": true,
		"substitution_scope": "display_only",
		"substitution_cost":
			"inspect members individually to recover the individual view",
		"certifies_every_member": false,
		"label_kind": "interim project-chosen non-classic"}
# Summary inspection counts only for identical fields.
static func inspect_summary(members: Array,
		field: String) -> Dictionary:
	if members.is_empty() or field.is_empty() \
			or not GROUPING_FIELDS.has(field):
		return {"verdict": "unrowed"}
	var seen := {}
	for m in members:
		if not m.has(field):
			return {"verdict": "unknown_equivalence",
				"missing_field": field,
				"counts_as_member_inspection": false}
		seen[str(m[field])] = true
	if seen.size() == 1:
		return {"verdict": "counts_as",
			"field": field,
			"counts_as_member_inspection": true,
			"scope": "identical field across every member only"}
	return {"verdict": "does_not_count",
		"field": field,
		"counts_as_member_inspection": false,
		"certifies_every_member": false,
		"recovery": "inspect each member individually for " + field}
# Purpose scope: display granted, the rest denied.
static func counts_as_purpose(purpose: String) \
		-> Dictionary:
	match purpose:
		"listing", "summary_display", "display":
			return {"verdict": "counts_as",
				"purpose": purpose, "granted": true}
		"hauling", "use", "ownership", "value":
			return {"verdict": "non_equivalent",
				"purpose": purpose, "granted": false,
				"reason": "display grouping is not equivalence for " + purpose}
	return {"verdict": "unrowed"}
# Symmetry/transitivity per relation, round 44 cited.
static func relation_properties(relation: String) \
		-> Dictionary:
	match relation:
		"exact_equivalence":
			return {"verdict": "rowed",
				"symmetric": true, "transitive": true,
				"scope": "within its purpose only",
				"round44": true}
		"near_equivalence":
			return {"verdict": "rowed",
				"symmetric": true,
				"transitive": false,
				"scope": "differing fields accumulate through an intermediate",
				"round44": true}
		"summary_counts_as_member":
			return {"verdict": "rowed",
				"symmetric": false,
				"transitive": false,
				"scope": "identical fields only",
				"round44": true}
	return {"verdict": "unrowed"}
# Refresh: breaking events break the grouping; it
# re-forms, never persists by inertia.
static func refresh_grouping(prior: Array,
		current: Array) -> Dictionary:
	if prior.is_empty():
		return {"verdict": "unrowed"}
	var now := {}
	for m in current:
		now[String(m.get("id", ""))] = m
	var broken: Array = []
	for m in prior:
		var id := String(m.get("id", ""))
		if not now.has(id):
			broken.append({"id": id,
				"event": String(m.get(
					"departure", "left"))})
			continue
		var c: Dictionary = now[id]
		for f in GROUPING_FIELDS:
			if not c.has(f):
				return {"verdict":
					"unknown_equivalence",
					"missing_field": f,
					"persists_by_inertia": false}
			if c[f] != m.get(f):
				broken.append({"id": id,
					"event": "forbidden" if f \
						== "forbidden" \
						else "state_changed",
					"field": f})
				break
	if broken.is_empty():
		return {"verdict": "persists",
			"broken_members": [],
			"stale_grouping": false}
	return {"verdict": "broken",
		"broken_members": broken,
		"must_reform": true,
		"persists_by_inertia": false,
		"stale_grouping_standing": false,
		"label_kind": "interim project-chosen non-classic"}
# Equivalence across a boundary, preserved exactly.
static func equivalence_boundary(status: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not ["exact", "near_equivalent",
			"non_equivalent", "broken",
			"unknown_equivalence"].has(status):
		return {"verdict": "unrowed"}
	return {"verdict": "preserved", "status": status,
		"boundary": boundary,
		"near_upgraded_to_exact": false,
		"broken_healed": false,
		"unknown_as_interchangeable": false,
		"new_purpose_granted": false}
# Full 70.44 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "%s is a rowed equivalence form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed equivalence forms of this surface into another form" % [form, surface],
		"thing_equivalence_classes": CLASSES[surface],
		"counts_as_rule_scope_purpose": COUNTS_AS[surface],
		"fungible_vs_individual": FUNGIBLE[surface],
		"exact_vs_near_differing_fields": NEAR_EXACT[surface],
		"substitution_rules_cost_loss": SUBSTITUTION[surface],
		"symmetry_transitivity_round44": SYMMETRY[surface],
		"breaking_events_detection": BREAKING[surface],
		"equivalence_persistence": PERSISTENCE[surface],
		"non_equivalence_unknown": UNKNOWN[surface],
		"boundary": boundary,
		"identities": "tile, item, creature, stack, summary-line and panel identities carried per row with quality, wear, ownership and member-state markers",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under equivalence form %s across boundary %s exactly as rowed: each stack and summary line's grouping class, member distinctions and summary-versus-individual status; identical rows present identical surfaces; interim never presented as classic, near-equivalent never as exact, a substitute never as the original, unknown equivalence never as established interchangeability; unrowed equivalence shows no invented counts-as claim" % [surface, form, boundary],
		"verify": "VERIFY-49.21-15-27-equivalence",
		"interim_label": "interim project-chosen non-classic; Prompt 70.44 not yet landed"}
static func _item(id: String, quality: String = "plain",
		wear: String = "none",
		ownership: String = "none",
		forbidden: bool = false) -> Dictionary:
	return {"id": id, "kind": "mug", "quality": quality,
		"wear": wear, "ownership": ownership,
		"forbidden": forbidden, "contents": "empty"}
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
						"thing_equivalence_classes",
						"counts_as_rule_scope_purpose",
						"fungible_vs_individual",
						"exact_vs_near_differing_fields",
						"substitution_rules_cost_loss",
						"symmetry_transitivity_round44",
						"breaking_events_detection",
						"equivalence_persistence",
						"non_equivalence_unknown",
						"boundary", "identities",
						"surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 63 or impossible != 9:
		e.append("census 63/9 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "counts_as_rule")["verdict"] \
			!= "unrowed" \
			or resolve("panel_refresh", "bogus")["verdict"] \
			!= "unrowed" \
			or resolve("panel_refresh",
				"counts_as_rule",
				"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# Pair classification: exact fungible for listing
	# only, near names differing fields, creature
	# individual, different kind non-equivalent,
	# missing field unknown never backfilled.
	var exact := classify_pair(_item("a"), _item("b"))
	if exact["verdict"] != "exact_equivalent" \
			or not exact["fungible"] \
			or exact["interchangeable_for_use"] \
			or exact["interchangeable_for_hauling"]:
		e.append("pair exact")
	var near := classify_pair(_item("a"),
		_item("b", "fine", "worn", "owned", true))
	if near["verdict"] != "near_equivalent" \
			or near["differing_fields"] != ["quality",
				"wear", "ownership", "forbidden"] \
			or near["interchangeable"] \
			or not near["separate_listing_line"]:
		e.append("pair near")
	var dwarf := _item("d1")
	dwarf["creature"] = true
	var dwarf2 := _item("d2")
	dwarf2["creature"] = true
	if classify_pair(dwarf, dwarf2)["verdict"] \
			!= "non_equivalent" \
			or classify_pair(dwarf, dwarf2)["fungible"]:
		e.append("pair creature individual")
	var barrel := _item("c")
	barrel["kind"] = "barrel"
	if classify_pair(_item("a"), barrel)["verdict"] \
			!= "non_equivalent":
		e.append("pair non-equivalent")
	var missing := _item("a")
	missing.erase("wear")
	var unk := classify_pair(missing, _item("b"))
	if unk["verdict"] != "unknown_equivalence" \
			or unk["missing_field"] != "wear" \
			or unk["backfilled"] \
			or unk["interchangeable"]:
		e.append("pair unknown")
	# Listing: exact share a line, near and creature
	# get their own.
	var listed := listing_lines([_item("a"), _item("b"),
		_item("c", "fine"), dwarf])
	if listed["line_count"] != 3 \
			or listed["lines"][0]["member_ids"] \
				!= ["a", "b"] \
			or not listed["lines"][0]["exact_group"]:
		e.append("listing lines")
	# Summary: exact loses nothing, near names loss
	# and flags worn/owned/forbidden, purpose denied
	# beyond display, kinds never mix.
	var summ := stack_summary([_item("a"), _item("b")],
		"display")
	if summ["equivalence"] != "exact" \
			or not summ["distinction_loss"].is_empty() \
			or summ["certifies_every_member"]:
		e.append("summary exact")
	var summ_near := stack_summary([_item("a"),
		_item("b", "fine", "worn", "owned", true)],
		"display")
	if summ_near["equivalence"] != "near_equivalent" \
			or summ_near["distinction_loss"] \
				!= ["forbidden", "ownership",
					"quality", "wear"] \
			or summ_near["flagged_members"] != ["b"] \
			or summ_near["hidden_flagged_members"] != 0:
		e.append("summary near loss/flags")
	if stack_summary([_item("a")], "hauling")[
			"substitution_granted"] \
			or stack_summary([_item("a"), barrel],
				"display")["verdict"] \
				!= "non_equivalent" \
			or stack_summary([missing],
				"display")["verdict"] \
				!= "unknown_equivalence":
		e.append("summary purpose/kind/unknown")
	# Summary inspection: identical field counts,
	# differing field does not.
	var members := [_item("a"),
		_item("b", "fine", "worn")]
	if not inspect_summary(members, "kind")[
			"counts_as_member_inspection"] \
			or inspect_summary(members, "quality")[
				"counts_as_member_inspection"] \
			or inspect_summary(members, "quality")[
				"certifies_every_member"] \
			or inspect_summary(members, "bogus")[
				"verdict"] != "unrowed":
		e.append("inspect summary")
	# Purpose scope and relation properties.
	if not counts_as_purpose("listing")["granted"] \
			or counts_as_purpose("use")["granted"] \
			or counts_as_purpose("value")["granted"] \
			or counts_as_purpose("bogus")["verdict"] \
				!= "unrowed":
		e.append("purpose scope")
	if not relation_properties("exact_equivalence")[
			"transitive"] \
			or relation_properties("near_equivalence")[
				"transitive"] \
			or relation_properties(
				"summary_counts_as_member")[
				"symmetric"]:
		e.append("relation properties")
	# Refresh: unchanged persists, state change /
	# forbidden / departure breaks, unknown never
	# persists by inertia.
	var prior := [_item("a"), _item("b")]
	if refresh_grouping(prior,
			[_item("a"), _item("b")])["verdict"] \
			!= "persists":
		e.append("refresh persists control")
	var changed := refresh_grouping(prior,
		[_item("a"), _item("b", "plain", "worn")])
	if changed["verdict"] != "broken" \
			or not changed["must_reform"] \
			or changed["persists_by_inertia"] \
			or changed["broken_members"][0]["event"] \
				!= "state_changed":
		e.append("refresh broken state")
	var forb := refresh_grouping(prior,
		[_item("a"),
			_item("b", "plain", "none", "none", true)])
	if forb["broken_members"][0]["event"] \
			!= "forbidden":
		e.append("refresh broken forbidden")
	var gone := _item("b")
	gone["departure"] = "taken"
	var taken := refresh_grouping([_item("a"), gone],
		[_item("a")])
	if taken["verdict"] != "broken" \
			or taken["broken_members"][0]["event"] \
				!= "taken":
		e.append("refresh broken taken")
	var cur_missing := _item("b")
	cur_missing.erase("quality")
	if refresh_grouping(prior,
			[_item("a"), cur_missing])["verdict"] \
			!= "unknown_equivalence":
		e.append("refresh unknown")
	# Boundaries preserve status exactly.
	for b in ["save_load", "retire", "transform",
			"transfer", "mode_transfer"]:
		var eb := equivalence_boundary(
			"near_equivalent", b)
		if eb["status"] != "near_equivalent" \
				or eb["near_upgraded_to_exact"] \
				or eb["new_purpose_granted"]:
			e.append("boundary " + b)
	if equivalence_boundary("broken", "save_load")[
			"broken_healed"] \
			or equivalence_boundary("exact",
				"sideways")["verdict"] != "unrowed":
		e.append("boundary broken/unrowed")
	# Determinism.
	if str(stack_summary([_item("a"), _item("b")],
			"display")) != str(summ):
		e.append("determinism")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
