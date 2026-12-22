class_name PanelPropagationForms
extends RefCounted

## Prompt 16.46 sole owner: panel
## propagation forms -- source and
## medium, spread rule, reach, speed,
## attenuation, barrier and extinction
## table for panel opening and closing,
## menu and list navigation, selection
## and confirmation, panel state across
## resize and mode change, and nested
## panel return, the propagation layer
## only. Distinct file and class
## PanelPropagationForms from Prompt
## 16.45 PanelFeedbackForms
## (panel_feedback_forms.gd) and every
## earlier panel owner 16 to 16.44
## named in those files and their
## predecessors, whose owners stay
## untouched and are re-validated
## preserved in the gate; no earlier
## panel propagation-form owner
## existed.
##
## Cited never restated: host Prompt
## 16.45 exactly as the spec states for
## 16.46, the single propagation record
## template 70.61 (propagating subject,
## source/origin, medium/carrier,
## spread rule, direction/reach,
## speed/rate, attenuation/decay with
## distance or time, barrier/blocking,
## amplification, extinction/end
## condition, propagation recording,
## unknown and no-propagation, VERIFY
## status per row), subordinate
## registers 140.46 and 444.43 by label
## only, neighbours by label only
## (causality 42 and custody 61 for
## source and medium; topology 51 and
## granularity 63 for direction and
## reach; measurement 36 and feedback
## 65 for speed and attenuation;
## boundary 45 and capacity 56 for
## barrier and amplification; lifecycle
## 41 and absence 43 for extinction;
## provenance 48 for recording), and
## fixture contract 6.14. This insert
## mints no rival propagation
## vocabulary and prints only its own
## rows instantiating the 70.61
## template; built before 70.61 lands,
## its rows print labelled interim and
## the build reports PARTIAL naming
## 70.61.
##
## No faithful quirk -- a selection
## made in one panel propagating into a
## parent or sibling panel that never
## received it; a closed panel's state
## resurfacing on reopen and confirming
## an action the player never chose;
## spread resuming after save/load from
## a source already rowed extinct;
## latency mistaken for extinction so a
## dormant subject is discarded while
## its row promised later spread -- is
## silently preserved or fixed; each of
## the exactly 4 hazards is ruled
## repaired interim below, labelled
## interim, project-chosen and non-
## classic, and no 5th hazard is
## invented. PARTIAL naming the 1 open
## row
## VERIFY-66-01-F22-16-46-propagation
## (owner Prompt 16.46, type EVIDENCE,
## deadline before consumers rely on
## this insert): classic 0.47.05 panel
## propagating subjects, sources,
## media, spread rules, direction and
## reach, speed, attenuation, barriers,
## amplification, extinction and
## recording for every row below are
## unpinned, no remembered classic
## behaviour and no invented classic
## propagation behaviour are baked in,
## every interim row is interim,
## project-chosen and non-classic, and
## while the row is open this prompt
## and its consumers report PARTIAL
## naming it, never pass. Owner not yet
## wired into any live panel system.
## Interim rows are project-chosen and
## non-classic.

const PROMPT_OWNER := "16.46"
const INTERIM_LABEL := "interim, project-chosen, non-classic"
const VRF_ID := "VERIFY-66-01-F22-16-46-propagation"
const VRF_IDS: Array[String] = [VRF_ID]

const SURFACES: Array[String] = [
	"panel_opening_closing",
	"menu_list_navigation",
	"selection_confirmation",
	"panel_state_resize_mode_change",
	"nested_panel_return",]

const FORMS: Array[String] = [
	"propagating_subject",
	"source_origin",
	"medium_carrier",
	"spread_rule",
	"direction_reach",
	"speed_rate",
	"attenuation_decay",
	"barrier_blocking",
	"amplification",
	"extinction_end_condition",
	"propagation_recording",]

const STEPS: Array[String] = [
	"origin",
	"spread",
	"block",
	"extinct",]

