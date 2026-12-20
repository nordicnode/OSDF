class_name ReportPropertyCrime
extends RefCounted
## Prompt 13.17 sole owner: property-crime reports -- victim, owner,
## possessor and accusation entitlement. Cites 13.11 report
## generation/naming/zoom, 12.31 report entitlement, 68.11 alias
## naming, 20.22 ownership template and 14.36 commit order; none
## restated. No live consumers rewired, no screen changed.
## Genuine evidence first: announcements.txt 339 tokens; the only
## classic property-crime surface is four witness announcement types
## :339-342 CRIME_WITNESS_HANDOFF/STOLEN/ITEM_MOVED/ITEM_MISSING, all
## A_D:D_D:BOX:P:R. OWNER appears only for pets :256-257
## PET_LOSES_DEAD_OWNER/PET_ADOPTS_OWNER. Theft/vandalism/trespassing
## are entity ethics (entity_default.txt:310-312 VANDALISM/
## TRESPASSING/THEFT PUNISH_SERIOUS), not report classes.
## interface.txt :1099 D_REPORTS KEY:r, :2184 JUSTICE_INTERROGATE
## KEY:i, :2186 JUSTICE_COUNTERINTELLIGENCE KEY:c; conviction/
## interrogation live on the justice screen (capture 50: Enter:
## Convict, i: Interrogate, c: Counterintelligence, Tab: View cold
## cases), not in reports. Zero possessor/custodian/claimant/accus/
## convict tokens in genuine announcements/interface text: no
## report-side accusation right, owner-naming ceiling, zoom
## entitlement or owner/possessor/custodian/claimant tuple is
## evidenced; receiving stolen goods, unlawful use, unlawful
## destruction and lawful seizure have no announcement type.
## Interim rows candidate/project-chosen/non-classic, PARTIAL naming
## VERIFY-33.4-property-crime-report-roles,
## VERIFY-114-01-F18-13-17-property-crime.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-114-01-F18-13-17-property-crime"
const SPEC_VERIFY := "VERIFY-33.4-property-crime-report-roles"
const GENUINE := {"token_count_339": true, "four_crime_witness_types_box_p_r": true, "owner_pets_only": true, "theft_vandalism_trespassing_ethics_only": true, "justice_screen_convict_interrogate": true, "reports_bind": true, "report_accusation_right_evidenced": false, "owner_naming_ceiling_evidenced": false, "property_zoom_entitlement_evidenced": false, "ownership_tuple_evidenced": false, "receiving_stolen_goods_class_evidenced": false, "unlawful_use_class_evidenced": false, "unlawful_destruction_class_evidenced": false, "lawful_seizure_class_evidenced": false}
## The four classic witness types, and only these, ruled classic.
const CLASSIC_TYPES := ["CRIME_WITNESS_HANDOFF", "CRIME_WITNESS_STOLEN", "CRIME_WITNESS_ITEM_MOVED", "CRIME_WITNESS_ITEM_MISSING"]
## Non-classic inventions, refused as classic report classes interim.
const NON_CLASSIC := ["receiving_stolen_goods", "unlawful_use", "unlawful_destruction", "lawful_seizure"]
const EVENTS := ["witnessed_taking", "unwitnessed_taking", "discovery", "accusation", "accusation_expiry"]
## Rights bundle interim per actor class: accuse, zoom, name the
## owner, name the possessor and act on the report each granted or
## refused separately, never one blanket usable flag. Conviction is
## never a report right; it stays on the justice screen.
const RIGHTS := {
	"player": {"accuse": false, "zoom": false, "name_owner": false, "name_possessor": false, "act": false, "note": "no report-side rights evidenced; justice screen cited interim"},
	"victim_owner": {"accuse": false, "zoom": false, "name_owner": false, "name_possessor": false, "act": false, "note": "victim status alone grants no report right interim"},
	"possessor": {"accuse": false, "zoom": false, "name_owner": false, "name_possessor": false, "act": false, "note": "possession is never ownership interim"},
	"custodian": {"accuse": false, "zoom": false, "name_owner": false, "name_possessor": false, "act": false, "note": "custody alone never changes title interim"},
	"claimant": {"accuse": false, "zoom": false, "name_owner": false, "name_possessor": false, "act": false, "note": "claim alone never changes title interim"},
	"accused": {"accuse": false, "zoom": false, "name_owner": false, "name_possessor": false, "act": false, "note": "accusation presentation only, conviction on justice screen interim"},
	"witness": {"accuse": false, "zoom": false, "name_owner": false, "name_possessor": false, "act": false, "note": "witness announcement only interim"},
}
## Hazard rulings interim, printed, never silently preserved or fixed.
const HAZARDS := {
	"report_names_unlearned_owner": "repaired interim",
	"custody_treated_as_theft": "repaired interim",
	"accusation_against_lawful_transfer": "repaired interim",
	"possession_read_as_ownership": "repaired interim",
	"contested_property_shown_as_fortress_property": "repaired interim",
	"conviction_ruled_in_reports": "repaired interim",
}
## One census row interim: classic type crossed with event, owner
## before/after by kind (explicitly none/contested where so), title
## verdict, dispute state and observable form. Title never moves on
## taking, discovery or accusation interim; custody or claim alone
## never changes title; contested property is never presented as
## unqualified fortress property.
static func row(type: String, event: String) -> Dictionary:
	if NON_CLASSIC.has(type):
		return {"ok": false, "classic": false, "label": LABEL, "verify": VERIFY}
	if not CLASSIC_TYPES.has(type) or not EVENTS.has(event):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var owner_before := "owner kind/identity as learned, else explicitly none interim"
	var owner_after := owner_before
	var dispute := "none interim"
	var form := "witness announcement BOX:P:R, naming ceiling interim"
	match event:
		"unwitnessed_taking":
			form = "no witness announcement until discovery interim"
		"discovery":
			form = "item-missing/moved witness form interim"
		"accusation":
			dispute = "contested interim, resolution on justice screen cited"
			form = "accusation presentation only, no report conviction interim"
		"accusation_expiry":
			dispute = "expired interim, title unchanged"
			form = "cold-case trace on justice screen cited interim"
	return {"ok": true, "classic": true, "type": type, "event": event, "owner_before": owner_before, "owner_after": owner_after, "title_moves": false, "transfer_trigger": "none interim, title does not move", "dispute": dispute, "resolution": "justice screen convict/interrogate cited interim", "form": form, "zoom": "no property zoom entitlement evidenced interim", "label": LABEL, "verify": VERIFY}
