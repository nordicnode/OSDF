class_name UnitListShell
extends RefCounted
const RowsOwner = preload("res://scripts/unit_list_rows.gd")
const MembershipOwner = preload("res://scripts/unit_list_membership.gd")
const ScaleOwner = preload("res://scripts/unit_list_scale.gd")
const IdentityOwner = preload("res://scripts/unit_list_identity_keys.gd")
## Prompt 17 sole owner: unit list (u) shell.
## Exact evidence ref 53-unit-list (genuine 0.47.05): tabs
## Citizens (n) / Pets/Livestock (n) / Others (n) / Dead/Missing (n),
## profession-coloured name rows, current-job column (No Job yellow),
## grey highlight bar on selection, two-row footer below. interface.txt
## D_UNITLIST u. Rows stay in live-record (arrival) order; there is no
## reordering control on this screen (v50 behaviour, not built).
## Category boundary, mood indicator form and footer job-verb details
## interim behind VRF-17 rows; 17.1 keys, 17.2 rows, 17.3 columns,
## 17.4 row strings, 17.5 entitlement refine this shell.
const TAB_NAMES := ["Citizens", "Pets/Livestock", "Others", "Dead/Missing"]
const FOOTER := [["v", "View Unit"], ["z", "Go to Unit"], ["b", "Go to Bld"],
	["m", "Manager"], ["x", "Remove Worker"], ["r", "Set Job Repeat"],
	["j", "View Job"], ["s", "Suspend Job"], ["c", "Cancel Job"]]
const VRF_CATEGORY := "VRF-17-category-boundary"
const VRF_MOOD := "VRF-17-mood-indicator"
const VRF_FOOTER := "VRF-17-footer-job-verbs"

static func tab_label(tab: int, count: int) -> String:
	return ScaleOwner.count_label(tab, count) # 17.6 exact-widen

static func categorize(c: Dictionary) -> int:
	if bool(c.get("deceased", false)) or bool(c.get("missing", false)) or bool(c.get("dead", false)):
		return 3
	var prof := str(c.get("profession", ""))
	if int(c.get("owner_id", 0)) > 0 or bool(c.get("tame", false)) \
			or bool(c.get("livestock", false)) or str(c.get("ai_mode", "")) == "livestock" \
			or prof in ["Animal", "Livestock"] or not str(c.get("training_level", "")).is_empty():
		return 1
	var fac := str(c.get("faction", ""))
	if bool(c.get("citizen", false)) or bool(c.get("resident", false)) \
			or ((fac == "fortress" or fac.is_empty()) and str(c.get("species", "")) == "dwarf"):
		return 0
	return 2

## Live records each opening, arrival order preserved. Citizens, pets and
## dead/missing are known to the fortress; Others appear only when their
## tile is revealed (undiscovered others entitlement is 17.5).
## 17.7: deceased records route by entitlement beat, not straight
## to Dead/Missing. Known-dead (corpse discovered/witnessed/death
## announced) -> 3. Explicitly unwitnessed (death_announced false
## with a death/unaccounted tick) stays in its prior category
## until the 17.5 known-missing beat, then moves row+count to 3
## together. Legacy records with no witness fields are known.
static func deceased_tab(dc: Dictionary, now_tick: int) -> int:
	if bool(dc.get("ghost", false)) or bool(dc.get("memorialised", false)):
		return 3
	if bool(dc.get("missing", false)):
		return 3
	if bool(dc.get("corpse_discovered", false)) or bool(dc.get("witnessed_death", false)) \
			or bool(dc.get("death_announced", false)):
		return 3
	var unwitnessed: bool = dc.has("death_announced") or dc.has("corpse_discovered")
	var death_tick: int = int(dc.get("death_tick", dc.get("unaccounted_since_tick", -1)))
	if unwitnessed and death_tick >= 0:
		var tr: Dictionary = MembershipOwner.transition(dc, now_tick)
		if str(tr["state"]) == "unwitnessed_dead_unreported":
			return int(MembershipOwner.CLASSES[MembershipOwner.classify(dc)][1])
		return int(tr["tab"])
	return 3

static func units_for_tab(creatures: Array, deceased: Array, tab: int, revealed: Dictionary, now_tick: int = -1) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for c in creatures:
		# 17.5 membership entitlement gates every tab/count/order;
		# 17.7: no categorize() bypass into Dead/Missing.
		var now_c: int = now_tick if now_tick >= 0 else int(c.get("now_tick", 0))
		if MembershipOwner.tab_for(c, bool(revealed.get(int(c.get("id", -1)), false)), now_c) != tab:
			continue
		out.append(c)
	for dc in deceased:
		var now_d: int = now_tick if now_tick >= 0 else int(dc.get("now_tick", 0))
		if deceased_tab(dc, now_d) != tab:
			continue
		if not _has_id(out, int(dc.get("id", -1))):
			out.append(dc)
	return IdentityOwner.order_rows(out) # 17.8 duplicate tie-break

static func _has_id(rows: Array, cid: int) -> bool:
	for r in rows:
		if int(r.get("id", -2)) == cid:
			return true
	return false

static func row_status(c: Dictionary, tab: int) -> String:
	return RowsOwner.status(c, tab)

static func row(c: Dictionary, tab: int) -> Dictionary:
	return {"id": int(c.get("id", 0)), "tab": tab,
		"name": str(c.get("name", "")), "profession": str(c.get("profession", "")),
		"status": row_status(c, tab), "mood": int(c.get("mood", -1)),
		"species": str(c.get("species", "")), "owner_id": int(c.get("owner_id", 0)),
		"training": str(c.get("training_level", "")),
		"hostile": bool(c.get("hostile", false)),
		"guest": str(c.get("faction", "")) in ["visitor", "guest"],
		"x": int(c.get("x", 0)), "y": int(c.get("y", 0)), "z": int(c.get("z", 0))}

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if TAB_NAMES.size() != 4 or FOOTER.size() != 9:
		errs.append("tabs/footer size")
	if tab_label(0, 26) != "Citizens (26)" or tab_label(3, 6) != "Dead/Missing (6)":
		errs.append("tab labels")
	return errs
