class_name CoreAbsenceRecord
extends RefCounted

## Prompt 1.7 sole owner: core absence record - absent,
## present-but-empty, zero quantity, null reference, unknown /
## not-yet-known, negated condition and default-substituted
## forms. Host Prompt 1.6 cited, not restated; neighbours 1.5,
## 70.37 and 8.8 cited, not re-audited. Absence records use the
## single template owned by Prompt 70.38 (a-N36), cited, never
## redefined; not landed, so rows are labelled interim and
## report PARTIAL naming 70.38. Registers 140.23/444.20 cited
## by label only.
## VERIFY-43.15-1-7-absence carried un-baked: no classic
## absence form, empty/zero/null/default value, negation
## wording or empty-state text/behaviour is claimed. Genuine
## evidence checked 2026-12-19: init/interface text names
## EMPTY_CONTAINER / BANDIT_EMPTY_CONTAINER announcements and
## NONE tokens (AUTOSAVE:NONE, STOCKPILE_NONE) but no general
## absence rule; staged genuine 20.12 showed absent save =
## Start Playing entry absent entirely with no message. Every
## ruling below is interim, project-chosen, non-classic while
## that row is open.
##
## Rulings (interim, hazards REPAIRED, labelled non-classic):
## the seven forms never collapse: absent = no slot/subject;
## present_but_empty = present container, no members; zero =
## present quantity 0; null_reference = present slot, no
## target; unknown = may exist, not yet known (never
## known-empty); negated = condition evaluated false, wording
## states what is not present/known/matching/permitted;
## default_substituted = value from a named source, always
## marked default, never presented as authored/present.
## Placeholders are flagged and never masquerade as real
## entities/values. Refuse, no-op, wait, cancel, default and
## placeholder are distinct behaviours. Blank, omitted and
## explicit-none count/text forms are distinct unless a row
## equates them. Save/load/retire/mode transfer preserve form:
## unknown stays unknown, default stays default, zero stays
## zero; reload never authors knowledge or values. Identical
## absence shapes behave/render identically across surfaces
## because ruling is a pure function of (class, form).

const TEMPLATE_OWNER := "Prompt 70.38"
const VERIFY_ROW := "VERIFY-43.15-1-7-absence"
const LABEL := "interim project-chosen non-classic"
const CLASSES := ["entity", "quantity", "container_list", "reference", "condition", "text"]
const FORMS := ["absent", "present_but_empty", "zero", "null_reference", "unknown", "negated", "default_substituted"]


static func _impossible(cls: String, form: String) -> bool:
	match form:
		"present_but_empty":
			return cls != "container_list" and cls != "text"
		"zero":
			return cls != "quantity"
		"null_reference":
			return cls != "reference" and cls != "entity"
		"negated":
			return cls != "condition"
	return false


static func _behaviour(cls: String, form: String) -> String:
	if _impossible(cls, form):
		return "none: impossible combination"
	match form:
		"absent":
			return "refuse: no slot or subject exists to act on"
		"present_but_empty":
			return "no-op: present container/list, nothing to take"
		"zero":
			return "no-op: present quantity is exactly 0"
		"null_reference":
			return "cancel: slot present, target none, stated"
		"unknown":
			return "wait: may exist, not yet known, never treated as empty"
		"negated":
			return "refuse: condition evaluated false, negation stated"
		"default_substituted":
			return "default: named-source value, marked default"
	return ""


static func _text_form(cls: String, form: String) -> String:
	if _impossible(cls, form):
		return "none: impossible combination"
	match form:
		"absent":
			return "omitted: no row, no blank, no explicit none"
		"present_but_empty":
			return "explicit none: present, count 0 members"
		"zero":
			return "explicit zero: numeral 0, never blank"
		"null_reference":
			return "explicit none target, slot shown"
		"unknown":
			return "unknown marker, never blank or zero"
		"negated":
			return "negation wording: not present/known/matching/permitted as rowed"
		"default_substituted":
			return "value shown marked as default with named source"
	return ""


static func census() -> Array:
	var rows := []
	for cls in CLASSES:
		for form in FORMS:
			var impossible := _impossible(cls, form)
			rows.append({
				"subject_class": cls, "absence_form": form,
				"impossible": impossible,
				"empty_behaviour": _behaviour(cls, form),
				"no_target_owner_witness": "none stated in words" if form in ["absent", "null_reference", "unknown"] else "not applicable, stated",
				"missing_reference_form": "form named per consumer, never blank" if not impossible else "none: impossible",
				"behaviour": _behaviour(cls, form),
				"empty_state_text_count": _text_form(cls, form),
				"negation_wording": "not present / not known / not matching / not permitted, per row" if form == "negated" else "not a negation, stated",
				"default_source": "named source required, marked default" if form == "default_substituted" else "no default, stated",
				"placeholder": "flagged placeholder, never a real entity/value" if form == "unknown" else "no placeholder, stated",
				"persistence": "form preserved across save/load/retire/mode transfer; unknown never becomes known-empty, default never becomes authored",
				"distinction": "distinct from every neighbouring form; no shared behaviour/rendering unless row equates",
				"verify_row": VERIFY_ROW, "template_owner": TEMPLATE_OWNER,
				"label": LABEL,
			})
	return rows


## Record one absence. Refuses unrowed/impossible forms and
## defaults without a named source; never collapses forms.
static func record(cls: String, form: String, default_source: String = "", placeholder: bool = false) -> Dictionary:
	if cls not in CLASSES or form not in FORMS:
		return {"ok": false, "reason": "unrowed absence form refused"}
	if _impossible(cls, form):
		return {"ok": false, "reason": "impossible combination refused"}
	if form == "default_substituted" and default_source == "":
		return {"ok": false, "reason": "default without named source refused"}
	if placeholder and form != "unknown":
		return {"ok": false, "reason": "placeholder only for unknown, flagged"}
	return {"ok": true, "subject_class": cls, "absence_form": form,
		"behaviour": _behaviour(cls, form), "text_form": _text_form(cls, form),
		"default_source": default_source, "is_default": form == "default_substituted",
		"placeholder": placeholder, "label": LABEL, "verify_row": VERIFY_ROW}


static func render(rec: Dictionary) -> String:
	if not rec.get("ok", false):
		return ""
	match rec["absence_form"]:
		"absent":
			return ""
		"present_but_empty":
			return "None"
		"zero":
			return "0"
		"null_reference":
			return "None"
		"unknown":
			return "Unknown"
		"negated":
			return "Not present"
		"default_substituted":
			return "(default: %s)" % rec["default_source"]
	return ""


static func serialize(rec: Dictionary) -> Dictionary:
	return rec.duplicate(true)


static func deserialize(data: Dictionary) -> Dictionary:
	# Form preserved verbatim; forged collapse refused.
	var r := record(String(data.get("subject_class", "")), String(data.get("absence_form", "")),
		String(data.get("default_source", "")), bool(data.get("placeholder", false)))
	if not r["ok"]:
		return r
	if bool(data.get("is_default", false)) != (r["absence_form"] == "default_substituted"):
		return {"ok": false, "reason": "forged default marking refused"}
	return r
