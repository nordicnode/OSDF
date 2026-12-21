class_name SchedulerNamingForms
extends RefCounted
## Prompt 14.80 sole owner: interim
## scheduler naming forms, labelled
## subject and label source,
## assignment, renaming trigger,
## collision handling and display.
## Cites host 14.79, neighbours
## 14.46/14.47, template 70.69,
## registers 140.54/444.51 by label;
## none restated. No live consumers
## rewired, no screen changed, so
## no visual debt.
## Genuine evidence first: shipped
## interface pins D_JOBLIST,
## D_STOCKPILES, BUILDJOB_NOW,
## MANAGER_NEW_ORDER and
## MANAGER_CONDITIONS, so job and
## order surfaces are evidenced in
## outline; naming-adjacent binds
## CUSTOMIZE_UNIT_NICKNAME,
## D_HAULING_NICKNAME and
## LOCATION_RENAME are evidenced for
## units, hauling routes and
## locations, not scheduler labels;
## announcements pin CANCEL_JOB,
## CONSTRUCTION_SUSPENDED and
## QUOTA_FILLED A_D:D_D.
## Research R1 pins the job auction
## checked every 100 ticks staggered
## with heap cap 2000 and highest
## value winning, designation
## priority 1-7 strict; R11 pins
## manager quantity 0 perpetual
## with no 30-job cap.
## Zero naming, label-collision,
## renaming-trigger, proper-label or
## generic-label vocabulary in
## genuine interface, d_init, init
## and announcements text (grep
## verified 2026-12-20).
## No classic scheduler label
## source, kind, assignment rule,
## renaming trigger, collision
## handling, display rule or
## recording evidenced, and no
## invented classic behaviour.
## Interim rows candidate,
## project-chosen, non-classic,
## PARTIAL naming
## VERIFY-253-01-F18-14-80-naming,
## spec VERIFY-74-01-F20-14-80-naming,
## deadline before consumers rely
## on this insert.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-253-01-F18-14-80-naming"
const SPEC_VERIFY := "VERIFY-74-01-F20-14-80-naming"
const GENUINE := {"joblist_bind_evidenced": true, "stockpiles_bind_evidenced": true, "buildjob_now_bind_evidenced": true, "manager_binds_evidenced": true, "nickname_binds_evidenced": true, "location_rename_bind_evidenced": true, "cancel_suspended_quota_announcements_evidenced": true, "auction_heap_cap_evidenced": true, "designation_priority_strict_evidenced": true, "label_source_evidenced": false, "label_kind_evidenced": false, "assignment_rule_evidenced": false, "renaming_trigger_evidenced": false, "collision_handling_evidenced": false, "display_rule_evidenced": false, "label_recording_evidenced": false}
const SURFACES := ["scheduled_job_labels", "work_order_headings", "manager_queue_labels", "repeat_labels", "condition_labels", "completion_notices"]
const NAMING_FORMS := ["labelled_subject", "label_source", "label_kind", "label_assignment_rule", "renaming_trigger", "label_collision_handling", "label_display_rule", "label_recording"]
const FORMS := ["naming_census", "naming_tuple", "assign_kind_source", "rename_collide_boundary", "hazard_labelling", "naming_surface"]
const VARIANTS := ["unlabelled", "labelled", "proper", "generic", "descriptive", "numeric", "renamed", "colliding", "no_label"]
const KINDS := ["proper", "generic", "descriptive", "numeric", "none"]
static func reachable(surface: String, naming_form: String) -> bool:
	if not SURFACES.has(surface) or not NAMING_FORMS.has(naming_form):
		return false
	if surface == "completion_notices" and naming_form == "renaming_trigger":
		return false
	if surface == "repeat_labels" and naming_form == "label_collision_handling":
		return false
	return true
const HAZARDS := {
	"shared_label_different_work_queue_names_only_label": "repaired interim",
	"renamed_proper_reverts_generic_after_reload": "repaired interim",
	"label_assigned_from_unrowed_source": "repaired interim",
	"renamed_without_rowed_trigger": "repaired interim",
	"descriptive_invented_contrary_to_rows": "repaired interim",
	"colliding_presented_as_unlabelled": "repaired interim",
	"no_label_collapsed_into_unlabelled": "repaired interim",
}
## Interim assignment: a label
## attaches only on the rowed
## source and assignment rule, in
## the rowed kind; unrowed source
## or rule refused with nothing
## labelled, kind none prints its
## no-label row, never unlabelled.
static func assign(kind: String, source_rowed: bool, rule_rowed: bool) -> String:
	if not KINDS.has(kind):
		return "assign_refused_unrowed_kind_nothing_labelled_stated"
	if not source_rowed:
		return "assign_refused_no_rowed_label_source_nothing_labelled_stated"
	if not rule_rowed:
		return "assign_refused_no_rowed_assignment_rule_nothing_labelled_stated"
	if kind == "none":
		return "no_label_kind_none_stated_never_unlabelled"
	return "labelled_kind_" + kind + "_stated_never_unlabelled"
