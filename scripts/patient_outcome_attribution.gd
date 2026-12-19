extends RefCounted
## Prompt 19.54 sole owner: patient outcome
## attribution. Host 19.51 cited, restated none;
## neighbours 19.40/19.43/19.46/19.48 cited, not
## re-audited. Template owner 70.37 cited, never
## redefined; registers 140.22/444.19 by label only.
## Exact evidence: genuine interface.txt pins only
## health keys (19.4 A_STATUS_HEALTH/UNITVIEW_HEALTH,
## D_STATUS_OVERALL_HEALTH_RECENTER r); 19.4 health
## surface shows patients/supplies with no kill-credit,
## healing-credit, blame or legends-attribution
## marker, so none is invented. No staged genuine
## scene pins causal form, chain cutoff, credit/blame
## recipient, liability or persistence/decay, so
## every rule below is interim / project-chosen /
## non-classic, PARTIAL naming
## VERIFY-42.02-19-54-causality.
const TEMPLATE_OWNER := "70.37"
const VERIFY_ID := "VERIFY-42.02-19-54-causality"
const OUTCOMES: Array[String] = [
	"recovered", "impaired", "relapsed", "dead",
	"amputation", "infection"]
const FORMS: Array[String] = [
	"direct", "indirect", "environmental", "shared",
	"counterfactual", "no_cause", "intervening_break"]
# outcome -> forms that cannot occur for it. Unknown
# inflictor/source is explicit unknown marking, never
# no_cause: a wound/infection always had a source.
const IMPOSSIBLE := {
	"recovered": ["no_cause"],
	"impaired": ["no_cause"],
	"relapsed": ["no_cause"],
	"dead": [],
	"amputation": ["no_cause", "counterfactual"],
	"infection": ["no_cause", "counterfactual"],
}
const CHAIN := "infliction-infection-diagnosis-" + \
	"treatment-delay-supply-outcome"
# Interim decay: relationship blame decays after one
# year (403200 ticks, Prompt 1 calendar); legends
# kill/healing attribution never decays.
const BLAME_DECAY_TICKS := 403200
const HAZARDS: Array[String] = [
	"wound_death_kill_credit_contrary_to_cutoff: " + \
		"repaired interim; kill credit stays with " + \
		"inflictor through infection delay and " + \
		"shortage, only a new intervening infliction " + \
		"breaks the chain and redirects it",
	"healing_credit_to_non_treating_dwarf: " + \
		"repaired interim; credit splits over rowed " + \
		"treaters only, never diagnoser rescuer or " + \
		"last toucher; no treater means natural " + \
		"healing and no credit",
	"delay_or_shortage_blame_on_inflictor_alone: " + \
		"repaired interim; where the counterfactual " + \
		"row says timely treatment or supplies would " + \
		"have changed the outcome, blame is shared " + \
		"with the rowed delay/supply responsible, " + \
		"death despite treatment blames no treater",
	"blame_persisting_past_decay: repaired interim; " + \
		"relationship blame decays after one year " + \
		"to record only, legends attribution persists " + \
		"no decay, correction supersedes and reaches " + \
		"every consumer the original reached",
]
const CONSUMERS: Array[String] = [
	"legends", "relationships", "counts", "claims"]


static func census() -> Array:
	var rows: Array = []
	for outcome in OUTCOMES:
		for form in FORMS:
			rows.append(_row(outcome, form))
	return rows


