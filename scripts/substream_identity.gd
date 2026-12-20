class_name SubstreamIdentity
extends RefCounted
## Prompt 14.44 sole owner: interim
## per-entity RNG substream identity
## through merge, split, transformation
## and copying. Cites host 14.5 stream
## ownership, 14.21 derivation, 14.20
## determinism gate, 70.29 identity
## template, registers 140.17/444.14 by
## label; none restated. No live
## consumers rewired, no screen changed.
## Genuine evidence first: classic
## topology is one current MT buffer
## from a stack of at most 10 seeded
## buffers (MT_BUFFER_NUM, g_src facts
## already pinned in df_random.gd),
## overflow clamping onto buffer 9 with
## a Random Buffer Overload errorlog
## entry, virtual depth unwinding on
## pop, plus one global basic_random
## LCG modulo 2^30. No kind is
## evidenced to carry a live per-entity
## stream in classic. Zero substream,
## per-entity or stream-inheritance
## tokens in genuine interface, d_init,
## init and announcements text (grep
## verified). Unevidenced: classic heir
## or successor stream fate per
## transition, fork correlation,
## resurrection stream source, cull
## renumbering. Interim rows candidate,
## project-chosen, non-classic, PARTIAL
## naming VERIFY-213-01-F18-14-44-identity,
## spec VERIFY-37.21-identity, deadline
## before consumers rely on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-213-01-F18-14-44-identity"
const SPEC_VERIFY := "VERIFY-37.21-identity"
const BUFFER_NUM := 10
const MAX_BUFFER_INDEX := 9
const BASIC_MOD := 1073741824
const GENUINE := {"one_current_buffer_evidenced": true, "buffer_stack_10_evidenced": true, "overflow_clamp_9_evidenced": true, "overload_errorlog_evidenced": true, "basic_random_lcg_evidenced": true, "per_entity_stream_evidenced": false, "heir_fate_evidenced": false, "fork_correlation_evidenced": false, "resurrection_source_evidenced": false, "cull_renumber_evidenced": false}
const TRANSITIONS := ["merge", "split", "transformation", "copy_save_fork", "death_ghosthood", "resurrection", "cull_promote"]
const KINDS := ["unit", "item_stack", "army", "population"]
const FORMS := ["identity_census", "identity_tuple", "heir_rule", "continuity", "stale_reference", "correlation_guarantee", "hazard_labelling", "feedback_surface", "unevidenced_labelling"]
## Heir rule only where a successor
## exists; correlation guarantee only
## where two live streams could collide
## (merge, split, copy fork); stale
## reference only where references can
## dangle (death, cull, merge).
static func reachable(transition: String, form: String) -> bool:
	if not TRANSITIONS.has(transition) or not FORMS.has(form):
		return false
	if form == "heir_rule":
		return transition in ["merge", "split", "transformation", "resurrection"]
	if form == "correlation_guarantee":
		return transition in ["merge", "split", "copy_save_fork"]
	if form == "stale_reference":
		return transition in ["merge", "death_ghosthood", "cull_promote"]
	return true
const HAZARDS := {
	"split_heirs_identical_sequences": "repaired interim",
	"merged_entity_two_live_streams": "repaired interim",
	"forked_timelines_replay_identical": "repaired interim",
	"stream_discarded_without_row": "repaired interim",
	"resurrection_corpse_position": "repaired interim",
	"cull_renumbers_survivors": "repaired interim",
}
## Classic bound pinned: buffer index
## clamps at 9, overload past the stack.
static func classic_buffer_index(virtual_depth: int) -> int:
	if virtual_depth < 0:
		return -1
	return mini(virtual_depth, MAX_BUFFER_INDEX)
static func classic_overload(virtual_depth: int) -> bool:
	return virtual_depth > MAX_BUFFER_INDEX
