class_name LookPanelRiskForms
extends RefCounted
## Prompt 15.32 sole owner: look-panel risk
## forms. Host Prompt 15.31 cited, none restated.
## Risk template Prompt 70.49 cited (hazard
## source, exposed party/asset, exposure
## window/pathway citing round 51 topology for
## the pathway, probability/likelihood basis
## citing round 38 randomness for the draw and
## round 36 measurement for what any number
## means, severity/consequence,
## detectability/warning citing round 40
## knowledge, mitigation/prevention citing
## round 53 obligation for who must mitigate
## and round 52 authority for who may accept or
## forbid, residual risk, acceptance/tolerance,
## transfer/sharing, realised-harm recording
## citing round 42 causality and round 47
## failure, exposure boundary citing round 45,
## candidate selection citing round 50,
## persistence across save/load/retire/
## transform/transfer/mode-transfer,
## unknown/unmapped risk, VERIFY per row),
## never redefined; registers 140.34/444.31 by
## label only. Built before 70.49 lands, rows
## are interim and report PARTIAL naming 70.49.
## PARTIAL naming VERIFY-54.21-15-32-risk: no
## staged genuine 0.47.05 observation pins
## which hazards are invisible or misidentified
## in look and inspection, through what pathway,
## with what detectability, mitigation or
## residual risk, and no remembered classic
## behaviour or invented classic risk number is
## baked in.
## Interim rows are project-chosen, non-classic:
## the hazards are undiscovered hidden contents,
## a known danger mislabelled or buried beneath
## harmless stack entries, and identity,
## condition or danger shown unknown and trusted
## as safe; inspection itself exposes the player
## to a misdecision, a citizen is exposed only
## when an order or job arising from that
## inspection sends them to the hazard, and
## neither is exposed where there is no hazard or
## no interaction is ordered; known hazards are
## always labelled with their danger and state
## markers and are never buried by stack order,
## undiscovered hazards are undetectable and the
## panel words nothing known, never safe or
## empty, and unknown identity or danger is
## marked unknown, never assumed safe; no risk
## number is invented, a known hazard is present
## as known, an undiscovered hazard has unknown
## likelihood, and severity is stated in words as
## known or marked unknown, never zero by
## default; mitigation is further inspection,
## discovery, forbidding known dangerous
## contents, or not ordering the interaction,
## and mitigation leaves a stated residual risk
## from the undiscovered and the misidentified
## rather than erasing the record; the player
## alone may accept residual risk, by ordering
## the interaction anyway, acceptance is recorded
## and never granted by the panel on the player's
## behalf, and residual risk is never enforced
## beyond the tolerance accepted; risk transfers
## or is shared only to a named new bearer when
## an item is handed over, a unit assigned or a
## citizen ordered in, never to an unnamed party;
## realised harm is recorded against the
## inspection pathway that failed (surface, label
## shown, warning issued or withheld, mitigation
## applied or omitted), not against the victim
## alone; exposed is distinct from mitigated,
## mitigated from residual, residual from
## accepted, realised from averted, and no-risk
## from unexposed; unknown or unmapped risk is
## printed unknown and is never shown as safe;
## hazard, exposed party, window, mitigation and
## residual state persist exactly across save,
## load, retire, transform, transfer and mode
## transfer.
const SURFACES := ["look_mode",
	"tile_contents_listing",
	"unit_item_inspection"]