## Interim renaming: a label
## changes only on the rowed
## trigger; renamed is never shown
## as proper, and a proper label
## never reverts to generic on
## reload contrary to rows.
static func rename(kind: String, trigger_rowed: bool) -> String:
	if not KINDS.has(kind):
		return "refused"
	if not trigger_rowed:
		return "rename_refused_no_rowed_trigger_label_unchanged_stated_never_renamed_silently"
	if kind == "none":
		return "no_label_nothing_to_rename_stated_never_unlabelled"
	return "renamed_kind_" + kind + "_stated_never_proper"
## Interim collision: equal labels
## on different work are colliding,
## never unlabelled, and are
## distinguished exactly as rowed;
## a single label does not collide.
static func collide(sharing: int, handling_rowed: bool) -> String:
	if sharing < 0:
		return "refused"
	if sharing <= 1:
		return "no_collision_labels_sharing_" + str(sharing) + "_stated_never_colliding"
	if not handling_rowed:
		return "colliding_labels_sharing_" + str(sharing) + "_held_no_rowed_handling_stated_never_unlabelled"
	return "colliding_labels_sharing_" + str(sharing) + "_distinguished_rowed_handling_stated_never_unlabelled"
## Interim boundary rows: absence
## of a subject, a source, an
## assignment rule, a renaming
## trigger or a collision rule is
## stated in words, never blank,
## and a surface with no label
## prints its no-label row.
static func boundary(event: String) -> String:
	match event:
		"no_subject":
			return "no_labelled_subject_absence_stated_never_blank"
		"no_source":
			return "no_label_source_absence_stated_nothing_labelled"
		"no_assignment_rule":
			return "no_assignment_rule_absence_stated_nothing_labelled"
		"no_renaming_trigger":
			return "no_renaming_trigger_absence_stated_label_unchanged"
		"no_collision_handling":
			return "no_collision_handling_absence_stated_colliding_held"
		"no_label":
			return "no_label_kind_none_stated_never_unlabelled"
	return "refused"
