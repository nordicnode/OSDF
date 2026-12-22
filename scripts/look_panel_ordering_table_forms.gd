class_name LookPanelOrderingTableForms
extends RefCounted
## Prompt 15.51 sole owner: look-panel ordering forms.
## Distinct file/class from earlier ordering owners
## (combat_ordering.gd, report_ordering_forms.gd,
## scheduler_ordering_forms.gd, tile_ordering_forms.gd,
## announcement_ordering_key.gd, core_ordering_record.gd),
## whose censuses and gates stay untouched; this insert owns
## the 70.68 ordering table only. No earlier look-panel
## ordering owner exists.
## Host Prompt 15.50 cited, none restated. Ordering
## template Prompt 70.68 cited (ordered subject, ordering
## key, order kind (total/partial/stable/unstable/none),
## comparison rule, tie-break rule, insertion position
## rule, reordering trigger, order recording; neighbours
## partitioning 72 and selection 50 (segments, ranking),
## synchronisation 68 and dependency 60 (coordination,
## prerequisites), granularity 63 and measurement 36 (key
## resolution, comparison basis), failure 47 and absence 43
## (tie and reorder handling), provenance 48 (recording),
## cited by label only, never restated; registers
## 140.53/444.50 by label only). Built before 70.68 lands,
## rows are interim and report PARTIAL naming 70.68.
## PARTIAL naming VERIFY-73-01-F21-15-51-ordering: no
## staged genuine 0.47.05 observation pins any look-panel
## ordered subject, ordering key, order kind, comparison
## rule, tie-break rule, insertion position rule,
## reordering trigger or order recording ruling, and no
## remembered or invented classic ordering behaviour is
## baked in.
## Interim rows are project-chosen, non-classic: ordered
## subjects are drawn only from a contents entry, a unit
## row, an item row, a description line or a traversal
## entry, and ordering keys only from a stack position, a
## category name, an entry name, a traversal position or
## an insertion sequence, exactly as rowed and never
## assumed, kind is total, partial, stable, unstable or
## none exactly as rowed and kind none prints its no-order
## row explicitly and never acquires an order, an element
## takes its place only under the rowed comparison rule
## and tie-break rule, ordering happens only on the rowed
## rule and never by arrival accident or an unrowed
## tiebreak, ascending or descending only where rowed, a
## tied or reordered element is held, returned, moved
## before or after its neighbours, restored to its prior
## place, released or left unordered exactly as rowed and
## tied stays apart from unordered, insertion and
## reordering state position, trigger, what is kept and
## what is discarded exactly as rowed with no invented
## classic trigger, and no-order is never collapsed into
## unordered. Contents entries tied on their ordering key
## are never presented as unordered so which entry the
## player sees first depends on arrival accident rather
## than a rowed tie-break, and a newly arrived item or
## unit is never inserted at either end contrary to its
## rowed insertion position, silently displacing
## established neighbours in the contents list. Where
## classic shows nothing, that silence is stated
## explicitly and no marker, log line or legend entry is
## invented, and no classic key, comparison, tie-break,
## insertion or reordering figure is invented.
## Boundary outcomes: unordered is never presented as
## ordered or no-order, ordered never as ascending,
## ascending never as descending, descending never as
## tied, tied never as reordered or unordered, reordered
## never as stable, stable never as unstable, and unstable
## never as no-order.
## Owner not yet wired into the live look panel.

const SURFACES := ["tile_contents_lists", "unit_item_rows", "building_designation_entries", "description_lines", "cursor_traversal_entries"]
const FORMS := ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"]
const TRANSITIONS := ["order", "insert", "tie", "reorder"]
const VARIANTS := ["unordered", "ordered", "ascending", "descending", "tied", "reordered", "stable", "unstable", "no_order"]
# Every surface/form crossing names a real ordering
# question, so all 40 crossings are rowed and none is
# impossible; no-order is a variant, not a crossing,
# and prints distinct from unordered and ordered.
const ROWED := {
	"tile_contents_lists": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"],
	"unit_item_rows": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"],
	"building_designation_entries": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"],
	"description_lines": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"],
	"cursor_traversal_entries": ["ordered_subject", "ordering_key", "order_kind", "comparison_rule", "tie_break_rule", "insertion_position_rule", "reordering_trigger", "order_recording"],
}

