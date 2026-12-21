class_name DelayedEffectProvenance
extends RefCounted
## Prompt 14.48 sole owner, corrected
## 2026-12-20 immediate PARTIAL
## address. Research (df-structures
## df.crime.xml, wiki Justice/
## Mandate/Cave-in DF2014 era,
## shipped announcements) proves
## genuine 0.47.05 has NO general
## provenance chain: no chain
## retention, no intervening break,
## no attribution decay, no shared
## credit. The interim 4-link cutoff,
## decay points and equal shares
## were invented and are REMOVED.
## Each subsystem stores its own
## fields: crime criminal/accused/
## victim/event/discovered/witnesses
## with cold cases older than one
## year still open (no decay);
## mandate timeout_limit variable
## (staged 10098-16819 counter
## units, +1/10 ticks), expiry
## staged no crime, export ban incriminates
## each hauler the instant the item
## is carried off the map; collapse
## announcement names no agent;
## unit_syndrome carries type/year/
## year_time/ticks/wound/symptoms
## with no source-unit field, so
## poison source attribution is
## unobservable in stored fields.
## Staged genuine diff 2026-12-20:
## texture abort root cause was
## remote-server.json missing
## allow_remote (DFHack Json asBool
## terminate); fixed, genuine ran.
## Crime/syndrome/mandate field
## census live; old crime persisted;
## syndrome ticks 1/tick; mandate
## timeout_counter ~1/10 ticks.
## Live consumers wired 2026-12-20
## (simulation crime/mandate/
## collapse/syndrome). PARTIAL:
## staged genuine diff still owed
## (texture-reset abort, env).
## VERIFY-219-01-F18-14-48-provenance
const LABEL := "genuine staged 2026-12-20 carry-off crime read back, justice-gated expiry sentencing, 51 timeout samples, PARTIAL selection/cooldown/distribution formula"
const TICKS_PER_YEAR := 403200
const MANDATE_COUNTER_TICKS := 10 ## staged: timeout_counter +1 per 10 ticks
const MANDATE_LIMIT_SAMPLES := [10098, 10312, 10948, 11081, 11999, 12009, 12252, 12291, 12413, 12446, 12708, 12804, 12868, 13086, 13288, 13325, 13846, 13884, 13886, 13947, 14211, 15452, 15601, 15618, 15784, 15891, 15944, 15955, 16009, 16135, 16178, 16819, 17130, 17506, 17712, 17864, 17878, 18400, 18514, 18591, 19064, 19067, 19139, 19253, 19356, 19699, 19706, 19822, 19897, 20089, 20113] ## 51 genuine creations mayor/baron/count/duke/king
## All 51 inside quarter-to-half year in counter units
## (403200/4/10=10080, /2/10=20160); uniform formula
## 10080+rand(10080) is hypothesised, PARTIAL.
const MANDATE_LIMIT_MIN := 10080
const MANDATE_LIMIT_MAX := 20160
const CRIME_MODE_PRODUCTION := 0
const CRIME_MODE_EXPORT := 1
const EXPIRY_CRIMES_SINGLE := 1 ## justice active, punish_multiple 0, amount 1 and 3
const EXPIRY_CRIMES_MULTIPLE := 10 ## justice active, punish_multiple 1, amount 3 and 10
const MANDATE_MODE_EXPORT := 0
const MANDATE_MODE_PRODUCTION := 1
const COLD_CASE_AFTER := 403200
const VERIFY := "VERIFY-219-01-F18-14-48-provenance"
const SPEC_VERIFY := "VERIFY-42.20-14-48-causality"
const GENUINE := {"cave_collapse_announcement_evidenced": true, "mandate_announcements_evidenced": true, "crime_witness_announcements_evidenced": true, "general_provenance_chain_exists": false, "attribution_decay_exists": false, "shared_credit_exists": false, "crime_fields_evidenced": true, "cold_cases_over_one_year_evidenced": true, "mandate_half_year_evidenced": false, "mandate_timeout_limit_variable_evidenced": true, "mandate_mode_export0_production1_evidenced": true, "mandate_expiry_no_crime_staged": false, "mandate_expiry_justice_gated_evidenced": true, "export_carryoff_crime_readback_evidenced": true, "mandate_timeout_51_samples_evidenced": true, "export_trade_no_crime_staged": true, "export_hauler_incrimination_evidenced": true, "syndrome_source_field_evidenced": false}
const CLASSES := ["delayed_collapse", "mandate_consequence", "poison_onset", "crime_consequence"]
const INTERVENTIONS := ["repair", "countermand", "treatment", "hazard_removal", "new_order", "witness_presence"]
const FORMS := ["causality_census", "causality_tuple", "chain_retention", "intervening_break", "pause_speed_survival", "attribution_decay", "hazard_labelling", "feedback_surface"]
## Stored attribution fields per
## class, df-structures evidenced.
const STORED_FIELDS := {
	"delayed_collapse": [],
	"mandate_consequence": ["unit", "mode", "item_type", "item_subtype", "mat_type", "mat_index", "amount_total", "amount_remaining", "timeout_counter", "timeout_limit", "punishment", "punish_multiple"],
	"poison_onset": ["syndrome_type", "year", "year_time", "ticks", "wound_id", "symptoms"],
	"crime_consequence": ["criminal", "accused", "victim", "event_year", "event_time", "discovered_year", "discovered_time", "incident_id", "site", "entity", "item_id", "witnesses"],
}
const HAZARDS := {
	"invented_chain_cutoff": "removed, no genuine chain",
	"invented_attribution_decay": "removed, cold cases persist",
	"invented_shared_credit": "removed, no genuine counterpart",
	"collapse_blames_agent": "refused, announcement names none",
	"poison_source_invented": "refused, no source field",
	"witness_breaks_chain": "refused, witness creates report",
}
static func reachable(effect_class: String, form: String) -> bool:
	return CLASSES.has(effect_class) and FORMS.has(form)
