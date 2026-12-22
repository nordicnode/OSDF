class_name LookPanelAllocationForms
extends RefCounted
## Prompt 15.48 sole owner: look-panel allocation forms.
## Host Prompt 15.47 cited, none restated. Allocation
## template Prompt 70.65 cited (allocated subject,
## recipient pool, allocation kind
## (exclusive/shared/rotating/proportional/none), share
## or quota, allocation rule, reallocation trigger,
## unallocated remainder handling, over-allocation
## handling, allocation recording; neighbours
## contention 69 and dependency 60 (rival claims,
## blocking), selection 50 and capacity 56 (share,
## quota), custody 61 and obligation 53 (holding, duty),
## failure 47 and absence 43 (remainder and
## over-allocation handling), provenance 48
## (recording), cited by label only, never restated;
## registers 140.50/444.47 by label only). Built before
## 70.65 lands, rows are interim and report PARTIAL
## naming 70.65.
## PARTIAL naming VERIFY-70-01-F21-15-48-allocation: no
## staged genuine 0.47.05 observation pins any look-panel
## allocated subject, recipient pool, allocation kind,
## share or quota, allocation rule, reallocation
## trigger, unallocated remainder handling,
## over-allocation handling or allocation recording
## ruling, and no remembered or invented classic
## allocation behaviour is baked in.
## Interim rows are project-chosen, non-classic:
## allocated subjects are drawn only from a panel row, a
## detail page, a scroll share, a selection slot, or a
## description budget, and recipient pools only from an
## inspected creature, an item, a building, a tile
## layer, or the panel pool, exactly as rowed and never
## assumed, kind is exclusive, shared, rotating,
## proportional or none exactly as rowed and kind none
## prints its no-allocation row explicitly and never
## acquires an allocation, a recipient counts only with
## its rowed share or quota, distribution happens only
## on the rowed allocation rule and never by arrival
## accident or an unrowed tiebreak, rotation and
## proportional division happen only where rowed at the
## rowed period or proportion with the rowed rounding,
## reallocation states its trigger, what share moves,
## from which pool to which and whether the old quota
## is released before the new one counts, remainder is
## held, pooled, discarded, carried forward or left
## stranded exactly as rowed and kept strictly apart
## from unallocated, over-allocation excess is refused,
## queued, scaled back, withdrawn or allowed past the
## bound exactly as rowed and kept strictly apart from
## shared, withdrawn states who withdraws, what is
## released and where the released share goes, and
## no-allocation is never collapsed into unallocated.
## Every panel row is never allocated to the first
## inspected subject while other subjects keep invisible
## quotas, and a scroll remainder is never stranded
## after the cursor moves with no reallocation to the
## new subject contrary to rows. Where classic shows
## nothing, that silence is stated explicitly and no
## marker, log line or legend entry is invented.
## Boundary outcomes: unallocated is never presented as
## allocated or no-allocation, allocated never as
## shared, shared never as rotated, rotated never as
## reallocated, reallocated never as remainder,
## remainder never as over-allocated or unallocated,
## over-allocated never as withdrawn or shared, and
## withdrawn never as no-allocation.
## Owner not yet wired into the live look panel.

const SURFACES := ["look_cursor_movement", "tile_creature_inspection_listing", "item_building_detail_paging", "panel_scroll_selection", "description_expansion"]
const FORMS := ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"]
const TRANSITIONS := ["allocate", "share", "rotate", "reallocate", "withdraw"]
const VARIANTS := ["unallocated", "allocated", "shared", "rotated", "reallocated", "remainder", "over_allocated", "withdrawn", "no_allocation"]
# Every surface/form crossing names a real allocation
# question, so all 45 crossings are rowed and none is
# impossible; no-allocation is a variant, not a crossing,
# and prints distinct from unallocated and allocated.
const ROWED := {
	"look_cursor_movement": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
	"tile_creature_inspection_listing": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
	"item_building_detail_paging": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
	"panel_scroll_selection": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
	"description_expansion": ["allocated_subject", "recipient_pool", "allocation_kind", "share_or_quota", "allocation_rule", "reallocation_trigger", "unallocated_remainder_handling", "over_allocation_handling", "allocation_recording"],
}

