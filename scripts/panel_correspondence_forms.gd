class_name PanelCorrespondenceForms
extends RefCounted

## Prompt 16.42 sole owner: panel
## correspondence forms -- mapped pair
## and mapping kind, key, totality,
## collision, inverse lookup, drift and
## reconciliation table for panel
## opening, tab switching, list
## scrolling and selection, entry
## activation, panel refresh after state
## change, and closing and reopening a
## panel, the correspondence layer only.
## Distinct file and class
## PanelCorrespondenceForms from Prompt
## 16.41 PanelCustodyForms
## (panel_custody_forms.gd) and every
## earlier panel owner 16 to 16.40 named
## in those files and their
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier
## panel correspondence-form owner
## existed.
##
## Cited never restated: host Prompt
## 16.41 exactly as the spec states for
## 16.42, the single correspondence
## record template 70.57 (mapped subject
## pair source side and target side,
## mapping kind one-to-one, one-to-many,
## many-to-one, many-to-many or partial,
## mapping key, totality and coverage,
## collision and ambiguity, inverse
## lookup, drift and desync between
## sides, reconciliation and repair,
## mapping recording, unknown and
## unmapped correspondence, VERIFY
## status per row), subordinate
## registers 140.42 and 444.39 by label
## only, neighbours by label only
## (identity rounds 37 and 58,
## precedence round 35, aggregation
## round 46, absence round 43,
## provenance round 48, selection round
## 50, authority round 52, capacity
## round 56, reversibility round 57,
## representation round 59, dependency
## round 60, custody round 61), and
## fixture contract 6.14. This insert
## mints no rival correspondence
## vocabulary and prints only its own
## rows instantiating the 70.57
## template; built before 70.57 lands,
## its rows print labelled interim and
## the build reports PARTIAL naming
## 70.57.
##
## No faithful quirk -- activating a
## highlighted entry and acting on a
## different object than the highlighted
## line named after a refresh shifted
## the list; a tab advertising contents
## it no longer shows, or a hotkey label
## firing a command other than the entry
## beside it; a source mapped to 2
## targets at once contrary to rows, or
## to none where a mapping is rowed;
## inverse lookup disagreeing with the
## forward mapping; drift undetected or
## repair beyond the rowed sides or by
## an ungranted actor -- is silently
## preserved or fixed; each of the
## exactly 5 hazards is ruled repaired
## interim below, labelled interim,
## project-chosen and non-classic, and
## no 6th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-62-01-F22-16-42-correspondence
## (owner Prompt 16.42, type EVIDENCE,
## deadline before consumers rely on
## this insert): classic 0.47.05 panel
## mapped pairs, mapping kinds, keys,
## totality, collision, inverse lookup,
## drift, reconciliation and recording
## for every row below are unpinned, no
## remembered classic behaviour and no
## invented classic correspondence
## behaviour are baked in, every interim
## row is interim, project-chosen and
## non-classic, and while the row is
## open this prompt and its consumers
## report PARTIAL naming it, never pass.
## Owner not yet wired into any live
## panel system. Interim rows are
## project-chosen and non-classic.

const PROMPT_OWNER := "16.42"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-62-01-F22-16-42-correspondence"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"panel_opening",
	"tab_switching",
	"list_scrolling_selection",
	"entry_activation",
	"panel_refresh",
	"closing_reopening"]

const FORMS: Array[String] = [
	"mapped_pair",
	"mapping_kind",
	"mapping_key",
	"totality_coverage",
	"collision_ambiguity",
	"inverse_lookup",
	"drift_desync",
	"reconciliation_repair",
	"mapping_recording"]

const STEPS: Array[String] = [
	"map",
	"remap",
	"unmap",
	"reconcile"]

