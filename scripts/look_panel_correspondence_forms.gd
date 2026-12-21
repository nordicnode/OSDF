class_name LookPanelCorrespondenceForms
extends RefCounted
## Prompt 15.40 sole owner: look-panel correspondence forms.
## Host Prompt 15.39 cited, none restated. Correspondence
## template Prompt 70.57 cited (mapped subject pair (source
## side and target side), mapping kind (one-to-one/one-to-
## many/many-to-one/many-to-many/partial), mapping key,
## totality/coverage, collision/ambiguity, inverse lookup,
## drift/desync between sides, reconciliation/repair, mapping
## recording; neighbours identity 37/58, precedence 35,
## aggregation 46, absence 43, provenance 48, selection 50,
## authority 52, capacity 56, reversibility 57, representation
## 59, dependency 60 and custody 61 cited by label only, never
## restated; registers 140.42/444.39 by label only). Built
## before 70.57 lands, rows are interim and report PARTIAL
## naming 70.57.
## PARTIAL naming VERIFY-62-01-F21-15-40-correspondence: no
## staged genuine 0.47.05 observation pins any look-panel
## mapped pair, mapping kind, key, totality, collision,
## inverse lookup, drift, reconciliation or recording ruling,
## and no remembered or invented classic correspondence
## behaviour is baked in. Interim rows are project-chosen,
## non-classic: cursor tile maps one-to-many to its listed
## contents, each listed entry and each description maps one-
## to-one to the unit, item, building or feature it names, and
## the join key is subject identity (tile position for the
## cursor tile), never name, designation or list index alone;
## selection is keyed by subject identity and never by list
## position, so when a reorder, arrival or departure moves the
## index away from the selected subject under a stationary
## cursor, identity wins, the marker and description follow
## the subject, and the panel never shows a different unit or
## item than the line named; every listed entry maps to
## exactly one present subject and every present known content
## is listed or stated omitted, an empty tile is legitimately
## unmapped, overflow is partially-mapped and stated, and
## unknown coverage is printed unknown, never assumed total;
## colliding (two entries or keys claim one subject) and
## ambiguous (one entry could denote two subjects) stay
## distinct, are ordered by explicit player selection then
## panel listing order, and the loser is recorded deferred;
## inverse lookup is defined and must agree with the forward
## mapping, disagreement being desynced; drift from rename,
## move, split, merge, destroy or regenerate is detected on
## re-judgement from stored state, drifted and desynced stay
## distinct, and the panel repairs only the rowed sides by re-
## deriving entries, selection and description by identity, an
## orphaned entry stating its subject gone and a successor
## never substituted as the original; mappings are re-judged
## on load and rulings persist exactly across save, transform
## and transfer. Boundary outcomes: an empty tile maps to no
## entries, stated unmapped; a tile with more contents than
## fit the panel is partially-mapped with omission stated; the
## cursor at a map edge maps only the real tile and invents no
## off-map contents; a subject leaving mid-description states
## the subject gone or moved and never describes its successor
## as it. Owner not yet wired into the live look panel.