## No chain is retained in genuine:
## retained length is always zero,
## negative refused. Kept as a
## refusal surface so stale interim
## consumers fail loudly in gates.
static func retained_chain(chain_length: int) -> int:
	if chain_length < 0:
		return -1
	return 0
## Attribution never decays. Crime
## stays criminal/accused however
## old (cold case past one year);
## mandate consequence is expiry
## sentencing, not decay; collapse
## and poison name no agent at any
## delay. Unknown/negative refused.
static func attribution(effect_class: String, delay_ticks: int) -> String:
	if not CLASSES.has(effect_class) or delay_ticks < 0:
		return "refused"
	match effect_class:
		"crime_consequence":
			return "cold_case" if delay_ticks > 403200 else "criminal_accused_record"
		"mandate_consequence":
			return "expiry_justice_gated_sentencing"
		"delayed_collapse":
			return "no_agent_named"
		"poison_onset":
			return "no_source_field"
	return "refused"
## No chain to break. Witnessing a
## crime creates a witness report
## naming the accused; other
## interventions have no provenance
## effect in genuine fields.
static func intervention(intervention_form: String) -> String:
	match intervention_form:
		"witness_presence":
			return "creates_witness_report"
		"repair", "countermand", "treatment", "hazard_removal", "new_order":
			return "no_provenance_effect"
	return "refused"
static func provenance_after_pause_speed(attribution_before: String) -> String:
	if attribution_before in ["criminal_accused_record", "cold_case", "expiry_justice_gated_sentencing", "no_agent_named", "no_source_field", "unknown"]:
		return attribution_before
	return "refused"
## Shared credit has no genuine
## counterpart: always refused.
static func shared_share(recipients: int) -> float:
	return -1.0
static func stored_fields(effect_class: String) -> Array:
	if not CLASSES.has(effect_class):
		return []
	return STORED_FIELDS[effect_class].duplicate()
static func row(effect_class: String, form: String) -> Dictionary:
	if not CLASSES.has(effect_class) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"causality_census":
			behaviour = "four delayed-effect classes crossed with eight forms; genuine stores per-subsystem fields only, no general provenance chain exists in df-structures"
		"causality_tuple":
			behaviour = "stored fields per class as evidenced: crime criminal accused victim event discovered incident site entity item witnesses; mandate unit mode item subtype material amount counter limit punishment punish_multiple; syndrome type year year_time ticks wound symptoms; collapse none"
		"chain_retention":
			behaviour = "no chain retained in genuine; retained length zero at every true length, interim four-link cutoff removed as invented"
		"intervening_break":
			behaviour = "no chain to break; witnessing creates a witness report naming the accused, repair countermand treatment hazard removal and new order have no provenance effect in genuine fields"
		"pause_speed_survival":
			behaviour = "stored records persist across pause speed save and load as records; cold cases older than one year remain open and convictable"
		"attribution_decay":
			behaviour = "attribution does not decay in genuine; interim decay points removed, crime past one year is a cold case not explicit no-cause, staged genuine mandate expiry: justice_active false created no crime at any rank; justice_active true production expiry created one sentenced discovered mode 0 crime (ten when punish_multiple), export expiry none; export carry-off read back mode 1 crime on the hauler the tick the banned item left the map, item_id -1, sentenced discovered, beating, no witnesses"
		"hazard_labelling":
			behaviour = "hazards are the removed inventions: chain cutoff, decay, shared credit, collapse agent blame, invented poison source, witness breaks chain; each refused"
		"feedback_surface":
			behaviour = "collapse announcement names no agent, mandate announcements evidenced form, crime witness reports evidenced box form, justice screen shows injured party status and witnesses"
	return {"ok": true, "classic": false, "reachable": true, "causality_census": "per-subsystem fields, no general chain", "causality_tuple": "stored fields evidenced per class", "chain_retention": "none in genuine, zero retained", "intervening_break": "none; witness creates report", "pause_speed_survival": "records persist, cold cases open", "attribution_decay": "none in genuine, removed", "hazard_labelling": "inventions removed and refused", "feedback_surface": "evidenced announcement and justice forms", "persistence": "crime and syndrome records persist in save structures", "unknown_class": "unknown refused, never invented provenance", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(invented_chain: bool, invented_decay: bool, invented_shared: bool, collapse_blames: bool, poison_source: bool, witness_breaks: bool) -> Dictionary:
	var flags: Array = []
	if invented_chain: flags.append("invented chain cutoff presented")
	if invented_decay: flags.append("invented attribution decay presented")
	if invented_shared: flags.append("invented shared credit presented")
	if collapse_blames: flags.append("collapse blames an agent")
	if poison_source: flags.append("poison source invented")
	if witness_breaks: flags.append("witness breaks chain claimed")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for c in CLASSES:
		for form in FORMS:
			if reachable(c, form): reach += 1
	return {"classes": CLASSES.size(), "interventions": INTERVENTIONS.size(), "forms": FORMS.size(), "rows": CLASSES.size() * FORMS.size(), "reachable": reach, "impossible": CLASSES.size() * FORMS.size() - reach, "hazards": HAZARDS.size(), "label": LABEL, "verify": VERIFY}