const FORMS := ["hazard_source",
	"exposed_party_asset",
	"exposure_window_pathway",
	"probability_likelihood_basis",
	"severity_consequence",
	"detectability_warning",
	"mitigation_prevention", "residual_risk",
	"acceptance_tolerance", "transfer_sharing",
	"realised_harm_recording"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
const VARIANTS := ["exposed", "unexposed",
	"mitigated", "residual", "accepted",
	"realised", "averted", "no_risk"]
# Rowed crossings; every other crossing is
# impossible because it would collapse a
# distinction the census exists to keep (look
# mode names no entry and no bearer, so risk
# cannot transfer there and realised harm is
# recorded where the entry was inspected;
# inspection alone hands nothing over, so it
# transfers no risk by looking).
const ROWED := {
	"look_mode": ["hazard_source",
		"exposed_party_asset",
		"exposure_window_pathway",
		"probability_likelihood_basis",
		"severity_consequence",
		"detectability_warning",
		"mitigation_prevention", "residual_risk",
		"acceptance_tolerance"],
	"tile_contents_listing": [
		"hazard_source", "exposed_party_asset",
		"exposure_window_pathway",
		"probability_likelihood_basis",
		"severity_consequence",
		"detectability_warning",
		"mitigation_prevention", "residual_risk",
		"acceptance_tolerance", "transfer_sharing",
		"realised_harm_recording"],
	"unit_item_inspection": [
		"hazard_source", "exposed_party_asset",
		"exposure_window_pathway",
		"probability_likelihood_basis",
		"severity_consequence",
		"detectability_warning",
		"mitigation_prevention", "residual_risk",
		"acceptance_tolerance",
		"realised_harm_recording"],
}
const SOURCE := {
	"look_mode": "hazard source at the cursor tile: undiscovered hidden contents, a known danger the tile presentation mislabels or omits, or identity and danger shown unknown; where no hazard source exists that is stated in words and the variant is no-risk, distinct from unexposed where a hazard exists but nobody is in its pathway",
	"tile_contents_listing": "hazard source in the listing: a dangerous content hidden, stacked, contained or obscured among listed contents, a danger label misstated, or a dangerous entry buried beneath harmless stack entries; ordering is cited from selection and topology, never restated, and a known danger marker is never buried by that ordering",
	"unit_item_inspection": "hazard source at inspection: the inspected unit's or item's identity, condition or danger misidentified, mislabelled or unknown and trusted as safe; inspection creates no hazard, it exposes the player to acting on a wrong label",
}
const EXPOSED := {
	"look_mode": "exposed party/asset: the player is exposed to a misdecision by looking; a citizen is exposed only when an order or job arising from this inspection sends them to the tile, and neither is exposed where no interaction is ordered, stated in words; looking alone harms no dwarf",
	"tile_contents_listing": "exposed party/asset in the listing: the player deciding from the listing, and any citizen later ordered to haul, open, fight or otherwise interact with a listed or unlisted content; contents themselves are assets at risk only where the hazard threatens them, named per row",
	"unit_item_inspection": "exposed party/asset at inspection: the player trusting the inspection label, and a citizen assigned, equipped or ordered on the strength of it; the inspected unit or item is the hazard source or the asset, never silently both",
}
const WINDOW := {
	"look_mode": "exposure window/pathway: from panel open or refresh until the player acts on the presentation or closes it, pathway cited from round 51 topology and never restated; concealment at the cursor is a detectability ruling where rowed, otherwise an unrowed gap named as such, never assumed safe",
	"tile_contents_listing": "exposure window/pathway in the listing: from listing open or refresh until an interaction with a content is ordered or the listing closes; hidden, stacked, contained and obscured contents keep their pathway through their container or stack, and a dangerous content buried under harmless entries is exposed through the whole window",
	"unit_item_inspection": "exposure window/pathway at inspection: from inspection open until the player acts on the label or closes the inspection; further inspection narrows the window only where it actually resolves identity, condition or danger",
}
const PROBABILITY := {
	"look_mode": "probability/likelihood basis: no invented classic risk number; a known hazard is present as known, an undiscovered hazard has unknown likelihood stated in words, and any draw cites round 38 randomness with round 36 measurement for what a number would mean",
	"tile_contents_listing": "probability/likelihood basis in the listing: a listed known danger is present, not probable; a contained or obscured danger is present behind its barrier; an undiscovered content's likelihood is unknown and is never printed as a number or as zero",
	"unit_item_inspection": "probability/likelihood basis at inspection: misidentification is possible wherever identity, condition or danger is unknown or unmapped, stated in words with no invented odds; a fully known label carries no misidentification likelihood, distinct from unknown",
}
const SEVERITY := {
	"look_mode": "severity/consequence at the tile: stated in words as known from the hazard kind, or marked unknown where the hazard is undiscovered or unmapped; unknown severity is never zero and never presented as harmless",
	"tile_contents_listing": "severity/consequence in the listing: each dangerous content's consequence stated in words as known; a buried or contained danger keeps its full severity, ordering and containment change detectability and pathway, never severity",
	"unit_item_inspection": "severity/consequence at inspection: the consequence of trusting a wrong identity, condition or danger label, stated in words as known or marked unknown; a mislabelled danger inspected and trusted carries the severity of the real hazard, not of the label",
}
const DETECTABILITY := {
	"look_mode": "detectability/warning: the cursor reveals known tile identity, state and danger markers and conceals only the genuinely undiscovered, worded nothing known; concealment of a known hazard is never a detectability ruling, it is a warning withheld and recorded as such, round 40 knowledge cited",
	"tile_contents_listing": "detectability/warning in the listing: known dangerous contents are labelled with danger and state markers wherever they sit in the stack, never buried beneath harmless entries without a marker; undiscovered contents are undetectable and the listing must not claim completeness or safety over them",
	"unit_item_inspection": "detectability/warning at inspection: identity, condition and danger are labelled as known, unknown fields marked unknown in words; an unknown danger label is itself the warning, and presenting it as safe is a warning withheld",
}
const MITIGATION := {
	"look_mode": "mitigation/prevention at the tile: further inspection, discovery, or simply not ordering an interaction; who must mitigate cites round 53 obligation and who may forbid cites round 52 authority, neither restated; omitted mitigation is recorded, never silently treated as applied",
	"tile_contents_listing": "mitigation/prevention in the listing: inspecting or opening the container or stack, forbidding known dangerous contents, or not ordering hauling or interaction; mitigation reduces exposure to a stated residual, it does not delete the hazard row",
	"unit_item_inspection": "mitigation/prevention at inspection: further inspection that resolves identity, condition or danger, forbidding the item, or not assigning or equipping on an unknown label; re-reading the same unknown label mitigates nothing",
}
const RESIDUAL := {
	"look_mode": "residual risk at the tile: after mitigation, the undiscovered and the misidentified remain as stated residual risk; residual is distinct from mitigated, the act, and from accepted, the player's tolerance decision over it",
	"tile_contents_listing": "residual risk in the listing: after forbidding, opening or inspecting, undiscovered contents and unresolved labels remain residual; a listing with residual risk never presents as safe or complete",
	"unit_item_inspection": "residual risk at inspection: after further inspection, whatever identity, condition or danger remains unknown is residual risk in words; residual is never rounded down to no-risk",
}
const ACCEPTANCE := {
	"look_mode": "acceptance/tolerance at the tile: the player alone accepts residual risk, by ordering an interaction anyway, and acceptance is recorded with its tolerance; the panel never accepts on the player's behalf and residual risk is never enforced beyond the tolerance accepted",
	"tile_contents_listing": "acceptance/tolerance in the listing: unforbidding a known danger or ordering interaction with a residual-risk content is the player's recorded acceptance; refusing acceptance leaves the residual unaccepted, distinct from mitigated and from no-risk",
	"unit_item_inspection": "acceptance/tolerance at inspection: assigning, equipping or ordering on an unknown or dangerous label is recorded acceptance by the player; who may accept or forbid cites round 52 authority, never restated",
}
const TRANSFER := {
	"look_mode": "no transfer/sharing row, stated in words: look mode names no entry and no bearer, so risk cannot transfer or be shared there; transfer is rowed where a content changes hands",
	"tile_contents_listing": "transfer/sharing in the listing: handing an item over, assigning a unit or ordering a citizen in transfers or shares exposure only to that named new bearer, who is bound as rowed; transfer to an unnamed party is impossible and the old bearer's exposure ends or continues exactly as rowed, never both silently",
	"unit_item_inspection": "no transfer/sharing row, stated in words: inspection alone hands nothing over and transfers no risk by looking; the transfer that follows an inspection is rowed in the listing where the content changes hands",
}
const REALISED := {
	"look_mode": "no realised-harm recording row, stated in words: look mode names no entry, so harm is recorded against the listing or inspection pathway that presented the hazard; a realised hazard with no prior exposure row is unrowed, never recorded against the victim alone",
	"tile_contents_listing": "realised-harm recording in the listing: harm from a hidden, buried or mislabelled content is recorded against the listing pathway, surface, label shown, warning issued or withheld and mitigation applied or omitted, citing round 42 causality and round 47 failure; realised requires a prior exposure row and averted requires a mitigation row",
	"unit_item_inspection": "realised-harm recording at inspection: harm from a misidentified unit or item is recorded against the inspection pathway and the label trusted, not the victim alone; realised is distinct from averted, where mitigation prevented the harm",
}
const PERSISTENCE := {
	"look_mode": "hazard, exposed party, exposure window, warning, mitigation, residual and acceptance state persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the recomputation point prints; a boundary never mitigates, accepts or realises a hazard by itself",
	"tile_contents_listing": "risk state for every listed, contained and withheld content persists across save, load, retire, transform, transfer and mode transfer exactly as rowed; a reopened listing carries the same residual risk, never re-derived from listing order",
	"unit_item_inspection": "the inspected unit's or item's risk state persists across save, load, retire, transform, transfer and mode transfer exactly as rowed; no boundary makes unknown risk safe or an accepted residual unaccepted",
}
const UNKNOWN := {
	"look_mode": "unknown or unmapped risk is printed unknown and is never shown as safe; a tile with no recorded risk state is worded nothing known, never presented as no-risk by default",
	"tile_contents_listing": "a content with unknown or unmapped risk lists with risk unknown in words; unknown is distinct from no-risk and from unexposed, and the listing never invents a hazard, warning, mitigation or tolerance for it",
	"unit_item_inspection": "inspection showing unknown risk marks it unknown in words; unknown is never presented as safe, mitigated or accepted, and inspection never fills it in by resemblance",
}
const AUDIT := {
	"look_mode": "audit record: risk state is decided at panel open and refresh, before the presentation it governs; the record that survives is hazard, exposed party, window, warning, mitigation, residual, acceptance and outcome, so a disputed exposure can be audited rather than reconstructed",
	"tile_contents_listing": "audit record: the listing risk check runs per content at open and refresh, before any interaction is ordered from it; the record that survives names each content, its label and markers, warning and mitigation state, bearer and outcome, realised harm kept against the pathway",
	"unit_item_inspection": "audit record: inspection risk state is decided at open and refresh, before the player acts on the label; the record that survives names the inspected unit or item, label shown, fields unknown, warning, mitigation and outcome",
}
const HAZARDS := [
	{"hazard": "a hazard invisible in look mode with no detectability row", "ruling": "repaired interim project-chosen non-classic: concealment is either a rowed detectability ruling for the genuinely undiscovered, worded nothing known, or a named unrowed gap; a known hazard concealed is a warning withheld, never presented as safe; VERIFY-54.21-15-32-risk"},
	{"hazard": "a dangerous content buried under harmless stack entries", "ruling": "repaired interim project-chosen non-classic: known dangerous contents carry their danger marker wherever they sit in the stack and are never buried by ordering; severity is unchanged by position; VERIFY-54.21-15-32-risk"},
	{"hazard": "a mislabelled danger inspected and trusted", "ruling": "repaired interim project-chosen non-classic: unknown identity, condition or danger is marked unknown in words and is itself the warning; trusting it is recorded player acceptance of residual risk, never panel assurance of safety; VERIFY-54.21-15-32-risk"},
	{"hazard": "realised harm recorded with no link to the failed inspection", "ruling": "repaired interim project-chosen non-classic: realised harm is recorded against the inspection pathway, surface, label shown, warning and mitigation state, not the victim alone; realised with no prior exposure row is unrowed; VERIFY-54.21-15-32-risk"},
]
# One risk case. Context fields: hazard_exists,
# unknown_risk, exposed, mitigated,
# residual_remains, accepted, beyond_tolerance,
# realised, prior_exposure, averted. The eight
# variants stay distinct.
static func risk(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"exposed_party":
			"player, and a citizen only when ordered in on this inspection",
		"probability_basis":
			"no invented number; known hazard present as known, undiscovered likelihood unknown",
		"unknown_safe": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_risk", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped risk printed unknown in words, never shown as safe, mitigated or accepted; no invented hazard, warning, mitigation or tolerance"
		return base
	if not bool(ctx.get("hazard_exists", true)):
		base["verdict"] = "no_risk"
		base["reason"] = "no hazard source exists for this surface and subject, stated in words; no-risk is distinct from unexposed, where a hazard exists but nobody is in its pathway, and a no-risk variant carries no hazard"
		return base
	if bool(ctx.get("realised", false)):
		if not bool(ctx.get("prior_exposure",
				true)):
			base["verdict"] = "unrowed"
			base["reason"] = "a hazard realised with no prior exposure row is unrowed; realised harm is recorded against the inspection pathway that exposed the bearer, never against the victim alone"
			return base
		base["verdict"] = "realised"
		base["reason"] = "the hazard was realised against its exposed bearer; harm is recorded against the inspection pathway, label shown, warning issued or withheld and mitigation applied or omitted; realised is distinct from averted"
		return base
	if bool(ctx.get("averted", false)):
		if not bool(ctx.get("mitigated", false)):
			base["verdict"] = "unrowed"
			base["reason"] = "a hazard averted with no mitigation row is unrowed; aversion is the outcome of rowed mitigation, never luck recorded after the fact"
			return base
		base["verdict"] = "averted"
		base["reason"] = "rowed mitigation prevented the harm; averted is distinct from realised and from mitigated, where exposure was reduced but the outcome is not yet settled"
		return base
	if bool(ctx.get("accepted", false)):
		if bool(ctx.get("beyond_tolerance",
				false)):
			base["verdict"] = "exposed"
			base["reason"] = "residual risk beyond the tolerance the player accepted is not covered by that acceptance; the bearer stands exposed and the excess is never enforced as accepted"
			return base
		base["verdict"] = "accepted"
		base["reason"] = "the player knowingly accepted the stated residual risk within tolerance, recorded with its bearer; accepted is distinct from residual, which is unaccepted, and the panel never accepts on the player's behalf"
		return base
	if bool(ctx.get("mitigated", false)):
		if bool(ctx.get("residual_remains",
				false)):
			base["verdict"] = "residual"
			base["reason"] = "mitigation was applied and stated residual risk from the undiscovered or misidentified remains; residual is distinct from mitigated, the act, and from accepted, the tolerance decision over it"
			return base
		base["verdict"] = "mitigated"
		base["reason"] = "rowed mitigation, further inspection, discovery, forbidding or not ordering the interaction, reduced the exposure with no stated residual; mitigated is distinct from exposed and from no-risk"
		return base
	if bool(ctx.get("exposed", true)):
		base["verdict"] = "exposed"
		base["reason"] = "a hazard exists and the named party is in its exposure window and pathway with no mitigation applied; exposed is distinct from unexposed, where the hazard exists but the party is not in its pathway"
		return base
	base["verdict"] = "unexposed"
	base["reason"] = "a hazard exists but no party is in its pathway, no interaction ordered and no citizen sent in; unexposed is distinct from no-risk, where no hazard source exists at all"
	return base
# Risk change events, each distinct.
static func risk_event(event: String) \
		-> Dictionary:
	var rows := {
		"exposure_open": ["exposed", "an exposure window opens when the panel presents a tile, listing or inspection carrying a hazard; bearer and pathway named in the record"],
		"warning_issued": ["exposed", "a known hazard is labelled with its danger marker; warning informs the exposed party, it does not by itself mitigate or close the exposure"],
		"warning_withheld": ["exposed", "a known hazard is concealed or an unknown danger presented as safe; recorded as warning withheld against the pathway, never as detectability"],
		"mitigation_applied": ["mitigated", "further inspection, discovery, forbidding or not ordering the interaction is applied; any stated residual remains as residual risk"],
		"mitigation_omitted": ["exposed", "available mitigation is not applied; omission is recorded and the bearer stands exposed, distinct from mitigated"],
		"acceptance_granted": ["accepted", "the player accepts stated residual risk within tolerance by ordering the interaction anyway; acceptance and bearer recorded"],
		"acceptance_refused": ["residual", "the player refuses the residual risk; it stays residual and unaccepted, distinct from mitigated and from no-risk"],
		"transfer": ["exposed", "exposure transfers to the named new bearer when an item is handed over, a unit assigned or a citizen ordered in; transfer to an unnamed party is impossible"],
		"sharing": ["exposed", "exposure is shared with a named additional bearer as rowed; each bearer is bound by name, never an unnamed party"],
		"hazard_realised": ["realised", "the hazard harms its exposed bearer; requires a prior exposure row and is recorded against the inspection pathway"],
		"hazard_averted": ["averted", "rowed mitigation prevents the harm; requires a mitigation row, distinct from realised"],
		"harm_recorded": ["realised", "realised harm is written against surface, label shown, warning and mitigation state, not the victim alone, and survives for audit"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel, mitigation actor or named new bearer per event",
		"reporter": "the risk check that decided the event, named in the record",
		"observers": "player, panel listing and any open inspection of the affected subject",
		"label_kind":
			"interim project-chosen non-classic"}
# Risk across a boundary, preserved exactly.
static func risk_boundary(variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(
			boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"mitigated_by_boundary": false,
		"accepted_by_boundary": false,
		"realised_by_boundary": false,
		"unknown_made_safe": false}
# Full 70.49 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed risk form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed risk forms of this surface into another form" % [form, surface],
		"hazard_source": SOURCE[surface],
		"exposed_party_asset": EXPOSED[surface],
		"exposure_window_pathway": WINDOW[surface],
		"probability_likelihood_basis":
			PROBABILITY[surface],
		"severity_consequence": SEVERITY[surface],
		"detectability_warning":
			DETECTABILITY[surface],
		"mitigation_prevention":
			MITIGATION[surface],
		"residual_risk": RESIDUAL[surface],
		"acceptance_tolerance":
			ACCEPTANCE[surface],
		"transfer_sharing": TRANSFER[surface],
		"realised_harm_recording":
			REALISED[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "look cursor, tile, contents entry, unit, item, label and inspection-panel identities, hazard, exposed party, window, warning, mitigation, residual, acceptance, transfer and realised-harm markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under risk form %s across boundary %s exactly as rowed: cursor tile, contents entry, unit, item, label and inspection result, hazard source, exposed party or asset, exposure window, warning, mitigation, residual risk and exposed/unexposed/mitigated/residual/accepted/realised/averted/no-risk state in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background; interim never presented as classic, exposed never as mitigated, mitigated never as residual, residual never as accepted, realised never as averted, no-risk never as unexposed, unknown risk never as safe; unrowed risk shows no invented hazard, warning, mitigation or tolerance" % [surface, form, boundary],
		"verify": "VERIFY-54.21-15-32-risk",
		"interim_label": "interim project-chosen non-classic; Prompt 70.49 not yet landed"}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["reason", "hazard_source",
						"exposed_party_asset",
						"exposure_window_pathway",
						"probability_likelihood_basis",
						"severity_consequence",
						"detectability_warning",
						"mitigation_prevention",
						"residual_risk",
						"acceptance_tolerance",
						"transfer_sharing",
						"realised_harm_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record", "boundary",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 90 or impossible != 9:
		e.append("census 90/9 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "hazard_source")[
			"verdict"] != "unrowed" \
			or resolve("look_mode", "bogus")[
			"verdict"] != "unrowed" \
			or resolve("look_mode", "hazard_source",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The eight variants, each reachable and
	# distinct, plus unknown never safe.
	var cases := {
		"exposed": {},
		"unexposed": {"exposed": false},
		"mitigated": {"mitigated": true},
		"residual": {"mitigated": true,
			"residual_remains": true},
		"accepted": {"accepted": true},
		"realised": {"realised": true},
		"averted": {"averted": true,
			"mitigated": true},
		"no_risk": {"hazard_exists": false},
	}
	for v in cases:
		if risk(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := risk({"unknown_risk": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_safe"]:
		e.append("unknown safe")
	# Hazards as negative controls: realised with
	# no prior exposure and averted with no
	# mitigation are unrowed, acceptance beyond
	# tolerance leaves the bearer exposed, and a
	# no-risk variant carrying a hazard is not
	# no-risk.
	if risk({"realised": true,
			"prior_exposure": false})["verdict"] \
			!= "unrowed" \
			or risk({"averted": true})["verdict"] \
			!= "unrowed" \
			or risk({"accepted": true,
			"beyond_tolerance": true})["verdict"] \
			!= "exposed" \
			or risk({"hazard_exists": true,
			"exposed": false})["verdict"] \
			!= "unexposed":
		e.append("hazard controls")
	# Change events distinct, bearers named.
	var expect := {"exposure_open": "exposed",
		"warning_issued": "exposed",
		"warning_withheld": "exposed",
		"mitigation_applied": "mitigated",
		"mitigation_omitted": "exposed",
		"acceptance_granted": "accepted",
		"acceptance_refused": "residual",
		"transfer": "exposed",
		"sharing": "exposed",
		"hazard_realised": "realised",
		"hazard_averted": "averted",
		"harm_recorded": "realised"}
	for ev in expect:
		if risk_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if risk_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "retire",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := risk_boundary(v, b)
			if rb["variant"] != v \
					or rb["mitigated_by_boundary"] \
					or rb["accepted_by_boundary"] \
					or rb["realised_by_boundary"] \
					or rb["unknown_made_safe"]:
				e.append("boundary " + v + b)
	if risk_boundary("exposed",
			"sideways")["verdict"] != "unrowed" \
			or risk_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
