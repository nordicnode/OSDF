class_name LookPanelGranularityForms
extends RefCounted
## Prompt 15.41 sole owner: look-panel granularity forms.
## Host Prompt 15.40 cited, none restated. Granularity
## template Prompt 70.58 cited (granular subject,
## granularity level (world/region/site/local/tile/
## sub-tile/part/whole as rowed), unit of account,
## quantisation/rounding rule, aggregation threshold,
## detail promotion/demotion trigger, detail loss on
## coarsening, detail invention on refinement, cross-
## scale consistency, granularity recording; neighbours
## topology 51, lifecycle 41, capacity 56, equivalence
## 49, cost 55, aggregation 46, absence 43, selection 50,
## dependency 60, reversibility 57, provenance 48,
## representation 59, identity 37/58, correspondence 62
## and custody 61 cited by label only, never restated;
## registers 140.43/444.40 by label only). Built before
## 70.58 lands, rows are interim and report PARTIAL
## naming 70.58.
## PARTIAL naming VERIFY-63-01-F21-15-41-granularity: no
## staged genuine 0.47.05 observation pins any look-panel
## level, unit, quantum, threshold, trigger, loss,
## invention, cross-scale or recording ruling, and no
## remembered or invented classic granularity behaviour
## is baked in. Interim rows are project-chosen, non-
## classic: modelled, counted and shown levels are stated
## separately and agree or the row is stated mixed, as a
## crowded tile lists many objects fine one per line
## while the map shows one coarse glyph; units of account
## are one tile, one listed object, one line or one page
## of contents as rowed, with the smallest quantum stated
## per row and no figure re-read in another unit without
## the conversion stated; quantisation states floor, ceil,
## nearest or truncate and remainder carried, discarded,
## display-only or held, never both kept and spent, and
## quantised, rounded and truncated stay distinct and are
## never re-read as exact; fine subjects collapse at a
## stated aggregation threshold into a coarse record or
## stated omitted remainder, split back by paging,
## scrolling or inspection, with hidden entries still in
## the count and the tile never presented as fully
## described while entries are hidden; promotion triggers
## are inspection, paging, scrolling, zoom, arrival,
## combat or embark as rowed and demotion triggers are
## closing, departure, abandonment or history compression
## as rowed, never an unrowed trigger; detail lost on
## coarsening is recoverable only from a retained fine
## record and otherwise stated lossy, and detail invented
## on refinement is seeded and stable from stored state,
## never re-rolled where stability is promised and never
## contradicting the coarse record; fine subjects sum and
## belong to their coarse record or the discrepancy is
## stated, and coarse, rounded or lossy figures stay
## distinguishable from exact fine ones; rulings persist
## exactly across save, transform and transfer and are
## re-judged on load. Boundary outcomes: an empty tile
## states no finer level to refine, a crowded tile states
## its omitted remainder, a below-threshold quantity is
## stated below threshold and never an unstated exact
## zero, and a subject destroyed mid-description leaves a
## record only, never a live fine subject. Owner not yet
## wired into the live look panel.

