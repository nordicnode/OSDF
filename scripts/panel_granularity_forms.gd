class_name PanelGranularityForms
extends RefCounted

## Prompt 16.43 sole owner: panel
## granularity forms -- level and unit
## of account, quantisation, threshold,
## promotion/demotion, detail loss and
## cross-scale table for status and
## stocks panels, unit and job lists,
## noble and military panels, justice
## and health panels, panel scrolling
## and paging, and summary counts shown
## in headers, the granularity layer
## only. Distinct file and class
## PanelGranularityForms from Prompt
## 16.42 PanelCorrespondenceForms
## (panel_correspondence_forms.gd) and
## every earlier panel owner 16 to 16.41
## named in those files and their
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier
## panel granularity-form owner existed.
##
## Cited never restated: host Prompt
## 16.42 exactly as the spec states for
## 16.43, the single granularity record
## template 70.58 (granular subject,
## granularity level world, region,
## site, local, tile, sub-tile, part or
## whole as rowed, unit of account,
## quantisation and rounding rule,
## aggregation threshold, detail
## promotion and demotion trigger,
## detail loss on coarsening, detail
## invention on refinement, cross-scale
## consistency, granularity recording,
## unknown and no-granularity, VERIFY
## status per row), subordinate
## registers 140.43 and 444.40 by label
## only, neighbours by label only
## (topology round 51, lifecycle round
## 41, capacity round 56, equivalence
## round 49, cost round 55, aggregation
## round 46, absence round 43, selection
## round 50, dependency round 60,
## reversibility round 57, provenance
## round 48, representation round 59,
## identity rounds 37 and 58,
## correspondence round 62, custody
## round 61), and fixture contract
## 6.14. This insert mints no rival
## granularity vocabulary and prints
## only its own rows instantiating the
## 70.58 template; built before 70.58
## lands, its rows print labelled
## interim and the build reports
## PARTIAL naming 70.58.
##
## No faithful quirk -- a category
## total disagreeing with the sum of
## its expanded rows; a profession
## grouping hiding unassigned citizens
## below its threshold; a header count
## rounding or truncating so the last
## page appears empty; refined detail
## contradicting the coarse record or
## re-rolled where rows promise
## stability; promotion or demotion on
## an unrowed trigger, or detail lost
## on coarsening that rows promise
## recoverable -- is silently preserved
## or fixed; each of the exactly 5
## hazards is ruled repaired interim
## below, labelled interim,
## project-chosen and non-classic, and
## no 6th hazard is invented. PARTIAL
## naming the 1 open row
## VERIFY-63-01-F22-16-43-granularity
## (owner Prompt 16.43, type EVIDENCE,
## deadline before consumers rely on
## this insert): classic 0.47.05 panel
## granular subjects, levels, units of
## account, quantisation, thresholds,
## promotion and demotion triggers,
## detail loss, detail invention,
## cross-scale consistency and
## recording for every row below are
## unpinned, no remembered classic
## behaviour and no invented classic
## granularity behaviour are baked in,
## every interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt
## and its consumers report PARTIAL
## naming it, never pass. Owner not yet
## wired into any live panel system.
## Interim rows are project-chosen and
## non-classic.

const PROMPT_OWNER := "16.43"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-63-01-F22-16-43-granularity"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"status_stocks_panels",
	"unit_job_lists",
	"noble_military_panels",
	"justice_health_panels",
	"panel_scrolling_paging",
	"summary_counts_headers"]

const FORMS: Array[String] = [
	"granular_subject",
	"granularity_level",
	"unit_of_account",
	"quantisation_rounding",
	"aggregation_threshold",
	"promotion_demotion_trigger",
	"detail_loss",
	"detail_invention",
	"cross_scale_consistency",
	"granularity_recording"]

const STEPS: Array[String] = [
	"coarsen",
	"refine",
	"quantise",
	"promote",
	"demote"]

