class_name CancellationAgency
extends RefCounted
## Prompt 12.46 — Cancellation agency:
## refuser, revoker, preemptor and retry
## ownership. SOLE OWNER of cancellation
## agency and retry ownership for parents
## 1-70. 12.30 keeps reason classes and
## backoff periods; 12.39 the player-visible
## reporter; 12.43 material recovery; 12.44
## threat response; timing/cadence/tie-break/
## deferral/order acceptance cite 14.29-14.33;
## agency register/preemption 140.12 and
## 88.8; matrix 177.12; ladder/register
## 218.47 and 284.33; cadence register
## 286.14; intent/ladder 379.5 and 373.8;
## observable intent fields 16.11. All
## cited, never restated.
## Genuine evidence first: announcements.txt
## :117 [CANCEL_JOB:A_D:D_D] display only, no
## pause/recenter/BOX; :62 DIG_CANCEL_WARM
## and :63 DIG_CANCEL_DAMP A_D:D_D:P:R
## separate pausing classes; capture
## 16-announcements line form "<name>,
## <profession> cancels <job>: <reason>."
## with x395 and x20 counted repeats for one
## reporter. Agency class, retry ownership,
## re-offer scope and backoff binding
## unevidenced; agency is not distinguished
## in the genuine message.
## PARTIAL under VERIFY-31.3-cancellation-agency.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-31.3-cancellation-agency"
const KEYS := ["unreachable_path",
	"dangerous_terrain", "material_missing",
	"material_forbidden", "worker_unavailable",
	"order_withdrawn", "designation_removed",
	"building_destroyed", "need_preemption",
	"mood_preemption", "military_preemption",
	"threat_preemption"]
const GENUINE := {
	"cancel_job_display_only": true,
	"dig_cancel_warm_damp_pause_recenter": true,
	"reporter_names_worker_job_reason": true,
	"repeats_aggregated_xn": true,
	"agency_distinguished_in_message": false,
	"agency_class_evidenced": false,
	"retry_ownership_evidenced": false,
	"backoff_binding_evidenced": false,
	"re_offer_scope_evidenced": false,
}
# Interim agency table. Reason classes cite
# 12.30; a class arising from two agencies
# gets two rows split by condition. Every
# row prints the full tuple: agency, intent
# fate, retry decider, eligibility re-check,
# backoff scope citing 12.30 periods, and
# reporting citing 12.39. Partial work and
# carried materials cite 12.43.
const ELIGIBILITY := "labour permission, burrow/alert restriction, military state and mood state all re-checked at retry interim; retry never widens eligibility, no gate waived interim; equal candidates break only by 14.31 cited, stable worker id interim"
const REPORTING := "genuine CANCEL_JOB line '<name>, <profession> cancels <job>: <reason>.' per 12.39 cited, repeats aggregated x<N> interim; agency class not distinguished in the message, absence printed; intent fields under 16.11 cited"
const ROWS := {
	"unreachable_path": ["worker_refusing",
		"job returns to pool, re-offered to any eligible worker interim; carried materials per 12.43 cited",
		"pool at re-scan cadence 14.30 cited interim",
		"backoff binds refusing worker for this job only interim, periods per 12.30 cited; other eligible workers may take it; expiry with blocker holding re-cancels with fresh backoff interim; successive refusals never change job fate interim"],
	"dangerous_terrain": ["worker_refusing",
		"job returns to pool, re-offered to any eligible worker interim; carried materials per 12.43 cited",
		"pool at re-scan cadence 14.30 cited interim",
		"backoff binds refusing worker for this job only interim, periods per 12.30 cited; expiry with danger holding re-cancels fresh interim; successive refusals never escalate interim"],
	"material_missing": ["worker_refusing",
		"job returns to pool interim; substitution and material fate per 12.43 cited",
		"pool at re-scan cadence 14.30 cited interim",
		"backoff binds the job interim as printed row authorising job scope, periods per 12.30 cited, because the blocker is material not worker; expiry with material still missing re-cancels fresh interim"],
	"material_forbidden": ["worker_refusing",
		"job returns to pool interim; protected material never consumed per 12.43 cited",
		"pool at re-scan cadence 14.30 cited interim",
		"backoff binds the job interim as printed row authorising job scope, periods per 12.30 cited; unforbidding clears the blocker interim; expiry still forbidden re-cancels fresh interim"],
	"worker_unavailable": ["system_revoking",
		"assignment revoked interim; job returns to pool for any eligible worker interim; carried materials per 12.43 cited",
		"pool at re-scan cadence 14.30 cited interim",
		"no refusal backoff interim; unavailable worker simply ineligible until available interim; periods if any per 12.30 cited"],
	"order_withdrawn": ["system_revoking",
		"intent lapses interim; only original order-giver re-issuing revives it interim; partial work and materials per 12.43 cited",
		"player by re-issue interim; no pool re-offer interim",
		"no backoff binds interim; re-issue is a fresh order interim"],
	"designation_removed": ["system_revoking",
		"intent lapses interim; only re-designation revives it interim; partial work per 12.43 cited",
		"player by re-designation interim; no pool re-offer interim",
		"no backoff binds interim; re-designation is a fresh order interim"],
	"building_destroyed": ["system_revoking",
		"intent lapses interim; rebuilding plus re-issue revives it interim; materials per 12.43 cited",
		"player by re-issue interim; no pool re-offer interim",
		"no backoff binds interim; no retry against a destroyed building interim"],
	"need_preemption": ["third_party_preempting",
		"worker keeps no claim interim; job returns to pool interim; intent transfers to the need intent interim",
		"pool at re-scan cadence 14.30 cited interim",
		"no refusal backoff interim, preemption is not refusal; same worker may re-take after need ends interim"],
	"mood_preemption": ["third_party_preempting",
		"job returns to pool interim per 12.45 cited; intent transfers to the mood interim",
		"pool at re-scan cadence 14.30 cited interim",
		"no refusal backoff interim; moody worker ineligible while mood holds interim"],
	"military_preemption": ["third_party_preempting",
		"job returns to pool interim; intent transfers to the military order interim",
		"pool at re-scan cadence 14.30 cited interim",
		"no refusal backoff interim; ordered worker ineligible while order holds interim"],
	"threat_preemption": ["third_party_preempting",
		"job returns to pool interim per 12.44 cited; intent transfers to flight interim",
		"pool at re-scan cadence 14.30 cited interim",
		"threat-interrupt backoff per 12.30 cited binds the job interim as printed row authorising job scope; expiry with threat holding re-cancels fresh interim"],
}
# Faithful-versus-repaired hazard rows interim,
# labelled project-chosen non-classic while the
# VERIFY row is open.
const HAZARDS := {
	"per_worker_sulk_timer": "repaired interim: worker refusal binds that worker only, job re-offered; faithful candidate global job lock from one refusal VERIFY-flagged",
	"agency_invisible_to_player": "faithful-preserved candidate interim: genuine line never distinguishes refuser, revoker or preemptor; repaired candidate agency-distinguishing reporter VERIFY-flagged",
}

