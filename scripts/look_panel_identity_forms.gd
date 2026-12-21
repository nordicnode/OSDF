class_name LookPanelIdentityForms
extends RefCounted
## Prompt 15.36 sole owner: look-panel
## identity forms. Host Prompt 15.35
## cited, none restated. Identity
## template Prompt 70.53 cited (identity
## bearer citing reversibility and
## lifecycle, identifying marks citing
## provenance and equivalence, continuity
## through change citing lifecycle,
## persistence and causality,
## duplicates/copies citing provenance,
## equivalence, capacity and cost,
## mistaken identity citing causality,
## risk and authority, recognition citing
## authority and obligation, identity
## loss/transfer citing persistence,
## authority and obligation, identity
## recording citing provenance and
## persistence, all cited, never restated;
## Prompt 70.29 by label only; registers
## 140.38/444.35 by label only). Built
## before 70.53 lands, rows are interim
## and report PARTIAL naming 70.53.
## PARTIAL naming
## VERIFY-58-01-F21-15-36-identity: no
## staged genuine 0.47.05 observation pins
## selection or row bearer, identical-row
## marks, continuity through movement,
## transformation or death, or history
## reopening on a gone bearer, and no
## remembered classic identity behaviour
## and no invented classic identity
## behaviour is baked in.
## Interim rows are project-chosen,
## non-classic: selection, listed row and
## inspection target denote the bearer
## unit, item or tile itself, never its
## row position, page or list index;
## identical rows are distinguished by
## known marks, name plus position and
## known distinguishing state, marks are
## never identity itself, and rows with
## identical known marks are stated
## indistinguishable by marks while their
## bearers stay distinct and unmerged;
## selection and inspection follow the
## bearer through movement, paging,
## re-filtering and re-sorting, a
## transformed bearer is recognised as
## the same bearer transformed, and death
## or removal is recognised gone and
## shown gone, never present, with no
## successor ever substituted silently;
## a bearer filtered out of the list
## leaves the selection held and named
## unlisted, neither lost nor transferred
## to whichever row takes its place;
## duplicate and copy are distinct from
## same and counted distinctly, mistaken
## identity is marked in words and never
## silently rebound, recognised,
## unrecognised, transferred, lost and
## no-identity stay distinct, unrecognised
## distinct from gone, lost still
## denoting the original gone bearer,
## transfer only by explicit player
## selection of a successor row and
## recorded, no-identity carrying no
## bearer, marks, recognition or
## transfer; a history entry denotes the
## original bearer by recorded marks with
## a live recognition check and never
## reopens onto a replacement or
## look-alike; unknown identity is
## printed unknown, never assumed
## sameness; bearer, marks, continuity,
## duplicate or copy ruling, mistaken
## marking, recognition, loss or transfer
## ruling and recording persist exactly
## across save, load, retire, transform,
## transfer and mode transfer, or the
## recomputation point prints, and no
## boundary rebinds to a look-alike,
## follows position instead of bearer,
## shows a gone bearer present or reopens
## history onto a replacement. Owner not
## yet wired into the live look panel.
const SURFACES := ["selection_paging",
	"tile_unit_inspection",
	"filter_sort_settings",
	"inspection_history"]
const FORMS := [
	"identity_bearer", "identifying_marks",
	"continuity_through_change",
	"duplicates_copies", "mistaken_identity",
	"recognition", "identity_loss_transfer",
	"identity_recording"]
const BOUNDARIES := ["save_load", "transform",
	"transfer"]
const VARIANTS := ["same", "duplicate",
	"copy", "mistaken", "recognised",
	"unrecognised", "transferred", "lost",
	"no_identity"]
# Every surface/form crossing names a real
# identity question, so all 32 crossings
# are rowed and none is impossible;
# no-identity is a variant, not a crossing,
# and prints with no bearer, marks,
# recognition or transfer invented.
const ROWED := {
	"selection_paging": ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording"],
	"tile_unit_inspection": ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording"],
	"filter_sort_settings": ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording"],
	"inspection_history": ["identity_bearer", "identifying_marks", "continuity_through_change", "duplicates_copies", "mistaken_identity", "recognition", "identity_loss_transfer", "identity_recording"],
}