static func _row(outcome: String,
		form: String) -> Dictionary:
	var impossible := ""
	if IMPOSSIBLE[outcome].has(form):
		impossible = "impossible: " + form + \
			" form cannot cause " + outcome + \
			"; unknown source is explicit unknown, " + \
			"never no-cause"
	return {
		"subject_host": "19.51 cited restated none",
		"outcome": outcome,
		"causal_form": form,
		"effect_class": outcome,
		"direct_cause": _direct(outcome),
		"upstream_inflictor_source": _upstream(outcome),
		"intervening_treater_rescuer":
			"treater/rescuer intervenes without " + \
			"breaking inflictor chain; only a new " + \
			"infliction breaks it and redirects kill " + \
			"credit; diagnoser carries neither credit " + \
			"nor blame",
		"delay_supply_contribution":
			"delay/shortage shares blame only where " + \
			"counterfactual row says timely treatment " + \
			"or supplies would have changed outcome; " + \
			"otherwise recorded, blaming nobody",
		"environmental_cause": _environment(outcome),
		"chain_links": CHAIN,
		"chain_cutoff": _cutoff(outcome),
		"counterfactual": _counterfactual(outcome),
		"multi_cause_shared_credit":
			"shared form prints recipient set and " + \
			"split, never single winner by default; " + \
			"healing credit splits equally over rowed " + \
			"treaters; delay/shortage blame shared " + \
			"with inflictor, never replacing kill credit",
		"no_cause_unknown_marking":
			"explicit no-cause/unknown marking " + \
			"distinct from missing data; unknown " + \
			"inflictor or infection source records " + \
			"explicit unknown, never blank, and is " + \
			"never no-cause",
		"credit_recipients": _credit(outcome),
		"blame_liability_recipients": _blame(outcome),
		"relationship_recipient":
			"blame recipients carry relationship " + \
			"blame until decay; patient exertion " + \
			"relapse blames patient only",
		"legends_recipient": _legends(outcome),
		"attribution_persistence":
			"legends kill/healing attribution " + \
			"persists, no decay; relationship blame " + \
			"persists one year then decays to record " + \
			"only",
		"correction_decay":
			"correction supersedes rather than " + \
			"silently rewrites and reaches legends " + \
			"relationships counts claims; decay never " + \
			"revives and correction never revives " + \
			"decayed blame",
		"save_load_retire_mode":
			"save load retire mode transfer preserve " + \
			"chain as-of saved moment without " + \
			"shortening it, reassigning to current " + \
			"treater, or reviving decayed blame",
		"feedback_surface":
			"no kill/healing credit, blame, knower or " + \
			"odds marker on health surface; identical " + \
			"rows present identical surfaces",
		"verify_id": VERIFY_ID,
		"interim_label": "interim project-chosen " + \
			"non-classic PARTIAL naming 70.37",
		"impossible": impossible,
	}


static func _direct(o: String) -> String:
	match o:
		"recovered":
			return "treatment, or natural healing " + \
				"where no treater rowed"
		"impaired":
			return "wound severity at infliction link"
		"relapsed":
			return "patient exertion or renewed " + \
				"infection at relapse link"
		"dead":
			return "wound or infection at outcome link"
		"amputation":
			return "treater hand where surgical, " + \
				"inflictor where traumatic"
		_:
			return "infection source at infection link"


static func _upstream(o: String) -> String:
	match o:
		"infection":
			return "contaminating inflictor where " + \
				"rowed, else environmental source, " + \
				"else explicit unknown source"
		"relapsed":
			return "original inflictor chain unless " + \
				"exertion alone rowed"
		_:
			return "inflictor, explicit unknown where " + \
				"unrowed"


static func _environment(o: String) -> String:
	match o:
		"infection":
			return "contamination where no inflictor " + \
				"rowed"
		"recovered":
			return "natural healing where no treater " + \
				"rowed"
		"dead":
			return "age/disease where no wound rowed; " + \
				"explicit no-cause/unknown there"
		_:
			return "no environmental cause"


static func _cutoff(o: String) -> String:
	match o:
		"dead":
			return "kill credit cuts off at outcome " + \
				"link and stays inflictor through " + \
				"infection delay shortage; only new " + \
				"intervening infliction breaks chain"
		"recovered":
			return "healing credit at recovery link; " + \
				"later relapse is a new outcome row"
		"amputation":
			return "loss blame at amputation link; " + \
				"surgical treater credited for life " + \
				"saved, never blamed for loss"
		_:
			return "attribution at outcome link; " + \
				"later treatment carries no credit " + \
				"or blame for this outcome"


