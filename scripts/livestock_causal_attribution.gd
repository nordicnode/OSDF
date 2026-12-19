extends RefCounted
## Prompt 19.53 sole owner: livestock causal
## attribution. Host 19.50 cited, restated none;
## neighbours 19.25/19.29/19.39/19.49 cited, not
## re-audited. Template owner 70.37 cited, never
## redefined; registers 140.22/444.19 by label only.
## Exact evidence: genuine interface.txt pins animal
## order keys (19.39 PET_BUTCHER/PET_GELD/training);
## ref46 animals surface shows per-animal rows and
## owner labels with no kill-credit, grief-blame,
## trainer-credit or legends-attribution marker, so
## none is invented. No staged genuine scene pins
## causal form, chain cutoff, credit/blame recipient,
## liability or persistence/decay, so every rule
## below is interim / project-chosen / non-classic,
## PARTIAL naming VERIFY-42.01-19-53-causality.
const TEMPLATE_OWNER := "70.37"
const VERIFY_ID := "VERIFY-42.01-19-53-causality"
const EXITS: Array[String] = [
	"slaughter", "predation", "starvation",
	"trap_death", "gelding", "training_gain",
	"training_reversion", "natural_death"]
const FORMS: Array[String] = [
	"direct", "ordered", "custodial",
	"environmental", "shared", "counterfactual",
	"no_cause", "intervening_break"]
# exit -> forms that cannot occur for it.
const IMPOSSIBLE := {
	"slaughter": ["environmental", "no_cause"],
	"predation": ["ordered", "no_cause"],
	"starvation": ["direct", "ordered", "no_cause"],
	"trap_death": ["environmental", "no_cause"],
	"gelding": ["environmental", "no_cause",
		"counterfactual"],
	"training_gain": ["environmental", "no_cause",
		"intervening_break"],
	"training_reversion": ["direct", "ordered",
		"shared"],
	"natural_death": ["direct", "ordered",
		"custodial", "shared", "intervening_break"],
}
const CHAIN := "order-claim-restraint-blow-death-" + \
	"butchery"
const HAZARDS: Array[String] = [
	"kill_or_grief_credit_on_last_toucher: " + \
		"repaired interim; butchery/hauling link " + \
		"carries no kill credit or grief blame",
	"environmental_death_blamed_on_owner: " + \
		"repaired interim; environmental cause " + \
		"names no agent unless custodial neglect " + \
		"is rowed",
	"trainer_credit_to_non_trainer: repaired " + \
		"interim; credit splits over rowed " + \
		"trainers only, never last toucher",
	"attribution_surviving_or_decaying_contrary_" + \
		"to_rows: repaired interim; legends and " + \
		"trainer credit persist no decay, grief " + \
		"blame persists until correction " + \
		"supersedes, correction reaches every " + \
		"consumer the original reached",
]
const CONSUMERS: Array[String] = [
	"legends", "relationships", "counts", "claims"]


static func census() -> Array:
	var rows: Array = []
	for exit_class in EXITS:
		for form in FORMS:
			rows.append(_row(exit_class, form))
	return rows


static func _row(exit_class: String,
		form: String) -> Dictionary:
	var impossible := ""
	if IMPOSSIBLE[exit_class].has(form):
		impossible = "impossible: " + form + \
			" form cannot cause " + exit_class
	return {
		"subject_host": "19.50 cited restated none",
		"exit_class": exit_class,
		"causal_form": form,
		"effect_class": exit_class,
		"direct_cause": _direct(exit_class, form),
		"indirect_orderer_builder_handler":
			_indirect(exit_class, form),
		"environmental_cause":
			_environment(exit_class, form),
		"intervening_agents_chain_break":
			"predator interrupting slaughter breaks " + \
			"order chain and redirects kill credit " + \
			"to predator; rescuer before blow " + \
			"breaks chain with no exit; new owner " + \
			"redirects grief recipient only, never " + \
			"kill credit",
		"chain_links": CHAIN,
		"chain_cutoff": _cutoff(exit_class),
		"counterfactual": _counterfactual(exit_class),
		"multi_cause_shared_credit":
			"shared form prints recipient set and " + \
			"split, never single winner by default; " + \
			"ordered slaughter of another dwarf pet " + \
			"splits liability orderer primary actor " + \
			"direct; training by several hands " + \
			"splits trainer credit equally",
		"no_cause_unknown_marking":
			"explicit no-cause/unknown marking " + \
			"distinct from missing data; missing " + \
			"actor on a direct exit records " + \
			"unknown actor, never blank",
		"credit_recipients": _credit(exit_class, form),
		"blame_liability_recipients":
			_blame(exit_class, form),
		"grief_recipient": _grief(exit_class, form),
		"trainer_skill_recipient":
			_trainer(exit_class, form),
		"legends_recipient": _legends(exit_class, form),
		"attribution_persistence":
			"legends and trainer credit persist, " + \
			"no decay; grief blame persists until " + \
			"correction supersedes",
		"correction_decay":
			"correction supersedes rather than " + \
			"silently rewrites and reaches legends " + \
			"relationships counts claims; no decay " + \
			"of legends attribution",
		"save_load_retire_mode":
			"save load retire mode transfer preserve " + \
			"attribution as-of saved moment without " + \
			"reassigning to loader or reclaimer",
		"feedback_surface":
			"no credit blame knower or odds marker " + \
			"on animals surface; identical rows " + \
			"present identical surfaces",
		"verify_id": VERIFY_ID,
		"interim_label": "interim project-chosen " + \
			"non-classic PARTIAL naming 70.37",
		"impossible": impossible,
	}