const MATRIX := {
	"status_stocks_panels": {
		"granular_subject": "subject_stocks", "granularity_level": "level_stocks", "unit_of_account": "unit_stocks", "quantisation_rounding": "quantisation_stocks", "aggregation_threshold": "threshold_stocks", "promotion_demotion_trigger": "trigger_stocks", "detail_loss": "loss_stocks", "detail_invention": "invention_stocks", "cross_scale_consistency": "consistency_stocks", "granularity_recording": "recording_stocks"
	},
	"unit_job_lists": {
		"granular_subject": "subject_lists", "granularity_level": "level_lists", "unit_of_account": "unit_lists", "quantisation_rounding": "quantisation_lists", "aggregation_threshold": "threshold_lists", "promotion_demotion_trigger": "trigger_lists", "detail_loss": "loss_lists", "detail_invention": "invention_lists", "cross_scale_consistency": "consistency_lists", "granularity_recording": "recording_lists"
	},
	"noble_military_panels": {
		"granular_subject": "subject_noble", "granularity_level": "level_noble", "unit_of_account": "unit_noble", "quantisation_rounding": "quantisation_noble", "aggregation_threshold": "threshold_noble", "promotion_demotion_trigger": "trigger_noble", "detail_loss": "loss_noble", "detail_invention": "invention_noble", "cross_scale_consistency": "consistency_noble", "granularity_recording": "recording_noble"
	},
	"justice_health_panels": {
		"granular_subject": "subject_justice", "granularity_level": "level_justice", "unit_of_account": "unit_justice", "quantisation_rounding": "quantisation_justice", "aggregation_threshold": "threshold_justice", "promotion_demotion_trigger": "trigger_justice", "detail_loss": "loss_justice", "detail_invention": "invention_justice", "cross_scale_consistency": "consistency_justice", "granularity_recording": "recording_justice"
	},
	"panel_scrolling_paging": {
		"granular_subject": "subject_paging", "granularity_level": "level_paging", "unit_of_account": "unit_paging", "quantisation_rounding": "quantisation_paging", "aggregation_threshold": "threshold_paging", "promotion_demotion_trigger": "trigger_paging", "detail_loss": "loss_paging", "detail_invention": "invention_paging", "cross_scale_consistency": "consistency_paging", "granularity_recording": "recording_paging"
	},
	"summary_counts_headers": {
		"granular_subject": "subject_headers", "granularity_level": "level_headers", "unit_of_account": "unit_headers", "quantisation_rounding": "quantisation_headers", "aggregation_threshold": "threshold_headers", "promotion_demotion_trigger": "trigger_headers", "detail_loss": "loss_headers", "detail_invention": "invention_headers", "cross_scale_consistency": "consistency_headers", "granularity_recording": "recording_headers"
	}}