const BEARER := {
	"selection_paging": "identity bearer at look-panel selection and paging: the bearer is the named unit, item or tile itself, never its row position, page or list index, reversibility and lifecycle cited; selection, listed row and inspection target denote that bearer, an aggregate or empty row is no-identity stated in words with no bearer invented, and unknown identity is printed unknown, never assumed the same; selection binds to the bearer, not to a row position, and paging changes which rows are shown without changing which bearer is selected",
	"tile_unit_inspection": "identity bearer at tile/unit inspection state: the bearer is the named unit, item or tile itself, never its row position, page or list index, reversibility and lifecycle cited; selection, listed row and inspection target denote that bearer, an aggregate or empty row is no-identity stated in words with no bearer invented, and unknown identity is printed unknown, never assumed the same; the inspection target is the bearer unit, item or tile opened, not the row it was opened from",
	"filter_sort_settings": "identity bearer at panel filter and sort settings: the bearer is the named unit, item or tile itself, never its row position, page or list index, reversibility and lifecycle cited; selection, listed row and inspection target denote that bearer, an aggregate or empty row is no-identity stated in words with no bearer invented, and unknown identity is printed unknown, never assumed the same; filter and sort settings themselves carry no bearer; the selection they display still denotes its bearer through every re-filter and re-sort",
	"inspection_history": "identity bearer at inspection history: the bearer is the named unit, item or tile itself, never its row position, page or list index, reversibility and lifecycle cited; selection, listed row and inspection target denote that bearer, an aggregate or empty row is no-identity stated in words with no bearer invented, and unknown identity is printed unknown, never assumed the same; a history entry denotes the original bearer it recorded, by recorded marks with a live recognition check, never whichever bearer now sits in its place",
}
const MARKS := {
	"selection_paging": "identifying marks at look-panel selection and paging: rows for identical units, items and tiles are distinguished by their known marks, name plus position and known distinguishing state such as profession, quality, material, condition, quantity or wounds where known, provenance and equivalence cited; marks distinguish rows but are never identity itself, rows whose known marks are identical are stated indistinguishable by marks while their bearers stay distinct and are never merged, and no mark is invented; identical listed rows print their distinguishing marks beside the selection so the selected row can be told from its look-alikes",
	"tile_unit_inspection": "identifying marks at tile/unit inspection state: rows for identical units, items and tiles are distinguished by their known marks, name plus position and known distinguishing state such as profession, quality, material, condition, quantity or wounds where known, provenance and equivalence cited; marks distinguish rows but are never identity itself, rows whose known marks are identical are stated indistinguishable by marks while their bearers stay distinct and are never merged, and no mark is invented; the inspected bearer prints the marks that distinguish it from identical units, items and tiles",
	"filter_sort_settings": "identifying marks at panel filter and sort settings: rows for identical units, items and tiles are distinguished by their known marks, name plus position and known distinguishing state such as profession, quality, material, condition, quantity or wounds where known, provenance and equivalence cited; marks distinguish rows but are never identity itself, rows whose known marks are identical are stated indistinguishable by marks while their bearers stay distinct and are never merged, and no mark is invented; re-filtering and re-sorting never strip the marks that distinguish identical rows, and equal marks never merge two rows into one bearer",
	"inspection_history": "identifying marks at inspection history: rows for identical units, items and tiles are distinguished by their known marks, name plus position and known distinguishing state such as profession, quality, material, condition, quantity or wounds where known, provenance and equivalence cited; marks distinguish rows but are never identity itself, rows whose known marks are identical are stated indistinguishable by marks while their bearers stay distinct and are never merged, and no mark is invented; a history entry keeps the marks recorded when it was made, stated as recorded marks, distinct from the bearer's current marks",
}
const CONTINUITY := {
	"selection_paging": "continuity through change at look-panel selection and paging: the same bearer stays the same bearer through movement, paging, re-filtering and re-sorting, and through transformation it is recognised as the same bearer transformed, never as a new bearer and never as a duplicate, lifecycle, persistence and causality cited; death or removal ends live continuity and is recognised as gone, and continuity is never claimed for a look-alike that merely shares marks; selection follows the bearer as it moves and as pages turn, and a bearer that moves off the shown page is stated moved or unlisted, never replaced by the row taking its place",
	"tile_unit_inspection": "continuity through change at tile/unit inspection state: the same bearer stays the same bearer through movement, paging, re-filtering and re-sorting, and through transformation it is recognised as the same bearer transformed, never as a new bearer and never as a duplicate, lifecycle, persistence and causality cited; death or removal ends live continuity and is recognised as gone, and continuity is never claimed for a look-alike that merely shares marks; inspection follows the bearer through movement and transformation, and death or removal is recognised and shown as gone, never still present",
	"filter_sort_settings": "continuity through change at panel filter and sort settings: the same bearer stays the same bearer through movement, paging, re-filtering and re-sorting, and through transformation it is recognised as the same bearer transformed, never as a new bearer and never as a duplicate, lifecycle, persistence and causality cited; death or removal ends live continuity and is recognised as gone, and continuity is never claimed for a look-alike that merely shares marks; re-filtering or re-sorting keeps selection on the same bearer where it is still listed, and where the bearer is filtered out the selection is held and named unlisted, never transferred to whichever row takes its place",
	"inspection_history": "continuity through change at inspection history: the same bearer stays the same bearer through movement, paging, re-filtering and re-sorting, and through transformation it is recognised as the same bearer transformed, never as a new bearer and never as a duplicate, lifecycle, persistence and causality cited; death or removal ends live continuity and is recognised as gone, and continuity is never claimed for a look-alike that merely shares marks; reopening a history entry recognises the original bearer as present, moved, transformed or gone, and a gone bearer is shown gone, never reopened onto a replacement",
}
const DUPLICATES := {
	"selection_paging": "duplicates/copies at look-panel selection and paging: a duplicate is a second, distinct bearer sharing the same known marks and a copy is a copy of marks or of a record, provenance, equivalence, capacity and cost cited; duplicate and copy are each distinct from same, are counted distinctly, and neither is ever presented as the same bearer or silently substituted for it; a duplicate row entering the list never takes over the selection, and the selected bearer and its duplicate are counted as 2 bearers",
	"tile_unit_inspection": "duplicates/copies at tile/unit inspection state: a duplicate is a second, distinct bearer sharing the same known marks and a copy is a copy of marks or of a record, provenance, equivalence, capacity and cost cited; duplicate and copy are each distinct from same, are counted distinctly, and neither is ever presented as the same bearer or silently substituted for it; inspecting a duplicate inspects that duplicate bearer, stated as a distinct bearer with shared marks, never as the original",
	"filter_sort_settings": "duplicates/copies at panel filter and sort settings: a duplicate is a second, distinct bearer sharing the same known marks and a copy is a copy of marks or of a record, provenance, equivalence, capacity and cost cited; duplicate and copy are each distinct from same, are counted distinctly, and neither is ever presented as the same bearer or silently substituted for it; filtering or sorting that groups duplicates together groups distinct bearers by marks and never collapses them into one identity",
	"inspection_history": "duplicates/copies at inspection history: a duplicate is a second, distinct bearer sharing the same known marks and a copy is a copy of marks or of a record, provenance, equivalence, capacity and cost cited; duplicate and copy are each distinct from same, are counted distinctly, and neither is ever presented as the same bearer or silently substituted for it; a history entry is a copy of recorded marks, distinct from the bearer itself, and reopening it checks the original bearer rather than treating the copy as the bearer",
}
const MISTAKEN := {
	"selection_paging": "mistaken identity at look-panel selection and paging: where the player or the system could mistake one row or bearer for another, the mistaken state is marked in words with the marks that were confused, causality, risk and authority cited; mistaken is distinct from recognised, a mistaken selection is never silently rebound to the look-alike, and correcting a mistake is a recorded explicit act, never a quiet swap; selecting a look-alike row by shared marks is marked mistaken where recognition shows a different bearer, and selection is never silently rebound",
	"tile_unit_inspection": "mistaken identity at tile/unit inspection state: where the player or the system could mistake one row or bearer for another, the mistaken state is marked in words with the marks that were confused, causality, risk and authority cited; mistaken is distinct from recognised, a mistaken selection is never silently rebound to the look-alike, and correcting a mistake is a recorded explicit act, never a quiet swap; inspecting the wrong identical unit or item is marked mistaken once recognised, with the intended and actual bearers both named",
	"filter_sort_settings": "mistaken identity at panel filter and sort settings: where the player or the system could mistake one row or bearer for another, the mistaken state is marked in words with the marks that were confused, causality, risk and authority cited; mistaken is distinct from recognised, a mistaken selection is never silently rebound to the look-alike, and correcting a mistake is a recorded explicit act, never a quiet swap; a re-sort or re-filter that moves a look-alike into the selected row position never makes that look-alike the selected bearer, and position-based sameness is marked mistaken",
	"inspection_history": "mistaken identity at inspection history: where the player or the system could mistake one row or bearer for another, the mistaken state is marked in words with the marks that were confused, causality, risk and authority cited; mistaken is distinct from recognised, a mistaken selection is never silently rebound to the look-alike, and correcting a mistake is a recorded explicit act, never a quiet swap; a history entry matched to a look-alike by marks alone is marked mistaken, never presented as the original bearer recognised",
}
const RECOGNITION := {
	"selection_paging": "recognition at look-panel selection and paging: the selected or recorded bearer is recognised in words as present, moved, transformed, gone or unrecognised, authority and obligation cited; recognised is distinct from mistaken and from unrecognised, unrecognised is distinct from gone, and recognition never upgrades shared marks alone into sameness; the selected bearer prints present, moved, transformed, gone or unrecognised as the world changes under the panel",
	"tile_unit_inspection": "recognition at tile/unit inspection state: the selected or recorded bearer is recognised in words as present, moved, transformed, gone or unrecognised, authority and obligation cited; recognised is distinct from mistaken and from unrecognised, unrecognised is distinct from gone, and recognition never upgrades shared marks alone into sameness; the inspected bearer prints present, moved, transformed or gone, and a dead or removed bearer is recognised gone, never shown present",
	"filter_sort_settings": "recognition at panel filter and sort settings: the selected or recorded bearer is recognised in words as present, moved, transformed, gone or unrecognised, authority and obligation cited; recognised is distinct from mistaken and from unrecognised, unrecognised is distinct from gone, and recognition never upgrades shared marks alone into sameness; after re-filtering or re-sorting the selected bearer is recognised again by bearer, not by row position, and an unlisted bearer is stated unlisted rather than gone",
	"inspection_history": "recognition at inspection history: the selected or recorded bearer is recognised in words as present, moved, transformed, gone or unrecognised, authority and obligation cited; recognised is distinct from mistaken and from unrecognised, unrecognised is distinct from gone, and recognition never upgrades shared marks alone into sameness; reopening an entry recognises the original bearer as present, moved, transformed, gone or unrecognised before any inspection opens",
}
const LOSS_TRANSFER := {
	"selection_paging": "identity loss/transfer at look-panel selection and paging: identity is lost where the bearer is gone and no successor is chosen, and it transfers only where the player explicitly selects a successor row, persistence, authority and obligation cited; lost is distinct from transferred, a lost identity still denotes the original gone bearer and never a live look-alike, a transferred identity is unbound from the prior bearer and the transfer is recorded, and no-identity carries no loss or transfer; selection identity is lost when the bearer is gone with no successor chosen, and transfers only when the player explicitly selects another row as successor",
	"tile_unit_inspection": "identity loss/transfer at tile/unit inspection state: identity is lost where the bearer is gone and no successor is chosen, and it transfers only where the player explicitly selects a successor row, persistence, authority and obligation cited; lost is distinct from transferred, a lost identity still denotes the original gone bearer and never a live look-alike, a transferred identity is unbound from the prior bearer and the transfer is recorded, and no-identity carries no loss or transfer; a gone inspected bearer leaves identity lost and shown gone, and a successor is inspected only by explicit player selection, never substituted silently",
	"filter_sort_settings": "identity loss/transfer at panel filter and sort settings: identity is lost where the bearer is gone and no successor is chosen, and it transfers only where the player explicitly selects a successor row, persistence, authority and obligation cited; lost is distinct from transferred, a lost identity still denotes the original gone bearer and never a live look-alike, a transferred identity is unbound from the prior bearer and the transfer is recorded, and no-identity carries no loss or transfer; filtering the selected bearer out of the list is neither loss nor transfer; the held selection is named unlisted until the bearer returns to the list or the player chooses otherwise",
	"inspection_history": "identity loss/transfer at inspection history: identity is lost where the bearer is gone and no successor is chosen, and it transfers only where the player explicitly selects a successor row, persistence, authority and obligation cited; lost is distinct from transferred, a lost identity still denotes the original gone bearer and never a live look-alike, a transferred identity is unbound from the prior bearer and the transfer is recorded, and no-identity carries no loss or transfer; a history entry whose bearer is gone keeps identity lost on the original bearer, and reopening transfers to a successor only by explicit player choice, recorded as a transfer",
}
const RECORDING := {
	"selection_paging": "identity recording at look-panel selection and paging: bearer, identifying marks, continuity, duplicate or copy ruling, mistaken marking, recognition, and loss or transfer ruling are recorded per row, provenance and persistence cited; an unrecorded identity is unrowed, absent fields are stated in words as no bearer, no marks, no continuity, no duplicate ruling, no mistaken marking, no recognition, no loss ruling or no record, and unknown identity is printed unknown, never as assumed sameness; the record names selected bearer, row marks, page and recognition state at selection and at every change under the panel",
	"tile_unit_inspection": "identity recording at tile/unit inspection state: bearer, identifying marks, continuity, duplicate or copy ruling, mistaken marking, recognition, and loss or transfer ruling are recorded per row, provenance and persistence cited; an unrecorded identity is unrowed, absent fields are stated in words as no bearer, no marks, no continuity, no duplicate ruling, no mistaken marking, no recognition, no loss ruling or no record, and unknown identity is printed unknown, never as assumed sameness; the record names inspected bearer, its marks, movement, transformation, death or removal recognition, and any successor choice",
	"filter_sort_settings": "identity recording at panel filter and sort settings: bearer, identifying marks, continuity, duplicate or copy ruling, mistaken marking, recognition, and loss or transfer ruling are recorded per row, provenance and persistence cited; an unrecorded identity is unrowed, absent fields are stated in words as no bearer, no marks, no continuity, no duplicate ruling, no mistaken marking, no recognition, no loss ruling or no record, and unknown identity is printed unknown, never as assumed sameness; the record names filter and sort state, the selected bearer before and after each re-filter or re-sort, and any held unlisted state",
	"inspection_history": "identity recording at inspection history: bearer, identifying marks, continuity, duplicate or copy ruling, mistaken marking, recognition, and loss or transfer ruling are recorded per row, provenance and persistence cited; an unrecorded identity is unrowed, absent fields are stated in words as no bearer, no marks, no continuity, no duplicate ruling, no mistaken marking, no recognition, no loss ruling or no record, and unknown identity is printed unknown, never as assumed sameness; the record names the original bearer, recorded marks, recognition on reopening, and any explicit transfer to a successor",
}
const PERSISTENCE := {
	"selection_paging": "selected bearer, row marks, page, continuity and recognition state persist across save, load, retire, transform, transfer and mode transfer exactly as rowed, or the recomputation point prints; a boundary never rebinds selection to a look-alike, follows row position instead of bearer, or shows a gone bearer present",
	"tile_unit_inspection": "inspected bearer, marks, movement and transformation continuity, gone recognition and successor choice persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never substitutes a successor silently or presents a duplicate or copy as the same bearer",
	"filter_sort_settings": "filter and sort state, selected bearer, held unlisted state and row marks persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never transfers selection to whichever row takes its place or merges identical-mark rows",
	"inspection_history": "history entry original bearer, recorded marks, recognition state and any explicit successor transfer persist across save, load, retire, transform, transfer and mode transfer exactly as rowed; a boundary never reopens an entry onto a replacement bearer or treats its marks copy as the bearer",
}
const UNKNOWN := {
	"selection_paging": "unknown or unmapped identity at look-panel selection and paging is printed unknown in words and is never presented as the same bearer, as recognised or as freely transferable; no bearer, marks or recognition is invented for it",
	"tile_unit_inspection": "unknown or unmapped identity at tile/unit inspection state is printed unknown in words and is never presented as the same bearer, as recognised or as freely transferable; no bearer, marks or recognition is invented for it",
	"filter_sort_settings": "unknown or unmapped identity at panel filter and sort settings is printed unknown in words and is never presented as the same bearer, as recognised or as freely transferable; no bearer, marks or recognition is invented for it",
	"inspection_history": "unknown or unmapped identity at inspection history is printed unknown in words and is never presented as the same bearer, as recognised or as freely transferable; no bearer, marks or recognition is invented for it",
}
const AUDIT := {
	"selection_paging": "audit record: identity at look-panel selection and paging is decided at the selection, listing, inspection, re-filter, re-sort, reopening, loss or transfer it governs, before the presentation it governs; the record that survives is surface, panel, tile, unit, item, selection, listed row, page, filter, sort, history entry, successor row, bearer, marks, continuity, duplicate or copy ruling, mistaken marking, recognition, loss or transfer ruling and recording",
	"tile_unit_inspection": "audit record: identity at tile/unit inspection state is decided at the selection, listing, inspection, re-filter, re-sort, reopening, loss or transfer it governs, before the presentation it governs; the record that survives is surface, panel, tile, unit, item, selection, listed row, page, filter, sort, history entry, successor row, bearer, marks, continuity, duplicate or copy ruling, mistaken marking, recognition, loss or transfer ruling and recording",
	"filter_sort_settings": "audit record: identity at panel filter and sort settings is decided at the selection, listing, inspection, re-filter, re-sort, reopening, loss or transfer it governs, before the presentation it governs; the record that survives is surface, panel, tile, unit, item, selection, listed row, page, filter, sort, history entry, successor row, bearer, marks, continuity, duplicate or copy ruling, mistaken marking, recognition, loss or transfer ruling and recording",
	"inspection_history": "audit record: identity at inspection history is decided at the selection, listing, inspection, re-filter, re-sort, reopening, loss or transfer it governs, before the presentation it governs; the record that survives is surface, panel, tile, unit, item, selection, listed row, page, filter, sort, history entry, successor row, bearer, marks, continuity, duplicate or copy ruling, mistaken marking, recognition, loss or transfer ruling and recording",
}

