class_name LookPanelObligationForms
extends RefCounted
## Prompt 15.31 sole owner: look-panel obligation
## forms. Host Prompt 15.30 cited, none restated.
## Obligation template Prompt 70.48 cited (duty
## source: office, promise, debt, contract,
## mandate, custom or need; office, mandate and
## contract owners cited, never restated; obligor
## and obligee, performance standard and deadline,
## discharge/fulfilment act, breach/default
## definition, excuse/impossibility,
## sanction/remedy, delegation/substitution,
## transfer/inheritance on death, appointment or
## absence, conflicting-duty resolution citing
## round 35 for which duty wins,
## player-versus-simulation boundary, persistence
## across save/load/retire/transform/transfer/
## mode-transfer, unknown/unmapped obligation
## representation, VERIFY per row), never
## redefined; registers 140.33/444.30 by label
## only. Built before 70.48 lands, rows are
## interim and report PARTIAL naming 70.48.
## PARTIAL naming VERIFY-53.21-15-31-obligation:
## no staged genuine 0.47.05 observation pins what
## the panel must disclose about a tile, unit or
## item, how hidden or forbidden state is shown,
## or what excuse covers legitimately withheld
## information, and no remembered classic
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## the panel owes the player a disclosure duty
## (source: interface custom, project-chosen)
## over everything the fortress knows about the
## inspected tile, unit or item, due at panel
## open and at every refresh; known contents,
## including forbidden and unreachable contents,
## must all be listed with their state, and
## forbidden state is never withheld because the
## player set it; genuinely undiscovered hidden
## contents are legitimately withheld under
## excuse of impossibility, but the panel must
## then say nothing known rather than empty or
## complete, so silence is never mistaken for
## absence and no existence marker leaks what is
## undiscovered; unit and item inspection shows
## identity, state and obligation information as
## known, unknown fields marked unknown in words,
## never omitted while presented as complete;
## fulfilled (shown accurately) is distinct from
## discharged (duty ended, panel closed or
## superseded), pending from overdue, breached
## (known information omitted or misstated while
## presented as complete, or still missing after
## the remedy refresh) from excused, transferred
## from discharged, and no-obligation from
## excused; there is no in-world sanction against
## the panel, stated in words, the remedy is
## correction at the next refresh with the breach
## kept in the audit record, never silently
## rewritten; the disclosure duty is not delegated
## away, a substitute surface discharges it only
## where rowed with the same completeness marker;
## transfer on death, appointment or absence
## moves the displayed obligation to its successor
## or heir while the panel's own disclosure duty
## persists unchanged; conflicting disclosure and
## hidden-information duties cite round 35, hidden
## information winning only for the undiscovered
## and disclosure winning for everything known;
## an unknown or unmapped obligation is printed
## unknown and is never binding; source, obligor,
## obligee, standard and deadline persist exactly
## across save, load, retire, transform, transfer
## and mode transfer.
const SURFACES := ["look_mode",
	"tile_contents_listing",
	"unit_item_inspection"]
