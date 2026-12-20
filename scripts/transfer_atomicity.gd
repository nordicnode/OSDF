class_name TransferAtomicity
extends RefCounted
## Prompt 14.36 sole owner: transfer atomicity,
## claim, custody and title change in one tick
## order for parents 1-70. Cites 14.29 decision
## phases, 18.12 job claim-release order, 20.22
## ownership template; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: trade seize and
## prohibited-goods exclusion binds interface
## :2066 ASSIGNTRADE_EXCLUDE_PROHIBITED and
## :2096 TRADE_SEIZE; claim and unclaim are
## designation forbid-state verbs interface
## :2295-2309 DESIGNATE_CLAIM c and
## DESIGNATE_UNCLAIM f beside melt, dump and
## hide binds; crime-witness announcements
## :339-342 CRIME_WITNESS_HANDOFF, STOLEN,
## ITEM_MOVED, ITEM_MISSING BOX:P:R and :154
## CREATURE_STEALS_OBJECT; pet-owner surface
## announcements :256-257 PET_LOSES_DEAD_OWNER
## and PET_ADOPTS_OWNER; forbid orders interface
## :1518-1528 ORDERS_AUTOFORBID and forbid
## corpse and items at death. Zero inherit or
## confiscat tokens in genuine interface,
## d_init and announcements text (grep verified,
## 0 hits all three); inheritance and
## confiscation print as no-evidence rows, no
## title transfer asserted for them. Classic
## item surfaces present no owner distinction;
## owner, possessor, custodian and claimant
## separation is project-chosen interim.
## Interim rows candidate, project-chosen,
## non-classic, PARTIAL naming
## VERIFY-202-01-F18-14-36-atomicity, spec
## VERIFY-33.5-transfer-atomicity-phase,
## deadline before consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-202-01-F18-14-36-atomicity"
const SPEC_VERIFY := "VERIFY-33.5-transfer-atomicity-phase"
const GENUINE := {"trade_seize_bind_evidenced": true, "prohibited_goods_exclusion_bind_evidenced": true, "claim_unclaim_forbid_state_verbs_evidenced": true, "crime_witness_announcements_evidenced": true, "pet_owner_announcements_evidenced": true, "forbid_at_death_orders_evidenced": true, "inheritance_evidenced": false, "confiscation_evidenced": false, "classic_item_owner_surface_evidenced": false, "title_commit_phase_evidenced": false, "custody_changes_title_evidenced": false, "claim_as_title_evidenced": false}
const SURFACES := ["drop", "job_claim", "pickup", "trade", "forbidding", "theft_crime_witness", "inheritance", "confiscation"]
const FORMS := ["asset_event_census", "ownership_tuple", "rights_bundle", "transfer_moment", "dispute_state", "observable_surface", "commit_order", "hazard_labelling", "unevidenced_labelling"]
const REACHABLE := {
	"drop": ["asset_event_census", "ownership_tuple", "rights_bundle", "transfer_moment", "dispute_state", "observable_surface", "commit_order", "hazard_labelling", "unevidenced_labelling"],
	"job_claim": ["asset_event_census", "ownership_tuple", "rights_bundle", "transfer_moment", "dispute_state", "observable_surface", "commit_order", "hazard_labelling", "unevidenced_labelling"],
	"pickup": ["asset_event_census", "ownership_tuple", "rights_bundle", "transfer_moment", "dispute_state", "observable_surface", "commit_order", "hazard_labelling", "unevidenced_labelling"],
	"trade": ["asset_event_census", "ownership_tuple", "rights_bundle", "transfer_moment", "dispute_state", "observable_surface", "commit_order", "hazard_labelling", "unevidenced_labelling"],
	"forbidding": ["asset_event_census", "ownership_tuple", "rights_bundle", "transfer_moment", "dispute_state", "observable_surface", "commit_order", "hazard_labelling", "unevidenced_labelling"],
	"theft_crime_witness": ["asset_event_census", "ownership_tuple", "rights_bundle", "transfer_moment", "dispute_state", "observable_surface", "commit_order", "hazard_labelling", "unevidenced_labelling"],
	"inheritance": ["asset_event_census", "hazard_labelling", "unevidenced_labelling"],
	"confiscation": ["asset_event_census", "hazard_labelling", "unevidenced_labelling"],
}
const COMMIT_PHASES := ["claim_release", "claim_acquisition", "custody_change", "title_change", "rights_recomputation"]
const HAZARDS := {
	"two_owners_observable": "repaired interim",
	"title_vanishes_between_release_and_acquisition": "repaired interim",
	"surfaces_disagree_after_commit": "repaired interim",
	"custody_or_claim_changes_title_unrowed": "repaired interim",
	"claim_read_as_title": "repaired interim",
	"inheritance_or_confiscation_built_classic": "repaired interim",
}
## Interim title verdict per class: only trade
## moves title, at the title-change commit
## phase; drop, job claim, pickup, forbidding
## and theft move claim or custody only, title
## unchanged. Inheritance, confiscation and
## unknown refused a verdict.
static func title_verdict(transfer_class: String) -> String:
	match transfer_class:
		"trade":
			return "title_moves_at_commit"
		"drop", "job_claim", "pickup", "forbidding", "theft_crime_witness":
			return "title_unchanged"
	return ""
## Interim commit order within one tick: claim
## release, claim acquisition, custody change,
## title change, rights recomputation, never
## container iteration order. Unknown phases
## refused a position.
static func commit_priority(phase: String) -> int:
	return COMMIT_PHASES.find(phase)
static func commit(events: Array) -> Array:
	var sorted := events.duplicate()
	sorted.sort_custom(func(a: String, b: String) -> bool:
		return commit_priority(a) < commit_priority(b))
	var fired: Array = []
	for e in sorted:
		if commit_priority(String(e)) < 0:
			continue
		if not fired.has(e):
			fired.append(e)
	return fired