const MATRIX := {
	"panel_opening": {
		"mapped_pair": "pair_opening", "mapping_kind": "kind_opening",
		"mapping_key": "key_opening", "totality_coverage": "totality_opening",
		"collision_ambiguity": "collision_opening", "inverse_lookup": "inverse_opening",
		"drift_desync": "drift_opening", "reconciliation_repair": "reconciliation_opening",
		"mapping_recording": "recording_opening"
	},
	"tab_switching": {
		"mapped_pair": "pair_tab", "mapping_kind": "kind_tab",
		"mapping_key": "key_tab", "totality_coverage": "totality_tab",
		"collision_ambiguity": "collision_tab", "inverse_lookup": "inverse_tab",
		"drift_desync": "drift_tab", "reconciliation_repair": "reconciliation_tab",
		"mapping_recording": "recording_tab"
	},
	"list_scrolling_selection": {
		"mapped_pair": "pair_scroll", "mapping_kind": "kind_scroll",
		"mapping_key": "key_scroll", "totality_coverage": "totality_scroll",
		"collision_ambiguity": "collision_scroll", "inverse_lookup": "inverse_scroll",
		"drift_desync": "drift_scroll", "reconciliation_repair": "reconciliation_scroll",
		"mapping_recording": "recording_scroll"
	},
	"entry_activation": {
		"mapped_pair": "pair_activation", "mapping_kind": "kind_activation",
		"mapping_key": "key_activation", "totality_coverage": "totality_activation",
		"collision_ambiguity": "collision_activation", "inverse_lookup": "inverse_activation",
		"drift_desync": "drift_activation", "reconciliation_repair": "reconciliation_activation",
		"mapping_recording": "recording_activation"
	},
	"panel_refresh": {
		"mapped_pair": "pair_refresh", "mapping_kind": "kind_refresh",
		"mapping_key": "key_refresh", "totality_coverage": "totality_refresh",
		"collision_ambiguity": "collision_refresh", "inverse_lookup": "inverse_refresh",
		"drift_desync": "drift_refresh", "reconciliation_repair": "reconciliation_refresh",
		"mapping_recording": "recording_refresh"
	},
	"closing_reopening": {
		"mapped_pair": "pair_reopen", "mapping_kind": "kind_reopen",
		"mapping_key": "key_reopen", "totality_coverage": "totality_reopen",
		"collision_ambiguity": "collision_reopen", "inverse_lookup": "inverse_reopen",
		"drift_desync": "drift_reopen", "reconciliation_repair": "reconciliation_reopen",
		"mapping_recording": "recording_reopen"
	}}
