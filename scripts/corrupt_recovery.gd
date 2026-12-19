class_name CorruptRecovery
extends RefCounted

## Prompt 20.12 sole owner: player-facing recovery flow when
## the newest save is corrupt. Taxonomy/detection stay with
## 20.6/20.1, enumeration with 20.11; this owner rules the
## detection moment, printed text, offer-or-fail-closed,
## quarantine fate and last-intact protection.
##
## GENUINE EVIDENCE (staged 2026-12-18, expendable copy of
## 0.47.05, INTRO:NO, 80x25): data/save/region1/world.sav
## zero-filled/truncated (4096 zero bytes), the only save.
## Title menu showed Create New World / Design New World /
## Object Testing Arena / About DF / Quit -- NO Start
## Playing entry, no message, no offer. The corrupt folder
## was byte-identical afterwards (md5 unchanged), not
## renamed, quarantined or deleted. Detection is therefore
## at listing, fail-closed, silent, for an unreadable
## newest save. Classes beyond unreadable/truncated (valid
## header, later corruption) are NOT staged: loss-class
## VRF-20.12-corrupt-recovery stays open, report PARTIAL.

const VERIFY_ID := "VRF-20.12-corrupt-recovery"

static func status() -> Dictionary:
	return {"status": "PARTIAL", "open_ids": [VERIFY_ID],
		"loss_class": true,
		"deadline": "before long fortresses are played from 20.x saves"}

static func evidence() -> Dictionary:
	return {
		"staged": "genuine 0.47.05 expendable copy, region1/world.sav 4096 zero bytes, only save, 80x25 title capture viewed",
		"detection_moment": "at listing, before any selection or load",
		"printed_text": "",
		"presentation": "silence; no plain lines, no BOX, no error code, no recovery wizard",
		"title_menu": "no Start Playing entry when the only save is unreadable",
		"corrupt_slot_fate": "left untouched in place, byte-identical, not renamed/quarantined/deleted, not listed, not loadable, retryable only by external repair",
		"backup_offer": "none; intact dated AUTOBACKUP copies remain listed as their own folders (20.11) for explicit player selection, never auto-substituted",
		"state_mutated_before_notice": false,
	}

## Per-class ruling. Fault names cite 20.6's taxonomy
## (truncated/missing/extra/foreign/bit_flipped); only
## unreadable/truncated is evidence-pinned, the rest are
## interim fail-closed under the loss-class row.
static func ruling_for(fault: String) -> Dictionary:
	match fault:
		"truncated", "missing", "unreadable":
			return {"fault": fault, "detection": "listing",
				"printed_text": "", "offer": "none_fail_closed",
				"quarantine": "none_left_in_place",
				"listed": false, "loadable": false,
				"evidence": "staged genuine 0.47.05"}
		"extra", "foreign":
			return {"fault": fault, "detection": "listing",
				"printed_text": "", "offer": "none_ignored_by_20.5_boundary",
				"quarantine": "none_left_in_place",
				"listed": true, "loadable": true,
				"evidence": "20.6 taxonomy cited"}
		_:
			return {"fault": fault, "detection": "listing_or_load",
				"printed_text": "", "offer": "none_fail_closed_interim",
				"quarantine": "none_left_in_place",
				"listed": false, "loadable": false,
				"evidence": "interim candidate project-chosen non-classic LOSS-CLASS; valid-header corruption not staged in genuine DF",
				"verify": VERIFY_ID}

static func census() -> Array:
	var rows: Array = []
	for fault in ["truncated", "missing", "unreadable",
			"bit_flipped", "extra", "foreign"]:
		rows.append(ruling_for(fault))
	rows.append({"fault": "queued_or_macro_input",
		"ruling": "cannot accept any recovery action; no offer exists to accept, explicit dated-copy selection only"})
	rows.append({"fault": "crash_offer_unanswered",
		"ruling": "no pending state persists; next launch re-detects at listing, corrupt folder still unlisted and untouched, intact slots byte-identical"})
	rows.append({"fault": "rotation_while_pending",
		"ruling": "save/autosave/rotation writes to protected intact slots refused while recovery pending; corrupt slot never overwritten by recovery"})
	return rows

## Queued/macro input can never accept a destructive
## recovery action. There is no offer; the only recovery
## act is explicit player selection of an intact dated
## copy in Load Game.
static func accept_recovery(source: String) -> Dictionary:
	if source in ["queued", "macro", "replay"]:
		return {"ok": false,
			"reason": "queued/macro input cannot accept recovery"}
	return {"ok": false,
		"reason": "no recovery offer exists; select an intact dated copy explicitly"}

static func register_row() -> Dictionary:
	return {"id": VERIFY_ID, "owner": "20.12",
		"consumers": "20.12, 20.1, 20.6, 20.11",
		"class": "loss-class",
		"interim": "candidate interim project-chosen non-classic LOSS-CLASS; unreadable/truncated newest save fail-closed silent at listing, left untouched, no offer/quarantine (staged genuine); valid-header/bit-flipped corruption detection moment, printed text and slot fate not staged",
		"evidence": "staged genuine 0.47.05 zero-filled world.sav title capture 2026-12-18; other classes unstaged",
		"deadline": "before long fortresses are played from 20.x saves"}
