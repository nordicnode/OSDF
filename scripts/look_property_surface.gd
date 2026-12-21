class_name LookPropertySurface
extends RefCounted
## Prompt 15.11 sole owner: look-mode property surface, owner,
## custody, claim and rights lines. Rows interim candidate
## project-chosen non-classic behind
## VERIFY-33.6-look-property-surface. PARTIAL naming it. No
## staged genuine 0.47.05 capture of marked property (prior
## owner != possessor) loose/carried/containerised seen/unseen
## yet; nothing classic claimed beyond shipped binds
## D_LOOK_FORBID/DUMP/MELT/HIDE/FOLLOW (interface.txt:2006-2014,
## pinned 15.1) and ownership announcements PET_ADOPTS_OWNER /
## PET_LOSES_DEAD_OWNER (announcements.txt:256-257), which are
## announcement surfaces, not look fields. 20.22 ownership
## template, 14.36 transfer commit order, 15.5 container
## contents, 15.9 material precision cited, none restated.
## Custody/claim/possession never change title in look events;
## carrier/custodian/claimant never presented as owner;
## ignorance hides owner identity, never leaks omniscient title;
## container title never inherited by contents or vice versa.
const CLASSES := ["communal", "personal", "foreign", "claimed", "forbidden", "contested", "ownerless"]
const PLACEMENTS := ["loose", "carried", "containerised"]
const KNOWLEDGE := ["known", "ignorant"]
const RIGHTS := ["use", "haul", "forbid", "dump", "melt", "sell", "destroy"]
# Rights bundle per class for the fortress/player actor from
# look. forbid granted every class (designation authority);
# dump/melt/sell/destroy refused where title is not fortress
# communal/ownerless; contested frozen except forbid.
const BUNDLE := {
	"communal": {"use": true, "haul": true, "forbid": true, "dump": true, "melt": true, "sell": true, "destroy": true},
	"personal": {"use": false, "haul": false, "forbid": true, "dump": false, "melt": false, "sell": false, "destroy": false},
	"foreign": {"use": false, "haul": false, "forbid": true, "dump": false, "melt": false, "sell": false, "destroy": false},
	"claimed": {"use": false, "haul": true, "forbid": true, "dump": false, "melt": false, "sell": false, "destroy": false},
	"forbidden": {"use": false, "haul": false, "forbid": true, "dump": false, "melt": false, "sell": false, "destroy": false},
	"contested": {"use": false, "haul": false, "forbid": true, "dump": false, "melt": false, "sell": false, "destroy": false},
	"ownerless": {"use": true, "haul": true, "forbid": true, "dump": true, "melt": true, "sell": false, "destroy": true},
}
const OWNER_KIND := {
	"communal": "fortress", "personal": "named dwarf", "foreign": "foreign party",
	"claimed": "claimant job/party", "forbidden": "prior owner, use barred",
	"contested": "contested: competing claimants named", "ownerless": "none",
}
const HAZARDS := [
	{"hazard": "look revealing an unlearned owner", "ruling": "repaired: ignorant row hides identity, prints owner unknown"},
	{"hazard": "carrier or claimant conflated with owner", "ruling": "repaired: possessor/custodian/claimant lines distinct, title unchanged"},
	{"hazard": "action offered that rights row refuses", "ruling": "repaired: action keys enabled exactly per bundle, refused keys inert"},
]
static func rights(cls: String) -> Dictionary:
	return BUNDLE.get(cls, {})
static func resolve(cls: String, placement: String, knowledge: String) -> Dictionary:
	if not BUNDLE.has(cls) or not PLACEMENTS.has(placement) or not KNOWLEDGE.has(knowledge):
		return {"verdict": "unrowed"}
	var known := knowledge == "known"
	var owner_line: String = OWNER_KIND[cls] if known else "owner unknown"
	if cls == "ownerless": owner_line = "none"
	return {"verdict": "rowed", "class": cls, "placement": placement,
		"owner_before": owner_line, "owner_after": owner_line,
		"possessor": "carrier" if placement == "carried" else "none",
		"custodian": "container" if placement == "containerised" else "none",
		"claimants": "named competing claimants" if cls == "contested" else ("claimant" if cls == "claimed" else "none"),
		"rights": BUNDLE[cls],
		"transfer": "none in look events; custody/claim/possession never move title (20.22/14.36 cited)",
		"dispute": "contested, resolution by authority ruling row" if cls == "contested" else "none",
		"observable": "owner/possessor/custodian/claimant distinct lines; class marker " + cls + "; action keys per bundle",
		"container_inheritance": "none: content title/rights independent of container"}
static func validate() -> Array:
	var e: Array = []
	if CLASSES.size() != 7 or PLACEMENTS.size() != 3 or KNOWLEDGE.size() != 2: e.append("census size")
	var rows := 0
	for cls in CLASSES:
		if rights(cls).size() != 7: e.append("bundle " + cls)
		for p in PLACEMENTS:
			for k in KNOWLEDGE:
				rows += 1
				var r := resolve(cls, p, k)
				if r["verdict"] != "rowed": e.append("missing " + cls + "/" + p + "/" + k)
				if r["owner_before"] != r["owner_after"]: e.append("title moved " + cls)
				if k == "ignorant" and cls != "ownerless" and r["owner_before"] != "owner unknown": e.append("leak " + cls)
	if rows != 42: e.append("rows 42")
	# Carrier != owner, container != content title.
	var c := resolve("personal", "carried", "known")
	if c["possessor"] != "carrier" or c["owner_before"] != "named dwarf": e.append("carrier conflation")
	var b := resolve("foreign", "containerised", "known")
	if b["custodian"] != "container" or not b["container_inheritance"].begins_with("none"): e.append("container inheritance")
	# Rights: forbid everywhere, melt/sell refused non-communal.
	for cls in CLASSES:
		if not rights(cls)["forbid"]: e.append("forbid " + cls)
	for cls in ["personal", "foreign", "claimed", "forbidden", "contested"]:
		if rights(cls)["melt"] or rights(cls)["sell"] or rights(cls)["destroy"]: e.append("rights leak " + cls)
	if not rights("communal")["sell"]: e.append("communal sell")
	if resolve("contested", "loose", "known")["dispute"] == "none": e.append("dispute")
	if resolve("nope", "loose", "known")["verdict"] != "unrowed": e.append("unrowed")
	if HAZARDS.size() != 3: e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with("repaired"): e.append("hazard ruling")
	return e