const SURFACE_ROWS := {
	"status_stocks_panels": {
		"granularity": "granularity interim: 1 status and stocks panels granularity by panel row, listed unit, stock category, job entry, count and page, covering a stocks category total expanding into individual items, or individual items collapsing into the category total",
		"subject": "subject interim: the granular subject for status and stocks panels, a panel row, listed unit, stock category, job entry, count or page, prints as rowed, or no subject in words; absence of a finer or coarser level is stated, never left blank, and no-granularity is distinct from coarse",
		"level": "level interim: whether status and stocks panels is modelled, counted and shown at world, region, site, local, tile, sub-tile, part or whole level as rowed prints as rowed, or no level in words; modelled, counted and shown levels agree as rowed, contradictory levels contrary to rows are rejected, and coarse is never presented as fine",
		"unit": "unit interim: the unit of account for status and stocks panels, one row, one listed subject, one category total or one page as rowed, and the smallest quantum, print as rowed, or no unit in words; counts, totals and membership change only as rowed",
		"quantisation": "quantisation interim: floor, ceil, nearest or truncate for status and stocks panels, the smallest quantum, and where remainder goes, carried, discarded, display-only or held, print as rowed, or no quantisation in words; remainder is never both kept and spent, discarding or inventing remainder contrary to rows is rejected, and rounded or truncated is never presented as exact",
		"threshold": "threshold interim: where fine subjects in status and stocks panels collapse into one coarse record, what splits them back, and whether crossing is hysteretic, print as rowed, or no threshold in words; collapsing or splitting subjects the rows do not cover is rejected, and a profession grouping hiding unassigned citizens below its threshold is rejected",
		"trigger": "trigger interim: promotion triggers zoom, arrival, inspection, combat and embark, and demotion triggers distance, departure, abandonment and history compression, or rowed equivalents, for status and stocks panels print as rowed, explicit, automatic or side-effect, or no trigger in words; promotion or demotion on an unrowed trigger is rejected, and demoted is never presented as promoted",
		"loss": "loss interim: detail surrendered when status and stocks panels coarsens and whether it is recoverable print as rowed, or no loss in words; detail lost on coarsening that rows promise recoverable is rejected, and lossy is never presented as lossless",
		"invention": "invention interim: detail returned or invented when status and stocks panels refines, and whether invented detail is seeded and stable or re-rolled, print as rowed, or no invention in words; refined detail contradicting the coarse record, or re-rolled where rows promise stability, is rejected",
		"consistency": "consistency interim: cross-scale consistency for status and stocks panels, modelled, counted and shown levels agreeing and coarse totals agreeing with expanded fine rows, prints as rowed, or no consistency in words; a category total disagreeing with the sum of its expanded rows is rejected, and a header count rounding or truncating so the last page appears empty is rejected",
		"recording": "recording interim: coarsening, refining, quantising, promoting and demoting status and stocks panels record subject, level, unit, quantum, threshold, trigger and loss or invention flag, where each event is recorded, announcement, log, legends, record or nowhere, who may read the record, and whether it survives save, load and subject destruction",
		"display": "granularity display interim: status and stocks panels states subject, level, unit, quantum, threshold, trigger, loss or invention flag and fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity state, and which level is named and counted, with coarse, rounded and lossy figures distinguishable from exact fine ones"
	},
	"unit_job_lists": {
		"granularity": "granularity interim: 1 unit and job lists granularity by panel row, listed unit, stock category, job entry, count and page, covering a unit list grouping citizens by profession, or a profession group expanding into its listed citizens and job entries",
		"subject": "subject interim: the granular subject for unit and job lists, a panel row, listed unit, stock category, job entry, count or page, prints as rowed, or no subject in words; absence of a finer or coarser level is stated, never left blank, and no-granularity is distinct from coarse",
		"level": "level interim: whether unit and job lists is modelled, counted and shown at world, region, site, local, tile, sub-tile, part or whole level as rowed prints as rowed, or no level in words; modelled, counted and shown levels agree as rowed, contradictory levels contrary to rows are rejected, and coarse is never presented as fine",
		"unit": "unit interim: the unit of account for unit and job lists, one row, one listed subject, one category total or one page as rowed, and the smallest quantum, print as rowed, or no unit in words; counts, totals and membership change only as rowed",
		"quantisation": "quantisation interim: floor, ceil, nearest or truncate for unit and job lists, the smallest quantum, and where remainder goes, carried, discarded, display-only or held, print as rowed, or no quantisation in words; remainder is never both kept and spent, discarding or inventing remainder contrary to rows is rejected, and rounded or truncated is never presented as exact",
		"threshold": "threshold interim: where fine subjects in unit and job lists collapse into one coarse record, what splits them back, and whether crossing is hysteretic, print as rowed, or no threshold in words; collapsing or splitting subjects the rows do not cover is rejected, and a profession grouping hiding unassigned citizens below its threshold is rejected",
		"trigger": "trigger interim: promotion triggers zoom, arrival, inspection, combat and embark, and demotion triggers distance, departure, abandonment and history compression, or rowed equivalents, for unit and job lists print as rowed, explicit, automatic or side-effect, or no trigger in words; promotion or demotion on an unrowed trigger is rejected, and demoted is never presented as promoted",
		"loss": "loss interim: detail surrendered when unit and job lists coarsens and whether it is recoverable print as rowed, or no loss in words; detail lost on coarsening that rows promise recoverable is rejected, and lossy is never presented as lossless",
		"invention": "invention interim: detail returned or invented when unit and job lists refines, and whether invented detail is seeded and stable or re-rolled, print as rowed, or no invention in words; refined detail contradicting the coarse record, or re-rolled where rows promise stability, is rejected",
		"consistency": "consistency interim: cross-scale consistency for unit and job lists, modelled, counted and shown levels agreeing and coarse totals agreeing with expanded fine rows, prints as rowed, or no consistency in words; a category total disagreeing with the sum of its expanded rows is rejected, and a header count rounding or truncating so the last page appears empty is rejected",
		"recording": "recording interim: coarsening, refining, quantising, promoting and demoting unit and job lists record subject, level, unit, quantum, threshold, trigger and loss or invention flag, where each event is recorded, announcement, log, legends, record or nowhere, who may read the record, and whether it survives save, load and subject destruction",
		"display": "granularity display interim: unit and job lists states subject, level, unit, quantum, threshold, trigger, loss or invention flag and fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity state, and which level is named and counted, with coarse, rounded and lossy figures distinguishable from exact fine ones"
	},
	"noble_military_panels": {
		"granularity": "granularity interim: 1 noble and military panels granularity by panel row, listed unit, stock category, job entry, count and page, covering a noble or military summary expanding into its listed positions, squads and members",
		"subject": "subject interim: the granular subject for noble and military panels, a panel row, listed unit, stock category, job entry, count or page, prints as rowed, or no subject in words; absence of a finer or coarser level is stated, never left blank, and no-granularity is distinct from coarse",
		"level": "level interim: whether noble and military panels is modelled, counted and shown at world, region, site, local, tile, sub-tile, part or whole level as rowed prints as rowed, or no level in words; modelled, counted and shown levels agree as rowed, contradictory levels contrary to rows are rejected, and coarse is never presented as fine",
		"unit": "unit interim: the unit of account for noble and military panels, one row, one listed subject, one category total or one page as rowed, and the smallest quantum, print as rowed, or no unit in words; counts, totals and membership change only as rowed",
		"quantisation": "quantisation interim: floor, ceil, nearest or truncate for noble and military panels, the smallest quantum, and where remainder goes, carried, discarded, display-only or held, print as rowed, or no quantisation in words; remainder is never both kept and spent, discarding or inventing remainder contrary to rows is rejected, and rounded or truncated is never presented as exact",
		"threshold": "threshold interim: where fine subjects in noble and military panels collapse into one coarse record, what splits them back, and whether crossing is hysteretic, print as rowed, or no threshold in words; collapsing or splitting subjects the rows do not cover is rejected, and a profession grouping hiding unassigned citizens below its threshold is rejected",
		"trigger": "trigger interim: promotion triggers zoom, arrival, inspection, combat and embark, and demotion triggers distance, departure, abandonment and history compression, or rowed equivalents, for noble and military panels print as rowed, explicit, automatic or side-effect, or no trigger in words; promotion or demotion on an unrowed trigger is rejected, and demoted is never presented as promoted",
		"loss": "loss interim: detail surrendered when noble and military panels coarsens and whether it is recoverable print as rowed, or no loss in words; detail lost on coarsening that rows promise recoverable is rejected, and lossy is never presented as lossless",
		"invention": "invention interim: detail returned or invented when noble and military panels refines, and whether invented detail is seeded and stable or re-rolled, print as rowed, or no invention in words; refined detail contradicting the coarse record, or re-rolled where rows promise stability, is rejected",
		"consistency": "consistency interim: cross-scale consistency for noble and military panels, modelled, counted and shown levels agreeing and coarse totals agreeing with expanded fine rows, prints as rowed, or no consistency in words; a category total disagreeing with the sum of its expanded rows is rejected, and a header count rounding or truncating so the last page appears empty is rejected",
		"recording": "recording interim: coarsening, refining, quantising, promoting and demoting noble and military panels record subject, level, unit, quantum, threshold, trigger and loss or invention flag, where each event is recorded, announcement, log, legends, record or nowhere, who may read the record, and whether it survives save, load and subject destruction",
		"display": "granularity display interim: noble and military panels states subject, level, unit, quantum, threshold, trigger, loss or invention flag and fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity state, and which level is named and counted, with coarse, rounded and lossy figures distinguishable from exact fine ones"
	},
	"justice_health_panels": {
		"granularity": "granularity interim: 1 justice and health panels granularity by panel row, listed unit, stock category, job entry, count and page, covering a justice or health summary expanding into its listed cases, patients and entries",
		"subject": "subject interim: the granular subject for justice and health panels, a panel row, listed unit, stock category, job entry, count or page, prints as rowed, or no subject in words; absence of a finer or coarser level is stated, never left blank, and no-granularity is distinct from coarse",
		"level": "level interim: whether justice and health panels is modelled, counted and shown at world, region, site, local, tile, sub-tile, part or whole level as rowed prints as rowed, or no level in words; modelled, counted and shown levels agree as rowed, contradictory levels contrary to rows are rejected, and coarse is never presented as fine",
		"unit": "unit interim: the unit of account for justice and health panels, one row, one listed subject, one category total or one page as rowed, and the smallest quantum, print as rowed, or no unit in words; counts, totals and membership change only as rowed",
		"quantisation": "quantisation interim: floor, ceil, nearest or truncate for justice and health panels, the smallest quantum, and where remainder goes, carried, discarded, display-only or held, print as rowed, or no quantisation in words; remainder is never both kept and spent, discarding or inventing remainder contrary to rows is rejected, and rounded or truncated is never presented as exact",
		"threshold": "threshold interim: where fine subjects in justice and health panels collapse into one coarse record, what splits them back, and whether crossing is hysteretic, print as rowed, or no threshold in words; collapsing or splitting subjects the rows do not cover is rejected, and a profession grouping hiding unassigned citizens below its threshold is rejected",
		"trigger": "trigger interim: promotion triggers zoom, arrival, inspection, combat and embark, and demotion triggers distance, departure, abandonment and history compression, or rowed equivalents, for justice and health panels print as rowed, explicit, automatic or side-effect, or no trigger in words; promotion or demotion on an unrowed trigger is rejected, and demoted is never presented as promoted",
		"loss": "loss interim: detail surrendered when justice and health panels coarsens and whether it is recoverable print as rowed, or no loss in words; detail lost on coarsening that rows promise recoverable is rejected, and lossy is never presented as lossless",
		"invention": "invention interim: detail returned or invented when justice and health panels refines, and whether invented detail is seeded and stable or re-rolled, print as rowed, or no invention in words; refined detail contradicting the coarse record, or re-rolled where rows promise stability, is rejected",
		"consistency": "consistency interim: cross-scale consistency for justice and health panels, modelled, counted and shown levels agreeing and coarse totals agreeing with expanded fine rows, prints as rowed, or no consistency in words; a category total disagreeing with the sum of its expanded rows is rejected, and a header count rounding or truncating so the last page appears empty is rejected",
		"recording": "recording interim: coarsening, refining, quantising, promoting and demoting justice and health panels record subject, level, unit, quantum, threshold, trigger and loss or invention flag, where each event is recorded, announcement, log, legends, record or nowhere, who may read the record, and whether it survives save, load and subject destruction",
		"display": "granularity display interim: justice and health panels states subject, level, unit, quantum, threshold, trigger, loss or invention flag and fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity state, and which level is named and counted, with coarse, rounded and lossy figures distinguishable from exact fine ones"
	},
	"panel_scrolling_paging": {
		"granularity": "granularity interim: 1 panel scrolling and paging granularity by panel row, listed unit, stock category, job entry, count and page, covering rows spread over several pages summarised by the page and scroll position shown",
		"subject": "subject interim: the granular subject for panel scrolling and paging, a panel row, listed unit, stock category, job entry, count or page, prints as rowed, or no subject in words; absence of a finer or coarser level is stated, never left blank, and no-granularity is distinct from coarse",
		"level": "level interim: whether panel scrolling and paging is modelled, counted and shown at world, region, site, local, tile, sub-tile, part or whole level as rowed prints as rowed, or no level in words; modelled, counted and shown levels agree as rowed, contradictory levels contrary to rows are rejected, and coarse is never presented as fine",
		"unit": "unit interim: the unit of account for panel scrolling and paging, one row, one listed subject, one category total or one page as rowed, and the smallest quantum, print as rowed, or no unit in words; counts, totals and membership change only as rowed",
		"quantisation": "quantisation interim: floor, ceil, nearest or truncate for panel scrolling and paging, the smallest quantum, and where remainder goes, carried, discarded, display-only or held, print as rowed, or no quantisation in words; remainder is never both kept and spent, discarding or inventing remainder contrary to rows is rejected, and rounded or truncated is never presented as exact",
		"threshold": "threshold interim: where fine subjects in panel scrolling and paging collapse into one coarse record, what splits them back, and whether crossing is hysteretic, print as rowed, or no threshold in words; collapsing or splitting subjects the rows do not cover is rejected, and a profession grouping hiding unassigned citizens below its threshold is rejected",
		"trigger": "trigger interim: promotion triggers zoom, arrival, inspection, combat and embark, and demotion triggers distance, departure, abandonment and history compression, or rowed equivalents, for panel scrolling and paging print as rowed, explicit, automatic or side-effect, or no trigger in words; promotion or demotion on an unrowed trigger is rejected, and demoted is never presented as promoted",
		"loss": "loss interim: detail surrendered when panel scrolling and paging coarsens and whether it is recoverable print as rowed, or no loss in words; detail lost on coarsening that rows promise recoverable is rejected, and lossy is never presented as lossless",
		"invention": "invention interim: detail returned or invented when panel scrolling and paging refines, and whether invented detail is seeded and stable or re-rolled, print as rowed, or no invention in words; refined detail contradicting the coarse record, or re-rolled where rows promise stability, is rejected",
		"consistency": "consistency interim: cross-scale consistency for panel scrolling and paging, modelled, counted and shown levels agreeing and coarse totals agreeing with expanded fine rows, prints as rowed, or no consistency in words; a category total disagreeing with the sum of its expanded rows is rejected, and a header count rounding or truncating so the last page appears empty is rejected",
		"recording": "recording interim: coarsening, refining, quantising, promoting and demoting panel scrolling and paging record subject, level, unit, quantum, threshold, trigger and loss or invention flag, where each event is recorded, announcement, log, legends, record or nowhere, who may read the record, and whether it survives save, load and subject destruction",
		"display": "granularity display interim: panel scrolling and paging states subject, level, unit, quantum, threshold, trigger, loss or invention flag and fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity state, and which level is named and counted, with coarse, rounded and lossy figures distinguishable from exact fine ones"
	},
	"summary_counts_headers": {
		"granularity": "granularity interim: 1 summary counts shown in headers granularity by panel row, listed unit, stock category, job entry, count and page, covering a header count summarising rows spread over several pages",
		"subject": "subject interim: the granular subject for summary counts shown in headers, a panel row, listed unit, stock category, job entry, count or page, prints as rowed, or no subject in words; absence of a finer or coarser level is stated, never left blank, and no-granularity is distinct from coarse",
		"level": "level interim: whether summary counts shown in headers is modelled, counted and shown at world, region, site, local, tile, sub-tile, part or whole level as rowed prints as rowed, or no level in words; modelled, counted and shown levels agree as rowed, contradictory levels contrary to rows are rejected, and coarse is never presented as fine",
		"unit": "unit interim: the unit of account for summary counts shown in headers, one row, one listed subject, one category total or one page as rowed, and the smallest quantum, print as rowed, or no unit in words; counts, totals and membership change only as rowed",
		"quantisation": "quantisation interim: floor, ceil, nearest or truncate for summary counts shown in headers, the smallest quantum, and where remainder goes, carried, discarded, display-only or held, print as rowed, or no quantisation in words; remainder is never both kept and spent, discarding or inventing remainder contrary to rows is rejected, and rounded or truncated is never presented as exact",
		"threshold": "threshold interim: where fine subjects in summary counts shown in headers collapse into one coarse record, what splits them back, and whether crossing is hysteretic, print as rowed, or no threshold in words; collapsing or splitting subjects the rows do not cover is rejected, and a profession grouping hiding unassigned citizens below its threshold is rejected",
		"trigger": "trigger interim: promotion triggers zoom, arrival, inspection, combat and embark, and demotion triggers distance, departure, abandonment and history compression, or rowed equivalents, for summary counts shown in headers print as rowed, explicit, automatic or side-effect, or no trigger in words; promotion or demotion on an unrowed trigger is rejected, and demoted is never presented as promoted",
		"loss": "loss interim: detail surrendered when summary counts shown in headers coarsens and whether it is recoverable print as rowed, or no loss in words; detail lost on coarsening that rows promise recoverable is rejected, and lossy is never presented as lossless",
		"invention": "invention interim: detail returned or invented when summary counts shown in headers refines, and whether invented detail is seeded and stable or re-rolled, print as rowed, or no invention in words; refined detail contradicting the coarse record, or re-rolled where rows promise stability, is rejected",
		"consistency": "consistency interim: cross-scale consistency for summary counts shown in headers, modelled, counted and shown levels agreeing and coarse totals agreeing with expanded fine rows, prints as rowed, or no consistency in words; a category total disagreeing with the sum of its expanded rows is rejected, and a header count rounding or truncating so the last page appears empty is rejected",
		"recording": "recording interim: coarsening, refining, quantising, promoting and demoting summary counts shown in headers record subject, level, unit, quantum, threshold, trigger and loss or invention flag, where each event is recorded, announcement, log, legends, record or nowhere, who may read the record, and whether it survives save, load and subject destruction",
		"display": "granularity display interim: summary counts shown in headers states subject, level, unit, quantum, threshold, trigger, loss or invention flag and fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity state, and which level is named and counted, with coarse, rounded and lossy figures distinguishable from exact fine ones"
	}}
