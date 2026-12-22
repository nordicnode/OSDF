class_name ClaimPrecedence
extends RefCounted

## Prompt 18.16 sole owner: which live claim wins one item
## this tick when several claim classes contest it. Host
## Prompt 18.14 (claim stealing versus theft, lawful
## preemption) is cited and delegated to, never restated;
## foreign title stays with Prompt 18.13, cited only.
## Precedence fields cite the Prompt 70.27 template
## (claimant classes, rank/composition, exemption scope
## and duration, stacking ceiling, lawful tie-break citing
## Prompt 14.5, loser fate, evaluation order, feedback
## surface); no rival rank vocabulary is minted. Parallel
## registers 140.15 and 444.12 are cited by label only.
##
## Genuine evidence first (DF2014 wiki, older-version
## pages): a forbidden item is never handled by fortress
## dwarves and shows in braces; forbidden stone does not
## appear in the construction menu and is not used at
## workshops; forbidding an item being hauled makes the
## hauler drop it and forbidding materials clears in-process
## hauling jobs; selectively forbidding materials directs a
## strange mood, and forbidden items must be reclaimed
## before a moody dwarf may use them, while moody dwarves
## ignore economic stone settings. Everything on the map
## belongs to the fortress except items on merchant animals
## and wagons, items in the trade depot (the caravan owns
## them until they are moved out), and items worn by
## non-fortress units, which start forbidden. While an item
## is hauled, or sits inside a container tasked for
## hauling, it cannot be used, and the mark applies from
## job creation, before pickup. A hospital requisitions
## thread, cloth, splints, crutches, plaster, buckets and
## soap, and dedicated hospital containers earmark supplies
## for medical use. Military equipment is assigned per
## squad position, a green checkmark means assigned, not
## yet picked up, and partial matches substitute close
## equipment while exact matches go without.
##
## PARTIAL: the full pairwise hierarchy, exemption scope
## (forbid against mood is pinned above; forbid or foreign
## title against emergency medical use is not), claim
## duration and expiry are not yet staged in genuine
## 0.47.05, so every row below is interim, project-chosen
## and non-classic behind the 1 open row
## VERIFY-35.11-precedence. Owner not yet wired into the
## live fortress loop. No FULL claim.

const Host = preload("res://scripts/claim_stealing.gd")
const PROMPT_OWNER := "18.16"
const HOST_OWNER := "18.14"
const TEMPLATE_OWNER := "70.27"
const TIE_BREAK_OWNER := "14.5"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-35.11-precedence"
const VRF_IDS: Array[String] = [VRF_ID]