const MATRIX := {
	"panel_opening_closing": {
		"propagating_subject": "subject_opening", "source_origin": "source_opening", "medium_carrier": "medium_opening", "spread_rule": "spread_opening", "direction_reach": "reach_opening", "speed_rate": "speed_opening", "attenuation_decay": "attenuation_opening", "barrier_blocking": "barrier_opening", "amplification": "amplification_opening", "extinction_end_condition": "extinction_opening", "propagation_recording": "recording_opening"
	},
	"menu_list_navigation": {
		"propagating_subject": "subject_navigation", "source_origin": "source_navigation", "medium_carrier": "medium_navigation", "spread_rule": "spread_navigation", "direction_reach": "reach_navigation", "speed_rate": "speed_navigation", "attenuation_decay": "attenuation_navigation", "barrier_blocking": "barrier_navigation", "amplification": "amplification_navigation", "extinction_end_condition": "extinction_navigation", "propagation_recording": "recording_navigation"
	},
	"selection_confirmation": {
		"propagating_subject": "subject_selection", "source_origin": "source_selection", "medium_carrier": "medium_selection", "spread_rule": "spread_selection", "direction_reach": "reach_selection", "speed_rate": "speed_selection", "attenuation_decay": "attenuation_selection", "barrier_blocking": "barrier_selection", "amplification": "amplification_selection", "extinction_end_condition": "extinction_selection", "propagation_recording": "recording_selection"
	},
	"panel_state_resize_mode_change": {
		"propagating_subject": "subject_resize", "source_origin": "source_resize", "medium_carrier": "medium_resize", "spread_rule": "spread_resize", "direction_reach": "reach_resize", "speed_rate": "speed_resize", "attenuation_decay": "attenuation_resize", "barrier_blocking": "barrier_resize", "amplification": "amplification_resize", "extinction_end_condition": "extinction_resize", "propagation_recording": "recording_resize"
	},
	"nested_panel_return": {
		"propagating_subject": "subject_nested", "source_origin": "source_nested", "medium_carrier": "medium_nested", "spread_rule": "spread_nested", "direction_reach": "reach_nested", "speed_rate": "speed_nested", "attenuation_decay": "attenuation_nested", "barrier_blocking": "barrier_nested", "amplification": "amplification_nested", "extinction_end_condition": "extinction_nested", "propagation_recording": "recording_nested"
	},
}
const SURFACE_ROWS := {
	"panel_opening_closing": {
		"propagation": "propagation interim: 1 panel opening and closing propagation over a panel state, a menu selection, a list position or a confirmation flag, covering a panel state opening or closing spreading only from its rowed source through its rowed medium",
		"subject": "subject interim: the propagating subject for panel opening and closing, a panel state, a menu selection, a list position or a confirmation flag, prints as rowed, or no propagating subject in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; a selection made in one panel propagating into a parent or sibling panel that never received it is rejected, and a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected",
		"source": "source interim: the source/origin for panel opening and closing, a panel command, a navigation key, a mode change or a nested panel return, as rowed, and what may originate spread, prints as rowed, or no source/origin in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread from an unrowed source is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"medium": "medium interim: the medium/carrier for panel opening and closing, the active panel, a parent menu, shared selection state or the display list, as rowed, through which spread travels, prints as rowed, or no medium/carrier in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread through an unrowed medium is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"spread": "spread interim: the spread rule for panel opening and closing, contact, adjacency, flow, airborne, social or signal, as rowed, prints as rowed, or no spread rule in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread by an unrowed spread rule is rejected, and diffusing is never presented as directed or directed as diffusing",
		"reach": "reach interim: the direction/reach for panel opening and closing, the direction spread travels and how far it reaches, including current reach, prints as rowed, or no direction/reach in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread silently extending beyond its rowed reach is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"speed": "speed interim: the speed/rate for panel opening and closing, the speed or rate at which spread advances, as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no speed/rate in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; speed invented contrary to rows is rejected",
		"attenuation": "attenuation interim: the attenuation/decay with distance or time for panel opening and closing, how spread attenuates or decays with distance or time, including accumulated attenuation, prints as rowed, or no attenuation/decay with distance or time in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; attenuation invented contrary to rows is rejected, and amplification is never collapsed into attenuation",
		"barrier": "barrier interim: the barrier/blocking for panel opening and closing, each rowed barrier spread meets, what blocks it, and what holds contained spread in place without ending it, prints as rowed, or no barrier/blocking in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; blocked is never presented as propagating, and contained is never presented as extinct",
		"amplification": "amplification interim: the amplification for panel opening and closing, what strengthens spread and by how much, as rowed, prints as rowed, or no amplification in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; amplification collapsed into attenuation is rejected, and amplifying is never presented as attenuating",
		"extinction": "extinction interim: the extinction/end condition for panel opening and closing, the end condition driving spread to extinction or latency, and what reseeds it if anything, prints as rowed, or no extinction/end condition in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; latent is never presented as extinct, latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"recording": "recording interim: the propagation recording for panel opening and closing, whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, and how long it is retained, prints as rowed, or no propagation recording in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; origin, path, reach, barrier encounters or extinction recorded contrary to rows is rejected",
		"display": "propagation display interim: panel opening and closing states propagating subject, source/origin, medium/carrier, spread rule, direction/reach, speed/rate, attenuation/decay with distance or time, barrier/blocking, amplification, extinction/end condition and propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; where classic shows spread directly the exact glyph, colour and announcement or report wording print as rowed, and where classic shows nothing that silence prints explicitly rather than an invented marker, log line or legend entry"
	},
	"menu_list_navigation": {
		"propagation": "propagation interim: 1 menu and list navigation propagation over a panel state, a menu selection, a list position or a confirmation flag, covering menu selection and list position spreading only along the rowed direction and reach",
		"subject": "subject interim: the propagating subject for menu and list navigation, a panel state, a menu selection, a list position or a confirmation flag, prints as rowed, or no propagating subject in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; a selection made in one panel propagating into a parent or sibling panel that never received it is rejected, and a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected",
		"source": "source interim: the source/origin for menu and list navigation, a panel command, a navigation key, a mode change or a nested panel return, as rowed, and what may originate spread, prints as rowed, or no source/origin in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread from an unrowed source is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"medium": "medium interim: the medium/carrier for menu and list navigation, the active panel, a parent menu, shared selection state or the display list, as rowed, through which spread travels, prints as rowed, or no medium/carrier in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread through an unrowed medium is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"spread": "spread interim: the spread rule for menu and list navigation, contact, adjacency, flow, airborne, social or signal, as rowed, prints as rowed, or no spread rule in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread by an unrowed spread rule is rejected, and diffusing is never presented as directed or directed as diffusing",
		"reach": "reach interim: the direction/reach for menu and list navigation, the direction spread travels and how far it reaches, including current reach, prints as rowed, or no direction/reach in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread silently extending beyond its rowed reach is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"speed": "speed interim: the speed/rate for menu and list navigation, the speed or rate at which spread advances, as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no speed/rate in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; speed invented contrary to rows is rejected",
		"attenuation": "attenuation interim: the attenuation/decay with distance or time for menu and list navigation, how spread attenuates or decays with distance or time, including accumulated attenuation, prints as rowed, or no attenuation/decay with distance or time in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; attenuation invented contrary to rows is rejected, and amplification is never collapsed into attenuation",
		"barrier": "barrier interim: the barrier/blocking for menu and list navigation, each rowed barrier spread meets, what blocks it, and what holds contained spread in place without ending it, prints as rowed, or no barrier/blocking in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; blocked is never presented as propagating, and contained is never presented as extinct",
		"amplification": "amplification interim: the amplification for menu and list navigation, what strengthens spread and by how much, as rowed, prints as rowed, or no amplification in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; amplification collapsed into attenuation is rejected, and amplifying is never presented as attenuating",
		"extinction": "extinction interim: the extinction/end condition for menu and list navigation, the end condition driving spread to extinction or latency, and what reseeds it if anything, prints as rowed, or no extinction/end condition in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; latent is never presented as extinct, latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"recording": "recording interim: the propagation recording for menu and list navigation, whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, and how long it is retained, prints as rowed, or no propagation recording in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; origin, path, reach, barrier encounters or extinction recorded contrary to rows is rejected",
		"display": "propagation display interim: menu and list navigation states propagating subject, source/origin, medium/carrier, spread rule, direction/reach, speed/rate, attenuation/decay with distance or time, barrier/blocking, amplification, extinction/end condition and propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; where classic shows spread directly the exact glyph, colour and announcement or report wording print as rowed, and where classic shows nothing that silence prints explicitly rather than an invented marker, log line or legend entry"
	},
	"selection_confirmation": {
		"propagation": "propagation interim: 1 selection and confirmation propagation over a panel state, a menu selection, a list position or a confirmation flag, covering a selection or confirmation flag never propagating into a parent or sibling panel that never received it",
		"subject": "subject interim: the propagating subject for selection and confirmation, a panel state, a menu selection, a list position or a confirmation flag, prints as rowed, or no propagating subject in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; a selection made in one panel propagating into a parent or sibling panel that never received it is rejected, and a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected",
		"source": "source interim: the source/origin for selection and confirmation, a panel command, a navigation key, a mode change or a nested panel return, as rowed, and what may originate spread, prints as rowed, or no source/origin in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread from an unrowed source is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"medium": "medium interim: the medium/carrier for selection and confirmation, the active panel, a parent menu, shared selection state or the display list, as rowed, through which spread travels, prints as rowed, or no medium/carrier in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread through an unrowed medium is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"spread": "spread interim: the spread rule for selection and confirmation, contact, adjacency, flow, airborne, social or signal, as rowed, prints as rowed, or no spread rule in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread by an unrowed spread rule is rejected, and diffusing is never presented as directed or directed as diffusing",
		"reach": "reach interim: the direction/reach for selection and confirmation, the direction spread travels and how far it reaches, including current reach, prints as rowed, or no direction/reach in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread silently extending beyond its rowed reach is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"speed": "speed interim: the speed/rate for selection and confirmation, the speed or rate at which spread advances, as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no speed/rate in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; speed invented contrary to rows is rejected",
		"attenuation": "attenuation interim: the attenuation/decay with distance or time for selection and confirmation, how spread attenuates or decays with distance or time, including accumulated attenuation, prints as rowed, or no attenuation/decay with distance or time in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; attenuation invented contrary to rows is rejected, and amplification is never collapsed into attenuation",
		"barrier": "barrier interim: the barrier/blocking for selection and confirmation, each rowed barrier spread meets, what blocks it, and what holds contained spread in place without ending it, prints as rowed, or no barrier/blocking in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; blocked is never presented as propagating, and contained is never presented as extinct",
		"amplification": "amplification interim: the amplification for selection and confirmation, what strengthens spread and by how much, as rowed, prints as rowed, or no amplification in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; amplification collapsed into attenuation is rejected, and amplifying is never presented as attenuating",
		"extinction": "extinction interim: the extinction/end condition for selection and confirmation, the end condition driving spread to extinction or latency, and what reseeds it if anything, prints as rowed, or no extinction/end condition in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; latent is never presented as extinct, latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"recording": "recording interim: the propagation recording for selection and confirmation, whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, and how long it is retained, prints as rowed, or no propagation recording in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; origin, path, reach, barrier encounters or extinction recorded contrary to rows is rejected",
		"display": "propagation display interim: selection and confirmation states propagating subject, source/origin, medium/carrier, spread rule, direction/reach, speed/rate, attenuation/decay with distance or time, barrier/blocking, amplification, extinction/end condition and propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; where classic shows spread directly the exact glyph, colour and announcement or report wording print as rowed, and where classic shows nothing that silence prints explicitly rather than an invented marker, log line or legend entry"
	},
	"panel_state_resize_mode_change": {
		"propagation": "propagation interim: 1 panel state across resize and mode change propagation over a panel state, a menu selection, a list position or a confirmation flag, covering panel state across resize and mode change keeping source identity, reach, attenuation, latency and barrier state as rowed",
		"subject": "subject interim: the propagating subject for panel state across resize and mode change, a panel state, a menu selection, a list position or a confirmation flag, prints as rowed, or no propagating subject in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; a selection made in one panel propagating into a parent or sibling panel that never received it is rejected, and a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected",
		"source": "source interim: the source/origin for panel state across resize and mode change, a panel command, a navigation key, a mode change or a nested panel return, as rowed, and what may originate spread, prints as rowed, or no source/origin in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread from an unrowed source is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"medium": "medium interim: the medium/carrier for panel state across resize and mode change, the active panel, a parent menu, shared selection state or the display list, as rowed, through which spread travels, prints as rowed, or no medium/carrier in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread through an unrowed medium is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"spread": "spread interim: the spread rule for panel state across resize and mode change, contact, adjacency, flow, airborne, social or signal, as rowed, prints as rowed, or no spread rule in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread by an unrowed spread rule is rejected, and diffusing is never presented as directed or directed as diffusing",
		"reach": "reach interim: the direction/reach for panel state across resize and mode change, the direction spread travels and how far it reaches, including current reach, prints as rowed, or no direction/reach in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread silently extending beyond its rowed reach is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"speed": "speed interim: the speed/rate for panel state across resize and mode change, the speed or rate at which spread advances, as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no speed/rate in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; speed invented contrary to rows is rejected",
		"attenuation": "attenuation interim: the attenuation/decay with distance or time for panel state across resize and mode change, how spread attenuates or decays with distance or time, including accumulated attenuation, prints as rowed, or no attenuation/decay with distance or time in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; attenuation invented contrary to rows is rejected, and amplification is never collapsed into attenuation",
		"barrier": "barrier interim: the barrier/blocking for panel state across resize and mode change, each rowed barrier spread meets, what blocks it, and what holds contained spread in place without ending it, prints as rowed, or no barrier/blocking in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; blocked is never presented as propagating, and contained is never presented as extinct",
		"amplification": "amplification interim: the amplification for panel state across resize and mode change, what strengthens spread and by how much, as rowed, prints as rowed, or no amplification in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; amplification collapsed into attenuation is rejected, and amplifying is never presented as attenuating",
		"extinction": "extinction interim: the extinction/end condition for panel state across resize and mode change, the end condition driving spread to extinction or latency, and what reseeds it if anything, prints as rowed, or no extinction/end condition in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; latent is never presented as extinct, latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"recording": "recording interim: the propagation recording for panel state across resize and mode change, whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, and how long it is retained, prints as rowed, or no propagation recording in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; origin, path, reach, barrier encounters or extinction recorded contrary to rows is rejected",
		"display": "propagation display interim: panel state across resize and mode change states propagating subject, source/origin, medium/carrier, spread rule, direction/reach, speed/rate, attenuation/decay with distance or time, barrier/blocking, amplification, extinction/end condition and propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; where classic shows spread directly the exact glyph, colour and announcement or report wording print as rowed, and where classic shows nothing that silence prints explicitly rather than an invented marker, log line or legend entry"
	},
	"nested_panel_return": {
		"propagation": "propagation interim: 1 nested panel return propagation over a panel state, a menu selection, a list position or a confirmation flag, covering nested panel return spreading only to the rowed parent, never resurfacing a closed panel state to confirm an unchosen action",
		"subject": "subject interim: the propagating subject for nested panel return, a panel state, a menu selection, a list position or a confirmation flag, prints as rowed, or no propagating subject in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; a selection made in one panel propagating into a parent or sibling panel that never received it is rejected, and a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected",
		"source": "source interim: the source/origin for nested panel return, a panel command, a navigation key, a mode change or a nested panel return, as rowed, and what may originate spread, prints as rowed, or no source/origin in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread from an unrowed source is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"medium": "medium interim: the medium/carrier for nested panel return, the active panel, a parent menu, shared selection state or the display list, as rowed, through which spread travels, prints as rowed, or no medium/carrier in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread through an unrowed medium is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"spread": "spread interim: the spread rule for nested panel return, contact, adjacency, flow, airborne, social or signal, as rowed, prints as rowed, or no spread rule in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread by an unrowed spread rule is rejected, and diffusing is never presented as directed or directed as diffusing",
		"reach": "reach interim: the direction/reach for nested panel return, the direction spread travels and how far it reaches, including current reach, prints as rowed, or no direction/reach in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread silently extending beyond its rowed reach is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected",
		"speed": "speed interim: the speed/rate for nested panel return, the speed or rate at which spread advances, as a rowed quantity or rule, never a builder-chosen constant, prints as rowed, or no speed/rate in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; speed invented contrary to rows is rejected",
		"attenuation": "attenuation interim: the attenuation/decay with distance or time for nested panel return, how spread attenuates or decays with distance or time, including accumulated attenuation, prints as rowed, or no attenuation/decay with distance or time in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; attenuation invented contrary to rows is rejected, and amplification is never collapsed into attenuation",
		"barrier": "barrier interim: the barrier/blocking for nested panel return, each rowed barrier spread meets, what blocks it, and what holds contained spread in place without ending it, prints as rowed, or no barrier/blocking in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; blocked is never presented as propagating, and contained is never presented as extinct",
		"amplification": "amplification interim: the amplification for nested panel return, what strengthens spread and by how much, as rowed, prints as rowed, or no amplification in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; amplification collapsed into attenuation is rejected, and amplifying is never presented as attenuating",
		"extinction": "extinction interim: the extinction/end condition for nested panel return, the end condition driving spread to extinction or latency, and what reseeds it if anything, prints as rowed, or no extinction/end condition in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; latent is never presented as extinct, latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected, and spread resuming after save/load from a source already rowed extinct is rejected",
		"recording": "recording interim: the propagation recording for nested panel return, whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, and how long it is retained, prints as rowed, or no propagation recording in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; origin, path, reach, barrier encounters or extinction recorded contrary to rows is rejected",
		"display": "propagation display interim: nested panel return states propagating subject, source/origin, medium/carrier, spread rule, direction/reach, speed/rate, attenuation/decay with distance or time, barrier/blocking, amplification, extinction/end condition and propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation state in classic DF 0.47.05 ASCII/CP437 glyphs on rectangular 8x12 cells against a black background in an 80x25 grid, no v50/Steam behaviour; where classic shows spread directly the exact glyph, colour and announcement or report wording print as rowed, and where classic shows nothing that silence prints explicitly rather than an invented marker, log line or legend entry"
	},
}
const FORM_ROWS := {
	"propagating_subject": {
		"template_form": "propagating subject interim in 70.61 terms: a panel state, a menu selection, a list position or a confirmation flag, distinct from source/origin",
		"behaviour": "behaviour interim: propagating subject prints as rowed or no propagating subject in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; a selection made in one panel propagating into a parent or sibling panel that never received it is rejected, and a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"source_origin": {
		"template_form": "source/origin interim in 70.61 terms: a panel command, a navigation key, a mode change or a nested panel return, as rowed, and what may originate spread, distinct from medium/carrier",
		"behaviour": "behaviour interim: source/origin prints as rowed or no source/origin in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread from an unrowed source is rejected, and spread resuming after save/load from a source already rowed extinct is rejected; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"medium_carrier": {
		"template_form": "medium/carrier interim in 70.61 terms: the active panel, a parent menu, shared selection state or the display list, as rowed, through which spread travels, distinct from spread rule",
		"behaviour": "behaviour interim: medium/carrier prints as rowed or no medium/carrier in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread through an unrowed medium is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"spread_rule": {
		"template_form": "spread rule interim in 70.61 terms: contact, adjacency, flow, airborne, social or signal, as rowed, distinct from direction/reach",
		"behaviour": "behaviour interim: spread rule prints as rowed or no spread rule in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread by an unrowed spread rule is rejected, and diffusing is never presented as directed or directed as diffusing; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"direction_reach": {
		"template_form": "direction/reach interim in 70.61 terms: the direction spread travels and how far it reaches, including current reach, distinct from speed/rate",
		"behaviour": "behaviour interim: direction/reach prints as rowed or no direction/reach in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; spread silently extending beyond its rowed reach is rejected, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"speed_rate": {
		"template_form": "speed/rate interim in 70.61 terms: the speed or rate at which spread advances, as a rowed quantity or rule, never a builder-chosen constant, distinct from attenuation/decay with distance or time",
		"behaviour": "behaviour interim: speed/rate prints as rowed or no speed/rate in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; speed invented contrary to rows is rejected; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"attenuation_decay": {
		"template_form": "attenuation/decay with distance or time interim in 70.61 terms: how spread attenuates or decays with distance or time, including accumulated attenuation, distinct from barrier/blocking",
		"behaviour": "behaviour interim: attenuation/decay with distance or time prints as rowed or no attenuation/decay with distance or time in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; attenuation invented contrary to rows is rejected, and amplification is never collapsed into attenuation; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"barrier_blocking": {
		"template_form": "barrier/blocking interim in 70.61 terms: each rowed barrier spread meets, what blocks it, and what holds contained spread in place without ending it, distinct from amplification",
		"behaviour": "behaviour interim: barrier/blocking prints as rowed or no barrier/blocking in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; blocked is never presented as propagating, and contained is never presented as extinct; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"amplification": {
		"template_form": "amplification interim in 70.61 terms: what strengthens spread and by how much, as rowed, distinct from extinction/end condition",
		"behaviour": "behaviour interim: amplification prints as rowed or no amplification in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; amplification collapsed into attenuation is rejected, and amplifying is never presented as attenuating; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"extinction_end_condition": {
		"template_form": "extinction/end condition interim in 70.61 terms: the end condition driving spread to extinction or latency, and what reseeds it if anything, distinct from propagation recording",
		"behaviour": "behaviour interim: extinction/end condition prints as rowed or no extinction/end condition in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; latent is never presented as extinct, latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected, and spread resuming after save/load from a source already rowed extinct is rejected; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
	"propagation_recording": {
		"template_form": "propagation recording interim in 70.61 terms: whether origin, path, reach, barrier encounters and extinction are recorded at all, where any record lives, and how long it is retained, distinct from propagating subject",
		"behaviour": "behaviour interim: propagation recording prints as rowed or no propagation recording in words; absence of a source, a medium, a barrier or an extinction path is stated in words, never left blank; a surface with no propagation at all prints its no-propagation row explicitly rather than omitting the surface; origin, path, reach, barrier encounters or extinction recorded contrary to rows is rejected; propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation each print as themselves"},
}

const UNKNOWN := "unknown and no-propagation interim: a propagating subject, source, medium, spread rule, direction, reach, speed, attenuation, barrier, amplification or extinction fact that is unrecorded prints unknown propagation with the missing fact named, distinct from no-propagation, where no spread is rowed, from contained, blocked, latent and extinct, and from merely unrecorded; unknown propagation is never shown as propagating, contained or extinct and gets no invented source, medium, speed or attenuation"
const BOUNDARY := "boundary persistence interim: save, load, transform and transfer preserve propagating subject, source identity, medium/carrier, spread rule, direction and current reach, speed/rate, accumulated attenuation, barrier state, amplification, latency and extinction state exactly as rowed, and print what is recomputed, discarded or reseeded or the recomputation point; a reload neither restarts extinct spread nor silently extends live spread beyond its rowed reach, and no boundary silently originates, spreads, blocks or extinguishes"
const JOINT := "joint propagation interim: joint changes compose row-by-row per surface, form and transition, and panel state and menu selection, or list position and confirmation flag, where they diverge each carry their own row and spread rather than inheriting the other propagation outcome silently, never ordering accident, and no panel spread silently propagates into a parent or sibling panel; no ruling for one surface is read across to another surface by analogy"
const CORRECTION := "contradicting evidence reopens the row and re-runs its Check interim; corrections supersede in the printed form and reach every consumer the original reached, never by silent edit of 1 side of a subject, source, medium, spread rule, reach, speed, attenuation, barrier, amplification or extinction claim only"
const COMPUTER := "decision and audit record interim: the panel owner decides propagation state at origin, spread, block and extinct commit, before any act it gates; the surviving record names the propagating subject, source/origin, medium/carrier, spread rule, direction/reach, speed/rate, attenuation/decay with distance or time, barrier/blocking, amplification, extinction/end condition, owner, panel row, readers and boundary outcome, so a disputed propagation is audited from the record, never reconstructed from its result alone"
const HAZARDS := {
	"selection_one_panel_propagates_parent_sibling_never_received": "repaired",
	"closed_panel_state_resurfaces_reopen_confirms_unchosen_action": "repaired",
	"spread_resumes_save_load_source_rowed_extinct": "repaired",
	"latency_mistaken_extinction_dormant_discarded_promised_later_spread": "repaired"}
const FIXTURE_LEGS: Array[String] = [
	"propagating",
	"contained",
	"blocked",
	"attenuating",
	"amplifying",
	"diffusing",
	"directed",
	"extinct",
	"latent",
	"no_propagation",]


static func propagation_row(surface: String,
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
	if step == "origin":
		behaviour += "; transition origin interim: spread is seeded at the rowed source only, through the rowed medium and by the rowed spread rule, spread from an unrowed source or through an unrowed medium is rejected, and a surface with no propagation prints its no-propagation row explicitly"
	elif step == "spread":
		behaviour += "; transition spread interim: spread advances in the rowed direction to the rowed reach at the rowed speed or rate and attenuates or decays with distance or time as rowed, speed or attenuation invented contrary to rows is rejected, amplification strengthens spread only as rowed and is never collapsed into attenuation, and a selection made in one panel propagating into a parent or sibling panel that never received it is rejected"
	elif step == "block":
		behaviour += "; transition block interim: spread meeting each rowed barrier prints blocked or contained as rowed, blocked is never presented as propagating and contained, which holds spread in place without ending it, is never presented as extinct"
	else:
		behaviour += "; transition extinct interim: spread driven to extinction or latency prints extinct or latent as rowed, latent is never presented as extinct, latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected, a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected, and save, load, transform and transfer preserve source identity, current reach, accumulated attenuation, latency and barrier state exactly as rowed, so a reload neither restarts extinct spread nor silently extends live spread beyond its rowed reach, and never silently originate, spread, block or extinguish at the boundary"
	return {"surface": surface, "form": form,
		"step": step,
		"panel_propagation": str(s["propagation"]),
		"standing": standing,
		"propagation_form": str(f["template_form"]),
		"propagating_subject": str(s["subject"]),
		"source_origin": str(s["source"]),
		"medium_carrier": str(s["medium"]),
		"spread_rule": str(s["spread"]),
		"direction_reach": str(s["reach"]),
		"speed_rate": str(s["speed"]),
		"attenuation_decay": str(s["attenuation"]),
		"barrier_blocking": str(s["barrier"]),
		"amplification": str(s["amplification"]),
		"extinction_end_condition": str(s["extinction"]),
		"propagation_recording": str(s["recording"]),
		"computer_timing_record": COMPUTER,
		"boundary_persistence": BOUNDARY,
		"unknown_no_propagation": UNKNOWN,
		"joint_propagation": JOINT,
		"behaviour": behaviour,
		"correction": CORRECTION,
		"propagation_surface": str(s["display"]) \
			+ "; identical rows present identical surfaces interim, unrowed propagation shows no invented source, medium, speed or attenuation, where a row grants no surface no surface prints in words, and no surface presents interim as classic, blocked as propagating, latent as extinct, contained as extinct, amplifying as attenuating, or no-propagation as propagating",
		"template_cited": "70.61",
		"host_cited": "16.45",
		"parallel_registers_cited": "140.46 and 444.43 by label only",
		"neighbours_cited": "causality 42 and custody 61, topology 51 and granularity 63, measurement 36 and feedback 65, boundary 45 and capacity 56, lifecycle 41 and absence 43, provenance 48 by label only",
		"interim": true, "interim_label": INTERIM_LABEL,
		"verify": [VRF_ID], "fixture_cited": "6.14"}


static func fixture_legs() -> Array:
	var legs := []
	for leg in FIXTURE_LEGS:
		legs.append({"leg": leg, "fixture_cited": "6.14",
			"seeded": "marked staged propagating, contained, blocked, attenuating, amplifying, diffusing, directed, extinct, latent and no-propagation panel opening and closing, menu and list navigation, selection and confirmation, panel state across resize and mode change, and nested panel return taken through seeding the source where rowed, observing direction, reach, speed and attenuation over time, interposing barriers where rowed, driving spread to extinction or latency where rowed, and save, load and transfer as negative controls for each other",
			"negative_assertions": [
				"a selection made in one panel propagates into a parent or sibling panel that never received it",
				"a closed panel's state resurfaces on reopen and confirms an action the player never chose",
				"spread resumes after save/load from a source already rowed extinct",
				"latency is mistaken for extinction and a dormant subject is discarded while its row promised later spread",
				"spread originates from an unrowed source or travels through an unrowed medium",
				"blocked prints as propagating, latent prints as extinct, contained prints as extinct, or amplification collapses into attenuation",
				"speed or attenuation is invented contrary to rows",
				"propagating collapses with contained, contained with blocked, blocked with attenuating, attenuating with amplifying, amplifying with diffusing, diffusing with directed, directed with extinct, extinct with latent, latent with no-propagation, contained with extinct, blocked with propagating, or latent with extinct without a row",
				"unknown propagation prints as propagating, contained or extinct, or invented classic propagation behaviour is printed",
				"rival vocabulary against 70.61, host 16.45 restated, a row lacks 70.61 fields, or an interim propagation rule is presented as classic"],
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
				var standing := str(propagation_row(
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
		"source_rows": int(by_prefix.get("source", 0)),
		"medium_rows": int(by_prefix.get("medium", 0)),
		"spread_rows": int(by_prefix.get("spread", 0)),
		"reach_rows": int(by_prefix.get("reach", 0)),
		"speed_rows": int(by_prefix.get("speed", 0)),
		"attenuation_rows": int(by_prefix.get("attenuation", 0)),
		"barrier_rows": int(by_prefix.get("barrier", 0)),
		"amplification_rows": int(by_prefix.get("amplification", 0)),
		"extinction_rows": int(by_prefix.get("extinction", 0)),
		"recording_rows": int(by_prefix.get("recording", 0)),
		"impossible_rows": int(counts.get("impossible", 0)),
		"hazards": HAZARDS.size(),
		"vrf_rows": VRF_IDS.size(),
		"fixture_legs": fixture_legs().size()}


static func validate() -> Array:
	var errs: Array = []
	var c := census()
	if int(c["surfaces"]) != 5 or int(c["forms"]) != 11 or int(c["steps"]) != 4 or int(c["rows"]) != 220 \
			or int(c["subject_rows"]) != 20 \
			or int(c["source_rows"]) != 20 \
			or int(c["medium_rows"]) != 20 \
			or int(c["spread_rows"]) != 20 \
			or int(c["reach_rows"]) != 20 \
			or int(c["speed_rows"]) != 20 \
			or int(c["attenuation_rows"]) != 20 \
			or int(c["barrier_rows"]) != 20 \
			or int(c["amplification_rows"]) != 20 \
			or int(c["extinction_rows"]) != 20 \
			or int(c["recording_rows"]) != 20 \
			or int(c["impossible_rows"]) != 0 or int(c["hazards"]) != 4 \
			or int(c["vrf_rows"]) != 1 or int(c["fixture_legs"]) != 10:
		errs.append("census " + str(c))
	for surface in SURFACES:
		for form in FORMS:
			for step in STEPS:
				var r := propagation_row(surface, form, step)
				if  \
						str(r["panel_propagation"]).is_empty() or str(r["propagation_form"]).is_empty() \
						or not str(r["propagating_subject"]).contains("subject") \
					or not str(r["source_origin"]).contains("source") \
					or not str(r["medium_carrier"]).contains("medium") \
					or not str(r["spread_rule"]).contains("spread") \
					or not str(r["direction_reach"]).contains("reach") \
					or not str(r["speed_rate"]).contains("speed") \
					or not str(r["attenuation_decay"]).contains("attenuation") \
					or not str(r["barrier_blocking"]).contains("barrier") \
					or not str(r["amplification"]).contains("amplification") \
					or not str(r["extinction_end_condition"]).contains("extinction") \
					or not str(r["propagation_recording"]).contains("recording") \
						or not str(r["computer_timing_record"]).contains("audited from the record") or not str(r["boundary_persistence"]).contains("exactly as rowed") \
						or not str(r["unknown_no_propagation"]).contains("never shown as propagating") or not str(r["joint_propagation"]).contains("row-by-row") \
						or str(r["behaviour"]).is_empty() or not str(r["correction"]).contains("supersede") \
						or not str(r["propagation_surface"]).contains("no invented source, medium, speed or attenuation") or str(r["template_cited"]) != "70.61" \
						or str(r["host_cited"]) != "16.45" or str(r["parallel_registers_cited"]) != "140.46 and 444.43 by label only" \
						or not str(r["neighbours_cited"]).contains("by label only") or r["verify"] != [VRF_ID] \
						or not bool(r["interim"]):
					errs.append("tuple " + surface + form + step)
	var sibling := propagation_row("selection_confirmation", "propagating_subject", "spread")
	if not str(sibling["propagating_subject"]).contains("a selection made in one panel propagating into a parent or sibling panel that never received it is rejected"):
		errs.append("sibling selection")
	var closed := propagation_row("nested_panel_return", "propagating_subject", "extinct")
	if not str(closed["propagating_subject"]).contains("a closed panel's state resurfacing on reopen and confirming an action the player never chose is rejected"):
		errs.append("closed panel resurface")
	var extinct := propagation_row("panel_opening_closing", "source_origin", "extinct")
	if not str(extinct["source_origin"]).contains("spread resuming after save/load from a source already rowed extinct is rejected"):
		errs.append("extinct source resume")
	var latent := propagation_row("panel_state_resize_mode_change", "extinction_end_condition", "extinct")
	if not str(latent["extinction_end_condition"]).contains("latency mistaken for extinction so a dormant subject is discarded while its row promised later spread is rejected"):
		errs.append("latency mistaken extinction")
	var unrowed := propagation_row("menu_list_navigation", "medium_carrier", "origin")
	if not str(unrowed["medium_carrier"]).contains("spread through an unrowed medium is rejected"):
		errs.append("unrowed medium")
	var speed := propagation_row("menu_list_navigation", "speed_rate", "spread")
	if not str(speed["speed_rate"]).contains("speed invented contrary to rows is rejected"):
		errs.append("invented speed")
	var attenuation := propagation_row("panel_opening_closing", "attenuation_decay", "spread")
	if not str(attenuation["attenuation_decay"]).contains("attenuation invented contrary to rows is rejected"):
		errs.append("invented attenuation")
	var boundary := propagation_row("panel_opening_closing", "propagating_subject", "extinct")
	if not str(boundary["behaviour"]).contains("neither restarts extinct spread nor silently extends live spread beyond its rowed reach"):
		errs.append("boundary propagation")
	if str(propagation_row("nope", "propagating_subject", "origin")["standing"]) != "rejected_unknown_surface" \
			or str(propagation_row("menu_list_navigation", "nope", "origin")["standing"]) != "rejected_unknown_form" \
			or str(propagation_row("menu_list_navigation", "propagating_subject", "nope")["standing"]) != "rejected_unknown_step":
		errs.append("rejects")
	for hazard in HAZARDS:
		if str(HAZARDS[hazard]) != "repaired":
			errs.append("hazard " + hazard)
	if HAZARDS.size() != 4:
		errs.append("hazard count")
	if VRF_IDS.size() != 1:
		errs.append("vrf rows")
	return errs
