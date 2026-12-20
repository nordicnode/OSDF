extends RefCounted
## Prompt 7.12 owner PARTIAL: camera probe
## boundary. Host Prompt 7.6 cited, never
## restated; neighbours 7.8 and 4.12 cited,
## not re-audited; knowledge template Prompt
## 70.34 cited, never redefined (not landed,
## rows interim); registers 140.20/444.17
## cited by label only.
## Genuine pins: D_LOOK_FOLLOW KEY:F,
## UNITVIEW_FOLLOW KEY:f, D_HOTKEY_ZOOM
## KEY:z, announcements z: Zoom to unit,
## A_LOG_ZOOM binds c/z (genuine
## interface.txt, audit-d-7-8). Refusal
## wording/availability/timing, leakage
## verdicts, stale resolution, repeated
## probing: unobservable, interim, never
## classic.
const VERIFY_ROW := "VERIFY-40.18-7-12-knowledge"
const LABEL := "candidate interim project-chosen non-classic"
const PROBES := ["follow", "zoom_to_event",
	"location_hotkey", "note_anchor",
	"minimap_interaction"]
const STATES := ["hidden", "dead", "absent",
	"departed", "discovered"]
const GENUINE := {"look_follow_key": "F",
	"unitview_follow_key": "f",
	"hotkey_zoom_key": "z",
	"zoom_to_unit": "z: Zoom to unit",
	"refusal_wording_evidenced": false,
	"leakage_verdict_evidenced": false}

# Interim ruling: every probe answers the
# four unentitled states identically
# (neither-confirm-nor-deny): same wording,
# availability, timing and camera motion,
# so probing cannot distinguish existence,
# death, departure or concealment. Only a
# discovered (entitled) target answers with
# its entitled response. No faithful-leak
# probe is rowed interim; zoom-to-event
# availability follows announcement
# entitlement, never live existence.
static func _response(probe: String,
		state: String) -> String:
	if state != "discovered":
		return "generic refusal, identical wording/availability/timing/camera motion for hidden dead absent departed"
	match probe:
		"follow":
			return "follow engages on entitled target (7.8 cited)"
		"zoom_to_event":
			return "zoom to entitled announcement location"
		"location_hotkey":
			return "jump to stored entitled coordinate (7.10 cited)"
		"note_anchor":
			return "note shown at stored coordinate (7.10 cited)"
		"minimap_interaction":
			return "minimap shows entitled masking only (4.12 cited)"
	return "impossible"

static func row(probe: String,
		state: String) -> Dictionary:
	if probe not in PROBES or state not in STATES:
		return {"ok": false,
			"error": "unknown probe or state refused"}
	var entitled := state == "discovered"
	return {"ok": true, "probe": probe,
		"state": state,
		"subject": "target existence/position/death fact, host Prompt 7.6 cited",
		"knower": "player; per-knower state " + ("known" if entitled else "unknown"),
		"learning_channel": "discovery/revelation moment only; probing is not a learning channel",
		"ceiling": "entitled response" if entitled else "generic refusal only, no existence signal",
		"leakage": "closed, neither-confirm-nor-deny" if not entitled else "no leakage channel; entitled knowledge",
		"propagation": "no propagation",
		"persistence": "stale anchor keeps stored coordinate; never snaps to live truth",
		"correction": "discovery/revelation event; correction moment, not truth change, changes surfaces",
		"save_load": "probe state and anchors persist; load grants no new entitlement",
		"response": _response(probe, state),
		"repeated_probing": "identical response every probe; accumulates no inference beyond single-probe bound",
		"stale_form": "stored coordinate rendered as entitled known view; nothing refreshed for free",
		"hazards": "wording distinguishing hidden from absent, stale anchor snapping to live truth, repeated probing triangulating: each repaired-interim, labelled " + LABEL,
		"template": "Prompt 70.34 cited, not landed",
		"verify": VERIFY_ROW, "label": LABEL}

static func census() -> Array:
	var rows: Array = []
	for p in PROBES:
		for s in STATES:
			rows.append(row(p, s))
	return rows

# Probe once. entitled is the player's
# knowledge state, never live truth: the
# caller must not pass existence. Repeated
# probes return byte-identical refusals.
static func probe(probe_name: String,
		entitled: bool,
		stored: Vector3i) -> Dictionary:
	if probe_name not in PROBES:
		return {"ok": false,
			"error": "unknown probe refused"}
	if not entitled:
		return {"ok": true, "available": false,
			"wording": "generic refusal",
			"camera_motion": "none",
			"timing": "immediate, state-independent"}
	return {"ok": true, "available": true,
		"wording": "entitled response",
		"camera_motion": "to stored entitled coordinate",
		"centre": stored,
		"timing": "immediate, state-independent"}