const SURFACES := ["cursor_movement", "tile_content_listing", "entry_selection", "description_display", "contents_changing_stationary_cursor", "leaving_reentering_look_mode"]
const FORMS := ["mapped_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"]
const TRANSITIONS := ["map", "remap", "unmap", "reconcile"]
const VARIANTS := ["mapped", "unmapped", "partially_mapped", "colliding", "ambiguous", "drifted", "desynced", "reconciled", "orphaned", "no_mapping"]
# Every surface/form crossing names a real correspondence
# question, so all 54 crossings are rowed and none is
# impossible; unmapped, orphaned and no-mapping are variants,
# not crossings, and print distinct from partially-mapped or
# merely unrecorded.
const ROWED := {
	"cursor_movement": ["mapped_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"tile_content_listing": ["mapped_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"entry_selection": ["mapped_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"description_display": ["mapped_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"contents_changing_stationary_cursor": ["mapped_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
	"leaving_reentering_look_mode": ["mapped_pair", "mapping_kind", "mapping_key", "totality_coverage", "collision_ambiguity", "inverse_lookup", "drift_desync", "reconciliation_repair", "mapping_recording"],
}
const PAIR := {
	"cursor_movement": "mapped pair at cursor movement: mapped subject pair (source side and target side) names both sides and the direction in words: cursor tile maps to the contents listed for it, each listed entry maps back to the unit, item, building or feature it names, and description text maps to its subject; source and target are never swapped silently, a successor entry is a new pair and never the original pair, and container and contents and subject and successor carry separate pairs; moving the cursor creates a new cursor-tile-to-contents pair and destroys the prior tile pair in words",
	"tile_content_listing": "mapped pair at tile content listing: mapped subject pair (source side and target side) names both sides and the direction in words: cursor tile maps to the contents listed for it, each listed entry maps back to the unit, item, building or feature it names, and description text maps to its subject; source and target are never swapped silently, a successor entry is a new pair and never the original pair, and container and contents and subject and successor carry separate pairs; the tile is source and its listed contents are targets, and each listed entry is in turn source to the subject it names",
	"entry_selection": "mapped pair at entry selection: mapped subject pair (source side and target side) names both sides and the direction in words: cursor tile maps to the contents listed for it, each listed entry maps back to the unit, item, building or feature it names, and description text maps to its subject; source and target are never swapped silently, a successor entry is a new pair and never the original pair, and container and contents and subject and successor carry separate pairs; the selected entry is source and the unit, item, building or feature it names is target, in that direction",
	"description_display": "mapped pair at description display: mapped subject pair (source side and target side) names both sides and the direction in words: cursor tile maps to the contents listed for it, each listed entry maps back to the unit, item, building or feature it names, and description text maps to its subject; source and target are never swapped silently, a successor entry is a new pair and never the original pair, and container and contents and subject and successor carry separate pairs; the description text is source and its subject is target, and the description never denotes a different subject than its pair states",
	"contents_changing_stationary_cursor": "mapped pair at contents changing under a stationary cursor: mapped subject pair (source side and target side) names both sides and the direction in words: cursor tile maps to the contents listed for it, each listed entry maps back to the unit, item, building or feature it names, and description text maps to its subject; source and target are never swapped silently, a successor entry is a new pair and never the original pair, and container and contents and subject and successor carry separate pairs; the stationary cursor tile stays source while contents entering or leaving create or destroy their entry pairs under it",
	"leaving_reentering_look_mode": "mapped pair at leaving and re-entering look mode: mapped subject pair (source side and target side) names both sides and the direction in words: cursor tile maps to the contents listed for it, each listed entry maps back to the unit, item, building or feature it names, and description text maps to its subject; source and target are never swapped silently, a successor entry is a new pair and never the original pair, and container and contents and subject and successor carry separate pairs; leaving destroys the live pairs and re-entering creates fresh pairs from stored state, never reviving a destroyed pair as live",
}
const KIND := {
	"cursor_movement": "mapping kind at cursor movement: mapping kind is one-to-one, one-to-many, many-to-one, many-to-many or partial, stated per pair and never upgraded silently: cursor tile to contents is one-to-many, each listed entry to its subject and description to subject are one-to-one, several entries naming one subject are many-to-one only where rowed, and partial is never presented as total or as one-to-one; the new cursor tile maps one-to-many to its contents, or partial where contents are legitimately unlisted and stated",
	"tile_content_listing": "mapping kind at tile content listing: mapping kind is one-to-one, one-to-many, many-to-one, many-to-many or partial, stated per pair and never upgraded silently: cursor tile to contents is one-to-many, each listed entry to its subject and description to subject are one-to-one, several entries naming one subject are many-to-one only where rowed, and partial is never presented as total or as one-to-one; tile to contents is one-to-many and each entry to subject is one-to-one, with overflow stated partial, never total",
	"entry_selection": "mapping kind at entry selection: mapping kind is one-to-one, one-to-many, many-to-one, many-to-many or partial, stated per pair and never upgraded silently: cursor tile to contents is one-to-many, each listed entry to its subject and description to subject are one-to-one, several entries naming one subject are many-to-one only where rowed, and partial is never presented as total or as one-to-one; one selected entry maps one-to-one to one subject; a source mapped to two targets at once is unrowed",
	"description_display": "mapping kind at description display: mapping kind is one-to-one, one-to-many, many-to-one, many-to-many or partial, stated per pair and never upgraded silently: cursor tile to contents is one-to-many, each listed entry to its subject and description to subject are one-to-one, several entries naming one subject are many-to-one only where rowed, and partial is never presented as total or as one-to-one; description maps one-to-one to its subject; one description denoting two subjects is unrowed",
	"contents_changing_stationary_cursor": "mapping kind at contents changing under a stationary cursor: mapping kind is one-to-one, one-to-many, many-to-one, many-to-many or partial, stated per pair and never upgraded silently: cursor tile to contents is one-to-many, each listed entry to its subject and description to subject are one-to-one, several entries naming one subject are many-to-one only where rowed, and partial is never presented as total or as one-to-one; kind is re-judged as contents enter or leave, and a kind change is stated, never silent",
	"leaving_reentering_look_mode": "mapping kind at leaving and re-entering look mode: mapping kind is one-to-one, one-to-many, many-to-one, many-to-many or partial, stated per pair and never upgraded silently: cursor tile to contents is one-to-many, each listed entry to its subject and description to subject are one-to-one, several entries naming one subject are many-to-one only where rowed, and partial is never presented as total or as one-to-one; kinds are recomputed on re-entry from stored state and may differ from the closed session, stated in words",
}
const KEY := {
	"cursor_movement": "mapping key at cursor movement: mapping key joins the sides and is subject identity for entries and descriptions and tile position for the cursor tile; name, list index and designation are display aids only and never the join key alone, selection is keyed by subject identity and never by list position, and when identity and index part company under a reorder identity wins and the index is recomputed or stated stale; the cursor tile is keyed by its position and its contents by their subject identities, never by listing index",
	"tile_content_listing": "mapping key at tile content listing: mapping key joins the sides and is subject identity for entries and descriptions and tile position for the cursor tile; name, list index and designation are display aids only and never the join key alone, selection is keyed by subject identity and never by list position, and when identity and index part company under a reorder identity wins and the index is recomputed or stated stale; each entry joins to its subject by subject identity; identical names are distinguished by identity, never merged by name",
	"entry_selection": "mapping key at entry selection: mapping key joins the sides and is subject identity for entries and descriptions and tile position for the cursor tile; name, list index and designation are display aids only and never the join key alone, selection is keyed by subject identity and never by list position, and when identity and index part company under a reorder identity wins and the index is recomputed or stated stale; selection follows the subject identity the entry named, so a reorder moves the marker with the subject and never onto a different subject at the old index",
	"description_display": "mapping key at description display: mapping key joins the sides and is subject identity for entries and descriptions and tile position for the cursor tile; name, list index and designation are display aids only and never the join key alone, selection is keyed by subject identity and never by list position, and when identity and index part company under a reorder identity wins and the index is recomputed or stated stale; the description joins to its subject by identity, so a rename changes the text and never rebinds the description to a namesake",
	"contents_changing_stationary_cursor": "mapping key at contents changing under a stationary cursor: mapping key joins the sides and is subject identity for entries and descriptions and tile position for the cursor tile; name, list index and designation are display aids only and never the join key alone, selection is keyed by subject identity and never by list position, and when identity and index part company under a reorder identity wins and the index is recomputed or stated stale; contents entering, leaving or reordering under a stationary cursor keep their identity keys and the selection index is recomputed from identity",
	"leaving_reentering_look_mode": "mapping key at leaving and re-entering look mode: mapping key joins the sides and is subject identity for entries and descriptions and tile position for the cursor tile; name, list index and designation are display aids only and never the join key alone, selection is keyed by subject identity and never by list position, and when identity and index part company under a reorder identity wins and the index is recomputed or stated stale; keys are re-derived from stored state on re-entry; a remembered index from the closed session is never a key",
}
const TOTALITY := {
	"cursor_movement": "totality coverage at cursor movement: totality/coverage states whether coverage is total or some sides legitimately unmapped: every listed entry maps to exactly one present subject, every present known content is listed or stated omitted, an empty tile is legitimately unmapped with no entries invented, overflow beyond the panel is partially-mapped and stated, and unknown coverage is printed unknown, never assumed total; the new tile listing is total for its known contents or stated partial, and the prior tile coverage ends with its pair",
	"tile_content_listing": "totality coverage at tile content listing: totality/coverage states whether coverage is total or some sides legitimately unmapped: every listed entry maps to exactly one present subject, every present known content is listed or stated omitted, an empty tile is legitimately unmapped with no entries invented, overflow beyond the panel is partially-mapped and stated, and unknown coverage is printed unknown, never assumed total; a tile with more contents than fit the panel is partially-mapped with the omission stated, never presented total",
	"entry_selection": "totality coverage at entry selection: totality/coverage states whether coverage is total or some sides legitimately unmapped: every listed entry maps to exactly one present subject, every present known content is listed or stated omitted, an empty tile is legitimately unmapped with no entries invented, overflow beyond the panel is partially-mapped and stated, and unknown coverage is printed unknown, never assumed total; the selected entry must map to a present subject; a selected entry mapping to none where a mapping is rowed is unrowed",
	"description_display": "totality coverage at description display: totality/coverage states whether coverage is total or some sides legitimately unmapped: every listed entry maps to exactly one present subject, every present known content is listed or stated omitted, an empty tile is legitimately unmapped with no entries invented, overflow beyond the panel is partially-mapped and stated, and unknown coverage is printed unknown, never assumed total; the description covers its one subject totally or states the part it does not cover, never partial as total",
	"contents_changing_stationary_cursor": "totality coverage at contents changing under a stationary cursor: totality/coverage states whether coverage is total or some sides legitimately unmapped: every listed entry maps to exactly one present subject, every present known content is listed or stated omitted, an empty tile is legitimately unmapped with no entries invented, overflow beyond the panel is partially-mapped and stated, and unknown coverage is printed unknown, never assumed total; arrivals are listed and departures unlisted on re-judgement, so coverage never lists contents that have left or omits a present occupant silently",
	"leaving_reentering_look_mode": "totality coverage at leaving and re-entering look mode: totality/coverage states whether coverage is total or some sides legitimately unmapped: every listed entry maps to exactly one present subject, every present known content is listed or stated omitted, an empty tile is legitimately unmapped with no entries invented, overflow beyond the panel is partially-mapped and stated, and unknown coverage is printed unknown, never assumed total; coverage is judged afresh on re-entry; closed-session coverage is a record only and never live totality",
}
const COLLISION := {
	"cursor_movement": "collision ambiguity at cursor movement: collision/ambiguity is detected and stated, never silently resolved: colliding means two entries or keys claim one subject or one key, ambiguous means one entry could denote two subjects, and the two stay distinct; ordering is the player's explicit selection first and otherwise panel listing order, interim and project-chosen, the loser is recorded deferred, and colliding or ambiguous is never presented as resolved; contents of the new tile claiming one subject or key are stated colliding before any selection is trusted",
	"tile_content_listing": "collision ambiguity at tile content listing: collision/ambiguity is detected and stated, never silently resolved: colliding means two entries or keys claim one subject or one key, ambiguous means one entry could denote two subjects, and the two stay distinct; ordering is the player's explicit selection first and otherwise panel listing order, interim and project-chosen, the loser is recorded deferred, and colliding or ambiguous is never presented as resolved; duplicate entries for one subject are colliding and an entry readable as two subjects is ambiguous, each stated on its row",
	"entry_selection": "collision ambiguity at entry selection: collision/ambiguity is detected and stated, never silently resolved: colliding means two entries or keys claim one subject or one key, ambiguous means one entry could denote two subjects, and the two stay distinct; ordering is the player's explicit selection first and otherwise panel listing order, interim and project-chosen, the loser is recorded deferred, and colliding or ambiguous is never presented as resolved; selecting a colliding or ambiguous entry resolves only by the stated ordering and records the deferred loser",
	"description_display": "collision ambiguity at description display: collision/ambiguity is detected and stated, never silently resolved: colliding means two entries or keys claim one subject or one key, ambiguous means one entry could denote two subjects, and the two stay distinct; ordering is the player's explicit selection first and otherwise panel listing order, interim and project-chosen, the loser is recorded deferred, and colliding or ambiguous is never presented as resolved; a description that could denote two subjects is ambiguous and is never shown as denoting one until resolved by the stated ordering",
	"contents_changing_stationary_cursor": "collision ambiguity at contents changing under a stationary cursor: collision/ambiguity is detected and stated, never silently resolved: colliding means two entries or keys claim one subject or one key, ambiguous means one entry could denote two subjects, and the two stay distinct; ordering is the player's explicit selection first and otherwise panel listing order, interim and project-chosen, the loser is recorded deferred, and colliding or ambiguous is never presented as resolved; an arrival creating a key clash under a stationary cursor is detected on re-judgement and stated colliding, never merged silently",
	"leaving_reentering_look_mode": "collision ambiguity at leaving and re-entering look mode: collision/ambiguity is detected and stated, never silently resolved: colliding means two entries or keys claim one subject or one key, ambiguous means one entry could denote two subjects, and the two stay distinct; ordering is the player's explicit selection first and otherwise panel listing order, interim and project-chosen, the loser is recorded deferred, and colliding or ambiguous is never presented as resolved; a collision pending at close is recorded and re-judged on re-entry, never resolved by closing",
}
const INVERSE := {
	"cursor_movement": "inverse lookup at cursor movement: inverse lookup is defined for every rowed pair and must agree with the forward mapping: from a subject the panel can find its entry and tile, from an entry its subject, and from a description its subject; inverse lookup disagreeing with the forward mapping is desynced, detected and stated, and never presented as mapped; from each listed content the inverse lookup returns the cursor tile, and disagreement is desynced",
	"tile_content_listing": "inverse lookup at tile content listing: inverse lookup is defined for every rowed pair and must agree with the forward mapping: from a subject the panel can find its entry and tile, from an entry its subject, and from a description its subject; inverse lookup disagreeing with the forward mapping is desynced, detected and stated, and never presented as mapped; forward tile-to-contents and inverse subject-to-tile lookups name the same tile for every listed subject",
	"entry_selection": "inverse lookup at entry selection: inverse lookup is defined for every rowed pair and must agree with the forward mapping: from a subject the panel can find its entry and tile, from an entry its subject, and from a description its subject; inverse lookup disagreeing with the forward mapping is desynced, detected and stated, and never presented as mapped; the selected subject inverse-maps to the selected entry, so the line named and the subject shown are the same",
	"description_display": "inverse lookup at description display: inverse lookup is defined for every rowed pair and must agree with the forward mapping: from a subject the panel can find its entry and tile, from an entry its subject, and from a description its subject; inverse lookup disagreeing with the forward mapping is desynced, detected and stated, and never presented as mapped; the subject inverse-maps to its description and the description forward-maps to that same subject",
	"contents_changing_stationary_cursor": "inverse lookup at contents changing under a stationary cursor: inverse lookup is defined for every rowed pair and must agree with the forward mapping: from a subject the panel can find its entry and tile, from an entry its subject, and from a description its subject; inverse lookup disagreeing with the forward mapping is desynced, detected and stated, and never presented as mapped; a departed content inverse-maps to its new tile or to no tile, never still to the stationary cursor tile",
	"leaving_reentering_look_mode": "inverse lookup at leaving and re-entering look mode: inverse lookup is defined for every rowed pair and must agree with the forward mapping: from a subject the panel can find its entry and tile, from an entry its subject, and from a description its subject; inverse lookup disagreeing with the forward mapping is desynced, detected and stated, and never presented as mapped; inverse lookup is rebuilt on re-entry and a closed-session inverse is never trusted as live",
}
const DRIFT := {
	"cursor_movement": "drift desync at cursor movement: drift/desync between sides names its trigger, rename, move, split, merge, destroy or regenerate, and its detection point: drifted means the sides have moved but the identity mapping is still traceable, desynced means forward and inverse lookups disagree about the same tile or subject, and the two stay distinct; drift is detected on refresh and re-judgement from stored state, and undetected drift is unrowed; moving the cursor ends the old tile mapping before it can drift, and the new mapping is judged from stored state",
	"tile_content_listing": "drift desync at tile content listing: drift/desync between sides names its trigger, rename, move, split, merge, destroy or regenerate, and its detection point: drifted means the sides have moved but the identity mapping is still traceable, desynced means forward and inverse lookups disagree about the same tile or subject, and the two stay distinct; drift is detected on refresh and re-judgement from stored state, and undetected drift is unrowed; contents moving, splitting, merging or being destroyed while listed drift the listing until re-judged, stated drifted or desynced",
	"entry_selection": "drift desync at entry selection: drift/desync between sides names its trigger, rename, move, split, merge, destroy or regenerate, and its detection point: drifted means the sides have moved but the identity mapping is still traceable, desynced means forward and inverse lookups disagree about the same tile or subject, and the two stay distinct; drift is detected on refresh and re-judgement from stored state, and undetected drift is unrowed; a reorder that moves the selection index away from the selected subject is drift detected by identity, and the marker follows the subject",
	"description_display": "drift desync at description display: drift/desync between sides names its trigger, rename, move, split, merge, destroy or regenerate, and its detection point: drifted means the sides have moved but the identity mapping is still traceable, desynced means forward and inverse lookups disagree about the same tile or subject, and the two stay distinct; drift is detected on refresh and re-judgement from stored state, and undetected drift is unrowed; the subject leaving, dying or being destroyed mid-description drifts the description, which states the subject gone or moved",
	"contents_changing_stationary_cursor": "drift desync at contents changing under a stationary cursor: drift/desync between sides names its trigger, rename, move, split, merge, destroy or regenerate, and its detection point: drifted means the sides have moved but the identity mapping is still traceable, desynced means forward and inverse lookups disagree about the same tile or subject, and the two stay distinct; drift is detected on refresh and re-judgement from stored state, and undetected drift is unrowed; contents entering or leaving under a stationary cursor are the standing drift trigger and are detected on re-judgement, never left listing the departed",
	"leaving_reentering_look_mode": "drift desync at leaving and re-entering look mode: drift/desync between sides names its trigger, rename, move, split, merge, destroy or regenerate, and its detection point: drifted means the sides have moved but the identity mapping is still traceable, desynced means forward and inverse lookups disagree about the same tile or subject, and the two stay distinct; drift is detected on refresh and re-judgement from stored state, and undetected drift is unrowed; change while the view is closed is judged on re-entry as fresh mapping, never as drift of a live pair",
}
const RECONCILE := {
	"cursor_movement": "reconciliation repair at cursor movement: reconciliation/repair names its detection, repairer and scope: the panel reconciles by re-deriving entries, selection and description from stored state by subject identity, repair touches only the rowed sides, repair by an ungranted actor or beyond the rowed sides is unrowed, an orphaned entry whose subject is gone is stated orphaned and removed or marked gone, and a successor is never substituted as the original subject; reconciliation on cursor move re-derives the listing for the new tile and drops orphaned entries of the old tile",
	"tile_content_listing": "reconciliation repair at tile content listing: reconciliation/repair names its detection, repairer and scope: the panel reconciles by re-deriving entries, selection and description from stored state by subject identity, repair touches only the rowed sides, repair by an ungranted actor or beyond the rowed sides is unrowed, an orphaned entry whose subject is gone is stated orphaned and removed or marked gone, and a successor is never substituted as the original subject; repair re-lists present contents, marks departed entries orphaned, and states any remaining partial coverage",
	"entry_selection": "reconciliation repair at entry selection: reconciliation/repair names its detection, repairer and scope: the panel reconciles by re-deriving entries, selection and description from stored state by subject identity, repair touches only the rowed sides, repair by an ungranted actor or beyond the rowed sides is unrowed, an orphaned entry whose subject is gone is stated orphaned and removed or marked gone, and a successor is never substituted as the original subject; repair rebinds selection by subject identity, or states the selected subject gone where it no longer exists, never selecting a different subject silently",
	"description_display": "reconciliation repair at description display: reconciliation/repair names its detection, repairer and scope: the panel reconciles by re-deriving entries, selection and description from stored state by subject identity, repair touches only the rowed sides, repair by an ungranted actor or beyond the rowed sides is unrowed, an orphaned entry whose subject is gone is stated orphaned and removed or marked gone, and a successor is never substituted as the original subject; repair regenerates the description from the subject by identity, or states the subject gone mid-description",
	"contents_changing_stationary_cursor": "reconciliation repair at contents changing under a stationary cursor: reconciliation/repair names its detection, repairer and scope: the panel reconciles by re-deriving entries, selection and description from stored state by subject identity, repair touches only the rowed sides, repair by an ungranted actor or beyond the rowed sides is unrowed, an orphaned entry whose subject is gone is stated orphaned and removed or marked gone, and a successor is never substituted as the original subject; repair under a stationary cursor adds arrivals, removes or marks departures, and recomputes the selection index from identity",
	"leaving_reentering_look_mode": "reconciliation repair at leaving and re-entering look mode: reconciliation/repair names its detection, repairer and scope: the panel reconciles by re-deriving entries, selection and description from stored state by subject identity, repair touches only the rowed sides, repair by an ungranted actor or beyond the rowed sides is unrowed, an orphaned entry whose subject is gone is stated orphaned and removed or marked gone, and a successor is never substituted as the original subject; re-entry reconciliation rebuilds every pair from stored state and records what changed while closed",
}
const RECORDING := {
	"cursor_movement": "mapping recording at cursor movement: mapping recording states whether each map, remap, unmap, collision, drift and repair event is recorded, where, and whether it survives save, load and side destruction: pair, kind, key, coverage and collision or drift flag are recorded per row and per transition, absent fields are stated in words as no pair, no kind, no key, no coverage, no collision, no inverse, no drift, no repair or no recording ruling, and a surviving record after a side is destroyed is a record only, never a live mapping; the record names old and new cursor tiles and the pairs created and destroyed by the move",
	"tile_content_listing": "mapping recording at tile content listing: mapping recording states whether each map, remap, unmap, collision, drift and repair event is recorded, where, and whether it survives save, load and side destruction: pair, kind, key, coverage and collision or drift flag are recorded per row and per transition, absent fields are stated in words as no pair, no kind, no key, no coverage, no collision, no inverse, no drift, no repair or no recording ruling, and a surviving record after a side is destroyed is a record only, never a live mapping; the record names tile, entries, subjects, kind, coverage and any collision or omission",
	"entry_selection": "mapping recording at entry selection: mapping recording states whether each map, remap, unmap, collision, drift and repair event is recorded, where, and whether it survives save, load and side destruction: pair, kind, key, coverage and collision or drift flag are recorded per row and per transition, absent fields are stated in words as no pair, no kind, no key, no coverage, no collision, no inverse, no drift, no repair or no recording ruling, and a surviving record after a side is destroyed is a record only, never a live mapping; the record names the selected entry, subject identity, index at selection and every later index recomputation",
	"description_display": "mapping recording at description display: mapping recording states whether each map, remap, unmap, collision, drift and repair event is recorded, where, and whether it survives save, load and side destruction: pair, kind, key, coverage and collision or drift flag are recorded per row and per transition, absent fields are stated in words as no pair, no kind, no key, no coverage, no collision, no inverse, no drift, no repair or no recording ruling, and a surviving record after a side is destroyed is a record only, never a live mapping; the record names description, subject identity and every regeneration or gone-subject ruling",
	"contents_changing_stationary_cursor": "mapping recording at contents changing under a stationary cursor: mapping recording states whether each map, remap, unmap, collision, drift and repair event is recorded, where, and whether it survives save, load and side destruction: pair, kind, key, coverage and collision or drift flag are recorded per row and per transition, absent fields are stated in words as no pair, no kind, no key, no coverage, no collision, no inverse, no drift, no repair or no recording ruling, and a surviving record after a side is destroyed is a record only, never a live mapping; the record names each arrival, departure, reorder, drift detection and repair under the stationary cursor",
	"leaving_reentering_look_mode": "mapping recording at leaving and re-entering look mode: mapping recording states whether each map, remap, unmap, collision, drift and repair event is recorded, where, and whether it survives save, load and side destruction: pair, kind, key, coverage and collision or drift flag are recorded per row and per transition, absent fields are stated in words as no pair, no kind, no key, no coverage, no collision, no inverse, no drift, no repair or no recording ruling, and a surviving record after a side is destroyed is a record only, never a live mapping; the closed-session record survives as history only and re-entry records its fresh pairs separately",
}
const PERSISTENCE := {
	"cursor_movement": "mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording rulings at cursor movement persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and mappings are re-judged on load from stored state; a boundary never rebinds selection by index to a different subject, presents partial coverage as total, or revives an orphaned entry as mapped",
	"tile_content_listing": "mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording rulings at tile content listing persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and mappings are re-judged on load from stored state; a boundary never rebinds selection by index to a different subject, presents partial coverage as total, or revives an orphaned entry as mapped",
	"entry_selection": "mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording rulings at entry selection persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and mappings are re-judged on load from stored state; a boundary never rebinds selection by index to a different subject, presents partial coverage as total, or revives an orphaned entry as mapped",
	"description_display": "mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording rulings at description display persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and mappings are re-judged on load from stored state; a boundary never rebinds selection by index to a different subject, presents partial coverage as total, or revives an orphaned entry as mapped",
	"contents_changing_stationary_cursor": "mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording rulings at contents changing under a stationary cursor persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and mappings are re-judged on load from stored state; a boundary never rebinds selection by index to a different subject, presents partial coverage as total, or revives an orphaned entry as mapped",
	"leaving_reentering_look_mode": "mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording rulings at leaving and re-entering look mode persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and mappings are re-judged on load from stored state; a boundary never rebinds selection by index to a different subject, presents partial coverage as total, or revives an orphaned entry as mapped",
}
const UNKNOWN := {
	"cursor_movement": "unknown or unmapped correspondence at cursor movement is printed unknown in words and is never assumed mapped, total or one-to-one; no pair, kind, key, inverse lookup or repair right is invented for it",
	"tile_content_listing": "unknown or unmapped correspondence at tile content listing is printed unknown in words and is never assumed mapped, total or one-to-one; no pair, kind, key, inverse lookup or repair right is invented for it",
	"entry_selection": "unknown or unmapped correspondence at entry selection is printed unknown in words and is never assumed mapped, total or one-to-one; no pair, kind, key, inverse lookup or repair right is invented for it",
	"description_display": "unknown or unmapped correspondence at description display is printed unknown in words and is never assumed mapped, total or one-to-one; no pair, kind, key, inverse lookup or repair right is invented for it",
	"contents_changing_stationary_cursor": "unknown or unmapped correspondence at contents changing under a stationary cursor is printed unknown in words and is never assumed mapped, total or one-to-one; no pair, kind, key, inverse lookup or repair right is invented for it",
	"leaving_reentering_look_mode": "unknown or unmapped correspondence at leaving and re-entering look mode is printed unknown in words and is never assumed mapped, total or one-to-one; no pair, kind, key, inverse lookup or repair right is invented for it",
}
const AUDIT := {
	"cursor_movement": "audit record: correspondence at cursor movement is decided at the cursor move, listing, selection, description opening, contents change, close, re-entry, collision, drift, repair, save or load it governs; the record that survives is surface, cursor, tile, listed entry, unit, item, building, feature, description, selection index, successor entry, mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording",
	"tile_content_listing": "audit record: correspondence at tile content listing is decided at the cursor move, listing, selection, description opening, contents change, close, re-entry, collision, drift, repair, save or load it governs; the record that survives is surface, cursor, tile, listed entry, unit, item, building, feature, description, selection index, successor entry, mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording",
	"entry_selection": "audit record: correspondence at entry selection is decided at the cursor move, listing, selection, description opening, contents change, close, re-entry, collision, drift, repair, save or load it governs; the record that survives is surface, cursor, tile, listed entry, unit, item, building, feature, description, selection index, successor entry, mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording",
	"description_display": "audit record: correspondence at description display is decided at the cursor move, listing, selection, description opening, contents change, close, re-entry, collision, drift, repair, save or load it governs; the record that survives is surface, cursor, tile, listed entry, unit, item, building, feature, description, selection index, successor entry, mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording",
	"contents_changing_stationary_cursor": "audit record: correspondence at contents changing under a stationary cursor is decided at the cursor move, listing, selection, description opening, contents change, close, re-entry, collision, drift, repair, save or load it governs; the record that survives is surface, cursor, tile, listed entry, unit, item, building, feature, description, selection index, successor entry, mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording",
	"leaving_reentering_look_mode": "audit record: correspondence at leaving and re-entering look mode is decided at the cursor move, listing, selection, description opening, contents change, close, re-entry, collision, drift, repair, save or load it governs; the record that survives is surface, cursor, tile, listed entry, unit, item, building, feature, description, selection index, successor entry, mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording",
}
const HAZARDS := [
	{"hazard": "selecting an entry and being shown a different unit or item than the line named, because the index survived a reorder the subject did not", "ruling": "repaired interim project-chosen non-classic: selection is keyed by subject identity and never by list position, identity wins when index and identity part company, the marker and description follow the subject, and showing a different subject than the line named is unrowed; VERIFY-62-01-F21-15-40-correspondence"},
	{"hazard": "a tile listing contents that have already left, or omitting a present occupant, so forward and inverse lookups disagree about the same tile", "ruling": "repaired interim project-chosen non-classic: contents changing under a stationary cursor are re-judged from stored state, departures are unlisted or marked gone and arrivals listed, inverse lookup must agree with forward mapping, and disagreement is stated desynced, never presented mapped; VERIFY-62-01-F21-15-40-correspondence"},
	{"hazard": "a source mapped to two targets at once contrary to rows, or to none where a mapping is rowed", "ruling": "repaired interim project-chosen non-classic: entry and description mappings are one-to-one and every listed entry maps to exactly one present subject, so two targets or none where rowed is unrowed and stated, never silently kept; VERIFY-62-01-F21-15-40-correspondence"},
	{"hazard": "inverse lookup disagreeing with the forward mapping", "ruling": "repaired interim project-chosen non-classic: inverse lookup is defined for every rowed pair, disagreement is detected as desynced, and the panel reconciles from stored state by identity before presenting the pair as mapped; VERIFY-62-01-F21-15-40-correspondence"},
	{"hazard": "drift undetected, or repair beyond the rowed sides or by an ungranted actor", "ruling": "repaired interim project-chosen non-classic: rename, move, split, merge, destroy and regenerate triggers are detected on re-judgement, the panel is the repairer and repair touches only the rowed sides, and undetected drift or excess or ungranted repair is unrowed; VERIFY-62-01-F21-15-40-correspondence"},
	{"hazard": "partial coverage presented as total, or colliding, ambiguous, drifted, desynced, orphaned, unmapped or no-mapping presented as resolved, reconciled or still mapped", "ruling": "repaired interim project-chosen non-classic: all 10 variants stay distinct, partial is stated partial, collision and ambiguity are ordered with the loser recorded deferred, drift and desync are stated until reconciled, and orphaned, unmapped and no-mapping rows print explicitly; VERIFY-62-01-F21-15-40-correspondence"},
]

# One correspondence case. Context flags name
# the 10 variants plus unknown coverage and
# the hazard controls. Variants stay distinct.
static func correspondence(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"key":
			"subject identity, tile position for the cursor tile",
		"selection_keyed_by_index": false,
		"partial_total": false,
		"colliding_ambiguous_same": false,
		"drifted_desynced_same": false,
		"mapped_partially_same": false,
		"unmapped_no_mapping_same": false,
		"reconciled_orphaned_same": false,
		"inverse_agrees": true,
		"unknown_assumed_total": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_coverage", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown or unmapped correspondence printed unknown in words, never assumed mapped, total or one-to-one; no pair, kind, key, inverse lookup or repair right is invented"
		base["inverse_agrees"] = false
		return base
	for flag in ["index_rebinds_selection",
			"lists_departed_contents",
			"omits_present_occupant",
			"source_two_targets",
			"source_no_target_rowed",
			"inverse_disagrees",
			"drift_undetected",
			"repair_beyond_sides",
			"repair_ungranted_actor",
			"partial_as_total",
			"collision_resolved_against_rows",
			"successor_substituted"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: selection is keyed by subject identity, every listed entry maps to exactly one present subject, inverse lookup agrees with forward mapping, drift is detected and repaired only on the rowed sides by the panel, and partial, colliding, ambiguous, drifted, desynced, orphaned, unmapped and no-mapping are never presented as total, resolved, reconciled or still mapped"
			if flag == "inverse_disagrees":
				base["inverse_agrees"] = false
			return base
	var rows := {
		"mapped": "mapped: source and target are joined by subject identity, kind and coverage stated, and inverse lookup agrees with the forward mapping",
		"unmapped": "unmapped: a source or target that could map legitimately has no mapping, as on an empty tile, stated in words; unmapped is distinct from no-mapping and from orphaned",
		"partially_mapped": "partially-mapped: some sides map and some are legitimately unmapped or omitted, as on panel overflow, with the omission stated; partially-mapped is never presented as total or as mapped",
		"colliding": "colliding: two entries or keys claim one subject or one key, detected and ordered by explicit selection then listing order with the loser recorded deferred; colliding is distinct from ambiguous and never presented as resolved",
		"ambiguous": "ambiguous: one entry or description could denote two subjects, stated with its rival readings; ambiguous is distinct from colliding and never silently resolved",
		"drifted": "drifted: the sides have moved by rename, move, split, merge, destroy or regenerate but the identity mapping is still traceable, detected on re-judgement; drifted is distinct from desynced",
		"desynced": "desynced: forward and inverse lookups disagree about the same tile or subject, detected and stated; desynced is distinct from drifted and never presented as mapped or reconciled",
		"reconciled": "reconciled: drift, collision or desync has been repaired by the panel re-deriving the pair from stored state by identity, within the rowed sides; reconciled is distinct from orphaned",
		"orphaned": "orphaned: the entry or description survives but its subject is gone, stated gone and removed or marked, with no successor substituted; orphaned is distinct from unmapped and from reconciled",
		"no_mapping": "no-mapping: no correspondence applies to this source or view, stated in words; no-mapping is distinct from unmapped, orphaned and merely unrecorded",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v in ["unmapped", "orphaned",
					"no_mapping", "desynced"]:
				base["inverse_agrees"] = false
			if v == "no_mapping":
				base["key"] = "no key"
				base["pair"] = "no pair"
				base["inverse"] = "no inverse lookup"
			return base
	base["verdict"] = "mapped"
	base["reason"] = rows["mapped"]
	return base
# Correspondence change events, each distinct.
static func correspondence_event(event: String) \
		-> Dictionary:
	var rows := {
		"mapping": ["mapped", "the pair is created by cursor move, listing, selection or description opening, keyed by subject identity with kind and coverage stated"],
		"remapping": ["remapped", "the pair is remapped when the cursor moves, an entry is reselected, contents enter or leave, or look mode is re-entered, with the old pair destroyed in words"],
		"unmapping": ["unmapped", "the pair is destroyed by leaving the tile, closing the view, or the subject departing, stated unmapped, orphaned or no-mapping as rowed"],
		"colliding": ["colliding", "two entries or keys claim one subject or key, detected, ordered by explicit selection then listing order, and the loser recorded deferred"],
		"drifting": ["drifted", "rename, move, split, merge, destroy or regenerate moves the sides while the identity mapping stays traceable, detected on re-judgement"],
		"desyncing": ["desynced", "forward and inverse lookups come to disagree about the same tile or subject, detected and stated, never presented as mapped"],
		"reconciling": ["reconciled", "the panel repairs drift, collision or desync by re-deriving entries, selection and description from stored state by identity, only on the rowed sides"],
		"recording": ["recorded", "pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording rulings are written to the audit record; an unrecorded mapping change is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel or stored-state change per event",
		"reporter": "the correspondence check that decided the event, named in the record",
		"observers": "player and panel for the affected cursor, tile, entry, subject or description",
		"label_kind":
			"interim project-chosen non-classic"}
# Correspondence across a boundary, preserved exactly.
static func correspondence_boundary(
		variant: String,
		boundary: String) -> Dictionary:
	if not ["save_load", "save_transform",
			"transform", "transfer",
			"mode_transfer"].has(boundary):
		return {"verdict": "unrowed"}
	if not VARIANTS.has(variant) \
			and variant != "unknown":
		return {"verdict": "unrowed"}
	return {"verdict": "preserved",
		"variant": variant, "boundary": boundary,
		"index_rebinds_by_boundary": false,
		"partial_total_by_boundary": false,
		"inverse_disagrees_by_boundary": false,
		"drift_undetected_by_boundary": false,
		"orphan_revived_by_boundary": false,
		"successor_substituted_by_boundary": false,
		"unknown_assumed_total_by_boundary": false}

# Full 70.57 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "map") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed correspondence form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed correspondence forms of this surface into another form" % [form, surface],
		"mapped_pair": PAIR[surface],
		"mapping_kind": KIND[surface],
		"mapping_key": KEY[surface],
		"totality_coverage": TOTALITY[surface],
		"collision_ambiguity": COLLISION[surface],
		"inverse_lookup": INVERSE[surface],
		"drift_desync": DRIFT[surface],
		"reconciliation_repair": RECONCILE[surface],
		"mapping_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_unmapped": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "cursor, tile, listed entry, unit, item, building, feature, description, selection index and successor entry identities, mapped pair, kind, key, totality, collision, inverse lookup, drift, reconciliation and recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under correspondence form %s at transition %s exactly as rowed: source, target, kind, key, coverage and collision/drift flag, successor mapping, full 70.57 tuple and variant in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first; interim never presented as classic, partial never as total, colliding or ambiguous never as resolved, drifted or desynced never as reconciled, orphaned, unmapped or no-mapping never as still mapped" % [surface, form, transition],
		"verify":
			"VERIFY-62-01-F21-15-40-correspondence",
		"interim_label": "interim project-chosen non-classic; Prompt 70.57 not yet landed"}

static func validate() -> Array:
	var e: Array = []
	var rowed := 0
	var impossible := 0
	for s in SURFACES:
		for f in FORMS:
			for t in TRANSITIONS:
				var r := resolve(s, f, t)
				if r["verdict"] == "rowed":
					rowed += 1
				elif r["verdict"] == "impossible":
					impossible += 1
				else:
					e.append("row " + s + f + t)
					continue
				for k in ["mapped_pair",
						"mapping_kind",
						"mapping_key",
						"totality_coverage",
						"collision_ambiguity",
						"inverse_lookup",
						"drift_desync",
						"reconciliation_repair",
						"mapping_recording",
						"boundary_persistence",
						"unknown_unmapped",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"feedback_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 216 or impossible != 0:
		e.append("census 216/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "mapped_pair")[
			"verdict"] != "unrowed" \
			or resolve("cursor_movement",
			"bogus")["verdict"] != "unrowed" \
			or resolve("cursor_movement",
			"mapped_pair",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	# The 10 variants, each reachable and
	# distinct, plus unknown never assumed total.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if correspondence(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := correspondence(
		{"unknown_coverage": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_total"]:
		e.append("unknown assumed total")
	var nm := correspondence({"no_mapping": true})
	if nm["key"] != "no key" \
			or nm["pair"] != "no pair" \
			or nm["inverse"] != "no inverse lookup":
		e.append("no-mapping invented fields")
	if correspondence({"mapped": true})[
			"selection_keyed_by_index"] \
			or correspondence(
			{"partially_mapped": true})[
			"partial_total"] \
			or correspondence({"colliding": true})[
			"colliding_ambiguous_same"] \
			or correspondence({"drifted": true})[
			"drifted_desynced_same"] \
			or correspondence({"unmapped": true})[
			"unmapped_no_mapping_same"] \
			or correspondence({"orphaned": true})[
			"reconciled_orphaned_same"] \
			or not correspondence({})[
			"inverse_agrees"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# index-survives-reorder hazard first.
	for flag in ["index_rebinds_selection",
			"lists_departed_contents",
			"omits_present_occupant",
			"source_two_targets",
			"source_no_target_rowed",
			"inverse_disagrees",
			"drift_undetected",
			"repair_beyond_sides",
			"repair_ungranted_actor",
			"partial_as_total",
			"collision_resolved_against_rows",
			"successor_substituted"]:
		if correspondence({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"mapping": "mapped",
		"remapping": "remapped",
		"unmapping": "unmapped",
		"colliding": "colliding",
		"drifting": "drifted",
		"desyncing": "desynced",
		"reconciling": "reconciled",
		"recording": "recorded"}
	for ev in expect:
		if correspondence_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if correspondence_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := correspondence_boundary(v, b)
			if rb["variant"] != v \
					or rb["index_rebinds_by_boundary"] \
					or rb["partial_total_by_boundary"] \
					or rb["inverse_disagrees_by_boundary"] \
					or rb["drift_undetected_by_boundary"] \
					or rb["orphan_revived_by_boundary"] \
					or rb["successor_substituted_by_boundary"] \
					or rb["unknown_assumed_total_by_boundary"]:
				e.append("boundary " + v + b)
	if correspondence_boundary("mapped",
			"sideways")["verdict"] != "unrowed" \
			or correspondence_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