const SURFACES := ["look_cursor_inspection", "tile_contents_listing", "unit_item_description_panels", "building_description", "fluid_material_readout", "scrolling_crowded_tile"]
const FORMS := ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding", "aggregation_threshold", "promotion_demotion_trigger", "detail_loss_coarsening", "detail_invention_refinement", "cross_scale_consistency", "granularity_recording"]
const TRANSITIONS := ["coarsen", "refine", "quantise", "promote", "demote"]
const VARIANTS := ["fine", "coarse", "mixed", "promoted", "demoted", "quantised", "rounded", "truncated", "lossy", "no_granularity"]
# Every surface/form crossing names a real granularity
# question, so all 60 crossings are rowed and none is
# impossible; coarse, lossy and no-granularity are
# variants, not crossings, and print distinct from fine,
# demoted or merely unrecorded.
const ROWED := {
	"look_cursor_inspection": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding", "aggregation_threshold", "promotion_demotion_trigger", "detail_loss_coarsening", "detail_invention_refinement", "cross_scale_consistency", "granularity_recording"],
	"tile_contents_listing": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding", "aggregation_threshold", "promotion_demotion_trigger", "detail_loss_coarsening", "detail_invention_refinement", "cross_scale_consistency", "granularity_recording"],
	"unit_item_description_panels": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding", "aggregation_threshold", "promotion_demotion_trigger", "detail_loss_coarsening", "detail_invention_refinement", "cross_scale_consistency", "granularity_recording"],
	"building_description": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding", "aggregation_threshold", "promotion_demotion_trigger", "detail_loss_coarsening", "detail_invention_refinement", "cross_scale_consistency", "granularity_recording"],
	"fluid_material_readout": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding", "aggregation_threshold", "promotion_demotion_trigger", "detail_loss_coarsening", "detail_invention_refinement", "cross_scale_consistency", "granularity_recording"],
	"scrolling_crowded_tile": ["granular_subject", "granularity_level", "unit_of_account", "quantisation_rounding", "aggregation_threshold", "promotion_demotion_trigger", "detail_loss_coarsening", "detail_invention_refinement", "cross_scale_consistency", "granularity_recording"],
}
const SUBJECT := {
	"look_cursor_inspection": "granular subject at look cursor inspection: granular subject names the tile, listed object, unit, item, building part or description line whose detail level is judged, and subject, container and contents and whole and part carry separate granularity rows; a successor subject is a new granular subject and never inherits the prior subject level, unit or remainder silently; the cursor tile is the granular subject and its contents are separate subjects under it",
	"tile_contents_listing": "granular subject at tile contents listing: granular subject names the tile, listed object, unit, item, building part or description line whose detail level is judged, and subject, container and contents and whole and part carry separate granularity rows; a successor subject is a new granular subject and never inherits the prior subject level, unit or remainder silently; each listed object is a granular subject and the tile listing them is a separate whole subject",
	"unit_item_description_panels": "granular subject at unit and item description panels: granular subject names the tile, listed object, unit, item, building part or description line whose detail level is judged, and subject, container and contents and whole and part carry separate granularity rows; a successor subject is a new granular subject and never inherits the prior subject level, unit or remainder silently; the unit or item described is the whole granular subject and its parts, wounds or components are part subjects",
	"building_description": "granular subject at building description: granular subject names the tile, listed object, unit, item, building part or description line whose detail level is judged, and subject, container and contents and whole and part carry separate granularity rows; a successor subject is a new granular subject and never inherits the prior subject level, unit or remainder silently; the building is the whole granular subject and each component inspected is a part subject",
	"fluid_material_readout": "granular subject at fluid and material readout: granular subject names the tile, listed object, unit, item, building part or description line whose detail level is judged, and subject, container and contents and whole and part carry separate granularity rows; a successor subject is a new granular subject and never inherits the prior subject level, unit or remainder silently; the fluid or material measured on the tile is the granular subject, separate from the tile and its other contents",
	"scrolling_crowded_tile": "granular subject at scrolling within a crowded tile: granular subject names the tile, listed object, unit, item, building part or description line whose detail level is judged, and subject, container and contents and whole and part carry separate granularity rows; a successor subject is a new granular subject and never inherits the prior subject level, unit or remainder silently; each entry scrolled through is a granular subject and the crowded tile holding them is the whole subject",
}
const LEVEL := {
	"look_cursor_inspection": "granularity level at look cursor inspection: granularity level is world, region, site, local, tile, sub-tile, part or whole as rowed, and modelled, counted and shown levels are stated separately and must agree or the row is stated mixed; absence of a finer or coarser level is stated in words, never left blank, and coarse is never presented as fine or no-granularity as coarse; the map shows the cursor tile coarse as one glyph while inspection may show its contents fine, stated mixed where both levels are shown together",
	"tile_contents_listing": "granularity level at tile contents listing: granularity level is world, region, site, local, tile, sub-tile, part or whole as rowed, and modelled, counted and shown levels are stated separately and must agree or the row is stated mixed; absence of a finer or coarser level is stated in words, never left blank, and coarse is never presented as fine or no-granularity as coarse; a crowded tile lists many objects fine, one per line, while the map shows the tile coarse as one glyph, stated mixed",
	"unit_item_description_panels": "granularity level at unit and item description panels: granularity level is world, region, site, local, tile, sub-tile, part or whole as rowed, and modelled, counted and shown levels are stated separately and must agree or the row is stated mixed; absence of a finer or coarser level is stated in words, never left blank, and coarse is never presented as fine or no-granularity as coarse; one creature or item shown whole on the map expands in description to parts and wounds at part level, stated mixed where both are shown",
	"building_description": "granularity level at building description: granularity level is world, region, site, local, tile, sub-tile, part or whole as rowed, and modelled, counted and shown levels are stated separately and must agree or the row is stated mixed; absence of a finer or coarser level is stated in words, never left blank, and coarse is never presented as fine or no-granularity as coarse; a building shown whole is inspected per component at part level, stated mixed where whole and components are shown together",
	"fluid_material_readout": "granularity level at fluid and material readout: granularity level is world, region, site, local, tile, sub-tile, part or whole as rowed, and modelled, counted and shown levels are stated separately and must agree or the row is stated mixed; absence of a finer or coarser level is stated in words, never left blank, and coarse is never presented as fine or no-granularity as coarse; the readout level is stated against the tile level, and a coarse readout of a fine stored quantity is stated quantised, rounded or truncated as rowed",
	"scrolling_crowded_tile": "granularity level at scrolling within a crowded tile: granularity level is world, region, site, local, tile, sub-tile, part or whole as rowed, and modelled, counted and shown levels are stated separately and must agree or the row is stated mixed; absence of a finer or coarser level is stated in words, never left blank, and coarse is never presented as fine or no-granularity as coarse; scrolling shows one page of fine entries at a time over a coarse tile total, stated mixed",
}
const UNIT := {
	"look_cursor_inspection": "unit of account at look cursor inspection: unit of account is one tile, one listed object, one line or one page of contents as rowed, with the smallest quantum stated per row; counts, totals and membership name the unit they were counted in, and a figure counted in one unit is never re-read in another unit without the conversion being stated; the cursor counts in one tile and its inspected contents in one listed object each",
	"tile_contents_listing": "unit of account at tile contents listing: unit of account is one tile, one listed object, one line or one page of contents as rowed, with the smallest quantum stated per row; counts, totals and membership name the unit they were counted in, and a figure counted in one unit is never re-read in another unit without the conversion being stated; the listing counts in one listed object and one line, and a page of contents where paging applies",
	"unit_item_description_panels": "unit of account at unit and item description panels: unit of account is one tile, one listed object, one line or one page of contents as rowed, with the smallest quantum stated per row; counts, totals and membership name the unit they were counted in, and a figure counted in one unit is never re-read in another unit without the conversion being stated; the description counts in one unit or item whole and one description line per part or wound",
	"building_description": "unit of account at building description: unit of account is one tile, one listed object, one line or one page of contents as rowed, with the smallest quantum stated per row; counts, totals and membership name the unit they were counted in, and a figure counted in one unit is never re-read in another unit without the conversion being stated; the description counts in one building whole and one listed component or description line per part",
	"fluid_material_readout": "unit of account at fluid and material readout: unit of account is one tile, one listed object, one line or one page of contents as rowed, with the smallest quantum stated per row; counts, totals and membership name the unit they were counted in, and a figure counted in one unit is never re-read in another unit without the conversion being stated; the readout counts in the stated fluid or material unit for one tile, with its smallest quantum named",
	"scrolling_crowded_tile": "unit of account at scrolling within a crowded tile: unit of account is one tile, one listed object, one line or one page of contents as rowed, with the smallest quantum stated per row; counts, totals and membership name the unit they were counted in, and a figure counted in one unit is never re-read in another unit without the conversion being stated; scrolling counts in one page of contents and one listed object per line, with the tile total counted in listed objects",
}
const QUANTISATION := {
	"look_cursor_inspection": "quantisation rounding at look cursor inspection: quantisation/rounding rule states floor, ceil, nearest or truncate, the smallest quantum, and where the remainder goes, carried, discarded, display-only or held, never both kept and spent; quantised, rounded and truncated stay distinct, a rounded or truncated figure is never presented or re-read as exact, and remainder discarded or invented contrary to the row is unrowed; no cursor figure is quantised beyond the stated tile unit, and any rounded readout under the cursor states its remainder ruling",
	"tile_contents_listing": "quantisation rounding at tile contents listing: quantisation/rounding rule states floor, ceil, nearest or truncate, the smallest quantum, and where the remainder goes, carried, discarded, display-only or held, never both kept and spent; quantised, rounded and truncated stay distinct, a rounded or truncated figure is never presented or re-read as exact, and remainder discarded or invented contrary to the row is unrowed; listed counts are whole listed objects, and any grouped count states its rounding and remainder ruling",
	"unit_item_description_panels": "quantisation rounding at unit and item description panels: quantisation/rounding rule states floor, ceil, nearest or truncate, the smallest quantum, and where the remainder goes, carried, discarded, display-only or held, never both kept and spent; quantised, rounded and truncated stay distinct, a rounded or truncated figure is never presented or re-read as exact, and remainder discarded or invented contrary to the row is unrowed; any rounded figure in a description states its quantum and remainder ruling and is never re-read as exact elsewhere",
	"building_description": "quantisation rounding at building description: quantisation/rounding rule states floor, ceil, nearest or truncate, the smallest quantum, and where the remainder goes, carried, discarded, display-only or held, never both kept and spent; quantised, rounded and truncated stay distinct, a rounded or truncated figure is never presented or re-read as exact, and remainder discarded or invented contrary to the row is unrowed; any rounded building figure states its quantum and remainder ruling and is never presented as exact",
	"fluid_material_readout": "quantisation rounding at fluid and material readout: quantisation/rounding rule states floor, ceil, nearest or truncate, the smallest quantum, and where the remainder goes, carried, discarded, display-only or held, never both kept and spent; quantised, rounded and truncated stay distinct, a rounded or truncated figure is never presented or re-read as exact, and remainder discarded or invented contrary to the row is unrowed; the readout states floor, ceil, nearest or truncate, its smallest quantum and remainder carried, discarded, display-only or held, and a rounded fluid or temperature readout is never re-read as exact elsewhere",
	"scrolling_crowded_tile": "quantisation rounding at scrolling within a crowded tile: quantisation/rounding rule states floor, ceil, nearest or truncate, the smallest quantum, and where the remainder goes, carried, discarded, display-only or held, never both kept and spent; quantised, rounded and truncated stay distinct, a rounded or truncated figure is never presented or re-read as exact, and remainder discarded or invented contrary to the row is unrowed; page counts state any rounding of the total and its remainder, and a rounded page or entry count is never re-read as the exact total",
}
const THRESHOLD := {
	"look_cursor_inspection": "aggregation threshold at look cursor inspection: aggregation threshold states where fine subjects collapse into one coarse record, what splits them back, and whether crossing is hysteretic; subjects below a listing threshold are stated omitted with the count still including them, the tile is never presented as fully described while entries are hidden, and a threshold collapsing or splitting subjects the row does not cover is unrowed; contents beyond what inspection lists collapse into a stated omitted remainder, never into a claim the tile is fully described",
	"tile_contents_listing": "aggregation threshold at tile contents listing: aggregation threshold states where fine subjects collapse into one coarse record, what splits them back, and whether crossing is hysteretic; subjects below a listing threshold are stated omitted with the count still including them, the tile is never presented as fully described while entries are hidden, and a threshold collapsing or splitting subjects the row does not cover is unrowed; objects beyond one page collapse into further pages or a stated omitted remainder, split back by paging or scrolling, with the total count still including hidden entries",
	"unit_item_description_panels": "aggregation threshold at unit and item description panels: aggregation threshold states where fine subjects collapse into one coarse record, what splits them back, and whether crossing is hysteretic; subjects below a listing threshold are stated omitted with the count still including them, the tile is never presented as fully described while entries are hidden, and a threshold collapsing or splitting subjects the row does not cover is unrowed; parts or wounds beyond the panel collapse into a stated remainder, split back by scrolling the description",
	"building_description": "aggregation threshold at building description: aggregation threshold states where fine subjects collapse into one coarse record, what splits them back, and whether crossing is hysteretic; subjects below a listing threshold are stated omitted with the count still including them, the tile is never presented as fully described while entries are hidden, and a threshold collapsing or splitting subjects the row does not cover is unrowed; components beyond the panel collapse into a stated remainder, split back by scrolling or inspecting further",
	"fluid_material_readout": "aggregation threshold at fluid and material readout: aggregation threshold states where fine subjects collapse into one coarse record, what splits them back, and whether crossing is hysteretic; subjects below a listing threshold are stated omitted with the count still including them, the tile is never presented as fully described while entries are hidden, and a threshold collapsing or splitting subjects the row does not cover is unrowed; quantities below the readout threshold are stated below threshold or omitted in words, never shown as an exact zero the row does not state",
	"scrolling_crowded_tile": "aggregation threshold at scrolling within a crowded tile: aggregation threshold states where fine subjects collapse into one coarse record, what splits them back, and whether crossing is hysteretic; subjects below a listing threshold are stated omitted with the count still including them, the tile is never presented as fully described while entries are hidden, and a threshold collapsing or splitting subjects the row does not cover is unrowed; entries beyond the current page are hidden by paging but still included in the tile count, split back by scrolling, and crossing the page threshold is stated with its hysteresis ruling",
}
const TRIGGER := {
	"look_cursor_inspection": "promotion demotion trigger at look cursor inspection: detail promotion/demotion trigger names what promotes or demotes the subject, explicit, automatic or side-effect, from zoom, arrival, inspection, combat or embark for promotion and distance, departure, abandonment or history compression or rowed equivalents for demotion, with detail returned or surrendered stated; promotion or demotion on an unrowed trigger is unrowed, and promoted and demoted stay distinct from mixed and lossy; moving the cursor onto the tile and inspecting promotes it, and moving away or leaving look mode demotes it, each stated",
	"tile_contents_listing": "promotion demotion trigger at tile contents listing: detail promotion/demotion trigger names what promotes or demotes the subject, explicit, automatic or side-effect, from zoom, arrival, inspection, combat or embark for promotion and distance, departure, abandonment or history compression or rowed equivalents for demotion, with detail returned or surrendered stated; promotion or demotion on an unrowed trigger is unrowed, and promoted and demoted stay distinct from mixed and lossy; listing promotes tile contents to one line each, and closing the listing demotes them back to the coarse tile record",
	"unit_item_description_panels": "promotion demotion trigger at unit and item description panels: detail promotion/demotion trigger names what promotes or demotes the subject, explicit, automatic or side-effect, from zoom, arrival, inspection, combat or embark for promotion and distance, departure, abandonment or history compression or rowed equivalents for demotion, with detail returned or surrendered stated; promotion or demotion on an unrowed trigger is unrowed, and promoted and demoted stay distinct from mixed and lossy; opening the description promotes the subject to part level, and closing it demotes it back to the whole record",
	"building_description": "promotion demotion trigger at building description: detail promotion/demotion trigger names what promotes or demotes the subject, explicit, automatic or side-effect, from zoom, arrival, inspection, combat or embark for promotion and distance, departure, abandonment or history compression or rowed equivalents for demotion, with detail returned or surrendered stated; promotion or demotion on an unrowed trigger is unrowed, and promoted and demoted stay distinct from mixed and lossy; inspecting the building promotes it to component level, and leaving the description demotes it to the whole record",
	"fluid_material_readout": "promotion demotion trigger at fluid and material readout: detail promotion/demotion trigger names what promotes or demotes the subject, explicit, automatic or side-effect, from zoom, arrival, inspection, combat or embark for promotion and distance, departure, abandonment or history compression or rowed equivalents for demotion, with detail returned or surrendered stated; promotion or demotion on an unrowed trigger is unrowed, and promoted and demoted stay distinct from mixed and lossy; inspecting the tile promotes the readout to its finest rowed level, and leaving inspection demotes it to the coarse map indication",
	"scrolling_crowded_tile": "promotion demotion trigger at scrolling within a crowded tile: detail promotion/demotion trigger names what promotes or demotes the subject, explicit, automatic or side-effect, from zoom, arrival, inspection, combat or embark for promotion and distance, departure, abandonment or history compression or rowed equivalents for demotion, with detail returned or surrendered stated; promotion or demotion on an unrowed trigger is unrowed, and promoted and demoted stay distinct from mixed and lossy; scrolling promotes hidden entries onto the shown page and demotes shown entries off it, each an explicit player trigger",
}
const LOSS := {
	"look_cursor_inspection": "detail loss coarsening at look cursor inspection: detail loss on coarsening states what detail is surrendered and whether it is recoverable from a retained fine record or irrecoverable and stated lossy; detail lost that the row promises recoverable is unrowed, lossy is never presented as lossless, and demoted is distinct from lossy; demoting the cursor tile surrenders its fine listing to the coarse glyph, recoverable by re-inspection from stored state",
	"tile_contents_listing": "detail loss coarsening at tile contents listing: detail loss on coarsening states what detail is surrendered and whether it is recoverable from a retained fine record or irrecoverable and stated lossy; detail lost that the row promises recoverable is unrowed, lossy is never presented as lossless, and demoted is distinct from lossy; collapsing the listing surrenders per-object lines, recoverable by re-listing while the contents remain",
	"unit_item_description_panels": "detail loss coarsening at unit and item description panels: detail loss on coarsening states what detail is surrendered and whether it is recoverable from a retained fine record or irrecoverable and stated lossy; detail lost that the row promises recoverable is unrowed, lossy is never presented as lossless, and demoted is distinct from lossy; closing the description surrenders part detail, recoverable by reopening while the subject and its stored state remain",
	"building_description": "detail loss coarsening at building description: detail loss on coarsening states what detail is surrendered and whether it is recoverable from a retained fine record or irrecoverable and stated lossy; detail lost that the row promises recoverable is unrowed, lossy is never presented as lossless, and demoted is distinct from lossy; demoting surrenders component detail, recoverable by re-inspection while the building remains",
	"fluid_material_readout": "detail loss coarsening at fluid and material readout: detail loss on coarsening states what detail is surrendered and whether it is recoverable from a retained fine record or irrecoverable and stated lossy; detail lost that the row promises recoverable is unrowed, lossy is never presented as lossless, and demoted is distinct from lossy; coarsening the readout surrenders sub-quantum detail, recoverable only where the fine stored quantity is retained and otherwise stated lossy",
	"scrolling_crowded_tile": "detail loss coarsening at scrolling within a crowded tile: detail loss on coarsening states what detail is surrendered and whether it is recoverable from a retained fine record or irrecoverable and stated lossy; detail lost that the row promises recoverable is unrowed, lossy is never presented as lossless, and demoted is distinct from lossy; entries scrolled off surrender their lines only, recoverable by scrolling back while they remain on the tile",
}
const INVENTION := {
	"look_cursor_inspection": "detail invention refinement at look cursor inspection: detail invention on refinement states what detail refinement adds, whether invented detail is seeded and stable from stored state or re-rolled, and that refined detail never contradicts the coarse record it refines; re-rolled detail where the row promises stability, or refined detail contradicting the coarse record, is unrowed; inspecting refines the coarse glyph into listed contents drawn from stored state, inventing no contents the tile does not hold",
	"tile_contents_listing": "detail invention refinement at tile contents listing: detail invention on refinement states what detail refinement adds, whether invented detail is seeded and stable from stored state or re-rolled, and that refined detail never contradicts the coarse record it refines; re-rolled detail where the row promises stability, or refined detail contradicting the coarse record, is unrowed; refining the tile into lines adds only contents stored on the tile, seeded and stable across re-listing",
	"unit_item_description_panels": "detail invention refinement at unit and item description panels: detail invention on refinement states what detail refinement adds, whether invented detail is seeded and stable from stored state or re-rolled, and that refined detail never contradicts the coarse record it refines; re-rolled detail where the row promises stability, or refined detail contradicting the coarse record, is unrowed; part and wound detail is drawn seeded and stable from stored state, never re-rolled between openings and never contradicting the whole record",
	"building_description": "detail invention refinement at building description: detail invention on refinement states what detail refinement adds, whether invented detail is seeded and stable from stored state or re-rolled, and that refined detail never contradicts the coarse record it refines; re-rolled detail where the row promises stability, or refined detail contradicting the coarse record, is unrowed; component detail is drawn seeded and stable from stored state and never contradicts the whole building record",
	"fluid_material_readout": "detail invention refinement at fluid and material readout: detail invention on refinement states what detail refinement adds, whether invented detail is seeded and stable from stored state or re-rolled, and that refined detail never contradicts the coarse record it refines; re-rolled detail where the row promises stability, or refined detail contradicting the coarse record, is unrowed; refining the readout invents no sub-quantum detail beyond the stored quantity, and any seeded detail is stable across re-reads",
	"scrolling_crowded_tile": "detail invention refinement at scrolling within a crowded tile: detail invention on refinement states what detail refinement adds, whether invented detail is seeded and stable from stored state or re-rolled, and that refined detail never contradicts the coarse record it refines; re-rolled detail where the row promises stability, or refined detail contradicting the coarse record, is unrowed; scrolling invents no entries, and the order and membership revealed are seeded and stable from stored state between scrolls",
}
const CONSISTENCY := {
	"look_cursor_inspection": "cross-scale consistency at look cursor inspection: cross-scale consistency states that fine subjects sum, count and belong to the coarse record that contains them, or the discrepancy is stated in words; a subject modelled, counted and shown at contradictory levels contrary to the row, or a count elsewhere excluding entries paging hides, is unrowed, and coarse, rounded or lossy figures stay distinguishable from exact fine ones wherever granularity reaches the player; the one coarse glyph and the fine contents listed for the same tile name the same tile and the same membership",
	"tile_contents_listing": "cross-scale consistency at tile contents listing: cross-scale consistency states that fine subjects sum, count and belong to the coarse record that contains them, or the discrepancy is stated in words; a subject modelled, counted and shown at contradictory levels contrary to the row, or a count elsewhere excluding entries paging hides, is unrowed, and coarse, rounded or lossy figures stay distinguishable from exact fine ones wherever granularity reaches the player; the fine lines listed plus the stated omitted remainder equal the coarse tile membership and any count shown elsewhere",
	"unit_item_description_panels": "cross-scale consistency at unit and item description panels: cross-scale consistency states that fine subjects sum, count and belong to the coarse record that contains them, or the discrepancy is stated in words; a subject modelled, counted and shown at contradictory levels contrary to the row, or a count elsewhere excluding entries paging hides, is unrowed, and coarse, rounded or lossy figures stay distinguishable from exact fine ones wherever granularity reaches the player; the parts and wounds described belong to the one whole unit or item named, and no part is counted under two wholes",
	"building_description": "cross-scale consistency at building description: cross-scale consistency states that fine subjects sum, count and belong to the coarse record that contains them, or the discrepancy is stated in words; a subject modelled, counted and shown at contradictory levels contrary to the row, or a count elsewhere excluding entries paging hides, is unrowed, and coarse, rounded or lossy figures stay distinguishable from exact fine ones wherever granularity reaches the player; the components listed belong to the one building named and together account for the whole or state the omitted remainder",
	"fluid_material_readout": "cross-scale consistency at fluid and material readout: cross-scale consistency states that fine subjects sum, count and belong to the coarse record that contains them, or the discrepancy is stated in words; a subject modelled, counted and shown at contradictory levels contrary to the row, or a count elsewhere excluding entries paging hides, is unrowed, and coarse, rounded or lossy figures stay distinguishable from exact fine ones wherever granularity reaches the player; the readout for the tile agrees with counts or totals elsewhere at their stated levels, or the rounding discrepancy is stated",
	"scrolling_crowded_tile": "cross-scale consistency at scrolling within a crowded tile: cross-scale consistency states that fine subjects sum, count and belong to the coarse record that contains them, or the discrepancy is stated in words; a subject modelled, counted and shown at contradictory levels contrary to the row, or a count elsewhere excluding entries paging hides, is unrowed, and coarse, rounded or lossy figures stay distinguishable from exact fine ones wherever granularity reaches the player; shown page, hidden pages and stated remainder together equal the tile total counted elsewhere, with no entry counted twice or dropped",
}
const RECORDING := {
	"look_cursor_inspection": "granularity recording at look cursor inspection: granularity recording states whether each coarsen, refine, quantise, promote and demote event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no level, no unit, no quantum, no threshold, no trigger, no loss ruling, no invention ruling, no consistency ruling or no recording ruling, and a surviving record after subject destruction is a record only, never a live fine subject; the record names cursor tile, level shown, unit counted and every promotion or demotion of the inspection",
	"tile_contents_listing": "granularity recording at tile contents listing: granularity recording states whether each coarsen, refine, quantise, promote and demote event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no level, no unit, no quantum, no threshold, no trigger, no loss ruling, no invention ruling, no consistency ruling or no recording ruling, and a surviving record after subject destruction is a record only, never a live fine subject; the record names tile, listed objects, omitted remainder, page and every collapse or split-back",
	"unit_item_description_panels": "granularity recording at unit and item description panels: granularity recording states whether each coarsen, refine, quantise, promote and demote event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no level, no unit, no quantum, no threshold, no trigger, no loss ruling, no invention ruling, no consistency ruling or no recording ruling, and a surviving record after subject destruction is a record only, never a live fine subject; the record names subject, whole and part levels shown, lines omitted and every opening or closing promotion or demotion",
	"building_description": "granularity recording at building description: granularity recording states whether each coarsen, refine, quantise, promote and demote event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no level, no unit, no quantum, no threshold, no trigger, no loss ruling, no invention ruling, no consistency ruling or no recording ruling, and a surviving record after subject destruction is a record only, never a live fine subject; the record names building, components listed, remainder omitted and every promotion or demotion",
	"fluid_material_readout": "granularity recording at fluid and material readout: granularity recording states whether each coarsen, refine, quantise, promote and demote event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no level, no unit, no quantum, no threshold, no trigger, no loss ruling, no invention ruling, no consistency ruling or no recording ruling, and a surviving record after subject destruction is a record only, never a live fine subject; the record names tile, substance, unit, quantum, rounding rule, remainder ruling and every re-read",
	"scrolling_crowded_tile": "granularity recording at scrolling within a crowded tile: granularity recording states whether each coarsen, refine, quantise, promote and demote event is recorded, where, announcement, log, legends, record or nowhere, and survival through save, load and subject destruction, citing provenance 48 by label only; absent fields are stated in words as no subject, no level, no unit, no quantum, no threshold, no trigger, no loss ruling, no invention ruling, no consistency ruling or no recording ruling, and a surviving record after subject destruction is a record only, never a live fine subject; the record names tile, page shown, entries hidden, total counted and every scroll promotion or demotion",
}
const PERSISTENCE := {
	"look_cursor_inspection": "granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording rulings at look cursor inspection persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and granularity is re-judged on load from stored state; a boundary never presents coarse as fine, rounded or truncated as exact, lossy as lossless, demoted as promoted, or no-granularity as coarse, and never drops hidden entries from the count",
	"tile_contents_listing": "granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording rulings at tile contents listing persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and granularity is re-judged on load from stored state; a boundary never presents coarse as fine, rounded or truncated as exact, lossy as lossless, demoted as promoted, or no-granularity as coarse, and never drops hidden entries from the count",
	"unit_item_description_panels": "granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording rulings at unit and item description panels persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and granularity is re-judged on load from stored state; a boundary never presents coarse as fine, rounded or truncated as exact, lossy as lossless, demoted as promoted, or no-granularity as coarse, and never drops hidden entries from the count",
	"building_description": "granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording rulings at building description persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and granularity is re-judged on load from stored state; a boundary never presents coarse as fine, rounded or truncated as exact, lossy as lossless, demoted as promoted, or no-granularity as coarse, and never drops hidden entries from the count",
	"fluid_material_readout": "granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording rulings at fluid and material readout persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and granularity is re-judged on load from stored state; a boundary never presents coarse as fine, rounded or truncated as exact, lossy as lossless, demoted as promoted, or no-granularity as coarse, and never drops hidden entries from the count",
	"scrolling_crowded_tile": "granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording rulings at scrolling within a crowded tile persist across save, transform and transfer exactly as rowed, or the recomputation point prints, and granularity is re-judged on load from stored state; a boundary never presents coarse as fine, rounded or truncated as exact, lossy as lossless, demoted as promoted, or no-granularity as coarse, and never drops hidden entries from the count",
}
const UNKNOWN := {
	"look_cursor_inspection": "unknown granularity at look cursor inspection is printed unknown in words and is never assumed fine, exact, total or recoverable; no level, unit, quantum, threshold, trigger, loss or invention ruling is invented for it",
	"tile_contents_listing": "unknown granularity at tile contents listing is printed unknown in words and is never assumed fine, exact, total or recoverable; no level, unit, quantum, threshold, trigger, loss or invention ruling is invented for it",
	"unit_item_description_panels": "unknown granularity at unit and item description panels is printed unknown in words and is never assumed fine, exact, total or recoverable; no level, unit, quantum, threshold, trigger, loss or invention ruling is invented for it",
	"building_description": "unknown granularity at building description is printed unknown in words and is never assumed fine, exact, total or recoverable; no level, unit, quantum, threshold, trigger, loss or invention ruling is invented for it",
	"fluid_material_readout": "unknown granularity at fluid and material readout is printed unknown in words and is never assumed fine, exact, total or recoverable; no level, unit, quantum, threshold, trigger, loss or invention ruling is invented for it",
	"scrolling_crowded_tile": "unknown granularity at scrolling within a crowded tile is printed unknown in words and is never assumed fine, exact, total or recoverable; no level, unit, quantum, threshold, trigger, loss or invention ruling is invented for it",
}
const AUDIT := {
	"look_cursor_inspection": "audit record: granularity at look cursor inspection is decided at the inspection, listing, description opening, readout, scroll, coarsening, refinement, quantisation, promotion, demotion, save or load it governs; the record that survives is surface, tile, listed object, unit, item, building, building part, description line, page, granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording",
	"tile_contents_listing": "audit record: granularity at tile contents listing is decided at the inspection, listing, description opening, readout, scroll, coarsening, refinement, quantisation, promotion, demotion, save or load it governs; the record that survives is surface, tile, listed object, unit, item, building, building part, description line, page, granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording",
	"unit_item_description_panels": "audit record: granularity at unit and item description panels is decided at the inspection, listing, description opening, readout, scroll, coarsening, refinement, quantisation, promotion, demotion, save or load it governs; the record that survives is surface, tile, listed object, unit, item, building, building part, description line, page, granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording",
	"building_description": "audit record: granularity at building description is decided at the inspection, listing, description opening, readout, scroll, coarsening, refinement, quantisation, promotion, demotion, save or load it governs; the record that survives is surface, tile, listed object, unit, item, building, building part, description line, page, granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording",
	"fluid_material_readout": "audit record: granularity at fluid and material readout is decided at the inspection, listing, description opening, readout, scroll, coarsening, refinement, quantisation, promotion, demotion, save or load it governs; the record that survives is surface, tile, listed object, unit, item, building, building part, description line, page, granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording",
	"scrolling_crowded_tile": "audit record: granularity at scrolling within a crowded tile is decided at the inspection, listing, description opening, readout, scroll, coarsening, refinement, quantisation, promotion, demotion, save or load it governs; the record that survives is surface, tile, listed object, unit, item, building, building part, description line, page, granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording",
}
const HAZARDS := [
	{"hazard": "the look panel omitting objects below a listing threshold while presenting the tile as fully described", "ruling": "repaired interim project-chosen non-classic: objects below a listing threshold or beyond one page are stated omitted with the count still including them, and presenting the tile as fully described while entries are hidden is unrowed; VERIFY-63-01-F21-15-41-granularity"},
	{"hazard": "a rounded fluid or temperature readout re-read as exact elsewhere", "ruling": "repaired interim project-chosen non-classic: quantised, rounded and truncated figures state quantum and remainder ruling, stay distinguishable from exact fine figures, and re-reading one as exact is unrowed; VERIFY-63-01-F21-15-41-granularity"},
	{"hazard": "paging hiding entries that a count elsewhere includes, or a count elsewhere excluding entries paging hides", "ruling": "repaired interim project-chosen non-classic: shown page, hidden pages and stated remainder together equal the tile total counted elsewhere, hidden entries stay in the count, and no entry is counted twice or dropped; VERIFY-63-01-F21-15-41-granularity"},
	{"hazard": "refined detail contradicting the coarse record, or re-rolled where rows promise stability", "ruling": "repaired interim project-chosen non-classic: invented detail on refinement is seeded and stable from stored state, never re-rolled where stability is promised, and refined detail contradicting the coarse record is unrowed; VERIFY-63-01-F21-15-41-granularity"},
	{"hazard": "promotion or demotion on an unrowed trigger, or detail lost on coarsening that rows promise recoverable", "ruling": "repaired interim project-chosen non-classic: promotion and demotion fire only on rowed explicit, automatic or side-effect triggers, detail lost is recoverable only from a retained fine record and otherwise stated lossy, and either hazard is unrowed; VERIFY-63-01-F21-15-41-granularity"},
	{"hazard": "a subject modelled, counted and shown at contradictory levels, remainder both kept and spent, or coarse, lossy, demoted or no-granularity presented as fine, lossless, promoted or coarse", "ruling": "repaired interim project-chosen non-classic: modelled, counted and shown levels agree or the row is stated mixed, remainder is carried, discarded, display-only or held and never both kept and spent, and all 10 variants stay distinct; VERIFY-63-01-F21-15-41-granularity"},
]

