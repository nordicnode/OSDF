class_name LookTargetTransitions
extends RefCounted
## Prompt 15.19 sole owner: inspected-target transitions under
## an open look panel. Host Prompt 15 cited, none restated;
## neighbours 19.51 and the 15-family knowledge rows cited, not
## re-audited; selection fate cites 15.10, live refresh cites
## 15.17, action keys cite 15.1, identity cites 15.7. Lifecycle
## template Prompt 70.36 cited (entity/state census, entry
## guards, exit guards, reversible-or-absorbing partition,
## interrupted-transition fate, residue ledger, save/load/mode
## fate, VERIFY ID, interim label), never redefined; registers
## 140.21/444.18 by label only.
## PARTIAL naming VERIFY-41.21-15-19-lifecycle: classic
## transition, guard, reversibility and residue rules unpinned;
## no staged genuine 0.47.05 open-panel death/removal/transform
## capture yet. Interim ruling, project-chosen non-classic,
## consistent with 15.10/15.17: death follows the named corpse
## successor, transformation follows the same identity or its
## named residue, removal, terminal rotting and being carried
## away blank the target row while the panel stays open on the
## tile. Freeze (dead shown live) and panel-close successors
## are impossible rows: the panel refreshes live per tick and
## never keeps stale content, and no stale action ever reaches
## a successor entity, corpse or carried item beyond its row.
const TRANSITIONS := ["death", "removal", "transformation",
	"rotting", "carried_away"]
const SUCCESSORS := ["follow", "freeze", "blank", "close"]
const ACTIONS := ["forbid", "dump", "melt", "hide", "follow",
	"browse"]
const FLAG_ACTIONS := ["forbid", "dump", "melt", "hide"]
# The one rowed panel successor per transition; every other
# successor is impossible with a reason, never inherited.
const ROWED_SUCCESSOR := {
	"death": "follow",
	"removal": "blank",
	"transformation": "follow",
	"rotting": "blank",
	"carried_away": "blank",
}
const SUCCESSOR_WHY := {
	"follow": "follow only the entity or successor its row names",
	"freeze": "freeze would present a dead or departed target as live, contradicting live per-tick refresh (15.17 cited)",
	"blank": "blank only where the row clears the target; a named corpse/residue successor is followed, not blanked",
	"close": "selection closes (15.10 cited), the tile panel does not; closing the panel on a target transition is not rowed",
}
# Action eligibility from the post-transition panel, per
# transition. Flags are item actions, follow is a live-creature
# action (15.1 cited); browse is panel navigation over the
# surviving rows and never acts on the transitioned target.
const ELIGIBILITY := {
	"death": {"forbid": "eligible_on_named_corpse", "dump": "eligible_on_named_corpse", "melt": "eligible_on_named_corpse", "hide": "eligible_on_named_corpse", "follow": "refused_dead_not_live", "browse": "eligible"},
	"removal": {"forbid": "refused_target_gone", "dump": "refused_target_gone", "melt": "refused_target_gone", "hide": "refused_target_gone", "follow": "refused_target_gone", "browse": "eligible"},
	"transformation": {"forbid": "successor_kind_gated", "dump": "successor_kind_gated", "melt": "successor_kind_gated", "hide": "successor_kind_gated", "follow": "successor_kind_gated", "browse": "eligible"},
	"rotting": {"forbid": "refused_rotted_away", "dump": "refused_rotted_away", "melt": "refused_rotted_away", "hide": "refused_rotted_away", "follow": "refused_rotted_away", "browse": "eligible"},
	"carried_away": {"forbid": "refused_stale_never_reaches_carried_item", "dump": "refused_stale_never_reaches_carried_item", "melt": "refused_stale_never_reaches_carried_item", "hide": "refused_stale_never_reaches_carried_item", "follow": "refused_stale_never_reaches_carried_item", "browse": "eligible"},
}
const RESIDUE := {
	"death": "corpse row only, named successor; no live-creature residue, no stale wound/state lines presented as current",
	"removal": "no residue, stated in words: target row blanked, nothing stale retained",
	"transformation": "same-identity or named-residue row only (15.10 cited); predecessor form lines cleared, never shown beside successor as current",
	"rotting": "no residue at terminal rot, stated in words; pre-terminal rot stages follow the same item live and are not this transition",
	"carried_away": "no residue, stated in words: row blanked at the tile, panel does not track the carrier or the carried item",
}
const REVERSIBILITY := {
	"death": "absorbing: no reversal route, stated in words; a corpse never reverts to the live target under the panel",
	"removal": "absorbing for this panel: no reversal route; re-targeting requires the printed player action on a present entity",
	"transformation": "reversible only through a printed reverse transformation, which is a new transition row; no silent revert",
	"rotting": "absorbing: no reversal route, stated in words; rotted-away residue is never restored by retry",
	"carried_away": "reversible only by the item returning to the tile and the player re-targeting it; never automatic on re-entry",
}
const HAZARDS := [
	{"hazard": "a stale panel acting on a successor entity", "ruling": "repaired interim project-chosen non-classic: stale actions are refused and never retargeted; only the named corpse/residue successor row grants reach, and only to that successor; VERIFY-41.21-15-19-lifecycle"},
	{"hazard": "a dead target shown as live", "ruling": "repaired interim project-chosen non-classic: death follows the named corpse row in the same tick-boundary refresh, freeze successor impossible, follow action refused; VERIFY-41.21-15-19-lifecycle"},
	{"hazard": "panel successor differing by transition contrary to rows", "ruling": "repaired interim project-chosen non-classic: one rowed successor per transition, identical whichever surface noticed it first; VERIFY-41.21-15-19-lifecycle"},
]
static func resolve(transition: String, successor: String,
		action: String) -> Dictionary:
	if not TRANSITIONS.has(transition) \
			or not SUCCESSORS.has(successor) \
			or not ACTIONS.has(action):
		return {"verdict": "unrowed"}
	if ROWED_SUCCESSOR[transition] != successor:
		return {"verdict": "impossible",
			"reason": "%s under %s is impossible: %s" % [
				successor, transition, SUCCESSOR_WHY[successor]],
			"verify": "VERIFY-41.21-15-19-lifecycle",
			"interim_label": "interim project-chosen non-classic"}
	return {"verdict": "rowed",
		"entity_state_census": "open look panel target under %s; host Prompt 15 cited, none restated; 19.51 and 15-family knowledge rows cited" % transition,
		"entry_guards": "target transition %s observed at the tick boundary (15.17 cited); identity by 15.7 key plus generation, reused slot is a different entity" % transition,
		"exit_guards": "panel reaches exactly the rowed successor %s in one presentation step; no observable half-transition state" % successor,
		"reversible_absorbing": REVERSIBILITY[transition],
		"interrupted_transition_fate": "closing, saving or switching mode mid-transition strands the panel in its rowed successor state; on return it neither revives the target, refreshes frozen content (none is kept) nor restores withdrawn eligibility; retrying the transition is a no-op and duplicates no residue",
		"residue_ledger": RESIDUE[transition],
		"save_load_mode_fate": "save, load and mode transfer preserve panel and residue states as they stand, without reviving the target or restoring action eligibility the rows withdrew",
		"target_transition": transition,
		"panel_successor": successor,
		"stale_content_residue": "none beyond the residue ledger, stated in words: no stale line is kept, marked or unmarked, and the panel never refreshes silently while presenting as frozen because freeze is impossible",
		"action_eligibility": ELIGIBILITY[transition][action],
		"retarget_rule": "re-targeting requires the printed player action (browse to a present row); a new entity entering the tile, a reused slot, or a carrier passing never retargets the panel",
		"feedback_surface": "panel shows what happened to the target, whether it followed the named successor or blanked, what residue remains, and which actions are still eligible; interim never presented as classic",
		"verify": "VERIFY-41.21-15-19-lifecycle",
		"interim_label": "interim project-chosen non-classic"}