static func row(key: String) -> Dictionary:
	if not ROWS.has(key):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	var r: Array = ROWS[key]
	return {"ok": true, "key": key,
		"agency": r[0], "intent_fate": r[1],
		"retry_decider": r[2],
		"eligibility": ELIGIBILITY,
		"backoff_scope": r[3],
		"reporting": REPORTING,
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var out: Array = []
	for key in KEYS:
		out.append(row(key))
	return out

# Retry ownership interim: pool rows re-offer
# only to workers passing every original gate;
# lapsed rows refuse pool retry outright. Equal
# eligible candidates break only by 14.31 cited,
# here stable worker id, never iteration order.
static func retry(key: String,
		candidates: Array) -> Dictionary:
	var r := row(key)
	if not r["ok"]:
		return r
	if String(r["retry_decider"]).find(
			"player by") >= 0:
		return {"ok": true, "key": key,
			"agency": r["agency"],
			"winner": -1,
			"verdict": "intent lapsed interim; player re-issue only, no pool retry interim",
			"label": LABEL, "verify": VERIFY}
	var best := -1
	for c in candidates:
		if not bool(c.get("labour", false)):
			continue
		if not bool(c.get("burrow_ok", false)):
			continue
		if bool(c.get("military_ordered", false)):
			continue
		if bool(c.get("moody", false)):
			continue
		var wid := int(c.get("id", -1))
		if wid < 0:
			continue
		if best < 0 or wid < best:
			best = wid
	return {"ok": true, "key": key,
		"agency": r["agency"], "winner": best,
		"verdict": "pool re-offer interim; eligibility fully re-checked, never widened interim" if best >= 0 else "no eligible worker interim; job waits in pool interim",
		"tie_break": "14.31 cited interim; equal candidates by stable worker id interim",
		"label": LABEL, "verify": VERIFY}

static func hazard(name: String) -> Dictionary:
	if not HAZARDS.has(name):
		return {"ok": false, "label": LABEL,
			"verify": VERIFY}
	return {"ok": true, "hazard": name,
		"ruling": HAZARDS[name],
		"label": LABEL, "verify": VERIFY}