const SURFACE_ROWS := {
	"panel_opening": {
		"correspondence": "correspondence interim: 1 panel opening correspondence by panel, tab, list entry, action, object, hotkey label, selection index, scroll position and successor entry",
		"pair": "pair interim: the mapped subject pair for panel opening, menu or list entry to the action or object it selects, source side, target side and direction print as rowed, or no pair in words; a source mapped to 2 targets at once contrary to rows, or to none where a mapping is rowed, is rejected, and activating a highlighted entry and acting on a different object than the highlighted line named is rejected",
		"kind": "kind interim: whether panel opening mapping is one-to-one, one-to-many, many-to-one, many-to-many or partial prints as rowed, or no kind in words; partial is never presented as total, one-to-many and many-to-one are never collapsed, and colliding is never presented as resolved",
		"key": "key interim: the mapping key joining the sides for panel opening, id, name, position, index or designation, prints as rowed, or no key in words; a key surviving rename, move, split, merge or destroy only where rowed, and highlight following the object or the row number across a refresh prints in words with the losing case shown rather than quietly re-pointing the highlight",
		"totality": "totality interim: whether panel opening coverage is total, which sources and targets must map and which may stay legitimately unmapped, prints as rowed, or no totality in words; unmapped, orphaned and no-mapping rows still print explicitly, distinct from partially-mapped, and partial is never presented as total",
		"collision": "collision interim: collision and ambiguity for panel opening, detection, ordering and resolution, print as rowed, or no collision in words; a tab advertising contents it no longer shows, or a hotkey label firing a command other than the entry beside it, is rejected, and collision or ambiguity resolved against rows or never is rejected",
		"inverse": "inverse interim: whether inverse lookup for panel opening is defined and agrees with the forward mapping prints as rowed, or no inverse in words; inverse lookup disagreeing with the forward mapping is rejected, and an undefined inverse is never presented as agreeing",
		"drift": "drift interim: drift and desync for panel opening when the underlying list gains or loses entries while displayed, an object is renamed, or contents are recomputed under a different filter, with every rename, move, split, merge, destroy and regenerate trigger, print as rowed, or no drift in words; drift undetected is rejected and drifted is never presented as reconciled",
		"reconciliation": "reconciliation interim: detection, reconciliation, repair, repairer and scope for panel opening print as rowed, or no reconciliation in words; repair beyond the rowed sides or by an ungranted actor is rejected, and reconciled is distinct from orphaned, drifted and desynced",
		"recording": "recording interim: mapping, remapping, unmapping and reconciling panel opening record source, target, kind, key, coverage, collision and drift flag and successor mapping, who may read the record, and whether it survives save, load and side destruction",
		"display": "correspondence display interim: panel opening states source, target, kind, key, coverage, collision and drift flag, successor mapping and mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping state"
	},
	"tab_switching": {
		"correspondence": "correspondence interim: 1 tab switching correspondence by panel, tab, list entry, action, object, hotkey label, selection index, scroll position and successor entry",
		"pair": "pair interim: the mapped subject pair for tab switching, tab to the panel contents it shows, source side, target side and direction print as rowed, or no pair in words; a source mapped to 2 targets at once contrary to rows, or to none where a mapping is rowed, is rejected, and activating a highlighted entry and acting on a different object than the highlighted line named is rejected",
		"kind": "kind interim: whether tab switching mapping is one-to-one, one-to-many, many-to-one, many-to-many or partial prints as rowed, or no kind in words; partial is never presented as total, one-to-many and many-to-one are never collapsed, and colliding is never presented as resolved",
		"key": "key interim: the mapping key joining the sides for tab switching, id, name, position, index or designation, prints as rowed, or no key in words; a key surviving rename, move, split, merge or destroy only where rowed, and highlight following the object or the row number across a refresh prints in words with the losing case shown rather than quietly re-pointing the highlight",
		"totality": "totality interim: whether tab switching coverage is total, which sources and targets must map and which may stay legitimately unmapped, prints as rowed, or no totality in words; unmapped, orphaned and no-mapping rows still print explicitly, distinct from partially-mapped, and partial is never presented as total",
		"collision": "collision interim: collision and ambiguity for tab switching, detection, ordering and resolution, print as rowed, or no collision in words; a tab advertising contents it no longer shows, or a hotkey label firing a command other than the entry beside it, is rejected, and collision or ambiguity resolved against rows or never is rejected",
		"inverse": "inverse interim: whether inverse lookup for tab switching is defined and agrees with the forward mapping prints as rowed, or no inverse in words; inverse lookup disagreeing with the forward mapping is rejected, and an undefined inverse is never presented as agreeing",
		"drift": "drift interim: drift and desync for tab switching when the underlying list gains or loses entries while displayed, an object is renamed, or contents are recomputed under a different filter, with every rename, move, split, merge, destroy and regenerate trigger, print as rowed, or no drift in words; drift undetected is rejected and drifted is never presented as reconciled",
		"reconciliation": "reconciliation interim: detection, reconciliation, repair, repairer and scope for tab switching print as rowed, or no reconciliation in words; repair beyond the rowed sides or by an ungranted actor is rejected, and reconciled is distinct from orphaned, drifted and desynced",
		"recording": "recording interim: mapping, remapping, unmapping and reconciling tab switching record source, target, kind, key, coverage, collision and drift flag and successor mapping, who may read the record, and whether it survives save, load and side destruction",
		"display": "correspondence display interim: tab switching states source, target, kind, key, coverage, collision and drift flag, successor mapping and mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping state"
	},
	"list_scrolling_selection": {
		"correspondence": "correspondence interim: 1 list scrolling and selection correspondence by panel, tab, list entry, action, object, hotkey label, selection index, scroll position and successor entry",
		"pair": "pair interim: the mapped subject pair for list scrolling and selection, list entry and selection index to the object highlighted, source side, target side and direction print as rowed, or no pair in words; a source mapped to 2 targets at once contrary to rows, or to none where a mapping is rowed, is rejected, and activating a highlighted entry and acting on a different object than the highlighted line named is rejected",
		"kind": "kind interim: whether list scrolling and selection mapping is one-to-one, one-to-many, many-to-one, many-to-many or partial prints as rowed, or no kind in words; partial is never presented as total, one-to-many and many-to-one are never collapsed, and colliding is never presented as resolved",
		"key": "key interim: the mapping key joining the sides for list scrolling and selection, id, name, position, index or designation, prints as rowed, or no key in words; a key surviving rename, move, split, merge or destroy only where rowed, and highlight following the object or the row number across a refresh prints in words with the losing case shown rather than quietly re-pointing the highlight",
		"totality": "totality interim: whether list scrolling and selection coverage is total, which sources and targets must map and which may stay legitimately unmapped, prints as rowed, or no totality in words; unmapped, orphaned and no-mapping rows still print explicitly, distinct from partially-mapped, and partial is never presented as total",
		"collision": "collision interim: collision and ambiguity for list scrolling and selection, detection, ordering and resolution, print as rowed, or no collision in words; a tab advertising contents it no longer shows, or a hotkey label firing a command other than the entry beside it, is rejected, and collision or ambiguity resolved against rows or never is rejected",
		"inverse": "inverse interim: whether inverse lookup for list scrolling and selection is defined and agrees with the forward mapping prints as rowed, or no inverse in words; inverse lookup disagreeing with the forward mapping is rejected, and an undefined inverse is never presented as agreeing",
		"drift": "drift interim: drift and desync for list scrolling and selection when the underlying list gains or loses entries while displayed, an object is renamed, or contents are recomputed under a different filter, with every rename, move, split, merge, destroy and regenerate trigger, print as rowed, or no drift in words; drift undetected is rejected and drifted is never presented as reconciled",
		"reconciliation": "reconciliation interim: detection, reconciliation, repair, repairer and scope for list scrolling and selection print as rowed, or no reconciliation in words; repair beyond the rowed sides or by an ungranted actor is rejected, and reconciled is distinct from orphaned, drifted and desynced",
		"recording": "recording interim: mapping, remapping, unmapping and reconciling list scrolling and selection record source, target, kind, key, coverage, collision and drift flag and successor mapping, who may read the record, and whether it survives save, load and side destruction",
		"display": "correspondence display interim: list scrolling and selection states source, target, kind, key, coverage, collision and drift flag, successor mapping and mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping state"
	},
	"entry_activation": {
		"correspondence": "correspondence interim: 1 entry activation correspondence by panel, tab, list entry, action, object, hotkey label, selection index, scroll position and successor entry",
		"pair": "pair interim: the mapped subject pair for entry activation, highlighted entry and displayed hotkey label back to its command, source side, target side and direction print as rowed, or no pair in words; a source mapped to 2 targets at once contrary to rows, or to none where a mapping is rowed, is rejected, and activating a highlighted entry and acting on a different object than the highlighted line named is rejected",
		"kind": "kind interim: whether entry activation mapping is one-to-one, one-to-many, many-to-one, many-to-many or partial prints as rowed, or no kind in words; partial is never presented as total, one-to-many and many-to-one are never collapsed, and colliding is never presented as resolved",
		"key": "key interim: the mapping key joining the sides for entry activation, id, name, position, index or designation, prints as rowed, or no key in words; a key surviving rename, move, split, merge or destroy only where rowed, and highlight following the object or the row number across a refresh prints in words with the losing case shown rather than quietly re-pointing the highlight",
		"totality": "totality interim: whether entry activation coverage is total, which sources and targets must map and which may stay legitimately unmapped, prints as rowed, or no totality in words; unmapped, orphaned and no-mapping rows still print explicitly, distinct from partially-mapped, and partial is never presented as total",
		"collision": "collision interim: collision and ambiguity for entry activation, detection, ordering and resolution, print as rowed, or no collision in words; a tab advertising contents it no longer shows, or a hotkey label firing a command other than the entry beside it, is rejected, and collision or ambiguity resolved against rows or never is rejected",
		"inverse": "inverse interim: whether inverse lookup for entry activation is defined and agrees with the forward mapping prints as rowed, or no inverse in words; inverse lookup disagreeing with the forward mapping is rejected, and an undefined inverse is never presented as agreeing",
		"drift": "drift interim: drift and desync for entry activation when the underlying list gains or loses entries while displayed, an object is renamed, or contents are recomputed under a different filter, with every rename, move, split, merge, destroy and regenerate trigger, print as rowed, or no drift in words; drift undetected is rejected and drifted is never presented as reconciled",
		"reconciliation": "reconciliation interim: detection, reconciliation, repair, repairer and scope for entry activation print as rowed, or no reconciliation in words; repair beyond the rowed sides or by an ungranted actor is rejected, and reconciled is distinct from orphaned, drifted and desynced",
		"recording": "recording interim: mapping, remapping, unmapping and reconciling entry activation record source, target, kind, key, coverage, collision and drift flag and successor mapping, who may read the record, and whether it survives save, load and side destruction",
		"display": "correspondence display interim: entry activation states source, target, kind, key, coverage, collision and drift flag, successor mapping and mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping state"
	},
	"panel_refresh": {
		"correspondence": "correspondence interim: 1 panel refresh after state change correspondence by panel, tab, list entry, action, object, hotkey label, selection index, scroll position and successor entry",
		"pair": "pair interim: the mapped subject pair for panel refresh after state change, displayed entry to the object it names after the underlying list changes, source side, target side and direction print as rowed, or no pair in words; a source mapped to 2 targets at once contrary to rows, or to none where a mapping is rowed, is rejected, and activating a highlighted entry and acting on a different object than the highlighted line named is rejected",
		"kind": "kind interim: whether panel refresh after state change mapping is one-to-one, one-to-many, many-to-one, many-to-many or partial prints as rowed, or no kind in words; partial is never presented as total, one-to-many and many-to-one are never collapsed, and colliding is never presented as resolved",
		"key": "key interim: the mapping key joining the sides for panel refresh after state change, id, name, position, index or designation, prints as rowed, or no key in words; a key surviving rename, move, split, merge or destroy only where rowed, and highlight following the object or the row number across a refresh prints in words with the losing case shown rather than quietly re-pointing the highlight",
		"totality": "totality interim: whether panel refresh after state change coverage is total, which sources and targets must map and which may stay legitimately unmapped, prints as rowed, or no totality in words; unmapped, orphaned and no-mapping rows still print explicitly, distinct from partially-mapped, and partial is never presented as total",
		"collision": "collision interim: collision and ambiguity for panel refresh after state change, detection, ordering and resolution, print as rowed, or no collision in words; a tab advertising contents it no longer shows, or a hotkey label firing a command other than the entry beside it, is rejected, and collision or ambiguity resolved against rows or never is rejected",
		"inverse": "inverse interim: whether inverse lookup for panel refresh after state change is defined and agrees with the forward mapping prints as rowed, or no inverse in words; inverse lookup disagreeing with the forward mapping is rejected, and an undefined inverse is never presented as agreeing",
		"drift": "drift interim: drift and desync for panel refresh after state change when the underlying list gains or loses entries while displayed, an object is renamed, or contents are recomputed under a different filter, with every rename, move, split, merge, destroy and regenerate trigger, print as rowed, or no drift in words; drift undetected is rejected and drifted is never presented as reconciled",
		"reconciliation": "reconciliation interim: detection, reconciliation, repair, repairer and scope for panel refresh after state change print as rowed, or no reconciliation in words; repair beyond the rowed sides or by an ungranted actor is rejected, and reconciled is distinct from orphaned, drifted and desynced",
		"recording": "recording interim: mapping, remapping, unmapping and reconciling panel refresh after state change record source, target, kind, key, coverage, collision and drift flag and successor mapping, who may read the record, and whether it survives save, load and side destruction",
		"display": "correspondence display interim: panel refresh after state change states source, target, kind, key, coverage, collision and drift flag, successor mapping and mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping state"
	},
	"closing_reopening": {
		"correspondence": "correspondence interim: 1 closing and reopening a panel correspondence by panel, tab, list entry, action, object, hotkey label, selection index, scroll position and successor entry",
		"pair": "pair interim: the mapped subject pair for closing and reopening a panel, former entry, tab and hotkey label to their successor on reopening, source side, target side and direction print as rowed, or no pair in words; a source mapped to 2 targets at once contrary to rows, or to none where a mapping is rowed, is rejected, and activating a highlighted entry and acting on a different object than the highlighted line named is rejected",
		"kind": "kind interim: whether closing and reopening a panel mapping is one-to-one, one-to-many, many-to-one, many-to-many or partial prints as rowed, or no kind in words; partial is never presented as total, one-to-many and many-to-one are never collapsed, and colliding is never presented as resolved",
		"key": "key interim: the mapping key joining the sides for closing and reopening a panel, id, name, position, index or designation, prints as rowed, or no key in words; a key surviving rename, move, split, merge or destroy only where rowed, and highlight following the object or the row number across a refresh prints in words with the losing case shown rather than quietly re-pointing the highlight",
		"totality": "totality interim: whether closing and reopening a panel coverage is total, which sources and targets must map and which may stay legitimately unmapped, prints as rowed, or no totality in words; unmapped, orphaned and no-mapping rows still print explicitly, distinct from partially-mapped, and partial is never presented as total",
		"collision": "collision interim: collision and ambiguity for closing and reopening a panel, detection, ordering and resolution, print as rowed, or no collision in words; a tab advertising contents it no longer shows, or a hotkey label firing a command other than the entry beside it, is rejected, and collision or ambiguity resolved against rows or never is rejected",
		"inverse": "inverse interim: whether inverse lookup for closing and reopening a panel is defined and agrees with the forward mapping prints as rowed, or no inverse in words; inverse lookup disagreeing with the forward mapping is rejected, and an undefined inverse is never presented as agreeing",
		"drift": "drift interim: drift and desync for closing and reopening a panel when the underlying list gains or loses entries while displayed, an object is renamed, or contents are recomputed under a different filter, with every rename, move, split, merge, destroy and regenerate trigger, print as rowed, or no drift in words; drift undetected is rejected and drifted is never presented as reconciled",
		"reconciliation": "reconciliation interim: detection, reconciliation, repair, repairer and scope for closing and reopening a panel print as rowed, or no reconciliation in words; repair beyond the rowed sides or by an ungranted actor is rejected, and reconciled is distinct from orphaned, drifted and desynced",
		"recording": "recording interim: mapping, remapping, unmapping and reconciling closing and reopening a panel record source, target, kind, key, coverage, collision and drift flag and successor mapping, who may read the record, and whether it survives save, load and side destruction",
		"display": "correspondence display interim: closing and reopening a panel states source, target, kind, key, coverage, collision and drift flag, successor mapping and mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping state"
	}}