# Panel state: {target_id, target_kind, state} where state is
# "live", "corpse", "transformed", "residue" or "blank".
# noticed_by is accepted and provably ignored: the same
# transition never yields different successors by surface.
static func apply_transition(panel: Dictionary,
		transition: String, successor_id: int,
		successor_kind: String, _noticed_by: String) -> Dictionary:
	if not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	if String(panel.get("state", "")) == "blank":
		# Idempotent retry / already-blanked: no residue duplicated.
		return {"verdict": "already_blank_noop",
			"panel": panel.duplicate(), "residue_count": 0}
	var out := panel.duplicate()
	match transition:
		"death":
			out = {"target_id": successor_id,
				"target_kind": "item", "state": "corpse"}
		"transformation":
			out = {"target_id": successor_id,
				"target_kind": successor_kind,
				"state": "transformed" if successor_kind == "creature" else "residue"}
		_:  # removal, rotting, carried_away blank the row
			out = {"target_id": -1, "target_kind": "",
				"state": "blank"}
	return {"verdict": "rowed",
		"panel_successor": ROWED_SUCCESSOR[transition],
		"panel": out,
		"residue_count": 1 if out["state"] in ["corpse", "residue"] else 0,
		"stale_content": ""}
# An action from the panel acts only on the exact rowed target
# identity and kind; a blank panel, a successor entity in the
# tile, or a kind mismatch is refused, never retargeted.
static func act(panel: Dictionary, action: String,
		present_id: int) -> Dictionary:
	if action == "browse":
		return {"verdict": "eligible", "target_id": -1}
	if not ACTIONS.has(action):
		return {"verdict": "unrowed"}
	if String(panel.get("state", "")) == "blank" \
			or int(panel.get("target_id", -1)) != present_id:
		return {"verdict": "refused_stale_not_retargeted",
			"target_id": -1,
			"notice": "That is no longer here."}
	if FLAG_ACTIONS.has(action) \
			and String(panel.get("target_kind", "")) != "item":
		return {"verdict": "refused_kind", "target_id": -1}
	if action == "follow" and not (
			String(panel.get("target_kind", "")) == "creature"
			and String(panel.get("state", "")) in ["live", "transformed"]):
		return {"verdict": "refused_not_live_creature",
			"target_id": -1}
	return {"verdict": "acted", "target_id": present_id}
