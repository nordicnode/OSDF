class_name LookPanelAuthorityForms
extends RefCounted
## Prompt 15.30 sole owner: look-panel authority
## forms. Host Prompt 15.29 cited, none restated.
## Authority template Prompt 70.47 (a-N36) cited
## (authority site and act owner, holder kinds
## and source: player, office, ownership,
## delegation, simulation; office, mandate,
## burrow, forbidding and ownership owners cited,
## never restated; scope and duration,
## grant/delegation/revocation acts and actors,
## contested-control resolution with round 35
## cited for which rule wins, override and
## refusal handling and reporters, transfer on
## death/appointment/absence and observers with
## round 47 cited for mid-act revocation
## recovery, player-versus-simulation boundary,
## forbidden/allowed toggles as authority acts,
## persistence across save/load/retire/transform/
## transfer/mode-transfer, unknown/unmapped
## holder representation, VERIFY per row), never
## redefined; registers 140.32/444.29 by label
## only. Built before 70.47 lands, rows are
## interim and report PARTIAL naming 70.47.
## PARTIAL naming VERIFY-52.21-15-30-authority:
## no staged genuine 0.47.05 observation pins
## which panel actions are authority acts, who
## may perform them on whose property, whether
## inspection itself is ever refused, or how
## panel authority differs from the same act
## issued elsewhere, and no remembered classic
## behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## inspection is not an authority act and is
## never refused on authority grounds, and it
## grants no authority over what is inspected;
## forbid, claim, dump, melt and assign from the
## panel are authority acts carrying the same
## holder, source, scope, duration and
## revocation rows as the same act issued
## elsewhere, the panel granting no extra power;
## the player holds fortress authority over
## fortress and unowned property, may forbid or
## claim a fortress dwarf's personal property,
## but dump, melt or assign of personal
## property needs the owner's consent, a
## delegation covering it, or a recorded
## override; another civilisation's or a
## visitor's property is no-authority from the
## panel unless its owner granted or delegated
## that act; a delegate acts only inside the
## granted scope and duration, revoked and
## expired delegations stop acting (a mid-act
## revocation lets a committed act stand and
## stops an uncommitted one, round 47 cited);
## contested control freezes the act with the
## prior state standing until the round 35
## resolution names a winner; an override is a
## recorded act by a higher holder, distinct
## from a refusal; transfer on death,
## appointment or absence moves office authority
## to the successor with scope and duration
## preserved, while a personal delegation lapses
## unless re-granted; forbidden/allowed toggles
## are authority acts, not display state; an
## unknown or unmapped holder is never
## authorised; holder, source, scope, duration
## and grant/contest/refusal/transfer state
## persist exactly across save, load, retire,
## transform, transfer and mode transfer.
## Granted, delegated, revoked, contested,
## overridden, refused, expired and no-authority
## stay distinct, never merged.
const SURFACES := ["look_mode",
	"tile_contents_listing",
	"unit_item_inspection"]
