extends RefCounted
## Prompt 19.23 sole owner: stocks material equivalence --
## merge/split per material fact, count unit per category,
## named/artifact handling, displayed-vs-eligible reconciliation.
## 19.12 keeps categories/aggregation, 19.19 aggregate identity,
## 19.7 usable white/red + precision: cited, never restated.
## Classic form (genuine stocks capture crop-20/21/24, 19.7/11):
## grouped mode is 91 category counts only, white usable and
## red unusable; there is no alloy/decorated/worn subtotal row,
## so grouped merges across every fact below except the
## white/red split, and Tab single mode splits to item rows.
## Equivalence cells, count units beyond that and eligibility
## reasons are interim candidate/project-chosen/non-classic
## behind VERIFY-30.11-stocks-equivalence; PARTIAL naming it.
## Hazard ruling (faithful-vs-repaired, VERIFY-flagged): a
## grouped count the forge cannot use (alloy/decorated/worn/
## named folded in) is FAITHFUL-preserved on screen -- that is
## what classic grouped stocks shows -- and repaired only in
## inspectability: reconcile() prints every ineligible unit by
## reason class so the difference is never unexplained.
const Agg19 = preload("res://scripts/stocks_aggregation.gd")
const Stocks19 = preload("res://scripts/stocks_categories.gd")
const Ident19 = preload("res://scripts/stocks_aggregate_identity.gd")
const REGISTER_IDS := ["VERIFY-30.11-stocks-equivalence"]
const OPEN_IDS := REGISTER_IDS
# fact, grouped, single/equivalence, hides when merged,
# eligible effect
const FACT_ROWS := [
	["alloy_identity", "merge_category", "split_exact_alloy",
		"bronze vs copper/tin component bars indistinguishable",
		"only exact alloy eligible; components never substitute"],
	["material", "merge_category", "split_exact_material",
		"which materials make up the count",
		"material-named consumer takes exact material only"],
	["decoration", "merge_category", "split_decorated_plain",
		"decorated share of the count",
		"decoration alone never blocks use; melt value differs"],
	["dye", "merge_category", "split_dyed_undyed_colour",
		"dyed share and colours",
		"dye alone never blocks use"],
	["wear", "merge_category", "split_wear_band",
		"worn share of the count",
		"wear band xx (near destruction) ineligible interim"],
	["quality", "merge_category", "split_quality_tier",
		"quality mix of the count",
		"quality alone never blocks use"],
	["ownership", "split_white_red", "split_owner_class",
		"nothing: others' property is red, never white",
		"others' property ineligible until ownership transfers"],
	["containment", "merge_category", "split_container_id",
		"which container holds the units",
		"containment alone eligible; inaccessible container blocks"],
	["stack_quantity", "merge_units", "split_stack_id_qty_exact",
		"how units divide into stacks; partial stacks exact",
		"eligible counted in units, never rounded to stacks"],
	["named", "merge_category", "split_own_row_by_id",
		"a named item inside the generic count",
		"named item ineligible for generic consumption interim"],
	["artifact", "merge_category", "split_own_row_by_id",
		"an artifact inside the generic count",
		"artifact never joins a usable generic count interim"],
	["forbidden", "split_white_red", "split_flag",
		"nothing: forbidden is red, never white",
		"forbidden ineligible until unforbidden"],
	["claimed_reserved", "merge_white", "split_claim",
		"white units already claimed by another job",
		"claimed units ineligible for a second job"],
]
const FACTS := ["alloy_identity", "material", "decoration",
	"dye", "wear", "quality", "ownership", "containment",
	"stack_quantity", "named", "artifact", "forbidden",
	"claimed_reserved"]
# Count unit overrides; every other of the 91 categories is
# individual_items. Quantity categories count stack_count
# units exactly (barrel of 25 drink = 25, never 1 barrel);
# no silent conversion between units anywhere.
const QUANTITY_CATEGORIES := ["Drinks", "Liquid", "Powder",
	"Glob", "Thread", "Cloth", "Sheet", "Coins", "Seeds",
	"Ammunition", "Siege ammo"]
const REASONS := ["forbidden", "others_property",
	"named_artifact", "claimed_reserved", "inaccessible",
	"wear", "equivalence_split", "eligible"]
static func count_unit(label: String) -> String:
	if label in QUANTITY_CATEGORIES:
		return "quantity_units"
	for c in Stocks19.CATEGORIES:
		if c[0] == label:
			return "individual_items"
	return ""
static func count_units() -> Array:
	var out := []
	for c in Stocks19.CATEGORIES:
		out.append({"label": c[0], "unit": count_unit(c[0]),
			"partial_stack": "counted exactly in units, "
				+ "never rounded to a whole stack"})
	return out
static func conversion_rows() -> Array:
	return [
		["Drinks", "quantity_units",
			"barrel of 25 drink counts 25, barrel itself "
			+ "counts once under Barrels; no conversion"],
		["Powder", "quantity_units",
			"bag of powder counts its units, bag under "
			+ "Boxes and bags; no conversion"],
		["Liquid", "quantity_units",
			"liquid units only; container separate row"],
		["all other categories", "individual_items",
			"one per item; stack of 10 bolts is 10 units "
			+ "under Ammunition quantity_units"],
	]