const CLASSES: Array[String] = [
	"player_forbid", "foreign_ownership", "emergency_medical",
	"mood_gathering", "military_equipment", "personal_ownership",
	"workshop_input", "hauling",
]
# Veto classes block every fortress claimant and are not
# ranks. Live classes carry an interim rank; higher wins.
# duration_ticks 0 means the printed permanent row for
# that class alone (forbid until reclaimed, foreign until
# title moves, personal until ownership clears).
const CLASS_RULES := {
	"player_forbid": {
		"kind": "veto", "rank": 0, "duration_ticks": 0,
		"expiry": "permanent until the player reclaims the item",
		"exemption_scope": "none pinned: mood, hauling and workshop use are all blocked; emergency medical exemption is unpinned and ruled blocked interim",
		"anchor": "a forbidden item is never handled; forbidding a hauled item makes the hauler drop it and clears hauling jobs",
		"feedback": "braces around the item name; loser job cancelled or queued with forbidden reason",
		"loser_fate": "cancelled_with_reason",
	},
	"foreign_ownership": {
		"kind": "veto", "rank": 0, "duration_ticks": 0,
		"expiry": "permanent until title moves by trade, seizure or claim (Prompt 18.13)",
		"exemption_scope": "none: depot and merchant goods stay the caravan's until moved out or traded; emergency medical exemption unpinned, ruled blocked interim",
		"anchor": "items in the trade depot belong to the caravan until moved out; items worn by non-fortress units start forbidden",
		"feedback": "foreign marker on the item; loser told the item is not fortress property",
		"loser_fate": "cancelled_with_reason",
	},
	"emergency_medical": {
		"kind": "live", "rank": 60, "duration_ticks": 1200,
		"expiry": "expires when treatment ends or after 1200 ticks, whichever first",
		"exemption_scope": "beats every live claim; does not beat forbid or foreign title interim",
		"anchor": "a hospital requisitions thread, cloth, splints, crutches, plaster, buckets and soap; hospital containers earmark supplies for medical use",
		"feedback": "medical reservation shown on the item; losers queued with medical reason",
		"loser_fate": "queued",
	},
	"mood_gathering": {
		"kind": "live", "rank": 50, "duration_ticks": 0,
		"expiry": "permanent for the mood: ends when the artifact is built or the mood fails",
		"exemption_scope": "beats military, personal, workshop and hauling claims; never beats forbid (reclaim first) or foreign title",
		"anchor": "forbidden items must be reclaimed before a moody dwarf may use them; selective forbidding directs the mood; economic stone settings are ignored",
		"feedback": "mood claim shown on the item; losers queued, never told it was ordinary hauling",
		"loser_fate": "queued",
	},
	"military_equipment": {
		"kind": "live", "rank": 40, "duration_ticks": 0,
		"expiry": "permanent while assigned to the squad position; ends on unassignment",
		"exemption_scope": "beats personal, workshop and hauling claims; loses to mood and emergency medical",
		"anchor": "equipment is assigned per squad position; a green checkmark means assigned, not yet picked up; partial matches substitute, exact matches go without",
		"feedback": "assignment checkmark on the equipment screen; losers queued with equipment reason",
		"loser_fate": "queued",
	},
	"personal_ownership": {
		"kind": "live", "rank": 30, "duration_ticks": 0,
		"expiry": "permanent until ownership clears, including forbidding owned items in quarters clearing ownership after some weeks",
		"exemption_scope": "beats workshop and hauling claims on the owned item; loses to mood, military and emergency medical interim",
		"anchor": "forbidding owned items stored in a dwarf's quarters clears the ownership after some weeks",
		"feedback": "owner named on the item; losers released with owned reason",
		"loser_fate": "released",
	},
	"workshop_input": {
		"kind": "live", "rank": 20, "duration_ticks": 600,
		"expiry": "expires when the job completes, cancels, or after 600 ticks without pickup",
		"exemption_scope": "beats hauling only; forbidden stone is not used at workshops",
		"anchor": "forbidden stones will not be used at workshops; a workshop dwarf gathers the raw materials for the job",
		"feedback": "job list names the workshop job; hauling loser queued",
		"loser_fate": "queued",
	},
	"hauling": {
		"kind": "live", "rank": 10, "duration_ticks": 600,
		"expiry": "expires on delivery, cancellation, forbid, or after 600 ticks without pickup",
		"exemption_scope": "beats no other live claim; an item tasked for hauling cannot be used by others while the claim lives",
		"anchor": "while an item is hauled or inside a container tasked for hauling it cannot be used, from job creation before pickup",
		"feedback": "job list names the hauling job; loser queued or cancelled with in-use reason",
		"loser_fate": "queued",
	},
}
const HAZARDS := [
	{"hazard": "a lower claim taking an item from a higher one",
		"ruling": "repaired",
		"rule": "claims resolve by printed rank before anyone moves; arrival order never wins unless a row prints it, and no row does"},
	{"hazard": "forbid silently void against an unlisted class",
		"ruling": "repaired",
		"rule": "forbid and foreign title are vetoes against every listed fortress class, emergency medical included interim; an unlisted class is refused, never exempt by default"},
	{"hazard": "a claim that never expires",
		"ruling": "repaired",
		"rule": "every class prints an expiry event or a permanent row for that class alone; timed claims return the item to the pool at expiry"},
]
const SURFACES: Array[String] = [
	"item_marker", "job_list_reason", "loser_feedback",
	"equipment_assignment",
]
const STACKING_CEILING := 1

var claims: Dictionary = {}
var next_id := 1
var tick := 0


static func census() -> Dictionary:
	return {
		"classes": CLASSES.size(),
		"rows": CLASSES.size() * CLASSES.size(),
		"hazards": HAZARDS.size(),
		"surfaces": SURFACES.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size(),
		"host_owner": HOST_OWNER,
		"template_owner": TEMPLATE_OWNER,
		"tie_break_owner": TIE_BREAK_OWNER,
		"veto_classes": 2,
		"live_classes": 6,
		"stacking_ceiling": STACKING_CEILING,
		"generic_form": false,
	}


static func winner_of(a: String, b: String) -> String:
	if not CLASS_RULES.has(a) or not CLASS_RULES.has(b):
		return ""
	if a == b:
		return "tie_break"
	var ra: Dictionary = CLASS_RULES[a]
	var rb: Dictionary = CLASS_RULES[b]
	if str(ra["kind"]) == "veto" and str(rb["kind"]) == "veto":
		return "both_veto"
	if str(ra["kind"]) == "veto":
		return a
	if str(rb["kind"]) == "veto":
		return b
	return a if int(ra["rank"]) > int(rb["rank"]) else b


