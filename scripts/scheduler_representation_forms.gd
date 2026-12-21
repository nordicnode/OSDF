class_name SchedulerRepresentationForms
extends RefCounted
## Prompt 14.65 sole owner: interim
## scheduler representation forms,
## job/order list notation,
## priority/status encoding,
## worker/material display and
## stored order record. Cites host
## 14.64, neighbours 14.46/14.47,
## template 70.54, registers
## 140.39/444.36 by label; none
## restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST and
## BUILDJOB add cancel name promote
## now repeat suspend workshop-
## profile details binds, manager
## new-order remove promote max
## conditions details binds and
## work-order condition item/order
## type material traits inequality
## number activation reagents
## products binds; announcements
## pin CANCEL_JOB A_D:D_D.
## Research R1 (2026-12-20) pins
## manager orders validated before
## workshop tasks, repeating orders
## checked daily/monthly/seasonally/
## yearly, quantity as batch size.
## Zero representation, notation,
## abbreviation or legacy order-
## record vocabulary in genuine
## interface, d_init, init and
## announcements text (grep
## verified 2026-12-20). No classic
## list notation, priority/status
## encoding, suspended/repeating/
## conditional notation, worker or
## material display form,
## abbreviation ambiguity ruling,
## display-versus-stored rule or
## legacy decoding evidenced, and
## no invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-238-01-F18-14-65-representation,
## spec VERIFY-59-01-F20-14-65-representation,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-238-01-F18-14-65-representation"
const SPEC_VERIFY := "VERIFY-59-01-F20-14-65-representation"
const GENUINE := {"joblist_buildjob_binds_evidenced": true, "manager_work_order_binds_evidenced": true, "cancel_job_announcements_evidenced": true, "manager_validation_repeating_evidenced": true, "list_notation_evidenced": false, "priority_status_encoding_evidenced": false, "suspended_repeating_conditional_notation_evidenced": false, "worker_material_display_evidenced": false, "abbreviation_ambiguity_evidenced": false, "display_vs_stored_evidenced": false, "legacy_order_decoding_evidenced": false}
const SURFACES := ["job_order_creation_listing", "order_priority_status_display", "worker_material_assignment_display", "order_persistence_save_load"]
const REPRESENTATION_FORMS := ["represented_subject", "medium_form", "encoding_scheme", "notation_syntax", "canonical_form", "fidelity_loss_ambiguity", "parsing_decoding", "display_stored_divergence", "versioning_migration", "representation_recording"]
const FORMS := ["representation_census", "representation_tuple", "creation_listing_priority_status", "worker_material_persistence", "hazard_labelling", "feedback_surface"]
const VARIANTS := ["exact", "approximate", "lossy", "ambiguous", "unparseable", "display_only", "stored_only", "migrated", "legacy", "no_representation"]
static func reachable(surface: String, representation_form: String) -> bool:
	if not SURFACES.has(surface) or not REPRESENTATION_FORMS.has(representation_form):
		return false
	if surface == "order_priority_status_display" and representation_form == "versioning_migration":
		return false
	if surface == "worker_material_assignment_display" and representation_form == "versioning_migration":
		return false
	return true
const HAZARDS := {
	"abbreviation_identical_different_material_condition": "repaired interim",
	"suspended_conditional_as_plain_queued": "repaired interim",
	"displayed_priority_diverges_stored": "repaired interim",
	"legacy_repeat_condition_dropped": "repaired interim",
	"ambiguous_silently_resolved": "repaired interim",
	"display_only_written_stored": "repaired interim",
}
## Interim list notation: a list
## row carries type, material and
## condition in full; abbreviation
## that would make two orders with
## different materials or
## conditions render identically
## is refused and the full form
## shown, never silently merged.
static func list_row(job_type: String, material: String, condition: String) -> String:
	if job_type == "" or material == "":
		return "refused"
	if condition == "":
		return job_type + " " + material
	return job_type + " " + material + " if " + condition
static func abbreviate(full_a: String, full_b: String, abbreviated: String) -> String:
	if full_a == "" or full_b == "" or abbreviated == "":
		return "refused"
	if full_a != full_b:
		return "abbreviation_refused_full_form_shown"
	return abbreviated