static func _direct(e: String, f: String) -> String:
	match e:
		"slaughter":
			return "butcher hand at blow link"
		"predation":
			return "predator"
		"starvation":
			return "no direct agent; deprivation"
		"trap_death":
			return "trap mechanism"
		"gelding":
			return "gelder hand"
		"training_gain":
			return "trainer hand or hands"
		"training_reversion":
			return "no direct agent; time decay"
		_:
			return "no direct agent; explicit " + \
				"no-cause/unknown"


static func _indirect(e: String, f: String) -> String:
	match e:
		"slaughter", "gelding":
			return "orderer indirect; custodian " + \
				"handler at restraint link carries " + \
				"no kill credit"
		"trap_death":
			return "trap builder indirect; trap " + \
				"orderer shared where rowed"
		"starvation":
			return "custodian only where neglect " + \
				"rowed; owner not blamed by default"
		"training_gain", "training_reversion":
			return "assigned trainer handler; " + \
				"reversion blames no handler"
		_:
			return "no indirect agent"


static func _environment(e: String,
		f: String) -> String:
	match e:
		"starvation":
			return "no food or pasture access"
		"training_reversion":
			return "elapsed time without training"
		"natural_death":
			return "age; explicit no-cause/unknown " + \
				"where age unrowed"
		"predation":
			return "wild predator presence"
		_:
			return "no environmental cause"


static func _cutoff(e: String) -> String:
	match e:
		"slaughter":
			return "kill credit and grief blame cut " + \
				"off at death link; butchery link " + \
				"carries neither"
		"training_gain":
			return "trainer credit at completed " + \
				"training session link"
		"gelding":
			return "credit at gelding link; no death " + \
				"or butchery link"
		_:
			return "attribution at death or exit " + \
				"link; later hauling butchery " + \
				"carries no credit or blame"


static func _counterfactual(e: String) -> String:
	match e:
		"slaughter":
			return "without order no claim restraint " + \
				"or blow; without restraint blow " + \
				"still rowed to actor"
		"predation":
			return "without predator animal lives " + \
				"and any slaughter chain continues"
		"starvation":
			return "with food or pasture access no " + \
				"starvation exit"
		"trap_death":
			return "without trap no death at tile"
		"training_reversion":
			return "with continued training no " + \
				"reversion"
		_:
			return "no counterfactual agent rowed"


static func _credit(e: String, f: String) -> String:
	match e:
		"slaughter":
			return "kill credit actor"
		"predation":
			return "kill credit predator"
		"trap_death":
			return "kill credit trap builder"
		"gelding":
			return "skill credit gelder"
		"training_gain":
			return "trainer credit split over " + \
				"rowed trainers"
		_:
			return "no credit"


static func _blame(e: String, f: String) -> String:
	match e:
		"slaughter":
			return "pet grief blame shared orderer " + \
				"primary actor direct; non-pet no " + \
				"blame"
		"starvation":
			return "custodian only where neglect " + \
				"rowed else no blame"
		"trap_death":
			return "pet grief blame trap builder; " + \
				"wild no blame"
		_:
			return "no blame"


static func _grief(e: String, f: String) -> String:
	if e in ["gelding", "training_gain",
			"training_reversion"]:
		return "no grief; not a death"
	return "owner where pet, else no grief " + \
		"recipient"


static func _trainer(e: String, f: String) -> String:
	if e == "training_gain":
		return "rowed trainers split equally"
	return "no trainer credit"


static func _legends(e: String, f: String) -> String:
	match e:
		"slaughter":
			return "actor and orderer"
		"predation":
			return "predator"
		"trap_death":
			return "trap builder"
		"training_gain":
			return "rowed trainers"
		"natural_death":
			return "explicit no-cause/unknown"
		_:
			return "environmental cause named, " + \
				"no agent"


