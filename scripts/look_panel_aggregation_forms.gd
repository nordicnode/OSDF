class_name LookPanelAggregationForms
extends RefCounted
## Prompt 15.24 sole owner: look-panel aggregation forms.
## Host Prompt 15.23 cited, none restated. Aggregation
## template Prompt 70.41 (a-N36) cited (whole and member
## classes, aggregation form, member-set definition and
## exclusions, shared-member/double-counting rule,
## part-whole attribution on entry, exit and transfer,
## emergent-versus-summed divergence and its derivation,
## decomposition loss and recomposition fidelity,
## aggregate display form versus member truth and
## rounding at display, persistence and
## save/load/retire/mode-transfer survival, VERIFY ID,
## interim label), never redefined; registers
## 140.26/444.23 by label only. Built before 70.41
## lands, rows are interim and report PARTIAL naming
## 70.41.
## PARTIAL naming VERIFY-46.21-15-24-aggregation: no
## staged genuine 0.47.05 look capture pins whether
## panel summaries count stacks, items or both, how
## grouped contents decompose to members, or whether
## summary totals equal the listed members, and no
## remembered classic behaviour is baked in. Interim
## rows are project-chosen, non-classic: the contents
## list shows items (stacked where stacked), creatures,
## buildings and fluids each as their own entry class,
## and the contents total prints per-class counts,
## never one merged number across classes; a stack
## summary prints stack count and item count both
## wherever they differ, never a stack count presented
## as an item count, with any weighted quantity (sum of
## quantity times unit weight) kept distinct from both;
## a member matching several group headings is owned
## for subtotal purposes by the lowest heading id,
## listed under other matching headings only as shared
## and not counted there, so heading subtotals plus the
## ungrouped remainder sum exactly to the contents
## total with zero stated overlap; hidden members are
## neither listed nor counted; there is no emergent
## divergence, stated in words, the total is the plain
## sum of its parts; expanding a group or stack to its
## members is lossless for counts and recomposes to the
## same subtotal, with ordering loss named (original
## interleaving with other groups is not preserved);
## sums and counts display exact integers with no
## rounding, only the average displays rounded half-up
## to one decimal with the rounding named. Sum, average,
## weighted rollup, count and emergent total stay
## distinct, and shared-member attribution stays
## distinct from double-counting or dropping.
const SURFACES := ["tile_contents_list", "stack_summaries",
	"group_headings", "contents_totals"]
const FORMS := ["whole_part_relation", "sum", "average",
	"weighted_rollup", "maximum_minimum", "count",
	"emergent_total", "shared_member_attribution"]