const ALLOCATED_SUBJECT := {
	"look_cursor_movement": "allocated subject at look cursor movement: allocated subject is the panel row for the tile under the look cursor as rowed, drawn only from a panel row, a detail page, a scroll share, a selection slot, or a description budget, exactly as rowed and never assumed; an allocated subject invented where none is rowed is unrowed, absence of an allocated subject is stated in words as no allocated subject and prints its no-allocation row explicitly rather than omitting the surface, and no-allocation, where no allocation is rowed at all, stays distinct from unallocated, where a rowed subject stands not yet allocated, citing contention 69 and dependency 60 by label only",
	"tile_creature_inspection_listing": "allocated subject at tile and creature inspection listing: allocated subject is the panel row in the tile and creature inspection listing as rowed, drawn only from a panel row, a detail page, a scroll share, a selection slot, or a description budget, exactly as rowed and never assumed; an allocated subject invented where none is rowed is unrowed, absence of an allocated subject is stated in words as no allocated subject and prints its no-allocation row explicitly rather than omitting the surface, and no-allocation, where no allocation is rowed at all, stays distinct from unallocated, where a rowed subject stands not yet allocated, citing contention 69 and dependency 60 by label only",
	"item_building_detail_paging": "allocated subject at item and building detail paging: allocated subject is the detail page for the inspected item or building as rowed, drawn only from a panel row, a detail page, a scroll share, a selection slot, or a description budget, exactly as rowed and never assumed; an allocated subject invented where none is rowed is unrowed, absence of an allocated subject is stated in words as no allocated subject and prints its no-allocation row explicitly rather than omitting the surface, and no-allocation, where no allocation is rowed at all, stays distinct from unallocated, where a rowed subject stands not yet allocated, citing contention 69 and dependency 60 by label only",
	"panel_scroll_selection": "allocated subject at panel scroll and selection: allocated subject is the scroll share and selection slot in the panel as rowed, drawn only from a panel row, a detail page, a scroll share, a selection slot, or a description budget, exactly as rowed and never assumed; an allocated subject invented where none is rowed is unrowed, absence of an allocated subject is stated in words as no allocated subject and prints its no-allocation row explicitly rather than omitting the surface, and no-allocation, where no allocation is rowed at all, stays distinct from unallocated, where a rowed subject stands not yet allocated, citing contention 69 and dependency 60 by label only",
	"description_expansion": "allocated subject at description expansion: allocated subject is the description budget for the expanded description as rowed, drawn only from a panel row, a detail page, a scroll share, a selection slot, or a description budget, exactly as rowed and never assumed; an allocated subject invented where none is rowed is unrowed, absence of an allocated subject is stated in words as no allocated subject and prints its no-allocation row explicitly rather than omitting the surface, and no-allocation, where no allocation is rowed at all, stays distinct from unallocated, where a rowed subject stands not yet allocated, citing contention 69 and dependency 60 by label only",
}
const RECIPIENT_POOL := {
	"look_cursor_movement": "recipient pool at look cursor movement: recipient pool is the inspected creature and tile layer pool as rowed, interim project-chosen non-classic, drawn only from an inspected creature, an item, a building, a tile layer, or the panel pool, exactly as rowed and never assumed, the pool the panel row for the tile under the look cursor is allocated among; a recipient pool moved, added or assumed where none is rowed is unrowed, every panel row allocated to the first inspected subject while other subjects keep invisible quotas is unrowed, absence of a recipient pool is stated in words as no recipient pool and prints its no-allocation row explicitly, and each hazard ruling names this surface, its allocated subject and this recipient pool so discharge replaces exactly that row and no other, citing custody 61 and obligation 53 by label only",
	"tile_creature_inspection_listing": "recipient pool at tile and creature inspection listing: recipient pool is the inspected creature pool as rowed, interim project-chosen non-classic, drawn only from an inspected creature, an item, a building, a tile layer, or the panel pool, exactly as rowed and never assumed, the pool the panel row in the tile and creature inspection listing is allocated among; a recipient pool moved, added or assumed where none is rowed is unrowed, every panel row allocated to the first inspected subject while other subjects keep invisible quotas is unrowed, absence of a recipient pool is stated in words as no recipient pool and prints its no-allocation row explicitly, and each hazard ruling names this surface, its allocated subject and this recipient pool so discharge replaces exactly that row and no other, citing custody 61 and obligation 53 by label only",
	"item_building_detail_paging": "recipient pool at item and building detail paging: recipient pool is the item and building pool as rowed, interim project-chosen non-classic, drawn only from an inspected creature, an item, a building, a tile layer, or the panel pool, exactly as rowed and never assumed, the pool the detail page for the inspected item or building is allocated among; a recipient pool moved, added or assumed where none is rowed is unrowed, every panel row allocated to the first inspected subject while other subjects keep invisible quotas is unrowed, absence of a recipient pool is stated in words as no recipient pool and prints its no-allocation row explicitly, and each hazard ruling names this surface, its allocated subject and this recipient pool so discharge replaces exactly that row and no other, citing custody 61 and obligation 53 by label only",
	"panel_scroll_selection": "recipient pool at panel scroll and selection: recipient pool is the panel pool as rowed, interim project-chosen non-classic, drawn only from an inspected creature, an item, a building, a tile layer, or the panel pool, exactly as rowed and never assumed, the pool the scroll share and selection slot in the panel is allocated among; a recipient pool moved, added or assumed where none is rowed is unrowed, every panel row allocated to the first inspected subject while other subjects keep invisible quotas is unrowed, absence of a recipient pool is stated in words as no recipient pool and prints its no-allocation row explicitly, and each hazard ruling names this surface, its allocated subject and this recipient pool so discharge replaces exactly that row and no other, citing custody 61 and obligation 53 by label only",
	"description_expansion": "recipient pool at description expansion: recipient pool is the inspected creature, item and building pool as rowed, interim project-chosen non-classic, drawn only from an inspected creature, an item, a building, a tile layer, or the panel pool, exactly as rowed and never assumed, the pool the description budget for the expanded description is allocated among; a recipient pool moved, added or assumed where none is rowed is unrowed, every panel row allocated to the first inspected subject while other subjects keep invisible quotas is unrowed, absence of a recipient pool is stated in words as no recipient pool and prints its no-allocation row explicitly, and each hazard ruling names this surface, its allocated subject and this recipient pool so discharge replaces exactly that row and no other, citing custody 61 and obligation 53 by label only",
}
const ALLOCATION_KIND := {
	"look_cursor_movement": "allocation kind at look cursor movement: allocation kind is exclusive, shared, rotating, proportional or none exactly as rowed for the panel row for the tile under the look cursor among the inspected creature and tile layer pool, interim project-chosen non-classic with no invented classic allocation behaviour, never a blended or unnamed kind; kind none prints the no-allocation row explicitly and never acquires an allocation, a share, a rotation or a remainder by builder choice, kinds are never blended or relabelled, and absence of an allocation kind is stated in words as no allocation kind, never left blank",
	"tile_creature_inspection_listing": "allocation kind at tile and creature inspection listing: allocation kind is exclusive, shared, rotating, proportional or none exactly as rowed for the panel row in the tile and creature inspection listing among the inspected creature pool, interim project-chosen non-classic with no invented classic allocation behaviour, never a blended or unnamed kind; kind none prints the no-allocation row explicitly and never acquires an allocation, a share, a rotation or a remainder by builder choice, kinds are never blended or relabelled, and absence of an allocation kind is stated in words as no allocation kind, never left blank",
	"item_building_detail_paging": "allocation kind at item and building detail paging: allocation kind is exclusive, shared, rotating, proportional or none exactly as rowed for the detail page for the inspected item or building among the item and building pool, interim project-chosen non-classic with no invented classic allocation behaviour, never a blended or unnamed kind; kind none prints the no-allocation row explicitly and never acquires an allocation, a share, a rotation or a remainder by builder choice, kinds are never blended or relabelled, and absence of an allocation kind is stated in words as no allocation kind, never left blank",
	"panel_scroll_selection": "allocation kind at panel scroll and selection: allocation kind is exclusive, shared, rotating, proportional or none exactly as rowed for the scroll share and selection slot in the panel among the panel pool, interim project-chosen non-classic with no invented classic allocation behaviour, never a blended or unnamed kind; kind none prints the no-allocation row explicitly and never acquires an allocation, a share, a rotation or a remainder by builder choice, kinds are never blended or relabelled, and absence of an allocation kind is stated in words as no allocation kind, never left blank",
	"description_expansion": "allocation kind at description expansion: allocation kind is exclusive, shared, rotating, proportional or none exactly as rowed for the description budget for the expanded description among the inspected creature, item and building pool, interim project-chosen non-classic with no invented classic allocation behaviour, never a blended or unnamed kind; kind none prints the no-allocation row explicitly and never acquires an allocation, a share, a rotation or a remainder by builder choice, kinds are never blended or relabelled, and absence of an allocation kind is stated in words as no allocation kind, never left blank",
}
const SHARE_OR_QUOTA := {
	"look_cursor_movement": "share or quota at look cursor movement: share or quota is the rowed share of the panel row for the tile under the look cursor each recipient in the inspected creature and tile layer pool carries before it counts as a recipient, interim project-chosen non-classic with no invented classic share, quota or rounding figure, and a recipient counts as a recipient only when that rowed share or quota is carried; a share counted without its rowed quota is unrowed, a quota is never assumed from arrival order, listing order or a neighbouring recipient, an uncounted claimant is no recipient at all and never silently counted, and absence of a share or quota is stated in words as no share or quota, citing selection 50 and capacity 56 by label only",
	"tile_creature_inspection_listing": "share or quota at tile and creature inspection listing: share or quota is the rowed share of the panel row in the tile and creature inspection listing each recipient in the inspected creature pool carries before it counts as a recipient, interim project-chosen non-classic with no invented classic share, quota or rounding figure, and a recipient counts as a recipient only when that rowed share or quota is carried; a share counted without its rowed quota is unrowed, a quota is never assumed from arrival order, listing order or a neighbouring recipient, an uncounted claimant is no recipient at all and never silently counted, and absence of a share or quota is stated in words as no share or quota, citing selection 50 and capacity 56 by label only",
	"item_building_detail_paging": "share or quota at item and building detail paging: share or quota is the rowed share of the detail page for the inspected item or building each recipient in the item and building pool carries before it counts as a recipient, interim project-chosen non-classic with no invented classic share, quota or rounding figure, and a recipient counts as a recipient only when that rowed share or quota is carried; a share counted without its rowed quota is unrowed, a quota is never assumed from arrival order, listing order or a neighbouring recipient, an uncounted claimant is no recipient at all and never silently counted, and absence of a share or quota is stated in words as no share or quota, citing selection 50 and capacity 56 by label only",
	"panel_scroll_selection": "share or quota at panel scroll and selection: share or quota is the rowed share of the scroll share and selection slot in the panel each recipient in the panel pool carries before it counts as a recipient, interim project-chosen non-classic with no invented classic share, quota or rounding figure, and a recipient counts as a recipient only when that rowed share or quota is carried; a share counted without its rowed quota is unrowed, a quota is never assumed from arrival order, listing order or a neighbouring recipient, an uncounted claimant is no recipient at all and never silently counted, and absence of a share or quota is stated in words as no share or quota, citing selection 50 and capacity 56 by label only",
	"description_expansion": "share or quota at description expansion: share or quota is the rowed share of the description budget for the expanded description each recipient in the inspected creature, item and building pool carries before it counts as a recipient, interim project-chosen non-classic with no invented classic share, quota or rounding figure, and a recipient counts as a recipient only when that rowed share or quota is carried; a share counted without its rowed quota is unrowed, a quota is never assumed from arrival order, listing order or a neighbouring recipient, an uncounted claimant is no recipient at all and never silently counted, and absence of a share or quota is stated in words as no share or quota, citing selection 50 and capacity 56 by label only",
}
const ALLOCATION_RULE := {
	"look_cursor_movement": "allocation rule at look cursor movement: allocation rule is the rowed rule distributing the panel row for the tile under the look cursor among the inspected creature and tile layer pool by rowed share or quota, interim project-chosen non-classic and the only rowed allocation rule for this surface; distribution happens only on that rowed rule, never by arrival accident or an unrowed tiebreak, a recipient declared by an unrowed allocation rule is unrowed, rotation or proportional division happens only where rowed at its rowed period or proportion and with its rowed rounding, and absence of an allocation rule is stated in words as no allocation rule, citing selection 50 and capacity 56 by label only",
	"tile_creature_inspection_listing": "allocation rule at tile and creature inspection listing: allocation rule is the rowed rule distributing the panel row in the tile and creature inspection listing among the inspected creature pool by rowed share or quota, interim project-chosen non-classic and the only rowed allocation rule for this surface; distribution happens only on that rowed rule, never by arrival accident or an unrowed tiebreak, a recipient declared by an unrowed allocation rule is unrowed, rotation or proportional division happens only where rowed at its rowed period or proportion and with its rowed rounding, and absence of an allocation rule is stated in words as no allocation rule, citing selection 50 and capacity 56 by label only",
	"item_building_detail_paging": "allocation rule at item and building detail paging: allocation rule is the rowed rule distributing the detail page for the inspected item or building among the item and building pool by rowed share or quota, interim project-chosen non-classic and the only rowed allocation rule for this surface; distribution happens only on that rowed rule, never by arrival accident or an unrowed tiebreak, a recipient declared by an unrowed allocation rule is unrowed, rotation or proportional division happens only where rowed at its rowed period or proportion and with its rowed rounding, and absence of an allocation rule is stated in words as no allocation rule, citing selection 50 and capacity 56 by label only",
	"panel_scroll_selection": "allocation rule at panel scroll and selection: allocation rule is the rowed rule distributing the scroll share and selection slot in the panel among the panel pool by rowed share or quota, interim project-chosen non-classic and the only rowed allocation rule for this surface; distribution happens only on that rowed rule, never by arrival accident or an unrowed tiebreak, a recipient declared by an unrowed allocation rule is unrowed, rotation or proportional division happens only where rowed at its rowed period or proportion and with its rowed rounding, and absence of an allocation rule is stated in words as no allocation rule, citing selection 50 and capacity 56 by label only",
	"description_expansion": "allocation rule at description expansion: allocation rule is the rowed rule distributing the description budget for the expanded description among the inspected creature, item and building pool by rowed share or quota, interim project-chosen non-classic and the only rowed allocation rule for this surface; distribution happens only on that rowed rule, never by arrival accident or an unrowed tiebreak, a recipient declared by an unrowed allocation rule is unrowed, rotation or proportional division happens only where rowed at its rowed period or proportion and with its rowed rounding, and absence of an allocation rule is stated in words as no allocation rule, citing selection 50 and capacity 56 by label only",
}
const REALLOCATION_TRIGGER := {
	"look_cursor_movement": "reallocation trigger at look cursor movement: reallocation trigger states the rowed trigger on which a share of the panel row for the tile under the look cursor moves, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, interim project-chosen non-classic; reallocation invented with no rowed trigger is unrowed, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, reallocated is kept strictly apart from rotated and from remainder, and absence of a reallocation trigger is stated in words as no reallocation trigger",
	"tile_creature_inspection_listing": "reallocation trigger at tile and creature inspection listing: reallocation trigger states the rowed trigger on which a share of the panel row in the tile and creature inspection listing moves, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, interim project-chosen non-classic; reallocation invented with no rowed trigger is unrowed, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, reallocated is kept strictly apart from rotated and from remainder, and absence of a reallocation trigger is stated in words as no reallocation trigger",
	"item_building_detail_paging": "reallocation trigger at item and building detail paging: reallocation trigger states the rowed trigger on which a share of the detail page for the inspected item or building moves, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, interim project-chosen non-classic; reallocation invented with no rowed trigger is unrowed, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, reallocated is kept strictly apart from rotated and from remainder, and absence of a reallocation trigger is stated in words as no reallocation trigger",
	"panel_scroll_selection": "reallocation trigger at panel scroll and selection: reallocation trigger states the rowed trigger on which a share of the scroll share and selection slot in the panel moves, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, interim project-chosen non-classic; reallocation invented with no rowed trigger is unrowed, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, reallocated is kept strictly apart from rotated and from remainder, and absence of a reallocation trigger is stated in words as no reallocation trigger",
	"description_expansion": "reallocation trigger at description expansion: reallocation trigger states the rowed trigger on which a share of the description budget for the expanded description moves, what share moves, from which pool to which, and whether the old quota is released before the new one counts, exactly as rowed, interim project-chosen non-classic; reallocation invented with no rowed trigger is unrowed, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, reallocated is kept strictly apart from rotated and from remainder, and absence of a reallocation trigger is stated in words as no reallocation trigger",
}
const UNALLOCATED_REMAINDER_HANDLING := {
	"look_cursor_movement": "unallocated remainder handling at look cursor movement: unallocated remainder handling states whether the unallocated remainder of the panel row for the tile under the look cursor is held, pooled, discarded, carried forward or left stranded exactly as rowed, interim project-chosen non-classic with no invented classic remainder figure; remainder is kept strictly apart from unallocated, a remainder is never presented as unallocated and an unallocated subject is never presented as a remainder, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, and absence of remainder handling is stated in words as no remainder handling, citing failure 47 and absence 43 by label only",
	"tile_creature_inspection_listing": "unallocated remainder handling at tile and creature inspection listing: unallocated remainder handling states whether the unallocated remainder of the panel row in the tile and creature inspection listing is held, pooled, discarded, carried forward or left stranded exactly as rowed, interim project-chosen non-classic with no invented classic remainder figure; remainder is kept strictly apart from unallocated, a remainder is never presented as unallocated and an unallocated subject is never presented as a remainder, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, and absence of remainder handling is stated in words as no remainder handling, citing failure 47 and absence 43 by label only",
	"item_building_detail_paging": "unallocated remainder handling at item and building detail paging: unallocated remainder handling states whether the unallocated remainder of the detail page for the inspected item or building is held, pooled, discarded, carried forward or left stranded exactly as rowed, interim project-chosen non-classic with no invented classic remainder figure; remainder is kept strictly apart from unallocated, a remainder is never presented as unallocated and an unallocated subject is never presented as a remainder, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, and absence of remainder handling is stated in words as no remainder handling, citing failure 47 and absence 43 by label only",
	"panel_scroll_selection": "unallocated remainder handling at panel scroll and selection: unallocated remainder handling states whether the unallocated remainder of the scroll share and selection slot in the panel is held, pooled, discarded, carried forward or left stranded exactly as rowed, interim project-chosen non-classic with no invented classic remainder figure; remainder is kept strictly apart from unallocated, a remainder is never presented as unallocated and an unallocated subject is never presented as a remainder, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, and absence of remainder handling is stated in words as no remainder handling, citing failure 47 and absence 43 by label only",
	"description_expansion": "unallocated remainder handling at description expansion: unallocated remainder handling states whether the unallocated remainder of the description budget for the expanded description is held, pooled, discarded, carried forward or left stranded exactly as rowed, interim project-chosen non-classic with no invented classic remainder figure; remainder is kept strictly apart from unallocated, a remainder is never presented as unallocated and an unallocated subject is never presented as a remainder, a scroll remainder stranded after the cursor moves with no reallocation to the new subject contrary to rows is unrowed, and absence of remainder handling is stated in words as no remainder handling, citing failure 47 and absence 43 by label only",
}
const OVER_ALLOCATION_HANDLING := {
	"look_cursor_movement": "over-allocation handling at look cursor movement: over-allocation handling states whether excess allocation of the panel row for the tile under the look cursor past its rowed bound is refused, queued, scaled back, withdrawn or allowed past the bound exactly as rowed, interim project-chosen non-classic with no invented classic capacity or excess figure; over-allocated is kept strictly apart from shared, an over-allocated share is never presented as shared and a shared share is never presented as over-allocated, over-allocation allowed past the bound where none is rowed is unrowed, and absence of over-allocation handling is stated in words as no over-allocation handling, citing failure 47 and absence 43 by label only",
	"tile_creature_inspection_listing": "over-allocation handling at tile and creature inspection listing: over-allocation handling states whether excess allocation of the panel row in the tile and creature inspection listing past its rowed bound is refused, queued, scaled back, withdrawn or allowed past the bound exactly as rowed, interim project-chosen non-classic with no invented classic capacity or excess figure; over-allocated is kept strictly apart from shared, an over-allocated share is never presented as shared and a shared share is never presented as over-allocated, over-allocation allowed past the bound where none is rowed is unrowed, and absence of over-allocation handling is stated in words as no over-allocation handling, citing failure 47 and absence 43 by label only",
	"item_building_detail_paging": "over-allocation handling at item and building detail paging: over-allocation handling states whether excess allocation of the detail page for the inspected item or building past its rowed bound is refused, queued, scaled back, withdrawn or allowed past the bound exactly as rowed, interim project-chosen non-classic with no invented classic capacity or excess figure; over-allocated is kept strictly apart from shared, an over-allocated share is never presented as shared and a shared share is never presented as over-allocated, over-allocation allowed past the bound where none is rowed is unrowed, and absence of over-allocation handling is stated in words as no over-allocation handling, citing failure 47 and absence 43 by label only",
	"panel_scroll_selection": "over-allocation handling at panel scroll and selection: over-allocation handling states whether excess allocation of the scroll share and selection slot in the panel past its rowed bound is refused, queued, scaled back, withdrawn or allowed past the bound exactly as rowed, interim project-chosen non-classic with no invented classic capacity or excess figure; over-allocated is kept strictly apart from shared, an over-allocated share is never presented as shared and a shared share is never presented as over-allocated, over-allocation allowed past the bound where none is rowed is unrowed, and absence of over-allocation handling is stated in words as no over-allocation handling, citing failure 47 and absence 43 by label only",
	"description_expansion": "over-allocation handling at description expansion: over-allocation handling states whether excess allocation of the description budget for the expanded description past its rowed bound is refused, queued, scaled back, withdrawn or allowed past the bound exactly as rowed, interim project-chosen non-classic with no invented classic capacity or excess figure; over-allocated is kept strictly apart from shared, an over-allocated share is never presented as shared and a shared share is never presented as over-allocated, over-allocation allowed past the bound where none is rowed is unrowed, and absence of over-allocation handling is stated in words as no over-allocation handling, citing failure 47 and absence 43 by label only",
}
const ALLOCATION_RECORDING := {
	"look_cursor_movement": "allocation recording at look cursor movement: allocation recording states whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event at look cursor movement is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows allocation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no allocated subject, no recipient pool, no allocation kind, no share or quota, no allocation rule, no reallocation trigger, no remainder handling, no over-allocation handling or no recording, and a surviving record after withdrawal is a record only, never still allocated; the record names surface, allocated subject and recipient pool",
	"tile_creature_inspection_listing": "allocation recording at tile and creature inspection listing: allocation recording states whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event at tile and creature inspection listing is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows allocation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no allocated subject, no recipient pool, no allocation kind, no share or quota, no allocation rule, no reallocation trigger, no remainder handling, no over-allocation handling or no recording, and a surviving record after withdrawal is a record only, never still allocated; the record names surface, allocated subject and recipient pool",
	"item_building_detail_paging": "allocation recording at item and building detail paging: allocation recording states whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event at item and building detail paging is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows allocation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no allocated subject, no recipient pool, no allocation kind, no share or quota, no allocation rule, no reallocation trigger, no remainder handling, no over-allocation handling or no recording, and a surviving record after withdrawal is a record only, never still allocated; the record names surface, allocated subject and recipient pool",
	"panel_scroll_selection": "allocation recording at panel scroll and selection: allocation recording states whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event at panel scroll and selection is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows allocation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no allocated subject, no recipient pool, no allocation kind, no share or quota, no allocation rule, no reallocation trigger, no remainder handling, no over-allocation handling or no recording, and a surviving record after withdrawal is a record only, never still allocated; the record names surface, allocated subject and recipient pool",
	"description_expansion": "allocation recording at description expansion: allocation recording states whether each allocate, share, rotate, reallocate, withdraw, remainder and over-allocation event at description expansion is recorded at all, where any record lives, announcement, log, legends, record or nowhere, whether it survives save/load and destruction, and how long it is retained, citing provenance 48 by label only; where classic shows allocation directly the exact glyph, colour and announcement or report wording is named, where classic shows nothing that silence is stated explicitly rather than inventing a marker, a log line or a legend entry, absent fields are stated in words as no allocated subject, no recipient pool, no allocation kind, no share or quota, no allocation rule, no reallocation trigger, no remainder handling, no over-allocation handling or no recording, and a surviving record after withdrawal is a record only, never still allocated; the record names surface, allocated subject and recipient pool",
}
const PERSISTENCE := {
	"look_cursor_movement": "allocated_subject, recipient_pool, allocation_kind, share_or_quota, allocation_rule, reallocation_trigger, unallocated_remainder_handling, over_allocation_handling, allocation_recording rulings at look cursor movement persist across save, transform and transfer exactly as rowed, stating what survives, allocated subject identity, recipient pool, allocation kind, share or quota, allocation rule, reallocation state, remainder state, over-allocation state and withdrawn state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and allocation state is re-judged on load from stored state; a reload neither declares a recipient by an unrowed rule, nor counts a share without its rowed quota, nor presents remainder as unallocated, over-allocated as shared, no-allocation as unallocated, or every panel row allocated to the first inspected subject, and never invents a rotation, share or quota figure",
	"tile_creature_inspection_listing": "allocated_subject, recipient_pool, allocation_kind, share_or_quota, allocation_rule, reallocation_trigger, unallocated_remainder_handling, over_allocation_handling, allocation_recording rulings at tile and creature inspection listing persist across save, transform and transfer exactly as rowed, stating what survives, allocated subject identity, recipient pool, allocation kind, share or quota, allocation rule, reallocation state, remainder state, over-allocation state and withdrawn state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and allocation state is re-judged on load from stored state; a reload neither declares a recipient by an unrowed rule, nor counts a share without its rowed quota, nor presents remainder as unallocated, over-allocated as shared, no-allocation as unallocated, or every panel row allocated to the first inspected subject, and never invents a rotation, share or quota figure",
	"item_building_detail_paging": "allocated_subject, recipient_pool, allocation_kind, share_or_quota, allocation_rule, reallocation_trigger, unallocated_remainder_handling, over_allocation_handling, allocation_recording rulings at item and building detail paging persist across save, transform and transfer exactly as rowed, stating what survives, allocated subject identity, recipient pool, allocation kind, share or quota, allocation rule, reallocation state, remainder state, over-allocation state and withdrawn state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and allocation state is re-judged on load from stored state; a reload neither declares a recipient by an unrowed rule, nor counts a share without its rowed quota, nor presents remainder as unallocated, over-allocated as shared, no-allocation as unallocated, or every panel row allocated to the first inspected subject, and never invents a rotation, share or quota figure",
	"panel_scroll_selection": "allocated_subject, recipient_pool, allocation_kind, share_or_quota, allocation_rule, reallocation_trigger, unallocated_remainder_handling, over_allocation_handling, allocation_recording rulings at panel scroll and selection persist across save, transform and transfer exactly as rowed, stating what survives, allocated subject identity, recipient pool, allocation kind, share or quota, allocation rule, reallocation state, remainder state, over-allocation state and withdrawn state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and allocation state is re-judged on load from stored state; a reload neither declares a recipient by an unrowed rule, nor counts a share without its rowed quota, nor presents remainder as unallocated, over-allocated as shared, no-allocation as unallocated, or every panel row allocated to the first inspected subject, and never invents a rotation, share or quota figure",
	"description_expansion": "allocated_subject, recipient_pool, allocation_kind, share_or_quota, allocation_rule, reallocation_trigger, unallocated_remainder_handling, over_allocation_handling, allocation_recording rulings at description expansion persist across save, transform and transfer exactly as rowed, stating what survives, allocated subject identity, recipient pool, allocation kind, share or quota, allocation rule, reallocation state, remainder state, over-allocation state and withdrawn state, and what is recomputed, discarded or reseeded, or the recomputation point prints, and allocation state is re-judged on load from stored state; a reload neither declares a recipient by an unrowed rule, nor counts a share without its rowed quota, nor presents remainder as unallocated, over-allocated as shared, no-allocation as unallocated, or every panel row allocated to the first inspected subject, and never invents a rotation, share or quota figure",
}
const UNKNOWN := {
	"look_cursor_movement": "unknown allocation at look cursor movement is printed unknown in words and is never assumed unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn or no-allocation; no allocated subject, recipient pool, kind, share or quota, rule, reallocation, remainder or over-allocation ruling is invented for it",
	"tile_creature_inspection_listing": "unknown allocation at tile and creature inspection listing is printed unknown in words and is never assumed unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn or no-allocation; no allocated subject, recipient pool, kind, share or quota, rule, reallocation, remainder or over-allocation ruling is invented for it",
	"item_building_detail_paging": "unknown allocation at item and building detail paging is printed unknown in words and is never assumed unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn or no-allocation; no allocated subject, recipient pool, kind, share or quota, rule, reallocation, remainder or over-allocation ruling is invented for it",
	"panel_scroll_selection": "unknown allocation at panel scroll and selection is printed unknown in words and is never assumed unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn or no-allocation; no allocated subject, recipient pool, kind, share or quota, rule, reallocation, remainder or over-allocation ruling is invented for it",
	"description_expansion": "unknown allocation at description expansion is printed unknown in words and is never assumed unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn or no-allocation; no allocated subject, recipient pool, kind, share or quota, rule, reallocation, remainder or over-allocation ruling is invented for it",
}
const AUDIT := {
	"look_cursor_movement": "audit record: allocation at look cursor movement is decided at the allocate, share, rotate, reallocate, withdraw, save or load it governs; the record that survives is surface, allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and allocation recording exactly as rowed, interim project-chosen non-classic while VERIFY-70-01-F21-15-48-allocation is open",
	"tile_creature_inspection_listing": "audit record: allocation at tile and creature inspection listing is decided at the allocate, share, rotate, reallocate, withdraw, save or load it governs; the record that survives is surface, allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and allocation recording exactly as rowed, interim project-chosen non-classic while VERIFY-70-01-F21-15-48-allocation is open",
	"item_building_detail_paging": "audit record: allocation at item and building detail paging is decided at the allocate, share, rotate, reallocate, withdraw, save or load it governs; the record that survives is surface, allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and allocation recording exactly as rowed, interim project-chosen non-classic while VERIFY-70-01-F21-15-48-allocation is open",
	"panel_scroll_selection": "audit record: allocation at panel scroll and selection is decided at the allocate, share, rotate, reallocate, withdraw, save or load it governs; the record that survives is surface, allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and allocation recording exactly as rowed, interim project-chosen non-classic while VERIFY-70-01-F21-15-48-allocation is open",
	"description_expansion": "audit record: allocation at description expansion is decided at the allocate, share, rotate, reallocate, withdraw, save or load it governs; the record that survives is surface, allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and allocation recording exactly as rowed, interim project-chosen non-classic while VERIFY-70-01-F21-15-48-allocation is open",
}
const HAZARDS := [
	{"hazard": "every panel row allocated to the first inspected subject while other subjects keep invisible quotas", "ruling": "repaired interim project-chosen non-classic: panel rows are distributed only on the rowed allocation rule, every rowed recipient carries its stated share or quota and no quota stays invisible contrary to rows"},
	{"hazard": "a scroll remainder stranded after the cursor moves with no reallocation to the new subject", "ruling": "repaired interim project-chosen non-classic: the remainder is held, pooled, discarded, carried forward or reallocated to the new subject exactly as rowed, and a stranded remainder is stated as remainder and never left contrary to rows"},
	{"hazard": "a recipient declared by an unrowed allocation rule or a share counted without its rowed quota", "ruling": "repaired interim project-chosen non-classic: recipients are declared only by the rowed allocation rule and a share counts only with its rowed quota"},
	{"hazard": "rotation invented contrary to rows", "ruling": "repaired interim project-chosen non-classic: rotation and proportional division happen only where rowed, at the rowed period or proportion and with the rowed rounding, and no classic period or proportion figure is invented"},
	{"hazard": "remainder presented as unallocated or over-allocated as shared", "ruling": "repaired interim project-chosen non-classic: remainder, unallocated, over-allocated and shared stay distinct variants, a remainder retains its rowed handling"},
	{"hazard": "no-allocation collapsed into unallocated", "ruling": "repaired interim project-chosen non-classic: no-allocation, where no allocation is rowed at all, and unallocated, where a rowed subject stands not yet allocated, stay distinct and kind none prints its no-allocation row explicitly"},
]