static func rights(actor: String) -> Dictionary:
	if not RIGHTS.has(actor):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var r: Dictionary = RIGHTS[actor].duplicate()
	r["ok"] = true
	r["actor"] = actor
	r["convict_in_reports"] = false
	r["label"] = LABEL
	r["verify"] = VERIFY
	return r
## Assess a case interim. Case keys: type, lawful_transfer,
## custody_only, owner_learned, owner_name, possessor_name,
## contested. A lawful transfer is never accused, custody alone is
## never theft, an unlearned owner is never named, and contested
## property is never shown as unqualified fortress property.
static func assess(c: Dictionary) -> Dictionary:
	var type := String(c.get("type", ""))
	if NON_CLASSIC.has(type):
		return {"ok": false, "classic": false, "label": LABEL, "verify": VERIFY}
	if not CLASSIC_TYPES.has(type):
		return {"ok": false, "label": LABEL, "verify": VERIFY}
	var accusation := true
	if bool(c.get("lawful_transfer", false)):
		accusation = false
	if bool(c.get("custody_only", false)):
		accusation = false
	var owner_shown := "owner not learned interim"
	if bool(c.get("owner_learned", false)) and String(c.get("owner_name", "")) != "":
		owner_shown = String(c["owner_name"])
	var property_form := "property interim"
	if bool(c.get("contested", false)):
		property_form = "contested property interim"
	return {"ok": true, "classic": true, "type": type, "accusation_allowed": accusation, "owner_shown": owner_shown, "possessor_shown": String(c.get("possessor_name", "")), "property_form": property_form, "title_moves": false, "convict_in_reports": false, "label": LABEL, "verify": VERIFY}
static func census() -> Dictionary:
	return {"classic_types": CLASSIC_TYPES.size(), "events": EVENTS.size(), "rows": CLASSIC_TYPES.size() * EVENTS.size(), "actors": RIGHTS.size(), "hazards": HAZARDS.size(), "genuine_pins": 6, "unevidenced": 8, "label": LABEL, "verify": VERIFY}