# One granularity case. Context flags name the
# 10 variants plus unknown granularity and the
# hazard controls. Variants stay distinct.
static func granularity(ctx: Dictionary = {}) \
		-> Dictionary:
	var base := {"level":
			"tile, fine listing over coarse glyph stated mixed",
		"unit": "one listed object, one line, one page as rowed",
		"fine_coarse_same": false,
		"mixed_promoted_same": false,
		"demoted_lossy_same": false,
		"quantised_rounded_same": false,
		"truncated_rounded_same": false,
		"no_granularity_coarse_same": false,
		"rounded_exact": false,
		"hidden_in_count": true,
		"unknown_assumed_fine": false,
		"label_kind":
			"interim project-chosen non-classic"}
	if bool(ctx.get("unknown_granularity", false)):
		base["verdict"] = "unknown"
		base["reason"] = "unknown granularity printed unknown in words, never assumed fine, exact, total or recoverable; no level, unit, quantum, threshold, trigger, loss or invention ruling is invented"
		return base
	for flag in ["omits_below_threshold_fully_described",
			"rounded_reread_exact",
			"paging_hides_counted_entries",
			"count_excludes_paged_entries",
			"refined_contradicts_coarse",
			"invented_detail_rerolled",
			"promotion_unrowed_trigger",
			"demotion_unrowed_trigger",
			"promised_recoverable_detail_lost",
			"contradictory_levels",
			"remainder_kept_and_spent",
			"threshold_collapses_unrowed"]:
		if bool(ctx.get(flag, false)):
			base["verdict"] = "unrowed"
			base["reason"] = "hazard control " + flag + " is unrowed: hidden entries are stated omitted and stay in the count, rounded and truncated figures are never re-read as exact, refined detail is seeded, stable and consistent with the coarse record, promotion and demotion fire only on rowed triggers, promised-recoverable detail is retained, modelled, counted and shown levels agree or are stated mixed, and remainder is never both kept and spent"
			return base
	var rows := {
		"fine": "fine: the subject is modelled, counted and shown at its finest rowed level, one listed object, part or line at a time; fine is distinct from coarse and from mixed",
		"coarse": "coarse: the subject is shown as one coarse record, glyph, whole or total, with finer detail collapsed or stated omitted; coarse is distinct from fine and from no-granularity and never presented as fine",
		"mixed": "mixed: modelled, counted and shown levels differ as rowed, as a crowded tile lists fine lines under one coarse glyph, and the mixture is stated; mixed is distinct from promoted",
		"promoted": "promoted: detail has been promoted to a finer level on a rowed trigger such as inspection, paging, scrolling, zoom, arrival, combat or embark, with detail returned stated; promoted is distinct from mixed",
		"demoted": "demoted: detail has been demoted to a coarser level on a rowed trigger such as closing, departure, abandonment or history compression, with detail surrendered stated; demoted is distinct from lossy",
		"quantised": "quantised: the figure is expressed in whole smallest quanta under the stated rule, with remainder carried, discarded, display-only or held; quantised is distinct from rounded",
		"rounded": "rounded: the figure is rounded floor, ceil or nearest to the stated quantum, with remainder ruling stated; rounded is distinct from quantised and truncated and never presented or re-read as exact",
		"truncated": "truncated: the figure is truncated toward the stated quantum with the remainder ruling stated; truncated is distinct from rounded and never presented or re-read as exact",
		"lossy": "lossy: detail surrendered on coarsening is irrecoverable because no fine record is retained, stated in words; lossy is distinct from demoted and never presented as lossless",
		"no_granularity": "no-granularity: no granularity level applies to this subject or view, stated in words; no-granularity is distinct from coarse and from merely unrecorded",
	}
	for v in rows:
		if bool(ctx.get(v, false)):
			base["verdict"] = v
			base["reason"] = rows[v]
			if v == "no_granularity":
				base["level"] = "no level"
				base["unit"] = "no unit"
				base["quantum"] = "no quantum"
			return base
	base["verdict"] = "fine"
	base["reason"] = rows["fine"]
	return base