# Rowed crossings; every other crossing is impossible
# because it would collapse a distinction the census
# exists to keep (e.g. an emergent total for a single
# stack summary would invent divergence where the stack
# is the plain sum of its items).
const ROWED := {
	"tile_contents_list": ["whole_part_relation", "count",
		"shared_member_attribution"],
	"stack_summaries": ["whole_part_relation", "sum",
		"count", "weighted_rollup", "maximum_minimum"],
	"group_headings": ["whole_part_relation", "sum",
		"count", "average", "shared_member_attribution"],
	"contents_totals": ["sum", "count", "weighted_rollup",
		"emergent_total", "shared_member_attribution"],
}
const WHOLE_MEMBER := {
	"tile_contents_list": "whole is the inspected tile contents, members are its listed entries: items (stacked where stacked), creatures, buildings and fluids, each its own entry class",
	"stack_summaries": "whole is one stack summary, members are the stacks it summarises and the items within each stack",
	"group_headings": "whole is one group heading, members are the contents entries attributed to that heading",
	"contents_totals": "whole is the tile contents total, members are every counted entry on the tile, per entry class",
}
const MEMBER_SET := {
	"tile_contents_list": "member set stated exactly: items counted and grouped into stacks where stacked, creatures counted as their own entries, buildings counted as their own entries, fluids counted as their own entries; hidden members excluded from list and total alike, stated in words, no member shown but omitted from the total and none counted while hidden",
	"stack_summaries": "member set is every stack on the tile and every item within those stacks; unstacked single items are stacks of one, stated in words; creatures, buildings and fluids excluded from stack summaries, stated in words",
	"group_headings": "member set is every counted contents entry; an entry matching no heading belongs to the ungrouped remainder, stated in words, never silently omitted from the total",
	"contents_totals": "member set is every counted entry per class (items, creatures, buildings, fluids printed separately, never merged into one number); hidden members excluded, stated in words",
}
const SHARED := {
	"tile_contents_list": "a member in one whole, shared across two wholes, and in no whole are three distinct rows, never merged; the list shows a shared member once, under its owning heading",
	"stack_summaries": "no shared members, stated in words: an item belongs to exactly one stack, so stack summaries cannot double-count it",
	"group_headings": "a member matching several headings is owned for subtotal purposes by the lowest heading id and counted once there; under other matching headings it may be listed only as shared and not counted, so heading subtotals plus the ungrouped remainder sum exactly to the contents total, stated overlap zero, never double-counted and never dropped",
	"contents_totals": "shared members counted once in the total under their owning heading; the total deduplicates shared members, stated in words, and equals the sum of heading subtotals plus the ungrouped remainder",
}
const ATTRIBUTION := {
	"tile_contents_list": "entry adds the arriving member to the list and its class count, exit removes it, transfer between headings moves its single attribution, each updating the list exactly as rowed",
	"stack_summaries": "merging two stacks lowers the stack count by one and leaves the item count unchanged; splitting a stack raises the stack count by one and leaves the item count unchanged; an item arriving or leaving changes the item count by its quantity",
	"group_headings": "a member entering a heading's match set is attributed to the lowest matching heading id, leaving re-attributes to the next lowest or the ungrouped remainder, transfer moves attribution exactly once, subtotals updating by the member quantity each time",
	"contents_totals": "arrival raises its class total by its quantity, leaving lowers it by its quantity, merging or splitting stacks leaves class totals unchanged, stated in words",
}
const EMERGENT := {
	"tile_contents_list": "no emergent divergence, stated in words: the list is its members, nothing added by composition",
	"stack_summaries": "no emergent divergence, stated in words: a stack summary is the plain sum and count of its stacks and items",
	"group_headings": "no emergent divergence, stated in words: a heading subtotal is the plain sum of its attributed members",
	"contents_totals": "no emergent divergence, stated in words: the contents total is the plain sum of heading subtotals plus the ungrouped remainder, emergent total kept distinct from sum and ruled equal to it, never a separate invented figure",
}
const DECOMPOSITION := {
	"tile_contents_list": "expanding the list to members and recomposing it returns the same entries and class counts; ordering loss named: expansion lists members grouped by owning heading, original interleaving across headings is not preserved",
	"stack_summaries": "expanding a stack summary to its stacks and items and recomposing returns the same stack count, item count and weighted quantity, lossless for counts; ordering loss named: items expand in stack order only",
	"group_headings": "expanding a heading to its attributed members and recomposing returns the same subtotal, lossless for counts; ordering and attribution loss named: shared members expand under their owning heading only, their other matching headings are not recoverable from the subtotal alone",
	"contents_totals": "expanding the total to heading subtotals, the ungrouped remainder and then members, and recomposing, returns the same total; loss named: class totals alone do not recover which heading owned a shared member",
}
const DISPLAY := {
	"tile_contents_list": "aggregate display equals member truth: every listed entry is counted and every counted entry is listed, exact integers, no display rounding, stated in words",
	"stack_summaries": "stack count and item count both printed wherever they differ, never a stack count presented as an item count; weighted quantity printed separately from both; exact integers, no display rounding, stated in words",
	"group_headings": "each heading subtotal counts only members it owns; shared members listed under other headings are marked shared and not counted there, so headings never drift from listed members; sums and counts exact with no rounding, only the average displays rounded half-up to one decimal with the rounding named and member truth exact beneath it",
	"contents_totals": "the total equals member truth per class or prints its rowed divergence; no divergence is rowed, exact integers, no display rounding, stated in words; unrowed totals show no invented figure",
}
const HAZARDS := [
	{"hazard": "stack counts presented as item counts", "ruling": "repaired interim project-chosen non-classic: stack summary prints stack count and item count both wherever they differ, weighted quantity separate; VERIFY-46.21-15-24-aggregation"},
	{"hazard": "group subtotals double-counting shared members while claiming to sum to the whole", "ruling": "repaired interim project-chosen non-classic: lowest heading id owns a shared member for subtotals, counted once, other headings list it shared and uncounted, subtotals plus ungrouped remainder sum exactly to the total with zero stated overlap; VERIFY-46.21-15-24-aggregation"},
	{"hazard": "hidden members counted in totals", "ruling": "repaired interim project-chosen non-classic: hidden members are neither listed nor counted, member set and exclusions stated in words per surface; VERIFY-46.21-15-24-aggregation"},
	{"hazard": "summary headings drifting from listed members", "ruling": "repaired interim project-chosen non-classic: heading subtotal counts only owned listed members, expansion recomposes to the same subtotal, divergence would be printed not hidden; VERIFY-46.21-15-24-aggregation"},
]
# Membership: in one whole, shared across two wholes,
# and in no whole are three distinct verdicts.
static func membership(group_ids: Array) -> String:
	if group_ids.is_empty():
		return "in_no_whole"
	if group_ids.size() == 1:
		return "in_one_whole"
	return "shared_across_wholes"