static func fact_row(fact: String) -> Dictionary:
	for r in FACT_ROWS:
		if r[0] == fact:
			return {"fact": r[0], "grouped": r[1],
				"single": r[2], "hides": r[3],
				"eligible_effect": r[4]}
	return {}
static func tuple_for(fact: String) -> Array:
	var r := fact_row(fact)
	if r.is_empty():
		return [fact, "stocks aggregation", "no verdict row",
			"nothing retained by analogy", "none",
			"provenance unchanged"]
	return [fact + " grouped=" + str(r["grouped"])
			+ " single=" + str(r["single"]),
		"stocks grouped/single + job consumer",
		"exact fact splits in single/equivalence; grouped "
			+ "merge hides: " + str(r["hides"]),
		"material/state retained on the item; aggregation "
			+ "is display-only and mutates nothing",
		"none; no transformation, no waste, nothing consumed",
		"provenance carried on stable item ID (19.19 cited)"]
static func _qty(it: Dictionary) -> int:
	return maxi(1, int(it.get("stack_count",
		it.get("count", 1))))
static func equivalence_key(it: Dictionary) -> String:
	# Single/equivalence split key: every fact that splits.
	# Named/artifact split to their own row by stable ID
	# (19.19 cited); rename alone never splits ordinary.
	var kc := Ident19.id_class(it)
	if kc in ["artifact", "named"]:
		return "own|%d" % int(it.get("id", 0))
	return "|".join([Agg19.primary_category(it),
		str(it.get("kind", it.get("type", ""))).to_lower(),
		str(it.get("material", "")).to_lower(),
		str(it.get("decoration", "")).to_lower(),
		str(it.get("dye", "")).to_lower(),
		str(it.get("wear", "")).to_lower(),
		str(int(it.get("quality", 0))),
		str(it.get("owner", "fortress")).to_lower(),
		"forbidden" if bool(it.get("forbidden", false))
			else "usable"])
static func equivalence_rows(items: Array) -> Array:
	# Assertable surface (6.14): split rows with units.
	var by_key := {}
	var order := []
	for it in items:
		var k := equivalence_key(it)
		if not by_key.has(k):
			by_key[k] = {"key": k,
				"category": Agg19.primary_category(it),
				"unit": count_unit(
					Agg19.primary_category(it)),
				"white": 0, "red": 0, "item_ids": []}
			order.append(k)
		var r: Dictionary = by_key[k]
		r["item_ids"].append(int(it.get("id", 0)))
		if Stocks19.is_usable(it):
			r["white"] = int(r["white"]) + _qty(it)
		else:
			r["red"] = int(r["red"]) + _qty(it)
	var out := []
	for k in order:
		out.append(by_key[k])
	return out
static func ineligible_reason(it: Dictionary,
		want: Dictionary) -> String:
	# One reason per unit, priority order printed in REASONS;
	# decoration/dye/quality/containment alone never block.
	if bool(it.get("forbidden", false)):
		return "forbidden"
	if not Stocks19.is_usable(it):
		return "others_property"
	if Ident19.id_class(it) in ["artifact", "named"]:
		return "named_artifact"
	if int(it.get("claimed_by_job_id",
			it.get("claimed_by", 0))) != 0:
		return "claimed_reserved"
	if bool(it.get("inaccessible", false)):
		return "inaccessible"
	if str(it.get("wear", "")).to_lower() in ["xx",
			"near_destruction"]:
		return "wear"
	var wm := str(want.get("material", "")).to_lower()
	if wm != "" and str(it.get("material", "")).to_lower() != wm:
		return "equivalence_split"
	var wk := str(want.get("kind", "")).to_lower()
	if wk != "" and str(it.get("kind",
			it.get("type", ""))).to_lower() != wk:
		return "equivalence_split"
	return "eligible"
static func reconcile(items: Array, label: String,
		want: Dictionary = {}) -> Dictionary:
	# Displayed (white+red, 19.7/19.12 cited) partitions
	# exactly into eligible + ineligible by reason class.
	var by_reason := {}
	for r in REASONS:
		by_reason[r] = 0
	var white := 0
	var red := 0
	for it in items:
		if Agg19.primary_category(it) != label:
			continue
		if Stocks19.is_usable(it):
			white += _qty(it)
		else:
			red += _qty(it)
		var reason := ineligible_reason(it, want)
		by_reason[reason] = int(by_reason[reason]) + _qty(it)
	var displayed := white + red
	var accounted := 0
	for r in REASONS:
		accounted += int(by_reason[r])
	return {"label": label, "unit": count_unit(label),
		"displayed_white": white, "displayed_red": red,
		"displayed_total": displayed,
		"eligible": int(by_reason["eligible"]),
		"by_reason": by_reason,
		"inspectable": "Tab single mode rows (19.19) + "
			+ "this reconciliation by reason class",
		"reconciles": accounted == displayed}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": OPEN_IDS}
static func validate() -> Array:
	var e := []
	if FACT_ROWS.size() != FACTS.size():
		e.append("facts")
	for f in FACTS:
		if fact_row(f).is_empty():
			e.append("missing fact " + f)
		if tuple_for(f).size() != 6:
			e.append("tuple " + f)
	if count_units().size() != 91:
		e.append("units91")
	for u in count_units():
		if str(u["unit"]) not in ["quantity_units",
				"individual_items"]:
			e.append("bad unit " + str(u["label"]))
	if REASONS.size() != 8:
		e.append("reasons")
	return e
