class_name GhostSignalling
extends RefCounted
## Prompt 12.40 — Ghost signalling and memorial text:
## grievance conveyed, remedy communicated. SOLE OWNER of
## ghost signal forms, their intelligibility, and remedy
## communication by slab and burial. 12.27 keeps ghost
## lifecycle and the laid-to-rest announcement contract,
## 12.33 keeps channel/perceiver rows, 54.6 will keep
## language competence; all cited, never restated.
## Genuine evidence first: announcements.txt:148
## [GHOST_ATTACK:A_D:D_D:UCR_A] and :293
## [BUILDING_TOPPLED_BY_GHOST:A_D:D_D] are the ONLY ghost
## announcement classes in the 339 types; no appearance and
## no laid-to-rest class exists. interface.txt pins slab
## surface only: :831 HOTKEY_CRAFTS_SLAB, :923
## HOTKEY_BUILDING_SLAB, :1716 HOTKEY_MASON_SLAB, :1828
## BUILDJOB_COFFIN_BURIAL, :2349 DESIGNATE_ENGRAVE. Whether
## classic ghosts speak, accuse, moan intelligibly, indicate
## a corpse, or need an engraved readable slab naming them
## is unevidenced; every form below is interim, never baked
## as classic speech.
## PARTIAL under VERIFY-29.11-ghost-speech.
const LABEL := "candidate interim project-chosen non-classic"
const VERIFY := "VERIFY-29.11-ghost-speech"
const CLASSES := ["accusing", "moaning", "silent",
	"corpse_indicating", "violent"]
const PERCEIVERS := ["citizen", "visitor", "child", "pet",
	"asleep_citizen"]
const REMEDIES := ["inscribed_slab_named", "uninscribed_slab",
	"wrong_name_slab", "burial_coffin", "destroyed_memorial"]
const GENUINE := {
	"ghost_attack_token": true, "ghost_attack_pause": false,
	"ghost_attack_box": false,
	"building_toppled_by_ghost_token": true,
	"appearance_token": false, "laid_to_rest_token": false,
	"slab_craft_build_binds": true, "coffin_burial_bind": true,
	"engrave_designation_bind": true,
	"ghost_speech_evidenced": false,
	"accusation_evidenced": false,
	"moaning_intelligibility_evidenced": false,
	"corpse_indication_evidenced": false,
	"slab_must_be_engraved_evidenced": false,
	"slab_must_name_ghost_evidenced": false,
	"slab_must_be_readable_evidenced": false,
}
# Interim signal form per class. Speech/accusation forms are
# candidate rows only; the faithful candidate printed in every
# row is no intelligible speech at all (presence and genuine
# attack/topple tokens only).
const FORM := {
	"accusing": "intelligible speech interim candidate, un-baked; faithful candidate no speech, apparition presence only",
	"moaning": "sound interim; faithful candidate sound conveys presence only",
	"silent": "apparition, no signal interim; faithful candidate presence only, no speech",
	"corpse_indicating": "apparition/object disturbance at corpse interim candidate; faithful candidate mere presence wherever seen",
	"violent": "object disturbance/attack; genuine GHOST_ATTACK and BUILDING_TOPPLED_BY_GHOST tokens fire",
}
# Interim intelligibility ceiling per class for an eligible
# perceiver. Anything past it reaches nobody; naming it anyway
# is an omniscient ruling, refused by default.
const CONVEYS := {
	"accusing": "identity+grievance+killer accusation interim candidate to language-sharing citizen only",
	"moaning": "presence+identity interim; never grievance or accusation",
	"silent": "mere presence interim; identity only if perceiver knew the dwarf interim",
	"corpse_indicating": "corpse location interim candidate to perceiver who sees the indication; never identity by itself",
	"violent": "presence+threat interim; genuine tokens name the event, never a grievance",
}