## Interim stream identity key: entity
## id, generation, epoch and fork salt
## all enter, so split heirs, copies
## and resurrections never share a key
## with a live predecessor. Unknown or
## negative identity refused empty.
static func stream_key(entity_id: int, generation: int, epoch: int, fork_salt: int) -> String:
	if entity_id < 0 or generation < 0 or epoch < 0 or fork_salt < 0:
		return ""
	return "stream|%d|%d|%d|%d" % [entity_id, generation, epoch, fork_salt]
## Merge interim: lowest predecessor id
## inherits position, every other
## predecessor stream retires by row,
## exactly one live stream after; silent
## discard is not a fate.
static func merge_heir(predecessor_ids: Array) -> Dictionary:
	if predecessor_ids.is_empty():
		return {"ok": false}
	var ids := predecessor_ids.duplicate()
	ids.sort()
	for i in ids:
		if int(i) < 0:
			return {"ok": false}
	return {"ok": true, "heir_id": int(ids[0]), "retired_ids": ids.slice(1), "live_streams_after": 1}
## Split interim: each heir re-derives
## with its own id and generation+1, so
## heirs are decorrelated and neither
## continues the predecessor position.
static func split_heirs(predecessor_id: int, heir_ids: Array, generation: int) -> Dictionary:
	if predecessor_id < 0 or heir_ids.is_empty() or generation < 0:
		return {"ok": false}
	var keys: Array = []
	for h in heir_ids:
		var k := stream_key(int(h), generation + 1, 0, 0)
		if k == "" or keys.has(k):
			return {"ok": false}
		keys.append(k)
	return {"ok": true, "heir_keys": keys, "predecessor_retired": true, "live_streams_after": heir_ids.size()}
## Copy/save fork interim: same entity
## in two forks carries fork salt, so
## timelines decorrelate; distinct
## entities sharing a derivation key
## are a negative control, refused.
static func fork_key(entity_id: int, generation: int, fork_salt: int) -> String:
	if fork_salt <= 0:
		return ""
	return stream_key(entity_id, generation, 0, fork_salt)
## Resurrection interim: re-derive with
## epoch+1, never resume whichever
## position corpse references retained.
static func resurrection_key(entity_id: int, generation: int, epoch: int) -> String:
	if epoch < 0:
		return ""
	return stream_key(entity_id, generation, epoch + 1, 0)
## Cull interim: stream retires,
## survivors keep keys unrenumbered.
static func cull_survivor_keys(survivor_ids: Array, generation: int) -> Dictionary:
	var keys: Array = []
	for s in survivor_ids:
		var k := stream_key(int(s), generation, 0, 0)
		if k == "":
			return {"ok": false}
		keys.append(k)
	return {"ok": true, "survivor_keys": keys, "renumbered": false}