const FORM_ROWS := {
	"granular_subject": {
		"template_form": "granular subject interim in 70.58 terms: a panel row, listed unit, stock category, job entry, count or page, distinct from granularity level",
		"behaviour": "behaviour interim: every row names its granular subject or no subject in words; absence of a finer or coarser level is stated, never left blank, and no-granularity rows still print explicitly, distinct from coarse or merely unrecorded; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"granularity_level": {
		"template_form": "granularity level interim in 70.58 terms: world, region, site, local, tile, sub-tile, part or whole as rowed, distinct from unit of account",
		"behaviour": "behaviour interim: level prints as rowed or no level in words; modelled, counted and shown levels agree as rowed, and a subject modelled, counted and shown at contradictory levels contrary to rows is rejected; coarse is never presented as fine; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"unit_of_account": {
		"template_form": "unit of account interim in 70.58 terms: one row, one listed subject, one category total or one page as rowed, with the smallest quantum, distinct from granularity level",
		"behaviour": "behaviour interim: unit of account and smallest quantum print as rowed or no unit in words; counts, totals and membership change only as rowed when a subject coarsens or refines; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"quantisation_rounding": {
		"template_form": "quantisation and rounding rule interim in 70.58 terms: floor, ceil, nearest or truncate, smallest quantum, and remainder carried, discarded, display-only or held, distinct from aggregation threshold",
		"behaviour": "behaviour interim: quantisation prints as rowed or no quantisation in words; remainder goes only where rowed and is never both kept and spent, quantisation or rounding discarding or inventing remainder contrary to rows is rejected, and rounded or truncated is never presented as exact; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"aggregation_threshold": {
		"template_form": "aggregation threshold interim in 70.58 terms: where fine subjects collapse into one coarse record, what splits them back, and whether crossing is hysteretic, distinct from quantisation",
		"behaviour": "behaviour interim: threshold prints as rowed or no threshold in words; an aggregation threshold collapsing or splitting subjects the rows do not cover is rejected, and a profession grouping hiding unassigned citizens below its threshold is rejected; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"promotion_demotion_trigger": {
		"template_form": "detail promotion and demotion trigger interim in 70.58 terms: zoom, arrival, inspection, combat or embark promoting, and distance, departure, abandonment or history compression demoting, or rowed equivalents, distinct from detail loss",
		"behaviour": "behaviour interim: trigger prints as rowed or no trigger in words, explicit, automatic or side-effect as rowed; promotion or demotion on an unrowed trigger is rejected, and demoted is never presented as promoted; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"detail_loss": {
		"template_form": "detail loss on coarsening interim in 70.58 terms: detail surrendered and whether it is recoverable, distinct from detail invention",
		"behaviour": "behaviour interim: loss prints as rowed or no loss in words; detail lost on coarsening that rows promise recoverable is rejected, and lossy is never presented as lossless; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"detail_invention": {
		"template_form": "detail invention on refinement interim in 70.58 terms: detail returned or invented, and whether invented detail is seeded and stable or re-rolled, distinct from detail loss",
		"behaviour": "behaviour interim: invention prints as rowed or no invention in words; refined detail contradicting the coarse record, or re-rolled where rows promise stability, is rejected; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"cross_scale_consistency": {
		"template_form": "cross-scale consistency interim in 70.58 terms: modelled, counted and shown levels agreeing, and coarse totals agreeing with the sum of expanded fine rows, distinct from granularity recording",
		"behaviour": "behaviour interim: consistency prints as rowed or no consistency in words; a category total disagreeing with the sum of its expanded rows is rejected, and a header count rounding or truncating so the last page appears empty is rejected; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"},
	"granularity_recording": {
		"template_form": "granularity recording interim in 70.58 terms: the surviving record of subject, level, unit, quantum, threshold, trigger and loss or invention flag, distinct from display",
		"behaviour": "behaviour interim: coarsening, refining, quantising, promoting and demoting all record subject, level, unit, quantum, threshold, trigger and loss or invention flag, citing provenance and persistence by label only; fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity each print as themselves"}}