static func variant_state(variant: String) -> String:
	match variant:
		"unlabelled":
			return "unlabelled_stated_never_labelled"
		"labelled":
			return "labelled_stated_never_proper"
		"proper":
			return "proper_stated_never_generic"
		"generic":
			return "generic_stated_never_descriptive"
		"descriptive":
			return "descriptive_stated_never_numeric"
		"numeric":
			return "numeric_stated_never_renamed"
		"renamed":
			return "renamed_stated_never_colliding"
		"colliding":
			return "colliding_stated_never_no_label"
		"no_label":
			return "no_label_stated_never_unlabelled"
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
		"naming_census":
			behaviour = "every surface scheduled job labels work order headings manager queue labels repeat labels condition labels and completion notices crossed with every naming form in the 70.69 tuple interim, forty-eight combinations forty-six reachable two impossible printed impossible, completion notices print no renaming trigger of their own and repeat labels print no collision handling, unlabelled labelled proper generic descriptive numeric renamed colliding and no-label variants kept distinct, no row inherits another fields and absence of a labelled subject a label source an assignment rule a renaming trigger or a collision handling rule is stated never blank, a surface with no label prints its no-label row explicitly"
		"naming_tuple":
			behaviour = "the full 70.69 naming tuple prints per row interim citing the template and restating none, labelled subject label source label kind proper generic descriptive numeric or none label assignment rule renaming trigger label collision handling label display rule and label recording, labelled subjects a scheduled entry a work order a queue entry a condition entry or a completion notice and label sources a fixed interface string a player-entered name a generated descriptor a numeric identifier or no source exactly as rowed, neighbours ordering identity representation provenance granularity measurement failure absence and correspondence cited by label, absent fields stated in words, unlabelled distinct from labelled labelled from proper proper from generic generic from descriptive descriptive from numeric numeric from renamed renamed from colliding colliding from no-label colliding from unlabelled"
		"assign_kind_source":
			behaviour = "assignment rows state interim what subject is labelled from which label source and what assignment rule decides the label before it counts as attached, naming only on the rowed rule never by display accident or an unrowed source, proper generic descriptive or numeric kind only where rowed at its rowed resolution with its rowed colliding outcome, genuine job-list stockpile do-it-now and manager binds and nickname and location-rename binds for other surfaces and the heap-capped auction with strict designation priority printed with these rows"
		"rename_collide_boundary":
			behaviour = "renaming and collision rows state interim the renaming trigger the collision handling what is kept what is discarded and the point past which a further label counts as colliding rather than merely unlabelled with no invented classic trigger, equal labels on different work are held returned distinguished merged released or left unlabelled exactly as stated keeping colliding strictly apart from unlabelled and renamed strictly apart from proper, boundary rows state no subject no source no assignment rule no renaming trigger no collision handling and no label in words never blank, save load and transfer preserve subject source kind assignment renaming collision display and recording or print the recomputation point so a reload neither reverts a proper label to generic nor presents colliding as unlabelled"
		"hazard_labelling":
			behaviour = "hazard rows print explicitly interim, two scheduled entries sharing one displayed label while their work differs and a queue naming only the shared label and a renamed entry reverting to a generic label after reload where the rowed kind was proper and a label assigned from an unrowed source or renamed without its rowed trigger and descriptive invented contrary to rows and colliding presented as unlabelled and no-label collapsed into unlabelled are ruled repaired as candidate interim rulings labelled project-chosen and non-classic, genuine cancel construction-suspended and quota-filled announcements printed with these rows and not ruled away, no naming form collapsed and no quirk silently preserved fixed or presented as classic"
		"naming_surface":
			behaviour = "each row states the subject source kind assignment rule renaming trigger collision handling display rule or recording flag the full 70.69 tuple and unlabelled labelled proper generic descriptive numeric renamed colliding or no-label state interim where the row grants a surface, colliding is distinguishable from unlabelled renamed from proper and no-label from unlabelled, unrowed naming shows no invented label, unlabelled shows unlabelled labelled shows labelled proper shows proper generic shows generic descriptive shows descriptive numeric shows numeric renamed shows renamed colliding shows colliding no-label shows no-label unknown shows unknown, no surface presents interim as classic colliding as unlabelled renamed as proper or no-label as unlabelled, identical rows present identical surfaces"
	return {"ok": true, "classic": false, "reachable": true, "naming_census": "naming census interim as rowed, six surfaces eight naming forms forty-six reachable two impossible, none classic", "naming_tuple": "naming tuple interim as rowed, citing 70.69, none classic", "assign_kind_source": "assign kind and source interim as rowed, rowed source only, none classic", "rename_collide_boundary": "rename collide and boundary interim as rowed, colliding never unlabelled, none classic", "hazard_labelling": "hazard labelling interim as rowed, repaired, none classic", "naming_surface": "naming surface interim as rowed, unknown never labelled, none classic", "persistence": "persistence interim, subject source kind assignment renaming collision display and recording carried across pause save load retire transform transfer and re-judged on load, never unrowed source, rename without trigger, invented descriptive, proper reverting generic, colliding as unlabelled, renamed as proper, or no-label as unlabelled", "unknown_surface": "unknown surface interim, unknown naming represented unknown, never shown as labelled unlabelled or classic, unrowed naming gets no invented label", "behaviour": behaviour, "label": LABEL, "verify": VERIFY}
static func assess(shared_label: bool, proper_reverts: bool, unrowed_source: bool, rename_no_trigger: bool, descriptive_invented: bool, colliding_unlabelled: bool, no_label_unlabelled: bool) -> Dictionary:
	var flags: Array = []
	if shared_label:
		flags.append("shared label different work queue names only label")
	if proper_reverts:
		flags.append("renamed proper reverts generic after reload")
	if unrowed_source:
		flags.append("label assigned from unrowed source")
	if rename_no_trigger:
		flags.append("renamed without rowed trigger")
	if descriptive_invented:
		flags.append("descriptive invented contrary to rows")
	if colliding_unlabelled:
		flags.append("colliding presented as unlabelled")
	if no_label_unlabelled:
		flags.append("no-label collapsed into unlabelled")
	return {"ok": true, "flags": flags, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		for f in NAMING_FORMS:
			if reachable(s, f):
				reach += 1
	return {"surfaces": SURFACES.size(), "naming_forms": NAMING_FORMS.size(), "forms": FORMS.size(), "combinations": SURFACES.size() * NAMING_FORMS.size(), "reachable": reach, "impossible": SURFACES.size() * NAMING_FORMS.size() - reach, "hazards": HAZARDS.size(), "genuine_pins": 9, "unevidenced": 7, "label": LABEL, "verify": VERIFY}