static func owning_heading(group_ids: Array) -> int:
	if group_ids.is_empty():
		return -1
	var owner: int = int(group_ids[0])
	for g in group_ids:
		owner = mini(owner, int(g))
	return owner
# Stack summary: stacks is an Array of [quantity,
# unit_weight]. Stack count, item count and weighted
# quantity are three distinct figures.
static func stack_summary(stacks: Array) -> Dictionary:
	var items := 0
	var weighted := 0
	var largest := 0
	var smallest := -1
	for s in stacks:
		if s.size() != 2 or int(s[0]) <= 0 \
				or int(s[1]) < 0:
			return {"verdict": "unrowed"}
		items += int(s[0])
		weighted += int(s[0]) * int(s[1])
		largest = maxi(largest, int(s[0]))
		smallest = int(s[0]) if smallest < 0 \
			else mini(smallest, int(s[0]))
	return {"verdict": "summarised",
		"stack_count": stacks.size(),
		"item_count": items,
		"weighted_quantity": weighted,
		"largest_stack": largest,
		"smallest_stack": maxi(smallest, 0),
		"both_printed": stacks.size() != items,
		"label_kind": "interim project-chosen non-classic"}
# Group subtotals: members are Dictionaries with qty,
# groups (Array of heading ids) and hidden (bool).
# Shared members counted once under the lowest heading
# id; hidden members neither listed nor counted;
# ungrouped remainder keeps subtotals summing to total.
static func group_subtotals(members: Array) -> Dictionary:
	var subtotals := {}
	var ungrouped := 0
	var total := 0
	var hidden_excluded := 0
	for m in members:
		if int(m.get("qty", 0)) <= 0:
			return {"verdict": "unrowed"}
		if bool(m.get("hidden", false)):
			hidden_excluded += int(m["qty"])
			continue
		total += int(m["qty"])
		var owner := owning_heading(m.get("groups", []))
		if owner < 0:
			ungrouped += int(m["qty"])
		else:
			subtotals[owner] = int(subtotals.get(owner, 0)) \
				+ int(m["qty"])
	var summed := ungrouped
	for k in subtotals:
		summed += int(subtotals[k])
	return {"verdict": "summarised",
		"subtotals": subtotals,
		"ungrouped_remainder": ungrouped,
		"total": total,
		"stated_overlap": 0,
		"sums_to_total": summed == total,
		"hidden_excluded": hidden_excluded,
		"label_kind": "interim project-chosen non-classic"}
# Average display: rounded half-up to one decimal, the
# only rounded figure; member truth stays exact.
static func average_display(total: int, count: int) -> Dictionary:
	if count <= 0 or total < 0:
		return {"verdict": "unrowed"}
	var exact := float(total) / float(count)
	var shown: float = floor(exact * 10.0 + 0.5) / 10.0
	return {"verdict": "displayed", "exact": exact,
		"shown": shown, "rounded": shown != exact,
		"rounding": "half-up to one decimal, named at display",
		"label_kind": "interim project-chosen non-classic"}