## Interim status encoding:
## suspended, repeating and
## conditional states each carry
## distinct notation, never plain
## queued; displayed priority is
## the stored priority or the
## divergence is stated, never
## silently different.
static func status_notation(suspended: bool, repeating: bool, conditional: bool) -> String:
	var parts: Array = []
	if suspended:
		parts.append("SUSPENDED")
	if repeating:
		parts.append("REPEATING")
	if conditional:
		parts.append("CONDITIONAL")
	if parts.is_empty():
		return "QUEUED"
	return "+".join(parts)
static func priority_display(stored_priority: int, displayed_priority: int) -> String:
	if stored_priority < 0 or displayed_priority < 0:
		return "refused"
	if stored_priority == displayed_priority:
		return "priority_" + str(stored_priority) + "_exact"
	return "priority_divergence_stated_stored_" + str(stored_priority) + "_displayed_" + str(displayed_priority)
## Interim worker/material
## display: same-name workers are
## disambiguated by identity
## number stated; unassigned and
## unavailable render distinctly,
## never as an assigned name.
static func worker_display(name: String, worker_id: int, same_name_count: int) -> String:
	if name == "" or worker_id < 0 or same_name_count < 1:
		return "refused"
	if same_name_count > 1:
		return name + " #" + str(worker_id)
	return name
static func assignment_display(assigned: bool, available: bool) -> String:
	if assigned and available:
		return "assigned_available"
	if assigned:
		return "assigned_unavailable_stated"
	return "unassigned_stated"
## Interim stored record and
## legacy decoding: the stored
## record carries a version stamp;
## a legacy record decodes with
## repeat and condition preserved
## or is refused stated, never
## silently dropped or upgraded.
## Re-encoding a migrated form is
## idempotent; a display-only form
## parsed as stored state and a
## stored-only form rendered are
## both refused.
static func stored_record(version: int, repeating: bool, conditional: bool) -> String:
	if version < 0:
		return "refused"
	return "v" + str(version) + "_repeat_" + str(repeating) + "_condition_" + str(conditional)
static func legacy_decode(repeat_present: bool, condition_present: bool, decode_ok: bool) -> String:
	if not decode_ok:
		return "legacy_refused_stated_not_dropped"
	return "legacy_migrated_repeat_" + str(repeat_present) + "_condition_" + str(condition_present) + "_preserved"
static func reencode_migrated(already_migrated: bool) -> String:
	if already_migrated:
		return "migrated_form_unchanged_idempotent"
	return "migrated_once_stated"
static func parse_as_stored(variant: String) -> String:
	match variant:
		"exact", "migrated":
			return "parsed_stored_exact"
		"display_only":
			return "display_only_refused_as_stored"
		"stored_only":
			return "stored_only_not_displayed"
		"legacy":
			return "legacy_decoded_preserved_or_refused"
		"ambiguous":
			return "ambiguous_stated_never_silently_resolved"
		"unparseable":
			return "unparseable_refused_stated"
		"approximate", "lossy":
			return "approximate_lossy_stated_never_exact"
		"no_representation":
			return "no_representation_no_glyph_text_number_colour_sound_record"
	return "refused"
static func state_after_reload(surface: String) -> String:
	if SURFACES.has(surface):
		return surface
	return "refused"