static func _counterfactual(o: String) -> String:
	match o:
		"dead":
			return "death despite timely treatment " + \
				"blames no treater and shares no " + \
				"delay blame; death because of delay " + \
				"or missing supplies shares blame, " + \
				"kill credit unchanged"
		"impaired":
			return "with timely treatment no " + \
				"impairment shares delay/supply blame"
		"recovered":
			return "without treatment natural healing " + \
				"rowed environmental, no credit"
		_:
			return "no counterfactual agent rowed"


static func _credit(o: String) -> String:
	match o:
		"recovered":
			return "healing credit split over rowed " + \
				"treaters; none where natural healing"
		"dead":
			return "kill credit inflictor, or new " + \
				"intervening inflictor where chain " + \
				"broken; no credit where explicit " + \
				"unknown or no-cause"
		"amputation":
			return "life-saving credit surgical " + \
				"treater; traumatic loss no credit"
		"impaired":
			return "healing credit rowed treaters for " + \
				"survival, impairment blamed upstream"
		_:
			return "no credit"


static func _blame(o: String) -> String:
	match o:
		"recovered":
			return "wound blame inflictor where rowed"
		"impaired", "dead":
			return "inflictor, shared with rowed " + \
				"delay/supply responsible only where " + \
				"counterfactual rowed; treater never " + \
				"blamed for death despite treatment"
		"relapsed":
			return "patient where exertion rowed, else " + \
				"infection source/inflictor"
		"amputation":
			return "loss blame inflictor; surgical " + \
				"treater never blamed for loss"
		_:
			return "contaminating inflictor, or " + \
				"treater only where treater " + \
				"contamination rowed, else no blame"


static func _legends(o: String) -> String:
	match o:
		"dead":
			return "kill recipient, or explicit " + \
				"unknown/no-cause"
		"recovered":
			return "rowed treaters, or natural healing " + \
				"no agent"
		_:
			return "credit and blame recipients as rowed"