# Granularity change events, each distinct.
static func granularity_event(event: String) \
		-> Dictionary:
	var rows := {
		"coarsening": ["coarsened", "fine subjects collapse into one coarse record or stated omitted remainder at the rowed threshold, with detail surrendered and recoverability stated"],
		"refining": ["refined", "the coarse record refines into fine subjects, parts or lines drawn seeded and stable from stored state, never contradicting the coarse record"],
		"quantising": ["quantised", "the figure is expressed in whole smallest quanta under the stated floor, ceil, nearest or truncate rule, with remainder carried, discarded, display-only or held"],
		"promoting": ["promoted", "detail is promoted on a rowed trigger such as inspection, paging, scrolling, zoom, arrival, combat or embark, with detail returned stated"],
		"demoting": ["demoted", "detail is demoted on a rowed trigger such as closing, departure, abandonment or history compression, with detail surrendered stated"],
		"splitting_back": ["split_back", "collapsed fine subjects split back out of the coarse record by paging, scrolling or inspection, with membership and count reconciled"],
		"recording": ["recorded", "granular subject, level, unit, quantisation, threshold, trigger, loss, invention, consistency and recording rulings are written to the audit record; an unrecorded granularity change is unrowed"],
	}
	if not rows.has(event):
		return {"verdict": "unrowed"}
	return {"verdict": rows[event][0],
		"event": event, "effect": rows[event][1],
		"actor": "player, panel or stored-state change per event",
		"reporter": "the granularity check that decided the event, named in the record",
		"observers": "player and panel for the affected tile, listed object, unit, item, building or description",
		"label_kind":
			"interim project-chosen non-classic"}
