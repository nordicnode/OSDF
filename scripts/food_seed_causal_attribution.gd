extends RefCounted
## Prompt 19.55 sole owner: food and seed causal
## attribution. Host 19.52 cited, restated none;
## neighbours 19.15/19.21/19.24/19.30 cited, not
## re-audited. Template owner 70.37 cited, never
## redefined; registers 140.22/444.19 by label only.
## Exact evidence: genuine interface.txt pins
## KITCHEN_COOK c / KITCHEN_BREW b (19.1); ref47
## kitchen surface shows categories, Ingredient
## Type/Number/Permissions and c/b/Tab footer with
## no meal-credit, spoilage-blame, seed-loss or
## legends-attribution marker, so none is invented.
## No staged genuine scene pins causal form, chain
## cutoff, credit/blame recipient, liability or
## persistence/decay, so every rule below is
## interim / project-chosen / non-classic, PARTIAL
## naming VERIFY-42.03-19-55-causality.
const TEMPLATE_OWNER := "70.37"
const VERIFY_ID := "VERIFY-42.03-19-55-causality"
const EFFECTS: Array[String] = [
	"meal_quality", "spoilage", "contamination",
	"seed_failure", "starvation"]
const FORMS: Array[String] = [
	"direct", "upstream", "custodial", "permission",
	"environmental", "shared", "counterfactual",
	"no_cause", "intervening_break"]
# effect -> forms that cannot occur for it.
const IMPOSSIBLE := {
	"meal_quality": ["no_cause"],
	"spoilage": ["direct", "no_cause"],
	"contamination": [],
	"seed_failure": ["no_cause"],
	"starvation": ["direct", "no_cause"],
}
const CHAIN := "grower-hauler-custodian-cook-eater; " + \
	"seed producer-permission-setter-planter"
const HAZARDS: Array[String] = [
	"meal_credit_or_spoilage_blame_by_last_touch: " + \
		"repaired interim; hauling, serving and " + \
		"eating links carry no meal credit or " + \
		"spoilage blame",
	"environmental_rot_blamed_on_a_dwarf: " + \
		"repaired interim; inevitable rot is " + \
		"environmental with no dwarf blamed, " + \
		"custodial blame only where preventable " + \
		"storage failure is rowed",
	"seed_stock_loss_attributed_to_the_eater: " + \
		"repaired interim; cooking seed stock " + \
		"attributes to permission-setter primary " + \
		"and cook direct, never the eater or " + \
		"planter",
	"grower_credit_surviving_or_vanishing_contrary_" + \
		"to_cutoff: repaired interim; grower " + \
		"shares meal credit through hauling and " + \
		"good storage, poor intervening storage " + \
		"breaks grower credit and creates " + \
		"custodial blame for quality loss",
]
const CONSUMERS: Array[String] = [
	"legends", "relationships", "counts", "claims"]


static func census() -> Array:
	var rows: Array = []
	for effect in EFFECTS:
		for form in FORMS:
			rows.append(_row(effect, form))
	return rows


