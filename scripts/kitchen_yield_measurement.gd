extends RefCounted
## Prompt 19.36 sole owner: kitchen transformation yield
## measurement -- how many ingredient units become how many
## meal/drink units, where fractional yield rounds, who owns
## the remainder of a partly consumed stack. Host 19.21 owns
## inheritance of properties and is cited, never restated;
## 19.8 food totals derive from output units. Measurement
## rows use the single template owned by Prompt 70.28
## (quantity, internal unit/precision, display unit,
## conversion factor, rounding point/direction, remainder
## owner, accumulation/error bound, consumer reading form,
## VERIFY row), cited never redefined; registers
## 140.16/444.13 cited by label only. Built before 70.28
## lands: labelled interim, PARTIAL naming 70.28 and
## VERIFY-36.3-measurement; rows candidate interim
## project-chosen non-classic while that row is open.
##
## Exact-DF evidence first (genuine 0.47.05 raws,
## reaction_other.txt): BREW_DRINK_FROM_PLANT and
## BREW_DRINK_FROM_PLANT_GROWTH print reagent plant 1,
## PRODUCT 100:5 DRINK and 100:1 SEEDS, container
## DOES_NOT_DETERMINE_PRODUCT_AMOUNT, so drink yield is
## 5 per plant unit of stack quantity and seed 1 per unit.
## MAKE_MEAD: honey 150 -> 5 drink. PROCESS_PLANT_TO_BAG:
## plant 1 -> 5 bag item units + 1 seed. PRESS_OIL: paste
## 150 glob -> 1 liquid + pressed glob; PRESS_OIL_FRUIT /
## PRESS_HONEYCOMB: 1 -> 1 liquid + pressed glob.
## RENDER_FAT: fat glob 150 -> 1 tallow glob. Cooking is
## hardcoded, no raw/interface text pins meal yield, so the
## cook factor below is interim only. No fractional marker
## or sub-unit display exists on kitchen/stocks surfaces
## (19.1/19.7 captures), so none is invented.
const REGISTER_IDS := ["VERIFY-36.3-measurement"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "70.28"
const LABEL := "candidate interim project-chosen non-classic"
const FAMILIES := ["cook", "brew", "mill", "press", "render"]
const FORMS := ["single_items", "stacked_items",
	"bulk_volume", "partly_consumed_stack"]
# Per family: output unit, food-screen derivation (19.8),
# seed byproduct per consumed input unit (non-bulk), pin.
const FAMILY_ROWS := {
	"cook": {"output_unit": "prepared_meal_units",
		"food_total": "Other (19.8), summed meal units",
		"seed_per_unit": 0,
		"pin": "interim: cooking hardcoded, no raw pin"},
	"brew": {"output_unit": "drink_units",
		"food_total": "Drink (19.8), summed drink units",
		"seed_per_unit": 1,
		"pin": "raw BREW_DRINK_FROM_PLANT/GROWTH 1->5 +seed; "
			+ "MAKE_MEAD honey 150->5"},
	"mill": {"output_unit": "powder_units",
		"food_total": "not a food total; stocks Powder units",
		"seed_per_unit": 1,
		"pin": "raw PROCESS_PLANT_TO_BAG 1->5 +seed"},
	"press": {"output_unit": "liquid_units",
		"food_total": "not a food total; stocks Liquid units",
		"seed_per_unit": 0,
		"pin": "raw PRESS_OIL paste 150->1; PRESS_OIL_FRUIT/"
			+ "PRESS_HONEYCOMB 1->1, pressed glob returned"},
	"render": {"output_unit": "tallow_glob_units",
		"food_total": "not a food total; stocks Glob units",
		"seed_per_unit": 0,
		"pin": "raw RENDER_FAT fat glob 150->1 tallow"},
}
# Conversion per family x form: [input units per batch,
# output units per batch, measured_by] or [] impossible.
# Rounding happens ONCE PER JOB on the pooled draw, never
# per stack drawn from; remainder below one batch returns
# to the source stacks immediately (owner named, no carry
# to next job, no expiry because never carried).
const CONVERSIONS := {
	"cook": {"single_items": [1, 1, "count"],
		"stacked_items": [1, 1, "stack_quantity"],
		"bulk_volume": [],
		"partly_consumed_stack": [1, 1, "stack_quantity"]},
	"brew": {"single_items": [1, 5, "count"],
		"stacked_items": [1, 5, "stack_quantity"],
		"bulk_volume": [150, 5, "volume"],
		"partly_consumed_stack": [1, 5, "stack_quantity"]},
	"mill": {"single_items": [1, 5, "count"],
		"stacked_items": [1, 5, "stack_quantity"],
		"bulk_volume": [],
		"partly_consumed_stack": [1, 5, "stack_quantity"]},
	"press": {"single_items": [1, 1, "count"],
		"stacked_items": [1, 1, "stack_quantity"],
		"bulk_volume": [150, 1, "volume"],
		"partly_consumed_stack": [1, 1, "stack_quantity"]},
	"render": {"single_items": [],
		"stacked_items": [],
		"bulk_volume": [150, 1, "volume"],
		"partly_consumed_stack": [150, 1, "volume"]},
}
const HAZARDS := [
	"yield depending on stack fragmentation beyond printed "
		+ "bound: repaired (per-job pooled rounding, bound 0)",
	"remainders vanishing without a fate row: repaired "
		+ "(returned to source stack, owner named)",
	"food totals disagreeing with summed output units: "
		+ "repaired (19.8 totals derive from output units, "
		+ "display never feeds back into stored quantity)",
]
static func census() -> Array:
	var rows: Array = []
	for fam in FAMILIES:
		for form in FORMS:
			rows.append(tuple_for(fam, form))
	return rows
static func tuple_for(family: String, form: String) -> Dictionary:
	if not FAMILY_ROWS.has(family) or not FORMS.has(form):
		return {}
	var conv: Array = CONVERSIONS[family][form]
	var fam: Dictionary = FAMILY_ROWS[family]
	var impossible := conv.is_empty()
	var factor := "impossible combination"
	var measured := "impossible combination"
	if not impossible:
		factor = str(int(conv[1])) + "/" + str(int(conv[0])) \
			+ " output units per input unit"
		measured = str(conv[2])
	return {
		"family": family, "input_form": form,
		"impossible": impossible,
		"quantity": "input units drawn pooled per job; "
			+ "output " + str(fam["output_unit"]),
		"internal_unit_precision": "integer input/output "
			+ "units, exact; no fractional internal quantity",
		"display_unit": str(fam["output_unit"])
			+ "; no fractional marker on any surface",
		"conversion_factor": factor,
		"measured_by": measured,
		"rounding_point_direction": "once per job on pooled "
			+ "draw, floor to whole batches; never per stack",
		"remainder_owner": "source stacks the draw came from; "
			+ "returned immediately, never carried to next "
			+ "job, never destroyed",
		"accumulation_error_bound": "0 output units versus one "
			+ "large stack of same total when draw pools "
			+ "stacks; stranded remainder below one batch "
			+ "(< input units per batch) stays in source "
			+ "stacks until pooled draw reaches a batch",
		"consumer_reading_form": "internal output units; "
			+ "food total derivation: " + str(fam["food_total"]),
		"verify_row": REGISTER_IDS[0],
		"template_owner": TEMPLATE_OWNER,
		"registers": "140.16/444.13 cited by label only",
		"host": "19.21 cited, restated none",
		"pin": str(fam["pin"]),
		"label": LABEL,
	}
static func convert(family: String, form: String,
		stacks: Array, draw: int = -1) -> Dictionary:
	# One job: pool the draw across stacks in order, round
	# once per job, return the sub-batch remainder to the
	# source stacks. Input array is never mutated.
	var t := tuple_for(family, form)
	if t.is_empty():
		return {"ok": false, "reason": "unknown_family_or_form"}
	if bool(t["impossible"]):
		return {"ok": false, "reason": "impossible_combination",
			"tuple": t}
	var available := 0
	for s in stacks:
		if int(s) < 0:
			return {"ok": false, "reason": "negative_stack"}
		available += int(s)
	var want := available if draw < 0 else draw
	if want <= 0:
		return {"ok": false, "reason": "empty_draw"}
	if want > available:
		return {"ok": false, "reason": "draw_exceeds_available"}
	var conv: Array = CONVERSIONS[family][form]
	var in_per := int(conv[0])
	var out_per := int(conv[1])
	var batches := want / in_per
	var consumed := batches * in_per
	var output := batches * out_per
	var remainder := want - consumed
	# Allocate the draw across stacks in order; the remainder
	# returns to the last stacks drawn from, so each source
	# stack's net loss is named and sums to consumed.
	var net_loss: Array = []
	var left := want
	for s in stacks:
		var take := mini(int(s), left)
		left -= take
		net_loss.append(take)
	var give_back := remainder
	for i in range(net_loss.size() - 1, -1, -1):
		if give_back <= 0:
			break
		var back := mini(int(net_loss[i]), give_back)
		net_loss[i] = int(net_loss[i]) - back
		give_back -= back
	var seed_units := 0
	if form != "bulk_volume":
		seed_units = consumed \
			* int(FAMILY_ROWS[family]["seed_per_unit"])
	return {"ok": true, "family": family, "input_form": form,
		"drawn": want, "consumed": consumed, "output": output,
		"output_unit": str(FAMILY_ROWS[family]["output_unit"]),
		"seed_units": seed_units,
		"remainder_returned": remainder,
		"remainder_owner": "source stacks",
		"net_loss_per_stack": net_loss,
		"rounding": "once per job, floor to whole batches",
		"fragmentation_bound": 0,
		"stranded_below_batch": remainder,
		"food_total_derivation":
			str(FAMILY_ROWS[family]["food_total"]),
		"verify_row": REGISTER_IDS[0], "label": LABEL}
static func consumer_status() -> Dictionary:
	return {"status": "PARTIAL",
		"open_ids": OPEN_IDS.duplicate(),
		"template_owner": TEMPLATE_OWNER}
static func validate() -> Array:
	var e: Array = []
	if census().size() != FAMILIES.size() * FORMS.size():
		e.append("census size")
	for row in census():
		for k in ["quantity", "internal_unit_precision",
				"display_unit", "conversion_factor",
				"rounding_point_direction", "remainder_owner",
				"accumulation_error_bound",
				"consumer_reading_form", "verify_row",
				"measured_by", "label", "template_owner"]:
			if str(row.get(k, "")) == "":
				e.append("tuple missing " + k + " "
					+ str(row["family"]) + "/"
					+ str(row["input_form"]))
	if HAZARDS.size() != 3:
		e.append("hazards")
	return e