static func interrupt(panel: Dictionary, kind: String) -> Dictionary:
	# Close / save / mode-switch mid-transition: state as rowed.
	if not ["close", "save", "mode_switch"].has(kind):
		return {"verdict": "unrowed"}
	return {"verdict": "preserved_as_rowed",
		"panel": panel.duplicate(),
		"revives_target": false, "restores_eligibility": false}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for t in TRANSITIONS:
		for s in SUCCESSORS:
			for a in ACTIONS:
				var r := resolve(t, s, a)
				if s == ROWED_SUCCESSOR[t]:
					if r["verdict"] != "rowed":
						e.append("rowed " + t + s + a); continue
					rowed += 1
					for k in ["entity_state_census", "entry_guards",
							"exit_guards", "reversible_absorbing",
							"interrupted_transition_fate",
							"residue_ledger", "save_load_mode_fate",
							"target_transition", "panel_successor",
							"stale_content_residue",
							"action_eligibility", "retarget_rule",
							"feedback_surface", "verify",
							"interim_label"]:
						if String(r.get(k, "")).is_empty():
							e.append("tuple " + k)
				else:
					if r["verdict"] != "impossible":
						e.append("impossible " + t + s + a); continue
					impossible += 1
					if String(r.get("reason", "")).is_empty():
						e.append("reason " + t + s)
	if rowed != 30 or impossible != 90:
		e.append("census 30/90 got %d/%d" % [rowed, impossible])
	if resolve("bogus", "follow", "browse")["verdict"] != "unrowed":
		e.append("unrowed transition")
	if resolve("death", "bogus", "browse")["verdict"] != "unrowed":
		e.append("unrowed successor")
	if resolve("death", "follow", "bogus")["verdict"] != "unrowed":
		e.append("unrowed action")
	# Behaviour: death follows corpse, never live; follow refused,
	# flags reach the named corpse only.
	var live := {"target_id": 7, "target_kind": "creature",
		"state": "live"}
	var d: Dictionary = apply_transition(live, "death", 8, "item", "panel")
	if d["panel"]["state"] != "corpse" \
			or d["panel_successor"] != "follow":
		e.append("death successor")
	if act(d["panel"], "follow", 8)["verdict"] == "acted":
		e.append("follow dead")
	if act(d["panel"], "forbid", 8)["verdict"] != "acted":
		e.append("flag corpse")
	if act(d["panel"], "forbid", 9)["verdict"] == "acted":
		e.append("stale action hit successor entity")
	# Removal / rotting / carried-away blank; stale actions
	# refused even when a replacement occupies the tile, and a
	# carried item is never reached through the stale panel.
	for t in ["removal", "rotting", "carried_away"]:
		var b: Dictionary = apply_transition(live, t, 7, "creature", "map")
		if b["panel"]["state"] != "blank" \
				or b["panel_successor"] != "blank" \
				or b["stale_content"] != "":
			e.append("blank " + t)
		if act(b["panel"], "forbid", 7)["verdict"] == "acted":
			e.append("stale acted " + t)
		if act(b["panel"], "browse", 7)["verdict"] != "eligible":
			e.append("browse " + t)
		# Retry duplicates no residue and restores nothing.
		var again: Dictionary = apply_transition(b["panel"], t, 7,
			"creature", "panel")
		if again["verdict"] != "already_blank_noop" \
				or again["residue_count"] != 0:
			e.append("retry " + t)
	# Transformation follows same identity / named residue;
	# eligibility is successor-kind gated, never predecessor.
	var tc: Dictionary = apply_transition(live, "transformation", 7,
		"creature", "panel")
	if tc["panel"]["state"] != "transformed" \
			or act(tc["panel"], "follow", 7)["verdict"] != "acted" \
			or act(tc["panel"], "forbid", 7)["verdict"] == "acted":
		e.append("transform creature")
	var ti: Dictionary = apply_transition(live, "transformation", 11,
		"item", "panel")
	if ti["panel"]["state"] != "residue" \
			or act(ti["panel"], "forbid", 11)["verdict"] != "acted" \
			or act(ti["panel"], "follow", 11)["verdict"] == "acted":
		e.append("transform residue")
	# Same transition, different noticing surface: identical.
	for t in TRANSITIONS:
		var a1: Dictionary = apply_transition(live, t, 8, "item", "panel")
		var a2: Dictionary = apply_transition(live, t, 8, "item", "map")
		var a3: Dictionary = apply_transition(live, t, 8, "item", "report")
		if str(a1) != str(a2) or str(a1) != str(a3):
			e.append("surface differs " + t)
	# Interruptions preserve the rowed state, revive nothing.
	for kind in ["close", "save", "mode_switch"]:
		var i: Dictionary = interrupt(d["panel"], kind)
		if str(i["panel"]) != str(d["panel"]) \
				or i["revives_target"] or i["restores_eligibility"]:
			e.append("interrupt " + kind)
	if HAZARDS.size() != 3:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