static func _row(effect: String,
		form: String) -> Dictionary:
	var impossible := ""
	if IMPOSSIBLE[effect].has(form):
		impossible = "impossible: " + form + \
			" form cannot cause " + effect
	return {
		"subject_host": "19.52 cited restated none",
		"effect_class": effect,
		"causal_form": form,
		"direct_cause": _direct(effect, form),
		"upstream_grower_producer":
			_upstream(effect, form),
		"indirect_orderer_builder_handler":
			_indirect(effect, form),
		"custodian": _custodian(effect, form),
		"permission_setter":
			_permission(effect, form),
		"environmental_cause":
			_environment(effect, form),
		"intervening_agents_chain_break":
			"poor intervening storage breaks " + \
			"grower meal credit and creates " + \
			"custodial blame; a permission change " + \
			"allowing seed cooking creates " + \
			"permission blame and breaks planter " + \
			"chain; hauling and eating break " + \
			"nothing and carry no credit or blame",
		"chain_links": CHAIN,
		"chain_cutoff": _cutoff(effect),
		"counterfactual": _counterfactual(effect),
		"multi_cause_shared_credit":
			"shared form prints recipient set and " + \
			"split, never cook alone by default; " + \
			"meal credit cook one half, ingredient " + \
			"growers share one half equally; seed " + \
			"cooking liability permission-setter " + \
			"primary, cook direct",
		"no_cause_unknown_marking":
			"explicit no-cause/unknown marking " + \
			"distinct from missing data; unknown " + \
			"contamination source records explicit " + \
			"unknown, never blank and never a " + \
			"guessed dwarf",
		"credit_recipients": _credit(effect, form),
		"blame_liability_recipients":
			_blame(effect, form),
		"attribution_persistence":
			"meal credit and legends attribution " + \
			"persist, no decay; custodial and " + \
			"permission relationship blame decays " + \
			"after one year",
		"correction_decay":
			"correction supersedes rather than " + \
			"silently rewrites and reaches legends " + \
			"relationships counts claims without " + \
			"reviving decayed blame; no decay of " + \
			"legends attribution",
		"save_load_retire_mode":
			"save load retire mode transfer preserve " + \
			"producer custodian and permission " + \
			"attribution as-of saved moment without " + \
			"reassigning to current holder, loader " + \
			"or reclaimer",
		"feedback_surface":
			"no meal-credit spoilage-blame seed-loss " + \
			"or legends marker on kitchen surface; " + \
			"identical rows present identical " + \
			"surfaces",
		"verify_id": VERIFY_ID,
		"interim_label": "interim project-chosen " + \
			"non-classic PARTIAL naming 70.37",
		"impossible": impossible,
	}


static func _direct(e: String, f: String) -> String:
	match e:
		"meal_quality":
			return "cook hand at cooking link"
		"spoilage":
			return "no direct agent; decay process"
		"contamination":
			return "contaminating agent where rowed, " + \
				"else explicit unknown"
		"seed_failure":
			return "cook where seed stock cooked, " + \
				"else no direct agent"
		_:
			return "no direct agent; deprivation"


static func _upstream(e: String,
		f: String) -> String:
	match e:
		"meal_quality":
			return "ingredient growers share credit " + \
				"through hauling and good storage"
		"seed_failure":
			return "seed producer upstream; producer " + \
				"blamed only where non-viable seed " + \
				"is rowed"
		_:
			return "grower or producer upstream " + \
				"carries no blame by default"


static func _indirect(e: String,
		f: String) -> String:
	match e:
		"meal_quality":
			return "hauler handler carries no credit"
		"seed_failure":
			return "planter handler carries no blame " + \
				"for seed cooked before planting"
		_:
			return "hauler and eater handlers carry " + \
				"no blame"


static func _custodian(e: String,
		f: String) -> String:
	match e:
		"spoilage", "meal_quality":
			return "custodian blamed only where " + \
				"preventable poor storage is rowed"
		"starvation":
			return "custodian blamed only where " + \
				"withholding accessible food is rowed"
		_:
			return "custodian carries no blame by " + \
				"default"


static func _permission(e: String,
		f: String) -> String:
	match e:
		"seed_failure":
			return "permission-setter primary where " + \
				"seed cooking was permitted"
		"starvation":
			return "permission-setter blamed only " + \
				"where food access was forbidden " + \
				"by permission"
		_:
			return "permission-setter carries no " + \
				"credit or blame by default"


static func _environment(e: String,
		f: String) -> String:
	match e:
		"spoilage":
			return "time temperature and exposure; " + \
				"inevitable rot environmental"
		"seed_failure":
			return "soil season and moisture for " + \
				"germination failure"
		"starvation":
			return "no accessible food"
		"contamination":
			return "environmental contaminant where " + \
				"rowed, else explicit unknown"
		_:
			return "ingredient condition upstream of " + \
				"cook, credited to growers"