const UNKNOWN := "unknown and no-granularity interim: a granular subject, level, unit, quantisation, threshold, trigger, loss, invention or consistency fact that is unrecorded prints unknown granularity with the missing fact named, distinct from no-granularity, where no finer or coarser level is rowed, from coarse, and from merely unrecorded; unknown granularity is never shown as fine, exact or lossless and gets no invented subject, level, quantum or trigger"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve granular subject, granularity level, unit of account, quantisation and rounding rule, aggregation threshold, detail promotion and demotion trigger, detail loss, detail invention, cross-scale consistency and recording state exactly as rowed, including re-judging on load, or print the recomputation point; no boundary silently coarsens, refines, quantises, promotes, demotes or invents granularity"
const JOINT := "joint granularity interim: joint changes compose row-by-row per surface, form and transition, and coarse record and expanded fine rows, or header count and paged rows, where they diverge each carry their own row and level rather than inheriting the other granularity outcome silently, never ordering accident, and no panel granularity silently coarsens into another"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a subject, level, unit, quantisation, threshold, trigger, loss, invention or consistency claim only"
const COMPUTER := "decision and audit record interim: the panel owner decides granularity state at coarsen, refine, quantise, promote and demote commit, before any act it gates; the surviving record names the granular subject, granularity level, unit of account, quantisation and rounding rule, aggregation threshold, detail promotion and demotion trigger, detail loss, detail invention, cross-scale consistency, owner, panel row, readers and boundary outcome, so a disputed granularity is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"category_total_disagrees_sum_expanded_rows": "repaired",
	"profession_grouping_hides_unassigned_below_threshold": "repaired",
	"header_count_rounds_truncates_last_page_empty": "repaired",
	"refined_detail_contradicts_coarse_or_rerolled": "repaired",
	"promotion_demotion_unrowed_trigger_or_recoverable_detail_lost": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"fine",
	"coarse",
	"mixed",
	"promoted",
	"demoted",
	"quantised",
	"rounded",
	"truncated",
	"lossy",
	"no_granularity"]