static func row(surface: String, form: String) -> Dictionary:
	if not SURFACES.has(surface) or not FORMS.has(form):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var behaviour := ""
	match form:
		"representation_census":
			behaviour = "every surface job and order creation and listing order priority and status display worker and material assignment display and order persistence across save and load crossed with every representation form in the 70.54 tuple interim, forty combinations thirty-eight reachable two impossible printed impossible, priority status display and worker material display carry no versioned record so versioning and migration are impossible there, exact approximate lossy ambiguous unparseable display-only stored-only migrated legacy and no-representation variants kept distinct, no row inherits another fields and no-representation rows print with no glyph text number colour sound or record invented"
		"representation_tuple":
			behaviour = "the full 70.54 representation tuple prints per row interim citing the template and restating none, represented subject citing identity round 58 and knowledge round 40 medium and form citing glyph palette and tileset neighbours encoding citing measurement round 36 and equivalence round 49 notation and syntax citing parser neighbours canonical form citing equivalence and identity fidelity citing knowledge and equivalence parsing citing provenance round 48 and failure owners display-versus-stored citing knowledge and persistence versioning and migration citing provenance and persistence recording citing provenance and persistence, together with job order priority status worker material condition repeat state list row and stored order record, no subject no medium-form no encoding no notation no canonical-form no fidelity ruling no parse ruling no display-stored ruling no version ruling and no record stated in words where ruled, exact distinct from approximate lossy distinct from ambiguous display-only distinct from stored-only migrated distinct from legacy"
		"creation_listing_priority_status":
			behaviour = "job and order creation and listing rows state interim a list row carrying type material and condition in full, abbreviation that would make two orders with different materials or conditions render identically refused with the full form shown, order priority and status display rows state suspended repeating and conditional each carrying distinct notation never plain queued and displayed priority equal to stored priority or the divergence stated never silently different, genuine joblist buildjob and manager work-order binds and cancel announcements printed with these rows"
		"worker_material_persistence":
			behaviour = "worker and material assignment display rows state interim same-name workers disambiguated by identity number stated and unassigned and unavailable rendering distinctly never as an assigned name, order persistence rows state the stored record carrying a version stamp with repeat and condition, a legacy record decoding with repeat and condition preserved or refused stated never silently dropped or upgraded, re-encoding a migrated form idempotent, a display-only form parsed as stored state refused and a stored-only form rendered refused, encoding rendering abbreviating rounding parsing decoding migrating upgrading downgrading and recording are rowed change events with named actors and readers, encode render parse save and migrate preserve the tuple or print the recomputation point, joint changes compose row by row"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, list abbreviation making two orders with different materials or conditions render identically suspended or conditional state notated as plain queued displayed priority diverging from stored priority and a legacy order record decoded with its repeat or condition dropped are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, ambiguous silently resolved and display-only written to stored state likewise repaired, genuine binds and announcements printed with these rows and not ruled away, no representation form collapsed and no quirk silently preserved fixed or presented as classic"
		"feedback_surface":
			behaviour = "each row states the job or order its list priority and status form worker and material notation and stored record the full 70.54 tuple and exact approximate lossy ambiguous unparseable display-only stored-only migrated legacy or no-representation state interim where the row grants a surface, unrowed representation shows no invented notation, exact shows exact approximate shows approximate lossy shows lossy ambiguous shows ambiguous unparseable shows unparseable display-only shows display-only stored-only shows stored-only migrated shows migrated legacy shows legacy no-representation shows no-representation unknown shows unknown, no surface presents interim as classic an approximate or lossy form as exact an ambiguous form as silently resolved or a display-only form as stored state, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "representation_census": "representation census interim as rowed, four surfaces ten representation forms thirty-eight reachable two impossible, none classic", "representation_tuple": "representation tuple interim as rowed, citing 70.54, none classic", "creation_listing_priority_status": "creation listing priority and status interim as rowed, full form distinct notation divergence stated, none classic", "worker_material_persistence": "worker material and persistence interim as rowed, disambiguated versioned legacy preserved, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "feedback_surface": "feedback surface interim as rowed, unknown never exact, none classic", "persistence": "persistence interim, notation encoding canonical form fidelity parse display-stored version and record carried across pause save load retire transform transfer, never abbreviating distinct orders identically notating suspended as queued diverging priority silently or dropping legacy repeat or condition", "unknown_surface": "unknown surface interim, unknown representation represented unknown, never shown as exact migrated stored or classic, unrowed representation gets no invented notation", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(abbreviation_identical: bool, suspended_as_queued: bool, priority_diverges: bool, legacy_dropped: bool, ambiguous_resolved: bool, display_only_stored: bool) -> Dictionary:
	var flags: Array = []
	if abbreviation_identical:
		flags.append("abbreviation identical different material condition")
	if suspended_as_queued:
		flags.append("suspended conditional as plain queued")
	if priority_diverges:
		flags.append("displayed priority diverges stored")
	if legacy_dropped:
		flags.append("legacy repeat condition dropped")
	if ambiguous_resolved:
		flags.append("ambiguous silently resolved")
	if display_only_stored:
		flags.append("display only written stored")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in REPRESENTATION_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "representation_forms": REPRESENTATION_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * REPRESENTATION_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * REPRESENTATION_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 4, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