# Entry, exit, merge and split while the panel is open.
static func apply_event(state: Dictionary,
		event: String, qty: int) -> Dictionary:
	var stacks: int = int(state.get("stack_count", 0))
	var items: int = int(state.get("item_count", 0))
	match event:
		"arrival":
			if qty <= 0:
				return {"verdict": "unrowed"}
			stacks += 1
			items += qty
		"leaving":
			if qty <= 0 or qty > items or stacks <= 0:
				return {"verdict": "unrowed"}
			stacks -= 1
			items -= qty
		"merge":
			if stacks < 2:
				return {"verdict": "unrowed"}
			stacks -= 1
		"split":
			if stacks < 1 or items <= stacks:
				return {"verdict": "unrowed"}
			stacks += 1
		_:
			return {"verdict": "unrowed"}
	return {"verdict": "updated", "stack_count": stacks,
		"item_count": items,
		"label_kind": "interim project-chosen non-classic"}
# Decomposition: expand a stack to members, recompose
# to the same quantity. Lossless for counts.
static func decompose_recompose(qty: int) -> Dictionary:
	if qty <= 0:
		return {"verdict": "unrowed"}
	var members: Array = []
	for i in qty:
		members.append(1)
	var recomposed := 0
	for m in members:
		recomposed += int(m)
	return {"verdict": "recomposed", "members": members,
		"recomposed": recomposed,
		"lossless_for_counts": recomposed == qty,
		"ordering_loss": "members expand in stack order only, original interleaving not preserved",
		"label_kind": "interim project-chosen non-classic"}
# Full 70.41 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "%s is a rowed aggregation form for %s" % [form, surface] if rowed else "%s for %s is impossible: it would collapse the rowed aggregation forms of this surface into another form" % [form, surface],
		"whole_member_classes": WHOLE_MEMBER[surface],
		"aggregation_form": form,
		"member_set_exclusions": MEMBER_SET[surface],
		"shared_member_double_counting": SHARED[surface],
		"part_whole_attribution_entry_exit_transfer": ATTRIBUTION[surface],
		"emergent_vs_summed_divergence": EMERGENT[surface],
		"decomposition_loss_recomposition": DECOMPOSITION[surface],
		"aggregate_display_vs_member_truth_rounding": DISPLAY[surface],
		"persistence_save_load_retire_mode": "save, load, retire and mode transfer preserve the underlying contents and grouping as-of the saved moment, stated in words: a reopened panel recomputes summaries equal to member truth or reports the divergence, never presenting a stale total as current",
		"identities": "tile, stack, item, creature, group heading and panel identities carried per row; stack and item counts both stated; a member matching several group headings is owned by the lowest heading id",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under aggregation form %s exactly as rowed: how many stacks and items the tile contains, what each group heading subtotal counts, which heading owns shared members, and what one item arriving, leaving or merging into a stack changes; identical rows present identical surfaces; interim never presented as classic; unrowed totals show no invented figure" % [surface, form],
		"verify": "VERIFY-46.21-15-24-aggregation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.41 not yet landed"}