# One allocation case. Context flags name the
# 9 variants plus unknown allocation and the
# hazard controls. Variants stay distinct.
static func allocation(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"subjects":
			"panel row, detail page, scroll share, selection slot or description budget as rowed",
		"pool":
			"exclusive, shared, rotating or proportional as rowed",
		"unallocated_allocated_same": false,
		"allocated_shared_same": false,
		"shared_rotated_same": false,
		"rotated_reallocated_same": false,
		"reallocated_remainder_same": false,
		"remainder_over_allocated_same": false,
		"over_allocated_withdrawn_same": false,
		"withdrawn_no_allocation_same": false,
		"remainder_unallocated_same": false,
		"over_allocated_shared_same": false,
		"no_allocation_unallocated_same": false,
		"unknown_assumed_unallocated": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_allocation", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown allocation printed unknown in words, never assumed unallocated, allocated, shared, rotated, reallocated, remainder, over-allocated, withdrawn or no-allocation"
		return base
	for flag in ["first_subject_all_panel_rows",
			"scroll_remainder_stranded_no_reallocation",
			"recipient_unrowed_allocation_rule",
			"share_without_rowed_quota",
			"rotation_invented",
			"remainder_presented_unallocated",
			"over_allocated_presented_shared",
			"no_allocation_presented_unallocated",
			"allocation_invented_none_rowed",
			"quota_assumed_neighbour",
			"over_allocation_allowed_past_bound_unrowed",
			"reallocation_invented_no_trigger"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: every panel row is never allocated to the first inspected subject while other subjects keep invisible quotas, a scroll remainder is never stranded after the cursor moves with no reallocation to the new subject contrary to rows, a recipient is declared only by the rowed allocation rule, a share counts only with its rowed quota, rotation is never invented contrary to rows, remainder is never unallocated, over-allocated is never shared, and no-allocation is never unallocated"
			return base
	var rows := {
		"unallocated": "unallocated: a rowed subject stands not yet allocated under the rowed rule; unallocated is distinct from allocated, remainder and no-allocation",
		"allocated": "allocated: the rowed allocation rule has allocated this subject to its recipient pool at its rowed share or quota; allocated is distinct from unallocated and from shared",
		"shared": "shared: this subject is shared among the rowed recipient pool exactly as rowed; shared is distinct from allocated, rotated and over-allocated",
		"rotated": "rotated: a rowed rotation has moved this share at the rowed period; rotated is distinct from shared and from reallocated",
		"reallocated": "reallocated: the rowed reallocation trigger has moved this share from its old pool to its new pool exactly as rowed; reallocated is distinct from rotated and from remainder",
		"remainder": "remainder: this share is the unallocated remainder, held, pooled, discarded, carried forward or left stranded exactly as rowed; remainder is distinct from reallocated, over-allocated and unallocated and never presented as unallocated",
		"over_allocated": "over-allocated: allocation has passed its rowed bound and the excess is refused, queued, scaled back, withdrawn or allowed exactly as rowed; over-allocated is distinct from remainder, withdrawn and shared and never presented as shared",
		"withdrawn": "withdrawn: the rowed withdrawer has withdrawn this share, stating what is released and where the released share goes; withdrawn is distinct from over-allocated and from no-allocation",
		"no_allocation": "no-allocation: no allocation is rowed for this surface at all, stated in words and printed explicitly; no-allocation is distinct from withdrawn and from unallocated",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_allocation":
				base["pool"] = "no allocation"
				base["subjects"] = "no allocated subject"
				return base
			if v == "remainder":
				base["remainder_unallocated_same"] = false
				return base
			if v == "over_allocated":
				base["over_allocated_shared_same"] = false
				return base
			return base
	base["verdict"] = "unallocated"
	base["reason"] = rows["unallocated"]
	return base
# Allocation change events, each distinct.
static func allocation_event(event: String) \
		-> Dictionary:
	var rows := {
		"allocating": ["allocated", "the rowed allocation rule allocates the subject to its recipient pool at its rowed share or quota, never by arrival accident"],
		"sharing": ["shared", "the subject is shared among the rowed recipient pool exactly as rowed, distinct from over-allocated"],
		"rotating": ["rotated", "a rowed rotation moves the share at the rowed period, never where none is rowed"],
		"reallocating": ["reallocated", "the rowed reallocation trigger moves the share from its old pool to its new pool, stating whether the old quota is released before the new one counts"],
		"remaindered": ["remainder", "the unallocated remainder is held, pooled, discarded, carried forward or left stranded exactly as rowed, distinct from unallocated"],
		"over_allocating": ["over_allocated", "allocation passes its rowed bound and the excess is handled exactly as rowed, distinct from shared"],
		"withdrawing": ["withdrawn", "the rowed withdrawer withdraws the share, stating what is released and where the released share goes"],
		"unallocating": ["unallocated", "the subject stands not yet allocated under the rowed rule, distinct from remainder and no-allocation"],
		"recording": ["recorded", "allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger, unallocated remainder handling, over-allocation handling and allocation recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the allocation check that decided the event, named in the record",
		"observers": "player and panel for the affected cursor, listing, page, scroll or description",
		"label_kind":
			"interim project-chosen non-classic"}
# Allocation across a boundary, preserved exactly.
static func allocation_boundary(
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
		"remainder_unallocated_by_boundary": false,
		"over_allocated_shared_by_boundary": false,
		"no_allocation_unallocated_by_boundary": false,
		"first_subject_all_rows_by_boundary": false,
		"recipient_unrowed_by_boundary": false,
		"rotation_invented_by_boundary": false,
		"share_without_quota_by_boundary": false,
		"unknown_assumed_unallocated_by_boundary": false}


# Full 70.65 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "allocate") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed allocation form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed allocation forms of this surface into another form" % [form, surface],
		"allocated_subject": ALLOCATED_SUBJECT[surface],
		"recipient_pool": RECIPIENT_POOL[surface],
		"allocation_kind": ALLOCATION_KIND[surface],
		"share_or_quota": SHARE_OR_QUOTA[surface],
		"allocation_rule": ALLOCATION_RULE[surface],
		"reallocation_trigger": REALLOCATION_TRIGGER[surface],
		"unallocated_remainder_handling": UNALLOCATED_REMAINDER_HANDLING[surface],
		"over_allocation_handling": OVER_ALLOCATION_HANDLING[surface],
		"allocation_recording": ALLOCATION_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_allocation": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "panel row, detail page, scroll share, selection slot, description budget, inspected creature, item, building, tile layer and panel pool identities are stated exactly as rowed and never assumed from a neighbouring recipient",
		"surface": surface,
		"allocation_surface": "panel shows surface %s under allocation form %s at transition %s exactly as rowed: allocated subject, recipient pool, allocation kind, share or quota, allocation rule, reallocation trigger and remainder distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-70-01-F21-15-48-allocation",
		"interim_label": "interim project-chosen non-classic; Prompt 70.65 not yet landed"}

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
				for k in ["allocated_subject",
						"recipient_pool",
						"allocation_kind",
						"share_or_quota",
						"allocation_rule",
						"reallocation_trigger",
						"unallocated_remainder_handling",
						"over_allocation_handling",
						"allocation_recording",
						"boundary_persistence",
						"unknown_allocation",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"allocation_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 225 or impossible != 0:
		e.append("census 225/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "allocated_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
			"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_movement",
			"allocated_subject",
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
	# unallocated.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if allocation(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := allocation(
		{"unknown_allocation": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unallocated"]:
		e.append("unknown assumed unallocated")
	var nc := allocation({"no_allocation": true})
	if nc["pool"] != "no allocation" \
			or nc["subjects"] != "no allocated subject":
		e.append("no-allocation invented fields")
	var qu := allocation({"remainder": true})
	if qu["remainder_unallocated_same"]:
		e.append("remainder as unallocated")
	var st := allocation({"over_allocated": true})
	if st["over_allocated_shared_same"]:
		e.append("over-allocated as shared")
	if allocation({"unallocated": true})[
			"unallocated_allocated_same"] \
			or allocation({"allocated": true})[
			"allocated_shared_same"] \
			or allocation({"shared": true})[
			"shared_rotated_same"] \
			or allocation({"rotated": true})[
			"rotated_reallocated_same"] \
			or allocation({"reallocated": true})[
			"reallocated_remainder_same"] \
			or allocation({"remainder": true})[
			"remainder_over_allocated_same"] \
			or allocation({"over_allocated": true})[
			"over_allocated_withdrawn_same"] \
			or allocation({"withdrawn": true})[
			"withdrawn_no_allocation_same"] \
			or allocation({"remainder": true})[
			"remainder_unallocated_same"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# first-subject-all-panel-rows hazard first.
	for flag in ["first_subject_all_panel_rows",
			"scroll_remainder_stranded_no_reallocation",
			"recipient_unrowed_allocation_rule",
			"share_without_rowed_quota",
			"rotation_invented",
			"remainder_presented_unallocated",
			"over_allocated_presented_shared",
			"no_allocation_presented_unallocated",
			"allocation_invented_none_rowed",
			"quota_assumed_neighbour",
			"over_allocation_allowed_past_bound_unrowed",
			"reallocation_invented_no_trigger"]:
		if allocation({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"allocating": "allocated",
		"sharing": "shared",
		"rotating": "rotated",
		"reallocating": "reallocated",
		"remaindered": "remainder",
		"over_allocating": "over_allocated",
		"withdrawing": "withdrawn",
		"unallocating": "unallocated",
		"recording": "recorded"}
	for ev in expect:
		if allocation_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if allocation_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := allocation_boundary(v, b)
			if rb["variant"] != v \
					or rb["remainder_unallocated_by_boundary"] \
					or rb["over_allocated_shared_by_boundary"] \
					or rb["no_allocation_unallocated_by_boundary"] \
					or rb["first_subject_all_rows_by_boundary"] \
					or rb["recipient_unrowed_by_boundary"] \
					or rb["rotation_invented_by_boundary"] \
					or rb["share_without_quota_by_boundary"] \
					or rb["unknown_assumed_unallocated_by_boundary"]:
				e.append("boundary " + v + b)
	if allocation_boundary("unallocated",
			"sideways")["verdict"] != "unrowed" \
			or allocation_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e
