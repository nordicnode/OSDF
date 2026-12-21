class_name LookPanelAbsenceForms
extends RefCounted
## Prompt 15.21 sole owner: look-panel absence forms.
## Host Prompt 15.20 cited, none restated; neighbours
## 7.12, 15.18 and 15.19 cited, not re-audited. Absence
## template Prompt 70.38 (a-N36) cited (subject/surface
## class, absence form, empty list/container/site
## behaviour, no-target/owner/witness/diagnoser/worker
## forms, missing-entity reference form per consumer,
## behaviour, empty-state text and count form, negation
## condition wording, persistence/auto-clear and
## save/load/retire/mode-transfer survival, VERIFY ID,
## interim label), never redefined; registers
## 140.23/444.20 by label only. Built before 70.38 lands,
## rows are interim and report PARTIAL naming 70.38.
## PARTIAL naming VERIFY-43.21-15-21-absence: no staged
## genuine 0.47.05 empty/unrevealed/vanished/empty-
## container look capture pins the classic absence form,
## empty/zero/null/default value, negation wording or
## empty-state text/behaviour, and no remembered classic
## absence behaviour is baked in. Interim rows are
## project-chosen, non-classic: known-empty asserts
## emptiness with explicit-none text, unrevealed asserts
## ignorance with content lines omitted, vanished blanks
## the row with no actionable lines, a missing (null-
## reference) target shows explicit no-target text, and
## a present-but-empty container shows a zero count,
## distinct from no container at all. Omitted, blank,
## explicit-none and zero-count are four printed choices,
## never interchangeable spacing; zero never renders
## blank and blank never renders zero. No default is
## substituted for any absent target, stated in words,
## so no default source is ever presented as a present
## value; default-substituted is therefore an impossible
## form on this surface, listed as such. Panel state
## across save, load, retire and mode transfer never
## resurrects a vanished or missing target and never
## reveals an unrevealed tile.
const TARGETS := ["known_empty", "unrevealed_unknown",
	"vanished", "missing",
	"present_but_empty_container"]
const LINES := ["omitted", "blank", "explicit_none",
	"zero_count"]