static func row(transition: String, form: String) -> Dictionary:
	if not TRANSITIONS.has(transition) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var is_reachable := reachable(transition, form)
	var behaviour := "impossible combination interim"
	if is_reachable:
		match form:
			"identity_census":
				behaviour = "each transition crossed with each interim kind unit item stack army population prints live interim streams before and after interim, against the classic bound of one current MT buffer from at most 10 seeded stack buffers, no kind evidenced to carry a live per-entity stream in classic and no kind inheriting another stream fate merely because both derive from stable ids"
			"identity_tuple":
				behaviour = "the full 70.29 identity tuple prints per row interim citing the template and restating none, entity class, identity key form stream id generation epoch fork salt, transition, heir or successor rule, reference class, fate follow fork re-point tombstone or drop with notice, id reuse and epoch rule, stale-reference presentation and VERIFY row, derivation mechanics staying with 14.21 by citation"
			"heir_rule":
				behaviour = "merge lowest predecessor id inherits position and every other predecessor stream retires by row interim, split heirs each re-derive with own id and generation plus one, transformation inherits position under successor identity, resurrection re-derives epoch plus one, silent discard never a fate and no successor inheriting by name position or index alone"
			"continuity":
				behaviour = "continuity judged over draw sequences not single draws interim, merged split transformed and copied entities drawn in fixed order matching inheritance rows, split heirs demonstrably decorrelated, merged entity exactly one live interim stream, same entity in two forks and distinct entities sharing a derivation key negative controls, culling retiring without renumbering survivors"
			"stale_reference":
				behaviour = "references to merged-away dead or culled entities follow their fate row interim, tombstone or drop with notice, never presenting a retired stream as still drawing and never rebinding by name position or index to a successor the row does not name"
			"correlation_guarantee":
				behaviour = "no two live entities share a stream position interim, split heirs decorrelated by generation salt, forked timelines decorrelated by fork salt, merged entity one live stream, guarantee scoped to the interim design and labelled project-chosen beyond the classic one-current-buffer bound"
			"hazard_labelling":
				behaviour = "hazard rows print explicitly interim, split heirs producing correlated identical sequences, merged entities retaining two live streams, forked timelines replaying identical outcomes for distinct entities, stream inherited discarded or re-derived without a row, resurrection resuming corpse position and cull renumbering survivors each ruled repaired as candidate interim rulings labelled project-chosen and non-classic, classic topology printed with these rows and not ruled away"
			"feedback_surface":
				behaviour = "determinism and replay surfaces show which interim stream identity an entity carries after each transition interim, fork or epoch salt visible where it changes outcomes, player surfaces need not expose streams, no surface promising reproducibility the inheritance rows do not deliver, retired stream presenting as drawing a defect"
			"unevidenced_labelling":
				behaviour = "one current buffer, stack of 10, overflow clamp onto buffer 9 with Random Buffer Overload errorlog and basic_random LCG pinned from g_src facts interim, per-entity live stream, heir fate, fork correlation, resurrection source and cull renumbering unevidenced, zero substream tokens in genuine text, absence printing as absence and no remembered classic inheritance rule baked in"
	return {"ok": true, "classic": false, "reachable": is_reachable, "identity_census": "identity census interim as rowed, seven transitions four kinds, none classic", "identity_tuple": "identity tuple interim as rowed, citing 70.29, none classic", "heir_rule": "heir rule interim as rowed where reachable, none classic", "continuity": "continuity interim as rowed, sequences not single draws, none classic", "stale_reference": "stale reference interim as rowed where reachable, none classic", "correlation_guarantee": "correlation guarantee interim as rowed where reachable, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, none classic", "unevidenced_labelling": "unevidenced labelling interim as rowed, absence prints absence, none classic", "persistence": "persistence interim, stream key id generation epoch fork salt survives save and load, fork salt distinguishes save forks, retired streams stay retired across load, classic buffer stack state remains the one-current-buffer bound", "unknown_class": "unknown class interim, unknown represented unknown, never shown as rowed or classic, an unrowed transition or kind gets no invented heir fate", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(split_identical: bool, merged_two: bool, fork_replay: bool, discarded_no_row: bool, corpse_position: bool, cull_renumber: bool) -> Dictionary:
	var flags: Array = []
	if split_identical:
		flags.append("split heirs produce correlated identical draw sequences")
	if merged_two:
		flags.append("merged entity retains two live interim streams")
	if fork_replay:
		flags.append("forked timelines replay identical outcomes for distinct entities")
	if discarded_no_row:
		flags.append("interim stream inherited discarded or re-derived without a row")
	if corpse_position:
		flags.append("resurrection resumes corpse reference position")
	if cull_renumber:
		flags.append("cull renumbers survivor streams")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for t in TRANSITIONS:
		for f in FORMS:
			if reachable(t, f):
				reach += 1
	return {"transitions": TRANSITIONS.size(), "kinds": KINDS.size(), "forms": FORMS.size(), "rows": TRANSITIONS.size() * FORMS.size(), "reachable": reach, "impossible": TRANSITIONS.size() * FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 5, "unevidenced": 5, "label": LABEL, "verify": VERIFY}