# Granularity across a boundary, preserved exactly.
static func granularity_boundary(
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
		"coarse_fine_by_boundary": false,
		"rounded_exact_by_boundary": false,
		"lossy_lossless_by_boundary": false,
		"hidden_dropped_by_boundary": false,
		"rerolled_by_boundary": false,
		"unrowed_trigger_by_boundary": false,
		"unknown_assumed_fine_by_boundary": false}


# Full 70.58 tuple on every row, nothing inherited.
static func resolve(surface: String, form: String,
		transition: String = "coarsen") -> Dictionary:
	if not SURFACES.has(surface) \
			or not FORMS.has(form) \
			or not TRANSITIONS.has(transition):
		return {"verdict": "unrowed"}
	var rowed: bool = ROWED[surface].has(form)
	return {"verdict": "rowed" if rowed \
			else "impossible",
		"reason": "%s is a rowed granularity form for %s at transition %s" % [form, surface, transition] if rowed else "%s for %s is impossible: it would collapse the rowed granularity forms of this surface into another form" % [form, surface],
		"granular_subject": SUBJECT[surface],
		"granularity_level": LEVEL[surface],
		"unit_of_account": UNIT[surface],
		"quantisation_rounding": QUANTISATION[surface],
		"aggregation_threshold": THRESHOLD[surface],
		"promotion_demotion_trigger": TRIGGER[surface],
		"detail_loss_coarsening": LOSS[surface],
		"detail_invention_refinement": INVENTION[surface],
		"cross_scale_consistency": CONSISTENCY[surface],
		"granularity_recording": RECORDING[surface],
		"boundary_persistence":
			PERSISTENCE[surface],
		"unknown_granularity": UNKNOWN[surface],
		"audit_record": AUDIT[surface],
		"transition": transition,
		"identities": "tile, listed object, unit, item, building, building part, description line and page identities, granular subject, granularity level, unit of account, quantisation/rounding, aggregation threshold, promotion/demotion trigger, detail loss, detail invention, cross-scale consistency and granularity recording markers carried per row",
		"surface": surface,
		"feedback_surface": "panel shows surface %s under granularity form %s at transition %s exactly as rowed: subject, level, unit, quantum, threshold, trigger, loss/invention flag, full 70.58 tuple and variant in classic ASCII/CP437 glyphs in rectangular 8x12 cells on a black background in an 80x25 grid, keyboard-first; interim never presented as classic, coarse never as fine, rounded or truncated never as exact, lossy never as lossless, demoted never as promoted, no-granularity never as coarse" % [surface, form, transition],
		"verify":
			"VERIFY-63-01-F21-15-41-granularity",
		"interim_label": "interim project-chosen non-classic; Prompt 70.58 not yet landed"}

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
				for k in ["granular_subject",
					"granularity_level",
					"unit_of_account",
					"quantisation_rounding",
					"aggregation_threshold",
					"promotion_demotion_trigger",
					"detail_loss_coarsening",
					"detail_invention_refinement",
					"cross_scale_consistency",
					"granularity_recording",
					"boundary_persistence",
					"unknown_granularity",
					"audit_record",
					"transition",
					"identities",
					"surface",
					"feedback_surface",
					"verify",
					"interim_label"]:
					if String(r.get(k, "")).is_empty():
						e.append("tuple " + k)
	if rowed != 300 or impossible != 0:
		e.append("census 300/0 got %d/%d" % [rowed,
			impossible])
	if resolve("bogus", "granular_subject")[
			"verdict"] != "unrowed" \
			or resolve("look_cursor_inspection",
				"bogus")["verdict"] != "unrowed" \
			or resolve("look_cursor_inspection",
				"granular_subject",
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
	# distinct, plus unknown never assumed fine.
	var cases := {}
	for v in VARIANTS:
		cases[v] = {v: true}
	for v in cases:
		if granularity(cases[v])["verdict"] != v:
			e.append("variant " + v)
	var unk := granularity(
		{"unknown_granularity": true})
	if unk["verdict"] != "unknown" \
			or unk["unknown_assumed_fine"]:
		e.append("unknown assumed fine")
	var ng := granularity({"no_granularity": true})
	if ng["level"] != "no level" \
			or ng["unit"] != "no unit" \
			or ng["quantum"] != "no quantum":
		e.append("no-granularity invented fields")
	if granularity({"fine": true})["fine_coarse_same"] \
			or granularity(
				{"mixed": true})["mixed_promoted_same"] \
			or granularity(
				{"demoted": true})["demoted_lossy_same"] \
			or granularity(
				{"quantised": true})["quantised_rounded_same"] \
			or granularity(
				{"truncated": true})["truncated_rounded_same"] \
			or granularity(
				{"no_granularity": true})["no_granularity_coarse_same"] \
			or granularity(
				{"rounded": true})["rounded_exact"] \
			or not granularity({})["hidden_in_count"]:
		e.append("variant distinctions")
	# Hazards as negative controls, incl. the
	# omitted-below-threshold hazard first.
	for flag in ["omits_below_threshold_fully_described",
			"rounded_reread_exact",
			"paging_hides_counted_entries",
			"count_excludes_paged_entries",
			"refined_contradicts_coarse",
			"invented_detail_rerolled",
			"promotion_unrowed_trigger",
			"demotion_unrowed_trigger",
			"promised_recoverable_detail_lost",
			"contradictory_levels",
			"remainder_kept_and_spent",
			"threshold_collapses_unrowed"]:
		if granularity({flag: true})[
				"verdict"] != "unrowed":
			e.append("hazard control " + flag)
	# Change events distinct, parties named.
	var expect := {"coarsening": "coarsened",
		"refining": "refined",
		"quantising": "quantised",
		"promoting": "promoted",
		"demoting": "demoted",
		"splitting_back": "split_back",
		"recording": "recorded"}
	for ev in expect:
		if granularity_event(ev)["verdict"] \
				!= expect[ev]:
			e.append("event " + ev)
	if granularity_event("bogus")["verdict"] \
			!= "unrowed":
		e.append("event unrowed")
	# Boundaries preserve every variant exactly.
	for v in VARIANTS:
		for b in ["save_load", "save_transform",
				"transform", "transfer",
				"mode_transfer"]:
			var rb := granularity_boundary(v, b)
			if rb["variant"] != v \
					or rb["coarse_fine_by_boundary"] \
					or rb["rounded_exact_by_boundary"] \
					or rb["lossy_lossless_by_boundary"] \
					or rb["hidden_dropped_by_boundary"] \
					or rb["rerolled_by_boundary"] \
					or rb["unrowed_trigger_by_boundary"] \
					or rb["unknown_assumed_fine_by_boundary"]:
				e.append("boundary " + v + b)
	if granularity_boundary("fine",
			"sideways")["verdict"] != "unrowed" \
			or granularity_boundary("bogus",
				"save_load")["verdict"] != "unrowed":
		e.append("boundary unrowed")
	if HAZARDS.size() != 6:
		e.append("hazards")
	for h in HAZARDS:
		if not h["ruling"].begins_with(
				"repaired interim project-chosen non-classic"):
			e.append("hazard ruling")
	return e