## Attribute one exit event. Event keys: exit,
## animal_id, owner_id, orderer_id, actor_id,
## custodian_id, builder_id, pet, neglect,
## intervening, trainers (Array), last_toucher_id.
## IDs are ints; 0 means none rowed. Returns the
## attribution record; never mutates the event.
static func attribute(event: Dictionary) -> Dictionary:
	var exit_class := str(event.get("exit", ""))
	if not EXITS.has(exit_class):
		return {"ok": false,
			"reason": "unknown_exit"}
	var owner := int(event.get("owner_id", 0))
	var orderer := int(event.get("orderer_id", 0))
	var actor := int(event.get("actor_id", 0))
	var custodian := int(event.get("custodian_id", 0))
	var builder := int(event.get("builder_id", 0))
	var pet := bool(event.get("pet", false))
	var intervening := str(event.get(
		"intervening", "none"))
	var credit: Array = []
	var blame: Array = []
	var form := "direct"
	var direct := "unknown"
	var environmental := "no environmental cause"
	var unknown := false
	# Intervening predator breaks a slaughter chain:
	# kill credit redirects, orderer/actor carry none.
	if exit_class == "slaughter" and \
			intervening == "predator":
		exit_class = "predation"
		form = "intervening_break"
		actor = int(event.get("predator_id", 0))
	if intervening == "rescuer" and \
			exit_class == "slaughter":
		return {"ok": true, "exit": exit_class,
			"causal_form": "intervening_break",
			"chain_broken": true, "exit_occurred":
				false, "credit": [], "blame": [],
			"grief_recipient": 0,
			"trainer_credit": {},
			"legends": [],
			"direct_cause": "rescuer broke chain " + \
				"before blow",
			"environmental_cause": environmental,
			"unknown_marking": "",
			"consumers": CONSUMERS.duplicate(),
			"verify_id": VERIFY_ID}
	match exit_class:
		"slaughter":
			form = "shared" if orderer != 0 and \
				orderer != actor else "direct"
			direct = "actor:%d" % actor if actor != 0 \
				else "unknown actor"
			unknown = actor == 0
			if actor != 0:
				credit = [actor]
			if pet:
				if orderer != 0 and orderer != actor:
					blame = [orderer, actor]
				elif actor != 0:
					blame = [actor]
		"predation":
			direct = "predator:%d" % actor if \
				actor != 0 else "unknown predator"
			unknown = actor == 0
			environmental = "wild predator presence"
			if form != "intervening_break":
				form = "environmental"
			if actor != 0:
				credit = [actor]
			# No dwarf blame; owner never blamed.
		"starvation":
			environmental = "no food or pasture access"
			direct = "no direct agent"
			if bool(event.get("neglect", false)) and \
					custodian != 0:
				form = "custodial"
				blame = [custodian]
			else:
				form = "environmental"
		"trap_death":
			form = "ordered" if builder != 0 \
				else "direct"
			direct = "trap mechanism"
			if builder != 0:
				credit = [builder]
				if pet:
					blame = [builder]
			else:
				unknown = true
				direct = "trap mechanism; " + \
					"unknown builder"
		"gelding":
			form = "ordered" if orderer != 0 \
				else "direct"
			direct = "actor:%d" % actor if actor != 0 \
				else "unknown actor"
			unknown = actor == 0
			if actor != 0:
				credit = [actor]
		"training_gain":
			form = "shared"
			direct = "trainer hands"
		"training_reversion":
			form = "environmental"
			direct = "no direct agent"
			environmental = \
				"elapsed time without training"
		"natural_death":
			form = "no_cause"
			direct = "explicit no-cause/unknown"
			environmental = "age"
			unknown = true
	# Trainer credit splits over rowed trainers only.
	var trainer_credit := {}
	if exit_class == "training_gain":
		var trainers: Array = event.get("trainers", [])
		if trainers.is_empty():
			return {"ok": false,
				"reason": "no_trainer_rowed"}
		var share := 1.0 / float(trainers.size())
		for t in trainers:
			trainer_credit[int(t)] = share
		credit = trainers.duplicate()
	var grief := 0
	if pet and exit_class not in ["gelding",
			"training_gain", "training_reversion"]:
		grief = owner
		# New owner redirects grief recipient only.
		if intervening == "new_owner":
			grief = int(event.get("new_owner_id",
				owner))
	var legends: Array = credit.duplicate()
	if exit_class == "slaughter" and orderer != 0 \
			and not legends.has(orderer):
		legends.append(orderer)
	return {
		"ok": true,
		"exit": exit_class,
		"animal_id": int(event.get("animal_id", 0)),
		"causal_form": form,
		"direct_cause": direct,
		"environmental_cause": environmental,
		"chain_links": CHAIN,
		"chain_cutoff": _cutoff(exit_class),
		"counterfactual": _counterfactual(exit_class),
		"credit": credit,
		"blame": blame,
		"grief_recipient": grief,
		"trainer_credit": trainer_credit,
		"legends": legends,
		"unknown_marking": "explicit unknown" if \
			unknown else "",
		"persistence": "legends no decay; grief " + \
			"blame persists until correction",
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