## Attribute one patient outcome. Event keys:
## outcome, patient_id, inflictor_id,
## new_inflictor_id, diagnoser_id, treaters (Array),
## rescuer_id, last_toucher_id, delay_responsible_id,
## supply_responsible_id, counterfactual_delay,
## counterfactual_supply, patient_exertion,
## surgical, treater_contamination, wound (bool;
## false = no wound rowed, natural death form).
## IDs are ints; 0 means none rowed. Never mutates.
static func attribute(event: Dictionary) -> Dictionary:
	var outcome := str(event.get("outcome", ""))
	if not OUTCOMES.has(outcome):
		return {"ok": false, "reason": "unknown_outcome"}
	var inflictor := int(event.get("inflictor_id", 0))
	var new_inflictor := int(event.get(
		"new_inflictor_id", 0))
	var treaters: Array = event.get("treaters", [])
	var delay_resp := int(event.get(
		"delay_responsible_id", 0))
	var supply_resp := int(event.get(
		"supply_responsible_id", 0))
	var wound := bool(event.get("wound", true))
	var credit: Array = []
	var blame: Array = []
	var healing_credit := {}
	var form := "direct"
	var unknown := false
	var direct := _direct(outcome)
	var environmental := _environment(outcome)
	# Counterfactual delay/supply blame is shared,
	# never replaces upstream blame or kill credit.
	var shared_blame: Array = []
	if bool(event.get("counterfactual_delay", false)) \
			and delay_resp != 0:
		shared_blame.append(delay_resp)
	if bool(event.get("counterfactual_supply", false)) \
			and supply_resp != 0 \
			and not shared_blame.has(supply_resp):
		shared_blame.append(supply_resp)
	match outcome:
		"recovered":
			if treaters.is_empty():
				form = "environmental"
				direct = "natural healing; no treater"
			else:
				form = "shared" if treaters.size() > 1 \
					else "direct"
				credit = treaters.duplicate()
				var share := 1.0 / float(treaters.size())
				for t in treaters:
					healing_credit[int(t)] = share
			if inflictor != 0:
				blame = [inflictor]
			else:
				unknown = wound
		"impaired":
			form = "shared" if not shared_blame.is_empty() \
				else "indirect"
			credit = treaters.duplicate()
			if inflictor != 0:
				blame = [inflictor]
			else:
				unknown = true
			for b in shared_blame:
				if not blame.has(b):
					blame.append(b)
		"relapsed":
			if bool(event.get("patient_exertion", false)):
				form = "direct"
				blame = [int(event.get("patient_id", 0))]
			elif inflictor != 0:
				form = "indirect"
				blame = [inflictor]
			else:
				form = "environmental"
				unknown = true
		"dead":
			if not wound and inflictor == 0 \
					and new_inflictor == 0:
				form = "no_cause"
				direct = "explicit no-cause/unknown"
				unknown = true
			elif new_inflictor != 0:
				# New infliction breaks the chain.
				form = "intervening_break"
				credit = [new_inflictor]
				blame = [new_inflictor]
			elif inflictor != 0:
				form = "shared" if not \
					shared_blame.is_empty() else "indirect"
				credit = [inflictor]
				blame = [inflictor]
				for b in shared_blame:
					if not blame.has(b):
						blame.append(b)
			else:
				# Unknown-source wound/infection death:
				# explicit unknown, no kill credit,
				# delay/supply blame still rowed.
				form = "counterfactual" if not \
					shared_blame.is_empty() \
					else "environmental"
				unknown = true
				blame = shared_blame.duplicate()
		"amputation":
			if bool(event.get("surgical", false)):
				form = "direct"
				credit = treaters.duplicate()
			else:
				form = "direct"
				if inflictor != 0:
					credit = []
			if inflictor != 0:
				blame = [inflictor]
			else:
				unknown = true
			for b in shared_blame:
				if not blame.has(b):
					blame.append(b)
		"infection":
			if bool(event.get(
					"treater_contamination", false)) \
					and not treaters.is_empty():
				form = "direct"
				blame = [int(treaters[0])]
			elif inflictor != 0:
				form = "indirect"
				blame = [inflictor]
			else:
				form = "environmental"
				unknown = true
	var legends: Array = credit.duplicate()
	for b in blame:
		if not legends.has(b):
			legends.append(b)
	return {
		"ok": true,
		"outcome": outcome,
		"patient_id": int(event.get("patient_id", 0)),
		"causal_form": form,
		"direct_cause": direct,
		"environmental_cause": environmental,
		"chain_links": CHAIN,
		"chain_cutoff": _cutoff(outcome),
		"counterfactual": _counterfactual(outcome),
		"credit": credit,
		"healing_credit": healing_credit,
		"blame": blame,
		"relationship_blame": blame.duplicate(),
		"legends": legends,
		"unknown_marking": "explicit unknown" if \
			unknown else "",
		"persistence": "legends no decay; " + \
			"relationship blame decays after " + \
			"one year",
		"consumers": CONSUMERS.duplicate(),
		"superseded": false,
		"verify_id": VERIFY_ID,
	}


## Relationship blame decays after one year to record
## only; legends attribution never decays and decayed
## blame never revives.
static func decay(record: Dictionary,
		ticks_elapsed: int) -> Dictionary:
	if not bool(record.get("ok", false)):
		return {"ok": false, "reason": "bad_record"}
	var out := record.duplicate(true)
	if ticks_elapsed >= BLAME_DECAY_TICKS:
		out["relationship_blame"] = []
		out["blame_decayed"] = true
	return out


## Correction supersedes, never silently rewrites;
## reaches every consumer the original reached and
## never revives decayed relationship blame.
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
	if not bool(record.get("blame_decayed", false)):
		new["relationship_blame"] = blame.duplicate()
	new["legends"] = credit.duplicate()
	for b in blame:
		if not new["legends"].has(b):
			new["legends"].append(b)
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