const FORMS := ["holder_source_scope",
	"grant_delegation_revocation",
	"contested_control", "override_refusal",
	"transfer_death_appointment_absence",
	"player_simulation_boundary",
	"forbidden_allowed_toggles"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
const ACTIONS := ["inspect", "forbid", "claim",
	"dump", "melt", "assign"]
const VARIANTS := ["granted", "delegated",
	"revoked", "contested", "overridden",
	"refused", "expired", "no_authority"]
# Rowed crossings; every other crossing is
# impossible because it would collapse a
# distinction the census exists to keep (look
# mode has no selected entry, so no toggle,
# contest, delegation or transfer act can be
# exercised there; grant/delegation acts are
# issued from the listing surface that names
# the property, inspection follows the result
# and grants nothing by looking).
const ROWED := {
	"look_mode": ["holder_source_scope",
		"override_refusal",
		"player_simulation_boundary"],
	"tile_contents_listing": [
		"holder_source_scope",
		"grant_delegation_revocation",
		"contested_control", "override_refusal",
		"transfer_death_appointment_absence",
		"player_simulation_boundary",
		"forbidden_allowed_toggles"],
	"unit_item_inspection": [
		"holder_source_scope",
		"contested_control", "override_refusal",
		"transfer_death_appointment_absence",
		"player_simulation_boundary",
		"forbidden_allowed_toggles"],
}
const HOLDER := {
	"look_mode": "authority holder/source/scope: the player is the fortress authority holder by player source, scope the fortress and its unowned property for the whole session of play; offices hold only the authority their office grants (office owner cited, never restated), ownership holds over the owned property, a delegate holds only the delegated scope and duration, and the simulation holds no panel authority at all; no holder is recorded for a tile with nothing selected, stated in words",
	"tile_contents_listing": "authority holder/source/scope for listed entries: each entry names its owner and the holder who may act on it from the panel, player over fortress and unowned property, the owning dwarf over personal property, another civilisation or visitor over theirs; forbid and claim on personal property sit inside fortress scope, dump, melt and assign of personal property sit outside it without consent, delegation or override",
	"unit_item_inspection": "authority holder/source/scope at inspection: inspecting a unit or item names its owner and holder but changes neither; the inspector's authority after inspection is exactly what it was before, inspection granting no authority over what is inspected unless a row grants it, and no row here grants it",
}
const GRANT := {
	"look_mode": "no grant/delegation/revocation row, stated in words: look mode selects a tile and names no property, so no authority can be granted, delegated or revoked there; a grant invented in look mode would attach to whatever the cursor later touched",
	"tile_contents_listing": "grant/delegation/revocation: a holder may grant or delegate a named act (forbid, claim, dump, melt, assign) over named property to a named delegate for a stated scope and duration, and may revoke it; grant and delegation are distinct (a grant creates authority, a delegation lends the holder's), revocation and expiry are distinct (revoked is withdrawn by an act, expired runs out), and a revoked or expired delegation stops acting at the next act check, citing round 47 for mid-act revocation recovery",
	"unit_item_inspection": "no grant/delegation/revocation row, stated in words: inspection follows the authority the listing already rowed and grants, delegates and revokes nothing; an inspection that delegated by looking would be the inspection-grants-control hazard in another form",
}
const CONTESTED := {
	"look_mode": "no contested-control row, stated in words: with no entry selected there is no act to contest; a contest is rowed where the act is exercised, in the listing and at inspection",
	"tile_contents_listing": "contested control: when two holders claim the same act over the same listed entry, the act is contested, the prior state stands, and neither holder acts until the round 35 resolution names which rule wins; contested is distinct from overridden (a winner imposed by a higher holder) and from refused (one holder denied)",
	"unit_item_inspection": "contested control at inspection: an inspected entry under contested control shows both claimants and the frozen state; inspection itself is not contested and proceeds, but no authority act on the entry proceeds from the inspection surface while the contest stands",
}
const OVERRIDE := {
	"look_mode": "override/refusal handling: inspection from look mode is never refused on authority grounds and by nobody; refusal in look mode is a reachability matter owned by the host, not an authority refusal, and no override is needed or rowed to look at a tile",
	"tile_contents_listing": "override/refusal handling: an act outside the actor's scope or over another's property is refused with the refusing rule and reporter named, the entry unchanged; a higher holder may override, a recorded act naming the overrider, the holder overridden and the scope, distinct from a refusal and from a contest; refused is distinct from no-authority (a holder denied a specific act versus no holder at all)",
	"unit_item_inspection": "override/refusal handling at inspection: authority acts on an inspected entry are refused or overridden exactly as from the listing, same holder, scope and reporter rows; inspection never converts a refusal into permission, and an override exercised at inspection is recorded the same as anywhere else",
}
const TRANSFER := {
	"look_mode": "no transfer row, stated in words: look mode holds no authority over any entry, so nothing transfers there on death, appointment or absence; transfer is rowed on the surfaces that name the property",
	"tile_contents_listing": "transfer on death/appointment/absence: office authority over listed property passes to the successor office holder with scope and duration preserved, observers are the panel listing and any open inspection; a personal delegation does not silently carry to the successor and lapses unless re-granted, and ownership authority passes with the property, never to the panel",
	"unit_item_inspection": "transfer on death/appointment/absence at inspection: an open inspection of an entry whose holder dies, is replaced or is absent keeps showing the entry, with the successor holder named once transfer lands; the inspection confers no claim on the transferred authority and is invalidated only if the entry itself leaves the panel's reach",
}
const BOUNDARY_PLAYER_SIM := {
	"look_mode": "player-versus-simulation boundary: the player inspects and directs, the simulation executes; no simulated dwarf, office or visitor exercises panel authority, and a simulation act that looks like forbidding or claiming is its own owner-rowed behaviour, never a panel act",
	"tile_contents_listing": "player-versus-simulation boundary in the listing: forbid, claim, dump, melt and assign from the panel are player authority acts recorded against the player or a delegate the player named; the simulation obeying or refusing to haul a forbidden item is execution, not a second authority decision",
	"unit_item_inspection": "player-versus-simulation boundary at inspection: the player reads the inspected unit or item, the simulation does not inspect back and gains no authority from being inspected; what inspection shows is governed by disclosure rows elsewhere, not by authority",
}
const TOGGLES := {
	"look_mode": "no forbidden/allowed-toggle row, stated in words: with no entry selected there is nothing to forbid or claim; a toggle rowed in look mode would forbid whatever the cursor happened to rest on",
	"tile_contents_listing": "forbidden/allowed toggles as authority acts: forbid and claim flip the entry's forbidden state only for a holder inside scope over that entry, each toggle recorded with actor, holder, source and prior state; a toggle by a delegate inside scope is delegated, by the player over fortress property granted, over another's property refused or no-authority, never a mere display change",
	"unit_item_inspection": "forbidden/allowed toggles at inspection: forbid or claim from the inspection surface carries the identical holder, scope and revocation rows as from the listing or anywhere else; the panel route grants no extra power and records no different act",
}
const BOUNDARY_PERSISTENCE := {
	"look_mode": "holder, source and scope persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the recomputation point prints; a boundary never grants, delegates, revokes or expires authority by itself",
	"tile_contents_listing": "holder, source, scope, duration, delegation, contest, refusal and transfer state for every listed entry persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a reopened listing shows the same authority state, never re-derived from listing order",
	"unit_item_inspection": "the inspected entry's holder, contest and refusal state persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; no boundary makes a refused act permitted or an unknown holder authorised",
}
const UNKNOWN := {
	"look_mode": "unknown or unmapped holder is printed unknown and is never authorised; a tile whose contents have no recorded owner grants the panel no authority over them beyond inspection",
	"tile_contents_listing": "an entry with an unknown or unmapped owner or holder lists with holder unknown, authority acts on it are no-authority until a holder is rowed, and it is never presented as fortress property by default",
	"unit_item_inspection": "inspection of an entry with an unknown holder shows holder unknown in words; unknown is distinct from refused and from no-authority-by-rule, and inspection never fills the holder in by resemblance",
}
const AUDIT := {
	"look_mode": "audit record: authority state is decided by the holder/scope check when an act is attempted, before the act it gates; the record that survives is holder, source, scope and the check outcome, so a disputed act can be audited rather than reconstructed from its result",
	"tile_contents_listing": "audit record: the listing's authority check runs per entry at refresh and again when a toggle or act is attempted, before any state flips; the record that survives is actor, holder, source, scope, duration, prior state and outcome per act",
	"unit_item_inspection": "audit record: an act attempted from inspection runs the same check at attempt time, before it executes; the record that survives names the inspection surface, actor, holder and outcome, identical in form to a listing act",
}
const HAZARDS := [
	{"hazard": "panel actions exercised on another's property with no authority row", "ruling": "repaired interim project-chosen non-classic: another civilisation's or a visitor's property is no-authority from the panel without its owner's grant or delegation, and personal property dump, melt and assign need consent, delegation or a recorded override; VERIFY-52.21-15-30-authority"},
	{"hazard": "inspection silently granting control", "ruling": "repaired interim project-chosen non-classic: inspection is not an authority act, is never refused on authority grounds, and grants no authority over what is inspected; authority after inspection equals authority before; VERIFY-52.21-15-30-authority"},
	{"hazard": "the same act ruled differently from the panel than elsewhere", "ruling": "repaired interim project-chosen non-classic: a panel action carries the same holder, source, scope, duration and revocation rows as its non-panel form, the panel route granting no extra power and recording no different act; VERIFY-52.21-15-30-authority"},
]
# One panel action attempt. Context fields:
# actor_kind player/office/delegate/simulation/
# unknown, target_owner fortress/unowned/
# personal/other_civilisation/visitor/unknown,
# authority_state granted/delegated/revoked/
# expired/contested/refused/no_authority/
# unknown, scope_covers, owner_consent,
# override, via_panel. The verdict never
# depends on via_panel.
static func panel_action(action: String,
		ctx: Dictionary = {}) -> Dictionary:
	if not ACTIONS.has(action):
		return {"verdict": "unrowed"}
	var actor := String(ctx.get("actor_kind",
		"player"))
	var owner := String(ctx.get("target_owner",
		"fortress"))
	var state := String(ctx.get(
		"authority_state", "granted"))
	var scope_covers := bool(ctx.get(
		"scope_covers", true))
	var consent := bool(ctx.get("owner_consent",
		false))
	var is_override := bool(ctx.get("override",
		false))
	var base := {"action": action,
		"authority_act": action != "inspect",
		"actor_kind": actor,
		"target_owner": owner,
		"via_panel": bool(ctx.get("via_panel",
			true)),
		"same_as_elsewhere": true,
		"inspection_grants_authority": false,
		"unknown_holder": actor == "unknown" \
			or owner == "unknown" \
			or state == "unknown",
		"label_kind":
			"interim project-chosen non-classic"}
	if action == "inspect":
		if actor == "unknown" \
				or actor == "simulation":
			base["verdict"] = "no_authority"
			base["allowed"] = false
			base["reason"] = "no panel inspection authority is rowed for an unknown or simulation actor; unknown holder is never authorised"
			return base
		base["verdict"] = "granted"
		base["allowed"] = true
		base["reason"] = "inspection is not an authority act and is never refused on authority grounds; it grants no authority over what is inspected"
		return base
	if state in ["revoked", "expired",
			"contested", "refused",
			"no_authority"]:
		base["verdict"] = state
		base["allowed"] = false
		base["reason"] = {
			"revoked": "delegation revoked by its holder; a revoked delegation stops acting, distinct from expired",
			"expired": "delegation duration ran out; an expired delegation stops acting, distinct from revoked",
			"contested": "two holders claim this act; prior state stands until the round 35 resolution names a winner, distinct from overridden and refused",
			"refused": "a holder was denied this specific act, reporter named; distinct from no-authority",
			"no_authority": "no holder row covers this actor and act; distinct from a refusal",
		}[state]
		return base
	if bool(base["unknown_holder"]):
		base["verdict"] = "no_authority"
		base["allowed"] = false
		base["reason"] = "unknown or unmapped holder is never authorised and never presented as fortress authority"
		return base
	if not scope_covers:
		base["verdict"] = "refused"
		base["allowed"] = false
		base["reason"] = "act outside the granted scope or duration; refused with the scope rule as reporter, entry unchanged"
		return base
	if owner in ["other_civilisation",
			"visitor"] and not consent:
		base["verdict"] = "no_authority"
		base["allowed"] = false
		base["reason"] = "another's property: no panel authority without its owner's grant or delegation, however the act is reached"
		return base
	if owner == "personal" and action in [
			"dump", "melt", "assign"] \
			and not consent and not is_override:
		base["verdict"] = "refused"
		base["allowed"] = false
		base["reason"] = "personal property: dump, melt and assign need the owner's consent, a covering delegation or a recorded override; forbid and claim sit inside fortress scope"
		return base
	if is_override:
		base["verdict"] = "overridden"
		base["allowed"] = true
		base["reason"] = "recorded override by a higher holder naming overrider, holder overridden and scope; distinct from refused and contested"
		return base
	base["verdict"] = "delegated" \
		if state == "delegated" \
		or actor == "delegate" else "granted"
	base["allowed"] = true
	base["reason"] = "holder inside scope and duration over this property; the same rows as the same act issued elsewhere, the panel granting no extra power"
	return base
# Authority change events, each distinct.
static func authority_event(event: String) \
		-> Dictionary:
	var rows := {
		"grant": ["granted", "a holder creates authority for a named act over named property with stated scope and duration; distinct from delegation, which lends existing authority"],
		"delegate": ["delegated", "a holder lends their authority inside a stated scope and duration; the delegate acts as delegate, never as holder"],
		"revoke": ["revoked", "the granting holder withdraws a delegation by an act; it stops acting at the next act check, distinct from expiry"],
		"mid_act_revoke": ["revoked", "round 47 cited: a revocation landing mid-act lets a committed act stand and stops an uncommitted one; recovery never replays the act under the revoked delegation"],
		"expire": ["expired", "duration runs out with no act by anyone; the delegation stops acting, distinct from revoked"],
		"contest": ["contested", "a second holder claims the same act; prior state stands and neither acts until the round 35 resolution names which rule wins"],
		"override": ["overridden", "a higher holder imposes an outcome by a recorded act; distinct from contested, where no winner is yet named, and from refused"],
		"refuse": ["refused", "a specific act by a holder is denied with the refusing rule and reporter named; distinct from no-authority, where no holder row exists"],
		"transfer_death": ["transferred", "office authority passes to the successor on the holder's death, scope and duration preserved; personal delegations lapse unless re-granted"],
		"transfer_appointment": ["transferred", "office authority passes to the newly appointed holder, scope and duration preserved; personal delegations lapse unless re-granted"],
		"transfer_absence": ["transferred", "authority passes to the rowed stand-in during absence and returns as rowed; absence alone grants the panel nothing"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "named holder, grantor, revoker, contestant, overrider or successor per event",
		"reporter": "the authority check that decided the event, named in the record",
		"observers": "panel listing and any open inspection of the affected entry",
		"label_kind":
			"interim project-chosen non-classic"}
# Authority across a boundary, preserved exactly.
static func authority_boundary(variant: String,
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
		"granted_by_boundary": false,
		"revoked_or_expired_by_boundary": false,
		"contest_resolved_by_boundary": false,
		"unknown_made_authorised": false}
# Full 70.47 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed authority form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed authority forms of this surface into another form" % [form, surface],
		"holder_source_scope": HOLDER[surface],
		"grant_delegation_revocation":
			GRANT[surface],
		"contested_control": CONTESTED[surface],
		"override_refusal": OVERRIDE[surface],
		"transfer_death_appointment_absence":
			TRANSFER[surface],
		"player_simulation_boundary":
			BOUNDARY_PLAYER_SIM[surface],
		"forbidden_allowed_toggles":
			TOGGLES[surface],
		"boundary_persistence":
			BOUNDARY_PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "look panel, tile contents, unit, item, owner, forbid or claim act, dump or melt act and inspecting player identities, holder, source, scope, duration, delegation, contest, refusal, override and transfer markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under authority form %s across boundary %s exactly as rowed: holder, source, scope and duration, grant/delegation/revocation state, contested-control outcome, override/refusal handling and transfer state; interim never presented as classic, granted never as delegated, revoked never as expired, contested never as overridden, refused never as no-authority, overridden never as refused, unknown holder never as authorised; unrowed authority shows no invented holder, grant or transfer" % [surface, form, boundary],
		"verify": "VERIFY-52.21-15-30-authority",
		"interim_label": "interim project-chosen non-classic; Prompt 70.47 not yet landed"}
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
				for k in ["reason",
						"holder_source_scope",
						"grant_delegation_revocation",
						"contested_control",
						"override_refusal",
						"transfer_death_appointment_absence",
						"player_simulation_boundary",
						"forbidden_allowed_toggles",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record", "boundary",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 48 or impossible != 15:
		e.append("census 48/15 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "holder_source_scope")[
			"verdict"] != "unrowed" \
			or resolve("look_mode", "bogus")[
			"verdict"] != "unrowed" \
			or resolve("look_mode",
			"holder_source_scope",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# Inspection: never refused on authority
	# grounds, grants no control, even over
	# another's property or under contest.
	var insp := panel_action("inspect",
		{"target_owner": "other_civilisation",
		"authority_state": "contested"})
	if not insp["allowed"] \
			or insp["authority_act"] \
			or insp["inspection_grants_authority"]:
		e.append("inspection")
	if panel_action("inspect",
			{"actor_kind": "unknown"})["verdict"] \
			!= "no_authority":
		e.append("unknown inspection")
	# Granted over fortress property, panel and
	# elsewhere identical.
	var g_panel := panel_action("forbid", {})
	var g_else := panel_action("forbid",
		{"via_panel": false})
	if g_panel["verdict"] != "granted" \
			or not g_panel["allowed"] \
			or g_panel["verdict"] \
			!= g_else["verdict"] \
			or not g_panel["same_as_elsewhere"]:
		e.append("granted same elsewhere")
	# Delegated inside scope; out of scope refused.
	if panel_action("claim",
			{"actor_kind": "delegate",
			"authority_state": "delegated"})[
			"verdict"] != "delegated":
		e.append("delegated")
	if panel_action("claim",
			{"actor_kind": "delegate",
			"authority_state": "delegated",
			"scope_covers": false})["verdict"] \
			!= "refused":
		e.append("out of scope")
	# Revoked, expired, contested, refused and
	# no-authority stay distinct and all block.
	for st in ["revoked", "expired", "contested",
			"refused", "no_authority"]:
		var r := panel_action("dump",
			{"authority_state": st})
		if r["verdict"] != st or r["allowed"]:
			e.append("state " + st)
	# Another's property: no-authority without
	# consent, delegated with it.
	if panel_action("forbid",
			{"target_owner": "visitor"})[
			"verdict"] != "no_authority" \
			or panel_action("melt",
			{"target_owner":
			"other_civilisation"})["allowed"]:
		e.append("another property")
	if panel_action("forbid",
			{"target_owner": "visitor",
			"owner_consent": true,
			"actor_kind": "delegate",
			"authority_state": "delegated"})[
			"verdict"] != "delegated":
		e.append("consented delegation")
	# Personal property: forbid inside fortress
	# scope, dump refused without consent,
	# overridden with a recorded override.
	if panel_action("forbid",
			{"target_owner": "personal"})[
			"verdict"] != "granted" \
			or panel_action("dump",
			{"target_owner": "personal"})[
			"verdict"] != "refused" \
			or panel_action("dump",
			{"target_owner": "personal",
			"override": true})["verdict"] \
			!= "overridden":
		e.append("personal property")
	# Unknown holder never authorised.
	if panel_action("claim",
			{"target_owner": "unknown"})[
			"verdict"] != "no_authority" \
			or not panel_action("claim",
			{"target_owner": "unknown"})[
			"unknown_holder"]:
		e.append("unknown holder")
	if panel_action("bogus")["verdict"] \
			!= "unrowed":
		e.append("unrowed action")
	# Change events distinct, transfers named.
	var expect := {"grant": "granted",
		"delegate": "delegated",
		"revoke": "revoked",
		"mid_act_revoke": "revoked",
		"expire": "expired",
		"contest": "contested",
		"override": "overridden",
		"refuse": "refused",
		"transfer_death": "transferred",
		"transfer_appointment": "transferred",
		"transfer_absence": "transferred"}
	for ev in expect:
		if authority_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if authority_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "retire",
				"transform", "transfer",
				"mode_transfer"]:
			var ab := authority_boundary(v, b)
			if ab["variant"] != v \
					or ab["granted_by_boundary"] \
					or ab[
					"revoked_or_expired_by_boundary"] \
					or ab[
					"contest_resolved_by_boundary"] \
					or ab[
					"unknown_made_authorised"]:
				e.append("boundary " + v + b)
	if authority_boundary("granted",
			"sideways")["verdict"] != "unrowed" \
			or authority_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 3:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
