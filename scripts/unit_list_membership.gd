class_name UnitListMembership
extends RefCounted
## Prompt 17.5 sole owner: [u] membership entitlement.
## Exact evidence viewed decent-sized: unitlist-capture 05-others
## (Others (35), undead corpses listed, z Go to Unit) and
## 06-deadmissing (Dead/Missing (6), Deceased magenta, Missing grey).
## No genuine staged record pins undiscovered/dead-timing/zoom rows;
## those ship interim candidate project-chosen non-classic behind
## VRF-17.5-unit-membership, never baked. Discovery predicate cited
## 12.24, announcement 12.31, alias naming 68.11, knowledge 63.14.
const VRF := "VRF-17.5-unit-membership"
const MISSING_AFTER_TICKS := 8400 # interim: 7 days at 1200/day (14.15)
# class: [listed_before_discovery, tab_after, naming, discovery, zoom_after]
const CLASSES := {
	"citizen": [true, 0, "true_name", "citizenship", "current"],
	"resident": [true, 0, "true_name", "residency_granted", "current"],
	"sealed_citizen": [true, 0, "true_name", "citizenship", "current"],
	"visitor": [false, 2, "assumed_name", "arrival_announced", "current"],
	"merchant": [false, 2, "true_name", "caravan_announced", "current"],
	"diplomat": [false, 2, "true_name", "arrival_announced", "current"],
	"invader": [false, 2, "generic_label", "spotted_or_announced", "current"],
	"ambusher": [false, 2, "generic_label", "spotted", "current"],
	"thief": [false, 2, "generic_label", "spotted", "current"],
	"snatcher": [false, 2, "generic_label", "spotted", "current"],
	"surface_wildlife": [false, 2, "generic_label", "tile_revealed", "current"],
	"cavern_wildlife": [false, 2, "generic_label", "cavern_breached_and_revealed", "current"],
	"megabeast": [false, 2, "true_name", "announced", "current"],
	"undead": [false, 2, "generic_label", "revealed_or_spotted", "current"],
	"ghost": [false, 3, "true_name", "manifestation", "current"],
	"pet_livestock": [true, 1, "true_name", "tamed_or_born", "current"],
	"caged_chained": [true, 1, "generic_label", "caged_or_chained", "current"],
}
static func classify(c: Dictionary) -> String:
	var role := str(c.get("role", ""))
	if CLASSES.has(role): return role
	if bool(c.get("ghost", false)): return "ghost"
	if bool(c.get("sealed", false)) and (bool(c.get("citizen", false)) or str(c.get("species","")) == "dwarf"): return "sealed_citizen"
	if bool(c.get("caged", false)) or bool(c.get("chained", false)): return "caged_chained"
	if bool(c.get("tame", false)) or bool(c.get("livestock", false)) or int(c.get("owner_id",0)) > 0: return "pet_livestock"
	if bool(c.get("undead", false)): return "undead"
	if bool(c.get("megabeast", false)) or bool(c.get("titan", false)): return "megabeast"
	var fac := str(c.get("faction", ""))
	if fac in ["ambusher","thief","snatcher","visitor","merchant","diplomat","invader"]: return fac
	if bool(c.get("ambushing", false)): return "ambusher"
	if bool(c.get("resident", false)): return "resident"
	if bool(c.get("citizen", false)) or fac == "fortress" or (fac.is_empty() and str(c.get("species","")) == "dwarf"): return "citizen"
	if bool(c.get("cavern", false)) or int(c.get("z", 0)) < int(c.get("surface_z", 0)): return "cavern_wildlife"
	return "surface_wildlife"
static func discovered(c: Dictionary, tile_revealed: bool) -> bool:
	if bool(c.get("spotted", false)) or bool(c.get("revealed_to_fortress", false)) \
			or bool(c.get("announced", false)) or bool(c.get("discovered", false)):
		return true
	var cls := classify(c)
	if cls == "cavern_wildlife":
		return tile_revealed and bool(c.get("cavern_breached", false))
	if cls in ["surface_wildlife", "undead", "visitor", "merchant", "diplomat", "invader"]:
		return tile_revealed
	return false
static func is_listed(c: Dictionary, tile_revealed: bool) -> bool:
	if bool(c.get("off_map", false)): return false
	var row: Array = CLASSES[classify(c)]
	return bool(row[0]) or discovered(c, tile_revealed)
## Dead/missing dated transition. Witnessed: Deceased at death.
## Unwitnessed interim: Citizens until missing interval, then
## Missing, corpse discovery -> Deceased; date unknown until then.
static func transition(c: Dictionary, now_tick: int) -> Dictionary:
	if bool(c.get("ghost", false)) and bool(c.get("manifested", false)):
		return {"state":"ghost","tab":3,"status":"Deceased","date_known":bool(c.get("corpse_discovered",false)),"zoom":"current"}
	if bool(c.get("memorialised", false)):
		return {"state":"memorialised","tab":3,"status":"Deceased","date_known":true,"zoom":"refused"}
	var dead := bool(c.get("deceased", false)) or bool(c.get("dead", false)) or c.has("death_tick")
	if not dead:
		if bool(c.get("missing", false)):
			return {"state":"missing","tab":3,"status":"Missing","date_known":false,"zoom":"last_known"}
		return {"state":"living","tab":-1,"status":"","date_known":false,"zoom":"current"}
	if bool(c.get("corpse_discovered", false)) or bool(c.get("witnessed_death", false)):
		return {"state":"deceased","tab":3,"status":"Deceased","date_known":true,"zoom":"corpse"}
	var death_tick := int(c.get("death_tick", now_tick))
	if now_tick - death_tick >= MISSING_AFTER_TICKS:
		return {"state":"missing","tab":3,"status":"Missing","date_known":false,"zoom":"last_known"}
	return {"state":"unwitnessed_dead_unreported","tab":0,"status":"No Job","date_known":false,"zoom":"last_known"}
static func tab_for(c: Dictionary, tile_revealed: bool, now_tick: int = 0) -> int:
	if not is_listed(c, tile_revealed): return -1
	var tr := transition(c, now_tick)
	if str(tr["state"]) != "living": return int(tr["tab"])
	return int(CLASSES[classify(c)][1])
static func zoom_ruling(c: Dictionary, tile_revealed: bool, now_tick: int = 0) -> String:
	if not is_listed(c, tile_revealed) or bool(c.get("off_map", false)): return "refused"
	return str(transition(c, now_tick)["zoom"])
static func listed_units(creatures: Array, revealed: Dictionary, now_tick: int = 0) -> Array:
	var out: Array = []
	for c in creatures:
		if is_listed(c, bool(revealed.get(int(c.get("id",-1)), false))): out.append(c)
	return out
static func counts(creatures: Array, revealed: Dictionary, now_tick: int = 0) -> Array[int]:
	var n: Array[int] = [0,0,0,0]
	for c in creatures:
		var t := tab_for(c, bool(revealed.get(int(c.get("id",-1)), false)), now_tick)
		if t >= 0: n[t] += 1
	return n
static func validate() -> Array[String]:
	var errs: Array[String] = []
	if CLASSES.size() != 17: errs.append("class count")
	for k in CLASSES:
		if CLASSES[k].size() != 5: errs.append("row "+k)
	return errs
