class_name MaterialCancellationRecovery
extends RefCounted
## Prompt 12.43 — Material cancellation recovery:
## substitute, wait or fail, with protected exclusions.
## SOLE OWNER of substitution verdict on material
## cancellation and protected-material exclusions.
## 12.30 keeps backoff/recovery latency; 12.39 keeps
## shared cancellation learning; 18.9 keeps cancellation
## specificity. All cited, never restated.
## Genuine evidence first: announcements.txt:117
## [CANCEL_JOB:A_D:D_D] display only, no pause/recenter/
## BOX; :62 DIG_CANCEL_WARM / :63 DIG_CANCEL_DAMP
## A_D:D_D:P:R separate pausing classes; interface.txt:295
## ITEM_FORBID, :1518 ORDERS_AUTOFORBID player/order
## states; reaction_smelter.txt FLUX reaction class;
## Stone Restrictions screen reserves economic stone for
## listed tasks (capture 48). Whether substitution
## respects protections, breadth per reason, backoff
## interaction and refusal wording are unevidenced.
## PARTIAL under VERIFY-30.3-substitution-on-cancel.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-30.3-substitution-on-cancel"
const REASONS := ["missing", "forbidden", "reserved",
	"unreachable", "destroyed"]
const PROTECTED := ["economic_reserved", "forbidden",
	"owned", "worn_or_wielded", "named", "artifact"]
const GENUINE := {
	"cancel_job_display_only": true,
	"dig_cancel_warm_pause_recenter": true,
	"dig_cancel_damp_pause_recenter": true,
	"item_forbid_bind": true,
	"orders_autoforbid_bind": true,
	"flux_reaction_class": true,
	"economic_stone_reserved_screen": true,
	"substitution_breadth_evidenced": false,
	"protection_respected_evidenced": false,
	"refusal_wording_evidenced": false,
}
# Interim verdict rows. Every row prints the full tuple:
# input material/state, transformation/consumer,
# exactness/substitution verdict, retained facts,
# byproduct fate, provenance, backoff consequence,
# refusal reason. Faithful candidates printed per row:
# reserved flux vanishing into a substituted craft, or
# cancellation spam beside an available substitute;
# ruled, never silently preserved or fixed.
const ROWS := {
	"missing": {
		"breadth": "same category interim; property match only where demand names property interim",
		"backoff": "immediate re-selection interim; permitted substitute standing available generates no repeated cancellation line interim; 12.30 cited",
		"refusal": "no permitted substitute interim; unblock by supplying category material or lifting protection interim; material-specific wording repaired non-classic interim",
	},
	"forbidden": {
		"breadth": "same definition only interim; never crosses into another forbidden item interim",
		"backoff": "re-selection only after backoff interim; refusal neither resets nor extends backoff interim; 12.30 cited",
		"refusal": "material forbidden interim; unblock by unforbidding interim; wording repaired non-classic interim",
	},
	"reserved": {
		"breadth": "never into reserved economic stone interim; same category unreserved only interim",
		"backoff": "immediate re-selection among unreserved interim; reserved-only waits under backoff interim; 12.30 cited",
		"refusal": "only reserved material present interim; unblock by lifting stone restriction or supplying unreserved interim; wording repaired non-classic interim",
	},
	"unreachable": {
		"breadth": "same definition reachable only interim; never substitutes across a sealed boundary into protected interim",
		"backoff": "re-selection only after backoff interim; 12.30 cited",
		"refusal": "material unreachable interim; unblock by opening path interim; wording repaired non-classic interim",
	},
	"destroyed": {
		"breadth": "same category interim; destroyed original never counts interim",
		"backoff": "immediate re-selection interim; no substitute waits under backoff interim; 12.30 cited",
		"refusal": "material destroyed and no substitute interim; unblock by supplying category material interim; wording repaired non-classic interim",
	},
}
const FAITHFUL := "faithful candidate: reserved flux vanishing into substituted craft, or cancellation spam beside available substitute, VERIFY-flagged interim"

static func census() -> Array:
	var out: Array = []
	for r in REASONS:
		out.append(row(r))
	return out

static func row(reason: String) -> Dictionary:
	if not REASONS.has(reason):
		return {"ok": false, "error": "unknown reason refused"}
	var r: Dictionary = ROWS[reason]
	return {
		"ok": true, "reason": reason,
		"input": "material cancelled: " + reason + " interim",
		"transformation": "consumer re-selects or waits interim",
		"substitution": r["breadth"],
		"protected": "excluded interim: " + ", ".join(PROTECTED),
		"retained": "substitute provenance carried forward interim; protected item facts untouched interim",
		"byproduct": "none interim; refused candidate unconsumed interim",
		"provenance": "never silently laundered interim",
		"backoff": r["backoff"],
		"refusal": r["refusal"],
		"faithful": FAITHFUL,
		"label": LABEL, "verify": VERIFY, "partial": true,
	}

# Check-leg evaluation: candidate_state is "permitted",
# a PROTECTED class, or "none". Returns verdict applied.
static func evaluate(reason: String,
		candidate_state: String) -> Dictionary:
	if not REASONS.has(reason):
		return {"ok": false, "error": "unknown reason refused"}
	if candidate_state == "permitted":
		return {"ok": true, "verdict": "substitute interim",
			"consumed": "permitted substitute interim",
			"repeat_line": false,
			"backoff": ROWS[reason]["backoff"],
			"label": LABEL, "verify": VERIFY, "partial": true}
	if PROTECTED.has(candidate_state):
		return {"ok": true, "verdict": "refuse_wait interim",
			"consumed": "nothing; protected item not consumed interim",
			"repeat_line": false,
			"refusal": "substitution refused: " + candidate_state
				+ " exclusion interim; " + ROWS[reason]["refusal"],
			"backoff": "unchanged interim; 12.30 cited",
			"label": LABEL, "verify": VERIFY, "partial": true}
	if candidate_state == "none":
		return {"ok": true, "verdict": "wait interim",
			"consumed": "nothing interim",
			"repeat_line": false,
			"refusal": ROWS[reason]["refusal"],
			"backoff": "unchanged interim; 12.30 cited",
			"label": LABEL, "verify": VERIFY, "partial": true}
	return {"ok": false, "error": "unknown candidate state refused"}