static func granularity_row(surface: String,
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
	if step == "coarsen":
		behaviour += "; transition coarsen interim: fine subjects collapse into 1 coarse record only as rowed, with level, unit, threshold, detail surrendered and recoverability named, and a category total disagreeing with the sum of its expanded rows is rejected"
	elif step == "refine":
		behaviour += "; transition refine interim: a coarse record expands into fine rows only as rowed, with detail returned or invented named and seeded stability shown, and refined detail contradicting the coarse record or re-rolled where rows promise stability is rejected"
	elif step == "quantise":
		behaviour += "; transition quantise interim: floor, ceil, nearest or truncate applies only as rowed, with smallest quantum and remainder carried, discarded, display-only or held named, never both kept and spent, and a header count rounding or truncating so the last page appears empty is rejected"
	elif step == "promote":
		behaviour += "; transition promote interim: zoom, arrival, inspection, combat, embark or a rowed equivalent promotes detail only as rowed, explicit, automatic or side-effect named, and promotion on an unrowed trigger is rejected"
	else:
		behaviour += "; transition demote interim: distance, departure, abandonment, history compression or a rowed equivalent demotes detail only as rowed, detail surrendered and recoverability named, demotion on an unrowed trigger or detail lost that rows promise recoverable is rejected, and save, load, transform and transfer preserve granularity state exactly as rowed, including re-judging on load, or print the recomputation point, and never silently coarsen, refine, quantise, promote, demote or invent granularity at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_granularity": str(s["granularity"]),
		"standing": standing,
		"granularity_form": str(f["template_form"]),
		"granular_subject": str(s["subject"]),
		"granularity_level": str(s["level"]),
		"unit_of_account": str(s["unit"]),
		"quantisation_rounding": str(s["quantisation"]),
		"aggregation_threshold": str(s["threshold"]),
		"promotion_demotion_trigger": str(s["trigger"]),
		"detail_loss": str(s["loss"]),
		"detail_invention": str(s["invention"]),
		"cross_scale_consistency": str(s["consistency"]),
		"granularity_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_granularity": UNKNOWN,
		"joint_granularity": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"feedback_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed granularity shows no invented subject, level, quantum or trigger, where a row grants no surface no surface prints in words, and no surface presents interim as classic, coarse as fine, rounded or truncated as exact, lossy as lossless, demoted as promoted, or no-granularity as coarse",
		"template_cited": "70.58",
		"host_cited": "16.42",
		"parallel_registers_cited": "140.43 and 444.40 by label only",
		"neighbours_cited": "topology round 51, lifecycle round 41, capacity round 56, equivalence round 49, cost round 55, aggregation round 46, absence round 43, selection round 50, dependency round 60, reversibility round 57, provenance round 48, representation round 59, identity rounds 37 and 58, correspondence round 62, custody round 61 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}

static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged fine, coarse, mixed, promoted, demoted, quantised, rounded, truncated, lossy and no-granularity status and stocks panels, unit and job lists, noble and military panels, justice and health panels, panel scrollings and pagings, and summary counts shown in headers taken through coarsening, refining, quantising, promoting, demoting, crossing each aggregation threshold both ways and boundary steps as negative controls for each other",
			"negative_assertions": [
				"a category total disagrees with the sum of its expanded rows",
				"a profession grouping hides unassigned citizens below its threshold",
				"a header count rounds or truncates so the last page appears empty",
				"refined detail contradicts the coarse record, or is re-rolled where rows promise stability",
				"promotion or demotion runs on an unrowed trigger, or detail lost on coarsening that rows promise recoverable",
				"fine collapses with coarse, mixed with promoted, demoted with lossy, quantised with rounded, truncated with rounded, or no-granularity with coarse without a row",
				"coarse prints as fine, or rounded or truncated prints as exact",
				"lossy prints as lossless, demoted prints as promoted, or no-granularity prints as coarse",
				"unknown granularity prints as fine, exact or lossless, or invented classic granularity behaviour is printed",
				"rival vocabulary against 70.58, host 16.42 restated, a row lacks 70.58 fields, or an interim granularity rule is presented as classic"],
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
				var standing := str(granularity_row(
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
		"subject_rows": int(by_prefix.get("subject", 0)),
		"level_rows": int(by_prefix.get("level", 0)),
		"unit_rows": int(by_prefix.get("unit", 0)),
		"quantisation_rows": int(by_prefix.get("quantisation", 0)),
		"threshold_rows": int(by_prefix.get("threshold", 0)),
		"trigger_rows": int(by_prefix.get("trigger", 0)),
		"loss_rows": int(by_prefix.get("loss", 0)),
		"invention_rows": int(by_prefix.get("invention", 0)),
		"consistency_rows": int(by_prefix.get("consistency", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}

static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 6 or int(c["forms"]) != 10 or int(c["steps"]) != 5 or int(c["rows"]) != 300 \
			or int(c["subject_rows"]) != 30 or int(c["level_rows"]) != 30 or int(c["unit_rows"]) != 30 \
			or int(c["quantisation_rows"]) != 30 or int(c["threshold_rows"]) != 30 or int(c["trigger_rows"]) != 30 \
			or int(c["loss_rows"]) != 30 or int(c["invention_rows"]) != 30 or int(c["consistency_rows"]) != 30 \
			or int(c["recording_rows"]) != 30 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 5 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := granularity_row(surface, form, step)
				if  \
						str(r["panel_granularity"]).is_empty() or str(r["granularity_form"]).is_empty() \
						or not str(r["granular_subject"]).contains("subject") or not str(r["granularity_level"]).contains("level") \
						or not str(r["unit_of_account"]).contains("unit") or not str(r["quantisation_rounding"]).contains("quantisation") \
						or not str(r["aggregation_threshold"]).contains("threshold") or not str(r["promotion_demotion_trigger"]).contains("trigger") \
						or not str(r["detail_loss"]).contains("loss") or not str(r["detail_invention"]).contains("invention") \
						or not str(r["cross_scale_consistency"]).contains("consistency") or not str(r["granularity_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_granularity"]).contains("never shown as fine") or not str(r["joint_granularity"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["feedback_surface"]).contains("no invented subject, level, quantum or trigger") or str(r["template_cited"]) != "70.58" \
						or str(r["host_cited"]) != "16.42" or str(r["parallel_registers_cited"]) != "140.43 and 444.40 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var total := granularity_row("status_stocks_panels", "cross_scale_consistency", "coarsen")
	if not str(total["cross_scale_consistency"]).contains("a category total disagreeing with the sum of its expanded rows is rejected"):
		errs.append("category total")
	var grouping := granularity_row("unit_job_lists", "aggregation_threshold", "coarsen")
	if not str(grouping["aggregation_threshold"]).contains("a profession grouping hiding unassigned citizens below its threshold is rejected"):
		errs.append("profession grouping")
	var header_count := granularity_row("summary_counts_headers", "cross_scale_consistency", "quantise")
	if not str(header_count["cross_scale_consistency"]).contains("a header count rounding or truncating so the last page appears empty is rejected"):
		errs.append("header count")
	var refined := granularity_row("status_stocks_panels", "detail_invention", "refine")
	if not str(refined["detail_invention"]).contains("refined detail contradicting the coarse record"):
		errs.append("refined detail")
	var trigger := granularity_row("panel_scrolling_paging", "promotion_demotion_trigger", "promote")
	if not str(trigger["promotion_demotion_trigger"]).contains("promotion or demotion on an unrowed trigger is rejected"):
		errs.append("unrowed trigger")
	var boundary := granularity_row("status_stocks_panels", "granular_subject", "demote")
	if not str(boundary["behaviour"]).contains("never silently coarsen, refine, quantise, promote, demote or invent"):
		errs.append("boundary granularity")
	if str(granularity_row("nope", "granular_subject", "coarsen")["standing"]) != "rejected_unknown_surface" \
			or str(granularity_row("status_stocks_panels", "nope", "coarsen")["standing"]) != "rejected_unknown_form" \
			or str(granularity_row("status_stocks_panels", "granular_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 5:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