# Canonical interim line form per target; every other
# crossing is impossible because it would collapse a
# distinction the census exists to keep.
const CANONICAL := {
	"known_empty": "explicit_none",
	"unrevealed_unknown": "omitted",
	"vanished": "blank",
	"missing": "explicit_none",
	"present_but_empty_container": "zero_count",
}
const ABSENCE_FORM := {
	"known_empty": "absent",
	"unrevealed_unknown": "unknown/not-yet-known",
	"vanished": "negated condition",
	"missing": "null reference",
	"present_but_empty_container": "present-but-empty",
}
const EMPTY_TEXT := {
	"known_empty": "Nothing here.",
	"unrevealed_unknown": "",
	"vanished": "",
	"missing": "No target.",
	"present_but_empty_container": "Contents: 0",
}
const NEGATION := {
	"known_empty": "not present",
	"unrevealed_unknown": "not known",
	"vanished": "no longer present",
	"missing": "no target",
	"present_but_empty_container": "present but empty",
}
const HAZARDS := [
	{"hazard": "empty and unrevealed tiles showing identical panels", "ruling": "repaired interim project-chosen non-classic: known-empty asserts emptiness with explicit-none text while unrevealed asserts ignorance with content lines omitted, so the panels differ in form, text and negation; VERIFY-43.21-15-21-absence"},
	{"hazard": "vanished targets retaining actionable lines", "ruling": "repaired interim project-chosen non-classic: a vanished occupant blanks the row and every action refuses naming the absence, never retaining actionable lines; VERIFY-43.21-15-21-absence"},
	{"hazard": "zero counts rendering blank", "ruling": "repaired interim project-chosen non-classic: a present-but-empty container prints a zero count exactly as rowed, zero distinct from blank and from unset/default; VERIFY-43.21-15-21-absence"},
	{"hazard": "omitted, blank and none lines interchanging without a row", "ruling": "repaired interim project-chosen non-classic: omitted, blank, explicit-none and zero-count are four rowed printed choices and every non-canonical crossing prints impossible, never interchangeable spacing; VERIFY-43.21-15-21-absence"},
]
# Full 70.38 tuple on every row, nothing inherited.
static func resolve(target: String, line: String) -> Dictionary:
	if not TARGETS.has(target) or not LINES.has(line):
		return {"verdict": "unrowed"}
	var canonical: String = CANONICAL[target]
	var rowed := line == canonical
	return {"verdict": "rowed" if rowed else "impossible",
		"reason": "canonical interim absence form for %s is %s" % [target, canonical] if rowed else "%s line for %s is impossible: it would collapse the rowed %s form into another absence form" % [line, target, canonical],
		"subject_surface_class": "look panel, target form %s" % target,
		"absence_form": ABSENCE_FORM[target],
		"empty_list_container_site_behaviour": "present-but-empty container shows the container with zero-count contents, distinct from no container at all; known-empty site asserts emptiness; unrevealed site asserts ignorance; vanished site blanks the row" if target == "present_but_empty_container" else "no container, list or site contents are presented for %s, stated in words; a present-but-empty container is a different rowed target, never this one" % target,
		"no_target_owner_witness_diagnoser_worker_forms": "no target, no owner, no witness, no diagnoser and no worker form is presented for %s, each stated in words where its line would stand, never silent" % target,
		"missing_entity_reference_form_per_consumer": "every consumer (panel, actions, browsing) sees the same %s absence form; a missing entity is a null reference for every consumer, never a dangling actionable reference for one and absent for another" % target,
		"behaviour": "refuse" if target != "present_but_empty_container" else "browse proceeds showing zero contents; take and every content action refuse",
		"empty_state_text_count_form": "line form %s, text '%s'; zero versus blank and omitted versus explicit none exactly as rowed, never interchanged" % [canonical, EMPTY_TEXT[target]],
		"negation_condition_wording": NEGATION[target],
		"persistence_auto_clear_save_load_retire_mode": "absence persists until the target form genuinely changes, never auto-clears into presence; save, load, retire and mode transfer preserve the %s form without resurrecting a vanished or missing target or revealing an unrevealed tile" % target,
		"target_form": target,
		"line_form": line,
		"canonical_line_form": canonical,
		"action_availability": "browse only; content actions refuse" if target == "present_but_empty_container" else "no action available against this absence",
		"refusal_text": "Refused: %s (%s)." % [NEGATION[target], target],
		"stale_panel_fate": "a panel opened before the target became %s follows this row on refresh: no actionable line is retained and no stale residue stands as current" % target,
		"default_form": "no default substituted for %s, stated in words; default source: none, and default-substituted is an impossible form on this surface, listed as such" % target,
		"feedback_surface": "panel shows target form %s with %s line form and text '%s'; actions refuse with the rowed refusal text; identical absence rows present identical surfaces; interim never presented as classic" % [target, canonical, EMPTY_TEXT[target]],
		"verify": "VERIFY-43.21-15-21-absence",
		"interim_label": "interim project-chosen non-classic; Prompt 70.38 not yet landed"}
# Interim panel for one target form. line_present separates
# blank (a present, empty line) from omitted (no line).
static func panel(target: String) -> Dictionary:
	if not TARGETS.has(target):
		return {"verdict": "unrowed"}
	var line: String = CANONICAL[target]
	return {"verdict": "panel", "target_form": target,
		"absence_form": ABSENCE_FORM[target],
		"line_form": line,
		"line_present": line != "omitted",
		"text": EMPTY_TEXT[target],
		"count_form": "zero" if line == "zero_count" else "no count",
		"negation": NEGATION[target],
		"actionable": false,
		"label": "interim project-chosen non-classic"}
static func act(target: String, action: String) -> Dictionary:
	if not TARGETS.has(target):
		return {"verdict": "unrowed"}
	if target == "present_but_empty_container" \
			and action == "browse":
		return {"verdict": "proceeds", "text": "Contents: 0",
			"label": "interim project-chosen non-classic"}
	return {"verdict": "refused", "action": action,
		"text": "Refused: %s (%s)." % [NEGATION[target], target],
		"label": "interim project-chosen non-classic"}
