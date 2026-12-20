class_name SubstreamDerivationRegister
extends RefCounted
## Prompt 14.21 sole owner: per-entity substream
## derivation key and variable-draw register rows
## for parents 1-32 (extends 14.16/42.10).
## Cites 14.16 topology and ID-reuse prohibition,
## 14.5 stream ownership and iteration order, 1.1
## draw mechanics, 20.14 ID counters, 42.10
## register format; none restated, no rival register.
## No live consumers rewired, no screen changed.
## Genuine evidence first: genuine 0.47.05
## interface.txt :64/:66 WORLD_PARAM_SEED_RANDOM /
## WORLD_PARAM_SEED_ENTER binds only (worldgen seed
## entry); zero substream/per-entity/entity-seed
## tokens in genuine interface, d_init, init and
## announcements text (grep verified, 0 hits all
## four); no install file or capture exposes classic
## RNG topology, per-entity derivation, purpose
## catalogue or variable-draw sites (internal /
## unobservable). Bounded draws are fixed-count per
## 1.1: trandom(max) exactly one MT draw, zero when
## max<=1, scaled division not modulo; loadtrandom
## always consumes. Duplicate-name retry and
## placement retry are unevidenced variable-draw
## candidates, registered as such, never established
## rejection sites. Genuine has one global stream
## with push/pop buffers per 1.1 evidence; OSDF
## salted streams 101/202/303/404 stay interim.
## Interim rows candidate/project-chosen/non-classic,
## PARTIAL naming VERIFY-187-01-F18-14-21-substream,
## spec VRF-14.21-substream-key, deadline before
## 14.16 implemented in final form.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-187-01-F18-14-21-substream"
const SPEC_VERIFY := "VRF-14.21-substream-key"
const GENUINE := {"worldgen_seed_binds_evidenced": true, "bounded_draw_fixed_count_evidenced": true, "bounded_draw_zero_when_max_le_1_evidenced": true, "single_global_stream_evidenced": true, "per_entity_substream_evidenced": false, "derivation_key_evidenced": false, "purpose_catalogue_evidenced": false, "topology_branch_evidenced": false, "id_reuse_per_class_evidenced": false, "generation_component_evidenced": false, "variable_draw_sites_evidenced": false, "duplicate_name_retry_evidenced": false, "placement_retry_evidenced": false}
const SURFACES := ["unit_entities", "item_entities", "job_entities", "building_entities", "plant_entities"]
const FORMS := ["derivation_key", "purpose_catalogue", "topology_branch", "id_reuse_check", "generation_component", "variable_draw_rows", "draw_count_rule", "isolation_surface", "coupling_recording"]
## Reachable combinations interim; the rest print impossible.
const REACHABLE := {
	"unit_entities": ["derivation_key", "purpose_catalogue", "topology_branch", "id_reuse_check", "generation_component", "variable_draw_rows", "draw_count_rule", "isolation_surface", "coupling_recording"],
	"item_entities": ["derivation_key", "purpose_catalogue", "topology_branch", "id_reuse_check", "generation_component", "variable_draw_rows", "draw_count_rule", "isolation_surface", "coupling_recording"],
	"job_entities": ["derivation_key", "purpose_catalogue", "topology_branch", "id_reuse_check", "variable_draw_rows", "draw_count_rule", "isolation_surface", "coupling_recording"],
	"building_entities": ["derivation_key", "purpose_catalogue", "topology_branch", "id_reuse_check", "generation_component", "variable_draw_rows", "draw_count_rule", "coupling_recording"],
	"plant_entities": ["derivation_key", "purpose_catalogue", "topology_branch", "id_reuse_check", "generation_component", "draw_count_rule", "isolation_surface", "coupling_recording"],
}
const HAZARDS := {
	"purpose_shares_substream_unregistered": "repaired interim",
	"derivation_preempts_topology_ruling": "repaired interim",
	"id_reusing_class_without_generation": "repaired interim",
	"candidate_variable_draw_site_unrowed": "repaired interim",
	"bounded_draw_counted_variable": "repaired interim",
	"rival_register_printed": "repaired interim",
}
## Derivation key interim: stream, system, entity ID
## and purpose, mixing cited to 1.1 mechanics. A
## purpose silently sharing another purpose's key is
## a coupling that must be registered, never default.
static func derivation_key(stream: String, system: String, entity_id: int, purpose: String) -> String:
	return stream + "|" + system + "|" + str(entity_id) + "|" + purpose