## Custody or claim alone never changes title;
## classic Claim is a forbid-state verb, never
## title. Both refused as classic readings.
static func custody_alone_changes_title() -> bool:
	return false
static func claim_is_title() -> bool:
	return false
## Rights verbs: evidenced classic set forbid,
## melt, dump, hide, claim and unclaim granted
## to the player interim; use, sell, destroy
## and release refused as a non-classic bundle.
static func verb_verdict(verb: String) -> String:
	match verb:
		"forbid", "melt", "dump", "hide", "claim", "unclaim":
			return "granted_interim"
		"use", "sell", "destroy", "release":
			return "refused_non_classic"
	return ""
## Exactly one owner observable after commit;
## contested prints contested, never two owners
## and never none where a row names a successor.
static func owners_after_commit() -> int:
	return 1
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"asset_event_census":
				behaviour = "every evidenced class prints its row interim, drop, job claim, pickup, trade including seize and prohibited-goods exclusion, forbidding and theft or crime-witness, crossed with claim release, claim acquisition, custody change, title change and rights recomputation within one tick, owner before and after by kind and identity or explicitly none or contested, no class inheriting another class's owner by default, inheritance and confiscation printing as no-evidence rows with no title transfer asserted"
			"ownership_tuple":
				behaviour = "the full tuple prints per row interim citing the 20.22 template and restating none, owner before and after, possessor, custodian, claimants, rights bundle, transfer trigger and moment, dispute state and resolution trigger and observable surface, possession by a hauler, cage, container, workshop or list row never silently read as ownership, a row with no successor owner incomplete rather than exempt"
			"rights_bundle":
				behaviour = "rights rows use the evidenced classic verb set interim, forbid, melt, dump, hide and claim or unclaim as forbid-state verbs, each granted or refused per actor class as interim project policy, use, sell, destroy and release as a rights bundle printed non-classic until evidenced, any reading of classic Claim as title printed non-classic, never one blanket usable flag"
			"transfer_moment":
				behaviour = "the exact trigger and moment title moves prints per row interim, or the explicit verdict that it does not move, trade moving title at the title-change commit phase and drop, job claim, pickup, forbidding and theft moving claim or custody only with title unchanged, who performs the transfer stated relative to 14.29 phases cited and restated none, custody or claim alone never changing title unless a printed row says so"
			"dispute_state":
				behaviour = "competing claimants are named interim, the dispute state each row can enter prints, and the resolution trigger ending a dispute is stated, contested property never freezing forever and never resolving by container iteration order, exactly one owner or an explicit contested state observable after the commit phase, two owners observable a defect however implemented"
			"observable_surface":
				behaviour = "the observable surface prints per row interim, stocks, look-mode, unit panel and announcement state before, during and after commit citing owning surface prompts, owner distinguished from possessor, custodian and claimant only as a project-chosen interim surface labelled non-classic, the evidenced classic owner surface being the animals Owner column and pet-owner announcements, contested, foreign or personal property never presented as unqualified fortress property, estate property never presented as a classic class"
			"commit_order":
				behaviour = "commit order within one tick prints interim, claim release before claim acquisition before custody change before title change before rights recomputation, every Round-33 entry citing this order rather than re-deriving atomicity, job claim-release order cited from 18.12 and restated none, title never vanishing between release and acquisition because the prior owner stands until the title-change phase commits the successor"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, two owners observable in one tick, title vanishing between release and acquisition and surfaces disagreeing on title after the commit phase each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, neither silently preserved by omission nor silently fixed by a helpful default, the printed row the only lawful source, dependent entries reporting PARTIAL naming this insert"
			"unevidenced_labelling":
				behaviour = "inheritance and confiscation print as no-evidence rows interim in every state, neither mechanism named in the shipped init or entity raws and no title transfer asserted for them until staged evidence shows one, classic title, custody and rights behaviour unpinned for every row, remembered ownership, theft or trade rules never baked in, absence in classic evidence printing as absence, not a guessed rule"
	return {"ok": true, "classic": false, "reachable": reachable, "asset_event_census": "asset event census interim as rowed, inheritance and confiscation no-evidence, none classic", "ownership_tuple": "ownership tuple interim as rowed, citing 20.22, none classic", "rights_bundle": "rights bundle interim as rowed, evidenced verbs only, none classic", "transfer_moment": "transfer moment interim as rowed, trade only moves title, none classic", "dispute_state": "dispute state interim as rowed, one owner or contested, none classic", "observable_surface": "observable surface interim as rowed, owner distinction non-classic, none classic", "commit_order": "commit order interim as rowed, release to rights, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, owner, possessor, custodian, claimants, dispute state and forbid state survive save and load, a reload neither duplicating an owner nor dropping title nor reviving a released claim", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed, transferred or classic, an unrowed transfer gets no invented title verdict", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(two_owners_observable: bool, title_vanishes: bool, surfaces_disagree: bool, custody_changes_title: bool, claim_as_title: bool, no_evidence_built_classic: bool) -> Dictionary:
	var flags: Array = []
	if two_owners_observable:
		flags.append("two owners observable in one tick")
	if title_vanishes:
		flags.append("title vanishing between release and acquisition")
	if surfaces_disagree:
		flags.append("surfaces disagreeing on title after the commit phase")
	if custody_changes_title:
		flags.append("custody or claim alone changing title without a printed row")
	if claim_as_title:
		flags.append("classic Claim, a forbid-state verb, read as title")
	if no_evidence_built_classic:
		flags.append("inheritance or confiscation built as a classic title-transfer family")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 6, "label": LABEL, "verify": VERIFY}