const FORM_ROWS := {
	"mapped_pair": {
		"template_form": "mapped subject pair interim in 70.57 terms: source side and target side with direction, distinct from mapping kind",
		"behaviour": "behaviour interim: every row names its source side and target side or no pair in words; unmapped, orphaned and no-mapping rows still print, distinct from partially-mapped or merely unrecorded, and no-mapping carries no kind, key, totality, collision, inverse, drift or reconciliation; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"},
	"mapping_kind": {
		"template_form": "mapping kind interim in 70.57 terms: one-to-one, one-to-many, many-to-one, many-to-many or partial, distinct from mapping key",
		"behaviour": "behaviour interim: kind prints as rowed or no kind in words; mapped and partially-mapped, unmapped and no-mapping, colliding and ambiguous, drifted and desynced, and reconciled and orphaned are never collapsed, and partial is never presented as total; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"},
	"mapping_key": {
		"template_form": "mapping key interim in 70.57 terms: id, name, position, index or designation joining the sides, distinct from mapped pair",
		"behaviour": "behaviour interim: key prints as rowed or no key in words; whether highlight follows the object or the row number across a refresh prints in words with the losing case shown, never quietly re-pointing the highlight; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"},
	"totality_coverage": {
		"template_form": "totality and coverage interim in 70.57 terms: which sources and targets must map and which may stay legitimately unmapped, distinct from mapping kind",
		"behaviour": "behaviour interim: totality prints as rowed or no totality in words; an empty list, a list longer than the panel, selection on the last entry as it is removed, and reopening a panel after its subject was deleted each print their own outcome; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"},
	"collision_ambiguity": {
		"template_form": "collision and ambiguity interim in 70.57 terms: detection, ordering and resolution, distinct from drift",
		"behaviour": "behaviour interim: collision prints as rowed or no collision in words; a source mapped to 2 targets contrary to rows is rejected, and collision or ambiguity resolved against rows or never is rejected; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"},
	"inverse_lookup": {
		"template_form": "inverse lookup interim in 70.57 terms: whether defined and agreeing with the forward mapping, distinct from reconciliation",
		"behaviour": "behaviour interim: inverse prints as rowed or no inverse in words; inverse lookup disagreeing with the forward mapping is rejected, and an undefined inverse never prints as agreeing; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"},
	"drift_desync": {
		"template_form": "drift and desync interim in 70.57 terms: list gains or losses while displayed, rename, or contents recomputed under a different filter, distinct from collision",
		"behaviour": "behaviour interim: drift prints as rowed or no drift in words; every rename, move, split, merge, destroy and regenerate trigger prints, drift undetected is rejected, and drifted or desynced never prints as reconciled; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"},
	"reconciliation_repair": {
		"template_form": "reconciliation and repair interim in 70.57 terms: detection, repairer and scope, distinct from inverse lookup",
		"behaviour": "behaviour interim: reconciliation prints as rowed or no reconciliation in words; repair beyond the rowed sides or by an ungranted actor is rejected, and reconciled stays distinct from orphaned; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"},
	"mapping_recording": {
		"template_form": "mapping recording interim in 70.57 terms: the surviving record of source, target, kind, key, coverage, collision and drift flag and successor mapping, distinct from display",
		"behaviour": "behaviour interim: mapping, remapping, unmapping and reconciling all record source, target, kind, key, coverage, collision and drift flag and successor mapping, citing provenance and persistence by label only; mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping each print as themselves"}
}