static func row(cls: String) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown ghost class"}
	return {"ok": true, "class": cls,
		"source": "the ghost itself, stable identity of the dead dwarf interim; never fortress or label",
		"channel": "12.33 cited, never redefined; form: " + FORM[cls],
		"range": "12.33 cited, never redefined",
		"occlusion": "12.33 cited; unperceived signal teaches nobody interim",
		"eligible": "perceiver rows in signal(); player knowledge only via a signal that reached somebody or a labelled omniscient ruling",
		"delay": "immediate interim on perception; no telepathy",
		"failure": "ineligible perceiver gets presence at most interim; identity/grievance past ceiling never conveyed",
		"conveys": CONVEYS[cls],
		"announcement": "appearance and laid-to-rest silence genuine (no token); attack/topple genuine tokens only",
		"label": LABEL, "verify": VERIFY}

# One signal act. perceiver eligibility interim: citizen full
# ceiling; visitor/child presence+identity at most, never
# accusation; pet behaviour only, conveys nothing readable;
# asleep citizen perceives nothing until waking (12.33 cited).
static func signal_act(cls: String, perceiver: String) -> Dictionary:
	if cls not in CLASSES:
		return {"ok": false, "reason": "unknown ghost class"}
	if perceiver not in PERCEIVERS:
		return {"ok": false, "reason": "unknown perceiver"}
	var verdict := "presence_only"
	match perceiver:
		"citizen":
			verdict = "full_ceiling"
		"visitor", "child":
			verdict = "presence_and_identity_at_most"
		"pet":
			verdict = "behaviour_only_no_knowledge"
		"asleep_citizen":
			verdict = "nothing_until_waking"
	if cls == "silent" and perceiver == "citizen":
		verdict = "presence_and_identity_at_most"
	return {"ok": true, "class": cls, "perceiver": perceiver,
		"verdict": verdict,
		"conveys": CONVEYS[cls] if verdict == "full_ceiling" \
			else "capped interim: " + verdict,
		"source": "ghost stable identity interim",
		"channel": FORM[cls], "range": "12.33 cited",
		"occlusion": "12.33 cited",
		"eligible": perceiver + " interim",
		"delay": "immediate interim on perception",
		"failure": "past-ceiling identity/grievance/accusation never conveyed; no omniscient naming",
		"label": LABEL, "verify": VERIFY}

# Remedy communication interim. Laid-to-rest is silent genuine
# (no token, 12.27 cited); any confirmation line would be a
# project addition labelled non-classic, never fired here.
static func remedy(kind: String) -> Dictionary:
	if kind not in REMEDIES:
		return {"ok": false, "reason": "unknown remedy"}
	var verdict := "no_effect"
	match kind:
		"inscribed_slab_named":
			verdict = "laid_to_rest_silent"
		"burial_coffin":
			verdict = "laid_to_rest_silent"
		"uninscribed_slab":
			verdict = "no_effect_uninscribed_interim"
		"wrong_name_slab":
			verdict = "no_effect_wrong_dwarf"
		"destroyed_memorial":
			verdict = "haunting_resumes_interim"
	return {"ok": true, "remedy": kind, "verdict": verdict,
		"source": "living remedy act interim; slab/coffin surface genuine binds only",
		"channel": "built slab or coffin burial interim; engraving/readability requirement unpinned interim",
		"range": "site of slab/coffin interim",
		"occlusion": "12.33 cited; remedy needs no perceiver interim",
		"eligible": "the named ghost only interim; wrong-name slab reaches nobody",
		"delay": "within 1 tick interim, 12.27 cited",
		"failure": "uninscribed or wrong-name slab lays nobody to rest interim; destroyed memorial resumes haunting interim",
		"announcement": "silence genuine, no laid-to-rest token; confirmation line would be non-classic project addition",
		"label": LABEL, "verify": VERIFY}

static func census() -> Array:
	var rows := []
	for c in CLASSES:
		var r := row(c)
		rows.append({"ok": true, "class": "row:" + c,
			"verdict": r["conveys"], "label": LABEL,
			"verify": VERIFY})
		for p in ["citizen", "visitor", "pet"]:
			var s := signal_act(c, p)
			rows.append({"ok": true,
				"class": "signal:" + c + ":" + p,
				"verdict": s["verdict"], "label": LABEL,
				"verify": VERIFY})
	for k in REMEDIES:
		var m := remedy(k)
		rows.append({"ok": true, "class": "remedy:" + k,
			"verdict": m["verdict"], "label": LABEL,
			"verify": VERIFY})
	return rows
