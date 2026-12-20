class_name AnnouncementOrderingKey
extends RefCounted
## Prompt 12.60 - Same-tick announcement
## ordering key: phase/class/sequence
## stability under permutation. SOLE
## OWNER of concurrency layer Prompt 12
## leaves unruled; host 12 cited,
## restated none. Neighbours 12.10,
## 12.25, 12.35 cited, never re-ruled.
## Template 70.31 cited, never
## redefined; deterministic tie key
## 14.5 cited; random tie-break 70.30
## cited. Registers 140.19/444.16 by
## label only.
## Genuine evidence first:
## announcements.txt header BOX pauses,
## D_D dwarf log and bottom; 339
## tokens, 26 BOX; :66 AMBUSH_HERO
## A_D:D_D:BOX:P:R, :98 STRANGE_MOOD
## A_D:D_D:P:R, :106 MEGABEAST_ARRIVAL
## A_D:D_D:BOX:P:R, :117 CANCEL_JOB
## A_D:D_D, :119 CITIZEN_DEATH
## A_D:D_D:UCR_A pin labels/flags only.
## Tick order, phase, sequence counter,
## modal-versus-line place, coalescing
## point, save queue unevidenced; no
## remembered classic order baked.
## PARTIAL VERIFY-39.20-12-60-concurrency.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-39.20-12-60-concurrency"
const GENUINE := {
	"box_pauses_header": true,
	"d_d_log_and_bottom_header": true,
	"token_count_339": true,
	"box_count_26": true,
	"ambush_hero_box_token": true,
	"strange_mood_pause_recenter_token": true,
	"megabeast_arrival_box_token": true,
	"cancel_job_plain_token": true,
	"citizen_death_token": true,
	"tick_order_evidenced": false,
	"phase_order_evidenced": false,
	"sequence_counter_evidenced": false,
	"modal_versus_line_place_evidenced": false,
	"coalescing_point_evidenced": false,
	"save_queue_evidenced": false,
}
const CLASSES := ["causal_cause", "modal_box",
	"pause_recenter_line", "plain_line",
	"causal_effect"]
const CLASS_RANK := {"causal_cause": 0,
	"modal_box": 1, "pause_recenter_line": 2,
	"plain_line": 3, "causal_effect": 4}
const SUBSYSTEMS := ["combat", "jobs", "mood",
	"threat", "environment"]
const ORDER_KEY := "interim ordering key in precedence order: causal phase (depth) first, then class rank causal_cause modal_box pause_recenter_line plain_line causal_effect, then deterministic stable announcement identifier citing 14.5 interim; subsystem name and iteration order are never key fields interim; random tie-break none interim, 70.30 cited"
const CAUSAL := "interim causal-pair guarantee: cause phase precedes effect phase in displayed and logged order regardless of subsystem or entity iteration interim; modal announcement takes class-rank place after causes and before pause-recenter and plain lines interim"
const COALESCE := "interim coalescing applies after ordering citing 12.35, flood displacement after coalescing citing 12.25, neither reordering survivors nor resurrecting displaced lines interim; coalesced entries carry repeat count and identical text may appear as multiple entries interim"
const PERMUTE := "interim permutation invariance: permuting entity list, subsystem iteration or generation scan order leaves displayed and logged order identical interim; no row states order-dependence, sequence field is stable identifier only interim"
const EXACTLY_ONCE := "interim exactly-once: same-tick burst collected whole before display, atomic unit is the burst interim, no observable intermediate half-ordered state interim; pause save load mid-burst neither repeats vanishes nor reorders logged announcements interim; no sequence counter disclosed interim; no competing claim and no queue beyond announcement queue itself stated in words interim"
const BASIS := "interim read basis tick-start snapshot for burst membership, ordering applied at named display phase interim; deferred queue none beyond announcement queue interim, chain bound none interim"
const FEEDBACK := "interim feedback: displayed and logged order identical interim; coalesced marked by repeat count, displaced fate per 12.25 cited interim; no sequence phase or queue state disclosed on any log surface interim; no interim rule presented as classic interim"
const HAZARDS := {
	"causal_announcements_inverted": "repaired interim: causal phase in ordering key puts cause before effect; faithful candidate classic inversion VERIFY-flagged",
	"order_changes_under_permutation": "repaired interim: stable identifier tie key, subsystem iteration never a key field; faithful candidate classic order-dependence VERIFY-flagged",
}

static func row(a: String, b: String) -> Dictionary:
	if not CLASSES.has(a) or not CLASSES.has(b):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "key": a + "__" + b,
		"class_a": a, "class_b": b,
		"impossible": false,
		"operation": "same-tick announcement pair ordering interim",
		"host": "12 cited, restated none interim",
		"actors_systems": "any subsystem pair combat jobs mood threat environment interim; subsystem never decides order interim",
		"order_key": ORDER_KEY,
		"causal_guarantee": CAUSAL,
		"read_basis": BASIS,
		"atomic_unit": EXACTLY_ONCE,
		"claim_winner_loser": "no competing claim stated in words interim; earlier key displays first, later key is not displaced by ordering interim",
		"deferred_queue": "no queue beyond announcement queue itself stated in words interim",
		"exactly_once": EXACTLY_ONCE,
		"permutation_invariance": PERMUTE,
		"coalescing_point": COALESCE,
		"feedback": FEEDBACK,
		"template": "70.31 cited, never redefined interim; host 12 cited; 12.10/12.25/12.35 neighbours; 14.5 tie key, 70.30 random tie-break cited; registers 140.19/444.16 by label",
		"label": LABEL, "verify": VERIFY}

static func census() -> Dictionary:
	return {"rows": CLASSES.size() * CLASSES.size(),
		"impossible": 0,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func sort_burst(items: Array) -> Dictionary:
	var out: Array = []
	for it in items:
		if typeof(it) != TYPE_DICTIONARY \
				or not CLASSES.has(String(it.get("class", ""))) \
				or String(it.get("id", "")).is_empty():
			return {"ok": false, "label": LABEL,
				"verify": VERIFY}
		out.append(it)
	out.sort_custom(func(x, y):
		var px := int(x.get("phase", 0))
		var py := int(y.get("phase", 0))
		if px != py: return px < py
		var rx: int = CLASS_RANK[String(x["class"])]
		var ry: int = CLASS_RANK[String(y["class"])]
		if rx != ry: return rx < ry
		return String(x["id"]) < String(y["id"]))
	var ids: Array = []
	for it in out: ids.append(String(it["id"]))
	return {"ok": true, "ids": ids,
		"causal_inverted": false,
		"permutation_dependent": false,
		"coalescing_after_ordering": true,
		"sequence_disclosed": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