const UNKNOWN := "unknown and unmapped interim: a mapped pair, kind, key, totality, collision, inverse, drift or reconciliation fact that is unmapped prints unknown correspondence with the missing fact named, distinct from no-mapping, where no mapping is rowed, from unmapped, and from orphaned or merely unrecorded; unknown correspondence is never shown as mapped, total or reconciled and gets no invented source, target, key or repairer"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve mapped subject pair, mapping kind, mapping key, totality and coverage, collision and ambiguity, inverse lookup, drift and desync, reconciliation and repair and recording state exactly as rowed, including re-judging on load, or print the recomputation point; no boundary silently maps, remaps, unmaps, reconciles or invents correspondence"
const JOINT := "joint correspondence interim: joint changes compose row-by-row per surface, form and transition, and source and target, or entry and successor, where they diverge each carry their own row and key rather than inheriting the other mapping outcome silently, never ordering accident, and no panel correspondence silently maps into another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a mapped pair, kind, key, totality, collision, inverse, drift or reconciliation claim only"
const COMPUTER := "decision and audit record interim: the panel owner decides correspondence state at map, remap, unmap and reconcile commit, before any act it gates; the surviving record names the mapped subject pair, mapping kind, mapping key, totality and coverage, collision and ambiguity, inverse lookup, drift and desync, reconciliation and repair, owner, panel row, readers and boundary outcome, so a disputed correspondence is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"highlighted_entry_acts_on_different_object_after_refresh": "repaired",
	"tab_advertises_missing_contents_hotkey_fires_other_command": "repaired",
	"source_two_targets_or_none_where_rowed": "repaired",
	"inverse_lookup_disagrees_with_forward": "repaired",
	"drift_undetected_repair_beyond_rowed_or_ungranted": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"mapped",
	"unmapped",
	"partially_mapped",
	"colliding",
	"ambiguous",
	"drifted",
	"desynced",
	"reconciled",
	"orphaned",
	"no_mapping"]


