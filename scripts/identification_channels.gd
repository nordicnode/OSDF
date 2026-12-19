class_name IdentificationChannels
extends RefCounted
## Prompt 17.9 sole owner: identification channels for listed
## units and dead/missing transition reporting. Exact evidence
## viewed decent-sized: unitlist-capture 05-others (35 Others,
## generic "Human Axeman Corpse" / Undead, NO personal names:
## invader/undead identity is not omnisciently revealed) and
## 06-deadmissing (generic Vulture/Kea Deceased, named tame
## cat Deceased, Stray Yak/Dog Missing). Per-attribute source,
## timing and reporter semantics beyond that are interim
## candidate project-chosen non-classic behind
## VERIFY-29.15-identification, never baked. 17.5 listing
## entitlement, 17.8 identity keys, 55.6 false names and 12.33
## announcement channels cited, never restated.
const VRF := "VERIFY-29.15-identification"
const IDENTIFY_DELAY_TICKS := 0 # interim: on listed contact
# class: {attribute: [source, channel, timing, failure_form]}
# tuple: speaker/source, channel, range/occlusion, audience,
# delay, comprehension/failure -- interim unless generic-form
# rows pinned by 05-others capture.
const CHANNELS := {
	"citizen": {"name":["records","fortress roster","n/a","player","0","true name"],
		"profession":["records","fortress roster","n/a","player","0","assigned profession"],
		"affiliation":["records","citizenship","n/a","player","0","fortress"]},
	"migrant": {"name":["self-declaration","arrival announcement (12.33)","map edge","fortress","0","believed name"],
		"profession":["self-declaration","arrival announcement","map edge","fortress","0","declared profession"],
		"affiliation":["self-declaration","arrival announcement","map edge","fortress","0","declared origin"]},
	"visitor": {"name":["self-declaration","arrival announcement","map edge","fortress","0","assumed name until 55.6 exposure"],
		"profession":["self-declaration","arrival announcement","map edge","fortress","0","declared profession"],
		"affiliation":["self-declaration","arrival announcement","map edge","fortress","0","declared affiliation, concealment possible"]},
	"merchant": {"name":["self-declaration","caravan announcement","map edge","fortress","0","believed name"],
		"profession":["uniform reading","visible role","line of sight","fortress","0","merchant"],
		"affiliation":["heraldry reading","caravan announcement","map edge","fortress","0","declared civ"]},
	"diplomat": {"name":["self-declaration","arrival announcement","map edge","fortress","0","believed name"],
		"profession":["self-declaration","arrival announcement","map edge","fortress","0","diplomat"],
		"affiliation":["heraldry reading","arrival announcement","map edge","fortress","0","declared civ"]},
	"invader": {"name":["none","no channel","n/a","player","never","generic species+profession label (05-others)"],
		"profession":["uniform reading","visible equipment","line of sight","fortress","0","weapon profession label"],
		"affiliation":["heraldry reading","visible equipment","line of sight","fortress","0","hostile civ if announced, else generic"]},
	"prisoner": {"name":["interrogation","custody","same cage/chain area","fortress","0","believed name, alias possible (55.6)"],
		"profession":["uniform reading","visible equipment","line of sight","fortress","0","weapon profession label"],
		"affiliation":["interrogation","custody","same area","fortress","0","declared affiliation"]},
	"wild_creature": {"name":["none","no channel","n/a","player","never","species label; named only if tame/known (06)"],
		"profession":["none","no channel","n/a","player","never","species label"],
		"affiliation":["none","no channel","n/a","player","never","wild"]},
}
const REPORTERS := {
	"witnessed_death": ["witness citizen","announcement channel 12.33","line of sight","fortress","0","Deceased flips at death"],
	"corpse_discovery": ["discovering citizen","announcement channel 12.33","corpse tile revealed","fortress","0","Deceased flips at discovery"],
	"unwitnessed_no_corpse": ["failure to return","missing onset 17.5 interval","n/a","fortress","missing interval","Missing, never instant Deceased"],
	"missing_return": ["returning unit","self-presentation","map edge","fortress","0","same ID resumes (17.8)"],
	"ghost_manifestation": ["manifestation","announcement channel 12.33","revealed tile","fortress","0","Deceased ghost row (17.5)"],
}
static func channel_row(cls: String, attribute: String) -> Array:
	if not CHANNELS.has(cls): return []
	return CHANNELS[cls].get(attribute, [])
## Believed display form: alias shown until exposure (55.6);
## unidentified classes render generic, never true name.
static func display_name(c: Dictionary) -> String:
	var cls := str(c.get("class", "wild_creature"))
	if cls in ["invader", "wild_creature"] and not bool(c.get("tame", false)) and not bool(c.get("known_name", false)):
		var prof := str(c.get("profession", ""))
		var sp := str(c.get("species_label", c.get("species", "creature"))).capitalize()
		return (sp + " " + prof).strip_edges() + (" Corpse" if bool(c.get("corpse", false)) else "")
	if bool(c.get("alias_exposed", false)):
		return str(c.get("true_name", c.get("name", "")))
	var alias := str(c.get("alias", ""))
	if not alias.is_empty(): return alias
	return str(c.get("name", ""))
## Search/sort may use believed form only; true name and
## concealed affiliation never match before exposure.
static func searchable_forms(c: Dictionary) -> Array[String]:
	var out: Array[String] = [display_name(c)]
	if bool(c.get("alias_exposed", false)) and not str(c.get("alias","")).is_empty():
		out.append(str(c["alias"]))
	return out
static func search_matches(rows: Array, query: String) -> Array:
	var out: Array = []
	var q := query.to_lower()
	for r in rows:
		if q.is_empty(): out.append(r); continue
		for f in searchable_forms(r):
			if f.to_lower().contains(q): out.append(r); break
	return out
## Identifying one group member never identifies the group
## unless the channel row covered them all (arrival group).
static func identify_group(members: Array, channel_covers_all: bool) -> Array:
	var out: Array = []
	for m in members:
		var c: Dictionary = m.duplicate()
		if channel_covers_all: c["identified"] = true
		out.append(c)
	return out
static func reporter_for(event: String) -> Array:
	return REPORTERS.get(event, [])
## Dead/missing flip requires a reporter event; omniscient
## instant flip is refused (faithful-vs-repaired ruling:
## interim repaired, VERIFY-flagged).
static func status_flip_allowed(event: String) -> bool:
	return REPORTERS.has(event)
static func validate() -> Array[String]:
	var errs: Array[String] = []
	if CHANNELS.size() != 8: errs.append("class count")
	for cls in CHANNELS:
		for attr in ["name", "profession", "affiliation"]:
			if channel_row(cls, attr).size() != 6: errs.append(cls + "/" + attr)
	if REPORTERS.size() != 5: errs.append("reporter count")
	return errs