static func row(a: String, b: String) -> Dictionary:
	if not CLASS_RULES.has(a) or not CLASS_RULES.has(b):
		return {}
	var ra: Dictionary = CLASS_RULES[a]
	var rb: Dictionary = CLASS_RULES[b]
	var w := winner_of(a, b)
	var loser := ""
	if w == a:
		loser = b
	elif w == b:
		loser = a
	var fate := "queued"
	if not loser.is_empty():
		fate = str(CLASS_RULES[loser]["loser_fate"])
	elif w == "tie_break":
		fate = "queued"
	else:
		fate = "cancelled_with_reason"
	return {
		"claimant_a": a, "claimant_b": b,
		"winner": w, "loser": loser,
		"rank_a": int(ra["rank"]), "rank_b": int(rb["rank"]),
		"kind_a": str(ra["kind"]), "kind_b": str(rb["kind"]),
		"exemption_scope_a": str(ra["exemption_scope"]),
		"exemption_scope_b": str(rb["exemption_scope"]),
		"duration_a": str(ra["expiry"]),
		"duration_b": str(rb["expiry"]),
		"stacking_ceiling": STACKING_CEILING,
		"tie_break": "cited from Prompt 14.5: stable claimant id order, never iteration or arrival order",
		"loser_fate": fate,
		"evaluation_order": "all claims on the item collected and resolved before any claimant moves, consumes or equips it",
		"feedback_surface": str(ra["feedback"]) + " | " + str(rb["feedback"]),
		"genuine_anchor_a": str(ra["anchor"]),
		"genuine_anchor_b": str(rb["anchor"]),
		"host_cited": HOST_OWNER,
		"template_cited": TEMPLATE_OWNER,
		"interim": true,
		"label": INTERIM_LABEL,
		"verify": VRF_IDS.duplicate(),
	}


static func hazard_rows() -> Array:
	var out: Array = []
	for h in HAZARDS:
		var r: Dictionary = (h as Dictionary).duplicate()
		r["interim"] = true
		r["label"] = INTERIM_LABEL
		r["verify"] = VRF_IDS.duplicate()
		out.append(r)
	return out


static func fixture_legs() -> Array:
	var legs: Array = []
	for cls in CLASSES:
		legs.append({
			"leg": cls + "_contested_pairwise",
			"fixture_cited": "6.14",
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"outside_data_save": true,
			"status": "PARTIAL-until-staged-genuine",
			"negative_assertions": [
				"a lower claim never takes the item from a higher one",
				"forbid is never silently void, emergency medical included",
				"foreign title is never silently void",
				"no timed claim survives its expiry event",
				"arrival order never decides the winner",
				"stacking past 1 claim per class per item has no effect",
				"every loser has a printed fate and feedback reason",
				"no overridden claim is presented as ordinary hauling",
			],
		})
	return legs


static func validate() -> Array[String]:
	var errs: Array[String] = []
	if CLASSES.size() != 8:
		errs.append("census size")
	var ranks: Array = []
	for cls in CLASSES:
		var r: Dictionary = CLASS_RULES[cls]
		if str(r["kind"]) == "live":
			if int(r["rank"]) in ranks:
				errs.append("rank collision " + cls)
			ranks.append(int(r["rank"]))
		for other in CLASSES:
			var pair := row(cls, other)
			if pair.is_empty():
				errs.append("missing row " + cls + "/" + other)
				continue
			for field in ["winner", "exemption_scope_a",
					"duration_a", "tie_break", "loser_fate",
					"evaluation_order", "feedback_surface",
					"genuine_anchor_a"]:
				if str(pair.get(field, "")).is_empty():
					errs.append("empty " + field + " " + cls + "/" + other)
			if not bool(pair["interim"]):
				errs.append("unlabelled " + cls + "/" + other)
	if winner_of("player_forbid", "mood_gathering") != "player_forbid" \
			or winner_of("foreign_ownership", "emergency_medical") != "foreign_ownership" \
			or winner_of("emergency_medical", "mood_gathering") != "emergency_medical" \
			or winner_of("hauling", "workshop_input") != "workshop_input":
		errs.append("pinned winners")
	if not row("unknown", "hauling").is_empty():
		errs.append("unknown row not empty")
	if hazard_rows().size() != 3:
		errs.append("hazards")
	return errs