static func _cutoff(e: String) -> String:
	match e:
		"meal_quality":
			return "grower credit cut off by poor " + \
				"intervening storage; meal credit " + \
				"ends at cooking link, serving and " + \
				"eating carry none"
		"seed_failure":
			return "seed chain cut off at permission " + \
				"decision allowing cooking; planter " + \
				"link never reached"
		_:
			return "attribution at effect link; later " + \
				"hauling disposal or eating carries " + \
				"no credit or blame"


static func _counterfactual(e: String) -> String:
	match e:
		"spoilage":
			return "with rowed proper storage " + \
				"preventable spoilage does not occur; " + \
				"inevitable decay occurs regardless " + \
				"and blames no dwarf"
		"seed_failure":
			return "without seed-cooking permission " + \
				"seed reaches planter; with viable " + \
				"seed and rowed season germination " + \
				"failure is environmental"
		"starvation":
			return "with accessible food no " + \
				"starvation; permission forbidding " + \
				"access is the counterfactual cause " + \
				"where rowed"
		"meal_quality":
			return "without poor storage grower " + \
				"credit survives to the meal"
		_:
			return "without rowed contaminant no " + \
				"contamination; unknown source stays " + \
				"explicit unknown"


static func _credit(e: String, f: String) -> String:
	if e == "meal_quality":
		return "cook one half, ingredient growers " + \
			"share one half equally"
	return "no credit"


static func _blame(e: String, f: String) -> String:
	match e:
		"meal_quality":
			return "custodian only where poor storage " + \
				"quality loss rowed, else no blame"
		"spoilage":
			return "custodian only where preventable " + \
				"storage failure rowed, else no blame"
		"contamination":
			return "rowed contaminating agent, else " + \
				"no blame with explicit unknown"
		"seed_failure":
			return "permission-setter primary and " + \
				"cook direct where seed cooked; " + \
				"environmental germination failure " + \
				"no blame; never eater or planter"
		_:
			return "permission-setter or custodian " + \
				"only where withholding rowed, else " + \
				"no blame; never eater"