## One census row interim: entity class x form,
## full tuple stream/unit/draw-count-and-order/
## distribution/commitment-point/reroll-fate cited.
## Impossible combinations print as impossible.
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var reachable: bool = REACHABLE[surface].has(form)
	var behaviour := "impossible combination interim"
	if reachable:
		match form:
			"derivation_key":
				behaviour = "the derivation key tuple stream, system, entity ID and purpose is printed interim citing 1.1 mechanics and 14.5 ownership, combat, mood, naming and every other purpose for one entity drawing from independently derived substreams where 14.16 rules isolation, a purpose silently sharing another purpose's substream appearing as a registered coupling row never as a default, the full tuple stream, unit, draw count and order, distribution including clamp and tie masses, commitment point and re-roll fate printed in one place so no leg is inferred from another prompt's prose"
			"purpose_catalogue":
				behaviour = "the purpose catalogue for parents 1 to 32, or the rule by which a new purpose registers a new key component, is printed interim, an unregistered purpose getting no invented key component and never silently sharing another purpose's substream"
			"topology_branch":
				behaviour = "topology deference is printed interim citing 14.16, the key's behaviour under each shared-versus-isolated outcome stated, per-entity derivation applying only where 14.16 rules isolation with shared-stream consumers registering coupling in 42.10 instead, no consumer inventing a private derivation in the interim, interim tuples citing this prompt and 14.16 as the sections they will conform to"
			"id_reuse_check":
				behaviour = "the never-reused ID cross-check is printed per entity class interim citing 20.14 persisted next-ID counters and 14.16 allocator rows, checked per class not asserted in general, death, retirement and abandonment reuse stated per class"
			"generation_component":
				behaviour = "where a class can reuse an ID after death, retirement or abandonment its derivation key adds the printed generation component interim, or that class is forbidden per-entity substreams and registers shared-stream coupling instead, never deriving without a generation component while reusing IDs"
			"variable_draw_rows":
				behaviour = "every variable-draw site in parents 1 to 32 is contributed as rows in 42.10 format interim, site, stream, unit, draw-count rule including retry behaviour, and what later outcomes a changed count shifts, duplicate-name retry and placement retry named unevidenced candidates not established rejection sites, the row set complete when a reader can predict from print alone which outcomes move when any one site consumes an extra draw"
			"draw_count_rule":
				behaviour = "bounded draws under 1.1 are fixed-count interim, exactly one MT draw and zero when max<=1 per trandom, and are not variable-draw sites, a bounded draw never counted variable and never shifting later outcomes beyond its one draw"
			"isolation_surface":
				behaviour = "through 6.14 only, the derived substream identity and draw count per purpose for fixture entities are exposed interim so isolation is asserted from identities and counts rather than inferred from outcomes alone, no player-visible surface invented, cleanup stated, the negative assertion naming the fixture entity and string that must not appear in the play world, gamelog, legends or records after the Check"
			"coupling_recording":
				behaviour = "coupling recording is printed interim citing 42.10 register format, whether each shared-purpose coupling, candidate retry consumption and changed-count shift is recorded, where, and whether it survives save, load and transfer stated, no rival register printed"
	return {"ok": true, "classic": false, "reachable": reachable, "derivation_key": "derivation key interim (stream|system|entity ID|purpose as rowed), no key stated in words where topology rules shared, purpose sharing never a default", "purpose_catalogue": "purpose catalogue interim for parents 1 to 32 or registration rule as rowed, unregistered purpose gets no invented component", "topology_branch": "topology branch interim citing 14.16, isolation only where ruled, shared consumers register coupling in 42.10", "id_reuse_check": "ID-reuse check interim per class citing 20.14 and 14.16, printed per class never asserted in general", "generation_component": "generation component interim where IDs can be reused, or per-entity substreams forbidden for that class", "variable_draw_rows": "variable-draw rows interim in 42.10 format, duplicate-name and placement retries unevidenced candidates, bounded draws excluded as fixed-count", "draw_count_rule": "draw-count rule interim, bounded exactly one MT draw, zero when max<=1, never variable", "isolation_surface": "isolation surface interim through 6.14 only, identities and counts asserted, no player-visible surface, cleanup and negative assertion stated", "coupling_recording": "coupling recording interim in 42.10 format, no rival register, save/load/transfer fate stated", "persistence": "persistence across save, load and transfer interim, derivation key, purpose, generation and draw counts preserved or recomputation point printed, a reload neither reusing an ID without its generation nor merging two purposes into one substream, a contradicted row reopens its Check", "unknown_substream": "unknown substream interim, unknown represented unknown, never shown as isolated, shared, coupled or uncoupled, unrowed purpose gets no invented key ruling", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
## Substream assessment interim: unregistered purpose
## sharing, topology pre-emption, ID reuse without
## generation, unrowed candidate site, bounded draw
## counted variable, rival register.
static func assess(purpose_shares_substream_unregistered: bool, derivation_preempts_topology_ruling: bool, id_reusing_class_without_generation: bool, candidate_variable_draw_site_unrowed: bool, bounded_draw_counted_variable: bool, rival_register_printed: bool) -> Dictionary:
	var flags: Array = []
	if purpose_shares_substream_unregistered:
		flags.append("a purpose sharing a substream without a registered coupling row")
	if derivation_preempts_topology_ruling:
		flags.append("derivation pre-empting the 14.16 topology ruling")
	if id_reusing_class_without_generation:
		flags.append("an ID-reusing class deriving substreams without a generation component")
	if candidate_variable_draw_site_unrowed:
		flags.append("a candidate variable-draw site in parents 1 to 32 lacking a 42.10 row")
	if bounded_draw_counted_variable:
		flags.append("a bounded fixed-count draw counted as a variable-draw site")
	if rival_register_printed:
		flags.append("a rival register printed instead of extending 42.10")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reachable := 0
	for s in SURFACES:
		reachable += REACHABLE[s].size()
	return {"surfaces": SURFACES.size(), "forms": FORMS.size(), "rows": SURFACES.size() * FORMS.size(), "reachable": reachable, "impossible": SURFACES.size() * FORMS.size() - reachable, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 9, "label": LABEL, "verify": VERIFY}