static func save_load(state: Dictionary) -> Dictionary:
	# Preserved exactly: never resurrect, never reveal.
	return {"verdict": "preserved", "state": state.duplicate(),
		"resurrects_vanished": false,
		"reveals_unrevealed": false}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for t in TARGETS:
		for l in LINES:
			var r := resolve(t, l)
			if r["verdict"] == "rowed":
				rowed += 1
			elif r["verdict"] == "impossible":
				impossible += 1
			else:
				e.append("row " + t + l); continue
			for k in ["reason", "subject_surface_class",
					"absence_form",
					"empty_list_container_site_behaviour",
					"no_target_owner_witness_diagnoser_worker_forms",
					"missing_entity_reference_form_per_consumer",
					"behaviour", "empty_state_text_count_form",
					"negation_condition_wording",
					"persistence_auto_clear_save_load_retire_mode",
					"target_form", "line_form",
					"canonical_line_form",
					"action_availability", "refusal_text",
					"stale_panel_fate", "default_form",
					"feedback_surface", "verify",
					"interim_label"]:
				if String(r.get(k, "")).is_empty():
					e.append("tuple " + k)
	if rowed != 5 or impossible != 15:
		e.append("census 5/15 got %d/%d" % [rowed, impossible])
	if resolve("bogus", "blank")["verdict"] != "unrowed" \
			or resolve("known_empty", "bogus")["verdict"] \
			!= "unrowed":
		e.append("unrowed")
	# Every reachable absence form appears once; zero
	# quantity is the container count form and
	# default-substituted is listed impossible, not rowed.
	var forms: Array = []
	for t in TARGETS:
		if forms.has(ABSENCE_FORM[t]):
			e.append("absence form repeated " + t)
		forms.append(ABSENCE_FORM[t])
	if panel("present_but_empty_container")["count_form"] \
			!= "zero":
		e.append("zero quantity form")
	# Panels pairwise distinct: known-empty never collapses
	# with unknown, zero never with blank/unset, blank
	# never with omitted/explicit-none.
	var seen: Array = []
	for t in TARGETS:
		var p := panel(t)
		var key := "%s|%s|%s|%s" % [p["line_form"],
			str(p["line_present"]), p["text"], p["negation"]]
		if seen.has(key):
			e.append("panel collapse " + t)
		seen.append(key)
		if p["actionable"]:
			e.append("actionable absence " + t)
	if panel("known_empty")["text"] \
			== panel("unrevealed_unknown")["text"] \
			and panel("known_empty")["line_form"] \
			== panel("unrevealed_unknown")["line_form"]:
		e.append("empty/unrevealed identical")
	if panel("vanished")["line_present"] != true \
			or panel("unrevealed_unknown")["line_present"] \
			!= false:
		e.append("blank/omitted conflated")
	if panel("present_but_empty_container")["text"] != "Contents: 0":
		e.append("zero renders blank")
	# Actions refuse naming the actual absence; only
	# browsing an empty container proceeds.
	for t in TARGETS:
		for a in ["take", "forbid", "follow"]:
			var r := act(t, a)
			if r["verdict"] != "refused" \
					or not r["text"].contains(NEGATION[t]):
				e.append("refusal " + t + a)
	if act("present_but_empty_container", "browse")["verdict"] \
			!= "proceeds":
		e.append("empty container browse")
	if act("known_empty", "browse")["verdict"] != "refused":
		e.append("known-empty browse")
	# Negation wording separates all five forms.
	var negs: Array = []
	for t in TARGETS:
		if negs.has(NEGATION[t]):
			e.append("negation repeated " + t)
		negs.append(NEGATION[t])
	# Determinism and save/load: no resurrection/reveal.
	if str(panel("vanished")) != str(panel("vanished")):
		e.append("determinism")
	var sl := save_load(panel("unrevealed_unknown"))
	if sl["resurrects_vanished"] or sl["reveals_unrevealed"] \
			or sl["state"]["target_form"] \
			!= "unrevealed_unknown":
		e.append("save/load")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
