extends RefCounted
## Prompt 8.14 owner PARTIAL: rename
## propagation to search indexes, records
## and references. Host 8.2 cited, never
## restated; template 70.29 cited, not
## landed; registers 140.17/444.14 by
## label only; 8.12 disambiguator, 20.14
## identity, 6.14 fixture cited. Genuine
## pins (interface.txt): rename/name binds
## exist for unit nickname n, profession
## name p, squad N, burrow n, building
## Shift+n, item Shift+n, zone Shift+n,
## location n. Macro/fortress/group/site
## rename binds unevidenced. Propagation,
## old-name search, collision fate:
## unobservable, interim, never classic.
const VERIFY_ROWS := ["VERIFY-37.18-identity"]
const LABEL := "candidate interim project-chosen non-classic"
const CLASSES := ["unit", "item", "building",
	"zone", "burrow", "squad", "site",
	"group", "macro", "fortress"]
const SURFACES := ["live_lists_panels",
	"search_index", "announcements_reports",
	"engravings_books_memorials",
	"memories_relationships"]
const GENUINE := {
	"unit_nickname_bind": "CUSTOMIZE_UNIT_NICKNAME KEY:n",
	"unit_profname_bind": "CUSTOMIZE_UNIT_PROFNAME KEY:p",
	"squad_name_bind": "D_MILITARY_NAME_SQUAD KEY:N",
	"burrow_name_bind": "D_BURROWS_NAME KEY:n",
	"building_name_bind": "BUILDJOB_NAME SYM:2:n",
	"item_name_bind": "D_BITEM_NAME SYM:2:n",
	"zone_name_bind": "CIVZONE_NAME SYM:2:n",
	"location_rename_bind": "LOCATION_RENAME KEY:n",
	"macro_rename_bind_evidenced": false,
	"propagation_evidenced": false,
	"old_name_search_evidenced": false}

# Interim propagation per surface, same for
# every class unless impossible: live and
# search follow current name (search also
# matches old names, marked as old);
# emitted/historical text frozen at mint;
# memories dual-form with as-of marker.
static func _propagation(surface: String) -> Dictionary:
	match surface:
		"live_lists_panels":
			return {"propagation": "live_update",
				"presentation": "current name only; never a stale name as current"}
		"search_index":
			return {"propagation": "live_update_plus_old_name_alias",
				"presentation": "current-name match plain; old-name match marked as old name, never implying current"}
		"announcements_reports":
			return {"propagation": "mint_time_frozen",
				"presentation": "name as minted; never silently rewritten"}
		"engravings_books_memorials":
			return {"propagation": "mint_time_frozen",
				"presentation": "inscribed name as minted; never silently rewritten"}
		"memories_relationships":
			return {"propagation": "dual_form_as_of",
				"presentation": "current name with former-name as-of marker where the memory predates rename"}
	return {}

static func table_row(cls: String,
		surface: String) -> Dictionary:
	if cls not in CLASSES or surface not in SURFACES:
		return {"ok": false,
			"error": "unknown class or surface refused"}
	var p := _propagation(surface)
	# Impossible combinations, printed as such.
	var impossible := (cls == "macro" and surface in [
			"engravings_books_memorials",
			"memories_relationships"]) or \
		(cls == "fortress" and surface == "memories_relationships")
	return {"ok": true, "entity_class": cls,
		"surface": surface,
		"impossible": impossible,
		"identity_key_form": "stable ID per Prompt 20.14; name string never a reference key",
		"transition": "rename (including rename twice, into collision, and back)",
		"heir_successor_rule": "same ID throughout; no heir, successor, namesake or reused ID inherits references",
		"reference_class": surface,
		"fate": "impossible combination, no reference exists" if impossible else "follow",
		"id_reuse_epoch": "ID never reused for a different entity within the epoch; stale ID tombstones",
		"propagation": "none (impossible)" if impossible else p["propagation"],
		"collision_rule": "allowed with disambiguator citing Prompt 8.12; references never merged by name collision",
		"cascade": "renaming a container/squad/site renames no member except an explicitly rowed cascade; none rowed interim",
		"stale_presentation": "none (impossible)" if impossible else p["presentation"],
		"hazards": "search missing current name: repaired-interim; historical records silently rewritten: repaired-interim (frozen); collision merging references: repaired-interim (ID-keyed, never merged)",
		"verify": VERIFY_ROWS, "label": LABEL}

static func census() -> Array:
	var out := []
	for c in CLASSES:
		for s in SURFACES:
			out.append(table_row(c, s))
	return out

# Resolve a search over entities: each entity
# {id, current, old:[...]}. Matching is by
# name attribute only; results keyed by ID,
# old-name matches marked, namesakes kept
# distinct, never merged.
static func search(entities: Array,
		query: String) -> Dictionary:
	if query == "":
		return {"ok": false,
			"error": "empty query refused"}
	var results := []
	for e in entities:
		if String(e.get("current", "")) == query:
			results.append({"id": e["id"],
				"match": "current",
				"display": e["current"]})
		elif query in e.get("old", []):
			results.append({"id": e["id"],
				"match": "old_name",
				"display": String(e["current"]) + " (formerly " + query + ")"})
	return {"ok": true, "results": results,
		"verify": VERIFY_ROWS, "label": LABEL}