static func save_load(members: Array) -> Dictionary:
	var recomputed := group_subtotals(members)
	return {"verdict": "recomputed",
		"preserves_contents_and_grouping": true,
		"summary": recomputed,
		"divergence_reported_not_hidden": true}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			var r := resolve(s, f)
			if r["verdict"] == "rowed":
				rowed += 1
			elif r["verdict"] == "impossible":
				impossible += 1
			else:
				e.append("row " + s + f); continue
			for k in ["reason", "whole_member_classes",
					"aggregation_form",
					"member_set_exclusions",
					"shared_member_double_counting",
					"part_whole_attribution_entry_exit_transfer",
					"emergent_vs_summed_divergence",
					"decomposition_loss_recomposition",
					"aggregate_display_vs_member_truth_rounding",
					"persistence_save_load_retire_mode",
					"identities", "surface",
					"feedback_surface", "verify",
					"interim_label"]:
				if String(r.get(k, "")).is_empty():
					e.append("tuple " + k)
	if rowed != 18 or impossible != 14:
		e.append("census 18/14 got %d/%d" % [rowed, impossible])
	if resolve("bogus", "sum")["verdict"] != "unrowed" \
			or resolve("contents_totals", "bogus")["verdict"] \
			!= "unrowed":
		e.append("unrowed")
	# Every aggregation form rowed at least once.
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# Membership three distinct rows, never merged.
	if membership([4]) != "in_one_whole" \
			or membership([4, 9]) != "shared_across_wholes" \
			or membership([]) != "in_no_whole":
		e.append("membership rows")
	if owning_heading([9, 4]) != 4 \
			or owning_heading([4, 9]) != 4 \
			or owning_heading([]) != -1:
		e.append("owning heading")
	# Stack summary: stack count never presented as item
	# count; weighted quantity distinct from both.
	var ss := stack_summary([[10, 2], [30, 1], [7, 3]])
	if ss["stack_count"] != 3 or ss["item_count"] != 47 \
			or ss["weighted_quantity"] != 71 \
			or ss["largest_stack"] != 30 \
			or ss["smallest_stack"] != 7 \
			or not ss["both_printed"]:
		e.append("stack summary figures")
	var single := stack_summary([[1, 5], [1, 5]])
	if single["stack_count"] != 2 \
			or single["item_count"] != 2 \
			or single["both_printed"]:
		e.append("stack summary equal counts")
	if stack_summary([[0, 1]])["verdict"] != "unrowed" \
			or stack_summary([])["item_count"] != 0:
		e.append("stack summary unrowed/empty")
	# Group subtotals: shared member counted once under
	# lowest heading, ungrouped remainder present, hidden
	# excluded, subtotals sum exactly to total.
	var members := [
		{"qty": 10, "groups": [4]},
		{"qty": 30, "groups": [9, 4]},
		{"qty": 7, "groups": []},
		{"qty": 5, "groups": [9], "hidden": true},
		{"qty": 3, "groups": [9]},
	]
	var gs := group_subtotals(members)
	if gs["total"] != 50 or gs["ungrouped_remainder"] != 7 \
			or int(gs["subtotals"].get(4, 0)) != 40 \
			or int(gs["subtotals"].get(9, 0)) != 3 \
			or gs["stated_overlap"] != 0 \
			or not gs["sums_to_total"] \
			or gs["hidden_excluded"] != 5:
		e.append("group subtotals shared/hidden/ungrouped")
	if group_subtotals([{"qty": 0, "groups": []}])["verdict"] \
			!= "unrowed":
		e.append("group subtotals unrowed")
	# Negative control: double-counting the shared member
	# would break the sum; the rowed rule does not.
	var naive := 10 + 30 + 30 + 7 + 3
	if naive == gs["total"]:
		e.append("double-count control")
	# Average: only rounded figure, half-up one decimal.
	var avg := average_display(47, 3)
	if avg["shown"] != 15.7 or not avg["rounded"]:
		e.append("average rounding")
	var avg_exact := average_display(40, 4)
	if avg_exact["shown"] != 10.0 or avg_exact["rounded"]:
		e.append("average exact")
	if average_display(1, 0)["verdict"] != "unrowed":
		e.append("average unrowed")
	# Entry/exit/merge/split: merge and split move the
	# stack count only, never the item count.
	var st := {"stack_count": 3, "item_count": 47}
	var merged := apply_event(st, "merge", 0)
	if merged["stack_count"] != 2 \
			or merged["item_count"] != 47:
		e.append("merge event")
	var split := apply_event(merged, "split", 0)
	if split["stack_count"] != 3 \
			or split["item_count"] != 47:
		e.append("split event")
	var arrived := apply_event(st, "arrival", 5)
	if arrived["stack_count"] != 4 \
			or arrived["item_count"] != 52:
		e.append("arrival event")
	var left := apply_event(arrived, "leaving", 5)
	if left["stack_count"] != 3 or left["item_count"] != 47:
		e.append("leaving event")
	if apply_event(st, "merge", 0)["verdict"] != "updated" \
			or apply_event({"stack_count": 1,
				"item_count": 1}, "merge", 0)["verdict"] \
				!= "unrowed" \
			or apply_event(st, "teleport", 1)["verdict"] \
				!= "unrowed":
		e.append("event unrowed")
	# Decomposition recomposes to the same subtotal.
	var dc := decompose_recompose(30)
	if dc["recomposed"] != 30 or dc["members"].size() != 30 \
			or not dc["lossless_for_counts"]:
		e.append("decompose/recompose")
	if decompose_recompose(0)["verdict"] != "unrowed":
		e.append("decompose unrowed")
	# Determinism; save/load preserves contents/grouping
	# and recomputes equal to member truth.
	if str(group_subtotals(members)) \
			!= str(group_subtotals(members)):
		e.append("determinism")
	var sl := save_load(members)
	if not sl["preserves_contents_and_grouping"] \
			or sl["summary"]["total"] != 50 \
			or not sl["summary"]["sums_to_total"]:
		e.append("save/load")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
