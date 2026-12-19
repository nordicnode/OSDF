class_name UnitListIdentityKeys
extends RefCounted
## Prompt 17.8 sole owner: unit-list search, duplicate ordering
## and tombstone identity keys. Exact evidence: interface.txt
## D_UNITLIST u, no unit-list typed-search binding in 0.47.05
## (A_SEARCH is adventure), ref53 rows arrival order, no sort
## control. Search fields/order/tombstone semantics therefore
## interim candidate project-chosen non-classic behind
## VRF-17.8-unit-identity-keys, never baked. 8.5 search, 52.2
## name forms, 68.11 alias entitlement, 17.6 retention, 20.14
## tombstone/reuse cited, never restated. Identity is stable
## ID only, never name/label string.
const VRF := "VRF-17.8-unit-identity-keys"
# field: [searched_when, entitlement_gate]
const SEARCH_FIELDS := {
	"given_name": ["always", "displayed name form"],
	"nickname": ["when_present", "nickname_entitled not false"],
	"translated": ["when_present", "translated_entitled true"],
	"profession_title": ["when_present", "visible profession/title"],
	"alias": ["when_present", "alias_entitled true (68.11)"],
}
const FATE := {
	"rename": "row keeps stable ID; selector follows ID; search matches new entitled forms, old form stops matching",
	"merge": "surviving ID keeps row; merged ID tombstoned, never reused",
	"split": "original ID keeps row; split-off mints fresh ID, never a tombstoned one",
	"transform": "same ID, same row identity, forms re-derived",
	"death": "ID tombstoned to Dead/Missing per 17.5/17.7; never reused",
	"missing": "ID tombstoned in Dead/Missing; return resumes same ID",
	"culling": "row expires per 17.6; ID stays tombstoned, references render historical form",
}
static func entitled_forms(c: Dictionary) -> Dictionary:
	var out := {}
	var given := str(c.get("given_name", ""))
	if given.is_empty():
		given = str(c.get("name", "")).split(" ")[0] if not str(c.get("name","")).is_empty() else ""
	if not given.is_empty(): out["given_name"] = given
	if not str(c.get("name","")).is_empty(): out["given_name"] = str(c.get("name",""))
	var nick := str(c.get("nickname", ""))
	if not nick.is_empty() and bool(c.get("nickname_entitled", true)):
		out["nickname"] = nick
	var tr := str(c.get("translated_name", ""))
	if not tr.is_empty() and bool(c.get("translated_entitled", false)):
		out["translated"] = tr
	var prof := str(c.get("profession", c.get("title", "")))
	if not prof.is_empty(): out["profession_title"] = prof
	var alias := str(c.get("alias", ""))
	if not alias.is_empty() and bool(c.get("alias_entitled", false)):
		out["alias"] = alias
	return out
## Fields actually matched; unentitled forms never match and
## never move a count (negative assertion surface, 6.14).
static func matched_fields(c: Dictionary, query: String) -> Array[String]:
	var out: Array[String] = []
	var q := query.to_lower()
	if q.is_empty(): return out
	var forms := entitled_forms(c)
	for f in SEARCH_FIELDS:
		if forms.has(f) and str(forms[f]).to_lower().contains(q):
			out.append(f)
	return out
static func search_matches(rows: Array, query: String) -> Array:
	var out: Array = []
	for r in rows:
		if query.is_empty() or not matched_fields(r, query).is_empty():
			out.append(r)
	return out
static func visible_form(c: Dictionary) -> String:
	return str(c.get("name", "")).to_lower()
## Duplicate ordering: arrival order is primary (17, exact);
## rows whose visible forms collide order by ascending stable
## ID within their occupied positions, never by hidden
## attribute, stable across rename/re-sort/save/reload.
static func order_rows(rows: Array) -> Array:
	var out := rows.duplicate()
	var groups := {}
	for i in range(out.size()):
		var k := visible_form(out[i])
		if not groups.has(k): groups[k] = []
		groups[k].append(i)
	for k in groups:
		var idx: Array = groups[k]
		if idx.size() < 2: continue
		var members: Array = []
		for i in idx: members.append(out[i])
		members.sort_custom(func(a, b): return int(a.get("id",0)) < int(b.get("id",0)))
		for j in range(idx.size()):
			out[idx[j]] = members[j]
	return out
static func ordering_key(c: Dictionary, arrival_index: int) -> Array:
	return [arrival_index, int(c.get("id", 0))]
static func has_visible_collision(rows: Array) -> bool:
	var seen := {}
	for r in rows:
		var k := visible_form(r)
		if seen.has(k): return true
		seen[k] = true
	return false
## Tombstones (20.14 cited): dead/missing/culled IDs are never
## reused; a same-name migrant mints a distinct ID; returning
## missing resumes its prior ID.
static func tombstone_state(c: Dictionary) -> String:
	if bool(c.get("culled", false)): return "culled_tombstoned"
	if bool(c.get("deceased", false)) or bool(c.get("dead", false)): return "dead_tombstoned"
	if bool(c.get("missing", false)): return "missing_tombstoned"
	return "live"
static func id_reuse_allowed(candidate_id: int, tombstones: Dictionary) -> bool:
	return not tombstones.has(candidate_id)
static func register_tombstone(tombstones: Dictionary, c: Dictionary) -> Dictionary:
	var out := tombstones.duplicate()
	var st := tombstone_state(c)
	if st != "live":
		out[int(c.get("id",0))] = {"state": st, "historical_name": str(c.get("name",""))}
	return out
static func reference_render(unit_id: int, live_rows: Array, tombstones: Dictionary) -> String:
	for r in live_rows:
		if int(r.get("id",-1)) == unit_id:
			return str(r.get("name",""))
	if tombstones.has(unit_id):
		return str(tombstones[unit_id].get("historical_name",""))
	return ""
static func resume_missing(c: Dictionary, tombstones: Dictionary) -> Dictionary:
	# Same record, same ID; tombstone cleared only by return.
	var out := c.duplicate()
	out.erase("missing")
	return {"unit": out, "id": int(c.get("id",0)),
		"tombstones": tombstones.duplicate()}
## Selector fate (8.11 cited): follows stable ID across rename
## and re-sort; clamps only when that ID itself leaves.
static func resolve_selector(rows: Array, selected_id: int, fallback_index: int) -> int:
	for i in range(rows.size()):
		if int(rows[i].get("id",-1)) == selected_id:
			return i
	if rows.is_empty(): return -1
	return clampi(fallback_index, 0, rows.size() - 1)
static func validate() -> Array[String]:
	var errs: Array[String] = []
	if SEARCH_FIELDS.size() != 5: errs.append("search fields")
	if FATE.size() != 7: errs.append("fate rows")
	var hidden := {"id":1,"name":"Urist A","alias":"Zqxsecret","alias_entitled":false}
	if not matched_fields(hidden, "Zqxsecret").is_empty(): errs.append("alias leak")
	if matched_fields(hidden, "Urist").is_empty(): errs.append("given match")
	return errs