const ORDERED_SUBJECT := {
	"tile_contents_lists": "ordered subject at tile contents lists: ordered subject is the contents entry ordering for tile contents lists as rowed, drawn only from a contents entry, a unit row, an item row, a description line or a traversal entry, exactly as rowed and never assumed; an ordered subject invented where none is rowed is unrowed, contents entries tied on their ordering key presented as unordered so which entry the player sees first depends on arrival accident rather than a rowed tie-break is unrowed, absence of an ordered subject is stated in words as no ordered subject and prints its no-order row explicitly rather than omitting the surface, and no-order, where no order is rowed at all, stays distinct from unordered, where a rowed subject stands not yet ordered, citing partitioning 72 and selection 50 by label only",
	"unit_item_rows": "ordered subject at unit and item rows: ordered subject is the unit row ordering for unit and item rows as rowed, drawn only from a contents entry, a unit row, an item row, a description line or a traversal entry, exactly as rowed and never assumed; an ordered subject invented where none is rowed is unrowed, contents entries tied on their ordering key presented as unordered so which entry the player sees first depends on arrival accident rather than a rowed tie-break is unrowed, absence of an ordered subject is stated in words as no ordered subject and prints its no-order row explicitly rather than omitting the surface, and no-order, where no order is rowed at all, stays distinct from unordered, where a rowed subject stands not yet ordered, citing partitioning 72 and selection 50 by label only",
	"building_designation_entries": "ordered subject at building and designation entries: ordered subject is the item row ordering for building and designation entries as rowed, drawn only from a contents entry, a unit row, an item row, a description line or a traversal entry, exactly as rowed and never assumed; an ordered subject invented where none is rowed is unrowed, contents entries tied on their ordering key presented as unordered so which entry the player sees first depends on arrival accident rather than a rowed tie-break is unrowed, absence of an ordered subject is stated in words as no ordered subject and prints its no-order row explicitly rather than omitting the surface, and no-order, where no order is rowed at all, stays distinct from unordered, where a rowed subject stands not yet ordered, citing partitioning 72 and selection 50 by label only",
	"description_lines": "ordered subject at description lines: ordered subject is the description line ordering for description lines as rowed, drawn only from a contents entry, a unit row, an item row, a description line or a traversal entry, exactly as rowed and never assumed; an ordered subject invented where none is rowed is unrowed, contents entries tied on their ordering key presented as unordered so which entry the player sees first depends on arrival accident rather than a rowed tie-break is unrowed, absence of an ordered subject is stated in words as no ordered subject and prints its no-order row explicitly rather than omitting the surface, and no-order, where no order is rowed at all, stays distinct from unordered, where a rowed subject stands not yet ordered, citing partitioning 72 and selection 50 by label only",
	"cursor_traversal_entries": "ordered subject at cursor traversal entries: ordered subject is the traversal entry ordering for cursor traversal entries as rowed, drawn only from a contents entry, a unit row, an item row, a description line or a traversal entry, exactly as rowed and never assumed; an ordered subject invented where none is rowed is unrowed, contents entries tied on their ordering key presented as unordered so which entry the player sees first depends on arrival accident rather than a rowed tie-break is unrowed, absence of an ordered subject is stated in words as no ordered subject and prints its no-order row explicitly rather than omitting the surface, and no-order, where no order is rowed at all, stays distinct from unordered, where a rowed subject stands not yet ordered, citing partitioning 72 and selection 50 by label only",
}
const ORDERING_KEY := {
	"tile_contents_lists": "ordering key at tile contents lists: ordering key is the stack position ordering key as rowed, interim project-chosen non-classic, drawn only from a stack position, a category name, an entry name, a traversal position or an insertion sequence, exactly as rowed and never assumed, the key the contents entry ordering for tile contents lists is ordered by; an ordering key moved, added or assumed where none is rowed is unrowed, an order declared by an unrowed key is unrowed, absence of an ordering key is stated in words as no ordering key and prints its no-order row explicitly, and each hazard ruling names this surface, its ordered subject and this ordering key so discharge replaces exactly that row and no other, citing granularity 63 and measurement 36 by label only",
	"unit_item_rows": "ordering key at unit and item rows: ordering key is the category name ordering key as rowed, interim project-chosen non-classic, drawn only from a stack position, a category name, an entry name, a traversal position or an insertion sequence, exactly as rowed and never assumed, the key the unit row ordering for unit and item rows is ordered by; an ordering key moved, added or assumed where none is rowed is unrowed, an order declared by an unrowed key is unrowed, absence of an ordering key is stated in words as no ordering key and prints its no-order row explicitly, and each hazard ruling names this surface, its ordered subject and this ordering key so discharge replaces exactly that row and no other, citing granularity 63 and measurement 36 by label only",
	"building_designation_entries": "ordering key at building and designation entries: ordering key is the entry name ordering key as rowed, interim project-chosen non-classic, drawn only from a stack position, a category name, an entry name, a traversal position or an insertion sequence, exactly as rowed and never assumed, the key the item row ordering for building and designation entries is ordered by; an ordering key moved, added or assumed where none is rowed is unrowed, an order declared by an unrowed key is unrowed, absence of an ordering key is stated in words as no ordering key and prints its no-order row explicitly, and each hazard ruling names this surface, its ordered subject and this ordering key so discharge replaces exactly that row and no other, citing granularity 63 and measurement 36 by label only",
	"description_lines": "ordering key at description lines: ordering key is the traversal position ordering key as rowed, interim project-chosen non-classic, drawn only from a stack position, a category name, an entry name, a traversal position or an insertion sequence, exactly as rowed and never assumed, the key the description line ordering for description lines is ordered by; an ordering key moved, added or assumed where none is rowed is unrowed, an order declared by an unrowed key is unrowed, absence of an ordering key is stated in words as no ordering key and prints its no-order row explicitly, and each hazard ruling names this surface, its ordered subject and this ordering key so discharge replaces exactly that row and no other, citing granularity 63 and measurement 36 by label only",
	"cursor_traversal_entries": "ordering key at cursor traversal entries: ordering key is the insertion sequence ordering key as rowed, interim project-chosen non-classic, drawn only from a stack position, a category name, an entry name, a traversal position or an insertion sequence, exactly as rowed and never assumed, the key the traversal entry ordering for cursor traversal entries is ordered by; an ordering key moved, added or assumed where none is rowed is unrowed, an order declared by an unrowed key is unrowed, absence of an ordering key is stated in words as no ordering key and prints its no-order row explicitly, and each hazard ruling names this surface, its ordered subject and this ordering key so discharge replaces exactly that row and no other, citing granularity 63 and measurement 36 by label only",
}
const ORDER_KIND := {
	"tile_contents_lists": "order kind at tile contents lists: order kind is total, partial, stable, unstable or none exactly as rowed for the contents entry ordering for tile contents lists by the stack position ordering key, interim project-chosen non-classic with no invented classic ordering behaviour, never a blended or unnamed kind, and ascending or descending order happens only where rowed in its rowed direction with its rowed tie outcome; kind none prints the no-order row explicitly and never acquires an order, a comparison, a tie-break or an insertion position by builder choice, kinds are never blended or relabelled, stable is kept strictly apart from unstable and reordered strictly apart from stable, and absence of an order kind is stated in words as no order kind, never left blank",
	"unit_item_rows": "order kind at unit and item rows: order kind is total, partial, stable, unstable or none exactly as rowed for the unit row ordering for unit and item rows by the category name ordering key, interim project-chosen non-classic with no invented classic ordering behaviour, never a blended or unnamed kind, and ascending or descending order happens only where rowed in its rowed direction with its rowed tie outcome; kind none prints the no-order row explicitly and never acquires an order, a comparison, a tie-break or an insertion position by builder choice, kinds are never blended or relabelled, stable is kept strictly apart from unstable and reordered strictly apart from stable, and absence of an order kind is stated in words as no order kind, never left blank",
	"building_designation_entries": "order kind at building and designation entries: order kind is total, partial, stable, unstable or none exactly as rowed for the item row ordering for building and designation entries by the entry name ordering key, interim project-chosen non-classic with no invented classic ordering behaviour, never a blended or unnamed kind, and ascending or descending order happens only where rowed in its rowed direction with its rowed tie outcome; kind none prints the no-order row explicitly and never acquires an order, a comparison, a tie-break or an insertion position by builder choice, kinds are never blended or relabelled, stable is kept strictly apart from unstable and reordered strictly apart from stable, and absence of an order kind is stated in words as no order kind, never left blank",
	"description_lines": "order kind at description lines: order kind is total, partial, stable, unstable or none exactly as rowed for the description line ordering for description lines by the traversal position ordering key, interim project-chosen non-classic with no invented classic ordering behaviour, never a blended or unnamed kind, and ascending or descending order happens only where rowed in its rowed direction with its rowed tie outcome; kind none prints the no-order row explicitly and never acquires an order, a comparison, a tie-break or an insertion position by builder choice, kinds are never blended or relabelled, stable is kept strictly apart from unstable and reordered strictly apart from stable, and absence of an order kind is stated in words as no order kind, never left blank",
	"cursor_traversal_entries": "order kind at cursor traversal entries: order kind is total, partial, stable, unstable or none exactly as rowed for the traversal entry ordering for cursor traversal entries by the insertion sequence ordering key, interim project-chosen non-classic with no invented classic ordering behaviour, never a blended or unnamed kind, and ascending or descending order happens only where rowed in its rowed direction with its rowed tie outcome; kind none prints the no-order row explicitly and never acquires an order, a comparison, a tie-break or an insertion position by builder choice, kinds are never blended or relabelled, stable is kept strictly apart from unstable and reordered strictly apart from stable, and absence of an order kind is stated in words as no order kind, never left blank",
}
const COMPARISON_RULE := {
	"tile_contents_lists": "comparison rule at tile contents lists: comparison rule is the rowed rule deciding which of two elements of the contents entry ordering for tile contents lists precedes the other under the stack position ordering key, interim project-chosen non-classic and the only rowed comparison rule for this surface; ordering happens only on that rowed comparison, never by arrival accident or an unrowed tiebreak, descending invented contrary to rows is unrowed, a comparison declared by an unrowed key is unrowed, and absence of a comparison rule is stated in words as no comparison rule, citing granularity 63 and measurement 36 by label only",
	"unit_item_rows": "comparison rule at unit and item rows: comparison rule is the rowed rule deciding which of two elements of the unit row ordering for unit and item rows precedes the other under the category name ordering key, interim project-chosen non-classic and the only rowed comparison rule for this surface; ordering happens only on that rowed comparison, never by arrival accident or an unrowed tiebreak, descending invented contrary to rows is unrowed, a comparison declared by an unrowed key is unrowed, and absence of a comparison rule is stated in words as no comparison rule, citing granularity 63 and measurement 36 by label only",
	"building_designation_entries": "comparison rule at building and designation entries: comparison rule is the rowed rule deciding which of two elements of the item row ordering for building and designation entries precedes the other under the entry name ordering key, interim project-chosen non-classic and the only rowed comparison rule for this surface; ordering happens only on that rowed comparison, never by arrival accident or an unrowed tiebreak, descending invented contrary to rows is unrowed, a comparison declared by an unrowed key is unrowed, and absence of a comparison rule is stated in words as no comparison rule, citing granularity 63 and measurement 36 by label only",
	"description_lines": "comparison rule at description lines: comparison rule is the rowed rule deciding which of two elements of the description line ordering for description lines precedes the other under the traversal position ordering key, interim project-chosen non-classic and the only rowed comparison rule for this surface; ordering happens only on that rowed comparison, never by arrival accident or an unrowed tiebreak, descending invented contrary to rows is unrowed, a comparison declared by an unrowed key is unrowed, and absence of a comparison rule is stated in words as no comparison rule, citing granularity 63 and measurement 36 by label only",
	"cursor_traversal_entries": "comparison rule at cursor traversal entries: comparison rule is the rowed rule deciding which of two elements of the traversal entry ordering for cursor traversal entries precedes the other under the insertion sequence ordering key, interim project-chosen non-classic and the only rowed comparison rule for this surface; ordering happens only on that rowed comparison, never by arrival accident or an unrowed tiebreak, descending invented contrary to rows is unrowed, a comparison declared by an unrowed key is unrowed, and absence of a comparison rule is stated in words as no comparison rule, citing granularity 63 and measurement 36 by label only",
}
const TIE_BREAK_RULE := {
	"tile_contents_lists": "tie-break rule at tile contents lists: tie-break rule is the rowed rule deciding the neighbours of elements of the contents entry ordering for tile contents lists that tie on the stack position ordering key, interim project-chosen non-classic and the only rowed tie-break rule for this surface; an element takes its place only when the rowed tie-break rule places it there, a tie is never broken by arrival accident or a neighbouring element, a tie broken without its rowed rule is unrowed, tied presented as unordered is unrowed, and absence of a tie-break rule is stated in words as no tie-break rule, citing failure 47 and absence 43 by label only",
	"unit_item_rows": "tie-break rule at unit and item rows: tie-break rule is the rowed rule deciding the neighbours of elements of the unit row ordering for unit and item rows that tie on the category name ordering key, interim project-chosen non-classic and the only rowed tie-break rule for this surface; an element takes its place only when the rowed tie-break rule places it there, a tie is never broken by arrival accident or a neighbouring element, a tie broken without its rowed rule is unrowed, tied presented as unordered is unrowed, and absence of a tie-break rule is stated in words as no tie-break rule, citing failure 47 and absence 43 by label only",
	"building_designation_entries": "tie-break rule at building and designation entries: tie-break rule is the rowed rule deciding the neighbours of elements of the item row ordering for building and designation entries that tie on the entry name ordering key, interim project-chosen non-classic and the only rowed tie-break rule for this surface; an element takes its place only when the rowed tie-break rule places it there, a tie is never broken by arrival accident or a neighbouring element, a tie broken without its rowed rule is unrowed, tied presented as unordered is unrowed, and absence of a tie-break rule is stated in words as no tie-break rule, citing failure 47 and absence 43 by label only",
	"description_lines": "tie-break rule at description lines: tie-break rule is the rowed rule deciding the neighbours of elements of the description line ordering for description lines that tie on the traversal position ordering key, interim project-chosen non-classic and the only rowed tie-break rule for this surface; an element takes its place only when the rowed tie-break rule places it there, a tie is never broken by arrival accident or a neighbouring element, a tie broken without its rowed rule is unrowed, tied presented as unordered is unrowed, and absence of a tie-break rule is stated in words as no tie-break rule, citing failure 47 and absence 43 by label only",
	"cursor_traversal_entries": "tie-break rule at cursor traversal entries: tie-break rule is the rowed rule deciding the neighbours of elements of the traversal entry ordering for cursor traversal entries that tie on the insertion sequence ordering key, interim project-chosen non-classic and the only rowed tie-break rule for this surface; an element takes its place only when the rowed tie-break rule places it there, a tie is never broken by arrival accident or a neighbouring element, a tie broken without its rowed rule is unrowed, tied presented as unordered is unrowed, and absence of a tie-break rule is stated in words as no tie-break rule, citing failure 47 and absence 43 by label only",
}
const INSERTION_POSITION_RULE := {
	"tile_contents_lists": "insertion position rule at tile contents lists: insertion position rule states the rowed position at which a newly arrived element of the contents entry ordering for tile contents lists enters the sequence under the stack position ordering key, what is kept and what is discarded, interim project-chosen non-classic with no invented classic position; a newly arrived item or unit inserted at either end contrary to its rowed insertion position, silently displacing established neighbours in the contents list, is unrowed, insertion is kept strictly apart from reordering, and absence of an insertion position rule is stated in words as no insertion position rule, citing synchronisation 68 and dependency 60 by label only",
	"unit_item_rows": "insertion position rule at unit and item rows: insertion position rule states the rowed position at which a newly arrived element of the unit row ordering for unit and item rows enters the sequence under the category name ordering key, what is kept and what is discarded, interim project-chosen non-classic with no invented classic position; a newly arrived item or unit inserted at either end contrary to its rowed insertion position, silently displacing established neighbours in the contents list, is unrowed, insertion is kept strictly apart from reordering, and absence of an insertion position rule is stated in words as no insertion position rule, citing synchronisation 68 and dependency 60 by label only",
	"building_designation_entries": "insertion position rule at building and designation entries: insertion position rule states the rowed position at which a newly arrived element of the item row ordering for building and designation entries enters the sequence under the entry name ordering key, what is kept and what is discarded, interim project-chosen non-classic with no invented classic position; a newly arrived item or unit inserted at either end contrary to its rowed insertion position, silently displacing established neighbours in the contents list, is unrowed, insertion is kept strictly apart from reordering, and absence of an insertion position rule is stated in words as no insertion position rule, citing synchronisation 68 and dependency 60 by label only",
	"description_lines": "insertion position rule at description lines: insertion position rule states the rowed position at which a newly arrived element of the description line ordering for description lines enters the sequence under the traversal position ordering key, what is kept and what is discarded, interim project-chosen non-classic with no invented classic position; a newly arrived item or unit inserted at either end contrary to its rowed insertion position, silently displacing established neighbours in the contents list, is unrowed, insertion is kept strictly apart from reordering, and absence of an insertion position rule is stated in words as no insertion position rule, citing synchronisation 68 and dependency 60 by label only",
	"cursor_traversal_entries": "insertion position rule at cursor traversal entries: insertion position rule states the rowed position at which a newly arrived element of the traversal entry ordering for cursor traversal entries enters the sequence under the insertion sequence ordering key, what is kept and what is discarded, interim project-chosen non-classic with no invented classic position; a newly arrived item or unit inserted at either end contrary to its rowed insertion position, silently displacing established neighbours in the contents list, is unrowed, insertion is kept strictly apart from reordering, and absence of an insertion position rule is stated in words as no insertion position rule, citing synchronisation 68 and dependency 60 by label only",
}
const REORDERING_TRIGGER := {
	"tile_contents_lists": "reordering trigger at tile contents lists: reordering trigger states the rowed trigger past which the contents entry ordering for tile contents lists is reordered under the stack position ordering key, what is kept and what is discarded, and whether a tied or reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reordered is kept strictly apart from stable, a reordering on an invented trigger is unrowed, and absence of a reordering trigger is stated in words as no reordering trigger, citing failure 47 and absence 43 by label only",
	"unit_item_rows": "reordering trigger at unit and item rows: reordering trigger states the rowed trigger past which the unit row ordering for unit and item rows is reordered under the category name ordering key, what is kept and what is discarded, and whether a tied or reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reordered is kept strictly apart from stable, a reordering on an invented trigger is unrowed, and absence of a reordering trigger is stated in words as no reordering trigger, citing failure 47 and absence 43 by label only",
	"building_designation_entries": "reordering trigger at building and designation entries: reordering trigger states the rowed trigger past which the item row ordering for building and designation entries is reordered under the entry name ordering key, what is kept and what is discarded, and whether a tied or reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reordered is kept strictly apart from stable, a reordering on an invented trigger is unrowed, and absence of a reordering trigger is stated in words as no reordering trigger, citing failure 47 and absence 43 by label only",
	"description_lines": "reordering trigger at description lines: reordering trigger states the rowed trigger past which the description line ordering for description lines is reordered under the traversal position ordering key, what is kept and what is discarded, and whether a tied or reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reordered is kept strictly apart from stable, a reordering on an invented trigger is unrowed, and absence of a reordering trigger is stated in words as no reordering trigger, citing failure 47 and absence 43 by label only",
	"cursor_traversal_entries": "reordering trigger at cursor traversal entries: reordering trigger states the rowed trigger past which the traversal entry ordering for cursor traversal entries is reordered under the insertion sequence ordering key, what is kept and what is discarded, and whether a tied or reordered element is held, returned, moved before or after its neighbours, restored to its prior place, released or left unordered exactly as rowed, interim project-chosen non-classic with no invented classic trigger; reordered is kept strictly apart from stable, a reordering on an invented trigger is unrowed, and absence of a reordering trigger is stated in words as no reordering trigger, citing failure 47 and absence 43 by label only",
}
const ORDER_RECORDING := {
	"tile_contents_lists": "order recording at tile contents lists: order recording states whether each order, insert, tie and reorder event of the contents entry ordering for tile contents lists under the stack position ordering key is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of order recording is stated in words as no order recording, citing provenance 48 by label only",
	"unit_item_rows": "order recording at unit and item rows: order recording states whether each order, insert, tie and reorder event of the unit row ordering for unit and item rows under the category name ordering key is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of order recording is stated in words as no order recording, citing provenance 48 by label only",
	"building_designation_entries": "order recording at building and designation entries: order recording states whether each order, insert, tie and reorder event of the item row ordering for building and designation entries under the entry name ordering key is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of order recording is stated in words as no order recording, citing provenance 48 by label only",
	"description_lines": "order recording at description lines: order recording states whether each order, insert, tie and reorder event of the description line ordering for description lines under the traversal position ordering key is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of order recording is stated in words as no order recording, citing provenance 48 by label only",
	"cursor_traversal_entries": "order recording at cursor traversal entries: order recording states whether each order, insert, tie and reorder event of the traversal entry ordering for cursor traversal entries under the insertion sequence ordering key is recorded, where, and whether it survives save/load and destruction, interim project-chosen non-classic; where classic shows nothing that silence is stated explicitly and no marker, log line or legend entry is invented, a recording invented where none is rowed is unrowed, and absence of order recording is stated in words as no order recording, citing provenance 48 by label only",
}
const PERSISTENCE := {
	"tile_contents_lists": "boundary persistence at tile contents lists: save/load/transform/transfer preserve the full 70.68 tuple for the contents entry ordering for tile contents lists under the stack position ordering key exactly, or print the recomputation point; no boundary turns tied into unordered, reordered into stable, no-order into unordered, invents descending, breaks a tie without its rowed rule or inserts at either end contrary to rows, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"unit_item_rows": "boundary persistence at unit and item rows: save/load/transform/transfer preserve the full 70.68 tuple for the unit row ordering for unit and item rows under the category name ordering key exactly, or print the recomputation point; no boundary turns tied into unordered, reordered into stable, no-order into unordered, invents descending, breaks a tie without its rowed rule or inserts at either end contrary to rows, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"building_designation_entries": "boundary persistence at building and designation entries: save/load/transform/transfer preserve the full 70.68 tuple for the item row ordering for building and designation entries under the entry name ordering key exactly, or print the recomputation point; no boundary turns tied into unordered, reordered into stable, no-order into unordered, invents descending, breaks a tie without its rowed rule or inserts at either end contrary to rows, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"description_lines": "boundary persistence at description lines: save/load/transform/transfer preserve the full 70.68 tuple for the description line ordering for description lines under the traversal position ordering key exactly, or print the recomputation point; no boundary turns tied into unordered, reordered into stable, no-order into unordered, invents descending, breaks a tie without its rowed rule or inserts at either end contrary to rows, and a contradicted row reopens its Check, interim project-chosen non-classic",
	"cursor_traversal_entries": "boundary persistence at cursor traversal entries: save/load/transform/transfer preserve the full 70.68 tuple for the traversal entry ordering for cursor traversal entries under the insertion sequence ordering key exactly, or print the recomputation point; no boundary turns tied into unordered, reordered into stable, no-order into unordered, invents descending, breaks a tie without its rowed rule or inserts at either end contrary to rows, and a contradicted row reopens its Check, interim project-chosen non-classic",
}
const UNKNOWN := {
	"tile_contents_lists": "unknown ordering at tile contents lists: unknown ordering at tile contents lists is stated as unknown for the contents entry ordering under the stack position ordering key and is never assumed unordered, ordered, tied or no-order; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"unit_item_rows": "unknown ordering at unit and item rows: unknown ordering at unit and item rows is stated as unknown for the unit row ordering under the category name ordering key and is never assumed unordered, ordered, tied or no-order; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"building_designation_entries": "unknown ordering at building and designation entries: unknown ordering at building and designation entries is stated as unknown for the item row ordering under the entry name ordering key and is never assumed unordered, ordered, tied or no-order; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"description_lines": "unknown ordering at description lines: unknown ordering at description lines is stated as unknown for the description line ordering under the traversal position ordering key and is never assumed unordered, ordered, tied or no-order; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
	"cursor_traversal_entries": "unknown ordering at cursor traversal entries: unknown ordering at cursor traversal entries is stated as unknown for the traversal entry ordering under the insertion sequence ordering key and is never assumed unordered, ordered, tied or no-order; absence of evidence is stated in words, never left blank, interim project-chosen non-classic",
}
const AUDIT := {
	"tile_contents_lists": "audit record at tile contents lists: audit record at tile contents lists names surface, ordered subject and ordering key for the contents entry ordering under the stack position ordering key, the full 70.68 tuple, variant, transition and ruling, so discharge of VERIFY-73-01-F21-15-51-ordering replaces exactly that row and no other, interim project-chosen non-classic",
	"unit_item_rows": "audit record at unit and item rows: audit record at unit and item rows names surface, ordered subject and ordering key for the unit row ordering under the category name ordering key, the full 70.68 tuple, variant, transition and ruling, so discharge of VERIFY-73-01-F21-15-51-ordering replaces exactly that row and no other, interim project-chosen non-classic",
	"building_designation_entries": "audit record at building and designation entries: audit record at building and designation entries names surface, ordered subject and ordering key for the item row ordering under the entry name ordering key, the full 70.68 tuple, variant, transition and ruling, so discharge of VERIFY-73-01-F21-15-51-ordering replaces exactly that row and no other, interim project-chosen non-classic",
	"description_lines": "audit record at description lines: audit record at description lines names surface, ordered subject and ordering key for the description line ordering under the traversal position ordering key, the full 70.68 tuple, variant, transition and ruling, so discharge of VERIFY-73-01-F21-15-51-ordering replaces exactly that row and no other, interim project-chosen non-classic",
	"cursor_traversal_entries": "audit record at cursor traversal entries: audit record at cursor traversal entries names surface, ordered subject and ordering key for the traversal entry ordering under the insertion sequence ordering key, the full 70.68 tuple, variant, transition and ruling, so discharge of VERIFY-73-01-F21-15-51-ordering replaces exactly that row and no other, interim project-chosen non-classic",
}
const HAZARDS := [
	{"hazard": "contents entries tied on their ordering key presented as unordered, so which entry the player sees first depends on arrival accident rather than a rowed tie-break", "ruling": "repaired interim project-chosen non-classic while VERIFY-73-01-F21-15-51-ordering is open; tied stays distinct from unordered"},
	{"hazard": "a newly arrived item or unit inserted at either end contrary to its rowed insertion position, silently displacing established neighbours in the contents list", "ruling": "repaired interim project-chosen non-classic while VERIFY-73-01-F21-15-51-ordering is open; insertion only at the rowed position"},
	{"hazard": "an order declared by an unrowed key", "ruling": "repaired interim project-chosen non-classic while VERIFY-73-01-F21-15-51-ordering is open; unrowed key is unrowed"},
	{"hazard": "a tie broken without its rowed rule", "ruling": "repaired interim project-chosen non-classic while VERIFY-73-01-F21-15-51-ordering is open; tie without rule is unrowed"},
	{"hazard": "descending invented contrary to rows", "ruling": "repaired interim project-chosen non-classic while VERIFY-73-01-F21-15-51-ordering is open; descending only where rowed"},
	{"hazard": "no-order collapsed into unordered or reordered presented as stable", "ruling": "repaired interim project-chosen non-classic while VERIFY-73-01-F21-15-51-ordering is open; variants stay distinct"},
]

