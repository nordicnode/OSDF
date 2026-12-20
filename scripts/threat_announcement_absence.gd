class_name ThreatAnnouncementAbsence
extends RefCounted
## Prompt 12.64 - Threat and
## announcement absence: no active
## threat, zero-force remainder and
## empty queues. SOLE OWNER of the
## absence layer host 12.63 leaves
## unruled; host cited, restated
## none. Neighbours 12.61, 12.62,
## 8.8 cited, never re-audited.
## Template 70.38 cited, never
## redefined. Registers
## 140.23/444.20 by label only.
## Genuine evidence first:
## announcements.txt 339 tokens,
## AMBUSH family :64-78 A_D:D_D:P:R,
## :66 AMBUSH_HERO also BOX,
## :106 MEGABEAST_ARRIVAL BOX:P:R,
## :145/:146 NIGHT_ATTACK_STARTS/
## ENDS BOX only, :159 UNDEAD_ATTACK
## BOX:P:R; no siege, absence,
## empty-queue, negation or
## auto-clear class in the 339
## types, siege is a header word
## (capture 11 SIEGE). interface.txt
## alert binds :1129-1140
## D_MILITARY_ALERTS*, burrow binds
## :1311-1332. Capture
## 28-military-alerts viewed:
## "Inactive: no squads, no burrow
## restrictions", "Civilian alert:
## Shltr Alrt", "Shelter Alert
## [CIV]", Shelter burrow: civilian
## alert is player-set. SIEGE
## header clearing, empty log form,
## absence wording beyond that one
## line, witnessless alert fate and
## persistence unevidenced; no
## remembered classic absence
## behaviour baked. PARTIAL naming
## 70.38 and
## VERIFY-43.18-12-64-absence.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-43.18-12-64-absence"
const GENUINE := {
	"token_count_339": true,
	"ambush_family_token": true,
	"megabeast_arrival_token": true,
	"night_attack_tokens": true,
	"undead_attack_token": true,
	"alert_binds_evidenced": true,
	"burrow_binds_evidenced": true,
	"civilian_alert_player_set": true,
	"inactive_absence_wording": true,
	"siege_header_word": true,
	"siege_announcement_class_evidenced": false,
	"absence_class_evidenced": false,
	"empty_queue_class_evidenced": false,
	"negation_wording_evidenced": false,
	"siege_header_clearing_evidenced": false,
	"empty_log_form_evidenced": false,
	"witnessless_alert_fate_evidenced": false,
	"absence_persistence_evidenced": false,
	"alert_auto_clear_evidenced": false,
}
const SURFACES := ["threat_state",
	"force_roster", "announcement_log",
	"alert_condition"]
const FORMS := ["none_active",
	"zero_remaining", "empty_queue",
	"no_witness_target",
	"unknown_withheld"]
const REACHABLE := {
	"threat_state": ["none_active",
		"zero_remaining",
		"unknown_withheld"],
	"force_roster": ["none_active",
		"zero_remaining",
		"unknown_withheld"],
	"announcement_log": ["empty_queue",
		"unknown_withheld"],
	"alert_condition": ["none_active",
		"no_witness_target",
		"unknown_withheld"],
}
const HAZARDS := {
	"zero_force_retains_siege": "repaired interim: zero-force remainder clears SIEGE header at last exit or death interim, never retains siege state; faithful candidate classic retained siege state VERIFY-flagged",
	"empty_queue_stale": "repaired interim: empty announcement log shows no lines and never replays stale announcements interim; faithful candidate classic stale replay VERIFY-flagged",
	"unknown_renders_none": "repaired interim: unknown or withheld threat never renders as safety and never claims none interim, internal state distinct from known-empty; faithful candidate classic unknown as none VERIFY-flagged",
	"witnessless_alert_invents_witness": "repaired interim: alert with no witness or target is suppressed interim, no witness or target invented; faithful candidate classic invented witness VERIFY-flagged",
}