const HAZARDS := [
	{"hazard": "selection silently rebinding to a look-alike after the bearer dies or moves", "ruling": "repaired interim project-chosen non-classic: selection denotes the bearer, death or removal is recognised gone and shown gone, movement is followed or stated moved, and silent rebinding to a duplicate or look-alike is unrowed; VERIFY-58-01-F21-15-36-identity"},
	{"hazard": "row identity following position rather than bearer after a re-sort", "ruling": "repaired interim project-chosen non-classic: re-filtering and re-sorting keep selection on the same bearer, a filtered-out bearer leaves selection held and named unlisted, and position-based sameness is marked mistaken and unrowed as identity; VERIFY-58-01-F21-15-36-identity"},
	{"hazard": "a gone bearer shown as present", "ruling": "repaired interim project-chosen non-classic: death or removal is recognised gone on every surface and printed gone, unrecognised is distinct from gone, and gone-as-present is unrowed; VERIFY-58-01-F21-15-36-identity"},
	{"hazard": "a history entry reopening onto a replacement bearer", "ruling": "repaired interim project-chosen non-classic: a history entry denotes the original bearer by recorded marks with a live recognition check, a gone bearer is shown gone, transfer to a successor needs explicit player choice, and reopening onto a replacement or look-alike is unrowed; VERIFY-58-01-F21-15-36-identity"},
]
# One identity case. Context fields:
# unknown_identity, silent_rebind,
# position_identity, gone_as_present,
# history_replacement, no_identity, lost,
# transferred, unrecognised, mistaken,
# copy, duplicate, recognised. The 9
# variants stay distinct.
static func identity(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"bearer_kind":
			"the named unit, item or tile itself, never row position, page or list index",
		"duplicate_same": false,
		"copy_same": false,
		"mistaken_recognised": false,
		"unknown_assumed_same": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_identity", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped identity printed unknown in words, never presented as the same bearer, as recognised or as freely transferable; no bearer, marks or recognition is invented"
		return base
	if bool(ctx.get("silent_rebind", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "selection silently rebinding to a look-alike after the bearer dies or moves is unrowed; the bearer is followed, stated moved or recognised gone, never quietly swapped"
		return base
	if bool(ctx.get("position_identity", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "row identity following position rather than bearer after a re-sort is unrowed; selection stays on the same bearer or is held and named unlisted"
		return base
	if bool(ctx.get("gone_as_present", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a gone bearer shown as present is unrowed; death or removal is recognised gone and printed gone"
		return base
	if bool(ctx.get("history_replacement", false)):
		base["verdict"] = "unrowed"
		base["reason"] = "a history entry reopening onto a replacement bearer is unrowed; the entry denotes the original bearer and a successor needs explicit player choice"
		return base
	if bool(ctx.get("no_identity", false)):
		base["verdict"] = "no_identity"
		base["reason"] = "an aggregate or empty row carries no identity, stated in words; no-identity carries no bearer, marks, recognition or transfer and none is invented"
		base["bearer"] = "no bearer"
		base["marks"] = "no marks"
		base["recognition"] = "no recognition"
		base["transfer"] = "no transfer"
		return base
	if bool(ctx.get("lost", false)):
		base["verdict"] = "lost"
		base["reason"] = "the bearer is gone and no successor was chosen; lost still denotes the original gone bearer, never a live look-alike, and is distinct from transferred"
		return base
	if bool(ctx.get("transferred", false)):
		base["verdict"] = "transferred"
		base["reason"] = "the player explicitly selected a successor row and the transfer is recorded; transferred is unbound from the prior bearer and distinct from lost"
		return base
	if bool(ctx.get("unrecognised", false)):
		base["verdict"] = "unrecognised"
		base["reason"] = "the bearer could not be recognised from known marks and state, stated in words; unrecognised is distinct from gone and from mistaken, and sameness is not assumed"
		return base
	if bool(ctx.get("mistaken", false)):
		base["verdict"] = "mistaken"
		base["reason"] = "one row or bearer was mistaken for another by shared marks and the mistake is marked in words with intended and actual bearers named; mistaken is distinct from recognised and is never silently rebound"
		return base
	if bool(ctx.get("copy", false)):
		base["verdict"] = "copy"
		base["reason"] = "a copy of marks or of a record, such as a history entry, distinct from the bearer itself; copy is distinct from same and from duplicate"
		return base
	if bool(ctx.get("duplicate", false)):
		base["verdict"] = "duplicate"
		base["reason"] = "a second, distinct bearer sharing the same known marks, counted distinctly; duplicate is distinct from same and is never silently substituted for the original"
		return base
	if bool(ctx.get("recognised", false)):
		base["verdict"] = "recognised"
		base["reason"] = "the bearer is recognised in words as present, moved, transformed or gone; recognised is distinct from mistaken and from unrecognised"
		return base
	base["verdict"] = "same"
	base["reason"] = "selection, row or inspection still denotes the same bearer through movement, paging, re-filtering, re-sorting or transformation; same is distinct from duplicate, copy and transferred"
	return base
# Identity change events, each distinct.
static func identity_event(event: String) \
		-> Dictionary:
	var rows := {
		"minting": ["minted", "a selection, row or history entry first denotes its named bearer with its known marks recorded; minting an identity for an aggregate or empty row is no-identity, stated in words"],
		"continuing": ["same", "the same bearer continues through movement, paging, re-filtering, re-sorting or transformation, recognised as the same bearer; continuing is distinct from transferring"],
		"splitting": ["split", "a listed stack or group splits and each part states which bearer it denotes, the original continuing in the named part and any other part a distinct bearer; both parts silently claiming the same bearer is unrowed"],
		"merging": ["merged", "rows group by shared marks for listing while their bearers stay distinct and counted distinctly; merging rows never merges identities into one bearer"],
		"duplicating": ["duplicate", "a second distinct bearer with the same known marks appears in the list; duplicating never takes over selection and duplicate is distinct from same"],
		"copying": ["copy", "marks or a record are copied, as in a history entry; the copy is distinct from the bearer and reopening it checks the original bearer"],
		"mistaking": ["mistaken", "one row or bearer is mistaken for another by shared marks and the mistake is marked with intended and actual bearers named; mistaking is never silently rebound"],
		"recognising": ["recognised", "the bearer is recognised as present, moved, transformed, gone or unrecognised in words; recognising by shared marks alone into sameness is unrowed"],
		"losing": ["lost", "the bearer is gone and no successor is chosen, so identity is lost on the original gone bearer; losing is distinct from transferring and from filtering the bearer out of the list"],
		"transferring": ["transferred", "the player explicitly selects a successor row and identity transfers, unbound from the prior bearer and recorded; transferring without explicit player choice is unrowed"],
		"recording": ["recorded", "bearer, marks, continuity, duplicate or copy ruling, mistaken marking, recognition and loss or transfer ruling are written to the audit record; an unrecorded identity is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel refresh, world change or named bearer per event",
		"reporter": "the identity check that decided the event, named in the record",
		"observers": "player, panel and any open inspection of the affected tile, unit or item",
		"label_kind":
			"interim project-chosen non-classic"}
# Identity across a boundary, preserved exactly.
static func identity_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "retire", "transform",
			"transfer", "mode_transfer"].has(
			boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"rebound_to_lookalike_by_boundary": false,
		"position_identity_by_boundary": false,
		"gone_shown_present_by_boundary": false,
		"history_replacement_by_boundary": false,
		"unknown_assumed_same_by_boundary": false}
# Full 70.53 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		boundary: String = "save_load") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not BOUNDARIES.has(boundary):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed identity form for %s across boundary %s" % [form, surface, boundary] if rowed else "%s for %s is impossible: it would collapse the rowed identity forms of this surface into another form" % [form, surface],
		"identity_bearer": BEARER[surface],
		"identifying_marks": MARKS[surface],
		"continuity_through_change":
			CONTINUITY[surface],
		"duplicates_copies":
			DUPLICATES[surface],
		"mistaken_identity": MISTAKEN[surface],
		"recognition": RECOGNITION[surface],
		"identity_loss_transfer":
			LOSS_TRANSFER[surface],
		"identity_recording":
			RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"boundary": boundary,
		"identities": "panel, tile, unit, item, selection, listed row, inspection target, page, filter, sort, history entry, successor row and player identities, bearer, marks, continuity, duplicate or copy, mistaken, recognition, loss or transfer and recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under identity form %s across boundary %s exactly as rowed: selected bearer, row marks, page, filter and sort state, present/moved/transformed/gone recognition, and same/duplicate/copy/mistaken/recognised/unrecognised/transferred/lost/no-identity state in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background, keyboard-first; interim never presented as classic, duplicate or copy never as the same bearer, mistaken never as recognised, recognised never as unrecognised or the reverse, transferred never still bound to the prior bearer, lost never denoting a live bearer, no-identity never carrying a bearer, marks, recognition or transfer, unknown identity never as assumed sameness" % [surface, form, boundary],
		"verify":
			"VERIFY-58-01-F21-15-36-identity",
		"interim_label": "interim project-chosen non-classic; Prompt 70.53 not yet landed"}
static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for b in BOUNDARIES:
				var r := resolve(s, f, b)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + b)
					continue
				for k in ["reason",
						"identity_bearer",
						"identifying_marks",
						"continuity_through_change",
						"duplicates_copies",
						"mistaken_identity",
						"recognition",
						"identity_loss_transfer",
						"identity_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record", "boundary",
						"identities", "surface",
						"feedback_surface", "verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 96 or impossible != 0:
		e.append("census 96/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "identity_bearer")[
			"verdict"] != "unrowed" \
			or resolve("selection_paging",
			"bogus")["verdict"] != "unrowed" \
			or resolve("selection_paging",
			"identity_bearer",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 9 variants, each reachable and
	# distinct, plus unknown never assumed
	# sameness and no-identity carrying no
	# bearer, marks, recognition or transfer.
	var cases := {
		"same": {},
		"duplicate": {"duplicate": true},
		"copy": {"copy": true},
		"mistaken": {"mistaken": true},
		"recognised": {"recognised": true},
		"unrecognised": {"unrecognised": true},
		"transferred": {"transferred": true},
		"lost": {"lost": true},
		"no_identity": {"no_identity": true},
	}
	for v in cases:
		if identity(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := identity(
		{"unknown_identity": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_same"]:
		e.append("unknown assumed same")
	var ni := identity({"no_identity": true})
	if ni["bearer"] != "no bearer" \
			or ni["marks"] != "no marks" \
			or ni["recognition"] != "no recognition" \
			or ni["transfer"] != "no transfer":
		e.append("no-identity invented fields")
	if identity({"duplicate": true})[
			"duplicate_same"] \
			or identity({"copy": true})["copy_same"] \
			or identity({"mistaken": true})[
			"mistaken_recognised"]:
		e.append("duplicate/copy/mistaken distinct")
	# Hazards as negative controls: silent
	# rebinding, position identity, gone as
	# present and history replacement are
	# all unrowed.
	if identity({"silent_rebind": true})[
			"verdict"] != "unrowed" \
			or identity(
			{"position_identity": true})[
			"verdict"] != "unrowed" \
			or identity(
			{"gone_as_present": true})[
			"verdict"] != "unrowed" \
			or identity(
			{"history_replacement": true})[
			"verdict"] != "unrowed":
		e.append("hazard controls")
	# Change events distinct, parties named.
	var expect := {"minting": "minted",
		"continuing": "same",
		"splitting": "split",
		"merging": "merged",
		"duplicating": "duplicate",
		"copying": "copy",
		"mistaking": "mistaken",
		"recognising": "recognised",
		"losing": "lost",
		"transferring": "transferred",
		"recording": "recorded"}
	for ev in expect:
		if identity_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if identity_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "retire",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := identity_boundary(v, b)
			if rb["variant"] != v \
					or rb["rebound_to_lookalike_by_boundary"] \
					or rb["position_identity_by_boundary"] \
					or rb["gone_shown_present_by_boundary"] \
					or rb["history_replacement_by_boundary"] \
					or rb["unknown_assumed_same_by_boundary"]:
				e.append("boundary " + v + b)
	if identity_boundary("same",
			"sideways")["verdict"] != "unrowed" \
			or identity_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 4:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
