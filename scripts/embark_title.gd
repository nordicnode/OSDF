class_name EmbarkTitle
extends RefCounted
## Prompt 3.4 sole owner: embark title over surface, underground,
## water and pre-existing claims. Geometry cited Prompt 3.2, never
## restated; ownership-record fields cited Prompt 20.22, transfer
## commit order cited Prompt 14.36, neither restated here.
## Genuine evidence (audit-a-3-4): no title/ownership/trespass text
## in genuine init/interface/announcements/raws searched. Partial
## pins only: feature visibility in embark Local view
## ([SHOW_EMBARK_TUNNEL:FINDER], d_init), [ALL_CAVES_VISIBLE:0]
## (world_gen), discovery announced/pausing
## ([FEATURE_DISCOVERY:A_D:D_D:BOX:P:R], announcements) — an
## observable discovery moment, not a title transfer.
## Every rights/trigger/dispute row below is interim,
## project-chosen, non-classic behind
## VERIFY-33.15-embark-territory-title. Classic silence prints as
## silence: no depth, radius or string baked in. No live consumer
## is rewired by this prompt; consumers cite this owner going
## forward. PARTIAL while the VERIFY row is open.
const VERIFY_ROW := "VERIFY-33.15-embark-territory-title"
const INTERIM := "interim project-chosen non-classic PARTIAL"
const RIGHTS := ["dig", "channel", "build", "dam_or_divert",
	"extract_minerals", "loot", "exclude_others", "grant_passage"]
const CLASSES := ["surface_land", "shallow_underground",
	"cavern_layer", "deep_underground", "river_stream_water",
	"aquifer_water", "standing_water", "lair", "ruin",
	"pre_existing_structure", "neighbouring_entity_claim"]
const PRIOR_CLAIMED := ["lair", "ruin", "pre_existing_structure",
	"neighbouring_entity_claim"]
const WATER := ["river_stream_water", "aquifer_water",
	"standing_water"]

# One row per stratum/feature class; no stratum inherits another
# stratum's title by default. Fortress title extending downward or
# across water is a printed row, never an implication.
static func census() -> Array:
	var rows: Array = []
	for cls in CLASSES:
		var prior: bool = cls in PRIOR_CLAIMED
		var rights := {}
		for r in RIGHTS:
			# Interim: unclaimed strata/water workable freely;
			# prior-claimed features refuse irreversible rights
			# (dig/channel/build/loot/extract) at designation
			# time until dispute resolves; passage granted.
			if prior and r != "grant_passage":
				rights[r] = "refused"
			elif cls in WATER and r in ["dig", "extract_minerals",
					"loot", "exclude_others"]:
				rights[r] = "refused"
			else:
				rights[r] = "granted"
		rows.append({
			"asset_class": cls,
			"owner_before": "prior claimant (kind+identity)" if prior else "none",
			"owner_after": "contested" if prior else "fortress",
			"possessor": "prior occupant" if cls == "lair" else ("fortress" if not prior else "prior claimant"),
			"custodian": "none",
			"claimants": ["prior claimant", "fortress"] if prior else ["fortress"],
			"rights": rights,
			"claim_trigger": "embark" if not prior else "discovery reveals prior claim; occupation contests it",
			"claim_moment": "embark commit" if not prior else "discovery announcement moment (genuine FEATURE_DISCOVERY pin)",
			"dispute_state": "contested" if prior else "none",
			"resolution_trigger": "negotiation, war, abandonment of claim, or permanent contest" if prior else "none",
			"observable": observable(cls),
			"label": INTERIM, "verify": VERIFY_ROW})
	return rows

static func observable(cls: String) -> String:
	if cls in PRIOR_CLAIMED:
		return "embark-screen feature visibility (genuine pin); discovery announcement; designations refused over claimed feature; legends residue of contest"
	if cls in WATER:
		return "embark-screen water feature; diversion designations ruled per row before work"
	return "embark-screen claim information; designations enabled per row"

static func row_for(cls: String) -> Dictionary:
	for row in census():
		if row["asset_class"] == cls:
			return row
	return {}

# Designation-time verdict: refused rights refuse before the job
# destroys the claimed feature, never after. Looting ruled
# separately from digging over the same tiles.
static func designation_verdict(cls: String, right: String) -> Dictionary:
	var row := row_for(cls)
	if row.is_empty():
		return {"allowed": false, "reason": "unknown stratum/class refused, never ownerless by default", "label": INTERIM}
	if not (right in RIGHTS):
		return {"allowed": false, "reason": "unknown right refused", "label": INTERIM}
	var granted: bool = row["rights"][right] == "granted"
	return {"allowed": granted,
		"reason": "granted by printed row" if granted else "refused by printed row at designation time; dispute: " + row["resolution_trigger"],
		"label": INTERIM, "verify": VERIFY_ROW}

# Claim triggers: discovery reveals, never creates or destroys.
static func triggers() -> Array:
	return [
		{"trigger": "embark", "effect": "fortress title arises over unclaimed strata only", "label": INTERIM},
		{"trigger": "discovery", "effect": "reveals prior claim; creates and destroys nothing", "label": INTERIM},
		{"trigger": "first_occupation", "effect": "contests prior claim, does not extinguish it", "label": INTERIM},
		{"trigger": "first_extraction", "effect": "refused over prior-claimed strata until dispute resolves", "label": INTERIM},
		{"trigger": "neighbour_formal_claim", "effect": "contests overlapping scope; prior claimants named, none silently dropped", "label": INTERIM},
		{"trigger": "same_tick_assert_vs_extract", "effect": "one winner per Prompt 14.36 commit order, cited not restated", "label": INTERIM}]

# Hazard rows: neither silently preserved nor silently fixed.
static func hazards() -> Array:
	return [
		{"hazard": "embark on ruin and loot as ownerless", "ruling": "repaired-interim: loot refused, prior claimant named", "label": INTERIM},
		{"hazard": "dam river with no downstream consequence", "ruling": "repaired-interim: diversion ruled per water row, downstream claimant in dispute surface", "label": INTERIM},
		{"hazard": "fortress title silently extends to every cavern layer", "ruling": "repaired-interim: each cavern layer its own row, no inheritance", "label": INTERIM},
		{"hazard": "neighbouring claim in history never constrains play", "ruling": "repaired-interim: overlapping claim contests and refuses irreversible rights", "label": INTERIM}]