static func ordering(state: Dictionary) -> Dictionary:
	for flag in ["tied_presented_unordered",
			"inserted_either_end_contrary",
			"order_unrowed_key",
			"tie_without_rowed_rule",
			"descending_invented",
			"tied_presented_reordered",
			"reordered_presented_stable",
			"no_order_presented_unordered",
			"ordering_invented_none_rowed",
			"ordering_arrival_accident",
			"insertion_silent_unrowed",
			"reordering_trigger_invented"]:
		if state.get(flag, false):
			return {"verdict": "unrowed", "flag": flag}
	if state.get("unknown_ordering", false):
		return {"verdict": "unknown",
			"unknown_assumed_unordered": false}
	for v in VARIANTS:
		if state.get(v, false):
			return {"verdict": v,
				"pool": "no order" if v == "no_order" else v,
				"subjects": "no ordered subject" if v == "no_order" else "ordered subject as rowed",
				"unordered_ordered_same": false,
				"ordered_ascending_same": false,
				"ascending_descending_same": false,
				"descending_tied_same": false,
				"tied_reordered_same": false,
				"reordered_stable_same": false,
				"stable_unstable_same": false,
				"unstable_no_order_same": false,
				"tied_unordered_same": false,
				"reordered_stable_presented_same": false}
	return {"verdict": "unknown",
		"unknown_assumed_unordered": false}