const FORMS := ["duty_source",
	"obligor_obligee",
	"performance_standard_deadline",
	"discharge_fulfilment", "breach_default",
	"excuse_impossibility", "sanction_remedy",
	"delegation_substitution",
	"transfer_inheritance",
	"conflicting_duties",
	"player_simulation_boundary"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
const VARIANTS := ["fulfilled", "pending",
	"overdue", "breached", "excused",
	"discharged", "transferred",
	"no_obligation"]
# Rowed crossings; every other crossing is
# impossible because it would collapse a
# distinction the census exists to keep (look
# mode selects a tile and names no entry, so no
# sanction, delegation or transfer of a displayed
# obligation can be exercised there; inspection
# follows the listing's disclosure and delegates
# nothing by looking).
const ROWED := {
	"look_mode": ["duty_source",
		"obligor_obligee",
		"performance_standard_deadline",
		"discharge_fulfilment", "breach_default",
		"excuse_impossibility",
		"conflicting_duties",
		"player_simulation_boundary"],
	"tile_contents_listing": [
		"duty_source", "obligor_obligee",
		"performance_standard_deadline",
		"discharge_fulfilment", "breach_default",
		"excuse_impossibility", "sanction_remedy",
		"delegation_substitution",
		"transfer_inheritance",
		"conflicting_duties",
		"player_simulation_boundary"],
	"unit_item_inspection": [
		"duty_source", "obligor_obligee",
		"performance_standard_deadline",
		"discharge_fulfilment", "breach_default",
		"excuse_impossibility", "sanction_remedy",
		"transfer_inheritance",
		"conflicting_duties",
		"player_simulation_boundary"],
}
const SOURCE := {
	"look_mode": "duty source: interface custom, project-chosen interim; the panel owes disclosure of the inspected tile because it presents itself as the player's window on that tile, not by office, promise, debt, contract or mandate, and no other source is recorded, stated in words",
	"tile_contents_listing": "duty source for listed contents: the same interface-custom disclosure duty, owed per known content; a displayed unit obligation keeps its own source (office, promise, debt, contract, mandate, custom or need, owners cited, never restated) and the panel duty is only to show it accurately, never to owe it",
	"unit_item_inspection": "duty source at inspection: interface custom for the disclosure itself; the inspected unit's or item's own obligations keep their rowed sources, and inspection creates no new duty source for the inspected party",
}
const PARTIES := {
	"look_mode": "obligor and obligee: the panel, as the simulation presenting the tile, is obligor and the player is obligee; no dwarf owes the player look-mode disclosure, and the player owes no reciprocal disclosure, stated in words",
	"tile_contents_listing": "obligor and obligee in the listing: the panel is obligor for every listed or legitimately withheld content and the player is obligee; owners of listed contents are subjects of disclosure, not obligors of it",
	"unit_item_inspection": "obligor and obligee at inspection: the panel owes the player accurate identity, state and obligation information about the inspected unit or item; the inspected unit's own obligor and obligee rows are displayed, never merged with the panel's",
}
const STANDARD := {
	"look_mode": "performance standard and deadline: disclose the tile's known identity and state accurately at panel open and at every refresh, wording nothing-known where contents are undiscovered rather than empty; disclosure before the deadline is pending, after it overdue, and no longer deadline is recorded, stated in words",
	"tile_contents_listing": "performance standard and deadline in the listing: every known content listed at open and refresh, hidden-but-known, forbidden and unreachable contents included with their state markers; an unlisted known content past the refresh deadline is overdue, and presented as a complete listing it is breached",
	"unit_item_inspection": "performance standard and deadline at inspection: identity, state and obligation information shown as known at open and refresh, unknown fields marked unknown in words; a field silently omitted while the inspection presents as complete misses the standard however promptly it renders",
}
const DISCHARGE := {
	"look_mode": "discharge/fulfilment: accurate disclosure at open or refresh fulfils the duty for that presentation; the duty is discharged, distinct from fulfilled, when the panel closes or a newer disclosure supersedes it, and no discharge act by the player is recorded, stated in words",
	"tile_contents_listing": "discharge/fulfilment in the listing: a complete accurate listing fulfils; closing the listing or superseding it with a refreshed listing discharges the earlier duty; a partial listing neither fulfils nor discharges, it leaves the duty pending, overdue or breached as rowed",
	"unit_item_inspection": "discharge/fulfilment at inspection: accurate inspection fulfils the disclosure duty for that unit or item; it does not discharge the inspected party's own obligations, which end only by their own rowed discharge acts",
}
const BREACH := {
	"look_mode": "breach/default: presenting a tile as empty or fully known while known contents are unlisted, or misstating known tile state, is breach; undiscovered contents withheld under excuse are not breach, and overdue disclosure still curable at the remedy refresh is not yet breach",
	"tile_contents_listing": "breach/default in the listing: a known content omitted from a listing presented as complete, a forbidden item hidden with no withholding marker, or a state marker misstated is breach; breach is distinct from excused withholding and from no-obligation where nothing is owed",
	"unit_item_inspection": "breach/default at inspection: a unit's duty state omitted while the inspection presents as complete, or identity and state misstated, is breach; an unknown field marked unknown is not breach, it is the standard met honestly",
}
const EXCUSE := {
	"look_mode": "excuse/impossibility: genuinely undiscovered hidden contents cannot be disclosed and are excused, the panel wording nothing known instead of empty so silence is never mistaken for absence; no excuse covers known information, and excused is distinct from no-obligation",
	"tile_contents_listing": "excuse/impossibility in the listing: undiscovered contents are legitimately withheld with no existence marker, because a marker would leak what is undiscovered, and the listing must not claim completeness over them; forbidden and unreachable known contents have no excuse and must be listed with markers",
	"unit_item_inspection": "excuse/impossibility at inspection: information the fortress does not know about a unit or item is excused and shown as unknown in words; withheld information that is known has no excuse, and showing legitimately withheld information anyway is its own hazard, never a fulfilment",
}
const SANCTION := {
	"look_mode": "no sanction/remedy row, stated in words: look mode names no entry and no displayed obligation, so no sanction attaches there; remedy for a breached tile disclosure is rowed where the listing or inspection presents it",
	"tile_contents_listing": "sanction/remedy: no in-world sanction against the panel is recorded, stated in words; the remedy for breach is correction at the next refresh with the breach kept in the audit record, never silently rewritten, and no sanction falls on content owners for a panel omission",
	"unit_item_inspection": "sanction/remedy at inspection: no sanction against the panel or the inspected party for a disclosure breach, stated in words; remedy is corrected inspection at the next refresh, the breach retained in the audit record",
}
const DELEGATION := {
	"look_mode": "no delegation/substitution row, stated in words: look mode presents a tile and delegates its disclosure to no other surface; a duty delegated from look mode would attach to whatever the cursor later touched",
	"tile_contents_listing": "delegation/substitution: the panel's disclosure duty is not delegated away; a substitute surface such as a stocks listing discharges the contents disclosure only where rowed with the same completeness and state markers, the panel remaining obligor until substitution actually performs",
	"unit_item_inspection": "no delegation/substitution row, stated in words: inspection follows the listing's disclosure and substitutes for nothing; an inspection that delegated disclosure by looking would leave the player with neither surface owing the full account",
}
const TRANSFER := {
	"look_mode": "no transfer/inheritance row, stated in words: look mode displays no obligation that could transfer on death, appointment or absence; transfer is rowed on the surfaces that name the obligation",
	"tile_contents_listing": "transfer/inheritance in the listing: a displayed obligation whose obligor dies, is replaced or is absent passes to the successor, stand-in or heir as its own rows provide, and the listing shows the new obligor once transfer lands; the panel's disclosure duty itself does not transfer, it persists",
	"unit_item_inspection": "transfer/inheritance at inspection: an open inspection of a unit whose obligations transfer on death, appointment or absence keeps showing the unit with the successor obligor named; transferred is distinct from discharged, the duty continuing under its new obligor",
}
const CONFLICTING := {
	"look_mode": "conflicting duties: disclosure to the player against hidden-information duty for the undiscovered cites round 35 for which duty wins; hidden information wins only for genuinely undiscovered contents, disclosure wins for everything known, and the nothing-known wording satisfies both without leaking or falsely completing",
	"tile_contents_listing": "conflicting duties in the listing: where listing a content would reveal undiscovered information, round 35 resolution withholds it under excuse and bars any completeness claim; where the content is known, forbidden or unreachable, disclosure wins and it is listed with markers",
	"unit_item_inspection": "conflicting duties at inspection: a unit's legitimately withheld information against disclosure cites round 35; known duty state is always disclosed, undiscovered information is excused and marked unknown, and neither duty is silently dropped",
}
const BOUNDARY_PLAYER_SIM := {
	"look_mode": "player-versus-simulation boundary: the player is obligee and the simulation, through the panel, is obligor; no simulated dwarf owes or receives panel disclosure, and a dwarf's own duties are displayed subjects, never panel duties",
	"tile_contents_listing": "player-versus-simulation boundary in the listing: the panel owes the player the listing; the simulation executing jobs on listed contents neither fulfils nor breaches the disclosure duty, and the player setting forbidden state creates information the panel must then show",
	"unit_item_inspection": "player-versus-simulation boundary at inspection: the player reads, the panel discloses, the inspected unit neither owes the disclosure nor gains a duty by being inspected; what inspection shows is disclosure, not a new obligation on the inspected",
}
const BOUNDARY_PERSISTENCE := {
	"look_mode": "source, obligor, obligee, standard and deadline persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the recomputation point prints; a boundary never fulfils, excuses or discharges a disclosure by itself",
	"tile_contents_listing": "disclosure state for every listed and withheld content persists across save, load, retire, transform, transfer and mode transfer exactly as rowed; a reopened listing owes the same account, never re-derived from listing order",
	"unit_item_inspection": "the inspected unit's or item's displayed obligation state persists across save, load, retire, transform, transfer and mode transfer exactly as rowed; no boundary makes an excused withholding breached or an unknown obligation binding",
}
const UNKNOWN := {
	"look_mode": "unknown or unmapped obligation is printed unknown and is never binding; a tile with no recorded disclosure state is worded nothing known, never presented as fulfilled or empty by default",
	"tile_contents_listing": "a content with an unknown or unmapped obligation lists with obligation unknown in words; unknown is distinct from no-obligation and from excused, and the listing never invents an obligor, deadline or sanction for it",
	"unit_item_inspection": "inspection showing an unknown obligation marks it unknown in words; unknown is never presented as binding, fulfilled or discharged, and inspection never fills it in by resemblance",
}
const AUDIT := {
	"look_mode": "audit record: disclosure state is decided at panel open and refresh, before the presentation it governs; the record that survives is source, obligor, obligee, standard, deadline and outcome, so a disputed disclosure can be audited rather than reconstructed",
	"tile_contents_listing": "audit record: the listing check runs per content at open and refresh, before the listing presents as complete; the record that survives is each content, its known or withheld state, markers shown and outcome, breaches retained after remedy",
	"unit_item_inspection": "audit record: inspection state is decided at open and refresh, before presentation; the record that survives names the inspected unit or item, fields shown, fields marked unknown and outcome, identical in form to a listing record",
}
const HAZARDS := [
	{"hazard": "a forbidden item hidden from the panel with no withholding marker", "ruling": "repaired interim project-chosen non-classic: forbidden state is player-set information with no excuse for withholding; known forbidden contents are always listed with their marker, omission from a complete listing is breach; VERIFY-53.21-15-31-obligation"},
	{"hazard": "a unit's duty state omitted while presented as complete", "ruling": "repaired interim project-chosen non-classic: known duty state is disclosed, unknown fields are marked unknown in words, and an inspection presenting as complete while omitting either is breach, never fulfilment; VERIFY-53.21-15-31-obligation"},
	{"hazard": "withheld information shown anyway", "ruling": "repaired interim project-chosen non-classic: legitimately withheld undiscovered information stays withheld under excuse with no existence marker; showing it is a hidden-information breach, not a disclosure fulfilment; VERIFY-53.21-15-31-obligation"},
	{"hazard": "an empty tile reported where contents were merely unlisted", "ruling": "repaired interim project-chosen non-classic: the panel words nothing known where contents are undiscovered or unlisted and claims empty only where emptiness is known; silence is never mistaken for absence; VERIFY-53.21-15-31-obligation"},
]
# One disclosure case. Context fields:
# duty_exists, unknown_obligation,
# known_to_fortress, shown_accurately,
# presented_complete, deadline_passed,
# remedy_refresh_passed, discharged,
# transferred. The eight variants stay distinct.
static func disclosure(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"obligor": "panel",
		"obligee": "player",
		"source": "interface custom",
		"sanction": "none recorded, stated in words",
		"unknown_binding": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_obligation", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped obligation printed unknown in words, never binding and never presented as fulfilled; no invented obligor, deadline or sanction"
		return base
	if not bool(ctx.get("duty_exists", true)):
		base["verdict"] = "no_obligation"
		base["reason"] = "no disclosure duty is owed for this surface and subject, stated in words; no-obligation is distinct from excused, where a duty exists but performance is impossible"
		return base
	if bool(ctx.get("transferred", false)):
		base["verdict"] = "transferred"
		base["reason"] = "the displayed obligation passed to its successor, stand-in or heir on death, appointment or absence and binds the new obligor; transferred is distinct from discharged, the duty continuing"
		return base
	if bool(ctx.get("discharged", false)):
		base["verdict"] = "discharged"
		base["reason"] = "the disclosure duty ended because the panel closed or a newer disclosure superseded it; discharged is distinct from fulfilled, which is accurate performance"
		return base
	if bool(ctx.get("shown_accurately", false)):
		if not bool(ctx.get("known_to_fortress",
				true)):
			base["verdict"] = "breached"
			base["reason"] = "legitimately withheld undiscovered information shown anyway; a hidden-information breach, never a disclosure fulfilment"
			return base
		base["verdict"] = "fulfilled"
		base["reason"] = "known information disclosed accurately with its state markers by the deadline; fulfilled is distinct from discharged"
		return base
	if not bool(ctx.get("known_to_fortress",
			true)):
		if bool(ctx.get("presented_complete",
				false)):
			base["verdict"] = "breached"
			base["reason"] = "undiscovered contents withheld while the panel presented the tile as empty or complete; the excuse covers withholding, never a false completeness claim"
			return base
		base["verdict"] = "excused"
		base["reason"] = "genuinely undiscovered information legitimately withheld under excuse of impossibility, worded nothing known with no existence marker; excused is distinct from no-obligation and from breached"
		return base
	if bool(ctx.get("presented_complete", false)) \
			or bool(ctx.get(
			"remedy_refresh_passed", false)):
		base["verdict"] = "breached"
		base["reason"] = "known information omitted or misstated while presented as complete, or still missing after the remedy refresh; remedy is correction at the next refresh with the breach kept in the audit record"
		return base
	if bool(ctx.get("deadline_passed", false)):
		base["verdict"] = "overdue"
		base["reason"] = "known information not yet disclosed past the open or refresh deadline but still curable at the remedy refresh; overdue is distinct from pending and not yet breached"
		return base
	base["verdict"] = "pending"
	base["reason"] = "disclosure owed and not yet due or not yet rendered; pending is distinct from overdue, where the deadline has passed"
	return base
# Obligation change events, each distinct.
static func obligation_event(event: String) \
		-> Dictionary:
	var rows := {
		"create": ["pending", "a disclosure duty arises when the panel presents a tile, listing or inspection, source interface custom, obligor panel, obligee player"],
		"fulfil": ["fulfilled", "accurate disclosure with state markers by the deadline performs the duty; distinct from discharge, which ends it"],
		"deadline_expire": ["overdue", "the open or refresh deadline passes with known information undisclosed; still curable at the remedy refresh, distinct from breached"],
		"breach": ["breached", "known information omitted or misstated while presented as complete, or missing after the remedy refresh; remedy is correction with the breach retained in the audit record"],
		"excuse": ["excused", "genuinely undiscovered information is legitimately withheld, worded nothing known, no existence marker; distinct from no-obligation"],
		"discharge": ["discharged", "the panel closes or a newer disclosure supersedes the duty; distinct from fulfilled performance"],
		"delegate": ["pending", "the panel's disclosure duty is not delegated away; it stays pending on the panel until performed or rowed substitution performs it"],
		"substitute": ["fulfilled", "a rowed substitute surface showing the same completeness and state markers performs the contents disclosure; unrowed substitution fulfils nothing"],
		"transfer_death": ["transferred", "a displayed obligation passes to the successor or heir on the obligor's death; the panel disclosure duty persists unchanged"],
		"transfer_appointment": ["transferred", "a displayed obligation passes to the newly appointed obligor; transferred is distinct from discharged"],
		"transfer_absence": ["transferred", "a displayed obligation passes to the rowed stand-in during absence and returns as rowed; absence alone excuses no disclosure"],
		"conflict_resolve": ["excused", "round 35 cited: hidden information wins only for the undiscovered, disclosure wins for everything known, neither duty silently dropped"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "panel, successor, stand-in, heir or substitute surface per event",
		"reporter": "the disclosure check that decided the event, named in the record",
		"observers": "player, panel listing and any open inspection of the affected subject",
		"label_kind":
			"interim project-chosen non-classic"}
# Obligation across a boundary, preserved exactly.
static func obligation_boundary(variant: String,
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
		"fulfilled_by_boundary": false,
		"excused_or_breached_by_boundary": false,
		"discharged_by_boundary": false,
		"unknown_made_binding": false}
# Full 70.48 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed obligation form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed obligation forms of this surface into another form" % [form, surface],
		"duty_source": SOURCE[surface],
		"obligor_obligee": PARTIES[surface],
		"performance_standard_deadline":
			STANDARD[surface],
		"discharge_fulfilment": DISCHARGE[surface],
		"breach_default": BREACH[surface],
		"excuse_impossibility": EXCUSE[surface],
		"sanction_remedy": SANCTION[surface],
		"delegation_substitution":
			DELEGATION[surface],
		"transfer_inheritance": TRANSFER[surface],
		"conflicting_duties": CONFLICTING[surface],
		"player_simulation_boundary":
			BOUNDARY_PLAYER_SIM[surface],
		"boundary_persistence":
			BOUNDARY_PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "look panel, tile, unit, item, hidden state, forbidden state, inspector and player identities, source, obligor, obligee, standard, deadline, discharge, breach, excuse, sanction, delegation and transfer markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under obligation form %s across boundary %s exactly as rowed: pending disclosure or withholding duty, source, obligor, obligee, standard, deadline and fulfilled/pending/overdue/breached/excused/discharged/transferred/no-obligation state; interim never presented as classic, fulfilled never as discharged, pending never as overdue, breached never as excused, transferred never as discharged, no-obligation never as excused, unknown obligation never as binding; unrowed obligation shows no invented obligor, deadline or sanction" % [surface, form, boundary],
		"verify": "VERIFY-53.21-15-31-obligation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.48 not yet landed"}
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
				for k in ["reason", "duty_source",
						"obligor_obligee",
						"performance_standard_deadline",
						"discharge_fulfilment",
						"breach_default",
						"excuse_impossibility",
						"sanction_remedy",
						"delegation_substitution",
						"transfer_inheritance",
						"conflicting_duties",
						"player_simulation_boundary",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record", "boundary",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 87 or impossible != 12:
		e.append("census 87/12 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "duty_source")[
			"verdict"] != "unrowed" \
			or resolve("look_mode", "bogus")[
			"verdict"] != "unrowed" \
			or resolve("look_mode", "duty_source",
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
	# distinct, plus unknown never binding.
	var cases := {
		"fulfilled": {"shown_accurately": true},
		"pending": {},
		"overdue": {"deadline_passed": true},
		"breached": {"presented_complete": true},
		"excused": {"known_to_fortress": false},
		"discharged": {"discharged": true},
		"transferred": {"transferred": true},
		"no_obligation": {"duty_exists": false},
	}
	for v in cases:
		if disclosure(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := disclosure(
		{"unknown_obligation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_binding"]:
		e.append("unknown binding")
	# Hazards as negative controls: forbidden
	# known content omitted from a complete
	# listing, withheld shown anyway, and empty
	# claimed over undiscovered all breach; the
	# same withholding honestly worded excuses.
	if disclosure({"known_to_fortress": false,
			"shown_accurately": true})["verdict"] \
			!= "breached" \
			or disclosure(
			{"known_to_fortress": false,
			"presented_complete": true})[
			"verdict"] != "breached" \
			or disclosure(
			{"remedy_refresh_passed": true})[
			"verdict"] != "breached":
		e.append("hazard controls")
	# Change events distinct, transfers named.
	var expect := {"create": "pending",
		"fulfil": "fulfilled",
		"deadline_expire": "overdue",
		"breach": "breached", "excuse": "excused",
		"discharge": "discharged",
		"delegate": "pending",
		"substitute": "fulfilled",
		"transfer_death": "transferred",
		"transfer_appointment": "transferred",
		"transfer_absence": "transferred",
		"conflict_resolve": "excused"}
	for ev in expect:
		if obligation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if obligation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "retire",
				"transform", "transfer",
				"mode_transfer"]:
			var ob := obligation_boundary(v, b)
			if ob["variant"] != v \
					or ob["fulfilled_by_boundary"] \
					or ob[
					"excused_or_breached_by_boundary"] \
					or ob["discharged_by_boundary"] \
					or ob["unknown_made_binding"]:
				e.append("boundary " + v + b)
	if obligation_boundary("fulfilled",
			"sideways")["verdict"] != "unrowed" \
			or obligation_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