static func row(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var reach: bool = REACHABLE[surface].has(form)
	return {"ok": true,
		"key": surface + "__" + form,
		"reachable": reach,
		"impossible": not reach,
		"subject_surface": surface,
		"absence_form": _form(form, reach),
		"empty_behaviour": _empty(surface, form, reach),
		"no_target_forms": _no_target(surface, form, reach),
		"missing_reference": "missing entity reference per consumer interim: header, roster, log and alert consumers read rowed absence form interim, never a dangling threat, witness or announcement reference interim",
		"behaviour": _behaviour(surface, form, reach),
		"empty_text_count": _text(surface, form, reach),
		"negation_wording": "negation wording interim project-chosen non-classic: not besieged and not alerted never presented as classic interim; only evidenced absence wording Inactive: no squads, no burrow restrictions interim",
		"persistence": "absence persists auto-clears and survives save load retire mode transfer as rowed interim, without reload reviving zero-force threat or clearing withheld threat into none interim",
		"alert_fate": "civilian alert player-set interim: never auto-clears on threat absence interim, cleared alert and never-raised alert keep distinct history interim",
		"announcement": "no absence announcement interim: no all-clear line invented interim, empty log replays nothing interim",
		"auto_clear": _auto_clear(surface, form, reach),
		"template": "70.38 cited, never redefined interim; host 12.63 cited; 12.61/12.62/8.8 neighbours; registers 140.23/444.20 by label",
		"label": LABEL, "verify": VERIFY}

static func _form(form: String,
		reach: bool) -> String:
	if not reach:
		return "impossible combination printed interim: form does not apply to this surface interim, no fields inherited interim"
	match form:
		"none_active":
			return "absent interim: no threat or alert ever active interim, distinct from zero remainder and unknown interim"
		"zero_remaining":
			return "zero quantity interim: threat reduced to zero-force remainder interim, distinct from never active and unset default interim"
		"empty_queue":
			return "present-but-empty interim: announcement log exists and is known-empty interim, distinct from unknown interim"
		"no_witness_target":
			return "null reference interim: alert condition with no witness and no target interim, neither invented interim"
		_:
			return "unknown not-yet-known interim: threat existence withheld interim, never known-empty interim"

static func _empty(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no empty behaviour inherited interim"
	if surface == "announcement_log":
		return "empty log behaviour interim: no lines shown, no stale replay, emptiness clears only on new announcement interim"
	if form == "zero_remaining":
		return "zero roster behaviour interim: roster present with zero members interim, count zero explicit internally interim"
	return "empty behaviour interim: surface present, absence form rowed, no placeholder threat or witness interim"

static func _no_target(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no-target form not inherited interim"
	if form == "no_witness_target":
		return "no witness no target interim: alert suppressed interim, diagnoser worker owner forms stated absent in words interim"
	return "no target owner witness default stated in words where ruled interim; default source named player-set alert or rowed absence interim, never presented as present value interim"

static func _behaviour(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: behaviour refuse interim, combination never constructed interim"
	match form:
		"none_active":
			return "no-op interim: nothing shown, no safety claim, civilian alert unchanged interim"
		"zero_remaining":
			return "default interim: SIEGE header clears at last member exit or death interim, civilian alert unchanged interim"
		"empty_queue":
			return "no-op interim: empty log waits for new announcement interim, stale lines never replay interim"
		"no_witness_target":
			return "refuse interim: witnessless alert suppressed interim, no witness invented interim"
		_:
			return "wait interim: withheld threat renders no safety claim interim, absence neither confirms nor denies interim"

static func _text(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no empty-state text inherited interim"
	if surface == "alert_condition" \
			and form == "none_active":
		return "evidenced wording interim: Inactive: no squads, no burrow restrictions; cleared alert history distinct from never-raised interim"
	if surface == "announcement_log":
		return "empty-state text no-evidence interim: blank log interim project-chosen non-classic, count omitted interim, never explicit none claimed classic interim"
	return "empty-state text interim: blank header or roster interim project-chosen non-classic, zero distinct from blank and omitted interim"

static func _auto_clear(surface: String,
		form: String, reach: bool) -> String:
	if not reach:
		return "impossible interim: no auto-clear inherited interim"
	if form == "zero_remaining":
		return "auto-clear interim: last invader exit or death clears SIEGE header even while surface unviewed interim, replaced by blank header interim, civilian alert never auto-clears interim"
	if form == "empty_queue":
		return "auto-clear interim: new announcement clears queue emptiness interim, replaced by that line interim, even while log unviewed interim"
	return "no auto-clear interim: absence ends only on rowed arrival witness or player alert change interim, unviewed arrival still rowed interim"

static func census() -> Dictionary:
	var reach := 0
	for s in SURFACES:
		reach += REACHABLE[s].size()
	return {"rows": SURFACES.size() \
			* FORMS.size(),
		"reachable": reach,
		"impossible": SURFACES.size() \
			* FORMS.size() - reach,
		"hazards": HAZARDS.size(),
		"label": LABEL, "verify": VERIFY}

static func evaluate(surface: String,
		form: String) -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not REACHABLE[surface].has(form):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "surface": surface,
		"form": form,
		"siege_header": false,
		"civilian_alert_unchanged": true,
		"civilian_alert_auto_clears": false,
		"renders_safety": false,
		"claims_none": form != "unknown_withheld",
		"known_empty": form in ["none_active",
			"zero_remaining", "empty_queue"],
		"unknown": form == "unknown_withheld",
		"stale_replay": false,
		"invented_witness": false,
		"all_clear_announced": false,
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