# Engine: claims are placed, then resolved as a set before
# any claimant acts. Vetoes block; otherwise highest rank
# wins; equal class ties break by stable claimant id.
func place(item: String, cls: String, claimant: String) -> Dictionary:
	if not CLASS_RULES.has(cls):
		return {"standing": "rejected_unknown_class"}
	for id in claims:
		var c: Dictionary = claims[id]
		if str(c["item"]) == item and str(c["class"]) == cls \
				and str(c["state"]) == "live":
			return {"standing": "rejected_stacking_ceiling",
				"ceiling": STACKING_CEILING}
	var dur := int(CLASS_RULES[cls]["duration_ticks"])
	var rec := {
		"id": next_id, "item": item, "class": cls,
		"claimant": claimant, "state": "live",
		"placed_tick": tick,
		"expires_tick": tick + dur if dur > 0 else -1,
		"fate": "", "reason": "",
	}
	claims[next_id] = rec
	next_id += 1
	return {"standing": "placed", "id": int(rec["id"])}


func resolve(item: String) -> Dictionary:
	var live: Array = []
	for id in claims:
		var c: Dictionary = claims[id]
		if str(c["item"]) == item and str(c["state"]) == "live":
			live.append(c)
	if live.is_empty():
		return {"standing": "no_claims", "winner": ""}
	var vetoes: Array = []
	var ranked: Array = []
	for c in live:
		if str(CLASS_RULES[str(c["class"])]["kind"]) == "veto":
			vetoes.append(c)
		else:
			ranked.append(c)
	if not vetoes.is_empty():
		var names: Array = []
		for v in vetoes:
			names.append(str(v["class"]))
		for c in ranked:
			c["state"] = "lost"
			c["fate"] = str(CLASS_RULES[str(c["class"])]["loser_fate"])
			c["reason"] = "blocked by " + ", ".join(names)
		return {"standing": "blocked_by_veto", "winner": "",
			"vetoes": names, "losers": ranked.size()}
	ranked.sort_custom(func(x, y):
		var rx := int(CLASS_RULES[str(x["class"])]["rank"])
		var ry := int(CLASS_RULES[str(y["class"])]["rank"])
		if rx != ry:
			return rx > ry
		return str(x["claimant"]) < str(y["claimant"]))
	var win: Dictionary = ranked[0]
	win["state"] = "won"
	win["fate"] = "takes_item"
	win["reason"] = "highest printed rank"
	for i in range(1, ranked.size()):
		var c: Dictionary = ranked[i]
		c["state"] = "lost"
		c["fate"] = str(CLASS_RULES[str(c["class"])]["loser_fate"])
		c["reason"] = "outranked by " + str(win["class"])
	return {"standing": "resolved",
		"winner": str(win["claimant"]),
		"winner_class": str(win["class"]),
		"losers": ranked.size() - 1}


func advance(to_tick: int) -> Dictionary:
	tick = to_tick
	var expired: Array = []
	for id in claims:
		var c: Dictionary = claims[id]
		if str(c["state"]) == "live" and int(c["expires_tick"]) >= 0 \
				and tick >= int(c["expires_tick"]):
			c["state"] = "expired"
			c["fate"] = "released_to_pool"
			c["reason"] = "expiry event reached"
			expired.append(int(c["id"]))
	return {"standing": "advanced", "tick": tick,
		"expired": expired}


func release(id: int, reason: String) -> Dictionary:
	if not claims.has(id):
		return {"standing": "rejected_unknown_claim"}
	var c: Dictionary = claims[id]
	if str(c["state"]) not in ["live", "won"]:
		return {"standing": "rejected_not_live"}
	c["state"] = "released"
	c["fate"] = "released_to_pool"
	c["reason"] = reason
	return {"standing": "released", "id": id}


func claim_state(id: int) -> Dictionary:
	if not claims.has(id):
		return {}
	return (claims[id] as Dictionary).duplicate()


func observe(item: String) -> Dictionary:
	# Observation alone never changes any claim.
	var out: Array = []
	for id in claims:
		var c: Dictionary = claims[id]
		if str(c["item"]) == item:
			out.append(str(c["class"]) + ":" + str(c["state"]))
	out.sort()
	return {"item": item, "claims": out}


func save_state() -> Dictionary:
	return {"claims": claims.duplicate(true),
		"next_id": next_id, "tick": tick}


func load_state(state: Dictionary) -> void:
	claims = {}
	var saved: Dictionary = state.get("claims", {})
	for k in saved:
		claims[int(k)] = (saved[k] as Dictionary).duplicate(true)
	next_id = int(state.get("next_id", 1))
	tick = int(state.get("tick", 0))
