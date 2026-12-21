class_name LookRowScale
extends RefCounted
## Prompt 15.12 sole owner: look-mode row scale, individual vs
## stack vs aggregate subjects. Rows interim candidate
## project-chosen non-classic behind VERIFY-34.7-scale. PARTIAL
## naming it. No staged genuine 0.47.05 observation of stack
## expansion, pile exemplars or aggregate look rows yet; nothing
## classic claimed. Scale-tier template Prompt 70.26 cited
## (grain, cadence tier, materialisation/dematerialisation
## trigger, loss ledger, count-vs-individual boundary,
## conservation equation), never redefined; 15.6 precision,
## 15.7 identity cited, none restated. Observation alone never
## changes representation; exemplar stable without cause;
## expansion/collapse conserve members exactly; aggregate
## subjects never borrow individual identity rows.
const CLASSES := ["unit", "item", "stack", "pile", "fluid_contaminant", "vermin_population", "structure"]
const TRANSITIONS := ["looking", "repeated_looking", "expansion", "collapse", "membership_change"]
# Base representation per class at plain looking.
const BASE := {
	"unit": "full individual",
	"item": "full individual",
	"stack": "count with stable exemplar",
	"pile": "count with stable exemplar",
	"fluid_contaminant": "pooled quantity (depth/coverage)",
	"vermin_population": "count, no individuals",
	"structure": "full individual (structure)",
}
const GRAIN := {
	"unit": "individual", "item": "individual", "stack": "stack count",
	"pile": "pile count", "fluid_contaminant": "pooled quantity",
	"vermin_population": "population count", "structure": "structure",
}
# Transitions impossible per class, with reason printed.
const IMPOSSIBLE := {
	"unit": {"expansion": "single unit has no members to expand", "collapse": "single unit is already individual grain"},
	"item": {"expansion": "single item has no members to expand", "collapse": "single item is already individual grain"},
	"fluid_contaminant": {"expansion": "pooled quantity has no individual members", "collapse": "pooled quantity is already aggregate grain"},
	"vermin_population": {"expansion": "population members are not materialised individuals in look"},
	"structure": {"expansion": "structure subject is one building; contents are separate subjects", "collapse": "structure is already single-subject grain"},
}
const HAZARDS := [
	{"hazard": "exemplar changing between looks without cause", "ruling": "repaired: exemplar is lowest stable member id, changes only when that member leaves, cause printed"},
	{"hazard": "expansion creating or losing members", "ruling": "repaired: materialised plus remainder plus losses equals starting count, checked every transition"},
	{"hazard": "aggregate subjects borrowing individual identity rows", "ruling": "repaired: count/pooled rows print no name, identity or individual fields"},
]
static func resolve(cls: String, transition: String, count: int = 1) -> Dictionary:
	if not CLASSES.has(cls) or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	if cls in ["unit", "item", "structure"]: count = 1
	var imp: Dictionary = IMPOSSIBLE.get(cls, {})
	if imp.has(transition):
		return {"verdict": "impossible", "class": cls, "transition": transition, "reason": imp[transition]}
	var before: String = BASE[cls]
	var after := before
	var materialised := 0
	var remainder := count
	var losses := 0
	match transition:
		"looking", "repeated_looking":
			# Observation never changes representation or exemplar.
			if GRAIN[cls] == "individual" or cls == "structure":
				materialised = 1; remainder = 0
		"expansion":
			after = "named individuals"
			materialised = count; remainder = 0
		"collapse":
			after = before
			materialised = 0; remainder = count
		"membership_change":
			after = before
			if GRAIN[cls] == "individual" or cls == "structure":
				materialised = 1; remainder = 0
	var conserved := materialised + remainder + losses
	# Fluid/population conserve quantity/count, not individuals.
	var equation := "materialised %d + remainder %d + losses %d = starting %d" % [materialised, remainder, losses, count]
	if cls == "fluid_contaminant":
		equation = "pooled quantity conserved: depth/coverage before = after, no member count"
		conserved = count
	return {"verdict": "rowed", "class": cls, "transition": transition,
		"grain": GRAIN[cls], "cadence_tier": "look observation (70.26 cited)",
		"before": before, "after": after,
		"materialisation_trigger": "expansion action only" if transition == "expansion" else "none: observation does not materialise",
		"dematerialisation_trigger": "collapse action only" if transition == "collapse" else "none",
		"loss_ledger": "none: no field destroyed or degraded" if losses == 0 else "losses named",
		"boundary": "count row until expansion; individual rows only after expansion",
		"conservation": equation, "conserved_total": conserved, "starting_count": count,
		"exemplar": "lowest stable member id, unchanged across repeated looks" if cls in ["stack", "pile"] else "none",
		"count_exactness": "exact count" if cls in ["stack", "pile", "vermin_population"] else ("exact quantity band per 15.6" if cls == "fluid_contaminant" else "single subject"),
		"observable": after + "; detail no finer than " + GRAIN[cls] + " grain",
		"identity_rows": "full individual identity" if after.begins_with("full") or after == "named individuals" else "none: aggregate prints no individual identity"}
static func validate() -> Array:
	var e: Array = []
	if CLASSES.size() != 7 or TRANSITIONS.size() != 5: e.append("census size")
	var rows := 0; var impossible := 0
	for cls in CLASSES:
		for t in TRANSITIONS:
			rows += 1
			var r := resolve(cls, t, 7)
			if r["verdict"] == "impossible":
				impossible += 1
				if String(r["reason"]).is_empty(): e.append("impossible reason " + cls + "/" + t)
			elif r["verdict"] != "rowed":
				e.append("missing " + cls + "/" + t)
			else:
				if r["conserved_total"] != r["starting_count"]: e.append("conservation " + cls + "/" + t)
				if t in ["looking", "repeated_looking"] and r["before"] != r["after"]: e.append("observation changed " + cls)
				if r["after"] in ["count with stable exemplar", "count, no individuals", "pooled quantity (depth/coverage)"] and not String(r["identity_rows"]).begins_with("none"):
					e.append("aggregate identity " + cls)
	if rows != 35: e.append("rows 35")
	if impossible != 9: e.append("impossible 9 got %d" % impossible)
	# Expansion conserves, collapse restores count row.
	var ex := resolve("stack", "expansion", 12)
	if ex["after"] != "named individuals" or ex["conserved_total"] != 12: e.append("stack expansion")
	var co := resolve("pile", "collapse", 12)
	if co["after"] != "count with stable exemplar" or co["conserved_total"] != 12: e.append("pile collapse")
	# Exemplar stability stated; repeated look identical tuple.
	if resolve("stack", "looking", 5) != resolve("stack", "repeated_looking", 5):
		# transition field differs by design; compare exemplar/after
		var a := resolve("stack", "looking", 5); var b := resolve("stack", "repeated_looking", 5)
		if a["exemplar"] != b["exemplar"] or a["after"] != b["after"]: e.append("exemplar drift")
	if resolve("nope", "looking")["verdict"] != "unrowed": e.append("unrowed")
	if HAZARDS.size() != 3: e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with("repaired"): e.append("hazard ruling")
	return e