static func correspondence_row(surface: String,
		form: String, step: String) -> Dictionary:
	if surface not in SURFACES:
		return {"standing": "rejected_unknown_surface",
			"interim": true, "verify": [VRF_ID]}
	if form not in FORMS:
		return {"standing": "rejected_unknown_form",
			"interim": true, "verify": [VRF_ID]}
	if step not in STEPS:
		return {"standing": "rejected_unknown_step",
			"interim": true, "verify": [VRF_ID]}
	var s: Dictionary = SURFACE_ROWS[surface]
	var f: Dictionary = FORM_ROWS[form]
	var standing := str(MATRIX[surface][form])
	var behaviour := str(f["behaviour"])
	if step == "map":
		behaviour += "; transition map interim: opening a panel, switching tab, scrolling, selecting an entry, activating it, or refreshing after the underlying list changes creates the mapping only as rowed, with source side, target side, direction, kind and key named"
	elif step == "remap":
		behaviour += "; transition remap interim: the mapping moves only as rowed, with successor entry, selection index and scroll position printed, and whether highlight follows the object or the row number shown with the losing case rather than quietly re-pointing the highlight"
	elif step == "unmap":
		behaviour += "; transition unmap interim: the mapping is destroyed only as rowed, unmapped, orphaned and no-mapping outcomes print explicitly, and a source left mapped to none where a mapping is rowed is rejected"
	else:
		behaviour += "; transition reconcile interim: drift and collision are detected and repaired only within the rowed sides by the rowed repairer, inverse lookup is checked against the forward mapping, and save, load, transform and transfer preserve correspondence state exactly as rowed, including re-judging on load, or print the recomputation point, and never silently map, remap, unmap, reconcile or invent correspondence at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_correspondence": str(s["correspondence"]),
		"standing": standing,
		"correspondence_form": str(f["template_form"]),
		"mapped_pair": str(s["pair"]),
		"mapping_kind": str(s["kind"]),
		"mapping_key": str(s["key"]),
		"totality_coverage": str(s["totality"]),
		"collision_ambiguity": str(s["collision"]),
		"inverse_lookup": str(s["inverse"]),
		"drift_desync": str(s["drift"]),
		"reconciliation_repair": str(s["reconciliation"]),
		"mapping_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_unmapped": UNKNOWN,
		"joint_correspondence": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed correspondence shows no invented source, target, key or repairer, where a row grants no surface no surface prints in words, and no surface presents interim as classic, partial as total, colliding or ambiguous as resolved, drifted or desynced as reconciled, or orphaned, unmapped and no-mapping as still mapped",
		"template_cited": "70.57",
		"host_cited": "16.41",
		"parallel_registers_cited": "140.42 and 444.39 by label only",
		"neighbours_cited": "identity rounds 37 and 58, precedence round 35, aggregation round 46, absence round 43, provenance round 48, selection round 50, authority round 52, capacity round 56, reversibility round 57, representation round 59, dependency round 60, custody round 61 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged mapped, unmapped, partially-mapped, colliding, ambiguous, drifted, desynced, reconciled, orphaned and no-mapping panel openings, tab switchings, list scrollings and selections, entry activations, panel refreshes after state change, and closings and reopenings taken through mapping, remapping, unmapping, reconciling, renaming, moving, splitting, merging, destroying either side and boundary steps as negative controls for each other",
			"negative_assertions": [
				"activating a highlighted entry acts on a different object than the highlighted line named, after a refresh shifted the list",
				"a tab advertises contents it no longer shows, or a hotkey label fires a command other than the entry beside it",
				"a source is mapped to 2 targets at once contrary to rows, or to none where a mapping is rowed",
				"inverse lookup disagrees with the forward mapping",
				"drift goes undetected, or repair runs beyond the rowed sides or by an ungranted actor",
				"mapped collapses with partially-mapped, unmapped with no-mapping, colliding with ambiguous, drifted with desynced, or reconciled with orphaned without a row",
				"partial prints as total, or colliding or ambiguous prints as resolved",
				"drifted or desynced prints as reconciled, or orphaned, unmapped or no-mapping prints as still mapped",
				"unknown correspondence prints as mapped, total or reconciled, or invented classic correspondence behaviour is printed",
				"rival vocabulary against 70.57, host 16.41 restated, a row lacks 70.57 fields, or an interim correspondence rule is presented as classic"],
			"outside_data_save": true,
			"listed_in_start_playing": false,
			"writes_gamelog_legends_records": false,
			"cleanup": "remove fixture world; play save, "
				+ "legends, gamelog and RNG unchanged",
			"status": "PARTIAL-until-staged-genuine",
			"verify": [VRF_ID]})
	return legs