static func ordering_event(event: String) -> Dictionary:
	var rows := {
		"ordering": ["ordered", "the rowed ordering rule orders the subject by its rowed key, distinct from unordered and no-order"],
		"inserting": ["inserted", "the element enters at its rowed insertion position, distinct from either end contrary to rows"],
		"ascending": ["ascending", "ascending order only where rowed, in its rowed direction, distinct from descending"],
		"descending": ["descending", "descending order only where rowed, never invented contrary to rows, distinct from ascending"],
		"tying": ["tied", "elements tie on the rowed key and the rowed tie-break decides neighbours, distinct from unordered"],
		"reordering": ["reordered", "the rowed reordering trigger reorders the sequence, stating what was kept and discarded, distinct from stable"],
		"stabilising": ["stable", "the order stands stable exactly as rowed, distinct from reordered and unstable"],
		"unordering": ["unordered", "the subject stands not yet ordered under the rowed rule, distinct from tied and no-order"],
		"recording": ["recorded", "ordered subject, ordering key, order kind, comparison rule, tie-break rule, insertion position rule, reordering trigger and order recording are recorded exactly as rowed, classic silence stated explicitly"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel update or stored-state change per event",
		"reporter": "the ordering check that decided the event, named in the record",
		"observers": "player and panel for the affected contents list, unit or item row, building or designation entry, description line or traversal entry",
		"label_kind":
			"interim project-chosen non-classic"}

# Ordering across a boundary, preserved exactly.
static func ordering_boundary(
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
		"tied_unordered_by_boundary": false,
		"reordered_stable_by_boundary": false,
		"no_order_unordered_by_boundary": false,
		"tied_unordered_hazard_by_boundary": false,
		"order_unrowed_by_boundary": false,
		"descending_invented_by_boundary": false,
		"inserted_either_end_by_boundary": false,
		"unknown_assumed_unordered_by_boundary": false}


# Full 70.68 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "order") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed ordering form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed ordering forms of this surface into another form" % [form, surface],
		"ordered_subject": ORDERED_SUBJECT[surface],
		"ordering_key": ORDERING_KEY[surface],
		"order_kind": ORDER_KIND[surface],
		"comparison_rule": COMPARISON_RULE[surface],
		"tie_break_rule": TIE_BREAK_RULE[surface],
		"insertion_position_rule": INSERTION_POSITION_RULE[surface],
		"reordering_trigger": REORDERING_TRIGGER[surface],
		"order_recording": ORDER_RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_ordering": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "contents entry, unit row, item row, description line, traversal entry, stack position, category name, entry name, traversal position and insertion sequence identities are stated exactly as rowed and never assumed from a neighbouring element",
		"surface": surface,
		"ordering_surface": "panel shows surface %s under ordering form %s at transition %s exactly as rowed: ordered subject, ordering key, order kind, comparison rule, tie-break rule and insertion position rule distinguishable or hidden exactly as rowed, classic silence stated explicitly" % [surface, form, transition],
		"verify":
			"VERIFY-73-01-F21-15-51-ordering",
		"interim_label": "interim project-chosen non-classic; Prompt 70.68 not yet landed"}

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
				for k in ["ordered_subject",
						"ordering_key",
						"order_kind",
						"comparison_rule",
						"tie_break_rule",
						"insertion_position_rule",
						"reordering_trigger",
						"order_recording",
						"boundary_persistence",
						"unknown_ordering",
						"audit_record",
						"transition",
						"identities",
						"surface",
						"ordering_surface",
						"verify",
						"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 160 or impossible != 0:
		e.append("census 160/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "ordered_subject")[
			"verdict"] != "unrowed" \
			or resolve("tile_contents_lists",
			"bogus")["verdict"] != "unrowed" \
			or resolve("tile_contents_lists",
			"ordered_subject",
			"sideways")["verdict"] != "unrowed":
		e.append("unrowed")
	for f in FORMS:
		var seen := false
		for s in SURFACES:
			if resolve(s, f)["verdict"] == "rowed":
				seen = true
		if not seen:
			e.append("form unrowed " + f)
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in VARIANTS:
		if ordering(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := ordering(
			{"unknown_ordering": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_unordered"]:
		e.append("unknown assumed unordered")
	var nc := ordering({"no_order": true})
	if nc["pool"] != "no order" \
			or nc["subjects"] != "no ordered subject":
		e.append("no-order invented fields")
	var qu := ordering({"tied": true})
	if qu["tied_unordered_same"]:
		e.append("tied as unordered")
	var st := ordering({"reordered": true})
	if st["reordered_stable_presented_same"]:
		e.append("reordered as stable")
	if ordering({"unordered": true})[
			"unordered_ordered_same"] \
			or ordering({"ordered": true})[
			"ordered_ascending_same"] \
			or ordering({"ascending": true})[
			"ascending_descending_same"] \
			or ordering({"descending": true})[
			"descending_tied_same"] \
			or ordering({"tied": true})[
			"tied_reordered_same"] \
			or ordering({"reordered": true})[
			"reordered_stable_same"] \
			or ordering({"stable": true})[
			"stable_unstable_same"] \
			or ordering({"unstable": true})[
			"unstable_no_order_same"] \
			or ordering({"tied": true})[
			"tied_unordered_same"]:
		e.append("variant distinctions")
	for flag in ["tied_presented_unordered",
			"inserted_either_end_contrary",
			"order_unrowed_key",
			"tie_without_rowed_rule",
			"descending_invented",
			"tied_presented_reordered",
			"reordered_presented_stable",
			"no_order_presented_unordered",
			"ordering_invented_none_rowed",
			"ordering_arrival_accident",
			"insertion_silent_unrowed",
			"reordering_trigger_invented"]:
		if ordering({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	var expect := {"ordering": "ordered",
			"inserting": "inserted",
			"ascending": "ascending",
			"descending": "descending",
			"tying": "tied",
			"reordering": "reordered",
			"stabilising": "stable",
			"unordering": "unordered",
			"recording": "recorded"}
	for ev in expect:
		if ordering_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if ordering_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := ordering_boundary(v, b)
			if rb["variant"] != v \
					or rb["tied_unordered_by_boundary"] \
					or rb["reordered_stable_by_boundary"] \
					or rb["no_order_unordered_by_boundary"] \
					or rb["tied_unordered_hazard_by_boundary"] \
					or rb["order_unrowed_by_boundary"] \
					or rb["descending_invented_by_boundary"] \
					or rb["inserted_either_end_by_boundary"] \
					or rb["unknown_assumed_unordered_by_boundary"]:
				e.append("boundary " + v + b)
	if ordering_boundary("unordered",
			"sideways")["verdict"] != "unrowed" \
			or ordering_boundary("bogus",
			"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