## Attribute one food/seed event. Event keys:
## effect, grower_id, ingredient_growers (Array),
## hauler_id, custodian_id, cook_id, eater_id,
## permission_setter_id, planter_id,
## seed_producer_id, source_id, storage
## ("good"/"poor"), quality_good, preventable,
## neglect, seed_stock_cooked, food_forbidden,
## last_toucher_id. IDs are ints; 0 means none
## rowed. Never mutates the event.
static func attribute(event: Dictionary) -> Dictionary:
	var effect := str(event.get("effect", ""))
	if not EFFECTS.has(effect):
		return {"ok": false,
			"reason": "unknown_effect"}
	var custodian := int(event.get("custodian_id", 0))
	var cook := int(event.get("cook_id", 0))
	var setter := int(event.get(
		"permission_setter_id", 0))
	var source := int(event.get("source_id", 0))
	var credit: Array = []
	var credit_split := {}
	var blame: Array = []
	var form := "direct"
	var direct := "unknown"
	var environmental := "no environmental cause"
	var unknown := false
	match effect:
		"meal_quality":
			direct = "cook:%d" % cook if cook != 0 \
				else "unknown cook"
			unknown = cook == 0
			var growers: Array = event.get(
				"ingredient_growers", [])
			if growers.is_empty() and int(event.get(
					"grower_id", 0)) != 0:
				growers = [int(event["grower_id"])]
			var poor := str(event.get("storage",
				"good")) == "poor"
			if poor:
				# Intervening poor storage breaks
				# grower credit; quality loss is
				# custodial, never grower blame.
				form = "intervening_break"
				if cook != 0:
					credit = [cook]
					credit_split[cook] = 1.0
				if not bool(event.get(
						"quality_good", true)) \
						and custodian != 0:
					blame = [custodian]
			else:
				form = "shared"
				var cook_share := 0.5
				if growers.is_empty():
					cook_share = 1.0
				if cook != 0:
					credit.append(cook)
					credit_split[cook] = cook_share
				if not growers.is_empty():
					var share := 0.5 / float(
						growers.size())
					if cook == 0:
						share = 1.0 / float(
							growers.size())
					for g in growers:
						if not credit.has(int(g)):
							credit.append(int(g))
						credit_split[int(g)] = share
		"spoilage":
			direct = "no direct agent"
			environmental = "time temperature " + \
				"and exposure"
			if bool(event.get("preventable", false)) \
					and bool(event.get(
						"neglect", false)) \
					and custodian != 0:
				form = "custodial"
				blame = [custodian]
			else:
				# Inevitable rot: environmental,
				# no dwarf blamed.
				form = "environmental"
		"contamination":
			if source != 0:
				form = "direct"
				direct = "source:%d" % source
				blame = [source]
			else:
				form = "no_cause"
				direct = "explicit unknown source"
				environmental = "explicit unknown"
				unknown = true
		"seed_failure":
			if bool(event.get("seed_stock_cooked",
					false)):
				form = "permission"
				direct = "cook:%d" % cook \
					if cook != 0 else "unknown cook"
				unknown = cook == 0
				if setter != 0:
					blame.append(setter)
				if cook != 0 and cook != setter:
					blame.append(cook)
				# Eater and planter never blamed.
			else:
				form = "environmental"
				direct = "no direct agent"
				environmental = "soil season " + \
					"and moisture"
		"starvation":
			direct = "no direct agent"
			environmental = "no accessible food"
			if bool(event.get("food_forbidden",
					false)) and setter != 0:
				form = "permission"
				blame = [setter]
			elif bool(event.get("neglect", false)) \
					and custodian != 0:
				form = "custodial"
				blame = [custodian]
			else:
				form = "environmental"
			# Eater never blamed.
	var legends: Array = credit.duplicate()
	for b in blame:
		if not legends.has(b):
			legends.append(b)
	return {
		"ok": true,
		"effect": effect,
		"causal_form": form,
		"direct_cause": direct,
		"environmental_cause": environmental,
		"chain_links": CHAIN,
		"chain_cutoff": _cutoff(effect),
		"counterfactual": _counterfactual(effect),
		"credit": credit,
		"credit_split": credit_split,
		"blame": blame,
		"legends": legends,
		"unknown_marking": "explicit unknown" if \
			unknown else "",
		"persistence": "meal credit and legends " + \
			"no decay; relationship blame decays " + \
			"after one year",
		"consumers": CONSUMERS.duplicate(),
		"superseded": false,
		"verify_id": VERIFY_ID,
	}


## Correction supersedes, never silently rewrites;
## reaches every consumer the original reached.
static func correct(record: Dictionary,
		credit: Array, blame: Array,
		reason: String) -> Dictionary:
	if not bool(record.get("ok", false)):
		return {"ok": false, "reason": "bad_record"}
	if bool(record.get("superseded", false)):
		return {"ok": false,
			"reason": "already_superseded"}
	var old := record.duplicate(true)
	old["superseded"] = true
	var new := record.duplicate(true)
	new["credit"] = credit.duplicate()
	new["blame"] = blame.duplicate()
	new["legends"] = credit.duplicate()
	new["correction_reason"] = reason
	new["supersedes"] = old
	new["consumers"] = CONSUMERS.duplicate()
	return new


static func serialize(record: Dictionary) -> String:
	return JSON.stringify(record)


static func deserialize(text: String) -> Dictionary:
	var parsed: Variant = JSON.parse_string(text)
	if typeof(parsed) != TYPE_DICTIONARY:
		return {"ok": false, "reason": "bad_save"}
	return parsed