static func census() -> Dictionary:
	var counts := {}
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var standing := str(correspondence_row(
					surface, form, step)["standing"])
				counts[standing] = int(counts.get(standing, 0)) + 1
	var by_prefix := {}
	for standing in counts:
		var prefix := str(standing).split("_")[0]
		by_prefix[prefix] = int(by_prefix.get(prefix, 0)) + int(counts[standing])
	return {"surfaces": SURFACES.size(),
		"forms": FORMS.size(),
		"steps": STEPS.size(),
		"rows": SURFACES.size() * FORMS.size() * STEPS.size(),
		"pair_rows": int(by_prefix.get("pair", 0)),
		"kind_rows": int(by_prefix.get("kind", 0)),
		"key_rows": int(by_prefix.get("key", 0)),
		"totality_rows": int(by_prefix.get("totality", 0)),
		"collision_rows": int(by_prefix.get("collision", 0)),
		"inverse_rows": int(by_prefix.get("inverse", 0)),
		"drift_rows": int(by_prefix.get("drift", 0)),
		"reconciliation_rows": int(by_prefix.get("reconciliation", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 9 or int(c["steps"]) != 4 or int(c["rows"]) != 216 \
			or int(c["pair_rows"]) != 24 or int(c["kind_rows"]) != 24 or int(c["key_rows"]) != 24 \
			or int(c["totality_rows"]) != 24 or int(c["collision_rows"]) != 24 or int(c["inverse_rows"]) != 24 \
			or int(c["drift_rows"]) != 24 or int(c["reconciliation_rows"]) != 24 or int(c["recording_rows"]) != 24 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := correspondence_row(surface, form, step)
				if  \
						str(r["panel_correspondence"]).is_empty() or str(r["correspondence_form"]).is_empty() \
						or not str(r["mapped_pair"]).contains("pair") or not str(r["mapping_kind"]).contains("kind") \
						or not str(r["mapping_key"]).contains("key") or not str(r["totality_coverage"]).contains("totality") \
						or not str(r["collision_ambiguity"]).contains("collision") or not str(r["inverse_lookup"]).contains("inverse") \
						or not str(r["drift_desync"]).contains("drift") or not str(r["reconciliation_repair"]).contains("reconciliation") \
						or not str(r["mapping_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_unmapped"]).contains("never shown as mapped") or not str(r["joint_correspondence"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented source, target, key or repairer") or str(r["template_cited"]) != "70.57" \
						or str(r["host_cited"]) != "16.41" or str(r["parallel_registers_cited"]) != "140.42 and 444.39 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var highlight := correspondence_row("panel_refresh", "mapped_pair", "remap")
	if not str(highlight["mapped_pair"]).contains("acting on a different object than the highlighted line named is rejected"):
		errs.append("highlight different object")
	var tab := correspondence_row("tab_switching", "collision_ambiguity", "map")
	if not str(tab["collision_ambiguity"]).contains("a tab advertising contents it no longer shows"):
		errs.append("tab contents")
	var hotkey := correspondence_row("entry_activation", "collision_ambiguity", "map")
	if not str(hotkey["collision_ambiguity"]).contains("hotkey label firing a command other than the entry beside it"):
		errs.append("hotkey other command")
	var inverse := correspondence_row("panel_opening", "inverse_lookup", "reconcile")
	if not str(inverse["inverse_lookup"]).contains("inverse lookup disagreeing with the forward mapping is rejected"):
		errs.append("inverse disagree")
	var drift := correspondence_row("closing_reopening", "drift_desync", "reconcile")
	if not str(drift["drift_desync"]).contains("drift undetected is rejected"):
		errs.append("drift undetected")
	var boundary := correspondence_row("panel_opening", "mapped_pair", "reconcile")
	if not str(boundary["behaviour"]).contains("never silently map, remap, unmap, reconcile or invent"):
		errs.append("boundary correspondence")
	if str(correspondence_row("nope", "mapped_pair", "map")["standing"]) != "rejected_unknown_surface" \
			or str(correspondence_row("panel_opening", "nope", "map")["standing"]) != "rejected_unknown_form" \
			or str(correspondence_row("panel_opening", "mapped_pair", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 5:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs

